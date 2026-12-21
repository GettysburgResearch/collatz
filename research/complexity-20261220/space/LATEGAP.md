# Linear query lower bounds when the orbit stays above its start

**Proposed proof, 20 December 2026.** Fix either the shortcut map $T(x)=x/2$ on even inputs and $T(x)=(3x+1)/2$ on odd inputs, or the ordinary map that sends odd $x$ to $3x+1$ and counts its next halving separately. For an $n$-bit positive starting value $X$, let $\tau(X)$ be the first positive time below $X$, possibly infinite. Write $\alpha=\log_2 3$. In **each** convention, for each fixed $0<\epsilon<1/4$ and every sufficiently large $n$, there is a common $t_n\in[n-8,n-1]$ and a family of canonical $n$-bit inputs with these properties.

* Every positive iterate before $t_n$ exceeds $X$.
* In the early case the first descent occurs at $t_n$, with height strictly between $X/2$ and $4X/5$.
* In the late case $\tau(X)>(\alpha-\epsilon)n$. The two cases have an exponential gap in **height relative to the start** at each integer time $j$ with
$$
        n\le j\le (1+\beta_\eta-\epsilon)n,\qquad
        \beta_\eta=\frac{(1+\eta)(\alpha-1)}{\alpha+\eta}.
$$
Here $\eta=0$ is the shortcut clock ($1+\beta_0\simeq1.3691$) and $\eta=1$ is the ordinary clock ($1+\beta_1\simeq1.4526$). The first-descent gap can be brought arbitrarily close to a ratio $\alpha\simeq1.5850$ in either clock.

Distinguishing these cases needs **$\Omega_\epsilon(n)$ input bit probes**, even allowing arbitrary random access, quantum queries, and error $1/3$ on each promised input. In particular this applies to deciding descent by the bit length, approximating the first-descent time to additive error $n/100$ with infinite times treated as late, or estimating the height at **any one** of the specified times within factor $2^{c_\epsilon n}$ for some $c_\epsilon>0$. All starts have the same bit length, so the height bound does not require querying $X$ for normalization. For the total Boolean descent decision the real approximate degree is $\Theta(n)$. For the promise, the degree lower bound is for approximants bounded on the full cube, as is automatically true for expected output signs of algorithms.

The construction adapts [the initial ascent and controlled tail](../descent/Collatz_first_descent.md) to every large length, and uses [the local-sum inner-product program](IP.md#2-a-controlled-involution). Unlike [the deterministic communication proof](FIRST.md), this argument gives Alice and Bob additive shares rather than contiguous bits. It proves a random-access query lower bound but does not itself imply a sequential time-space product.

## 1. Two clocks and a common gap

Set $\alpha=\log_2 3$. Use $\eta=0$ for the shortcut clock and $\eta=1$ for the ordinary clock. Put $m_0=\lfloor(n-1)/(\alpha+\eta)\rfloor$. As in [FIRST §1](FIRST.md#1-pick-a-deadline-with-a-short-amount-of-slack), choose $s\in\{m_0,m_0-1,m_0-2\}$ with $0<\{\alpha s\}\le1/2$. Define
$$
 t=\lfloor\alpha s\rfloor+1,\quad t_n=t+\eta s,\quad
 b=n-t_n,\qquad R=3^s/2^t .
$$
Then $1\le b\le8$, $1/2<R\le1/\sqrt2$. Choose any fixed positive rational $\gamma<\epsilon/400$ and put
$$
 d=\lfloor \gamma n/13\rfloor,\quad m=13d,\quad
 r=s-34m,\quad p=t-s-25m,\quad J=59m+p=t-r .
$$
Here $r>0$ and
$$
      p=\left(\frac{\alpha-1}{\alpha+\eta}-25\gamma\right)n+O(1)
          >n/5
$$
for large $n$, using $s=n/(\alpha+\eta)+O(1)$ and $\alpha>19/12$. All parameters are fixed independently of the two parties' bit strings.

Take the 13-letter controlled involution of [IP §2](IP.md#2-a-controlled-involution) for each of $d$ bit pairs $x_i,y_i$. Starting in state zero the final state equals $\mathrm{IP}_d(x,y)=\sum x_i y_i\bmod2$. Use the three rows and notation of [the descent encoder](../descent/Collatz_first_descent.md). For its $m$ letters $g_1,\ldots,g_m$ let $C=2^{59}3^{-34}\bmod 2^J$ and
$$
 a=-C^m+\sum_{j=1}^{m} C^{j-1}(r_{g_j}-Cw_{g_j})\bmod 2^J,
 \qquad
 u=(a+1)3^{-r}\bmod 2^J .
$$
Use the least nonnegative residues. Since $a\bmod 2^{59}$ is one of the three input residues, $a\ne2^J-1$ and $u>0$. Put
$$
 X=2^r(2^{J+b+\eta s-1}+u)-1
     =2^{n-1}+2^r (u-1)+(2^r-1).                              \tag{1}
$$
All $J$ bits of $v=u-1$ fit between the fixed leading one and the fixed trailing ones. In particular $X$ has exactly $n$ bits, and
$$
                    v=v_A(x)+v_B(y)\pmod{2^J}                \tag{2}
$$
for local functions of the two bit strings, because every programmed letter depends on only one party and all other operations in $v$ are affine.

The first $r$ shortcut departures are odd, landing at a value congruent to $a\bmod2^J$. The next $59m$ shortcut steps execute the program with $34m$ odd steps. Their output $Y$ satisfies
$$
             Y\equiv -1+\mathrm{IP}_d(x,y)\pmod{2^p}.
$$
Indeed the terminal anchor is required to be $-1$ modulo $2^p$. Each backward update is $a_{\rm prev}=r_g-Cw_g+C a_{\rm next}$ modulo the appropriately enlarged power of two. Expanding gives exactly the term $-C^m$ above. Choosing the residue $-1$ instead of zero makes one output yield a run of **only odd departures**.

The total shortcut multiplier so far is $2^pR$. Each program block contracts in multiplier and has only 25 even steps. All intermediate heights are above $X$ for large $n$, including the extra images before each compulsory halving under the ordinary map. The program finishes at time $t_n-p$ on the selected clock. For the next $p-1$ steps, even uninterrupted halving would leave the height above $X$.

For $\mathrm{IP}=1$ all $p$ steps are halvings on either clock. At $t_n$ the height is strictly between $RX$ and $RX+(3/2)^s$ by summing odd-step contributions backward. This is in $(X/2,4X/5)$ since $X\ge2^{n-1}$ and $s\le n$.

For $\mathrm{IP}=0$ the next $p$ **shortcut** departures are odd. Each grows in the shortcut map, and in the ordinary map both the intermediate odd image and the ensuing even image exceed the value at the start of that pair. At time $t_n+\eta p$ the height is greater than $3^p X/2$. Even immediate repeated halving then leaves the height above $X$ through $\lfloor(\alpha-\epsilon)n\rfloor$, since
$$
   t_n+(\alpha+\eta)p-1
       =(\alpha-25\gamma(\alpha+\eta))n+O(1)
       >(\alpha-\epsilon)n .
$$

**Post-input height comparison.** At time $t_n+u$ with $u\ge0$, the early path has height at most
$$
                3(3/2)^{u/(1+\eta)}(X+1).
$$
For the shortcut map, each step multiplies the shifted height $y+1$ by at most $3/2$. For the ordinary map each complete odd pair uses two steps, and a last unpaired odd step costs at most a factor $3$ on $y+1$. The late path has height greater than $2^{p-1}X$ for $0\le u<\eta p$ and greater than
$$
                   2^{(\alpha+\eta)p-u-1}X
$$
for $u\ge\eta p$. In the first range the log ratio of late lower bound to early upper bound is at least $(1-(\alpha-1)/2)p-O(1)$. In the second it is at least
$$
                   (\alpha+\eta)(p-u/(1+\eta))-O(1).
$$
At all $j=t_n+u$ in the stated interval we have $u\le(\beta_\eta-\epsilon)n+8$. Thus both differences exceed $\epsilon n/4$ for large $n$, even using $2^{n-1}$ in the late bound and $2^n$ in the early bound. A multiplicative approximation within $2^{\epsilon n/12}$ suffices to distinguish the cases by a threshold depending only on the length and date.

## 2. A degree bound for addition of locally supplied residues

Here is the transfer from additive shares to queries of binary digits. Write $\widehat P$ for the **cyclic** Fourier transform of a function on $\mathbb Z/2^J$ with normalization $2^{-J}$. If $P$ is a real polynomial of degree $D$ in the $J$ bits and $|P|\le2$ everywhere, then for $1\le D\le J$,
$$
         \log_2\big(1+\|\widehat P\|_1\big)
                  =O\big(D\log_2(eJ/D)\big).                \tag{3}
$$
This estimate concerns a change of Fourier basis. The input to the polynomial is the usual Boolean cube, whereas the sum in (2) has carries.

Expand $P$ in the Boolean Walsh basis $W_S(z)=(-1)^{\sum_{i\in S} z_i}$, where $z_i$ is bit $i$ starting at zero. Multilinearization shows that only $|S|\le D$ occur. Each coefficient is at most two in absolute value. A term with $l=|S|>0$ may ignore the positions above its top selected bit, since periodic extension preserves the cyclic Fourier norm. Split the remaining bits into $l$ contiguous blocks, from low to high, each ending at one selected position. Let the block sizes be $b_1,\ldots,b_l$ and $B_i=2^{b_i}$. The word has sign equal to the product of signs $\sigma_{b_i}(u_i)$, positive on the lower half of each block and negative on its upper half.

For $B=2^b$ put
$$
    L_b(\theta)=B^{-1}\sum_{0\le u<B}\sigma_b(u)e^{-2\pi i u\theta}.
$$
A sum of two geometric series bounds its magnitude by $\min(1,C/(B\|\theta\|_{\mathbb R/\mathbb Z}))$ with the first bound at integers. A harmonic sum gives
$$
        \sup_{0\le\phi<1}\sum_{j=0}^{B-1}
                       |L_b((j+\phi)/B)|\le C' b .
$$
The Fourier coefficient of $W_S$ at $k$ factors as $\prod_{i=1}^l L_{b_i}(k/(B_i\cdots B_l))$. First sum absolute values over the highest $b_1$ bits of $k$ holding the rest fixed. Only the first factor changes, and this is exactly a shifted sum as above. Continue in order. Therefore
$$
               \|\widehat W_S\|_1\le \prod_i C' b_i
                     \le (C'J/l)^l .
$$
Summing over $\binom Jl\le(eJ/l)^l$ choices and $l\le D$, enlarging the absolute constant if necessary, proves (3). For $D=0$ the norm is at most two.

## 3. Apply the inner-product correlation

Restrict a prospective polynomial approximant to the bits in (1) and let $P(v)$ be the resulting polynomial. Suppose it is bounded by two everywhere and has any fixed error $\epsilon<1$ against the desired output sign on the constructed family, taking the sign positive for late descent. Then
$$
  \sum_{x,y}(-1)^{\mathrm{IP}_d(x,y)}
                    P(v_A(x)+v_B(y))\ge(1-\epsilon)2^{2d}.
$$
Each cyclic character of the sum in (2) factors into two local unit-modulus functions. Its correlation sum has absolute value at most $2^{3d/2}$ by the operator norm of the inner-product matrix. Thus
$$
                  \|\widehat P\|_1\ge(1-\epsilon)2^{d/2}.
$$
Equation (3), $J\le n$ and $d=\Theta(n)$ force $D=\Omega(n)$. In particular all-input approximation satisfies the boundedness hypothesis. Even a function with uniformly bounded approximation error only on the designated points must have large cyclic spectral norm on the free-bit slice.

The [polynomial method](https://arxiv.org/abs/quant-ph/9802049) now gives the quantum and classical bounds, since expected output signs are bounded by one on every input and have degree at most twice the number of queries. A direct argument is given in [IP §5](IP.md#5-polynomial-degree-and-arbitrary-probes). The proof does not assert a degree lower bound for a polynomial allowed unbounded growth off the promise.

**Finite replay.** Run `python3 check_gap.py`. At $\epsilon=1/8$, $\gamma=1/4096$, and $n=53,255$, each clock has one pair of programme bits. The script replays all four combinations per clock. The early first descent occurs at step 53,254 (shortcut) or 53,251 (ordinary), and all late inputs stay above their start through step 79,882. This is an integer check of particular words. It does not test polynomial approximation or infer asymptotic behavior.
