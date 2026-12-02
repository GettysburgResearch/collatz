# One smaller ordinary source across arbitrarily many growing excursions

Let $T$ be the shortcut Collatz map. Start at an odd $M>5$ and compare the two ordinary trajectories of $M$ and $M-5$. The second starts with a halving to $g=(M-5)/2$. If $M=3q$ is the least bad multiple from PR192, then $g$ is good by the global floor $2g+1<M$ of PR195. A single fixed $g$ works throughout all the excursions below.

Use two pairs of physical states
\[
 A(H)=(H-5,H-10),\qquad B(K)=(K-37,K-41).
\]
The initial pair is $A(M+5)$. Each transition below means that applying the indicated number of shortcuts to **both** coordinates gives the displayed next pair. Their numbers of odd departures during the transition also agree. Only positive input states are used.

| Input | Exact integer guard | Output | Clocks | Odd departures per arm |
|---|---|---|---:|---:|
| $A(H)$ | $8^D\mid H,\ D\ge1$ | $A(9^D H/8^D)$ | $3D$ | $2D$ |
| $A(H)$ | $2048^E\mid H+32,\ E\ge1$ | $B(2187^E(H+32)/2048^E)$ | $11E$ | $7E$ |
| $B(K)$ | $2048^E\mid K,\ E\ge1$ | $B(2187^E K/2048^E)$ | $11E$ | $7E$ |
| $B(K)$ | $8^D\mid K-32,\ D\ge2$ | $A(9^D(K-32)/8^D)$ | $3D$ | $2D$ |

At $A(H)$ with $H\equiv26\pmod{32}$ the two arms meet five clocks later. At $B(K)$ with $K\equiv25\pmod{32}$ they also meet five clocks later. Both mergers use one odd departure from each source. Consequently any positive input obeying a finite sequence of the four guards and then the appropriate final guard has a strictly smaller **counted** sibling $M-5$ and a representative $g=(M-5)/2$. At its merger the scaled start $2g$ and $M$ have the same raw clock and odd count.

**The infinite case.** No selected $M=3q$ can follow infinitely many transitions, even if the lengths and choices vary on the actual path and neither final guard occurs. The witness remains the same ordinary integer $g$. Its positive orbit reaches one, so the second coordinate at every sufficiently late boundary is 1 or 2. The first coordinate then belongs to $\{5,6,7\}$, since its excess is 5 at $A$ and 4 at $B$. Each of these positive integers reaches one. This contradicts the badness of the original $M$. The argument has no recurrence or periodicity hypothesis on the schedule. A missing guard on a finite path remains possible.

## Verification of the physical transitions

For a signed reference $a$, its length-$t$ shortcut word with $p$ odd departures sends $a+2^t u$ to $T^t a+3^p u$. This follows by applying the same parities to each of the first $t$ inputs. The identity holds for every integer lift $u$ for which the actual source is positive.

The signed cycle at $-5$ has three clocks and two odd departures and contains $-10$. The cycle at $-17$ has eleven clocks and seven odd departures and contains both $-37$ and $-41$. This proves the two transitions that stay in the same pair. To switch from $A$, express the pair as $(V-37,V-42)$, where $V=H+32$. In eleven clocks $-37$ returns to itself, and the other signed trajectory is
\[
 -42,-21,-31,-46,-23,-34,-17,-25,-37,-55,-82,-41 .
\]
It also uses seven odd departures. Subsequent whole laps preserve the two signed centers and equal grades. To switch back, put $V=K-32$, giving $(V-5,V-9)$. The first six clocks of $-9$ visit $-13,-19,-28,-14,-7,-10$ with four odd departures, while $-5$ makes two full laps. At that point the two signed centers are $-5,-10$. This explains the lower bound $D\ge2$ on the switch back. At the two terminating residues one checks the five-clock pairs $(21,16)\mapsto(2,2)$ and $(-12,-16)\mapsto(-1,-1)$. The shift formula proves each assertion on its whole residue class.

## Realization and size

Every finite prescribed list starting at $A$, with any permitted exponents independently chosen and either compatible terminal test, gives an infinite ordinary progression. To see this, at each clock block of length $t$ the new parameter takes the form $3^p(V-v)/2^t$, for a specified integral $v$ and a positive $p$. Specifying any dyadic residue for the new parameter fixes one residue of $V$ modulo $2^t$ times the new modulus since $3^p$ is odd. Work backwards from the terminal residue modulo 32. Every nonempty first block at $A$ requires $M+5$ even, hence $M$ odd. CRT permits any prescribed **exact** $v_3(M)\ge1$ independently. Positive lifts may be chosen arbitrarily large.

The homogeneous height gain along a prescribed list is the product of $(9/8)^D$ and $(2187/2048)^E$ over its blocks. For sufficiently large lifts in its progression, the ratio of the final pre-merger native height to $M$ tends to this product. Thus the same strict descent survives arbitrarily many independently chosen blocks and arbitrarily large height relative to the original source. Actual first crossings above $2M$ occur, for instance, by starting with sufficiently many $-5$ laps. Neither the order test against $M$ nor the identity of its smaller companion is reset at a crossing.

## Height-independent interception after leaving a prescribed schedule

Stop after any prescribed finite schedule, before imposing a terminal test. Within its input dyadic cylinder write the starting parameter as $r+2^L u$, where $L$ is the total number of consumed clocks. The free parameter at the stopping site is $c+3^P u$ for a fixed integer $c$ and the total common grade $P$. Its slope is odd, so under binary Haar measure it is uniformly distributed in $\mathbb Z_2$ regardless of the accumulated height gain. The same assertion on residues modulo $2^t$ holds after any fixed ternary congruence restriction on the ordinary lifts.

Apply the scalar absorption estimate for equal-grade affine arms from Weaver 124, as stated and used in PR222. At either stopping state there are just two translates, separated by four or five. With one absolute constant $C$, the proportion of lifts whose actual pair has not achieved equal endpoints and equal cumulative odd counts within **$t$ more clocks** is at most
\[
           C/\sqrt{1+t}+ 2^t/J
\]
on any $J$ consecutive positive lifts of the prescribed congruences. Indeed the finite-time acceptance is periodic in the free lift index with period $2^t$. An incomplete period accounts for at most $2^t/J$. For the binary Haar conditional probability the last term is absent. The same conditional Haar bound holds after any stopping rule whose disjoint stopping cylinders each consist of full prefixes of the lengths actually consumed by their valid paired schedules: average the common upper bound over the leaves. Decisions based on further unread bits are outside this statement.

The constant is independent of the number of switches, the preceding clocks, the individual lap lengths, the original height, and the largest excursion reached before stopping. The application depends on carrying the same strict original sibling back to one of two fixed affine profiles. The estimate alone allows a surviving specified ordinary integer after a finite exit. [Scalar predecessor and the affine-family estimate](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)

PR205 proves a forced first crossing or a restricted cycle for the selected least bad multiple. PR195 supplies the global good floor needed for the companion. Earlier fixed-source splicing uses physical mergers and keeps the original-source order test. The result here uses an explicit reversible switch between two growing signed cycles and the same positive companion at every boundary, including for nonperiodic schedules. [PR205](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md) · [PR195](https://github.com/GettysburgResearch/collatz/blob/51d97cbe17054415acaf95e422801a3532545033/research/astra-unconventional-20261126/cycle/GOOD_NEIGHBORS.md) · [Earlier fixed-source splicing](https://github.com/GettysburgResearch/collatz/blob/40c59116ba9a3f94565d9782e4ffe3c97cc0ce71/research/paired-comparison/fixed-source-splicing/README.md) · [Exact integer replay](check_switched_cycles.py)
