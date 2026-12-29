# An ordinary inverse tree has a signed flux with finite total variation

**Explore · PROPOSED, source-qualified.** We work on **odd positive**
integers, with $Sx=(3x+1)/2^{v_2(3x+1)}$. Kill a path on reaching 1.
Use natural logarithms. The inputs are the translated comparison
(14) of [PR 248, Renewal §7][ren], and for the exact density
normalization only, the means and positivity (2), (13) there.
All statements using those estimates inherit their proposal status.

[ren]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md

## 1. What is being tested?

For odd $y>1$ let
$$
 b_n(y)=\sum_{S^n x=y}\frac1x,\qquad
 d_n(y)=b_{n+1}(y)-b_n(y).
$$
The sum runs over odd positive $x$. One generation permits **every**
positive 2-adic valuation. The clock is the number of odd returns.
In particular $b_0(y)=1/y$. Here are the claims.

* For every $1<p\le\infty$, the norm $\|d_n\|_p$ on these sites
  converges. **Its limit is zero exactly when ordinary Collatz holds.**
  This includes nontrivial cycles however many there may be.
* A more precise statement uses the phase sums $D_{C,j}$ of §3.
  They are absolutely summable as an array over **all** components
  and phases, and
  $$
       \lim_n\|d_n\|_p=\|(D_{C,j})\|_p,\qquad
       \sum_j D_{C,j}=\frac{\log(4/3)}2\,p_C.                 \tag{1}
  $$
  Here $C$ is any failing component, and $p_C>0$ is its natural
  density among all positive starts, including even ones.
* For a concrete finite-level test one may restrict the norm at
  date $n$ to $1<y\le(3/2)^n$. This even suffices when $p=\infty$.
  One can truncate the launches as in §2, independently of $n$,
  with error smaller than every power of their inverse bit length.

These are signed cancellations. The limit is not evaluated here.
The difference $d_n$ need not be absolutely summable on the raw
integer line. Replacing it by a sum of absolute values before
transport would destroy the estimate.

## 2. Cancellation uniformly over every future date

Let $A$ send a point mass at $x$ to the point mass at $Sx$, with
zero used at 1. This acts contractively on $\ell^1$. We will
only use its action on other inputs where the individual sums are
absolutely convergent. Write $d=d_0$. Then
$$
 d(y)=\sum_{\substack{a\ge1\\2^a y\equiv1\ (3)}}
          \frac{3}{2^a y-1}-\frac1y
     =\frac{c(y)}{y}+O(y^{-2}),\qquad
 c(y)=\begin{cases}-1&y\equiv0\pmod3,\\
                     0&y\equiv1\pmod3,\\
                     1&y\equiv2\pmod3.
       \end{cases}                                           \tag{2}
$$
Indeed $x=(2^a y-1)/3$ lists the odd predecessors exactly. The
leading coefficient follows by summing over the allowed parity of
$a$. In particular $Ab_0\ll b_0$, so all finite iterates exist
pointwise, and $d_n=A^n d$ with absolutely convergent sums
at every $y$.

Let $d^{[k]}$ restrict (2) to $2^k\le y<2^{k+1}$ and
$L_k=\lfloor k/16\rfloor$. For any $B>0$,
$$
\begin{array}{ll}
 \|A^n d^{[k]}\|_1\ll_B(1+k)^{-B}
                    & (n\ge L_k),\\
 \|A^n d^{[k]}\|_\infty\ll e^{-c_0 k}
                    & (0\le n<L_k)
\end{array}                                                     \tag{3}
$$
for some $c_0>0$. Always $\|A^n d^{[k]}\|_1\ll 1$.

For the first line take the initial $L_k$ **shortcut** steps,
$T(2v)=v,\ T(2v+1)=3v+2$. If $q$ of these steps are odd
departures and $z=T^{L_k} y$, then the odd part of $z$ equals
$S^q y$ for an odd start. Thus any bounded test after $n$
returns is a bounded function of $(q,z)$, with $q\le n$ and
the test set to zero at 1.

Partition the octave into intervals of $H=2^{\lfloor k/3\rfloor}$
consecutive integers. The translated comparison [Renewal §7][ren]
gives on each interval, for any $|f|\le1$ and either $b=0,2$,
$$
 \left|\sum_{y\text{ in interval}}
      (3{\bf1}_{y\equiv b\ (3)}-1) f(q,z)\right|
           \ll_B H k^{-B}.
$$
Indeed both classes have the same joint law up to that error
in unnormalized counts, as do all three. The cutoff
$\lfloor\log_2(H)/8\rfloor$ is below $L_k$. To remove even
inputs write $y=2u$ and apply the same result on the interval
of length $H/2$ for $L_k-1$ steps, permuting the three classes.
This works for all sufficiently large $k$. Take the difference
divided by three. Freezing $1/y$ on each interval costs
$O(H2^{-k})$ in total, and the $O(y^{-2})$ term costs $O(2^{-k})$.
This proves the required total variation bound on odd inputs.
It uses the translated estimate only at the **initial** scale.

For the second line split at $r=\lfloor k/2\rfloor$ shortcuts.
If the $n$th odd return is complete by then, at each fixed target
there are at most $2^{r+1}$ possible starts by reading all binary
words of lengths at most $r$ backwards. The other starts have
at most $n$ odd departures in the first $r$ steps. The first $r$
parities over the whole octave are uniform, by the binary parity
bijection, so the latter group has exponentially small fraction.
Use $|d(y)|\ll2^{-k}$ on both parts. This proves (3).

By interpolation and the triangle inequality, for $1<p\le\infty$
and any $B>0$ we have
$$
       \sup_{n\ge0}
       \left\|d_n-A^n\sum_{k<K}d^{[k]}\right\|_p
                \ll_{p,B}(1+K)^{-B}.                            \tag{4}
$$
All constants may depend on the prior comparison. This is a
**uniform-in-time** estimate. It gives no deadline by which the
finite set of retained starts must coalesce or reach 1.

## 3. The limiting sites and the component sums

A component consists of all positive integers whose shortcut
orbits intersect a given one at possibly different dates. On
odd sites in a failing component $C$ assign a phase $j$ as
follows. Choose a reference odd $z$ and put
$$
             j(x)=b-a\quad\text{when } S^a x=S^b z.
$$
Use $\mathbb Z$ for an escape and $\mathbb Z/p\mathbb Z$
for a component with an odd cycle of period $p$. The formula
is well defined in these groups and $j(Sx)=j(x)+1$.
Two odd launches occupy the same site after some common number
of returns if and only if they have the same component and
phase. In the periodic case extend the meetings onto the cycle
and use its period. Define
$$
  D_{C,j}=\sum_{k\ge0}
          \left(\sum_{x\in C,\ j(x)=j} d^{[k]}(x)\right).       \tag{5}
$$
The inner sums are over odd sites. For each shell transport through
$L_k$ returns before collecting by component and translated phase.
The sum of the absolute values of the inner sums over $(C,j)$ is
at most $\|A^{L_k}d^{[k]}\|_1$, summable by (3). Thus (5) is
absolutely convergent **after** shell grouping, in the full array
norm $\ell^1$.

For finitely many shells, all convergent launches are eventually
killed, equal phases in the same component have coalesced, and
distinct component-phase pairs stay distinct forever. The norms
of their transported charges then equal the norms of the truncated
array. Now apply (4) and (5) to obtain the first equality of (1).
Moreover, for every fixed start $x$,
$$
                  (3/2)^{-n}(S^n x+1)\longrightarrow0.
$$
Indeed $S u+1\le(3/2)(u+1)$ and on a gap at least two the
ratio to this upper bound is at most $2/3$ for $u\ge1$.
All gaps cannot eventually equal one as this would require a
fixed positive odd integer $u$ with $u+1$ divisible by every
power of two. This proves the stated site cutoff by applying
the same finite approximation first.

For the second equality of (1), fix $C$ and let $X=2^K$. By
invariance of its indicator the truncated total is exactly
$$
 \sum_{\substack{x\ {\rm odd}\\ x\in C}}
          \frac{1}{x}\big({\bf1}_{Sx<X}-{\bf1}_{x<X}\big).
                                                               \tag{6}
$$
The label has a natural density $p_C$ by [Renewal (2)][ren].
For each fixed positive $a$, the integers with $v_2(3x+1)=a$
form one odd class modulo $2^{a+1}$. Inside this class the relative
density of $C$ is again $p_C$. Indeed $Sx$ on the class progresses
by six, and its odd part is already itself. To see the mean on
a class $r\bmod6$ with $r$ odd, use the mean on $r\bmod3$ and
remove the even terms by halving and using the mean on another
class modulo three. Those two means follow from (2) of Renewal.

For fixed $a$ the cutoff on the first term of (6) is
$x<(2^aX-1)/3$. Partial summation therefore gives the limit
$2^{-a-1}p_C\log(2^a/3)$ for that gap, with its sign.
Uniformly for $a\ge2$ the contribution is $O((1+a)2^{-a})$.
Indeed the lower endpoint for any term is at least
$\max(X,(2^a-1)/3)$, the spacing is $2^{a+1}$, and the ratio
of upper to lower endpoint is at most $2^a$. Summing gives
$p_C(2\log2-\log3)/2$. Finally $C$ contains an odd $z>1$
prime to three, and its density is at least the positive
visiting density in [Renewal (13)][ren] for $z$. This proves
the second equality and the test in §1.

## 4. Why the escape case cannot cancel itself

Here is a second proof of detection for an escaping component.
It uses (14) but neither (2) nor (13) of Renewal. Put
$$
                B_j=\sum_{x\in C,\ j(x)=j,\ x\ {\rm odd}}1/x .
$$
Then $B_j$ is uniformly bounded, tends to zero as $j\to+\infty$,
and $D_{C,j}=B_{j-1}-B_j$. In particular some phase difference
is strictly positive, since $C$ contains at least one launch.

Indeed, write $b_n=b_0+\sum_{i<n}A^i d$. For shell $k$, the
terms $i<L_k$ together have sup norm $O(L_k e^{-c_0 k})$.
The later terms come from the charge $A^{L_k}d^{[k]}$.
Each atom in this charge can reach any **nonperiodic** site at
most once. Thus at every such site the total absolute contribution
after transport of this charge, summed over the later dates,
is at most $\|A^{L_k}d^{[k]}\|_1$. This is a summable majorant.

For a fixed launch $z$ of phase $j$, the values
$b_n(S^n z)$ increase to $B_j$ by inclusion of the synchronous
meeting sets. This yields the asserted bound. For a tail of
phases $j\to+\infty$ use the same majorant and truncate to a
fixed finite set of initial shells. At $S^n z$ of phase $n+j$
the retained terms $A^i d$, $i<n$, can only come from phases
larger than $j$, eventually absent from those shells. The
$b_0$ term tends to zero as $n\to\infty$. Finally all sums over
a single phase are now absolutely convergent even without shell
grouping, and taking all predecessors gives the difference formula.
Consequently the harmonic masses of the phases have finite total
variation and tend to $p_C\log(4/3)/2$ at the **negative** end
by (1).

This proof shows the limitation of testing each fixed nonperiodic
site separately. An escaping component's nonzero difference moves
out along its orbit. Controlling that moving difference uniformly
is the unsolved part.
