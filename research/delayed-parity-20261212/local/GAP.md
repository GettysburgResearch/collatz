# Quantifying the one-bit bias

**PROPOSED written bounds.** Use the uniform sampling of
[UNWEIGHTED](UNWEIGHTED.md) with no grade or other bit
condition. Write $P(X)$ for the odd proportion there and
$d_E$ for the logarithmic density of starts never visiting one.
For a component C let $m_C$ be its least positive integer.
Then
$$
 \boxed{\displaystyle
  d_E^{21}+\sum_{\rm extra\ cycles}m_C^{-1}
                     +\sum_{\rm escapes}m_C^{-2}
       \ \ll\ \liminf_X (P(X)-\tfrac12)
       \ \le\ \limsup_X(P(X)-\tfrac12)
       \ \le\ d_E/4 .}                                            \tag{1}
$$
Thus a least failure m would force a gap at least $c/m^2$
with an absolute $c>0$. The same bounds hold at any sequence
$\log X=\nu n+o(\sqrt n)$ with arbitrary n tending to infinity.
All estimates in (1) use Tao's Proposition 7.3 through
[TAO](../harmonic/TAO.md), [UNWEIGHTED](UNWEIGHTED.md) and
[MOMENTS (2)](../renewal/MOMENTS.md).
With the additional translated counting input of
[FLOOR §1](../slopes/FLOOR.md), the exponent 21 in (1)
can be replaced by 16.30, or by 16.111 using
[FOURTH (1)](../tensor/FOURTH.md). These results do not prove any
positive lower bound for $d_E$, or its vanishing.

## 1. Use both sides of the jump

Keep the notation of UNWEIGHTED, in particular
$\alpha=\log_3 2$, $L=\log3$, $B(s)=3L\,3^{s-\lceil s\rceil}/2$.
For an escaping component let $\mu=\mu_C$ be the probability
on the circle of correction phases. Write $h(s)=\int B(s+t)\,d\mu(t)$,
and $I_t=(-t,\alpha-t)$ modulo one. Define the mean distance
$$
                D_C=\iint\|t-v\|\,d\mu(t)d\mu(v).
$$
We have the alternative estimate at the threshold
$$
 \int_A h(s)\,ds\ \ge\ \tfrac12+c_1 D_C,\qquad
       c_1=\frac{L}{4}\min(3^{3/4}/2-1,1-\sqrt3/2)>0,              \tag{2}
$$
for every A of circle length $\alpha$.

To see this, let $e=\mathbf1_A$ and write
$$
 E_t(s)=\big(e(s)-\mathbf1_{I_t}(s)\big)\big(B(s+t)-L\big).
$$
This is nonnegative almost everywhere, since $B(\alpha)=L$.
Its integral equals $\int_A B(s+t)\,ds-1/2$ by the two
equal lengths and the exact integral on $I_t$.
For two translations t and v put $r=\|t-v\|$ and order
them so $v=t+r$ modulo one. On $1-r/2<\{s+t\}<1$ one phase
is at least $3/4$ and the other at most $1/2$. They lie on
opposite sides of the threshold. Whichever value e takes,
$E_t(s)+E_v(s)\ge4c_1$ almost everywhere on this strip.
Thus the integral of the sum is at least $2c_1 r$.
Averaging the pair proves (2).

Use (2) in place of UNWEIGHTED (5). Since every extra cycle
has $p_C\ge\rho=\log2/\log(10/3)>1/2$, the resulting lower
bound at $b=0$ reads
$$
 \liminf_X(P(X)-\tfrac12)\gg
        \sum_{\rm extra\ cycles} d_C+\sum_{\rm escapes} d_C D_C .
                                                                    \tag{3}
$$
For the upper bound in (1), each escaping component contributes
at most $d_C/2$ in upper limit to UNWEIGHTED (3), by dropping
the odd indicator and using phase equidistribution and
$\int h=1$. This passage sums over C since B is bounded.
The standard component contributes $(1-d_E)/4$ and the
initial term contributes $1/4$. The extra cycles contribute
at most half their density. This proves the upper bound.

## 2. A power in the total density

Write $d_\infty=\sum_{\rm escapes} d_C$. Let $\eta=1/20$.
[MOMENTS (2)](../renewal/MOMENTS.md) gives
$$
     \sum_{\rm escapes}d_C\sup_t
           \mu_C\{v:\|v-t\|\le r\}\ll r^\eta,\qquad 0<r<1/4.
$$
Indeed $\mu_C$ is the pushforward by $\log_3$ modulo one of
$\sigma_C/(\nu d_C)$ on a fixed compact interval bounded
away from zero. The preimage is a bounded union of intervals
of length $O(r)$. The exponent satisfies
$\eta<1-H_2(\alpha)$ in binary entropy. For instance
$6309/10000<\alpha$ and
$10000^{10000}<2^{9500}6309^{6309}3691^{3691}$.
Consequently
$$
            \sum_{\rm escapes}d_C D_C
                    \ge r(d_\infty-O(r^\eta)).
$$
If $d_\infty>0$ take $r=c d_\infty^{1/\eta}$ with c sufficiently
small. This gives a lower bound $\gg d_\infty^{21}$.
The same argument works for $\eta=0.06538$ under the optional
input of MOMENTS (2), giving $1+1/\eta<16.30$.
Likewise [FOURTH (1)](../tensor/FOURTH.md) gives
$\eta=0.06618$, hence $1+1/\eta<16.111$. Indeed in
[MOMENTS](../renewal/MOMENTS.md) the escape argument requires
only the count of roots z in each octave of length $2^k$
satisfying $q_i(z)\ge\beta i$ for all i. Choose
$\beta=\alpha(1-10^{-7}/3)$. Both tests of FOURTH hold
since the longer date is at most $2k$. This gives the
required count $O(2^{(1-\eta)k})$ and the remaining
summation for MOMENTS (2) is unchanged.
Combine with (3) and $d_E=d_\infty+\sum_{\rm extra\ cycles}d_C$.

## 3. Two separated families in any escaping component

Every nonstandard minimum $m=m_C$ is odd since its even
successor rule would otherwise decrease it.
Then $Tm=(3m+1)/2$ is prime to three, at least three and
at most $2m$. Thus $d_C\gg1/m$ by TAO (2), which proves
the cycle claim. In an escape we further show
$$
                            d_C D_C\gg 1/m^2 .                     \tag{4}
$$

We use the following consequence of [TAO §4](../harmonic/TAO.md).
At any escaping target $z\ge3$ prime to three, a family of starts
of lower logarithmic density $\gg1/z$ reaches z with
$$
           (1-C_0/z)V(z)\le V(x)\le V(z)
$$
for an absolute $C_0$. Indeed the strict paths used there
have $x/R\in[z-C_0,z]$ for $R=2^t3^{-q_t}$ at the hit.
The correction through the hit is exactly $x/(Rz)$.
Multiply by $V(z)$ for the full correction. The lower
density proof there uses just these strict paths.

Take $y=2^k Tm$ for a sufficiently large absolute k so that
y is large compared with $C_0+1$. Still $y\asymp m$.
Choose $1\le e\le6$ so $2^e y\equiv4\pmod9$, possible
since two generates the units. The odd unit
$z=(2^e y-1)/3$ has
$$
                  V(z)=(1-1/(2^e y))V(y).
$$
Indeed from z we take one odd step and $e-1$ halvings to y.
At the second target $z'=2^l y$ we have $V(z')=V(y)$.
Take a fixed l with $2^l\ge128(C_0+1)$.

The two strict families above now have phases
$\log_3 V(x)\bmod1$ in two intervals separated by
$\gg1/y$ on the circle. The upper relative correction at z
is at most $1-1/(64y)$ in units of $V(y)$, whereas the lower
one at $z'$ is at least $1-1/(128y)$. Both intervals lie
within $O((C_0+1)/y)$ of $\log_3 V(y)$ in real coordinates,
so reduction modulo one preserves the separation by our choice
of k. Each interval has mass $\gg1/y$ under $d_C\mu_C$ by the
density assertion of [CORRECTION §1](../bit/CORRECTION.md).
For every fixed phase v one of these intervals lies at distance
$\gg1/y$ from v throughout. Thus
$d_C\int\|t-v\|\,d\mu_C(t)\gg y^{-2}$.
Integrate over v to obtain (4), completing (1).
