# Uniform landing after discarding a sublinear number of trits

**Explore · PROPOSED · source-qualified.** This gives a pointwise
result for short portions of the powers-of-two cycle at large
ternary conductor, complementary to the mean-square result of
[Angular](Angular.md). It uses a separate binary comparison
and allows arbitrary dependence between the two residues in
the hypothesis below.

For positive rational x of odd denominator, use the shortcut
$T(x)=(3^e x+e)/2$ with $e=x\bmod2$. Strip any initial twos, then
take d odd returns, ending on an odd value. Denote this by
$A_d(x)$, using **the rational itself** as argument in this
note. Write $[v]_r\in[1,3^r]$ for the canonical representative
and $U_r$ for units mod $3^r$. Use total variation distance.

## 1. Two marginal tests suffice

Let $d=m+h$, $m\to\infty$, $1\le h=o(m)$, $Q=3^d$,
$D=3^m$. Take $p\in[1,Q]$ a random trit unit.
Take any deterministic $r=r_d$ with
$h+\log m=o(r)$ and $r=o(m)$. Assume

* $p\bmod D$ approaches uniform on $U_m$ in total variation,
* $p\bmod 2^r$ approaches uniform on the binary grid in total
  variation.

Then for any fixed $C>0$,
$$
 \Pr\left\{ A_d(p/Q+j)=A_m([2^{-2h}p]_m/D)
                          \quad(0\le j\le m^C,\ j\in\mathbb Z)
       \right\}\longrightarrow1.                                \tag{L1}
$$
Thus the resulting integer has the fixed law $\pi_*$ of
[Rotation §1](Rotation.md) up to vanishing total variation,
even when the offset is chosen after p. This last identification
uses Rotation §2. For (L1) itself we use only the binary
[Pair estimate (2)][pair]. We also give a sharper way of using
(L1) for one offset in §3.

## 2. A simultaneous estimate

Start from a uniform binary stream X. Take *all* arms
$3^a X+c$ with initial grade a, $0\le a\le b$ and
$|c|\le e^b$, a and c integers. After n common bits, except
with probability
$$
                           O((b+1)/\sqrt n),                      \tag{L2}
$$
all the states and grades agree. Only the n low bits are
needed to certify this equality for every lift. This is the
finite-label cost argument of [Window §2][window], adapted to
signed intercepts. Here are details.

At date u, after grade q including the initial grade, write a
state as $3^q X/2^u+B$. Equal labels mean equal $(q,B)$.
At a fixed q, the residuals B of distinct labels have spacing
at least one, since the difference is an integer on the
observed binary cylinder. Discard duplicate labels. Let M be
the sum of $1+\sqrt{|B|}$ over the remaining labels. A single
arm has fair next parity e conditional on the revealed prefix.
Its next residual is $(3^e B+e)/2$, so the expected square root
of its magnitude is at most
$\chi\sqrt{|B|}+1$ with $\chi=(1+\sqrt3)/(2\sqrt2)<1$.
For large $|B|$ the expected cost is bounded by a fixed
$\rho<1$ times its prior cost. For bounded residuals use
spacing and the $b+u+1$ possible grades. Hence
$$
              \mathbb E M_{u+1}\le \rho\,\mathbb E M_u+
                                              O(b+u+1).
$$
Since $M_0=e^{O(b+1)}$, after $u=\lceil C_0(b+1)\rceil$
bits the expectation is $O(b+1)$ for a sufficiently large
constant $C_0$. Assume $u\le n/2$, else (L2) is trivial.

Sort by grade. Two neighbors of grades q and $q+g$ satisfy
$Y=3^g Z+c'$ with $c'=B_Y-3^g B_Z\in\mathbb Z$. Indeed on
the cylinder the two affine expressions in the unread bits
have integral intercepts. Apply [Pair (2)][pair] with fresh
binary input Z, whose slope is odd. Conditional nonmerger
probability is bounded by
$$
           O((1+g+\sqrt{|B_Z|}+\sqrt{|B_Y|})/\sqrt n).
$$
Sum over neighbors. The grade gaps add to at most $u+b$, so
taking expectations proves (L2).

## 3. Removing the first h odd returns

Take $w=\lceil (\log m)^4\rceil$, $l=\min(r,8h+w)$.
The first l binary digits of $p/Q$ have the assumed
near-uniform law since Q is odd. Consequently in any
statement about these digits we can use the fair law, then
add the binary total variation error just once.

For an offset j let $t_j$ be the elapsed time to the odd state
after h odd departures, counting all initial halvings. Thus
$t_j+1$ is the time of the $(h+1)$-st odd departure counted
from one. Uniformly over all offsets together we have
$$
        \max_j |t_j-2h|=O_{\Pr}(\sqrt h+w),\qquad
        \Pr(\max_j t_j<l)\to1.                                  \tag{L3}
$$
If $h\le 2w$, apply a binomial tail at l and union bound over j.
Here $l\gg\log m$, $l\ge 8h$ eventually and $l=O(w)$.
If $h>2w$, apply (L2) with $b=O_C(\log m)$ to see that all
offsets have the same grade and state at w except with
probability $O_C(1/\log m)$. There are still odd departures
left before the stopping time. For the single unshifted arm
on fair bits, the time plus one has mean $2(h+1)$ and
variance $2(h+1)$ as a sum of independent geometric gaps.
This proves (L3), using only the available digits.

Write the resulting odd state as $v_j/D$, with $v_j$ integral.
For every one of these offsets,
$$
        v_j\equiv 2^{-t_j}p\bmod D,\qquad
        \max_j\log(1+v_j/D)=O_{\Pr}(\log m).                      \tag{L4}
$$
For the first assertion expand the shortcut through grade h.
In the numerator each addition on an odd step contributes a
multiple of Q before division by $3^h$. For the second, at
every date through l the affine image of $1+m^C$ using the
parities of the corresponding arm dominates its real value.
Its expected square root on fair bits is $O(1+m^{C/2})$ by
the same contraction used in §2. A union bound over the
polynomially many arms and dates and Markov's inequality
suffice. This comparison uses only binary events to control
a real variable.

Fix any $\epsilon>0$. By (L3)–(L4), outside probability
$\epsilon$ for m large, the times lie in $[2h-W,2h+W]$
and $v_j/D\le m^K$ with $W=\lceil K(\sqrt h+w)\rceil$
for a sufficiently large fixed K. Put
$$
         X=[2^{-2h-W}p]_m/D.
$$
Then $v_j/D=2^{2h+W-t_j}X+c_j$ with an ordinary integer
$c_j$ of magnitude at most $m^K+2^{2W}$. The reference in
(L1) has the same form with exponent W. **All** possibilities
for an exponent $0\le i\le 2W$ and such a signed intercept c
can be advanced i steps from $2^iX+c$ to
$$
                    3^a X+T^i c,\qquad a=Q_i(c),
$$
where $Q_i$ counts odd departures. The first i parities are
those of c, regardless of X. Register the initial grade a
of the resulting arm. Its displacement satisfies
$|T^i c|\le (3/2)^i(1+|c|)$.

Use (L2) on this entire new family with $b=O_K(W+\log m)$,
$n=\lfloor m/2\rfloor$. The first n bits of X approach uniform.
Indeed for a uniform lower unit residue this follows by counting
units in binary classes with error $O(2^n/D)$ in total variation.
Multiplication by the power of two permutes these units.
Add the lower-trit total variation error just once. Thus
with probability $1-o(1)$ all these arms have merged, since
$W=o(\sqrt m)$. Their common grade is at most $2W+n<m$.
Continuing to the m-th odd return therefore gives identical
odd states. Together with (L3)–(L4) and then $\epsilon\downarrow0$
this proves (L1). No independence of the two successful tests
was assumed.

For a single unshifted input, the part of §3 using $w$ is
unnecessary. A binary marginal through $8h$ bits suffices if
$h\to\infty$, with a time tolerance of order $\sqrt h$ at any
fixed failure probability.

## 4. Every sufficiently long portion of a powers-of-two cycle

Fix a trit unit a at depth d. For consecutive integers s in
an arbitrary interval of length H put $p_s=[2^s a]_d$. Assume
$$
       (\log(Q/H))_+=o(d),\qquad d\to\infty .                     \tag{L5}
$$
For s uniform on this interval, the joint assertion (L1) holds
with $h=\lceil 2(\log_3(Q/H))_+ +\sqrt d\rceil$, say.
In particular the empirical landing distribution approaches
$\pi_*$ in total variation **uniformly** in the starting point.
The sample can miss a factor $\exp(o(d))$ of the full period.
This conclusion is about landing after d odd departures,
not about the subsequent positive integer orbit.

Here is an elementary proof of the necessary binary distribution.
The units mod $3^j$ are generated by 2 since
$v_3(4^{3^i}-1)=i+1$ by induction. Thus the lower-trit condition
follows with error $O(D/H)$. For the binary condition take
$r=o(d)$ with $r/(h+\log m)\to\infty$. It is enough to count
residues in intervals because
$$
        p_s=2^r p_{s-r}-Q\lfloor 2^r p_{s-r}/Q\rfloor .
$$
For any interval I of residues modulo Q,
$$
 \left|\#\{s:p_s\in I\}-H\,|I\cap U_d|/|U_d|\right|
                         \ll \sqrt Q\,\log^2(2Q).                 \tag{L6}
$$
To see it, for $0<j<Q$ set $q=Q/\gcd(j,Q)$. On the s-cycle
modulo $\varphi(q)$ the unnormalized discrete Fourier coefficients
of $\exp(2\pi i j p_s/Q)$ are unit Gauss sums of size at most
$\sqrt q$. Indeed for the associated multiplicative character
take the additive Fourier transform on $\mathbb Z/q$, extending
the character by zero. All unit-frequency values have the same
modulus and their squared sum is at most $q\varphi(q)$ by
Parseval. After subtracting the mean, interval summation thus
costs $O(\sqrt q\log(2q))$ by the geometric sum bound, discarding
complete periods first.

Expand the interval indicator on the additive group modulo Q.
Its normalized Fourier coefficients have absolute sum
$O(\log(2Q))$, again by geometric summation. This proves (L6),
so the sum error over the binary partition is
$O(2^r\sqrt Q\log^2(2Q)/H+2^r/Q)=o(1)$ as required.

[Rational shifts](Uniform.md) gives an application to a
pointwise test for the ordinary conjecture.
[Finite checks](check_lifts.py) cover the congruences,
the grade registration, the pair counts and the uniform
segment experiment at small parameters.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[window]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/exceptions/Window.md
