//Quantum teleportation
OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[3] q; //creating a quantum register containing 3 qubit
bit[1] c; //Create a classical register containing 1 bit
ry(1.0) q[0];
h q[1]; cx q[1],q[2];
cx q[0],q[1]; h q[0];
cx q[1],q[2]; cz q[0],q[2];
ry(-1.0) q[2]; 
c[0]=measure q[2];
