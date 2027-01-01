# The positive Fourier spectrum of an odd-return experiment

**Explore · PROPOSED written theorem.** Ordinary positive Collatz is open.
There is no automorphy hypothesis or density input in this argument.
The test uses a finite matrix built from geometric sums on parity
cylinders. Its large eigenvalues recover the individual failing inputs.
The missing estimate is an upper bound on the positive-frequency part.
Section 6 gives a counterexample to inferring this upper bound by
testing just the full dyadic sum.

## 1. Source and result

OpenAI's [arithmetic tensor curve VIII, §11][VIII] detects one row by
averaging squared norms of translated and dilated tests with Fejér
weights. [XIX, Rational evaluation of the period][XIX] distinguishes
a contribution at the boundary from evaluation on the open orbit.
The useful ideas here are a positive average of squares and keeping
both sides of a lattice before Fourier projection. This note proves
its own identities. The papers' claims are not used as theorems.
On the Collatz side compare [PR 265, Leakage §§1–2][leakage]. That
test samples the fair gap law and a real variable to recover a
scalar mass. Here one family of squares, with a different gap law,
gives every spectral multiplicity and locates the corresponding modes.

Use the shortcut $T(2j)=j$, $T(2j+1)=3j+2$. On odd nonzero signed
integers put
$$
 g(x)=v_2(3x+1),\qquad Sx=(3x+1)2^{-g(x)},\qquad
 t_n(x)=\sum_{i<n} g(S^i x).
$$
Write $F$ for positive odd integers never reaching 1 and $E$ for
positive odd integers with no repeated state. An even positive start
has the fate of its odd part.

For $n\ge1$ put $d=\lfloor 7n/4\rfloor$, $L=2^d$.
Independently sample $n$ positive gaps $(g_1,\ldots,g_n)$ with
probabilities $3/4^g$ and total $t$. Find the unique odd residue
$r$ in $[1,2^{t+1})$ giving those successive valuations. Use
$\theta=r/2^{t+1}$ and $e(u)=\exp(2\pi i u)$. On the $L$ slots
$a=0,\ldots,L-1$ define the vector
$$
 D(\theta)_a=\sum_{j=0}^{a-1}e(j\theta).
$$
Use inner product $L^{-1}\sum_a \overline{v_a}w_a$, so that
$u_k(a)=e(ak/L)$ are orthonormal. Write $[v]=vv^*/L$ in ordinary
matrix coordinates. Let $P_+$ project onto $u_k$ for $0<k<L/2$.
Consider the finite positive matrix
$$
 A_{n,d}=\frac{\pi^2}{3^n}\,
 P_+\mathbb E\big[\mathbf1_{t\le4n}[D(\theta)]\big]P_+ .       \tag{1}
$$
Discard long words without renormalizing. The construction uses no
test of the fate of a launch.

**Claim.** Sort eigenvalues in decreasing order with zero padding.
Then in $\ell^1$,
$$
  \operatorname{eig}(A_{n,\lfloor 7n/4\rfloor})
              \longrightarrow (x^{-2}:x\in F)
                     \quad\text{in increasing order of }x.       \tag{2}
$$
For $d=\lceil\log_2(n3^n)\rceil$ the same assertion holds with $E$
in place of $F$. Thus the latter experiment ignores every cycle.
If a least failed launch $M$ exists then in (2) the largest eigenvalue
tends to $1/M^2$. Its unit eigenvector approaches, up to phase,
the single character of index
$$
                    k_n(M)=M\,2^{d-t_n(M)-1}.                   \tag{3}
$$
That index tends to infinity. Every fixed finite set of positive
frequency coordinates has compression tending to zero, even in
the presence of failure.

## 2. Exact periodization

Let $s_i=\sum_{j=1}^i g_j$, $s_0=0$. The residue in (1) is
$$
 r\equiv 3^{-n}\left(2^t-
           \sum_{i=0}^{n-1}3^{n-1-i}2^{s_i}\right)\pmod{2^{t+1}}.
$$
Indeed the numerator of the $n$th affine image must be $2^t$
times an odd number. Reducing this congruence modulo $2^{s_1+1}$
gives the first exact valuation, including the case $n=1$.
Divide it out and repeat. The residues partition **all signed odd**
integers, with one word per integer. This use of the signed lattice
is important.

Let $A^\infty_{n,d}$ denote (1) without the cutoff. The classical
partial-fraction identity for $\pi^2/\sin^2(\pi z)$ gives
$$
 \sum_{x\equiv r\ (2^{t+1})}x^{-2}
      =\frac{\pi^2}{4^{t+1}\sin^2(\pi\theta)} .
$$
It also follows by differentiating the logarithmic derivative of
the sine product. Each word has probability $3^n/4^t$. Divide
$1-e(a\theta)$ by $1-e(\theta)$ to form $D_a$, then remove the
constant vector by $P_+$. Consequently
$$
 A^\infty_{n,d}=\sum_{x\in2\mathbb Z+1}x^{-2}[P_+v_{n,x}],
 \qquad v_{n,x}(a)=e\big(ax/2^{t_n(x)+1}\big).                   \tag{4}
$$
All summands are positive and have trace at most $x^{-2}$.
The unconditional bound for $A^\infty$ is $\pi^2/4$ in trace norm.
As $\mathbb E 2^t=3^n$ and $|D_a|\le L$,
$$
 \|A^\infty_{n,d}-A_{n,d}\|_1\le\pi^2 L^2 2^{-4n}.              \tag{5}
$$
This is at most $\pi^2 2^{-n/2}$ at the first cutoff, and tends to
zero also at the second. Here and below the matrix norm with
subscript 1 is the sum of singular values.

## 3. Which frequencies survive?

Write $\gamma=\log_2 3$. For positive odd $x$ the exact clock is
$$
 t_n(x)=n\gamma+\log_2(x/S^n x)
                 +\sum_{i<n}\log_2(1+1/(3S^i x)).              \tag{6}
$$
For negative $x$, use absolute values in the ratio and replace
the last summands by $\log_2(1-1/(3|S^i x|))$. Thus for every fixed
negative $x$, $t_n(x)\le n\gamma+\log_2|x|$. At either cutoff,
$d-t_n(x)\to\infty$. The character $v_{n,x}$ eventually has
integer frequency $x2^{d-t_n(x)-1}$ strictly between $-L/2$ and
zero. This proves its projection is zero without classifying any
negative orbit.

A successful positive $x$ has $t_n(x)=2n+O_x(1)$ since $S1=1$.
Every failed $x$ stays at least 9 in the odd map, since each of
$1,3,5,7$ reaches 1 by direct iteration. Hence
$$
    t_n(x)\le n\log_2(28/9)+\log_2 x,\qquad
                      \log_2(28/9)<7/4 .
$$
At the first cutoff $d-t_n(x)\to\infty$ for failures and
$t_n(x)-d\to\infty$ for successes.

For an escape the distinct odd states give a correction sum in (6)
at most $(1+\log n)/(3\log 2)$ by the harmonic bound, with natural
logs on this right side. Thus even at the second cutoff
$d-t_n(x)\to\infty$. An orbit eventually in a cycle $C$ has
$$
 t_n(x)=n\alpha_C+O_x(1),\qquad
 \alpha_C=\gamma+|C|^{-1}\sum_{y\in C}\log_2(1+1/(3y))>\gamma .
$$
Every such orbit satisfies $t_n(x)-d\to\infty$ at the second
cutoff. This argument also works at $d=\lfloor\alpha n\rfloor$
for $\gamma<\alpha<2$ irrational, selecting escape together with
cycles of mean gap below $\alpha$, since each $\alpha_C$ is rational.

For a fixed positive $x$ with $d-t_n(x)\to\infty$ the integer
$k_n(x)=x2^{d-t_n(x)-1}$ eventually belongs to $(0,L/2)$ as
$t_n(x)\ge n$. Then $P_+v_{n,x}=u_{k_n(x)}$ exactly. When
$t_n(x)-d\to\infty$ the vector tends uniformly to 1, so that
its projection tends to zero. Distinct positive odd $x$ give
distinct integer frequencies because the odd part is $x$.

## 4. Spectral conclusion

Let $B$ be the set selected in §3. At date $n$ keep $x\in B$
with $t_n(x)<d$ and $x<2^{t_n(x)}$. Form the diagonal operator
$$
   H_{n,d}=\sum_{x\text{ kept}}x^{-2}[u_{k_n(x)}].
$$
For each fixed signed odd $x$ the difference of its contributions
to (4) and $H_{n,d}$ tends to zero in trace norm. It is bounded
by $2/x^2$. Summing and applying (5) gives
$$
                        \|A_{n,d}-H_{n,d}\|_1\to0.               \tag{7}
$$
The retained list eventually contains any fixed finite prefix of
$B$. This proves the trace limit. The min-max principle and the
operator norm bound from (7) give convergence of each fixed ordered
eigenvalue. Nonnegativity and convergence of the total give the
claimed $\ell^1$ limit. For $M=\min B$ the gap between $1/M^2$
and $1/(M+2)^2$ is positive. Applying the Rayleigh quotient to
a top unit vector in (7) forces its squared overlap with $u_{k_n(M)}$
to tend to one. Fixed frequency blocks vanish by first cutting off
the summable $x$ tail and then using $k_n(x)\to\infty$.

[leakage]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/supply/Leakage.md
[VIII]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L3972-L4059
[XIX]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIX/paper.tex#L21886-L21920

## 5. One third of a dyadic interval

Return to $d=\lfloor7n/4\rfloor$ only. The same input admits a
scalar version. Write $m=\lfloor L/3\rfloor$ and use the full
gap law in
$$
     H_n(b)=3^{-n}\mathbb E|D(\theta)_b|^2
           =3^{-n}\sum_{|k|<b}(b-|k|)\widehat\mu_n(k),\qquad
     \widehat\mu_n(k)=\mathbb E e(k\theta).
$$
Here $b$ is any positive integer and the definition of $D_b$
extends beyond $L-1$. As in (5), restricting to $t\le4n$
changes these quantities by $o(1)$ for $b\le L$.

The two lengths give different answers.
$$
 \boxed{\quad H_n(L)\to0,\qquad
   H_n(m)\longrightarrow \frac13+
         \frac{3}{\pi^2}\sum_{x\in F,\,3\nmid x}x^{-2}.\quad}     \tag{8}
$$
Indeed the same lattice sum as in (4) gives
$$
 H_n(b)=\frac4{\pi^2}\sum_{x\in2\mathbb Z+1}
            \frac{\sin^2(\pi b x/2^{t_n(x)+1})}{x^2}.
$$
For each success the sine tends to zero for both lengths. For
a fixed negative launch or failure the sine at $L$ is eventually
zero. At $m$ its squared value differs by $o(1)$ from
$\sin^2(\pi 2^{d-t_n(x)-1}x/3)$, which is $3/4$ if $3\nmid x$
and zero otherwise. Use dominated convergence and
$\sum_{x<0,\ x\text{ odd},\ 3\nmid x}x^{-2}=\pi^2/9$.
Every failure has a failed odd image prime to three. So even
$\liminf H_n(m)\le1/3$ would settle Collatz. If $M=\min F$ is
divisible by three, then $SM\le(3M+1)/2$ supplies a term.

## 6. What the dilation equations do and do not prove

In the spirit of the [two Hecke measurements of VII][VII], use
translations of the same test. Define
$$
 B_{n,a}(k)=\mathbb E e\big(k(r-a)/2^{t+1}\big),\qquad
 B_{0,a}(k)=e\big(k(1-a)/2\big),
$$
for real $a$ and integer $k$. Thus $B_{n,0}=\widehat\mu_n$.
There are two exact relations
$$
 \begin{aligned}
 B_{n,a}(2k)&=\tfrac34 B_{n-1,a}(k)+\tfrac{(-1)^k}{4}B_{n,a}(k),\\
 B_{n,a}(3k)&=\sum_{g\ge1}\frac{3}{4^g}
                     B_{n-1,(3a+1)/2^g}(k).
 \end{aligned}                                                   \tag{9}
$$
In the first line, if the last gap is one, remove it and forget
the top binary digit of $r$. Otherwise reduce the gap by one,
which restores its original law after conditioning. The same
lower bits now prescribe an even endpoint instead of an odd one
after $t-1$ divisions. Switching the digit at position $t-1$
reverses that parity since the slope numerator is odd. This
gives the factor $(-1)^k$. In the second line, remove the first
gap $g$. Then $(3r+1)/2^g$ is in the residue class of the remaining
word modulo $2^{t-g+1}$. This proves (9) including the translation.

There is a specific obstruction to using the first line and the
vanishing at dyadic lengths to control (1). Replace $3x+1$ by
$3x+5$ in the odd return. The periodization proof and first line
of (9) hold unchanged. The second line uses $3a+5$. Still
$H_n(L)\to0$, while the limiting lower bound on the largest
eigenvalue in (1) is at least $1/9$.

For verification, $1,5$ are fixed of gaps 3 and 2. The start
$3$ follows
$$
 3,7,13,11,19,31,49,19,\ldots
$$
and the last cycle has mean gap $5/3$. Also $9\to1$ and
$15\to25\to5$. Every positive path not meeting these listed
paths stays at least 17, so that $t_n\le n\log_2(3+5/17)+O_x(1)$
with slope below $7/4$. A negative path either remains negative,
with $t_n\le n\gamma+O_x(1)$, or crosses through $-1$ to 1.
Thus every fixed signed launch is on one of the two sides of
the clock in §3, giving the dyadic vanishing. But $x=3$ alone
eventually contributes a positive character in (4) with weight
$1/9$. This example does not satisfy the second equation for the
original translation.

**Open step.** An independent upper bound proving
$\liminf H_n(\lfloor L/3\rfloor)\le1/3$, or vanishing operator
norm of (1) on a subsequence, is missing. Endpoint vanishing
at dyadic lengths, positivity, and the first equation of (9)
are insufficient together. Formula (7) also explains why an
upper only on fixed modes cannot suffice.

[VII]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L773-L920

## 7. Finite replay

Run `OPENBLAS_NUM_THREADS=1 python -B check_slice.py` here with
Python 3.10+ and NumPy. For each of the two additions the script
checks 6,884 gap cylinders through total 16 against direct iteration,
120 total-by-total multiset versions of (9), and 2,068 word terms
in the finite matrix and scalar identities through $n=4$.
The first two checks use integers. The Gram checks use complex
floating point and require discrepancy below $10^{-11}$. These
bounded calculations give no estimate of the limit.
