# Critical window for alignment and synchronous meeting

**PROPOSED written theorem, source-qualified.** On the adjacent
pairs of [MEETING](MEETING.md) we determine the transition over
the $\sqrt n$ dates around the critical time. We use
[LAGS](LAGS.md), [ENTRANCE](ENTRANCE.md), [DYADIC §1](DYADIC.md),
[BLOCKLAW §1](BLOCKLAW.md), [AFFINE][A], [RECORD_CONES][R]
and the inputs there. A useful ingredient is an atomless
ordinary distribution of paths entering a fixed finite target
from its inverse tree. It rules out direct alignment a long
time before either trajectory has descended to that target.

## 1. Formulas

Use [LAGS §1](LAGS.md), including the sets $A_j$ of distinct
(count, state) pairs, the extra-step lag $D_j$, the densities
$p_C$ and sums $P_2,E_2$ of their squares in the cyclic and
escaping classes. Recall that the input a is uniform on the
integers in $[2^n,2^{n+1})$ and the other start is $a+1$.
Put $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Suppose
$$
           (L-n/\mu)/\sqrt n\longrightarrow \lambda\in\mathbb R.
$$
Let Z be centered normal of variance $1/(8\mu)$ and let V
independently have density $2\mu v\exp(-\mu v^2)$ on $v>0$.
Write
$$
              U_-=Z-V/2,\quad U_+=Z+V/2,\qquad
          \alpha=\mu\lambda/\gamma,\quad \beta=\mu s/\gamma .
$$
At any fixed $s>0$ we have
$$
 \boxed{\begin{aligned}
      \lim_n\Pr\{D_L\le s\sqrt n\mid A_L\}
       ={}&P_2\Pr\{U_-\le\alpha,\ U_+\le\alpha+\beta\}\\
          &+E_2\Pr\{U_-\le\alpha,\ V\le\beta\}.
 \end{aligned}}                                                     \tag{1}
$$
Taking the event $D_L<\infty$ gives the same formula
with the second inequality in each probability deleted.
For **no extra steps**, the formula is instead
$$
 \boxed{\displaystyle
     \lim_n\Pr\{T^L a=T^L(a+1)\mid A_L\}
        =\Pr\{U_+\le\alpha\}
                         \sum_{C\ \mathrm{cyclic}}p_C^2/d_C ,}     \tag{2}
$$
where $d_C$ is the shortcut period. We may condition on
$A_\infty$ throughout by [MEETING (1)](MEETING.md).

In particular at $L=\lfloor n/\mu\rfloor$ the coefficient
in (2) is $(1-1/\sqrt2)/2$. Indeed for standard normal
distribution function $\Phi$ it equals
$$
       \int_0^\infty 2r e^{-r^2}\Phi(-\sqrt2\,r)\,dr
                          =\tfrac12-\tfrac1{2\sqrt2}
$$
by one integration by parts. Equality probability tending
to $(1-1/\sqrt2)/4$ at this date is therefore equivalent
to universal convergence by MEETING. Failure forces a loss
of at least $(1-1/\sqrt2)p/12$ for failure density p. We
do not establish the matching lower bound for success.

## 2. Atomlessness of the path into a finite target

Take S to be a cycle, or a singleton on an escaping ray.
Let $\tau_S(x)$ be the first visit time, infinite for
nonvisitors, and let
$$
     B_K(S)=\{b:\tau_S(b)=K\},\qquad
     H_b=\{x:T^i x=b\text{ for some }i\ge0\}.
$$
For $K\ge1$, $B_K(S)$ has at most $2^K |S|$ elements,
all noncyclic and at least three. The sets $H_b$ for these
b are disjoint. In fact if $x\in H_b$, then the first visit
to S is exactly K steps after the unique visit to b.
We claim that their **natural** densities $d_b$ exist and
$$
          \max_{b\in B_K(S)} d_b\longrightarrow0
                         \qquad(K\to\infty),                      \tag{3}
$$
taking an empty maximum to be zero.

For clarity use the score $R_t=22t-35Q_t$ and write
$\mathcal R_z$ for the strict record cone ending at $z\ge3$
in [RECORD_CONES][R]. On any path ending at its first visit
to a fixed noncyclic $b\ge3$, take the first maximum of the
score over all dates **through** that visit and call its
state z. The path to z is strict. Moreover $H_b$ is a
disjoint union of full $\mathcal R_z$ for those z visiting
b with score increments nonpositive from z through that
visit. Indeed b cannot occur earlier and also later since
it is noncyclic. This also verifies the first-maximum rule
for any path in one of the listed cones.

Only $O_b(2^{u h})$ such z are possible on $[2^u,2^{u+1})$
for some $h<1$. In fact halving is the fastest decrease,
so for $m=u-O_b(1)>0$ all steps through date m from z
precede b. At least $22m/35$ departures are odd by
maximality. Each word gives one residue modulo $2^m$,
and the binomial tail gives the claimed bound, for example
with any h between the binary entropy of $22/35$ and one.
Now [RECORD_CONES (3)][R] gives each cone its natural
density and bounds its count through X by $O(X/z)$
uniformly. The summable tail proves existence of $d_b$.

For the uniform assertion (3), redo the maximum selection
on paths visiting S, now over dates **strictly before**
the visit. Exclude inputs in S itself. We still have
$z\ge3$, and the same argument with $\max S$ bounding the
target shows the selected z are tight, uniformly in X
for counts divided by X. Each selected prefix is in
$\mathcal R_z$, which suffices even if part of the cone
has not been selected. Given an error allowance, retain
only finitely many z. For one such z the number $l=\tau_S(z)$
is fixed. When $K>l$, the event $H_b$ for a specified
$b\in B_K(S)$ requires that the last $K-l$ steps into z
come from b. This prescribes **one** outward inverse word
of length $K-l$ if possible at all.

For a fixed z, bound the upper logarithmic density of the
part of its strict cone with outward prefix w. In the
notation of [DYADIC §1](DYADIC.md) the bound is
$$
                  C_z\,\Pi_{z,0}([w]) .                            \tag{4}
$$
Indeed at length t with j odds the source x satisfies
$$
     x\ge c_0 z\,2^t3^{-j}
            \ge c_0 z\,2^{(1-22\gamma/35)t}
$$
by [RECORD_CONES §1][R], with positive exponent. For
$x\le X$ only $O_z(1+\log X)$ lengths occur. The sum of
$1/x$ at each length is bounded by $1/(c_0 z)$ times the
raw mass with prefix w, using weights $3^j2^{-t}$. These
masses converge to the cylinder mass in (4). Summing over
lengths and dividing by $\log X$ gives the bound by Cesàro
convergence, with the natural logarithm in the density.
At a nonunit the limiting mass is zero. At a unit the
normalized law is $P_z^\circ$ by DYADIC. The single-date
law of [BLOCKLAW §1](BLOCKLAW.md) bounds the maximum
probability of any one odd count at length r by
$O(r^{-1/2})$. Consequently the maximum cylinder mass at
length r tends to zero.

Natural density implies the same logarithmic density by
partial summation, and the uniformly small omitted count
has correspondingly small upper logarithmic density. Thus
(4) on each of the finitely many retained z gives (3)
upon sending K to infinity and then removing the truncation.
In particular $\sum_{b\in B_K(S)} d_b^2\to0$ by disjointness.


## 3. Joint grade and arrival laws on the surviving pairs

Use $J=\lfloor cn\rfloor$ with $1<c<1/\mu$, $w=1-\mu c$.
Write $a_i$ for the two starts and put
$$
         u_i=(Q_J(a_i)-J/2)/\sqrt n,\qquad
       u_-=\min_i u_i,\quad u_+=\max_i u_i .
$$
Take n to infinity first and then c up to $1/\mu$.
Conditional on $A_L$, the law of $(u_-,u_+)$ restricted to
both starts in a fixed component C converges in these
successive limits to
$$
                         p_C^2\,\mathcal L(U_-,U_+).               \tag{5}
$$
For cyclic C this law splits equally over the $d_C$
possible relative phases. For either class (5) also holds
with the restriction replaced by both starts in $H_b$
from §2 and coefficient $d_b^2$.

Here are the details extending [LAGS (4)](LAGS.md).
First condition on $A_J$, interchangeable with $A_L$ in
the successive limits by [MEETING (1)](MEETING.md) and
[PRECRITICAL (1)](PRECRITICAL.md). In LAGS §2 retain a
bounded continuous test of the two sorted positions on
the rectangles, initially compactly supported away from
the diagonal. The full-cell factor $K_C(v,c)$ is unchanged
since the common octave log still has ratio w to n and
the gap v is the only argument of the limiting covariance.
On a cyclic component we may also insert any nontrivial
character of the relative phase as in LAGS §5. Its
corresponding factor $p_C\operatorname{erfc}(\sqrt{\mu/w}\,v)$
vanishes for $v>0$ as c approaches $1/\mu$.

For $H_b$ its indicator is invariant above b and has the
mean established in §2, as required by [AFFINE (1)][A].
We justify reading it from the representatives. With
probability tending to one on $A_J$, both true paths
remain above b through J and for $\lfloor w n/4\rfloor$
additional steps. Indeed $T^t a_i\ge2^{n-t+\gamma Q_t(a_i)}$.
On a fixed mesh of dates up to J including J and zero,
each separated by at most $wn/4+1$, the centered counts
are $O_{\Pr}(\sqrt n)$ on $A_J$. At positive mesh fractions
this follows directly from the retained-prefix convergence
of [PRECRITICAL §§2–3](PRECRITICAL.md), choosing the initial
cut smaller than all these fractions, and bounding
$\Pr(A_m)/\Pr(A_J)$ for that cut as in LAGS §3.
At those mesh points the states thus have log size at
least $wn-o_{\Pr}(n)$, and halving covers the remaining
dates. The representatives also stay above b up to the
joining deadline, by their size $2^{wn+O(\sqrt n)}$ on
bounded rectangles. Hence the same joining argument gives
the full-cell coefficient in LAGS (4) with $p_C$ replaced
by $d_b$.

Now retain the center through the Brownian calculation.
At duration $t=c-\eta$ from the initial cut
$m=\lfloor\eta n\rfloor$ the Brownian center and gap are
independent before killing. The center has variance $t/8$
and the killing involves only the gap. If x is the starting
scaled gap and y the starting centered average, the positive
gap density is $p_t(v-x)-p_t(v+x)$ as in LAGS §2. Its
product with the center density has expansion in sum norm
$$
           x\,\frac{4v}{t}p_t(v)\,\varphi_{t/8}(z)
                                  +O(x^2+y^2),                    \tag{6}
$$
where $\varphi_b$ denotes the centered normal density of
variance b. This follows by Taylor expansion and integrable
Gaussian derivatives, or by [ENTRANCE §3](ENTRANCE.md).
The scaled remainder averaged on $A_m$ is $O(\sqrt\eta)$
by ENTRANCE (6). The same normalization as in LAGS (4)
therefore gives center density $\varphi_{c/8}$ independent
of the positive gap law there. For the unrestricted mark
the resulting law integrates to one. Domination removes
the compact truncations also for the restricted and complex
marks. Taking c up to $1/\mu$ and applying finite Fourier
inversion in the cyclic case proves (5).

Let S be the cycle if C is cyclic, or a site sufficiently
far along a fixed ray if C escapes. On the event of both
starts in C, write $h_i=\tau_S(a_i)$, $h_-=\min h_i$ and
$h_+=\max h_i$. For each prescribed positive tolerance and
error probability, S may be chosen so that in the successive
limits, except on at most the allowed conditional probability,
both times are finite and
$$
       \max_i\left|\frac{h_i-n/\mu}{\sqrt n}
                    -\frac{\gamma}{\mu}u_i\right|
                     \ \text{is within the tolerance}.           \tag{7}
$$
For escape use [LAGS §3](LAGS.md), (8) there, **without**
requiring those visits to precede L. For cycles a first
visit to the cycle has that same octave clock bound. Indeed
the first-maximum selection strictly before S in §2 is tight
and each retained z adds a fixed time to the Gaussian record
clock of [RECORD_CONES (3)][R]. The representative visits
in this case are the first visits, since the true and
representative states are above $\max S$ through their
joining deadlines as just shown. For each representative
the absolute arrival time is thus
$$
   J+N_i/\mu+O(H\sqrt{N_i}),\qquad
   N_i=wn+\gamma\sqrt n\,u_i+O(\epsilon\sqrt n+1)
$$
with the octave notation and mesh $\epsilon$ of LAGS §3.
Choose H there before sending w down to zero. The error
after scaling in (7) is $O(\epsilon+H\sqrt w)+o(1)$ on
bounded rectangles, proving the assertion in the stated
order of limits.

## 4. First alignment and the lag

For fixed S and K suppose both first visits occur at least
K dates after L. A finite lag at L forces both paths to
pass through the same b in $B_K(S)$. Indeed an alignment
of one path with the other endpoint must occur before
its first visit to S. A cycle cannot be left, and an
escaping site cannot be visited twice. From alignment
onward the two paths have identical remaining words to S.
By (5), taking the union over that finite set gives
$$
 \limsup_n\Pr\{ D_L<\infty,\quad
             L+K\le h_-\le h_+<\infty\mid A_L\}
              \ \le\sum_{b\in B_K(S)} d_b^2 .                     \tag{8}
$$
The right hand side tends to zero by §2. In particular,
when both arrival times exceed L by a positive multiple
of $\sqrt n$, even an unbounded search for a lag contributes
negligibly.

If $h_-\le L$ and C is cyclic, we have deterministically
$$
                   (h_+-L)_+\le D_L\le (h_+-L)_++d_C .
$$
One arm is on the cycle and the other must get there,
after which fewer than $d_C$ more steps suffice. With
$h_-\le L$ and an escaping S reached by both starts the
lag is exactly $h_+-h_-$. Advancing the later-arriving
arm by this amount matches the earlier one on the ray.
Uniqueness follows since no site can recur. Finally for
synchronous equality in a cyclic component, either both
arms have entered and the relative phase is zero, or
they have equal first-entry times after L. Equal arrival
times have negligible probability by (5),(7) and the
continuous gap law. The same argument removes synchronous
equality on escaping components.

Combine these comparisons with (5)–(8). In using (8)
first choose S for a desired error in (7), then take K
large for that fixed S before taking the large-n limit.
All the scaled thresholds in (1),(2) have zero boundary
mass because $(U_-,U_+)$ has a density. One may therefore
enlarge and shrink the thresholds by the tolerance in
(7) and then let that tolerance and the exceptional
probability tend to zero. This gives (1),(2) for each
fixed component with coefficient $p_C^2$ and the stated
phase factor where applicable. A finite lag requires
membership in the same component. The omitted components
after a finite truncation contribute at most the square
of their total density in the limit by LAGS §4. This
proves the formulas.

[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

