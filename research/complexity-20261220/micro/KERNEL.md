# Simultaneous fusion and the two critical counts

**PROPOSED, source-qualified.** The comparison is between ordinary positive integers. We use the proposed [PR 250, Ordinary][ord] and [Octaves][oct] fixed-bit method, including [PR 251, Octave §3][col], [PR 230, Coalescence][co] and their written inputs. For the one-input estimates we use [Renewal](../flip_audit/RENEWAL.md), [Window §§2–3](../flip_audit/WINDOW.md) and [Spectrum §§1–2](../response/SPECTRUM.md). Moment convergence on the rare population uses [Transfer](TRANSFER.md). The angular path input retains its arithmetic hypotheses, including the Subspace Theorem. We distinguish where the additional angular **color spectrum** estimate of [PR 230 §4][co] is used.

## 1. Which agreements are counted?

Write $T(2v)=v,\ T(2v+1)=3v+2$, and $Q_t$ for the number of odd departures before date t. Take X uniform on the integers in $[2^n,2^{n+1})$. Toggle one fixed bit $a\ge0$ to get $X'$. Use
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 k=\lfloor n/\mu\rfloor,\quad j=k-\lfloor n^{2/3}\rfloor,\quad
 \lambda=2\sqrt{\mu/\pi}.
$$
Let $\sigma$ be the first t with **both** $T^t X=T^t X'$ and $Q_t(X)=Q_t(X')$, with value infinity if none. This equality is permanent. Write $A_a$ for the fixed-bit factor of [Ordinary §1][ord], the limiting expected absolute count gap under the same toggle on a fair binary tape. It is finite and at least one by the stated tape estimates.

We claim
$$
 \boxed{\displaystyle
 \sqrt n\,\Pr(\sigma>j)\ \longrightarrow\ \lambda A_a,\qquad
 \sqrt n\,\Pr(\sigma=\infty)\ \longrightarrow\ \lambda A_a .}     \tag{1}
$$
In particular the same limit holds at any later deterministic date. Positive density of a single destination would allow different numbers of steps to it. Even under full convergence this **synchronous, equal-count** comparison has a nonzero leading coefficient. Ordinary (1) concerns meetings allowing two independent dates and disregarding the counts.

Define the two signed coordinates
$$
        U(x)=\frac{2Q_j(x)-j}{\sqrt k},\qquad
        V(x)=\frac{2Q_k(x)-k}{\sqrt k},
        \qquad W=(-U)_+,\quad Y=(-V)_+.
$$
Group positive starts into components by eventual meeting at possibly different dates. Give a cyclic component C with P shortcut steps and q odd departures per cycle the weight $h_C=(1-\gamma q/P)/\mu$, and give an escaping component weight zero. A nonperiodic orbit escapes every bounded interval. By Spectrum the component probabilities sum to one. Write H for $h_C$ under these probabilities, $M_b=\mathbb E H^b$ for $b>0$, and $p=\Pr(H=1)$ for the density reaching 1. Thus $p>0$, the other weights lie in $[0,1/1600)$, and $p=1$ exactly under full convergence.

Conditional on $\sigma>j$, order the two inputs by U, with ties broken arbitrarily. Their two U values converge in law to $u<v$ of density
$$
       d\nu(u,v)=\sqrt\pi\,(v-u)\phi(u)\phi(v)\,du\,dv,\qquad
                     u<v,                                        \tag{2}
$$
where $\phi$ is the standard normal density. The two Y values tend jointly with these coordinates to
$$
               H_0(-u)_+,\qquad H_1(-v)_+.                        \tag{3}
$$
Each $H_i$ has law H independently of **both** positions. These marginal assertions, including the whole component label of either selected arm, use no two-color mixing. With the additional color spectrum estimate the two labels are independent draws jointly independent of the positions. All fixed polynomial moments of the count coordinates in these assertions converge. The same statements hold conditional on $\sigma=\infty$.

## 2. Aligned observations on angular columns

Use v uniform on $[0,1)$ in this section, with
$$
 x_i=\lfloor 2^{n+\{v+\gamma i\}}\rfloor,\quad
 l_i=\lfloor v+\gamma i\rfloor,\quad
 G_i(t)=i+Q_{t-l_i}(x_i),\qquad t\ge l_i .
$$
Use indices $0,r$ with $r/\sqrt n\to c>0$. Records at common t consist of state $T^{t-l_i}x_i$ and grade $G_i(t)$. Write $U_i,V_i$ for the signed readings with G in place of Q at the same common dates j and k.

### The earlier position

The pair $U_0,U_r$ converges to the positions of coalescing standard Brownian motions at time one from $0,z$, $z=2\mu^{3/2}c$. The limiting law off the diagonal has density
$$
       \phi(u)\phi(v-z)-\phi(v)\phi(u-z),\qquad u<v,                \tag{4}
$$
by reflection, of mass $P(c)=\operatorname{erf}(\mu^{3/2}c)$. On this part, conditional on the positions, either single arm has the ordinary component law. With the additional spectrum estimate the two components have product law there.

Here are details of the use of the earlier clock and the marking statement. In [Coalescence §§1–2][co] take $m=n$, contraction cut $N'=\lfloor\kappa n\rfloor$ and $t_\kappa=\lfloor (1-\kappa)n/\mu\rfloor$. Its scaled crossing grades $w_i$ satisfy by its (5)
$$
      2\mu^{3/2}w_i=\frac{2G_i(t_\kappa)-t_\kappa}{\sqrt k}
                         +o_{\Pr}(1).
$$
The right side also approximates $U_i$ as first n grows and then $\kappa\downarrow0$. Indeed the own dates $t_\kappa-l_i$ and $j-l_i$ differ from the dates of Window (6)–(7) by $O(\sqrt n)$. Both lie between $t_{2\kappa}$ and the sampled floor date S of Window §3 with arbitrarily high probability. Its centered block-maximum bound in the proof of (6) controls the entire interval from $t_{2\kappa}$ to the earlier floor $S_0$, and $S-S_0=O(n^{1/4})$ on the retained paths. The log-uniform marginal changes exceptional probabilities by at most a fixed factor. Consequently, also in the one-floor approximation with the cutoff raised after taking n large,
$$
     U_i=\frac{2Q_{S_i}(x_i)-S_i+2i-l_i}{\sqrt k}
                 +o_{\Pr}(1),\qquad
     \frac{k-l_i-S_i}{\sqrt k}
                   =-\frac{\gamma}{2\mu}U_i+o_{\Pr}(1).           \tag{5}
$$
Here $S_i$ is the own floor date and the endpoint lies in a fixed finite set outside the prescribed exceptional mass. The second formula uses the width identity of Window (5) and $l_i=\gamma i+O(1)$. Formula (4) follows from the crossing-grade limit at $1-\kappa$ by sending $\kappa$ down to zero.

To retain a finite label, the selected joint bin and cell comparison of [Coalescence §§2,4][co] allows a bounded continuous test of the two positions as well. With just one specified label, average its rounded-grade representative in (9) there over the common uniform phase. This gives the ordinary mean uniformly in the rounded grade by translation of the circle and partial summation. No decorrelation of two phase functions is needed here. With both labels, the off-diagonal box integration in §4 gives their product probabilities by the additional spectrum estimate. Retain finitely many components at a time and then exhaust the population. This uses only the natural means and tightness in Spectrum. The unmarked joint paths and crossing comparison remain inputs in both versions.

### Equality through the window and beyond

The angular records have probability $1-P(c)+o(1)$ of fusing by $j-\lfloor n^{3/5}\rfloor$, and probability $P(c)+o(1)$ of never fusing.

For the early assertion, the **joining event in the proof** of [Coalescence (6)][co] is useful. For the candidates in one selected cell and crossing-grade bin, first advance each to the latest candidate date $t_0$. With crossing grade g and first bin grade $g_0$ its adjusted grade is $g-g_0$ plus the odd count during this advance, in the common affine chart. [Independence §2][join] joins these arms in state and effective grade within $\lfloor N'/3\rfloor$ further steps with the specified bin error. Adding back $g_0$ gives equality of the actual aligned records at one common date. The failure estimate in the proof applies to this joining event itself. The event of a bad selected cell and bin costs $O(\eta/\sqrt\kappa)+o(1)$ for bin width $\eta$, with arbitrarily small additional probability outside a large fixed box. On that box $t_0=(1-\kappa)n/\mu+O(\sqrt n)$, so $t_0+\lfloor N'/3\rfloor< j-\lfloor n^{3/5}\rfloor$ for fixed $\kappa$ and large n. Coalesced positions at $1-\kappa$ select the same bin. Take n large, $\eta$ small and then $\kappa$ small. This gives a lower bound $1-P(c)$ in liminf for early fusion.

For any fusion at any date, advance past both own floors of (5). The common dates and grades at those floors are $s_i=l_i+S_i$ and $b_i=i+Q_{S_i}(x_i)$. Write $\Delta$ for second minus first. Equation (5) gives
$$
    \Delta s=\gamma\Delta b+o_{\Pr}(\sqrt n),\qquad
    \Delta b/\sqrt k=(U_r-U_0)/(2\mu)+o_{\Pr}(1).
$$
On the retained finite set of floor endpoints there are two possibilities for an eventual equality of records.

* On the same cyclic component, counts from the two endpoints over L steps equal $\theta L+O(1)$ for the common cycle frequency $\theta$, uniformly in L. Equality at a common late date forces $\Delta b=\theta\Delta s+O(1)$. Since $1-\gamma\theta>0$, this gives $\Delta b=o_{\Pr}(\sqrt n)$ on the event.
* For two escaping futures which meet, the difference of meeting dates measured from those endpoints is unique. Two different offsets would give a repeated state on a nonperiodic path. Thus $\Delta s=O(1)$ on this finite list, giving the same conclusion for $\Delta b$.

The constants may depend on the fixed cutoff. Let its exceptional probability tend to zero. Hence for any fixed $\epsilon>0$ fusion with $|U_r-U_0|>\epsilon$ costs $o(1)$. By (4) the liminf of never fusing is at least $P(c)$. This proves both assertions, including that the intervening fusion probability tends to zero.

### The later signed reading

There is a useful subsequential description which avoids any frequency assumption on an escape. For each component C choose a fixed representative y. On a subsequence take locally uniform limits $B_C(t)$ of the piecewise linear functions specified by
$$
       B_{C,n}(l/\sqrt k)=\frac{2Q_l(y)-l}{\sqrt k},\qquad l\ge0 .
$$
They are 1-Lipschitz, vanish at zero, and there are countably many components, so every subsequence admits such a refinement. Another fixed y in the same component changes the unscaled centered counts by $O_y(1)$ at every length since the two paths agree after fixed offsets. Write
$$
      f_C(u)=u+B_C\!\left(\left(-\frac{\gamma}{2\mu}u\right)_+\right).
                                                                    \tag{6}
$$
On this refinement $V_i-f_{C(x_i)}(U_i)\to0$ in probability for either angular arm. When $k-l_i<S_i$, use the centered variation bound of Window (7) up to the floor and (5). Otherwise apply (5) and the definition of $B_C$ from the retained finite list, using tightness of $U_i$. Remove the cutoff as before. Thus $f_C(u)=u$ for $u\ge0$, and for $u<0$ a cyclic component has $f_C(u)=h_Cu$. On an escape $Q_l(y)\ge l/\gamma-O_y(1)$ by [Two counts (4)](../response/TWO_COUNTS.md), or with $O_y(\log(l+2))$ by distinctness and summing the log corrections. Hence $f_C(u)\ge0$ on an escape for $u<0$. In all cases $(-f_C(u))_+=h_C(-u)_+$.

## 3. Passing to one fixed bit

Take the comparison date $N=\lfloor n/2\rfloor$ and the two records there. For the never-fusion event, use [Octaves (1)][oct] directly on the indicator that the records never fuse from now on. This test is unchanged by common advancement and uses only the grade difference. Its angular limit is $P(c)$, so the fixed-bit coefficient is $A_a P'(0)/\mu=\lambda A_a$. For the upper bound at j, average the indicator of distinct records over dates from $j-\lfloor n^{3/5}\rfloor$ through j, using the same date in both arms. It dominates nonfusion at j and changes by $o(1)$ uniformly under $O(\sqrt n)$ common steps. Its angular limit is again $P(c)$. This proves (1).

We also need the following small extension of the same comparison proof. For a record $(x,q)$ at N, form
$$
 \widetilde U=\frac{2(q+Q_{j-N}(x))-j}{\sqrt k},\qquad
 \widetilde V=\frac{2(q+Q_{k-N}(x))-k}{\sqrt k}.
$$
Take a bounded symmetric Lipschitz test of these two-arm coordinates, zero whenever the two $\widetilde U$ agree. One may include a fixed finite component label on each arm with a common Lipschitz bound over the labels. Write $L(c)$ for its angular limit when $r/\sqrt n\to c>0$. If the limit is taken on a specified subsequence, use that subsequence throughout. With finite $\ell=\lim_{c\downarrow0} L(c)/c$, the same fixed-bit answer $A_a\ell/\mu$ holds for the scaled mean.

For precision, the two changes to [Octaves][oct] are as follows.

* A common advance t of the records, updating grades, and a common grade shift h change either reading by at most $2(t+|h|)/\sqrt k$. The component labels are invariant. In §§1–3 and §5 of that proof only bounded common shifts are needed at fixed charts or fixed prefix length. The cost after scaling is $o(1)$ since both tests vanish on fused records and nonfusion has probability $O(1/\sqrt n)$ at the earlier date. Thus one may reset the lower grade to zero after a fixed chart change. The signed comparisons retain their same sign-change error, the triple identity still holds whenever two records coincide, and the common block reference uses its actual grade zero. The translated comparison retaining the exact prefix count is unchanged.
* In the chaining step of §4 take $r\to\infty,\ r=o(\sqrt n)$ and columns through $\lfloor c\sqrt n/r\rfloor r$. After rebasing a link the common date and grade offsets are $O(c\sqrt n+1)$. The new cost per link is at most $O(c+n^{-1/2})$ times nonfusion at the deterministic earliest date. The sum of the link nonfusion probabilities is $O(c)$ in limsup by the same uniform first-tie and residual bound there. Thus the total error is $O(c^2)$, which disappears on dividing by c and sending c to zero. The $O(c^3)$ excess-link estimate, fixed-r calibration and diagonal selection of slowly growing r are unchanged.

For the limiting comparison use (4), (6) and the one-label assertion of §2 for tests of the positions and either one arm, symmetrized. To select the lower U arm or the higher U arm, use a Lipschitz factor vanishing at ties. With both components retained add the color spectrum estimate. The angular diagonal contributes zero. The derivative in c at zero of (4) is
$$
                   2\mu^{3/2}(v-u)\phi(u)\phi(v).
$$
Gaussian domination allows differentiation in the bounded integrals. Including the factor $A_a/\mu$ gives exactly $\lambda A_a\,d\nu$ since $\int_{u<v}(v-u)\phi(u)\phi(v)\,du\,dv=1/\sqrt\pi$.

For clarity on conditioning, multiply each bounded Lipschitz test by $\min(1,|U(X)-U(X')|/\epsilon)$. Ordered selection of either arm times this factor remains Lipschitz, including at ties. These tests already vanish off $\{\sigma>j\}$. For the constant test the scaled limiting mass after $\epsilon\downarrow0$ is $\lambda A_a$, exhausting (1). Thus the omitted mass tends to zero in this order of limits. This proves (2), (3), and also the subsequential signed description (6) on the fixed-bit conditional population. Individual component indicators suffice to give tightness of each label since their limiting probabilities sum to one. Even without pair mixing, any joint subsequential limit has each signed coordinate on its indicated graph by its one-arm assertion. For unbounded count tests use [Transfer (2)](TRANSFER.md) with a higher moment and (1). This justifies uniform integrability after conditioning. The same total mass argument replaces $\sigma>j$ by $\sigma=\infty$.

[ord]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/ORDINARY.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/OCTAVES.md
[col]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/OCTAVE.md
[co]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[join]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
