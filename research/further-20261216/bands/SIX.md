# A finite sixth moment at bias one third

**Proposed computer-assisted written theorem.** We use the elementary heat estimate of [Heat](../pressure/HEAT.md), whose finite inequality is checked in [Heat.lean](../pressure/Heat.lean), and two finite computations [certify_masks.cpp](certify_masks.cpp) and [check_six.py](check_six.py). The proof of the sixth moment given here does not require a Diophantine estimate. This is the pressure question at six in [PR 243, Loops][loops] and [Bootstrap][bootstrap]. We use the frequency packets of [Packets][packets], the lift loss idea of [Fair](../pressure/FAIR.md), and the exceptional centers of [Exceptional][exceptional].

The main change is to **sum over all dyadic levels** for each pair of integer parameters of a packet. Away from its two boundaries the resulting amplitudes satisfy a one-dimensional binomial heat inequality. At the boundaries we use an explicit loss for twelve bits, first on all lifts of an individual input, then at a succession of dates forced by integrality or divisibility. The small set of short boundaries requires retaining the trit stride in a lift.

## 1. Result

Let \(T(x)=(3^e x+e)/2,\ e=x\bmod2\), and give the binary starting value X the law \(\eta\) whose successive shortcut parities are independent with probability \(1/3\) of one. Each word of length n specifies one residue modulo \(2^n\), since opposite lifts give opposite next parities. Write
\[
 e(t)=\exp(2\pi\mathrm i t),\quad
 F(x)=\mathbb E_\eta e(xX),\qquad x\in\mathbb Z[1/2]/\mathbb Z,
 \quad U_n=\sum_{\operatorname{ord}x=2^n}|F(x)|^6.
\]
The claim is
\[
                   \boxed{\displaystyle\sum_{n\ge1}U_n<\infty.}     \tag{1}
\]
In particular the exponent \(A_6(1/3)\) of [Additive][additive] is zero, since its finite moment is \(1+\sum_{n=1}^N U_n\). This implies absolute continuity with an \(L^2\) density of a sum of three independent such sources, by Plancherel. The result concerns a law on binary integers. It does not establish convergence of an individual ordinary launch.

Use \(\gamma=\log_2 3\) below. All bounds needed to verify the proof can be replayed by
```sh
python3 check_six.py
```
with Python 3.10 or later and g++ supporting C++17 and the signed 128-bit integer extension. Sections 7 and 8 specify exactly what is computed, including the rounding bounds.

## 2. The masks

For a length t word \(e_i\) in chronological order, put
\[
     Q_i=\sum_{l<i}e_l,\qquad
     D_t=\sum_{i<t} e_i2^i3^{Q_t-Q_{i+1}},\qquad
     T^t X=(3^{Q_t}X+D_t)/2^t .
\]
For dyadic characters, write division by three as the unique division in that group. Define
\[
 P_{t,q}(x)=\mathbb E[1_{Q_t=q}e(-3^{-q}x D_t)],\quad
 G_t(x)=\sum_q|P_{t,q}(x)|,\quad \beta_{t,q}=\Pr(Q_t=q).
\]
All word probabilities below use independent Bernoulli bits of parameter \(1/3\). Taking the remaining parities as a fresh source gives
\[
       F(x)=\sum_q P_{t,q}(x) F(2^t3^{-q}x),\qquad
       |F(x)|^6\le G_t(x)^5\sum_q|P_{t,q}(x)|\,|F(2^t3^{-q}x)|^6 .
                                                                     \tag{2}
\]
The formula includes arbitrary t. In particular one step gives
\[
                    |F(x)|\le\tfrac23|F(2x)|+\tfrac13|F(2x/3)| .
                                                                     \tag{3}
\]

For use in the mask estimates, allow a phase \(x=(a,u)\) with real \(-1/2\le a\le 1/2\) and trit \(u\in\mathbb Z_3\). For \(z\in\mathbb Z[1/3]\) evaluate the character at z by
\[
                   e(a z-\{u z\}_3) ,
\]
where the braces denote the representative modulo \(\mathbb Z_3\) in \([0,1)\cap\mathbb Z[1/3]\). Thus the definition of \(P_{t,q}\) uses \(z=-D_t/3^q\). Taking u equal to the centered dyadic a gives the original character. Indeed the rational \(az-\{az\}_3\) is dyadic and gives the required division. More generally one may multiply both coordinates by \(2^t3^{-q}\), then reduce by the same element of \(\mathbb Z[1/3]\) in both places, making u trit integral and a centered. This preserves the character on \(\mathbb Z[1/3]\) because any element of that ring has its real and trit fractional parts equal. Either centering convention at a half gives the same result in this quotient.

Concatenation, grouping the prefix by its count, gives for all these phases
\[
 G_{t+b}(x)\le\sum_q |P_{t,q}(x)|\,G_b(2^t3^{-q}x)\le G_t(x)\le1.
                                                                     \tag{4}
\]
This follows also by writing \(D_t/3^{Q_t}=\sum_{i<t}e_i2^i3^{-Q_{i+1}}\). If m is any nonnegative integer congruent to \(-u\bmod 3^k\), then \(P_{t,k}\) uses the ordinary exponential \(e(-(a+m)D_t/3^k)\). Appending one bit gives the finite recursion used in the certificate,
\[
 P_{t+1,k}=\frac23 P_{t,k}
       +\frac13 e(-2^t(a+m)/3^k)P_{t,k-1},\qquad P_{0,0}=1 .     \tag{5}
\]
Missing entries are zero.

## 3. The two boundaries of a packet

Let \(N\ge2\) and \(M=(\sum_{n=1}^N U_n)^{1/6}\). Center each primitive dyadic \(x=v/2^n\) at level \(2\le n\le N\) and write
\[
 v=3^r m,\qquad 3\nmid m,\qquad
 \ell=2+\lfloor\log_2 |m|\rfloor,\qquad h=n-\ell .
\]
Here m is odd, with either sign. Thus \(|m|/2^\ell\in[1/4,1/2)\). Necessarily \(h\ge\lfloor\gamma r\rfloor\). Let \(f_{h,r}\) be the sixth root of the sum of \(|F(x)|^6\) over these x at the indicated pair of indices, **including all n in the range**. Extend by zero off the feasible set.

If \(r>0,\ h>\lceil\gamma r\rceil\), then \(|x|<1/4\) and its numerator is divisible by three. Thus \(2x\) and \(2x/3\) are centered already, and in both cases m stays fixed. Each map is injective on the indicated set including across n. As \(h\ge3\) here, both images have level at least two. Minkowski applied to (3) gives
\[
           f_{h,r}\le \tfrac23 f_{h-1,r}+\tfrac13 f_{h-1,r-1}.   \tag{6}
\]
The required input values are at the following two boundaries.

* At \(r=0\), x is a trit unit and \(2^{-h-2}\le |x|<2^{-h-1}\).
* At \(r\ge1\), both \(h=\lfloor\gamma r\rfloor\) and \(h=\lceil\gamma r\rceil\) have \(1/8<|x|<1/2\). We give the same upper bound for each of these two rows.

Write \(C_h,D_r\) for positive constants giving the respective bounds \(C_h M,D_r M\) when the boundary sums are restricted to \(n>12\). We establish these bounds next. The lower levels will be included in §6.

## 4. Short-boundary estimates by a twelve-bit computation

Use \(B=12\). A phase \((a,u)\) is called active if \(|a|\ge1/8\) or u is a trit unit. The first part of the integer certificate proves the following bounds.
\[
 \begin{aligned}
     &G_B(a,u)\le 37/100 &&\text{at every active phase},\\
     &\sup_{1/8\le |a|\le1/2}G_{22}(a,0)\le35/1000,\qquad
        &&\sup_{u\in\mathbb Z_3^\times}G_{21}(0,u)\le75/10000 .
 \end{aligned}                                                     \tag{7}
\]
It also gives upper bounds at shorter lengths in these last two suprema.

For any one boundary set, use (2) at \(t=B\) and sum first over the incoming frequencies x for each fixed q and each fixed
\[
                 y=2^B3^{-q}x,\qquad x=(3^q y+j)/2^B
\]
with j integral and both frequencies centered. Since \(n>B\), y is nonzero of level \(n-B\). We need an upper bound for
\[
     \sum_{q=0}^B\ \,\sup_y
           \sum_{\substack{2^B3^{-q}x=y\\x\ {\rm on\ boundary}}}
                    G_B(x)^5 |P_{B,q}(x)| .                       \tag{8}
\]
The sixth root of this bound works as the boundary constant, because \(\sum_y|F(y)|^6\le M^6\) on the levels used here. The y suprema can be taken separately for every q.

The trit condition on x gives a useful stride. If \(v_3(x)=r\), then j is divisible by \(3^{\min(q,r)}\). If \(q>r\), it is not divisible by \(3^{r+1}\). For \(r\ge8\) use only divisibility by \(3^{\min(q,8)}\). Section 7 specifies an upper sum for (8) using exactly these restrictions. The output called left gives the bound for \(r=0\) from \(h=0\) to 21. The output called right gives the bound for \(1\le r\le7\) and then all \(r\ge8\). For example for \(r=0,\ h=0\) the bound is \(15339225/2^{29}\). For the boundary with \(r=1\) it is \(2891944/2^{29}\). These are bounds before taking sixth roots.

## 5. Bounds at the longer boundaries

Write
\[
  R_t=\sup_{1/8\le |a|\le1/2}G_t(a,0),\qquad
            W_t=\sup_{u\in\mathbb Z_3^\times}G_t(0,u).
\]
They decrease weakly in t by (4). We provide an explicit recurrence. Take \(n=j+B\) and \(1\le i\le j\). Put \(\rho=37/100\). Then
\[
 \begin{aligned}
 R_n&\le\rho R_i+(1-\rho)
  \Pr\left\{Q_j\le .631(i-.8)\ \text{or}\ Q_j\ge .63j\right\},\\
 W_n&\le\rho W_i+(1-\rho)
                 \Pr\left\{Q_j\ge .63(j-i+3)\right\}.            \tag{9}
 \end{aligned}
\]
In both formulas \(Q_j\sim\operatorname{Bin}(j,1/3)\). All decimals in the estimates denote exact rationals.

To see this apply (4) at i. After the prefix, use individual bits until the first active phase at a date from i through j, inclusive. There the remaining mask is at most \(\rho\) by (7). If none occurs use one. These bounds are valid by successive conditioning on each revealed count or bit. In the excess above \(\rho G_i\) we may replace the weights \(|P_{i,q}|\) by \(\beta_{i,q}\), so the probability is bounded using the original iid bits.

Let \(a_l\) be the real coordinate at date l after reduction of \(2^l3^{-Q_l}x\). At an inactive phase the next multiplication by \(2\) or \(2/3\) needs no reduction at either place, since the real absolute value is below \(1/8\) and the trit coordinate is divisible by three. In the first case of (9) put \(L_l=2^l3^{-Q_l}a-a_l\), an ordinary integer since the initial trit coordinate is zero. In the absence of activity,
\[
                 L_j=2^{j-i}3^{Q_i-Q_j} L_i .
\]
If \(L_i=0\), the bound \(|a_j|<1/8\) gives \(3^{Q_j}>2^j\). Otherwise \(3^{Q_j-Q_i}\mid L_i\) and
\[
             3^{Q_j}\le 2^{i-1}+3^{Q_i}/8,\qquad
             3^{Q_j}\le(4/7)2^i.
\]
Since \(.63<1/\gamma<.631\) and \(4/7<2^{-.8}\), this proves the first assertion.

For the second case, \(I_l=3^{Q_l}a_l\) is integral and nonzero if \(Q_l>0\), by the unit initial trit coordinate. If \(Q_l=0\) the trit coordinate is still a unit and the phase is active. Thus no activity implies \(I_i\ne0\), \(I_j=2^{j-i}I_i\), forcing \(3^{Q_j}\ge2^{j-i+3}\). This proves (9).

Section 8 implements (9) and proves
\[
                   R_t,W_t\le(10/t)^{6/5}\qquad(t\ge22).          \tag{10}
\]
It keeps sharper bounds at the individual lengths used in the finite part.

Here is how to use them at either boundary. At \(r=0\) use (2) with \(t=h\) when \(h\ge12\). The map to y at each q is injective since the real interval has length at most \(2^{-h}\), with strict upper bounds on both absolute values. The image is nonzero. We have
\[
 G_h(x)\le W_h+2\pi|x|\,\mathbb E(D_h/3^{Q_h})
             \le W_h+.63(7/9)^h
\]
using \(\mathbb E(D_h/3^{Q_h})=((14/9)^h-1)/5\) by the word formula. Thus
\[
                C_h=(W_h+.63(7/9)^h)^{5/6}                      \tag{11}
\]
is admissible, using \(|P_{h,q}|\le\beta_{h,q}\) and summing over q after the injection.

At the other boundary we may use any \(t\le3r/2\). Again the map to y at each q is injective, since equal outputs would imply that \(2^t(x-x')\) is integral and divisible by \(3^r\), while its magnitude is less than \(2^t<3^r\). Every such x has level greater than t. For \(q\le r\) the phase in \(P_{t,q}(x)\) is purely real. Taking t equal to r or \(\lfloor 3r/2\rfloor\) gives the two admissible choices
\[
              D_r=R_r^{5/6},\qquad
              D_r=(R_t+\exp(-2t/9))^{5/6}.                       \tag{12}
\]
For the second use Hoeffding for \(Q_t>r\) with \(r\ge 2t/3\). In (11)–(12) the letters for a boundary bound denote one possible choice. We take the smaller of the verified bounds when several are available.

## 6. Summing the heat estimate

Fix \(H=4096\). Use the verified upper values in §8 for \(C_h\) through H and \(D_r\) through the last r with \(\lceil\gamma r\rceil\le H\), namely \(r_*=2584\). Thereafter use
\[
                           C_h=11/h,\qquad D_r=10/r .
\]
Indeed (10)–(12) suffice by subadditivity of the power \(5/6\), since \(.63(7/9)^h\le h^{-2}\) for \(h\ge H\).

Use the majorant \(v_{h,r}\) from [Heat](../pressure/HEAT.md). At \(r=0\) set \(v_{h,0}=C_h\). For \(r\ge1\) set v to zero below \(h=\lceil\gamma r\rceil\), equal to \(D_r\) at this h, and propagate by equality in (6) above this h. The separate row \(h=\lfloor\gamma r\rfloor\) at each positive r is charged an additional \(D_r^6\). In using (6) for h above the ceiling neither parent is a separate floor value, so this accounts for every index.

For completeness let \(E_h=\sum_r v_{h,r}^2\), and \(A_h=\sum_r(v_{h,r}-v_{h,r-1})^2\) extending by zero. Put \(I_h=C_h^2+\sum_{r:\lceil\gamma r\rceil=h,\,r>0}D_r^2\). Then
\[
      E_{h+1}\le E_h-2A_h/9+I_{h+1},\qquad
      Z_h=E_h+\sum_{l>h} I_l,\qquad Z_{h+1}\le Z_h-2A_h/9.
\]
Summing differences of squares to a maximum from both directions gives
\(\|v_h\|_\infty^4\le A_h(4E_h-A_h)/4\) by Cauchy–Schwarz. Consequently
\[
 \sum_r v_{h,r}^6\le E_h^2 A_h(1-A_h/(4E_h))
                     \le\tfrac32(Z_h^3-Z_{h+1}^3) .
\]
For the last inequality, with \(t=2A_h/(9Z_h)\in[0,1]\), the middle expression is bounded by \(Z_h^2 A_h(1-t)\). Use \(3t(1-t)\le1-(1-t)^3\). Zero rows have zero contribution. Thus the heat tail from H is at most
\[
                \tfrac32(E_H+121/H+100/r_*)^3 .
\]
The additional floor tail for \(r>r_*\) is at most \(10^6/(5r_*^5)\), by integration.

The finite computation gives
\[
       \sum_{h,r}v_{h,r}^6+\sum_{r\ge1} D_r^6\le 0.271368.         \tag{13}
\]
To incorporate the omitted levels suppose \(M\ge10^6\). At levels through twelve there are fewer than \(2^{12}\) nonzero characters and each modulus is at most one. All their boundary indices have \(h,r\le12\), where the upper constants in the computation are at least \(.01\). Thus on including these levels the bounds \(1.001 C_h M\) and \(1.001 D_r M\) are valid. By (6) we have \(f_{h,r}\le 1.001 M v_{h,r}\) on the propagated region. Add the floor costs and the omitted level one, to get
\[
             M^6\le 1+(1.001)^6\cdot 0.271368 M^6 .
\]
This contradicts the assumed size of M, proving (1) by uniform boundedness.

## 7. Checking the finite masks

[certify_masks.cpp](certify_masks.cpp) uses integer multiples of \(1/U,\ U=2^{29}\). We describe the numerical enclosure in detail.

**Complex recurrence.** For rational arguments the function `phase` reduces to the nearest quadrant and computes cosine through degree ten and sine through degree eleven on \([-\pi/4,\pi/4]\). It uses \(843314856=\lfloor U\pi/2\rfloor\), checked by Machin's identity with alternating-series errors in the Python file. The argument error is at most \(2/U\). Taylor remainders are below \(1/U\) since \((.8)^{12}/12!<1/U\). Each coefficient and each fixed-point multiplication is truncated with error at most \(1/U\). In the Horner evaluation the squared argument has magnitude below one. Each exact partial polynomial in that evaluation has modulus at most two, even bounding the absolute coefficients. Thus computing the square with a truncation error at most \(1/U\) and one Horner step with a further multiplication and coefficient truncation adds at most \(4/U\) per step to the propagated absolute error. The last sine multiplication adds at most \(1/U\). Including argument and remainder errors, the Euclidean error of the complex result is below \(50/U\).

An angle may be formed by multiplying two such approximations to unit complex numbers with both coordinates truncated. The complex error is below \(110/U\). Starting from exact values, the largest complex error in (5), propagated one step, is at most
\[
                   (1+110/U)\,\mathrm{error}+120/U.
\]
This uses \(|P_{t,k}|\le1\) and allows separately for truncating the complex product and the division by three. Through 22 steps the error is below \(10000/U\). The function `upper_norm` uses the integer ceiling square root of the sum of squared fixed-point coordinates, then adds these 10000 units. Its floating point seed is corrected in both directions by exact comparisons. The signed products of bounded fixed-point components use 64 bits, with magnitudes of inputs below \(2U\) and of the two-product combinations below \(8U^2\). The angle numerator in the reduction to a fixed-point argument and the moment-error numerators use signed 128-bit integers. In the phase calls the largest denominator is at most \(3^{22}2^{20}\). All unused powers of three in the fixed array are also below \(3^{32}\).

**Interpolation in the real coordinate.** For each k, fixed trit data, and a real grid interval of length \(1/L\), linear interpolation of the complex values in (5) has sup error at most
\[
        (2\pi)^2 (8L^2)^{-1}
                  \mathbb E[1_{Q_t=k}(D_t/3^k)^2] .
\]
This follows by the second derivative bound, or by applying the real bound to each real projection. The sum over k is bounded by \(5L^{-2}\mathbb E(D_t/3^{Q_t})^2\), where the square is inside the expectation. The Python calculation verifies second moments below 6827 through length twelve and below 214000000 through length 22 by the exact append recurrence. Thus one may take the larger of the two endpoint sums of upper moduli and add this error for the whole sum. For one grade take its own larger endpoint value plus the same error, capped at the upper bound on its probability. All conversions of these positive errors and probabilities to fixed-point upper values use ceilings.

**Two pure phases.** To check \(R_t\) at \(10\le t\le22\), set \(m=0\) in (5) and sample \(a\in[1/8,1/2]\) with \(L=2^{20}\). Negation conjugates the mask. Use the interpolation just given. For \(W_t,\ 12\le t\le21\), take \(a=0\) and all m modulo \(3^{13}\) prime to three. Grades above thirteen are bounded by their full binomial probabilities. Smaller grades use only m modulo \(3^k\) for the corresponding k, as follows from (5). The outputs of these tests at \(t=22,21\) respectively are 18394230 and 3976432 in units \(1/U\).

**Active masks and lifted columns.** In `gate_table` take \(L=8192\), the nonnegative real coordinate through \(1/2\), and every m modulo \(3^8\), bounding the grades above eight by their binomial probabilities. Use the same interpolation. Include every real interval for trit units and all intervals in \([1/8,1/2]\) otherwise. The upper bound for the active sum of moduli is \(196346238/U\), proving (7).

For each included interval record upper bounds on \(G_B^5|P_{B,q}|\) by multiplication with upward rounding, separately for each q and each \(\min(v_3(m),8)\), with zero assigned order eight after truncation. Maximize over the m at that truncated order. For negative intervals reflect to the positive side, justified by simultaneous negation. Thus these tables dominate each required term.

To sum a lifted column for (8), put \(S=L/2^B=2\) and write the bin of x as
\[
                     k=\lfloor Lx\rfloor
                        = Sj+\lfloor S3^q y\rfloor .
\]
There is at most one x of a fixed incoming column in any bin. Keep every bin whose closed interval meets the required absolute-value range for \(r=0\). For \(r\ge1\) the range is strictly above \(1/8\). Group the bins by residue modulo \(S3^{\min(q,r,8)}\). If \(r<8\) and \(q>r\), one of the three subresidues modulo three times this modulus is excluded by the order of j. In that case sum the two largest subresidue sums. Maximize over the parent residue, then sum over q. The resulting upper bound is exactly the calculation in `gate_bound`.

## 8. Checking the remaining bounds and the heat sum

[check_six.py](check_six.py) uses integer ceilings and rational comparisons. It first checks (7). For (9) use Hoeffding's one-sided bound \(\exp(-2b^2/j)\) for deviation b in the required direction, and one when the threshold is on the wrong side of the mean. The exponential upper bound is computed by
\[
               \exp(-x)\le(1+x/256)^{-256}\qquad(x\ge0)
\]
and repeated upward-rounded squaring, in units \(10^{-15}\).

Begin at n equal to 22 with the bounds in (7), using monotonicity. On the mesh stepping from n to \(n+\max(1,\lfloor n/30\rfloor)\) until at least 200000, take the better of the previous bound and every (9) bound with i an earlier mesh point at most \(n-B\). Between mesh points use the left bound. The test for (10) on each interval uses this bound at its right endpoint.

For \(n\ge200000\) take \(i=\lceil.45 n\rceil,\ j=n-12\) in (9). Each deviation there exceeds \(j/84\), using \(j\ge .999n,\ i\le .451n\). The union tail is at most \(2\exp(-n/3600)\le n^{-2}\), with the latter checked at 200000 and then by monotonicity of the ratio. Since \(.37<.98(.45)^{6/5}\), the recurrence proves (10) by induction.

At each boundary take the smaller applicable bound described in §§4–5 using the finite pure profiles through lengths 21 or 22, then the mesh estimates. For \(D_r\) use the first choice of (12) starting at ten and also the second when \(\lfloor3r/2\rfloor\ge22\). Round boundary amplitudes up to multiples of \(10^{-8}\) by integer sixth-root comparisons. Every interior update (6) is rounded up in the same units, maintaining domination by induction. Integer bit lengths of \(3^r\) give the ceilings of \(\gamma r\) exactly. The certificate gives the following bounds, rounded up to millionths.

| Quantity | Upper bound |
|---|---:|
| Propagated sixth-power sum through row H minus one | 0.192314 |
| Separate floor costs through \(r_*\) | 0.008119 |
| Squared norm \(E_H\) | 0.293384 |
| Heat tail | 0.070936 |
| Full bound (13), rounded only after summing all costs | 0.271368 |

The finite calculations certify mask and heat inequalities. They do not test an asymptotic by sampling large random inputs.

[loops]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/LOOPS.md
[bootstrap]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/BOOTSTRAP.md
[packets]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/PACKETS.md
[exceptional]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/EXCEPTIONAL.md
[additive]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/ADDITIVE.md
