# A uniform expansion over all the nearby poles

**PROPOSED written theorem.** We extend [ARRIVAL](ARRIVAL.md)
to arbitrary joint phases of both the first time and the
number of odd departures until arrival. For the sharp input
interval $1\le x\le X$, keeping polynomially many terms in
$\log X$ gives any fixed inverse power of $\log X$ as an
**absolute** error. The expressions use size derivatives of
a signed series on its line of convergence, without an
assumption on the time taken to hit 1. The calculation
uses Mellin inversion and a local polynomial approximation
at each possible pole. It requires no analytic continuation
into the left half-plane.

As in ARRIVAL, take $T(2y)=y$, $T(2y+1)=3y+2$, and H the
positive starts reaching 1. Use the first shortcut time
$t(x)$ and odd count $q(x)$ on H. The only dynamical input
for §§1–4 is [TAO (1)](../harmonic/TAO.md), hence Tao's
Proposition 7.3. We keep the arrival amplitude unevaluated,
including its unknown value at the trivial character.
See [TARGET](../trace/TARGET.md) for the separate issue of
which lattices of residues become uniform in sum norm.

## 1. Statement for the sharp interval

Take any $|Z|\le1$, $V=e^{iv}$ with $-\pi<v\le\pi$.
Write $L=\log X$, $\nu=\log2-\tfrac12\log3$ and
$$
 \begin{gathered}
  b(s)=2^{-1-s}(1+3^s),\qquad b_V(s)=2^{-1-s}(1+V3^s),\\
  F(s,Z,V)=\sum_{x\in H}x^{-1-s} Z^{t(x)}V^{q(x)},\qquad
  A(s,Z,V)=(1-Z b_V(s))F(s,Z,V).
 \end{gathered}
$$
At $\Re s=0$ use the continuous extension of A from §2.
Let
$$
   u_k=\frac{2\pi k-v}{\log3},\qquad
   R_k=Z e^{-iu_k\log2},\qquad k\in\mathbb Z .
$$
For each $|R_k-1|\le\delta$ use the small root $d_k$ of
$$
                  R_k b(d_k)=1 .
$$
Here $\delta>0$ is an absolute sufficiently small constant.
For an integer J form
$$
       P_k(r)=\sum_{j=0}^{J-1}
                \frac{\partial_s^j A(iu_k,Z,V)}{j!}\,r^j .
$$

Fix a nonnegative smooth $\varphi$ supported in $[-1,1]$
of integral one. Given an integer $B\ge1$ take
$$
   \eta=L^{-B-1},\qquad J=4B+10,\qquad
   W(s)=\frac1{1+s}\int_{-1}^1\varphi(a)e^{\eta a(1+s)}\,da.
$$
Then uniformly in Z and V,
$$
 \boxed{\displaystyle
 \frac1X\sum_{\substack{x\le X\\x\in H}} Z^{t(x)}V^{q(x)}
      =
      \sum_{\substack{|k|\le L^{B+2}\\ |1-R_k|\le\delta}}
       X^{iu_k+d_k} W(iu_k+d_k)
        \frac{P_k(d_k)}{-R_k b'(d_k)}
       +O_B(L^{-B}).}                                             \tag{1}
$$
The sum can also be restricted to
$|1-R_k|\le C_B\sqrt{\log L/L}$, for sufficiently
large $C_B$. Frequency approximations between two and
three can bring several different k into this range.
No Diophantine restriction on the two phases is needed.

The size derivatives in (1) are defined by an infinite
series, summable by grouping into octaves. At any fixed
$\epsilon>0$ one may truncate that series to
$x\le\exp(L^\epsilon)$ in (1). In particular for
$|Z|\le\exp(-L^{-D})$ with any fixed $D>0$, only starts
up to $\exp(L^\epsilon)$ and **only the first**
$\lceil L^{D+\epsilon}\rceil$ shortcut steps of each are
needed, with the same absolute error order. At $|Z|=1$
the truncation in x still leaves the question whether
each such start reaches 1.

## 2. The signed series and the root

Inserting the additional mark V in [ARRIVAL (2)](ARRIVAL.md)
gives
$$
  A(s,Z,V)=1-Z^2V+ 2^{-1-s}3^s ZV
       \sum_{x\in H}x^{-1-s}Z^{t(x)}V^{q(x)}
         \big[3\mathbf1_{x\equiv2\ (3)}
                       (1-1/(2x))^{-1-s}-1\big].                 \tag{2}
$$
The one extra trit comparison TAO (1) retains the two
coordinates $q_j(x),T^jx$, so the argument of ARRIVAL §1
applies to the mark $Z^t V^q$. For $0\le\Re s\le1$ and
each fixed $j,N$ it gives
$$
      |\partial_s^j A(s,Z,V)|\ll_j 1+|\Im s|,\qquad
      |\text{tail after }x>Y|\ll_{j,N}
                     (1+|\Im s|)(1+\log Y)^{-N}                   \tag{3}
$$
where the tail concerns the same derivative of (2).
Indeed partial summation costs at most the factor
$1+|\Im s|$ times powers of the octave index. For the
absolutely summable difference in (2) use the derivative
in the real variable $1/(2x)$ to obtain the same factor,
including after s derivatives. The subinterval estimate
handles an incomplete first octave. The second inequality
of (3) justifies the x cutoff in (1) by taking N large
in terms of $B,\epsilon$. Under the extra bound on $|Z|$,
marks omitted past the stated time are exponentially small
in $L^\epsilon$. The sum of absolute weights through the
cutoff costs only a power of L, also with fixed derivatives.

The root function $d(R)$ exists analytically near 1 by
$b'(0)=-\nu$. If $|R|\le1$ in this neighborhood, then
$$
          \Re d(R)\le -c (1-|R|+|1-R|^2).                         \tag{4}
$$
Indeed with $w=\log R$ on the small branch,
$$
      \log b(r)=-\nu r+\tfrac18(\log3)^2r^2+O(r^4),
      \qquad
      d(R)=w/\nu+\tfrac{(\log3)^2}{8\nu^3}w^2+O(|w|^3).
$$
This proves (4) on shrinking the neighborhood. It gives
the claimed shorter window for (1) by (3) and polynomial
bounds on the number and size of the summands.

## 3. Local calculation

Replace the sharp cutoff in (1) by its average over
$X e^{\eta a}$ with weight $\varphi(a)$, retaining
the denominator X. This changes the answer by
$O(\eta+X^{-1})$. Mellin inversion on $\Re s=c_0=1/L$
gives
$$
       \frac1{2\pi i}\int_{\Re s=c_0}
               X^s W(s)\frac{A(s,Z,V)}{1-Z b_V(s)}\,ds .          \tag{5}
$$
For any fixed derivative order j and N, uniformly on
$|\Re s|\le1/2$,
$$
      |W^{(j)}(s)|\ll_{j,N}
          (1+|\Im s|)^{-1}(1+\eta|\Im s|)^{-N} .                 \tag{6}
$$
Use integration by parts in a. On the integration line,
near $s=iu_k$ write $r=s-iu_k$, $y=\Im r$. Then
$$
     1-Z b_V(s)=1-R_k b(r),\qquad
     |1-R_k b(c_0+iy)|\gg c_0+y^2                               \tag{7}
$$
for small $|y|$. The last bound follows from
$1-|b(c_0+iy)|$, by taking the modulus of
$1+3^{c_0+iy}$. Away from all such frequencies the
denominator is uniformly separated from zero.

Fix a smooth cutoff $\chi(y)$ equal to one near zero
and supported on a small fixed interval on which adjacent
translates are disjoint. Take $\delta$ small relative to
that choice. The part of (5) outside the cutoffs with
$|1-R_k|\le\delta$ has denominator bounded below by a
positive constant, also inside the unused cutoffs. For
the latter assertion use compactness and note that a zero
at $c_0=0$ forces $y=0$, $R_k=1$. Integrating by parts
l times gives an error $O_l(\eta^{-1}L^{-l})$ by
(3) and (6). On a retained cutoff replace A by $P_k(r)$.
Uniformity of this replacement after summing will be
proved in §4.

On the small disk in r containing this cutoff and $d_k$,
factor
$$
          1-R_k b(r)=(r-d_k)D_k(r).
$$
Both $D_k$ and its inverse have bounded fixed-order
derivatives on a slightly smaller disk still containing
the cutoff, by simplicity at $R_k=1$. Put
$C_k(r)=W(iu_k+r)P_k(r)/D_k(r)$. On a further slightly
smaller disk the function and every fixed derivative are
$O_{J,N}((1+\eta |k|)^{-N})$ by (3) and (6), with constants
also depending on derivative order. Replace $C_k(r)$ by
$C_k(d_k)$ in the integral. The remaining divided difference
is smooth with the same bounds, so integration by parts
l times costs
$O_{J,l,N}(L^{-l}(1+\eta |k|)^{-N})$.

The integral of $e^{rL}/(r-d_k)$ on $\Re r=c_0$, divided
by $2\pi i$, is $e^{d_kL}$ by elementary Laplace inversion
since $\Re d_k\le0$. Removing $\chi$ here costs $O_l(L^{-l})$
for $l\ge1$ by integration by parts on the tails, which
stay a fixed distance away from the pole. We obtain the
summand in (1) because $D_k(d_k)=-R_k b'(d_k)$.

## 4. Controlling the local polynomial error

All derivative estimates here are on the original integration
line. The Taylor formula for A uses only the segment from
$iu_k$ to $iu_k+r$ in the closed right half-plane.
For $0\le j\le J$ its remainder after j derivatives is
$$
                  O_J((1+|k|)|r|^{J-j})
$$
by (3). On $|y|\le2L^{-1/2}$, estimate the resulting
integrand absolutely using (6) and (7). The integral is
$$
     O_{J,N}\left((1+\eta|k|)^{-N}L^{-(J-1)/2}\right).
$$
For the rest use a smooth partition at $|y|\asymp L^{-1/2}$
and integrate by parts $l=J/2-1$ times. By (7) a j-th
derivative of the reciprocal denominator is
$O_j(|r|^{-2-2j})$ there. Derivatives of order j on
the partition cost $O_j(|r|^{-j})$. After the l
derivatives the absolute integrand apart from the
oscillatory factor is bounded by
$$
          O_{J,N}\left((1+\eta|k|)^{-N}
                          |r|^{J-2-2l}\right).
$$
The exponent of $|r|$ is zero. This costs
$O_{J,N}((1+\eta|k|)^{-N}L^{-l})$ after integration.
All errors therefore total $O_J(\eta^{-1}L^{-l})$
with $l=2B+4$. The retained main terms past
$|k|>L^{B+2}$ also contribute $O_B(L^{-B})$ by
(4) and (6) with N sufficiently large. This proves (1).

## 5. A single fixed resonance

For a less quantitative consequence, take any fixed real u,
$V=e^{-iu\log3}$, $Z=e^{iu\log2+ia/\sqrt L}$ with fixed real a.
Write M for the measure of [ARRIVAL §2](ARRIVAL.md),
using the extra input given there. Then
$$
 \begin{split}
    &e^{-ia\sqrt L/\nu} X^{-iu}
         \frac1X\sum_{\substack{x\le X\\x\in H}}
                           Z^{t(x)} V^{q(x)}\\
    &\qquad\longrightarrow
         \frac{\int e^{iu v}\,dM(v)}{\nu(1+iu)}
              \exp\left(-\frac{(\log3)^2 a^2}{8\nu^3}\right).
 \end{split}                                                       \tag{8}
$$
To see this, first keep the width $\eta>0$ fixed in
the proof of (1). The tail over k is then uniformly
summable. Every fixed k other than the one with $u_k=u$
has vanishing contribution by irrationality of
$\log2/\log3$ and (4). At the remaining k use the expansion
of d and the identity
$A(iu,e^{iu\log2},e^{-iu\log3})=\int e^{iu v}\,dM(v)$,
proved as in ARRIVAL (3). Finally let $\eta\downarrow0$.
The sharp-cutoff replacement error is then $O(\eta)$.

Equation (8) identifies the usual Gaussian time scale
jointly with the drift coordinate. In (1) the frequencies
and both phase choices may instead depend on X. The
amplitudes in (1) are actual signed sums and still
encode the possible absence of arrivals.
