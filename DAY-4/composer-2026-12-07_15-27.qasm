OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[1] q; //creating a quantum register containing 1 qubit
bit[1] c; //Create a classical register containing 1 bit
x q[0];   //|1> //Apply x gate and changes 0 to 1
//h q[0];  //|+> //Applies hardmad gate and creates superposition
//x q[0]; h q[0];  //|-> //Applies x gate and follows h gate and creates minus gate
//h q[0]; s q[0];  //i> //Applies h gate and follows s gate and create imaginary gate
c=measure q;
