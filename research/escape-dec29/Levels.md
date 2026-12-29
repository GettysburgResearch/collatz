# Positive entropy after rounding heights in factors of four

**Explore · PROPOSED, source-qualified.** This is a restriction
on every fixed-width cycle family and even on families of
subpower width. The word count uses the classical finite-place
Subspace Theorem via [Cubes](Cubes.md) on the raw odd clock of
[Runs §1](Runs.md) and a small [finite check](check_levels.py).
The cycle consequence uses the additional external input of
Cubes §5.

Use ordinary positive odd states $2^{g_i}x_{i+1}=3x_i+1$.
Fix any real $R>0$. Record only the changes in a coarse height:
$$
        c_i=\lfloor\log_4(x_i/R)\rfloor,\qquad D_i=c_{i+1}-c_i .
$$
Other logs in this note have base two, and $\gamma=\log 3$.

**Word bound.** There is a fixed integer $L>0$ with the following
property. Put $N=\lceil\log_3 M\rceil$ and $H=LN$. For any
prescribed length-$H$ word of $D_i$, as $M\to\infty$, at most
$M^{.416}$ odd starts realize it with
$$
                     M\le x_i\le M^{1+o(1)}\qquad(0\le i\le H).
$$
This means the assertion holds eventually for every sequence
of upper bounds with the stated exponent. Both the word and
$R$ can vary with $M$. We do not require the starts to be on
one trajectory or their images to stay distinct.

**Entropy consequence.** Consider primitive cycles with odd
periods $k\to\infty$, minima $M$ and maxima $M^{1+o(1)}$.
Take a uniform cyclic phase and read the stationary process
of increments $D_i$, allowing **a different choice of $R$ on
each cycle**. Every subsequential limiting process has entropy
rate at least
$$
                          \frac{.084\,\gamma}{L}>0 .               \tag{1}
$$
No upper bound for a fixed height ratio enters the constant.
The result still allows positive-entropy limits and does
not address cycles with polynomially diverging ratios.

## 1. A binary uncertainty at each date

Since multiplying $R$ by a power of four preserves the
record, take $1\le R<4$. Write
$$
      \log(x_i/R)=h_i+\theta_i,\qquad h_i=2c_i+u_i,
                 \quad u_i\in\{0,1\},\quad 0\le\theta_i<1.
$$
Set $\epsilon_i=\log(1+1/(3x_i))$,
$a_i=\lfloor\theta_i+\gamma+\epsilon_i\rfloor$.
Then
$$
     \theta_{i+1}=\theta_i+\gamma+\epsilon_i-a_i,\qquad
     g_i=a_i-2D_i+u_i-u_{i+1}.                                    \tag{2}
$$
All $a_i$ are 1 or 2 for large $M$. The dates $a_i=1$ are
nonconsecutive since $\gamma-1>2-\gamma$. Their number among
the $H$ departures is $(2-\gamma)H+O(1)$ by telescoping.

Fix the record. By keeping a largest class we may now
also fix $c_0$, all $a_i$ and the bits $u_i$ at all block
boundaries defined below, with loss factor $2^{o(N)}$.
Indeed the initial level costs $O(\log N)$ bits. As in
Cubes §4, fixing $\theta_0$ to an interval of length $1/N$
determines all but $o(N)$ exponents by the reference rotation
and uniform discrepancy for an irrational rotation.
Boundaries will be $o(N)$ in number.

To apply the raw arithmetic count of Runs §1, write
$G_{s:t}=\sum_{s\le j<t}g_j$, $A_{s:t}=\sum_{s\le j<t}a_j$.
Uniformly on all intervals we have
$|G_{s:t}-\gamma(t-s)|\le E_N=o(N)$ by telescoping logs.
Use blocks of length $\lceil\sqrt{N(E_N+\log N)}\rceil$
and a possible shorter last block. The exponent totals
$G_{s:t}=A_{s:t}+h_s-h_t$ on each block $[s,t)$ are common.
As in Runs §1 we can keep one representative per terminal
state, losing a further factor $2^{o(N)}$. The terminal
offset is at most $3^H2^{o(N)}$ by the discrepancy bound,
and the starting diameter is at most $3^N2^{o(N)}$.
Thus the same proof of the arithmetic count applies,
provided we bound the cube costs of each block's offsets.

## 2. Counting from the last date in base three

Let $Q$ exceed all possible $h_i$ in the class by at least
one. The exact raw offset in a block $[s,t)$ is
$$
     \sum_{j=s}^{t-1} 3^{t-1-j}2^{G_{s:j}}
       = 2^{h_s-Q}
         \sum_{j=s}^{t-1}3^{t-1-j} 2^{A_{s:j}}2^{Q-h_j}.           \tag{3}
$$
Drop the common scalar $2^{h_s-Q}$ in counting integer cubes.
Multiplying all vertex values by a fixed nonzero scalar
preserves and reflects every additive relation. At each date
the two choices $u_j=0,1$ give digits differing by a unit
modulo three, including the multiplier $2^{A_{s:j}}$.

Use individual dates or disjoint adjacent pairs within blocks.
Read (3) **from the last date to the first**. For each group
the terms from earlier dates vanish modulo the appropriate
power of three after the already fixed contributions have
been subtracted and the common power of three divided out.
Thus each cube count is bounded by the product of the
corresponding counts for individual groups modulo three
or nine, by the proof of Cubes (9) with primes interchanged.
This uses the same translated cube inequality. The possible
group lists below are injective modulo the stated power.

* An individual date has at most two values modulo three.
* At a date with $a_i=1$ and $D_i=0$, (2) requires
  $u_{i+1}\le u_i$. A pair at this date has at most the
  patterns $00,10,11$. After a translation its values
  modulo nine lie in $\{0,3v,3v+w\}$ with both $v,w$
  units. The six nonzero ordered differences are distinct.
* A rise $D_i>0$ requires $D_i=1$, $a_i=2$ and
  $(u_i,u_{i+1})=(1,0)$. Such a pair is fixed.

For the full sets of sizes $m=2,3$ every nonzero difference
has at most one representation. Thus their cube counts are
$C_j=m+jm(m-1)$ for $j\ge1$ by the subset recursion in
Cubes §1. Use $P_5$ of that note, with coefficients
$(341,85,42,20,8,16)/1024$ on the logs of the size and
$C_2,\ldots,C_6$. Call the costs for the two sets $p,q$
respectively. Put $b=2p-q$. The bounds
$$
        b>0,\qquad 2p\ge3b,\qquad
              (p-(2-\gamma)b)/\gamma<.415                        \tag{4}
$$
are checked by [check_levels.py](check_levels.py) using
integer powers.

## 3. Paying for the missing pairs

Let $U$ be the number of rises among the $H$ departures.
There are at most $U+o(N)$ strictly negative changes
because the total change is $o(N)$ over the allowed range.
All rise pairs are disjoint, by their forced bits. Keep
those inside single blocks, losing $o(N)$ of them.
Start also with the $(2-\gamma)H+O(1)$ nonconsecutive
dates with $a_i=1$. Discard the dates of negative changes,
those straddling block boundaries and those whose pairs
would touch a rise pair. At most $2U$ dates are discarded
for this last reason. There remain at least
$$
                       (2-\gamma)H-3U-o(N)
$$
disjoint pairs of the second kind in §2.

Relative to the cost $pH$ for single dates the saving is
therefore at least
$$
        2pU+b((2-\gamma)H-3U)-o(N)\ge b(2-\gamma)H-o(N).
$$
Each block's log count and all its costs are bounded by
a constant times its length. Apply Cubes (5) on block
boundaries as detailed in Runs §1. For each tolerance
$\eta>0$ and all sufficiently large fixed $L$, the log
count of starts divided by $\log M$ is at most
$$
                 \frac{p-b(2-\gamma)}{\gamma}+\eta+o(1).
$$
Taking $\eta$ small proves the word bound by (4).
All bounds used in selecting the class are uniform in
the record and the choice of $R$.

## 4. Passing to a limiting process

For the cycles of the entropy claim, $M\to\infty$ and
$k\ge M^{1/2-o(1)}$ by Cubes §5. Write $\mathcal H_t$ for
the entropy in bits of a length-$t$ word at the uniform
cyclic phase. The largest atom at $t=H$ has probability
at most $M^{.416}/k$ by the word bound, so
$$
           \mathcal H_H\ge (.084-o(1))\log M.
$$
Stationarity gives $\mathcal H_H\le\lceil H/t\rceil\mathcal H_t$.
Hence $\liminf \mathcal H_t/t\ge .084\gamma/L$ for every fixed $t$.

The countable alphabet causes no loss in passing to limits.
Indeed $D_i\le1$ and $\mathbb E D_i=0$, so
$\mathbb E|D_i|\le2$ on all cycles. This gives tightness for
each coordinate and hence for the processes, by choosing
summable tail bounds over the countable coordinates.
For completeness the entropy contribution of $|D_i|>T$
tends uniformly to zero. If its probability is $z$, use
the reference distribution proportional to $(1+|n|)^{-2}$
on the integers and nonnegativity of relative entropy on
the conditional tail law. The contribution is bounded by
$$
        -z\log z+O(z)
           +2\mathbb E[1_{\{|D_i|>T\}}\log(1+|D_i|)] ,
$$
which tends uniformly to zero by the first moment bound.
The bound persists on any limit by truncation. For a fixed
length-$t$ word the entropy loss on collapsing all tails
to one symbol per coordinate is at most $t$ times this
single-coordinate bound, by the chain rule. Finite alphabet
entropy is continuous. Thus each fixed-length entropy
passes to the limit. Taking the infimum of the limiting
entropy per step over $t$ gives (1).

The entropy **rate** in (1) concerns subsequential laws.
Each individual finite periodic measure has zero entropy rate.
