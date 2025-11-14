#include "rwmake.ch"        
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KEXF940  ³ Autor ³ Kelly Christine       ³ Data ³ 25/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de Entrada executado no Final  da  Inclusao  de  uma ³±±
±±³          ³ Nota Fiscal de Saida (LOJA920 - Saida de Materiais).       ³±±
±±³          ³ Este Ponto vai transmitir o Numero da Nota Fiscal Ativa pa-³±±
±±³          ³ ra o RdMake KEXA090 (Transf. Auto Export.).                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF940(cNumNota)

Local cNumNota := CriaVar("F2_DOC")		//Space(6)
Local cSer     := CriaVar("F2_SERIE")		//Space(3)
Local _aNfs    := {}
Local _nI

cSer     := cSerie     //Serie da Nota Fiscal

_aNfs := MontaNotas(cNumNota,cSer)

For _nI := 1 to Len(_aNfs)

	cNumNota := _aNfs[_nI,1]	// Numero da NFS Atual
	cSer     := _aNfs[_nI,2]  //Serie da Nota Fiscal

	KEXA090(cNumNota,cSer,"KEXF940")

Next _nI

Return        
/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MontaNotas³ Autor ³ Ronaldo Ricardo       ³ Data ³ 10.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta matriz com as notas que devem ser exportadas.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaNotas(_cNota,_cSerie)

Local aArea		:= GetArea()
Local aAreaSF2 := SF2->(GetArea())
Local _aRet     := {}
Local _cNextDoc:= _cNota
Local _cCliNf  := SF2->F2_CLIENTE
Local _cLojNf  := SF2->F2_LOJA

If Upper(Alltrim(SF2->F2_ESPECIE)) == "TRANS"   // so gera nota txt para especie (tipo de nota) TRANS
	AADD(_aRet,{_cNota,_cSerie})
Endif	

DbSelectArea("SF2")
DbSetOrder(1)
DbSkip(-1)
While !Eof() .And. !Bof() .And. SF2->F2_FILIAL == xFilial("SF2") .And. SF2->F2_SERIE == _cSerie .And. ;
		SF2->F2_CLIENTE == _cCliNf .And. SF2->F2_LOJA == _cLojNf

	//Verifica se o F2_NEXTDOC esta preenchido com o conteudo da proxima nota	
	If !Empty(SF2->F2_NEXTDOC) .And. SF2->F2_NEXTDOC == _cNextDoc
		If Upper(Alltrim(SF2->F2_ESPECIE)) == "TRANS"	
			AADD(_aRet,{SF2->F2_DOC,SF2->F2_SERIE})			
		Endif	
	Else	
		Exit	
	EndIf

	_cNextDoc := SF2->F2_DOC
		
	DbSelectArea("SF2")
	DbSkip(-1)
End

RestArea(aAreaSF2)
RestArea(aArea)

Return(_aRet)