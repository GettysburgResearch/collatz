# Simultaneous tracking for every sparsely modified Collatz path

Explore · PROPOSED. This is a pointwise-in-the-controls statement on
a large set of launches. It has no dependence on the relaxed reachability
theorem, PR 264 or analytic estimates for ordinary trajectories. It
does **not** settle what happens below the shrinking scale, or control an
exceptional fixed start.

## Theorem

Write $L=\log_2 X$ and take integer launches $x\in[X,2X)$.
Let $K$ be a nonnegative integer and $u\ge 0$. Put

$$
 \gamma=\log_2 3,\qquad \lambda=1-\gamma/2,\qquad
 H=\lceil 5L\rceil,\qquad
 h=u+4K+\log_2\binom{H+K}{K}+30\log_2(2L).
$$

Use raw $U(s)=3s+1$ on any positive integer and $D(s)=s/2$ on
even positive integers. A violation is a $U$ on an even input.
A slot consists of all multiplications through the next division,
as in [Pressure](Pressure.md). Write $Y_j$ for the state after $j$
divisions and $A_j$ for the number of multiplications through them.

Suppose $X\to\infty$ and $h=o(L)$, equivalently $u,K=o(L)$.
There exists a **common deterministic clock**

$$
 T=L/\lambda-O(L^{3/4}h^{1/4})
$$

such that, apart from at most $X2^{-u}$ starts, **every** path with at
most $K$ violations through that clock satisfies, uniformly for
$0\le j\le T$,

$$
 \log_2 Y_j=\log_2 x - \lambda j+
 O\left(\frac{L\sqrt h}{L-\lambda j}\right),
 \qquad
 \log_2 Y_T=O(L^{3/4}h^{1/4}).
 \tag{1}
$$

The implicit constants are absolute. In particular all controlled paths
reach $X^{o(1)}$ on this common schedule. At times where the nominal
remaining log size is at least $\epsilon L$, the tracking error is
$O_\epsilon(\sqrt{Lh})$. One may take $u=\log_2 L$ and $K=1$ to track
**every** possible timing of a single violation with endpoint bound
$2^{O(L^{3/4}(\log L)^{1/4})}$ on a density-one set.

The proof also gives, for each fixed $0<\alpha<1$, constants
$c_\alpha,\delta_\alpha>0$ such that all but
$O(X^{1-\delta_\alpha})$ starts have **no** path avoiding $[1,X^\alpha]$
through the stated clock with at most $c_\alpha L$ violations.

## 1. Local tests

Fix a sequence of nonnegative violation counts $t_i$ by slot, padded
by zeros through $H$. There are $\binom{H+K}K$ such schedules by stars
and bars. In a slot with incoming parity $e$ we must use $k=e+2t_i$
multiplications and then divide by two. Every choice of $t_i$ is legal
under the relaxed rules.

For this fixed schedule on any block of $m$ slots, the incoming parity
sequence is a bijective encoding of the block start modulo $2^m$.
Indeed a prescribed parity prefix of length $j$ fixes one class modulo
$2^j$ by induction. Raising a representative by $2^j$ changes the state
there by an odd power-product $3^{A_j}$, so precisely one of the two
lifts gives either next bit.

Call the block good at parameter $E>0$ if **every contiguous interval**
of length $n\ge1$ in it, writing $P$ for its odd departures, satisfies

$$
 |P-n/2|\le\sqrt{nE},\qquad \gamma P-n\le E.
$$

At most $3m^2 2^{-E}$ of the residue classes, as a fraction, are bad.
Under uniform residues the bits are independent fair bits. The first
failure costs at most $2e^{-2E}$ by the binomial tail estimate (apply
the exponential bound with $\cosh(t/2)\le e^{t^2/8}$).
For the second use $\mathbb E[3^P/2^n]=1$ and Markov's inequality,
then sum over intervals.

## 2. Blocks and deterministic transport

Let $r=2^{-1/3}$, $L_i=r^i L$, $E_i=2^i h$.
Set $j_i=\lfloor(L-L_i)/\lambda\rfloor$.
Take $J$ maximal with $L_J\ge10^8 E_J$ and put $T=j_J$.
The construction works whenever $L\ge10^8h$ and $L$ is sufficiently
large. Maximality gives

$$
 (10^8 L^3 h)^{1/4}\le L_J< 2^{1/3}(10^8 L^3h)^{1/4}.
$$

Block $i<J$ goes from $j_i$ to $j_{i+1}$ with length
$m_i\le0.995 L_i$ since $(1-r)/\lambda<0.9942$.
We require goodness at $E_i$ on this block.

Suppose the first $i$ blocks are good. Write $a=A_{j_i}$ and
$Q=3^a/2^{j_i}$. Then

$$
 |a-j_i/2|\le2K+\sum_{k<i}\sqrt{L_k E_k}
 \le 2K+4\sqrt{L_i E_i}.
$$

Here $\sqrt{2r}=2^{1/3}$, so the preceding geometric sum costs
$1/(2^{1/3}-1)<4$. In particular $Q\le1$ (for $i\ge1$ the nominal
log loss is at least $(1-r)L-1$) and

$$
 XQ\ge 2^{0.999 L_i}\ge 2^{m_i}\quad(i<J).
 \tag{2}
$$

The actual state is $Y_{j_i}=Qx+B$ with

$$
 0\le B\le H 2^{S_i+4K},\qquad S_i=\sum_{k<i} E_k=E_i-h.
 \tag{3}
$$

In fact the slot $U^k D$ acts as $s\mapsto 3^ks/2+(3^k-1)/4$.
Its translation is at most half its slope. Thus the total translation
is bounded by the sum of suffix slope products. Each suffix intersects
each previous block in one interval at most. The second goodness test
bounds the base-two log of its ordinary parity contribution by $S_i$;
the extra multiplications contribute at most $2\gamma K<4K$.

Since $S_i+4K\le E_i$ and $L_i\ge 10^8 E_i$, (2) and (3) give
$Y_{j_i}\le 3XQ$. For fixed $a$ and fixed $Y_{j_i}$ the compatible starts
therefore lie in an interval containing at most
$2H2^{S_i+4K}/Q$ integers. This estimate allows **all** different previous
offsets. No injectivity or randomness is assumed after the first block.

## 3. Count the first bad block

Fix the full schedule, the index $i$ of the first bad block and $a$.
By (2), among possible block starts up to $3XQ$, at most
$12XQ H^2 2^{-E_i}$ have a bad next block. Multiply by the previous
interval bound. The $Q$ factors cancel, leaving at most

$$
 24 X H^3 2^{S_i+4K-E_i}=24 X H^3 2^{4K-h}
$$

launches. This cancellation is the reason for testing every suffix and
doubling the error budget from block to block. There are at most $H$
block indices and $H+2K+1$ choices of $a$. After summing over the
schedules, $30\log_2(2L)$ absorbs the polynomial factors, proving the
claimed exception bound. Adaptive controls on particular starts are
included since each realized schedule was counted.

On a surviving path the same bounds apply to any partial final block.
At $j_i\le j\le j_{i+1}$ the cumulative error in $A_j$ is at most
$2K+5\sqrt{L_i E_i}$. The translation bound (3) holds with $S_{i+1}$
in place of $S_i$, so the translation divided by $3^{A_j}x/2^j$
is exponentially small in $L_i$. Indeed the nominal remaining log is
at least $r L_i$, and $E_i\le10^{-8}L_i$. Finally
$\sqrt{L_i E_i}=L\sqrt h/L_i$ and $L-\lambda j\le L_i+1$ in this
block. This proves (1), including its endpoint.

For the fixed-power conclusion, take $u=\delta L$, $K=\lfloor cL\rfloor$.
The ratio $h/L$ can be made arbitrarily small with positive constants
$\delta,c$ by the elementary binomial bound. The same proof under
$L\ge10^8h$ bounds the final log by $O((h/L)^{1/4}L)$, proving the claim.

## 4. Restrictions by divisibility

Suppose a violation is allowed only if $2^{B(s)}\mid s$, with
$B(s)\to\infty$. There need be **no explicit budget** on the controls.
Set $b=\min_{s\ge2^{L^{3/4}}} B(s)$, taking $B$ integer valued.
A violation at $s$ leaves the slot at $9(s/2)+2\equiv 2\pmod{2^{b-1}}$
for large $b$, since $9s+4$ cannot also be an allowed site. If further
violations also require divisibility by $2^b$, none is possible in the
next $b-3$ slots: the tested arguments agree with 2 or 4 modulo at
least 8, by the ordinary $2,1$ alternation. Thus before dropping below
$2^{L^{3/4}}$ the first $H$ slots cost at most
$K=1+\lceil H/(b-2)\rceil=o(L)$.

Use the theorem with this $K$ and $u=\log_2 L$. On every good launch,
all budgeted paths stay above $2^{L^{3/4}}$ up to $T$ by the lower
bounds in the proof. If a site-restricted path first fell lower, keep
its prefix to that point and continue ordinarily, contradicting this
bound. The first downward crossing must be a division. Hence (1)
applies to **every** site-restricted path, including at the sparse
thresholds proposed in
[PR 264](https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Threshold.md).

The clock here still ends above any fixed floor as $X\to\infty$.
Neither a universal landing theorem nor an ordinary termination result
follows from this argument.
