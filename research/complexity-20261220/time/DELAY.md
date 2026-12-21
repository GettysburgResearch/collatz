# A sharp memory law for querying a later parity block

**PROPOSED.** Use $T(2z)=z,\ T(2z+1)=3z+2$. This application of [the digit matching theorem](MATCHING.md) concerns a query **chosen after** a summary of the input has been prepared. For the separate one-way bound at a fixed date with unknown high input see [ONEWAY](../prediction/ONEWAY.md).

## 1. Delayed departure bits

Let $X$ be uniform on the positive $n$-bit integers. Put $h=\lfloor n/2\rfloor$ and give the decoder for free
$$
               W=X\bmod 2^{n-h}.
$$
Equivalently, it receives the first $n-h$ departure parities. Let
$$
         D_j=T^{2n+j}X\bmod 2,\qquad 0\le j<h .
$$
Then
$$
                       H(D\mid W)=h-o(n).                          \tag{1}
$$
In particular $H(X\mid W,D)=o(n)$. These conclusions are for the same ordinary trajectory on both sides of an unobserved time gap. The side information may include the exact starting length as well.

More generally let $0<\alpha<1$, $h=\lfloor\alpha n\rfloor$, and use $t=\lfloor cn\rfloor$ in place of $2n$ with
$$
             1-\alpha\le c\le (1-\alpha)/\beta,\qquad
                      \beta=1-\tfrac12\log_2 3 .
$$
Then (1) still holds. Indeed the first $h$ departures of $T^t X$ are in bijection with its lowest $h$ digits. In [MATCHING §1](MATCHING.md#1-the-formula) take $I=[n-h,n)$ and $J=[0,h)$. Pair $j$ to $n-h+j$. All pairs satisfy $j+\lceil\beta t\rceil\le i\le j+t$ up to rounding. A common shift of at most two positions and deletion of the overhang handles the rounding. This gives (1). The upper end of the range is sharp at linear scale. For $c>(1-\alpha)/\beta$ still below $1/\beta$, output positions $j\ge n-\lceil\beta t\rceil$ have no neighbors.

For any $\xi>0$ there is a good set of probability at least $1-2^{-\Omega_\xi(n)}$ such that **for every** $W,D$ there are at most $2^{\xi n}$ good inputs with those values. To see this, use [MATCHING §5](MATCHING.md#5-getting-past-the-last-fresh-input-bit) with a sufficiently small constant tolerance depending on $\xi$. In [its deterministic bound](MATCHING.md#2-a-deterministic-counting-statement), dropping positions below the additive-error threshold and adjusting the matching for the count changes its size by at most $\xi n/2$. The $o(n)$ loss and summing over the $O(n)$ count choices absorb the rest.

## 2. How much information does prediction require?

Allow an encoder to see the entire $X$, to spend unlimited time and to send one fixed-length message. Afterward the receiver, knowing $W$, gets a uniformly random index $J_*$ in $[0,h)$ independent of everything else and must predict $D_{J_*}$. For any fixed mean error target $0\le e<1/2$, the optimal costs are
$$
\begin{array}{ll}
  (1-h_2(e))h+o(n) & \text{classical bits},\\
  \tfrac12(1-h_2(e))h+o(n) & \text{qubits with arbitrary prior entanglement}.
\end{array}                                                       \tag{2}
$$
Here $h_2$ is binary entropy. The message length includes all input-dependent memory beyond $W$. Random coins are allowed. Access to the input after the index arrives is excluded.

Let $R$ be the receiver's information before it learns the index. A $b$-bit classical message gives $I(D;R\mid W)\le b$, even with public coins. With $b$ qubits the bound is $2b$. The prior register is independent of $D$ given $W$ by no signalling. By the chain rule the extra mutual information is at most the difference between two conditional entropies of the message register, each in $[-b,b]$ by subadditivity and the entropy triangle inequality. These are standard quantum entropy inequalities, as in [Watrous, chapter 5](https://cs.uwaterloo.ca/~watrous/TQI/).

For each index $j$ let $e_j$ be its error. Measuring for that index only, and permitting the earlier bits $D_{<j}$ as extra side information, yields by data processing
$$
 H(D_j\mid R,W,D_{<j})\le h_2(e_j).
$$
Indeed the predicted bit and its error indicator determine the true bit. This argument uses a separate measurement for each inequality and makes no assumption that all answers are jointly readable. Summing, using concavity and (1), gives the lower bounds in (2).

For achievability cover the binary cube by Hamming balls of radius $\lfloor eh\rfloor$. A ball has volume $V=2^{h h_2(e)+o(h)}$ by binomial counting. Taking $\lceil (h+1)2^h/V\rceil$ random centers leaves expected uncovered count at most $2^h\exp(-(h+1))<1$. Send the index of a covering center and answer with its requested bit. This gives the upper bound in bits, even with a joint reconstruction of the entire block. [Bennett–Wiesner superdense coding](https://doi.org/10.1103/PhysRevLett.69.2881) sends two bits per qubit using shared entanglement. The codebook need not be efficiently accessible in this information model.

Thus $o(n)$ extra message bits or qubits leave no fixed prediction advantage at that random date. An individual prescribed date could behave differently.

### A stronger bound for whole-block reconstruction

If the aim is to output all $h$ bits with Hamming error at most $eh$, sending $\xi n$ fewer bits than the main term in (2) makes the success probability exponentially small. For a classical message, fix coins and $W$. Each reconstruction covers at most $V$ patterns and each such pattern has at most $2^{\xi n/3}$ good inputs by §1. Sum over the messages and $2^{n-h}$ side values and divide by $2^{n-1}$. Add the exponentially small bad set.

For a quantum message of dimension $d=2^b$, success in a joint reconstruction is at most $d^2$ times the best success with no message. For each fixed $W$ the post-message state $\rho$ on the message and prior register has fixed marginal $\sigma$ on the latter. In blocks by the message basis, positivity and Cauchy–Schwarz give
$$
        \rho\le d\,\mathrm{diag}(\rho_{11},\ldots,\rho_{dd})
                     \le d I_d\otimes\sigma.
$$
For the first inequality bound a quadratic form by the square of the sum of the square roots of the diagonal contributions. Thus each success operator is bounded in expectation by $d^2$ times its expectation on $(I_d/d)\otimes\sigma$, which is available without a message. The same counting proves exponential failure below the entangled rate by any linear amount. This argument concerns a single measurement reconstructing a word.

## 3. Many first-step descent tests on a tape

In chronological order output the $n$ bits
$$
                  [T^{j+1}X<T^j X],\qquad 0\le j<n.
$$
These are complements of the departure parities for positive integers. Even allowing up to $n/100$ wrong bits in the whole output, a successful computation on the [one-head tape of TRANSPORT](TRANSPORT.md) has
$$
                \text{time}\cdot S=\Omega(n^2)
$$
except with exponentially small probability. Here $S\ge1$ measures the bits carried with the head. The input distribution can be uniform on positive $n$-bit numbers **or** uniform on any sets $\mathcal S_n$ from [TRANSPORT §3](TRANSPORT.md#3-the-hard-distribution-may-consist-entirely-of-exceptional-trajectories), with the latter padded to $n$ bits. This allows strict growth through $n$ and the absence of every smaller positive ancestor through that date under [TAIL's count](../growth/TAIL.md).

Take $t=\lfloor n/2\rfloor$, $r=\lfloor n/8\rfloor$, $I=[r,2r)$ and look at dates $[t,t+r)$. Put $E=\lceil n/1000\rceil$. For uniform inputs the typical-count estimate makes $L=t-\lfloor\lambda Q_t\rfloor<r$ and the affine error at time $t$ at most $2^E$ apart from an exponentially small set. Here $\lambda=\log_2 3$.

For $\mathcal S_n$, except with exponentially small probability, $X\ge 2^{n/2}$ and
$$
                   |\lambda Q_t-t|\le n/3000 .
$$
Indeed growth gives $\lambda Q_n\ge n-o(1)$ on such large starts by the multiplicative correction bound. At fixed two half-counts the parity bijection and binomial counting bound the exponent by the weighted average of their binary entropies. In the limiting proportions, under a total density at least $1/\lambda$, the unique maximizer has both densities equal to $1/\lambda$, by strict concavity and decrease of entropy above $1/2$. The stated deviation therefore loses a fixed positive amount by compactness. The $O(n^2)$ choices of counts are harmless against the lower count $2^{Hn-o(n)}$ with $H=h_2(1/\lambda)>0.949$. Now $L<r$ and the affine error is at most $2^{\lambda Q_t-t}X(\exp(t/(3X))-1)\le2^E$.

In both cases the graph for $[E,r)$ observed positions has a matching $j\mapsto r+j$. Thus given $X_{I^c}$ and a true block of $r$ departure bits, [MATCHING (2)](MATCHING.md#2-a-deterministic-counting-statement) gives at most $2^{E+o(n)}$ good inputs, summing over counts. The block determines the low $r$ output digits exactly before we discard $E$ positions. For any proposed block, the allowed errors give at most $2^{r h_2(1/10)}$ choices of true block for large $n$, since $n/100<r/10$.

There are $\Omega(n)$ physical tape cuts separating $I$ and the output block even when either order is reversed. Their positions, in units of $n$ and up to rounding, are $[1/8,1/4)$ or $[3/4,7/8)$ on the input, and $[1/2,5/8)$ or $[3/8,1/2)$ on the output. At any such cut having fewer than $n/(200S)$ crossings, the number of good successful inputs for fixed coins is at most
$$
        2^{n-r+n/200+r h_2(1/10)+E+o(n)} < 2^{.942 n}
$$
for large $n$, by the same reconstruction from crossing records as in [TRANSPORT §2](TRANSPORT.md#2-counting-successful-computations). Both distributions have more than $2^{.948 n}$ possible inputs for large $n$. A union bound over the cuts proves the claim. This task asks for a whole list of individual one-step tests. It does not directly test eventual descent from the original launch.

## 4. Finite checks

[check_delay.py](check_delay.py) enumerates actual delayed words, conditional entropies and the best no-message random-index accuracy at small lengths. It checks a small classical random-access code optimization exhaustively. The code uses no approximation to the quantum model and makes no finite-size extrapolation.
