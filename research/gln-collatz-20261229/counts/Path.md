# One increasing cutoff path suffices

**Explore · PROPOSED.** This strengthens [Binary](Binary.md).
We no longer select the positive part in each individual row.
There is one signed tail at each date. Its cutoff can move by
at most one, always in the same direction. The elementary
implication from failure uses (9), (10) and the arithmetic checks
in Binary. The converse uses (12).

## 1. Statement

Let $Q_t(x)$ count odd departures in t steps of the shortcut
$T(2u)=u$, $T(2u+1)=3u+2$ on positive integers. Consider
integer paths $h_0=0$, $h_{t+1}-h_t\in\{0,1\}$ with
$h_t\ge .63 t$. Put
$$
  L_t(h)=\sum_{\substack{1\le x\le2^t\\Q_t(x)\ge h}}
                   \frac{3\mathbf1_{x\equiv2\bmod3}-1}{x},
   \qquad
  V_N=\frac1N\max_{\text{paths}}\sum_{t<N}L_t(h_t).
$$
These are finite rational sums. Every admissible path is itself
the odd-count path of one length-N parity word, ending with any
legal extra bit when needed. There is no lower bound on the
counts at intermediate dates for the x in the sum.

If a least positive failure M exists, then
$$
              \boxed{\displaystyle
                    \liminf_{N\to\infty} V_N>.018/M .}           \tag{17}
$$
If all inputs converge, $V_N\to0$ by (12) of Binary and
eventual departure from these tails on each fixed input.
Consequently it would suffice to prove $\liminf V_N\le0$.
No such upper is proved here.

## 2. A boundary above the reference

Use the notation of Binary. Put $q_t=Q_t(M)$, $a=4/7$ and
$R_t=\max_{i\le t}(q_i-ai)$. Mark t=0 and all strict new
record dates. Put
$$
  b_t=\begin{cases}
        q_t&\text{at marked dates},\\
        \lfloor at+R_t\rfloor+1&\text{otherwise}.
       \end{cases}
$$
Then $b_t\ge q_t\ge\beta t$ for some $\beta>.63$,
and $b_{t+1}-b_t\in\{0,1\}$. In fact at an unmarked
next date the running maximum stays fixed, and the formula
advances by at most one, also when the present date is marked.
At a new record $q_{t+1}>a(t+1)+R_t$ and
$q_{t+1}\le q_t+1\le b_t+1$, which proves the assertion.
Moreover at a marked t one has
$$
                      b_{t+d}>q_t+ad\qquad(d\ge1).             \tag{18}
$$
At least $(.63-a)N/(1-a)-O(1)$ dates before N are marked, as
in Binary.

## 3. A fair walk gives a monotone test

Use independent fair bits $X_i$ and $S_t=\sum_{i=1}^t X_i$.
For $0\le t\le N$ put
$$
 K_t=\min_{t\le j\le N}\big(b_j-S_j+S_t\big),
       \qquad U_t(k)=\Pr(K_t\le k).
$$
Thus $U_t(k)$ is the probability of reaching or exceeding the
boundary by date N starting at $(t,k)$. The exact recursion
$K_t=\min(b_t,K_{t+1}-X_{t+1})$, with $K_{t+1}\le b_{t+1}$,
shows $K_{t+1}-K_t\in\{0,1\}$. Write $P^*$ for the forward
expectation on functions, $P^*U(k)=(U(k)+U(k+1))/2$.
First-step conditioning gives
$$
       U_t-P^*U_{t+1}\ge0,
       \qquad (U_t-P^*U_{t+1})(q_t)>.184
                       \quad\text{at marked }t<N .              \tag{19}
$$
Indeed at those points $U_t(q_t)=1$ and (18) implies that
a future walk whose partial sums stay at most $4d/7$ gains in
d tosses will never return to the upper region.

For clarity the probability of this last event is $>.184$
even for infinite time. Use $z=13/12$ so that
$z^{7S_d-4d}$ is a nonnegative supermartingale by
$(1+z^7)/2<z^4$. Count the words surviving through 32
steps by Pascal addition, dropping the entries above $4d/7$
after each step. From an ending value $S_{32}=k$, the
probability of ever crossing thereafter is at most
$z^{7k-128}$ by stopping at a crossing or at a finite
time and then taking limits. Averaging the complementary
lower bound on surviving words gives $>.184$ by
[check_path.py](check_path.py).

We also have, uniformly in N and $k\le.63t+2$,
$$
                         U_t(k)\ll e^{-c t}                     \tag{20}
$$
for an absolute $c>0$. A hit after d steps requires at least
$\beta d+(\beta-.63)t-2$ additional ones. Sum the exponential
bound with tilt $4/3$ from Binary over all $d\ge0$.

## 4. Pair with the actual integer counts

Telescope $\langle m_t,U_t\rangle$ from t=0 to N using
the heat recursion (9) of Binary. The terminal pairing is
nonnegative. By (19) and the presence of M at the marked
dates after $2^t\ge M$, this gives
$$
 .184\frac{.63-a}{1-a}\frac NM-O(1)
 \le \langle m_0,U_0\rangle +
      \sum_{t<N}\langle f_{t+1}+b^{\rm edge}_{t+1},U_{t+1}\rangle
     +\frac12\sum_{t<N}\sum_k d_t(k)U_{t+1}(k+1).
$$
Here $b^{\rm edge}$ is the range correction called b in
Binary, distinct from the boundary above. The first two
terms on the right are at most $.016 N/M+o(N)$ by (10),
the summable high part of the range correction and (20).

The last double sum is the expectation of
$\sum_{t<N}L_t(K_{t+1}-1)$. Clamp the lower cutoff by taking
$$
              h_t=\max(\lceil.63t\rceil,K_{t+1}-1).
$$
This is a legal path in every realization, since the maximum
preserves the two increment bounds and $K_{t+1}\le t+1$.
The absolute cost in expectation is $O(1)$ in total by
(20) and $\|d_t\|_1=O(t+1)$. Consequently the double sum is
bounded by $NV_N+O(1)$. Now
$$
          2\left(.184\cdot\frac{.63-4/7}{1-4/7}-.016\right)
             >.018,
$$
as desired. No assertion about a typical parity word is used.

## 5. One infinite path

With (12) of Binary, there is even one infinite admissible path with
$\limsup_N N^{-1}\sum_{t<N}L_t(h_t)>.018/M$ under failure.
Use the same walk for all t and minimize over all future dates
in $K_t$. The minimum is attained almost surely, since the
fair walk has speed $1/2<\beta$. Equations (18)–(20) and
the finite telescoping proof apply unchanged. Now the signed
tails are uniformly bounded by (12). The upper Fatou inequality
shows that the expectation of the limit superior is at least
the limit superior of the expectations, which proves the claim.
This infinite path may be a genuinely 2-adic address. The
assertion never replaces it by an ordinary launch.

[check_path.py](check_path.py) also checks the exact count
recursion of Binary to depth 12. These checks do not bound
the maximum in (17) at large N.
