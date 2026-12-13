# A first-arrival coefficient and sharp exponent

**PROPOSED written theorem.** Let $H(a)$ be the first time
an unrestricted fair affine walk from a positive integer a
enters the countable orbit of $-1$ in [CAPTURE](CAPTURE.md).
This is the set of trit addresses of positive limiting
normalized mass in [MAXIMUM](MAXIMUM.md). Write
$B=\log(2+a)$. We sharpen the deterministic tail bound
of CAPTURE (1). For absolute $c>0$ there is a nonnegative
coefficient $\Lambda(a)\ll B^{3/2}$ such that uniformly
in a and $n\ge B$,
$$
 \boxed{\displaystyle
     n^{3/2}\Pr(H(a)>n)
       =\frac{2}{\sqrt\pi}\Lambda(a)
                            +O\big(B^{3/2}(B/n)^c\big).}          \tag{1}
$$
For fixed a either the leading coefficient is positive or
the probability is smaller than every inverse power of n.
We do not determine which alternative holds at each
individual seed. But with $\nu=\log 2-(\log 3)/2$ we have
$$
 \boxed{\displaystyle
      \frac{\Lambda(a)}{((\log M)/\nu)^{3/2}}
             \ \longrightarrow\ \frac{2}{3\sqrt\pi}
                 \quad\text{in probability over a}}              \tag{2}
$$
for uniform seeds in $[M,2M)$ and even with the sampling
conditions of [BANDS §5](BANDS.md). In particular the
first alternative holds on a set of natural density one.
For the mean over a the same convergence holds by the
uniform bound. For example when $n/\log M\to\infty$,
for a proportion tending to one of these seeds,
$$
     \Pr(H(a)>n)
            \sim \frac{4}{3\pi}
                    \left(\frac{\log M}{\nu n}\right)^{3/2}.      \tag{3}
$$
The distributional limit with $n/\log M$ fixed in
CAPTURE alone would not give this estimate deep in
the tail.

**Inputs.** The proof of (1) and the dichotomy uses
only [FUSION §4](../probe/FUSION.md), including its stated
inputs, and elementary arguments. For (2) we need
[BANDS (7)](BANDS.md). The cubic potential and iteration
are motivated by [PR 233, VANDERMONDE](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/VANDERMONDE.md),
where the stopping time is the first merger of **any**
two arms of a fixed finite system. Here a distinguished
arm must merge with one among an infinite list.
Two candidates can merge with each other without causing
arrival. The key additional estimate is that few classes
need tracking at an intermediate date, even at probability
precisions smaller than any prescribed power.

## 1. The potential

Use the encoding of CAPTURE §2. With binary Haar Z take
one central arm $a+Z$ of grade zero and the candidate arms
$-1+3^d Z$ of initial grades $d\in\mathbb Z$. Every arm
follows the genuine shortcut on binary integers, incrementing
its grade by one at each odd departure. Let $\mathcal F_t$
record the low t bits of Z. A class consists of arms with
equal state and grade at a given date. This equivalence
is $\mathcal F_t$-measurable at t and is permanent once
attained. Arrival by t means the center belongs to some
candidate class. For an ordered pair with grade difference h
their states are conditionally $X,3^hX+c$ with X Haar,
$c\in\mathbb Z$ and $|c|/3^h$ bounded by the sum of the
absolute real affine outputs on their respective prefix
words, by [POSTERIOR (6)](POSTERIOR.md).

At date t write $p_t$ for the center grade, $g_d(t)$ for the
candidate grades. Let
$$
     u_t=\min_{g_d(t)\le p_t}(p_t-g_d(t)),\qquad
     v_t=\min_{g_d(t)\ge p_t}(g_d(t)-p_t).
$$
Both are zero at any grade tie with the center, including
ties without actual fusion. Always $0\le u_t,v_t\le t$,
by taking initial indices $p_t-t$ and $p_t$ respectively.
The nearest candidates are taken over **all** d.
For $L\ge1$,
$$
               \Pr(u_t+v_t>L\sqrt t)\ll e^{-c_0L^2}.             \tag{4}
$$
Indeed use the two candidates of indices
$\pm\lceil L\sqrt t/4\rceil$, and the marginal binomial
tails for these two and the center with deviations
$L\sqrt t/16$, enlarging constants for rounding.

Set
$$
       V(x,y)=xy(x+y),\qquad
       h_t=\mathbb E V(u_t,v_t),\qquad P_t=\Pr(H(a)>t).
$$
We will obtain $\Lambda(a)=\lim_t h_t$. The integrand
already vanishes on arrival. By (4), $h_t\ll t^{3/2}$.

## 2. Pair estimates on a long block

Fix a small absolute $\alpha>0$ with
$2\alpha<\min(1/4,\delta)$, where $\delta$ is the exponent
in FUSION (6), decreasing it if needed for the time
comparisons below. Let t be large and let a pair be given
at the start of a fresh block of length m with
$$
    c_1t\le m\le t^2,\quad
    0\le D\le t^3,\quad \log(2+|c|/3^D)\le C\log t ,
$$
where D is its initial gap and $c_1>0,C$ are fixed.
Write $D'$ for the absolute gap at the end.
Uniformly, with constants allowed to depend on $C,c_1$,
$$
 \begin{split}
  \Pr(\text{tie by the end but no fusion then})&\ll t^{-2\alpha},\\
  \Pr(\text{fusion by the end})
              &=\operatorname{erfc}(D/\sqrt m)+O(t^{-2\alpha}).
 \end{split}                                                     \tag{5}
$$
This is FUSION §4 including its proof, with the binomial
reflection formula for the comparison and the uniform
normal approximation to the binomial difference. The
identical pair is included. When $m\asymp t$ and
$D\ll\sqrt t\log t$ we also have
$$
        \mathbb E (D')^3
              =D^3+\tfrac32 mD+O(t^{3/2-3\alpha/2}).             \tag{6}
$$
In the comparison the gap before hitting zero moves by the
difference of two independent fair bits. Stopping it at
zero keeps expected gap D, and adds $3D/2$ per step to
its expected cube, by expansion and symmetry. This proves
the main term. Truncate gaps at a large multiple of
$\sqrt t\log t$ when transferring the estimate by FUSION (6).
Both laws have binomial marginals, so the tail costs less
than any inverse power of t. The bounded comparison costs
$O(t^{3/2-2\alpha}\log^3 t)$, proving (6).

## 3. Few relevant classes with a small exceptional probability

Set
$$
                  \delta_0=\alpha/8,\qquad \xi=\delta_0/8 .
$$
For $3t/2\le n\le t^{1+\xi}$ retain all candidate indices
$$
                     |d|\le 20\sqrt n\log t .                    \tag{7}
$$
For every fixed $A>0$ we claim that except on
probability $O_A(t^{-A})$, these candidates form at
most $t^{\delta_0}$ classes at t. Also, at both t and n
the nearest grades to the center are attained in this
list, and all grades equal to the center's come from this
list, with the same exceptional probability. For the latter
claims only $|d|\le 2n$ need testing by the deterministic
grade bounds. At each date under consideration their
unshifted counts and the center count are within
$\sqrt n\log t$ of half the date with superpolynomial
accuracy by a union bound. Take indices near
$\pm4\sqrt n\log t$ to provide nearby candidates on both
sides. This proves the claims about nearest grades.

To prove the class count, choose a large integer J depending
on A. Use dates $t_i=\lfloor t/2^{J-i}\rfloor$ for
$i=0,\ldots,J$. Starting with all indices in (7), at each
date discard candidates whose grades are farther than
$25\sqrt n\log t$ from half that date or whose absolute
real prefix outputs exceed $t^K$. For K large enough
depending on A, the probability that any discards occur
is $O_A(t^{-A})$. For the real bound use the bounded
square-root moment of the fair intercept and of the
slope, starting at $-1$. Let $M_i$ count distinct retained
classes after discards at date $t_i$. These counts cannot
increase, since the candidates form a decreasing list and
a merger is permanent.

Condition on the prefix at $t_i$. Order representatives by
grade, with ties arbitrary. After the next block the
number of distinct classes is at most one plus the number
of consecutive pairs which failed to fuse. This holds
without any ordering assertion at the end. In (5) use
the polynomial real bounds, $m=t_{i+1}-t_i\asymp_J t$ and
the estimate $1-\operatorname{erfc}(D/\sqrt m)\ll D/\sqrt m$.
The consecutive gaps sum to at most $50\sqrt n\log t$.
Consequently
$$
        \mathbb E[M_{i+1}\mid\mathcal F_{t_i}]
           \ll_{J,K} 1+\sqrt{n/t}\log t+t^{-2\alpha}M_i.
$$
Whenever $M_i\ge t^{\delta_0}$ this is at most
$t^{-\delta_0/2}M_i$ for sufficiently large t, since
$\xi=\delta_0/8$. Apply the contraction to
$M_i1_{M_i\ge t^{\delta_0}}$, using monotonicity below
the threshold. The initial size is at most $t^2$,
so J fixed with $J\delta_0/2>A+3$ suffices. Restoring
the discarded event proves the claim.
## 4. Restarting at the two nearest grades

For $t\ge C_0 B$ with $C_0$ sufficiently large, and
$3t/2\le n\le t^{1+\xi}$, put $m=n-t$. Define
$$
       F(x,y)=1-\operatorname{erfc}(x)-\operatorname{erfc}(y)
                                     +\operatorname{erfc}(x+y).
$$
We claim that for every $A>0$,
$$
 \begin{split}
  P_n&=\mathbb E F(u_t/\sqrt m,v_t/\sqrt m)
                         +O_A(t^{-\alpha}P_t+t^{-A}),             \tag{8}\\
  |h_n-h_t|&\ll_A t^{3/2-\alpha}P_t+t^{-A}
                          \qquad(3t/2\le n\le 3t).               \tag{9}
 \end{split}
$$
All uniform power estimates with A are understood for
sufficiently large t depending on A.

At the cut t use §3, and require the real prefix outputs
there for the retained candidates and the center to be
bounded by a sufficiently large power of t. The candidates'
bound holds by the same moment estimate. For the center
the square-root moment is bounded uniformly for
$t\ge C_0B$ since the expected square root of the fair
slope is $\rho^t$ with $\rho=(1+\sqrt3)/(2\sqrt2)<1$.
All omitted prefix probabilities can thus be taken
$O_A(t^{-A-10})$. At date n the restriction to (7)
preserves the required nearest grades and the arrival
test except with the same unconditional error. In
potential estimates such omissions are harmless using
the deterministic distance bounds.

On a retained prefix with no arrival, choose a left and
right candidate at the nearest grades, using the same
candidate for both in case of a tie with the center.
Without arrival these choices have not fused with the
center. By (5), except on conditional probability
$O_A(t^{2\delta_0-2\alpha})$, **all pairs** of the classes
in (7) and the center respect their weak grade order
through the final comparison and ties have become true
fusions by the end. Indeed a crossing would require
a tie without fusion by the end if the ending order
is reversed. We require preservation of order only between
the initial and final dates.

On this event, fusion with any retained arm means fusion
with at least one of the two chosen neighbors. Both
neighbors have fused with the center exactly if they have
fused with each other. Thus inclusion-exclusion and (5)
give the expression F in (8), up to the stated errors.
An initial grade tie gives $F(0,0)=0$ and is covered
by (5). On an already arrived prefix both sides are
zero. The conditional errors only need to be charged
on survival through t, giving the factor $P_t$.

For (9), let $D_{LR},D_{LC},D_{CR}$ denote the three
absolute gaps **at n** among the chosen left, center
and right arms. With the successful ordering the nearest
grades at n among the retained list are the grades of
the chosen neighbors whenever the center has not been
joined. If it has been joined, at least one of those two
neighbors has joined it, making both the potential and
the following cubic expression zero. Hence in all cases
the potential for the retained list equals
$$
                    \frac{D_{LR}^3-D_{LC}^3-D_{CR}^3}{3}.         \tag{10}
$$
On retained prefixes in this range all initial grades
under consideration are within $O(\sqrt t\log t)$ of
half the date, adding this restriction if needed.
The error of (10) on unsuccessful order or tie events
is $O_A(t^{3/2-\alpha})$ in conditional expectation.
To see this truncate at a sufficiently large multiple
of $\sqrt t\log t$ in every final grade centered at
$n/2$, using marginal binomial tails and the polynomial
number of classes. The bounded loss times
$t^{2\delta_0-2\alpha}$ has the stated order.
By (6) the expected value of (10) is
$V(u_t,v_t)+O_A(t^{3/2-3\alpha/2})$ since the three linear
terms cancel. Averaging on survival through t proves
(9), since the omitted unconditional exceptions can
be absorbed in $O_A(t^{-A})$.

## 5. Summation and a limit

Put $p=3/2$ and $R_t=t^pP_t$. For nonnegative x,y,
$$
 \begin{split}
       F(x,y)&=\frac4{\sqrt\pi}
                \int_0^x\int_0^y (u+v)e^{-(u+v)^2}\,dv\,du\\
              &\le \frac2{\sqrt\pi}V(x,y),\\
       F(x,y)&=\frac2{\sqrt\pi}V(x,y)+O((x+y)^5).
 \end{split}                                                     \tag{11}
$$
Thus taking n equal to $2t$ in (8), (9) gives
$$
     R_{2t}\le C h_t+C t^{-\alpha}R_t+O(t^{-2}),
           \qquad |h_{2t}-h_t|\le C t^{-\alpha}R_t+O(t^{-2}).
$$
Start on a doubling sequence at $t_0=\lceil C_0 B\rceil$,
enlarging $C_0$ for these fixed error constants. We have
$h_{t_0}+R_{t_0}\ll B^p$ by (4). To see boundedness
along the sequence let E be the running maximum of
$1+R_{t_0}$ and the $1+h_t$ seen so far. Then
$R_t\le C' E$ holds by induction using the first inequality
and $Ct^{-\alpha}\le1/2$ with $C'$ large. The second
inequality increases E by a factor at most
$1+C'' t^{-\alpha}$. The product is bounded, proving
$R_t+h_t\ll B^p$ on the sequence. Monotonicity of $P_t$
fills all dates for $R_t$. For $h_t$ the errors of (9)
on this sequence are summable. For t between consecutive
doubling dates $s,2s$, compare both t and s to $3s$
by (9). This proves
$$
    \Lambda(a)=\lim_t h_t,\qquad
       |\Lambda(a)-h_t|\ll B^p t^{-\alpha},\qquad
       R_t+h_t\ll B^p\qquad(t\ge C_0B).                            \tag{12}
$$

To identify the tail take a sufficiently small absolute
$\theta>0$ with $\theta<\xi/4$ and $p\theta<\alpha/4$.
Write $L=n/B$ and take $t=\lfloor n L^{-\theta}\rfloor$.
For L sufficiently large, $t\ge C_0B$ and
$3t/2\le n\le t^{1+\xi}$. In (8) the errors after
multiplication by $n^p$ cost
$O(B^p L^{-c_1})$ for some $c_1>0$ by (12), since
$(n/t)^p t^{-\alpha}\ll L^{p\theta-(1-\theta)\alpha}$.
For fixed small $\epsilon>0$, (4), Hölder and (12) give
$$
     \mathbb E (u_t+v_t)^5
        \ll_\epsilon t^{5/2}P_t^{1-\epsilon}
        \ll_\epsilon t^{5/2}(B/t)^{p(1-\epsilon)} .
$$
The survival factor is allowed since a prior arrival
makes both distances zero. Hence the Taylor remainder
in (11) after scaling costs at most
$$
            C_\epsilon B^p(t/n)(t/B)^{p\epsilon}
                              \ll B^p L^{-\theta/2}
$$
by taking $p\epsilon<\theta/2$. The leading term is
$(2/\sqrt\pi)(n/(n-t))^p h_t$. Replacing $h_t$ by
$\Lambda(a)$ and the prefactor ratio by one gives (1)
on decreasing c, using (12). Bounded L follow by
enlarging the constant.
## 6. Dichotomy and the size at typical seeds

Suppose $\Lambda(a)=0$ for fixed a. If $R_t=O(t^{-q})$
for some $q\ge0$, sum (9) from t onward on doublings
using (12) and $A>q+\alpha+3$. This gives
$h_t=O(t^{-q-\alpha})$. By (8), (11),
$R_{2t}=O(t^{-q-\alpha})$ too, with odd dates bounded
by monotonicity of $P_t$. Iterate from $q=0$ to obtain
decay faster than any inverse power. The positive case
follows from (1).

For (2) put $T=(\log M)/\nu$ and
$n=\lfloor uT\rfloor$ for fixed large u. From (1),
uniformly on $[M,2M)$,
$$
        \frac{2\Lambda(a)}{\sqrt\pi T^{3/2}}
             =(n/T)^{3/2} P_n+O(u^{-c}).
$$
By BANDS (7), $P_n$ tends in probability over a to
the distribution function of $\operatorname{Beta}(3/2,1/2)$
at $1/u$. This is asymptotic to
$(4/(3\pi))u^{-3/2}$ as $u\to\infty$.
Take M to infinity and then u large to prove (2).
The natural density assertion follows by splitting
into consecutive halving intervals. Substituting (2)
back into the uniform estimate (1) gives (3).
