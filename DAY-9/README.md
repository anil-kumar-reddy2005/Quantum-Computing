# Day 9 – Shor's Algorithm | Quantum Computing Internship

## Overview

As part of my 4-month Quantum Computing internship represented by **GMR Institute of Technology (GMRIT)**, Day 9 focused on understanding **Shor's Algorithm** in detail.

Shor's Algorithm is one of the most important quantum algorithms. It is designed to factor large integers efficiently using quantum computing techniques.

It demonstrates how quantum computing can solve certain mathematical problems much faster than known classical algorithms.

---

## 1. Introduction to Shor's Algorithm

Shor's Algorithm was developed by Peter Shor in 1994.

It is a quantum algorithm used for integer factorization.

**Integer factorization** means breaking a number into its smaller prime factors.

For example:

\[
15 = 3 \times 5
\]

Here, 3 and 5 are the prime factors of 15.

Finding the prime factors of very large numbers is computationally difficult for classical computers.

Shor's Algorithm uses quantum computing to solve this problem efficiently.

### Why Do We Need Shor's Algorithm?

- To understand quantum integer factorization.
- To explore quantum speedup.
- To understand the relationship between quantum computing and mathematics.
- To study the future impact of quantum computing on cryptography.
- To understand how quantum and classical computation work together.

---

## 2. Mathematical Foundation of Shor's Algorithm

Shor's Algorithm converts the integer factorization problem into a mathematical problem called **Period Finding**.

Suppose we want to factorize a number N.

First, select a number a such that:

\[
1 < a < N
\]

and

\[
gcd(a,N)=1
\]

Next, consider the function:

\[
f(x)=a^x \bmod N
\]

This function produces repeating values.

The smallest positive integer r satisfying:

\[
a^r \bmod N=1
\]

is called the **period or order** of a modulo N.

Finding this period is the main quantum part of Shor's Algorithm.

---

## 3. Important Concepts Behind Shor's Algorithm

### A. Integer Factorization

Integer factorization means expressing a composite number as a product of smaller prime numbers.

Example:

\[
15=3\times5
\]

Shor's Algorithm is designed to factor large composite integers.

### B. Modular Arithmetic

Modular arithmetic deals with the remainder after division.

Example:

\[
2^1 \bmod 15=2
\]

\[
2^2 \bmod 15=4
\]

\[
2^3 \bmod 15=8
\]

\[
2^4 \bmod 15=1
\]

The values repeat after a particular number of steps.

### C. Period Finding

Period finding identifies when the modular exponentiation function starts repeating.

For example:

\[
2^x \bmod 15
\]

| x | Result |
|---|---|
| 0 | 1 |
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 1 |
| 5 | 2 |
| 6 | 4 |
| 7 | 8 |

The period is:

\[
r=4
\]

### D. Quantum Fourier Transform (QFT)

The Quantum Fourier Transform is an important quantum operation used to extract periodic information from a quantum state.

It transforms quantum amplitudes into a frequency representation.

In Shor's Algorithm, QFT helps identify information about the period of the modular function.

### E. Classical Post-Processing

After obtaining measurement results from the quantum circuit, classical mathematical techniques are used to estimate the period.

Continued fractions help recover a candidate period from the measured information.

### F. Greatest Common Divisor (GCD)

The GCD is the greatest positive integer that divides two numbers without leaving a remainder.

It is used to calculate the factors after finding a suitable period.

The factor calculation is:

\[
p=gcd(a^{r/2}-1,N)
\]

\[
q=gcd(a^{r/2}+1,N)
\]

These calculations can produce non-trivial factors when the selected values satisfy the required conditions.

---

## 4. Step-by-Step Working of Shor's Algorithm

Shor's Algorithm combines quantum and classical computation.

**Step 1: Select the Number**

Choose a composite number N that needs to be factorized.

**Step 2: Select a Random Number**

Choose a number a such that:

\[
1<a<N
\]

Check that:

\[
gcd(a,N)=1
\]

**Step 3: Period Finding**

Use quantum computation to find the period r of:

\[
f(x)=a^x\bmod N
\]

**Step 4: Apply Quantum Fourier Transform**

Use QFT to extract periodic information from the quantum state.

**Step 5: Measure the Quantum Register**

Measure the quantum register to obtain information that helps estimate the period.

**Step 6: Classical Post-Processing**

Use continued fractions and classical calculations to estimate the period r.

**Step 7: Calculate GCD**

Calculate:

\[
gcd(a^{r/2}-1,N)
\]

and

\[
gcd(a^{r/2}+1,N)
\]

**Step 8: Obtain the Factors**

If the calculated values are non-trivial factors, the factorization is complete.

If not, choose another value of a or repeat the procedure.

---

## 5. Example – Factorization of 15

Let's understand Shor's Algorithm using a simple example.

Assume:

\[
N=15
\]

Choose:

\[
a=2
\]

First, calculate:

\[
gcd(2,15)=1
\]

Now find the period:

\[
f(x)=2^x\bmod15
\]

| x | 2^x mod 15 |
|---|---|
| 0 | 1 |
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 1 |

The value repeats at x = 4.

Therefore:

\[
r=4
\]

Now calculate:

\[
a^{r/2}=2^{4/2}
\]

\[
=2^2=4
\]

Calculate the first factor:

\[
p=gcd(4-1,15)
\]

\[
p=gcd(3,15)=3
\]

Calculate the second factor:

\[
q=gcd(4+1,15)
\]

\[
q=gcd(5,15)=5
\]

### Final Result

\[
\boxed{15=3\times5}
\]

<badge color="success">Factorization successful</badge>

We successfully obtained the two prime factors of 15.

Note: This is a simplified mathematical demonstration of the period-finding and GCD stages. An actual quantum implementation uses quantum registers and QFT to estimate the period.

---

## 6. Role of Quantum Fourier Transform (QFT)

QFT is one of the most important components of Shor's Algorithm.

Its main purpose is to help extract periodic information from quantum states.

### Why Is QFT Important?

- Helps identify periodic patterns.
- Converts phase information into measurable outcomes.
- Supports period estimation.
- Plays an important role in quantum phase estimation.

Without the period-finding process, Shor's Algorithm cannot perform its main factorization task.

---

## 7. Applications of Shor's Algorithm

### A. Cryptography

Shor's Algorithm has a major impact on modern cryptography because it can efficiently factor large integers on a sufficiently capable fault-tolerant quantum computer.

### B. RSA Security

RSA encryption relies on the computational difficulty of factoring large composite integers.

A sufficiently powerful quantum computer running Shor's Algorithm could break RSA's mathematical security assumption.

### C. Information Security

It highlights the need for quantum-resistant cryptographic methods.

### D. Quantum Research

It helps researchers understand the practical power and potential applications of quantum algorithms.

---

## 8. Classical Computing vs Quantum Computing

| Classical Approach | Quantum Approach |
|---|---|
| Uses classical mathematical factorization methods | Uses quantum period finding |
| Relies on classical computation | Combines quantum and classical computation |
| No QFT operation | Uses Quantum Fourier Transform |
| Does not use quantum superposition | Uses quantum superposition and interference |

Shor's Algorithm provides a significant theoretical speedup over the best-known classical factoring algorithms for sufficiently large inputs.

---

## 9. Key Learnings from Day 9

- Understood the introduction and importance of Shor's Algorithm.
- Learned the mathematical foundation of integer factorization.
- Explored modular arithmetic.
- Understood period finding and its importance.
- Learned about Quantum Fourier Transform (QFT).
- Explored the step-by-step working of Shor's Algorithm.
- Understood classical post-processing.
- Practised GCD-based factor calculation.
- Explored the impact of quantum computing on modern cryptography.

---

## 10. Conclusion

Day 9 was an interesting learning experience in my Quantum Computing journey.

Understanding Shor's Algorithm helped me learn how quantum computing can solve complex mathematical problems through period finding and how quantum and classical techniques work together.

The example of factorizing 15 helped me understand the mathematical process behind the algorithm.

This session also gave me a better understanding of why quantum computing is important for the future of cryptography and information security.

Looking forward to learning more quantum algorithms and exploring their practical implementations.

---

## Internship Details

- **Institution:** GMR Institute of Technology (GMRIT)
- **Training Partner:** TekWorks
- **Internship Duration:** 4 Months
- **Domain:** Quantum Computing
- **Trainer:** Mr. Suhel Shaik
- **Day:** 09
- **Main Topic:** Shor's Algorithm

---

**Learning Never Stops! 🚀**

#QuantumComputing #ShorsAlgorithm #QuantumAlgorithms #QuantumFourierTransform #Cryptography #GMRIT #TekWorks #Internship #LearningJourney
