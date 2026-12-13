# Polynomial cliques and simultaneous repeated differences

**PROPOSED written theorem with integer certificate.** In
[GRAPH](GRAPH.md) we obtained a logarithmic clique on any large
enough subset of the path. Here the clique has **polynomial
size**, and the copies of every edge can be required to lie
in that very subset. The signed entropy constant improves from
$0.8057$ to $0.7695$. We use a fifth moment of the two-copy
histogram, then a geometric restriction on collections of pairs
with few equal letters. No numerical Diophantine exponent enters
the segment result.

## 1. Statements

Let a segment consist of distinct positive odd integers with
$$
             2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,
                         \qquad s\le x_i<4s .
$$
Write $Y_i=c_i x_i\in[2s,4s)$ with $c_i\in\{1,2\}$ and let
$2^{b_i}Y_{i+1}=3Y_i+c_i$. Use
$$
 T=\lfloor s^{0.005}\rfloor,\quad
 k=\lfloor0.589\log_3 s\rfloor,\quad
 N_1=\lceil\log_3(16s)\rceil,\quad
 m=\lfloor s^{0.00018}\rfloor .
$$
Take any set S of at least $s^{0.33325}$ dates. For all sufficiently
large s there are m dates in S, called the clique, with at least
$s^{0.0155}$ additional dates in S, called common partners.
They all share a winding word on $[-T,T)$ and the same tags c
on $[0,k)$, in coordinates relative to each of their dates.

For every two clique dates and every clique date paired with
a common partner, write i,j for the two dates. The radius-T
windows about i,j are disjoint. There are at least $s^{0.0145}$
pairs of windows with centers u,v **in S**, using the same
winding word, satisfying
$$
          Y_{u+t}-Y_{v+t}=Y_{i+t}-Y_{j+t}\qquad(-T\le t\le T).
                                                                    \tag{1}
$$
For all clique edges together these copies may be taken with
**all** their windows disjoint from each other and from the
original clique windows. For an edge to a common partner the
same disjointness holds separately for that edge. The tags at
i and j disagree on at least $N_1/1000$ of every $N_1$ consecutive
departures in their windows, and each such disagreement fixes
both tags in every copy at that relative date.

The clique can be chosen with **no short additive relation**.
More precisely for its dates $i_1,\ldots,i_m$, any integer
coefficients satisfying
$$
 \sum_{h=1}^m n_h=0,\qquad 0<\sum_{h=1}^m |n_h|\le80
$$
give
$$
            \left|\sum_{h=1}^m n_h Y_{i_h+t}\right|
                     \gg s^{0.589}\qquad(-T\le t\le T).            \tag{2}
$$
In particular all positive differences at the center are distinct.
The assertion also holds on adjoining any **one** common partner.
No claim of joint translation of the clique is made.

Since S was arbitrary one can pack the segment with vertex-disjoint
cliques of this kind leaving fewer than $s^{0.33325}$ dates, by
successively removing just the clique vertices. Partners and
copies may be reused between different cliques. This applies to
a lap of a primitive cycle below fourfold spread. If its period
satisfies $p\ge s^{1/3-o(1)}$, the uncovered fraction then tends
to zero. This extra premise on p would follow from the separate
unverified result cited in [RISES](RISES.md).

## 2. Bounding the number of differences with enough agreement

Use the grouping of [GRAPH §2](GRAPH.md#2-grouping-and-the-draw).
After $O(T^2)$ exceptions all dates have mechanical windings
throughout their windows. There are $O(T)$ classes, each with
a single winding calendar and with $|Y_{i+t}-Y_{j+t}|\ll s/T$
for all relative dates and all i,j in the class. We may fix a
class with $L\ge s^a$ centers from S, denoted A, where
$$
 a=0.3282,\quad \tau=0.005,\quad \lambda=0.589,\quad
 \rho=1-\tau-\lambda,\qquad \delta=0.5223,\qquad
 \beta=a-\lambda\delta=0.0205653 .
$$
As in GRAPH the number of prefix cells, obtained by fixing the
k tags, is $O(s^{\lambda\delta})$. For a pair i,j in one such
cell put
$$
 H_t=Y_{i+t}-Y_{j+t},\quad d_t=c_{i+t}-c_{j+t},\quad
 H=H_0=Qh,\qquad
 Q=2^{\sum_{0\le t<k} b_t}\asymp s^\lambda,\quad |h|\ll s^\rho .
$$
Here $b_t$ is the common winding at relative date t. The formulas
follow from $2^{b_t}H_{t+1}=3H_t+d_t$ with zero errors on the
prefix. As before H determines all past differences.

Use binary logs, $\gamma=\log 3$, $N=\log_3 s$, and put
$$
 K=5,\qquad \ell=\lfloor\rho N/(K+1)\rfloor,\qquad n=2K\ell .
$$
In the n dates immediately preceding the prefix use the R,T
letters of [PERIOD](PERIOD.md). At these letters set
$u_R=7/6$, $u_T=4/5$, and let
$$
    w(H)=2^{\sum_i u_{c(i)}1_{\text{letters agree at }i}} .
$$
Here $c(i)$ denotes the letter type, with the sum taken over
letter starts. Cut letters at the $2K$ piece boundaries may
be omitted at bounded cost. Define
$$
 C=(2-\gamma)u_R/3+(2\gamma-3)u_T/2,\quad
 V=(2-\gamma)2u_R/3+(2\gamma-3)u_T/2.
$$

We claim
$$
 \sum_H w(H)\le 2^{\ell E+o(N)},\qquad
        \frac{E-2KC}{(K+1)\gamma}<\eta=0.7695,\qquad
        \frac{V}{\gamma}<0.247,                                   \tag{3}
$$
where the sum is over distinct H from the same-prefix pairs,
including all prefix cells at once. Use
[PROJECTED §§1–2](PROJECTED.md#1-a-projection-bound-for-weighted-differences)
in dimension one with K in place of its moment power k. Give
each zero digit weight $2^{u_c}$ and each nonzero digit weight
one. The log rate E in its (2) is computed in §5 below.

Here there is no gap to the anchor, so discard the gap weight
and take the auxiliary h weight of radius $\asymp s^\rho$.
The only change in the list proof is that the difference of
two witnesses with $0<|h-h'|\le s^{\rho-\epsilon}$ has size
$\ll s^{1-\tau-\epsilon}$ at the anchor. It is still nonzero
throughout because $Q\gg s^\lambda$ and the errors are bounded.
Its intervals with zero errors, including the prescribed piece
and the prefix, have total length
$(K+1)\ell+k=(1-\tau)N+O(1)$. This contradicts the same
[Subspace Theorem estimate](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md)
as before. The full trajectory length $2K\ell+k$ exceeds
$(1-\tau)N$ by a fixed positive fraction of N. Thus the weighted
window bound of PROJECTED proves the first inequality of (3).

For instance (3) improves the entropy estimate for the
independent conditional draw in GRAPH (4) to
$$
                  \mathcal H(H)\le0.7695\,\rho\log s+o(\log s).
$$
Indeed the expected log weight is at least $nC-O(1)$ by
conditional independence on the prefix and Cauchy on each
letter alphabet. The argument works for any fixed parameters
$0<\lambda<1$, $0\le\tau<1-\lambda$. In the calculation of the
threshold in GRAPH §3 one now has
$\eta\delta/(\eta+\delta)<0.3112$.

## 3. Two types of missing edges

Use the following vectors to avoid a loss at each new clique
vertex. At a letter of type c and alphabet size $a_c$ put
$$
       v(z)=\sqrt{u_c}\left(e_z-a_c^{-1}\mathbf 1\right),
$$
where z is the actual letter and $e_z$ its coordinate vector
in the Euclidean space on the alphabet. Concatenate these
vectors over the n-date interval to form $v_i$ for each
center i. They all have the same squared norm $nV+O(1)$,
and
$$
          v_i\cdot v_j=\log w(H)-nC+O(1)
$$
on each prefix cell. Set $J=28$. Call a pair angular if
$$
                   v_i\cdot v_j<-\|v_i\|^2/(J-1).
$$
There is **no set of J pairwise angular vertices**, since its
vector sum would have negative squared norm. On the other
hand (3) implies that the total number of possible H for all
non-angular pairs within prefix cells is at most
$$
 s^{\rho D+o(1)},\qquad
             D=\eta+\frac{2K\cdot0.247}{(K+1)(J-1)} .             \tag{4}
$$
Indeed every such H has log weight at least
$n(C-V/(J-1))+O(1)$.

Call two centers far if their separation in time exceeds $2T$.
Give a pair the label $(H,H_T)$. As in GRAPH §4 this label
specifies the whole list $(H_t)_{-T\le t\le T}$ by backwards
reduction. There are $O(T)$ choices of $H_T$ for a given H.
Indeed normalizing the difference recurrence by the cumulative
winding ratio makes all increments bounded. Count the far
ordered pairs of each label within prefix cells in A, combining
the counts of all cells. Say that a label is rare if its count
is less than $s^r$, where $r=0.0200$.

Within each prefix cell mark the following pairs as bad.

* The centers are not far.
* Some $N_1$ consecutive departures in the window have fewer
  than $N_1/1000$ disagreements.
* The pair is non-angular and has a rare label.

The first two tests together cost at most
$O(Ls^{\tau+0.008})$ ordered pairs. For the second test, at
any one endpoint there are fewer than $s^{0.008}$ possible
sparse signed lists, by the binomial bound as in GRAPH §4.
A list prescribes the terminal difference modulo $3^{N_1}$
and thus exactly by size. For fixed first center at most
one second center is possible since the lifts are distinct.
Take a union over the $O(T)$ endpoints. For the third test
(4) bounds the number of far pairs by $s^{\rho D+\tau+r+o(1)}$.
All tests are symmetric in the two centers.

By Cauchy there are $\gg L^2 s^{-\lambda\delta}$ ordered
same-prefix pairs. The proportion that are bad is bounded by
$$
 s^{-e+o(1)},\qquad
 e=\min(\beta-\tau-0.008,\ a+\beta-\rho D-\tau-r)>0.005 .           \tag{5}
$$
Some prefix cell of size $l\gg s^\beta$ therefore has bad edge
density at most $s^{-0.005}$. To see this, discard cells of size
below $cLs^{-\lambda\delta}$ for a sufficiently small fixed c.
Together their squared sizes are at most half the sum of all
squared sizes. Average by squared sizes on the rest. In the
chosen cell remove vertices of bad degree above $4l s^{-0.005}$,
leaving at least half the cell.

## 4. Selecting a polynomial clique with common partners

Start with the surviving vertices. While some vertex has angular
degree at least the current set size divided by $8m$, restrict
to its angular neighbors in that set. The chosen vertices in
this reduction are pairwise angular and the survivors are
angular to all of them. The process takes at most $J-2$ steps,
since no remaining vertex can have any angular neighbors after
$J-2$ restrictions. The final set B therefore satisfies
$$
       |B|\gg l\, m^{-(J-2)}\gg s^{\beta-26\cdot0.00018}.
$$
Every vertex has angular degree below $|B|/(8m)$, and its
bad degree is also below $|B|/(8m)$ for large s because
$(J-1)0.00018<0.005$. This last comparison uses (5).

Now take m vertices successively from B. At each step exclude
already chosen vertices and their angular and bad neighbors.
Also exclude any vertex creating a nontrivial relation of (2)
at $t=0$ with the previously chosen vertices. There are at most
$O(m^{79})$ such exclusions overall at any step. The new vertex
must have a nonzero coefficient and then at most 79 previous
terms are used counting repetitions. Its lift is determined
by those terms and its coefficient. Since
$$
            \beta-26\cdot0.00018>0.0155>79\cdot0.00018,
$$
we can make all m choices and keep at least $s^{0.0155}$
eligible vertices as common partners.

For (2) the expression at zero is a nonzero multiple of Q by
the common prefix and the zero sum of the coefficients.
Transporting the expression to any relative date changes it
by a bounded positive factor and an additive $O(T)$, by
the shared windings and the coefficient bound. Since
$T=o(Q)$, (2) follows. Every asserted edge is far and
non-angular with non-rare label. It also passed the disagreement
test. Equation (1) fixes the signed tag differences and hence
the two actual tags at all disagreements.

For each clique edge choose $\lceil s^{0.0145}\rceil$ of its
far copies greedily. Each center occurs at most once in either
role for a given label by distinctness of the lifts. Thus
each previously used window, including each original clique
window, excludes $O(T)$ candidates. Even over all clique edges
the number this removes at a step is
$O(Tm^2s^{0.0145})=o(s^r)$. This proves the simultaneous
disjointness. The same argument suffices separately for any
one edge to a common partner.

## 5. Finite checks

Run with Python 3.10 or newer, assertions enabled.

~~~sh
python3 -B check_cliques.py
~~~

The script imports the integer routines of
[check_projected.py](check_projected.py) and
[check_period.py](check_period.py), using one axis, K equal to
five and spread cutoff 10. It rounds the two zero weights up
to multiples of $10^{-5}$. The 511 retained states give upper
log bounds $1152213/10000$ and $394113/1000$ on the 12- and
41-date returns, respectively. The direct central moment
checks on short strings, the linear endpoint comparisons for
(3) and the remaining rational and binomial tests are exact.
The Subspace Theorem, geometric and counting arguments are
written proofs.
