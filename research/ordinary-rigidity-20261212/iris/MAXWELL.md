# Exact class-size law for the finite physical affine walk

**Proposed written theorem.** Use the joint real and ternary walk of
[Weaver 19, §§2–6](https://rstation.ai/problems/collatz/papers/19/v2).
Let \(m\) be Lebesgue measure times additive Haar probability on
\(\mathbb R\times\mathbb Z_3\), let \(D=[0,1)\times\mathbb Z_3\),
and use the two affine maps
\[
                 f_b(v)=(3^b v+b)/2,\qquad b=0,1,
\]
on both coordinates. Write \(f_w\) for a chronological composition
and put
\[
           M_n=\sum_{w\in\{0,1\}^n}{\bf1}_{f_w(D)},\qquad
           S_n=\{M_n>0\}.
\]
The probability measure \(M_n\,dm\) is the endpoint law of n
independent fair physical bits from a uniform point in D, since both
maps have product Jacobian \(1/2\).

Under that probability, \(M_n/\sqrt n\) converges to the law on
\(x>0\) with density
\[
                         \frac4{\sqrt\pi}x^2 e^{-x^2}.              \tag{1}
\]
All real moments of orders strictly greater than \(-3\) converge.
In particular, for **every real** \(p>-2\),
\[
  \boxed{\displaystyle
    n^{(1-p)/2}\int_{S_n} M_n^p\,dm
                \longrightarrow \frac{2}{\sqrt\pi}
                                  \Gamma((p+2)/2).}                \tag{2}
\]
At \(p=0\) this gives \(m(S_n)\sim 2/\sqrt{\pi n}\). Under uniform
probability on \(S_n\) the scaled multiplicity converges to the
Rayleigh density \(2x e^{-x^2}\). The posterior entropy of the
word given the endpoint, in nats, is
\[
         \frac12\log n + 1-\log 2-\frac12\gamma_{\rm Euler}+o(1).
                                                                    \tag{3}
\]
In (2) the normalized expressions tend to infinity for \(p\le-2\).

The class representation and order-of-magnitude estimates for
positive moments and support volume are in Weaver 19. The inputs
here include the finite-dimensional joint limit from
[PR212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
This limit immediately suggests the positive moments. To determine
the support constant and negative powers one must also control
atypically small classes. We prove a bound uniform down to the
one-element scale by testing three arms at successively larger
physical times. No assumption that finite classes are intervals
is used.

## 1. Exact class at a random endpoint

Take a seed \((x,z)\in D\) and an independent Haar
\(U\in\mathbb Z_2\). Generate w using the first n parities of
the shortcut iterates of U. Its bits are independent and fair
by bijection on parity prefixes. For each \(d\in\mathbb Z\) choose
the unique \(h_d\in\mathbb Z[1/3]\) for which
\[
              \sigma_d(v)=3^d v+h_d,\qquad
              (\sigma_d(x),\sigma_d(z))\in D .
\]
For \(d\ge0\) take \(h_d=-\lfloor3^dx\rfloor\).
For \(d=-e<0\) take \(h_d=j/3^e\) with
\(0\le j<3^e,\ j\equiv-z\bmod 3^e\). Uniqueness follows since
two choices differ by an integer by ternary integrality and then
by less than one in the real norm.

Use the dyadic arms \(U_d=\sigma_d(U)\), each marginally Haar,
with initial grades d. At date t write \(Q_d(t)\) for the number
of odd departures of arm d and \(G_d(t)=d+Q_d(t)\). Two arms fuse
when their states and grades agree, an event persistent afterwards.
If
\[
             C_t=\{d: U_d\text{ has fused with }U_0
                                   \text{ by date }t\},
\]
then at the sampled endpoint
\[
                         M_n(f_w(x,z))=|C_n|.                      \tag{4}
\]
Here and below a map on a pair acts componentwise.

Indeed \(f_w(v)=(3^qv+c)/2^n\) with \(q=Q_0(n)\) and integer c.
If another word \(w'\), with count \(q'\), covers the endpoint,
its inverse coordinate is
\(3^{q-q'}v+(c-c')/3^{q'}\). Therefore it is \(\sigma_{q-q'}\).
Since \(f_{w'}(\sigma_{q-q'}(U))=f_w(U)\in\mathbb Z_2\), all
bits of \(w'\) are the true parities on that arm. This follows
also by applying the two inverse branches \(2y,(2y-1)/3\),
which always give the indicated parity. The grades agree as
well, and for each d there can be only one such word. Conversely
a fused arm gives the affine identity \(f_{w'}\sigma_d=f_w\)
since the slopes agree and the values agree at U. Thus it gives
a covering word. This proves (4) for each seed.

For finitely many arms, write all as functions of the
least-indexed arm \(U_a\). Then
\[
                 U_d=3^{d-a}U_a+c_d,\qquad
                 c_d\in\mathbb Z,\quad |c_d|\le 1+3^{d-a}.
                                                                    \tag{5}
\]
The integrality follows as above by the two maps taking the
ternary seed into \(\mathbb Z_3\), and the bound from the real
unit interval. All dyadic prefixes of a given length of \(U_a\)
and U determine one another.

## 2. The positive moments

Fix a finite collection \(d_i/\sqrt n\to u_i\), including zero.
By (5) all relative grades are nonnegative and all offsets have
logarithm \(O(\sqrt n)\). Thus the joint grade and true-fusion
limit of PR212 applies uniformly in \((x,z)\), by taking any
sequence of seeds. The limiting motions start at \(2u_i\), up
to common translation, each of variance rate one. They are
independent up to meetings and coalesce at meetings. The joint
fusion assertion follows from the stopped brackets and first
resonance times in that proof, since true fusion lags each first
resonance by \(o_{\Pr}(n)\) on a bounded scaled horizon. A finite
union suffices, and a positive fixed time is not a meeting-time
atom. Alternatively the indicators of terminal counted fusion
can be recovered jointly from the terminal scaled grade vector
using a vanishing neighborhood of equality and the pair limits.

Consequently the probability that all these arms belong to \(C_n\)
tends to
\[
                   \operatorname{erfc}(\max_i u_i-\min_i u_i).
\]
Indeed all limiting paths have joined if and only if the two
extremes have joined, and the latter probability is given by
reflection for the difference of two independent Brownian motions.
For a single d the event \(d\in C_n\) forces the difference of
the two counts to equal d. The binomial tail bound on each
marginal gives
\[
                        \Pr(d\in C_n)\le 4 e^{-d^2/(2n)}.          \tag{6}
\]
Integrate the joint limits in the moment expansion of
\((|C_n|/\sqrt n)^k\) for positive integers k, using (6) at
the largest absolute index for domination. Equivalently treat
the sums as integrals of step functions of mesh \(1/\sqrt n\).
The volume of k-tuples on the line whose range including zero is
at most r is \((k+1)r^k\). If zero is the minimum the volume is
\(r^k\); otherwise fix one coordinate to be minimum in \([-r,0]\)
and let all others vary through an interval of length r.
The limiting moment is therefore
\[
   k(k+1)\int_0^\infty r^{k-1}\operatorname{erfc}(r)\,dr
      =\frac{2}{\sqrt\pi}\Gamma((k+3)/2).
\]
These are the moments of (1), which is determined by its
moments by its exponential tails. This proves weak convergence
and all positive real moments.

## 3. The small-class bound

We claim that for each \(0<p<3\) there is a finite \(A_p\) with
\[
       \Pr\{|C_n|<s\}\ \le\ A_p(s/\sqrt n)^p
                      \qquad(1\le s\le\sqrt n).                    \tag{7}
\]
The estimate is uniform in the seed. It is enough to take
integer s, by rounding up and adjusting the constant.

Fix an integer K large, a power \(B=K^\eta\) with
\(0<\eta<1\), and put \(t_j=(sK^j)^2\) for \(j\ge0\).
Choose two integer indices \(d_j^+,d_j^-\) independently and
uniformly in
\[
   [B\sqrt{t_j},2B\sqrt{t_j}],\qquad
   [-2B\sqrt{t_j},-B\sqrt{t_j}]
\]
respectively, independently at all j and independently of U.
Write \(A_j\) for the event that neither chosen arm at j has
fused with the center by time \(t_{j+1}\). Conditional on U,
if \(|C_n|<s\), each choice at j avoids \(C_n\) with probability
at least \(1-2/(BK^j)\). For \(B\ge8\) and \(K\ge2\) the
product of the squares of these bounds over all j is bounded
below by an absolute positive constant. By persistent fusion,
it suffices to prove a bound of the order in (7) for the event
that all \(A_j\) with \(t_{j+1}\le n\) hold.

We now **fix** all these choices, with estimates uniform in
them, and use the filtration \(\mathcal F_t\) of the first t
dyadic bits of U. At \(t=t_j\), call the three selected grades
good when
\[
          |Q_d(t)-t/2|\le (B/4)\sqrt t
                     \quad (d=0,d_j^+,d_j^-).
\]
There is also an exceptional event \(E_j\in\mathcal F_t\) of
probability \(O(e^{-c\sqrt t})\) such that on good grades outside
\(E_j\), uniformly for all sufficiently large t at fixed K and B,
\[
              \Pr(A_j\mid\mathcal F_t)\le C(B/K)^3.               \tag{8}
\]
Here C is absolute. We give the state check for (8).

Use the source \(U_a=r+2^t v\) of (5) at \(a=d_j^-\),
where \(0\le r<2^t\) is fixed and v is fresh Haar. Let
\(e_d=d-a,\ K_d=e_d+Q_d(t),\ P=\min K_d\) over the three
arms. Their current states are
\[
          3^{K_d}v+2^{-t}3^{Q_d(t)}(3^{e_d}r+c_d)+D_d
\]
where \(D_d\) is the real affine offset from the true parity
prefix on that arm. Each offset separately has a uniformly
bounded moment of any order \(0<\xi<1\), by the recursion
\(D'=(3^bD+b)/2\), fresh fair bits on that arm, and
\((1+3^\xi)2^{-\xi-1}<1\). Exclude as \(E_j\) the event that
any \(D_d>e^{\sqrt t}\). Use the fresh Haar variable
\[
                   v'=3^P v+\lfloor 3^P r/2^t\rfloor .
\]
The three states now have slopes \(3^{K_d-P}\) and integer
offsets of absolute value at most
\[
              3^{K_d-P}+2^{-t}3^{Q_d(t)}|c_d|+D_d .
\]
Integrality follows by evaluating the earlier formula at
\(v=0\), since the current states on that lift are integers.
On good grades outside \(E_j\) the log offsets are
\(O_B(\sqrt t)\), using (5) and \(3^{1/2}<2\).

Apply PR212 through the next \((K^2-1)t\) dates. The ordered
grades have neighboring gaps between \((B/2)\sqrt t\) and
\(3B\sqrt t\). Along any subsequence with these gaps divided
by \(\sqrt{(K^2-1)t}\) tending to \(a',b'\), the limiting
chance of the middle arm avoiding both others is
\[
           1-\operatorname{erfc}(a')-\operatorname{erfc}(b')
                             +\operatorname{erfc}(a'+b').
\]
This is inclusion-exclusion and the extremal characterization
of simultaneous fusion in the limit. The constant and linear
terms cancel, so the expression is \(O((B/K)^3)\), with an
absolute constant. Subsequence compactness now gives (8).
It is important that K and B stay fixed in this use of the
limit theorem.

## 4. Paying for atypical grades with a moment

For any fixed large integer r and \(t=t_j\) put
\[
 Z_j(d)=\frac{|Q_d(t)-t/2|}{\sqrt t},\qquad
 V_j=1+Z_j(0)^r+
         \sum_{\ell\ge j}2^{j-\ell}
            (Z_j(d_\ell^+)^r+Z_j(d_\ell^-)^r).
\]
It is harmless to choose the extra indices beyond the horizon.
Each arm has fair fresh bits marginally conditional on the
common dyadic prefix. For any fixed \(b>1\) this gives, by
the binomial moment bounds and the triangle inequality in
conditional \(L^b\),
\[
 \mathbb E[V_j^b]\le C_{r,b},\qquad
 \|V_{j+1}\|_{L^b\mid\mathcal F_t}
             \le C_{r,b}\big(1+K^{-r}V_j\big).                    \tag{9}
\]
In fact each next deviation is bounded by the old deviation
divided by K plus the absolute normalized fresh fluctuation.
The weight on a future index at most doubles. No joint
independence of the arms is asserted.

On bad grades \(V_j\ge (B/4)^r\). Combine (8), (9) and
conditional Hölder. Outside \(E_j\), the result is
\[
 \mathbb E[{\bf1}_{A_j}V_{j+1}\mid\mathcal F_t]
   \le C_{r,b}'\big((B/K)^{3(1-1/b)}+B^{-r}+K^{-r}\big)V_j .
\]
Take \(\eta\) small and b large so that
\(3(1-\eta)(1-1/b)>p\). Next take r with \(\eta r>p\),
and finally K sufficiently large. The coefficient is then at
most \(K^{-p}\). These choices are independent of s and n.
If \(L_j=\mathbb E[{\bf1}_{A_0\cap\cdots\cap A_{j-1}}V_j]\),
the previous events are known by time \(t_j\). The exceptional
part has unconditional cost \(O_{r,b}(e^{-c'\sqrt{t_j}})\)
by Hölder. Hence
\[
                     L_{j+1}\le K^{-p}L_j+C e^{-c'sK^j}
\]
once \(t_j\) is sufficiently large. The bounded number of
initial indices are covered by (9). Iteration gives
\(L_j\le C_p K^{-jp}\) uniformly for \(s\ge1\). Choose j
largest with \(t_j\le n\) and use \(V_j\ge1\). Averaging over
the auxiliary index choices proves (7).

## 5. Reading the limits

Since the weak limit (1) has a cubic lower tail, its moments
are finite exactly for orders greater than \(-3\). Estimate
(7) gives uniform integrability at each such negative order,
by taking p strictly larger than its magnitude. This proves
(2), also giving divergence at and beyond the boundary by
truncation in the weak limit. Weighting by the reciprocal
multiplicity and normalizing gives the asserted Rayleigh law.
Each covering word has the same posterior weight by the
Jacobian computation. Thus the entropy is
\(\mathbb E\log M_n\), where the expectation is under the
endpoint law. Uniform integrability of the centered logarithm
follows from both tails. The limit of the centered expectation
is the derivative of \(2\Gamma((k+3)/2)/\sqrt\pi\) at zero,
giving (3) by the usual half-integer gamma identities.

These statements concern finite-seed endpoint laws. They do
not turn a sampled multiplicity bound into a pointwise bound
for an ordinary integer orbit.
