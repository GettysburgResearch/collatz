# A Fourier coefficient on the last possible descent date

**PROPOSED, with two finite checks in [peak.py](peak.py).** The circuit bound below uses only the written proofs of [Rows](ROWS.md), [Parity §1](PARITY.md), the classical number theory and inclusion-rank inputs specified there, and the arguments in this note. In particular it is independent of the proposed limit laws for Collatz and the cyclic Fourier list. [Middle](MIDDLE.md) gives a different argument that covers every length under additional profile hypotheses.

Use $T(2u)=u,\ T(2u+1)=3u+2$ and $G_n(X)=[\exists i\in[1,n]:T^iX<X]$ for positive integers of binary length n. Put $\gamma=\log_2 3$. For **a density-one set of lengths**, depth-h circuits with unbounded AND, OR, NOT and XOR computing $G_n$ with error at most $1/3$ on every input require size
$$
                  \exp\left(n^{1/(2h)-o(1)}\right)
                      \quad\text{or larger}.                     \tag{1}
$$
This includes randomized circuits. The precise assertion is that for each fixed $h\ge1$ and $\epsilon>0$, all but $o(N)$ lengths through N require log size greater than $n^{1/(2h)-\epsilon}$. Deterministic exact computation is included. This is a stronger exponent than [Descent](DESCENT.md), at the cost of worst-case error and a possible exceptional set of lengths. Neither lower bound gives P-hardness.

The main reason for the difference in exponents is that **one** coefficient of order $n^{-1/2}$ suffices at small error. The many-frequency approximation in Descent is used for constant error against the best predictor on a particular distribution.

## 1. Exact comparison and the last possible date

Write $Q_i$ for the number of odd departures before time i. For all sufficiently large n the descent test on the whole octave is exactly the test
$$
                 \exists i\in[1,n]:\quad 3^{Q_i}<2^i.             \tag{2}
$$
A positive multiplier above one rules out descent at that date. Until the first actual drop the ratio to the pure multiplicative prediction is at most $(1+1/(3X))^n=1+O(n2^{-n})$. Uniformly for large i a multiplier below one differs from one by at least $2^{-i/2}$. Otherwise the vector $(2^i,3^q)$ with real forms the first coordinate and the difference, and coordinate forms at two and three, gives a product $O(2^{-i/2})$ with height $2^i$. The [Subspace Theorem][ST] would force a recurring rational line with ratio tending to one, impossible. Bounded i give a fixed margin. This proves (2).

Put $K=\lfloor n/\gamma\rfloor$. The last possible new drop is at
$$
                    j=\lceil\gamma K\rceil\in\{n-1,n\}.
$$
Indeed a new drop requires a jump of $\lfloor i/\gamma\rfloor$ at i, as counts are nondecreasing. Define $\lambda=\gamma K-(j-1)\in(0,1)$. Choose
$$
       m=\lfloor n/4\rfloor,\qquad p=j-m,\qquad
       r=K-\lfloor(m-1)/2\rfloor,\qquad q=K-r .
$$
For large n we have $0<r<p$ and $\gamma r-p=(1-\gamma/2)m+O(1)>0$. Prescribe p departures with r odds and all positive prefix log multipliers. This can be done by taking the ones first. The low p bits of the launch are uniquely determined, say $A<2^p$. Then
$$
 X=A+2^p y,\qquad T^p X=c_A+3^r y,\quad c_A=T^p A .
$$
On the remaining m dates (2) gives a common function $g(z)$ of $z=T^p X\bmod 2^m$. Earlier prefix details are irrelevant. The domain of g is the **whole** cyclic group. Access from the ordinary n-bit inputs is justified in §3.

## 2. A final parity with a surviving past

Use $e(t)=\exp(2\pi i t)$. The normalized cyclic coefficient of g at $3^q$ has size $\gg m^{-1/2}$. To prove this, pair $z,z+2^{m-1}$, which give the same first $m-1$ departures and opposite last parities. The only contributing prefixes have count q and no earlier drop. On them the last departure gives descent just when even. If $w$ is the prefix of length $m-1$, let $C_w$ satisfy $2^{m-1}T^{m-1}z=3^{Q_{m-1}}z+C_w$. The alternating part of the even indicator times the character is then $e(C_w/2^m)/2$. Thus
$$
 \widehat g(3^q)=\tfrac12\Pr\{\mathrm{Bin}(m-1,1/2)=q\}
    \ \mathbb E\left[\mathbf1_{\rm safe}\exp(\pi i R_{m-1})\right].       \tag{3}
$$
The expectation uses a uniform word of length $l=m-1$ with q ones, **read backwards**, with letters $B_s$ numbered from 1. Put
$$
  U_s=\sum_{i=1}^s B_i,\quad V_s=3^{U_s}2^{-s},\quad
  R_s=\sum_{i=1}^s B_i3^{U_{i-1}}2^{-i}.
$$
Then $R_l=C_w/2^l$, and safety says exactly $V_s<2^\lambda$ for every $1\le s\le l$. This uses the fixed final log multiplier $\lambda$ before the last step, subtracting the reversed partial sums. No equality arises on this word, since a positive chronological multiplier has no tie.

### A uniform positive imaginary part

Under unconditioned independent fair letters let $L=320$ and let $Z_L(B)$ be the expectation in (3) cut at L with safety $V_s\le B$ and cutoff $1\le B<2$. The weak inequality is used for evaluating the finite mesh. The calculation below proves
$$
                 \mathrm{Im}\,Z_L(B)>0.049
                       \qquad(1\le B<2).                         \tag{4}
$$
Using a strict cutoff inside $(1,2)$ gives the same lower bound by a left limit. The first L bits of the q-of-l word converge in total variation to fair bits. For the tail even under this conditioning,
$$
 \mathbb E\sqrt{V_s}\le \left(\frac{1+\sqrt3}{2\sqrt2}\right)^s
                         <0.966^s,\qquad s\le l .
$$
Indeed the expectation of the product of s draws without replacement from q copies of $\sqrt3$ and $l-q$ copies of 1 is at most the s-th power of their mean by the elementary symmetric mean inequality. Here $q\le l/2$. The chance a later safety check fails is bounded by the sum of these estimates for $s>L$. For the phase error use $|e^{\pi i v}-1|\le4\sqrt v$ for $v\ge0$, and $R_s-R_{s-1}\le V_{s-1}$. The total error from both tails is bounded by $6\cdot0.966^L/(1-0.966)<0.01$. This proves the claimed bound in (3) via the central binomial estimate, uniformly in the moving cutoff.

### Replaying (4)

For $t=32,\ldots,63$ use $V_s\le t/32$ and $V_s<(t+1)/32$ as the lower and upper events. The imaginary part for any intermediate event is at least the lower imaginary part minus the difference of the two event probabilities. The endpoints matter because the path maximum has atoms.

The dynamic program in **peak.py** keeps the count and sum of phases per grade. An even extension contributes unchanged. An odd extension from grade u at step s multiplies by $\exp(\pi i\,3^u/2^s)$, and is retained only if $3^{u+1}/2^s$ passes the threshold. This also implies $3^u/2^s\le 2/3$. Write $S=10^{18}$. The script bounds $\pi$ by Machin's identity with alternating series, rounds the argument down with error below $2/S$, and uses the exponential polynomial through degree 39, rounding terms individually. The Taylor remainder is at most $3^{40}/40!<1/S$. The complex error per multiplier is below $50/S$. Each rounded product adds at most $2/S$ more per incoming nonempty bin before normalization. After division by $2^s$, the sum of absolute bin errors therefore obeys $E_s\le(1+50/S)E_{s-1}+52/S$. At 320 steps this is less than $10^{-12}$. The minimum computed mesh lower bound rounded down to four places was $0.0949$. The program only needs to check a strict lower bound $0.05$.


## 3. Covering the full period with ordinary launches

We record a common device also used in [Middle](MIDDLE.md). The accessible y in §1 run through $[2^{n-p-1},2^{n-p})$. If $j=n-1$ this is a full period. When $j=n$, y runs over the upper half of an m-bit period. Write
$$
       H(u)=g(3^r u),\qquad s_A=3^{-r} c_A\bmod2^m .
$$
An ordinary circuit gives $H(y+s_A)$ on the accessible interval. A bounded number of choices of A suffice to cover the full period by such translates.

Indeed take a short initial word w of length k, with d ones and numerator constant $C_w=\sum_{i:w_i=1}2^i3^{d-Q_{i+1}(w)}$ using indices from zero. Fill the remaining $p-k$ steps with $r-d$ ones then zeros. Retain words w with every positive-length prefix multiplier above one. All completions still have this property, since the log multiplier rises and then decreases to a positive value. Hold k and d fixed within a family. For any two words w and v, subtract the formulas for the two states at time p, reducing the common tail. In residues with odd denominators,
$$
  2^p(s_{A_w}-s_{A_v})
      \equiv A_w-A_v+3^{-d}(C_w-C_v)\pmod {2^{p+m}} .
$$
Consequently the normalized shifts, up to common translation, are within $O(2^{-m})$ on the circle of the points
$$
              \frac{ -2^{-(p+m)} C_w\bmod 3^d }{3^d}.
$$
To see this, multiply the congruence by $3^d$ and divide the integer equality by $3^d 2^{p+m}$. The multiple of $2^{p+m}$ in the equality has coefficient congruent to $-2^{-(p+m)}(C_w-C_v)$ modulo $3^d$. The remaining two small terms give the stated error.

For any unit multiplier at precision $3^{13}$, one of $1\le d\le13$ with $k=\lfloor\gamma d\rfloor$ gives circular gaps below $0.49$ after reducing the multiplier modulo $3^d$ and using all retained words of that type. This is the **covering** check in [peak.py](peak.py). Starting with one residue modulo 1 it keeps all unit lifts that have not yet attained this gap. The final three survivor counts at $d=11,12,13$ are 2, 2, 0. Thus translates of the accessible half cover. For the variant with access to a **quarter** and no positivity condition, use all words with $k=6,d=3$. The maximum gap over all unit multipliers is $6/27<1/4$. These arguments also work with a different total modulus as long as its exponent is p plus the number of residual bits, and $r,p-r$ both tend to infinity.

## 4. Testing a single coefficient

Let a function H on m bits, bounded by 1 in modulus, be accessible as above on a bounded number of ordinary translated intervals. Suppose each such value can be predicted with pointwise error at most $n^{-3}$ by a randomized binary polynomial of degree $d\le n^{1/2-\epsilon}$, with $m\asymp n$ and Boolean outputs. The same argument applies to a sign given by a binary polynomial exponent. If
$$
   L_m(h)=\sum_{i=0}^{m-1}\sin^2(\pi 2^i h/2^m)
                  \ \ge\ n^{1-\epsilon},
$$
then $|\widehat H(h)|=O(n^{-3})$.

Partition the full period into intervals each assigned to one of the covering translates, and pull them back to the accessible digits. This uses only boundedly many intervals, and the phase on each pulled-back interval changes by a constant factor of modulus one. Subdivide the m-bit period into cells fixed by the highest $\lceil 5\log_2 n\rceil$ bits and discard cells crossing the interval endpoints at total cost $O(n^{-5})$. For a remaining cell, [Parity (2)](PARITY.md) bounds the phase correlation under uniform remaining bits by
$$
        \exp\left(-\frac{L_m(h)-O(\log n)}{8d^2}\right)
                 \le\exp(-\Omega(n^\epsilon)).
$$
Here $d\ge1$, we lose the fixed bits and the shift by the least power of two above d. A binary value is half the difference of two signs. The estimate applies after fixing random coins, so errors are paid only in the initial substitution. No arithmetic translation is implemented by a circuit.

For descent $|\widehat H(3^K)|=|\widehat g(3^q)|\gg n^{-1/2}$. By [Rows](ROWS.md), for all but $o(N)$ lengths in $[N,2N)$ the lowest $\lfloor N/8\rfloor$ digits of $3^K$ have at least $\lfloor N/8\rfloor^{1-\epsilon/2}$ changes. Indeed K visits each exponent at most twice, in an interval covered by a bounded number of intervals of that bit length. Each change contributes at least $1/2$ to a separate summand of $L_m$. For large N the cost exceeds $n^{1-\epsilon}$. This contradicts the preceding bound. Summing by dyadic intervals gives the asserted density.

To handle randomized circuits of depth h and size S with pointwise error at most $1/3$, independently repeat $O(\log n)$ times and take the exact majority of the output bits to reduce the error below $n^{-3}/2$. This last Boolean operation has a binary polynomial of degree at most the number of copies. Replace gates within each copy by the randomized polynomials of [Parity §5](PARITY.md) at total additional error below $n^{-3}/2$. The degree is
$$
          O_h\big(\log n\,(\log(nS))^h\big).
$$
Thus log size at most $n^{1/(2h)-\epsilon}$ contradicts the degree conclusion, using a smaller exponent loss there. This proves (1).

Run **python3 -B peak.py** for the two finite inputs. The computations support the mesh and covering constants. They are not a formal check of the asymptotic proof.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
