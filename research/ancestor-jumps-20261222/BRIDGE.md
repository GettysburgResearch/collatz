# A two-ended ballot estimate with an error term

**PROPOSED.** This supplies the finite-window asymptotic for
[ordinary counts](COUNT.md). All variables here are Bernoulli words
with independent Haar input. Write $p,H,\rho,\kappa,L_n,P,U^\pm$
as in [Walk](WALK.md). Use $E_L,c_\infty$ from [Entry](ENTRY.md),
and $\Phi(s)=\nu\{M<s\}$ from [Jump sizes](SIZES.md).

## 1. A uniform form of the ballot estimate

Two heights may grow with the word length. For $a,y>0$ with
$y=a+q-pm$, the following product estimate holds:
$$
 \left|m^{3/2}P_m(a,q)-\kappa U^-(a)U^+(y)\right|
 \ll U^-(a)U^+(y)\frac{1+a+y}{\sqrt m}.                          \tag{1}
$$
Here $P_m(a,q)$ counts paths of specified count under $P$, strictly
positive after starting at $a$. When $a=0$ we use the positive word
law and replace $U^-(0)$ by 1. On $h>0$, $U^\pm(h)\asymp1+h$.
The upper bound is in Walk. For the lower bound, a centered walk
reaches every fixed level almost surely by the survival estimate
applied with the opposite sign. Each new record adds at most one,
so there are at least $\lceil h\rceil$ records below $h$ including
date zero. Reverse the letters at each specified date as in Walk.

For $a=0$ use the coefficient identity in Walk §1. It yields
$$
    |m^{3/2}P_m^+(q)-\kappa U^+(y)|\ll (1+y)^2/\sqrt m.           \tag{2}
$$
Indeed for $y\ge\sqrt m$ the claim follows from the ballot upper
bound. Otherwise the deviation in the binomial factor is at most
$y$. At short lengths $i\le m/2$ the error of the scaled binomial
atom from $\kappa$ is $O((i+(1+y)^2)/m)$, by Stirling for bounded
standardized deviations. Sum the $i/m$ term using the row bound
$O((1+y)^2 L_i)$, and the other using $U^+(y)\ll1+y$.
The long lengths and missing tail cost $O((1+y)^2/\sqrt m)$ by the
same row bound and the maximum binomial atom. This proves (2) and
its negative counterpart.

Now split at the minimum as in Walk (3). On the part with short
negative piece of loss $d<a$ and length $i\le m/2$, the positive
piece has gain $y-a+d\le y$. Its (2) error summed over the short
side is $O(U^-(a)(1+y)^2/\sqrt m)$. Extending the short side,
and changing the long normalization from $(m-i)^{3/2}$ to $m^{3/2}$,
cost $O((1+a)^2 U^+(y)/\sqrt m)$ by the short-side row bound.
The other half exchanges $a,y$. Pairs omitted on the separating
equality have total length $m$, hence one side of length at least
$m/2$, and obey the same tail bounds. This proves (1). In particular
the relative error is linear in the boundary heights.

## 2. First failure at the terminal end

For $s>0$ and a last block $b$ of length $k$, write $T_k(s)$ for
the terminal test **passing** as in Jump sizes §2. Fail when some
eligible positive word $v$ has
$$
          m=|v|\le k,\qquad q(v)\le q(b),\qquad h=\sigma(v)\ge s.
$$
This is a test on the finite block alone. As $k$ increases from zero
successes are nested. Under $\nu_s$ all suffix heights are below
$s$ and the remaining height after reading $k$ symbols backwards is
$y=s-S_k>0$. For any fixed $b_0\ge0$,
$$
 \int_{T_{k-1}(s)\setminus T_k(s)}
                  (1+s-S_k)^{b_0}\,d\nu_s
             \ll_{b_0} (1+s)L_k.                               \tag{3}
$$

To prove this, a first detection at $k$ has a witness of length
$m\le k$. At date $m$ let $g=q(v)-q(u_m)=h-S_m>0$. Immediately
before that block the remaining height is $s-S_m\le g$. Either
$k=m$ or the older letters must supply the missing $g$ ones, with
the last required one at distance $r=k-m$. In fact $g>0$ excludes
$k=m$; retaining that case as an upper bound is harmless.

For precision, redo the count of [Matching §3](MATCH.md) for fixed
$g,h,m$ with a constraint on the older past. At each fixed past the
number of translations is at most $2j+1$ for fusion at $j$, and the
probabilities of the resulting words were bounded uniformly in the
translation. The sum over $j$ is at most a fixed polynomial in $1+g$
times $(1+h)L_m\rho^g$ before integrating that past. This follows
by summing trivially to $j\le g^8$ and using Matching (5) thereafter.
The older measure is dominated by $\bar\nu_g$. Its total is $O(1+g)$.
If $g\le pr/2$ and $r$ is large, at most $g$ ones in $r$ letters
cost $O((1+g+r)e^{-c r})$ by Walk (5) and the binomial tail.
Otherwise retain half the exponential $\rho^g$ to pay for $r$.
The height weight in (3) is at most $(1+g+r)^{b_0}$.
At given $g$, $s\le h<s+g$ allows at most $1+g$ scores, and
$1+h\le(1+s)(1+g)$. Summing now gives
$O_{b_0}((1+s)L_m e^{-c' r})$ at each $m$; convolution proves (3).
Consequently $\Phi_L(s)=\nu_s(T_L(s))$ differs from $\Phi(s)$ by
$O((1+s)/\sqrt{1+L})$.

## 3. The two boundary tests

For $1\le L\le n/4$ and a possible score $s=q-pn>0$, let $B_{n,L}(s)$
be the probability under $P$ and independent Haar input of a positive
length-$n$ word with score $s$ passing both $E_L$ and $T_L(s)$. Then
$$
 n^{3/2}B_{n,L}(s)
 =\kappa c_\infty\Phi(s)+
     O\left((1+s)^2(n^{-1/2}+L^{-1/2})\right).                   \tag{4}
$$
Applying a bounded-height approximation just at time $L$ would face
typical heights of order $\sqrt L$. Instead expand each indicator as
one minus the sum of its disjoint **first** failures.

For the initial end use the unit mass at time zero and height zero
with positive sign. At each $1\le i\le L$ use the negative of the
first failure mass in Entry (2) with its height $a=\sigma(w_i)$.
For the terminal end use mass $U^+(s)$ at time zero and height $s$
with positive sign, and the negative of the masses in (3) at times
$1\le k\le L$ with heights $y=s-S_k$. Denote these signed measures by
$\alpha_i,\beta_k$ respectively. Their total masses summed over dates
are $c_L$ and $\Phi_L(s)$. Their total variations, even weighted by
$1+a$ or $1+y$, are bounded by $O(L_i)$ and $O((1+s)^2 L_k)$,
respectively, including time zero.

Multiply these two expansions. For fixed end blocks, the middle
$m=n-i-k$ letters must take the path from $a$ to $y$ at the required
count. Their exact factor against the product of the two signed
measures is
$$
                   \frac{P_m(a,y-a+pm)}{U^-(a)U^+(y)},           \tag{5}
$$
with denominator's initial factor 1 at $i=0$. The count is integral
because the end heights come from actual blocks and $s+pn$ is an
integer. An impossible count gives zero. Formula (5) just cancels
the two harmonic weights. In the initial block the Haar event depends
only on that input and the initial letters. In the last block the
suffix inequalities built into $\nu_s$ are exactly the positivity
requirements there. Thus no independence of the full conditioned
ends has been assumed.

Multiply (5) by $n^{3/2}$. By (1) this equals $\kappa$ with error
$$
              O\left((1+a+y)/\sqrt n+(i+k)/n\right).
$$
Integration costs $O((1+s)^2/\sqrt n)$ by the moment bounds and
$\sum_{i\le L} iL_i=O(\sqrt L)$. This gives main term
$\kappa c_L\Phi_L(s)$. Replacing both masses by their limits using
Entry (2) and (3) above proves (4).
