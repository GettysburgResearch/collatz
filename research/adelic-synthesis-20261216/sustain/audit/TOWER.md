# A quotient with predecessors at every ternary target

**PROPOSED.** The odd launches split into disjoint sequences indexed
by the number of extra halvings. Keeping just the first launch of
each sequence gives a map with the same positive cycles and the
same escape question. Its trit rows are weighted averages of the
original ones, and are also sums at just two targets one level
deeper. [Modes](MODES.md) and [Rectangle](RECTANGLE.md) use these
two descriptions for exact frequency and lattice calculations.

The two local identifications below overlap Rules One and Two of
[An Algorithm for Linearizing the Collatz Convergence, §§5.1–5.2](https://www.mdpi.com/2227-7390/9/16/1898).
We prove what is needed, keeping track of the two departure counts.
No global conclusion from that paper is used.

## 1. One representative and a nonnegative integer

Use the shortcut $T$, the odd map $S$ and the map $B$ of
[Transpose](TRANSPOSE.md), which stops just after the first
even departure. Define
$$
 \mathcal A=\{v\ge1:v\text{ odd},\ Bv\text{ odd}\},\qquad
 Qv=2v+1,\quad Pv=4v+1,\quad Dv=3v+2 .
$$
Write $W_{2j}=P^j$, $W_{2j+1}=P^j Q$. Every positive odd integer
is uniquely
$$
                  x=W_k(v),\qquad v\in\mathcal A,\quad k\ge0.   \tag{1}
$$
Indeed $P$ maps all odd integers bijectively to the residue
$5\bmod8$, which is outside $\mathcal A$. Strip this assignment
until reaching an odd integer outside that residue. If the result
is outside $\mathcal A$ it must be $3\bmod4$, since among
$1\bmod4$ the first block ends at $(3x+1)/4$. Thus it is $Qv$
for an odd v. Directly from Transpose (1),
$$
                 B(Qv)=3Bv+1=B(Dv).
$$
This gives exactly $v\in\mathcal A$. All choices were forced.
In particular $D$ bijects $\mathcal A$ to the positive odd integers
outside $\mathcal A$ congruent to two modulo three.

Write $\pi(x)=v$ in (1). For odd $w$, $S(Pw)=Sw$ and the gap
increases by two. For $v\in\mathcal A$ put $r=v_2(v+1)$ and
$z=Bv$. The two shortcut paths from $v,Qv$ reach $z,3z+1$
after $r,r+1$ ones respectively and one zero each. Since z is
odd, their next steps agree. The paths used equal numbers of
ones and the latter used one more zero. Continuing to the next
odd state gives an equal-depth odd meeting. Consequently in an
escaping component $x$ and $v$ lie in the same odd class and
$$
                             H(x)=2^k H(v).                       \tag{2}
$$

For $x\in\mathcal A$ let $a=a(x)$ and $v=F x$ be specified by
$$
                    D x=W_a(v),\qquad a\ge1 .
$$
Then $F=\pi S$ on $\mathcal A$, and on **all** positive odds
$$
 \begin{split}
  \pi S&=F\pi,\\
  S W_k(x)&=W_{k'}(v),\qquad
   k'=\begin{cases}\max(0,a-2)& k\text{ even},\\
                         a& k\text{ odd}.\end{cases}             \tag{3}
 \end{split}
$$
In fact $S(Qx)=D x$. If $a=1$, $D x=Qv$ gives $Sx=v$ by a
single halving. If $a\ge2$, $D x=P W_{a-2}(v)$ gives
$Sx=W_{a-2}(v)$ by exactly two halvings. This proves (3) and
the gap used by $W_k(x)$ is $a+k-k'$.

Every orbit with eventually periodic projection has bounded k
after the transient, hence is eventually periodic. More precisely
each F cycle has exactly one S cycle above it, of the same period.
A cycle must contain $a\ge2$ since $a=1$ gives $F x=(3x+1)/2$.
At any $a\ge2$ the parity of $k'$ is fixed, and the next update
fixes the entire index independently of the earlier k. Conversely
each S cycle projects to an F cycle by (3). Thus the two maps
have equivalent escape problems as well.

## 2. Positive inverse rows on all trits

For each target $v\in\mathcal A$ the digit $a\ge1$ specifies
exactly one inverse if $W_a(v)\equiv2\pmod3$, and none otherwise.
In the first case $x=(W_a(v)-2)/3$ belongs to $\mathcal A$.
Writing $f=a-1$ for the excess,
$$
            9x+7=2^a(3v+c_a),\quad
        c_a=\begin{cases}1&a\text{ even},\\2&a\text{ odd},\end{cases}
$$
by the geometric sum for $P^j$. The permitted excesses are
$$
\begin{array}{c|c|c}
   v\bmod3& f\bmod6&\min f\\ \hline
   0&2,3&2\\
   1&1,4&1\\
   2&0,5&0 .
\end{array}                                                     \tag{4}
$$
For each allowed f the inverse on its residue class maps onto
all ternary integers, with multiplier $2^a/3$. Thus each length-q
word fixes one terminal residue modulo $3^q$. Every residue has
ordinary representatives in $\mathcal A$, for example by imposing
$1\bmod8$ in addition.

Let $\mathcal L_q(v,t)$ count all F histories of length q ending
at v by total excess, with $\mathcal L_0=1$, and use the original
odd history series $A_q$ of [Reciprocity](../dual/RECIPROCITY.md).
For every ternary v,
$$
 \boxed{\begin{aligned}
 \mathcal L_q(v,t)
      &=(1-t)\sum_{l\ge0}t^l A_q(W_l(v),t)\\
      &=(1-t)\left[A_{q+1}((3v+1)/2,t)+t A_{q+1}(3v+2,t)\right].
 \end{aligned}}                                                 \tag{5}
$$
First use an ordinary representative in $\mathcal A$. Every
S history ending in the sequence over v has a unique initial
$W_k(x)$, where $F^q x=v$. By (3) its total excess is the F
excess plus $k-l$ when the terminal index is l. Summing with
the weight $t^l$ and summing the geometric series in k gives
the first identity. For the second use
$A_{q+1}((3v+1)/2,t)=\sum_{j\ge0} t^{2j}A_q(P^j v,t)$ by the
first inverse gap, and the same equality at $Qv$. These are
formal identities, and all arguments only read the indicated
trits of v. Each $W_l$ permutes every ternary residue ring.

The new primitive density is the image of the old one under
the same averaging. Write
$$
 \bar h_q=(3/2)^{2q}\mathcal L_q(\cdot,1/4),\qquad
 M_q=3(4+Q)(16-P)^{-1},
$$
where the operators act by precomposition at trit depth q.
Since $\sum_l t^l W_l=(1+t Q)(1-t^2P)^{-1}$ in this convention,
$$
 \bar h_q=M_q h_q,\qquad
 \bar h_q-\bar h_{q-1}=M_q(h_q-h_{q-1}).
$$
All averaging coefficients are nonnegative and sum to one.
The operator and its inverse have bounded norms on every
$\ell^p$, $1\le p\le\infty$, uniformly in depth by geometric
sums. In particular both trit tables determine each other.

## 3. Consequences at ordinary starts

In the notation of [Transpose §2](TRANSPOSE.md), let $U(i,e)$
count the members of $\mathcal A$ in cell $(i,e)$. Then
$$
  N(i,e)=\sum_{l\ge0}(l+1)U(i,e+l),\qquad
  N(i,e)-2N(i,e+1)+N(i,e+2)=U(i,e)\ge0 .                         \tag{6}
$$
Indeed (1) gives one odd launch at each extra cost above a
representative. Powers of two supply the second choice of cost.
Each synchronized minimum belongs to $\mathcal A$ by (2). Also
$H(Fx)=(3/2^a)H(x)$ and F takes odd class i to class $i+1$.
This follows from (2)–(3). Taking a least-cost predecessor of
a minimum at $i+1$ using (4) sharpens the bounds in Classes to
$$
          0\le E_{i+1}-E_i\le2,\qquad
                    \frac38 m_i\le m_{i+1}\le\frac32 m_i .
$$
An increment two requires every minimizing launch at $i+1$ to
be divisible by three.

Finally put $Z(x)=x+7/9$. The equation above (4) says
$$
 Z(Fx)=\frac3{2^a}Z(x)+
               \frac19\begin{cases}4&a\text{ even},\\
                                     1&a\text{ odd}.\end{cases}
$$
Thus, with the q-step product $g$ of these multipliers,
$Z(F^q x)/g$ increases to infinity on eventually periodic
trajectories. On an escape it increases to $H(x)$. Indeed its
ratio to $H(x)$ equals $Z(F^q x)/H(F^q x)$, tending to one by
[Edge](../rigid/EDGE.md) along the odd orbit and (1)–(3).
Explicitly $S^q x=W_l(F^q x)$ differs from $2^l F^q x$ by
$O(2^l)$, and $F^q x\to\infty$. Dominated convergence now gives
$$
 \sum_{v\in\mathcal A}\frac{\bar h_q(v)}{Z(v)^2}
         \ \downarrow\ \sum_{x\in\mathcal A\ \mathrm{escaping}}H(x)^{-2}
            =\frac34\sum_{x\ \mathrm{odd,\ escaping}}H(x)^{-2}.
$$
The last factor follows from the geometric series in (2).
A fixed v contributes a summand tending to zero. An escaping
$x\in\mathcal A$ would keep the summand at $F^q x$ at least
$1/H(x)^2$. The averaging in (5) preserves the obstruction at
moving representatives.
