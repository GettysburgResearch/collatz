# How expensive is the exceptional conditioning?

**PROPOSED.** [Pad](PAD.md) predicts different behavior for one fixed string of intervening bits if any positive integer fails. Here are an upper bound, a propagation result in the other direction and a limitation on using the upper bound. The upper bound uses no assumptions on ordinary orbit densities.

Split an input into three words in order of increasing significance.

* The low n bits form $X\in[0,2^n)$ uniform. Flip one bit $i$ in a fixed nonempty band $I\subset[0,n)$. Its distribution on I is arbitrary and independent of X.
* The next $k-n$ bits form a **row index** $r\in[0,2^{k-n})$. Set $x_r=X+2^n r$. Thus **row 1** is precisely the source octave with zeros in [Pad](PAD.md).
* As there, put the same fresh uniform $h+1$ bits U above position $k-1$ in both arms. When necessary use $T(0)=0$.

Put $A_r=Q_k(x_r^i)-Q_k(x_r)$ and define
$$
 d(r)=\Pr_{X,i,U}\left\{T^{k+h}(x_r+2^kU)
       \not\equiv T^{k+h}(x_r^i+2^kU)\pmod2\right\},
 \qquad L=k-\min I .
$$

## 1. A uniform upper bound in entropy

For k tending to infinity with $k=o(h)$ there is $\eta(k,h)=o(1)$ independent of n, r and the flip distribution such that
$$
 \left|d(r)-\tfrac12\mathbb E_{X,i}\operatorname{erf}
                       (|A_r|/\sqrt h)\right|\le\eta(k,h).        \tag{1}
$$
Use the exact lift in Pad and [Kernel (1)](KERNEL.md) on each edge. Counts are at most k and both offsets less than $2^{2k}$, so the hypotheses hold uniformly. A contrary sequence of individual edges would violate that result.

Let R have an arbitrary law $\nu$ on rows with entropy deficit
$D=(k-n)\log 2-H(\nu)$ in **nats**, independent of the lower and upper bits. Then
$$
 \boxed{\displaystyle
  \mathbb E_\nu d(R)
       \le \tfrac12\operatorname{erf}\!\left(
           \sqrt{\frac{2L(D+\log 2)}{h}}\right)+\eta(k,h).}       \tag{2}
$$
Indeed under a **uniform** row, $x_R$ runs through a full k-bit period. The difference of counts is identically zero through i. At departure i there is a fresh fair sign and for subsequent dates, conditional on the known prefix and i, both parities are fair functions of the same new bit. Their difference is either zero or a fair sign. Thus for any $s>0$,
$$
             \mathbb E_{\rm unif} e^{s|A_R|}
                  \le 2(\cosh s)^L\le 2e^{s^2 L/2}.              \tag{3}
$$
Changing only the row law, Jensen applied to the exponential divided by the density ratio gives $s\mathbb E_\nu|A_R|\le D+\log 2+Ls^2/2$. Optimize in s. Concavity of erf on the nonnegative half-line and (1) give (2).

For a nonempty set of rows on which $d(r)\ge\delta$ with $0<\delta<1/2$ fixed, take $\nu$ uniform on it. Its fraction among all rows is at most
$$
                 2\exp\!\left(-\frac{h}{2L}
                [\operatorname{erf}^{-1}(2\delta)+o(1)]^2\right). \tag{4}
$$
Using the first bound in (3), the positive exponent cost in (4) can be strengthened to $L\,\mathcal I(\sqrt h[\operatorname{erf}^{-1}(2\delta)+o(1)]/L)$, where
$\mathcal I(u)=((1+u)\log(1+u)+(1-u)\log(1-u))/2$ for $0\le u\le1$. A required mean gap larger than L is impossible.

In particular $D=o(h/L)$ suffices for disagreement tending to zero. This allows **any** prescribed values in $o(h/L)$ of the row positions when the other bits stay fair. There is a version without the unspecified error in (1). The close-pair bound [Pair (P)](../logspace_audit/PAIR.md) implies directly
$$
                 \mathbb E_\nu d(R)
                   \ll \sqrt{(k+L D)/h},                         \tag{5}
$$
using $1+\sqrt{\log(2+J)}\ll\sqrt k$ and (3). These conclusions do not use the geometric slicing or angular hypotheses in Single.

## 2. A whole interval of rows would be exceptional

Now take $k=\lfloor cn\rfloor$ with $c>1/\mu$, $h=\lfloor n^{3/2}\rfloor$ and I the ordinary middle third, with uniform choice therein. Use the population assumptions of [Pad §1](PAD.md). Set $b=\lfloor\beta n\rfloor$, $0\le\beta<c-1$, and
$$
            \bar d_b=2^{-b}\sum_{r=2^b}^{2^{b+1}-1}d(r),
                 \qquad \beta_*=\mu c-1 .
$$
Then
$$
 \begin{array}{ll}
    \beta\ge\beta_* &: \bar d_b\longrightarrow0 ,\\
    \beta<\beta_* &: \displaystyle
           \liminf\bar d_b\ge \tfrac12\kappa_\beta p(1-p),
 \end{array}                                                      \tag{6}
$$
where $\kappa_\beta$ is the constant of [Single (1)](../flip_audit/SINGLE.md) with band endpoints $1/(3+3\beta)$ and $2/(3+3\beta)$. At the finer boundary $b=\lfloor\mu k-n-\mu\lambda\sqrt h\rfloor$ for fixed $\lambda>0$, multiply the lower bound at $\beta_*$ by $\operatorname{erf}(\lambda/14)$.

Indeed the extra b free bits make a uniform octave on $N=n+b$ free bits. The ordinary flip band now has the displayed proportional endpoints up to rounding. The proof of Pad uses only $N=o(h)$, $k=O(N)$ and the ratio $(k-\lfloor N/\mu\rfloor)/\sqrt h$, which tends to $+\infty$ below the threshold, to zero at equality, and to $\lambda$ in the finer scaling. Above the threshold the precritical bound applies. This proves (6) even for $\beta=0$, the original single row. If all trajectories reach 1 the averages tend to zero throughout.

Under failure, let $0<\delta<\tfrac12\kappa_\beta p(1-p)$ for any fixed $\beta<\beta_*$. At least a positive fraction of the $2^b$ rows in that band must then have $d(r)\ge\delta$, by $d(r)\le1$. With $c=5$ one may take $\beta$ up to but excluding $0.0375937\ldots$. A proof that only subexponentially many rows in **one** such band with $\beta>0$ have a fixed positive response, for every positive response threshold, would settle the conjecture under the stated inputs.

## 3. Why the expense matters

If $h=\lfloor\alpha k^2\rfloor$ for a fixed $\alpha>0$ then (4) gives exponential rarity in n for any fixed positive disagreement. The same argument as in §2 gives the lower bound below the threshold with the additional factor
$$
        \operatorname{erf}\left(\frac{1-(1+\beta)/(\mu c)}
                                      {14\sqrt\alpha}\right)>0 .
$$
So even a proof that **exponentially few** rows have appreciable disagreement is compatible with failure. Moreover, the entropy charge of fixing row 1 is $(k-n)\log 2$. Taking $h\gg k^2$ to make (2) vanish there also erases the predicted signal. The required improvement must use where the rows are situated or some other arithmetic feature.

[Finite checks](check_concentration.py) verify the full-period moment bounds, exact single-bit count changes, tilted row comparisons and the larger-octave reindexing. These check the finite parts, without an estimate of the asymptotic error in (1).
