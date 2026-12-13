# A three-window obstruction at the critical slope

**Proposed written theorem with one Diophantine input.**
Write \(a=\log 2,\ b=\log3,\ \alpha=a/b\), with h binary
entropy in nats. Let \(\mathcal X_k\) be positive integers in
any interval of length \(2^k e^{o(k)}\). Suppose their physical
shortcut words satisfy
\[
       Q_j=\alpha j+o(k)\qquad(0\le j\le\lfloor3k/2\rfloor)
                                                                    \tag{1}
\]
uniformly. There is no upper bound on the height of the
interval and no common endpoint is required. Then
\[
 \boxed{\displaystyle
 \limsup_k \frac{\log|\mathcal X_k|}{k}\le
 h(\alpha)-\frac14\big[\,2\alpha-1-2(a-h(\alpha))\,\big]^2
 =0.64919655\ldots .}                                              \tag{2}
\]
As an exponent of interval length the bound is
\(0.93659265\ldots\). The initial k bits alone give
\(h(\alpha)/a=0.94995552\ldots\).
The new bound uses three consecutive windows of k/2 bits.
The past trit address and the future binary address differ
by an additive translation that encodes the middle window.

The Diophantine input is the Subspace Theorem with finite
places as stated in
[Evertse and Ferretti, §1.1, inequality (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
It enters only in §1. There is no claim of an effective
threshold for (2).

This calculation overlaps the arithmetic in
[PR 234, KERNEL §§1–2](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/KERNEL.md)
and the subsequent
[BIAS](https://github.com/GettysburgResearch/collatz/blob/88e89e1291d5dfb5d6bf8dc8f60e327bd98e9431/research/delayed-parity-20261212/slopes/BIAS.md).
Here we include a fixed intervening word M and give a
conditional entropy version. [TRANSFERS](TRANSFERS.md)
uses their signed estimate to improve the numerical bounds
and extends the arithmetic to arbitrary prescribed pieces.

## 1. An injective translation up to negligible multiplicity

For a word V write \(D_V\) for its integer numerator, so
\(2^{|V|}X_{\rm end}=3^{q_V}X_{\rm start}+D_V\), as in
[BINARY §1](BINARY.md). Work with three words \(A,U,B\)
in physical order and allow also a **fixed** word M
between A and U. We use a parameter n tending to infinity
with all lengths \(O(n)\). All grades are fixed for the moment.
Set
\[
   P_0=2^{|M|},\quad P=P_0 2^{|U|},\quad
   H=3^{q_M+q_U},\quad N=2^m,\quad m=|B|,\quad Q=3^{q_A}.
\]
Assume \(m\asymp n,\ \log Q=\log N+o(n)\) and
\[
                          D_U\le N e^{o(n)} .                    \tag{3}
\]
We write \([z]_L\) for the least nonnegative representative
of a residue. For any legal path let X be the state just
after A and X' the state just before B. Then
\[
 X=V+P Y,\qquad X'=C+H Y,\qquad
 V=[X]_P,\qquad C=(H V+D_{M U})/P .                              \tag{4}
\]
Here V and C depend only on M and U. Congruence modulo P
of the starting states is equivalent to agreement of the
physical words of that length. Define
\[
        T(U)=[H^{-1} C]_N-[P^{-1}V]_Q
\]
as an **ordinary integer**, using the indicated modular
inverses. We claim the multiplicity of U at any given
\([T(U)]_N\) is \(\exp(o(n))\), uniformly. The fixed M
can range over arbitrary words of length \(O(n)\).

First consider a collision for the ordinary integer T
between distinct U and \(\widetilde U\), keeping M fixed.
The differences of the two bracketed residues agree in
the integers at some d with \(|d|<\min(N,Q)\).
For suitable integers h and k we therefore have, writing
\(\Delta\) for the difference in the same order,
\[
     \Delta C=H d-N h,\qquad \Delta V=P d-Q k,\qquad
     P_0\Delta D_U=H Q k-P N h .                                 \tag{5}
\]
The last equality follows from (4) and
\(D_{M U}=3^{q_U}D_M+P_0D_U\).
Since \(P_0\) is a power of two, \(P_0\mid k\).
Moreover \(|k|\le2P\), by \(|\Delta V|<P\) and \(|d|<Q\).
Thus
\[
        X_1=H Q(k/P_0),\quad X_2=2^{|U|}N h,\quad
        X_1-X_2=\Delta D_U\ne0,\quad |k/P_0|\le 2^{|U|+1}.        \tag{6}
\]
The nonzero assertion uses binary triangularity at fixed
grade, as in [BINARY §5](BINARY.md).

Fix \(\epsilon>0\). No such collision with
\[
                     |\Delta D_U|\le N e^{-\epsilon n}          \tag{7}
\]
is possible for sufficiently large n. Otherwise neither
\(X_1\) nor \(X_2\) can be zero by (6)–(7) and
\(Q=N e^{o(n)}\), and \(X_1/X_2\to1\).
Take the forms \(X_1,X_1-X_2\) at infinity and the two
coordinate forms at 2 and 3. Their product of absolute values
over these three places is at most
\[
  \frac{|X_1|\,|\Delta D_U|}{2^{|U|}N\,H Q}
                     \le 2e^{-\epsilon n}.
\]
For completeness, divide the integer pair by its gcd to
obtain a primitive pair. The product cannot increase, since
any prime factor of the gcd outside the three places only
reduces the product under division, and factors 2 or 3
cancel. The primitive height is at most \(\exp(C_* n)\)
for a fixed \(C_*\), by (6)–(7). Thus the product is below
height to a fixed negative power eventually. Equivalently,
after dividing by the squared local max norms this is the
Subspace Theorem inequality with exponent less than \(-2\).
The theorem puts all such pairs on finitely many rational
lines. Convergence of the ratios to one then forces
\(X_1=X_2\) eventually, impossible.

By (3) and (7), a fiber of T has size at most
\(\exp(\epsilon n+o(n))\). Passing to \([T]_N\) costs at
most \(2+Q/N=\exp(o(n))\) lifts. Sending \(\epsilon\)
to zero proves the claim. This argument also shows true
injectivity for ordinary T when (3) is strengthened to
\(D_U\le N e^{-\epsilon n}\) for a fixed positive \(\epsilon\).

## 2. The information from the three windows

Assume in addition that the state X is restricted to an
interval of length \(P N e^{o(n)}\). Put
\[
      Z=[P^{-1}X]_Q,\qquad R=[H^{-1}X']_N,\qquad
      T_0=[T(U)]_N,\qquad S=[R-T_0]_N .
\]
Z is determined by A by the forward formula at grade \(q_A\).
R determines B and conversely. Indeed a parity word of
length m encodes the initial state modulo \(2^m\).
By (4),
\[
         R=[Y+[H^{-1} C]_N]_N,\qquad
         Z=[Y+[P^{-1} V]_Q]_Q,\qquad
         S=[Z+Q j]_N,\quad j=\left\lfloor
                    \frac{Y+[P^{-1}V]_Q}{Q}\right\rfloor .     \tag{8}
\]
The possible j lie in an interval of \(\exp(o(n))\) integers,
since \(Y=\lfloor X/P\rfloor\) is in an interval of length
\(N e^{o(n)}\). No bound on the location of that interval
is needed.

Use an arbitrary distribution on the paths. Any additional
conditioning E is allowed, provided the fixed data above
including M and the interval for X are specified given E,
and all size assumptions hold uniformly. Take m and \(|U|\)
fixed. The claim of §1 and (8) give
\[
 \begin{split}
 H(T_0,S\mid E)&=H(T_0,R\mid E)
                    \ge H(U,B\mid E)-o(n),\\
 H(T_0\mid E)&\le H(U\mid E),\qquad
 H(S\mid E)\le H(A\mid E)+o(n).                                 \tag{9}
 \end{split}
\]
In particular one can fix the word M by conditioning without
charging its full length in the arithmetic separation (3).

We prove the inequality
\[
 \boxed{\displaystyle
 H(U,B\mid E)
    \le m\left[2a-g-\tfrac12(d-g)_+^2\right]+o(n),}             \tag{10}
\]
where
\[
   g=(a-H(U\mid E)/m)_+ +(a-H(A\mid E)/m)_+,\qquad
   d=\big|2\,\mathbb E(q_B)/m-1\big| .
\]
This will compare the *joint* entropy of two new windows
with the individual entropies on the opposite side and in
the middle. It is not necessary to assume any independence
of the raw words.

## 3. The entropy calculation

Reveal the pair \(T_0,S\) in binary, from their lowest bits.
At each position i condition on E and on both individual
lower prefixes. Under this conditional law let the two signs
\((-1)^{(T_0)_i},(-1)^{S_i}\) have means \(u_i,v_i\).
Let \(p_i,q_i\) denote the corresponding individual bit
entropies and \(J_i\) their mutual information. All these
quantities depend on the conditioning. Since \(R=T_0+S\)
modulo N, its i-th sign is their product times a known sign
from carries. The i-th physical bit of B is a known flip of
the i-th bit of R given that information. Indeed multiplication
by the known odd H preserves triangularity of low binary
digits and the parity code is triangular with unit diagonal.

The absolute conditional mean of that physical sign is bounded by
\[
   |u_i v_i|+\sqrt{2J_i}
       \le (a-p_i)+(a-q_i)+\sqrt{2J_i}.                           \tag{11}
\]
The first inequality follows by comparing the joint law to
the product law using Pinsker's inequality in nats. The
second uses \(u_i^2/2\le a-p_i\) and \(v_i^2/2\le a-q_i\),
the same inequality against a fair bit. In this binary use,
Pinsker follows directly by grouping the positive part of a
difference of probabilities into one event via the log-sum
inequality, then bounding the binary relative entropy from
below by twice the squared difference. Its second derivative
in the first parameter is \(1/[p(1-p)]\ge4\).

Let \(G,J\) be the averages over positions and conditioning
of \(2a-p_i-q_i,J_i\), respectively. By the chain rule and
concavity of the square root,
\[
     2a-H(T_0,S\mid E)/m=G+J,\qquad d\le G+\sqrt{2J}.
\]
Also \(G\ge g-o(1)\) by (9), since retaining the other
individual lower prefix cannot increase a bit entropy.
Hence \(G+J\ge G+\tfrac12(d-G)_+^2\).
The function \(x+\tfrac12(d-x)_+^2\) is nondecreasing on
\(x\ge0\) as \(0\le d\le1\). This gives (10).

## 4. Critical clocks

For (2) take \(m=\lfloor k/2\rfloor,\ n=k\), and use the
first \(3m\) bits in (1) as three consecutive length-m
words A, U, B, with M empty. Condition on the three grades,
which costs \(O(\log k)\). Then \(Q=2^m e^{o(k)}\) and
\(D_U\le 2^m e^{o(k)}\) by the flat-clock hypothesis and
the numerator formula. The states X after A are in a
single interval of length \(2^k e^{o(k)}\) per grade,
because the forward multiplier is \(e^{o(k)}\) and the
forward intercept at A is bounded by \(e^{o(k)}\).

The pair of words U,B specifies X modulo \(2^{2m}\).
This leaves \(\exp(o(k))\) possible states X. At fixed X,
the real width formula on A gives only \(\exp(o(k))\)
earlier sources, because its partial logarithms of inverse
slope are \(o(k)\). Thus on sampling uniformly,
\(\log|\mathcal X_k|\le H(U,B\mid E)+o(k)\).
By binomial counting both individual entropies on the
right side of (10) in the definition of g are bounded by
\(m h(\alpha)+o(k)\). Also \(d=2\alpha-1+o(1)\).
Equation (10) now proves (2).

The obstruction here requires control of the available real
width at the scale of the tests and an appropriate match of
past trit length with future binary length. A bound for this
critical regime on its own does not settle escape or cycles.


[Triangle.lean](Triangle.lean) checks elimination in (5)–(6),
the wrap calculation (8), and the last quadratic inequality
in §3. [check_triangle.py](check_triangle.py) tests actual
integer trajectories and 5,292 collisions at finite sizes,
as well as binary entropy examples and the constants in (2).
