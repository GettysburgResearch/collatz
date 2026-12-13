# Local Fourier norms forced by an ordinary component split

**PROPOSED written theorem, conditional on the specified repo inputs.**
Use \(T(2w)=w,\ T(2w+1)=3w+2\) on positive integers. Let f take
values zero and one, obey \(f(Tx)=f(x)\) above a fixed cutoff, and
have ordinary mean \(0<p<1\). Write \(e(t)=\exp(2\pi i t)\),
\(X=2^m\) for positive integral m and
\[
 \begin{split}
 F_X(t)&=\sum_{x\ge1} w(x/X)f(x)e(tx),\\
 D_X(t)&=\sum_{x\ge1} w(x/X)(f(x+1)-f(x))e(tx).
 \end{split}
\]
Here \(w=1_{[1,2)}\), or w is any fixed smooth compactly
supported function on \((0,\infty)\) equal to one on \([1,2]\).
For **every** fixed nonempty open arc J of the circle and **every**
fixed \(A>0\),
\[
 \boxed{\qquad
      \min\left(\int_J |F_X(t)|\,dt,\ \int_J |D_X(t)|\,dt\right)
                        \gg_{A,J,f,w} (\log X)^A .
       \qquad}                                                     \tag{1}
\]
This is a lower bound even for adjacent differences, which are
supported on \(O(X/\sqrt{\log X})\) integers in the band.

The written inputs are the local real-phase implication
[HOT (3)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/HOT.md),
the counted pair proof
[PAIR](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md),
and the joining and label laws in
[INDEPENDENCE §2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md)
and
[COALESCENCE](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md),
with their indicated inputs, including the Subspace Theorem.
In §7 we apply (1) to the frequency numerators of
[TRIT_RESIDUES](TRIT_RESIDUES.md) under that repo's ordinary
density results. No uniformity in A or in the size of J is claimed.

## 1. The filters

Given \(P>0\), choose a sufficiently large fixed K depending on P.
Choose fixed positive \(c_i\) with
\(c_{i+1}=1000c_i\) for \(1\le i<K\) and \(c_K<10^{-5}\).
We can decrease all these constants after fixing K. Put
\[
 h_i=\lfloor c_i m\rfloor,\qquad
 d_i=2^{h_i}u_i,\quad u_i\in\mathbb Z,\quad |u_i|\le2^{h_i},
 \qquad L(t)=\prod_{i=1}^K(e(-d_it)-1).
\]
We will prove
\[
                 \| L F_X\|_\infty\ll_{P,w,c_i} X m^{-P}           \tag{2}
\]
uniformly in the shifts. For sufficiently small \(c_K\), for each
large m **some** choice of the shifts satisfies
\[
            \int |(e(-t)-1)L(t)F_X(t)|^2\,dt\gg_{f,K,c_i}
                                                X/\sqrt m.          \tag{3}
\]
The two assertions have different roles. In (2) the filters remove
a union of possible resonances. In (3) the mixed difference must
survive all K filters together, even with one extra step of size one.
An estimate restricted to mean-zero f near a single frequency is
unnecessary.

## 2. Two groups of parity bits

Write \(Q_j\) for the number of ones in the first j chronological
bits of a word. For a word u of length r and grade \(a=Q_r\) put
\[
      I_u=\sum_{j<r} u_j 2^j3^{a-Q_{j+1}},\qquad
      W_{r,a}(s)=2^{-r}\sum_{u:Q_r=a} e(-sI_u/3^a).
\]
Then \(2^r T^r x=3^a x+I_u\) on its binary class. Every word
occurs on exactly one class modulo \(2^r\). Indeed each successive
unused bit of x toggles the next parity because its coefficient
after the preceding steps is odd. At a fixed grade the integers
\(I_u\) are distinct, already modulo \(2^r\). Also
\(0\le I_u/2^r<3^a\) by the sum.

Take \(r=\lfloor m/100\rfloor,\ q=20r,\ k=r+q\). Split the k
bits into \(uv\) of lengths r and q and grades a and b. All states
through date k are above the cutoff on the support of w, by the
halving bound. Set
\[
             M=3^{a+b},\quad Y=MX/2^k,\quad
                    I_{uv}=3^b I_u+2^r I_v.
\]
Keep only v with \(b\le .55q,\ I_v/2^q\le B=m^{2P+10}\).
The lost contribution to \(F_X/X\) is \(O_w(m^{-P-4})\).
In fact each complete binary class weighs \(O_w(2^{-k})\), the
upper grade tail is exponentially small and the intercept of a
fair word has uniformly bounded square-root moment. To check this,
each successive step multiplies the previous intercept by
\(3^{v_j}/2\) and adds \(v_j/2\). Use subadditivity of square root
and \((\sqrt{1/2}+\sqrt{3/2})/2<1\).

On the class uv change variables to \(y=T^k x\). This is a
bijection onto a progression \(2^k y\equiv I_{uv}\pmod M\) with
the corresponding range. In the weight replace \(x/X\) by \(y/Y\).
The change per word costs \(O_w(1)\) before normalization, since
the shift in y is \(I_{uv}/2^k<M\). For a box this only affects
endpoints, and for smooth w sum the derivative bound over
\(O_w(1+Y/M)\) terms. Expanding the progression by additive
characters now gives the following contribution to \(F_X(t)/X\)
at fixed a,b, up to total replacement error \(O_w(2^k/X)\)
over all pairs,
\[
 \sum_{\ell=0}^{M-1}
     W_{r,a}(t+\ell)\,
     W^{\rm kept}_{q,b}\big(2^r(t+\ell)/3^a\big)
     \left[\frac1Y\sum_{y\ge1} w(y/Y)f(y)
                  e\big((t+\ell)2^k y/M\big)\right].               \tag{4}
\]
The superscript restricts the word set with the old normalization.

The bracket has squared norm \(O_w(1)\) in \(\ell\) by
orthogonality and \(Y/M=X/2^k\ge1\). The middle factor has
squared norm at most
\[
             M 2^{-2q}2^q(1+B2^q/M)\le 1+B .
\]
Indeed a matching \(I_v\bmod M\) has at most \(1+B2^q/M\)
representatives by distinctness and the truncation. Also
\(M\le3^{r+.55q}<2^q\). Thus by Cauchy and the \(O(m^2)\)
choices of grades it suffices to bound all the first factors by
\(O(m^{-C})\), with \(C=2P+10\), wherever the filter is not
already negligible.

## 3. Removal of the resonances

If t is within \(2^{-4h_i}\) of any member of
\(2^{-h_i}\mathbb Z\) for some i, then
\(|L(t)|\ll_K 2^{-2h_i}\). This suffices by the trivial bound.
Suppose henceforth that none of these conditions holds. The same
exclusions hold for \(s=|t+\ell|>0\). On a fair word of length r
write
\[
                  Y_j=s2^j/3^{Q_j+1}.
\]
Call j active if \(\|Y_j\|_{\mathbb R/\mathbb Z}\ge1/10\).

**Necessity of activity.** With \(h=h_i\), if \(Q_{40h}\le22h\)
then some date in \([h,40h]\) is active. Otherwise the nearest
integers \(n_j\) there satisfy \(2n_j=3^{u_j}n_{j+1}\), because
the possible error is less than one. Thus
\[
  3^{Q_{40h}+1}n_{40h}2^{-40h}
                  =3^{Q_h+1}n_h2^{-h}.
\]
The left side differs from s by less than
\(3^{22h+1}2^{-40h}/10<2^{-4h}\), a contradiction.

**Probability cost per interval.** We detail the use of HOT (3)
because s can be arbitrarily close to an integer. For a deterministic
clock \(b_j\) starting at zero, moving by zero or one, regular in
that every increment over distance \(d\ge L_0\) is between
\(.45d\) and \(.55d\), test
\[
                       B_0\,2^{j+i}3^{-b_j}
\]
with any \(B_0>0\), at the threshold \(1/10\). The cited implication
has fixed \(A_0>1,\eta>0\). For \(M_0=A_0^l\), \(L_0\) large,
\(L_0\le M_0^{1/10}\), take a date interval I with margins
\(500M_0\) on both sides. Among any \(M_0\) consecutive integer
indices i, at most \(O(M_0^{1-\eta})\) have an active date in I
but fewer than \(M_0^{1/2}\) in its \(300M_0\) enlargement.
The bound is uniform in the multiplier.

For each h expose the tape to date \(a_0=\lfloor h/4\rfloor\),
then wait S more bits to see \(\lfloor h/8\rfloor\) new ones.
With superpolynomially small exceptional probability,
\[
                 |S-h/4|\le\sqrt h\log h .
\]
The maximum atom of S is \(O(h^{-1/2})\) by its negative
binomial law. The tape following this stopping date is
independent of S, and with failure probability \(O(m^{-C-2})\)
its first \(60h\) bits are regular with \(L_0=\lceil C_1\log m\rceil\)
for sufficiently large \(C_1\), by the binomial bound and a union
bound. One can extend the tape independently for this calculation.

Conditionally on the prefix through \(a_0\) and this latter tape
the multiplier on the fresh piece is exactly
\[
        B_0=s\,2^{a_0}3^{-Q_{a_0}-\lfloor h/8\rfloor-1},
                              \qquad i=S .
\]
Take \(I=[\lfloor h/3\rfloor,50h]\) in fresh coordinates and
\(M_0\) the largest \(A_0\)-power at most \(\sqrt h\).
On the displayed event for S, I contains the original dates
\([h,40h]\) and the enlarged interval lies within
\([a_0,62h]\) in original coordinates, for all large m. Both
the margins and the \(L_0\) condition hold. Cover the likely
range of S by \(O(\log h)\) intervals of \(M_0\) indices.
The conditional probability, given **only the prefix**, of some
activity in \([h,40h]\) but fewer than \(m^{1/8}\) active dates
in \([a_0,62h]\) is therefore
\[
                  O(h^{-\eta/2}\log h)+O(m^{-C-2}).
\]
Here \(m^{1/8}<M_0^{1/2}\) eventually for each fixed \(c_i\).

These last events use disjoint date intervals, with the conditional
bound uniform over all earlier bits. The probability that some
\(Q_{40h_i}>22h_i\) is exponentially small in m. Hence the probability
of fewer than \(m^{1/8}\) active dates on the whole tape is
\(O_{C,c_i}(m^{-C})\) by taking K large enough. The constant in
this last estimate can depend on the \(c_i\), and K need only
depend on C and the absolute exponent in HOT.

**Swaps.** Use disjoint pairs of bits starting at even j. Flag a
pair when \(\|Y_j\|\ge1/100\), known before reading the pair.
If consecutive pair starts are both unflagged, the nearest
integers satisfy \(4n_j=3^{u_j+u_{j+1}}n_{j+2}\), since
\(13/100<1\). The intermediate date is inactive too, since
\(3^{u_j}\) divides \(n_j\) and its propagated error is at
most \(2/100\). Thus the number of active dates is bounded by
three times the number of flags plus a bounded endpoint error.

At each flag the pair is mixed with conditional probability one half.
The probability of seeing at least H flags and fewer than \(H/4\)
mixed flags is exponentially small in H. For example, the product
of \(2^{-1_{\rm mixed}}/(3/4)\) over flagged pairs is a nonnegative
martingale of mean one. Now condition on the sum in each pair
and on any remaining bit. The flags are determined, the total
grade is fixed and the mixed orientations are independent.
At a mixed pair the two values of \(I_u/3^a\) differ by
\(2^j/3^{Q_j+1}\), with other pair contributions unchanged.
Averaging the phase therefore gives a factor of modulus at most
\(\cos(\pi/100)\) at every mixed flag. The probability bound
just proved gives
\[
                 |W_{r,a}(t+\ell)|\ll_{C,c_i}m^{-C}
\]
uniformly in a and \(\ell\). This finishes (2).

## 4. Comparing labels at grades separated by a square root

Use \(\gamma=\log_2 3,\ \mu=1-\gamma/2\). We need the
following consequence of COALESCENCE. For \(s\to\infty\) real,
v uniform in \([0,1)\), \(y=2^{s+v}\) and nonnegative integral
\(g/\sqrt s\to u<\infty\),
\[
 \mathbb E\big[(f(\lfloor y\rfloor)-p)
            (f(\lfloor3^g y\rfloor)-p)\big]
               \longrightarrow p(1-p)\operatorname{erfc}(\sqrt\mu\,u).
                                                                    \tag{5}
\]
We give the reduction because the inputs here need not be in
the same octave.

Take k a nearest integer to \(g/\mu\) and \(t=\lfloor v+\gamma k\rfloor\).
The angular comparison in COALESCENCE uses \(\lfloor y\rfloor\)
and \(\lfloor 3^k2^{-t} y\rfloor\). Its two limiting marks have
covariance \(p(1-p)\) times the probability of meeting, which is
\(\operatorname{erfc}(\mu^{3/2} u/\mu)\) by the reflection
principle for its variance rate \(1/(4\mu^3)\). To use this
comparison, take t actual steps on \(\lfloor3^g y\rfloor\).
This preserves the mark since \(t=O(\sqrt s)\). With probability
tending to one its new grade \(g+Q_t\) is within \(s^{1/3}\)
of k and its intercept is at most \(s^2\). Indeed there are
only two possible t, and for each the integer input has law
dominated by a constant times a uniform interval law on a length
comparable with \(3^g2^s\). Its residues modulo \(2^t\) have
bounded density relative to uniform. The binomial and intercept
estimates of §2 apply. We also used \(g+t/2=k+O(1)\).

Put \(k_0=\max(0,k-\lceil s^{1/3}\rceil-1)\) and, for each
possible t, \(z=\lfloor 3^{k_0}2^{-t}y\rfloor\).
Then both the new state and the angular comparison integer
belong to the same list
\[
                3^j z+c,\qquad 0\le j\le 2s^{1/3}+4,\qquad
                      |c|\le \exp(C_2 s^{1/3})
\]
for a fixed sufficiently large \(C_2\). This includes the
effect of the original rounding since the slope
\(3^{Q_t}2^{-t}\) is bounded on the good event by
\(\exp(O(1+s^{1/3}))\). The integer z is of size
\(2^{s-O(1+s^{1/3})}\) and its law, for each fixed choice of t
before selection, is dominated by a constant times a uniform
interval law of comparable length. Apply the simultaneous
family estimate used in INDEPENDENCE §2, (8), with grade
spread and log total residual weight \(O(1+s^{1/3})\).
All members of this list have a common mark except with
probability \(O((1+s^{1/3})/\sqrt s)=o(1)\). Concretely the
joining test uses \(\lfloor s/4\rfloor\) low bits and all the
states stay above the cutoff for that time. This argument
allows the grade and t to be selected from the actual input.
It proves (5). Convergence to the formula with \(u=g/\sqrt s\)
is uniform for this ratio in any fixed compact set by taking
subsequences.

## 5. A cube of starts with one distinguished grade

Work with the m free low bits in \([X,2X)\).
Use two choices, zero and one, for the bit at position zero.
At each window of positions \([h_i,2h_i)\) draw two independent
uniform strings. Fill all remaining positions with shared fair
bits. All draws here are independent. A corner \(\sigma\)
selects the bit and one string per window. Thus there are
\(R=2^{K+1}\) indexed corners \(x_\sigma\). Distinguish the
corner * with low bit one and the first string at every
window. Let \(H=2h_K,\ q_\sigma=Q_H(x_\sigma)\).

For every fixed \(B_1>0\) we claim that with probability
\(\gg_{B_1,K,c_i} m^{-1/2}\) over the first H bits and their
alternatives,
\[
    q_*-q_\sigma\ge B_1\sqrt m \quad(\sigma\ne *),\qquad
            |q_\sigma-H/2|\le D_1\sqrt m \quad(\text{all }\sigma)
                                                                    \tag{6}
\]
for a fixed \(D_1\). We first explain the cost of the bit at zero.

**One adjacent pair.** After the first step the arms are
\(w,3w+2\) with counts 0 and 1. Use the same fresh higher
bits for both. Until the count gap hits zero, at successive
mismatches it is a simple symmetric walk. At a positive gap j
the conditional expected holding time including the mismatch
is at most \(2+v_2(3^j-1)\le4+v_2(j)\). These statements are
from PAIR §1 and hold uniformly in the entrance offset.
The remaining raw bits may always be prolonged independently.

For any fixed \(B_2>0\) we can achieve a gap \(\ge B_2\sqrt m\)
at date \(h_1\) with probability \(\gg_{B_2,c_1} m^{-1/2}\),
keeping both counts centered within \(O_{B_2,c_1}(\sqrt m)\).
Here are details when \(c_1\) is very small. Set
\(l=\lfloor\epsilon\sqrt m\rfloor\) with \(\epsilon>0\)
sufficiently small. First stop the walk at 0 or l. Starting
from 1, the probability of the upper exit is \(1/l\), and the
expected physical duration is \(O(l)\), as in PAIR §1. Thus
the upper exit by \(h_1/4\) has probability at least \(1/(2l)\)
for large m by choosing \(\epsilon^2\ll c_1\) sufficiently small.
We may require both counts centered within \(\sqrt m\) at that
exit while retaining probability at least \(1/(4l)\). Indeed
their centered increments are martingale differences of modulus
\(1/2\), so at the stopped time, also truncated at \(h_1/4\),
the centered second moments are \(O(1+l)\), including the
initial deterministic step. The extra loss is \(O(l/m)\).

Next, from each level \(jl\) for \(1\le j<J_0\), try to exit
\(((j-1)l,(j+1)l)\) at the upper end within \(C_3 l^2\) dates.
Each try succeeds with conditional probability at least \(1/4\)
for a fixed absolute \(C_3\) and all sufficiently large m.
The upper exit alone has probability \(1/2\), and the expected
duration is \(O(l^2)\) because the expected visits per interior level
are at most \(2l\) by gambler's ruin, and the holding bounds
sum to \(O(l+\log(2J_0 l))\) over each such interval by counting
multiples of powers of two. Take \(J_0=\lceil(B_2+6)/\epsilon\rceil\),
decreasing \(\epsilon\) first so that \(J_0 C_3 l^2\le h_1/3\)
eventually. This is possible since \(J_0\epsilon^2\to0\)
as \(\epsilon\downarrow0\).

After all upper exits there is conditional probability at least
one half that the signed gap loses at most \(4\sqrt m\)
through date \(h_1\), by the martingale maximal inequality
for the difference of the counts. Each individual centered
count over all dates following the first upper exit is within
\(D_2\sqrt m\) of its value there except with conditional
probability \(O(D_2^{-2})\), without conditioning on later
successes. Choose \(D_2\) so large that this loses less than
half the fixed probability \((1/4)^{J_0-1}/2\) for the
remaining events. This proves the adjacent-pair assertion.

**Later windows.** At each date block with fresh uniform raw
bits every one of the current prefixes has marginally fair
parity bits on that block, conditionally on all previous
choices. This follows from the odd coefficient of the
unused bits. Take a fixed D so large that in each shared
gap between windows, and on the second string in each window,
all the marginal counts are within \(D\sqrt m\) of their
centers with conditional probability at least one half by
a union bound over at most R arms.

On the first string in each window require the distinguished
increment to be at least \(L_1\sqrt m\) above center, and
all increments using that string to be centered within
\((L_1+1)\sqrt m\). This has conditional probability bounded
below by a positive constant for a sufficiently large fixed
\(L_1\). In fact the marginal count in window i has the
\({\rm Bin}(h_i,1/2)\) law. The probability of the distinguished
tail has a positive limiting value, and the sum of all excluded
tails is less than half that limit for large \(L_1\) by the
normal tail ratio and the central limit theorem. There are
only finitely many fixed \(c_i>0\). Independence of the two
strings gives the simultaneous condition with the second
string. Correlations among prefixes using a common string
cause no loss in this argument.

At a first-string window the distinguished arm loses at most
\(\sqrt m\) in comparison to another first-string arm and gains
at least \((L_1-D)\sqrt m\) over a second-string arm.
Each shared gap costs at most \(2D\sqrt m\). Choose both
\(B_2\) and \(L_1-D\) greater than \(B_1+K+2KD+1\).
Every other corner differs at the initial bit or selects a
second string somewhere. Multiplying the conditional probability
bounds proves (6), including the asserted bounded centered counts.

## 6. Energy and localization

Given the low bits in (6), use
\(Z=2^{m-H}\) and a common free integer \(z\in[Z,2Z)\)
for the upper bits. Each state after H steps equals
\[
                         3^{q_\sigma}z+c_\sigma,\qquad
                             0\le c_\sigma<3^{q_\sigma}.
\]
Indeed the intercept on a low residue is nonnegative, and
subtracting \(2^H\) from that residue gives a strictly negative
integer whose H-step image remains strictly negative. We may
read f at these states. The halving bound protects the cutoff.

First take \(\zeta\) log-uniform on \([Z,2Z)\) and
\(z=\lfloor\zeta\rfloor\). Compare each state to
\(\lfloor 3^{q_\sigma}\zeta\rfloor\).
The chance the two marks differ is
\[
                        O\left(\sqrt{(1+H)/m}\right)                \tag{7}
\]
with absolute implied constant. To see this, dominate by the
uniform law for \(\zeta\) up to a constant. At a fixed
fractional part the offset between the two integer states
is fixed of modulus at most \(3^{q_\sigma}\). The common
coefficient of z is odd. Apply the counted pair bound
[TRIT_RESIDUES (6)](TRIT_RESIDUES.md#4-the-probability-estimate)
on its first \(\lfloor m/2\rfloor\) bits. These bits are
uniform by the length of the z interval. The states remain
above the cutoff through the test and equality of states
suffices for equality of marks.

Let \(f_\sigma=f(x_\sigma)\) and \(V=p(1-p)>0\).
For \(\sigma\ne *\), apply (5) to the ideal pair with
\(s=m-H+\gamma q_\sigma\), \(g=q_*-q_\sigma\).
Then \(m/2\le s\le2m\) and \(B_1/\sqrt2\le g/\sqrt s\le 4D_1\).
Choose \(B_1\) large depending on V and R, then \(c_K\)
sufficiently small depending on V and R in (7), before using
(6). For all sufficiently large m, uniformly in the selected
low bits,
\[
       |\mathbb E[(f_*-p)(f_\sigma-p)]|\le V/(4R)\quad(\sigma\ne *),
          \qquad \mathbb E[(f_*-p)^2]\ge 3V/4 .
\]
The latter also follows directly for the ideal mark from its
ordinary mean by partial summation. The order of choices works
because the upper limit \(4D_1\) need only be fixed when taking
the final convergence in (5).

Let M be the mixed difference of the corner marks, with sign
positive at * and alternating over every changed coordinate.
The signs sum to zero. The preceding estimates give
\(\mathbb E[M(f_*-p)]\ge V/2\), so \(\mathbb E |M|^2\ge V^2/4\).
Domination by the uniform law for \(\zeta\) gives the same
lower bound up to an absolute constant with z uniform.
Averaging the low bits using (6) gives
\(\mathbb E |M|^2\gg 1/\sqrt m\) on the original cube.

Use the low-zero corner with all first strings as base x.
Each other corner is obtained by adding a subset of the
displacements \(1,d_1,\ldots,d_K\), where \(u_i\) is the
second string's integer minus the first string's integer.
In particular w is identically one on all corners. The joint
law of x and the \(u_i\) is dominated by \(2^K\) times the
product of a uniform even x in \([X,2X)\) and independent
uniform \(u_i\) in \([-2^{h_i},2^{h_i})\). Indeed given x,
each difference is uniform on a translated interval of
length \(2^{h_i}\). Some deterministic choice of shifts thus
gives sum of squares \(\gg X/\sqrt m\) over even bases for
the mixed difference of the sequence \(w(x/X)f(x)\) extended
by zero. Parseval for the sum over all integer bases proves (3).

Now \((e(-t)-1)F_X-D_X\) is uniformly bounded by the total
variation of w. By (2), (3) and
\(\|G\|_2^2\le\|G\|_\infty\|G\|_1\), taking \(P=A+2\)
gives \(\int |D_X|\gg m^A\) on the full circle.

For the local conclusion choose a large **fixed** b.
The coefficients of \(D_X\) are supported in at most
\(O(2^b/\sqrt b)\) residue classes modulo \(2^b\) for all
large m. Indeed the adjacent pair through b steps has
the same mark on every class of counted fusion, by PAIR
and the periodicity argument of TRIT_RESIDUES §5. This
argument also gives the support size stated after (1)
by taking \(b=\lfloor m/2\rfloor\).
Choose the fixed b so the allowed classes number
\(r<|J|2^b-2\). For any t the array \(D_X(t+j/2^b)\)
is a sum of r exponentials in j with distinct bases
\(e(a/2^b)\). Any r consecutive entries determine all entries,
by the Vandermonde determinant. There are only finitely many
possibilities for the starting index modulo \(2^b\), so
\[
             |D_X(t)|\ll_J
                  \sum_{\substack{0\le j<2^b\\ t+j/2^b\in J}}
                                   |D_X(t+j/2^b)|.
\]
Integrating and absorbing the fixed \(2^b\) proves (1) for
\(D_X\). The bounded difference with \((e(-t)-1)F_X\)
proves the other assertion.

## 7. The balanced trit numerators

Use \(S_{n,j}\) of [TRIT_RESIDUES (1)](TRIT_RESIDUES.md)
with \(b=1,\ a_d=1_{3^d>2^n}\). Set \(N=2^n,\ M=3^j\)
and put a complex measure on the circle at the **actual
numerator residues**,
\[
            \lambda_{n,j}=\sum_{\ell\bmod M}
                              S_{n,j}(\ell)\delta_{N\ell/M}.
\]
Take \(n,j\to\infty\) along any sequence with \(N/M\to1\).
Such sequences exist by irrationality of \(\log_2 3\).
For every fixed \(r\in\mathbb Z\),
\[
 \begin{split}
 \widehat\lambda_{n,j}(r)
     &=\sum_{\ell\bmod M} e(-rN\ell/M)S_{n,j}(\ell)\\
     &=\sum_{x\in\mathbb Z} h(x-rN/M)
            \left(1_{A_n(x+1)>1}-1_{A_n(x)>1}\right)\\
     &\longrightarrow E^*(r+1)-E^*(r)=:d_r.                        \tag{8}
 \end{split}
\]
Indeed use TRIT_RESIDUES (5) and \(Q_n(x-rN/M)=Q_n(x)\)
in the ring with powers of three in the denominator. The
Schwartz kernel h there equals \(1_{x=0}\) at integer x.
The limit follows by dominated convergence, and the coefficients
are bounded uniformly even in r. Thus the distributions converge
to \(\lambda=\sum_r d_r e(rt)\). On negative integers
\(E^*\) is identically one, at zero it vanishes, and on
positive integers it is the escape indicator E. In particular
\(d_{-1}=-1\) and \(d_r=0\) for \(r<-1\).

Suppose some positive integer escapes. Using the ordinary means
and positivity for components recorded in
[INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md)
and its sources, E then has mean strictly between zero and one.
Indeed the basin of one and the escaping component each contain
the predecessor set of a ternary unit. The union of escaping
components has an ordinary mean by the same inputs. For smooth
w as in (1) write \(K_X(t)=\sum_{r\ge1}w(r/X)e(rt)\). For
every J and A as above this gives
\[
      \lim_{\substack{n,j\to\infty\\2^n/3^j\to1}}
            \int_J |K_X*\lambda_{n,j}|
                 =\int_J |K_X*\lambda|\gg_{A,J,w,E}(\log X)^A .     \tag{9}
\]
Here X is held fixed in the limit, then taken large. The same
local lower bound holds for radial values at radius \(e^{-1/X}\)
of the analytic series \(\sum_{r\ge0} d_r z^r\).
In fact convolve its radial values with the kernel having
coefficients \(w(r/X)e^{r/X}\), which yields \(K_X*\lambda\).
This kernel and \(K_X\) have bounded \(L^1\) norms and decay
as \(O_{w,L}(X(1+X\|t\|)^{-L})\) for every fixed L by
summation by parts. Apply (9) on a smaller arc with closure
in J. The part from outside J contributes \(o(1)\) since
the radial values have modulus \(O(X)\).

In particular under this escape hypothesis,
\[
         \lim_{\substack{n,j\to\infty\\2^n/3^j\to1}}
                 \sum_{\ell:\,N\ell/M\in J}|S_{n,j}(\ell)|
                                     =+\infty                       \tag{10}
\]
on every such arc, with membership taken modulo one. Otherwise
a bounded subsequence on J makes \(\lambda\) a finite measure
there by testing smooth functions compactly supported in J.
Multiply by a smooth cutoff in J equal to one near the closure
of a smaller arc. Convolving this measure with \(K_X\) has
bounded \(L^1\) norm, while the complementary distribution
contributes \(o(1)\) on the smaller arc by rapid decay there
of the kernel and its first two derivatives. The latter
test suffices since \(|d_r|\le1\). This contradicts (9).

If no positive integer escapes, the limit in (8) instead
gives \(\lambda=-e(-t)\), so the left side of (9) is zero.
A polylogarithmic upper bound for (9) on just one arc would
consequently rule out escape, conditional on the same repo
inputs. With \(f=1_{\{\text{ever reaches one}\}}\) directly
in (1), a corresponding upper bound for the ordinary
polynomials would rule out both escape and additional cycles.
Obtaining either upper bound for the indicated actual labels
remains **OPEN**. In particular (10) is compatible with the
vanishing sums of squares in TRIT_RESIDUES. The localization
argument gives no rate for simultaneous growth of X and n.

[LocalNorms.lean](LocalNorms.lean) checks finite phase and
carry calculations. [check_local_norms.py](check_local_norms.py)
tests the two-group expansion, filter, cube and numerator
identities at small sizes. All asymptotic statements and cited
inputs here are written arguments.
