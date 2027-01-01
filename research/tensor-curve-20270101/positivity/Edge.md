# Relative cancellation on individual columns at zero drift

**Explore · PROPOSED.** This is a direct estimate for the clock columns in [Clock](Clock.md). It uses [a standard two-logarithm bound][logs]. It needs neither the Subspace Theorem nor the proposed exceptional scale estimates. It treats ordinary counts conditional on an exact clock. The harmonic estimate down to fixed launches is **OPEN**.

## 1. Statement and range

Write $\gamma=\log_2 3$. For positive integers $n,s$ with $n\le s$, take the finite set
$$
      E_{n,s}=\{1\le x<2^{s+1}:x\text{ odd},\ B_n(x)=s\},
       \qquad L_n=\binom{s-1}{n-1}.
$$
Here $B_n(x)$ is the total gap over $n$ odd steps, equivalently the date of the $(n+1)$st odd departure in the shortcut process with first departure at zero. We have $|E_{n,s}|=L_n$. Fix $0<\epsilon<1/2$. We claim there is a $c>0$ such that for all large $n$, writing $V=(\log\log n)^2$,
$$
           \epsilon\le n/s\le 1-\epsilon,\qquad
           1\le d\le\exp(c V),\quad d\text{ odd},
$$
imply, uniformly for intervals $I\subset[0,1]$ and residues $a$ modulo $d$,
$$
 \boxed{\displaystyle
 \frac{\#\{x\in E_{n,s}:x/2^{s+1}\in I,\ x\equiv a\bmod d\}}{L_n}
   =\frac{|I|+O(\exp(-c V))}{d}.}                                 \tag{1}
$$
In particular the unweighted sum of $\chi(x)=(x\bmod3)-1$ on any such interval is $O(L_n\exp(-c V))$. Partial summation gives
$$
        \left|\sum_{x\in E_{n,s},\,x\ge X}\frac{\chi(x)}x\right|
          \ll \frac{L_n}X\exp(-c V).                              \tag{2}
$$
At $X=1$ the factor $L_n$ is too large. In particular (2) does not establish the upper on [Clock §1](Clock.md).

The entropy of these columns around $s=\gamma n$ is exponentially below the full bit length. An absolute error in units of all starts in that period would not give (1). The positive-drift tower argument in [Towers](Towers.md) also loses its deterministic length budget here. We read the word from whichever end gives a walk of nonnegative drift, then use a short description of the changes in its character. The key is that an unusually accurate cancellation **determines an earlier waiting time** once a few later data are specified.

## 2. A dyadic phase for the actual launch

Take $b_0=1$ and choose $b_1,\ldots,b_{s-1}$ uniformly with exactly $n-1$ ones. Prescribe a further one at $s$. Each word represents one launch in $E_{n,s}$ by parity lifting. Write $R_i=\sum_{j<i}b_j$. The affine formula for the $s$-th shortcut state, which is odd, gives
$$
       x\equiv 2^s-\sum_{i<s} b_i 2^i3^{-R_{i+1}}\pmod {2^{s+1}} .
$$
Write $e(z)=\exp(2\pi i z)$. At any integer frequency $h$, put $\alpha=h/2^{s+1}$ and $\theta_q=-h[3^{-q}]_{2^{s+1}}/2^{s+1}$ on the circle. Then $3\theta_{q+1}=\theta_q$ and
$$
        e(\alpha x)=(-1)^h e\left(\sum_{i<s} b_i2^i\theta_{R_{i+1}}\right).
$$

We first bound the expectation of this phase by $O(e^{-c_0 V})$ for some $c_0>0$ in either of the two cases
$$
\begin{array}{ll}
\text{(a)} & 0<|h|\le H,\\
\text{(b)} & |h-2^{s+1}a/d|\le H,\quad 0<a<d,\quad d\text{ odd},\quad d\le H,
\end{array}
\qquad H=\exp((\log n)^2).
$$
In (b) $a,d$ need not be coprime.

Take $J=\lceil(\log n)^4\rceil$, $N=\lfloor s/8\rfloor$. Put $p=(n-1)/(s-1)$. Read $N$ pairs in the indicated direction, each between cuts $u_t$ and $u_{t+1}$, $0\le t<N$,
$$
 \begin{array}{c|cc}
  & u_t & b_*\\\hline
  \text{forward if }p\le1/\gamma & J+2t & 0\\
  \text{reverse if }p>1/\gamma & s-J-2t & s-\gamma n
 \end{array}
$$
The bits between cuts $u<v$ are those at $u,\ldots,v-1$. Use $r_t=R_{u_t}$, including at $t=N$. In reverse compute it as $n$ minus the number of ones on $[u_t,s)$. With centered representatives set
$$
    P_t=2^{u_t}\theta_{r_t}\pmod1,\qquad
    A_t=2^{-u_t}3^{r_t}P_t,\qquad X_t=u_t-\gamma r_t-b_* .
$$
Then $A_t\in 2^{-u_t}\mathbb Z-\alpha$. In the forward case impose $r_0>\log_3 H$. In both directions all $A_t$ are nonzero and
$$
        D_t=-\log_2|A_t|-b_* ,\qquad
        X_t+1\le D_t\le 2(J+2t)+1+\log_2 H .                     \tag{3}
$$
The lower bound follows from $|P_t|\le1/2$. For the upper bound in the forward case, in (b) the distance of $a/d$ to a dyadic rational of denominator $2^{u_t}$ is at least $1/(d2^{u_t})$. The perturbation $H/2^{s+1}$ is negligible throughout the chosen portion of the word. In (a), $A_t=-\alpha$ would force $3^{r_t}\mid h$ since $2^{s+1-u_t}P_t$ is integral. Thus $|A_t|\ge 2^{-u_t}-H/2^{s+1}$.

For the reverse case $v_2(h)\le 2\log_2 H$. In (b) apply this to the nonzero difference $dh-2^{s+1}a$ of absolute value at most $H^2$, using odd $d$. Thus $P_t$ is a nonzero dyadic fraction with denominator dividing $2^{s+1-u_t}$. This gives $D_t\le1+\gamma(n-r_t)\le 1+\gamma(J+2t)$. In reverse $r_t$ stays nonnegative even for arbitrary choices of these bits since $n>s/\gamma$ and $J+2N<s/2$ for large $s$.

## 3. Counting changes of the coefficient

First generate the free bits independently with probability $p$ for one. Compute $r_t$ from the chosen end, using the same reverse convention even before imposing the total. The parameter $p$ is bounded away from zero and one in our range. All estimates below are for this independent experiment. We return to the fixed count in §5.

Let $g_t=|r_{t+1}-r_t|$ be the pair total. Call $t$ active if $|P_t|>1/20$. Put
$$
 \begin{array}{c|cc}
        & k_t & l_t\\\hline
  \text{forward} & 3^{g_t}P_{t+1}-4P_t & k_t/4\\
  \text{reverse} & 4P_{t+1}-3^{g_t}P_t & k_t 3^{-g_t}
 \end{array}
$$
The $k_t$ are integers of absolute value at most 6 by the tower relation. Both directions give
$$
                A_{t+1}-A_t=l_t2^{-u_t}3^{r_t}.
$$
A nonzero $k_t$ requires an active endpoint. Call this a jump and write its successive times as $t_1<t_2<\cdots$ with $t_0=-1$. Write $d_i=t_i-t_{i-1}$ for the waiting times.

We use [the two-logarithm estimate, Theorem 1.1 (1.2)][logs]. For an absolute $B$ and all sufficiently large $N$ we have
$$
          |v-\gamma w|\ge N^{-B}
       \quad\text{if }(v,w)\ne(0,0),\quad |v|,|w|\le 4N,
       \qquad v,w\in\mathbb Z .
$$
Apply that bound to the fixed algebraic numbers 2 and 3, using multiplicative independence. The case $w=0$ is immediate.

**Waiting-time estimate.** Put $W=\lceil(\log\log N)^2\rceil$ and $L=(B+4)\log_2 N$. Except for probability $O(e^{-cW})$, the following holds under the forward proviso of §2 when applicable, for all existing jumps $1\le i\le j$ with $i\le W$. If
$$
                  D_{t_j+1}\ge D_{t_{i-1}+1}+L ,
$$
then
$$
          \log_2 d_i\le W+20\sum_{\ell=i+1}^j \log_2(2d_\ell).  \tag{4}
$$

Condition on the data through the preceding jump, or the $J$ bits at the chosen end if $i=1$. This leaves independent future bits since the jump is detected after reading its pair. Conditioning here means on the data read so far in the chosen direction. The coefficient $A=A_{t_{i-1}+1}$ is known. Specify all the nonzero $l_{t_\ell}$ for $i\le\ell\le j$, together with the later waiting times $d_\ell$ and differences $r_{t_\ell}-r_{t_{\ell-1}}$ for $i<\ell\le j$. Then
$$
 \begin{aligned}
      A_{t_j+1}&=A+2^{-u_{t_i}}3^{r_{t_i}}U,\\
      U&=\sum_{\ell=i}^j l_{t_\ell}\,2^{u_{t_i}-u_{t_\ell}}
                                      3^{r_{t_\ell}-r_{t_i}}
 \end{aligned}
$$
has $U$ fixed by these data. The drop in magnitude by $2^{-L}$ forces $U\ne0$ and
$$
          X_{t_i}+b_*=\log_2\left|\frac{U}{A}\right|+O(2^{-L}).
$$
Thus the pair $(t_i,r_{t_i})$ is unique by the two-logarithm estimate. Its conditional probability is at most $O(d_i^{-1/2})$ by the maximum point mass of a binomial at length $2(d_i-1)$, including length zero with an absolute constant. We can discard all the jump conditions in this last upper bound.

If (4) fails, this probability is $O(2^{-W/2}\prod_{\ell>i}(2d_\ell)^{-10})$, with the product through $j$. There are at most 36 choices for the first signed coefficient and at most $108d_\ell$ for each further jump and count difference given its waiting time. Since $\sum_{d\ge1}108d(2d)^{-10}<1$, summing over all finite lists costs $O(2^{-W/2})$. Finally sum over $i\le W$. This proves (4).

## 4. Forcing many jumps

In the forward case the independent experiment has $r_0>\log_3 H$ except with probability $O(e^{-cJ})$. We claim that with probability $1-O(e^{-cW})$,
$$
             \#\{t<N:k_t\ne0\}\gg W.                            \tag{5}
$$
The walk $X_t$ has increments $2-\gamma g_t$ in the forward case and $\gamma g_t-2$ in reverse. In either case they stochastically dominate the centered increments in that direction at $p=1/\gamma$ by coupling the bits. Consequently the following upper-excursion bound applies uniformly.

Take integers $M=2^{8^j}$ with
$$
        \exp(\sqrt{\log N})\le M,\qquad M^8\le N .
$$
There are $\gg\log\log N$ such $M$, with disjoint intervals $(M,M^8]$. Outside probability $O(1/M)$ the walk has $X_t\ge M^2$ at some $t\le M^8$. Indeed $|X_0|=O(J)$. For the centered walk of increments after the prefix, started at zero, stop at $2M^2$ or $-M^3$, whichever barrier is crossed first. The overshoot is bounded. The mean time is $O(M^6)$ by stopping the square minus time times the positive variance, first with a bounded time cutoff. The chance the lower barrier comes first is $O(1/M)$ by stopping the centered walk itself. Markov's inequality handles failure to exit by $M^8$. The comparison just given proves the bound also at the required $p$. The total probability cost over $M$ is $O(e^{-cW})$.

Suppose the number of jumps is at most $W$, since otherwise (5) already holds. Impose (4) and the preceding good events. For each $M$ choose a level in $[M^2/3,2M^2/3]$ at distance greater than $L$ from every $D_t$, $0\le t\le N$. This is possible since the $D_t$ take at most $W+1$ distinct values. By (3) the first crossing of this level occurs at a jump $t_j$, with
$$
                     M^2/10<t_j<M^8
$$
for large $N$. Indeed all $D_t$ up to $M^2/10+1$ are smaller than the level, whereas some $D_t$ by $M^8$ is above it. For every $i\le j$ the drop premise of (4) holds. Writing $z_i=\log_2(2d_i)$ gives by backward induction
$$
                     z_i\le (W+1)21^{j-i}.
$$
At least one waiting time $d_i$, $i\le j$, is at least $M^2/(10W)$ since their sum is $t_j+1$. For such an $i$ we have $t_i>M$ and $z_i\ge\log_2 M$. Therefore
$$
                  j-i\gg \log\log N ,
$$
using $\log M\ge\sqrt{\log N}$. These jumps all lie in $(M,M^8]$. Summing over the disjoint intervals proves (5).

## 5. From jumps to the column

Return to the uniform fixed count. Events on these $J+2N$ bits at the chosen end cost at most a constant times their probability under the independent law with parameter $p$. Indeed the remaining binomial has maximal point mass $O(s^{-1/2})$ while the whole prescribed count has probability $\gg s^{-1/2}$. In particular (5) still holds off an event of probability $O(e^{-cW})$.

Condition on all bits outside the selected pairs and just the totals inside. The orientations of mixed pairs are independent and equiprobable. The averaged phase modulus in that pair is
$$
                     |\cos(\pi 2^{u_t}\theta_{r_t+1})|\quad\text{forward},\qquad
             |\cos(\pi 2^{u_t-2}\theta_{r_t})|\quad\text{in reverse}.
$$
At an active date this is at most $\cos(\pi/80)$ in either direction, since multiplying the argument before the factor $\pi$ by three or four respectively gives $P_t$ modulo one. In the independent experiment, before exposing a pair its activity is already known and it is mixed with probability bounded below. As in [Towers §1](Towers.md), for some fixed $\lambda<1$ the expected product of the moduli divided by $\lambda$ per active date is at most one. This product and the number of active dates depend only on the chosen portion of the word. The preceding comparison therefore bounds the same expectation by a constant in the fixed-count experiment. With $U$ the number of active dates among $t<N$, there are at most $2U+1$ jumps. Applying (5) proves the desired $O(e^{-c_0 V})$ phase bound in both cases of §2.

Finally write $z=x/2^{s+1}$. To test $e(ax/d)$ choose $h_0$ nearest to $2^{s+1}a/d$ and put $\delta=2^{s+1}a/d-h_0$. Then
$$
                     e(ax/d)=e(h_0 z)e(\delta z).
$$
For $0<a<d$ we already control the frequencies in a long interval about $h_0$. To detail the endpoint argument, put $P=\lfloor e^{c_0 V/4}\rfloor$. The case (a) estimate gives discrepancy $O(P^{-1/2}+P e^{-c_0 V})$ on arcs for the unweighted probability law of $z$. Indeed convolve the indicator of the arc enlarged by $P^{-1/2}$ on both sides with the Fejér kernel of order $P$ and use the same argument for the complement. The kernel is nonnegative of mass one, has modes $|j|<P$ with coefficients at most one in magnitude, and mass $O(P^{-1/2})$ outside distance $P^{-1/2}$ of zero by its sine formula.

Apply the same convolution, without enlargement, to $1_I(z)e(\delta z)$ viewed on the circle, counting the seam at zero as a possible endpoint. Away from $P^{-1/2}$ neighborhoods of the endpoints and seam, the approximation error is $O(P^{-1/2})$ by the kernel tail and $|\delta|\le1/2$. The omitted neighborhoods have probability $O(P^{-1/2}+P e^{-c_0 V})$ by the discrepancy just proved. Multiplying the convolution by $e(h_0z)$ costs $O(P e^{-c_0 V})$ in expectation by (b). Thus for any nonzero residue frequency the interval sum, normalized by $L_n$, is $O(e^{-c_0 V/8})$. Fourier inversion modulo $d$ proves (1) after decreasing $c$. This works for intervals with any endpoint convention.

## 6. Checks and limitation

Run `python3 -B check_edge.py` for finite checks of the launch formula, the centered coefficient recurrence, the signed jump coding and the mixed-pair cancellation formula. No bounded computation certifies the rate in (1).

The reversal deals with the expanding side as long as both parities have positive proportions bounded away from zero. The scale of a fixed launch inside a period remains exponentially short even when the clock lies in the range of (1).

[logs]: https://arxiv.org/pdf/2209.00275#page=2

