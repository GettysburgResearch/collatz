# A sharp count for keeping the odd frequency above a line

**Explore · PROPOSED, source-qualified.** A unit below means a positive integer prime to three, of either parity. Consider ordinary positive
integers and the shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod 2$.
Write $Q_r(x)$ for the odd count before time r. We impose just
$$
              Q_r(x)\ge\theta r\qquad(1\le r\le n).              \tag{1}
$$
There is no upper restriction. The count has a change of regime
when the expected contraction under bias $\theta$ exhausts the
length of the starting interval. There is a matching lower bound
at every translation through this transition, and for visits to
any fixed unit, including 1. The infinite version gives a
dichotomy for **each** hypothetical counterexample component.

This uses the strict inverse results of [Pressure][p] and
[Two Entropies][e], and for the translated lower bound the
central input to [Calendar](Calendar.md) and [Transfer][tr].
All are used with their stated dependencies. Compare
[Tubes][tu] for a *prescribed* profile with diverging sublinear
tolerance on both sides. Here a macroscopic upward deviation
is initially allowed, and the lower construction has to respect
the exact lower barrier even at its first few steps.

## 1. The counts

Use base-two logs, binary entropy h, and
$$
 \gamma=\log 3,\quad
  1/2<\theta<.50616,\qquad
  c_p=1-\gamma p,\quad I_p=1-h(p),\quad
  \sigma=\frac{h(\theta)-\gamma\theta}{c_\theta}
         =1-\frac{I_\theta}{c_\theta} .
$$
Let A count starts in any interval of $2^m$ consecutive positive
integers satisfying (1). We may **optionally** stop testing a
start at its first visit to one designated positive integer y,
including time zero. For $n\ge0$ put $u=\min(n,m/c_\theta)$.
Then, as $m\to\infty$,

* Uniformly in the translation, n and y, with or without the option,
  $$
                       \log(1+A)\le m-I_\theta u+o(m).           \tag{2}
  $$
* For $n\le m/c_\theta$ there is equality up to $o(m)$ in every
  interval, even without the option. At **all finite n** the maximum
  over translations attains the bound without the option.
* The number of $x\le X$ visiting a **fixed** positive $y$ prime
  to three, with (1) through that visit, is
  $X^{\sigma+o(1)}$. In particular the lower bound for late horizons
  with the option holds already on the interval starting at 1,
  for each such y.

* For $n=\infty$ without the option, either no start qualifies or
  the count up to X is $X^{\sigma+o(1)}$. The former is equivalent
  to Collatz. In the latter case **each** component missing 1
  already contributes $X^{\sigma+o(1)}$. This includes escapes
  of arbitrarily slow growth and cycles of any period.

When $u\gg m$, near attainment forces the parities on the first
$\lfloor u\rfloor$ steps to look Bernoulli of bias $\theta$ on
every macroscopic subinterval, in the sense of fixed word
frequencies. The exceptional count has a fixed exponential saving
in m for each fixed tolerance and word. We make no such assertion
after that date.

## 2. Pay for the initial record and the remaining interval separately

Write $\beta=.54$, $b=\log(\theta/(1-\theta))>0$.
We have
$$
         h(\beta)<\sigma,\qquad c_\theta I_\beta>I_\theta,        \tag{3}
$$
equivalent inequalities. Indeed $I_\beta>.0045$,
$c_\theta>.197$ and $I_\theta<.00012$ by direct substitution
and monotonicity.

Test through $v=\lfloor u\rfloor$, or to the optional y if met
earlier. Split this tested part at the **first maximum** of
$\beta r-Q_r$ (including zero). Write r for the cut,
$j=Q_r$, $s$ for the remaining tested length, $z=T^r x$,
$R=r-\gamma j$ and $e=j-\theta r$. Fix $r,j,s$ at polynomial
cost in m. We have
$$
    e\ge0,\quad c_\beta r\le R=c_\theta r-\gamma e\le m.
$$
For fixed z, [Pressure (1)][p] with [Two Entropies (1)][e]
at bias $\theta$ gives at most
$$
             2^{R-I_\theta r-b e+o(m)}                          \tag{4}
$$
starts through the strict prefix. This is exactly the tangent
there after substituting $j=\theta r+e$. Bounded r causes no
problem. If $r=0$ the prefix is empty.

All possible z lie in one interval of length $O(2^{m-R})$
independent of the translation. Indeed $z=2^{-R}x+B$.
The additive term B is one third the sum, over odd steps,
of the multipliers of the suffixes beginning there. Each
nonempty suffix of the prefix has odd fraction below $\beta$,
so $0\le B\le\frac13\sum_{i\ge1}2^{-c_\beta i}$. The remaining
s bits from z have **every** prefix of odd fraction at least
$\beta$. Thus with $l=m-R$ the number of possible z is at most
$$
             O(2^{l-I_\beta\min(l,s)}).                         \tag{5}
$$
Use the first $\lfloor\min(l,s)\rfloor$ bits. Each word fixes
one residue modulo the corresponding power of two. This follows
by lifting a parity history one bit at a time, since adding $2^k$
preserves k bits and changes the state then by an odd integer.
The binomial upper bound and complete periods with at most two
incomplete ends give (5).

When $r+s=v$, $l\ge c_\theta s$, so (4) and (5) give log count
at most
$$
        m-I_\theta v-b e-(c_\theta I_\beta-I_\theta)s+o(m).
                                                                  \tag{6}
$$
When the test stopped earlier at y we **always** have at most
$O(2^{h(\beta)l})$ choices for z. For $s\ge l$ use (5).
For $s<l$ count backwards from y using at most $2^{h(\beta)s}$
words, each giving at most one z. Since
$R-I_\theta r\le\sigma R$, the resulting log count is at most
$$
        \sigma m-(\sigma-h(\beta))l-b e+o(m).                    \tag{7}
$$
Now $\sigma m\le m-I_\theta v$. This proves (2) and also the
upper bound for arrivals at any date by taking $n\ge m/c_\theta$.
All constants in the exponential savings may depend on $\theta$.

For the frequency assertion, if a family of exceptions incurred
no exponential loss, take a subsequence at the upper rate and
one of the polynomially many cuts. By (6) or (7) we must have
$r=v+o(m)$ and $e=o(m)$ (in (7), $l=o(m)$ forces
$r=m/c_\theta+o(m)$). Thus $j/r\to\theta$, and the macroscopic
frequency violation survives restriction to the prefix, after
decreasing the fixed tolerance. For nonunits z no positive
grade is possible. On units [Pressure (3)–(4)][p] in the
[extended range][e] give an exponential loss in (4) on just
these starts, a contradiction.

## 3. Entering a unit with an initial reserve

The following device removes a small but important problem.
A long inverse block with nearly constant frequency above
$\theta$ may begin with a zero. Trimming its start to repair
the barrier can move its launch out of a prescribed interval.

Let $N\to\infty$, $a=\lfloor .03N\rfloor$. For **every** positive
unit $w>2$ we can reach w by a path of length $2N+a$ and
grade $N+a$ satisfying (1) throughout and with final excess
above the line at least $.001N$ for large N. Its initial state
has the form
$$
          2^{2N+a}3^{-(N+a)}(w+O(1)).                           \tag{8}
$$
The constants and minimum N are independent of w.

First put $Y=2^{(2-\gamma)N}$. The central row
[Calendar (3)](Calendar.md) at $(2N,N)$ has $\gg Y/\sqrt N$
starts h with $T^{2N}h=w$, $Q_{2N}(h)=N$, lying in
$[Y(w-C),Yw]$ for a fixed C by its strict suffix property.
Use its positive integer part, an interval of length
$\asymp Y$ (enlarge C to at least 1). We will use only the
two clock and endpoint conditions on this interval from now on.

**Exclude deep early dips.** For fixed $\epsilon=.001$, the
proportion on this interval satisfying $Q_{2N}=N$ but
$Q_k<k/2-\epsilon N$ at some $k\le2N$ is $O(2^{-c N})$.
Such k must be at most $2N-2\epsilon N$, to leave enough steps
to recover. Take the first deficiency $k'/2-Q_{k'}\ge\epsilon' N$
with $\epsilon'=(1-\gamma/2)\epsilon/(2\gamma)$.
Through $k'$ all deficits $i-\gamma Q_i$ are below $\log Y$,
since they are at most
$(1-\gamma/2)(2N-2\epsilon N)+\gamma\epsilon' N+O(1)$.
Cut at the first maximum of $\beta i-Q_i$ through $k'$.
Its date r and grade j satisfy
$r/2-j\ge\epsilon'N$, by comparison with $k'$. Hence
$R=r-\gamma j\le\log Y$, and there are $O(Y2^{-R})$ possible
endpoints for this cut by the same geometric bound as before.
For each, (4) in its tangent form at $p=1/2-\delta$ gives log
count at most
$$
 R+r\left(-\tfrac12\log(4p(1-p))\right)
       +(j-r/2)\log((1-p)/p)+o(N)\le R-c N
$$
for a sufficiently small fixed $\delta>0$. The positive cost
is quadratic in $\delta$ and the saving linear. Sum over the
polynomial number of cuts.

**Prescribe the trits.** Require $h\equiv-1\bmod 3^a$.
On this progression the proportion having the two clocks and
endpoint above is still $\gg1/\sqrt N$, while the proportion
of the stated bad paths with $Q_{2N}=N$ is $o(1/\sqrt N)$.
Indeed partition the interval into blocks of $2^{\lfloor .40N\rfloor}$
consecutive integers and an exponentially negligible remainder,
also negligible on this progression. Put $r_0=\lfloor .32N\rfloor$.
On each block [Transfer, specified-residue assertion][tr]
compares the law of $(Q_{r_0},T^{r_0}h)$ to its unconditional
law, with error $O_A(N^{-A})$ for every fixed A.

The margins are strict since $.03/.32<1/\gamma-1/2$ and
$.40-.32>.03\gamma$. This transfers all events from $r_0$
on, including the endpoint and any dip at or after $r_0$.
Before $r_0$ the parity words are exponentially close to uniform
by complete periods on the progression, since $3^a2^{r_0}$
is exponentially smaller than the block length. A binomial tail
and a union bound handle dips there. Full blocks have the same
conditional weights up to exponentially small relative errors.
This proves the two proportions.

Choose one of the resulting h without a dip and prepend a ones.
The integer $2^a(h+1)/3^a-1$ is positive and has exactly the
prescribed initial path to h, by iterating the odd affine rule.
For $0\le k\le2N$ the excess at $a+k$ is at least
$$
      (1-\theta)a-(\theta-1/2)2N-.001N\ge .001N
$$
for large N. Formula (8) follows by substitution, since
$Y(2/3)^a$ tends to infinity.

## 4. Exact barrier at the first bit, with prescribed bulk clocks

Fix $\theta<p<.50616$. Take a large integer t and
$j=\lfloor pt\rfloor$. For a small fixed $\lambda>0$ put
$N=\lfloor\lambda t\rfloor$ and a as in §3. For **every**
positive unit y there are at least
$$
           2^{t(h(p)-\gamma p)+o(t)}
$$
distinct launches reaching y with
$$
  n'=t+2+2N+a,\quad j'=j+N+a,\quad
  R'=n'-\gamma j'=c_p t+O(\lambda t+1).                         \tag{9}
$$
They satisfy (1) exactly through $n'$ and all lie in
$2^{R'}(y+[-C_0,0])$ for an absolute constant $C_0$.

To see this, take the $\beta$-strict inverse paths of length t
and grade j ending at y. By [Pressure (3)–(4)][p] and
[Two Entropies][e] there are at least the stated number, with
odd frequency greater than $\theta$ on every prefix of length
at least $.0001 N$. On shorter prefixes the loss of excess is
at most $.0001N$. Use the two-step insertion from [Calendar
§2](Calendar.md) to make their launches units. This is at most
two-to-one, loses at most two more units of excess on any prefix,
and preserves $\beta$-strictness. Discard launches up to 2,
at most two choices. For each remaining launch w attach the
path (8) in front. Its reserve pays the initial loss. Distinct
w give distinct starts by forward determinism at the common
clock. The geometric bound for the strict part and (8) give
the interval in (9), using the nonnegative affine offset of the
whole path for the upper endpoint. If desired, a sufficiently
large fixed constant can be used independent of $\lambda$ and p.

## 5. Matching lower bounds

For $n\to\infty$, $n\le m/c_\theta$, set $t=n$ and choose
$\lambda$ small enough that $R'\le c_\theta n-c' n$ for
some $c'>0$, possible since $p>\theta$. We may test through
the slightly longer $n'$. In any given interval of length $2^m$
there are $\gg 2^{m-R'}$ positive unit targets y whose entire
interval in (9) lies inside. The corresponding starts are
disjoint by the common time. The resulting log count is at least
$$
             m-I_p n-O(\lambda n)+o(n).
$$
Let $\lambda\downarrow0$ and then $p\downarrow\theta$.
For $n=o(m)$ one can also just take starts with n initial ones.
This gives the asserted uniform lower estimate by subsequences.

For later horizons use $t=\lfloor m/c_\theta\rfloor$ with the
same choice of parameters. To reach any fixed unit y, all
launches lie below $2^m$ eventually, even if y is on a cycle.
To maximize on some translation for any finite n, take instead
$y=3\cdot 2^n-1$, which is a unit with at least n initial ones.
The interval in (9) fits in $2^m$ consecutive positive integers.
The continuation from y preserves (1) as long as needed.
In both cases the lower exponent in m tends to $\sigma$ as
$p\downarrow\theta$. For general X enclose it between consecutive
powers of two.

Finally, a path entering the trivial cycle cannot satisfy (1)
forever, since its limiting odd fraction is $1/2$. On any
path missing 1 all states exceed 2. Thus
$$
      1\le T^t x\le 2^{-t}(10/3)^{Q_t}x .
$$
Consequently $Q_t-\theta t\to+\infty$ because
$1/\log_2(10/3)>.50616$. Start after at least one odd step,
so the current state is a unit. Take the state y at a global
minimum of the subsequent excess, measuring excess from that
new start. Then y too is a unit and satisfies (1) forever.
Every preceding construction ending there continues to satisfy
(1) forever. This proves the dichotomy component by component.

## 6. What would still be needed

The exponent in (2) cannot be lowered using just the tested
prefix, an arbitrary single terminal, or any fixed finite horizon
uniformly over translations. A strict loss of exponent on the
**infinite** set, even just on $[1,X]$ along some unbounded
sequence X, would settle Collatz under the stated inputs. The
proof has no such loss. In particular every fixed successful
unit also gives this exponent through an arrival. There is no
claim that the future of a supplied terminal is random.

## 7. A finite deadline tests a stronger assertion

Let $\tau(x)$ be the first time at 1, possibly infinite. For
any fixed $a\ge1$, write $F(m)=\max_{1\le x\le2^m}\tau(x)$.
Use $n_m=\lceil C m^a\rceil$ with **any one** $C>0$ for
$a>1$, or any one $C>1/c_\theta$ for $a=1$. Let $B_m$ count
the starts on $[1,2^m]$ satisfying (1) through $n_m$ with no
early stopping option. Then
$$
 \boxed{\quad
    \limsup_m m^{-1}\log(1+B_m)<\sigma
       \quad\Longleftrightarrow\quad F(m)=O(m^a).
 \quad}                                                         \tag{10}
$$
This compares with [Survival §1][s] for unconstrained late
stopping. A launch still passing (1) can already have visited
1 because of excess accumulated earlier.

If the bound on F holds but the strict loss fails, take a
sequence of sets at rate $\sigma$ and apply the cuts proving
(6) at $v=\lfloor m/c_\theta\rfloor$. A populated cut at that
rate must have $r=v+o(m)$ and $e=o(m)$. At that cut
$R=m+o(m)$, so the state z has $\log z=o(m)$ by the geometric
intercept bound. It reaches 1 in $o(m^a)$ further steps,
uniformly on the cut. These steps can add only $o(m^a)$ to
the excess. On the trivial cycle the excess then decreases
by $(\theta-1/2)$ per step up to bounded error. There are still
$\gg m^a$ steps to test, a contradiction.

If the bound fails, we can take initial sizes $x\le2^l$ and
integer times $L$ with $L/l^a\to\infty$ such that no 1 has
been reached through L. Take an initial segment of length
$O(l+1)$ through the first odd step, obtaining a unit $x'$
with $\log x'\le l+1$. On the remaining segment take the first
minimum of $Q_i-\theta i$ measured from $x'$. Its date is
$O(l+1)$ since $Q_i\le\theta i$ there and
$1\le T^i x'\le x'(10/3)^{Q_i}2^{-i}$. In this last inequality
the bound on the odd factors holds before reaching 1,
including a possible even state 2. The unit y there has
$\log y=O(l+1)$ and satisfies (1) for at least $L-O(l+1)$
steps. Choose integer m with $l+1=o(m)$ and $m^a=o(L)$.
The construction in §5 for a fixed target remains inside
$[1,2^m]$ for these y, since $\log y=o(m)$ and the upper
endpoint has a fixed linear margin before sending
$p\downarrow\theta$. The resulting paths pass through $n_m$
and achieve upper limiting exponent $\sigma$. This proves
(10), including the case of a single infinite orbit missing 1.

[check_prefix.py](check_prefix.py) checks the finite decomposition
and constructions. It does not verify the asymptotic inputs.

[p]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
[e]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/TWO_ENTROPIES.md
[tr]: https://github.com/GettysburgResearch/collatz/blob/f94c1402008428d00488bb3698729d273d240476/research/pursuit-20261211/symbolic/Symbolic63Transfer.md
[tu]: https://github.com/GettysburgResearch/collatz/blob/3f46216d914266b4ea37282242cc176d98d982b0/research/delayed-parity-20261212/tensor/TUBES.md
[s]: https://github.com/GettysburgResearch/collatz/blob/ed0b59b6e2f51681c75e3dd32c651645c82fc0b9/research/closure-20261214/coordinator/SURVIVAL.md
