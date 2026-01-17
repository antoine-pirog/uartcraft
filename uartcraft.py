from dataclasses import dataclass
import string

@dataclass
class Segment:
    # Signal segment (uart signal will be a list of segments : 1 for each transmitted bit)
    logic_level : bool
    t_start : float
    t_end : float
    label : str

@dataclass
class Comment:
    # Comments to separate uart signal parts
    label : str

@dataclass
class UART_Config:
    # UART configuration
    baudrate : int
    data_bits : int
    parity : str
    stop_bits : float

printable_chars = bytes(string.printable, "ascii")
alphanum_chars = bytes(string.ascii_lowercase + string.ascii_uppercase + string.digits, "ascii")

def craft(data, baudrate=115200, data_bits=8, parity=None, stop_bits=1, delay_between_chars=0, time_idle_before=1e-6):
    """ Build UART signal as a list of short segments (1 segment per transmitted bit) """
    time_step = 1. / baudrate
    segments = []

    t = 0

    """ Idle time """
    if time_idle_before:
        dt = time_idle_before
        segments.append(Segment(logic_level=True, t_start=t, t_end=t+dt, label="Idle"))
        t += dt
    

    for byte in data:
        """ Comment for readability """
        printable_byte = chr(byte) if byte in printable_chars else f"0x{byte:02x}"
        segments.append(Comment(label=f"Byte {printable_byte}"))

        """ Start bit """
        dt = time_step
        segments.append(Segment(logic_level=False, t_start=t, t_end=t+dt, label="Start bit"))
        t += dt

        """ Data bits """
        dt = time_step
        for i in range(data_bits):
            bit = (byte >> i) & 1
            segments.append(Segment(logic_level=(bit==1), t_start=t, t_end=t+dt, label=f"Data bit #{i}" + (" (lsb)" if i==0 else " (msb)" if i==data_bits-1 else "")))
            t += dt
        
        """ Parity bit """
        if parity:
            assert type(parity) is str
            parity = parity.lower()
            assert parity in ["even", "odd", "none"]

            if parity != "none":
                data_parity = sum([(byte >> i) & 1 for i in range(data_bits)])
                if parity == "even":
                    parity_bit = (data_parity % 2) == 1
                if parity == "odd":
                    parity_bit = (data_parity % 2) == 0

                dt = time_step
                segments.append(Segment(logic_level=parity_bit, t_start=t, t_end=t+dt, label=f"Parity bit ({parity})"))
                t += dt

        """ Stop bit """
        dt = time_step * stop_bits
        segments.append(Segment(logic_level=True, t_start=t, t_end=t+dt, label="Stop bit"))
        t += dt

        """ Delay between characters """
        if delay_between_chars:
            dt = delay_between_chars
            segments.append(Segment(logic_level=True, t_start=t, t_end=t+dt, label="Idle"))
            t += dt
    return segments

def seg2vhdl(segments, signal_name="uart_tx", time_unit="ns"):
    hdl = ""
    unit_multiplier = {
        "ps" : 1e-12,
        "ns" : 1e-9,
        "us" : 1e-6,
        "ms" : 1e-3,
        "s"  : 1e0,
    }
    assert time_unit in unit_multiplier, f"time_unit must be in {', '.join(unit_multiplier.keys())}"
    hdl += "TX_proc: process\n"
    hdl += "begin\n"
    for segment in segments:
        if isinstance(segment, Comment):
            hdl += f"  -- {segment.label}\n"
        if isinstance(segment, Segment):
            logic_level = "1" if segment.logic_level else "0"
            dt = (segment.t_end - segment.t_start) / unit_multiplier[time_unit]
            hdl += f"  {signal_name} <= '{logic_level}'; wait for {dt:.3f} {time_unit}; -- {segment.label}\n"
    hdl += "  wait; -- Wait forever\n"
    hdl += "end process;"
    return hdl

def parse_shorthand(shorthand):
    """
    Parse uart settings shorthand format
    e.g.   4800 4E1 : 4800 bauds  , 4 data bits, Even parity bit, 1 stop bit.
    e.g.   9600 7O2 : 9600 bauds  , 7 data bits, Odd parity bit , 2 stop bits.
    e.g. 115200 8N1 : 115200 bauds, 8 data bits, No parity bit  , 1 stop bit.
    """
    fields = shorthand.split(" ")
    baudrate = int(fields[0].strip())
    data_bits = int(fields[1].strip()[0])
    parity = fields[1].strip()[1].lower()
    if parity == "n":
        parity = "none"
    if parity == "o":
        parity = "odd"
    if parity == "e":
        parity = "even"
    stop_bits = float(fields[1].strip()[2:])
    return UART_Config(
        baudrate = baudrate,
        data_bits = data_bits,
        parity = parity,
        stop_bits = stop_bits
    )

if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description='Generate UART signals as vhdl testbench excitation signals.')
    parser.add_argument('-d', '--data'       , type=str  , help='Input data string')
    parser.add_argument('-f', '--file'       , type=str  , help='Input data file')
    parser.add_argument('-u', '--uart'       , type=str  , help='UART settings; format : "<baudrate> <data_bits><parity><stop_bits>" (e.g. "115200 8N1" = 115200bauds, 8bit data, no parity, 1 stop bit). baudrate : any integer ; data_bits : any integer ; parity : N (none) / E (even) / O (odd) ; stop bits : any float', default='115200 8N1')
    parser.add_argument('-o', '--output'     , type=str  , help='Output file path')
    parser.add_argument('-s', '--signal-name', type=str  , help='TX signal name in vhdl testbench', default='uart_tx')   
    parser.add_argument('-t', '--time-unit'  , type=str  , help='Time unit to express "wait" expressions in vhdl (ps, ns, us, ms).', default='us')
    parser.add_argument('-c', '--char-delay' , type=float, help='Time delay between characters.', default=0)
    parser.add_argument('-i', '--idle-before', type=float, help='Idle time before uart transmission.', default=10e-6)

    args = parser.parse_args()

    if (args.data is None) and (args.file is None):
        raise ValueError("Must use either --data OR --file to specify input data")
    if (args.data is not None) and (args.file is not None):
        raise ValueError("Must use either --data OR --file to specify input data")

    if args.file:
        with open(args.file, "rb") as f:
            data = f.read()
    if args.data:
        data = bytes(args.data, 'ascii')

    uart_settings = parse_shorthand(args.uart)

    print("=========================================")
    print(f"UART settings are :")
    print(f"  - baudrate  : {uart_settings.baudrate}")
    print(f"  - data bits : {uart_settings.data_bits}")
    print(f"  - parity    : {uart_settings.parity}")
    print(f"  - stop bits : {uart_settings.stop_bits}")

    segments = craft(
        data = data,
        baudrate  = uart_settings.baudrate, 
        data_bits = uart_settings.data_bits, 
        parity    = uart_settings.parity, 
        stop_bits = uart_settings.stop_bits, 
        delay_between_chars = args.char_delay, 
        time_idle_before = args.idle_before
    )

    vhdl = seg2vhdl(segments, time_unit=args.time_unit, signal_name=args.signal_name)

    print("=========================================")
    print(vhdl)
    print("=========================================")

    if args.output:
        with open(args.output, "w") as f:
            f.write(vhdl)