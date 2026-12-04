load "library/bruck-bose.m";

bruenChainsImplementation:=function(label);
	tabs:=AssociativeArray();
	tabs["Bruen-chain-1"]:=[[2,2,4,1,6,6,1,0,1,2,1,0,5,5,6,2,1,0,1,0]];
	tabs["Korchmaros-chain-1"]:=[[6,5,1,0,0,3,6,2,0,6,1,0,1,0,1,0,0,2,6,2]];
	tabs["BEW-BBdouble-1"]:=[[2,2,4,1,6,6,1,0,1,2,1,0,5,5,6,2,1,0,1,0],[6,6,1,0,6,4,1,0,5,4,4,1,2,1,6,2,1,0,1,0]];
	tabs["WD-BBsingle-1"]:=[[2,2,4,1,6,6,1,0,1,2,1,0,5,5,6,2,1,0,1,0],[2,6,1,0,4,1,6,2,6,6,1,0,5,0,4,1,4,5,1,0]];
	tabs["WD-BBdouble-1"]:=[[2,2,4,1,6,6,1,0,1,2,1,0,5,5,6,2,1,0,1,0],[0,0,6,2,6,6,1,0,6,1,6,2,6,4,6,2,5,5,6,2]];
	tabs["WD-BBdouble-2"]:=[[3,0,4,1,6,5,1,0,2,4,1,0,4,0,1,0,4,3,6,2],[3,0,4,1,3,3,6,2,3,5,1,0,2,1,6,2,4,3,6,2]];
	tabs["WD-BKsingle-1"]:=[[3,6,4,1,0,3,6,2,6,1,6,2,1,0,1,0,3,0,6,2],[3,2,4,1,6,1,6,2,1,4,4,1,2,3,6,2,5,5,6,2]];
	tabs["WD-BKsingle-2"]:=[[2,2,4,1,6,6,1,0,1,2,1,0,5,5,6,2,1,0,1,0],[5,5,4,1,2,4,1,0,2,2,4,1,2,0,1,0,6,6,4,1]];
	tabs["WD-BKdouble-1"]:=[[2,2,4,1,6,6,1,0,1,2,1,0,5,5,6,2,1,0,1,0],[4,1,4,1,3,5,4,1,5,3,1,0,1,0,1,0,2,2,4,1]];
	tabs["WD-KKsingle-1"]:=[[6,5,1,0,0,3,6,2,0,6,1,0,1,0,1,0,0,2,6,2],[0,0,1,0,6,6,1,0,0,3,6,2,0,4,6,2,1,1,1,0]];
	tabs["WD-KKsingle-2"]:=[[4,1,4,1,3,5,4,1,5,3,1,0,1,0,1,0,2,2,4,1],[1,3,4,1,0,3,1,0,4,1,1,0,3,1,4,1,2,2,4,1]];
	tabs["WD-KKdouble-1"]:=[[4,1,4,1,3,5,4,1,5,3,1,0,1,0,1,0,2,2,4,1],[2,2,4,1,2,1,4,1,2,0,4,1,3,2,1,0,1,0,1,0]];
	tabs["BEW-BKKcross-1"]:=[[5,2,4,1,2,1,1,0,5,3,6,2,1,0,1,0,5,1,1,0],[0,1,6,2,5,4,1,0,3,4,6,2,5,6,1,0,5,1,1,0],[1,2,1,0,6,0,6,2,3,4,6,2,1,0,1,0,1,4,1,0]];
	
	if IsDefined(tabs,label) eq false then print "Invalid label"; return 0; end if;
	
	q:=7;
	K<w>:=GF(q^2);
	M,chi:=VectorSpace(K,PrimeField(K));
	C:=[];
	for i in {1..#tabs[label]} do
		N:={};
		seq:=Partition(tabs[label][i],2*Dimension(M));
		for j in {1..#seq} do
			S:=Partition(seq[j],Dimension(M));
			Include(~N,<(M!S[1])@@chi,(M!S[2])@@chi>);
		end for;
		Append(~C,N);
	end for;
	N:={};
	for c in C do
		N:=N sdiff c;
	end for;
	
	phi:=buildFieldStructures(q,2);
	nsp:=buildConnectedNestSpread(phi,SetToSequence(N));
	if Type(nsp) eq RngIntElt then return 0;
	else return buildTranslationPlane(nsp);
	end if;
end function;
