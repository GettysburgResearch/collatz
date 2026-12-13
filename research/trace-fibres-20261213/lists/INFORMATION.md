# The information in a real correction tracks a running maximum

**PROPOSED written theorem.** Use the critical law $P_\infty$
of [BALLOT](BALLOT.md), [DENSITY](DENSITY.md) and the ladder
coupling in [LADDERS](LADDERS.md). Use binary logarithms. Let
X be the corresponding binary integer and R its real inverse
correction. Put $X_n=X\bmod 2^n$. In the formula below probabilities
given R are regular conditional probabilities, evaluated at
the realized value of $X_n$. By the parity bijection this is
also the observed n-letter word.

Define the information density and its mean by
$$
       I_n=\log\frac{P_\infty(X_n\mid R)}{P_\infty(X_n)},\qquad
       \mathcal I_n=\mathbb E I_n .
$$
The full real number R is observed without rounding.
For $s_n=\gamma Q_n-n$ we have
$$
 \boxed{\displaystyle
       I_n=\inf_{j\ge n}s_j+O((\log(2+n))^{11})
         =\max_{0\le j\le n} Z_j+O((\log(2+n))^{11}) .}          \tag{1}
$$
Here $Z_j$ is the coupled centered iid walk in LADDERS (2),
with increments $\gamma-1,-1$ and variance $\gamma-1$.
Both errors hold almost surely with a random constant and
in every fixed finite probability norm with a deterministic
constant. Consequently
$$
 \boxed{\displaystyle
          \mathcal I_n\sim\sqrt{2(\gamma-1)n/\pi},\qquad
          I_n/\sqrt n\ \Rightarrow\ \sqrt{\gamma-1}\,|G|}          \tag{2}
$$
for a standard normal G. The entire rescaled process converges
to the running maximum of Brownian motion with this variance,
on compact time intervals after linear interpolation.

## 1. Controlling the density at a sampled value

In the notation of LADDERS let $R_z$ have law $f_z$, obtained
by starting the conditioned walk at height z. Let v be the
initial word through the future minimum and D its depth relative
to z. Thus
$$
             R_z=R(v)+2^D R',\qquad 0\le D\le z,
$$
where $R'$ has law f independently of v. We prove
$$
      \Pr(|\log f_z(R_z)+D|>A)
              \ll (1+z)^2\exp(-c A^{1/10})\qquad(A\ge 2).         \tag{3}
$$

First any Lebesgue set E of length at most $2^{-A}$ has
f-mass $O(\exp(-c A^{1/10}))$, by smoothing at $m=A/2$
in DENSITY (1) and using
$\|f*\psi_m\|_\infty\le2^m\|\psi\|_\infty$. Given v, the
set on which $f_z(R_z)>2^{A-D}$ has Lebesgue length at most
$2^{D-A}$ in the $R_z$ coordinate, hence at most $2^{-A}$
in $R'$. This handles the upper tail, even though the
total density includes all other v.

For the lower tail we have
$$
          \Pr(|v|>t)\ll (1+z)^2/\sqrt t,\qquad t\ge1 .
$$
Indeed sum the unrestricted downward record probabilities
at dates beyond t, over depths at most z. At date j those
atoms equal $U_j^-(D/\gamma)$ in BALLOT by reversal, and
are at most $O((1+D)(j+1)^{-3/2})$ by its §3 applied to
the reflected walk. Sum over the $O(1+z)$ possible endpoints
at each date, and use $h(z)\ge1$. Since $R'$ has an exponential
tail and $R(v)\le |v|2^D$, except with probability
$O((1+z)^2 2^{-A/4})$ one has
$R_z\le 2^{D+A/2+1}$. Partition D into bins $k\le D<k+1$.
For each bin the event $f_z(R_z)<2^{-A-D}$ in this range
is contained in a set of length $2^{k+A/2+2}$ on which the
density is less than $2^{-A-k}$. Its probability is at most
$2^{2-A/2}$. Sum over $O(1+z)$ bins to get (3).

## 2. Conditioning on the input prefix

Given the n-letter prefix w, write $z=s_n$. The remaining
walk has the law from height z, so
$R=R(w)+2^{-z}R_z$. Consequently Bayes' identity gives
$$
            I_n=s_n+\log f_{s_n}(R_{s_n})-\log f(R).
$$
The depth D of this suffix is exactly
$s_n-\inf_{j\ge n}s_j$. Use (3) twice with $0\le s_n\le n$
and with start zero. The tails beyond
$(\log(2+n))^{11}$ are summable, and integrating the same
tail bound gives the stated moment estimates. This proves
(1) by LADDERS (2).

The functional central limit theorem for the iid walk and
continuity of the maximum give the process conclusion, since
the maximum error in (1) through n divided by $\sqrt n$
tends to zero almost surely. At time one the reflection
principle gives the absolute Gaussian law. Uniform integrability
for the mean follows by the second moment maximal inequality
for the walk and the norm bound in (1).

## 3. The dimension of the binary conditional law

The n-bit prefix has probability
$$
      p^{Q_n}(1-p)^{n-Q_n}h(s_n)
$$
by BALLOT. Its negative log divided by n tends almost surely
to $H(p)$: the iid exponential deviation bounds transfer with
the at-most-linear factor h, and $1\le h(s_n)\ll1+n$.
Since $I_n/n\to0$ almost surely, the same information rate
holds after conditioning on the exact real R. Thus for Lebesgue
almost every $r>1$, the conditional binary measure given $R=r$
is exact dimensional with dimension $H(p)$ in the binary metric.
Indeed the balls are precisely the prefix cylinders, and the
almost sure assertion passes to conditional laws by integration
and LADDERS §2. This statement gives no such law at a prescribed
exceptional r or at a prescribed integer X.
