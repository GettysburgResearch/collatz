# Checkpoint 5: adaptive ordinary traces and an escaping-component profile

This is an interim checkpoint in the requested 12:31:15–21:31:15 UTC pass.
The pass remains active. The arguments below do not prove Collatz. They
give exact ordinary-source identities and a finite-statistic criterion
whose missing estimate is now being attacked directly.

The coordinator reconstructed each written argument, checked the newly
used sparse-landing input against its primary statement, and ran all four
finite controls normally and with Python optimization. Counts and source
hashes are in [CHECKPOINT_05_EVIDENCE.json](CHECKPOINT_05_EVIDENCE.json).
There is no new Lean compilation in this checkpoint.

## Source pins and review scope

All research paths below are under `research/astra-global-pursuit-20261128`.
VERIFIED means reconstructed as a written argument at the stated scope,
with its external analytic inputs retained. It does not mean that those
inputs or the whole proof have been formalized locally.

| Result | Author commit | Research file | Review |
|---|---|---|---|
| Signed first-crossing reciprocal upper bound | 0e0d5387256696c1b478fc71e69473c966b6ec28 | wild/ADAPTIVE_SIGN_BARRIER.md | VERIFIED |
| Haar leading term and ordinary harmonic defect | 660b47d35611900afa9df39d9ff7227a91a1ee98 | wild/ADAPTIVE_HAAR_AND_DEFECT.md | VERIFIED, landing inputs retained |
| Fixed real-level separation of cycle basins | 635dfdf91ae6865a0de9f0acb55767127183e699 | wild/ADAPTIVE_CYCLE_HEIGHT.md | VERIFIED, sparse-landing input retained |
| Finite ordinary crest classes | 7d2b3831be2d0d078f52ab22a935fc9abbde3bce | arithmetic/FINITE_CREST_CLASSES.md | VERIFIED |
| Stopped residue transform of cycle basins | c838b6bab78fb6846db42ac53101e5e45e3e5c85 | arithmetic/STOPPED_CYCLE_SOURCE_TRANSFORM.md | VERIFIED |
| Full odd-grade entrance profile and finite dichotomy | 9978b3d62c8ad35c867748c36517a8f0a28d7a01 | dynamics/GRADE_ENTRANCE_PROFILE.md | VERIFIED, fixed-target and inverse-floor inputs retained |
| Moving stationary conditional law | feeb1d22ef99125e71acc96149b11c1216423398 | dynamics/MOVING_STATIONARY_FIBRE.md | VERIFIED |

## 1. A random clock that keeps the actual ordinary source

Write a raw affine word as `F_t(v)=A_t(v+K_t)`, with
`A_t=3^q/2^t` and increasing correction `K_t`. Stop at the first
`K_t>=H`, or equivalently at the first nonnegative image of the real
reference source `-H`. Its crossing image lies in `[0,1/2)`.

The least positive terminal ternary representative is the image of the
same least positive ordinary binary representative used at source shift
zero. This assertion uses the real sign: a nonpositive ordinary integer
cannot have a positive future under its actual parity schedule. A freely
chosen p-adic source would not supply this conclusion.

For the least binary representative `V_t(r)>r`, the reciprocal
`X_t(r)=2^t/(V_t(r)-r)` has drift `1/(1+S_t)`, where
`S_t=(V_t(r)-r)/2^t`. The Bernoulli contraction has a bounded Poisson
coboundary and uniform drift mean `log 2`. Optional stopping is first done
at a finite cutoff. The unresolved terminal mass is then identified rather
than silently discarded.

In the odd-input convention let `kappa` be the first crossing odd departure,
with its whole outgoing division gap and the terminal odd bit included.
For `d=log(4/3)`, the reviewed conclusions are

    E kappa = log H/d + O(1),
    E[3^kappa/J] = (log 3/2) E kappa + O(1),
    E[3^kappa/(J-R) - 3^kappa/J]
       = sum_{v<=H, v positive odd and eventually periodic} 1/v + O(1).

Here `R=F_D(0)` and `J` is the least positive odd terminal representative.
The third formula is an ordinary harmonic count. It does not evaluate its
unknown basin density.

Three estimates carry the passage from finite to infinite stopping:

* A bounded-strip Green estimate for the positive-drift logarithmic walk
  gives a bounded error in the mean crossing clock, not merely an error
  smaller than its leading logarithm.
* Moving least representatives have a summable octave tail. Thus the
  unresolved mass is exactly the sum over fixed ordinary survivors.
* Uniform first-landing bounds control both large-source survivors and
  the real overshoot correction. They are applied to actual source
  octaves, with the representative sum enlarged only in an upper bound.

The distinction between the pure reciprocal `3^kappa/J` and the source-gap
reciprocal `3^kappa/(J-R)` is essential. A further bounded-mean wait can
remove logarithmic ordinary basin mass from the latter while changing the
former by only a bounded amount.

## 2. A fixed positive real level separates positive cycles

For any fixed `L>=0`, stop instead at the first completed odd arrival where
`F_D(-H)>=L`. If `B_{>L}` denotes the basin of positive cycles whose maximum
odd state exceeds `L`, the same two clock and pure-reciprocal formulas hold
with errors `O_L(1)`, while the third formula becomes

    E[3^k_L/(J_L-R_L) - 3^k_L/J_L]
        = sum_{v<=H, v positive odd in B_{>L}} 1/v + O_L(1).

At `L=1`, this retains exactly the nonstandard positive cycle basins. The
difference of the source-gap moments at levels zero and one recovers the
standard basin's harmonic count. No bound uniform in a growing `L` is
asserted.

The new ingredient is a sparse forbidden-pattern argument after first
landing. Almost every landing label in a large interval is large enough
and has a short raw parity window containing a prescribed run of odd
decisions. That run pushes the real reference above the fixed level.
Paper 102, Theorem 1 bounds an entire sparse set of landing labels, with
one error for the set, uniformly over actual source octaves. Its stated
set bound and failure bound were checked in the primary paper. This is a
written analytic input; that paper itself says its new assembly has not
been formalized.

Normal and optimized controls each checked 3,538 raw crossings, 879
completed odd crossings, and 697 further positive-level stops.

## 3. A positive stopped residue recovers ordinary basin series

At a raw sign barrier `h`, let `tau` be its clock, `A=3^Q/2^tau`, and
`J` its least positive terminal representative. For every `lambda>0` and
`h0=max(2,4/lambda)`, the reviewed transform is

    (1/log X) integral_{h0}^X
      lambda E[2^tau (h A/2)^(lambda h) 1_{J=2}] dh
      -> (1/log(4/3)) sum_{v reaches 1} exp(-lambda v).

Each stopped binary leaf has probability `2^-tau`, so the factor `2^tau`
retains its actual source with no density surrogate. At a `1 -> 2` cycle
edge, put `L=2/A`. Its exact barrier window is
`3L/4-v < h <= L-v`. Successive windows have ratio `4/3`; each late
window contributes asymptotically `exp(-lambda v)` to the integral.
The source summation is justified by a summable majorant, separating
small windows from windows whose scale dominates the source.

The note also gives the exact all-alias Hurwitz identity, for `s>1`,

    W_s(H)=E[2^((1-s)tau) zeta(s,(J-R)/3^Q)]
          =sum_{v crosses H} (H+v)^(-s).

For `s>2`, integration of its deficit from `zeta(s,H+1)` gives
`(s-1)^(-1) sum_escape xi(v)^(1-s)`. In the moving regime `s->infinity`
and `H/s->infinity`, the normalized full trace approaches the total
periodic basin density and the marked fundamental contribution approaches
the standard basin density. These are identities and reductions; neither
density is proved to equal one.

Normal and optimized controls each checked 5,995 ordinary stops, 159
marked cycle windows and three rung-integral quadratures. The quadratures
are numerical controls of the exact written formula, not a proof of its
limiting interchange.

## 4. Finite classes can still occupy almost every long exponent block

For fixed odd `b`, the crests `3^k b-1`, equipped with initial odd grade
`k`, are equivalent when they meet at the same raw clock with the same
total grade. Every such class is finite, in either an escaping or a
periodic component.

In an escaping component the invariant is `xi(3^k b-1)/3^k>b`. Uniform
simple-orbit correction bounds force all members of one class to visit
some bounded ordinary state. The exact power-of-two/power-of-three height
relation then bounds their exponents. In a periodic component, the
cycle-adjusted first-hit grade grows with `k`, because a positive cycle
has `2^length>3^odd_count`.

Combined with the previous exponent-window fusion result, these finite
classes have unbounded sizes and their change points have upper Banach
density zero. They still have infinitely many change points. Finiteness
does not imply that all class members form a sparse set. The earlier
rise and favorable crest formula remains credited to Paper 232.

The replay added 960 first-hit crest-mark checks to the existing 3,531
two-arm rises and 24 complete exponent periods.

## 5. Every escaping component would have a full moving trit profile

Assume one positive ordinary component escapes. Use its corrected height
`xi`, choose an odd origin `n`, and give every source its unique odd grade
`g(x)` from `xi(x)/xi(n)=3^g(x) 2^b(x)`. Let `A_j` be its odd sources of
grade `j`, and put `P_j=sum_{x in A_j} 1/xi(x)`.

Each row has finite positive mass. Its unit ancestor basins are disjoint;
the uniform predecessor floor controls their reciprocal sum. Nonunit odd
sources inject into unit siblings `4x+1` in the same row. The same argument
at a fixed inverse depth retains the target's own basin density as a
summable majorant.

The two ends of this profile differ:

    P_j -> D_C>0 as j -> -infinity,
    P_j -> 0 as j -> +infinity.

The first limit uses fixed-target ternary convergence and dominated
convergence on one fixed ordinary grade. The second sends central,
bounded-intercept inverse words into the far tail of one fixed finite row.
It does not interchange an uncontrolled moving target with a fixed-target
limit. The future minimum profile also yields a published-barrier rate
`P_j << B_j^(-gamma)` with the external exponent retained.

For the actual spine `y_k=U^k(n)` and finite ternary atom
`W_m(y)=3^m Pr(beta_m=y mod 3^m)`, the stronger uniform identity is

    sup_{m>=0} | W_m(y_k)/xi(y_k) - P_{k-m} | -> 0.

For inverse depths beyond `k`, split at grade zero and use the summable
target-density majorant uniformly in every remaining depth. For shorter
depths, fixed rows exhaust normally and distant future rows have small
mass. Thus the supremum covers all inverse clocks.

Some fixed `s` satisfies `P_(s-1)>P_s`. Consequently the same hypothetical
escaping origin produces, at every sufficiently late native endpoint,

    [W_(k-s+1)(y_k)-W_(k-s)(y_k)]/y_k -> P_(s-1)-P_s > 0.

Since `y_k <= (n+1)(3/2)^k`, these are positive increments deep in the
zero ternary digits of ordinary integers. The team is attacking a uniform
upper estimate for these increments.

The note packages this as an exactly finite-computable dichotomy. Take
the maximum positive normalized increment over odd `y<=2^m`, excluding
returns `U^i y=y` for `1<=i<=m+1`. If every ordinary trajectory eventually
repeats, these maxima tend to zero; if any one escapes, their lower limit
is positive. The first direction allows arbitrarily many positive cycles
and uses first-landing localization outside finitely many fixed origins.
No decay of the maxima is established here.

The exact control independently compares direct geometric-branch sums
with a cyclic-doubling recurrence in 178 checks through six refinement
levels. These finite values do not decide the asymptotic dichotomy.

## 6. The moving joint stationary law retains its source mixture

At the native congruence `Z=y_k mod 3^k`, rescale both stationary coordinates
by the actual forward gain inverse `2^s_k/3^k`. The conditional law tends
in total variation to the mixture

    choose x in A_0 with probability 1/(P_0 xi(x));
    independently draw a stationary pair (R',Z');
    output [xi(n)/xi(x)] (R'-x, Z'-x).

The finite conditional law is already this exact mixture restricted to
the increasing set `U^k(x)=y_k`. Its error is bounded by the omitted row
mass. All multipliers are dyadic units in the ternary coordinate, so no
subsequence of modular units is being chosen.

In particular, real overrun at the native moving endpoint has a positive
conditional limit. Its marked row profile is summable over all grades;
conditioning at inverse depths far beyond the native depth instead sends
the overrun to zero. The fixed-target canonical real gap therefore cannot
be substituted at a native moving endpoint.

## Continuation and evidence boundaries

The next attacks concern positive ordinary trit increments, genuinely
integer restrictions on short-gap inverse trees, and adaptive first exits
that might determine the remaining source mass. Directions can change
when a stronger route appears. The requested nine-hour interval continues.

All analytic dependencies are linked in the research notes. Outside
formalization claims remain outside-reported. The thirteen displayed Lean
roots locally compiled in checkpoints 1 and 2 remain the entire local
formal receipt for this pass; this checkpoint adds written arguments and
finite exact controls, not a formal global theorem.
