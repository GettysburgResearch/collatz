# First meetings with a fixed simple path

**Explore · PROPOSED.** Use the shortcut
$T(2v)=v,T(2v+1)=3v+2$ on positive integers. At odd x put
$g(x)=v_2(3x+1)$ and $Sx=(3x+1)/2^{g(x)}$. Write
$\gamma=\log_2 3$, $Q_j(x)$ for the number of odd departures in j
shortcuts and $\Delta_x(j)=\gamma Q_j(x)-j$. Put
$$
 \alpha_0=H_2(1/\gamma)
 \quad\text{or, with the source input below,}\quad
 \alpha_0=.91041 ,
$$
where $H_2$ is binary entropy in bits.
The first choice uses elementary counting and this directory's
[Predecessors](Predecessors.md) and [Colours](Colours.md).
The improvement to $.91041$ is **SOURCE-QUALIFIED**, using
[PR 266, Omission (1)][om] including its Subspace Theorem input.

Fix a finite or infinite simple path $P=(y_0,y_1,\ldots)$ of
positive odd integers, so $Sy_i=y_{i+1}$ on the available edges
and all the $y_i$ are distinct. Let $J_i(r)$ be the set of odd
positive x **first entering the set P** at $y_i$ after exactly
r odd steps, including $J_i(0)=\{y_i\}$. We claim for
$\alpha_0<p<1$ that
$$
      \boxed{\quad
        \sum_i\left(\sup_{r\ge0}
                \sum_{x\in J_i(r)}\frac1x\right)^p\ll_p1 .
                       \quad}                                  \tag{1}
$$
The constant is independent of the path, its length and its
starting size. Different entry sites can optimize the number of
odd steps separately. For example, writing $m_i$ for the smallest
odd start entering first at $y_i$, we obtain
$\#\{i:m_i\le X\}\ll_p X^p$. The same bound holds for minima in
**any translated interval** of X consecutive positive integers,
by the record count below. In fact all the record sites, not just
minima, obey such an interval estimate.

On an escaping path we prove a stronger estimate on changes of the
inverse rows. This controls competing inverse paths with **no**
restriction on their lengths or on the size of intermediate states.
It gives a dichotomy involving only finite ternary calculations
along one ordinary orbit, but it does not preclude the escaping
case.

## 1. Records attached to one path

For a parameter $\beta$ slightly above $\gamma$ define a set
$K=K(P,\beta)$ as follows. An odd positive z first entering at
$y_i$ in l odd steps belongs to K if its successive shortcut totals
satisfy
$$
          s_a(z)=\sum_{j=0}^{a-1}g(S^j z)\le\beta a
                                \qquad(1\le a\le l).
$$
All $y_i$ belong to K. For every $p>\alpha_0$ we can take
$\gamma<\beta<2$ so close to $\gamma$ that
$$
        \#(K\cap I)\ll_p X^{p'} ,\qquad
                   \sum_{z\in K} z^{-p}\ll_p1,                 \tag{2}
$$
for some $p'<p$, uniformly over all P and all intervals I of
X consecutive positive integers. Each $m_i$ need not be a record
for the specified $\beta$ by definition alone. We give the
translated-interval argument for $m_i$ separately below.

To prove (2), use the following estimate for a sufficiently small
fixed $\epsilon>0$, $k$ large and every interval of $2^k$
consecutive positive integers,
$$
 \#\{z:\ \Delta_z(j)\ge-\epsilon k,\ 0\le j\le Ck\}
                                  \ll 2^{a k}.                   \tag{3}
$$
In the elementary version take $C=1$ and
$a=H_2((1-\epsilon)/\gamma)$, by the binomial bound at time k
and the parity bijection. In the source-qualified version take
$C=2000$, $a=.91041$ for every $0<\epsilon\le10^{-7}$, since
reducing the allowance only strengthens the condition.

At a first violation j of this barrier we have
$$
 T^j z=Lz+B,\quad 2^{-1-\epsilon k}\le L=3^{Q_j(z)}2^{-j}
          <2^{-\epsilon k},\qquad 0\le B\le Ck .
                                                                    \tag{4}
$$
Indeed the suffix multiplier following any odd step of this prefix
is at most one because j gives the smallest $\Delta_z$ so far.
Each additive term in B therefore contributes at most $1/2$.

Here are details for the simple shortcut path estimate used with
(4). For intervals of length $2^k$ let $M(k)$ be the largest
possible number of distinct states there from any simple shortcut
path. Drop at most $Ck$ final sites without the required horizon.
Use (3) for those with no violation. For the rest group by
$j,Q_j(z)$. In each of the $O_C(k^2)$ groups the images lie in
one interval of length at most $2^{(1-\epsilon)k}+Ck+2$ by (4).
For fixed j the map to later sites is injective on the simple
path. Consequently
$$
 M(k)\le C_1 2^{a k}+C_2 k^2 M(\lceil(1-\epsilon)k\rceil+1)
$$
for large k. Induction gives $M(k)\ll 2^{ak}$ since the last
term has an exponential saving. Constants may depend on the
chosen parameters.

Take $\beta-\gamma<\epsilon/(2C)$. Along the path from z in K
through first entry the displacement $\Delta_z$ stays above
$-\epsilon k$ through the first $Ck$ steps that are available
before entry. At the odd-step endpoints this follows from
$s_a(z)\le\beta a$ and $a\le Ck$. Between successive odd endpoints
the displacement never falls below the smaller endpoint value.
Even if the next endpoint lies beyond $Ck$ its odd count is at
most $Ck+1$ when needed here. Thus a violation by time $Ck$
occurs only after entry.

Expand P to a shortcut path including the intermediate halvings.
It is simple since repeating an even state would repeat its next
odd state. Of the violating z whose entry site has at least
$Ck$ steps left on this path, all the images in (4) belong to
this simple path. At a fixed $j,Q_j$ the image count is at most
$O(2^{a(1-\epsilon)k})$. For each image the possible z lie in an
interval of length $O(k2^{\epsilon k})$ by (4). For the remaining
violating z there are at most $Ck+1$ possible entry sites.
Use the same bound $O(k2^{\epsilon k})$ for the number of possible
z at fixed entry site, date and grade. Indeed the multiplier at
entry is at least $2^{-\epsilon k}$, and the additive offset
**divided by the multiplier** is a sum of at most $Ck$ terms,
each at most $2^{\epsilon k}$ by the prefix barrier before entry.
This also handles a path ending at its entry site.

Together with (3) these bounds give
$$
            \#(K\cap I)\ll k^4 2^{(a+(1-a)\epsilon)k}
$$
at $X=2^k$. Take $\epsilon$ sufficiently small, absorb the
polynomial factor and enlarge general intervals to dyadic
lengths. The second part of (2) follows by summing over octaves.

For the translated-interval assertion about $m_i$ one can take
$\epsilon$ as above. If the first violation (4) occurs before
entry, its image is a smaller odd start after stripping twos,
provided $m_i$ exceeds a fixed multiple of k and k is large.
Indeed $T^j m_i\le 2^{-\epsilon k}m_i+Ck$. This contradicts
minimality even if stripping the twos reaches the entry point.
There are only $O(k)$ smaller starts to charge directly.
A violation after entry is covered by exactly the preceding
count, using only that it is the first violation. This proves
the translated-interval claim.

## 2. A cone estimate

For fixed $\gamma<\beta<2$ use the inverse rows
$A_r(z)$ of [Predecessors §3](Predecessors.md) with this
$\beta$ in place of $9/5$. In detail these sum $3^r2^{-s_r}$
over positive inverse gaps $g_1,\ldots,g_r$ at z with
$s_j=\sum_{a\le j}g_a\ge\beta j$ for every prefix,
subject to integrality of each inverse $(2^g v-1)/3$.
We may also exclude **one prescribed first inverse gap**
at all positive lengths. Always take $A_0=1$ and
$A_r=0$ for $r<0$. We use
$$
 \sup_{z,r} A_r(z)<\infty,\qquad
  |A_{r+1}(z)-A_r(z)|\ll_{B,\beta}(1+r)^{-B}\quad(r\ge0)
                                                                    \tag{5}
$$
uniformly in odd positive z and in the exclusion.

For clarity the changes in the proof of [Predecessors (6)](Predecessors.md)
are given here. At row r put $R=2^{s_r}/3^r\ge 2^{(\beta-\gamma)r}$.
All inputs x for a fixed total lie in an interval of length
$O_\beta(R)$ at $Rz$, by the bounded intercept
$\sum_{j\ge1}3^{j-1}2^{-\beta j}$. The tail $s_r>16r$ costs
exponentially little as there. Take small fixed
$0<\rho<(\beta-\gamma)/10$ and $b=\lfloor\rho r\rfloor$.
If $s_r-\beta r\le \delta r$, with
$0<\delta<\rho(2-\beta)/4$, the first b odd steps from x
use at most $\beta b+\delta r\le(1+\beta/2)b$ shortcuts for large r.
The parity bijection gives
$O_\beta(R e^{-c_\beta b}+2^{2b+1})$ choices. The charge after
division by R and summation over totals is exponentially small.
This covers all losses on imposing the barrier at row $r+1$.

In the remaining range take $h=\lfloor\delta r/10\rfloor$.
Discard inputs with more than $4h$ shortcuts through the first h
odd steps at the same kind of exponential cost, reducing $\delta$
further if necessary. The membership test among the remaining odd
inputs in the interval depends only on the time and endpoint after h
odd steps. The untested innermost barriers are automatic by the
slack, and for $r>h$ the exclusion at the first inverse gap is
readable from the outer $r-h$ steps. Thus the signed extension sum
is bounded by [Predecessors (3)](Predecessors.md), with error
$O_{B,\beta}(r^{-B}+2^{4h}/R)$ after division by R at each total.
This proves (5) by increasing B. The case $r=0$ costs a constant.
With no first-gap exclusion, the limit of $A_r(z)$ has a uniform
positive lower bound on units modulo three, by the positive-drift
and initial-gap argument in [Predecessors §4](Predecessors.md).

## 3. Cutting at an entry

For $x\in J_i(r)$ let j give the **last** maximum of
$s_a(x)-\beta a$ through $0\le a\le r$, and set $z=S^j x$.
Then z is a member of K entering at $y_i$, say after $l=r-j$
further odd steps. The inverse path from z to x satisfies the
cone condition in §2. For fixed z and j these sources contribute
$O_\beta(1/z)$ in reciprocal weight. Indeed at total s the odd
ancestor satisfies
$$
       x=R(z-Z),\qquad 0\le Z\le C_\beta,\qquad R=2^s3^{-j}.
$$
For $z>2C_\beta$ apply (5) directly. For the finitely many
smaller z this comparison of $1/x$ with $1/R$ needs a separate
argument, given below.

Every path up to first entry, including its endpoint, has distinct
odd sites. A repetition before entry would keep the path in a cycle
disjoint from P. Thus the reciprocal sum of the odd sites on that
path is uniformly bounded. In fact any simple odd segment extends
to a simple shortcut segment and the bound $M(k)\ll 2^{ak}$ from
§1 makes the sum of all its reciprocal weights bounded, by dyadic
summation. Hence the product of all $1+1/(3v)$ over odd departures
is bounded by an absolute constant. It follows that
$1/x\ll (1/R)/z$ for every z, by multiplying the forward formulas.
This proves the desired comparison for the small z too.

At each z the length l from z to entry is fixed, so there is just
one possible $j=r-l$ at each r. Thus
$$
  \sup_r\sum_{x\in J_i(r)} 1/x
            \ll_\beta\sum_{z\in K\text{ entering at }y_i}1/z .
$$
Since $0<p<1$, taking powers and summing over i proves (1)
by (2).

[om]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Omission.md

## 4. All competing inverse rows on an escaping path

Let $P=(y_i=S^i y_0)_{i\ge0}$ with $y_0$ any fixed ordinary positive
odd start, and put $a_i=3/2^{g(y_{i-1})}$ for $i\ge1$,
$L_i=3^i/2^{s_i(y_0)}$ including $L_0=1$. For ANY positive odd y
define
$$
 h_r(y)=\sum_{S^r x=y}3^r2^{-s_r(x)},\qquad h_0=1,\quad
                         h_r=0\ \ (r<0).
$$
Here x is odd and positive. In the gap notation of §2, this is
the full unrestricted inverse row at y. It is also $3^r$ times
the probability that
$\sum_{j\le r}3^{j-1}2^{-s_j}\equiv y\pmod{3^r}$ for independent
gaps of law $2^{-g}$. This follows by peeling off the inverse
steps. The row can be computed exactly at finite r by summing
geometric progressions modulo the order of two at the required
ternary precision. Write
$$
 b_i(r)=
 \begin{cases}
 h_r(y_0),&i=0,\\
 (h_r(y_i)-a_i h_{r-1}(y_{i-1}))/L_i,&i\ge1.
 \end{cases}
$$
At positive length in the second line, this counts all inverse
words whose **first** gap differs from the one retracing the
previous edge. A word of length r and cost s has weight
$3^{r-i}2^{s_i(y_0)-s}$, its gain relative to the displayed path.
Take $b_i(r)=0$ for $r<0$.

If the orbit escapes, define the corrected height on its component
by
$$
       H(x)=x\prod_{j\ge0}(1+1/(3S^j x)).
$$
The product converges, $x\le H(x)\ll x$ by §3 and
$H(Sx)=3 H(x)/2^{g(x)}$. We claim
$$
 \boxed{\quad
   \sum_{i,r\ge0}|b_i(r)-b_i(r-1)|^p
       +\sum_{i\ge0}\big(\sup_{r\ge0} b_i(r)\big)^p
                          \ll_p H(y_0)^p .\quad}                 \tag{6}
$$
In particular the second sum permits a different optimizing
length at **each** site. For $r\ge1$ the exclusion cuts out
exactly the paths entering P earlier, since no path from any
later $y_j$ returns to $y_i$. Therefore
$$
                   b_i(r)/H(y_0)=\sum_{x\in J_i(r)}1/H(x) .
$$
The same identity holds at zero. This already bounds the second
sum by (1).

For the first sum take $\beta$ irrational in (2), so the
record cut is unique. With l denoting the entry length of z in K,
we have the exact expansion
$$
          \frac{b_i(r)}{H(y_0)}
              =\sum_{z\in K\text{ entering at }y_i}
                          \frac{A^{[z]}_{r-l}(z)}{H(z)} .        \tag{7}
$$
Use the cone rows in §2. Exclude the first inverse gap
$g(y_{i-1})$ just when $z=y_i$ and $i\ge1$. Indeed for
$z\notin P$ no prehistory of z can pass through P, by forward
invariance. When $z=y_i$ the exclusion is exactly the
first-entry condition. The inequalities on the two sides
of the cut suffice in reverse to guarantee that it is the
maximum of $s_a-\beta a$. Multiplying the corrected-height
identities gives (7). Take differences in r and use
subadditivity of the p-th power on nonnegative numbers.
Then (5) bounds the total contribution from z by
$O_p(H(z)^{-p})$ after normalization. Sum using (2).
This proves (6).

For instance for each $i\ge1$ define $D_i$ to be the infimum
of $s-s_i(y_0)-(r-i)\gamma$ over competing words of arbitrary
positive length r. Then
$$
               \sum_{i\ge1} 2^{-pD_i}\ll_p H(y_0)^p .           \tag{8}
$$
Consequently every fixed upper bound on this extra cost holds
at only finitely many i. Even allowing a bound $\lambda\log_2 i$
with $0<\lambda<1/p$, the corresponding i have upper count
$O_{p,y_0}(N^{p\lambda})$ through N. The total row bound also
controls multiplicity among the competitors.

For comparison a positive orbit that reaches **any** cycle has
$L_i$ decreasing exponentially up to fixed factors, by the
strictly positive intercept of a lap. Already at length one a
competing word of cost at most four is available at every $i\ge1$.
Indeed the previous edge gives a legal gap and any positive
gap of the same parity is legal. More strongly, at all sufficiently
large lengths r there is a uniform lower bound
$b_i(r)\gg1/L_i$. Among the three gaps of the permitted parity
through six, two lead to units by reduction modulo nine, and one of
these differs from the previous gap. Append the unrestricted choice
from the cone of §2 there, using its lower bound on units.
Thus for **any** schedule $r_i\to\infty$, escape gives
$\sum_i b_i(r_i)^p<\infty$, whereas every eventually periodic
orbit gives exponential growth of $b_i(r_i)$ up to a lower bound.
The latter conclusion includes a hypothetical nonstandard cycle.
We have no proof of divergence on every positive orbit.

## 5. A uniformly converging array on the whole line of grades

Continue to assume escape. For any d in $\mathbb Z$ define
$$
  U_i(d)=\frac{h_{i+d}(y_i)}{H(y_i)},\qquad
  U(d)=\sum_{x:\ S^{j+d}x=y_j\ \text{for all large }j}\frac1{H(x)} ,
$$
summing over positive odd starts only. In $U_i$ the row convention
at negative depths matters. The functions $U_i$ increase to U
pointwise because once a path has reached a site of P it follows
P forever. More precisely the pointwise increments are
$b_i(i+d)/H(y_0)$, with $U_{-1}=0$. By (6) we obtain
$$
 \boxed{\quad
     \sum_{i\ge0}\|U_i-U_{i-1}\|_\infty^p
         +\sum_{d\in\mathbb Z}|U(d)-U(d-1)|^p\ll_p1 .\quad}    \tag{9}
$$
Here the second term uses (6) and subadditivity as in (7).
In particular the convergence is **uniform for all d**. By (7)
and (5) each $U_i$ has a finite limit at $+\infty$ and vanishes
far enough to the left. It follows that
$$
        U(-\infty)=0,\qquad U(+\infty)>0 .
$$
For positivity use the lower bound at the unit $y_1$. For
each i the limit of $U_i$ at $+\infty$ equals
$\lim_{r\to\infty} h_r(y_i)/H(y_i)$, giving also
$$
     U(+\infty)=\lim_{i\to\infty}\frac{1}{y_i}
                           \lim_{r\to\infty} h_r(y_i).
$$
Indeed $H(y_i)/y_i\to1$ by product convergence along P.
The proof supplies no uniform date for the last display. In (6)
the large increments could occur at isolated very late sites.

The all-clock inverse comparison in
[PR 223, Mixed gain rays][mixed] concerns a minimizer of H.
Here the reference start is arbitrary and the estimate on the
total weight of the competitors uses disjoint first entries.
[PR 266, Representatives][rep] uses the same unrestricted
trit row at a single positive address, with a strict-cone
decomposition. The estimates here concern coupled rows along
the entire chosen path. The first unsupported step for an escape
exclusion is a lower argument forcing competing rows to violate
(6), for example via a nonsummable sequence in (8). Bounds
on ordinary positive orbits that only rule out an additional
cycle would leave this step open.

[mixed]: https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/MIXED_GAIN_RAYS.md
[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-escape/Representatives.md
