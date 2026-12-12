# Moving the reflected translates across a cluster of falls

**PROPOSED written argument.** Use [MINIMA §1](MINIMA.md)
and [REFLECTION](../section/REFLECTION.md). The only orbit
hypothesis here is a fixed nonrepeating positive shortcut
trajectory. None of the entropy estimates of MINIMA are needed.

Write \(\sigma z=3z+2\). Thus
\(\sigma^h z=3^h(z+1)-1\).
A row \(R_t\) consists of all starts merging with the indicated
trajectory at the same future date. Its minimum corrected height
is \(H_t\), and the grade of a member y is the nonnegative
integer k with \(\xi(y)=3^k H_t\). At any date t choose a
minimum representative m and put
\[
                       B_t(h)=1_{\{\sigma^h m\in R_t\}},
                       \qquad h\ge0.
\]
The first two assertions below hold even without a long odd run.

## 1. Finiteness and exact pairing

For any fixed t and any fixed positive integer z the set
\[
                   \{h\ge0:\sigma^h z\in R_t\}
\]
is finite. To see this, first note that
\[
                   \xi(y)/y\longrightarrow1
                             \quad(y\to\infty,\ y\in R_t).        \tag{1}
\]
Indeed each bounded set of positive integers meets only
finitely many rows, by their disjointness. Only finitely many
members of \(R_t\) can visit such a set, because each possible
arrival state fixes the date, and at a fixed date a state has
only finitely many predecessors. Hence the minimum actual
integer over the entire forward path tends to infinity. By the
uniform dyadic-octave bound of [CLOCK §3](../section/CLOCK.md)
on a single nonrepeating path, the reciprocal sum over this
path tends to zero. This proves (1).

The strict inequality
\[
                              \xi(y)>y+1                         \tag{2}
\]
holds for every member. Indeed the quantities
\((T^i y+1)/\xi(T^i y)\) do not change at an odd step and
increase by \(1/\xi(T^i y)\) at an even step. They tend to
one by convergence of the product and escape of the states. At least one even departure occurs, since n
consecutive odd steps require \(2^n\mid y+1\).

If \(y=\sigma^h z\) belongs to \(R_t\) for h tending to
infinity and j is its grade, (1) gives
\(3^{j-h}\to(z+1)/H_t\). This is a positive finite limit
of powers with integer exponents, so it is attained exactly
for all sufficiently large h in the sequence. This contradicts
(2). In particular the binary sequence \(B_t\) has finite
support at every fixed t.

Suppose now that \(m\equiv2\bmod3\). Then
\[
                    \boxed{B_t(2i)=B_t(2i+1)\quad(i\ge0).}      \tag{3}
\]
In particular \(B_t(0)=B_t(1)=1\).
The identity uses a pairing that occurs at the very first
interruption of an odd run. For any positive z the starts
z and \(\sigma z\) have identical parities through their
first even departure. On an odd departure T commutes with
\(\sigma\). If the first even state of z is 2 modulo four,
the first even state of \(\sigma z\) is 0 modulo four,
and their next images are \(w,3w+1\), w odd. These meet
after one further step, and
\(\xi(\sigma z)=3\xi(z)\) when in the component, by the
single difference in the two odd counts.

Since m is a unit of residue 2 and cannot be the periodic
state 2, the positive \(z=(m-2)/3\) exists. If the first
even state of m were 0 modulo four, z would be the lower
partner just described. This contradicts minimality of m.
The first even state of m is therefore 2 modulo four.
The first even states of \(\sigma^{2i}m\) have the same
residue, proving (3).

## 2. A deterministic transfer test

Call a date **regular through K** if it satisfies the two
hypotheses of REFLECTION §2 for K. We use just the following
consequences proved there. The minimum representative m is
unique. For \(0\le k\le K\), the members of grade k are
exactly
\[
             3^k(m+1)-u,\qquad
             u\in\mathcal A_e,\quad e\le k,\quad B_t(k-e)=1.      \tag{4}
\]
Here \(\mathcal A_e\) consists of the positive integers first
hitting 1 under \(U(2z)=z,\ U(2z+1)=3z+1\) with e even
departures. Also, membership of \(\sigma^k m\) for \(k\le K\)
forces its grade to be k.

Take two dates t and \(t+L\) with \(L\ge1\). Write f for the
number of falls \(H_{i+1}=H_i/2\) on the intervening L moves.
Suppose t is regular through K and \(t+L\) is regular through
\(K+f\). Denote the two minima by m and \(m'\). Form the one
rational number
\[
         \Delta=\frac{2^L}{3^{L-f}}(m'+1)-(m+1).
\]
For a rational w with odd denominator take its parity modulo two.
Use the signed map
\[
               V(w)=
                 \begin{cases}
                     3w/2,& w\text{ even},\\
                     (w-1)/2,& w\text{ odd}.
                 \end{cases}
\]
For w reaching zero write \(c(w)\) for the number of odd
departures before that arrival, and \(c(w)=\infty\) otherwise.
The transfer is
\[
 \boxed{\displaystyle
 B_t(h)=
  \begin{cases}
   B_{t+L}(h+f-c(3^h\Delta)), & c(3^h\Delta)\le h+f,\\
   0, & c(3^h\Delta)>h+f ,
  \end{cases}\qquad 0\le h\le K .}                               \tag{5}
\]
In fact the cost test in (5) can be made in at most
\(L+4(h+f)\) steps, so no unknown stopping decision is used.

To verify it, let \(y_i=T^i(\sigma^h m)\) and let \(e_i\)
count even departures of this input through the first i steps.
For \(0\le i\le L\) we have
\[
       y_i+1=
             2^{L-i}3^{h+f-L+i-e_i}(m'+1)-V^i(3^h\Delta).
                                                                    \tag{6}
\]
Indeed this holds at zero, and for \(i<L\) the first term is
even as a rational with odd denominator. Thus \(y_i\) is even
precisely when the V state is odd. The update on \(y_i+1\)
is division by two after adding one in that case, and
multiplication by \(3/2\) otherwise. These are the two
updates giving (6). In particular the V cost through L is
\(e_L\).

If \(r=h+f-e_L<0\), the membership on the left of (5) is
impossible by the grade update of MINIMA, and the cost
exceeds budget. Otherwise \(V^L(3^h\Delta)\) is an integer.
Membership on the left is equivalent to membership of
\(y_L\) at grade r, by the height update in both directions
and the grade test at t. At the terminal date equation (6)
makes the quantity u of (4) exactly \(1+V^L(3^h\Delta)\).
For integer w, \(U(1+w)=1+V(w)\) and an even U departure
is an odd V departure. A negative w never reaches zero
under V. By (4), \(y_L\) is a member of grade r precisely
when the remaining V trajectory reaches zero with at most
r further odd departures and the indicated B entry is one.
This proves (5). The first-arrival deadline \(4r\) in
REFLECTION §1 gives the stated finite test.

## 3. A uniform exclusion using the number of falls

Suppose \(f>0\) and that there were at least f consecutive
rises immediately before t. Then
\[
        B_t(h)=1,\quad 0\le h\le K
                    \quad\Longrightarrow\quad (3/2)^h<2^f.      \tag{7}
\]
First, \(3^f\mid m+1\) since along each of those preceding
rises a minimum representative is odd and maps to another
minimum, and m at t is unique. Also \(m\equiv2\bmod3\).
Equation (5) with \(h=0\) shows that V takes \(\Delta\)
to zero at cost at most f, so \(\Delta\ge0\).
If \(\Delta=0\), put \(b=(m+1)/3^f=2^L(m'+1)/3^L\).
Then \(2^L\mid b\), and the positive integer \(b-1\) has L
odd departures ending at \(m'\). Its corrected height is
\(H_t/3^f\), a contradiction. Thus \(\Delta>0\).

A nonnegative rational w reaching zero with V cost c satisfies
\(w\le 2^c-1\). Indeed read backwards, using either multiplication
by \(2/3\) or \(v\mapsto2v+1\), with only the latter costing
one. Take the first odd V state a from \(\Delta\), reached
after j steps. Since V eventually reaches zero, \(a\ge1\).
For \(3^h\Delta\) the corresponding state is \(3^h a\) after
the same j steps. By (5)
\[
                          3^h\le3^h a\le2^{h+f}-1 ,
\]
as claimed.

For \(f=1\) or \(f=2\) we get the **exact** rule
\[
                  B_t(h)=1_{\{0,1\}}(h)\qquad(0\le h\le K).      \tag{8}
\]
Pairing gives both positive entries. For one fall (7)
suffices. For two falls it excludes \(h\ge4\), so by (3)
we need only exclude 2. If it were present then \(9a\le15\).
The cost from a is at most two. If a has cost one then a is
one, and \(9\mapsto4\mapsto6\mapsto9\) for V contradicts
finite cost. Otherwise
\[
                   a=1+2(2/3)^q,\qquad q\ge0,
\]
by reading back from the second odd departure. Since
\(a\le5/3\), necessarily \(q\ge3\). Then 9a agrees with
9 modulo sixteen, so the first four V branches agree.
After those steps the value is at least four by monotonicity
on each chosen branch. The four steps cost two, leaving
budget at most two and hence a permissible value at most
three. This contradiction proves (8).

The simple arithmetic in (5) permits more possibilities
for three falls. For example, on the rational
\(\Delta=7/3\) the costs at \(h=0,1,2,3\) are respectively
\(2,3,5,6\). Multiplying \(\Delta\) by \((2/3)^j\) for
any nonnegative j leaves those costs unchanged. Thus with
\(f=3\) and terminal entries zero and one both present, these
four tests all succeed. This is only a calculation of the
transfer rule. It does not supply an ordinary nonrepeating
trajectory with these data.

## 4. Limitation

The dates satisfying a fixed regularity test have density one
in the regime of asymptotically all rises, by REFLECTION.
To use (5) the second test depends on the actual number f
of intervening falls. A density-one conclusion for a fixed
test gives no uniform bound for these increasing tests.
In particular (7) does not show that a hypothetical sparse
sequence of falls is impossible.

## 5. Finite checks

[Transfer.lean](Transfer.lean), compiled with
**lean -DwarningAsError=true Transfer.lean**, checks (6) in
integers by keeping an arbitrary fixed positive odd denominator
D for the V state. The transport equality itself also allows
negative odd D. The file proves the backwards bound on any
successful V state, the comparison \(3^h<2^{h+f}\) from the
two costs starting at the common first odd date, and the
pairing calculation with the exact difference of one in
the two even counts. The use of the row hypotheses, the
passage to (5), and the case analysis in (8) are written
proofs.

[check_transfer.py](check_transfer.py) independently evaluates
(6) with exact rational arithmetic and tests the pairing,
a finite range of the two-fall exclusions, and the cost
example for three falls.
