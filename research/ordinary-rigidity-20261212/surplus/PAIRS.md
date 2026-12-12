# A cheaper way to encode the difference

**Proposed written refinement of [ENTROPY](ENTROPY.md).** Use all the
same variables. Suppose \(\delta=1/k\) for an integer \(k\ge2\) with
\(\delta<1-\gamma\theta\). For **any** \(s>0\) we may replace W in
(1) and (3) there by
\[
 W_k(\theta,s)=\frac1k\log_2\big((1+s^2)^k+(2s)^k\big)
                         -2\theta\log_2s-h_2(\theta).              \tag{1}
\]
The mask can recover the difference directly. Only on the mask do
we have to describe both words without knowing that difference.
In the remaining positions the relation between the two bits is
predictable. This is useful even for a missing fraction which is
not small.

## The two masked words determine z

Use the masks from [PROJECTION](PROJECTION.md) with common inclusion
fraction d arbitrarily close to \(\delta\) from above. We claim that
the two restricted words, their counts at the interval starts and
the common total r determine \(z=(C-C')/3^h\) **without** the common
residue B. As before, the words in each pair must have the same
residue as one another.

Suppose two pairs give different z's. Subtract them and denote
the nonzero difference by w. Thus
\[
               3^h w=C^{(1)}-C^{(2)}-C^{(3)}+C^{(4)}
\]
for four words. On each selected interval, word 1 matches word 3
and word 2 matches word 4, with the counts at its start matched
in the same way. Use \(i,j,u,v\) as in PROJECTION §2 and
\(q_*=\max(q_i^{(1)},q_i^{(2)})\). Modulo \(2^j\) we have
\[
  3^{h-r+q_*}w\equiv
     3^{q_*-q_i^{(1)}}(C_i^{(1)}-C_i^{(3)})
        -3^{q_*-q_i^{(2)}}(C_i^{(2)}-C_i^{(4)}).
\]
The right side has size at most \(2^{i+o(N)}\), by typicality and
the prefix size bound. Also \(|w|\le2^{\delta N+o(N)}\). Hence (5)
of PROJECTION holds with w in place of z and \(a=h-r+q_*\). Its
rank argument gives exactly the same contradiction.

## A finite sum over descriptions

Transmit r and the two lists of interval counts, using \(O(\log N)\)
bits with constants depending on the mask system. For a fixed mask
transmit all masked pairs of bits, then the unmasked bits of the
first word in chronological order. The preceding recovery determines
z before that last stage begins. At each unmasked date one knows
whether the two bits are equal before learning either, as in
ENTROPY §2. Thus the following assignments are legitimate sequential
probabilities for decoding a pair. An invalid partial description may
be discarded.

Put \(A=1+s^2,\ B_*=2s,\ k'=1/d\). Choose the type (match or
difference) of each masked pair with probabilities proportional to
\(A^{k'}, B_*^{k'}\), respectively. On **all** dates, given its
type, give pair \((b,b')\) probability proportional to \(s^{b+b'}\),
normalized by A or \(B_*\) according to the type. The type on an
unmasked date costs nothing. This describes a subprobability on
the legal pairs, including a uniform choice from a polynomial-size
table for the initial counts.

The entropy of the pair is at most its expected negative binary
log probability under this description. Average that bound over
the masks. On each date the log normalizer of the within-type choice
cancels the type's log weight because \(d k'=1\) and the inclusion
frequency is exactly d. Since both words have \(r=\theta N+o(N)\)
ones, we get
\[
         H(b,b')\le N\left(d\log_2(A^{1/d}+B_*^{1/d})
                            -2\theta\log_2s\right)+o(N).
\]
For the pair drawn independently conditional on its observation,
\(H(b,b')=H(b)+H(b\mid B)\). Send d down to \(\delta\) to get (1).
The passage to the random geometric clock is precisely as in
ENTROPY §3. The only arithmetic input is the scattered projection
proof. This argument bounds conditional entropy, not the largest
fibre of an arbitrary residue.

