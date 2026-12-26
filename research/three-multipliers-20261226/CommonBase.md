# A uniform decision procedure for periodic affine rules with a common integer base

**Proposed result, 26 December 2026.** A direct complement to the permutation claim in the screenshot. No injectivity is assumed, and translations are allowed. This note gives a self-contained argument for review, with no priority claim.

## 1. Statement

Let $b\ge2$ and $M\ge1$ be integers. For each $r\bmod M$ choose an integer $p_r$ of either sign or zero, and a rational $c_r$. Suppose the resulting rule
$$
                 F(x)=b^{p_r}x+c_r,\qquad x\equiv r\pmod M
$$
maps all positive integers to positive integers. There is a **uniform algorithm** taking this table, a positive launch $x$, and a positive target $y$, that decides both whether the trajectory reaches $y$ and whether its forward orbit is finite. For a fixed map and fixed target, a prefix of $O(1+\log x)$ actual steps suffices for both decisions with the certificates below.

More strongly, for fixed $y$ the set of launches hitting $y$ and the set of launches with finite orbit are effectively regular languages in base $b$. Thus one can also decide whether every launch hits $y$, or whether all orbits are finite.

This applies to the two formulas $x/2$ and $2x+2$ in [TwoAffine](TwoAffine.md) for **every** periodic selector that is total, including selectors with a positive density of even exceptions. It includes any number of formulas. It excludes the ordinary shortcut whose slopes $1/2,3/2$ are multiplicatively independent.

**Three affine formulas can already give an infinite-order permutation.** Use $2x$ on evens, $x+1$ on $1\bmod4$ and $(x-1)/2$ on $3\bmod4$. The respective images partition the positive integers into multiples of four, numbers congruent to two modulo four, and odd numbers. Each branch is one-to-one. Every orbit escapes, since an odd integer decreases while congruent to three modulo four, then becomes even and doubles forever. This illustrates the difference between the screenshot's finite-order conclusion for two formulas and the decision result here. The latter still applies to this three-formula permutation.

## 2. A finite table of first drops

Along a trajectory define
$$
       H_0=0,\qquad H_{i+1}=H_i+p_{F^i(x)\bmod M}.
$$
The first drop is the first $i\ge1$ with $H_i<0$. This concerns the product of the slopes, regardless of the actual sizes of the visited integers. For each residue choose its smallest positive representative $a_r$.

Up to and including the first drop from $a_r$,
$$
       F^i(a_r+kM)=F^i(a_r)+kM b^{H_i}\quad(k\ge0).       \tag{1}
$$
Indeed, before the drop the second term is divisible by $M$, so the same rule is used at the next step. The same proof applies forever if there is no drop. In particular the first-drop time is a property of the residue. At a finite drop the output has the form
$$
                 D_r(x)=F^{\tau_r}(a_r)+(x-a_r)/b^{q_r},
              \qquad q_r=-H_{\tau_r}\ge1.
$$
Here $b^{q_r}$ divides $M$ by integrality, taking $k=1$ in (1).

The following procedure computes all finite records $(\tau_r,q_r,F^{\tau_r}(a_r))$ without waiting for a nonexistent drop. Start with an empty table. In repeated passes try each missing residue independently.

1. Take one ordinary step from $a_r$. Keep the current integer $z$, elapsed time $t$ and relative exponent $h$.
2. If $h<0$, store the record. Otherwise look up $s=z\bmod M$. If that record is missing, defer this attempt. If present, replace $z$ by $D_s(z)$, add $\tau_s$ to $t$, subtract $q_s$ from $h$, and repeat step 2.

Each lookup that succeeds reduces $h$ by at least one. Stop when a full pass adds nothing. Every record is correct, since during a skipped segment the height never drops below its initial height until the final step. Conversely if a drop exists, each needed child drop must occur by that same date and has strictly smaller duration, as the first step was already taken. Induction on the duration proves that the procedure finds all finite drops.

## 3. The residues with no drop

For every missing residue, take the first step and the same successful lookups until the first missing lookup. The resulting finite block runs to another missing residue. Its duration, endpoint residue, and all the intervening affine maps are independent of the starting member of the class, by (1). The endpoint exponent is nonnegative. Thus we have a deterministic map on finitely many missing residues, each edge acting on the corresponding integers by a strictly increasing affine formula of slope at least one.

After a bounded number of these edges the residue sequence cycles. Follow a complete cycle starting at a value $u$. Its composite $G$ maps the entire positive residue class back to itself and has slope $B\ge1$. Since $G(a_r)\ge a_r$ for its smallest member, $G(u)\ge u$. Equality proves eventual periodicity. Strict increase gives divergence, since each successive gain is the previous gain multiplied by $B$. At each intermediate position in the cycle the successive values are also strictly increasing in this case, by positivity of all slopes. For a target $y$ it suffices to check the initial part and at most $y+1$ complete cycles. Once each position has passed $y$, no new hit is possible.

## 4. Combining the cases

While in a residue with a finite drop, follow that complete block, checking for the target along it. Stop on a repeated block-start value or an arrival in a no-drop residue. This always terminates. Indeed for a computable fixed constant $C\ge1$, all block endpoints satisfy $D_r(x)\le x/b+C$. After $O(1+\log x)$ consecutive such blocks the starts are in a fixed finite interval which is invariant under every further drop. Each block has bounded length depending only on the table. Section 3 finishes the other case. This proves the decision and time assertions, with no small bound on the table-dependent constants.

## 5. Regular languages

Here is an explicit finite-memory implementation of the launch test. Read base-$b$ digits least significant first. Use the standard canonical encodings, optionally reversing the language at the end. In a finite-drop block the macro update can be written
$$
                 x\mapsto \lfloor x/b^{q_r}\rfloor+d_r
$$
with a fixed integer $d_r$, since $b^{q_r}\mid M$. Keep the current integer in the form $x=N+c$, where $N$ is the unread digit string as an integer and $c$ is a signed carry initially zero. Consume $q_r$ digits of value $v$ and replace the carry by
$$
                 \lfloor (v+c)/b^{q_r}\rfloor+d_r .
$$
This carry remains in an effective bounded interval by contraction. Each block therefore consumes a bounded positive number of digits. Once the unread part is shorter than a fixed buffer, the remaining answer is a finite table using §4.

To select the next residue, factor $M=M_0M_1$, with $M_0$ coprime to $b$ and $M_1$ dividing a fixed power $b^L$. A bounded buffer supplies $N\bmod M_1$. Guess the initial $N\bmod M_0$ in finite control, update it by subtracting each consumed digit and multiplying by $b^{-1}\bmod M_0$, then verify the guess by requiring residue zero at end of input. Ignore a modulus of one. This is a finite automaton with a finite initial choice, hence recognizes a regular language.

All target checks within a finite block use finitely many fixed positive-slope affine formulas, including the identity at its start. The same holds for the bounded number of cycles needed in §3. Each equality to $y$ therefore asks if $N+c$ is one of finitely many fixed integers. Finiteness in §3 likewise reduces to an affine equality, possibly identically true or false. Such checks need only a bounded buffer and carry, since a long canonical unread part exceeds every fixed threshold. If a decision comes before the input ends, read the rest to verify the modular guess. With finitely many short cases handled as above, this proves effective regularity.

**Finite control also fits.** One can add a finite set of control states, letting the current state and residue choose both the formula and the next state. Use a pair consisting of the control state and residue in every table above. The lift (1) preserves the control state as well as the tested residue before each step, and every finite-drop record now stores its exit state. A no-drop cycle returns to the same state and residue, so the monotonicity and hitting argument is unchanged. The digit reader keeps the extra state in finite memory. This proves the same assertions for any fixed starting control state, including a target specified by both an integer and a control state. Thus a finite instruction pointer alone does not overcome this particular restriction on the slopes.

## 6. Consequence for two positive slopes

Take any two positive rational slopes with a nontrivial multiplicative relation. Except when both are one they are integer powers of some rational $P/Q>1$ in lowest terms, by factoring into primes and taking a primitive generator on the common line of exponent vectors. If one exponent is positive and the other negative, $Q>1$ is impossible. In fact an affine formula with slope in lowest terms of denominator $d$ can take integer values on at most one residue modulo $d$, by subtracting two outputs. The two denominators would be powers of $Q$ and $P$, coprime and both greater than one. The Chinese remainder theorem gives an input avoiding both. Thus the mixed case has an integer base and is covered above.

For completeness, if all slopes are at most one, all strict contractions eventually decrease the input. With exactly two formulas, a lone translation paired with a contraction might increase it. In the case of a translation and any other nonunit slope, follow translations from a given residue until the next use of the other formula or a repeated residue. Such a run has bounded length or lasts forever, since translation updates the residue deterministically. An endless run has nonnegative increment by positivity and is decidable. Bounded runs combined with a strict contraction reduce large inputs, as in §4. If the other slope exceeds one, bounded runs combined with it strictly increase every sufficiently large input and keep all intermediate values above the target for large enough starts. For a nonzero translation increment this gives a computable cutoff. Above it the expansive case must diverge, since bounded translation runs always lead to another growth step and infinite translation runs must increase strictly. In the contracting case one keeps following bounded blocks until finding an endless translation run or a repetition, using the same trapping bound as in §4.

If the translation is the identity and the other formula is an expansion $g(x)=(P/Q)x+d$, an integer slope is covered by §§1–5. Otherwise put $a=d/(1-P/Q)$, the rational fixed point. Consecutive uses of this expansion give $g^k(x)=a+(P/Q)^k(x-a)$. For $x$ different from $a$ these cannot all be integers. After multiplication by a common denominator for $a$ and $x-a$, integrality would force arbitrarily high powers of $Q>1$ to divide the same nonzero integer. Hence direct simulation always reaches a fixed point in this case. Two strict expansions or two strict contractions are immediate by the same large-input test. Two translations are already covered by $p_r=0$.

Consequently both questions are uniformly decidable for two periodically selected affine formulas with multiplicatively dependent positive slopes. This says nothing about the independent-slope case in general. The lifting argument relies on the common integer base.

## 7. Verification

Run `python3 -B check_common_base.py`. The program computes the finite-drop table, decides the two launch questions, and compares its outputs against direct trajectories when available. It also tests the lift, the no-drop cycle certificates and the carry update. In the included run, 995 maps gave 4,582 finite-drop records and 2,814 no-drop edges. Of 35,820 launch and target decisions, 6,682 predicted hits were checked directly. A finite simulation with no repeat or hit is never used as a proof of divergence. The regular-language construction and finite-control extension are written proofs. The program tests the integer dynamics without further control states.
