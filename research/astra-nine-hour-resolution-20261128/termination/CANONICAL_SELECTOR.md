# A stateful canonical-string certificate for the entire conjecture

**Retired after a dimension-free scope reduction.** The inequalities below
are a sufficient finite certificate for all positive ordinary starts, but
the particular natural-matrix architectures searched here cannot satisfy
them. The [scalarization argument](../analysis/RATIONAL_SELECTOR_SCALARIZATION.md)
reduces even the one-residue selectors, and the append-certified logarithmic
variant, to Nashida's external natural-automaton impossibility theorem.
Its pinned Lean statement was inspected; its reported build was not replayed
locally. No model was obtained. The retirement rests on that theorem and
the written reductions, not on timeouts or bounded UNSAT responses.

## Why this search is different from counting verified residue classes

The Yolcu–Aaronson–Heule system writes an ordinary positive integer as
`c w d`, where the initial `c` represents its leading binary one, `a,b` are
binary digits zero and one, and `e,f,g` are ternary digits zero, one and two.
The administrative carries preserve the represented integer:

```
ae -> ea    af -> eb    ag -> fa
be -> fb    bf -> ga    bg -> gb
ce -> cb    cf -> caa   cg -> cab
```

The two right-boundary rules are `ad -> d` and `bd -> gd`. Starting with a
nonterminal pure binary word, one such rule followed by carry normalization
implements one shortcut Collatz step. The word `cd` represents one and has
no rule. This direct numerical interpretation suffices for the consumer
below; the published equivalence to unrestricted string termination is a
separate external theorem.

The repository's earlier termination-frontier packet identified an
uneliminated multi-state intermediate selector mechanism. It exhibited the
following three-state digit action, which is precisely the action of the
mixed-radix digits on the represented integer modulo three:

| Digit | Images of states 0,1,2 |
|---|---|
| a | 0,2,1 |
| b | 1,0,2 |
| e | 0,0,0 |
| f | 1,1,1 |
| g | 2,2,2 |

The action and the open stateful direction are credited to that packet,
`4810a0771da61a1cb609ef8707dfcf7f0f6e666f`,
`research/termination-frontier/README.md`. Its unimported legacy no-go
arguments are not assumed as proof dependencies here.

## Exact sufficient inequalities

Let P_s be the three-by-three row-action matrices in the table. Seek natural
matrices

\[
 M_s=\begin{pmatrix}P_s&X_s\\0&Q_s\end{pmatrix}
 \qquad(s\in\{a,b,e,f,g\}),
\]

where the intermediate blocks Q_s have an arbitrary common finite dimension.
The X_s and Q_s are nonnegative integer matrices. Put

\[
 C=(0,1,0,0,\ldots,0),\qquad
 D=(1,1,1,v_1,\ldots,v_m)^T,
\]

with a nonnegative integer terminal vector v. All comparisons below are
coordinatewise. First require the six carry comparisons

\[
 M_l\ge M_r
 \quad (l,r)\in\{(ae,ea),(af,eb),(ag,fa),
                 (be,fb),(bf,ga),(bg,gb)\}.
\]

Require the three left-boundary comparisons

\[
 CM_e\ge CM_b,\qquad CM_f\ge CM_aM_a,\qquad
 CM_g\ge CM_aM_b,
\]

and the two right-boundary comparisons

\[
 M_aD-D\ge0,\qquad (M_b-M_g)D\ge0.                 \tag{1}
\]

Finally require that **all three first coordinates** of either one of the
two vectors in (1) are at least one. The same boundary, even or odd, must be
chosen for all three states. Other coordinates of that difference need only
be nonnegative.

### Theorem: a solution proves Collatz

For a canonical or mixed word define the integer

\[
                     V(cwd)=CM_wD.
\]

It is finite and nonnegative. Every carry or left-boundary rewrite weakly
decreases V, by the corresponding coordinatewise inequality and
nonnegativity of the surrounding row and column vectors. Both right-boundary
rewrites weakly decrease it by (1).

For every prefix w, the first three coordinates of CM_w form a single unit
row. This follows inductively from the block triangular form: the core
cannot receive mass back from an intermediate state, and each P_s is the
row matrix of a total deterministic map. Thus at any occurrence of the
chosen strict right-boundary rule, multiplying its difference by CM_w
gives a decrease of at least one. This does not require each digit matrix
to preserve a distinguished first coordinate; the persistent core changes
state exactly with the ordinary mixed-radix value.

Normalize the carries after each ordinary shortcut step. This takes finitely
many moves: an internal carry moves a ternary symbol past one binary symbol,
and a left-boundary move removes a ternary symbol. Hence an infinite
nonterminal positive Collatz orbit would induce infinitely many right-boundary
steps, with the same finite integer V never increasing.

Both types of shortcut step must occur infinitely often. An eventual all-even
tail would make its initial positive integer divisible by every power of two.
An eventual all-odd tail would satisfy

\[
 T^k(n)+1=3^k(n+1)/2^k,
\]

and would make n+1 divisible by every power of two. Both are impossible.
Consequently the chosen strict boundary occurs infinitely often, contradicting
well-foundedness of the nonnegative integers. Every positive orbit therefore
reaches the terminal word `cd`, or ordinary integer one. This also excludes
any nonstandard positive cycle.

This is a conditional certificate theorem. It supplies no matrices.

## Search and independent checking

`search_selector.py` uses the published natural-matrix SAT encoder, with
the persistent core and boundary row/column fixed exactly. Intermediate
states interact freely through the Q_s. No global distinguished-coordinate
monotonicity condition is imposed, because the preceding canonical-string
argument establishes the required strict visibility directly.

Every SAT assignment is first checked against every emitted CNF clause. The
candidate digit matrices are then passed to `check_selector.py`, which does
not import the encoder and recomputes every displayed inequality with
arbitrary-precision Python integers. The coordinator and the analytic agent independently reconstructed the
consumer above. No candidate has been accepted, so no resolution is inferred.

The companion `search_full_termination.py` separately searches the entire
eleven-rule system using ordinary natural interpretations and reversed
dependency-pair arctic interpretations. Its independently recomposed stages
are checked by `check_interpretation.py`. Removing some dependency pairs
alone is not a full proof. A successful replay of a published proper
subsystem is only a checker control.

The upstream encoder is pinned to
`emreyolcu/rewriting-collatz@8a4dfda60f97a6d33ff0a24fdfa7a172d4bec340`.
CaDiCaL was built locally from
`arminbiere/cadical@e4d9bd93af444c6575a908a24da2c4130cb2a1c7`.
A later replay uses stable CaDiCaL 2.1.3 at
`f13d74439a5b5c963ac5b02d05ce93a8098018b8`. The earlier development
build emitted an incomplete SAT witness at one arctic stage; independent CNF
checking rejected that witness. The accepted earlier stages were independently
rechecked before the stable replay continued.

Each search receipt records the actual binary hash, parameters, CNF hash,
status and every accepted algebraic stage. Fresh runs set `PYTHONHASHSEED=0`
and record it. Early runs did not record the randomized Python hash seed;
their accepted matrices remain directly checkable, but exact CNF regeneration
is not asserted from those receipts alone. No locally compiled Lean result
is claimed. The [final search scope and statuses](SEARCH_RETIREMENT.md)
supersede the active-search language in the historical sixth checkpoint.

Primary source: [Yolcu, Aaronson and Heule, *An Automated Approach to the
Collatz Conjecture*, v3](https://arxiv.org/abs/2105.14697v3), and its
[published source repository](https://github.com/emreyolcu/rewriting-collatz).
The upstream code is not vendored in this packet.

Large regenerable CNFs are written to shared memory and deleted after a run.
Their exact hashes and reconstruction inputs are retained. Early arctic
runs hit the shared disk's space limit before a later stage; those interrupted
receipts are labelled as such and were rerun with this storage correction.
No other workspace's data was removed.
