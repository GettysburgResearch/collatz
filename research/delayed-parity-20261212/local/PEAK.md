# One peak on one trit grid

**PROPOSED written theorem.** A maximum of normalized word counts
on one prescribed grade has a limit. It is positive exactly in
the presence of an escaping positive integer. A first-visit
restriction is important in this result. It requires only forward
iteration for a bounded number of dates at each finite grid.
The inputs are [FIRST_HIT](FIRST_HIT.md) and the component
identities in [CURRENT](../harmonic/CURRENT.md) and
[TRIT](../harmonic/TRIT.md), using [TAO](../harmonic/TAO.md).
As in those notes, an upper bound tending to zero is open.

## 1. Word counts and the maximum

Use the shortcut map $T(2u)=u,\ T(2u+1)=3u+2$.
For an n-bit word of grade k (k ones), start at zero and read
each bit b in order by
$$
        z\longmapsto(3^b z+b)/2\pmod{3^k},
$$
inverting two modulo $3^k$. Let $N_n(k,y)$ count the words
ending at the residue of y. Use one word at grade zero.
For integers n and k put
$$
 \alpha=\log_3 2,\quad \lambda=2\alpha-1,\quad
     h=\alpha n-k,\qquad D_y=h+\log_3 y .
$$
Take any sequence with
$$
            n/2\le k,\qquad h\longrightarrow+\infty.
$$
On this **single** grid take the maximum
$$
 \mathcal P_n(k)=
 \max_{\substack{\sqrt h\le y\le 3^k\\T^j y\ne y\ (1\le j\le n)}}
       \sqrt{D_y}\,\frac{3^k N_n(k,y)}{2^n y}.                    \tag{1}
$$
The convention for an empty maximum is zero.

For an escaping component C put
$$
 d_C=\lim_{X\to\infty}\frac1{\log X}
                \sum_{x\le X,\ x\in C}\frac1x,\quad
 \bar U_C=\lim_{X\to\infty}\frac1{\log X}
                \sum_{x\le X,\ x\in C}\frac{U(x)}x
$$
where $U(x)=\lim_j U_j(x)$ as in FIRST_HIT.
A component consists of all starts with a path meeting one
specified path, allowing different meeting dates. These constants
exist, are strictly positive and are summable. Use
$\nu=\log2-\tfrac12\log3$. Then
$$
          \boxed{\displaystyle
       \lim_n\mathcal P_n(k)=
       \sqrt{\frac{\lambda}{\pi}}\,\nu
                          \max_{C\ {\rm escaping}}\bar U_C.}      \tag{2}
$$
This holds even when k approaches the coefficient threshold
$\alpha n$ from below by an arbitrarily slowly growing gap.

There are three variants.

* For even n with $k=n/2$ one can test just
  $\sqrt n\le y\le\exp(\sqrt n/\log n)$. In this range
  $\sqrt{D_y}\sim\sqrt{\lambda n/2}$ uniformly, so
  $$
   \boxed{\displaystyle
   \lim_{2\mid n,\ n\to\infty}
    \max_{\substack{\sqrt n\le y\le\exp(\sqrt n/\log n)\\
                   T^j y\ne y\ (1\le j\le n)}}
         \frac{3^{n/2}N_n(n/2,y)}{y\binom n{n/2}}
             =\nu\max_{C\ {\rm escaping}}\bar U_C.}               \tag{3}
  $$
  Thus the largest conditional trit density divided by its
  ordinary address gives the test, away from small addresses
  and short returns.
* One may include **all** addresses in the indicated height
  ranges by counting only paths first reaching y at n. In
  formula (1) this means using $\sqrt{D_y}B_n(k,y)$ of
  FIRST_HIT. At y of least period $L\le n$, with p odd
  departures on the lap, replace $N_n(k,y)$ by
  $N_n(k,y)-N_{n-L}(k-p,y)$, using zero outside the grade
  range. Else leave it unchanged. This is also the change
  in (3). No period longer than n needs to be checked.
* For the maximum of $\sqrt{D_y} C_n(k,y)$ in (1), with or
  without the no-return restriction, the limit in (2) uses
  $d_C$ in place of $\bar U_C$. This row sums uncorrected
  reciprocals of first-hit starts.

Indeed for each word the possible positive integer endpoints
are exactly the positive representatives of its specified
residue, once each. Inverting a final even bit doubles y.
Inverting a final odd bit requires $y\equiv2\bmod 3$ and
gives the positive odd integer $(2y-1)/3$. Proceed backwards.
The initial trit congruence gives precisely these divisibilities,
as in TRIT §1. A path ending at y with an earlier visit has
a last lap of length L. Removing that lap bijects such paths
with paths of length $n-L$ and grade $k-p$ ending there.
This proves the word interpretations of the variants. On a
no-return address every arrival is already a first arrival.

## 2. Which large addresses can contribute?

For each escaping C put $y_{C,j}=T^j m_C$ for the least member
$m_C$ of C. These are distinct integers, both within each
path and across components. Use $b_y,\delta_y$ of FIRST_HIT.
We claim
$$
 \lim_{Y\to\infty}\sup_{y\ge Y}
 \left|
 \begin{pmatrix}\nu\delta_y\\ b_y\end{pmatrix}
     -\nu\sum_{C,j:\ y=y_{C,j}}
             \begin{pmatrix}d_C\\\bar U_C\end{pmatrix}
 \right|=0 .                                                      \tag{4}
$$
Any norm on the two entries suffices. In particular every
sequence of distinct addresses with a positive lower bound
on either coefficient is eventually covered by a fixed finite
collection of these paths.

To check (4), use [FIRST_HIT (3)](FIRST_HIT.md) for the row
constants with both source choices. Truncate to $x\le X$ at
uniform sum norm cost $O_A((1+\log X)^{-A})$. The boundary
terms cost $O(1/Y)$. For each fixed x in a nonescaping component
the orbit is finite. In an escaping component it merges after
finitely many steps with the designated path of $m_C$. Thus
outside a finite set of y, this x reaches y exactly when y
lies on that path. As y grows there, $U_{\tau_y(x)}(x)\to U(x)$
because the hit times diverge. This proves (4) with the source
cutoff retained and the component sums correspondingly cut.

To remove X on the component side use the sum-norm grouping
of [PROFILE §3](../harmonic/PROFILE.md) for the uncorrected
coefficients. For the corrected coefficients it applies as
in TRIT §3 and [ENERGY §3](../harmonic/ENERGY.md). Explicitly,
on an octave $[2^i,2^{i+1})$, the value $U(x)$ can be replaced
by $U(T^s x)$ at cost $O(2^{s-i})$ pointwise with
$s=\lfloor i/4\rfloor$. The remaining product and any sign by
component are readable at s. Thus the Tao estimate applies over
each partial octave and gives the same uniform tail. The signed
sum of the corrected coefficients in a given C equals
$\nu\bar U_C$ by the doubling and odd predecessor identity of
TRIT §3 restricted to that invariant component. Also
$\bar U_C\asymp d_C>0$ uniformly over escaping C by the
simple-path product bound in FIRST_HIT and the positive density
theorem of CURRENT. This proves (4) and the assertions about
the constants.

## 3. Hitting a prescribed high grade

By (1) of FIRST_HIT with $D_y\ge h$, and by (4) above, the
upper bounds in the limits follow immediately since
$0<f\le1$. For the lower bounds fix any escaping C. Along
$y_j=y_{C,j}$ write $r_j=r_j(m_C)$. By the simple-path
bound on U,
$$
     q_j(m_C)\log 3-j\log2
       =\log(y_j U_j(m_C)/m_C)\longrightarrow+\infty .
$$
Thus $r_n\ge\lambda n$ for all sufficiently large n. Since
$2k-n=\lambda n-2h\ge0$, the unit steps of $r_j$ visit each
of the consecutive integer levels
$$
     2k-n,\ \ldots,\ 2k-n+\lfloor\sqrt h/\log h\rfloor
$$
by date n. Choose one such j at each level. The corresponding
states are distinct. By the octave count in FIRST_HIT §2,
for some absolute $\eta>0$ at most $O(Z^{1-\eta})$ states of
a simple path are below Z. Taking $Z=\sqrt h$, at least one
selected state has $y_j\ge\sqrt h$. Each selected state satisfies
$$
  \log y_j
     =\log(m_C/U_j(m_C))+\tfrac12(\log3)r_j-\nu j
      \le k\log3-\tfrac12 n\log3+o(n)
$$
and so is below $3^k$. It has no return. Its least ancestor
is $m_C$ since all ancestors lie in C, and its first-hit
excess there is $r_j$. Therefore the Gaussian factor of
FIRST_HIT (1) is $1-o(1)$ since
$|2k-n-r_j|=o(\sqrt h)$ and $D_y\ge h$. This gives the
lower bound for C by (4). Take the supremum over C. A positive
supremum is attained by summability.

For (3) take $Z=\sqrt n$ instead, and the same levels.
The upper bound on $\log y_j$ now reads
$O_C(1)+\frac12(\log3)\sqrt h/\log h$, which is at most
$\sqrt n/\log n$ for large n. Apply Stirling to the central
binomial coefficient. This proves (3).

The vanishing estimate would rule out escape only. The first-hit
restriction removes repeated laps even on a hypothetical extra
cycle, so these peak tests do not exclude such a cycle.
