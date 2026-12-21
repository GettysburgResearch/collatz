# Sparse bit probes of a single orbit

**Proposed.** This is a finite constraint on the digits of any escape. It concerns one deterministic list of states with a uniformly sampled date. It requires neither averaging over launches nor convergence of any orbit. Its inputs are the elementary distinct-visit estimate in [Gap §2](../../signed/GAP.md) and the fixed two-logarithm bound in [Order §3](../../time/ORDER.md). We include the argument for the visit estimate below.

Write $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$, and let $Sx=(3x+1)/2^{v_2(3x+1)}$ on odd positive integers. Set $x_i=S^i x$. Write $\gamma=\log_2 3$, $\rho=1/\gamma$, $h=h_2(\rho)=0.949955\ldots$, with $h_2$ the binary entropy in bits.

## 1. The obstruction

Let $N=2^n$ and suppose $x_0,\ldots,x_{N-1}$ are distinct. Form one row for each $0\le i<N$ by concatenating

* the n bits of i, including leading zeros,
* the bits at positions $\lfloor un\rfloor+1$ through $\lfloor vn\rfloor$ **after the leading one** of $x_i$, padding on the right with zeros.

Here $0<u<v<1/h$ are fixed. In particular $u=.01$, $v=1.03$ gives more than $2n$ bits in a row.

**Theorem.** There is $c>0$ depending only on $u,v$ such that, for all sufficiently large n, under the uniform distribution on the N rows,

1. Every assignment to any $s\le cn$ distinct positions has probability
   $$
                        2^{-s}(1+O(2^{-cn})).
   $$
2. Every quantum algorithm reading at most $cn$ bits by oracle queries has acceptance probability within $O(2^{-cn})$ of its acceptance probability on independent fair bits. This includes arbitrary adaptive classical algorithms with the same query bound. The algorithm may depend on the whole list.

Thus no escaping orbit can omit even one such sparse pattern on infinitely many blocks, allowing the pattern and positions to change each time. In particular a rule using $cn-1$ other positions to predict a specified middle bit has success at most $1/2+O(2^{-cn})$ on those dates. The prediction statement uses no external copy of the date. Each date bit read counts as a query. There is no restriction on the sizes of the integers or on their rate of growth.

A useful more general hypothesis in place of distinctness is
$$
   \#\{0\le i<N:x_i<N^A\}\ll N^{1-a}
                 \qquad (A>v,\ a>0).                         \tag{1}
$$
Now c can also depend on $A,a$. To apply this version on a block starting at any odd return, reset the date counter at its start.

**Why the positions can extend past n.** On a distinct shortcut segment the number of visits at or below Y is $O(Y^h)$, uniformly in its length. To see this at $Y=2^r$, drop the last r dates and follow all other visits for exactly r steps. If $q=Q_r(z)$ counts odd departures then
$$
               T^r z\le 3^q+(3/2)^q-1\le 2\cdot 3^q.
$$
The additive part is largest with the odd additions last. For $q\le \rho r-2$ this puts the destination below $2^{r-1}$, and the destinations are distinct. All other starting values in $[1,2^r]$ number $O(2^{hr})$ by counting binary words with more than $\rho r-2$ ones. Indeed any length-r parity word occurs on one residue modulo $2^r$ since adding $2^j$ keeps the first j departures and changes the next state by an odd integer $3^{Q_j}$. Sum the bound down the dyadic scales, including the dropped dates. Between the first and last of N distinct odd returns the shortcut states are distinct as well, since two equal even states have the same next odd state and cannot repeat within the same halving run. This proves (1) by taking $v<A<1/h$.

## 2. Smooth oscillation along the dates

Put $e(t)=\exp(2\pi\mathrm i t)$ and
$$
        B_i=x_i/2^{\lfloor\log_2 x_i\rfloor}=2^{\{\log_2 x_i\}}.
$$
Under (1), for any $0<b<C<A$ we claim that for some $\sigma>0$,
$$
   \sup_{\xi\in\mathbb R,\ N^b\le |H|\le N^C}
   \left|\frac1N\sum_{i<N} e(\xi i+H B_i)\right|\ll N^{-\sigma}.
                                                               \tag{2}
$$
It matters that the frequencies here can be much larger than the number of dates used in one local sum. Low-frequency equidistribution of the logarithm alone would give no such conclusion.

By [the fixed logarithm estimate](../../time/ORDER.md#3-why-logarithmic-precision-eventually-passes), $\|q\gamma\|_{\mathbb R/\mathbb Z}\gg q^{-D}$ for some fixed $D\ge1$. Divide the dates into intervals of length $J=\lfloor N^\eta\rfloor$, with
$$
        0<\eta<\min(1/2,a,A-C,A/(D+1)).
$$
Discard the short remainder and all intervals containing a date with $x_i<N^A$. This loses $O(J/N+JN^{-a})$ of the dates. Starting a retained interval with phase $\theta$, the successive logarithms modulo one differ from $\theta+j\gamma$ by at most $O(JN^{-A})$ on the circle, since
$$
    \log_2 x_{i+1}=\log_2 x_i+\gamma-v_2(3x_i+1)
                                     +\log_2(1+1/(3x_i)).
$$
By the separation bound at most one ideal phase is within this error of the cut at zero. On this interval replacing $B_i$ by $2^{\{\theta+j\gamma\}}$ therefore costs $O(1/J+N^C JN^{-A})$ in the normalized sum.

Choose $\kappa>0$ with $\kappa(D+1)<\eta/2$ and $\kappa D<b/2$. By pigeonholing consecutive multiples modulo one, take $1\le q\le N^\kappa$ with $\delta=\|q\gamma\|\ll N^{-\kappa}$ and put $L=1/\delta$. Thus
$$
      N^\kappa\ll L\ll N^{\kappa D},\qquad qL=o(J),\qquad L<|H|.
$$
Split each interval along residue classes modulo q and then wherever the phase wraps. There are $O(J/L+q)$ pieces, each of length at most $L+1$. On a piece, using a local integer variable t starting at zero, the phase up to an additive constant is
$$
          F(t)=\xi q t + H 2^{\alpha\pm t/L},
            \qquad 0\le\alpha\pm t/L<1 .
$$

Here are details of the differencing bound, so the relevant uniformity in H is explicit. Take a fixed integer $d>\max(2,4C/\kappa)$ and
$$
       R=\left\lfloor L (L^{1/2}/|H|)^{1/d}\right\rfloor .
$$
Then $L^{1/2}\le R=o(L)$. Writing $\Delta_r F(t)=F(t+r)-F(t)$, repeated Cauchy gives
$$
 \left(\frac{|\sum e(F(t))|}{L}\right)^{2^d}
 \ll_d \frac1R+\frac1{R^d}\sum_{1\le r_1,\ldots,r_d\le R}
      \frac1L\left|\sum e(\Delta_{r_1}\cdots\Delta_{r_d} F(t))\right| .
                                                               \tag{3}
$$
Each inner sum is over the intersection where all shifts stay on the piece. For one step extend the sequence by zero, write R times its sum as the sum of sliding R-term sums, apply Cauchy over $O(L)$ possible positions and expand the square. The diagonal costs $O(1/R)$ in the normalized bound. Iterate, using convexity for the averages of absolute values.

The fraction with any $r_j<R L^{-1/(4d)}$ is $O_d(L^{-1/(4d)})$. In every other term the linear twist vanishes and the exponential term is multiplied by $\prod_j(2^{\pm r_j/L}-1)$. The resulting absolute amplitude is between constant multiples of $L^{1/4}$ and $L^{1/2}$, using $|H|(R/L)^d\asymp L^{1/2}$. The successive increments of the resulting phase G are monotone, of constant sign and absolute size between $\gg L^{-3/4}$ and $\ll L^{-1/2}$. The inner sum is $O(L^{3/4})$. Indeed write each term as
$$
          \frac{e(G(t+1))-e(G(t))}{e(G(t+1)-G(t))-1}
$$
and sum by parts, omitting the last term if necessary. The reciprocal denominators have supremum and total variation $O(L^{3/4})$ by integrating the derivative bound $O(|s|^{-2})$ for $1/(e(s)-1)$ away from zero.

This gives $O_d(L^{1-\sigma_0})$ per piece for some $\sigma_0>0$. Summing the pieces and including all earlier losses gives (2). The proof permits any fixed degree polynomial in i in place of $\xi i$ by increasing d beyond that degree.

## 3. Fourier cost of a sparse set of bits

Write $w$ for a Walsh sign on m bits, the product of $(-1)^{\text{bit}}$ on a chosen set of s positions. Identify the bits with the integer $0\le y<2^m$ and use the normalized discrete Fourier transform. For an absolute K,
$$
                  \|\widehat w\|_1
      \le \left[K\left(1+\frac{m}{s+1}\right)\right]^{s+1}.        \tag{4}
$$
In fact if $a_r$ indicates the chosen positions from the most significant end, the coefficient at k is
$$
            \prod_{r=1}^m\frac{1+(-1)^{a_r}e(-k/2^r)}2 .
$$
Sum its absolute value by revealing the bits of k from the least significant end. At a marked position the sum of the two new factors in absolute value is at most $\sqrt2$. At a run of j unmarked positions after r bits have been revealed, let $x=(k\bmod 2^r)/2^r$. Summing the absolute product for that run over all new choices costs
$$
       \sum_{l=0}^{2^j-1}
       \frac{|\sin\pi x|}{2^j|\sin(\pi(x+l)/2^j)|}\ll j+1 .
$$
The removable quotient has value one. This is the geometric sum formula and the harmonic bound from each end, with the two end terms bounded by one. These bounds are uniform in earlier choices and so multiply. Apply arithmetic-geometric mean to the at most $s+1$ gaps, allowing empty gaps. This proves (4). In particular for $m=O(n)$ and $s\le c_0 n$, the cost is at most $2^{\epsilon n}$ for any prescribed $\epsilon>0$ by taking $c_0$ small enough and n large.

## 4. From oscillation to query bounds

Put $p=\lfloor un\rfloor$, $l=\lfloor vn\rfloor$, $m=l-p$. The visible integer is $\lfloor 2^l B_i\rfloor\bmod 2^m$. Take (2) with $b=u/2$ and $v<C<A$, and take $0<\tau<(C-v)/3$. For a nonempty mask on the visible integer use the periodic step function $W(t)=w(\lfloor 2^m\{t\}\rfloor)$ evaluated at $2^p B_i$. It has mean zero. The kth continuous Fourier coefficient equals $\widehat w(k\bmod 2^m)$ times $\int_0^1 e(-ks/2^m)\,ds$. Thus through frequency $M=\lceil 2^m N^{2\tau}\rceil$ its absolute coefficient sum is $O(n)\|\widehat w\|_1$, by summing the $O(\min(1,2^m/|k|))$ factors in each residue.

Convolve W with the Fejér kernel
$$
                  K_M(t)=M^{-1}\left|\sum_{0\le j<M}e(jt)\right|^2 .
$$
It has integral one, degree $M-1$ and multipliers in $[0,1]$. Except where $\|2^l B_i\|\le N^{-\tau}$, the change in W is $O(N^{-\tau})$, by integrating $K_M(t)\ll1/(M\|t\|^2)$ outside distance $2^{-m}N^{-\tau}$. The exceptional fraction is $O(N^{-\tau}+N^{-\sigma})$. Indeed take $R'=\lfloor N^\tau/4\rfloor$. On the exceptional set $K_{R'}(2^l B_i)\gg R'$, and its average is $1+O(R'N^{-\sigma})$ by (2).

For the smoothed W every nonzero frequency $k2^p$ is in the range of (2). The error from smoothing is unchanged in absolute bound when multiplying by any sign of the date. Expand that sign by (4) as well. We obtain for some $\sigma_1,c_1>0$, uniformly over every nonempty Walsh mask on the **whole row** of weight at most $c_1 n$,
$$
                            |\mathbb E w_{\rm row}|\ll 2^{-\sigma_1 n}.     \tag{5}
$$
A mask on the date alone has mean exactly zero. For the others take the two costs in (4) below $N^{\sigma/4}$ apiece and absorb the factor $O(n)$.

Expanding an assignment indicator gives the first conclusion of §1 after reducing c. For the second, the acceptance probability on a Boolean input is a polynomial of degree at most twice the query count. In the usual bit oracle model each query mixes old amplitudes by coefficients $b_j$ and $1-b_j$ at address j, other gates are input independent, and squaring gives this bound. Intermediate measurements can equivalently be recorded coherently, or one can sum the squared unnormalized amplitudes over histories. Multilinearizing on the cube gives a Walsh expansion of the same degree. Each coefficient has modulus at most one. For the row length $D_n=n+m=O(n)$ choose c so small that
$$
    2c<c_1,\qquad
     \sum_{s\le 2cn}\binom{D_n}s\le 2^{\sigma_1 n/2}
$$
for large n. Only the constant coefficient survives independent fair sampling, and (5) bounds the difference. Decrease c once more if needed. The same proof works for any bounded low-degree polynomial test, with the bound multiplied by its supremum norm on the cube.

### 4.1. Predicting a digit when almost all date bits are free

For any nonempty Walsh sign f of at most $c_2 n$ visible bits, consider $f(i)$ as a Boolean sign on the n **date** bits. For some $c_2>0$, (5) and the same binomial sum imply
$$
           \sum_{|S|\le c_2 n}|\widetilde f(S)|^2\ll 2^{-c_2 n},
$$
where the tilde denotes the normalized Walsh transform in i. Indeed each coefficient on the left is (5) with the date mask S adjoined.

Suppose each date bit is independently erased with probability $\eta$, and the surviving bits and all erasure locations are given **freely**. Even an unrestricted estimator of f from this information has success probability at most
$$
                  \tfrac12+O(2^{-c_2 n/2}+e^{-\eta c_2 n/2}).
$$
Conditional expectation onto the surviving coordinates retains just the Walsh terms supported there. Averaged over erasures, its squared norm is $\sum_S(1-\eta)^{|S|}|\widetilde f(S)|^2$. Cauchy gives the claimed bound. In particular erasing each date bit with probability one percent suffices for exponentially small prediction advantage. By Fourier inversion and summing over masks, for any fixed $\eta>0$ the entire joint law of the erased-date observation and any prescribed $c_\eta n$ visible bits differs in total variation by $2^{-\Omega_\eta(n)}$ from the same observation paired with fresh fair bits, for $c_\eta>0$ small enough. Indeed condition on the observation, bound the distance by half the sum of the absolute conditional means of the nonempty masks, then take expectations.

There is also a circuit lower bound when **all** date bits are given. Any Boolean sign g on dates with $|\mathbb E fg|\ge\epsilon>0$ must have $\Omega_\epsilon(1)$ squared Walsh mass above degree $c_2 n$ by Cauchy. Its average sensitivity is therefore
$$
     \sum_{j=1}^n\Pr(g(i)\ne g(i\mathbin{\mathrm{xor}}2^{j-1}))
                 =\sum_S |S|\,|\widetilde g(S)|^2=\Omega_\epsilon(n),
$$
where the equality follows by expanding the squared sign differences. Applying [Boppana's bounded-depth sensitivity bound](https://www.sciencedirect.com/science/article/pii/S0020019097001312) as in [Carries §3](../../programs/CARRIES.md#3-consequences-on-uniform-ordinary-inputs), a depth-$d$ circuit of unbounded fan-in AND and OR gates with input negations, for fixed $d\ge2$, requires size
$$
                         \exp(\Omega_{d,\epsilon}(n^{1/(d-1)})).
$$
The date indexes odd returns on a single prescribed block. This input differs from the varying launch in Carries. These bounds concern an individual middle digit or the specified XOR of them. They give no such bound on the sequence of halving counts between odd returns.

### 4.2. An unconditional family and a limitation

The result covers the explicit block $x_0=2^N-1$, where
$$
                      x_i=2^{N-i}3^i-1\qquad(0\le i<N).
$$
These are strictly increasing odd states, and $3x_i+1=2x_{i+1}$ for $i<N-1$. For any fixed $v$ the whole block lies above $N^{v+1}$ when n is large. Thus **every fixed** $0<u<v$ is available on this family by (1). Outside the first $O_v(n)$ dates, all the visible bits are just those in the same positions of $3^i$. Indeed after removing the final $N-i$ ones the upper integer is $3^i-1$, which differs from the odd $3^i$ only in its last bit. The conclusions of §§1 and 4.1 therefore apply also to the corresponding digits of $3^i$, since changing $O_v(n)/2^n$ of the rows preserves the bounds after reducing constants.

This example explains why the circuit lower bound is compatible with very simple parity. Every odd return in this block except possibly the last uses exactly one shortcut step. A low-complexity rule for the parities alone would not imply a low-complexity rule for individual state digits indexed by the binary date.

## 5. Digit frequencies on individual states

Fix any nonempty binary pattern of length d and $\epsilon>0$. Off $O(2^{-c' n})$ of the dates, its frequency among overlapping starts in the visible word is within $\epsilon$ of $2^{-d}$. This holds simultaneously for all its subintervals of length at least $\epsilon n$. Here $c'>0$ may depend on the fixed parameters.

Indeed split starts into residue classes modulo d to make the blocks disjoint in each class. In a class of size $M\gg n$, write Z for the number of occurrences. For $k=\lfloor\eta n\rfloor$ with $d\eta<c$, the expected fraction of k-subsets on which all k blocks match is $2^{-dk}(1+O(2^{-cn}))$ by §1. If $Z/M>2^{-d}+\epsilon$, that fraction is at least $(2^{-d}+\epsilon/2)^k$ by sampling without replacement, taking $k/M<\epsilon/2$. The same argument for nonmatches handles the other tail, since the relative assignment bound also holds for arbitrary unions on the same positions. Sum over the classes and $O(n^2)$ intervals.

For example, suppose the odd returns on an escape satisfy
$$
                  x_j=j^{D+o(1)}\qquad(0<D<\infty).             \tag{6}
$$
Take dates $N\le j<2N$, $A<D$ and $0<u<v<A$. Then (1) holds after resetting the date counter. By taking u small and v close to D, the omitted ends contribute arbitrarily little to any fixed pattern frequency in the **entire** binary expansion. Thus for each fixed pattern and tolerance there are at most $O(N^{1-c'})$ exceptions in this octave. In particular (6) with any persistent distortion of fixed binary block frequencies is excluded.

### 5.1. Trit observations on the shortcut clock

A parallel statement holds for the trits of the actual integers, with a change of clock. On $N=2^n$ distinct consecutive **shortcut** states $y_i=T^i y_0$, use the binary date i and the ternary digits at positions $\lfloor un\rfloor+1$ through $\lfloor vn\rfloor$ after the leading ternary digit. Assume $0<u<v<1/(h\gamma)$. For an assignment to s date bits and t trits with $s+t\le cn$ its probability is
$$
                          2^{-s}3^{-t}(1+O(2^{-cn})).
$$
In particular the pattern-frequency bound of §5 holds with $3^{-d}$ in place of $2^{-d}$.

Here are the changes in the proof. Choose $v\gamma<A<1/h$ in (1). With $e_i=y_i\bmod2$,
$$
    \log_3 y_{i+1}=\log_3 y_i-\rho+e_i+
                    \log_3(1+e_i/(3y_i)).
$$
The rotation is now $-\rho$ at every step. It has the same finite-power separation by clearing the logarithmic denominator. In §2 replace the mantissa by $3^{\{\log_3 y_i\}}$, and the base of the exponential curve on each piece by three. Its difference multipliers satisfy $|3^{\pm r/L}-1|\asymp r/L$ for $1\le r\le R$. This proves (2) for the new mantissas. For ternary characters a marked digit contributes a factor of modulus at most one for each of three frequency extensions. An unmarked run gives the displayed sine quotient of §3 with $3^j$ replacing $2^j$, by the same geometric sum. This proves (4) with another absolute K. In the smoothing proof use $3^p,3^l,3^m$ for the digit scales and choose $b=u\gamma/2$, $v\gamma<C<A$. Expanding trit assignments into characters $e(a t/3)$, $a=0,1,2$, proves the claim.

On an escape satisfying (6), the same density-one conclusion as in §5 holds for the **entire ternary expansions of the odd returns**. Indeed, through $2N$ odd returns there are $O_x(N)$ shortcut dates, since $x_{j+1}\le4x_j/2^{v_2(3x_j+1)}$ telescopes after taking logs. On the segment from return N through return $2N$ all states are at least $N^{D-o(1)}$. Split that segment into blocks of N shortcut dates, allowing an overlapping final block ending at its last date. Use (1) with $v\gamma<A<D$ in place of the distinct-visit bound. The exceptional dates for the ternary frequencies still number $O(N^{1-c'})$ altogether, hence so do the exceptional odd returns. Send u close to zero and v close to $D/\gamma$ for any chosen tolerance. This argument transfers a high-probability **frequency** bound to odd returns. It gives no independence of an individual trit from the event of an odd departure, and it makes no assertion about the probabilities of inverse trit addresses.

## 6. A test on the same bits using parity

There is an explicit Boolean function of the visible word alone that separates the rows from fair bits under (6). For any m-bit input w, interpreted as an unsigned integer, let
$$
  F_m(w)=1\quad\Longleftrightarrow\quad
  \exists\,0\le r\le m/100,\ 0\le t<2^r:
  \quad Q_{m+r}(2^r w+t)\ge 3(m+r)/5.                         \tag{7}
$$
Here $r,t$ are integers, and extend $T(0)=0$. The test is in NP by guessing the omitted suffix and simulating $O(m)$ shortcut steps on $O(m)$ bits. On fair bits,
$$
       \Pr(F_m=1)\le(m+1)2^{-(1-1.01 h_2(3/5))m},               \tag{8}
$$
where the exponent coefficient exceeds $.019$. This follows by the parity word bijection for each possible r and the binomial bound.

**Conditional consequence.** If there is even one escape as in (6), the $1/3$-approximate degree of $F_m$ is $\Omega(m)$ for **all** sufficiently large m. Thus the bounded-error quantum bit query complexity is also linear. The degree refers to uniform pointwise accuracy on the Boolean cube.

To see it, take $n=\lceil m/(.986D)\rceil$, $p=\lfloor .01 D n\rfloor$, $l=p+m$, and again use $j\in[N,2N)$. Then $l=.996D n+O(1)$, so (1) applies with $A=.998D$ and the proof of §§2–4 is unchanged by the bounded rounding. Write $L_j=\lfloor\log_2 x_j\rfloor$ and $r=L_j-l=(.004D+o(1))n$. Thus $0\le r\le m/100$ for large n. With $k=m+r$, **the last k bits** of $x_j$ are exactly the visible m bits followed by the r actual suffix bits.

All the next k shortcut steps stay above $N^{D-o(1)}$. They use at most k more odd returns, still in $[N,3N]$, and intervening even states are at least the next odd return. Taking logs gives
$$
    \gamma Q_k(x_j)=k+\log_2(T^k x_j/x_j)
       -\sum_{s<k}\log_2\left(1+\frac{T^s x_j\bmod 2}{3T^s x_j}\right)
                \ge k-o(n).
$$
This exceeds $3\gamma k/5$ for large n. Since $Q_k$ depends only on the last k bits, the actual suffix certifies (7) on **every** row. A polynomial of degree at most $cn$ approximating this test to $1/3$ would have expectation at least $2/3$ on the rows and at most $1/3+o(1)$ on fair words by (8). Its supremum norm is at most $4/3$, contradicting §4.

This implication isolates a concrete obstacle to a shortcut by low-degree approximation. It gives no upper bound on the degree of (7), and its converse is not claimed. Computing $Q_k$ from k given input bits is different from testing whether a short unknown suffix can complete them. The result does not establish P-hardness of either problem.

## 7. A weaker restriction for irregular polynomial visits

Suppose on an escape that for some fixed $D_0>0$ and infinitely many $N=2^n$, at least $N^{1-o(1)}$ of the first N odd returns are below $N^{D_0}$. This includes polynomially bounded escapes with oscillating height exponents. Then on some subsequence there is a fixed choice of $u,v$ for which the rows pass (7) on a fraction at least $2^{-o(n)}$ while (5) still holds. The same conclusion holds for a sequence of distinct finite segments satisfying this visit condition.

For clarity, take a finite mesh $b_j=(1.001)^j/2$ for $j=0,1,\ldots,J$, with $b_J>D_0$. Pass to a subsequence so that
$$
        n^{-1}\log_2(1+\#\{i<N:x_i<N^{b_j}\})
$$
has a limit for every j. The first limit is at most $1/2$ by distinctness. Take the first j with limit one, and set $A=b_{j-1}$. Now (1) holds with a fixed $a>0$ and $N^{1-o(1)}$ of the dates have $N^A\le x_i<N^{1.001 A}$. Omit the last $\lceil 2An\rceil$ dates and the same number of dates preceding each visit below $N^A$, at a total cost $O((1+N^{1-a})n)$. For the retained dates in the band use $u=.01 A$, $v=.996 A$. Then $r$ lies between $.004An-O(1)$ and $.005An+O(1)$ and the next $k=m+r$ shortcut steps stay above $N^A$. The preceding logarithm bound is now $\gamma Q_k\ge k-.001An-o(1)>3\gamma k/5$, as required.

In particular, on this subsequence no bounded test of degree $o(m)$ can dominate $F_m$ pointwise and have exponentially small mean on fair bits. The acceptance fraction in this argument can vanish. It does not imply the constant-error degree bound of §6.

**Scope.** The analytic estimate needs large scales and gives no useful numerical value of c. The sparse probe theorem holds independently of the conjecture, including on distinct prefixes that later return to one. The arguments exclude digit restrictions on a hypothetical escape. They leave open whether a trajectory with all the required statistics can escape.

[Finite checks](check_mantissa.py) cover the bit extraction, Walsh formula, parity completion and finite phase identities. They do not test the asymptotic error rates.
