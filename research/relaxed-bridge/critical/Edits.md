# Early relaxed moves cannot change the two limiting tests

**Explore · PROPOSED, source-qualified.** We combine the
finite-tape upper bound of [Window (2)](../exceptions/Window.md)
with the ordinary results in [Speeds](Speeds.md). This gives
one test in which the entire early schedule may be optimized
after seeing the launches. It does not force a specified
exceptional integer to admit any ordinary shortcut repair.

## 1. Statement

For almost every $u\in[1,2)$ use the $m$ nested launches
$X_s=\lfloor2^s u\rfloor$ for $m\le s<2m$. Time means
**number of divisions**. In a slot one may use
$$
         x\longmapsto E^r(Tx),\qquad E(z)=9z+2
$$
for any nonnegative integer $r$, paying $r$ violations.
This is the relaxed rule in [Window §1](../exceptions/Window.md),
including consecutive extra moves.

Allow at most $K=K_m$ violations per launch, all within the
first $h=h_m$ slots. The schedule may be different for every
launch, with joint hindsight across all launches and all future
bits. The **common bounds** $K,h$ can also be chosen with
hindsight. Suppose
$$
                      K(h+K)=o(m/\log\log m).                     \tag{1}
$$
Then all but $o(m)$ of the launches satisfy this simultaneous
conclusion. **Every** allowed path agrees with the ordinary
one in state and cumulative multiplication count by slot
$\lfloor m/2\rfloor$. The agreement persists thereafter.

Consequently the entropy law (1) and the common-date collision
law (4)–(5) of Speeds hold unchanged for arbitrary such
choices, including in the presence of cycles or escape.
Also, with $p$ the density reaching 1, the fraction of these
$m$ launches for which **some** allowed path reaches 1 by
slot $10m$ tends to $p$. In particular, if a single ordinary
failure exists then a positive fraction of the sampled
launches cannot be repaired under (1), even with no deadline
after the intervention.

## 2. Uniformity for one binary expansion

Fix $0<\epsilon<1$ and a dyadic integer $M=2^a$.
Treat all $M\le m<2M$ together. Put
$$
              r=\lfloor M/(C_\epsilon\log a)\rfloor .
$$
For now fix positive integer budgets $K,h\le r$. For each
$s\in[M,4M)$ flag the existence of a schedule still unmerged
in grade or state at slot $r$. By Window, this flag depends
only on the $r$ binary digits of $u$ ending at position $s$,
and its expectation is at most
$$
                       C\sqrt{K(h+K)/r}.
$$
In each residue class $s\bmod r$ the flags are independent
since the digit intervals are disjoint. The empirical fraction
$Z$ over the $3M$ positions satisfies
$$
         \Pr(Z-\mathbb E Z>\epsilon)\le
                         \exp(-c\epsilon^2 M/r).                  \tag{2}
$$
Indeed write $Z$ as a weighted average of the class averages,
with weights proportional to class sizes. By convexity, the
exponential moment of its centered value at $\lambda>0$ is
at most the largest corresponding centered moment of a class
average. The latter is at most
$\exp(\lambda^2/(8\lfloor3M/r\rfloor))$ by Hoeffding's lemma.
Optimize in $\lambda$ to obtain (2).

Take the union over all powers of two for $K,h\le r$.
There are $O(a^2)$ pairs, so $C_\epsilon$ can be chosen
to make the exceptional probabilities summable in $a$.
Borel–Cantelli and a countable intersection give these
bounds simultaneously for a sequence $\epsilon\downarrow0$,
eventually for each fixed $\epsilon$.
For any positive choices as in (1), round each up to a
power of two. The product bound remains $o(r)$ for each
fixed $\epsilon$, so both fit and the expectation is $o(1)$.
A zero budget or an empty window is trivial.

The flagged fraction on $[m,2m)$ is at most $3Z$.
Letting $\epsilon$ decrease proves the simultaneous conclusion.

## 3. Consequences and two budget conventions

Changing $o(m)$ entries in a histogram on $m$ observations
changes collision probability by $o(1)$ by coupling two
indices, and entropy by $o(\log m)$ by conditioning on the
change indicator and then the index. No allowed path can
reach 1 in the first $r$ slots since every slot at worst
halves the input. On unflagged indices first arrival at 1
is therefore identical, including the possibility of no hit.
[PrefixClocks](erase/PrefixClocks.md) for target 1 implies
that the ordinary proportion reaching 1 by slot $10m$ tends
to $p$. The unrestricted eventual frequency is also $p$ by
[empirical prefixes](erase/Prefixes.md).

If $p<1$, take $\epsilon$ sufficiently small relative to
$1-p$, then choose $\delta>0$ small enough that the rounded
expectation in §2 is at most $\epsilon$ whenever
$K(h+K)\le\delta m/\log\log m$. Even these common bounds
leave at least $(1-p)/2$ of all launches unrepairable for
all sufficiently large $m$.

A version allowing different budget pairs at each index holds
under the stronger condition
$$
            \max_s K_s(h_s+K_s)
                 =o\!\left(\frac{m}{(\log m)^2\log\log m}\right).
$$
In (2) use one flag for the union over all rounded pairs
whose product is at most four times a **dyadic** threshold.
For each dyadic $h$ only the largest permitted $K$ matters,
by monotonicity, so the expectation bound loses a factor
$O(\log m)$. The stronger condition absorbs this loss.
There are only $O(a)$ thresholds up to $r$ to include in
Borel–Cantelli. This proves the claim. These logarithmic
losses are sufficient conditions for one nested sample. No
claim of sharpness for this sample is made.
