# Singularity at the fair joint volume threshold

**Explore · PROPOSED.** A consequence of the exact word pairs in
[UniversalOffsets][off]. The argument uses the joint real and
ternary address. It does not assert singularity of either marginal.
There is no transfer of a generic assertion to the distinguished
integer starts.

[PR 252, Solenoid][prior] already establishes the joint
and projected singularity by tape decoding and disjointness
under powers of three. Here we give a different proof using
volume and the affine word pairs, without a decoding input.

## 1. Joint law

Let $G=\mathbb R\times\mathbb Z_3$, with Haar measure $m$ given by
Lebesgue measure times ternary Haar probability. Write a rational
with denominator a power of two diagonally in both coordinates.
For independent gaps $g_i$ of probabilities $2^{-g}$, $g\ge1$,
put $S_i=g_1+\cdots+g_i$ and
$$
              Z=\sum_{i\ge1}3^{i-1}2^{-S_i}\ \in G.
$$
This converges almost surely, by the strong law $S_i/i\to2$
in the real coordinate and by trit divisibility in the other.
We claim
$$
                     \boxed{\ \mathcal L(Z)\perp m.\ }          \tag{1}
$$
This is the equality case for volume. Each branch
$f_g(z)=(3z+1)/2^g$ has Haar determinant exactly
$(3/2^g)(1/3)=2^{-g}$, its sampling probability.

## 2. An absolutely continuous component would force disjointness

The law $\mu$ satisfies
$\mu=\sum_{g\ge1}2^{-g}(f_g)_*\mu$ by removing the first gap.
Each $f_g$ takes null sets to null sets and has a null preimage
of each null set, by its nonzero constant Haar determinant on
its image. Hence any nonzero absolutely continuous component
is stationary too, by uniqueness of Lebesgue decomposition.
Normalize it to a probability $h\,dm$ with nonnegative density $h$.

For each $n$ iterate the stationarity equation over words $w$ of
$n$ gaps with first letter outermost. Since the probabilities
equal the determinants, it gives almost everywhere
$$
 h(y)=\sum_{|w|=n}{\bf1}_{f_w(G)}(y)\,h(f_w^{-1}y),
$$
with a summand understood to vanish off its image. Thus
$h(f_w x)\ge h(x)$ for almost every $x$ simultaneously for all
such words. With $X$ sampled from $h\,dm$ and $w$ an independent
fair word, the two random variables $h(f_w X)$ and $h(X)$ have
the same law, and both are finite almost surely. They are equal
almost surely by the inequality, for example by applying the
bounded strictly increasing test $t/(1+t)$. Every word has positive
probability.

It follows that for $E=\{0<h<\infty\}$ and each fixed $n$, the
sets $f_w(E)$ for distinct words of length $n$ are pairwise
disjoint up to null sets. Indeed $h\,dm$ and $m$ are equivalent
on $E$, and at almost every point of $f_w(E)$ the summand of that
word already accounts for all the positive density.

## 3. The incompatible recurrence

Use the compact quotient
$$
                K=G/(2\Delta\mathbb Z),
$$
where $\Delta$ means diagonal embedding. A fundamental domain
is $[0,2)\times\mathbb Z_3$. Haar probability on $K$ is the
image of normalized Haar on this domain. Write $\pi$ for the
projection. The set $E$ projects to a set $A$ of positive measure
since countably many translates of the fundamental domain cover
$G$. We may take Borel representatives, using the fundamental
domain to form $A$ by countably many pieces.

On $K$ the map $R([z])=[2z+1]$ preserves Haar probability.
Indeed multiplication by two is a surjective continuous group
endomorphism and translation preserves Haar measure. Consequently
some $d\ge1$ has $A\cap R^{-d}A$ of positive measure. Otherwise
all $R^{-j}A$ would be pairwise disjoint up to null sets.
Lifting this intersection back to $E$, a positive-measure set
of $z\in E$ has
$$
         2^d z+c\in E\quad\text{for some }c=2^d-1+2k,
                  \qquad k\in\mathbb Z.
$$
Here a positive quotient measure requires a positive measure of
lifts in $E$ by the same countable fundamental domains. Choose
one odd $c$ for which the set of such $z$ has positive measure.

Now [UniversalOffsets][off] (2) supplies words $P,Q$ with equal
numbers of gaps and
$$
                 f_Q(z)=f_P(2^d z+c).
$$
They are distinct since $d>0$. Applying $f_Q$ to the above
positive-measure set gives a positive-measure subset of
$f_P(E)\cap f_Q(E)$, contradicting §2. This proves (1).

## 4. Consequences and limit

The joint law remains singular on the compact quotient $K$ since
a null set projects to a null set by the countable decomposition.
The same holds on $G/\Delta\mathbb Z$. In particular on either
quotient the Fourier coefficients of the projected fair law
cannot be square summable, by Plancherel and uniqueness of
Fourier coefficients of finite measures.

The word pairs in this proof are used at equal numbers of gaps.
Their total shortcut lengths differ by $d$. This poses no
problem because the two determinants in §2 are each canceled by
the corresponding probability. The proof would fail if only
equal-total meetings were available, since it uses recurrence
under genuine powers of doubling.

This argument does not control the rate at which mass of the
finite approximations leaves sets of fixed Haar volume, or the
mass of a shrinking neighborhood of the integer diagonal. In
particular singularity alone gives no decay of the critical
ordinary moment.

[off]: UniversalOffsets.md

[prior]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SOLENOID.md
