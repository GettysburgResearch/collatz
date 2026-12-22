# Three exchanges with one reference word

**FINITE EXAMPLE.** This is a direct check of the algebra in [GLOBAL §§4–5](../GLOBAL.md) with small constants found by search. It uses literal controls and does not test the asymptotic sampler or the probability bounds. Write $T(x)=(3^e x+e)/2$ with $e=x\bmod2$, and $Q_t$ for the number of odd departures. Computation over $\mathbb Z[1/3]$ uses the ordinary parity rule. We also verify the two final positive-integer questions.

Use three slots initially represented by $3^i V$, $i=0,1,2$, with $V=481836375334$. Each gate gets fourteen steps. The coefficient at its entrance fits in five bits. Write
$$
 Y_i(t)=T^t(3^iV),\qquad a_i(t)=i+Q_t(3^iV).
$$

| Date $t$ | Pair | $a_0(t),a_1(t),a_2(t)$ | Lower exponent $a$ | Coefficient $c$ |
|---:|---|---|---:|---:|
| 0 | 0 and 1 | 0, 1, 2 | 0 | 1 |
| 14 | 1 and 2 | 7, 8, 9 | 8 | 24 |
| 28 | 0 and 1 | 12, 13, 14 | 12 | 2 |

At each date and for each control bit $u$, let $\pi$ exchange the indicated slots when $u=1$ and fix all others. For each $i$ define $X=Y_i(t)+3^{a_i(t)-a}cu$. Direct iteration verifies
$$
 T^{14}(X)=Y_{\pi(i)}(t+14),\qquad
 a_i(t)+Q_{14}(X)=a_{\pi(i)}(t+14).
$$
The second equality promotes the first to an identity on all later common lifts. The three additions to the initial variable are therefore $2^t3^{-a}cu$ at their indicated dates, independently of which slot a label occupies. The companion script tests all eight control strings from all three input slots at all three gate boundaries, adding the terms successively to check the reference match before each future correction.

For controls $x,y,x$ the initial label zero ends in slot two exactly when $xy=1$ and in slot zero otherwise. The reference pairs (value, exponent) at date 42 for those slots are $(14148197,17)$ and $(382001318,20)$. The two-record rules of [COMPILER §2](COMPILER.md) take five more steps with a common lift. The resulting clean launch is
$$
 Z=114831045664038+
          \left(1+\frac{2^{29}}{3^{12}}\right)x+
          \frac{24\cdot 2^{14}}{3^8}y .
$$
For all four settings
$$
             Q_{47}(Z)=20,\qquad T^{47}(Z)=2844949868-xy .
$$
Thus the same fixed affine expression realizes the readout. Run `python3 -B overlay.py` beside [replay.py](replay.py) and [xor_rows.py](xor_rows.py) to check every displayed identity and both binary-length wrappers by exact iteration. The rational expression is first reduced modulo a sufficient power of two for the desired wrapper.
