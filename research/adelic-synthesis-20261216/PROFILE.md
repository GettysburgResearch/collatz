# A single determinant for the full precision and rank profile

**PROPOSED theorem.** This sharpens [Budget](BUDGET.md). One pays for the **total** number of corrupted columns of one selected minor. A clean minor is unnecessary. This gives a coefficient-one inequality with differing ranks, prime powers and error rates, and a fifth-power error threshold. There is no probabilistic assumption on the orbit or on the errors.

## 1. A weighted minor lemma over the integers

Take the distinct shortcut segment, launch condition and cube A of [Rigidity §1](RIGIDITY.md). Fix an integer $l\ge2$, $n\ge C l^2$ for a sufficiently large absolute C. Suppose no periodic tail starts by $n/6+l$ with primitive period at most $2^l$. On a hypothetical escape this is automatic.

Give every cell a nonnegative cost $w_{ijk}$ of mean $\mu$. Then there exist two arithmetic lists of length l with the same nonzero step on the first two legs, and l distinct columns k on the third leg, with these two properties:

* The $(2l-1)$-by-l matrix of heights indexed by the sum of the first two list positions and by k has rank l over the rationals.
* The cost on the full $l\times l\times l$ box of lists is at most $K l^6\mu$ for an absolute constant K.

**Proof.** Put $R=l-1$. We use the proof of Rigidity §§2–4 with two modifications, specifying the constants in order of choice. Suppose the promised lists do not exist.

First choose the two consecutive lists by averaging as there, so the sum of all square costs over k is $\le C_0 l^2\mu n$. Discard the k whose square costs exceed $B l^4\mu$ for a large absolute B. This loses at most $(C_0/B)n/l^2$ dates, with no loss if $\mu=0$. The matrix on the retained columns must have rank $\le R$. Otherwise l linearly independent columns would give the required lists with cost at most $B l^5\mu$, for $K\ge B$. Thus we have the same recurrence outside at most $(C_0/B)n/l^2$ exceptional dates. A zero-order relation is excluded by positivity.

Use $F_t,Y_t,I,U(h)$ as in Rigidity §§2–3. Fix a small absolute $\delta>0$. For $0\le h\le n/32$, we claim that
$$
                \delta n/l^2\le U(h)\le 2\delta n/l^2              \tag{1}
$$
is impossible. Otherwise form the scalar f and the random signed lists there. The chance of hitting any nonzero at positive displacement is $O(l^2U(h)/n)<1/3$ on taking $\delta$ small. Assign to each derived cell the sum of the costs of the at most $2R$ original cells used by its linear functional in the third leg. Total derived cost on the shortened cube is $\le 2R\mu n^3$. By the two-preimage count in Rigidity §3 the expected total on the derived lists is
$$
       O\left(\frac{l^3\cdot 2R\mu n^3}{U(h)n^2}\right)
                    \le C_2 l^6\mu/\delta .
$$
Choose $K\ge 4 C_2/\delta$. With positive probability the total is at most $K l^6\mu$ and all positive displacements vanish. If $\mu=0$ the cost condition is automatic.

Restrict the two lag positions to $a=b$ and read the derived matrix across the third list e. It is triangular with nonzero diagonal since the displacement is $2(a-e)$. Each column e is a linear combination of original columns on these same l rows. By multilinearity of its determinant, some selection of **one original column per e** has nonzero determinant. These columns are necessarily distinct. Their entire original box has cost bounded by the derived cost, since every chosen column was charged at every pair of lag positions. This is precisely the promised witness, a contradiction.

Choose $\delta$ small enough also for the following argument, and $B$ large enough that $C_0/B<\delta/2$. Enlarge K to dominate B. Since the increments of U are at most $(C_0/B)n/l^2$, starting at zero U cannot cross (1). Telescoping at most 40 times and averaging as in Rigidity §3 gives a two-sided recurrence of dimension at most R agreeing on I except at $O(\delta n/l^2)$ dates. The implicit constant is absolute and independent of $\delta,B,K$. Rigidity §4 now forces the excluded periodic tail for sufficiently small $\delta$ and large C. This proves the weighted minor lemma.

## 2. Simultaneous inequality

Use any of the prime-power fit models of [Budget §1](BUDGET.md). For each selected prime p choose its own depth $a_p$, rank $r_p$ and failed fraction $\epsilon_p$. Then, under the hypotheses of §1 and with $H=\log\max_{t<3n}x_t$,
$$
 \boxed{\quad
    \sum_p a_p\log p\,
      \left(1-\frac{r_p}{l}-K l^5\epsilon_p\right)_+
                  \ \le\ H+\tfrac12\log l .\quad}                 \tag{2}
$$
Here $z_+=\max(0,z)$. One may choose the best available depth and fit separately at each prime. Depths at one prime cannot simply be summed.

Indeed restrict first to a finite set of primes with positive parentheses. Use as cell cost the sum of $a_p\log p$ over those primes failing there. Thus $\mu=\sum_p a_p(\log p)\epsilon_p$. Select the lists in §1 and a nonzero integer l-square minor D on their sum rows. If $b_p$ columns of the box contain any failed cell at p, then
$$
         \sum_p a_p(\log p)b_p\le K l^6\mu .
$$
On the other columns the sum rows factor through $\le r_p$ coordinates modulo $p^{a_p}$ by Budget §2. Consequently $v_p(D)\ge a_p(l-r_p-b_p)$, where a negative lower bound is harmless. Summing over p gives
$$
   \sum_p a_p(\log p)(l-r_p)-K l^6\mu
              \le \log|D|\le l(H+\tfrac12\log l)
$$
by the product formula and Hadamard. Divide by l and take the supremum over the finite sets. This proves (2).

For instance on an escape choose $l=2r+1$. All prime powers admitting rank at most r and error at most $c r^{-5}$, for a small absolute c, have log lcm at most $4(H+\tfrac12\log l)$. For exact fits of rank $o(l)$ the leading coefficient of H approaches one. On a fixed launch one may again restrict exact fits to an initial cube of side $O(l^2+\log x_0)$.

## 3. Sharper form with independent fits at every precision layer

In fact the profile can be integrated over **all depths at each prime**. For each pair $(p,a)$, $a\ge1$, take an independent fit at precision $p^a$, with its own rank $r_{p,a}$ and error fraction $\epsilon_{p,a}$ in the models of Budget. Then
$$
 \boxed{\quad\sum_p(\log p)\sum_{a\ge1}
       \left(1-\frac{r_{p,a}}l-K l^5\epsilon_{p,a}\right)_+
                    \ \le\ H+\tfrac12\log l .\quad}                \tag{3}
$$
Each depth contributes **one** $\log p$, not $a\log p$. Missing depths can be omitted. This recovers (2) by reusing each chosen fit at every lower depth where it is valid. The deeper model need not agree with any shallower fitted tensor.

To prove (3), choose a finite set of pairs with positive parentheses and give each failed cell cost $\log p$ for each such pair where it fails. Select a single minor as above. Write its l Smith orders at p as $s_1,\ldots,s_l$. At every selected depth the matrix factors modulo $p^a$ through $r_{p,a}+b_{p,a}$ coordinates, where b counts contaminated columns. Hence
$$
           \#\{j:s_j<a\}\le r_{p,a}+b_{p,a}.
$$
Indeed the column module modulo $p^a$ is contained in the span of that many columns of a lifting factor. The dimension of the subgroup killed by p in a direct sum of cyclic p-groups counts its nontrivial summands. This dimension is monotone for subgroups, and for a span of m generators it is at most m by the finite abelian group structure theorem. Smith form gives the indicated count for the original column module. Therefore
$$
              v_p(D)=\sum_{a\ge1}\#\{j:s_j\ge a\}
                 \ge\sum_{a\ {\rm selected}}(l-r_{p,a}-b_{p,a}).
$$
Use the cost bound of §1, then Hadamard as in §2. The same proof works for an arbitrary finite selection, yielding (3) by monotonicity. This also explains why the full-depth weights $a\log p$ cannot be added repeatedly at one prime.

## 4. Characteristic zero

For a characteristic-zero fit of rank r take the cost to be the indicator of a failed cell. After removing the at most $K l^6\epsilon$ contaminated columns of the witness box, the remaining columns have rank at most r by the same polynomial product argument. They are independent over every characteristic-zero field by the integer minor. Thus
$$
                         1\le r/l+K l^5\epsilon .                 \tag{4}
$$
Taking $l=2r+1$ whenever $n\ge C(2r+1)^2$ gives, on a fixed escape for $0\le\epsilon<1$,
$$
        \operatorname{slice\,rank}\gg\min\{\sqrt n,\epsilon^{-1/5}\}.
$$
The all-distinct version of [Cycle §3](CYCLE.md) gains the same fifth-power exponent by applying the period estimate there to the tail produced in §1. In that application one runs the proof of §1 assuming directly that the weighted witness is absent, so that the recurrence of dimension at most $l-1$ is available.

## Remaining obstruction

The left side of (2) measures loss of rank over a large fraction of the *same* time table. The real height H is charged once. There is no lower bound here forcing that left side above H from failure of descent. Replacing it by the total weight of all primes seen anywhere on the orbit would change the statement.
