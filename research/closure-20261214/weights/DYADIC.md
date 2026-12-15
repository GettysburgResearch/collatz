# High Fourier moments of the dyadic parity law

**PROPOSED theorem, elementary probability and arithmetic.**
Write $T(x)=(3^e x+e)/2$ on $\mathbb Z_2$, $e=x\bmod 2$.
Let $\eta_p$ be the probability law on $\mathbb Z_2$ for which successive
parities of $T$ are iid Bernoulli-$p$. This specifies a unique probability
by the parity bijection at each finite level. Use the dual group
$\mathbb Z[1/2]/\mathbb Z$ with counting measure and the Fourier convention
$\widehat\eta(\xi)=\int e^{2\pi i \xi x}\,d\eta(x)$, where the pairing is
read modulo one.

For each $0<p<1$ there is a finite $d_0=d_0(p)$ such that
$$
       \boxed{\qquad \sum_\xi |\widehat\eta_p(\xi)|^{d_0}<\infty .\qquad}      \tag{1}
$$
More quantitatively there is $C=C(p)<\infty$ such that for every $n\ge1$,
$d>C$,
$$
   \sum_{\operatorname{ord}(\xi)\in\{2^{2n-1},2^{2n}\}}
              |\widehat\eta_p(\xi)|^d\ \le\ n^{\,1-d/C}.             \tag{2}
$$
Thus for all sufficiently large integers $d$, the $d$-fold convolution
of the parity law has a continuous Haar density with absolutely convergent
Fourier series. This density tends uniformly to one as $d\to\infty$,
since $|\widehat\eta_p(\xi)|<1$ at every nonzero frequency by full support.

In [global/ADDITIVE (3)](../global/ADDITIVE.md), this proves
$A_d(p)=0$ for all sufficiently large even $d$. In particular its (5)
gives a $2^{o(n)}$ estimate for the Fourier moment of the
**ordinary inverse sets** there under that note's additional hypotheses.
We do not obtain (1) for a specific small $d$ such as six. The constants
in the argument are large. Also (1) concerns the dyadic law, with no
direct pointwise conclusion for a trit target.

The strategy of paying for sparse jumps by an entropy argument is
inspired by [PR 231, GAPS][G]. Here the boundary conditions are
different. We start at an unknown dyadic frequency and end at
**exactly zero**. In particular, every intermediate phase is trit
integral. This gives a short congruence test on the time of a jump
and a way to reconstruct many intervening labels for free. The proof
below is self-contained and includes zero drift $p=\log_3 2$.

[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md

## 1. The entropy bound

Use natural logs and entropies. A clock $r_i\in\{0,1,2\}$ has
reference law $\pi=\operatorname{Bin}(2,p)$.
Take **any** joint law of a frequency $\xi$ of order as in (2)
and of $n$ clocks $r_0,\ldots,r_{n-1}$. Set $x_0=\xi$ and compute
$x_{i+1}$ by multiplying $x_i$ by four and dividing by $3^{r_i}$
in the dyadic character group. Use the centered representatives
$$
       3^{r_i}x_{i+1}=4x_i+a_i,\qquad
       -1/2<x_i\le1/2,\qquad a_i\in\mathbb Z,\quad |a_i|\le7.
$$
These labels are deterministic given $\xi$ and clocks through $i$.
We have $x_n=0$, $x_i\ne0$ for $i<n$. Every $x_i$ is also a
rational number integral at three. Write $V_i=v_3(x_i)$ for
$i<n$. The jumps are the nonzero labels. In particular there
is a jump at $n-1$. Let $J$ count the jumps, $B=\mathbb E J$,
$$
                K=\mathbb E_\xi D\big(
        \mathcal L((r_i)_{i<n}\mid\xi)\ \Vert\ \pi^n\big).
$$
Thus $K$ is the divergence of the whole process from drawing $\xi$
as before and then independent clocks with law $\pi$.

We claim
$$
                  H(\xi)+\log(n+1)\ll_p B+K .                     \tag{3}
$$
We give an encoding of $\xi$ given the clocks. We use the elementary
concentration bound $2\exp(-c u^2/l)$ for deviations of size $u$
of a sum of $l$ independent bounded increments. This follows by
exponential Markov since the log moment generating function of a
centered bounded variable is $O(t^2)$ for bounded $t$.
Scan the path in consecutive intervals. Starting at $s<n$,
run through $h$ zero labels to the next jump $t=s+h$.
In some cases also take extra steps after that jump. Then
resume at the first unused step. Decisions are made using
$\xi$ and observed clocks only.

We will verify the following facts for each interval, uniformly
in the entrance data ($\xi$ and clocks strictly before $s$).

* Given the clocks, its length and a backward reconstruction of
  $x_s$ from the phase at its right end can be coded in
  $O_p(\log(2+h))$ bits.
* Except on a specified event, $\log(2+h)$ is bounded by a
  constant times the number of jumps in the interval.
  The exception is decided by its end. For dyadic $N$ the
  conditional probability under the reference law of the exception
  with $N\le h<2N$ is $O_p(N^{-c})$ for some $c=c(p)>0$.

Here is why this suffices. Charge the exceptional intervals
$Y=\log(2+h)$ and all others zero. Uniformly at an entrance,
$\mathbb E_{\rm ref} e^{\lambda Y}\le C_0$ for small $\lambda>0$
by dyadic summation. Iterate this inequality over the at most $n$
intervals, stopping when the scan ends. This gives
$\mathbb E_{\rm ref}\exp(\lambda\sum Y-(\log C_0)\#\text{intervals})\le1$.
By the entropy inequality $\mathbb E Z\le K+\log\mathbb E_{\rm ref}e^Z$
and the fact that each interval contains a jump, we have
$$
                \mathbb E\sum_{\rm intervals}\log(2+h)\ll B+K .
$$
The codes below give the interval lengths in forward order,
using prefix codes for $h$ and a bounded number of type bits.
Since the total length $n$ is known, decoding back from $x_n=0$
gives $H(\xi\mid(r_i))\ll B+K$. Also every interval has length
at most $C(1+h)$, giving $\log(n+1)\ll\sum \log(2+h)$.
Finally $K$ dominates the mutual information between $\xi$ and
the clocks. This proves (3) once we justify the two facts.

## 2. Tests at a long run

For bounded $h$ take only the run and jump and give the jump
label. Otherwise put $N\le h<2N$ with $N$ dyadic and sufficiently
large. Write $m=\sum_{s\le i<t}r_i$. Until the jump,
$$
                   x_t=4^h 3^{-m}x_s,\qquad V_t=V_s-m .           \tag{4}
$$
Fix $\alpha=1/4$. All probability bounds in this section are
under the reference law. At any fixed candidate $h$, each
possible $m$ has probability $O_p(N^{-1/2})$ by the binomial
atom bound.

### A. $|x_t|\ge 1/8$ and $V_t\le N^\alpha$

There are $O(N^\alpha)$ options for $m$, and for each, at most
two possible $h$ by the real size in (4). This costs
$O(N^{\alpha-1/2})$ in probability. Declare the interval
exceptional, take it through the jump and give the label.

### B. $|x_t|<1/8$

Then $0<|a_t|<3^{r_t}$ since $|4x_t|<1/2$. Trit integrality
of $x_{t+1}$ implies $V_t<r_t\le2$. Thus there are only two
options for $m$.

Put $P=\lceil C\log N\rceil$ for a sufficiently large fixed $C$.
Take $P$ steps beginning at the jump, or all remaining steps
if fewer, and give all their labels. In the latter case declare
an exception. This costs $O(PN^{-1/2})$ in probability since
there are at most $P$ candidates for $h$.

In the full $P$ steps we only need to bound the probability of
fewer than $\epsilon P$ jumps, which we declare exceptional.
For each fixed candidate $h$, future clocks beginning at $t$ have
the same iid law, independent of the first $h$ clocks. In a union
bound over $h$ we may use a **common** future string to count
candidates, then average. Let $R$ be its sum of clocks. By bounded
independent increments, the contribution from $R<pP$ is at most
$O(Ne^{-c_p P})$, negligible with our choice of $C$.

Fix these $P$ clocks with $R\ge pP$, their labels, and $V_t=0$ or
$1$. By expansion there is a known integer $Z$ with
$3^R x_{t+P}=4^P x_t+Z$. Trit integrality gives
$$
            4^{P+h}3^{V_t}(3^{-V_s}x_s)\equiv -Z\pmod{3^R}.       \tag{5}
$$
The parenthesis is a known unit. Thus $h$ is uniquely determined
in $[N,2N)$, if it exists. Indeed four has order $3^{l-1}$
modulo $3^l$ by cubing, and $3^{R-V_t-1}>2N$ by choosing $C$ large.
The number of strings of labels with fewer than $\epsilon P$
jumps is at most $\exp(o_\epsilon(1)P)$ by the binomial bound,
where $o_\epsilon(1)\to0$ as $\epsilon\downarrow0$.
Choose $\epsilon$ small after $C$. Multiplying by the
$O(N^{-1/2})$ bound for $m$ gives the required power saving.

### C. $V_t>N^\alpha$

This entails $|x_t|\ge1/8$ by B. Write
$\mu=\log4-2p\log3$. When $\mu<0$, (4) and $|x_s|\le1/2$
require a large deviation of the sum of log multipliers over
the $h$ steps. Even after summing over $h$ this costs
$O(Ne^{-c_p N})$. Declare an exception and take the single
jump as in A.

Now take $\mu\ge0$. Set $H=\lfloor N^\alpha/8\rfloor$ and take
$H$ steps beginning at the jump. We first prove that these steps
exist and that **no labels in this part need be coded**. Locally
from $t$ write
$$
 R_j=\sum_{t\le i<t+j}r_i,\quad S_j=j\log4-R_j\log3,\qquad
 L_j=e^{S_j}x_t-x_{t+j}\qquad (0\le j\le H).
$$
For each such $j$ within the path, $L_j$ is an integer. In fact
its denominator divides $3^{R_j}$ by expansion and both terms
are trit integral since $V_t\ge8H$. Also $|L_j|\le4^j$.
If $t+j=n$, we would have $L_j\ne0$ divisible by $3^{6H}$, a
contradiction. Thus $t+H<n$. In backward decoding use
$$
                 L_H\equiv -x_{t+H}\pmod{3^{6H}} .
$$
Its size bound gives uniqueness, so we recover $x_t$ and hence
$x_s$ by (4). The clock string and the coded value of $h$ suffice.

It remains to show that the number of jumps in this part is
at least $c_p\log H$ except with probability $O(H^{-c'_p})$.
Declare an exception when this fails. Under the reference law
we may first prove the probability bound for fresh iid clocks
at any fixed such $x_t$. The event that $t$ is the first jump
is known just after drawing $r_t$. Conditioning on that clock
costs at most a factor $1/\min_r\pi(r)$, and subsequent clocks
are still iid. Thus summing over first-jump histories does not
lose a factor $N$.

The relation $a_{t+j}=4L_j-3^{r_{t+j}}L_{j+1}$ gives a restriction
on every zero run of length $l$ from a date $j$ with $L_j\ne0$:
$$
               3^{R_{j+l}-R_j}\ \mid\ L_j .                      \tag{6}
$$
Except with probability $O(H^{-2})$ we have $R_{j+l}-R_j\ge p l$
on all subintervals of length $l\ge C_p\log H$, by concentration
and a union bound.

If $\mu>0$, except for a further probability $O(H^{-2})$ we have
$S_j\ge\mu j/2$ throughout $C_p\log H\le j\le H$, increasing
$C_p$ if necessary. So $L_j\ne0$ there because $|x_t|\ge1/8$.
Any zero run from $j$ there has length at most $C'_p j$
by (6) and $|L_j|\le4^j$. Each such run or jump multiplies the
date by at most a constant, hence $\gg_p\log H$ jumps are needed.

Suppose $\mu=0$. With probability $1-O(H^{-c})$ all the following
hold:
$$
 \max_{j\le H}|S_j|\le H^{3/5},\qquad
 \max_{j\le H} S_j\ge H^{2/5},\qquad
 |S_i-S_j|\le H^{3/8}\quad (|i-j|\le H^{2/3}).                    \tag{7}
$$
The first and third follow from bounded-increment concentration.
For the middle one stop the centered walk at exit from
$(-H^{9/20},H^{2/5})$. The expected time to exit is
$O(H^{9/10})$ by stopping the squared walk minus variance times
time, initially with a bounded cutoff. The chance of a lower
exit is $O(H^{-1/20})$ by stopping the walk itself, using bounded
overshoots. This proves (7).

On a one-sided interval of length $\lfloor H^{2/3}\rfloor$
adjoining a maximizing date, $S_j$ tends uniformly to positive
infinity by (7). Thus $L_j\ne0$ there. But $|L_j|\le 2e^{H^{3/5}}$
throughout by the first bound, so (6) restricts all zero runs
in that interval to length $O(H^{3/5})$. This forces
$\gg H^{1/15}$ jumps and finishes case C.

These cases verify both facts of §1. In each case the coded
data, including the type, specify exactly how many steps the
scan took and reconstruct the path in the given interval
backwards once the phase at its right end is known.

## 3. Paying for the jumps

For a two-step parity word $w=(e_0,e_1)$ with $r=e_0+e_1$ set
$D(w)=3^{e_1}e_0+2e_1$. Then $x=3^{-r}(4T^2x-D(w))$.
Conditional on $r$, the two possible words at $r=1$ are equally
likely with $D(w)=1,2$. At $r=0,2$ there is no choice. Iterating
the Fourier identity gives
$$
 |\widehat\eta_p(\xi)|\le g(\xi)=\mathbb E_{\pi^n}W,\qquad
 W=\prod_{i<n}m(x_i,r_i),\qquad
 m(x,r)=
 \begin{cases}
       |\cos(\pi(3^{-1}x))|,&r=1,\\
       1,&r=0,2 ,
 \end{cases}
$$
where $3^{-1}x$ uses dyadic character division. The modulus makes
the representative immaterial.

For the arbitrary joint law of §1 put $L=\mathbb E[-\log W]$.
If $|x_i|\ge1/18$ and $r_i=1$, the mask is at most
$\cos(\pi/54)<1$ by the triangle inequality for distance to the
nearest integer. Given $\xi$ and past clocks, each such active
date either has conditional probability at least $\pi(1)/2$ of
$r_i=1$, or has a conditional divergence cost bounded below by
a positive constant. Thus the expected number of active dates is
$O_p(L+K)$. At any jump at least one of $|x_i|,|x_{i+1}|$ is
$\ge1/18$, since $4+3^{r_i}\le13$ and the label is a nonzero integer.
As $x_n=0$, this bounds $B$ as well. Consequently (3) gives
$$
                 H(\xi)\le C(L+K),\qquad
                 \log n\le C(L+K).                               \tag{8}
$$

Finally take the law of $\xi$ proportional to $g(\xi)^d$ on the
indicated orders, with normalizing sum $Z$. If $Z=0$ there is
nothing to prove. Conditional on $\xi$, use density $W/g(\xi)$
relative to $\pi^n$. Directly from the definitions,
$$
         K+L=\mathbb E[-\log g(\xi)],\qquad
         \log Z=H(\xi)-d(K+L)\le (1-d/C)\log n .
$$
This proves (2).


[check_dyadic_fourier.py](check_dyadic_fourier.py) checks finite
Fourier pairings, the endpoint conventions and the reconstruction
identities of the scan. The asymptotic estimates use the argument
above.
