# Reading many bits of the common base before predicting its powers

**Explore · PROPOSED · source-qualified.** We use
[Vector powers](VectorPowers.md) and its inputs.
The point here is the information available to an observer.
We condition on **adaptively chosen bits anywhere in the base**
while allowing the observer to know the rule and use arbitrary
computation. We leave out exponent one in this version.

## 1. Result

Use $X,n,D,V,U,J_a,t_a,N_a$ of Vector powers, and the
observations of (V7) at powers $2\le a\le D$. In addition
observe a finite label $R(V)$ on the original integral base.
Let $\mathcal A$ be the partition of $[X,2X)$ in integers
into the possible answers. Use the cyclic Fourier transform on
the X possible starts with normalized coefficients. Suppose
$$
        \sum_{A\in\mathcal A}\|\widehat{\mathbf1_A}\|_1
                             \le 2^{n^{.9976}} .                  \tag{R7}
$$
Then (V7) holds **jointly** with this extra observation,
with the same $O(n^{-.0001})$ error. On the Y side return
$R(\lfloor U\rfloor)$. Thus for a fixed finite label of each
power as in Vector powers, the labels can be coupled with iid
ordinary draws which are **independent of the observer's whole
transcript**. The mismatch probability is $o(1)$ uniformly
in the coordinate and the observer. This assertion includes
the finite success deadlines used in Long powers.

In particular the observer may make up to
$\lfloor n^{.9975}\rfloor$ adaptive queries to individual
binary digits of V, with no restriction on the positions.
One bit event in a period $2^j$ is an interval condition
of Fourier cost $O(1+j)$ on that period. Restricting to
$[X,2X)$ costs another $O(1+n)$ by geometric summation
on each character, and all higher bits beyond $n+2$ are
constant. Multiply the costs along each transcript and sum
over at most $2^{\lfloor n^{.9975}\rfloor}$ transcripts
to obtain (R7). Independent private randomness can be
fixed throughout and averaged at the end.

## 2. Character comparison including any linear twist

For a real frequency $\alpha$ and arbitrary real $\beta_a$
on $2\le a\le D$ we claim
$$
  |\mathbb E e(\alpha V+\beta\cdot W)
     -\mathbb E e(\alpha\lfloor U\rfloor+\beta\cdot Y)|
                                \le 2^{-n^{.9978}} .              \tag{R8}
$$
First replace Y by
$Y'_a=\lfloor V^a(1+J_a)\rfloor$, keeping $V=\lfloor U\rfloor$.
Given U this costs $O(D^2 X^{-1+\epsilon})$ in sum norm.
Indeed each real coordinate before rounding is uniform on an
interval whose two ends move by at most $O(a V^{a-1})$,
with length at least $V^a X^{-\epsilon}$. Use conditional
independence.

The proof of (M5) in [Moving powers §3](MovingPowers.md)
now compares W to $Y'$ with the same shifts and small-phase
costs as in Long powers. One sums a shift or a jitter
conditionally on V in the large-coefficient case. The small
$T_0$ case uses the same V on both sides. It remains to
justify cancellation for the intermediate case of [Moments
(V3)](Moments.md) with an extra linear phase. Here
$$
  P(v)=\sum_{a=2}^D b_a v^a,\quad
  T=\max X^a|b_a|\ge X^{\epsilon/4},\quad
  |b_a|\le 2X^{-\epsilon/2},
$$
allowing fixed jitters in $b_a$. We use T ignoring the
linear phase. The proof of (V3) applies unchanged to
$P(v)+\alpha v$ when the selected derivative order j is
at least two. The same occupation count works even at
$j=2$ since the coordinate tested then changes only by
a constant. The factor two in the coefficient bound still
leaves a maximizing degree at least j.

When $j=1$, $T\le X^{1-\theta}$ with
$\theta=\epsilon/16$, so $|P'|=o(1)$ uniformly on
$[X,2X]$. Reduce $\alpha$ to $[-1/2,1/2]$. The polynomial
$$
                   X(P'(Xw)+\alpha)/T
$$
has a **nonconstant** coefficient of absolute value at least
one. The lower-bound interpolation step in (M4) still gives
absolute value at least $X^{-\theta/16}$ outside $O(D)$
intervals of total length at most $X^{-\theta/(32D)}$
on $[1,2]$. This step requires no upper bound on the
constant coefficient. Hence the distance of $P'+\alpha$
to the integers is at least $TX^{-1-\theta/16}$
there, using also $|P'+\alpha|\le 2/3$ for large X.
Split at zeros of the second derivative and half-integer
crossings. The first-derivative estimate of Moving powers
applies after subtracting an integer from the derivative
on each piece. All losses satisfy the conclusion of (V3).
This proves (R8), including the negligible rounding costs.
If the power 1 had been allowed in this argument the extra
linear phase could cancel the only large coefficient.

## 3. Joint transfer and coupling

In the proof of (V7) use all the same moment and truncation
estimates on the **unweighted** laws, for the powers
$2,\ldots,D$. No conditional estimate is needed on a
possibly very small answer class. For a test bounded by
one depending also on the answer, the ordered replacements
of grouped block products have the same error by absolute
values. Only when comparing polynomial expectations on W
and Y split the test by answer and expand its indicators.
Use (R8). The sum of the Fourier costs of these terms is
at most
$$
           2^{n^{.9976}}\exp(O(n^{.9966}))
$$
on a given prescribed sequence, including the answer-dependent
terminal table. This is absorbed by (R8) even after summing
over sequences. All the estimates on true powers relative
to W preserve V itself. This proves the joint claim.

The maximal coupling used to pass from true powers to Y
can preserve R exactly, since its marginal law is already
identical. Take such a coupling separately on each answer.
Attach the conditional Y-to-iid coupling of Moving powers
§5. Given U, the new iid word has a fixed product law,
independent of U and hence of the answer. Its average
mismatch bound applies because U still has the original
uniform real marginal. This proves §1.

## 4. Conditional information and prediction

Let $I_X\subseteq\{2,\ldots,D\}$ be any predetermined
nonempty list of distinct exponents, $L=|I_X|$. Write B
for the corresponding label word on true powers and p
for the ordinary alphabet law. In bits,
$$
   H(B\mid R)=L H(p)+o(L),\qquad
   \mathcal D(\mathcal L(R,B)\ \|\ \mathcal L(R)\otimes p^L)
                         =o(L)                                  \tag{R9}
$$
where the second assertion uses a finite alphabet with
strictly positive p on each letter, and $\mathcal D$ is
relative entropy. Indeed the difference of the two conditional
entropies in the coupling costs at most
$L(h_2(\delta_X)+\delta_X\log_2|\mathcal B|)$, where
$\mathcal B$ is the alphabet, $h_2$ binary entropy and
$\delta_X=o(1)$ an upper bound for each mismatch. Encode
the mismatch positions by their indicators and give the
correct symbols there. Either direction works. The expected
sum of $-\log_2 p$ on the actual letters differs from
$LH(p)$ by $o(L)$, proving the second assertion.

For the binary success labels, take $L\to\infty$.
Even **after** the transcript the observer may receive
an arbitrary further message of $o(L)$ bits depending
on the entire base and the answers to all the convergence
questions. For any fixed $\eta>0$ the probability of
correctly predicting a fraction above
$\max(d_1,1-d_1)+\eta$ of this list still tends to zero.

In fact conditional on the transcript there are at most
$2^{o(L)}$ possible prediction words. By Hoeffding's bound,
the probability that any beats this threshold by using
$\eta/2$ instead of $\eta$ on the iid word is at most
$2^{o(L)} e^{-\eta^2 L/2}$. The fraction of mismatches
in the coupling exceeds $\eta/2$ with vanishing probability.
One may likewise choose any fixed positive fraction of the
list to predict using the transcript and message, applying
the same argument on each chosen subset. Neither claim
permits selecting just a single exponent out of a growing
list by inspecting the transcript.

For any **one predetermined** moving $2\le a\le D$, the
success probability of predicting whether $V^a$ reaches one
is at most $\max(d_1,1-d_1)+o(1)$ using the transcript alone,
by the same coupling directly. This holds also for the
finite cutoff $\lfloor5a\log_2(4X)\rfloor$ by (V7) and
Moving powers §6. In particular with the query budget above,
the existence of vanishing prediction error for the deadline
at **just the square** along an unbounded sequence of X is
equivalent to Collatz. Necessity uses the constant success
answer under convergence. For sufficiency, an actual
counterexample would force $0<d_1<1$ by [Components](Components.md),
leaving strictly positive error for every transcript-based
predictor.

We obtain no such predictor. The budget is sublinear in
the base length, and the claim is about information from
input bits, with no running-time restriction. It gives
no lower bound of this sort for an algorithm which reads
the entire base.
