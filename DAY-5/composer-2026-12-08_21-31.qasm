//Using hadamard gate
OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[2] q; //creating a quantum register containing 1 qubit
bit[2] c; //Create a classical register containing 1 bit
h q[0];
cx q[0],q[1];
c=measure q;
