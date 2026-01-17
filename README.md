# UARTcraft

Python script to generate UART excitation signals for VHDL testbenches.
Provide either a string or a binary file : vhdl code for a testbench will be printed to the terminal (or written to a file if requested) 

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
                        Time delay between characters.
  -i, --idle-before IDLE_BEFORE
                        Idle time before uart transmission.
```