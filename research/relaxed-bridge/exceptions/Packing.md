# From Fourier row length to the number of errors

**Explore · PROPOSED.** This adapts the independent shifted rows
argument of [Cheng, Fang, Ma and Zhang, Lemma 8.1][cfmz]. In the
ternary problem every path with specified start is one of finitely
many branches. We use [Errors §4](Errors.md) and the uniform
length estimate [Blocks (5)](Blocks.md).

## 1. Target

Use the paths and notation of Blocks and Errors, with ordinary
centered representatives $\vartheta=1/2$ unless indicated otherwise.
Write $S(z)=\sum_{j=1}^n F(z_j)$ and keep $z_0$ fixed. For every
$t>0$ there is a constant $C_t$ uniform in $z_0,n,k$ such that
$$
       \sum_{\text{paths with }k\text{ nonzero errors}}
                            e^{-S(z)}\le C_t e^{tk}.              \tag{1}
$$
The needed properties of $F$ are twice continuous differentiability,
period one, $F\ge0$, $F(0)=0$ and the length estimate (5).

For an arbitrary probability on those paths let $H_0$ be the
entropy of the error sequence. The sequence determines the path
because the start is fixed. By (5) and relative entropy against
the normalized weights of all paths, for every $\xi>0$,
$$
                 H_0\le \mathbb E S(z)+\xi n+\log C_\xi .         \tag{2}
$$
This also works for arbitrary $k$ mixed together and at any
threshold. For (1) it suffices to replace $\xi n+\log C_\xi$
by $tk+O_t(1)$, since one can then choose probability proportional
to $e^{-S}$ on the indicated paths.

By Errors the bound $H_0=O(k)$ already suffices for bounded $k$.
On sequences with $k\to\infty$ and $k/n$ bounded below, (2)
gives $\limsup (H_0-\mathbb E S)/k\le0$ by letting $\xi\downarrow0$.
It remains to prove this limsup bound when $k\to\infty$ and
$k/n\to0$. The three regimes suffice by subsequence selection.

## 2. Representatives for adding paths

Fix a small $\delta>0$. Use one common threshold
$\vartheta\in[1/2,B]$ with $B$ as in Errors. If $e_j=0$ under the
original convention then $|z_j|\le1/(2\beta)$, leaving a fixed
positive distance from every such cut modulo one, since
$1-B-1/(2\beta)>0$. Thus at most $k+1$ of the $n+1$ lifted values
can change. A changed $z_j$ with $j<n$ already had $e_j\ne0$,
so the new error count $k'$ is at most $2k+1$. By averaging
$\vartheta$ choose a cut such that
$$
  \mathbb E\#\{1\le j\le n:\operatorname{dist}(z_j,\vartheta+\mathbb Z)
                     \le\delta^2\}\le C\delta^2(k+1).            \tag{3}
$$
Indeed only $k+1$ positions can qualify for sufficiently small
$\delta$ and each excludes at most $2\delta^2$ of threshold length.

Use this cut from now on, denoting the new lifts and errors again
by $z_j,e_j$. The full entropy is unchanged by the bijective
recoding. Its conditional value $H'$ given $k'$ satisfies
$$
              H_0-\log(2k+2)\le H'\le H_0=O(k).                 \tag{4}
$$
We will also use the following estimates for $0<\epsilon<1/2$.
For every path,
$$
 \sum_{j=1}^n |z_j|\le C(k+1),\qquad
 \sum_{j:\,|z_j|\le\epsilon}|z_j|\le C\epsilon(k+1),\qquad
 \#\{j:|z_j|>\epsilon\}\le C(k+1)\log(1/\epsilon).
$$
Split into at most $k'+1$ strings along which $z_{j+1}=\beta z_j$,
and sum each geometric string backward.

## 3. Independent rows with random starts

Take $m=\lfloor\delta n/k\rfloor$. Each of the $m$ rows has its
own uniform offset $U_i\in\{0,\ldots,n-1\}$ and two independent
paths with the given distribution. All choices are independent.
At global step $0\le v<n$, row $i$ uses local step
$j_i=(v+U_i)\bmod n$. It uses the first path before the index
wraps and the second thereafter. The destination of this step
always uses the same copy as its source, including on the last
step before a wrap. Put
$$
          W_v=\sum_i e_{i,j_i},\qquad
          s_v=\sum_i z_{i,j_i+1}.
$$
Let $s_v=y_v+c_v$ with $y_v\in[\vartheta-1,\vartheta)$ and
$c_v\in\mathbb Z$.

Fix the offsets temporarily and cut $[0,n)$ at every wrap.
There are at most $m+1$ intervals. For each interval $[a,b)$
let $\mathcal P_a$ consist of the counts $k'$ and all past
local errors before global step $a$ in the copies used on the
interval. For a copy starting partway through its local path this
includes its unused initial portion. Let $\mathcal E$ denote the
offset average of the sum, over these intervals, of the entropies
of $(W_a,\ldots,W_{b-1})$ conditioned on $\mathcal P_a$ at the
fixed offsets.

**Lower bound.** Use the chain rule in each interval, conditioning
further at each step on the complete local pasts through the
preceding step. These pasts determine all preceding sums on the
interval. The current errors are conditionally independent.
If exactly one row has depth at most $R$, the entropy of the sum
is at least that row's conditional entropy, by also giving the
other errors.

At a fixed time each other row independently has probability at
most $(R+1)(2k+2)/n$ of such a shallow step, by the uniform offset
and Errors §1. The fraction of each row's expected shallow
contribution lost by requiring uniqueness is at most
$C(R+1)\delta$. The suffix of the first copy and prefix of the
second use every local step once with its full conditioning.
Therefore by (4) and Errors (6), for fixed $R$,
$$
        \mathcal E\ge mH'-Cm(k+1)
                             (\sigma(R)+(R+1)\delta).             \tag{5}
$$

**Upper bound.** On each interval the summed path modulo one
satisfies the same relation $P y_v=Qy_{v-1}\pmod1$,
using as starting point at $v=a$ the sum of the source lifts
modulo one, known from $\mathcal P_a$. The starting integer carry
is also known. Given the path of destinations and the carries
$(c_a,\ldots,c_{b-1})$, the sums $W_v$ are recovered by the
definition of an error. Apply (2) to this path conditionally,
and use the entropy chain rule, bounding each carry entropy by
its unconditional value. Averaging offsets gives
$$
    \mathcal E\le\sum_{v=0}^{n-1}
                \big(\mathbb E F(s_v)+H(c_v)\big)
                       +\xi n+(m+1)\log C_\xi .                 \tag{6}
$$
Each interval uses its own start. No agreement of the summed
paths at a wrap is needed.

## 4. Controlling both terms in (6)

At each fixed $v$ the real summands in $s_v$ are independent with
the law of a uniformly selected destination among $1,\ldots,n$.
Since $F(0)=0$, integrating $F''$ over a rectangle gives
$$
        |F(x+y)-F(x)-F(y)|\le \|F''\|_\infty |x||y| .
$$
By §2 each summand has expected absolute value $O((k+1)/n)$.
Adding one summand at a time therefore gives
$$
              \sum_v\mathbb E F(s_v)
                       \le m\mathbb E S(z)+O(n\delta^2).         \tag{7}
$$

Call a summand large if its absolute value exceeds $\delta^4$.
Let $J$ count the large ones, $T$ sum the absolute values of the
others and $V$ count summands within $\delta^2$ of a cut.
The geometric estimates and (3) give
$$
      \mathbb E J=O(\delta\log(1/\delta)),\qquad
      \mathbb E T=O(\delta^5),\qquad
      \mathbb E V=O(\delta^3).
$$
Whenever $J\le1$, $T<\delta^2$ and $V=0$ the carry vanishes.
For any real $s$ represented by $y+c$ as above one has
$(1-B)|c|\le |s|$. Hence
$$
  (1-B)|c_v|\le J\mathbf1_{J\ge2}+T+V+\mathbf1_{T\ge\delta^2}.
$$
Using independence to bound $\mathbb E J(J-1)$ and Markov's
inequality for $T$ gives
$\mathbb E |c_v|=O(\delta^2\log^2(1/\delta))$.
Compare the carry probabilities with the normalized weights
$\delta^{2|c|}$ on the integers. This yields
$$
                         H(c_v)=O(\delta^2\log^3(1/\delta)).     \tag{8}
$$

Combining (4)–(8), dividing by $mk$ and using $mk/n\to\delta$,
$$
 \limsup \frac{H_0-\mathbb E S}{k}
  \le C(\sigma(R)+(R+1)\delta+\delta\log^3(1/\delta))+\xi/\delta .
$$
The constants in the terms that survive this limit are independent
of $R,\delta,\xi$. First let $\xi\downarrow0$, then
$\delta\downarrow0$, then $R\to\infty$. This proves the remaining
limsup bound and hence (1).

[cfmz]: https://arxiv.org/html/2612.33422v1
