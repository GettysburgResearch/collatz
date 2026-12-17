# A four-offset exception forces a future drop below a square root

**Proposed written theorem.** Use the assumptions of [Band](BAND.md). Write \(x_n\) for the odd states and \(C_n\) for the offsets of a fixed positive odd launch X. There exists \(\delta_X>0\) such that for any sufficiently late \(0<n_0<n_1<n_2<n_3=N\) we have
\[
 \boxed{\quad
     \min_{j>N} x_j\ge\sqrt{x_N}
     \quad\Longrightarrow\quad
     \log_2\operatorname{sf}\!\left(\prod_{i=0}^3 C_{n_i}\right)
                                        \ge\delta_X N .\quad}    \tag{1}
\]
In particular every sufficiently late terminal date at which the odd state is minimal on the remaining path has this lower bound, regardless of the preceding dates.

Write
\[
   \alpha=\liminf_n\frac{\log_3 x_n}{n},\qquad
   \beta=\limsup_n\frac{\log_3 x_n}{n}.
\]
If there is a sequence of four-date products with log squarefree part \(o(N)\), then
\[
                  \beta>1/8,\qquad \beta>60\alpha,
                   \qquad \alpha<1/160.                        \tag{2}
\]
Thus the lower bound in (1) holds without the future-minimum condition on any orbit where \(\log x_n/n\) converges. The result permits a divergent orbit with large variations of growth.

## 1. Real approximation on the curve

Take any sequence with log squarefree part \(o(N)\). The path is injective by [Private](../offsets/PRIVATE.md). Use [Mixed](../offsets/MIXED.md) and [Curve4](../words/CURVE4.md) to pass to a subsequence on a fixed polynomial curve. Keep the notation of Band and put
\[
 \begin{gathered}
   b=d_3,\quad m=m_3,\quad e=b-m,\quad q=q_{33},\quad w=e-q,\\
   z_j=2^{A_j}x_j/3^j,\qquad
   \xi=\lim_j z_j>X,\qquad z_N=P_3(t),\quad t\to\tau\ne0.
 \end{gathered}
\]
By Band and [Binary](BINARY.md), \(e\ge q>b/8\) and \(b\ge101\). Set
\[
 k=\operatorname{ord}_\tau(P_3-\xi),\quad
 \gamma=\log_2 3,\quad r=1-\theta/\gamma ,
 \qquad\theta=\lim b v_2(t)/N\in[1,\gamma].
\]
As in [Lacunary §1](../words/LACUNARY.md), the derivative of \(P_3\) spends \(m-1\) zeros at zero, at least q over X and \(k-1\) at \(\tau\), at distinct loci. Thus
\[
                         k\le w+1\le w+b/101.
\]
The common parameter limit \(\tau\) is algebraic, being a root of the nonzero difference \(P_3-P_2\). The Vojta bound for zero, infinity and the conjugates of \(\tau\) on the parameter line gives
\[
        -\log_2 |t-\tau|\le h(t)-v_2(t)+o(N)=r\gamma N/b+o(N),
\]
as in [Coefficients §2](../words/COEFFICIENTS.md). Consequently
\[
 \begin{aligned}
    \limsup \frac{-\log_3(\xi-z_N)}N
          &\le \frac{rk}{b}\le\frac{r(w+b/101)}b,\\
    \lim\frac{\log_3 x_N}N
          &=1-\frac{(1-r)m}{b}=\frac{e+rm}{b}>\frac18 .
 \end{aligned}                                                 \tag{3}
\]
The key extra inequality will be
\[
                    60r(w+b/101)< e+rm.                         \tag{4}
\]

## 2. Clock intervals and exact replay

Use the seven active sets from Band. Its initial elimination leaves only masks \(10,12,14\). For these, use (4) of Band on intervals \([l,h]\) for the relaxed clock
\[
              z=200+117\frac{\theta-1}{\gamma-1}.
\]
Indeed, raising \(\gamma\) to \(317/200\) at fixed \((\theta-1)/(\gamma-1)\) increases the clock and decreases \(\theta/(\gamma-1)\), as required for the three inequalities there. Also \(r\le (317-z)/317\), by \(1-1/\gamma\le117/317\). Hence \(0\le r\le R=(317-l)/317\). It suffices to prove (4) at \(r=R\), since the difference is linear and \(e>0\).

[check_growth.py](check_growth.py) uses the rows of [check_band.py](check_band.py) with the clock rows T and J on each interval. Replace the former test by
\[
          101(317b-lm)-60(317-l)(101w+b)\le0 ,
\]
the negation of (4) at \(r=R\). Here \(w=-W_{(0,0,0,1)}\) since exactly \(b-q\) pairs meet label 3. In a single column \(d_i=-\sum_{j\le i}S_j\), \(m_i=d_i+F_i\), and the edge contribution is \(\min(d_i,d_j)\) for distinct labels.

The verifier and [growth_weights.json](growth_weights.json) cover the full interval from 200 to 317 for each of the three masks. Run with Python 3 and assertions enabled alongside the verifier files from Band. Across 17 cases it verifies 771 nonnegative integer row sums, each with nonnegative coefficients on all variables and using a strict row. This proves (4).

## 3. The future states

By (3) and (4),
\[
       \limsup\frac{-\log(\xi-z_N)}{\log x_N}<\frac1{60}.        \tag{5}
\]
We recall the shortcut count of Curve4 §1 with threshold \(a=609/1000\). In the shortcut map divide an even state by two and send an odd state x to \((3x+1)/2\). For odd states on this path in \([Y,2Y)\), inspect their next \(s=\lfloor\log_2 Y\rfloor\) shortcut steps. Those with more than \(as\) odd steps number at most \(2\cdot2^{H_2(a)s}\), where \(H_2\) is binary entropy. Indeed a word fixes the residue modulo \(2^s\), each residue occurs at most twice in the interval, and the binomial tail count follows by weighting every word with j odd steps by \(a^j(1-a)^{s-j}\). Those with at most \(as\) odd steps have distinct images bounded by \(5\cdot3^{as}\), by the affine formula and injectivity on the shortcut path. A repeat on that path would give a repeat of odd states.

Both \(H_2(a)\) and \(a\gamma\) are less than \(29/30\), with integer comparisons included in the verifier. Thus the state count is \(O(Y^{29/30})\). With \(L_N=\min_{j\ge N}x_j\), dyadic summation gives
\[
             \xi-z_N=\sum_{j\ge N}\frac{z_j}{3x_j}
                 \le\frac{\xi}3\sum_{j\ge N}\frac1{x_j}
                 \ll_X L_N^{-1/30}.
\]
If every later odd state is at least \(\sqrt{x_N}\), then the right side is \(O_X(x_N^{-1/60})\), contradicting (5) since \(x_N\to\infty\). A sequence violating every positive threshold in (1) would give exactly this contradiction.

Finally, if \(\alpha>0\), for every \(0<c<\alpha\) one has \(x_j\ge3^{cj}\) eventually. Summing the same tail gives \(\xi-z_N\ll_{X,c}3^{-cN}\), so \(\alpha\le\liminf(-\log_3(\xi-z_N))/N\). This also holds for \(\alpha=0\). Equations (3) and (4) imply \(\beta>60\alpha\) and \(\beta>1/8\). Since \(A_n\ge n\) and the \(z_n\) are bounded, \(\beta\le1-1/\gamma<3/8\), proving (2).
