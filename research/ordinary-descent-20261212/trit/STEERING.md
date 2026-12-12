# Prescribing the ordinary residue at fixed clock and grade

**Proposed written lemma.** Let d be a fixed positive integer.
There exist positive integers q and \(H_0\), depending only
on d, with the following property. For **any** ternary unit
v, any integer \(H\ge H_0\) and any odd integer u, there are
q positive gaps of total H giving integral ternary divisions
and, at a positive odd integer v, an odd integer output
\(x\equiv u\bmod d\). The intermediate arrivals are units.
The last arrival may be divisible by three if desired.
For a trit input the conclusion concerns the ternary
congruence and the numerator congruence below, using any
compatible ordinary unit representative at the requisite
precision. Only the ternary congruence on x is intrinsic
for a general trit input.

The point is that both counts, q and H, are fixed in advance.
In particular one need not adjust the clock after learning the
source residue.

## 1. The numerator

Write \(d=2^b3^c m\), with \((m,6)=1\) and take \(b\ge1\)
by doubling an odd d. Choose a positive even P with
\(2^P\equiv1\bmod m\) (take 2 for \(m=1\)). Let
\[
     e=v_3(2^P-1)\ge1,\qquad q=e+(m-1)+b.
\]
Use any ordinary unit v in the residue calculation. It suffices
to find
\[
 \begin{split}
     H>r_1>r_2>\cdots>r_q=0,\qquad
     B=\sum_{i=1}^q3^{i-1}2^{r_i}
       \equiv 2^H v - 3^q u \pmod{2^b3^{q+c}m}.                \tag{1}
 \end{split}
\]
Indeed put \(r_0=H\) and use gaps \(r_{i-1}-r_i\).
The terminal output is \(x=(2^H v-B)/3^q\).
For each j, reduce modulo \(3^j\) and cancel \(2^{r_j}\)
to see that all divisions through j are integral. Every
state before the last must then be a unit (look one step
ahead). At a positive odd input every division gives a
positive odd integer, since the numerator is positive odd
and the division exact. These gaps are the actual valuations
in the reversed forward trajectory.

## 2. Three simultaneous choices

Start at the low binary end. Include exponent 0, whose
coefficient is \(3^{q-1}\). This matches the desired odd
residue in (1) modulo two. For \(1\le j<b\), either omit
or include exponent j so as to match the next binary bit.
The next available coefficient is odd and determined by the
number of positions already included. This gives at most
b terms and fixes the 2-part. All remaining exponents
will be at least b.

Prescribe arbitrary residue classes modulo P for positions
\(2,\ldots,e\) and initially for the remaining free
positions except the first. These indices are counted from
the **large** exponent end. The positions after e do not
affect (1) modulo \(3^e\). Select the class of \(r_1\)
to make (1) true modulo \(3^e\). This is possible modulo P.
Indeed the desired value of \(2^{r_1}\) is a unit, and
as in [INVERSE §1](INVERSE.md) the order of 2 modulo \(3^e\)
is \(2\cdot 3^{e-1}\), a divisor of P.

There are at least \(m-1\) uncommitted indices after e
and before the low binary terms. At each of \(m-1\) such
indices use class 0 or 1 modulo P. The switch increments
B modulo m by \(3^{i-1}\), a generator of the additive
group. Starting from a singleton, adjoining a translate
by a generator grows the set of possible residues by at
least one unless it is already the entire group. Thus we
can satisfy (1) modulo m, while keeping all lower requirements.
This is vacuous if \(m=1\).

Choose the remaining exponents in increasing order starting
just above the low binary terms, taking the smallest available
value at least b in the relevant class and larger than the
previous exponent. Include the provisional first exponent
in this procedure. The bound \(b+qP\) suffices for these
values. We may still increase \(r_1\) by multiples of P.
This does not affect the 2-part or m-part. The possible
powers after this change run through **all** residues lifting
the selected unit modulo \(3^e\) to \(3^{q+c}\). Indeed
\[
                  v_3(2^{P3^j}-1)=e+j
\]
by cubing, so the order of \(2^P\) at this precision is
\(3^{q+c-e}\). This matches the number of lifts.
Finish (1) by adding at most \(P(3^{q+c-e}-1)\) to
\(r_1\). For example one can use
\[
                H_0=1+b+qP+P3^{q+c-e}.
\]
This proves the claim. If the input is purely ternary we
may choose an integer representative modulo \(3^{q+c}\)
and use it throughout (1). Changing that representative
does not affect the resulting trit condition modulo \(3^c\).

The bound can be very large. The application in
[ORDINARY](ORDINARY.md) first fixes the modulus.
