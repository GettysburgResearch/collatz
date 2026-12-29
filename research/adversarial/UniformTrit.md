# Concentration inside every closing class

**Explore · PROPOSED.** We consider all classes at the full
denominator, including the one containing the ordinary word.
[TritMass](../exclude-cycles/TritMass.md) gives the correct
order $M/k$ in the mean over trit words, even for every fixed
moment when the lap ratio is bounded and close to one.
Here the denominator k in that estimate becomes $\log M$,
but the bound holds **separately for every class**, with an
exponential penalty away from the central profile. In
particular this applies to residue zero.

The inputs are the elementary order property from
[Nearest](../exclude-cycles/Nearest.md) and the stochastic
survival bound [TritMass (8)](../exclude-cycles/TritMass.md),
including its two-logarithm estimate. We do not apply stochastic
survival with a fixed initial trit word. With the all-ones word
the rounding $\lfloor(2^g d+1)/3\rfloor$ never kills a positive
integer.

## 1. Bound

Use cyclic positive integer exponents $g_i$ of period k and
$D=2^{\sum g_i}-3^k>0$. Write $x_i$ for the positive rational
periodic solution
$$
                   2^{g_i}x_{i+1}=3x_i+1 .
$$
Suppose $M=\min x_i\to\infty$, $\max x_i\le FM$ for fixed F.
For a word $b\in\{0,1,2\}^k$ let $y_i(b)$ be the periodic
rational solution with the one replaced by $b_i$.
Take **any** class $\mathcal C$ of words with the same
fractional part of $y_0$. Equivalently take any common
residue of the weighted trit numerator modulo D in TritMass.
Use natural logs.

**Theorem.** With $c_F>0$,
$$
 \boxed{\displaystyle
    \frac1k\sum_{i=0}^{k-1}\sum_{b\in\mathcal C}
       \exp\left(c_F\log M\,\big(y_i(b)/x_i-1\big)^2\right)
                    \ll_F \frac{M}{\log M}.}                     \tag{1}
$$
In particular $|\mathcal C|\ll_F M/\log M$. On any ordinary
primitive cycle one can remove the average over i in (1),
decreasing $c_F$ if needed. Thus the maximum possible number
of profiles in a given class with $|y_i/x_i-1|\ge d$ at a
specified cut of such a cycle is
$O_F(M^{1-c_F d^2}/\log M)$, uniformly for $0\le d\le1$.
The uniform bound concerns multiplicity. It permits individual
extreme profiles such as $y_i=0$ or $2x_i$.

## 2. Two pieces of a logarithmic window

Put $l=\lfloor\log M/(10\log 3)\rfloor$. At each position
write
$$
       V_i=M(y_i/x_i-1),\qquad
       V_{i+1}=\frac{3x_i}{3x_i+1}V_i+
                             \frac{M}{3x_i+1}(b_i-1).
$$
Since $0\le y_i\le 2x_i$ by the positive weight formula,
$|V_i|\le M$ and the increments are bounded. Over l steps,
$$
        V_{i+l}=(1-a_i)V_i+S_i,\qquad
        a_i\asymp_F l/M,\qquad
        S_i=\sum_{j<l}w_{i,j}(b_{i+j}-1)                         \tag{2}
$$
with deterministic $0<w_{i,j}\le1$, by multiplication.
Write $R=M/\sqrt l$. For every fixed i and every interval
I of length R,
$$
   \#\{b\in\mathcal C:V_i\in I,\ |S_i|\ge u\sqrt l\}
                \ll_F \frac R{\sqrt l}\exp(-c u^2),\quad u\ge0    \tag{3}
$$
for some $c>0$. We give the argument.


All $y_i$ within a class have a common fractional part
$\alpha_i$, by propagation using the coprime denominator D.
Set $d_i=y_i-\alpha_i$ and $c_i=2^{g_i}\alpha_{i+1}-3\alpha_i$,
an integer. Run the deterministic maps
$$
   d_i=\lfloor(2^{g_i}d_{i+1}+c_i)/3\rfloor,\qquad
   b_i=(2^{g_i}d_{i+1}+c_i)\bmod 3                               \tag{4}
$$
backwards. Distinct class members have distinct $d_i$
at every cut, since any such value recovers a lap of digits.

For each member charge the **largest** integer v at cut
$i+2l$ that maps by (4) to $d_{i+l}$. The composition is
nondecreasing and has bounded difference from a positive
linear map. Thus the charge exists, different members use
different charges, and the images of v and $v+1$ remain
distinct through all l steps. For the size control use the
lifted version $y=d+\alpha$, so each step is a multiplication
by $2^{g_i}/3$ with additive error at most $2/3$. On every
subinterval of the $2l$ steps, even across a lap boundary,
the product of these multipliers lies between $1/F$ and
$2F$ for large M. This follows as in TritMass §1 by using
$x_i/x_j$ and the correction over at most $2l$ steps.
Consequently $v-d_{i+2l}=O_F(l)$ since both give the same
image after l steps. The charges with $V_i\in I$ therefore
lie in a single interval of length $O_F(R)$, by the bounded
increments of V and $x_{i+2l}/M\le F$.


Cover this interval by whole periods of $3^{2l}$ integers
of total size $O_F(R)$. In each period the $2l$ remainders
in (4) on the path from v are independent uniform trits.
Indeed the first remainder distinguishes all classes
modulo three. Changing the input by a multiple of three
moves the next input by that multiple divided by three
and multiplied by a unit. Induct on the length.

The difference from the path of $v+1$ begins at one and
updates, in backward order, by
$d\mapsto\lfloor(2^{g_j}d+b_j)/3\rfloor$ with the fresh
remainder from the path of v. For the first l steps its
survival probability is $O_F(1/\sqrt l)$ by TritMass (8).
The proof there uses just the indicated product bounds
on the window, and applies whether the total product here
is above or below one. Survival depends only on the first
l remainders. The **next** l remainders determine $S_i$
as in (2), agreeing with the original word on charged
inputs because the cut $i+l$ is exact. The bounded independent
summands give probability $O(\exp(-cu^2))$ by Hoeffding.
Multiplication proves (3).

## 3. Using the contraction all the way around the lap

Put $z=V_i/R$, $z'=V_{i+l}/R$, $s=|S_i|/\sqrt l$ and
$\varepsilon=l/M$. Use $\Phi(z)=\exp(\beta z^2)$ with
a small fixed $\beta>0$. By (2),
$$
    |z'-(1-a_i)z|=\varepsilon s,\qquad
    |z'^2-z^2|\ll_F \varepsilon(z^2+s^2)=o(1)
$$
uniformly, since $|z|,s\le\sqrt l$. For $s\le c_1|z|$
with sufficiently small $c_1>0$ depending on F, one has
$|z'|\le(1-c_1\varepsilon)|z|$ by decreasing $c_1$.
Hence

$$
 \Phi(z')-\Phi(z)
    \le \varepsilon\Phi(z)
       \left[-c_2 z^2+C s^2\mathbf1_{s>c_1|z|}\right]
$$
with $c_2,C>0$ depending on F and $\beta$.

At fixed i sum the positive cost over
$j\le|z|<j+1$, $j\ge0$. By (3) and summing over
$\lfloor s\rfloor$ from $\lfloor c_1j\rfloor$ up,
$$
   \sum_{b\ \text{in shell}}\Phi(z)s^2\mathbf1_{s>c_1|z|}
       \ll_F \frac M l \exp\big(\beta(j+1)^2-c_3 j^2\big)
$$
for some $c_3>0$ independent of $\beta$. Choose
$0<\beta<c_3/2$. Sum over shells and dates. The left
differences of $\Phi$ telescope by periodicity. It follows
that $\sum_{i,b}z^2\Phi(z)\ll_F kM/l$. The number of
terms with $|z|<1$ has the same bound by (3), proving (1).

For a primitive ordinary cycle in a fixed strip,
$k\ll_F M^{1-c}$ for an absolute $c>0$ by elementary prefix
counting. Indeed for $m=\lfloor\log_2 M\rfloor$ raw
shortcut steps starting at an odd cycle member, every state
is at least M. Thus the first m departures have more than
$.6m$ odd steps for large M by comparing
$M\le FM(3+1/M)^{Q_m}2^{-m}$. The parity word bijection
modulo $2^m$, the bounded number of periods in the interval
and the binomial tail bound give the claim. Now
$|V_i-V_j|\le O(k)$ for any two cuts on the same word.
The difference of the squared scaled values is
$O_F(kl/M)=o(1)$, so the same estimate holds at every cut.

[Finite replay](check_uniform.py) checks the remainder
permutation, the charges, independence on the two windows,
and the affine contraction formula on small examples.
