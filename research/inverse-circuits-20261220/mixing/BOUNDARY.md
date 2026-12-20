# One native modular product on the last-step boundary

**PROPOSED.** The new decoder has a spectral consequence. A survivor decision can be arbitrarily well predicted from *constantly many low bits* of the input and *constantly many high bits of one fixed modular product*. Consequently some **single cyclic character** has nonvanishing correlation on a balanced first-descent population. On unconditioned n-bit inputs, [Native](NATIVE.md) gives vanishing correlation even for polynomial phases of any fixed degree with terminal parity. This explains a limitation of extrapolating a random-input lower bound to first descent.

## 1. A finite-precision statistic

Work at time l, with $0<X<2^l$ surviving through l, or with true $(l+1)$-bit input surviving through l. We may further prescribe the minimum count $Q_l=\lceil l/\lambda\rceil$. Fix an output precision s and an error $\epsilon>0$. There exist integers m and B depending only on $\epsilon,s$ and exponents $a_*(l)=l/\lambda+O_{\epsilon,s}(1)$ such that for all large l the following two observations determine a prediction of $T^lX\bmod2^s$ of error at most $\epsilon$:
$$
         X\bmod 2^m,\qquad
       \left\lfloor 2^B\left\{\frac{3^{a_*(l)}X}{2^{l+s}}
                                                \right\}\right\rfloor . \tag{1}
$$
The predicting table can depend on l. In particular for the last-step problem on the minimum-count slice this is a **single multiplier**, with a bounded number of output bits read. The weight $3^{a_*(l)}$ is known in advance and all operations use the ordinary launch.

To prove this, fix h sufficiently large in [Decoder](DECODER.md), $m=h^8$. In its list (3), with $i=l-r$, replace the real lower endpoint $V=2^{\lambda a-i}(X+R_m)$ by **any** number $\widetilde V$ with $|\widetilde V-V|\le1/4$. Enumerate integers from $\widetilde V-1$ through $\widetilde V+h^5+1$. This still includes the true trial at the required cut. Every such integer satisfies the same bound (6) there with 2 replaced by 4. The list of offsets used in the comparison proof is enlarged only by a constant factor. The same success event works **uniformly over all the perturbations**. The suffix score tests, count and residue of the trial output depend only on the trial start modulo $2^{r+s}$. Thus for each cut it suffices to know $\widetilde V$ modulo that period, and to follow the same ordering of candidates relative to the perturbed lower endpoint.

Take $a_*$ the smallest allowed a over the list of cuts, ignoring tests involving the data. This list is nonempty for large h since it contains an interval of many consecutive possible dates and the floor of $\lambda a$ attains dates with bounded gaps. Its range of a has width $O(m)$. Modulo one we have
$$
       \frac{V}{2^{r+s}}
          \equiv 3^{a-a_*}\frac{3^{a_*}X}{2^{l+s}}
                            +\frac{3^a R_m}{2^{l+s}} .
$$
The second term is known from the low bits. The first is obtained from (1) to circular error at most $3^{a-a_*}2^{-B}$. Choose B with $2^{m+s}3^{\max(a-a_*)}2^{-B}<1/4$. There is always a lift giving the required perturbation, and different period lifts give the same tests and output residues. This proves (1). The same table can report the total odd count.

## 2. Bounded Fourier complexity and the balanced decision

Define $f(X)=(-1)^{T^lX}$ on one of the populations above. For every fixed $\epsilon>0$ and all sufficiently large l there exists a real trigonometric polynomial $P_l$ of the form
$$
              P_l(X)=\sum_{k} c_k e(kX/2^{l+1}),\qquad
            \#\{k:c_k\ne0\},\ \sum_k |c_k|\le C_\epsilon ,
$$
with $|P_l|\le1$ and $\mathbb E |P_l(X)-f(X)|\le\epsilon$. The constants can be extremely large. In particular
$$
          \max_k |\mathbb E f(X)e(kX/2^{l+1})|
                                \ \ge\ (1-\epsilon)/C_\epsilon.    \tag{2}
$$

To justify smoothing even on a possibly singular input distribution, use (1) with error $\epsilon/4$, enlarging B by two. Shift the grid on the product circle by any fraction of one cell and use its left ends for the same approximation. The uniform perturbation argument works for every shift. For a uniform shift, the probability over X of falling within distance $\eta 2^{-B}$ of a cell boundary has mean $2\eta$. Fix a shift with at most this probability. Outside those boundary neighborhoods, convolving the sign table in the circle variable with a Fejér probability kernel of order $J$ changes it by $O(2^B/(J\eta))$ by the elementary tail bound. On the neighborhoods the error is at most two. Choose $\eta$ small, then J large in terms of $\epsilon,B$. The resulting table is bounded by one. Expand also in the finite cyclic group of the low m bits. Each coefficient is bounded by one, there are at most $2^m(2J+1)$ terms, and on the actual input the frequencies have form
$$
                        k=u 2^{l+1-m}+v3^{a_*}
                                  \pmod {2^{l+1}} .
$$
This proves the approximation and then (2) by multiplying by f and averaging.

At the lengths in Decoder §6, with true $(l+1)$-bit input and minimum count, f is the sign with value $+1$ for first descent at the last step and $-1$ for survival. The answers are asymptotically balanced. Thus the frequency in (2) can be taken **nonconstant**. This is a statement about the conditional input law, with no bound asserted on the uniform-input spectrum of the rare event indicator. The history-query lower bound concerns a different representation of precisely this conditional decision.

## 3. Implication for a P-hardness search

A reduction whose correctness rests only on a statistical preference on the minimum-count last-step boundary must account for this simple modular readout. A worst-case reduction could still target exceptional inputs or encode computation in establishing the survival promise itself. The elementary mask estimates do not settle either of those questions.

## 4. Which frequency works? A finite calculation

**EMPIRICAL for the magnitudes.** The most direct candidate in the balanced case is $k=-3^q$, using $q=\lceil l/\lambda\rceil$. The affine formula gives the exact identity
$$
          f(X)e(-3^qX/2^{l+1})=e(D(w)/2^{l+1}).
$$
Here $D=\sum_{i:w_i=1}2^i3^{q-Q_{i+1}}$. On the positive words ending at count q we can therefore compute the mean in quadratic many arithmetic operations. Start at $(0,0)$ with mass one. On adding a zero leave the mass unchanged. On adding a one at index i to reach count j multiply it by $e(2^i3^{q-j}/2^{l+1})$. Add masses at equal date and count, retaining only positive scores and feasible counts. Normalize by the analogous unweighted path count. Each word has exactly one launch on the upper octave.

[boundary_phase.py](boundary_phase.py) compares the calculation with direct native character sums through length 16 on the eligible lengths. The computed magnitudes at lengths 500, 1000 and 1001 are approximately 0.004093, 0.022227 and 0.005381 respectively. These are floating-point estimates, with exact integers for the counts. The proof of (2) allows other harmonics and low-bit factors. Whether this **specific** coefficient stays bounded away from zero along the entire sequence of eligible lengths remains open here.
