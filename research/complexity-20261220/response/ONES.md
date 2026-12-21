# One fixed word that defeats a general upper bound

**PROPOSED.** These tests use **only positive launches of the original map**. A string of ones in place of the string of zeros gives a one-bit disagreement bounded away from zero, with no Collatz conjecture assumed in either direction. The reason is that the observed bits are local in the binary expansion. A finite positive word can therefore carry exact information from an orbit on the negative half-line.

We give a fixed-edge version with few dependencies, then the population comparison under the written analytic inputs. Write $T(2a)=a,\ T(2a+1)=3a+2$, and $Q_j$ for the count of odd departures.

## 1. A concrete edge for each length

Take $k\ge3$, h tending to infinity with $h=o(k^2)$ and $k\le h^C$ for some fixed C. Let U be a common uniform $h+1$ bit word. Compare
$$
                  2^k(1+U)-6,\qquad 2^k(1+U)-5 .
$$
These positive integers differ only in bit zero. At the single date $k+h$ their parity disagreement tends to $1/2$.

In fact $-6\to-3\to-4\to-2\to-1\to-1$, while
$-5\to-7\to-10\to-5$. Their odd counts through k are $k+O(1)$ and $2k/3+O(1)$. Lift the two **signed** low words by $2^k(1+U)$. The word $1+U$ is uniform modulo $2^{h+1}$, which is enough for terminal parity. Apply [Kernel §4](KERNEL.md) to the gap $k/3+O(1)$, giving error $O(h/k^2+h^{-c})$ for some $c>0$. With $h=k$ this is the same reading date as [Pad (6)](PAD.md). The low words in this example change with k. The all-zero extension of any fixed pair of low words remains a different question.

## 2. Population statement

Use the rows of [Concentration](CONCENTRATION.md), with the uniform middle-third toggle, $h=\lfloor n^{3/2}\rfloor$, $t_*=\lfloor n/\mu\rfloor$, $k\ge t_*$ of order n. Let $(k-t_*)/\sqrt h\to\lambda\in(0,\infty]$. Define
$$
             r_{\rm one}=2^{k-n}-1,\qquad
             r_{\rm comp}=2^{k-n}-2 .
$$
The first word has **every intervening digit one**. The second is the bitwise complement of row 1 on all its positions. Let $p_1^-,p_5^-$ denote the natural densities, by positive magnitude, of negative starts reaching $-1,-5$ respectively. Under the signed adaptations in §3,
$$
 \boxed{\displaystyle
  \liminf d(r)\ \ge\ \tfrac12\kappa\,p_1^-p_5^-
                           \operatorname{erf}(\lambda/3)>0,\qquad
               r=r_{\rm one},r_{\rm comp}.}                      \tag{1}
$$
The coefficient $\kappa=0.9275116040809\ldots$ is that of [Single (2)](../flip_audit/SINGLE.md). If comparing two **independent** low words rather than a toggle, the lower bound is $p_1^-p_5^-\operatorname{erf}(\lambda/3)$ and the proof needs neither the angular estimate nor the one-bit comparison. No assertion that the two basins exhaust the negative integers is required.

For the complement row, write $x_r+2^k U=2^k(1+U)-y$ with $y=2^{n+1}-X$. Thus y runs through $(2^n,2^{n+1}]$. The low n bits of $y-1$ are the complement of the low n bits of X. Except when $2^i$ divides y, toggling i on X is exactly toggling i on y after the reflection. The exception probability is $2^{-i}$. Replacing the half-open interval by the usual octave costs $2^{-n}$.

Apply [Pad §§2–4](PAD.md) to the negative sources by magnitude. Their two fixed reference components have count difference $l/3+O(1)$ at $l=k-t_*$, so the two mixed ordered pairs in Pad (5) alone give the claimed lower bounds. Here the intercepts in the lift are signed with logarithmic size $O(n)$, well within Kernel (1).

For the all-ones row one has $y=2^n-X$. Restrict to $2^{n-j}<y\le2^{n-j+1}$ for each fixed $j\ge1$, of mass $2^{-j}$. The flip position is in the free bits for large n and the same replacement costs vanish. The proportional endpoints, scaled deadline and normalized count gap have the same limits in each such octave. Sum first over a finite set of these events, then take the set to exhaust the positive j. For the independent-word assertion, the two dyadic pieces may have **different** fixed j values. Their clocks and central counts differ by $O(1)$, so the mixed-component bound remains the same by the proof of Pad (3). Sum their product weights.

## 3. Inputs for the signed comparison

Write $T_-(y)=-T(-y)=(3^e y-e)/2$ for positive y, $e=y\bmod2$. We give the changes to the positive proof explicitly.

**Renewal.** The sampler in [Renewal §§1–3](../flip_audit/RENEWAL.md) uses the same fair parity words, with affine correction $-D(w)$ instead of $D(w)$. At a fixed count the prefix and suffix Fourier calculations conjugate the corresponding phases, and the residue estimates and the distinctness of corrections modulo $2^s$ are unchanged. In passing to a full block of integer representatives the state is nonnegative and occurs below $3^{a+q}$ since the additive correction now has negative sign and $0\le U+b/3^a<2^l$. For partial blocks use the same two-sided endpoint strip. The width recursion is unchanged. This proves tightness of the first visits and of arrival at a fixed finite floor. For the reverse inequality on a visit date in §3.1, apply the maximal-count estimate there. If all prefix counts up to $t_*$ are centered to within $L\sqrt n$, then for $t\le t_*-A\sqrt n$ every linear part $y3^{Q_j}2^{-j}$ through t exceeds $2^{(\mu A-\gamma L)\sqrt n}$. The negative correction divided by the linear part is a sum of at most t terms, each at most the reciprocal of a preceding linear part, by the affine formula. Thus it is $o(1)$ for fixed $\mu A>\gamma L$, ruling out a fixed visit that early. In §§4–6 the stationary trits are negated and the count coupling is identical. The only invariance estimate uses $T_-(y)\ge y/2$, so the ordinary means exist by the same comparison.

**Positivity.** Use the inverse rows of Renewal §7 for the minus rule. The affine interval becomes $Ry\le x\le R(y+C_0)$. Odd predecessors occur at $x=1\bmod3$ and equal $(2x+1)/3$. They are positive, even at 1. The translated comparison with trit weight $3\,1_{\{x=1\bmod3\}}-1$ follows by reflection, as detailed in [Angular §5](../flip_audit/ANGULAR.md). Thus row summability, residue averaging and a positive limiting row on a whole unit class persist. To reach that class backwards from a unit y use $(2^e y+1)/3$ with $e\ge2$ bounded as there, possible by choosing $2^e y$ congruent to three times a representative minus one. Every nonempty return for this rule has $3^q>2^t$ by the strict negative correction on at least one odd step. Its count fraction therefore exceeds $11/20$ even at y equal to 1. Thus the disjoint row argument applies to **both** 1 and 5. In the lower logarithmic bound use $1/x\ge1/(R(y+C_0))$ and $2^t(y+C_0)\le V$. This gives $p_1^-,p_5^->0$ from the natural means.

**One bit.** For [Reference](../flip_audit/REFERENCE.md), the ordinary signed interval can be translated by a sufficiently large multiple of $2^m$, m exceeding the whole horizon and the prescribed bit positions. This preserves counts and bits. The additive residual $T^t x-3^{Q_t}2^{-t}x$ is also unchanged for $t\le m$. For magnitudes, prescribing a zero in the flipped position corresponds under negation to a one except on a set of probability $O(2^{-i})$. The displacement on the signed tape is $-2^i$, which by exchange of the two arms gives the same symmetric Brownian law. These observations apply also to the mean cell comparison. The residual on magnitudes has the opposite sign and the same absolute bound. This supplies the path and approximation inputs of [Single §§2–3](../flip_audit/SINGLE.md). At the crossing in Single (4) the linear part everywhere through the crossing exceeds $2^{N-1}$ up to the stated rounding allowances. The polynomial residual therefore still leaves the states above the cutoff with high probability. In the bin arguments use $T_-^e c$ and the negation conjugacy for common affine pairs, with the same cardinalities and bounds. The angular input is [Angular §5](../flip_audit/ANGULAR.md). Single §4 now uses exactly the same densities and rotations. These arguments are written reductions depending on the indicated analytic proposals, not an independent verification of them.

## 4. What this rules out

At a distance $l\sim\lambda\sqrt h$ above the critical date every fixed earlier word has exponentially few exceptional final l-bit words by [Uniform (6)](UNIFORM.md). Yet for the two earlier words in §2 the final all-ones word really is exceptional. Uniform estimates insensitive to the **value** of the fixed bits cannot settle the all-zero case. This obstruction uses the original dynamics at every positive input, complementing the modified-map tests in [Three](../coupled/THREE.md).

[Finite checks](check_ones.py) test the signed identities using only exact integer iterates. They do not estimate an asymptotic convergence rate.
