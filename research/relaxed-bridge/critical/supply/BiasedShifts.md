# A translation dichotomy between fair and biased parity laws

**Explore · PROPOSED.** We prove a uniform polynomial loss for
a binary comparison at every nonfair fixed bias. It applies even
when the infinite real series does not converge. In the convergent
range it gives a sharp distinction in total variation between
fair and nonfair address laws. The proof of the polynomial loss
uses only a parity bijection, binomial estimates and reflection.

## 1. A finite theorem

Let $T(2x)=x,\ T(2x+1)=3x+2$ and use $Q_i(x)$ for the number
of odd departures in the first $i$ shortcuts. Choose $x$ modulo
$2^n$ by prescribing its $n$ parities to be independent with
probability $p\in(0,1)$ of an odd departure. This is a bijective
parameterization of residues since at each date the next unread
bit has odd multiplier.

For $p\ne1/2$ put
$$
       \rho_p=\tfrac12+\sqrt{p(1-p)}<1,\qquad
       \lambda_p=-\tfrac12\log_2\rho_p>0 .
$$
For every **odd** integer $h$, with $q=Q_n(x)$ and
$y=x-h3^{-q}\bmod2^n$, we claim
$$
 \boxed{\qquad
           \Pr\{Q_n(y)=q\}
              \ll_p n^{-\lambda_p}/\sqrt{\log n}\qquad(n\ge2).
       \qquad}                                                   \tag{1}
$$
Crucially $h$ is fixed before $q$ is sampled. No randomness of
the numerator or of a target is assumed. The oddness makes the
denominator $2^n$ in the application below reduced.

## 2. The first half-logarithmic window

Take $r=\lfloor\frac12\log_2 n\rfloor$ and assume $n$ is sufficiently
large. Given the first $r$ parities of $x$, its residue modulo
$2^r$ is fixed and $q-a$ with $a=Q_r(x)$ has the binomial law of
parameters $n-r,p$. The order of three modulo $2^r$ is $2^{r-2}$
for $r\ge3$. This follows by squaring successively from
$v_2(3^2-1)=3$.

Every residue class of $q$ modulo $2^{r-2}$ has conditional
probability $O_p(2^{-r})$. Indeed for a unimodal probability
sequence of maximum atom $M$, the sum on one residue modulo
$d$ differs from $1/d$ by at most $2M$, by dividing into blocks
of $d$ successive entries and adding the within-block variations.
Here $M=O_p(1/\sqrt n)$. Since $h$ is odd, each possible
$y\bmod2^r$ fixes one class of $q$ modulo $2^{r-2}$.
By the parity bijection, conditionally on the first $r$ parities
of $x$ the law of the first $r$ parities of $y$ is thus bounded
above by a constant times the **fair** law. In particular the
joint law of
$$
                    a=Q_r(x),\qquad b=Q_r(y)
$$
is dominated by $O_p(1)$ times the product of independent
$\mathrm{Bin}(r,p)$ and $\mathrm{Bin}(r,1/2)$ laws.

## 3. Paying for a return to equal counts

First suppose $p>1/2$ and let $\theta=\log(p/(1-p))>0$.
Discard $|q-np|>n^{2/3}$ at cost $O(e^{-c_p n^{1/3}})$.
Given the retained $q$ and the first $r$ parities of $x$, the
number $b$ is now fixed. The remaining $l=n-r$ signs of $x$
are uniformly ordered with $s=q-a$ plus signs and $l-s$ minus
signs, where odd corresponds to plus.

Use the two-ended exposure from [SharpTranslations][sharp] §3.
Whether the next two parities will differ is known before drawing
the next sign, since both current states have odd multipliers
on the next unread bit and the displacement is fixed given $q$.
Use a uniform ordering of the remaining signs, reading from the
front on differences and from the back otherwise. The order that
is actually read has the required conditional law by exchangeability.
Only signs read from the front change the count difference, by
their own value.

If $H=a-b>0$, agreement at the final date requires some prefix of
the **original** ordering to have sum $-H$. For sufficiently
large $n$ the endpoint $2s-l$ is positive. Reflection at $-H$
makes the probability of this necessary event
$$
       \frac{\binom l{s+H}}{\binom ls}
          \le \left(\frac{l-s}{s+1}\right)^H
          \le O_p(1)\,e^{-\theta H}.
$$
The last bound uses $s/l=p+O(n^{-1/3})$ and $H=O(\log n)$.
For $H\le0$ use one. For $p<1/2$ interchange the two signs,
negating both $H$ and the signed log odds. Thus for either bias,
with $\theta=\log(p/(1-p))$, the probability in (1) is bounded
up to the discarded error by
$$
               O_p(1)\,\mathbb E\min(1,e^{-\theta H}),          \tag{2}
$$
now under the independent binomials of §2. Indeed the bound
after conditioning depends only on $a,b$ and the fixed bias.

## 4. The exponent

Under those independent binomials
$$
             \mathbb E e^{-\theta H/2}=\rho_p^r.
$$
After weighting by $e^{-\theta H/2}/\rho_p^r$, the two binomials
are still independent and both have parameter
$\sqrt p/(\sqrt p+\sqrt{1-p})$. The largest atom of their
difference is $O_p(1/\sqrt r)$ by the same bound on one binomial.
Since
$$
         \min(1,e^{-\theta H})=
              e^{-\theta H/2}e^{-|\theta H|/2},
$$
summing the last factor over integer $H$ gives (2) bounded by
$O_p(\rho_p^r/\sqrt r)$. This proves (1).

## 5. Consequences on the joint and projected laws

For $0<p<\log_3 2$, define $\mu_p,\eta_p$ exactly as in
[AffineCoding][ac] with the iid bit probability changed to $p$.
Thus the two coordinates of the joint series are real and
ternary, and $\eta_p$ is the law modulo diagonal integers.
The series converges since $p\log3-\log2<0$. The proof in
[AffineCoding][ac] §§2–4 goes through at each such fixed bias.
In detail, the gaps are independent geometric of mean $1/p$,
their sum still has entropy $O_p(\log(n+1))$, and the real
coordinate has a finite small positive moment by negative drift.
All prescribed finite words have positive probability, so the
same word identities separate unequal powers of three and
distinct integer translates. This part is a biased version of
the argument of [PR 252, Solenoid][sol].

As in [SharpTranslations][sharp] (1), at displacement $h/2^n$
only equal grades and matching intercept residues can contribute
to projected overlap. At an equal grade $q$, both prefix masses
are the same, namely $p^q(1-p)^{n-q}$. It follows that
$$
     1-d_{\rm TV}(\eta_p,\eta_p+\pi(h/2^n))
        = \Pr\{Q_n(x-h3^{-q})=q,\ q=Q_n(x)\},                    \tag{3}
$$
where $q$ on the right is the random count used in §1.
By (1), at every fixed nonfair bias in this range both the
projected and the joint distances tend to **one** uniformly
over odd $h$ as $n\to\infty$. Projection can only decrease distance.

By contrast, at $p=1/2$ there are odd numerators
$h=3^{\lfloor n/2\rfloor}$ for which both distances tend to
**zero**, by [Translations][tv] (2). Thus the fair law is
distinguished by arbitrarily close returns in variation norm
along dyadic translations of growing order. At nonfair bias
the whole orbit of the projected law under the dyadic subgroup
is uniformly separated in that norm. For the bounded orders
left by the asymptotic result, each nontrivial shift has positive
distance since the all-zero word of grade zero has no matching
word at nonzero displacement modulo $2^n$.

The nonfair conclusion includes the inverse entropy bias
$p=1/a_*=0.609089\ldots$, where
$a_*\log a_*-(a_*-1)\log(a_*-1)=\log3$. In the more heavily
biased case $p=3/4$ related to [Moment][mom], only the **finite**
bound (1) is invoked. The joint real series used here does not
converge in that case. The result is a statement about counts
on a prescribed random tape and provides no upper bound for a
single positive launch at all horizons.

## 6. Different biases give disjoint projected laws

For completeness let $p\ne p'$ both lie in $(0,\log_3 2)$.
We claim that every power-of-three image of $\eta_p$ is
mutually singular with every such image of $\eta_{p'}$.
Write $A,B$ for multiplication by two and three on the quotient,
and $E_j$ for disjoint Borel full sets of $(B^j)_*\eta_{p'}$,
$j\in\mathbb Z$. Fix an integer $d$ and compare $\eta_p$
with $(B^d)_*\eta_{p'}$.

Push both measures by $A^n$. The first becomes a mixture
of $(B^k)_*\eta_p$ with binomial weights of parameters $n,p$.
The second is the analogous mixture at indices $j=d+k'$ with
parameter $p'$ by the one-bit identity in [AffineCoding][ac] §5.
Let $I_n$ be the indices $|j-d-np'|\le n^{2/3}$.
The union of $E_j$ over $I_n$ has asymptotically full mass for
the second image. To test the first image, we may restrict to
$|k-np|\le n^{2/3}$ at cost $o(1)$. Choose the sets $E_j$ as
$B^j E_0$ by deleting from a full base set all its nontrivial
translates by powers of $B$, possible by mutual singularity.
Then for these $k$ the preimage under $B^k$ of the test union
is contained in the union of $E_l$ over $|l|>c n$ for fixed
$0<c<|p-p'|$ and large $n$. The latter has $\eta_p$-mass tending
to zero by disjointness. The image distance therefore tends to
one. Since pushforward cannot increase it, the initial laws are
mutually singular. In particular the infinite sums over levels
from [AffineCoding][ac] for two different biases are mutually
singular as well.

## 7. Finite checks

Run [check_biased_shifts.py](check_biased_shifts.py) with Python 3.
It checks the count formula at every odd displacement through
ten bits, the reflected bridge count through ten steps and the
permutation of words by one sample predictable rule. It does
not estimate the asymptotic rate.

[ac]: AffineCoding.md
[sharp]: SharpTranslations.md
[tv]: Translations.md
[mom]: ../../eliminate/Moment.md
[sol]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/SOLENOID.md
