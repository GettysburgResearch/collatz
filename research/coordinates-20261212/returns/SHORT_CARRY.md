# Carry residues at variable shortcut lengths, without a height restriction

**PROPOSED.** Use the shortcut map $T(2a)=a$, $T(2a+1)=3a+2$.
Take a uniform odd date i on a positive ordinary cycle of least odd
period p and minimum s. Write $y=x_i$, $2^{a_i}x_{i+1}=3x_i+1$.
Use base-two logs and put
\[
        L=\lfloor\log s\rfloor,\qquad \gamma=\log 3,\qquad
        u=H_2(1/\gamma)=0.949955\ldots ,
\]
where $H_2$ is binary Shannon entropy in bits. Take $s\to\infty$.
There is **no upper bound** on any value or on the number of visits
above a specified height. All probabilities use the whole odd lap.

Fix $r\ge2$ and $0<\theta_1<\cdots<\theta_r<1$. Set
\[
  k_j=\lfloor\theta_j L\rfloor,\quad
  A_j=\lfloor\log y\rfloor-k_j,\quad
  l=\lfloor\tau L/\gamma\rfloor,\quad Q=3^l,
\]
where $\tau>0$ is sufficiently small and fixed. We look back l odd
steps and forward $A_j$ shortcut steps. The forward strings are
nested. Their lengths vary with the observation date.

Take the preceding halving word
$W=(a_{i-l},\ldots,a_{i-1})$. From the first $A_j$ future shortcut
parities starting at y compute
\[
       h_j=\#\{\text{odd departures}\},\qquad
       C_j=\sum_{v=0}^{h_j-1}3^{h_j-1-v}2^{t_v},
\]
using the zero-based times $t_v$ of those odd departures. Write
$[z]_b$ for the least nonnegative residue, with modular inverses
when needed. Our probe of the future string is
\[
             U_j=\left\lfloor
                \frac{[2^{-A_j} C_j]_{3^{h_j+l}}}{3^{h_j}}
                        \right\rfloor .
\]
Form $r-1$ residues, each in $[0,Q)$,
\[
          R_j=[U_j-2^{k_j-k_1} U_1]_Q,\quad 2\le j\le r.
\]
These use only the given finite future strings. They discard the
common additive term coming from y. For $R=(R_2,\ldots,R_r)$ we
prove
\[
 \boxed{\quad
 \max_v\Pr(R=v)\ll Q^{-(r-1)},\qquad
 H(R\mid W)\ge (r-1-u)\log Q-O(1).
 \quad}                                                            \tag{1}
\]
In particular, **two** forward strings suffice for a conditional
lower bound of $0.079\,l$ bits, even with the actual past word
given. The statistic is a specified projection of future decisions,
so this conclusion does not merely count the possibilities for
the variable lengths. Both the prescribed times and the size of
the trit block are important to the argument.

## 1. A near-uniform vector of trit blocks

Let $Y_j=T^{A_j}y$. The exact affine formula gives
\[
 \begin{split}
     2^{A_j}Y_j&=3^{h_j} y+C_j,\\
      0\le C_j&\le 2^{A_j-h_j}(3^{h_j}-2^{h_j}).
 \end{split}
\]
The inequality follows by $t_v\le A_j-h_j+v$. In particular
\[
          0\le Y_j/3^{h_j}-y/2^{A_j}<1.                           \tag{2}
\]
Set
\[
       V_j=\left[\lfloor Y_j/3^{h_j}\rfloor\right]_Q,\qquad
       z_i=2^{L+\{\log x_i\}}.
\]
Thus $V_j$ is a trit block of an actual future state, with the
low $h_j$ trits removed. By (2) it differs by at most one,
cyclically, from $\lfloor 2^{k_j-L} z_i\rfloor\bmod Q$.

Use [DIGITS §2, inequality (4)](../section/DIGITS.md#2-returning-from-angles-to-ordinary-digits)
as explained in [NORMAL §2](NORMAL.md#2-joint-real-frequency-estimate).
For fixed $0<d<1/4$ this bounds the mean of
$e(\omega z_i)=\exp(2\pi i\omega z_i)$ in modulus by $2^{-c_dL}$
uniformly for $2^{-(1-d)L}\le|\omega|\le 2^{-dL}$. The input in
DIGITS is the [Baker–Wüstholz logarithmic forms bound](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf).
Here one may repeat laps to meet the length condition. The
argument for folded phases uses just the lower floor on the states
to bound the error in their angular increments.

Choose $8d$ smaller than all gaps between consecutive entries of
$0,\theta_1,\ldots,\theta_r,1$. Take $0<\tau<d$ with
$2r\tau<c_d$. Every frequency
\[
                \omega=\sum_j n_j 2^{k_j-L}/Q,\qquad
                 |n_j|<Q,\quad(n_j)_j\ne0,
\]
lies in the above range in absolute value, by domination of the
last nonzero term. For each j test a prescribed interval of length
$1/Q$ at argument $2^{k_j-L}z_i/Q$, using the square modulus of
$Q^{-1}\sum_{a=0}^{Q-1}e(at)$ centered at its midpoint. It is bounded
below by an absolute positive constant throughout the interval.
Its Fourier coefficients before translation are nonnegative with
sum one, and the constant coefficient is $1/Q$. The product of
the r tests has average at most $Q^{-r}+2^{-c_dL}$. Allow the
bounded number of neighboring boxes required by (2). Hence
\[
                           \max_v\Pr(V=v)\ll Q^{-r}.               \tag{3}
\]
This uses no conditioning on the height of y or on a valuation.

## 2. Why the unknown height drops out

Modulo $3^{h_j+l}$ the affine formula gives
$Y_j\equiv 2^{-A_j}C_j+3^{h_j}2^{-A_j} y$. Taking upper trits,
\[
                  V_j\equiv U_j+2^{-A_j} y\pmod Q.                 \tag{4}
\]
Although the shift term is generally unknown, its coefficient
changes by the known ratio $2^{k_j-k_1}$. Thus
\[
                    R_j=[V_j-2^{k_j-k_1}V_1]_Q.
\]
Each prescribed R leaves at most Q vectors V. Equation (3) gives
the first part of (1). In particular the full residue vector R
has Shannon entropy at least $(r-1)\log Q-O(1)$.

The past word has average total clock at most
$l(\gamma+1/s)$ by multiplication around the lap, with no bound
on a single $a_i$. For any probability on the positive integers,
its entropy is at most its expected information cost against the
geometric law $g(a)=\gamma^{-1}(1-1/\gamma)^{a-1}$, by
nonnegativity of relative entropy. Use this on each letter and
sum by subadditivity. The resulting bound is
\[
 H(W)\le l\big(\log\gamma-(\gamma-1+1/s)\log(1-1/\gamma)\big)
       =u\log Q+O(l/s).
\]
Subtracting this from the lower bound on $H(R)$ proves (1).

There is also a list bound avoiding entropy. Given W, allow an
arbitrary list of at most $2^b$ possible vectors R. For
$1<c<2$ the probability that the list is correct **and** the
clock of W is at most $cl$ satisfies
\[
 \Pr(\text{success and }\sum W\le cl)
       \ll 2^{\,b+l c H_2(1/c)} Q^{-(r-1)}.                       \tag{5}
\]
Indeed the admissible words are bounded in number by
$\binom{\lfloor cl\rfloor}{l}\le 2^{lc H_2(1/c)}$ by positive
compositions and the binomial theorem. Sum the point-mass bound
over all the entries. For example $c=13/8$ leaves positive
probability of that clock condition by Markov's inequality, and
$cH_2(1/c)<1.563<\gamma$. For $r=2$ even lists of $2^{0.02l}$
entries then have exponentially small joint success probability
in (5).

An arbitrary high excursion can make an $A_j$ very large. The
conclusion does not bound the entropy rate per shortcut step of
such strings. The lower bound is tied to the minimum and to the
specific cut used for each string. It does not exclude a cycle.

## 3. Checkable finite kernel

[Normal.lean](Normal.lean) defines shortcut strings inductively.
Its theorems `rounded` and `eraseHeight` prove the floor comparison
in §1 and the two-probe cancellation in §2 for arbitrary such
strings, respectively. [test_short.py](test_short.py) checks the
carry bound, floors, congruences and 189430 short/long pairs over
$1\le y<1024$, $1\le l\le5$, and clocks from zero through
$\lfloor\log y\rfloor$. The analytic and entropy bounds are
written arguments.
