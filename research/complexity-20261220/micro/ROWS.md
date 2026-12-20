# Critical moments after a prescribed low word

**PROPOSED, source-qualified.** The input is [PR 225, sub-Gaussian grade scan (1)][scan], including its mixed-family packing argument. We need a bound holding separately for **every** short initial binary word, including very infrequent ones. For an unconditional translated interval see [Uniform (1)](../response/UNIFORM.md). The present argument works by allowing a fixed positive fraction of prescribed digits and first spending a longer free block so the nominal interval has small mesh.

Let $T(2v)=v,\ T(2v+1)=3v+2$ and let $Q_t$ count odd departures before date t. Put $\gamma=\log_2 3,\ \mu=1-\gamma/2,\ k=\lfloor n/\mu\rfloor,\ m=\lfloor n/100\rfloor$. Take
$$
    X=2^m Z+r,\qquad 0\le r<2^m\text{ fixed},\qquad
           Z\text{ uniform on }[2^{n-m},2^{n-m+1})\cap\mathbb Z.
$$
For $b\ge1$ satisfying $|2Q_m(r)-m|\le b\sqrt n$ we claim
$$
   \Pr\left(\max_{m\le t\le k}|2Q_t(X)-t|>C b\sqrt n\right)
                      \ll e^{-c b^2}+O_A(n^{-A})                  \tag{1}
$$
for every fixed A, with absolute positive c,C. Thus for each fixed $p>0$ the conditional pth moment of that maximum divided by $\sqrt n$ is $O_p(1+|2Q_m(r)-m|^p/n^{p/2})$. Integrate the tail up to the trivial cap $k/\sqrt n$.

## 1. A block with small nominal mesh

Write $D_t=n-\mu t$ and
$$
         R_t=T^t X-3^{Q_t(X)}2^{-t}X .
$$
The initial value is zero and $R_{t+1}=(3^\eta R_t+\eta)/2$ at parity $\eta$. Thus $0\le R_m\le(3/2)^m$. Take $t_0=\lfloor n/3\rfloor$. From date m through this date the parities are independent fair bits, since the state at m is $3^{Q_m(r)} Z+T^m r$ and $Z$ has enough fair low bits. Hence $|2Q_t-t|\le 3b\sqrt n$ on this range except with probability $O(e^{-c b^2})$, by maximal Hoeffding. With $\chi=(1+\sqrt3)/(2\sqrt2)<1$,
$$
               \mathbb E\sqrt{R_{t_0}}
                 \le \chi^{t_0-m}(3/2)^{m/2}+1/(1-\chi)=O(1).
$$

Starting at $t_0$, while $D_t>L b\sqrt n$ take a block of $h=\lfloor D_t/4\rfloor$ steps, then set $t\gets t+h$. The first block has index j equal to zero. We will maintain
$$
         |2Q_t-t|\le C_0 b\sqrt n,\qquad
            R_t\le M_j=n^{d_0+d_1 j}
$$
at the starts. Take positive integers $d_0,d_1>2A+20$. The initial residual condition fails with probability $O_A(n^{-A-2})$ by the square-root estimate. There are $O(\log n)$ blocks since $D_{t+h}/D_t$ lies between $1-\mu/4$ and $1-\mu/5$ for large n. Thus $\log M_j=O_A((\log n)^2)$. The absolute constants will have $L\gg C_0$. We may assume $b\le\eta_0\sqrt n$ for a sufficiently small fixed $\eta_0>0$ by enlarging C in (1).

At a deterministic block start t split all possible integer grades $g'$ with $|2g'-t|\le C_0 b\sqrt n$ into consecutive groups of span at most $\lfloor\sqrt h\rfloor$. For each group with first element g and span E write
$$
       3^g 2^{-t}X=W+\theta,\qquad W\text{ integral},\quad 0\le\theta<1.
$$
Over the **original** uniform Z the mesh of this real variable is
$\alpha=3^g2^{m-t}\le 2^{-c_0 n}$ since $t\ge n/3$, by choosing $\eta_0$ small after $C_0$. The interval length is
$\alpha 2^{n-m}=2^{D_t+\gamma(g-t/2)}\ge 2^{3D_t/4}$ for sufficiently large L. The joint law of $W\bmod 2^h$ and $\lfloor3^E\theta\rfloor$ has total variation distance from independent uniforms at most
$$
        O(3^E\alpha+2^{h-3D_t/4})\ll e^{-c'\sqrt n}.
$$
Indeed discard the two partial real periods of length $2^h$ and count the lattice points in each subinterval of length $3^{-E}$ within full periods. We have imposed **no** conditioning on the selected grade or the earlier success of the blocks.

## 2. All possible starts in the group

On the maintained bounds, a state with grade $g+e$ belongs to the list
$$
          3^e W+\lfloor 3^e\theta\rfloor+u,
              \qquad 0\le e\le E,\qquad 0\le u\le M_j
$$
with integer u. Indeed u is the difference from the floor of the nominal state. The indicated floor of $3^e\theta$ is known from the fractional record. For the independent uniform W model, [Grade scan (1)][scan] with fixed parameter 4 gives, simultaneously over the list, a maximal centered change in $2Q-t$ through h steps at most
$$
                  K b\sqrt{(j+1)h}                                \tag{2}
$$
except with probability $O(\exp(-c_1 K^2 b^2(j+1)))$ for a sufficiently large absolute K. This uses $3^E+M_j\le\exp(4\sqrt h)$, valid since $h\gg\sqrt n$. There are $O(1+C_0 b\sqrt{n/h})$ groups. The factor $\sqrt{n/h}$ grows at most geometrically in j with an absolute base. Choose K large enough to sum the failure probabilities as $O_{C_0}(e^{-c_2b^2})$. Since h decreases geometrically, the sum of (2) is at most an absolute multiple of $K b\sqrt n$. This fixes a sufficiently large $C_0$, followed by L and $\eta_0$.

For the residual, in the same model each candidate individually has a fair parity sequence. With probability $1-O(e^{-c h})$ its h-step multiplier is at most one by the binomial tail. Its additive intercept has mean $h/4$ since at each step the multiplier has mean one and the added term mean $1/4$ conditionally on the past. By Markov the chance the intercept exceeds $M_{j+1}/2$ is $O(h/M_{j+1})$. Sum over $O(n(1+M_j))$ candidates across all groups. Even though the true residual depends on the sample, the simultaneous good bounds give $R_{t+h}\le M_j+M_{j+1}/2\le M_{j+1}$. The total cost across blocks is $O_A(n^{-A})$ by the ratio $M_{j+1}/M_j=n^{d_1}$ and $h\gg\sqrt n$. Each of the simultaneous tests uses only the two finite records above, so the total variation costs also sum to $O_A(n^{-A})$.

At the final date of the blocks at most $L b\sqrt n/\mu$ steps remain to k. The signed count moves by one per step, proving (1).

[scan]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md
