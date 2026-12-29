# Separated dates give large variation of integer determinants

**Proposed result.** The real height of an $m$-row determinant on one normalized clock has only **one** full state exponent, for any fixed $m$. A possible attack on long trajectories would show that its residue also has to spend more than that exponent. Here the real bound is attained after addition of sufficiently many independent copies. This gives an obstruction to low rank modulo **any** large integer, even at one copy. It also explains why simply demanding large entropy after addition encounters a sharp bound.

The arithmetic input is the finite-place Subspace Theorem, using a modification of the greedy bases in [PR 266, Windows §3][windows]. The distributional input is the scalar high-order sum bound of [PR 266, Application §§1–2][app], through the sources named there. We treat those proofs as source-qualified. The argument needs no asserted theorem from the GL repository.

## 1. Statement

Use binary logs, $M=2^N$, $\gamma=\log 3$, $p_t=\lfloor\gamma t\rfloor$ and $c_t=3^t2^{-p_t}$. Fix $m\ge2$ and take integer dates
$$
    0=t_1<t_2<\cdots<t_m=O(N),\qquad
    \gamma(t_{j+1}-t_j)\ge N/m-o(N).                               \tag{1}
$$
An integer row $R=(X,Y_2,\ldots,Y_m)$ satisfies
$$
      |X|\le M^{1+o(1)},\qquad |Y_j-c_{t_j}X|\le M^{o(1)} .          \tag{2}
$$
Assume a probability law on these rows such that for each $\epsilon>0$ and all sufficiently large fixed $s$, the largest atom of a sum of $s$ independent copies of $X$ is at most $M^{-1+\epsilon}$. All errors are uniform over the support.

For $m$ independent rows let $D=\det(R_1,\ldots,R_m)$. Then:

1. $|D|\le M^{1+o(1)}$. For each $\epsilon>0$, at all sufficiently large **fixed** $s$,
$$
 \max_u\Pr(D_1+\cdots+D_s=u)\le M^{-1+\epsilon},                    \tag{3}
$$
with independent copies $D_i$. In particular the same sums modulo any $q\ge1$ have maximum atom at most $M^{\epsilon}/\min(q,M)$, taking $s$ large enough.
2. For each $\alpha>0$, there is $b>0$ such that, uniformly in integers $q\ge M^\alpha$ and residues $u$,
$$
                  \Pr(D\equiv u\pmod q)\le M^{-b}.                  \tag{4}
$$
This estimate is for the original $m$ rows, one sample per row. Equality to any prescribed integer is covered too.
3. For each $\alpha>0$ the row law gives mass at most $M^{-b'}$ to **any** affine congruence
$$
         w\cdot R\equiv a\pmod q,\qquad
           q/\gcd(q,w_1,\ldots,w_m)\ge M^\alpha                     \tag{5}
$$
for some $b'>0$. The coefficients may move with the scale. This includes any exact nontrivial rational affine equation after clearing denominators and taking a sufficiently large modulus. A union of $M^{o(1)}$ such equations is still allowed.

**Trajectory instance.** Take $k=M^{\delta+o(1)}$ consecutive distinct odd states $x_i\in[M,M^{1+o(1)}]$ with $\delta>0$, using $2^{g_i}x_{i+1}=3x_i+1$. Choose $i$ uniformly over dates with room through $i+t_m$. Write $A_{i,t}=\sum_{j=i}^{i+t-1}g_j$ and choose a common integer $C=o(N)$ keeping the following exponents nonnegative. The row is
$$
           R_j=2^{C+A_{i,t_j}-p_{t_j}} x_{i+t_j}.                     \tag{6}
$$
As in [Application §1][app], this satisfies (2) by real telescoping. The high-order scalar input is exactly the given sum bound there for $X=2^C x_i$. For (5) one can **drop the powers of two in (6)**, since there are $M^{o(1)}$ exponent patterns. On each pattern multiply the equation through by the largest normalization factor so it uses integral coefficients on $R$. This can decrease the effective modulus by at most that subpower factor. In particular there is a polynomial saving against every nontrivial exact linear relation among the physical states at the separated dates.

The result on normalized rows also works with no upper height bound, using [Application §2][app] when at most $k^{1-\sigma}$ states lie below $M$ for some $\sigma>0$. In that version use the rounded leading-digit rows of that article and restrict to the indicated admissible dates. This last statement does not remove the normalization.

## 2. Integral reduction of the thin real region

We first move all rows into an integer coordinate box of side $M^{1/m+o(1)}$ by one nonsingular integer transformation. Its determinant is $M^{o(1)}$. The content is the uniform spacing of a lattice in the thin region (2).

Let
$$
  B=\{x\in\mathbb R^m: |x_1|\le M,\
             |x_j-c_{t_j}x_1|\le1\ (2\le j\le m)\}.
$$
For the integer lattice the first successive minimum satisfies
$$
                            \lambda_1(B)\ge M^{-1/m-o(1)} .          \tag{7}
$$
Suppose instead that a nonzero integer vector $z$ lies in $M^{-1/m-\eta} B$ for some fixed $\eta>0$ along an unbounded sequence. The first coordinate is nonzero by integrality, and the other coordinates are nonzero for large $N$. Set
$$
            u_j=2^{p_{t_j}}3^{-t_j} z_j .
$$
These rationals have common denominator a power of three and height at most $2^{O(N)}$. They satisfy
$$
        |u_1|\le M^{1-1/m-\eta},\qquad
        |u_j-u_1|\le M^{-1/m-\eta}.
$$
Pass to a fixed rational subspace $U$ of smallest dimension $d$ containing infinitely many of these vectors and restrict to them. At infinity use the first coordinate and $d-1$ differences from it giving a basis on $U$. Such a choice exists since the coordinate and all differences span the dual. This costs at most $(1-d/m-d\eta)N$ in the log product of absolute values.

At two take a coordinate basis on $U$ greedily from **last** index to first, and at three from first to last. Coordinate $j$ has log cost at most $-\gamma t_j+1$ at two and $\gamma t_j$ at three. For each cut after $j<m$, put $r_j$ and $s_j$ equal to the ranks on $U$ of the prefix through $j$ and the remaining suffix. The difference of the sums of $\gamma t_i$ in the two greedy bases (last-first minus first-last) is
$$
          \sum_{j<m}(r_j+s_j-d)\gamma(t_{j+1}-t_j).                \tag{8}
$$
Every coefficient is nonnegative. At each index $i$ skipped by the first-to-last basis, the coordinate form is nonzero on $U$ and already in the span of preceding forms. Hence the cut before $i$ has overlap at least one. There are $m-d$ such indices, none first. Thus (8) is at least $(1-d/m)N-o(N)$ by (1). This is the extra contribution from dependent coordinates.

The product at all three places is now at most $2^{-d\eta N+o(N)}$. Clear denominators supported on two and three, preserving the product, and use fixed independent coordinate parameters on $U$. The [finite-place Subspace Theorem][sub] contradicts minimality of $U$ for $d\ge2$. A bounded recurring cleared vector or $d=1$ gives a contradiction directly by nonzero fixed evaluations or the product formula. This proves (7).

The volume of $B$ is $2^m M$. Minkowski's second theorem and (7) give $\lambda_m(B)\le M^{-1/m+o(1)}$. Take linearly independent integer columns $v_j\in M^{-1/m+o(1)}B$ and write $V=(v_j)$. Expanding after the shears in the definition of $B$ gives $1\le|\det V|\le M^{o(1)}$. Put $T=\operatorname{adj}(V)$. By Cramer's rule, if $x$ is a column satisfying (2), each coordinate of $Tx$ is a determinant with $m-1$ short columns and one column in $M^{o(1)}B$. It is an integer of size $\le M^{1/m+o(1)}$. The claimed transformation follows. It need not be unimodular.

## 3. A finite determinant count

For integer rows in $[-B_0,B_0]^m$, $B_0\ge2$, the number of ordered $m$-tuples with determinant equal to **any fixed** integer is
$$
                       O_m(B_0^{m(m-1)}\log(2B_0)).                \tag{9}
$$
Here is a proof to include singular matrices. Let $a$ be a primitive integer normal to a hyperplane containing $m-1$ independent integer rows of size $O_m(B_0)$. Its Euclidean length is $O_m(B_0^{m-1})$ by taking minors. The lattice in this hyperplane has determinant $|a|$, since a vector of pairing one with $a$ completes a lattice basis to an integral basis and has height $1/|a|$ above the hyperplane. There are at most
$$
                          O_m(B_0^{m-1}/|a|)
$$
points from it or any translate in the box. Indeed the $m-1$ independent short vectors give covering radius $O_m(B_0)$ for the lattice in its span. Disjoint equal-volume nearest-point cells centered at the points lie in an enlarged ball of that radius.

For a nonsingular matrix let $a$ be the primitive normal to the first $m-1$ rows. Bound the choices for each of these rows as above. Once they are chosen the last must lie in a prescribed translate by the determinant equation. For a singular matrix choose a hyperplane containing **all** rows, extending an independent subcollection to $m-1$ independent short vectors by using coordinate vectors if necessary. Use the same upper bound on each row. At scale $A\le |a|<2A$ there are $O_m(A^m)$ possible normals. Summing the resulting bound over dyadic scales proves (9).

## 4. Averaging the determinant and removing the averages

By (2) subtracting $c_{t_j}$ times the first column from column $j$ proves the real bound on $D$. It also applies to fixed signed sums of rows. Replace each row independently by the sum of $r$ independent copies minus $r$ further copies. For all sufficiently large fixed $r$, the largest mass on any row is $\le M^{-1+\eta}$ by the scalar input and conditioning on the negative copies. The transformation in §2 is injective and multiplies the determinant by a nonzero fixed integer at each scale. Apply (9) to the transformed rows. The maximum atom of their determinant, or equivalently of the untransformed signed-row determinant, is at most
$$
                       M^{m-1+o(1)} M^{-m+m\eta}
                             = M^{-1+m\eta+o(1)}.                  \tag{10}
$$

For real $t$ write $\phi(t)=\mathbb E\exp(2\pi i tD)$. By conditional Jensen,
$$
 |\phi(t)|^{2r}\le \mathbb E\left|
        \mathbb E_{R_1}\exp(2\pi i t\det(R_1,R_2,\ldots,R_m))
                                       \right|^{2r}.
$$
By multilinearity the right side is the characteristic function with row one replaced by its signed sum just described. Apply the same step to each following row. Thus $|\phi(t)|^{(2r)^m}$ is bounded by the characteristic function of the signed-row determinant, pointwise. The latter is real and nonnegative by the last averaging. Integrate over $[0,1]$ and use (10) at zero. Fourier inversion and $|\phi|\le1$ prove (3) for $s\ge(2r)^m$, taking $m\eta<\epsilon$. The modular bound follows by counting representatives in the real range.

If one atom modulo $q$ has mass $p$, then $s$ independent samples all hitting it give mass at least $p^s$ in a single sum atom. Use (3) with $\epsilon<\min(1,\alpha)/2$ to prove (4). For (5) one can instead use (10) directly. If all $2rm$ samples lie in the given affine congruence, each signed row is in its homogeneous kernel. Its determinant is divisible by the effective modulus in (5), by multiplying the matrix equation by the adjugate and using Bézout on the coefficients and modulus. Equations (10) and the real size bound imply the required saving.

For $m=2$ a simple separate check works at every **nonzero** prescribed determinant $a$ with physical integer rows in a set of size $k$ and no repetitions. There are $k M^{o(1)}$ possible ordered pairs. Divide both rows by their positive gcds and orient so the first primitive row has greater or equal length. For each first row the second gcd divides $|a|$ and has $M^{o(1)}$ choices by the divisor bound, for $|a|\le M^{O(1)}$. Given this gcd the possible primitive second rows are on an affine line with step the first primitive row. The length constraint leaves $O(1)$ choices. The argument does not treat zero.

## 5. Scope

The min-entropy exponent in (3) is sharp by the real size bound. For example, the same determinant has almost the full expected number of bits after addition modulo every integer up to $M$ in the sense of a largest-atom estimate. Above $M$ the one-state real bound remains in force. Multiplying more rows does not by itself increase that real bound or force entropy beyond it.

The single-row consequence (5) is useful for testing proposed simultaneous readings. An obstruction based on a common exact affine relation, even one whose integer coefficients are chosen after inspecting the orbit, must fail on all but a polynomially small fraction of these sampled starts. It does not address a relation imposing only a bounded modulus, or one attached only to a single starting date. Neither application rules out escape or a new cycle.

[windows]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Windows.md
[app]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/Application.md
[sub]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf

[Finite check](determinant_checks.py) tests the greedy basis identity (8), the effective modulus calculation and the first multilinear averaging step on small examples by exact enumeration. Run `python3 -B determinant_checks.py`. Further consequences for unsummed physical states, including a bound below one half for exact algebraic relations, are in [Lattice §§3–4](Lattice.md).
