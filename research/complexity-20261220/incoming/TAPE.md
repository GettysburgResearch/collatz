# A quadratic time bound for an ordinary Collatz iterate on one tape

**PROPOSED.** This consequence of the
[communication lower bound](STREAM.md) concerns a standard
restricted computation model. Let T be the ordinary shortcut
and let $|X|$ be the bit length of a positive integer. Define
$$
                    f(X)=T^{|X|-1}X .
$$

* Deciding $T^h(B)=T^h(3B+2)$ on $(h+1)$-bit binary inputs
  has worst-case time $\Theta(h^2)$ on a one-head, one-tape
  Turing machine. The lower bound holds even for
  nondeterministic acceptance and even if the domain is
  restricted to $B\equiv1\bmod4$.
* For an exact deterministic one-head, one-tape transducer
  computing f in conventional binary, write $t(n)$ for its
  worst-case time at length n. Then
  $t(n)=\Omega(n^2)$ for all sufficiently large n.
  Direct evaluation costs $O(n^2)$.
* The same lower bound holds for estimating the bit length
  of f or the number of odd steps in that computation, to
  additive error at most $\epsilon n$ for some absolute
  $\epsilon>0$, uniformly over inputs.
* The equality problem on the parity tape in
  [STREAM.md](STREAM.md) has the same quadratic lower bound.

Here the tape starts with contiguous input and otherwise
blanks. The single head starts at the left end of the input.
The alphabet and control are finite and fixed, each step
moves at most one cell, and the tape may be rewritten. Several
tracks under the same head are allowed. There is no auxiliary
input head or separate memory. For the transducer, binary
output is contiguous from the original start cell, with an
end marker or blank. Either consistent bit order works.

## 1. Many expensive cuts on the same distribution

Take the identity submatrix of [STREAM.md, §6](STREAM.md)
with N diagonal inputs at a fixed h, $\log_2 N\ge c h$ for
a fixed $c>0$ and all sufficiently large h. If needed,
transpose so the rows describe the left side. Choose one
accepting computation for each diagonal entry, for instance
a shortest one. The following argument is the usual
crossing-sequence method, included here to specify the model.

At a boundary of two tape cells, record the machine state
immediately after each crossing of that boundary. Direction
alternates, starting to the right for an interior input cut.
If two accepted inputs have identical records there, one
can take the left half of the first computation and the right
half of the second and obtain a legal accepting computation
on their recombined input. Indeed every visit to one side
begins in its recorded state at the boundary cell and finds
only the changes made by previous visits on that side. Copy
the corresponding moves on that side up to the next crossing
or the final accept state. This also works for nondeterministic
paths, since those choices are local.

For a cut d cells from the original matrix cut, group diagonal
inputs by the d intervening bits. Within each group all
crossing records must be distinct. Otherwise the recombination
at this new cut is an off-diagonal input at the original cut,
yet accepted. It is still in the promise since the required
leading bit and low bits were fixed for the whole matrix.

Let the machine have R states, enlarging $R$ to at least two.
At most $2^d R^{k+1}$ of the N diagonal computations have
fewer than k crossings at this cut. Both sides of the original
cut have at least $\log_2 N$ input cells, by distinctness of
rows and columns. Hence for every integer $0\le d\le c h/4$
we have a valid nearby cut. Take
$k=\lfloor c h/(4\log_2 R)\rfloor$. At each such cut at
least half the diagonal computations have at least k crossings,
for large h.

The **same** uniform distribution on diagonal inputs thus has
mean $\Omega(h)$ crossings at each of $\Omega(h)$ cuts.
Every time step crosses at most one cut. Some diagonal input
therefore needs $\Omega(h^2)$ steps even for its shortest
accepting computation. This proves the lower bound. The same
proof uses the tape-input submatrix of §5 of STREAM, with the
fixed $10$ prefix as the promise.

For the upper bound on the ordinary decision, keep the two
numbers on separate tracks and mark a clock of h cells. Each
round uses a bounded number of scans for parity, multiplication
by three with a carry when needed, addition and binary shift.
Both bit lengths stay $O(h)$ because $T(x)+1\le(3/2)(x+1)$
for $x>0$. Initialization and final comparison take linear
time. Thus h rounds cost $O(h^2)$.

## 2. One trajectory at each length

Use the smaller identity matrix of [STREAM.md, §7](STREAM.md).
All diagonal outputs of f have **the same bit length**.
Every off-diagonal output is longer by at least $\rho h$.
For a transducer, identical crossing records in a group at a
nearby cut splice two complete computations. The resulting
output consists of the left part of one output tape and the
right part of the other. The output is required at a fixed
origin, with a marked end. Since the end is at the same
place in both tapes, the splice still has exactly the
diagonal length. This contradicts the off-diagonal bound.
The same crossing count proves $\Omega(h^2)$ time for f
itself, at every sufficiently large length $n=h+1$.

For an estimate returned as a conventional binary integer,
take $\epsilon=\rho/8$. All diagonal estimates differ by
less than $\rho h/2$ from the corresponding common target.
Every off-diagonal estimate is outside that interval. There
are $O(h)$ possible integer estimates on the diagonal, so
retain a largest subset giving the **same** estimate.
This costs only a polynomial factor, leaving exponentially
many indices. A splice now produces that exact estimate on
an off-diagonal input, again impossible. This works for the
odd count and for output length. The task is worst-case
approximation with a uniform guarantee. No distributional
lower bound for typical input integers is implied.

## 3. A second reduction for exact iteration

For every $(h+1)$-bit B,
$$
             f(B)=T^h(B),\qquad
             f(2B+1)=T^{h+1}(2B+1)=T^h(3B+2).
$$
A transducer for f gives a one-head decision machine for the
preceding test. Prepare inputs B and $2B+1$ on separate
tracks with $O(h)$ scanning work. Simulate the transducer
first on one track then on the other, returning to the
marked start between executions. Returning costs no more
than the elapsed steps. Compare the two aligned outputs in
linear time, since their lengths are $O(h)$. The total cost
is $O(h+t(h+1)+t(h+2))$, giving the weaker
adjacent-length bound $t(n)+t(n+1)=\Omega(n^2)$ without
using the output separation of §2. Direct evaluation
uses the same scans as above.

This rules out an asymptotically faster worst-case algorithm
for this horizon **in this model**, including methods that
skip actual iterates. A second independent head or random
access can eliminate the cost of repeatedly transporting
information across one boundary. This argument gives no
matching lower bound there, nor any conclusion about
convergence, undecidability or intrinsic unpredictability.

