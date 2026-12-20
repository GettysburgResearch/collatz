# Pair absorption with logarithmic displacement cost

**Scope.** This is a written reconstruction of an existing estimate, with an explicit transition between the two versions used in the packet. Credit goes to David Leen, [Exact rates in Collatz synchronization](https://doi.org/10.5281/zenodo.23268751), and the [pair argument of PR 242](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md). No external synchronization theorem will be used as a black box. The estimate below is an input to [STEERING](STEERING.md).

Use the shortcut $T(z)=(3^e z+e)/2$, where $e=z\bmod 2$. All probabilities can be read on finite binary words by truncating at the observation time. The infinite stream only simplifies the stopping-time notation. The starting pair is
$$
X,\quad Y=3^g X+d,\qquad g\ge0,\quad d\in\mathbb Z,
$$
where $X$ has uniform binary digits. Give $X,Y$ initial counts $0,g$, each incremented on every odd departure of its own arm. Let $A$ be the first date with both counts and both states equal. We claim, with an absolute constant, that
$$
\Pr(A>n)\ll\frac{1+g+\sqrt{\log(1+|d|)}}{\sqrt n},\qquad n\ge1. \tag{P}
$$
The same statement holds conditionally at a start time when $X$ is any fixed affine function of the unread stream with 2-adic unit slope. Here $d$ must be an ordinary integer. Real magnitude in the proof refers to that integer or a specified rational, never to a generic 2-adic state.

## A return to equal counts

Until the first tie keep $X$ as the lower-count arm. If the current gap is $j$, the relation is $Y=3^j X+D$ with integer $D$. At each step put $a=X\bmod 2$ and $b=Y\bmod 2$. Then
$$
 j'=j+b-a,\qquad D'=(3^bD+b-3^{j'}a)/2 .
$$
When $j'\ge0$, the numerator is an even integer by the parity relation. On a tie we may exchange the arms. Each state is an affine function of the unread binary variable with odd slope, since after fixing a bit and applying $T$ the division by two cancels the shift in the input variable. In particular $a$ is fair given all revealed digits. Whether $a=b$ is already determined by $D\bmod2$.

When $j>0$ the sequence of gaps observed at changes is a simple symmetric random walk stopped at zero. To see that its holding times are integrable, put $v(j)=v_2(3^j-1)$. The probability of at least $l$ successive equal-parity steps is at most
$$
 2^{-\max(0,l-v(j))}.
$$
Indeed agreement of the first $l$ parities is equivalent to agreement modulo $2^l$, by induction on the common first branch with odd multiplier after clearing the denominator. Apply the resulting congruence to $(3^j-1)X+D$. The conditional mean time to the next change is at most $v(j)+2$. At the change itself either sign still has probability $1/2$, because whether a change occurs is known before the fresh bit is drawn.

Starting at $g>0$, the expected number of visits of the moving walk to $j\ge1$ before zero is at most $2\min(g,j)$. Reaching $j$ from below costs a factor $g/j$ by gambler's ruin. At each visit the probability to reach zero before a return is at least $1/(2j)$. Moreover $v(j)=1$ for odd $j$ and $2+v_2(j)$ for even $j$, by repeatedly factoring differences of squares. Consequently $\sum_{1\le j<M}(v(j)+2)=O(M)$. Stopping on reaching 0 or $M=\lceil\sqrt n\rceil>g$ costs $O(gM)$ steps in expectation and the chance to hit $M$ first is $g/M$. For the first tie $\tau$, Markov's inequality and summation now give
$$
 \Pr(\tau>n)\ll g/\sqrt n,\qquad
 \mathbb E(\tau\wedge n)\ll g\sqrt n.
$$
The tail bound is trivial if $g\ge\lceil\sqrt n\rceil$. For $g=0$ use $\tau=0$.

## Displacement at a tie

Set $z=D/3^j$ and $\chi=(1+\sqrt3)/(2\sqrt2)<1$. Until the first tie,
$$
 z'=3^a z/2+b/(2\cdot3^{j'})-a/2.
$$
For fixed $\chi<\rho<1$, write $V=\rho^j\sqrt{|z|}$. The triangle inequality for square roots gives
$$
 \mathbb E[V'\mid\text{revealed bits}]\le (\chi/\rho)V+\rho^{j-1}.
$$
Sum this inequality up to $\tau\wedge n$. The expected sum of the additive terms is bounded by $\sum_{j\ge1}2j(v(j)+2)\rho^{j-1}<\infty$ using the visit bound above. Sending $n$ to infinity by Fatou yields
$$
 \mathbb E\sqrt{|D_\tau|}\le \rho^g\sqrt{|d|/3^g}+C. \tag{1}
$$

Now consider successive visits to a tie, exchanging the arms if needed to use the nonnegative offset $d_0$. At zero keep the offset zero. For positive even $d_0$, the next offset is $d_0/2$ or $3d_0/2$ with equal probabilities. For odd $d_0$, the next gap is one and after reorientation the absolute normalized displacement is at most $d_0/2+1/6$. Applying (1) gives the common bound for the offset $d_1$ at the next tie
$$
 \mathbb E[\sqrt{d_1}\mid d_0]\le\chi\sqrt{d_0}+C'.
$$
Outside some fixed interval $[0,R]$ this decreases the expected square root by at least one. Summing the stopped drift bounds the expected number of transitions until this interval by $\sqrt{d_0}$.

From every positive offset a finite sequence of choices reaches zero. At an even offset take the lower arm even. At an odd offset take it even again, creating gap one with $D=(3d_0+1)/2$. While $D$ is even halve it by even choices. When $D$ is odd take the lower arm odd, returning to a tie at $(D-1)/2\le(3d_0-1)/4<d_0$. Repeat. Let $M_0$ bound the number of bits needed from $[0,R]$. Each trial starting in this interval, run for $M_0$ tie transitions or until absorption, has success probability at least $2^{-M_0}$. After that many transitions the unconditional expected square root is bounded uniformly for the starting interval, so the expected cost including a return to that interval on failure is bounded. The geometric tail in trial count gives $O(1+\sqrt{d_0})$ expected transitions from any tie.

Each transition has conditional expected duration truncated at $n$ of order at most $\sqrt n$ by the positive-gap estimate from gap one. Sum over the transitions started, conditioning before each. Use (1) at the initial tie and add the initial waiting time. This gives the intermediate estimate
$$
 \Pr(A>n)\le\mathbb E(A\wedge n)/n
 \ll\big(1+g+\sqrt{|d|/3^g}\big)/\sqrt n . \tag{2}
$$

## Burn-in

Choose $l=\lceil C_0\log(2+|d|)\rceil$ with $C_0$ large enough that $\chi^l\sqrt{|d|}\le1$. If $l>n/2$, (P) is trivial after adjusting constants. Otherwise write the two states at date $l$ as
$$
 X_l=3^u X/2^l+B_X,\qquad
 Y_l=3^v(3^g X+d)/2^l+B_Y .
$$
The two counts $u,v$ before adjusting by $g$ each have the binomial $(l,1/2)$ distribution. They need not be independent. The additive term of each arm starts at zero and satisfies $B'=3^aB/2+a/2$ with its own fair fresh parity $a$. Thus $\mathbb E\sqrt B$ is uniformly bounded by the geometric contraction $\chi$. After orientation, the gap $j=|g+v-u|$ satisfies $\mathbb E j\le g+\sqrt l$. The absolute normalized displacement is bounded by
$$
 |D|/3^j \le 3^v |d|/2^l + B_X+B_Y .
$$
Indeed subtract $3^j$ times the lower state from the upper and divide by $3^j$. The initial-digit term involving $X$ cancels, while the term involving $d$ is either undivided or reduced by $3^j$. The expected square root on the left is therefore $O(1)$. Apply (2) for the remaining $n-l$ steps conditional on the prefix and average. This proves (P).

This argument assumes freely sampled digits. It supplies no deterministic tail bound for a fixed positive integer.
