# Two scales in the information of the final integer

**PROPOSED written theorem.** Let X be an integer tending to
infinity and x uniform from 1 through X. With the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$ write $P$ for the probability mass
function of $T^n x$ and set
$$
 \begin{gathered}
 L=\log_2 X,\quad \gamma=\log_2 3,\quad \mu=1-\gamma/2,\qquad
 b=\frac{L-\mu n}{(\gamma/2)\sqrt n},\quad
 \theta=\Phi(-b),\\
 S(q)=L-n+\gamma q,\qquad Q\sim\pi_n=\operatorname{Bin}(n,1/2).
 \end{gathered}
$$
Here $\Phi$ is the standard normal distribution function.
For each meeting component C let $d_C$ be its logarithmic
density. In a periodic component put $p_C$ equal to the
least shortcut period. Write $d_\infty$ for the sum of
the densities of the escaping components.

For any fixed $c>0$, uniformly at **all** dates $n\ge cL$,
the Shannon entropy in bits satisfies
$$
 \boxed{\displaystyle
    \mathsf H(P)=\mathbb E[S(Q)_+]
       +\frac{1-\theta+\theta d_\infty}{2}\log_2 L
       +o_c(\log L).}                                             \tag{1}
$$
In particular, at the nearest integer to $L/\mu$,
$$
 \mathsf H(P)=\frac{\gamma}{2\sqrt{2\pi\mu}}\sqrt L
              +\frac{1+d_\infty}{4}\log_2 L+o(\log L).             \tag{2}
$$
The first term here uses the binomial absolute moment, or
the Wasserstein central limit bound with $O(1)$ unscaled
error. At every date $n\ge 6L$ the coefficient of
$\log_2 L$ is $d_\infty/2$ with no square-root term.
Thus sublogarithmic entropy at even one such sequence
of late dates is equivalent to absence of escape.

For each fixed $r>1$ one has instead
$$
 \boxed{\displaystyle
       \sum_y P(y)^r=\theta^r
        \sum_{C\ {\rm periodic}} d_C^r p_C^{1-r}+o_c(1).}         \tag{3}
$$
In (3) we allow the little-oh constant to depend on r.
For example at the critical date two independent starts
have probability tending to **at most $1/8$** of being at
the same integer. Equality in this limiting bound is
equivalent to positive Collatz. See [MEET](MEET.md) for
the entire first meeting distribution and a version with
no common observation date specified.

These refinements of [RECOVERY](RECOVERY.md) concern an
initial interval and unmarked output. We do not establish
any value of the unknown densities here. Even assuming
convergence, (1) does not assert bounded entropy at $6L$.
The speed at which small exceptional sets reach a cycle
matters at that precision. The inputs are the signed
transport [SAMPLING (4)–(7)](../local/SAMPLING.md), the
fixed-start kernel estimate [UNWEIGHTED (4)](../local/UNWEIGHTED.md)
and the component sums [TERMINALS §5](../local/TERMINALS.md),
including their use of [Tao's Proposition 7.3](../harmonic/TAO.md).
No restriction on the size or speed of an escaping path
is needed.

## 1. A small support for the signed adjustment

First take $cL\le n\le 7L$. Use $u=\lceil2n^{1/8}\rceil$.
For $q_0$ distributed as $\pi_{n-u}$, take
$$
           Y=X3^{q_0}2^{u-n}.
$$
Let B be the average of mass $1/Y$ per integer $1\le z\le Y$
advanced by u true steps to $T^u z$. This is the positive
shorter-time term of SAMPLING. It is a subprobability,
with zero contribution from $Y<1$. Put $E=P-B$,
$R=E_+$ and $D=E_-$ entrywise. For
$$
         \mathcal A_I=\{T^j z:1\le z<2^I,\ 0\le j\le n\}
$$
the signed formula gives, for every $A>0$ and $1\le I\le n$,
$$
             \sum_{y\notin\mathcal A_I}|E(y)|
                             \ll_A I^{-A}+n^{-A}.                 \tag{4}
$$
Indeed all the terms from smaller z are supported there.
Use the uniform test estimate on positive and negative sets
separately. The total alphabet of B and P has size
$2^{O_c(n)}$ by the one-step growth bound.

For a subprobability M write $H(M)=\sum_y M(y)\log_2(1/M(y))$
with zero terms omitted. Take $I=\lceil n^{1/8}\rceil$.
Since $D\le B$, the mass of D on $\mathcal A_I$ is at most
$$
     \Pr(1\le Y\le n^3 2^{I+u})+O(n^{-2})
                       \ll (I+u+\log n)/\sqrt n .
$$
At most $2^u|\mathcal A_I|$ integers can give outputs in
that set, and we used the binomial point bound.
The entropy of mass w on at most M symbols is at most
$w\log_2(M/w)$. Apply this first on $\mathcal A_I$, then
off it with (4). We obtain $\|D\|_1=o(1)$ and $H(D)=o(1)$.
Since $P+D=B+R$, the chain rule with a binary label gives
$$
                        H(P)=H(B)+H(R)+O(1).                     \tag{5}
$$
This step avoids applying continuity of entropy on an
exponentially large alphabet with a qualitative error.

## 2. Entropy of the shorter run

Record the additional grade during the u true steps,
so the total is q. For $S(q)>10u$ the joint weights of
q and final integer y in B are, to negligible total error,
$$
     \frac{\mathbf1_{1\le y\le 2^{S(q)}}}{2^{S(q)}}D_{n,q}(y),
  \qquad
     D_{n,q}(y)=\sum_{|w|=u}\pi_{n-u}(q-d(w))\,3^{d(w)}2^{-u}
                   \mathbf1_{y\equiv c_w\bmod 3^{d(w)}}.          \tag{6}
$$
This is [INTERVAL (4)](INTERVAL.md). Each last word w of
grade d maps one binary class onto one class $c_w$ modulo
$3^d$, translating the real interval by at most $2^u$.
The endpoints cost at most $O(2^u 3^u/2^{10u})$ per grade
after summing over words. We use negligible for errors
smaller than every inverse power of n. They also cost
negligibly in entropy on our alphabet by the mass bound
in §1 applied to each side of the difference.

Outside these grades B has negligible **entropy** in the
sense $o(1)$. Indeed a contributing Y then satisfies
$1\le Y\le 2^{11u}$, of probability $O(u/\sqrt n)$,
and the resulting number of pairs is at most
$(n+1)2^{12u}$. The same estimates give
$\|B\|_\infty=o(1)$ since the high-grade formula has
$D_{n,q}\le3^u$ and only $n+1$ grades.

The densities in (6) average to $\pi_n(q)$ over the
common period $3^u$. We need a bounded mean entropy
deficit. With $\langle\cdot\rangle$ denoting that period
average, we claim
$$
     \sum_q\left\langle D_{n,q}\log_2
                  \frac{D_{n,q}}{\pi_n(q)}\right\rangle=O(1).
                                                                    \tag{7}
$$
To check this take the joint probability of q and a trit
residue r with mass $3^{-u}D_{n,q}(r)$. The left side is
the entropy deficit of the marginal residue relative to
uniform plus its mutual information with q. The latter is
at most $H(\pi_n)-H(\pi_{n-u})=O(1)$ since, given w and r,
the other $n-u$ bits still give an independent fair grade.
Here one may use Stirling's formula or the elementary
bounds $\tfrac12\log_2 n+O(1)$ from the maximum binomial
mass and the variance bound on entropy.

The marginal density $D_u=\sum_qD_{n,q}$ depends only on u.
The successive densities satisfy
$$
       \langle |D_{k+1}-D_k|\rangle_{3^{k+1}}\ll_A k^{-A}
                                         \quad\text{for every A}.
$$
This follows by summing [RECOVERY (6)](RECOVERY.md) over
grades with $L'=k^8$, cutoff k and any permitted intermediate
date there. Equivalently use INTERVAL on the auxiliary
long interval there with cutoffs k and $k+1$. Lifting
$D_k$ to the next period preserves its entropy deficit.
Changing it by sum norm $\delta$ in probabilities changes
that deficit by at most $O(k\delta+\delta\log(2/\delta))$
by §1 and the common part decomposition, including the
binary label entropy. These increments are summable,
giving (7).

Evaluate the entropy of (6) by periodic averaging. All termwise
errors from partial periods are negligible since $3^{2u}2^{-10u}$
is exponentially small in u and a nonzero density is at
least $2^{-n}$. Each summand in (7) after averaging over r
is nonnegative. The joint entropy is therefore
$$
     \sum_{S(q)>10u}\pi_n(q)\left(S(q)+\log_2(1/\pi_n(q))\right)
                              +O(1).
$$
Forgetting q costs only $O(1)$ bits. In (6) the integer
$k=q-\lfloor\log_3(y2^n/X)\rfloor$ is nonnegative and its
tail at $k\ge a$ has mass at most $3^{1-a}$ plus negligible
error by periodic averaging on the shorter interval in y.
There are only $O_c(n)$ possible k. The unary description
of k has bounded mean length and recovers q given y.
This applies to the high grades, and one binary label and
the previous bound for the low grades suffice for all of B.

The missing positive S terms cost $O(u^2/\sqrt n)$. For the
log probability use that
$\log_2(1/\pi_n(q))-\tfrac12\log_2 n$ is bounded below and
has bounded mean, hence has bounded absolute mean.
The binomial central limit theorem with $O(n^{-1/2})$
distribution error yields
$$
              H(B)=\mathbb E[S(Q)_+]+
                     \tfrac{1-\theta}{2}\log_2 L+O_c(1).          \tag{8}
$$

## 3. A finite number of trajectories at a time

Let $E_I$ be the signed forcing [SAMPLING (4)](../local/SAMPLING.md)
with $1\le z<2^I$ in place of its full x sum, and let
$R_I=(E_I)_+$. By SAMPLING (7),
$$
               \|R-R_I\|_1\le\|E-E_I\|_1
                               \ll_A I^{-A}+n^{-A}.              \tag{9}
$$
Use a **fixed** I first. All assertions for this fixed
truncation still apply after advancing its signed measure
by any additional $h\ge0$ steps and then taking the positive
part. We describe the resulting estimate explicitly to
avoid any entropy continuity assumption at late dates.

In the notation of [UNWEIGHTED §2](../local/UNWEIGHTED.md)
write $\lambda=\log3,\ \nu=\mu\log2,\ N=L/\mu,\ J=n-N$,
where unmarked logs are natural. Let
$$
  K(j)=\frac{2\nu}{\lambda\sqrt N}
       \phi\left(\frac{2\nu(j-J)}{\lambda\sqrt N}\right),\qquad
                  u\le j<n .
$$
Its sum is $\theta+o(1)$ by SAMPLING, its maximum and
variation are $O_c(n^{-1/2})$. The coefficient at
$T^{j+h}z$ for each fixed z is, with $o_z(1)$ error
in sum norm over j,
$$
 \frac{K(j)}{\nu}
 \left[
   \frac{3\mathbf1_{z\equiv2\ (3)}}{2z-1}
      B_*(\alpha(n-j)-\log_3 X+\log_3(z-1/2))
   -\frac1{2z}B_*(\alpha(n-j)-\log_3 X+\log_3 z)
 \right],                                                        \tag{10}
$$
where $\alpha=\log_3 2$, $\phi$ is the standard normal
density and $B_*(s)=(3\lambda/2)3^{s-\lceil s\rceil}$.
This is UNWEIGHTED (4). Its local limit proof works for
all $cL\le n\le7L$ exactly as in SAMPLING (6). Restrict
to $|j-J|\le D\sqrt N$ before replacing the binomial mass.
Within this window $n-j=N+O_D(\sqrt N)$, even if J is
far from zero. Outside it the summed error tends to zero
as D increases, using the bound in SAMPLING (5) first at
each fixed grade shift, then summing the geometric tail.

For each fixed z the signed sum of (10) therefore equals
$$
      \theta\,b_z/\nu+o_z(1),\qquad
      b_z=3\mathbf1_{z\equiv2\ (3)}/(2z-1)-1/(2z).
$$
Indeed $B_*$ is bounded Riemann integrable of mean one
under an irrational rotation, uniformly over the initial
phase. On each arithmetic progression of a fixed step p
the weighted average gives $1/p$ of the total kernel mass
up to $o_p(1)$. Freeze K on blocks of length $\lfloor
n^{1/4}\rfloor$ at total cost bounded by this length
times its variation, then use uniform rotation averaging
on each progression. This also proves the assertion if
one or both boundary blocks are partial, by the maximum
bound. On a periodic component the trajectory from z
is eventually on its cycle, since u tends to infinity.
Thus the signed contribution is uniform on the cycle up
to $o_z(1)$ in sum norm, independently of h.

On an escaping component there is no repeat on a trajectory.
For fixed I the sum of (10) on these components therefore
has maximum absolute entry $O_{I,c}(1/\sqrt n)$. Its
absolute mass outside the union of
$$
       \{T^{j+h}z: |j-J|\le D\sqrt N,\ u\le j<n\},
                            \qquad 1\le z<2^I ,
$$
is bounded by a quantity tending to zero with D uniformly
as $n\to\infty$. This union has size $O_{I,D,c}(\sqrt n)$,
and the entire support has size at most $n2^I$.

For clarity write $\widetilde M$ for pushforward of a
measure M by $T^h$. The signed errors in (9), (10) do
not increase. As $I\to\infty$ the component sums
$\sum_{z<2^I:z\in C}b_z/\nu$ tend to $(d_C)_C$ in sum norm
by TERMINALS §5. Hence the signed measure $\widetilde E$
on periodic components satisfies
$$
       \left\|\widetilde E|_{\rm periodic}
               -\theta\sum_{C\ {\rm periodic}}d_C U_C\right\|_1
                    =o(1),                                       \tag{11}
$$
where $U_C$ is uniform on the actual cycle. On escaping
components the corresponding total signed mass is
$\theta d_\infty+o(1)$ and the maximum absolute entry tends
to zero. These conclusions hold uniformly in h. The negative
mass of $\widetilde E$ is at most $\|D\|_1=o(1)$, so all
these statements apply to its positive part as well.

## 4. Entropy of the residual term

Put $R(h)=(\widetilde E)_+$ and $R_I(h)=(\widetilde E_I)_+$.
On its support of size at most $n2^I$, the $o_I(1)$ errors
in (10) cost $o_I(\log n)$ in entropy. For fixed I,
the positive part of the displayed approximation in (10),
summed over z and j **before** clipping, has entropy
$$
           \tfrac12\log_2 n\ \times\
             \text{its mass on escaping components}
                           +o_I(\log n).
$$
For the lower bound use the maximum entry on escaping
components. For the upper bound use the window of size
$O_{I,D,c}(\sqrt n)$ there and then let D grow. The periodic
part uses finitely many states for fixed I. The calculation
works for positive measures of bounded total mass, including
slight excess above one. Equivalently divide by a fixed
common bound, incurring only bounded terms after rescaling.

Here is the error estimate on removing I. On
$\widetilde{\mathcal A}_I=T^h(\mathcal A_I)$ both sides
of the difference have an unmatched mass
$O_A(I^{-A}+n^{-A})$ by (9), with entropy bounded by
$$
   O_A(1+(I^{-A}+n^{-A})(I+\log n)).
$$
On each successive layer
$\widetilde{\mathcal A}_{l+1}\setminus\widetilde{\mathcal A}_l$,
$I\le l<n$, use (4) for the mass of $R(h)$ there,
at most $O_A(l^{-A}+n^{-A})$. The log cardinality is
$O(l+\log n)$. Summing these entropy bounds with $A>4$
costs $O_A(1+I^{1-A}\log n)$, since $w\log(1/w)\ll\sqrt w$
for small w. The remaining mass costs $o(1)$ on the full
alphabet by (4) at $l=n$. The common part argument of
§1 now gives, on letting I increase after n,
$$
                  H(R(h))=\tfrac12\theta d_\infty\log_2 L
                                        +o_c(\log L).             \tag{12}
$$
All the bounds are uniform in h.

Take $h=0$ to conclude (1) from (5), (8), (12). For (3)
use (11), $\|B\|_\infty=o(1)$ and vanishing maximum on
escaping components. Indeed adding a bounded-mass term
with maximum tending to zero changes the r-th power
sum by $o(1)$ by the triangle inequality in $\ell^r$.
A signed error tending to zero in sum norm has that same
property.

Finally for dates beyond $7L$ use the construction at
$n_0=\lceil6L\rceil$ and advance by the remaining time h.
At $n_0$ the mass of B is exponentially small in L since
$Y\ge1$ requires a linear binomial deviation. Its entropy
remains negligible under any deterministic pushforward.
Use (11), (12) at $n_0$ with this h. At both dates
$\theta=1+o(1)$ and the positive part expectation in (1)
is exponentially small by the same tail bound. This proves
the uniform claims.
