# A forced relative bias on the remaining origins

**PROPOSED.** The analytic upper in [ORIGINS](ORIGINS.md) can be attacked by a trit test with a fixed margin. This test uses only elementary estimates, without a density or angular input. Its uniform trit expectation is below $0.77$. A failure forces an expectation above $0.99996$ under the ordinary reciprocal weights on the origins. Proving a sufficiently small upper for the latter law is open.

Use $D,\theta,K_t,K$ from ORIGINS. For a nonempty binary word $w$ of length $n$ with $q$ odd departures set $L_w=3^q/2^n$. Retain the word if its total score is nonpositive but **every nonempty proper suffix** has strictly positive score. Equivalently, read backwards and stop at the first weak descent of the score to or below zero. For each word there is one residue of legal endpoints $z\bmod3^q$, denoted $I_w$. Indeed run the inverse steps backwards, doubling or taking $(2y-1)/3$ when the trit permits. Every legal positive endpoint gives a positive ordinary start. Put
$$
      B(z)=\sum_{\text{retained }w} L_w\mathbf1_{I_w}(z),
      \qquad B_N(z)=\sum_{\substack{\text{retained }w\\|w|\le N}}
                     L_w\mathbf1_{I_w}(z).
$$

## 1. Uniform convergence on trit residues

Every retained word starts odd and its score lies between $-3691$ and zero. Its every nonempty prefix has nonpositive score, by subtracting a proper suffix. For fixed $n,q$ put $R=1/L_w$. Then $R\ge3^{-3691/10000}(2/3^\theta)^n$ and, as in (8) of ORIGINS, each legal positive start into $z$ lies in $[R(z-C_0),Rz]$. Only proper suffixes are needed to control the affine remainder, and $C_0<32768$.

Choose any fixed $0<b<1-\theta\log_2 3$. In this start interval, the first $l=\lfloor bn\rfloor$ parities must have at least $\theta l$ odd departures. Complete binary periods and one remainder bound the count by
$$
        O\big(R\,2^{-l(1-H_2(\theta))}+2^l\big).
$$
Each start has only one forward word. Weight by $1/R$ and sum over grades. This proves $\|B-B_N\|_\infty\ll e^{-cN}$ for some absolute $c>0$. The finite rows are periodic, so a bound proved by counting positive representatives is uniform on the trit ring as well.

Under uniform trits each word has mean weight $2^{-n}$. Consequently the mean of $B$ is the probability that the fair score walk ever returns to or below zero after launch. This is **less than $0.77$**. In score units divided by 10000 the increments are $\theta,\theta-1$. The expectation of the exponential of the negative increment is $(e^{-\theta}+e^{1-\theta})/2<1$. After the first positive step, stopping this nonnegative supermartingale at the first nonpositive score or a finite horizon bounds the ruin probability by $e^{-\theta}<0.54$. Let the horizon increase. This gives the asserted bound, also valid for every $B_N$.

## 2. The exact return on the exceptional positive integers

Suppose a failure exists with minimum $m$. By the finite run in PRESSURE, $m>2^{30}$. Set $U=\sum_{x\in K}1/x$ and $\eta(x)=1/(Ux)$ on $K$. Finiteness follows from the elementary prefix count. Every $x\in K$ is a failure, so $D_j(x)\to-\infty$ by the product estimate in ORIGINS §4. Among dates $j\ge1$ take the **first** maximum, at $n$. The word up to $n$ is retained and $z=T^n x$ belongs to $K$. Conversely attach any retained word to any legal $z\in K$. The resulting start is in $K$ and the first maximum over positive dates is exactly $n$. This proves a bijection, including in a nontrivial periodic component.

For this pair write $z=L_w x+v_w$ with $0\le v_w\le C_0$. Then $z/x=L_w/(1-v_w/z)$. Sum the exact weights $1/x$ via the bijection and divide by $U$. This gives
$$
             1-C_0/m\le\mathbb E_\eta B\le1.
$$
The lower bound exceeds $0.99996$. In particular there is a **fixed** finite $N_0$, independent of any putative failure, such that for every $N\ge N_0$ the expectation of $B_N$ exceeds $0.99$. The onset from the uniform convergence proof can be very large.

## 3. A finite signed target

Fix any such $N$. Consider
$$
          E_{t,N}=\sum_{\substack{1\le x<2^t\\ x\in K_t}}
                           \frac{B_N(x)-0.99}{x}.
$$
By the same octave bound as in ORIGINS, this converges to zero if there is no failure, and to $U(\mathbb E_\eta B_N-0.99)>0$ otherwise. Hence it suffices to show $\liminf_t E_{t,N}\le0$ for arbitrarily large fixed $N$. The order of limits avoids assuming a uniform estimate on moving masks.

There is a direct obstruction to the most immediate upper. A single odd word of length one contributes $3/2$ on $z\equiv2\bmod3$. This high weight can occur on starts passing arbitrarily many forward prefix tests by the Chinese remainder theorem. The uniform trit average is small, but the ordinary harmonic weights on the exceptional starts must be addressed. A pointwise bound by one or an exchange for uniform trits would be invalid.
## 4. Amplifying the separation without a fresh-input assumption

The one-step comparison can be iterated, even though the actual distribution on origins is unknown. For bounded nonnegative $g$ define
$$
  (Pg)(z)=\sum_{w:\ z\in I_w} L_w g(X_w(z)),
$$
over the retained words, with $X_w$ the integral inverse. Let $P_N$ restrict to lengths through $N$. On the trit ring this inverse is defined on the cylinder $I_w$. On positive integers it is the actual positive parent. The series converges in operator norm by §1. In particular $P1=B$.

Let $\mathcal H$ denote Haar probability on the trit ring. On $I_w$ the inverse sends conditional Haar measure to Haar measure, since division by $3^q$ removes the specified trits and the remaining multiplier $2^n$ is a unit. Hence
$$
 \int Pg\,d\mathcal H=\left(\int B\,d\mathcal H\right)\int g\,d\mathcal H .
$$
On the exceptional origins, use the exact bijection of §2. Denote the next origin by $z(x)$ and the selected word by $w(x)$. Then
$$
 \int Pg\,d\eta=\sum_{x\in K}\eta(x)
       \left(1-\frac{v_{w(x)}}{z(x)}\right)g(x)
                \ge(1-2^{-15})\int g\,d\eta .
$$
Here the factor is obtained from $L_w/z=(1-v_w/z)/x$. No mixing of the returned input is presumed. Iteration gives the simultaneous bounds
$$
  \int P^{100}1\,d\mathcal H < 0.77^{100}<4.5\cdot10^{-12},\qquad
  \int P^{100}1\,d\eta\ \ge(1-2^{-15})^{100}>0.9969.               \tag{1}
$$
Uniform operator approximation implies that **one finite nonnegative trit test** $P_N^{100}1$ has uniform mean below $4.5\cdot10^{-12}$ and forced expectation above $0.996$ on failure, for every sufficiently large fixed $N$. It uses at most $100N$ trits. The onset is independent of the actual origins. No claim is made that this depth is practical.

Thus a one-sided upper by $1/2$ under the actual normalized weights on $K_t\cap[1,2^t)$ along an unbounded subsequence would suffice for any such fixed test. If the set is empty assign the normalized average zero. Indeed on failure the denominator converges to $U>0$ and the numerator converges as in §3. Equivalently one may seek a nonpositive liminf of the signed unnormalized sum with $P_N^{100}1-1/2$. These upper estimates remain **open**. The integrands can be large, and the small uniform mean does not imply a comparably small mean on the set of origins.

[ladder.py](ladder.py) verifies the legal-word and return calculation for short words, including the finite mean $701/1024$ through length 13. The two 100th-power bounds are rational comparisons. They concern expectations of a nonnegative test, not probabilities of an event or a bound on the proportion of failures.
## 5. One explicit finite test

We can make §4 quantitative without estimating a product of 100 operator norms. Let $G$ keep the words of $P^{100}1$ whose **total** length is at most $64\,000\,000$. Then
$$
  0\le P^{100}1-G\le 2^{-26},\qquad
  \int G\,d\mathcal H<4.5\cdot10^{-12},\qquad
  \int G\,d\eta>0.9969\quad\text{on failure}.                       \tag{2}
$$
Also $G\le P_N^{100}1$ for $N=64\,000\,000$. This is an explicit mathematical cutoff. No such large table was constructed.

Indeed the cut into 100 words is unique, by reading backwards to each first weak descent. The concatenated path of length $n$ has **every prefix** nonpositive, total score in $[-369100,0]$, and every suffix score at least $-369100$. At most 38 grades $q$ are possible. For fixed $n,q$ write $R=2^n/3^q$. Since $3^{37}<2^{59}$, we have
$$
 R\ge2^{-59}(2/3^\theta)^n,\qquad
       R(z-2^{74})\le x\le Rz.
$$
For the second estimate each suffix of length $j$ has grade at most $\theta j+36.91$, so the additive bound in ORIGINS (8) increases by at most $2^{59}$.

Use $l=\lfloor n/25000\rfloor$. The number of starts per grade in this interval is at most
$$
       2^{74}R\,2^{-l/20}+2\cdot2^l .
$$
This follows by complete binary periods and the prefix test at $l$. Each individual start accounts for at most one word at length $n$. Now $1-\theta\log_2 3>42/10^6$, equivalently $3^{630900}<2^{999958}$. After division by $R$ and summation over grades the cost at length $n$ is at most $2^{82}2^{-n/500000}$. Group the tail after $64\,000\,000$ into stretches of 500000 terms. Its total is at most $2^{82}\cdot 10^6\cdot 2^{-128}<2^{-26}$. This argument applies to every positive $z$, hence to the periodic finite subsums on all trits. Subtracting $2^{-26}$ from $(1-2^{-15})^{100}$ proves (2).

In particular the signed target in §3 with $B_N-0.99$ replaced by the single explicit $G-1/2$ suffices. Even here the unknown estimate concerns the distribution of the starts that pass **all initial** grade constraints, not the distribution of a fresh trit string.
