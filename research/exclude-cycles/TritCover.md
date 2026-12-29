# Every residue is a difference of two trit sums

**Explore · PROPOSED, elementary.** We give a deterministic covering
result at the full closing denominator. The argument uses two
initial values of each sign and a monotone choice of rounding
rule. It needs neither an assumption of ordinary integer closure
nor a theorem on linear forms in logarithms.

Use positive integer exponents $g_0,\ldots,g_{k-1}$,
$A_j=\sum_{i<j}g_i$, $n=A_k$,
$$
     D=2^n-3^k>0,\qquad L_i=2^{A_i}3^{k-1-i},\qquad
     r_j=2^{A_j}/3^j\quad (0\le j\le k).
$$
Assume $\max r_j/\min r_j\le F$, as in [TritMass (1)](TritMass.md).
Here $F$ may vary. We impose the explicit size condition
$$
              k>(21F^3+1)\big(1+\log_3(4F^3)\big).               \tag{1}
$$

**Theorem.** For every $a\bmod D$ there is a periodic rational
profile $u_i$ with
$$
    u_0\equiv a/D\pmod1,\qquad |u_i|\le 4F^3,\qquad
     e_i=2^{g_i}u_{i+1}-3u_i\in\{-2,-1,0,1,2\}.                 \tag{2}
$$
In particular the number of pairs of words $b,b'\in\{0,1,2\}^k$
satisfying
$$
                        \sum_{i<k}(b_i-b'_i)L_i=a\bmod D
$$
is at least
$$
                        \boxed{2^{(2k-12F^3)/(F+2)}}.             \tag{3}
$$
The same bound holds for sums by complementing the second word
and translating the target residue. Thus the twofold support is
full, with exponentially many representations for fixed $F$.
The [triple estimate](TritMix.md) gives a uniform asymptotic
for **three** words instead.

## 1. A monotone selection with two kinds of rounding

Take $\alpha_0=a/D\bmod1$ and propagate
$$
       2^{g_i}\alpha_{i+1}=3\alpha_i\bmod1
$$
in the group $(D^{-1}\mathbb Z)/\mathbb Z$. This is well defined
because $D$ is odd, and $\alpha_k=\alpha_0$ since
$2^n=3^k\bmod D$. At cut $i$ use the lattice
$\mathcal L_i=\alpha_i+\mathbb Z$.

For any $s\in\mathcal L_{i+1}$ put
$$
 \begin{aligned}
 c_i&=2^{g_i}/3,\qquad
 B(s)=\begin{cases}
       2/3 & s<-1,\\
       1/3 & |s|\le1,\\
       0   & s>1,
      \end{cases}\\
 P_i(s)&=\alpha_i+\lfloor c_i s-\alpha_i+B(s)\rfloor
                                                   \in\mathcal L_i .
 \end{aligned}
$$
The map is nondecreasing on this lattice. An input increment of
one adds $c_i\ge2/3$ inside the floor, enough for the largest
possible decrease in $B$. As $c_i s-\alpha_i$ is on the
one-third grid, $P_i$ rounds to nearest if $|s|\le1$, and
towards zero otherwise. In the latter case $|c_i s|>2/3$,
so a correction of at most $2/3$ cannot reverse the sign.
Writing $e=3(c_i s-P_i(s))$, we have
$$
   |e|\le2,\qquad
   |P_i(s)|=c_i|s|-|e|/3\quad\text{if }|s|>1,\qquad
   |e|\le1\quad\text{if }|s|\le1.                              \tag{4}
$$
The error $e$ is integral.

Use the backward lap $P=P_0\circ P_1\circ\cdots\circ P_{k-1}$,
a nondecreasing self-map of $\mathcal L_0=\mathcal L_k$.
Once a step with input of magnitude at most one occurs,
the final output has magnitude at most $4F/3$. Indeed take
the last such input. The input contributes at most $F$ at the
end by the product bound and its rounding adds at most $F/3$.
Every subsequent correction reduces magnitude or leaves it
unchanged from the exact multiplication. The same estimate
holds at any intermediate cut after the first such input.

## 2. Two candidates at each sign

We show there is $s_+\in(2F,4F^2]\cap\mathcal L_k$ with
$P(s_+)\le s_+$. Take candidates
$$
                 2F<a_1\le2F+1,\qquad
                 Fa_1<a_2\le Fa_1+1
$$
in this lattice. Thus $a_1\le3F$ and $a_2\le4F^2$. Suppose
both outputs strictly exceed their inputs. Neither path has
an input of magnitude at most one by §1. All values stay
positive and are at most $Fa_2\le4F^3$ by the product bound.
Write $\lambda=r_k$. Then
$$
                  P(a_1)\le\lambda a_1\le Fa_1<a_2<P(a_2).
$$
Since both paths use the same maps, they never meet, and their
difference is a positive integer at every cut.

For each path starting from $a_t$, $t=1,2$, let $e_{i,t}$
be the correction from (4) at cut $i$. Telescoping gives
$$
    \sum_{i<k}r_i|e_{i,t}|=3(\lambda a_t-P(a_t))
                                   <3(\lambda-1)a_t .
$$
Since $\lambda/\min r_j\le F$, the number of dates with a
nonzero correction in either path is at most
$3F(a_1+a_2)\le21F^3$. On a run of $l$ successive remaining
dates the difference follows exact multiplication by the
corresponding factors $2^{g_i}/3$. Thus $3^l$ divides the
positive input difference to that run, giving
$l\le\log_3(4F^3)$. These bounds imply
$k\le(21F^3+1)(1+\log_3(4F^3))$, a contradiction.

The same proof on the negative side, comparing absolute values
of candidates in the reflected lattice, gives
$s_-\in[-4F^2,-2F)\cap\mathcal L_k$ with $P(s_-)\ge s_-$.
Thus $P$ preserves the finite lattice interval between $s_-$
and $s_+$. Iterating from $s_-$ is nondecreasing and yields a
fixed point $u_0$, with $|u_0|\le4F^2$. The associated backward
path satisfies $|u_i|\le4F^3$ by §1 and the product bound.
This proves (2).

## 3. Counting pairs

Let $J$ count dates with $|e_i|\le1$ on the resulting periodic
path. By (4),
$$
        |u_i|-c_i|u_{i+1}|
              \le\begin{cases}
                   1/3 & |e_i|\le1,\\
                  -2/3 & |e_i|=2.
                 \end{cases}
$$
Multiply by $r_i$ and sum. This yields
$$
   3(1-\lambda)|u_0|
          \le J\max r_j-2(k-J)\min r_j ,
   \qquad
   2k\le (F+2)J+12F^3 .
$$
On the other hand $\sum_i e_i L_i=D u_0$ by telescoping the
original equations. Each $e_i$ has $3-|e_i|$ representations
as a difference of trits. The product of these numbers is at
least $2^J$, proving (3).

**Scope.** In particular this applies to sufficiently long
primitive ordinary cycles with odd states in a fixed ratio,
by [TritMass §1](TritMass.md). It also applies to calendars
that do not close over the integers. The construction for
residue zero may simply return the zero profile. It does
not force a representation by a single trit word of any
given shape and does not exclude ordinary cycles.

[check_trit_cover.py](check_trit_cover.py) tests the actual lift,
threshold search, error bounds and count certificate for five
residues of one balanced 9500-date calendar using integer
arithmetic. This finite replay is separate from the proof.
