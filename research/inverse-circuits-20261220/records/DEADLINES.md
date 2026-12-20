# Worst case from the far tail on ordinary binary inputs

**PROPOSED, SOURCE-QUALIFIED.** Use the positive shortcut $T(2u)=u,T(2u+1)=3u+2$, with $\tau$ the first time at 1, possibly infinite. Set $\mu=1-\tfrac12\log_2 3$. Choose **any** fixed $A>1/\mu=4.8188\ldots$, for example $A=5$. On the ordinary input octave define the finite table
$$
        e_n(A)=2^{-n}\#\{2^n\le x<2^{n+1}:T^i x\ne1
                              \text{ for all integers }0\le i\le An\}.
$$
Everything below uses [Flux](FLUX.md), [Concentration](CONCENTRATION.md) and [Octaves](OCTAVES.md), hence the proposed translated comparison [PR 248, Renewal (14)][renew]. The short proof of the power equivalence only needs two-sided constant bounds on unit record mass in one octave. The sharper tail statement uses the relative asymptotic.

## 1. Time bounds, including the linear endpoint

For each fixed $0<\beta\le1$,
$$
 \boxed{\quad
 e_n(A)\le \exp(-\Omega(n^\beta))
       \quad\Longleftrightarrow\quad
 \tau(x)=O((1+\log x)^{1/\beta})\text{ for every }x\ge1 .
 \quad}                                                           \tag{1}
$$
In the right side one constant works for **all** positive x and every time is finite. In particular a fixed positive exponent saving in the **number of launches** missing the $5n$ deadline is equivalent to a linear bound in the bit length for every launch. The worst-case constant need not be 5. There is also the equivalence
$$
  e_n(A)=O_B(n^{-B})\ \text{for every }B
  \quad\Longleftrightarrow\quad
  \tau(x)=O_\epsilon(x^\epsilon)\ \text{for every }\epsilon>0
                                      \text{ and all }x.         \tag{2}
$$
Both equivalences hold also for **successes only**, replacing the event by $An<\tau(x)<\infty$ and restricting the worst case to successful inputs. That version need not imply universal convergence. Compare [PR 248, Time][time] for a subpower equivalence through expansions of a different, balanced congruence sum. Here the observable is a single ordinary finite computation and the equivalence extends up to a logarithmic bound.

These are results about the number of trajectory steps. They do not lower-bound the circuit complexity of predicting them. We have not proved either side of (1) unconditionally.

## 2. What can cause a delay

Take $a/b=11/20,L=2$ in Flux. For the terminal values $\mathcal T=\mathcal B\cup\mathcal U$ put
$$
     V(m)=\frac1c\sum_{y\in\mathcal T:\ \tau(y)>m} H(y),
                  \qquad c=\log(2/\sqrt3).
$$
One may restrict this sum and the probabilities throughout to $\tau<\infty$. The definitions of $\mathcal T$ and H do not require knowing whether any other cycles exist. In particular $\mathcal B$ is defined by the **next** strict record landing at or below 2. Its members need not hit 1 for the first time on that particular record.

For $m\to\infty$ with $\sqrt n\le m\le C_0 n$, and any fixed $0<\epsilon<1$, let $P_n(m)=\Pr(\tau(X)>n/\mu+m)$ on the octave. For $c_\epsilon>0$ depending also on $C_0$, we have
$$
 \begin{split}
 P_n(m)&\le (1+o(1))V((1-\epsilon)m)
                                      +O_\epsilon(e^{-c_\epsilon m^2/n}),\\
 P_n(m)&\ge (1-o(1))V((1+\epsilon)m)
                                      -O_\epsilon(e^{-c_\epsilon m^2/n}). \tag{3}
 \end{split}
$$
The relative errors tend to zero uniformly in this range. For $m$ a fixed positive fraction of n the additive errors are exponentially small.

To prove it, use the last strict record above 2 at time J with state Y. All earlier states are above 2 by Flux (5), so $\tau(X)=J+\tau(Y)$ exactly, also for misses. Fix a small $\delta>0$ with $\delta C_0<1/2$ and $\delta/\mu<\epsilon/2$. Both the limiting mass and the actual probability of $\log_2 Y>\delta m$ are $O(\exp(-c_1 m))$ by Flux (3) and the first bound of Octaves (1). Nonunits have exponentially small total probability by Octaves §3 and zero limiting mass. For the remaining y the probability of each is $(1+o(1))H(y)/c$ with a single uniform error by Octaves (1). By Concentration (2) we may also remove the event $|J-(n-\log_2 Y)/\mu|>\epsilon m/2$ at the displayed additive cost. On what remains $J$ differs from $n/\mu$ by at most $\epsilon m$. This proves (3) without conditional concentration at an individual terminal.

For $m=(A-1/\mu)n$, (3) proves that an upper bound $e_n(A)\le C\exp(-c_2 n^\beta)$ is equivalent to some bound of the same form on $V(n)$, allowing different positive constants. Indeed one uses the lower inequality to bound V from above, taking the integer n just below the required argument divided by $(1+\epsilon)(A-1/\mu)$ and using monotonicity. The same argument works for decay faster than every inverse power.

## 3. Individual launches

If the worst-case bound in (1) holds, $\tau(y)>m$ implies $\log y\gg m^\beta$ for large m. Apply Flux (3) to get $V(m)\le C\exp(-c_3m^\beta)$. A bound by every positive power of y instead gives decay faster than any inverse polynomial since the exponent $1-h_2(11/20)$ in the size tail is strictly positive.

Conversely a unit terminal y with $\tau(y)>m$ gives $V(m)\gg1/y$. Thus decay to zero excludes failed unit terminals. In case (1), taking $m=\tau(y)-1$ for large finite times gives $\tau(y)\ll(1+\log y)^{1/\beta}$. For (2), bounding V by $O_B(m^{-B})$ gives $\tau(y)\ll_B y^{1/B}$. The same reasoning with the finite-time version of V treats successful unit terminals.

Every unit $x>2$ has a terminal $y\le x$ after $O(\log x)$ steps by Flux (5), and that terminal is still a unit. An input divisible by three reaches a unit at most $2x$ within $1+\log_2 x$ steps, by taking the first odd departure. Reaching 1 even earlier is harmless. This proves (1) and (2) including small x.

## 4. Exact scaling of intermediate rates

For $0<\beta<1$ use $-\log 0=\infty$. Then
$$
 \liminf_n\frac{-\log e_n(A)}{n^\beta}
       =(A-1/\mu)^\beta\liminf_m\frac{-\log V(m)}{m^\beta}.       \tag{4}
$$
In particular a finite positive rate measured at one linear deadline determines the rate at every other such deadline. The same identity holds on successes. For the proof, taking integer parts or sampling V along a positive arithmetic scaling changes the lower rate just by the scaling raised to $\beta$, by monotonicity and rounding down. Apply the upper bound of (3) for the lower rate bound. For a finite lower rate on V, pass to a realizing subsequence at the larger argument in the lower bound of (3). On that subsequence the exponentially small error is negligible compared with V. Let $\epsilon\downarrow0$. The case of infinite lower rate follows from the upper bound alone.

More generally $m=n^\alpha$ works for $1/2<\alpha<1$ with $\alpha\beta<2\alpha-1$, giving the same right-hand lower rate on V for $-\log P_n(n^\alpha)/n^{\alpha\beta}$ without the linear scale factor. The rounding argument now uses that consecutive values of $n^\alpha$ have ratio tending to one. At equality the Gaussian error can compete with the terminal tail. We do not infer (4) at $\beta=1$.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[time]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/signed/TIME.md
