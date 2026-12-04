/*
This program creates two quibts.
The qubits store quantum information.
One classical bit is created to store one measurement result.
*/

OPENQASM 3.0;
//Import Standard quantum gates
include "stdgates.inc";
//Create two qubits to store quantum information
qubit[2] q;
//Create One classical bit to store a measurement result
bit[2] c;
//measure the qubit
c[0] = measure q[0];
c[1] = measure q[1];
