Day 11 – QAOA: Max-Cut Problem Using Graph Theory

Quantum Computing Internship

Overview

As part of my 4-month Quantum Computing internship represented by GMR Institute of Technology (GMRIT), Day 11 focused on understanding the mathematical formulation of the Max-Cut Problem using Graph Theory and QAOA (Quantum Approximate Optimization Algorithm).

In this session, I learned how a graph-based optimization problem can be converted into a mathematical model and represented using quantum computing concepts.

We explored weighted graphs, binary assignments, cut matrices, edge contribution calculations, and the mathematical formulation of QAOA.

---

1. Introduction to the Max-Cut Problem

The Max-Cut Problem is a combinatorial optimization problem in Graph Theory.

The main objective is to divide the vertices of a graph into two groups in such a way that the total weight of the edges connecting the two groups is maximized.

Why Max-Cut?

Many real-world optimization problems involve dividing resources, people, or locations into different groups.

Examples:

- Dividing employees into two teams.
- Network partitioning.
- Resource allocation.
- Circuit design.
- Clustering and optimization problems.

QAOA can be used to search for high-value solutions to Max-Cut problems.

---

2. Understanding Graph Theory

A graph consists of:

- Vertices: Represent objects or locations.
- Edges: Represent connections between vertices.
- Weights: Represent the cost, distance, or importance of each connection.

For our example, we considered four vertices:

A, B, C, and D.

Weighted Edges

Edge| Weight
A-B| 5
A-C| 2
A-D| 1
B-C| 3
B-D| 0
C-D| 4

The objective is to divide these four vertices into two groups while maximizing the total weight of the edges connecting different groups.

---

3. Weight Matrix

A weight matrix represents the connections and weights between vertices.

For our four-vertex graph:

[
W =
\begin{bmatrix}
0 & 5 & 2 & 1 \
5 & 0 & 3 & 0 \
2 & 3 & 0 & 4 \
1 & 0 & 4 & 0
\end{bmatrix}
]

Understanding the Matrix

- Rows represent vertices.
- Columns represent vertices.
- Each entry represents the weight of the connection.
- Zero represents no connection or no edge weight.

The matrix is symmetric because the graph is undirected.

---

4. Binary Assignment Idea

In Max-Cut, each vertex is assigned to one of two groups using binary values.

Binary Value| Group
0| Team 1
1| Team 2

For example, consider the binary assignment:

[
0101
]

This represents:

Vertex| Binary Value| Team
A| 0| Team 1
B| 1| Team 2
C| 0| Team 1
D| 1| Team 2

Therefore:

- Team 1: A, C
- Team 2: B, D

---

5. Cut Matrix

The cut matrix identifies whether two vertices belong to different groups.

The cut indicator is:

[
C_{ij}=|x_i-x_j|
]

Where:

- (x_i) is the binary assignment of vertex i.
- (x_j) is the binary assignment of vertex j.

If both vertices belong to the same group, the result is 0.

If they belong to different groups, the result is 1.

For the assignment 0101:

[
C =
\begin{bmatrix}
0 & 1 & 0 & 1 \
1 & 0 & 1 & 0 \
0 & 1 & 0 & 1 \
1 & 0 & 1 & 0
\end{bmatrix}
]

---

6. Edge Contribution Calculation

The contribution of an edge depends on its weight and cut indicator.

Formula:

[
Contribution = Weight \times CutIndicator
]

For our example:

Edge| Weight| Cut Indicator| Contribution
A-B| 5| 1| 5
A-C| 2| 0| 0
A-D| 1| 1| 1
B-C| 3| 1| 3
B-D| 0| 0| 0
C-D| 4| 1| 4

Total Cut Value

[
F(x)=5+0+1+3+0+4
]

[
\boxed{F(x)=13}
]

The total cut value for the assignment 0101 is 13.

---

7. All Unique Combinations

For four vertices, the total number of binary assignments is:

[
2^4=16
]

However, an assignment and its complement produce the same cut value.

Therefore, there are:

[
\frac{16}{2}=8
]

unique partitions when considering complementary assignments as equivalent.

Some example combinations:

Bitstring| Team 1| Team 2| Cut Value
0000| A, B, C, D| None| 0
0001| A, B, C| D| 5
0010| A, B, D| C| 9
0011| A, B| C, D| 6
0100| A, C, D| B| 8
0101| A, C| B, D| 13
0110| A, D| B, C| 11
0111| A| B, C, D| 8

Best Result

The maximum cut value in this example is:

[
\boxed{Max-Cut=13}
]

It is achieved by:

[
0101
]

Its complementary assignment is:

[
1010
]

Both represent the same partition.

---

8. Mathematical Formulation of Max-Cut

The classical objective function is:

[
Maximize\ F(x)=
\sum_{(i,j)\in E}w_{ij}|x_i-x_j|
]

Where:

- E represents the set of edges.
- (w_{ij}) represents the edge weight.
- (x_i,x_j) represent binary vertex assignments.

The goal is to maximize the total weight of the edges connecting different groups.

---

9. QAOA Mathematical Formulation

QAOA converts the classical optimization problem into quantum operators called Hamiltonians.

A. Cost Hamiltonian

The Max-Cut cost Hamiltonian can be represented as:

[
H_C=\sum_{(i,j)\in E}
\frac{w_{ij}}{2}(I-Z_iZ_j)
]

Where:

- (H_C) is the Cost Hamiltonian.
- (w_{ij}) is the edge weight.
- (I) is the identity operator.
- (Z_i,Z_j) are Pauli-Z operators.

The Cost Hamiltonian represents the objective value of different bitstrings.

B. Mixer Hamiltonian

A commonly used mixer Hamiltonian is:

[
H_M=\sum_i X_i
]

Where (X_i) is the Pauli-X operator acting on qubit i.

The mixer helps explore different possible solutions.

C. Parameters

QAOA uses two important parameters:

Gamma (γ):

Controls the cost operator.

[
U_C(\gamma)=e^{-i\gamma H_C}
]

Beta (β):

Controls the mixer operator.

[
U_M(\beta)=e^{-i\beta H_M}
]

p – Number of Layers:

Represents how many times the cost and mixer operations are repeated.

---

10. Working of QAOA for Max-Cut

The process follows these steps:

1. Define the Max-Cut optimization problem.
2. Convert the graph into a mathematical cost function.
3. Construct the Cost Hamiltonian.
4. Construct the Mixer Hamiltonian.
5. Initialize qubits using Hadamard gates.
6. Apply the cost operator using Gamma.
7. Apply the mixer operator using Beta.
8. Repeat the operations for p layers.
9. Measure the qubits to obtain candidate bitstrings.
10. Evaluate the cut values using a classical optimizer.
11. Update Gamma and Beta to improve the expected solution.

The process continues until a stopping condition is reached.

---

11. Key Learnings from Day 11

During this session, I learned:

- Introduction to the Max-Cut optimization problem.
- Fundamentals of Graph Theory.
- Understanding vertices, edges, and weighted graphs.
- Representing graphs using a weight matrix.
- Binary assignment of vertices into two teams.
- Constructing a cut matrix.
- Calculating individual edge contributions.
- Finding the total cut value.
- Exploring unique binary combinations.
- Mathematical formulation of Max-Cut.
- Cost and Mixer Hamiltonians in QAOA.
- Understanding Gamma, Beta, and circuit layers.

---

12. Conclusion

Day 11 was an interesting learning experience in my Quantum Computing journey.

This session helped me understand how a real-world optimization problem can be represented using Graph Theory and mathematical equations.

By working through the four-vertex Max-Cut example, I learned how binary assignments, cut matrices, and edge weights are used to calculate the maximum cut value.

I also explored how QAOA uses Cost and Mixer Hamiltonians to search for high-quality solutions.

It was a valuable experience connecting mathematical concepts with quantum optimization.

---

Internship Details

- Institution: GMR Institute of Technology (GMRIT)
- Training Partner: TekWorks
- Internship Duration: 4 Months
- Domain: Quantum Computing
- Trainer: Mr. Suhel Shaik
- Day: 11
- Main Topic: QAOA – Max-Cut Problem Using Graph Theory

---

Learning Never Stops! 🚀

#QuantumComputing #QAOA #MaxCut #GraphTheory #QuantumOptimization #QuantumAlgorithms #GMRIT #TekWorks #Internship
