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

## Extension to three adaptive states

**PROPOSED, theoretical.** There is also a three-state version, this time using the full [THREE](THREE.md) result. At each date supply three launches, one nonempty list per state, at most four entries **total**, with each entry labeled by the next state in $\{0,1,2\}$. The active promise is unchanged. Return any specified Boolean function of the final state. The same linear length bound and logspace reduction hold.

Carry the state at the three offsets $P_3=(0,-3,-9)$. Define $H$ as before and choose the least $h$ with $2^h>3^{q+1}H$. Apply THREE with precision $k+h$ to send the three offsets to

$$
                       x_i+2^k iH \pmod {2^{k+h}}.
$$

One must account for the unknown higher bits before compressing. Fix a particular positive selector anchor $A$, for example the prescribed residue plus twice its modulus. Write its three **exact** endpoints as

$$
                 W_i=x_i+2^k(iH+2^h u_i).
$$

These integers have bit length linear in the stage size and are available in logspace. Indeed THREE constructs the three words explicitly with indexed access to their constants. If the selector's totals are $K,S$, use $W_i=(3^S(A+p_i)+C_i)/2^K$ with $p_i=P_3[i]$. This computation uses only selector words, with no simulation of the three supplied queries.

Use as prospective labels the exact integers

$$
                        y+3^q(iH+2^h u_i).
$$

They are distinct because their residues modulo $2^h$ are the distinct positive integers $y+3^q iH$ in that range. Changing the selector launch by $2^{K+k}V$ adds exactly $3^{S+q}V$ to every active result. Thus the entire selector followed by its chosen query is one row of clock $K+k$, count $S+q$, input reference $A$ and output reference the first prospective label. Its three possible starting offsets are precisely $P_3$. This supplies the common translation needed for the rest of the program.

With four prospective labels, merge a pair carrying the same next state by JOIN §3. With three, start directly at the following step. If two remaining labels have the same next state, add a distinct fictitious fourth offset, merge that equal-state pair and retain the fictitious point as a spare. Repeat on real labels until all remaining real labels have distinct states. Each such merge reduces the number of real labels by one. Normalize the three points to $P_3$ in state order, filling unused slots with spares. Every added normalization or merger has linear length and there are only constantly many per date. Initialization uses the offset for the supplied state directly, and the last three-way Boolean readout is in FOLD §2.

This extension uses the finite covering certificate and its constructive proof. The Python adaptive replay covers only two states. In particular a date with three nonempty lists and four total entries allows only one state to have two possibilities. Scaling the number of states or choices remains open.
