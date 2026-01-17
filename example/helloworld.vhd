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