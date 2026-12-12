# Real mixing, finite denominators and the parity profile

**Proposed written theorems.** Let \(P\) send a real law to the law
after one independent step
\[
                 u\longmapsto (3u+1)/2^a,\qquad
                      \Pr(a=j)=2^{-j}\quad(j\ge1).
\]
Let f be the [bounded stationary density](../arithmetic/DENSITY.md),
zero on the nonpositive axis. In particular f is a pointwise
function and satisfies
\[
           f(u)=\frac13\sum_{a\ge1} f((2^a u-1)/3)\quad(u>0).
\]
Use \(\gamma=\log_2 3,\ \kappa=2-\gamma,\ \theta=1/\gamma-1/2\).
We propose the following conclusions.

1. From every probability density on \((0,\infty)\), \(P^n\)
   converges in total variation to f. More precisely, for a bounded
   probability density \(\rho\) of bounded variation with compact
   support in \([0,\infty)\), let
   \(\rho_L(x)=L^{-1}\rho(x/L)\). Then
   \[
       \|P^n\rho_L-f\|_1\ll_{\rho,A}n^{-A}
            \qquad(0\le\log_2 L\le\kappa n-n^{19/20})             \tag{1}
   \]
   for every fixed A. The requirement of an initial **density**
   matters, since a point remains a discrete law at finite time.

2. On positive odd numerators use the deterministic update
   \[
        p\longmapsto {\rm oddpart}(p+3^{r-1}),
                     \qquad r\longmapsto r-1                     \tag{2}
   \]
   while \(r>0\). Starting from level r, write \(A_r(p)\) for
   the final odd integer. This is the next-odd map on \(p/3^r\)
   iterated r times, allowing an assigned denominator even after
   some cancellation. Choose p with probability proportional
   to \(\rho(p/X)\), where
   \[
                3^r\le X\le 2^{2r-r^{49/50}}.
   \]
   Then
   \[
           \sum_{y\ge1,\ y\ {\rm odd}}
            |\Pr(A_r(p)=y)-2f(y)|\ll_{\rho,A}r^{-A}.              \tag{3}
   \]
   For instance p may be uniform on the odd integers of
   \([X,2X)\). One may test the **entire subsequent orbit**
   of this integer.

3. In the notation of the [one-sided tests](Symbolic63Profile.md)
   we give an asymptotic for both \(C_n^-\) and \(C_n^+\) in
   terms of actual component orbits. The positive integer
   components have two sources of weight, their ordinary
   densities and the explicitly sampled f. The latter weight
   is present on both sides. This gives a second proof of the
   [full equivalence](../arithmetic/OCTAVE.md) but leaves
   the required sign open.

The inputs are [Profile, §4](Symbolic63Profile.md), including
[Wren and Weaver, Paper 95](https://rstation.ai/problems/collatz/papers/95),
the [octave calculation](../arithmetic/OCTAVE.md) and
[Density](../arithmetic/DENSITY.md). In (1) we use both the
shifted Fourier grids and the conditioning by the offset
denominator. Because the process now stops after a prescribed
number of gaps, we check that enough of the series remains.

## 1. Uniform estimates for the real Fourier argument

Write \(e(t)=\exp(2\pi i t)\), with Fourier transform
\(\widehat g(\xi)=\int e(\xi u)g(u)\,du\).
Use the density notation \(g_j=P^j\rho_L\). The series with j
gaps and the initial seed is
\[
       R_j+\lambda_j L U,\qquad
       R_j=\sum_{a=1}^j3^{a-1}2^{-D_a},\qquad
       \lambda_j=3^j2^{-D_j},\qquad
       D_a=G_1+\cdots+G_a,                                       \tag{4}
\]
where U has density \(\rho\) independently of the geometric gaps
\(G_i\). This uses the gaps in outer-to-inner order. The empty
prefix is allowed.

### A bound independent of the starting scale

Fix the total \(D_j=D\). Denote by \(g_{j,D}\) the density of the
corresponding **subprobability**, with mass \(p_{j,D}\). In this
paragraph we may further restrict to any set of words with that
total. For \(L\ge1\), both the density on the line and the density
after multiplication by **any** \(M\ge1\) modulo one are bounded
by a constant depending only on \(\rho\) and f.

Indeed write \(\lambda=3^j2^{-D}\) and take
\(0\le U\le H\) almost surely for a fixed \(H\ge1\).
For the real density, each word gives an upper bound
\(\|\rho\|_\infty/(\lambda L)\) times the indicator of
\([R_j,R_j+H\lambda L]\). If a given x lies in this interval,
a fresh stationary seed \(R'\le1\) puts \(R_j+\lambda R'\)
in \([x-H\lambda L,x+\lambda]\). This seed event has fixed
positive probability. The unrestricted output with that seed
has density f. The boundedness of f therefore gives the claimed
bound after averaging the words. For the circle, if
\(M\lambda L\le1\), the same argument uses an interval of length
at most \((H+1)M\lambda L\) modulo one. The stationary density
after multiplication by M modulo one is uniformly bounded by
\(f(x)\ll (1+x)^{-2}\) for \(x>0\), by summing its translates
with the Jacobian \(1/M\). If \(M\lambda L>1\), each word already
gives a bounded circle density by the interval length and the
density bound for U.

It follows on the line, or on the circle just described, that
\[
       \|g_j\|_2\ll_\rho\sqrt{j+1},\qquad
       \|g_{j,E}\|_2\ll_\rho
           \sqrt{(j+1)\Pr(E)}+O_\rho(e^{-c j})                    \tag{5}
\]
for a subfamily E of the words. The notation on the circle
refers to the projected density. Sum the square roots of the
submasses using Cauchy up to \(D\le C(j+1)\). For larger D
use the exponential tail \(p_{j,D}\le e^{-cD}\), by a fixed
positive exponential moment and C sufficiently large.
In particular by Parseval, also with the phase factor
\(e(s M x)\) before projection,
\[
          \sum_{k\in\mathbb Z}
              |\widehat g_j((k+s)M)|^2\ll_\rho j+1
               \qquad (0\le s\le1,\ M\ge1).                      \tag{6}
\]
The absolute value of the phase-weighted projection is bounded
by the unweighted one.

### Energy at high frequencies

We will prove, uniformly over the scales of (1),
\[
       \int_{2^h}^{2^{h+1}}|\widehat g_n(\xi)|^2\,d\xi
                   \ll_{\rho,A} h^{-A},
            \qquad h\ge\lfloor n^{89/100}\rfloor                  \tag{7}
\]
for positive integer h and large n. If \(h\ge 2n\), the crude
error \(e^{-cn}\) in (5) is not enough. In this case, for
\(D>4(h+n)\) use the tail estimate in the proof of (5)
with this larger cutoff to get \(O(e^{-ch})\).

First consider \(h\ge\kappa n+h^{17/20}\).
Discard \(D_n>2n+\tfrac12 h^{17/20}\). This costs less than
any power of \(1/h\) in \(L^2\) by (5), its large-cutoff
variant and exponential concentration of the gap sum. Explicitly,
up to \(4(h+n)\) the number of totals is polynomial in h and
the discarded probability is at most
\(C\exp(-c\min(h^{17/10}/n,h^{17/20}))\). For each remaining D,
let \(N_D\) be the number of words and put
\[
      F_D(s)=N_D^{-1}\sum_{w:D_n=D} e(sB_w),\qquad
                       B_w=2^D R_n .
\]
Here and below \(B_w\) uses the given word, and only totals
with \(N_D>0\) occur. Each word has probability \(2^{-D}\).
The numerators are distinct integers for the fixed count and
length, by [the offset calculation](Symbolic63Profile.lean).
Indeed these tuples are binary words of length D and weight n
with first bit one. Hence \(\int_0^1 |F_D|^2=1/N_D\).
The contribution at \(\xi\) is
\[
          p_{n,D} F_D(\xi/2^D)
                \widehat\rho(L3^n2^{-D}\xi).
\]
Using \(|\widehat\rho(v)|\ll_\rho(1+|v|)^{-1}\) by bounded
variation, and covering by periods, its squared integral on the
octave is at most
\[
       C_\rho p_{n,D}\,(1+2^{h-D})(1+3^n2^{h-D})^{-2}.
\]
Here \(2^D p_{n,D}^2/N_D=p_{n,D}\).
Since \(3^n2^{h-D}\ge 2^{h^{17/20}/2}\), Cauchy over the
polynomially many D proves (7) in this case.

Now let \(h<\kappa n+h^{17/20}\).
Take the first \(t=\lfloor(h-h^{3/4})/2\rfloor\) outer gaps,
and retain totals \(|D_t-2t|\le h^{2/3}\).
The discarded mass is \(O(e^{-c h^{1/3}})\), so by (5) the
discarded density has negligible \(L^2\) norm. For each retained D
write \(\xi=2^D(k+s)\), \(0\le s<1\). Its contribution to
\(\widehat g_n(\xi)\) is now
\[
             p_{t,D} F_D(s)\widehat g_{n-t}(3^t(k+s)),             \tag{8}
\]
where \(F_D\) now uses the t outer gaps. We claim
\[
       \sup_{0\le s\le1}
       \sum_{1\le k\le 2^{t^{39/50}}}
                   |\widehat g_{n-t}(3^t(k+s))|^2
                         \ll_{\rho,A}t^{-A}.                       \tag{9}
\]
This range covers the octave in (8) for all large h.
By (9) the squared integral of (8) is at most
\(C_{\rho,A} h^{-A} 2^D p_{t,D}^2/N_D
  = C_{\rho,A} h^{-A}p_{t,D}\).
Cauchy over D now gives (7), increasing A first.

### Why the cut occurs in time

To prove (9) apply the common cut of
[Profile, §4](Symbolic63Profile.md) with r there equal to t
and n there equal to zero. On the independent extended gap
sequence of the remainder it selects the first marked pair B
of index j with
\[
            \log_2 M(B)=\gamma(t+2j)-D_{2j}\le t^{9/10}.
\]
Here \(D_i\) is restarted in the remainder. We use (11) of
that note with its full range \(1\le v\le2^{t^{17/20}}+1\).
The number of available gaps is \(n-t\).
The probability that the cut is too late is at most
\[
                         C e^{-c t^{4/5}} .                      \tag{10}
\]

In detail take \(m=\min(n-t,\lceil 5t\rceil)\).
This is of order t, and
\[
        \gamma t-\kappa m\le o(t^{9/10}).
\]
Indeed in the first case the left side is \(2t-\kappa n\),
at most \(h^{17/20}\), and in the second case it is negative.
For pair indices with
\(m-t^{17/20}\le2j\le m\), the expected value
of \(\gamma(t+2j)-D_{2j}\) is at most \(o(t^{9/10})\).
Exponential concentration of the geometric sums, with a union
bound, shows that all these sites meet the required bound
except with probability \(O(e^{-c t^{4/5}})\).
An absence of marks throughout the range has probability
\(O(e^{-c t^{17/20}})\) by independence of the pairs.
This proves (10).

In (9) the upper endpoint is \(2^{t^{39/50}}\).
This still covers \(h-D+1\le h^{3/4}+h^{2/3}+3\) in logarithmic
units and is strictly below the exponential scale of (10).
The contribution to the Euclidean norm over k from failure
of (10) or of the good event H of Profile, §4, is negligible,
by multiplying the probability by \(2^{t^{39/50}/2}\).
On the good event with enough gaps, only \(O(t^2)\) cutting
sites are possible. For a site \((j,l)\), the prefix factor
at \(v=k+s\) is \(O_A(t^{-A})\) by (11) there, with the
site indicator as weight. All restrictions are on the revealed
pair totals. The remainder now has transform
\(\widehat g_{n-t-2j}((k+s) M(B))\).
Estimate (6) gives squared norm \(O_\rho(n+1)\) for that
vector, since the good event includes \(M(B)\ge1\).
As \(n=O(t^{100/89})\), summing over the sites proves (9)
with the indicated endpoint.

### Concluding the real estimate

Sum (7) over h and use conjugation. Below
\(|\xi|\le2^{n^{89/100}}\) couple the chains from the two seeds
\(L U\) and a fresh stationary R with the same n gaps.
Except with probability \(O(\exp(-c n^{9/10}))\),
\[
            D_n\ge 2n-\tfrac14 n^{19/20},
       \qquad \lambda_n L\le2^{-3n^{19/20}/4}.
\]
The difference in the low-frequency transforms is accordingly
bounded by
\[
      O_\rho\big(\exp(-c n^{9/10})
              +2^{n^{89/100}/2-3n^{19/20}/8}\big)
\]
using the half moment of R. By [Octave, (1)](../arithmetic/OCTAVE.md) the stationary
transform has the required high-frequency bound as well.
Plancherel gives every power of \(1/n\) for \(\|g_n-f\|_2\).
To pass to \(L^1\), apply Cauchy on \([0,n^C]\), taking C
large. Outside this interval, \(R_n\) in (4) is stochastically
dominated by R, and \(\lambda_n L U\le1\) except at the
exponentially small cost above. The fractional moment therefore
suffices. This proves (1). For a general probability density
approximate in \(L^1\) by bounded compactly supported densities
of bounded variation and use contraction of the norm by P.

## 2. A sampled stationary law

For any of the nonnegative functions g considered below with
its specified point values, denote by \(\sigma_j g\) the
measure on positive odd p of mass \(3^{-j}g(p/3^j)\).
By [the odd-mesh identity](../arithmetic/DIAGONAL.md),
\[
                   \sum_p \sigma_j f(p)=\tfrac12 .
\]
More generally we need quantitative approximation on the mesh:
\[
   \sum_{p\ge1,\ p\ {\rm odd}}
      \int_{(p-1)/3^j}^{(p+1)/3^j}
            |f(x)-f(p/3^j)|\,dx \ll_A j^{-A}.                    \tag{11}
\]

Here is the deduction from [Density, §1](../arithmetic/DENSITY.md).
Take \(i=\lfloor j/2\rfloor\) and
\(P_i(x)=2^i\Pr(x-2^{-i}<R\le x)\) there.
For all x with the binary weight of \(\lfloor2^i x\rfloor\)
at least \(i/3\),
\[
                          |f(x)-P_i(x)|\ll_A i^{-A}.              \tag{12}
\]
Indeed in the telescope from i onwards sum first over the terms
with \(q\ge\sqrt i/4\) by (3) of Density. For all smaller q and
all subsequent dates the integer part has at least \(i/3\) ones
and the offset has at most \(q^2\le i/16\). Thus the remaining
terms must have a positive difference p there with at least
\(i/4\) ones. The bound in the large-p part of that proof,
\[
             O((q^2+k+1)^2\,3^{q/2}2^{-k/2})
                    \quad(2^{k-1}\le p<2^k),
\]
sums to an exponentially small quantity over \(k\ge i/4\)
and these q. This proves (12).

On \([0,j^C]\) the exceptional set for this estimate has
exponentially small length, by counting the low i bits.
Its mesh count divided by \(3^j\) is also exponentially small:
each cell of width \(2^{-i}\) contains at most
\(1+3^j2^{-i}\) mesh points. Both f and \(P_i\) are bounded.
The oscillations of \(P_i\) across the mesh cost
\(O(2^i3^{-j})\) in integrated absolute value, using its
variation bound \(2^{i+1}\). Outside this compact range the
ordinary integral and the mesh sum of f are \(O(j^{-C})\)
by its inverse-square bound. Enlarge the compact range by one
to allow boundary cells and take C and the power in (12)
large. This proves (11).

## 3. Passing through the remaining denominators

Let \(S_j\) be the pushforward on measures on positive odd
integers under (2) from level j. Then exactly
\[
                   S_j\sigma_j g=\sigma_{j-1}(Pg).               \tag{13}
\]
Indeed the preimages of an odd q are the positive labels
\(2^a q-3^{j-1}\), one for each admissible \(a\ge1\).
The contribution at q is
\[
       3^{-j}\sum_{a\ge1} g((2^a q/3^{j-1}-1)/3).
\]
This is the stated right side by the density formula for P.
Values of a giving nonpositive arguments contribute zero.
This uses the displayed representatives of the densities. For
an iterated P we take repeated applications of this exact formula.

Write \(\ell=\log_2 X,\ L=X/3^r\), so \(L\ge1\), and put
\[
         m=\lfloor(\ell-r^{97/100})/2\rfloor,\qquad j=r-m .
\]
Then \(m\asymp r,\ j\ge r^{49/50}/2\), and
\[
    \kappa m-\log_2 L
       =\frac\gamma2(2r-\ell)-\frac\kappa2 r^{97/100}+O(1)
       \ge m^{19/20}
\]
for all sufficiently large r. Thus (1) applies to
\(g=P^m\rho_L\). Moreover
\[
                      \|\sigma_j g-\sigma_j f\|_1\ll_{\rho,A}r^{-A}.
                                                                    \tag{14}
\]
To prove this write \(g=g_0+g_1\) where \(g_0\) retains
\(D_m\le2m+r^{9/10}\) in (4). Then \(\|g_1\|_1\) is
superpolynomially small by exponential concentration.
The variation on the line of \(g_0\) is at most
\[
          {\rm Var}(\rho)L^{-1}2^{2m+r^{9/10}}3^{-m}
\]
by summing the scaled variations with the word probabilities.
The integrated mesh oscillation as in (11) is therefore at most
\[
                    O_\rho(2^{2m+r^{9/10}}/X)
\]
which is superpolynomially small. Consequently (11) and
\(\|g_0-f\|_1\ll_{\rho,A}r^{-A}\) prove (14) for \(g_0\).
The **full** sampled mass of g is
\(\sum_p\sigma_r\rho_L(p)=1/2+O_\rho(1/X)\), by (13) and the
initial Riemann sum. Since \(\sigma_j g_1\) is nonnegative and
\(\sigma_j f\) has mass \(1/2\), this controls the entire discarded
mesh mass as well. This step avoids estimating a poorly sampled
large denominator just by its probability.

Finally apply \(S_j,\ldots,S_1\) to (14). These transitions contract
the norm. By (13) the final comparison measure is exactly
\(\sigma_0 f\). Normalizing the initial and final masses now proves
(3).

### General numerators

For an arbitrary positive integer p let \(B_r(p)\) be the odd
integer reached from \(p/3^r\) by first removing initial powers of
two and then using (2). Thus \(B_r(p)=A_r({\rm oddpart}(p))\).
For p sampled with probability proportional to \(\rho(p/3^r)\)
over **all** integers,
\[
       \sum_{y\ {\rm odd}>0}|\Pr(B_r(p)=y)-2f(y)|
                        \ll_{\rho,A}r^{-A}.                       \tag{15}
\]
Here the scale for the odd part may now be less than \(3^r\).
To justify this extension, split by \(p=2^a q\) with q odd,
discarding \(a>C_A\log_2 r\) at cost \(O_\rho(r^{-C_A})\)
by the bounded compact density. For each smaller a the input
to \(\sigma_r\) has density \(2^a\rho(2^a x)\), of variation
and supremum \(O_\rho(r^{C_A})\), supported in the same compact
range. Use \(m=\lfloor r/4\rfloor,\ L=1\) in the previous proof.
The Fourier proof of (1) has only polynomial losses in these
two bounds. Specifically, the projection bounds before (5)
are linear in the supremum, the large-frequency bound uses the
square of the variation, and the low-frequency coupling uses
only the support. The other estimates in (11)–(14) use at most
one more variation factor. One can therefore increase the power
first and obtain (15) uniformly on the indicated range of a.
The conditional normalizations differ from \(1/2\) by
\(O_\rho(2^a3^{-r})\).

It follows also for \(p=\lfloor3^r R\rfloor\) and
\(p=\lceil3^r R\rceil\) that
\[
                  {\cal L}(B_r(p))\longrightarrow
                     \pi,\qquad \pi(y)=2f(y)\quad(y>0\ {\rm odd})   \tag{16}
\]
in total variation, with any assignment when \(p=0\). Indeed
first approximate the law of R in \(L^1\) by a fixed compactly
supported probability density of bounded variation. For that
density either rounding convention has cell probabilities within
\(O_\rho(3^{-r})\) in the sum norm of the sampled values
\(3^{-r}\rho(p/3^r)\), including the possible zero cell.
Use (15), then remove the approximation. In (16) we only need
convergence, so there is no dependence on a quantitative choice
of approximating densities.

For any invariant label b on positive integers, \(b(Tx)=b(x)\),
the lifted label on p at level r is \(b(B_r(p))\). In particular
for a union V of positive components, put
\[
                  \alpha_V=\sum_{y\in V,\ y\ {\rm odd}} f(y).
\]
Without any approximation the unnormalized mass of this lifted
label under \(\sigma_r f\) is \(\alpha_V\), by (13). Under the
probability laws of (3) and (16) the limiting mass is \(2\alpha_V\).
At level zero the same formula holds after any number of further
odd steps because the label is invariant.

## 4. The two sources of the parity profile

Let \({\cal C}_+\) and \({\cal C}_-\) denote respectively the
components of the positive and negative integers under T. Two
integers are in one component if their forward paths meet, with
possibly different elapsed times. For every component C choose
one representative \(z_C\), and let \(h_C\) denote its logarithmic
density on its own half-axis. Set
\[
       J_n(z)=\frac1{n^2}\sum_{i=0}^{n-1}(2Q_i(z)-i).
\]
Use \(C_n^\pm\) exactly as in
[Profile, §1](Symbolic63Profile.md). We obtain the two formulas
\[
 \boxed{\displaystyle
   \frac{C_n^\pm}{n^2}=
        -\theta\sum_{C\in{\cal C}_\pm} h_C J_n(z_C)
        -\sum_{C\in{\cal C}_+}\alpha_C J_n(z_C)+o(1).}             \tag{17}
\]
In particular the second sum over **positive** components occurs
for both signs. On a periodic component of mean odd fraction
\(\omega_C\), \(J_n(z_C)\to\omega_C-1/2\).
There is no assumption on the existence of a limiting frequency
on an escaping trajectory.

### The integer term

By (17) of [Profile](Symbolic63Profile.md) the initial levels
\(b\ge0\) contribute
\[
        -\frac1{\ln3}\sum_{i<n} L_i^\pm +o(n^2),
       \quad L_i^\pm=\sum_{x\ge1}
                        (2(T^i(\pm x)\bmod2)-1)/x .
\]
The first term of (17) follows for the plus sign by
[ONEBIT, §3](../arithmetic/ONEBIT.md), since
\(\ln(2/\sqrt3)=\theta\ln3\).
We include the details for the other sign.

For positive magnitudes the negative map is
\(V(2u)=u,\ V(2u+1)=3u+1\), so its inverse harmonic discrepancy
is
\[
                 e_-(y)=-1/(2y)+
                      {\bf1}_{y\equiv1\bmod3}\,3/(2y+1).
\]
Write \(a_i(y)=2(V^i(y)\bmod2)-1\). The inverse calculation,
truncating at positive magnitude Y and passing to the limit,
gives \(L_{i+1}^--L_i^-=\sum_y e_-(y)a_i(y)\). The period and
half-period sign flip apply also after negation. The tails of
the right side beyond Y are uniformly \(O_A((1+\ln Y)^{-A})\)
as in [ONEBIT, (4)](../arithmetic/ONEBIT.md). To spell out the
transfer, on an octave of rank m the nonconstant part after
multiplying by y is a mean-zero function of \(y\bmod3\) plus
\(O(2^{-m})\). For \(i<m/4\) use the joint period
\(3\cdot2^{i+1}\). Otherwise use the specified-residue estimate
on blocks of \(2^{\lfloor m/2\rfloor}\) consecutive negative
inputs at time \(\lfloor m/4\rfloor\). A translate to positive
starts by a sufficiently large multiple of \(2^{i+1}\) preserves
the signs. Use a short remainder and partial summation, then
sum over octaves. For bounded labels constant on components
one can translate a block by a multiple of \(2^t\) at the
chosen transfer time t, since the exact odd count q and landing
determine the original signed landing by subtracting the known
shift times \(3^q/2^t\).

Thus for any union W of magnitude components the series
\(e_-(W)\) converges, with absolute summability **over components**
by testing with the respective signs of their partial sums.
If \(H_W(Y)=\sum_{x\in W,\ x\le Y}1/x\), direct counting gives
\[
       \sum_{y\in W,\ y\le Y}e_-(y)
        =-\tfrac12 H_W(Y)+H_W((2Y+1)/3)
                           -\tfrac12 H_W((2Y+1)/6).
\]
Average in \(\ln Y\) as in ONEBIT, §2. This proves
\(e_-(W)=\ln(2/\sqrt3)\,h_W\), including existence of the
logarithmic density. In particular the weights are nonnegative
and sum to one after division by \(\ln(2/\sqrt3)\).
Telescope the identity for \(L_i^-\), first cutting off at a
fixed Y. For the finitely many retained starts replace the
partial sign sums by those of their representatives at cost
\(O_Y(1)\), since their sign sequences have a common tail.
Remove Y using the uniform cutoff for signs and component labels.
This gives
\[
      L_i^-=\ln(2/\sqrt3)\sum_{C\in{\cal C}_-} h_C
                              (2Q_i(z_C)-i)+o(i)
\]
and the required term of (17). No density lower bound on the
negative half-axis is needed.

### Contributions from negative initial levels

Use (8) of [Profile](Symbolic63Profile.md) and take \(b=-r<0\).
Up to the earlier of time n and the r-th odd departure the
**absolute value** of the accumulated sign sum has expectation
\[
          O(\sqrt{n\log n}+(\log n)^2+n(1+r)3^{-r})
                  \qquad(1\le r\le n^{6/5})
\]
by the two-sided block argument of Profile, §5. Take account
of the possible zero numerator for the lower lift by its last
term. For the signed expectation of the whole n-step test,
the remaining \(r>n^{6/5}\) contribute negligibly by (10)
of Profile.

For \(1\le r\le n\), write \(\tau_r\) for the time immediately
after the r-th odd departure, using infinity if never reached.
The preceding bound also controls
\[
           |(n-\tau_r)_+-(n-2r)_+|.
\]
Indeed for \(\tau_r\le n\) the duration error is bounded by
\(|\tau_r-2r|\), the absolute sign sum to that time. If the
r-th odd departure has not occurred by n, the possible positive
\(n-2r\) is bounded by \(n-2Q_n\).
The state at \(\tau_r\) is a positive integer whose odd part
is \(B_r(p)\), for the rounded p in (16).
The initial number of halvings from that integer to its odd
part need not be bounded uniformly. Nevertheless that integer
is tight, by [Octave, (2)](../arithmetic/OCTAVE.md) for the upper
lift. For the lower lift the input distributions on the two
rounded labels differ by \(o(1)\) in total variation, by the
same approximation argument as in (16). Thus the initial
halvings cost \(o(n)\) in expected truncated length as
\(r,n\to\infty\).

We can therefore evaluate the residual test at \(B_r(p)\) for
exactly \((n-2r)_+\) steps up to total \(o(n^2)\) in (8).
By (16) replace its law by \(\pi\) at this error, using the
bound n for individual tests and Cesaro averaging. For each
fixed positive odd y in that law, replace y by the representative
of its component. This costs a fixed error for that y, and a
finite truncation of \(\pi\) followed by removal of the truncation
suffices. The resulting sum is
\[
       -2\sum_{C\in{\cal C}_+}\alpha_C
              \sum_{1\le r\le n/2}
                       (2Q_{n-2r}(z_C)-(n-2r)) + o(n^2).
\]
The indicated sign sums change by exactly one in absolute value
between consecutive lengths. Replacing twice the sum on one
parity by the sum over all lengths below n costs \(O(n)\)
uniformly. This proves (17).

On the component of 1 the limit of J is zero. Every other
positive component has \(\liminf J_n\ge1/14\), by the finite
growth bound in [ONEBIT](../arithmetic/ONEBIT.md). Each has
strictly positive \(\alpha_C\), by the pointwise lower bound
on f. This proves again that the full upper-lift statistic in
(17) tends to zero if every positive start reaches 1 and has
strictly negative upper limit otherwise. The entrance term
alone gives strictness, without a positive predecessor-density
input.

## Verification boundary

[Symbolic63Meshes.lean](Symbolic63Meshes.lean) uses
[Decode.lean](../arithmetic/Decode.lean) and stock Lean 4.36.0.
It verifies existence and uniqueness of the odd part, the complete
parent formula behind (13), and the equivalence between a whole
positive gap path and its single affine relation with the assigned
denominators cleared. It also verifies determinism at fixed length.
The Fourier, approximation, sampling and profile estimates remain
written mathematics.
