# Moving slopes and empirical precision

**PROPOSED.** Use the hypotheses and notation of
[Residence](RESIDENCE.md), with $s_t=Q_t(Y)-Q_t(X)$ and binary
unit a. This time suppose there is **no exact equality**
$a3^s=1$ on $|s|\le n$. Write $V=\max_{|s|\le n}v_2(a3^s-1)$.
The offset c can be any binary integer fixed before reading X.
Let $\mathcal L_{n,b}$ be the distribution of $(Q_n(X),Q_n(Y))$
and the next b parity digits on both arms. As before the parity words
can equivalently be ordinary low bits.

There are absolute $\delta,\kappa>0$ such that for
$0\le b\le\kappa\log_2 n$,
$$
 \boxed{\displaystyle
 \|\mathcal L_{n,b}-\pi_n\otimes\pi_n\otimes U_b\|_1
                           \ll ((V+1)/n)^\delta .}                  \tag{1}
$$
Here $\pi_n$ is fair binomial and $U_b$ uniform on word pairs.
Thus even a resonant slope with $V=o(n)$ is allowed. For comparison
$a=1+2^V,c=0$ gives equality of the first V letters of the tapes.
At $V\sim\theta n$ with $0<\theta<1$ the covariance of the two
counts divided by n is $\theta/4+o(1)$, by §2 below applied to
the dates after V and martingale orthogonality. The fourth moments
of the centered counts divided by $\sqrt n$ are bounded. Thus
sublinear V is sharp for a uniform vanishing error.

We also give an empirical version for logarithmic V in §4.

## 1. Stopping before one exceptional slope

Among the accessible s there is at most one $s_*$ with
$v_2(a3^{s_*}-1)>3+\log_2(2n)$ by the order of 3. If it exists,
switch at its first visit to independent fair departures from
both arms forever. If no such level exists, do nothing.
This construction also makes sense for an infinite valuation.
Counting the two terminal words means that we use the new
independent bits if the switch occurs in the course of those words.
The original law killed at the switch still uses the original
terminal words if alive at n.

On **every** block of length $m\ge n^\lambda$, for fixed
$\lambda>0$, in the original n dates, condition on any starting
prefix. The switched counts of the increments and their next b bits
are within $O_\lambda(m^{-\delta_1})$ in sum norm of independent
binomials and independent words, $b\le\kappa_1\log_2 m$, with
absolute exponents. If the terminal words extend beyond date n
we continue the same switching rule with the same distinguished
level. We give the details of this use of
[Reflection](REFLECTION.md) to distinguish killing from switching.

* Before the switch all valuations on the m dates in this block are $O_\lambda(\log m)$.
  The proof of [Joint words (2)](JOINT.md) applies up to the switch.
  In fact the visit bounds are used only on retained dates. Excluding
  a specified level by stopping on its first visit just replaces
  the prefix length N by this earlier stopping time. All remaining
  tests of eligibility are predictable. This works for an exceptional
  level of either sign. The conditional gap central limit theorem
  and estimate (2) of Reflection follow for the switched gap
  with $m^{-1/2+\epsilon}$ in place of $n^{-1/2+\epsilon}$.
  The shorter blocks in that proof still have polynomial length in n.
* For any time $t\ge m^{1/4}$ in this block, the terminal Fourier
  estimate in Reflection §2 holds with the mask of **no switch yet**
  and the actual two words, summed in absolute value over the two
  counts. The last L steps can cost a switch only within L levels
  of $s_*$. The slope average over $a3^s$ has the same bound as
  over $3^s$ since this is a coset of index at most two.
  This gives $O_\lambda(t^{-\delta_2})$ for the summed nonconstant
  Fourier coefficients with an absolute exponent. For the switched
  process, prefixes already switched have uniform future words.
  A first switch in the terminal b bits costs
  $O_{\lambda,\epsilon}((b+1)t^{-1/2+\epsilon})$ in probability
  by the same gap bound.
* The count update (6) in Reflection now holds on the full lattice
  without antisymmetric extension. The signed mass of prefixes
  already switched is zero since both fresh bits are independent.
  The same bound on $\|A^uB\|_1$ and summation of the errors, using
  the trivial estimate on $t<m^{1/4}$, prove the assertion.

In particular this proves a power bound when $V=O(\log n)$ even
**without** switching. In this case one can choose to switch only
at an exact equality, with constants depending on the bound on
$V/\log n$ for finite valuations.

## 2. Total error of the original process over all dates

Return to finite V and no switch. Write $R_t(i,j)$ for the
expectation of the product of the signs at date t with both grades
fixed as in Reflection, now without killing or a grade shift.
We claim
$$
              \sum_{V\le t<n}\|R_t\|_1\ll n^{1-\gamma}              \tag{2}
$$
for an absolute $\gamma>0$, interpreted as zero for an empty sum.

First, with probability $1-O(n^{-5})$, after date V no individual
run of matches has more than $C\log n$ dates up to the horizon.
Indeed apply [Residence §§2–3](RESIDENCE.md) to just one interval
of length $r=\lceil C\log n\rceil$ at any fixed $t\ge V$.
A large intercept costs $O(\exp(-c r))$ by summing the suffix
bounds. Otherwise there are at most $(n+1)^2$ choices of both
counts and $O(2^{r/4})$ tags. Each choice prescribes r input bits
after its specified prefix, at probability cost $2^{-r}$.
Sum over t and increase C. This includes a run already in progress
at V by starting the test there.

For each residue class of s modulo $d\le\sqrt n$, its expected
occupation after V is consequently $O((n/d)\log n)$. Indeed
use at most $1+C\log n$ dates per visit of the embedded walk
on the good event, plus n on the exceptional event. The expected
number of visits in n positions is at most $n/d+O(d)$ by
the telescoping argument of Residence (2).

Take $L=\lfloor(\log_2 n)/4\rfloor$. Discard the first L dates
of the sum (2). For each other t condition at $t-L$.
By [Finite characters (1)](DUAL.md) with $b=1$, its summand
is bounded by $\mathbb E B(a3^{s_{t-L}})$. On summing, use
the occupation bound with d the period of the powers of 3
modulo $2^{L+1}$. The result is
$$
                  O(L+n\log n\,\rho^{2L})
$$
with $\rho<1$, proving (2).

## 3. Removing the switch at the end

It suffices to treat $(1+V)/n$ sufficiently small. Reduce
$\gamma$ to be less than $1/4$ and put
$$
 f=(V+n^{1-\gamma})/n,\qquad
 r=\lceil n\sqrt f\rceil,\qquad w=n-r .
$$
Assume $f$ sufficiently small. Replace the last r departures
of each arm and both readouts by independent bits. The resulting
counts differ in sum norm from independent binomials by at most
$$
           C\sum_{t<w}\|R_t\|_1/(n-t)
            \ll (V+n^{1-\gamma})/r\ll\sqrt f                       \tag{3}
$$
by (2) and the full-lattice count update. The words are uniform
under this replacement.

To justify the replacement, from w onwards **only**, use the
switched process of §1. Conditional on any past this changes the
independent comparison on the last block by $O(r^{-\delta_1})$.
Couple to the original using the same bits up to the first
visit to $s_*$ from w onwards. It remains to bound the chance
of such a visit through the b readout bits.

Let $H=\sqrt n\, f^{1/8}$. Except with probability
$2\exp(-H^2/(2(r+b)))$ the gap moves by less than H on these
dates by maximal Azuma. If there is a switch, either this
exception occurs or $|s_w-s_*|\le H$. For the latter event
apply the iteration (3) of Reflection starting at radius H,
with n there replaced by w. Every block used has length at least
$H^2$, and after any prefix the maximum valuation is at most V.
Thus the weak normal estimate in that proof holds uniformly
as $f\to0$, since $V/H^2\le f^{3/4}$ and
[Joint words (1)](JOINT.md) applies on the entire remaining
block. There is no terminal level. More explicitly choose
the fixed scale ratio R so that $C_0\sqrt{\log R}/R\le R^{-1/2}$,
then take f sufficiently small for this uniform comparison
at that R. Iteration gives
$$
       \sup_z\Pr(|s_w-z|\le H)\ll (H/\sqrt w)^{1/2}\ll f^{1/16}.
$$
Together with (3) and §1 this proves (1) for smaller exponents.
The argument uses no occupation bound conditional on a prescribed
endpoint.

## 4. A stronger empirical statement

Allow an exact equality, stop on reaching it, and assume the
other valuations on the n-step horizon are $O(\log n)$.
For fixed $\alpha>0$ use $N,P_b$ of [Joint words](JOINT.md).
For absolute $\kappa_2,\eta>0$ and $1\le b\le\kappa_2\log_2 n$,
$$
 \Pr\{N\ge\alpha n,\ \|P_b-U_b\|_{\rm TV}>n^{-\eta}\}
                                   \le\exp(-n^{2/3}).             \tag{4}
$$
In particular the range of the simultaneous delayed test there
allows a fixed positive fraction of $\log_2 n$ as word length,
with polynomial accuracy.

Put $m=\lfloor n^{1/4}\rfloor$. For a set E of word pairs let
$Z_t$ be its indicator on the actual b-word pair at t minus its
uniform probability, multiplied by $1_{t<\tau}$.
By §1, second bullet (without switching on finite valuations),
$|\mathbb E(Z_t\mid\mathcal F_{t-m})|\ll m^{-\delta_2}$
for $m\le t\le n-b$. Prefixes stopped by $t-m$ contribute
zero. Subtract this conditional expectation. On the residue
classes of t modulo $m+b$ these centered variables are bounded
martingale differences, since the words are known at $t+b$.
The chance that some E has centered sum larger than
$n^{1-2\eta}$ in magnitude is at most
$$
       2(m+b)\,2^{4^b}\exp(-c n^{1-4\eta}/(m+b)).
$$
Choose $\eta$ smaller than $\delta_2/10$ and $1/60$, then
$\kappa_2$ sufficiently small. This is at most $\exp(-n^{2/3})$.
The conditional means and the $O(m+b)$ discarded or overhanging
terms fit within the required tolerance after division by
$N-b+1$ when $N\ge\alpha n$. This proves (4).
