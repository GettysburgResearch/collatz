# Uniform Fourier convergence for harmonic weights on the integer orbits

**Proposed written theorem.** Let $h$ be a bounded complex function
on positive integers. Suppose
for some $\kappa>0$,
$$
               h(x)-h(Tx)=O(x^{-\kappa}),\qquad
               T(2x)=x,\quad T(2x+1)=3x+2 .
$$
Then h has a mean p on initial segments and
$$
    \boxed{\quad
       \sum_{x\ge1} \frac{h(x)-p}{x}\,e(\theta x)
            \quad\text{converges uniformly in real }\theta .
    \quad}                                                         \tag{1}
$$
Here $e(u)=\exp(2\pi i u)$. In particular the power series with
these coefficients has continuous boundary values on the whole
closed disk. We can take all component indicators simultaneously
as one vector in $\ell^1$ when their probabilities sum to one.
The proof works for a bounded function into any complex Banach
space. The argument also proves convergence of its averages in norm.

The inputs are the proposed estimates [DYADIC_ARCS](DYADIC_ARCS.md),
the dyadic mask bound of [CLOCK](../horizon/CLOCK.md), and
[PR 225, local progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
at powers of three, including the pressure, arithmetic and
extra-trit estimates specified there. The proof below uses a
bound for the sum over **many** octaves at once. Just using
a pointwise inverse square root in the log size of each
octave would not give (1).

First use an arbitrary constant p in $f=h-p$, taking zero
until the choice is made in §2. We can scale by a constant
so that $|f|\le1$.
For a real interval $I=[u,v)$ on the base-two log axis write
$$
        S(I,\theta)=\sum_{2^u\le x<2^v} f(x)e(\theta x)/x .
$$
Use $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Every interval below
can be shortened arbitrarily. Estimates for vector sums are
in norm. Scalar estimates for all bounded marks apply to
vector-valued marks by duality.

## 1. Removing an odd spacing

Here is the form of the progression input used throughout.
On a positive interval of length H with lower endpoint
$\ge H/2$, the means of f on the whole interval and on any
one class modulo $3^r\le H^{c_A}$ differ by
$O_A((\log H)^{-A})$. We may decrease $c_A$ as needed.
Indeed take $\lfloor(\log_2 H)/4\rfloor$ steps, for which the
error in replacing f by its value at the endpoint is
$O_\kappa((\log H)H^{-3\kappa/4})$. Apply the input to that
endpoint. We use also weights of the form $e(\beta y)/y$.
On a region of size Y with $y\asymp Y$, split into intervals
of length H with $|\beta|H+H/Y\ll H^{-c}$ for a fixed $c>0$.
Freezing the weight costs $O(H^{-c})$ over the region, also
on a progression when multiplied by its spacing. The comparison
of the two weighted sums therefore costs
$O_A((\log H)^{-A})$, including rounding and the incomplete
end pieces (take $c_A\le1/2$). It applies to any subinterval
of that region.

For a small frequency $\theta$, put
$\ell=\log_2(1/|\theta|)$ with $\ell=\infty$ at zero. On
a log interval I of length at most one and lower endpoint u
with $b=\min(u,\ell)$ sufficiently large we get
$$
  S(I,\theta)=\tfrac12 S(I-1,2\theta)
   +\tfrac12 e(-\theta/3)\,
           S(I+\gamma-1,2\theta/3)+O_A(b^{-A}).                 \tag{2}
$$
Split into even and odd. On the odd part $x=(2y-1)/3$
with $y=2\bmod3$. Replace $1/x$ by $3/(2y)$ and drop
the bounded endpoint shifts, both with exponentially small
error. Apply the comparison with $H=\lfloor2^{b/3}\rfloor$
to remove the class. Both branches leave the log parameter
$u-\ell$ unchanged.

## 2. The zero frequency and its neighborhood

Put $P(v)=S([0,v),0)$ for $v\ge0$.
By (2) at zero, the changes of
$P(v)-\tfrac12P(v-1)-\tfrac12P(v+\gamma-1)$ on unit or
shorter intervals at large v are $O_A(v^{-A})$.
Thus it has a limit with error $O_A(v^{-A})$ for every A,
by summing to infinity. Replacing h by $h-p$ subtracts
$p\mu\log2$ from the limit, by the elementary harmonic series
estimate. Choose p to make this limit zero and henceforth
use P and S for the centered mark.

The walk with increments $-1,\gamma-1$ equiprobably has
negative drift and bounded steps. Starting anywhere, its expected
number of visits to each unit interval is bounded absolutely.
Indeed after a first visit use the exponential upper tail for a
return at each sufficiently large lag. Stop on first crossing
below a high level U, starting at $v\ge U$. The stopped value
lies in $[U-1,U)$ and the cumulative expected error from the
last display is $O(1/U)$ by the visit bound. Iteration is valid
by first truncating the stopping time, with the remaining term
tending to zero by the exponential tail at fixed starting v
and the linear growth bound for P. Taking one fixed high U
first proves that P is bounded.

For clarity, its oscillation on any fixed length interval tends
to zero at infinity, even for Banach-valued marks. For fixed n
compare v and $v+\gamma$ after n steps of the same averaging
equation, at a total error tending to zero as v tends to infinity.
The two binomial laws of the endpoint indices differ by a shift
of one, of total variation $O(n^{-1/2})$ by unimodality.
Boundedness and then $n\to\infty$ give
$P(v+\gamma)-P(v)\to0$. The one-step equation now gives the
same with period one. Integer combinations are dense since
$\gamma$ is irrational, and
$|P(v+w)-P(v)|\ll |w|+2^{-v}$ uniformly on bounded w.
A finite net proves the oscillation assertion. Return to the
stopped walk and increase U. We obtain
$\sup_{v\ge U}|P(v)-P(U)|\to0$. By partial summation of this
convergent harmonic series, f has ordinary mean zero.
In particular
$$
    B(U)=\sup_{I\subset[U,\infty)} |S(I,0)|\to0,
      \qquad B(0)<\infty .
$$
For fixed R and $\theta\ne0$, partial summation gives
$$
     |S(I,\theta)|\le C(1+2^R) B(U)
                     \qquad (I\subset[U,\ell+R]).                \tag{3}
$$
The same estimates hold with open or closed endpoints as
needed, by taking one-sided limits.

## 3. Factoring a dyadic approximation

Suppose $\theta=\alpha+\beta$, $\alpha=a/2^j$ in lowest terms,
$j\ge1$. For some $d\ge j$ take $|\beta|\le2^{-Rd}$ and
$I\subset [2Rd,\infty)$. For any fixed A, R large enough in
terms of A, the following holds:
$$
 S(I,\theta)=\sum_{r=0}^j w_r
       S(I-j+\gamma r,\ \beta\,2^j3^{-r})
               +O_A((1+|I|)d^{-A}),
 \qquad w_r=2^{-j}\sum_{\substack{0\le l<2^j\\Q_j(l)=r}}
                                             e(\alpha l).        \tag{4}
$$
Extend T to zero for this finite calculation. On the source
residue l, the endpoint y runs over one class modulo $3^r$
with $y=3^r 2^{-j}x+b_l$, $0\le b_l\le 3^r$. This last bound
follows by summing the contributions of odd steps, or by
$T^j x+1\le 3^{Q_j(x)}(x+1)$ and taking the extension at
zero of the fixed affine word. Replacing $f(x)$ by $f(y)$
costs exponentially little since $x/2^j$ is large. Remove
the offset in the endpoints and in $1/x$, and freeze its
phase factor $e(-\beta\,2^j3^{-r} b_l)$ at one. The point
and weight errors are exponentially small in d per octave
even after summing all classes with their normalized
weights. Specifically the changed endpoints cost $O(1)$
terms per class, the relative error of the reciprocal is
$O(2^j/x)$ and the phase error is $O(2^j|\beta|)$.
The nominal reciprocal is $2^{-j}3^r/y$. Use §1 on the
image interval with $H=\lfloor2^{Rd/3}\rfloor$, taking
$R$ so large that $3^j\le H^{c_A}$. This proves (4).

The gain in (4) is
$$
                   \sum_r |w_r|\ll j^{-1/2}.                     \tag{5}
$$
Here we use the **mask** estimate in CLOCK §4. For the parity
word $\epsilon_1,\ldots,\epsilon_j$ of l,
$$
             l=-\sum_{i=1}^j 2^{i-1}\epsilon_i\,
                  3^{-(\epsilon_1+\cdots+\epsilon_i)}
                                      \pmod {2^j}.
$$
It has the uniform word law. Group into successive pairs as
in [ALL §1](../horizon/ALL.md) in the dyadic orientation.
If j is odd, append one fair bit without changing this residue.
Condition on each pair's total. In the odd case condition also
on the last pair's actual bits, so the original r is known.
The product of the conditional Fourier moduli is bounded by
the product of the masks in ALL (3), at the primitive frequency
$-a/2^j$. Fixing the last pair can cost only a fixed factor
in the mask bound because the active dyadic majorant there is
at least $\cos(\pi/6)>0$. Averaging and using CLOCK gives (5),
since the sum over r is bounded by the average of the conditional
moduli. The cancellation of the full Haar Fourier coefficient
alone would not imply this estimate.

## 4. Bands counted by number of oscillations

For $M\ge1$ put
$$
     U(M)=\sup_{I\subset[0,\infty),\ |I|\le M,\ \theta\in\mathbb R}
                                                |S(I,\theta)|.
$$
This is finite, $O(1+M)$. The important point about (4) is
that it preserves **length** of the log interval even when
one of its endpoints increases.

Use a centered nonzero frequency, so $\ell\ge1$.
Consider any interval of length $\le M$ in the band
$$
                        N\le u-\ell\le 2N                           \tag{6}
$$
where u is the variable on the log axis and N is large.
First suppose $\ell\ge N^{1/4}$. We claim
$$
                     |S(I,\theta)|\ll
                     N^{-1/10}(1+U(M)).                           \tag{7}
$$
If $\ell>N^{1/4}+1$, use (2) until the new log inverse
frequency first drops below $N^{1/4}+1$. It stays at least
$N^{1/4}$ there. The length and band condition are preserved,
and the sum of the absolute values of the two coefficients
is one. Subdivide into at most $N+2$ unit pieces at each use.
The estimate on expected visits in §2 bounds total errors by
$O_A((N+2)(N^{1/4})^{1-A})$. This estimate is independent of
the starting $\ell$. Stop as in §2, now with the uniform
bound $U(M)$ on the remainder. We have reduced to
$\ell\in[N^{1/4},N^{1/4}+1]$.

Apply DYADIC_ARCS with $a=1/2,b=3/4$, R large as in (4)
and $t=Ln$ with $n=\lfloor N/(4L)\rfloor$. In case (2)
there, partial summation on each octave gives $O_A(N^{-A})$
for every prescribed A after allowing extra powers in that
result. Indeed replace $f(x)$ by $f(T^t x)$ at exponentially
small cost. All subintervals shorter than $2^{2t}$ cost
exponentially little with the reciprocal weight. Otherwise
we have an approximation (1) there with
$$
         n^{1/2}\le d\le n^{3/4},\qquad
                 |\theta-\alpha|\le 2^{-Rd}.
$$
Here $\alpha$ is nonzero and its reduced exponent j must be
at least $N^{1/4}-1$, since $|\theta|\le2^{-N^{1/4}}$.
For large N, the lower endpoint in (6) exceeds $2Rd$.
Equations (4) and (5), with A sufficiently large, now prove
(7). All frequency approximations may use the same fixed R.

## 5. Bands near a low dyadic rational

For a general frequency take N successively dyadic in (6).
If $\ell<N^{1/4}$, apply DYADIC_ARCS just as above. Absence
of the approximation costs a rapidly decreasing error.
If its reduced denominator exponent $j\ge N^{1/5}$, (4)–(5)
give (7) directly. The approximant cannot be an integer for
large N because the frequency is centered and
$|\theta|>2^{-N^{1/4}}$.

For $j<N^{1/5}$, put $\sigma=\log_2(|\theta|/|\beta|)$,
with $\sigma=\infty$ when $\beta=0$. In (4) the new log
inverse frequency is
$\ell_r=\ell+\sigma-j+\gamma r$. The log number of oscillations
$u-\ell$ changes to $u-\ell-\sigma$, **independently of r**.
If $\sigma<N/2$, the new band lies between $N/2$ and $2N$,
and $\ell_r\gg N^{1/2}$ by the approximation. Use (7) on at
most two dyadic bands and $\sum|w_r|\le1$ to get (7) again.

It remains to avoid paying for a near-zero frequency separately
on every large band. Group together all dyadic N satisfying
$$
         \ell<N^{1/4},\qquad j<N^{1/5},\qquad \sigma\ge N/2       \tag{8}
$$
for a reduced dyadic $\alpha$ of exponent $j\ge1$.
Test (8) before invoking DYADIC_ARCS. Such a rational is
unique at each large N by separation. These N are consecutive
for each fixed $\alpha$ and only one rational can occur at
a given N. Apply (4) per band with $d=\lceil\sqrt N\rceil$
since $|\beta|\le 2^{-N/2}$, taking N sufficiently large.
Its total error over $N\ge N_0$ is $O(N_0^{-2})$ for A large.
All the main terms for each r now combine on a single
translated log interval, even when the original interval
is clipped at its two ends.

The combined interval at r has length at most M. If the
original lower endpoint was at least $U_0$, the new one is
at least $U_0/2$ for large $N_0$, since the shift down
on the first band costs at most $N^{1/5}$ there.
For fixed large dyadic $N_1$, its part with new log number
of oscillations at most $N_1$ costs $O_{N_1}(B(U_0/2))$
by (3), also when $\beta=0$. Above $N_1$, when $\sigma$ is
finite the new band coordinate is at most $3\sigma$ by (8).
Moreover $\ell_r\ge\sigma/2$ for large $N_0$.
Thus (7) applies to all its dyadic bands above $N_1$.
Their total bound is $O(N_1^{-1/10}(1+U(M)))$.

Finally the cost over **all** such rational groups has a bounded
multiplier. If two different rationals occur at increasing
$N,N'$ then
$$
      2^{-\max(j,j')}\le|\alpha-\alpha'|
                              \le 2^{1-N/2}.
$$
It follows that $j'\ge N/2-1$ while $j<N^{1/5}$. Thus
$\sum_{\rm groups} j^{-1/2}\ll1$. Use (5) in every group.
This step treats even frequencies with extremely long runs
of identical binary digits.

## 6. Closing the uniform estimate

For $\theta\ne0$ the initial region $u-\ell\le N_0$ costs
$O_{N_0}(B(U_0))$ by (3). At zero use §2 only. All bands
above $N_0$ outside (8) sum by (7) and its two extensions
in §5. Combining everything gives, on any interval of length
at most M with lower endpoint at least $U_0\ge0$,
$$
 |S(I,\theta)|\le C_{N_0,N_1}B(U_0/2)+
        C\big(N_0^{-1/10}+N_1^{-1/10}\big)(1+U(M)).
$$
Here $N_0,N_1$ may be arbitrarily large dyadic numbers and
C is independent of them. First take $U_0=0$ and fix the
two cutoffs so the last coefficient is less than $1/2$.
Taking the supremum proves $\sup_M U(M)<\infty$.
With this bound available, send $U_0$ to infinity at fixed
cutoffs and then increase the cutoffs. This proves uniform
Cauchy convergence and (1).

The theorem gives continuity after removal of the mean. It
allows nonconstant finite-defect marks, and by itself gives
no proof that the component spectrum is trivial.
