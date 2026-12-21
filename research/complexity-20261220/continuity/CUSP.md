# What regularity of sensitivity at the critical date would imply

**PROPOSED.** Use the ordinary shortcut, middle-third toggle, raw sensitivity, component labels and written inputs of [Window §§1–3](WINDOW.md). A component escapes when its trajectories eventually leave every finite set. We give two tests for slow growth on any such component. Neither test assumes a limiting frequency of odd departures.

For a signed date parameter L use
$$
 t_n(L)=\lfloor k-bL\sqrt k\rfloor,\quad
 Y_{n,L}=V_{t_n(L)}/\sqrt k,\quad
 W_n=V_j/\sqrt k,\quad \mathcal I_n(L)=I_n(t_n(L)).
$$
Positive L is early and negative L is late. For $0<h<1/4$ let
$$
 \delta_n(h)=Y_{n,h}+Y_{n,-h}-2Y_{n,0},\qquad
 A_n(h)=\{|W_n(X)-1-h|<h^2\}.
$$
The observation $A_n(h)$ restricts X by its earlier count. It has positive limiting probability at every fixed h. Limits below take n first.

## 1. The two tests

* The following expression vanishes if and only if for **each** escaping positive integer y, the fraction of dates with very small exponential growth vanishes in the indicated sense,
$$
 \lim_{h\downarrow0}\limsup_n
 \frac{2\mathcal I_n(0)-\mathcal I_n(h)-\mathcal I_n(-h)}h=0
 \quad\Longleftrightarrow\quad
 \lim_{\eta\downarrow0}\limsup_N
 \frac{\#\{1\le t\le N:\log_2(T^t y)\le\eta t\}}N=0
 \quad\text{for every escaping y}.                               \tag{1}
$$
* Even isolated dates of slow growth can be detected. One has
$$
 \lim_{h\downarrow0}\limsup_n
 \frac{\mathbb E[Y_{n,0}(X')\delta_n(h)(X)\mid A_n(h)]}h=0
 \quad\Longleftrightarrow\quad
 \liminf_{t\to\infty}\frac{\log_2(T^t y)}t>0
 \quad\text{for every escaping y}.                               \tag{2}
$$
The same equivalence holds deleting the factor $Y_{n,0}(X')$. That version uses only the one-arm inputs. The positive lower rates on the right may depend on y.

All outer limits on the left exist and are nonnegative under the stated inputs. If every escape has a well-defined speed, both vanishing conditions exclude precisely zero-speed escapes. They allow nontrivial cycles. The comparison with [Signed law](../signed/LAW.md) is that (1) uses one normalized toggle statistic at three nearby dates and addresses the **lower** growth behavior even without a speed limit.

## 2. Extracting the corner

Use the common locally uniform limits $B_C$ of Window §2. For each escaping component put $R_C(s)=B_C(s)-s\ge0$. Write $\mathcal R$ for the compact set of simultaneous accumulation profiles over all escaping components, using the unique empty profile when necessary. Compactness follows by countability, the uniform Lipschitz constants and a diagonal extraction. On compact subintervals of $s>0$, for $u_n=b\sqrt k$ one has
$$
 B_{n,C}(s)-s=\frac{\log_2 T^{\lfloor u_n s\rfloor}y_C}{\mu u_n}+o_C(1).
                                                                    \tag{3}
$$
This follows from the log correction in Window §2. Any two fixed representatives on one component change the numerator by $O_C(1)$ by aligning the trajectories, with the constant allowed to depend on both representatives.

Use $Y_L$ for the limiting variables at a given profile. Window (2) applies also to the late date $-h$ after replacing $w$ inside the positive part by $-Z$ throughout. Indeed the same elapsed-time argument uses the remaining duration $b\sqrt k(h-Z)_+$ up to $o_{\Pr}(\sqrt k)$, and the extra $O(\sqrt k)$ steps preserve the moment bounds. The result is
$$
 Y_{-h}=(H_C w-(1-H_C)h)_+ \text{ on cycles},\qquad
 Y_{-h}=0 \text{ on escape}.
$$
For either sign $|Y_{\pm h}-Y_0|\le h$. Put $\delta=Y_h+Y_{-h}-2Y_0$. On any cycle $\delta/h\to0$ pointwise as $h\downarrow0$, since for fixed $w>0$ both sides eventually use the same linear formula and at zero both vanish. On escape
$$
 \delta=
 \begin{cases}
 w & 0\le w\le h,\\
 (h-R_C(w-h))_+ & w>h.
 \end{cases}                                                       \tag{4}
$$

Let $m_i=\mathbb E H_C^i$ for $i=1,2$ and $I(L)$ denote the extracted limit of $\mathcal I_n(L)$. Expanding the ratio in Window §3, since $\mathbb E Y_0^2=m_2/2>0$, gives uniformly in the profiles
$$
 2I(0)-I(h)-I(-h)
  =\frac4{m_2}\left[\mathbb E(Y'_0\delta)
                  -(1-I(0))\mathbb E(Y_0\delta)\right]+O_{m_2}(h^2).
$$
The prime denotes the toggled arm. The cyclic contributions are $o(h)$ by dominated convergence, uniformly since all cyclic formulas are fixed and the conditional first moment of the partner depends only on its $H$ law. An escaping first arm has $Y_0=0$ and conditional mean of $Y'_0$ equal to $m_1 M(w)$ at $w>0$. The diagonal partner also escapes and contributes zero.

Consequently the left limit in (1) is
$$
 \frac{4m_1}{m_2}\max_{R\in\mathcal R}
 \sum_{C\ {\rm escaping}}p_C
       \int_{\{s>0:R_C(s)=0\}} M(s)\phi(s)\,ds .                  \tag{5}
$$
Indeed at fixed h the inner limit superior takes the supremum over extracted profiles. The part $0<w\le h$ in (4), after division by h, has integral tending to zero. Set $s=w-h$ in the other part. Then $(1-R_C(s)/h)_+$ tends to the zero-set indicator for each fixed profile. The weight $M(s+h)\phi(s+h)$ tends to $M(s)\phi(s)$ and has an integrable majorant by [Normal (1)](NORMAL.md). For varying profiles tending to R, the pointwise upper limit of the positive part is at most the same indicator for R. Compactness and reverse Fatou now give the upper bound and attainment, and each fixed profile supplies the lower bound.

For (2), on the selected interval $|w-1-h|<h^2$ the cyclic quantity $\delta/h$ eventually vanishes for each fixed cycle, uniformly in w there. The omitted cyclic tail is harmless by the bound 2 and bounded conditional partner means. For escapes $|R_C(w-h)-R_C(1)|\le(b+1)h^2$. The same compactness argument gives the exact left limit
$$
                 m_1 M(1)\max_{R\in\mathcal R}
                 \sum_{C\ {\rm escaping}}p_C 1_{\{R_C(1)=0\}}.   \tag{6}
$$
Deleting the partner replaces $m_1 M(1)$ by 1. The earlier-count interval has boundary of zero probability for each fixed h, so conditioning passes to these limits.

## 3. Returning to fixed integer orbits

The function $M(s)$ is continuous and strictly positive for $s>0$ by the density (1) in Normal. All $p_C$ are positive. Also $u_n\to\infty$ with gaps tending to zero. Thus by (3) a zero at 1 along some extracted profile is equivalent to zero lower growth rate for some escape, proving (2).

If a profile vanishes on a set of positive measure in some $[a,d]\subset(0,\infty)$, (3) gives arbitrarily small rates uniformly there along the extracting subsequence. Each integer date covers an s interval of length $1/u_n$. This yields a positive proportion of such dates up to $\lceil d u_n\rceil$. Conversely, if the right side of (1) fails, take thresholds decreasing to zero and lengths N witnessing a fraction at least $\epsilon>0$ on one orbit. Choose $u_n=N+o(1)$ and extract a profile. On $[\epsilon/2,2]$ the union of the intervals corresponding to those dates has measure at least $\epsilon/3$ eventually. By (3) the limiting profile is arbitrarily small on these varying sets. The sublevel sets of the limit therefore have measure at least $\epsilon/3$ down to level zero. This proves (1).

No smoothness at the critical date or lower growth condition for all escapes is established here. A liminf with the order of the two limits reversed would be a different test.
