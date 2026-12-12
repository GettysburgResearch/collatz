# A stationary affine process with large atoms exactly in the presence of a Collatz failure

**PROPOSED written theorem.** The map on ordinary positive integers is
\(T(2x)=x,\ T(2x+1)=3x+2\). One random process treats escape and
nonstandard cycles simultaneously. The theorem gives an equivalence.
The estimate on the random process that would prove convergence remains
**OPEN**.

The starting insight comes from
[PR 232, DYNAMICS_RIESZ §§1–3](https://github.com/GettysburgResearch/collatz/blob/bcdc633bf83af6adaf7f83e57d4ebb976f6c6505/research/pointwise-20261212/grid/DYNAMICS_RIESZ.md).
That paper uses a tilted, independent ternary law and a weak tail to
detect escapes. The real cutoff here permits the endpoint exponent one.
A continuous change in the branch probabilities cancels the loss along
every nonstandard cycle. There is also a stronger conclusion about
**individual atoms** on every sufficiently large dyadic interval.
No regularity theorem for a marginal law or positive density theorem
for a basin is used below.

## 1. Statement

Take coordinates \((b,z)\in[0,\infty)\times\mathbb Z_3\). Set
\[
 u(b)=\begin{cases}
  0 & 0\le b\le2,\\
  \operatorname{dist}(b,2\mathbb Z)&b>2,
 \end{cases}
 \qquad
 p(b)=\tfrac12+\frac{u(b)}{6b},
\]
with \(p(0)=1/2\). At each step apply the **same** map to both coordinates,
with the probabilities shown.
\[
 \begin{array}{c|c}
  F_0(v)=v/2 & 1-p(b)\\
  F_1(v)=(3v+1)/2 & p(b)
 \end{array}
\]
Take **any** stationary probability \(\mu\) of this process. Such
probabilities exist. In the next definition \(y\) runs over positive
integers, the maximum of the empty set is zero and \(v_3(0)=+\infty\).
Put
\[
  M(b,z)=\max_{1\le y\le b}\frac{3^{v_3(z-y)}}{y}.
\]
Then \(M<\infty\) almost surely and
\[
                         \sup_{L\ge1}L\mu(M>L)<\infty.
\]
Exactly one of the following alternatives holds.

* If all positive integers reach 1 then
  \(L\mu(M>L)\to0\).
* If even one positive integer fails to reach 1 then for some
  \(c>0\), for **every** sufficiently large L, there is a single
  \(h\in(L,2L]\) such that
  \[
                       \boxed{\quad h\mu(M=h)\ge c.\quad}       \tag{1}
  \]

Thus even the absence of such atoms along a sequence of scales tending
to infinity suffices for convergence. For instance, convergence to **any**
finite limit of \(L\mu(M>L)\) would prove Collatz. Indeed comparing
that quantity at \(h\) and \((1-h^{-1})h\) would contradict (1).

## 2. The stationary laws

We have \(1/2\le p\le5/9\). On \([2,3]\) use \(u(b)=b-2\), and above
3 use \(u\le1\). Since
\[
  \rho=\frac{4+5\sqrt3}{9\sqrt2}<1,\qquad
  \mathbb E(\sqrt{b'}\mid b,z)\le \rho\sqrt b+1,
\]
the laws starting at a point have uniformly bounded half moments and
are tight, including their Cesàro means. On the product of the
half-line with the compact trit space, take a weak limit of a
subsequence of those means. The transition sends bounded continuous
functions to bounded continuous functions. Telescoping proves
stationarity. Every stationary law has finite half moment as well.
Apply stationarity to \(\min(\sqrt b,K)\). On \(\sqrt b>K\) its
expected increment is nonpositive, whereas on \(\sqrt b\le K\)
it is at most \(1-(1-\rho)\sqrt b\). Let K increase to infinity.

For each fixed \(x\ge1\) there is \(B_*>x\) such that
\[
       \mu\{x\le b\le B_*,\ z\not\equiv x\pmod3\}>0.            \tag{2}
\]
Start with b in a bounded set of positive probability. A sufficiently
long string of ones takes the entire set above \(2x\), with the trit
coordinate 2 modulo 3. Append one zero if the required class to avoid
is 2. Every prescribed string has positive conditional probability
bounded below uniformly in the initial state.

## 3. Exact trace calculation

For a positive integer x write
\[
  y_t=T^t x,\quad j_t=\sum_{i<t}(y_i\bmod2),\quad
  A_t=3^{j_t}2^{-t},\quad h_t=3^{j_t}/y_t .
\]
Run the real coordinate starting at b through **this prescribed word**
of t parities. Its current value is
\[
                b_t=y_t+A_t(b-x).
\]
Denote by \(P_t(x,b)\) the conditional probability of this word in
the random process from b. When \(b\ge x\) put
\(a_t(x,b)=h_tP_t(x,b)\). At an even departure the height multiplier
is 2. At an odd departure it is \(6y_t/(3y_t+1)\). Thus
\[
       \tfrac32\le h_{t+1}/h_t\le2,\qquad
       0<a_{t+1}\le a_t\le1/x.                                  \tag{3}
\]
More explicitly the ratio \(a_{t+1}/a_t\) is
\[
  \begin{cases}
     1-u(b_t)/(3b_t),& y_t\text{ even},\\[2pt]
     \displaystyle\frac{1+u(b_t)/(3b_t)}{1+1/(3y_t)},
                                          &y_t\text{ odd}.
  \end{cases}                                                     \tag{4}
\]
Here \(b_t\ge y_t\) preserves the signs. Write
\(a_\infty=\lim_t a_t\).

For \(j\ge1\), \(y\ge1\) and \(H_j(y)=3^j/y\) we have
\[
 H_j(y)\,\mu\{b\ge y,\ z\equiv y\pmod{3^j}\}
   =\sum_{\substack{x\ge1\ \mathrm{odd},\ t\ge1\\
                    j_t(x)=j,\ y_t(x)=y}}
                         \int_{b\ge x}a_t(x,b)\,d\mu(b,z).         \tag{5}
\]
Indeed work backwards from a stationary date to the j-th most recent
one, including that step. This can be done on a finite interval of
length N and then by letting N tend to infinity. The probability of
fewer than j ones in the interval is at most the corresponding fair
binomial probability, since \(p\ge1/2\). The resulting histories
begin with a one in chronological order and end at the given date,
possibly in the middle of a string of halvings. Distinct histories
at that cut are disjoint. By stationarity, the contribution of each
history can use \(\mu\) at its beginning.

If the terminal z agrees with y through j trits, invert this history
on the integer y. An inverse zero doubles the integer. An inverse one
requires \((2y-1)/3\), which is integral by the terminal trit
agreement and the affine law, and is positive and odd. At that
inverse step the precision falls by one trit. Induction gives a
positive odd starting integer x with exactly the specified parities.
The real condition at the terminal date is simply \(b\ge x\) at
the beginning. Conversely on the prescribed history from x the
terminal trit condition is automatic for any initial trit point,
because the slope is \(A_t\). This proves (5).

Each trit value has zero probability. Indeed a trit cylinder of
depth j fixes the parity of the length g of the first inverse gap
in the above construction, or is impossible. A prescribed gap
has probability bounded by \((5/9)2^{1-g}\), and the sum of this
bound over either parity is at most \(20/27\). After undoing the
gap the trit precision falls by one. Multiplying the bounds over
the successive gaps and summing proves a cylinder bound
\((20/27)^j\), uniform in the cylinder. This also proves finiteness
of M.

## 4. Which paths retain weight?

For each fixed \(b\ge x\) we claim
\[
        a_\infty(x,b)>0\quad\Longleftrightarrow\quad
                        x\text{ never reaches }1.                \tag{6}
\]
Each visit to 1 multiplies a by at most \((3/2)(5/9)=5/6\),
and such visits repeat if there is one.

If the path is unbounded there are no repeated states, so
\(\sum_t1/y_t<\infty\). Here is the elementary estimate for this
last assertion. On \([X,2X)\) for X a large power of two, put
\(r=\lfloor(\log_2 X)/2\rfloor\). Each r-bit parity string specifies
one residue modulo \(2^r\). Indeed lifting by \(2^r\) keeps the
first r parities and changes the output by an odd number, proving
the assertion inductively. The number of starts with more than
\(0.60r\) ones is \(O(Xe^{-c r})\) by the binomial bound. For the
other starts the r-step output is at most
\(2X(3^{0.60}/2)^r+(3/2)^r=O(X^{1-\delta})\) with fixed
\(\delta>0\). Outputs on the given trajectory are distinct.
The two estimates give summability on summing the reciprocal costs
over dyadic X. In (4) the losses from one are at most \(1/(3y_t)\),
so the product stays positive.

A bounded path avoiding 1 eventually follows a nonstandard positive
cycle. On such a cycle all odd states are at least 3. The product of
the slopes in one lap is
\(\prod_{y\ \mathrm{odd}}3y/(3y+1)<1\) by telescoping the values
of the orbit. Thus \(b_t-y_t\) tends to zero exponentially. At
the integer points of this cycle (4) is exactly one for
\(b_t=y_t\). Each expression is Lipschitz on a neighborhood to
the right of the corresponding integer. This time too the losses
are summable, proving (6).

## 5. The upper bound and the atom

For \(L\ge1\), let \(N_L\) count labels \(1\le y\le b\) with
\(3^{v_3(z-y)}/y>L\). Each such label requires agreement through
the unique depth j with \(L<H_j(y)\le3L\). Summing (5) gives
\[
  L\mathbb E_\mu N_L=
   \sum_{x\ge1\ \mathrm{odd}}\
   \sum_{t:\ L<h_t\le3L}
                       \frac L{h_t}\int_{b\ge x}a_t(x,b)\,d\mu .     \tag{7}
\]
There are at most three dates in each inner sum by (3), and
\(\sum_x x^{-1}\mu(b\ge x)<\infty\) by the half moment.
This proves the weak bound, and (6) and dominated convergence give
\(L\mu(M>L)\to0\) under universal convergence.

For the converse fix an odd failure x and the rectangle from (2).
Under its prescribed history at time t we have
\[
      b_t\le (B_*/x)y_t,\qquad
      y_t+1\le (3/2)^{j_t}(x+1),\qquad
      \frac{h_t}{y_t}\ge\frac{(4/3)^{j_t}}{(x+1)^2}.
\]
The first inequality uses \(A_t x\le y_t\). The second follows by
checking each step on \(y_t+1\). There are infinitely many odd
departures, so eventually \(h_t>b_t\) throughout the rectangle.
With \(z_t\) the terminal trit coordinate,
\[
                       z_t-y_t=A_t(z-x)
\]
shows that its valuation is exactly \(j_t\) there. For every other
positive integer \(v\le b_t\), we have
\(0<|v-y_t|<3^{j_t}\). Hence
\[
          3^{v_3(z_t-v)}/v=3^{v_3(y_t-v)}/v
                       \le |v-y_t|/v\le b_t<h_t .
\]
The terminal maximum is therefore **exactly** \(h_t\) on the whole
event. By stationarity and (3), for every sufficiently large t,
\[
     h_t\mu(M=h_t)\ \ge       \int_{\{x\le b\le B_*,\ z\not\equiv x\pmod3\}}
                              a_\infty(x,b)\,d\mu >0 .
\]
Take the first t with \(h_t>L\) to prove (1).

There is an exact limit without a maximum. Sum the left side of
(5) over \(j,y\ge1\) satisfying
\[
              H_j(y)\le L < H_{j+(y\bmod2)}(Ty).
\]
For each fixed odd x and L large enough this selects exactly one t.
The limit of the sum is
\(\sum_{x\ge1\ \mathrm{odd}}\int_{b\ge x}a_\infty(x,b)\,d\mu\)
by (3) and dominated convergence. This identity and (1) isolate
the missing estimate on one stationary law. Neither proves that the
limit is zero.
