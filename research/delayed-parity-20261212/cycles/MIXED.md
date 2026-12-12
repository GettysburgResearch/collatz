# A positive density of failures of every mixed valuation identity

**PROPOSED, source-qualified written theorem.** Let \(x_i\) run through a positive primitive ordinary cycle of odd period p and minimum s, with \(2^{a_i}x_{i+1}=3x_i+1,\ a_i\ge1\). Here the hypothesis is **every** \(x_i<4s\). Use cyclic chronological indices, \((T^h a)_i=a_{i+h}\), \(\Delta_h=T^h-1\), and \(o(h)=p/\gcd(p,h)\) for the additive order of a shift. Then for some absolute \(\delta>0\), all sufficiently large s, and **every** h,k with \(o(h),o(k)\ge4\),
\[
  \boxed{\quad \#\{i:(\Delta_h\Delta_k a)_i\ne0\}\ \ge\ \delta p .\quad} \tag{1}
\]
Equivalently the difference between two valuation columns, separated by such an h, changes on a positive proportion of dates when displaced by any such k. The two shifts may coincide. There is no restriction on their angular separation.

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
