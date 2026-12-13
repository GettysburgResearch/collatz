# Uniform point probabilities with all four counts retained

**Under repair.** Splitting off t outer letters in FINITE_SUMS §3
leaves the child denominator at $2^d$, not $2^{d-t}$. Consequently
the use of the finite Bessel estimate at that step is unjustified.
The conclusion in this file is pending a replacement argument.

**Proposed written theorem.** We strengthen
[FINITE_SUMS](FINITE_SUMS.md) to an estimate with the **absolute
value inside the sum over the counts of odd steps**, with a
power error. It applies separately at every residue. This allows
a change of the target depending on the entire count tuple.

Let w be a uniform word on n bits, q its number of ones, and
$C=C_n(w)$ the affine numerator from FINITE_SUMS. Write
$p_{n,j}=2^{-n}\binom nj$, extended by zero. Use four independent
copies. For any choice of signs $\sigma_i\in\{1,-1\}$ put
$g_\sigma$ equal to the density of the signed sum of four
independent stationary endpoints on S as in [SOLENOID](SOLENOID.md).
It exists and is continuous by the fourth moment. For
$\mathbf j\in\{0,\ldots,n\}^4$ set
$p(\mathbf j)=\prod_i p_{n,j_i}$ and
$$
  D_{\mathbf j}(z)=2^n\Pr\left\{
       \mathbf q=\mathbf j,\ \sum_{i=1}^4\sigma_i C_i\equiv z
                                                    \pmod{2^n}\right\}.
$$
There is an absolute $c>0$ such that
$$
 \boxed{\quad
    \sum_{\mathbf j}\ \max_{z\bmod2^n}
        |D_{\mathbf j}(z)-p(\mathbf j)\,
                        g_\sigma(\tau(z/2^n))| \ll n^{-c} .\quad}    \tag{1}
$$
The following are specific consequences.

* With all signs positive or two of each, **for every residue z**
  the law of the four counts conditional on the sum at z is within
  $O(n^{-c})$ in total variation of four independent fair binomials.
  Indeed the limiting density has a positive minimum by SOLENOID.
* For those signs one may choose **any function** $z(\mathbf j)$.
  The probability of hitting this moving residue is between
  positive constants times $2^{-n}$ for large n. Conditionally
  the count weights are $p(\mathbf j)g_\sigma(\tau(z(\mathbf j)/2^n))$
  renormalized to total mass one, up to $O(n^{-c})$ in total variation.
* Except on a set of tuples of product binomial mass $O(n^{-c/2})$,
  the local limit given the four exact counts holds with uniform
  absolute error $O(n^{-c/2})$ in the normalized probabilities.
  This is Markov's inequality applied to (1). It gives no
  guarantee for a specific exceptional tuple, such as all counts
  exactly equal to the central value.

Sections 1–4 give the quantitative spectral statement. Section 5
derives (1). Section 6 gives an application to arbitrary prescribed
fibres including grade-dependent seed choices.

## 1. A vector for each frequency

Define a vector indexed by all integer counts j by
$$
 A_n(a)_j=\mathbb E[{\bf1}_{q=j}\ e(a C_n/2^n)],\qquad
                  M_n(a)=\|A_n(a)\|_1 .
$$
Use counting measure in all norms on frequencies. In particular
$\|A_n\|_{4,1}^4=\sum_{a\bmod2^n}M_n(a)^4$. Let $B_0=n^{.58}$.
For $H(r)\le B_0$ use $F_n([r]_{2^n})=f(r)$, and let $F_n=0$
on the remaining residues. Here f is the transform of $\nu$
on $\mathbb Z[1/3]$, with $H(r)$ as in SOLENOID. The small r are
distinct even modulo $2^{n-\lceil n^{.60}\rceil}$ for large n.

Our estimate is
$$
       \boxed{\quad
           \| A_n - F_n p_n\|_{4,1} \ll n^{-c}.\quad}                \tag{2}
$$
The proof keeps the choices of phases in a test of the count
arbitrary, even allowing different choices at each frequency.
This is stronger than a scalar bound with one test fixed throughout.

First,
$$
 \sum_{a\bmod 2^k} M_k(a)^2\ll\sqrt{k+1},\qquad
            \|M_k\|_4\ll(k+1)^{1/8}.                               \tag{3}
$$
The proof of (4) in FINITE_SUMS already sums the norms of
the individual grades. Use $M_k\le1$ for the second assertion.
For odd a and any interval J of nonnegative integers of length
at most $k/4$, we also have
$$
              \sum_{j\in J}M_k(3^j a)^2\ll_\epsilon k^\epsilon       \tag{4}
$$
for every $\epsilon>0$. To check this detail, take a single
count v of mass p. The conditional distribution of $C_k$ has
density at most $1/p$ relative to uniform by distinctness within
a count. The diagonal moment proof in FINITE_SUMS §2 therefore
gives for that count, with its mass included, an $\ell^2(J)$
norm at most $C_h p^{1-1/(2h)}$, for any fixed sufficiently
large integer h. Indeed transfer the $2h$-th moment against
density at most $1/p$ before taking the root. Sum the bounds
over v and use $\sum_v p_{k,v}^{1-1/(2h)}\le (k+1)^{1/(2h)}$.

## 2. The short lifts are the only possible exceptions

Write $D=\lceil n^{.60}\rceil$. We claim that
$$
       \sum_{a\text{ outside (6) below}} M_n(a)^4\ll n^{-c}.        \tag{5}
$$
The set to keep is
$$
             a=r+2^{n-D}u,\qquad H(r)\le B_0,\quad u\bmod 2^D .   \tag{6}
$$
The proof of FINITE_SUMS §§3–4 applies with the following checks.

Split off t outer letters at a primitive frequency a of depth d
with $d>D$. Summing absolute values over the final count gives
$$
           M_d(a)\le\sum_j |A_t(a)_j|\,M_{d-t}(3^j a).
$$
The prefix saving by cold runs in §3 there already used the
sum of absolute values. At the child use (4) in place of (5)
there. The same exceptional lift conclusion follows with the
same parameter choices. For a frequency $2^v a$ with a odd,
$d=n-v$, peeling v outer letters gives
$$
              M_n(2^v a)\le\mathbb E M_d(3^{Q_v} a),
                 \quad Q_v\sim\mathrm{Bin}(v,1/2).
$$
Thus both the count of exceptional exponents and the contraction
of the squared norm on a whole subgroup in §4 there remain valid.
The power bound in (5) follows by summing the dyadic gains
$O(L^{-2\delta})$ for $L\gg D$.

## 3. Keeping the total count through a long average

Take $l\asymp n$ and define, for $u\bmod 2^D$,
$$
 B_l(u)_j=\sum_b p_{l,b}\,A_D(3^b u)_{j-b},
                         \qquad N_l(u)=\|B_l(u)\|_1.
$$
At $u=0$ the vector is $p_{l+D}$. We prove the power saving
$$
                        \sum_{u\ne0}N_l(u)^4\ll n^{-c}.            \tag{7}
$$
If u has order $2^d$, write $u=2^{D-d}a$ with a odd. We
can replace the pair $(l,D)$ by $(L,d)=(l+D-d,d)$ and u by a.
This follows by combining the first $D-d$ bits with the outer
binomial count. In fact $N_l(u)=M_{l+D}(2^l u)$.
On any band $m\le d<2m$, (3) and averaging over the excess
bits bound the square sum by $O(\sqrt m)$.

If $d\ge\sqrt n$, the binomial average of $M_d(3^b a)$
bounds $N_l(u)$. The interval argument of FINITE_SUMS §5 with
(4) gives an upper bound $O_\epsilon(n^{-1/4+\epsilon})$,
sufficient by the square sum $O(\sqrt D)$.
For $1\le d<\sqrt n$ we instead use the exact input bijection.
For uniform $X\bmod2^d$ write $Q(X)$ for its count in d steps.
Then $C_d\equiv-3^{Q(X)}X\bmod2^d$ and the vector has entries
$$
      B_l(u)_j=\mathbb E_X p_{L,j-Q(X)}\ e(-a3^j X/2^d)
                                                   \quad(j\ge0).
$$
Replace the probability by $p_{L,j-\lfloor d/2\rfloor}$.
The new entries vanish since a is odd. The summed absolute
error is at most
$$
     2\max_b p_{L,b}\ \mathbb E|Q(X)-\lfloor d/2\rfloor|
                                        \ll\sqrt{d/n}
$$
by unimodality and the binomial variance. This gives (7)
even when the total count is observed. In particular there
is no need to wait for mixing modulo a long multiplicative
order.

## 4. Separating the early and late letters in the vector norm

Use $s=\lceil n^{.62}\rceil$, $l=n-D-s$, and $q_0=\lfloor s/2\rfloor$.
Write $\mathcal T_h V$ for the count translation with
$(\mathcal T_h V)_j=V_{j-h}$. In the coordinates (6), the
first split of FINITE_SUMS §6 gives
$$
   A_n(a)=\sum_q A_s(r)_q \mathcal T_q B_l(3^q u)
                   +O_{\ell^1(\text{counts})}(e^{-c s}).            \tag{8}
$$
Indeed the early approximation only drops the short character
on the exponentially contracted remainder. The expected absolute
error already bounds the sum of errors with the counts displayed.
The number of frequency pairs in (6) is $\exp(o(s))$.

We may replace both occurrences of q in the translated B term
by $q_0$ at power cost in the mixed norm. The count of the first
s letters acts simultaneously on the total index and the last D
letters' frequency. In particular for every nonnegative integer h,
$$
      \mathcal T_h B_l(3^h u)
                     =\sum_b p_{l,b-h}\mathcal T_b A_D(3^b u).      \tag{9}
$$
By (3), permutation
of the frequencies u, and the variation of the binomial kernel,
$$
 \|\mathcal T_q B_l(3^q u)-\mathcal T_{q_0} B_l(3^{q_0}u)\|_{4,1}
                   \ll |q-q_0| n^{-1/2} D^{1/8}.
$$
The q-th scalar amplitude on the short lifts has fourth norm
at most $p_{s,q}^{3/4}$ by its maximum $p_{s,q}$ and squared
norm at most $p_{s,q}$, using distinctness of the lifts
modulo $2^s$. Multiplying the two norms for each q and summing
gives a total cost
$$
          \ll n^{-1/2}D^{1/8}\sum_q |q-q_0|p_{s,q}^{3/4}
          \ll n^{-1/2}D^{1/8}s^{5/8}\ll n^{-.0375}.
$$
For the second inequality apply Hölder to the first and second
weighted binomial sums used in (11) of FINITE_SUMS, or use the
usual Gaussian upper bound for the binomial mass.

Now $\sum_q A_s(r)_q=f(r)+O(e^{-c s})$ as in FINITE_SUMS §6.
The factored vector on $u\ne0$ has power-small mixed norm by
(7) and $\sum_r |f(r)|^4<\infty$. At $u=0$ the count vector
$\mathcal T_{q_0}p_{n-s}$ differs from $p_n$ in first norm
by $O(\sqrt{s/n})$ by the same binomial variation inequality.
This proves (2).

## 5. Inversion

At frequency a the vector on quadruples is the tensor product
of four copies of $A_n(a)$ with conjugation in the negative
positions. The sum norm of a tensor product is the product
of the sum norms. By (2), telescoping over the four factors
and applying Hölder over a, the total first norm of the
replacement by $F_n(a)p_n$ in each factor is $O(n^{-c})$.
Here $\|F_n\|_4$ is bounded by SOLENOID, hence $\|A_n\|_{4,1}$
is bounded as well. By inversion this controls the sum of
the maxima in (1). Extending the Fourier series of the limiting
density from $H(r)\le B_0$ costs only $O(n^{-c})$, since
the dyadic proof of (1) in SOLENOID gives a power tail in the
height. This proves (1).

## 6. Each prescribed solenoid fibre

Take any $\psi_i\in S$, possibly depending on n. As in
[the earlier finite table](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/SOLENOID.md)
write $Z_{i,q}=(x_{i,q},z_{i,q})\in[0,1)\times\mathbb Z_3$
for the representative of $3^{-q}\psi_i$. For independent
words take
$$
   P_i=\pi\big((3^{q_i}Z_{i,q_i}+C_i)/2^n\big),
                 \qquad 2^n P_i=\psi_i,
$$
where the numerator $C_i$ is added in both coordinates.
Then uniformly over all these fibres,
$$
   \sum_{\mathbf j}\ \max_{2^n y=\sum_i\sigma_i\psi_i}
     \left|2^n\Pr(\mathbf q=\mathbf j,\ \sum_i\sigma_iP_i=y)
                             -p(\mathbf j)g_\sigma(y)\right|
                                    \ll n^{-c}.                    \tag{10}
$$
Indeed, for each tuple the fixed shifts
$d_{i,j_i}=\pi(3^{j_i} Z_{i,j_i}/2^n)$ turn the equation into
a single numerator residue at
$\tau(a/2^n)=y-\sum_i\sigma_i d_{i,j_i}$. Apply (1).
For $.45n\le j_i\le.55n$ all shifts have exponentially
small real representatives and ternary components divisible
by $3^{\lfloor.45n\rfloor}$. In the Fourier series for
$g_\sigma$ the terms of height at most $B_0$ therefore
change by at most exponentially small times the absolute
coefficient sum. The remaining tail has the power saving
used above, and the other tuples have exponentially small
product probability. This proves (10).

The restriction to the indicated representatives can also
be relaxed to any lifts with real coordinates bounded by
$2^{\kappa n}$ for fixed $\kappa<1-(\log_2 3)/2$, and integral
ternary coordinates. The proof uses a sufficiently small fixed
neighborhood of half in place of the displayed count range.
It still applies when the representatives depend on the entire
tuple of counts.

In particular the all-positive version of (10) gives a local
limit with the same limiting density on **every** specified
fibre. This still averages over four independent histories.
No lower bound on the probability for a single prescribed
history is deduced.
