// Local data for the final theorem at p=2,3,5,7

// Groups of points for the two unit squareclasses at the small odd primes
for p in [3,5,7] do
	F:=GF(p);
	d0:=2;
	while IsSquare(F!d0) do
		d0+:=1;
	end while;
	for d in [1,d0] do
		E:=EllipticCurve([F|0,0,0,-d^2,0]);
		A,mp:=AbelianGroup(E);
		expected:=p eq 3 select [2,2] else
			p eq 5 select (d eq 1 select [2,4] else [2,2]) else [2,4];
		assert Invariants(A) eq expected;
		printf "Unit case p=%o d=%o group=%o\n",p,d,Invariants(A);
	end for;
end for;

// Discriminant valuations and Tamagawa numbers for the remaining twists
for p in [2,3,5,7] do
	F:=GF(p);
	d0:=2;
	if p ne 2 then
		while IsSquare(F!d0) do
			d0+:=1;
		end while;
	end if;
	ds:=p eq 2 select [1,3,5,7,2,6,10,14] else [p,d0*p];
	for d in ds do
		E:=EllipticCurve([Rationals()|0,0,0,-d^2,0]);
		data:=LocalInformation(E,p);
		if p eq 2 then
			assert data[2] eq (IsOdd(d) select 6 else 12);
			assert data[4] eq (IsOdd(d) select 2 else 4);
		else
			assert data[2] eq 6 and data[4] eq 4;
		end if;
		printf "Local data p=%o d=%o: %o\n",p,d,data;
	end for;
end for;
