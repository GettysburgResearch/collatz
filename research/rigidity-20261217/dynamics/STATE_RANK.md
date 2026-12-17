# Linear Hankel rank for the states on a high segment

**PROPOSED written theorem.** Fix a positive odd c. Take either the positive shortcut or its positive odd return map, with the notation
\[
             2^{b_i}x_{i+1}=3^{u_i}x_i+c u_i .
\]
In the shortcut \(b_i=1,\ u_i=x_i\bmod2\). In odd time \(u_i=1,\ b_i=v_2(3x_i+c)\). Write \(\log=\log_2\) and \(\gamma=\log(3/2)\). The following is a rank statement for the **actual integer states**.

Fix \(0<\eta,\delta\le1\), put \(\sigma=\min(\delta,\eta)\), and take
\[
            L=\lceil(1+\delta)H\rceil,\qquad
            R=\lfloor\sigma^2 H/32\rfloor .
\]
For all sufficiently large H in terms of \(c,\delta,\eta\), assume
\[
           x_0\le2^H,\qquad x_i\ge2^{\eta H}\quad(0\le i\le L).
                                                                    \tag{1}
\]
Then
\[
     \boxed{\qquad
        \operatorname{rank}_{\mathbb Q}
           (x_{i+j})_{0\le i\le L-R+1,\ 0\le j<R}=R .
                 \qquad}                                          \tag{2}
\]
In particular no short rational linear recurrence can hold throughout this segment. There is no height restriction on its coefficients. Bounded valuations and simplicity of the segment are unnecessary.

* Let \(h=\log x_N\) at any large record of a fixed trajectory. Take \(L=\lceil5h/4\rceil\) dates back from the record. We have \(N\ge L\) for all large h since \(x_N+c\le(3/2)^N(x_0+c)\). The same growth bound gives
  \[
             x_{N-i}+c\ge (2/3)^i (x_N+c)\qquad(0\le i\le L).
  \]
  Since \(1-5\gamma/4>1/4\), (1) holds on that segment with \(H=h,\ \eta=\delta=1/4\). Thus we have **full width \(\lfloor h/512\rfloor\)** on the last \(L+1\) states. It suffices that \(x_{N-L}\le x_N\). For any escape, a positive upper exponential growth rate gives linear rank in the observation length along a subsequence, and a positive lower exponential rate does so for all large prefix lengths by taking the largest state in the prefix.
* Every sufficiently high minimum X of a future tail on an escape gives full width \(\lfloor(\log X)/32\rfloor\) using \(\lceil2\log X\rceil+1\) states starting there. The same conclusion applies from a large cycle minimum, using further laps if necessary.

Compare the unconditional square-root width on long shortcut prefixes in [Continuation][C], and the high-start rank for clocks and offsets in [D10][D] and [Clocks](CLOCKS.md). The square-root result can be larger on slow escapes. Here the key step transfers a small recurrence of the states to their purely multiplicative factors. The two Hankel determinants of equal minimal order then have identical ratios, even though one sequence is integral and the other has growing binary denominators. The estimates provide no general reason why a trajectory must have low rank.

## 1. Isolating a recurrence of controlled height

Suppose a column dependence in (2) exists. Discard zero coefficients at both ends of its polynomial. If the first nonzero index is s and the resulting degree is d, the segment
\[
       y_i=x_{s+i},\qquad 0\le i<M,\qquad M=L-R+2+d
\]
satisfies a recurrence of order \(1\le d<R\) with both end coefficients nonzero. Degree zero is impossible by positivity. Extend this recurrence uniquely to a two-sided rational sequence y. The extension is algebraic bookkeeping, with no branch assumption off the segment.

Write S for the forward shift and P for the primitive integer minimal polynomial of S on y, of degree \(1\le l\le d\). Thus any rational polynomial Q with \(Q(S)y=0\) is divisible by P over the rationals, by ordinary polynomial division. The constant term is nonzero by invertibility of S. We now show that **P and every primitive integer factor of P** have coefficient height at most
\[
                           2^{\sigma H/2+o(H)} .                  \tag{3}
\]

Take \(D=\lfloor\sigma H/4\rfloor\). Map vectors of length \(D+1\) with integer entries from 0 to \(2^D-1\) to the first l entries of \(Q(S)y\), using the vector as coefficients of Q. All input states used are on the segment. By \(x_i+c\le(3/2)^i(x_0+c)\), each output coordinate takes at most
\[
                   2^{H+\gamma(2R+D)+D+O_c(\log H)}
\]
values. The number of input bits \(D(D+1)\) exceeds l times the displayed exponent for large H. Indeed their respective leading bounds after dividing by \(\sigma^2 H^2\) are \(1/16\) and at most
\[
                   \frac{1+\gamma(2/32+1/4)+1/4}{32}<1/16 .
\]
Subtract a collision. For the resulting nonzero Q the first l entries of \(Q(S)y\) vanish, and \(P(S)\) annihilates this sequence. Its vanishing everywhere follows by propagation in both directions. Hence \(P\mid Q\).

For completeness the Mahler measure of an ordinary polynomial is the absolute leading coefficient times the product of \(\max(1,|\zeta|)\) over its complex roots with multiplicities. By Jensen's formula it is the geometric mean of its absolute value on the unit circle. Each integer factor of Q has measure bounded by that of Q, by multiplicativity and the lower bound one for nonzero integer polynomials. By Gauss's lemma these include P and its primitive integer factors up to sign. Their coefficients are bounded by \(2^D\) times their respective measures by expanding the root products, and the measure of Q is at most \((D+1)2^D\). This proves (3).

## 2. Exact transfer to the multipliers

On the observed y segment, reset the clocks to zero at its start. Write
\[
              B_i=\sum_{k<i} b_{s+k},\quad U_i=\sum_{k<i}u_{s+k},
              \qquad p_i=3^{U_i}/2^{B_i} .
\]
We claim that \(P(S)p=0\) on every available row of the segment.

Fix \(t\) with \(0\le t\le M-1-l\), put \(B'_j=B_{t+j}-B_t,\ U'_j=U_{t+j}-U_t\), and expand
\[
       2^{B'_j}y_{t+j}=3^{U'_j}y_t+c E_j,\qquad
       E_j=\sum_{0\le i<j}u_{s+t+i}\, 3^{U'_j-U'_{i+1}}2^{B'_i}.
\]
All terms here are integers and \(0\le E_j\le l3^l 2^{B'_j}\) for \(j\le l\). The integer
\[
                       I=\sum_{j=0}^l P_j 3^{U'_j} 2^{B'_l-B'_j}
\]
must be zero. Indeed the recurrence for y gives
\[
              |I|\le c(l+1)^2\|P\|_\infty 3^l 2^{B'_l}/y_t .
\]
Even for unbounded individual valuations the last ratio satisfies
\[
        \frac{2^{B'_l}}{y_t}
           =\frac{3^{U'_l}}{y_{t+l}}
                \prod_{\substack{0\le j<l\\u_{s+t+j}=1}}
                              (1+c/(3y_{t+j}))
           \le 2\cdot 3^l 2^{-\eta H}
\]
for large H by (1). Consequently
\[
          |I|\le 2^{\sigma H/2+(\log 9)R-\eta H+o(H)}<1 .
\]
Dividing the equation \(I=0\) by \(2^{B'_l}\) and multiplying by \(p_t\) gives the claim.

Extend p to a two-sided recurrence using P. Its primitive integer minimal polynomial F divides P and has degree \(1\le e\le l\), since \(p_0=1\). Choose signs so \(P=F A\) with \(A\in\mathbb Z[X]\), and put \(z=A(S)y\). The minimal polynomial of z is exactly F up to scalar. In fact \(G(S)z=0\) implies \(P\mid G A\) and therefore \(F\mid G\), and clearly \(F(S)z=0\). This step works also with repeated factors. By (3) A has small coefficients.

## 3. Comparing binary orders of equal-size determinants

For \(f=p,z\) define
\[
           D_f(t)=\det(f_{t+i+j})_{0\le i,j<e}.
\]
Each determinant is nonzero, since a linear dependence at t would give a polynomial of degree below e annihilating f on e consecutive dates, hence everywhere by its reversible recurrence. Moving the columns one place by that recurrence gives
\[
           \frac{D_z(t+1)}{D_z(t)}
             =(-1)^e\frac{F_0}{F_e}
             =\frac{D_p(t+1)}{D_p(t)} .                           \tag{4}
\]
Choose \(T=M+1-l-e\), so \(T\ge L-3R\). All the entries for t equal to 0 or T in both determinants use observed data. In particular
\[
                 T+2e-2+\deg A=M-1.
\]
Thus \(D_z(0),D_z(T)\) are nonzero integers.

For p the denominator bound gives
\[
                       v_2(D_p(0))\ge-eB_{2e-2}.
\]
At T factor \(p_T\) from every row. The remaining matrix has dyadic rational entries of absolute value at most \((3/2)^{i+j}\), so its determinant has absolute value at most \(e!(3/2)^{e(e-1)}\). A nonzero dyadic rational u satisfies \(v_2(u)\le\log |u|\). Therefore
\[
               v_2(D_p(T))\le-eB_T+\log(e!)+\gamma e(e-1).
\]
All \(b_i\ge1\), and \(T\ge2e-2\). Subtract these inequalities and use (4) and the integrality at T to obtain
\[
 \begin{split}
    \log|D_z(0)|
       &\ge v_2(D_z(0))\ge v_2(D_p(0))-v_2(D_p(T))\\
       &\ge e\big(T-(2+\gamma)(e-1)-\log e\big).                   \tag{5}
 \end{split}
\]
In the other direction, each entry of \(D_z(0)\) uses y up to index \(l+e-2\), hence x up to index at most \(3R\). By (3) the determinant bound from ordinary absolute values is
\[
                \log |D_z(0)|
                \le e\big(H+3\gamma R+\sigma H/2+o(H)\big),
\]
including the polynomial factors in R and \(e!\) in the error. Comparing with (5) gives
\[
              \delta H\le(5+4\gamma)R+\sigma H/2+o(H).
\]
This is impossible since \(R\le\sigma^2H/32,\ \delta\ge\sigma\), and \((5+4\gamma)/32+1/2<1\). This proves (2).

For the c=5 shortcut the positive cycle \(1,4,2\) has bounded rank and does not obey a growing floor of the stated type. The proof permits bounded cycles and arbitrary large rank. No claim of eventual descent follows.

[C]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/powers/CONTINUATION.md
[D]: https://github.com/GettysburgResearch/collatz/blob/d9bf978c07c552675232707dce3df2209829e97d/research/nine-escape-20261217/dependence/HANKEL.md
