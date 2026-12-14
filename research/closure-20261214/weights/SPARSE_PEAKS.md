# The unresolved losses lie on a sparse set of trit addresses

**Elementary proposed theorem.** Use [PEAK_CHARGES](PEAK_CHARGES.md)
with its notation for the sum $F(Y)$, the short sum $F_r(Y)$, the
computable baseline $J$ and the loss $L_k$ when the vertex $6k+2$
is inserted. We isolate a fixed decidable set $E$ on which the
remaining loss question is exact. All cancellations outside $E$
already have their required logarithmic main term, with a constant
term and power error. No natural density or trit mixing input is used.

## Statement

For $K=2^l$, $K\le k<2K$ use $q=\lfloor\log_3 K\rfloor$.
Place $k$ in $E$ precisely when there exist integers
$1\le s_1<\cdots<s_q\le l$ with
$$
             6k+2\equiv\sum_{i=1}^q 3^{i-1}2^{-s_i}
                                       \pmod{3^q}.                  \tag{1}
$$
Thus only the trit address is tested, with $q$ reverse odd gaps and
total shortcut clock at most $l$. Include the empty word for $q=0$.
Writing $h=H_2(\log_3 2)<1$ in bits, one has
$$
          \#(E\cap[1,X])\ll X^h/\sqrt{1+\log X}.                \tag{2}
$$
There is an effectively computable constant $C$ and an absolute,
effective $\eta>0$ such that
$$
   F(Y)+\sum_{k\in E,\ 6k+2<Y}L_k=C+O(Y^{-\eta}).                 \tag{3}
$$
Equivalently, by the exact birth formula, for integer $Y\ge3$,
$$
          \sum_{k\notin E,\ 6k+2<Y} L_k
                   =\sum_{3\le n<Y}\phi(n)-C+O(Y^{-\eta}).
$$
In particular the nonnegative series on $E$ converges, and
$$
      \boxed{\displaystyle\quad
              \sum_{k\in E} L_k + D=C-J.\quad}                  \tag{4}
$$
Here $D$ is the sum of all escaping maximum tolls and the lap tolls
of all nonstandard cycles. Thus proving $\sum_{k\in E}L_k\ge C-J$
would settle Collatz. That lower bound remains open. There is no
effective tail estimate here for the *exceptional* sum. The powers
in the other estimates can be extremely small.

The link to [START §1](../START.md) is the same reverse address.
In (1) the test only prescribes an upper bound on a short total clock.
There is no probability-weighted tail conjecture in the proof.

## 1. What the address excludes

Write $n=6k+2$. Just before inserting $n$, the tree $A$ exits at
$n$ via $a=4k+1$. If some path in it takes at least $l$ steps to
exit, take just the last $l$ from $x<n$. Writing $p=Q_l(x)$ gives
$$
                n\le 3^p2^{-l}x+(3/2)^l.
$$
If $p<q$ the first term is at most $n/3$ and the second at most
$K$, impossible. Reading the first $q$ odd departures in reverse
order gives exactly (1), by expanding the affine formula. Thus
outside $E$ the entire tree $A$ has depth less than $l$.
Each possible word requires a single residue of $n$ modulo $3^q$,
giving $O(1)$ values of $k$ in this octave since $3^q>K/3$ and
$\gcd(6,3^q)\le3$. There are $\binom lq$ words. Stirling's bound
and geometric summation give (2).

For a hypothetical escaping start, every sufficiently high new
maximum that is an even peak is among these addresses. Indeed the
trajectory from the fixed start to $n$ must have taken at least
$l$ steps by $T^i x+1\le(3/2)^i(x+1)$. At a new maximum the earlier
states lie below $n$ and the last shortcut was odd.

## 2. Short paths cannot carry much weight on a sparse set

In this octave use $r=l$ and keep this same $r$ as the graph height
varies. An exit path of length $j\le l$ ending at $y\in[6K,18K]$
can only start at an $x<18K$ when counted below such a cutoff.
For any fixed $\theta>0$, some $c=c(\theta)>0$ gives
$$
  \sum_{\theta l\le j\le l}
  \ \sum_{x<18K:\ T^j x\in[6K,18K]}1/x\ll K^{-c}.             \tag{5}
$$
Throughout we may take $l$ sufficiently large. Here is a proof
even for clocks exceeding the available low bits of $x$.
On $2^b\le x<2^{b+1}$ the maximum growth bound forces
$b\ge(1-\log_2(3/2))l-O(1)$. If $j\le b$, the affine formula as
above gives $3^{Q_j}2^{-j}\ge5/18$. If $j>b$, then
$$
            T^b x+1\ge 6K(2/3)^{j-b}\ge6\cdot2^b,
$$
so $3^{Q_b}2^{-b}$ is again bounded below by an absolute positive
constant. For $d=\min(j,b)$ the first $d$ parities are fair on the
full octave. The square-root moment
$((1+\sqrt3)/(2\sqrt2))^d\le\rho^d$, $\rho=0.966$, bounds the
fraction by $O(\rho^d)$. The weight of a whole octave is bounded,
and summing over $O(l^2)$ pairs gives (5).

For an external endpoint $y$ and graph height $Y\le y$, write
$M_j(y;Y)$ for the maximum path toll to $y$ from inside the graph
using at most $j$ steps, zero if none. For $Y=y$ abbreviate to
$M_j(y)$. The integer $x$ and remaining date $i$ determine the
external endpoint, regardless of which height was used. Consequently
(5) bounds the sum of all contributions with at least $\theta l$
departures left, choosing at most one path per endpoint. This gives
two useful consequences.

* Uniformly for $6K\le Y\le12K$, one has
  $F_l(Y)=J+O(K^{-c})$ for some $c>0$. For the first
  $r_0=\lfloor l/4\rfloor$ steps read backwards use
  [PEAK_CHARGES (1),(7)](PEAK_CHARGES.md), since $5^{r_0}\le Y$.
  For the possible increase from $r_0$ to $l$, apply (5).
* For every $\delta>0$ and every set $S\subset[6K,12K]$ of at most
  $O(K^{1-\delta})$ integers,
  $$
                  \sum_{n\in S}M_l(n)\ll_\delta K^{-c_\delta}.   \tag{6}
  $$
  Indeed the first $\lfloor\theta l\rfloor$ reversed steps cost
  $O((3/2)^{\theta l}/K)$ per endpoint by the affine formula.
  Choose $\theta>0$ small in terms of $\delta$ and apply (5) to
  the remaining terms.

## 3. A local witness at the receiving vertex

For a peak $n=6k+2$ let $b=3k+1=n/2$, and let $B$ be the component
containing $b$ before the insertion. Put
$$
       t=\lfloor l/64\rfloor,\qquad
       d=\lfloor t/100\rfloor,\qquad
       \nu=\log2-\tfrac12\log3 .
$$
Outside $O(K^{1-c})$ values of $k$ in this octave, the following
holds if the path from $b$ does not exit in its first $t$ steps.
There is an $i\in[t/2,t]$ and a positive $p<n$ with
$$
  T^i b=Tp=v,\qquad
       \phi(p)-\sum_{j<i}\phi(T^j b)
                        \ \ge\ c_1 e^{\nu t/4}/K               \tag{7}
$$
for some absolute $c_1>0$. Thus the old incoming alternative is
shorter than the path from $b$ and gives it a positive toll deficit.

To prove this, write $T^i b=A_i b+\beta_i$ with slopes along this
**forward** path. The first $t$ parities are independent fair bits
for uniform $k$ in the octave, since $k\mapsto 3k+1$ is invertible
modulo $2^t$. By the binomial tail bound except for a fraction
$O(e^{-ct})$ one has $A_i\le e^{-\nu t/4}$ for all $t/2\le i\le t$.
Since $\beta_i\le(3/2)^t$, every such $v=T^i b$ is
$O(K e^{-\nu t/4})$.

We claim that except for another fraction $O(e^{-ct})$, some such
$i$ satisfies
$$
                T^i b\equiv2\pmod3,\qquad \beta_i\le1/4 .
$$
Here is an explicit drift argument. For the update
$\beta'=(3^e\beta+e)/2$ with a fair bit $e$,
$$
       \mathbb E\sqrt{\beta'}\le\rho\sqrt\beta+1,\qquad
       \mathbb E\sqrt{\beta_{j+r}}\mid\beta_j
                    \le\rho^r\sqrt{\beta_j}+C_0,
      \qquad C_0=1/(1-\rho).
$$
For the second bound take the conditional expectation given the
bits already used. The trit state stays a unit since $b\equiv1$,
an odd step gives class 2 and an even step flips the unit class.
Fix $D_0>2C_0/(1-\rho)$ and choose a fixed block length $s\ge2$
with $D_0^2/2^{s-1}\le1/4$. At any block start with
$\sqrt\beta\le D_0$, $s$ even steps witness the claim in one of
their last two positions. Thus the probability of a witness is at
least $2^{-s}$. Put $V=M+\sqrt\beta$ with $M>2^s(C_0+1)$.
In this bounded range the expected value of $V$ after a block,
counted only on no witness in that block, is at most $V-1$.
For $\sqrt\beta>D_0$ it is at most
$V-(1-\rho)\sqrt\beta/2$ by the drift alone. Both represent a
uniform factor strictly below one. Start after $\lceil t/2\rceil$
steps with bounded expected $V$, and iterate over the full blocks
remaining. This proves the claim.

At such an $i$ use $p=(2v-1)/3$. It is odd and positive, and inside
the graph by the no-exit condition. The two path tolls to $v$ have
difference
$$
           \log\frac{v-\beta_i}{v-1/2}\ \ge\ \frac1{4v},
$$
which proves (7).

## 4. Comparison of the actual and short losses

Define $L_k^{(l)}=F_l(n)-F_l(n+1)$ for $n=6k+2$.
One always has
$$
                  0\le L_k^{(l)}\le M_l(n).
$$
Indeed at most the old exiting score of $A$ disappears. Any newly
admissible path to an exit via $n$ uses portions of total score
at most the two old maxima. If $A=B$, the tree instead becomes
cyclic and is omitted from $F_l$.

We show that $L_k^{(l)}=L_k$ except for $O(K^{1-c})$ peaks.
First discard peaks where $A$ has depth at least $d$. There are
$O(K\rho^d)$: each gives a start $x<12K$ with
$T^d x=n$, so $3^{Q_d}2^{-d}\ge5/12$ by the affine formula.
Apply the square-root moment on the $12K$ inputs, a union of
complete periods. At the remaining peaks
$$
            M_A=M_l(n)\ll (3/2)^d/K.
$$

If $b$ exits within $t$ steps and $B$ has depth greater than $l$,
discard the peak as well. The possible external endpoints of $B$
are in $[6K,18K]$ and have a predecessor $x<12K$ at distance $l$.
As just proved their count is $O(K\rho^l)$. Each has at most
$2^{t+1}$ possible $b$ reaching it within $t$ steps, giving a power
saving since $2^{1/64}\rho<1$. If $b$ exits within $t$ steps, the
case $A=B$ is impossible for large $K$: a cycle created through $n$
would have length $j\le t+1$. At any vertex $v$ on such a cycle,
$v=A_jv+\beta_j$ with $1-A_j\ge2^{-j}$, so $v\le3^j<n$.
In the remaining fast-exit case both old trees and their new union
have depth at most $l$, since $d+1+t\le l$. The losses agree.

Finally suppose $b$ does not exit within $t$ steps. Discard the
exceptions in §3. For a cyclic $B$ both losses equal $M_A$.
Otherwise let $j>t$ be the exit time of $b$. Then $A\ne B$ by
the depth bound on $A$. The old path from $p$ of (7) reaches the
same exit in $1+j-i\le j$ steps and has greater toll than
$P_B(b)+M_A$ for large $K$, since
$(3/2)^d=o(e^{\nu t/4})$. Thus no newly joined path can improve
the full maximum at $B$. Nor can it improve the short maximum:
when $j\le l$ the better old path also has length at most $l$,
and when $j>l$ no path through $n$ can qualify. This proves the
asserted equality outside the discarded set.

On the complement of $E$ one has $L_k\le M_l(n)$ even on discarded
peaks by §1. The set $E$ itself is sparse by (2). Applying (6) to
both exceptional sets gives
$$
  \sum_{K\le k<2K}
      \left|L_k^{(l)}-1_{k\notin E} L_k\right|\ll K^{-c}.          \tag{8}
$$
This step does not bound the actual losses on $E$ by their short
versions.

## 5. Summation

At odd insertions $n$, the difference between the full birth
$\phi(n)$ and the increment of $F_l$ is $M_l(n)-M_{l-1}(n)$.
It is zero unless a tree already exits at $n$ at depth at least $l$.
Their total in $[6K,12K)$ is $O(K^{-c})$ by (5), using the
departure at distance $l$. The other even insertions besides peaks
contribute zero. On every subinterval of these heights, the
oscillation of $F_l$ between its endpoints is $O(K^{-c})$ by §2.
By (8), replacing the increments by the true births and the losses
outside $E$ costs the same order. Thus
$F(Y)+\sum_{k\in E,\ 6k+2<Y} L_k$ has oscillation $O(K^{-c})$
on $6K\le Y\le12K$. Sum the geometric bounds to obtain (3).
All parameter choices and geometric, binomial and drift bounds above
can use effective constants. Taking the limit and using
[PEAK_CHARGES (2)](PEAK_CHARGES.md) gives (4).

[check_sparse_peaks.py](check_sparse_peaks.py) compares (1) to
direct inverse histories and checks the loss comparisons on finite
graphs.
