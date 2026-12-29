# A Brownian estimate for many layers

**Explore · PROPOSED.** Auxiliary to [Layers](Layers.md) and
[Growing](Growing.md). We give the estimate explicitly to avoid
needing a random matrix identification or a rate of convergence
in the number of layers. This is a classical Brownian last-passage
calculation. The stationary argument uses the queue construction
with Bernoulli input.

Let $Y_k=Y_k^+(1)$ in Layers (1), the maximal sum of Brownian increments
using paths numbered $0,\ldots,k$ in that order on $[0,1]$.
One may give a path zero duration. The motions are independent with
variance rate $1/4$. Write $\mu_k=\mathbb E Y_k$. We need
$$
     \mu_k\le\sqrt k,\qquad \mu_k/\sqrt k\longrightarrow 1,\qquad
     \mathbb E e^{t(Y_k-\mu_k)}\le e^{C t^2}\quad(t\in\mathbb R) .  \tag{1}
$$
The same statements hold on negating the minimum.

## 1. Concentration

First restrict the handoffs to a finite mesh. The score as a
function $F$ of independent standard normal increments (before
rescaling) is a maximum of finitely many linear forms of Euclidean
norm $1/2$. This norm follows since the selected intervals have
total length one, each contributing its length divided by four to
the variance. If $G,G'$ are independent standard Gaussian vectors
put $G_s=\cos(s)G'+\sin(s)G$. Then $G_s,\dot G_s$ are independent
standard Gaussian vectors. By Jensen twice,
$$
 \begin{aligned}
 \mathbb E e^{t(F(G)-\mathbb EF(G))}
   &\le\mathbb E e^{t(F(G)-F(G'))}\\
   &\le\frac2\pi\int_0^{\pi/2}
       \mathbb E e^{(\pi t/2)\nabla F(G_s)\cdot\dot G_s}\,ds
     \le e^{\pi^2 t^2/32}.
 \end{aligned}
$$
Indeed the function on the circular arc is absolutely continuous,
with the indicated derivative almost everywhere. Remove duplicate
linear forms first. Refine the mesh to get the continuous maximum
by path continuity. The means converge by the bound from the sum of
the individual path oscillations for each fixed $k$. Fatou now gives
the last estimate of (1).

## 2. The stationary queue

Let $A$ have two-sided Brownian increments of drift $\nu>0$ and
variance rate $1/4$. Let $B$ be a two-sided driftless Brownian
motion of that variance rate, independent of the increments of $A$.
Put
$$
    H(t)=B(t)+\sup_{s\le t}\big(A(s)-B(s)\big).
$$
The level $A(0)$ need not be independent of the increments.
The supremum is finite almost surely by the positive drift.
Two facts hold:
$$
  H\text{ has the same increment law as }A,\qquad
                  \mathbb E(H(t)-A(t))=1/(4\nu).                  \tag{2}
$$

Here is a discrete proof. Use two-sided walks with independent
Bernoulli input and service increments $a_i,b_i$ of parameters
$p>1/2$ and $1/2$ respectively, and the same running-supremum
formula at integer times. The stationary gap $R_i=H(i)-A(i)$
satisfies
$$
           R_i=\max(0,R_{i-1}+b_i-a_i).
$$
It is a function of the increments through time $i$. Its law is
geometric on $j\ge0$ with ratio $(1-p)/p$, since at stationarity
the flows up and down across the cut after $j$ agree. Denote its
masses by $\pi_j$. The output increment is $a_i+R_i-R_{i-1}$.
It is zero or one. For $j\ge1$ the joint probability of output one
and new gap $j$ is
$$
          ((1-p)\pi_{j-1}+p\pi_j)/2=p\pi_j.
$$
For $j=0$ it is also $p\pi_0$, coming from $R_{i-1}=0,a_i=1$.
The new gap and the output increment are thus independent, with
the output Bernoulli of parameter $p$. Induction from the start of
any finite interval makes its output increments independent with
this distribution: the gap at each update is independent of the
outputs already sampled, and future input and service increments
are fresh.

Take $p=1/2+\nu/\sqrt m$, subtract $1/2$ per step from both walks
and hence from the output, and scale time by $m$ and space by
$\sqrt m$. On compact intervals the two centered walks converge
by the bounded-increment functional central limit theorem to $A,B$
with $A(0)=B(0)=0$. The same theorem gives the output increment
law. The running-supremum construction passes to the limit by
first truncating the past at $-L$ in scaled time. For clarity,
the chance that a date $-j$, $j\ge Lm$, has unscaled input minus
service at least $-\nu j/(2\sqrt m)$ is at most
$C\sum_{i\ge0}\exp(-c\nu^2 2^i L)$ for **any** such date together.
Use the bounded-increment martingale maximal inequality on dyadic
ranges $[2^i Lm,2^{i+1}Lm]$. This goes to zero, and the differences
at the left endpoint of the observation compact are tight in scaled
units. The Brownian truncation follows from the drift as well.
The scaled gap has limiting exponential law of rate $4\nu$ by the
geometric formula. This proves (2), also with arbitrary $A(0)$ by
translation since both assertions only concern increments and gaps.

## 3. The mean and its limiting constant

Use independent two-sided motions $B_0,\ldots,B_k$ of variance rate
$1/4$. Start with $A_0(t)=\nu t+B_0(t)$, then update by the
construction (2) with $A_{i-1}$ and $B_i$ to get $A_i$. Iteration
of (2) gives
$$
                \mathbb E A_k(1)=\nu+k/(4\nu).
$$
The ordinary $Y_k$ is bounded above by $A_k(1)$ since all ordinary
handoffs occur at nonnegative times and the first path has acquired
positive drift. Use $\nu=\sqrt k/2$ for $k>0$ to get $\mu_k\le\sqrt k$.
Also $\mu_0=0$.

For the converse, write $L_k(s,1)$ for the maximal score from $s$
to 1 using $B_1,\ldots,B_k$. The running maxima give
$$
              A_k(1)=\sup_{s\le1}\{\nu s+B_0(s)+L_k(s,1)\}.
$$
Take the same $\nu$ as above. Fix $0<\delta<1$ and group $s$ by
$m\delta\le1-s\le(m+1)\delta$ for $m=0,1,\ldots$.
Put $s_0=1-(m+1)\delta$. By using path 1 from $s_0$ up to $s$,
$$
        L_k(s,1)\le L_k(s_0,1)+B_1(s_0)-B_1(s).
$$
Consequently the contribution of this group is bounded by
$$
    \frac{\sqrt k}{2}(1-m\delta)+\mu_{k-1}\sqrt{(m+1)\delta}+R_m,
$$
where $\Pr(R_m>z)\le C\exp(-c z^2/(1+m\delta))$ for $z>0$
with absolute constants. Indeed use Brownian scaling and §1 for
$L_k(s_0,1)$, and the Brownian maximum bound for the two remaining
terms involving $B_0$ and $B_1$. No independence is needed.
For every $\epsilon>0$ the expectation of
$\sup_m(R_m-\epsilon\sqrt k(1+m\delta))_+$ tends to zero. Integrate
the union bound to obtain the summable estimate
$C\sum_m\sqrt{1+m\delta}\exp(-c'\epsilon^2 k(1+m\delta))$.

Divide by $\sqrt k$ and use $\mathbb E A_k(1)=\sqrt k$.
Along a subsequence with $\mu_{k-1}/\sqrt k\to a$, taking the
supremum over all real $x=(m+1)\delta\ge0$ for an upper bound gives
$$
   1\le\tfrac12+\tfrac\delta2+\epsilon+
         \sup_{x\ge0}\{a\sqrt x-(\tfrac12-\epsilon)x\}
     =\tfrac12+\tfrac\delta2+\epsilon+\frac{a^2}{2(1-2\epsilon)}
$$
for $0<\epsilon<1/2$. Here $a\ge0$ since using a single motion gives
mean zero. Let $\delta,\epsilon$ decrease to zero. We get $a\ge1$.
This and the upper bound prove (1).
