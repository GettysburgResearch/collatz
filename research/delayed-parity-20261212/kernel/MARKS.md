# Retaining the number of ones in the real stationary series

**PROPOSED written theorem.** Use fair independent bits
$b_1,b_2,\ldots$ in **outermost first** order, and
$$
 Q_s=\sum_{i=1}^s b_i,\quad
 R=\sum_{i\ge1} b_i\,3^{Q_{i-1}}2^{-i},\qquad
 R^{(s)}=\sum_{1\le i\le s} b_i\,3^{Q_{i-1}}2^{-i}.
$$
These are the affine maps $y\mapsto(3^b y+b)/2$.
The inputs are the real Fourier argument of
[FOURIER §§1–4](../trace/FOURIER.md) and its stated dependencies.
We do not impose that R has any particular ternary companion.
Let $f_{s,q}$ be the subprobability density of R on the event
$Q_s=q$. This exists since the sum over q has density f, with
$\|f\|_2<\infty$. Use $\pi_s(q)=2^{-s}\binom{s}{q}$ with
zero extension and $\nabla a(q)=a(q-1)-a(q)$.

There are fixed integrable signed densities $c_m$, $m\ge0$,
with $c_0=f$, such that for each fixed integer $M\ge0$,
$$
 \boxed{\begin{split}
   f_{s,q}&=\sum_{m=0}^M c_m\nabla^m\pi_s(q)+r_{s,q},\\
   \sum_q\|r_{s,q}\|_1+\sqrt{s}\sup_q\|r_{s,q}\|_1
       &\ll_M s^{-(M+1)/2}\qquad(s\ge1).
 \end{split}}                                                     \tag{1}
$$
For example, using only the first term, total variation
dependence of the grade and R is $O(1/\sqrt s)$ even for a test
resolving arbitrarily tiny intervals. The first correction is
nonzero, so this order is sharp. The error is absolute and
need not be small relative to an exceptional conditioning event.
The calculation has the same discrete differences as
[JETS](../renewal/JETS.md), for a different law.

## 1. A Fourier estimate uniform over where the grade stops

Use $\widehat g(t)=\int e(tx)g(x)\,dx$, with
$e(u)=\exp(2\pi i u)$. We first claim
$$
      \sum_q|\widehat f_{s,q}(t)|
          \ll \exp(-c\log^2(2+\log(2+|t|)))                      \tag{2}
$$
for all s. Multiply by arbitrary scalars of modulus at most
one indexed by q. The real triangle proof in FOURIER bounds
the absolute expectation of the character by
$\mathbb E \exp(-aW)$, where W counts its white pairs of
geometric gaps of total three, and proves precisely the
rate on the right. That majorant comes from swapping the
two possible orders of the gaps in each marked pair after
conditioning on all the pair totals. The mark $Q_s$ is
fixed by these totals except for the pair containing date s,
since the positions of both boundaries of every pair are
known. Discarding one discount factor costs at most $e^a$.
This works first with finitely many discounts by integrating
only over those swaps and then with all of them by bounded
convergence. Duality gives (2). Merely knowing the pointwise
unmarked estimate would not justify this step.

We also have, uniformly over s and integers $l\ge1$,
$$
  \left\|\sum_q|\widehat f_{s,q}(t)|\right\|_{L^2[2^l,2^{l+1}]}
                  \ll \exp(-c'\log^2(2+l)).                      \tag{3}
$$
Cut at the first l bits. Their intercepts $R^{(l)}=B/2^l$
have distinct integer numerators within each fixed grade a.
Indeed, reading in chronological order from the innermost
bit, its parity is that of B. Subtract the corresponding
term and divide the rest by two, repeating. For any subset
S of words at grade a the polynomial
$P_S(t)=2^{-l}\sum_{w\in S} e(t B_w/2^l)$ therefore has
squared integral $2^{-l}|S|$ on the indicated octave.

If $l\le s$, separate words only by a. By independence,
$\widehat f_{s,q}$ is the sum of these polynomials times
$\widehat f_{s-l,q-a}(3^a2^{-l}t)$. Sum absolute values over q
using (2). If $l>s$, separate the words by a and $Q_s$.
The remaining factor is now $\widehat f(3^a2^{-l}t)$ and (2)
again applies. Either way there are at most $(l+1)^2$ pieces
and their squared polynomial norms sum to one. On pieces with
$a\ge l/4$ the argument of (2) is at least $3^{l/4}$.
On the other pieces the squared norms sum to an exponentially
small binomial tail and the Fourier factors have sum norm at
most one. The triangle inequality and Cauchy–Schwarz give
(3), decreasing the decay constant. Negative t use conjugation.

## 2. Almost a binomial recursion in sum norm

Write
$$
 a_{s,q}=f_{s+1,q}-\tfrac12(f_{s,q}+f_{s,q-1}),\qquad
 \|a_s\|=\sum_q\|a_{s,q}\|_1 .
$$
Then
$$
                    \|a_s\|\ll \exp(-c''\log^2(2+s)).            \tag{4}
$$
Couple R with a sample having the same first s bits and a
fresh independent tail. Mark the first $s+1$ bits in the
original sample, using the same mark also on the second.
This gives exactly the two laws in the difference.
The two real coordinates differ by $3^{Q_s}2^{-s}$ times
a difference of independent tails. Thus
$$
     \sum_q|\widehat a_{s,q}(t)|\ll
       |t|^{1/2}\rho^s,\qquad
       \rho=(1+\sqrt3)/(2\sqrt2)<1 ,
$$
since $\mathbb E\sqrt R<\infty$ by subadditivity. This costs
exponentially little in squared integral through $2^{\epsilon s}$
for fixed sufficiently small $\epsilon>0$. For the rest use
(3) and sum the octaves. Plancherel and Cauchy–Schwarz over
$q=0,\ldots,s+1$ give the rate of (4) in the sum of $L^2$
norms, with a smaller positive constant. Use Cauchy–Schwarz
through $x=\exp(\delta\log^2(2+s))$ for small $\delta>0$,
and use the square-root moment for both laws beyond that x.
This proves (4).

## 3. Extracting as many terms as desired

Use ordinary vector polynomials in z, with coefficients in
$L^1(\mathbb R)$ and the norm in (4). Put
$F_s(z)=\sum_q f_{s,q}z^q$, $A_s(z)=\sum_q a_{s,q}z^q$,
$\lambda=(1+z)/2$. Iteration gives
$$
       F_s=\lambda^s f+\sum_{l=0}^{s-1}\lambda^{s-1-l}A_l .
$$
Define $c_m$ to be the degree m Taylor coefficient at 1 of
$f+\sum_{l\ge0}\lambda^{-l-1}A_l$, taken term by term.
Each fixed-order coefficient is absolutely summable by (4)
since differentiation costs only polynomial factors in l.
No convergence off 1 is required. Also $A_l(1)=0$, so
$c_0=f$.

For $l\le s/2$ replace $\lambda^{-l-1}A_l$ by its degree M
Taylor polynomial $P_l$ at 1. The polynomial
$A_l-\lambda^{l+1}P_l$ is divisible by $(z-1)^{M+1}$,
and its quotient has norm $\ll_M(1+l)^{2M+1}\|a_l\|$.
Indeed $\|P_l\|\ll_M(1+l)^M\|a_l\|$, and each exact division
uses partial sums on a list of length $O_M(1+l)$.
The coefficients of $\lambda^{s-1-l}(z-1)^{M+1}$ have sum
norm $O_M(s^{-(M+1)/2})$ and maximum $O_M(s^{-(M+2)/2})$
for sufficiently large s. Split the power into $M+2$ nearly
equal powers, pairing each difference with its own binomial
law. The sum norm of a first difference is twice the maximum
by unimodality. Use the remaining binomial maximum for the
extra half power. Thus (4) sums the replacement errors.
All actual and proposed terms with $l>s/2$ cost less than
any fixed inverse power of s by (4). This proves (1).

## 4. The first correction does not vanish

Let $L_b$ denote pushforward on densities by
$y\mapsto(3^b y+b)/2$. Then
$F_{s+1}=(L_0+zL_1)F_s/2$ by taking the outermost bit first.
The derivatives at 1 of $F_s/\lambda^s$ converge in $L^1$
to $c_1$ by the summable series in §3. Differentiating the
recursion gives
$$
          c_1=\tfrac12(L_0+L_1)c_1+\tfrac14(L_1-L_0)f .
$$
The two pushforwards differ on $(0,1/2)$ since only $L_0 f$
charges it. Indeed the law has positive mass in $(0,1)$ by
taking a long initial run of zero bits. Therefore $c_1\ne0$.
Equation (1) at $M=1$ yields
$$
    \sum_q\|f_{s,q}-\pi_s(q)f\|_1
        = 2\|c_1\|_1\max_q\pi_s(q) + O(s^{-1}).
$$
All statements concern the random real series. Passing to a
finite word with a deterministic zero tail requires a further
comparison on the scale of the actual tests.
