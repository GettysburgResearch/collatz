# Absolute bit positions and a positive lower proportion for adjacent ones

**PROPOSED written theorems.** Use the ordinary positive shortcut map
\(T(x)=x/2\) on even inputs and \(T(x)=(3x+1)/2\) on odd inputs.
Bit indices start at zero on the least significant end. As in
[the interior-band note](Pointwise63Window.md), a hit means an
**odd** input whose binary digits include the entire requested word
in the stated band, read from high to low. Here the band is a **fixed
set of bit positions** while the physical state varies.

1. For every word \(W\), for every sufficiently large integer \(A\),
   every escaping trajectory must have infinitely many hits in
   \([A,2A+O_W(\sqrt A)]\). Waiting times satisfy (1) below. If a
   subsequence of prefixes sees asymptotically zero hits per clock,
   its parity statistics must charge a finite list of **negative
   rational cycles**. The required proportion is positive for this
   fixed word and band.
2. For \(W=11\), **every** integer \(A\ge0\) works, in the shorter
   band \([A,A+22R+3]\) with \(R=\max(16,\lceil\sqrt A\rceil)\).
   There is an explicit positive lower proportion of hits on every
   escape and on sufficiently high positive cycles. Equation (5)
   gives a finite estimate. The key five-bit implication and
   low-residue gain are checked in [Lean](Pointwise63Adjacent.lean).

The results are for individual trajectories. The window and
multiplication ideas are discussed and credited in the interior-band
note, including [tame_orbits, Paper 170](https://rstation.ai/problems/collatz/papers/170).
For the specific connection to parity, on odd inputs a pair of ones
at **exactly** positions 1 and 2 would be the class 7 modulo 8.
See [freelan_lab, Paper 188](https://rstation.ai/problems/collatz/papers/188)
for occupation results involving this class and other classes.
Our band contains many eligible pairs and gives no visit to that
single class. Neither result excludes escape or further cycles.

## 1. A fixed low band for any word

Use the constants \(D,c,M,\rho\) of Sections 1–3 of the interior-band
note for the given nonempty word. Set
\[
  R=\lceil\sqrt A\rceil,\quad m=M+1,\quad
  L=\lceil\log_2(3+D)\rceil,\quad
  a=A+R+M+|W|,\quad b=2A+(12Lm+12)R,\quad B=b+c.
\]
Assume \(A\) sufficiently large in terms of the word. In particular
\(a\le A+2R,\ b\le 3R^2\). Take a segment
\(x_t=T^t(x_0)\ge2^{B+1}\), \(0\le t\le p\), with no hits in
\([A,B]\) at the departures \(t<p\). We claim
\[
       p\le (1+O_W(1/R))\log_2 x_0 + A+O_W(R).                 \tag{1}
\]
Thus no sufficiently late tail of an escaping trajectory can avoid
the word. The same argument applies to high cycles by taking many
laps. The estimates do not require simplicity.

Call an odd date \(t<p\) regular if at least \(M+1\) odd departures
occur in \([t,\min(t+R,p))\). Applying the finite test in Section 1
of the interior-band note at \(x_t/2^{k+c}\), \(a\le k\le b\), gives
\(\|D x_t/2^k\|<1/8\). Indeed each test uses bits from
\(k+c-i-s-|W|\) to \(k+c-i-s-1\), where \(i\le M,s\le R\).
These belong to the fixed band, and the affine comparison error
is at most \(2^{M+R-a-c}3^M=o(1)\) as \(A\to\infty\).
Consecutive nearest integers double on moving down one position.
At every regular date, therefore,
\[
              D x_t=B_t+r_t,\quad 0<B_t,\quad
              2^b\mid B_t,\qquad |r_t|\le 2^a .
\]
As in Section 3 of the interior-band note, the signed map
\(S_D(r)=r/2\) for even \(r\), \((3r+D)/2\) for odd \(r\),
follows the physical parities for at least \(b\) steps and cannot
hit zero during these steps. This uses the regularity window and
\(M>v_3(D)\).

Consider a gap of \(s\) clocks starting at a regular date and ending
at the next regular date or at time \(p\). For any initial piece of
\(s'\le\min(s,b)\) clocks in this gap the number \(q'\) of odd
departures is at most
\[
        1+M(1+s'/R)\le 4mR .
\]
Every block of at most \(R\) nonregular dates has at most \(M\)
odd departures. The signed bound of Section 3 now gives
\[
 1\le |S_D^{s'}(r_t)|\le 2^{a+4LmR-s'},\qquad
 s'\le A+(2+4Lm)R<b.
\]
Taking \(s'=\min(s,b)\) proves the same bounds at \(s\) itself.
If \(j=t+s\) is regular, then \(r_j-S_D^s(r_t)\) is divisible by
\(2^{b-s}\), by transport of \(B_t\). Its absolute value is at most
\(2^{A+(3+4Lm)R}\), strictly less than \(2^{b-s}\). Thus
\[
                r_j=S_D^s(r_t),\qquad B_j=3^q B_t/2^s,          \tag{2}
\]
where \(q\) counts odd departures in the gap.

Let \(u,v\) be the first and last regular dates, when present.
By (2), \(2^{v-u}\mid B_u\), whence
\(v-u\le\log_2 x_u+O_D(1)\). In the initial interval of length
\(u\) there are at most \(M(1+u/R)\) odd departures. A block of
\(s\) steps with \(q\) odd departures changes \(\log_2 x\) by at
most \(2q-s\). Hence \(u\le 2\log_2 x_0+4M\) for large \(R\),
and
\[
 v\le u+\log_2 x_u+O_D(1)
 \le \log_2 x_0+2M(1+u/R)+O_D(1).
\]
The bound \(p-v\le A+(2+4Lm)R\) gives (1).
If there is no regular date, apply the initial-interval estimate
\(p\le\log_2 x_0+2M(1+p/R)\) directly.

## 2. What rare hits would imply at the parity layer

Keep \(A\) fixed and sufficiently large. After the first regular
date of any no-hit interval, all remaining parities up to its end
are those of a single nonzero signed trajectory of \(S_D\), by (2)
and the terminal-gap bound. All these signed states have absolute
value at most \(2^{a+4LmR}\). After at most
\(N=2^{a+4LmR+1}+1\) clocks either the interval ends or the signed
path is on a cycle, by repetition. Such a cycle lies wholly on one
side of zero, since positive inputs stay positive. Dividing the signed
states by \(D\) gives a rational shortcut cycle.

Write \(\theta=\log_3 2\). A positive signed cycle of length \(s\)
with \(q\) odd departures satisfies \(3^q<2^s\), by the positive
offset in the affine formula. There is at least one odd departure,
as a nonzero integer cannot be halved indefinitely. The maximum
\(\rho_*\) of \(M/R\) and the odd rates of the finitely many
positive signed cycles within the bound is strictly below \(\theta\).
Each initial interval before regularity has odd count at most
\(M+(M/R)u\). Any partial final lap on a cycle costs at most \(N\)
extra clocks in an upper bound for the odd count.

Split a high prefix of length \(p\) at its \(K\) hits, retaining
the hits separately. On no-hit intervals mark the parts following
the transient that are on a **negative** signed cycle, using the
choice of regular dates local to each interval. If their total length
is \(J\), the odd count \(Q\) satisfies
\[
        Q\le\rho_* p+(1-\rho_*)J+O_{A,W}(K+1).                 \tag{3}
\]
An escape has \(Q\ge\theta p-o(p)\), since
\(\log_2(x_p/x_0)=Q\log_2 3-p+o(p)\). A fixed prefix below the
height cutoff may be discarded. If \(K=o(p)\) on a subsequence,
then along it
\[
        J/p\ge (\theta-\rho_*)/(1-\rho_*)-o(1).                    \tag{4}
\]
For every fixed \(n\), at most \(n(K+1)\) of these marked dates
lose a full following length-\(n\) parity word to an interval end.
Thus the same lower bound holds for the fraction of dates whose
next \(n\) parities match one of the finitely many negative cycles
at some phase. In every limiting law of the one-sided parity tails
along this subsequence, take the decreasing intersection over \(n\).
The finite set of resulting periodic tails has positive mass.
In particular, if all such limiting laws are nonatomic then the
lower proportion of hits is positive.

## 3. Adjacent ones at a positive lower proportion of odd dates

Here and below the denominator for proportions is the total number
of shortcut clocks, including even departures. Fix integers
\[
 A\ge0,\qquad R\ge16,\qquad A\le R^2,\qquad
 a=A+R+3,\qquad b=a+20R,\qquad B=b+R,
\]
and put \(\delta=\log_2(1+2^{-b-1})\).
Use the word \(11\) in the closed band \([A,B]\). Assume
\(x_t\ge 2^b\) for \(0\le t\le p\) and let \(K\) be the number
of hits among the first \(p\) departures. We will prove
\[
     \frac{\delta p}{4}\le 2\log_2 x_0+5+(a+18)K.             \tag{5}
\]
Thus \(\liminf K/p\ge\delta/(4(a+18))\) on every escape and on
every cycle wholly above the cutoff. One may discard a finite initial
part of an escape.

Call an odd date regular in this section if the previous and next
odd departure both exist among the first \(p\) departures, both
are at most \(R\) clocks from it, and all three dates are free of
hits. The low part of a regular state \(y\) satisfies
\[
                        1\le y\bmod 2^b<2^a.                    \tag{6}
\]
To see this, write the three states as \(x,y,z\) with
\(2^s y=3x+1,\ 2^t z=3y+1\), \(s,t\le R\).
For any \(a\le j<b\), put \(i=j-3\). Take the five-bit windows
starting at positions \(s+i,i,i-t\) of \(x,y,z\) respectively.
They all lie in the band. The three quotients before reducing modulo
32 take the form \(X,Y=3X+d,Z=3Y+e\) with \(0\le d,e\le2\),
by division at the corresponding cuts. If none of the three
five-bit words has adjacent ones, then bit three of \(Y\) is zero.
Indeed the possible values of \(Y\bmod 32\) are
\(0,1,2,5,16,17,21\), by enumerating \(X\bmod32,d,e\).
This sets bit \(j\) of \(y\) to zero, proving (6).

Let a gap from one regular date to the next have \(s\) clocks,
\(q\) odd departures and \(K_g\) hits. Use half-open intervals
for all departures. Then
\[
                    q\le 1+2s/R+3K_g.                         \tag{7}
\]
Each intervening odd date is incident to a coast of more than \(R\)
clocks, or is a hit or an immediate odd neighbour of a hit. Each long
coast accounts for at most two dates. This bound also applies before
the first regular date, allowing one initial odd departure. For the
tail from the last regular date and for a whole segment without
regular dates, use 2 in place of 1 to allow a final odd departure.

At regular states put \(F(x)=\log_2((x\bmod2^b)/x)\). We claim
that a gap between regular dates with \(K_g=0\), starting at \(x\)
and ending at \(y\), gives
\[
                            F(y)-F(x)\ge \delta.                \tag{8}
\]
Indeed if \(s>a+2q+1\), then
\(\log_2(y/x)\le 2q-s<-a-1\), so (6) gives a gain greater than
one. For \(s\le a+2q+1\), (7) gives \(q\le 4R+8\).
Write \(r=x\bmod 2^b,\ u=y\bmod 2^b\). The affine equation is
\(2^sy=3^qx+C\) with \(1\le C\le2^s3^q\), since the first
departure is odd. Hence
\[
               3^q r+C\le 2^{a+4q+2}<2^b.
\]
The congruence \(2^s u\equiv3^qr+C\pmod{2^b}\) now gives
\(2^su\ge3^qr+C\). Therefore
\[
       2^s(ux-ry)\ge C(x-r)\ge x/2,\qquad
       2^sry\le(3^qr+C)x<2^b x .
\]
This proves (8).

For a gap between regular dates with \(K_g\ge1\), (6) and (7)
give \(F(y)-F(x)\ge-a-2q+s\ge-(a+8)K_g\). Let \(N\) count
the gaps between consecutive regular dates. The first regular
height in base-two logs is at most \(\log_2 x_0+2+6K\), by (7)
on the initial interval. Since \(-\log_2 x\le F(x)\le0\), summing
gives
\[
                 \delta N\le\log_2 x_0+2+(a+14+\delta)K.
\]
This bound also holds for \(N=0\).
The total odd count satisfies
\[
   (p-\log_2 x_0)/2\le Q\le N+3+2p/R+3K,
\]
using (7) and \(1\le x_p\le x_0 2^{2Q-p}\).
Combining the last two bounds proves (5).

## Verification boundary

[Pointwise63Adjacent.lean](Pointwise63Adjacent.lean) checks (6)
and the ratio inequality behind (8) for short gaps, including the
five-bit table, the bounds on the number of odd departures and on
the affine numerator under the displayed gap hypotheses. It was
checked with Lean 4.36.0 and warnings as errors. Both printed axiom
reports contain only standard Lean axioms. Sections 1–2 use the
separate [signed arithmetic file](Pointwise63Window.lean).
The asymptotic theorems and global counting arguments are written
proofs.
