# Quantitative decay of the inverse branch overlap

**PROPOSED.** The positive loss in [Law §1](../dual/LAW.md) has
a finite first moment on the positive half-line. We obtain
$$
                  \int_T^\infty L(t)\,dt\ll T^{-11/10}
                              \qquad(T\ge2).                     \tag{1}
$$
The argument couples the two *forward* parity codes of competing
inverse histories. A mismatch has a predictable location and a
biased sign. If there are few mismatches, the coupled affine
translations have limited time to maintain equal bits. All
probability laws below count words. No independence assertion is
made about an ordinary trajectory.

## 1. Strict crossing and the real correction

Use [Inverse §§1–2](../dual/INVERSE.md) with strict crossing, as
in [Tail §3](TAIL.md). At $s=e^t>1$ a stopped word w of length n
and weight q has
$$
 g_w=3^q/2^n\in(s,3s/2],\quad
 F_w(x)=(3^q x+B_w)/2^n,\qquad R_w=B_w/3^q .
$$
Every nonempty prefix has gain above one. With $\mu$ Haar
probability on $\mathbb Z_3$, its inverse cylinder
$E_w=\{2^nz\equiv B_w\bmod 3^q\}$ has mass $3^{-q}$.
The probability of w for independent bits of mean $3/4$ is
$$
                 {\bf P}(w)=3^q4^{-n}=g_w^2\mu(E_w).
$$
This is the same in forward and reverse order. A stopped word
means the first strict crossing in reverse time.

We first strengthen the bounded expectation of $R_w$. For the
reverse walk of products $G_j$ started at $0<G_0\le s$, let
$\tau$ be its first strict crossing and put
$Y=\sum_{0\le j<\tau}G_j/s$. Since the conditional expected
increment is $G_j/4$ and the stopped process is bounded above
by $3s/2$, telescoping through $\tau\wedge n$ gives
$\mathbb E Y\le6$ uniformly over these starting values.
In the expansion of $Y^k$ sort the k indices in nondecreasing
order. Given the penultimate date and the history through it,
the conditional expected sum over that date and all later ones
before crossing is at most 6 by the same bound. Induction gives
$\mathbb E Y^k\le k!6^k$, first for finite cutoffs and then by
monotone convergence. In particular $\mathbb E\exp(Y/12)\le2$.

Starting at $G_0=1$, Inverse §2 gives
$R_w\le(3s)^{-1}\sum_{j=1}^\tau G_j\le1/2+Y/3$.
Thus
$$
               {\bf P}(R_w>A)\le 2e^{-(A-1/2)/4}.               \tag{2}
$$
This is uniform in t for the stopped reverse law.

Write $G(t)=e^{2t}\mu(D>e^t)$ as in Law, and
$$
 L(t)=\tfrac14G(t+\log2)+\tfrac34 G(t-\log(3/2))-G(t).
$$
For $t\ge0$ it is $e^{2t}$ times the Haar mass of the overlap
between the two possible final branches of a crossing. Thus each
point counted has two stopped words ending in different bits.
On $T\le t\le2T$ discard points with any stopped history of
$R_w>A=20+20\log T$. By (2) and $e^{2t}\mu(E_w)\le{\bf P}(w)$,
the integrated cost is $O(T^{-4})$.

## 2. Two histories give one affine coupling

Take a remaining pair $w,w'$ with $q\ge q'$. Put
$d=q-q'$, $\ell=n-n'$. Their gains give
$$
                  |d\log3-\ell\log2|<\log(3/2).
$$
In particular $\ell\ge0$, and each $\ell$ permits at most one d,
since $2\log(3/2)<\log3$. The deeper cylinder is contained in
the other. Let v be the prefix of w of length $\ell$ and let
$q_v$ count its ones. Then $q_v\ge d$ by the prefix gain bound,
including equality when $\ell=0$.

Intersection and concatenation give
$$
 k=\frac{B_w-2^\ell B_{w'}}{3^{q'}}\in\mathbb Z,\qquad
 |k|\le \tfrac32 A\,2^\ell,\qquad
 k\equiv 3^{d-q_v}B_v\pmod{2^\ell}.                               \tag{3}
$$
Indeed $B_w\equiv3^{q-q_v}B_v\bmod 2^\ell$. Thus there are
$O(A)$ possible integers k after fixing v, independently of
$\ell$, n and $q'$. Negative exponents of three are units at two.

For a variable launch x of w, let $x_0=F_v(x)$ and take the
other launch to be $y_0=(3^d x+k)/2^\ell$. Then
$$
 y_0=3^{e_0}x_0+c_0,\qquad e_0=d-q_v\le0,\qquad
 c_0=(k-3^{e_0} B_v)/2^\ell\in\mathbb Z[1/3] .
$$
The denominator of $c_0$ divides $3^\ell$ and $|c_0|\le3A$
since $R_v\le R_w\le A$. The two endpoints agree identically
as affine functions of x by (3).

Run the two remaining words forward together, denoting their
bits by $u_j,v_j'$ and writing $y_j=3^{e_j}x_j+c_j$.
Their update is
$$
 \begin{aligned}
    v_j'&=u_j\mathbin{\mathrm{xor}}(c_j\bmod2),\\
    e_{j+1}&=e_j+v_j'-u_j,\\
    c_{j+1}&=(3^{v_j'}c_j+v_j'-3^{e_{j+1}}u_j)/2 .
 \end{aligned}                                                    \tag{4}
$$
To justify the parity rule, choose an integer x realizing w.
Then $y_0$ is integral at two and the final result of its word is
an integer. A first wrong parity would create negative binary order
and subsequent branches would lower it, so every bit is forced.
Conversely (4) makes sense for **all** choices of the first bits
$u_j$, with $c_j\in\mathbb Z[1/3]$ throughout, since the numerator
of the last line is even in this ring.

For a witnessing pair the terminal state at date $n'$ has
$(e_{n'},c_{n'})=(0,0)$ since the affine endpoints agree identically.
The last bits differ. Once $(0,0)$ is reached, every future bit
agrees. Hence this is a first visit to $(0,0)$ ending in a mismatch.
In particular at every earlier date with $e_j=0$, one has $c_j\ne0$.

## 3. Paying for each mismatch

Now generate the suffix bits $u_j$ independently with mean $3/4$
in **forward** order after fixing v and k. The event of a mismatch
at j depends only on the earlier bits by (4). At such a date the
increment of e is $1-2u_j$ and otherwise it is zero. Let $K_j$
count mismatches before j. Put $\rho=\sqrt3/2$. Then
$$
            3^{(e_j-e_0)/2}\rho^{-K_j}
$$
is a nonnegative martingale, since
$\mathbb E\,3^{(1-2u_j)/2}=\rho$.
Stopping at the K-th mismatch and using truncation and Fatou gives
$$
  {\bf P}(\text{K-th mismatch occurs and ends with }e=0)
                              \le 3^{e_0/2}\rho^K .              \tag{5}
$$
This includes every finite witnessing suffix with exactly K mismatches.

To see why the forward probability can be used, for a fixed pair of
words the possible t lie in an interval of length at most $\log(3/2)$
and $e^{2t}\mu(E_w\cap E_{w'})\le{\bf P}(w)$. At fixed $\ell,v,k$,
the prefixes of the random suffix which witness a pair are
prefix-free. Indeed any such prefix ends at $(0,0)$ with a mismatch,
and no longer prefix can do so again. The second word is determined
by (4). Therefore the integrated cost for these choices is at most
$\log(3/2)\,{\bf P}(v)$ times the probability of ever witnessing
such a suffix. This counts all possible lengths, without a time factor.

Averaging the prefactor in (5) over eligible v and enlarging to
all prefixes when bounding the expectation gives
$$
 \sum_v {\bf P}(v)3^{(d-q_v)/2}
 \le\sqrt{3/2}\left(\frac{\sqrt2(1+\sqrt3)}4\right)^\ell .
                                                                    \tag{6}
$$
The base is below $0.966$. Summing (5)–(6) and the $O(A)$ choices
in (3), the part with $\ell>200\log T$ or $K>8\log T$ costs
$$
          O\!\left(A\left(0.966^{200\log T}+\rho^{8\log T}\right)\right)
                        \ll T^{-11/10}.                          \tag{7}
$$
Here $8\log \rho<-1.15$ and $A=O(\log T)$.

## 4. Few mismatches cannot wait that long

Assume $\ell\le200\log T$ and $K\le8\log T$.
Because $n>T/\log(3/2)$ the suffix has at least $M=\lfloor T\rfloor$
bits for all large T. The following two exceptional events are
defined on the forward random suffix for any fixed v and k.

* Except with probability $O(T^{-10})$, every interval of length h
  in the first M bits contains at most $25h/32+100\log T$ ones
  among the $u_j$. The bounded independent Bernoulli tail bound
  gives at most $\exp(-2(h/32+100\log T)^2/h)\le T^{-12.5}$ per
  nonempty interval. Sum over the $O(T^2)$ intervals.
* Except with probability $O(T^{-9})$, no run of
  $\lceil40\log T\rceil$ matching bits inside the first M starts
  with $e_j\ne0$ and $K_j\le8\log T$. Indeed condition on all
  earlier bits. If the next h bits agree then
  $$
                    (3^{e_j}-1)x_j+c_j\equiv0\pmod{2^h}
  $$
  because equal parities through h departures force the two
  inputs to agree modulo $2^h$. For $e_j\ne0$,
  $v_2(3^{e_j}-1)\le2+\log_2|e_j|$, also for negative exponents.
  Since $|e_j|\le\ell+K_j$, the congruence prescribes at least
  $h-O(\log\log T)$ consecutive bits of the first trajectory,
  or is impossible. Each prescribed bit costs a factor at most
  $3/4$ in the conditional probability. This reasoning applies to
  any finite extension of the previous bits by choosing an integer
  realizing the first word. Sum over the at most M starting
  positions to obtain the stated bound.

Outside these events, consider any witnessing suffix. At all times
$j\le M$ the exponent satisfies $|e_j|\le\ell+K$ and the denominator
of $c_j$ divides $3^{\ell+K}$ by (4). The first event bound also
controls every interval of the second trajectory, adding at most K
to its count of ones. Thus over h steps the product of the multipliers
$3^{v_i'}/2$ is at most
$$
                 3^{100\log T+K}\,D^h,\qquad
                          D=3^{25/32}/2>1 .
$$
Iterate the last line of (4), whose additive term has magnitude
at most $3^{\ell+K}$. The geometric sum, the initial bound
$|c_0|\le3A$, and $\ell+K=O(\log T)$ give
$$
              |c_j|\le T^{O(1)} D^j .
$$
Consequently, whenever $c_j\ne0$,
$$
           v_2(c_j)\le \log_2(3^{\ell+K}|c_j|)
                         \le j\log_2 D+O(\log T).                 \tag{8}
$$

A matching run of length h with $e_j=0$ has nonzero starting
translation before the terminal identity. Along that run the
translation is multiplied by a power of three divided by
$2^h$, so $h\le v_2(c_j)$. By (8) the elapsed time at its end
is at most
$$
             j+h\le \lambda j+O(\log T),\qquad
                     \lambda=1+\log_2 D=(25/32)\log_2 3 .
$$
There are at most $\lfloor K/2\rfloor$ such maximal runs. If i
mismatches have already occurred at their start, the return to
zero exponent at the K-th mismatch requires $K-i$ to be a
positive even number. There is at most one run for each such i.
All the other runs have length $O(\log T)$ by the second event
bound, including runs clipped at M. Each mismatch adds one date.
Starting at zero and iterating these bounds gives
$$
             M\ll (1+\log T)^2 \lambda^{K/2}
                \ll(1+\log T)^2 T^{4\log\lambda}.
$$
This is impossible for large T since $4\log\lambda<0.86$.
The exceptional probabilities summed over $\ell\le200\log T$
and the $O(A)$ choices per prefix, with the prefix weights,
contribute $O(T^{-8})$. Together with (2) and (7) this proves
the bound of (1) over $[T,2T]$. Summing the dyadic intervals
proves (1) and in particular $\int_1^\infty t L(t)\,dt<\infty$.

## 5. Pointwise and accumulated losses

For $t\ge0$ the function $e^{-2t}L(t)$ is nonincreasing. It is
the measure of the intersection of two decreasing branch events.
Consequently
$$
       L(t)\le e^2\int_{t-1}^t L(u)\,du\ll t^{-11/10}
                                              \qquad(t\ge 3).     \tag{9}
$$

The integral estimate also gives the *same* decay rate for all
the losses of a walk above a specified height. Write $W_0=0$,
and give W independent increments $\log2$ and $-\log(3/2)$
with probabilities $1/4$ and $3/4$. Uniformly in the start t
and $H\ge3$,
$$
 \mathbb E\sum_{\substack{j\ge0\\t+W_j\ge H}} L(t+W_j)
                             \ll H^{-11/10}.                      \tag{10}
$$
Indeed the expected number of visits to any closed interval of
length one is uniformly bounded. After the first entrance, a
visit j steps later requires net displacement at least $-1$.
This probability is exponentially small in j by the negative
mean and bounded increments, using a sufficiently small positive
exponential moment. Condition on the first entrance and sum.
Now apply the integral inequality of (9) to each summand in
(10) and interchange the sum and integral. At $u\ge H-1$ the
integrand is bounded by $e^2L(u)$ times the expected number of
visits to $[u,u+1]$. Equation (1) proves (10), also for any
stopped subsum by positivity.

## Scope

A quantitative loss for two competing inverse histories does not
bound the probability of a particular ordinary launch. In
particular (1) supplies no claim of pointwise descent or of
uniform equidistribution at every ternary depth.
