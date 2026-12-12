# Spatial separation of predictable shifts and a common quadratic field

**Proposed written theorems.** Consider a primitive odd Collatz cycle
\[
  2^{a_i}x_{i+1}=3x_i+1,\quad x_i\in\mathbb N\text{ odd},\quad
  a_i\ge1,\quad s=\min x_i,\quad x_i<4s.
\]
Use p for the least odd period, \(\gamma=\log_2 3\),
\(e=\sum_{i=0}^{p-1} a_i-p\), and let \(c_i=2\) for \(x_i<2s\),
1 otherwise. Let I be a uniform date modulo p. Write
\[
 N=\lceil\log_3 p\rceil,\qquad U_l(n)=(c_{I+l+t})_{0\le t<n},
 \qquad d(l)=\frac{H(U_l(N)\mid U_0(N))}{N}.
\]
Logs and entropies are binary. Put
\[
         h_l=le\bmod p\in[0,p),\qquad \lambda_l=2^{h_l/p}.
\]

**A. Packing.** For fixed \(0<\epsilon<1\), for every sufficiently
large cycle as above,
\[
 \begin{split}
   0<\|le/p\|\le p^{-\epsilon}&\quad\Longrightarrow\quad
                               d(l)\ge\epsilon/512,\\
   \#\{l\bmod p:d(l)<\epsilon/1024\}&\le p^\epsilon .
 \end{split}                                                       \tag{1}
\]
The norm symbol here means distance to the nearest integer.
The same two assertions hold for the native valuation tape in
place of c. For any fixed positive u, (1) holds also when
replacing N by u, for all sufficiently large cycles depending
on u. In fact the packing proof can use a common exceptional
set in the limiting assertions. Compare [ConditionalMoves](ConditionalMoves.md)
for several conditioning words and more general segments.

**B. Arithmetic restriction.** Along any sequence with \(p\to\infty\)
take any sets \(L_p\) of lags with \(\sup_{l\in L_p}d(l)\to0\).
The sets can grow with p. For all sufficiently large p in this
sequence there is one field \(K_p\), either the rationals or a
real quadratic field, and positive \(\alpha_l\in K_p\) for
\(l\in L_p\), satisfying uniformly
\[
 \begin{split}
   \operatorname{ht}(\alpha_l)&\le p^{o(1)},\\
   |\alpha_l-\lambda_l|&\le p^{-17/20+o(1)},\\
   |\alpha_l-\lambda_l|&\le p^{-17/10+o(1)}
                   \qquad\text{if }\alpha_l\notin\mathbb Q .
 \end{split}                                                       \tag{2}
\]
Height here means the maximum absolute coefficient of the primitive
irreducible polynomial over the integers. Moreover
\[
     \frac{\alpha_l\alpha_m}{\alpha_{l+m}}
              =2^{\lfloor(h_l+h_m)/p\rfloor}
          \quad(l,m,l+m\in L_p).                                  \tag{3}
\]
The addition of lags is modulo p. In particular **no shift of any
fixed order \(r\ge3\)** can have \(d(l)\to0\). The bounds in (2)
are simultaneous restrictions on the *same* field, including
when the individual approximants could have been square roots
of different rationals.

One may use the native tape or assume the conditional entropies
per date tend to zero on words of lengths \(1\le u\le N\) in B.
In (1) and B one may also supply the conditioning tape with
\(o(N)\) extra symbols at the ends when using length N.
Neither the identity shift nor an exact half-turn is excluded by
B. Nor does B exclude all unbounded-order shifts.

## 1. Geometry and entropy

We use the rank rotation and strict convexity of
[ORDER](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/orbit/ORDER.md)
and the polynomial packet theorem of [PolynomialPackets](PolynomialPackets.md).
The external exponent input, used ineffectively, is
\(\mu(\log_2 3)\le3\) as stated in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079).
Its reported formalization has not been replayed here. We recall
the consequences in the notation needed.

Write \(Y_{r_i}=c_i x_i\) for the lift of the odd state at date i,
with \(r_i\) its zero-based rank in increasing order. Then
\[
 \begin{gathered}
   r_{i+1}=(r_i+e)\bmod p,\quad \gcd(e,p)=1,\qquad
   b_i=1+\lfloor(r_i+e)/p\rfloor,\qquad
   a_i=b_i+c_{i+1}-c_i,\\
   2^{b_i}Y_{r_{i+1}}=3Y_{r_i}+c_i,\qquad
   Y_r=2s\,2^{r/p}+O(p)\quad (0\le r<p),\qquad s\le p^{3+o(1)} .
 \end{gathered}                                                    \tag{4}
\]
The last estimate follows from \(0<1+e/p-\gamma\ll1/s\)
and the exponent bound. Extend \(Y_{r+p}=2Y_r\).

The winding word b on n consecutive departures has at most \(n+1\)
possibilities by cutting the starting rank phase at the wrap
points. A winding one is followed by a two, and the tags on that
pair are among \(11,12,22\). Pair the ones with their successors,
dropping an incomplete pair at the end. For \(n=O(\log p)\), there
are \((2-\gamma)n+O(1)\) such pairs and \((2\gamma-3)n+O(1)\)
remaining singles by (4). Thus
\[
   H(U_0(n))\le h n+O(\log(n+1)),\qquad
   h=(2-\gamma)\gamma+2\gamma-3<0.829 .
                                                                    \tag{5}
\]
Given the winding, one initial tag converts an n-word of native
valuations into the corresponding tag word, and one final tag
suffices in the reverse direction. Hence changing the tape at
length N changes the conditional entropy by \(O(\log(N+1))\).

By stationarity \(d(-l)=d(l)\), and \(d(l+m)\le d(l)+d(m)\)
by conditioning through \(U_l(N)\). The same properties hold
on any one word length and for the native tape. For \(u\le n\)
cover a word of length n by \(\lceil n/u\rceil\) words of length u,
allowing a final overlap. Conditional entropy at n is at most
that many times conditional entropy at u by subadditivity and
stationarity. This also explains the shorter-length and extra
conditioning assertions once the length-N claims have been shown,
with the strict slack in the packing estimate below. The extra
symbols cost \(o(N)\) bits since \(a_i\le3\).

## 2. Packing from short rank displacements

By symmetry take \(0<H=h_l\le p^{1-\epsilon}\). Let q be the
least power of three at least \(2/\epsilon\) and set \(m=64q\).
Use a packet \(Y_{r_I+jH}\) for \(0\le j<m\). Exclude the starts
for which some translated rank \(r_{I+t}+jH\) is outside the
fundamental range \(0,\ldots,p-1\) at some date \(-J\le t\le n\),
where
\[
          J=\lceil\log_3(8s)\rceil+4,\qquad n=N+C_q
\]
and \(C_q\) is a sufficiently large fixed integer. This costs
a fraction \(O_q(p^{-\epsilon}\log p)=o(1)\). On the remaining
starts the windings are common across the packet over this
whole time interval.

Put \(\Delta V_j=V_{j+1}-V_j\). By (4),
\[
 \left|\Delta^{q+1}Y_{r_I+jH}\right|
       \ll_q s(H/p)^{q+1}+p=O_q(p).
\]
Indeed the geometric term picks up
\((2^{H/p}-1)^{q+1}\), and \((q+1)\epsilon>2\).
Choose \(C_q\) so that \(3^n/2\) exceeds twice the bound.
If two retained starts have equal packet tag words on the n
departures and equal calendars from \(-J\) through \(n-1\),
their column differences are all divisible by
\(2^{\sum_{t<n} b_{I+t}}\ge 3^n/2\), by subtracting the affine
updates. Consequently their \((q+1)\)-st differences agree.
By PolynomialPackets §3 this identifies the starting rank.
That argument uses the triangle mask in the past to make the
polynomial difference of the two lists constant, and strict
rank convexity to force the two ranks equal.

It follows by conditioning on the retained starts and paying
\(O(\log(J+n+1))\) for the calendar that the m words together
have entropy at least \((1-o(1))\log p\). Shortening them to N
costs only \(m C_q=O_q(1)\) bits. But conditioning each word
after the first on its immediate predecessor bounds this entropy
by \(H(U_0(N))+(m-1)Nd(l)\). Thus
\[
       d(l)\ge \frac{\gamma-h-o(1)}{64q-1}>\epsilon/512
\]
eventually, since \(q<6/\epsilon\) and \(\gamma-h>3/4\).
The margin is strict for every fixed \(\epsilon\). The bound
transfers to the native words and fixed lengths by §1.

Two lags with \(d(l)<\epsilon/1024\) have difference of cost
below \(\epsilon/512\). Their distinct rank displacements must
therefore be separated by more than \(p^{1-\epsilon}\) around
the circle of circumference p. This proves (1).

## 3. Integer vectors close to a geometric progression

Fix
\[
                  \rho=37/20,\qquad n=\lceil\rho\log_3 p\rceil .
\]
Here \(\rho h<\gamma\). In this section consider the sets \(L_p\)
in B. For each \(l\in L_p\), write \(\lambda=\lambda_l\). Take
integers \(m\to\infty\) so slowly that
\[
 m^2\sup_{l\in L_p} d(l)=o(1),\qquad m\log\log p=o(\log p).
\]
We can find two distinct launches i and \(i'\) with identical
tag words of length n at shifts \(0,l,\ldots,ml\), and with
identical winding words at those shifts. Also require equality
of the integers
\[
          g_j=\lfloor(r_i+j h_l)/p\rfloor\qquad(0\le j\le m)
\]
at the launches. Indeed the total entropy of these records is
at most
\[
         hn+O(\log n)+ 2mN d(l)+O(m\log(n+1))<\log p .
\]
For the conditional cost use the preceding column and the
two overlapping length-N words from §1. Each floor takes at most
two values. This proves a collision for uniform I.

Set \(Q=2^{\sum_{0\le t<n}b_{i+t}}\asymp p^\rho\). In each
column the two fundamental lifts differ by a multiple of
\(2^{B_j}\), where \(B_j=\sum_{0\le t<n} b_{i+jl+t}\).
The unwrapped difference
\[
             D_j=Y_{r_i+j h_l}-Y_{r_{i'}+j h_l}
\]
is therefore divisible by Q. In detail \(B_j\) can differ from
the reference sum by at most one, and
\[
        B_j+g_j=\sum_{0\le t<n}b_{i+t}
                         +\lfloor(r_{i+n}+j h_l)/p\rfloor .
\]
Thus \(u_j=D_j/Q\) are nonzero integers. The height estimate in
(4), including the wrap multiplier bounded by \(2^m=p^{o(1)}\),
gives
\[
     |u_j|\le p^{3-\rho+o(1)},\qquad
     |u_j-u_0\lambda^j|\le p^{1-\rho+o(1)}
                                     \qquad(0\le j\le m).         \tag{6}
\]

We will also use a pair of launches for **two** specified lags
\(l,k\in L_p\), using the four shifts \(0,l,k,l+k\).
The identical entropy argument works since the sum lag has
cost at most \(d(l)+d(k)\). This time unwrap with displacements
\(0,h_l,h_k,h_l+h_k\), including the last displacement as
written even when it is at least p. The proof of (6) gives
a nonzero integer q and three more integers forming a vector
\[
         (q,u,v,w)=q(1,\lambda_l,\lambda_k,\lambda_l\lambda_k)
                                      +O(p^{1-\rho+o(1)}),\qquad
                    |q|\le p^{3-\rho+o(1)} .                      \tag{7}
\]
The bounds in (6) and (7) hold uniformly in the chosen lags.

## 4. A recurrence of order at most two

Form the matrix with rows \((u_j,u_{j+1},u_{j+2})\),
\(0\le j\le m-2\). Every three-row determinant vanishes. Indeed
subtract \(\lambda\) times the first column from the second
and \(\lambda^2\) times the first from the third. By (6) the
absolute determinant is at most
\[
                       p^{5-3\rho+o(1)}=o(1)
\]
and it is integral. There is a nontrivial rational linear
recurrence on the indicated interval.

If the ratios \(u_{j+1}/u_j\) are constant on \(1\le j<m-1\),
write that rational number as \(\alpha\). Its height is \(p^{o(1)}\)
by taking the \((m-2)\)-nd power and using (6) and nonvanishing.
Also \(|\alpha-\lambda|\le p^{1-\rho+o(1)}\), as required.

Otherwise every nontrivial recurrence has nonzero coefficients
on both ends, since loss of either end would give constant
ratios in the interior. Write one as
\[
             u_{j+2}=B u_{j+1}-A u_j,\qquad A\ne0 .
\]
Then \(d_j=u_j u_{j+2}-u_{j+1}^2\) satisfies
\(d_{j+1}=A d_j\). In particular \(d_0\ne0\). Let
\(M=\left(\begin{smallmatrix}0&1\\-A&B\end{smallmatrix}\right)\).
For \(t=m-2\) one has
\[
 M^t=\begin{pmatrix}u_t&u_{t+1}\\u_{t+1}&u_{t+2}\end{pmatrix}
       \begin{pmatrix}u_0&u_1\\u_1&u_2\end{pmatrix}^{-1}.
\]
This bounds every numerator and denominator in the characteristic
polynomial of \(M^t\) by \(p^{O(1)}\).

Both roots of \(X^2-BX+A\) have height \(p^{o(1)}\).
For a rational root this follows by taking its t-th power, which
is a root of that last characteristic polynomial, and applying
the rational root theorem. For a quadratic conjugate pair
\(\alpha,\alpha'\) with primitive polynomial
\(aX^2-bX+c\), \(a>0\), observe that
\[
        a^t(X-\alpha^t)(X-(\alpha')^t)
\]
is a primitive integer polynomial. Indeed the middle coefficient
up to sign is the integer sequence with starting values \(2,b\)
and recursion \(s_{j+2}=b s_{j+1}-ac s_j\). At any prime dividing
both a and c it equals \(b^t\) modulo that prime. Primitivity
follows. This polynomial is proportional to the characteristic
polynomial of \(M^t\), so its coefficients are \(p^{O(1)}\).
In particular a is \(p^{o(1)}\), and the root bound on the
characteristic polynomial gives \(|\alpha|,|\alpha'|\le p^{o(1)}\)
by taking t-th roots. The original coefficients then have the
required height. In all cases A and B have height \(p^{o(1)}\).

Since \(d_0\) is a nonzero integer, (6) implies
\[
        1\le |d_0|\ll |u_0|p^{1-\rho+o(1)},\qquad
        |\lambda^2-B\lambda+A|\le p^{2-2\rho+o(1)} .             \tag{8}
\]
For the second inequality insert (6) into the recurrence at zero
and divide by \(|u_0|\). The closer root \(\alpha\) is within
\(p^{1-\rho+o(1)}\) of \(\lambda\). Distinct roots have separation
at least \(p^{-o(1)}\) by the discriminant and the height bound.
Thus they cannot be nonreal, and in the distinct-root case the
closer one is within \(p^{2-2\rho+o(1)}\) by (8). A repeated
root is rational. This proves (2) for each individual lag.

## 5. The fields agree

Suppose two irrational approximants \(\alpha,\beta\) for
\(l,k\in L_p\) generate different quadratic fields. Their
compositum has degree four, with independent conjugations
\(\alpha\leftrightarrow\alpha'\), \(\beta\leftrightarrow\beta'\).
In particular \(1,\alpha,\beta,\alpha\beta\) form a rational basis.
By (2) and (7) the four integers there satisfy
\[
       (q,u,v,w)=q(1,\alpha,\beta,\alpha\beta)
                                  +O(p^{5-3\rho+o(1)}) .
\]
Form the algebraic number
\[
                  z=w-\alpha'v-\beta'u+\alpha'\beta' q .
\]
It is nonzero by the basis property. Its magnitude is at most
\(p^{3-\rho+o(1)}\). At the other three embeddings the main term
vanishes since it factors as
\(q(\alpha-\alpha')(\beta-\beta')\) at the identity, with
at least one factor replaced by zero at each other embedding
when the leading approximation is held fixed. Thus each of
those three conjugate values is \(O(p^{5-3\rho+o(1)})\).
Multiplying z by the product of the two polynomial leading
coefficients makes it an algebraic integer. Its nonzero absolute
norm is at most
\[
                    p^{3-\rho+3(5-3\rho)+o(1)}
                      =p^{-1/2+o(1)} ,
\]
a contradiction. This proves the common-field claim.

For (3) subtract the right side times \(\alpha_{l+m}\) from
\(\alpha_l\alpha_m\). The absolute value is at most
\(p^{-17/20+o(1)}\) by (2) and the exact identity for the
\(\lambda\)'s. In either degree at most two the other conjugate,
if present, is \(p^{o(1)}\) in magnitude, and denominators cost
only \(p^{o(1)}\) by the same leading-coefficient argument.
The norm must vanish. The same reasoning shows uniqueness of
each bounded-degree approximant under the indicated height
and error bounds, using a compositum of degree at most four
if necessary.

Finally suppose a sequence of lags of fixed order \(r\ge3\) has
\(d(l)\to0\). Include all multiples in \(L_p\) by subadditivity.
Equation (3) gives \(\alpha_l^r=2^a\) where \(h_l/p=a/r\)
in lowest terms, since \(\alpha_0=1\). Positivity then gives
\(\alpha_l=2^{a/r}\), of degree r. Indeed Bézout gives the
same field as \(2^{1/r}\), whose polynomial \(X^r-2\) is
Eisenstein at two. This contradicts the degree bound.

## Scope

The entropy calculation uses words on an actual cycle. A
low conditional entropy assumption forces arithmetic structure
in the corresponding rank shifts. The proof neither asserts
that such shifts exist nor eliminates every possible shift or
cycle. The analytic, entropy and number-field steps above are
written arguments.


[RankPacking.lean](RankPacking.lean) checks column subtraction,
the small integral determinant argument, the recurrence for
neighboring minors, power trace identities, the four-coordinate
cancellation, and the numerical margins. Under Lean 4.36.0 with
Mathlib and warnings as errors the results use only the standard
logical axioms. [test_rank_packing.py](test_rank_packing.py)
checks 36,300 minors, 28,935 primitive polynomial powers and
13,194 winding identities in small integer examples.
