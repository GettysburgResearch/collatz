# A sharp cutoff for the next parity word

**PROPOSED.** For $v$ uniform on $0\le v<2^p$, or on the positive $p$-bit interval $2^{p-1}\le v<2^p$, put
$$
          Q=Q_p(v),\quad Y=T^p v,\quad \gamma=\log_2 3.
$$
Here $Q$ counts odd departures. Compare $(Q,Y\bmod 2^d)$ to an independent pair consisting of a $\operatorname{Binomial}(p,1/2)$ count and a uniform $d$-bit word. Denote total variation distance by $\Delta_p(d)$. The second variable can equivalently be replaced by the next $d$ departures, at times $p$ through $p+d-1$.

For $0<\alpha<1/2$ fixed and $B\sim\operatorname{Binomial}(p,1/2)$,
$$
 \Pr(\gamma B\le d-p^\alpha)-O_A(p^{-A})
     \ \le\ \Delta_p(d)\ \le\
 \Pr(\gamma B\le d+p^\alpha)+O_A(p^{-A})                           \tag{1}
$$
for every fixed $A>0$, uniformly in $d\ge0$. Constants may also depend on $\alpha$. Both bounds also hold for the distance of the next word **alone** from uniform.

In particular at $d=\gamma p/2+s\sqrt p+o(\sqrt p)$ the limiting distance for either experiment is $\Phi(2s/\gamma)$ with $\Phi$ the standard normal distribution function. Below the threshold by a fixed linear margin, the count is independent of the next word up to error smaller than every inverse power. Above it by such a margin the distance tends to one at least that fast. This concerns independence of the **count**, not the entire preceding word, which determines the residue of the launch.

The argument follows the high ternary digit mixing strategy of [Tao, §§6–7](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/almost-all-orbits-of-the-collatz-map-attain-almost-bounded-values/1008CC2DF91AF87F66D190C5E01C907F). The version needed here keeps the binary clock and count together. It uses [Phase (2)](PHASE.md), not a collision or gap theorem.

## 1. A comparison measure on each ternary cylinder

First take the full $p$-bit range. Its departure word $w$ is iid fair by the parity lifting bijection. For any word let
$$
   D(w)=\sum_{i<|w|} w_i 2^i 3^{q(w)-q_{i+1}(w)},\qquad
   q_i(w)=\sum_{a<i} w_a,\quad q(w)=q_{|w|}(w).
$$
Then $2^pY=3^Q v+D(w)$. The additive correction $D(w)/2^p$ has uniformly bounded square-root moment, also on a fresh word of any length. Indeed it starts at zero and updates by $b\mapsto(3^e b+e)/2$ at a fresh fair bit $e$, with square-root contraction factor $(1+\sqrt3)/(2\sqrt2)<1$ and bounded extra term. Consequently $D(w)/2^p\le p^C$ outside probability $O(p^{-C/2})$ for arbitrary fixed $C$.

For each $q$ form the subprobability law of $2^{-p}D(w)\bmod 3^q$ on $Q=q$. Powers of two in denominators use the ternary inverse. Let $K=\lfloor p^{\alpha/2}\rfloor$. We claim that up to total variation $O_A(p^{-A})$ summed over $q$, one can **keep only its lowest $K$ ternary digits and redraw all higher digits independently and uniformly**. For $q\le K$ draw nothing. Moreover the resulting law on integer representatives $0\le y<3^q$ approximates the actual $(Q,Y)$ with the same error. For the latter statement it suffices to check wraps. On $q\ge .45p$ and correction at most $p^C$, $Y\ge3^q$ requires $v/2^p\ge1-p^C3^{-.45p}$. This costs exponentially little, as does $q<.45p$. Take $C$ sufficiently large.

## 2. Mixing one ternary digit at a time

Restrict to $.45p\le q\le .55p$. At each level $K<l\le q$ let $\nu_l$ be the subprobability distribution on $\mathbb Z/3^l$ of $2^{-p}D(w)$ with count $q$. The previous measure $\nu_{l-1}$ lifts uniformly to this group. We bound the difference of $\nu_l$ and that lift. Its Fourier transform in **measure normalization** $\widehat\nu(k)=\sum_y\nu(y)e(ky/3^l)$ equals $\widehat\nu_l(k)$ for $3\nmid k$ and is zero otherwise, with $e(u)=\exp(2\pi i u)$. By Cauchy–Schwarz and Parseval, the unnormalized sum of absolute differences is at most the Euclidean norm of these primitive Fourier coefficients. We will first trim a small amount of mass at this level and compare the trimmed measure to its own lower lift.

Split $w=w_0 w_1$ with suffix length $s=\lfloor1.75l\rfloor$ and prefix length $r=p-s$. This is possible since $1.75\cdot .55<1$. Write $q_i=q(w_i)$ for $i=0,1$ in this split only. We have
$$
            D(w)=3^{q_1}D(w_0)+2^rD(w_1).                          \tag{2}
$$
Trim the cases $q_1>.95l$ or $D(w_1)>2^sp^C$ at total cost $O(e^{-c l}+p^{-C/2})$ by the binomial tail and square-root bounds. This trimming concerns the **suffix only**. Keep $q_1$ fixed and impose $q_0=q-q_1$. The primitive coefficients factor into the product of two expectations on independent words, with counts imposed by indicators.

**Prefix bound.** For $k$ prime to three the first factor is
$$
     \mathbb E_{w_0}\left[1_{q(w_0)=q_0}\,
                        e\left(aD(w_0)/3^{l-q_1}\right)\right],
$$
where the integer $a\equiv 2^{-p}k\bmod 3^{l-q_1}$ is prime to three. Put $j=q-l\ge0$. Stop the prefix just after its $j$th one, at length $i$ (length zero for $j=0$). If this stopping date does not exist the indicator is zero. For a feasible completion $w'$ the suffix of this prefix has count $l-q_1$, so by (2) the earlier part contributes an integer to the phase. The remaining factor is
$$
             e\left(a2^i D(w')/3^{q(w')}\right)
$$
on the indicated count class. There are at least $l-q_1\ge .05l$ letters left or the class is empty. Conditional on the stopped word these remaining letters are fair. Now apply [Phase (2)](PHASE.md) in its integer case to the remaining word, since $3\nmid a2^i$. For an odd length fix the last bit and impose the count on the preceding even part. The last phase contribution is constant on those choices. Averaging over the stopping possibilities shows that the first factor is $O_F(l^{-F})$ for every fixed $F>0$, uniformly over $k$.

**Suffix bound.** The second factor is a Fourier coefficient of the trimmed distribution of $2^{-s}D(w_1)\bmod 3^l$ on the specified count. Its Euclidean norm over **all** frequencies is $O(p^{C/2}+1)$. Indeed at fixed count the integers $D(w_1)$ are distinct even modulo $2^s$, because $-3^{-q_1}D(w_1)\bmod 2^s$ identifies the unique input word residue. Among integers between zero and $2^sp^C$ at most $1+2^sp^C/3^l$ belong to a given class modulo $3^l$. Each word has weight $2^{-s}$, and $2^s\gg3^l$. Thus the maximum atom is $O((1+p^C)/3^l)$ and Parseval proves the bound.

Multiplying the estimates, then summing over the at most $p+1$ choices of $q_1$, bounds the absolute mass difference at level $l$ by
$$
     O_F((p+1)(1+p^{C/2})l^{-F})+O(e^{-cl}+p^{-C/2}),
$$
including restoration of the discarded mass on both sides. Uniform lifting to a larger group preserves this sum norm. Telescope the layers from $K$ to $q$ and sum over $q$. Take $C$ large in terms of $A$, then $F$ large in terms of $A,C,\alpha$. Since $l>K$ the resulting error is $O_A(p^{-A})$. This proves the claim in §1.

## 3. The leading bit and binary residues

On the model just proved, conditional on $q\ge.45p$ and the lowest $K$ trits $b$, the representative is
$$
                     y=b+3^K U,\qquad 0\le U<3^{q-K}
$$
with $U$ uniform. The mass with $y\ge3^q/2$ is $1/2+O(3^{K-q})$ in each such class. On the actual experiment the event $v\ge2^{p-1}$ agrees with this inequality in $Y$ except with probability $O_A(p^{-A})$. Indeed on the good correction event any difference forces $v/2^p$ into a strip of width $p^C3^{-.45p}$ just below $1/2$. Conditioning both laws on their respective events therefore preserves the superpolynomial accuracy. In particular the count distribution for the positive leading-bit slice is still binomial to that accuracy.

In either model, at each $q,b$ in the usual range, $U$ is uniform on a consecutive interval of at least $3^{q-K}/3$ integers, and $3^K$ is odd. Thus $y\bmod 2^d$ is within $O(2^d3^{K-q})$ of uniform. On $\gamma q>d+p^\alpha$ this is smaller than every inverse power. This proves the upper bound of (1). For the lower bound, all model points with $\gamma q\le d-p^\alpha$ have $y<2^{d-p^\alpha}$. A uniform $d$-bit residue assigns at most $2^{-p^\alpha}+2^{-d}$ mass there if this set of counts is nonempty, in which case $d\ge p^\alpha$. This argument does not even need the count as an observed variable. The normal approximation to the binomial gives the asserted cutoff.

The result does not license repeated application with arbitrary transported input, or independence of the next word from the full trajectory. It supplies a specific joint comparison measure and a quantitative error in total variation.

## 4. Finite replay

[check_renew.py](check_renew.py) checks the binary residue recovery, ternary reduction, split (2), binomial counts and next-word permutation by exact enumeration. At $p=14$ on the positive leading-bit slice the joint TV distances at $d=7,13$ are respectively $559791/2097152$ and $127854541/134217728$. It also checks the full-period square identity of [Oneway](ONEWAY.md) and change of variables in [Horizon (9)](HORIZON.md) on selected inputs through $H=8$. These identities do not certify the mixing estimate or the limiting cutoff.
