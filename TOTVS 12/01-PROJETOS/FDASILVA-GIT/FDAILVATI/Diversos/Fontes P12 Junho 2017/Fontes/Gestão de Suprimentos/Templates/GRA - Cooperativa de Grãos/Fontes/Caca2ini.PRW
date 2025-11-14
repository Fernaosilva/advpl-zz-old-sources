User Function CACA2INI()
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Programa  ³ INICIALIZADOR CODIGO FORNECEDOR          ³ Data ³ 20.03.01 ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

dbselectArea("SA2")
dbsetOrder(1)
_wcodI2:=space(6)
_watual2:=strzero(val(_wcodI2)+1,6)
dbgotop()
while !eof() .and. subs(sa2->a2_cod,1,1)#"A"
	_wcodI2:=sa2->a2_cod
	if  _watual2<_wcodI2  // se quebrou a sequencia
		_wcodI2:=strzero(val(_watual2)-1,6)
		exit
	endif
	dbskip()
	_watual2:=strzero(val(_wcodI2)+1,6)
enddo
_wcodI2:=strzero(val(_wcodI2)+1,6)

Return(_wcodI2)