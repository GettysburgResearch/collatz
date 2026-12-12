# Exact sums of carries have a strict penalty at positive drift

**PROPOSED written theorem.** For a fixed block length, the usual
binary congruence upper bound on a weighted four-word count admits
a strict exponential improvement when the **whole rational sum**
is prescribed and all four one-counts have positive conditional
drift. There is no separation or Subspace Theorem assumption in this
improvement. The gain obtained below may be very small.

For the shortcut map \(T(2j)=j,\ T(2j+1)=3j+2\), write a binary
word w in chronological order starting at position zero. Put
\[
 Q_k=\sum_{j<k} w_j,\qquad
 V(w)=\sum_{j<|w|}w_j 2^j3^{-Q_{j+1}},\qquad
 C(w)=3^{Q_{|w|}}V(w).
\]
Thus \(2^n T^n(x)=3^{Q_n}x+C(w)\) on the legal class for an n-word.
The reduced denominator of V is odd. Call a rational a binary unit
if its reduced numerator and denominator are both odd.

## 1. Upper bound

Take any fixed weight \(s>0\) and block length b. Define
\[
 A_b(s)=\sum_{a\bmod 2^b}
       \left(\sum_{x\bmod2^b}s^{Q_b(x)+Q_b(a-x)}\right)^2,
\]
where the counts are along physical shortcut paths from the displayed
residues. Use the following finite experiment.

* Choose four odd residues \(a_i\) and any residue u modulo \(2^b\).
* Sample four b-words with probability proportional to
  \(s^{\sum_i Q_b(w_i)}\) on the equation
  \(\sum_i a_i V(w_i)\equiv u\pmod{2^b}\).
  Divisions by odd integers are taken modulo \(2^b\).

Suppose there is \(p>\log_3 2\) such that **each** coordinate has
mean ones count at least pb in every experiment. Then there exist
\(D<\infty,\ 0<\tau<1\), depending only on b and s, such that for
all binary units \(a_1,\ldots,a_4\), all rational u and all lengths n,
\[
 \boxed{\displaystyle
 \sum_{\substack{|w_i|=n\\\sum_i a_i V(w_i)=u}}
      s^{\sum_i Q_n(w_i)}
      \ \le\ D\, \tau^n A_b(s)^{n/b}.}                            \tag{1}
\]
There is no restriction on real sizes, signs or relative scales of
the coefficients. In particular for fixed counts \(q_i\), use
\(a_i=\pm3^{q_i}\) to test any exact signed sum of the integer
carries \(C(w_i)\), retaining these counts by restriction.

The hypothesis holds for b=1 at \(s=1.92947\) with \(p=0.64\).
Indeed the two possible odd fractions are
\[
       \frac{s((1+s)^3\mp(1-s)^3)}
            {(1+s)^4\pm(1-s)^4}.
\]
It also holds at b=5 with the same s and \(p=0.65\).
[check_carry.py](check_carry.py) gives an integer certificate
for the two finite tests. This particular weight and the
four-factor argument come from
[PR 229, unrestricted interval estimate](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/FREE.md).
The new step controls the remaining real target after imposing
binary congruences.

## 2. Conditioning on the binary constraints

Read successive blocks of b letters. Given the current coefficients
and target, use exactly the experiment in §1 and replace
\[
      u\longmapsto \frac{u-\sum_i a_i V(w_i)}{2^b},
      \qquad a_i\longmapsto a_i 3^{-Q_b(w_i)}.                    \tag{2}
\]
The new target has odd denominator and the coefficients are still
binary units. A starting target of even reduced denominator makes
the exact equation impossible. Formula (2) follows from
\(V(wz)=V(w)+2^{|w|}3^{-Q_{|w|}(w)}V(z)\). The experiment is
always nonempty. Indeed the legal b-bit input residue for w is
\(-V(w)\bmod2^b\), with every residue occurring exactly once.
To see this, flipping the next unused bit of an input translates
the current state by an odd number and flips its parity, with no
change to earlier parities.

The normalizing sum in each experiment is at most \(A_b(s)\).
On the group modulo \(2^b\), the four factors in the convolution
are permutations of the weights \(s^{Q_b(x)}\) by multiplication
by units. Fourier inversion and Hölder bound its value at any u by
the fourth moment of the common Fourier transform, using normalized
counting measure on frequencies. Character orthogonality gives
exactly \(A_b(s)\). Therefore it suffices to bound the probability
of a zero remaining target after n letters by \(O(\tau^n)\).
For the final fewer than b letters use the same probability rule
with their own length. Their normalizing sum is bounded by a
fixed constant.

During a block one can instead update after each single letter.
A quadruple of bits is allowed exactly when its sum matches the
current u modulo 2. Every sequence of allowed choices through
the block is an outcome of the experiment, by (2). In particular
any prescribed such block, even when its letters are selected
adaptively inside it, has probability at least a constant
\(\delta>0\) independent of the state. There is no claim of
independence for the letters inside a block.

## 3. Large targets

Write \(M=\max_i |a_i|\), \(z=|u|/M\), recomputed at each block.
In one block let \(q_i\) count ones in coordinate i. For some small
\(\eta>0\) and some \(g<1\) uniformly over the experiments,
\[
       \mathbb E (2^b3^{-q_i})^\eta\le g\qquad(1\le i\le4).
\]
Indeed at zero the derivative in \(\eta\) is at most
\(b(\log2-p\log3)<0\), and there are only finitely many experiments.
Iterating conditional expectations gives, after B blocks,
\[
            \mathbb E(2^{bB} M'/M)^\eta\le 4g^B                  \tag{3}
\]
by the maximum bound. Choose B so \(\rho_1=2^\eta 4g^B<1\).
Set \(D_l=4(2^l-1)/3\), an upper bound for
\(\sum_i |a_i|V(w_i)/M\) through any l letters.
Put \(R=2D_{bB}\) and
\[
                 W(z)=\left(\frac R{\max(R,z)}\right)^\eta.
\]
For \(z>R\), after B blocks,
\(z'\ge zM/(2\cdot 2^{bB}M')\) by (2). Hence
\[
          \mathbb E W(z')\le\rho_1 W(z).                       \tag{4}
\]

## 4. Forcing exit from the bounded part

Suppose \(z\le R\), and choose a pivot i of maximal absolute
coefficient. For K letters give it only zeros. If the current
parity constraint is odd, take ones in all three remaining
coordinates. If it is even, take two ones there, assigning the
omitted coordinate by the date modulo three. Each of these
coordinates then has at least \(\lfloor2j/3\rfloor\) ones in
each initial j letters. For any word with this lower bound,
\[
        V(w)\le\sum_{l\ge0} 7(8/9)^l=63,                         \tag{5}
\]
by grouping the positions \(3l,3l+1,3l+2\). Therefore after K
letters the pivot coefficient is unchanged, the other coefficients
are at most \(M3^{-\lfloor2K/3\rfloor}\) in magnitude, and
the new target has magnitude at most \(2^{-K}(R+189)M\).
Choose K a multiple of b so large that
\[
            2^{-K}(R+189)+189\cdot3^{-\lfloor2K/3\rfloor}
                    \le1/6 .                                     \tag{6}
\]

Now give all four ones at each even constraint and three ones
at each odd constraint, using a rotating omitted coordinate
according to the date modulo four. Start the rotation away from
the pivot so its first bit is one. Every arm has at least
\(\lfloor3j/4\rfloor\) ones in each prefix of this second stage.
Hence (5) applies again. The pivot contributes at least \(M/3\)
in magnitude with its own sign. By (6) the incoming target and
all other terms can cancel at most \(M/6\). After L letters of
this stage,
\[
              z'\ge \frac{3^{\lfloor3L/4\rfloor}}{6\cdot 2^L}.
\]
Choose L a multiple of b large enough to make this at least
\(2R\), possible because \(27>16\). The constructed word has
probability at least \(\delta^{(K+L)/b}\). Thus for
\(z\le R\), after K+L letters,
\[
     \mathbb E W(z')\le 1-\delta^{(K+L)/b}(1-2^{-\eta})
                    =\rho_2 W(z),\qquad \rho_2<1 .                \tag{7}
\]

## 5. Concluding and applying the estimate

Set \(J=\max(bB,K+L)\) and \(\tau=\max(\rho_1,\rho_2)^{1/J}\).
By induction on n, the probability of an exact target is at most
\(D'\tau^n W(z)\). For \(n<J\) an exact word requires
\(z\le D_J\), so one can take
\(D'=\tau^{-J}/W(D_J)\). For \(n\ge J\) use (4) or (7) according
to the current z. The number l of letters used is a multiple of b
and at most J, so the expectation factor is at most \(\tau^l\)
and the remaining experiment has the correct alignment.
Section 2 now proves (1).

In particular, in the fourth moment of one length-L chunk in
PR 229, fix a maximizing suffix length d, its ones count h
and the complete chunk total q. For each prescribed signed
integer sum of the four carries, reduction modulo \(2^{L-d}\)
bounds the weighted mass of the prefixes at weight t by
\(O(A_5(t)^{(L-d)/5})\), with q and h fixed. Once those
prefixes are selected, the exact signed suffix carry is fixed.
Equation (1) at \(s=1.92947\) bounds the remaining weighted
count by
\[
                  O\big((t/s)^{4h}\tau^d A_5(s)^{d/5}\big).
\]
This gains \(\tau^d\) over the congruence calculation. It does
not give this improvement on a bare congruence with no real
target, or on d=0. No fixed positive orbit is excluded by
this estimate alone.
