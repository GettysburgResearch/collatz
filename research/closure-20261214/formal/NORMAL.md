# Growing ordinary trajectories with normal digits throughout a long final segment

**Proposed written theorem.** The shortcut map here is $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. There are positive ordinary paths whose starting number and **every state on a final interval of dates** have asymptotically ordinary digit statistics in every fixed integer base. The final states are larger by a fixed power. Even an adaptive rule allowed to inspect the entire integer and choose up to $(\log_2 x)/3$ steps per update has to visit that interval. This rules out a class of ranks. The finite paths in the proof have changing starts, so they give no exceptional infinite orbit.

The argument uses elementary digit counts, Fourier averages and arithmetic progressions. Compare the [finite arithmetic feature obstruction](https://github.com/GettysburgResearch/collatz/blob/ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a/research/astra-three-routes/pass3/JOINT_ARITHMETIC_RANKS.md), which handles arbitrary nonlinear functions of a finite list of polynomial valuations as corrections to a fixed logarithmic term. Here the rank can depend at leading order on frequencies of **all** finite digit words. We also allow simultaneous binary and ternary readings. For the distinction between digit windows and parity bias see [tame_orbits, paper 170](https://rstation.ai/problems/collatz/papers/170), including its examples for random parity sources. We do not use an entropy rigidity theorem or a mixing input.

## Observations allowed

Write $\mathbb T=\mathbb R/\mathbb Z$, $L=\log_2 x$, $\alpha=\log_2 3$, and $L_b=\lfloor\log_b x\rfloor$. For a large integer $x$ consider the following tuple $D(x)$ of empirical probability measures, with the circle entries taken modulo one.

* For **every** integer base $b\ge2$, take the law of
  $$
                  \left(j/L_b,\ x/b^j\right),\qquad 1\le j\le L_b
  $$
  with uniform $j$.
* Include also the joint law of
  $$
               \left(j/L_2,\ x/2^j,\ x/3^{\lfloor j/\alpha\rfloor}\right),
                   \qquad 1\le j\le L_2
  $$
  with uniform $j$. These are aligned by place value measured from the units end. For example, a binary block and a ternary block can be tested simultaneously on a specified middle third of the positions.

Ignore any undefined small inputs. Let $U$ denote the tuple of product Lebesgue laws. We use weak convergence in each coordinate. Thus $D(x_i)\to U$ gives fair relative frequencies for every fixed digit word in every fixed interval of positive relative length, together with product frequencies in the aligned test. The word tests use intervals with null boundaries. Dropping boundedly many positions near the two ends does not affect any limit.

Two further observations are $P(x)=(x\bmod d)_{d\ge1}\in\widehat{\mathbb Z}$ and $M(x)=(\log_b x\bmod1)_{b\ge2}$. For the latter let $H$ be the closure of the image of $v\in\mathbb R$ under $v\mapsto(v/\log_2 b\bmod1)_{b\ge2}$. These observation spaces are compact.

## Statement

For any $\pi\in\widehat{\mathbb Z}$ and $\theta\in H$ there are positive starts $x$ going to infinity and finite date intervals $[A,B]$, $0<A<B$, such that

1. $P(x)\to\pi,\ M(x)\to\theta,\ D(x)\to U$, and $D(T^i x)\to U$ uniformly over $A\le i\le B$.
2. All states through date $B$ tend to infinity uniformly. Throughout $[A,B]$,
   $$
                           T^i x\ge x^{1+1/3000}.
   $$
3. The width $B-A$ exceeds $\max_{0\le i<A}(\log_2 T^i x)/3$.

Consequently suppose $R$ takes nonnegative real values and for some $\rho>0$ obeys
$$
   \frac{R(n)}{(\log_2 n)^\rho}
               =F(D(n),P(n),M(n))+o(1)\qquad (n\to\infty),           \tag{1}
$$
where $F$ is continuous at every $(U,\pi,\theta)$. If at each sufficiently large $n$ there exists **some** integer $1\le k\le(\log_2 n)/3$ with $R(T^k n)\le R(n)$, then
$$
                         \min_{\pi,\theta}F(U,\pi,\theta)=0.          \tag{2}
$$
Indeed the minimum exists by compactness and is nonnegative by the starts just constructed. Choose a minimizing pair and iterate the allowed choices from those starts until the first selected date at least $A$. By 2 and 3 that date lies in $[A,B]$. Pass to a subsequence on which the other two observations there converge. Nonincrease implies that the minimum is at least $(1+1/3000)^\rho$ times itself.

In particular no such leading coefficient can be positive at every typical profile. If $F$ depends only on the digit statistics, it must vanish at $U$. A **strictly decreasing nonnegative integer rank** with $k\le K(\log_2 n)^{1-\rho}$ for $0<\rho\le1$ and fixed $K$ cannot have form (1) at all. In fact while $n$ is large, a selected update can decrease $(\log_2 n)^\rho$ by at most a constant, since $T^k n\ge n/2^k$ and $k=o(\log n)$. The mean value theorem on $[(\log_2 n)/2,\log_2 n]$ gives this bound even for $\rho<1$. A strictly decreasing nonnegative integer must reach the fixed small-input region in at most $R(n)$ updates. Thus $R(n)\gg(\log n)^\rho$ uniformly, in conflict with (2). This includes every fixed bounded step horizon with $\rho=1$.

## 1. Construction and free parameters

We first impose a fixed modulus $d$, a residue $x\equiv r\bmod d$, and a basic open neighborhood of $\theta$ imposing finitely many phase constraints. All constants below may depend on these restrictions. Take a large integer $t$ divisible by 300. Put
$$
 s=\lfloor(\log_3 t)/2\rfloor,\qquad b_0=20/3,\qquad
 \lambda=1/100,\qquad \Lambda=14/5 .
$$
Use positive integers $k$ subject to congruences described next, and set
$$
 z=\frac{2^s(2^{t+1}k-1)}{3^s}-1,\qquad y=3^t k-1 .
$$
If $z$ is integral the exact shortcut path is
$$
 z \xrightarrow{\ s\ {\rm odd}\ } 2^{t+1}k-2
 \xrightarrow{\ 1\ {\rm even}\ } 2^t k-1
 \xrightarrow{\ t\ {\rm odd}\ } y.                                \tag{3}
$$
Each odd step multiplies the current value plus one by $3/2$.

Write $d=2^a d'$ with $d'$ odd. Prepend a fixed $a$-step parity word $v$ coding the class $r\bmod 2^a$. Every $a$-bit word specifies a unique class, since lifting a $j$-step class by $2^j$ changes the next image by an odd integer. Write $2^a T^a x=3^q x+C_v$ for this word. We require
$$
                        x=(2^a z-C_v)/3^q\equiv r\pmod {d'}.
$$
It suffices to prescribe $2^a z\equiv C_v+3^q r\bmod 3^q d'$, which determines $z$ modulo that odd modulus. This in turn prescribes exactly one class of $k$ modulo $3^{s+q}d'$, including the integrality condition. The resulting integer $x$ automatically has residue $r\bmod 2^a$ by the word identity modulo $2^a$. Thus $T^a x=z$. Moreover $x$ varies in an arithmetic progression of step $2^{a+s+t+1}d'$.

Choose $k$ uniformly in this class in $[K,(1+\delta)K]$, with $K=2^{b_0 t+O(1)}$ and some fixed $\delta>0$. The interval can be chosen so $M(x)$ lies in the required neighborhood. Indeed visits by the real parameter $v$ to a smaller neighborhood in $H$ have bounded gaps, by covering $H$ by finitely many translates of that neighborhood along the dense line. The function $\log_2 x$ of real $k$ here differs uniformly from $\log_2 k$ by an additive constant depending on $t$ up to $o(1)$. First choose $K$ and then a sufficiently small fixed $\delta$. The number of choices is $2^{b_0 t+o(t)}$.

Let $y_\ell=T^\ell y$ for $0\le\ell\le\Lambda t$. The first $\Lambda t$ parity bits from $y$ are distributed within exponentially small total variation of fair independent bits. Indeed $y$ ranges in a progression of odd step with $2^{b_0t+o(t)}$ terms. Reducing modulo $2^{\Lambda t}$ and using the parity bijection proves the claim.

Write $q_\ell$ for the odd count on the first $\ell$ steps from $y$. With probability tending to one all $|q_\ell-\ell/2|\le t^{2/3}$ by the elementary binomial concentration bound and a union bound. In this event every subword has odd count at most half its length plus $2t^{2/3}$. The affine offset $\beta_\ell$ of the first $\ell$ steps is at most $2^{O(t^{2/3})}$, by summing the suffix slopes divided by two at the odd contributions. Put
$$
 y_\ell=3^{t+q_\ell} k/2^\ell+D_\ell/2^\ell,
       \qquad D_\ell=2^\ell\beta_\ell-3^{q_\ell}.
$$
Then $D_\ell$ is integral and $|D_\ell|\le 2^{\ell+O(t^{2/3})}$. Uniformly,
$$
 \begin{aligned}
 \log_2 x&=(b_0+1)t+o(t),\\
 \log_2 y_\ell&=(b_0+\alpha)t-(1-\alpha/2)\ell+o(t).
 \end{aligned}
$$
Take $A$ and $B$ at $\ell=\lambda t$ and $\ell=\Lambda t$ respectively, following the prefix of length $a+s+1+t$. All earlier states have binary logarithm at most $(b_0+\alpha)t+o(t)$ and at least $(b_0+1)t-o(t)$, by (3) and the fixed prepend. Using $1.5849<\alpha<1.5850$ gives
$$
 \alpha-1-(1-\alpha/2)\Lambda>(b_0+1)/3000,\qquad
 \Lambda-\lambda>(b_0+\alpha)/3 .
$$
Thus properties 2 and 3 hold. We prove the simultaneous digit assertion next.

## 2. Reading digits on progressions

We give the estimates for $x$ and all the $y_\ell$ with $\lambda t\le\ell\le\Lambda t$ at once. The elementary observation behind the estimates is that a long progression randomizes its high digits and also most low digits. In a base whose prime exactly divides all the step factors of large order, the low digits require a separate argument.

For $x$ use the progression above. For $y_\ell$ condition **only** on its first $\ell$ parity bits from $y$, using any such prefix with $|q_\ell-\ell/2|\le t^{2/3}$. This specifies one class of $k$ modulo $2^\ell$ in addition to the original odd modulus. The state $y_\ell$ therefore ranges uniformly on a progression of step $3^{t+q_\ell+s+q}d'$. For both cases write $u$ for the observed state, $N$ for the number of progression terms, $P$ for the step, and
$$
                P=p^J C,\qquad \log_2 C=o(t),\qquad
                H_0=J\log_2 p,\quad H_1=\log_2(NP).
$$
For $x$ take $p=2,J=t$, and for $y_\ell$ take $p=3,J=t+q_\ell$. In both cases $\log_2 u=H_1+O(1)$ under the typical prefix conditions. For the latter assertion at $y_\ell$, even the crude $\beta_\ell\le(3/2)^\ell$ is negligible compared to $3^{t+q_\ell}k/2^\ell$. Also $\log_2 N\ge H_0+c t$ for some fixed $c>0$, since
$$
                     b_0-\Lambda>\alpha(1+\Lambda/2).
$$

By Fourier approximation on the circle it suffices to test fixed nonzero frequencies on each marginal, and fixed pairs $(h,k')\ne(0,0)$ of integer frequencies on the joint reading. Localize to any fixed interval of the position variable. The endpoints in the integer index can be taken deterministic on each progression by replacing $\log_2 u$ by $H_1$, with $O(1)$ errors in the number of summands. We use $e(v)=\exp(2\pi i v)$. The corresponding phase coefficients, before multiplying by $u$, are either
$$
 h b^{-j},\quad d_j=j\log_2 b,\qquad\text{or}\qquad
 h2^{-j}+k'3^{-\lfloor j/\alpha\rfloor},\quad d_j=j.                 \tag{4}
$$
Here $d_j$ measures the digit position in bits. It is enough to make the sums $o(t)$ in probability, simultaneously over the stated $O(t)$ states. In the arguments below we may discard $O(\eta t)+O(1)$ positions near $0,H_0,H_1$ for any fixed small $\eta>0$, then let $\eta\downarrow0$.

**High positions $H_0+\eta t\le d_j\le H_1-\eta t$.** Call the coefficient in (4) $a_j$. We may further discard a set of arbitrarily small relative size to have
$$
                         c_1 2^{-d_j}\le |a_j|\le c_2 2^{-d_j}.
$$
Indeed in the joint case the factor is $|h+k'3^{\{j/\alpha\}}|$ and $1/\alpha$ is irrational. Ordinary irrational rotation gives the claim. Split the remaining indices into a bounded number of classes modulo a large fixed integer so that within each class the magnitudes decrease by at least a factor of 4. In a signed sum of four terms from one class, cancel equal indices with opposite signs. Unless all cancel, the largest remaining term dominates the smaller ones and
$$
                2^{-H_1+\eta t-O(1)}\le|\text{sum}|
                         \le 2^{-H_0-\eta t+O(1)} .
$$
The average of $e(u\cdot\text{sum})$ on the progression is then $O(2^{-\eta t+O(1)})$ by the geometric sum bound, since $P|\text{sum}|=o(1)$ and $NP|\text{sum}|\gg2^{\eta t}$. The fourth moment of $\sum_j e(a_j u)$ in each class is $O(t^2)$ by expansion, since only $O(t^2)$ quadruples cancel completely. The probability of exceeding any fixed positive multiple of $t$ is $O(t^{-2})$. This is sufficient even after summing over all the dates. The estimates are uniform over the indicated conditioning events.

**Low positions $\eta t\le d_j\le H_0-\eta t$.** In the joint case, the contribution from base $p$ is constant on the progression. Treat it as a deterministic weight of modulus one if the other frequency is nonzero. For that remaining base, or for any marginal base $b$ which is not a power of $p$, we need the fourth moment with frequencies $h b^{-j}$ and possibly deterministic weights. In the joint case the indices here are $j$ or $\lfloor j/\alpha\rfloor$, with bounded multiplicity. Separate repeated indices into different lists. Choose a prime $v\mid b$, $v\ne p$. Split the indices into classes with gaps at least 4. The average over the progression can first be replaced by the average over a full period of the running index modulo $b^{j_{\max}}$. The error on a bounded summand is $O(b^{j_{\max}}/N)$, exponentially small.

For a signed sum of four frequencies, again cancel identical terms of opposite sign. If any survive and $i$ is the largest remaining index, the numerator over $b^i$ has $v$-adic valuation at most $v_v(h)+v_v(b)\cdot 3$. Indeed the multiplicity at $i$ has absolute value at most 4 and the other terms have at least four extra powers of $b$. Multiplication by $P$ adds only $o(t)$ to this valuation, while $i\gg_\eta t$. The frequency times $P$ is therefore nonintegral, and the full-period average vanishes. This gives the same $O(t^2)$ fourth moment with deterministic weights and the same simultaneous bound.

The remaining readings at low positions are pure powers of $p$ and, in the joint test, a single nonzero frequency at $p$ alone. They are fixed on each progression.

## 3. The two low ends

**Binary part of $x$.** Modulo $2^t$ the starting integer agrees with
$$
 x\equiv E/3^{q+s},\qquad
 E=-2^{a+s}-3^s(2^a+C_v).
$$
The numerator is prime to 3 for $s\ge1$. For $\eta t\le j\le t$, the circle point $x/2^j$ is within $|E|/(2^j3^{q+s})=o(1)$ of
$$
                  [-2^{-j}E]_{3^{q+s}}/3^{q+s},
$$
where brackets denote the least nonnegative residue. This follows by first taking $x\bmod2^j$ and clearing the denominator $3^{q+s}$. For positions $j$ advancing by any fixed positive integer $r_0$ these latter points run periodically through a coset of the subgroup generated by $2^{r_0}$ in the units. The order of 2 modulo $3^d$ is $2\cdot3^{d-1}$ by induction using $v_3(4^{3^i}-1)=i+1$. Consequently the subgroup contains all units congruent to 1 modulo $3^{1+v_3(r_0)}$ for large $d$. Each such coset is equidistributed on the circle in the limit, uniformly in its representative, by subdivision into complete progressions of that fixed modulus. The period is $O(3^s)=o(t)$. This proves the required averages on the binary part, including the bases $2^{r_0}$.

**Ternary part of $y_\ell$.** Here the random continuation removes the long low run of twos at $y$. Modulo $3^{t+q_\ell}$ the state $y_\ell$ agrees with $D_\ell/2^\ell$. For each integer $D$ there are at most $\ell+1$ possible length-$\ell$ parity words giving $D_\ell=D$. Indeed for a fixed odd count,
$$
                     D_\ell\equiv -3^{q_\ell}(y+1)\pmod{2^\ell}.
$$
This recovers $y\bmod 2^\ell$ and hence the word. Without conditioning on a prefix, each word has probability at most $2\cdot2^{-\ell}$ for large $t$. We work on the simultaneous typical-count event of §1, so $|D_\ell|\le 2^{\ell+O(t^{2/3})}$.

Consider a block of $w$ trits whose upper end is at $j$, meaning trit indices $j-w,\ldots,j-1$ from the units end. Take $j\le t+q_\ell$, $j-w\gg_\eta t$ and $3^w\le 2^\ell$. For each fixed block value, its probability **intersected with the typical event** is at most
$$
                                2^{o(t)}3^{-w}.                     \tag{5}
$$
Indeed $y_\ell/3^j$ on the circle is within $2^{O(t^{2/3})}/3^j=o(3^{-w})$ of
$$
                       [-3^{-j}D_\ell]_{2^\ell}/2^\ell .
$$
For the prescribed interval of length $3^{-w}$ this allows $O(2^\ell 3^{-w})$ residues of $D_\ell$ modulo $2^\ell$. Each residue has at most $2^{O(t^{2/3})}$ lifts in the allowed range. Apply the word multiplicity bound. If $q_\ell$ affects a cutoff, the same estimate holds with the restriction $j\le t+q_\ell$ inside the event.

To apply (5), approximate each fixed nonzero Fourier test $e(h\,y_\ell/3^j)$ by reading a fixed number $r_1$ of leading trits, with arbitrarily small uniform error. For uniform independent trits the average value of that approximation is zero when $3^{r_1}>|h|$, using the left endpoint of each cell. Partition the low range of trit positions away from the discarded ends into boundedly many intervals of length at most $\lambda t/(2\alpha)$. Include the extra $r_1$ trits below each interval in the tested block. This meets (5), since $\ell\ge\lambda t$. On each block the probability for independent uniform trits that the sum differs from zero by more than any fixed positive multiple of $t$ is exponentially small in $t$. To see this, cut the readings into $r_1$ classes of disjoint words and use bounded independent concentration on real and imaginary parts. This applies with the bounded deterministic multiplicities from $\lfloor j/\alpha\rfloor$, or to a subset of positions for a base $3^{r_0}$. By (5) the same exceptional sets have vanishing probability even after a union bound over all dates and the polynomially many possible interval endpoints. This finishes the proof of the digit assertion.

For a finite collection of observations with fixed tolerances the asserted good choices of $k$ now have probability tending to one. To obtain a single sequence take increasing moduli by divisibility, shrinking phase neighborhoods, increasing finite lists of bases and Fourier tests, and decreasing tolerances. Position intervals and continuous tests can be taken from countable dense lists. The uniform conclusions for the chosen states follow by this diagonal choice.

## Scope

No estimate here covers ranks with arbitrary sensitivity to a changing high-precision residue or features distinguishing exceptional strings from normal ones by tests of increasing word length. In particular the result gives no obstruction to a rank defined by the actual stopping time unless (1) is proved for it. The special congruences in (3) create the growth, and no path of infinite duration is inferred from the construction.

## Lean scope

[Shadow.lean](Shadow.lean) proves the exact shortcut segment (3) under its displayed integrality relation, the parity-count and endpoint change under $2^n$ translations, and the injection used for (5) with the signed mark stored as $3^\ell+D_\ell$. It also checks the finite selection argument for a natural-valued rank on a prescribed interval. The digit and asymptotic conclusions are written mathematics only.
