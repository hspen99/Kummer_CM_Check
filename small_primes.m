// Local data for the final theorem at p=2,3,5,7. Here E_d: y^2=x^3-d^2x

for p in [3,5,7] do
	d0:=2;
	while IsSquare(GF(p)!d0) do
		d0+:=1;
	end while;

	// Unit classes: E_d(F_p)/E_d[2] is cyclic of order prime to p
	for d in [1,d0] do
		A:=AbelianGroup(EllipticCurve([GF(p)|0,0,0,-d^2,0]));
		inv:=Invariants(A);
		assert #inv eq 2 and inv[1] eq 2 and #A mod p ne 0;
		printf "p=%o d=%o: E_d(F_p) has invariants %o\n",p,d,inv;
	end for;

	// Ramified classes: checks the conditions of Pannekoek's Theorem 1.1
	for d in [p,d0*p] do
		E:=EllipticCurve([Rationals()|0,0,0,-d^2,0]);
		data:=LocalInformation(E,p);
		assert Valuation(Discriminant(E),p) eq data[2]; // minimal at p
		assert data[5] eq KodairaSymbol("I0*");
		a2:=0; a4:=-d^2; a6:=0;
		assert a2 mod p eq 0 and a4 mod p eq 0 and a6 mod p eq 0;
		assert not (p eq 3 and a2 mod 9 eq 6);
		assert not (p eq 5 and a4 mod 25 eq 10);
		assert not (p eq 7 and a6 mod 49 eq 14);
		printf "p=%o d=%o: type %o, Theorem 1.1 applies\n",p,d,data[5];
	end for;
end for;

// p=2: additive reduction with Tamagawa number dividing 4
for d in [1,3,5,7,2,6,10,14] do
	data:=LocalInformation(EllipticCurve([Rationals()|0,0,0,-d^2,0]),2);
	assert data[3] ge 2 and 4 mod data[4] eq 0;
	printf "p=2 d=%o: type %o, Tamagawa number %o\n",d,data[5],data[4];
end for;
