# All the remaining terminal information to bounded error

**Proposed written theorem.** Read a single terminal integer
$Y=T^t x$ from a uniform $1\le x\le 2^L$. The information at
the sample can be accounted for, to bounded mean absolute error,
by a binomial width and **checking for a return to that integer
within $\sqrt L$ steps**. The return test retains long finite
delays and the periods of all components, even if their limiting
weights have a divergent period moment.

Use the notation of [INFORMATION](INFORMATION.md), including
$\gamma=\log_2 3$, $\mu=1-\gamma/2$, $G\sim\operatorname{Bin}(t,1/2)$
and $Z=L-t+\gamma G$. All logs in this note are binary.
Take any fixed $c>0$, $L\ge2$ integral and $t\ge cL$.
For any positive y write
$$
 p(y)=\min\{i\ge1:T^i y=y\},\qquad
 R_L(y)=\min(p(y),\sqrt L),
$$
with $p(y)=\infty$ if the set is empty. Use information
$I(Y)=-\log\Pr(Y=y)$ at the sample $y=Y$.

**Result.** There is a coupling with G such that
$$
       \mathbb E | I(Y)-Z_+-\log R_L(Y)|\le C_c .                \tag{1}
$$
Consequently
$$
            H(Y)=\mathbb E Z_++\mathbb E\log R_L(Y)+O_c(1).
                                                                    \tag{2}
$$
For $t\ge6L$ the width term is exponentially small. In that range
for each fixed real $\lambda$ we have the following limit over
the support of the terminal distribution $P_t$,
$$
   \sum_y P_t(y)^{1+\lambda/\log L}
                  \longrightarrow
               1-d_\infty+d_\infty\,2^{-\lambda/2},               \tag{3}
$$
where $d_\infty$ is the natural density of escaping starts.
This includes orders approaching one from below. We state the
precise bounded-entropy criterion in §5.

[PR 237, LATE][L] identifies the coefficient of $\log L$
after the width term at all these dates, and the power sums at
fixed orders above one. It points out that bounded entropy at
$6L$ need not follow from those estimates even assuming convergence.
Here the remaining term to bounded error is an **actual finite
observable**. Our inputs are (4)–(7) of [INFORMATION](INFORMATION.md)
and the path packing and density results of
[PR 231, RECORD_CONES][R], with the dependencies given there.
No decay rate for the mass of long transients to a periodic
state is asserted.

## 1. A strict record even in the ordinary basin

Set $H_1(x)=\min\{j\ge0:T^j x=1\}$, infinity on failure.
Write $D_i=22i-35Q_i$. For $x\ne1$ choose
$$
  S=\min\operatorname{argmax}_{0\le i<H_1(x)}D_i,\qquad U=T^S x.
$$
Set $S=0,U=1$ for $x=1$. This version stops **before** the
first 1. The maximum exists on failures by [RECORD_CONES §1][R].
The possible roots belong to
$$
 E'=\{1\}\cup
    \{u\ge2:D_i(u)\le0 \text{ for all }0\le i<H_1(u)\}.
$$
A strict path to a root $u\ge2$ has no earlier visit to 1.
The only exception that might arise is $u=2$, but an arrival
directly from 1 cannot be strict since its last step decreases D.
It follows that the strict cones at the $u\in E'\setminus\{1\}$
and the singleton 1 partition the positive integers.

The prefix to S has no repetition. It cannot have repeated
a point on the standard cycle. A lap on an extra cycle has
negative D by the same record input. A repeated point would
force U on that cycle with a complete final lap, contrary
to strictness. The simple-path estimate [RECORD_CONES §1][R]
therefore gives, on **any subsegment** of the prefix with
length j and grade k, starting at v and ending at y,
$$
               c_* y\,2^{j-\gamma k}\le v\le y\,2^{j-\gamma k}
                                                                    \tag{4}
$$
for an absolute $c_*>0$. Also for some $\delta>0$,
$$
                    \sum_{u\in E'}u^{-1+\delta}<\infty.          \tag{5}
$$
Indeed $H_1(u)\ge\log u$ by $T^i u\ge2^{-i}u$. In the
octave of index l, at least $22(l-1)/35$ of the first
$l-1$ bits are required to be odd. Apply the parity bijection
and the binomial upper tail.

## 2. Bounds on the two record clocks

We need the following consequences of the strict estimates.
In this note $u_*(s,k)$ denotes the upper envelope called
$u(s,k)$ in [INFORMATION](INFORMATION.md). For every fixed B,
$$
 u_*(s,k)\le
 \frac{C_B}{\sqrt{1+s}}
       \left(1+\frac{|k-s/2|}{\sqrt{1+s}}\right)^{-B}.            \tag{6}
$$
Use the same convolution with binomial masses as in (4) there.
A binomial point has the bound in (6) by Stirling's formula
near the center and the binomial tail away from it.
Shifting the date and grade by $i,l$ with $0\le l\le i\le s$
costs at most $C_B(1+i)^{B+1}$ in this bound, absorbed by
the time moments of the signed array.

Put $b_u=(L-\log u)_+$ and $v_u=\sqrt{1+b_u}$. Uniformly in
$u\ge2$ and s,
$$
 \begin{split}
 P(u,s)&:=\Pr(U=u,S=s)\\
    &\le \frac{C_B}{u\,v_u}
        \left(1+\frac{|s-b_u/\mu|}{v_u}\right)^{-B}.
 \end{split}                                                       \tag{7}
$$
In fact $h=s-\gamma k\le L-\log u+O(1)$ by (4), where
$h\ge0$ by strictness. Each eligible grade costs at most
$2^{h-L}u_*(s,k)$. Sum (6) against these geometric weights,
with h spaced by $\gamma$, getting
$$
 \frac{C_A}{u\sqrt{1+s}}
        \left(1+\frac{|b_u-\mu s|}{\sqrt{1+s}}\right)^{-A}
$$
for any A. The difference $b_u-(L-\log u)$ is bounded on
the support. Taking $A=2B+4$ gives (7), by comparing
$1+s$ and $1+b_u$ when they are comparable and using
$|b_u-\mu s|\gg 1+b_u+s$ outside that range.

In particular $\Pr(U=u)\ll1/u$, the entropy of U is bounded
by (5), and for every $p\ge1$ integral and every residue a,
$$
 \Pr(U=u,\ S\equiv a\bmod p)
             \le \frac C u \left(\frac1{v_u}+\frac1p\right).
                                                                    \tag{8}
$$
This follows by summing (7) on spaced points. It includes
$p=\infty$ for a singleton time by convention. Also
$$
  \Pr(S>t)\ll_B t^{-B}\qquad (t\ge6L)                             \tag{9}
$$
for any B, since then s exceeds $b_u/\mu$ by a positive
fraction of s when $s>t$. Use (7) with larger exponent and
sum by (5).

## 3. On or after the chosen root

Here and below it is convenient to work on parts of the sample
space. For an event A use the information
$I_A(Y)=-\log\Pr(A,Y=y)$ on that event. For a finite partition
the expected difference from the ordinary information is
at most the log of the number of parts, by conditional entropy.

For **any** part $A\subseteq\{S\le t\}$ we have
$$
         \mathbb E[{\bf1}_A|I_A(Y)-\log R_L(Y)|]\ll 1.            \tag{10}
$$
For the lower estimate fix $u\ge2$ and a possible value y.
Among the times $S\le t$ with $T^{t-S}u=y$, there is at most
one if y is nonperiodic. Otherwise they all lie in a single
residue class modulo $p(y)$. Apply (8), sum over u and
add the singleton $x=1$. This gives
$$
                   \Pr(A,Y=y)\le C/R_L(y).
$$
In the sum, $v_u\gg\sqrt L$ for $u\le 2^{L/2}$ and the rest
costs exponentially little by (5).

For the upper estimate one can give U at bounded expected cost.
If $p(Y)<\sqrt L$, this U determines the eventual period p,
and specifying $S\bmod p$ suffices to give Y, since the sample
is on the cycle. Otherwise give S itself. Here are details
in terms of probability codes, which will also be useful below.
Use a probability on $E'$ proportional to $u^{-1+\delta/2}$,
reserve constant mass for the two choices, and send the phase
uniformly on p residues whenever that option exists. For the
full time option use probability at s proportional to
$$
              v_u^{-1}\left(1+|s-b_u/\mu|/v_u\right)^{-2},
              \qquad s\ge0 .
$$
Its normalizer is bounded above and below. Incorrect or
impossible descriptions can be ignored. The resulting output
subprobability q satisfies on A
$$
 -\log q(Y)\le \log R_L(Y)+C+
         \log(2U)+2\log(1+|S-b_U/\mu|/v_U).
$$
The last two terms have bounded expectation by (5), (7),
including the singleton 1. Moreover
$\Pr(A,\ I_A(Y)>-\log q(Y)+d)\le 2^{-d}$ by summing the
point probabilities. This proves (10). In fact for some
absolute $\alpha>0$,
$$
       \mathbb E[{\bf1}_A 2^{\alpha|I_A(Y)-\log R_L(Y)|}]\ll1,
                                                                    \tag{11}
$$
by the same argument using the finite small positive moment
of U and any fixed moment of $|S-b_U/\mu|/v_U$ from (5), (7).

## 4. Reading at every date $t\ge cL$

Use the last strict record s through t, including any late
records on the standard cycle. Put $k=Q_s$, $r=t-s$ and
$w=L-s+\gamma k$. This s need not equal S. Use three parts,
$$
 A=\{w\ge r\},\qquad B=\{w<r,\ S\le t\},\qquad
 C'=\{w<r,\ S>t\}.
$$
There is a coupling with G such that
$$
                  \mathbb E|{\bf1}_A w-Z_+|\ll1.                 \tag{12}
$$
Indeed match the common label masses on A with the fair
model and pair the residuals arbitrarily. By (7) of
[INFORMATION](INFORMATION.md) the sum of w times the
absolute discrepancies there is bounded, using spacing
in k and the exponential tail in r. Both models give
zero to the quantity $\mathbf1_A w$ outside A. In the fair
model $|Z-w|\le r$ and $\mathbb E_0 r\ll1$, proving (12).

On A the pair consisting of the label $(s,k)$ and Y has
information within bounded mean absolute error of
$w+\tfrac12\log L$, on that part. For the lower estimate
(5) of INFORMATION at $m=\infty$ gives point probabilities
at most $C2^{r-w}/\sqrt{1+s}$. The shortfall is
$O_c(1+r)$ since $t\ge cL$. Its expectation on A is bounded
by (4)–(5) there. For the upper estimate write $a(s,k)$
for the mass of a label on A. Given it the conditional
information in Y exceeds w by a positive part of expected
size $O(1)$, by the support bound $C2^w$. The remaining
positive excess has expectation at most
$$
 \sum_{s,k} a(s,k)
       \left(\log\frac{1}{\sqrt L\, a(s,k)}\right)_+
           \ll L^{-1/4}\sum_{s,k}\sqrt{a(s,k)}\ll_c1 .
$$
For the last step use $a(s,k)\le C e^{-\eta r}u_*(s,k)$
on A, (6) and $t\le6L$. If $t>6L$, eligibility implies
$k\ge(t-L)/\gamma\ge 5t/(6\gamma)>t/2$. In this case
(6) has arbitrarily strong power savings.

One can remove the label here at bounded expected cost.
Write $\ell=L-\log x$, with bounded mean. The integer
$T^s x$ lies between $2^{w-\ell}$ and $2^w+C_0$.
Since one step changes log height by at most one,
$$
                        |w-\log Y|\le C+r+\ell\quad\text{on A}.
$$
Give r and the difference of k from the nearest integer
to $(\log Y-L+s)/\gamma$. These two signed numbers have
bounded expected absolute values on A, so their entropy
cost there is bounded by comparison with a geometric code.
Consequently
$$
     \mathbb E[{\bf1}_A|I_A(Y)-w-\tfrac12\log L|]\ll_c1 .
$$

We can replace the half-log term by $\log R_L(Y)$. If
$p(Y)$ is finite, $\log Y\le C p(Y)$ by the integer
cycle equation. Indeed the positive denominator
$2^p-3^{Q_p}$ is at least one and the numerator is at
most $p\,3^p$ by expanding the affine updates.
Thus on A the replacement costs at most
$$
 C+\log^+\left(\frac{\sqrt L}{1+w}\right)+\log(1+r+\ell),
 \qquad \log^+ z=\max(0,\log z).
$$
To bound the middle term in expectation note that every
unit interval of w costs $O_c(1/\sqrt L)$ on A. This follows
from (4)–(5) of INFORMATION by spacing in k and summing
$C e^{-\eta r}/\sqrt{1+s}$ over r. The sum of the displayed
positive logarithms over unit intervals up to $\sqrt L$
is $O(\sqrt L)$ by integration.

On B we already have (10). On $C'$ we are on the simple
path before S. By (4), $w\ge -C$ and $\log T^s x\le w+C$.
Since $D_S>D_s$, the contraction score $h$ on $[s,S]$
is at least $(1-22\gamma/35)(S-s)$. A second use of (4)
then gives
$$
                    r<S-s\le C(1+w_+).
$$
Here $w<r$. Thus at each r there are $O(1+r)$ possible
k and each label costs at most
$C e^{-\eta' r}/\sqrt{1+s}$ for some $\eta'>0$ by (4)–(5)
of INFORMATION. For $-C\le w<0$ this uses the direct
multiplicity bound $C 2^{-w}u_*(s,k)$ on the bounded
number of possible states. In particular
$\Pr(C')\ll_c L^{-1/2}$, so the contribution of
$\log R_L(Y)$ is bounded. The information cost is also
bounded, since r has bounded first moment on this part
and there are at most $C(1+r)2^r$ possibilities for Y
at each r. This treats all three parts. Removing the
partition and using (12) proves (1).

## 5. Late dates and the finite return test

First improve (9) to exponential decay. At $j=\lfloor L/\mu\rfloor$
outside an exponentially small set all grades through j are
within $\delta' L$ of fair by (1) of [GAUSSIAN](GAUSSIAN.md),
for arbitrarily small fixed $\delta'>0$. All suffix multipliers
through j are then at most $2^{2\gamma\delta' L}$.
By the affine formula $T^j x\le (2+j)2^{2\gamma\delta' L}$.
If $S>5.5L$, then $D_S>D_j$ and (4) implies
$$
  \log T^j x\ge (1-22\gamma/35)(5.5L-j)-O(1),
$$
contradicting this estimate for sufficiently small $\delta'$.
Thus $\Pr(S>5.5L)$ is exponentially small in L.

Let $t\ge6L$. On every escaping component $R_L(Y)=\sqrt L$.
For a fixed bounded root $U=u$ in §1, once $S\le 5.5 L$
the terminal point eventually belongs to its cycle, uniformly
for $t\ge6L$. Truncation to finitely many u costs arbitrarily
little probability by (5), (7). Hence the discrepancy
$$
        \frac{\log R_L(Y)}{\log L}
             -\frac12{\bf1}_{x\ {\rm escapes}}
$$
tends to zero in probability. By (1) the same holds with
$I(Y)$ in the numerator. The exponential of this rescaled
information at any fixed real coefficient is uniformly
integrable. For negative coefficients this is immediate.
For positive coefficients use (11) on $S\le t$ together with
$I(Y)\le I_{\{S\le t\}}(Y)$. On $S>t$ use exponential
decay of its probability with $I(Y)\le L$. Taking expectations
of $2^{-\lambda I(Y)/\log L}$ proves (3) by the density
statement of [RECORD_CONES][R].

Finally, for any sequence $t=t(L)\ge6L$, (2) gives the
following equivalence, with $d_C$ denoting component
densities and $p_C$ the periods,
$$
 \begin{split}
 H(T^t x)=O(1)\quad\Longleftrightarrow\quad&
   \Pr(T^t x\text{ is nonperiodic})=O(1/\log L)
       \quad\text{and}\\
   &\sum_{C\ {\rm periodic}}d_C\log p_C<\infty .
 \end{split}                                                       \tag{13}
$$
Necessity of the series follows by retaining any finite
number of components. On a periodic component
$R_L(Y)\ge\min(p_C,\sqrt L)$ even during a transient.
For sufficiency the contribution of nonperiodic endpoints
is bounded by the first condition. On any extra periodic
component the probability at finite L of being in the
component is $O(d_C)$, uniformly. Indeed its roots in §1
are exactly the failure roots of RECORD_CONES there.
Apply (7) summed in s and that result's comparison
$d_C\asymp\sum_{u\in C\cap E'}1/u$. The standard cycle
costs at most one bit. This proves (13). If all starts reach
one, the remaining requirement is a rate for the probability
of not yet being in the standard pair by t. The argument
does not prove that rate.

Run `python -B check_repeats.py` for finite checks of the
pre-1 record partition and terminal phase coding.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[L]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/LATE.md
