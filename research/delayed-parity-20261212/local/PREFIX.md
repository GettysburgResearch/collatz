# One bit after an arbitrary initial parity word

**PROPOSED written corollaries.** Take the shortcut map T.
For X large choose **any** positive modulus $M\le X^\delta$
for a sufficiently small absolute $\delta>0$, and any
residue r modulo M. Choose x uniformly from
$1,\ldots,X$ in that class. Write $M=2^h D$ with D odd.
Then all sampled inputs share their first h departure
bits, with a common odd count q. Take
$$
 n=\max\{t\ge0:4^t\le 3^t X^2 3^{2q-h}\},
 \qquad P_r(X)=\Pr(T^n x\text{ odd}).
$$
There is **no adjustment** to the date for odd moduli.
For even moduli the adjustment uses only the number of ones
in the prescribed word. Then uniformly over all choices,
$$
 \boxed{\begin{aligned}
 P_r(X)&=1/2+o(1) &&\text{if all positive starts reach one},\\
 \liminf_{X\to\infty} P_r(X)&>1/2
                    &&\text{if any positive start fails}.
 \end{aligned}}                                                     \tag{1}
$$
Every initial parity word of length $h\le\delta\log_2 X$
can be prescribed by taking $M=2^h$ by the parity bijection.
Even the all-odd word is allowed. One may choose the moduli
and classes adversarially after inspecting the sample laws.
The required upper bound is still open.

Use [UNWEIGHTED](UNWEIGHTED.md) and the uniform estimate of
[PROGRESSIONS](PROGRESSIONS.md). The prescribed-power error
from [PR 225, Local progression laws](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
would also suffice in (1).

## 1. The conditional law

More generally let the population interval be
$I=(A,A+H]$ with integral $A\ge0$ and H large. Take
$M\le H^\delta$ and $t\ge(\log_2 H)/3$. Let y be uniform
on the positive integers in $3^q 2^{-h}I$. Then
$$
 \boxed{\displaystyle
  \big\|{\cal L}(q_t(x),T^t x)
       -{\cal L}(q+q_{t-h}(y),T^{t-h}y)\big\|_1
       \ll \exp\big(-c E(\log H,1+\log M)\big),}                 \tag{2}
$$
where x is uniform on the prescribed class in I and
$E(u,v)=(\log u)\log(u/v)$. The bound is uniform in the
translation. In particular any fixed inverse power of
$\log H$ is possible by reducing $\delta$.

The affine formula on this input class gives
$T^h x=3^q2^{-h}x+e$ with $0\le e\le(3/2)^h$.
The outputs at date h are all the integers of one residue
class modulo $3^qD$ in $3^q 2^{-h}I+e$, since consecutive
inputs differ by M. Dropping e changes at most
$O(1+(3/2)^h/(3^qD))$ points, at relative cost
$O((M+3^h)/H)$. The new interval has length
$H'=3^q 2^{-h}H$ and contains $H'+O(1)$ consecutive positive
integers. Apply PROGRESSIONS (1) to this interval and the
odd modulus $3^qD$, retaining the grade. For small enough
$\delta$ we have $t-h\ge\frac14\log_2(H'+1)$,
$\log H'\asymp\log H$ and
$\log(3^qD)\ll\log M$, so the exponent is at least a
constant multiple of $E(\log H,1+\log M)$. The boundary
cost is negligible at this precision. This proves (2).

In (1), put $Y=3^q 2^{-h}X$. The adjusted date satisfies
$n-h=\max\{j\ge0:4^j\le3^jY^2\}$ exactly. Now $Y\to\infty$
uniformly, so (2) with $A=0$ and UNWEIGHTED at Y prove (1).
The uniform lower bounds of [GAP](GAP.md) persist as well.
Likewise the earlier dates of [EARLIER](EARLIER.md) are
permitted after choosing $\delta$ small enough to control
the prescribed relative error at the rescaled interval.

## 2. Forgetting the order of an initial word

Take x uniform on I. Write $W_h$ for its first h departure
bits and $Z_t=(q_t(x),T^t x)$. For each fixed $B>0$ there
is $c_B>0$ such that at $h\le c_B\log H$ the conditional
law of $Z_t$ given any $W_h=w$ depends only on the number
of ones in w, up to $O_B((\log H)^{-B})$ in sum norm.
Indeed (2) gives the same comparison law for all words
of that count. In particular $W_k$ is asymptotically
independent of $Z_t$ for $k=o(\log H)$, quantitatively
$$
 \|{\cal L}(W_k,Z_t)-{\cal L}(W_k)\otimes{\cal L}(Z_t)\|_1
            \ll \sqrt{k/\log H}\qquad(1\le k\le \log H).         \tag{3}
$$
The same holds with the lowest k input digits since the
transform between these observations is bijective.

To prove (3) take $B=2$, $h=\lfloor c_B\log H\rfloor$,
reducing $c_B$ so $2^h/H\le H^{-1/2}$. Use the trivial
bound for $k>h/2$. By complete periods, replace the law
of $W_h$ by fair bits with error $O(2^h/H)$.
Use the comparison laws of (2) conditional on these bits.
It remains to bound dependence of $W_k$ on the total number
of ones through h. Given $W_k$ that total has the law of
its initial count plus a fair binomial of length $h-k$.
Compare to replacing the initial count by an independent
copy. Translating this binomial by d costs
$O(|d|/\sqrt h)$ in sum norm by unimodality and its
maximum. The expected absolute difference of the two
initial counts is $O(\sqrt k)$ by variance, proving (3).
