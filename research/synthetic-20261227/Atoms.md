# What one finite correction trace reveals

**PROPOSED.** The first two results below are finite and elementary.
They do not use the inverse-ray decoder, a distribution theorem,
or any unproved claim about cycles. The final density statements
are deductions under the earlier repository inputs specified in §4.

Let $Sx=(3x+1)/2^{v_2(3x+1)}$ on positive odd integers, $a_y=\log(1+1/(3y))$,
$a=a_1$ and $t_k(x)=\sum_{i<k}a_{S^i x}$. Use the unmarked trace
of [PositiveOverlap §1](PositiveOverlap.md) at any fixed depth $k\ge1$
and cutoff $X$,
$$
            M_{k,X}=\sum_{\substack{x\le X\\x\text{ odd}}}
                \frac{a_{S^kx}}{x}\delta_{t_k(x)} .
$$
Only each distinct position and the **total** mass there are retained.
The trace includes the endpoint in its weights, but stores no
individual endpoint tags. We use natural logs.

## 1. A single-depth separation with a fixed gap

At a position $t$ in the trace let $d(t)$ be the positive reduced
denominator of $3^k e^t$. Write $m(t)=M_{k,X}(\{t\})$. Then
$$
 \boxed{\quad
 \begin{array}{rl}
    d(t)m(t) \ge a>1/4 &\text{if the atom includes endpoint 1},\\
    d(t)m(t) <1/12 &\text{otherwise}.
 \end{array}\quad}                                               \tag{1}
$$
In the first case the contributing source for endpoint 1 is
**exactly** $d(t)$. Thus a single finite scalar trace recovers
the list of odd inputs up to $X$ that have reached 1 by odd step
$k$, including their correction positions. There is no need to
resolve the separate other contributions at such a position.

**Proof.** Write $y=S^k x$ and let $s$ be the accumulated number
of halvings. Since
$$
                   3^k e^t=2^s y/x ,
$$
the 2-adic order determines $s$. In lowest terms write
$y/x=b/d$ with $b,d$ odd, $d=d(t)$. All actual contributors
have $(x,y)=(nd,nb)$ for distinct positive odd $n$ prime to
three, since $k\ge1$. The number $b$ is also prime to three.
Consequently
$$
               d\, m(t)=\sum_{n\text{ present}}\frac{a_{nb}}{n}.
$$
The contribution of $b=n=1$ is $a>1/4$. If $b\ne1$ then
$b\ge5$. If $n\ne1$ then $n\ge5$. Use
$$
    \sum_{\substack{n\ge5\\ n\ {\rm odd}}}\frac1{n^2}
       <\sum_{\substack{n\ge5\\ n\ {\rm odd}}}\frac1{n^2-1}
       =\frac18,\qquad a_{nb}<\frac1{3nb}.
$$
The bound without endpoint 1 is therefore at most
$\max(1/24,9/120)=3/40<1/12$. This proves (1).

**Example.** At $k=2$, sources $113$ and $565$ reach odd
endpoints $1$ and $5$ with ten halvings each. Both have
$e^t=1024/1017$. For $X=565$ their masses combine at one point,
where $d=113$ and the scaled mass is $a_1+a_5/5$. The endpoint
1 can still be read exactly. The replay through $k=26$ on
odd inputs up to 4095 found 403 coincident positions among
52,658 distinct positions, counting each depth separately.
Twelve coincidences included an arrival at 1.

In fact $bd\,m(t)>1/4$ if the primitive pair $(d,b)$ is
present, and $bd\,m(t)<1/24$ otherwise. Use
$b\log(1+1/(3b))>b/(3b+1)\ge1/4$. Thus all coprime
source-endpoint pairs are read off at once. This does not
separate all nonprimitive pairs.

**Stable recovery in mass.** Let
$\psi(z)=\max(0,\min(1,6z-1/2))$. For $M=M_{k,X}$,
$$
        \mathcal D_k M
            =\sum_t \frac{\psi(d(t) M(\{t\}))}{d(t)}\,\delta_t
            =\sum_{\substack{x\le X\ \mathrm{odd}\\S^kx=1}}
                              \frac{\delta_{t_k(x)}}x .          \tag{2}
$$
On the rational location grid the map on the left is
6-Lipschitz in total variation, uniformly in $X,k$. Evaluate
one atom at a time, using zero for absent masses. This also
allows missing atoms, or small spurious ones. On the exact
input the formula is unaffected by scaled mass errors smaller
than $1/16$ if one instead uses the hard threshold $1/6$.
The Lipschitz claim is for the continuous clipped formula.

Location error is a different issue. Distinct $3^ke^t$ values
are rationals of denominator at most $X$ and differ by at least
$X^{-2}$. Thus for example absolute error below $1/(3X^2)$
in this coordinate permits unique recovery by testing the finite
denominator range. The analogous sufficient tolerance on $t$ for
$X=2^{20k}$ is $2^{-44k-3}$, since $3^k e^t\le4^k$.
If a list is binned, use bins narrower than this bound,
reconstruct the locations and merge repetitions. This is a
fine-resolution statement. It does not imply that weak convergence
or polynomially fine histograms at one depth suffice.

## 2. Positive intersections at arbitrary distinct delays

There is another elementary way to remove false matches, useful
when a position's denominator is not supplied. Set
$$
           M_j(J)=M_{k+j,X_j}(J+ja),\qquad X_0=X,
$$
for nonnegative integers $j$. In this section take the same cutoff
$X_j=X$ unless indicated. On an interval $I$ suppose every first
arrival at 1 has log correction at most $B$, and $\inf I>B-a$.
One may take $B=1000$ by the elementary octave count of
[PR 237, TRACE §3][trace], or $B=0.498$ by
[PR 237, BUDGET][budget]. An unconditional elementary option
at any depth is to use a sufficiently high $I$ with the octave bound.

Let $J$ be **any** finite set of $m\ge2$ distinct nonnegative
delays containing zero. Write $R=\mathcal D_k M_0$ and use
the minimum of the masses at each atom as the meet. On $I$,
$$
     0\le \left(\bigwedge_{j\in J}M_j\right)-a R .               \tag{3}
$$
For any $Y\ge1$ the total excess in (3) is at most
$$
      M_0^{y>Y}(I)+\frac{4Y}{3m^2}
                   \sum_{\substack{x\le X\ {\rm odd}\\
                    S^kx\le Y,\ t_k(x)\in I}}\frac{1}{x}.
$$
Here $M_0^{y>Y}$ means the contribution of endpoints greater than $Y$.

**Proof.** At a fixed aligned position $t$ the rational number
$3^k e^t=2^{s-2j}y/x$ is common to every delay. Thus $y/x=b/d$
is constant, in the notation of §1. If the same endpoint $y$
appears at two delays then the source $x$ is identical too.
Equality of the corrections requires every intervening increment
to be the maximal value $a$, so $y=1$. Furthermore, if a source
appears with endpoint 1 at some positive delay it already had
endpoint 1 at base depth. Otherwise its first arrival was at
$k+l$, $l\ge1$, with correction $t+la>B$.
Hence the endpoint-1 contribution is independent of the delay,
and each other multiplier $n$ occurs at most once across the
entire list. This proves (3).

Of the $m$ delays, at most $\lfloor m/2\rfloor$ can contain
any nonstandard contribution with $n\le m/2$. On the remaining
delays the total excess summed over delays is at most
$2/(3bd\,m)$. Indeed for the first odd $n_0\ge5$ greater than
$m/2$, the sum of $1/n^2$ over odd $n\ge n_0$ is below
$1/(2(n_0-1))\le 2/m$ by telescoping. Hence the least excess
is at most $4/(3bd\,m^2)$. Charge any atom with a base
contribution of endpoint $y\le Y$ to one such source
$x=nd$. Since $x/(bd)=n/b\le y\le Y$, its excess is at
most $4Y/(3m^2 x)$. All remaining atoms together cost
at most $M_0^{y>Y}(I)$.

For $X_j\ge X$ the same lower bound holds. In the upper
bound add $a\sum_{x>X,\ S^k x=1,\ t_k(x)\in I}1/x$ to account
for new standard sources. A new standard source contributes at
most its full weight to the minimum. For the cutoff $2^{20k}$
this additional term is exponentially small by TRACE §2.
The proof works for sparse or widely separated delays.

## 3. Recovering other cycle slopes by two averages

For this result take coprime positive $P,Q$ with
$\delta=P\log 2-Q\log 3>0$. Give an odd cycle $C$ the pair
$(N_C,p_C)$ of total halving count and odd period. Say that it
matches if the pair is an integer multiple of $(P,Q)$.
Use scalar observations only, with cutoffs $X_j=2^{20(k+jQ)}$.
On any fixed bounded half-open interval $I$ above 1000 define
$$
 \begin{aligned}
 A_{k,L}(J)&=\frac1L\sum_{j=0}^{L-1}
                M_{k+jQ,X_j}(J+j\delta),\\
 H_{k,L,M}(I)&=(A_{k,L}\wedge A_{k,M})(I).
 \end{aligned}
$$
For $I$ of length $\delta$ and any integer sequences
$L=L(k)\to\infty,\ M=M(k),\ L/M\to0$,
$$
           H_{k,L,M}(I)\longrightarrow
                    \nu\delta\sum_{C\ {\rm matching}} d_C ,
                  \qquad \nu=\tfrac12\log(4/3).                \tag{4}
$$
Here $d_C$ is the logarithmic density of the basin. For example
one may take $L=\lceil\log(k+1)\rceil$ and $M=L^2$.
This claim uses the earlier TRACE and FIRST inputs, but needs
neither a singularity nor a decoder for real limiting laws.
It returns the total at a given slope, not the separate periods
of all cycles there. See [PositiveOverlap (6)](PositiveOverlap.md)
for the latter with stronger hypotheses.

**Only matching cycles persist.** At any common aligned atom,
$3^k e^t=2^{s-jP}y/x$. As in §2 a repeated endpoint forces the
same source. The two observations are separated by
$(j'-j)Q$ odd steps with $(j'-j)P$ halvings. Thus their common
endpoint belongs to a matching cycle. Every endpoint on another
cycle or off all cycles occurs at most once per aligned atom.
In fact at a given atom $t$ the total from all such occurrences
over all $M$ delays, before averaging, is at most
$3/(8bd)$ by §1.

**Truncate the first average.** Discard from $A_{k,L}$ atoms
arising from endpoints $>Y$, keeping the other summands at
coincident positions. By TRACE (3) and the count of lap
translations, the discarded mass is at most $\epsilon(Y)\to0$,
uniformly in $k,L$. Indeed each target has a summable bound for
its weighted mass in any interval of the fixed length, uniformly
in depth and location. On the remaining support the unmatched
contribution to the second average costs at most
$$
     \frac{3Y}{8M}\sum_{j<L}\sum_{\substack{x\text{ contributing}\\y\le Y}}
                          \frac1x=O_Y(L/M).
$$
Use $1/(bd)\le Y/x$ at one occurrence for each atom and the
same interval bound at finitely many targets. So the upper
limit of the meet is at most the limiting total of the matching
part of the second average.

**Matching masses.** Fix a matching cycle with
$(N_C,p_C)=n(P,Q)$. At a site $y\in C$ the period of its
limiting two-sided visit law is $n\delta$, with mass
$\nu d_C$ per period by TRACE §4. Uniformly in $j\ge0$,
its contribution at depth $k+jQ$ on $I+j\delta$ differs
by $o_{k\to\infty}(1)$ from that law times $a_y$ there.
Indeed write $j=ln+r$, $0\le r<n$. In TRACE (6) the first
arrival for an included term has odd depth
$k+rQ-hp_C$, where $h$ ranges over a fixed finite set of
integers determined by $I$, $r$ and the support $[0,1000]$.
To see this put the number of laps equal to $l+h$.
Since $\inf I>1000$, necessarily $h\ge0$. Thus the
fixed-target convergence of FIRST applies uniformly and the
source cutoff error is exponentially small. Averaging over
$r$ tiles one period. After summation over the sites, the
limiting contribution is $\nu d_C\sum_{y\in C}a_y/n
=\nu d_C\delta$. The summable bound permits exhaustion over
cycles.

**Matching at the atom level.** To obtain the lower bound,
keep any finite collection of matching cycles. For one such
cycle and fixed residue $r\bmod n$, the measures from that
cycle at $j=r+ln$ increase as atomic measures on the aligned
interval. Every existing source stays, returns to the same
endpoint and gains exactly $n\delta$ per block, and the
cutoffs are nested. Hence both averages dominate the sum of
the first $n$ measures, each multiplied by the lesser of
$\lfloor L/n\rfloor/L$ and $\lfloor M/n\rfloor/M$.
These lower bounds can be added over the finite collection
even at coinciding atoms. Taking limits and then exhausting
the cycles proves (4).

## 4. What remains

At $X=2^{20k}$, on a fixed half-open interval of length $a$
above 1000, the total in (2) tends to $\nu d_1$ by
[PR 237, FIRST][first] and [TRACE §4][trace]. Under these
inputs (3) gives total variation recovery of $a\mathcal D_k M_0$
on this interval with any number of distinct delays tending
to infinity. Indeed keep $Y$ fixed first and then use the
uniform summability from §3. The test for $d_1=1$ would
suffice by positive predecessor density in
[CURRENT §3][current]. Neither the finite extraction nor
positive intersections give the missing lower bound $\nu$.
The one-depth calculation trades analytic hypotheses for
information in exact atom positions. It does not speed up
testing a particular input by direct iteration.

[Finite controls](check_atoms.py) compare the decoder to
tagged trajectories, including collisions of distinct sources,
and test (3) and aligned returns with rational arithmetic.

[trace]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/TRACE.md
[first]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/FIRST.md
[budget]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/BUDGET.md
[current]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/CURRENT.md
