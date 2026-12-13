# Every inner grade from every small seed

**PROPOSED written theorem.** Fix $0<\eta<1/2$, put
$V=\lfloor\exp(n^{1/2-\eta})\rfloor$, and use chronological
affine words in $F_e(x)=(3^e x+e)/2$. There is a common
part of the dyadic supports even when we take their
**intersection** over all integer seeds $|b|\le V$.
Moreover, at a typical sampled output all grades in the
interior of the range have a representation from **every**
one of these seeds, with a power saving on the uncertain
width at the two ends. We also compute the random height
of the trit spike of [CAPTURE](CAPTURE.md) at this output.

## 1. Results

Denote by $\mathcal U_n(b)$ the set of distinct outputs from
b of exact denominator $2^n$ after n arbitrary letters. Write
$\mathcal L_n=\{(q-n/2)/\sqrt n:q=0,\ldots,n\}$. For a sampled
output y put
$$
        C_b(y)=\{(Q(v)-n/2)/\sqrt n:
                         |v|=n,\ F_v(b)=y\}
$$
where Q counts ones. Use a fixed integer $|a|\le V$, possibly
varying with n, and a fair length-n word w. Take $y=F_w(a)$
and $L_n,R_n$ the minimum and maximum of $\bigcup_{|b|\le V}C_b(y)$.

There is a constant $\kappa=\kappa(\eta)>0$ such that
except on probability $O_\eta(n^{-\kappa})$,
$$
 \boxed{\displaystyle
   \mathcal L_n\cap[L_n+n^{-\kappa},R_n-n^{-\kappa}]
            \subset C_b(y)\subset [L_n,R_n]\quad (|b|\le V).}     \tag{1}
$$
The statement is simultaneous for signed integer b.
We have
$$
       (L_n,R_n,(Q(w)-n/2)/\sqrt n)
                        \ \Longrightarrow\ (L,R,U),              \tag{2}
$$
with $(L,R,U)$ from [POSTERIOR (3)](POSTERIOR.md).
In particular L and R are the ordered eigenvalues of a
scaled two by two Gaussian unitary ensemble and U conditional
on them is uniform between them. Both statements remain
true with the first bit specified. In (1) a short interval
can have empty interior after trimming. This has vanishing
probability by (2).

For every fixed interval I, including the whole line,
$$
 \boxed{\displaystyle
       \left|I\cap\bigcap_{|b|\le V}\mathcal U_n(b)\right|
          =\left|I\cap\bigcup_{|b|\le V}\mathcal U_n(b)\right|
                  +o(2^n/\sqrt n)
          =\left(\frac{\Pr(V_\infty\in I)}{\sqrt\pi}+o(1)\right)
                      \frac{2^n}{\sqrt n}.}                       \tag{3}
$$
Here $V_\infty$ is the real stationary endpoint denoted V
in POSTERIOR. The loss from $\mathcal U_n(0)$ on intersecting
is $O_\eta(2^n n^{-1/2-\kappa'})$ for some $\kappa'>0$.
The union comparison extends the common dyadic support
in [PR 232, DYADIC_CORES](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYADIC_CORES.md)
to signed starts. The power bound here concerns the loss
from seed zero on requiring every seed.

For the pointwise limits of [MAXIMUM (2)](MAXIMUM.md) put
$$
          S_p(y)=\lim_{k\to\infty}p^{-k}
                        \mu_p(y+3^k\mathbb Z_3),\quad
          B_p=1/(1-p),\qquad 0.49\le p<1.
$$
These can be evaluated simultaneously at the fair sample y.
With $\log 0=-\infty$, uniformly for any choice of p,
$$
       \frac{\log_{B_p} S_p(F_w(a))+n/2}{\sqrt n}
                        \ \Longrightarrow\ R.                    \tag{4}
$$
The sampling bits always remain fair. With the geometric walk
of P in CAPTURE instead, write $Y_k$ for the state after
k gaps from a, with $|a|\le\exp(k^{1/2-\eta})$. Then
$$
 \boxed{\displaystyle
       \frac{\log_{B_p} S_p(Y_k)+k}{\sqrt{2k}}
                        \ \Longrightarrow\ R+U .}                \tag{5}
$$
The profile in p enters through the base $B_p$ in these
logarithmic laws. They concern the limit at each sampled
address taken first, with the number of sampling steps
subsequently tending to infinity.

**Inputs.** We use the class count [CAPTURE (5)](CAPTURE.md)
from DYADIC_CORES, the rate for a tie without fusion in
[FUSION §4](../probe/FUSION.md), and the fixed-seed limit
argument in POSTERIOR §5, including its stated inputs.
The power saving in (3) uses the small-class estimate in
[PR 230, MAXWELL (7)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
For (4), (5) we use the classification of MAXIMUM.

## 2. Uniform displacement before the final comparison

Take Z Haar binary and arms
$$
       X_{b,d}=b+3^d Z,\qquad
       G_{b,d}(j)=d+Q_j(X_{b,d}),\qquad |b|\le V,\quad d\in\mathbb Z
$$
with $Q_j$ the shortcut grade through j steps. Use
$X_{a,0}=a+Z$ to generate w by its parities. An arm fused
(equal state and grade) with this center by n gives the
grade $Q(w)-d$ at the sampled output y, and these are all
representations by CAPTURE §2. Only $|d|\le n$ are needed.
At each date j let the classes be the equivalence classes
of the arms by their state and grade there. In any interval
of grades with h integer points the expected number of
classes is $O(h/\sqrt j)$ if $j\to\infty$ and $\log V=o(j)$,
by CAPTURE (5). This bound counts all d at once.

Choose $\alpha>0$ small enough that $\alpha<1/6$ and it is
less than the absolute exponent in FUSION (6). Write
$$
    j_0=\lceil n^{1/2-\eta/2}\rceil,\qquad
    t=\lfloor n^{1-\alpha/4}\rfloor .
$$
Uniformly over $|b|\le V,\ |d|\le n$, except on probability
smaller than any fixed inverse power of n,
$$
  |G_{b,d}(j)-d-j/2|\le j_0+C\sqrt j\log n
                             \qquad(j=t,n).                      \tag{6}
$$
To see this start at $j_0$, where the displacement is
deterministically at most $j_0$. Double the date until
the requested horizon, shortening the last increment as
necessary. At each start j all the relevant grades lie in
$[-n,2n]$. The expected number of classes to test is
$O(n/\sqrt j)$, and conditional on the prefix all arms in
one class have identical future grades. Each representative
has marginally fresh fair bits by the odd multiplier on
the common unread binary tail. Thus the probability of
any increment deviating from half its length by more
than $\sqrt j\log n$ is $O(n e^{-c\log^2 n})$ after
averaging the prefix bound. Sum the errors and add the
displacement bounds geometrically. In particular there is
no factor proportional to V in this estimate.

## 3. Uniform order to a power accuracy

By (6), every arm fused with the center by n satisfies
$|d|\le C_1\sqrt n\log n$. At date t all arms in this
index range have grades in
$$
                [t/2-C_2\sqrt n\log n,\ t/2+C_2\sqrt n\log n]
$$
with the same quality of error. The expected number of
classes there is $O(n^{\alpha/8}\log n)$. Except on
probability $O(n^{-\alpha/8}\log n)$ this number is
at most $n^{\alpha/4}$. Moreover all relevant real prefix
outputs $F_v(b)$ have magnitude at most $\exp(\sqrt n)$
except with superpolynomially small probability. Each
has bounded absolute square-root moment by the fair
intercept recursion and
$((1+\sqrt3)/(2\sqrt2))^t\sqrt V=o(1)$, so here we may
even sum the Markov bound over all seeds and indices.

Use these **prefix** bounds at t before imposing any
conditions on later increments. Every ordered pair of
representatives has conditional states $X',3^h X'+c$,
$X'$ fresh Haar, h the grade gap and c an ordinary
integer with $|c|/3^h\le2\exp(\sqrt n)$ by the affine
identity [POSTERIOR (6)](POSTERIOR.md). By FUSION §4 the
chance of a tie but no fusion in the remaining $n-t$ steps
is $O(n^{-\alpha})$, including a tie at the cut. Thus
except on additional probability $O(n^{-\alpha/2})$,
every pair among these classes is weakly ordered at n
according to its order at t, and equal final grades
imply fusion. Here one uses only that a crossing must
first pass through equality.

In particular the final order agrees weakly with the
order of the original d's whenever they are separated
by more than
$$
                  2j_0+2C\sqrt t\log n.
$$
Choose $\kappa$ small enough that this is less than
$\tfrac12 n^{1/2-\kappa}$ and the accumulated failure
probability is $O(n^{-\kappa})$. For example any
$0<\kappa<\min(\eta/2,\alpha/8)$ suffices. Between the
minimum and maximum d of the arms fused with the center,
all indices separated from both extremes by at least
$n^{1/2-\kappa}$ have final grades squeezed to the
center grade for **every** seed. Hence all these arms
fuse. This proves (1).

For (2) first take the sampled seed a alone in the
posterior theorem for deterministic subexponential seeds.
The proof in POSTERIOR §§2, 4, 5 also applies to signed a
and zero. The offset bound after the first bit is
$2|a|+1$ instead of $2a+1$, with no other change for
the grade measure. The mass of that measure differs from
$R_n-L_n$ by $O(n^{-\kappa}+n^{-1/2})$ on the event (1).
These lengths are therefore tight, as are the endpoints
since the interval contains the sampled grade. Also the
measure differs by $o_{\Pr}(1)$ on bounded Lipschitz
tests from Lebesgue measure on $[L_n,R_n]$ by (1)
and ordinary Riemann sums. Every subsequential limit has
length strictly positive almost surely by the Maxwell
limit, so the limiting measure uniquely specifies both
endpoints. This proves (2) jointly with the sampled grade.
The probability estimates persist with either first bit
specified, and POSTERIOR supplies the same joint limit
under that conditioning.
## 4. Passing from words to distinct outputs

The union in (3) has the asserted upper bound by the
signed support estimate in CAPTURE §3, retaining the
interval I in DYADIC_CORES (3), (6) there. The matching
asymptotic for seed zero is DYADIC_CORES (1).
Take this seed and impose the first letter one for
exact denominator. Write D for the number of representing
words from zero at the sampled output. Under unrestricted
fair bits the event $D<r$ has probability $O((r/\sqrt n)^2)$
for $1\le r\le\sqrt n$ by MAXWELL (7) with exponent two.
Indeed the physical input $(0,0)$ there has all alternate
inputs $(0,0)$, so this is exactly its class. Applying
the bound before imposing the first-bit condition costs
at most a factor two. Also $\mathbb E(\sqrt n/D)^{3/2}=O(1)$
by this same estimate.

If any seed misses the output, (1) must fail or
$D\le 3n^{1/2-\kappa}$ for all sufficiently large n.
In fact a larger D forces the interval after trimming
to have a lattice point. The probability of a miss
is $O(n^{-\kappa})$. Weight by $\sqrt n/D$ as in
POSTERIOR (11) and use Hölder to obtain the claimed
power saving with $\kappa'=\kappa/3$. This proves (3).

## 5. Reading the trit heights

On the event of a representation from $-1$ define
$Q_*=\max\{Q(v):|v|=n,\ F_v(-1)=y\}$. This event has
probability tending to one by (1), (2). By removing or
adding initial ones at $-1$ as in CAPTURE §2, MAXIMUM (2)
gives
$$
            S_p(y)=C(1-p)
                \sum_{\substack{|v|=n\\F_v(-1)=y}}
                                (1-p)^{n-Q(v)}
$$
where C denotes the function of that note,
$1\le C(1-p)<1.6$. There is at most one word per grade,
so, uniformly in the stated p range,
$$
                   \log_{B_p}S_p(y)=-n+Q_*+O(1) .                \tag{7}
$$
Indeed the sum divided by its largest term is between
one and $1/p$. By (1), (2),
$(Q_*-n/2)/\sqrt n=R_n+o_{\Pr}(1)$ when given an
arbitrary finite scaled value on the event of no
representation. This proves (4).

For (5) use a single fair binary tape conditioned on
the first bit one and stop at date $S_k'$ just before
the $(k+1)$-st one. As in CAPTURE §7 the first k gaps
then realize $Y_k$. Write $q_j$ for the actual count
through date j. At each j with a representation from
$-1$ define $D_j=Q_{*,j}-q_j$ with $Q_{*,j}$ its
largest representing grade. These differences are
nondecreasing since appending the same further letters
preserves the difference. Use $-\infty$ before the
first representation.

Set $n=2k$. With probability tending to one
$|S_k'-n|\le n^{3/4}$ by the gap variance. At the two
deterministic ends $j_\pm=n\pm\lceil n^{3/4}\rceil$ and at
n the variables $D_j/\sqrt n$ have the same limiting
law $R-U$ by (1), (2), and (7)'s grade interpretation.
The size assumption on a holds at all three horizons.
Thus $D_{S_k'}/\sqrt n-D_n/\sqrt n=o_{\Pr}(1)$ by
monotonicity and equality of the two limiting laws.
The centered count increments on either side of n
over this window have maximum absolute value
$o_{\Pr}(\sqrt n)$ by the fair maximal inequality.
Using $q_{S_k'}=k$ gives
$$
              \frac{n-S_k'}{\sqrt n}
                     =2\frac{q_n-n/2}{\sqrt n}+o_{\Pr}(1).
$$
Inserting (7) with the random time yields
$$
         \frac{\log_{B_p}S_p(Y_k)+k}{\sqrt n}
           =\frac{n-S_k'}{\sqrt n}
                           +\frac{D_{S_k'}}{\sqrt n}+o_{\Pr}(1)
                        \ \Longrightarrow\ 2U+(R-U).
$$
All expressions requiring finite $D_j$ may be restricted
to the event of a representation already at $j_-$, whose
probability tends to one. This proves (5).
## 6. A sharp threshold for representing the sampled grade

There is a converse concerning the grade of the **sampled**
word itself. Take any sequence $V=V_n\ge1$ and any sampled
integer seed $|a|\le V$. Then uniformly in a,
$$
  \boxed{\displaystyle
     \Pr\left(\frac{Q(w)-n/2}{\sqrt n}\in
                      \bigcap_{|b|\le V} C_b(F_w(a))\right)\to1
           \quad\Longleftrightarrow\quad
                     \log V=o(\sqrt n).}                         \tag{8}
$$
This is an assertion about all seeds using the **same**
grade, and gives no converse for an intersection where
each seed can choose its grade freely.

For sufficiency the estimates above extend to
$\log V=o(\sqrt n)$ without a prescribed power saving.
Indeed choose $j_0=o(\sqrt n)$ with $j_0\to\infty$ and
$\log V=o(j_0)$ in §2. The displacement in §3 at t is
then $o(\sqrt n)$, enough for (1) with a deterministic
$o(1)$ trimmed width. The prefix output cutoff
$\exp(\sqrt n)$ still covers the union over seeds.
This yields (2) exactly as before. Since U is almost
surely strictly between L and R the desired probability
tends to one. The asymptotic (3) likewise extends to this
range by the same reciprocal estimate, with an $o(1)$
relative-scale loss from seed zero.

For necessity choose any $r\le n-1$ with $2^r\le V$.
Conditional on the low r binary digits of Z, take
$b\in\{1,\ldots,2^r\}$ with $Z+b\equiv0\bmod 2^r$.
Both b and $b-1$ must represent the sampled grade.
By the encoding in §2 these two arms of initial grade
zero must then fuse with each other by n. Their starts
are $2^r X$ and $2^r X-1$ with X fresh Haar. Their
first r bits are respectively all zero and all one,
so their states and grades at that date are exactly
$$
                   (X,0),\qquad(3^r X-1,r).
$$
For $r=\lfloor c\sqrt n\rfloor$ with any fixed $c>0$,
the chance of this necessary fusion tends to
$\operatorname{erfc}(c)<1$ by FUSION §4 and the
reflection formula. This bounds the left probability
in (8) on every subsequence allowing the chosen r.
It proves necessity, and shows the probability tends
to zero if $\log V/\sqrt n\to\infty$, by taking c
arbitrarily large.
