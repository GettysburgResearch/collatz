# Uniform decompositions suffice for the rank obstruction

**PROPOSED, SOURCE-QUALIFIED.** This is an extension of the affine-plane proof in [OpenAI, The Tate conjecture for divisors in positive characteristic, §§2.2–2.4][source]. It assumes the paper's [obstruction to exchange][swap] over $\overline{\mathbb F}_2$. It does not need the geometry in that paper or any Collatz result. The changes are independent additive masks on stored symbols, a threshold operation for matrices and a choice of a set of labels. These permit averages over decompositions, including some with very bad zero tests.

## 1. Setting

Use an integer parameter $k\to\infty$, a finite abelian group $A$ and a prime power $s\asymp k^2$. Each of $s+1$ separate inputs in $A$ gives one tuple $(u_j(a))$ on a memory $M$ of dimension $\exp(O(k))$, including the identity. Use the same tuple rule at all positions. Every term of the square test on $M^{\otimes(s+1)}\otimes W$ reads one letter per cell, tensored with an arbitrary matrix on $W$, as in [POSTERIOR §1](POSTERIOR.md). The sum of terms, choices of letters and finite nonzero space $W$ are fixed independently of the inputs. There is no bound on $\dim W$.

Assume the following **local approximation**. There is a common list of $\exp(o(k))$ templates of dimension at most $\exp(o(k))$. For each symbol its tuple belongs to the Zariski closure of simultaneous conjugates of direct sums from the list plus errors on the letters with common kernel of relative codimension $\eta=o(s^{-4})$. Bounds are fixed before taking closure, separately at each $k$. In particular this allows degeneration after perturbation. See [the source definition][def].

Write $\rho$ for rank fraction and $\sigma(T)=\lim_{l\to\infty}\rho(T^l)$ for the algebraic multiplicity fraction of nonzero eigenvalues. Let

$$
 R(z)=\mathbb E_{\sum a_i=z}\rho(T(a)),\qquad
 S(z)=\mathbb E_{\sum a_i=z}\sigma(T(a)).
$$

The averages are uniform on the indicated decompositions. Suppose $C\subseteq A$ has odd size $r$, $\log r=\Theta(k)$. Put
$B=\max_{x,y\in C,\ x\ne y} R(x-y)$.

**Proposition.** Under the stated input neither of the following is possible, even along a subsequence.

1. $s^3(1-R(0))\to0$ and $s^2r B^{s+1}\to0$.
2. $S(0)-B$ is bounded below by a positive constant.

In (2) one can also use a positive gap $\Delta=S(0)-B$ with
$s^2 r\exp(-(s+1)\Delta^2/2)\to0$.

For example, (2) implies that if $S(0)$ is bounded below, then for any fixed smaller threshold the shifts with $R(z)$ above that threshold cannot have exponentially small density in a group of size $\exp(\Theta(k))$. Otherwise greedily choose labels, forbidding the exceptional differences and their negatives after each choice. This conclusion concerns the *frequency of exceptional sums*. It does not replace a hypothesis on every sum by a single average over all sums.

## 2. An operation on disjoint tests

For $a$ square matrices $T_i$ on distinct factors and $1\le t\le a$, use
$$
 P=\sum_{|J|=t} c_J\bigotimes_{i=1}^a
 \begin{cases}T_i&i\in J,\\ I&i\notin J.\end{cases}
$$
For probabilities $p_i$ denote by $B_t(p)$ the chance that at least $t$ independent indicators of the respective probabilities succeed. For generic coefficients,
$$
 B_t\big((\sigma(T_i))_i\big)\le\rho(P)\le B_t\big((\rho(T_i))_i\big).       \tag{1}
$$
For the upper bound, choose a basis in each target extending a basis of the image. Every image vector of $P$ lies in the span of basis tensors using image coordinates at least $t$ times. For the lower bound, separately triangularize each $T_i$. Every diagonal coordinate with at least $t$ nonzero local eigenvalues gives a nonzero linear form in the coefficients. Avoid their finitely many zero hyperplanes. Rank of a triangular matrix dominates the count of nonzero diagonal entries. The field is infinite, so we can do this for all comparisons at a given size simultaneously. This step uses no positive-characteristic binomial coefficients. For $t=a$ just take the tensor product and use the **exact** product of rank fractions, even for nilpotent matrices.

## 3. Masks and disjoint reconstruction

Index an alphabet of size $r$ by $\mathbb Z/r$ with representatives $c(j)\in C$. On the affine plane $\Pi=\mathbb F_s^2$ a message $x$ has one symbol $x_v$ at each point. Use two registers
$$
 \mathcal A=K[(\mathbb Z/r)^\Pi]\otimes M^{\otimes C_0},\quad
 \mathcal B=K[(\mathbb Z/r)^\Pi]\otimes
             (M\otimes W)^{\otimes |\Pi|(s+1)},
 \qquad C_0=s^2+s(s+1),
$$
where $K=\overline{\mathbb F}_2$. There is a separate guess memory and workspace in $\mathcal B$ for every point and incident line.

Draw mutually independent uniform masks $b_u,b_L\in A$ for **all points and lines**. On message summand $x$ store the tuples with symbols
$$
         b_u-c(x_u),\qquad b_L+\sum_{u\in L} c(x_u)
$$
in the respective point and line memories of $\mathcal A$. To compare $x_v$ with $j$, take for each line $L$ through $v$ its line cell, its $s-1$ other point cells, and the guess cell with symbol
$$
                 -c(j)-b_L-\sum_{u\in L\setminus\{v\}} b_u .
$$
The guess is independent of the message. The sum is $c(x_v)-c(j)$. For fixed $x,v,j$, the first $s$ symbols are independently uniform and the last is forced. Moreover the $s+1$ tests at this $v$ are independent under the masks, because the lines meet only at the omitted point. They use disjoint tensor factors. Reuse of masks and memories for different guesses or different points costs no independence needed in this proof.

Use $a=s+1$ in §2 and obtain a matrix $P_{v,j}$ preserving $x$ and acting trivially on the second message. On its $x$ summand the expected correct corank and wrong rank fractions are at most $e_0,e_1$, respectively, where

* in case 1 take $t=a$, $e_0=a(1-R(0))$, $e_1=B^a$,
* in case 2 take $t=\lceil a(S(0)+B)/2\rceil$ and $e_0=e_1=\exp(-a\Delta^2/2)$.

Indeed $B_t$ is multilinear and the masks are independent across incident lines. Its expectation therefore reduces to binomial tails, bounded by Hoeffding. In either case $s^2(e_0+r e_1)=o(1)$. Average over the first message, sum over points and all wrong guesses, then choose **one** realization of the masks for which the total normalized loss is $o(1)$.

## 4. From the comparisons to the contradiction

Here are the details that allow arbitrary workspace, following the two-product argument in [the quantitative corollary][cor]. Let $S_{v,j}$ add $j$ to coordinate $v$ of the second message. Form in the same order
$$
 \Phi=\prod_v\left(\sum_j P_{v,j}\right),\qquad
 \Psi=\prod_v\left(\sum_j S_{v,j}P_{v,j}\right).
$$
In each message summand keep only its correct terms, writing $\Phi_0,\Psi_0$ for the results. By telescoping and subadditivity of rank both changes cost $o(1)$ in rank fraction. Also $1-\rho(\Phi_0)=o(1)$, and $\Psi_0=\mathrm{Add}\,\Phi_0$, with Add the message addition fixing other factors. Complete $\Phi_0$ to an invertible $P$ at rank distance $o(1)$. Thus $\Psi_0 P^{-1}$ is at rank distance $o(1)$ from Add.

For unperturbed template sums the two products are block operators with the **same** first-register decomposition. A type chooses one template for each of the $C_0$ stored cells. After the masks are fixed, all dependence on the first message is through these tuples. Log list size and log maximum block dimension are $o(s^2 k)$. For perturbed template sums the tensor product of common kernels in each summand has relative codimension at most $C_0\eta$. At each point the sum over guesses agrees on this subspace with the unperturbed sum, since each term reads each stored cell at most once. Telescoping over points costs at most $s^2 C_0\eta=o(1)$ per product.

The pair of products depends polynomially on the stored tuples, so taking joint closure is valid. Add fixed corrections $P-\Phi$ and $\Psi_0-\Psi$. We get $(P,\Psi_0)$ in the closure of pairs $(U+E,V+F)$ with a common block decomposition for $U,V$ and errors of rank fraction $o(1)$. Restrict to the open set with invertible first entry. Complete $U$ to an invertible block operator $\widetilde U$ identically on repeated types at rank distance at most $\rho(E)$. Then $(V+F)(U+E)^{-1}$ differs from $V\widetilde U^{-1}$ by rank fraction at most $2\rho(E)+\rho(F)$, by the difference-of-inverses identity. Inversion is regular on this open set. Passing to closure and adding the final fixed correction gives a block approximation to Add.

The message dimension is $r^{s^2}$ and $\log\dim\mathcal A=O(s^2\log r)$. Since $r$ is odd, local Fourier basis changes convert addition into the shear $(x,y)\mapsto(x-y,y)$. Addition, this shear, addition and a local sign change exchange the two messages. Products and rank errors compose as in [the source][swap]. The resulting block approximation is forbidden by the obstruction to exchange. $\square$

## 5. Application and limitation

Take $A=\mathbb Z/3^{2k-1}$, $C=\{0,\dots,3^k-1\}$. The [finite identity](Collatz-Tate-rank-test.md) gives $\rho(D_0)=1$ and $\rho(D_z)\le1-G_k$ on nonzero differences in $C$. Under the [PR #239 variance input][law], $G_k\to p(1-p)$, positive in the presence of any failure.

It would suffice to construct local tests with $S(0)=1-o(1)$ and $R(z)\le\rho(D_z)+o(1)$ uniformly on those differences. A rank-distance approximation to the identity in **mean** on zero sums implies the first condition because the dimension of the fixed subspace bounds the nonzero eigenvalue count below. One can also use any exponential set of labels distinct modulo $3^k$. Thus one may tolerate a sparse set of bad differences and poor behavior at many individual decompositions. The correct test must still handle dependent inputs conditioned on their sum. Constructing it for actual Collatz failure remains OPEN.

[source]: https://github.com/openai/math/blob/da599f2cecbc41da346df8a6f7af76ef37f27771/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L929-L1150
[swap]: https://github.com/openai/math/blob/da599f2cecbc41da346df8a6f7af76ef37f27771/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L891-L927
[def]: https://github.com/openai/math/blob/da599f2cecbc41da346df8a6f7af76ef37f27771/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L769-L816
[cor]: https://github.com/openai/math/blob/da599f2cecbc41da346df8a6f7af76ef37f27771/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L1078-L1161
[law]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/ranks/RANK.md#L73-L92
