# Tilted pressure in a strict inverse cone

**Proposed written theorem.** We use the gap information identity
of [ERGODIC](../trit/ERGODIC.md) and, only for a lower bound,
[MULTIPLICITY](../trit/MULTIPLICITY.md). We consider words at a
**specified ternary root**, and keep a restriction at every
prefix. Without a prefix restriction a mixture of high- and
low-frequency regimes can realize a larger exponential count,
as in [MAXIMUM](../trit/MAXIMUM.md). Here a renewal decomposition
rules out the high-frequency component in an entropy argument.
No assertion about all positive trajectories is needed.

Use outermost-first bits as in [TERNARY_TRACE](TERNARY_TRACE.md).
The word w of length t and grade j (number of ones) gives a
map
\[
 F_w(z)=\beta_w+3^j 2^{-t} z,\qquad F_i(z)=(3^iz+i)/2
                  \quad(i=0,1).
\]
It is legal at \(y\in\mathbb Z_3\) if
\(y_w=F_w^{-1}(y)\in\mathbb Z_3\). For this note use the score
\[
                         D(w)=3t-5j .
\]
A word is strict if **all** nonempty prefix scores are strictly
positive. Denote the strict legal t-bit words at y by
\(\mathcal S_t(y)\), and put
\[
 W_p(w)=(1-p)^{t-j}(3p)^j,\qquad
 Z_t(y,p)=\sum_{w\in\mathcal S_t(y)} W_p(w).
\]
Write \(a=\log 2, b=\log 3\) and
\(H(p)=-p\log p-(1-p)\log(1-p)\).

## 1. Results

For every fixed \(0<p\le 251/500\),
\[
                \lim_{t\to\infty}t^{-1}\log Z_t(y,p)=0           \tag{1}
\]
uniformly in **all** ternary units y. The upper bound holds
without the unit restriction. Moreover, fixing any binary word
u and any \(\epsilon>0\), the part of the sum for which
the empirical frequency of u differs by more than
\(\epsilon\) from its iid Bernoulli-p frequency is
\(O(\exp(-ct))\) for some \(c>0\), uniformly in y.
Use occurrences wholly within the word, divided by t.

For any integer grades \(j_t/t\to p\) in this regime, the
number of strict legal words of length t and grade \(j_t\),
even requiring the final state \(y_w\) to be a ternary unit, is
\[
                     \exp\{t(H(p)-pb)+o(t)\}                    \tag{2}
\]
uniformly over starting units. Thus in this range the strict
restriction, which can be applied to actual positive inverse
paths, makes the largest tree have the **same exponent** as
the smallest tree. The strict exponent can be strictly smaller
than the unrestricted maximum. Our upper proofs do not use
absolute continuity of tilted ternary series.

## 2. The ladder blocks

In a strict word cut just after the **last** occurrence of the
minimum of the nonempty prefix scores. The resulting first block
w has
\[
         D(v)\ge D(w)>0\quad\text{at every nonempty prefix v}.
                                                                  \tag{3}
\]
The remaining suffix is strict. Conversely (3) followed by any
strict suffix has exactly this first cut. Thus strict words
are freely concatenated blocks (3), with unique parsing when
the terminal date is specified. Each such block has
\(1\le D(w)\le 3\) by the first letter. Its reversal in physical
time has score at most zero on all proper prefixes and a
positive score at the end.

For some \(c_0>0\), uniformly in y and t,
\[
 \sum_{\substack{w\ \text{block},\ |w|=t\\ w\ \text{legal at } y}}
                     W_p(w) \ll e^{-c_0 t}.                       \tag{4}
\]
Indeed at fixed t and grade j one may lift y to an ordinary
positive integer at least three in the specified residue class
modulo \(3^j\). All legal inverses are now positive integers,
and for fixed length their sources are distinct because the
forward parity word is unique. Write
\(R=2^t3^{-j},\ \gamma=a-3b/5>0\).
The intercept \(\beta_w\) is uniformly bounded: each new bit
adds at most half the multiplier so far, and after i strict
bits this multiplier is at most \(\exp(-\gamma i)\). All
sources therefore lie in an interval of length \(O(R)\).
Here \(\log R=\gamma t+O(1)\).
Taking \(m=\lfloor\log_2 R\rfloor<t\) for large t, each binary
residue modulo \(2^m\) occurs a bounded number of times.
The first m physical parities determine one such residue and
have at least \(3m/5\) ones. Hence the number of sources is
\[
                   \ll R\exp\{-m(a-H(3/5))\}.
\]
At \(p=1/2\) multiply by \(1/R\). For general p the additional
exponent per date, up to \(O_p(1/t)\), is
\[
       L(p)=\tfrac35\log(2p)+\tfrac25\log(2(1-p)).
\]
This is increasing up to \(3/5\), and
\[
 L(251/500)<0.0008<
          (1-3b/(5a))(a-H(3/5)).
\]
For example \(\log(1+x)\le x\) gives the first bound strictly.
For the second use \(b/a<1.59\), which follows from
\(3^{100}<2^{159}\), and \(a-H(3/5)\ge 2(1/10)^2\) from
the second derivative of H. This proves (4).

## 3. Taking a limit at a fixed root

Take a sequence of lengths t tending to infinity and arbitrary
roots y, varying with t. On a nonempty collection within
\(\mathcal S_t(y)\) sample proportionally to \(W_p\), writing
\(Z\) for its total weight. We need only treat sequences with
\(\liminf (\log Z)/t\ge0\). For a word with J blocks define
\(B=\mathbb E J\). In the chain rule at a block entrance the
past consists of the preceding blocks and the date is known.
If d denotes the next block, its conditional law \(\pi\) is
supported on blocks legal at the known current trit state.
We have the exact identity
\[
       \log Z=\mathbb E\sum_{\text{entrances}}
          \left[H(\pi)+\sum_d\pi(d)\log W_p(d)\right].           \tag{5}
\]
Termination is determined by the accumulated length. By (4)
and the entropy variational inequality the expression inside
the brackets is at most
\(C-c_1\sum_d |d|\pi(d)\), with \(c_1>0\). Thus
\(B\gg t\).

Normalize the expected sum over entrances by B to obtain a
probability law on two-sided lists of blocks with associated
trit states, as seen from the entrance. Pad the two ends
with arbitrary fixed blocks and states. Expected length at
the origin is \(t/B\), bounded, and at any fixed offset the
same counting estimate gives tightness. Take a weak limit
\(\nu\) on the product of the countable discrete block spaces
and the compact trit spaces. This is stationary by telescoping.
Adjacent states still satisfy \(Y_i=F_{d_i}(Y_{i+1})\), since
they did except at the ends. Write
\(\ell=\mathbb E_\nu |d_0|\le\liminf t/B\), passing to a
subsequence with \(t/B\) convergent. The entropy of a block
under \(\nu\) is finite by the finite mean length and the
binary alphabet.

We claim
\[
 \limsup\frac{\log Z}{B}
 \ \le\ H_\nu(d_0\mid(d_i)_{i<0},Y_0)
       +\mathbb E_\nu\log W_p(d_0)
       -c_1(\lim t/B-\ell).                                      \tag{6}
\]
To see this, keep every block of length at most N and collapse
all longer blocks into one extra symbol. Given the past and
a long block, its entropy plus expected log weight **plus**
\(c_1\) times its expected length is at most
\[
            \log\sum_{|d|>N,\ d\ \text{legal}} W_p(d)e^{c_1|d|}
                           \le 0
\]
for large N by (4), with the sum only over blocks.
Consequently the bracket in (5) is bounded by the entropy of
the truncated symbol, the short-block contribution to
expected log weight and minus \(c_1\) times the long-block
contribution to expected length. For the entropy, condition
instead on a finite window of truncated preceding blocks and
a fixed finite trit residue of the current state. This can
only increase the averaged entropy, since the original
entrance history determines all those data. Pass to the
limit at fixed truncations by continuity on finite alphabets.
The short expected length also passes to the limit. Now
increase the past window and trit depth and remove the past
truncation. Martingale convergence applies. Finally increase
N, using finite one-block entropy and the linear bound on
the absolute log weight. This proves (6).

## 4. Comparing block entropy with trit entropy

Take the ergodic decomposition of \(\nu\). The conditional
entropy in (6) is the average of the corresponding component
entropies. Indeed the entire past of states is recovered from
the present state and past blocks, so backward averages of
finite-window tests recover the component. Work on one such
component of finite mean length L, and put
\(r=\mathbb E Q(d_0)/L\), where Q counts ones. Then
\(0\le r<3/5\) by (3).

Count the individual bit dates in each block and divide by L
to obtain the stationary ergodic bit process, marking the last
bit of each block. This is the tower over the block process
of height \(|d_0|\). Its ergodicity follows by restricting an
invariant set to the base. Between successive block entrances
use the unique trit states given by the individual maps.
A date is a marked end exactly if the next date begins an
infinite strict word. Indeed this holds at every boundary
by concatenation, and fails inside by (3). Thus marks are
determined by the infinite raw bit sequence.

Let h be the entropy rate of this marked bit process and c
its one-symbol entropy conditional on the past marked bits
and the present trit. Then
\[
  h\le H(r),\qquad
  Lc=H(d_0\mid(d_i)_{i<0},Y_0).
\]
For the first inequality the mark adds zero entropy rate:
one can approximate the single mark with arbitrarily small
error by a finite bit window, then use the chain rule and
binary entropy of the error at each position. For the
second equality expand a block one marked bit at a time.
Its end is observed in this parsing. At each position the
past marked bits specify the preceding blocks and the prefix
within this block. Given this prefix the present trit and the
entrance trit determine one another. Thus the chain rule is
exactly the sum over the levels of the tower. This same
argument without the trit gives the corresponding ordinary
entropy identity.

If \(r=0\) the block must be the single zero and c vanishes.
Otherwise group the marked bits into gaps ending in a one,
using the induced probability on dates just after a one.
The mean length is \(1/r\) by counting levels of the
return tower. This process is ergodic, and both the marked
and the unmarked gap alphabets have finite entropy by the
finite mean. The same chain rule gives entropy rate
\(h/r\) and one-gap entropy given the marked gap past and
current trit equal to \(c/r\). The unmarked gap rate is
also \(h/r\), since all marks are determined by the gap
sequence. For countable marked symbols this last assertion
follows by truncating to a finite alphabet with arbitrarily
small one-symbol entropy loss and then approximating by a
finite window as above.

At these gap dates the trit is the series in ERGODIC, since
a gap of length g has map \((1+3z)/2^g\). The trit
entropy in n digits is therefore
\(n\min(h/r,b)+o(n)\). Those digits are determined by the
next n marked gaps. Their entropy given the marked past
differs by \(o(n)\) only, because the mutual information
of n future marked gaps with their past is their entropy
minus \(nh/r\), which is \(o(n)\). Finally, the next n
marked gaps have entropy \(nc/r\) given the marked past
and the full trit, again by the chain rule and the invertible
affine relation on each specified gap. Subtraction yields
\[
                         c\le(h-rb)_+ .                          \tag{7}
\]

The first two terms on the right of (6) on this component,
divided by L, are thus at most
\[
 (H(r)-rb)_+ +r\log(3p)+(1-r)\log(1-p)
                   = -D_{\rm KL}(\operatorname{Ber}(r)
                                     \Vert\operatorname{Ber}(p)).
\]
Here \(H(r)\ge rb\) throughout \([0,3/5]\) by concavity
and \(H(3/5)>(3/5)b\), equivalent to \(5^5>4\cdot 3^6\).
Equality at zero pressure requires \(r=p\) and \(h=H(r)\),
since \(H(p)>pb\). This forces the raw bits to be iid
Bernoulli-p by equality in the one-letter entropy bound.

It follows from (6) that \(\log Z=o(t)\) on every sequence
under consideration and that \(\ell=\lim t/B\). In particular
length is uniformly integrable in the entrance limit. This
gives the asserted upper bound in (1). It also gives the
exponential loss for a prescribed empirical deviation.
Otherwise take a sequence of such exceptional sets with
\(\liminf t^{-1}\log Z\ge0\), passing to one sign of the
deviation. The averaged empirical pattern frequency converges
to the Bernoulli-p frequency by the tower limit just proved.
For detail, count the pattern starts in each block. This
depends on finitely many blocks and is bounded by the first
block length, which is uniformly integrable. The terminal
error in the full word is bounded by the pattern length.
This contradicts the specified one-sided deviation.

## 5. Attaining the exponent at every root

Use a fixed large gap length count n in MULTIPLICITY and
a fixed real cost ratio \(a'\) with
\(1/\theta_*<a'<1/p\). At every unit there are at least
\[
             \exp\{n(B(a')-b-\epsilon)\},\qquad
 B(u)=u\log u-(u-1)\log(u-1)
\]
unit-ending n-gap words of total cost \(m=\lfloor a'n\rfloor\).
All have positive total score for n sufficiently large.
For the target \((t,j_t)\) concatenate
\(k=\lfloor j_t/n\rfloor-1\) such words, with a string of
\(t-km-L'\) zeros **before** them. Here the remaining
\(j'=j_t-kn\in[n,2n)\) ones are supplied after them by
unit-preserving gaps each at most six, of total length at
most \(L'=12n\). To make the total length exact, fill the
unused part of the final \(L'\) positions by zeros. Even
the initial zeros leave the unit property unchanged.
The initial string has length tending linearly to infinity
since \(a'p<1\), so it provides enough positive score to
absorb a dip inside any one of the bounded words or the
final filling. This gives strict words at every unit with
the required endpoint. Distinct choices remain distinct
by the fixed boundaries.

The resulting lower exponent is at least
\(p(B(a')-b-\epsilon)\). Send \(a'\uparrow1/p\) and
\(\epsilon\downarrow0\), using \(p B(1/p)=H(p)\).
For the upper bound in (2) take (1) and divide by the
common weight. Conversely the lower count in (2) multiplied
by that weight gives the lower bound in (1), completing the
proof.

The estimates concern a cone whose boundary has odd frequency
\(3/5\). They allow no conclusion about paths staying above
the critical odd frequency \(\log_3 2\) in physical time.
The upper pressure argument requires only (4), and would
extend to other tilts and rational cone slopes below the
entropy threshold if that exponential block bound were proved.

## 6. Finite verification

[StrictPressure.lean](StrictPressure.lean) proves existence and
uniqueness of the first ladder cut, strictness after
concatenation, the score bounds in (3) and the proper suffix
inequality, as well as the integer comparisons in the entropy
bounds. [check_strict_pressure.py](check_strict_pressure.py)
checks all words of lengths 1 through 14 for the decomposition
and tests the trit decoding and Haar weight identities on the
8,820 strict ones. The entropy argument is a written proof.
