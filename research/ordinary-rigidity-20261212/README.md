# Ordinary Collatz trajectories and their arithmetic

**Open.** The target is convergence to 1 from every positive integer for the shortcut map that halves even inputs and sends odd x to (3x+1)/2. A nontrivial positive cycle and an escaping trajectory both have to be excluded.

[Deforming a cycle equation](jets/README.md) gives a proposed exact formula for all Taylor denominators of a fixed word with coprime clocks, and a Lean check of the coefficient arithmetic. A word giving an integer cycle only needs to pass the order-zero test. The higher orders measure additional restrictions that need their own justification.

The starting branch is main at `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. [PR229](https://github.com/GettysburgResearch/collatz/tree/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211) is a separate exploratory source. Each argument states its own dependencies.
