# Recovering all fair bits on the quotient and separating the ternary powers

**Explore · PROPOSED.** We strengthen [Singular][sing]. The main
arithmetic input is the word construction of [UniversalOffsets][off].
The short entropy argument is adapted from
[PR 248, Green §3][green], where the law was biased and the
address ternary alone. Here the address is joint, and even its
image in a compact quotient will recover the entire fair tape.
No exceptional positive integer is excluded.

[PR 252, Solenoid][prior] already proves joint and quotient
tape decoding, separation (2) and the binomial mixture (3)
via a fair-tape pair estimate. We give an arithmetic route to
these results using (1), then develop the common infinite
measure model and its translation and exactness properties.

## 1. Statement

Write $G=\mathbb R\times\mathbb Z_3$ and embed dyadic rationals
diagonally. Draw an infinite tape $\omega=(\omega_i)_{i\ge1}$ of
independent fair bits. Let $S_i$ be the position of the $i$-th
one, $S_0=0$, and $g_i=S_i-S_{i-1}$. These gaps are independent
with probabilities $2^{-g}$. Use the almost surely convergent sum
$$
            Z(\omega)=\sum_{i\ge1}3^{i-1}2^{-S_i}\in G,
             \qquad \mu=\mathcal L(Z).
$$
Let $\pi:G\to K=G/\Delta\mathbb Z$ denote reduction by all
diagonal integer translates and put $\eta=\pi_*\mu$.
On this compact group write $A$ for multiplication by two and
$B$ for multiplication by three. The latter is an automorphism.
For surjectivity choose a diagonal integer shift to make the trit
coordinate divisible by three. For injectivity use that if
$3z=\Delta k$ then $3\mid k$.

We obtain all the following.

1. The projected address $\pi Z$ determines the entire bit tape
   almost surely, by a measurable decoder.
2. For an integer $d\ge0$ and **nonzero** integer $c$,
   $$
            \boxed{\mu\perp(z\mapsto2^d z+c)_*\mu.}              \tag{1}
   $$
   For $c=0$ the second measure instead dominates $2^{-d}\mu$.
3. For every integer $q\ge1$ and **every** integer $c$,
   $$
            \boxed{\mu\perp(z\mapsto3^q z+c)_*\mu.}              \tag{2}
   $$
   In particular the measures $\eta_k=(B^k)_*\eta$, $k\in\mathbb Z$,
   are pairwise mutually singular, while
   $$
             (A^n)_*\eta=2^{-n}\sum_{k=0}^n\binom nk\eta_k .      \tag{3}
   $$
4. The map $(k,\omega)\mapsto B^k\pi Z(\omega)$ gives a common
   measurable model for the two multiplications on the invariant
   infinite measure $\sum_{k\in\mathbb Z}\eta_k$. See §5.

## 2. Joint entropy

Use $f_g(z)=(3z+1)/2^g$ with compositions first gap outermost.
For $W=(g_1,\dots,g_n)$ and the joint sum $Z'$ of the remaining tape,
$$
              2^{S_n} Z=3^n Z'+K_W,\qquad
              K_W=\sum_{i=1}^n3^{i-1}2^{S_n-S_i}\in\mathbb Z.
$$
The variable $Z'$ is independent of $W$ and has law $\mu$.
Given $Z,S_n,\lfloor Z'_{\mathbb R}\rfloor$, the trit coordinate
specifies $K_W\bmod3^n$ and the real coordinate restricts
$K_W$ to a half-open interval of length $3^n$. Thus $K_W$ is
determined. In the integer sum for $K_W$ the exponents of two
are strictly decreasing. Recover the smallest one by binary
valuation, remove its term with coefficient $3^{n-1}$ and repeat.
This recovers all of $W$ using $S_n$.

The entropy of $S_n$ is $O(\log(n+1))$ by comparison with a
geometric variable of the same mean $2n$. The entropy of
$\lfloor Z'_{\mathbb R}\rfloor$ is finite. Indeed for some small
$0<p<1$ we have $\mathbb E(3/2^g)^p<1$ by negative logarithmic
drift, so $\mathbb E Z_{\mathbb R}^p<\infty$ by subadditivity.
Compare the integer-part law with probabilities proportional to
$(j+1)^{-2}$. Hence
$$
               H(W\mid Z)=O(\log(n+1)).
$$
On the other hand, after any known prefix one can invert its
affine map on $Z$, leaving exactly the tail address from an
independent fresh sequence. The entropy chain rule therefore
gives $H(W\mid Z)=nH(g_1\mid Z)$. Consequently $H(g_1\mid Z)=0$.
This decodes the first gap almost surely and, by iteration, all
gaps and all bits.

In particular the image laws $(f_P)_*\mu,(f_Q)_*\mu$ for distinct
prescribed words of the same number of gaps are mutually singular,
since these are the laws conditional on disjoint prefix events.
There is an analogous assertion at the binary level. Write
$$
                  L_0(z)=z/2,\qquad L_1(z)=(3z+1)/2.
$$
The tape sum satisfies $Z(\omega)=L_{\omega_1}(Z(\sigma\omega))$
with $\sigma$ the left shift. For distinct binary words of the
same length, the two compositions of the $L_i$ send $\mu$ to
mutually singular laws. In particular a gap $g$ is represented
by $g-1$ zeros followed by a one.

## 3. Separating all the translates

First take either $d>0$ and $c$ odd or $d=0$ and $c$ even
nonzero. The composition identity [UniversalOffsets][off] (2)
gives
$$
                 f_P(2^d z+c)=f_Q(z)
$$
with $P,Q$ of the same number of gaps. They are distinct because
the affine relation is nonidentity. Applying §2 and pulling back
by $f_P$ gives (1).

Next take $d=0$ and $c$ odd. Apply the identity at $(1,c)$
to $z/2$ to get
$$
                   f_P(z+c)=f_Q(L_0 z).
$$
The maps $f_P$ and $f_Q L_0$ represent different binary words
of the same length, since the original totals differ by one and
the first word ends in a one, the second in a zero. The binary
assertion of §2 gives (1).

For $d>0$ and even nonzero $c$, let $l=\min\{d,v_2(c)\}$.
Apply division by $2^l$ to both laws in (1). The first becomes
$(L_0^l)_*\mu\ll\mu$ by conditioning on $l$ initial zeros.
The second has parameters $(d-l,c/2^l)$ already covered.
Division is injective, proving (1). In the excluded case $c=0$,
the event of $d$ initial zeros contributes $2^{-d}\mu$ to the
law of $2^d Z$.

For (2) use
$$
      3^q z+c=2^q L_1^q(z)+c-(3^q-2^q).
$$
The all-ones conditional law $(L_1^q)_*\mu$ is absolutely
continuous relative to $\mu$. Thus (1) settles every case
except $c=3^q-2^q$. In this case divide both sides by $2^q$
and use mutual singularity of the all-zeros and all-ones
conditional laws from §2.

## 4. Passing to the compact quotient

A probability on $G$ singular to every integer translate of
another has mutually singular projection with that other law
on $K$. Indeed intersect countably many separating sets to get
a full set for the first measure null under every translate of
the other, then saturate it by all integer translations. This is
measurable on the quotient via $[0,1)\times\mathbb Z_3$.
It follows from (2) that $\eta\perp\eta_q$ for every $q\ge1$.
Applying the group automorphism $B$ and its inverse gives
pairwise singularity of the entire family.

To lift $\pi Z$, apply (1) with $d=0$. Choose a Borel set $E$
of full $\mu$-measure with $\mu(E+c)=0$ for every nonzero
integer $c$. Remove from $E$ all these translates. The remaining
full set projects injectively. Its inverse is measurable, for
example by enumerating the possible integer shifts from the
fundamental domain. This recovers $Z$ almost surely, then the
whole tape by §2.

For the **other** quotient by $2\Delta\mathbb Z$ used in
[Singular][sing], the address also recovers the tape. Moreover
its projected law $\nu$ satisfies $\nu\perp(R^d)_*\nu$ for every
$d\ge1$, with $R([z])=[2z+1]$. Indeed every lift of $R^d$ has
offset $2^d-1+2k$ odd, so (1) applies for each lift. The same
claim would be false for multiplication by two on $K$, as (3)
shows.

## 5. A common model for both multiplications

On the space of integers times fair infinite tapes, with counting
measure times fair probability, define
$$
                    \Phi(k,\omega)=B^k\pi Z(\omega).
$$
Pairwise singularity of the levels gives disjoint Borel full
sets for all of them by countable intersections and deletion
of null overlaps. By §4, $\Phi$ is a measurable isomorphism up
to null sets with $K$ carrying the infinite, sigma-finite measure
$$
                     \Lambda=\sum_{k\in\mathbb Z}\eta_k .
$$
Multiplication by three increases $k$ by one and leaves the tape
unchanged. Multiplication by two acts by
$$
     \boxed{\quad A\Phi(k,\omega)=\Phi(k+\omega_1,\sigma\omega).\quad}   \tag{4}
$$
Indeed $2Z(\omega)=3^{\omega_1}Z(\sigma\omega)+\omega_1$,
and reduction removes the final integer. This proves (3) and
invariance of $\Lambda$ under both maps.

For almost every image $(j,\omega)$ the $2^n$ preimages for
$A^n$ have the explicit list
$$
           (j-|w|_1,w\omega),\qquad w\in\{0,1\}^n,
$$
with $|w|_1$ the number of ones. Each is assigned conditional
weight $2^{-n}$ by the product model. These are all distinct
almost surely since the finitely many prefix insertions at every
level preserve absolute continuity with respect to the model
measure. They exhaust the fiber since
$$
          \ker A^n=\{\pi(\Delta m/2^n):0\le m<2^n\}.
$$
Consequently $\Lambda$ is invariant under every translation from
$\bigcup_n\ker A^n$. To check this on a nonnegative test function,
integrate the uniform finite-fiber average against $\Lambda$.
Translation by an element of the kernel permutes every such fiber.

This subgroup is dense. Given a real interval and a trit cell
modulo $3^l$, for sufficiently large $n$ there is a numerator
$m$ with $m/2^n$ in the interval and the required trit class,
by spacing $3^l/2^n$. Thus every nonempty open set has infinite
$\Lambda$-measure, since finitely many of its translates cover
the compact group and $\Lambda$ is infinite. Yet $\Lambda$
is Haar singular by [Singular][sing] and the automorphism $B$.
The lack of local finiteness is essential in this conclusion.

## 6. Exactness and the centered direction

For $r\ge1$ and $s\in\mathbb Z$, the map $D=A^rB^s$ on this
measure space is exact, meaning its decreasing tail sigma field
is trivial modulo null sets. In particular it is ergodic.
Its action in the model removes $r$ bits and increments the
level by $s$ plus their number of ones.

To prove exactness let $E$ be a tail event and use sets $E_n$
with $E=D^{-n}E_n$ modulo null sets. By invariance of $\Lambda$,
$E_n=D^{-m}E_{n+m}$ modulo null sets. Let $p_n(k)$ be the fair
probability of $E_n$ on level $k$. Then
$$
           p_n(k)=\mathbb E\,p_{n+m}(k+sm+Y_m),
                 \qquad Y_m\sim{\rm Binomial}(rm,1/2).
$$
The total variation distance of $Y_m$ from its translate by one
tends to zero by unimodality and its vanishing maximum atom.
Thus $p_n(k)$ is constant in $k$ for every $n$, and the same
constant for all $n$. On any level, the conditional probability
of $E$ given the first $rn$ bits is that constant by the model.
Martingale convergence makes it zero or one, proving exactness.

In particular the dense dyadic translations in §5 act ergodically.
An event invariant under their countable group modulo null sets
is, for each $n$, constant on almost every fiber of $A^n$ by
the uniform conditional law. It is therefore in the tail sigma
field of $A$, using the measurable finite-branch model.

The map $A^2 B^{-1}$, multiplication by $4/3$, is also conservative.
The level process is a lazy symmetric random walk, returning to
its initial level almost surely. This follows by ignoring the
zero increments and using recurrence of the simple symmetric walk
on the integers. At the first return the remaining tape is fresh
and fair by independence at a finite stopping time. The induced
map on each initial level therefore preserves its probability.
Poincaré recurrence there, on countably many levels, proves the
claim. Powers give the same conclusion in every direction
$r+2s=0$. When $r+2s\ne0$ the level leaves every finite set by
the strong law, so the map is not conservative.

## 7. Scope

All the levels have mass one but their sum is infinite on every
open set. In particular no uniqueness principle for finite invariant
measures applies to that sum. The exceptional set for the decoder
can contain the entire countable dyadic subgroup, including the
image of every diagonal integer. The model proves no recurrence
claim for one of those points, and no decay of the ordinary
critical moment.

[off]: UniversalOffsets.md
[sing]: Singular.md
[green]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/GREEN.md

[prior]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SOLENOID.md
