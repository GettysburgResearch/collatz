# A finite deadline at the central scale

**Proposed written theorem.** Use [Frequencies](../coordinator/FREQUENCIES.md) with its p-adic Subspace Theorem input and the fixed-cone upper estimate used in [Floor](../coordinator/FLOOR.md). The infinite floor in [Power](../coordinator/POWER.md) admits a finite deadline. The leading time below uses the mean log decrease for independent fair shortcut bits. The proof samples deterministic height levels and uses the last record before each first crossing. No independence between different crossings is needed.

Use the positive shortcut $T(2n)=n,T(2n+1)=3n+2$, natural logs throughout except where marked, and
$$
     a=\log 2,\quad b=\log3,\quad \nu=a-b/2,\quad
     \rho=a/b,\quad H=h_2(\rho),\quad \kappa=10^{-9}.
$$
Let $X\ge M\ge 3$ and $\tau_M(x)=\min\{j\ge0:T^j x<M\}$, with infinity allowed. Draw $x$ uniformly in the positive integers through $X$. Put $U=\log X$, $B=\log M$, $t_*=(U-B)/\nu$. There is an absolute $C$ such that, for every $L\ge1$,
$$
 \begin{split}
  \Pr(\tau_M<t_*-C(\sqrt{UL}+B)) &\ll e^{-L},\\
  \Pr(\tau_M>t_*+C(\sqrt{UL}+B)) &\ll e^{-L}+M^{H-1-2\kappa}.
 \end{split}                                                       \tag{1}
$$
In particular $L=B$ gives
$$
     \#\{1\le x\le X:\ T^j x\ge M\ 
           (0\le j\le \lfloor t_*+2C\sqrt{UB}\rfloor)\}
                          \ll X M^{H-1-2\kappa}.                   \tag{2}
$$
All constants are absolute and the onset inherited from Frequencies is ineffective. The estimate for slow trajectories allows a fixed positive density of failures at a fixed $M$. The limiting $11/63$ bound in [Start](../START.md) remains open.

## 1. Records and a sparse set

Write $Q_j$ for the number of odd departures in $j$ steps. Let
$$
              \delta=10^{-10},\qquad \beta=\rho-\delta,\qquad
              D_j(x)=\beta j-Q_j(x).
$$
A record is a time $r$ with $D_r>D_i$ at every $0\le i<r$, including $r=0$. Equivalently all nonempty suffixes before the visit to $z=T^r x$ have odd proportion less than $\beta$. By [Floor (3)](../coordinator/FLOOR.md), for each $z\ge 2/(b\delta)$ the number of starts $x\le X$ reaching $z$ at a record time satisfies
$$
                             \ll X/z.                            \tag{3}
$$
This includes the fixed factor $(b\delta)^{-2}$. We first work with $M$ larger than a fixed absolute threshold.

For $2^k\le z<2^{k+1}$ set $m(z)=\lceil(k+1)/(1-\epsilon)\rceil$, $\epsilon=10^{-7}$. Call $z$ exceptional if $Q_{m(z)}(z)\ge\beta m(z)$. As in [Power §1](../coordinator/POWER.md), the number of exceptional $z$ in this octave is
$$
        \ll 2^{k(H-2\kappa)}.                                    \tag{4}
$$
Indeed under independent Bernoulli bits of parameter $\rho$ each qualifying word of length $m=m(z)$ has probability at least $2^{-m(H+\delta\log_2(\rho/(1-\rho)))}$. The octave has total source probability $O(2^{-0.98\epsilon m})$ by Frequencies (2). The map to starting residues is injective here, and
$$
 \frac{H+\delta\log_2(\rho/(1-\rho))-0.98\epsilon}{1-\epsilon}
                  <H-2\kappa
$$
by $H<0.95$ and $\rho<2/3$. Summing (3) and (4) over octaves shows that at most
$$
                            O(X M^{H-1-2\kappa})                  \tag{5}
$$
starts encounter an exceptional record $z\ge M$, even with unlimited time. This is the only use of Frequencies.

## 2. Label the first crossing by a record

Work first with $X/2<x\le X$. For $B\le u\le U$, let $h(u)$ be the first time $T^j x\le e^u$. If finite, let $r$ be the first maximizer of $D_j$ through $h(u)$ and set $z=T^r x$, $l=h(u)-r$. Thus $r$ is a record and
$$
  z\ge e^{u-a},\qquad
  Q_i(z)\ge\beta i\quad(0\le i\le l),\qquad
  \log z-u\le a l.                                              \tag{6}
$$
The first inequality uses $T(y)\ge y/2$ at a crossing and $x>X/2$ if the crossing is at time zero. The other statements follow from maximality and the same one-step lower bound.

Divide the possible $z$ into bands $e^{u+d}\le z<e^{u+d+1}$ for integers $d\ge-1$. By (6), a nonnegative $d$ requires a prefix of length $\lfloor d/a\rfloor$ at odd proportion at least $\beta$. The parity bijection modulo $2^{\lfloor d/a\rfloor}$ and the fair binomial tail bound therefore give at most
$$
                     O(e^{u+d}e^{-c d})                         \tag{7}
$$
possible $z$ in the band for an absolute $c>0$, also valid when $d=-1$. In using the bijection, an interval with at most $C_1 e^{u+d}$ integers contains each residue modulo $2^s$ at most $1+C_1 e^{u+d}/2^s$ times. Thus any extra test on the first $s$ parity bits, $2^s\le e^{u+d}$, of fair-bit probability $p_0$ gives at most $O(e^{u+d}p_0)$ possibilities. Combining with (7) by the geometric mean and using (3) gives a cost
$$
                       O(X e^{-c d/2}\sqrt{p_0})                 \tag{8}
$$
in starts. For large $M$, every band in use lies above the threshold in (3).

## 3. One transition

Fix $\theta=1/32$. There are sufficiently large absolute constants $A,K$ with the following property. For $R\ge1$, $u\ge KR$, $u\le U$ and $u'=(1-\theta)u\ge B$, put
$$
          n_0=\theta u/\nu,\qquad W=A\sqrt{uR}.
$$
Apart from $O(Xe^{-2R})$ starts with finite $h(u)$ we have
$$
      h(u')<\infty,\qquad
                |h(u')-h(u)-n_0|\le W+1 .                       \tag{9}
$$

Choose $A$ large, then $K$ so large that $W\le n_0/4$ and $n_0+W+1<u/2$. This ensures the extra parity tests below fit in (8), even at $d=-1$.

For a slow transition let $n=\lceil n_0+W\rceil$ and suppose $h(u')>h(u)+n$. All states from $z$ through time $r+n$ exceed $e^{u'}$. By the exact product on odd departures,
$$
  u'<\log T^n z\le u+d+1-\nu n
                    +b(Q_n(z)-n/2)+n e^{-u'}/3.
$$
The bands $d>\nu W/2$ together cost $O(X e^{-c_1 W})$ by (3) and (7). In the remaining bands $Q_n(z)-n/2\ge\nu W/(3b)$, increasing $K$ to absorb bounded errors. This has fair probability $\le e^{-c_2 W^2/u}$ by Hoeffding's inequality. Apply (8) and sum the convergent series over $d$.

For a fast transition first discard $l>W/3$ in (6). This requires the upper tail at $\lfloor W/3\rfloor$ with parameter $\beta>1/2$, costing $O(X e^{-c_3 W})$ by (8). If $h(u')<h(u)+n_0-W$, the time $t=h(u')-r$ now satisfies $0\le t<n_0-2W/3$. Since $\log T^t z\ge\log z-\nu t+b(Q_t(z)-t/2)$, we get
$$
     \min_{0\le i\le\lfloor n_0\rfloor}(Q_i(z)-i/2)
                                      \le-\nu W/(3b).
$$
For fair bits the probability is $\le e^{-c_4 W^2/u}$ by the maximal form of Hoeffding's estimate. To see this, stop the nonnegative supermartingale $\exp(-\lambda(Q_i-i/2)-\lambda^2 i/8)$ at the first crossing or $\lfloor n_0\rfloor$, and optimize $\lambda>0$. Apply (8). The positive constants $c_i$ are independent of $A,K$. Since $W\ge AR$ and $W^2/u=A^2R$, the stated choice of constants proves (9).

## 4. Combine transitions

For the slow side we may take $L\le B$ since the error $e^{-B}$ is absorbed by (5) and larger windows only reduce the event. For the fast side we may take $L\le U$ since otherwise its event is empty for large $C$.

Put $u_j=(1-\theta)^j U$ and let $J$ be the first $j\ge0$ with
$$
                       u_j<K(B+L+j).
$$
Then $u_J\ge B$ by the stopping rule, since $K$ is large, also when $J=0$. Starting with $h(U)=0$, use (9) on every transition $j<J$ with $R=L+j$. The union of exceptional sets has size $O(X e^{-2L})$. Otherwise
$$
 h(u_J)=\frac{U-u_J}{\nu}
                     +O\big(\sqrt{UL}+J\big),
$$
since $\sum_{j\ge0}(1-\theta)^{j/2}\sqrt{L+j}\ll\sqrt L$. We have
$$
      J\ll1+\log(U/B),\qquad
      u_J\ll B+L+J\ll B+\sqrt{UL}.
$$
As $h(u_J)\le\tau_M$, this proves the fast estimate in the octave.

For the slow estimate, let $h=h(u_J)$. In (6) at this crossing we can assume
$$
                         \log z\le u_J+C_2 L
$$
except at cost $O(X e^{-2L})$, by summing (7) with (3) and choosing $C_2$ sufficiently large. Discard also the set (5). Suppose we have not yet reached a state below $M$ by some time $n\ge h$. For every $i$ from $h$ to $n$,
$$
 D_i-D_h
  \le\frac{\log(T^h x/T^i x)}{b}
                -\delta(i-h)+\frac{i-h}{3bM}
  \le\frac{u_J-B}{b}-\frac{\delta}{2}(i-h).
$$
Here $M$ is sufficiently large. Let $r_*$ be the first maximizer of $D$ through $n$. If $r_*<h$ then $r_*=r$ of (6). If $r_*\ge h$ the first inequality and $D_{r_*}\ge D_h$ imply $T^{r_*}x\le e^{u_J}$. In both cases
$$
         r_*\le h+2u_J/(b\delta),\qquad
         M\le y=T^{r_*}x\le e^{u_J+C_2 L}.
$$
By maximality, $Q_i(y)\ge\beta i$ for all $i\le n-r_*$. Since $y$ is a record and (5) is discarded, we must have $n-r_*<m(y)\ll u_J+L$. Thus survival is impossible once $n>h+C_3(u_J+L)$ for a sufficiently large absolute $C_3$. This proves the slow estimate in the octave.

## 5. Uniform starts and bounded floors

To pass to the whole interval through $X$, sum the octave estimates with their own upper endpoints and the same $L$. For slow trajectories the upper cutoff in (1) increases with $U$. For the fast side discard $x<X e^{-L}$ at cost $O(X e^{-L})$. In the other octaves the change in the central time is at most $L/\nu\le\sqrt{UL}/\nu$ when $L\le U$. Enlarge $C$ to allow this. Starts below $M$ have time zero and can contribute to the fast side only if $U-B>L$, in which case all of them were discarded. This proves (1) at large $M$.

For bounded $M$ the slow upper bound is trivial on adjusting its implied constant. For the fast side compare with the first passage below the fixed large threshold $M_0$ used above. Its passage is no later than that below $M$. The difference in central times and the fixed term $\log M_0$ are absorbed by increasing $C$. If $X<M_0$ increase $C$ to make the fast event empty.

The [checks](check_horizon.py) follow the record labels and the grade tests at reduced finite scales. They do not test the limiting power saving or the external inputs to (3) and (4).
