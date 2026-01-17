# UARTcraft

Python script to generate UART excitation signals for VHDL testbenches.
Provide either a string or a binary file : vhdl code for a testbench will be printed to the terminal (or written to a file if requested). 

## Usage

```
usage: uartcraft.py [-h] [-d DATA] [-f FILE] [-u UART] [-o OUTPUT] [-s SIGNAL_NAME] [-t TIME_UNIT] [-c CHAR_DELAY]
                    [-i IDLE_BEFORE]

Generate UART signals as vhdl testbench excitation signals.

options:
  -h, --help            show this help message and exit
  -d, --data DATA       Input data string
  -f, --file FILE       Input data file
  -u, --uart UART       UART settings; format : "<baudrate> <data_bits><parity><stop_bits>"
                        (e.g. "115200 8N1" = 115200bauds, 8bit data, no parity, 1 stop bit). 
                        - baudrate : any integer ; 
                        - data_bits : any integer ; 
                        - parity : N (none) / E (even) / O (odd) ; 
                        - stop bits : any float
  -o, --output OUTPUT   Output file path
  -s, --signal-name SIGNAL_NAME
                        TX signal name in vhdl testbench
  -t, --time-unit TIME_UNIT
                        Time unit to express "wait" expressions in vhdl (ps, ns, us, ms).
  -c, --char-delay CHAR_DELAY
                        Time delay between characters (in seconds).
  -i, --idle-before IDLE_BEFORE
                        Idle time before uart transmission (in seconds).
```

## Example usage

Command :
```
python3 .\uartcraft.py -d "Hello, World !" -u "115200 8N1" -o helloworld.vhd -c 0 -i 1e-3
```

Output :
```
=========================================
UART settings are :
  - baudrate  : 115200
  - data bits : 8
  - parity    : none
  - stop bits : 1.0
=========================================
```
```vhdl
TX_proc: process
begin
  uart_tx <= '1'; wait for 1000.000 us; -- Idle
  -- Byte H
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte e
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte l
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte l
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte o
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte ,
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte W
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte o
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte r
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte l
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte d
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  -- Byte !
  uart_tx <= '0'; wait for 8.681 us; -- Start bit
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #0 (lsb)
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #1
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #2
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #3
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #4
  uart_tx <= '1'; wait for 8.681 us; -- Data bit #5
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #6
  uart_tx <= '0'; wait for 8.681 us; -- Data bit #7 (msb)
  uart_tx <= '1'; wait for 8.681 us; -- Stop bit
  wait; -- Wait forever
end process;
=========================================
```

RTL simulation of UART RX module :
![uart waveforms encoding "Hello, World !"](images/testbench_full.png)