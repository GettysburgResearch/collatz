# Both kinds of failure on one finite trit grid

**Proposed elementary theorem.** On the grid through $3^N$ keep
the smallest incoming integer instead of the largest inverse gain
of [LENGTH](LENGTH.md). A tie at different lengths detects a cycle
and gives its exact two clocks. The resulting finite measure tends
in total variation to one atom per positive component, located at its
**least integer**, including the least point feeding a cycle from
outside it. This does not assert that there is a second component.

Use the positive shortcut $T(2x)=x,\ T(2x+1)=3x+2$, with $Q_r$
the number of odd departures in the first $r$ steps. A component
consists of positive integers whose forward paths intersect, with
arbitrary delays. Write $m_C=\min C$. For a cyclic component write
$(L_C,p_C)$ for the least shortcut period and its odd count.
Use $\infty$ on an escaping component.

## 1. A lower envelope of integer lines

Take every word $w=(e_0,\ldots,e_{r-1})$ with entries in $\{0,1\}$,
length $r$ and weight $q$ satisfying
$$
                           q\le N,\qquad r\le 2q .
$$
Include the empty word. Define $C_w$ by starting at 0 and updating
$C\gets3^{e_i}C+2^i e_i$. The word contributes the line
$$
     x_w(y)=\frac{2^r y-C_w}{3^q}
            \quad\text{on the residue}\quad
           y\equiv 2^{-r} C_w \pmod{3^q}.                           \tag{1}
$$
For every $1\le y\le3^N$ find the least value among the eligible
lines, $x=x(y)$. Retain $y$ only if a minimizing line has **length
exactly $N$**. In that case write $q_N$ for its weight.

* If any minimizing line is shorter, take the longest one of
  length $r<N$ and weight $q_r$. Mark $y$ by $z(y)=(N-r,q_N-q_r)$.
* Otherwise mark it by $z(y)=\infty$.

Define the measure
$$
       M_N=\sum_{y\ {\rm retained}}
                    \frac{1}{x(y)}\delta_{(x(y),z(y))}.
$$
Then, in total variation,
$$
 \boxed{\quad M_N\longrightarrow
       \sum_{C\ {\rm cyclic}}\frac1{m_C}\delta_{(m_C,(L_C,p_C))}
             +\sum_{C\ {\rm escaping}}\frac1{m_C}\delta_{(m_C,\infty)} .
          \quad}                                                     \tag{2}
$$
In particular $\liminf_N\|M_N\|\le1$ would suffice for ordinary
Collatz, with exactly one unit of mass coming from $(1,(2,1))$ for
$N\ge2$. This upper bound is open. It matters that a finite
$\infty$ mark alone does not establish escape.

The limit in (2) includes arbitrarily delayed arrivals in a single
grid because lengths elsewhere can differ from $N$. Equal-length
competitors alone would select more than one origin in general.
Compare the positive launch selection in
[PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c0/research/dual-trace-20261213/README.md)
and the separate maximal inverse slope of LENGTH.

## 2. Exact interpretation

At each eligible y the successive integer inverse steps are legal and
positive, by stripping the last bit and repeating the congruence test.
They give the unique positive source for this word. A source and a
length also determine the word uniquely by forward parity.

The minimum is at most $y$. **Every** path from $v\le y$ reaching
$y$ with at most $N$ odd departures occurs in (1). Indeed an odd
departure from a positive integer multiplies it by at most 2, and an
even one by $1/2$. Hence $y/v\le 2^{2q-r}$ implies $r\le 2q$.
Thus if we set $y=T^N x$, membership of $x$ in the first coordinate
of $M_N$ is precisely
$$
    y\le3^N,\qquad
    \text{no positive }v<x\text{ reaches }y
                   \text{ using at most }N\text{ odd departures}.    \tag{3}
$$
Indeed the latter condition forces $x\le y$ by the empty path.
It also ensures $x$ is considered since $Q_N(x)\le N$.
Each $x$ contributes at most once because $y=T^N x$ is fixed.

A finite mark certifies the indicated positive cycle. If smaller
$r$ also attains the same origin, then $T^r x=T^N x=y$. From the
first occurrence of $y$ on, successive returns have spacing $L_C$.
Every such arrival through length $N$ has grade at most $N$ and
origin $x\le y$, so it is present in the table. The last previous
arrival is exactly $N-L_C$ and the grade difference is $p_C$.
There can be at most one finite mark **per actual cycle in each row**.
If two different origins $x<x'$ marked the same cycle, one could
start from $x$ and follow its occurrence at time $N-L_C$ by at
most $L_C-1$ further steps to the other endpoint. This contradicts
(3) for $x'$. Thus even at finite $N$ the mass marked by any
prescribed set of periods and grades is a lower bound on the
corresponding true cyclic mass.

## 3. Limit and uniform tails

After omitting the height cutoff, the second condition in (3)
is nested as $N$ increases. Append one step to a successful smaller
competitor. Every $v<x$ in the same component eventually becomes
such a competitor. Indeed if $T^i v=T^j x$ with $i,j$ fixed, the
matched arrival to $T^N x$ from $v$ has length $N+i-j$.
For $i>j$ one must check its grade, not just its length. Every
positive orbit has infinitely many even departures, since $n$
successive odd departures require $2^n\mid x+1$. Hence the number
of even departures in the shared segment tends to infinity, and
eventually the grade is at most $N$.

For every fixed $x$ the height cutoff eventually holds by
$T^N x+1\le(3/2)^N(x+1)$. Consequently only $m_C$ survives in
each component. If its path reaches a cycle, all sufficiently
large $N$ reveal the preceding return. This proves stabilization
of the mark for each surviving origin.

For the tail let $\kappa=\log_3 2$ and
$\delta=1-H_2(\kappa)>0$. Every selected $x$ satisfies $T^i x\ge x$
for $i\le N$, since a smaller point could follow the remaining path.
By telescoping the multiplicative corrections,
$$
                   Q_i(x)\ge \kappa i-\frac{i}{3x\log 3}.             \tag{4}
$$
In an octave $[2^k,2^{k+1})$ take $i=\min(k,N)$. The last term
of (4) is bounded by an absolute constant. The $i$-bit parity
bijection on complete periods and the binomial upper bound thus
allow only $O(2^k2^{-\delta\min(k,N)})$ such integers. For
example weight the binomial terms by $(\kappa/(1-\kappa))^{Q_i}$.
As $x\le y\le3^N$, we have $k\le N\log_2 3$ and hence the total
mass for $x\ge X$ is $O(X^{-\delta/\log_2 3})$ uniformly.
This proves (2).

The mass of **all** marks in future rows can increase over the
current total by at most $O(2^{-c N})$ with absolute $c>0$.
Indeed any new origin missed the cutoff $T^N x\le3^N$, requiring
$x+1>2^N$, and the uniform tail applies. This also works for
the $\infty$ mass, since an existing previous occurrence of the
endpoint cannot be lost by appending steps.

Finally one may restrict to $x(y)\le 2^N$ in the original rule
and in that case use **any** weight $x(y)^{-s}$ with
$s>H_2(\kappa)$. The same total variation argument applies to
the corresponding powers at the limit, since only $k\le N$ occurs.

[check_aliases.py](check_aliases.py) compares the entire grid to
ordinary forward enumeration, including every minimizing length.
