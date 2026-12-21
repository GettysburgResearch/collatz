# What the rate would imply for running time on every successful start

**PROPOSED.** This ties [Bridge](BRIDGE.md) to an individual worst-case question. It uses the written [Rate](RATE.md) estimate and the uniform strict suffix row [Cycles (2)](CYCLES.md), including both its lower and upper estimates. These depend on the earlier renewal arguments. No convergence conjecture, pair law or sharp 1.7 correction bound is assumed. Here $T(2v)=v,T(2v+1)=3v+2$ and $\tau(x)$ counts steps to **first** arrival at 1, possibly infinite.

## 1. Consequences

Use $C=p\log(2/\sqrt3)$, the limiting coefficient of [Bridge](BRIDGE.md), where p is the natural density reaching 1. Recall
$$
 r_i=\sum_{\tau(v)=5i,\ Q_{5i}(v)=3i}1/v,\qquad
 Q_j(v)=\#\{0\le l<j:T^l v\text{ is odd}\}.
$$

* If $C-B_m^*=O(1/m)$ then $\tau(x)=o(\sqrt x)$ on **every** successful start as $x\to\infty$. More generally a one-sided lower bound $B_m^*\ge C-O(m^{-\alpha})$ for all sufficiently large m, $0<\alpha\le1$, implies $\tau(x)=O(x^{1/(2\alpha)})$ there.
* The sequence $B_m^*$ has an asymptotic expansion to all orders in integer powers of $1/m$ **if and only if** for every $\epsilon>0$, $\tau(x)=O_\epsilon(x^\epsilon)$ on successes. Here an expansion through order l means remainder $o(m^{-l})$ after including the term of order l. The coefficients, even the constant, need not be specified. This uses the kernel argument in [Expansion](EXPANSION.md).
* In particular proving $B_m^*\ge\log(2/\sqrt3)-O(1/m)$ would prove both Collatz and the stated little-o time bound. A subsequential lower bound tending to the full value alone would prove Collatz with no such time guarantee. The distinction matters if a quantitative estimate seems easier to attack.

The second conclusion concerns the length of the trajectory. Subpolynomial in x permits superpolynomial in the **bit length**. No lower bound on the running time of a different prediction algorithm follows.

## 2. A single long computation contributes to a band of rows

Let $t=\tau(x)<\infty$ be large, with $t\ge1000\log_2(2x)$. If x is divisible by 3, pass to y immediately after its first odd step. That step exists well before arrival, its output is a unit modulo 3, and the elapsed time is at most $\log_2 x+1$. Otherwise take $y=x$. In either case $y\le2x$, $s=\tau(y)\ge.999t$ and $y>2$. Write $j=Q_s(y)$. By [Bridge (5)](BRIDGE.md),
$$
      j=(s-\log_2 y+O(1))/\log_2 3 ,
      \qquad .62s\le j\le .64s
$$
for all sufficiently large t, uniformly. Put $i_0=2j-s$. At **each** integer $|i-i_0|\le\sqrt s$ take the inverse row of y at length $a=5i-s$, count $b=3i-j$. Then
$$
    a\asymp s,\qquad b-a/2=(i-i_0)/2,\qquad t/5\le i\le t/3 .
$$
Indeed $.24s\le i_0\le .28s$. The uniform positive amplitude and $O(1/a)$ error in Cycles (2) give at least $c\,2^a3^{-b}/\sqrt s$ distinct incoming starts for an absolute $c>0$. The central binomial mass has this lower bound after removing the factor $2^a3^{-b}$, by Stirling uniformly on the displayed band. Every such start is at most $2^a3^{-b}y$ by the affine identity. It cannot have hit 1 before reaching y since $y>2$. Its total first time is exactly $5i$ with count $3i$. Therefore
$$
        r_i\gg\frac1{x\sqrt t},\qquad
        \boxed{\displaystyle \sum_{t/5\le i\le t/3}r_i\gg1/x .}   \tag{1}
$$
No summation over **different** x is asserted. Such bands could include the same launch for many choices of x.

With $m=t^2$, [Rate (1)](RATE.md) and (1) give $1/x\ll C-B_m^*+O(1/m)$, meaning a positive constant times $1/x$ is at most $C-B_m^*+K/m$ for an absolute K. This proves the power bound, including the omitted short times by increasing the constant. At exponent 1 Rate also gives $\sum i^2r_i<\infty$, hence $t^2/x\to0$ along any such unbounded times by (1). More generally
$$
           \sum i^d r_i<\infty\quad\Longrightarrow\quad
        \tau(x)=o(x^{1/d})\quad\text{on successes},\qquad d>0.     \tag{2}
$$

## 3. The converse for all orders

Suppose $\tau(y)\ll_\epsilon y^\epsilon$ on successes for every $\epsilon>0$. For a launch v contributing to $r_i$, maximize $11l-20Q_l(v)$ for $0\le l\le5i$ and take its **first** maximum at a. Put $y=T^a v$. The final score is $-5i$ and each step loses at most 9, so
$$
       \tau(y)=5i-a\ge5i/9,\qquad
       Q_l(y)\ge .55l\quad(0\le l\le5i-a).
$$
The prefix into y has strictly positive score on every nonempty suffix. Its count b is fixed once a and y are given, since $b=3i-Q_{\tau(y)}(y)$. Also a is fixed by y and i. For large i the time assumption gives $y\gg_\epsilon i^{1/\epsilon}>20$. By Cycles (2) there are $O(2^a3^{-b})$ eligible starts for this y and each is at least $2^a3^{-b}(y-10)$. This includes the empty prefix, and if y is divisible by 3 every incoming step is even, so the same bound holds directly. Thus their harmonic sum is $O(1/y)$.

Here $\lfloor\log_2 y\rfloor\le \tau(y)$ because $T(v)\ge v/2$ at each step. In an octave $[2^L,2^{L+1})$ the single test $Q_L(y)\ge .55L$ leaves at most $2^L e^{-cL}$ integers for an absolute $c>0$ by the parity bijection and the binomial tail bound. Summing $O(1/y)$ over these octaves starting at $y\gg_\epsilon i^{1/\epsilon}$ gives $r_i\ll_\epsilon i^{-c/(\epsilon\log 2)}$. This decays faster than every power by choosing $\epsilon$ small. Together with (2) this proves the equivalence between all finite moments of the displaced rows and the stated subpower bound. [Expansion](EXPANSION.md) supplies the remaining equivalence.
