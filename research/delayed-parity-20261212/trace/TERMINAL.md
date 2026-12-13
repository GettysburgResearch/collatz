# A uniform inverse theorem for the Fourier coefficients of Collatz parity

**PROPOSED written theorem.** For $T(2x)=x,\ T(2x+1)=3x+2$
let $Q_n(x)$ count odd departures before date n and put
$$
   P_n(h)=\mathbb E_{x\bmod2^{n+1}}
        (-1)^{T^n x} e(-hx/2^{n+1}),\qquad e(v)=\exp(2\pi i v).
$$
Use the normalization of [Wren and Weaver, *A binomial
profile for the Fourier coefficients of Collatz parity along
$c\,3^k$*, Paper 95 v2](https://rstation.ai/problems/collatz/papers/95/v2).
Their result gives $P_n(c3^k)=(G_c+o(1))\pi_n(k)$
for each fixed c prime to six and $|k-n/2|\le K\sqrt n$
with K fixed, $\pi_n(k)=2^{-n}\binom nk$.
[PR 229, Profile](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md)
proves some $G_c\ne0$. We prove a converse uniform over
**all frequencies**, and a bound even after taking absolute
values separately at each grade.

Let $M=\max_{c>0,\ (c,6)=1}|G_c|$ as in
[INVERSE](INVERSE.md). We claim
$$
 \boxed{\displaystyle
    \lim_{n\to\infty}\sqrt n\max_{h\bmod2^{n+1}}|P_n(h)|
                           =\sqrt{2/\pi}\,M .}                    \tag{1}
$$
More precisely, for every fixed $\epsilon>0$, all h with
$\sqrt n |P_n(h)|\ge\epsilon$ satisfy
$$
 \boxed{\displaystyle
     h\equiv c3^k\bmod2^{n+1},\qquad
       (c,6)=1,\quad |c|\ll_\epsilon1,\quad
                   |k-n/2|\ll_\epsilon\sqrt n .}                  \tag{2}
$$
Here c is a signed integer. The exponents can be taken
nonnegative for large n. The same conclusion holds on
replacing $|P_n(h)|$ by the sum of the absolute values of
its grade contributions. In particular at most
$O_\epsilon(\sqrt n)$ frequencies reach this order,
and for any $0<\epsilon<\sqrt{2/\pi}\,M$ at least
$\gg_\epsilon\sqrt n$ do for the original transform.

The proof uses the classical Subspace Theorem through
[SEPARATION](SEPARATION.md). The constants are ineffective.
We do not prove that summing the small coefficients is
harmless for a specific short interval of inputs.

## 1. Localization in the grade

For a chronological word w of length n write
$2^nT^n x=3^q x+C_w$ on that word, with $q=Q_n(w)$.
Let $M_{n,q}(h)$ be the contribution to $P_n(h)$ from
$Q_n=q$. All are zero at even h by translating x by
$2^n$. For h odd we use the identity from
[PRIMITIVE §1](PRIMITIVE.md), also Paper 95 §2,
$$
     M_{n,q}(h)=2^{-n}\sum_{w:Q_n(w)=q}
                       e([h3^{-q} C_w]_{2^{n+1}}/2^{n+1}).        \tag{3}
$$
Here brackets reduce modulo the indicated dyadic modulus
by inversion of three. Indeed
$(-1)^{T^n x}=e(h3^{-q}T^n x/2)$ with modular interpretation,
and each parity word occurs on one class modulo $2^n$.

For any $q,q'\in[0,n]$ we have
$$
      \min(|M_{n,q}(h)|,|M_{n,q'}(h)|)
          \ll_A (1+n)^{-1/2}(1+|q-q'|)^{-A}                     \tag{4}
$$
for every fixed $A>0$. For bounded separation this is the
binomial bound. Otherwise let $D=q'-q\ge10$ after ordering
and $m=\lfloor D/5\rfloor$. Cut into a prefix of length
$n-m$ and a suffix of length m. The joined intercept formula
gives
$$
  M_{n,q}(h)=\sum_{j=0}^m L^{(n)}_{n-m,q-j}(h)\,
                       M_{m,j}(h3^{-q+j}),                       \tag{5}
$$
where the prefix sum retains the **full denominator**:
$$
  L^{(n)}_{l,b}(h)=2^{-l}\sum_{w:|w|=l,\ Q_l(w)=b}
                     e([h3^{-b} C_w]_{2^{n+1}}/2^{n+1}).
$$
Indeed the first intercept gets multiplied by $3^j$ and
the second by $2^{n-m}$, with total character frequency
$h3^{-q}$. Only the suffix phase reduces to its own
length. Use zero for missing grades. Each prefix sum is
bounded by $\pi_{n-m}(q-j)=O(n^{-1/2})$ in magnitude.
Take suffix indices maximizing the two absolute values
of the suffix coefficients separately for q and $q'$.
The corresponding frequencies differ by multiplication by
$3^d$ modulo $2^{m+1}$ with $4m\le d\le8m$ in one direction.
By SEPARATION (1), at least one maximum is $O_A(m^{-A-1})$.
This proves (4).

Consequently for every h the contributions are localized
about any maximizing grade $q_*$:
$$
           |M_{n,q}(h)|\ll_A(1+n)^{-1/2}(1+|q-q_*|)^{-A}.
                                                                    \tag{6}
$$
Their absolute sum is $O(n^{-1/2})$. If this sum is at
least $\epsilon/\sqrt n$, a single contribution is
$\gg_\epsilon n^{-1/2}$ by cutting off a fixed tail
in (6). By the binomial pointwise bound its grade differs
from $n/2$ by $O_\epsilon(\sqrt n)$.

## 2. Fixed characters on a central grade

For a signed $r\in\mathbb Z[1/3]$ write
$$
    \chi_r(v,z)=e(rv/2-\{rz/2\}_3).
$$
For dyadic $v=z=C/2^n$ this is $e([rC]_{2^{n+1}}/2^{n+1})$.
In (3) the intercept $C_w/2^n$ is the affine walk from
zero, in the reals and trits simultaneously. The outermost
bits of this walk are the **last** bits of the chronological
word. For each fixed r, on conditioning a fair word on
a grade $q=n/2+O(\sqrt n)$, we have
$$
        \mathbb E[\chi_r(C_w/2^n,C_w/2^n)\mid Q_n=q]
                     \longrightarrow \mathbb E\chi_r(R,Z) .       \tag{7}
$$
The same limiting rule holds jointly with any fixed number
of initial chronological bits, which become independent
fair bits independent of the limit. This uses the fixed-window
principle of Paper 95 §2. We include the uniform truncation
argument since it is useful for varying characters below.

Truncate to the last l bits, $l\to\infty,\ l\le n$.
For $l\le n/2$ the law of these bits has bounded density
relative to the fair law by the binomial maximum divided
by $\pi_n(q)\gg1/\sqrt n$. More generally, for the real
error write the full intercept as the sum over positions
of ones in outer-first order. The contribution at position
$i+1$ is at most $3^{Q_i'}/2^{i+1}$, where $Q_i'$ counts
outer ones through i. The expectation of its square root
under fair bits is at most
$((1+\sqrt3)/(2\sqrt2))^i$. Conditioning costs a bounded
factor for $i\le n/2$ and $O(\sqrt n)$ after that. Summing
from i equal to l shows a vanishing square-root moment for
the real error. The missing terms are divisible in the
trits by three to the number of retained ones, tending
to infinity in probability by considering just the first
$\min(l,\lfloor n/2\rfloor)$ outer bits. Thus the error in
the fixed character tends to zero in mean modulus, also
when multiplied by any bounded mark. For a fixed truncation
length and a fixed number of initial bits the elementary
sampling-without-replacement law tends to independent fair
bits. Let the truncation length increase after this limit
to obtain (7) and the asserted independence.

## 3. A large grade coefficient forces an exact rational residue

Suppose $n\to\infty$, h odd, $q=n/2+O(\sqrt n)$ and
$\sqrt n\,|M_{n,q}(h)|$ bounded below by a fixed positive
constant. Choose a subsequence on which
$$
                        r_n=[h3^{-q}]_{2^{n+1}}\to r
                                     \quad\text{in }\mathbb Z_2 .
$$
The limit is a 2-adic unit. We prove that
$$
           r\in\mathbb Z[1/3],\qquad r_n\equiv r\bmod2^{n+1}
                              \quad\text{eventually}.             \tag{8}
$$

**Rationality of the limit.** Group the outermost bits in
pairs. Swapping a mixed pair t (numbering from zero) in
the character in (3) changes its phase in turns by
$$
              \pm [r_n3^{Q'_{2t}}]_{2^{2t+3}}/2^{2t+3}.
$$
This follows from the same intercept difference as in
SEPARATION, now indexing from the other end. The grade
conditioning is invariant under every swap. For any
fixed number of pairs, condition on their totals and
the remaining word. Each mixed pair for which this phase
has distance $>1/32$ from zero modulo one contributes a
factor at most $\cos(\pi/32)<1$ in absolute value.
Call a phase passing this distance test white, whether
the pair is mixed or not. Whiteness is decided before
reading its pair.

The conditional expectation of the product of these
discounts bounds $|M_{n,q}(h)|/\pi_n(q)$ from above.
For fixed pair horizon it tends to the corresponding
expectation for r and independent fair pairs by the
fixed-residue convergence and the elementary grade law.
Thus even as the horizon tends to infinity the latter
expectations are bounded below. With positive probability
there are only finitely many white mixed pairs, hence
only finitely many white starts. Indeed at each next
white start the chance of a mixed pair is $1/2$ given
the past, so the event of infinitely many such starts
and no further mixed outcome after a given date has
probability zero.

Take one path with this property. Write $u_t$ for the
signed centered representative of $r3^{Q'_{2t}}$ modulo
$2^{2t+3}$. For all sufficiently late t,
$$
                   u_{t+1}=3^{Q'_{2t+2}-Q'_{2t}}u_t
$$
as integers: the difference is divisible by $2^{2t+3}$
and bounded by $(4+9)2^{2t+3}/32$ in modulus.
Thus $u_t/3^{Q'_{2t}}$ is eventually constant and tends
2-adically to r, proving the first part of (8).

**No moving higher digits.** Otherwise pass to a subsequence
with $l=v_2(r_n-r)\le n$. We have $l\to\infty$. Put
$m=n-l$ and $u=(r_n-r)/2^l\in\mathbb Z[1/3]$ odd at two.
The character in (3) factors as
$$
            \chi_r(C_w/2^n,C_w/2^n)
                         e([u C_w]_{2^{m+1}}/2^{m+1}).            \tag{9}
$$
For bounded m, pass further to a fixed m and a fixed
nonzero residue $u3^q\bmod2^{m+1}$. For any start x with
this word, $C_w\equiv-3^q x\bmod 2^{m+1}$.
The second factor is therefore a fixed nontrivial
character of x modulo $2^{m+1}$, determined by its first
$m+1$ parities. By (7) its limiting mean is zero and it
is asymptotically independent of the first factor.
This contradicts the lower bound.

It remains to consider $m\to\infty$. Truncate the first
factor to the last l bits by §2. The error in the
unconditional masked coefficient is $o(1/\sqrt n)$.
Given these last l bits, the prefix of length m must have
grade j equal to q minus the suffix grade. The joined
intercept is
$$
                 C_w=3^{q-j}C_{\rm pre}+2^m C_{\rm suf}.
$$
In the second factor of (9) the suffix contributes a
fixed sign, and averaging over the prefix **with its
grade indicator** gives exactly $M_{m,j}(u3^q)$ by (3).
The frequency here is the same for every j. Thus the
absolute masked coefficient is at most
$$
         \sum_j \pi_l(q-j)|M_{m,j}(u3^q)|+o(1/\sqrt n)
             \ll \frac1{\sqrt{lm}}+o(1/\sqrt n).
$$
Use (6) on the prefix and the maximum binomial mass for
the suffix. Since $n=l+m$ with both lengths diverging,
this again contradicts the lower bound. This proves (8).

For any fixed threshold on $\sqrt n\,|M_{n,q}(h)|$ it
follows that a **finite list** of possible r suffices
in (8) uniformly for all n. Otherwise take a sequence
of exceptions to increasing finite lists exhausting the
odd-at-two elements of $\mathbb Z[1/3]$. The binomial
bound keeps the grades central and a 2-adically
convergent subsequence contradicts (8). Bounded n can
always be included by finite enlargement. Write each
such r as $3^d c$ with $d\in\mathbb Z$ and $(c,6)=1$.
Then $h\equiv c3^{q+d}$, which by §1 gives (2) even for
the sum of absolute values. This is a compactness
argument, without an effective list.

## 4. Completing the profile and maximum

For completeness one can recover the fixed-c result
used in (1) from the same proof. Take $h=c3^k$ with
$k=n/2+O(\sqrt n)$, c fixed prime to six, and use
$B_s(c)=F_s(c/2,c/2)$ as in PRIMITIVE, extended by
conjugation to negative c. Then
$$
      \sum_{d\in\mathbb Z}
       |M_{n,k+d}(h)-\pi_n(k)B_{-d}(c)|=o(n^{-1/2}).              \tag{10}
$$
For each fixed d this follows from (7) with
$r=c3^{-d}$ and $\pi_n(k+d)/\pi_n(k)\to1$.
If $|d|\to\infty$ then
$\sqrt n\,|M_{n,k+d}(h)|\to0$. Indeed a lower bound on a
subsequence would by (8) give $|d|=O(\sqrt n)$ and,
after further extraction, $c3^{-d}\equiv r\bmod2^{n+1}$
for fixed nonzero r. Clearing ternary denominators gives
an integer of magnitude at most $2^{O(\sqrt n)}$ divisible
by $2^{n+1}$, hence equality and a bounded d.
To sum, pass to subsequences where the maximizing grade
in (6) stays within bounded distance of k or has distance
tending to infinity. In the first case use (6) directly
as a summable majorant after scaling by $\sqrt n$.
In the second, all fixed-index limits vanish and the
scaled maximum tends to zero, so dominated convergence
about the moving maximum proves (10) as well.

Summing (10) gives Paper 95's formula. For arbitrary
maximizing h with scaled magnitude bounded below, take
a subsequence with one fixed c in (2). The binomial
maximum gives the upper bound in (1). Choosing a maximizing
c for M and $k=\lfloor n/2\rfloor$ gives the matching
lower bound. For every threshold strictly below the
limit, the same c and all $|k-n/2|\le\delta\sqrt n$
for a sufficiently small fixed $\delta>0$ work by the
binomial local limit. These frequencies are distinct
since $3^{|k-k'|}-1$ for distinct k in this window is
nonzero of size below $2^{n+1}$. This proves the stated
count as well.
