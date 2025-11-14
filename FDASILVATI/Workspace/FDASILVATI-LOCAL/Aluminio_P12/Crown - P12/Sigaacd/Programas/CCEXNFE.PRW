#include "apvt100.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CCEXNFE   ³AUTOR: ³Felipe                 ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO:³ Exclusao de Nota de Entrada via coletor, bem como eliminar ³±±
±±³          ³ todas as etiquetas envolvidas com a mesma                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³15/03/07³Mensagem em inconsistencia de exclusao        ³±±
±±³Anderson       ³10/06/08³Cabecalhos e identacao                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function CCEXNFE()

Local lBranco := .t.
Local bKey09
Local bKey01
Local bKey24
Local nX := 0
Local lSai:= .f.
Local aCab  :={}
Local aItens:={}
Local aReq  :={}
Private cEtiqProd := Space(48)
Private cNota   := Space(09)
Private cSerie  := Space(03)
Private cFornec := Space(06)
Private cLoja   := Space(02)
Private aEtiqueta   := {}
Private cCondSF1 := "03 "   // variavel utilizada na consulta Sxb 'CBW'
Private lMsErroAuto := .f.
Private lMsHelpAuto := .t.

bkey09 := VTSetKey(09,{|| Informa()})
bkey01 := VTSetKey(01,{|| Ajuda()})

While .T.
	aReq  :={}
	VTClear()
	@ 0,00 VTSay "Exclusao de N.F.E."
	@ 1,00 VTSAY  'Nota  ' VTGet cNota   pict '@!' Valid VldNota(cNota) F3 'CBW'             when (Empty(cNota).or. VtLastkey()==5)
	@ 2,00 VTSAY  'Serie ' VTGet cSerie  pict '@!' Valid Empty(cSerie) .or. VldNota(cNota+cSerie)               when ((Empty(cSerie) .and. lBranco) .or. VtLastkey()==5)
	@ 3,00 VTSAY  'Forn. ' VTGet cFornec pict '@!' Valid VldNota(cNota+cSerie+cFornec) F3 'FOR'  when (Empty(cFornec) .or. VtLastkey()==5)
	@ 4,00 VTSAY  'Loja  ' VTGet cLoja   pict '@!' Valid (lBranco := .f.,VldNota(cNota+cSerie+cFornec+cLoja)) when (Empty(cLoja) .or. VtLastkey()==5 )
	VTRead
	
	If VtLastKey() == 27
		Exit
	EndIf
	
	CB0->(DbSetOrder(6))
	CB0->(DbSeek(xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	While CB0->(! Eof() .and. xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA ==;
		CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO)
		If ! Empty(CB0->CB0_CC)
			CB0->(aadd(aReq,{CB0_CODETI,CB0_CODPRO,CB0_QTDE}))
		EndIf
		CB0->(aadd(aEtiqueta,{CB0_CODETI,CB0_CODPRO,CB0_QTDE,""}))
		CB0->(DbSkip())
	Enddo
	
	If ! Empty(aReq)
		VTAlert("Existem requisicoes para esta Nota de Entrada","Aviso",.T.,5000)
		VtClear()
		VtSay(0,0,"Requisicoes:")
		VTaBrowse(1,0,7,19,{"Etiqueta","Produto","Quantidade"},aReq,{10,16,10})
		Exit
	EndIf
	If Empty(aEtiqueta)
		VTAlert("Nao existem etiquetas associadas a esta Nota Fiscal de Entrada","Aviso",.T.,5000)
		Exit
	EndIf
	
	For nX:=1 to len(aEtiqueta)
		VtClear()
		cEtiqProd := Space(48)
		@ 0,00 VTSay "Exclusao de N.F.E."
		@ 1,00 VTSay 'Nota    :'+cNota+"-"+cSerie
		@ 2,00 VTSay 'Forn.   :'+cFornec+"-"+cLoja
		@ 3,00 VTSay 'Produto :'+aEtiqueta[nX,2]
		@ 4,00 VTSay 'Etiqueta:'+aEtiqueta[nX,1]
		@ 6,00 VTGet cEtiqProd pict "@!" Valid !Empty(cEtiqProd)
		VTRead
		If VTLastkey() == 27
			lSai := .t.
			Exit
		EndIf
		If cEtiqProd <> aEtiqueta[nX,1]
			VTAlert("Etiqueta Invalida","Aviso",.T.,4000,3)
			nX--
			Loop
		EndIf
		aEtiqueta[nX,4]:="OK"
	Next
	
	If lSai
		cNota   := Space(09)
		cSerie  := Space(03)
		cFornec := Space(06)
		cLoja   := Space(02)
		lBranco := .t.
		lSai := .f.
		Loop
	EndIf
	
	If ! VTYesNo("Confirma a Exclusao da Nota Fiscal de Entrada?","ATENCAO",.T.)
		Loop
	EndIf
	
	lMsErroAuto := .f.
	lMsHelpAuto := .t.
	aCab  :={}
	aItens:={}
	//Begin Transaction
	
	aCab := {{"F1_TIPO"		,'N'				,NIL},;
	{"F1_FORMUL"	,'N'		  		,NIL},;
	{"F1_DOC"		,cNota 			,NIL},;
	{"F1_SERIE"		,cSerie			,NIL},;
	{"F1_FORNECE"	,cFornec   		,NIL},;
	{"F1_LOJA"	   ,cLoja     		,NIL}}
	SD1->(dbsetOrder(1))
	SD1->(dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)	)
	aItens :={{	{"D1_COD"	,SD1->D1_COD		,NIL},;
	{"D1_PEDIDO",SD1->D1_PEDIDO	,NIL},;
	{"D1_ITEMPC",SD1->D1_ITEMPC	,NIL},;
	{"D1_LOCAL"	,SD1->D1_LOCAL		,NIL},;
	{"D1_UM"		,SD1->D1_UM     	,NIL},;
	{"D1_QUANT"	,SD1->D1_QUANT 	,NIL},;
	{"D1_VUNIT"	,SD1->D1_VUNIT 	,NIL},;
	{"D1_TOTAL"	,SD1->D1_TOTAL		,NIL}}}
	VTMsg('Aguarde...')
	lMsErroAuto := .f.
	MSExecAuto({|v,w,x,y,z| MATA103(v,w,x,y,z)},aCab,aItens,5,,)
	
	If lMsErroAuto
		// DisarmTransaction()
		/*-----------------------------------------------------*
		*  Alterado por Luiz Cesar - 15/03/2007
		*------------------------------------------------------*/
		VTAlert("Inconsistencia na exclusao da nota","Aviso",.t.,3000)
		VTDispFile(NomeAutoLog(),.t.)
		
		// Break
		cNota   := Space(09)
		cSerie  := Space(03)
		cFornec := Space(06)
		cLoja   := Space(02)
		lBranco := .t.
		Exit
	EndIf
	
	For nX:= 1 to len(aEtiqueta)
		CB0->(DbSetOrder(1))
		CB0->(DbSeek(xFilial("CB0")+aEtiqueta[nX,1]))
		CB0->(RecLock("CB0"))
		CB0->(DbDelete())
		CB0->(MsUnLock())
	Next
	//	End Transaction
	/*-----------------------------------------------------*
	*  Alterado por Luiz Cesar - 15/03/2007
	*------------------------------------------------------*/
	VTAlert("Nota Fiscal excluida","Aviso",.T.,4000,3)
	
	cNota   := Space(09)
	cSerie  := Space(03)
	cFornec := Space(06)
	cLoja   := Space(02)
	lBranco := .t.
EndDo

vtsetkey(01,bkey01)
vtsetkey(09,bkey09)

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³VldNota   ³AUTOR: ³Felipe                 ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO:³ Funcao auxiliar da funcao CCEXNFE, a qual efetua a valida- ³±±
±±³          ³ cao da Nota Digitada                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldNota(cChave)

If VtLastkey() == 05
	Return .t.
EndIf

If Empty(cChave)
	VTKeyBoard(chr(23))
	Return .f.
EndIf

SF1->(DbSetOrder(1))
If ! SF1->(DbSeek(xFilial("SF1")+cChave))
	VTBEEP(2)
	VTAlert("Nota fiscal nao cadastrada","Aviso",.T.,4000)
	VTClearBuffer()
	VTKeyBoard(chr(20))
	Return .f.
Endif

If Len(cChave) < 17
	Return .t.
EndIf

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Informa   ³AUTOR: ³Felipe                 ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO:³ Funcao auxiliar da funcao CCEXNFE                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Informa()

Local aCab,aSize,aSave := VTSAVE()
Local nX,nPos
Local aTemp:={}

VTClear()
aCab  := {"Produto","Etiqueta","Quantidade","Lido"}
aSize := {10,16,10,4}
VTaBrowse(0,0,7,19,aCab,aEtiqueta,aSize)
VtRestore(,,,,aSave)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Ajuda     ³AUTOR: ³Felipe                 ³DATA: ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO:³ Funcao auxiliar da funcao CCEXNFE                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ajuda()

VTALERT("CTRL+I Informacao CTRL+A Ajuda ","AJUDA")

Return

