# Distinct digit speeds on the same trajectory

**PROPOSED written results.** We prove a joining theorem for
the parity tape in [CIRCLE](CIRCLE.md) and apply it to
[BANDS](BANDS.md) for the positive shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. This uses the dependencies of
those notes and standard facts on probability spaces and entropy.
All entropies in this note use natural logs.

## 1. What one can test together

Use a **fixed** finite list of distinct integers $b_j\ge2$, with
no coprimality or multiplicative independence requirement. For
each j use a fixed dimension $d_j$ and real vector $\lambda_j$
satisfying BANDS (1) for its own base. Use a common number W
of readings and consider
$$
         \mu_x^{\rm joint}=\frac1W\sum_{r=1}^W
               \delta_{\left(b_j^{-r}\lambda_j x\bmod1\right)_j} .    \tag{1}
$$
Under the bounded ratio assumptions of BANDS, these empirical
laws converge in probability to **product Haar** for uniform
odd states. Under the general assumptions of BANDS §1 the
power saving for logarithmic windows in BANDS (3) holds with
poor rows now defined by (1), and with the variation condition
required for every j using its own $A_j,r_{0,j}$.

For example, one can align the lowest W digits in bases
$2,3,4,6,10$ on the same trajectory in $[S,CS]$ and test
arbitrary fixed words in the five numerals. Take
$N\ge S^\eta$ and $W\to\infty$ up to $(1-\delta)\log_{10} S$
with fixed $\eta,\delta>0$. On almost every odd row in the
asymptotic sense, the fraction of positions with all five
words approaches the product of the five fair frequencies.
Also allowed are several bands in each base, with pairwise
diverging offsets **within** each base, subject to BANDS (1).
The result concerns frequencies on growing bands. It cannot
separate parities at the actual units positions.

The proof uses one fact absent from the usual argument about
individual base entropies. For the circle process driven by this
tape, *any* positive entropy remaining after one conditions on
an invertible side system forces complete independence from it.
We prove this first.

## 2. Conditional rigidity

Let $(e_i,z_i)_{i\in\mathbb Z}$ be a process as in CIRCLE with
$2z_{i+1}=3^{e_i}z_i$ and base b. Allow also a variable Y in a
standard Borel space, on which S,F act by commuting invertible
maps. On the process they act by the time shift S and common
multiplication F by b fixing e. Assume the full law, including
Y, is invariant and jointly ergodic, and $\Pr(e_0=1)>0$.
Set $D=(e,Y)$ and write $P_n(z)$ for the partition into $b^n$
equal half-open cells. Suppose
$$
          h=\lim_{n\to\infty}n^{-1}H(P_n(z_0)\mid D)>0 .            \tag{2}
$$
Then conditionally on D, every finite interval of z has Haar
law on its allowed circle group, depending only on e.

### The entropy in (2)

Conditional laws over D need not be b-invariant. However,
since $F$ acts invertibly on D, the conditional law at $FD$
is the pushforward by multiplication by b of the law at D.
Define $g_l(D)$ to be the entropy of the first digit given
the next $l-1$ digits in the law at D. By the chain rule,
$$
 \frac1n H_{\mathbb P_D}(P_n(z_0))
                 =\frac1n\sum_{i=0}^{n-1}g_{n-i}(F^iD) .           \tag{3}
$$
The $g_l$ decrease to the conditional first-digit entropy given
all subsequent digits. Calling this limit g, the right side
differs in $L^1$ from the ergodic average of g by at most
$n^{-1}\sum_{l\le n}\|g_l-g\|_1=o(1)$. Thus (3) has an
F-invariant limit in $L^1$, with mean $\int g=h$.
In particular h equals the conditional entropy of $z_0$
given D and $b z_0$.

This limit is S-invariant too. By invertibility on D,
the entropy at $SD$ equals the entropy of $P_n(z_1)$ at D,
before dividing by n. By the circle relation, either cell
at time zero or one allows boundedly many cells at the other
date. Thus the two entropies differ by $O(1)$. Joint ergodicity
makes the limit of (3) constant h. In particular the entropy
rate is still h on conditioning on an odd date. The same
proof applies to a fixed finite interval containing zero,
parametrized by $\theta$ as in CIRCLE §5. Multiplication by
a fixed nonzero integer changes the digit entropy by $O(1)$,
so the limit in (3) for this parameter is again h. Even when
the interval is chosen from e with unbounded but almost surely
finite length, the same conclusion follows by truncation,
using the bound $\log b$ on the normalized entropies.
F preserves this choice, so the entropy of the **whole interval**
given D and its b-fold multiples is h, also on the odd-date law.

### Using the inverse probabilities

Use CIRCLE §§2–6 with D retained in each system. We give the
details of compatibility with the additional conditioning.

* In §4 the systems for $R=F$, $R=S^{-1}$ and $R=J$ retain Y.
  The induced shift J on odd dates transforms Y by the
  corresponding power of S, known from the gaps. In all three
  cases R acts invertibly on D, so no new branches occur.
  Every multiplier on differences is exactly as there. The
  arguments for active primes, including joint ergodicity on
  the induced probability and the one-sided factors, apply
  unchanged.
* If all three inverse entropies were zero, use the random
  interval in CIRCLE §5 from the n-th previous odd date to
  shortcut time n. Its inverse entropy conditional on D is h
  by (3). The entropy of $z_0$ given D and the b-fold data
  tends to zero by the interior assumption. The remaining
  end costs tend to zero by the same two chains as there,
  now keeping D throughout. Stationarity gives the same
  limits for the costs because the corresponding shifts
  act invertibly on D. This contradicts (2).
* Use the positive inverse entropy and the convolution and
  Fourier argument of CIRCLE §§2–4,6. For each system, $R^n$
  determines D and therefore the value of D after any of the
  averaging maps $U^t$. The weights may now be arbitrary
  bounded measurable functions of D times the odd indicator.
  Thus $z_0$ conditionally on D is Haar on odd dates.

In consequence $h=\log b$ by (3) on odd dates. For every
interval parameter $\theta$, $H(P_n(\theta)\mid D)=n\log b$
for every n. Indeed the conditional block entropies are
subadditive by invertibility on D and have rate $\log b$.
Their equality to the maximum makes the conditional parameter
uniform. This proves conditional rigidity.

## 3. Independence for distinct bases

Use a common tape e and scalar processes $z_i^{(j)}$ as in
CIRCLE with bases $b_1<\cdots<b_m$. Assume joint invariance
and ergodicity for S,F, with S the common time shift and F
multiplying each circle process by its own base and fixing e.
Assume positive odd mass and positive entropy for every
individual origin law in its own base. Then **given e** the
processes are mutually independent with the interval laws
in CIRCLE.

Prove this by induction on m. For $m=1$ it is CIRCLE.
Assume $m\ge2$, so every proper subfamily already has the
conclusion, since its law is a factor. Include the full past
history under F of all the data in a natural extension.
Explicitly, take a two-sided chain with the given snapshot
law, each next snapshot the F image of the previous. Finite
lists have consistent probabilities by invariance. The
extended S acts on every snapshot and F is the shift of
snapshots. The extension is jointly ergodic. Indeed an
invariant indicator is approximable in $L^1$ by functions of
a finite interval of snapshots. Composing each approximation
with a sufficient forward power of F makes it a function of
the present snapshot, with the same error. Thus the indicator
is measurable from the present and the assertion follows
from the original ergodicity.

Take Y to consist of the histories of coordinates $1,\dots,m-1$.
On $D=(e,Y)$ both actions are invertible. We work on the
factor consisting of D and the **present snapshot** of process m.
Let P be the first base-$b_m$ digit of $z_0^{(m)}$. We show
$$
       \lim_{n\to\infty} n^{-1} H(P^{[0,n)}\mid D)
                              \ge \log b_m-\log b_1 >0,            \tag{4}
$$
where superscripts mean successive observations under F.
In view of §2, (4) suffices for the induction.

Here is an elementary entropy comparison. Use increasing
finite partitions Q generating D. We may include the first
digits at the origin of all the other present processes.
To see that Q can be chosen with
$$
           H(Q^{[0,n)})\le n\sum_{j<m}\log b_j +O_Q(1),           \tag{5}
$$
read finite tape intervals and finitely many leading digits
of interval parameters of those processes at a finite list
of snapshots. These readings generate D. Include each tape
interval needed for the parameters. For a given Q and j use
one larger time interval and the earliest required snapshot.
The parameter of a subinterval is an integer multiple of the
larger parameter, by the formula in CIRCLE §5. At later
snapshots it is also multiplied by powers of $b_j$. Thus,
for fixed tape readings, partitioning the earliest parameter
by the boundaries of all required cells uses $O_Q(b_j^n)$
arcs. This follows by summing the geometric progression in
the snapshot index. Taking common refinements of finitely
many such Q preserves the bound.

By the induction hypothesis on processes $2,\ldots,m$,
$$
       H(P^{[0,n)},Q^{[0,n)})\ge n\sum_{j=2}^m\log b_j .
$$
Subtract (5). For any fixed k and n a multiple of k, chain
subadditivity and stationarity give
$$
  \frac{n}{k}H(P^{[0,k)}\mid Q)
     \ \ge\ H(P^{[0,n)}\mid Q^{[0,n)})
     \ \ge\ n(\log b_m-\log b_1)-O_Q(1).
$$
Let n tend to infinity, then refine Q to D by martingale
convergence. This proves (4). Consequently process m has
the conditional Haar laws given D, hence is independent of
all the others conditionally on e. The others are already
independent conditionally on e, completing the induction.

## 4. Applying the joining to the rows

For the window claim, suppose there are violations with
$\sigma\downarrow0$ and at least $N S^{-o(1)}$ distinct
launches as in BANDS §2. Use all the bases together in the
same limit, with the same uniform date in the window and
the same digit shift r. The resulting process has positive
odd mass and the joint invariances of §3. Each vector
coordinate obeys CIRCLE (1). Each single base has Haar
marginal on odd dates. Indeed if for one base the marginal
failed to be Haar, the proof of BANDS §§2–5 from that point
would contradict its sumset bound (4). This use requires
the variation bound only for that base.

Take the joint ergodic decomposition under S,F. For every
base, almost every component of positive odd mass still
has Haar vector law on odd dates. Indeed each such law is
invariant under multiplication by that base and Haar is
ergodic for this map, hence extreme. Consequently every
nonzero scalar integer projection within a base has positive
entropy on the full component, since its Haar part on odd
dates already makes a positive contribution.

Fix a nonconstant character of the torus in (1). Use its
integer vector in each base to project to one scalar process
and retain the bases with nonzero vector. Apply §3 on each
of the indicated components to these scalar processes.
The character has integral zero on odd dates. This holds
for all nonconstant characters, proving product Haar on odd
dates. As in BANDS §2 the limiting random row law is invariant
under the simultaneous multiplication F. Product Haar is
ergodic for F, for instance by Fourier expansion, so almost
every such row law on odd dates must itself be product Haar.
This contradicts the poor row condition. The bounded ratio
case follows by the same double count as in BANDS §1.

This argument needs a common digit shift under F and a
common time shift under S. For leading digits aligned in
different bases, changing the row changes the normalization
by different powers in different coordinates. The argument
above by itself does not give that version.
