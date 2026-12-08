//BELL States
OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[2] q; //creating a quantum register containing 2 qubit
bit[2] c; //Create a classical register containing 2 bit
//extra gates here (see table)
 h q[0];
 cx q[0],q[1];
 x q[0];
 x q[1];
 x q[0]; x q[1];
c=measure q;
