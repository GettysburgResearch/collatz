# Lagarias's numerator bound at closing divisors

**PROPOSED and partly kernel-checked.** For a binary word $w$ of length
$n$ and weight $k$ put
$$
 N(w)=\sum_{i:w_i=1}2^i 3^{\sum_{j>i}w_j},\qquad D=2^n-3^k .
$$
The initial bit is the first step of the ordinary shortcut.
Write $F_{n,k}(a;M)$ for the number of these words with numerator
$a\bmod M$, $M>0$. All logs in this note are binary.

[Naoufal El Jaouhari, rStation paper 445 v2, 25 December 2026][445]
disproves the unrestricted polynomial estimate of
[Lagarias, Conjecture 4.2][lag]. Its §7 specifically leaves open
variants restricted to closing divisors and positive cycles.
We show that **positivity and a closing divisor together suffice**
for the polynomial estimate. Positivity alone does not suffice
([counterexamples](Resonance.md)). The proof uses classical elementary
word identities. We make no priority claim for the rotation argument.

## 1. Main bound

For $n\ge1$ and every $M$ dividing $|D|$, take $0\le a<M$.
For $Q=\max(2^n,3^k)$,
$$
 F_{n,k}(a;M)\le
       (n+1)(1+k\mathbf1_{a\ne0})
                        \left(1+\left\lfloor\frac{k Q}{2M}\right\rfloor\right).
                                                               \tag{1}
$$
[Closing.lean](Closing.lean) proves this for every duplicate-free list
of words with the specified parameters. Its inputs are the exact equality
$2^n\equiv3^k\bmod M$ and coprimality to two. The latter follows since
$D$ is odd for $n\ge1$.

For $3^k<2^n$ we have $Q=2^n$. Thus the polynomial-loss
$O(n^3\max(1,2^n/M))$ bound holds for **every** residue for these
positive rational cycles, with one power of $n$ saved at residue zero.
Summing over admissible $k$ costs at most another $n+1$. For either
sign the full denominator $M=|D|$ also satisfies the polynomial estimate:
if $3^k\le 2^{n+1}$ then $Q\le 2^{n+1}$, otherwise $Q/M<2$.

For a positive integer cycle the residue is zero at the full denominator,
and a cycle of least period $n$ gives $n$ distinct rotations there.
Bound (1) remains too large to exclude it. Compare the exact zero-fiber
target of the [earlier repository note][atom]. For the opposite sign,
(1) alone leaves a gap for some proper divisors.

## 2. A cut with small numerator

For $w=uv$ choose the cut minimizing
$3^{\mathrm{wt}(u)}2^{|v|}$ among all cuts. The ratio
$3^{\mathrm{wt}(z)}/2^{|z|}$ of every suffix $z$ of $vu$ is
at most $Q/2^n$. In fact if $z$ is a suffix of $u$, compare with
the cut just before it in $w$ to bound the ratio by one.
Otherwise $z$ is obtained by deleting a prefix of $v$ from $vu$.
That prefix has ratio at least one by comparison with the later
cut in $w$. Each summand in $N(vu)$ is therefore at most $Q/2$.
This proves $2N(vu)\le kQ$.

The identities
$$
 \begin{aligned}
 N(uv)&=3^{\mathrm{wt}(v)}N(u)+2^{|u|}N(v),\\
 2^{|u|}N(vu)&=3^{\mathrm{wt}(u)}N(uv)+D N(u)
 \end{aligned}
$$
transport the residue to one determined by $|u|$ and
$\mathrm{wt}(u)$. When $a=0$ the weight is unnecessary.
Consequently these labels and $\lfloor N(vu)/M\rfloor$ recover
$N(vu)$ exactly. At a given length and weight the numerator
determines the word. Its parity gives the first bit and after
subtracting that bit's contribution one divides by two and repeats.
Undo the rotation using $|u|$. Counting codes proves (1).

## 3. Divisors belonging to a proportional subword

A further elementary case covers **both signs**. Suppose
$n=h l$, $k=h j$, $h\ge2$, $l\ge1$ and take
$M=|2^l-3^j|$ or a divisor thereof. Then
$$
                    F_{n,k}(a;M)
                        \le O(n^5)\max(1,2^n/M).                 \tag{2}
$$
This applies in particular to negative cycles whose specified divisor
already closes after a proper proportional fraction of a lap.

Every cyclic binary word with these counts has an interval of length
$l$ with exactly $j$ ones. The average count is $j$ and the sliding
counts change by at most one. Rotate to put this interval first and
pay at most $(n+1)(k+1)$ choices for the cut labels as in §2.
The rest of the rotated word has
$\binom{(h-1)l}{(h-1)j}$ possibilities. For each, the prefix numerator
is fixed modulo $M$ by concatenation, since the coefficient $3^{(h-1)j}$
is a unit when $j>0$. At $j=0$ the word is unique.
Apply (1) to the prefix, noting $M\le Q'=\max(2^l,3^j)$.
It remains to check
$$
                    \binom{(h-1)l}{(h-1)j} Q'\le 2^{hl}.
$$
For $Q'=2^l$ this is immediate. For $Q'=3^j$, the binomial theorem
bounds the left side by $(1+3^{1/(h-1)})^{(h-1)l}\le 2^{hl}$.
For the last inequality use convexity of
$\log(1+3^t)$ between zero and one, giving
$\log(1+3^t)\le1+t$ directly.

[445]: https://rstation.ai/problems/collatz/papers/445/v2
[lag]: https://doi.org/10.4064/aa-56-1-33-53
[atom]: https://github.com/GettysburgResearch/collatz/blob/ff3e068fa44eb85bb918580b2e10e18c027a18e6/research/lean-global-resolvent-20261121/overview/longshot/cycles/IDENTITY_ATOM_ATTEMPT.md

