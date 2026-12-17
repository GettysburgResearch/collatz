# What a single ternary marginal determines

**PROPOSED written results.** No progression or Diophantine estimate is assumed. Use the positive shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$. In the stationary arguments the states $Z_i$ are ternary integers and the labels $E_i\in\{0,1\}$ obey
$$
  Z_{i+1}=(3^{E_i}Z_i+E_i)/2 .
$$
The label is an extra variable, since there is no parity function on the ternary integers. We use natural logarithms and $\rho=\log 2/\log 3$.

* For **any** stationary law, the one-time ternary marginal determines the two outgoing flows. Already $k$ trits recover the mean odd rate with error at most $1/k$.
* For an **ergodic** stationary law of odd rate $r\ge\rho$, the incoming bit is a measurable function of the terminal ternary integer. The same holds for every fixed finite past. In this regime the marginal determines the entire process, including its temporal correlations.
* On **each** ordinary escape there are arbitrarily late, arbitrarily long intervals exhibiting both high odd rate and nearly deterministic incoming bits at sufficiently fine fixed ternary resolution. We give a way to see both using just the *histogram* of endpoints in the interval. No assertion about a random trit sample suffices to exclude these intervals.

The last dependence is on the incoming branch, not a multiplicative relation among offsets. In particular it does not contradict [Path](../../further-20261216/words/PATH.md).

## 1. The outgoing flows

Write $\mu$ for the law of $Z_0$, $q$ for the submeasure with $E_0=1$, $A(z)=3z+1$ and $B(z)=2z$. A subscript $k$ denotes reduction modulo $3^k$. Then
$$
      (I-A_*)q=\mu-B_*\mu .                                      \tag{1}
$$
Indeed $2Z_1$ equals $Z_0$ or $A(Z_0)$. The map $A^k$ is constant modulo $3^k$ at $c=-1/2$. Hence
$$
   Q_k=\sum_{i=0}^{k-1} (A_*^i)(\mu_k-B_*\mu_k)
       =q_k-r\delta_{c_k},\qquad r=q(\mathbb Z_3).
                                                                    \tag{2}
$$
Keep $Q_k$ off $c_k$ and set its value there to zero, obtaining $q_k^0$. Its total $r_k$ equals $r-q_k(c_k)$.

For every trajectory the visit times to $c_k$ are separated by at least $k$. Indeed if the initial trit state equals $c$ modulo $3^k$, after $j$ steps with $b$ ones a return would require
$$
             3^k\mid 2^j-3^b+2D,\qquad
       2^j Z_j=3^b Z_0 +D.
$$
For $j\ge1$ this integer is odd. Its absolute value is less than $2\cdot3^j$, by running the same formal maps on the real value $-1/2$. The interval $[-1/2,(3/2)^j-1]$ contains all those images by induction. This excludes $1\le j<k$. Thus $\mu_k(c_k)\le1/k$, $r_k\le r\le r_k+1/k$, and (2) determines $q$ by passing to the limit.

One can recover just $r_k$ by a simple linear statistic. Put $w_k(z)=\min(k,v_3(2z+1))$. Then
$$
  w_k(2Z_{i+1})-w_k(Z_i)=E_i\mathbf 1_{Z_i\ne c_k\bmod3^k},
  \qquad r_k=\int(w_k(2z)-w_k(z))\,d\mu(z).                        \tag{3}
$$
In a finite interval of $L$ departures, the absolute error in estimating the odd fraction by this histogram average is at most $k/L+1/k+1/L$, by telescoping and spacing. In particular the estimate holds simultaneously on all intervals of all positive orbits.

There is a useful low-resolution check. Stationarity implies zero mass on multiples of three if the process has infinitely many past ones almost surely. Then $r_1=\mu(2\bmod3)-\mu(1\bmod3)$. The only incoming odd edges to $8\bmod9$ originate at $2\bmod3$, and all those odd edges do arrive there. Thus
$$
       \mu(8\bmod9)=r_1+\Pr(Z_0=7\bmod9,E_0=0)
                  \ge 2r-1.                                     \tag{4}
$$
For the inequality, every adjacent pair of ones forces the terminal residue eight. The fair stationary law has $r_1=1/3$ and mass $22/63$ on eight. No upper bound follows from (4).

## 2. Why the inverse bit becomes deterministic

First take an arbitrary stationary **ergodic** two-sided law with $r\ge\rho$. We may replace it by the stationary Markov chain on $\mathbb Z_3$ with the same joint law of $(Z_0,E_0,Z_1)$. The forward transition chooses 1 with conditional probability $dq/d\mu$. Both the incoming and outgoing one-step statistics are unchanged.

This Markov chain is ergodic. Indeed an invariant event can be represented modulo null sets in both the past and future by approximation with shifted cylinders. The two sides are independent conditionally on $Z_0$, so the event is an indicator of a set of states modulo null sets. Its indicator is equal at two consecutive states almost surely. The same equality holds in the original process, forcing a constant by ergodicity.

In the Markov chain the label and terminal state determine the previous state, either $2z$ or $(2z-1)/3$. Thus the backward chain rule gives
$$
  H(E_{-n},\ldots,E_{-1}\mid Z_0)
       = n H(E_{-1}\mid Z_0).                                     \tag{5}
$$
For clarity, reading bits backwards, the bits already read and $Z_0$ determine all the intervening states. The next backward transition is conditionally independent of this future given its current state. The argument also allows a coincidence of the two forward maps, since the only such state is $c$ and its mass vanishes by §1.

To bound the left side, read those same $n$ bits in **forward** order. Write $b_j$ for their first $j$ odd count, $b=b_n$ and
$$
  R_n=\max_{0\le j\le n}(j\log2-b_j\log3).
$$
The intercept $D$ satisfies
$$
  0\le D/3^b=\sum_{j=0}^{n-1} E_{-n+j} 2^j/3^{b_{j+1}}
    \le n e^{R_n},\qquad D\equiv 2^n Z_0\pmod{3^b}.
$$
For fixed $b$ different words have different $D$. At the first differing position the contribution after cancelling the earlier equal terms has exact two-order that position, since the total count is fixed. Hence at given $Z_0$, $b$, and $l=\lfloor R_n\rfloor$ there are at most $1+n e^{l+1}$ words. The two integer indices together cost $O(\log(2n))$ entropy. Consequently
$$
     H(E_{-n},\ldots,E_{-1}\mid Z_0)
       \le \mathbb E R_n+O(\log(2n)).                             \tag{6}
$$
By the ergodic theorem the maximum divided by $n$ tends to zero in mean. To see this, by stationarity use forward words starting at zero, where $b_j/j\to r\ge\rho$ almost surely and $0\le R_n/n\le\log2$. Equations (5) and (6) force zero one-step conditional entropy. This conclusion concerns only the triple law, so it transfers to the original process. Repeated inversion recovers every past bit and past state. Stationarity now determines all finite-dimensional distributions from $\mu$ by (1)–(2).

The same proof with $r<\rho$ gives $H(E_{-1}\mid Z_0)\le\log2-r\log3$. It is important to Markovize before using (5). A small conditional entropy **rate** in a process with memory need not make the incoming bit predictable from a single state.

## 3. A finite score and a necessary condition on a fixed escape

Let $F_1 z=(3z+1)/2$ on the finite trit grid, and write $[a]_{0}^b=\max(0,\min(a,b))$. Given any probability vector $p$ on this grid, use its right side in (2), setting the $c_k$ entry to zero as above. Call the resulting signed vector $q^0(p)$. Form
$$
  a_z=[(F_{1*}q^0(p))(z)]_0^{p(z)},\qquad
  D_k(p)=\sum_z\min(a_z,p(z)-a_z).
$$
This is continuous at fixed $k$, including when $p$ is an empirical histogram. At a stationary marginal it differs by at most $1/k$ from the optimal probability of error in predicting $E_{-1}$ from $Z_0\bmod3^k$, since the only deleted part of $q_k$ has mass at most $1/k$. Under §2, $D_k(\mu_k)\to0$ by bounded martingale convergence for the true conditional probabilities.

Now suppose a **fixed** positive integer escapes. Consider the compact two-sided shift space of all limits of finite windows centered at dates tending to infinity, recording ternary states and bits. Compatibility with the two maps passes to limits. A subsequential empirical law on this space has odd rate at least $\rho$, since
$$
  \log(x_n/x_0)=Q_n\log3-n\log2+
             \sum_{i<n} E_i\log(1+1/(3x_i))
$$
with the last sum $o(n)$ and $x_n\to\infty$. Here one may pad the original orbit arbitrarily to the left before taking empirical limits. By maximizing the rate over invariant probabilities and taking an ergodic component, obtain an ergodic law of rate at least $\rho$ supported on this space. A generic point for it supplies arbitrary finite words of states modulo $3^k$ and bits whose frequencies approximate its law. Each such finite word occurs arbitrarily late on the **same** ordinary trajectory, by the definition of the limit space.

It follows that for every $\epsilon>0$, for all sufficiently large fixed $k$, there are arbitrarily long and late intervals on this orbit with histogram $p$ satisfying
$$
         \sum_z (w_k(2z)-w_k(z))p(z)>\rho-\epsilon,
            \qquad D_k(p)<\epsilon.                              \tag{7}
$$
One can additionally require $p(8\bmod9)>2\rho-1-\epsilon$. Conversely no bounded positive trajectory can meet (7) for arbitrarily small $\epsilon$ at unbounded lengths, since each positive cycle has odd rate strictly below $\rho$ by the same log identity and (3).

This selection does not show that every limiting empirical law is ergodic, or that every long prefix satisfies (7). Nor does it force the residue upper bound for ordinary intervals of starts. The all-ones path with ternary state $-1$ meets the limiting constraints. Excluding realization on a single ordinary path remains necessary.

Run `python3 -B check_reverse.py` here. It checks the spacing numerators, injectivity and list sizes through 15 bits and the flow, truncation and prediction identities on periodic trit models through period 10 and depth 7. The periodic test excludes the all-zero word, whose return denominator need not be a ternary unit. These are finite checks only.
