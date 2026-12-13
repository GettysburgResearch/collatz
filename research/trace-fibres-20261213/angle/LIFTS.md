# Predicting a whole row of integer translates by its low trits

**PROPOSED written theorem.** Use $T(2v)=v$, $T(2v+1)=3v+2$,
extended by binary parity to positive rationals of denominator a
power of three. Let f have modulus at most one on the positive
integers and satisfy $f(Tx)=f(x)$ there. Suppose it has natural
mean p. Extend f to the rationals just specified by the value
at the first integer reached. This is well defined: every odd
step removes at least one remaining power of three, and a run
of halvings ends. The extended f is T-invariant everywhere on
this domain.

For a trit unit $u\bmod3^n$ and a real $Y\ge1$ put
$$
       M_{n,Y}(u)=\frac1Y
          \sum_{\substack{0<x\le Y\\ x\equiv u/3^n\pmod{1}}}f(x).
$$
This is a row of about Y ordinary translates of a **single**
rational. At depth zero use the ordinary average $M_{0,Y}$.
Use $H_n$ of [LAW](LAW.md) with the odd restriction of f as
mark. It is just the value of f at the odd representative
in $(0,2]$. Write $\beta=\pi(f)=\pi_*(f)$, $V=\pi(|f-\beta|^2)$
for its limiting statistics. We identify functions at different
depths by pulling back to uniform ternary units, with $E_r$
the average conditional on the first r low trits.

## 1. Results

Put $\gamma=\log_2 3$ and $\lambda=2-\gamma$.

* Suppose $\log_2 Y/(\lambda n)\to\theta\in(0,1)$. Put
  $D=\lfloor(1-\theta)n\rfloor$. Then
  $$
             \boxed{\|M_{n,Y}-E_D H_n\|_2\to0.}                      \tag{1}
  $$
  Thus an exponentially long row of translates can be
  replaced in mean square by a change in the high **trits**
  of a single input of bounded real size. The angular
  covariance and all trit conductor ranges in LAW (9) then
  apply to the row after simply restricting to $x<1-\theta$
  in that integral. In particular
  $$
       \mathbb E|M_{n,Y}-\beta|^2
                    \longrightarrow V\,\frac2\pi\arcsin\sqrt{1-\theta}.
                                                                    \tag{2}
  $$
* At the transition $\log_2 Y=\lambda n+s\sqrt{2n}+o(\sqrt n)$
  for fixed real s, with $\Phi$ the standard normal distribution
  function, we have
  $$
        \boxed{\|M_{n,Y}-
             [p\Phi(s)+\beta(1-\Phi(s))]\|_2\to0.}                 \tag{3}
  $$
  For $\liminf\log_2 Y/(\lambda n)>1$ the approximation by
  p holds even **uniformly** over u.

In (3) a single row is sampled at random. Compare the mean transition
over all rows in [PR 234, CROSSING (2)][C], which also gives a
first-trit coefficient at a finer scale in its normalization.
The difference from the integer row $u=0$ at the transition
converges in probability to $(\beta-p)(1-\Phi(s))$.
Controlling this difference by another method is open.
We use [LAW](LAW.md), [SIGNED](SIGNED.md) and their stated inputs.
The only additional analytic input we need is the arbitrary-trit
version of [PR 237, TAO §1 (1)][T] with its dependencies.

## 2. A recursion uniform in the shift

Write $R u=2^{-1}u$ on trit residues and reduce the result
at the depth indicated by the subscript on M. Uniformly in
$n\ge1$ and u, for every fixed A,
$$
 M_{n,Y}(u)=\tfrac12 M_{n,Y/2}(Ru)
       +\tfrac12 M_{n-1,3Y/2}(Ru)+O_A((\log Y)^{-A})
                                 \qquad (Y\ge4).                    \tag{4}
$$
We can also use (4) for residue zero and for nonunits with
their assigned depth. The even branch fills the first row
exactly. The odd branch fills one progression of spacing
three in the second row: odd lifts differ by two, their
images differ by three and must be above $1/2$. The upper
endpoint differs from $3Y/2$ by $1/2$. Thus a bounded
endpoint error suffices after removing one trit from the
**integer part** of this row.

To justify the removal, take a list $z+i$, $0\le i<H$,
of consecutive positive integer translates with z rational
and of the allowed type. Use $t=\lceil\log_2 H\rceil$,
choose a positive integer b congruent to z modulo $2^t$
and write $z=b+2^t v$. The first t parities agree between
$z+i$ and $b+i$. At the end
$$
              T^t(z+i)=T^t(b+i)+3^{Q_t(b+i)}v .
$$
Here $Q_t$ counts odd departures. Hence $f(z+i)$ is
a bounded test of the exact pair $(Q_t(b+i),T^t(b+i))$.
Apply TAO (1) at any required residue of $b+i\bmod3$,
as allowed by its §3. This gives the error in (4) for all
translations. The argument removes a trit of the translate
index i. A trit of the numerator of z would be a different
observation.


## 3. Stopping in the two coordinates

In the auxiliary walk read fair bits, let $Q_t$ count the
ones, $L_j=\inf\{t:Q_t=j\}$, and put
$$
 W=\log_2 Y,\quad B=n^{1/16},\quad
 Z_t=t-\gamma Q_t,\quad
 \tau=\inf\{t: Z_t\ge W-B\},\qquad \sigma=\tau\wedge L_n .
$$
We have $W>B$ in the regimes of interest. The walk can be
continued after these times. Up to $\sigma$ use (4) with
remaining depth $n-Q_t$, physical width $2^{W-Z_t}$ and
residue $2^{-t}u$ reduced at the current depth.
Its accumulated error is $O_A(nB^{-A})$ since
$\mathbb E L_n=2n$. To justify the iteration one may
truncate at a deterministic date, then let it grow, since
the observations until and including the stop are uniformly
bounded. At $L_n<\tau$ the width exceeds $2^B$, so the
terminal observation is $p+o(1)$ by the ordinary mean.
At $\tau<L_n$ the crossing is by an even step and the
width is in $(2^{B-1},2^B]$. The two dates cannot be equal.

We record two elementary probability comparisons. At the
odd clock j,
$$
                  Z_{L_j}=L_j-\gamma j ,
$$
with independent increments of mean $\lambda$ and variance
two. Uniformly for every $j\ge1$, the maximum of $Z_t$
through $L_j$ differs from $Z_{L_j}$ by a nonnegative
variable with an exponential tail independent of j.
Indeed the maximum is at zero or just before an odd step,
where $Z_{L_i-1}=Z_{L_i}+\gamma-1$. Bound a drawdown of the
positive-drift walk at j by summing an exponential Chernoff
bound over the lengths of the final segment. Thus
$$
 \{\tau<L_j\}\ \text{and}\ \{L_j-\gamma j\ge W-B\}
          \quad\text{differ with probability }o(1)\quad(j\to\infty)
                                                                    \tag{5}
$$
uniformly in W, by the $O(j^{-1/2})$ maximum point mass of
the negative binomial law and the preceding bound. For
$\liminf W/(\lambda n)>1$ the crossing before $L_n$ is
therefore negligible, which proves the uniform conclusion.

At a crossing with remaining depth $d=n-Q_\tau$ the mark
in the stopped expectation can be replaced in $L^2$ by
$$
                            H_d(2^{-\tau}u)                         \tag{6}
$$
with $o(1)$ error uniformly when $d\ge c\sqrt n$ for fixed
$c>0$. Here the norm integrates u, independently of the
auxiliary walk. To see this, compare the odd representative
of the residue with any one of its translates by an integer
of size at most $2^B+2$. The latter need not be odd.
The low $\lfloor d/3\rfloor$ binary digits of the representative
are uniform conditioned on oddness up to exponentially small
error, by counting odd unit numerators. Given the first bit
one has a fresh binary input. The two affine arms after that
step have grades differing by at most one and integer residuals
of size $O(2^B+1)$. Use [DETAIL (4)](DETAIL.md) for the
remaining digits to bound nonjoining by $O(\sqrt{(1+B)/d})$.
A join gives equal f. For a row of width Y' the initial
representative is in $(0,2]$, so averages over the offsets
$0,\ldots,\lfloor Y'\rfloor-1$ differ from the desired row by
$O(1/Y')$ uniformly. Average the squared errors by convexity,
allowing that bounded endpoint loss. This proves (6).

## 4. Replacing a random depth by a common one

For $1\le d-D=o(d)$ with $d-D\to\infty$ we claim
$$
       \mathbb E_{u,L}|H_d(u)-H_D(2^{-L_{d-D}}u)|^2=o(1).
                                                                    \tag{7}
$$
More generally if $d-D\le\delta d$ for a sufficiently small
fixed $\delta>0$ and $d-D\to\infty$, the upper limit in (7)
is $O(\delta^{1/4})$. Here L is an independent negative
binomial clock. Its average acts by $K^{d-D}$ on $H_D$,
with K as in SIGNED. To see the claim put
$h=\lfloor(d-D)^{1/3}\rfloor$ and use SIGNED (7) with
$\varphi=\frac12 1_{(0,2]}$ to get
$$
        E_D H_d=K^{d-D-h} E_D H_{D+h}+o_{L^2}(1).
$$
Compare $E_D H_{D+h}$ to $H_D$ directly. The argument of
SIGNED (7) alone does **not** identify them at buffer zero.
Take one intermediate depth $D'=D-\lfloor D^{2/3}\rfloor$.
By DETAIL (2), both $H_{D+h}$ and $H_D$ are within $o(1)$
in norm of their projections to $D'$. By SIGNED (7)
at the common buffer $\lfloor D^{1/4}\rfloor$ above $D'$,
$$
             E_{D'}H_{D+h}=K^h E_{D'}H_D+o_{L^2}(1).
$$
This proves $E_D H_{D+h}=K^h H_D+o_{L^2}(1)$ and hence
$$
                    E_D H_d=K^{d-D}H_D+o_{L^2}(1).                 \tag{8}
$$
The cross term of the expectation in (7) is therefore
$\|E_D H_d\|_2^2+o(1)$. Both full squared norms tend to the
same limit by the landing law, and the omitted top energy
has the bound in DETAIL (2). This proves the claim, even
with $O(\sqrt\delta)$ for the upper limit of the squared error.

In the regime of (1), the stop is at $\tau<L_n$ and
$d/n\to1-\theta$ in probability by (5). Choose a deterministic
$D_-\sim(1-\theta)n$ just below the typical d so that
$d-D_-\to\infty$ in probability. For instance use
$\lfloor n-(W-B)/\lambda-n^{2/3}\rfloor$ and (5).
On $d>D_-$ continue the bit walk from $\tau$ up to $L_{n-D_-}$.
Conditional on the stopped past, the extra time has exactly
the law in (7). We can thus replace (6) in the expectation by
$H_{D_-}(2^{-L_{n-D_-}}u)$ with vanishing error. The discarded
event is negligible, so the unrestricted expectation is
$K^{n-D_-}H_{D_-}$.

To compare this with $E_{D_-}H_n$, only the last buffer
argument in (8) is needed: apply SIGNED (7) at $D_-$ with
$h=\lfloor D_-^{1/4}\rfloor$ and use the comparison at $D'$
just above, valid for any $h\to\infty$ with $h=O(D_-^{1/3})$.
Thus the norm difference vanishes. Changing $D_-$ to D costs
$o(1)$ by the absence of an atom at $1-\theta$ in LAW (1).
If $V=0$, the total centered energy already tends to zero.
This proves (1) and (2).

## 5. The critical scale

In (3), (5) and the central limit theorem give
$\Pr(L_n<\tau)\to\Phi(s)$. For each fixed $b\ge0$,
$$
     \Pr(\tau<L_n,\ d>b\sqrt n)
                  \to 1-\Phi(s+\lambda b/\sqrt2).                \tag{9}
$$
Indeed $d>b\sqrt n$ at the crossing means
$\tau<L_{n-\lfloor b\sqrt n\rfloor}$. Hence, up to
arbitrarily small probability, the crossing contribution
can be restricted to $a\sqrt n<d\le b\sqrt n$ for fixed
$0<a<b<\infty$. We use (6) there.

Partition this range into finitely many bins
$l<d\le h$ with integer endpoints from fixed multiples of
$\sqrt n$, rounded down. For a small fixed $\delta>0$ take
their widths at most $\delta a\sqrt n$. On each bin set
$D=l-\lfloor n^{1/4}\rfloor$, and continue from $\tau$ to
$L_{n-D}$. As in §4 the squared comparison error, averaged
over all such bins with their probabilities, is
$O(\sqrt\delta)+o(1)$ by (7). Here the constant is uniform
in the number of bins. It remains to show that for each
one the contribution of
$$
                  H_D(2^{-L_{n-D}}u)-\beta
$$
times the bin indicator tends to zero in $L^2$ of u after
taking the walk expectation.

The bin indicator is the difference of the events
$\tau<L_{n-l}$ and $\tau<L_{n-h}$. Each may be replaced
up to $o(1)$ probability by a threshold on the **single**
variable $L_{n-D}$. First use (5). For $j=n-l,n-h$,
$$
   L_j=L_{n-D}-2(n-D-j)+o_{\Pr}(\sqrt n)
$$
by the variance of the extra $O(\sqrt n)$ gaps. The maximum
mass bound at $n-D$ gives the threshold replacement, first
using a fixed small tolerance times $\sqrt n$, then sending
the tolerance to zero. Dependence between the extra gaps
and the total causes no problem for this comparison.

The resulting average is a difference of two convolutions
with the negative binomial law of $L_{n-D}$ cut to a half-line.
At any nontrivial angular frequency $\lambda_\chi$ of $U_D$,
the absolute value of each multiplier is
$$
             \ll \min(1,1/(\sqrt n\,|\lambda_\chi|)).
$$
Indeed the clock law is unimodal with maximum $O(1/\sqrt n)$,
so use summation by parts after the cut. Since $D\asymp\sqrt n$,
the limit in LAW (1) has no atom at angle zero in its
$\sqrt D$ normalization. Consequently Parseval gives $o(1)$
in norm for the mean-subtracted field. Explicitly one can
split at $|\lambda_\chi|=\epsilon/\sqrt D$, first letting
n increase then sending $\epsilon$ to zero. The constant
coefficient of $H_D-\beta$ tends to zero by the landing law.
For $V=0$ use contraction on the whole centered field.
This proves the required estimate on each fixed bin. Let
$\delta$ decrease, then remove the two cutoffs using (9).
The crossing contributes $\beta(1-\Phi(s))+o_{L^2}(1)$.
Together with $L_n<\tau$ this proves (3).

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
