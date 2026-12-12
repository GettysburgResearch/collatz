# The same net crossing at every fixed positive level

**PROPOSED written result.** With the notation and inputs of
[CROSSING](CROSSING.md), for every fixed $H>0$,
$$
        \lim_{n\to\infty,\ 2\mid n}D_n(HR)=\nu(1-d_\infty).         \tag{1}
$$
In particular one may set $H=1$. The sample can include
arbitrarily long initial portions of simple trajectories.
We prove the net effect is independent of H by identifying
the measure at the **next** strict record with that at the
current one, locally away from level zero.

## 1. Strict records at the two small terminals

Use $\beta=11/20$ and the notation $A_y(t,h)$ of
CROSSING §2. On each cell put $v=x/R(t,h)$ and give it
mass $1/x$. Let $\rho_y$ denote the limit of the sum over
grades as $t\to\infty$, on $v>0$. For $y\ge3$ this is
the image of $\Lambda_y/y$ under $U\mapsto yU$.
For every y we have the bounds
$$
        \max(0,y-C_\beta)\le v\le y,\qquad
         \sum_h\frac{\#A_y(t,h)}{R(t,h)}\ll1 .                    \tag{2}
$$
See [INTERVALS (2)](INTERVALS.md) and [MOMENTS §1](MOMENTS.md).
Thus for $y=1,2$ the same limit on $v>0$ is obtained from
the limiting displacement measure in MOMENTS by reflecting
$b=y-v$ and multiplying by $1/v$. We claim no bounded
mass near zero in that case. On compact subintervals of
$(0,\infty)$ the convergence holds for every interval by
atomlessness, which follows from MOMENTS (5).

We also have, for fixed y and fixed j and $h=n/2-q_j(y)$,
on any fixed compact interval I in $(0,\infty)$,
$$
 \sqrt{\pi n/2}\sum_{x\in A_y(n-j,h),\,v\in I}\frac1x
                     \longrightarrow \rho_y(I).                  \tag{3}
$$
Indeed the unweighted normalization $1/R(t,h)$ on any
v-interval has the signed recurrence of
[CELLS (5)](../bit/CELLS.md) even at these two terminals.
The trit error is [INTERVALS (3)](INTERVALS.md), the odd
edge shift costs $O(1/R)$, and the grade deletion has
rapidly decreasing cost by [MOMENTS (4)](MOMENTS.md).
No simplicity or lower bound on U is needed for these
three estimates. The central binomial convolution proof
of CELLS §2 therefore gives (3) first for weights
$1/R$ with the reflected limiting displacement measure.
Multiply by $1/v$ on I by approximating this continuous
factor there with step functions, obtaining (3) as stated.

## 2. The limiting difference across two levels

Write
$$
       L_y=\min\{j\ge1:\beta j-q_j(y)>0\},\qquad
       h_j(y)=j\log2-q_j(y)\log3
$$
with $L_y=\infty$ when the set is empty. For $0<H<K$
define
$$
        f_j(y,v)=\mathbf1_{\{H< v e^{-h_j(y)}\le K\}} .
$$
The difference between the signed crossing tests at H
and K, in the decomposition at the first maximum through
date n, is $f_j-f_{j+1}$. Indeed the scaled homogeneous
coordinate after the suffix of j steps from y is
$v e^{-h_j(y)}$. As in CELLS §1 use all $0\le j<L_y$
through $10n/11$. We now include **every** positive
terminal y, allowing a visit to one or two during the
suffix, and keep the strict cell zero at impossible grades.
The exact first-maximum partition still holds, since its
condition on the suffix is simply $\beta i-q_i(y)\le0$
for $0\le i\le j$.

For fixed y only finitely many of these differences can
matter on the actual or limiting support, independently
of n. This is clear for finite $L_y$, including $L_1=2$
and $L_2=1$. An infinite $L_y$ means an escaping trajectory
or an eventual extra cycle. For $y\ge3$, $v\in[c_*y,y]$.
On escape $v e^{-h_j(y)}$ tends uniformly to infinity
by the product bound along a simple path and $T^j y\to\infty$.
On a periodic tail it tends uniformly to zero. Thus (3)
applies term by term. The limit of the sum at this y is
$$
            \int\left(f_0(y,v)
                   -\mathbf1_{\{L_y<\infty\}} f_{L_y}(y,v)\right)
                                                  \,d\rho_y(v),   \tag{4}
$$
where the last term is defined as zero for $L_y=\infty$.

These limits sum over y. Here are the domination details.
For $y\ge3$ we may use the per-interval error in CELLS (3).
Its proof uses the conditions $r_j(y)\ge j/10$ and
$j\le10n/11$ on the suffix, together with simplicity of
the strict prefix. These hold even if $T^j y\le2$ in
this argument. The sum of the scaled errors is $O(1/y)$.
In the leading terms the Gaussian weights have bounded
variation as in CROSSING §4, giving a total $O(1/y)$ by
summation by parts against $f_j-f_{j+1}$. For
$j<\lfloor\log_2 y\rfloor$ the coordinates in both tests
are at least $c_* y e^{-\nu j}/2$, since
$q_j(y)\ge\beta j$ for $j<L_y$ and the next step loses
at most a factor two. Thus for y above a fixed threshold
depending on K, these early terms vanish. A later term
requires $q_i(y)\ge\beta i$ through $\lfloor\log_2 y\rfloor$.
The reciprocal sum over such y is finite by the binomial
tail argument in CELLS §3.

## 3. Balance at the next strict record

Sum the first integral of (4) over y. It is the limit of
the reciprocal mass of all strict rows at date t on
$v\in(H,K]$. Only boundedly many terminals occur by (2).
For every positive t, take each arrival in these rows and
cut at its **preceding strict record** of the forward score,
allowing the initial position as a record. If w is the
state there, the remaining length is exactly $L_w$.
Conversely any strict arrival at w at date $t-L_w$ extends
to one of the final strict records when $L_w\le t$,
with the interval test $f_{L_w}(w,v)$ on the earlier
coordinate. Its weight $1/x$ is unchanged. Thus the mass
before taking the limit is exactly
$$
       \sum_{w:\,L_w\le t}
        \sum_h\sum_{x\in A_w(t-L_w,h)}
                       \frac{f_{L_w}(w,x/R(t-L_w,h))}{x}.
$$
Each w with finite $L_w$ gives the second integral in
(4) in the limit. For domination, each $w\ge3$ contributes
$O(1/w)$ by (2) and $v\ge c_*w$. If $L_w\le\lfloor\log_2 w\rfloor$
the test implies $c_*w e^{-\nu(L_w-1)}/2\le K$, so w is bounded.
For larger $L_w$ the binary period argument again gives
a finite reciprocal sum. The two remaining values $w=1,2$
use intervals bounded away from zero. This proves equality
of the two sums in (4).

It follows that $D_n(HR)-D_n(KR)\to0$ for every fixed
$0<H<K$. Take the reference level $e^{-20}$ in
[CROSSING (3)](CROSSING.md). This proves (1).
