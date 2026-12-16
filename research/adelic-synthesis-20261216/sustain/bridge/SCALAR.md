# Uniform scalar behavior on the high binary multiples

**PROPOSED, conditional on the pair bound (P) of [Gradient](GRADIENT.md).** Take the capacity gradient measure $\mu$ of that note and normalize each Fourier coefficient by $A(1)=\mu(\mathbb T)$. The high binary multiples become asymptotically scalar on this measure, uniformly over the remaining multiplier. We derive a positive linear approximation to ordinary signed label differences on any prescribed ternary progression. That application also uses [lean_assurance_lab, paper 355, C1358](https://rstation.ai/problems/collatz/papers/355). The approximation is asymptotic for each fixed filter and does not control a particular trajectory.

## 1. Statement

With $e(t)=\exp(2\pi i t)$ and $K(h)=\int e(ht)\,d\mu(t)$, put $\phi(h)=K(h)/A(1)$. For every $v\in L^1(\mu)$,
$$
  \boxed{\quad
    \lim_{r\to\infty}\sup_{q\in\mathbb Z}
       \left|\int v(t)\big(e(2^r q t)-\phi(2^r q)\big)\,d\mu(t)\right|
           =0 .
  \quad}                                                       \tag{1}
$$
Also, uniformly in $q\in\mathbb Z$ and for $a=2,3$,
$$
                 \phi(a2^r q)-\phi(2^r q)=O(r^{-1/8}).          \tag{2}
$$
By [Gradient (3)](GRADIENT.md), $\phi(2^r q)$ stays bounded away from zero for $1\le |q|\le2^r$ and large $r$. We do not claim convergence of these scalars.

## 2. Comparisons between four affine arms

An arm $u=(a,b)$ has integer $a\ge0$, $b\in\mathbb Z$, and grade
$$
                  \Gamma_N(u,X)=a+p_N(3^a X+b)
$$
over binary Haar $X$. For two arms use the signed interval $I_N(u,v;X)$ between their grades in the specified order, as in Gradient §2. Write
$$
 \begin{aligned}
   H(u,v)&=\lim_N\mathbb E\|I_N(u,v;X)\|_2^2,\\
   C_z(u,v)&=\lim_N\mathbb E\langle I_N(u,v;X),I_N(u,v;X+z)\rangle
              \quad(z\in\mathbb Z).
 \end{aligned}
$$
The first limit exists by Gradient §2 and reduction to the lower-grade arm as Haar variable. The second exists by polarization, since the four grades are grades of affine arms. Write $H(g,c), C_z(g,c)$ for the values at the canonical arms $(0,0),(g,c)$. For $a\le a'$ the general reductions are
$$
    g=a'-a,\quad c=b'-3^g b,\qquad
    H((a,b),(a',b'))=H(g,c),\qquad
    C_z((a,b),(a',b'))=C_{3^a z}(g,c).
$$
Interchanging the two arms does not change $H$ or $C_z$. In particular $H(0,h)=A(h)$, $C_z(0,1)=K(z)$. We have
$$
 |C_z(g,c)|\le H(g,c),\qquad
 g\le H(g,c)\ll1+g+\sqrt{\log(2+|c|/3^g)}.                       \tag{3}
$$
These follow from Cauchy–Schwarz, the gap martingale and Gradient §2.

For arbitrary arms use
$$
 \begin{split}
 |C_z(u,v)-C_z(u',v')|
  &\le(\sqrt{H(u,v)}+\sqrt{H(u',v')})\\
  &\hspace{12mm}\cdot(\sqrt{H(u,u')}+\sqrt{H(v,v')}).           \tag{4}
 \end{split}
$$
Indeed use Cauchy–Schwarz on each term of the difference of the two inner products, and telescope the difference of signed intervals. The same bound holds for $H$ by $z=0$.

For $L=1+g+\log(2+|c|/3^g)$ this gives
$$
               |C_{az}(g,c)-C_z(g,c)|\ll L^{3/4}
                         \qquad(a=2,3).                        \tag{5}
$$
For $a=3$ compare $(0,0),(g,c)$ with $(1,0),(g+1,c)$. The two perturbations have capacities $H(1,0)$ and $H(1,-2c)$, each $O(\sqrt L)$ by (3). For $a=2$ condition on the low bit $\delta$ of $X$ in the pair defining $C_{2z}$. After the first step the two new arms in the unread variable are
$$
       \left(u,\frac{3^u\delta+u}{2}\right),\qquad
       \left(g+v,\frac{3^v(3^g\delta+c)+v}{2}\right),
 \quad u=\delta,\quad v=(3^g\delta+c)\bmod 2.
$$
The variable for the other copy is now shifted by $z$. Each arm changes by at most one grade and the intercept in the relative affine relation between old and new arms has size $O(3^g+|c|+1)$. Thus each perturbation again has capacity $O(\sqrt L)$, and the new pair has capacity $O(L)$ by the triangle inequality for square roots of capacities. Apply (4) and average over $\delta$.

## 3. Reducing to a harmonic function

Start with a fixed canonical pair $(g,c)$ and reveal the first $r$ binary bits. Write $a_r$ for the lower grade, $g_r$ for the absolute grade gap and $c_r$ for the new relative intercept with the lower arm as Haar variable. Break ties by the initial ordering. The shifted copy at $X+2^r q$ has identical prefix records, and conditioning gives
$$
      C_{2^r q}(g,c)=\mathbb E C_{3^{a_r}q}(g_r,c_r).             \tag{6}
$$
The lower arm in the shifted copy is translated by exactly $3^{a_r}q$. This identity uses the reduction of a pair of signed intervals, so even a reversal of the grade order makes no change.

Put $V_r=|c_r|/3^{g_r}$. We use the uniform estimate
$$
                 \sup_r \mathbb E\sqrt{V_r}\ll_{g,c}1 .          \tag{7}
$$
Indeed let $M_1,M_2$ and $R_1,R_2$ be the real multipliers and offsets in the two $r$-step affine iterates before including their initial slopes and intercepts. Subtract the two resulting equations after matching their coefficients of $X$. Dividing by $3^{g_r}$ gives $V_r\le |c|M_2+R_1+R_2$. Both inputs are marginally Haar. The half moments of offsets and multipliers are bounded as in Gradient §3.

By (3) and (7) the variable $L_r=1+g_r+\log(2+V_r)$ has bounded expectation for this fixed pair. After a counted merger the terms of (6) are zero. Equations (5)–(6), Hölder's inequality and (P) therefore give
$$
   \sup_{q\in\mathbb Z}|C_{a2^r q}(g,c)-C_{2^r q}(g,c)|
            \ll\mathbb E[\mathbf1_{\tau>r} L_r^{3/4}]
            \ll_{g,c}r^{-1/8}\qquad(a=2,3).                     \tag{8}
$$
This proves (2).

Take any sequence $z=2^r q$ with $r\to\infty$. By (3) pass to a subsequence on which all the countably many $C_z(g,c)$ have simultaneous limits $C(g,c)$. Reading one bit in $C_{2z}$ as in (6), and using (8) for the possible factors $2$ and $3$, proves
$$
               C(g,c)=\mathbb E C(g_1,c_1).
$$
Here the initial grades are $0,g$ so $a_1=0$ or $1$. The same harmonicity holds for $H$. Also $|C|\le H$.

## 4. Uniqueness for these limits

We show $C$ is a scalar multiple of $H$. The crucial extra property beyond harmonicity is (4), which in the limit gives
$$
 |C(m,b)-C(m,0)|\le
      (\sqrt{H(m,b)}+\sqrt{H(m,0)})\sqrt{A(b)} .                 \tag{9}
$$
The same inequality holds with $H$ on the left.

From the fixed initial pair stop at the first date $J$ of a counted merger or a gap $m>g$, and write $E_m$ for stopping at gap $m$. Then
$$
 C(g,c)=\mathbb E[\mathbf1_{E_m} C(m,c_J)],\qquad
 H(g,c)=\mathbb E[\mathbf1_{E_m} H(m,c_J)].                      \tag{10}
$$
Indeed each new pair has the same transition law given its current canonical state, by the fresh Haar quotient. Apply bounded-time stopping first. On paths still running at time $t$ the bound (3) is $O(1+m+\sqrt{\log(2+V_t)})$. Its expectation restricted to that event tends to zero for fixed $m$ by (P), (7) and Cauchy–Schwarz. The stopped $H$ contributions converge by monotonicity in the time cutoff, and they dominate the stopped $C$ contributions.

By (3) and (10), $\Pr(E_m)\le H(g,c)/m$. Moreover
$$
                \sup_m \mathbb E\log(2+V_J)\ll_{g,c}1 .
$$
In fact $J\le\tau$ gives a bounded expected $\log(1+J)$ by (P), and $\sup_t V_t/(1+t)^4$ has bounded half moment by (7). On $E_m$, $|c_J|=3^m V_J$, so
$$
 \mathbb E[\mathbf1_{E_m} A(c_J)]
  \ll\sqrt m\,\Pr(E_m)+
         \sqrt{\Pr(E_m)\mathbb E\log(2+V_J)}
               \ll_{g,c}m^{-1/2}.                              \tag{11}
$$
Using (9) in (10) now costs $O_{g,c}(m^{-1/4})$ by Cauchy–Schwarz, since $H(m,0)\Pr(E_m)=O_{g,c}(1)$. Consequently
$$
  C(g,c)=\Pr(E_m)C(m,0)+o(1),\qquad
  H(g,c)=\Pr(E_m)H(m,0)+o(1).
$$
Apply this first at $(0,1)$, where $H(0,1)\ge1$. It follows that $C(m,0)/H(m,0)\to C(0,1)/H(0,1)$. The same ratio then gives $C(g,c)=C(0,1)H(g,c)/H(0,1)$ at every fixed pair, including the cases $H(g,c)=0$.

## 5. Back to the circle

For every fixed $a\ge1$,
$$
       C_z(0,a)=\int |1+e(t)+\cdots+e((a-1)t)|^2e(zt)\,d\mu(t)
$$
by telescoping the adjacent intervals. The subsequence argument in §§3–4 shows that the right side minus $\phi(z)A(a)$ tends to zero uniformly for $z=2^r q$. Otherwise pick a violating sequence and pass to its convergent subsequence. The squared polynomials in this formula span the even trigonometric polynomials by second differences in $a$.

For the remaining tests, the proof in [Gradient §6](GRADIENT.md) gives
$$
     \sup_{q\in\mathbb Z}\left|
        \Im\int |P(t)|^2 e(2^r q t)\,d\mu(t)\right|\to0
$$
for every trigonometric polynomial $P$. Indeed the two copies have identical counted partitions through $r$ for **every** $q$. On the event of at most two classes at $\lfloor r/2\rfloor$ the inner product in Gradient (10) is real, and the exceptional estimate (11) there is independent of $q$. By approximation this imaginary-part statement holds for every real $L^1(\mu)$ weight. Symmetry of $\mu$ makes the real part zero for odd real weights. Density of trigonometric polynomials now proves (1), including complex weights.

## 6. Positive prediction from a prescribed ternary progression

Let $f$ be as in Gradient (5) and put $\Delta_a f(x)=f(x+a)-f(x)$ for integers $a\ge1$. Fix $k\ge1$, a residue $b\bmod 3^k$ and a sign $\epsilon=\pm1$. There is a sequence of finite lists of **positive** weights $w_i$ and signed shifts
$$
             h_i=\epsilon q\,2^{r_i}\equiv b\bmod3^k
$$
with one fixed positive $q$ and distinct exponents in each list. As the lists advance, $\min_i r_i\to\infty$, $\sum_i w_i^2\to0$ and $\sum_i w_i\le C$ for a constant independent of $b,k$. The same lists work for all such labels $f$ and each fixed $a$ in
$$
 \boxed{\quad
 \lim_{\rm lists}\limsup_{Y\to\infty}
   \frac{\sqrt{\log_2 Y}}Y\sum_{Y\le x<2Y}
   \left|\Delta_a f(x)-\sum_i w_i\,\Delta_a f(x+h_i)\right|^2=0 .
 \quad}                                                         \tag{12}
$$

Choose $1\le q\le3^k$ with $\epsilon q\equiv b\bmod3^k$ and let $r$ run over sufficiently large multiples of the order of two modulo $3^k$. By Gradient (3) the numbers $\phi(\epsilon q2^r)$ are at least an absolute $\eta>0$, once $r$ is large enough. The functions $e(\epsilon q2^r t)/\phi(\epsilon q2^r)$ converge weakly to one in $L^2(\mu)$ by (1). Their norms are bounded. The averages over the first $m$ elements of a suitable subsequence of the tail converge strongly to one. For example at each stage select the next centered function to have inner products of modulus at most $2^{-j}$ with the earlier choices at stage $j$ and expand the squared norm. Taking longer averages in successively later tails gives the required lists with $w_i=1/(m\phi(h_i))$. Multiplication by the bounded polynomial $1+e(t)+\cdots+e((a-1)t)$ preserves convergence for fixed $a$. Now apply Gradient (5) to each fixed list. The sign in the Fourier shift convention does not affect the squared integral since the coefficients are real.

The same assertion holds when the sum is taken only over $x\equiv c\bmod3^k$, even with the compensating factor $3^k$, by nonnegativity and fixed $k$. Choose $b\equiv-1-c$ and $a=3^k$. Each predictor in (12) then has the exact lower-scale form, for sufficiently large $x$,
$$
       \Delta_{3^k} f(x+h_i)=
            \Delta_{2^k} f\left(2^k\frac{x+h_i+1}{3^k}-1\right).
$$
Indeed $T^k(2^k u-1)=3^k u-1$ follows from $k$ consecutive odd departures. Both arguments have this form and all intermediate states grow with $u$. This transfers signed differences to a physical factor $(2/3)^k$ with bounded total positive weight. The weights need not sum to one. The limits require each filter, including its shifts, to be fixed before the octave grows. Iterating to a fixed starting integer with controlled error is not justified by (12).
