# Reading the remainder in both time directions

**PROPOSED written theorems.** Write $T(2x)=x$, $T(2x+1)=3x+2$
and fix a nonempty binary word $W$. The following strengthens
[the single-delay estimate](DELAY.md) and will use its marks.
Number positions from zero at the right, reading the word from high
to low.

For $N$ distinct consecutive positive states of $T$ bounded by $N^B$,
there are constants $c,C>0$ depending only on $W,B$ such that for all
sufficiently large $N$ and **every** indicated $A$, at least $cN$
odd states contain $W$ inside $[A,A+C]$.

| Height exponent | Allowed integer positions |
|---|---|
| $0<B<4$ | $0\le A\le (B/4)\log_2 N$ |
| $0<B\le6.8073$ | $0\le A\le\eta_B\log_2 N$ for a constant $\eta_B>0$ |
| $0<B\le7.3414$ | Same form, using the additional inverse theorem in §5 |

The first two bounds use the classical circle theorem through
[BAND_CODE](BAND_CODE.md). Their counting argument requires no
asymptotic result about Collatz inverse trees. The third uses an
unreviewed written result from PR 231. These statements concern a
range of positions. They give no frequency for the last valuation
bit alone and do not rule out a cycle or escape.

## 1. Records on runs

Use binary logarithms, $\gamma=\log_2 3$, $\alpha=1/\gamma$ and
$\delta=1-\alpha$. Suppose we have distinct paths as in
[BAND_CODE §1](BAND_CODE.md) with $\log x_0=o(N)$,
$L\to\infty$, $L=o(N)$, $A/L\to\beta<1$, and $o(N)$ hit dates
for widths tending to infinity. Cancel a common power of two in the
rounding equation of §2 there. Thus there is a fixed odd positive
integer $D$, an exponent $b=A+o(L)$ tending to infinity and a
centered residue $r_t$ defined by
$$
 D x_t=2^b V_t+r_t,\qquad -2^{b-1}\le r_t<2^{b-1}.
$$
The mask has $o(N)$ changes and $o(N)$ marked odd dates.
Write $e_t=x_t\bmod 2$. At an unmarked step,
$$
                   2r_{t+1}=3^{e_t}r_t+D e_t.                      \tag{1}
$$
The parity of $r_t$ is $e_t$, so (1) is deterministic forward.
At a **marked** step the same equation holds modulo $2^b$, and
$r_t$ is determined by $r_{t+1}$ and $e_t$, since the coefficient
of $r_t$ is odd. Neither calculation requires a bound on the
logarithm of a nonzero residue or a choice of sign at a reset.

For an unmarked run of length $n$, let $q_j$ be its odd count
in the first $j$ steps and $q=q_n$. Pick a maximizing $k$ in
$$
          d=\max_{0\le j\le n}(j-\gamma q_j)=k-\gamma q_k.
$$
In particular $0\le d\le n-q$. The record contains $k,q_k,q$
at a cost $O(\log(2+n))$. Use the following two prices.

* **Reverse.** Given the terminal residue, the initial residue
  lies in an interval of length at most $D q 2^d$. In fact the
  difference from $2^n r_{\rm end}/3^q$ equals
  $-D\sum_{j:e_j=1}2^j/3^{q_j+1}$ by (1), with local indexing.
  Each summand before multiplication by $D$ is at most $2^d$.
  An integer choice from this interval costs at most
  $d+O_D(\log(2+n))$ bits. It determines the entire run by (1).
* **Forward.** Send the first $k$ parities as raw bits. For the
  suffix use the product law assigning probability $3/4$ to odd,
  $1/4$ to even. Its cross-entropy cost on the indicated counts
  gives total price
  $f=k+2(n-k)-\gamma(q-q_k)$. Equivalently all words with
  those counts have the same probability in this code, so the
  logarithm of their number is at most $f$.

These prices satisfy the exact identity
$$
                       f+d=2n-\gamma q.                            \tag{2}
$$
This is the reason for using the maximum inverse multiplier in
the reverse description, instead of just charging all even steps.
An actual run with a specified terminal residue can use the
two directions differently.

## 2. Global cost of a local window

We include details on mixing the two prices. First subdivide
unmarked runs by a fixed grid of mesh $\lfloor\sqrt L\rfloor$,
keeping marked dates as in the original mask. The extra cuts
are $o(N)$, the total of all record overheads is $o(N)$ by
concavity, and unmarked pieces now have length $o(L)$.
Pass to a subsequence on which the marked fraction tends to $p$,
the odd fraction to $a$, and the sums of $f,d$ over unmarked
pieces divided by $N$ tend to $F,J$ respectively. Then
$$
       a\ge\alpha,\qquad F+J=2(1-p)-\gamma a .                    \tag{3}
$$
The first fact follows by the distinct-state product as before.
The second follows from (2) since marked odd dates have density zero.

Use a uniform starting date $I$ and $K=\lfloor x_I/2^L\rfloor$.
In a window of length $l\le 2L$ send the mark mask, extra cuts
and marked parities for $o(L)$ entropy. The cuts and the marked
odd indicators have marginals $o(1)$ per place. The mask itself
needs only its first bit and its changes. The expected total
overhead for counts on complete pieces is $o(L)$ by averaging,
and two incomplete unmarked pieces can be sent literally for
$o(L)$. As in BAND_CODE use cyclic averages for marginal bounds,
sending a wrap flag and the $L$ low input bits directly on the
$O(L/N)$ fraction of windows which cross the end of the path.
None of the actual decoding uses a fictitious wrap edge.

In particular a genuine parity word of length $l$ may be sent
forward at mean cost $l F+o(L)$, by using the forward prices
on the complete unmarked pieces. For the window of length $L$
at $I$ there are three options.

1. Send the entire parity word forward.
2. Send its first $b$ parities forward, then use the prediction
   of [DELAY §1](DELAY.md) on the rest. At offset $j\ge b$ a
   fresh bit is needed only if $I+j-(b-1)$ is marked. These requests
   cost at most $(L-b)p+o(L)$, even when sent literally.
3. Send the **last** $b$ parities forward. They determine
   $r_{I+L-b}$ by the parity bijection. Now decode the preceding
   $L-b$ parities in reverse piece order. Marked steps invert
   as above and complete unmarked pieces take their reverse prices.
   In a partial piece whose parities were sent literally, use the
   modular inverse one step at a time.

All three options recover the same ordinary input from its cell.
In the third option, the expected sum of reverse prices is bounded
by $(L-b)J+o(L)$ by assigning each piece its price at its first
date and averaging. The same argument gives the forward estimate
in any translated window. Since $x_I$ has entropy $\log N$,
$$
  h_*:=\limsup\frac{\log N-H(K)}L
    \le\min\{ F,\ \beta F+(1-\beta)\min(p,J)\}.                    \tag{4}
$$
All limits here and below are on the selected subsequence.

For $\beta\le1/4$, the right side is at most
$$
       \frac14 F+\frac12 p+\frac14 J
              =\frac12-\frac{\gamma a}{4}\le\frac14 .          \tag{5}
$$
Indeed the minimum in (4) is nondecreasing in $\beta$, and at
$1/4$ one can average the two directional bounds with weights
$2/3,1/3$. This proves the first row of the table by setting
$L=\lfloor B\log N\rfloor+1$. For if the row failed, choose
widths $j\to\infty$, $N\ge j$, and at most $N/j$ hits, then
pass to a subsequence with limiting $\beta\le1/4$.

For $\beta=0$, one already has $h_*\le\min(p,\delta-p)\le\delta/2$
from $d\le n-q$. The next two sections improve that coefficient.

## 3. An elementary inverse count using the actual drift

Let $h_2(u)$ be the entropy in bits of one Bernoulli trial. For
a fixed terminal signed remainder and fixed $q$ odd steps in an
unmarked run of length $n$, the number of possible runs is at most
$$
              2^{\,0.6612(n-q)+o_D(n)}.                           \tag{6}
$$
The bound is uniform in the terminal value, the modulus and the counts.

First take a word of length $s$ whose prefix counts obey
$|q_i-ui|\le\epsilon s$ for all $i$, where $u=q_s/s$.
Its initial signed remainder lies in an interval of length at most
$$
 D s\, 2^{[(1-\gamma u)_++\gamma\epsilon]s}.
$$
This interval works simultaneously for all such words by the
reverse formula in §1. Thus the first
$$
 r=\min\big(s,\ \lceil[(1-\gamma u)_++\gamma\epsilon]s
                             +\log(Ds+1)\rceil+1\big)
$$
parity bits determine the whole word. For $r<s$, equality of
these parities forces the two initial integers to agree modulo
$2^r$, and the interval length is smaller than that. The
remaining steps are deterministic. The first $r$ positions contain
$u r+O(\epsilon s)$ ones. By the binomial entropy bound the
logarithm of the count is at most
$$
       s (1-\gamma u)_+ h_2(u)
                    +s\,o_{\epsilon\to0}(1)+o_{s\to\infty,D}(s).   \tag{7}
$$
The error is uniform. For instance when $r<\sqrt\epsilon s$
charge $r$ directly, and otherwise use uniform continuity of
$h_2$ at deviations at most $\sqrt\epsilon$, with $s+1$ possible
counts.

For arbitrary words, partition the $n$ positions into a bounded
number of pieces for fixed $\epsilon$, so all but $\epsilon n$
positions belong to pieces with the displayed prefix property.
Indeed the energy $\sum s u^2/n$ is at most one. On each bad piece
split at one violating prefix of length $j$. The increase in energy
from this piece is
$$
    \frac1n (q_j-u j)^2\left(\frac1j+\frac1{s-j}\right)
                           \ge 4\epsilon^2 s/n .
$$
So after $O(\epsilon^{-3})$ rounds the total bad length is at most
$\epsilon n$. This argument gives a bound depending only on
$\epsilon$ on the number of pieces. Sending their cuts and counts
costs $O_\epsilon(\log(2+n))$ bits. Apply (7) in reverse order,
with the terminal remainder always known. Charge the remaining bad
pieces literally. The total of any bounded-length exceptions is
$o(n)$ for fixed $\epsilon$.

Finally
$$
             (1-\gamma u)_+ h_2(u) \le 0.6612(1-u).                \tag{8}
$$
Use $h_2(u)\le a_0+b_0u$, where $a_0=-\log(1-z)$,
$b_0=\log((1-z)/z)$ and $z=0.288$. On $u\le1/\gamma$ the
quadratic $(1-\gamma u)(a_0+b_0u)-0.6612(1-u)$ has negative
discriminant and negative leading coefficient. On the rest the
claim is immediate. Summing (7) and letting $\epsilon\downarrow0$
proves (6).

## 4. Consequences for smaller positions

For $\beta=0$, substitute (6) in the third option of §2. The
sum of its errors is $o(N)$, since the number of pieces is
$o(N)$, the bound is uniform and any piece can be charged literally.
Hence with $c_0=0.6612$,
$$
           h_*\le\min\{p,c_0(\delta-p)\}
              \le\frac{c_0\delta}{1+c_0}<1/6.8073 .              \tag{9}
$$
This proves the second row. Failure for every $\eta_B>0$ would
allow $A\le(\log N)/j$, widths $j\to\infty$, $N\ge j$ and
at most $N/j$ hits, hence $\beta=0$ in (9).

## 5. An optional stronger input

The proposed
[largest inverse tree theorem, PR 231 §1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MAXIMUM.md)
gives the improvement $c_0=\gamma-1$. Its proof relies on
[the proposed ergodic inverse information theorem](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md).
Only the upper bound is needed. This application is conditional
on those written arguments. Here are the details of normalization.

Let $v=v_3(D)$. Record the initial part up to and including the
$(v+1)$st odd step, at polynomial cost in the number of words
since $v$ is fixed. If there are too few odd steps, charge the
whole word the same way. After those steps $r/D$ is a ternary
unit. Indeed each odd step raises divisibility by three up to
$v$, and the next sends the quotient by $3^v$ to a unit. Even
steps preserve the resulting divisibility and units.

Read the remaining steps backwards from the supplied unit
$r_{\rm end}/D$. Discard an initial string of forward even steps
in the remaining word, recording its length. Group each forward
odd step with the subsequent even steps up to the next odd or the
end of the word. Backwards these groups use exactly
$y\mapsto(2^g y-1)/3$, with every predecessor a unit, including
the last. If $m$ groups occupy $s$ raw steps, the theorem gives
an upper logarithmic cost $(\gamma-1)(s-m)+o(n)$ in bits, since
its function $F(a)$ in natural logs is bounded by
$(a-1)\log_e(3/2)$ for every $a\ge1$. For uniformity, take any
subsequence with $m/n$ and $s/n$ convergent. If $m/n\to0$,
the binary binomial bound suffices. Otherwise increase the limiting
ratio $s/m$ by an arbitrary fixed positive tolerance, apply the
source's cost-at-most theorem and let the tolerance decrease.
Polynomial overheads are negligible.

Thus (9) improves conditionally to
$h_*\le\delta^2<1/7.3414$, proving the final row.

## 6. Verification

[ReverseRemainder.lean](ReverseRemainder.lean) checks the two
signed interval bounds in §1 and the multiplicative form of
the price identity in (2), using Std and Lean 4.36.0.
[check_reverse.py](check_reverse.py) checks the numerical
inequalities by rational enclosures and tests the signed formula.
Run `lean -DwarningAsError=true ReverseRemainder.lean` and
`python -OB check_reverse.py` beside [check_band.py](check_band.py).
The masking, entropy, binomial and partition arguments, and the
application of the optional inverse theorem, are written mathematics.
