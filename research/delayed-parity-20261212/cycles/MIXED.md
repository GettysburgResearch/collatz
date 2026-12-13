# A positive density of failures of every mixed valuation identity

**PROPOSED, source-qualified written theorem.** Let \(x_i\) run through a positive primitive ordinary cycle of odd period p and minimum s, with \(2^{a_i}x_{i+1}=3x_i+1,\ a_i\ge1\). Here the hypothesis is **every** \(x_i<4s\). Use cyclic chronological indices, \((T^h a)_i=a_{i+h}\), \(\Delta_h=T^h-1\), and \(o(h)=p/\gcd(p,h)\) for the additive order of a shift. Then for some absolute \(\delta>0\), all sufficiently large s, and **every** h,k with \(o(h),o(k)\ge4\),
\[
  \boxed{\quad \#\{i:(\Delta_h\Delta_k a)_i\ne0\}\ \ge\ \delta p .\quad} \tag{1}
\]
Equivalently the difference between two valuation columns, separated by such an h, changes on a positive proportion of dates when displaced by any such k. The two shifts may coincide. There is no restriction on their angular separation. Section 6 proves the same conclusion with a larger order cutoff using only classical Diophantine bounds.

There is a four-column consequence. For any four dates \(t_1,\ldots,t_4\) with **pairwise differences of order at least 13**,
\[
 \#\{i:a_{i+t_1}+a_{i+t_2}\ne a_{i+t_3}+a_{i+t_4}\}\ge\delta' p          \tag{2}
\]
for an absolute \(\delta'>0\). A more detailed criterion is in §4.

For instance, in a cycle of prime odd period \(p\ge13\), any two translates on the two sides of a nondegenerate four-column identity must fail the identity frequently, even if the sums of their shift indices are different. This concerns valuation columns along a whole cycle. It does not give a Sidon property for the actual integers at a single date.

## Inputs and comparison

* We use [PR 229, ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md) for the lifted rank rotation and strict convexity. The only external Diophantine hypothesis needed here is \(\mu(\gamma)\le3\), \(\gamma=\log_2 3\), as stated by [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11). Its proof and reported formalization were not replayed here.
* [PR 234, EightShifts](https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/cycles/EightShifts.md) gives a single-shift conclusion for native valuations up to eightfold spread. We use its entropy lemma. The new points are to measure a **mixed** integer difference with a guaranteed sign, and to account for the exact number of bits or trits still needed when the rank translates wrap around p.
* [PR 234, PolynomialPackets](https://github.com/GettysburgResearch/collatz/blob/665bd5a71a13dfef0bcdb73124d44ce7efd2866a/research/integer-fibres-20261212/cycles/PolynomialPackets.md) forces two-dimensional entropy for a selected near-return lag. [PR 235, Difference](https://github.com/GettysburgResearch/collatz/blob/2afd0c294da4464481592de4910168cf8a9ca3c6/research/orbit-arithmetic-20261212/curvature/DIFFERENCE.md) separates ranks with small high-order differences for selected lags. The estimates here hold uniformly over shifts of the indicated orders. They do not imply those two stronger conclusions at selected lags.

## 1. Integer projections and their entropy

Throughout use bits for entropy. On the sorted ranks \(0\le r<p\), let \(Y_r=c_r x(r)\in[2s,4s)\), \(c_r=1+w_r\), \(w_r\in\{0,1\}\). Extend \(Y_{r+p}=2Y_r,\ c_{r+p}=2c_r\), and take w periodic. Write \(e=\sum_i a_i-p\). By ORDER,
\[
  \gcd(e,p)=1,\quad r_{i+1}=(r_i+e)\bmod p,\quad
  2Y_{r+e}=3Y_r+c_r,\qquad Y_{r+2}-2Y_{r+1}+Y_r\ge1
\]
for \(r\ge0\), where \(r_i\) is the fundamental rank at date i. Define \(b_i=1+\lfloor(r_i+e)/p\rfloor\). It takes values 1 and 2 with \(O(1)\) sum discrepancy from \(\gamma\) per date over any interval of at most p dates. Indeed \(\sum_i a_i/p=\gamma+O(1/s)\) by the product of cycle equations, and \(p\le4s\). The same product and the Diophantine hypothesis give \(p\ge s^{1/3-o(1)}\).

We recall the needed entropy lemma. For cyclic nonzero integers \(D_i\), with
\[
       2^{b_i}D_{i+1}=3D_i+F_i,\qquad |D_i|=O(s),\quad |F_i|=O(1),
\]
assume that each fixed bound B captures only \(o(p)\) dates with \(|D_i|\le B\). Let \(H_n\) denote entropy of a length-n block at a uniform date. Then for each fixed \(n\ge1\),
\[
                    \liminf H_n(b,F)/n\ \ge\ \gamma/3.               \tag{3}
\]
For clarity, for fixed \(0<\alpha<1/3\) start where \(R=|D_i|\) is large. On \(\lfloor R^\alpha\rfloor\) dates the magnitudes are comparable to R by the bounded discrepancy and accumulation of \(O(1)\) errors. They are distinct, since a repeat at distance j would give \(\|j\gamma\|\ll j/R\), contrary to \(\|j\gamma\|\gg_\epsilon j^{-2-\epsilon}\) for a small fixed \(\epsilon>0\). Equal words of length \(m=\lceil\log_3 R\rceil+C\) within this piece force equal starting values by divisibility of their difference by \(2^{\sum b}\gg3^m\), for C a sufficiently large absolute constant depending on the uniform bounds. Hence their entropy on uniform internal starts is at least \(\alpha\log_2 R-o(1)\). Partition each m-word into n-words and end fragments, averaging over the n offsets. Subadditivity and concavity give block entropy per date at least \(\alpha\gamma-o(1)\) for uniform starts in the piece. In detail, the mixture of the internal n-block laws at the \(m-n+1\) positions has mass per starting site at most \(1/(\lfloor R^\alpha\rfloor-m+1)\), so it enters the full uniform law with weight \(1-o(1)\). The end fragments cost \(O(n)\) bits per m-word. Greedily partition a lap into these pieces, using singleton dates below a large fixed threshold. These singletons and the last incomplete piece cost \(o(p)\) dates. Mix by concavity, take the threshold arbitrarily large, and let \(\alpha\) increase to \(1/3\). This is the argument of EightShifts §1.

## 2. Lifted grades at the wrap

Assume (1) fails along a sequence, with only \(o(p)\) nonzero mixed differences. For a shift h of order at least four, the four residues \(0,he,2he,3he\bmod p\) are distinct. A circular gap between two of them is at most \(p/4\). Thus a signed multiple of h by one, two or three has positive rank step at most \(p/4\). Replace both shifts by such multiples. The new mixed difference has \(o(p)\) nonzero dates too, by telescoping. Denote the new chronological shifts by u,v, and their steps by H,K with \(0<K\le H\le p/4\).

For \(d\in\{0,H,K,H+K\}\), write
\[
 I_i(d)=\lfloor(r_i+d)/p\rfloor,\qquad w_i(d)=w_{r_i+d},\qquad
 g_i(d)=I_i(d)+w_i(d).
\]
The physical tag of the lifted column is \(2^{g_i(d)}\). If \(d=t e\bmod p\) then
\[
 2^{b_i}Y_{r_{i+1}+d}=3Y_{r_i+d}+2^{g_i(d)},\qquad
              a_{i+t}=b_i+g_{i+1}(d)-g_i(d).                        \tag{4}
\]
Let B be the linear combination of these four columns with signs \(+,-,-,+\), retaining multiplicities. In particular
\[
      D_i=B(Y_{r_i+d}),\quad G_i=B(g_i(d)),\quad F_i=B(2^{g_i(d)}).
\]
Equation (4) gives the recurrence of §1 and
\[
               G_{i+1}-G_i=(\Delta_u\Delta_v a)_i.
\]
Thus the bounded integer sequence G changes on \(o(p)\) dates, so \(H_n(G)\le O(1)+o(1)\) for fixed n as \(s\to\infty\). The first term bounds the entropy of one initial value independently of n. Also \(D_i\ge HK\), by summing positive second differences over an \(H\times K\) rectangle.

Now use the binary identity \(2^{I+w}=1+g+Iw\) for \(I,w\in\{0,1\}\). Once the angular interval and G are given, the number of choices for F is bounded as follows, where \(\theta=r_i/p,\ x=H/p,\ y=K/p\).

| Interval of \(\theta\) | additional unknown | choices |
|---|---|---|
| \([0,1-x-y)\) | none | 1 |
| \([1-x-y,1-x)\) | \(w_i(H+K)\) | 2 |
| \([1-x,1-y)\) | \(w_i(H+K)-w_i(H)\) | 3 |
| \([1-y,1)\) | \(w_i(0)\) | 2 |

For the last row, the signed sum of the three wrapped w's equals \(G_i-B(I_i(d))-w_i(0)\). The whole n-word of intervals together with b has \(O(n+1)\) choices, by pulling the bounded list of phase cuts back under the rotation at each date. The interval frequencies are their lengths exactly by uniform rank. Hence
\[
 \frac{H_n(b,F)}n\le
   \frac{O(\log(n+1))}n+2y+\gamma(x-y)+o(1)
   \le\frac{O(\log(n+1))}n+\frac12+o(1).                            \tag{5}
\]
The final inequality uses \(0<y\le x\le1/4\). If \(HK\to\infty\), (3) contradicts (5) as \(\gamma/3>1/2\).

## 3. Bounded rank steps

In the remaining subsequence H,K can both be taken fixed. Put \(L=HK\), and let t be the chronological shift with rank step L. It is a bounded positive multiple of u and of v, so \(\Delta_t^2 a\) is zero except on \(o(p)\) dates. Hence \(\Delta_t a\) is zero except on \(o(p)\) dates too. Indeed where the next three second differences along t vanish, the four consecutive first differences are equal. As \(1\le a_i\le3\), their common integer value must be zero.

For completeness the single-shift contradiction needs no extra input. Use \(D_i=Y_{r_i+L}-Y_{r_i}\). Its minimum is at least \(Y_1-Y_0\ge p\), since the p increases of the first gap add up to that first gap. Use signs \(-,+\) on columns \(0,L\) in (4). The corresponding grade difference changes on \(o(p)\) dates, and F needs at most one extra bit on just \(L/p\) of the dates. Thus \(H_n(b,F)/n\le O(\log(n+1))/n+o(1)\), contradicting (3). This proves (1).

## 4. Reducing arbitrary additive quadruples to mixed differences

Translate the first date to zero, writing the chronological operator as \(P=1+T^a-T^b-T^c\). In this paragraph a,b,c denote shifts. Let \(P^*=1+T^{-a}-T^{-b}-T^{-c}\). The two operators commute and are adjoints, so have equal output norms on every input with the uniform cyclic \(L^2\) norm. By direct multiplication,
\[
 \begin{aligned}
  P+T^{a+c}P^*&=(1-T^b)(1-T^{a+c-b}),\\
  P+T^{a+b}P^*&=(1-T^c)(1-T^{a+b-c}),\\
  (1-T^a)(P-T^{b+c}P^*)&=(1-T^{2a})(1-T^{b+c-a}).
 \end{aligned}
\]
Thus (2) holds whenever at least one right side has both shift orders at least four. Indeed its norm on the valuation sequence is at least \(\sqrt\delta\) by integrality and (1), while at most four times the norm of the P output. Every entry of the latter is at most four in absolute value, so \(\delta'=\delta/256\) suffices.

If all pairwise differences have order at least 13, both b and c qualify. Should the first two right sides fail the test, the shifts \(a+c-b\) and \(a+b-c\) would have orders at most three. Their sum \(2a\) would then have order dividing six, forcing \(12a=0\), a contradiction.

The remaining cases include products involving order two or three. No argument here bounds the number of exact pair coincidences at a specific launch. The single-date and long-orbit problems remain distinct.

## 5. Unbounded excursions on a vanishing proportion of dates

Here is a version for cycles with only \(o(p)\) visits at or above \(4s\), with those heights unrestricted. Define \(A=\sum_i a_i,\ g=\gcd(A,p)\), and
\[
              \sigma(h)=\min_{1\le j\le3}\|jh A/p\|_{\mathbb R/\mathbb Z}.
\]
The conclusion (1) holds, with an absolute positive lower fraction in the limit, whenever
\[
                     s\,\sigma(h)\sigma(k)\ge200p .                \tag{6}
\]
This suffices for every h with \(\sigma(h)>0\) and all but \(o(p)\) choices of k, uniformly in such h. Indeed \(\sigma(h)\ge g/p\) when positive. The phases \(kA/p\bmod1\) form a grid repeated g times, so for fixed h the number failing (6) is \(O(g+p^3/(sg))=o(p)\). Here \(p/g\to\infty\) by \(A/p\to\gamma\), and \(p^2=o(s)\) by [GROUPED](GROUPED.md), using the classical Subspace Theorem. Only \(O(g)\) shifts h have \(\sigma(h)=0\).

**Proof.** Suppose instead that there is a sequence with (6) and \(o(p)\) nonzero mixed differences. As in §2 take signed multiples u,v with multipliers of magnitude at most three and \(x=\{uA/p\},y=\{vA/p\}\) satisfying \(0<y\le x\le1/4\), interchanging the shifts if necessary. Then \(R=sxy\ge200p\) and \(\Delta_u\Delta_v a\) remains nonzero only on \(o(p)\) dates.

Start at \(x_0=s\), use \(\theta_i=\{iA/p\}\), \(b_i=\lfloor(i+1)A/p\rfloor-\lfloor iA/p\rfloor\) and write
\[
 \begin{split}
  g_i &=1+\sum_{j<i}a_j-\lfloor iA/p\rfloor,\\
  Y_i &=2^{g_i}x_i=2s\,2^{\theta_i+E_i},\\
  E_i &=\sum_{j<i}\log_2(1+1/(3x_j))-i(A/p-\gamma), \qquad |E_i|\le p/s.
 \end{split}
\]
All these arrays extend periodically from \(0\le i<p\). Mark any date with \(x_i\ge4s\) or \(\theta_i\) within \(2p/s\) of a phase endpoint, in total \(o(p)\) dates by the same grid count. Away from marks \(g_i=0,1\). At marks \(g_i\le2\), possibly arbitrarily negative.

For \(t=0,u,v,u+v\) put \(d=\{tA/p\}=0,x,y,x+y\), respectively. Use lifted columns \(2^{I_i(d)}Y_{i+t}\), with \(I_i(d)=\lfloor\theta_i+d\rfloor\), and lifted grades \(g_i(d)=I_i(d)+g_{i+t}\). The two identities (4) hold with these columns and grades by subtraction of floors. Thus the same signed \(D_i,G_i,F_i\) have the recurrence in §1 and the sparse grade changes of §2. The F's are uniformly bounded even on marks. Most importantly
\[
 D_i=2s\,2^{\theta_i}(2^x-1)(2^y-1)+O(p),\qquad
                         R/2\le D_i\le20R .
\]
Indeed every column is \(2s\,2^{\theta_i+d+E_{i+t}}\). Each error is at most \(12p\) for large s, and \(2(\ln2)^2>0.8\). This replaces the use of strict convexity.

Take \(T_0=\lfloor R^{0.32}\rfloor=o(p)\). On any \(T_0\) consecutive dates the values of D are distinct. The real discrepancy calculation of §1 applies to dyadic values as well, since a repeat at distance j gives \(\|j\gamma\|\ll j/R\) and \(3\cdot0.32<1\). Set \(m=\lceil\log_3(128R)\rceil\). All but \(o(p)\) length-m windows have all four columns unmarked at both endpoints and only \(o(m)\) marks and changes of G inside, by averaging with a cutoff tending sufficiently slowly to zero. Some \(T_0\) consecutive starts therefore contain at least \(T_0/2\) good windows.

Count the words of \((b,F)\) on these windows. The n-word cut count in §2 now costs \(O(m+1)\) choices, with the same proof for rotation by \(A/p\). The relative frequencies of the four angular intervals differ from their lengths by \(o(1)\) uniformly over starting phases and cuts. Indeed the geometric sum for each fixed nonzero Fourier mode divided by m tends to zero since \(A/p\to\gamma\) irrational. Interval uniformity follows by approximation on a fixed fine grid. The clipped G values in \([-16,16]\) change \(o(m)\) times, costing \(2^{o(m)}\) choices. These give the correct values wherever no column is marked. Record marks and their underlying grades at the same cost. In any column the grade falls by at most one per date. On a run of r marks the first grade is between \(-1\) and 2, and the total excess of the ensuing increments over \(-1\) is at most \(r+3\), so the composition bound costs \(O(1)^r\). Other grades at dates meeting a mark can be given explicitly. The wrap table on the remaining dates leaves at most \(2^{(1/2+o(1))m}\) words in total.

Each such word recovers the initial D within this interval of starts. Indeed its endpoints are integers, so a repeated word would force a difference divisible by \(2^{\sum b}\ge3^m/2\), hence zero by the size bound. This contradicts the distinctness just proved, since \(\log_2(T_0/2)/m\to0.32\gamma>1/2\).

This argument also extends §4 whenever at least one right-hand mixed pair satisfies (6). Apply the operator identities to the array with all valuations above three replaced by one. This changes at most \(o(p)\) entries, because each such departure needs \(x_i\ge4s\). The support bounds for every fixed four-term translate combination change by at most \(o(p)\), uniformly in the shifts, and the norm comparison once again uses bounded values.

## 6. Removing the recent irrationality-exponent assumption at growing orders

The positive-density conclusions for **all shifts of sufficiently large order** already follow from classical finite Diophantine type. In particular, no proposed preprint bound is needed when both shift orders in (1), or all six pairwise orders in (2), tend to infinity.

To see this, take any finite \(\mu\ge2\) such that \(\|t\gamma\|\gg_\epsilon t^{1-\mu-\epsilon}\) for each \(\epsilon>0\). Such a constant follows from the classical [Baker–Wüstholz bound as in ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md#why-the-finite-hypothesis-holds-for-large-minima). Fix an integer
\[
                         M\ge4,\qquad 2/M<\gamma/\mu .
\]
Then (1) holds whenever both orders are at least M. In (2) it suffices that all pairwise orders exceed \(2(M-1)^2\). Indeed, if both auxiliary shifts \(a+c-b,\ a+b-c\) have orders at most \(M-1\), the order of their sum \(2a\) is at most \((M-1)^2\).

The product identity now gives \(p\ge s^{1/\mu-o(1)}\). Run §1 with \(\alpha<1/\mu\), obtaining \(\gamma/\mu\) on the right of (3). In §2 the first M multiples including zero give signed multipliers of size at most \(M-1\) with normalized steps \(0<y\le x\le1/M\). The upper cost in (5) drops to \(2/M\), still strictly below the lower bound. Section 3 is unchanged. In the sparse-excursion case of §5 use the minimum over \(1\le j<M\) in \(\sigma\) and replace \(0.32\) by any fixed \(\alpha\) with \(2/M<\alpha\gamma<\gamma/\mu\). The same counting proof works, including the \(o(p)\) exceptional choices of k uniformly for h of winding order at least M. This last version still uses the ordinary Subspace Theorem for the period upper bound. No explicit small value of M is claimed from classical finite type.
