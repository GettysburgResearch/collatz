# A variable bias and the worst first hit

**Status.** The two estimates below and their equivalence for arbitrary schedules are unconditional Lean theorems. The pressure upper bound for a prescribed useful schedule is open. A thin subsequence would suffice for universal convergence.

Use the shortcut convention $T(2u)=u$, $T(2u+1)=3u+2$. Write $q_n(x)$ for the number of odd departures in the first $n$ steps, $S_n=2q_n-n$, and define the positive test

$$
Z_n(s)=\sum_{x=1}^{2^n} x^{-3}\exp(s S_n(x)).
$$

The test uses neither a target nor a stopping rule. Equivalently choose $n$ independent bits equal to one with probability $\theta=e^s/(e^s+e^{-s})$. Write $p$ for the positive representative in $[1,2^n]$ of the corresponding input residue. Then $Z_n(s)=(2\cosh s)^n\,\mathbb E_\theta p^{-3}$. For a word with ones at $0\le i_1<\cdots<i_q<n$, its residue is the unique solution of

$$
3^q p+\sum_{j=1}^q2^{i_j}3^{q-j}\equiv0\pmod {2^n}.
$$

This follows by composing the affine maps, or by reading the congruence modulo two, applying the indicated step and dividing out two repeatedly.

## Pointwise inequality

Stop the clock at the first visit to 1 or at $n$, whichever comes first. Write its reading as $t$. Even when $t=n$, no assumption is needed about the future. For all $x\ge1$,

$$
\frac{t-8\log_2 x}7-1 \le S_n(x) \le t+1.
$$

While the clock runs, an odd integer is at least 3, so $3x+1\le(10/3)x$. Use $(10/3)^4\le2^7$ at each odd departure. It gives $2^{4t}(T^tx)^4\le x^4 2^{7q_t(x)}$. After a visit to 1 the excess changes by at most one. In particular, for $s\ge0$ and $x\le2^n$,

$$
s t\le 7\log Z_n(s)+7s+(21+8s/\log 2)\log x .
$$

Conversely $st\le C+\log x$ for every $x\le2^n$ gives $Z_n(s)\le 2e^{C+s}$ by summing the reciprocal squares. These are [Deadline.finite_lower and finite_upper](Deadline.lean).

## One equivalence for every scale

Let $0\le b_n\le1$ be arbitrary. [Deadline.schedules](Clocks.lean) proves

$$
\exists a>0,\quad \sup_n Z_n(a b_n)<\infty
\quad\Longleftrightarrow\quad
\exists C>0,\quad b_n t_n(x)\le C(1+\log x)\quad\text{for all }n,x\ge1 .
$$

For the extension to $x>2^n$ use $t_n\le n\le \log_2 x$. For the reverse implication take $a=1/C$. Nothing requires pointwise estimates on individual words in order to *state* the left side.

| Schedule for positive $n$ | Meaning of bounded pressure at some positive multiple |
| --- | --- |
| $b_n=1$ | Uniform logarithmic first-hit time |
| $b_n=\log(1+n)/n$ | Uniform polynomial first-hit time |
| $b_n=0$ except at sparse dates with $n b_n$ unbounded | Sufficient for universal convergence |

The last implication is [Deadline.universal](Clocks.lean). For the polynomial row, at date $n$ strictly before the hit, $\log(1+n)\le C(1+\log x)$ directly bounds the delay. In the reverse direction use monotonicity of $\log(1+n)/n$ after a hit. The logarithmic row follows by testing all dates up to the first hit.

## Why an ordinary typical-word estimate is too weak

Under the fair bit law, the single word of a fixed $x$ has probability $2^{-n}$ and can still contribute $\gg_x e^{sn/7}$ to $Z_n(s)$ if it misses 1. Controlling the full-circle mean of a kernel at a moving point misses precisely that word. For fixed $s>0$, even an upper bound $\log Z_n(s)\le (s/7-\epsilon)n$ at arbitrarily late dates would suffice. A direction to test is whether real and ternary information in the affine intercept can give a one-sided estimate near this specific endpoint.
