# The information shared by real digits and trits

**Explore · PROPOSED, source-qualified.** Use the observation,
volume, stationary law, cell density $q_{\ell,m}$ and effective
time $n=\lfloor\min(2m,\ell/\rho)\rfloor$ of [Maxwell](Maxwell.md).
This note handles the rare probabilities that its weak convergence
does not cover. Further inputs are the uniform binary meeting bound
of [Ties §1][pair], square integrability of the real marginal
[Real (1)][real], and the weak square tail of [Trit (1)][trit].

[pair]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/adjacent/TIES.md
[real]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/FOURIER.md
[trit]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md

## 1. Sharp asymptotic

Let $f,D$ be the real and ternary densities of the two coordinates
$X,Z$ of the fair series. Extend $f$ by zero on the negative line.
With natural logs put
$$
       C_X=\int f\log f\,dx,\qquad
       C_Z=\int D\log D\,d\mathrm{Haar},\qquad
       c_*=\mathbb E\log M
          = 1-\gamma_{\rm E}/2-\log 2 ,
$$
where $M$ has the Maxwell law in the preceding note,
$\gamma_{\rm E}$ is Euler's constant and $0\log0=0$. The
formula for $c_*$ follows by differentiating the gamma
integral for $M^2$ of shape $3/2$ and rate one.

Put $U_\ell=\lfloor 2^\ell X\rfloor$, $V_m=Z\bmod3^m$. With
both precisions going to infinity in **any** relative sizes,
$$
 \boxed{\begin{aligned}
    H(U_\ell,V_m)&=\ell\log2+m\log3-\tfrac12\log n-c_*+o(1),\\
    I(U_\ell;V_m)&=\tfrac12\log n+c_*-C_X-C_Z+o(1).
 \end{aligned}}                                                   \tag{1}
$$
Thus doubling both precisions adds asymptotically **half a bit**
of shared information. The joint law has full first-order
entropy at this resolution, with an unbounded lower-order loss.

The marginal entropies are $\ell\log2-C_X+o(1)$ and
$m\log3-C_Z+o(1)$. Indeed $f\in L^2$ and $D\in L^p$ for $1<p<2$
by the inputs, while $\mathbb E\sqrt X<\infty$ by the fair
recursion and $(1+\sqrt3)/(2\sqrt2)<1$. On the real line the
negative part of $f\log f$ is integrable by comparison with a
density proportional to $(1+|x|)^{-2}$, using
$t\log(1/t)\le t\log(1/b)+b/e$ for $0<t<1$, $0<b<1$.
For cell averages the entropy integrals converge by Jensen and
Fatou on bounded sets, with the negative tail uniformly small
by the same moment argument. The positive tail on the real line
is uniformly small by Jensen for $t\log^+t$, taking integer
cutoffs. The compact trit case follows directly by martingale
convergence and Jensen. Thus it suffices to prove
$$
           \mathbb E\log\left(q_{\ell,m}(X,Z)/\sqrt n\right)
                                     \longrightarrow c_* .       \tag{2}
$$
We do this first for $m\le C\ell$ with any fixed $C$, by controlling
both logarithmic tails. Section 5 removes the restriction.

## 2. A density formula and the upper tail

For any depth $j\ge1$ put $B_j=(V_j-X)/3^j\bmod1$ and write
$p_j$ for its density on $[0,1)$. For a signed integer $x$ let
$Q_s(x)$ be its count of odd departures through $s$ steps of
$T(2v)=v,T(2v+1)=3v+2$. Then
$$
 p_j(u)=\sum_{s\ge j} p_{j,s}(u),\qquad
 p_{j,s}(u)=\sum_{\substack{x\ {\rm odd}\\Q_s(x)=j}} f(x-2^s u).
                                                                    \tag{3}
$$
Here $p_{j,s}$ is the contribution of $S_j=s$. Indeed a gap
word corresponds to a reversed binary word of length $s$
starting odd in chronological shortcut order, with $j$ ones.
Its affine action on the independent real tail $X'$ is
$(3^j X'+D_w)/2^s$ and its mass is $2^{-s}$. For any integer
$y\equiv V_j\bmod3^j$ set $x=(2^s y-D_w)/3^j$. These $x$ fill
the single parity class modulo $2^s$ for the word. Now $u$ has
the lift $(x-X')/2^s$, so the Jacobian cancels the mass. All
words taken together give (3). We impose no parity on $T^s x$.

Let $F$ be the periodization of $f$ on the unit circle. We have
$F\in L^p$ for some $p>1$. Indeed the periodization of the part
on $[R,2R)$ has $L^1$ norm $O(R^{-1/2})$ and $L^2$ norm
$O(R^{1/2})$ by Cauchy–Schwarz. Interpolate for $1<p<4/3$
and sum dyadic $R\ge1$, also including $[0,1)$.

Since $p_{j,s}(u)\le F(-2^s u)$ and at the sampled observation
$-2^s B_j=X'\bmod1$ on $S_j=s$, we have
$$
              \int p_{j,s}^p\le\Pr(S_j=s)\int F^p .
$$
Minkowski gives $\int p_j^p\ll j^{(p-1)/2}$. For detail, group
the dates by $a\sqrt j\le|s-2j|<(a+1)\sqrt j$, integers $a\ge0$.
The total probability in each group is $O(e^{-ca})$ by the
geometric exponential moment, taking the moment parameter
$\pm c/\sqrt j$. Hölder on each group gives the stated power.

The map $(x,z)\mapsto (z\bmod3^m-x)/3^m\bmod1$ sends observation
cells bijectively onto grid intervals of length $2^{-\ell}3^{-m}$
**within each real unit strip** $b\le x<b+1$. More precisely,
each cell maps to one such interval up to endpoints and as the
cell varies in the strip these intervals partition the circle.
Adding the densities from all strips gives the grid average of
$p_m$. By nonnegativity and Jensen,
$$
              \int q_{\ell,m}^p\,d\lambda
                  \le\int p_m^p\ll m^{(p-1)/2}.                  \tag{4}
$$
Thus when $m\le C\ell$ the positive log in (2) has an
exponentially decreasing tail, uniformly in the precisions.

## 3. Where a large part of the mass fits

We give a complementary small-volume bound **at the mesh used**,
since a small supporting set at infinite precision would be
insufficient. Put $j=\min(m,\ell)$, $N=2j$. For any fixed
$A>0$ and $1\le b\le A\log j$, we claim that a union of
$2^{-N}$-intervals in the $B_j$ coordinate of total length
$$
                       O(e^{C_1 b}/\sqrt j)
$$
carries all but
$$
                 O_A(e^{-cb}+j^{-1/4}(1+\log j)^2)              \tag{5}
$$
of its mass, for absolute $c,C_1>0$.

In (3) use $u\in[0,1)$ and split
$$
       x=X_s(u)+v,\quad X_s(u)=\lfloor2^s u\rfloor,\quad v\ge1.
$$
We can keep only $|s-N|\le b\sqrt j$ and $v\le e^b$, losing
$O(e^{-c b})$ by the date tail and the square root moment of
the real tail $X'$, since $v=\lceil X'\rceil$ almost surely.
For the support estimates we use **uniform Lebesgue** $u$.
At each fixed $s$ the integer $X_s$ is uniform on $s$ bits,
independent of $\{2^s u\}$. Thus the weight $f(v-\{2^s u\})$
integrates independently of every test of $X_s$ at fixed $v$.
Its integral is $\alpha_v=\int_{v-1}^v f$.

Here is the meeting bound we use. For a binary Haar $Y$ compare
$Y$ and $3^hY+d$ with initial grades $0,h$, where $h\ge0$ is
an integer and $d$ an ordinary signed integer. Grades advance on
odd departures. By [Ties (1)][pair] the probability the states
and grades have failed to meet after $l$ bits is at most
$$
             C(1+h+\sqrt{\log(2+|d|)})/\sqrt l .
$$
Consequently the probability that the final grades differ
**and** one specified arm ends at grade $j$ is at most
$$
                  C(1+h+\sqrt{\log(2+|d|)})/l .                 \tag{6}
$$
Indeed a difference requires nonmeeting by halfway. Conditional
on that prefix, the specified arm has a fresh binomial count in
the remaining bits, with maximum atom $O(1/\sqrt l)$. The tests
use only $l$ initial bits, as the two updated states have
identical coefficients of the remaining tape whenever grades
agree. This permits ordinary uniform residues in place of Haar.

### The dates at or below $N$

At fixed $v$, scan the grades $G_s=Q_s(X_s+v)$ through the
retained $s\le N$. The initial probability of grade $j$ is
$O(1/\sqrt j)$ by the parity bijection. From one date to the
next, $X_{s+1}+v=2(X_s+v)+a-v$ with a fresh bit $a$ independent
of $X_s$. Its first step gives an input of the form
$3^h(X_s+v)+d$ with $h\in\{0,1\}$, $|d|\le C(1+v)$, and
initial grade $h$. Therefore
$$
              \Pr_{\rm Leb}(G_{s+1}=j,\ G_s\ne j)
                         \ll (1+\sqrt b)/j
$$
by (6) with $l=s$, conditioning on $a$. Summing the initial
and entry probabilities over these dates and $v\le e^b$ costs
$O(e^{C_1 b}/\sqrt j)$ in length. Every test is a union of
$2^{-N}$-intervals. We have enlarged the set by dropping the
oddness condition on $x$.

### The later dates

For $s=N+r>N$, write $X_s=2^r X_N+a$ with $a$ uniform on
$r$ bits and independent of $X_N$. After the first $r$ steps
from $X_s+v$ the state and initial grade have form
$$
     3^h X_N+d,\quad h=Q_r(a+v),\quad d=T^r(a+v),
                \qquad \log(2+|d|)=O(1+r+b).
$$
Replace $d$ by zero. At fixed $a,v$ the chance that the actual
final count equals $j$ but the replacement count differs is
$O((1+\sqrt{r+b})/j)$ by (6) with initial grade gap zero,
applied to the uniform residue $3^h X_N$, with target $j-h$.

The error **in mass** has this same bound for each $s$
after summing over offsets. Indeed integrate over the independent
fractional part with weights $\alpha_v$ summing to at most one.
Summing over $1\le r\le b\sqrt j$ costs
$O_A(j^{-1/4}(1+\log j)^2)$.

To cover all successful replacements, scan
$$
             h+Q_N(3^h X_N),\qquad 0\le h\le b\sqrt j.
$$
The initial probability of grade $j$ is $O(1/\sqrt j)$.
Each entry has probability $O(1/j)$ by (6) for the consecutive
arms of grade difference one and displacement zero, lowering
both grades by their common initial part. Thus the probability
of ever taking this value is $O((1+b)/\sqrt j)$ under Lebesgue
measure. These too are tests of $X_N$ alone. This proves (5).

## 4. Small densities

Each joint cell of precision $\ell,m$ determines $B_j$ up
to an interval of length at most $2^{-\ell}3^{-j}<2^{-N}$.
Enlarge the union in §3 by one neighboring mesh cell on either
side. Keep only the real unit strips meeting $[0,e^b]$, at
additional probability cost $O(e^{-b/2})$. In each strip the
volume projecting into the enlarged set is precisely its length.
Thus a family of whole observation cells of total volume
$O(e^{C_2 b}/\sqrt j)$ carries all but the mass in (5), adjusting
constants. On taking $b=t/(2C_2)$ we find, for $m\le C\ell$
and a sufficiently large absolute lower cutoff on $t$,
$$
 \Pr\{q_{\ell,m}(X,Z)<\sqrt n\,e^{-t}\}
       \ll_C e^{-c't}+j^{-1/4}(1+\log j)^2
                        \qquad(t\le 6\log j).                    \tag{7}
$$
Here $j\asymp_C n$. We used the volume times the density threshold
on the retained cells, and fixed $A$ in (5) large enough.

For $t>6\log j$ use the strips meeting $[0,e^{t/2}]$ directly,
giving $O(\sqrt n e^{-t/2}+e^{-t/4})$. Integration of these tails
yields asymptotic uniform integrability of the negative log in
(2). In particular the polynomial error in (7) is only integrated
over a logarithmic range. This proves (2) for the indicated
precisions by (4) and the Maxwell limit.

## 5. Arbitrarily many trits

It remains to treat $m>2L$ with $L=\lceil C_3\ell\rceil$,
$C_3$ an absolute constant large enough that $L(2-\gamma)>2\ell$.
We show that the trits past $2L$ add $o(1)$ information about
$U_\ell$, uniformly in their number.

Reveal the first $L$ gaps $W$. Then $X=X_0+A X'$ with $X_0,A$
determined by $W$, $A=3^L 2^{-S_L}$ and $X'$ a fresh copy of
$X$. We have
$$
                         H(U_\ell\mid W)=o(1).
$$
Indeed $2^\ell A\le e^{-cL}$ except with exponentially small
probability by the gap lower tail. The probability that
$\lfloor2^\ell X_0\rfloor$ gives a wrong prediction tends to zero
by the same boundary-strip argument as in Maxwell §3. On the
good words the nonnegative prediction error is bounded by $1+X'$,
whose square root is integrable. Consequently its entropy contribution
tends to zero. Explicitly, on nonzero errors of total mass $p$,
comparison with probabilities proportional to $(1+k)^{-2}$ costs
$O(p)+2\mathbb E[{\bf1}_{\rm error}\log(2+X')]$, plus the binary
entropy of $p$. On the remaining words the conditional entropy is
$O(1+\ell+L)$ per word by the same comparison and $A\le3^L$.
These words contribute $o(1)$ too.

By the chain rule and the fact that $V_{2L}$ is a function of $V_m$,
$$
 \begin{aligned}
 0\le I(U_\ell;V_m)-I(U_\ell;V_{2L})
     &\le I(W;V_m\mid V_{2L})+H(U_\ell\mid W),\\
 I(W;V_m\mid V_{2L})
     &=H(V_m)-H(V_{2L})-H(V_{m-L})+H(V_L)=o(1).
 \end{aligned}
$$
For the last equality use the marginal entropy asymptotic from
§1. Indeed at every precision $a\ge L$, conditional on $W$ the
first $L$ trits are determined and the remaining trits are an
invertible affine image of $V_{a-L}$ of the fresh tail. Finally
$n$ is unchanged on replacing $m$ by $2L$. This proves (1).

The result is an entropy statement under the full joint law.
Neither high entropy nor the Maxwell law constrains the relative
probability of an individual integer cell by itself.
