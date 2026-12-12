# Uniform decay for mixed real and ternary characters

**PROPOSED written theorem.** Use the same gaps in the real series R
and the ternary series Z of [the trace test](README.md). For every
integer $k\ge1$, real $\lambda$ and $\xi\in\mathbb Z_3^\times$,
$$
 \boxed{\displaystyle
 \left|\mathbb E e\left(\lambda R-
           \frac{[\xi Z]_{3^k}}{3^k}\right)\right|
       \ll \frac{1}{1+k+\log(1+|\lambda|)}.}                    \tag{1}
$$
Here $e(x)=\exp(2\pi i x)$ and brackets give the least residue.
We get arbitrary polynomial savings away from a window of width
$O(\sqrt{k})$ in log frequency, in the precise sense of (3) below.
Pure real and pure ternary estimates are inputs. The work is at the
mixed frequencies where the two phases can cancel for many digits.

In particular there is an extra square-root gain over bounding a
binomial kernel by its maximum. At an exactly integral frequency
a half-integral predecessor produces a discrete derivative. Long
runs of small phases force an approximation to this situation
partway through the calculation.

This gives **individual** coefficient control. It does not yet allow
summing $3^k$ characters with the prescribed phase at address one.

## 1. The recurrence and the window

Write $\{x\}_3$ for the negative-place part of a 3-adic number
taken modulo one. Thus $\{3^{-k}z\}_3=[z]_{3^k}/3^k$ for
$z\in\mathbb Z_3$, $k\ge0$. This is an additive character argument.
For $s\in\mathbb Z$, positive a and a ternary unit u put
$$
 F_s(a,u)=\mathbb E e(3^s a R-\{3^s u Z\}_3),\qquad
 z_s(a,u)=3^s a-\{3^s u\}_3\bmod 1,\qquad
 G_{i,s}=F_s(2^i a,2^i u).
$$
Write $z_{i,s}=z_s(2^i a,2^i u)$. Reading one fair bit b gives
$(R,Z)\stackrel d=(b+3^b(R',Z'))/2$, componentwise, with the
primed pair independent and distributed as the original. This
follows by memorylessness of the first gap. Consequently
$$
        G_{i+1,s}=\tfrac12(G_{i,s}+e(z_{i,s})G_{i,s+1}).         \tag{2}
$$
For $1/2\le a\le4$ and any u as above we will prove uniformly
for every $A>0$ and $n\ge1$,
$$
 \boxed{\displaystyle
      |G_{n,s}|\ll_A n^{-1}
                  (1+|s+n/2|/\sqrt n)^{-A}.}                    \tag{3}
$$
This implies (1). Take $\lambda>0$ by conjugation when nonzero,
$n=\lfloor\log_2(3^k\lambda)\rfloor$, $s=-k$,
$a=2^{-n}3^k\lambda$, $u=2^{-n}\xi$. When $n\ge1$, use (3),
separating $k>2n$ if necessary. When $\lambda=0$ or $n\le0$
use the pure ternary estimate below with a real perturbation
of size at most $2\cdot3^{-k}$.

We will use throughout the uniform bounds
$$
 \sup_{1/4\le a\le8,\ u\in\mathbb Z_3^\times}
          |F_s(a,u)|\ll_A(1+|s|)^{-A}.                         \tag{4}
$$
For $s\ge0$ this is [real decay](FOURIER.md) (1). For $s<0$
remove the real phase at cost $O(3^{s/2})$ since
$\mathbb E\sqrt R<\infty$ by subadditivity and
$\sqrt3\,\mathbb E 2^{-G_1/2}=\sqrt3/(2\sqrt2-1)<1$.
The primitive ternary bound follows from
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
or directly from [the white point estimate](../local/TRIANGLES.md)
following Weaver and Wren. Indeed, condition on the sums of the
first $\lfloor -s/2\rfloor$ pairs of gaps and all remaining gaps.
Every pair of sum three at a white point contributes a factor
$\le\cos(\pi\epsilon)\le\exp(-\epsilon^3)$ by interchanging
the two orders of its gaps. The tail after $-s$ gaps vanishes
in this character. This proves (4).

Let $P f(s)=(f(s)+f(s+1))/2$. Thus $|G_{i+j}|\le P^j|G_i|$,
and $P^j$ moves a point mass left by a $\operatorname{Bin}(j,1/2)$
variable. In particular the rows have uniformly bounded $\ell^1$
norm, and for fixed $\eta>0$, $0\le i\le n$,
$$
 \sum_{|s+i/2|>\eta n}|G_{i,s}|\ll_{A,\eta} n^{-A}.             \tag{5}
$$
Use (4) outside the initial half-width $\eta n/2$, then the
binomial tail. Both conclusions hold on the larger compact
interval of (4).

## 2. A derivative at integer frequencies

For every positive odd h prime to three let
$B_s=F_s(h/2,h/2)$. For all s, $z_s(h/2,h/2)=1/2\bmod1$.
For negative s this follows by subtracting the ternary residue
from $h/2$ and dividing by $3^{-s}$, leaving an odd half-integer.
The phase vanishes for all doubled frequencies $2^j h$, $j\ge0$.
Thus
$$
      F_s(2^j h,2^j h)=\tfrac12 P^j(B-B(\cdot+1))(s).           \tag{6}
$$
Uniformly in h, $\|B\|_1\ll1$, by writing $h/2$ as a nonnegative
dyadic power times a real number in $[1/2,1]$ and rescaling
the ternary component as well. Use (4) and contraction.
The $\ell^1$ norm of the difference of the binomial kernel and
its unit translate is twice its maximum by unimodality.
Hence the norm of (6) is $O((1+j)^{-1/2})$. This also holds
for even h prime to three by absorbing all its factors of two
into the exponent.

## 3. A quiet path

Fix an integer K to be chosen large, $m=\lfloor n/(4K)\rfloor$,
$\epsilon=1/20$, and then $\eta>0$ sufficiently small in terms
of K. Take n sufficiently large. At time i a path moves from
$s_i$ to $s_i$ or $s_i-1$. Call a starting site white when
$\|z_{i,s_i-1}\|_{\mathbb R/\mathbb Z}>\epsilon$.
Suppose there is **any** path at m consecutive starting sites
$l\le i\le r=l+m-1$ in the second half of the times
$\lfloor n/2\rfloor,\ldots,n-1$ with
$$
      |s_i+i/2|\le\eta n,\qquad \|z_{i,s_i-1}\|\le\epsilon .
$$
Write $d_i=1-s_i>0$ and let $w_i$ be the signed small lift of
$z_{i,s_i-1}$. Then
$3^{d_{i+1}-d_i}w_{i+1}=2 w_i$ exactly. The equality holds
modulo one by the character relations and the difference is
at most $5\epsilon<1$ in absolute value. In particular
$$
 h=2^l a-3^{d_l}w_l\in\mathbb Z,\quad
      2^i a-3^{d_i}w_i=2^{i-l}h\equiv2^i u\bmod 3^{d_i}.
$$
So $h\equiv2^l u\bmod 3^{d_r}$, and
$|2^l a-h|\le\epsilon 2^{l-r}3^{d_r}$. Since
$\nu=\log 2-\tfrac12\log 3>0$, $h/2^l=a+O(\exp(-\nu r+\eta n\log3))$.
In particular h is positive and prime to three.

Compare the **whole row** at $t=\lfloor(l+r)/2\rfloor$ with
$F_s(2^{t-l}h,2^{t-l}h)$. On $|s+t/2|\le\eta n$ one has
$-s\le d_r$, and hence the ternary characters agree.
The difference in real frequencies is at most
$$
  \epsilon 2^{t-r}3^{s+d_r}
       \ll\exp(-\nu(r-t)+2\eta n\log3)\ll_K\exp(-c_K n).
$$
Here we may take $\eta<\nu/(100K\log3)$. The square-root
moment bounds the error on these $O(n)$ sites.
Off the strip use (5) for **both** rows, with second starting
pair $(h/2^l,h/2^l)$. The resulting $\ell^1$ difference is
$O_{A,K}(n^{-A})$. By (6) the original row therefore has
norm $O_K(n^{-1/2})$ at time t and, by contraction, at n.
The phases after t need not agree.

## 4. When there is no quiet path

Take $L=\lfloor n/2\rfloor$ and start a fair path at a point
in the row $G_L$. Its two choices from site s are stay
(weight 1) and move left (weight $e(z_{i,s-1})$), with
probability $1/2$ each. This gives (2) by summing into
each destination. At a white start with at least two dates
left, read **two** steps together. Keep the two equal-bit
cases separate and join the two mixed cases. They have the same
destination. Their phases in turns differ by $z_{i,s-1}$ up to
sign because $z_{i+1,s-1}=2z_{i,s-1}$. At other starts read
one step. The decision is made before the next bit is read.

Consequently the final norm is bounded by
$$
  \sum_s |G_{L,s}|\,\mathbb E_{L,s}\alpha^{\,J},
       \qquad \alpha=\cos(\pi\epsilon)<1,
$$
where J counts mixed outcomes on the two-step trials. Indeed,
condition on the compressed walk that keeps only the destination
on each trial. The two mixed orders are equally likely and
all later decisions coincide. Their average contributes modulus
at most $\alpha$. This argument uses no conditioning on staying
in the strip.

Now split this positive upper bound using the original fair
paths. Paths ever leaving the strip $|s_i+i/2|\le\eta n$ cost
$O_{A,\eta}(n^{-A})$, by the proof of (5) and a union bound
using $P^{i-L}|G_L|\le P^i|G_0|$. All paths staying in it must
have at least K trials. Otherwise there are at most $K-1$ trials
of length two and at most K runs of ordinary single steps,
each shorter than m except possibly for the single final
date. This would use fewer than $n-L$ steps for large n,
or yield a forbidden quiet path.

On paths having at least K trials keep just the first K trial
factors. The unrestricted expectation with this event imposed
is at most $\rho^K$, $\rho=(1+\alpha)/2$. Indeed, up to the start
of the K-th trial the earlier factors and its existence are
known, and its conditional mean factor is $\rho$. Then drop
the requirement that this trial occurs and repeat. This proves
the bound even though the number of trials is random.

For $M(n)=\sup_{a,u}\|G_n\|_1$ on $1/2\le a\le4$, combining
with §3 and fixing K with $\rho^K<1/4$ gives
$$
             M(n)\le C_K n^{-1/2}+\tfrac14 M(\lfloor n/2\rfloor).
$$
Increasing the constant for bounded n, induction gives
$M(n)\ll(1+n)^{-1/2}$. Smoothing over the last half by P now
gives $\sup_s|G_{n,s}|\ll n^{-1}$.

## 5. Polynomial tails

Let $H_j(n)=\sum_s|s+n/2|^j |G_{n,s}|$, $H_0(n)=\|G_n\|_1$.
For $j=2$, the centered binomial has zero mean, so
$$
   H_2(n)\le H_2(L)+\tfrac{n-L}{4} H_0(L)
           \le H_2(L)+O(\sqrt n).
$$
Thus $H_2(n)\ll\sqrt n$ and by Cauchy $H_1(n)\ll1$.
For any integer $j>2$ the triangle inequality, binomial
expansion and induction on j give
$$
 H_j(n)\le H_j(L)+O_j\left(
       \sum_{b=0}^{j-1}n^{(j-b)/2}H_b(L)\right)
 \le H_j(L)+O_j(n^{(j-1)/2}).
$$
Here we used the standard centered absolute moment bound for
the fair binomial, immediate by integrating its tail bound.
Summing over successive halvings gives $H_j(n)\ll_j n^{(j-1)/2}$
for $n\ge1$. In the last convolution $P^{n-L}|G_L|$, either
the starting displacement or the binomial deviation is at
least $|s+n/2|/2$. For the first use $H_j(L)$ and the maximum
binomial probability. For the second use $H_0(L)$ and the
pointwise binomial bound $O(n^{-1/2}\exp(-c\,|s+n/2|^2/n))$
on those terms, from the successive ratios away from the mode.
Together with the central bound this proves (3).
