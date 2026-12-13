# How far can a counted meeting lower an exponent?

**PROPOSED written argument.** Sections 1–2 are elementary. Sections
3–5 are **SOURCE-QUALIFIED** on the pair estimates specified below.
Use \(T(2n)=n,\ T(2n+1)=3n+2\), and count odd departures by \(q\).
Fix odd positive \(u\), put \(x_k=2^k u-1\), and write
\[
       z_s=2^s x_{k-s}=x_k+1-2^s,\qquad 0\le s<k.
\]
Call a meeting counted if both states and both odd counts agree at
the same raw time. A strict sibling on a lift starts below \(2^p x_k\)
and has a counted meeting with it. Its native time is the meeting
time minus p. These definitions include \(p=0\).

* At any native time with at most \(k/3\) even departures on \(x_k\),
  a strict sibling on **any** lift exists exactly when some \(z_s\)
  with \(s>0\) has met \(x_k\) in both clocks.
* On \(3^ku\equiv-5\bmod 2^h\), no such sibling exists through
  \(k+\lfloor h\log_2 3+\log_2(256/27)\rfloor\) for \(h\ge16,\ k\ge3h+9\).
* In every K-window of consecutive exponents, take
  \(t=\lfloor\log_2 K-\sqrt{\log_2 K}\rfloor\). For each fixed \(a>0\),
  the fraction with a counted meeting with **some** \(z_s\) for
  \(s\ge a\sqrt t\) by \(k+t\) tends to \(\operatorname{erfc}(a)\).
  The same limit holds for meeting **every** \(z_s\) with
  \(1\le s\le a\sqrt t\). Each successful s gives an ordinary merger
  with \(x_{k-s}<2^{-s}x_k\).
* In K consecutive entries of an exact delay slice
  \(\nu_2(3^ku+5)=h\) with \(t/h^2\to\lambda>0\), the fraction
  merging simultaneously with \(z_s\) for \(3\le s\le A\sqrt h\)
  by \(k+h+t\) tends to \(\operatorname{erfc}(1/(2\sqrt\lambda))\)
  for every fixed \(A>0\). Including the two nearest exponents
  changes this to \(\operatorname{erfc}(1/\sqrt\lambda)\).
  The first assertion here also uses the Subspace Theorem.
  Even for **every** \(1\le s\le ch\), \(c>0\) fixed, the lower
  limit is at least \(\operatorname{erfc}((1+c)/\sqrt\lambda)>0\).

Here \(\operatorname{erfc}(a)=2\pi^{-1/2}\int_a^\infty e^{-v^2}\,dv\).
The claims concern actual ordinary input windows. They leave an
individual exceptional exponent and unrestricted unequal-clock
visitors open.

## 1. Removing all alternative earlier siblings

Take a meeting at native time \(A\ge k\), extending along a common
tail to k if necessary. Put \(J=A-q_A(x_k)\). We first recall
the crossing argument of
[PR 227, Theorems 1–2](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_b/LINEAR_CLOCK_OFFSET_WITNESSES.md)
in a form allowing an even endpoint. Reverse the winning path
from the common state, recording each predecessor y at reverse
clock E after i odd inverses. Write \(Q=q_A(x_k)\). The shadow
\[
             y-2^{E-A}3^{Q-i}x_k
\]
starts nonnegative and ends negative. It doubles at each even
inverse and changes by \(d\mapsto(2d-1)/3\) at an odd inverse.
At its first negative value it is dyadic and in \([-1/3,0)\), so
\(E<A\). Thus \(v=2^{A-E}y=3^r x_k-d\), \(r=Q-i\ge0\), has
integer \(d\ge1\) and reaches the common state in A steps with
\(Q-r\) odd departures. A meeting during the p leading halvings
alone is impossible since both paths would have only even steps.

Substitute \(-1\) and \(-D=-(3^r+d)\) respectively for \(x_k,v\)
along their prescribed words. Final states remain equal by the
equal changes in the two affine expressions. Through k these words
are genuine signed trajectories by congruence modulo \(2^k\). The
upper virtual arm stays at \(-1\) for k dates and finishes at least
\(-1\), since both real maps preserve that half-line. Write \(-B\)
for the lower signed site at k, b for its even count there. In
reverse, an even step multiplies a lower bound \(-M\) by two and an
odd step preserves that lower bound for \(M\ge1\). Hence
\[
                  B\le 2^{J+r-b}.
\]
If the lower signed arm has avoided \(-1\) through k, then
\[
           B\ge(14/15)D\,2^{(k-b)/2-b}.
\]
Indeed odd magnitudes \(m\ge7\) expand by at least \(\sqrt2\).
The pair \(5,7\) expands by exactly 2. A final unpaired 5 costs
a factor \(7/(5\sqrt2)\), and magnitude 3 occurs at most once,
costing \(4/(3\sqrt2)\). As \(b\le J+r\), we get
\((14/15)D\le2^{(3J+3r-k)/2}\). For \(k\ge3J\) this contradicts
\((14/15)(3^r+1)>2^{3r/2}\) (check \(r=0,1\), then use \(9/8>15/14\)).

Thus \(B=1\), and reversing these first k genuine steps gives
\(3^r<D\le2^b\). Put \(s=b-r\), so \(1\le s\le J\). At k the
ordinary v is at \(3^{k-s}u-1\), precisely the state of \(z_s\).
The latter has r more odd departures than v. Consequently \(z_s\)
is the desired counted sibling at A. Conversely such a \(z_s\)
works already at \(p=0\). This also rules out any earlier meeting
through k since then \(J=0\).

## 2. The extra cost at a delayed exponent

For \(h\ge4\) let \(3^ku=-5+2^h m\). Use the signed rational
pilots, with parity taken modulo 2,
\[
 B_s=-1-5/3^s,\quad C_s=T^h B_s,\quad q_s=q_h(B_s),\quad
 g_s=h-3+s-q_s.
\]
The first h dates after the crest of \(z_s\) follow this word.
At date \(k+h\) its state is \(C_s+3^{q_s-s}m\) and the deficit
against \(x_k\) is \(g_s\). Indeed \(B_0=-6\) reaches \(-1\) at
date 4 with one odd departure and stays there, so \(C_0=-1\),
\(q_0=h-3\). These are the pilots of
[PR 228, delayed witnesses](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/sibling/DELAYED_MERSENNE_WITNESSES.md).

For \(s=1,2\), \(C_s=0\) and \(g_s=h-3\). For even \(s\ge4\),
\(T^2B_s=T^2B_{s-1}\) with one extra odd move, so both \(C,g\)
equal the preceding pair. For odd \(s\ge3\) the first odd date is
\(p=\nu_2(3^s+5)\ge3\). If \(p\ge h\) then \(g_s\ge h\).
Otherwise positivity of later affine additions gives
\[
 3^{g_s}C_s\ge(3/2)^h\,3^{s-3}(B_s+2^p/3)
                 \ge(3/2)^h\,256/27 .                         \tag{1}
\]
For the last inequality use \(p=5\) at \(s=3\), then \(s\ge5\).
All \(g_s\) for \(s>0\) are positive.

Suppose a meeting occurs by \(k+h+j\). For \(k\ge3(3+j)\)
Section 1 reduces it to some \(z_s\). Necessarily \(j\ge g_s\).
Write the upper continuation as
\(F(x)=3^a2^{-j}(x+P)\), a its odd count. Each odd date i contributes
\(2^i/3^{q_i+1}\) to P, so \(0\le P<2^j\). Its partner has odd
count \(a+g_s\). Cancel the common m-term at equality to obtain
\(P-1=3^{g_s}(C_s+P')\) with \(P'\ge0\). Therefore (1) requires
\(j>(\log_2 3-1)h+\log_2(256/27)\). The other cases require
\(j\ge h-3\). This proves the displayed exclusion for \(h\ge16\).

## 3. A finite formula for the window law

For the unrestricted case put \(h=0,\ C_s=-1,\ q_s=0,\ g_s=s\),
\(m=3^k u\). Otherwise take \(h\ge4\) as in Section 2 with m odd.
In the latter case the slice is nonempty when \(u\equiv1,3\bmod8\),
which we assume. Take any K consecutive entries, \(t\) as in the
opening statements or any \(t\to\infty\) with \(2^t=o(K)\).
Assume \(h=O(\sqrt t)\). At native date \(k+h+t\) let R be the
largest s among counted meetings with \(z_s\), including zero.
For integer \(1\le S=O(\sqrt t)\) and any nonempty
\(I\subseteq[1,S]\cap\mathbb Z\),
\[
\begin{aligned}
 \Pr(R\ge S)&=\operatorname{erfc}\left(
       {\min_{S\le s\le S+h}g_s\over\sqrt t}\right)+o(1),\\
 \Pr(\text{all }z_s,\ s\in I,\text{ meet }x_k)
     &=\operatorname{erfc}\left({\max_{s\in I}g_s\over\sqrt t}\right)+o(1).
\end{aligned}                                                     \tag{2}
\]
Here probability means fraction in the window. By Section 1 the
first line for \(S=1\) also gives the probability of **any** strict
sibling on any lift, discarding the first \(O(h+t)\) small exponents
if necessary. For \(S>1\) the height claim concerns the actual
exponent family.

To transfer to binary Haar measure use the order \(2^{d-2}\) of 3
modulo \(2^d\) for \(d\ge3\). Its powers occupy all lifts of 1 and
3 modulo 8. At \(h=0\), m cycles through exactly the two classes
\(u,3u\bmod8\) modulo \(2^t\). At \(h\ge4\), the exponents form
one class modulo \(2^{h-1}\) and m cycles through all odd residues
modulo \(2^t\), by lifting \(2^hm-5\bmod 2^{h+t}\). This uses the
[PR 228 slice calculation](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/sibling/FORCING_AFTER_DELAY.md).
Success through t further steps is determined by these bits, since
at equal counts the affine slopes agree. The window error is
\(O(2^t/K)\).

For arms through index N choose \(0\le a<3^N\) with
\(2^h a\equiv5\bmod3^N\) if \(h>0\), and \(a=0\) at \(h=0\).
Put \(m=a+3^N X\). The actual states at the observation date are
\[
             3^{N+q_s-s}X+c_s,\quad c_s=C_s+3^{q_s-s}a .
\]
The intercepts are integers by substitution of any actual member
with \(k>N\). They have \(O(N+h+1)\) bits. The slope exponents
are the odd counts up to the common constant \(k-N\). Condition on
the first three bits of X and run three steps. We then have one
fresh Haar tail and the same representation with grades changed by
at most three. This handles either conditioning on m.

## 4. Why minima and maxima suffice

We use the following pair facts from PR 231. Order two grades with
gap d and express the upper state as \(3^d\) times the lower plus
integer c. Let \(U=|c|/3^d\), \(\tau\) the first zero gap and
\(\sigma\) the counted meeting. The lower state is Haar conditional
on any prefix, since its unread coefficient is odd.

1. [CLOCK (1)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md)
   gives \(\Pr(\tau\le n)=\operatorname{erfc}(d/\sqrt n)+o(1)\)
   uniformly in c for \(d=O(\sqrt n)\), including \(d=0\) trivially.
2. [RANGE (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
   bounds \(\Pr(\sigma>n)\) by
   \(O((1+d+\sqrt{\log(2+U)})/\sqrt n)\). For
   \(\Pr(\sigma-\tau>n)\) one can delete d.
3. [PAIR (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md)
   contracts the conditional expectation of \(\sqrt U\) by a fixed
   factor less than one with bounded additive cost, including
   reorderings. Signed grade differences are martingales with jumps
   bounded by one.

Here are the details applying the range method to **any** meeting
as well as simultaneous meetings. Discard
\(s>N=\lceil5\sqrt{t\log t}\rceil\). Indeed \(s>t+h\) cannot catch
up, and for any remaining discarded s the initial gap is at least
\(s-3\). Applied to that pair alone after the three prescribed bits,
the maximal Azuma bound gives probability at most
\(\exp(-(s-6)^2/(2t))\) of hitting zero. Their sum is \(o(1)\).
For the first line of (2), the minimum occurs by \(S+h\) since
\(g_s\ge s-3\) and \(g_S\le S+h-3\) when \(h>0\).

Use all retained candidate arms plus the native one. Observe them
after \(b=\lceil t^{2/3}\rceil\) dates including the three fixed bits.
Uniformly up to b all pairwise gaps have changed by
\(O(\sqrt b\log t)=o(\sqrt t)\) with probability \(1-o(1)\), by
Azuma and a union bound. At b every pair has \(U\le t^8\) with
probability \(1-o(1)\) by contraction from \(\log(2+U)=O(N)\)
and Markov. The expected number of distinct arms remaining is
\[
                    O(1+N^{3/2}/\sqrt b).
\]
Indeed sort by grade after the fixed bits, apply the second pair
bound to adjacent arms and telescope the initial gaps. A failed
adjacent meeting contributes at most one to the count beyond one.

Choose a bounded number of boundary arms at b, depending only on
the exposed bits. With probability \(1-o(1)\), every surviving arm
that touches any such boundary in grade subsequently fuses with it
within \(w=\lceil t^{11/12}\rceil\) dates of first contact. This
uses the bound on \(\sigma-\tau\) **from date b**, summing over
survivors. The cost on the good event at b is
\[
         O((1+N^{3/2}/\sqrt b)\sqrt{\log t}/\sqrt w)=o(1).
\]
The Haar comparison can run beyond t. Only the original event
through t is transferred back to integers.

For simultaneous success choose the maximum and minimum grades at b.
Every intervening arm must touch a boundary by the first tie of
these extremes, since grade differences cannot skip zero. Therefore
a tie before \(t-w\) suffices up to \(o(1)\) error, while a tie by t
is necessary. Their gap at b is \(\max_{s\in I}g_s+o(\sqrt t)\)
with high probability. CLOCK gives the second line of (2).

For any success take the candidates \(S\le s\le N\). A single arm
of minimum initial gap D gives the lower bound in (2) by CLOCK and
the \(\sigma-\tau\) estimate (initial \(\log(2+U)=O(N)\)).
If \(D=o(\sqrt t)\) this suffices. On any subsequence where
\(D/\sqrt t\) is bounded below by a positive constant, with high
probability all candidates are still strictly below the native grade
through b. Choose the highest candidate at b. Before any candidate
can meet the native arm, that candidate must touch the chosen one
in grade or the chosen one must itself touch the native arm.
In the former case the chosen arm also meets the native one by
\(t+w\), up to the stated error. In either case the chosen arm
has a tie with the native grade by \(t+w\). Their gap at b is
\(D+o(\sqrt t)\). CLOCK gives the upper bound. This proves (2).

## 5. Many faster siblings on a delayed slice

At \(s=3\) the pilot reaches 1 at date 11 with three odd departures,
so \(g_3=\lfloor(h+5)/2\rfloor\) thereafter. To match this upper
bound to lower order for every \(3\le s\le A\sqrt h\), we show
that \(B_s\) clears its denominator in \(o(s^2)\) steps as
\(s\to\infty\).

Before the s-th odd departure, at any date the pilot is
\(n/3^d,\ d>0,\ 3\nmid n\). Initially \(n=-3^s-5\).
The numerator changes to \(n/2\) on an even step and
\((n+3^{d-1})/2\) on an odd step, with d decreasing by one only
in the latter case. Thus \(|n|\le2\cdot3^s\). Each wait through
the next odd departure costs \(O(s)\), so every fixed number of
departures is reached.

Fix a positive integer l. In any block starting with \(d\ge l\)
and ending just after its l-th odd departure, let the odd dates be
\(0\le p_1<\cdots<p_l=T-1\). Then
\[
           2^T\mid n+\sum_{i=1}^l 3^{d-i}2^{p_i}.                 \tag{3}
\]
For \(s\to\infty,\ d\to\infty\), we claim \(T\le2s\) eventually.
Suppose otherwise. Along a subsequence each successive difference
of odd dates is constant or tends to infinity. Combine the terms
separated by constant gaps. The sum becomes
\(\sum_j a_j3^{d-l}2^{P_j}\) with fixed positive integer
coefficients, and the successive \(P_j\) gaps diverge.

Use the rational S-adic Subspace Theorem with coordinate forms at
infinity and 3, and at 2 replace the first coordinate by the sum.
This is the standard form used in
[PR 231, Scales](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/climbs/SCALES.md)
and follows from [Evertse–Ferretti](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=5).
On the integer vector with first coordinate n and remaining entries
the combined terms, the product of the absolute values of the forms
is \(O_l(|n|2^{-T})\) with constant depending also on the fixed gaps.
Indeed the other entries are fixed multiples of S-units. This is
exponentially small in s, while the height is at most \(2^{O_l(s)}\).
Removing a common gcd cannot increase this product. The theorem gives
a fixed nontrivial rational linear relation on an infinite subsequence.
Clearing denominators, the n-coefficient must vanish by reduction
modulo \(3^{d-l}\). The remaining powers of two with diverging gaps
are linearly independent in this fixed-relation sense, by the
largest term. This contradiction proves the claim.

Group the odd departures into blocks of l, leaving the final
\(O_l(1)\) departures where d is bounded (the subsequence claim
provides a fixed cutoff for each l). This costs at most
\(2s^2/l+O_l(s)\) dates. Let l tend to infinity. By Section 2
the pilot has crossed to positive values by its s-th odd departure
for \(s\ge3\). Its positive integer size there is at most \(2\cdot3^s\).
During the remaining r dates it must take at least
\((r-1-s\log_2 3)/2\) odd steps, since each can at most double a
positive integer and evens halve it. Hence uniformly on the stated
range \(g_s\le h/2+o(h)\) (bounded s cost only a constant). Together
with \(g_3\) and \(g_1=g_2=h-3\), formula (2) proves the opening
claims. The bound for \(s\le ch\) uses only \(g_s\le h+s\).
