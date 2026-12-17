# Six biased binary sources give a density within 0.4 percent of uniform

**Proposed computer-assisted written theorem.** Use [Six](SIX.md), including its two certificate files. An additional calculation in [check_small.py](check_small.py) includes the first twelve levels with their actual sizes. This gives a useful quantitative version of the summability statement there.

Let \(\eta\) be the law on \(\mathbb Z_2\) obtained from iid shortcut parities of bias one third, with Fourier coefficients F on \(\mathcal D=\mathbb Z[1/2]/\mathbb Z\). Then
\[
            \boxed{\qquad \sum_{\xi\in\mathcal D\setminus\{0\}}
                           |F(\xi)|^6 < 1/250 .\qquad}             \tag{1}
\]
Take independent \(X_i\sim\eta\), six arbitrary binary units \(a_i\) and any binary integer b. The law of \(b+\sum_{i=1}^6 a_i X_i\) has a continuous density g relative to binary Haar probability, and
\[
                         \|g-1\|_\infty < 1/250 .
\]
In fact the nontrivial Fourier coefficients are absolutely summable with sum of magnitudes below \(1/250\), by Hölder and permutation of \(\mathcal D\) by each \(a_i\). Thus at every binary precision n the probability of **any** prescribed residue is between \(.996\cdot 2^{-n}\) and \(1.004\cdot 2^{-n}\). This uses six independent parity streams. No randomness hypothesis about the trajectory of a fixed ordinary integer is involved.

## 1. Retaining the initial levels

Keep the parameters of Six, including the positive upper constants \(C_h,D_r\) there in units of \(10^{-8}\), and put \(z=1/250\). For each \((h,r)\) write \(s_{h,r}\) for a certified upper bound on the sum of sixth powers at those indices from levels through twelve. Use the index \((-1,0)\) for level one alone. For \(N\ge2\), take
\[
             M^6=\max\left(z,\sum_{n=1}^N U_n\right).
\]
The upper bounds \(C_h M,D_r M\) from Six for the portion above level twelve remain valid. When including the lower levels, use
\[
 \begin{array}{ll}
    (C_h^6+250s_{h,0})^{1/6} & \text{at }r=0,\ h\ge0,\\[2mm]
    (D_r^6+250s_{h,r})^{1/6} & \text{at }r>0,
      h\in\{\lfloor\gamma r\rfloor,\lceil\gamma r\rceil\}
 \end{array}
\]
as coefficients of M. This follows by addition of sixth powers on disjoint sets. The two real boundary rows receive different corrections. Interior rows need no correction, since [Six (6)](SIX.md) applies to the entire sum. Use the same heat propagation up to \(H=4096\) with these corrected bounds rounded upwards in units of \(10^{-8}\). There are no corrections to the later boundary values. For the first level alone charge an additional \(250s_{-1,0}\) to the normalized sixth moment.

The extra calculation gives these bounds rounded up to millionths.

| Quantity | Upper bound |
|---|---:|
| First level, normalized | 0.342936 |
| Heat sum through row H minus one | 0.420345 |
| Separate floor costs through \(r_*=2584\) | 0.127289 |
| Squared norm at H | 0.304882 |
| Heat tail | 0.077919 |
| Entire normalized sum, including later floors | 0.968488 |

It follows that \(\sum_{n=1}^N U_n\le .97 M^6\), hence \(M^6=z\) for every N. Taking the increasing limit proves (1).

## 2. Checking the low levels

Running
```sh
python3 check_small.py
```
recomputes the mask and boundary bounds from Six and then performs the modified sum. For clarity we give error bounds for the new computation. Work in multiples of \(1/L\), with \(L=10^{18}\). To compute the powers of \(e(-1/4096)\), first approximate the argument \(2\pi/4096\) by a rational y from Machin's identity with 21 terms of each arctangent series. The argument error plus \(y^8/8!\) is below \(1/L\), as checked by fractions. Evaluating cosine through degree six and negative sine through degree seven, then truncating each coordinate, gives complex error below \(3/L\). The Taylor errors here use the alternating-series bound.

Each subsequent complex multiplication rounds the two coordinates with error at most \(1/L\) apiece. Thus through the first 4096 powers the error is at most \(30000/L\), by iterating the bound \((1+3/L)\,\mathrm{error}+5/L\) from zero. Evaluate the dyadic recursion
\[
 F(v/2^n)=\frac23 F(v/2^{n-1})
                     +\frac13 e(-j/2^n) F(j/2^{n-1}),\qquad
              j=3^{-1}v\bmod2^n
\]
for every residue at every level through twelve. Using \(|F|\le1\), the maximum complex error at each step is at most \((1+30000/L)\,\mathrm{error}+30005/L\). Allowing \(10^6/L\) more than covers this through twelve steps. The upper modulus uses integer square root plus one unit and this error allowance. The script sums exact sixth powers of these upper moduli on primitive residues at each index. The rest uses integer sixth-root comparisons, upward-rounded heat propagation and rational tail bounds as in Six.
