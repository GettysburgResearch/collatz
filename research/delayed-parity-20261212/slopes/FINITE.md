# A single high part for exponentially many low inputs

**PROPOSED.** This finite regime has simpler dependencies than
[the full scaling profile](TRANSLATED.md). The separation estimate
uses only the parity bijection, an elementary binomial bound and
ordinary integer arithmetic. Simultaneous agreement for fast
successes uses the mixed-family merger estimate below.

Let \(T(2x)=x,\ T(2x+1)=3x+2\), let \(Q_j\) count odd departures,
and fix an integer \(h\ge1000\). Put \(m=10h,\ H=2^m\).
Use one uniform **integer** z in \([H,2H)\), and for every integer
\(1\le x\le 2^{h/5000}\) take
\[
                X_x=2^h z+x .
\]
At each start read the first time the orbit reaches a value at most H
and the integer there, through date \(9h\), recording a miss if needed.
Use the start \(X_1\) as the reference. The following hold simultaneously.

1. Except on a set of probability at most
   \(16h\exp(-h/12000)\), every start has a recorded hit, and
   **every offset with \(T^h x>2\)** has both a later first date
   and a different first integer from the reference.
2. For \(0\le r\le h/10\) integral, except on a set of probability
   \(O((1+r)/\sqrt h)\) and the error in 1, **every offset reaching
   1 within r steps** has both the same first date and the same first
   integer as the reference. The implied constant is independent of
   the number of offsets.

Thus \(r=o(\sqrt h)\) gives vanishing error in both directions.
There is a gap for starts that terminate slowly. The event used for
part 1 has a trivial upper bound when the displayed error exceeds 1.

## 1. Separation on the return to the original high octave

The first h steps all stay above H until at least date h. At h
the state is
\[
                U_x=3^{q_x}z+c_x,\qquad
       q_x=Q_h(x),\qquad 1\le c_x=T^h x\le3^{q_x}x .
\]
For each x, the next \(8h\) bits are exactly fair, since \(3^{q_x}\)
is odd, the z interval has length \(2^{10h}\), and the parity map is
a bijection on complete binary periods. At all times \(1\le t\le8h\)
and all offsets simultaneously require
\[
                    |Q_t(U_x)-t/2|\le 3h/100 .                     \tag{1}
\]
Hoeffding's inequality and a union bound give failure probability
at most
\[
       16h \exp[(\log2/5000-9/40000)h]\le16h\exp(-h/12000).
\]

Write \(\gamma=\log_2 3,\ \mu=1-\gamma/2\), and
\(W_t=T^t U_x\). Up to and including first entry, for \(t\le8h\)
\[
 W_t=z\,3^{q_x+Q_t(U_x)}2^{-t}(1+\varepsilon_{x,t}),
 \qquad
             0\le\varepsilon_{x,t}\le2^{-9h}.                      \tag{2}
\]
Indeed the logarithm of the extra factor is
\[
  \log(1+c_x/(3^{q_x}z))+
                 \sum_{0\le j<t,\ W_j\ {\rm odd}}\log(1+1/(3W_j))
           \ \le\ (2^{h/5000}+8h/3)2^{-10h} .
\]
For \(h\ge1000\) twice this bound is at most \(2^{-9h}\),
which suffices by the elementary exponential bound near zero.
If the path had no hit through \(8h\) after h, (1) and (2) would give
\[
 \log_2 W_{8h}< m+2+\gamma(1.03h)-8\mu h < m ,
\]
using \(\gamma<1.586\), a contradiction. At first entry the state
lies in \((H/2,H]\), by halving.

If \(T^h x>2\), every step to this date has input at least three.
At each odd departure \(2Tn\le(10/3)n\) and
\((10/3)^4<2^7\). Consequently
\[
         q_x\ge \frac47(h-\log_2 x),\qquad
         q_x-q_1>0.069h,\qquad q_1=\lceil h/2\rceil .
\]
At any \(t\le8h\) that is no later than both first-entry dates
measured from h, the grade difference including the q values
exceeds \(0.009h\) by (1), also at zero. By (2) the state for x
is then more than twice the reference state. It cannot be the
one to enter first or at the same time.

If two of the first entries were numerically equal, (2) at their
respective times would give a ratio \(3^A2^B\) within \(2^{-9h}\)
of 1, where \(A\ge0\) after choosing the order and \(|B|\le8h\).
A nonunit difference is at least \(2^{-8h}\) by clearing the
denominator. Thus both exponents vanish and the dates coincide.
This excludes equality with the reference for every delayed offset.

## 2. Agreement on fast successes

If a start x reaches 1 within r steps then \(c_x\in\{1,2\}\) and
\(|q_x-h/2|\le r+1\) by subsequent alternation. All resulting arms
are contained in
\[
         3^i b+c,\qquad b=3^{\lfloor h/2\rfloor-r-2} z,\quad
             0\le i\le 2r+4,\qquad c\in\{1,2\}.
\]
The low bits of b are uniform through \(\lfloor h/2\rfloor\)
bits by oddness and complete periods. Apply
[PR222, MIXED_AFFINE_FAMILIES (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
at that date with center zero. The grade spread is \(O(1+r)\) and
the log total weight is \(O(\log(2+r))\). Thus the whole family joins
with failure probability \(O((1+r)/\sqrt h)\). Until then all these
arms exceed H by the halving bound, since
\(3^{\lfloor h/2\rfloor-r-2}>2^{h/2}\). A successful common state
therefore gives identical first-entry readings, with a recorded
entry ensured by part 1.

Part 1 alone deliberately detects **delay**, which includes
nontermination. Nothing in this estimate bounds how late a prescribed
positive integer can first enter the standard pair.
