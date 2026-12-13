# Cancellation at every growing distance from the units

**PROPOSED written theorem.** The external input is the proposed
[PR 234, Quantitative counting](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/waves/QUANTITATIVE.md).
We use its consequence
[Coefficient §§1–4](https://github.com/GettysburgResearch/collatz/blob/85e0e791ee2021a2570f1882660a49d38cb4b568/research/integer-fibres-20261212/waves/COEFFICIENT.md),
with changes in the parameters and in the treatment of the errors
detailed below. We also use the classical finite irrationality measure
of $\log_2 3$. There is no statistical assumption on an orbit.

Use either of the pairs
$$
 (b,\alpha)=(2,\log_2 3),\qquad (b,\alpha)=(3,-\log_3 2).
$$
The angles $u_i\in[0,1)$ for $0\le i<N$ obey
$$
 u_{i+1}=u_i+\alpha+\epsilon_i\pmod1,\qquad y_i=b^{u_i}.
$$
Fix $\eta>0$. Let $S\to\infty$, $N\ge S^\eta$ and suppose
$$
                   \frac{S}{N}\sum_{i<N-1}|\epsilon_i|=o(1).
                                                                    \tag{1}
$$
With $e(t)=\exp(2\pi\mathrm i t)$ we have
$$
 \boxed{\quad
       \frac1N\sum_{i<N} w_i e(\pm S y_i)=o(1).
       \quad}                                                       \tag{2}
$$

One can take $w_i=1$, or $w_i=e(i\theta)\mathbf1_I(u_i)$ uniformly
over $\theta\in\mathbb R$ and intervals I. More generally, let
$L=\log S$, $n=\lfloor L/10\rfloor$, with natural logarithms.
It suffices that $|w_i|\le1$ and for every fixed $\xi>0$, all but
$o(N)$ of the words $(w_i,\ldots,w_{i+n-1})$ can be approximated
to within $\xi$ in maximum norm by a list of $\exp(o(n))$ words
in the closed unit disc. This version allows further products with
interval cutoffs as well. All conclusions are along arbitrary
sequences satisfying the indicated hypotheses.

For consecutive **odd** states $2^{a_i}x_{i+1}=3x_i+1$, take
$u_i=\{\log_2(x_i/c)\}$ for any common $c>0$ that may vary with S.
The increment errors are $\log_2(1+1/(3x_i))$. For the **shortcut**
map $T(2z)=z$, $T(2z+1)=3z+2$, use $u_i=\{\log_3(x_i/c)\}$
and the other pair. On even steps the error is zero. Thus (2) holds
whenever $N\ge S^\eta$ and
$$
             S\to\infty,\qquad
           S=o\left(\frac{N}{\sum_{i<N}1/x_i}\right).
$$
In particular for a floor $x_i\ge X\to\infty$, $N\ge X^\eta$,
one can take **any** $1\ll S=o(X)$ tending to infinity. No upper
height or distinctness is assumed. On a primitive odd cycle of p
terms and total clock A, we have
$$
           A-p\log_2 3=\sum_i\log_2(1+1/(3x_i))
                   \asymp\sum_i1/x_i.
$$
The harmonic mean is then $\asymp p/(A-p\log_2 3)$ and is at
most a fixed power of p by the same finite irrationality measure.

## Strategy

In the proof S serves as both the test frequency and the angular
scale. For any fixed p, a mean of magnitude at least p at S forces
a mass $S^{-o(1)}$ of the launches on which $\asymp L$ **different**
frequencies have mean absolute Fourier coefficient bounded below.
The whole list comes from one short window. Its signed sums are
separated by more than one. A Riesz product therefore forces
$\exp(c p_1^{2r} L)$ in a separated r-th moment for some $p_1>0$
depending only on p, at every fixed even r.

To beat this for arbitrarily small p, a moment bound with defect
$\exp(-c r)$ for one fixed c need not suffice. Sections 1–3 give
a defect at most $\exp(-A r)$ for **every** fixed A and all
sufficiently large even r. The key is to measure the available number
of successive estimation steps by $\log(L/k)$ for gap k, rather
than $\log L$. The separation and Riesz product are in §4.

## 1. Permitting errors bounded on average

For §§1–3 assume only $\sum|\epsilon_i|\le N/S$.
Write
$$
   D(v)=\sup_I\left|N^{-1}\sum_{i<N}\mathbf1_I(u_i)e(v y_i)\right|,
$$
where I ranges over half-open subintervals of $[0,1)$.
We detail the changes to Coefficient needed for the average bound.

The angular interval discrepancy is $O(S^{-a})$ for some
$a>0$. Indeed average over translations $0\le h<H$ with
$H=\lfloor S^{\min(\eta,1)/3}\rfloor$. End effects cost
$O(H/N)$. Uniformly for fixed $h<H$, the accumulated signed error
$E_{i,h}=\sum_{i\le j<i+h}\epsilon_j$ has mean absolute value
at most $H/S$ over i, taking missing increments zero. Thus replacing
the angles by $u_i+h\alpha$ modulo one costs exceptions of proportion
$\le (H/S)^{1/2}$ and enlarges the testing interval by at most
$(H/S)^{1/2}$ at either end. In the joint average over i and h
the ideal rotations have discrepancy $O(H^{-c})$ for fixed
$c>0$ by the Dirichlet approximation argument of Coefficient §1.
This proves the assertion. In particular for $|v|\ge1$,
$$
                   D(v)\ll |v|^{-1}+|v|S^{-a}.                      \tag{3}
$$

The single frequency implication (5) of Coefficient is unchanged.
Write $k=\log(S/|v|)$. For fixed $B,C_1,\lambda$ as there, if
$k$ is sufficiently large, $k\le\lambda L$, $d\ge1$, $d/k$
sufficiently small and $D(v)\ge e^{-d}$, one obtains $v'$
with $D(v')\ge e^{-d'}$ where
$$
    2k-C_1d\le k'=\log(S/|v'|)\le(B+2)k,\qquad d'\le2d+C_1.        \tag{4}
$$
In its proof each lag is at most $JQ$. At the angular boundaries
and wrap use a neighborhood $(JQ/S)^{1/2}$, with a further
exceptional proportion $\le(JQ/S)^{1/2}$ from accumulated errors.
On the remaining rows the **average** phase error is
$O(|v|JQ/S)$ by the mean absolute bound. The change in angular
cost is a power saving, affordable after decreasing $\lambda$.
The same argument for the power sized shifts of Coefficient (6)
gives, for every fixed $0<\lambda_0<1/2$,
$$
                 D(v)\le e^{-c_{\lambda_0}L}
       \qquad(\lambda_0 L\le k\le L/2).                            \tag{5}
$$
One may similarly replace the upper endpoint by $(1-b_0)L$ for
any fixed $0<b_0<1/2$.

### The simultaneous estimate

Use exactly the packets of Coefficient §2. Thus $m$ tests
$z_j\in[V,2V)$ have $D(z_j)\ge e^{-d}$, $V=S e^{-k}$,
$k\le\lambda L$, $k\to\infty$, $d=o(k)$ and $\log m=O(k)$.
Take $H=\lfloor e^k\rfloor$, $w=e^{-k+u}$, $0\le u\le k/4$.
Each translated test is
$z=z_j b^{\{h\alpha\}-p}$ for $0\le h<H$, $p=0,1$.
Group them by intervals of length at most $Vw$ and split into
packets of size at most $\lceil mHw\rceil$ as there. The claim
for pairs belonging to common packets is still
$$
          \sum_{\rm pairs}D(z-z')
                \gg e^{-2d}m^2H^2w/(1+k)^6.                       \tag{6}
$$

In the replacement of the angular cutoffs take neighborhoods of
size $(H/S)^{1/2}$. As before the total cost after normalization
is $O((H/S)^{1/2}+S^{-a}+H/N)$. Clip $E_{i,h}$ to $[-1,1]$
in the residual, which is exact outside the same exceptions.
For an interval center Z put
$$
         R_{i,h}=e\big(Z y_i(b^{\operatorname{clip}(E_{i,h})}-1)\big).
$$
Replacing z by Z in this factor costs $O(VwH/S)=O(w)$ on average,
using $|b^{\operatorname{clip}(x)}-1|\ll |x|$. Each triple occurs
once, so this estimate requires no conditioning on a packet.
The errors are $o(e^{-d})$. For each i an upper bound for the
variation in h of this factor, simultaneously for all packets, is
$$
           V_i=C V\sum_{i\le j<i+H}|\epsilon_j|,
           \qquad N^{-1}\sum_i V_i\ll1.                            \tag{7}
$$

We explain why only the first moment in (7) is needed. In a packet
put its elements in order of h with arbitrary fixed tie breaking.
Extend the list of residuals by the last value to a power of two.
Expand it as a sum of dyadic interval indicators. At the root take
the first value. At each child take the value at its left endpoint
minus the value at the left endpoint of its parent. This is exact
by telescoping on each branch. All left child coefficients vanish.
At a fixed level the absolute values of the other coefficients sum
to at most $V_i$ by disjointness of the parent intervals. Each has
modulus at most two. The sum of squares over all levels, including
the root, is $O((1+k)(1+V_i))$.

The lower and upper angular endpoint restrictions each split into
$O(1+k)$ dyadic indicators in their respective orders, as in
Coefficient. With $a_j$ the witnessing unit scalars, Cauchy bounds
the modulus of the packet contribution at i by
$$
 C(1+k)^{3/2}(1+V_i)^{1/2}
   \left(\sum_{\rm boxes}
       \left|\sum_{(j,h,p)\in\mathrm{box}} a_j e(z y_i)\right|^2
   \right)^{1/2}.
$$
Here the boxes range over all intersections of dyadic intervals
in the three orders and are independent of i. Apply Cauchy over
i with normalized counting measure and over the $O(1/w)$ packets
with counting measure. The squared first factor costs
$O((1+k)^3/w)$ by (7). In the expanded second factor each pair
occurs in $O((1+k)^3)$ boxes and the average of its exponential
has modulus at most $D(z-z')$. The original translated sum before
division by $mH$ had modulus $\gg e^{-d}mH$ after averaging in i.
This proves (6).

## 2. A stronger estimate with a prescribed proportional gap

For each fixed $A\ge1$ we claim
$$
          D(v)\le \exp(-A K/P)
       \quad\text{if}\quad K\le k\le L/2,\quad
     P=\log(2L/K)\to\infty,\quad K\ge P^4.                         \tag{8}
$$
In particular for every sufficiently small **fixed** $\delta>0$,
the estimate holds at $K=\delta L$, $P=\log(2/\delta)$, for all
sufficiently large S depending on $\delta$. Otherwise take failures
at fixed $\delta$ tending to zero and choose S for each failure so
large that $K\ge P^4$. This contradicts (8).

We give the parameter changes through the proof of Coefficient
§§3–4. In a group of R steps write $k_0,d_0$ for the initial gap
and the initial negative log threshold. The parameter P is the
one in (8) throughout the proof. Replace the additive overhead
$P^2$ in Coefficient (9) and its subsequent uses as **overhead** by
$$
         U=P^2+\log^2(2k_0).
$$
Keep $W=P^2$ in the counting estimate. The hypothesis for a group is
$$
     K\le k_0\le L/P^{C_R},\qquad k_0/P\le d_0\le k_0/\sqrt P,
            \qquad D(v_0)\ge e^{-d_0},\quad |v_0|=S e^{-k_0}.
$$
As in that proof $C_R$ is chosen sufficiently large after R
is fixed. The following verifies the estimates that might depend
on the former identity $P=\log L$.

* At a continued step $1.8 k_j\le k_{j+1}\le 3k_j$ and
  $d_{j+1}=2d_j+U$. Hence
  $d_j=2^j(d_0+O(U))=o_R(k_j)$,
  $U/d_0=o(1)$ and $k_0 U/d_0^2\le1+o(1)$.
  Indeed $P^2\log^2(2k_0)/k_0=o(1)$ for $k_0\ge P^4$.
  Also $\log(2k_j)=o_R(U)$.
* For the signed lists, use the same
  $T=\lceil\exp(C'_R k_0)\rceil$ and thresholds
  $\tau_j=T^{-W^{a_j}}$. The fixed exponents $a_j$ and the
  separation proof of Coefficient §3.2 use only R and the
  counting input. Take $C_R>2a_R+2$. Then
  $\log T\cdot W^{a_R}=o_R(L)$, so every retained frequency
  has gap at most $L/2$. In the count for a fixed first parent,
  the logarithmic bound from Quantitative counting is
  $O_R(\log(W\log(2T))+\log T/W)=o_R(d_0)$ by $d_0\ge k_0/P$.
  The exceptionally small pairs thus number
  $\le mH\exp(o_R(d_0))$. The bound $O_R(m^2H)$ for pairs
  with a small subsum and the $O(H)$ multiplicity bound per
  ordered list class use no change.
* Apply (6) with $u=40d_0$ initially and $u=d_j/R$ later.
  The initial family is a singleton, the later sizes are
  $m=\lceil e^{4d_j}\rceil$. As in Coefficient §3.3 the
  exceptionally small pairs are negligible since
  $\log m+u-2d_j\ge 2d_j$. A remaining pair of size
  $D(z-z')\ge e^{-2d_j+u/2}$ gives an early exit. Absent
  such an exit the other pairs with a small subsum are
  negligible since $\log(2k_j)=o_R(u)$. Pairs contributing
  less than $e^{-2d_j-U}$ are negligible by
  $\log(2k_j)=o_R(U)$. A surviving gap exceeding
  $3k_j-\log2$ gives the other early exit. Otherwise the
  logarithm of the number of ordered list classes available in
  one dyadic bin is at least
  $2\log m+u/2-O_R(\log(2k_j))>4(2d_j+U)+1$.
  Thus the same sizes can be retained at the next stage.
* The normalized loss $\sum_{j<R}u_j/2^{j+1}$ is at most
  $20d_0+(d_0+U)/2\le21d_0$. Including dyadic rounding, a
  full group gives new gap $k'\ge 2^R(k_0-22d_0)$ and new
  threshold $d'\le 2^R(d_0+U)$. It follows that
  $k'/d'\ge k_0/d_0-100$. Either early exit after step j
  gives $k'/d'\ge k_0/d_0$ for large P. For the strong
  correlation exit use
  $d'\le 2^{j+1}(d_0+U)(1-1/(4R))$ with
  $d_0/k_0,U/d_0=o_R(1)$. For the large gap exit the last
  step gains a factor $3-o(1)$ in gap against $2+o(1)$
  in threshold. The gap always increases by at least 1.7
  and for a full group by at least $1.7^R$, in multiplicative
  terms.

If (8) fails, start with $d=A k/P$, so the ratio $k/d=P/A$.
Choose R such that $100/(R\log 1.7)<1/(4A)$. Apply these groups
until the gap exceeds $L/P^{C_R}$, increasing d to $k/P$ whenever
it is smaller. This adjustment resets the ratio to P. Only full
groups can lose in the ratio, and their count is at most
$P/(R\log 1.7)$ because $\log(L/K)\le P$. The ratio stays at
least $3P/(4A)$, justifying the hypotheses on d. Then use (4)
while $k<\lambda L$, decreasing $\lambda$ so $(B+2)\lambda<1/2$.
Each such step multiplies the gap by at least 1.7 and loses
$O(1+k/d^2)=O(1)$ in the ratio, since $d\ge k/P$.
There are $O_R(\log P)$ such steps. The resulting ratio is
at least $P/(2A)$, contradicting (5). This proves (8).

## 3. A separated moment bound with arbitrarily fast exponential improvement

For any complex weights with $N^{-1}\sum_i |f_i|^2\le1$ put
$$
                  G(v)=N^{-1}\sum_i f_i e(v y_i).
$$
For any 1-separated finite set $\Lambda\subset[-S L,S L]$ and
every fixed $A\ge1$, for all sufficiently large fixed r depending
on A, we claim
$$
                   \sum_{v\in\Lambda}|G(v)|^r
                        \le S^{\exp(-A r)}                           \tag{9}
$$
for all sufficiently large S depending on r and A. We adapt
[PR 232, Restriction §2](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md).

For any fixed $C\ge1$ there is a sufficiently small
$0<\delta_*<1/8$ such that at each fixed $0<\delta\le2\delta_*$
the following holds eventually. Put
$$
    q(\delta)=C\delta/\log(2/\delta),\qquad
    \zeta=S^{-q(\delta)},\qquad B_0=\zeta^{-3},\quad W_0=S^{1-\delta}.
$$
We may ensure $5q(\delta)\le\delta$ and
$$
                D(v)\le\zeta^2/2
                 \qquad (B_0\le |v|\le W_0).                       \tag{10}
$$
For $|v|\ge S^{1/2}$ this follows from (8) at $K=\delta L$
and coefficient $3C$. For $S^{a/2}\le |v|\le S^{1/2}$ use
(5) with its extended range and fixed $b_0=a/2$, decreasing
$a$ to below $1/2$ if needed. Below that use (3), which gives
$O(\zeta^3+S^{-a/2})$. These two uses may require further
decreasing $\delta_*$, independently of S.

In each interval of length $W_0$ a $B_0$-separated subcollection
of the points where $|G|\ge\zeta$ has size at most $2/\zeta^2$.
Indeed orient the unit vectors $(e(v y_i))_i$ in normalized
$\ell^2$ to have real inner product at least $\zeta$ with
$(\overline{f_i})_i$. Their pairwise inner products are at most
$\zeta^2/2$ in modulus by (10), so the squared norm of their sum
gives the bound by Cauchy. A maximal such collection covers the
large points within radius $B_0$. Count the 1-separated points in
each such interval and sum over $O(L S^\delta)$ original intervals.
This gives
$$
          \#\{v\in\Lambda:|G(v)|\ge S^{-q(\delta)}\}
                 \ll L S^{\delta+5q(\delta)}\le L S^{2\delta}.      \tag{11}
$$

Take $C=20(A+1)$, $\delta_0=\exp(-A r)/8$ and double
$\delta_j$ until $\delta_m\in[\delta_*,2\delta_*]$.
For large r we have $r q(\delta_j)\ge 6\delta_j$ at all
these levels, and $r q(\delta_m)>2$. The largest values contribute
$O(L S^{2\delta_0})$ by (11) and $|G|\le1$. Those between the
thresholds for j and $j+1$ contribute
$O(L S^{4\delta_j-rq(\delta_j)})$. The remainder contributes
$O(SL\,S^{-r q(\delta_m)})$. There are only finitely many
levels for fixed r, all chosen before S tends to infinity. This
proves (9).

## 4. Recording a window and applying a Riesz product

Assume along a subsequence that the left side of (2) has modulus
at least $p>0$. Absorb the negative sign by conjugation and
rotate the weights by a common scalar of modulus one so the
real part is at least p. For a uniform launch i, the real part of
$$
                \frac1n\sum_{0\le h<n} w_{i+h} e(S y_{i+h})
                                                                    \tag{12}
$$
has mean at least $p-o(1)$ after dropping the last n launches.
Here and below missing increments can be set to zero.

Except on $o(N)$ launches the following records can be made using
only $\exp(o(n))$ possibilities in total.

1. Record $B_h=\lfloor u_i+h\alpha\rfloor$ for $0\le h<n$.
   There are $O(n)$ possible vectors since each entry has at most
   one jump as $u_i$ runs over $[0,1)$. We can assume that these are
   the actual wrap indices for $u_i+h\alpha+E_{i,h}$ too. Indeed
   $\max_{h<n}|E_{i,h}|\le S^{-1/2}$ except for $O(n N/S^{1/2})$
   launches by the mean bound. Avoid the $O(n)$ angular boundaries
   to distance $S^{-1/2}$ by the discrepancy estimate. The same
   reasoning records any one extra interval cutoff
   $\mathbf1_I(u_{i+h})$ with just $O(n)$ cuts in $u_i$.
   A factor $e((i+h)\theta)$ can be approximated by recording
   $e(i\theta)$ to any fixed precision, uniformly in $\theta$.
2. Record the weight word to within $p/20$ in maximum norm.
   This is allowed by the hypothesis, with errors apportioned
   among the factors when using the extra cutoffs above.
3. Set
   $$
       F_h=S y_i(b^{E_{i,h}}-1),\qquad
       \Gamma_h=b^{h\alpha-B_h}.
   $$
   On the remaining launches
   $$
                      S y_{i+h}=S\Gamma_h y_i+\Gamma_h F_h.
   $$
   We have $F_0=0$ and $\sum_{h<n-1}|F_{h+1}-F_h|=o(n)$
   outside another $o(N)$ launches. Indeed on the retained set
   this sum is at most $C_b S\sum_{i\le j<i+n}|\epsilon_j|$,
   whose mean is $o(n)$ by (1), so use Markov with a bound
   tending to zero sufficiently slowly after dividing by n.
   Record a word within $\xi=p/(1000 b)$ of $F_h$ at all h.
   Start at zero. Whenever the current approximation errs by more
   than $\xi$, reset to the nearest multiple of $\xi$.
   Between two resets the path must travel at least $\xi/2$.
   The sum of the absolute integer jumps of the record, in units
   $\xi$, is therefore $o(n)$ as well. There are $\exp(o(n))$
   records by counting the nonnegative absolute jumps by stars
   and bars and assigning signs to the nonzero ones.

The constants in these records give error less than $p/10$ in
(12), since $|\Gamma_h|\le b$. A set of at least a fixed positive
proportion of all launches therefore belongs to cells of the record
partition where the average of the approximated expression has
real part at least $p/2$. Choose such a cell J of relative size
$\sigma=|J|/N\ge\exp(-o(L))$. For the probability law $\mu$
of $y_i$ over $i\in J$, let
$\widehat\mu(v)=\int e(v y)\,d\mu(y)$. The coefficients multiplying
$e(S\Gamma_h y_i)$ in the approximated expression are constant
on J and bounded by one. Thus
$$
        \frac1n\sum_{h<n}|\widehat\mu(\lambda_h)|\ge p/2,
                     \qquad \lambda_h=S\Gamma_h.                    \tag{13}
$$
By (9), applied to $f_i=\mathbf1_J(i)/\sqrt\sigma$, we have
$$
        \sum_{v\in\Lambda}|\widehat\mu(v)|^r
                            \le S^{\exp(-A r)+o(1)}                \tag{14}
$$
for each admissible list and fixed sufficiently large r.

In the odd case take $\mathcal H=\{0,\ldots,n-1\}$. In the
shortcut case use either the even or odd h for which the average
in (13) on that class is at least $p/2$. In both cases
$M=|\mathcal H|\ge L/30$ eventually. Use the list
$$
            \Lambda=\left\{\sum_{h\in\mathcal H} c_h\lambda_h:
                            c_h\in\{-1,0,1\}\right\}.
$$
It lies in $[-SL,SL]$ and **all its displayed sums are distinct
and 1-separated**. For the odd case $\Gamma_h=3^h/2^{B_h}$.
In a difference divide by S and clear the common denominator
$2^{\max B_h}\le2\cdot3^n$. The term of least h with nonzero
coefficient cannot cancel modulo the next power of three since
the coefficient has magnitude one or two. For the shortcut case
$\Gamma_h=3^{-B_h}/2^h$, $B_h\le0$. Clear $2^{\max h}\le2^n$,
using the largest h with nonzero coefficient. Its coefficient
times the odd factor is nonzero modulo four while the others
are multiples of four, by the choice of one parity class. In
both cases S divided by the common denominator is greater than one.

Fix an even r, let $\widetilde\mu$ be the reflection of $\mu$,
and take the probability measure
$\nu=(\mu*\widetilde\mu)^{*r/2}$. For $0<\rho\le1/2$ use
$$
           P(y)=\prod_{h\in\mathcal H}
                       (1+\rho\cos(2\pi\lambda_h y)).
$$
Its expansion has one coefficient in $[0,1]$ at each displayed
sum in $\Lambda$. Since $\widehat\nu=|\widehat\mu|^r$,
Jensen's inequality and $\log(1+x)\ge x-x^2$ on $[-1/2,1/2]$
give
$$
 \begin{aligned}
   \log \sum_{v\in\Lambda}|\widehat\mu(v)|^r
       &\ge \log\int P\,d\nu\ \ge \int\log P\,d\nu\\
       &\ge \rho\sum_{h\in\mathcal H}|\widehat\mu(\lambda_h)|^r
              -M\rho^2\ \ge M(\rho(p/2)^r-\rho^2).
 \end{aligned}
$$
Take $\rho=(p/2)^r/2$. This is at least
$L (p/2)^{2r}/120$. Choose $A>2\log(2/p)+1$ and then a
sufficiently large fixed even r, contradicting (14) as
$S\to\infty$. This proves (2).

## Remaining problem

The mean error condition (1) is essential to this proof. With
bounded positive mean variation in the recorded residual, the
reset list may cost an exponential in n with a fixed positive
exponent. In particular this does not give cancellation for
arbitrary tests of the last fixed number of bits of actual
integer states. When all states lie within boundedly many octaves,
folding also preserves a dyadic lattice after one common rescaling.
No general cycle exclusion or descent is asserted here.

## Lean scope

With Lean 4.36.0 and matching Mathlib use
`lean -DwarningAsError=true Riesz.lean`.
The declaration `Collatz.Endpoint.riesz_lower` proves the
finite exponential lower bound including the product expansion
and logarithmic inequality. The phases of the array are measured
in radians. Supply the atoms of $\nu$ with their probability
weights, phases $2\pi\lambda_h y$ and $a=(p/2)^r$.
Nonnegativity of the signed cosine means and the estimate for
the sum of the first cosine means are inputs to the declaration.
The reduction to these hypotheses, arithmetic separation,
asymptotic estimates and application to integer paths remain
written arguments.
