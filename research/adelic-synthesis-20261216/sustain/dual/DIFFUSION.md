# Diffusive rotations with a moving lower cutoff

**PROPOSED, conditional on the inputs of [High pass](HIGHPASS.md)
and [Square-root rotation](../renewal/SQRTROTATION.md).** These
include joint trit and clock mixing (J), the pair and stopped mixed
clock estimates, and a lower bound for a linear form in logarithms.
The comparison until an intermediate height in §2 uses no
logarithmic-form estimate. It works with an arbitrarily high stopping
threshold. [Meeting](MEETING.md) uses that distinction.

**Precedent.** [lean_assurance_lab 355, C1356–C1357](https://rstation.ai/problems/collatz/papers/355)
already gives the two-point law for a fixed eventual Boolean label
in its comparable-height coordinates. Its index difference k
corresponds to a rotation by $2k$ modulo $d=2-\log_2 3$,
since $k\log_2 3\equiv2k\bmod d$. With $R\sim dn$, its
$2\Phi(|k|/\sqrt n)-1$ agrees with the complement of the kernel
below at $u=2k$. Bounded changes in index or of the wrap cost
$o(1)$ by the pair estimate. Its fixed-gap main theorem has more
precision than the limit here at bounded gaps. We give a separate
proof with a quantitative error and two real tests, allowing
changes in the tests and in the stopping height.

## 1. Statement

Let $T$ denote the shortcut and put $\alpha=\log_2 3$. For real
functions with $|f_i|\le1$, write
$$
       F_i(s)=f_i(\lfloor2^s\rfloor),\qquad
       G_{i,R}(t)=F_i(R+[t]_d).
$$
Here $[t]_d\in[0,d)$ denotes the circle representative. Let $B\ge1$
and require $f_i(Tx)=f_i(x)$ only at integers $x>B$. Write
$p_i,p_{12}$ for the natural means of $f_i$ and $f_1 f_2$.
They exist by the high-interval argument in §2 and Harmonic.
For fixed C, uniformly for integer $|u|\le C\sqrt R$, and even
uniformly for $B\le R^\kappa$, for some sufficiently small
absolute $\kappa>0$, we obtain
$$
 \boxed{\quad
 \int_0^d G_{1,R}(t)G_{2,R}(t+u)\,\frac{dt}d =
 p_1p_2+(p_{12}-p_1p_2)\operatorname{erfc}
                   \left(|u|\sqrt{\frac{d}{8R}}\right)
            +O_C((\log R)^{-c}).\quad}                         \tag{1}
$$
Here c is an absolute positive constant, unspecified because we
only use a finite irrationality exponent. The error is additive.
When the labels depend on R the means refer to those very labels.
The result does not imply that any nonconstant globally invariant
label exists.

## 2. A comparison down to a positive distance above B

For this section **lift the starting rank to $b+R$**, where
$b\ge0$ is arbitrary and $2^b\ge B$. Thus R counts bits available
above the cutoff. We also allow $b=0$ when $B\le R^\kappa$.
Let
$$
 C_v(a_1,a_2)=\frac1d\int_0^d
            F_1(a_1+t)F_2(a_2+[t+v]_d)\,dt .
$$
We justify the uniformity of the inputs under this change.

* For an interval of width W and lower endpoint X, equation (4)
  of [Harmonic](HARMONIC.md) holds with normalized error
  $O_A(L^{-A})$, $L=\min(\log_2 W,\log_2(X/B))$ large. Indeed
  use $\lfloor L/8\rfloor$ odd steps for the odd trit test, dropping
  paths with total above four times this number. Every intermediate
  integer on a retained path exceeds B by $Tz\ge z/2$. For the
  general trit test extract initial powers of two up to $2^{L/2}$
  and use the odd test at the reduced parameters. The original
  counting and incomplete-period estimates apply since their
  requested widths only decrease. Endpoint cells need no label
  agreement when charged as errors. This proves the extension,
  including the partial summation version at logarithmic widths.
  In particular for fixed B the proof of Harmonic gives all three
  means. At ranks $s\gg\log_2 B$ with sufficiently large absolute
  comparison, on fixed log widths its estimates hold with the
  original constants, since the lower cutoff still leaves a fixed
  fraction of s at the intermediate positions.
* In [Weighted](WEIGHTED.md) and [High pass](HIGHPASS.md), replace
  the shell rank by $b+r$ and keep the merger deadline
  $\lfloor r/4\rfloor$. The extra b only improves the ratio of
  period to interval length. All paths used to match labels remain
  above B since the total number of steps along any one comparison
  is at most $r/4+O(n)$ and the starting rank is $b+r-O(n)$.
  In High pass (2) the width after rescaling is still at least
  a constant times $2^{n^{1/32}}$ and the distance above B is
  at least $r/2$ bits. Thus the preceding interval estimate applies.
* One can allow
  $n,M=r^{1/2}(\log r)^{O(1)}$ with $M\ge100n$ throughout that
  comparison, where the log powers are bounded in either direction.
  In Weighted §3 take the last common date
  $\lfloor\min(M^2,r)/\log^4 r\rfloor$. It is
  $r(\log r)^{-O(1)}$, is much larger than $t_0$ and still gives
  separation divided by the square root of time tending to infinity.
  The grid and variation bounds are unchanged. The factor in
  Weighted (1) is then $r^{-1+\epsilon}n^\rho$ after absorbing
  a fixed power of the logarithm in the arbitrary loss. In High
  pass §4 the final estimate with $\epsilon=1/64$ leaves a strict
  power margin for the same adjustment. In particular the cost
  $O(r^{-9/16})$ still holds.

Write $\ell=\log R$, $n=\lfloor\sqrt R/\ell^2\rfloor$,
$H=\lfloor\sqrt R/(10\ell)\rfloor$. Start $a_1=a_2=b+R$ at
reference rank $b+r$, $r=R$. On a retained step use independent
ideal stopped clocks with levels $dn+a_i-b-r$, and update
$$
          a_i\gets a_i+\alpha Q_i-\tau_i,\qquad r\gets r-dn .
$$
Then $a_i\in[b+r-1,b+r]$ at each step. Write
$$
    a_2-a_1=-dk+V,\quad
    k=\sum(Q_2-Q_1),\quad
    V=\sum\big((\tau_1-2Q_1)-(\tau_2-2Q_2)\big).
$$
Use one auxiliary random history for **all** integer $|v-u|\le H$.
Stop at the first stage (including the initial one) at which
$$
   |u+V|\le4H,\qquad\text{or}\qquad
   |u+V|\ge\ell\sqrt R,\qquad\text{or}\qquad r\le R/\ell^6 .    \tag{2}
$$
Call the first two tests contact and exit. On either wrap piece
of $C_v$ the slope is $3^M2^{-\nu}$ with
$M=k+\lfloor v/d\rfloor+e$ for $e=0,1$, and
$dM=v+V+O(1)$. The ratio lies in $[1/4,4]$. Before stopping,
$|M|\gg H$, $|M|\ll\ell\sqrt R$, and $|M|\ge100n$ for large R.
Interchange coordinates for negative M. High pass (1) therefore
applies to the piece, since its first real argument lies on the
indicated shell. The ideal update is independent of the wrap
piece, so add the two estimates. Summing over
$O(\sqrt R\,\ell^2)$ stages gives, uniformly for those v,
$$
     C_v(b+R,b+R)=\mathbb E C_v(a_1,a_2)+O(R^{-1/20}),           \tag{3}
$$
where on the right the positions are at the stop. The error is
uniform over the labels. No conditional distribution of the
integer trajectories at a given real position was assumed.

## 3. Probability of contact

The probability of exit is $O(\ell^{-2})$, by the maximal
inequality and [Prefix (5)](../renewal/PREFIX.md) for the
martingale V. We claim the probability of contact is
$$
             \operatorname{erfc}(|u|\sqrt{d/(8R)})+O_C(\ell^{-1}),
                                                                    \tag{4}
$$
and the probability of first contact with $r<R/\ell$ is
$O_C(\ell^{-1})$. Count contact also if it occurs on the final
stage. These comparisons involve only ideal fair signs.

For details, generate all stages up to the rank cutoff without
stopping for contact or exit. Concatenate the fair sign walks for
each coordinate, using two independent streams. At stage j each
time read is within $O(\sqrt n\,\ell)$ of $2n$ except on a set
smaller than every inverse power of R, by Prefix (4) and the
overshoot formula, uniformly conditional on previous stages.
Consequently all cumulative times through stage j differ from
$2nj$ by $O(R^{3/4}\ell^2)$. On the two streams the maximum
increment in any interval of length $O(R^{3/4}\ell^2)$ before
time $O(R)$ is at most $R^{2/5}$ with the same kind of exception,
by the fair-walk tail and a union bound. Thus V at all stages is
within $2R^{2/5}$ of the difference of two independent fair walks
at common deterministic time $2nj$. The difference at those
times is a single fair walk at times $4nj$, by interleaving
one stream with the negative of the other. The same maximal
increment estimate covers the gaps between these times.

Except for the charged exit probability, contact by stage j is
therefore sandwiched between crossings by this walk of levels
$|u|-4H+O(R^{2/5})$ in the appropriate direction by time $4nj$.
For the lower inclusion the first such walk crossing is followed
by a sample at distance at most $4n$ in time, and the overshoot
of the sampled process is $o(H)$. Negative required levels count
as an immediate crossing. For $r=R-dnj\le R/\ell$ the time is
$(4R/d)(1+O(1/\ell))$. The reflection principle and the binomial
normal approximation with $O(R^{-1/2})$ distribution error give
(4) since the level perturbation is $O(\sqrt R/\ell)$. Taking the
difference between the stages at $R/\ell$ and $R/\ell^6$ proves
the late-contact assertion, with rounding by one stage immaterial.

## 4. Reading the high and low ends of (3)

The unit rotation bound of Square-root rotation §3 is
$$
        \|G_{i,s}(\cdot+1)-G_{i,s}\|_1\ll r^{-1/2}
                   \quad (s=b+r+O(1)).
$$
Indeed the bounded words there suffice, followed by the pair
bound with deadline $\lfloor r/4\rfloor$. A shift by d on the
real line on a bounded interval has the same cost. For instance
compare $x$ and $3x/4$ by choosing a nearby integer of the
two-step parity word with one odd count, and then use bounded
offsets as in that section. Thus at any retained positions
$$
       C_v(a_1,a_2)=\int_0^d
          G_{1,a_1}(t)G_{2,a_1}(t+v+V)\,\frac{dt}d
                            +O(r^{-1/2}).                      \tag{5}
$$
In fact the second real arguments differ by an integer multiple
of d since $a_2-a_1=-dk+V$. That multiple is bounded by
$(1+d)/d$ in absolute value, since $|a_2-a_1|\le1$ and the
two circle representatives lie in $[0,d)$. Split into the
bounded number of wrap pieces to use the shift estimate.
At contact with $r\ge R/\ell$, replacing the second factor in
(5) by $G_{2,a_1}(t)$ costs $O(\ell^{-1/2})$ by
$|v+V|\le5H$. In particular for two copies of the same sign
label the contact value is $1+O(\ell^{-1/2})$, independently
of b.

We now prove (1), taking $b=0$ for the remainder of this note.
The mean of $G_{1,a_1}G_{2,a_1}$ at those contacts is
$p_{12}+O(\ell^{-c})$. More precisely, on length d the error
at any large rank s is $O(s^{-1/2})$ when $\log_2 B\le s/10$.
In Harmonic (1) the width d satisfies
$\|Qd\|\le1/Q'$ for a convergent of $\alpha$, and one can also
argue directly. Its interval integral is the length-one integral
less the last interval of length $\beta=\alpha-1$. The latter
has mean within $O(s^{-1/2})$ of the limiting mean by the flux
formula of [Harmonic §3](HARMONIC.md) applied at its left end,
together with the length-one bound. All comparisons in that
formula leave a fixed fraction of s above the cutoff.

For the non-contact histories at the final rank we need the
following quantitative averaging consequence of Square-root
rotation, for either label. For
$s\sim R/\ell^6$ and any interval of $2H+1$ consecutive integer
values of v,
$$
         \left\|\frac1{2H+1}\sum_v G_{i,s}(\cdot+v)-p_i
                    \right\|_{L^2(dt/d)}\ll\ell^{-c}.            \tag{6}
$$
Here are details of the quantitative error so that no unspecified
uniformity in a qualitative limit is needed. In the proof of
[Square-root rotation (1)](../renewal/SQRTROTATION.md) take
$\sqrt s\le U\le 4H$, with its rank R replaced by s, and use
$\eta=1/20$ as there. The cost of the first stages and their
discarded histories is $O(\sqrt s/U)$, since $s/U^2$ is smaller.
The last rank $r_*$ of those stages is of order $U^{6/5}$ here.
The subsequent [Pair rotation §2](../renewal/PAIRROTATION.md)
argument from that rank uses $|k|\le U/4$ at entry. Its cost
through the cutoff $L=c_0\log R$ is
$$
               O(r_*/U^2+L^{-1/40}).
$$
Indeed the accumulated clock variance is $O(r_*)$, and the
geometric rank errors and comparison sum are bounded by Pair
rotation (4). Those estimates still apply. At ranks at least L
the words used to replace labels in Pair window have
$O(r/\log r)$ steps, and the pair estimates on those shells can
use deadline $\lfloor r/4\rfloor$ with only a constant change in
cost. When using the shift-smoothing estimates, one can cover
a shell by blocks of this shorter binary period. All these
comparisons remain above B by choosing $\kappa$ after $c_0$,
so small that $\log_2 B\le L/100$.
The earlier stopped-clock stages use ranks at least a fixed
power of R, so their labels likewise stay above B.

At the terminal cutoff the interval discrepancy of $u/d$ modulo
one for $U\le u<2U$ is $O(U^{-c_1})$ with $c_1>0$ absolute.
Indeed the two-logarithm bound of [Pair window §4](../renewal/PAIRWINDOW.md)
gives $\|h/d\|\gg h^{-K}$ for an absolute K, by multiplying
by d and using $d=2-\alpha$. The geometric sum bound at
frequencies through $U^{1/(K+1)}$ and the Erdős–Turán inequality
give this assertion (decrease $c_1$ if needed). Both terminal
labels have variation $O(2^{3L})$ on their circles, including
allowed rank deviations. Choose $c_0$ sufficiently small that
$2^{3L}U^{-c_1}$ is bounded by a negative power of R here. The
terminal mean error is $O(L^{-1/2})$ by the flux calculation.
Thus the dyadic-interval autocorrelation estimate for the
centered label has error at most
$O(\sqrt s/U+\ell^{-1/40})$. Divide each partial sum into dyadic
pieces as in Square-root rotation (6), treating the lowest
$O(\sqrt s)$ indices trivially. On expanding the square in (6)
and summing the triangular weights one obtains
$$
 O\left(\frac{\sqrt s}H(1+\log(H/\sqrt s))+\ell^{-1/40}\right)
$$
for its squared norm. As $H/\sqrt s\asymp\ell^2$, this proves (6),
for instance with $c=1/100$.

Finally average (3) over $|v-u|\le H$. The original integral
changes by $O(H/\sqrt R)$ by the unit rotation bound. The
auxiliary stopping rule and its histories were independent of
v. On a non-contact, non-exit history, use (5), then (6) at
$s=a_1$, translating the averaging interval by V, and use the
first label's mean. This gives $p_1p_2+O(\ell^{-c})$. On early
contact the corresponding value is $p_{12}+O(\ell^{-c})$
as already proved. Exit and late contact can be charged by
their probabilities. Substitution of (4) proves (1).

The identification of the non-contact value uses an averaging
interval of many rotations at a rank that can eventually be
reduced to a small multiple of $\log R$. It does not apply
unchanged if the cutoff B grows like a fixed power of the
original integer. The meeting test uses a different argument at
the terminal rank.
