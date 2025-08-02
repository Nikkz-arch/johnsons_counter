# 4-Bit Johnson Counter unisnd d flip flops (Verilog)

This project implements a **4-bit Johnson counter** using D flip-flops in Verilog HDL. A Johnson counter (also known as a twisted ring counter) cycles through a unique sequence of bit patterns — ideal for finite state machines, LED patterns, or digital timing circuits.

---

## 🔧 Modules Used

- `johnson_counter.v`: Contains the main logic for the 4-bit Johnson counter.
- `d_flipflop.v`: Behavioral D flip-flop with synchronous reset.
- `testbench.v`: Stimulates and verifies the design using waveform outputs.

---

## 📈 Waveform Output

The counter produces the following 8 unique states cyclically:

0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → (repeats)


This pattern is visible in the simulation waveform, showing rising edges of the clock updating the state of `q[3:0]`.

---

##  How It Works

Each D flip-flop receives the value of the previous `q` output, with the first bit (`q[0]`) receiving the inverted value of the last bit (`~q[3]`). On every rising clock edge:

- Bits shift left
- The inverted MSB (`~q[3]`) is fed into LSB (`q[0]`)

Output Sample
 Time   clk rst q
 ------------------
    0     0   1 xxxx
 5000     1   1 0000
15000     1   0 0001
25000     1   0 0011
35000     1   0 0111
...
File Structure
├── johnson_counter.v(include johnsons and d flip flop)
├── testbench.v
└── README.md

Author
Nikshitha Shree C V
B.E. VLSI Design & Technology 
