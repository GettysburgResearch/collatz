# Smaller visitors with no clock bound

**PROPOSED, written proof.** The two results here apply to ordinary
positive sources and unrestricted visitor lengths. We use the shortcut
map T, \(\gamma=\log_2 3\), \(\kappa=\gamma-1\), and the inverse
instructions of [SHADOW](SHADOW.md). The height variable X tends to
infinity. Take x uniformly in the integers of
\([X,(1+c)X)\) with fixed \(0<c\le1\), subject to the conditions
in each result. In particular \(c=1/64\), X a power of two, samples
the narrow dyadic section of [PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/SHORT_BAND.md).

**Result A.** Fix a periodic binary word of multiplier greater than one.
Take x lifting the first n bits of its repetition. Write \(K=K_n\)
for their weight and \(M_n=3^K2^{-n}\). For n sufficiently large
depending on the word, let \(P_n(X)\) be the probability that
some positive \(z<x\) reaches \(T^n x\) with a **different final
departure parity**. There are limiting probabilities \(p_n\) with
\[
      \sum_n (M_n^2 p_n)^s<\infty\quad(s>1/2),\qquad
      M_n^2|P_n(X)-p_n|\ll_c X^{-1/500}
                  \quad(n\le (\log_2 X)/128).                    \tag{1}
\]
The sum starts after the fixed lower cutoff. In particular the
probability is \(o(M_n^{-2})\) as n grows in that range. For an
all-ones word it bounds the probability of the **first** meeting
with any smaller orbit being at date n, conditional on the initial
ascent. Meetings at earlier dates can be more common.

**Result B.** Now take any \(n\ge0,h\ge1\) and require
\[
                   2^n\mid x+1,\qquad 3^h\mid x-1 .
\]
Let \(P_{h,n}(X)\) be the probability that **at any date from 0
through n** some smaller positive orbit meets the path from x.
There are numbers \(W_h\), independent of n, with
\[
 \begin{split}
  P_{h,n}(X)&\le W_h+O_c(X^{-1/500})\qquad
                              (n+h\le(\log_2 X)/128),\\
  \sup_{H\ge0}\frac1N\sum_{h=H+1}^{H+N} W_h
                       &\ll 1/\log N\qquad(N\ge2).              \tag{2}
 \end{split}
\]
With the outside irrationality exponent input in
[PRECISIONS](PRECISIONS.md), the mean is at most
\(N^{-\kappa/(\gamma+\kappa)+o(1)}\). In particular, along a
set of h of density one the limiting probability tends to zero uniformly
over n, taking \(X\to\infty\) first for each n. For growing n at
finite X the stated range in (2) applies. Requiring either divisibility to be
exact costs at most a bounded factor by relative sizes of the input
classes. The bound compares to **all** smaller positive integers,
without imposing either congruence on them.

## 1. A quantitative passage to ternary classes

For a word u, write \(F_u(y)=M_u y+\beta_u\) for the prescribed
affine branch, with \(M_u=3^K2^{-n}\) for length n and weight K.
Its image on the ternary integers \(\mathbb Z_3\) is one class
modulo \(3^K\). Membership is precisely legality of all inverse
instructions, since every doubling is allowed and each O reads
one trit. At a positive integer terminal, a legal inverse gives
a positive integer start following the given branch. Likewise
the parity word specifies one input class modulo \(2^n\).
Haar probability on the trits means uniformity in every finite
ternary quotient.

For A put \(h=0\). For both results, let
\(Z=1+3^h U\) with U Haar on the trits. Consider the event
\[
       F_u(Z)\in F_v(\mathbb Z_3)
          \quad\text{for some word v with } M_v>M_u .           \tag{3}
\]
For A impose the different last parity on v, for B use every v.
Let p be its Haar probability. The event in B at the **last** date
suffices, since any earlier physical meeting can be extended by a
common suffix. We claim
\[
       M_u^2 |P(X)-p|\ll_c X^{-1/500}
                \qquad (n+h\le(\log_2 X)/128).                 \tag{4}
\]
We only use \(M_u\ge1\). Equal multipliers cannot add a smaller
visitor here. For B equality forces the same number of ones and
dates, hence the identical all-ones word. For A the signed argument
in SHADOW shows that a smaller physical visitor must use strictly
more than K odd departures at all sufficiently large n.

Put \(L=\lfloor(\log_2 X)/2\rfloor\) and
\(\sigma=(1+\sqrt3)/(2\sqrt2)<1\). Restrict first to
visitor length at most L. For unequal multipliers their separation
is at least \(2^{-L}\), and \(0\le\beta_u,\beta_v\le(3/2)^L\)
by comparison with the all-ones word. As \(X>3^L\), the sign
of the multiplier difference decides exactly which start is smaller.
The ternary test through length L depends at most on
\((x-1)/3^h\bmod3^L\). This coordinate runs through a progression
of stride \(2^n\), hence the error in probability is
\(O_c(2^n3^{h+L}/X)\).

For the infinite ternary tail, \(F_u(Z)\) is uniform in one class
modulo \(3^{K+h}\). At visitor length t and weight q, membership
costs at most \(3^{K+h-q}\). The sum of \(3^{-q}\) over words of
length t with \(M_v\ge1\) is bounded by
\[
              \sum_{|v|=t}3^{-q} M_v^{3/2}=\sigma^t .
\]
Thus the discarded ternary probability is \(O(3^{K+h}\sigma^L)\).

For the ordinary tail we give the last-exit argument explicitly,
following [PR 231, Meeting §3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/meeting/MEETING.md).
The terminal \(y=F_u(x)\) ranges injectively in a progression of
**odd** stride \(3^{K+h}\). Discard y that do not go strictly below
X within L steps. Since \(X\le y\le3(3/2)^n X\), survival forces
the multiplier over the L following steps to be
\(\gg(2/3)^n\). Indeed the multiplicative correction along states
at least X is at most \(\exp(L/(3X))\). Over all binary classes
modulo \(2^L\) the mean square root of the multiplier is exactly
\(\sigma^L\). The discarded proportion is at most
\[
           O_c((3/2)^{n/2}\sigma^L+2^{n+L}3^h/X)
\]
by Markov's inequality and the progression remainder.

If a remaining y has a smaller visitor but no allowed visitor of
length at most L, use the last state \(w<x\) on a visiting path.
The suffix still has the correct last parity in A. The state w is
odd and \(Tw\in[X,4X]\) stays at least X for the next \(L-1\)
steps. The same square-root estimate on an ordinary interval gives
\(O(X\sigma^L+2^L)\) possible w, using injectivity of T on odds.
One w supplies at most L retained terminals. After its earliest such
terminal, the orbit falls below X within L steps, while the entire
suffix after w must stay at least X. Thus the cost is
\[
                 O_c(L2^n3^h(\sigma^L+2^L/X)).
\]
This reasoning does not assume a time bound for reaching y, or for
convergence. Combining all errors and using
\(M_u^2\le(3/2)^{2n}\) proves (4). For the slowest exponential term
\[
          \tfrac12\log_2\sigma+(\gamma+2\kappa)/128
                      <-0.0034.
\]
All constants above can be enlarged for bounded X for which the
sampling set is nonempty.

## 2. Summing the different last edges

For a uniform trit input U define
\[
        D(U)=\sup_{v:\ U\in F_v(\mathbb Z_3)} M_v .
\]
For \(t\ge1\),
\[
                      \Pr(D(U)>t)\le t^{-2}.                    \tag{5}
\]
Stop reverse words on their first strict crossing of t. These
reverse prefixes are disjoint in the bit process with independent
probabilities \(3/4\) for an odd bit. Each such probability equals
\(3^{-q}M_v^2\), while the trit class costs \(3^{-q}\).
A union bound gives (5), as in
[PR 229, Max tail](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/measure/MAX_TAIL.md).
We need no lower tail asymptotic.

In A the signed departure from \(-a_n\) in SHADOW applies through
K odd inversions also for a trit input. Before that cut the inverse
word has gain at most a constant depending on the fixed cycle, since
its signed magnitude \(d\asymp2^t3^{-j}\) is at least one after
j odd inversions and t instructions. Take n large enough that
\(M_n\) exceeds this constant. At the cut the point reached is
\[
                      2^{t-n}(Z+a)-d .
\]
This is Haar, since \(h=0\), multiplication by a power of two is a
trit unit, and both rational constants are ternary integers.
The remaining reverse path needs gain greater than \(2^{t-n}\).
By (5) its cost is at most
\[
                 2^{2(n-t)}\ll M_n^{-2}d^{-2}.
\]
Every signed starting numerator Dd determines its first path into
the cycle, hence the terminal phase and K, and contributes at most
a bounded number of times as n varies. Sum over those numerators,
using subadditivity of the power s for \(1/2<s\le1\).
This proves the series in (1) for these s, and larger s follow by
boundedness. Formula (4) completes A.

## 3. One list for the whole ascent

In B strip all matching final odd departures in (3), until the
different edge at date i, or date zero. The gain ratio is unchanged.
Use (3) of PRECISIONS, with Z in place of x. At the cut after i odd
inversions the value is \(b+2^E 3^h U\). Fewer odd inversions
cannot give a higher multiplier than the native all-ones word.
Through h further odd inversions the positive companion starting
at b is legal, and the test at \(1,-1\) from PRECISIONS rules out
a strictly higher multiplier. At that second cut we obtain
\[
          p+2^{E+L'} U,\qquad S^h p=b,\qquad
          A=2^{E+L'}/3^h\ge1 ,
\]
where \(L'\) is the length between cuts. Here p denotes the positive
odd companion, not the probability in (4). The slope inequality is
again the comparison at \(1,-1\). A remaining path requires gain
strictly above A. For each possible cut, (5) bounds the probability
by \(A^{-2}\).

For a fixed p and h, b is determined. Its octave gives E, then
\(d=2^{E+1}-b\) is known, so first arrival from \(-d\) determines
i and the entire signed word. The empty exception is \(b=d=1\).
Finally p has a unique forward word to b using h odd steps and
ending odd. Thus each p is charged at most once, even when n
is unbounded. Call p eligible at h if its b admits this signed
description for any i. Define
\[
   W_h=4\sum_{p\ge1\ {\rm odd}} p^{-2} 2^{-2C_h(p)}
                  {\bf1}_{p\ {\rm eligible\ at}\ h}.
\]
The identity \(p2^{C_h(p)}=2^{L'}b/3^h<2A\) shows that this
majorizes the probability in (3).

For each p split into levels \(r\le C_h(p)<r+1\), \(r\ge0\)
integral. Equations (8) and (9) and the counting proof of
PRECISIONS give at most \(O((r+1)N/\log N)\) eligible dates per
N-window on that level. Indeed only the monotone correction bound
\(R=r+1\) enters those estimates, and it occurs at most linearly.
With the irrationality exponent input the bound is
\((r+1)N^{\gamma/(\gamma+\kappa)+o(1)}\), uniformly in p and r.
Summation against \(4p^{-2}2^{-2r}\), followed by (4), proves (2).

These estimates describe a difficulty for descent by small visitors
during an initial climb. The source varies through physical lifts.
They give no lower bound on the duration of a full orbit from one
fixed source once the specified climb ends.
