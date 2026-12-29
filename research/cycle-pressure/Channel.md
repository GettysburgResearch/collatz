# Entropy through a critical sequence of affine steps

**PROPOSED.** This is the arithmetic lemma for [TwoSided](TwoSided.md).
All logarithms and entropies are binary. We adapt the uniform-block
replacement and the two greedy bases from [Plasma AI, L14335][pl].
The main changes are a critical slope instead of $9/8$, and an
entropy inequality that **charges dependence directly**. This avoids
losing a square root and the description of an error mask when the
input has a positive entropy deficit per date.

## 1. Setup and conclusion

Let $n\to\infty$, $\gamma=\log 3$, $\lambda=3/13$, and
$\lambda<\tau<1$ fixed. Let $a_i\in\{1,2\}$ be fixed, $0\le i<n$,
with **every** interval of $l$ consecutive positions satisfying
$$
                      \sum a_i=\gamma l+o(n)                     \tag{1}
$$
uniformly. For integer digits $b_i$ with magnitudes at most $2^{o(n)}$,
write $A_j=\sum_{i<j} a_i$ and
$$
      N=\sum_{i<n}3^{n-1-i}2^{A_i} b_i,\qquad
      y(N)=[2^{-A_n} N]_{3^n},\qquad
      f(N)=[y(N)]_{2^t},\quad t=\tau\gamma n+o(n).
$$
Brackets denote the least nonnegative residue, using modular
inverses at odd moduli.

Partition the $n$ dates into groups from this table and $o(n)$
single dates where the digit is fixed. A standard group is a
choice of heights $h_i$ in the specified ranges with
$h_{i+1}\le h_i+a_i-1$ **inside the group**. Put $b_i=2^{L-h_i}$
for some common integer $2\le L=o(n)$ at the standard dates.

| $a$ in order | height maxima | number of choices |
|---|---|---:|
| 2 | 1 | 2 |
| 1,2 | 1,1 | 3 |
| 2,1,2 | 1,2,1 | 8 |

Use the independent uniform choices in these groups as reference
law $Q$. The actual law of the choices $W$ is arbitrary. Denote the
entropy deficit by $D(W\Vert Q)=\log|\operatorname{supp} Q|-H(W)$.
Then
$$
                    H(f(N))\ \ge\ \lambda\gamma n
                                  -2 D(W\Vert Q)-o(n).            \tag{2}
$$
All conclusions concern arbitrary sequences of such data. The
bounds do not require the heights to be determined by their
contribution to $N$. In the third group two choices even agree
modulo 27.

## 2. A single group

For a group of length $s$ use its own numerator $Z$ (reset the
indices and the sums in $N$), taken modulo $d=3^s$. The operator
$P$ averages translates by $-Z$ on $\mathbb Z/d$ under the group's
reference distribution. It satisfies
$$
                              \|P g\|_{13/5}\le\|g\|_2            \tag{3}
$$
for real $g$, with uniform probability norms. Scaling the digits
by a power of two or the whole contribution by any unit modulo
$d$ has no effect, by relabeling the cyclic group.

Here are details for the small finite check. For $q=13/5$,
a constant $c$ and a mean-zero vector $v$,
$$
                  \|c+v\|_q^2\le c^2+(q-1)\|v\|_q^2 .
$$
Indeed the derivative at zero of $\|c+tv\|_q^2$ vanishes, and
the second derivative is at most $2(q-1)\|v\|_q^2$ by dropping a
nonpositive square and applying Hölder. A zero vector along the
line is trivial here. Write $g=c+w$ with $w$ centered. If $S$
bounds the largest eigenvalue of $P^*P$ on centered vectors, and
$B$ is $d$ times the sum of squared entries of one probability row
minus 1, then
$$
       \|Pw\|_2^2\le S\|w\|_2^2,\qquad
       \|Pw\|_\infty^2\le B\|w\|_2^2 .
$$
Use Cauchy–Schwarz after subtracting the constant row for the second
bound. Interpolation gives (3) when
$(8/5)^{13}S^{10} B^3\le1$.
[The exact check](channel.py) uses $S=13/50,54/125,1/3$ respectively
and $B=1/2,2,103/32$. It raises the ordered-difference convolution
to power 512 by integers and checks that its trace minus 1 is below
$S^{512}$. All eigenvalues of $P^*P$ are nonnegative. This checks
the largest one off constants without any floating-point spectrum.

Let $U$ be a digit in $\mathbb Z/d$ and $W_0$ a group choice, with
any joint law. Let $u$ denote uniform law on $\mathbb Z/d$ and $Q_0$
the reference on choices. Put $b=2$, $a=10/13=1-\lambda$. For
$B'=U-Z(W_0)$,
$$
 D(B'\Vert u)\le
         aD(U\Vert u)+b\,\mathbb E D(W_0\mid U\Vert Q_0).         \tag{4}
$$
Indeed for a test function $g$, the variational formula for
relative entropy applied conditionally gives
$$
 \mathbb E g(B')\le b\,\mathbb E D(W_0\mid U\Vert Q_0)
                     + b\,\mathbb E\log P(2^{g/b})(U).
$$
Bound the last term by
$aD(U\Vert u)+a\log\mathbb E_u(P(2^{g/b}))^{b/a}$.
By (3) the log term including $a$ is at most
$\log\mathbb E_u 2^g$. Taking the supremum over $g$ proves (4).
The variational formula itself follows by nonnegativity of divergence
from the tilted probability, taking limits at zero masses.

## 3. A whole block and a correlated replacement

Take a consecutive block of $m$ dates bounded by group cuts. Let
$Z$ be the block numerator, $W_0$ its list of choices and $Q_0$
the product reference. For $U$ in $\mathbb Z/3^m$ and arbitrary
dependence with $W_0$ we have
$$
 D([U-Z]_{3^m}\Vert u)
 \le aD(U\Vert u)+2\,\mathbb E D(W_0\mid U\Vert Q_0)+e\gamma,      \tag{5}
$$
where $e$ is the number of fixed exceptional dates in this block.
Read from right to left in groups, i.e. low to high base-three
places. Condition at each group on the lower digits of $U$ and all
already read choices. These determine the lower output digits and
the incoming contribution. The current group contributes its
numerator times a unit at three. Earlier chronological groups cannot
affect these places. Apply (4) with the known translation, allowing the
full $\gamma$ cost at a fixed date. The sum of conditional output
divergences is at least the left side. On the right the two sums,
with coefficients one, give jointly the divergence of $(U,W_0)$
from $u\times Q_0$, by the chain rule in interleaved order. The
sum on the $U$ coordinates is at least $D(U\Vert u)$, so weighting
it by $a<2$ gives (5).

In the full numerator write the contribution as $T+vZ$ where $T$
is determined by the remaining random data $V$, and $v$ is fixed.
Introduce fresh $U$ uniform on $[0,3^m)$ independent of $(W_0,V)$,
and put
$$
                    G=f(T+vU),\qquad B'=[U-Z]_{3^m}.
$$
$B'$ is uniform. Given $B'$ and $f(T+vZ)$, the recovery of $G$
costs $o(n)$ bits. Indeed by (1) and the digit bound
$|Z|\le 3^m2^{o(n)}$, so the quotient in lifting $U-Z$ costs
$o(n)$ bits. Knowing this difference, one extra wrap bit suffices
to translate $y$ before reducing modulo $2^t$.

Apply (5) conditional on $G$. The expected conditional deficit
of $W_0$ given $U,G$ is at most the one given $V$, since $U$
is fresh and $G$ is a function of $U,V$. It follows that
$$
 \begin{aligned}
 H(f(T+vZ)) &\ge H(G\mid B')-o(n)\\
 &\ge (1-a)H(G)+aH(G\mid U)
           -2\,\mathbb E D(W_0\mid V\Vert Q_0)-e\gamma-o(n)\\
 &\ge \lambda H(f(T+vU))+(1-\lambda)H(f(T))
           -2\,\mathbb E D(W_0\mid V\Vert Q_0)-e\gamma-o(n).
 \end{aligned}                                                    \tag{6}
$$
In the last line use independence of $U,T$ and undo the known
translation at cost at most one wrap bit.

## 4. Activating a sparse list of blocks

For a fixed large $K$, split into $K$ blocks as equally as possible,
changing boundaries by at most three dates to respect groups.
Iterate (6), activating each block independently with probability
$\lambda$, meaning replacing its numerator by fresh uniform $U$.
An inactive block contributes zero. At each step the law of all
unprocessed choices is its original marginal, independent of the
fresh variables. Consequently the conditional deficits in (6) sum
to **exactly** $D(W\Vert Q)$ by the reverse chain rule, even along
each branch of the iteration. The fixed $K$ quotient costs sum to
$o(n)$, as do all exceptional dates. We obtain the lower bound
$$
            H(f(N))\ge H(f(N_{\rm new})\mid I)-2D(W\Vert Q)-o(n), \tag{7}
$$
where $I$ is the list of activated blocks.

For every fixed $\rho>0$ with $\lambda+\rho<\tau$, the probability
that the active length lies in $[(\lambda-\rho)n,(\lambda+\rho)n]$
is at least $1-O(1/(\rho^2 K))$ by the variance bound for the
independent indicators. We show that on every such list the
observation is injective for sufficiently large $n$ with $K$ fixed.
Thus we may take the lower limit in (7) divided by $n$, then let
$K\to\infty$ and $\rho\downarrow0$ to prove (2).

## 5. Injectivity at critical slope

Read the blocks from the right. Write $s_i$ for the cumulative number
of dates through block $i$, $s_0=0$, and $C_i$ the corresponding sum
of exponents $a$. A list of replacement integers $U_i$ contributes
$$
                     \sum_i 3^{s_{i-1}}2^{-C_i} U_i \pmod{3^n}
$$
to $y$. Here $0\le U_i<3^{s_i-s_{i-1}}$, with inactive entries zero.
Thus equal full residues imply identical lists, successively reducing
at each block and dividing by the corresponding power of three.

Suppose that distinct lists with the same observation recur at
arbitrarily large $n$. Fix their active indices along a subsequence.
Let $J$ be the difference of full residues as ordinary integers.
Then $0<|J|<3^n$ and $2^t\mid J$. Set
$\Delta_i=3^{s_{i-1}}2^{-C_i}(U_i-U'_i)$.
By (1) all $|\Delta_i|\le 2^{o(n)}$. For each inactive block put
$$
 Z_i=J-\sum_{l<i}\Delta_l
         \in 2^{-C_{i-1}}3^{s_i}\mathbb Z,\qquad
                |Z_i-J|\le2^{o(n)} .
$$
The divisibility follows by clearing earlier denominators, using
the inactive block and reducing the remaining terms modulo $3^{s_i}$.
All these $Z_i$ are nonzero because $|J|\ge2^t$.

Take a rational linear subspace of least dimension containing
infinitely many of the vectors $(J,(Z_i))$, and restrict to them.
On this space use the coordinate forms, each nonzero, giving $J$
the interval $[0,0]$ and $Z_i$ the interval $[s_{i-1},s_i]$.
At two choose a basis of forms by greedy inclusion in increasing
left endpoint order starting with $J$. At three choose one by
decreasing right endpoint. Let $L_0,R_0$ be the sums of the left
and right endpoints in those respective bases. Then
$$
                         R_0-L_0\ge\sum_{i\notin I}(s_i-s_{i-1}).
$$
Indeed at almost every cut the forms whose intervals start before
it and those whose intervals end after it together span the dual.
On inactive intervals their spans intersect in at least one nonzero
form. Integrating the sum of ranks minus the dimension gives
the stated inequality by the two greedy orders.

At infinity use the first basis with $J$ subtracted from each
other member. The log of the product of all basis evaluations
in their respective absolute values at $2,3,\infty$ is at most
$$
  -t+\gamma L_0-\gamma R_0+\gamma n+o(n)
       \le \gamma(\lambda+\rho-\tau)n+o(n).
$$
Here all real differences are subexponential, and the common
critical slope in (1) supplies the finite-place terms.
Multiply the vector by $2^{C_K}$ to clear denominators, preserving
this product. Use fixed independent coordinates on the selected
subspace as parameters. They are now integers of size $2^{O(n)}$.
The bases themselves are fixed rational systems on the subsequence.
The [finite-place Subspace Theorem][st] places these vectors in
finitely many proper rational subspaces because the displayed
coefficient is strictly negative. One would recur, contrary to
minimal dimension. In dimension one the ordinary product formula
already gives the contradiction. This proves injectivity and (2).

[pl]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L14335_binary_followers_from_correlated_digits/_proof.md
[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
