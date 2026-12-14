# A fundamental domain for every summable gap tape

**Proposed written theorem.** This develops [STAIRS](STAIRS.md) using complete base-three digits. Each prescribed summable gap tape gives an exact product-volume law in real and binary coordinates. Its center has a unique code and a singleton vertical fiber. After quotienting by integer translations there are always additional representations of the central class, and they give signed integer companions to any escaping trajectory. These results hold for every tape satisfying (4) of STAIRS, so they leave open which tapes have a positive integral center.

Let $a_i\ge1$, $t_i=\sum_{j<i}a_j$, $N_i=2^{t_i}$, $\lambda_i=N_i/3^i$, $w_i=\lambda_i/3$ and $M=\sum_i w_i<\infty$. Keep $U^{(n)},V^{(n)},B_n,B,C,W$ and the center $z$ from STAIRS. In particular $z=-\sum_i w_i$ in $\mathbf Z_2$. Consider the compact set
$$
  \Omega=\left\{
       \left(-\sum_{i\ge0}w_i d_i,\ \sum_{i\ge0} w_i d_i\right)
       \in\mathbf Z_2\times\mathbf R:\quad d_i\in\{0,1,2\}\right\}.          \tag{1}
$$
The two series use the same digits in their respective completions. Compactness follows by uniform convergence on the full digit space. In what follows $k$ may be any binary integer.

## Exact fibers and measure

* The fiber over $k$ is empty or the whole closed interval
  $$
                    I_k=[B(k),1+B(k+1)] .                              \tag{2}
  $$
  Its length is $W(k)$, and it is present whenever this length is positive. Presence even at zero length is characterized by $1+B_n(k+1)-B_n(k)>0$ for every $n$.
* The pushforward of independent uniform trits is the restriction of Haar probability times Lebesgue measure to $\Omega$. Its volume is one.
* The translates by $(j,-j)$ for $j\in\mathbf Z$ cover $\mathbf Z_2\times\mathbf R$ with disjoint interiors and pairwise intersections of measure zero.
* At $k=z$ just the all-one code is possible, giving the point $(z,M)$. The involution $(k,v)\mapsto(2z-k,2M-v)$ on the tile complements each trit. Its center is on the leaf through the origin of the quotient precisely if $z$ is an ordinary signed integer. In elementary terms this means that some translate $(z+j,M-j)$ has first coordinate zero. The signed real coordinate there is $z+M$.

### Finite arithmetic progressions

For any $n$ and $k\bmod N_n$ consider the trit prefixes in (1) projecting to this residue. Their real marks form the exact progression
$$
        B_n(k),\quad B_n(k)+\lambda_n,\quad\ldots,\quad
                             1+B_n(k+1)-\lambda_n                     \tag{3}
$$
with no repetitions and understood to be empty when the upper endpoint is below the lower one.

Indeed take a representative $0\le k<N_n$. Each such word gives
$$
                h=\frac{k+\sum_{i<n}w_i d_i}{\lambda_n}\in\mathbf Z.
$$
Multiplication by $3^n$ in the congruence gives integrality. Working backwards, the remainder of $2^{a_{n-1}}h$ modulo three recovers $d_{n-1}$ and the integer quotient is the corresponding state one stage earlier. Continuing, the successive quotient maps $F_a(h)=\lfloor 2^a h/3\rfloor$ in reverse chronological order give $k$ at the end. Conversely every such $h$ supplies a word. As $F_a(h)\ge b$ holds exactly for $h\ge U_a(b)$, the possible $h$ are
$$
                     U^{(n)}(k)\le h<U^{(n)}(k+1).
$$
The marks equal $\lambda_n h-k$, proving (3).

Any infinite code must give a limit in (2). If the progression never vanishes, any point in (2) is the limit of marks chosen from (3) by uniform convergence and $\lambda_n\to0$. Extend the chosen finite words arbitrarily and take a convergent subsequence in the compact digit space. This gives the claimed point over $k$. If a prefix is impossible all longer prefixes are impossible, so $W(k)=0$ there. The center has one choice at every stage since $U^{(n)}(z_n+1)-U^{(n)}(z_n)=1$ for the finite center representative. This also proves its uniqueness in (1).

### Area and the full tiling

For a continuous test depending on a finite binary residue and Lipschitz in the second coordinate, average over all $3^n$ prefixes. In each residue $k\bmod N_n$ the factor $3^{-n}=\lambda_n/N_n$ gives a left Riemann sum of mesh $\lambda_n$ for the integral from $B_n(k)$ to $1+B_n(k+1)$, with outer weight $1/N_n$. The lengths are uniformly bounded. Passing to the limit gives the claimed product measure by uniform convergence. The stated tests determine finite measures on the compact support.

At each fixed $k$ the intervals $\ell+I_{k+\ell}$ for integer $\ell$ meet end to end, since the upper endpoint of one is the lower endpoint of the next. Their positions differ from $\ell$ by bounded amounts. Missing zero-length fibers leave no gap, as the endpoints of the nearest positive-length intervals still belong to the cover. Two distinct translates overlap in at most one point per fiber, proving the remaining assertions.

## Two signed companions

For the tail starting at index $i$, write $B^{[i]},C^{[i]},M^{[i]},z^{[i]}$ for its quantities above, normalized with initial multiplier one. Define
$$
         D_i(h)=h+C^{[i]}(h),\qquad
         b_i=\max\{h\in\mathbf Z:D_i(h)=0\}.                         \tag{4}
$$
Each $D_i$ is nondecreasing, is odd about $1/2$ in the sense that $D_i(1-h)=-D_i(h)$, and has $D_i(1)=D_i(0)=0$. Its distance from the identity is bounded. The largest zero satisfies
$$
    1\le b_i\le M^{[i]},\qquad
    b_i=\left\lfloor\frac{2^{a_i} b_{i+1}+1}{3}\right\rfloor .         \tag{5}
$$
Indeed, (1) of STAIRS gives $C^{[i]}(h)\ge-M^{[i]}$. Taking limits in the first-step recursion gives
$$
          D_i(h)=\frac{2^{a_i}}3 D_{i+1}(V_{a_i}(h)).
$$
The last $h$ with $V_{a_i}(h)\le b_{i+1}$ is the floor in (5), and its image is at least one. The symmetry and monotonicity follow directly from the finite maps.

Put $\epsilon_i=2^{a_i}b_{i+1}-3b_i\in\{-1,0,1\}$. There is an equality in **both** completions
$$
                    \sum_{i\ge0}w_i\epsilon_i=-b_0 .                  \tag{6}
$$
This follows by telescoping, using $\lambda_n b_n\le\sum_{i\ge n}w_i\to0$ and divisibility by $N_n$ in the binary coordinate. The trits $1\pm\epsilon_i$ therefore give the two points
$$
                          (z\pm b_0,M\mp b_0)
$$
of (1), in the same quotient class as the center. They are the outermost such representatives. In fact translating the interval over $z+h$ by $h$ in the real direction and then subtracting $M$ gives exactly $[D_0(h),D_0(h+1)]$. It can contain zero only if $|h|\le b_0$. Both outer intervals have positive length by maximality and symmetry. Other zero-length fibers in between need not be present.

On an actual positive escaping orbit $x_i$ with this tape, the two sequences $x_i\pm b_i$ eventually consist of positive integers and satisfy
$$
   2^{a_i}(x_{i+1}\pm b_{i+1})=3(x_i\pm b_i)+1\pm\epsilon_i,\qquad
                    b_i/x_i\longrightarrow0 .                      \tag{7}
$$
Indeed $\lambda_i x_i=x_0+\sum_{j<i}w_j$ stays bounded away from zero while $\lambda_i b_i\to0$. In particular each orbit has signed companions of vanishing relative separation, with an upper bound at each date given by the *remaining* real tail divided by the current multiplier. These are not in general ordinary trajectories. A zero or a two in the last translation term changes the dynamics. The comparison is valid through an entire tail regardless of the escape rate.

For comparison with the real law, projection of (1) on its second coordinate gives the convolution identity in STAIRS, after centering at $M$. This also follows directly by integrating (2) against Haar probability, using translation-invariance to replace $B(k+1)$ by $B(k)$ in the upper endpoint integral.
## Replay

Run [tile.py](tile.py) in this directory. It checks (3) by independent trit enumeration for every one of 87,818 fibers from 301 prefixes. It checks (5) and (6) after appending the infinite all-one gap tail. For that tail $M=1$, so (5) gives $b=1$ directly. The script uses exact integer and rational arithmetic and the elementary staircases from [stairs.py](stairs.py).
