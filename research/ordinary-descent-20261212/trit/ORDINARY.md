# Slow terminating integers in short intervals and progressions

**Proposed written results.** We use the shortcut map
\(T(2j)=j,\ T(2j+1)=3j+2\) and natural logarithms. Write
\(\tau(x)\) for the first date at 1, and write
\[
 a_* = 1/\theta_*,\quad
 D(a)=a\log 2-\log3,\quad f(a)=a\log a-(a-1)\log(a-1)-\log3 .
\]
For \(a>a_*\) both D and f are positive and \(f\le D\),
with equality at 2. Our input is the proposed uniform
multiplicity theorem [MULTIPLICITY](MULTIPLICITY.md),
together with the elementary [STEERING](STEERING.md).
The outside transfer for slow points in
[CONSEQUENCES §3](CONSEQUENCES.md) is not used.

**Theorem.** Fix \(a>a_*\), a positive relative length
\(\delta\), a positive modulus d and a residue u modulo d.
For every \(\epsilon>0\) and all sufficiently large real X
there are at least
\[
                    X^{f(a)/D(a)-\epsilon}                     \tag{1}
\]
different positive integers
\[
              X\le x < (1+\delta) X,\qquad x\equiv u\bmod d,
\]
all reaching 1 for the first time at the **same** shortcut
date and with the **same** number of odd departures up to
that date. These two integers are respectively
\[
              \frac{a\log X}{D(a)}+O(1),\qquad
              \frac{\log X}{D(a)}+O(1).                        \tag{2}
\]
In particular any prescribed ratio of stopping time to
logarithmic size strictly between \(1/\log2\) and
\(1/(\log2-\theta_*\log3)\simeq41.67765\) occurs as a
limit with an explicit positive lower exponent. This is a
lower bound on the abundance of terminating examples. It
does not assert that (1) is optimal.

## 1. Uniformity in a positive integer target

We first prove a statement with exact grade n and clock L.
Let \(\delta_0>0\) and d be fixed. For every \(\epsilon>0\),
for all sufficiently large n and \(L/n\) sufficiently close
to a, for every positive odd y prime to three, and every
odd u, there are at least \(\exp(n(f(a)-\epsilon))\)
distinct positive odd x satisfying
\[
 \begin{gathered}
     T^L x=y,\quad Q_L(x)=n,\quad x\equiv u\bmod d,\\
        1-\delta_0 < x/(y\,2^L/3^n)<1.                        \tag{3}
 \end{gathered}
\]
Here \(Q_L\) counts odd departures. No first-hit restriction
is imposed in (3).

Choose a small open interval about a with closure contained
in \((a_*,\infty)\), on which \(f>f(a)-\epsilon/4\).
Take a large fixed block size N so for **each** of
\(s=N,N+1\) and every integer clock h in this interval times s,
every unit admits at least
\(\exp(s(f(a)-\epsilon/2))\) distinct s-gap words of
clock h ending at a unit. This is the exact-clock lower
bound of MULTIPLICITY, uniformly on compact subintervals.
For uniformity one may use a slightly smaller fixed lower
budget in its §2, leaving a fixed positive margin for the
last two gaps, and use the stated padding with the actual
clock. Alternatively cover a smaller closed interval by
finitely many such neighborhoods. Choose N large enough
that rounding either way inside a smaller interval always
stays within the original one.

All the resulting blocks have real expansion \(2^h/3^s\)
bounded below by some \(R>1\). As maps of positive real
inputs their form is
\[
                      v\longmapsto (2^h/3^s)(v-C_w),
       \qquad C_w=\sum_{j=1}^s 3^{j-1}2^{-(g_1+\cdots+g_j)}>0 .
\]
Reserve at the end a block of q gaps of a single fixed clock
H from STEERING with the given d. Bound the offsets \(C_w\)
in all these finitely many block types, including the reserved
one, by a common constant C. In any concatenation of regular
blocks and then that final block, the combined offset is at
most \(C/(1-R^{-1})\), since each successive offset is
discounted by the previous expansions.

At the start take one gap g in \([G+1,G+6]\) keeping a
unit, which is possible by the order of 2 modulo nine.
Choose G so large that
\[
                 2^{-G}\big(1+3 C/(1-R^{-1})\big)<\delta_0 .
\]
Then the combined offset including this first gap is
strictly between 0 and \(\delta_0 y\), uniformly for \(y\ge1\).

Write \(n-1-q\) as a sum of N and \(N+1\), possible for all
large n. Allocate total clock \(L-g-H\) to these regular
blocks proportionally to their gap counts, rounding each
up or down so the sum is exact. The bounded reserved costs
and the choice of N keep the resulting ratios in the
permitted interval. Use the entire list of choices at each
step. The final block enforces the residue u, regardless of
the current unit. All arrivals are positive odd integers,
and the inverse gaps are exactly the forward odd-to-odd
valuations. Consequently distinct choices of regular words
give distinct x, since the first n forward valuations at x
determine the whole word in reverse order. Their count is
at least \(\exp((n-1-q)(f(a)-\epsilon/2))\), which proves
(3) for large n (one can assume \(\epsilon<f(a)\)).

## 2. The clock and the real interval

First take odd u and apply (3) with \(y=5\). Every resulting
x first visits 5 after L steps. Indeed 5 is not periodic,
since it goes to 1 in four shortcut steps and stays in
the standard cycle thereafter. Nor can the path have hit
1 earlier. Thus \(\tau(x)=L+4\) and the number of odd
departures to 1 is \(n+1\).

Choose \(0<\alpha<\beta<\log(1+\delta)\) and then
\(0<\delta_0<1-e^{-\alpha}\). For every X large we can choose
\[
      n=\lfloor\log X/D(a)\rfloor+O(1),\quad L=an+O(1),
      \qquad \alpha < \log 5+L\log2-n\log3-\log X < \beta .     \tag{4}
\]
Indeed a fixed finite initial segment of the irrational
rotation by \(\log_2 3\) is a sufficiently fine net on the
circle. Vary n over that many consecutive choices and choose
the integer L. The bounded distance of L from \(an\)
follows by substitution. Now (3) implies the claimed
interval. Taking a sufficiently small exponent error there
gives (1).

Finally, for arbitrary u choose a positive representative
\(2^j u'\) with \(u'\) odd. Use the odd case at \(X/2^j\)
with residue \(u'\bmod d\) and multiply the answers by \(2^j\).
This preserves the required congruence, adds j initial even
steps, and shifts the two asymptotic formulas by bounded
amounts. This completes the proof.
