# Uniform logarithmic space through the first large drop

**Proposed written argument, 20 December 2026.** Use $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ otherwise. An input $X$ has $L$ bits, with the leading bit one. Work tapes are counted, a read-only two-way input and a write-only output are free. A failure flag makes no assertion about the eventual fate of $X$.

## Results

Fix any positive integer $c$. There is a **uniform deterministic logarithmic-space** algorithm which returns the entire exact trajectory through its first visit to $[1,R]$ or flags failure. Put
$$
 W=50(c+5)\lceil\log_2 L\rceil,\quad
 R=2^{W+2},\quad N=25L,\quad A=L^{c+5}.
$$
For $L=1$ use the immediate visit. On uniform $L$-bit inputs the failure fraction is $O_c(L^{-c})$. There is no assumption about what happens after this first visit. The bound holds for a source interval of exactly $2^{L-1}$ integers, with no averaging in $L$.

On the same probability scale the first visit $\tau$ has
$$
 \tau=\frac{L-\log_2 R}{1-\tfrac12\log_2 3}
       +O_c(\sqrt{L\log L}).
$$
In particular any fixed $a<1/(1-\tfrac12\log_2 3)\simeq4.819$ gives a uniform logarithmic-space computation of the first $\lfloor a L\rfloor$ steps up to the same exceptional fraction (take a computable rational $a\ge0$, or supply the requested integer time). This includes every bit, every odd count and every first-descent decision through these times. With polynomial advice the algorithm can return the trajectory through **any prescribed polynomial horizon** with the same error guarantee. On every input it either gives the exact result or flags failure.

The essential estimate for the space bound is
$$
  \max_{0\le i\le j\le\tau}
   \frac{\lambda_j}{\lambda_i}\le A,\qquad
  \lambda_j=3^{s_j}2^{-j},\qquad
  s_j=\#\{i<j:T^i(X)\text{ odd}\}.
  \tag{1}
$$
A bound on the peak relative to $X$ alone would miss upward excursions after substantial drops. This is a bound on *every* upward excursion of the multiplicative factor before reaching the small floor.

This note builds on [the earlier simulation via additive errors](../descent/Collatz_first_descent.md#6-a-separate-parallel-bound-for-typical-starts). Related density and passage estimates are discussed below. No priority claim is made.

## 1. Deterministic simulator

Write $y_j=T^j(X)$, $e_j=y_j\bmod2$, and
$$
 b_j=y_j-\lambda_j X
     =\sum_{0\le i<j}\frac{e_i}{2}\frac{\lambda_j}{\lambda_{i+1}},
 \qquad d_j=\lceil b_j\rceil.
 \tag{2}
$$
Indeed $b_{j+1}=(3^{e_j}b_j+e_j)/2$ and $b_0=0$. When (1) holds, $d_j\le\lceil jA/2\rceil$. At **any record minimum** $\lambda_j=\min_{i\le j}\lambda_i$, (2) gives $0\le d_j\le j$ even if previous excursions were arbitrarily large.

The machine stores $(j,s_j,d_j)$, initially $(0,0,0)$. For each step, it can read any bit of
$$
        y_j=\lfloor 3^{s_j}X/2^j\rfloor+d_j
$$
on demand. The uniform threshold arithmetic theorem of [Hesse, Allender and Barrington (2002)](https://doi.org/10.1016/S0022-0000(02)00025-9) supplies iterated multiplication, here with polynomially many factors $3$ and one $X$. A constant-depth uniform majority circuit of polynomial size can be evaluated at one output in logarithmic space by scanning the inputs of each gate with a counter. Integer addition, shifting, subtraction and comparison also admit this implementation. There are $O(L+N)$ relevant bits since $T(y)\le2y$. From $e_j$ compute $s_{j+1}$ and evaluate
$$
   T(y_j)-\lfloor3^{s_{j+1}} X/2^{j+1}\rfloor
$$
bit by bit, stopping on overflow above $NA$. Stop on hitting $[1,R]$, and flag failure if there is no hit by $N$. A bit recomputation has constant arithmetic nesting depth because $d_j$ was already stored. To suppress partial output on failure, do a dry run then repeat for output.

This works for arbitrary inputs whenever the stated certificates hold. More generally, for any polynomial horizon $P(L)$ and polynomial $A$, the same machine with cap $P(L)A$ simulates all $P(L)$ steps if (1) holds through that time. Neither threshold needs to be tested separately. For a first descent, until it happens $y_i\ge X$, and hence $\lambda_i\ge(1+1/(3X))^{-i}$ by multiplying the exact ratios. Thus even just a polynomial peak relative to $X$ suffices through a polynomial first-descent deadline, allowing a constant factor in the cap.

**Deciding the promise.** For integer polynomial $A\ge1$ and any polynomial horizon $P$ (both logarithmic-space computable), the same space suffices to decide the actual-height condition
$$
                      y_j\le A y_i \qquad(0\le i\le j\le P).
$$
Keep a second triple for the smallest $y_i$ so far and compare on demand by the same arithmetic, updating the minimum when necessary. Reject on an inequality violation or correction overflow. This is exact since $y_j/y_i\ge\lambda_j/\lambda_i$, so any promised input obeys (1) and cannot overflow. The multiplier condition itself can equally be decided, by tracking the minimum multiplier via $(i,s_i)$ and comparing integer products. In either case one can run the output simulation after this test. Use the cap $PA$ throughout.

## 2. Paying for all possible records

Put $S=2^{L-1}$ so $S\le X<2S$. For any fixed $\lambda>0$, integer $d$ and $h\ge1$ with $\lambda S\ge2^h$, a subset of residues modulo $2^h$ of fraction $\rho$ is hit by $\lfloor\lambda X\rfloor+d$ with probability at most
$$
                  3(1+\lambda)\rho.                          \tag{3}
$$
Each image value has at most $1+1/\lambda$ preimages, and the image lies in an interval meeting at most $\lambda S/2^h+2$ periods worth of bad residues (count full periods and two partial ones). This bound is unconditional. In using (3) we will count all candidates, never assume that a conditioned orbit state is uniformly distributed.

On a complete residue system modulo $2^W$ the $W$ departure parities are independent fair bits. Indeed adding $2^i$ preserves the first $i$ branches and flips the next parity since the difference at that time is an odd power of three. Write $U_h=3^{q_h}2^{-h}$ for the local multiplier after $h$ bits with $q_h$ ones. It is a mean-one nonnegative martingale. The probability of $\max_{h\le W}U_h>A$ is at most $1/A$ by stopping at the first crossing. Also $q_W\le3W/5$ implies $U_W\le2^{-W/24}$ since $3^{72}<2^{115}$. Hoeffding's bound gives
$$
        \Pr(U_W>2^{-W/24})\le e^{-W/50}\le L^{-c-5}.
$$

Call a record $j$ high if $\lambda_j S\ge2^W$. Every high record through $N$ has $\lambda_j\le1$ and $y_j=\lfloor3^{s_j}X/2^j\rfloor+d_j$ with $s_j,d_j\le j$. There are at most $(N+1)^3$ candidate triples. Apply (3) to each with $h=W$ and the union of the two bad events. Except on a set of probability $O_c(L^{-c-2})$, **every high record** through $N$ satisfies
$$
       \max_{0\le h\le W}\lambda_{j+h}/\lambda_j\le A,
       \qquad \lambda_{j+W}/\lambda_j\le2^{-W/24}.            \tag{4}
$$

## 3. Why records suffice

If $L\le W+2$, every input already meets the floor. Otherwise put $\beta_t=\min_{i\le t}\lambda_i$. For $\beta_t S\ge2^W$, choose $j\le t$ attaining that minimum. Equation (4) gives
$$
       \beta_{t+W}\le\lambda_{j+W}\le2^{-W/24}\beta_t .
$$
Thus within $W\lceil24L/W\rceil\le25L$ steps there is a first low record. Its height is $<2^{W+1}+N\le R$ by the record bound on $d$. For any earlier time $t$ the record $j$ attaining $\beta_t$ must satisfy $t-j<W$, or (4) would force a smaller record by $t$. Hence $\lambda_t/\beta_t\le A$ by (4). At a low record the ratio itself equals one. This proves (1) through first passage and the space and deadline claims.

**Advice after first passage.** For any fixed polynomial horizon $P(L)$ include each $T^t(z)$ for $1\le z\le R$, $0\le t\le P(L)$ in a table. There are polynomially many entries of polynomial bit size. They can be generated in polynomial time. The index of the needed entry fits logarithmic space. This is an $\mathrm{FL}/\mathrm{poly}$ conclusion for typical inputs beyond the floor, with an explicit failure flag. It does not assert that the same table can be generated in uniform logarithmic space. Uniformly, $O(\log L)$ further steps from the hit are immediate by direct simulation.

## 4. Clock concentration and all pre-passage windows

The following details isolate why the uniform computation reaches substantially beyond $L$ steps. Write $\alpha=\log_2 3$, $\delta=1-\alpha/2>0$. On (1), for $j<\tau$,
$$
       2^W\le\lambda_j S,\qquad
       \lambda_j\le A,\qquad d_j\le NA.
$$
The first inequality follows from $y_j>R$, $X<2S$ and $NA\le2^W$. For $h\le\lfloor\log_2(\lambda_j S)\rfloor$, apply (3) to parity words with $|q_h-h/2|>D\sqrt{h\ln L}$, whose fraction is at most $2L^{-2D^2}$. Union over $j,s_j,d_j,h$ with the given bounds, taking $h\le N$. There are $O(N^4 A)$ choices and (3) costs a further $O(A)$. Taking $D^2=2c+20$ gives total exception $O_c(L^{-c})$. Consequently
$$
  |s_{j+h}-s_j-h/2|\le D\sqrt{h\ln L}                         \tag{5}
$$
simultaneously on all those local windows, apart from the stated exception.

For any segment $[j,t]\subseteq[0,\tau]$ of length $b>0$, divide from its left endpoint $i$ into chunks of length
$m_i=\lfloor\log_2(\lambda_i S)\rfloor$, truncating at $t$. As long as $m_i\ge C_c\ln L$ for a sufficiently large fixed $C_c$, (5) on a full chunk gives
$$
    m_{i+m_i}\le (1-\delta)m_i+\alpha D\sqrt{m_i\ln L}+1
                 \le(1-\delta/2)m_i .
$$
Thus the sum of square roots of full chunk lengths is $O(\sqrt b)$, and a final truncated chunk contributes at most $\sqrt b$. If a remaining $m_i<C_c\ln L$ is encountered, the running minimum contraction of §3 gives a low record within $O_c(\log L)$ more steps, since $\beta_i S\le2^{m_i+1}$. If that bound overshoots $N$, the deadline already suffices. The remaining discrepancy is bounded trivially by its length. We obtain simultaneously
$$
        |s_t-s_j-(t-j)/2|=O_c(\sqrt{(t-j)\ln L}+\ln L).
$$
For the full segment, $R/2<y_\tau\le R$ and $d_\tau\le NA=o(R)$ give $\log_2(\lambda_\tau X)=\log_2 R+O(1)$ when $X>R$. Substitution into $\log_2\lambda_\tau=\alpha s_\tau-\tau$ yields the stated first-passage concentration. For $\lfloor aL\rfloor$ with $a<1/\delta$, simply flag any early floor hit before that deadline as failure if the rest of the orbit is needed. That costs at most the stated exceptional fraction asymptotically.

## 5. Relation to earlier work

- [Stérin and Woods (2020)](https://arxiv.org/abs/2007.06979) give parallel upper bounds for part of their base-conversion representation. Here the output is the entire finite trajectory, including the low bits, on a large set of ordinary starts.
- [Shaik, v4.0.2, Theorem 1.1 and Corollary 1.2](https://aixiv.science/pdf/aixiv.260814.000001v1.8.pdf) gives much sharper floor exponents and passage estimates via first-passage counting. [Younso, Theorem 1](https://hexagonmath.org/pdf/2612.01860v1) reports a uniform joint passage bound. The elementary proof above deliberately uses a large floor to obtain a direct bound on **all** multiplicative drawups for the space algorithm. It does not need either preprint as a premise, and does not claim novelty for the drift or the scale of the passage error.
- [Stérin's L-hardness announcement](https://tristan.st/blog/computing_with_collatz_2) concerns worst-case reductions and is marked pending verification. Neither density-one success nor the advice table supplies a worst-case logarithmic-space algorithm.

**Finite replay.** Run `python3 check_records.py` from this directory. At toy parameters $W=8$, $A=2$ the record condition holds on 2,420 of 14,336 starts, the drawup bound on 4,452, and the simulator's correction cap on 14,255. The code also compares 120 seeded trajectories through $5L$ steps and forces overflow on four all-odd prefixes. These checks use ordinary large integers and test the formulas and inclusions, not the complexity bound or the asymptotic probabilities.
