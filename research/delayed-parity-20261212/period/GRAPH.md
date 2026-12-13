# Cliques with repeated differences on polynomial windows

**PROPOSED written theorem with an integer certificate.**
We strengthen the polynomial-window result of
[PR 234, PAIR_FIBRES](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/PAIR_FIBRES.md).
A signed difference of two conditionally independent samples
now costs at most $0.8057$ times the log of the residual range,
down from $0.8528$. We use this for a graph on the actual dates.
A lower density estimate on **arbitrary subsets** gives cliques
of logarithmic size. Each edge must recur in many disjoint
windows. We do not prove that the whole clique must recur.

## 1. Statement

Suppose a segment of distinct positive odd states satisfies
$$
 2^{a_i} x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad s\le x_i<4s .
$$
Let $Y_i=c_i x_i\in[2s,4s)$ with $c_i\in\{1,2\}$. Write
$2^{b_i}Y_{i+1}=3Y_i+c_i$. Put
$$
  T=\lfloor s^{0.005}\rfloor,\qquad
  k=\lfloor0.6\log_3s\rfloor,\qquad
  N_1=\lceil\log_3(16s)\rceil,\qquad
  m=\lfloor10^{-6}\log_2 s\rfloor .
$$
The following holds for every sufficiently large s.

In **any** set of at least $s^{0.33325}$ dates there are m
dates and at least $s^{0.0148}$ additional dates in that set,
called common partners. All these dates have a common winding
word $b_{i+t}$ for $-T\le t<T$ and the same prefix
$c_{i+t}$ for $0\le t<k$. Call the m dates the clique.

For each pair of distinct clique dates and for each pair of
a clique date and a common partner, write i,j for the two dates.
Their radius-T windows are disjoint. We have
$$
        0<|H|\ll s^{0.995},\qquad Q\mid H,\qquad
        H=Y_i-Y_j,\qquad Q=2^{\sum_{0\le t<k} b_{i+t}}\asymp s^{0.6}.
$$
There are at least $s^{0.0145}$ pairs of disjoint radius-T windows
in the **original segment**, using that same winding word, with
the identical list
$$
            Y_{u+t}-Y_{v+t}=Y_{i+t}-Y_{j+t}\quad(-T\le t\le T).
                                                                     \tag{1}
$$
All the windows in this repetition count for one edge can
be taken mutually disjoint. For the clique edges we can even
take these windows disjoint across all the edges and from the
original clique windows. The positive differences $|H|$ of
the clique edges can be required to be distinct.

On every $N_1$ consecutive departures in each tested edge's
window, at least $N_1/1000$ have $c_{i+t}\ne c_{j+t}$.
The two tags at such a date are forced in all copies by (1)
and the common winding word. The common partners need not
satisfy edge conditions with one another.

For a primitive cycle strictly below fourfold spread, take a
single lap. If $p\ge s^{1/3-o(1)}$, then **all but fewer than
$s^{0.33325}$ dates** belong to such a clique. Indeed a set of
exceptions this large would itself contain one. The period
premise follows from the separate unverified input in
[RISES](RISES.md). The segment theorem itself needs no numerical
Diophantine exponent. We use the classical Subspace Theorem.

## 2. Grouping and the draw

Throughout entropies and unmarked logs are binary,
$\gamma=\log_2 3$, $\tau=0.005$, $\lambda=0.6$ and
$N=\log_3s$. By [PAIR_FIBRES §1](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/PAIR_FIBRES.md)
discard $O(T^2)$ dates including the ends so that every remaining
window uses a mechanical calendar. Indeed the sum of the
perturbations to the phase $\log_2(Y_i/(2s))$ over a window
is at most $2T/s$. A changed floor gives an integer lift within
$O(T)$ of $2s$, and the lifts are distinct by taking odd parts.
Group the remaining dates by the initial phase of the window,
cutting at all rotation thresholds through $2T$ dates and
also at the grid of mesh $1/T$. There are $O(T)$ classes.
In a class all windings agree, and at **every** relative
date t in the window the lifts differ by $O(s/T)$, since
the phases differ by at most $1/T+2T/s$.

Fix such a class. Consider an arbitrary subset A of size
$L\ge s^a$ in it, where $a=0.3282$. Draw i uniformly in A.
Draw j independently in A given the same k-date prefix P.
Thus conditional on P the two draws are independent with
the same law. For the size $L_P$ of the prefix cell within A
each pair has mass $1/(L L_P)$. Write
$$
 H_t=Y_{i+t}-Y_{j+t},\qquad d_t=c_{i+t}-c_{j+t},\qquad
                   2^{b_t}H_{t+1}=3H_t+d_t,                       \tag{2}
$$
using $b_t$ for the common windings. Since $d_t=0$ on the prefix,
$H=H_0=Qh$ for some integer $|h|\ll s^\rho$ with
$\rho=1-\lambda-\tau=0.395$. The values $d_t$ are in
$\{-1,0,1\}$, so $H_{t+1}$ specifies both $d_t$ and $H_t$
by reduction modulo three.

On a winding one we have $c_{i+t}\le c_{i+t+1}$. Use the
letters R and T of [PERIOD §1](PERIOD.md#1-the-family-and-the-moments),
pairing each winding one with the following two when available.
We write T for either the radius or the singleton letter,
distinguished by context. An interval of l dates has
$(2-\gamma)l+O(1)$ paired letters of alphabet size 3 and
$(2\gamma-3)l+O(1)$ singleton letters of size 2. Bounded end
fragments have bounded costs. Thus
$$
 \#\{P\}\ll s^{\lambda\delta},\quad
 \delta=0.5223>\frac{(2-\gamma)\gamma+2\gamma-3}{\gamma},
 \qquad
 \mathcal H(i,j)=2\log L-\mathcal H(P)
                 \ge (a+\beta)\log s-O(1),
 \quad \beta=a-\lambda\delta=0.01482.                               \tag{3}
$$

## 3. A smaller signed entropy cost

We prove
$$
                 \mathcal H(H)\le0.8057\,\rho\log s+o(\log s).
                                                                     \tag{4}
$$
Let $\ell=\lfloor\rho N/3\rfloor$ and use the $4\ell$ dates
immediately preceding the prefix, in four pieces of length
$\ell$. On each piece allow all signed digit strings of
[PERIOD §1](PERIOD.md#1-the-family-and-the-moments). Give each
zero digit weight equal to the size $a_c$ of its local alphabet,
and all nonzero digits weight one. This counts exactly the
multiplicities of a pair of letters. Cut pairs at piece
boundaries may be split into singletons throughout.
For each H in the support its past signed string is determined
by (2). Denote its product weight by $w(H)$.

Let E be the fourth moment upper log rate per date for this
alphabet from [PERIOD §§2–3](PERIOD.md#2-an-upper-transfer-that-retains-the-incoming-carry),
using the certificate below. We claim
$$
                   \sum_H w(H)\le 2^{\ell E+o(N)}.                 \tag{5}
$$
We include the list argument to explain the shorter range
$s^\rho$ and the role of the prefix. Work modulo $3^{4\ell}$.
Represent each of the four pieces by its measure of contributions
to $H_0$ from (2), with product weights. In particular the
contribution from a piece of carry D is $3^j2^{-B}D$ where j
counts the newer dates and B the windings over the piece and all
newer dates in this past interval. Also use a measure at $-Qh$
for **all** integers h with triangular weight
$(1-|h|/R)_+$, taking integer $R\asymp s^\rho$ sufficiently
large that every actual h has weight at least $1/2$.
The convolution of the five measures at zero upper bounds the
left side of (5) up to a factor two. The last transform is
nonnegative by autocorrelation. Fourier inversion and Hölder
against it reduce to the four central fourth moments, each
using four copies of just **one** piece along with this h measure.
The signed measures on the pieces are symmetric, so these
moments count sums of four strings.

In each such moment only $s^{o(1)}$ different h can occur.
Indeed a contributing congruence gives an integer trajectory
(2) ending at $Qh$ with errors bounded by four, zero on the
three omitted pieces. Integrality follows by iterating backwards,
subtracting the newest term and dividing by three. Append k
more dates with zero errors, which is integral since $Q\mid Qh$.
Subtract two such trajectories for h differing by a nonzero
amount at most $s^{\rho-\epsilon}$ for fixed small $\epsilon>0$.
The difference at the prefix start has magnitude at least
$Q\gg s^\lambda$ and at most $O(s^{1-\tau-\epsilon})$.
Every intermediate difference is nonzero and the initial
size is $O(s^{1-\tau-\epsilon})$ by winding balance, since
the accumulated errors cost $O(N)$ in either direction.
By [PR 234, SHORT_BLOCKS §1](https://github.com/GettysburgResearch/collatz/blob/17d1dc737afc8eab95520fcb704542381b964528/research/integer-fibres-20261212/cycles/SHORT_BLOCKS.md)
the total length of a bounded number of zero-error intervals
is at most $(1-\tau-\epsilon/2)N$ for large s. Here the
horizon is $4\ell+k=(1-\tau+\rho/3)N+O(1)$, large enough for
that application. The three omitted pieces and prefix have
length $3\ell+k=(1-\tau)N+O(1)$, a contradiction. Thus the
h list costs at most $O(s^\epsilon)$ for every such $\epsilon$.

For each h the sum of the four integer carries on the retained
piece is prescribed modulo $3^\ell$ by dividing out $3^j$.
The maximum weight at a prescribed residue is at most the
central fourth moment by symmetry and Cauchy. This is
$\le2^{\ell E+O(1)}$ by PERIOD. This proves (5).

For any letter of size $a_c$ in the past, the probability of
equality in the two draws is at least $1/a_c$ by conditional
independence and Cauchy, first conditioning on P. Therefore
$$
  \mathbb E\log w(H)\ge 4\ell C-O(1),\qquad
          C=(2-\gamma)\gamma/3+(2\gamma-3)/2.
$$
Cross entropy against $w(H)/\sum_H w(H)$ gives
$$
 \mathcal H(H)
 \le\log\sum_H w(H)-\mathbb E\log w(H)
 \le\ell(E-4C)+o(N).
$$
The certificate gives $(E-4C)/(3\gamma)<0.8057$, proving (4).

The same calculation works for any fixed $0<\lambda<1$
and $0\le\tau<1-\lambda$, on a common calendar long enough
for the four pieces, with $\rho=1-\lambda-\tau$. For example
when $\tau=0$ and we only ask for repetitions of H itself,
the gap $2a-\lambda\delta-(1-\lambda)0.8057$ can be made
positive with $\lambda\delta<a$ whenever
$$
         a>\theta,\qquad \theta=\frac{0.8057\,\delta}{0.8057+\delta}<0.3169 .
$$
The strict margins then allow small positive polynomial window
and repetition exponents by the next argument.

## 4. Edges inside arbitrary subsets

Within the original class of dates call a pair far if its
time separation exceeds $2T$. Give the ordered pair the label
$D=(H,H_T)$. By (2) and winding balance there are $O(T)$
possibilities for $H_T$ given H. Conversely each $H_t$
determines H for the pairs drawn in §2. In detail, set
$r_0=1$ and $r_{t+1}=2^{b_t}r_t/3$ in both directions.
Then $1/2\le r_t\le2$ and $|r_t H_t-H|\le |t|$ by telescoping.
Use $Q\mid H$ and $Q>2T$ for the converse. The label specifies
the whole list (1) by backward recovery.

Let $R_D$ be the number of **far** ordered pairs of that label
in the original class with equal prefixes within each pair.
For a fixed first date and H there is at most one second date,
so $R_D\le4s$. The probability in §2 of any fixed H or any
fixed time difference is at most $\#\{P\}/L\ll s^{-\beta}$,
by counting at most $L_P$ such pairs in each prefix cell.
Thus the probability of a pair not far is $O(s^{\tau-\beta})$.
From (3)–(4),
$$
 \begin{split}
 \mathcal H(i,j\mid D)
     &\ge (a+\beta-0.8057\rho-\tau-o(1))\log s,\\
 \mathcal H(i,j\mid D)
     &\le\mathbb E\log\max(1,R_D)+o(\log s).
 \end{split}
$$
For the second line condition also on being far, at a cost
of one bit, then use the trivial pair count for the rare
complement. The first coefficient before the error is
$0.0197685$. Since $\log\max(1,R_D)\le\log(4s)$, the
probability of $R_D\ge s^{0.0196}$ is at least $0.0001$
eventually.

For any $N_1$ consecutive departures ending just before t,
the signed digits give $H_t\bmod 3^{N_1}$ by (2), hence $H_t$
itself by size. They therefore give H. Lists with fewer
than $N_1/1000$ nonzero entries number at most
$$
 2^{N_1(h_2(1/1000)+1/1000)}<s^{0.008}
$$
eventually by the binomial bound, with $h_2$ binary entropy.
A union over all $O(T)$ endpoints and the fixed-H probability
bound costs $o(1)$ since $0.008+\tau<\beta$.

In the original class join two dates by an edge when they
have the same prefix, are far, meet the nonzero digit test at
every such endpoint and satisfy $R_D\ge s^{0.0196}$. The graph
is undirected because reversing a pair negates both components
of D and preserves multiplicity. In every subset A as above
the probability of an edge in the conditional draw is at least
$2^{-14}$ for sufficiently large s. The graph does not depend
on A.

## 5. Choosing a clique, then choosing copies

Take any set as in §1. After deleting the $O(T^2)$ exceptions
one calendar class has at least $s^{0.32823}$ dates from the set.
Use these as the initial A. At each step work separately in
each of its prefix cells. Choose one vertex of largest degree
within the cell and keep its neighbours in that cell. The
total size retained over the cells is at least $2^{-14}|A|$.
Indeed the conditional draw gives a weighted average of the
cell densities, with weights $L_P/L$, and a maximum degree
is at least the average degree in each cell. In any surviving
cell the vertices chosen there form a clique and every
remaining date is adjacent to them all.

Also delete in each surviving cell the dates whose addition
to the chosen vertices would repeat a positive difference
among them. For a given existing edge and vertex there are
at most two target lifts, and for two vertices there is at
most one midpoint, so at each step this deletes at most
$O(m^3)$ dates per cell. By (3) the total loss from this
test is $O(m^3s^{\lambda\delta})=o(s^a)$. Thus each step
retains at least $2^{-15}|A|$. We can repeat m times since
$0.32823-15\cdot10^{-6}>a$. At the end some cell has at least
$s^{0.0148}$ dates by (3). These provide the common partners.
The deletion at each step also guarantees distinct positive
differences in its clique.

Finally each edge has at least $s^{0.0196}$ far copies in
the original class. For that label each date appears at most
once in each of the two roles. Thus each previously selected
window excludes $O(T)$ candidates. Even when selecting
$\lceil s^{0.0145}\rceil$ pairs for each of the $O(m^2)$ clique
edges this deletes $O(m^2 s^{0.0145}T)=o(s^{0.0196})$ candidates
per label, including the exclusion of the original clique
windows. Greedy selection gives the claimed disjointness.
The same argument works for any one edge to a common partner.

## 6. Certificate

Run from this directory with Python 3.10 or newer and assertions
enabled.

~~~sh
python3 -B check_graph.py
~~~

The script counts the signed digit quadruples with all zero
multiplicities, uses the [PERIOD](PERIOD.md) transfer with
one axis and cutoff 12, and checks the two return comparisons
with integer arithmetic. It tests the linear inequalities for
$\delta$ and the signed entropy cost at both endpoints
$1.584962,1.584963$, using the upper endpoint for the inner
$\gamma$ in the prefix cost and the lower one in C. It also
checks the strict binomial exponent and the power margins.
The Subspace Theorem and graph arguments remain written proofs.
No upper bound contradicting the resulting repetitions is given.
