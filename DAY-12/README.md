# Day 12 – Variational Quantum Eigensolver (VQE) | Quantum Computing Internship

## Overview

As part of my 4-month Quantum Computing internship represented by **GMR Institute of Technology (GMRIT)**, Day 12 focused on understanding the **Variational Quantum Eigensolver (VQE)**.

VQE is a hybrid quantum-classical algorithm used to estimate the eigenvalues of a Hamiltonian, particularly its lowest eigenvalue, which represents the ground-state energy of a quantum system.

During this session, I explored how quantum circuits and classical optimization work together, the importance of Ansatz circuits, the VQE workflow, quantum architecture, and its potential applications in real-world fields such as drug discovery, molecular research, battery development, and optimization.

---

## 1. Introduction to VQE

VQE stands for **Variational Quantum Eigensolver**.

It is a hybrid quantum-classical algorithm designed to find the approximate eigenvalues of a Hamiltonian.

In simple terms, VQE helps estimate the minimum energy of a quantum system.

### What is an Eigenvalue?

An eigenvalue is a scalar value associated with a matrix or operator.

The eigenvalue equation is:

\[
H|\psi\rangle=E|\psi\rangle
\]

Where:

- H = Hamiltonian operator.
- |ψ⟩ = Quantum state (eigenstate).
- E = Eigenvalue (energy).

In quantum chemistry, finding the lowest eigenvalue helps determine the ground-state energy of a molecule.

### Why Do We Need VQE?

- To estimate ground-state energies of molecules.
- To study complex quantum systems.
- To simulate molecular properties.
- To explore new materials.
- To combine quantum computing with classical optimization.

---

## 2. How Does VQE Work?

VQE combines two important components:

### A. Quantum Computer

The quantum computer prepares and processes quantum states using parameterized quantum circuits.

Its responsibilities include:

- Initializing qubits.
- Applying quantum gates.
- Preparing quantum states.
- Measuring quantum observables.
- Estimating the energy of the system.

### B. Classical Computer

The classical computer acts as an optimizer.

Its responsibilities include:

- Receiving measurement results.
- Calculating the energy expectation value.
- Updating circuit parameters.
- Improving the estimated energy.
- Repeating the optimization process.

Both systems work together until the energy estimate reaches a satisfactory value.

---

## 3. Hamiltonian in VQE

A Hamiltonian is a mathematical operator that represents the total energy of a quantum system.

In VQE, the Hamiltonian is generally represented as a weighted sum of Pauli operators.

\[
H=\sum_i c_iP_i
\]

Where:

- H = Hamiltonian.
- cᵢ = Coefficients.
- Pᵢ = Pauli operators or their tensor products.

The energy expectation value is:

\[
E(\theta)=\langle\psi(\theta)|H|\psi(\theta)\rangle
\]

The main objective of VQE is:

\[
E_0\approx\min_{\theta}E(\theta)
\]

Where:

- E₀ = Ground-state energy.
- θ = Adjustable circuit parameters.
- |ψ(θ)⟩ = Quantum state prepared by the Ansatz circuit.

---

## 4. What is an Ansatz Circuit?

An **Ansatz Circuit** is a parameterized quantum circuit used to prepare a trial quantum state.

It contains quantum gates with adjustable parameters.

These parameters are modified by a classical optimizer to find a state with a lower energy expectation value.

### Why Do We Need an Ansatz?

- To prepare different possible quantum states.
- To explore the energy landscape.
- To provide flexibility in quantum state preparation.
- To help the optimizer search for the ground-state energy.

### Components of an Ansatz Circuit

1. Qubit initialization.
2. Single-qubit rotation gates.
3. Multi-qubit entangling gates.
4. Adjustable parameters.
5. Measurement operations.

### Example of Parameterized Gates

Common rotation gates include:

- RX(θ) – Rotation around the X-axis.
- RY(θ) – Rotation around the Y-axis.
- RZ(θ) – Rotation around the Z-axis.

These gates allow the circuit to prepare different quantum states by changing their parameters.

---

## 5. VQE Workflow – Step by Step

VQE follows an iterative quantum-classical optimization process.

### Step 1: Define the Problem

Identify the quantum system whose ground-state energy needs to be estimated.

Example: A hydrogen molecule (H₂).

### Step 2: Initialize Qubits

Prepare the required number of qubits in an initial quantum state.

### Step 3: Apply Parameterized Quantum Gates

Apply the Ansatz circuit using adjustable parameters.

The circuit prepares a trial quantum state.

### Step 4: Measure the Quantum State

Measure the required Pauli observables to estimate the energy expectation value.

### Step 5: Calculate Energy

Use the measurement results and Hamiltonian coefficients to calculate the estimated energy.

\[
E(\theta)=\langle\psi(\theta)|H|\psi(\theta)\rangle
\]

### Step 6: Classical Optimization

The classical optimizer receives the calculated energy and updates the parameters.

### Step 7: Repeat Until Convergence

The process repeats with updated parameters until the energy estimate stops improving sufficiently or another stopping condition is reached.

### VQE Workflow Summary

**Problem Definition → Qubit Initialization → Ansatz Circuit → Measurement → Energy Calculation → Classical Optimization → Repeat**

---

## 6. Quantum Architecture in VQE

VQE follows a hybrid quantum-classical architecture.

It consists of three important layers.

### A. Application Layer

This layer defines the problem and the objective.

Examples:

- Molecular energy estimation.
- Material simulation.
- Quantum chemistry problems.

### B. Quantum Algorithm Layer

This layer contains the VQE algorithm and its components.

It includes:

- Ansatz circuit.
- Parameterized quantum gates.
- Measurement operations.
- Energy estimation.

### C. Quantum Hardware Layer

This layer contains the physical quantum computing resources.

It includes:

- Physical qubits.
- Quantum gates.
- Quantum measurement.
- Quantum processors.

### Classical Control System

The classical computer works alongside the quantum processor.

It handles:

- Parameter optimization.
- Energy evaluation.
- Result processing.
- Circuit parameter updates.

The quantum processor and classical optimizer communicate repeatedly to improve the final result.

---

## 7. Real-World Applications of VQE

VQE has promising applications in different research and engineering fields.

### A. Drug Discovery and Molecular Research

VQE can help researchers estimate molecular ground-state energies.

Applications:

- Studying molecular structures.
- Simulating chemical interactions.
- Understanding molecular energy levels.
- Supporting computational drug discovery research.

**Example:**

Researchers can study the electronic structure of a molecule to understand its chemical properties and interactions.

### B. Battery Development

VQE can be explored in computational materials science.

Applications:

- Studying electronic properties of battery materials.
- Understanding chemical interactions.
- Investigating material stability.
- Supporting research into new battery materials.

**Example:**

Researchers can use quantum simulations to investigate the electronic structure of materials considered for next-generation batteries.

### C. Optimization and Logistics

Quantum optimization algorithms are being explored for:

- Delivery route planning.
- Scheduling.
- Resource allocation.
- Supply chain optimization.

**Important:** VQE is primarily an eigenvalue and energy-estimation algorithm. Algorithms such as QAOA are more directly designed for combinatorial optimization problems. VQE can also be adapted for certain optimization formulations.

### D. Material Science

- Studying electronic structures.
- Exploring molecular properties.
- Investigating new materials.
- Supporting quantum chemistry research.

---

## 8. Important Quantum Gates Used in Ansatz Circuits

| Quantum Gate | Purpose |
|---|---|
| H Gate | Creates superposition |
| RX Gate | Rotation around X-axis |
| RY Gate | Rotation around Y-axis |
| RZ Gate | Rotation around Z-axis |
| CNOT Gate | Creates entanglement and controlled operations |
| CZ Gate | Controlled phase operation |
| X Gate | Bit-flip operation |
| Z Gate | Phase-flip operation |

The selection of gates depends on the type of Ansatz circuit and the quantum hardware being used.

---

## 9. Advantages of VQE

- Uses a hybrid quantum-classical approach.
- Estimates ground-state energies.
- Supports quantum chemistry research.
- Can be implemented using parameterized quantum circuits.
- Suitable for exploring near-term quantum computing applications.
- Allows classical optimization of quantum circuit parameters.

### Challenges of VQE

- Quantum hardware noise can affect measurement accuracy.
- Measurement operations may require many circuit executions.
- Choosing an effective Ansatz can be difficult.
- Classical optimization may become challenging.
- Hardware limitations affect circuit size and depth.
- Convergence to the true ground state is not guaranteed.

---

## 10. VQE vs QAOA

Both VQE and QAOA are hybrid quantum-classical algorithms, but they have different primary objectives.

| Feature | VQE | QAOA |
|---|---|---|
| Full Form | Variational Quantum Eigensolver | Quantum Approximate Optimization Algorithm |
| Main Purpose | Estimate eigenvalues and ground-state energies | Solve combinatorial optimization problems |
| Circuit | Parameterized Ansatz | Cost and Mixer layers |
| Parameters | θ | γ and β |
| Applications | Quantum chemistry and material research | Max-Cut, scheduling and optimization |
| Classical Optimizer | Updates Ansatz parameters | Updates cost and mixer parameters |

---

## 11. Key Learnings from Day 12

During this session, I learned:

- Introduction to Variational Quantum Eigensolver.
- Understanding eigenvalues and eigenstates.
- Role of Hamiltonians in quantum systems.
- Importance of ground-state energy estimation.
- Understanding parameterized Ansatz circuits.
- Working of RX, RY and RZ rotation gates.
- Understanding the VQE iterative workflow.
- Role of quantum measurement and energy calculation.
- Importance of classical optimization.
- Understanding hybrid quantum-classical architecture.
- Exploring applications in drug discovery and molecular research.
- Exploring battery development and materials science.
- Understanding the difference between VQE and QAOA.

---

## 12. Conclusion

Day 12 was an interesting learning experience in my Quantum Computing journey.

Understanding VQE helped me explore how quantum computers and classical optimizers work together to estimate the ground-state energy of quantum systems.

The most interesting part was learning about Ansatz circuits and how their parameters are continuously updated through classical optimization.

Exploring applications in drug discovery, molecular research, battery development, and materials science helped me understand the potential impact of quantum computing on future technologies.

Looking forward to learning more quantum algorithms and gaining hands-on experience.

---

## Internship Details

- **Institution:** GMR Institute of Technology (GMRIT)
- **Training Partner:** TekWorks
- **Internship Duration:** 4 Months
- **Domain:** Quantum Computing
- **Trainer:** Mr. Suhel Shaik
- **Day:** 12
- **Main Topic:** Variational Quantum Eigensolver (VQE)

---

**Learning Never Stops! 🚀**

#QuantumComputing #VQE #VariationalQuantumEigensolver #QuantumChemistry #DrugDiscovery #BatteryDevelopment #QuantumAlgorithms #GMRIT #TekWorks #Internship
