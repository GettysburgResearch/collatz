# Uniform expansion at every valuation and cofactor size

**PROPOSED written theorem.** Let $P=2^{n+1}$,
$F_{n,b}=b_{Q_n}E_n$ and $|b_q|\le1$ as in
[GLOBAL](GLOBAL.md). For $m,d\ge0$ set
$$
  \mathcal H_m=\{c:(c,6)=1,\ 2^m\le |c|<2^{m+1}\},\qquad
  t=n-m,\qquad w_r=b_{d+r}.
$$
Restrict the coefficients to the centered range
$|3^d c|<P/2$. If this range is nonempty then $t\ge1$.
With the joint characters of [OCTAVES](OCTAVES.md),
$$
 \boxed{\displaystyle
   \left(\sum_{\substack{c\in\mathcal H_m\\|3^dc|<P/2}}
       \left|\widehat F_{n,b}(3^dc)+
          \pi_t(d)\sum_{r\in\mathbb Z}w_r B_{-r}(c)\right|^2
                 \right)^{1/2}\ll t^{-1}.}                       \tag{1}
$$
In particular the unmarked profile error on a whole octave
is $O(1/t)$ in this norm. This complements the summed result
of GLOBAL. There is no additional factor of $\log|c|$.
For example the coefficient error is $O_\epsilon(1/n)$
uniformly for $|c|\le 2^{(1-\epsilon)n}$. The binomial
length here is **t**, which cannot in general be replaced
by n on exponentially growing frequency ranges.

More generally there are vectors $C_{m,i}(w)$ depending
only on the indicated data, with $\|C_{m,i}(w)\|_2\ll_i1$,
whose first term is the negative profile sum in (1), and
for every fixed integer $J\ge0$
$$
 \boxed{\displaystyle
   \left\|
     \big(\widehat F_{n,b}(3^dc)\big)_c -
        \sum_{i=0}^J C_{m,i}(w)\nabla^i\pi_t(d)
    \right\|_2 \ll_J (1+t)^{-(J+2)/2}.}                           \tag{2}
$$
The norm on the left is restricted as in (1), with
$\nabla a(d)=a(d-1)-a(d)$. In particular the norm of the
coefficient vector itself is smaller than any inverse power
of t when $|d-t/2|\ge t^{1/2+\eta}$ for fixed $\eta>0$,
by the fair binomial bounds.

Use the identity GLOBAL (3), OCTAVES §§1–2, MARKS §§1–2
and GRIDS §§1–2 with their inputs. The last step uses a
fixed string of zeros in the stationary series to handle the
possible loss from its Fourier multiplier at high frequency.
No real nonvanishing theorem is assumed.

## 1. Defining the coefficients

Use bold letters $\mathbf H_{m,j}^w(g)$ and
$\mathbf U_{m,s}(g)$ for the coefficient vectors on
$\mathcal H_m$ of $H_j^w(g)$ and $U_s(g)$ in OCTAVES.
They are linear in g. Put $\lambda=(1+z)/2$ and
$A_l(z)=\sum_h a_{l,h}z^h$ as in MARKS. Define the
following series by **formal Taylor coefficients at 1**
after expansion into the individual terms.
$$
 \begin{split}
  V(z)&=f+\sum_{l\ge0}\lambda^{-l-1} A_l(z),\\
  C_m(w,z)&=\sum_{s\ge0} w_{-s}\,z^s\lambda^m
                   \mathbf U_{m,s}(V(z))
           +\sum_{j\ge1}\lambda^{m-j}\mathbf H_{m,j}^w(V(z)),\\
  C_{m,i}(w)&=[(z-1)^i]C_m(w,z).
 \end{split}                                                       \tag{3}
$$
The notation for V means to apply the displayed operators
term by term. No evaluation of the density coefficients at
exceptional points is needed.

After distribution each term of $C_m(w,z)$ has the form
$\lambda^a B(z)$ with an integer a and a polynomial B of
vectors in the band. In the terms with $A_l$ assign a size
$L=1+m+s+l$ in the first sum and $L=1+|m-j|+l$ in the
second. Omit l on the terms with f alone. Both $|a|$ and
the degree of B are $O(L)$. The sum norm of its vector
coefficients at zero is $O_K(L^{-K})$ for every K, uniformly
in m and w. The number of terms of any one size is bounded
by a polynomial in L uniformly as well.

Indeed for the H terms this follows from OCTAVES (2)
and the polynomial number of coefficients in $A_l$.
For U use OCTAVES (3) and its proof on the increments.
The sup norm of $U_s(a_{l,h})$ decays faster than
any power in s by GRIDS §2. Translation of the argument
of that operator gives every inverse power in m on
the band by GRIDS (4), and bounded periodization together
with MARKS (4) gives the bound in l by the integral norm.
Take a geometric mean of the three bounds and sum in h.
This proves the assertion for all terms.

It follows that (3) is absolutely convergent at each
fixed Taylor order with uniform norm bounds, since each
differentiation costs a polynomial in L. Since $A_l(1)=0$,
the constant term is precisely the vector
$(-\sum_r w_r B_{-r}(c))_c$ by OCTAVES (4).

## 2. Using the effective time

For the moment consider the smoothed coefficients
$\widehat F_{n,b}(3^dc)\psi(3^dc/P)$,
where $\psi(y)=\mathbb E e(yR)$.
Exactly the following rule gives their vector.

1. For each term $\lambda^a B(z)$ above, replace the
   power a by $t+a$.
2. Discard terms with $t+a<0$.
3. Extract $[z^d]$ and sum.

In fact GLOBAL (3) writes the coefficients using the
polynomials $F_l(z)=\sum_q f_{l,q}z^q$ of MARKS.
For U one uses $z^sF_n(z)$ to read grade $d-s$, and
for H one uses $F_{n-j}(z)$ to read grade d.
The identity
$$
      F_k(z)=\lambda^k f+\sum_{l=0}^{k-1}\lambda^{k-l-1} A_l(z)
$$
is exactly the stated rule, including the omission of
$j>n$. The weights w are kept fixed when extracting
$[z^d]$.

For sizes $L>t/8$ both this answer and the proposed
Taylor terms cost $O_K(t^{-K})$ for every K after summing.
Use the fact that any nonnegative power of $\lambda$ has
coefficient sum norm one. The numerical cutoff can be
decreased by a fixed factor if needed. At smaller sizes
let $P_J(z)$ be the degree J Taylor polynomial at 1 of
$\lambda^a B(z)$. The polynomial
$$
     \lambda^{\max(a,0)}B(z)-\lambda^{\max(-a,0)} P_J(z)
$$
is divisible by $(z-1)^{J+1}$. The sum norm of the quotient
is bounded by that of B times a polynomial in L depending
only on J. Indeed formation of $P_J$ has this cost,
and each exact division by $z-1$ uses a list of partial
sums of polynomial length. Multiply the displayed difference
by $\lambda^{t-\max(-a,0)}$, of exponent at least $t/2$.
The coefficient maximum of this power times $(z-1)^{J+1}$
is $O_J((1+t)^{-(J+2)/2})$ by the difference estimate
of MARKS §3. Summing the quotient bounds proves (2)
for the smoothed coefficients, since
$[z^d]\lambda^t(z-1)^i=\nabla^i\pi_t(d)$.

## 3. Removing the stationary multiplier

Fix $0<\eta<1/\log_2 3-1/2$. If $d\le(1/2+\eta)t$,
then $|3^d c|/P\le 2^{-\delta t}$ on the entire band
for some fixed $\delta>0$. The half moment of R and
Parseval give an exponentially small cost to remove
$\psi$ there.

Otherwise $d>(1/2+\eta)t$. In this case the answer
on the right of (2) and the whole smoothed vector are
smaller than any power of $1/t$, by §2 taken to arbitrary
order and the binomial tail. To pass to the finite
coefficients choose a **fixed** integer K so large that
$|\psi(y/2^K)|\ge1/2$ on $|y|\le1/2$, by continuity at
zero. Replace f as the initial density in GLOBAL (3) by
$\rho(x)=2^K f(2^K x)$. The multiplier becomes
$\psi(3^d c/(2^K P))$. We claim the change to the
coefficient vector costs $O_A(d^{-A})$ for every A.

Here are details of the real comparison used for this
claim. The marked length-l output density $g^\rho_{l,q}$
of CLOCK (2) is the real stationary series with the first
l bits marked by their grade and the **next K bits forced
zero**. It satisfies
$$
        \sum_q\|g^\rho_{l,q}-f_{l,q}\|_1\ll_{A,K}(1+l)^{-A}.       \tag{4}
$$
Apply the proof of MARKS (4), coupling the same l bits.
The two fresh inputs have bounded half moments.
For its high frequencies the proof of MARKS (2) costs
at most $2^K$ for conditioning and a fixed loss for the
pair containing the grade boundary and the at most K
pairs containing forced zeros. Drop these discounts in
the pair-swap argument. For MARKS (3), if the octave cut
occurs before the forced block, use this bound on the
tail. If it intersects or follows that block, restrict
the initial word polynomials by the forced zeros already
read, separating by grade at l as there. The sum of their
squared norms is still bounded in terms of K, and the
remaining forced bits in the independent tail again
cost only a constant. This proves the same octave
estimate and hence (4).

The substitution in GLOBAL (3) now uses $g^\rho_{n,q}$
or $g^\rho_{n-j,d}$ in place of the corresponding marked
densities. All these inputs are bounded by $C_K f$ by
$\rho\le C_K f$ and positivity. Each U or H image of
a difference therefore has bounded supremum norm, and
its integral norm is bounded by the input integral norm
as in OCTAVES. For the U sum use (4) at l equal to n,
summing over at most $n+1$ terms at nonzero grades.
For H the lengths $l=n-j$ have $l\ge d$ whenever
the input is nonzero, so sum (4) from d to infinity.
In quadratic norm both costs remain smaller than every
inverse power of d after increasing A. Parseval proves
the claim.

Thus the coefficient vector times this new multiplier is
also negligible in the present case. The lower bound on
the multiplier on centered representatives proves the
same for the actual vector, completing (2).
