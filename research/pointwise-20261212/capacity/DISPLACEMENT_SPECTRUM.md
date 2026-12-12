# Small-frequency asymptotics for the count displacement

**Proposed written theorems, source-qualified.** Write $Q_n(x)$ for
the count of odd departures in n shortcut Collatz steps and
$$
 H(h)=\lim_n\mathbb E|Q_n(x+h)-Q_n(x)|,\qquad h\in\mathbb Z,
$$
with x Haar binary. Use natural logarithms,
$\lambda=\log2-\frac12\log3$ and $c=(\pi\lambda)^{-1/2}$.
The following describes a positive spectral measure for H,
including its behavior near rational points. We use
[SPECTRUM](SPECTRUM.md) and
[PR 225, LOCAL_TERNARY_PROGRESSION_LAWS (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
with their named inputs.

On the punctured circle $\mathbb T\setminus\{0\}$ there is a
unique even nonnegative measure $\nu$ with
$$
 H(h)=\int (1-\cos(2\pi h t))\,d\nu(t).
$$
Write $m$ for its image under $t\mapsto-\log\|t\|$, where
$\|t\|$ is distance to the nearest integer. Then
$$
 \boxed{\quad m([0,R))\sim c\sqrt R,\qquad
        \sqrt R\,m(R+ds)\ \longrightarrow\ \tfrac12 c\,ds .\quad} \tag{1}
$$
The second convergence is vague on the real line, so in particular
it applies to every fixed bounded interval. The first relation
uses the typical displacement from SPECTRUM. Passing to the
local scale requires additional information. With two further
inputs, §7 gives power error terms in R and allows shrinking
intervals of a small inverse power length.

Use $B(\theta,r)=\{t:\|t-\theta\|\le r\}$ with zero removed.
For every fixed $A>0$ there exists $b_A>0$ such that uniformly
in integers $1\le q\le e^{b_A R}$,
$$
 \boxed{\quad
  \sum_{\substack{0<j<q\\j/q\ \mathrm{not\ dyadic}}}
      \nu(B(j/q,e^{-R}))\ll_A R^{-A}.\quad}                       \tag{2}
$$
In contrast, for some absolute $b_0>0$, uniformly in
$1\le d\le b_0 R$,
$$
 \boxed{\quad
   \sum_{\substack{0<j<2^d\\j\ \mathrm{odd}}}
    \nu(B(j/2^d,e^{-R}))
            \sim\frac{c\lambda}{2\sqrt{R-\lambda d}}.\quad}       \tag{3}
$$
In particular at the single point $1/2$ the constant in front
of $1/\sqrt R$ is $\frac12\sqrt{\lambda/\pi}$. The totals in
(2)–(3) are over all indicated numerators, without division by
their number.

We also obtain, for all positive integers h and k,
$$
 \boxed{\quad
    |H(4^k h)-H(3^k h)|\ll\sqrt k,\qquad
    |H(3h)-H(h)|\ll 1+\log\log(2+h).\quad}                        \tag{4}
$$
The first estimate is uniform even when k is much smaller
than $\log h$. The mechanism is a renewal equation in the
logarithmic radial variable, with a forcing measure whose
two signs come from different rational centers.

## 1. Spectral representation and averaged growth

At finite n write
$$
  f_{n,r}(x)=1_{Q_n(x)\ge r},\qquad 1\le r\le n.
$$
The absolute count difference is the sum over r of the squared
differences of these indicators. They are functions on
$\mathbb Z/2^n\mathbb Z$. By Fourier expansion with normalized
counting measure on this group, the finite-time displacement
$H_n(h)$ has the asserted spectral formula with
$$
       \nu_n=2\sum_{0<j<2^n}\sum_{r=1}^n
             |\widehat f_{n,r}(j)|^2\,\delta_{j/2^n}.
$$
We have $H_n(h)\uparrow H(h)\ll\sqrt{\log(2+|h|)}$
by the martingale drift and SPECTRUM §1. The even measures
$(1-\cos(2\pi t))\nu_n$ on the full circle converge weakly
to a finite measure $\xi$. Indeed their masses are bounded
and their Fourier coefficients converge to
$$
          \tfrac12(H(h+1)+H(h-1)-2H(h)).
$$
In the integral against $\xi$ the quotient
$(1-\cos(2\pi h t))/(1-\cos(2\pi t))$ is continuous with
value $h^2$ at zero. Its integral is H(h), so $\xi$ has no
atom at zero by the growth bound. Division gives $\nu$, and
the same Fourier coefficient calculation proves uniqueness.

Conditioning on the first parity when the shift is even gives
$$
           H(2h)=\tfrac12(H(h)+H(3h)).
$$
Indeed on the first step the grades agree and the new shift
is h or $3h$ with equal probabilities, with the first state
still Haar conditionally. By uniqueness, writing $[j]$ for
multiplication by j on the circle,
$$
                  [2]_*\nu=\tfrac12(\nu+[3]_*\nu)                 \tag{5}
$$
on the punctured circle, discarding any atoms sent to zero.

Let $D_N(t)=N^{-1}\sum_{0\le j<N}\exp(2\pi i j t)$.
The integral of $1-|D_N|^2$ against $\nu$ equals
$\mathbb E H(i-j)$ on independent uniform
$0\le i,j<N$. It is asymptotic to $c\sqrt{\log N}$.
In fact (1) of SPECTRUM gives this for all but $o(N)$
displacements up to N, with an arbitrarily small fixed
relative error and then letting it decrease. Each displacement
has probability $O(1/N)$ and we have the uniform upper bound.

Write $M(R)=m([0,R))$. The kernel $1-|D_N|^2$ is in $[0,1]$,
is $O(N^2\|t\|^2)$ at small t and is $1+O((N\|t\|)^{-2})$
away from zero. First take $N=\lceil e^{2R}\rceil$ to obtain
$M(R)\ll\sqrt{1+R}$ for $R\ge0$. Then for any fixed
$0<\eta<1$ take $N=\lceil e^{(1+\eta)R}\rceil$ for an upper
bound on $M(R)$ and $N=\lfloor e^{(1-\eta)R}\rfloor$ for a
lower bound. In the latter case the integral over radial
coordinates $\ge R$ is negligible by summing over unit
intervals with the preliminary bound on M. Letting $\eta$
decrease gives the first assertion of (1).

## 2. Rational points with an odd part in the denominator

Take $q=2^d q_0$, $q_0>1$ odd. Choose N a multiple of q
with $e^R/100\le N\le e^R/50$. Write $e(t)=\exp(2\pi i t)$.
We will estimate the Fourier coefficients of a full interval
of $f_{n,r}$, uniformly for all sufficiently large n depending
on R. For any positive integer x consider
$$
  U_{r,j}(x)=\frac1N\sum_{0\le i<N}f_{n,r}(x+i)e(ij/q).
$$
Let $G_r(a)$ be the mean of $f_{n,r}(x+i)$ over that interval
of i with $i\equiv a\bmod q$, and $G_r^*(a)$ the mean for
$i\equiv a\bmod 2^d$. For every B we can take $b_A$ small
enough, depending on B, that
$$
            |G_r(a)-G_r^*(a)|\ll_B R^{-B}                          \tag{6}
$$
uniformly in all these choices. To verify this, at fixed
$i\bmod2^d$ the first d parities agree across the class,
with some count l. The physical states after d steps are
exactly a progression of step $3^l$ inside a translated
interval of length $3^l N/2^d$, starting at its first term.
The extra restriction modulo q selects one class of step
$3^l q_0$ there. Compare the two classes to that whole physical
interval by PR 225 (1), valid for arbitrary odd modulus and
for the joint law of the state and grade at any sufficiently
late date. The moduli are at most $3^d q_0$ and the length
has logarithm comparable to R, so the small power condition
holds by choosing $b_A$ small. Use the count at $n-d$ with
threshold shifted by l. The required lower bound on n can be
taken uniform.

By Parseval on $\mathbb Z/q\mathbb Z$,
$$
 \sum_{j:\ q_0\nmid j}|U_{r,j}(x)|^2
     =\frac1q\sum_{a\bmod q}|G_r(a)-G_r^*(a)|^2 .
$$
Here j runs through residues modulo q. Sum over r, using
(6) on one factor and centering the other at $f_{n,r}(x)$.
The result is at most
$$
       C_B R^{-B}\frac{2}{N}\sum_{i<N}|Q_n(x+i)-Q_n(x)|.
$$
Average over a full period of positive x. This costs
$O_B(R^{-B+1/2})$ by the uniform bound on $H_n$.

On the other hand the average in x of
$2\sum_r|U_{r,j}(x)|^2$ is exactly
$$
                   \int |D_N(t-j/q)|^2\,d\nu_n(t)
$$
for the j in question, by Fourier expansion and evenness.
The zero frequency drops out since q divides N. Pass to the
limit using the continuous quotient by $1-\cos(2\pi t)$,
with the removable value at zero. On $B(j/q,e^{-R})$ the
kernel is bounded below by an absolute positive constant by
the choice of N. Taking $B>A+1$ proves (2).

## 3. Logarithmic renewal and the half-integer concentration

For $j=2,3$ let $m_j$ sum the logarithmic distance measures
about the $j-1$ nonzero fractions of denominator j. We only
use them at sufficiently large logarithmic radii. The preceding
estimate gives $m_3([R,\infty))\ll_A R^{-A}$ for every A,
including any putative mass at infinite radius.

Write $a=\log 2$, $b=\log(3/2)$, $\ell=a+b=\log3$ and
$\tau_y$ for translation of measures by y to the right. Define
$$
        P=\tfrac12(\tau_a+\tau_{-b}),\qquad E=Pm-m.
$$
Taking in (5) points of logarithmic distance
$x-a$ from zero gives, on sufficiently large x,
$$
                         E=m_2-\tfrac12\tau_{-b}m_3.              \tag{7}
$$
For clarity we first check that there is no atom at $1/2$.
For each d let $u_d$ be the sum of the masses of atoms at
odd fractions of denominator $2^d$. Equation (5) gives
$u_{d+1}\ge u_d$ since tripling permutes those fractions.
But $\sum_{d\le D} u_d\le M(D\log 2+1)\ll\sqrt D$,
so they all vanish. Thus no atom at a rational center occurs
in this passage. More explicitly, for a radial set J at
large coordinates, the inverse under doubling of the annuli
at $J-a$ consists of annuli at J about 0 and $1/2$.
The inverse under tripling uses $J+b$ about all three centers.
This proves (7).

The signed measure E has finite total variation by (7)
and is supported on a half-line bounded below. Its total
mass is zero. Indeed $E(( -\infty,R))$ is a linear combination
of m on two bounded-width intervals next to R, tending to zero
along some sequence by $M(R)=O(\sqrt R)$. Hence
$$
 F(R):=E([R,\infty))
        =\tfrac12\big(m([R-a,R))-m([R,R+b))\big).                \tag{8}
$$
Integrate from a fixed large constant to X. The right side
is $\lambda M(X)+o(\sqrt X)$ since
$\lambda=(a-b)/2$ and bounded-width endpoint intervals
cost $o(\sqrt X)$ by the first part of (1). On the left
we may replace F by the nonincreasing nonnegative function
$m_2([R,\infty))$, at total cost $O(1)$ by (2) and (7).
Thus
$$
       m_2([R,\infty))\sim F(R)\sim
                            \frac{c\lambda}{2\sqrt R}.            \tag{9}
$$
For the differentiation step bound the monotone function
at R by its averages on $[(1-\delta)R,R]$ and
$[R,(1+\delta)R]$, then send $\delta\downarrow0$.
In particular
$$
       |E|([R,\infty))\ll R^{-1/2},\qquad
       |E|([R-C,R+C])=o_C(R^{-1/2})                               \tag{10}
$$
for fixed C.

## 4. The local radial limit

We first show $m([R,R+1])\ll R^{-1/2}$.
Iterating $m=Pm-E$, for $1\le n\le R/4$,
$$
                   m=P^n m-\sum_{j<n}P^j E.                        \tag{11}
$$
On the interval under consideration the negative part of E
in the last sum costs $O_A(R^{1-A})$ by (7) and (2).
Average over those n and use the elementary renewal estimate
$$
             \sup_y\sum_{n\ge1}(P^n\delta_0)([y,y+1])<\infty .
$$
To see this, $P^n\delta_0$ is the law of
$na-\ell\operatorname{Bin}(n,1/2)$ with mean $\lambda n$.
Its mass in the given interval is
$\ll n^{-1/2}\exp(-c'(y-\lambda n)^2/n)$ by the local binomial
bound. When $y>1$ the n comparable to $y/\lambda$ give
a bounded Gaussian sum, and the tails are bounded
geometrically. For $y\le1$ the large n already have
geometric decay. Thus the averaged contribution of $P^n m$
is at most $C M(2R)/R$, as required.

Every sequence $R\to\infty$ now admits a subsequence along
which $\sqrt R\,m(R+ds)$ converges vaguely to a positive
measure U bounded by an absolute constant on every unit
interval. By (10) the limit satisfies $PU=U$. It is translation
invariant. Indeed $U=P^n U$ and the total variation distance
between a binomial law and its unit shift is $O(1/\sqrt n)$
by unimodality. Testing against any continuous compactly
supported function proves $\tau_\ell U=U$ since all its
translates have uniformly bounded integrals in absolute value.
Now $PU=U$ gives $\tau_a U=U$ as well, and $a/\ell$ is
irrational by prime factorization. By density U is a constant
multiple of Lebesgue measure. Relation (8) and limit (9)
give that constant times $\lambda$ equal to $c\lambda/2$.
This proves the second assertion of (1).

## 5. All dyadic layers in the small power range

Write $U_d(R)$ for the left side of (3). By (9) we have the
claim for $d=1$. Use in (5) the union of the balls of radius
$e^{-(R-a)}$ about all primitive dyadic fractions of denominator
$2^d$. The doubling preimages have primitive denominator
$2^{d+1}$ and radius $e^{-R}$. Of the tripling preimages,
one per center is dyadic of the same denominator, and
the rest have odd part three. Thus
$$
     U_{d+1}(R)=\tfrac12(U_d(R-a)+U_d(R+b))+O_A(R^{-A}) .
$$
The error follows from (2) with modulus $3\cdot2^d$.
Here we need only $A=3$. Choose $b_0$ small enough for
disjointness and for that estimate to hold at all intermediate
radii in the iteration, which remain between $R/2$ and $2R$.
For $d\le b_0 R$ it follows that
$$
     U_d(R)=\mathbb E U_1(R-(d-1)a+\ell\operatorname{Bin}(d-1,1/2))
                                               +O(R^{-2}).
$$
The random argument differs in mean absolute distance from
$R-\lambda d$ by $O(1+\sqrt d)$. The uniform asymptotic from
(9) over this range proves (3).

## 6. Variation bounds and compensation

For $R$ large take $n=\lfloor R/4\rfloor$. We claim the
following bounds for total variation restricted to $[R,2R]$:
$$
 \begin{split}
  \|\tau_{-\ell}m-m\|&\ll1,\\
  \|\tau_{-2k\lambda}m-m\|&\ll
       \frac{k}{\sqrt R}(1+\log(R/k))
                   \qquad(1\le k\le R/16).
 \end{split}                                                       \tag{12}
$$
The first bound follows by translating (11) and subtracting.
For the $P^n m$ term use the binomial unit-shift bound
$O(n^{-1/2})$ from §4 times $m([R/2,3R])=O(\sqrt R)$.
For the other terms use
$C|E|([R/2,3R])\sum_{j<n}(1+j)^{-1/2}=O(1)$.

For the second bound, compare (11) with its translate by
$-2k\lambda$ **using $n+2k$ steps in the translated formula**.
For each $j\ge0$ we have
$$
 \|\tau_{-2k\lambda}P^{j+2k}\delta_0-P^j\delta_0\|_{\rm TV}
                              \ll \min(1,k/(1+j)).                 \tag{13}
$$
Indeed the lattice points now agree up to extension of the
range, since $2\lambda=2a-\ell$. In the binomial variable the
extra law is $\operatorname{Bin}(2k,1/2)-k$. Adding one centered
pair of steps changes the mass function by one fourth of its
centered second difference. This has sum norm $O(1/(1+j))$ on
the j-step binomial by splitting that law into two comparable
binomial factors and taking one difference on each. Telescope
over k pairs and also use the trivial bound two.

Thus the term with m costs $O(k/\sqrt R)$. The unpaired
$2k$ terms with E cost $O(k/\sqrt R)$ by (10). The others
cost
$$
 C|E|([R/2,3R])\sum_{j<n}\min(1,k/(1+j))
       \ll (k/\sqrt R)(1+\log(R/k)).
$$
All the original measures needed here are restricted to
$[R/2,3R]$ by the support bounds on the walk and $k\le R/16$.
This proves (12).

The total variation of $\tau_{-2k\lambda}m-m$ on the whole line
is $O(\sqrt k)$. Indeed below $16k$ use the cumulative
bound in (1), and above this sum (12) on doubling intervals,
absorbing bounded ranges into the implied constant. Since
$$
      H(h)=\int g_h(r)\,dm(r),\qquad
            g_h(r)=1-\cos(2\pi h e^{-r}),
$$
and $g_{4^k h}(r)=g_{3^k h}(r-2k\lambda)$, this proves the
first estimate of (4). It also gives, for every positive h,
$$
             |H(\operatorname{nint}((4/3)^k h))-H(h)|
                                                \ll\sqrt{k}.
$$
In fact replace h by a multiple of $3^k$ within $3^k$.
Both resulting integer corrections have magnitude $O(4^k)$,
and $|H(u)-H(v)|\le H(u-v)$ by the original absolute
differences. Zero is allowed in the comparison. The second
assertion of (4) follows by summing the first bound of (12)
up to $2\log(2+h)$, using $g_{3h}(r)=g_h(r-\ell)$ and
$g_h(r)\ll h^2 e^{-2r}$ in the remaining tail.

More generally for $k\ge1$ and $L=\log(2+h)$,
$$
        |H(3^k h)-H(h)|\ll
               k(1+\log^+(L/k^2)).
$$
Use $M(16k^2+O(k))=O(k)$ below $16k^2$. On higher doubling
intervals up to $2L+16k^2$ telescope the first part of (12)
k times, with all translated intervals covered by a bounded
number of comparable intervals. Above that range both original
integrands against m have an exponentially small tail.

## 7. Rates and shrinking tests

Here we use two more inputs.
[PR 230, WINDOW (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/WINDOW.md)
supplies the precritical count law in an arbitrary translated
interval, and the finite Diophantine type used in
[ROTATION §1](../rotation/ROTATION.md) supplies a rate of equidistribution.
In this section we prove for some absolute $\sigma>0$
$$
 \begin{split}
 M(R)&=c\sqrt R+O(R^{3/10}),\\
 U_d(R)&=\frac{c\lambda}{2\sqrt{R-\lambda d}}+O(R^{-3/5})
                       \qquad (1\le d\le b_0R),\\
 \sqrt R\,m([R,R+u))&=cu/2+O(R^{-\sigma})
                       \qquad (0\le u\le1).
 \end{split}                                                        \tag{14}
$$
The same last formula holds with a closed interval. In particular
the relative error tends to zero even for $u\ge R^{-\sigma/2}$.

For integer N put $L=\log N$ and
$s=\lfloor(L-L^{3/5})/\lambda\rfloor$. Take independent uniform
i and j in $[0,N)$ and a Haar x. The pair of counts
$Q_s(x+i),Q_s(x+j)$ is within $O(L^{-3})$ in total variation
of two independent $\operatorname{Bin}(s,1/2)$ variables.
Indeed choose a positive integer representative of x modulo
$2^s$ and apply WINDOW with $\alpha=1/10$ and empty observation
set, retaining only the grade at s. Conditional on this representative
the choices are independent. By Vandermonde's identity the difference
of the two model variables has law
$\operatorname{Bin}(2s,1/2)-s$, of absolute first moment
$s4^{-s}\binom{2s}s=\sqrt{s/\pi}+O(s^{-1/2})$ by telescoping
and Stirling. Hence
$$
               \mathbb E H_s(i-j)=c\sqrt L+O(L^{1/10}).
$$
To compare with H take $m'=\lceil L/\log 2\rceil$ and
$n'=\lceil m'\log 2/\lambda\rceil$. The gap martingale
with increments bounded by one has mean absolute change from
s to $n'$ at most $\sqrt{n'-s}=O(L^{3/10})$. By SPECTRUM (4)
the subsequent cost is $O(L^{1/4})$ uniformly. Thus the
integral of $1-|D_N|^2$ in §1 is $c\sqrt L+O(L^{3/10})$.
It differs from $M(L)$ by $O(L^{-1/2})$, by the kernel bounds
there and $m([y,y+1])\ll y^{-1/2}$ for large y. In detail,
outside the band $L/2\le y\le 2L$ the cost is exponentially
small, while in the band the discrepancy with the step function
is $O(e^{-2|L-y|})$. Monotonicity between consecutive logarithms
proves the first line of (14).

In the proof of (9) the integrated error can now be taken
as $O(X^{3/10})$. Use averages of length $R^{9/10}$
on either side of R to obtain
$$
             U_1(R)=F(R)+O(R^{-2})=
                 c\lambda/(2\sqrt R)+O(R^{-3/5}).
$$
The mean absolute distance estimate in §5 contributes only
$O(R^{-1})$ to this main term. This proves the second line.
Also, on $[R-R^{9/10},R+R^{9/10}]$ we have
$|E|\ll R^{-3/5}$ by (7), using the two tails of $m_2$
slightly outside the interval.

We next prove for any fixed C on $[R-C,R+C]$ the variation
estimate
$$
              \|\tau_y m-m\|\ll_C R^{-1/2-1/30}
                       \qquad (y=\pm\ell,\ \pm a).                \tag{15}
$$
Apply (11) with $n=\lfloor R^{1/15}\rfloor$ and subtract
its translate by $\ell$. For the m term use the binomial
unit-shift estimate times $O_C(R^{-1/2})$, the uniform mass
bound on a translated test interval. The terms with E
cost at most $O(nR^{-3/5})$ in total, by the preceding estimate.
This gives (15) for $\ell$ and hence also $-\ell$.
Since $\tau_{-b}=\tau_a\tau_{-\ell}$, (7) gives the other two
cases.

Identify $[R,R+\ell)$ with a circle of circumference $\ell$
and use m restricted there. A rotation of the test set by a
changes its measure by $O(R^{-1/2-1/30})$ by splitting at the
wrap point and applying (15). Put $K=\lfloor R^{1/60}\rfloor$.
Take a reduced rational approximation $p/q$ to $a/\ell$
with $q\le K$ and $|q a/\ell-p|\le 1/K$. The finite type bound
gives $q\gg K^{1/B}$ for some fixed $B\ge1$, by applying the
linear forms estimate to $q\log2-p\log3$. For every starting
point the q rotations by $ja$, $0\le j<q$, therefore have
interval discrepancy $O(1/q+1/K)$ by comparison with the
regular q-grid. Average the rotated test sets. For each arc I
in this circle we get
$$
       m(I)=\frac{|I|}{\ell}m([R,R+\ell))
              +O(R^{-1/2-\sigma}),\qquad \sigma=1/(60B),
$$
because the accumulated rotation error costs at most
$O(KR^{-1/2-1/30})$. This works for arcs with either convention
at their endpoints, including a single point. Move $[R-a,R)$
into the circle by translating by $\ell$. Equations (8), (15)
and the estimate for F determine the mass per unit length to be
$c/(2\sqrt R)+O(R^{-1/2-\sigma})$. Since $\ell>1$, this
proves the last line of (14).

## Scope

The radial limit in (1) tests fixed continuous functions of
bounded support. It supplies no automatic uniformity at
exponentially small radial intervals. The estimates near
rationals involve a specified denominator and the indicated
relation between denominator and radius. For a single h the
weight $g_h$ oscillates increasingly rapidly across most
of $[0,\log h]$. These theorems do not settle the sharp
uniform lower bound for H, nor do they infer convergence
of an ordinary orbit from a Haar experiment.


[DisplacementSpectrum.lean](DisplacementSpectrum.lean) checks the
threshold distance identity and the full centered quadratic form
in §1, along with the first-difference product bound for a centered
pair in (13) on finite additive groups. For finite binomial supports
one can use a cyclic group of any sufficiently large period.
The analytic and probabilistic arguments remain written.
