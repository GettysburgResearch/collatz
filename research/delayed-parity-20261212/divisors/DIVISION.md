# Prime quotients from almost every large divisor

**PROPOSED written consequences of [ERASE](ERASE.md).**
Keep its notation, hypotheses and dependencies, including
$\nu(x)=F(x)/(N\rho)$,
$$
  r=L^{-a},\quad 0<a<1/2,\quad
  \mathcal M=[N^r,N^{1-r}]\cap\mathbb Z,\quad
                c_a=\min(1/8,(1/2-a)/2).
$$
For $1\le q\le L^K$ with fixed K,
$$
 \boxed{\displaystyle
 \sum_{m\in\mathcal M}\sum_{b\bmod q}\left|
    \sum_{\substack{p\text{ prime},\ mp\in I\\p=b\bmod q}}
                     \nu(mp)
             -\frac{\mathbf1_{(b,q)=1}}{\varphi(q)\,m\log(N/m)}
                            \right|
                  \ll_{C,D,K,a,\epsilon}L^{-c_a+\epsilon}.}       \tag{1}
$$
The sum is absolute **over the divisors m** as well as the
residue labels. For q equal to one this gives a prime
number theorem in almost every sample $mp$ from the
indicated divisors with probability proportional to
$1/(m\log(N/m))$. In particular it covers prime quotients
in the range starting at scale
$\exp((\log N)^{1/2+\epsilon})$ on taking
$a=1/2-\epsilon$. It is an averaged estimate. A single
specified m may be exceptional.

There is also a version at much larger q. Take any integer
$1\le Q\le\exp(c_1 L^{\min(3/4,1-a)})$ for a sufficiently
small absolute $c_1>0$. Then (1) holds **after averaging its
left side over $1\le q\le Q$**. The same average conclusion
holds in ERASE (2) and in its total variation theorem (1)
with $a=1/4$ there. The sample and the prime rank can even
be chosen separately at each q for fixed I, subject to
the respective hypotheses.

For example let E be the full set of starts first arriving
at a fixed y prime to three in exactly t steps with odd
count $j=t/2+O(\sqrt{t\log t})$ as in
[HITS](HITS.md). Use its enclosing interval $I=[1,N+1)$
and $a=1/4$. Then
$$
  \sum_{m\in\mathcal M}
     \left|\frac{\#\{p\text{ prime}: mp\in E\}}{|E|}
                  -\frac1{m\log(N/m)}\right|
                          \ll_\epsilon t^{-1/8+\epsilon}.          \tag{2}
$$
Constants may depend on y and the grade range. One may
replace E by the strict cell with or without first arrival
and use the corresponding enclosing interval in HITS.
Also when testing x through F, one may replace x in the
arithmetic observations of ERASE and this note by $x+h$
with $1\le A+h\le C N$, using $mp\in I+h$ and $\nu(mp-h)$
in (1).

## 1. Averaging the modulus in ERASE

The middle-frequency estimate (4) there already allows
$q\le\exp(c_1 L^{\min(3/4,1-a)})$. The only change is
the progressions input (6) there. At every admissible
z,m we have $Q\le (z/m)^{1/100}$ for large N by taking
$c_1$ small. Denoting by $E_q$ the maximum reduced-class
discrepancy from total prime count divided by $\varphi(q)$
in that interval, Timofeev in
[Maynard (6.28)](https://arxiv.org/pdf/1405.2593v2)
gives for every B
$$
     \frac1Q\sum_{q\le Q} \varphi(q) E_q
               \le\sum_{q\le Q} E_q\ll_B Y L^{-B},
                   \qquad Y=J/m .
$$
This proves the averaged form of ERASE (6). No prime
in the retained intervals divides q. To integrate the
errors in that step even with a q-dependent sample,
each $\nu$ is bounded by $L^D/N$. Average this part of
the absolute errors in q at each ordinary x and m
first, using B large enough to pay for $L^D$, then
sum over the x averages and m as there. The exceptional
m and log replacements in ERASE §3 have pointwise bounds
independent of q. For the exceptional m one just uses
the total prime count regardless of classes. This gives
the claimed averaged extension of ERASE (2), and its
proof of the total variation result is unchanged.

## 2. From ranks to unrestricted prime quotients

First compare the left-hand counts in (1) to those at
uniform U on I. Factors $p<N^{r/2}$ require
$x<N^{1-r/2}$ and cost negligibly under both laws, even
counting $O_C(L)$ possibilities per input. By the
elementary bound $\nu\le L^D/N$ and counting multiples
of squares, the same holds for x having *any repeated*
prime factor $\ge N^{r/2}$. On the remaining inputs
counting these primes once each is exactly counting
the corresponding ranks in ERASE.

It is enough to use the first $O_D(\log L)$ ranks. Indeed
if $\omega(x)$ counts distinct prime factors then
$$
   \mathbb E 2^{\omega(U)}
     \le N^{-1}\sum_{d\le(C+1)N}\big(N/d+1\big)
                                  \ll_C L .
$$
This counts the squarefree divisors. Hence the cost of
$\omega(x)>(D+6)\log_2 L$ under either sample, including
a factor $O_C(L)$ for multiplicity of terms in the
comparison, is $O_C(L^{-4})$. All factors larger than a
retained prime are also unrepeated on the remaining inputs.

Apply ERASE (2) twice, for $\nu$ and for U, at each
retained rank with its error exponent $\epsilon/2$.
The main terms agree, and summing over these ranks
costs $O(\log L)$, giving the claimed rate. This applies
also with the q average of §1.

For U one may use the ordinary prime estimate (6) of
ERASE directly, without a rank cutoff, splitting I into
intervals of length $J=\lfloor N^{1-r/8}\rfloor$.
Discard one incomplete interval and the initial part
where $x<2N/L^5$, extending to a complete interval
boundary. Their normalized cost is $O_C(L^{-4})$ by
the pointwise $O_C(L)$ bound. On every other interval apply that estimate
and replace its prime log by $\log(N/m)$ as there. The
sum of main terms is $O(\log L)$, so the discarded
intervals are negligible here too. This gives (1).

For the first-hit application the replacement of the true
cell by the terminal test in HITS costs less than every
fixed power of $1/L$ in probability after normalization.
A factor $O_C(L)$ still gives a negligible error, yielding
(2). For the shift extension, in ERASE (3) one smooths
the function $B(x+h)$ on I using the same fusion bound
on x. Arithmetic transforms are unchanged up to translation
by h and the later prime counts take place on $I+h$.
This gives the asserted version.
