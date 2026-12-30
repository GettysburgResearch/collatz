# Predicting the parities after a complete input window

**Explore · PROPOSED, source-qualified.** All logarithms and
entropies in this note use base two. Put $\gamma=\log 3$,
$\alpha=1/\gamma$, $H(v)$ for binary entropy, $I=1-H$.
For the ordinary shortcut let $Q_i$ count odd steps in the first
$i$ departures and let $W$ be the first $m$ parities of a random
positive integer $X$ in **any** interval of length $O(2^m)$.

We give a general inequality and then apply it to strict inverse
counts in [Strict](Strict.md). A biased initial word can have
almost all the entropy permitted by a changing schedule of biases.
Under explicitly stated conditions this **forces fair statistics**
in a following window of length proportional to $m$. In the
application we charge the loss against the entropy of the initial
word even if its slope changes on very short scales.

This uses the entropy replacement argument of
[Replacement](../compression/Replacement.md) and the arithmetic
argument of [Observation](../compression/Observation.md), including
the finite-place Subspace Theorem. See those files for their
rStation and Plasma AI precursors.

## 1. A quantitative statement

Suppose that the maximum log growth $\gamma q-\ell$ of a suffix
of $W$ of length $\ell$ with $q$ odd steps is at most $.1m$.
The conclusion also holds for a sequence with upper bound
$(.1+o(1))m$. Let $C$ denote side information of entropy $o(m)$.
Given $C$, specify any product reference $Q_C$ on the $m$
letters, all one-probabilities in $[1/3,2/3]$, and put
$$
 d=m^{-1}\mathbb E D(\mathcal L(W\mid C)\Vert Q_C).
$$
Write $h=H(W)/m$ and
$$
 L_0(h)=1-(1-h)\left(\frac1{I(\alpha)}+\frac1{I(.33)}\right).
$$

Assume $h$ has lower limit at least $.99$ and the largest atom
of $W$ has mass $2^{-hm+o(m)}$. Then for each fixed
$$
 .1<\lambda<\tfrac49\liminf L_0(h)
$$
the entropy of the next $\lfloor\lambda m\rfloor$ letters is at least
$$
               \lambda m-\tfrac{14}{9}dm-o(m). \tag{1}
$$
The atom assumption can be omitted if the block coverage bound
in §2 holds uniformly on the support. Also the high-entropy
assumption itself is only used to obtain coverage.

One example, using the coverage version, is any word law with
fixed macroscopic slope profile bounded between $.34$ and $\alpha$
in the following sense. Uniformly over intervals and words the
grades lie between $.34\ell-o(m)$ and $\alpha\ell+o(m)$.
Then (1) holds for every $0<\lambda<4/9$. In particular if
$d=o(1)$, every fixed parity pattern occurs on every macroscopic
subinterval of those following letters with the fair frequency,
up to deviations tending to zero in probability. Indeed events
of fixed-size deviations have exponentially small probability
under fair bits by splitting positions into disjoint classes
modulo the pattern length and using Hoeffding. Binary data
processing of the entropy deficit in (1) gives the claim.
Alternatively this applies to any word law with deficit $o(m)$
from products of biases in $[.34,\alpha]$ (possibly indexed by
$C$). The interval restrictions then hold off an event of
probability tending to zero, by the same comparison, first for
each fixed tolerance then by diagonalization. Conditioning on
this high-probability event preserves the $o(m)$ deficit by the
chain rule with the event indicator.

## 2. Coverage by pieces of zero maximum suffix growth

Split the word into $K$ blocks of lengths $\ell_i=m/K+O(1)$,
where $K$ is large and fixed. Split each block at a minimum of
$\gamma Q_j-j$ inside that block. Call the first piece the prefix
and the rest the remainder. Every suffix of the prefix has
nonpositive growth. Every nonempty remainder has grade fraction
at least $\alpha$.

Record the splits and grades of each piece, including any empty
ones, with $O_K(\log m)$ bits. Also record the date and grade of
a maximizing suffix of the entire word. With probability tending
to one, the sum of lengths times $I$ of the piece fractions is
at most $(1-h)m+o(m)$. Indeed by binomial counting and the
maximum atom bound, violating this with any fixed positive slack
has exponentially small probability. The same holds using the
full blocks and using the maximizing suffix and its complement.

A prefix is eligible if it is nonempty, has grade fraction at
least $.33$ and the **preceding whole block** in chronological
order exists and has grade fraction at least $.33$. The length
lost to remainders and low-grade prefixes is at most
$(1-h)m/I(\alpha)+o(m)$ since $I(.33)>I(\alpha)$.
Loss to a low preceding grade is at most $(1-h)m/I(.33)+o(m)$
by the full-block version. Thus the total eligible prefix
length divided by $m$ is at least $L_0(h)-1/K-o(1)$, with
probability tending to one, as needed. We can also recover
the $.1m$ growth assumption off a negligible set in this case.
For a suffix fraction $f$ of length, Pinsker's inequality and
the last split give the bound
$$
 -(1-\gamma/2) f+\gamma\sqrt{f(1-h)(\ln2)/2}+o(1)<.1
$$
for growth divided by $m$.

For the example at the end of §1 instead use each entire block
as its prefix. Its maximum suffix growth is $o(m)$, harmless
throughout for fixed $K$. All except the first block are
eligible and all growth margins of $.1m$ below can be replaced
by $o(m)$.

## 3. Turning coverage into entropy

Condition on the records and $C$. This adds at most $o(m)$ to
the expected divergence cost, keeping the same reference, by
the chain rule. Take a deterministic selection among eligible
prefixes of total length within $2m/K$ of
$(9/4)(\lambda-K^{-1/4})m$, depending on the records.
This is possible for sufficiently large $K$ on the high
probability event above, by accumulating until reaching the
target. Omit the negligible exceptional event in lower bounds.

For $t=\lfloor\lambda m\rfloor$ use the observation in Replacement
$$
 f(N)=\left[[2^{-m}N]_{3^{Q_m}}\right]_{2^t},\qquad
 N=\sum_{j<m}W_j2^j3^{Q_m-Q_{j+1}},
$$
with least nonnegative residues. The next $t$ parities determine
$T^m X$ modulo $2^t$. This determines $f$ up to $O(\log m)$
bits given the records since the quotient of $T^m X$ by
$3^{Q_m}$ takes at most $O(m+1)$ values. Indeed
$T^m X/3^{Q_m}=X/2^m+N/(2^m3^{Q_m})$.

Process blocks from right to left. Always skip remainders via
Replacement (4), keeping the activation chain of its §4 indexed
by the original $K$ blocks. Use the selected prefixes as eligible
in that chain. Each such prefix is active with probability $4/9$
and consecutive blocks are never both active. The entropy of $f$
is at least the mean entropy of the observation with just the
active pieces replaced by their independent uniform numbers
and all other terms removed, given the active list, less
$14/9$ times the conditional divergence and $o(m)$. Indeed
Replacement (3)–(4) telescope in the same order on the split
pieces. A skipped piece costs its conditional divergence with
coefficient one, and the charge for maximum suffix growth is
$o(m)$. An active piece uses its own binary length plus the
ceiling of maximum suffix growth and $\lceil\log(m+1)\rceil$
as the width of its independent uniform.

By the variance estimate in Replacement §4, except with probability
$O(K^{-1/2})$ over the list, the sum of active widths is at most
$t-K^{-1/4}m/3$ for large $m$. Given any such list all its active
numbers can be recovered from the observation. To check
[Observation](../compression/Observation.md), merge consecutive
inactive pieces into one. Each active prefix of length $l$ has a
wholly inactive block to its immediate chronological left, and
the joint trit capacity in bits is at least

$$
          .33\gamma(l+m/K-O(1))>l+.04m/K.
$$
This yields the first, full-trit recovery step of Observation.
In its second step, the bound on real differences uses only
the maximum suffix growth of the entire original word, less than
$t$ with a linear margin. This replaces its use of $t\ge m/5$.
The interval-rank inequality (2) there and the final product bound
are unchanged, since all active pieces are isolated and there
are at most $2K$ pieces. In particular the rational bases after
taking a minimal subspace are still fixed for a fixed pattern
along a subsequence. No equal-length assumption occurs in those
calculations. This verifies the use of that proof with the
modified schedule.

The expected sum of widths is at least
$(\lambda-O(K^{-1/4}))m$ on the records under consideration.
Exceptional lists lose $O(K^{-1/2})m$ at most. Average the
entropy bound over records, use the divergence chain rule
and let $K\to\infty$ after $m\to\infty$. This proves (1).

In particular if the first $m$ letters have fraction $v_0$ of
ones, and the grade at every tested date $i$ through $m+t$ is
at least $\beta i$ for fixed $\beta>1/2$, then with
$b_\beta=\log(\beta/(1-\beta))$,
$$
          \tfrac{14}{9}d\ \ge\
            \lambda I(\beta)- b_\beta(v_0-\beta)-o(1). \tag{2}
$$
Apply the cross entropy upper bound for the next $t$ letters
under independent bias $\beta$ in (1). One can also use an
expected initial fraction, or allow $o(m)$ error in the grade
barrier. No bias is assumed in the deterministic rule for X.
