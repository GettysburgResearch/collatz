# A six-term test near discrepancy span log₂ 3

**Proposed written proof and finite integer certificate.** Use the
notation of [Four-term sums of lifted ranks](RANK_SUMS.md). For a
nontrivial positive odd Collatz cycle let $u$ be the least odd
period, $n$ the number of halvings, $\lambda=n/u$, and $S$ the
range of $A_i-i\lambda$. Write $\gamma=\log_2 3$.

**Theorem.** If $u\ge 5\cdot10^{10}$ and
$$
                      S\le \lambda-\frac{830585}{u},              \tag{1}
$$
then
$$
                    0<\lambda-\gamma<\frac{5\cdot10^{20}}{u^4}.  \tag{2}
$$

This implication uses elementary inequalities only. Two separate
applications are available.

* The [integer certificate](check_weighted.py) below excludes (2)
  for reduced $n/u$ with $5\cdot10^{10}\le u\le10^{4096}$. Thus throughout this range
  $S>\lambda-830585/u>\gamma-830585/u$. The lower bound
  $u>7.2\cdot10^{10}$ reported in [Hercher, p. 2][hercher] depends
  on prior computer verification. Importing it covers all shorter
  nontrivial periods as well.
* Any external bound $\mu(\gamma)<4$ excludes (2) for all sufficiently
  large $u$. In particular one can use $\mu(\gamma)\le3$ as stated in
  [Chudnovsky, Theorem 11.1][log]. This asymptotic deduction supplies
  **no effective cutoff**. The finite check and the asymptotic
  deduction leave a possible gap above $10^{4096}$.

The bound concerns a narrow class of cycles. For general cycles the
span can be much larger. Divergent trajectories are outside the proof.

## Choosing the shifts

Write $\delta=\lambda-\gamma$. All $u$ terms are distinct positive
integers, so
$$
  0<u\delta\ln2=\sum_i\ln(1+1/(3x_i))
        \le (1+\ln u)/3.
$$
Hence $1.58<\gamma<1.59$ and $1.58<\lambda<1.60$ on the stated
range, using $2^{158}<3^{100}<2^{159}$. In the rank lift take
$$
 \sigma=\lambda-1-830585/u,\quad p=n-u,\quad Q=u-p,\qquad
 h=4n-6u,\quad l=Q+446380,\quad e=l-h.
$$
Here $0<\sigma<1$ and $S\le1+\sigma$. The lift, rank permutation,
and sign test (3)–(5) of [the companion proof](RANK_SUMS.md) only
require $\sigma<1$. In particular the lift is still binary. The
restriction $\sigma<1/2$ there was used for packing quadruples.

Consider
$$
 F(T)=T^{e-397056}-T^{e+397056}
       +T^{l+384204}+T^{l+235235}-T^{l+60771}-T^{l-446380}.
$$
The first two shifts lie strictly between zero and $Q$. Indeed
$e=8u-5n+446380>446380$, and $h>0.32u$. The last four lie in
$[Q,Q+830584]$, strictly below $(1-\sigma)u=Q+830585$.
All shifts are admissible and distinct.

At any rank with $s_j=1$ we have $j<Q$, so all four late marks
are one and cancel. The early difference of marks has magnitude
at most one. At $s_j=2$ the three differences together have
magnitude at most three. Thus the signed sum of lifts is integral
and satisfies (4) there. No entry vanishes and all entries have
the same sign. Applying the weighted projection (5) and the
upper bound on $M$ gives for $b=2^{-1/u}$
$$
              |F(b)|\ge\frac1{2M}
                \ge\frac{2^\lambda-3}{2^{1+S}}
                >\frac{\delta}{4}.                               \tag{3}
$$
Here $S<2$ and $\ln 2>2/3$.

## Why six terms suffice

Set $t=(\ln 2)/u$, $B=446380$, and write
$$
 U(t)=\exp(397056t)-\exp(-397056t),
$$
$$
 V(t)=\exp(-384204t)+\exp(-235235t)
             -\exp(-60771t)-\exp(446380t).
$$
The distance $h$ uses the halving count **of the cycle itself**.
It gives
$$
 F(b)=b^e\bigl(U(t)+b^hV(t)\bigr),\qquad
 b^h=2^{6-4\lambda}=\tfrac{64}{81}\exp(-4\delta\ln 2).
$$
For $k=0,1,2,3$ the integers
$$
 m_k=81\bigl((-397056)^k-397056^k\bigr)
      +64\bigl(384204^k+235235^k-60771^k-(-446380)^k\bigr)
$$
all vanish. Also $m_4=-951341079305215232409600$.

For one way to find such offsets, put $r=64/81$ and solve for a
rational $x$ with
$$
                z^2=1+\frac{r^2-1}{3x(1-x)}
$$
a rational square. Taking $x=121/376$ gives $z/r=1745/2112$.
Use an early pair of offsets $-1,1$ and two late pairs of
midpoints $(1-x)z/r,-xz/r$ and signed half-widths
$x/r,(1-x)/r$. Take midpoint plus half-width with positive sign
and midpoint minus half-width with negative sign. Multiplying
all six offsets by $397056$ gives the integers above. The four
integer identities suffice independently of this search.

Since $t<0.7/u$ and $\exp(Bt)<2$, Taylor's formula yields
$$
 \left|U(t)+\tfrac{64}{81}V(t)\right|
  \le\frac{|m_4|t^4}{81\cdot24}
       +\frac{6\exp(Bt)(Bt)^5}{120}
  <\frac{12\cdot10^{19}}{u^4}.
$$
Subtracting the constant term of each of the four exponentials
gives $|V(t)|\le4Bt\exp(Bt)$. Consequently
$$
         |(b^h-64/81)V(t)|\le 32B\delta/u<\delta/100.
$$
Using $0<b^e<1$ in (3) now proves (2).

## Finite arithmetic verification

The companion code uses only integer arithmetic and rational
comparisons. Run `python3 check_weighted.py` with assertions enabled.
The output includes the five scaled moments and counts $7921$
convergents in range, $3960$ above the lower endpoint.

Put $N=10^{4096}$. Construct rational bounds $R<\gamma<D$ with
$D-R<1/(100N^2)$ by using
$$
 \gamma=1+\ln(3/2)/\ln 2,\qquad
 \ln((x+1)/(x-1))=\sum_{j\ge0}\frac{2}{(2j+1)x^{2j+1}}
$$
for $x=5,3$. Multiplying the series by $2^P$ and rounding each
term down costs at most one per term. The omitted scaled tail is
less than one by the geometric bound checked in the code.

For any putative (2) in range, $|\lambda-R|<0.21/u^2$. Among the
continued-fraction convergents of $R$, take the last $a/b$ with
$b\le2u$. The code checks there is a subsequent convergent with
denominator $b'>2u$ by reaching a denominator greater than $2N$.
As $R$ lies between successive convergents,
$|R-a/b|\le1/(bb')<1/(2ub)$. If $n/u\ne a/b$, the determinant
bound gives
$$
    |n/u-R|>1/(2ub)\ge 1/(4u^2),
$$
a contradiction. The rank return proved $\gcd(n,u)=1$, so
$b=u$. For every convergent in the specified denominator range
with $a/b>R$ the code checks
$$
                     a/b-D>5\cdot10^{20}/b^4.
$$
This precludes (2) for cycles obeying (1). The finite certificate
is a check of rational inequalities, separate from the imported
period and irrationality bounds.

[log]: https://arxiv.org/abs/2610.28079v1
[hercher]: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf
