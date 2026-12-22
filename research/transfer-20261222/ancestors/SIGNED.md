# A positive ancestor problem with a negative correction

**PROPOSED.** [Prefix](PREFIX.md) treats arbitrary prescribed low bits. This note takes a run of $t$ ones. The extra arrivals beyond the launch-only test are indexed exactly by **negative integers flowing to $-1$**. A summable tail makes the trit test independent of the length of a growing run. In particular, in the following experiment the fraction with a smaller ancestor at the moving endpoint stays strictly below one half.

Use $x=2^t(v+1)-1$ with $v$ uniform in $[2^n,2^{n+1})$, and
$$
             Y=T^t x=3^t(v+1)-1.
$$
We prescribe at least $t$ initial odd departures, allowing more. Use the deadlines of [Prefix](PREFIX.md). The simplest case takes $t=\lfloor n/20\rfloor$ and allows **unlimited** incoming time. Denote by $B_{t,L}$ the indicator that some $m<x$ reaches $Y$ by that deadline, always requiring $m>0$.

There are functions $F_t$ of an infinite trit string, including a limiting $F_\infty$. Write $\mathcal H$ for Haar probability, meaning that all residues modulo each power of three are uniform. For any allowed sequence with $t\to\infty$ and $L-t\to\infty$,
$$
    \Pr(B_{t,L}=1)\longrightarrow\mathcal H(F_\infty=1),
    \qquad
               0.479<\mathcal H(F_\infty=1)<0.496 .                \tag{1}
$$
The bounds in (1) are finite rational checks in [signed.py](signed.py). These are proportions in this experiment, not proportions of starts violating Collatz. For $L=\infty$ the limit assertion only uses the range $t\le n/20$. No other repo estimates are required.

## 1. Exact cutting at the t-th inverse odd step

For $b\ge0$ define $D_{t,b}$ by starting at $d=0$ and using
$$
         E:\ d\mapsto2d+1,\qquad O:\ d\mapsto2d/3\quad(3\mid d).
$$
Use $b$ copies of E and $t$ of O, with the last step O. Include $D_{t,0}=\{0\}$ even for $t=0$, and $D_{0,b}=\varnothing$ for $b>0$. These are the allowed endpoints. They correspond to the negative integer $-1-d$ reaching $-1$ with $b$ even steps and $t$ odd ones, starting odd for nonempty paths.

Indeed in the coordinate $z+1$, inverse Collatz steps are $w\mapsto 2w-1$ and $w\mapsto2w/3$. Starting with $Y+1$, after $b'$ even and $a'$ odd inverse steps the coordinate is
$$
                   2^{b'+a'}3^{t-a'}(v+1)-d.
$$
The next O, when $a'<t$, requires exactly $3\mid d$. Thus after precisely $t$ odd steps and stopping right there, the positive state is
$$
                   P=2^b(x+1)-d-1,\qquad d\in D_{t,b}.            \tag{2}
$$
All inverse paths here are positive on the actual problem. For $b>0$, $d$ is positive and even, and $d\le(2/3)(2^b-1)$, since the O steps never increase it and the last one is O. Hence $b\ge2$ if such a correction occurs.

Every arrival from below $x$ has **more** than $t$ odd steps. Indeed $T(z)+1\le z+1$ on even departures and equals $3(z+1)/2$ on odd departures. But $Y+1=(3/2)^t(x+1)$. Consequently (2) is available on every candidate path from a smaller start.

## 2. A union of trit cylinders

For each $b,d$ in (2) continue in reverse by a nonempty word $w$ of length $l$ and odd count $j$. Retain words on which
$$
            3^j>2^{b+l}                                         \tag{3}
$$
for the **first** time, meaning no proper reverse prefix satisfies the strict inequality at its own length and grade. Only integrality of this word into $P$ remains to be tested. By (2) and Prefix §1 it specifies one residue of $x\bmod3^j$. Take the union of these cylinders as $F_t$, and keep only $b+l<J$ as $F_{t,J}$. For the limiting version allow every $d\in D_{\infty,b}=\bigcup_t D_{t,b}$. The sets $D_{t,b}$ increase since we may prepend O at zero.

**Exact finite comparison.** For $1\le J\le n/2$, $F_{t,J}(x)$ equals the test of arrivals of length strictly less than $t+J$, for sufficiently large $n$ in the stated ranges. To see necessity first trim the arrival to the last state below $x$. By (2) and the extra odd count the relative clock is $b+l$ with $j>0$. Prefix (3) there, namely the strict multiplier comparison in [Prefix §1](PREFIX.md), applies since the grade is larger. Thus the remaining reverse path must cross (3). Stop at its first crossing. Conversely a legal crossing supplies a positive inverse start $m\le2^lP/3^j\le2^{b+l}(x+1)/3^j<x$, since $3^j-2^{b+l}\ge1$ and $x>2^{b+l}$.

For $J\ge1$ use the approximation
$$
  \Pr\{B_{t,L}(x)\ne F_{t,J'}(x)\}
        \ll_C 2^{-\delta J}+2^{-cn},
 \quad 1\le J\le n/2,\quad J'=\min(J,L-t+1),                       \tag{4}
$$
with $p,H,\delta,c$ of Prefix (reducing $c$ if needed). For this improvement over its $(1+t+J)$ factor, first truncate at $\lfloor n/2\rfloor$ by Prefix (1), with exponentially small error. For every cylinder before that cutoff, $j\le p(b+l)+1$ by first crossing, so uniform $v$ incurs probability at most a constant times its Haar probability.

For each $r=b+l$ and $b$ there is at most one crossing grade, $j=\lfloor pr\rfloor+1$. There are at most $\binom lj$ words. With $\rho=(1-p)/p$,
$$
   |D_{\infty,b}|\binom lj 3^{-j}
       \le 2^b 2^{Hl}\rho^{j-pl}2^{-r}
       \le 2^{-\delta l}\rho^{pb}.
$$
The binomial bound follows by considering the probability of this grade under Bernoulli-$p$. Since $2^\delta\rho^p<1$, summing over $b$ and $r\ge J$ gives (4) and a Haar tail of the same order.

For the dependence on $t$, after the first E the integer $d$ starts at one, each further E multiplies it by at most three and each O by $2/3$. Thus at most $(b-1)\log_{3/2}3$ subsequent O steps are possible. In particular at fixed $J$ the function $F_{t,J}$ stabilizes exactly. Its distribution on ordinary $x$ differs from Haar by at most $3^J2^{-n}$ in total variation, since $x$ is affine in $v$ with unit slope modulo powers of three. Letting $n$ grow and then $J$ grow proves the limit in (1).

**Why the negative correction matters.** At $b=2,d=2$, $P=4x+1$. Take $x\equiv273\bmod729$. One inverse even followed by six inverse odd steps from $P$ is legal since $8x+3\equiv0\bmod729$. It crosses (3) with $3^6>2^9$. Here $d=2$ comes from E,E,O and leading O steps can be prepended. Thus each $t\ge1$ adds at least this whole cylinder to the launch-only Haar test. The latter is zero on all multiples of three. At $x=273$, the smaller start $191$ reaches $2186$, then $1093=4x+1$, then $410=T x$.

## 3. Enclosing the limiting mass

For one $b,d$, regard reverse words as prefixes of a random tape on which O has probability $3/4$ and E has probability $1/4$. A crossing consumes tape probability $3^j/4^l$, whereas the trit cylinder has probability $3^{-j}$. The latter is bounded by $4^{-b}$ times the former by (3). This is the first-crossing estimate of [PR 248, Ancestors §2][I] with a shifted barrier. The total omitted mass from $b>B$ is at most
$$
           \sum_{b>B} (2^b/3)4^{-b}= 1/(3\cdot2^B).
$$

The exact replay takes $B=12$. For each $0\le b\le B$ it lists all signed displacements by the two recursion rules, skipping leading O steps. It enumerates first crossings through $b+l\le22$ and computes the union of the actual residues by removing overlap with shorter trit cylinders. This gives the lower bound. For the upper bound add the following overcounts separately for each $b,d$.

* Through $l=180$, use the number of later first crossings at each count times $3^{-j}$. To count crossings, start with a single empty word and extend only words that have not yet crossed.
* For words still alive at length 180 multiply their total tape probability by $4^{-b}$. Then include the preceding bound for $b>12$ once overall.

The rounded interval before weakening to (1) is approximately $[0.4790951,0.4954073]$. The code compares fractions before displaying decimals. No finite simulation of an unlimited clock substitutes for the tail argument.

[I]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/coupled/ANCESTORS.md
