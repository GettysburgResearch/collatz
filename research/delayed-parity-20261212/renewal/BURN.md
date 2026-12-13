# Relative laws on individual progressions at rare grades

**PROPOSED written result.** We combine [JETS](JETS.md)
with the progression comparison
[PROGRESSIONS (1)](../local/PROGRESSIONS.md), using its
[TRIANGLES](../local/TRIANGLES.md) estimate. The key point
is to use that absolute-error comparison during a short
initial portion only. It then gives a relative estimate
at a binomial grade whose probability is much smaller
than that comparison error.

Use the notation and strict targets $(z,I)$ of JETS.
Fix $0<\epsilon<1/2$ and let $|k-n/2|\le n^{1-\epsilon}$.
For any odd M and class a let $B^{M,a}_{n,k}(z,I)$
use weight $M\mathbf1_{x\equiv a\ (M)}$ in place of the
unit weight at x in $B_{n,k}(z,I)$. If
$\log M=o(n^{2\epsilon}\log n)$, then for every $A>0$,
uniformly in the class and target,
$$
 \boxed{\displaystyle
  B^{M,a}_{n,k}(z,I)=B_{n,k}(z,I)+O_A(n^{-A}\pi_n(k)).}          \tag{1}
$$
Indeed for each A this holds up to
$\log M\le\delta_A n^{2\epsilon}\log n$ with a sufficiently
small constant. Constants can also depend on the fixed
exponents and the strict slope $\beta$.
We give the frequency estimate below and a corresponding
result on **every** prescribed initial parity word.
The final section applies it to the uniform tail test of
[LOWER_TAIL](LOWER_TAIL.md).

## 1. Frequency estimate

Let $w=r e^{iv}$, $v\in\mathbb R$, $r>0$,
$\lambda(r)=(1+r)/2$, and define
$$
     \widetilde g_t^{M,a}(w)
        =\lambda(r)^{-t}\sum_j w^j B^{M,a}_{t,j}(z,I).
$$
Drop the superscript for the unweighted version. Fix
$\xi>0$ and a constant $C>0$. For
$$
       n^\xi\le L\le t\le n,\qquad
       |r-1|\le C n^{-\epsilon},\qquad
       |r-1|\sqrt L\le C\sqrt{\log n}
$$
and any A, for a sufficiently small $\delta_A>0$ we have
$$
       \sup_{z,I,v}|\widetilde g_t^{M,a}-\widetilde g_t|
                  \ll_A n^{-A}\qquad(\log M\le\delta_A L).       \tag{2}
$$
Here L is integral. The constants can depend on C and
$\xi$. We will use the bound
$\|\mathcal R_i(r)\|\ll1$ of JETS (11) for all $i\le n$,
taking a sufficiently high fixed Taylor degree. A different
fixed constant C in the radius does not change that proof.

First consider $s$ between $c_0 L$ and L, with any small
fixed $c_0>0$. At such lengths we have
$$
    \sup_{j,z,I}|B^{M,a}_{s,j}(z,I)-B_{s,j}(z,I)|
                                      \ll_N n^{-N}               \tag{3}
$$
for each prescribed N after making $\delta_A$ small enough
depending on N. Indeed use the proof of
[INTERVALS (3)](INTERVALS.md). For a nonempty cell at
grade j, $R=R(s,j)\ge e^{\gamma s}$ with
$\gamma=\log2-\beta\log3>0$, and the possible starts lie
in an interval of length $O_\beta(R)$ before imposing the
parities. If $\beta s-j\le b s$ for small b, a fixed
small positive fraction of the initial parities has a
fixed upward grade deviation. Both terms in (3) are then
exponentially small. For the progression version use
complete binary periods in the list of progression elements,
since M is odd. The final partial period of length $2^p$
at date p costs $M2^p/R$, exponentially small as well if
p is a sufficiently small multiple of s and
$\log M\le \gamma s/4$.

Otherwise take $p=\lfloor c_1 s\rfloor$ small enough
that the strict inequalities through p are automatic
and $M2^p/R$ is exponentially small. Membership is
readable from $(q_p,T^p)$, apart from restriction of x
to an interval. Split this interval into pieces of
length $2^p$, and bound the final part trivially.
PROGRESSIONS (1) on each full piece gives discrepancy
$O_N(n^{-N})$ after normalizing by the piece length
and allowing the $O(M2^{-p})$ rounding. In fact
$p\gg n^\xi$, and the exponent
$c(\log(p\log 2))\log((p\log2)/(1+\log M))$ can be
made larger than $N\log n$ by shrinking $\delta_A$.
The final part is exponentially negligible. This proves
(3), in particular
$\sum_j B^{M,a}_{s,j}(z,\mathbb R)\ll1$.

We also need a tail estimate for $L/2\le s\le L$:
$$
      \sum_{|j-s/2|\ge D\sqrt s}
                         B^{M,a}_{s,j}(z,\mathbb R)
                            \ll s^2 e^{-c D^2}\qquad(D\ge0).      \tag{4}
$$
Use the cut in [TAILS §3](TAILS.md) with a small fixed
$\lambda_0>0$ satisfying $\lambda_0\log2<\gamma/2$.
For $D\le\sqrt s/2$ look at the first
$l=\lfloor\lambda_0s\rfloor$ parities. The first score
maximum should be at $m\ge l/2$ in that prefix, and each
prefix count through l should be within
$(\lambda_0/20)D\sqrt s$ of half its length. Failures cost
$O(s^2e^{-c D^2})$ by the ordinary binomial bounds, summing
over grades and using complete periods on the progression
as above. On success both segments are strict at m and s,
and the suffix deviation in units of $\sqrt{s-m}$
is at least D. For each m the suffix is bounded by the
**unmarked** estimate TAILS (1), and each of its starting
states incurs at most the total marked inverse row at
date m. That row is bounded by (3) with $c_0$ sufficiently
small in terms of $\lambda_0$. Indeed the restriction to
the progression is on the starting integer of the prefix.
Summing m proves (4). The larger D case is empty.

Since $\lambda(r)\ge\sqrt r$, the weight at grade j has
modulus bounded by
$\exp(C' |r-1||j-s/2|)$. By (4) and the unweighted version,
grades outside $|j-s/2|\le D\sqrt{s\log n}$ cost
$O_A(n^{-A-3})$ for sufficiently large fixed D. This
follows by summing the bound at each grade, since
$|r-1|\sqrt s\ll\sqrt{\log n}$. Inside this range the
weight costs only a fixed power of n. Thus (3) with
sufficiently large N proves (2), with exponent $A+3$,
for $L/2\le s\le L$.

For $t>L$ use [JETS (14)](JETS.md) with the last
primitive boundary at or before L. Write the length
before that boundary as s and the next primitive length
as h. The difference in (2) has exactly the expansion
$$
  \sum_{s\le L}\sum_{L-s<h\le t-s}
      \widetilde{\mathcal R}_{t-s-h}\widetilde{\mathcal P}_h
                  (\widetilde g_s^{M,a}-\widetilde g_s).
$$
Indeed the mark only changes the last function evaluated
in the inverse direction. The operators cost respectively
$O(1)$ and $O(e^{-c h})$ by JETS. For $s<L/2$ the final
difference costs $O(M)$ by positivity, absorbed by the
second operator since $h>L/2$ and $\delta_A$ is small.
For $s\ge L/2$ use the short estimate just proved.
This yields (2). At $t=n$ take $r=k/(n-k)$ and
$L=\lfloor n^{2\epsilon}\log n\rfloor$. Integrate on
the circle as in JETS §6, increasing A to cover the
Stirling cost $O(\sqrt n)$. This proves (1).

## 2. Initial words and arbitrary odd periodic weights

Let $F(x)$ have odd period M, with
$\bar F=M^{-1}\sum_{a\bmod M} F(a)$ and
$\overline{|F|}\le1$. In a strict cell use the source
weight $F(x)$ times the indicator of a prescribed subset
of the first h parity bits. Here 'prescribed' means the
values on that subset are fixed. Say b bits are fixed
and they contain u ones. Use
$\widetilde g_t^{F,*}$ for the marked version of
$\widetilde g_t$ with the same normalization as above.
If $n^\xi\le L\le t/2$, the other tilt conditions in §1
hold and $h+\log M\le\delta_A L$, then
$$
 \boxed{\displaystyle
 \widetilde g_t^{F,*}
     =\bar F\,\frac{w^u}{(1+r)^b}\,\widetilde g_{t-b}
                 +O_A\left(n^{-A}\frac{r^u}{(1+r)^b}\right).}    \tag{5}
$$
As before this is uniform in $z,I,v$. The size of
$\delta_A$ may decrease from line to line.

First take a complete h-bit word of grade j and a weight
$F=M\mathbf1_{x\equiv a\ (M)}$. On that word
$$
                 y=T^h x=\frac{3^j}{2^h}x+d,\qquad
                     0\le d\le(3/2)^h .
$$
The positive x of the prescribed class carrying that word
give exactly one class for $y\bmod 3^j M$ restricted to
$y>d$, by the parity bijection. The residual path y to z
must be strict. Its displacement B contributes
$B+d/R(t-h,k')$ in the original cell when its grade is
$k'$. For now drop the condition $y>d$, the shift and
the strict inequalities preceding date h. The resulting
expression is
$$
         \frac{w^j}{(1+r)^h}\,
                     \widetilde g_{t-h}^{3^j M,a'}
$$
for the new class $a'$. The factor uses $R(h,j)^{-1}$
and the change from source normalization M to $3^jM$.
By (2) we can drop the superscript with error $O_A(n^{-A})$
inside this factor.

The dropped restrictions cost exponentially little even
before progression comparison. For $y\le d$ and the shifted
endpoints, at each residual grade the number of affected
integers is $O(1+d)$ and $R(t-h,k')\ge e^{\gamma(t-h)}$
on strict suffixes. For the strict inequalities use
that the original full score exceeds every score through
date h if $\beta(t-h)-k'>h$. The remaining grades have
$k'-(t-h)/2$ at least a fixed positive fraction of t
when $h/t$ is sufficiently small. Apply TAILS (1) to
those unmarked suffixes. In both estimates one may spend
$3^jM$ for the progression, a tilt cost $e^{o(t)}$ and a
polynomial number of grades, keeping an exponential saving
by taking $\delta_A$ small enough.

For general F sum over residue classes, using the absolute
mean bound. Sum also over all completions of the prescribed
bits. The absolute factors sum to $r^u/(1+r)^b$, while the
complex factors sum to
$$
       \frac{w^u}{(1+r)^b}
                       \left(\frac{\lambda(w)}{\lambda(r)}
                                            \right)^{h-b}.
$$
To complete (5) use
$$
 \widetilde g_d=
       \left(\frac{\lambda(w)}{\lambda(r)}\right)^{d-e}
                             \widetilde g_e+O_A(n^{-A})           \tag{6}
$$
for $n^\xi\le e\le d\le n$. This is the last
frequency-circle approximation in JETS §6 at both lengths,
before integration. Indeed with tilt $|r-1|\ll n^{-\epsilon}$
those estimates at any length between $n^\xi$ and n hold
with one common polynomial $\sum_{m\le M_0} c_m(w-1)^m$.
Choose its degree large enough for accuracy $O_A(n^{-A})$
by taking the required power of the length larger than
$A/\xi$. The coefficients depend on the target $(z,I)$
but not on the length. This proves (6) and (5).

## 3. Individual progressions in the uniform tail test

Use n, k, b, X, $\theta$ of
[LOWER_TAIL (2)](LOWER_TAIL.md), putting $D=n/2-k$.
Choose an input class modulo any M, even or odd, with
$$
                  \log M=o\big(\min(D,\theta^{-2}\log n)\big).    \tag{7}
$$
Write $M=2^h M_0$ with $M_0$ odd, and let u be the
number of ones in the h departure bits specified by this
class. Take x uniform among the class members through X.
Then with $Q_{n-h}$ fair binomial of the indicated length,
$$
       \frac{\Pr(q_n(x)\le k)}{\Pr(Q_{n-h}\le k-u)}
                                  \ \longrightarrow\ d_1         \tag{8}
$$
uniformly in the class, including the same window versions
as in LOWER_TAIL. In its opening example one may prescribe
arbitrary initial words of length $o(\sqrt n\log n)$.
This is a relative estimate on a probability with logarithm
of order $-\sqrt n$ in that example.

First take M odd. In §§2–4 of LOWER_TAIL with weight
$M\mathbf1_{x\equiv a\ (M)}$, all strict prefixes used
in the bounds have length $m\gg D$ whenever the respective
grade is feasible. Indeed the paths ending above two
have $m\gg n$. In the standard fold, $t=n-2l-i$ and
$q-l\ge0$ give $t\ge2D-2$, so $m\gg D$ as well. Use
(2) here with $L=\lfloor c\min(D,\theta^{-2}\log n)\rfloor$
for sufficiently small fixed c. Its tilt requirements hold
at $r=k/(n-k)$, and $L\ge n^\xi$ for some fixed $\xi>0$.
By integrating (2), at prefix length m and any grade p
the error in the marked count compared to the unmarked is
$$
                         O_A(n^{-A}\lambda(r)^m r^{-p})
$$
in interval norm. This is smaller by an arbitrary polynomial
factor than the envelope in LOWER_TAIL (4). Therefore the
upper bounds (5), (8), (10) there still hold, and the
**difference** in the standard fold (9) there is
$O_A(n^{-A}\pi_n(k)r^{k-q})$ at each $q\le k$, by the
proof of its (10). For this difference use the cut at the
first score maximum through the visit to four. The suffix
from each root is fixed, and on the strict prefix the
product and reciprocal factors are handled by the same
interval bound and partial summation as in LOWER_TAIL (7).
The fold test at each $i,l$ has variation bounded by a
constant times its supremum on the product support.
Thus the geometric sum in that proof still applies.
It follows that the odd class has the same ratios.
Its number of elements is $X/M+O(1)$, giving the stated
probability normalization.

Finally the initial h bits send the class bijectively to
one class modulo $3^u M_0$ in a translated interval of
length $Y=3^u 2^{-h}X=R(n-h,k-u)e^{-b}$. The shift is
at most $(3/2)^h$. Ignoring the shift costs
$O(e^{-c'n})$ in probability as $h+\log M=o(n)$.
The denominator in (8) is $e^{-o(n)}$ by Stirling.
Use the odd-class result at length $n-h$ and grade $k-u$,
since the new deficit is $D+O(h)\sim D$ and the new
tilt difference is $(1+o(1))\theta$. Condition (7) holds
for $3^u M_0$ at these parameters. The lower cutoff on D
in LOWER_TAIL only needs a fixed positive multiple of
$\sqrt n\log n$ in that proof, and the upper cutoff can
use a slightly smaller $\epsilon$. This proves (8).
