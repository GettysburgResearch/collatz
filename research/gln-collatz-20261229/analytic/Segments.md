# Transferring a short segment to the complete cycle by random strides

**Explore · PROPOSED.** This is an elementary quantitative
alternative for the landing question in [Lifts](../cutoff/Lifts.md).
Here the expander is simply an arithmetic progression in the
discarded trits. No assumption on Collatz iteration after
landing is made. [Shift](Shift.md) applies the estimate to
the pointwise problem in [Uniform](../cutoff/Uniform.md).

Let $T(x)=(3^e x+e)/2$ with $e=x\bmod2$ on positive rationals
of odd denominator. Write $A_j(x)$ for the odd value after
stripping any initial twos and taking j odd-to-odd steps. Write
$t_j(x)$ for the total shortcut time including those initial
halvings and through the terminal odd value, so the shortcut
parity at date $t_j$ is the $(j+1)$-st odd digit.

## 1. Result

Put $Q=3^d$,
$$
   \gamma=\log_2 3,\qquad a_*=(2+2/\gamma)^{-1},\qquad
        \delta_*=1-a_*/2=0.8467132\ldots .
$$
Take any unit b modulo Q and any interval I of H consecutive
integers. Compare the two experiments for p in $[1,Q]$,

* **segment**, $p=2^s b\bmod Q$ with s uniform on I,
* **cycle**, p uniform on the units modulo Q.

The reduced representative of a trit unit is always positive.
Fix $\eta>0$ and suppose
$$
                         H\ge Q^{\delta_*+\eta}.                 \tag{S1}
$$
There are positive constants $a<a_*,c$ depending only on
$\eta$ such that, with $h=\lfloor a d\rfloor$ and
$x=p/Q+j$, the two laws of
$$
       \boxed{\big(p\bmod 3^{d-h},\ t_h(x),\ A_h(x),\ p\bmod2\big)}
                                                                    \tag{S2}
$$
differ in total variation by $O_\eta(e^{-cd})$. The estimate is
uniform over b, I and **each** integer offset $0\le j\le e^{cd}$.
It also holds in sum norm for the subprobabilities restricted
to p in any specified parity class. In particular it holds for
the distribution of the final odd integer $A_d(x)$ and the
full time $t_d(x)$ jointly. These are deterministic functions
of (S2). There is no exponential-rate assertion about the
distance of the cycle law to a limiting distribution.

The restriction to one offset at a time permits exponentially
small errors for the full comparison in (S2). It does not
provide the pointwise coupling in [Lifts (L1)](../cutoff/Lifts.md)
to an input with fewer trits.

## 2. Averaging over strides

Use
$$
             m=d-h,\qquad D=3^m,\qquad L=3^h,\qquad Q=DL.
$$
Below we take d large, so $m\ge h\ge1$. Write uniquely
$$
                  p=z+D y,\qquad z\in U_m,\quad 0\le y<L ,
$$
where $U_m$ denotes positive unit representatives modulo D.
In the cycle law z is uniform on $U_m$ and y is independent
uniform modulo L. In the segment take $P=2D/3$. Then
$2^P\equiv 1+uD\pmod Q$ with $3\nmid u$ since
$v_3(4^{3^i}-1)=i+1$, by cubing inductively.
In particular two has order P modulo D. This also gives
the cycle interpretation in §1.

Keep only complete blocks of length P at cost $O(P/H)$
in total variation, with $N=\lfloor H/P\rfloor$ retained
blocks. The retained law has z uniform. At fixed z the
observed y form a progression of length N with an arbitrary
start and stride
$$
                           u z\pmod L .
$$
Indeed each shift by P adds exactly $u z$ to y since
$D^2$ is divisible by Q.

Here is the elementary comparison used below. Suppose
$D\ge2^r L$ for an integer $r\ge1$. For **any** list of
complex functions $g_e$ on $\mathbb Z/L$, $|g_e|\le1$,
indexed by $e\bmod 2^r$, we have
$$
 \mathbb E_z\left|
     \frac1N\sum_{n<N}g_{z\bmod 2^r}(y_0(z)+n u z)
        -\frac1L\sum_{y\bmod L}g_{z\bmod 2^r}(y)
              \right|\ll \frac{\sqrt L\log(2L)}N .               \tag{S3}
$$
The expectation uses uniform z, and n starts at zero.
Indeed conditional on $z\bmod2^r$ the stride probabilities
are at most $C/L$ on the units and vanish elsewhere. Count
lifts in $[1,D]$ using coprimality, bounding the numerator by
$1+D/(2^r L)$ and the denominator below by $\gg D/2^r$.
For a nonzero additive frequency k modulo L, put
$q=L/\gcd(L,k)$. Under uniform strides on units the
frequency times the stride divided by L is distributed
as $j/q$ for uniform $j\in U_{\log_3 q}$. The mean absolute
value of its normalized geometric sum of length N is
$$
      \ll \frac1q \sum_{1\le j<q}
                     \frac{q}{N\min(j,q-j)}
      \ll \frac{\log(2L)}N .
$$
Thus the same estimate holds under the conditional law.
The start contributes only a unit phase. Use Fourier
inversion and the bound $\sum_k|\widehat g_e(k)|\le\sqrt L$
from normalized Parseval and Cauchy–Schwarz. This proves (S3).

## 3. A short binary test retains the integer part exactly

Choose $a<a_*$ positive and close enough that
$1-a/2<\delta_*+\eta$. Then choose $\xi>0$ so small that
$$
        \gamma(1-2a)>(2+\xi)a .
$$
With $r=\lceil(2+\xi)h\rceil$ the hypothesis $D\ge 2^r L$
holds for large d. Both $P/H$ and the right side of (S3) are
exponentially small in d by (S1).

For fixed j decompose the pair $(z,y)$ into $e=z\bmod2^r$
and the remaining information. The first r parities of
$$
                    x=(z+D y+jQ)/Q
$$
are completely determined by $(e,y)$, since Q is odd.
Thus $(e,y)$ determines whether $t=t_h(x)<r$ and gives
t on that event. Write $B$ for the integer numerator of
the affine intercept through those t steps. We have
$$
          A_h(x)=\frac{y+jL+B+z/D}{2^t}.
$$
Here is why keeping just e from z works. Since $0<z/D<1$,
the **integer part** J of $A_h(x)$ is exactly
$$
                      J=\left\lfloor
                             \frac{y+jL+B}{2^t}\right\rfloor ,    \tag{S4}
$$
a function of $(e,y)$ alone. The numerator v at denominator
D satisfies
$$
               v\equiv 2^{-t} z\bmod D.
$$
Thus on restoring z the triple $(z,t,J)$ determines the
full rational $A_h(x)$, its fractional part being the
positive representative of that residue divided by D.
The parity of p is also read from $(e,y)$.

For any small fixed $c_1>0$ consider the labels
$(t,J,p\bmod2)$ with $t<r$ and $J\le e^{c_1 d}$, together
with a single exceptional label. Their indicators are
allowed tests in (S3). Summing (S3) over these
$O(r e^{c_1 d})$ labels, with $c_1$ sufficiently small,
proves exponentially good agreement of the joint label
and z, including the exception. This step is also valid
for tests multiplied by any $[0,1]$ weight depending
on $(e,y)$.

The exception has exponentially small **cycle** probability
for $j\le e^{c_1d/2}$. Indeed under the cycle the low r
bits of x are uniform up to TV $O(2^r/Q)$ by counting
trit units in binary classes. On fair inputs the parities
are fair independent bits by the parity bijection. The event
$t\ge r$ requires at most h odd bits by date r, of probability
$e^{-\Omega_\xi(h)}$ by the binomial bound. For the integer
part, dominate the affine value at any date through r by
applying its actual branch list to the real input $j+1$.
For fair lists the square-root expectation is bounded by
$C+\sqrt{j+1}$ uniformly in the date. Indeed the branch
recurrence contracts it by
$(1+\sqrt3)/(2\sqrt2)<1$ up to an additive constant.
A union bound and Markov's inequality give exponentially
small probability of ever exceeding $e^{c_1 d}$. The
binary marginal error is paid just once, since the
dominating events are binary tests. The same exceptional
bound now holds on the segment by (S3). Restore the
exceptional outcomes at this cost and decrease c to get
(S2).

The proof gives a weighted version of (S2) for arbitrary
$[0,1]$ weights depending on $(z\bmod2^r,y)$ and the fixed
offset. Such weights need not sum to one. The comparison
is in sum norm for their pushforward masses.

## 4. Finite checks

[check_segments.py](check_segments.py) tests the stride and
reconstruction identities, the retained clock and the
admissibility of the label tests in small moduli. The
estimates concern large d. No limiting rate follows from
those checks.
