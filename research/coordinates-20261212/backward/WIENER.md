# An exponential saving in the Fourier one-norm of terminal parity

**PROPOSED written theorem.** The only external input for §§1–4
is a scalar synchronization bound. It follows, for example, from
[PR231, PAIR](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md).
The saving here is relative to the square-root scale for the
Fourier one-norm. No exponential bound on an individual Fourier
coefficient is asserted.

Use the shortcut $T(2n)=n$, $T(2n+1)=3n+2$ on all integers.
Write $Q_t$ for the number of odd departures through t steps
and set
$$
 f_{t,q}(x)=1_{Q_t(x)=q}(-1)^{T^t x},\qquad
             f_t(x)=\sum_{q=0}^t f_{t,q}(x).
$$
Use the cyclic group of order $2^{t+1}$, with Fourier transform
$\widehat f(k)=\mathbb E_x f(x)\exp(-2\pi i kx/2^{t+1})$.

There exist absolute $C<\infty$, $0<\rho<1$ such that
$$
 \boxed{\quad
   \sum_k |\widehat f_t(k)|
       \ \le\ \sum_{q=0}^t\sum_k |\widehat f_{t,q}(k)|
                  \ \le\ C\rho^t 2^{t/2} .
 \quad}                                                          \tag{1}
$$
A consequence for affine pair correlations, uniformly in the
translation, is given in §5.

The main point is contraction in a norm that takes the Euclidean
norm on short blocks of adjacent grades and **sums** those norms.
This avoids a critical loss. The contraction holds for every
fixed input vector on one block, averaged over lifts, which
suffices for iteration. We do not need the average of a supremum
over the input vectors.

## 1. Matrices indexed by the initial and terminal grades

Write $G=\mathbb Z[1/3]$. Work with characters
$\chi:G\to\mathbb S^1$, written multiplicatively. For $M=2^m$
and a character u, use the uniform distribution on the M lifts
$\chi^M=u$. To see the lift description directly, prescribe one
of the M roots of $u(1)$ as $\chi(1)$. At each step
$\chi(3^{-j-1})$ must be a cube root of $\chi(3^{-j})$ and have
M-th power $u(3^{-j-1})$. Exactly one of the three roots works
since M is coprime to three. The quotient $G/MG$ is cyclic of
order M, and the lifts are translates by its characters. In
particular for each integer e the number $\chi(3^{-e})$ is
uniform over the roots of $u(3^{-e})$, and
$$
   \mathbb E\chi(h)=
       \begin{cases}u(h/M)&h\in MG,\\0&\text{otherwise}.\end{cases}   \tag{2}
$$

For a chronological word w of m parities write $q(w)$ for
its ones and $c_w$ for the integer in the affine formula
$$
                    T^m x=(3^{q(w)}x+c_w)/M.
$$
Each word occurs on a single residue class $r_w$ modulo M,
satisfying $r_w\equiv-3^{-q(w)}c_w\bmod M$. This follows
by lifting one more bit, which flips the next parity because
the slope in the fresh digits is odd. Define a matrix with
integer row and column indices by
$$
      P_m(\chi)_{e,p}=M^{-1/2}
                     \sum_{w:\ q(w)=p-e}\chi(3^{-p}c_w).           \tag{3}
$$
It maps finite vectors to finite vectors. Concatenating w
and z gives $c_{wz}=3^{q(z)}c_w+2^m c_z$, hence
$$
                P_{m+n}(\chi)=P_m(\chi)P_n(\chi^{2^m}).            \tag{4}
$$

## 2. An energy identity uniform over terminal vectors

Fix any finite complex vector v of Euclidean norm one and put
$W=P_m(\chi)v$. The character u and v are fixed before lifting.
For $d\ge1$ let $A_d(m)$ be the probability on a uniform m-bit
prefix x that $x,x+d$ have **not** agreed in both count and
state at date m. This event only tests that prefix. Then
$$
 \mathbb E\sum_e |W_e|^2=1,\qquad
 \mathbb E\sum_e |(1-\chi(d3^{-e}))W_e|^2\le4A_d(m).              \tag{5}
$$
In fact expand
$\mathbb E\sum_e\overline{\chi(d3^{-e})}|W_e|^2$
allowing $d=0$. A pair w,z in columns $p,p'$ has character
argument
$$
            h=3^{-p}c_w-3^{-p'}c_z-d3^{-e},
       \qquad p=e+q(w),\quad p'=e+q(z).
$$
The condition $h\in MG$ from (2) says exactly that
$r_z\equiv r_w+d\bmod M$. Fix w and this unique z. As e ranges,
p ranges over all integers, and $p'=p+q(z)-q(w)$ is a translate.
Consequently
$$
        \left|\sum_p v_p\overline{v_{p'}}\,u(h/M)\right|\le1
$$
by Cauchy–Schwarz. If $r_w,r_w+d$ agree in count and state,
then $q(w)=q(z)$ and $c_z=c_w-3^{q(w)}d$, so the sum equals
one. This uses the actual shifted input, including a possible
carry beyond the prefix. Averaging over w gives the first
part of (5) at zero. At positive d the real part of the
expansion is at least $1-2A_d(m)$, proving the second part.

We need only
$$
      \max_{1\le d\le m^2} A_d(m)
                   \ll \sqrt{\log m/m} \qquad(m\ge2).              \tag{6}
$$
Here is a derivation from PAIR (1) and (3) with exponent $1/2$.
After $j=\lceil C_1\log m\rceil$ steps the square root of
the absolute normalized offset has bounded mean by the contraction
there, taking $C_1$ large. Each arm has a binomial odd count,
so the mean absolute count difference is $O(\sqrt j)$.
Restart on each prefix and apply PAIR (1) with $m-j$
remaining steps. This proves (6) for large m, which suffices.

## 3. A strict contraction after blocking

Take m large and put
$$
       H=m^2,\qquad k=\lceil(\log m)^2\rceil.
$$
Partition the integer indices into consecutive blocks
$I_j=[jk,(j+1)k)\cap\mathbb Z$. Define
$$
        \|W\|_{\rm block}=\sum_j\|1_{I_j}W\|_2.
$$
Suppose v as in §2 is supported on one block. There are at
most $m+k$ possible rows of W. Call row e near if
$\chi(3^{-e})=\exp(2\pi i\theta)$ with
$\operatorname{dist}(\theta,\mathbb Z)<1/H$. Its probability
is at most $2/H+2/M$. By summing the individual one-norms
and applying Cauchy–Schwarz to rows and probability,
$$
         \mathbb E\|W_{\rm near}\|_{\rm block}
               \le \sqrt{(m+k)(2/H+2/M)} .                        \tag{7}
$$
For a remaining row the modulus of the average of
$\chi(d3^{-e})$ over $1\le d\le H$ is at most $1/2$ by
geometric summation. Thus the average of
$|1-\chi(d3^{-e})|^2$ is at least one, and (5)–(6) give
$$
         \mathbb E\|W_{\rm far}\|_2^2\ll\sqrt{\log m/m}.             \tag{8}
$$

Call a row central if for **some** p in the original block
$$
                     |p-e-m/2|\le3\sqrt{m\log m}.
$$
The central rows meet $O(1+\sqrt{m\log m}/k)$ blocks.
Cauchy–Schwarz and (8) show that the expected block norm on
central far rows is at most
$$
              C(1+\sqrt{m\log m}/k)^{1/2}(\log m/m)^{1/4}
                                  =o(1).                         \tag{9}
$$
For each entry $\mathbb E |P_m(\chi)_{e,p}|^2=
2^{-m}\binom m{p-e}$ by (2) and uniqueness of the residue
for a given word. On the noncentral rows use
$$
    |W_e|^2\le k\sum_{p\in\operatorname{supp}v}
                                  |v_p|^2 |P_m(\chi)_{e,p}|^2.
$$
Summing the expectations and using the binomial tail bound
costs at most $2k m^{-18}$. The expected block norm there is
at most $\sqrt{2(m+k)k m^{-18}}$.

Fix one m so large that these bounds give
$\mathbb E\|W\|_{\rm block}\le1/2$. The choices are uniform
in the location of the block, v and u. Keep this partition at
all lengths. By the triangle inequality over the input blocks,
for every finite v we have
$$
    \mathbb E_{\chi^{2^m}=u}\|P_m(\chi)v\|_{\rm block}
                   \le\tfrac12\|v\|_{\rm block}.                  \tag{10}
$$
For a remainder of length $r<m$ a bounded factor in place
of $1/2$ suffices. On one input block use the first part
of (5) and at most $m+k$ rows, then sum over input blocks.

## 4. Iteration and terminal parity

Under a uniform lift of depth $m+n$,
$\eta=\chi^{2^m}$ is a uniform lift of depth n. Given
$\eta$, the remaining m-bit lift $\chi$ is uniform. In
(4) the vector $P_n(\eta)v$ is then fixed, exactly the
order of conditioning needed for (10). By iteration,
for some $C_2<\infty$, $0<\rho_0<1$,
$$
           \mathbb E_{\chi^{2^t}=u}\|P_t(\chi)v\|_{\rm block}
                           \le C_2\rho_0^t\|v\|_{\rm block}.       \tag{11}
$$
In particular the mean absolute value of any single entry has
this bound with unit input norm.

For $M=2^t$ and odd $k\bmod 2M$ let
$\chi_k(h)=\exp(2\pi i k[h]_{2M}/(2M))$ where $[h]_{2M}$
is reduction in $G/(2M)G$. These are the M lifts of the
parity character $u(h)=(-1)^{[h]_2}$. The functions $f_{t,q}$
change sign under $x\mapsto x+M$, so the even frequencies
vanish. On the prefix r of a word w of grade q we have
$$
       (-1)^{T^t r}\overline{\chi_k(r)}=\chi_k(3^{-q} c_w),
$$
by the affine formula and oddness of k. Thus
$\widehat f_{t,q}(k)=M^{-1/2}P_t(\chi_k)_{0,q}$ at odd k.
Apply (11), sum over q, and absorb $t+1$ by enlarging
$\rho_0$ slightly to get (1).

## 5. Averaging slopes with arbitrary intercepts

Put $M=2^t$, use odd residues $a\bmod 2M$, and take x
uniform modulo $2M$. The same argument gives
$$
 \frac1M\sum_{a\text{ odd}}\sup_{b\in\mathbb Z}
   \sum_{q,r=0}^t
    \left|\mathbb E_x f_{t,q}(x)f_{t,r}(ax+b)\right|
                     \le C^2 \rho^{2t}.                          \tag{12}
$$
Indeed the sum for a given a is bounded by
$\sum_{k\text{ odd},q,r}|\widehat f_{t,q}(-ak)|
                  |\widehat f_{t,r}(k)|$ independently of b.
Each odd k permutes the odd a. Average and use (1) twice.
The same bound with an extra factor two holds over any full
period of $a=A3^j$ with A odd, since three generates a subgroup
of index at most two modulo each power of two. For $t\ge2$
this follows from $v_2(3^{2^j}-1)=j+2$ for $j\ge1$.

Neither (1) nor (12) gives a pointwise saving for all slopes
and translations. The identity map itself retains full
correlation.

## 6. Independent checks of the energy step

[Wiener.lean](Wiener.lean) proves (5) in raw normalization by
a different argument. Write $u_e=u(3^{-e})$ and
$z_{e,j}=\overline{\chi_j(3^{-e})}$ for the lift indexed by j.
Assume the unit, root and finite orthogonality equations of
these phases. Orthogonality at one row is proved for a rotated
geometric list of all M-th roots, assuming the root powers are
distinct. The vector and its shifted supports are covered by
finite index sets. In this notation
$$
    a_e(x)=v_{e+Q_m(x)}\,u_{e+Q_m(x)}^{T^m x},
       \qquad \sqrt M W_e(j)=
          \sum_{x<M}a_e(x)z_{e,j}^x .
$$
The last identity with the word form is
`TerminalWiener.matrix_word`. The summand has period M.
Multiplying the raw transform by $z_{e,j}^d-1$ gives, up to
a unit phase, the transform of $a_e(x)-a_e(x+d)$. This
difference vanishes on counted agreement. Apply finite Parseval,
then sum over e. The theorems `TerminalWiener.energy` and
`TerminalWiener.difference_bound` retain the square of the
vector norm and use ordinary sums over lifts. Lean also checks
the arithmetic formula for concatenating consecutive words.
The lift construction, blocking and exponential estimate remain
written arguments.

[check_wiener.py](check_wiener.py) checks the Fourier identity,
matrix composition and the expanded complex correlation in §2
using exact arithmetic for small power-of-two cyclotomic fields,
including negative grades and shifts across multiple periods.
