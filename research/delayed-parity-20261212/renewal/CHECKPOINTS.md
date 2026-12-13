# Joint phases of many observed odd counts

**PROPOSED written extension.** We use [MULTISCALE](MULTISCALE.md)
and its dependencies. The additional trit estimate for a bounded
number of observations follows from [TAO](../harmonic/TAO.md) by
the same primitive-character argument.

## 1. Statement

Take $N=2^L$, $x=A+u$ with A a positive integer and $0\le u<N$.
Let $Q_j$ be the number of odd departures before date j in the shortcut
Collatz map T. Set
$$
 \mu=1-\tfrac12\log_2 3,\qquad
 J=\min(n,\lfloor L/\mu\rfloor).
$$
Fix $0<\eta<1$ and a positive integer B. Choose a finite list of
deterministic observation dates in $[0,n]$. Require that among
the **distinct** dates in $(0,J)$ at most B lie in any interval
of length $L^\eta$. Write r for one plus the number in $(0,J)$,
and $\mathbf Q$ for all observed counts, including also $Q_n$.
There are no restrictions on observations from J onwards.
Consider the phases
$$
 f(u)=
 \begin{cases}
   b(\mathbf Q(x))(-1)^{T^n(x)}, &\text{any }n,\\
   g(\mathbf Q(x),T^n(x)), &n\ge L/\mu-C\sqrt L,
 \end{cases}
 \qquad |b|=|g|=1,
$$
where C is fixed. In particular parity at any earlier observation
date m can be used by observing both m and $m+1$ and taking
$Q_{m+1}-Q_m$. No factorization hypothesis on the phase is needed.

If $\widehat f$ uses normalization $1/N$, then uniformly in the
choices, the Shannon entropy in bits satisfies
$$
 \boxed{\displaystyle
  \mathsf H\big((|\widehat f(h)|^2)_{h\bmod N}\big)
                              \ll_{\eta,B,C} \sqrt{rL}.}        \tag{1}
$$
For fixed $L,\eta,B,C$ and an upper bound on r there is a common
list of at most $2^{O_{\eta,B,C}(\sqrt{rL}/\delta)}$ frequencies
with omitted squared mass at most $\delta$, $0<\delta\le1$.
This last assertion includes bounded amplitudes $|g|,|b|\le1$
by convexity. For example, observe the parities every
$\lceil L^{1/3}\rceil$ steps up to the critical date
$\lfloor L/\mu\rfloor$. Even for arbitrary joint unit phases of
all these parities and the final integer, the upper bound is
$O(L^{5/6})$. The dependence on r in (1) is an upper bound only.

## 2. Observations during a trit comparison

In [TAO (1)](../harmonic/TAO.md) the function of $Q_t,T^t$
may also use $Q_v$ at any B specified dates $v\in[0,t]$, with
the constant depending on B. Here are details of the change.

For the outermost-first geometric gaps in TAO §2 write
$S_i=G_1+\cdots+G_i$ and use the same $Z_m$ and modulus
$3^{m+1}$ as there for m gaps. In (3) of TAO one may keep as
additional coordinates the B values
$$
          c(d)=\#\{1\le i\le m:S_i\le d\}
$$
at any B specified thresholds d. Indeed, in its primitive
character bound (4), conditional on the pair totals at most
one pair for each d needs its split revealed to determine
$c(d)$. All pairs ending at or before d are counted in full,
and all starting at or after d have both endpoints beyond d.
The final pair containing the unused gap is treated as before.
Thus the positive white-point estimate changes by at most
$e^{B\epsilon^3}$, and still gives arbitrary polynomial savings
for a bounded multiplier depending jointly on the counts and
the total.

In the subsequent stopped convolution at prefix length k
and total l in TAO §2, separate the prefix values of the counts.
The suffix increments are the corresponding counts at thresholds
$d-l$ on the remaining gaps. The prefix remains injective on
every retained piece with the same bound on its largest point
mass. For the suffix the preceding primitive character argument
applies with all its count values fixed. There are only
$(m+1)^{O_B(1)}$ count choices, absorbed by increasing the
saving. This gives the marked sum norm assertion.

Finally in TAO §3, after $a$ initial halvings, with total gap s,
the odd departures in the m complete gaps occur at dates
$a+s-S_i$, $1\le i\le m$, in shortcut time. Their number before
v is $m-c(a+s-v)$. The thresholds depend on s, which causes
no problem by summing over $s\le4m$ and using a higher saving.
Any counts beyond these gaps are recovered from the final odd
state and the clocks. The boundary and discarded-path estimates
are unchanged. This proves the observation variant.

## 3. Histories and amplitudes

Use MULTISCALE with
$$
 \lambda=\min(\eta/16,1/40),\qquad
         L^{\lambda/2}\le K=k_*-1\le L^\lambda,
                      \qquad k_*=4^a .
$$
Here $a$ is an integer. In particular all polynomial savings of
arbitrary order at the top still give negligible errors in L.
We have $F=L^{1/4}$, $H_k=k^4$ and $H_{k_*}=o(F)$.

At each date $j\le J$ label a channel by h, consisting of the
completed observations strictly between zero and j together
with the current count $q=Q_j$. Its width, interval and padded
group depend only on j and q. Write $\pi_j(h)$ for its probability
on a fair sequence of bits. Summing over the other coordinates
recovers $\pi_j(q)$. Use trit weights
$$
 D^k_{j,h}(y)
   =\sum_{\substack{w\in\{0,1\}^j\\h(w)=h}}2^{-j}
                 3^{d(w')} \mathbf1_{y\equiv c_{w'}
                                             \bmod 3^{d(w')}} ,    \tag{2}
$$
where $w'$ is the suffix of length $\min(j,k-1)$, d is the
number of ones, and c the output residue for that suffix as in
[INTERVAL (4)](../trace/INTERVAL.md). Thus the mean is
$\pi_j(h)$ and the pointwise bound is $3^{k-1}\pi_j(h)$.
This is exactly the synthetic-prefix prescription with all
observations remembered. Given h and the next parity, the
next channel is determined. Given the next channel and parity,
there is at most one such predecessor channel. In particular
the denominator in V is still the sum over at most two parents,
using also noncontinuing parents. At a marked current date
the next channel simply retains the current grade as well.

Both estimates in MULTISCALE (2) hold with h in place of q,
including the per-channel bounds by $2\pi_j(h)$ at the
appropriate date. In its auxiliary-interval argument comparing
two levels or appending one step, each individual replacement
has at least $k/4-1$ further actual steps and at most k such
steps. At most B observation dates occur in that remaining
interval. Use §2 to keep all these counts. Earlier observations
are fixed at the synthetic node carrying out the replacement.
At a limit with j fixed all intervals in that argument can be
taken arbitrarily long. This yields (2) of MULTISCALE in sum
norm over the whole history, since it holds against any test
bounded by one. The per-channel bounds follow from the means.
Trit and parity periods are unchanged. Thus (7)–(8) of
MULTISCALE hold with history labels. In particular distinct
column classes for one parity are still orthogonal in the
mixed products, since each source has only one possible next
channel on this parity.

Use the continuation phase at a channel h and integer y given
by retaining the earlier observations in h and running all
future ones from $(q,y)$. The phase agrees across each
edge, and across two translates within a channel if both
trajectories fuse with equal grades by the next observation.
The counting of boundary errors in MULTISCALE remains valid
even if there are more than polynomially many histories.
For x and y in that proof the dimensionless squared amplitude
on a channel is bounded by $3^{k_*}\pi_j(h)$ at its date.
For the vector z obtained by V, use the bound from the
corresponding next channels with their binomial weights
and a constant width ratio. Each next channel occurs in
at most two such terms, and summing these bounds at each
date costs $O(3^{k_*})$. Thus all endpoint, translation and
period errors previously bounded using width at least
$2^F$ remain negligible.

## 4. High energy and coding

Partition $[0,J)$ at the observation dates into r segments.
For $j<J$ let $d(j)$ be the distance to the right endpoint
of its segment and set $d(J)=0$. Use
$$
 R_{j,h}=\min(S_{j,q},d(j)),\qquad
             S_{j,q}=L-j+q\log_2 3.
$$
For $0<\alpha<1$ fixed,
$$
   \sum_{j\le J}\sum_{h:S_{j,q}\ge F}
        \pi_j(h)(1+R_{j,h})^{-\alpha}
                        \ll_\alpha r^\alpha L^{1-\alpha}.        \tag{3}
$$
Indeed the S part collapses to the original binomial walk
and is bounded by $O(L^{1-\alpha})$ as in MULTISCALE (3).
For d sum $O_\alpha(m^{1-\alpha})$ on each segment of length
m and use concavity. The bound continues to hold with the
additional binomial weights of neighboring channels in
MULTISCALE §3. Combine at most two parents or two children
with S differing by at most one and use the same d sum
directly. This avoids needing small changes of d across
observations.

Now MULTISCALE (5) applies on each channel using these R,
since the fusion test runs only up to the next observation.
The inequalities (4) there, with $\sqrt{LH_k}$ replaced by
$\sqrt{rLH_k}$, follow by the same Hölder bound using (3)
at $\alpha=2/3$. Thus the refinement and flow construction
of MULTISCALE §§4–5 applies, with the same replacement
throughout (9), (11) and (12). The top error summed over all
steps is still negligible. The initial mass is unchanged.

For the large dyadic intervals in MULTISCALE §6 start a new
aligned decomposition on each segment, intersected with
$[0,\tau)$, where $\tau$ is the random exit date. The decoder
may be given J, r and the observation dates before J in
$O(r\log(2+L))$ bits. This bound is $O_{\eta,B}(\sqrt{rL})$
because $r\ll_B 1+L^{1-\eta}$. At each date j in a segment
the analogue of [EXITS (4)](../trace/EXITS.md) has denominator
$1+d(j)$ in place of $1+R_j$. Indeed $L-\mu j\ge\mu d(j)$,
and upon summing histories at fixed q it is exactly the same
one-date estimate, with $n-j$ replaced by $d(j)$ in EXITS §1.
One uses the trivial bound at a segment's right endpoint.

Consequently the expected number of visited nodes of dyadic
length $l\ge H_{k_*}$ in a segment of length m is
$O(1+\sqrt{m/l})$ for $m\ge l$, and zero otherwise. The
initial nodes contribute at most two per length and the
remainder require a bad parent, as in MULTISCALE §6 with
the segment's right endpoint in place of J. Summing over
segments gives $O(\sqrt{rL/l})$. The total large-interval
cost is therefore $O(\sqrt{rL})$. The expected number of
initial calls at or below the top block length is
$$
  O\big(\sqrt{rL/H_{k_*}}+r\log(2+L)\big)
                      =O_{\eta,B}(\sqrt{rL/H_{k_*}}),
$$
using $H_{k_*}\ll L^{4\lambda}$ and $4\lambda<\eta$.
These bounds start the recursion (14)–(15) of MULTISCALE
with $\sqrt L$ replaced by $\sqrt{rL}$ throughout, since
the estimates on high energy and losses have exactly this
additional factor. The grade differences and frequency
lifts determine the same endpoints without having to give
the intermediate history values separately.

At a final exit before J use the short width as before.
At J the late case uses the same $O_C(\sqrt L)$ expected
cost since the sum over histories gives the binomial grade.
In the early case $J=n$, all observed counts are known to
each channel so its continuation is a constant times the
sign of parity, and the periodic arc description applies.
The total exceptional arc mass is negligible by summing
with the per-channel bounds from §3. No code for those
counts is needed. The precision computation and failure
codes are the same as MULTISCALE §7, including when $J=0$
with no intervening segments. The resulting code, whose
decoder only needs L and the top-depth convention, proves
(1) and the common list by Markov's inequality.
