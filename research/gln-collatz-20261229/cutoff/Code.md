# A short description of a frequency at exponentially small error

**Explore · PROPOSED · source-qualified.** We use only the
projection estimate [Sparse (F2)](../analytic/Sparse.md),
including its counted-merger input. The idea is to allow
**any** grade path describing one frequency and charge the
least possible number of large intermediate frequencies.
This gives a different tradeoff from Sparse (F1). We give up
its operator bound, which [Alternating](Alternating.md)
will avoid using. For the sharper scale at fixed error for
parity phases see [PR 237, Lists][lists].

## 1. An estimate independent of the terminal table

Use a binary input x and the shortcut T. Let n and u be positive.
For an arbitrary complex table w bounded by one let
$$
 f_{n,w}(x)=w(Q_n(x),T^n x\bmod2^u),\qquad x\bmod2^{n+u}.
$$
Use normalized Fourier coefficients. For $1\le t\le n$,
there is a list $\mathcal L$ independent of w with
$$
 \begin{split}
 \log_2|\mathcal L| &\le u+C n^{2/3} t^{1/3}\log(2n),\\
 \sum_{h\notin\mathcal L}|\widehat f_{n,w}(h)|^2
                     &\le C e^{-c t}.                            \tag{Z1}
 \end{split}
$$
This is a statement about the entire binary period. The
new ingredient is the following bound for the cost of
describing a single final frequency.

## 2. The least cost of a path

Write $p_{j,w}=|\widehat f_{j,w}|^2$ at every horizon j for
the same u. These are subprobabilities. At level j put
$H_j=\{h:\|h/2^{j+u}\|_{\mathbb R/\mathbb Z}\ge1/8\}$.
For a frequency h at level j use centered lifts and define
$$
 D_0(h)=0,\qquad
 D_j(h)=\mathbf1_{H_j}(h)+
       \min_{e\in\{0,1\}} D_{j-1}(3^{-e}h\bmod 2^{j-1+u}).
$$
No random coupling of these choices is needed. In particular
for **every** $1\le k\le j$ and $0\le d\le k$,
$$
 D_j(h)-\mathbf1_{H_j}(h)
           \le k-1+D_{j-k}(3^{-d}h\bmod2^{j-k+u}).              \tag{Z2}
$$
This follows by taking any k choices with exactly d ones.

Let $0<\theta\le1$ and
$B_j=\sup_w \sum_h p_{j,w}(h)e^{\theta D_j(h)}$.
Then $B_0\le1$ and
$$
     B_j\le B_{j-1}+
       C(e^\theta-1)e^{\theta(k-1)} k^{-1/2} B_{j-k}.            \tag{Z3}
$$
Indeed split $e^{\theta\mathbf1_{H_j}}$ as
$1+(e^\theta-1)\mathbf1_{H_j}$. In the first part use
the projection of $p_{j,w}$ to $j-1$ by (F2). By (Z2)
with one step the remaining exponential is bounded by a
function on the projection for either d, so one can first
take the minimum on that residue. Then apply the corresponding
bound for each shifted table in the projected mixture.
This costs at most $B_{j-1}$. In the second part apply
the same argument at distance k to the projection of
$\mathbf1_{H_j}p_{j,w}$, using the second line of (F2)
with $a=1$. The sum of its coefficients is $O(k^{-1/2})$.
This proves (Z3).

Take $k=\min(j,\lceil1/\theta\rceil)$. Bounding the
running maximum of the B's and multiplying the factors gives
$$
        B_n\le\exp\left(C+C n\theta^{3/2}\right).
$$
Indeed the sum of the first $O(1/\theta)$ increments in the
logarithmic upper bound is $O(\sqrt\theta)$. Use
$\theta=(t/n)^{2/3}$ and Markov's inequality. Except for
$p_{n,w}$-mass $O(e^{-ct})$, we have
$D_n\le C' n^{2/3} t^{1/3}$ for an absolute $C'$.

## 3. Decoding

Use a minimizing path $h_0,\ldots,h_n$ and specify $h_0$ by
u bits. Whenever the two endpoints of an edge are outside
their respective H sets, $h_j=3^e h_{j-1}$ as integers.
Indeed the difference is a multiple of $2^{j-1+u}$ and
has magnitude less than $5/8$ of that modulus. Hence a
whole run of these edges needs only its total grade to give
the final lift. There are at most $2D_n+1$ other edges,
allowing the initial endpoint. Specify their locations,
the chosen e and one of two lifts per edge, and the grade
of each intervening run. This costs $O((D_n+1)\log(2n))$
further bits. Taking all decodable frequencies proves (Z1).

[lists]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/LISTS.md
