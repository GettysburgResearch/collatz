# Dyadic coefficients at an exact odd count

**Proposed written theorem.** The inputs are [Fair](FAIR.md),
[Packets][P], the short list of long runs in [Energy §2][E] and
the cut argument of [Bootstrap §§2–4][B]. We use the latter
argument with a graded weight and give the details of the changes.
All powers used for estimation may be real. The proof is
ineffective and uses the rational Subspace Theorem.

## 1. A uniform estimate

Read words of length n in chronological order, and put
$$
   Q(w)=\sum_{i=0}^{n-1} w_i,\qquad
   D(w)=\sum_{i=0}^{n-1}2^i w_i 3^{\sum_{j>i}w_j},\qquad
   X(w)=-3^{-Q(w)}D(w)\pmod {2^n}.
$$
Thus X is the starting residue for that shortcut tape. Put
$e(u)=\exp(2\pi i u)$. For a complex function h of the last
J letters with $|h|\le1$, define
$$
 P^h_{n,k}(v)=\mathbb E_p[1_{Q(w)=k}\,h(w)\,e(vX(w)/2^n)],
$$
the expectation being under iid Bernoulli-p bits. Use zero for
missing grades. A missing superscript means $h=1$. Fix $d>3$.
There is a compact interval I with $1/2$ in its interior,
depending on d alone, such that uniformly in $p\in I$, for
$n\ge J$, and for **any** nonnegative sequence g,
$$
 \boxed{\displaystyle
 \sum_{v\bmod2^n,\ v\ {\rm odd}}
        \left(\sum_k g(k)|P^h_{n,k}(v)|\right)^d
               \ll_{d,J} (1+n)^{-d/2}\sum_k g(k)^d .}            \tag{1}
$$
For the sum over **all** v and a specified grade,
$$
         \sum_{v\bmod2^n}|P^h_{n,k}(v)|^d
                          \ll_{d,J}(1+n)^{-d/2}.                 \tag{2}
$$
Consequently, at $k/n\in I$,
$$
   \sup_{|h|\le1}
   \sum_{v\bmod2^n}
     \left|\mathbb E[h(w)e(vD(w)/2^n)\mid Q(w)=k]\right|^d
                            \ll_{d,J}1.                          \tag{3}
$$
Indeed take $p=k/n$ and use the central binomial atom bound
$\Pr_p(Q=k)\gg (1+n)^{-1/2}$ and permutation by an odd
multiplier. In (3) the words are uniform at the given count.
For $h=1$ the term $v=0$ alone equals one. We give the limiting
sum, also on shifted grids, in [Landings](LANDINGS.md).

## 2. Twisting by grade

Fix $3<D<d$ and shrink I inside the interval of Fair at D.
Write $A_n^h(v)=\sum_k |P^h_{n,k}(v)|$ and
$\mathcal A_n^h(b)=\sum_{v\ {\rm odd}\bmod2^n} A_n^h(v)^b$
for primitive sums. Take $\mathcal A_0(b)=1$ for the unmarked
tape. For every phase $\theta$ we have
$$
  \sum_{v\ {\rm odd}\bmod2^n}
    \left|\sum_k e(\theta k)P^h_{n,k}(v)\right|^D
                   \ll_{D,J} (1+n)^{-(D-1)/2}.                  \tag{4}
$$
First take $J=0$. In the proof of Fair (3)–(5), replace B and C
by $e(\theta) B$ and $e(2\theta) C$. The two terms of B still
have the same multiplier. In a split into a prefix of length t
and the rest, every grade q of the prefix merely gets a factor
$e(\theta q)$, so the small-angle proof of Fair (6) is unchanged.
The initial two levels are bounded absolutely. This proves (4)
without the small bias prefactor.

For general J, the two-step transfer holds whenever the remaining
length is at least J. In the proof of Fair (6) take the length of
the suffix to be
$\ell=\max(J,2+\lfloor\log_2 |m|\rfloor)$.
Thus a finite set of extra $b=m/2^J$ with $0<|b|<1/4$
may occur in the mask estimate [Packets (5)][P]. That proof
still holds for these b. In its real case the initial size
$3^k |b|$ for $k\to+\infty$ still grows exponentially, so the
first crossing time is comparable to k. The trit case is unchanged.
The constants here can depend on J. For fixed $\ell,r,q$ the
correspondence $m\mapsto3^{r-q}m\bmod2^\ell$ stays injective.

There is a point about constants. When applying Fair (6) at a
small-angle cutoff $2^{-H-2}$, keep the contributions with
$\ell\le\max(J,2)$ as a separate $O_{d,J,H}(n^{-(D-1)/2})$
term by the packet estimate and the bounded initial Fourier
sums. For all remaining terms the convolution constants are
independent of J. At bounded n enlarge the separate term. Thus
one may choose H and I just as for $J=0$, with the same strict
contraction. The extra term is summable and bounded after
multiplication by $n^{(D-1)/2}$, as required in Fair §4.

Fourier inversion in $\theta$, followed by convexity, now gives
a polynomial bound
$$
                  \mathcal A_n^h(D)\ll_{D,J} (1+n)^D .          \tag{5}
$$
For example each $|P^h_{n,k}|$ is at most the integral of the
absolute value in (4), and there are at most $n+1$ grades.
This step works at a nonintegral exponent, even at the fair
source itself.

[P]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/PACKETS.md
[E]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/ENERGY.md
[B]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/BOOTSTRAP.md

## 3. The grade-sensitive packet estimate

Take t large, and write a centered odd y modulo $2^t$ as
$y=3^r m$, $3\nmid m$, with $\ell$ defined as in §2. Write
$T=t-\ell$. For any $b>1$ we have
$$
 \sum_{y:\,\ell\ {\rm fixed}}
     \left(\sum_k g(k)|P^h_{t,k}(y)|\right)^b
  \ll_{b,J} (1+T)^{-b/2} \mathcal A_\ell^h(b) \|g\|_b^b.        \tag{6}
$$
Here sequence norms use counting measure, and g may always be
restricted to $[0,t]$. In the split after T parities use
$$
 w_{r,q,m}=\Pr_p(Q_T=q)
      |M_{T,q}(3^{r-q}m/2^\ell)|,
$$
where M is the conditional intercept transform in [Packets §2][P].
The sum over k inside (6) is bounded by
$$
     \sum_q w_{r,q,m}
          \sum_j g(q+j)|P^h_{\ell,j}(3^{r-q}m)|.
$$
For *every* $r,q$ in the sum we have
$$
            w_{r,q,m}\ll_J (1+T)^{-1/2}(1+|r-q|)^{-2}.
$$
This is the mask estimate for central q and an exponential
binomial bound for the remainder since $r=O_J(1+T)$.
Use convexity with the weight $(1+|r-q|)^{-2}$, then fix
$u=r-q$. For given u and m the sum of b-th powers over q of
the inner sums is bounded by
$$
        \|g\|_b^b A_\ell^h(3^u m)^b
$$
by the triangle inequality in sequence norm. Sum over m by
injectivity, then over u by convergence. This proves (6).
The same argument for $g=1$ throughout uses
$\sum_q\sup_m w_{r,q,m}\ll_J(1+T)^{-1/2}$ and
$\sum_{r,q}\sup_m w_{r,q,m}\ll_J1$, from summing the mask bound
in r first against the actual binomial probabilities. It gives
$$
     \sum_{y:\,\ell\ {\rm fixed}} A_t^h(y)^b
         \ll_{b,J}(1+T)^{-(b-1)/2}\mathcal A_\ell^h(b).          \tag{7}
$$

## 4. A long cut and summability

All the following estimates are uniform on I, over h for fixed
J. Use $S_n^h(b)=\sum_{s=J}^n\mathcal A_s^h(b)$ and $S_n(b)$
for the unmarked version starting at zero. Fix $B>0$.
For $A_n^h(v)\ge n^{-B}$ at a primitive frequency, the
macroscopic cut in [Bootstrap §3][B] gives a bounded choice
of lengths $l,t$ with $l+t=n$ and both comparable to n.
Writing $v=2^t U+c$, for all $|i-pl|<\epsilon n$ one has
$$
 y_i=3^{-i} c\quad\text{an odd integer},\qquad
       |y_i|2^{-t}\le e^{-c_1n},\qquad v_3(y_i)\ge c_1 n .
$$
Here $\epsilon,c_1$ may depend on B, I and J.

We specify why the same input applies. A maximizing grade
gives a coefficient at least $n^{-B}/(n+1)$. In [Energy §2][E]
expose all pairs touching the last J bits completely. The
product W used to tilt the law omits their masks. The entropy
and mask costs are still $O_{B,J}(\log n)$, as the omitted
multiplier is bounded by one in modulus. The expected jumps
on the final pairs are at most $J+1$. Earlier jumps and run
costs use exactly the same conditional order and entropy
argument, with unchanged terminal frequency zero. This gives a
path with $O_{B,J}(\log n)$ jumps and $O_{B,J}(1)$ runs longer
than $n^{1/32}$, with regular counts on all intervals as there.
The bounds used on the Bernoulli laws, including the entropy
cost for a pair count, the binomial maximum and concentration,
are uniform on compact I inside $(0,\log_3 2)$. In particular
the drift margin $1-p\log_2 3$ is uniformly positive. The
midpoint construction in Bootstrap §3 gives the asserted cut.

With $0\le g\le1$ define
$L_{n,g}^h(v)=\sum_k g(k)|P^h_{n,k}(v)|$.
For this cut the same phase removal as in Bootstrap (8) gives
$$
 L_{n,g}^h(v)
     \le\sum_{|i-pl|<\epsilon n}|P_{l,i}(U)|
                L^h_{t,g(i+\cdot)}(y_i)+O(e^{-c_2 n}).         \tag{8}
$$
Indeed at grade i the additional phase of the prefix is
$e(-y_i D_{\rm prefix}/2^n)$ because $3^i$ divides c. Its mean
error is exponentially small after summing over i by the real
bound on $y_i$ and the uniformly bounded small positive moments
of $D_{\rm prefix}/2^l$. For the latter choose $\alpha\in(0,1)$
small enough that $\mathbb E(3^{w_0}/2)^\alpha<1$ uniformly
and use subadditivity of the $\alpha$-power. Atypical prefix
grades also have exponentially small probability.

In raising (8) to the power b, take out the factor
$A_l(U)^{b-1}$ by convexity, and bound the additive error
separately. There are only polynomially many v above the
cutoff by (5). At each cut and i the pair $(U\bmod2^l,y_i)$
determines v. The shell index for $y_i$ is at most $t-c_3 n$
for large n. Use (7) on the suffix for $g=1$. Summing over
i and U costs at most $S_l(b)$ because at a lower order the
unmarked grade coefficients are convolved with a binomial law.
This proves
$$
 \sum_{v:\, A_n^h(v)\ge n^{-B}} A_n^h(v)^b
       \ll_{B,b,J} n^{-(b-1)/2} S_n(b) S_n^h(b)+e^{-c_4 n},      \tag{9}
$$
where the frequencies are primitive. Using (6) instead gives
$$
 \sum_{v:\, A_n^h(v)\ge n^{-B}} L_{n,g}^h(v)^b
       \ll_{B,b,J} n^{-b/2} S_n(b) S_n^h(b)\|g\|_b^b+e^{-c_4 n}.
                                                                    \tag{10}
$$

For clarity, we need summability uniformly, so use in (9) the
maximum of the two suprema of $\mathcal A_s^h(b)$ and
$\mathcal A_s(b)$ over I and the indicated h at each s. Denote
this majorant by $V_s(b)$, omitting the marked term for $s<J$.
The polynomial bound $V_n(D)\ll (1+n)^D$ in (5) gives
summability of $V_n(b)$ for all sufficiently large b since
$A_n^h(v)\ll_J n^{-1/2}$ on primitive characters. The last
estimate follows by exactly the grade localization of
[Energy §§2–3][E] with the marked end, or directly as follows.
If $A_n^h(v)\ge n^{-1}$, use (8) with $g=1$ and use
$\sum_q w_{r,q,m}\ll_J n^{-1/2}$ from §3 at $y_i$.
The sum of the prefix weights is at most one.

Let $b_*$ be the infimum of the exponents $b\ge D$ giving
summability of V. If $b>b_*$, (9) and (5) on the complementary
part give
$$
       V_n(b)\ll (1+n)^{-(b-1)/2}
$$
by taking B sufficiently large. If $b_*>D$, interpolate this
estimate with (5) by Hölder, first choosing b just above
$b_*$ and the desired exponent just below it. Since
$-(b_*-1)/2<-1$, we obtain a summable majorant below $b_*$,
a contradiction. Thus $b_*=D$.

Use (10) at $b=d$ with $\|g\|_d=1$. Below the cutoff use
$n^{-B(d-D)}\mathcal A_n^h(D)$ and choose B large enough.
This proves (1).

## 5. Restoring lower orders

At a character of order $2^s$ with $s\le n-J$, the first s
bits alone determine the phase. The remaining count has
absolute weights bounded by the binomial probabilities
$\beta_{n-s}(k-i)$, i the grade of the first s. For $s\le n/2$
use their maximum $O(n^{-1/2})$ times $A_s$ and sum by
summability of V. For $s>n/2$, use (1) on the unmarked tape
with $g(i)=\beta_{n-s}(k-i)$. This costs
$$
                O_{d,J}\big(n^{-d/2}(1+n-s)^{-(d-1)/2}\big)
$$
since the probabilities sum to one. The sum over s converges
with the required bound. If $s>n-J$ condition on each string
of the last $n-s$ bits. The remaining mark depends on at most J
terminal bits of the length-s tape. Use (1) with a single grade
and sum over the bounded number of orders, enlarging the
constant at $n\le2J$. This proves (2) and (3).

The proof also describes the necessary dependence on the power.
Even a summable bound on unshifted primitive moments would not
by itself justify summing over all lower orders at $d=3$ by
this calculation. No result about that endpoint is assumed.
