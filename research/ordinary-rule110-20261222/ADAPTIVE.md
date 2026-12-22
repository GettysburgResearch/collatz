# A computed bit chooses the next Collatz launch

**PROPOSED.** An adaptive version of [FOLD](FOLD.md) holds with **linear output length** under deterministic logspace many-one reductions. The two targets are ordinary prediction at binary length and ordinary first descent within binary length. This statement uses the two-point wire, the four-label compression in [JOIN §2](JOIN.md) and the 16 short decoders of FOLD. It is independent of the large strip computation.

## The promised task

Start with a bit. At stage $j$ the input gives a unary clock $k$, an advertised count $q$ between zero and $k$, and **two** positive launches $x_0,x_1$, each with its own nonempty list of distinct possible positive endpoints. There are at most four list entries in total. Each entry carries a proposed next bit. These data are written out for every stage.

If the incoming bit is $i$, perform $k$ ordinary shortcut steps on $x_i$. The promise is that the count is $q$ and the result is listed **on this branch**. Take the label there as the new bit. No condition on the actual count or endpoint of the unused launch is required. Return the final bit. The two lists can use unrelated labels, including opposite labels for the same number. All data can change from stage to stage.

## Construction

Suppose the bit is represented by an offset $-i$ from a free anchor. Let $H$ be one plus the largest of the two launches and all listed endpoints. Apply the displacement wire of FOLD §1 to transform $0,-1$ into $0,D$, where

$$
              D=x_1+2^kH-x_0.
$$

Set the reference anchor to $x_0$ for now. At this point the physical input to the next block, up to a common $2^k V$ shift, is $x_i+i2^kH$. On the active branch the output is therefore

$$
                y+i3^q H+3^q V,
$$

where $y$ is the selected actual endpoint. The two *lists* of shifted candidate values are disjoint since all entries are below $H$. Pad to four distinct candidates if necessary. Subtract the first as reference, normalize the four offsets and apply the truth table specified by the four labels. The resulting offset is again minus the new bit.

The common $V$ is free because the preceding wire's anchor can be adjusted to every desired precision. Use the backward sum from FOLD §2 with the row $(k,q,x_0,y_{0,\mathrm{first}})$ for this step. Even if branch zero is inactive and that reference output would be false, this row is only a translation rule. Indeed subtracting that reference from the displayed expression gives exactly the selected offset plus $3^q V$ on every **promised path**. No step of the construction requires a valid trajectory on a fictitious branch. Pick a positive representative of the final launch at the full precision, as in FOLD §3.

All new displacements and candidate differences have bit lengths $O(1+k+\log H)$. Each stage's schedule, count and references are obtained solely from that stage's data. The initial bit uses the length-zero representation $1-i$ with anchor one. The linear bound and uniformity follow by summing lengths and using the same counters and arithmetic as in FOLD. A fixed extra gate can ensure a positive total length on empty input.

[adaptive.py](adaptive.py) constructs actual positive integers for both decision problems. There are 24 single-choice tests with intentionally invalid unused branches, followed by two sequences of six dependent choices. The latter check the common odd count and a prescribed 20-bit continuation as well. These are examples of the construction. The universal statement depends on the compression and displacement proofs.

## Limit

The incoming bit can come from one computation and determine which new computation runs. Only **one** such bit is retained between stages. Also both possible queries must be specified in advance. There is no reproduction here of the many simultaneous choices needed for successive general Rule 110 rows.
