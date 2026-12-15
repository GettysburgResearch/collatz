# Uniform entropy cost of repeated affine relations

**Proposed theorem.** The stationary argument in [INCIDENCE](INCIDENCE.md) admits an entropy version with **no conditional bias assumption**. The finite estimate below is independent of that argument. It treats the maximum over *all* rational formulas chosen after reading the bit word.

Let $x_i=T^i x$ and $y_t=T^t y$ be two disjoint escaping ordinary shortcut trajectories, $T(u)=(3^e u+e)/2$, $e=u\bmod2$. Suppose the parity sequence of $x$ has limiting frequencies given by a stationary ergodic binary law $P$ of mean $1/2<p<1$, and write $h(P)$ for its entropy rate in bits. When $p>\log_3 2$, for every fixed rational $a>0,b$ put

$$
          \delta=\limsup_{N\to\infty}\frac1N
             \#\{0\le t<N:\ y_t=a x_i+b\text{ for some }i\ge0\}.
$$

Then

$$
       \boxed{\displaystyle
          h(P)\le H_2(p)+\delta\log_2\big(1-(1-p)(2p-1)\big),}      \tag{1}
$$

where $H_2$ is binary entropy. Thus the conclusion is stable near a biased Bernoulli law. For the critical mean $p=\log_3 2$ the same inequality holds for the limsup proportion of hits obeying the bounded variation and linear index conditions in [INCIDENCE §5](INCIDENCE.md). Neither estimate asserts that affine relations occur with positive density.

## A finite maximal estimate

Use labels $(u,v)$ where $u>0$ is rational with $v_2(u)=0$ and $v$ is rational with odd denominator. Starting from **any** label, read a binary word $e_0\ldots e_{n-1}$ in time order. At each step use

$$
   f=(e+v)\bmod2,\qquad
   u'=3^{f-e}u,\qquad v'=(3^f v+f-u'e)/2.                          \tag{2}
$$

These are the affine relations carried along two actual shortcut branches if $Y=uX+v$ at the current step. Define $M_n$ as the largest number of occurrences of the same label other than $(1,0)$ among times $0,\ldots,n$, maximizing over all starting labels and all repeated labels. No bound on the size or denominator of any coefficient is imposed.

For independent input bits of mean $0<p<1$, set $m=\max(p,1-p)$. For $0<z\le1$ put

$$
             A(z)=m z+(1-m)\left(1-\sqrt{1-4p(1-p)z^2}\right).
$$

Uniformly for $1\le r\le n+1$,

$$
            \Pr(M_n\ge r)
             \le 2^{O(\sqrt n\log(2n))}\ z^{-n} A(z)^{r-1}.         \tag{3}
$$

In particular at $p\ne1/2$ take $z=1$ to obtain exponential cost in $r$ once $r\gg\sqrt n\log(2n)$ with a sufficiently large constant. At $p=1/2$ taking $w=(r-1)/(4n)$ and $z=\sqrt{1-w^2}$ gives
$$
              \Pr(M_n\ge r)\le
                2^{O(\sqrt n\log(2n))}
                    \exp(-(r-1)^2/(16n)).
$$
Indeed $A(z)\le1-w/2$ and $-\log z\le w^2$ with natural logs. The estimate does not count visits to the identity label.

### A return to one specified label

Take a starting label $(u,v)\ne(1,0)$. A mismatch is a date with $f\ne e$. By (2) the decision that a mismatch occurs uses the past input only. At those dates $v_3(u)$ moves up by one on a zero and down by one on a one, and is constant between them. Thus its increments at mismatch dates are read from an independent Bernoulli tape of mean $p$. More precisely we may generate the input with two independent tapes, selecting the mismatch tape precisely when $v$ is odd. This remains valid if the algorithm stops using that tape.

A first return **without** a mismatch has probability at most $m$. For $u=1$, $v\ne0$, it is impossible since $v$ would be multiplied by $3^q/2^l$ for $l>0$. For $u\ne1$ an input word $W$ giving such a return must fix $v/(1-u)$ under its shortcut affine formula. This follows by commuting the formula with $uX+v$. The fixed point has odd denominator, and its first bit is forced by the cleared equation. All possible positive return lengths of this kind therefore require the same first bit.

The complementary event is decided before using a first mismatch bit, allowing for the possibility of never using that tape. A return with at least one mismatch requires a nonempty first return to zero of the walk of mismatch increments. Its first return generating function is
$$
              F(z)=1-\sqrt{1-4p(1-p)z^2}.
$$
Indeed all returns, including time zero, have generating function $\sum_{j\ge0}\binom{2j}j(p(1-p)z^2)^j=(1-4p(1-p)z^2)^{-1/2}$. Decompose at the first return and use monotone limits at $z=1$. Ordinary elapsed time is at least the number of mismatches. Consequently for the first positive label return time $\tau$,
$$
              \mathbb E[z^\tau\mathbf1_{\tau<\infty}]\le A(z),
$$
since $F(z)\le z$ and every return takes at least one ordinary step. Independence of the unread bits at successive returns bounds the probability of $r$ visits including the initial one by $z^{-n}A(z)^{r-1}$ through time $n$.

### Removing the choice of label

This step matters for a maximum over a countably infinite label space. Set $K=\lceil\sqrt n\rceil$. Consider $r$ occurrences of one nonidentity label, and the gaps between them. Call a gap short when its length is at most $K$. In such a gap the input and output words $W,V$ have the same odd count by equality of slopes. For a nonempty word write $c_W$ for the unique fixed point of its affine formula. The identity of maps returning the label gives
$$
                            c_V=u c_W+v.                            \tag{4}
$$

If two short gaps have different $c_W$, (4) determines $(u,v)$ from four words of length at most $K$. There are at most $2^{O(K)}$ candidates. Sum the specified-label estimate over these candidates and all possible initial occurrence times.

Otherwise every short gap follows the same periodic input from its starting phase. Indeed the common fixed point is a rational with odd denominator since $c_W=C_W/(2^{|W|}-3^q)$ for an integral affine offset numerator $C_W$. The shortcut map on odd-denominator rationals has a unique branch at every step by reduction modulo two. The fixed point equation forces the whole word by repeatedly peeling off that branch. Concatenating short gaps therefore just extends the same periodic word from the same phase.

The $r$ positions divide into at most $g=1+\lfloor n/K\rfloor$ groups separated by long gaps. Choose the first and last positions of the groups, and one short word fixing the common phase if there is any. There are $2^{O(K+g\log(2n))}$ choices. At least $r-g$ bits in disjoint intervals are now prescribed, at cost at most $m^{r-g}$. This also bounds the empty case with no short gaps. Since $m\ge1/2$ and $A(z)\ge mz$ with $r-1\le n$, the loss relative to $z^{-n}A(z)^{r-1}$ is at most $2^{O(g)}$. Together the two cases prove (3).

## Entropy consequence

For any law $P_n$ on length-$n$ words with expected number of ones $np$, (3) implies
$$
    \mathsf H(P_n)\le n H_2(p)-n\log_2 z
         +(\mathbb E_{P_n}M_n-1)\log_2 A(z)
         +O(\sqrt n\log(2n)).                                      \tag{5}
$$
In fact the expectation of $A(z)^{1-M_n}$ under the independent reference law is at most $z^{-n}2^{O(\sqrt n\log(2n))}$ by summing (3). Apply nonnegativity of relative entropy against the reference law tilted by that factor. This proves (5) without stationarity.

For the ordinary application first normalize the slope **without any loss of hits**. If $d=v_2(a)\ge0$, the next $d$ output bits on a hit are fixed by $b\bmod 2^d$ because $a x_i\equiv0\bmod 2^d$. Advancing $y_t$ by $d$ gives a single normalized formula. If $d<0$, instead write $x_i=(y_t-b)/a$ and advance the input by $-d$ with the unique corresponding branches, then solve the resulting formula for $y_t$. These normalizations shift just one time coordinate by a fixed amount. The normalized label cannot be the identity for disjoint trajectories.

When $\delta>0$, take marks along a subsequence attaining the limsup. Use [INCIDENCE §§1–2](INCIDENCE.md), or §5 with critical timing, to obtain the stationary input with label process (2) and marginal $P$. That construction uses ergodicity and the growth or timing hypotheses, and does not require the odd conditional probability bound or nonatomicity. Conditioning on the shift-invariant event of a nonempty mark pattern only increases the probability of a mark at the origin. Hence the normalized label occurs with probability at least $\delta$ and $\mathbb E M_n\ge(n+1)\delta$. By (5),

$$
                  h(P)\le H_2(p)-\log_2 z+\delta\log_2 A(z)
                                   \quad(0<z\le1).                  \tag{6}
$$

Taking $z=1$ proves (1). If $\delta=0$, (1) is the usual entropy bound. No empirical law has been presumed for the output, and no multiplicative or additive independence of two actual orbits has been used.

## Finite replay

[occupation.py](occupation.py) enumerates the maximum at length eight by taking every input word, suffix and candidate output word. At a fixed suffix start, an equal-count prefix gives the point $(c_W,c_V)$ in (4). The best nonidentity line of positive odd rational slope covers exactly the largest possible number of positive return dates. Indeed the aligned affine identity at each covered date forces the output parity prefix by reduction modulo two. A single repeated point allows slope five. A desired label at the start of a suffix always extends backwards by using even output steps. The script reconstructs a maximizing witness by (2) on each input and checks the specified-label geometric bound on seven examples at four biases.

| $M_8$ | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|
| input words | 6 | 130 | 82 | 32 | 4 | 2 |

The calculation illustrates finite occupation. At longer lengths a bound on visits to nonidentity labels gives no direct control of the identity label, whose orbit is constant for every word.
