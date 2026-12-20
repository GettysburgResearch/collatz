# Logarithmic live memory for local affine Collatz circuits

**PROPOSED.** A limit on a particular route to P-hardness and an example attaining the order. The map is $T(2x)=x,\ T(2x+1)=3x+2$. [WIRE](WIRE.md) gives fan-out but spends time linear in the remaining precision at each write. Is exponential size just a bad choice of constants? In the local circuit model below, a live layer of $w$ independent nonlinear outputs requires $\exp(\Omega(w))$ physical steps for fixed arity and fan-out. The proof allows arbitrary changes of representation at each gate and initially allows the odd count to depend on the data.

## 1. Model and conclusion

A fixed schedule has $K\ge1$ shortcut steps divided into consecutive gates of positive lengths $k$. At a cut with $R$ steps left the current residue modulo $2^R$ is
$$
                A(x)+\sum_{j\ \mathrm{live}} d_j z_j .          \tag{1}
$$
Here $x$ denotes external input bits and $z_j$ are stored bits. The weights and base may change at each cut. The requirements are:

1. Gate identities hold on **the entire cube of live bits**, including unreachable combinations. Every live coefficient is nonzero modulo the remaining precision. Start with no stored bits. External input literals may be supplied through the base. For the proof take weights independent of the external assignment and bases affine in those literals. Locations, gate operations and lengths are fixed.
2. Each gate selects at most $b\ge1$ live bits. Its departure word and Boolean operation depend only on these ports and external data. Live bits keep their Boolean values until disposal. Each bit is selected at most $f$ times during its life and is disposed of only at a selection. A final read counts as a gate.
3. A gate creates at most one new stored bit. Its Boolean function must have a second mixed difference $+1$ or $-1$ on some two-coordinate face of the available bits and literals. NAND, AND and OR of two distinct coordinates, optionally negated, qualify. On a creation face vary these coordinates independently; all other values stay fixed. Mere reads need no new output.
4. Applying $T^k$ gives the prescribed next residue modulo $2^{R-k}$. High unused digits are unrestricted.
5. At each cut assume joint injectivity in the live values for fixed external data. Alternatively it is enough to require that at each selection, including disposal, toggling that port changes the departure word for some assignment of the other coordinates. This latter condition is called observable access below.

Let $\lambda=\log_2 3$ and $H_K=\sum_{i=1}^K1/i$. At **every** cut the width is bounded by
$$
 b\big(\lfloor\log_2 K\rfloor+4\big)+1
      +(\lambda+5)\lambda^f(b+1) H_K.                          \tag{2}
$$
More generally the proof charges each wire inversely to an exponential in the number of times it was selected so far. A fixed nonlinear circuit simulated in polynomial physical length with bounded fan-out in this model has a logarithmic live frontier. Such a circuit with external bits readable in logspace and a polynomial-size advice schedule can itself be evaluated in L/poly by storing the live values and reading the port numbers from advice. This statement concerns the simulated Boolean circuit. It makes no complexity separation assumption.

## 2. Odd counts become rigid at wide cuts

Put $R'=R-k$, $h=\lfloor\log_2 K\rfloor+2$. For an unselected live bit $j$, fixing other coordinates and toggling it cannot affect the current parities. The parity bijection therefore gives $2^k\mid d_j$, and
$$
                 d'_j\equiv3^q d_j/2^k\pmod{2^{R'}}            \tag{3}
$$
for each possible odd count $q$ in this gate. Here division of the residue by $2^k$ is well-defined at the reduced precision. If two counts differ then $v_2(3^{|q-\tilde q|}-1)\le h$. For odd difference the valuation is one, and for even difference it is two plus the valuation of that difference by repeated factoring. Consequently *every* unselected wire at the exit has order dividing $2^h$ in the additive residue group. In particular its low $\max(R'-h,0)$ bits vanish.

Each such bit must eventually be selected. Until first selection, the vanishing precision persists after subtracting the elapsed time by (3). A gate ending at or before $R'-h$ further steps cannot change its word as a function of that bit.

Under observable access, all the unselected wires must be selected in a gate intersecting the last $h$ steps. At most $b h$ wires can do this. Under joint injectivity the same wires already index distinct subset sums in a subgroup of size at most $2^h$, so there are at most $h$. Take $b\ge1$. The at most $b$ selected retained wires and one new wire show that a gate whose exit width exceeds $b(h+1)+1$ must have a common count $q$ for all assignments. Under observable access we can apply the same counting bound at either endpoint of the face.

## 3. A new nonlinear bit starts small

Fix a cut of width above the last threshold, and go backwards to the last cut of width at most the threshold. All intervening gates have common count (for fixed external data, and on each creation face). Charge the wires already present at that earlier cut to the first term of (2). Only later births require work.

For a gate with word $w$, write its real action on legal lifts as $Y\mapsto gY+c_w$, $g=3^q/2^k\le(3/2)^k$, $0\le c_w\le(3/2)^k-1$. The intercept estimate follows by dropping the halvings at even steps. Use arbitrary consistent integer lifts of the affine coefficients in (1) and an affine lift of the input on the creation face. Such lifts may be signed: adding $2^R$ preserves the output residue at remaining precision.

Take the second mixed difference on the creation face. The input part cancels. Every retained bit is an affine coordinate and its contribution cancels. The only term left on the output side is the new coefficient up to sign. Consequently it has a signed integer representative $D$ with
$$
                       |D|\le2(3/2)^k.                         \tag{4}
$$
The mixed difference of the intercepts is integral by the exact trajectory equations. This rules out preloading an arbitrary high-order shift through affine contributions of the two operands.

At any later gate through which the stored wire survives, take a first difference with respect to that wire, lifting its coefficient by the current representative $D$. Subtract the contribution of any new bit, using (4). All other live coordinates are unchanged. We get a representative $D'$ at the exit with
$$
                 |D'|\le (3/2)^k(|D|+3).
$$
This holds even on a reread. After elapsed time $e$ since the start of the birth gate we have $0<|D|\le 11(3/2)^e$, by summing the geometric series after division by $(3/2)^e$. Nonvanishing follows from the live coefficient requirement. If this wire now passes through $D_0$ steps of gates that do not select it, all departure bits through those steps are independent of it, hence $2^{D_0}\mid D$. This proves
$$
                   D_0\le5+(\lambda-1)e.                       \tag{5}
$$
The clock is measured from the original birth, even if a gate has since reread the wire.

## 4. Charging a frontier to physical time

For a wire still live at the chosen cut, list its birth gate and its selected gates up to that cut. There are at most $f+1$ entries, of lengths $k_i$. If $e$ steps have elapsed just before one such gate, the time through that gate and the following unselected interval is at most $\lambda(e+k_i)+5$ by (5). Induction bounds its age $L$ at the cut by
$$
             L\le(\lambda+5)\lambda^f\sum_i k_i.
$$
Give a physical step at integer distance $d$ before the cut weight $1/d$, counting the last step with $d=1$. Every step of the listed gates weighs at least $1/L$. Hence each wire receives weight at least $1/((\lambda+5)\lambda^f)$ while any step is charged at most $b+1$ times. Summing proves (2).

In particular, a planned layer of $w$ unrelated two-input AND gates with all $w$ outputs needed later cannot be implemented as such a layer in subexponential time in this interface, even though the *Boolean function* of the layer is easy. A different compiler could bypass the layer entirely. No lower bound here rules out arbitrary prediction encodings.

## 5. Matching order

The two-point writer achieves $w$ live independent bits in $2^{O(w)}$ physical time. Plan $w$ independent ANDs on disjoint external pairs followed by $w$ seven-step reads, one per output. Each read is the pair $74+2b$ with $b=0,1$. Direct iteration gives endpoint 17 with three odd departures in both cases. The two words differ. The row lift sends an additional $2^7 H$ to $3^3 H$. Solving the reads backwards specifies an affine entrance in the $w$ outputs. The coefficients have distinct binary valuations $7j+1$ for $0\le j<w$ in read order. This makes the residue jointly injective.

Eliminate the ANDs backwards as in [WIRE §5](WIRE.md). Each uses its fixed 13 letters and a writer with a fixed target coefficient. All earlier live bits are spectators, shifted to the high part of the gate input, and emerge unchanged in the next representation. Their valuations increase by the gate length when going backwards, so joint injectivity persists. All gate identities hold on the full cube. The precision recurrence $h\mapsto19h+O(1)$ gives the claimed cost. The read phase exposes the computed bits in the trajectory. It is not a claim that a selected final parity is hard.

**Implication for further work.** The important distinction is between live, individually accessible outputs and a single encoded value carrying many inputs at once. Approaches with nonlinear configurations, repeated observation of a growing set of coordinates, or identities only on a correlated set of configurations are outside this theorem.

**Finite check.** [frontier.py](frontier.py) constructs this layer with two ANDs and checks every assignment at every gate entrance, including treating the first stored output as a free input to the second gate. All 16 positive launches of 21,475 bits give the two correct reads in 21,474 steps. All four output pairs occur. The general proof uses the covering in WIRE §3, not an extrapolation from this example.
