Magma code (written by GPT-6) for the proof of Theorem 1.4 = 8.11 in *On the p-adic density of rational points on split Kummer surfaces*, by Alexandros Konstantinou, Giorgio Navone and Harry Spencer.

[bounds.m](bounds.m): enumerates the remaining primes below 10^10. There are 2,743 candidates below 10^7 and 7,150 above.

[generation.m](generation.m): checks generation for both unramified classes at each candidate. The search uses t <= 25 and leaves (p,d) = (17,1), (37,2), (41,1). It then verifies that the twist D = 154 handles these cases.

[small_primes.m](small_primes.m): checks for p = 2, 3, 5, 7 that, for each class d, E_d(Q_p)/E_d[2] is procyclic.

[run.m](run.m): runs all three computations.
