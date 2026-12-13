# How much of an interval address remains at the critical date?

**PROPOSED written theorem.** Take $N=2^L$ and $X=A+U$ for
U uniform on $0,\ldots,N-1$, with $A\ge1$ arbitrary and
known. Use the shortcut T and the count $Q_n$ of odd departures.
The observation is the pair $Y=(Q_n(X),T^n X)$. Write
$$
     \gamma=\log_2 3,\qquad\mu=1-\gamma/2,\qquad
     (L-\mu n)/\sqrt L\to t\in\mathbb R,\qquad
     Z=t+\frac{\gamma}{2\sqrt\mu}\,G,\quad G\sim\mathcal N(0,1).
$$
Uniformly in the translation A, we propose the following.

* For integers $b/\sqrt L\to a>0$, the best probability of
  recovering the top b bits of U satisfies
  $$
    \boxed{\displaystyle
        \max_D \Pr\{D(Y)=\lfloor2^b U/N\rfloor\}
                     \longrightarrow \Pr(Z>a).}                \tag{1}
  $$
  The explicit decoder in §3 attains the limit.
* With $p$ the probability mass function of Y, we have
  $$
     \boxed{\displaystyle
       \frac{-\log_2 p(Y)}{\sqrt L}\ \Rightarrow\ Z_+}             \tag{2}
  $$
  with convergence of every positive moment. The same
  information law holds for $T^n X$ alone. In particular
  at $t=0$ the Shannon entropy of either observation is
  asymptotic to
  $$
                    \frac{\gamma}{2\sqrt{2\pi\mu}}\,\sqrt L
                              \quad\text{bits}.                 \tag{3}
  $$

In fact the information in (2) agrees to $o(\sqrt L)$ in
probability with the **positive part of the smallest log
width up to the observation**. This is a marked path
statement. For the projected observation without the count
we assert (2), not a prefix decoder of the same accuracy.

The only analytic input is [TAO (1)](../harmonic/TAO.md)
through the intermediate weight construction of
[INTERVAL §1](INTERVAL.md). We use a stopped version that
keeps all widths above a growing threshold. There is no
assumption on the ordinary trajectories after stopping.
Compare the terminal laws in [SAMPLING](../local/SAMPLING.md)
and the distinct corrected cells in
[PR 234, One date](https://github.com/GettysburgResearch/collatz/blob/5d9522ba4b2f602a228cb3560ee9b20d4cf57dff/research/integer-fibres-20261212/spectrum/ONE_DATE.md).

## 1. Control until the first narrow width

Use
$$
      S_j=L-j+\gamma Q_j(X),\qquad W_j=2^{S_j},\qquad
      S_*=\min_{0\le j\le n} S_j,\qquad
      \tau=\inf\{j\ge0:S_j\le L^{1/3}\}.
$$
Put $B=40\sqrt L\log_2 L$, $J=\lfloor (L-B)/\mu\rfloor$,
$K=\lceil L^{1/8}\rceil$. We use "negligible" for a bound
smaller than every inverse power of L, with constants
permitted to depend on a fixed bound on $|L-\mu n|/\sqrt L$.
We claim
$$
 \begin{split}
        &\Pr(\tau\le J)\ \text{is negligible},\qquad
         \mathcal L(Q_J)=\pi_J+\text{negligible in sum norm},\\
        &\max_{J\le i\le n\wedge\tau}
          |Q_i-Q_J-(i-J)/2|
                     \ll L^{7/16}\log L                         \tag{4}
 \end{split}
$$
outside an event of negligible probability for the second
line. Here $\pi_J$ is the fair binomial. In fact through J
we have $S_i\ge B/2$ with the same exception by INTERVAL (3)
applied at each i and a union bound, giving the first line.

For the later steps use the same expression (4) of INTERVAL
for the weights $D_{j,q}^{(K)}$, now defined for **all** grades
and all $J\le j\le n$. Two facts are useful. First, the
one-step transfer of the densities with real scaling is
$$
 D_{j+1,q}^{(K+1)}(z)=\tfrac12 D_{j,q}^{(K)}(2z)
       +\tfrac32\mathbf1_{z\equiv2\bmod3}
                  D_{j,q-1}^{(K)}((2z-1)/3).                    \tag{5}
$$
This follows by appending one bit to the word in that
formula. Use zero for absent grades.
Second, with the average over a common trit period,
$$
       \sum_q\mathbb E_{z\bmod3^{K+1}}
                 |D_{j,q}^{(K+1)}(z)-D_{j,q}^{(K)}(z)|
                           \ \text{is negligible}.              \tag{6}
$$
One way to see (6) is to apply the proof of INTERVAL (3)
to an auxiliary interval of length $2^{10L}$, through date
j, using the cutoffs K and $K+1$ separately. Its proof
only requires that the cutoff be of fixed positive power
size, much smaller than the minimum binary log width, as
both choices are. Here even the smallest width over all
grades is at least $2^{10L-j}\ge 2^{4L}$ for large L.
One can omit all grade truncations. The two laws are within
negligible sum norm of the same actual distribution. On
each grade their real intervals coincide and contain
exponentially many complete trit periods. Passing to period
averages costs negligibly by $D^{(a)}\le3^a$, proving (6).

Write $P_j^\circ(q,y)$ for the subprobability of grade q
and state y with $\tau>j$. On the wide grades
$L-j+\gamma q>L^{1/3}$ put
$$
       R_j(q,y)=\mathbf1_{I_{j,q}}(y)
                       D^{(K)}_{j,q}(y)/W_{j,q}
$$
with the intervals and widths of INTERVAL §1. Set it to zero
elsewhere. Then
$$
                 \sum_{q,y}(P_j^\circ(q,y)-R_j(q,y))_+
                              \ \text{is negligible}.            \tag{7}
$$
At J this follows from (3) of INTERVAL. Push forward one
step and kill any grade no longer wide. The positive-part
error cannot increase in this operation. At retained targets
the images of the weights $R_j$ are bounded above by the
full two-branch sum (5) divided by the target width, on
the required interval, up to the possible endpoint change
of $1/2$ on the odd branch. Its total cost is negligible by
the lower bound on the width and $D^{(K)}\le3^K$. Missing
parents only reduce the sum. Replace $K+1$ by K via (6)
and period averaging, again with negligible cost since
$K=o(L^{1/3})$. Induction through $O(L)$ steps proves (7).

Divide $[J,n)$ into consecutive blocks of length
$h=\lceil L^{1/4}\rceil$ and possibly a shorter last block.
At the start i of any full block the law on $\tau>i$ is
dominated by (7) up to negligible error. On each complete
period $3^K2^h$ the next h parities have the fair word law
under $R_i$ by coprimality. The last incomplete periods cost
negligibly after summing the grades, since the log width
is at least $L^{1/3}$. Thus the probability of a deviation
of the h-step count by more than $h^{3/4}$ **and** survival
to the start of that block is negligible by Hoeffding.
There is no restriction on what happens during the block
in this estimate. A union bound and the trivial bound h
for the final incomplete portion at any i up to the stopping
date give (4), since $n-J=O(\sqrt L\log L)$.

## 2. The smallest width

Set
$$
         Z_L=(L-\mu n+\gamma(Q_J-J/2))/\sqrt L .
$$
Equation (4) implies
$$
               (S_*)_+/\sqrt L=(Z_L)_+ +o(1)                     \tag{8}
$$
with deterministic error $O(L^{-1/16}\log L)$ except on
a negligible event. Indeed before J all widths in logs
are at least $B/2$ and need not be as large as $S_J$.
For (8) also require $|\gamma(Q_J-J/2)|\le B/4$, which
fails negligibly by the binomial tail. From J until
$n\wedge\tau$ the log width is within $O(L^{7/16}\log L)$
of the line $L-\mu i+\gamma(Q_J-J/2)$. If stopping does
not occur through n, this line attains its minimum at n,
below $B/2$. If stopping occurs, $S_*\le L^{1/3}$ and
the line at n is at most $L^{1/3}+O(L^{7/16}\log L)$.
This proves (8). Since $J/L\to1/\mu$, the binomial central
limit theorem and the subgaussian tails give
$(S_*)_+/\sqrt L\Rightarrow Z_+$ with all positive moments.
On negligible events $(S_*)_+\le L$ is sufficient.

## 3. Coding and decoding without assumptions after a width loss

For any path the affine identity gives, with $b_i=T^iX\bmod2$,
$$
        \frac{T^j X}{W_j}
            =\frac XN +\sum_{0\le i<j}\frac{b_i}{2W_{i+1}}.       \tag{9}
$$
If $S_*>r$ the error in recovering $U/N$ by
$T^n X/W_n-A/N$ is at most $n2^{-r}/2$. For b bits take the
integer part after multiplying this estimate of $U/N$ by
$2^b$, returning an arbitrary legal value for an out-of-range
answer. The unconditional probability of an incorrect
answer **and** $S_*>r$ is at most
$$
                         O(n2^{b-r}+2^{b-L}),                    \tag{10}
$$
by the total lengths of the strips along the $2^b$ boundaries
and grid rounding. No conditional uniformity of U is needed.

Conversely, for $0\le r<L$, paths with $S_*\le r$ give at
most $O((n+1)^2(2^r+n+1))$ possible terminal pairs. At the
first such j the log width is greater than $r-1$, since a
step drops by at most one. For each of the $O((n+1)^2)$
choices of j and $Q_j$, (9) puts the integer state into
an interval of length at most $2^r+n$ at a known translation.
The remaining trajectory and terminal grade are determined
by the state and those two indices. Hence the probability
of a correct answer **and** $S_*\le r$ for any decoder is
$$
                   O((n+1)^2(2^r+n+1)2^{-b}).                    \tag{11}
$$
This uses only the unconditional uniform b-bit prefix.
Take $r=b\pm 8\log_2(L+2)$ in (10) and (11), respectively,
and use (8) and the continuity of the limit at positive a.
This proves (1).

Finally let $I=-\log_2 p(Y)$. For any fixed positive a,
on $S_*\le a\sqrt L$ the preceding cardinality estimate
bounds the probability of $I>(a+\eta)\sqrt L$ by
$O(L^3 2^{-\eta\sqrt L})$. On $S_*>a\sqrt L$ use (10) with
$b=\lfloor(a-\eta/2)\sqrt L\rfloor$ for $0<\eta<a$.
There are at most $2^{(a-\eta)\sqrt L}$ symbols Y with
$I<(a-\eta)\sqrt L$, each assigned one decoded prefix.
The probability of this latter event together with
$S_*>a\sqrt L$ tends to zero. A finite mesh in a and the
tightness from (8) now give
$$
                     (I-(S_*)_+)/\sqrt L\to0
                         \quad\text{in probability}.
$$
For moments, the same cardinality bound at each integer
$0\le r<L$ gives
$\Pr(I>(S_*)_++1+v)\ll L^4 2^{-v}$ by summation,
using $I\le L$ for the last strip. Thus the positive excess
has each fixed norm $O(\log L)$ and the negative part
is bounded by $(S_*)_+$. This proves (2) with moments.
Forgetting the grade decreases I by the conditional
information of one of at most $n+1$ alternatives, whose
tail beyond v is at most $(n+1)2^{-v}$. The stated
conclusions for the state alone follow as well.
