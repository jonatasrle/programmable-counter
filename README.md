# 🔁 Parameterizable Up/Down Counter in VHDL

<p align="center">
  <img src="assets/counter-overview.svg" width="100%" alt="Synchronous parameterizable up/down counter: a four-bit increment example, with reset, enable and direction controls." />
</p>

<p align="center">
  <kbd>VHDL-2008</kbd> &nbsp; <kbd>Sequential RTL</kbd> &nbsp; <kbd>GHDL</kbd> &nbsp; <kbd>Yosys / SAT</kbd>
</p>

## 🎯 The question behind the project

**How can a single, width-independent RTL design implement both increment and decrement, and how can its next-state behavior be verified?**

I designed a synchronous binary counter using a shared, ripple-style toggle network instead of arithmetic operators in the RTL. The design is configurable at elaboration time and supports an active-high synchronous reset, an enable input and bidirectional counting.

I verified it through exhaustive state traversal in simulation and SAT-based checking of its synthesized next-state logic against an arithmetic reference model. This is project **A02** in my digital design and computer architecture learning path.

## 🧩 What is inside

| Feature | Implementation |
| :--- | :--- |
| **Data width** | `WIDTH` generic, default 8; valid configurations start at 1 bit |
| **Clock** | Rising-edge-triggered state register |
| **Reset** | Active-high, synchronous; takes priority over enable |
| **Enable** | Holds the current state when low and reset is inactive |
| **Direction** | `1`: count up; `0`: count down |
| **Arithmetic** | Modulo 2^WIDTH, with automatic wraparound |
| **RTL types** | Built-in two-state `bit` and `bit_vector`; no IEEE arithmetic packages |
| **Verification range** | All integer widths from 1 to 16, inclusive |

### Interface

| Name | Kind | Type | Description |
| :--- | :--- | :--- | :--- |
| `WIDTH` | Generic | `integer` | Counter width (default 8; use WIDTH ≥ 1) |
| `clk` | Input | `bit` | State updates on the rising edge |
| `rst` | Input | `bit` | Synchronous reset to zero |
| `enable` | Input | `bit` | Enables a count operation |
| `direction` | Input | `bit` | Selects increment or decrement |
| `count` | Output | `bit_vector(WIDTH-1 downto 0)` | Current counter state |

The RTL declares `WIDTH` as an integer; the positive-width restriction is a design requirement, not an assertion enforced by the entity. The testbench constrains its own generic to 1–16.

## ⚙️ Architecture

```mermaid
flowchart LR
    R["State register · WIDTH bits"] --> Q["count"]
    R --> T["Ripple toggle network"]
    D["direction"] --> T
    T --> M["Reset / enable selection"]
    R --> M
    E["enable"] --> M
    S["rst"] --> M
    M --> R
    C["clk · rising edge"] --> R
```

On each rising edge, the next state follows this priority:

| `rst` | `enable` | `direction` | Next state |
| :---: | :---: | :---: | :--- |
| 1 | X | X | 0 |
| 0 | 0 | X | Current state |
| 0 | 1 | 1 | (Current state + 1) mod 2^WIDTH |
| 0 | 1 | 0 | (Current state − 1) mod 2^WIDTH |

`X` in the table means that the control value is irrelevant to the selected operation; it is not an additional VHDL logic state.

For a 4-bit configuration, incrementing `1111` produces `0000`, and decrementing `0000` produces `1111`. No separate overflow or underflow output is implemented.

### One toggle network for both directions

Let `q(i)` be the current bit, numbered from least to most significant, and `t(i)` its toggle condition. When counting is enabled and reset is inactive:

```text
t(0)     = 1
qnext(i) = q(i) XOR t(i)

For UP:   t(i+1) = t(i) AND q(i)
For DOWN: t(i+1) = t(i) AND NOT q(i)
```

Increment propagates a toggle through trailing ones; decrement propagates it through trailing zeros. The least significant bit always toggles during an enabled count operation. The VHDL loop describes this combinational dependency; all register bits are updated together at the clock edge.

For WIDTH = 1, both directions simply toggle the single bit when enabled, as expected for modulo-2 arithmetic.

The state register requires WIDTH bits, with 2^WIDTH possible binary states. The ripple-style dependency is linear in the RTL width; this is an architectural observation, not a measurement of physical delay or mapped cell count.

## ✅ Verification

Two complementary methods were used during the original verification:

| Method | Configuration | Recorded result |
| :--- | :--- | :--- |
| GHDL functional simulation | WIDTH = 1–16 | 16/16 widths passed |
| Yosys SAT next-state check | WIDTH = 1–16 | 16/16 widths passed |

### Functional simulation

The self-checking testbench (`tb_counter.vhd`) traverses every possible state for each selected width. Its expected count comes from integer arithmetic, independent of the RTL toggle equations.

| Test | Coverage |
| :--- | :--- |
| Increment | Every state, including maximum-to-zero wraparound |
| Decrement | Every state, including zero-to-maximum wraparound |
| Enable disabled | Hold at every state, in both directions |
| Reset | Initial reset, reset priority, reset from nonzero states with enable both low and high |
| Clock behavior | No output change before the rising edge or on the falling edge |

Each width executes `4 × 2^WIDTH + 6` testbench ticks, giving **524,376 ticks** across widths 1–16, with three assertions per tick. These counts are derived from the testbench loops and directed cases, rather than measured execution time.

### SAT-based next-state verification

GHDL generates a Verilog representation of the VHDL counter for each width. The wrapper (`counter_formal.v`) computes the expected next state from the current DUT output using addition and subtraction, then compares it against the DUT's updated state.

Yosys flattens the design, removes initialization attributes and uses a two-step SAT unrolling to check `ok == 1` at the second time step. With unconstrained binary starting state and control inputs, this checks the one-clock transition for reset, hold, increment and decrement.

This is a symbolic **one-step transition property** for the checked widths, not an independent unbounded sequential-equivalence proof or a proof for every possible positive value of `WIDTH`.

The original verification reported successful GHDL and Yosys SAT runs for each width. The complete successful console logs were not archived in this repository; the instructions below regenerate them. An old failed log from before the DUT module-name correction was removed from the current tree as a generated artifact.

## 🧪 Reproduce the verification

Requirements:

- [GHDL](https://github.com/ghdl/ghdl) with VHDL-2008 and Verilog synthesis-output support.
- [Yosys](https://yosyshq.net/yosys/) with the SAT pass (original flow: Yosys 0.71+211, commit `bc7e35f27`).
- PowerShell, with both tools on PATH.

Run the complete sweep from the repository root:

```powershell
powershell -File scripts/verify.ps1
```

With PowerShell 7, use `pwsh -File scripts/verify.ps1`. To run a smaller sweep ending at width 4:

```powershell
pwsh -File scripts/verify.ps1 -MaxWidth 4
```

The script stops on a failed tool invocation and stores generated netlists and logs under the ignored `build/` directory.

<details>
<summary><b>🛠️ Manual simulation and formal flow (one width)</b></summary>

From the repository root, for a 4-bit example:

```powershell
ghdl -a --std=08 counter.vhd tb_counter.vhd
ghdl -e --std=08 tb_counter
ghdl -r --std=08 tb_counter -gWIDTH=4 --assert-level=error
```

The testbench should report `All tests passed. WIDTH = 4`.

For formal checking:

```powershell
New-Item -ItemType Directory -Force build/formal | Out-Null
ghdl --synth --std=08 -gWIDTH=4 --out=verilog -o=build/formal/counter_4.v counter.vhd -e counter
yosys -l build/formal/proof_4.log -p "read_verilog build/formal/counter_4.v counter_formal.v; chparam -set WIDTH 4 counter_formal; hierarchy -check -top counter_formal; proc; flatten; setattr -unset init w:*; opt; dffunmap; check -assert; sat -seq 2 -prove-skip 1 -prove ok 1 -verify -show-ports"
```

The `-verify` option makes a failed proof a tool error. Repeat the flow with matching `WIDTH` values in GHDL and the formal wrapper to verify other configurations.

Optional waveform inspection with [GTKWave](https://gtkwave.sourceforge.net/):

```powershell
ghdl -r --std=08 tb_counter -gWIDTH=4 --assert-level=error --vcd=counter.vcd
gtkwave counter.vcd
```

</details>

## 📊 Generic logic synthesis

The counter was synthesized using Yosys 0.71+211 and its default ABC mapping flow for three representative configurations.

| Metric | WIDTH = 4 | WIDTH = 8 | WIDTH = 16 |
| :--- | ---: | ---: | ---: |
| Total generic cells | 16 | 34 | 74 |
| Combinational cells | 12 | 26 | 58 |
| Flip-flops | 4 | 8 | 16 |
| Longest topological path | 4 | 7 | 11 |
| Post-mapping SAT verification | PASS | PASS | PASS |

The results confirm one flip-flop per counter bit. The mapped combinational network grows with the configured width.

In all three configurations, the longest topological path starts at the direction input and reaches the logic feeding the most significant counter bit.

The mapped netlists were verified using the same SAT-based next-state property as the original designs. All three proofs succeeded, bringing the total to **19 successful formal verification runs**.

### Reproduce the synthesis and post-mapping verification

```powershell
foreach ($w in 4, 8, 16) {
    yosys -l "build/counter_${w}_yosys.log" -p "read_verilog build/formal/counter_${w}.v; hierarchy -check -top counter; synth -top counter; stat; ltp -noff; write_verilog -noattr build/counter_${w}_mapped.v"

    yosys -l "build/formal/proof_mapped_${w}.log" -p "read_verilog build/counter_${w}_mapped.v counter_formal.v; chparam -set WIDTH $w counter_formal; hierarchy -check -top counter_formal; proc; flatten; setattr -unset init w:*; opt; dffunmap; check -assert; sat -seq 2 -prove-skip 1 -prove ok 1 -verify -show-ports"
}
```

These measurements describe generic cell counts and topological depth, not physical area, timing delay, maximum clock frequency or power consumption.

## 📊 Results and limitations

**Completed:** RTL implementation, functional simulation and SAT-based logical verification for widths 1–16, plus generic logic synthesis and post-mapping formal verification for widths 4, 8 and 16.

The design was translated into Verilog for formal checking. No technology-specific mapping, FPGA implementation, physical implementation, static timing analysis (STA) or power measurement was performed. No claims are made about silicon area, FPGA resource utilization, Fmax, propagation delay or power consumption.

The two-state RTL also does not model unknown values, high impedance or logic-level metastability.

## 🗂️ Repository guide

| File | Purpose |
| :--- | :--- |
| [`counter.vhd`](counter.vhd) | Parameterizable synchronous up/down counter RTL |
| [`tb_counter.vhd`](tb_counter.vhd) | Self-checking state traversal and directed tests |
| [`counter_formal.v`](counter_formal.v) | Arithmetic reference and SAT verification property |
| [`scripts/verify.ps1`](scripts/verify.ps1) | Reproducible simulation and formal sweep |
| [`assets/counter-overview.svg`](assets/counter-overview.svg) | Project overview |
| [`.gitignore`](.gitignore) | Excludes generated build products and logs |

## 🔭 Next experiments

- Technology-specific synthesis and FPGA or ASIC implementation.
- Static timing analysis of the toggle network at different widths.
- Compare alternative next-state architectures and their area, timing and power trade-offs after mapping.

These are future extensions, not completed results.

---

<p align="center">
  <b>Designed and investigated by <a href="https://github.com/jonatasrle">Jônatas Eduardo</a></b><br />
  <sub>Sequential RTL · Functional simulation · Formal verification</sub>
</p>
