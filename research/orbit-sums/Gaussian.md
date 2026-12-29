# A local Gaussian law for the actual unweighted sums

**Explore · PROPOSED, written proof.** Use binary logs.
For $N$ distinct consecutive ordinary shortcut states
$T(2x)=x,\ T(2x+1)=3x+2$, or distinct consecutive positive
odd states, assume
$$
        X\subset [M,FM],\qquad M\le N^B
$$
with $F,B$ fixed. This note uses [Shells](Shells.md) and
[Gap](Gap.md) to give asymptotic counts of central sums of
the **original states**, with no normalization of individual
summands. [Progressions](Progressions.md) deals also with
filling rare residue classes exactly.

## 1. Result

Take independent uniform samples $U_1,\ldots,U_R$ from $X$
and any fixed choices of signs $\varepsilon_j\in\{-1,1\}$,
and set
$$
 S=\sum_{j=1}^R\varepsilon_j U_j,\quad
 b=\mathbb E S,\quad v=\operatorname{Var}(U_1/M),\qquad
 F_v(u)=\frac{\exp(-u^2/(2v))}{\sqrt{2\pi v}} .
$$
On the shortcut clock put $d=1$. On the odd clock take
$$
           d=\operatorname{lcm}\{2^a-2:\ a\ge2,\ 2^a\le 3F+1\}
$$
with value one for an empty set. For a sufficiently large
constant $C_{F,B}$, uniformly over integers
$R\ge C_{F,B}\log\log N$ and $t\in\mathbb Z$,
$$
  \boxed{\displaystyle
 M\sqrt R\,\Pr(S=t)=
       d\,\Pr(S\equiv t\bmod d)\,
             F_v\!\left(\frac{t-b}{M\sqrt R}\right)+o(1).}       \tag{1}
$$
Here $v\asymp_F1$ and the error tends to zero as $N\to\infty$.
The residue factor for odd states is necessary in the argument.
For instance all states are odd so the parity of their sum is
prescribed. The result is additive and need not give an asymptotic
relative to the main term on a very rare class.

Consequently on the shortcut clock each integer
$|t-b|\le A M\sqrt R$ for fixed $A$ has
$\asymp_{A,F} N^R/(M\sqrt R)$ ordered representations, with
the asymptotic in (1). In particular there is a genuine interval
of that central width for positive sums. For both clocks at
even order $R=2s$ the energy
$$
        \#\{(x_1,\ldots,x_{2s})\in X^{2s}:
                   \textstyle\sum_{j\le s}x_j=\sum_{j>s}x_j\}
                        \asymp_F\frac{N^{2s}}{M\sqrt{s}}          \tag{2}
$$
has optimal scale. Indeed in this case $\Pr(S\equiv0\bmod d)$
is the sum of squares of $d$ probabilities and hence at least
$1/d$. The upper bound at this order holds even for a linear
equation with any nonzero real coefficients, by the integral
Hölder argument in [Energy §3](Energy.md).

## 2. A global moment

Write $e(y)=\exp(2\pi i y)$,
$\phi(\alpha)=\mathbb E e(\alpha U_1)$.
There is an even $r\asymp_{F,B}\log\log N$ with
$$
                        \int_0^1|\phi|^r\ll C_F^r/M .            \tag{3}
$$
In fact take the $N'\gg_F N$ odd states and their mantissas
$m_i=2^{\{\log x_i\}}$. Split $X$ into its boundedly many
octaves $[2^j,2^{j+1})$. Within an octave, apart from at most
one singleton, $X$ is a submultiset of the $2^j m_i$, as in
Energy §2. For the shortcut clock send each even state to
the next odd one in the segment. A specified odd state has at
most one dyadic multiple per octave, and there is at most
one state per octave in a terminal even run.

For each octave, $D=2^j\asymp_F M$ and
$(N')^{1/2}\le M\le (N')^{B+1}$ for large $N$.
Apply Shells (1) to $v_i=Dm_i$ at $s=s_{\min}$, with
$\lambda=2^{-s}\asymp_{F,B}1/\log\log N$ and common sufficiently
large even $r\asymp_{F,B}\log\log N$. On an interval of width
$\lambda$ centered anywhere, the $r$-th absolute moment of
the Fourier sum on any submultiset, normalized by $N$, is
$O_{F,B}(1/M)$. To see this, majorize the indicator by twice
the tent $(1-|\alpha-\alpha_0|/\lambda)_+$ at its center
$\alpha_0$. Expand the even absolute power. Each signed
tuple contributes in absolute value at most its contribution
against the same tent centered at zero, since the tent has
nonnegative Fourier transform before translation. At zero
we may add all missing tuples and use Shells, since
$N'\le N$. Restoring one singleton costs at most a factor
$2^r$ and an additive $2^r/N^r$, negligible for large $N$.
Summing over octaves by the triangle inequality in $L^r$
and covering the circle by $O(1/\lambda)$ intervals proves
(3), increasing $C_F$ to absorb the covering number.

## 3. Away from the bounded set of rational centers

For every fixed $\epsilon>0$, uniformly outside the intervals
of radius $\epsilon/M$ about $j/d$ modulo one, one has
$$
                      |\phi(\alpha)|\le1-\delta_\epsilon         \tag{4}
$$
for large $N$. On the shortcut clock this is
[Gap (4)](Gap.md). For the odd clock, suppose instead that
the modulus tends to one along a sequence. Write
$2^{a_i}x_{i+1}=3x_i+1$. Since $2^{a_i}\le3F+1$
and the mean of the $a_i$ tends to $\log 3$ by telescoping,
there are positive proportions of transitions with $a_i=1$
and with $a_i\ge2$. Outside $o(N)$ dates the phases
$\alpha x_i$ are $o(1)$ from a common $t_0$ modulo one.
A good pair with $a_i=1$ therefore gives
$t_0=-\alpha+o(1)$ modulo one. Another with $a_i\ge2$
gives $(2^{a_i}-2)\alpha=o(1)$ modulo one.
Hence $d\alpha=o(1)$ and $dt_0=o(1)$ modulo one.

Expand to the shortcut segment from the first odd state
through the last. All these states are distinct, since each
is a dyadic multiple of its next odd state, taking that state
itself at an odd date, and the powers are distinct within
each such group. They lie in $[M,2FM]$ with boundedly many
per group. Thus $d\alpha x$ is $o(1)$ modulo one at all but
a vanishing fraction of the expanded dates. But
$\|d\alpha\|_{\mathbb R/\mathbb Z}\ge d\epsilon/M$ under
the assumed exclusion, contradicting Gap (4) there.
This proves (4) for both clocks.

## 4. The central integrals

The scaled variance $v$ is bounded above by $F^2$. For a
lower bound, a positive proportion of successive pairs on
either clock differ by at least $M/2$. On the odd clock use
$a_i=1$, and on the shortcut clock use all odd departures
as in Gap §2. Each such pair has an entry at distance at
least $M/4$ from the mean. Thus $v$ is bounded below.

Let $Y=(U_1-\mathbb E U_1)/M$. For $j=0,\ldots,d-1$ put
$$
         \chi=e(jU_1/d),\quad c=\mathbb E\chi,\quad
         p=1-|c|,\qquad f(z)=\mathbb E\chi e(zY).
$$
For any fixed $d$, $\mathbb E|\chi-c|\ll_d p$. Indeed
$1-|c|^2=\tfrac12\mathbb E|\chi-\chi'|^2$ for independent
copies, so $\Pr(\chi\ne\chi')\ll_d p$ by finite separation.
Now use $\mathbb E|\chi-c|\le\mathbb E|\chi-\chi'|$.
It follows from Taylor expansion and centering that
$$
             f(z)=c(1-2\pi^2v z^2)+O_F(|z|^3+p|z|).
$$
Consequently there is a sufficiently small fixed
$\epsilon>0$, depending only on $F$, with
$$
               |f(z)|\le \exp(-c_F(p+z^2))
                         \qquad (|z|\le\epsilon).               \tag{5}
$$
For $p\le 1/2$ absorb the errors into the two savings,
and for larger $p$ use the fixed gap at zero.

In Fourier inversion at $\alpha=j/d+z/M$ the centered
single-factor transforms are $f(z)$ for a plus sign and
$\overline{f(z)}$ for a minus sign. The remaining factor
is $e(-jt/d-z(t-b)/M)$. After setting $w=z\sqrt R$,
the product of transforms equals
$$
          c^{R_+}\bar c^{R_-}\exp(-2\pi^2 v w^2)+o(1)           \tag{6}
$$
uniformly on bounded $w$, where $R_\pm$ count the signs.
Indeed if $Rp$ is bounded the Taylor error multiplied by $R$
is $O_F((|w|^3+Rp|w|)/\sqrt R)$ on bounded $w$ and
the quadratic powers converge to the exponential uniformly.
If $Rp\to\infty$, both sides vanish by (5). Subsequence
extraction covers the general case. The Gaussian majorant
in (5) gives uniform integrated convergence, also with the
remaining factor of modulus one.

Outside these arcs, by (3)–(4), the absolute integral
multiplied by $M\sqrt R$ is
$$
                     \ll \sqrt R\, C_F^r(1-\delta_\epsilon)^{R-r}
                                =o(1)
$$
for a sufficiently large constant in $R\ge C_{F,B}\log\log N$.
On each arc the integral of the Gaussian in (6) with the
last oscillation is its usual transform $F_v((t-b)/(M\sqrt R))$.
The remaining sum of
$e(-jt/d)c^{R_+}\bar c^{R_-}$ over $j$ is exactly
$d\Pr(S\equiv t\bmod d)$ by orthogonality. This proves (1).

No estimate here puts the correct-order moment at fixed
order, including pair energy. Nor is such a bounded strip
known to occur for arbitrarily large $N$.
