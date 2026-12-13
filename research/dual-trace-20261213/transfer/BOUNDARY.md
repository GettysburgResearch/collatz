# An orbit trace with a natural boundary

**PROPOSED written theorems.** The ordinary periodic points occur as
poles on the unit circle in two extension traces. We determine a sharp
outer boundary for the trace that uses one representative per orbit.
Every point of that boundary is a limit of genuine poles. The proof
computes an exponentially small displacement of a Perron eigenvalue
from 1 using a joint real and 3-adic Fourier transform.

These outer poles are present even for blocks with **no** ordinary
periodic points. This distinguishes the outer boundary from the
cycle question. Proving that the inner poles are absent for all
$5n<8q$ below remains **OPEN**.

## 1. Two traces

Use the shortcut map $T(2x)=x$, $T(2x+1)=3x+2$. Fix $1\le q<n$,
$a=3^q<b=2^n$, and put
$$
 g=a/b,\qquad K=\binom nq,\qquad \theta=K/b,\qquad D_s=b^s-a^s .
$$
In particular $\theta\le1/2$ by the binomial sum over one parity.
Let the alphabet consist of all length n binary words with q ones.
For positions $0\le i_1<\cdots<i_q<n$ put
$$
 C_w=\sum_{j=1}^q 2^{i_j}3^{q-j},\quad
 C_*=\max_w C_w,\quad R=C_* /(b-a),\quad P(X)=\sum_w X^{C_w}.
$$
On the $D_s$ roots of unity let r be the permutation raising to
the power $ab^{-1}$ modulo $D_s$ (identity on the trivial group).
Write
$$
 B_s(\zeta)=\prod_{j=0}^{s-1}P(r^j\zeta).
$$
As $r^s$ acts trivially, $B_s$ is constant on each orbit. Use
one representative $\zeta_O$ per orbit O for the first sum, and
all the individual roots on orbits of exact size s for the second.
$$
  Y_s=\frac{s}{D_s}\sum_O B_s(\zeta_O),\qquad
  L_s=\frac1{D_s}\sum_{|O|=s}\sum_{\zeta\in O}B_s(\zeta).
$$
The second is the full-degree trace from [EXTENSION.md](EXTENSION.md).
Use ordinary generating functions $Y(z)=\sum_{s\ge1}Y_s z^s$ and
likewise for L.

**Theorem A.** Both functions continue meromorphically to
$|z|<1/\theta$. In $|z|<1/\sqrt\theta$ each has exactly the poles
of the ordinary periodic-point series for these blocks, with the
same principal parts. Every point of $|z|=1/\theta$ is a limit of
poles of Y from inside. In particular, Y has a natural boundary for
meromorphic continuation.

The same accumulation result holds for L at $(n,q)=(2,1)$. The
argument for general Y uses the positive sign of the orbit weights.
For L, [PRIME.md](PRIME.md) proves a natural boundary at every
positive alphabet by a separate arithmetic argument that permits
large interior values in place of pole accumulation.

### From words to an integer matrix

For $k\ge1$ let $U_k(x,y)$ count ordered k-tuples of letters with
$$
                    by=ax+C_1+\cdots+C_k
$$
on the integers in $[-kR,kR]$. Normalize by $A_k=bU_k/K^k$.
The digits are distinct even modulo $b/2$. Indeed the parity of
the digit gives the initial bit, and at fixed q we subtract
$3^{q-1}$ if that bit is one, divide by two, and continue with the
remaining grade. The first $n-1$ bits determine the last. Thus the
row sums of $U_k$ are at most $K^{k-1}$ by fixing $k-1$ letters.

For any d, the sum of $B_d(\zeta)^k$ over the $D_d$ roots is
$D_d\operatorname{tr}(U_k^d)$. To see this, first replace
$\zeta$ by $\zeta^{b^{d-1}}$, a permutation. Each term in the
expansion then has exponent
$$
                    A=\sum_{j=0}^{d-1} a^{d-1-j}b^j c_j,
$$
where $c_j$ is the sum of k digits. The character average tests
$D_d\mid A$, equivalently $b^d x=a^d x+A$ for an integer x.
We have $0<x\le kR$ by the geometric sum. Reduction modulo b
gives $b\mid ax+c_0$ since a is a unit modulo b, and iteration
gives every intermediate integer of the closed walk. The real
updates $y=(ax+c_j)/b$ preserve $[-kR,kR]$. This counts precisely
the paths in the trace, including multiplicities.

When $k=1$ this is a partial function matrix. The affine law for
a letter is precisely $by=ax+C_w$ for the indicated parities of
$T^n$. For the converse, reduction modulo 2 forces the first bit,
since $ax+C_w=3^{q-e}(3^e x+e)+2C_{\rm tail}$ for first bit e.
Iterate through the word. Hence $N_s=\operatorname{tr}(U_1^s)$
counts the ordinary positive points fixed by $T^{ns}$ with q odd
steps in every successive n-step block. Its series is
$$
             \sum_{\mathcal C}
             \frac{\ell(\mathcal C)z^{\ell(\mathcal C)}}
                  {1-z^{\ell(\mathcal C)}}                           \tag{1}
$$
over directed cycles of $U_1$ of length $\ell$ in blocks. At any
pole each contributing summand has residue minus that pole.

For $d\mid s$ the roots fixed by $r^d$ are exactly the $D_d$
roots. There $B_s=B_d^{s/d}$. An individual root on an orbit of
size l has relative weight $s/l$ in $Y_s$, and weight
$\mathbf1_{l=s}$ in $L_s$. The identities
$\sum_{k\mid m}\varphi(k)=m$ and
$\sum_{k\mid m}\mu(k)=\mathbf1_{m=1}$ now give
$$
 Y_s=\sum_{kd=s}\varphi(k)\frac{D_d}{D_s}\operatorname{tr}(U_k^d),
 \qquad
 L_s=\sum_{kd=s}\mu(k)\frac{D_d}{D_s}\operatorname{tr}(U_k^d).          \tag{2}
$$
Here $\varphi$ is Euler's totient and $\mu$ is the Möbius function.
The term $k=1$ is $N_s$. For $k>1$ use $D_d/D_s\le b^{d-s}$ and
the row bound to majorize each term by
$k(2kR+1)\theta^{s-d}$. Hence
$$
       0\le Y_s-N_s=O(s^3\theta^{s/2}),\qquad
       |L_s-N_s|\le Y_s-N_s .
$$
All implied constants may depend on the fixed alphabet. This proves
the inner pole assertion, including noncancellation.

### Candidate poles

Change variables to $w=\theta z$. By (2),
$$
 Y(w/\theta)=
     \sum_{k\ge1}\varphi(k)\sum_{d\ge1}
        \frac{1-g^d}{1-g^{kd}}\operatorname{tr}(A_k^d) w^{kd}.         \tag{3}
$$
For each k expand the denominator geometrically. For $j\ge0$ put
$X=w^k g^{kj}A_k$. The inner series becomes the sum in j of
$$
     \operatorname{tr}\bigl(X(I-X)^{-1}-gX(I-gX)^{-1}\bigr).
$$
This converges normally away from candidate poles since $g<1$.
The trace is the sum over eigenvalues counted with algebraic
multiplicity, as is seen by triangularizing. Candidate poles satisfy
$$
        \omega w^k g^{kj+c}=1,\qquad
        \omega\in\operatorname{spec}A_k,\quad j\ge0,\quad c=0,1.      \tag{4}
$$
The unexpanded terms for sufficiently large k converge uniformly on
any $|w|\le r<1$, by the bound
$\operatorname{tr}(A_k^d)\le(2kR+1)\theta^{-d}$ and summation of
$k(2kR+1)(r^k/\theta)^d$. This proves meromorphic continuation
to $|w|<1$. The same proof works with $\mu$ in place of $\varphi$.

## 2. The stationary transform

Write $e(t)=\exp(2\pi i t)$ and $\Phi(t)=K^{-1}P(e(t))$.
A move of a one from position 0 to 1, leaving the other ones
later, changes the digit by $3^{q-1}$. A move from $n-2$ to $n-1$,
with the other ones earlier, changes it by $2^{n-2}$. Their gcd is
1. Thus $|\Phi(t)|=1$ exactly at integers. If $\|t\|$ denotes
distance to the nearest integer, put
$$
       0<\rho_0=\max_{\|t\|\ge1/(2b)}|\Phi(t)|<1 .
$$

For $\alpha\in\mathbb Z[1/3]\setminus b\mathbb Z[1/3]$ define
$$
 u_j(\alpha)=\frac{[a^j\alpha]_{b^{j+1}}}{b^{j+1}}\pmod1,\qquad
 H(\alpha)=\prod_{j\ge0}\Phi(u_j(\alpha)),                            \tag{5}
$$
using modular inversion of the denominator for square brackets.
Eventually $u_j=g^j\alpha/b$ modulo one. The tail converges
absolutely in the sense that $\sum_j|1-\Phi(u_j)|<\infty$.

One probabilistic interpretation of (5) uses independent uniform
digits $C_j$ and the series $\sum_{j\ge0} a^j b^{-j-1} C_j$.
It converges over both the reals and the 3-adics. Denote the
values by X and Z respectively. Then
$$
             H(\alpha)=\mathbf E\, e(\alpha X-\{\alpha Z\}_3).
$$
For $\alpha=h/3^m$ with integer h and $m\ge0$, the fractional
part here is $[hZ]_{3^m}/3^m$. For each summand the ordinary rational
$\alpha a^j/b^{j+1}$ minus its 3-adic fractional part has denominator
dividing $b^{j+1}$, with numerator congruent to $a^j\alpha$ modulo
$b^{j+1}$. This proves the identity by independence and passage
to the limit. Only the product formula will be needed.

### Isolating the maximal products

First $H(1)\ne0$. Each root $e(a^j/b^{j+1})$ has exact order
$B=b^{j+1}$. Its minimal polynomial is $X^{B/2}+1$ by Eisenstein
after translation by one. Vanishing of P there would force matching
multiplicities in residue classes i and $i+B/2$ modulo B, by reducing
the powers modulo that polynomial. This is impossible since the
digits are distinct modulo $b/2$. Absolute tail convergence finishes
the claim.

For $b\nmid m$ modulo $b^d$ let
$$
       \Pi_d(m)=\prod_{0\le j<d}\Phi(a^j m/b^{j+1}).
$$
Its maximum modulus $h_d$ decreases weakly to some $h>0$ by
$H(1)\ne0$. A diagonal subsequence of compatible prefixes of
maximizing residues gives an infinite path with product of moduli h.
Indeed every fixed prefix of the limit path has modulus at least h.

Any infinite compatible path with positive limiting product comes
from (5). Its phases $u_j$ tend to zero modulo 1 since $|\Phi|<1$
away from 0. Taking centered representatives in $[-1/2,1/2)$,
we have $b u_{j+1}\equiv a u_j\bmod1$. For all $j\ge J$ large
enough this becomes equality over the reals. Write
$u_J=t/b^{J+1}$ and $\alpha=t/a^J$. It gives exactly the same
phases from J on and the same earlier residues by reduction,
since a is a unit modulo b. In particular $b\nmid t$.
Consequently
$$
       0<h=\max_\alpha|H(\alpha)|\le\rho_0<1.
$$

The set $\mathcal M$ of maximizing parameters is finite. Moreover,
there is a $\beta<1$ such that at all sufficiently large d,
$$
 |\Pi_d(m)|\le\beta h
 \quad\text{unless }m\equiv\alpha\bmod b^d
                      \text{ for some }\alpha\in\mathcal M.           \tag{6}
$$
For a maximizing path choose a long prefix with product at most
$h/\sqrt{\rho_0}$ and all subsequent phases at distance less than
$1/(2b)$ from zero. At the first subsequent departure the new phase
differs from the old one by at least $1/b$ on the circle, by
compatibility. The product then falls to at most $h\sqrt{\rho_0}$.
This isolates each maximizing path. Infinitely many distinct
maximizers would have a diagonal limit which is itself maximizing,
contradicting isolation. Failure of (6) would similarly give paths
of increasing lengths with products tending in modulus to h, avoiding
all maximizing prefixes of their respective lengths. A diagonal
limit is maximizing, and the required departures again give a
contradiction. Distinct parameters have distinct prefixes at every
sufficiently large depth by reduction of their nonzero differences.

## 3. The spectral displacement

**Theorem B.** The spectral radius $\lambda_k$ of $A_k$ is a simple
positive eigenvalue for all sufficiently large k. For some $\eta<1$
depending only on the alphabet,
$$
       \lambda_k =
         1+\sum_{\alpha\in\mathcal M}H(\alpha)^k+
                                  O((\eta h)^k).                    \tag{7}
$$
Every other eigenvalue has modulus at most
$g+O(k^2\rho_0^{k-1})$.

**Proof.** Use a nonnegative left eigenvector of $A_k$ of mass one
for $\lambda_k$. For completeness, if $\lambda_k>0$, let a row of
all ones act on $(I-tA_k)^{-1}$ and normalize by the resulting
mass as $t\uparrow1/\lambda_k$. Before normalization the mass is
at least $\sum_{j\ge0} t^j\lambda_k^j$, since the total sum of
entries of $A_k^j$ bounds its spectral radius. Thus any limit point
of the normalized rows is an eigenvector by the resolvent identity.
For $\lambda_k=0$ one can use the last nonzero power of a nilpotent
matrix applied to the all-ones row.

Transform a row v into $F(t)=\sum_x v_x e(xt)$, and call the
transformed right action of $A_k$ on rows $\mathcal T$. For d steps,
$$
 (\mathcal T^d F)(t)=
 \sum_{m\bmod b^d}
   \left(\prod_{j=0}^{d-1}\Phi\left(\frac{a^j(t+m)}{b^{j+1}}\right)
   \right)^k F\bigl(g^d(t+m)\bigr).                                 \tag{8}
$$
Indeed the terminal value for initial x is $(a^d x+A)/b^d$ in
the notation of §1. To enforce integrality insert the character
sum over m modulo $b^d$. Its normalization cancels the factor $b^d$
in $A_k^d$. As before, terminal integrality forces all intermediate
integers, and the state bound follows by contraction. Averaging over
the independent letters gives (8).

Let $F_k$ transform the chosen eigenvector. Then
$F_k(0)=1$, $|F_k|\le1$, $\|F_k'\|_\infty\le 2\pi kR$.
At $t=0,d=1$ the term $m=0$ in (8) is 1 and the others sum to
$O(\rho_0^k)$, so $\lambda_k=1+O(\rho_0^k)$.
At $t=0$ and general d the terms divisible by b give exactly
$\lambda_k^{d-1}$ by reindexing $m=bv$ with $av\bmod b^{d-1}$.
Hence
$$
 \lambda_k^{d-1}(\lambda_k-1)=
    \sum_{\substack{m\bmod b^d\\ b\nmid m}}
          \Pi_d(m)^k F_k(g^d m).                                     \tag{9}
$$

Take $d=\lceil c k\rceil$ with $c>0$ small enough that
$b^c\beta<1$ in (6). The nonmaximizing prefixes in (9) give
$O(b^d(\beta h)^k)$. For $m\equiv\alpha\bmod b^d$ with
$\alpha\in\mathcal M$, $g^d(m-\alpha)$ is integral for large d,
as $a^d$ clears the denominator. Therefore
$F_k(g^d m)=1+O(k g^d)$. The absolutely convergent remaining
product gives $\Pi_d(m)=H(\alpha)+O(g^d)$, uniformly on the
finite maximizing set. Since $|H(\alpha)|=h>0$, taking k-th
powers incurs relative error $O(k g^d)$. Finally
$\lambda_k^{1-d}=1+O(k\rho_0^k)$. All three relative error
bounds $b^d\beta^k$, $k g^d$ and $k\rho_0^k$ are exponentially
small. This proves (7).

To locate all other eigenvalues, identify the quotient by the
span of $F_k$ with the subspace $F(0)=0$ by subtracting
$F(0)F_k$. Use on that subspace the norm
$$
         \|F\|_*=\sup_{0<|t|\le1/2}|F(t)|/|t|.
$$
We have $\|F\|_\infty\le\|F\|_*/2$ by periodicity and
$\|F'\|_\infty=O(k^2)\|F\|_*$ by bounding each Fourier coefficient
by $\|F\|_\infty$ and summing over the support. On the centered
interval the $m=0$ term of (8) at $d=1$ vanishes at zero and has
modulus at most $g|t|\|F\|_*$. For $1\le m<b$ the argument of
$\Phi$ is at distance at least $1/(2b)$ from the integers. Thus
the sum of these terms has derivative bounded by
$O(k^2\rho_0^{k-1})\|F\|_*$ throughout the interval and value at
zero bounded by $O(\rho_0^k)\|F\|_*$. After subtracting that value
times $F_k$, the derivative bound still holds and the remainder
vanishes at zero. This proves the asserted quotient norm bound.
Since $g<1$ and $\lambda_k\to1$, it also proves simplicity for large
k. $\square$

## 4. Actual poles and the smallest alphabet

Simultaneous recurrence gives unbounded k along which every
$(H(\alpha)/h)^k$ for $\alpha\in\mathcal M$ tends to 1.
For example, take an increasing subsequence of joint powers
converging on the finite torus, then take differences of far
apart indices. The set is closed under conjugation by
$\alpha\mapsto-\alpha$. Equation (7) implies $\lambda_k>1$
along this subsequence for all sufficiently large k.

For every sufficiently large k the **only** candidate poles from
(4) in $|w|<1$ have $j=c=0$, $\omega=\lambda_k>1$.
Indeed all other eigenvalues have modulus less than one and
$g\lambda_k<1$. Each such pole
$$
                  w=\lambda_k^{-1/k}\zeta,\qquad \zeta^k=1
$$
has residue $-\varphi(k)w/k$ in (3). If several large k give the
same pole their residues add with positive weights. Only finitely
many k can contribute at a given interior point, and all the
exceptional small k together have only finitely many candidate
poles in the closed unit disk. Thus all these points sufficiently
near the unit circle **from inside** are genuine poles of Y in
the scaled variable. Their radii tend to one and their arguments
become dense along the recurrence subsequence. This proves the
natural boundary for Y, including possible superpositions of
radial values.

### The case $a=3$, $b=4$

Here the digits are 1 and 2, and
$\Phi(t)=e(3t/2)\cos(\pi t)$. A nonzero maximizing product starts
at $u_0=\pm1/4$ since the remaining primitive option is $1/2$.
For $u_0=1/4$ take
$$
       u_j=-g^{j-1}/16 \quad(j\ge1), \qquad \alpha=-1/3 .
$$
Any other continuation at $j=1$ has distance at least $3/16$
from zero, and a first departure later has distance at least
$1/4-3/64>3/16$. Thus an alternative has tail modulus at most
$\cos(3\pi/16)\le1-9/128$ by
$1-\cos(\pi t)\ge2t^2$ on $[0,1/2]$.
The displayed tail has modulus at least
$1-\pi^2/224>1-9/128$ by summing
$1-\cos(\pi u_j)\le\pi^2u_j^2/2$. Its full phase is zero since
$\sum_{j\ge0}u_j=0$. Conjugation handles $u_0=-1/4$.
Consequently $\mathcal M=\{\pm1/3\}$ and
$$
 \lambda_k=1+2h^k+O((\eta h)^k),\qquad
 h=\cos(\pi/4)\prod_{j\ge0}\cos\bigl(\pi(3/4)^j/16\bigr).
$$
This time $\lambda_k>1$ for **all** large k.

For L choose k large prime and $\zeta\ne1$ a k-th root.
The coefficient $\mu(k)$ is nonzero. Coincidence with another
large index $k'$ requires $k\mid k'$ from the angular part, then
$\lambda_{k'}=\lambda_k^{k'/k}$ from the radius. For $k'\ge2k$
this is impossible since $\lambda_{k'}-1=O(h^{2k})$ and
$\lambda_k-1\ge h^k$. The finitely many smaller exceptions can
again be avoided by taking radii sufficiently close to one.
These prime angular grids still approach every boundary point.
This proves the assertion for L. Here $D_1=1$ and the two
ordinary fixed points of $U_1$ are 1 and 2, so (1) is $2z/(1-z)$.

## 5. Scope and checks

For comparison, $(n,q)=(3,1)$ gives $R=4/5$ and no positive
integer in the allowable interval for $U_1$. The same outer
natural boundary for Y occurs nevertheless. The pole at $z=1$
tests nonemptiness of the finite ordinary cycle set. None of the
large-k estimates above decides that pole as the block varies.

[OrbitBoundary.lean](OrbitBoundary.lean) checks the integer
compatibility and eventual rationality step for centered phase
paths. The spectral argument and analytic continuation are written
proofs. [The Python check](check_orbit_boundary.py) compares (2)
with exact character sums and certifies finite Perron bounds for
the smallest alphabet by positive test vectors. Use Lean 4.36.0
and Python 3 from the repository root.

```sh
lean -DwarningAsError=true research/dual-trace-20261213/transfer/OrbitBoundary.lean
python3 -B research/dual-trace-20261213/transfer/check_orbit_boundary.py
```
