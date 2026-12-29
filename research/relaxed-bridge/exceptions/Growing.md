# The sharp grade gain for a growing sparse budget

**Explore · PROPOSED.** We use [Window §§2–4](Window.md),
[Layers §§1–3](Layers.md) and the auxiliary Brownian calculation
[Brownian](Brownian.md). No late trajectory estimate is needed.
The uniform block inequality in §§2–4 is important here. Taking
a growing number of Brownian paths in a fixed-dimensional limit
alone would not prove the result.

## 1. Statement

Take $h$ fair bits. Through division $h$ allow **all** schedules
of at most $K$ violations, counting every multiplication in the grade.
Use $P_K^+,P_K^-$ for the largest and smallest possible final grades.
If $K\to\infty$ and $K=o(h)$, then
$$
 \boxed{\displaystyle
       \frac{P_K^+-h/2}{\sqrt{hK}}\longrightarrow 1,\qquad
       \frac{h/2-P_K^-}{\sqrt{hK}}\longrightarrow 1}               \tag{1}
$$
in probability and in every fixed finite $L^p$. The same holds
with at most one violation per division.

The attainable side of each limit is short. Fix $k\ge1$ and use
$b=\lfloor K/k\rfloor$ blocks of length $u=\lfloor h/b\rfloor$.
In each block choose the best grade in the desired direction using
at most $k$ violations in that block, and use ordinary steps for the
remainder. The choices can use only the bits through each successive
block end. The next block starts with a fresh fair tape by the odd
unread slope. The centered improvements therefore have the same
conditional mean $\sqrt u(\mu_k+o(1))$ with $\mu_k$ as in Brownian (1),
and conditional variance $O_k(u)$, by Layers (2). Signs are oriented
so an improvement is positive. The remainder has length less than
$b=o(\sqrt{hK})$. Summing gives a normalized gain converging in
probability to $\mu_k/\sqrt k$. Let $k\to\infty$ and apply Brownian
(1). This argument already works with at most one edit per division.

We prove the reverse bound allowing every schedule. The obstacle is
that an optimizing path may know all the digits before making any
of its choices. It can arrive in a block with a carefully selected
incoming state and it can concentrate its budget in a few blocks.

## 2. A bound for propagating one grade cell

Work from a given prefix. Keep distinct labels of states and
grades as in Window (3), with nonnegative additive residual $B_i$
and cost $M=\sum_i(1+\sqrt{B_i})$. We require the entering labels
to have the common linear prediction of Window (3) for a single
launch variable, hence the same fractional coordinate at each grade.
The unread bits are fresh. Fix a block length $u$, set
$W=\lceil\sqrt u\rceil$ and put
$$
            V(M)=(1+M/W)^{A/W}                                    \tag{2}
$$
for a large fixed constant $A$. Allow a budget of $k\ge0$ in this
block. The entering labels are in one grade cell $[p_0,p_0+W)$.
Let $M'$ be the cost of the union at the end and define
$$
         S=\max_{\text{final labels}}\,
               \sigma(p-p_0-u/2)/W, \qquad \sigma\in\{1,-1\}.
$$
Here $S$ is signed, and $p$ denotes a final grade. The numbers $p_0$
can be real. There are constants $\theta>0,A,C$ independent of the
block such that for either sign,
$$
 \begin{aligned}
   \log\frac{\mathbb E[e^{\theta S}V(M')]}{V(M)}
            &\le C(1+\sqrt k+k/W),                                  \tag{3}\\
   \limsup_{u\to\infty}\ \sup_{\rm inputs}
   \log\frac{\mathbb E[e^{\theta S}V(M')]}{V(M)}
            &\le C+\theta\sqrt k
                        &&\text{for every fixed }k.                 \tag{4}
 \end{aligned}
$$
The constant $C$ in (4) does not grow with the fixed $k$. These are
conditional estimates, uniform over all nonempty entering lists.
The small power $A/W$ allows large residuals to be charged for the
time needed to make them harmless. A cost linear in $M$ at the block
boundaries would overcharge edits near each right endpoint.

For any $0\le r\le u$ let $M_r$ denote the propagated cost using up
to $k$ edits. Window (5) with zero exponential parameter and least
cost weights gives for absolute $c>0,C_0>0$,
$$
         \mathbb E M_r\le e^{C_0(k+1)}
                       (e^{-cr}M+W+r+2k).                         \tag{5}
$$
Indeed the span is at most $W+r+2k$, since each parity adds zero
or one and all edits add at most $2k$. Removing the weights costs
only an exponential in $k$. Put $m=\log(1+M/W)$. For large $u$
we have $2A/W\le1$. Cauchy–Schwarz, Jensen and (5) at $u$ yield
$$
 \log\frac{\mathbb E[e^{\theta S}V(M')]}{V(M)}
  \le \tfrac12\log\mathbb E e^{2\theta S}
         + C_A\frac{k+\log(2+u)}{W}
         - \frac{A}{W}\min(m,cu).                                  \tag{6}
$$
Here $\log(1+\mathbb E M'/W)\le C'(k+\log(2+u))+(m-cu)_+$.
Bounded $u$ in (3) can be handled directly: no more than
$\binom{u+k}k$ paths per incoming label, each with
$1+\sqrt{B'}\le e^{C(u+k)}(1+\sqrt B)$ by Window §2.
Also $S\le1+(u/2+2k)/W$ deterministically.

## 3. Large budgets or large entering costs

Choose $\theta$ sufficiently small compared with the constant
exponential parameter of Window (6),(8). For $m\ge cu$ or $k>u$
the deterministic bound on $S$ in §2 suffices in (6), taking $A$
large. In fact for $m\ge cu$ and bounded $k$ the right hand side
then goes to minus infinity. Suppose $m<cu$ and $k\le u$.
Use $r=\lceil m/c\rceil\le u$. Then
$\mathbb E M_r\le C e^{Ck}(W+r+2k)$ by (5). We claim
$$
        \log\mathbb E e^{2\theta S}
              \le C_1(1+\sqrt k)+C_1(r+k)/W                         \tag{7}
$$
with $C_1$ independent of $A$.

Put $j=\max(1,k)$, $l=\lceil u/j\rceil$, $w=\lceil\sqrt l\rceil$.
Split the labels after $r$ steps into cells of width $w$. From each
occupied cell allow a fresh $k$ edits in $j$ blocks of length $l$.
This extends the remaining interval by at most $r+j$ divisions,
so every true path extends ordinarily to the new end with centered
change in the extension at most $(r+j)/2$ in absolute value.
For a cell let $R$ be the maximal absolute final deviation from
its own left endpoint plus $jl/2$, in units of $w$.
Conditional on its labels the composition estimate of Window §4 gives
$$
             \mathbb E e^{\theta_0 R}
                   \le e^{Cj}(1+M_{\rm cell}/w) .
$$
Indeed apply Window (8) including a charge of $w$ per occupied
final cell, and sum over the allocations. The total length here
is exactly $jl$, so no later erasure estimate is involved.
For $R_*$ the maximum over the cells, summing and using the bound
on $M_r$ gives
$$
           \mathbb E e^{\theta_0 R_*}
                  \le e^{C'j}\big(1+(W+r+2k)/w\big).
$$
The initial span after $r$ steps bounds the cell count, and
$S\le C(1+(r+j)/W)+(w/W)R_*$ by the extension and the maximum
possible movement in the first $r$ steps. Jensen at power
$2\theta w/(\theta_0 W)\le1$ proves (7) using $w/W\le C/\sqrt j$
and $\log(1+x)\le x$ for the last factor.

Fix $A$ large enough that the negative term of (6) absorbs the
$r/W$ term in (7) with room to spare, and also the deterministic
$u/(2W)$ term when $m\ge cu$. This proves (3). Moreover for each
fixed $k$, whenever $m/W\to\infty$, the left side of (6) tends
to minus infinity. It remains to get the sharp coefficient in
(4) when $m/W$ stays bounded.

## 4. A fixed budget with many entering labels

We first record a consequence of the comparison proof of Layers §3.
Take intervals of length $v\to\infty$, a fixed budget $k$, and
arbitrary entering labels in a grade range of width at most
$D\sqrt v$, with cost at most $D\sqrt v$. Let $b$ be an upper
bound for all entering grades in the plus case, a lower bound in
the minus case, within $O_D(\sqrt v)$ of the range. Then
$$
   \limsup_{v\to\infty}
     \mathbb E\exp\!\left(t\max_{\rm final}
            \sigma (p-b-v/2)/\sqrt v\right)\le\mathbb E e^{tY_k}
                                                                    \tag{8}
$$
for any sufficiently small fixed $t>0$ with an absolute upper
cutoff. Here $Y_k=Y_k^+(1)$ and $D$ may be any fixed number.

We justify the change from a single input to a whole family.
For $J$ equal intervals use the movement estimate in Layers (4)
with a constant depending also on $D$. At each left endpoint the
expected span and cost remain $O_{D,k}(\sqrt v)$ by applying
Window (6),(8) to the preceding portion, splitting the initial
range into cells on the scale of that portion. More explicitly
if the portion has length $s\ge1$, sum the right sides of (8) of
Window at width $\lceil\sqrt s\rceil$ to get
$O_k(D\sqrt v+\sqrt s)$ for its cost. For the span, the expected
maximum centered displacement is at most
$C_k\sqrt s(1+\log(1+D\sqrt{v/s}))$ by the summed exponential
bounds and Jensen. Both estimates also hold at the initial date
with the given entering bounds. Thus the union argument of Layers
§3 applies. The common prediction and the cost bound give a
polynomial family of polynomial residuals, and the ordinary
near-order and clock comparisons remain valid on fresh digits.

For the artificial comparison of Layers §3 add a level zero
barrier. At the first right endpoint $a$ put it at
$b+a/2+\sigma\delta\sqrt v$ rounded outward, then inflate it
outward by $\lceil\mu\sqrt v\rceil$ at each remaining grid reset.
Set the higher barriers recursively as there. For the lower case
the first proposed grade is positive for large $v$ at fixed $J$
since $b\ge-O_D(\sqrt v)$. The first movement bound separates this
barrier from all cost-zero continuations. The order induction then
applies to those continuations too. At a reset the other levels
bound edited paths by the same argument as in Layers §3.
The artificial level zero has ordinary increments except for the
vanishing initial interval and vanishing total scaled inflation.
Consequently in the iterated limit the terminal barrier in units
of (8) has law $Y_k$, including the minus sign by symmetry. This
gives stochastic upper domination in the limit. Uniform exponential
integrability at twice the parameter follows from Window (6) on
the whole interval with the bounded number of entering cells.
This proves (8), uniformly by the argument for arbitrary sequences
of inputs. It holds also for parameters tending to an interior
value of the indicated range.

Now fix $k$ and pass to a sequence with $m/W\to a<\infty$.
Take $r=\lceil m/c\rceil$, so $r/W\to a/c$, and put $v=u-r$.
By (5) the expected cost at $r$ is $O_{k,a,c}(W)$ and the span
is deterministically $O_{k,a,c}(W)$. The bound (7) holds also
with $2\theta$ in place of $\theta$ on choosing $\theta$ small.
Hence by Cauchy–Schwarz the contribution to $\mathbb E e^{2\theta S}$
when $M_r>D W$ tends uniformly to zero as $D\to\infty$.
On the other prefixes allow $k$ fresh edits and apply (8)
conditionally. Use the grade bound
$b=p_0+W+r+2k$ for the plus sign and $b=p_0$ for the minus sign.
Since $\sqrt v/W\to1$, we get
$$
     \limsup\tfrac12\log\mathbb E e^{2\theta S}
      \le \theta(1+a/(2c))+\tfrac12\log\mathbb E e^{2\theta Y_k}
      \le \theta(1+a/(2c))+\theta\sqrt k+C'\theta^2
$$
by Brownian (1). In (6) the limiting negative term is $-Aa$.
Taking $A>\theta/(2c)$ as well proves (4).

## 5. Allocating an unknown budget

Fix a large integer $k_0$. Take $b=\lceil K/k_0\rceil$ blocks of
length $u=\lceil h/b\rceil$ and first consider the extended horizon
$H=bu$. Here $u\to\infty$ since $K=o(h)$. At block endpoints of
date $t$, split grades into cells of width $W$ with left endpoints
$aW$, $a\in\mathbb Z$. Sum
$$
          \exp(\theta\sigma(aW-t/2)/W)\,V(M_{\rm cell})
$$
over occupied cells. For one block started in one cell, the sum
of outgoing weights divided by the incoming weight is at most
$$
            C_\theta e^{\theta S} V(M')/V(M).
$$
Indeed bound each outgoing cost by the total, and sum a geometric
series from the extreme occupied cell. For several incoming cells
one can sum their separate bounds: costs for the same output cell
combine subadditively by (2) for large $u$.

Fix a large integer $L$ after $k_0$. For a deterministic allocation
$k_1,\ldots,k_b$ of block budgets with sum at most $K$, iterate
(3),(4). For $k_i\le L$ use (4) with a further additive one for
all large $u$, simultaneously over that finite list. For the other
blocks use (3). The expected final sum has logarithm at most
$$
        C b+\theta\sqrt{bK}+ C K/\sqrt L+C K/W .
$$
Indeed $\sum_i\sqrt{k_i}\le\sqrt{bK}$, and the heavy blocks contribute
at most $K/\sqrt L$ to that sum. All constants are independent of
$k_0,L$. There are $\binom{K+b}b\le(e(1+K/b))^b$ allocations.
A true path to $h$ can be extended ordinarily to $H$, changing its
centered score by at most $b/2$. Thus if some path has signed centered
score exceeding $(1+\epsilon)\sqrt{hK}$, at least one allocation
has a cell of weight at least
$$
           \exp\!\left(\theta((1+\epsilon)\sqrt{hK}-b/2)/W
                     -\theta\right).
$$
Since $\sqrt{hK}/W\sim\sqrt{bK}$, Markov and the union bound give
probability tending to zero. In detail, $b(1+\log(1+K/b))/\sqrt{bK}$
can be made arbitrarily small by choosing $k_0$ large, then
$K/\sqrt{LbK}$ by choosing $L$ large, then $K/(W\sqrt{bK})$
vanishes. This proves (1) in probability.

For the moment assertion Window §4, before erasure, gives an
exponential tail past a large constant on the normalized scale.
Indeed use its $K$ blocks of length $\lceil h/K\rceil$ and cell
width $w=\lceil\sqrt{\lceil h/K\rceil}\rceil$. Its expected final
weight bound is $w e^{CK}$. The extension costs at most $K$ in
centered score, and $\sqrt{hK}/w\asymp K$. Including the cell
charge gives tail $C e^{CK-cKz}$ at normalized distance $z$
in absolute value. This proves uniform integrability for every
fixed moment.

This is an optimized finite-tape statement. The proof uses fresh
digits only inside the blocks under the original sampling law. In
particular the block estimates were summed before selecting the
successful allocation.
