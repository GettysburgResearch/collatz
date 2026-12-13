# Cumulative reciprocal corrections cannot follow a polynomial

**Proposed, conditional on the clock input in [ROTATION](ROTATION.md).**
We use its discrepancy estimate for rotations and the fixed-degree
power saving in its polynomial-sum proof. There is no independence
assumption on successive orbit values.

Fix $0<a<1$ and an integer $d\ge0$. Let $s\to\infty$ and
$N=\lfloor s^a\rfloor$. Consider **any** path of positive odd
integers
$$
       2^{a_t}x_{t+1}=3x_t+1,\qquad a_t\ge1,\qquad
                      x_t\ge s\quad(0\le t\le N).
$$
There is $\eta>0$ depending on $a,d$ such that for every real
polynomial P of degree at most d, for all sufficiently large s,
$$
 \boxed{\quad
 \#\left\{0\le t<N:x_t\le s^{1+\eta},\
       \left|\sum_{j<t}\frac{s}{x_j}-P(t)\right|\le N^\eta\right\}
                                                   \le N^{1-\eta}.
 \quad}                                                          \tag{1}
$$
The polynomial can change with the path. No upper bound is
imposed at the other dates. The same conclusion holds replacing
the sum by the exact scaled correction
$$
           G_t=3s\left(\prod_{j<t}(1+1/(3x_j))-1\right).
$$

For example, in any fixed spread $[s,Cs]$, on every such window
the reciprocal sum deviates from every straight line by more than
$N^\eta$ at all but a power-saving fraction of dates. Section 4
gives consequences for the order of the labels on a rotation.
The result allows large irregular cumulative fluctuations and
does not exclude all bounded spreads.

## 1. The model for a putative concentration

Write $\gamma=\log_2 3$,
$\theta_0'=\log_2(x_0/s)$, $\theta_t=\{\theta_0'+t\gamma\}$ and
$r_t=\lfloor\theta_0'+t\gamma\rfloor-\sum_{j<t}a_j$. The exact
identities are
$$
    x_t=2^{r_t+\theta_t}(s+G_t/3),\qquad
    G_{t+1}-G_t=2^{-r_t-\theta_t}.                                \tag{2}
$$
The product definition gives $0\le G_t\ll N$ since $N=o(s)$.
Thus $r_t\ge-1$ for large s.

It suffices to handle a set E of more than $N^{1-\eta}$ dates with
$x_t\le s^{1+\eta}$ and $|G_t-Q(t)|\le 3N^\eta$ for a polynomial
Q of fixed degree at most D, where D can depend on $a,d$.
Indeed if $A_t=\sum_{j<t}s/x_j$ then
$$
            3s\log(1+G_t/(3s))=A_t+O(N/s).
$$
On dates where $|A_t-P(t)|\le N^\eta$, use
$Q=3s\sum_{j=1}^J(P/(3s))^j/j!$ with J fixed so large
that $N^{J+1}/s^J=o(1)$. Since $|P(t)|\le 2N$ on these dates,
the mean value theorem and the Taylor remainder give the required
bound. Take $D\ge\max(1,d,dJ)$.

At $D+1$ dates of E with pairwise spacing at least
$c_D N^{1-\eta}$ we have $|Q|\ll N$. Such dates exist by taking
spaced ranks in E. Lagrange interpolation gives
$$
 \sup_{0\le t\le N}|Q^{(j)}(t)|\ll_D N^{1-j+D\eta},\qquad
                         0\le j\le D .                            \tag{3}
$$
Require $D\eta<(1/a-1)/2$. In particular $Q=o(s)$.
Consider the integers
$$
                z_t=\left\lfloor
                 \tfrac12(s+Q(t)/3)\,2^{\theta_t}\right\rfloor .
$$
For $t\in E$, (2) shows
$$
       x_t=2^i z_t+e,\qquad
        0\le i=r_t+1\le 1+\eta\log_2 s,\qquad
                          |e|\le 5\cdot2^i N^\eta.               \tag{4}
$$

## 2. Binary digits of the model

For an appropriately small fixed $\kappa=\kappa(a)>0$, put
$k=\lfloor\kappa\log N\rfloor$ with natural logarithm. Over
$0\le t<N$, the distribution of $z_t\bmod 2^k$ has total
variation distance $O(N^{-\sigma})$ from uniform, for some
$\sigma=\sigma(a)>0$. We give the changes to ROTATION, since
the perturbation in (3) need not be bounded in absolute size.

First allow any $0<\kappa\le .01$. For $1\le v\le N^{.01}$
let $W=vs/2^{k+1}$ and $R=(\log W)/\log N$. Thus
$.95\le R\le 1/a+.02$ for large s. We require a power saving
for the mean exponential of the phase
$$
                     W 2^{\theta_t}(1+Q(t)/(3s)).                 \tag{5}
$$
Use $U=\lfloor N^{.1}\rfloor$, $l=\lceil4R\rceil$ and tune
$$
     h=\frac1{U\log2}\left(\frac{l!\sqrt U}{W}\right)^{1/l}
       = N^{-\alpha},\qquad
     \alpha=.1+(R-.05)/l+o(1)\in[.28,.36].
$$
As in ROTATION §2, a convergent denominator just above
$N^{\alpha+.02}$, multiplied by the nearest integer to the
ratio of h to its rotation error, gives
$$
       1\le q\le N^{.41},\qquad q\gamma\equiv u\pmod1,\qquad
                         |u|=h(1+O(N^{-.015})).
$$
This uses $\mu(\gamma)=2$. Average (5) in the exponential sum
over translates $t+jq$, $1\le j\le U$. Discard the final $Uq$
indices and all t with $\theta_t$ within $U|u|$ of a wrap point.
By the interval discrepancy $N^{-1+o(1)}$ the total normalized
cost including the translation boundaries is $O(N^{-.16})$.

For every remaining t, (5) at the translates is $W2^{\theta_t}$
times the following function evaluated at $z=ju$:
$$
                   2^z\left(1+\frac{Q(t+qz/u)}{3s}\right).
$$
On the complex unit disk the polynomial correction is $o(1)$,
uniformly, by expanding it at t and using (3),
$N^{1+D\eta}/s=o(1)$ and $q/(N|u|)\le N^{-.2}$.
Since l is bounded in terms of a, the Taylor coefficient of
degree l is $(\log2)^l/l!+o(1)$, and the remainder after degree
l is $O_a(|z|^{l+1})$ on $|z|\le1/2$.
Consequently the degree-l polynomial in j has leading coefficient
$\xi$ satisfying
$$
               \sqrt U/3\le|\xi|U^l\le 3\sqrt U.
$$
The discarded phase error is
$O_a(W(U|u|)^{l+1})=O_a(\sqrt U\,U|u|)=O_a(N^{-.12})$.

The penultimate estimate in ROTATION §1, with l bounded,
saves a fixed power of U. Thus the normalized exponential sum
is $O_a(N^{-c_a})$ uniformly in v for some $c_a>0$.
Erdős–Turán with these frequencies saves a fixed power in
interval discrepancy. Choose $\kappa$ sufficiently small that
summing this error over $2^k$ intervals still saves a power.
The intervals are exactly those specifying $z_t\bmod2^k$,
as required.

## 3. Forcing a descent in the tested family

Decrease $\eta>0$ in terms of $a,D,\kappa,\sigma$. We may
suppose $\sigma>3\eta$, every i in (4) satisfies $i\le k/100$,
and the number of integer pairs $(i,e)$ in (4) is at most
$\exp(.004 k)$, since its log is at most
$(1+1/a)\eta\log N+O(1)$.

For a uniform k-bit residue z, consider each $2^i z+e$.
Its first i shortcut parities are fixed. After these steps
its value is $3^p z+T^i(e)$, with p the number of odd steps
taken, so the remaining $k-i$ parities are uniform by odd slope.
Hoeffding gives probability at most $\exp(-.01k)$ that the total
odd count exceeds $.60k$. A union bound gives probability
at most $\exp(-.006k)$ for any failure in this whole family.
Section 2 transfers this conclusion to the dates t at an extra
cost $O(N^{-\sigma})$ in proportion.

Choose $\eta$ small enough that both errors are $o(N^{-\eta})$.
Some $t\in E$ with $t+k\le N$ therefore has at most $.60k$
odd departures in its first k shortcuts, using (4). Expanding
the affine composition gives
$$
            T^k(x_t)\le 3^{.60k}(2^{-k}x_t+1)<s .
$$
Indeed $x_t\le s^{1+\eta}$ and $.60\log 3<\log2$, so the
last inequality holds for sufficiently small $\eta$ compared
with $\kappa a$. But these k shortcuts use at most k of the
given odd steps and the intermediate halvings never go below
the next odd state. This contradiction proves (1).

### A modular conclusion

For every fixed Q satisfying (3) the same argument gives,
uniformly over all integer residues e,
$$
  \#\{0\le t<N:x_t\le s^{1+\eta},\
       x_t-2^{r_t+1}z_t\equiv e\pmod{2^k}\}\le N^{1-\eta}.
$$
Indeed, for a single e use all the possible i but impose no size
condition on e. Agreement of residues suffices for identical
shortcut parities. Thus the modular conclusion does not assume
that Q is close to $G_t$. Here one may even replace Q by
$R(t/N,\theta_t)$ for a bivariate polynomial of bounded degree
and coefficients of magnitude at most $N^{1+D\eta}$. In §2
substitute $R(t/N+qz/(uN),\theta_t+z)$ for $Q(t+qz/u)$ on
the nonwrapping translates. Its size on the unit disk is
$O_D(N^{1+D\eta})$ as before.

## 4. Consequences for rotation order

Suppose every label is in $[s,Cs]$ for fixed C. Then $r_t$
ranges in a fixed finite set. There is $\beta>0$ such that,
for large s, the sequence of these tags in order of increasing
$\theta_t$ cannot agree, up to $N^\beta$ exceptions, with a step
function on at most $N^\beta$ intervals of $[0,1)$. Indeed such
a function $\tau$ gives $2^{-\tau(\theta)-\theta}$ of total
variation $O_C(N^\beta)$, taking values of $\tau$ in the tag
alphabet. The rotation discrepancy in absolute counts for
**every** temporal prefix is $N^{o(1)}$, by ROTATION §2.
Partial summation and (2) therefore give
$$
        G_t=t\int_0^1 2^{-\tau(z)-z}\,dz+O_C(N^{\beta+o(1)})
                    \qquad(0\le t\le N).
$$
For $\beta$ sufficiently small this contradicts (1) at degree one.

The same conclusion holds if the tags are
$\lfloor\log_2(x_t/s)\rfloor$ ordered by the **actual** phase
$\{\log_2(x_t/s)\}$. Apply the preceding argument on the first
$N'=\lfloor s^{a/2}\rfloor$ dates. The phases differ on the
circle from the nominal ones by $O(N'/s)$, and the tags agree
except at a wrap. At most
$O(N^\beta((N')^2/s+(N')^{o(1)}))$ dates can move across an
interval boundary or wrap by the same discrepancy estimate.
Take $\beta$ sufficiently small for the shorter horizon.

A different sufficient balance condition is likewise impossible.
If for each tag r there are constants $\lambda_r$ such that
for every time prefix $t\le N$ and every interval I,
$$
    \left|\#\{j<t:r_j=r,\ \theta_j\in I\}
            -\lambda_r t |I|\right|\le N^\beta,
$$
integrating the weights $2^{-r-z}$ again puts $G_t$ within
$O_C(N^\beta)$ of a straight line. This last condition uses
the time prefixes as well as the phase order. Balance only
at the final time does not supply those estimates.
