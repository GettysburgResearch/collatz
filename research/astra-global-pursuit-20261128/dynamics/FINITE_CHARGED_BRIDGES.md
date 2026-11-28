# Finite carry acceptance forces an almost complete native prefix

Use the rational-base digit halving transducer and the set of finite word values
\(\mathcal V\) of [RATIONAL_BASE_CARRIES.md](RATIONAL_BASE_CARRIES.md). Let a
prescribed schedule of \(t\) affine letters contain \(q\) appends and \(h=t-q\)
halves. Write its gain \(a=3^q/2^t\), and let \(r_t\in[0,2^t)\) be its unique
ordinary parity representative. Execute the source-free suffix construction,
with final word \(s\) of length \(q\) and outgoing charges \(j_1,\ldots,j_h\).
Write \(C_h=\sum_{k=1}^h2^{k-1}j_k\). For any real anchor \(n\), the formal
endpoint obtained by following these letters is exactly
\[
             z=(3/2)^q(n-C_h)/2^h+V(s).                            \tag{1}
\]
This follows inductively by the digit transducer identity. Applying it at
\(n=C_h\) yields a dyadic endpoint with denominator dividing \(2^q\).
Since formal endpoints have the form \((3^qn+b)/2^t\), and \(r_t\) is their
unique integer-output residue modulo \(2^t\), this proves
\(C_h\equiv r_t\pmod{2^h}\). Integrality of the endpoint forces integrality
of every earlier value, since after a first noninteger each letter increases
its reduced dyadic denominator exponent by one.

## The projected source has one absorbing carry bit

Fix an ordinary source \(0<n<2^h\) with \(n\equiv r_t\pmod{2^h}\). Because
\(0\le C_h\le2(2^h-1)\), either \(C_h=n\) or \(C_h=n+2^h\). The following
three conditions are equivalent.

1. \(C_h=n\).
2. Starting at \(\langle n\rangle\), every chosen finite-word operation succeeds.
3. The formal endpoint \(z\) belongs to \(\mathcal V\).

For 1 implies 2, assign the registers
\(p_k=\sum_{i=k+1}^h 2^{i-k-1}j_i\). Each is a nonnegative integer, with
\(p_0=n\), \(2p_k=p_{k-1}-j_k\). Their words accept the successive carries by
the finite reconstruction proof in the cited note. Condition 2 implies 3.
If \(C_h=n+2^h\) then (1) spells \(z\) with signed prefix \(-1\) and suffix
\(s\) of length \(q\). The suffix digits are recovered uniquely by reduction
modulo 3 in \(\mathbb Z[1/2]\). Stripping them from a finite nonnegative
word, padded with zeros if necessary, cannot produce a negative prefix.
This proves 3 implies 1.

For each earlier halve \(k\) such that \(2^k>n\), the same projected congruence
holds because parity cylinders nest. Write \(e_k=(C_k-n)/2^k\in\{0,1\}\).
Whenever \(e_{k-1}\) is defined, \(2e_k=e_{k-1}+j_k\). Thus \(e=0\)
continues with zero charge or changes to 1 through charge 2. After the change,
**every subsequent transmitted charge is 1** and \(e\) stays 1. This describes
a whole sequence of rejected completions from the same projected source.

## How far an accepted formal schedule can leave its integer orbit

Let \(i\le t\) be the number of initial letters of the schedule agreeing with
the actual parity orbit of \(n\). Take \(i=t\) for a wholly native schedule.
Assume the initial integer departures before the first wrong letter are
free of repetitions, including the departure at that wrong letter if one
occurs. Suppose \(C_h=n\). There is an absolute \(K\) such that
\[
                t-i\le \log_{3/2}(Kna).                            \tag{2}
\]
With \(i=t\) the same right side is nonnegative: an integer endpoint is
at least 1 and obeys the upper bound below. In particular, if \(n\le R\)
and \(a\le A\), the last \(\max(0,\lceil\log_{3/2}(KRA)\rceil)\)
letters contain every possible parity failure. For a fixed \(n\) whose
orbit is simple through date \(t\), at most \(2^{\max(0,\lceil\log_{3/2}(KnA)\rceil)}\)
schedules of that length with gain at most \(A\) have \(C_h=n\), even
without specifying \(h\) in advance.

Indeed all formal intermediate values \(v_j\) are positive and representable
by condition 2 above (its proof also works for \(n=C_h\ge2^h\)). After the
first wrong letter, the reduced denominator exponent of \(v_j\) is exactly
\(j-i\). A nonzero word of length \(L\) has value at least \((3/2)^{L-1}/2\)
after first trimming its leading zeros. Its denominator divides \(2^L\).
Consequently \(v_j\ge(3/2)^{j-i}/3\) for \(j>i\), giving a universal bound
6 on the reciprocal sum over all such dates. The simple native departures
also have a universal reciprocal sum bound by the elementary image estimate
in [ESCAPE_GAIN_SPECTRUM.md](ESCAPE_GAIN_SPECTRUM.md). For a finite simple
prefix delete its last \(k=\lceil\log_2 Y\rceil\) positions before injecting
members at most \(Y\) into the \(k\)-step image; those deleted add at most
\(k\) to that counting estimate. The affine identity holds on real inputs
with any prescribed letters,
\[
          z=an\prod_{j\text{ carrying an append}}(1+1/(3v_j)).     \tag{3}
\]
The product is bounded by an absolute constant. Together with the endpoint
denominator bound this proves (2). The schedule count follows because all
but the stated number of terminal letters are already prescribed by \(n\).

There is also an elementary converse scale for the carry bit. Let \(z>0\) have
reduced denominator \(2^d\). Stripping one digit sends \(z\mapsto(2z-b)/3\)
with \(0\le b\le2\). After \(d\) strips the value is integral and at least
\((2/3)^d(z+2)-2\). Hence \(z\ge2((3/2)^d-1)\) suffices for finite-word
representability. The endpoint lower bound above gives the opposite
implication \(z<(3/2)^d/3\Rightarrow z\notin\mathcal V\) for \(d\ge1\).
Under the projected-source conditions these are sufficient tests of the
single carry bit based solely on terminal real height and reduced denominator.

The projected-source congruence uses \(h\) binary places. At bounded terminal
gain, its accepting bit fixes all but \(O(1+\log n)\) of the full \(t\)
letters. A source marginal counting both carry values would include many
formal paths carried by the signed prefix \(-1\). The estimate is one-sided.
For a fixed ordinary simple source an all-time supply of accepted bounded-gain
words remains unproved.

[check_charged_bridges.py](check_charged_bridges.py) compares direct rational evaluation, greedy digit stripping and the full-word transducer, on every schedule of length at most 12 with nonzero projected representative. Normal and optimized Python agree on 6,199 acceptances, 1,901 rejections, 6,993 projected bit transitions and both sufficient height tests.
