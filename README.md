# AI Solar MPPT — ANN-Based Photovoltaic Control

**Ahmad Atef Hasan Alomari | Computer Engineering**

A portfolio case study based on my 2026 MATLAB/Simulink field-training work on artificial-neural-network maximum power point tracking (MPPT). The six original script snippets were recovered from my training-code document. This repository contains those scripts and a separate, newly prepared synthetic demonstration that does not require the missing original Simulink model.

## Engineering problem

The maximum-power operating point of a photovoltaic (PV) array shifts with solar irradiance and temperature. The training task used voltage and current measurements as inputs to a feedforward neural network to estimate a converter duty cycle.

```mermaid
flowchart LR
 A[PV measurements: Vpv and Ipv] --> B[Feedforward ANN]
 B --> C[Duty cycle saturation]
 C --> D[PWM generator]
 D --> E[Boost converter model]
 E --> A
```

## Original training workflow

- Model: MATLAB R2024b and Simulink; PV array, converter, PWM, measurements and scopes.
- Training inputs: steady-state PV voltage and current; target: duty cycle.
- Operating conditions: irradiance 400, 600, 800, 1000 W/m² and temperature 25, 35, 45 °C.
- Twelve simulated operating points (two input features), collected from the final 20% of each simulation.
- Feedforward neural network with 10 hidden neurons, Levenberg–Marquardt training, random 70/15/15 division.
- Debugging included signal connections, numerical output, solver compatibility and ANN output wiring.

The original training-code document reported an MSE of approximately 1.34e-5 across the provided dataset and an example output of approximately 0.4257 for input [60;4]. These are **historical reported values, not reproduced measurements or held-out accuracy**. Twelve samples are far too few to establish reliable generalization or practical energy efficiency. The original data and trained weights are not available here.

## Recovered MATLAB scripts

| File | Original function |
| --- | --- |
| generate_training_data.m | Run twelve Simulink operating conditions and collect data |
| train_ann.m | Train the feedforward ANN and save its network |
| test_ann.m | Query a manually selected input |
| export_simulink_ann.m | Export the trained network using gensim |
| ann_init_callback.m | Load the network at model initialization |
| irradiance_sweep.m | Summarize steady-state irradiance sweep outputs |

Original scripts were transcribed from the saved document without changing their algorithms; formatting is normalized by text extraction.

### Original model dependencies

The original scripts expect the following files and model contracts:
- `PV_ANN_Luo.slx` (original model not recovered)
- Constant blocks `PV_ANN_Luo/G` and `PV_ANN_Luo/T`
- Workspace outputs `Vpv_ws`, `Ipv_ws`, `Vout_ws`, `Ppv_ws` in Structure With Time format
- `duty_ws` as a Timeseries, sampled on the same time grid as the voltage signal for the original indexing logic

When the original model is available, open this repository in MATLAB, run `generate_training_data.m`, then `train_ann.m`, `test_ann.m` and `export_simulink_ann.m`. Use the callback in the ANN model initialization and run the irradiance sweep as needed. Requires appropriate MATLAB, Simulink and Deep Learning Toolbox licenses and any electrical simulation libraries used by that model.

## Independent synthetic demonstration (no original SLX required)

The newly authored `demo_synthetic.m` uses a simplified analytical PV curve and idealized resistive-load relationship, then trains a 10-neuron feedforward regressor on synthetic samples. It evaluates unseen synthetic samples and displays a prediction scatter plot. It is a teaching-only illustration and does not model converter dynamics, switching transients, real PV datasheets or closed-loop tracking.

From MATLAB R2024b with Deep Learning Toolbox, run:
```matlab
demo_synthetic
```

No original data or weights are fabricated. The synthetic demonstration is separate from the 2026 work; no numerical results are claimed until it is run.

## Limitations and provenance

- The earlier training materials document original work; the actual original SLX model, generated MAT data and ANN weights remain missing.
- MATLAB and Simulink were not available during portfolio packaging. The scripts were reviewed and the original text extraction checked, but runtime reproduction is pending.
- The original company training report, personal identifiers, proprietary files and confidential data are not included. Publish training-related code only where you have permission to do so.
- Simulation and educational purposes only; do not use the example as a controller or hardware design.
- Documentation and synthetic demo were prepared with AI assistance in December 2026.
