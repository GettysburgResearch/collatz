# Erasure after the free binary digits have run out

**Proposed, conditional on the written progression theorem [FLOW §§1–4][flow].** Use $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$, $Q_n$ counting odd departures, $\gamma=\log_2 3$ and $\mu=1-\gamma/2$. In [Sharp](SHARP.md) one full block cost $M2^n$ input positions to forget a class modulo $M$ in $n$ steps. Here we remove that restriction, with an additional analytic input. The proof uses no rate in the progression central limit theorem.

## 1. The range

Fix a finite prime set containing 2 and 3. Let $H$ be the length of an interval of positive integers and let $M$ be odd with part outside that set $2^{o(n)}$. Suppose for fixed $\epsilon>0$ that
$$
        \log_2 M\le (\mu-\epsilon)n,\qquad
        \log_2 H\ge (\mu+\epsilon)n.                              \tag{1}
$$
Then the **entire pair** $(Q_n,T^n)$ on uniform input in any represented class modulo $M$ has total variation distance $o(1)$ from the pair on the unconditioned interval. This holds along every such sequence of translations, moduli and classes. Since the pair determines its future, the conclusion holds at every later time as well.

In particular a class modulo $3^a$ of index as large as $H^{1-\eta}$, for any fixed $\eta>0$, becomes indistinguishable by time $\lceil(1-\eta/2)\log_2 H/\mu\rceil$ (take $0<\eta<1$). Only $H^\eta$ starts per class are needed. One may compare any two different such moduli by way of the full interval. No test of the subsequent trajectory, including one chosen separately at each $H$, can detect the class with fixed advantage.

For the converse, let $\log_2 M\ge(\mu+\epsilon)n$ and let $H$ be at least both $M$ and $2^{(\mu+\epsilon)n}$. On the interval starting at one, the conditional support has size at most $1+H/M$. On the full interval, $Q_n=n/2+O_{\Pr}(\sqrt n)$ and $0\le T^n x-3^{Q_n}2^{-n}x\le n^B$ outside arbitrarily small probability, for suitable fixed $B$ by §2 below. On these retained inputs each atom fixes $x$ to an interval of length $n^B 2^{\mu n+O(\sqrt n)}$. Thus its probability is at most $2^{\mu n+o(n)}/H$. The mass of the conditional support tends to zero, so the distance tends to one. This direction needs the analytic input only for the unconditioned law.

## 2. Inputs and subdivision

Our cell comparison adapts [Reference §6](../flip_audit/REFERENCE.md) to an arbitrary translated progression. We use two particular conclusions from [FLOW][flow], including its moving observation dates. For $x$ uniform on a progression $r+Mj$, $0\le j<V$, $r\ge1$ arbitrary, with $\log_2 V\asymp n$, $\log_2 M=O(n)$ and the stated bound on the part outside the fixed set, put
$$
                      Z_i=(Q_i(x)-i/2)/\sqrt n.
$$
For a fixed number of dates $i$ with positive limiting $i/n$ and
$$
                    \log_2(MV)-\mu i\gg n,                         \tag{2}
$$
the joint limit is Brownian at these fractions with variance rate $1/4$. At any such date the offset $T^i x-3^{Q_i}2^{-i}x$ is bounded by a fixed power of $n$ outside arbitrarily small probability. The latter statement is the propagation of [FLOW (6) through the fixed partition in §4][flow]. The exponent may depend on the allowed exceptional probability. These versions follow by passing to subsequences on which the scaled logarithms converge. Translation uniformity, including arbitrarily large positive translations, is essential.

We may take $\log_2 H=O(n)$. Otherwise split into consecutive intervals of lengths between $2^{\lceil(\mu+\epsilon)n\rceil}$ and twice that number whenever $H$ is large enough. The relative disturbances of their mixing weights by conditioning are uniformly $O(M2^{-(\mu+\epsilon)n})$. The same subdivision works in the converse for applying the two unconditioned bounds. Throughout the forward direction work either on the class, with $V=H/M+O(1)$, or on the unconditioned interval with step one. Both meet (2) at time $n$.

## 3. Decoupling an exponentially long list of cells

Take a fixed small $c>0$ with $\mu c<\epsilon/4$ and $c<\epsilon/4$, put $L=\lfloor cn\rfloor$, $t=n-L$, and choose
$$
                 q_*=\lfloor t/2-R\sqrt n\rfloor,\quad
                 D=\lceil 2R\sqrt n\rceil+2
$$
for fixed $R>1$. Use the full ordinary integer part $w$ and the first $D$ fractional trits of the real number
$$
     U=3^{q_*}2^{-t}x=w+\vartheta,\qquad
                A=(w,\lfloor3^D\vartheta\rfloor).
$$
Also bin $Z_t$ on $[-R,R]$ in fixed intervals of length at most $\xi>0$ with a single overflow symbol for the complement. Let $C_t$ denote that finite bin variable. We claim that for **both** input laws the pair $(A,C_t)$ is within $o(1)$ in TV of the same independent pair. Its first factor is uniform on the complete cells in the real input interval, its second factor the binned normal of variance $(1-c)/4$.

Each cell is a real interval in the original variable of length
$$
               B=2^t3^{-q_*-D}=2^{\mu t+O_R(\sqrt n)}.
$$
Use the half-open input interval of real length $H$. In each complete cell the progression has $B/M+O(1)$ entries (use step one in the other experiment). Both $B/M$ and $H/B$ grow exponentially. The at most two end cells have negligible mass and all complete cells have equal weight to relative error $o(1)$.

At time $t$ itself, (2) **fails** inside a cell. Instead take $s=t-\lfloor\alpha n\rfloor$ with $0<\alpha<(1-c)/2$ fixed. Within every complete cell, $\log_2(MV_{\rm cell})=\mu t+O_R(\sqrt n)$, so (2) holds at $s$. Consequently the law of $Z_s$ binned by the same partition converges **uniformly over the cells** to the binned normal of variance $(1-c-\alpha)/4$. Otherwise choose one offending cell along a subsequence and apply §2 on that sequence. This uniform estimate transfers to joint TV by averaging with cell weights.

Now use §2 on the **whole sample** to bound the chance that the bins of $Z_s$ and $Z_t$ differ. Its limit for fixed $\alpha$ is the corresponding Brownian bin-change probability. This vanishes as $\alpha\downarrow0$, by continuity and absence of atoms at the finitely many boundaries. The two binned normal laws converge to each other as well. This proves the claim. There is no union bound over cells and no short-interval theorem applied at its own critical time.

## 4. An exact output from the cells and bins

The integer $w$ ranges over an interval of length
$$
              H3^{q_*}2^{-t}=2^{\log_2 H-\mu t+O_R(\sqrt n)}.
$$
This is exponentially larger than $2^L$. Under the ideal law, conditional on the fractional trits, $w\bmod2^L$ is therefore uniform up to exponentially small TV, including the effect of rounding endpoints. Put $\vartheta_0=3^{-D}\lfloor3^D\vartheta\rfloor$. For each grade $g=Q_t$ in a retained bin the candidate states at time $t$ are
$$
      y_{g,d}=3^{g-q_*} w+\lfloor3^{g-q_*}\vartheta_0\rfloor+d,
                   \qquad |d|\le n^B+2                             \tag{3}
$$
with $B$ chosen by §2 for the desired error. They include the actual state outside that error, since $0\le g-q_*\le D$ and the displayed trits determine every floor. Approximate the output by taking $d=0$, **one** grade in the bin, and returning $(g+Q_L(y_{g,0}),T^L y_{g,0})$. Empty bins can be assigned any output. Use the parity formula on all integers in the auxiliary family.

For fixed fractional trits and a fixed retained bin, under uniform low bits of $w$ the probability that the candidate outputs are not all equal is
$$
                 O\big((1+\xi\sqrt n+\log n)/\sqrt L\big).         \tag{4}
$$
Here are the details of the simultaneous estimate, following [the mixed-family proof][mixed] and [Reference §3](../flip_audit/REFERENCE.md). Start the arms (3) with effective grades $e=g-q_*$. At date $j$ an arm of current effective grade $a$ has residual
$$
             R_j=T^j y_{g,d}-3^a2^{-j}(w+\vartheta_0).
$$
It is determined by the revealed bits, and updates by $R\mapsto(3^bR+b)/2$ with a marginally fair bit conditional on those bits. Retain only distinct labels of grade and affine function of the unread bits. A merge persists. At the same grade distinct residuals differ by nonzero integers, so $O(1)$ per grade can have absolute value below any fixed constant. Give each label weight $1+\sqrt{|R_j|}$. By the square-root contraction $(1+\sqrt3)/(2\sqrt2)<1$ outside a sufficiently large fixed range, the expected total next weight is at most a fixed fraction of the present weight plus $O(1+\xi\sqrt n+j)$, since the grade range grows by at most one per step. Thus after $j_0=O_B(\log n)$ steps the expected weight is $O(1+\xi\sqrt n+\log n)$, starting from polynomial weight.

Order the remaining labels by grade and test adjacent pairs. At gap $a\ge0$ the displacement divided by $3^a$ has absolute value at most the sum of the two residual magnitudes. The sum of the gaps is at most the grade range. The scalar [Pair (2)](../logspace_audit/PAIR.md) on the unread bits, summed over neighbors and averaged over the prefix, proves (4). All tests of terminal equality together with equal grade are determined by those $L$ bits, as the higher slopes cancel.

Under the ideal product from §3 average (4) by the bin probabilities. This uses independence of the **bin**, with no assumption on the true grade inside it. Transfer to the actual law in joint TV. Except on overflow, offset failure and the event in (4), the common output function of $(A,C_t)$ gives the exact pair. Hence the two exact laws have limiting upper distance $O_c(\xi)+O(R^{-2})$ plus an arbitrarily small offset error. Send those errors to zero. This proves (1)'s assertion.

The argument leaves intact the possibility of exceptional individual starts. In particular a trajectory contributing only one point in each very large cell cannot be tested by an $o(1)$ error in probability.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[mixed]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md#sparse-family-estimate

