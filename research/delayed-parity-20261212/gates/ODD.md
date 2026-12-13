# A smaller odd sibling in every block of eighteen odds

**PROPOSED elementary theorem with an exact finite certificate.**
Use \(T(2x)=x,\ T(2x+1)=3x+2\). Start d arms at
\(X,X+2,\ldots,X+2(d-1)\), X positive odd, and let \(\tau\)
be the first equality of both state and odd count of any pair
at a common raw date.

* Every **18** consecutive odds contain a pair with
  \(\tau\le\max(14,2+\lfloor\log_2(X+41)\rfloor)\). Thus one
  of these positive odd starts has a strictly smaller positive
  odd sibling in the block. Neither arm needs a preliminary lift.
* Every **25** consecutive odds contain a pair by date **10**.
  The date and block size for a uniform bound are sharp. A block
  of 24 can avoid all counted mergers arbitrarily long.
* For \(18\le d\le24,\ n\ge14\), the exact survival criterion is
  \[
    \tau>n\quad\Longleftrightarrow\quad
        X\equiv-41+2j\bmod 2^{n-1}
          \quad\text{for some }0\le j\le24-d .                    \tag{1}
  \]
  The survival fraction among odd residues is
  \((25-d)2^{2-n}\). We do not determine the smallest block size
  forcing an eventual merger on every positive ordinary input.

## Finite part

[Exact replay](check_blocks.py) stores the surviving prefixes
modulo \(2^t\). Each arm with grade g and intercept c is
\(3^g z+c\) in the unread input. On the next bit b calculate
\(y=c+3^g b,\ a=y\bmod2\), then replace its pair by
\((g+a,T(y))\). Start at \((0,2i)\), restricting only the first
bit to one. Delete a prefix precisely on equality of two pairs.
This tests all continuations simultaneously, since equal grade
gives equal unread slope.

For \(d=18,\ldots,24\) the surviving prefix sets at 14 are the
residues in (1), both lifts of each, of sizes
\(14,12,10,8,6,4,2\) respectively. For \(d=25\) there are
seven survivors at 9 including 215, and none at 10.

## Why the seven prefix sets persist

Consider the signed odd list \(-41,-39,\ldots,5\). The replay
checks no counted merger through date ten, by which time all
24 states lie on the four cycles through \(-17,-5,-1,1\).
Their union contains no \(Y,3Y+1\). Such a pair with grades
one apart is necessary to create a new counted merger on the
next step, as shown by the two affine branches. Hence this
signed list survives forever.

On the right side of (1) the d ordinary arms lift a sublist of
these pilots through \(n-1\) steps. No counted merger can occur
there. At that date a relation \(Y,3Y+1\) across grades one
apart would persist upon substitution of the pilot because
their unread slopes have ratio three. This is impossible on
the cycle union, giving survival through n.

Conversely, survival through 14 gives a unique j from the finite
test. Put \(M=\nu_2(X+41-2j)\ge13\), finite for positive X.
Every one of the sublists in (1) contains \(-29,-15,-11\).
At date eight these three signed starts are all at \(-1\) with
odd counts 2, 3, 4 respectively. For the actual inputs the
states there are therefore
\[
     Y=9W-1,\qquad 3Y+2,\qquad 9Y+8,
       \qquad W=(X+41-2j)/2^8.
\]
This is the second exceptional pattern in
[TRIPLES](../probe/TRIPLES.md). It merges a pair after
\(\nu_2(Y+1)+2=M-6\) further dates. Thus \(\tau\le M+2\).
Together with the previous paragraph this proves (1), including
the exact date \(M+2\) after surviving date 14. The theorem
chooses a pair in the block and does not prescribe which arm
has a smaller sibling.
