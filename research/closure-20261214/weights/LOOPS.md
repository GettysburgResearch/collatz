# Exact finite witnesses for positive dyadic moment pressure

**PROPOSED written theorem.** For a Bernoulli parity source one
can compute the moment pressure from below as well as above.
The lower certificates use integer equalities of the affine
numerators, with **no carry**. Concatenation preserves these
equalities exactly. We also identify the same pressure on
the simultaneous real and trit Fourier side.

In particular, at $p=1/3$ and every even $D\ge4$,
**zero exponential rate alone** implies the two sharp
asymptotics of [BOOTSTRAP](BOOTSTRAP.md) at every real $d>D$.
It is enough to bound the exact loop probability at every
finite length by $2^{-n}$. We do not know this bound at
$D=6$. The passage to sharp asymptotics uses that note's
analytical inputs. The pressure formulas themselves are
elementary and do not need the Subspace Theorem.

We use the Fourier moment in
[ADDITIVE (3)](../global/ADDITIVE.md), the fixed-grade
collision integral of [JOINT (9)](../global/JOINT.md), and
the intercept convention of [PACKETS](PACKETS.md).
In particular the upper dyadic pressure bound and the forward
comparison from a numerator equality to dyadic equality are
in those notes. Here the important direction is the **reverse**
comparison in (4) below.

## 1. Normalizations and formulas

Use binary logs. Let $T(x)=(3^e x+e)/2$, $e=x\bmod2$
on $\mathbb Z_2$. For independent Bernoulli-$p$ parity
bits w in chronological order set
$$
    Q_w=\sum_{i=0}^{n-1} w_i,\qquad
    D_w=\sum_{i=0}^{n-1} w_i\,2^i3^{\sum_{j>i}w_j},\qquad
    X_w=-3^{-Q_w}D_w\bmod2^n .
$$
Thus $2^n T^n x=3^{Q_w}x+D_w$ on the associated residue $X_w$.
For even $D\ge2$ take D independent words of length n with
signs $\epsilon_i=+1$ on the first half, $-1$ on the second.
Write
$$
 \begin{split}
 M_n&=2^n\Pr\left(\sum_i\epsilon_i X_{w_i}=0\bmod2^n\right),\\
 B_{n,k}&=2^n\Pr\left(Q_{w_i}=k\ \forall i,\quad
                           \sum_i\epsilon_i D_{w_i}=0\right),\\
 B_n&=\sum_{k=0}^n B_{n,k} .
 \end{split}                                                       \tag{1}
$$
The equality for $D_{w_i}$ is an ordinary integer equality.
The word 'loop' here refers only to return to equal grades
and zero signed numerator. No ordinary Collatz cycle is assumed.

Write $\gamma=\log_2 3$. The results hold for
$$
                    0<p\le1/2.                                  \tag{2}
$$
More generally they hold whenever there is a
$\max(p,1/2)<\theta<1/\gamma$ such that
$$
  \rho=2\max_{\theta\le x\le1}p^x(1-p)^{1-x}\,
            2^{-(D-1) I(\theta\mid p)}<1,\qquad
 I(\theta\mid p)=\theta\log_2(\theta/p)
                   +(1-\theta)\log_2((1-\theta)/(1-p)).           \tag{3}
$$
In (2) any listed $\theta$ works since the maximum is at
$\theta$ and at most $1/2$.

We claim
$$
 \boxed{\displaystyle
        B_n\le M_n\le C_{p,D}(n+1)^{D-1} B_n,\quad
        B_{n+m}\ge B_n B_m,\quad M_{n+m}\le M_n M_m .}             \tag{4}
$$
Consequently
$$
 \boxed{\displaystyle
   A_D(p)=\lim_n \frac{\log_2 M_n}n
    =\inf_{n\ge1}\frac{\log_2 M_n}n
    =\sup_{n\ge1}\frac{\log_2 B_n}n
    =\sup_{n\ge1,\ 0\le k\le n}\frac{\log_2 B_{n,k}}n .}          \tag{5}
$$
These are effective finite upper and lower bounds with a
gap $O_{p,D}(\log(n+1)/n)$ at each n.

To see the basic relations, by orthogonality
$M_n=\sum_{j=0}^n U_j(D)$ in BOOTSTRAP, in particular $M_n$
is nondecreasing and at least one. For a given prefix of
length n and suffix of length m,
$$
   D_{\rm full}=3^{Q_{\rm suf}}D_{\rm pre}+2^n D_{\rm suf},\qquad
   X_{\rm full}=-3^{-Q_{\rm pre}}D_{\rm pre}
                       +2^n3^{-Q_{\rm pre}} X_{\rm suf}\bmod2^{n+m}.
                                                                    \tag{6}
$$
These give $B_n\le M_n$ and the supermultiplicativity of B
by concatenating two loops. Also
$B_{n+m,k+j}\ge B_{n,k} B_{m,j}$. To get submultiplicativity
of M, condition on all n-bit prefixes. A successful tuple
requires their lower congruence, then a specified sum of the
m-bit suffixes modulo $2^m$ with odd multipliers. Its conditional
probability is at most $2^{-m} M_m$ by Fourier inversion and
Hölder, since odd multipliers permute the frequencies.

With the remaining comparison proved below, the limits of
$\log_2 B_n/n$ and $\log_2 M_n/n$ agree. Superadditivity and
subadditivity identify their extrema. Finally
$\max_k B_{n,k}\ge B_n/(n+1)$ gives the last formula in (5).
Thus $A_D=0$ if and only if $B_n\le1$ at all lengths, and it
also suffices to have $B_{n,k}\le1$ separately. In the zero
case $M_n\ll(n+1)^{D-1}$, giving the claimed implication to
BOOTSTRAP for $D\ge4$ and $p\ne1/2$.

## 2. Dropping high suffixes at bounded cost

For a restriction on words of length n, give each allowed
source residue its original probability mass, writing
$\mu$ for the resulting subprobability. Its Fourier
$\ell^D$ norm is the D-th root of the associated restricted
collision in (1) with all D words restricted. This norm is
monotone for nonnegative restrictions by the collision formula.

Take the restriction that the last l bits have grade at least
$\theta l$. Its D-th power of norm is bounded by
$$
                   M_{n-l}\,\rho^l\le M_n\,\rho^l .               \tag{7}
$$
Indeed expose the prefixes as in the proof of (6).
For each of the first $D-1$ suffixes the probability of
the grade restriction is at most $2^{-l I(\theta\mid p)}$
by the exponential binomial bound. Given these suffixes,
the last suffix source is uniquely specified modulo $2^l$,
hence specifies just one word by the parity bijection.
Its probability if allowed is at most
$(\max_{\theta\le x\le1} p^x(1-p)^{1-x})^l$. Include the
normalization $2^l$ to obtain (7).

Choose a fixed integer L so large that
$\sum_{l\ge L} \rho^{l/D}\le1/2$. Discard all words
with such a high suffix of any length $l\ge L$. The triangle
inequality and monotonicity bound the Fourier norm discarded
by $M_n^{1/D}/2$. Thus the retained words still have norm
at least $M_n^{1/D}/2$, uniformly in n. They all satisfy
$$
       0\le D_w/2^n\le H=\tfrac12\left[
          \sum_{0\le l<L}(3/2)^l+
                       \sum_{l\ge L}(3^\theta/2)^l\right]<\infty .
$$
This follows term by term, using the suffix **strictly after**
the bit in the term.

Split the retained words by grade k, with restricted Fourier
norms $a_k$. Then
$$
           M_n\le 2^D\left(\sum_k a_k\right)^D
                  \le 2^D(n+1)^{D-1}\sum_k a_k^D .
$$
In the collision counted by $a_k^D$ the common grade turns
the congruence into $\sum_i\epsilon_iD_{w_i}=c2^n$ for an
integer $|c|\le DH/2$. For each such c, Cauchy–Schwarz
on the two identical half-sum mass functions, with one
translated by $c2^n$, bounds the count by its value at
$c=0$. Dropping the retention condition there gives
$$
                  a_k^D\le (1+2\lfloor DH/2\rfloor)\,B_{n,k}.
$$
This proves (4) with explicit constants.

## 3. The same exponent on simultaneous real and trit boxes

Let $(Y,Z)$ be the simultaneous intercept on
$\mathbb R\times\mathbb Z_3$ of JOINT, using the series of
PACKETS §2. For $\xi\in\mathbb Z[1/3]/\mathbb Z$ let
$$
  \chi(s,\xi)=\mathbb E\,e(sY+\{\xi Z\}_3),
                  \qquad e(v)=\exp(2\pi i v).
$$
Put $R_{n,k}=2^{n-1}3^{-k}$ and
$$
 J_{n,k}=\sum_{3^k\xi=0}\int_{-R_{n,k}}^{R_{n,k}}
                                       |\chi(s,\xi)|^D\,ds .
$$
These frequency boxes have volume $2^n$ independently of k.
For some positive $c=c(p,D)$ we obtain
$$
  \boxed{\displaystyle
       c B_{n,k}\le J_{n,k}\le(n+1)^{D-1} B_n,\qquad
       \lim_n\frac1n\log_2\max_{0\le k\le n}J_{n,k}=A_D(p).}       \tag{8}
$$
In particular the pressure includes a joint smoothing test
with arbitrary large real frequencies and trit precisions.

For the upper bound let
$F_{n,j}^*(t)=\mathbb E[1_{Q_w=j}e(tD_w)]$.
As in JOINT (8), use the first n terms of the intercept
series, reversing their order to get the chronological w.
The remaining multiplier $3^{Q_w}/2^n$ is determined by j.
Consequently
$$
             |\chi(s,\xi)|\le
                    \sum_j |F_{n,j}^*(2^{-n}s+2^{-n}\xi)|,
$$
where division of $\xi$ by two uses the trit character group.
For each j, integrating the D-th power of its own term over
the box gives exactly
$$
       2^n\int_0^1 |F_{n,j}^*(t)|^D\,dt=B_{n,j}.
$$
Indeed the shifted intervals in t have length $3^{-k}$ and
tile the circle. Apply Hölder in j.

For the lower bound insert the triangular multiplier
$(1-|s|/R_{n,k})_+$ on the left. With $R=R_{n,k}$,
Fourier inversion gives a nonnegative expectation
$$
     3^k R\ \mathbb E\left[
          1_{\sum_i\epsilon_i Z_i\equiv0\bmod3^k}
          \operatorname{sinc}^2\!\left(\pi R\sum_i\epsilon_iY_i\right)
                      \right],
        \qquad \operatorname{sinc}(t)=\sin(t)/t .
$$
Use the continuous value at zero and D independent copies
of the intercept. Restrict to the exact loop of grade k
on the first n terms. The trit indicator is then one,
while the argument of the sinc equals $\pi/2$ times the
signed sum of the independent real tails. This sum has
positive probability to lie in $[-1,1]$, for instance by
requiring all tails to lie in one common interval of length
$1/D$ of positive probability. This proves the lower bound
since $3^k R=2^{n-1}$. The limit follows from (4) and
$\max_k B_{n,k}\ge B_n/(n+1)$.

Thus even polynomial growth of the maximum box integral
is equivalent to zero pressure. For example if the joint
transform is globally in $L^D$ then $A_D=0$.
The converse at the **same** power is not proved.
None of these equivalences evaluates the pressure at a
new specific small power, and they do not imply a uniform
bound at an individual trit target.

[check_loops.py](check_loops.py) checks the integer return,
the graded carry bounds and the prefix-suffix comparisons
at small sizes.

