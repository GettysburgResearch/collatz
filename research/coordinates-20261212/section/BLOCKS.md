# Repeated words with a changing center and a nearly linear clock

**PROPOSED elementary theorem.** This extends the integer
sampling argument of [SAMPLES](../horizon/SAMPLES.md) from
extra halvings to arbitrary powers of arbitrary words when
the cumulative parity count stays within a power error of a
line. Different periods are allowed to have different slopes.
The linear approximation is to the **total clock**, not to
the state. No external Diophantine estimate is used.

Use $X_t=T^t x$ from a fixed positive x, and let $Q_t$
count odd departures strictly before t. All logs are to base
two. Fix $0\le\beta,\theta<1$. Suppose $X_0,\ldots,X_N$
are distinct, and at this N there is an $\alpha\in[0,1]$ with
$$
          \max_{0\le t\le N}|Q_t-\alpha t|\le N^\beta .            \tag{1}
$$
Then every parsing of the N bits into powers
$w_1^{r_1}\cdots w_k^{r_k}$, with nonempty binary words
$|w_i|\le N^\theta$ and integers $r_i\ge1$, satisfies
$$
                      k\gg_{\beta,\theta}(\log N)^2.             \tag{2}
$$
The onset may depend on x. Neither the line nor the dictionary
needs to be fixed in advance. For example, if all the words
have the same fraction of ones, (1) holds with $\beta=\theta$
by stopping within one copy. Even variation in that fraction
by $O(N^{-c})$ for any fixed $c>0$ is allowed after increasing
$\beta$ within $(0,1)$. The bound in [RUNS](RUNS.md) applies
without (1), at a smaller order.

## 1. Separating small drift

Write $\gamma=\log 3$, $\delta=\alpha\gamma-1$ and
$\epsilon=(1-\max(\beta,\theta))/16$. By multiplying the
shortcut equations, uniformly at $0\le t\le N$,
$$
                  \log X_t=\delta t+O_x(N^\beta+\log N).         \tag{3}
$$
Indeed each odd departure adds $\log(1+1/(3X_i))$ to the
log multiplier. Distinctness bounds their sum by a harmonic
sum.

For a single power of length b and period p beginning at t,
let $c=C/(2^p-3^q)$ be the rational fixed point of its
first copy, with q ones. Here $0\le C\le3^p$, by comparison
at zero with p odd steps. Then
$$
                 2^b(X_{t+b}-c)=3^{bq/p}(X_t-c).
$$
After clearing the odd denominator, the nonzero integer
$(2^p-3^q)(X_t-c)$ is divisible by $2^b$. It is nonzero
by distinctness. Thus $b\le\gamma p+\log(X_t+1)$.
If $\delta\le N^{-\epsilon}$ this gives
$k\gg N^\epsilon$, proving (2) in that range.

## 2. Where to sample

Assume $\delta>N^{-\epsilon}$. Take any
$l=2^{20j}$ in $[N^{1-\epsilon},N]$, put $s=l/2^{20}$
and $G=\delta l$. We claim there are more than
$(\epsilon/6)\log N$ pieces intersecting $[s,l)$.
Suppose instead there are at most this many. Keep the
original periods for partial pieces at the ends, rotating
the starting phase if necessary. Let P be the sum of the
kept periods, so $P\ll N^\theta\log N$.

Mark each date t of a transition from the current piece to
a different piece at date $t+1$, within this interval. For
the last bit continue its prescribed period by one step when
assigning the terminal center. For all marked offsets $u=t-s$
we can find a common integer L satisfying
$$
          \tfrac12 N^{1-4\epsilon}\le L\le lN^{-2\epsilon},
                  \qquad \|u/L\|\le1/32.                         \tag{4}
$$
In fact apply the box argument of SAMPLES to the numbers
$N^{2\epsilon}u/l$ with 64 bins per coordinate. The common
multiplier r can be taken between one and $N^\epsilon$.
Take $L=\lfloor l/(rN^{2\epsilon})\rfloor$.
The rounding costs at most $N/L^2=o(1)$, proving (4).
In particular $L=o(G)$ and $P+N^\beta+N/L=o(L)$.

Put $h_0=\lceil L/32\rceil$, $w=2h_0+1$, and take boundaries
$$
       b_j=s+L-h_0+jL\qquad (0\le j\le J),
       \qquad J=\lfloor(l-b_0)/L\rfloor .
$$
Every marked date in a complete block has offset less than w.
This follows by (4), since the preceding and following
multiples of L are the only possible nearest multiples.

## 3. The sampled equation

Within each power use at each t the fixed point of its
period **rotated to begin at t**. Advancing one step of the
affine map takes the center to the next rotation's center,
by composition and uniqueness of that fixed point. Take D
the product of absolute denominators $|2^p-3^q|$ of the kept
pieces. Then $1\le D\le3^P$ and the scaled centers $C_t$ are
integers of absolute value at most $3^P$. For
$W_t=DX_t-C_t$ we have exactly
$$
            2 W_{t+1}=3^{Q_{t+1}-Q_t}W_t+2e_t,\qquad
                       |e_t|\le 2\cdot3^P,
$$
where $e_t$ is the continued scaled center minus the actual
one. It vanishes outside the marked dates.

Set $a=\lfloor\alpha L\rfloor$, $H=\lceil2N^\beta+N/L+2\rceil$
and
$$
 t_j=ja+H+Q_{b_0}-Q_{b_j},\qquad
 Z_j=3^{t_j}W_{b_j},\qquad h=\lfloor a-L/12\rfloor.
$$
Here $0\le t_j\le2H$ by (1), and $0<h\le a$. On block j let
$U=(j+1)a+H+Q_{b_0}$. Unrolling gives
$$
  2^L Z_{j+1}=3^a Z_j+
      \sum_{0\le i<w} 2^{i+1}3^{U-Q_{b_j+i+1}} e_{b_j+i}.       \tag{5}
$$
For $i<w$, the exponent of three is between
$a-w$ and $a+2H$, since $U=a+t_j+Q_{b_j}$. In particular
it is at least h. Thus $3^h$ divides every $Z_j$ for $j\ge1$
by coprimality. The integers $y_j=Z_j/3^h$ for $1\le j\le J$
satisfy
$$
      |2^L y_{j+1}-3^a y_j|\le M=\lfloor2^{0.21 L}\rfloor.
$$
Indeed after division the sum in (5) is bounded by
$2^{w+2}3^{L/12+1+2H+P}$, and
$1/16+\gamma/12<0.21$.

## 4. A short relation cannot persist

Apply [SAMPLES §1](../horizon/SAMPLES.md) starting with $y_1$.
Take
$$
 A=3^a,\qquad B=2^L,\qquad R=2^{\lfloor3L/4\rfloor},\qquad
 d=\lfloor G/(100L)\rfloor,\qquad m=J-d .
$$
We have $A>B$ eventually because $\delta L\to\infty$.
Also $d\to\infty$, $dRM<B$ and $m\ge1$. For
$Y=\max_{1\le j\le d}|y_j|$, using (3) and
$H+P+N^\beta=o(L)$,
$$
 \log(1+Y)\le 2^{-20}G+\tfrac35 dL+O(L)+o(G)
                          <0.62 dL
$$
eventually, since $\delta\le\gamma-1<3/5$. This gives
$R^d>2dRY+1$. Hence
$$
                   |y_{1+m}|\le d^2RM A^d<2^{0.03G}
$$
for large N. But $b_{1+m}\ge l-(d+1)L$. Equation (3) yields
$\log X_{b_{1+m}}\ge0.98G$ eventually, so
$|DX_{b_{1+m}}-C_{b_{1+m}}|\ge X_{b_{1+m}}/2$.
As $h\le L=o(G)$, this contradicts the upper bound.
All errors are uniform over the indicated l and $\alpha$.

Summing the claim over these disjoint intervals counts each
original piece once plus at most one extra piece per cut.
There are $\gg_\epsilon\log N$ intervals, proving (2).

[Blocks.lean](Blocks.lean) checks the change of center,
the finite expansion (5), the divisibility and the recurrence
after division. The sampling choices and asymptotic estimates
are written arguments.
