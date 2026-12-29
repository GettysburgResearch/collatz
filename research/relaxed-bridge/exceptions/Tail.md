# A shrinking uneditable interval on the actual tape

**Explore · PROPOSED.** We use the fixed-ratio limits of
[Choices](Choices.md), [Count](Count.md), [Rate](Rate.md), plus
[Window](Window.md) and [Persistence](Persistence.md).
Here the uneditable interval is allowed to shrink with the input
size. The result is about labels after a specified number of fresh
digits. It does **not** give a uniform rate for eventual visits.

## 1. Result

Take $n$ fair bits and allow one violation through division $h\le n$.
Include the base. Let $J_{n,h}$ be the number of distinct labels
at division $n$ minus one. A label includes both grade and state.
Suppose $h/n\to1$ and put
$$
             L=\log\frac{n}{n-h+1},\qquad c_*=\frac{3\sqrt3}{2\pi}.
$$
For the function $\psi$ of Rate (2), as $n\to\infty$,
$$
 \boxed{\displaystyle
      J_{n,h}/L\longrightarrow c_*\ \text{in }L^1,\qquad
     -\frac1L\log\mathbb E e^{-sJ_{n,h}}\longrightarrow\psi(s)
                           \quad(0\le s<\infty).}                  \tag{1}
$$
In particular this holds when $h=n$. By [Half](Half.md),
$\mathbb E 2^{-J_{n,h}}=\exp(-L/2+o(L))$. If independent fair
colors were assigned to the distinct labels, this would be the
probability all available choices have the same color. A Collatz
visit label is not assigned this way on a full tape.

For every fixed $\epsilon>0$ the probability of a lower deviation
$J_{n,h}<(c_*-\epsilon)L$ decays exponentially in $L$. Also
$$
               \Pr(J_{n,h}=0)\le\exp(-3L/2+o(L)).                 \tag{2}
$$
See [Collapse](Collapse.md) for the reverse exponent under the
additional assumption $n-h\to\infty$. It would be false without
a qualification: an edit in the final division gives a deterministic
grade gap of two when $h=n$.

## 2. Finite block convention

As in Rate §2, a local block count on $(a,b;c)$ uses the nonbase
labels from births at integer dates $a+1,\ldots,b$, observed at
$c$. Equal labels with the base are discarded. It has the law
of $J_{c-a,b-a}$. Disjoint digit intervals give independent block
data, including the grades relative to the entering base. In
fact all the data used here are functions of the base's fair
parity letters in the corresponding intervals. At a common
grade equality and ordering of labels depend on the known
relative integer offsets.

Use $\mathcal J_u=N(1-e^{-u})-1$ for the limiting count at fixed
logarithmic length $u$. If $(b-a)/(c-a)$ tends to any fixed
$\beta\in(0,1)$ with $c-a\to\infty$, the local block count tends
in law and mean to $\mathcal J_{-\log(1-\beta)}$. This follows
from Choices (1), also with date rounding: squeeze the window
between two fixed fractions on the same tape. The count is
monotone in the window length, and its limiting mean is continuous
by Count (1), so the two limiting distributions approach one
another in total variation as the fractions coalesce.

For a fixed large $m$ place boundaries at logarithmic times $i m$
using ordinary dates
$$
        R_i=n e^{-im},\qquad t_i=\lfloor n-R_i\rfloor .
$$
More generally logarithmic time $u$ means date
$\lfloor n-ne^{-u}\rfloor$. Stop the decomposition near remaining
length $R_*=\max(n-h+1,n_0)$ for a sufficiently large constant
$n_0$ chosen **after** $m$ and other fixed tolerances. Write
$L_*=\log(n/R_*)=L+O_{n_0}(1)$. For upper counts use
$\lceil L_*/m\rceil$ blocks and for lower counts
$\lfloor L_*/m\rfloor$. All blocks used in either construction
have entering remaining length at least $n_0$. In the upper case
they cover the desired birth dates apart from at most $n_0+2$
dates at the end. In the lower case all births lie in the allowed
window. At fixed $m$ all required fixed-ratio limit estimates for
one block can therefore be used uniformly at specified tolerances
by increasing $n_0$. No convergence rate is required.

For example, observing each upper block at $t_{i+2}$ gives
a limiting block count of law $\mathcal J_{m+\log(1+e^{-m})}$.
Its mean is $c_*m+O(1)$ by Rate (5). Sum the expectations, allowing
a further unit of error per block and the omitted final dates.
Ordinary continuation only decreases counts. First let $n$ grow
and then $m$ grow to obtain
$$
                  \limsup\mathbb E J_{n,h}/L\le c_* .             \tag{3}
$$

## 3. A covering estimate for the transform

Fix $s>0$ and write $f_s(u)=-\log\mathbb E e^{-s\mathcal J_u}$.
Use the covering of Rate §6, that is, replace block length $m$
by $m+1$ with $m>1$ large. There are $k=\lceil L_* /(m+1)\rceil$
blocks. In each block let $X_i$ count the births through the
first $m$ log units observed at the block end. Let $Y_i$ count
births in the last log unit observed one more log unit later.
As always these count distinct nonbase labels. The $X_i$ use
disjoint blocks and their limiting single-block law is
$\mathcal J_{m'}$ with
$$
                  m'=m+\log(1-e^{-m-1})-\log(1-e^{-1}).
$$
Each $Y_i$ has limiting law $\mathcal J_{\log(1+e)}$. We cannot
simply assume convergence of all exponential moments of actual
block counts. Instead change the law by the density
$$
            \prod_{i<k} e^{-sX_i}/\mathbb E e^{-sX_i}.
$$
The factors act on independent consecutive blocks of base parity
letters, so under this new law those blocks are still independent,
and letters outside them are unaffected. Take $n_0$ large enough
that $\mathbb E e^{-sX_i}\ge\tfrac12 e^{-f_s(m')}\ge e^{-C_s m}$
by (5) of Rate and Jensen.

Fix $\eta>0$. Each bad event $Y_i>\eta m$ is measurable on two
consecutive blocks at most, using an independent extra interval
for the final case. Under the original law its probability is
at most $e^{-(2C_s+1)m}$ for sufficiently large $m$ followed by
sufficiently large $n_0$. This uses only the **limiting** finite
exponential moments at any parameter in Rate (5), then convergence
of the probability at this fixed cutoff. Under the new law
the probability is thus at most $1/8$. Moreover the bad event
is independent of the whole collection of bad events with
indices at most $i-2$. Hence the probability under the new law
that all $Y_i\le\eta m$ is at least $2^{-k}$. Inductively the
conditional chance of the next bad event given no earlier ones
is at most $(1/8)/(1/2)$, by first omitting the immediately
preceding test.

On this good event $J_{n,h}\le\sum X_i+k\eta m+n_0+2$. Undo the
density and obtain
$$
 \limsup_{n\to\infty}-L^{-1}\log\mathbb E e^{-s J_{n,h}}
           \le\frac{f_s(m')+2\log2+s\eta m}{m+1}.
$$
Sending $m\to\infty$ and then $\eta\downarrow0$ gives the upper
bound $\psi(s)$ in (1).

## 4. A lower count retaining the correct transform

Use now $k=\lfloor L_*/m\rfloor$ blocks of log length $m$.
As in Rate §4, in block $i$ use births from $t_i$ through
$\lfloor n-2R_{i+1}\rfloor$ (excluding $t_i$) observed at
$t_{i+1}$. Denote their nonbase count by $U_i$. It has limiting
law $\mathcal J_{m+\log(1-e^{-m})}$. Put
$$
           D=16,\qquad A=8D,\qquad B=2D,\qquad M=\lceil3m/s\rceil.
$$
We retain $Z_i\le M$ nonbase representatives at the block end,
all at grade distance at most $B\sqrt{mR_i}$ from the base,
with all pairwise grade distances, including from the base,
at least $A\sqrt{mR_{i+1}}$. The key estimate is
$$
          \mathbb E e^{-s Z_i}
                   \le\exp(-\psi(s)m+o(m)) .                       \tag{4}
$$
Here and below $o(m)$ is as $m\to\infty$ after choosing $n_0$
large enough for each $m$. In particular (4) is uniform over
the used blocks and also holds conditionally on their incoming
prefixes.

Discard the block's choices, taking $Z_i=0$, if $U_i>e^{2m}$ or
the span exceeds $B\sqrt{mR_i}$. The probability is $O(e^{-3m})$
by the second moment of the **limiting** count in Rate (5) and
the limiting Maxwell span for the full block, as in Rate §4.
Use sufficiently large $n_0$ at each fixed $m$. Also discard
if the ordinary-base and one-edit residuals relative to the
entering base as a fresh launch exceed a fixed polynomial in
$R_i$. This costs at most $e^{-3m}$ for large $n_0$ by the
moment union bound. These residuals can be computed from the
block letters.

In the remaining family take a maximal separated sublist with
the prescribed minimum distance, starting with the base and
breaking ties deterministically. Write $Z'_i$ for its nonbase
count. Assign every original label to a nearest representative,
ordering ties consistently. There are $Z'_i+1$ clusters consecutive
in grade order, of width at most $2A\sqrt{mR_{i+1}}$ each.

Imagine continuing the **unpruned** family for
$\lceil m^3R_{i+1}\rceil$ more ordinary divisions and denote its
resulting nonbase count by $U_i^*$. This comparison can use a
fresh extension beyond the observation horizon. On the retained
prefixes,
$$
     \mathbb E(U_i^*\mid\text{block through its end})
                      \le Z'_i+\eta_m(Z'_i+1),\qquad
                       \eta_m=O(1/m).                             \tag{5}
$$
Indeed each cluster contributes at most one plus the number of
unmerged neighbors within it. Use Persistence (3) on those
pairs and telescope their gaps. Its leading term costs
$O(A/m)$ per cluster. The remaining terms vanish uniformly
at fixed $m$ as $n_0$ grows, since there are at most $1+e^{2m}$
labels with polynomial residuals. This is why the comparison
interval is longer than the original last portion of the block.

Set $\sigma_m=s/(1+\eta_m)$. By convexity, on those prefixes,
$$
       e^{-s Z'_i}\le e^{\sigma_m\eta_m}
                    \mathbb E(e^{-\sigma_m U_i^*}\mid
                                           \text{block through its end}).
$$
The additional comparison uses the ordinary fresh law even though
its digits need not be used in the actual selection procedure.
The fixed-ratio limit of $U_i^*$ is $\mathcal J_{m''}$ with
$$
           m''=\log\frac{1-e^{-m}+m^3 e^{-m}}{e^{-m}(1+m^3)}
                  =m-O(\log m).
$$
It follows from Rate (2), monotonicity in the parameter and
continuity of $\psi$ at $s>0$ that
$f_{\sigma_m}(m'')=\psi(s)m+o(m)$. Use fixed-ratio convergence
at each $m$ for the bounded exponential test, with error at most
$e^{-3m}$. Finally cap the separated list at $M$, adding at most
$e^{-s M}\le e^{-3m}$ to the transform. Including the discarded
blocks proves (4) since $\psi(s)\le3/2$.

## 5. Terminal distinctions and conclusion

Use Rate §5 on the retained representatives. In each later block
$j$ a comparison from $i<j$ is bad if its difference to the base
changes by more than $D\sqrt{m(j-i)R_j}$. Include the entire tail
from $t_k$ through $n$ as block $j=k$. The lengths are bounded
by $2R_j$. Write $B_j$ for the largest bad lag or zero, and
$B_0=0$. The conditional martingale bound is
$$
   \Pr(B_j\ge a\mid\text{through }t_j)
                    \le 2M \sum_{v\ge a} e^{-64mv}\quad(a\ge1).
$$
Since $sM\le4m$ for large $m$, this gives
$\mathbb E(e^{sM B_j}-1\mid\text{through }t_j)\le C_s e^{-56m}$.
Outside the lost blocks the signed gap changes sum to at most
$2D\sqrt{mR_{i+1}}$, so all labels from a retained block stay
distinct and their absolute gap bands are disjoint across blocks,
as in Rate §5. Consequently
$$
                   J_{n,h}\ge\sum_{i<k}Z_i-M\sum_{j=1}^k B_j .
$$
Conditioning through $t_j$ bounds the mean of
$e^{-s Z_j+s M B_j}$ by the sum of the bound in (4) and
$C_s e^{-56m}$, using $e^{-s Z_j}\le1$. At the final block omit
$Z_k$. Iterate from the end backwards, let $n\to\infty$ at fixed
$m,n_0$, then let $m\to\infty$. This gives the lower bound
$\psi(s)$ on the transform exponent. The case $s=0$ is immediate.

The lower deviation claim follows by exponential Markov at small
fixed $s>0$ since $\psi'(0+)=c_*$. Together with (3) and
nonnegativity this gives the $L^1$ assertion. Taking large
fixed $s$ and then $s\to\infty$ gives (2) by Rate (3).
