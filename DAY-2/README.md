# Day 2: Mathematics for Quantum Computing

This notebook covers the basic math behind quantum computing, using Python and NumPy.

## File
- `MATHEMATICS_FOR_QUANTUM_COMPUTING.ipynb`

## Practicals

| # | Topic | What it shows |
|---|-------|---------------|
| 1 | Complex Numbers | Real and imaginary parts, conjugate, magnitude, and z·z* |
| 2 | Matrix Multiplication | Matrix product, transpose, and conjugate transpose |
| 3 | Eigenvalues | Eigenvalues and eigenvectors of the Pauli-X matrix |
| 4 | Tensor Product | Combining two qubit states with `np.kron` |
| 5 | State Vector | The superposition state (|0⟩ + |1⟩)/√2 and its probabilities |
| 6 | Normalization | Scaling a vector so its probabilities add up to 1 |

## Requirements
- Python 3
- NumPy
- Jupyter Notebook / JupyterLab

## How to run
    pip install numpy notebook
    jupyter notebook

Then open the `.ipynb` file and run the cells in order.

## Key takeaway
Quantum states are normalized complex vectors, and quantum gates are matrices acting on them.



# Day 2: First Quantum Circuit (OpenQASM 3.0)

A simple circuit built in the IBM Quantum Composer and exported as OpenQASM 3.0.

## File
- `composer-2026-12-04_15-49.qasm`

## What the circuit does
- Creates **2 qubits** (`q[0]`, `q[1]`), both starting in state |0⟩
- Creates **2 classical bits** (`c[0]`, `c[1]`) to store results
- Measures each qubit into its classical bit

## Expected result
No gates are applied before measurement, so both qubits stay in |0⟩. Every run gives `00` with 100% probability.

## How to run
1. Open [IBM Quantum Composer](https://quantum.cloud.ibm.com/composer).
2. Switch to the **OpenQASM 3** code view and paste the file contents.
3. Click **Run** on a simulator and view the histogram.

## Next step
Add a Hadamard gate (`h q[0];`) before the measurements to create superposition and see random 0/1 results.
