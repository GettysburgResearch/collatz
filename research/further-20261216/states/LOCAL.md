# Distance estimates using only the states between two dates

**PC11, PROPOSED, written theorem.** Use the simple odd path of [PC1](INCIDENCES.md), with total clock at most $CN$. Take natural logs, put $H_i=\log x_i$, and for $i\ne j$ set
$$
 H_{ij}=\max(H_i,H_j),\qquad
 L_{ij}=\min_{\min(i,j)\le t\le\max(i,j)} H_t,\qquad
 h_{ij}=\log\frac{\max(x_i,x_j)}{\gcd(x_i,x_j)}.
$$
Fix $0<\alpha,\beta\le1$. For definiteness take an integer $r>8/\alpha$ and $\eta=\beta/(512r)$. Join $i$ to $j$ if both
$$
              L_{ij}\ge\beta H_{ij},\qquad h_{ij}\le\eta H_{ij}.      \tag{1}
$$
Then after deleting $o_{C,\alpha,\beta}(N)$ dates the following hold.

* **At high states** there are no edges with $H_{ij}\ge N^\alpha$.
* **At all states** every remaining date has fewer than $N^\alpha$ neighbors.

The second assertion is elementary. The first uses Matveev as in [PC10](ENTROPY.md). Neither requires abc.

Assume in addition rational abc. The same two assertions hold simultaneously on **one** surviving subset when the second condition in (1) is replaced by
$$
    \sum_{p:\,v_p(x_i)\not\equiv v_p(x_j)\bmod k}\log p
                       \le \tfrac12\eta H_{ij}
                \qquad\text{for some } k\ge2 .                  \tag{2}
$$
The exponent can vary from pair to pair. In particular, a repeated power class at high surviving states must cross a state whose logarithm is less than $\beta$ times the larger endpoint logarithm. Arbitrarily low states **outside** the pair's interval are allowed.

For another consequence, suppose the marked states of [PC7](FLOORS.md) satisfy $x_i\le(Nm)^B$ with $m$ the minimum on the path. Taking the further deletions of PC1 §1 with a threshold tending to zero, every surviving mark with $\log x_i\le 2B\log N$ has at most $N^{o(1)}$ companions of its own or smaller height in its power class, by [PC1 §1](INCIDENCES.md) with thresholds decreasing to zero. Indeed $x_j=D u_j^k$ then has $u_j=N^{o(1)}$ on the surviving set, uniformly in $k$. If the higher mark in the class has log height above $2B\log N$, then $L_{ij}\ge\log m\ge H_{ij}/(2B)$. Apply (2) with $\beta=1/(2B)$. Choosing the highest surviving mark in each class thus gives the near-linear bound in PC7 using only rational abc as external arithmetic input. The same reasoning applies within each of the groups in the last paragraph of PC7.

## 1. Sparse products inside a selected height range

Here and below $h(R)$ for a reduced positive rational is the log of the larger of its two terms. We use the entropy bound [PC10 (4)](ENTROPY.md). To apply it after separating heights, some care is needed with the marginal probabilities.

Discard the fewer than $\sqrt N$ dates with $x_i<\sqrt N$ for all endpoint selections. When computing $L_{ij}$ keep the original path intact. Group objects by a parameter in $[L,2L)$ for dyadic $L$, where the parameter is the largest endpoint log height of the object. We will have every endpoint log height in $[L/2,2L]$. Only $O_C(\log N)$ groups can occur since $|H_{t+1}-H_t|\le (\log 2)a_t$ and the smallest allowed parameter is at least $\tfrac12\log N$.

Write
$$
                W_L=\sum_{t<N-1:\ H_t\in[L/4,4L]} a_t .
$$
Then $\sum_L W_L\le 5CN$. For any prime $p$ and positive $s$,
$$
   \#\{i:H_i\in[L/2,2L],\ p^s\mid x_i\}
                       \le 1+O\left(\frac{W_L}{s\log p}\right). \tag{3}
$$
If there are any such dates then $s\log p\le 2L$. Between successive ones, either the interval stays in $[L/4,4L]$ and the positive carry bound of [PC10 §2](ENTROPY.md) charges clock $\gg s\log p$, or the interval first leaves that band and the clock up to and including the exit step is $\gg L$. The charged pieces are disjoint, proving (3).

Suppose objects in the bands have positive integer sizes, totaling at least $\delta N$ for fixed $\delta>0$. Write $n_L$ for their total size in a band. We can select a band with
$$
                n_L\ge N/(\log N)^2,\qquad W_L=O_{C,\delta}(n_L).
                                                                    \tag{4}
$$
The smaller bands have total size $o(N)$, and a weighted average handles the second condition.

In this band take any random ordered pair $(I,J)$ of endpoint dates with each marginal atom at most $1/n_L$. They may coincide. Set $R=x_J/x_I$. For independent copies we have
$$
             \mathcal H\bigg(\prod_{\ell=1}^r R_\ell\bigg)
                           \ge \frac r2\,\mathcal H(R)-O_{C,\delta,r}(1).
                                                                    \tag{5}
$$
Indeed (3) and (4) give a marginal probability $O(1/n_L+1/(s\log p))$ for divisibility by $p^s$. For the finitely many small primes, each valuation has bounded entropy. Isolate one possible exceptional date beyond order $K n_L$ for sufficiently large constant $K$. Up to that order the tail is $O(1/s)$, as in PC10 §2. All larger primes meet the required sparsity threshold there, proving (5).

## 2. The cost of a pair in the selected band

Suppose every pair drawn in (5) has
$$
       h(R)\le 16\eta L,\qquad L_{IJ}\ge\beta L/2 .             \tag{6}
$$
For coincident dates use $L_{II}=H_I$. Then
$$
                  \mathcal H(R)\le \frac4r\log N+O_{C,\delta,r}(1). \tag{7}
$$
If $L\le(8/\beta)\log N$, there are at most $\exp(32\eta L)\le N^{1/(2r)}$ possible ratios. Otherwise the signed version of [PC10 (7)](ENTROPY.md) gives
$$
       \left|\log R-(J-I)\log 3+(A_J-A_I)\log 2\right|
                              \le \tfrac N3\exp(-\beta L/2),
          \qquad A_i=\sum_{t<i}a_t.
$$
Two products of $r$ ratios with the same summed signed duration and clock thus have absolute log difference at most $\tfrac{2rN}3\exp(-\beta L/2)$. Distinct products have log difference at least $\exp(-32r\eta L)$ by crossing numerators and denominators. These bounds are incompatible for large $N$ by the choice of $\eta$ and the lower bound for $L$. Therefore the product is determined by two integers of absolute value $O_{C,r}(N)$. Equation (5) proves (7).

## 3. Removing all high edges

Suppose there are at least $\delta N$ disjoint edges as in (1) with $H_{ij}\ge N^\alpha$. Use each edge as an object of size one. In a band (4) choose a uniform edge oriented from the earlier to the later date. Both endpoint log heights are at least $(1-\eta)H_{ij}$ since $|H_i-H_j|\le h_{ij}$. Hence §1 applies and (6) holds.

The multiplicity argument of PC10 §3 applies with the local floor $\exp(\beta L)$ for every such edge. For clarity, the error in the log equation for each edge is positive and at most $N\exp(-\beta L)/3$. Matveev gives $h(R)\gg_{C,\beta}L/\log N$ and forces equal durations and clock differences for any two occurrences of the same ratio. Here $L\ge N^\alpha/2$. Ordering those occurrences by source date, each successive pair of sources is then separated by clock $\gg_{C,\beta}L/\log N$ by subtracting the two transport formulas exactly as in PC10. This last step uses the carry bound across the two sources and does not require a height floor between them.

Consequently one ratio occurs at most $O_{C,\beta}(1+N\log N/L)$ times. The negative log of the largest atom is at least $\alpha\log N-O_{C,\delta,\beta}(\log\log N)$ by (4). This contradicts (7). Thus a maximal matching of these edges has $o(N)$ members. Remove both endpoints of each matched edge.

## 4. Bounding the remaining degrees

Suppose at least $\delta N$ vertices of the graph in (1) have degree at least $N^\alpha$. The graph may here be taken before the high-edge deletions, after the initial small-state exclusion. Choose a maximal family of these vertices with pairwise disjoint closed neighborhoods. There are at most $N^{1-\alpha}$ chosen centers. Assign each high-degree vertex to one center at graph distance at most two. Such a center exists by maximality.

Use each nonempty assigned group as one object, its size the number of assigned vertices. Join each assigned vertex to its center by one chosen path of length at most two. Any two vertices on this union of paths have graph distance at most four via the center. Across a single edge the log heights differ by a factor at most $(1-\eta)^{-1}$. Across the four edges all the log heights, including those of the intermediate vertices, differ by a factor at most $(1-\eta)^{-4}<2$. Thus in a band (4) every group member has log height in $[L/2,2L]$. Moreover two members in the same group satisfy (6). To see this, sum the ratio heights along the at most four edges and use that the joined time intervals cover the entire interval between the members. The log height of every vertex along those edges is at most $4L$ and at least $L/2$.

Choose $I$ uniformly among the $n_L$ assigned vertices, then $J$ independently uniformly within its assigned group conditional on the group label $G$. Both marginals are uniform. Given $I$, the ratio determines $J$ by distinctness of all states. Thus
$$
   \mathcal H(R)\ge\mathcal H(R\mid I)
      =\mathcal H(J\mid I)=\log n_L-\mathcal H(G)
      \ge\alpha\log N-O(\log\log N),
$$
again contradicting (7). Hence only $o(N)$ vertices of such high degree occur. Remove them.

## 5. Power classes

Finally assume rational abc. Outside a further $o(N)$ dates the individual radical deficiencies are at most $(\eta/8)H_i$ by PC1 §1. The prime-by-prime estimate of PC10 §5 shows that (2) implies $h_{ij}\le(3\eta/4)H_{ij}$. The graph tested by (2) is therefore contained in the one already handled. This proves the simultaneous conclusion.

The argument still allows two high states on opposite sides of a very deep excursion to be in the same power class. It also gives no mechanism forcing small ratio heights on a nonconvergent trajectory.
