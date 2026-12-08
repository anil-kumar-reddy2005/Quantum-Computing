//Using x gate
OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[1] q; //creating a quantum register containing 1 qubit
bit[1] c; //Create a classical register containing 1 bit
x q[0];
c=measure q;
