# Which clocks return to 1 or to −1?

**Explore · PROPOSED, finite computer-assisted proof.** This uses the
exact [cap-three grid](../grid/Three.md) and the sign extension in
[Signed](Signed.md). The extra checks here are separate from the
Lean proof of positive reachability.

Use slots $B_k=U^kD$ with $0\le k\le3$, legal by parity, in
chronological order. Write $a$ for the total number of multiplications,
$b$ for divisions, and $Q=3^a/2^b$. Empty words are allowed.
Define the two rational constants
$$
\begin{aligned}
 q_+&=\frac{344887268633473821070860823814894361069}
               {525539301579363099220876920918095429632}
           =0.65625399964762\ldots,\\
 q_-&=\frac{114962422877824607023620274604964787023}
               {55151031807494932493868457447015841792}
           =2.08450176016836\ldots .
\end{aligned}
$$

**Theorem.** For $0\le a\le 10^{26}$ and any $b\ge0$, the
following rules are exact.

| Return | Clock pairs $(a,b)$ |
| --- | --- |
| $1\to1$ | $(0,0)$, $(1,2)$, or $b\le2a$ and $Q\le q_+$ |
| $-1\to-1$ | $b=a$, or $b\ge a+3$ and $Q\ge q_-$ |

The indicated pairs are **sufficient without any upper bound on
$a$**. Above the stated range the conditions are still necessary
with $q_+$ increased and $q_-$ decreased by $10^{-29}$.
The unresolved strips have explicit rational endpoints below.
The finite range comes from a lattice count using Euclidean division,
without iterating through its clocks. The inequalities are about
return words in the controlled process. They do not establish any
new ordinary cycles.

## 1. Elementary obstructions

In magnitudes, each multiplication at state $s\ge1$ contributes a
factor $3+1/s$ in the positive system and $3-1/s$ in the negative
system. Their product is $2^b$ for a return. Thus $a\le b\le2a$.

For a negative return, $2^{b-a}$ is the product of the factors
$(3-1/s)/2$. Each is at least 1. Until a multiplication first occurs
at $s=2$, the path just repeats $1\to2\to1$ in magnitudes. After
that departure the first four multiplication outputs are
$$
        5,\qquad 14,\qquad 41\text{ or }20,\qquad
        122,59,29\text{ or }14.
$$
These lists include all choices of intervening divisions. None is a
power of two, so a fifth multiplication is required. After the first
of the five, each input is at least 5. Hence the product is at least
$(5/4)(7/5)^4>4$, giving $b-a\ge3$.

## 2. The greedy lower envelope

Let $e\in\{1,-1\}$ denote both endpoints. Write
$$
 u=\frac{2e}{Q}-(2e+1).
$$
More generally for any slot word from $x$ to $y$ its coordinate
$2y/Q-(2x+1)$ equals $2H-1$, using the normalized additive term in
[Signed, (1)](Signed.md). Thus $u\ge -3^{-a}$. For first digit $k$ and
remaining coordinate $u'$ one has
$$
                   u=(1+2u')/3^k .                          \tag{1}
$$

Take the first $n$ greedy slots from $e$, always using the larger
digit available by parity. Write $s$ for their signed endpoint,
$p=3^i$ for their multiplier numerator and $t=2^n$. The inverse
transformation from a remaining coordinate $w$ is
$$
             g_n(w)=\frac{t}{p}(2s+1+w)-(2e+1).
$$
In particular $g_0(w)=w$. For $a\ge 3n+1$, any return satisfies
$$
                  u\ge g_n(0)-t/3^a .                         \tag{2}
$$
If its first $n$ slots are greedy this follows from $u'\ge-3^{-(a-i)}$.
Otherwise at the first differing digit its choice is $k=0$ or 1 in
place of $k+2$. At least one multiplication remains, so its
coordinate there is at least $1/(3\cdot3^k)$ by (1). In the greedy
calculation ending at $w=0$, every intermediate coordinate lies in
$[0,1/7]$ by (1), and at the mismatch it is at most $1/(7\cdot3^k)$.
Propagation through the common prefix proves (2).

Take $n=32$. Our sufficient slopes $q_e$ were obtained by solving
$u=g_n(1/7)$. This choice of endpoint just sets up the check in §3.
For $a\ge97$, (2) gives the necessary threshold
$$
             q_e^{\rm out}=\frac{2e}{(2s+1)t/p-t/3^{97}},
       \qquad 0< e(q_e^{\rm out}-q_e)<10^{-29}.                 \tag{3}
$$
The positive slope must be at most its outer threshold, and the
negative slope at least its own. For $1\le a\le96$, use
$n=\lfloor(a-1)/3\rfloor$ and (2) directly. Looping over
$a\le b\le2a$ leaves only $(1,2)$ for $e=1$ and $(1,1)$ for $e=-1$
outside the sufficient inequalities on $Q$. Both are ordinary
return words.

## 3. A compact band of sufficient slopes

A positive ordinary loop has counts $(1,2)$ and a negative one
$(1,1)$. Appending one multiplies the slope by $r_+=3/4$ or
$r_-=3/2$, respectively. The defect $f=2a-b$ in the positive case
or $f=b-a$ in the negative case is unchanged.

For a fixed admissible defect, the smallest $a$ satisfying the
sufficient slope inequality lies in the closed band between $q_e$
and $r_e q_e$. Indeed for both signs $a\ge f$ is necessary for
that inequality, and at $a=f$ the inequality fails. Increase $a$
by one with the ordinary clock increment until first success.
Once a return exists at that first pair, all later pairs follow by
ordinary padding.

Here is the exact band check. Take a prefix from $e$ ending at $s$,
with slope $P=p/q$ and counts $a_0,b_0$. Remove that prefix and
reserve $h$ terminal divisions, putting $z=2^h$. The remaining word
must run from $s$ to $ez$, and its grid coordinates are
$$
  R=2/Q=e(u+2e+1),\qquad
  U=eRP-(2s+1),\qquad V=zU/(RP).
$$
When the prefix and reserved divisions fit the two clocks, a retained
grid entry for $U,V,s,ez$ suffices. This uses the central word's actual
clocks, with $3^{a-a_0}$ and $2^{b-b_0-h+1}$ in the grid equation.
Both coordinates are strictly increasing in $u$, since $s$ has the
same sign as $e$.

At each left endpoint the checker finds a successful cell and
advances to the first upper edge encountered, an excluded right
endpoint. For upper edges $A,B$ in the two coordinates, the candidate
right endpoints are
$$
   \frac{2s+1+A}{P}-(2e+1),\qquad
   \frac{(2s+1)z}{P(z-eB)}-(2e+1).
$$
Ignore the second candidate if $z-eB\le0$, when $V$ cannot reach
$B$ at a larger $u$. All edges and operations here are rational.
Successful successive intervals cover the closed band in $u$, with
the final interval extending strictly past its upper endpoint.

For efficiency the prefix search takes up to 32 greedy digits then
up to six freely chosen legal digits. The terminal search tries at
most 255 reserved divisions. These restrictions only determine the
candidates. Successful coverage is tested explicitly. The checker
records upper bounds on the multiplications and divisions used
outside the central word. If $f$ is at least both bounds then $a,b$
are too. For each smaller defect it directly checks the first clock
pair in the band, allowing only prefixes and terminal divisions
that fit. For the negative sign the checks start at $f=3$, since
$f=0$ is covered by ordinary loops.

## 4. Excluding lattice points in the gap

Let $l<h$ be the two thresholds in (3) and §3 in increasing order.
Set $\gamma=\log_2 3$, $N=10^{26}$. For $1\le a\le N$ we must
exclude integer $b$ in
$$
           a\gamma-\log_2 h\le b\le a\gamma-\log_2 l.
$$
Use outward fixed-point bounds with denominator $S=2^{248}$.
For every logarithm argument used here, $w=(x-1)/(x+1)$ has
$|w|\le1/2$. In $S\log x$ use the 150 terms
$2Sw^j/j$ for odd $1\le j\le299$, each rounded down. The absolute
tail is below one by a geometric sum. Subtract one or add 151 to
the resulting sum for lower or upper bounds, then use rational
division by bounds on $\log2$ and round outwards for base two.

Write $u_0/S\le\gamma\le v_0/S$ and use $L/S\le\log_2 l$,
$H/S\ge\log_2 h$. The resulting upper bound for the count is
$$
 N+\sum_{a=1}^N\left\lfloor\frac{v_0a-L}{S}\right\rfloor+
   \sum_{a=1}^N\left\lfloor\frac{H-u_0a}{S}\right\rfloor .
$$
It equals zero for both signs. For clarity, the floor-sum routine
first removes the integer parts of the slope and intercept in
$\sum_{i=0}^{n-1}\lfloor(pi+q)/m\rfloor$. With $0\le p,q<m$,
write $pn+q=m n'+q'$ by Euclidean division. Counting the same
lattice points by their other coordinate gives
$\sum_{j=0}^{n'-1}\lfloor(mj+q')/p\rfloor$ when $n'>0$. Thus
the denominator decreases until the sum is trivial.

## Reproduction

Use the same checked binary table as [Three](../grid/Three.md). From
this directory, with Python 3.10+ and a C++17 compiler, run

    c++ -O3 -std=c++17 ../grid/slots.cpp -o /tmp/slots
    (cd /tmp && ./slots --export)
    python3 -B ../grid/replay.py /tmp/slots.bin
    python3 -B clock_cover.py /tmp/slots.bin

The first Python step checks the table. The second verifies the
additional interval covers, small clocks, threshold comparisons
and lattice exclusions. It relies on the table having been checked.
