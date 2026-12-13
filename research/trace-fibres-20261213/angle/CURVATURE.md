# Cancellation against a primitive character with the future retained

**PROPOSED written theorem. The exponential estimate uses only finite
arithmetic and elementary probability.** Here a trit phase is allowed
both a multiplicative and an additive factor. The multiplicative factor
supplies variation of the frequency across possible intermediate
numerators. This is different from cancellation by taking just a
new additive trit, where the frequency would be constant.

Use $T(x)=(3^\epsilon x+\epsilon)/2$ on rationals of odd denominator,
with $\epsilon$ the parity. Use the next-odd map S on odd inputs,
$L_j$ the shortcut time through j next-odd steps. For $n\ge1$ let
$a$ be uniform among the odd positive trit units below $2\cdot3^n$,
and write $x=a/3^n$. Let $e(v)=\exp(2\pi i v)$.

## 1. Uniform estimate

Choose an integer $r\le n\le r+r/100$, set $s=\lfloor r/3\rfloor$,
$d=n-s$, $m=r-d$ and $M=3^m$. Let $\chi$ be any multiplicative
character of conductor **exactly** $3^r$. For any integer j, interval
$I\subset(0,2]$ and function $|F|\le1$,
$$
 \boxed{\displaystyle
   \left|\mathbb E_a\,1_{x\in I}\,\chi(a)e(ja/3^r)
               F\big(L_s(x),S^s x\big)\right|\ll 2^{-c r}}        \tag{1}
$$
with an absolute $c>0$. The function can depend on all other
parameters. Thus even choosing a different phase at **every
individual intermediate state and clock** preserves the bound.
For instance F can test the exact integer landing at n, the
total clock, the list of the last $n-s$ gaps and any part of the
subsequent ordinary trajectory. This is cancellation in sum norm,
not a bound on every individual conditional mean relative to its
mass.

The same theorem holds with the factor $\chi(a)e(ja/3^r)$ replaced
by a phase $\Psi(a)$ of modulus one on trit units with
$$
   \Psi(u+3^d z)=\Psi(u)e(\xi(u)z/M)
$$
where $\xi$ depends on $u\bmod M$ and is at most B-to-one there.
The constant may depend on fixed B. For example one can use
$\Psi(a)=e((ha^2+ja)/3^r)$ for $3\nmid h$, without a multiplicative
factor. For (1) the restriction of $\chi$ to $1+3^d z$ is
$e(\kappa z/M)$ for a unit $\kappa$ since $2d\ge r$ and the
character is primitive. Hence $\xi(u)=j+\kappa/u$ is injective
on the units modulo M.

## 2. A cut in the word

Assume r large. We can discard the events
$$
          L_s>2.1s,\qquad S^s x>Y=2^{.01s}
$$
at cost $O(2^{-c r})$. To check the first bound, binary digits
through $\lfloor2.1s\rfloor+1$ are dominated by a constant
times Haar conditioned on oddness by counting, since this many
digits fit well within $3^n$. Under the latter law the parities
after the first bit are independent and fair by the parity
bijection. The time to the next odd input after s departures
is the sum of s independent geometric gaps. Use an exponential
tail bound. For the second event take the union over remaining
times t. Along each parity list replace the initial real input
by 2 and use the same increasing real affine maps. With fair
bits the expectation from any state z after one step is
$z+1/4$. The known first bit leaves an initial bound $7/2$,
so Markov and the same binary domination cost $O(s^2/Y)$.

At $L_s=t$ write $S^s x=b/3^d$. Then b is odd and prime to
three. The binary word w of length t has s ones, the first
at zero. If $0=i_1<\cdots<i_s<t$ are their positions, put
$$
  C_w=\sum_{\ell=1}^s 2^{i_\ell}3^{s-\ell},\qquad
                       a=2^t b-3^d C_w.                         \tag{2}
$$
Conversely each such word and positive odd unit b with
$a/3^n\in I$ in (2) gives an allowed input. Indeed the endpoint
is a binary integer, which would be impossible after a first
parity error as the negative valuation would then decrease at
every step. Its oddness at date t fixes the last gap. The
initial a is odd and a trit unit. At fixed s and t the $C_w$
are distinct, by taking the two-order of the first term,
subtracting it and continuing. No estimate on the distribution
of these integers will be needed.

For fixed b the interval test cuts out an interval of C among
$0\le C\le 2^tY$. With $u=2^t b$, the phase there, up to a
factor depending on b and t alone, is
$$
                            e(-\xi(u)C/M).
$$
As b runs through odd units up to $3^d Y$, each frequency
occurs at most $O_B(3^d Y/M)$ times because $d\ge m$. This
is the reason to keep the trit dependence in the phase.

## 3. An incomplete Parseval estimate

For a zero-one sequence $v_C$ on $0\le C\le R$, set
$$
             A(z)=\max_J\left|\sum_{C\in J}v_C e(zC/M)\right|
$$
over subintervals. Then
$$
       \frac1M\sum_{z\bmod M} A(z)^2
        \ll \log^2(2+R)(1+R/M)(R+1).                             \tag{3}
$$
Pad to a power of two. Each interval splits into at most
two dyadic pieces per scale. By Cauchy–Schwarz bound its squared
sum by $O(\log(2+R))$ times the sum of squared sums over **all**
dyadic pieces at all scales. Average in z. Each term counts
pairs congruent modulo M in the piece, hence is at most
$1+R/M$ times the number of occupied sites there. Now sum per
scale and over scales.

Use the indicator of the available $C_w$ and $R=\lfloor 2^tY\rfloor$.
Together with the frequency count this bounds the contribution
at each t, after normalization, by
$$
    O_B\left(sY\,3^{-s}
       \left((2^tY)^{1/2}+2^tY/\sqrt M\right)\right).
$$
Both terms save exponentially for $t\le2.1s$ since $m\ge .96s$
for large r and $\log_2 3>1.58$. Sum over t to get (1).
The allowance for changing the interval at each b and t
also follows from (3).

This proof does not treat a purely additive **linear** phase
or keep the whole initial word. In particular a mark chosen
using the missing original digits could simply undo the phase.
The late-record restriction is essential to the argument.

[Curvature.lean](Curvature.lean) proves distinctness of the word
offsets at fixed grade and length, the group and linearization
identities on the principal subgroup, the inverse frequency
injection and the quadratic identity. All five declarations
passed strict Lean 4.36.0 with at most propext, Classical.choice
and Quot.sound. [check_curvature.py](check_curvature.py) checked
the cut dictionary and phase equation on 117,360 starts. Some
small positive-buffer cases test the algebra outside the ratio
range in (1). The analytic bound (1) is a written proof.
