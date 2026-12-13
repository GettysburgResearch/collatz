# Two affine laws, an exact uniform variable and a binary test of Collatz

**Proposed written theorems.** All probability laws below use independent binary letters. The test of ordinary positive trajectories is a microscopic limit of a joint law on the real line and the binary integers. Its weak limit is Haar, yet on the very same shrinking real tail the values at individual binary cells distinguish the ordinary outcomes. Neither the weak limit nor the uniform variable resolves the microscopic test.

Use the shortcut map $T(2v)=v$, $T(2v+1)=3v+2$ on all integers. Write $q_n(x)$ for the odd count in $n$ steps and $A_n(x)=3^{q_n(x)}2^{-n}$. Call a **positive** integer bad if its orbit never reaches 1.

* Let $R$ solve $R\overset d=(3^b R'+b)/2$, with $b$ fair and $R'$ an independent copy.
* Let $(V,Y)$ solve
  $$
        (V,Y)\overset d=\left(\frac{2V'+b}{3^b},
                                      \frac{2Y'+b}{3^b}\right)
            \quad\text{in }\mathbb R\times\mathbb Z_2,qquad
        \Pr(b=1)=3/4,
  $$
  with the **same** letter in the two coordinates and an independent copy on the right. Use independent letters from those for $R$.

Then for an independent uniform variable $U$ on $[0,1]$,
$$
                    \boxed{\frac{3R+U}{3R+2V+1}
                            \text{ is uniform on }[0,1].}          \tag{1}
$$
Set $C=1/(2\log(4/3))$, using natural logarithms. For **every** fixed integer $x$ we have
$$
  \boxed{\lim_{n\to\infty}
    2^{9n/8}\Pr(V>2^{n/8},\ Y\equiv -x\pmod{2^n})
    = C\,\mathbf1_{\{x<0\ \text{or }x\text{ bad}\}}.}              \tag{2}
$$
In contrast, the measures
$$
        2^{n/8}\Pr(V>2^{n/8},\ Y\in\cdot\,)
$$
converge weakly to $C$ times Haar probability on $\mathbb Z_2$. The cells in (2) have exactly $2^{-n}$ Haar mass. In particular the origin gives zero, every strictly positive ordinary integer center for $Y$ gives $C$, and the unknowns are at the strictly negative centers.

There is also a fixed-tail formula. For a positive $x$ let
$$
          v(x)=\lim_n \left(T^n x/A_n(x)-x\right).
$$
This is finite precisely on nonrepeating orbits. For fixed real $t$,
$$
 \lim_n 2^n\Pr(V>t,\ Y\equiv -x\pmod{2^n})=
 \begin{cases}
  0 & \text{on every eventually periodic orbit},\\
  C/(t-v(x)) & \text{on a nonrepeating orbit, }t>v(x),\\
  +\infty & \text{on a nonrepeating orbit, }t\le v(x).
 \end{cases}                                                       \tag{3}
$$

The forward affine series is familiar in work on the stationary Syracuse law. For a comparison, [the earlier joint overshoot formula](https://github.com/GettysburgResearch/collatz/blob/9b5e82c9a2eaf61f33d11027ec8e0db428aed129/research/edit-cover-20261130/explorer_a/ONE_SIDED_JOINT_OVERSHOOT_AT_ORDINARY_ROOTS.md) tests escape by a real and ternary overshoot. Here the inverse series uses a different real recursion and a binary coordinate. We prove the needed tail calculation below, including its constant.

## 1. A two-sided change of origin

Write $a_b=3^b/2$, $d_b=b/2$. On a doubly infinite sequence of independent bits $b_j$, use fair probabilities for $j<0$ and probabilities $p_b=a_b/2$ for $j\ge0$. At every integer date $k$ form
$$
 R_k=\sum_{i<k} d_{b_i}\prod_{i<j<k}a_{b_j},
 \qquad V_k=\sum_{i\ge k}\frac{d_{b_i}}{\prod_{k\le j\le i}a_{b_j}} .
$$
In particular $R_0,V_0$ have the laws above. For each fixed date, the series converge almost surely by the strong law. The mean of $\log a$ is negative on the fair side and positive on the other. Each of $R_0,V_0$ has all moments of orders $0<s<1$, by strict concavity applied to the random multiplier with mean one and subadditivity of the $s$-th power. The series give the unique finite stationary laws by iterating the equations and letting the remainder tend to zero in probability. Use the series for $V_0$ in $\mathbb Z_2$ as well to obtain $Y$. Its terms have binary valuations tending to infinity.

Let $L_k=R_k+V_k$ and $u_k=R_k/L_k$. The defining equations give
$$
 L_{k+1}=a_{b_k}L_k,\qquad
 u_{k+1}-u_k=\frac{b_k}{3L_k}.                                    \tag{4}
$$
Almost surely $L_k$ grows exponentially as $k\to\pm\infty$. On the positive side $V_k$ has a fixed law with a finite half moment, hence grows at most subexponentially by Markov's inequality and Borel–Cantelli. The same holds for $R_k$ on the negative side. Thus $u_k$ increases from 0 to 1 in the sense of its two limits.

Let $S$ shift the sequence one date to the left, so coordinate zero after the shift was coordinate one. If $P$ is the product law, the Radon–Nikodym derivative of $S_*P$ with respect to $P$ at the new sequence is $a_{b_{-1}}$, since only that letter has changed distribution. By (4) the measure $L_0\,dP$ is therefore invariant. It is sigma-finite.

For any $s\in(0,1)$ there is exactly one date with $u_k\le s<u_{k+1}$. The events $E_s=\{u_0\le s<u_1\}$ have equal invariant measure. Indeed partition $E_s$ by the date for another $s'$, then shift each piece by its indicated integer date to obtain a disjoint partition of $E_{s'}$. Integrating that common measure over $s$ gives
$$
           \mathbb E[L_0(u_1-u_0)]=\mathbb E[b_0/3]=1/4.
$$
Consequently $4\mathbb E[L_0\int_{u_0}^{u_1} F(s)\,ds]=\int_0^1 F(s)\,ds$ for every bounded measurable $F$. Only $b_0=1$ contributes, with $V_0=(2V_1+1)/3$ and $V_1$ independent of $b_0,R_0$. Substituting the uniform point of this interval proves (1).

The same calculation supplies a family of exact identities with real offsets. Write $u_{k,x}=(R_k-x)/L_k$. For bounded measurable $F$ and any fixed real $x$,
$$
      4\mathbb E\left[L_0\int_{u_{0,x}}^{u_{1,x}}F(s)\,ds\right]
                =\int_0^1 F(s)\,ds .                              \tag{5}
$$
Here the integral is oriented. Subtract the formula for $x=0$. The difference is the integral of a coboundary under the invariant measure, since the integral between $u_{0,0}$ and $u_{0,x}$ has absolute value at most $|x|\|F\|_\infty/L_0$. Thus no integrability of $L_0$ under $P$ is required.

## 2. Tail constants

For clarity we give the elementary renewal proof for the two affine laws. Suppose $X\overset d=B X'+D$ with independent copy $X'$, finite nonnegative $X$, nonnegative bounded $D$, and $B$ positive with two distinct values of mean one. Here the two logarithms have irrational ratio, by multiplicative independence of two and three in the applications. Then
$$
       \lim_{t\to\infty} t\Pr(X>t)
                  =\mathbb E D\,/\,\mathbb E(B\log B).              \tag{6}
$$
Put $G(s)=e^s\Pr(X>e^s)$,
$$
 g(s)=e^s\big(\Pr(B X'+D>e^s)-\Pr(B X'>e^s)\big).
$$
We have $g\ge0$, $\int g=\mathbb E D$ by Tonelli. Under the probability giving the jump $\log B$ its original mass multiplied by $B$, write $\mu$ for the jump law, $m=\mathbb E(B\log B)>0$ for its mean and $H=\sum_{j\ge0}\mu^{*j}$ for the renewal measure. Then $G=g+\mu*G$ and $G=H*g$. Indeed the remainder after $j$ jumps is $e^s\Pr(B_1\cdots B_j X'>e^s)$ under the original law, tending to zero since $\mathbb E\log B<0$.

The mass of any unit interval under $H$ is uniformly bounded. After the first entrance, a visit $k$ steps later requires the next $k$ jumps to have sum at most one. This has an exponentially decreasing upper bound by the moment of the negative of a small positive multiple of the jump. Every sequence of translates $H(s+\cdot)$, $s\to\infty$, has a vaguely convergent subsequence by the local bounds. Any limit $M$ has $M=\mu*M$, as the initial unit atom has left each compact set.

For any continuous compactly supported test $\phi$, $M*\phi$ is bounded and continuous. It is unchanged by convolution with $\mu^{*j}$. For jumps $b_0,b_1$ in this paragraph, translating $\mu^{*j}$ by $b_1-b_0$ changes its mass vector in sum norm by twice the maximum binomial probability, tending to zero by unimodality and Stirling's formula. Thus $M*\phi$ has period $b_1-b_0$, and the one-step equation then gives period $b_0$. It is constant by the irrational ratio, so $M$ is a constant multiple of Lebesgue measure. Its constant is $1/m$. To see this let $H_*(s)=H(( -\infty,s])$, finite by the same exponential estimate. For $s\ge0$,
$$
                  \int (H_*(s)-H_*(s-b))\,d\mu(b)=1.
$$
Pass to the subsequence using the two fixed intervals with signs and the absence of atoms in $M$. This proves the claimed constant and uniqueness of the limit.

For each fixed $h>0$, averaging $H*g$ on $[s,s+h]$ and using dominated convergence against $g$ now gives
$$
       \lim_{s\to\infty}h^{-1}\int_s^{s+h}G(v)\,dv
                         =\mathbb E D/m .
$$
The same holds on $[s-h,s]$. Monotonicity of the original tail bounds $G(s)$ below by $e^{-h}$ times the first average and above by $e^h$ times the second. Let $h$ decrease to zero, proving (6).

In both cases $\mathbb E D=1/4$. In the inverse law $B=2/3^b$ with probabilities $p_b$, yielding $\mathbb E(B\log B)=\tfrac12\log(4/3)$, so the constant is $C$. In the forward law the corresponding constant is $1/(3\log3-4\log2)$.

## 3. Binary conditioning

For any $x\in\mathbb Z$ set $x_j=T^j x$, $A_j=A_j(x)$ and $v_j=x_j/A_j-x$. This last sequence starts at zero and increases by $b/(2 A_{j+1})$ on a departure of parity $b$.

The event $Y\equiv-x\bmod 2^n$ is exactly the event that the first $n$ letters are the parity word of $x$. Indeed $(2Y'+b)/3^b$ has parity $b$. When $b$ is also the parity of $x$,
$$
         x+(2Y'+b)/3^b = 2(Tx+Y')/3^b.
$$
Induct. The probability of the event is $A_n2^{-n}$. Along it the real coordinate equals $v_n+V'/A_n$ for a fresh copy $V'$. Consequently, writing $Q(t)=\Pr(V>t)$,
$$
        2^n\Pr(V>t,\ Y\equiv-x\bmod 2^n)
                          = A_n Q\big(A_n(t-v_n)\big).               \tag{7}
$$
For fixed precision $n$, multiply by $t$ and let $t\to\infty$. By (6) the right side tends to $C$, which proves the claimed weak limit by testing fixed binary cells.

For a positive nonrepeating trajectory the bound $\sum_j1/x_j<\infty$ follows from the [octave packing proof](../cartier/CARTIER_TOWER.md#proof-of-the-lifetime-criterion). Thus
$$
              x+v_n=x\prod_{j<n,\, x_j\text{ odd}}
                                (1+1/(3x_j))
$$
has a finite limit, whereas $x_n\to\infty$ forces $A_n\to\infty$. Formula (7) gives (3) for $t>v(x)$ by (6). The other thresholds follow by comparison as $t$ decreases to $v(x)$. On a periodic tail the product grows to infinity and $A_n\to0$, giving the remaining assertion in (3).

## 4. The moving threshold

In (7) put $t=2^{n/8}$ and multiply by $t$. For positive escaping $x$, the argument of $Q$ tends to infinity and is asymptotic to $A_n t$ by boundedness of $v_n$. The answer is $C$. For $x<0$ the orbit stays strictly negative, so $0\le v_n<|x|$ and $A_n\ge1/|x|$. The same argument applies. For $x=0$ the bound $A_n t=2^{-7n/8}$ suffices.

If $x$ reaches 1, $q_n=n/2+O_x(1)$, so $A_n t\to0$ since $3^4<2^7$. On any other positive cycle the average step count per odd departure is at most $\log_2(10/3)$ by multiplying the edge ratios around a lap, as every odd state is at least three. Hence $A_n t\to\infty$ exponentially since $3^8>(10/3)^7$. Here the argument of $Q$ is $A_n(t+x)-x_n\sim A_n t$ by boundedness of $x_n$. This proves (2). The same result holds with $1/8$ replaced throughout by $\delta$ and $9/8$ by $1+\delta$ whenever
$$
       1-\frac{\log 3}{\log(10/3)}<\delta<
                   1-\frac{\log 3}{2\log 2}.
$$

## 5. What this tests

An independent proof that the microscopic trace in (2) vanishes on all strictly negative integer centers for $Y$ would settle both types of positive failure. A lower bound there along any infinite subsequence for a fixed center would give a counterexample. The one-sided behavior at the origin shows why arbitrary uniform approximation to Haar at this scale is impossible. Even the exact identity (1) integrates over the binary coordinate.

There is a uniform estimate on the strictly positive side for $Y$. Put $t=2^{n/8}$ and let $M_n=o(t)$ be positive integers. Then
$$
   \max_{1\le m\le M_n}
     \left|2^n t\Pr(V>t,\ Y\equiv m\bmod 2^n)-C\right|\to0.
$$
Indeed at $x=-m$, the argument of $Q$ in (7) is at least $(t-M_n)/M_n$ and its ratio to $A_n t$ lies in $[1-M_n/t,1]$. The same proof works with any $t\to\infty$ and $M_n=o(t)$.

## Formal scope

[DualCrossing.lean](DualCrossing.lean) proves the exact finite binary cell test, the denominator of a branch word, and the affine identity with the tail value as an integer indeterminate, all for signed integer centers. It also checks the two numerical power comparisons. The limits and probability arguments are written mathematics. Run `lean -DwarningAsError=true DualCrossing.lean` in this directory with Lean 4.36 and Std. The printed axiom lists on the original run were `[propext, Quot.sound]`.
