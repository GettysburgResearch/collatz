# Growth and no smaller synchronous partner have the same exponential cost as growth alone

**Proposed theorem.** This is an obstruction to one proof strategy for the shortcut Collatz map. The comparison here covers **every** smaller positive integer at the same time, even if the numbers of odd steps differ. It leaves unequal arrival times open. The word counts below use a finite alphabet and ordinary positive integer realizations. There is no assumption about ultimate convergence.

## 1. Statement

Put $T(2x)=x$, $T(2x+1)=3x+2$, $\alpha=\log_3 2$, and let $h_2$ be binary entropy. Count the $n$-bit integers $x$ with the following two properties.

1. $T^j(x)>x$ for $1\le j\le n$.
2. For every $1\le m<x$ and $1\le j\le n$, $T^j(m)\ne T^j(x)$.

Then the count is

$$
                        2^{(h_2(\alpha)+o(1))n}.                     \tag{1}
$$

The same rate holds if property 2 is dropped. In the lower bound one may require $3^{Q_j(x)}>2^j$ for **every** $1\le j\le n$, where $Q_j$ counts the odd departures before time $j$.

The main point is a stronger probability statement on parity words. Give the successive parity symbols independent probability $p$ of 1, for any fixed $\alpha<p<1$. With **positive probability**, every nonempty prefix has growing multiplier and passes the arithmetic test in §2. At each prefix, the test simultaneously excludes all same-count smaller translates and all larger-count competitors with the requisite congruence. Passing to ordinary integers requires an additional height estimate in §5.

## 2. A finite arithmetic test

For a binary word $w$ of length $t$, let $q=q(w)$ be its number of ones. At the one positions $0\le i_1<\cdots<i_q<t$, set

$$
 D(w)=\sum_{r=1}^q 2^{i_r}3^{q-r},\qquad
 R(w)=D(w)/3^q,\qquad A(w)=3^q/2^t.
$$

For a start with parity word $w$, the endpoint is $A(w)(x+R(w))$. This follows by applying the two affine branches. In particular

$$
 D(uv)=3^{q(v)}D(u)+2^{|u|}D(v).
$$

At fixed $t,q$ the values $D$ are distinct. At the first differing bit $i$ of two words the earlier contributions agree, the contribution at $i$ differs by $2^i$ times an odd number, and the later differences are divisible by $2^{i+1}$.

Group all length-$t$ words by $(q,D\bmod 3^q)$. In each occupied group mark the word with the **largest** $D$. Call the set of marks $M_t$. Equivalently the marked word has the smallest initial value at any shared endpoint of its group. Define $E_t$ to consist of those marks $w$ for which there is **no** word $v$ of length $t$ satisfying

$$
              q(v)>q(w),\qquad D(v)\equiv D(w)\pmod{3^{q(w)}}.        \tag{2}
$$

Indeed, if $T^t(m)=T^t(x)$ on words $v,w$ and $q(v)\ge q(w)$, the endpoint equation forces the displayed congruence. When the counts agree it also forces $D(v)>D(w)$ for $m<x$.

Two elementary closure properties will be useful.

* If $w\in E_t$, every prefix belongs to the corresponding $E_j$. Otherwise append the same remaining word to a witness of failure and apply the concatenation formula.
* If $w\in E_t$, then $1^k w\in E_{t+k}$ for every $k\ge0$. A competing word $av$ with $|a|=k$ and at least $k+q(w)$ ones must have $q(v)\ge q(w)$. Reduction of the full congruence modulo $3^{q(w)}$ gives $D(v)\equiv D(w)$ since $2^k$ is invertible. Thus $q(v)=q(w)$, forcing $a=1^k$. Now the full congruence and the maximality of $D(w)$ exclude a larger $D(v)$.

## 3. Why enough marks survive

Write $\mu_p$ for the Bernoulli word law and $\rho=(1-p)/p$. If $p>1/2$ then for every $t$,

$$
             \mu_p(E_t)\ge (1-\rho)\mu_p(M_t).                      \tag{3}
$$

To see this, view occupied groups as nodes at depth $q$ in a ternary tree, with ancestorhood given by reduction modulo $3^q$. Each mark outside $E_t$ has an occupied strict descendant. Send it to one of the nearest such descendants, marking that group as usual. The map is injective. Two distinct ancestors of the same descendant lie on a chain, so the intervening occupied group would contradict nearest choice. The image has weight at least $1/\rho$ times that of the source, since the word length is fixed and the number of ones increases. Summing proves (3).

For $p>\alpha$, $\inf_t\mu_p(M_t)>0$. Along a random infinite word the partial sums $R(w_{[0,t)})$ increase to a finite value almost surely. Indeed the strong law gives $q(w_{[0,j)})/j\to p$, so the summands $2^i/3^{q(w_{[0,i+1)})}$ at one positions eventually decay exponentially. Choose a fixed integer $B$ so the limiting sum is below $B$ with probability at least $1/2$. In each group the distinct $R$ values differ by integers, hence at most $B$ are in $[0,B)$. All members have identical weight. Therefore $\mu_p(M_t)\ge1/(2B)$, even if some selected marks themselves have large $R$.

## 4. Enforcing growth at every prefix

By (3) and prefix closure, $E_\infty$, the event that all prefixes pass, has probability at least $(1-\rho)/(2B)$. The strong law also gives

$$
      \inf_{j\ge0} \big(Q_j\log 3-j\log 2\big)>-\infty
      \quad\text{almost surely}.
$$

Consequently some fixed $k$ gives a positive-probability subset of $E_\infty$ where this infimum exceeds $-k\log(3/2)$. Prepending $k$ ones costs a factor $p^k$, preserves the test by §2 and forces strict growth of all prefix multipliers. This proves the positive-probability assertion. In particular, for these biased laws the probability of passing every test, conditional on all multipliers growing through time $t$, stays bounded below independently of $t$.

## 5. Returning to ordinary binary inputs

Let $F_t$ be the length-$t$ event of growth at every prefix and membership in $E_t$. We have $\mu_p(F_t)\downarrow c_p>0$ for $p>\alpha$. Every parity word determines a unique input residue modulo $2^t$. Inductively the two possible lifts from length $j$ to $j+1$ differ by $2^j$ at input, so after $j$ steps they differ by the odd number $3^{Q_j}$ and force opposite next parity. Thus conditioned on the first $n-1$ symbols the probability that the top bit of the length-$n$ residue is one is at least $1-p$. It follows that

$$
 \mu_p(F_n\cap\{\text{top bit one}\})\ge
 (1-p)\mu_p(F_{n-1})-\mu_p(F_{n-1}\setminus F_n).
$$

The right side tends to $(1-p)c_p>0$. On these $n$-bit starts, property 1 holds by the multiplier, and §2 excludes all same-time smaller competitors with equal or greater odd count. For fewer odd steps, if $v$ at length $j\le n$ has $s<q(w)$ ones, then $R(v)\le 2^{j-s}$ by moving all one positions as far right as possible. Hence for $m<x$,

$$
 T^j(m)\le \frac{3^s}{2^j}(m+2^{j-s})
      < \frac{3^{s+1}}{2^j}x\le T^j(x),
$$

since $2^j\le 2^n\le 2x$. This proves property 2.

On a set of probability tending to one, $|Q_n-pn|\le n^{2/3}$, and each word there has weight $2^{-nh_2(p)+o(n)}$. The positive probability just proved therefore gives a count with lower exponential rate at least $h_2(p)$. Take $p\downarrow\alpha$. For the upper bound, property 1 alone at time $n$ gives

$$
  1< T^n(x)/x\le 3\cdot 3^{Q_n(x)}/2^n.
$$

Thus $Q_n>\alpha n-1$ and the binomial upper tail gives rate at most $h_2(\alpha)$.

## 6. Interpretation

This tests the ordinary minimum-source proposal from [the merger survey](../sources/mergers.md). It does not address a competitor arriving on a different date, or a later comparison on a single fixed ordinary orbit. The infinite random bits in §4 are a counting device. Every integer counted in (1) is an ordinary finite integer and the construction permits that integer to vary with $n$. The result controls an exponential rate, leaving open even a vanishing fraction within the growth-conditioned population at the critical bias.

**Finite replay.** Run `python3 check_synchronous.py` with assertions enabled. It enumerates every residue through 16 bits, computes the weighted injection and both closure tests, and checks certified starts against the true least positive predecessor list at equal time. At 16 bits, 1,056 stay above their start, 861 also avoid a smaller same-time partner and the test certifies 861. Equality of the last two counts is not assumed in the proof.
