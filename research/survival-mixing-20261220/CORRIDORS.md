# A sharp horizon for tests at every date of an ordinary trajectory

**21 December 2026 · PROPOSED, SOURCE-QUALIFIED.** Use [Killed §§1–2](KILLED.md), [Flux §§1–3][flux] and [Concentration (1)–(3)][conc]. For sharpness we also use [Octaves (1)][oct]. These written inputs are pinned below. The comparison concerns an ordinary random positive integer, with no padding or restriction of its low digits.

## 1. Result

Take $X$ uniform in $[2^n,2^{n+1})$ and the positive shortcut. At date $i$ put $b_i=2Q_i-i$ and $e_i=T^i X\bmod2$. Take $S_i$ to be the fair simple walk from zero and $f_i$ its next fair bit. Let $\rho=1-(\log_2 3)/2$ and $L_n=n/\rho$. For **any** functions $g_i:\mathbb Z\times\{0,1\}\to[0,1]$ let
$$
 \mathcal D(n,t)=\sup_{(g_i)}\left|
 \mathbb E\prod_{i=0}^{t-1}g_i(b_i,e_i)
     -\mathbb E\prod_{i=0}^{t-1}g_i(S_i,f_i)\right|.
$$
This permits a deterministic allowed set of counts at each date and any allowed subset of next bits at each count. It includes first passage, a moving corridor with holes, and a test fixing any prescribed subset of the bits. The decisions can use the present count and the date. A general test storing the past need not have this form.

For $n\le t\le L_n$ put $u=L_n-t$. There is an absolute $c>0$ such that for every fixed $A>0$
$$
  \boxed{\displaystyle \mathcal D(n,t)
       \ll_A n^{-A}+\exp(-cu^2/n).}                              \tag{1}
$$
For $t\le n$ the distance is zero by the parity bijection. For any sequence of integer horizons,
$$
     \mathcal D(n,t)\to0
        \quad\Longleftrightarrow\quad
                    (L_n-t)/\sqrt n\to+\infty .                 \tag{2}
$$
The loss in the final window is necessary already for trajectories reaching 1. No failure of Collatz is assumed. The result does **not** assert small total variation for full parity words. For $t>n$ even the support bound gives total variation at least $1-2^{n-t}$.

## 2. A trit-periodic approximation independent of the test

Use again a strict record at $v$ of $11i-20Q_i$ with endpoint $y>2$. Fix its grade $j$. Set $R=2^v3^{-j}$. Give each incoming launch weight
$$
                    R^{-1}\prod_{i<v}g_i(b_i,e_i)
$$
and call the sum $V_{v,j}(y;g)$. It is bounded uniformly by Flux, and trit-periodic with period dividing $3^j$. Its mean on the trits is the fair probability weight of that record and grade with the same factors. These assertions follow as in Killed (2).

For each $1\le m\le v$ there is a function $W(y)$ of period $3^m$ such that for all $B$
$$
           \sup_{y>2}|V_{v,j}(y;g)-W(y)|\ll_B m^{-B}.             \tag{3}
$$
In particular its norm is bounded absolutely, and its mean differs from the exact trit mean by the same error. The constants are independent of the **whole list** of functions.

Here is the recursion. Killed §1 still holds with the product of the $g_i$ on the initial segment in place of its barrier indicator. Fixing pair sums reduces each orientation to two weights $r,s\in[0,1]$. Its factor has modulus $|r+s\exp(i\theta)|/2$. The maximum on the square is at a corner by convexity, so the bound at every white mixed pair is unchanged. The suffix mass and Fourier norm bounds there only use nonnegative weights at most one. In particular a test of the suffix may use the count at the split. At fixed suffix count and total count that value is known.

Delete the first step as in Killed §2. For bit $e$ use the factor $g_0(0,e)$ and the shifted remaining list $g^{e}_i(b,f)=g_{i+1}(b+2e-1,f)$. Then
$$
 V_{v,j}(y;g)
  =\tfrac12\sum_{e=0}^1g_0(0,e)V_{v-1,j-e}(y;g^e)
                           +O_B((1+v)^{-B}) .                    \tag{4}
$$
Indeed the small-score deletion costs the same exponential error after dropping the test. With large score the early record comparisons are automatic, and all factors beyond the early segment are a function of its grade and state, with the shift. The preceding trit estimate applies, on the same enclosing interval as in Killed. Equivalently do this first with actual $y/x$ weights and take the limit along a fixed trit class. Invalid grades are zero. Stop deletion with $m$ steps remaining. Every split has total coefficient at most one, so summing the uniform errors proves (3) on increasing $B$. The surviving functions all have period dividing $3^m$. There is no factor counting the possible lists or prefixes.

## 3. Comparison on an octave

For $u<n^{1/4}$ the second term of (1) suffices. Otherwise fix $M=\lceil\log^2(2+n)\rceil$. On the ordinary side we can restrict to the event that the last strict record above 2 on the whole trajectory is at date $J\ge t$, with error $O(\exp(-c_1u^2/n))$. To see this, the terminal $Y$ has octave probability $O(1/y)$ at $y$ by [Octaves (1)][oct], and the terminal set has a power tail for these weights by Flux (3). Thus $\log_2Y>\rho u/2$ costs $O(\exp(-c_2 u))$. Otherwise use Concentration (2) for $J$. We can also discard $|b_v|>\rho u/(2\gamma)$ anywhere through $t$ on this event by Concentration (1), where $\gamma=\log_2 3$. On the fair side the analogous maximal estimate follows from the exponential walk bound.

Let $v$ be the last strict record through $t$, and $s=t-v$. When $J\ge t$, all states through $t$ are above 2. The cost of $s>M$ is smaller than every power of $n$ by the long-gap argument in [Catalan §2](CATALAN.md) on this octave. In the fair experiment the nonpositive suffix score costs $O(e^{-c_3 M})$ by summing a binomial tail. We can now compare the events given by $s\le M$, $|2j-v|\le\rho u/(2\gamma)$ at the cut and $y=T^vX>2$ on the ordinary side, **without** restricting the future to $J\ge t$. Restoring it in this way costs at most the original bound for $J<t$. The corresponding fair events use no $y$ constraint.

For each $v,j$ in this range put $D=2^n/R$. Then
$$
       \log_2 D=n-\rho v+(\gamma/2)(2j-v)\ge3\rho u/4 .
$$
The remaining $s$ letters must have nonpositive score on each prefix. This test and the remaining factors together make a function $B(y)$ of period $2^s$ and values in $[0,1]$. Its period mean is the fair suffix weight by parity lifting. The condition on the original launch is $D\le y<2D$ up to bounded endpoint errors, since $x=R(y-Z)$ with $Z$ uniformly bounded by Flux §2 for a strict record. Each endpoint integer costs $O(1/D)$ by the boundedness of $V$. Thus the exact ordinary expectation on this part equals
$$
       {1\over D}\sum_{D\le y<2D}V_{v,j}(y;g) B(y)+O(1/D).        \tag{5}
$$
In $V$ take only the first $v$ factors. Use (3) with $m=\lfloor n^{1/8}\rfloor$. The mean on a period of $W B$ is the product of means, since $2^s$ and $3^m$ are coprime. The end effect is $O(2^M3^m/D)$, smaller than every inverse power. Restoring the trit mean gives precisely the product of the two fair weights, hence the fair expectation for this cut and grade. Sum over the polynomially many choices and increase the error exponent. This proves (1).

## 4. Sharpness and first passage

If the condition on the right of (2) fails, along some subsequence $t\ge L_n-C\sqrt n$ for a fixed $C$. By Octaves (1), there is positive lower probability that the last terminal is 4 and $J\le L_n-(C+1)\sqrt n$. Indeed $H(4)>0$ by Flux. The next two states are 2 and 1, so for any fixed $r$ the final $r$ departures before $t$ alternate on this event for large $n$. One of the two alternating words has probability bounded below by half that positive bound. In the fair law it has probability $2^{-r}$. Take $r$ sufficiently large and test this particular word. This proves necessity. Sufficiency is (1).

For example let $\sigma$ be the first date with $b_i=1$. For any fixed $\beta>1/2$ there is a coupling, failing with probability $O_A(n^{-A})$ for every fixed $A$, of $\sigma$ censored at $\lfloor L_n-n^\beta\rfloor$ with the identically censored fair first passage (for positive horizons). Indeed each single date is a corridor test, and we can sum the errors before a maximal coupling. This works even after conditioning on survival through the initial $n$ bits by increasing $A$ first. The event has probability of order $n^{-1/2}$. [Window](GATE.md) gives the subsequent split.

[flux]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/FLUX.md
[conc]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/CONCENTRATION.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/a4e60cc84dbc6385726d703f3fe307fa1d433c5b/research/inverse-circuits-20261220/records/OCTAVES.md
