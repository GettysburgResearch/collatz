# Without a height hypothesis, low modular slice rank forces a periodic law

**PROPOSED theorem.** This extends [All moduli](rank/ALL_MODULI.md) to trajectories that may escape even exponentially. It uses that note's elementary characteristic-zero lifting argument, but no height normalization, no distribution theorem and no tensor geometry conjecture. The conclusion concerns local statistics, with a precise limitation below.

## 1. Statement

Use any sequence of length N segments of ordinary shortcut or odd dynamics, $N\to\infty$. In the two versions the state x and its symbol w obey respectively
$$
 2x_{t+1}=3^{w_t}x_t+w_t,\quad w_t=x_t\bmod2,\qquad\text{or}\qquad
 2^{w_t}x_{t+1}=3x_t+1,\quad w_t=v_2(3x_t+1).
$$
In the odd version assume tightness of the symbols under uniform sampling. This follows on every fixed launch's growing prefixes since $\sum w_t\le2N+\log_2 x_0$ by multiplication. It also holds on primitive cycles read for one lap. No extra assumption is needed on the shortcut map.

Let $m\to\infty$, $m=o(N)$, and let $A(i,j,k)=x_{i+j+k}$ on $0\le i,j<m$, $0\le k\le N-2m$. For cycles one can use all N dates and arbitrary $m\le N$ tending to infinity with cyclic indices. Suppose on this sequence
$$
      A=Z+M G+L,\qquad M\in\mathbb Z_{>0},\quad M\to\infty ,
$$
where G is integral and Z has bounded rational slice rank. L takes rational values tight for the discrete topology, i.e. for each $\epsilon>0$ some fixed finite list contains all but $\epsilon$ of the error mass eventually. Vanishing arbitrary rational erasures are allowed.

**Then every subsequential stationary limit of the symbols sampled around a uniform date is supported on periodic sequences.** Equivalently it is a countable mixture of uniform laws on finite shift orbits. In particular, if the empirical laws converge to a law giving positive mass to nonperiodic sequences, the ranks must tend to infinity. No bound is needed on the rate of growth of the moduli.

## 2. Difference of two possible lifts

Draw a uniform cell and take a joint local limit of the symbol word and error array as in [All moduli §§2–3](rank/ALL_MODULI.md). In the shortcut case only the finite alphabet changes. In the odd case the tightness assumption puts all countably many limiting symbols in the ordinary alphabet almost surely. The date of the cell is asymptotically uniform. Write S for shift by one in time and the third error index.

For almost every observation $(w,E)$, the following set of complex numbers z is nonempty. Start $y_0=z$, use the stated affine equation with symbols w, and require that for every l the array
$$
             y_{i+j+k}-E_{ijk},\qquad 0\le i,j,k<l ,
$$
lie in the sum of three slice spaces with at most r singled-out vectors per leg, r the uniform rank bound. Indeed all the finite patterns recur on original samples at arbitrarily large moduli. Clear error denominators cube by cube and give each cube its own decomposition variables. The integral slice representations on the original cubes imply that no finite polynomial combination of the equations equals 1 over the rationals, by reducing a cleared identity modulo those moduli. A countable field quotient and an embedding in the complex numbers give the assertion. This is exactly the lift of that note and does not require any compact bound on the original x.

If two distinct z work, subtract. After division by their nonzero difference we have homogeneous Hankel arrays of bounded slice rank on all cubes for the sequence
$$
        Y_0=1,\qquad Y_{t+1}=b_t Y_t,\qquad
 b_t=3^{w_t}/2\quad\text{or}\quad b_t=3/2^{w_t}.
$$
The polynomial convolution argument of [All moduli §5](rank/ALL_MODULI.md) gives ordinary Hankel rank at most $6r$ and hence a linear recurrence. The ratio alphabet is already finite for shortcut time. In odd time the recurrence solved backwards gives $Y_t\ll Y_{t+1}$ on a tail since every ratio is at most $3/2$. Thus again there are only finitely many ratios. Dividing the recurrence by the last known Y shows that the last finitely many ratios determine the next one on a tail. Both symbol sequences are therefore eventually periodic.

For a stationary law almost every eventually periodic forward word is part of an everywhere periodic two-sided word: for each fixed period d the event of repetition on the whole forward half has the same mass as repetition starting at any earlier date and is contained in the corresponding event starting later. Intersect over dates, then take the union over d.

## 3. Uniqueness implies a rational stationary trajectory

Restrict to the invariant event of nonperiodic words if it has positive mass. By §2 the lift is unique almost surely there. It is rational. Indeed the set of possible z is invariant under every automorphism of $\mathbb C$ fixing $\mathbb Q$, since all the equations have rational coefficients. A nonrational algebraic z has another conjugate, and a transcendental z can be moved using a transcendence basis containing it. In either case the isomorphism extends to the algebraic closure. This contradicts uniqueness.

The unique rational z is measurable on this event. For each rational candidate, each cube's membership is a test on finitely many countable symbols and errors, and we intersect countably many such tests. Its affine successor is a possible lift on the shifted sample by restricting larger cubes. By uniqueness this successor equals $z\circ S$ almost surely. Thus the rationals themselves have a stationary trajectory.

If $v_2(z)<0$, the affine equation strictly decreases its 2-order at the next step in both models. This cannot occur with positive probability by recurrence to the countably many individual values. Hence almost surely all successive rationals are 2-integral. In shortcut time the requirement that the successor be 2-integral forces the bit by reduction modulo two. In odd time $2^{w_t}y_{t+1}=3y_t+1$ and $w_t\ge1$ first force $y_t$ odd, and oddness of $y_{t+1}$ then fixes $w_t$ exactly. Thus both rational systems are deterministic on the observed states. Almost surely each observed rational returns to itself, forcing a periodic forward word. This contradicts the restriction to nonperiodic words and proves the theorem.

## 4. What it says about an actual escape

In shortcut time an escape from a fixed launch has distinct states, so
$$
 \log x_N=\log x_0+(\log3)\sum_{t<N} w_t-N\log2+O(\log(N+1))
$$
by summing the positive log corrections over distinct integers. If its limiting word law under the rank assumption is ergodic, its frequency is a rational number $u/v$, necessarily **strictly greater** than $\log_3 2$. The growth rate on that subsequence is then positive. In particular an escape with $\log x_N=o(N)$ and an ergodic limiting symbol law must have unbounded modular slice ranks even with the allowed errors. The same reasoning on odd dates needs uniform integrability for the unbounded symbol mean.

A mixture of periodic laws can have irrational mean. Even an ergodic periodic limiting word does not force actual eventual repetition: zero-density deviations are invisible to this limit. Conversely (1) in All moduli rules out every periodic component on the invariant positive-mass set of finite positive rescaled heights, by irrational rotation. So this argument recovers that obstruction but cannot infer nonperiodic statistics or low rank on an arbitrary ordinary counterexample.
