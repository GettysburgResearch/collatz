# Arbitrary words on powers and a prediction cost

**Proposed consequence of [BRANCHES](BRANCHES.md)** with its
written and external inputs. Put $b_n=1$ if $n^d$ reaches 1,
and $b_n=0$ otherwise, for any fixed $d\ge2$. Let p be the
ordinary density of integers reaching 1, and write
$$
            c_d=\frac2\pi\arcsin\sqrt{(d-1)/d}.
$$
The empirical shift law of b (all fixed finite blocks on initial
segments) exists. It is a mixture of iid binary sequences.
Its mismatch probability at **every nonzero fixed shift** is
$$
                         D_d=2p(1-p)c_d.                          \tag{1}
$$
If Collatz fails, every finite binary word occurs in b with
positive natural frequency. In particular finding even one
finite word of frequency zero on the squares would suffice
for the full conjecture. The same criterion holds for a
frequency tending to zero along any unbounded sequence of
prefix lengths.

## 1. Local laws

For distinct fixed shifts $h_1,\ldots,h_s$, the polynomials
$(v+h_i)^d$ have pairwise differences of degree $d-1$.
In BRANCHES the first $d-1$ stages supply iid Gaussian
positions. There is just one common stage afterward.
Thus the limiting distribution of the colors is invariant
under all permutations and independent of the locations
of these distinct shifts. Equation (1) is BRANCHES (1).
For any finite s there is positive probability of no
collision, by choosing widely separated initial positions
and keeping all paths in disjoint intervals for the last
stage. The probabilities of both colors are positive if
there is any failure, by the fixed-target positivity input
in [WINDOW](WINDOW.md). Conditional on no collision the
colors are independent with these probabilities. This
gives the word assertion. When all starts hit one, the
single letter 0 is absent.

For completeness the mixing measure needs no assertion
on an infinite Brownian system. In the consistent limiting
laws let $F_m$ be the fraction of ones in the first m slots.
Along a weakly convergent subsequence of its distributions
write Q for a variable with the limiting law. Sampling any
s slots without replacement gives the prescribed s-slot
law by symmetry and consistency. Sampling with replacement
costs at most $\binom{s}{2}/m$ in total variation and gives
iid bits of parameter $F_m$ conditionally on the vector.
Pass to the limit to obtain the desired mixture with
$\mathbb E Q=p,\ 2\mathbb E Q(1-Q)=D_d$. All moments are
fixed by the all-one words, so the mixing law is unique.

## 2. Cost of prediction

Write H for entropy in bits and $H_2$ for binary entropy.
The entropy rate h of the limiting block law satisfies
$$
                h=\mathbb E H_2(Q)\ \ge\ 2D_d.                    \tag{2}
$$
Indeed the block entropy at length s is at least
$s\mathbb E H_2(Q)$ by concavity. The excess is the
information about Q in the count of ones, at most
$\log_2(s+1)$, since their locations conditional on the
count are uniform independently of Q. To see
$H_2(q)\ge4q(1-q)$ put $x=2q-1$. Then
$1-H_2(q)=\sum_{k\ge1}x^{2k}/(2k(2k-1)\log2)$
by integration of the log series, with positive coefficients
summing to one by continuity.

In particular, take any comparison bit sequence z. If on
some sequence of initial segments its joint block laws with b
converge and its limiting entropy rate is $h_z$, the limiting
error fraction e satisfies
$$
                     h_z+H_2(e)\ge 2D_d.
$$
This follows by encoding a block using the comparison block
and its bitwise differences. The limit laws are stationary,
so subadditivity gives the entropy rates. Joint limits can
always be taken on further subsequences by diagonal compactness.

For $h_z=0$ one has the direct lower bound
$$
                   e\ge\mathbb E\min(Q,1-Q)\ge D_d/2.              \tag{3}
$$
Indeed one can adjoin Q to the joint block law by conditional
sampling given the b block. Conditional on Q the b slots are
independent. Thus the sum of their individual conditional
mutual informations with their corresponding z slots is at
most the conditional mutual information of the whole blocks,
at most the entropy of the z block. Dividing by s sends
this to zero. By the elementary entropy inequality
$D_{\rm KL}(P\Vert R)\ge 2\|P-R\|_{\rm TV}^2$ in natural
units and Cauchy–Schwarz, replacing each conditional pair
by the product of its conditional marginals changes the
average error by $o(1)$. For such a product the error is
at least $\min(Q,1-Q)$. This proves (3). The information
bound follows directly from the log-sum inequality on the
set where $P\ge R$ and its complement, then the second
derivative lower bound four for binary relative entropy.

These are statements about frequencies of finite words.
Computability of a sequence or a short program generating
its prefixes gives no zero-entropy conclusion of this kind.
The same mechanism predicts complexity for many colors
invariant only above a cutoff. We have not shown a low
prediction cost for b.
