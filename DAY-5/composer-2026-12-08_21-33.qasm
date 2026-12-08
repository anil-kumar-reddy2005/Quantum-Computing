//Using GHZ gate
OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[3] q; //creating a quantum register containing 3 qubit
bit[3] c; //Create a classical register containing 3 bit
h q[0];
cx q[0],q[1];
cx q[0],q[2];
c=measure q;
