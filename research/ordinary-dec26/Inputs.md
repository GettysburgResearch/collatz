# Keeping the clock in the ternary estimate

**Explore · PROPOSED.** Here are internal arguments for both analytic
inputs in [Terminal §2](Terminal.md). The first uses [Phases §§2–5](Phases.md),
including the bounds on two good intervals. The second is the pair
argument of [PR 258, Probes §3][probes] for equal initial counts.
Both estimates are already in the literature identified in Terminal.
This supplies an alternative dependency path for Terminal, Digits
and Pairs. It gives no assertion for a specified exceptional start.

## 1. A stopped character

Use fair independent bits, in outermost-first order, stopped at the
r-th one. Equivalently use independent gaps with
$\Pr(G_i=g)=2^{-g}$ for $g\ge1$, and set
$$
        S_r=\sum_{i\le r}G_i,\qquad
        Y_r=\sum_{i=1}^r 3^{i-1}2^{-S_i}.
$$
For dyadic y write $e_r(y)=\exp(2\pi i [y]_{3^r}/3^r)$ using
the residue of y. We need
$$
 \sup_{3\nmid k}\sum_v
   \left|\mathbb E[\mathbf1_{S_r=v}e_r(kY_r)]\right|
       \ll \exp[-c(\log(2+r))^{3/2}].                           \tag{1}
$$
The sum is the supremum of the absolute expectation with an
arbitrary weight $h(S_r)$ of modulus at most one.

Use the pure ternary proof of Phases with $p=1/2$, $S=r$.
Read $m=\lfloor ar\rfloor$ pairs for a fixed
$\tfrac12\log_2 3<a<1$. The event $q_m\ge r$ costs
$O(e^{-c r})$ by Hoeffding. On the complement no pair has yet
reached the stopping grade. Given the pair counts, the choices
of order in mixed pairs affect neither the remaining grade
$r'=r-q_m$ nor the clock already spent, which is $2m$.
The remaining test is exactly
$$
       h(2m+S_{r'}) e_{r'}(k2^{-2m}Y_{r'})
$$
on independent new bits, apart from the prefix character.
The numerator is still a unit. Thus Phases (2) holds with the
same cosine factors, its last factor bounded by the supremum
in (1) at $r'$, and the exceptional cost just stated.
The bounds on the product without the tail in Phases §§3–4
depend only on pair counts and phases before the cut. They give
$O(\exp[-c\sqrt{\log r}])$. Except with exponentially small
probability $r'$ lies between $\eta r$ and $(1-\eta)r$ for fixed
$\eta>0$. The induction of Phases §5 now proves (1).
Discarding the early stopping event **before** swapping letters
is important for the clock test.

## 2. From the character to the joint variation estimate

Let $P$ denote the joint probabilities of $(S_n,Y_n\bmod 3^n)$,
and let U average over the three lifts of each trit residue
modulo $3^{n-1}$ at fixed clock. We claim
$$
                  \|(1-U)P\|_1\ll_A n^{-A}                     \tag{2}
$$
for all A, the norm summing both variables.

Put $r=\lfloor n/10\rfloor$, $l=n-r$, $M=3^n$.
Keep only prefixes with $1.7n\le S_l\le 2n$ and
$Y_l\le n^{2A+4}$ over the reals. The discarded mass is
$O_A(n^{-A-2})$ by exponential concentration of the negative
binomial clock and the uniform half moment of $Y_l$. For the
latter dominate by the full positive series, whose square root
has finite mean by geometric summation as in Smoothing §4.
Also discard total clocks above $4n$, of exponentially small mass.
Either discard costs at most twice its mass in (2).

Write $a_s(z)$ for the retained prefix mass at clock s and
residue z modulo M, before the total clock cut. Then
$$
                \max_z a_s(z)\ll n^{2A+4}/M.                    \tag{3}
$$
Indeed the prefix words at fixed s and grade l each have
probability $2^{-s}$ and distinct integer numerators $2^sY_l$
by Boundary §2. At z these lie in a single residue class modulo M
in an interval of length $2^s n^{2A+4}$. Here $2^s\ge M$.

Use transforms with unnormalized sums on the residue group.
At total clock t and primitive k the transform of the retained
measure is
$$
 \sum_s \widehat a_s(k)
        \mathbb E[\mathbf1_{S_r=t-s}e_r(k2^{-s}Y_r)],
$$
by concatenation. For nonprimitive k the operator $1-U$ gives
zero. For each s the square sum of $\widehat a_s$ over k is
$M\sum_z a_s(z)^2\ll n^{2A+4}$ by (3).
Bound the other factor uniformly by (1), apply the triangle
inequality in the square sum norm, and sum over the $O(n)$
choices each of s and t. The result is smaller than any fixed
inverse power of n. This bounds the desired sum norm, since at
each clock the sum of absolute masses is at most the square
sum norm of the transform by Cauchy–Schwarz and Parseval.
This proves (2), including the exact clock.

## 3. Equal-count meeting for a shift

Use the shortcut $T(x)=(3^e x+e)/2$ at parity e, with fresh
low binary digits understood by finite uniform lifting.
For completeness we give the argument from [Probes][probes],
following Leen as cited in [Translations](Translations.md).
For launches differing by h let A be their first meeting at equal
time and odd count. We need
$$
          \Pr(A>n)\ll\sqrt{(1+\log(1+|h|))/n}.                  \tag{4}
$$

Order the arms by odd count, with gap j, and write $Y=3^j X+D$
for the higher and lower states. D is an integer known from the
past. Each state separately has fresh uniform low bits because
its unread suffix has odd coefficient. Before a tie, for next
parities u,v of X,Y the update is
$$
 j'=j+v-u,\qquad D'=(3^vD+v-3^{j'}u)/2 .
$$
At positive gap a change occurs exactly for odd D and its sign
is fair then. The expected wait for a move is at most
$c_j=2+v_2(3^j-1)$ since r successive agreements require
$(3^j-1)X+D=0\bmod 2^r$. By factoring powers of nine,
$\sum_{j<M}c_j=O(M)$ with j starting at one. The moving gap
is simple symmetric walk, with expected visits to j from g
before hitting zero equal to $2\min(g,j)$ by gambler's ruin.
Stopping also at $M=\lceil\sqrt n\rceil$ thus gives expected
time $O(gM)$ until a boundary and probability $g/M$ of the top
for $g<M$. The time to the first tie, truncated at n, has
expectation $O(g\sqrt n)$, trivially also for $g\ge M$.

Put $z=D/3^j$, $\chi=(1+\sqrt3)/(2\sqrt2)<1$ and choose
$\chi<\rho<1$. Up to a tie the update
$z'=3^u z/2+v/(2\cdot3^{j'})-u/2$ gives
$$
 \mathbb E[\rho^{j'}\sqrt{|z'|}\mid\text{past}]
      \le (\chi/\rho)\rho^j\sqrt{|z|}+\rho^{j-1}.
$$
The expected sum of additive terms is bounded by
$\sum_{j\ge1}2j c_j\rho^{j-1}<\infty$. Stop at the first tie,
first truncating and then using Fatou. The expected square root
of the tie displacement is at most $\rho^g\sqrt{|z_0|}+O(1)$.

From a tie with absolute displacement d the next tie therefore
has expected square root at most $\chi\sqrt d+C$. For even d
the next displacement is $d/2$ or $3d/2$ with equal probabilities.
For odd d the first step gives gap one with normalized displacement
at most $d/2+1/6$ by the two choices of parity. Thus the expected
number of tie transitions to reach a fixed bounded interval is
$O(1+\sqrt d)$ by summing a unit negative drift outside it.
Within it there is uniformly positive probability of absorption
in a bounded number of moves. For even d choose common evens.
For odd d choose the lesser state even, giving gap one with
offset $(3d+1)/2$. Take common evens until the offset is odd,
then take the lower-count arm odd to return to a tie with
displacement at most $(3d-1)/4$. Iterate to zero. Repeating
bounded trials on returns has bounded expected cost in tie
transitions, since the square root after the bounded trial has
bounded expectation by the same recurrence. Each transition has
expected duration truncated at n of $O(\sqrt n)$ by the gap-one
bound. Conditioning on each tie gives expected remaining duration
truncated at n of $O((1+\sqrt d)\sqrt n)$.

Finally start with a burn-in of $k=O(1+\log(1+|h|))$ steps.
Write each state as $3^q W/2^k+d_i$ for the same original
uniform launch W and its own odd count q. Initially the corrections
are zero and h. Each updates to $(3^e d_i+e)/2$, so
$\mathbb E\sqrt{|d_i|}\le\chi^k\sqrt{|h|}+O(1)=O(1)$ choosing
the constant in k large enough. The expected count gap is
$O(\sqrt k)$ by the two marginal binomials. The normalized
displacement at the cut is bounded by $|d_1|+|d_2|$ by
cancellation. First go to a tie if necessary and then use the
tie bounds. For $k\le n$ this bounds the expected time truncated
at n by $k+O((1+\sqrt k)\sqrt n)$. Divide by n, using the
trivial bound when $k>n$, to obtain (4).

[probes]: https://github.com/GettysburgResearch/collatz/blob/f06ded6be2b64010ec554a5057154bbed834d8fb/research/stream-rank-20261222/historywork/PROBES.md
