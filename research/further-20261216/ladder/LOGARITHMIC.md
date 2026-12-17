# A pointwise logarithmic limit at the critical incoming power

**Proposed written theorem.** We use the elementary record construction
of [PR 243, Ladder][l]. The limiting law below need not be assumed
absolutely continuous. In particular the vanishing assertion holds
almost everywhere even if that law is singular. The outstanding
question is which alternative occurs. Haar statements do not
exclude even one individual ordinary positive integer.

Let $m$ be probability Haar measure on $\mathbb Z_3$ and let $p>1/2$
solve $-p\log p-(1-p)\log(1-p)=p\log3$. Logs here are natural.
Let $F_e(x)=(3^e x+e)/2$, and on densities take
$$
 L f(y)=(1-p)f(2y)+3p\,1_{y\equiv2\bmod3} f((2y-1)/3).
$$
For a chronological word $w=e_1\ldots e_n$ write $P_w$ for the density
pushforward by $F_{e_n}\cdots F_{e_1}$, without bit probabilities.
Let $S_n=\sum_{i\le n}(e_i-p)$ under iid bits of parameter $p$,
$v=p(1-p)$ and $\sigma=\min\{n\ge1:S_n<0\}$. Put
$\mu=\mathbb E[-S_\sigma]>0$. The walk has no ties and crosses
both sides of zero almost surely as in Ladder §1.

Take iid stopped block maps $B_i$, each with the law of
$F_{e_\sigma}\cdots F_{e_1}$. Let $\lambda$ be the law of
$\lim_{j\to\infty}B_1\cdots B_j(0)$, the **first block outermost**,
but with the first draw inside each block innermost.
The limit exists since infinitely many blocks contain a one.
Let $h$ be the Haar density of the absolutely continuous part of
$\lambda$. Let $A_l$ average $P_w$ over length-$l$ words with
their probabilities, retaining only $S_i>0$ for $1\le i\le l$.
Set $A_0=I$ and
$$
                  H=\sum_{l\ge0} A_l h.
$$
By Ladder §§3–4 either $h=0$ almost everywhere or $\lambda=h\,dm$
and $h>0$ almost everywhere on the units. In either case $H$ is
finite almost everywhere, and $LH=H$.

**Conclusion.** For Haar-almost every y,
$$
 \boxed{\displaystyle
   \lim_{N\to\infty}\frac1{\log N}
           \sum_{n=0}^N\frac{L^n 1(y)}{\sqrt{1+n}}
       = \frac{\sqrt{v/(2\pi)}}{\mu}\, H(y).}                    \tag{1}
$$
Equivalently the logarithmic average of
$(1+N)^{-1/2}\sum_{n\le N}L^n1$ has twice the constant in (1).
In the absolutely continuous case the ordinary, unsmoothed Green
sums in particular diverge almost everywhere on the units. In the
singular case (1) allows divergence slower than this logarithmic test.

The proof uses two devices. We sample independent record blocks
and keep their **number of trits** as a separate clock. This
allows conditioning on an increasing sequence of trit partitions.
We then condition in a mixture with Haar measure so the
argument still works on the complement of a singular carrier.

## 1. A projection lemma

On a probability space let $\mathcal F_q$, $q\ge1$, be increasing
sigma-fields, and $a_q\ge0$. Set $X_i=\sum_{2^i\le q<2^{i+1}}a_q$
for $i\ge0$. Suppose for some $Z\in L^2$ and all $s<t$,
$$
             \left\|\sum_{s\le i<t}(X_i-Z)\right\|_2
                      \le C\sqrt{t-s}.                           \tag{2}
$$
Then almost surely
$$
 \frac1J\sum_{q<2^J,\ q\ge1}\mathbb E(a_q\mid\mathcal F_q)
              \longrightarrow \mathbb E(Z\mid\mathcal F_\infty),
        \qquad \mathcal F_\infty=\bigvee_q\mathcal F_q .          \tag{3}
$$

Indeed the projected sum in one block has $L^2$ norm at most
$2\|X_i\|_2$. Test against any $L^2$ function and use the martingale
maximal inequality on its conditional expectations, moving each
projection onto that function and using positivity of $a_q$.
Writing $P_i$ for conditional expectation at $q=2^i$, the projected
block minus $P_i X_i$ is therefore uniformly bounded in $L^2$.
It is measurable at $P_{i+1}$ and centered at $P_i$. Summing
these differences through J costs $O(\sqrt J)$ in $L^2$.

Write $Y_i=X_i-Z$. For a dyadic interval $[s,t)$ of i-indices
with midpoint u, separate the term
$$
                (P_u-P_s)\sum_{u\le i<t}Y_i .
$$
Bisecting recursively expresses $\sum_{i<J} P_i Y_i$ as
$P_0\sum_{i<J}Y_i$ and such terms for the successive subdivisions
of $[0,J)$, splitting into nearly equal halves for arbitrary J.
On each subdivision level the terms are orthogonal because the
intervals of projection indices are disjoint. By (2) their squared
norms sum to $O(J)$. This gives a bound
$O(\sqrt J\log(2+J))$ for the norm of the total error.
After division by J the squared bounds are summable along
$J=j^2$. The Cesàro averages of $P_i Z$ converge almost surely
by martingale convergence. Finally the projected partial sums of
the $a_q$ are nondecreasing, so the squares subsequence suffices.
This proves (3).

## 2. The weighted record count

Concatenate independent chronological blocks of the stopped walk.
Let $T_j$ be the total length through j blocks, $T_0=0$, and $R_j$
the total number of ones. These are exactly the successive strict
descending record times and their grades in a single iid walk.
For $J_n=\max\{j:T_j\le n\}$ and $D_n=\max_{i\le n}(-S_i)$,
$$
 \|J_n-D_n/\mu\|_2\ll (1+n)^{1/4},\qquad
 \|J_n\|_2\ll\sqrt{1+n}.                                       \tag{4}
$$
In fact the sum of the iid descent heights through $J_n+1$
is within one of $D_n$, and inclusion of the next height is decided
before drawing its block. Its expectation gives
$\mathbb E(J_n+1)\ll\sqrt{1+n}$ by the martingale maximal inequality.
The centered sum has second moment equal to this expectation times
the variance of a single descent height. This proves (4).

Set $w(t)=(1+t)^{-1/2}$ and $b_0=\sqrt{v/(2\pi)}/\mu$. We claim
for $1\le a<b$ integral,
$$
   \left\|\sum_{j:\ a\le T_j<b} w(T_j)-b_0\log(b/a)\right\|_2
                       \ll\sqrt{1+\log(b/a)}.                   \tag{5}
$$
Partial summation gives the sum of $(w(n)-w(n+1))J_n$ on
$[a,b)$ up to two boundary terms of bounded $L^2$ norm by (4).
Replacing $J_n$ by $D_n/\mu$ costs $O(1)$ in $L^2$.
For $m\le n$, subtract from $D_n$ the maximum for the suffix
after m, started at zero. This suffix maximum is independent of
$D_m$, and the difference has magnitude at most
$2\max_{i\le m}|S_i|$. Therefore
$|\operatorname{Cov}(D_m,D_n)|\ll m$. Summing with the two
weights $O(m^{-3/2}),O(n^{-3/2})$ gives the required variance bound.

For the mean, $\mathbb E D_n=\sqrt{2vn/\pi}+O(n^{1/4}+1)$.
Here is a direct justification to specify the rate. Embed the walk
$-S$ in a standard Brownian motion by successive exits from the
interval $(p-1,p)$ relative to the current position. The increments
have the required probabilities by stopped expectation. The exit
times are iid of mean v by the stopped square martingale, and have
finite variance by the geometric tail from testing at integer times.
Between exits the Brownian maximum differs from the sampled maximum
by at most one. If $U_n$ is the total exit time,
$\mathbb E|U_n-nv|\ll\sqrt n$. The $L^2$ norm of the maximum
displacement from the earlier of $U_n,nv$ to the later is
$O(n^{1/4})$ by the martingale maximal inequality and stopped
isometry. The expected continuous maximum through $nv$ is
$\sqrt{2nv/\pi}$ by reflection. This proves the mean assertion.
Now $w(n)-w(n+1)=\tfrac12 n^{-3/2}+O(n^{-5/2})$, giving (5).

One may use the **grade** instead of length in the range of (5).
Indeed at a lower cutoff $a$ all disagreements between $T_j\ge a$
and $R_j\ge a$ with $T_j\le 4a$ cost $O(1)$ in $L^2$ by (4).
At $T_j=n>4a$ the grade shortfall has probability $O(e^{-c n})$
even without the record test, by the binomial bound. Sum the
square roots of these probabilities. The identical comparison
at $b$ proves the claim.

## 3. Projection onto finite trits

Fix an integer $b\ge0$. Use $\pi$ for probabilities of individual
finite words and $|V|$ for length. Draw a finite chronological word
$V$ with partial sums strictly positive at every nonempty prefix,
and final score at most b. Include the empty word. Its law assigns
mass $\pi(V)/Z_b$ to each allowed word, where
$Z_b=\sum_l\|A_l^{[b]}1\|_1\ll 1+b$ as in Ladder §1. Use $l=|V|$
and $r$ its grade. This word will be the chronological suffix,
applied outermost.

We have $\mathbb E\log^2(1+l)<\infty$. Indeed after reversing the
bits, the allowed words of positive length are exactly the paths
ending at a new ascending record of height at most b. The first
ascending time has tail $O(t^{-1/2})$. To see this, on the event
of no ascent through t, the expectation of $(-S_t)_+$ multiplied
by the event indicator is at most one, by stopping the walk at
the first ascent or t. Both factors are decreasing in the
independent bits so are positively correlated (condition one
coordinate at a time, using the product of the two differences).
Also $\mathbb E(-S_t)_+=\tfrac12\mathbb E|S_t|\gg\sqrt t$
by the second and fourth moments. Thus the log of one plus a
single ascending time has finite fourth moment. For the j-th
ascending date the corresponding fourth moment grows at most
polynomially in j by summing the logs of the j durations. The
chance its height is at most b decays exponentially in j by
independence and strict positivity of the height increments.
Apply Cauchy–Schwarz and sum over j.

Independently sample the stopped blocks of §2. On a mixture
space, with probability $1/2$ use these data and set
$$
     I=1,\qquad Y=F_V B_1B_2\cdots(0)
$$
where $F_V$ denotes the composition for the chronological word V.
With probability $1/2$ take $I=0$ and Y Haar. Let $\mathcal F_q$
be generated by $Y\bmod 3^q$. On the first branch set
$$
     a_q=\sum_{j\ge0:\ R_j+r=q} w(T_j+l),\qquad q\ge1 ,
$$
and take $a_q=0$ on the other branch. Then (2) holds with
$Z=I b_0\log 2$.

Here are the shift details. Conditional on V, in replacing
$w(T_j+l)$ by $w(T_j)$ for $T_j\le l+1$, the cost in $L^2$ is
$O(1+\log(1+l))$ by (5) and the empty term. Beyond this, each
dyadic layer $d\le T_j<2d$ costs $O(l/d)$ by (4) and the derivative
of w. For either endpoint a of the grade interval consider
$R_j<a\le R_j+r$. If $a\le2(l+1)$, all the positive grades in
question cost $O(1+\log(1+l))$ by the grade version of (5).
Grade zero contributes a bounded $L^2$ norm since the number
of consecutive initial zero-only blocks has geometric tail.
For $a>2(l+1)$ the grades lie between $a/2$ and a and cost $O(1)$
by the same estimate. The square integrability just proved for
the log length suffices to integrate all these bounds.

On measures use $A_l^{[b]}$ for the same weighted pushforwards.
Write
$$
 \Lambda_b= Z_b^{-1}\sum_l A_l^{[b]}\lambda,\qquad
 d_b= Z_b^{-1}\sum_l A_l^{[b]} h,\qquad
 D_q(y)=3^q\Lambda_b(y+3^q\mathbb Z_3).
$$
Then $d_b$ is the density of the absolutely continuous part of
$\Lambda_b$, since each of the countably many affine maps preserves
both types. For $q\ge0$ let
$$
 V_q(y)=
 \sum_{\substack{W:\ \text{grade}(W)=q\\
    S_{|W|}-\min_{0\le i\le|W|}S_i\le b}}
           \pi(W)\,w(|W|)\,P_W1(y).
$$
The sum is over all finite lengths. For $q\ge1$ the exact identity
on each cell is
$$
       \mathbb E(a_q\mid\mathcal F_q)
         =\frac{V_q(Y)}{Z_b(1+D_q(Y))}.                         \tag{6}
$$
To verify this, split the chronological word at its unique minimum.
The initial part consists of j complete descending record blocks,
and the final part is a permitted V. For fixed j we can reverse
the order of the j iid blocks without changing their joint law,
total length or grade. With $R_j+r=q$, Y modulo $3^q$ is already
determined by these blocks and V. For the corresponding composition
$P_W1$ is exactly $3^q$ times the indicator of that trit cell.
Thus the numerator mass in the conditional expectation on the cell
is $3^{-q}V_q(y)/(2Z_b)$, while the cell mass in the mixture is
$3^{-q}(1+D_q(y))/2$. This proves (6).

By differentiation of measures on trit cells, $D_q\to d_b$ Haar
almost everywhere. The posterior probability of the first branch
at depth q is $D_q/(1+D_q)$, so
$\mathbb E(I\mid\mathcal F_\infty)=d_b(Y)/(1+d_b(Y))$ Haar almost
everywhere by martingale convergence. All almost sure conclusions
in the mixture depending only on Y also hold Haar almost everywhere.
Use (3) and (6), putting back $1+D_q$ in the sum by positivity
and convergence to a finite limit. Squeeze between consecutive
dyadic cutoffs, whose logs have ratio tending to one, to obtain
$$
       \frac1{\log M}\sum_{q\le M} V_q(y)
             \longrightarrow b_0 \sum_l A_l^{[b]}h(y)
                   \qquad(m\text{-a.e.}).                       \tag{7}
$$
The grade-zero contribution is bounded by the geometric series
for all-zero words.

## 4. Removing the two cutoffs

In (7) one can truncate by length $n\le N$ instead. This gives
at most the grade sum through N and at least the grade sum through
$\lfloor N/4\rfloor$ minus the terms of length $n>N$ there.
Even summing over all n the terms of grade at most $n/4$ have
finite total integral by an iid binomial tail. Thus the error
is bounded almost everywhere and both bounds give the same limit.

For a site y call a word legal if y is in the image of the word.
A chronological suffix of a legal word is legal. The score
$S_n-\min_i S_i$ is the largest suffix score, equivalently the
largest prefix score read in incoming order. For each word of
grade q,
$$
         3^{-q}=\pi(W)\exp(-c S_n),\qquad c=\log(3p/(1-p))>0 .
$$
Sum the Haar masses $3^{-q}$ over first crossings of b in incoming
order. Their Bernoulli probabilities sum to at most one, so the
exceptional Haar mass is at most $e^{-cb}$. Consequently almost
every y admits a finite integer b for which every legal word
passes the test. At the same y all terms removed from $\sum A_l h$
are zero, choosing pushforward densities supported on their image
cells. Apply the length version of (7) simultaneously for the
countably many b. This proves (1).

For the Green sum $R_N1=\sum_{n\le N}L^n1$, first observe that
$R_N1/\sqrt{1+N}=o(\log N)$ almost everywhere. The part through
$N^\alpha$ for $0<\alpha<1$ is $O(N^{(\alpha-1)/2}\log N)$ after
the square-root normalization, by (1). For the rest, after further
division by $\log N$, (1) gives limsup at most
$(1-\alpha)b_0H$. Send $\alpha$ up to one. Finally,
$$
 \sum_{j=n}^N(1+j)^{-3/2}
   =2(1+n)^{-1/2}-2(1+N)^{-1/2}+O((1+n)^{-3/2}).
$$
The errors times $L^n1$ sum to an integrable function. Interchanging
the finite sums proves
$\sum_{j\le N}(1+j)^{-3/2}R_j1/\log N\to 2 b_0 H$ almost everywhere.

[l]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/independent/LADDER.md
