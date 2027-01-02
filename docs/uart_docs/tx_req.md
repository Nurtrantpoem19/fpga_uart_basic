# requirements for transmitter tx component within UART

## assumptions

    1. receiving end is listening
    2. receiving end is ready to receive

## general interface

- clock: 27 MHz
- reset bit : resets, active-low from fpga buttons
- data to transmit [7:0]: the actual data waiting to be sent
- ready to receive bit: driven by TX to indicate
    it is ready to receive a byte
- valid bit: producer has a byte available to send
- output tx: the output of the transmitter aka sent data

## Frame format

- baud rate: 115200
- idle level: logic 1
- start bit: 0
- then 8 data bits
- 1 parity bit
- then stop bit: logic 1 back to idle

### Behavior

- TX-1: After reset, `tx` shall be 1 and `s_axis_tready` shall be 1.
- TX-2: A byte shall be accepted when
  `s_axis_tvalid && s_axis_tready` on a rising clock edge.
- TX-3: When a byte is accepted, TX shall latch it internally.
- TX-4: After accepting a byte, TX shall lower `s_axis_tready`
  until the frame is finished.
- TX-5: TX shall transmit exactly one frame per accepted byte.
- TX-6: The frame shall be:
  start bit, D0, D1, D2, D3, D4, D5, D6, D7, parity bit, stop bit.
- TX-7: Each bit shall last approximately 1/115200 seconds or 234cc's.
    once the stop bit is done transmission, ready bit
    is set back to 1 AKA after 234th cc of stop bit
- TX-8: Even parity shall make the total number of 1 bits in
  data plus parity even.
- TX-9: After the stop bit, TX shall return to idle with `tx = 1`
  and `s_axis_tready = 1`.
- TX-10: while tx_valid is 0, all data sent to input_data shall be completely ignored.
