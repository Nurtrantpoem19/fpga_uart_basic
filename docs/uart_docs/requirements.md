# Requirements for UART on FPGA Tang Nano 9k

baud rate: 115200
data size: 8 bits
parity bit: even
able to: transmit and receive
im not sure what else

## Requirements for transmitter TX
- the transmitter needs to be able to send 8 bits + a parity bit
- it's gotta know when the receiving end is read to receive and know when it's ready to send the prepared byte + parity bit
- idk what else
so in sequence:
    1. the transmitter packs a byte
    2. checks if the other side is ready to receive
    3. then sends the data bit by bit
    4. then a parity bit for verification data correctness
    5. goes back to idle mode?

## Requirements for receiver RX
- the receiver needs to be able to store the received byte and be usable if needed
- the receiver must be able to know if it's ready to receive and let the other end know when it's ready to receive
- im not sure what else

``` mermaid




```
