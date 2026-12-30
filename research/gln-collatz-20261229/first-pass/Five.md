# Five phases and full chronological degree

**Proposed theorem, 29 December 2026.** The shortcut is
\(T(x)=x/2\) on even inputs and \(T(x)=(3x+1)/2\) on odd inputs.
Use the same rule on rationals of odd denominator, with parity taken on
the numerator. Logs below are binary unless marked otherwise.

## Statement

There are infinitely many pairs of positive coprime integers \((n,k)\)
with \(n-k\log_2 3\asymp 1/k>0\) in the sense of two positive
constant bounds. For each such sufficiently large pair there are
\(\exp(\Omega(k))\) distinct positive rational cycles up to rotation
with all of the following properties.

* The least shortcut period is \(5n\), the least odd period is \(p=5k\),
  and the total valuation is \(5n\). All states are between constant
  multiples of \(k^2\), with absolute constants.
* At intervals of \(n\) shortcuts the five states are
  \(x, x+13, x+9, x+4, x+7\) in that order.
* On the odd clock let \(x_i\) be the successive odd states and
  \(E_i\) the cumulative number of halvings from the first odd state.
  The monic minimal rational shift polynomial of \(V_i=2^{E_i}x_i\)
  is exactly \(f(X)=X^{5k}-2^{5n}\). Its degree is the full odd period.
* The common reduced denominator \(Q\) satisfies
  \[
    Q=2^n-3^k,\qquad
    \log_3 Q=(1-o(1))k,\qquad
    \frac{\log Q}{\log |f(3)|}\to\frac15.
  \]
  Even before selecting the many examples for this last limit, **every**
  member of the bounded-discrepancy family below satisfies
  \(Q\gg k^{25}\).

Consequently the entire factor
\[
 \frac{2^{5n}-3^{5k}}{2^n-3^k}
 =2^{4n}+2^{3n}3^k+2^{2n}3^{2k}+2^n3^{3k}+3^{4k}
\]
divides the usual closing numerator at every rotation. This factor has
about four fifths of the bits of the full closing determinant.
The surviving denominator rules out an integer cycle in this family.

The complete-divisor formula and the near-octave theorem of
[PR 220](https://github.com/GettysburgResearch/collatz/blob/330dc8f7f1f7e970ad52b2835bf151cc71e44030/research/astra-critical-rigidity-20261128/cycles/MINIMAL_RECURRENCE_DENOMINATOR.md)
are useful comparisons. That work gives examples with low chronological
degree and a lower bound under a much tighter width hypothesis.
Here the degree is full. Our constants allow a wide strip.
The construction extends the [two-phase idea of PR 226](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-closure-20261130/explorer_b/CONSECUTIVE_PHASES_CANCEL_THE_WHOLE_PLUS_FACTOR.md).
See also [PR 233 on sharp two-sheet examples](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/returns/SHARP.md).
All proofs below are self-contained apart from elementary continued
fractions, basic polynomial algebra and the finite computations given here.

## 1. A permutation shared by two blocks

Use the cyclic list \(d=(0,13,9,4,7)\) with indices modulo five.
The following table specifies a block by length \(a\), odd count \(b\),
intercept numerator \(c\) and a sample pair \(z,y\).

| Block | a | b | c | z | y |
|---|---:|---:|---:|---:|---:|
| I | 27 | 17 | 1334023736 | 26815128 | 25800700 |
| J | 30 | 19 | 12480152170 | 262444962 | 284081026 |

For each row and every \(i\), the ordinary integer input \(z+d_i\) goes
in \(a\) steps, with exactly \(b\) odd departures, to \(y+d_{i+1}\).
Moreover \(2^a y=3^b z+c\). Thus the affine formula of that path
sends \(u+d_i\) to
\[
          F(u)+d_{i+1},\qquad F(u)=(3^b u+c)/2^a .
\]
The equality is one of affine expressions. Legality at general inputs
will follow from the endpoint.

For a list of \(L\) blocks write \(n=\sum a, k=\sum b\), and
\(F_{\rm list}(u)=(3^k u+C)/2^n\). Composition concatenates the
corresponding paths and sends \(u+d_i\) to \(F_{\rm list}(u)+d_{i+L}\).
Suppose \(D=2^n-3^k>0\). Set \(x=C/D\). All five paths are legal
at \(x+d_i\). Indeed their endpoints have odd denominator, so each
last step inverted by \(v\mapsto 2v\) or \((2v-1)/3\) keeps odd
denominator and has exactly the requested parity. Equivalently, run
the numerator map at scale \(D\) as in [Packets.lean](Packets.lean).
Each intermediate real value is positive. Reduced denominators are
constant since \(D\) is coprime to six and the odd update cannot
cancel any factor of a reduced denominator dividing \(D\).
If \(L\equiv1\pmod5\), the five paths form a single closed trajectory.

## 2. The parameters and the size of the states

Take \(a_0\) copies of I and \(a_1\) copies of J. Write
\(\gamma=\log_2 3\), \(\beta=27-17\gamma>0\),
\(\omega=19\gamma-30>0\) and \(\tau=\beta/\omega\).
We will also use the fixed integers
\[
 \Delta=(3^{19}-2^{30})c_I+(2^{27}-3^{17})c_J
       =2\cdot3^{20}H,\quad H=26020549,\qquad M=30\varphi(H).
\]
Directly \(\gcd(H,2^{27}-3^{17})=\gcd(H,5077565)=1\).
The ratio \(\tau\) is irrational because \(\gamma\) is irrational and the
two coefficient rows have nonzero determinant. We use infinitely
many primitive pairs with
\[
 (a_0,a_1)\equiv(1,0)\pmod M,\qquad
 0<a_0\tau-a_1\asymp 1/(a_0+a_1).
\]
Here and below the order comparison in a chained inequality applies
to the positive difference.

For the construction take successive convergent vectors
\(v=(r,s), v'=(r',s')\), denominator first, with \(v\) below the
slope and \(v'\) above it. Then \(r'\ge r\),
\(1/(2r')<r\tau-s<1/r'\), and
\(0<s'-r'\tau<r\tau-s\).
The determinant is a unit. Choose \(u,v_0\) in the required residue
classes modulo \(M\) so that \(u v+v_0 v'\equiv (1,0)\).
Use \(1\le v_0\le M\), then \(u>v_0\) bounded and coprime to
\(v_0\). This is possible since the classes have no common factor
dividing \(M\), and for each other prime dividing \(v_0\) one can avoid
zero by the Chinese remainder theorem. There are only finitely many
classes. The desired vector is \(u v+v_0 v'\). Its error lies between
\((u-v_0)/(2r')\) and \(u/r'\) and its first coordinate is comparable
to \(r'\).

Now \(n=27a_0+30a_1,\ k=17a_0+19a_1,\ L=a_0+a_1\).
The determinant is three and \(k\equiv17\pmod{30}\), so
\(\gcd(n,k)=1\) and \(k\) is odd. We get \(L\equiv1\pmod 5\)
and \(\delta=n-k\gamma\asymp 1/L\). Euler's theorem gives
\(D\equiv2^{27}-3^{17}\pmod H\). Therefore \(\gcd(D,\Delta)=1\).

Order the blocks so that the number of J's in each prefix of length
\(j\) differs from \(ja_1/L\) by at most two. One choice is the
lower mechanical word with counts \(\lfloor ja_1/L\rfloor\).
Both letters have fixed positive limiting frequencies. In this word
the less frequent letter is isolated, so one can take a positive
fraction of disjoint unlike adjacent pairs, omitting the endpoints.
Swapping any chosen pairs preserves the discrepancy bound. Thus we
have \(2^{\Omega(L)}\) choices. For every cyclic interval the J-count
error is bounded by four, by periodic extension of prefix discrepancy.

Every product of slopes over a cyclic interval of at most \(L\)
blocks is bounded above and below by absolute positive constants.
Indeed its binary log is \(-j\delta/L+O(1)\) for interval length \(j\).
The translations \(c/2^a\) of the two blocks are fixed positive
constants. Consequently the translation of the list from any cyclic
cut is \(\Theta(L)\). Dividing by \(1-2^{-\delta}\asymp L^{-1}\)
shows that all corresponding base fixed points are \(\Theta(L^2)\).
Adding an offset and taking any of the at most 30 internal steps
preserves that estimate.

## 3. Every mode occurs

Let \(w_j\) be the state of this closed trajectory at shortcut date
\(j\), starting at \(x\), and let \(t_0\) be the first odd date.
For every \(j\ge0\) the first odd state at or after date \(jn\)
has odd index \(jk\), counting from zero. It is obtained by halving
\(x+d_{j\bmod5}\) until odd. These extra halvings cancel in the
unfolded sequence, giving
\[
        V_{jk}= 2^{jn-t_0}(x+d_{j\bmod5}).
\]
We have \(V_{i+5k}=2^{5n}V_i\) for all \(i\ge0\). The roots of
\(f\) are simple, so over the complex numbers \(V_i\) is a linear
combination of powers of those roots. Restricting to indices \(jk\)
and dividing by \(2^{jn}\) groups the roots by
\(\lambda^k/2^n=\zeta\), a fifth root of unity. The grouped coefficient
is nonzero at 1 by positivity and at all other fifth roots because
\(\sum_{j=0}^4 d_j X^j\) is not a multiple of
\(1+X+X^2+X^3+X^4\). Hence some root in every group is present.

Over the rationals the first group forms one irreducible factor of
degree \(k\). Indeed each nonempty monic rational factor has constant
term of absolute value \(2^{nm/k}\) for its degree \(m\), so \(k\mid m\).
In the remaining groups any root generates a field containing a primitive
fifth root of unity. Its degree is divisible by four and by \(k\), which
is odd. Thus the remaining degree-\(4k\) factor is irreducible too.
The rational minimal polynomial must therefore be all of \(f\).
A smaller odd period would give an annihilator of smaller degree.
The shortcut period is consequently \(5n\) as well.

## 4. A lower bound for every schedule

Write \(x_j\) here for the base fixed point at the cut after \(j\)
blocks, equivalently the fixed point of the rotated list. Each is a
physical state since all five phases occur. Their reduced denominator
is \(Q\). They are distinct. Indeed the base before a block of type
\(t\) is congruent to \(z_t\pmod{2^{a_t}}\), by the block equation
and the odd denominators on both sides. The two \(z_t\)'s differ
modulo \(2^{27}\). A given base therefore determines the block and
its successor base. A repeated base among the \(L\) cuts would give
a nontrivial periodic rotation of the list, impossible since the two
letter counts are coprime. This decoding also makes the initial base
different for different lists of the same length.

For any \(h\ge1\), a specified next \(h\) blocks constrain the
base to a single residue class modulo at least \(2^{27h}\).
Precisely, composing gives a denominator \(2^{\sum a}\) and odd
linear numerator coefficient, so the residue is unique modulo that
power of two. Multiplication by \(Q\) preserves this count. Thus
\[
          L\le 2^h(1+O(QL^2/2^{27h})).
\]
Choosing \(h=\lceil\log_2(QL^2)/27\rceil\) yields \(Q\gg L^{25}\).
In particular **none** of these schedules at sufficiently large sizes
closes over the positive integers.

## 5. Exact denominator for the mechanical order

Take the unswapped mechanical word. Its \(L\) rotations have at most
\(h+1\) different initial segments of length \(h\). Indeed their
partial counts are \(\lfloor ja_1/L+\alpha\rfloor\) for \(1\le j\le h\)
and some \(0\le\alpha<1\). There are at most \(h\) thresholds in
\(\alpha\). Take \(h=L-2\). Two different rotations agree that far,
so end in IJ and JI. Their intercept numerators differ by exactly
\(\pm 2^{n-57}\Delta\). Their gcds with \(D\) agree because the
reduced denominator is common. That gcd must divide the difference,
a unit modulo \(D\). This proves \(Q=D\) for an explicit ordering.

## 6. Exact denominator for exponentially many schedules

This adapts the gcd sieve of
[PR 211](https://github.com/GettysburgResearch/collatz/blob/4b44cded44af5bb7c3ce67fb16a70c898ad505d5/research/astra-reciprocal-rigidity-20261127/cycles/phase4/BLOCK_ALPHABETS.md).
Here the probability law consists only of independent swaps in a
bounded strip. The proof includes the required estimates.

Use all the disjoint IJ pairs of the lower mechanical word, ignoring
pairs touching either endpoint. The J-frequency tends to
\(\tau/(1+\tau)\in(0,1/2)\). Thus their start positions have
uniformly bounded gaps, including at the ends. Swap each by an
independent fair bit. Write \(G=\gcd(C,D)\) and \(G_*=\gcd(U,D)\)
for \(U\) uniform modulo \(D\). We claim that, for some \(c>0\),
\[
          d_{\rm TV}(G,G_*)\le \exp(-c\sqrt L).
\]

**Small moduli.** The random numerator is a fixed constant plus a
sum of independent bits times
\(w_j=\pm\Delta 2^{p_j}3^{q_j}\), where \(p_j\) is the length
before pair \(j\) and \(q_j\) the weight after it. The signs are
the same. Consecutive weights satisfy \(3^b w_{j+1}=2^a w_j\)
with \(a,b\) positive and bounded, by the bounded gaps.
For \(d>1\) dividing \(D\) and a nonzero frequency \(\xi\bmod d\),
let \(r_j\) be centered residues of \(\xi w_j\). None is zero.
If \(|r_j|,|r_{j+1}|<\eta d\) for a sufficiently small fixed
\(\eta>0\), then \(3^b r_{j+1}=2^a r_j\) over the integers.
Each such step increases the 2-adic valuation by at least one.
Thus every \(O(\log(2d))\) consecutive indices include a residue
of size at least \(\eta d\). Taking the product of the absolute
Fourier multipliers \(|\cos(\pi r_j/d)|\) and inverting gives
\[
   |\Pr(d\mid C)-1/d|\le C_1\exp(-c_1L/\log(2d)).
\]
The prefactor accommodates a final incomplete interval.

**Large primes.** For any sufficiently large prime \(p\mid D\),
freeze all swaps except whole pairs inside an interval of
\(h=\lfloor(\log_2 p)/100\rfloor\) blocks. This fits since
\(\log_2 D\le30L\), and leaves \(\gg h\) free choices of bits.
Their interval numerators are distinct by the full-list decoding
in §4 and smaller than \(2^{40h}<p\). For the size bound sum the
\(h\) contributions, each at most \(2^{34}2^{31(h-1)}\).
The full numerator is a fixed translate of the interval numerator
times a unit modulo \(p\). Thus \(\Pr(p\mid C)\ll p^{-c_2}\)
for an absolute \(c_2>0\).

**Truncation.** Put \(R=\exp(\alpha\sqrt L)\) with a sufficiently
small fixed \(\alpha>0\). Delete from \(D\) the prime powers of
primes above \(R\), giving \(D_s\). This changes either gcd with
probability \(O(L R^{-\min(1,c_2)})\), by a union bound.
For every \(d\mid D_s,\ d\le R\), compute the probability of
exact gcd \(d\) by imposing \(d\mid C\) and excluding \(dp\mid C\)
for each prime \(p\mid D_s/d\). Expand this inclusion-exclusion
in a fixed prime order. Stop a branch as soon as its current
divisor \(m=d\prod p\) first exceeds \(R\). It is \(\le R^2\).
The unexpanded term is bounded by \(\Pr(m\mid C)\), since all
remaining exclusions are indicators. The same holds for \(U\).
For fixed \(d\), the selected primes are determined by \(m\), so
each stopped term occurs at most once. The total cost of the
small-modulus errors at leaves and stops over all \(d\) is
\[
 O\big(R^4\exp(-c_1 L/\log(2R^2))\big)=O(e^{-c_3\sqrt L}).
\]
Writing \(\tau_0(m)\) for the number of divisors of \(m\), the
uniform part of the cost of stops is bounded up to a constant by
\[
 \sum_{m\mid D,\ m>R}\frac{\tau_0(m)}m
 \le R^{-1/4}\prod_{p\mid D}(1-p^{-3/4})^{-2}
 \le R^{-1/4}\exp(O(L^{1/4})).
\]
The last step uses only \(O(L)\) distinct primes and comparison
with the first \(O(L)\) positive integers. The same bound controls
the uniform probability of a gcd above \(R\), and normalization
now controls that tail for \(C\) as well. This proves the claim.

With \(B_0\) distinct primes in \(D\), the uniform probability
of gcd one is \(\varphi(D)/D\ge1/(B_0+1)\), by sorting the primes.
Hence exponentially many lists have \(Q=D\). Each cycle accounts
for at most \(5n\) initial bases. Finally \(D=2^n(1-2^{-\delta})\)
has log \(n-O(\log L)\), and similarly the full determinant has
log \(5n-O(\log L)\). This proves the stated ratio.

## Verification boundary

[Packets.lean](Packets.lean) checks the table, the lift on unrestricted
nonnegative integers and the arbitrary-list transport on an odd
numerator grid, including the scale \(2^n-3^k\). Sections 2–6 are
written proofs. The Python replay checks complete example cycles using
integer arithmetic. No theorem of the external GL project is used.
