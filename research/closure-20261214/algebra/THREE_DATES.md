# Three dates separate escape and cycle densities

**Proposed theorem, with the inputs of [SOURCE](SOURCE.md).** A second difference on just three ordinary rows gives the **linear** density of escapes, regardless of the number of cycles. A pointwise overlap of first differences gives the density of extra cycle basins. No comparison of parity grades or ranking is needed. In fact a first difference recovers a whole weighted list of orbit segments in sum norm. Vanishing of the escape term is open.

## 1. The test

Use the shortcut map $T(2x)=x,\ T(2x+1)=3x+2$ and the reciprocal row from [RANKS](RANKS.md),
$$
           c_t(y)=\sum_{T^t x=y}\frac1x,\qquad y\ge3.
$$
Observe dates $t,t+r,t+2r$ for **any** positive integers $t,r\to\infty$, with no further condition. In the following sums use $3\le y\le(3/2)^{t+2r}$. Write $d_{\rm e}$ for the natural density of escapes, $d_{\rm p}$ for the natural density of basins of cycles other than $\{1,2\}$, and $\nu=\ln2-\tfrac12\ln3$. Put
$$
      a(y)=c_{t+r}(y)-c_t(y),\qquad b(y)=c_{t+2r}(y)-c_{t+r}(y),
$$
and write $x_+=\max(0,x)$. Then
$$
  \boxed{\begin{aligned}
  \frac1{2r}\sum_y|c_{t+2r}(y)-2c_{t+r}(y)+c_t(y)|
                                      &\longrightarrow\nu d_{\rm e},\\
  \frac1r\sum_y\min\{a(y)_+,b(y)_+\}
                                      &\longrightarrow\nu d_{\rm p},\\
  \frac1r\sum_y|c_{t+r}(y)-c_t(y)|    &\longrightarrow\nu(d_{\rm e}+d_{\rm p}).
  \end{aligned}}                                                  \tag{1}
$$
These finite rational sums use ordinary arrivals, including all earlier laps. For example the first test at $n,2n,3n$ asks for the discrete curvature of the reciprocal row, with the absolute value taken at each integer. A zero lower limit there suffices to exclude every escape. The last test on two dates has zero lower limit exactly under full positive Collatz. The density and positivity inputs are [PR 231, RECORD_CONES (5)][R].

## 2. A sum-norm description

For each component A outside the standard basin, choose an anchor $z_A$ on its cycle if it has one, anywhere otherwise. Let $w_A=\nu d_A$ where $d_A$ is the component's natural density. Regard arrays in y as extended by zero on the omitted range. For any constant $K\ge1$ and any upper endpoint
$$
             (3/2)^{t+r}\le Y\le \exp(K(t+r)),
$$
one has
$$
 \boxed{\displaystyle
 \left\|\mathbf1_{3\le y\le Y}\frac{c_{t+r}-c_t}{r}
     -\sum_A\frac{w_A}{r}\sum_{j=t}^{t+r-1}
                               \delta_{T^j z_A}\right\|_1=o(1).} \tag{2}
$$
The constants and the anchors are fixed as t and r grow. In particular the normalized negative mass tends to zero. There is no lower bound on how far any of the indicated segments must travel.

To see this, use (7)–(11) of SOURCE, where $\sum_k D_j(y,k)=c_j(y)-c_{j-1}(y)$. Retain the **long** part of (7) at each date $t<j\le t+r$. The mean sum-norm error for deleting all short parts on $y\le Y$ is at most
$$
   C_B\,\frac{1+\ln Y}{r}\sum_{j=t+1}^{t+r}(1+j)^{-B}
           \ll_{K,B}\frac{t+r}{r}(1+t)^{1-B}=o(1)
$$
for $B>2$. Thus even the case of very large r causes no problem. For the long part, the proof of (11) in SOURCE gives the sum-norm approximation by $J_jW$ on **all** y before truncation. It uses just (6) and the second bound of (8) there. The cutoff loses $o(1)$ uniformly over these j since any fixed finite set of labels has $T^{j+l}z_A=o((3/2)^j)$, and the label masses are absolutely summable.

After summing in k, a fixed label $(l,b')$ of $W_A$ contributes its coefficient times the uniform visit measure from dates $t+1+l$ through $t+r+l$. The sum-norm distance from the uniform visit measure in (2) is at most $2|1+l|/r$ for t sufficiently large. Apply this to finitely many labels, discard the remaining tails by (3) of SOURCE and use $\sum_g W_A(g)=w_A$. This proves (2). The argument does not require any common rate at which a large family of starts reaches the chosen tail.

Now apply (2) to both consecutive intervals with the common cutoff of §1. Different components have disjoint supports. In each escape the two segments are disjoint. In a periodic component each normalized segment converges in sum norm to the uniform measure on its cycle by complete laps. Use finitely many components first and then $\sum_A w_A<\infty$. These observations give (1), since the absolute values, positive parts and minima used there are Lipschitz in sum norm.

More generally, denote by $A_{t,r}$ the first array inside (2), using $Y=(3/2)^{t+r}$. Uniformly for all integers $h\ge0$,
$$
          \tfrac12\|A_{t+h,r}-A_{t,r}\|_1
                  =\nu d_{\rm e}\min(1,h/r)+o(1).                 \tag{3}
$$
Indeed the overlap on a simple path is exactly $(r-h)_+$ out of r, and the complete-lap estimate is uniform in the initial phase. This includes both bounded shifts and shifts far beyond the observed interval.

## 3. General coefficients

The same statement has a version with arbitrary real or complex weights that vary slowly under unit translation. Let $\alpha_n(j)$ be finite arrays on dates $j\ge1$, extended by zero to all integers. Suppose
$$
       \sup_n\sum_j|\alpha_n(j)|<\infty,\qquad
       \sum_j|\alpha_n(j+1)-\alpha_n(j)|\to0 .
$$
Use the individually cut increments
$B_j(y)=\mathbf1_{3\le y\le(3/2)^j}(c_j(y)-c_{j-1}(y))$.
Then
$$
 \left\|\sum_j\alpha_n(j)B_j\right\|_1
     =\nu d_{\rm e}\sum_j|\alpha_n(j)|
                      +\nu d_{\rm p}\left|\sum_j\alpha_n(j)\right|+o(1).
                                                                    \tag{4}
$$
The difference bound implies $\sup_j|\alpha_n(j)|\to0$. Thus (11) in SOURCE can be summed with these coefficients, first deleting bounded initial dates. For every fixed label the time shift by l can be removed at cost at most $|l|$ times the difference bound, plus a vanishing initial error. Truncate to finitely many labels as in (2). On escape the resulting norm is the first contribution in (4). For each fixed period L the L residue sums of $\alpha_n$ differ pairwise by $o(1)$ by the same shift bound, so each equals the total divided by L up to $o(1)$. This proves the other term after taking the component tails to zero.

In particular $\alpha_n(j)=n^{-1} e^{\mathrm i\theta_n j}$ for $n<j\le2n$, zero elsewhere, gives exactly the escape limit $\nu d_{\rm e}$ if $\theta_n\to0$ and $n|\theta_n|\to\infty$. This uses a phase on observation dates only. The grade is discarded at every step. For comparison, [ONE_PHASE](ONE_PHASE.md) uses a phase on grades at a single date and gives a quadratic combination of densities.

The argument for (2) is a consequence of the source estimates tested in [source.py](source.py). The additional [finite checks](three_dates.py) verify the block and overlap arithmetic, including different possible cycle periods, independent of the asymptotic inputs.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

