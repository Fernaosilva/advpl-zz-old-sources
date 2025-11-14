User Function CACA1INI()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Programa  ³ INICIALIZADOR CODIGO CLIENTE             ³ Data ³ 20.03.01 ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

dbselectArea("SA1")
dbsetOrder(1)
_wcodI:=space(6)
_watual:=strzero(val(_wcodI)+1,6)

dbgotop()
while !eof() .and. subs(sa1->a1_cod,1,1)#"A"
	_wcodI:=sa1->a1_cod
	if  _watual<_wcodI  // se quebrou a sequencia
		_wcodI:=strzero(val(_watual)-1,6)
		exit
	endif
	dbskip()
	_watual:=strzero(val(_wcodI)+1,6)
enddo
_wcodI:=strzero(val(_wcodI)+1,6)

Return(_wcodI)