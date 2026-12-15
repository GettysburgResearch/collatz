# Exact common part at a matched affine change

**PROPOSED written theorem** relying on [BLOCKLAW](BLOCKLAW.md) and [DECODE](DECODE.md) with their inputs. We determine the **measure** of the overlap, allowing arbitrary fixed unit targets in $\mathbb Z_3$. The strict convention is essential. The argument concerns equality of the two trit addresses after an affine change. For the nonresonant slopes see [INTERSECTION](INTERSECTION.md), and for a denominator containing a prime outside two and three see [RATIONAL](RATIONAL.md).

Let $y,z$ be trit units and suppose
$$
            y=Rz+C\quad\text{in }\mathbb Q_3,\qquad
   R=2^u3^v,\quad u,v\in\mathbb Z,\qquad C\in\mathbb Z[1/6].
                                                                    \tag{1}
$$
Write $F(t)=Rt+C$ on the real line and let $\nu_y,\nu_z$ be the unnormalized strict intercept measures of [MAXWELL](MAXWELL.md). Define
$$
   b=\max(0,-u,-v_2(C)),\qquad b'=b+u,\qquad v_2(0)=+\infty .
$$
For a word $w$, write $A_w=3^{q(w)}2^{-|w|}$, $f_w(t)=\beta_w+A_w t$, $D(w)=22|w|-35q(w)$. All words are in outward order from a trit root. A **matching pair** is a legal strict word $w$ of length $b$ at $y$ and a legal strict word $w'$ of length $b'$ at $z$ such that
$$
     q(w)=q(w')+v,\qquad \beta_w=R\beta_{w'}+C,\qquad
         a=y_w=z_{w'}\ \text{is a unit}.                           \tag{2}
$$
The endpoint equality follows already from the affine identities and (1). Either prefix may be empty.

The measure $\nu_{a,h}$ is the same limit of raw intercept measures as $\nu_a$ with the score test replaced by $D_t>-h$ at every positive prefix length. Here $h\ge0$ is a fixed integer, so $\nu_{a,0}=\nu_a$. Write $\wedge$ for the greatest common submeasure. Then
$$
 \boxed{\displaystyle
   \nu_y\wedge F_*\nu_z
      = \sum_{\text{matching pairs}}\min(A_w,A_{w'})
                  (f_w)_*\nu_{a,\,\min(D(w),D(w'))} .}              \tag{3}
$$
In particular nonzero overlap is exactly the finite test (2). For normalized probabilities replace the minimum of slopes by $\min(A_w/\Lambda(y),A_{w'}/\Lambda(z))$. No other terms change.

### Examples

* If $R=1$ and $C$ is an integer, the empty pair only matches at $C=0$.
* For $R=1/2$, $C=0$, $z=2y$, the unique pair is $w=0$, $w'$ empty. The common part is $\tfrac12(f_0)_*\nu_z$.
* Take $R=1$, $C=-1/8$, $y=8$, $z=65/8$. At length three the words $001$ and $010$ have equal grade and intercepts $1/8,1/4$, with common endpoint $21$. The endpoint is a nonunit, so this legal pair gives no common mass. Changing to $y=1/2$, $z=5/8$ gives the same intercepts with common endpoint $1$, a unit. The score is $31$ on both sides and the term in (3) is positive.

## 1. Measures with a fixed score credit

Use the raw weights $A_w$ on legal words of length $n$ obeying the indicated score test. For $h>0$, cut at the last minimum of $D$ on $[0,n]$. The prefix $p$ ends at a weak minimum $D(p)\in(-h,0]$, and the suffix is strict relative to that cut. Uniformly in the root, the total prefix weights at length $l$ are $O_{B,h}((1+l)^{-B})$ for every $B$. Indeed prepend $m$ zero bits starting at $a/2^m$, with fixed $22m\ge h$. This gives legal strict words, decreasing the weights by a fixed factor $2^{-m}$. They have bounded terminal score, hence lie outside the central grades for large $l$. Apply the binomial convolution and tail bound of BLOCKLAW §1. Thus the limit of the bounded raw masses exists uniformly, by the last-minimum sum and the uniform strict mass limit $\Lambda$. The case $h=0$ uses that strict limit directly. The limits are continuous in the root since the finite masses are locally constant. They vanish at nonunits since only all-zero words are legal there, and are positive at units by domination of the strict limit.

The same argument gives a finite measure $\Pi_{a,h}$ on infinite words. Indeed after any legal allowed prefix $p$ the raw continuation mass has factor $A_p$ and credit $h+D(p)$. These cylinder limits are consistent. They are increasing in $h$ as measures by finite-word inclusion. On allowed paths, $S_t=t-(\log_2 3)q_t>\rho t-(\log_2 3)h/35$ with $\rho=1-22\log_2(3)/35>0$. Hence the infinite intercept is a uniform limit of its truncations, and its image measure is $\nu_{a,h}$. For a strict prefix at $y$ the unnormalized suffix measure under $\Pi_{y,0}$ is exactly
$$
                           A_w\Pi_{y_w,D(w)}.                       \tag{4}
$$
This construction also proves that the finite-dimensional distributions of the normalized strict law vary continuously with the trit root on units. At positive integer units the law coincides with $P_y^\circ$ of BLOCKLAW. This follows by cutting the suffix at its last minimum as in [LADDER §2](../algebra/LADDER.md), using the same last-minimum sum for the harmonic law via BLOCKLAW §3, (7).

## 2. Shifting the integer lifts inside the finite decoder

We show a statement about **any** finite measure on path pairs whose projections are dominated by $\Pi_{y,0},\Pi_{z,0}$ and on which the two real intercepts satisfy
$$
                     \beta_\infty(X)=R\beta_\infty(Y)+C .            \tag{5}
$$
Almost every pair under this measure has prefixes as in (2) followed by exactly the same bit sequence.

Fix a large $M$ and use positive integer lifts $Y_0,Z_0$ of $y,z$ to at least $4M+|v|$ trits. The lifts can be taken to agree in the first $M$ bit distributions with the corresponding limit laws up to total variation $M^{-2}$ by §1, using as many extra trits as necessary. For the first word replace the ordinary lift $Y_0$ in the calculations by
$$
            Y_* = RZ_0+C,\qquad \Delta=Y_0-Y_* .
$$
The lifts can be chosen large enough to ensure $Y_*>0$. We have $v_3(\Delta)\ge4M$ and $v_2(\Delta)\ge-b$, with no other denominator primes. At depth $n\le M$ let $X_n$ be the integer state obtained from $Y_0$. Use the modified state
$$
             X_n^*=X_n-2^n3^{-q_n(X)}\Delta .
$$
For $n\ge b$ this is an integer and for $n>b$ it follows the same forward shortcut bits down to depth $b$. In fact its defining affine recurrence is unchanged, the states in this range are integral, and $X_n^*\equiv X_n\bmod 2$ for $n>b$. For $n\ge b$ we even have
$$
        X_n^*\equiv X_n \pmod {2^{n-b}3^{3M}} .                     \tag{6}
$$
These assertions do not require that the first $b$ steps be realizable from an integer root $Y_*$.

Apply the proof of DECODE with $K=\lfloor\sqrt M\rfloor$ and fixed shifts $u,v$. The good-word tests in DECODE (5), (7) and (8) are unchanged on replacing $X_n$ by $X_n^*$. Counts and the real intercept remainders are unchanged, and the two low-digit tests only read the residues in (6) at the anchor dates $n\ge 2K$. Indeed their binary budgets are at most $4\zeta n$ and their trit budgets are $O(\sqrt n\log n)$. Thus their probabilities are controlled by the original ordinary decoder, with the small total variation allowance from the lifts. The same estimates apply to $Y$ from $Z_0$, with no modification of its states, denoted $Y_i$ below.

By (5),
$$
       |(Y_*-\beta_M(X))-R(Z_0-\beta_M(Y))|\ll_R 2^{-\rho M}.
$$
Use DECODE with this exponential precision as permitted after its (3). Its comparison at anchor date $n$ uses the exact equalities $Y_*-\beta_n(X)=A_n(X)X_n^*$ and $Z_0-\beta_{n+u}(Y)=A_{n+u}(Y)Y_{n+u}$, so the same arm argument applies. A counted merger above $K$ now propagates down to depth $b$ on the first path and $b'=b+u$ on the other, which is all that is required. The no-tie intervals and centered-count contradiction use only dates above $K$. We obtain, outside sets of pair mass tending to zero,
$$
           X_n^*=Y_{n+u},\qquad q_n(X)=q_{n+u}(Y)+v
                             \quad (b\le n\le K).                   \tag{7}
$$
At $n=b$ substitute in the two affine equalities to get the intercept identity in (2). The common endpoint in the trits is a unit almost surely by (4). The grade equalities in (7) also imply equality of the bits beyond the two prefixes through the indicated cut. Letting $M$ grow proves this for each fixed finite continuation, then for infinite sequences by countability.

## 3. Maximality

Each prefix on either side has at most one partner in (2). Its partner's length, count and intercept are prescribed. These determine a finite word uniquely. Indeed, composing forward maps in chronological order gives numerator $3^q x+2^n\beta$ at denominator $2^n$, hence determines the unique source residue $x\bmod 2^n$ by integrality, and this residue determines the parity word.

Each term on the right of (3) is dominated simultaneously by the two paired prefix images by (4) and monotonicity in the credit. The sum is thus a common submeasure. Conversely lift any common submeasure to a measure on path pairs with (5) and dominated projections, by disintegrating both finite path measures over that submeasure of the real images. By §2 it is supported on matching pairs with identical continuations. For any matched pair, the continuation measure is then dominated by both measures (4). The credits can differ. In this case the greatest common submeasure need not automatically equal the smaller weight times the smaller-credit law. Here it does because the larger-credit measure, **restricted to paths satisfying the lower credit**, is the lower-credit measure.

To verify this restriction, cut paths satisfying the larger credit at the last minimum. Their law is the sum over weak-minimum prefixes $p$ allowed by the credit, each followed by the strict path measure with factor $A_p$. The same disjoint decomposition holds for credit zero with the empty prefix only. Indeed it holds for raw words by the cut, and the uniform tail estimate of §1 allows passage to the limit on every cylinder. Restricting to the lower credit simply deletes the forbidden prefixes. This establishes the claimed common part on continuation paths, and its image gives the upper bound of (3).

This is a finite criterion for overlap at one specified transformation. It gives no assertion that a directed connection exists between two arbitrary positive integer orbits.
