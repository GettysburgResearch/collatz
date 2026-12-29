# The leading coefficient for any fixed number of distinct paths

**Explore · PROPOSED.** This sharpens the logarithmic exponents in
[Chambers](Chambers.md) and removes the ratio restriction in
[Triple](Triple.md). We use the word-count idea of
[rStation 375 §2][375], which treats slope ratios **outside** the
powers of three. Here every slope ratio is a power of three, so
its theorem does not apply. We prove a stopped version. The rest
uses the scalar [Pair (P)][pair] and Chambers §§2–3.

## 1. Formula

Use the binary probability space, labels, grades and notion of
joining in Chambers §1. Start with **any fixed** list of $r\ge2$
affine arms with integral offsets and slopes $3^{p_i}$.
Put $d=r(r-1)/2$, $s=d/2$, $P(y)=\prod_{i<j}(y_j-y_i)$,
$D=|P|$. Write $p(t)$ for the vector of grades at time $t$ and
$J_t$ for the event of no join by then. Then
$$
 H=\lim_{t\to\infty} \mathbb E[1_{J_t}D(p(t))]                    \tag{1}
$$
exists and is finite. The convergence has a power saving, with
unspecified constants. In particular $H$ is defined by ordinary
finite sums, with no angular or ordinary-density input.
For $y^\uparrow$ denoting increasing rearrangement, one has the weak
limit of finite measures
$$
 n^s\Pr\left(J_n,\ \frac{p(n)^\uparrow-n/2}{\sqrt n}\in dy\right)
   \ \Longrightarrow\
 H\frac{(2/\pi)^{r/2}4^d}{\prod_{i=0}^{r-1}i!}\,
       1_{\{y_1<\cdots<y_r\}} P(y)e^{-2\sum y_i^2}\,dy .          \tag{2}
$$
Write $c_r$ for the integral of the right side with $H=1$.
Thus $\Pr(J_n)=(c_r H+o(1))n^{-s}$. A zero leading coefficient
is allowed. For $X,X+1,X-1$ the coefficient is positive.
For every $r$ it is positive for some fixed list of translates.
The convergence in (1) also makes $H$ harmonic under a fresh
step by conditioning on its two possibilities, with zero value
after a join. The proof does not require a uniqueness statement
for such harmonic functions.

## 2. A power saving in the stopped covariance

Consider $N\asymp m$ future steps, stopping at the first grade tie
of **any** two of the $r$ arms. Let the starting spread be at most
$m^{2/3}$ and the absolute residuals at most $e^{C\sqrt m}$.
For any pair write $S_t$ for the sum of the conditional covariances
of the two centered parity increments up to date $t$ or stopping,
whichever comes first. We claim
$$
                    \mathbb E\max_{t\le N}|S_t|
                    \ll_C m^{5/6}(\log m)^{1/3}.                  \tag{3}
$$
Only this section uses the counting device from [375]. Orient the
pair by initial grades. If tied there is nothing to prove. Write
$Y=3^g X+u$ at the start with $g>0$,
$\log(2+|u|)=O_C(m^{2/3})$. Here $X$ has uniform low bits. At a
live block start $j$ use $a,b$ for their respective ordinary odd
counts since the start, $h=g+b-a>0$ and $u_j=Y_j-3^h X_j$.
If $C_X,C_Y$ are the two length-$j$ word numerators, so
$2^j X_j=3^a X+C_X$ and similarly for $Y$, then
$$
             2^j u_j=3^b u+C_Y-3^h C_X .                           \tag{4}
$$
All these tests depend only on the observed prefix.

Discard $j<m^{3/4}$. Except with probability $O(m^{-10})$,
simultaneously through $N$, each marginal count differs from $j/2$
by at most $C_1\sqrt{j\log m}$ for the retained dates and
$C_X,C_Y\le m^{C_2}2^j$. Use the binomial tails and the mean
$j/4$ for $C_X/2^j,C_Y/2^j$, then a union bound. Call an observed
prefix good when it has these bounds at its own date. Then $b\ge h$,
$3^h\le 2^j$, $3^b|u|/2^j\le1$ for large $m$. Hence $|u_j|\le m^{C_3}3^h$,
and $C_Y\equiv 2^j u_j\bmod3^h$. With $b$ fixed the word is determined
by its numerator. The least nonzero index is its two-order, and one
subtracts that term with the prescribed number of following ones.
Repeat, treating the all-even word separately. Each word has
probability $2^{-j}$ marginally. Counting the admissible numerators
and summing over $b$ gives
$$
       \Pr(\text{live good prefix},h,u_j)\le m^{C_4}3^{-h}.        \tag{5}
$$

Use blocks of length $\ell=\lfloor m^{1/3}(\log m)^{1/3}\rfloor$.
For $h\ge\ell$ a pair of prescribed next words corresponds to fixed
residues $v,w\bmod 2^\ell$ in the two arms. Its conditional
probability given the prefix is $2^{-\ell}$ if
$u_j\equiv w-3^h v\bmod2^\ell$, and zero otherwise.
There are at most $O(m^{C_3}3^h2^{-\ell}+1)$ possible $u_j$ in
the size range. Sum (5) over these and $h$ to bound the subprobability
of each specified word pair at live good large-gap starts by
$m^{C_5}4^{-\ell}$. This is a bound averaged over entering data,
not conditional independence of the two words. Hence outside a set
of probability $O(m^{-10})$ every such whole block has covariance
sum of magnitude at most $C_6\sqrt{\ell\log m}$ by the fair independent
word-pair tail and a union bound. In this test read the entire block
even if the actual killing would occur earlier.

Blocks beginning at $0<h<\ell$ spend their live dates at gaps at
most $2\ell$. The expected number of such dates is $O(\ell\sqrt m)$.
Indeed, through stopping the jump signs form a simple walk as in
Chambers §2a. Each level has expected at most $O(\sqrt m)$ jump
visits by the maximal binomial atom. The sum of the mean hold bounds
on $1,\ldots,2\ell$ is $O(\ell)$. There is at most one truncated
last block for each observed partial sum. The cost is therefore
$$
       O\big(m^{3/4}+\ell\sqrt m
                    + m\sqrt{\log m/\ell}+\ell\big),
$$
proving (3). The same proof holds for a horizon at most a fixed
multiple of $m$ by continuing the tape.

## 3. Summable weight errors

In the notation of Triple let $z$ now denote $r$ centered grades
divided by the square root of the current scale and take
$V(z)=(1+\|z\|_\infty)^p$ with $p>2d+4$. Fix $A>1$. For any
integer $m\le n\le Am$ let $I$ impose either no tie or no join in
the next $n-m$ steps. With the same starting residual bound as
above and no restriction on positions,
$$
 \left| (n/m)^s\mathbb E[I D(z(n))]-D(z(m))\right|
                  \ll_{A,r,C} m^{-\delta} V(z(m))                 \tag{6}
$$
for some $\delta>0$. The centers advance at $1/2$ per date.
We give the details for arbitrary $r$ because the mixed second
derivatives used in Triple need no longer be martingales.

Order the starts, stop at a tie and use the signed $P$ up to
stopping. Its Laplacian vanishes by alternation and minimal degree.
Normalize throughout the block by $\sqrt m$. The one-step increments
are conditionally centered, with all odd moments zero before or after
stopping. Summing the fourth and higher Taylor terms costs at most
$O_A(m^{-1}V(z(m)))$ in expectation by bounded steps and binomial
maximal moments. For any mixed second derivative $U_t$ of $P$ on
the stopped normalized positions the remaining drift term has expected
sum
$$
 \frac1m\mathbb E\sum_{t<n-m}U_t(S_{t+1}-S_t)
 =\frac1m\mathbb E\left[U_{n-m}S_{n-m}-
     \sum_{t<n-m}S_{t+1}\mathbb E[U_{t+1}-U_t\mid\mathcal F_t]\right].
$$
The conditional increment in the last term has $L^2$ norm
$O_A(m^{-1}(1+\|z(m)\|_\infty)^d)$ by Taylor expansion and centered
increments. Use (3), $|S_t|\le O_A(m)$ and Cauchy–Schwarz. This
gives the power saving, for instance with $\delta=1/20$, for initial
spread at most $m^{2/3}$. For larger spread the crude order-$d$
moment bound suffices since $\|z(m)\|_\infty\ge m^{1/6}/2$.
The passage from killing on ties to killing on joins is as in
Triple §3. An early tie at least $m^{3/4}$ dates from the end
costs $O(m^{-1/8})$ in probability by Pair (P) outside the negligible
residual event, hence $O(m^{-1/16})$ in expected normalized weight
by Cauchy–Schwarz. For a late tie use its small terminal gap in
$L^2$ times the remaining factors in $L^2$. This proves (6),
including for short final pieces.

For sufficiently large fixed integer $A$, the second estimate of
Triple §4 also holds in this dimension with $A^{3/2}$ replaced by
$A^s$. Its proof uses only $p>2s$, compactness and vanishing survival
at tied limiting starts. Increase $m$ if needed. Thus, starting at
any sufficiently large $m$ and keeping a residual cutoff at all
geometric scale boundaries as there, we have
$$
 |d_{j+1}-d_j|\le C_A m_j^{-\delta} v_j,\qquad
            v_{j+1}\le\tfrac12 v_j+C_A d_j
$$
for expectations rescaled by $A^{js}$. The sum of the errors'
coefficients is $O_A(m^{-\delta})$ over **all** $j$. Therefore
$\sup_j v_j\ll_A v_0$ and $|d_j-d_0|\ll_A m^{-\delta}v_0$.
This already proves the corresponding lower bound from separated
compact starts with a cutoff for an arbitrary number of scales.

To remove the cutoff for upper estimates, or for a limit on the
original fixed arms, charge a bad residual at each **current** boundary
using its unconditional probability. With starting residuals
$\le e^{C\sqrt m}$ this probability at $m_j$ for cutoff
$e^{(C+2)\sqrt{m_j}}$ is $O(e^{-c\sqrt{m_j}})$ by Chambers (3).
The weight costs only a factor $O((1+m_j)^p V(z(m)))$
deterministically through $m_{j+1}$. Thus the two recursions hold
without the cutoff with an additive summable error at index $j$
bounded by $O_A(e^{-c'\sqrt{m_j}}V(z(m)))$, even after rescaling.
The conclusions persist. The same moment estimates between geometric
scales follow from bounded moments of the marginal increments, and
(6) applies to intermediate final pieces. In particular (1) of
Triple now holds with exponent $s$ and no upper bound on $n/m$.
Its lower bound (2) holds with exponent $s$ in the corresponding
$r$-dimensional setting, by the same final compact-box step.

Apply this argument from a sufficiently late fixed date of the
original arms. One can first discard or charge exceptional residuals
at each boundary using (3) of Chambers with the fixed original
data. Equivalently, for fixed arms, at date $m$ the cost of the
exception $|B|>e^{C\sqrt m}$ is exponentially small even with
polynomial grade weights. This proves
$$
       \sup_n n^s\,\mathbb E[1_{J_n} V((p(n)-n/2)/\sqrt n)]<\infty.
                                                                    \tag{7}
$$
Now (6) shows that the means in (1) differ by $O(m^{-\delta})$
between any two times in $[m,Am]$. Geometric summation proves
existence and the claimed rate. The compact entrance constructed
in Chambers §4, followed by (6) with summable errors and the cutoff
kept, gives a positive lower bound in (1) for the indicated examples.
The initial entrance may be taken at arbitrarily large scales by
the positive box returns in that proof.

## 4. Identifying the limit

Fix a large ratio $A$ and stop first at $m=\lfloor n/A\rfloor$.
Conditional on the data at that date the restarted endpoint law,
killed at a join and sorted, is approximated by (5) of Chambers
on compact sets of scaled positions, with time $A-1$ and final
rescaling by $\sqrt A$. This is the unconditional killed law of
that block, with no division by the probability of survival.
The assertion follows uniformly for bounded continuous test functions
(one fixed test at a time) by Chambers §2. The bad residual cost
vanishes even after multiplying by $n^s$. The bound (7) handles
multiplication of a uniform error by the mass surviving to $m$,
for fixed $A$.

For the Brownian kernel with initial positions $z^\uparrow$, multiply
by $A^s$ and send $A\to\infty$. Taking divided differences as in
Chambers §3 shows convergence on compact sets of $z$ to the density
on the right of (2) with $D(z)$ in place of $H$. Explicitly the
endpoint variance after scaling is $(1-1/A)/4$ and the starting
positions in those units are $z^\uparrow/\sqrt A$. Factoring the
Gaussian tails from the determinant leaves the leading product
of Vandermondes times $4^d/\prod_{i=0}^{r-1}i!$. Gaussian derivative
bounds give uniform integrable domination on compact sets. For the
tail in $z$, the $A^s$-scaled survival probability for the kernel
is $O_r((1+\|z\|_\infty)^d)$ by Chambers §3 if the spread is at
most $\sqrt A$ and trivially otherwise. Thus (7) permits a common
tail cutoff in the iterated limits. Integrate against $m^s$ times
the surviving law at $m$ and use (1). This proves (2).

[375]: https://rstation.ai/problems/collatz/papers/375
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
