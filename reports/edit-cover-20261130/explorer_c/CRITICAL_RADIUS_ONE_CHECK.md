# Central-clock radius-one replay

The dedicated exact finite solver determines whether any positive source at any depth has a zero- or one-edit word ending at 1. Starting at 1, it lifts each unchanged terminal letter as long as possible. At every cut it tries each possible single edit, then tests the native prefix by its ternary grade congruence. These exhaust all one-edit alignments. The prefix congruence is sufficient for integer positivity by the signed-map argument in the sparse-syndrome note. The solver does not use the first arrival of the native seed when deciding its edit flag.

We checked it against the independent sparse-syndrome implementation on 3,840 small instances. The samples below use the Python random generator with seed 20261130, sampling with replacement in the octave `[2^b,2^(b+1))`. The date is `floor(log X/ν + a sqrt(log X))` for the displayed unstandardized shift `a`. Three dates use each of 1,024 common seed samples per octave. No sampled radius-one certificate exceeded the native finite deadline. These finite counts establish neither its asymptotic frequency nor the value of the infinite standard-basin density.

```
3840 small exact decisions matched the sparse syndrome
binary exponent   shift   samples   native by N+1   radius-one   excess
             12      -8      1024             255          255        0
             12       0      1024             555          555        0
             12       8      1024             746          746        0
             24      -8      1024             226          226        0
             24       0      1024             527          527        0
             24       8      1024             820          820        0
             48      -8      1024             230          230        0
             48       0      1024             554          554        0
             48       8      1024             839          839        0
             96      -8      1024             222          222        0
             96       0      1024             510          510        0
             96       8      1024             793          793        0
            192      -8      1024             234          234        0
            192       0      1024             544          544        0
            192       8      1024             829          829        0
            384      -8      1024             240          240        0
            384       0      1024             526          526        0
            384       8      1024             816          816        0
```
