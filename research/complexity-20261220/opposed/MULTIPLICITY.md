# The full distribution of merger multiplicities on an ordinary input interval

**PROPOSED, source-qualified.** At dates through the bit length,
we give the exponential rates for every Rényi entropy of the
ordinary endpoint, the largest merger class, and the number of
classes of each exponential size. This is an application of
[PR 244, Rényi (1)][renyi] to a **fixed shortcut date**, allowing
the odd count to vary. It gives an alternative derivation of the
exponent in [Images (1)](IMAGES.md) even without the uniform
inverse assumption. It does not give the coverage of **every**
small odd unit in Images.

## 1. Statement

Use $T(2a)=a$, $T(2a+1)=3a+2$ and let $Q_t(x)$ count odd
departures. Let $1\le t\le n$, $t\to\infty$. Give each launch
$x=1,\ldots,2^n$ weight $2^{-n}$. The answer z is either
$T^t x$ or the pair $(T^t x,Q_t(x))$. Write $m_z$ for the
number of launches giving z. Sums are over attained answers.
Write $h$ for binary entropy, $\gamma=\log_2 3$, and
$\theta\in(1/2,1)$ for the solution of $h(\theta)=\gamma\theta$.
Use base-two logs. For $0\le v<\infty$ put
$$
    J(v)=\max_{1/4\le p\le\theta}
             \{\gamma p+v(h(p)-\gamma p)\}.
$$
**Theorem.** For every fixed v in this range, uniformly for
$n\ge t$,
$$
 \boxed{\quad \log\sum_z m_z^v=n-t+tJ(v)+o(t).\quad}             \tag{1}
$$
With $v_0=\gamma/(\gamma+\log(\theta/(1-\theta)))$ the answer
is
$$
 J(v)=
 \begin{cases}
   \gamma\theta,&0\le v\le v_0,\\
   v\log(1+3^{1/v-1}),&v\ge v_0 .
 \end{cases}
$$
Indeed the unconstrained maximum at $v>0$ occurs at
$p/(1-p)=3^{1/v-1}$. Thus the Rényi entropy of order
$v\ne1$ of the answer is
$$
          n+t\frac{J(v)-1}{1-v}+o(t).
$$
At one the Shannon entropy is $n-(1-\gamma/2)t+o(t)$.
At infinity the min-entropy is $n-(2-\gamma)t+o(t)$, that is,
$$
                     \max_z m_z=2^{(2-\gamma)t+o(t)} .           \tag{2}
$$
The rate of the probability that two independent launches
agree is $-n+(2\log(1+1/\sqrt3)-1)t+o(t)$ in log base two.
This applies also if their odd clocks must agree.

For a description without moments, put $f(p)=h(p)-\gamma p$.
It decreases strictly from $2-\gamma$ to zero on $[1/4,\theta]$.
For any $0\le a<b\le2-\gamma$,
$$
 \log\#\{z:a\le(\log m_z)/t\le b\}
             =n-t+\gamma f^{-1}(a)t+o(t).                       \tag{3}
$$
Thus a typical class when sampled by **answer** need not have
the same size as one sampled by **launch**.

## 2. From trits to a finite interval

At fixed $q=Q_t(x)>0$, read each binary parity word of length
t backwards. Split it into gaps ending in one, dropping the
remaining zeros at the end of this reading. The resulting
positive gaps $e_1,\dots,e_q$ have sum $s\le t$, and conversely
every such list determines one word by padding the remaining
zeros. With $A_i=\sum_{j\le i}e_j$ its endpoint satisfies
$$
                T^t x\equiv\sum_{i=1}^q3^{i-1}2^{-A_i}
                                \pmod{3^q}.                     \tag{4}
$$
This is the iterated affine formula. Call the residue r and
the number of words with this residue $M_r$, keeping q fixed.

Every word occurs on exactly one residue of x modulo $2^t$.
Its $2^{n-t}$ occurrences yield distinct answers separated
by $3^q$. Thus at residue r the sum of the marked multiplicities
is $2^{n-t} M_r$ and each multiplicity is at most $M_r$.
Consequently their sum of v-th powers is at most
$2^{n-t}M_r^v$ for $v\ge1$, and at least this for
$0\le v<1$ when $M_r>0$. We may sum over q. The case $q=0$
gives $2^{n-t}$ singleton marked answers. Removing the mark
changes any finite moment by at most a factor $(t+1)^{|v-1|}$
in either direction, by the power mean inequality.

The analytic input is [Rényi (1)][renyi]. For independent
gaps with $\Pr(e=k)=p(1-p)^{k-1}$, $k\ge1$, let $\mu_q$
be the law of (4). For fixed $0<p<1$ and $1\le v<\infty$,
$$
     H_v(\mu_q)=q\min(\gamma,H_v(e))+o(q).                       \tag{5}
$$
This geometric law has an exponential tail. The cited theorem
uses the same order of reading gaps and the same modulus.
We assume it with its dependencies, without rechecking the
analytic proof.

## 3. Moments above one

Take $v>1$, $p/(1-p)=3^{1/v-1}$. Each word counted by $M_r$
has probability $p^q(1-p)^{s-q}\ge p^q(1-p)^{t-q}$ under
the geometric law. Also $H_v(e)\ge\gamma$. Indeed
$$
 \sum_k\Pr(e=k)^v
     =\frac{3^{1-v}(1-p)^v}{1-(1-p)^v}\le3^{1-v}
$$
since $-v\log(1-p)=J(v)\ge1$ by testing the maximization at
one half. Thus (5) gives
$$
 \sum_r M_r^v\le p^{-vq}(1-p)^{-v(t-q)}
                    3^{q(1-v)}2^{o(t)}
                 =2^{tJ(v)+o(t)} .
$$
The error is uniform for $q\le t$ by treating bounded q
separately. This proves the upper bound in (1).

For the lower bound at $q=\lfloor pt\rfloor$, the
$2^{n-t}\binom tq$ starts have at most
$2^{n-t+\gamma q+1}$ possible answers by [Images (2)](IMAGES.md).
Convexity gives the required exponent. This lower estimate
uses no analytic input.

## 4. Moments below one

At $0\le v<1$ the same number of starts, and the lesser
of that number and the endpoint bound, give by concavity
an upper exponent at $p=q/t$ of
$$
       n-t+t\big(v h(p)+(1-v)\min(h(p),\gamma p)\big)+O(1).
$$
This is at most $n-t+tJ(v)+O(1)$ by maximizing on either
side of $\theta$. Summing over q costs only $O(\log(1+t))$.

For the lower bound use a maximizing $p\in[1/2,\theta]$
and $q=\lfloor pt-t^{2/3}\rfloor$. Under the geometric law
the event $t-t^{3/4}\le s\le t$ has probability $1-o(1)$
by its mean and variance. The conditional residue law $\nu$
on this event still has Shannon entropy $\gamma q-o(t)$.
Indeed $H_1(e)=h(p)/p\ge\gamma$, so use (5) at one, then
reveal the event bit. The contribution of the complement is
$o(1)\gamma q$. Each retained list has conditional probability
at most $2^{-t h(p)+o(t)}$. Hence
$M_r\ge2^{t h(p)-o(t)}\nu(r)$ for every r. For $0\le v<1$
we have $H_v(\nu)\ge H_1(\nu)$, so
$$
              \sum_{r:M_r>0} M_r^v\ge
                       2^{vth(p)+(1-v)\gamma q-o(t)}.
$$
The lift in §2 proves (1). At $v=1$ the moment is exactly
$2^n$.

## 5. Entropy and class size

Shannon entropy follows by convexity of the log moment and
differentiability of J at 1. Explicitly, subtract $n-t$ and
divide by t in (1). The derivatives at one are trapped
between the two nearby secants and hence converge to
$J'(1)=1-\gamma/2$. For (2) the upper bound follows from
the moments at fixed large v by first factoring out the
$2^{n-t}$ repetitions. More directly the bound of §3 on
$\sum_r M_r^v$ gives
$\max_z m_z\le(t+1)2^{tJ(v)/v+o(t)}$ by §2. Send v to
infinity. The lower bound follows by dividing the number of
starts by the number of answers at $q=\lfloor t/4\rfloor$.

For (3), set $p=f^{-1}(a)$ and
$v=\gamma/(\gamma-h'(p))$. This is finite since $a<2-\gamma$.
Then $J(v)-va=\gamma p$, so (1) gives the upper bound.
For any $a<a'<b$ choose v by the same rule at $a'$.
In the moment at this v the answers with
$|(\log m_z)/t-a'|>\epsilon$ have exponentially small
relative weight. Indeed use (1) at $v\pm u$ and the strict
secant estimates
$|J(v\pm u)-J(v)\mp u a'|<u\epsilon/2$ for small fixed $u>0$,
since $J'(v)=a'$. Divide the remaining moment by
$2^{v(a'+\epsilon)t}$ and take $\epsilon\downarrow0$ then
$a'\downarrow a$. This proves (3).

The proof uses the full periods in §2. The
[largest class at later dates](LARGEST.md) admits another
argument. The rest of the spectrum past the binary horizon
remains open here. In particular it gives
no upper bound on the last merger date or on an individual
stopping time.

[renyi]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/RENYI.md
