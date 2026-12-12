# The scalar remaining-time estimate used for blocks

The following is the known pair estimate of Leen, as stated
in [Weaver 124, (3)](https://rstation.ai/problems/collatz/papers/124).
We give a proof here so that [the growing-family argument](BLOCKS.md)
can be checked directly. The chain is the counted pair of
Said Duran. Constants here can depend on a fixed \(0<\eta<1\).

Let \(X\) be Haar binary, \(Y=3^k X+c\) for \(k\in\mathbb N\),
\(c\in\mathbb Z\), and start their counts at 0 and k respectively.
Let \(\sigma\) be the first date of equal counts and equal states.
Then
\[
           \Pr(\sigma>t)
             \le C(1+k+(|c|/3^k)^\eta)/\sqrt{t+1}.               \tag{1}
\]
We give details including how to bound large offsets on the
return to zero count gap.

## 1. From a positive gap to zero

Order the states with the lower count first. While \(k>0\) the
new gap is \(k'=k+f-e\), where e and f are the two current
parities. The new offset is
\[
          2c'=3^f c+f-3^{k'}e .
\]
The event that the two parities differ is known before reading
the new fair bit e. It is exactly the event that c is odd.
The first state after updating is fresh Haar. The count gap at
successive mismatches is a simple symmetric walk stopped at zero.
All assertions here hold conditional on the previously revealed
bits, including at finite stopping dates.

For fixed positive gap i, let L be the number of consecutive
matches from the current date before the next mismatch. For
\(h\ge0\),
\[
    \Pr(L\ge h)\le 2^{-(h-v_i)_+},\qquad v_i=\nu_2(3^i-1).
\]
Indeed a length-h match requires \((3^i-1)X+c=0\bmod2^h\)
by the parity dictionary. Thus the expected holding time
including the mismatch is at most \(v_i+2\), uniformly in
the entrance offset. The next jump is fair even conditional
on L, since the first mismatch is known just before its bit.
Factoring differences of squares gives \(v_i\le2+\nu_2(i)\),
so \(\sum_{i<B}(v_i+2)\ll B\) for \(1\le i<B\).

Starting at k with \(0<k<B\), the simple walk before hitting
0 or B has expected visits to i at most \(2\min(i,k)\).
Indeed from i the chance of exiting at zero before a return
is at least \(1/(2i)\); when \(k<i\) the probability of
first reaching i is at most \(k/i\). These are the elementary
two-barrier gambler's ruin probabilities. Thus the expected
physical time to one of the barriers is \(O(kB)\), and
the upper barrier is reached first with probability \(k/B\).
Taking \(B=\lceil\sqrt{t+1}\rceil\), and using the trivial bound
for \(k\ge B\), shows that the physical hitting date \(\tau\)
of gap zero satisfies
\[
                 \Pr(\tau>t)\ll k/\sqrt{t+1}.                   \tag{2}
\]
In particular \(\tau\) is finite almost surely.

Put \(U=|c|/3^k,\ J=U^\eta\). At one step
\[
   U'\le (3^e/2)U+1/2,\qquad
   \mathbb E[J'\mid k,c]\le\chi J+1,\qquad
   \chi=(2^{-\eta}+(3/2)^\eta)/2<1 .                            \tag{3}
\]
Indeed the two additive terms in \(c'\) have opposite signs
when both are present. At zero gap order the states arbitrarily
and reorder after the step if necessary. In this case a reversal
of order when \(e=1,f=0\) gives
\(U'=|1-3c|/6\), also within the bound. The gap always changes
by at most one.

Choose \(\chi<r<1\) and apply (3) to \(r^k J\).
Its next conditional expectation is at most
\((\chi/r)r^k J+r^{k-1}\). The expected sum of the additive
terms until \(\tau\) is bounded uniformly in k and c, since
\[
    \sum_{i\ge1}2i(v_i+2)r^{i-1}<\infty .
\]
Here we used the same visit estimate without an upper barrier,
by increasing B. Stop at \(\tau\wedge n\), discard the negative
drift, and take Fatou. This gives
\[
                         \mathbb E J_\tau\le r^k J+C .           \tag{4}
\]

## 2. Visits to zero gap

Use every date with gap zero as a visit, counting consecutive
dates separately. Stop at fusion and then stay at zero offset.
For the chain of offsets at these visits, write \(J_j^*\) for
the value of J at visit j, numbering the first visit 0.
Taking one step and then using (4) gives
\[
            \mathbb E[J_{j+1}^*\mid\text{visit }j]
                               \le\chi J_j^*+C' .                \tag{5}
\]
Thus outside a fixed bounded set of integer offsets the drift
is at most \(-1\). By stopping and summing (5), the expected
number of visits needed to enter that set is at most the
initial J when starting outside.

Every bounded set of offsets at zero gap admits a common finite
trial length with probability of fusion bounded below. Here is
a construction. Interchange the equal-grade states to have
integer separation \(c>0\). If c is even, choose the smaller
translate even and halve the separation. If c is odd, choose
the smaller translate even, giving gap one and offset
\(u=(3c+1)/2\). At gap one prescribe even first bits while u
is even. Both states then use even steps and u halves. When
the remaining u is odd, prescribe the first bit odd, so the
other is even. The gap becomes zero and the separation
\((u-1)/2\) is nonnegative and strictly smaller than c.
Repeat to zero. These are finite strings of conditional fair
choices. Taking the longest length and smallest success
probability in the fixed bounded set gives uniform constants.

Run each trial for this fixed number of **visits**, sufficient
to include that many physical dates. Its conditional probability
of success is at least a fixed \(p_0>0\). At the end of a trial
the expected J, including zero on success, is bounded uniformly
by iterating (5). The expected additional visits to return to
the bounded set, counting zero on success, are therefore bounded
uniformly too. The probability of starting the h-th trial is
at most \((1-p_0)^{h-1}\). Summing over trials and using (4),
the total expected number of intervisit intervals before fusion
is \(O(1+J)\) in terms of the original J.

Each intervisit interval has conditional tail
\(O((t+1)^{-1/2})\) by (2) from gap one after its first step.
Its expectation truncated at t is \(O(\sqrt t)\) for \(t\ge1\).
Sum these truncated expectations using the expected number
of intervals, since whether an interval is begun is known at
its first visit. If their total actual length exceeds t, the
sum of truncated lengths is at least t. Markov's inequality
bounds that probability by \(O((1+J)/\sqrt t)\).
Use (2) for the initial approach to zero gap and split the
time allowance in half. This proves (1).
