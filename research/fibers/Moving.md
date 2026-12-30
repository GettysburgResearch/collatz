# The affine slopes that cost subexponential mass

**Explore · PROPOSED.** This note uses [Composite §1–4](../adversarial/Composite.md)
for the Rényi rate at base three. The proof does not assume a
pointwise counting estimate at an individual positive address.

Use natural logs. Let $H(p)$ be binary entropy in nats and let
$\tau$ be the unique interior solution $H(\tau)=\tau\log3$.
Fix any $\tau<p<1$, including the interval
$$
                      \tau<p\le\log_3 2 .
$$
For independent positive geometric gaps $g_i$ of probabilities
$p(1-p)^{g_i-1}$ let $\mu_h$ be the law modulo $3^h$ of
$$
              Z=\sum_{j\ge1}3^{j-1}2^{-g_1-\cdots-g_j}.
$$
Let $a_h$ be **any** units modulo $3^h$, varying arbitrarily.
Use overlap to mean the sum of the smaller mass at each point.

## 1. Classification

For a unit $a$ and an offset $b$ put
$$
 O_h(a,b)=\sum_y\min\{\mu_h(y),\ \mu_h(a^{-1}(y-b))\}.
$$
Then along any sequence of depths tending to infinity,
$$
 \boxed{\begin{split}
    \max_b O_h(a_h,b)=e^{-o(h)}
    \quad\Longleftrightarrow\quad
    &\exists d_h\in\mathbb Z,\quad |d_h|=o(h),\\
    &a_h\equiv2^{d_h}\pmod {3^{h-o(h)}} .
 \end{split}}                                                   \tag{1}
$$
Here the precision means there are integer depths $j_h$ with
$0\le j_h\le h$ and $j_h/h\to1$. Equivalently, for each
$0<\epsilon<1$ there is $c(p,\epsilon)>0$ such that the overlap
at every offset is at most $e^{-ch}$ for all sufficiently large
$h$ if the slope is not within $\lfloor(1-\epsilon)h\rfloor$
trits of a power $2^d$, $|d|\le\epsilon h$.

For fixed 3-adic unit $a$, positive overlap at infinite precision
with any affine copy of slope $a$ requires $a=2^d$ for a fixed
integer $d$. Indeed the exponents in (1) must eventually agree
at successive depths, since for $0<|r|\le h$,
$\nu_3(2^r-1)=O(\log(h+2))$ by factoring powers.
For any fixed rational 3-adic unit other than these powers the
finite bound is exponential uniformly in the translation,
by clearing the denominators in the congruence.

[Earlier ternary rigidity][tr] gives a fixed affine classification
including translations at $p\ge\log_3 2$. [Lift][lift] gives
exponential separation for fixed rational maps above that threshold
unless there is a matching prefix. [Singular][sing] concerns
the joint real and ternary measure below the threshold. Here only
the ternary marginal is tested. We classify the best offset at
each slope, leaving the full fixed-offset problem open in the new
range. See also [Nonlinear](Nonlinear.md) for polynomial graphs.

### The lower bound

The distribution of $Z$ is the reversed parity series
$\sum_{i\ge1}e_i3^{e_1+\cdots+e_{i-1}}2^{-i}$ with independent
Bernoulli-$p$ bits. Prepending $l$ zeros multiplies the value
by $2^{-l}$, costing probability $(1-p)^l$. Thus for the
specified $d_h$ and $j_h$ one can couple mass at least
$(1-p)^{|d_h|}$ with $Y=a_h X$ through $j_h$ trits, both
marginals dominated by the original law. Take the most frequent
remaining difference $Y-a_h X$ modulo $3^h$ at a loss of at
most $3^{h-j_h}$. This proves sufficiency in (1).

## 2. Entropy of a nearly full word

For a chronological binary word $W$ of length $n$ and grade $k$ put
$$
 B(W)=\sum_{i:W_i=1}2^i3^{k-Q_{i+1}},\qquad
 z(W)=[2^{-n}B(W)]_{3^k}.
$$
As usual $Q_i$ counts ones before position $i$, starting at 0.

Thus $2^n T^n x=3^k x+B(W)$ on its one input residue class
modulo $2^n$. Under independent Bernoulli-$p$ bits, the event
that W has $k$ ones and $z(W)$ is a given value has probability
at most the corresponding mass of $\mu_k$, by reversing and
extending the bits independently.

Suppose the word instead has any law of fixed grade $k=pn+o(n)$
with entropy $nH(p)-o(n)$. Write $s=H(p)/p<\log3$.
For $U$ its trit $z(W)$ multiplied by an arbitrary 3-adic unit,
$$
      H(U)=sk+o(n),\qquad H(W\mid U)=o(n).                      \tag{2}
$$
More particularly, for disjoint successive blocks of $\ell$
trits from the low end, the average conditional entropy per
trit, conditioning each block on its past, is close to $s$ in
**mean absolute deviation**, as $n\to\infty$ then $\ell\to\infty$.
This holds after dropping $o(n)$ digits from either end, and
also on appending $o(n)$ deterministic low zeros.

Here are details. The word divergence from independent bits is
$o(n)$ by the fixed count and entropy. The divergence of its
trit law from the unit times $\mu_k$ is thus $o(n)$ by the
pointwise domination just noted, or by data processing with
independent continuation. For any conditional block of $\ell$
digits of this reference, its law $R$ is a mixture of translates
and unit multiples of $\mu_\ell$. Reveal all gaps up to the
preceding trit depth to see this. Hence $\|R\|_q\le\|\mu_\ell\|_q$
for any $q>1$. By Composite (6),
$$
  \lim_{q\downarrow1}\lim_{\ell\to\infty}
       \frac{-q\log\|\mu_\ell\|_q}{(q-1)\ell}=s .
$$
Indeed the two alternatives are $\log3$ and the order-$q$
Rényi entropy of one gap, tending to $H(p)/p$.

For actual conditional law $P$ the Gibbs inequality against
$R^q/\sum R^q$ gives
$$
 H(P)\ge \frac{-q\log\|\mu_\ell\|_q-qD(P\Vert R)}{q-1}.
$$
Fix $q$ sufficiently close to one, then take $\ell$ large.
The expected sum of the divergence terms is $o(n)$ for fixed
$\ell$ by the chain rule. Thus the negative parts of the
deviations from $s$ contribute arbitrarily little per trit.
The total entropy upper bound $H(W)\le sk+o(n)$ gives both
(2) and the positive-parts assertion. The argument is unchanged
with any block offset, and after the stated digit modifications.
Partial end blocks or the block containing the inserted zero
boundary have negligible cost. Dropping digits can only cost
their number times $\log3$ in total entropy, and unobserved
earlier digits in the reference just enlarge the mixture.

## 3. The noise cannot have positive entropy rate

Here is the needed additive consequence. Let $U$ have the
properties in §2 on $k+o(n)$ trits and write $V=U+D$ in that
cyclic group. Assume
$$
            I(D;U)=o(n),\qquad H(V)\le sk+o(n).
$$
Then
$$
                        H(D)=o(n).                              \tag{3}
$$
Indeed $H(V\mid D)=H(U\mid D)=sk+o(n)$, so $I(D;V)=o(n)$.
Use the block argument of Composite §2, in Shannon form.
Given the preceding digits of $U,D$, let $U',D',V'$ denote
the next blocks. The sums of the conditional mutual informations
of $D'$ with $U'$ and with $V'$ are $o(n)$ for each fixed
block length and offset, by the chain rule and the equivalence
of the two pairs of pasts. The carry into the block is known.
Adding the past of $D$ to the block conditioning for $U$ lowers
the entropy by only $o(n)$ in total, again by the chain rule.

The loss is the sum of expected divergences of the conditional
laws with the extra past from those without, so for fixed
$\ell$ the average change of the entropy values in absolute
value is $o(1)$ by Pinsker and continuity.

If both block mutual informations vanish at a given past,
and the first trit of $D'$ has nonzero entropy, the law of
$U'$ is invariant under a difference prime to three, hence
uniform. Thus for each fixed $\ell$, if first-trit entropy is
at least $\eta>0$ and $H(U')/\ell\le(s+\log3)/2$, the sum
of the informations is bounded below by a positive constant
by compactness. By §2 the proportion with higher $U'$ entropy
is arbitrarily small on taking $\ell$ sufficiently large.
Sum over all offsets so every digit except the last $O(\ell)$
is tested once. Removing the $U$ past from the first-trit
entropy costs at most $I(D;U)=o(n)$ in total. Letting
$\eta\downarrow0$ proves (3).

## 4. A short rational representation

We first prove necessity in (1) whenever
$$
 a_h=A/B\bmod 3^h,\qquad 3\nmid AB,\qquad
      \max(|A|,|B|)\le3^{(1-\delta)h}                            \tag{4}
$$
for fixed $\delta>0$. Assume overlap $e^{-o(h)}$ for an offset.
Couple the maximal common mass by sampling two gap words
conditionally on the paired trit values. Normalize. Each
marginal is dominated by $e^{o(h)}$ times the original law.

The two physical lengths of the $h$ gaps are $h/p+o(h)$
off vanishing probability by exponential concentration, taking
the relative tolerance to zero slowly. Fix both lengths
retaining at least inverse polynomial probability. In chronological
order write each word as a one followed by the appropriate zeros
for each gap, in reverse gap order. Pad the shorter word with
zeros at the chronological beginning, which leaves its trit
unchanged. The resulting words $W,W'$ of equal length $n$
have grade $h=pn+o(n)$ and satisfy

$$
                A z(W)-B z(W')\equiv c\pmod{3^h}                 \tag{5}
$$
with a fixed integer representative $c$. The entropy of each
is $nH(p)-o(n)$ since each atom has probability at most
$e^{o(n)}p^h(1-p)^{n-h}$, including the $o(n)$ padding cost.
We may assume $B$ odd after removing common powers of two
and interchanging the two arms if needed, transforming $c$
accordingly.

Write $W=P S$, $W'=P'S'$ where $S,S'$ have equal length
$L=\lfloor\epsilon h\rfloor$ for a small fixed
$0<\epsilon<\delta/10$. We can further decrease $\epsilon$
later. Freeze both prefix grades $i,i'$ at typical values
$p(n-L)+o(n)$ by the same concentration and pigeonholing.
All four marginal word entropies remain maximal up to $o(n)$,
by subadditivity and the binomial bounds. Also
$I(P;S),I(P';S')=o(n)$.

Let $j=\max(i,i')$ and $m=h-j$. By (5) the two suffix trits
are affinely related up to depth $m$, which drops at most
$o(n)$ of each one's trits. Thus (2) gives
$$
                 H(S\mid S'),\,H(S'\mid S)=o(n).
$$
In particular $I(P;S,S'), I(P';S,S')=o(n)$.
Define the **integer** depending only on those suffixes by
$$
 D=\frac{2^L c-A B(S)+B B(S')}{3^m} .                            \tag{6}
$$
Here $B$ without an argument is the integer coefficient in (4).
Integrality follows by the suffix congruence. Multiplying (5)
by $2^L$ and removing the suffixes shows
$$
       A3^{j-i}z(P)-B3^{j-i'}z(P')\equiv D\pmod {3^j}.
$$
Apply (3) with $U=B3^{j-i'}z(P')$ and $V=A3^{j-i}z(P)$.
They have only $o(n)$ low zero pads. We obtain
$H(D\bmod3^j)=o(n)$.

The range of (6) for fixed counts is in one real interval of
length at most
$$
       2\max(|A|,|B|) L2^L3^{|i-i'|}<3^j
$$
by (4) and the choice of $\epsilon$, bounding each summand
of a suffix numerator separately. The center can be arbitrarily
large. Consequently
$$
                         H(D)=o(n).                              \tag{7}
$$
It is crucial here that we used the congruence representative
$c$ throughout. Specifying the exact integer lift of the left
side of (5) could have linear cost.

## 5. Synchronizing at two

Let $x,y$ denote the input residues of the two suffix words
modulo $2^L$. From (6) and the affine identities,
$$
            A3^{j-i}x-B3^{j-i'}y\equiv D\pmod{2^L}.
$$
Write $d=\nu_2(A)\ge0$. If $\min(d,L)$ were of linear size
on a subsequence, the first $\min(d,L)$ letters of $S'$ would
be determined by $D$ because $B$ is odd. This contradicts
(7) and the entropy of that block. Thus $d=o(n)$.

Skip the first $d$ letters of $S'$ and the **last** $d$ of $S$
for a comparison of length $L-d$. Given $D$ and the skipped
initial letters, the two inputs of this comparison are related
by an affine map with odd unit slope modulo $2^{L-d}$. Indeed
divide the congruence by $2^d$ after specifying the low $d$
bits of $y$ and apply its $d$-step affine formula.
The mismatch indicators are therefore predictable in the tape
of $S$, as in [Zero drift §3](ZeroDrift.md).

For completeness, under Bernoulli-$p$ driver bits, at mismatches
multiply by $1/(2p)$ on a one and $1/(2(1-p))$ on a zero.
The resulting likelihood ratio has mean one for each fixed
chart. Under the actual joint law, the relative entropy of the
driver given the chart from those independent bits is $o(n)$
on average by (7), the skipped length and the marginal grade
and entropy bounds.

The two compared grades differ by $o(n)$, so the log
likelihood ratio is the mismatch count times
$-\log(2\sqrt{p(1-p)})>0$ plus $o(n)$. Its expectation is
bounded by the divergence by Gibbs' inequality. Hence the
expected number of mismatches is $o(n)$.

## 6. Reading the same runs at three

Suppose $A/2^d\ne B$ on a subsequence and let $l=\nu_3(A/2^d-B)$.
Give the reader $D$ at cost $o(n)$ in entropy by (7).
This gives the **exact** difference
$$
              A B(S)-B B(S')=2^L c-3^m D.
$$
We will use only these suffix numerators in this section.

Give the mismatch positions, their orientations and the grades
of all the maximal runs of equal letters in the comparison.
This description has entropy $o(n)$ by the expected mismatch
bound. For instance the pattern entropy is bounded by the
length times binary entropy of the mean mismatch fraction.
The grades cost at most the sum of $\log(1+\text{length})$
over runs, which is $o(n)$ in expectation by concavity.
Give also both skipped pieces. This fixes the numbers $a,a'$
of odd steps after each run on its two arms.

For a run $R$ beginning at chronological dates $i_0,i_0+d$,
counted from the suffix start, its contribution to this difference is
$$
       2^{i_0}\big(A3^a-2^dB3^{a'}\big) B(R).
$$
The coefficient has trit valuation
$$
        \min(a,a')+\begin{cases}0&a\ne a',\\l&a=a'.\end{cases}
$$
Split runs into those two classes. **Within either class**
the intervals starting at the displayed valuations and having
length the grade of the run are disjoint. In reading from the
right, both counts increase by that grade and never decrease.
There is no trit ceiling here, even when $l$ is very large.

Reveal all letters outside one class, then visit its runs from
right to left. Subtract known contributions and divide by the
specified power of three. All still earlier unknown runs vanish
modulo the next run's trit length, so we know that run's
numerator modulo three to its grade.

Choose the class with greater total physical length $M$,
breaking ties deterministically. Then $\mathbb E M\ge L/2-o(n)$.
To see explicitly the resulting entropy loss, in the preceding
description claim all letters outside this class only on the
driver arm $S$. The other arm is then known outside the class
by the match record and the skipped letters.

The expected number of ones in the selected class is
$p\,\mathbb E M+o(n)$. Indeed its mask is determined by a
description of entropy $o(n)$, so the expected divergence
of $S$ given the mask from independent bits is $o(n)$.
Conditional on each mask, the sum of single-bit divergences
is no larger than the full divergence. Apply Pinsker and
Cauchy–Schwarz. Thus the outside letters of $S$ cost at most
$(L-\mathbb E M)H(p)+o(n)$ in entropy by the independent
bias code.

For each run, given its trit residue as above there are at most
$1+r2^{r-q}$ choices at length $r$ and grade $q$. Indeed the
input residues are distinct and lie in an interval of length
at most $r2^{r-q}$ by (3) of Zero drift, since the worst loss
is at most the total number of zeros. The total logarithmic
cost in the selected class is at most
$(1-p)\mathbb E M\log2+o(n)$ including the logarithmic fees.
The two costs with the description are strictly below
$LH(p)-o(n)$ by a linear amount since
$H(p)>(1-p)\log 2$ for $1/2<p<1$. This contradicts the marginal
entropy of $S$ and proves
$$
                A/2^d=B\qquad\text{eventually}.                   \tag{8}
$$
If the arms were interchanged take the negative exponent.

## 7. All units, including moving slopes

Fix $0<\eta<1/2$. Pigeonhole the residues of the first
$\lfloor 3^{\eta h}\rfloor+1$ nonnegative multiples of $a_h$.
Taking their shortest circular gap gives
$$
  a_h B\equiv A\pmod {3^h},\quad
  1\le B\le3^{\eta h},\qquad 0<|A|\le3^{(1-\eta)h}.
$$

Cancel the common power $3^r$. Both valuations are equal and
$r\le\eta h$. At the reduced depth $h-r$ the reduced coefficients
satisfy (4) with $\delta=\eta$. Overlap is at least as large
after projection. Apply (8), obtaining
$$
            a_h\equiv 2^d\bmod 3^{h-r},\qquad |d|=o(h).
$$
Let $\eta$ go to zero by a diagonal choice. This proves necessity
in (1). The uniform formulation follows by taking a violating
sequence, and this also explains the importance of allowing
arbitrary sequences of depths in the statement.

**Open.** The entropy proof gives no useful numerical exponent.
An individual ordinary integer need not give even subexponentially
large mass under these tilted laws.

[tr]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/measure/TERNARY_RIGIDITY.md
[sing]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/SINGULAR.md
[lift]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/LIFT.md
