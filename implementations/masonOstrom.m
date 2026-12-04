load "library/bruck-bose.m";

masonOstromImplementation:=function(label);
	if label notin {"7","11-1","11-1,1","11-1,2","11-1,3"} then print "label is invalid"; return 0; end if;
	
	if label eq "7" then p:=7; else p:=11; end if;
	K:=GF(p);
	V:=VectorSpace(K,4);
	J:=IdentityMatrix(K,2);
	Z:=ZeroMatrix(K,2,2);
	Q0:=SmallGroup(8,4); /*Quaternions*/
	I:=IrreducibleModules(Q0,K);
	R:=Rep({N:N in I|Dimension(N) eq 2});
	A:=ActionGenerators(R);
	assert #{x:x in A|x^2 eq -J} eq 2;
	M:=[x:x in A|x^2 eq -J];
	Append(~M,M[1]*M[2]);
	
	W:=VectorSpace(K,2);
		
	S0:={sub<V|{V![0,0,1,0],V![0,0,0,1]}>,sub<V|{V![1,0,0,0],V![0,1,0,0]}>,
		 sub<V|{V![1,0,1,0],V![0,1,0,1]}>,sub<V|{V![1,0,-1,0],V![0,1,0,-1]}>};
	for i in {1..3} do
		Include(~S0,sub<V|{V!(ElementToSequence(w) cat ElementToSequence(w*M[i])):w in Basis(W)}>);
		Include(~S0,sub<V|{V!(ElementToSequence(w) cat ElementToSequence(-w*M[i])):w in Basis(W)}>);
	end for;
	
	Q:=MatrixGroup<4,K|[BlockMatrix(2,2,[J,Z,Z,-J]),BlockMatrix(2,2,[-J,Z,Z,J]),
					    BlockMatrix(2,2,[Z,J,J,Z]),BlockMatrix(2,2,[Z,-J,-J,Z])] cat
					   [BlockMatrix(2,2,[Z,M[i],-M[i],Z]):i in {1..3}] cat
					   [BlockMatrix(2,2,[Z,-M[i],M[i],Z]):i in {1..3}]>;
	U:=MatrixGroup<4,K|{BlockMatrix(2,2,[M[1],Z,Z,M[2]]),BlockMatrix(2,2,[M[2],Z,Z,M[3]])}>;
	sigma:=(K!2)^(-1)*BlockMatrix(2,2,[M[3]-J,-M[3]-J,M[1]+M[2],M[2]-M[1]]);
	G:=MatrixGroup<4,K|Q,U,sigma>;
	Finv:={sub<V|V![1,0,a,0],V![0,1,0,a]>:a in K} diff S0;
	
	if label eq "7" then
		S1:={sub<V|{x*g:x in Basis(f)}>:f in Finv,g in G};
		sp:=S0 join S1;
	else
		SG:=Subgroups(G:OrderEqual:=120);
		assert #SG eq 1;
		S:=SG[1]`subgroup;
		SG:=GModule(S);
		S2base:=[x:x in Submodules(SG)|Dimension(x) eq 2];
		assert #S2base eq 2;
		S2:={sub<V|{(V!ElementToSequence(phi(x)))*g where phi:=Morphism(s,SG):x in Basis(s)}>:s in S2base,g in G};
		C:=(K!2)^(-1)*(M[1]+M[2]+M[3]-J);
		assert Order(C) eq 3;
		assert C^(-1)*M[1]*C eq M[2];
		assert C^(-1)*M[2]*C eq M[3];
		
		case label:
			when "11-1":
				S1:={sub<V|{x*g:x in Basis(f)}>:f in Finv,g in G};
			when "11-1,1":
				base:=sub<V|{V!(ElementToSequence(w) cat ElementToSequence(w*C)):w in Basis(W)}>;
				S1:={sub<V|{x*g:x in Basis(base)}>:g in G};
			when "11-1,2":
				aCand:={a:a in K|a notin {K!0,1,-1} and sub<V|{V!(ElementToSequence(w) cat ElementToSequence(a*w*C)):w in Basis(W)}> notin S2};
				assert #aCand eq 4;
				a:=Rep(aCand);
				base:=sub<V|{V!(ElementToSequence(w) cat ElementToSequence(a*w*C)):w in Basis(W)}>;
				S1:={sub<V|{x*g:x in Basis(base)}>:g in G};
			when "11-1,3":
				T:=4*C+2*J;
				assert Order(T) eq 4;
				assert T*C eq C*T;
				base:=sub<V|{V!(ElementToSequence(w) cat ElementToSequence(w*T)):w in Basis(W)}>;
				S1:={sub<V|{x*g:x in Basis(base)}>:g in G};
		end case;
		sp:=S0 join S1 join S2;
	end if;
	Pi:=buildTranslationPlane(sp);
	return Pi;
end function;