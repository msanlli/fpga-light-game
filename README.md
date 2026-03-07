# A simple FPGA Light Game

For the first project of the Sistemas Digitales Programables (Programmable Digital Systems), a light game similar to the ones on KITT from the television series _Knight Rider_, but with only one LED on at a time will be designed in Verilog HDL using Altera's Quartus Prime v17.1.

<p align="center"><img src="https://media1.tenor.com/m/8pE-QlkpRbcAAAAC/knight-rider.gif" alt="KITT's lights going side to side"></p>

The design uses a frequency divider to reduce the 50 MHz clock to 4 Hz, which serves as a trigger for a Johnson counter that generates 14 states, which are then decoded into a one-hot signal that turns on the corresponding LED.

The system can be seen in action in this video.

https://github.com/user-attachments/assets/1107d13d-2ef1-4241-958f-f55edb174ca9

---

For an in-depth description, check the [spanish](https://github.com/msanlli/fpga-light-game/blob/main/report_es.pdf) or [english]() docs.
