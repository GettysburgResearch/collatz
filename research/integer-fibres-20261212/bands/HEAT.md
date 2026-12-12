# Quantitative entrance laws with infinitely many exceptional edges

**PROPOSED written theorem.** Write $T(2n)=n$, $T(2n+1)=3n+2$.
Logs are binary. Take **any** set $D$ of positive integers. From a
positive integer n record the first state $y\in D$ reached at any
date $s\ge0$, and the odd count q before reaching it. Use a single
symbol $\partial$ for no visit. Let $\mu_{X,m}$ be the law for
uniform integers $1\le n<X$ of
$$
              (y,s\bmod m,q\bmod m)\quad\text{or}\quad\partial .
$$

Fix $0<\alpha<1$, $\delta>0$ and $C>0$. Suppose at cutoff X that
$$
     |D\cap[1,Y]|\le C Y(\log Y)^{-2-\delta}
                     \qquad\text{for all }Y\ge X^{1-\alpha}.       \tag{1}
$$
Then D has a limiting first entrance law $\pi_D$ on
$D\cup\{\partial\}$ with no clocks. Write $\pi_D^{(m)}$ for the
law replacing each y by y and a uniform pair modulo m, leaving
$\partial$ unchanged. For every $\epsilon>0$ and $t=\log X$,
$$
 \boxed{\quad
   \|\mu_{X,m}-\pi_D^{(m)}\|_1
      \ll_{\alpha,\delta,C,\epsilon}
         m^{3/2}t^{-1/4+\epsilon}+t^{-\delta/2+\epsilon} .
 \quad}                                                         \tag{2}
$$
This uses the sum norm, twice total variation distance.
The estimate is uniform in D and $m\ge1$. D can change with X.
For each D the law in (2) uses its own limit at infinity. For
$[X,X+H)$ with $1\le H\le X$ multiply the bound by $O(X/H)$ by
subtraction. No uniform lower bound on a hit probability is needed.
The law includes the exact landing integer, even for infinite D.

Examples with arbitrary fixed $\delta$ in (1) include

* any set of $\le X^{1-\beta}$ targets, for fixed $0<\beta<1$,
  **without a height bound**,
* every subset of the union of $\le X^c$ prescribed full forward
  trajectories, for fixed $0<c<1/40$.

In particular in the second example one may record the first
common state with any of the reference orbits. For the two examples
(2) tends to zero for $m\le t^{1/6-\eta}$, $\eta>0$, on fixed
proportional intervals. These are unconditional assertions about
the actual integers given the written inputs in §§1–2.

More generally take a countable set E and two commuting permutations
U and W of E with $U^m=W^m=I$. For any labels $z_n\in E$ satisfying
$$
               z_n= U W^{n\bmod 2} z_{Tn}\qquad(n\notin D),          \tag{3}
$$
their empirical law on $[1,X)$ has a limit invariant under U and W
and satisfies the same bound (2) to that limit. On the first
entrance labels U increments the raw time and W increments the
odd count. Both fix $\partial$. Taking $m=1$ in (3) gives the
rate $O_\epsilon(t^{-1/4+\epsilon})$ for any component labels
and also for any fixed finite set of defects.

### Relation to earlier work

[PR 215, smooth source clock groups](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/escape/phase5/SMOOTH_SOURCE_CLOCK_GROUPS.md)
gives rapid convergence on smooth tests for exact component
clocks in a growing range.
[Critical clock moduli](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/mass/CRITICAL_CLOCK_MODULI.md)
already gives the $1/6-\eta$ range for component quotients and
fixed first-hit targets, using a marked row kernel.
[Joint entrance grades](https://github.com/GettysburgResearch/collatz/blob/1f0f496fbea37792439feada6106eaaff596bcd1/research/ayh-resource-reset-20261124/joint-renewal/JOINT_ENTRANCE_GRADES.md)
uses near-equal dilations to treat two starts and varying entrance
sets below a floor, preserving the actual ungraded marginal.

Our objectives here are a **uniform error to the limiting law**
on sharp intervals, infinite sparse defect sets and a direct proof
by high order finite differences. The scalar dilation recurrence is
prior work. See [PR 223, block variance flux (2)](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/analysis/BLOCK_VARIANCE_FLUX.md)
and [PR 230, SPECTRUM (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md).
For fixed finite defects,
[PR 230, INTERFACE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
goes further on individual adjacent changes, down to their exact
leading constants. We make no improvement claim on those constants.

## 1. The equation including a sparse exceptional set

We treat (3). Use U and W also for the induced isometries of
$\ell^1(E)$. Put $f(n)=\delta_{z_n}$, set $f(0)$ to any fixed
probability and write
$$
 M(u)=2^{-u}\int_0^{2^u} f(\lfloor x\rfloor)\,dx,\qquad
                 \gamma=\log 3,\qquad b=\gamma-1 .
$$
This function is uniformly Lipschitz in sum norm and has norm one.
All errors in the proof are in this norm unless scalar.

We claim that for each small $\eta>0$, uniformly for all
$u\ge(1-\alpha/2)t$,
$$
 M(u+1)=\tfrac12 U M(u)+\tfrac12 UW M(u+\gamma)
                           +O_\eta(u^{-1-\delta/2+\eta}).            \tag{4}
$$
Constants may depend on the fixed parameters in (1). Splitting
into evens and odds, applying (3) once costs
$O(u^{-2-\delta}+2^{-u})$ by (1), including endpoint costs.
The odd class requires replacing the average of f over integers
$2\bmod 3$ below $3\cdot2^u$ by its full average.

Use the proposed written [PR 233, SLIDING (1)](https://github.com/GettysburgResearch/collatz/blob/ef5c4e28af626575140b173f7e19c2c90a67e10d/research/coordinates-20261212/backward/SLIDING.md)
only at modulus three, date $h=\lfloor u^{\eta/4}\rfloor$ and on
the interval $[1,Z)$, $Z=3\cdot2^u$. We can take $0<\eta<1$.
For uniform input n and for the class $2\bmod 3$ there,
the laws of $(T^h n,Q_h(n))$ differ in sum norm by
$O_{\eta,A}(u^{-A})$ for every fixed A. Here $Q_h$ counts the
odd departures. This applies to $U^hW^{Q_h(n)} f(T^h n)$ as a
bounded vector test. It remains to bound the probability of a
visit to D before h, when this vector might differ from $f(n)$.
It suffices to bound this on the full interval, at a cost at most
four for the restricted population.

At date $0\le i<h$ write
$$
 T^i n=g n+\beta,\qquad
 g=3^{Q_i(n)}2^{-i},\quad\beta\ge0,\quad R=g+\beta .
$$
The variable R starts at one and updates to $R/2$ or
$(3R+1)/2$. On a complete binary period of length $2^i$ its
mean is $1+i/4$, since the incoming parity bits are independent
and fair. Indeed after any parity prefix the slope in the unseen
binary quotient is odd. By positivity and rounding out to full
periods the mean on $[1,Z)$ is $O(1+i)$.

Take $B=u^{1+\delta/2}$. The event $R>B$ has probability
$O((1+i)/B)$. On the rest fix one of the $i+1$ possible slopes g.
Then $g\le B$ and the output lies below $2gZ$ since
$gZ\ge2^{-h}Z>B$. Here $2gZ\ge X^{1-\alpha}$ and
$\log(2gZ)\asymp u$ uniformly for large t. Thus there are
$O(gZ u^{-2-\delta})$ possible outputs in D. For each such
output y, the integer n must be in $[(y-B)/g,y/g]$, giving
at most $1+B/g\le 2B/g$ possibilities. Consequently
$$
 \Pr(T^i n\in D)
     \ll (1+i)(B^{-1}+Bu^{-2-\delta})\ll (1+i)u^{-1-\delta/2}.
$$
Summing over i proves (4). The load estimate here does not
require that intermediate states are uniformly distributed.

## 2. High order mixed differences

Let $\tau_v$ translate the argument by v, and set
$$
       B_0=W\tau_\gamma,\qquad P=(I+B_0)/2 .
$$
These operators act on bounded functions of the real argument u
with values in $\ell^1(E)$. Fix any positive integer k and pairs
of integers $(l_i,q_i)$, $1\le i\le k$, each of sum of absolute
values at most $Q\le\sqrt t$. Define the commuting differences
$$
         D_i=U^{-l_i} W^{q_i} \tau_{l_i+q_i\gamma}-I .
$$
For $t\le u\le t+2$ we have
$$
 \left\|\left(\prod_{i=1}^k D_i\right)M(u)\right\|_1
   \ll_{k,\eta} (Q/\sqrt t)^k + t^{-\delta/2+\eta}.                 \tag{5}
$$
For clarity the product acts on M before evaluation.
The constant on the error does **not** involve $Q^k$.

To prove this, expand over subsets S of the k positions with
$l_S,q_S$ the sums on S. Take $n=\lfloor\alpha t/4\rfloor$.
Apply (4) $n+l_S$ times at the corresponding argument, obtaining
$$
 U^{-l_S}W^{q_S}M(u+l_S+q_S\gamma)
   = U^n B_0^{q_S} P^{n+l_S} M(u-n)
                                 +O_{k,\eta}(t^{-\delta/2+\eta}).
$$
All arguments used for (4) stay above $(1-\alpha/2)t$, because
each step drops by at most one and the total initial displacement
is $O_k(\sqrt t)$. Summing the $2^k$ terms with signs, write
$n=ka+r$, $0\le r<k$. The main term factors as
$$
 U^n P^r \prod_{i=1}^k
            \left(B_0^{q_i} P^{a+l_i}-P^a\right) M(u-n).
$$
Each parenthesis has operator norm $O_k(Q/\sqrt t)$.
Indeed $\|(B_0-I)P^d\|\ll (1+d)^{-1/2}$ by the sum norm of
the first difference of the fair binomial law, using its
unimodality and the central binomial estimate. The shift $B_0$
is an invertible isometry. Telescope the first difference over
$|q_i|$ steps, then use $P-I=(B_0-I)/2$ to telescope the
$|l_i|$ changes of exponent. All powers involved have exponent
$\gg_k t$. This proves (5).

For the quantitative rate use the external statement of
[Chudnovsky, Corollary 1.2](https://arxiv.org/html/2611.30820v1)
for 2 and 3, with no local replay of its proof. It gives
$\|q\gamma\|_{\mathbb R/\mathbb Z}\gg_\eta q^{-2-\eta}$ for
$q\ge1$. Thus for every integer $N\ge2$ there is an integer
$d\le N$ with
$$
 d\gg_\eta N^{1/(2+\eta)},\qquad
 \{j\gamma:0\le j<d\}\text{ an }O(1/d)\text{-net modulo }1.        \tag{6}
$$
In fact choose coprime $p,d$ by Dirichlet approximation with
$|d\gamma-p|\le1/N$. The lower bound follows, and the rational
grid from $jp/d$ moves by at most $1/N$.

## 3. Averaging independent differences

Let $\Pi=m^{-2}\sum_{0\le a,b'<m} U^a W^{b'}$. This is a
contraction and a projection. Set
$N=\lfloor t^{1/2-\eta}/m\rfloor$. Assume $m\le t^{1/6}$, as
otherwise the bound sought is trivial. For any desired
$V_i=U^{a_i}W^{b_i}$ choose $l_i,q_i$ so that
$$
        -l_i\equiv a_i,\quad q_i\equiv b_i\bmod m,\qquad
        |l_i+q_i\gamma|\ll m/d,\qquad
        |l_i|+|q_i|\ll md .
$$
Indeed take $q_i=b_i+mj$ and choose $0\le j<d$ by (6) to
approximate $(a_i-b_i\gamma)/m$ modulo one. Then take
$l_i=-a_i$ plus the appropriate multiple of m.

Use (5) with $Q=O(md)=O(t^{1/2-\eta})$. By uniform Lipschitz
continuity each translation may be suppressed, at total cost
$O_k(m/d)$ after expansion. Hence
$$
 \left\|\left(\prod_{i=1}^k(V_i-I)\right)M(t)\right\|_1
   \ll_{k,\eta} t^{-k\eta}+m/d+t^{-\delta/2+\eta}.
$$
Average over k **independent** uniform choices of $(a_i,b_i)$.
The operator on the left before the norm averages to
$(\Pi-I)^k=(-1)^k(I-\Pi)$. Thus there is no factor counting the
characters or labels. For sufficiently small $\eta>0$ in terms
of $\epsilon$ and $k\eta>1$, (6) yields
$$
           \|M(t)-\Pi M(t)\|_1
                 \ll_\epsilon m^{3/2}t^{-1/4+\epsilon}
                                  +t^{-\delta/2+\epsilon}.         \tag{7}
$$
Indeed $m/d\ll_\eta m^{1+1/(2+\eta)}
 t^{-(1/2-\eta)/(2+\eta)}$.

It remains to prove convergence of $G=\Pi M$. The same estimates
apply to G with $U=W=I$, now taking $N=\lfloor t^{1/2-\eta}\rfloor$.
For each choice of k real strides $v_i\in[0,1]$, approximate
$v_i$ by $l_i+q_i\gamma$ with accuracy $O(1/d)$ and
$|l_i|+|q_i|\ll d$ using (6). By (5) and Lipschitz continuity,
$$
 \sup_{0\le x\le1}
 \left\|\left(\prod_{i=1}^k(\tau_{v_i}-I)\right)G(t+x)\right\|_1
                  \ll_\epsilon t^{-1/4+\epsilon}
                                +t^{-\delta/2+\epsilon}.           \tag{8}
$$
The unit stride alone costs $O_\eta(t^{-1/2}+t^{-\delta/2+\eta})$
by (5) with $k=1$, $Q=1$. The estimate holds on any fixed
bounded enlargement of the u range with the same proof. Hence
we may replace each translated argument $t+x+\sum_{i\in S}v_i$
by $t+\{x+\sum_{i\in S}v_i\}$ in (8). Average now over k
independent uniform real strides. Each nonempty subset averages
G over the circle, so
$$
 \sup_{0\le x\le1}\left\|G(t+x)-\int_0^1G(t+y)\,dy\right\|_1
        \ll_\epsilon t^{-1/4+\epsilon}+t^{-\delta/2+\epsilon}.
$$

Define
$$
 \mathcal B(t)=\tfrac12\int_{t-1}^t G(u)\,du
                 -\tfrac12\int_t^{t+b}G(u)\,du,\qquad
                \nu=(1-b)/2>0.
$$
By (4), $\|\mathcal B'(t)\|_1\ll_\eta t^{-1-\delta/2+\eta}$.
These estimates hold also with t replaced by any larger argument,
since (1) persists. Thus for $\eta<\delta/2$ the function
$\mathcal B$ has a limit with error $O_\eta(t^{-\delta/2+\eta})$.
The oscillation estimate just proved gives the same bound as
(8) for $\|\mathcal B(t)-\nu G(t)\|_1$. Consequently G has a
limit with the desired rate. It is an invariant probability
by norm convergence. This and (7) prove the assertion for M,
and changing to uniform integers through $X$ costs $O(1/X)$.
For entrance labels the limiting projection with clocks removed
is exactly the $m=1$ limit, giving (2). At $m=1$ the proof
of the existence and bound for G applies directly, with no
restriction involving m.

## 4. Prescribed residue classes and sparse examples

A further conclusion holds if (1) is strengthened to
$$
         |D\cap[1,Y]|\le C Y^{1-\beta}\quad
                    (Y\ge X^{1-\alpha}),\qquad 0<\beta<1 .          \tag{9}
$$
For some $c_0>0$ depending only on $\alpha,\beta$, **any**
prescribed arithmetic progression class modulo $Q\le X^{c_0}$
can be imposed at the source in (2), including even Q. The error
is $O_{\alpha,\beta,C,\epsilon}(m^{3/2}t^{-1/4+\epsilon})$.
The same classwise bound holds for the labels (3).

Here is the additional arithmetic input. Use the proposed written
[PR 225, local ternary progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
with exponent 2. At cutoff $Z\ge X^{1-\alpha/2}$, split $[1,Z)$
into full blocks of $H=\lfloor Z^\rho\rfloor$ successive integers
and one short remainder, where $\rho=\beta/4$. For any prescribed
class modulo an odd $d\le Z^{c_1}$, (1) of that paper compares
$(T^h n,Q_h(n))$ in a full block and in the class with sum norm
error $O_\beta((\log Z)^{-2})$ at $h=\lfloor(\log H)/4\rfloor$.
Take $0<c_1<\rho/2$ small enough to apply that result. Averaging
over the blocks costs an additional $O(d/H+H/Z)$ for class counts
and the remainder. The number of starts meeting D through date h
is at most
$$
        \sum_{i=0}^h 2^i |D\cap[1,2^i Z]|
                    \ll_C Z^{1-\beta+\rho/2}.
$$
Indeed $Tn\le2n$ and each state has at most two immediate
preimages. Even relative to the class size $\asymp Z/d$ this
is negligible. Thus (3) transfers the comparison to the actual
label law. The full law there has the asserted rate by (2)
with, for instance, parameters $\alpha/2$ and $\delta=1$ in (1).
The limiting label law is independent of Z.

For general $Q=2^k d$ with d odd, write $n=a+2^k v$,
$1\le a\le2^k$, with v in a prescribed class modulo d. The first k
departure bits are fixed and
$$
                 T^k n=T^k a+3^j v,\qquad j=Q_k(a).
$$
Consequently the output is a single prescribed class modulo
$3^j d$ up to $Z=3^j2^{-k}X$, with small endpoint changes.
Indeed $T^k a\ll3^j$ by the affine formula, since each odd
departure contributes at most $3^r/2$ to the intercept when r
later odd departures remain. Changes of $O(3^j)$ at either end
cost $O(Q/X)$ in normalized class mass. Choose $c_0$ sufficiently
small that
$$
    c_0<\min(\alpha/2,\beta/4),\qquad
    \gamma c_0<c_1(1-\alpha/2).
$$
Then $Z\ge X^{1-\alpha/2}$ and $3^j d\le Q^\gamma\le Z^{c_1}$.
By the same two-preimage count the relative error from an
exception in the first k steps is $O_C(X^{-\beta+3c_0})$.
The known grade shift $U^k W^j$ preserves the limiting law.
This proves the claim.

Finally, for any single forward orbit as a **set** A,
$$
                   |A\cap[1,Y]|\ll Y^{1-1/40}.                     \tag{10}
$$
For a short proof put $k=\lfloor\log Y\rfloor$. Inputs with
$Q_k(n)>3k/5$ cost $O(Y e^{-k/50})$ by the fair binary
period and Hoeffding's inequality. The other inputs have
$T^k n\le3\cdot 3^{3k/5}$ by the intercept bound just used.
On A the map $T^k$ is at most two-to-one. This holds even
with a preperiod, since it is injective on the states strictly
before the cycle and on the cycle separately. The two contributions
give (10), since $3\gamma/5<1-1/40$ and
$1/(50\ln 2)>1/40$. Taking the union over $\le X^c$ orbits costs
a factor at most $Y^{c/(1-\alpha)}$ in (10) for the relevant Y.
For any $c<1/40$ take $\alpha$ sufficiently small to get (9).
For $\le X^{1-\beta'}$ arbitrary targets use $\alpha<\beta'$.
No restriction on the heights of finite targets is needed.

## Checks and limitations

[Heat.lean](Heat.lean) proves finite lemmas on the estimate for
R, the possible number of inputs at fixed slope and output, and
a first-difference bound for the fair averaging walk by its
variance recursion. [check_heat.py](check_heat.py) tests those
bounds and the mixed difference factorization on finite data.
The arithmetic inputs, harmonic analysis and asymptotic conclusions
are written arguments.

These estimates compare the laws including all their possible
entrance sites and any no-visit mass. They do not force either
part of the law to vanish. The universal convergence question
remains open.
