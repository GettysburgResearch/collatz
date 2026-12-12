# How much harmonic mass has reached 1?

**Proposed written theorem.** Use \(T(2u)=u,\ T(2u+1)=3u+2\)
on positive integers and \(\tau(x)=\inf\{n\ge0:T^n x=1\}\), allowing
infinity. Consider the **finite** quantity
\[
 c=\tfrac12\ln(4/3),\qquad
 G_n=cn-\sum_{\tau(x)\le n}1/x .
\]
All terms in the sum have \(x\le2^n\). Also put
\(a_n(x)=2(T^nx\bmod2)-1\), \(L_n=\sum_{x\ge1}a_n(x)/x\)
in natural order as in [the terminal bit test](ONEBIT.md).
Our conclusions are as follows.

1. \(G_n\) has a limit in \(\mathbb R\cup\{+\infty\}\).
   In particular the mass that has arrived is at most \(cn+O(1)\).
2. If the limit is finite, **every start hits 1**, and \(L_n\)
   converges separately along the two parities of n.
3. If \(G_n\to+\infty\), then
   \[
      1/7\le\liminf L_n/G_n\le\limsup L_n/G_n\le1 .
   \]
   The lower bound improves to \(\ln(4/3)/\ln3\) if every start hits 1.
4. If h is the logarithmic density of starts avoiding 1 then
   \(G_n/n\to ch\), with \(h>0\) whenever even one start avoids 1.
   In particular the assertion \(G_n=o(n)\) is equivalent to Collatz.

The first-period signed sum in [ONEBIT](ONEBIT.md) differs from
\(L_n\) by \(O(1)\). Even a bounded upper subsequence of **either**
finite test forces the finite-limit alternative. We do not know how
to exhibit such a subsequence. The case \(G_n\to+\infty,\ G_n=o(n)\)
is left open. It would mean universal convergence to 1 with an
unbounded deficit in harmonic mass.

The main step is an approximation by a sum of **nonnegative** terms
with a one-time deduction per start. We use the proposed ternary
transfer estimate and its external inputs as in [ONEBIT](ONEBIT.md).
The argument for the existence of the extended limit does not need
a density theorem.

## 1. A positive kernel

Write
\[
 e(y)=\sum_{Tx=y}1/x-1/y
     =-\frac1{2y}+\mathbf1_{y\equiv2\bmod3}\frac3{2y-1},\qquad
 b_m(y)=\mathbf1_{\tau(y)>m},\quad D_n(y)=\min(n,\tau(y)).
\]
The sum of e is c. Write \(\langle e,f\rangle\) for the sum of
\(e(y)f(y)\) in increasing y. For \(m\ge1\), membership of \(Tx\)
in the set of starts hitting by m is equivalent to membership of x
in the set hitting by \(m+1\), including \(x=1\). Therefore
\[
 \langle e,b_m\rangle=c-\sum_{\tau(x)=m+1}1/x,\qquad
 \sum_{m=1}^{n-1}\langle e,b_m\rangle=G_n+3/2-c .                    \tag{1}
\]
In particular \(\langle e,D_n\rangle=G_n+\text{constant}\) for
\(n\ge1\). On the octave \([2^i,2^{i+1})\) there is no visit to 1
before \(t=\lfloor i/4\rfloor\) for large i. Thus \(b_m\) is
determined by the state after t steps, also when \(m<t\), in which
case the answer is always one. By [the short prefix bound (6)](../pointwise/Pointwise63Atoms.md)
and the \(O(y^{-2})\) residual of e, on **every subinterval** of
this octave the signed sum for \(b_m\) costs \(O_A((1+i)^{-A})\)
uniformly in m, for any fixed A. This also gives
\(\langle e,b_m\rangle\to\langle e,\mathbf1_{\tau=\infty}\rangle
=ch\) by [ONEBIT, §2](ONEBIT.md). Averaging (1) proves conclusion 4,
including the positivity statement by the density input there.

Use \(H\ge8,\ \psi(y)=H/(H+y),\ v_x=(3x+1)/2\) for all x, and put
\[
 \begin{split}
 W_H(x)&=\psi(v_x)/x,\\
 K_H(x)&=\frac{-\psi(x)/2+\psi(v_x)-\psi(v_{2x})/2}{x}\\
 &=\frac{H(4Hx-2H-7x-1)}
        {2x(H+x)(2H+3x+1)(2H+6x+1)}
   \asymp\frac{H^2}{(H+x)^3}.                                    \tag{2}
 \end{split}
\]
In particular K is strictly positive, since \(4Hx-2H-7x-1\ge Hx\).
For functions \(f_m\) satisfying
\(f_m(Tx)=f_{m+1}(x),\ f_{m+1}(2x)=f_m(x)\), and with at most
logarithmic growth in x for fixed m, the following is exact:
\[
 \langle e,\psi f_m\rangle
  =\sum_x K_H(x) f_m(x)+
     \sum_x W_H(x)(f_{m+1}(x)-f_m(x)).                            \tag{3}
\]
Indeed even sources contribute half the original sum with weight
\(\psi(x)/x\). Write the odd sources as all x with weight \(W_H(x)\)
minus the even terms of this latter sum. Use the second identity
on those even terms and subtract the original sum. All the sums
are absolutely convergent after smoothing.

For \(f_m=b_m,\ m\ge1\) the relations hold. On octave i the extra
factor \(1-\psi\) costs \(O(\min(1,2^i/H))\) by partial summation.
Hence (1) and (3) give, for \(H=2^j,\ j\ge3\),
\[
 c-\sum_{\tau=m+1}1/x
   =\sum_xK_H(x)b_m(x)-\sum_{\tau=m+1}W_H(x)+O_A(j^{-A}) .         \tag{4}
\]
This application of (3) has a potentially substantial negative
term. We retain its **exact date**.

## 2. Charging each arrival just once

For \(m\ge3^4\) use \(j=j(m)=\lfloor m^{1/4}\rfloor,\ H_m=2^j\).
Each complete block \(I_i=[i^4,(i+1)^4)\) has length comparable
to \(i^3\). Define
\[
 P_n=\sum_{3^4\le m<n}\sum_xK_{H_m}(x)b_m(x),\quad
 E_n=\sum_{3^4\le m<n}\sum_{\tau=m+1}W_{H_m}(x)
\]
and \(P_{n,i}\) by restricting the m sum in \(P_n\) to \(I_i\).
Both P and E are nondecreasing. By (4) the sequence
\(G_n-P_n+E_n\) converges to a finite number since the errors
are summable. We show
\[
                     E_n\ll 1+\sum_{i\ge3}P_{n,i}/i .              \tag{5}
\]
Each x enters E at most once. Write j for the block on entry.

* If \(x<2^j\), put \(i=\lfloor\log_2 x\rfloor<j\).
  For \(i\ge3\) the whole block \(I_i\) has already contributed
  at least a constant times \(i^3/x\) to P for this x, by (2)
  and survival on that block. The deduction is at most \(1/x\).
  Small x cost a bounded total.
* For \(2^j\le x\le j^2 2^j\), use the whole previous block
  \(I_{j-1}\), omitting bounded initial j. Its contribution from x
  is \(\gg j^3 2^{2j}/x^3\). The deduction is
  \(\ll 2^j/x^2\), at most a constant times \(1/j\) of that
  contribution.
* For \(x>j^2 2^j\), all deductions in the block together cost
  \(O(j^{-2})\), summable in j. Here it is essential that a start
  cannot appear at two dates.

This proves (5). If P is bounded, E is bounded and \(G_n\) has a
finite limit. Otherwise \(E_n=o(P_n)\) by discarding a fixed number
of initial blocks and then increasing that number. Thus \(G_n\sim
P_n\to+\infty\). This proves conclusion 1. A finite limit forces
universal arrival by conclusion 4.

We also need a boundary estimate at time l for
\(j=\lfloor l^{1/4}\rfloor,\ H=2^j\):
\[
 M_l(H)=\sum_x W_H(x)b_l(x)=o(1+P_l).                              \tag{6}
\]
Use the same three ranges with the indicated j and every x still
alive. For the first range the bound from blocks \(i\ge3\) is
\(O(\sum_{3\le i<j}P_{l,i}/i^3)\), for the second it is
\(O(P_{l,j-1}/j)\), and for the third \(O(j^{-2})\).
If P is bounded, every fixed x has arrived by sufficiently large l.
Remove a fixed initial set of octaves before making the estimate and
then enlarge it. If P diverges the fixed octaves cost only \(O(1)\).
This proves (6) in both cases.

## 3. Comparing with the last bit

If some start never hits 1, conclusions 3 and 4 follow from
[ONEBIT, (2)](ONEBIT.md) and (1) above, since
\(\ln 2\,(1-\tfrac12\log_2 3)=c\). For the remainder assume
**all** starts hit 1. Define
\[
 w_n(x)=T^{D_n(x)}x,\quad
 C_n(x)=\sum_{i<D_n(x),\ T^ix\ {\rm odd}}
                      \ln(1+1/(3T^ix)),\qquad
 F_n(x)=\sum_{i<n}a_i(x).
\]
Write \(\lambda=\ln(4/3)/\ln3,\ \beta=2/\ln3\).
Multiplication of the actual steps, followed by alternation after
arrival, gives
\[
 F_n=\lambda D_n+
        \beta(\ln w_n-\ln x-C_n)+\epsilon_n,\qquad
 \epsilon_n=\mathbf1_{\tau\le n,\ n-\tau\ {\rm odd}} .              \tag{7}
\]
All departures before the first visit are distinct. Thus
[the reciprocal estimate](OCCUPATION.md) gives \(C_n=O(1)\)
uniformly, with no hypothesis on the length of the path.

We justify taking the signed sum with e in (7). On octave i take
\(t=\lfloor i/4\rfloor\) as before.

* The sum \(\langle e,\ln x\rangle\) converges by partial summation
  using the periodic leading discrepancy. The sums for
  \(C_n,\epsilon_n\) have tails decreasing faster than any
  power of the octave number, uniformly in n. Indeed the first
  \(\min(n,t)\) terms of \(C_n\) cost \(O(i2^{t-i})\). Everything
  remaining in both tests is bounded and determined by the state
  after t steps. Thus \(\langle e,C_n\rangle\) converges to a
  finite number as n increases and \(\langle e,\epsilon_n\rangle\)
  has finite limits separately on the two parities by pointwise
  convergence and the uniform tails.
* On every subinterval of octave i the signed sum for \(\ln w_n\)
  costs \(O_A((1+n+i)(1+i)^{-A})\). For \(n\ge t\) use the same
  prefix argument and the bound \(\ln w_n\le\ln x+n\ln2\). For
  \(n<t\), there has been no hit. In each class modulo \(2^n\),
  \(T^n x\) increases affinely, and the periodic leading discrepancy
  \(d(y)=-1/2+(3/2)\mathbf1_{y\equiv2\bmod3}\) has bounded partial
  sums on that progression. Partial summation against
  \((\ln T^nx)/x\) costs \(O((1+i)2^{-i})\) per class by monotonicity
  of the two factors separately. The residual is harmless.

Recall \(L_n=L_0+\langle e,F_n\rangle\) by [ONEBIT, (3)](ONEBIT.md).
Consequently
\[
           L_n=\lambda G_n+\beta\langle e,\ln w_n\rangle+u_n,       \tag{8}
\]
where \(u_n\) has finite limits separately on the two parities.

## 4. A nonnegative term for the remaining height

Fix \(0<\delta<1\), put \(l=\lfloor\delta n\rfloor\) and
\(H=2^{\lfloor l^{1/4}\rfloor}\). Keep this H fixed over
\(l\le m\le n\). The second bound of §3 and partial summation give
\(\langle e,(1-\psi)\ln w_n\rangle=o(1)\) by taking A large.
Apply (3) to \(f_n=\ln w_n\), which obeys both relations for
\(n\ge1\), including at \(x=1\). Its one-step difference in
absolute value is at most \((\ln2)b_n\). Hence
\[
 \langle e,\ln w_n\rangle=Z_n+O(M_l(H))+o(1),\qquad
                  Z_n=\sum_x K_H(x)\ln w_n(x)\ge0 .               \tag{9}
\]
Summing (4) with this fixed H gives
\[
 \sum_{m=l}^{n-1}\sum_x K_H(x)b_m(x)
     =G_n-G_l+\sum_{l<\tau(x)\le n}W_H(x)+o(1)
     \le G_n-G_l+M_l(H)+o(1).                                     \tag{10}
\]
For \(x\le e^{\sqrt n}\), use \(Tx+1\le(3/2)(x+1)\) to get
\[
  \ln w_n(x)\le
   \frac{n\ln(3/2)+\sqrt n+1}{n-l}\sum_{m=l}^{n-1}b_m(x).
\]
This holds because an arrival by n gives zero on the left and a
surviving x contributes at every date. Above the cutoff,
\(K_H(x)\ll H^2/x^3\) and \(\ln w_n(x)\le\ln x+n\ln2\) give
an \(o(1)\) total cost.

When P is bounded, (6), (9), (10) imply
\(\langle e,\ln w_n\rangle\to0\). This proves conclusion 2 by (8).
When P diverges, \(G_n\sim P_n\) and \(G_l\) is bounded below.
Since \(P_l\le P_n\), the same estimates give
\[
 0\le\liminf\frac{\langle e,\ln w_n\rangle}{G_n}
 \le\limsup\frac{\langle e,\ln w_n\rangle}{G_n}
 \le \frac{\ln(3/2)}{1-\delta}.
\]
Let \(\delta\downarrow0\) and use
\(\lambda+\beta\ln(3/2)=1\) in (8), proving conclusion 3.

## Verification boundary

[Delay.lean](Delay.lean) checks the stopping rule, both survival
identities, the cleared kernel formula and positivity, and the local
split in (4). It also proves the finite fallback bound
\(D_n(x)\le7F_n(x)+2h,\ F_n(x)\le D_n(x)+1\) when \(x^4\le2^h\),
valid even in the presence of other cycles. The infinite series,
asymptotic analysis and external inputs are written mathematics.
No boundedness of P or sublinear growth of G has been established.
