# The output entropy transition on ordinary integer octaves

**Explore · PROPOSED, source-qualified.** We use [PR 251,
Flux][rec] and [Octaves][oct], including their analytic
assumptions. This applies the record splitting in
[Profile](Profile.md) to a single ordinary binary octave.
All output probabilities below use exact positive integers.
No time or growth bound on an escaping orbit is needed.

## 1. A signature of escape

Let $X$ be uniform on $[2^m,2^{m+1})\cap\mathbb N$, take
$n$ ordinary shortcuts, and observe $Z=T^n X$. Use binary logs,
Shannon entropy in bits, $\gamma=\log_2 3$, $\rho=1-\gamma/2$.
Write $e$ for the natural density of launches that escape,
i.e. never repeat. Any such launch would imply $e>0$ by
[Mean](Mean.md) and strict-record positivity. In particular
the following test, which never inspects first arrivals,
detects even one escape:
$$
               \boxed{\displaystyle
     \lim_{m\to\infty}\frac{H(T^{5m}X)}{\log_2 m}=\frac e2.}      \tag{1}
$$
The same holds for **every** date $n\ge(1/\rho+\epsilon)m$
for fixed $\epsilon>0$, with no upper limit on $n$.

The full transition is as follows. Let $B_n$ be binomial with
parameters $n,1/2$ and put $V=m-n+\gamma B_n$. For any fixed
$c>0$, uniformly for $n\ge cm$,
$$
 \boxed{\displaystyle
   H(Z)=\mathbb E V_+
      +\frac{\log_2 m}{2}
           \left(\Pr(V>0)+e\Pr(V\le0)\right)+o(\log m).}         \tag{2}
$$
For example at $n=\lfloor m/\rho\rfloor$ the leading term
is of order $\sqrt m$, and the coefficient after subtracting
the exact binomial term is $(1+e)/4$.

The coefficient $e$ is unknown. A nontrivial cycle would be
invisible in (1). A separate finite collision test in §6
includes cycles.

## 2. Splitting at the most recent strict record

Use the record integer $Y_*$ and date $J$ of the **last**
record above 2 as in [Profile](Profile.md), so
$Y_*\in\mathcal Y$. Put $\mathcal A=\{J\le n\}$ and
$\mathcal B=\{J>n\}$. For a subprobability law $\pi$ use
$\mathscr H(\pi)=-\sum_z\pi(z)\log\pi(z)$, with $0\log0=0$.
We can split the entropy over these two cases at cost at most
one bit by the chain rule.

On $\mathcal A$ the output is $T^{n-J}Y_*$. On $\mathcal B$
let the most recent record by $n$ have value $y\in\mathcal N$,
date $t=n-j$, and grade $q=Q_t(X)$. Then $j<\sigma_y$,
$Z=T^j y$, and
$$
           R=2^{m-t}3^q,\qquad R\le y\le 2R+C,\quad y\asymp R     \tag{3}
$$
by Flux (6) and the bounded strict affine intercept. In
particular $R$ is bounded below by a positive constant
on these events. Also $J\le C_0(m+1)$ deterministically by
strict contraction to $Y_*>2$, so in estimates on $\mathcal B$
we need only treat $cm\le n\le C_0(m+1)$.

## 3. Entropy before the last record

For the joint mark $(y,j,q)$ on $\mathcal B$, the mass at
one triple is at most
$$
       \frac{C_A}{y\sqrt{1+t}}
               (1+|q-t/2|/\sqrt{1+t})^{-A}                       \tag{4}
$$
by [Octaves (3)][oct], since the uniform mass on this
input octave is at most twice the harmonic weight.

Summing over $y$ using (3) and Profile (3) replaces the
$1/y$ factor by $O(e^{-c'j})$ at fixed $j,q$. Summing over
grades gives an exponential tail for $j$ on $\mathcal B$ and
$\mathbb E[(q-n/2)^2;\mathcal B]\ll m$.

It follows that
$$
 \mathscr H(\mathcal L(Z;\mathcal B))
       =\mathbb E[\log y;\mathcal B]
                    +\tfrac12\Pr(\mathcal B)\log m+O(1).          \tag{5}
$$
First compute with the full triple. For a lower bound use
(4) on $j\le n/2$, dropping an exponentially small tail with
$\log y=O(m)$ there as everywhere on this event. For the
upper bound compare against a geometric distribution for $j$
and a discrete Gaussian proportional to
$\exp(-(q-n/2)^2/m)$ for $q$. Conditional on these two indices
there are at most $O(R)$ values of $y$. The resulting
cross-entropy gives the same bound, with at most an additional
$-\Pr(\mathcal B)\log\Pr(\mathcal B)=O(1)$ for normalization.
Finally from $Z$ one can specify the triple by giving $j$,
one of at most $2^j$ preimages, and one of a bounded number
of grades by (3). This costs $O(1)$ in subprobability entropy.

## 4. The mean log height before the last record

We show
$$
                 \mathbb E[\log y;\mathcal B]=\mathbb E V_++O(1).
                                                                    \tag{6}
$$
This step needs absolute error control. Weak convergence of
the grade alone would not suffice.

Use an independent fair parity word of length $n$. Take its
last strict record of the score by $n$, including the empty
one, and write $t=n-j,q$ for the record date and grade.
The mass of this pair in the fair experiment is
$$
           C_{t,q}\,s_j ,
$$
where $C_{t,q}$ is the chance of a strict record at $t$ with
grade $q$ and $s_j$ the probability of no crossing for $j$
fresh steps.

Since $s_j\ll e^{-c'j}$ we have $\mathbb E j=O(1)$.
On that word the difference between $V$ and $\log R$ using
(3) is $O(j)$. Thus it suffices to compare the expectations
of $(\log R)_+$ in the two experiments, counting only
$\mathcal B$ in the actual one, by (3). This argument applies
also if $\mathcal B$ is empty.

Set $k=\lfloor\log R\rfloor$. Bounded or negative $k$ cost
$O(1)$. The range $j>k/2$ at positive $k$ costs $O(1)$ by
the first moment of $j$ in both experiments. For large
$k$ with $j\le k/2$ we prove
$$
       \Pr(\mathcal B,j,q)=C_{t,q}s_j+O_A(k^{-A})                 \tag{7}
$$
for any fixed $A$, interpreting the left as zero for an
impossible pair. At each fixed $j,k$ there are at most two
choices of $q$. Thus these errors are summable even with
weight $k+1$ and summation over $j\le k/2$. When
$n>C_0(m+1)$ one may instead enlarge $C_0$ sufficiently and
use $\mathbb E V_+=o(1)$ by a binomial tail.

To check (7), let $A_{t,q}(y)$ be the weighted strict path
count of Flux §3, assigning each incoming path the slope
$3^q2^{-t}$. It is uniformly bounded. The octave restriction
on its launch selects endpoints in $[R,2R)$ up to $O(1)$
boundary sites from the affine intercept. Thus the left
side equals
$$
      \frac1R\sum_{R\le y<2R}
          A_{t,q}(y)\mathbf1_{y\in\mathcal N}
                        \mathbf1_{\sigma_y>j}+O(1/R).
$$
Remove the nonterminal indicator with exponentially small
cost in $k$ by Flux (3).

Put $l=\min(t,\lfloor k/8\rfloor)$. By iterating Flux (7)
in summed grade norm one can replace $A_{t,q}(y)$ by
$$
        \sum_a A_{l,a}(y)\Pr(B_{t-l}=q-a)
$$
at cost $O_A(k^{-A})$ uniformly. There is no error for $l=t$.
As in [Parity §3](Parity.md) this is periodic on the range
with period $3^l$. Its period mean is
$\sum_a C_{l,a}\Pr(B_{t-l}=q-a)$, since each length-$l$
strict word contributes on one residue modulo $3^a$ with
weight $3^a2^{-l}$. This checks strictness only against the
last $l$ steps of a fair length-$t$ word. If $l<t$, violation
of strictness by any longer suffix requires odd fraction
at least $11/20$ on that suffix. Summing the binomial tail
over all longer lengths shows that the mean differs from
$C_{t,q}$ by $O(e^{-c'l})$. For $l=t$ they are identical.

The remaining survival test has period $2^j$ and mean $s_j$.
The two periods are coprime, and their product divided by
$R$ is exponentially small in $k$. Averaging the bounded
product gives (7), completing (6).

## 5. Entropy after the last record

We use [Octaves (1)][oct]. For each fixed terminal $y$,
uniformly in $n$,
$$
 \Pr(\mathcal A,Y_*=y)=\frac{H(y)}{g}\Pr(V\le0)+o(1),
 \qquad g=\ln(2/\sqrt3).
$$
Indeed on the scale $n=m/\rho+u\sqrt m$ the two clock
distribution functions have the same normal limit with
scale $\gamma/(2\rho^{3/2})$, by Octaves and the binomial
CLT. The shift $\log y$ is fixed. Outside bounded $u$
use tightness and the binomial tail. Since
$\Pr(Y_*=y)\ll1/y$ on the summable terminal set, this
comparison holds in summed absolute error.

The terminal label has uniformly bounded entropy by Flux (3)
and this majorant (compare to reference weights proportional
to $y^{-2}$). Its escaping part has limiting mass $e$, by
summing the terminal law or by [Mean](Mean.md). For each
fixed $y$ and varying $t$,
$$
   \Pr(J=t,Y_*=y)\ll_{A,y} m^{-1/2}
        (1+|t-m/\rho|/\sqrt m)^{-A}.
$$
Indeed $t\asymp_y m$ on this event by strict contraction and
the halving bound, and (3) permits only boundedly many grades
at fixed $y,t$. Use (4), which applies to all strict records.

For escaping $y$ the map $t\mapsto T^{n-t}y$ is injective.
Thus the subprobability entropy for this $y$ and $t\le n$
is $\tfrac12\Pr(\mathcal A,Y_*=y)\log m+O_y(1)$ by the point
bound and comparison with a discrete Gaussian of variance
$m$ about $m/\rho$. A fixed nonescaping $y$ has a finite
orbit, so this entropy after mapping to $Z$ is $O_y(1)$.
We can truncate to finitely many $y$ here because the
conditional entropy is always at most $\log(1+C_0(m+1))$
and mixing over $y$ costs at most the bounded label entropy.
Consequently
$$
   \mathscr H(\mathcal L(Z;\mathcal A))
             =\tfrac12 e\Pr(V\le0)\log m+o(\log m).
$$
Together with (5)–(6) and
$\Pr(\mathcal B)=\Pr(V>0)+o(1)$, this gives (2).
Equation (1) follows by the exponential binomial tail.

## 6. A collision test including cycles

For $n\ge(1/\rho+\epsilon)m$, if $Z'$ is an independent
copy of $Z$, then
$$
        \Pr(Z=Z')\ \longrightarrow\
                    \sum_{C\text{ cyclic}}\frac{p_C^2}{P_C}.      \tag{8}
$$
Here $p_C$ is component density and $P_C$ is shortcut period.
Indeed for each fixed cyclic component take a cycle target
and its first visit time. By [PR 248, Phase §4][phase] its
residue modulo the fixed period becomes uniform on that
component. The first visit occurs by $n$ outside vanishing
mass by first-visit concentration, for example
[Spikes §2](erase/Spikes.md) for the distributional statement
with its referenced inputs. Thus the output probabilities on
the cycle tend to $p_C/P_C$. A fixed escaping terminal
contributes maximum point mass $O_y(m^{-1/2})$ by §5.
Truncating to finitely many terminals and using
$\Pr(\mathcal B)=o(1)$ proves (8).

There is no positive fixed point and the only period two is
$1,2$. Indeed a period two would need one odd and one even
step, and then the odd member satisfies $4x=3x+1$.
Since every component has positive mass by [Mean](Mean.md) and the
positivity input there, (8) equals
$1/2$ exactly in the universal convergence case. The value
has not been determined here.

[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md
[phase]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/orbit/PHASE.md
