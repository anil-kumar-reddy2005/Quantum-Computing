//Visualize the Bolch Sphere 
OPENQASM 3.0;
include "stdgates.inc"; //import standard gates such as x,h,s

qubit[1] q; //creating a quantum register containing 1 qubit
bit[1] c; //Create a classical register containing 1 bit
ry(pi/3) q[0]; //tilt 60 degrees
rz(pi/2) q[0]; //spin around vertical
c=measure q;
