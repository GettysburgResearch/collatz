# First meetings from a random ternary launch

**PROPOSED.** This note supplies the initial factor and its truncation
error without an ordinary counting or mixing premise. The setting is
a prescribed positive parity word with a ternary input, not a random
integer. We use [Walk](WALK.md) and the affine alignment from
[Matching](MATCH.md), reversing which tape is sampled. See also
[PR 248, Ancestors §§2–4][source] for the aligned comparisons.

## 1. Setup

Give an infinite forward word the probability law $\mathcal Q$ whose
positive prefixes $w$ have mass $P(w)U^-(\sigma(w))$ at every
positive length. Other prefixes have zero mass. Consistency and
normalization follow by the forward version of Walk (4), using its
weak equation at zero. Independently give $X\in\mathbb Z_3$ normalized
Haar measure (uniform residues at every trit depth).

At target date $i$ write $w$ for the prefix of that length. A competing
word $v$ of length $l$ is eligible when $F_w(X)\in F_v(\mathbb Z_3)$.
We call it better when
$$
   \sigma(v)>\sigma(w),\qquad\text{or}\qquad
   \sigma(v)=\sigma(w)\ \text{ and }\ D(v)>D(w).                  \tag{1}
$$
This compares slopes first, then intercepts. On a tie lengths and
counts agree. Eligibility is meaningful even at date zero. Dropping
a negative prefix improves an eligible word, so it suffices to use
positive competitors. Appending the same tail to both words preserves
eligibility and the ordering, including a strict intercept advantage.

Let $E_L$ mean no better competitor with both dates at most $L$,
including zero, and put $c_L=\Pr_{\mathcal Q,X}(E_L)$.
Set $c_\infty=\lim c_L$. We prove
$$
 c_\infty>0,\qquad
 \mathbb E_{\mathcal Q,X}\!
 \left[\mathbf1_{E_{k-1}\setminus E_k}
                 (1+\sigma(w_k))^b\right]\ll_b L_k
       \quad(k\ge1,\ b\ge0),                                    \tag{2}
$$
where $w_k$ denotes the length-$k$ target prefix and
$L_k=(1+k)^{-3/2}$. Here $E_0$ is certain. In particular
$c_L-c_\infty=O((1+L)^{-1/2})$.

Align an eligible pair on the right, leaving an initial unmatched
block on the longer arm. After this block let $U,V$ be the two
coordinates, target first. The matched tails $u,v'$ imply
$$
 U=3^g V+c,\qquad
          g=q(v')-q(u),\qquad c=3^gR(v')-R(u).
$$
Let $j$ be the first simultaneous zero of exponent and translation
under [Matching (3)](MATCH.md). At this date the remaining tails agree.
Indeed the recurrence forces equal bits from then on. Cutting off that
common tail preserves (1), so a first rejection must fuse at the last
aligned step. We will also apply the bounds below to non-strict
comparisons in score, without the tie test.

## 2. Estimates under fresh target letters

Let $e_i$ be the fresh Bernoulli-$p$ bit on the target and $f_i$
the bit forced by (3) of Matching. At a mismatch $K$ now jumps
**up** with probability $p$. Hence
$\exp(\epsilon N_i-\tau(K_i-g))$ is a supermartingale for sufficiently
small fixed $\epsilon,\tau>0$, with $N_i$ the mismatch count.
For $g\ge0$, a specified translation $|c|\le j3^g$ and first fusion
at $j$ have probability at most
$$
                    C\exp(-c_0 g-c_0 j^{1/4}).                  \tag{3}
$$
Here $c$ is fixed before the fresh bits. To verify this, reaching zero
by that date costs at most $e^{-\tau g}$. Fusion with $N_j\ge j^{1/4}$
costs at most $e^{-\tau g-\epsilon j^{1/4}}$. Otherwise $g\le j^{1/4}$
is necessary. We apply the agreement-run proof of Matching (5). The
prefix score deviations of the fresh arm are at most $j^{2/3}$
outside cost $O(j e^{-c_1 j^{1/3}})$, and those of the forced arm
differ by at most $j^{1/4}$. The initial log translation is
$O(j^{1/4}+\log(2+j))$. At zero exponent before fusion the nonzero
integer translation can only sustain $O(j^{2/3})$ agreements. At
nonzero exponent an agreement of length $r$ forces one of at most
$4|K_i|$ binary residues of the fresh arm, using the inverse affine
relation if necessary. The resulting exceptional cost is stretched
exponential. Combining with $e^{-\tau g}$ by geometric mean gives (3).
Constants cover $j=0$ with fusion possible only at $g=c=0$.

We will also use the bound $O(\exp(-c_2 j^{1/4}))$ when
$|g|\le 2j^{1/10}$ and the translation belongs to $\mathbb Z[1/3]$
with $\log(1+|c|)=O(j^{1/10}+\log(2+j))$. The mismatch estimate then
loses only $e^{2\tau j^{1/10}}$. The same run proof applies, since
on a successful fusion the remaining-tail identity still makes the
translation integral at exponent zero.

## 3. The incoming clock is shorter or equal

Take target date $d+j$, incoming date $j$, with first fusion at the
end and incoming score at least the target score. Write $w=z u$,
$|z|=d$, $h=\sigma(z)\ge0$. Assume $q(v)\le q(w)$.
Then $h\le g\le q(z)$, and
$$
            c\in\mathbb Z,\quad 2^d c\equiv D(z)\pmod{3^g},
                       \quad |c|\le j3^g.                        \tag{4}
$$
Indeed $U=F_z(X)$, the incoming start is ternary integral, and
$R(u)\le j3^h$ because the target word is positive. Thus at most
$2j+1$ translations need testing for each $g$ after reading $z$.
This estimate is independent of $X$. Apply (3), sum over $g\ge h$,
and use Walk (1) for $z$ at height $h$. For every fixed $b\ge0$,
the resulting $\mathcal Q$ probability, even weighted by
$(1+\sigma(w))^b$, is
$$
                       \ll_b L_d e^{-c_3 j^{1/4}}.               \tag{5}
$$
Indeed the change from $P$ to $\mathcal Q$ costs $O(1+h+j)$ and
the exponential in $h$ absorbs every fixed power. For $d=j=0$
take the obvious empty case.

Here and later an excess count can be trimmed. If $l\le i$ and
$q(v)>q(w)$, delete the initial segment through the excess ones.
The remaining count is $q(w)$ at strictly shorter length than $i$.
Drop negative prefixes until positive. This gives a strictly better
eligible rival with count at most $q(w)$, at no later incoming clock.
For a first rejection with $l\le i=k$, trimming therefore suffices.
A fusion before the end would contradict first rejection. Summing
(5) over $d+j=k$ gives $O_b(L_k)$.

## 4. The incoming clock is longer

Write the first-fusing dates as $j,j+e$ with $e>0$ and set
$b'=q(v)-q(w)\ge pe$. We bound the probability under $\mathcal Q,X$
of any positive such comparison, with incoming score at least the
target score, by
$$
                         C e^{-c_4(j+e)^{1/10}}.                \tag{6}
$$
For fixed $v$ and target count, eligibility requires
$2^e D(w)\equiv D(v)\pmod {3^{q(w)}}$. There are at most $1+j$
choices of positive $w$ by spacing and $R(w)\le j$ (including the
empty case). Eligibility for each costs $3^{-b'}$ in $X$. The weight
identity is
$$
       P(w)3^{-b'}=P(v)\,2^{-(1-H)e}(\rho/3)^{b'-pe}.             \tag{7}
$$
Summing over counts and $v$, paying $O(1+j)$ for the change of law,
proves (6) for $e\ge j^{1/10}$ or $b'\ge 2j^{1/10}$ with smaller $e$,
using geometric summation. At $j=0$ this already covers everything.

Otherwise split $v=z'v'$ at length $e$. Now $g=b'-q(z')$ has
$|g|\le2j^{1/10}$. The translation has denominator dividing
$3^{\max(0,-g)}$ by the two-coordinate relation over $\mathbb Z_3$ and
$c\in\mathbb Z[1/3]$. Its magnitude is at most
$j(1+3^{g+\sigma(z')})$ by positivity of $v,w$. Hence there are at
most $\exp(O(j^{1/10}+\log(2+j)))$ parameters, including the initial
block and exponents. The signed version of (3) beats this cost even
after changing to $\mathcal Q$. This proves (6). For a first rejection
the target may need $e$ additional letters to reach date $k=j+e$
on its own clock. Its height there is at most $k$, so summing (6)
still gives (2)'s moment estimate.

## 5. Nonvanishing by changing the chosen incoming word

For every $n$, $Y=F_{w_n}(X)$ has a law absolutely continuous with
respect to ternary Haar measure. Almost surely only finitely many
positive words are eligible, since at length $l$ their total Haar
incidence is
$$
 \sum_{v\ {\rm positive},\ |v|=l}3^{-q(v)}
 =2^{-(1-H)l}\sum_v P(v)(\rho/3)^{\sigma(v)}
 \le 2^{-(1-H)l},
$$
where the sum on the right also uses just positive words.
Choose the highest score, then largest $D$, obtaining a word $v$
of length $l$ and starting point $V=F_v^{-1}(Y)$.

Uniformly in large $n$, except on arbitrarily small probability,
$|l-n|\le D_0$ for a sufficiently large fixed $D_0$. For $l<n-D_0$,
trim any excess count as in §3, then cut at first fusion. The offset
$d=n-l$ can only increase in trimming and is unchanged by cutting
common tails. Sum (5) over $d>D_0,j\ge0$. For $l>n+D_0$ cut the
common tail and sum (6) over $e>D_0,j\ge0$. Positivity is inherited
by prefixes. The same short-event exclusion ensures
$|q(v)-q(w_n)|\le 2D_0+1$. Indeed a larger positive excess could be trimmed to
a rival shorter than $n-D_0$, and a negative difference is bounded
by the score comparison.

We may also bound $R(w_n)$ by a fixed $K$ at arbitrarily small cost.
Indeed its expectation under $\mathcal Q$ is uniformly bounded by
summing the contributions at each prefix height $a$ using
$O((2+a)^2 L_i)$ from Walk (1) and the harmonic weight, against
$3^{-a}$. Retain joint mass at least $1/2$ with all these restrictions.

The push to $(v,V)$ on the retained set costs only a constant in
measure compared to a fresh length-$l$ prefix under $\mathcal Q$ and
an independent Haar input. Here are the details. At fixed $n,l,v,V$
and count of $w_n$, the endpoint fixes $D(w_n)$ modulo $3^{q(w_n)}$
and $R(w_n)\le K$ leaves at most $1+K$ choices. For each such word,
the affine change from $X$ to $V$ has inverse Haar Jacobian
$3^{q(w_n)-q(v)}$, bounded in either direction. The ratios of the
Bernoulli weights are bounded by the count and length restrictions.
The harmonic weights are also comparable in the needed direction
because $\sigma(v)\ge\sigma(w_n)>0$ and $U^-$ is nondecreasing.
These bounds apply pointwise to the densities, so the list of possible
words may depend on $V$.

No better arrival is possible at **any prefix** of $v$, since it would
extend by the common suffix to improve the selected word at $Y$.
In particular $(v,V)$ passes $E_l$. Thus
$1/2\le C_{D_0,K}\sum_{|l-n|\le D_0} c_l$. Letting $n$ grow proves
$c_\infty>0$. This proof uses ternary Haar input only. It does not
suppose a uniformly chosen positive integer supplies fresh trits after
arbitrary conditioning.

[source]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/ANCESTORS.md
