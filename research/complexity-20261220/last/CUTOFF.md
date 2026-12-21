# When the sampled incoming path stops distinguishing the future

**Proposed proof.** This gives a two-sided answer in the full ordinary tail range of [Clock](../strike/CLOCK.md). The observation includes the exact odd count, the entire trajectory from the observation time on, and optionally a macroscopic initial segment of the departure bits. The initial segment can delay the loss of information substantially. The upper bound for very late comparisons uses [Late](LATE.md), hence the proposed progression theorem of PR 230. The lower bound is a support test.

## 1. Statement

Use $T(2x)=x$, $T(2x+1)=3x+2$, $S$ the next odd return on positive odds and $Q_n$ the count of odd departures before time $n$. For a positive odd endpoint $y$ put
$$
       G(y)=\sum_{d\ge0}\ \sum_{S^d x=y}(3^d2^{-t_d(x)})^2 ,
       \qquad t_d(x)=\sum_{i<d}v_2(3S^i x+1).
$$
Every positive odd ancestor at every depth is included, with multiplicity and with the empty arrival. Choose $y$ uniformly among the odd integers in $[Y,2Y)$. In the **selected** experiment condition on $G(y)>u$ and sample one incoming path $W$ proportionally to its displayed weight. Record its full gap list in reverse time, without the numerical value of the endpoint. Write $D=|W|$. Use
$$
 L=\log_2 Y,\quad \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
       m=\log 9-\tfrac43\log4,\qquad C=\log3/m .
$$
Unmarked logs are natural. Suppose $\log_2 u/L\to\alpha\in(0,1/25]$ with $u\le Y^{1/25}$. Observe
$$
            F_{t,n}(y)=\left((T^i y\bmod2)_{0\le i<t},\
                         Q_n(y),\ (T^{n+i}y)_{i\ge0}\right).
$$
Take $1\le t\le n$, $t/L\to\beta\ge0$, $\beta+C\alpha<1$, and $n/L\to s$. For no extra information take $t=1$ since the first bit is constant.

Compare the selected joint law of $(W,F_{t,n})$ with the product of the **selected** $W$ marginal and the **unconditioned** $F_{t,n}$ marginal on the odd interval. Its TV distance tends to
$$
 \boxed{\quad
   1\quad\text{if }\ \mu s<\beta+C\alpha,\qquad
   0\quad\text{if }\ \mu s>\beta+C\alpha .
 \quad}                                                           \tag{1}
$$
The second conclusion also holds if $n/L\to\infty$. At equality our argument does not give a limit. The lower comparison uses the unconditioned forward marginal as specified. It does not assert TV one against the product of two selected marginals.

For example $u=Y^{1/25}$ with no extra bits has threshold $n/L=C/(25\mu)$, approximately $0.607$. In this case the upper bound can be proved by [Sharp](SHARP.md) alone in place of Late. Thus already by $\lfloor.62 L\rfloor$ shortcuts, the entire sampled path can be kept in the experiment without any asymptotic effect on the joint distribution of the count and future. This uses the all-time path truncation, not only an estimate on one incoming depth.

## 2. The deterministic class comparison

For any $d$ with $\gamma d/L\to\lambda>0$, $\lambda+\beta<1$, prescribe the single class $y=b\bmod3^d$ in the odd interval. We first show uniformly in the class that its $F_{t,n}$ law has TV distance tending to zero from the ordinary law when
$$
                 \lambda+\beta<\mu s<1 .                           \tag{2}
$$
The $t$-bit tapes beginning with a one are uniform to relative error $O(3^d2^t/Y)$ in each class by CRT and parity lifting. Restrict to tapes of count $q=t/2+o(L)$, for instance with deviation at most $L^{2/3}+1$, at negligible cost. For such a tape $w$, the point $z=T^t y$ ranges uniformly on a single class modulo $3^{d+q}$ in an interval of length
$$
                 H=Y3^q2^{-t}+O(1).
$$
Indeed $2^t z=3^q y+D(w)$ and the fixed tape selects one binary residue. Without prescribing the $d$ trits the same interval is used with modulus $3^q$. The logarithmic gaps for [Late (1)](LATE.md) applied over $n-t$ steps are
$$
 \begin{aligned}
   \mu(n-t)-\gamma(d+q)&=(\mu s-\beta-\lambda)L+o(L),\\
   \log_2 H-\mu(n-t)&=(1-\mu s)L+o(L).
 \end{aligned}
$$
Both are positive by a fixed margin. Compare the two progressions via the unrestricted interval and average over the common tapes. For larger observation times the claim follows by taking an earlier observation satisfying (2) and applying deterministic evolution. If $s+\lambda<1$, [Sharp](SHARP.md) suffices because $3^{d+q}2^{n-t}/H=o(1)$.

Conversely suppose
$$
                    \beta<\mu s<\beta+\lambda<1 .                 \tag{3}
$$
For each prescribed $b$ the support of its forward tuple has size $O(Y3^{-d})$. Under the unconditioned law, outside arbitrarily small probability,
$$
          Q_n=n/2+O(\sqrt n),\qquad
          0\le T^n y-3^{Q_n}2^{-n}y\le n^B
$$
for fixed $B$ depending on the allowed error. These bounds follow from [Late §2](LATE.md) on the **full** interval, then restriction to odds. For $s<1$ they follow directly by complete parity periods and the square-root moment of the offset. At an atom of the tuple the last two fields restrict $y$ to an interval of length $2^{\mu n+o(L)}$, and the tape restricts $y$ to a single class modulo $2^t$. Thus the retained probability of the entire support is at most
$$
              O\big(3^{-d}(1+2^{\mu n-t+o(L)})\big)=o(1).
$$
This is uniform in the class. For earlier observations, one can always compute a later observation satisfying (3) from the earlier one.

## 3. Pass to the selected experiment

By [Clock §§1 and 5](../strike/CLOCK.md), $\gamma D/L\to C\alpha$ in selected probability. Each fixed list of $D$ gaps forces a single endpoint residue modulo $3^D$ by the inverse equations. On the lower side take a small fixed $\eta>0$ and retain paths of length at least $\lfloor(C\alpha-\eta)L/\gamma\rfloor$. Their selected mass tends to one. Test whether the observed tuple belongs to the support for the trits forced by this many first gaps. This holds on the selected experiment. Under the comparison product it has probability tending to zero by §2 at a later time satisfying (3) if necessary. Choose $\eta$ smaller than the strict margin. This proves the first part of (1).

For the upper side choose a small fixed $\eta>0$ and truncate the path weights, event and sampler to depths below $d=\lfloor(C\alpha+\eta)L/\gamma\rfloor$. Take $\eta$ small enough for (2) at the chosen or an earlier time, and $C\alpha+\eta<.99$. The cost in selected TV is $o(1)$ by [Clock §5](../strike/CLOCK.md), since $d$ exceeds $\log u/m$ by a fixed proportional margin. The truncated experiment depends only on $y\bmod3^d$ and auxiliary randomness. Conditional on any such residue, the forward comparison in §2 is uniform. Mixing by the selected weights now proves the other half of (1). This also works for any fixed number of independent conditional path samples, or with the first $d$ trits themselves adjoined on the selected side of the product.

A single bounded escaping source would give visits at weights of order $y^2$. The sampling hypothesis in this note stops at $Y^{1/25}$. The sharpness in (1) refers to the observation time within that range.

