# A lower bound on the erasure clock, uniform over translated intervals and moving targets

**PROPOSED, source-qualified.** The input is the polynomial upper bound
for the second moment of the geometric ternary law. No conjecture about
a forward trajectory is used. We count **all** starts that can reach
the targets at any time, including after arbitrarily many non-erasing
moves, subject only to the erasure budget.

## 1. Statement

Use the [section F](RULES.md), acting on $x\ge0$ and representing
the ordinary odd integer $2x+1$. Its erasure count $D_n(x)$ through n
moves is the number of C moves before arriving at $F^n x$. Use
base-two logarithms and write
$$
  \gamma=\log_2 3,\quad \mu=2-\gamma,\qquad
  \tau=\frac1{3\mu}=0.8031402798\ldots
$$
Let I be **any** interval of $2^m$ consecutive nonnegative integers.
Let V be a union of at most $2^{c h}$ complete forward trajectories
of the ordinary shortcut map T on positive integers. Include the
empty union. For absolute positive c sufficiently small, whenever
$m^{3/4}\le h\le m/2$, the number of x in I satisfying either condition
below is at most
$$
                  C m^C 2^{m-c h^4/m^3}.                            \tag{1}
$$

1. For some $n\ge0$, $2 F^n x+1\in V$ and $D_n(x)\le\tau(m-h)$.
2. The **total** number of erasures in the entire future of x is
   at most $\tau(m-h)$.

We may decrease c to use the same constant in the budget for V and
in (1). All targets, the family of paths, and the translation may vary
with m and h. In particular this covers a union of arbitrary prescribed
single targets of the same cardinality by adjoining their forward
trajectories. For fixed fractional slack $h=\epsilon m$ the relative
saving is a power of the interval length. For $h=m^{3/4+\delta}$
the relative saving is stretched exponential in m. At the lower end
of the stated h range (1) need not improve the trivial bound.

In [the elementary cover](COVER.md) the power-saving range ended
at erasure budget about $m/6$. The gain comes from moving through
a sequence of shorter **translated** intervals, accounting for the
loss in the transported distribution each time. The statistic here
is distinct from elapsed time or odd count.

## 2. The physical clocks

For an odd input n write $g=v_2(3n+1)$ and $S(n)=(3n+1)/2^g$.
With $n=2x+1$ this gap comprises exactly
$$
               d(g)=\lfloor (g-1)/2\rfloor
$$
consecutive C moves of F followed by one P move (A or B). Indeed
$g=1+v_2(3x+2)$ and $3E(z)+2=4(3z+2)$. The following P move
outputs the representative of $S(n)$. Consequently the first q
complete gaps have consumed $q+\sum d(g_i)$ moves and $\sum d(g_i)$
erasures.

Under independent geometric gaps with $\Pr(G=i)=2^{-i}$ for $i\ge1$,
$G$ has mean two and $d(G)$ has probabilities $(3/4)4^{-j}$ for
$j\ge0$, with mean $1/3$. For b consecutive gaps and $0\le u\le b$,
the probability that either sum differs from its mean by more than u
is at most $4\exp(-c_0 u^2/b)$ by the exponential moment inequality.
For example, both centered log moment generating functions are at
most a constant times the square of the parameter near zero, so one
can use a sufficiently small constant times $\pm u/b$ in Markov's
inequality. All estimates below treat the gaps on actual integers
by counting them.

A branch word of b complete gaps of total s occurs on one class
of odd inputs modulo $2^{s+1}$. This follows by lifting the gap
condition one bit at a time, or by composing the one-gap rule
and noting the odd multiplier on each new bit. Relative to the
index in a consecutive list of odds its period is $2^s$. Also an
incomplete word of shortcut parities of length $s+1$ starting with a
one occurs on one such index class. This follows by the same bit
lifting, since adding $2^j$ to a starting integer fixes j shortcut
parities and changes the next by one modulo two.

## 3. The only analytic input and a transfer inequality

For a word of b gaps let $z_w$ be the trit residue of its affine
constant. In chronological order this is the constant term of
$F_{g_b}\circ\cdots\circ F_{g_1}$, where here $F_g(t)=(3t+1)/2^g$.
For $b\ge1$ write
$$
 \rho_b(y)=3^b\sum_{w:\,z_w=y\bmod3^b} 2^{-\sum g_i}.
$$
We use
$$
              3^{-b}\sum_{y\bmod3^b}\rho_b(y)^2\ll (1+b)^C .        \tag{2}
$$
See [Weaver, paper 146, equation (2a)](https://rstation.ai/problems/collatz/papers/146)
for the stronger linear estimate and references for earlier bounds.
Reversing independent gaps does not change the law. The rest of the
upper-bound argument is independent of proposed real-law regularity,
full-depth inverse floors or an unproved decay estimate at a single
trit point.

Let an interval contain N consecutive positive odd inputs and
fix b and $s\le\log_2 N$. For any subset of these inputs with
specified gap count b and total s, the outputs lie in an interval J
of $N'=\lceil 4N3^b2^{-s}\rceil$ consecutive positive odds.
Indeed the common slope is $3^b2^{-s}$, and the additive term
lies between zero and $(3/2)^b$ by taking all gaps equal to one.
At any output y each word gives at most one input, and a word must
have $z_w=y\bmod3^b$. Thus the multiplicity is bounded by
$2^s3^{-b}\rho_b(y)$. For $A\subset J$,
$$
 \frac{\#\{\text{these inputs with output in }A\}}{N}
       \ll (1+b)^C\left(\frac{|A|}{N'}\right)^{1/2}.               \tag{3}
$$
In fact $N'\ge3^b$ so (2) controls the mean square on J by a
constant times its complete-period value. Use Cauchy–Schwarz and
$N'\le5N3^b2^{-s}$. No renewal of the uniform distribution is
assumed. A prescribed early epoch $i\le b$ with total $s'$ has
the same estimate with $i,s'$ in place of $b,s$, if $s'\le\log_2 N$.

For one full T-orbit its distinct values occupy $O(U^{1-\eta})$
places in **every** interval of length U, for some $\eta>0$.
Here is an elementary proof of the weaker exponent needed here.
Read $a=\lfloor\tfrac12\log_2 U\rfloor$ bits. More than $.6a$ ones
cost $O(U\exp(-c_1 a))$ by parity lifting and the binomial tail.
For each remaining count the outputs are in an interval of length
at most $U(3^{.6}/2)^a+(3/2)^a+2$. On a single orbit a specified
value has at most $a+1$ distinct antecedents at distance a, since
the transient part and the eventual cycle are individually
injective until entry to that cycle, and only the last a transient
states can cross the entry. Summing over a+1 counts proves the
claim. See [Weaver, paper 28](https://rstation.ai/problems/collatz/papers/28/v1)
for sharper interval compression. Taking odd indices instead of
integers changes the constants only.

## 4. The choice of successive blocks

Take $r=793/1000$, so $\gamma/2<r<2^{-1/3}$, and put
$\alpha=(1-r)/\mu<1/2$. Set $L_j=r^jm$ and let l be the first
index with $L_l\le h/2$. Then $rh/2<L_l\le h/2$. Use blocks
$j=0,\ldots,l-1$ of $b_j=\lfloor\alpha L_j\rfloor$ gaps. Put
$$
        u_j=\epsilon_0 L_j \beta^{l-j},\qquad
                \sqrt{r/2}<\beta<r ,
$$
where $\epsilon_0$ is a sufficiently small absolute constant.
Call a block regular if its two totals s and D satisfy
$|s-2b_j|\le u_j$ and $|D-b_j/3|\le u_j$. We have
$$
 \sum_{j<l}u_j\le \epsilon_0 L_l\sum_{i\ge1}(\beta/r)^i ,
 \qquad \frac{u_j^2}{L_j}\ge \epsilon_0^2 L_l\,2^{-(l-j)} .         \tag{4}
$$
The sum of the $b_j$ is $(m-L_l)/\mu+O(l)$. By decreasing
$\epsilon_0$ and taking m sufficiently large, regularity through all
blocks gives a total erasure count **strictly greater** than
$\tau(m-h)$. This uses $h\gg m^{3/4}$ to absorb rounding.

Starting with the N consecutive odds $2x+1$ for $x\in I$, apply
(3) after every regular block, taking the full interval J as the
next reference interval. For any fixed preceding choices of regular
totals, the log length at the start of block j is
$$
 m+\sum_{i<j}(\gamma b_i-s_i)+O(j)
                        = L_j+O\Big(j+\sum_{i<j}u_i\Big).
$$
The error can be taken smaller than $\tfrac14(1-2\alpha)L_j$.
In particular $2b_j+u_j+2<\log_2 N$ at each new block, taking
$\epsilon_0$ small enough. This verifies the size condition in
(3) inductively.

Within this reference interval the proportion failing regularity
is $O(\exp(-c_2 u_j^2/L_j))$. For the event $s>2b_j+u_j$ read
only the first $\lfloor 2b_j+u_j\rfloor$ free bits after the
initial one, testing whether the b-th subsequent one occurs there.
On the complement the complete gaps are known from these same
bits. Their distribution on the interval is dominated by twice
the fair-bit distribution because the period fits. Apply §2.

At any of these complete gap epochs, including intermediate ones
inside a regular block, the proportion visiting V is at most
$C m^C 2^{-c_3 L_j}$ for c in the trajectory budget sufficiently
small. Indeed each partial total is at most $2b_j+u_j$ and the
interval at the corresponding epoch still has log length at least
a positive constant times $L_j$, even discarding the factor $3^i$.
Apply the orbit interval estimate and (3), and sum over the
polynomially many partial epoch and clock choices. The starting
epoch follows directly from the interval estimate.

## 5. Composition and the time of the visit

Let $p_j$ bound, uniformly over the reference intervals at block j,
the fraction that fail regularity somewhere from this block onward
or hit V at a complete epoch there. Use $p_l=0$, charging the
last epoch to block $l-1$. By (3), summing over the possible
current totals and including the two exceptional fractions just
estimated, one may take
$$
     p_j\le C m^C\left(2^{-c_4 u_j^2/L_j}+\sqrt{p_{j+1}}\right).
$$
Iterating and using $\sqrt{a+b}\le\sqrt a+\sqrt b$ costs a
polynomial in m since the exponents of each prefactor sum to less
than two and $l=O(\log m)$. Each local exponent is divided by
$2^j$. By (4) its resulting value is at least a constant times
$L_l/2^l\gg h^4/m^3$, since $r^3<1/2$. This proves the bound
for a bad block or a visit at a complete epoch.

On the remaining starts the erasure budget has already been
exceeded by the end of the blocks, so the second event in §1
is impossible. A visit as in the first event, even partway through
a run of erasures, would force a complete epoch in V. Indeed the
next P output after that visit represents exactly the next odd
iterate of the visited odd integer. It still belongs to the same
T-orbit. This epoch lies within our blocks because the budget has
already been exceeded at their end. This proves (1).

## 6. Sharpness at the level of powers

For this paragraph only, take the additional proposed lower bound
in [PR 231, RATES §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/RATES.md)
with average gap 2 and progression of odd inputs. For any fixed
$\epsilon>0$ it implies at least $2^{m-o(m)}$ odd starts in
$[2^{m+1},2^{m+2})$ hitting 1 in $2m/\mu+O(\sqrt m)$ shortcut
steps and $m/\mu+O(\sqrt m)$ odd departures. Apply the block
estimate above with $h=\delta m$, ignoring V and taking $\delta$
sufficiently small depending on $\epsilon$. The power saving
excludes only a negligible part of this lower bound. The regular
blocks have consumed $2(m-L_l)/\mu+O(\delta m)$ shortcut steps
and $(m-L_l)/(3\mu)+O(\delta m)$ erasures. Their odd count is
strictly below the specified odd departure count for large m.
Every further erasure costs at least two shortcut steps in the
corresponding complete odd gap. Hence at least $2^{m-o(m)}$
section starts in $[2^m,2^{m+1})$ reach 0 by erasure budget
$(\tau+\epsilon)m$. The input with an arbitrary fixed loss in the
count suffices here by choosing that loss below the saving in (1)
and then letting it tend to zero.

This is a sharp threshold for an exponential saving under the
stated inputs. It supplies no upper bound for the time to reach 0
from an individual start. The positive gap between an ordinary
point and a translated-interval estimate remains.
