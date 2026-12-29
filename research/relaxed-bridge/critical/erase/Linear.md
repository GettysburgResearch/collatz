# Programming arbitrary ordinary first visits with a linear bit budget

**Explore · PROPOSED.** This strengthens [NearLinear](NearLinear.md)
by randomizing the total length of a block. It uses the elementary
permutation and inverse identities given there. The external input
is a polynomial lower bound for a nonzero linear form in
$\log2,\log3$ from Baker's theorem. No inverse density theorem or
Collatz termination hypothesis is used. The argument is an existence
proof with very large constants.

## 1. Claim

Write $T(2v)=v$, $T(2v+1)=3v+2$, $\tau_z(w)$ for the first visit
time to $z$ (possibly infinity), and $Q_S(w)$ for the number of odd
departures in the first $S$ shortcuts. For some absolute $C$, every
modulus $M\ge1$ and residue $s$ admit a choice
$$
                    1\le J\le C\log(2M)
$$
such that for **every** odd positive $z$ prime to three and
**every** integer $S\ge C\log(2M)$ there exists a positive $w$ with
$$
            w\equiv s\bmod M,\qquad \tau_z(w)=S,\qquad Q_S(w)=J.
                                                                    \tag{1}
$$
This is sharp in order of magnitude by the initial run example in
NearLinear §1. In particular every residue modulo $M$ contains a
positive start below $z(2M)^{O(1)}$ reaching $z$. The result still
selects a start, and does not prove convergence for a given input.

More precisely put $b=6$, $u=4096$, $P=3^b$, $Q=2^u$ and
write $M=2^m3^v q$ with $(q,6)=1$. Use $0\le s<M$,
$p=Q_m(s)$, $u_*=T^m s$ and $D=3^{p+v}q$, extending $T$ to zero.
For suitable absolute $c,C_0>0$ and all integers $n,R,S$ with
$$
      n\ge C_0\log(2M),\qquad R\ge1,\qquad
      S\ge(u+1)n+C_0(m+R+1),
$$
we can take $J=p+2+bn$ and have at least $cP^n/D$ distinct
witnesses in the range
$$
            (1-2^{-R})2^S z/3^J\le w<2^S z/3^J.               \tag{2}
$$
Taking $R=1$ and the least allowed $n$ suffices for (1).

## 2. Fixed digits, variable denominators

Use blocks of $b$ positive gaps with total $u$ or $u+1$. With
$E_0$ that total and $E_6=0$, the gaps are $E_{i-1}-E_i$.
In each block choose independently
$$
 E_1\in\{3000,3001\},\quad E_2=2990,\quad
 E_3=3+2P+2t_3,\quad E_4=3+2t_4,\quad E_5\in\{1,2\},
$$
uniformly in the two pairs and in $0\le t_i<P$. These obey
$E_0>E_1>\cdots>E_6$. Define
$$
   a=\sum_{i=1}^6 3^{i-1}2^{E_i},\qquad
   d=(a-3^5)/2,\qquad f(z)=\mathbb E \exp(2\pi i d z).
$$
Their laws are independent of the total. Every block of given
total has atom probability at most $P^{-2}$.

Use the independent fair bits $\sigma_j$ to form the *path*
multipliers $V_j=Q2^{\sigma_j}$. The path relation on centered
representatives $z_j\in[-1/2,1/2)$ is
$$
                e_j=P z_{j+1}-V_j z_j\in\mathbb Z .
$$
A step $j$ contributes the factor $|f(z_{j+1})|$ to the weight
$W$ of a path. The path also records its signs $\sigma_j$.
Write $k$ for its number of nonzero errors $e_j$. Summing
weights below means summing over the $P$ branches per step
and **averaging** the signs independently. Conditional on fixed
signs only the branch sums are taken.

### Row estimates and stopping

Put $F(t)=(4^t-1)/3$, $d_3=3^3 2^{2+2P}$, $d_4=3^4 2^2$,
and $g(y)=P^{-1}\sum_{t=0}^{P-1}\exp(2\pi i F(t)y)$.
Then
$$
       |f(z)|=|g(d_3 z) g(d_4 z)|
          |\cos(\pi 2^{2999} z)\cos(\pi 3^4 z)|.
$$
By $v_3(4^l-1)=1+v_3(l)$ for $l\ge1$, $F$ permutes
residues modulo $P$. Hence for $V=Q$ or $2Q$,
$$
                   \sum_{P y'=Vy\bmod1}|g(y')|^2=1             \tag{3}
$$
by orthogonality. The two cosine factors have product of absolute
value strictly below one except at integer arguments $z$, by
coprimality. On the compact set $\|z\|\ge1/(P+2Q)$ their product
in magnitude is at most a fixed $\rho<1$. Every nonzero error
except possibly the first forces at least one of its endpoints
into this set. Thus for some $\lambda>0$,
$$
             W\le C e^{-\lambda k}
                  \prod_{j=1}^n |g(d_3 z_j)g(d_4 z_j)| .       \tag{4}
$$
Here and below the letter $C$ may denote different fixed
constants. No uniformity as $b,u$ change is required.

Fix an initial point and a finite sequence of signs. Mapping to
$y_j=d_i z_j\bmod1$, $i=3$ or $4$, preserves the path relation.
At any fixed length, a mapped path has at most $3^i$ lifts and
determines all raw states except possibly the last. Indeed the
difference of two possible last states is killed by $P^n$ (common
start) and by $d_i$, so it is killed by $3^i$, a divisor of $P$.
The difference one step earlier is killed by $V_{n-1}$ and
$P^{n-1}$, hence zero. Repeating gives agreement throughout the
earlier part. By (3), (4) and Cauchy–Schwarz we have
$$
                   \sum_{\text{length }n} W e^{\lambda k}\le C. \tag{5}
$$

We also use (5) when summing over a family of prefixes of variable
lengths at most $n$, obtained by a stopping rule and taking **one
further step**. The stopping rule decides whether to stop after
$r$ steps from the states and signs through those steps. Restrictions
on the extra step are allowed. For each $i$, run the mapped process
through $n$ with transition probabilities (3). A full mapped path
can extend images of at most $3^i$ of the prefixes: if two stops
were different, the full agreement of raw states through the earlier
stop would contradict the rule. At the common length use the lift
bound. Thus the same Cauchy–Schwarz estimate applies. Averaging
over the fixed signs afterwards preserves both versions.

### A nonzero error from near zero

For $|z_j|$ sufficiently small and $e_j\ne0$, the product of the
next **two** factors satisfies
$$
               |f(z_{j+1}) f(z_{j+2})|\le C |z_j| .             \tag{6}
$$

At $z_j=0$, retaining the errors and signs, $z_{j+1}=e_j/P$
and $z_{j+2}=(V_{j+1}e_j+P e_{j+1})/P^2$. Here
$0<|e_j|<P$ for the small starts under consideration. If
$3^3\nmid e_j$ then $d_3 z_{j+1}$ is a noninteger multiple of
$1/P$, so $g(d_3 z_{j+1})=0$. Otherwise
$3\le v_3(e_j)\le5$ and $d_3 z_{j+2}$ is a noninteger multiple
of $1/P$, so the second factor vanishes. The Lipschitz bound
for the trigonometric polynomials proves (6), since both states
are affine in the starting point for fixed errors and signs.

## 3. The cost of a long gap

By a gap of length $l$ we mean $l-1$ zero errors followed by
one nonzero error. For a dyadic integer $L$ sufficiently large,
consider an initial gap with $L\le l<2L$. Append
$\ell-1$ more steps, where $\ell=\lceil C_2\log L\rceil$ and
$C_2$ will be fixed below. The resulting prefix has $l-1$
zero errors followed by $\ell$ errors of which the first is
nonzero. We claim that uniformly from **any** initial point,
$$
     \mathbb E_\sigma\sum_{\text{these prefixes}} W
                                  \le C L^{-\sigma_*}           \tag{7}
$$
for an absolute $\sigma_*>0$. Each length uses its own initial
piece of the sign sequence.

Let $t=l-1$. For each fixed sign path, the first $t$ steps
with zero errors are unique if possible. Their weight is at most
one. The total weight of the next $\ell$ steps with **more**
than $\delta\log L$ nonzero errors is at most
$C L^{-\lambda\delta}$ by (5), but summing this over $t$ directly
would lose a factor $L$. Instead apply the stopping version of (5)
through the first nonzero error and **one more step**. This prefix
has total weight at most $C$ summed over all $t$. On the remaining
$\ell-2$ steps the count is at least $\delta\log L-2$, giving
$O(L^{-\lambda\delta})$ for the full contribution, for any fixed
$\delta>0$.

It remains to estimate the paths with few errors there.
If $|z_t|\le L^{-3}$, take (6) on the next two steps,
allowing $P^2$ choices there, then (5) on all remaining steps.
Even summing over the $L$ possible initial lengths costs
$O(L^{-2})$.

For the rest, fix the $\ell$ signs beginning at $t$.
This can be the same list in the calculation for every $t$:
we sum expectations, and in each of them the list is fresh
and independent of the preceding $t$ signs. For any prescribed
$\ell$ errors on this list, solving the recurrence backwards
from the last centered state places $z_t$ in an interval of
length at most $(P/Q)^\ell$. But the preceding zero errors give
the real identity
$$
           z_t=2^{ut+s}3^{-bt}z_0,\qquad
                  s=\sum_{j=0}^{t-1}\sigma_j .                  \tag{8}
$$

By [Baker's bound as stated by Pottmeyer, Theorem 4.2.10][baker],
there is an absolute $C_3$ with
$|2^a3^c-1|\gg L^{-C_3}$ for integers $|a|,|c|\le 4(u+b+1)L$
not both zero. The two logarithms are linearly independent
over the rationals by unique factorization. Distinct pairs $(t,s)$
in (8) give distinct ratios, so at most one pair with
$|z_t|> L^{-3}$ is compatible with the interval, choosing $C_2$
so large that $(P/Q)^\ell=o(L^{-C_3-3})$. This also treats
negative $z_0$ by taking absolute differences.
The probability of that one required sum of $t$ fair bits
is $O(L^{-1/2})$ by the central binomial bound. For fixed
initial signs the error list defines at most one path.

There are at most $L^{1/4}$ such lists for all sufficiently
large $L$ if $\delta$ is sufficiently small after $C_2$ is fixed.
Indeed the alphabet of nonzero errors has fixed size at most
$J_0=2(P+2Q)$, so sum $\binom{\ell}{j}J_0^j$ up to
$j=\lfloor\delta\log L\rfloor$. The exponent in $L$ is at most
$\delta\log(e(C_2+1)J_0/\delta)+o(1)$.
We have used only a weight bound of one here. Averaging over the
common future list gives $O(L^{-1/4})$, which completes (7).

[baker]: https://esaga.uni-due.de/f/lukas.pottmeyer/DioApp.pdf#page=135

## 4. Summing the logarithms of the gaps

Number steps from 1 (so the error on step $r$ is $e_{r-1}$).
Write $0=t_0<t_1<\dots<t_k$ for zero followed by the steps
with nonzero error. Set
$$
             M_q=\sum_{1\le i\le k,\ t_i\le q}
                        \log(1+t_i-t_{i-1}).
$$
There are constants $\theta>0$ and $C_4$ such that uniformly
in $n$, the initial point and $0\le q\le n/2$,
$$
               \mathbb E_\sigma\sum W e^{\theta M_q}\le C_4.   \tag{9}
$$
The cutoff at half the available length permits the lookahead
in (7).

Fix a large dyadic $L_0$. Call a gap long if its length is
**greater** than $L_0$. If no long gap ends through $q$, then
$M_q\le k\log(1+L_0)$. By (5) this case costs at most $C$
when $\theta\log(1+L_0)\le\lambda/2$.

Otherwise take the first long gap, of length $l$, ending through
$q$. Suppose $j$ earlier gaps occur, all short. Use the prefix
through step $t_j+1$, including the first zero error of the
long gap. The case $j=0$ uses one step. This is a restriction
of the stopping rule at the $j$th nonzero error followed by
one further step. The prefix cost, including the earlier $j$
charges, is at most $C e^{-\lambda j/2}$ by (5). We discard
all future conditions when bounding that prefix.

Take $L\le l-1<2L$ dyadic, $L\ge L_0$. Use (7) starting
immediately after the prefix. This segment ends on step
$s=t_j+l+\ell-1\le n$ since $\ell-1\le L\le q$.
In the remaining path charge the logarithms anew from $s$
to cutoff $q'=\max(0,q-s)\le(n-s)/2$. The part of $M_q$
beyond the earlier $j$ charges is at most
$$
              \log(1+l)+(\ell-1)+M'_{q'}
                   \le C_5\log L+M'_{q'} .
$$
Indeed the errors after the long gap through step $s$ use
disjoint lengths totaling at most $\ell-1$. Include in that
budget also the initial portion of the first gap crossing $s$
by $\log(1+x+y)\le x+\log(1+y)$. Thus $C_5$ is fixed before
$L_0$ and $\theta$.

Now induct on $n$. After the variable prefix the future signs are
fresh, and the same holds after the segment of (7) for each length
in its sum. The total cost of the long-gap case is bounded by
$$
    C_4 \cdot C
       \sum_{j\ge0} e^{-\lambda j/2}
       \sum_{\substack{L\ge L_0\\ L\ {\rm dyadic}}}
                   L^{-\sigma_*+\theta C_5}.
$$
All constants following $C_4$ here are independent of $L_0,\theta$
under the restrictions made above. Require $\theta C_5\le\sigma_*/2$,
take $L_0$ large so the factor after $C_4$ is at most $1/2$,
then take $\theta>0$ satisfying both requirements. This proves
(9) by taking $C_4$ large enough for the short-gap case and
the initial length zero.

## 5. Linear precision via repeated recovery of the initial point

We claim there is an absolute $C_6$ such that
$$
       \mathbb E_\sigma
         \sum_{\substack{z_0\in D^{-1}\mathbb Z/\mathbb Z\\ z_0\ne0}}
            \sum_{\text{paths from }z_0} W=o(1)                 \tag{10}
$$
uniformly in positive odd $D$ as $n\to\infty$ with
$n\ge C_6\log(2D)$. We will keep track even of entropy that
the signs themselves could reveal about $z_0$.

Take a sufficiently large **fixed even** $t$. Set
$A_0=\lfloor n/2^{t+1}\rfloor$, $q_0=\lfloor n/2\rfloor$.
Increasing $C_6$ ensures $D\le P^{A_0}$ for large $n$.
Start $t$ consecutive windows at $j=(2^i-1)A_0$ for $0\le i<t$,
each of length $l=2^i A_0=A_0+j$, thus all through $q_0$.
At date $j$ the state $z_j$ lies on a grid of denominator
$DP^j$ and is nonzero since
$$
         P^j z_j=2^{uj+\sum_{a<j}\sigma_a}z_0\bmod1
$$
and $D$ is odd. Each window has at least one nonzero error
since $(Q/P)^l>DP^j$ and a zero step expands real magnitudes
by at least $Q/P$.

Each window alone allows the following description of $z_0$.

* Give the sum of the $j$ signs before the window, at a
  cost of at most $n+1$ choices.
* Starting at the left boundary, for each nonzero error in
  the window give its gap length $g$ from the preceding one
  (or from the boundary), the error itself, and the sum of
  the signs on those $g$ steps. Use a termination marker.

In fact, up to and including the last listed nonzero error,
the real transition across each gap is
$$
           z_{\rm new}=2^{ug+\text{sign sum}}P^{-g} z_{\rm old}
                            + e_{\rm last}/P .
$$
The remaining unlisted zero steps do not need their signs
encoded. For $r$ such steps the state just before them has
magnitude at most $(P/Q)^r/2$. Solving backwards gives an interval
for $z_j$ of length at most $(P/Q)^l<1/(DP^j)$. Thus $z_j$ is
determined and the first sign sum recovers $z_0$.

For each disjoint pair of consecutive windows, use the errors
in that pair through the first error of its second window.
Their total gap length measured from the start of the pair is
at least $A_0$. Thus their full log charges sum to at least
$\log(1+A_0)$ by multiplying the factors $1+g$. Consequently
$$
               M_{q_0}\ge (t/2)\log(1+A_0).
$$

Group paths by $m'=\lfloor M_{q_0}\rfloor$. There is at least
one window on which the log charges for the description sum
to at most $(m'+1)/t$, since every truncated gap is at most
the corresponding full gap. Take $C_7$ large enough that
$$
               \sum_{g\ge1} J_0(1+g)^{1-C_7}\le 1/2 .
$$
The sum of product weights $(1+g)^{-C_7}$ over **all lists**
of gap lengths, nonzero errors and per-gap sign sums is at most
two by the geometric series. Thus the number of possible initial
points at grade $m'$ is at most
$2t(n+1)\exp(C_7(m'+1)/t)$, including the choice of window
and of the preceding sign sum. Each such initial point contributes
at most $C_4 e^{-\theta m'}$ by (9). Summing for
$m'\ge(t/2)\log(1+A_0)-1$ proves (10) on taking $t$ large.
In fact any prescribed inverse power of $n$ is available by
increasing $t$ and hence $C_6$.

## 6. Fourier inversion at a larger modulus

For a particular list of signs define $U_1=Q$ and
$U_i=V_{n+1-i}$ for $2\le i\le n+1$. Use the $n$ block totals
$\log_2 U_i$ for $1\le i\le n$ in chronological inverse order.
The extra $U_{n+1}$ only indexes initial frequencies. With
independent block digits $a_i$ put
$$
           X_n=\sum_{i=1}^n\frac{P^{i-1}a_i}{U_1\cdots U_i},
                          \qquad N=DP^n .
$$
Interpreting powers of two as units modulo $N$, the absolute
value of the Fourier transform of $X_n$ at $l\bmod N$ equals
$W$ on the path
$$
      z_{n+1-i}=\frac{2lP^{i-1}(U_1\cdots U_i)^{-1}}N\bmod1,
                             \qquad 1\le i\le n+1 .
$$
The factor two is from $a_i=2d+3^5$. The path relation follows
by dividing consecutive formulas, or directly by multiplying
through by the powers of two. The terminal $z_n$ determines
$l$, and $z_0\ne0$ exactly for $D\nmid l$. Thus by (10)
there exists a list of signs with the sum of absolute Fourier
coefficients for $D\nmid l$ tending uniformly to zero. We may
even require $\lfloor n/2\rfloor$ ones, using the inverse power
version and the central binomial probability $\gg n^{-1/2}$.

Fix such a list. Fourier inversion conditional on it gives
uniformly for every residue $y\bmod N$
$$
          N\Pr(X_n=y\bmod N)
                =P^n\Pr(X_n=y\bmod P^n)+o(1).                 \tag{11}
$$

The independent $t_3$ choices in the $n$ blocks supply a uniform
law on a translate of the multiples of $3^3$ modulo $P^n$.
Indeed their normalized sum with digits $F(t_3)$ instead of $a_i$
is uniform modulo $P^n$ by looking at the first differing digit,
since all denominators are units and $F$ permutes residues modulo
$P$. Their actual scale factor $2d_3$ has ternary valuation three.
Thus the main term on the right of (11) equals
$27\Pr(X_1=y\bmod27)$. Fix a residue $a_0\bmod27$ of positive
mass there. It is a unit, and this mass is independent of
$n,D$ and the sign choices because $U_1$ is fixed. By (11)
every $y\equiv a_0\bmod27$ occurs modulo $N$ with probability
at least $c/N$ for some fixed $c>0$, once $n$ is large in
the range considered. Hence each such residue has at least
$cP^n/D$ different block sequences since every atom of the
product law on blocks has mass at most $P^{-2n}$.

## 7. From digits to first visits

Here are the details of the lift with variable totals.
Use $I_e(y)=(2^e y-1)/3$ from odd $y$ for $e\ge1$ when integral.
The output is odd and returns to $y$ in $e$ shortcuts with
one odd departure. Put $U=U_1\cdots U_n$,
$H'=S-m-\log_2 U$. Choose $1\le h\le 2\cdot3^4$ so that
$$
                  2^h\equiv2^{H'}z-3-9a_0\bmod3^5 .
$$
This is possible since the right side is a unit and two
generates the units by the valuation calculation in §2.

Take $g=H'-h\ge4m+R+100$ by the assumed slack in $S$, increasing
$C_0$ if necessary. Then
$$
             a'=I_h(I_g z)=(2^{H'}z-2^h-3)/9
                              \equiv a_0\bmod 27 .
$$
Reduction of the displayed congruence for $2^h$ modulo three
makes the first step legal. By $\log D\ll\log(2M)$ we may apply
§6 with the given $n$, taking $C_0$ sufficiently large.
Choose a sequence with
$$
                  X_n\equiv a'-P^n U^{-1}u_*\pmod{DP^n}.
$$
The blocks acting on $a'$ by their inverse letters now give
$$
                      v'=U(a'-X_n)/P^n\equiv u_*\pmod D .
$$
Indeed each block acts by $y\mapsto(U_i y-a_i)/P$. Integrality
of the output forces integrality throughout, as a nontrivial
ternary denominator could only grow. All these states are odd
and positive. Now
$$
                  w=s+2^m(v'-u_*)/3^p
$$
is integral in the required residue class. Its first $m$
parities are those of $s$ and $T^m w=v'$ by affine expansion.
Reversal realizes the required counts. Distinct block sequences
give distinct $w$ since its ordinary trajectory determines the
successive odd-return gaps.

Finally $a'\ge2^g z/18$, the blocks more than double their inputs,
and the intermediate odd values are at least the block input
divided by $3^b$. This follows from $I_e(y)\ge2^e y/6$.
All these states and $I_g z$ exceed $z$. At each inverse letter
the relative loss from the linear term is $2^{-e}/y$, so the
total of the losses is bounded by
$7\cdot2^{-g}+2b3^b/a'$. The initial affine error
$\Delta=u_*-3^p2^{-m}s$ lies in $[0,(3/2)^m]$.

Therefore $w=2^m(v'-\Delta)/3^p$ loses a further fraction at most
$18(3/2)^m2^{-g}$. By the lower bound on $g$ these losses sum
to at most $2^{-R}$, proving (2). This gives $w/2^m>z$ as well,
so no initial visit is possible during the first $m$ steps.
All later odd states before arrival exceed $z$, and no even state
equals $z$, proving (1).

## 8. Arithmetic checks

Run [check_linear.py](check_linear.py) with Python and assertions
enabled. It checks 1,404 first-step and 37,908 second-step
vanishing cases in (6) with the stated block parameters.
At smaller path modulus it checks 134,136 frequency coordinates
with variable signs, including recovery through the penultimate
state. Using the full $b,u$ from §1 and two blocks, it constructs
144 first visits by congruence search with both choices of the
second total, all at $S=8704$ and with at least 8,676 bits in
each starting integer. These are finite diagnostics. They do
not certify the asymptotic estimates.
