# An arcsine law for large blocks of binary digits in the boundary spectrum

**PROPOSED, conditional on the binary pair estimates below and using the classical Subspace Theorem.** Let $\mu$ be the capacity gradient measure of [Gradient](GRADIENT.md). Write $\alpha=\log_2 3$, $\lambda=1-\alpha/2$, $e(t)=\exp(2\pi i t)$ and $\|t\|=\operatorname{dist}(t,\mathbb Z)$. For each fixed real $D>0$ and **every Borel set** $B$ on the circle,
$$
 \boxed{\quad
 \lim_{r\to\infty}\mu\{t\in B:\|2^r t\|\le 2^{-Dr}\}
       =\mu(B)\,\frac2\pi\arcsin\sqrt{\frac{\lambda}{1+D}} .
 \quad}                                                         \tag{1}
$$
The event asks that after the first $r$ digits there is a block of approximately $Dr$ equal binary digits, zero or one. In particular long blocks retain positive mass at every fixed ratio, with a precise decay for large ratios. This concerns the limiting spectral measure. In the ordinary label application, [Gradient (5)](GRADIENT.md) takes the octave limit **before** the frequency limit.

## 1. Setup and the two binary inputs

For binary Haar $X$ use the shortcut odd count $p_n(X)$ and the signed interval
$$
       Z_n(X)=I(p_n(X),p_n(X+1))
$$
of Gradient. Thus $I(a,b)$ is the indicator of $[a,b)$ on the integers when $a\le b$, extended by antisymmetry. Recall
$$
 \begin{aligned}
  K(h)&=\int e(ht)\,d\mu(t)=\lim_{N\to\infty}K_N(h),\\
  K_N(h)&=\mathbb E\langle Z_N(X),Z_N(X+h)\rangle,\qquad
  \mu(\mathbb T)=A(1)=\lim_N\mathbb E|p_N(X+1)-p_N(X)|.
 \end{aligned}
$$
We use (P) of Gradient, including its consequences proved there. We also use the following consequence of [Weaver 13 v1, proof of Theorem 6, (21)](https://rstation.ai/problems/collatz/papers/13/v1). These outside inputs are taken as stated, without independent certification.

In a pair of affine arms, each step is mixed if the two parities differ and shared otherwise. The signed grade gap stays unchanged on shared steps and moves by a fresh fair sign at each mixed step until the next stopping rule. Whether the next step is mixed is known before the bit that decides its sign. At a cut, orient a positive gap with the higher arm above the lower, and stop upon reaching gap one. Start at any gap in $[2,Cr]$ with arbitrary integer relative intercept. For $b=\lfloor r^{1/4}\rfloor$ and fixed $\epsilon>0$,
$$
 \Pr\{\text{no stop through }b,\ 
          |\#\{\text{mixed steps through }b\}-b/2|>\epsilon b\}
                          =o(1)                                \tag{2}
$$
uniformly in these starting states, with fixed $C$. Indeed the cited estimate bounds the probability that $m$ mixed moves complete before the stop, allowing a last move to one, and their duration differs from $2m$ by more than $\epsilon m$, by
$$
  O\left(\log^2(m+2)(R/\sqrt m)^{\epsilon^2/(18\log 2)}\right),
        \qquad R=\lceil\log_2(Cr+m+1)\rceil+O(1),\quad m\ge4R^2.
$$
For too many moves apply it at $m=\lfloor(1/2+\epsilon/2)b\rfloor$. For too few use $m=\lfloor(1/2-\epsilon/2)b\rfloor$ and the same duration estimate on paths reaching this index before the stop. To justify the latter use when only survival to date $b$ is given, start instead by testing a grid of mixed indices spaced by $\lfloor b/\log^2 r\rfloor$ up to $b$. At every grid index completed before the stop, the duration is $2m+O(\epsilon m/4)$ except with probability $o(1)$ in total by the displayed estimate with a smaller fixed tolerance. At a positive gap $a=O(r)$, a shared run of length $u$ has probability at most $\min(1,2^{2+\log_2 a-u})$, as in Gradient §5. Hence with probability tending to one all runs before the stop and through date $b$ have length $O(\log r)$. The last incomplete grid block then takes $o(b)$ dates. This grid argument proves (2) for both tails.

## 2. The initial gap weighted by its magnitude

Write $G_r=p_r(X+1)-p_r(X)$. For each bounded continuous $f$ on $[0,\infty)$ we have
$$
  \frac{\mathbb E\{|G_r| f(|G_r|/\sqrt r)\}}{A(1)}
                 \longrightarrow \frac4{\sqrt\pi}
                          \int_0^\infty x^2 e^{-x^2} f(x)\,dx.  \tag{3}
$$
Here and below $e^{-x^2}$ denotes the ordinary real exponential. We give the argument to specify the weighting and the clock normalization.

Each departure from gap zero starts an excursion at absolute gap one. End it at the first subsequent zero. Its current absolute gap, set to zero forever at this return, is a nonnegative martingale of mean one. The expected total number of departures is $A(1)$, by the conditional drift calculation in Gradient §2. The absolute gap at any date is the sum over departures of their still active gaps. Thus it suffices to prove (3) with $A(1)$ replaced by one on one excursion, starting at any fixed date and prefix. Summable domination then applies over the departure dates and prefixes.

On one excursion bias the law through each finite date by the current killed gap. These laws are consistent by the martingale property. At mixed moves the positive height $a$ now goes to $a\pm1$ with respective probabilities $(a\pm1)/(2a)$. The wait before each mixed move has the same law given the history as before the bias. Indeed during a wait the gap stays constant, and averaging over the next sign preserves this weight. The expected duration through one move is at most $4+v_2(a)$ by Gradient §5.

Let $Y_j$ be the height at mixed time $j$ under this law. Then $Y_j^2-3j$ is a martingale starting at one. Reaching $H=\lceil r^{1/3}\rceil$ takes expected mixed time at most $H^2/3$, by stopping first at a bounded time. Thus its expected physical time is $O(H^2\log H)$ and with probability tending to one it is reached by date $r^{9/10}$. Starting at $H$, the probability of ever returning to $\lfloor r^{1/5}\rfloor$ is at most $r^{1/5}/H$, by the nonnegative supermartingale $1/Y_j$. Consequently with probability tending to one the remaining dates are at heights at least $\lfloor r^{1/5}\rfloor$.

Partition the dates after $r^{9/10}$ into blocks of length $b$ from (2), ignoring a final short block. On a block starting at height $a\ge\lfloor r^{1/5}\rfloor$, the likelihood ratio for the biased law has second moment at most $1+b/a^2$, by the squared-gap martingale bound for the original killed process. Thus by Cauchy–Schwarz (2) still gives $o(1)$ for a block with atypical timing and no hit of one. The number of atypical dates in such blocks is $o_{\Pr}(r)$ by expectation and Markov's inequality. The omitted histories have probability tending to zero. Letting the timing tolerance decrease gives mixed time $r/2+o_{\Pr}(r)$ at date $r$.

By reflection the mixed-time law at $a>0$ is
$$
          \Pr(Y_j=a)=a\,[\psi_j(a-1)-\psi_j(a+1)],
$$
where $\psi_j$ is the point mass of the symmetric simple walk started at zero. For $j=\lfloor r/2\rfloor$, Stirling and the ratio of the two successive binomial masses give the density $4x^2e^{-x^2}/\sqrt\pi$ after division of $Y_j$ by $\sqrt r$. Explicitly the bracket is $\psi_j(a-1)2a/(j+a+1)$, the lattice spacing is $2/\sqrt r$ and the squared moment bound gives tightness. The random change of mixed time by $o_{\Pr}(r)$ does not affect this limit. In fact the martingale $Y_j^2-3j$ has expected squared increments $O(1+j)$, so on a window of $\delta r$ steps around $r/2$ its maximal change divided by $r$ is $O_{L^2}(\sqrt\delta)$ by the martingale maximum inequality. This proves the excursion limit and (3).

## 3. Excluding long shared runs at grade zero

Let $Q=\lfloor2^{Dr}\rfloor$ and choose $q$ as the difference of two independent uniform integers in $[0,Q)$. Write $h=2^r q$ and
$$
       n_-=\left\lfloor\frac{(1+D)r}{\lambda}-r^{4/5}\right\rfloor,
       \qquad s=n_- -r.
$$
Condition on the low $r$ bits of $X$. Retain prefixes for which, at both $X$ and $X+1$,
$$
     |p_r-r/2|\le r^{2/3},\qquad
     M_r\le r^{20},\qquad R_r\le r^{20},
$$
where $T^j X=M_j X+R_j$, $M_j=3^{p_j(X)}2^{-j}$ as in Gradient §3. The probability removed is $O(r^{-10})$ by binomial tails and the bounded half moments. We claim that uniformly on retained prefixes, for each $a,b'\in\{0,1\}$, the two arms
$$
                       X+a,\qquad X+h+b'
$$
have, with probability tending to one over $q$ and the unread Haar quotient, **no** run of $\ell=\lceil128\log_2 r\rceil$ shared moves beginning at a gap zero at any date $r+j$, $0\le j\le s$.

Each arm by itself has fresh fair bits after date $r$, even for fixed $q$. Thus outside an event of probability $o(1)$ uniformly as stated, their total counts at those dates differ from $(r+j)/2$ by at most $2r^{2/3}$ and their total multipliers and offsets are at most $3r^{40}$. Indeed bound the additional multipliers and offsets by $r^{20}$ simultaneously by the same half moments and a union bound, then compose the two affine maps. If there is a shared run as above, its starting states are congruent modulo $2^\ell$ by the parity bijection. Their difference is an integer, since at equal total grade $p$ the unknown $X$ cancels. Subtracting their affine equations forces
$$
       \left\|q\,\frac{3^p}{2^{j+\ell}}\right\|
                                 \ll r^{40}2^{-\ell}.             \tag{4}
$$

For each candidate $p,j$ write $\beta=3^p2^{-j-\ell}$. We have
$$
   \log_2\beta\ge r-\lambda(r+j)-O(r^{2/3}+\ell)
                             \ge -Dr+\tfrac12\lambda r^{4/5}.
$$
For $1\le k\le r^8$ we claim
$$
                  Q\|k\beta\|\ge 2^{c r^{4/5}}                 \tag{5}
$$
for all sufficiently large $r$, with $c>0$. If the nearest integer is zero this follows immediately. Otherwise write that integer as $u\ne0$ and $A=k3^p-u2^{j+\ell}$. We cannot have $A=0$ because $k<2^\ell$. If $\|k\beta\|<2^{-Dr/2}$ infinitely often, apply the classical $p$-adic Subspace Theorem as stated in [Compression §1](COMPRESSION.md) to the vectors
$$
                         (x,y)=(k3^p,A).
$$
Use the coordinate forms at infinity and three, and $x,x-y$ at two. The product of the six absolute values is at most
$$
        |k3^p A|\,3^{-p}2^{-j-\ell}
                       \le r^8\,2^{-Dr/2}.
$$
The log height is $O_D(r)$, and passage to primitive vectors cannot increase the product. There must be a fixed rational line on a subsequence. But $0<|y/x|=\|k\beta\|/(k\beta)\to0$, since $k\beta\ge1/2$. This proves (5). The threshold here is ineffective.

Use the kernel $F_M(t)=|M^{-1}\sum_{i=0}^{M-1}e(it)|^2$, with $M=\lfloor r^8\rfloor$. It is bounded below by an absolute positive constant on the event (4). Since $\mathbb E_q e(kq\beta)=F_Q(k\beta)$, the nonnegative Fourier coefficients of $F_M$ and (5) give
$$
  \mathbb E_q F_M(q\beta)
      \le M^{-1}+\max_{1\le k\le M} F_Q(k\beta)=O(r^{-8}).
$$
There are $O_D(r^2)$ candidate pairs of dates and counts. Summing proves the claim. In particular it is unnecessary to assume that a conditional binary clock is independent of an exponentially long ternary progression.

## 4. The cross gap through loss of the displacement

For the four choices of $a,b'$ in §3 write
$$
    J_j=p_{r+j}(X+h+b')-p_{r+j}(X+a).
$$
Over the triangular law of $q$ and the unread bits, uniformly in the retained prefixes,
$$
           \frac{J_s-J_0}{\sqrt r}\ \Longrightarrow\
                     N(0,v),\qquad v=\frac{1+D-\lambda}{2\lambda}. \tag{6}
$$
The centered variables have bounded second moments.

To prove this, the successive signs at mixed moves can be read from a simple symmetric walk. If the process stops making mixed moves, complete the walk with independent signs. Indeed each mixed sign is fresh conditional on all the information before it, including its date. One can equally stop at the deterministic horizon and use independent signs after the last mixed move through that horizon. The probability of either next sign remains $1/2$ by conditioning on the possible dates of the next move. The simple walk and the number of mixed moves need not be independent.

With probability tending to one every shared run through date $r+s$ after date $r$ has length $O(\log r)$. This holds at zero by §3 and at positive absolute gaps by the shared-run bound before (2), since the gaps are $O_D(r)$. The expected number of visits of a simple walk in its first $s+1$ positions to $\{-1,0,1\}$ is $O_D(\sqrt r)$ by the binomial point bound, uniformly in its start. On the shared-run event the total number of physical dates at these three levels is thus $O_{\Pr}(\sqrt r\log r)$, by counting the waits at each visit.

Partition the $s$ moves into blocks of length $\lfloor r^{1/4}\rfloor$. Those meeting the three levels just counted have total duration $o_{\Pr}(r)$. In all other blocks (2) bounds the unconditional probability of bad timing and avoidance of the three levels, uniformly given the history at the start of the block, including $q$. Thus by expectation and Markov's inequality the total duration of the remaining bad blocks is $o_{\Pr}(r)$ for each fixed tolerance. Consequently the number of mixed moves is $s/2+o_{\Pr}(r)$. Replacing this random index in the simple walk by $\lfloor s/2\rfloor$ costs $o_{\Pr}(\sqrt r)$ by the walk maximum inequality on deterministic short windows. This proves (6) by the binomial limit. The second moment bound follows directly from the bounded-increment gap martingale.

For $Z\sim N(0,v)$ put $L_v(x)=\mathbb E|x+Z|$. We will use the following uniform form of (6):
$$
    \mathbb E\big[|J_s|\mid\text{prefix}\big]
       =\sqrt r\, L_v(J_0/\sqrt r)+o(\sqrt r).                   \tag{7}
$$
Indeed the conditional centered laws converge in the first absolute moment metric by uniform integrability. Equivalently truncate the centered variables to a compact interval using the second moment, and use uniform equicontinuity and boundedness there of the tests $|x+t|-|x|$ for all $x$.

## 5. Conditioning before using the absolute gaps

Let $\mathcal S$ be the event that $X,X+1$ have failed counted merger by $r$. It is read on the initial prefix, also for their translated copy. We have $\Pr(\mathcal S)\ll r^{-1/2}$ by (P). Off this event both intervals in $K_N(h)$ are zero for $N\ge r$. For every $N\ge n_+$, where
$$
        n_+=\left\lceil\frac{(1+D)r}{\lambda}+r^{4/5}\right\rceil ,
$$
we can replace $N$ by $n_-$ in $K_N(h)$ at cost $o(1)$ uniformly over $|q|<Q$. Indeed polarize the inner product, retaining $\mathbf1_{\mathcal S}$ on **every** absolute gap. For each of the four cross pairs the shift is $h+b'-a$ and the event is readable by date $r$ in either translated variable. By [Gradient (6)](GRADIENT.md) the change from $N$ to $n_+$ costs
$$
                     O(\sqrt{\Pr(\mathcal S)\log(2+n_+)})=o(1),
$$
since $|h+b'-a|\le 2^{\lambda n_+-n_+^{3/4}}$ for large $r$. The change from $n_+$ to $n_-$ costs at most $\sqrt{n_+-n_-}\Pr(\mathcal S)=o(1)$ by the conditional martingale variance bound. The prefix restriction is important. The unrestricted error on an individual large absolute gap would be too large.

Take $N$ to infinity and average over $q$. The discarded prefixes of §3 cost $o(1)$ in $K_{n_-}$ by their probability and the deterministic bound $n_-$ on each grade. Now use (7) on the surviving prefixes. Its error after multiplication by $\Pr(\mathcal S)$ is $o(1)$. At date $r$ the two positively signed cross distances in the polarization start at the absolute gap $|G_r|$ and the other two start at zero. The two signs of $G_r$ make no difference because $L_v$ is even. Thus
$$
          \mathbb E_q K(2^r q)
               =\sqrt r\,\mathbb E
                       [L_v(|G_r|/\sqrt r)-L_v(0)]+o(1).         \tag{8}
$$
The integrand vanishes at $G_r=0$ so the survival indicator has disappeared. The discarded prefixes in the main term can again be put back at vanishing cost.

## 6. Computing the limit and removing the kernel

The function $f(x)=(L_v(x)-L_v(0))/x$ is bounded for $x>0$ and extends continuously at zero with value zero. Using (3) and (8) gives
$$
 \begin{aligned}
  \frac{\mathbb E_q K(2^r q)}{A(1)}
     &\longrightarrow \frac4{\sqrt\pi}\int_0^\infty
              x e^{-x^2}(L_v(x)-L_v(0))\,dx\\
     &=\frac2{\sqrt\pi}\int_0^\infty e^{-x^2}
                       \operatorname{erf}(x/\sqrt{2v})\,dx\\
     &=\frac2\pi\arctan(1/\sqrt{2v})
       =\frac2\pi\arcsin\sqrt{\frac{\lambda}{1+D}} .
 \end{aligned}
$$
The first equality integrates by parts and uses the derivative of the Gaussian absolute moment. The next follows by differentiating the integral with respect to the coefficient of $x$ inside the error function.

The averaged coefficient is $\int F_Q(2^r t)\,d\mu(t)$. By [Scalar (1)](SCALAR.md) the same limit holds with the integral restricted to any fixed Borel set $B$ and the denominator $A(1)$ replaced by $\mu(B)$ when positive, since the uniform-in-$q$ error may be averaged. Finally take $0<\epsilon<D$. With $Q$ at exponent $D-\epsilon$, $F_Q(2^r t)=1-o(1)$ uniformly for $\|2^r t\|\le2^{-Dr}$. With $Q$ at exponent $D+\epsilon$, $F_Q(2^r t)=o(1)$ uniformly off this set. Since the kernel takes values in $[0,1]$, the two comparisons give (1) by continuity.

For fixed frequencies, every weak limit of the laws of $2^r t\bmod1$ for $t$ of law $\mu/A(1)$ is invariant under both multiplication by two and multiplication by three, by Scalar (2). Such a limit has an atom at zero of mass at least $(2/\pi)\arcsin\sqrt{\lambda}$, by (1) on arbitrarily small closed neighborhoods and then $D\downarrow0$. The proof gives no upper bound matching that atom and does not identify the rest of the weak limit. The uniformity in (1) is for fixed $D>0$ and each fixed Borel test. The arithmetic argument in §3 does not allow $q$ to be held fixed.
