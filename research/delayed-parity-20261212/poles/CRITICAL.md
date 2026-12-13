# Putting the positive trit sum at critical elapsed dates

**PROPOSED elementary written theorem.** On a dense specified
set of angles, the growth of derivatives of one trit series
detects moments of the actual delay to periodicity. In
particular the series has the unit circle as a natural
boundary **exactly** in the absence of a uniform logarithmic
bound for reaching a finite set of cycles. It also has an
exact test for a subpolynomial bound.

The new ingredient relative to [RADIUS](RADIUS.md) is a
change of exponents to the critical shortcut time for
k odd departures. It distributes the obstruction over
the circle and transfers derivative bounds in both directions.
We use only RADIUS §§1–2, elementary summation, and uniform
distribution of the irrational rotation. There is no
strict-count or finite delay assumption. We have no proof of
the required regularity. Any of the positive regularity tests
here could still permit finitely many extra cycles.

## 1. A trit series with positive coefficients

Use $T(2v)=v$, $T(2v+1)=3v+2$ and the odd-to-odd map S.
Set $\gamma=\log_2 3$, $n_k=\lfloor\gamma k\rfloor$.
For $k\ge1$ sum over $1\le s_1<\cdots<s_k=s$ and positive
odd y satisfying
$$
             y\equiv\sum_{j=1}^k3^{j-1}2^{-s_j}\pmod{3^k}.
$$
For any real $q>1$ put
$$
       U_k=\sum_{s_1,\ldots,s_k,y}\left(\frac{3^k}{2^s y}\right)^q,
       \qquad G(z)=\sum_{k\ge1}U_k z^{n_k}.                        \tag{1}
$$
At $q=2$ one can truncate to $s\le 10k$, $y\le2^{20k}$,
making every coefficient a **finite rational** sum, in all
regularity tests below. The omitted terms define a function
holomorphic on a disk of radius greater than one by
[BOUNDARY §2](BOUNDARY.md), since $n_k\le2k$.
For other fixed q the two cutoff constants can likewise
be taken sufficiently large in terms of q. Indeed for s above
$Ck$ majorize $2^{-qs}$ by $2^{-s-(q-1)Ck}$, and for the
y tail sum all the clocks with their $2^{-qs}$ weight.

Write $\tau(x)$ for the number of odd departures from odd x
to the first periodic odd state. Condition P means that
every positive odd x has finite $\tau(x)$ and there are
only finitely many odd cycles.

Fix any integer h, and put $\theta=2\pi h/\gamma$,
$\zeta=e^{i\theta}$. These points are dense. At any one
such point the following assertions hold.

* Take an integer $d\ge0$ with $d+1\ge q$. Then
  $$
    \boxed{\displaystyle
    \liminf_{r\uparrow1}|G^{(d)}(r\zeta)|<\infty
       \quad\Longleftrightarrow\quad
       \text{P and }\sum_{x>0\ \mathrm{odd}}
                           \frac{(1+\tau(x))^{d+1}}{x^q}<\infty .}  \tag{2}
  $$
  In particular one bounded subsequence of the **first**
  derivative suffices at $q=2$ to deduce P and
  $\tau(x)=o(x)$. Whenever the left side holds, all
  derivatives through order d extend continuously to the
  **whole** closed disk.
* Finite liminf for every d is equivalent to P and
  $\tau(x)=O_\epsilon(x^\epsilon)$ for **every** $\epsilon>0$.
* Fix $\rho\ge1$. Then for some finite $C,D>0$
  $$
   \boxed{\begin{aligned}
    &\liminf_{r\uparrow1}|G^{(d)}(r\zeta)|
                 \le C D^d(d!)^\rho \quad\text{for every }d\ge0\\
    &\hspace{28mm}\Longleftrightarrow
       \text{P and }\tau(x)=O\big((1+\log x)^\rho\big).
   \end{aligned}}                                                  \tag{3}
  $$
  This is a Gevrey bound of order $\rho$. In the positive
  case the bound with possibly larger constants holds for
  the supremum on the whole closed disk. At $\rho=1$ the
  power series then has radius greater than one.

Consequently a holomorphic continuation at **any** point
of the unit circle is equivalent to the branch of RADIUS
with radius greater than one. A continuation at one point
gives Cauchy estimates on an arc containing one of the
specified angles. This proves the stated natural boundary
dichotomy once we have (3). The same argument applies to
continuous extension of each derivative on an arc.

## 2. Phases against positive weights

Reversal gives
$$
        U_k=\sum_{x>0\ \mathrm{odd}} H_k(x)^{-q},\qquad
        H_k(x)=x\prod_{j<k}\left(1+\frac1{3S^j x}\right).
$$
In particular $U_k$ is positive and nonincreasing.
At the chosen point define
$$
        b_k=\zeta^{n_k}=e^{-i\theta\{\gamma k\}},\qquad
        m=\int_0^1e^{-i\theta t}\,dt\ne0 .
$$
For $h\ne0$ this is nonzero by irrationality of $\gamma$.
The averages on any L consecutive indices tend uniformly
to m as $L\to\infty$. Indeed this holds for a continuous
periodic test by trigonometric approximation and geometric
summation. At the jump use continuous upper and lower
approximations of the real and imaginary parts.

For nonnegative summable weights $w_k$ extended by zero
to all integers, put $W=\sum w_k$, $V=\sum|w_{k+1}-w_k|$.
Along any family with $W>0$, $V=o(W)$, we have
$$
                    \sum_k w_k b_k=(m+o(1))W.                     \tag{4}
$$
Average L consecutive translates of b before applying
the weights. This costs at most $LV$, so fix L large and
then pass to the limit. Use the same formula for b at
nonpositive indices.

For fixed d, write $(n)_d=n(n-1)\cdots(n-d+1)$ for the
falling factorial, zero if $0\le n<d$. Use the weights
$$
             w_k=(n_k)_d r^{n_k} U_k\qquad(k\ge1).
$$
If $\sum k^d U_k$ diverges then $W\to\infty$ as $r\uparrow1$.
For all sufficiently large k the positive part of
$w_{k+1}-w_k$ is $O_d(w_k/k)$ by $n_{k+1}-n_k\le2$ and
monotonicity of $U_k$. The initial terms are bounded
uniformly in r. Thus the total increase, hence V, is $o(W)$.
Formula (4) gives the precise divergence law
$$
     \frac{\zeta^d G^{(d)}(r\zeta)}{G^{(d)}(r)}\longrightarrow m
            \qquad\left(\sum k^dU_k=\infty\right).                \tag{5}
$$
If the moment is finite, the derivatives up to order d
converge absolutely and uniformly on the closed disk.
This proves the analytic part of (2). Exponentially
small truncation errors do not affect (5).

## 3. Relating the moments to delay

A single escaping x forces $U_k$ bounded below by a positive
constant, by the simple-path estimate of BOUNDARY. If a
cycle has minimum odd site y then
$H_k(y)\le y\exp(k/(3y))$. Its contribution alone to
$\sum k^d U_k$ is $\gg_{d,q}y^{d+1-q}$ on $y\le k\le2y$.
Infinitely many cycles therefore force divergence whenever
$d+1\ge q$ by summing over distinct starting sites.

Under P one has for constants $b>0$ and $C_1<\infty$
$$
  x e^{b(k-\tau(x))_+-C_1}\le H_k(x),\qquad
           H_k(x)\le x e^{1000}\quad(0\le k\le\tau(x)).
$$
Use complete laps of the finitely many cycles and the
simple-path bound of RADIUS §2. It follows that
$$
 \sum_{k\ge0}(1+k)^d H_k(x)^{-q}
                     \asymp_{d,q}\frac{(1+\tau(x))^{d+1}}{x^q},
$$
where constants may depend on the finite cycles. This
proves (2) by nonnegative summation. Finiteness of every
moment implies $\tau(x)=o(x^{q/(d+1)})$ for each d.
Conversely all moments are finite under P and the asserted
subpolynomial bound, by comparison with a convergent
power sum.

## 4. Large derivatives

Suppose the liminf inequalities on the first line of (3)
hold. By §2 every derivative now extends continuously to
the circle. We show
$$
                  U_N\ll e^{-cN^{1/\rho}}                         \tag{6}
$$
for some $c>0$. Otherwise there are arbitrarily large N
along which $-\log U_N=o(N^{1/\rho})$. Choose a sufficiently
small **fixed** $\epsilon>0$, to be specified from D and
$\rho$. Put $d=\lfloor\epsilon N^{1/\rho}\rfloor$ and
$w_k=(n_k)_d U_k$. These weights are summable. They have
$$
                    W\ge (n_N)_d U_N
                         \ge (N/2)^d \exp(-o(d)) .
$$
The contribution from $k\le N/2$ is exponentially small
relative to W. Indeed $U_k\le U_1$ and
$(n_{\lfloor N/2\rfloor})_d/(n_N)_d\le(.6)^d$
for large N. For $k>N/2$ the positive increase of the
weights is at most $C_2(d/N)w_k$, with an absolute $C_2$
for $\epsilon<1/10$, by comparing falling factorials at
successive exponents. The same estimate holds across the
cut for large N. Thus $V/W\ll\epsilon+o(1)$.
The proof of (4), first taking L large in terms of m,
then $\epsilon$ small, gives
$$
     |G^{(d)}(\zeta)|=\left|\sum w_k b_k\right|
                                  \ge |m|W/2.
$$
But the assumed upper bound is
$C D^d(d!)^\rho\le C(D\epsilon^\rho N)^d$.
Choosing also $D\epsilon^\rho<1/4$ gives a contradiction.
This proves (6). Conversely (6) implies the derivative
bounds even at the supremum on the closed disk. Indeed
$\sup_{t\ge0} t^d e^{-ct^{1/\rho}/2}=
(2\rho d/(ce))^{\rho d}$ for $d>0$, and the remaining
exponential factor is summable. Use $n_k\le2k$ and
$d!\ge(d/e)^d$.

Finally (6) gives P by §3. Each x with $\tau(x)>0$
contributes at least $e^{-1000q}x^{-q}$ to $U_{\tau(x)}$,
so (6) forces the delay bound in (3). Conversely under
that bound and P, split at $\tau(x)=k/2$. Those with
shorter delay give exponentially small total by the lower
height bound of §3. For the rest one has
$x\gg\exp(c' k^{1/\rho})$, giving (6) by summing $x^{-q}$.
This completes the proof.

The transformation $k\mapsto n_k$ is essential to this
argument at nonreal angles. The transfer uses a nonzero
mean of the phase at those angles. No conclusion on
continuation of the original undilated series at such
angles follows just from (4).
