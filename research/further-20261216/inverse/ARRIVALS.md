# Simultaneous first arrivals in exponentially thin intervals and progressions

**Proposed written application, conditional on the inputs below.**
This gives counts at supplied endpoints. It does not show that
a specified launch reaches any one of them.

For the shortcut \(T(v)=(3^u v+u)/2\), \(u=v\bmod2\), fix an odd
positive y prime to three. Let N be the desired number of odd
departures from a central launch x, let s denote its shortcut
time, and put \(Z=2^s3^{-N}\). Given any class \(r\bmod D\),
\(D\ge1\), an integer \(R\ge1\) and a real \(L\ge0\), count
positive x in that class such that **each** arm
\[
             X=3^h x+d,\qquad
             0\le h\le R,\qquad |d|\le2^R                      \tag{1}
\]
has the following properties, with h and d integral.

* The first arrival at y is at time s. Every earlier state,
  including X, is strictly above y.
* There are exactly \(N-h\) odd departures.
* The real affine intercept satisfies
  \[
                  0< y-3^{N-h}2^{-s}X\le 2^{-L}.              \tag{2}
  \]

Write \(A(y)\) for the count. In particular the centers lie in
the interval \([Z(y-2^{-L}),Zy)\). The width parameter L can be
arbitrarily large. The results use the adjusted clock \(s-L\).
All logs are natural unless the base is indicated. Put
\[
 \gamma=\log_2 3,\quad
 f(b)=b\log b-(b-1)\log(b-1)-\log3,\quad g(b)=b\log2-\log3 .
\]
Let \(b_*>1\) satisfy \(f(b_*)=0\). This root is unique by strict
increase, and \(\gamma<b_*<2\), since \(f(b)\le g(b)\) with
equality only at two.

## 1. Results

Suppose \(s-L=bN+O(1)\) for fixed \(b>\gamma\). For arbitrary
sequences of parameters with \(R+\log D=o(N)\), including all
choices of r, we have
\[
 \begin{aligned}
  \min_y A(y)&=
     \begin{cases}
       0\quad\text{eventually},& \gamma<b\le b_*,\\
       \exp(N(f(b)+o(1))),& b>b_*,
     \end{cases}                                                \tag{3}\\
  \max_y A(y)&=
     \begin{cases}
       \exp(N(g(b)+o(1))),&\gamma<b<2,\\
       \exp(N(f(b)+o(1))),&b\ge2.
     \end{cases}                                                \tag{4}
 \end{aligned}
\]
Both extrema use all odd positive y prime to three. For
\(b\ge2\) the exponent is therefore uniform even in y. In the
first case of (4) the construction may use an exponentially
large y. The positive lower exponents also hold, up to any
specified loss \(\epsilon>0\), on \(R+\log D\le c_\epsilon N\)
for small enough \(c_\epsilon>0\) depending on the slope.
The statements are insensitive to replacing \(O(1)\) by
\(o(N)\), except possibly the zero assertion at \(b=b_*\).

The simultaneous demands (1), first hitting, shrinking width
and a growing arithmetic progression thus leave the extremal
exponents of the simpler individual-word problem intact. In
particular the maximum exponent in (4) agrees with the
constant-allowance case of
[PR 243, Ceiling](https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/coordinator/CEILING.md).
Its upper bound is an input to the assertion for \(b>2\).

There is also a quantitative result near two, using a stronger
mixed-modulus counting input. There exist absolute \(c,C,c_0>0\)
such that whenever
\[
  \Delta=s-\lfloor L\rfloor-2N,\quad H=\max(R,v_2(D)),\qquad
         H+|\Delta|+\log D\le cN ,
\]
for all sufficiently large N and all y,
\[
 \boxed{\qquad
     A(y)\ge c_0\frac{2^{s-L}}{3^N D\sqrt N}
                \exp\big(-C(H^2+\Delta^2)/N\big).
       \qquad}                                                   \tag{5}
\]
One may additionally require a common final odd-to-odd
halving count \(e=\lfloor L\rfloor+O(1)\) on all the arms and
all the counted launches. In particular all their intercepts are
\(\asymp 2^{-L}\). For \(H,|\Delta|=O(\sqrt N)\), this is
within a factor \(O(\sqrt N)\) of the interval upper bound
\(1+2^{s-L}/(3^N D)\), even when the odd part of D is
exponentially large.

## 2. Upper bounds and inputs

Use only the central arm. Read a parity word from its endpoint
backwards, so an odd bit in position i with j earlier ones in
this order contributes \(3^j2^{-i}\) to the intercept. Because
the intercept is at most \(2^{-L}\), the first
\(l=\lfloor L\rfloor\) backwards bits are zero when \(N\ge2\).
Indeed an earlier one contributes at least the allowance and
later ones contribute positively. Delete those zeros. Now the
endpoint is \(2^l y\), the time is \(s-l\), and the intercept
is at most one.

Each remaining word determines one required residue of y
modulo \(3^N\), and at most one x at each y, by the affine
formula. Average over one positive odd representative for each
unit modulo \(3^N\). This gives the upper bound
\[
                    \frac32\,3^{-N}\binom{s-l}{N}
                    \ll_b N^{-1/2}\exp(N f(b))
\]
on the minimum for \(s-L=bN+O(1)\). This proves the upper
assertions of (3). The interval bound gives (4) from above
for \(b\le2\).

For \(b>2\), also drop the initial halvings from x, allowing
at most \(s-l+1=O(N)\) possible lengths after both deletions.
The remaining N-gap word at the target \(2^l y\) has intercept
at most one. We use the upper assertion of Ceiling, with its
inputs. At gap-clock ratio tending to \(v>\gamma\), the maximum
log count per gap at a trit target with intercept at most one
is at most \(g(v)+o(1)\) for \(v\le2\), and \(f(v)+o(1)\)
for \(v\ge2\). Legality here is just the integral inverse
congruence and so applies also to the even target obtained by
the deletion. The bound is increasing in v. If the maximizing
remaining length divided by N has subsequential limit at most
\(\gamma\), the interval bound at that length gives at most
\(\exp(o(N))\) words by spacing of the odd starts. This proves
the required upper bound.

We record separately the inputs for the first-arrival lower bounds.
Their stated dependencies are retained.

1. [PR 231, Multiplicity §§1–2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md).
   For every fixed \(b'>b_*\) and \(\epsilon>0\), all sufficiently
   large m and every positive odd unit as inverse starting value,
   there are at least \(\exp(m(f(b')-\epsilon))\) inverse words
   of m positive gaps with exact total \(l'=\lfloor b'm\rfloor\)
   and all outputs positive odd units at three. Each inverse
   takes \(u\mapsto (2^j u-1)/3\) for its chosen gap j.
2. [PR 242, Linear](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/LINEAR.md).
   Prescribe \(v_2(D)\) binary digits from the low end. There is
   a binary class \(x=x_0+2^t z\), \(0\le x_0<2^t\), extending this
   prescription, \(v_2(D)\le t\ll H\), on which all the arms
   (1) reach the same value after t shortcut steps with odd
   counts \(Q-h\), Q fixed. This applies to all sufficiently
   large positive lifts. More precisely the affine identities
   hold on the class, and positivity suffices.
3. [PR 231, Masks](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MASKS.md),
   including the two-logarithm input to Lifts. For every odd
   modulus M one can choose fixed positive \(q,H_0\ll1+\log M\)
   such that any odd class representative u, any positive odd
   unit target v and any \(h'\ge H_0\) admit a predecessor in the
   class with exactly q odd steps of total halving count h'.
   In fact the cited result gives one common clock, at bounded
   gaps. To allow every larger clock, take two extra inverse
   gaps first with prescribed total \(A\ge13\), keeping units.
   Pick the first gap \(c\in[1,6]\) making the output integral
   and congruent to \((-1)^{A-c}\) modulo three, possible since
   the required parity of c is fixed and the three choices run
   over the three possible output trits. The second gap \(A-c\)
   is now legal. Replacing c by \(c+6\) and decreasing the second
   gap accordingly changes the final integer by
   \(7\cdot2^{A-c-6}\), so at least one choice ends at a unit.
   This is the last-pair argument of Multiplicity.

The third input can be replaced by the elementary result of
[Fixed](FIXED.md) for \(R+\log D=O(N^\rho)\) with
\(\rho<\exp(-\gamma/E)\), including \(\rho=5/8\) in the
notation of that result. Choose \(K>\exp(\gamma/E)\) with
\(K\rho<1\) there. The only needed property below is that the
number of reserved odd steps and the cost threshold are \(o(N)\).
[PR 215, Progression floor](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md)
is another possible source of logarithmic cost. Its stronger
counting input is used only for (5).

## 3. Constructing the families

Suppose \(b>b_*\), and use the second input prescribing the
low \(v_2(D)\) bits of r. The common endpoint has the form
\[
                       v=v_0+3^Q z .
\]
Write \(D_0=D/2^{v_2(D)}\). Choose \(z_0\bmod D_0\) with
\(x_0+2^t z_0\equiv r\bmod D_0\). It suffices to find large
odd v satisfying
\[
                 v\equiv v_0+3^Q z_0\pmod{3^Q D_0}.             \tag{6}
\]
The modulus is odd and has log \(O(R+\log D)\).

Take \(N-Q\) odd inverse steps from y with total clock \(s-t\).
Reserve q odd steps at the end for the third input with (6).
Its \(q,H_0\) are both \(o(N)\). Fix \(b_*<b'<b\), and a
sufficiently large fixed m in the first input with
\(l'/m>\gamma\). Use the rest of the inverse steps as follows.

* For the first gap use \(G=L+2\sqrt N+O(1)\) giving an integral
  unit output. Among any six consecutive positive exponents
  at least one works by the order of two modulo nine.
* Repeat the supplied m-step construction
  \(J=\lfloor(N-Q-q-1)/m\rfloor\) times, choosing freely in its
  supplied list at each new unit.
* For the fewer than m remaining steps before the final q, use
  any unit-preserving gaps at most six.

The unspent clock is \((b-l'/m)N+o(N)\), so it exceeds \(H_0\)
eventually. Use the third input with that exact clock and the
current unit. Distinct choices of supplied words give distinct v
by determinism of the odd map. Their number is at least
\(\exp(Jm(f(b')-\epsilon))\).

For inverse prefix i let \(S_i\) be its total clock, and put
\[
       g_i=3^i2^{-S_i},\qquad
       \beta_i=\sum_{j=1}^i3^{j-1}2^{-S_j},\qquad
       v_i=(y-\beta_i)/g_i .
\]
Up to the last q steps all \(g_i\), \(i\ge1\), are
\(O_m(2^{-G})\), because the multiplier per complete supplied
block is \(3^m2^{-l'}<1\). At the start of the last q steps
\(g_i\le 2^{-L}\exp(-c_1N)\) for a fixed \(c_1>0\). The
remaining possible growth is at most \(3^q=\exp(o(N))\).
Hence uniformly
\[
       0<\beta_i\ll_m N2^{-G}=o(2^{-L}),\qquad v_i>y
                                      \quad(i\ge1).
\]
Intermediate even states also exceed y. The final value
\(v=v_{N-Q}\) satisfies
\[
       v=Z'(y-\beta_{N-Q}),\qquad
       Z'=2^{s-t}3^{-(N-Q)}=2^L\exp(Ng(b)+o(N)).
\]
By (6) the corresponding x exists. It is at least
\(2^L y\exp(Ng(b)-o(N))\). Thus all arms are positive and
remain strictly above y through the t-step merger, even using
the initial value times \(2^{-t}\) as a lower bound. If
\(\beta\) is its intercept on one arm, then
\(0\le\beta\le(3/2)^t\) and the intercept in (2) equals
\[
                      \beta_{N-Q}+\beta/Z'=o(2^{-L}).
\]
Letting \(b'\uparrow b\) and \(\epsilon\downarrow0\) proves
the lower bound in (3).

For a specified positive loss in the exponent, choose \(b'\),
\(\epsilon\) and m first with slack in that loss. The terms
arising from \(R+\log D\) in t, Q, q and \(H_0\) are bounded
by a constant times this sum in the logarithmic-cost construction.
Thus taking \(R+\log D\le c_\epsilon N\) with a sufficiently
small positive constant keeps the unspent clock above \(H_0\),
keeps \(Jm/N\) as close to one as required, and absorbs the
growth of the last q steps and the merger into the two strict
exponential margins above. This proves the stronger fixed-loss
statement.

For the lower bound in (4) only \(\gamma<b<2\) remains.
Adapt the balanced prefix of Ceiling §2. Set
\[
       j=\left\lfloor\frac{2-b}{2-\gamma}N\right\rfloor,
       \quad S_i=\lfloor\gamma i\rfloor+\lceil L+4\log_2 N\rceil
                    \quad (1\le i\le j),\quad S_0=0 .
\]
These cumulative clocks have positive gaps. Choose the positive
odd unit y by
\[
                  y\equiv\beta_j+g_j\pmod{3^{j+1}},
                         \qquad y\le2\cdot3^{j+1}.
\]
All inversions are integral and positive, and \(v_j\) is a unit,
by the same backwards congruence as in [Routing §5](ROUTING.md).
All \(g_i\ll2^{-L}N^{-4}\) for \(i\ge1\) through j, so these
states are strictly above y and \(\beta_j\ll2^{-L}N^{-3}\).
Use the just-proved lower bound at target \(v_j\), with
\(N'=N-j\), \(s'=s-S_j=2N'+o(N')\), width parameter zero,
and the given R, D, r. The resulting arms arrive first at
\(v_j\), hence first reach y after their common extra segment.
The full intercept is at most \(\beta_j+g_j<2^{-L}\).
As \(N'f(2)=Ng(b)+o(N)\), this proves (4), including the
fixed-loss version after decreasing \(c_\epsilon\) as needed.

## 4. Cost near the fair clock

We prove (5), using two further inputs.

* [PR 242, Target §2, (6)–(7)](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/TARGET.md).
  Use only its binary merger argument, with the ordinary-clock
  parameter there set equal to \(3N+\Delta\). For a sufficiently
  small fixed \(\lambda>0\), write \(j=\lfloor\lambda N\rfloor\)
  and \(n=2j\). If c in (5) is small enough, there are
  \[
    \gg 2^{n-v_2(D)}\exp(-K(H^2+\Delta^2)/N)
  \]
  successful classes of the second input in §2, all with
  \(t=n\) and \(|2Q-n+\Delta|\le2\sqrt j\).
* [PR 215, Progression floor (4)–(5)](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md),
  with its external mixing inputs. Given a sufficiently large m,
  \(|S-2m|\le\sqrt m\), an odd modulus \(M\le\exp(\delta m)\)
  for small enough absolute \(\delta>0\), any class mod M and
  any positive odd unit w, there are
  \[
                       \gg\frac{2^S}{3^m M\sqrt m}
  \]
  different positive odd v in the class reaching w in m odd
  steps and S halvings, with inverse intercept \(\beta_m\le F\)
  for an absolute \(F\ge1\). Here w is the target in the
  inverse-prefix notation of §3. Since \(g_i/3\) is a summand
  of \(\beta_m\), every odd state before w is at least
  \((w-F)/(3F)\) for \(w>F\).

Set \(l=\lfloor L\rfloor\). Pick a positive integer \(e=l+O(1)\)
such that
\[
   2^e y\equiv4\pmod9,\qquad w=(2^e y-1)/3>F+3Fy,\qquad
               2^{-e}(1+3F)\le 2^{-L}/4 .
\]
The order of two modulo nine gives such an e, common to all
centers. Then w is a positive odd unit.

For each retained binary class, apply the second input of this
section with (6) and
\[
       m=N-Q-1,\quad M=3^Q D_0,\quad S=s-n-e.
\]
Indeed \(\log M\le n\log3+cN\le\delta m\) and
\[
  |S-2m|=|2Q-n+\Delta+2+l-e|\le2\sqrt j+O(1)\le\sqrt m
\]
by the choices of \(\lambda,c\). Each v gives a unique integer
x by (6), and it is positive since v grows exponentially faster
than \(3^Q\) by its affine formula.

For each arm let B denote its initial n-step intercept.
It satisfies \(0\le B\le (3/2)^n\), since each correction
is at most \(1/2\) and every multiplier is at most \(3/2\).
After n steps the value is v with adjusted grade Q. The
following S steps take v to w. One last odd step with
e halvings takes w to y. The full intercept is
\[
       2^{-e}(1+3\beta_m)+3^{m+1}2^{-(s-n)}B .
\]
The second term is at most
\(2^{-L}2^{-(2-\gamma-c)N+\gamma n+O(1)}\).
Thus (2) holds and all intercepts are \(\asymp 2^{-L}\).
The central intercept also gives \(x\ge Zy/2\) for large N,
so \(2^{-n}(x-2^R)>y\) for small enough \(\lambda,c\).
This verifies the strict first-arrival condition through n.
The bound on the odd states then verifies it through w,
including intermediate even values. The remaining e shortcuts
first hit y on the last halving by construction.

Each center has the required class by (6), and its initial
binary class and the subsequent deterministic orbit distinguish
all counted choices. Multiplying the two lower bounds, using
\(n+S=s-e\) and \(Q+m=N-1\), proves (5).

## 5. Recovering a full fraction at one target

The factor \(1/\sqrt N\) in (5) can be removed for the **maximum**.
Under the same inputs as (5), and with the constants there adjusted,
\[
 \boxed{\qquad
     \max_y A(y)\ge c_1\frac{2^{s-L}}{3^N D}
                \exp\big(-C(H^2+\Delta^2)/N\big).
       \qquad}                                                   \tag{7}
\]
One positive odd unit \(y\le\exp(C\sqrt N)\) works for all
\(r,D,R,s\) in the range of (5) at once, given N and L.
It still has the common final gap \(e=\lfloor L\rfloor+O(1)\)
and the two-sided intercept bound. In particular the interval
upper bound is sharp up to absolute constants for
\(H,|\Delta|\le\sqrt N\), including odd D up to \(\exp(c'N)\).

[PR 243, Saturation (2)](https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/SATURATION.md)
already obtains the full fraction for a single source at fixed
central clocks. That work allows growing offset windows and
has an additional dimension result. Here we use its common
dyadic point and all-odd recovery in a single finite round,
incorporating simultaneous arms, a prescribed class, strict
first arrival from above and an arbitrarily shrinking intercept
window. We give the details to keep the prefix slopes, the
final gap and the target size explicit.

The idea is to merge the *shifted* arms \(3^j X-1\).
At the level of affine maps this gives many words with one common
value at the fixed point \(-1\) of the odd branch. A single lift
of the target can therefore supply a simultaneous long run of
inverse odd bits for each word. We stop these runs at **different**
dates to restore comparable slopes. Compare the successive
critical-prefix construction in
[PR 243, Critical §4](https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/trits/CRITICAL.md).

### The finite construction

First fix \(K\ge1\). The only input to the construction is
Linear from §2. It gives an odd X and t with \(K\le t\ll K\)
for which every \(3^j X-1\), \(0\le j\le K\), has common
endpoint u at t shortcuts, with \(Q-j\) odd departures.
Write its affine map on that prescribed parity word as
\[
              F_j(v)=3^{Q-j}2^{-t}v+\beta_j .
\]
Consequently
\[
          F_j(-1)=\lambda=u-3^Q 2^{-t}X                       \tag{8}
\]
is independent of j. Here \(2^t\lambda\) is an odd integer
prime to three. Indeed \(Q\ge K\) and u is prime to three
by the odd departure on the reference arm. Also
\(|\lambda|\le(3/2)^t\), using \(0\le\beta_j<(3/2)^t\).

Append \(P=3t+10\) zero bits at the forward end of each word,
and put
\[
       a_j=3^{Q-j}2^{-(t+P)},\qquad \eta=2^{-P}\lambda .
\]
Both \(a_j\) and \(|\eta|\) are at most \(2^{-10}\).
Let \(l_j\) be the first positive integer at which
\[
            A_j=(3/2)^{l_j}a_j\in[1/32,3/64).
\]
Such an integer exists and is \(O(K)\). Write
\[
        q_j=Q-j+l_j,\qquad t_j=t+P+l_j,\qquad
                          M=1+\max_j q_j=O(K).
\]
Use the single class of z given by
\[
                 2^{t+P}z\equiv 2^t\lambda\pmod{3^M}.         \tag{9}
\]
It consists of units at three.

For **every** positive integer z in this class put
\[
      B=2^{t+P}z-2^t\lambda,\quad
      x_j=B/3^{Q-j}-1,\quad
      v_j=2^{l_j} B/3^{q_j}-1 .
\]
These are positive integers. In particular \(v_j\) is odd
and prime to three. The first \(l_j\) shortcuts from \(v_j\)
are all odd, taking it to \(x_j\) by
\(T(w)+1=3(w+1)/2\) at odd w. The padded word of \(t+P\)
steps then takes \(x_j\) to z. To see that its bits are genuine,
the prescribed affine composition is integral at \(x_j\) by
the formula for B. Reduction modulo two gives the required first
parity. Dividing out that first step and iterating gives every
subsequent parity. The resulting map from \(v_j\) to z is
\[
                   w\longmapsto A_j w+\eta+A_j,               \tag{10}
\]
as its value at \(-1\) is \(\eta\).

In reverse order the first P steps from z have slopes
\(2^{-1},\ldots,2^{-P}\). Through the next t steps the slopes
are at most \(2^{-P}(3/2)^t\). The final \(l_j\) steps increase
the slope to \(A_j\). Thus every nonempty reverse prefix has
slope at most \(1/2\). Every reverse-prefix intercept is
nonnegative and at most the full \(\eta+A_j<1/16\).
All the states before z are therefore at least
\(2(z-1/16)>z\). The words for distinct j are incompatible,
since the first \(t+P\) bits in reverse have differing counts
\(Q-j\). The construction has used only \(O(K)\) trits.

### Joining the families

Take \(K=\lfloor\sqrt N\rfloor\) and
\(e=\lfloor L\rfloor+4\). Force \(z=(2^e y-1)/3\)
to be in (9) by one condition on y modulo \(3^{M+1}\).
This is a unit class. Choose a positive odd representative no
larger than \(2\cdot3^{M+1}\). Then z is a positive odd
unit, \(z>y\), and the e shortcuts from z first hit y at
the last halving.

For each j use (5) at \(v_j\) with width parameter zero,
the given r, D and R, and
\[
               N_j=N-1-q_j,\qquad s_j=s-e-t_j .
\]
Indeed \(N_j=N-O(\sqrt N)\) and
\(s_j-2N_j=\Delta+O(\sqrt N)\). A sufficiently small
decrease in c permits the hypotheses uniformly. Append the
segment (10), then the e-step segment to y, to each counted
incoming family. All earlier states exceed y by construction.
Each arm has its required grade and time and its intercept is
\[
             2^{-e}\big[1+3(\eta+A_j+A_j\beta)\big],\qquad
                       0<\beta\le1 ,
\]
where \(\beta\) is its incoming intercept. This lies between
\(2^{-e}\) and \(2\cdot2^{-e}\le2^{-L}\).

The counts from different j are disjoint by the incompatible
final words leading to z. Since
\[
             2^{s_j}3^{-N_j}=3\cdot2^{-e}A_j Z
                                     \asymp 2^{-L} Z ,
\]
summing (5) over the \(K+1\) cases proves (7).

Any larger positive odd lift of the class of y works equally
well. In particular y can be required to lead to any further
prescribed positive odd unit a from above, with
\(\log(y/a)=O(\sqrt N)\). Indeed take a sufficiently large
absolute multiple of \(\sqrt N\) as the odd count in (5) with
target a, doubled shortcut time, width parameter zero,
\(R=1\), and prescribe the odd class of y modulo
\(2\cdot3^{M+1}\). Its lower bound is positive and the
interval upper endpoint gives the stated height cost. Thus
even restricting the varying target to the tree of 1 does
not remove this concentration.

**Finite check.** Running `python -B check_arrivals.py` replays
320 inverse words at eight supplied mergers through \(K=24\)
and four values of \(\lfloor L\rfloor\). It checks the common
class, every prescribed parity bit, the first-arrival inequality
and the intercept formula. This does not test the counting inputs
or any asymptotic threshold.

## 6. Sharp maxima down to the spacing threshold

The preceding construction can be used even when the effective
width
\[
               W=2^{s-L}3^{-N}
\]
grows arbitrarily slowly. More precisely choose integers
\(m,J\) with \(N=m+J+1\), \(J\ge0\), and put
\[
      E_m=s-\lfloor L\rfloor-\gamma N-(2-\gamma)m.
\]
Under the inputs of (7), for sufficiently large m and
\(H+|E_m|+\log D\le c m\) one has
\[
 \boxed{\qquad
      A(y)\ge c_2\frac{W}{D}
                     \exp(-C(H^2+E_m^2)/m)
          \quad\text{for some } y\le\exp(C(J+\sqrt m)).
       \qquad}                                                   \tag{11}
\]
The same y works for all \(s,r,D,R\) in this range at fixed
\(N,m,L\), with common final gap \(\lfloor L\rfloor+4\).
One can also insist on y in the inverse tree of 1 at the same
height cost.

In particular if \(s-L\le2N\) and \(W\to\infty\), choose
\[
      m=\min\left(N-1,
                \left\lfloor\frac{\log_2 W}{2-\gamma}\right\rfloor
           \right).
\]
Then \(m\asymp\log W\) and \(E_m=O(1)\). For
\(H\le\sqrt{\log W}\) and \(D\le W^{c'}\), with \(c'>0\)
sufficiently small, this yields
\[
                          \max_y A(y)\asymp W/D .
\]
The upper bound is just spacing in the interval for the center.

### Proof

Put \(e=\lfloor L\rfloor+4\) and \(z=(2^e y-1)/3\).
To absorb J odd steps from z in reverse, for \(J>0\) use
cumulative clocks
\[
       S_J=\lceil\gamma J\rceil+4,\qquad
       S_i=S_J-J+i\quad(1\le i\le J).
\]
Thus only the first gap can exceed one. Writing
\(g_i=3^i2^{-S_i}\) and \(B_i=\sum_{h=1}^i g_h/3\), we have
\[
        1/32< g_J\le1/16,\qquad
        g_i=(2/3)^{J-i}g_J,\qquad B_i<g_i.
\]
When \(J=0\) take \(S_J=B_J=0\), \(g_J=1\).
In either case we wish to use (7) with grade m, width parameter
zero, shortcut time \(s'=s-e-S_J\) and target
\[
                         v=(z-B_J)/g_J .
\]
Indeed \(s'-2m=E_m+O(1)\), so a suitable decrease of c
suffices.

By §5 there is a unit class \(v_0\bmod 3^a\) with
\(a\ll\sqrt m\) supplying (7) for all these parameters,
provided v is positive odd. Prescribe
\[
            2^e y\equiv1+3(B_J+g_Jv_0)\pmod{3^{a+J+1}} .
\]
This specifies a unit class of y. Take any positive odd lift,
for instance the smallest. Then z and all the inverse odd
states \((z-B_i)/g_i\) are integral by reduction modulo
successive powers of three. They are odd by the positive
gap convention, and v has the required class. For \(J>0\)
the states at all \(i\ge1\) exceed z by the displayed slope
bounds. Intermediate even states exceed z as well. Finally
\(z>y\) with first arrival at y after e shortcuts.

Append these common final segments to all the incoming
families at v. Their total intercepts are
\[
              2^{-e}\left[1+3(B_J+g_J\beta)\right],
                             \quad 0<\beta\le1,
\]
so (2) holds. Also
\[
                2^{s'}3^{-m}=3\cdot 2^{-e}g_J Z\asymp W .
\]
This proves (11). The final assertion about the tree of 1
follows as in §5 by applying (5) with that target and
grade a sufficiently large constant times \(J+\sqrt m\), rounded
up, to the odd class just prescribed.

The same finite checker additionally replays 384 of the
above adjustments through \(J=1000\), verifying the congruence,
first arrival, all-odd run and intercept allowance.
