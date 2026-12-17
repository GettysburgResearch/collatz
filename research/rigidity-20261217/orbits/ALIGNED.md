# Simultaneous local estimates on arbitrarily shifted paths

**Proposed written theorem.** We combine [Tracks](../radicals/TRACKS.md), [Universal](../radicals/UNIVERSAL.md) and [Universal tests](../radicals/UNIVERSALTEST.md). There is **no real separation hypothesis** in the result below. A loss of initial rank imposes actual affine relations over the small field, which work equally well for the local conclusion. The only external Diophantine input for the local theorem is the classical rational Subspace Theorem. The statements about radicals and gcd use in addition the rational Vojta input of [Macro §4](../radicals/MACRO.md).

## 1. The conclusions

Take a fixed number m of positive shortcut paths under $2x'=3^e x+e$, $e=x\bmod 2$. They can be stretches of one trajectory at **arbitrary** lags, allowed to depend on the whole trajectory and to be much longer than the windows tested. Write $x_{a,i}$ for the states at date i on path a. Take fixed $h_a>0$ and assume, uniformly,
$$
                   \log_2 x_{a,i}=h_a H+o(H),\quad H\to\infty.
$$
Fix $\epsilon>0$, a total degree bound, a finite set S of primes, and $\eta_H\to0$. At a date i take **any** polynomial P of that degree bound with integer coefficients of log maximum at most $\eta_H H$. Use $z=P(x_{1,i},\ldots,x_{m,i})$.

* Unconditionally, for every $z\ne0$ we have
  $$
                       \sum_{p\in S} v_p(z)\log_2 p<\epsilon H .    \tag{1}
  $$
* Under Vojta, for every nonzero value z of an **affine** polynomial,
  $$
            \log_2 (|z|/\operatorname{rad}|z|)<\epsilon H.          \tag{2}
  $$
  In addition, for every pair of paths, either their two states have gcd below $2^{\epsilon H}$, or their ratio has reduced numerator and denominator at most $2^{\epsilon H}$. One may choose the exponent in the second alternative arbitrarily small, independently of the first.

Here is the one exception count for **all** the requested tests combined.

* In $\lfloor LH\rfloor+1$ consecutive observations with L fixed, at most $(\sum_a h_a+o(1))H$ dates are excepted.
* In N consecutive observations with $N/H\to\infty$, only $o(N)$ dates are excepted.

The latter assertion is uniform over how the paths or shifts are chosen. The exceptional set itself may depend on that choice. For example, on a cycle of subpower spread about its minimum $s=2^H$ and shortcut period $N\gg H$, $N/H\to\infty$, **every** nontrivial rotation agrees on the following $\lceil\epsilon H\rceil$ parities at $o(N)$ starts. Indeed equality of those parities implies $2^{\lceil\epsilon H\rceil}\mid x_{1,i}-x_{2,i}$ and the states are distinct. The same argument works with any two unrelated flat paths wherever the states are different. Counting starts of slightly shorter words shows that only $o(N)$ positions can even be *covered* by agreement runs of length at least $\epsilon H$ on the cycle. Each long run contributes at least half its positions as starts of agreements of half the stated length.

## 2. Why a rank loss does not cost the local tests

Use the scaled field $\mathcal L$ and small field k of Tracks. With $t\in[0,L]$ let $X_a(t)$ be the state at date $\lfloor tH\rfloor$ and $U_a(t)$ its cumulative multiplier from the start of the window. Put
$$
       V_t=3^{\lfloor tH/\log_2 3\rfloor}2^{-\lfloor tH\rfloor},
          \qquad Y_a(t)=\frac{V_t}{U_a(t)}X_a(t).
$$
The normalizing factors belong to $k^*$. By the uniform height hypothesis and the affine expansion,
$$
                 \lambda_\infty(Y_a(t)-V_t X_a(0))\le0 .
$$
Write $\mathcal B=\{z\in\mathcal L:\lambda_\infty(z)\le0\}$. This is an additive k-subspace. Choose an index set J giving a basis of the k-span of the classes of the $X_a(0)$ modulo $\mathcal B$. For every a choose $r_{aj}\in k$ giving its expression in that basis. Now
$$
                     Y_a(t)-\sum_{j\in J}r_{aj}Y_j(t)\in\mathcal B .
$$
The left side is a k-linear combination of **integers** in the sample. Its reduced denominator has log $o(H)$, so the real bound implies it belongs to k itself. Thus for every t the whole column of states is k-affine in the subcolumn J. These affine relations are exact in the field. No unknown small archimedean perturbations have been discarded.

Apply Tracks and Universal to J, which satisfies the initial separation required there. Use the field of all fixed-prime units with countably many anchors as supplied by Universal tests. That result applies simultaneously to this finite family of paths. In its one-round proof, record a path label at every state argument, and use the affine pullback from the initial state of that path at each coordinate. Add all m initial states to the anchors. Each coordinate still has the required small change between nearby times, and the reference-point and annihilator arguments are unchanged. Only the separable case of that result is used. The integral bound in Tracks now gives a set of length at most $\sum_{j\in J}h_j$ outside of which the J column is algebraically independent over this field.

At each remaining t substitute the k-affine expressions into a polynomial P over k. If the value is nonzero, the reduced polynomial in the J column is nonzero. Every nonzero coefficient has scaled absolute value one at all fixed finite places. Consequently the Gauss formula in Universal tests gives scaled local log zero at each of those places, proving (1) at this scale. A nonzero affine value comes either from a nonzero constant in k or from a squarefree linear polynomial after substitution. Clearing its small denominators and passing to primitive coefficients changes the log radical and log size by $o(H)$, proving (2) conditionally. For two states the substituted affine forms are nonconstant since both real logs are positive. If they are coprime, apply the conditional gcd conclusion to them. Otherwise they are proportional over k and their ratio has height zero. This proves the alternative.

At an ultralimit of exceptional dates, the actual observations are invertible affine substitutions over k of the limiting-time observations. Therefore all the preceding conclusions for **values** persist, by inserting those substitutions before reducing to J. For the pair assertion apply the same coprime or proportional argument to the substituted forms. A violation at a fixed positive margin is impossible at a time outside the exceptional set. Compact outer approximation as in [Past §5](PAST.md#5-a-finite-consequence-with-moving-times) proves the finite count. Split a longer segment into windows and then send L to infinity to get the second count.

## 3. A constraint even when a perturbation is small

For the cycle application one may take a fixed number of shifts simultaneously and test any integer determinant in their states, with entries of bounded degree and subpower coefficient size. It must either vanish exactly or have negligible two- and three-orders at almost every date. In particular a nonzero congruence to zero modulo $2^{\epsilon H}$ cannot be explained by choosing a different bounded-degree identity at each date. If a single common affine relation holds identically, (1) still applies to all the remaining nonzero tests.

For the gcd assertion it would be incorrect to drop the proportional alternative on arbitrary paths. Taking two identical paths already violates that strengthening. We have no proof of an exclusion of every proportional return on a cycle.
