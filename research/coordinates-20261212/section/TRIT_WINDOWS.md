# Short intervals of trit densities and a single possible atom

**PROPOSED written theorem, conditional on (S) of
[DENOMINATORS](../backward/DENOMINATORS.md).** What does a
positive integer see if it reads consecutive entries of the
ternary Syracuse law at a very fine precision? We give the
uniform threshold for mean one, the limiting shapes at that
threshold, and a smaller scale near the origin using the
unconditional [interruption bound](RUNS.md).

For the joint series of [FREQUENCIES](FREQUENCIES.md) put
$$
     \rho_n(z)=3^n\Pr(Z\equiv z\bmod3^n),\qquad
                  R_n=(3/2)^n,\qquad L_n=\log_2 n\log_2\log_2 n
$$
(the last notation is used only for large n). Use unit steps
in the trits, or equivalently a periodic list indexed by signed
integers. The threshold $R_n$ equals the slope of the all-ones
word. It is exponentially smaller than the full period.

**All translations.** Uniformly over intervals I of H consecutive
integers with $H\ge R_n$,
$$
   \left|\frac1H\sum_{v\in I}\rho_n(v)-1\right|
         \ll_A n^{-A}+(R_n/H)^\eta                               \tag{1}
$$
for an absolute $\eta>0$ and every fixed $A>0$. For an arbitrary
sequence of positive lengths, convergence to one uniformly in
the translation holds **if and only if** $H/R_n\to\infty$.

**At the threshold.** For arbitrary $z_n\in\mathbb Z_3$ the measures
$$
 \frac1{R_n}\sum_{m\in\mathbb Z}
               \rho_n(z_n+m)\,\delta_{m/R_n}                      \tag{2}
$$
are bounded on compact sets uniformly in n. Every subsequential
vague limit is Lebesgue measure plus at most **one** positive
atom. At $z_n=0$ the full limit is Lebesgue plus $C_*\delta_0$,
where
$$
               1\le C_*=\lim_n\rho_n(-1)/R_n<\infty.
$$
In particular the mass which is additional at the origin comes
from the negative fixed point of the shortcut map. On a
one-sided interval of positive integers there is no such term.

**Positive and negative inputs off the fixed point.** There are
absolute $c,c'>0$ such that uniformly for
$$
   I\subset[-R_n2^{\sqrt n},R_n2^{\sqrt n}],
   \qquad R_n2^{-c L_n}\le H\le R_n
$$
we have
$$
       \frac1H\sum_{\substack{v\in I\\v\ne-1}}\rho_n(v)
          =1+O_A(n^{-A}+2^{-c'L_n}).                              \tag{3}
$$
The savings written separately below come from different sources.
This reaches a factor larger than every fixed power of n below
the threshold in (1). The result does not require the announced
effective Subspace Theorem.

## 1. Short pieces and the background

Use $T(2x)=x,\ T(2x+1)=3x+2$ on signed integers. For reverse
bit words use the notation of DENOMINATORS §1 and threshold
$\theta=22/35$. In particular the grade i counts ones, length
$t=i+k$ includes k zeros, and a word w acts by
$$
            F_w(x)=\beta_w+A_w x,\qquad
      A_w=R_i2^{-k},\qquad 0\le\beta_w\le R_i-1 .
$$
The intercept bound follows by dropping all zeros in the map
applied to zero. Decode a legal word at v by
$x=(v-\beta_w)/A_w$, with legality meaning $x\in\mathbb Z_3$.
At integer v this gives an ordinary signed integer x, and the
reverse of w is exactly its first t shortcut parity bits. Indeed
the congruence for integrality at two after each forward step
follows successively from
$2^t v=3^i x+2^t\beta_w$, reducing modulo two and cancelling
at each step. Multiplication by the odd numerator of the
remaining slope gives the parity test. The original word and v
are recovered given x and t.

Cut at the last minimum of $\theta t-i$ as in that reference.
With $\mathcal N$ the words attaining a weak minimum at their
end, including the empty word, we have
$$
 \rho_n(v)=\sum_{\substack{w\in\mathcal N,\ i\le n\\
                                 w\ \mathrm{legal\ at}\ v}}
                           A_w\Lambda_{n-i}(x),                    \tag{4}
$$
where $\Lambda_j$ is the strict column mass of grade j. It is
bounded uniformly in $j,x$ by (S), depends on j trits and
converges uniformly with errors smaller than every inverse
power of j. We only use that scalar assertion, derived also in [STRICT](STRICT.md). Nonempty words
here end in a one, and their physical parity strings have at
least $\theta l$ ones in every initial l bits.

Retain grades $i\le m=\lfloor n/20\rfloor$ and in their terms
replace $\Lambda_{n-i}$ by $\Lambda_m$. The result $g_n(v)$
is nonnegative of period dividing $3^{2m}$. Its mean is
$1+O_A(n^{-A})$. To check this, the total Haar weight at
each i before the strict factor is $\sum_w 2^{-t}$, since
legality fixes a trit cylinder of depth i. It is $O(e^{-c_0 i})$
for $i\ge1$ by $t\le i/\theta$ and a fair binomial tail,
summed over all possible t. The full mean in (4) is one.
The same argument bounds the mean of the absolute replacement
error by $O_A(n^{-A})$ on a complete period of the majorant
$C_A n^{-A}\sum_{i\le m,w} A_w 1_{\mathrm{legal}}$, which uses
at most m trits. A nonnegative periodic function has interval
sum equal to its mean times $H+O(\text{period})$, in the sense
of an additive error at most a constant times the period times
its mean. Thus across any interval the contribution of the
actual short pieces is
$$
                   H(1+O_A(n^{-A}))+O(3^{2m}).                    \tag{5}
$$
A single point of the short pieces costs $O(3^{2m})$ by
nonnegativity.

## 2. A uniform estimate by physical starting points

For each fixed $i>m,t=i+k$ put $A=A_w$ and $B=H+R_i$.
All decoded x for the sum over I lie in one interval of length
at most $B/A$, even if I is far from the origin. This length
is at least one. There is no multiplicity by physical decoding.
Test the first
$$
                 l=\min(i,\lfloor\log_2(B/A)\rfloor)
$$
bits. These have at least $\theta l$ ones. The bijection
between shortcut words and residues modulo $2^l$ holds also
on signed integers, by the same odd-slope lifting. The binomial
bound therefore gives at most $C(B/A)\exp(-c_1 l)$ choices.
After multiplication by the bounded strict mass and A, the
contribution for this pair of parameters is
$$
               O\left(B\{e^{-c_1 i}+(A/B)^\eta\}\right)           \tag{6}
$$
for some absolute $0<\eta<1$. When $H\ge R_n$ sum (6) over
$i>m,\ 0\le k\le i/\theta$. The first part is
$O(H e^{-c_2 n})$ and the second costs $O(H(R_n/H)^\eta)$
by geometric summation in both $n-i$ and k.
This proves (1). More generally when $H\le C R_n$ the same
calculation, now omitting $n-i+k\le K$, costs
$$
                  O_C(R_n(e^{-c_2 n}+2^{-c_3 K})) .             \tag{7}
$$
Here $c_3>0$ is absolute. For the second term use
$B^{1-\eta}\ll_C R_n^{1-\eta}$ and
$A/R_n=(2/3)^{n-i}2^{-k}$.

## 3. Why two distinct atoms cannot occur

Fix $K,C$ and keep only the terms $n-i+k\le K$.
In an interval of length $C R_n$, all their target locations
have diameter $o_{K,C}(R_n)$, uniformly in the translation.
This uses the two different contraction rates 2 and 3.

In fact suppose v and $v'$ are two such target locations.
Track the trit congruences using the coordinate $y+1$, in
which the inverse bit maps are multiplication by $3/2$ for
a one, and $y+1\mapsto(y+1)/2+1/2$ for a zero. Thus
$$
    v+1\equiv\sum_{\text{zeros of }w}
               3^{a}2^{-b-1}\pmod {3^i}                           \tag{8}
$$
where b is the number of preceding bits in reverse order and
a the number of ones among them. Each $b-a\le K$. Similarly
for $v'$. Among the $2K+1$ disjoint intervals
$$
               [D,2D),\qquad D=n/2^j,\quad 2\le j\le 2K+2
$$
one contains none of the at most $2K$ values $n-a$ of these
two lists. For large n, $D>K+2$ and $D\gg_K n$.
Keep in (8) only the terms with $n-a\ge2D$. The difference
of the two retained sums is a dyadic rational U with
$$
    |U|\ll_K (3/2)^{n-2D},\qquad
    2^{\lfloor n-2D\rfloor+K+1}U\in\mathbb Z.
$$
The omitted terms and the two moduli imply
$v_3(v-v'-U)\ge\lfloor n-D\rfloor$. Clear the indicated power
of two. The resulting integer has magnitude at most
$O_{K,C}(R_n2^{n-2D})=O_{K,C}(3^n 4^{-D})$,
strictly below $3^{\lfloor n-D\rfloor}$ for large n. It must
vanish. This proves the diameter assertion, including when one
or both lists are empty.

By (1) the measures (2) are uniformly bounded on compact sets.
Any limit of (2) has Lebesgue measure as a lower bound by
(5), applied to fixed rescaled intervals or by step-function
approximation. If the excess had two distinct support points,
choose nonnegative continuous tests bounded by one, with
disjoint compact supports a positive distance apart, integrating
to strictly positive values against the excess. In one common
interval use (7), with K so large that the remaining tail costs
less than half the smaller value after normalization. The retained
terms would have to meet both supports, contradicting the
diameter assertion. This proves the classification. There is
no assertion here that all possible translations have the same
excess weight.

## 4. The center at a finer resolution

At signed integer targets we can eliminate even the small
collection of long outer words in §3, with the single exception
$v=-1$. Let
$$
     \mathcal I_n=[-R_n2^{\sqrt n},R_n2^{\sqrt n}],\qquad
     K=\lfloor c_4 L_n\rfloor
$$
for a sufficiently small absolute $c_4>0$. For a retained word
$n-i+k\le K$ and a target in $\mathcal I_n$, the decoded
integer has
$$
                |x|\le (R_n2^{\sqrt n}+R_i)/A
                               \le 2^{\sqrt n+O(K)}.               \tag{9}
$$
It begins with an odd step since w ends in a one. The first
$i-1$ complete odd transitions of this x see at most k extra
halvings, counted with multiplicity. If any step reaches $-1$
then $v=-1$. No trajectory beginning at a nonzero signed integer
can reach zero, by the two shortcut branches.

Here are details of the use of [RUNS](RUNS.md) for either sign.
Write $X_j$ for the consecutive odd states beginning at x,
$2^{1+u_j}X_{j+1}=3X_j+1$, $u_j\ge0$. If the trajectory
avoids $-1$ through the word, all $X_j+1$ are nonzero.
For negative inputs $|X_j|\le(3/2)^j |x|$, for positive
inputs $X_j+1\le(3/2)^j(x+1)$. On every window of odd dates
$[l,2l)$, $l=2^j$ with
$$
        \lceil(2/3)\log_2 n\rceil\le j,\qquad 2l\le i-1,
$$
we have $\log_2 |X_l+1|\le3l/4$ by (9). The total number p
of halvings on this window is at most $l+K\le3l$.
Use the identity (1) in RUNS §1 with the possibly signed
initial term $X_l+1$. Every partial sum before or after
deleting zero coefficients is nonzero, since it equals a
nonzero power ratio times a shifted state. Thus fewer than M
interruptions in this window give a signed sample of size at
most M and log cost $\le p-l/4$, exactly as in that proof.

There are at least $J=\lfloor(\log_2 n)/4\rfloor$ such windows
for all sufficiently large n, with distinct dyadic scales.
Take $M=\lfloor(\log_2 J)/320\rfloor$. By SPANS (2) at most
$2^{160M}\le\sqrt J$ can have fewer than M interruptions.
Consequently $k\ge M(J-\sqrt J)>c_4 L_n$ for all large n,
for example with $c_4=10^{-5}$. This is a contradiction.
Thus all the retained terms in $\mathcal I_n$ are at $-1$.

Apply (5) to I, subtract the short contribution at $-1$ if
present, and apply (7) to everything else. The total error
apart from $O_A(H n^{-A})$ is
$O(3^{2m}+R_n(e^{-c_2 n}+2^{-c_3K}))$. Taking
$0<c<c_3 c_4/2$ proves (3).

For fixed multiples of $R_n$ the same argument applies, using
(7) with the corresponding constant. The first inverse gap
one at $-1$ gives
$\rho_{n+1}(-1)\ge(3/2)\rho_n(-1)$, and $\rho_0=1$.
The upper bound in (1) on one enclosing interval of length
$\lceil R_n\rceil$ proves boundedness of the increasing ratios.
This gives $C_*$ and the claimed centered limit. If $H/R_n$
is bounded along a subsequence, pass to a finite limit of
that ratio. When the limit is positive, an interval beginning
at $-1$ has limiting excess mean equal to $C_*$ divided by
that limit. When it is zero the same point alone gives
unbounded mean. This proves necessity in §1's uniform criterion.

The only loss in this proof close to positive integers of
much smaller size comes from the outer words that can still
decode to a small integer and reach the stated height within
the clock. No assertion about all such words is made.
