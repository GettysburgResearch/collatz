# Nonlinear Fourier decay at the logarithmic endpoint

**PROPOSED written theorem, using two external counting inputs in
addition to the one-trit estimate.** Use [MOMENTS](MOMENTS.md)
for the strict cones, the displacement laws $\Lambda_z$, the
first-hit measures at nonperiodic y and the escape measures.
The map is $T(2x)=x,\ T(2x+1)=3x+2$. All logs are natural unless
marked.

Write $W(b)=g(b)\exp(i\xi\psi(b))$, with
$$
       \|g\|_{C^1}\le C,\qquad c\le|\psi'|\le C,\qquad
       \operatorname{Lip}(\psi')\le C ,
$$
where $\psi$ is real. Use these hypotheses on the compact
interval in question. Constants may depend on $c,C$ and the
fixed strict-cell slope $\beta$.

**Theorem.** Uniformly in $z\ge1$, with tests on $[0,C_\beta]$,
$$
   \boxed{\displaystyle
    \left|\int W(b)\,d\Lambda_z(b)\right|
             \ll (\log(2+|\xi|))^{-1/2}.}                         \tag{1}
$$
With tests on $[c_*,1]$ we also have
$$
 \sup_{y\ {\rm nonperiodic}}\left|\int W\,d\sigma_y\right|
       +\sum_{C'}\sup_{g,\psi}
         \left|\int W\,d\sigma_{C'}\right|
               \ll(\log(2+|\xi|))^{-1/2},                         \tag{2}
$$
summing over all escaping components. Thus both phase and
amplitude may vary by component. No assumption is made on
the number of components. For comparison
[PR 226, nonlinear Fourier decay](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/NONLINEAR_FOURIER_DECAY_OF_ORDINARY_RESIDUALS.md)
gives exponent $-1/2+\epsilon$ for ordinary residuals for any
fixed positive $\epsilon$. The cone estimate (1) also controls
individual terms before summation, used in
[the convolution argument](CONVOLUTION.md).

## Inputs and method

The analytic dependencies beyond [TAO (1)](../harmonic/TAO.md) are

1. [PR 225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
   with exponent 4 and its Weaver–Wren and signed-source inputs.
   This compares a uniform integer on **any** interval of length N
   with one in any specified class modulo odd $q\le N^{c_4}$.
   At $\lfloor(\log_2 N)/4\rfloor$ the laws of the state and
   odd count have total variation distance $O((\log N)^{-4})$.
2. [PR 222, counted fusion (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/GROWING_BLOCKS.md)
   including its cited [Leen scalar estimate](https://doi.org/10.5281/zenodo.23268751).
   Under binary Haar input v the probability that v and $v+D$
   disagree in state or odd count after m steps is
   $O((1+\log(2+D))/\sqrt{1+m})$ for $D\ge1$. We also use
   the scalar version for v and $3^q v+c'$ with initial
   odd counts 0 and q, $q\ge0$ and $|c'|\le4\cdot3^q$. The
   probability bound is $O((1+q)/\sqrt{1+m})$.

The new step is to keep the small probability of a failed
merger **and** the cancellation of a trit sum in the same
estimate. At a distance j above the log frequency scale,
a short low-bit block already has small trit discrepancy when
grouped by state and odd count. For each unmatched label,
comparison to the same reference arm costs an additional
$O((1+j)/\sqrt{\log|\xi|})$. The resulting error is summable
in j at the desired rate. We work with the exact physical
integers in the cones, including their additive shifts.

## 1. Counting an arbitrary low-bit condition

Write $R=2^t3^{-k}$ and $h=\log R$, suppressing the dependence
on $(t,k)$. Let $F_{t,k}(x)$ be the indicator of
$A_z(t,k)$ from [INTERVALS §1](INTERVALS.md), extended by zero to
nonpositive x. With $D_i=\beta i-q_i$, the conditions are
$T^tx=z,\ q_t(x)=k$ and $D_i<D_t$ at every $0\le i<t$.
Write $a_t(k)=R^{-1}\sum_x F_{t,k}(x)$.

Uniformly in real B we have
$$
             \sum_{B\le h<B+1} a_t(k)\ll 1.                        \tag{3}
$$
Here and below the sum runs over both clock indices. For
$B$ large all nonempty cells have
$B/\log2\le t\le (B+1)/\gamma$ with
$\gamma=\log2-\beta\log3>0$, and there are boundedly many k
at each t. Furthermore $(k-t/2)\log3=\nu t-h$.
Sum [MOMENTS (4)](MOMENTS.md) over these t. The cases of
bounded or negative B follow directly from $h\ge\gamma t$.
On the same strip drop all pairs with
$|k-t/2|>\epsilon t$, where
$0<\epsilon<(\beta-1/2)/4$ is fixed. The cost in (3) for
those pairs alone is $O_N(B^{-N})$ for all N.
Call the remaining pairs central in the rest of this proof.

For a small fixed $a>0$ let $m=\lfloor a B\rfloor$.
If E is any subset of residues modulo $2^m$, then
$$
     \sum_{\substack{B\le h<B+1\\{\rm central}}}\frac1R
       \sum_{x\bmod2^m\in E}F_{t,k}(x)\ll \frac{|E|}{2^m}.        \tag{4}
$$
This holds for all sufficiently large B. In particular the
right hand side has no additive error for a rare binary test.

Fix one low residue r. It prescribes $u=q_m(x)$, and $T^m x$
ranges injectively in one class modulo $3^u$ as x ranges in r.
Every retained x maps into $A_z(t-m,k-u)$ of scale
$R'=R3^u2^{-m}$. Its log scale exceeds $B/2$.
This suffix cell lies in a positive integer interval of length
$O_\beta(R')$ by [INTERVALS (2)](INTERVALS.md). Its terminal
score $\beta(t-m)-(k-u)$ is at least $c_0 B$ with $c_0>0$,
taking a small. Choose a sufficiently small fixed $a_1>0$,
independent of a once that preliminary restriction holds.
Take pieces of length $N=\lfloor e^{a_1 B}\rfloor$, extending
the last piece beyond the enclosing interval. Membership in
the suffix cell is a test of the state and grade at
$\lfloor(\log_2 N)/4\rfloor$. Indeed the earlier inequalities
on the score hold automatically, and that date precedes $t-m$.
Take a small enough after $a_1$ to have $3^m\le N^{\min(c_4,1/2)}$.

By input 1 the count in this progression over all the pieces
is at most
$$
     O\left(\frac{R'}{3^u}\big(a_{t-m}(k-u)+B^{-4}\big)\right).
$$
Here the class population in each piece is $O(N/3^u)$ and
the enlarged total length is $O(R')$. Divide by R. As the
clock pairs vary, their suffixes lie in one translated strip
of width one because m,u are fixed. They occur without
multiplicity. Apply (3) there and sum $O(B)$ error terms.
This gives (4) on one residue, hence on any E.

## 2. Differences of cell indicators

In this section sums over clock pairs are over the central
part of the strip in (4). Within a pair abbreviate
$F=F_{t,k}$. Membership of a positive x is readable from
$(q_m(x),T^mx)$ because $D_t>\beta m$ on the indicated
grade. The same statement applies to every positive shifted
input. Disagreement in state or grade after m on a fixed
pair of shifted inputs depends only on the residue of the
anchor modulo $2^m$. Equal grades give identical affine
slopes on that cylinder. Therefore if $1\le D\le e^{B/2}$,
$$
   \sum_{t,k}\frac1R\sum_{x\in\mathbb Z}|F(x+D)-F(x)|
                      \ll \frac{1+\log(2+D)}{\sqrt B}.           \tag{5}
$$
Indeed for positive pairs the failure residues have at most the
stated fraction by input 2. Apply (4) at each arm, shifting the
residue condition for the second arm. At most D further x per
pair straddle zero, contributing $O(BD e^{-B})$.

We need a conditional version on a shorter binary block.
Fix $0\le d\le m/2$, set $D=3\cdot2^d$, and write the
positive blocks as $x=Db+r$ with $b\ge1,\ 0\le r<D$.
For **each r**,
$$
  \sum_{t,k}\frac1R\sum_{b\ge1}|F(Db+r)-F(Db)|
                        \ll 2^{-d}\frac{1+d}{\sqrt B}.            \tag{6}
$$
Use the length-d label $u=q_d(r),\ v=T^dr$, extending T at zero.
After d steps the two states are $3^u(3b)+v$ and $3b$ with
grades u and 0. The affine formula gives
$v/3^u\le r/2^d+1\le4$. For b Haar, $3b$ is Haar, so input 2
bounds the disagreement probability by $O((1+d)/\sqrt B)$
through the remaining $m-d$ steps. This is a condition on
$b\bmod 2^{m-d}$. At either arm the corresponding low m bits
range over a set of relative size
$O(2^{-d}(1+d)/\sqrt B)$, since three is odd. Now use (4).

## 3. Oscillatory cell sums at and above the frequency

Extend $g,\psi$ a bounded distance beyond the displacement
interval, extending $\psi$ linearly and making g compactly
supported with bounded derivative, without changing them on
$[0,C_\beta]$. We can take the same extensions on any
slightly larger interval required for a half-shift by using
the original extensions there. Put
$$
  w(x)=g(z-x/R)e^{i P(x)},\qquad P(x)=\xi\psi(z-x/R).
$$
For the rest of the proof take $|\xi|$ large,
$H=\log|\xi|+C_0$ with $C_0$ a sufficiently large fixed
constant. At each strip $B\ge H-1$ set $s=B-\log|\xi|$.
Then $|P'|\asymp e^{-s}$ and
$\operatorname{Lip}(P')\ll e^{-s}/R$ on the interval used.

We record two elementary summation rules.

* Along an arithmetic progression of step D comparable to
  $e^s$ with sufficiently small proportionality constant, the
  partial sums of $e^{iP}$ over the support interval are bounded
  by a fixed constant. The increments $P(x+D)-P(x)$ have
  magnitude between two positive constants less than one,
  and total variation $O(1)$ along the progression. Telescope
  the exponential differences after dividing by
  $e^{i(P(x+D)-P(x))}-1$. The bound is multiplied by at most
  a constant times the supremum plus variation for an
  additional amplitude.
* For $d_3(x)=3\mathbf1_{x\equiv2\pmod3}-1$, the ordinary
  partial sums of $d_3(x)w(x)$ are bounded. Expand $d_3$ in the
  two nonconstant characters modulo three. The two increments
  $\pm2\pi/3+P(x+1)-P(x)$ stay away from multiples of $2\pi$,
  and the same proof works.

Let $M_{t,k}=R^{-1}\sum_x F(x)w(x)$. At the two strips
$B=H-1,H$,
$$
               \sum_{t,k}|M_{t,k}|\ll H^{-1/2}.                  \tag{7}
$$
In fact take D as in the first rule, fixed on each strip.
Sum by parts in each progression, with the first factor F
extended by zero. The sum of variations is
$\sum_x|F(x+D)-F(x)|$. Now (5) applies, since here D is bounded.

For **all** $B\ge H-1$ the shift in the odd predecessor
satisfies
$$
  \sum_{t,k}\frac1R\left|
   \sum_{x\equiv2\pmod3}F(x)(w(x-1/2)-w(x))\right|
   \ll \frac{(1+s)e^{-s}}{\sqrt B}+O(B e^{-B/2}).                \tag{8}
$$
To see this, shifting g itself costs $O(1/R)$ on top of (3).
The remaining amplitude of $e^{iP(x)}$ is
$g(z-x/R)(e^{i(P(x-1/2)-P(x))}-1)$, of supremum and variation
$O(e^{-s})$ by the Lipschitz derivative bound. For $s>B/2$
the trivial estimate suffices by (3). Otherwise take D a
multiple of three in the first summation rule, possible
by the choice of $C_0$. It is at most $e^{B/2}$. Now use (5)
as before. Noncentral pairs in (7) and (8) may be included
at cost $O_N(B^{-N})$ by (3) and the tail bound following it.

## 4. Keeping both cancellations in the signed trit term

For every fixed N, on the central pairs at $B\ge H-1$,
$$
 \sum_{t,k}\frac1R\left|
          \sum_x d_3(x) F(x)w(x)\right|
              \ll_N \frac{(1+s)^{-N}}{\sqrt B}.                  \tag{9}
$$
Choose $d=\lfloor\min(m/2,s/(4\log2))\rfloor$, $D=3\cdot 2^d$.
Then $1+d\asymp1+s$ because $s\le B$,
$D\ll e^{s/4}$, and $D\le e^{B/2}$ for large B.
Set $w_0(x)=w(D\lfloor x/D\rfloor)$.

First replace w by $w_0$ in (9). The block at zero costs
$O(BD e^{-B})$ in total. For $b\ge1$, group $0\le r<D$ by
the labels $(q_d(r),T^dr)$ of §2. The sums $c_\ell$ of
$d_3(r)$ over the labels satisfy
$$
            \sum_\ell c_\ell=0,\qquad
            \sum_\ell |c_\ell|\ll_A D(1+d)^{-A}.
$$
The first identity is exact by the factor three in D.
The second is TAO (1) on $[1,D-1]$, with the signs of the
label sums as the test, including the possible unit error
at zero. At time d the test is admissible because
$d\ge\lfloor(\log_2(D-1))/4\rfloor$.
Within each label the F values on the block coincide since
the two data at date d agree and the record test ignores all
earlier dates. Choose a representative $r_\ell$ per label.
The contribution at this b equals
$$
  w(Db)\sum_\ell c_\ell\big(F(Db+r_\ell)-F(Db)\big).
$$
Use (6) **separately for each representative**, then sum with
the small total absolute coefficient above. This proves (9)
for $w_0$.

To restore w without a loss set
$G(x)=D^{-1}\sum_{j=0}^{D-1}F(x+j)$. In the difference with
weight $w-w_0$ the part with $F-G$ costs
$$
      \ll D e^{-s}\frac{1+d}{\sqrt B}
$$
by the derivative bound and (5) averaged over the shifts.
For G itself, the partial sums of both $d_3 w$ and $d_3 w_0$
are bounded. For w use §3, and for $w_0$ each whole block
has sum zero while partial blocks have bounded sums. The
variation of G is $D^{-1}\sum_x|F(x+D)-F(x)|$. Summation by
parts and (5) therefore cost $O((1+d)/(D\sqrt B))$.
Both costs meet (9). This proves the asserted bound.

## 5. Summing across the threshold

For $M_{t,k}$ as above, prepending a step gives
$$
 M_{t+1,k}=\tfrac12(M_{t,k}+M_{t,k-1})+E_{t,k}.
$$
On a valid full-length grade $\beta(t+1)>k$, the error is
exactly the sum of the trit term from $(t,k-1)$ in (9)
with factor $1/2$ and the half-shift term there as in (8)
with factor $3/2$, including the factor $1/R(t,k-1)$.
This follows from the even predecessor $2x$ and the odd
one $(2x-1)/3$, whose displacement changes by $1/(2R)$.
On an invalid grade the new value is zero. All the removed
parents have $k_{\rm old}\ge\beta t-1$ and contribute only
a rapidly decreasing tail by (4) of MOMENTS.

Sum this recurrence only on the side $h(t+1,k)\ge H$.
The trit, edge and deletion errors over all t have total
absolute value $O(H^{-1/2})$, since the old h is at least
$H-1$, (8)–(9) are summable by strips with $N=3$, and
noncentral errors cost $O(B^{-3})$ per strip. In the two
binomial terms, subtract the previous sum over $h(t,k)\ge H$.
Each old cell away from $[H-1,H+1)$ either contributes to both
children above the threshold or to neither, since the log-scale
increments are $\log 2$ and $-\log(3/2)$. The remaining total
absolute boundary cost is $O(H^{-1/2})$ by (7).
At date zero the upper side is empty. At all sufficiently
large dates every strict cell is on the upper side since
$h\ge\gamma t$. Telescoping and taking the weak limit in
MOMENTS §1 proves (1).

Finally use [MOMENTS (7)](MOMENTS.md). Each z contributes a
factor $1/z$ and uses the variable $v_z(1-b/z)$ with the
additional weight $1/(1-b/z)$. On the support all product
factors are at least $c_*$. Insert a smooth cutoff on the
denominator away from zero, and extend the phase with
constant derivative outside its original interval. The phase
$z\psi(v_z(1-b/z))$ has derivative bounded away from zero
and uniformly Lipschitz, so (1) applies at frequency $\xi/z$.
For $z\le\sqrt{|\xi|}$ this gives (2) by summing $1/z$ over
the roots. The remaining roots cost
$O(|\xi|^{-\eta/2})$ by the dyadic root count in MOMENTS §2.
Every summation holds with absolute values taken before the
component sum. This proves (2).
