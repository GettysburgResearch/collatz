# Every row of a long progression

**Explore · PROPOSED, SOURCE-QUALIFIED.** Use $T(2u)=u$,
$T(2u+1)=3u+2$ and binary logs. Let $f$ be a fixed Boolean
label with $f(x)=f(Tx)$ above a fixed cutoff and natural
mean $p$. Use the angular estimate [Single (3)][single]
for this label and the scalar merger inputs of
[Reference §3][ref]. These are research inputs. See
[One §2](../one-even/One.md) for the sources of the mean
and angular hypotheses for a general such label.
Neither Collatz convergence nor independence of components
is assumed.

## 1. Uniformity in the residue

Fix $\delta,c>0$. For intervals $I\subseteq[2^n,2^{n+1})$
of length at least $c2^n$ and $1\le D\le 2^{(1-\delta)n}$,
we propose
$$
 \max_{0\le r<D}\left|
  \frac{\sum_{x\in I,\ x\equiv r\bmod D} f(x)}
       {\#\{x\in I:x\equiv r\bmod D\}}-p\right|=o(1)              \tag{1}
$$
in either of two senses.

* Uniformly for $D$ supported on any fixed finite set of
  primes, even with an extra factor of size $2^{o(n)}$.
* With no arithmetic restriction, except for a set of
  moduli. More precisely, for any fixed tolerance $\eta>0$
  there is $\beta>0$ such that in **each** dyadic range
  $[K,2K)$ the number of eligible moduli for which the
  left side exceeds $\eta$ for *some* $I$ is
  $O(K2^{-\beta n})$. The constants can depend on $\eta$.
  In particular (1) holds outside sets with at most
  $O(K 2^{-\sqrt n})$ members per range, with an unspecified
  convergence rate.

For fixed countable labels with a limiting probability
distribution and these hypotheses on each singleton, convergence
is uniform in total variation by finite truncation. This
includes the ordinary component label under the indicated
component inputs of [Applications][app]. A component here
means sharing a forward state at possibly different dates.

For comparison, [All spacings][all] gives mean square in the
residue for *every* spacing. [Separation §1][sep] already
gives the single-label conclusion for strides $3^g$ and
thus for prescribed initial parity histories of any fixed
fraction of the available length. The generality here is
arbitrary fixed prime support and a bound on exceptional
moduli for the **worst** residue. The metric argument uses
the decay in the physical size of the *unmultiplied*
frequencies, so its comparison begins away from date zero.

## 2. Odd steps and a local test

First take an odd step $d$. Use a scale parameter $n$, a
sample $x=x_0+d y$ with $y$ uniform on $V$ consecutive integers,
and a fixed horizon $S$ with
$$
       \log V\ge \rho n,\qquad
       \log(dV)\ge \mu Sn+\rho n,\qquad
       \log(dV)=O(n),                                             \tag{2}
$$
for fixed $\rho>0$ and $\mu=1-\gamma/2,\ \gamma=\log 3$.
The lower margins can always be decreased. We first
describe the path comparison in the smooth case, and
then give an exponential exceptional bound for every
fixed finite list of tests.

Use the prospective states and records of [Reference §2][ref].
For a short piece with starting date $u$, length $h$ and
lowest grade $g=u/2+O(\sqrt n)$, the torus coordinate
before subdivision into cells is $3^g2^{-u-h}x$. Records
on a finite list of pieces are asymptotically independent
and uniform in total variation if the pieces have positive
scaled starting dates, are strictly separated on the
scaled time axis, and have sufficiently small total scaled
length. In particular the estimate is uniform in $x_0$
and the location of the sample. Here are the changes to
the proof for the two cases.

### Fixed prime support

Take $e>0$ small compared with $\rho$. Choose total length
at most $\lambda n$ with $\lambda<e/20$. For the fixed list
of $l$ intervals choose $\xi>0$ with $l\xi<e/20$, small
compared also with all the separations and the first date.
For all integer coefficients $|c_i|\le 2^{h_i+\xi n}$,
not all zero, put
$$
      \Omega=\sum_i c_i 3^{g_i}2^{-u_i-h_i}.
$$
As in Reference, we claim $\|d\Omega\|\ge 2^{en}/V$,
where the norm is distance to the integers. Use its
Subspace Theorem proof, adding the fixed prime support
of $d$ to the places and using coordinate forms at the
extra places. In the nonzero nearest integer case the
product is bounded on a violation by
$$
             2^{en}V^{-1}\prod_{c_i\ne0}|c_i|\ 2^{o(n)}.
$$
Indeed every fixed-support factor of $d$ cancels in each
summand by the product formula. The extra unrestricted
factor contributes at most its $l$-th power, still
$2^{o(n)}$ for the fixed list. In the zero case divide
this bound by one nonzero summand of $d\Omega$, of size at
least $2^{(\rho-\lambda)n-o(n)}/V$ by (2).
Both bounds are exponentially small at heights at most
exponential. Any fixed rational relation from the
finite-place Subspace Theorem is impossible, since the
two-orders are in the separated ranges
$[-u_i-h_i,-u_i+\xi n]$ and the nearest integer if present
has nonnegative order. Here oddness of $d$ matters.
Dimension one without the integer follows directly.

### Most steps

Fix a positive lower bound $\sigma$ on the scaled starting
dates. Allow the small-total-length budget now to depend
on $\sigma$. Choose $0<e<\min(\rho,\mu\sigma)/30$ and
$\lambda,\xi$ as before. Work at $d$ in a dyadic range
$[K,2K)$. A convenient fully uniform formulation allows
$V$ to vary subject to (2). Use
$$
       V_*=\max(2^{\rho n},2^{(\mu S+\rho)n}/(2K)),
                 \qquad R=2^{en}/V_* .
$$
The following bounds are on the **unmultiplied** sum:
$$
  0<|\Omega|\le 2^{-\mu\sigma n+\xi n+o(n)},\qquad
                     K V_*|\Omega|>2^{10en}.                     \tag{3}
$$
For the upper bound cancel $h_i$ against the coefficient
range. For the lower bound, the zero-nearest-integer
argument just given applies to $\Omega$ alone. More
explicitly, an inequality
$|\Omega|\le 2^{10en}/(K V_*)$ lets us replace one
summand by the sum at infinity. The product of local
values is at most
$$
   \frac{2^{10en}}{K V_*}\,
       2^{\mu S n+\lambda n+o(n)}\,2^{(\lambda+l\xi)n+o(n)}.
$$
It is exponentially small and the two-orders again
exclude a fixed relation. A single summand is immediate.

For any such fixed $\Omega$, the number of $d\in[K,2K)$
with $\|d\Omega\|<R$ is at most
$$
           O((K|\Omega|+1)(1+R/|\Omega|)).
$$
Count the integers within range of the real interval
first, then the possible $d$ per integer. If $K<2^{5en}$
there are **no** such $d$ for large $n$, since $2K|\Omega|$
is then below $1/2$ and $K|\Omega|>R$. Otherwise,
dividing by $K$ gives $O(2^{-5en})$ by (3). There are at
most $2^{(\lambda+l\xi)n+o(n)}$ frequency vectors,
including any polynomial number of dates, lengths and
grades with the stated margins. Thus only $O(K2^{-3en})$
steps per dyadic range need be discarded. This argument
also works if $d=d_0 m$ where $d_0$ ranges over $[K,2K)$
and $1\le m=2^{o(n)}$ is fixed for the test, by replacing
$\Omega$ by $m\Omega$ and $2K$ in the denominator defining
$V_*$ by $2Km$. A polynomial number of choices of $m$
can be included. No loss for a choice of residue occurs.

In both cases the frequency separation gives the joint
record statement by the Fejér smoothing and phase rounding
in Reference §2. In particular all real translations have
modulus one on a single character. We have compared records
of candidate maps, without conditioning on an actual
incoming odd count.

## 3. From individual records to the path

We detail the limiting argument, in particular the order
of the exceptional-set choices. On any sequence satisfying
(2) for which the tests above hold for all required fixed
pieces, the process
$$
             G_n(t)=\frac{J_{\lfloor nt\rfloor}(x)
                            -\lfloor nt\rfloor/2}{\sqrt n},
                       \qquad 0\le t\le S,
$$
linearly interpolated, converges to Brownian motion of
variance rate $1/4$. The real residuals
$T^j x-3^{J_j(x)}2^{-j}x$ are bounded by a fixed power
of $n$ up to an arbitrarily small limiting error probability,
as in Reference (4).

We use the proof of Reference §§3–5. The following details
explain why it still works with the starting-date restriction.

1. The initial piece, and any single short piece ending
   before $\rho/2$ in scaled time, see a fair tape to
   exponentially small error, since $d$ is odd and $V$
   consecutive choices cover complete binary periods plus
   a negligible remainder. For a prospective input at
   $u>0$ in this range the residue of $x$ modulo $2^{u+h}$
   is similarly uniform. Multiplication by $3^g$ permutes
   that grid, so the record has uniform binary part and
   uniform $2^{-u}$-mesh phase independently, enough for
   all polynomially many prospective offsets. On the
   remaining single pieces take $\sigma=\rho/4$ and a
   sufficiently fine fixed partition. Thus the common
   residual and simultaneous near-order conclusions of
   Reference §3 apply on **each** short piece. No input
   grade selected by the past is presumed independent.
2. On every fixed interior interval $[\sigma,S]$ use the
   positive total length budget for that $\sigma$ (or
   $\sigma/2$). The countable-array subsequence, inward
   approximation of touching endpoints, rational brackets
   and orthogonal product decomposition of Reference §4
   apply there. They give independence of the limiting
   map vectors on arbitrary disjoint short pieces there,
   after composing subdivisions when necessary. In detail,
   one can first take pieces shorter than the available
   budget. Composing any such partition inside an original
   short piece agrees on each rational input by bracketing
   and near-order on the subpieces, since the subdivided
   limiting maps have now been proved independent. Thus the
   original piece itself need not satisfy the **smaller**
   joint budget for this $\sigma$.
3. For a partition starting at zero shrink the first
   piece inward to start at $\sigma>0$ and use input zero.
   Its output differs in the limit by a quantity tending
   to zero in probability as $\sigma\downarrow0$. Indeed
   the actual grade at $\sigma$ is within any fixed
   $\epsilon$ of zero except at cost $O(\sigma/\epsilon^2)$
   by the first fair tape. The residual is polynomial.
   Bracket with inputs $\pm2\epsilon$ and use the limiting
   expected gap $4\epsilon$ as in Reference §4. This
   proves independence also for the first piece. Actual
   paths now follow by the bracketing and tightness argument
   of Reference §5.

The countable arrays can use rational inward times and
partitions, closed under the indicated subdivisions, along
with each desired fixed endpoint. We need no uniform estimates
in the number of pieces.

## 4. Landing in one octave

Apply §3 to an odd-step sample in a macroscopic subinterval
of $[2^n,2^{n+1})$, with $\log V\ge\delta n-O(1)$.
Fix $0<\kappa<\min(\delta/4,1/4)$ and put
$N=\lfloor\kappa n\rfloor,\ S=(1-\kappa)/\mu$.
Use a slightly larger time horizon still below $1/\mu$.
For the first date $t$ when $3^{J_t}2^{-t}x<2^N$,
write $q=J_t$ and $v=\log x-n$. With probability tending
to one the label may be read at the actual crossing state.
The crossing is at $t/n=S+o_{\Pr}(1)$ by the path theorem,
and all preceding states exceed the fixed cutoff.
The downward step is even, giving exactly
$$
 t=\lfloor n+v+\gamma q-N\rfloor+1,\qquad
 3^q2^{-t}x=2^{N-1+\{v+\gamma q\}},\qquad
 \frac{q-(n-N)/(2\mu)}{\sqrt n}=G_n(S)/\mu+o_{\Pr}(1).
$$

Here are the sampling changes to [Single §§2–4][single].

* Use physical cells of length $\lfloor 2^{n-N-\sqrt n}\rfloor$.
  Each full cell has exponentially many sample points.
  On each such cell the comparison holds to $S-\epsilon$
  for every fixed $\epsilon>0$ by (2) with smaller margin.
  At $S$ it holds in mean conditional distance, by freezing
  at $S-\epsilon$ and using unconditional tightness as in
  Reference §6. Thus the probabilities for any fixed bins of
  the scaled landing grade converge in mean over cells.
* Use Single (6)–(7) on a bin of width $\xi$ with its anchor
  $Z=\lfloor3^g2^{-t_0}x\rfloor$, where $g$ is the smallest
  padded grade and $t_0$ the largest prospective crossing
  date for the whole octave and bin. The unrounded anchor
  spans $A=2^{N-O(\xi\sqrt n+1)}$ up to constant factors.
  Coupling the sample to a real uniform point along the
  interval now costs $O((A+1)/V)$ for anchor rounding.
  The remaining discrepancy modulo $2^{\lfloor N/3\rfloor}$
  is $O(2^{\lfloor N/3\rfloor}/A)$. Both vanish. Thus bad
  cells still have probability at most
  $O(\xi/\sqrt\kappa)+o(1)$ per bin. As in Single, charge
  this bound with the limiting bin probabilities by the
  mean conditional estimate. No inverse bin-width factor
  is incurred.
* Consequently one can use an independent normal position
  in Single (8). The circle phase $v$ has interval
  discrepancy $O(1/V)$ from the real sample, whose phase
  density is bounded in terms of $c$. The variation of a
  squared-error test of the translated label averages is
  $O(2^N)$. Hence the cost $O(2^N/V)$ vanishes. Approximate
  the normal density by interval steps in $L^1$ and apply
  Single (3) exactly as for one position there. The
  successive limits are $n\to\infty$, bin refinement at
  fixed $\kappa$, then $\kappa\downarrow0$. This gives
  (1) for these rows.

## 5. Even steps and exceptional sets

Write $D=2^j d_0$ with $d_0$ odd. The low $j$ bits are
fixed on the row and so is the initial parity word. If
it has weight $q$, at date $j$ the sampled progression
has odd step $d=3^q d_0$ and lives at scale
$Y=3^q2^{n-j}$. Indeed
$$
          T^j x=3^q 2^{-j}x+B,\qquad 0\le B\le 3^q
$$
by summing the affine corrections. All earlier states
are at least $2^{n-j}$ by halving alone. Thus they preserve
the label. There remain at least $c2^{\delta n}-1$ terms
and $\delta n\le\log Y\le\gamma n$. The image interval
has length comparable to $Y$. Split across octave boundaries,
discarding pieces shorter than an arbitrarily small fixed
fraction of $Y$ and then sending that fraction to zero.
This proves the smooth case via §4 with decreased margins.

For the quantitative assertion suppose, to the contrary,
that at fixed tolerance the number of bad $D$ in some ranges
is at least $K2^{-o(n)}$ along a sequence. Remove valuations
$j$ larger than $o(n)$ chosen so this discarded set is
negligible compared with the bad set, using
$\#\{D\in[K,2K):2^j\mid D\}\le 2K2^{-j}$.
In the remaining list $3^q=2^{o(n)}$. All possible $j,q$
and image octave indices give only polynomially many choices.
For each **fixed** test of §§2–4 on these image octaves
the fraction discarded from the original range is
$O(2^{-c' n})$ for some $c'>0$, by §2 with $m=3^q$ at
odd-part scale $K/2^j$, splitting at dyadic boundaries
if needed. This is uniform in the residue and physical
interval, including every full cell. The tests can be
enumerated using rational strict margins, fixed grade
bounds, rational $\kappa$ decreasing to zero, and countable
partitions as in §3. For any fixed finite initial list
therefore some bad modulus remains. By diagonal selection
choose bad moduli passing longer and longer initial lists.
After the even-step reduction at least one macroscopic
image piece still has a discrepancy bounded away from zero.
The proof of §§3–4 on this sequence contradicts it. This
proves the power-exception assertion. Taking tolerances
$1/l$ with $l$ increasing sufficiently slowly yields the
last qualitative exceptional set in §1.

The conclusion is for fixed labels. It supplies no rate for
their mean discrepancy and says nothing about a chosen
individual member of a progression.

[ref]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/SINGLE.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md
[all]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/ALL_SPACINGS.md
[app]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/APPLICATIONS.md
