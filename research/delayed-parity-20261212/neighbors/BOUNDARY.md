# How often do consecutive integers disagree?

**PROPOSED written theorem using the inputs specified below.**
Take $T(2v)=v,\ T(2v+1)=3v+2$, and $L=\log_2 X$.
Write $\gamma=\log_2 3,\ \mu=1-\gamma/2$.
Draw x uniformly on $[X,2X)$ and run x and $x+1$ for
$\lceil5L\rceil$ steps. Let $B_X$ be the probability that
**exactly one** of them has reached 1 by then. Let p be
the ordinary density of all positive integers ever reaching 1.
Then with a constant $H(1)\ge1$ specified below,
$$
 \boxed{\qquad
  \sqrt L B_X \ \longrightarrow\ 4\sqrt{\mu/\pi}\ H(1)\,p(1-p).
 \qquad}                                                        \tag{1}
$$
The same limit holds counting visits without a deadline. It also
holds on replacing 1 by any fixed odd target b with its own
density p. The coefficient is strictly positive for b = 5, since
the two disjoint predecessor sets of 5 and 85 have positive density.
The ordinary density and positivity inputs are those of
[PR 230, INDEPENDENCE §5](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
In particular p for 1 is positive and is strictly below one if
**any** positive integer misses 1, by positivity for each component.

So a subsequence with $\sqrt L B_X\to0$ suffices for Collatz.
The unscaled $B_X\to0$ is automatic under the proposed theorem.
The estimate needed to eliminate the leading coefficient is **open**.
All finite tests here count ordinary integers without weights.
No date requires a conjectural upper bound on all finite stopping times.

## 1. The limiting measure on differences

Here is a more precise statement. One may replace x by $x=av+r$
for v uniform integral on $[V,2V)$, $|r|\le C a$,
$X=aV$, a positive odd integer of size $V^{O(1)}$ with part
outside a fixed finite set of primes $V^{o(1)}$. Take the two
starts
$$
                 x,\qquad 3^h x+c,\qquad
       0\le h=o(\sqrt L),\qquad \log(2+|c|)=o(L),
$$
with ordinary integer parameters excluding $(h,c)=(0,0)$.
For binary Haar input and this same affine pair, write $I_n,J_n$
for the counts of odd departures through n steps, adding h on the
second arm. A fusion is equality of state **and** count.
Define
$$
 H_+=\lim_n\mathbb E(J_n-I_n)_+,\qquad
 H_-=\lim_n\mathbb E(I_n-J_n)_+,\qquad H=H_++H_-.
$$
These limits are taken at fixed parameters. They are finite with
$H\ge\max(1,h)$ by [FUSION §1](../probe/FUSION.md).
$H(1)$ denotes H for $(0,1)$. Put
$$
        t_* = L/\mu,\quad s_*=\frac{\gamma\sqrt{t_*}}{2\mu},
             \qquad \rho=\frac{2H}{\sqrt{\pi t_*}}.
$$
Let f be any fixed finite mark invariant under T above a fixed
bound, with ordinary probability vector p. Include in f the
indicator of ever reaching a fixed odd target b. On hits record
the first time t on that arm as $z=(t-t_*)/s_*$, with a separate
symbol on misses. Retain **only** the following outcomes.

* The two marks differ.
* The marks agree, both hit, and the two first times are unequal.

In the second alternative one can equally test inequality of
the effective odd counts at first arrival, including h on the
second arm. Then on these outcomes the law divided by $\rho$
differs by $o(1)$ in bounded continuous tests from this prescription.

1. Take $u<v$ with density
   $$
         \sqrt\pi\,(v-u)\phi(u)\phi(v)\,du\,dv,\qquad
                 \phi(u)=(2\pi)^{-1/2}e^{-u^2/2}.                 \tag{2}
   $$
   Assign $(z_1,z_2)=(u,v)$ with probability $H_+/H$ and
   $(v,u)$ otherwise.
2. Assign two independent p-marks independently of these positions,
   censoring times on misses. Keep the same alternatives. In
   particular equal marks with two hits are always kept here.

When parameters change this is a comparison of finite measures
depending on X. It gives, for distinct labels i and j,
$$
       \Pr(f(x)=i,\ f(3^h x+c)=j)=\rho\,p_i p_j+o(\rho).
                                                                    \tag{3}
$$
If only site b is observed, of density p, then the probabilities
of one hit and of two hits at unequal times are respectively
$\rho(2p(1-p)+o(1))$ and $\rho(p^2+o(1))$. A common deadline
$(1/\mu+\epsilon)L$, $\epsilon>0$, gives these same formulas
for observed hits. In particular $1/\mu<5$ gives (1).
All of this also applies on fixed proportional subintervals of v.

## 2. How the proof reaches the small scale

Let $m_0=\log_2 V$ and choose $n=\lfloor m_0/4\rfloor$.
At these dates each trajectory exceeds every fixed cutoff,
even by just halving. The low n bits of x are uniform up to
$O(2^n/V)$ since a is odd. Thus we may expose a uniform v
prefix and discard all pairs already fused. No kept event
can have occurred on a discarded prefix.

On the unfused prefixes the measure of $(I_n,J_n)$ differs
in sum norm by $o(H/\sqrt n)$ from
$$
 H_+ K_n^+(i,j) +H_- K_n^+(j,i),\qquad
 K_n^+(i,j)=\frac{4(j-i)_+}{n+1}\pi_{n+1}(i)\pi_{n+1}(j),            \tag{4}
$$
where $\pi_n$ is the fair binomial. This is
[FUSION (1)](../probe/FUSION.md), with
[ORIENTATION](../grid/ORIENTATION.md) to remove its logarithmic
loss for the full stated range. For fixed displacements no such
refinement is needed. Here $n\asymp L$ and the total mass is
$O(\rho)$. We may truncate both counts to
$n/2+O(\sqrt L)$ with arbitrarily small loss **relative to**
$\rho$ by the two binomials. Also outside probability $o(\rho)$,
the two states at n, oriented with the lesser grade first, are
$W,3^{|j-i|}W+c'$ with $|c'|/3^{|j-i|}\le L^{10}$.
Indeed the half-moment estimate of FUSION §1 contracts the
original $2^{o(n)}$ offset. The normalized offset is determined
by the prefix.

Given such a fixed prefix write $v=2^n w+p_0$, $0\le p_0<2^n$.
Then w is uniform on $[V/2^n,2V/2^n)$ up to two endpoints.
If the lesser grade is i, the new spacing of W is $3^i a$.
Its intercept is $O(3^i a)$. To check this even for the second
arm, the shortcut identity for signed input y is
$$
    3^{-Q_n(y)} T^n y
        =2^{-n}y+\sum_{s<n} 2^{s-n} b_s3^{-Q_{s+1}(y)},
        \qquad b_s=T^s y\bmod2 .
$$
Use $y=ap_0+r$ or $3^h(ap_0+r)+c$ and the additional factor
$3^{-h}$ in the latter case. The remaining offset $c'$ has
logarithm $O(\sqrt L+\log L)$ on the truncated set. Thus
[ROW](ROW.md) applies to **every sequence** of such prefixes.
In particular the average error is $o(\rho)$ after multiplication
by the total surviving mass. This is where an unconditional
$o(1)$ approximation for ordinary starts would be insufficient.

In raw units the resulting continuation law has a simple form.
At date n start two variance-rate $1/4$ Brownian motions at
$i-n/2,j-n/2$, run through date $t_*$ and join them on first
contact. Divide final positions by $\sqrt{t_*}/2$. Use the
colors and censoring of ROW. This describes the conditional
law up to $o(1)$ in the stated tests. Indeed, in lesser-first
orientation the new log height in ROW is
$$
            M=L-n+\gamma i=L-\mu n+\gamma(i-n/2).
$$
Adding n to its time and recentering gives exactly the common
initial position shift $i-n/2$ before the normalization above,
and $M/\mu=t_*-n+O(\sqrt L)$ changes the limiting duration by
$o(1)$ after rescaling. The difference in exponents is the
initial separation. The same contraction of times gives the
effective count assertion. Passing to convergent subsequences
of the two normalized initial grades and $m_0/L$ proves the
required uniformity, including when the scaled difference
goes to zero. On a common cluster no retained event remains
in the limit, by the simultaneous equality conclusion of ROW.

## 3. Propagating the entrance density

Set $\lambda=n/t_*$. Pass to a subsequence where $\lambda$
has a limit strictly between zero and one. On scaling the two
centered counts at n by $\sqrt{t_*}/2$, (4) divided by $\rho$
has in the positive orientation the limiting form
$$
      \frac{H_+}{H}\,
      \frac{\sqrt\pi}{\lambda}(v-u)_+
                           \phi_\lambda(u)\phi_\lambda(v),
              \qquad \phi_s(x)=s^{-1/2}\phi(x/\sqrt s).
$$
Here and below use the subsequential limits of ratios.
This is the binomial central limit theorem with uniform
integrability. In this scaling the continuation runs at unit
variance rate for time $1-\lambda$. Kill on touching since
only distinct survivors can contribute. Its kernel on ordered
pairs is the product Gaussian minus the product with the two
destinations exchanged, by reflection. Thus integrating on the
ordered half-plane is the same as convolving the antisymmetric
extension of the displayed density by the independent kernel
on the whole plane, then restricting back. Given the two
destinations the conditional mean of the earlier signed difference
is $\lambda$ times the final difference, by the Gaussian bridge.
This cancels $1/\lambda$ and gives precisely (2) with weight
$H_+/H$. Transpose for the other orientation. The integral in
(2) is one since the positive part of a centered normal of
variance two has mean $1/\sqrt\pi$.

The limiting measure on the kept events has tight finite
coordinates on hits. Consequently first visits after a common
late deadline contribute $o(\rho)$ to observed differences.
Two equal first times always give equal observed indicators
at the same deadline, regardless of their size. This proves
the finite variants without asserting any rate for the full
single-arm late tail.
