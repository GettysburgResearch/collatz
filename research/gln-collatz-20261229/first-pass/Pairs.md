# Exact intervals from two Collatz parity words

**Proposed elementary theorem with finite integer certificates.**
Use \(T(x)=x/2\) on even inputs and \(T(x)=(3x+1)/2\) on odd
inputs. A chronological word \(w\) of length \(n\) and weight \(k\)
has affine expression
\[
 T_w(x)=\frac{Bx+N(w)}{A},\quad A=2^n,\quad B=3^k,\quad
 N(w)=\sum_{i:w_i=1}2^i3^{\sum_{j>i}w_j}.
\]
Here \(i\) starts at 0. Let \(\mathcal N_{n,k}\) contain those
numerators. Concatenation satisfies
\[
 N(uv)=3^{|v|_1}N(u)+2^{|u|}N(v).
\]
Each word is realized on one class \(x\equiv-N(w)/B\bmod A\).
Indeed the parity map on classes is a bijection. Increasing the
launch by \(2^j\) preserves the first \(j\) bits and changes the
\(j\)-step result by an odd number. In particular at fixed
\((n,k)\) the numerators are distinct even modulo \(A\).

## 1. Statements

Let \(n\to\infty\), \(k/n\to\theta=1/\log_2 3\). All conclusions
hold for sufficiently large \(n\), with absolute constants.
All representation counts are for ordered pairs at the stated
length and weight **in each arm**.

* The largest centered integer interval in
  \(\mathcal N_{n,k}-\mathcal N_{n,k}\) is exactly
  \[
              -2^{n-1}<t<2^{n-1}.
  \]
  Every integer inside it has \(2^{\Omega(n)}\) representations.
  Neither endpoint occurs, even modulo \(2^n\).
* There is a constant \(c>0\) such that every nonzero integer
  \(t\) satisfying \(|t|\le 2^{(1+c)n}\) and \(v_2(t)\le cn\)
  has \(2^{\Omega(n)}\) representations as a difference.
* The sumset contains all integers within \(7B/2\) of an explicit
  integer center, with \(2^{\Omega(n)}\) representations each.
  In fact a choice of center gives radius \(2^{(1+c)n}\). When
  \(|n-k\log_2 3|\) is bounded another choice gives radius
  \(\gg nB\) with **both words having bounded prefix discrepancy**
  \(|i-|w_{[0,i)}|_1\log_2 3|=O(1)\) at every cut.

The nonoccurrence at the endpoints is immediate. A difference
divisible by \(2^{n-1}\) forces equal first \(n-1\) bits. The
common weight forces equal last bits. The numerators then coincide.

In contrast, one arm has only
\(\binom nk=2^{(H_2(\theta)+o(1))n}\) choices with
\(H_2(\theta)\simeq0.949956\), by the binomial entropy formula.
This rules out single-arm covering of any modulus of size
\(2^{n-o(n)}\). Compare
[PR 266, TritCover](https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-cycles/TritCover.md),
where the two words use free ternary coefficients on one prescribed
schedule. Our two schedules are binary and each numerator is that of
an actual shortcut word.

## 2. Finite tables

Write \(a,b\) for a tile's length and weight, \(P=2^a\) and
\(Q=3^b\). In the following table let \(u,v\) be two such words.
The columns \(h_s,h_d\) are lower bounds on ordered choices.
The last two columns give extra radii that will be used below.

| \(a\) | \(b\) | \(C\) | \(h_s\) | \(h_d\) | \(E_s\) | \(E_d\) |
|---:|---:|---:|---:|---:|---:|---:|
|16|10|694938|26|10|34389|51740|
|17|11|2020922|2|3|1036|93642|
|13|8|64904|6|2|2887|7953|

The exact statements verified by [Tiles.cpp](Tiles.cpp) are as follows.

* **Sum.** For every integer \(|R|\le\lfloor(P+7Q)/2\rfloor+E_s\)
  there are at least \(h_s\) choices with
  \(N(u)+N(v)=C+R+jP\) for some \(-3\le j\le3\).
* **Difference.** For every odd integer
  \(|R|\le\lfloor(P+9Q)/2\rfloor+E_d\), and for **either prescribed
  parity of \(j\)**, there are at least \(h_d\) choices with
  \(N(u)-N(v)=R+jP\) for some \(-4\le j\le4\) of that parity.

For a terminal tile \((13,5)\), the sum covers all integers within
\(7Q/2\) of 9130 and the difference covers every odd integer of
absolute value at most \(9Q/2\). Here there is no \(jP\) adjustment.
The program builds the two arrays of counts by direct nested integer
loops, then scans the entire indicated ranges. It uses no floating
point arithmetic. For example the largest tile by word count has
12,376 words, so even the total number of ordered pairs fits in a
signed 32-bit integer.

## 3. Carry induction with a margin

A suffix of weight \(K\) has scale \(B'=3^K\). Denote its center by
\(C'\), the center of the new tile by \(C\), and put both centers
equal to zero for differences. Write \(L=3\) for sums, \(4\) for
differences, \(\rho=L+1/2\), and \(E=E_s\) or \(E_d\).

Suppose the suffix represents all allowed integers within
\(\rho B'+W'\) of \(C'\), where allowed means all integers for sums
and odd integers for differences. The extended string of tiles
represents all allowed integers within
\[
       \rho QB'+W,\qquad W=E B'+P W'
\]
of \(B'C+PC'\). For a target \(B'C+PC'+t\), choose a **real**
\(\lambda\) in \([-W',W']\) such that
\[
       |t-P\lambda|\le(\rho Q+E)B'.
\]
Choose \(R\equiv t(B')^{-1}\pmod P\) nearest to
\((t-P\lambda)/B'\), within \(P/2\). This lies in the certified
range and is odd in the difference case. For a permitted tile
choice \(C+R+jP\), the remaining deviation is the integer
\[
       t'=(t-B'R)/P-jB'.
\]
It satisfies \(|t'-\lambda|\le(L+1/2)B'\). In the difference case,
choose the parity of \(j\) so \(t'\) is odd, possible since \(B'\)
is odd. This proves the assertion. Every choice of the leading
tile pair gives a distinct pair after extension. Thus multiplicities
multiply down the list.

Dividing by the total \(3^k\) shows that a regular tile contributes
\[
          (E/Q)\prod_{\text{earlier tiles}}(P_i/Q_i)
\]
to the normalized extra radius. This is why the ordering matters.

## 4. Tiling and amplification

After reserving the terminal tile, any sufficiently large
near-critical pair \((n,k)\) is a nonnegative sum of the regular
tiles. More precisely, take \(r\in\{0,\ldots,5\}\) copies of
\((13,8)\) so that the remaining pair \((n',k')\) lies in
the lattice generated by \((16,10),(17,11)\). Their determinant
is 6 and the determinant of \((13,8),(17,11)\) is 7. Thus one can
choose \(r\) to make \(11n'-17k'\) divisible by 6, which also
makes \(16k'-10n'\) divisible by 6. The two multiplicities are
\[
            (11n'-17k')/6,\qquad (16k'-10n')/6.
\]
They are both \(\gg n\), since \(10/16<\theta<11/17\).
For any ordering there are exponentially many representations.

Place the \((16,10)\) tiles first. Their common ratio
\(2^{16}/3^{10}>1\) raises the normalized margin to \(2^{\Omega(n)}\).
Since \(3^k=2^{n+o(n)}\), this proves the exponential assertions
for odd differences and sums. Alternatively, when the total discrepancy
is bounded, order positive and negative log ratios by choosing a
term of opposite sign to the running sum while both signs remain.
All partial sums are bounded, including the final one-sign run and
fixed terminal tile. Internal dates cost at most a constant. Every
regular tile now contributes \(\gg 1\) to the normalized margin
and the center for sums is \(O(nB)\) by concatenation.

For a nonzero even difference \(t\) write \(r=v_2(t)\),
\(\ell=n-r\). Use the same \(r\)-bit prefix in both arms. It
multiplies the suffix difference by \(2^r\). If \(\ell\) is large,
choose the suffix weight nearest to \(\ell k/n\). The remaining
weight fits the prefix since \(k\) is an integer and \(0\le k\le n\).
The suffix argument is uniform in a fixed small neighborhood of
\(\theta\). Indeed the multiplicity lower bounds have strict slack
there, and the loss in \(3^{k'}/2^\ell\) can be made smaller in
the exponent than half the margin gain. We obtain all odd differences
of size up to \(2^{(1+c_0)\ell}\) for some \(c_0>0\).
This suffices for the asserted enhanced range if \(c>0\) is small
enough that \(c<c_0(1-c)\). A prefix of length at least \(n/2\)
itself supplies exponentially many choices of the common word
by the binomial bound. Otherwise the suffix does. For zero use
any two identical words.

## 5. Short suffixes and sharpness

For the centered interval it remains to treat bounded \(\ell\)
and odd \(t/2^r\) of absolute value less than \(2^{\ell-1}\).
There are no such values at \(\ell=1\). For every fixed
\(\ell\ge2\) a suffix weight \(b\) can be chosen freely for large
\(n\), since the long prefix has ample space for the remaining ones.

[ends.py](ends.py) verifies the desired odd interval for
\(2\le\ell\le8\) at \(b=\lfloor\ell/2\rfloor\).
For \(9\le\ell\le21\) it verifies the stronger radius \(9\cdot3^b/2\)
for the smallest \(b\) with \(9\cdot3^b\ge2^\ell\). The checks
use shifts of bit sets of the exact numerators, explicitly testing
any residual differences. For lengths 22 through 25 prepend
\((13,8)\) to lengths 9 through 12 using weights \(4,5,6,6\),
respectively. At length 11 the weight 6 is separately checked in
the script. The resulting weights \(12,13,14,14\) satisfy the same
inequality and the induction retains the stronger radius.
For every \(\ell\ge26\) prepend \((17,11)\) to length \(\ell-17\).
The inequality persists because \(3^{11}>2^{17}\). This completes
the short-suffix argument. There is no need for an effective
cutoff between the two arguments.

## 6. Prescribing gaps between ordinary trajectories

For some absolute \(c_1>0\), put \(H=2^{c_1 n}\).
Fix any sequence of integer gaps \(h_0,\ldots,h_m\) of magnitudes
at most \(H\). After a zero the gaps must all stay zero. Then
there are \(2^{\Omega(nm)}\) distinct classes of positive launches
\(x\bmod 2^{nm}\) with \(x+h_0>0\) after choosing sufficiently large
representatives, for which
\[
   T^{in}(x+h_0)-T^{in}(x)=h_i,\qquad 0\le i\le m,
\]
and both trajectories have exactly \(k\) odd departures in **each**
block. A representative with \(H<x\le H+2^{nm}\) always suffices.

Indeed, at a nonzero current gap \(h\) with desired next gap \(j\)
ask for two words satisfying
\[
                   N(v)-N(u)=Aj-Bh .
\]
This target has valuation \(v_2(h)\). Its magnitude is in the
enhanced range of §1 if \(c_1\) is sufficiently small. Use equal
words for a zero gap. Concatenate the chosen first words and
choose their launch class. At an input \(y\) on the first arm the
displayed identity makes the second endpoint integral, so the
second arm from \(y+h\) realizes exactly its requested word. Induct
over the blocks. The launch class determines both histories, so
distinct choices give distinct classes.

The construction can be made with a bound on prefix discrepancy
for every **fixed finite** alphabet of allowed gaps when
\(|n-k\log_2 3|=O(1)\). Strip the bounded common prefix required
for the valuation, choose its weight nearest to the critical
slope and use the balanced ordering of §4 for the suffix. The
normalized margin tends to infinity. The bound is relative to the
start of each block. This proves, for instance, that very many
ordinary pairs can have their relative order reverse at arbitrary
prescribed block dates. There is no guarantee that a specified
small \(x\) is one of the launches.

## 7. The two complementary factors of the closing condition

Assume \(0<n-k\log_2 3\le1\). Let \(D_-=A-B,\ D_+=A+B\).
For two equal-grade words \(u,v\), their concatenation is a
positive integer return precisely when
\[
  N(u)+N(v)=0\bmod D_-,\qquad N(u)-N(v)=0\bmod D_+ .
\]
Indeed its numerator is \(BN(u)+AN(v)\). The moduli are coprime,
and \(B\) is a unit for both. The fixed point is positive and has
the prescribed parities by the same inversion used in Five.
Every cyclic word of length \(2n\) and weight \(2k\) admits an
equal-grade cut, since the sliding \(n\)-block weights have mean
\(k\) and successive changes at most one.

**Each condition separately has exponentially many solutions
missing the other**, even under a fixed bound on the prefix
discrepancy of each arm, provided \(D_-\ge 2^{n-o(n)}\)
(where this means \(\log_2 D_-=n-o(n)\)).

* Choose a multiple of \(D_-\) inside the balanced sum interval.
  At this fixed sum, the difference has size \(O(nA)\), so only
  \(O(n)\) multiples of \(D_+\) can occur. Each fixed pair of
  sum and difference determines at most one ordered word pair.
* For the difference take \(D_+\) itself, an odd target in the
  balanced range. At this fixed difference only \(O(nA/D_-+1)\)
  multiples of \(D_-\) can be sums, which is subexponential.

If \(\gcd(n,k)=1\), any imprimitive concatenation would be a
square, since its repetition number divides two. The first family
after exclusion cannot be a square since it fails the difference
test. The second family has nonzero difference. Thus both families
give exponentially many distinct primitive rational cycles even
after quotienting by rotations. The second family has two states
one unit apart. More generally a prescribed fixed nonzero integer
multiple of \(D_+\) can replace the difference, by §6 with
\(j=-h\). The minimum over the resulting cycle tends to infinity
when the prefix discrepancy is bounded and the period grows,
since each rotated translation is a sum of \(\Theta(n)\) terms
bounded above and below by positive constants.

These results explain the quantifier problem in a two-arm
approach. The two separate zero tests can hold very often. It is
the **intersection on the same pair**, or equivalently a condition
on one specified launch class, that has to be controlled.
