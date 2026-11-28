# A uniform mixed Mellin drift and its ordinary critical crossover

This note uses raw fair binary input. It joins the two reciprocals from
[the adaptive sign calculation](wild/ADAPTIVE_HAAR_AND_DEFECT.md) by an
explicit one-parameter occupation identity. The drift calculation below
is elementary. The ordinary terminal identification and uniform crossover
use the source-tail and overshoot arguments in that note, with their
stated outside landing and simple-orbit inputs.

It does not evaluate an unknown basin density. In particular, the result
does not justify taking a moving parameter through a fixed-parameter
asymptotic without retaining the displayed boundary layer.

## The positive binary representative and an exact conditional drift

At raw date `t`, let `q_t` be the odd count and write the affine word as
`F_t(v)=A_t v+R_t`, with `A_t=3^q_t/2^t`. Let `V_t` be its least positive
ordinary source representative modulo `2^t` and put

    J_t=F_t(V_t),   S_t=V_t/2^t,   Z_t=R_t/3^q_t.

Thus `J_t` is a positive integer, `0<S_t<=1`, `Z_t>=0`, and
`S_t+Z_t=J_t/3^q_t`. Initially `V_0=J_0=S_0=1`, `q_0=Z_0=0`.
For `0<=u<=1`, define

    M_u(S,Z)=S^(u-1)(S+Z)^(-u)
            =3^q J^(-u)(J-R)^(u-1).

The last formula denotes the same random variable in endpoint coordinates.

The next binary lift is `V'=V+xi 2^t`, where `xi` is a fresh fair bit.
Its next actual parity is `b=(J+xi) mod 2`. If `epsilon=3^(-q-1)`,

    S'=(S+xi)/2,   Z'=(Z+b epsilon)/2.

The two possible parities therefore give the exact identity

    E[M_u(S',Z')-M_u(S,Z) | the current word]
       = M_u(S+1,Z)
         - 1_{J odd} M_u(S,Z) [1-(3J/(3J+1))^u]
         - 1_{J even} [M_u(S+1,Z)-M_u(S+1,Z+epsilon)].       (1)

For example, when `J` is odd, the lift `xi=0` has the odd correction
and the lift `xi=1` has none. Homogeneity of degree minus one cancels
the two factors of two from the average. Since `S+Z=J/3^q`, the
ratio in the odd correction is exactly `3J/(3J+1)`. The even case
gives the second correction. This proof is valid for any real `u`
where the positive powers are defined; the following bounds use `[0,1]`.

## The accumulated error is absolutely bounded at every stopping time

Let `d(S)=1/(1+S)`. On the stated parameter interval,

    0 <= d(S)-M_u(S+1,Z) <= Z,
    0 <= M_u(S+1,Z)-M_u(S+1,Z+epsilon) <= epsilon.          (2)

The first inequality follows from `1-(1+x)^(-u)<=u x`; the second
follows by differentiating the kernel in `Z` at `S+1>=1`.
Raw parities are independent fair bits, so direct recursion gives

    E 3^(-q_t)=(2/3)^t,
    E Z_t=1/2 [(2/3)^t-2^(-t)].                            (3)

Consequently `sum_t E Z_t=1/2` and `sum_t E epsilon_t=1`. These
are bounds before imposing any stopping event, so they apply uniformly
to every stopped sub-sum.

For the Bernoulli contraction of `S`, let `P` be its Markov operator.
Its invariant law is uniform on `[0,1]`, where the mean of `d` is
`log 2`. The series

    h(S)=sum_{a>=0} [P^a d(S)-log 2]

converges uniformly and satisfies `|h|<=2`: couple from `S` and a
uniform start with the same bits, whose distances contract by `2^-a`.
It obeys `h-Ph=d-log 2`. Applying this bounded coboundary to (1)
shows, for every bounded stopping time `N`,

    E M_u(S_N,Z_N)
    + E sum_{t<N, J_t odd}
        M_u(S_t,Z_t) [1-(3J_t/(3J_t+1))^u]
       = (log 2) E N + O(1).                              (4)

The absolute error is at most five, independently of `u` and `N`.
Indeed the initial kernel is one, the coboundary changes by at most
four, and the nonnegative total error in (2) is at most `3/2` in
expectation. This gives an upper error at most five and a lower error
at least minus `9/2`.

For an almost surely finite integrable stopping time `tau`, a
nonnegative terminal defect must be retained:

    E M_u(S_tau,Z_tau) + E C_u(tau) + D_u(tau)
       = (log 2) E tau + O(1),                            (5)

where `C_u` is the nonnegative odd-departure sum in (4), and

    D_u(tau)=lim_{M->infinity} E[M_u(S_M,Z_M); tau>M].

The limit exists. Apply the exact compensated identity at `tau cap M`.
The clock and bounded coboundary converge, the errors in (2) have
summable expectations, and `C_u(tau cap M)` increases to an integrable
limit by (4). The resolved terminal expectation increases to its
finite limit by Fatou and monotone convergence. Subtracting these
convergent quantities gives the displayed nonnegative defect. No
uniform-integrability assumption has been inserted.

## Identification at the signed first crossing

Fix an integer `H>=1` and stop at the first `K_t>=H`, where now
`K_t=R_t/A_t` is the increasing affine correction. Call this stop
`tau_H`. The symbol `C_u(tau)` above denotes the accumulated occupation correction.

At a finite cutoff the unresolved term is exactly

    sum_{1<=v<=2^M, tau_H(v)>M}
        v^(u-1) [v+K_M(v)]^(-u).                          (6)

Its summand is at most `1/v`. For each fixed `H`, the same octave
Chernoff argument used in the adaptive sign note gives a uniformly
summable tail over moving representatives. At fixed `v`, a surviving
ordinary orbit must escape and has `K_infinity(v)<=H`; equality still
does not cross. Thus

    D_u(tau_H)=sum_{v escaping, xi(v)-v<=H}
                   v^(u-1) xi(v)^(-u).                   (7)

This identifies the entire defect over actual ordinary positive
integers. It is not a p-adic almost-everywhere assertion. In particular,
at `u=0` it is an unweighted harmonic escape sum, and at `u=1` it is
the corrected-height harmonic escape sum.

## Uniform crossover from the pure reciprocal to the source gap

For all `H>=1` and `0<=u<=1`,

    E M_u(S_tau_H,Z_tau_H) - E M_1(S_tau_H,Z_tau_H)
       = H^(-u) sum_{v<=H, v eventually periodic} v^(u-1)
         + O(1),                                         (8)

with one absolute error constant for the whole parameter rectangle.
This statement uses the uniform positive-overshoot estimate of the
adaptive sign note. Here all positive sources, including even ones,
are counted; there is no odd-relative factor of one half.

For this raw-source use, split `v=2^a w` with `w` odd. The crossing
is the odd-input crossing of `H/2^a`, and the reciprocal error has
the additional factor `2^-a`. The bounded real thresholds below one
are handled directly; the remaining estimates sum geometrically.
Equivalently, on each ordinary octave first remove the geometric
tail of initial valuations and apply the same first-landing bound
to the odd part. This supplies the raw version of the overshoot bound.

To prove it, a stopped least representative `v` contributes

    v^(u-1)(v+K)^(-u) - 1/(v+K).                         (9)

The real overshoot is `r=F_tau(-H)` in `[0,1/2)`, whereas the ordinary
endpoint `J>=1`. Consequently
`(K-H)/(v+K)=r/J<1/2`, so `H<=K<2H+v`.
Every positive `v<=H` that crosses is a least representative: the
elementary bound `K_t<=2^(t-1)/3` at a crossing implies `2^t>=6H`.
For fixed positive odd count `q`, the latest possible odd positions
give `K_t<=2^(t-q)[1-(2/3)^q]`, whose maximum is at `q=1`.
Every periodic source crosses. An escaping source can cross only if
`v>=H/C` for an absolute `C`, by the uniform simple-orbit bound
`xi(v)<=C_*v`. Such sources in `[H/C,H]` have bounded harmonic mass.

For the periodic sources at most `H`, replace `v+K`, which lies in
`[H,4H]`, by `H` in the first term of (9). For `u>0` the total error
is at most

    (1-4^(-u)) H^(-u) sum_{v<=H} v^(u-1)
      <= (u log 4)(H^(-u)+1/u),

which is bounded uniformly; at `u=0` this error is zero. The subtracted
second terms have total at most one.

For `v>H`, (9) is between zero and its value at `u=0`. Split the
latter as

    [1/v-1/(v+H)] + [1/(v+H)-1/(v+K)].

The first sum is bounded even over every integer above `H`. The second
is exactly the positive-overshoot error from the sign argument, hence
is uniformly bounded as well. This proves (8).

Let `d_per` be the natural density of eventually periodic sources,
whose source-qualified existence comes from the minimum-label
framework used in the companion notes. For any fixed `theta>=0`, set
`u=theta/log H`. Partial summation in (8) yields

    [E M_u(S_tau_H,Z_tau_H)-E M_1(S_tau_H,Z_tau_H)]/log H
       -> d_per (1-exp(-theta))/theta,                    (10)

with the value at zero defined as one. The raw pure moment has
coefficient `log 3/log(4/3)`, by the raw version of the sign proof.
Thus (10) gives its full bounded-parameter critical layer. It neither
sets `d_per` equal to one nor excludes another positive cycle.

[check_mixed_mellin.py](check_mixed_mellin.py) checks the conditional
identity with exact rational arithmetic at the integer parameters zero,
one and two, checks the independent physical integer endpoints, and
checks the expectations in (3). The analytic bounds and infinite
stopping statements above remain written proofs.
