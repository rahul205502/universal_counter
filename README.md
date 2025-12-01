# ⏱️ 4-Bit Universal Counter (T-Flip-Flop Based)

## Project Overview

This repository contains the Verilog implementation of a highly versatile **4-bit Universal Counter**. [cite_start]The core of the design utilizes **T-Flip-Flops (TFFs)** as the fundamental sequential storage elements[cite: 290].

[cite_start]The counter supports an extensive set of features, including **eight distinct counting modes** [cite: 291][cite_start], along with global control for **synchronous reset**, **synchronous hold**, **conditional parallel load (set)**, and a **target/alarm comparison** feature[cite: 291, 292].

---

## 🚀 Key Features and Control Signals

The top-level module (`univ_count.v`) manages all operational modes and control functions:

| Signal | Width | Type | Description |
| :--- | :--- | :--- | :--- |
| **`clk`** | 1 | Input | [cite_start]System clock[cite: 329]. |
| **`reset`** | 1 | Input | [cite_start]Synchronous hard reset (forces counter to default mode state on `posedge clk`)[cite: 329, 330]. |
| **`set`** | 1 | Input | [cite_start]Synchronous set enable for parallel load[cite: 330]. |
| **`set_state`** | 4 | Input | [cite_start]Parallel load value[cite: 330]. |
| **`target`** | 4 | Input | [cite_start]Comparison value used to trigger the alarm output[cite: 330]. |
| **`sel`** | 3 | Input | [cite_start]Mode select (determines T-inputs and default reset value)[cite: 330]. |
| **`hold`** | 1 | Input | [cite_start]Synchronous stop (disables all T-inputs when high)[cite: 330]. |
| **`Q`** | 4 | Output | [cite_start]Current counter state[cite: 330]. |
| **`alarm`** | 1 | Output | [cite_start]Output alarm signal, asserted when Q equals target[cite: 330]. |

### Eight Supported Counting Modes

[cite_start]The `sel` input selects one of the following modes[cite: 329]:

| `sel` Opcode | Mode | [cite_start]Verification Check Examples [cite: 343, 345, 350, 351] |
| :--- | :--- | :--- |
| `3'b000` | **UP Counter** | Verifies basic counting sequences. |
| `3'b001` | **DOWN Counter** | Verifies basic counting sequences. |
| `3'b010` | **ODD UP** | Verifies the odd counting sequence (starting from $1$ or $3$). |
| `3'b011` | **ODD DOWN** | Verifies the odd counting sequence (starting from $15$ or $13$). |
| `3'b100` | **EVEN UP** | Verifies the even counting sequence (starting from $0$ or $2$). |
| `3'b101` | **EVEN DOWN** | Verifies the even counting sequence (starting from $14$ or $12$). |
| `3'b110` | **MOD 10** | Verifies the count sequence correctly wraps around (e.g., $9$ to $0$). |
| `3'b111` | **MOD 12** | Verifies the count sequence correctly wraps around (e.g., $11$ to $0$). |

---

## 🧩 Conditional Load and Validation Logic

[cite_start]The design includes a custom module, **`set_value_check.v`** [cite: 320][cite_start], that enforces mode-specific constraints on the parallel load input (`set_state`)[cite: 321].

* [cite_start]For **Odd** modes, the `set_state` must be odd[cite: 326].
* [cite_start]For **Even** modes, the `set_state` must be even[cite: 326].
* [cite_start]For **Mod 10** and **Mod 12** modes, the `set_state` must be within the specified modulus range[cite: 326].

### Global Load/Reset Logic

[cite_start]The synchronous load/reset feature is driven by a combined trigger signal, **greset**, which acts as the load enable for the TFFs[cite: 335, 332]:

$$\text{greset} = \text{reset} \lor (\text{set} \land \text{valid})$$

[cite_start]This logic ensures that on the positive clock edge, the TFFs load the appropriate value if either `reset` is high or if both `set` and the validation signal (`valid`) are high[cite: 336].

---

## 🧪 Verification (`univ_count_tb.v`)

[cite_start]The provided testbench thoroughly verifies all modes and control mechanisms[cite: 338, 342].

* [cite_start]**Valid Set Check**: Confirms the counter successfully loads a mode-compliant `set_state`[cite: 348].
* [cite_start]**Invalid Set Check**: Attempts to load an invalid value and confirms that the `valid_tb` drops to $0$, causing the load to be blocked by the `greset` logic, and forcing the counter to continue its previous sequence[cite: 349, 355].
