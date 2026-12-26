# Predicting a correction digit with the entire preceding word

**Explore · PROPOSED, conditional on the two estimates in [Terminal §2](Terminal.md).**
Use the positive shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod 2$.
Consider a bounded observation Z of ordinary positive integers
satisfying
$$
             Z(Tx)-Z(x)=\log(1+e/(3x)) \qquad(x>B).             \tag{1}
$$
We can restrict to any set invariant above B, asking for (1) just
on this set. A basic example on the set of starts hitting m is
the negative sum of the logarithmic corrections before the first
hit, with $B=m$. We allow the other examples in Terminal §6.

A digit window can look uniform taken alone and be determined by
earlier digits. Here we retain **all preceding digits**, even the
immediately preceding digit, and also allow an observer to see
the landing site at a growing cutoff. The number of unseen bits
needed above the cutoff is governed by a ratio of scales.

## 1. A uniform conditional estimate

Use the setting and weak limit of Terminal §1, with $0\le u\le1$.
The support condition means that (1) holds on $\{u>0\}$ and
$u(Tx)=u(x)$ for $x>B$. Let C be any finite-valued label with
$C(Tx)=C(x)$ there. Its alphabet can grow without a size restriction
as parameters vary. For instance one can give the observer the first
state at most B, with a separate symbol for failure to arrive.
Put $z=g(Z)$ for any g allowed in that note, and let $\lambda$
be the limiting measure of $(C,z)$ under ordinary natural sampling
weighted by u. It exists by applying Terminal §4 to each label.
When parameters vary, this natural limit always comes first.
Use a fixed compact range for Z and fixed g throughout.

With $V>B\ge1$ set
$$
       N=\log_2(V/B),\qquad P=\lfloor Vz\rfloor,\qquad
       Q=\lfloor 2^s\{Vz\}\rfloor,\qquad s\ge1\text{ integral}.
$$
For any $\epsilon>0$ we propose, for $N\ge2$,
$$
 \boxed{\displaystyle
 \left\|\lambda_{C,P,Q}-\lambda_{C,P}\otimes U_{2^s}\right\|_1
     \ll_\epsilon \sqrt{s/N}+N^{-1/2+\epsilon} .}              \tag{2}
$$
Here subscripts denote images, $U_b$ is uniform on the b symbols
starting at zero and the norm sums absolute values. Thus for
$s=o(N)$ the **average** conditional law tends to uniform in
total variation, without a gap between the observed and tested
digits. For a subprobability this average is weighted by the
original masses. Individual rare labels need not satisfy a
relative estimate. No fixed power separation $B\le V^{1-\eta}$
is required.

## 2. Proof

It suffices to consider large N, $s\le N/10$ and $0<\epsilon<1/4$.
Choose an integer $D=\lceil N^\epsilon\rceil$. We first give a test
estimate with
$$
       Y=V2^{s+3D},\qquad H=2^{s+4D},\qquad k=\lfloor N/2\rfloor.
$$
For each label a let $h_a$ on the real line have modulus at most
two, Lipschitz constant $O(V2^{s+D})$, and satisfy
$$
       \left|\int_I h_a(t)\,dt\right|
                  \ll 1/V+\delta |I|                           \tag{3}
$$
on all bounded intervals I. We claim
$$
 \left|\int h_a(z)\,d\lambda(a,z)\right|
   \ll_A \sqrt{(s+D)/N}+2^{-D}+D^{-A}+\delta .                 \tag{4}
$$
The integration here includes a. Indeed $F(x)=u(x)h_{C(x)}(g(Z(x)))$
has step error $O(V2^{s+D}/x)$ for $x>B$, even if different
labels use entirely different functions. In Terminal §4, formula
(6), use this one F divided by two with the flux evaluated at
$\log_2 Y$. Its margin above the required scale is at least D
for large N. Thus we need only bound sums of F on arbitrary
subintervals of $[Y/2,2Y]$, divided by Y.

Replace the sum by the average of its shifts $0\le j<H$,
at cost $O(H/Y)$. For each such j, by the pair estimate in
Terminal §2 all but $O(Y\sqrt{(s+D)/N})$ launches agree with
their translate after k shortcuts in both state and odd count.
Here $2^k$ fits in the sampling scale and $Y/2^{k+1}>B$.
Both labels and weights then agree, and for nonzero weight
$$
      g(Z(x+j))=g(Z(x))+g'(Z(x))j/x+O((H/Y)^2)
$$
by the exact logarithm identity of Terminal (7).
Inserting this linearized argument even on failures costs
$O(\sqrt{(s+D)/N}+2^{s+3D}/V)$ in the average.

At fixed x the linear progression has step of magnitude
comparable to $1/Y$ and traverses length comparable to $H/Y$.
Replacing its average by the interval average costs $O(2^{-2D})$
by the Lipschitz bound. The latter average is $O(2^{-D}+\delta)$
by (3). The two ratios $H/Y$ and $2^{s+3D}/V$ are exponentially
small in N. Partial summation in the flux proves (4). All
constants are uniform in the selection of the family of tests.

To deduce (2), start with any real table $b(a,p,q)$ bounded by
one in absolute value. On each coarse interval $[p/V,(p+1)/V)$
put
$$
 h_a^0(z)= b(a,p,Q(z))-2^{-s}\sum_{q=0}^{2^s-1}b(a,p,q).
$$
Its integral over every complete coarse interval is zero.
Average it over a symmetric interval of radius
$r=1/(V2^{s+D})$ to obtain $h_a$. Inequality (3) holds with
$\delta=0$ because only the two incomplete intervals contribute,
also after each translation. The functions meet the Lipschitz
bound. The original and averaged values can differ only within
r of a fine cut in $(V2^s)^{-1}\mathbb Z$. Majorize this event
by a function equal to one there, tapering linearly to zero at
distance $2r$. This function satisfies (3) with
$\delta=O(2^{-D})$ by periodicity, and obeys the same Lipschitz
bound. Applying (4) twice and choosing A sufficiently large proves
(2) by duality. This treatment includes possible mass on the cuts.

## 3. Information and local dimension

Let $\lambda$ have mass p. If $p>0$, take Shannon entropy in bits
under the normalized law. Uniformly for $V_0\ge B$ and integers
$n\ge1$,
$$
 p\left[n-H\!\left(\lfloor 2^n\{V_0z\}\rfloor
              \,\middle|\, C,\lfloor V_0 z\rfloor\right)\right]
                   \ll_\epsilon n^{1/2+\epsilon}.               \tag{5}
$$
Indeed apply (2) with $s=1$ at $V=2^j V_0$, for $2\le j<n$.
The observed integer contains exactly the earlier information,
including the integer part. For a Bernoulli parameter a the
deficit $1-H_2(a)$ is bounded by $|2a-1|$ by concavity.
Sum using the chain rule and bound the first two deficits by one.

For a fixed positive-mass law, discard C and put $V_0=B$.
Let $\mathcal D_j$ be the real grid of width $1/(2^j B)$,
and $\sigma$ the normalized z marginal. The information in the
occupied cell satisfies, almost surely, for every $\epsilon>0$,
$$
       -\log_2\sigma(\mathcal D_j(z))=j+O_{z,\epsilon}(j^{1/2+\epsilon}).
                                                                    \tag{6}
$$
For detail, the nonnegative random variable
$L_j=(\log_2(2^j\sigma(\mathcal D_j(z))))_+$ is a submartingale
for the grid filtration. Before taking the positive part the
conditional mean increment is the nonnegative binary entropy
deficit. The negative part has bounded expectation, since there
are $O_B(2^j)$ occupied cells in the compact range, so its tail
above t is $O_B(2^{-t})$. Thus (5) gives
$\mathbb E L_j\ll j^{1/2+\epsilon/2}$ for this fixed law.
The submartingale maximal inequality up to $2^l$ at level
$2^{l(1/2+\epsilon)}$, followed by Borel–Cantelli, bounds the
positive part as claimed. The negative tail bound and
Borel–Cantelli finish (6).

The same estimate holds for the ball centered at z of radius
$1/(2^j B)$. Except on a set of measure $O(j^{-2})$ neither
neighbor cell has more than $j^2$ times the mass of the occupied
cell, by summing over the heavier neighbors. This and the inclusion
of the occupied cell prove the assertion, then interpolation gives
exact local dimension one. The conclusion is preserved by fixed
bi-Lipschitz coordinate changes.

[Weaver, rStation 175, §§9–10](https://rstation.ai/problems/collatz/papers/175)
also gives exact dimension one for minimum-cell laws and their phase
mixtures under its inputs, together with singularity. Here (2) and
(5) control prediction with a growing observation and the full
previous word. They permit singular measures. They also allow the
mass of any specified exceptional component to be positive, so do
not establish ordinary convergence.
