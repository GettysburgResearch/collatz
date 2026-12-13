# Rational targets at a near return of the logarithm

**Proposed proof conditional on a recent external input.** Use the
[integer-vector Subspace Theorem with curve-period coefficients](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L184-L199)
in the [stated scope of openai/math 382](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md).
We have not rebuilt the external proof. The transcendence of
$\gamma=\log 3/\log 2$ follows from the classical Gelfond–Schneider
theorem, since $2^\gamma=3$ and $\gamma$ is irrational. Write $F$ for the curve-period field there.
In particular $\log 2,\log 3$ belong to F by integrating $dz/z$ from 1
to 2 or 3. All logs in this note are natural.

Let $(p,A)$ run along any sequence of positive integer pairs with
$p\to\infty$ and
$$
         \delta=A\log 2-p\log 3,\qquad |\delta|=p^{-1+o(1)}.
$$
For a fixed finite set S of primes and a positive integer n define
$$
      R(n)=n/\prod_{\ell\in S}\ell^{v_\ell(n)} .
$$

**Theorem.** For every fixed $C>0$ and $\epsilon>0$, eventually for
all positive integers $P,Q\le p^C$ with $P\ne Q$,
$$
         \left|e^{-\delta}-\frac P Q\right| R(PQ)>p^{-\epsilon}.
                                                                    \tag{1}
$$
No coprimality assumption on either pair is needed. The exception
$P=Q$ is necessary. Even with S empty, the target $e^{-\delta}$
changes with the integer pair.

For the odd Collatz clock, a cycle has period p, $A=\sum_i a_i$,
$2^{a_i}x_{i+1}=3x_i+1$. If the harmonic mean
$V=p/(\sum_i 1/x_i)$ satisfies $V=p^{2+o(1)}$, the theorem applies
since
$$
       \delta=\sum_i\log(1+1/(3x_i))\asymp p/V.
$$
This is the limiting power allowed by irrationality exponent two.
The argument below does not require a bound on the largest state.
It does require the indicated near return, or hypotheses implying it.

## 1. Symmetric powers with zero net cost

Put $\gamma=\log 3/\log 2$. We have $A/p\to\gamma$ with
error $p^{-2+o(1)}$. For each fixed D use all the monomials
$$
     p^{d-j} A^j,\qquad 0\le j\le d\le D,
$$
including the constant. No nonzero polynomial with rational
coefficients vanishes at $(p,A)$ infinitely often. Divide by
the top power of p and use transcendence of $\gamma$ on the
leading homogeneous part. Thus the vector lies in no fixed
proper rational subspace infinitely often.

The invertible real linear change in each degree replacing A by
$\delta$ has coefficients in F. Its product of absolute output
values in degree d is
$$
      \prod_{j=0}^d p^{d-j}|\delta|^j
             =(p|\delta|)^{d(d+1)/2}=p^{o(1)}.                    \tag{2}
$$
The invoked theorem gives finitely many proper rational subspaces
if the product over the real and selected finite places of all
absolute values of the independent forms is at most a negative
power of the sup norm of the input integer vector. We use only
rational forms at finite places. All vector norms used here are
at most fixed powers of p, so a saving $p^{-\eta}$ for fixed
$\eta>0$ suffices.

Two consequences follow.

* For every fixed nonzero $G\in\mathbb Z[U,V]$ the part of $|G(p,A)|$
  supported on S is $p^{o(1)}$. Use $D\ge\max(1,\deg G)$ and at
  each selected finite place replace a coordinate having nonzero
  coefficient in G by G. The other finite factors are at most one.
  A contrary subsequence would contradict (2) by the subspace
  argument.
* For every fixed nonzero polynomial $J\in F[T]$,
  $|J(p\delta)|\ge p^{-o(1)}$. Indeed use
  $D\ge\max(1,2\deg J)$, and in the real output replace the
  coordinate $(p\delta)^j$ corresponding to a nonzero coefficient
  of J by $J(p\delta)$. The deleted absolute factor was $p^{o(1)}$
  in both directions. A saving of any fixed power would again
  contradict the subspace argument.

## 2. Moving an analytic function into the forms

Suppose (1) fails infinitely often. Write
$T_L(u)=\sum_{i=0}^L(-u)^i/i!$, choosing $L>2C+\epsilon+2$.
Then $P/Q\to1$ and
$$
       R(PQ)|P/Q-T_L(\delta)|\le 2 p^{-\epsilon}
$$
eventually on the offending subsequence. Use the two copies of
the monomial vector of §1 multiplied respectively by P and Q.
Write $m_D=(D+1)(D+2)/2$. Use coordinate forms at the primes
in S. At infinity make the same replacement of A by $\delta$
in both copies. For all $d\le D-L$ replace the resulting P rows
by
$$
              p^{d-j}\delta^j(P-QT_L(\delta)).
$$
These are row additions from the Q copy since the required degrees
are at most $d+L$. All real coefficients belong to F.

The product for the subspace test is at most
$$
  p^{o(1)} R(PQ)^{m_D}
            |1-(Q/P)T_L(\delta)|^{m_{D-L}}
    \le p^{o(1)+2C(m_D-m_{D-L})}
                        (4p^{-\epsilon})^{m_{D-L}}.
$$
Choose D large compared with the already fixed $L,C,1/\epsilon$.
This saves a fixed power, so a further infinite subsequence satisfies
a nontrivial rational linear relation. Neither copy alone can have
one by §1. Thus $P/Q=G(p,A)/H(p,A)$ for two nonzero fixed
integer polynomials. Since the ratio tends to one, their degrees
are equal, say d, and their leading homogeneous parts coincide,
again by transcendence of $\gamma$. They differ, as $P\ne Q$.
Hence $d\ge1$, $|G(p,A)|,|H(p,A)|\asymp p^d$, and
$$
  \gcd(G(p,A),H(p,A))\le |(G-H)(p,A)|\ll p^{d-1}.
$$
By §1, even the reduced numerator and denominator have R-values
at least $p^{1-o(1)}$. Consequently (1) failing implies
$|e^{-\delta}-P/Q|\le p^{-2-\epsilon+o(1)}$.

But
$$
       p(P/Q-1)=c+O(1/p),\qquad c\in F,
$$
by division of the fixed polynomials and $A/p=\gamma+O(p^{-2+o(1)})$.
Also $p(e^{-\delta}-1)=-p\delta+O(p^{-1+o(1)})$.
Thus $|p\delta+c|\le p^{-1+o(1)}$, contradicting §1.
This proves (1).

## 3. Distinct start and end corrections

Take one odd cycle as above, write $x=x_0$ and extend cyclically.
Use S containing 2 and 3. Suppose the first L departures have
$a_i=1$ and the preceding B departures have $a_i=2$,
where $L,B\ge0$ and $L+B<p$. Put $y=x_L,\ z=x_{-B}$ and
$$
                 U=\sum_{L\le i<p-B}\frac1{x_i}.
$$
Then $(3/2)^L(x+1)=y+1$ and $(3/4)^B(z-1)=x-1$.
For a nontrivial cycle all states exceed one. Multiplying the
factors $3x_i/(3x_i+1)$ on these runs and on their complement
gives
$$
 e^{-\delta}
   =\frac{x-1}{x+1}\left(1+\frac1y\right)
         \left(1-\frac1z\right)^{-1}
         \prod_{L\le i<p-B}\frac{3x_i}{3x_i+1}.
$$
In particular, if $x\le p^C$, along the indicated near returns
$$
       \left(U+\frac1z\right)R((x-1)(x+1))\ \ge p^{-o(1)}.        \tag{3}
$$
Indeed $U$ already includes $1/y$ and the deficit of the final
product is at most $U/3$. The exponents $L,B$ may vary.

If no incoming run is used, the sharper one-sided identity is
$$
       e^{-\delta}=\frac{x}{x+1}\left(1+\frac1y\right)
              \prod_{L\le i<p}\frac{3x_i}{3x_i+1}.
$$
Consequently
$$
          \left(\sum_{L\le i<p}\frac1{x_i}\right)
                           R(x(x+1))\ \ge p^{-o(1)}.              \tag{4}
$$
For instance no family of primitive cycles can have a state
$x=2^m-1=p^{1+o(1)}$ with
$$
                     \sum_{m-1\le i<p}\frac1{x_i}
                                         \le p^{-1-\epsilon}
$$
for fixed $\epsilon>0$, counting from that state. The first $m-1$
departures have $a_i=1$ since $x_i+1=2^{m-i}3^i$ up to the
last such departure. Their reciprocal sum is $\asymp1/x$ by the
geometric formula, so the assumed bound itself implies
$\delta=p^{-1+o(1)}$. Now $R(x(x+1))\le x$, contradicting (4).
The rest of the orbit can be arbitrarily high, with arbitrary
valuation pattern.

## 4. A second rational approximation bound

In the same near-return regime, for any fixed $C,\epsilon>0$
and integers a and $1\le b\le p^C$ one has eventually
$$
                |p\delta-a/b|>p^{-\epsilon}/b^2 .                 \tag{5}
$$
If this fails then $|a/b|=p^{o(1)}$ in both directions. Use
the same two-copy argument with multipliers a and b, no finite
places, and replace the a rows through degree $D-2$ by
$p^{d-j}\delta^j(a-bp\delta)$. The product is at most
$$
        p^{o(1)} b^{2(m_D-m_{D-2})}p^{-\epsilon m_{D-2}},
$$
giving a rational function $a/b=G(p,A)/H(p,A)$ as before.
The subpower size forces equal degree, hence $a/b=c+O(1/p)$
for $c\in F$. This contradicts the second consequence of §1.

Even for $V=p^{2+o(1)}$ these estimates do not exclude all
cycles. In particular they need additional information on the
arithmetic of endpoints or on the remaining reciprocal mass.
