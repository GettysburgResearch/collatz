# A decreasing finite upper bound for the missing harmonic correction

**Proposed elementary refinement of [Roots §4](Roots.md).** This gives separately the mass of all components and that of the escaping components. It uses no outside finite verification threshold.

Let $T(2u)=u,\ T(2u+1)=3u+2$, and identify components by intersection of forward orbits. Write $\mathcal M$ for their least positive members. For integers $n\ge32$ form the finite set
$$
 S_n=\{1\le x<2^n:\ T^i x\ne T^j s\text{ for every }s<x,\ s>0,\ 0\le i,j\le n\}.
$$
Let $A_n\subseteq S_n$ keep only launches with $n+1$ distinct states from dates zero through $n$. We construct explicit positive rational $b_k$ such that, with $R_n=\sum_{k\ge n}b_k$,
$$
 U_n=R_n+\sum_{x\in S_n}\frac1x\ \downarrow\ \sum_{m\in\mathcal M}\frac1m,
 \qquad
 V_n=R_n+\sum_{x\in A_n}\frac1x\ \downarrow\
        \sum_{\substack{m\in\mathcal M\\\text{escaping}}}\frac1m .
$$
Here the arrows mean nonincreasing convergence. The full positive conjecture is $\lim U_n=1$, and the absence of escape alone is $\lim V_n=0$. The finite sums only use trajectories up to the indicated deadline. For example, unconditionally,
$$
                   \sum_{m\in\mathcal M,\ m\ge 2^{71}}\frac1m
                         \le R_{71}<0.007998 .
$$
A complete finite convergence check below $2^{71}$ would give the bound $1.007998$ on the full mass. No such check is part of this calculation. These bounds still allow isolated large exceptional minima.

## 1. The shell bound

A launch $x\in S_{k+1}$ in the shell $2^k\le x<2^{k+1}$ has $T^j x\ge x$ for $j\le k$, by testing the empty incoming word. If $r_j$ counts its first $j$ odd departures, then
$$
  \frac{3^{r_j}}{2^j}\ge e^{-j/(3x)}\ge1-\frac{j}{3x},
                  \qquad 3\cdot3^{r_j}\ge3\cdot2^j-j .           \tag{1}
$$
This follows by bounding the physical odd-step correction by $1+1/(3x)$ at each date.

Additionally $x\bmod9$ belongs to $\{0,1,3,6,7\}$. For $x\equiv2\bmod3$ the odd predecessor is smaller. For $x\equiv4\bmod9$, the inverse path
$$
                 x,\quad 2x,\quad(4x-1)/3,\quad(8x-5)/9
$$
supplies a smaller visitor. These tests have length at most three.

Apply also a test at native date $I=20$. For the prefix $w$ of this length with count $r$, use the forward formula $y=(3^r x+D_w)/2^I$. Discard the word if an incoming word of length $l<I$ and count $s\le r$ gives a strictly higher gain and is legal at $y$. This is a test on $w$ alone, since
$$
           y\equiv2^{-I}D_w\pmod{3^s}.
$$
Legality means $y\equiv2^{-l}D_v\bmod3^s$ for the incoming word $v$. It guarantees a positive integral source by inversion. The gain improvement is at least $2^{-I}$. Since $x\ge2^{32}$ and the native offset is below $(3/2)^I<2^{12}$, the source is strictly smaller. Thus all discarded prefixes violate the finite tests.

Let $C(b)$ count the length-$b$ words passing (1) and this date-20 test. The surviving counts at date 20 in order of odd count $13,\ldots,20$ are
$$
               3174,\ 5683,\ 4251,\ 1976,\ 632,\ 135,\ 18,\ 1 .
$$
These are obtained by direct word enumeration. Extend to greater lengths by keeping counts by current odd count, appending either letter and retaining (1).

Choose $2\le d\le8$ and $b=k-d$. Each surviving word corresponds to one low residue $u\bmod 2^b$. The possible $x=u+2^b t$ with $0\le u<2^b$ have $2^d\le t<2^{d+1}$. Hence the reciprocal sum of the shell is at most
$$
 B(k,d)=\frac{C(k-d)}{2^{k-d}}
 \max_{z\bmod9}\sum_{\substack{2^d\le t<2^{d+1}\\
 z+2^{k-d}t\bmod9\ \in\ \{0,1,3,6,7\}}}\frac1t .
$$
This upper bound does not assume independence of a binary parity word and the ternary residue of its representative.

## 2. A rational tail and convergence

For all $k\ge32$, (1) implies $r_k\ge5k/8$ since $(3^{5/8}/2)^k\le243/256<1-k/(3\cdot2^k)$. Each length-$k$ word occurs exactly once in that shell. Using the binomial theorem with weight $5/3$ per odd gives the additional bound
$$
      \left(\frac43(3/5)^{5/8}\right)^k<(97/100)^k.
$$
Take $b_k$ to be the minimum of $(97/100)^k$ and all the bounds $B(k,d)$ for $32\le k\le1024$, then $(97/100)^k$ alone afterwards. Thus every $R_n$ is an exactly computable rational with a geometric final tail. The [check_mass.py](check_mass.py) script replays the counts and verifies the following bounds.

| $n$ | Upper bound on $R_n$ |
|---:|---:|
| 32 | 0.064150 |
| 64 | 0.011310 |
| 71 | 0.007998 |
| 100 | 0.002046 |
| 128 | 0.000585 |
| 256 | 0.000002971 |

A new shell in either finite sum costs at most $b_n$, while earlier shells can only lose members. This proves monotonicity. Every fixed launch eventually leaves $S_n$ unless it is the minimum of its whole component. Among these minima, exactly the escaping ones remain in $A_n$ forever. The summable shell bounds let us pass to the limit. The argument provides no effective disappearance date for the remaining false survivors in a fixed shell.

