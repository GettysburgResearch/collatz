# A sharp count of images on rational grids and a saving for all periods

**PROPOSED written theorem.** The probabilistic input is the counted
pair estimate of [PR 231, (1)][P]. The finite image comparison and
the fixed-grade congruence are checked in [Grid.lean](Grid.lean).
The asymptotics below are written proofs. They make no assumption
on the truth of Collatz or any new Diophantine conjecture.

For odd $d$, the rational shortcut on $a/d$ uses the parity of a.
On numerators it gives $a/2$ or $(3a+d)/2$. Write $T$ for the
rational map and $Q_t$ for the number of odd departures before time t.
We include zero when counting images, and exclude it from cycles.
Write $L(d)=1+\log d$.

## Results

1. For $d\ge 1$ prime to six put $G_d=\{j/d:0\le j<d\}$.
   Uniformly for $0\le t\le\lfloor\log_2 d\rfloor$,
   $$
     |T^t G_d|\asymp d/\sqrt{t+1}.                                  \tag{1}
   $$
   This is the size of the image in the rationals, before any reduction
   modulo one.
2. Let $E\subseteq d^{-1}\mathbb N$ be forward invariant, with T
   injective on E. For every fixed $H_2(\log_3 2)<h<1$,
   $$
     |E\cap[0,X]|\ll_h d X^h/\sqrt{L(d)}\qquad(X\ge 1).               \tag{2}
   $$
   This holds for the union of **all** positive cycles of reduced
   denominator dividing d, and also for any disjoint collection of
   simple escaping rays with no mergers. $H_2$ is binary entropy in bits.
3. For a cycle C let n be its least shortcut period and u its
   number of odd departures. Set $g_C=n\log2-u\log3$.
   With no bound on periods or on heights,
   $$
       \sum_{C:\,\mathrm{den}(C)\mid d}g_C^s
                 \ll_s d/\sqrt{L(d)}\quad
              (H_2(\log_3 2)<s\le1).                                \tag{3}
   $$
   In fact this is a single estimate on the entire divisor sum.
   The previous [all-period census in PR 211][D] gives a linear
   bound at one denominator. That work also gives stronger height
   exponents with other inputs. Here we seek the saving in d.

## 1. Charge a different failed edge to each distinct output

For any map $j\mapsto j'$ of a finite set into itself, attach an
output $Y_j$ and a nonnegative integer $q_j$ to each index. Call
an edge successful if $Y_{j'}=Y_j$ and $q_{j'}+1=q_j$.
Each distinct output has a representative of least q. Its outgoing
edge fails. Thus
$$
                 \#\{Y_j\}\le\#\{\text{failed edges}\}.             \tag{4}
$$
Neither invertibility nor a bound on the lengths of loops is needed.

Consider $x_j=(a+bj)/d,\ 0\le j<d$ with $a\ge0$, $b>0$ odd and
$\gcd(b,d)=1$. Take $0\le u<d$ with $bu\equiv2a\bmod d$ and put
$$
        j'=(3j+u)\bmod d,\qquad
        x_{j'}=3x_j+c_j,\qquad
        c_j=(bu-2a)/d-b\lfloor(3j+u)/d\rfloor .
$$
There are at most four integral offsets. Each has absolute value
at most $2a/d+4b$. Use $Y_j=T^t x_j$ and $q_j=Q_t(x_j)$.
Success is precisely counted fusion by t with initial counts 0 and
1. Indeed equal augmented counts force the slope ratio to be one,
so equality of states is exactly vanishing of the integer offset.
Once achieved, both conditions persist. Testing the two conditions
uses only the first t parity decisions, hence only $x_j\bmod 2^t$
for each fixed c. This works even for a formally negative second
start when bounding a full residue block.

We record the version of the [pair estimate][P] used here. For
Haar binary x and the pair $x,3x+c$ the failure probability is
$$
          \ll \sqrt{1+\log(2+|c|)}/\sqrt{t+1}.                       \tag{5}
$$
This is the [growing-offset estimate][G]. To see the dependence
on c, order the two arms by augmented count, h the gap, writing
the second as $3^h$ times the first plus an integer v. Put
$U=|v|/3^h$. For parities e and f of the two arms, the new signed
gap is $h'=h+f-e$ and the new offset prior to a possible swap is
$(3^f v+f-3^{h'}e)/2$. For $h'\ge0$ this gives
$U'\le 3^e U/2+1$. When $h'=-1$ one has $h=0,e=1,f=0$ and
the swapped offset is $(1-3v)/2$, giving the same bound.
The base parity is conditionally fair. The mismatch decision
depends only on v, and the residual base is fresh Haar even after a
swap. Consequently
$\mathbb E\sqrt{U'}\le\rho\mathbb E\sqrt U+1$ with
$\rho=(1/\sqrt2+\sqrt{3/2})/2<1$, and
$\mathbb E(h')^2\le\mathbb E h^2+1$, with h' squared before
or after orientation. After $O(1+\log(2+|c|))$ dates the expected
square root of U is bounded and the expected gap is
$O(\sqrt{1+\log(2+|c|)})$. Apply [P, (1)][P] with exponent 1/2
in the remaining time if at least half the time is left.
Otherwise (5) is trivial.

Since b and d are odd, each residue of $x_j\bmod 2^t$ appears
at most $\lceil d/2^t\rceil$ times. For $2^t\le d$ this is at
most twice its mean multiplicity. Apply (5) to each possible offset
on the full index range and then (4). We obtain
$$
   \#\{T^t x_j\}\ll
    \frac{d}{\sqrt{t+1}}\sqrt{1+\log(2+a/d+b)} .                     \tag{6}
$$
This proves the upper half of (1). No independence of the offsets
and the bits is used.

## 2. Opposite bound by reducing the outputs

On $G_d$ the identity
$$
       2^t d T^t(j/d)\equiv 3^{Q_t(j/d)} j \pmod d
$$
shows that an output has at most one input of each given grade.
Among the $2^t$ residues the grade has the fair binomial law by
the parity bijection. This bijection follows by lifting an input
through one further bit, which changes its current state by an odd
multiple of the bit flip at that place. The multiplicity comparison
above and Chebyshev give at least half the grid in
$|Q_t-t/2|\le2\sqrt{t+1}$. There are $O(\sqrt{t+1})$ such grades.
This proves (1). In particular a smaller order for periodic points
would require more than bounding this whole image at this horizon.

## 3. Keep the d saving on an unbounded real interval

Let $A_k=|E\cap[0,2^k)|$. Pick $1/2<p<\log_3 2$ so close to
$\log_3 2$ that $H_2(p)<h$. Classify all the input numerators
in $[0,d2^k)$ by their parity words of length k. One word with
q odd departures has the d input numerators $r+2^k j$ for a
single $0\le r<2^k$. After k steps the grid has the form
$$
           x_j=(a+3^q j)/d,\qquad
           a/d=T^k(r/d)\le 3^q+(3/2)^k .
$$
The last bound follows from the affine slope and the fact that the
largest possible intercept from zero is $(3/2)^k-1$.
Apply (6) to this grid with $t=\lfloor\log_2 d\rfloor$.
Since $T^{k+t}$ is injective on E, the word contains at most
$O(d\sqrt{1+k}/\sqrt{L(d)})$ members of E. Coprimality to three
is used for the stride $3^q$.

There are at most $2^{kH_2(p)}$ words with $q\ge pk$ by the
binomial bound. For all other words the images at k lie below
$3^{pk}+(3/2)^k$ by the same slope and intercept bound on
$[0,2^k)$. Fix $p\log_2 3<\theta<1$.
Injectivity on the whole low group and forward invariance give
for large k
$$
   A_k\le A_{\lceil\theta k\rceil}
             + O\left(2^{kH_2(p)} d\sqrt{1+k}/\sqrt{L(d)}\right).
$$
Each bounded k already satisfies $A_k\ll_k d/\sqrt{L(d)}$
by the word argument. Induction, absorbing the strictly smaller
exponents, proves (2).

## 4. Shift the real origin before summing the gap

Using $\log x$ would make the odd correction large near zero on
a fine grid. Use $\log(1+x)$. Each odd departure multiplies
$1+x$ by exactly $3/2$. Each even one multiplies it by
$(1+1/(1+x))/2$. This gives the positive identity
$$
        g_C=\sum_{\substack{x\in C\\x\text{ even}}}
                          \log(1+1/(1+x)).
$$
The terms are bounded even at zero. For $s\le1$ take subadditivity,
sum (2) over the unit interval and the dyadic shells with
$H_2(\log_3 2)<h<s$, and use $\sum_k 2^{(h-s)k}<\infty$.
This proves (3). Zero itself is omitted from the sum.

The proof makes a saving as the denominator grows. At $d=1$
the bound remains a constant, so it cannot by itself force
the standard cycle to be the only one. It does not exclude escape.

[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[G]: https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md
[D]: https://github.com/GettysburgResearch/collatz/blob/4b44cded44af5bb7c3ce67fb16a70c898ad505d5/research/astra-reciprocal-rigidity-20261127/cycles/phase8/DENOMINATOR_CENSUS.md
