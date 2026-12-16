# Finite trit policies from averaged inverse words

**PROPOSED.** Fix $1/3\le p\le6/11$. Write $L=\log_2 3$,
$m=1/p$ and $H=m\log_2m-(m-1)\log_2(m-1)$. For every
$\epsilon>0$ there is a positive finite trit policy for
inverse gaps which, **uniformly from every supplied unit**, has
probability tending to one of both properties below as the
word length n tends to infinity.

* Every prefix of length $j\le n$ has total gap between
  $mj-\epsilon n$ and $mj+\epsilon n$.
* The probability of the sampled word from that source is
  at most $2^{-(H-L-\epsilon)n}$.

We use the Haar regeneration of
[Weaver 127 §12](https://rstation.ai/problems/collatz/papers/127)
and the classification in Theorem 5 there. We include a proof
of the classification needed here, with a shorter concentration
step via stationary word information. The policy construction
retains conditional entropy by sampling all legal words with
their geometric weights. The input for its mean logarithm is
[CARRY (6)](CARRY.md). All logs here are to base two.

## 1. The finite policy theorem used here

A policy on $U=\mathbb Z_3^\times$ chooses
$$
         a\in\{1,\ldots,r\},\qquad I_a(x)=(2^a x-1)/3\in U
$$
with probabilities $P_a(x)$ depending only on x through
$M+1$ trits. Take $M\ge1$, $r\ge6$. Require every legal
probability to be positive. There are at least two legal
choices from the first six. By Weaver's theorem the stationary
law is unique and has Haar tails after trit M.

We justify this statement in §§1–3. The state space is compact
and the transition operator preserves continuous functions.
A stationary probability exists by averaging iterates.
Under any stationary law $\nu$, let $X_j$ be the states and
$A_j$ the choices from $X_j$ to $X_{j+1}$. Write
$$
 h_k=H_{\rm Sh}(X_0\bmod3^k),\qquad
 \beta=\mathbb E[-\log P_{A_0}(X_0)]>0
$$
with $H_{\rm Sh}$ denoting Shannon entropy. At $k\ge M$ the
pair $(X_0\bmod3^{k+1},A_0)$ and the pair
$(X_1\bmod3^k,A_0)$ determine each other. Thus
$$
 h_{k+1}-h_k=H_{\rm Sh}(A_0\mid X_1\bmod3^k)-\beta
                     \ \downarrow\ F\in[0,L].                  \tag{1}
$$

Take an ergodic stationary law. Such laws suffice by the
ergodic decomposition of stationary Markov laws. The word
$W=(A_0,\ldots,A_{n-1})$ has conditional probability
$\prod_{i<n}P_{A_i}(X_i)$ given $B=X_0\bmod3^{n+M}$, since
this much of the initial state determines all its transition
probabilities. In particular W is independent of the higher
source trits given B. Also $(W,B)$ is equivalent to
$(W,J)$ with $J=X_n\bmod3^M$. Hence
$$
 H_{\rm Sh}(W,J)=h_{n+M}+n\beta .
$$
The finite-alphabet stationary label process has entropy rate
$F+\beta$. By Shannon–McMillan–Breiman its normalized word
information converges to that value in $L^1$. The extra
information of J given W has mean at most $ML$. Subtracting
the conditional word information given B, whose average
per step converges to $\beta$ by the ergodic theorem, gives
$$
   -k^{-1}\log \nu(X_0+3^k\mathbb Z_3)\longrightarrow F
                     \quad\text{in }L^1.                       \tag{2}
$$

We need a uniform bound on the **conditional** trit entropy
over a long block. Write $\mathcal H_{i,d}(x)$ for the entropy
of trits $i+1,\ldots,i+d$ given the first i at x under $\nu$.
For every $i\ge M$ we have
$$
 \int(\mathcal H_{i,d}(x)-Fd)_+\,d\nu(x)
 \le \int(-\log\nu(x+3^{M+d}\mathbb Z_3)-Fd)_+\,d\nu(x)=o(d).
                                                                    \tag{3}
$$
To see this take $n=i-M$ in the preceding construction. Given
B, revealing W does not change the conditional source law.
For each fixed $(B,W)$ the next d source trits map bijectively
to the next d trits of $X_n$ after its first M, which are
already fixed. This follows by subtracting the affine formulas,
whose slope is $2^{\sum A_j}/3^n$. Thus the indicated entropy
equals the entropy of $X_n\bmod3^{M+d}$ conditioned on $(B,W)$.
Bound this by its cross entropy against the unconditioned
law. Jensen's inequality for the positive part, stationarity
and (2) now give (3).

## 2. Why the entropy rate F is full

Suppose $F<L$. Put $K=\sum_{j<n} A_j$ and $l=rn$. The affine rule
gives
$$
     X_n=(2^K X_0-C_W)/3^n,\qquad
     C_W=\sum_{j=0}^{n-1}3^j2^{A_{j+1}+\cdots+A_{n-1}} .
$$
Taking B as an ordinary representative, reduce modulo $3^l$
and define
$$
        V=X_n,\quad U'=(2^K B-C_W)/3^n,\quad
        Y=2^K(X_0-B)/3^n,\qquad V=U'+Y .
$$
Given $(B,K)$, the two summands are independent. Also
$H_{\rm Sh}(U'\mid B,K)\ge n\beta-O(\log n)$, since K has
$O(n)$ possibilities and $U'$ determines W given $(B,K)$.
Indeed $0<C_W<2^{rn}3^n<3^{l+n}$ and the successive binary
orders of the terms read backwards recover the word at fixed K.

Given $(B,K)$ the entropy of Y is the conditional entropy
of the next $l-M$ source trits, so
$$
 I(U';V\mid B,K)
 \le h_l-h_{l+n}+h_{n+M}=o(n) .                                 \tag{4}
$$
Here we used conditional independence and the fact that
$H_{\rm Sh}(Y\mid B,K)=h_{n+l}-h_{n+M}$.

Fix d. Read the l digits of $U',Y,V$ from the units digit
onward, starting with index zero. For each $M\le i\le l-d$
take the d-trit blocks at i, and condition on
$L_i=(B,K,U'_{<i},Y_{<i})$ including all their earlier trits.
The two summands are still independent under this conditioning.
Write $h_i^*$ for the conditional entropy of the first trit of
the $U'$ block, $h_i'$ for the conditional entropy of the Y
block, and $j_i$ for the conditional information between the
$U'$ and V blocks, all evaluated at the given conditioning
values. Then
$$
 \sum_i\mathbb E h_i^*\ge n\beta-o(n),\qquad
            \sum_i\mathbb E j_i=o(n).
$$
For the first assertion use independence and the chain rule,
discarding the $O(M+d)$ omitted digits. For the second, sum
over the d disjoint-block partitions by starting offset, as
in [Rényi (8)](RENYI.md). On each partition the information
sum is at most (4), since the earlier $U',Y$ digits are
equivalent to the earlier $U',V$ digits.

At each i, the law of $h_i'$ is that of
$\mathcal H_{n+i,d}(X_0)$. Indeed the high source trits were
independent of the word given B, and the translation and
multiplication by a unit after the M initial zeros of Y only
permute subsequent trits given their past. Thus (3) gives
$\mathbb E(h_i'-Fd)_+=o(d)$ uniformly in i and n.

For fixed d a total weight $\gg n$ of conditioning events has
$h_i^*\ge\beta/(2r)$, with a constant independent of d.
Except for weight $o(n)$, $j_i$ is smaller than any fixed
positive threshold. As in [Rényi (9)](RENYI.md), for a
sufficiently small threshold depending on d these events force
$h_i'\ge d(F+L)/2$. Indeed at zero information the law of the
Y block is invariant by a unit translation, hence uniform.
Compactness supplies the threshold. This contradicts (3)
by first fixing d large and then taking n large. Thus $F=L$.

## 3. Haar tails, uniqueness and uniform empirical convergence

By (1) every entropy increment from M onwards equals L,
so the trits after M are conditionally uniform. The action
of the kernel on laws of this form is the finite matrix on
unit residues modulo $3^M$ obtained by averaging the transition
over the three next trits. It preserves the Haar-tail property,
since conditional on that next trit and the choice of a, the
remaining digits map by a Haar-preserving affine permutation.

The matrix is primitive. For the rule using the two legal
choices through six uniformly, the adjoint under uniform cell
mass is the forward uniform choice of $(3x+1)/2^a$ for a from
one through six by the change of variables of [Carry §4](CARRY.md).
The latter reaches exactly uniform cell mass after M steps
from every cell by contraction and Haar preservation. Thus the
inverse matrix for this rule also has a strictly positive M-th
power. Every policy considered here contains all those edges.
Finite matrix uniqueness and the classification of ergodic
stationary laws prove the full uniqueness assertion.

For any continuous bounded state function the empirical mean
converges to its stationary mean in probability, **uniformly**
over starting states. One verification is to take limits of
the laws of the random empirical measures along any sequence
of starts. For a continuous f, the empirical integral of
$Pf-f$ converges to zero in mean square by bounded martingale
differences and the telescoping boundary term. Applying this
to a countable dense family forces each limiting random measure
to be stationary with probability one, hence equal to the unique
law. Compactness proves the assertion. The same result holds
for bounded continuous edge functions by one more martingale
difference. Thus the average exponent tends to its stationary
value and the word information per step tends to $\beta$.
The maximal deviation of the partial exponent sums from the
stationary linear prediction is $o(n)$ in probability uniformly:
check a fixed fine mesh of prefix lengths and use the fixed
exponent cap between mesh points.

## 4. Haar blocks with geometric word weights

We now construct a policy with stationary mean near m and
$\beta$ at least $H-L-\epsilon/2$. Use a large fixed block
length b. Write $q_a=p(1-p)^{a-1}$ and $q(w)=\prod_{a\in w}q_a$.
Take every legal word of b inverse steps from x ending in U
and give it conditional probability $q(w)/Z_b(x)$, with
$Z_b(x)$ the sum of these weights. Initially allow all exponents.
A word is legal exactly when its final state is a unit and
all divisions are integral at three. Equivalently x belongs
to its forward image of U. Each word's legal domain is one
trit class of depth b with one of the three next lifts removed,
and has normalized Haar measure $3^{-b}$ on U.

For the geometric law $\mu$ of [Carry](CARRY.md),
$\mu(x+3^{b+1}\mathbb Z_3)$ lies between $c_p Z_b(x)$ and
$Z_b(x)$ for some $c_p>0$. Indeed given a legal word, the
residual unit value at the next trit has a prescribed class
one or two, and each has strictly positive $\mu$-probability.
By Carry (6) we get, for either initial unit class with
conditional Haar law $h_i$,
$$
                     \int\log Z_b\,dh_i=-Lb+o(b).
$$
Let T be the total gap in this block. For either initial
class, and small positive or negative t, Jensen's inequality
gives
$$
 t\mathbb E T+\mathbb E\log Z_b(x)
   \le \mathbb E\log\sum_{\rm legal}q(w)2^{tT(w)}
   \le 1-Lb+b\log\sum_a q_a2^{ta}.                               \tag{5}
$$
The last step uses the Haar measure of each legal domain,
and conditioning on the initial class costs at most a factor
two. Divide by b, take b large and let t approach zero from
each side. Thus $\mathbb E T=mb+o(b)$ in each class. The
conditional entropy of the word given x, averaged over either
class, is consequently
$$
 \mathbb E[-\log q(w)+\log Z_b(x)]=(H-L)b+o(b),                  \tag{6}
$$
since $-\log q(w)$ is affine in T.

For fixed b the policy can be truncated to a sufficiently
large finite cap $r\ge6$ on each exponent. The totals and
conditional entropies in (5)–(6) converge to their untruncated
values, since they depend only on finitely many source residues,
the denominator stays bounded below at fixed b by the choices
through six, and the original weights have finite first moment.
Take b large and then r large.

## 5. Making the block stationary one edge at a time

With this truncated block rule the target, conditional on
the source trits through $b+1$ and the word, has Haar tail
after its first unit digit, when the source is Haar on
either initial unit class. Indeed $x\mapsto I_w(x)$ has slope
$2^T/3^b$ and maps the chosen cylinder onto that full class.
Thus the two unit digits have a stochastic matrix at block
boundaries. Start with a stationary mixture of their Haar laws.

Choose a time uniformly among the b departures of this one
block and keep just the resulting law of state and next
exponent. Its two state marginals are equal by telescoping.
Taking the conditional law of the exponent given the state
defines a stationary one-step policy. It reads only $b+1$
trits. To see this, condition on the original source trits
through $b+1$ and the full word. At step j the state is Haar
in one class of depth $b+1-j$. All the joint edge densities
are therefore constant through depth $b+1$. The two-digit
boundary matrix is positive because every source has a last
choice through six leading to either output unit digit. At
step zero every legal choice through r has positive probability
and can be extended to the required length. Consequently the
one-step policy is positive on every legal edge.

Its stationary mean exponent is $\mathbb E T/b$. Its stationary
conditional choice entropy is at least $1/b$ times (6), with
the truncation error just described. Indeed further conditioning
on the selected time, initial state and all earlier exponents
can only lower entropy, and the sum of those conditional
entropies is the block entropy by the chain rule. This argument
does not assume that a whole block in the new process is
distributed like the originally sampled block.

Choose the errors below $\epsilon/2$ in the stationary mean
and entropy. Apply §3 to this fixed policy. This proves both
probability assertions of the introduction, uniformly from
each supplied ternary unit.
