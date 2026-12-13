# Fourier energy on the full ternary side of a real window

**PROPOSED written theorem.** The joint stationary series of
[TRACE](../trace/README.md) has finite squared Fourier mass in
every bounded real window, with **no** restriction on ternary
depth. We determine its exact growth as the window increases.
The same constant controls a positive deviation into the
spectrum of each **single** central grade in Collatz parity.

Use independent fair bits, applying the maps $x/2,(3x+1)/2$
in both the reals and the trits, first bit outermost. Write
$(R,Z)$ for the simultaneous limit from seed zero. Put
$$
 \begin{split}
   \mathcal S&=(\mathbb R\times\mathbb Z_3)/\Delta(2\mathbb Z),
   \qquad \mathcal U=\{b/3^d:\ d\ge0,\ b\in\mathbb Z\text{ odd}\},\\
   \chi_r(v,z)&=e(rv/2-\{rz/2\}_3),\qquad
              \phi(r)=\mathbb E\chi_r(R,Z),\qquad r\in\mathbb Z[1/3].
 \end{split}
$$
We use turns $e(v)=\exp(2\pi i v)$, the negative places modulo
one at three, and natural logs. The characters in $\mathcal U$
change sign on translating by the diagonal integer one. Put
$\nu=\log2-\tfrac12\log3$. Then
$$
 \boxed{\displaystyle
         \sum_{\substack{r\in\mathcal U\\ |r|\le e^m}}
                  |\phi(r)|^2 \sim 2\sqrt{\frac m{\pi\nu}}
                       \qquad(m\to\infty).}                      \tag{1}
$$
In particular all the displayed sums are finite. Compare the
bounded trit depth estimate with an integer numerator condition
in [PR 233, CROSS (2)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CROSS.md)
and the different sum over multiplicative families in
[PROFILE_ENERGY](../trace/PROFILE_ENERGY.md).

Use the shortcut $T(2x)=x,\ T(2x+1)=3x+2$, let $Q_n$ count odd
departures and use the masked terminal Fourier coefficients
$$
 M_{n,q}(h)=\mathbb E_{x\bmod 2^{n+1}}1_{Q_n(x)=q}
                  (-1)^{T^n x} e(-hx/2^{n+1}),\quad
             \pi_n(q)=2^{-n}\binom nq .
$$
Uniformly for $|q-n/2|\le C\sqrt n$ with C fixed,
$$
 \boxed{\displaystyle
  \sum_{|h|\le3^q e^m}|M_{n,q}(h)|^2
       \sim 2\pi_n(q)^2\sqrt{\frac m{\pi\nu}}
                      \qquad(m\to\infty,\ m=o(n)).}              \tag{2}
$$
For bounded real windows the conclusion is stronger in a
different way. Write
$$
 \phi_{n,q}(r)=
   \begin{cases}
      M_{n,q}(3^q r)/\pi_n(q),& 3^q r\in\mathbb Z,\\
      0,&\text{otherwise},
   \end{cases}
                        \qquad(r\in\mathcal U).
$$
For every fixed $B<\infty$,
$$
 \boxed{\displaystyle
       \sum_{\substack{r\in\mathcal U\\|r|\le B}}
                  |\phi_{n,q}(r)-\phi(r)|^2\longrightarrow0.}     \tag{3}
$$
Thus one can take arbitrary subsets of this dense rational
window and sum absolute differences of the squared magnitudes,
by Cauchy–Schwarz. In particular a specified inclusion or
exclusion at an endpoint presents no ambiguity.

**Inputs and method.** We use [JETS (2)](../renewal/JETS.md),
[INTERVALS (5)](../renewal/INTERVALS.md), hence
[Tao's Proposition 7.3](https://arxiv.org/pdf/1909.03562v7)
via [TAO](../harmonic/TAO.md), and the diagonal part of
[EDGE (7)](EDGE.md) with the dependencies specified there.
Only §5 needs EDGE. We smooth in the real direction alone.
A suffix carrying too many odd steps has an exponentially
small contribution in squared norm. This uses spacing even
after folding by all integer translates, and a short-interval
estimate on the remaining strict prefix. After discarding
long such suffixes one can pass between all real apertures
$e^{-o(n)}$ on a single grade and the corresponding stationary
experiment.

## 1. The finite density

For $0<\delta\le1$ let $g_{n,q}^\delta$ be the density on
$\mathcal S$ of the following experiment.

1. Take n fair bits conditional on grade q and apply their
   affine maps from zero. Use the resulting dyadic rational
   in both coordinates.
2. Add independent uniform $[0,\delta]$ noise in the real
   coordinate and independent Haar noise in $3^q\mathbb Z_3$
   in the ternary coordinate. Project to $\mathcal S$.

Use Haar probability on $\mathcal S$, given on representatives
$v\in[0,2),z\in\mathbb Z_3$ by $dv/2$ times ternary Haar.
The Fourier coefficient with **positive** character $\chi_r$
for $r\in\mathcal U$ is
$$
                  \phi_{n,q}(r)\,\Psi(\delta r),
         \qquad \Psi(t)=\int_0^1 e(tu/2)\,du .                   \tag{4}
$$
Indeed the ternary noise removes exactly depths greater
than q. For $3^q r=h$ odd this is the intercept identity of
[TERMINAL (3)](../trace/TERMINAL.md), since a dyadic rational
$B/2^n$ gives $\chi_r=e([rB]_{2^{n+1}}/2^{n+1})$.
We use Plancherel on $\mathcal S$ with all $r\in\mathbb Z[1/3]$.
To see completeness, take all ternary character modes on the
representatives and for each use the corresponding real
exponential multiplied by the full Fourier basis of $[0,2)$.

Here is an explicit real-space description. Read words
chronologically, so the last bit is outermost. A word w
of length j and grade u acts as
$$
             F_w(v)=\beta_w+A_wv,\qquad A_w=3^u2^{-j}.
$$
Call the word legal at z when $z-\beta_w\in3^u\mathbb Z_3$.
At any **positive integer** target z, the inverse of a
legal word is an ordinary positive integer source. This follows
by peeling the outermost branches, doubling or using
$(2z-1)/3$ when integral. Therefore at fixed length and grade
the distribution of the displacements $\beta_w$ over legal
**strict** words, each weighted by $A_w$, is exactly the
measure $B_{j,u}(z,\cdot)$ of [UPPER_TAIL §2](UPPER_TAIL.md).
It extends to every trit point z by the same periodic rule.
All its bounds there and in INTERVALS extend automatically
by choosing a positive representative. The limits
$\Lambda_z$ in JETS extend likewise, since the unconditioned
strict rows converge uniformly on intervals by JETS (3).

We need a spacing observation. At fixed $j,u,z$ consider
all pairs $(w,h)$ with $h\in2\mathbb Z$ and w legal at $z+h$.
Then
$$
                       \beta_w-h
           \quad\text{are all distinct and spaced by } A_w.      \tag{5}
$$
Indeed $2^j$ times each value is an integer in a fixed class
modulo $3^u$. Equality implies equality of the two integer
intercepts $2^j\beta_w$ modulo $2^j$, and the parity bijection
then gives the same word since $3^u$ is odd. The translates
must then coincide. In particular, the assertion still holds
if there are many different lifts with real coordinates near
the same fundamental interval.

## 2. An exponentially small tail

A strict prefix has $\beta i-Q_i$ strictly maximal at its
last date, with $\beta=11/20$. A root is a word satisfying
$Q_i\ge\beta i$ at all its prefixes. Both include the empty
word. Cut at the first maximum through n, into a strict
word and a root, as in UPPER_TAIL. For root length j and
grade u write $A=3^u2^{-j}$. The part $G_{j,u}$ of the
density from this cut is exactly
$$
 \frac{2A}{\delta\,\pi_n(q)}
    \sum_{\substack{w\ \text{root of length }j,\ Q_j=u\\
                   h\in2\mathbb Z,\ w\ \text{legal at }z+h}}
         B_{n-j,q-u}\left(F_w^{-1}(z+h),\
             \frac{[v+h-\delta,v+h]-\beta_w}{A}\right).          \tag{6}
$$
This uses the displacement composition
$\beta_{pw}=\beta_w+A\beta_p$ for the prefix p, and legality
on the prefix after inversion. The factor $2/\delta$ uses
normalized real length and $A$ times the prefix weight
equals $3^q2^{-n}$ before conditioning. Values at real
endpoints may be chosen arbitrarily for density statements.
The same formula applies with the root list replaced by
any list of length-j words if one imposes only its own
membership and strictness on the remaining prefix.

Uniformly for the central q in (2) we claim
$$
                   \sum_u\|G_{j,u}\|_2
                         \ll_C \delta^{-1/2} e^{-c j}              \tag{7}
$$
for some $c>0$. For a nonzero term, $u\ge\beta j$ and
$u\le q$ force $n-j\ge c_0 n$ for some $c_0>0$ for large n.
The integral of $G_{j,u}$ is at most $O_C(\pi_j(u))$,
since the probability of a specified outer word given the
grade is its fair probability times
$\pi_{n-j}(q-u)/\pi_n(q)=O_C(1)$.

For the supremum bound, all prefix displacements lie in a
fixed $[0,C_0]$. Thus (5) permits $O(1+\delta/A)$ pairs in
(6). By INTERVALS (5) and its extension to smaller intervals
by enlargement, at length $l=n-j$ we have, uniformly in the
grade and trit point,
$$
 \|B_{l,h}\|\ll (1+l)^{-1/2},\qquad
 B_{l,h}(x,I)\ll(1+l)^{-1/2}
             (|I|^{1/2}+e^{-c_1 l})\quad (|I|\le1).
$$
For the second bound absorb the logarithm there by the
half power. This gives
$$
        \|G_{j,u}\|_\infty
            \ll_C (1+A/\delta)
                  \min\{1,(\delta/A)^{1/2}+e^{-c_1(n-j)}\}.
$$
Although the estimate in INTERVALS is written with
$\beta$ near $\alpha=\log_3 2$, the only restriction on
the slope in its §1 is $1/2<\beta<\alpha$, with
$\log2-\beta\log3<(\log2)/4$, satisfied here. One may
choose its auxiliary $\beta'$ strictly below $11/20$
and above $1/2$.

When $A\le1$ the first bound suffices. The binomial
probability is exponentially small since $\beta>1/2$.
If $1<A<e^{c_2j}$ use the same argument with $c_2>0$
small. For $A\ge e^{c_2j}$ the minimum gives an exponential
gain. This matters because $A\pi_j(u)$ by itself is only
bounded. Indeed it is the mass at u of the binomial with
parameter $3/4$. Multiplying the first and supremum norms,
taking square roots and summing over u proves (7),
with the polynomial factor absorbed into the exponential.

## 3. A short suffix covering the real resolution

Write $m=\log(1/\delta)\ge0$. Take an integer
$J\ge C_1(1+m)$ with $C_1$ sufficiently large, and for
now $J\le n/4$. Retain roots of length at most
$\lfloor\theta J\rfloor$, for a sufficiently small fixed
$\theta>0$ to be chosen below. By (7) the discarded $L^2$
norm is $O_C(e^{-c_3J})$ after choosing $C_1$.

Within the strict prefix, mark all strict record dates,
including zero. Cut the whole word at the **last** record
at or before $n-J$. Denote the new outer suffix length by
j, so $j\ge J$. The earlier part is again strict. The
possible outer words form a list $\mathcal W_{j,J}$
independent of the inner strict prefix. More precisely
they are a concatenation of primitive strict pieces followed
by a root of length at most $\lfloor\theta J\rfloor$.
The concatenation of primitives has positive length
since the root is shorter than J. If $j>J$, the first
primitive has length **greater** than $j-J$.
These conditions are exact by additivity of the record
score after a strict date, and the decomposition into
primitives of [JETS §3](../renewal/JETS.md).
There are no choices to multiply the weight of a word.

Put
$$
   p_{j,u}=2^{-j}\#\{w\in\mathcal W_{j,J}:Q_j(w)=u\}.
$$
We have
$$
     p_{j,u}\le\pi_j(u),\qquad
     \sum_u p_{j,u}\ll e^{-c_4(j-J)},\qquad
     A_w\le e^{-c_5 j}\quad(w\in\mathcal W_{j,J}).                \tag{8}
$$
For $j>J$ the first $j-J$ steps are prior to the first
strict record, so their grade is at least $\beta(j-J)$.
This proves the second bound by the fair binomial tail.
For the last bound the concatenation has multiplier at most
$(3^\beta/2)^{j-\lfloor\theta J\rfloor}$ and the root
at most $(3/2)^{\lfloor\theta J\rfloor}$. Fix $\theta$
small enough and then $C_1$ large enough that $A_w\le\delta$.

For this list write $U_{j,u}^{n,q}$ for (6), using
$\mathcal W_{j,J}$, and $U_{j,u}^{\infty}$ for the same
expression with the normalized measure
$B_{n-j,q-u}/\pi_n(q)$ replaced by $\Lambda$. Dependencies
on $\delta,J$ are suppressed. We have
$$
 \begin{array}{ll}
    \|U_{j,u}^{n,q}\|_1\ll_C p_{j,u},\
        \|U_{j,u}^{n,q}\|_\infty\ll_C 1, & j\le n/2,\\
    \|U_{j,u}^{\infty}\|_1\ll p_{j,u},\
        \|U_{j,u}^{\infty}\|_\infty\ll 1, & j\ge J.
 \end{array}                                                       \tag{9}
$$
The finite first norm uses the same probability calculation
as in §2. For the infinite version unfold the real translates
in (6), simultaneously translating the trit variable, which
preserves Haar. The real interval test then integrates to
$\delta$ for each prefix displacement, legality costs
$3^{-u}$ under ternary Haar, and the total mass of each
$\Lambda_x$ is bounded. This leaves $O(2^{-j})$ per word.
Both supremum bounds follow by (5), $A\le\delta$ and
the total mass bounds on the normalized prefix measures.
For $n/2<j\le n$ the finite estimates remain valid with
an extra factor $O(\sqrt n)$ on the right from $1/\pi_n(q)$.

We shall sum these bounds using, for any $K>0$,
$$
      \sum_{|u-j/2|>K\sqrt j} \sqrt{p_{j,u}}
            \ll j^{1/4} e^{-c_6(j-J)} e^{-c_6 K^2}.              \tag{10}
$$
The unrestricted sum satisfies the same estimate without
the last factor. In Cauchy–Schwarz put
$e^{b(u-j/2)^2/j}$ into the sum of the $p_{j,u}$ terms
with small $b>0$. This weighted sum is $O(e^{-c(j-J)})$
by another Cauchy–Schwarz using (8) and Hoeffding. The
sum of the reciprocal weights on the tail is
$O(\sqrt j\,e^{-cK^2})$. This proves (10).
In particular the term with $j>n/2$ costs exponentially
little after summation, since $J\le n/4$.

## 4. Uniform comparison with the stationary experiment

Let $g^\delta$ denote the density of the stationary
$(R,Z)$ on $\mathcal S$ with only the independent uniform
real $[0,\delta]$ addition. We prove existence and
$$
 \boxed{\displaystyle
 \|g^\delta\|_2\ll (1+m)^{1/4},\qquad
 \|g_{n,q}^\delta-g^\delta\|_2
                 =o_C((1+m)^{1/4})\quad\text{if }m=o(n).}        \tag{11}
$$
First keep $\delta,J$ fixed. For fixed j,u the normalized
finite prefix measures in §3 converge to $\Lambda$ uniformly
over trit points and intervals. This is JETS (2) and
$\pi_{n-j}(q-u)/\pi_n(q)\to1$. By the same spacing argument
as in (9), $U_{j,u}^{n,q}\to U_{j,u}^{\infty}$ in supremum
norm. Interpolation of (9) and summation by (10) give
an $L^2$ limit $\sum_{j\ge J,u} U_{j,u}^{\infty}$ for the
finite densities after discarding the long roots, of norm
$O(J^{1/4})$. The discarded norm is $O_C(e^{-c_3J})$.
Letting J tend to infinity shows $g_{n,q}^\delta$ is
Cauchy in $L^2$ at each fixed $\delta$, and its limit
satisfies
$$
        \left\|g^\delta-\sum_{j\ge J,u}U_{j,u}^{\infty}\right\|_2
                              \ll e^{-c_3J} .                     \tag{12}
$$
Here we have identified the limit as follows. On each fixed
outer bit length, the conditional law at a central q tends
to the fair bit law by the binomial ratios. For a uniform
bound on the real tail, the conditional square-root moment
of the contribution of outer digit $i+1$ is
$O_C(\rho_0^i)$ through $i+1\le n/2$, where
$\rho_0=(1+\sqrt3)/(2\sqrt2)<1$. This uses the ordinary
fair estimate and the bounded conditional-to-fair ratio
on the first half of the bits. Afterwards allow an extra
$O_C(\sqrt n)$, still summable uniformly in the tail.
The trits at any fixed depth are determined when that
many ones have been exposed. Thus we have weak convergence
to the stationary law, also with the real smoothing.
This proves the identification. In (12) one can use
$q=\lfloor n/2\rfloor$ to make the constant absolute.
Taking the least admissible J proves the first claim of (11).

For $m=o(n)$ choose $J=\lceil C_1(1+m)\rceil$, and suppose
first $m\to\infty$. Truncate the new suffixes to
$J\le j\le J+K$ and $|u-j/2|\le K\sqrt j$, at total
$L^2$ cost $O_C(e^{-cK}J^{1/4})$ in both experiments
for fixed $K\ge1$, by (9)–(10). On that range the normalized
finite prefix measures still converge uniformly to $\Lambda$.
Indeed $j=o(n)$, $|u-j/2|=o(\sqrt n)$ and Stirling gives the
same ratio $1+o_C(1)$, with JETS (2) uniform at these grades.
Hence the supremum norm of each difference is $o_C(1)$
for fixed K, uniformly even though the aperture has shrunk,
by $A\le\delta$ and (5). Its first norm is $O_C(p_{j,u})$.
Interpolation followed by (10) gives total cost
$o_C(J^{1/4})$ for fixed K. Now let K grow and apply
(12) and its finite counterpart. If m stays bounded we
may instead fix J arbitrarily large, use precisely the
same uniform argument, then let J grow. This proves (11).

By Plancherel and (4), (11) immediately gives (3), taking
$\delta$ small enough to keep $|\Psi(\delta r)|$ bounded
below on that fixed window. Put
$$
 S(\delta)=\sum_{r\in\mathcal U}|\phi(r)|^2 |\Psi(\delta r)|^2,
 \qquad S_{n,q}(\delta)=
           \sum_{r\in\mathcal U}|\phi_{n,q}(r)|^2|\Psi(\delta r)|^2 .
$$
The same comparison of norms gives
$$
     S(\delta)\ll\sqrt{1+m},\qquad
           S_{n,q}(\delta)=S(\delta)+o_C(\sqrt{1+m})             \tag{13}
$$
in the range of (11).

## 5. Recovering the leading constant

For an integer width $1\le P\le2^n3^{-q}$ put $D_P(\theta)=P^{-1}\sum_{j=0}^{P-1}
e(j\theta)$. We have the exact identity
$$
 \sum_{h\bmod2^{n+1}} |M_{n,q}(h)|^2 |D_P(h/2^{n+1})|^2
                  =\pi_n(q)^2 S_{n,q}(P3^q2^{-n}).               \tag{14}
$$
Indeed expand the right sum over **all** odd integers h.
Only odd h matter on the left by antiperiodicity. At each
residue, the identity for the repetitions follows from
$$
            \sum_{l\in\mathbb Z}|\Psi(2P(\theta+l))|^2
                                   =|D_P(\theta)|^2.
$$
To verify this, split the integral over $[0,P]$ into
unit intervals. It gives $D_P(\theta)$ times the l-th
Fourier coefficient, up to sign, of $e(\theta x)$ on
$[0,1]$. Use Parseval.

Take $P=\lfloor e^{\nu n-\sqrt n}\rfloor$. This is the
width of EDGE at $w=1/\log3$. In a window
$|q-n/2|\le\epsilon\sqrt n$, $0<\epsilon<1/(2\log3)$,
write $m_q=-\log(P3^q2^{-n})$. Then
$$
           m_q=\sqrt n-(q-n/2)\log3+o(1).
$$
The diagonal part of EDGE (7) together with (13)–(14)
gives
$$
       \sum_{|q-n/2|\le\epsilon\sqrt n}
         \pi_n(q)^2
          \left|S(e^{-m_q})-2\sqrt{\frac{m_q}{\pi\nu}}\right|
                                              =o(n^{-1/4}) .     \tag{15}
$$
Indeed the error in (13) costs $o(n^{1/4})$ per term
before the factor $\pi_n(q)^2\ll1/n$.

Along this grade grid $S(e^{-m_q})$ is nonincreasing in q.
The aperture triples at each step and $|\Psi(3t)|\le|\Psi(t)|$
by splitting the uniform integral into three equal parts.
Also $\pi_n(q)^2\gg1/n$ in the indicated window. On each
side of $q_0=\lfloor n/2\rfloor$ there are order
$\epsilon\sqrt n$ eligible terms. Hence by (15) there is
at least one on each side with absolute error $o(n^{1/4})$
for each fixed $\epsilon$. Their main terms differ from
$2\sqrt{m_{q_0}/(\pi\nu)}$ by $O(\epsilon n^{1/4})$.
Monotonicity and then $\epsilon\downarrow0$ yield
$$
                  S(e^{-m_{q_0}})\sim2\sqrt{\frac{m_{q_0}}{\pi\nu}} .
$$
Along the even n this log grid is $\sqrt n+o(1)$ and its
successive gaps tend to zero. To extend to all m use the
identity for $0<\delta'<\delta$,
$$
      g^\delta=\frac{\delta'}\delta g^{\delta'}
        +\frac{\delta-\delta'}{\delta}\,
                           \tau_{\delta'}g^{\delta-\delta'},
$$
where $\tau$ translates the real coordinate. By (11), if
$\delta'/\delta\to1$ then
$\|g^\delta-g^{\delta'}\|_2=o((1+\log(1/\delta))^{1/4})$.
Indeed the additional norm at aperture
$\delta-\delta'$ grows at most by a factor of order
$(1+\log(\delta/(\delta-\delta')))^{1/4}$, absorbed by
its prefactor. Thus
$$
               S(e^{-m})\sim 2\sqrt{\frac m{\pi\nu}},
 \qquad        S_{n,q}(e^{-m})\sim 2\sqrt{\frac m{\pi\nu}}
                           \quad(m\to\infty,\ m=o(n)) .          \tag{16}
$$
Only the finite statement needs the restriction relating m
and n.

## 6. Removing the real smoothing

For either measure of squared Fourier masses, (16) at
$(1+\epsilon)m$ gives the upper estimate inside $|r|\le e^m$
since the squared multiplier is $1+o(1)$ throughout.
For the lower estimate use (16) at $(1-\epsilon)m$.
For the stationary law the tail outside this window of
frequencies is $o(1)$ since the just-proved upper bound
on sharp sums is $O(\sqrt{1+m})$ and
$|\Psi(t)|\ll\min(1,|t|^{-1})$. Sum over successive
unit intervals of $\log|r|$ above m.

For the finite law we justify this tail estimate over all
repetitions as well. For $m\le\log|r|\le m+\log n$ the
same argument works since the sharp upper estimate is
uniform throughout this $o(n)$ range. Beyond $e^m n$ up
to the end of the centered residue period in h, the total
mass before smoothing is bounded by
$1/\pi_n(q)=O_C(\sqrt n)$ by Parseval on the masked sign.
Thus this part costs $O_C(n^{-3/2})$. The period in r
has length $2^{n+1}3^{-q}=\exp(\nu n+O_C(\sqrt n))$.
Each of its noncentral copies has the same total mass and
the inverse-square multiplier bound is summable over them,
giving exponentially small cost. Letting $\epsilon\downarrow0$
proves (1)–(2).
