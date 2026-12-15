# Exact absolute content, including exceptional strict words

**Proposed written theorem, with the dependencies of [MAXWELL](MAXWELL.md) and [PR 234, OCTAVE][O].** This adapts the reciprocal multiplicity method of [PR 234, CONTENT][P] from a fixed ordinary first-hit target in log coordinates to arbitrary moving trit targets in absolute intercept. Two points need care. We use the simultaneous residue estimate of [O] on a specified grade conditioned to hit one individual target. We also control **all** the strict words, whether or not a sampled path can have that prefix.

Use [MAXWELL](MAXWELL.md) notation and let $K_y$ be the closure of the intercepts of all finite legal strict words at $y\in\mathbb Z_3$. For $r=2^{-N}$ write $V_r$ for open $r$-neighborhoods in $\mathbb R$. Uniformly in $y$,
$$
 \boxed{\qquad
   \sqrt N\,{\bf1}_{V_r(K_y)}(v)\,dv
        \quad\sim\quad \frac{2\sqrt\mu}{\sqrt\pi}\,\nu_y(dv)
                \qquad(N\longrightarrow\infty).
 \qquad}                                                          \tag{1}
$$
Here $\sim$ means the difference tends to zero in bounded Lipschitz norm. At unit targets, one may replace $K_y$ by the support of $\nu_y$, or replace the neighborhood by the union of all positive-mass grid cells of length $r$, at any shift. In particular
$$
 {\cal H}_0
    =N-\tfrac12\log_2 N+
       \log_2\!\left(\frac{2\sqrt\mu}{\sqrt\pi}\Lambda(y)\right)+o(1)
$$
uniformly over unit targets and shifts. This completes the order-zero case of MAXWELL (2). At nonunits $K_y=\{0\}$ and $\nu_y=0$, which gives (1) directly.

[O]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/OCTAVE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CONTENT.md

## 1. The weighted strip and its reciprocal

Choose $M\le N$ with $N-M\le2$ of the form $n+\lfloor n^{1/3}\rfloor$ so that the strip moment theorem MAXWELL (8) applies. Logarithms here are to base two. Reuse $t_j,S_j^*,\theta_j,a_j,p$ of that note. Choose a positive lift $y>C_0+3$ with enough trits to preserve all words of length at most $\lceil 3M/\rho\rceil$. Restrict strip grades to $t_j<M/\rho$, since no longer strict word can have $S_{t_j}\le M$. For an integer $|d|\le M$ put
$$
 \begin{split}
   x_j(v)&=\lfloor 2^{S_j^*}(y-v)\rfloor,\\
   I_{j,d}(v)&={\bf1}_{\{T^{t_j}(x_j(v)+d)=y,\ 
        Q_{t_j}(x_j(v)+d)=j,\ \text{strict reverse word}\}},\\
   D_d(v)&=\sum_j p(\theta_j) I_{j,d}(v),\qquad E_d=\{D_d>0\}.
 \end{split}
$$
Use $[-1,C_0+1]$ for the domain, extending by zero outside. The supports of all the individual tests are in the interior for large $M$. For each $j$ the shift by $d$ just translates the test through $d2^{-S_j^*}$. Also $\inf_{0\le\theta<1}p(\theta)>0$ since an initial fair even bit followed by a walk staying strictly positive suffices and $p(0)>0$ by the positive mean in MAXWELL (5) and monotonicity. The unshifted density $D_0$ is $D_M^*$ of MAXWELL.

We claim, for every $0<q<3$, that
$$
           \int_{E_d} D_d(v)
                \left(\frac{\sqrt M}{D_d(v)}\right)^q\,dv\ll_q1.    \tag{2}
$$
Fix a grade with $|j-t_j/2|\le\sqrt{t_j}\log t_j$. Take $m=\lfloor c M\rfloor$ with a small fixed $c>0$, $h=\lfloor m/3\rfloor$, $L=\lceil\sqrt m\rceil$. Write
$$
            2^{S_j^*}(y-v)=x+u,\qquad x=x_j(v),\quad 0\le u<1 .
$$
For each $|k|\le L$ use the arm belonging to grade $j-k$. Its initial date in a shared calendar is
$$
       b_k=t_j-t_{j-k}=\lfloor 1-\theta_j+\alpha k\rfloor ,
$$
with the floor identity following from irrationality and $j>L$. Its initial state and effective grade are
$$
              \lfloor3^k2^{-b_k}(x+u)\rfloor+d,\qquad k.
$$
These are precisely the simultaneous arms of [O, §§1–3][O] with fixed fractional part $u$ and list of dates at rotation parameter $1-\theta_j$. Let $C(x,u)$ be the number agreeing with arm zero in both effective grade and state at the shared date $h$.

The residue conclusion used here is
$$
     \mathbb E_{x\bmod 3^L2^h}\!
         \left(\frac{\sqrt m}{C(x,u)}\right)^q\ll_q1,\qquad 0<q<3, \tag{3}
$$
for uniform $x$, separately at every such $u$ and date list. This is the experiment **after** the complete-period reduction of [O, §1][O]. Its proof of the small-class bound in §§2–3 works before any averaging in the fractional part or the date list. In particular the negative-date prehistories there are controlled by the *uniform trit residue*, and the high binary coordinate supplies the fresh fair bits. Our conditioning on a target below will retain both ingredients via a bound on the joint law. The allowance $|d|\le m^2$ of [O] includes $|d|\le M$ for large $M$.

Whenever $I_{j,d}=1$, each arm counted in $C$ contributes $I_{j-k,d}=1$. The terminal segment from the shared date is exactly the same. The new total time is $t_j-b_k$ and the count is $j-k$. The common reverse word through the shared state has final score at least $22t_j-35j-22h>13(h+\max |b_k|)$, by the central grade condition and the choice of $c$. Thus the remaining reverse bits at every joined arm preserve strictness. This shows $D_d\gg C$ there.

For any nonnegative test $\Psi(x)$ of the residue in (3), the sum over the strict word sources $x+d$ on this grade satisfies
$$
           2^{-S_j^*}\!\!\sum_{\substack{x:\, x+d\ {\rm passes}\\
                            \text{the grade }j\text{ test}}}\Psi(x)
                    \ll M^{-1/2}\,\mathbb E_{x\bmod 3^L2^h}\Psi(x).
                                                                    \tag{4}
$$
Use BLOCKLAW (5) at $x+d$, with binary depth $h$ and trit depth $L$. For each binary class take the nonnegative trit function given by the translated $\Psi$. The bracket is $O(M^{-1/2})$ by the binomial supremum bound and the summable convolution. Both depths fit for small fixed $c$. Translation by $d$ preserves uniform residues. Integrating in $u$ is valid because on each source interval $|dv|=2^{-S_j^*}du$. Hence (3)–(4) show
$$
      \int I_{j,d}\left(\frac{\sqrt M}{D_d}\right)^q\ll_q M^{-1/2}.
$$
Use the same bound at $q'\in(q,3)$ and interpolate by Hölder with $\int I_{j,d}\ll_P M^{-1/2}(1+|a_j|)^{-P}$ from MAXWELL (3). We get arbitrary polynomial decay in $|a_j|$ at $q$. All noncentral grades together give a negligible contribution since $D_d$ is bounded below on $E_d$ and their mass is small to every power by BLOCKLAW §1. Summing gives (2).

## 2. The unshifted image and small extra shifts

For $0\le f\le1$ of Lipschitz constant at most one, (2) and MAXWELL (8) give
$$
             \sqrt M\int_{E_0} f(v)\,dv
             =\mathbb E[V^{-1}]\nu_y(f)+o(1)
             =\frac{2\sqrt\mu}{\sqrt\pi}\nu_y(f)+o(1).             \tag{5}
$$
Indeed under the normalized density $D_0$ the scaled variable $D_0/\sqrt M$ has the independent Maxwell limit jointly with the location, and (2) gives uniform integrability of its reciprocal. The total mass tends uniformly to $\Lambda(y)$ in the sense of vanishing difference.

For any fixed $C$,
$$
       \sqrt M\left|\bigcup_{|d|\le C\log M} E_d\ \setminus E_0\right|
                                  =o(1).                            \tag{6}
$$
For each such $d$ the integral of $D_d$ over $E_d\setminus E_0$ is $O_C((1+\log M)^2/\sqrt M)$. In fact on a central grade the relevant shifted source and its unshifted partner cannot have merged with equal counts by $h$. Otherwise both pass the strict test by the same score margin as before. The failure probability on uniform low residues is $O_C((1+\log M)/\sqrt M)$ by DECODE (4), taking its budget to cover the additive difference and its time parameter $\lfloor h/4\rfloor$. Apply (4), then sum over $O(\sqrt M\log M)$ central grades and add the negligible tail. Now use (2) at $q=2$ and Cauchy–Schwarz against density $D_d$ to bound $\sqrt M |E_d\setminus E_0|$ by a constant times the square root of this mass. The bound sums to $o(1)$ over the indicated shifts.

## 3. Covering every finite strict word

Append zeros forever to a legal strict word, preserving its intercept $\beta$. Take the **last** $t$ with $S_t\le M$. This exists since $S_l>\rho l$ on the path. Then $M-1<S_t\le M$, so $t=t_j$ for its grade. The remaining change of intercept is
$$
           \beta-\beta_t=\tfrac13
                 \sum_{s>t,\ e_s=1}2^{-S_s}\ll_\rho M2^{-M},       \tag{7}
$$
using $S_s>M$ and summing geometrically after $2M/\rho$. We improve this to $O(2^{-M}\log M)$ apart from marks whose neighborhoods have negligible total length.

Put $l=\lceil A_0\log M\rceil$ for a sufficiently large fixed $A_0$. Suppose that at some $s>t+l$ there holds
$$
                       M<S_s\le M+3\log M .
$$
Then $S_{s-l}>M$, so the last $l$ inverse bits have at least $(l-3\log M)/\alpha>0.58 l$ ones for $A_0$ large. This is a test on the first $l$ forward bits at the source of the prefix through $s$. For each fixed date and grade here, the possible sources are in an interval of length $O(2^{S_s})$ because the prefix intercept is bounded. The lift of $y$ is valid since $s<(M+3\log M)/\rho$. The ordinary parity bijection on complete periods of $2^l$ and the fair binomial tail give at most
$$
                    O(2^{S_s}\exp(-c' l))
$$
possibilities, with absolute $c'>0$. The period length is polynomial in $M$, absorbed into the enclosing exponential length. Each source determines one prefix. Every final mark from this prefix whose path has remained above $M$ since the cut lies within $O_\rho(M2^{-M})$ of its prefix mark by the proof of (7). This also covers its $r$-neighborhood up to a constant. There are $O_\rho(M^2)$ date-grade pairs, so the total exceptional length is $O_\rho(M^6\exp(-c'l))=o(M^{-1/2})$ on increasing $A_0$.

For each remaining word the first $l$ steps beyond $t$ cost $O(l2^{-M})$. Thereafter all steps cost $O(2^{-M}M^{-3})$ apiece up to $2M/\rho$, then use the geometric tail. Thus every point $v$ within $r$ of its mark satisfies
$$
                       |v-\beta_t|\ll 2^{-M}\log M .
$$
Consequently $x_j(v)$ differs from the true integer source at $t$ by at most $C\log M$, putting $v$ in the union of (6). The lift need only represent the finite prefix through $t$. The actual late continuation over a trit root can be arbitrarily long. The neighborhood of the closure is the union of the open neighborhoods of finite marks, so this proves the upper bound in (1) by (5)–(6).

## 4. Matching grid count

Each cell of positive $\nu_y$ mass lies up to its endpoints in $V_r(\operatorname{supp}\nu_y)\subset V_r(K_y)$. On this union the integral of $f$ times $\sqrt N$ equals
$$
          \int \frac{r\sqrt N}{\nu_y(J(v))}
                       \left(\frac1r\int_{J(v)} f(w)\,dw\right)d\nu_y(v).
$$
Truncate the ratio from above at a fixed constant and use MAXWELL (1), replacing the inner average by $f(v)$ with error at most $r$. Sending the truncation to infinity gives the matching lower bound since $\mathbb E[V^{-1}]=2\sqrt\mu/\sqrt\pi$. All statements pass from fixed tests to bounded Lipschitz norm by compactness of that class on the common compact interval. This proves (1) and the grid assertion.

The same grid argument and the upper bound show in particular that the extra strict marks outside the support can be retained at no leading cost. No bound on arbitrary unconditioned marks at a moving target follows, as illustrated by [CRITICAL](CRITICAL.md).
