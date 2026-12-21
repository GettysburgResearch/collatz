# An arithmetic change of digits makes the whole landing predictable through holes

**PROPOSED, source-qualified.** Sections 1–4 need just the mixed-family joining estimate of [PR 222 (1)][M]. Neither a density law nor invariance of the observed table is needed. The result applies simultaneously to the full odd landing, the exact count, and **any** function of these two data. In the same binary octave, an invertible change of digits lets us recover this pair with probability tending to one after erasing $o(d^{1/4})$ random digits. In the original digits even a threshold of the count has no asymptotic prediction advantage through a diverging number of random holes, using [TRANSITION](TRANSITION.md). The distinction is important for complexity criteria for Collatz.

## 1. The coordinates

Take $n=2d,\ N=4^d$ and m uniform on $[N,2N)$, as in [SHIFTS](SHIFTS.md). With the shortcut T, odd return S and odd part o of [TRANSITION §1](TRANSITION.md), put
$$
     U(m)=(Y_d(m),Q_n(m/3^d)),\qquad Y_d(m)=S^d(o(m)/3^d).
$$
Here $Q_n$ counts odd departures within n shortcut steps and $Y_d$ is the odd integer after exactly d odd departures, even if this is later than date n. Keep the nominal depth d even if the denominator cancels.

On the octave use cyclic shifts of $m-N$ modulo N, written $\oplus$. Define
$$
          b_j=4^j3^{d-j},\quad 0\le j<d,\qquad
          m=N+\left(\sum_{j=0}^{d-1} X_j b_j\bmod N\right).       \tag{1}
$$
Here $X_j$ are independent uniform digits in $\{0,1,2,3\}$. This gives exactly the original uniform law by triangularity, since the 2-orders of the weights are $2j$. Conversion requires only modular arithmetic. No orbit information is used.

**Theorem.** With an absolute implied constant, for every $|a|\le3$,
$$
      \Pr\big[U(m\oplus a b_j)\ne U(m)\big]
              \ll \frac{d^{1/4}}{\sqrt{d-j}}.                     \tag{2}
$$
In fact for integer $a$ with $|a|\le2^A,\ A\ge0$ one can replace $d^{1/4}$ in (2) by $d^{1/4}+\sqrt A$. This controls the average over m for **each** displacement separately.

Consequences for all tables $G=G(U)$ with values of norm at most one in a Hilbert space are as follows.

* In the product coordinates (1) the mean Fourier degree, weighted by unnormalized squared coefficient norms, is $O(d^{3/4})$.
* A single list of $\exp(o(d))$ ordinary cyclic frequencies recovers every such G on the original octave to $o(1)$ mean squared error.
* After hiding a uniform sample of $k=o(d^{1/4})$ digits in (1), even the pair U itself can be recovered with error $o(1)$ using no further probes.

We prove the consequences in §§3–4, with a spatial bound for the cyclic frequencies.

## 2. An adaptive date for comparing two slopes

We recall the particular source input. From a common Haar binary variable v start the two arms
$$
                    v,\qquad 3^e v+c,
$$
with initial grades $0,e$, where $e\ge0$ and c is any integer. After L shortcuts the probability of failure to have both the same state and the same grade, including the initial grades, is
$$
                     O((1+e+\log(2+|c|))/\sqrt L) .              \tag{3}
$$
This is the two-arm, center-zero case of [the mixed-family estimate][M]. In its weight bound, both the initial grade spread and log weight are $O(1+e+\log(2+|c|))$. A counted equality is an event on the first L input bits. Indeed at equal grades both affine slopes in the unread variable coincide and the remaining difference depends only on the two prefixes. A rational starting v uniform through these L binary digits therefore works as well. One can shift an integer representative of v by a sufficiently large multiple of $2^L$ to avoid any issue of sign.

By symmetry of the cyclic law take $a\ge1$. Write $r=d-j$. We may first compare the ordinary sum $m'=m+a b_j$ with m. This costs at most $\min(1,a(3/4)^r)$ for wrapping, which is $O((1+\sqrt A)/\sqrt r)$ by considering $A\ge r\log_2(4/3)/2$ and its complement. The two rational inputs differ by $a4^j/3^j$. Their parity histories through date $2j$ agree. Let Q be the common count then. For each arm the parity word is exactly fair through n because the input is uniform modulo $2^n$ and the parity map is triangular. In particular Q has law $\mathrm{Bin}(2j,1/2)$.

Use the extra length and date
$$
             H=\left\lceil2000(|Q-j|+A+\log(2+n))\right\rceil,
             \qquad t=2j+H.
$$
Drop $H>r/8$ at cost $O((d^{1/4}+\sqrt A)/\sqrt r)$ by applying Markov to $\sqrt H$. Each arm's increment through the next H dates, conditional on the low $2j$ bits, has law $\mathrm{Bin}(H,1/2)$. Except at cost $O(n^{-2})$ both increments are within $0.03H$ of $H/2$ by Hoeffding. Thus their grades $g_1,g_2$ at t satisfy
$$
            j\le g_i\le j+2H,\qquad
            a3^{g_i-j}2^{-H}\le1.                                \tag{4}
$$
In addition the conditional expectation of $|g_1-g_2|$ given the low $2j$ bits, before restricting the increments, is at most $\sqrt H$ by the two marginal variances.

Write $I_k$ for the affine intercept after k dates, so the state starting at x is $3^{Q_k}2^{-k}x+I_k$. On a fair parity tape,
$$
       \mathbb E\sqrt{I_{k+1}}\le
          \frac{1+\sqrt3}{2\sqrt2}\,\mathbb E\sqrt{I_k}+1 .
$$
As $I_0=0$, one may require both intercepts at t to be at most $n^{10}$ at cost $O(n^{-4})$, summing the Markov estimates over possible t. Only prefix conditions have been imposed through t.

Order the states at t by their grades $g\le g+e$. The higher-grade state is $3^e$ times the other plus
$$
            c=\pm a3^{g+e-j}2^{-H}+ I_t^{\rm high}
                                      -3^e I_t^{\rm low}.         \tag{5}
$$
The number c is integral because it is a binary integer and $2^t c$ is integral by $g+e\ge j$. It is prefix data with $\log(2+|c|)=O(e+\log(2+n))$ by (4). Given this prefix the lower-grade state is uniform on its next $n-t$ binary digits, as its slope in the unread input is the odd unit $3^{g-d}$.

Apply (3) with $L=\lfloor r/2\rfloor$. We have $t+L\le n$ and $g+e+L<d$, so a counted merger by then preserves **both** the exact final count and the exact odd landing. In particular neither arm could have passed its d-th odd departure before that merger. The expected loss in (3) over the retained prefixes is at most a constant times
$$
          \frac{\mathbb E\sqrt H+\log(2+n)}{\sqrt r}
                       \ll \frac{d^{1/4}+\sqrt A}{\sqrt r}.
$$
This proves the theorem, using the trivial bound for small r. Adapting H to the incoming count avoids a square root of a logarithmic loss from a uniform tail cutoff.

[M]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md

## 3. Product degree and erasures

In the coordinates (1) let $X^{(j)}$ denote resampling just digit j. The new m differs by $a b_j$ cyclically with $-3\le a\le3$. Even though a depends on X, a union bound over the six nonzero values in (2) bounds the chance of changing U by $O(d^{1/4}/\sqrt{d-j})$. The total over j is $O(d^{3/4})$. Equivalently, for G as in §1 let $G_B$ be its orthogonal product component on exactly the coordinates B, meaning the projection onto mean-zero factors there and constants elsewhere. We get
$$
       \sum_B |B|\,\mathbb E\|G_B\|^2
            =\frac12\sum_j\mathbb E\|G(X)-G(X^{(j)})\|^2
            \ll d^{3/4}.                                         \tag{6}
$$
The equality follows by orthogonality after averaging the j-th digit. Keeping only degrees $\le D$ therefore costs $O(d^{3/4}/D)$ in mean squared error.

Fill the k erased digits independently at random. Resample one at a time in a random order, observing that the full vector just before each step is uniform conditional on the order. By union bound the probability of changing the exact output pair is $O(k d^{-1/4})$. Thus one may predict by evaluating the pair once on any **random uniform completion**. Choosing the most likely pair given the revealed digits does at least as well in mean success. In particular this is an information bound, with no assertion of a short worst-case run time.

A related simultaneous statement is that every filling of the k holes gives the same output pair except with probability $O(4^k k d^{-1/4})$ over the holes and revealed data. Indeed if two possible outputs differ, some random filling changes the current output with probability at least $4^{-k}$. This proves simultaneous agreement for $k\le (1/4-\epsilon)\log_4 d$. These bounds apply to any finite test run after the landing, irrespective of its horizon.

## 4. A common list of ordinary cyclic frequencies

Use probability normalization for the Fourier transform on $m-N\bmod N$. Put $\nu(k)=\|\widehat G(k)\|^2$ and let $\|x\|_{\mathbb R/\mathbb Z}$ denote distance to the nearest integer. As $b_j/N=(3/4)^{d-j}$, Parseval and (2) give
$$
    \sum_{k\bmod N}\sum_{r=1}^d
            \|k(3/4)^r\|_{\mathbb R/\mathbb Z}^2 \,\nu(k)
                          \ll d^{3/4}.                            \tag{7}
$$
Take representatives $0\le k<N$, put $a_r$ equal to the nearest integer to $k(3/4)^r$ with a fixed rule on ties and $e_r=3a_{r-1}-4a_r$. Each $e_r$ is an integer of magnitude at most three. If nonzero it forces one of the two consecutive distances to be at least $1/7$. Thus
$$
    \sum_k \#\{r:e_r\ne0\}\,\nu(k)\ll d^{3/4},\qquad
    3^d k\equiv\sum_{r=1}^d 3^{d-r}4^{r-1}e_r\pmod {4^d}.         \tag{8}
$$
The congruence follows by telescoping. The entire vector e determines k. Consequently the list obtained by enumerating all e with at most D nonzero entries in $\{-3,\ldots,3\}$ and using (8) has size at most
$$
                  \sum_{s\le D}6^s\binom ds
$$
and omits at most $O(d^{3/4}/D)$ energy. Taking $D=\lceil d^{7/8}\rceil$ gives the claimed subexponential size. The same list works for every allowed G. It also gives a complex matrix approximation to $G(N+((x+y)\bmod N))$ for scalar G with rank at most the list size and mean squared entrywise error of that order, since each retained character gives one outer product.

There is a stronger spatial restriction. For all integers $A\ge1$ and $1\le r\le d$,
$$
   \sum_{\|k(3/4)^r\|_{\mathbb R/\mathbb Z}\ge2^{-A}}
               \nu(k)\ll(d^{1/4}+\sqrt A)/\sqrt r.                \tag{9}
$$
Average the squared translation differences over $1\le a\le2^A$ for $j=d-r$ and use §1. On the indicated frequency set the average of the corresponding unit complex phases has absolute value at most $1/2$ by the geometric sum formula, so the averaged squared differences bound that energy from above. For instance throughout the bulk $r\gg d$, taking $A=\lceil\sqrt d\rceil$ loses just $O(d^{-1/4})$ energy at each prescribed r even at this exponentially small phase tolerance.

## 5. A separation with the very same count threshold

Assume additionally [TRANSITION (1)](TRANSITION.md) for $W=1_{\{Q_n\ge d\}}$. Its mean tends to $1/2$ and its nonconstant spectral measure in the **native** binary digits has no limiting atom at normalized degree zero. Pair those digits into the d usual base-four digits and hide k uniformly random pairs. For any $k\to\infty$ the success probability of predicting W given all other pairs and $o(k)$ expected probes to hidden pairs is at most $1/2+o(1)$.

For completeness, truncate at a deterministic $o(k)$ depth by Markov's inequality with vanishing extra error. Conditional on the holes and outside digits the prediction sign has binary degree at most twice that depth in the missing bits by its decision tree. For each Walsh support of size at least $\epsilon n$, at least $\epsilon d$ native pairs meet it. The hypergeometric law then puts at least $\epsilon k/2$ such pairs among the holes with probability tending uniformly to one. By orthogonality over the outside digits, the expected squared norm of the centered projection onto the available degrees in the holes tends to zero, first ignoring supports below $\epsilon n$, then sending $\epsilon$ to zero. Cauchy–Schwarz gives the claim, as in [SUMMARY §5](../landing/SUMMARY.md).

Hence for $1\ll k\ll d^{1/4}$, the very same function of the very same numerator law admits prediction with error $o(1)$ in the new digits without further probes, while success stays at chance in the native digits with $o(k)$ further probes. This includes a nonconstant target independently of whether Collatz holds. Supplying the new digits is an input model choice and may require reading the original word. Neither the separation nor the small list for a full octave justifies restriction to the exponentially sparse integer slice $3^d\mid m$.

## 6. Finite check

Run `python3 -B check_recoding.py --depth 7`. This enumerates the digit bijection, cyclic frequency code and its inverse congruence, the product degree identity for two indicators, and one- and two-hole resampling of the full pair U. At $d=7$ the two empirical failure rates are $0.632054$ and $0.821790$. The asymptotic argument has large implicit constants and gives no claim of low error at these depths.
