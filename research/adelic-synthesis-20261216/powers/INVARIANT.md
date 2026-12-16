# The worst projection is invariant

**Proposed finite theorem.** This strengthens the all-prime estimate in
[Hankel–Smith](HANKEL_SMITH.md) and gives a shorter proof at good
characteristics. The method also works for other group actions. Everything
below is linear algebra apart from the use of the tensor-price axioms in
the application.

## 1. A pairing lemma

Over an algebraically closed field F, let an irreducible algebraic group G
act linearly and algebraically on E. Here irreducibility refers to the
variety G, with no irreducibility assumption yet on the representation.
Fix a subspace $U\subset E^*$, and for $W\subset E$ set
$$
                   f(W)=\max_{g\in G}\operatorname{rank}(U|_{gW}).
$$
Then
$$
 \boxed{\min_{W\ne0}\frac{f(W)}{\dim W}
       =\min_{0\ne W\text{ invariant}}
                        \frac{\operatorname{rank}(U|_W)}{\dim W}.}   \tag{1}
$$
Indeed $f$ is submodular. For a **fixed** group element, rank is the
dimension of the image under a fixed map, hence submodular. For any two
spaces, choose a single element attaining the maxima simultaneously for
both, their sum and their intersection. This is possible since each
maximal-rank condition is nonempty Zariski open and G is irreducible.
The four ranks give submodularity for f itself.

The minimum ratio $\rho$ exists because the possible ranks and dimensions
are bounded integers. Then $f(W)-\rho\dim W$ is nonnegative and
submodular, so the sum of two minimizers is a minimizer. A minimizer of
largest dimension therefore contains all others. By G-invariance of f it
is invariant. This proves (1). In particular, for an irreducible
representation the minimum is just $\dim U/\dim E$.

## 2. A weighted estimate with no loss under tensor powers

Take $G=\mathrm{SL}_2$ over $F=\overline{\mathbb F}_p$ acting on
$E=\operatorname{Sym}^{r-1}F^2$ by substitution in homogeneous binary
forms as in Hankel–Smith. Fix a basis of rows $b_1,\ldots,b_r$ of $E^*$
with costs $0\le d_1\le\cdots\le d_r$. For invariant $W\subset E$ let
$Q(W)$ be the minimum **total** cost of rows restricting to a basis
of $W^*$. This is computed greedily in the displayed row order. Put
$$
             \beta=\max_{0\ne W\text{ invariant}}Q(W)/\dim W.
$$
In the l-fold product action take tensor products of the rows, with costs
added. Define $Q_l$ analogously. Then
$$
         \boxed{Q_l(W)\le l\beta\dim W\quad
               (W\subset E^{\otimes l}\text{ invariant under }G^l).}  \tag{2}
$$

**Proof.** The diagonal torus of each factor has distinct monomial
weights, so every invariant space is a coordinate space on monomial
strings. This follows also by choosing one torus element with pairwise
distinct eigenvalues and interpolating spectral projectors. Decompose W
by fixing the last $l-1$ exponents y. Each fiber $J_y\subset E$ is
G-invariant. For $i=1,\ldots,r$ let
$$
  K_i=\{v\in W:(b_j\otimes1)v=0\text{ for }j<i\},\qquad
  W_i=(b_i\otimes1)K_i.
$$
Then $K_{r+1}=0$, $\dim W_i=\dim K_i-\dim K_{i+1}$, and each
$W_i$ is invariant under the last $l-1$ group factors. Moreover
$$
              \sum_i d_i\dim W_i=\sum_y Q(J_y)\le\beta\dim W.
$$
Indeed each $\dim W_i$ counts fibers on which row i increases the
restricted rank, exactly the greedy criterion.

Inductively select rows costing at most $(l-1)\beta\dim W_i$ to
read $W_i$. Prefix these rows by $b_i$ and collect them over i.
Together they distinguish W: a nonzero vector has a first nonzero
$b_i$-output, and this belongs to $W_i$ where the selected rows detect
it. Their number is $\sum_i\dim W_i=\dim W$. Adding the two cost
bounds proves (2). This proof uses actual restricted ranks, avoiding
the need to choose a single column pivot order for all invariant fibers.

## 3. Computing the invariant spaces

Let $n=r-1$. Subspaces invariant under G correspond exactly to subsets
$I\subset\{0,\ldots,n\}$ satisfying both rules below, with
$\preceq$ denoting digitwise comparison in base p.
$$
 \begin{array}{ll}
 j\in I,\ k\preceq j &\Longrightarrow k\in I,\\
 j\in I,\ k\preceq n-j &\Longrightarrow n-k\in I.
 \end{array}                                                     \tag{3}
$$
Indeed the torus forces coordinate spaces. The two unipotent subgroups
give exactly the displayed transitions by the binomial theorem and the
digit factorization of $(1+z)^j$ in characteristic p. Conversely these
subgroups generate G by elimination. If $r=kp^h$, $1\le k\le p$, then
every j is digitwise below n. Every nonempty invariant subset contains
both endpoints by (3), and the first rule at n gives the whole set.
This proves irreducibility in the case used in Hankel–Smith.

## 4. Application to lag prices

Take the b rows to be the reduction of the unimodular matrix $U_0$
in the Smith decomposition of V, with costs equal to its Smith orders
at p. Then for every prime
$$
   \boxed{P_\lambda(C)-P_\lambda((1,1,V)C)
                  \le\lambda(\log p)\beta.}                       \tag{4}
$$
The rank and field assumptions are those of Hankel–Smith.
To prove this, let U be the span of the product rows of cost at most
$l(\beta+\epsilon)$. For invariant W, (2) and Markov's inequality
give $\operatorname{rank}(U|_W)\ge
\epsilon\dim W/(\beta+\epsilon)$. By (1) some translate has at least
this rank on **every given** W, even noninvariant. One may choose a new
translate for each W. Products of $\mathrm{SL}_2$ are irreducible
varieties, for example by taking the dense chart where the upper left
entry in each factor is nonzero. Iterating on the common annihilator
gives $O_{\epsilon,\beta}(1+l\log r)$ translates spanning the dual.
Apply the same integral lift, direct sum and common left inverse as in
[Hankel–Smith](HANKEL_SMITH.md), then divide by l and take limits.

At good characteristics $\beta=\sum d_i/r$. At every prime $\beta$
is no greater than the downset bound in that note: restricting to the
pivot labels of an invariant subset gives triangular rows after
elimination, and clearing earlier rows cannot increase the minimum
basis cost since it preserves all row-prefix spans. More explicitly,
on each row prefix the restricted rank is at least the number of its
pivots in the subset, which suffices by the greedy formula.
The quantity $Q(W)$ is unchanged by the optional group substitution
because W is invariant.

The estimates concern extra cost over the bare multiplication tensor.
They give a finite test for the obstruction at each small residue
characteristic. An upper rank bound for an actual divergent or periodic
path remains a separate problem.
