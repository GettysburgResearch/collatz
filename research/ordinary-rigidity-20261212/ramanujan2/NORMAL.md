# Positive entropy in either code forces normality in the other

**Proposed written theorem.** The forward direction answers the
question in [rStation 301 v1, §9, remark (c) after Theorem 13](https://rstation.ai/problems/collatz/papers/301/v1)
about arbitrary ergodic digit laws of positive entropy. We also get
the converse direction with the roles of the two codes exchanged.
The conclusion in both directions includes independence of the
two sequences in their **joint empirical distribution**.

## 1. Statement

On \(\mathbb Z_2\) use the two maps
\[
      D z=\frac{z-(z\bmod2)}2,\qquad
      T y=\frac{3^{y\bmod2}y+(y\bmod2)}2 .
\]
The digit code of z and parity code of y are
\[
       b_i=(D^i z)\bmod2,\qquad e_i=(T^i y)\bmod2 .
\]
Each code identifies the binary integers with the one-sided full
shift. Indeed the first n digits, or the first n parities, specify
one residue class modulo \(2^n\), bijectively in both cases.
For the parities use induction from
\[
  T^n(y+2^n d)=T^n y+3^{e_0+\cdots+e_{n-1}}d,                      \tag{1}
\]
where the first n parities stay the same. The multiplier of d
is odd, so the two extensions give opposite next bits.

Let \(\lambda\) be a stationary ergodic probability on binary
sequences, of strictly positive entropy rate h in bits per date.
Choose any fixed \(u\in\mathbb Z_2^\times,v\in\mathbb Z_2\), and
link the two points by
\[
                              y=v+uz .
\]

* Sample the digit code b according to \(\lambda\).
  Almost surely \((b,e)\) is generic for
  \(\lambda\times\operatorname{Bern}(1/2)\).
* Sample the parity code e according to \(\lambda\).
  Almost surely \((e,b)\) is generic for
  \(\lambda\times\operatorname{Bern}(1/2)\).

In either statement write U for the sampled code, V for the other.
Generic means, for all finite words w and a of the same length m,
\[
 \lim_{N\to\infty}\frac1N
       \#\{0\le i<N: U_{[i,i+m)}=w,\ V_{[i,i+m)}=a\}
                            =\lambda[w]2^{-m}.                     \tag{2}
\]
The null set may depend on the fixed coefficients. The assertion
is about almost every **individual realization** and includes
any fixed relative shift of the tests by summing cylinders.
It does not say the two codes are independent as random functions
of the initial point. Each determines the other.

For comparison, [Paper 297](https://rstation.ai/problems/collatz/papers/297)
and [Paper 301](https://rstation.ai/problems/collatz/papers/301/v1)
use a stationary exponent, entropy bounds and a change of a fresh
digit. We use their exponent argument on the *pair* of codes.
The replacement here is a conditional resampling of a short prefix
while keeping a long suffix fixed. The prefix length is a small
positive proportion before taking a limit. This avoids assuming
that any single digit, or even any fixed block, can be changed
conditionally on all the others. The reverse direction strengthens
the positive-entropy conclusion of
[Paper 170, Theorem 2](https://rstation.ai/problems/collatz/papers/170)
on ergodic components. In particular the height-averaged window
limit is entirely Lebesgue there, including on restriction to
odd points. Formula (2) implies this by averaging the actual
digits first and then using bounded convergence.

## 2. Passing to a stationary process

Let \(Z_i=D^i z,Y_i=T^i y\) and
\[
  q_i=\sum_{j<i,\ j\ge0}e_j,\qquad C_i=Y_i-u3^{q_i}Z_i
             =T^i(v+u[z]_i),                                      \tag{3}
\]
where \([z]_i\) is the least nonnegative residue modulo \(2^i\).
The last equality uses (1). Either sampled code up to date i
(excluding i) determines both codes before i and the pair
\((C_i,q_i)\). This uses the unit assumption on u. Regard q as
binary-adic, with \(3^q\) the continuous extension of the powers
to \(\mathbb Z_2\). Indeed for \(L\ge3\),
\[
            \operatorname{ord}_{2^L}(3)=2^{L-2},                  \tag{4}
\]
by \(v_2(3^{2^j}-1)=j+2\) for \(j\ge1\), from successive squaring.

Write \(W_i=(U_i,V_i)\). Take any limit of the empirical processes
of \((W_i,C_i,q_i)\), using shifts of one realization, arbitrary
fixed padding at negative indices, and the compact two-sided
product topology. For almost every realization **all** these
limits have the following properties.

1. The law is stationary and the U marginal is the stationary
   two-sided version of \(\lambda\).
2. For the current state \(C=C_0,q=q_0\) and the points Z,Y
   obtained from the current one-sided digit and parity codes,
   \[
                  Y=C+u3^q Z,\qquad q_1=q+e_0 .                   \tag{5}
   \]
3. With
   \(\mathcal G=\sigma(W_i:i<0;\ C_j,q_j:j\le0)\), the conditional
   law of the future U given \(\mathcal G\) is exactly that given
   the U past alone.

For 1 use telescoping and the ergodic theorem. For 2 use continuity
of both decodings and (3). To verify 3, work on a two-sided
extension of the original sampled code. Let \(p_w\) be the
conditional probability of a fixed future word w given its
infinite past under \(\lambda\). Test by any indicator A of a
finite cylinder of \(\mathcal G\), using finite binary precision
on the states. At date i this indicator \(A_i\) is known from the
sampled code before i, by (3). For \(l=|w|\ge1\),
\[
  \frac1N\sum_{i<N} A_i
     (1_{U_{[i,i+l)}=w}-p_w(U_{<i}))\longrightarrow0
                  \quad\text{almost surely}.                     \tag{6}
\]
Use the strong law for bounded martingale differences on each
residue class of i modulo l, with fields just before i and
just before \(i+l\). Replace \(p_w\) by its finite-past
conditional probabilities. For each fixed past length, the
limsup error is bounded by the \(L^1(\lambda)\) approximation
error, by the ergodic theorem. The finite tests pass to the
empirical limit, where the same approximation costs the same
bound by 1. Now send the past length to infinity using martingale
convergence. All cylinder choices are countable. The resulting
identities give 3 by the defining property of conditional
expectation.

## 3. Information in the exponent

In the rest of the proof fix any such stationary limit. Write
\(U_L,V_L,W_L\) for the length L words from date zero in
this section and the next, and \(q^{(L)}=q\bmod2^L\).
Write \(h_W\) for the entropy rate of the pair W. Then
\[
 \begin{split}
      H(q^{(L)})&=L-o(L),\\
      H(W_L\mid q^{(L)})&\ge L h_W.                               \tag{7}
 \end{split}
\]

Indeed, there is almost surely a future odd bit in e.
If \(U=e\), this follows by ergodicity and positive entropy.
If \(U=b\), given \(\mathcal G\) an all-zero future e would
fix \(Y=0\), hence Z by (5). The conditional law of U is
nonatomic. In fact for its realized length-m word the conditional
probability given the past has negative base-two logarithm
\(hm+o(m)\) almost surely, by the conditional product rule and
the ergodic theorem on the one-letter information function.
Property 3 transfers this to conditioning on \(\mathcal G\).

By stationarity and \(q_1=q+e_0\),
\(\Pr(q^{(L)}=r,e_0=1)\) is independent of r, hence at most
\(2^{-L}\). On the event of some one in \(e_{[0,R)}\), q
stays unchanged until the first such one. By a union bound
each residue has mass at most \(R2^{-L}\) on this event.
Conditioning on whether the event holds gives a lower bound
\(p_R(L-\log_2 R+\log_2 p_R)\) on the entropy, where \(p_R\)
is its probability. First send L to infinity at fixed R with
\(p_R>0\), then use \(p_R\to1\).

For the second inequality of (7), divide a length \(kL\) word
into k blocks. Its initial exponent modulo \(2^L\) and the
preceding blocks determine the exponent at each block start
modulo \(2^L\). Hence
\[
      kLh_W\le H(W_{kL})\le L+kH(W_L\mid q^{(L)}).
\]
Send k to infinity. In particular
\(I(q^{(L)};W_L)=o(L)\).

## 4. Two futures with a common suffix

Fix \(0<\delta<1\), put \(m=\lfloor\delta L\rfloor\), and
write \(P=U_{[0,m)},\ S=U_{[m,L)}\).
Draw a second P conditionally independently given
\((\mathcal G,S)\), obtaining another word \(U'_L=P'S\).
Use (5) to complete it to \(W'_L\) with the **same** C and q.
Either code determines the two length L words given those states,
by the parity bijection, so the second copy has the original
marginal law.

We claim
\[
                           \Pr(P=P')\to0 .                         \tag{8}
\]
Since \(H(U_L\mid\mathcal G)=Lh\), and the same holds at m,
\[
   I(P;S\mid\mathcal G)=H(S\mid\mathcal G)-(L-m)h
                \le H(S)-(L-m)h=o(L).
\]
The realized information
\[
     I=\log_2\frac{\Pr(P\mid\mathcal G,S)}
                           {\Pr(P\mid\mathcal G)}
\]
has that mutual information as mean and
\(\Pr(I<-t)\le2^{-t}\), by summing the conditional probabilities.
Thus \(I=o_{\Pr}(L)\) by bounding its negative part in mean and
then its positive part. The realized atom given \(\mathcal G\)
has size \(2^{-mh+o(m)}\) almost surely as in §3.
The atom given \((\mathcal G,S)\) therefore tends to zero in
probability, hence in mean by boundedness. Its mean is exactly
the probability in (8).

Off the event \(P=P'\), the two words reveal q to within m
plus two bits. Indeed decoding gives \(Y,Y',Z,Z'\) modulo
\(2^L\) with
\[
             Y'-Y\equiv u3^q(Z'-Z)\pmod {2^L}.
\]
One difference is nonzero modulo \(2^m\) by the distinct
prefixes, so both have the same valuation \(r<m\). Division
recovers \(3^q\bmod 2^{L-r}\), and then (4) determines
q modulo \(2^{L-r-2}\) for large L. On the failure event
allow all L bits. Consequently
\[
                  H(q^{(L)}\mid W_L,W'_L)\le m+o(L).               \tag{9}
\]
Using (7) and (9) below, and the shared suffix above, gives
\[
 \begin{split}
 L+Lh_W-m-o(L)
   &\le H(W_L,W'_L)\\
   &\le 2H(W_L)-H(S)
       =2Lh_W-(L-m)h+o(L).
 \end{split}                                                       \tag{10}
\]
First let L grow, then let \(\delta\downarrow0\). Thus
\(h_W\ge1+h\), which is also the elementary upper bound.

It follows that \(H(V_L\mid U_L)=L\) for **every** L.
Indeed \(L-H(V_L\mid U_L)\) is nonnegative and superadditive
by conditioning and stationarity, and its ratio to L tends to
zero. Thus the joint law of the two codes is the asserted product
in every limit. Compactness now proves (2).

## 5. Changes of coordinates

Both conclusions still hold for \(y=F(z)\), where F is any fixed
bijective isometry of the binary integers, differentiable with
unit derivative at the sampled z almost surely in the chosen
direction. In the reverse direction z means \(F^{-1}(y)\).
For example \(F(z)=z+2z^2\) works: factoring a difference shows
that it induces a permutation at every depth, and its derivative
is odd.

To prove this, fix a realization and put \(u=F'(z)\).
In (3) now take the state \(C_i=T^i(F([z]_i))\), still known
from the first i symbols of U. Since
\[
              F(z)-F([z]_i)-u(z-[z]_i)\in2^{i+l}\mathbb Z_2
\]
eventually for each fixed l by differentiability, (1) gives
\(Y_i-C_i-u3^{q_i}Z_i\to0\) in the binary metric.
Thus (5) still holds on every empirical limit with this **fixed**
u. No empirical test in the proof of 3 in §2 needs to observe u.
The same entropy proof applies.

More generally a fixed nonconstant integer polynomial F can be
used to produce the *other* code from the sampled point in either
direction, so for the reverse result take \(z=F(y)\).
The derivative is nonzero almost surely since the source law is
nonatomic. Near each such point t choose a binary ball
\(t+2^d\mathbb Z_2\) with \(d>r=v_2(F'(t))\).
For \(x=t+2^d w\), the variable
\((F(x)-F(t))/2^{d+r}\) is a polynomial in w with odd linear
coefficient and even coefficients of all higher powers, hence
an isometric bijection with unit derivative as above. Taking
d steps on the sampled point, and \(d+r\) steps on the other
one, makes the corresponding relation a bijective isometry
of current states. Indeed each fixed code prefix restricts
its map on a ball to an affine bijection onto \(\mathbb Z_2\)
in the ball coordinate, by (1) and its digit analogue.
In the reversed orientation use the inverse isometry, with
derivative the reciprocal of the unit derivative. Conditional
on this ball the shifted source code law is dominated by a
constant times \(\lambda\), by stationarity. The result for
the two shifted sequences follows, and so does (2), since
the limiting process is a product with an independent fair
sequence. Countably many such balls suffice. This argument
also covers \(z=F(y)\) isometries directly.

## Scope

The argument uses elementary stationary entropy, the ergodic
theorem, martingale convergence and the bounded martingale
difference law. It gives no rate common to general stationary
ergodic sources. In particular an ordinary integer has an
eventually constant binary code, and is not a typical sample of
a positive-entropy stationary digit law. A parity sequence can
have a stationary empirical limit of positive entropy without
satisfying the extra past-conditioning property of §2 along
the given realization. No inference of universal convergence
from normality alone is intended.
