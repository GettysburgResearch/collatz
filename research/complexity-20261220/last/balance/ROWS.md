# Computing a normalized first-arrival row in the rare-event range

**PROPOSED, source-qualified.** We use the uniform biased strict-row bound
and the signed recurrence of [PR 251, Tilt §3, (6)–(7)][T]. At the
center only the unweighted recurrence in [PR 251, Flux §3, (7)][F]
is needed. The algorithms below approximate the **actual finite rows**.
They require no rate of convergence of these rows to the success density.
The bounds with the stated analytic inputs can have ineffective thresholds.

Put $T(x)=(3^e x+e)/2$ with $e=x\bmod2$, $\tau(x)$ the first date
at 1 and $Q_t(x)$ the number of odd departures before t. Let
$$
       U(t,j)=\frac{\displaystyle\sum_{\tau(x)=t,\ Q_t(x)=j}1/x}
                         {2^{-t}\binom tj}.
$$
Thus $U(2m,m)=B_m^*$ in [Bridge](../../signed/BRIDGE.md).
Use unary time t, $t\ge3$, and the range
$$
                   0\le t/2-j\le t^{1-\epsilon}                 \tag{1}
$$
for fixed $0<\epsilon<1/2$, with $j\ge1$.

* A deterministic algorithm of polynomial bit complexity in t has
  error $O_{\epsilon,A}((\log t)^{-A})$ for **every** fixed $A>0$.
  A single algorithm achieves all these logarithmic accuracies.
  For every fixed $\delta>0$, time $2^{O_\delta(t^\delta)}$
  gives $O_{\epsilon,\delta,A}(t^{-A})$ for every fixed A.
* A randomized algorithm polynomial in t and $1/e_0$ for
  $0<e_0<1$ gives additive error $e_0$ with probability at least
  $2/3$ for sufficiently large t. Before capping the run time its
  single-sample statistic is **exactly unbiased** for every input
  and has second moment $O_\epsilon(t^2)$, or $O_\epsilon(t)$ with the variant in §5. Zero rows need no
  special promise.

For comparison, the central row already admits elementary polynomial
randomized estimation. Choose $d$ uniformly from $0,\ldots,t$ and
$x$ uniformly from $[2^d,2^{d+1})$. Weight a match by
$(t+1)2^d/(x\,2^{-t}\binom tj)$. All starts with $\tau=t$ are
at most $2^t$. This statistic is polynomially bounded at the center.
But, for instance, at $j=\lfloor t/2-t^{9/10}\rfloor$ a match
is exponentially rare in $t^{4/5}$ by [First (1)][H] and the
binomial tail. The new randomized procedure handles this example too.
Neither result establishes the lower bound on the **limit** in Bridge.

## 1. A finite factorization with the last two steps removed

For records use $d_i=11i-20Q_i$. A strict arrival at y from x at
time n means $T^nx=y$ and $d_i(x)<d_n(x)$ for every $0\le i<n$,
including the empty arrival by convention. Write
$$
 \begin{split}
   p&=j/t,\quad w(n,h)=(2p)^h(2(1-p))^{n-h},\quad
   P_n(h)=\binom nh p^h(1-p)^{n-h},\\
   V_{n,h}(y)&=\sum_{\text{strict arrivals of grade }h}w(n,h)y/x .
 \end{split}
$$
Impossible dates or grades have entry zero. Use only $y>2$. Define
$\mathcal C_t$ by $y>2$, $s=\tau(y)\le t$ and
$d_i(y)\le0$ through $s-2$. Put $k=Q_s(y)$ in a summand. Then
$$
     U(t,j)=\frac1{P_t(j)}
        \sum_{y\in\mathcal C_t}\frac{w(s,k)}{y}
                                    V_{t-s,j-k}(y).               \tag{2}
$$
Indeed the last two edges of a first arrival are $4\to2\to1$.
Choose the first maximum of the score up to and including the date
at 4. Its endpoint y is in $\mathcal C_t$. Conversely any strict
arrival at y gives exactly that cut since no earlier state can be
1 or 2. The weights multiply and $P_t(j)=w(t,j)2^{-t}\binom tj$.
This cut can be checked just through $\tau(y)$, without deciding
an infinite future.

One has $k\ge .55(s-2)$, so $w(s,k)\le4$ by $p\le1/2$ and
$4p(1-p)\le1$. Uniformly in t,
$$
              \sum_{y\in\mathcal C_t,\ y>M}1/y\ll M^{-\alpha}
                        \quad(M\ge1)                             \tag{3}
$$
for some absolute $\alpha>0$. Indeed on $[2^a,2^{a+1})$, $s\ge a$,
so the first $a-2$ bits must contain at least $.55(a-2)$ ones when
$a\ge3$. Complete parity periods give an exponential binomial tail.
Also $\mathcal C_t\subset [3,2^t]$.

The input from [Tilt §3][T] gives for $0\le n\le t$, uniformly in
$y>2$,
$$
 \begin{split}
   &\sum_h V_{n,h}(y)\ll_\epsilon 1,\\
   E_{n,h}(y)&=V_{n,h}(y)-(1-p)V_{n-1,h}(y)-pV_{n-1,h-1}(y),
   \qquad
   \sum_h |E_{n,h}(y)|\ll_{\epsilon,B}(1+n)^{-B}                 \tag{4}
 \end{split}
$$
for every B. Here $E_{0,0}=1$. The scalar assertion follows by
taking total mass of the measures in that note. One may use its
parameter $\epsilon/2$ to absorb endpoint choices in (1).

## 2. Deterministic approximation

Choose an integer $1\le D\le t$. In (2) keep $y\le2^D$ and
replace the last factor by
$$
          \sum_{0\le i\le D}\sum_h
             P_{t-s-i}(j-k-h)E_{i,h}(y).                         \tag{5}
$$
In code only **one depth** of strict records is needed per y.
Indeed with $d=\min(t-s,D)$ the signed sum (5) telescopes to
$
                 \sum_h P_{t-s-d}(j-k-h)V_{d,h}(y).
$
Every summand in the implemented approximation is nonnegative.
The error in the **normalized** answer is $O_{\epsilon,B}((1+D)^{-B})$
for every B.

First, (5) with $D=t$ is exact by unrolling (4). Throughout the proof
$p\to1/2$ uniformly, and $P_t(j)\gg t^{-1/2}$ by Stirling.
For $i\le t/100$ the ratio $P_{t-s-i}(j-k-h)/P_t(j)$ is bounded
by an absolute constant for all sufficiently large t. Indeed if
$n=t-s\ge t/4$ this is the usual binomial maximal atom bound. If
$n<t/4$, then
$$
   j-k-h\le .55n-.05t+1.1 .
$$
For $p\ge.49$ this is below the mean $p(n-i)$ by a fixed positive
multiple of t at large t, or impossible, so the binomial probability
is exponentially small. For larger i simply bound the ratio by
$O(\sqrt t)$, absorbed by one extra power in (4).
Consequently the sums of absolute normalized terms are uniformly
bounded per y before the external factor $w(s,k)/y$. The omitted
i tail has any prescribed power saving in D. The y tail costs
$O(2^{-\alpha D})$ by (3). This proves the error estimate.

Compute (5) by enumerating backward words through D steps and
testing strictness on reversal. Each step is either $v\mapsto2v$ or,
if integral, $v\mapsto(2v-1)/3$. Keep all nonempty suffix scores
strictly positive. Test each terminal forward through t.
The bit time is $2^{O(D)}\,{\rm poly}(t)$. All individual summands
have polynomial bit length before addition, and even direct addition
can only increase denominator bit length by the sum of those lengths.
This proves the two deterministic assertions with
$D=\lceil\log_2 t\rceil$ or $D=\min(t,\lceil t^\delta\rceil)$.

## 3. Random offspring at a first record

To estimate a strict row at $(n,h,y)$, return zero for impossible
indices and one for $(0,0,y)$. At positive time cut a strict arrival
at the previous strict record. The last segment from some $x>2$
to y has length $1\le l\le n$ and grade q. Its score is first
strictly positive at l, so
$$
       0<11l-20q\le11,\qquad q\ge .55(l-1).
$$
There is at most one possible q per l. Every such segment contributes
one term to the recurrence
$$
        V_{n,h}(y)=\sum_{l,q,x}
              w(l,q)\frac yx V_{n-l,h-q}(x).                     \tag{6}
$$
Concatenation is exact since every score before the final step of
the new segment is at most its starting score.

We can sample this sum without listing all $2^l$ words. Put
$R=2^l3^{-q}$. Every nonempty suffix has odd fraction below $.55$,
because this is a strict record segment. Thus $R>1$ and
$$
   R(y-7)\le x\le Ry,\qquad y/x\le64/R .                          \tag{7}
$$
For the interval, each additive half in the forward formula is
multiplied by at most $(3^{.55}/2)^a$ for suffix length a.
Their sum is below 7 since $3^{.55}/2<.92$.
For the second estimate all visited states are at least 3, since
$1,2$ cannot lead to y. A state v a steps before the end satisfies
$y/v\le((10/3)^{.55}/2)^a<.97^a$ for $a>0$. Hence
$\log(Ry/x)\le\sum_{a\ge1}.97^a/(3y)\le97/27<\log64$ from
the product of the odd corrections. These constants are deliberately
loose.

For each l with a possible q and feasible earlier grade, take **one**
uniform integer x from the interval in (7) intersected with $x\ge3$,
skipping empty intervals. Write L for the number of candidates.
Test the exact first crossing, grade and endpoint forward from x.
On a match, generate a number of children equal to
$$
                     L\, w(l,q)\,y/x
$$
rounded randomly to its floor or ceiling with the indicated mean.
There are at most 1024 children per length since $L\le8R$ and
$w(l,q)\le2$. Each child receives the problem $(n-l,h-q,x)$.
Use independent randomness at different lengths and in all children,
including children with identical parameters. Return the sum of the
child answers. Call the returned integer Z. Equations (6)–(7)
prove by induction that $\mathbb E Z=V_{n,h}(y)$.
This unbiasedness needs no analytic bound.

## 4. Controlling the entire random tree

For a root at $(n,h,y)$ the expected number of nodes whose time
budget decreased by u is at most $\sum_r V_{u,r}(y)$.
Indeed multiply the expected multiplicities on each ancestral
chain. They telescope to $w(u,r)y/z$ for its launch z, and a strict
path has exactly one decomposition at consecutive strict records.
Ignoring the feasibility constraints only enlarges the sum. Thus
(4) gives $O_\epsilon(1+t)$ expected total nodes.

At any node let N be its number of children. Its expectation is
uniformly bounded. For each length l the first-record mass
$\sum_x y/x$ is $O(e^{-cl})$ for some $c>0$ by [Tilt §2 (4)][T].
To see the estimate directly, $R\ge2^{\lambda l}$ with
$\lambda=1-.55\log_2 3>0$. In the interval (7) apply complete
binary periods of length $2^{\lfloor\lambda l/2\rfloor}$. The
absence of an earlier positive score forces an upper binomial tail
at odd fraction $.55$ on this prefix. The two partial periods cost
$O(2^{-\lambda l/2})$ in weight by (7).
As $w(l,q)\le2$, the weighted sum is bounded too.
Independent lengths with at most 1024 children each then give
$\mathbb E N^2\le(\mathbb E N)^2+1024\mathbb E N=O(1)$.

Given the children, the expected sum of their estimates is
$O_\epsilon(N)$ by (4). The variance of this conditional expectation
is therefore $O_\epsilon(1)$. The conditional variance is the sum
of the child variances by independence. Unrolling total variance
along the finite tree bounds the root variance by a constant times
the expected total number of nodes. Hence $\mathbb E Z^2\ll_\epsilon t$.

Finally choose d and y by the log-uniform launch sampler of §1,
using y in place of x. Return zero outside $\mathcal C_t$ and
otherwise return
$$
          \frac{(t+1)2^d w(s,k)}{y\,P_t(j)} Z(t-s,j-k,y).        \tag{8}
$$
This has mean $U(t,j)$ by (2) and second moment $O_\epsilon(t^4)$
by the bound just proved. Every node uses at most t proposals with
polynomial bit cost in expectation. All states are below $2^{2t+1}$
along each branch by (7), and exact discrete random choices use
expected polynomially many fair bits by rejection. The returned
integer has polynomial bit length even in a full tree since its
branching is at most $1024t$ and depth at most t.

For example average $\lceil t^6/e_0^2\rceil$ independent samples.
Chebyshev gives failure probability $O_\epsilon(t^{-2})$. A
worst-case polynomial implementation caps total nodes and the
number of rejection trials at each random choice. A cap of
$t^3$ times the sample count on total nodes costs $O_\epsilon(t^{-2})$
by Markov. If the total number of possible choices under this cap
is J, use $\lceil\log_2(Jt^2)\rceil+1$ rejection trials per choice.
Failures to finish cost $O(t^{-2})$ by using the least number of
bits covering the denominator. Report any fixed answer on an
abort. Exact unbiasedness applies to the uncapped statistic only.

## 5. A sharper variance bound

The $O_\epsilon(t^4)$ bound above suffices for polynomial complexity,
but can be reduced to $O_\epsilon(t^2)$ with the same sampler and
to $O_\epsilon(t)$ by changing the distribution of d.

First (4), unrolled against the binomial, gives
$V_{n,h}(y)\ll_\epsilon(1+n)^{-1/2}$. For errors through $n/2$ use
the maximal atom bound and for later errors use their rapid decay.
At a node let $G_l$ be the sum of the child means from length l.
These are independent over l and their sum has expectation $V_{n,h}(y)$.
For $l\le n/2$ one has $G_l\ll_\epsilon(1+n)^{-1/2}$ by the bounded
number of children. For later lengths the expected number of children
is exponentially small in n, and each $G_l$ is bounded. Hence
$$
    \operatorname{Var}\left(\sum_lG_l\right)
        \le \sum_l\mathbb E G_l^2
        \ll_\epsilon (1+n)^{-1/2} V_{n,h}(y)+e^{-c_1 n}
$$
with some $c_1>0$.

For a root of budget b, the expected sum of node means at any
remaining budget n is at most the root mean. Indeed each node mean
counts its expected successful leaves. Each successful leaf has
at most one ancestor at this budget, counting the leaf itself too.
The expected number of nodes at this budget is bounded by §4.
Summing the new variance bound over $0\le n\le b$ thus costs
$O_\epsilon(\sqrt{1+b}\,(1+b)^{-1/2}+1)=O_\epsilon(1)$.
This proves a uniform bound for the second moment of Z.

In (8), more generally take d with probabilities $\pi_d$ and replace
$t+1$ by $1/\pi_d$. The second moment is now bounded by a constant
depending on $\epsilon$ times
$$
          t\sum_{d=0}^t\frac1{\pi_d}
           \sum_{\substack{y\in\mathcal C_t\\2^d\le y<2^{d+1}}}
                                   \frac1y .
$$
By (3) this is $O_\epsilon(t^2)$ for uniform d, and $O_\epsilon(t)$
for $\pi_d=1/((d+1)(d+2))$ through $d<t$, $\pi_t=1/(t+1)$.
The implementation uses the uniform version.

## 6. Finite checks

Run `python3 -B rows.py` here. On all 48 cells with
$3\le t\le14$, $1\le j\le t/2$ it compares direct forward counts,
the deterministic full-depth formula and the **exact** expectation
of all the branching proposals using fractions. There are 38
nonempty cells. A seeded random smoke test is separate. Examples
of the deterministic cutoff and uncapped random modes are

~~~sh
python3 -B rows.py --row 100 50 --depth 10
python3 -B rows.py --row 12 3 --draws 10000 --seed 731
~~~

Small cutoffs and short random runs can be very inaccurate, including
returning zero for a positive row. The examples demonstrate usage.
They give no numerical accuracy certificate.

[T]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/TILT.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
[H]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FIRST.md

