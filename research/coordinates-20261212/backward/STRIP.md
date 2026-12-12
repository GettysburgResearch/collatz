# A one-sided real strip counts every ordinary exception

**PROPOSED written theorem.** We use the shortcut map
\(T(2m)=m,\ T(2m+1)=3m+2\) on positive integers. At positive odd
integers use its next-odd map
\[
  Sx=(3x+1)2^{-v_2(3x+1)}.
\]
Every positive start reaches an odd integer. Write \(E\) for the
positive odd starts never reaching 1 and \(D\) for the positive odd
starts tending to infinity. The question is whether \(E=\varnothing\).
This note gives exact tests for both \(E\) and \(D\). They leave a
pointwise estimate open.

The setting is the random affine series in [PR 231, TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md)
and the real law in [PR 232, REAL_TILT](https://github.com/GettysburgResearch/collatz/blob/f1732bb93e1f484f235c0ac648fceb9fd2826fd9/research/pointwise-20261212/recovered/REAL_TILT.md).
We use an independent real seed after the last observed gap. The
proof through §4 needs no results of either packet, no regularity
of the limiting random series and no predecessor lower bound.

## 1. The test

Choose independent gaps \(G_i\ge1\) of law \(\Pr(G_i=k)=2^{-k}\).
Use the maps \(F_k(v)=(3v+1)/2^k\), first gap outermost. For a
real random seed \(U>0\) independent of the gaps set
\[
 \begin{split}
 F_{G_1}\circ\cdots\circ F_{G_j}(v)&=\beta_j+A_jv,\qquad
 A_j=3^j2^{-\sum_{i\le j}G_i},\\
 B_j&=\beta_j+A_j U,\qquad Z_j=\beta_j\bmod 3^j .
 \end{split}
\]
Reduction of a dyadic rational modulo \(3^j\) uses the inverse of
its denominator. \(Z_j\) also gives the first j trits of the full
infinite series, since a further term is divisible by \(3^j\)
in the trits.

Let \(I=(a,b)\) with \(0<a<b<1\), and let \(0<h\le1\). Observe
only the event
\[
 \mathcal A_j(h) =
 \big\{\lfloor B_j\rfloor\text{ odd},\
       \lfloor B_j\rfloor\equiv Z_j\bmod 3^j,\
       \{B_j\}\in h I\big\}.
\]
Here \(\{B_j\}=B_j-\lfloor B_j\rfloor\). The orientation of the
strip and the odd flag are both useful. For its normalized mass
write
\[
                 P_j(h)=\frac{3^j}{h|I|}\Pr(\mathcal A_j(h)).
\]

For example take \(U\) with density \(g(u)=e^{-u}\) on \(u>0\).
For **any** \(3/4<q<9/10\) the identities are
\[
 \boxed{\displaystyle
       \lim_{j\to\infty} P_j(q^j)=\sum_{x\in E} e^{-x},
       \qquad
       \lim_{j\to\infty} P_j(1)=\sum_{x\in D} e^{-x}.}            \tag{1}
\]
In particular, the first zero test includes every additional
positive cycle, regardless of its length. Equivalently the
conjecture asks for \(\Pr(\mathcal A_j(q^j))=o((q/3)^j)\),
even just along a subsequence.

For \(U\) uniform on \((0,2K)\), \(K\) a positive integer, the
stronger conclusions are
\[
 \begin{split}
       2K P_j(q^j)&=\#(E\cap [1,2K)),\\
       2K P_j(1)&=\#(D\cap [1,2K))
 \end{split}                                                       \tag{2}
\]
for all sufficiently large j depending on K and the parameters.
No effective stabilization date follows. An optional restriction
to a subset of odd sources is implemented by supporting g on the
corresponding intervals \([x,x+1)\) and taking care at the right
edge in the limiting argument.

## 2. Exact finite identity

Put \(x_i=S^i x\) and
\[
      C_j(x)=3^j2^{-\sum_{i<j}v_2(3x_i+1)} .
\]
For **every** probability law \(\mu\) of U,
\[
   3^j\Pr(\mathcal A_j(h))
      =\sum_{\substack{x>0\\x\text{ odd}}}
             C_j(x)\, \mu\big(x+hI/C_j(x)\big).                  \tag{3}
\]
This is an identity of nonnegative sums. It applies even to a
singular real seed.

Indeed fix the gap word and a possible positive odd integer
\(m=\lfloor B_j\rfloor\). The trit condition says
\(x=(m-\beta_j)/A_j\) is an integer. Decode the inverse maps
successively, starting at m. At each step the remaining affine
identity in the trits gives the necessary division by three.
More explicitly \(m=F_k(z)\) with z the remaining word applied to
the integer x, so z is a dyadic rational. Since \(3z=2^k m-1\)
is integral and three is coprime to two, z is integral. It is
positive and odd because m is positive and \(k\ge1\). Thus k is
exactly \(v_2(3z+1)\) since m is odd. Inducting gives a unique
positive odd x with \(S^j x=m\) and the prescribed gaps read in
reverse order. Conversely each positive odd x gives exactly one
such pair of word and m. Without odd m the first decoded gap
could stop before reaching the next odd integer.

Now \(B_j-m=C_j(x)(U-x)\). The strip requires \(U>x\).
In particular the sum is finite for bounded seeds. The probability
of the prescribed word is \(2^{-\sum G_i}=C_j(x)/3^j\).
Multiplication and summation give (3).

For a density g this simplifies to
\[
             P_j(h)=\frac1{|I|}
              \int_I\sum_{x>0\ {\rm odd}} g(x+hu/C_j(x))\,du .    \tag{4}
\]
The factor \(C_j\) has cancelled the real Jacobian exactly.

## 3. Separating the two types of failure

Along every positive odd trajectory,
\[
      C_j(x)=\frac{x_j}{x}\prod_{i<j}\frac{3x_i}{3x_i+1}.           \tag{5}
\]
If \(x\in E\), each \(x_i\ge3\), so
\(C_j(x)\ge (3/x)(9/10)^j\). If \(x\notin E\), from its first
visit to 1 onward each additional multiplier is \(3/4\). Thus
\(q^j/C_j(x)\to0\) on E and tends to infinity off E, at the
stated q.

A bounded trajectory is eventually periodic. Its bounded odd
states make \(C_j(x)\to0\) by (5). An unbounded trajectory has
no repeats and tends to infinity. In this case
\(\sum_i 1/x_i<\infty\), as proved just below, so the product in
(5) is bounded away from zero and \(C_j(x)\to\infty\).

To verify the reciprocal sum, take all shortcut states in
\([X,2X)\) of one trajectory with no repeats, X dyadic and large.
Let \(r=\lfloor(\log_2 X)/2\rfloor\). Each r-bit parity word
specifies one class modulo \(2^r\). Indeed shifting an input by
\(2^r\) leaves its r bits unchanged and changes the output by
the odd integer \(3^k\) with k its odd count, hence switches the
next bit. By the binomial upper tail, the inputs with \(k>.60r\)
number \(O(Xe^{-c r})\) for some absolute \(c>0\). Every remaining
input has r-step output at most
\[
       2X(3^{.60}/2)^r+(3/2)^r=O(X^{1-\delta})
\]
for some \(\delta>0\), using the all-odd bound for the additive
term. These outputs are distinct on the trajectory. Divide the
two bounds by X and sum dyadically. This also bounds the sum over
the odd states. This packing argument is included to keep the
fixed-width test independent of analytic transfer results.

## 4. Reading the limits

For the exponential density the integrand in (4) is dominated
termwise by \(e^{-x}\). The dichotomies of §3 and dominated
convergence prove (1). The same proof works for any density g
with right limits \(g(x+)\) at odd x, tending to zero at infinity
and satisfying \(\sum_{x>0\ {\rm odd}}\sup_{t>x}g(t)<\infty\).
The resulting weights in (1) are \(g(x+)\).

For the uniform seed in (2), only \(x<2K\) occur. For each such
odd x the shift \(hu/C_j(x)\) eventually lies either entirely
below \(2K-x\) or entirely above it on I, since \(a>0\).
This proves the eventual exact values. In particular the input
can be a real seed on a bounded interval while the eligible
integer source is held fixed through all j.

The first unsupported step towards a solution is an upper bound
of the indicated little-oh size on this **specific** joint
event. Convergence in distribution of either marginal does not
give it. The concentration in the shift \(hu/C_j(x)\) when
a start avoids 1 explains why replacing the seed distribution
without a relative error estimate can lose the pointwise test.

## 5. Replay and evidence

[Strip.lean](Strip.lean) checks the trit decoding, uniqueness, affine
identity, both sides of the thin-strip separation and the resulting
ordinary convergence criterion. Its predicate
\(\texttt{seen}\) tests the existence of a gap word, a compatible
odd floor m and a real seed \(0<t<K\) putting the real mark in
\(m+q^j(a,b)\). For the floor interpretation take \(0<a<b<1\).
The Lean theorem also allows larger b as an offset test.
\(\texttt{uniform_decision}\) checks the simultaneous lower-edge
threshold for all odd x below every fixed K. The integrals and
reciprocal packing for the fixed-width test are written proofs.

[check_strip.py](check_strip.py) independently integrates the
uniform-seed strip by listing all possible finite gap words and
odd floors, then compares with (4) by following actual odd orbits.
For a successful observation \(x<2K\), (5) gives
\(C_j(x)\ge(3/4)^j/x\), hence the total clock satisfies
\(2^{\sum G_i}<2K\,4^j\). This bounds the enumeration. The finite
test covers \(1\le j\le7\), five caps, two intervals and three
widths including the failed endpoint \(q=3/4\). At that endpoint
the trivial cycle by itself can contribute forever.

With Lean 4.36.0 and Mathlib v4.36.0 on the import path, run here

~~~sh
lean -DwarningAsError=true Strip.lean
python3 -B check_strip.py
~~~

Local replay gave only `propext`, `Classical.choice`, `Quot.sound` on
the printed declarations. The Python check passed 210 exact
comparisons over 218903 word visits and both endpoint guards.
