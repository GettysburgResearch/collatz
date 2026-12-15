# The date at which the full prefix distinguishes an interval from its endpoint

**Proposed written theorem.** Condition the real series R either at a specified positive integer x or in a small interval just above x. For the **full bit sequence** the two laws can be matched through a random date near the loss of precision. Soon afterwards the interval law has an independent fair suffix. A single sign test on the partial sum attains the total variation distance to within $O(m^{-1/2+\epsilon})$ throughout this transition, where $m$ is the number of bits of real precision. The sign test has a Gaussian transition. A consequence for the ordinary problem is in [SLOPES](SLOPES.md).

Use [FIBRES](FIBRES.md), in particular §§1 and 3 with their research inputs. We use both the pair-count observation in that note and the ordinary unmarked translation estimate [PR 229, OCTAVE (6)][o]. Compare the single-count bounds of [PR 238, REAL_COUNTS][r]. Here the new point is control of the whole stopped word, which can extend far beyond the input precision, and of the loss on discarding prefixes of the wrong sign.

[o]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md
[r]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REAL_COUNTS.md

## 1. Three dates

Use binary logs. Let $P_0$ denote the pointwise conditional law at x of FIBRES (1), $P_h$ the law given $x<R<x+h$ with $h=2^{-m}$, allowing real $m\to\infty$. Write
$$
  \gamma=\log_2 3,\quad \omega=2-\gamma,\quad
  d_n=n-\gamma Q_n,\qquad B_n=F_{e_1}\circ\dots\circ F_{e_n}(0).
$$
Thus $B_n$ increases weakly and $R=B_n+2^{-d_n}R'$ with independent residual of the original law under fair sampling. Fix $0<\epsilon<1/2$, put $b=m^\epsilon$ and define
$$
  N_\pm=\inf\{n:d_n\ge m\pm b\},\qquad C=\inf\{n:B_n>x\}.
$$
A bound called rapid below is $O_{\epsilon,A,D}(m^{-D})$ for all D, uniformly in integers $1\le x\le m^A$ for every fixed A.

* The $P_h$ and $P_0$ laws of the stopped word through $N_-$ have rapidly small TV distance. Under $P_h$ one may include $(R-x)/h$ in this comparison, adjoining an independent uniform coordinate to $P_0$.
* Under $P_h$, the joint law of the stopped word through $N_+$ and the **entire suffix** differs by rapidly small TV distance from the product of its stopped-word marginal and a fair tape.
* Under $P_h$, except with rapidly small probability,
$$
                     N_-<C\le N_+,\qquad N_+-N_-\ll b.             \tag{1}
$$

Let $S_k$ be the date of the k-th one and $W_k$ the full prefix through that one. Write $\Phi$ for the standard normal distribution function. Uniformly for $m/(2\omega)\le k\le 2m/\omega$,
$$
 \begin{split}
 \|\mathcal L_h(W_k)-\mathcal L_0(W_k)\|_{\rm TV}
     &= P_h(B_{S_k}>x)+O(m^{-1/2+\epsilon})\\
     &= \Phi\left(\frac{\omega k-m}{\sqrt{2k}}\right)
                                           +O(m^{-1/2+\epsilon}). \tag{2}
 \end{split}
$$
The comparison is uniform for the same x. For probability laws TV means the supremum over events. In the first equality the lower bound without the error is immediate since $B_{S_k}<x$ under $P_0$.

## 2. A lower stop that keeps every bit

First record a consequence of FIBRES. Under either law we can couple counts to those of a fair reference tape so that, except with rapidly small probability,
$$
                      \sup_n |Q_n-Q_n^*|\le 2b.                    \tag{3}
$$
Indeed match the entire tail of the disjoint pair counts after the first $\lfloor b\rfloor$ bits, then allow for the incomplete pairs. FIBRES gives an arbitrary power of b after multiplying the error by a quantity $\gg (1+x)^{-2}$, enough here. In particular both $N_\pm$ belong to $[m,20m]$ under either law except with rapidly small probability. For an early hit $n\ge m-b$ one would need $Q_n\le b/\gamma$ by date m or earlier at the hit. For a late hit test just the drift at $\lfloor20m\rfloor$. Apply the binomial tail bound. This also proves finiteness, or use the pair coupling with almost surely finite last discrepancy.

Use unnormalized measures $h^{-1}\Pr(x<R<x+h,\ \cdot)$ and the limiting measure $f(x)P_0$. Fix an integer $m\le n\le20m$ and restrict to words w stopping at $N_-=n$, with q ones. At width $2^{-i}$ with $m\le i\le n$, the residual real interval for w starts at
$$
               v_w=(2^n x-C_w)3^{-q}
$$
and has length $l=2^{d_n-i}$. The mass is $3^{-q}$ times the average of f there. With the rescaled offset $u\in(0,1)$ it has density $3^{-q} f(v_w+lu)$ in u. Since the drift increments are at most one,
$$
                     3^{-q}\le l\le 2^{1-b-(i-m)}.
$$
The starts are distinct points of the $3^{-q}$ mesh at this n and q, so overlap multiplicity is at most $2l\,3^q$ almost everywhere.

Compare two successive widths, with the second between half and all of the first. Compare also the rescaled offset law at either width to its own mass times uniform measure. After integration over u the error at one word is bounded by a constant times
$$
     \frac{3^{-q}}{l^2}\int_{v_w}^{v_w+l}\int_{v_w}^{v_w+l}
                             |f(z)-f(z')|\,dz\,dz'.
$$
This follows by subtracting the average on the larger interval. By the multiplicity bound the sum is at most a constant times
$\sup_{|t|\le l}\|f(\cdot+t)-f\|_1$, hence $O_D((1+b+i-m)^{-D})$ by [OCTAVE][o]. Sum over q and n and telescope down to width $2^{-n}$, using a first fractional change of scale if needed.

For still smaller widths $2^{-j}$ with $j\ge n$ integer, expose **all j bits**. The comparison of two successive widths in FIBRES §3, without any additional observations, sums absolute errors over the entire j-bit word and gives $O_D((1+j)^{-D})$. Project to the n-bit prefixes in question. Sum over $j\ge n$, and then n. The limit in each cylinder is the claimed pointwise one. The discarded stopped dates cost rapidly little by (3) at the two ends of the comparison. Division by the masses, both $\gg(1+x)^{-2}$, proves the lower-stop result. In particular this proves the first inequality for C in (1), since all the exact prefixes stay below x.

## 3. The upper stop releases the independent tail

Work first with the original fair sampling and stop at $N_+$. Write B and a for the stopped partial sum and multiplier. Then $a\le h2^{-b}$, and $R=B+aR'$ with the entire tail independent of the stopped word. For any interval J,
$$
                  \Pr(B\in J)\ll |J|+h2^{-b}.
$$
Indeed intersect with $R'\le1$, an independent event of fixed positive probability, and use boundedness of the density of R. For fixed residual value r, the change in replacing $\mathbf1_{R\in(x,x+h)}$ by $\mathbf1_{B\in(x,x+h)}$ is near a boundary within $h2^{-b}r$. A bound independent of r is also needed for the far tail. At a first hit, $h2^{-b-1}<a\le h2^{-b}$, but a can vary. Instead truncate at $r=2^{b/2}$. For the first indicator in the far tail, split the stopped words by their length $n\le20m$ and count q. At each such pair the multiplier is fixed, so for fixed r the possible B lie in one interval of length h and have probability $O(h)$ by the interval bound. There are $O(m^2)$ pairs and $\Pr(R'>2^{b/2})\ll2^{-b/2}$. For $n>20m$ the contribution of the first indicator is rapidly small times h by (3) under $P_h$. For the second indicator use independence and the interval bound directly. For $r\le2^{b/2}$ the boundary cost is $O(h2^{-b/2})$.

The total cost after division by the conditioning probability $\gg h(1+x)^{-2}$ is rapidly small. The B test uses only the stopped word and implies $C\le N_+$, proving the product assertion and the second inequality on C. Replacing its stopped marginal by that under $P_h$ costs at most one further copy of the TV error.

By (3) and a union bound in the fair tape, on all subintervals of $[0,21m]$ of length at least $K b$ the drift increases by at least $\omega/4$ times the length, except with rapidly small probability. Use Hoeffding with mean drift $\omega/2$ and choose K large enough to absorb the $4\gamma b$ error. Increasing K if needed proves the remaining assertion in (1).

## 4. The sign is nearly an optimal test

Match the stopped words at $N_-$ and complete the two tapes by conditional sampling. If $S_k\le N_-$, their k-th prefixes agree. The difference between the resulting upper bound for TV and $P_h(C\le S_k)$ is at most
$$
                 P_h(N_-<S_k<N_+)+\text{rapid error}.
$$
In this range of dates $d_{S_k}=m+O(b)$ by (1) and bounded increments. Conversely, outside $|d_{S_k}-m|\le K' b$ for a sufficiently large constant $K'$, the event $C\le S_k$ agrees with $d_{S_k}>m$ except for rapidly small error. To see this, use (1), the uniform drift estimate at the end of §3 after $N_+$ and the first-hit rule before $N_-$. Here $S_k\le20m$ with rapidly high probability by (3).

For $s=m+\gamma k+O(b)$ use $\{S_k\le s\}=\{Q_{\lfloor s\rfloor}\ge k\}$. By (3) this probability differs from the corresponding fair one by $O((1+b)/\sqrt m)$ using the binomial maximum atom. This bounds the window probability by the same order, since for the fair tape $S_k$ is the sum of k geometric variables of mean two and variance two, with the usual $O(k^{-1/2})$ Berry–Esseen error. Apply that estimate also at $s=m+\gamma k$. This proves (2), including both errors. With the extra rescaled offset and independent uniform reference in the two laws the same proof gives the same TV profile.
