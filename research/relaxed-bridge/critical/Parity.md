# A sign at one boundary point and the cost of long excursions

**Explore · PROPOSED, source-qualified.** We use the uniform
incoming strict-record estimates of [PR 251, Flux §§1–4][rec],
which use the translated trit comparison in PR 248. This
adds a single-frequency test to [Arc](Arc.md) and identifies
its size even in the sublinear case. The needed cancellation
at this one frequency remains unproved.

## 1. A finite arithmetic test

Let $T(2a)=a,\ T(2a+1)=3a+2$ be the shortcut. At date $n$
form the scalar
$$
             B_n=\sum_{x=1}^{2^n}\frac{2(T^n x\bmod 2)-1}{x}.
$$
It uses every launch in this interval without a first-hit filter.
Write $g=\log(2/\sqrt3)$, $p$ the natural density reaching 1
and $\beta=2/\log_2(10/3)-1>0$. We claim
$$
  \boxed{\quad
      \beta g(1-p)\ \le\ \liminf_n B_n/n
               \ \le\ \limsup_n B_n/n\ \le\ g(1-p).
       \quad}                                                      \tag{1}
$$
In particular convergence of **all positive integers** is
equivalent to $\liminf B_n/n=0$. The same inequalities and
equivalence hold with $-F_n(-1)$ from [Arc (1)](Arc.md)
in place of $B_n$, with the boundary value interpreted radially.

There is also an estimate on smaller scales. Put
$$
    \sigma_y=\inf\{j\ge1: 11j-20Q_j(y)>0\},\qquad
    E=\{y>2:\ \sigma_y>\lfloor(\log_2 y)/2\rfloor\}.
$$
Here $Q_j$ counts odd departures, and an absent crossing has
time infinity. Use the full path including the cycle. Then

$$
  \mathcal D(N)=
      \sum_{\substack{y\in E\\3\nmid y}}
                       \frac{\min(N,\sigma_y)}y
$$
is finite, and for $V_n=B_n$ or $-F_n(-1)$,
$$
       c\,\mathcal D(n+1)-C\le V_n\le C\,\mathcal D(n+1)+C       \tag{2}
$$
for absolute positive constants. This is a comparison with an
increasing concave function, in spite of the signs in the test.
Thus a bounded subsequence already implies uniform boundedness.
We obtain the implications
$$
 \begin{array}{ll}
 B_n=O(1) &\Longrightarrow\ \tau_1(x)=o(x),\\
 B_n=O(n^a),\ 0<a<1
           &\Longrightarrow\ \tau_1(x)=O_a(x^{1/(1-a)}).
 \end{array}                                                       \tag{3}
$$
Here the first conclusion includes finiteness for all starts.
Conversely $\tau_1(x)=x^{o(1)}$ with all times finite suffices
for boundedness. Neither the hypothesis nor the conclusion of
any of these implications is asserted unconditionally.

## 2. The boundary and records

Write $b(v)=2(v\bmod 2)-1$. For fixed $n$,
$$
              T^n(x+2^n)=T^n x+3^{Q_n(x)} .
$$
Hence the full harmonic sum of $b(T^n x)$ converges, and its
tail past $2^n$ is $O(1)$ by alternating along each progression.
The killed version sums $b(T^n x)/x$ over $x>2$ with $T^n x>2$.
The excluded starts all satisfy $x\le2^{n+1}$. This series
equals the negative radial boundary value from Arc. Indeed on
each progression the radial weights $r^{T^n x}/x$ decrease to
zero along the progression, giving a uniform alternating tail
for $0<r<1$, and the deletions are finite.

Use strict upper records of $D_j=11j-20Q_j$, including the
initial date. Let $H_l(y)$ be the mass $\sum1/x$ of paths
ending at $y$ at such a record at date $l$, and $H(y)$
its limit. At $y>2$ [Flux §§1–3][rec] gives
$$
 y|H_l(y)-H(y)|\ll_A(1+l)^{-A},\qquad
                  yH(y)\asymp {\bf1}_{3\nmid y}.                \tag{4}
$$
Also every such path remains above 2. Put
$\lambda_y=\min(\sigma_y,\tau_{\{1,2\}}(y))$.
Split a living trajectory at its **most recent record by date
$n$**, writing $j$ for the remaining time. Thus
$$
       -F_n(-1)=\sum_{j=0}^n\ \sum_{y>2}
                 H_{n-j}(y){\bf1}_{j<\lambda_y} b(T^j y).       \tag{5}
$$
For clarity on the order of summation, fix $n,j$ and a parity
word for the first $l=n-j$ steps. Its strict-record property
is a test on the word. The possible endpoints $y$ form one
class modulo $3^q$ up to a finite initial range, with
$q$ its odd count. This follows by taking the unique input
class modulo $2^l$ and varying it by that period. With this
word fixed, the remaining test at large $y$ has mean zero
on that progression by the parity bijection on $j+1$ bits.
The weight $1/x$ is monotone in the endpoint. Thus either
input or endpoint truncation gives the same limit. Only
finitely many words intervene at each fixed date.

The full harmonic sum differs from (5) by $O(1)$ **uniformly**
in $n$. For the launches above 2 that have died, split them
at their last record above 2. At a given terminal $y$ all
terms with $j\ge\tau_{\{1,2\}}(y)$ contribute alternating
signs, since the remaining steps are on the two-cycle.
This terminal necessarily has its next record at or below 2.
Conversely for any such $y$ every incoming strict record can
be used, since no earlier hit is possible. Replacing
$H_{n-j}(y)$ by $H(y)$ costs $O(1/y)$ even summed over $j$
by (4). The alternating sum with the constant weight also
costs $O(1/y)$. These terminal reciprocals sum by Flux (3).
The initial 1 and 2 cost $O(1)$ too. This proves the uniform
comparison, so $B_n=-F_n(-1)+O(1)$.

## 3. Cancellation on the high octaves

Write $k=\lfloor\log_2 y\rfloor$. On each sufficiently high
octave with $j\le k/2$, the sum over $y$ in (5) restricted to
that octave is $O_A(k^{-A})$ for any fixed $A$, uniformly in
$n,j$. In fact the lower cutoff cannot be hit by time $j$.
Replace $H_{n-j}$ by $H_l$ with
$l=\min(n-j,\lfloor k/8\rfloor)$ at the indicated cost by
(4). Next replace $y H_l(y)$ by $A_l(y)$, the sum of
$3^q/2^l$ over the same paths. By Flux (6) the error is
$O(1/y)$ pointwise, since $A_l(y)$ is bounded.

For these $y$ each strict word contributes according to one
residue modulo $3^q$ with no positivity issue. Indeed the
least positive input on the word is at most $2^l$, with
endpoint at most $2^{2l}$, below this octave. Thus $A_l$
is periodic there with period $3^l$. The bounded product
$$
          A_l(y){\bf1}_{\sigma_y>j}\,b(T^j y)
$$
has mean zero over a joint period $3^l 2^{j+1}$, since the
test of crossing depends on the first $j$ parity bits and
the next bit is fair even after fixing those bits and the
trit residue. Partial summation against $1/y$ gives
$O(3^l2^{j+1-k})$, exponentially small. Summing the octave
estimates for all $j\le k/2$ and all $k$ costs $O(1)$.

## 4. Remaining terms and the sign

For $j>k/2$ a contributing $y$ must lie in $E$. Uniformity
of the first $\lfloor k/2\rfloor$ bits on the octave and
a binomial upper tail give
$$
                  \sum_{y\in E}(1+\log y)^A/y<\infty
$$
for every fixed $A$, even with a sufficiently small positive
power of $y$ inserted. We can replace $H_{n-j}(y)$ by
$H(y)$ at bounded total cost by (4), and restore the missing
terms $j\le k/2$ **on $E$ only** at bounded cost. Finally
one may drop the extra cutoff at $\tau_{\{1,2\}}$ within
each inner sum, since an alternating interval costs at most
one. Consequently with $s_y=\min(n+1,\sigma_y)$,
$$
        B_n=\sum_{y\in E}H(y)\big(2Q_{s_y}(y)-s_y\big)+O(1).    \tag{6}
$$

The bracket equals $(s_y-D_{s_y})/10$ and lies between
$s_y/10-11/10$ and $s_y$, since the score overshoots zero
by at most 11 at its first crossing. This proves (2).

After division by $n$ only $\sigma_y=\infty$ can matter, by
summability. Such a path cannot reach 1, since the repeating
cycle would force the score to increase without bound. Thus
$T^j y>2$ for all $j$ and
$$
              1\le T^j y\le y(10/3)^{Q_j(y)}2^{-j}.
$$
Its lower odd fraction is at least $1/\log_2(10/3)$.
By Flux (2) the sum of $H(y)$ over these $y$ is exactly
$g(1-p)$. Apply Fatou for the lower bound and domination
for the upper bound to get (1). If a failure exists, after
an odd departure it gives a failing unit. Its successive
strict records stay units and decrease geometrically, so
one is a unit with infinite next crossing and strictly
positive weight. This also proves directly the positivity
needed in the equivalence.

## 5. From trace growth to ordinary time bounds

Suppose $B_n=O((1+n)^a)$ with $0\le a<1$. By (1) every
launch succeeds. At a unit $y\in E$, take $n+1=\sigma_y$
in (2) to obtain $\sigma_y\ll y^{1/(1-a)}$. At $a=0$
there is the stronger conclusion
$\sum_{y\in E,\,3\nmid y}\sigma_y/y<\infty$ by monotone
convergence, hence $\sigma_y=o(y)$ on units. Outside $E$
the crossing takes only $O(\log y)$ steps.

To reach 1 from any unit $x>2$, run the successive strict
crossings while above 2. The record values $y_i$ satisfy
$y_i\le\kappa^i x$ for an absolute $\kappa<1$ by Flux (5).
Summing the bounds for $\sigma_{y_i}$ gives (3) on units,
splitting off bounded values to obtain the little-oh at
$a=0$. From any other start, within $1+\log_2 x$ steps
one either reaches 1 or makes its first odd departure to
a unit of size at most $2x$. This proves (3) in general.

Conversely, if all times are finite then
$\sigma_y\le 10\tau_1(y)+O(1)$, since the score at the hit
is at least $-9\tau_1(y)$ and each two further steps add
two. The sparsity bound in §4 thus proves boundedness in
(2) under the stated subpower assumption.

The upper bound still needed in (1) is a cancellation problem
for the actual permutation of binary words. The exact word
bijection on a complete period only gives cancellation well
above the relevant scales. Formula (6) explicitly isolates
the missing contribution.

[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
