#INCLUDE "sm2a051.ch"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A051  ³ Autor ³ Fernando Machima      ³ Data ³ 27-12-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutencao dos Tipos de Entrada e Saida (Loc.)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2A051()

Private aRotina 	:={	{ STR0004,		"AxPesqui"	,1},; //"Pesquisar"
	   					{ STR0005,		"M2A051Dlg"	,2},; //"Visualizar"
						{ STR0006,		"M2A051Dlg"	,3},; //"Incluir"
						{ STR0007,		"M2A051Dlg"	,4},; //"Alterar"
						{ STR0008,		"M2A051Dlg"	,5}}  //"Excluir"

mBrowse("SF4",STR0001,aRotina) //"Tipos de Entrada e Saida (TES)"

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A051Dlg ³ Autor ³ Fernando Machima      ³ Data ³ 19/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para Incl/Alt/Excl/Vis da Amarracao TES x Impostos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A051Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2A051   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A051Dlg(cAlias,nReg,nOpc)
Local oDlg
Local lOk		:= .F.
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local oWnd		:= GetMainWnd()
Local nRecSF4	:= 0
Local aRecSFC	:= {}
Local l051Visual:= .F.
Local l051Inclui:= .F.
Local l051Altera:= .F.
Local l051Deleta:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case aRotina[nOpc][3] == 2
		l051Visual := .T.
	Case aRotina[nOpc][3] == 3
		l051Inclui	:= .T.
	Case aRotina[nOpc][3] == 4
		l051Altera	:= .T.
	Case aRotina[nOpc][3] == 5
		l051Deleta	:= .T.
		l051Visual	:= .T.
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.)
aObjects := {}
AAdd( aObjects, { 155, 75, .T., .F.} ) 
AAdd( aObjects, { 90, 93, .T., .T. } ) 

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE STR0003 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Tipos de Entrada e Saida"
	
oDlg:lMaximized := .F.	

oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF4",nOpc)

oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SFC",nOpc,,,"M2A051ValOK",,"+FC_ITEM")

If !l051Inclui
	If (l051Altera .Or. l051Deleta) .And. SoftLock("SF4")
		nRecSF4 := SF4->(RecNo())
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta vetor aCols e trava os registros do SFC na Alteracao/Exclusao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	bCondic := { || !Eof() .And. SFC->FC_FILIAL == xFilial("SFC") .And. SF4->F4_COD == SFC->FC_COD }
	aRecSFC	:= BuildAcols("SFC",1,SF4->F4_COD,oGetDados:aHeader,bCondic,(l051Altera .Or. l051Deleta))	
	If Empty(aRecSFC)
	   M2A051GeraCols(oGetDados:aHeader)  //Preenche o aCols com uma linha vazia
	EndIf
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk:=.T.,Iif(oMsmGet:ChkRequired() .And. oGetDados:TudoOk(),oDlg:End(),lOk := .F.)},{||oDlg:End()})

If lOk .And. (!l051Visual .Or. l051Deleta)
	Begin Transaction
		M2A051Grv(nRecSF4,aRecSFC,l051Deleta,oGetDados:aCols,oGetDados:aHeader)
	End Transaction
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M2A051Grv ³ Autor ³Fernando Machima       ³ Data ³19.02.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a Gravacao da Amarracao TES x Impostos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A051                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A051Grv(nRecSF4,aRecSFC,lDeleta,aCols,aHeader)

Local nx
Local bCampo 	:= {|n| FieldName(n) }
Local lAltera	:= (nRecSF4!=0)
Local nPosImps  := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="FC_IMPOSTO"})
Local nY		:= 0

If !lDeleta
	dbSelectArea("SF4")
	If lAltera
		dbGoto(nRecSF4)
		RecLock("SF4",.F.)
	Else
		RecLock("SF4",.T.)
	EndIf
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	SF4->F4_FILIAL := xFilial("SF4")
	MsUnlock()
	For nx := 1 to Len(aCols)
		dbSelectArea("SFC")
		If !aCols[nx][Len(aCols[nx])]
		   If !Empty(aCols[nx][nPosImps])
			  If nx <= Len(aRecSFC)
				 dbGoto(aRecSFC[nx])
				 RecLock("SFC",.F.)
			  Else
				 RecLock("SFC",.T.)
			  EndIf
			  For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			  Next nY
			  SFC->FC_COD	:= SF4->F4_COD
			  SFC->FC_FILIAL := xFilial("SFC")
			  MsUnlock()
		   EndIf	  
		Else
			If nx <= Len(aRecSFC)
				dbGoto(aRecSFC[nx])
				RecLock("SFC",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf
		EndIf
	Next
Else
	dbSelectArea("SF4")
	dbGoto(nRecSF4)
	RecLock("SF4",.F.,.T.)
	dbDelete()
	MsUnlock()
	dbSelectArea("SFC")
	For nx := 1 to Len(aRecSFC)
		dbGoto(aRecSFC[nx])
		RecLock("SFC",.F.,.T.)
		dbDelete()
		MsUnlock()
	Next nx
EndIf

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A051Tipo³ Autor ³ Fernando Machima      ³ Data ³ 18/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida o tipo de TES digitado.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := M2A051Tipo()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Devolvido pela funcao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A051                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION M2A051Tipo()
LOCAL cVar := &(ReadVar())
LOCAL lRet := .T.

If (M->F4_COD <= "500" .And. cVar != "1") .Or. (M->F4_COD > "500" .And. cVar != "2")
	Help(2,"TIPOTES",STR0009,"") //"O Tipo de TES deve ser:                 1-Entrada - Codigos < ou = 500          2-Saida - Codigos > que 500"
    lRet := .F.
EndIf

Return (lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CriaSF4   ³ Autor ³ Fernando Machima      ³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para carga automatica de TES (Localizacoes)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CriaSF4()								                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaSF4()

LOCAL aArea := GetArea()
LOCAL aRecnoSF4 := {}
LOCAL nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o arquivo estiver vazio faz a carga com todos os registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SF4->(RecCount()) == 0	
	If cPaisLoc == "ARG"                                                                                              
	  AAdd(aRecnoSF4,{"000",STR0023,"1","1","1","112"}) //"COMPRAS SIN IMPUESTO CON STOCK"
	  AAdd(aRecnoSF4,{"001",STR0024,"1","1","2","112"}) //"COMPRAS SIN IMPUESTO SIN STOCK"
	  AAdd(aRecnoSF4,{"011",STR0025,"1","1","1","112"}) //"COMPRA CON STOCK              "
	  AAdd(aRecnoSF4,{"012",STR0026,"1","1","2","112"}) //"COMPRA SIN STOCK              "
	  AAdd(aRecnoSF4,{"013",STR0027,"1","1","2","112"}) //"BANCO/MEDICINE PREPAGA        "
	  AAdd(aRecnoSF4,{"014",STR0028,"1","1","2","112"}) //"PERCEPCION IVA                "
	  AAdd(aRecnoSF4,{"015",STR0178,"1","1","2","112"}) //"(IV1,IVP,IBP,IB2) SEM ESTOQUE "	  
	  AAdd(aRecnoSF4,{"021",STR0029,"1","1","2","112"}) //"COMPRA SERVICIOS              "
	  AAdd(aRecnoSF4,{"022",STR0030,"1","1","2","112"}) //"IMPORTACION                   "	  
	  AAdd(aRecnoSF4,{"023",STR0179,"1","1","2","112"}) //"(IVA,IVP,IBP,IB2) SEM ESTOQUE "
	  AAdd(aRecnoSF4,{"024",STR0180,"1","1","2","112"}) //"(IV7,IVP) SEM ESTOQUE         "
	  AAdd(aRecnoSF4,{"025",STR0181,"1","1","2","112"}) //"(IVA,IBP,IVP) SEM ESTOQUE     "
	  AAdd(aRecnoSF4,{"026",STR0182,"1","1","2","112"}) //"(IV1,IV8,PGA,IBP,IB2) SEM EST."   
	  AAdd(aRecnoSF4,{"027",STR0183,"1","1","2","112"}) //"(IV7,IVP,IBP,IB2) SEM ESTOQUE "
	  AAdd(aRecnoSF4,{"028",STR0184,"1","1","2","112"}) //"(IV3,IVP,IBP,IB2) SEM ESTOQUE " 	  		  
	  AAdd(aRecnoSF4,{"100",STR0031,"1","1","1","112"}) //"NOTA CREDITO VENTA CON STOCK  "
	  AAdd(aRecnoSF4,{"101",STR0032,"1","1","2","112"}) //"NOTA CREDITO VENTA SIN STOCK  "
	  AAdd(aRecnoSF4,{"102",STR0185,"1","1","2","112"}) //"(IV1,IVP,IBP,IB2) SEM ESTOQUE "
	  AAdd(aRecnoSF4,{"103",STR0185,"1","1","2","112"}) //"(IV1,IVP,IBP,IB2) SEM ESTOQUE "	  	  
	  AAdd(aRecnoSF4,{"111",STR0033,"1","1","1","112"}) //"COMPRA CON STOCK-P.BA         "
	  AAdd(aRecnoSF4,{"112",STR0034,"1","1","1","112"}) //"COMPRA CON STOCK-P.CF         "
	  AAdd(aRecnoSF4,{"113",STR0035,"1","1","1","112"}) //"COMPRA CON STOCK-P.SL         "
	  AAdd(aRecnoSF4,{"121",STR0036,"1","1","2","112"}) //"COMPRA SIN STOCK-P.BA         "
	  AAdd(aRecnoSF4,{"122",STR0037,"1","1","2","112"}) //"COMPRA SIN STOCK-P.CF         "
	  AAdd(aRecnoSF4,{"123",STR0038,"1","1","2","112"}) //"COMPRA SIN STOCK-P.SL         "
	  AAdd(aRecnoSF4,{"131",STR0039,"1","1","2","112"}) //"BANCO/MEDICINE PREPAGA - P.BA "
	  AAdd(aRecnoSF4,{"132",STR0040,"1","1","2","112"}) //"BANCO/MEDICINE PREPAGA - P.CF "
	  AAdd(aRecnoSF4,{"133",STR0041,"1","1","2","112"}) //"BANCO/MEDICINE PREPAGA - P.SL "
	  AAdd(aRecnoSF4,{"141",STR0042,"1","1","2","112"}) //"PERCEPCION IVA-P.BA           "
	  AAdd(aRecnoSF4,{"142",STR0043,"1","1","2","112"}) //"PERCEPCION IVA-P.CF           "
	  AAdd(aRecnoSF4,{"143",STR0044,"1","1","2","112"}) //"PERCEPCION IVA-P.SL           "
	  AAdd(aRecnoSF4,{"151",STR0045,"1","1","1","112"}) //"NOTA CREDITO VTA CON STOCK-BA "
	  AAdd(aRecnoSF4,{"152",STR0046,"1","1","1","112"}) //"NOTA CREDITO VTA CON STOCK-CF "
	  AAdd(aRecnoSF4,{"153",STR0047,"1","1","1","112"}) //"NOTA CREDITO VTA CON STOCK-SL "
	  AAdd(aRecnoSF4,{"161",STR0048,"1","1","2","112"}) //"NOTA CREDITO VTA SIN STOCK-BA "
	  AAdd(aRecnoSF4,{"162",STR0049,"1","1","2","112"}) //"NOTA CREDITO VTA SIN STOCK-CF "
	  AAdd(aRecnoSF4,{"163",STR0050,"1","1","2","112"}) //"NOTA CREDITO VTA SIN STOCK-SL "
	  AAdd(aRecnoSF4,{"211",STR0051,"1","1","2","112"}) //"COMPRA SERVICIO-P.BA          "
	  AAdd(aRecnoSF4,{"212",STR0052,"1","1","2","112"}) //"COMPRA SERVICIO-P.CF          "
	  AAdd(aRecnoSF4,{"213",STR0053,"1","1","2","112"}) //"COMPRA SERVICIO-P.SL          "
	  AAdd(aRecnoSF4,{"221",STR0054,"1","1","2","112"}) //"IMPORTACION - P.BA            "
	  AAdd(aRecnoSF4,{"222",STR0055,"1","1","2","112"}) //"IMPORTACION - P.CF            "
	  AAdd(aRecnoSF4,{"223",STR0056,"1","1","2","112"}) //"IMPORTACION - P.SL            "	  
	  AAdd(aRecnoSF4,{"310",STR0057,"1","1","1","112"}) //"IVA BC-COMPRA CON STOCK       "
	  AAdd(aRecnoSF4,{"311",STR0058,"1","1","1","112"}) //"IVA BC-COMPRA CON STOCK-BA    "
	  AAdd(aRecnoSF4,{"312",STR0059,"1","1","1","112"}) //"IVA BC-COMPRA CON STOCK-CF    "
	  AAdd(aRecnoSF4,{"313",STR0060,"1","1","1","112"}) //"IVA BC-COMPRA CON STOCK-SL    "
	  AAdd(aRecnoSF4,{"320",STR0061,"1","1","2","112"}) //"IVA BC-COMPRA SON STOCK       "
	  AAdd(aRecnoSF4,{"321",STR0062,"1","1","2","112"}) //"IVA BC-COMPRA SIN STOCK-BA    "
	  AAdd(aRecnoSF4,{"322",STR0063,"1","1","2","112"}) //"IVA BC-COMPRA SIN STOCK-CF    "
	  AAdd(aRecnoSF4,{"323",STR0064,"1","1","2","112"}) //"IVA BC-COMPRA SIN STOCK-SL    "
	  AAdd(aRecnoSF4,{"330",STR0065,"1","1","2","112"}) //"IVA BC-IMPORTACION            "
	  AAdd(aRecnoSF4,{"331",STR0066,"1","1","2","112"}) //"IVA BC-IMPORTACION-BA         "
	  AAdd(aRecnoSF4,{"332",STR0067,"1","1","2","112"}) //"IVA BC-IMPORTACION-CF         "
	  AAdd(aRecnoSF4,{"333",STR0068,"1","1","2","112"}) //"IVA BC-IMPORTACION-SL         "
	  AAdd(aRecnoSF4,{"340",STR0069,"1","1","1","112"}) //"IVA BC-N.CREDITO VTA CON STOCK"
	  AAdd(aRecnoSF4,{"341",STR0070,"1","1","1","112"}) //"IVA BC-N.CRED.VTA CON STOCK-BA"
	  AAdd(aRecnoSF4,{"342",STR0071,"1","1","1","112"}) //"IVA BC-N.CRED.VTA CON STOCK-CF"
	  AAdd(aRecnoSF4,{"343",STR0072,"1","1","1","112"}) //"IVA BC-N.CRED.VTA CON STOCK-SL"
	  AAdd(aRecnoSF4,{"350",STR0073,"1","1","2","112"}) //"IVA BC-N.CREDITO VTA SIN STOCK"
	  AAdd(aRecnoSF4,{"351",STR0074,"1","1","2","112"}) //"IVA BC-N.CRED.VTA SIN STOCK-BA"
	  AAdd(aRecnoSF4,{"352",STR0075,"1","1","2","112"}) //"IVA BC-N.CRED.VTA SIN STOCK-CF"
	  AAdd(aRecnoSF4,{"353",STR0076,"1","1","2","112"}) //"IVA BC-N.CRED.VTA SIN STOCK-SL"
	  AAdd(aRecnoSF4,{"501",STR0077,"2","1","1","612"}) //"NC COMPRAS SIN IMP. CON STOCK "
	  AAdd(aRecnoSF4,{"502",STR0078,"2","1","2","612"}) //"NC COMPRAS SIN IMP. SIN STOCK "
	  AAdd(aRecnoSF4,{"521",STR0079,"2","1","1","612"}) //"NOTA CREDITO COMPRAS CON STOCK"
	  AAdd(aRecnoSF4,{"522",STR0080,"2","1","2","612"}) //"NOTA CREDITO COMPRAS SIN STOCK"
	  AAdd(aRecnoSF4,{"523",STR0081,"2","1","2","612"}) //"NOTA CREDITO COMPRAS SERVICIOS"
	  AAdd(aRecnoSF4,{"524",STR0186,"2","1","2","612"}) //"(IV3,IVP,IBP,IB2) SEM ESTOQUE "
	  AAdd(aRecnoSF4,{"525",STR0187,"2","1","2","612"}) //"(IV1,IVP,IBP,IB2) SEM ESTOQUE "	  
	  AAdd(aRecnoSF4,{"550",STR0082,"2","1","1","612"}) //"VENTAS CON STOCK              "
	  AAdd(aRecnoSF4,{"551",STR0083,"2","1","2","612"}) //"VENTAS SIN STOCK              "
	  AAdd(aRecnoSF4,{"601",STR0084,"2","1","1","612"}) //"VENTAS SIN IMPUESTO CON STOCK "
	ElseIf cPaisLoc == "CHI"
	  AADD(aRecnoSF4,{"001",STR0085,"1","1","1","112"}) //"COMPRA IVA NO INCLUIDO        "
	  AADD(aRecnoSF4,{"501",STR0086,"2","1","1","612"}) //"VENTA IVA NO INCLUIDO         "
	  AADD(aRecnoSF4,{"002",STR0087,"1","1","1","112"}) //"COMPRA IVA INCLUIDO           "
	  AADD(aRecnoSF4,{"502",STR0088,"2","1","1","612"}) //"VENTA IVA INCLUIDO            "
	  AADD(aRecnoSF4,{"003",STR0089,"1","1","1","112"}) //"RETENCION DE IVA - COMPRA     "
	  AADD(aRecnoSF4,{"503",STR0090,"2","1","1","612"}) //"RETENCION DE IVA - VENTA      "
	ElseIf cPaisLoc == "PAR"                                                                                        
	  AADD(aRecnoSF4,{"001",STR0085,"1","1","1","112"}) //"COMPRA IVA NO INCLUIDO        "
	  AADD(aRecnoSF4,{"501",STR0086,"2","1","1","512"}) //"VENTA IVA NO INCLUIDO         "
	  AADD(aRecnoSF4,{"002",STR0087,"1","1","1","112"}) //"COMPRA IVA INCLUIDO           "
	  AADD(aRecnoSF4,{"502",STR0088,"2","1","1","612"}) //"VENTA IVA INCLUIDO            "
	  AADD(aRecnoSF4,{"003",STR0091,"1","1","1","112"}) //"RETENCION IMP. RENTA(COMPRA)  "
	  AADD(aRecnoSF4,{"503",STR0092,"2","1","1","512"}) //"RETENCION IMP. RENTA(VENTA)   "
	  AADD(aRecnoSF4,{"004",STR0093,"1","1","1","112"}) //"RETENCION IVA(COMPRA)         "
	  AADD(aRecnoSF4,{"504",STR0094,"2","1","1","612"})//"RETENCION IVA(VENTA)          "
	ElseIf cPaisLoc == "MEX"
	  AADD(aRecnoSF4,{"001",STR0087,"1","1","1","112"}) //"COMPRA IVA INCLUIDO           "	  
	  AADD(aRecnoSF4,{"002",STR0164,"1","1","1","112"}) //"COMPRA IVA/SUNTUARIO INCLUIDO  "		  
	  AADD(aRecnoSF4,{"100",STR0095,"1","1","2","100"}) //"PRESTACION SERVICIOS          "
	  AADD(aRecnoSF4,{"201",STR0030,"1","1","1","399"}) //"IMPORTACION                   "
	  AADD(aRecnoSF4,{"202",STR0085,"1","1","1","191"}) //"COMPRA IVA NO INCLUIDO        "
	  AADD(aRecnoSF4,{"203",STR0096,"1","1","1","192"}) //"DEVOLUCION                    "
	  AADD(aRecnoSF4,{"204",STR0097,"1","1","1","191"}) //"COMPRA ZONA FRONTERIZA        "
	  AADD(aRecnoSF4,{"205",STR0098,"1","1","2","399"}) //"ALQUILER BIENES/SERVICIOS     "
	  AADD(aRecnoSF4,{"206",STR0099,"1","1","1","112"}) //"PRODUCCION/SERVICIOS(CIG.,BEB."
	  AADD(aRecnoSF4,{"207",STR0162,"1","1","1","112"}) //"COMPRA DE BENS OU SERV. SUNT. "               
	  AADD(aRecnoSF4,{"501",STR0086,"2","1","1","612"}) //"VENTA IVA NO INCLUIDO         "
	  AADD(aRecnoSF4,{"502",STR0100,"2","1","1","711"}) //"EXPORTACION                   "
	  AADD(aRecnoSF4,{"503",STR0101,"2","2","2","600"}) //"BONIFICACION                  "
  	  AADD(aRecnoSF4,{"504",STR0102,"2","1","1","612"}) //"VENTA ZONA FRONTERIZA         "
	  AADD(aRecnoSF4,{"505",STR0098,"2","1","2","712"}) //"ALQUILER BIENES/SERVICIOS     "
	  AADD(aRecnoSF4,{"506",STR0096,"2","1","1","713"}) //"DEVOLUCION                    "
	  AADD(aRecnoSF4,{"507",STR0103,"2","2","2","612"}) //"VENTA POR CONSIGNACION        "
	  AADD(aRecnoSF4,{"508",STR0088,"2","1","1","612"}) //"VENTA IVA INCLUIDO            "
	  AADD(aRecnoSF4,{"509",STR0099,"2","1","1","511"}) //"PRODUCCION/SERVICIOS(CIG.,BEB."
	  AADD(aRecnoSF4,{"510",STR0163,"2","1","1","511"}) //"VENDA DE BENS OU SERV.SUNT.   "
	  AADD(aRecnoSF4,{"900",STR0104,"2","1","2","799"}) //"PRESTACION SERVICIO           "
	ElseIf cPaisLoc == "POR"
	  AADD(aRecnoSF4,{"001",STR0105,"1","1","1","112"}) //"ENTRADA DE MERCADORIAS        "
	  AADD(aRecnoSF4,{"132",STR0106,"1","1","1","199"}) //"DEVOLUCAO DE ENTRADAS         "
	  AADD(aRecnoSF4,{"150",STR0107,"1","1","1","114"}) //"CARTA DE RELEVO               "
	  AADD(aRecnoSF4,{"151",STR0108,"1","1","1","114"}) //"ENTRADA SOBRE OLEO            "
	  AADD(aRecnoSF4,{"152",STR0109,"1","1","1","114"}) //"SERVICOS                      "
	  AADD(aRecnoSF4,{"501",STR0110,"2","1","1","512"}) //"SAIDA DE MERCADORIAS          "
	  AADD(aRecnoSF4,{"502",STR0111,"2","1","1","512"}) //"SAIDA SOBRE OLEO              "
	  AADD(aRecnoSF4,{"511",STR0112,"2","1","1","512"}) //"SAIDA SOBRE SERVICOS          "
	ElseIf cPaisLoc == "EUA"
	  AADD(aRecnoSF4,{"001",STR0113,"1","1","1","111"}) //"PURCHASES                     "
	  AADD(aRecnoSF4,{"501",STR0114,"2","1","1","511"}) //"SALES                         "
	ElseIf cPaisLoc == "COL"
	  AADD(aRecnoSF4,{"100",STR0115,"1","1","1","111"}) //"COMPRA IVA 10% 7*100          "
	  AADD(aRecnoSF4,{"101",STR0116,"1","1","1","112"}) //"COMPRA MERCANCIA              "
	  AADD(aRecnoSF4,{"103",STR0117,"1","1","1","111"}) //"COMPRA MERC. 3*1000           "
	  AADD(aRecnoSF4,{"104",STR0118,"1","1","1","112"}) //"COMPRA MERC. 5*1000           "
	  AADD(aRecnoSF4,{"105",STR0119,"1","1","1","113"}) //"COMPRA MERC. 8*1000           "
	  AADD(aRecnoSF4,{"106",STR0120,"1","1","1","114"}) //"COMPRA MERC. 7*1000           "
	  AADD(aRecnoSF4,{"107",STR0121,"1","1","1","121"}) //"COMPRA MERC. 10*1000          "
	  AADD(aRecnoSF4,{"108",STR0122,"1","1","2","131"}) //"HONORARIOS 3*1000             "
	  AADD(aRecnoSF4,{"109",STR0123,"1","1","2","132"}) //"HONORARIOS 5*1000             "
	  AADD(aRecnoSF4,{"110",STR0124,"1","1","2","133"}) //"HONORARIOS 8*1000             "
	  AADD(aRecnoSF4,{"111",STR0125,"1","1","2","134"}) //"HONORARIOS 7*1000             "
	  AADD(aRecnoSF4,{"112",STR0126,"1","1","2","141"}) //"HONORARIOS 10*1000            "
	  AADD(aRecnoSF4,{"113",STR0127,"1","1","2","142"}) //"SERVICIOS 3*1000              "
	  AADD(aRecnoSF4,{"114",STR0128,"1","1","2","143"}) //"SERVICIOS 5*1000              "
	  AADD(aRecnoSF4,{"115",STR0129,"1","1","2","151"}) //"SERVICIOS 7*1000              "
	  AADD(aRecnoSF4,{"116",STR0130,"1","1","2","152"}) //"SERVICIOS 10*1000             "
	  AADD(aRecnoSF4,{"117",STR0131,"1","1","2","153"}) //"ARREND.MUEB. 3*1000           "
	  AADD(aRecnoSF4,{"118",STR0132,"1","1","2","154"}) //"ARREND.MUEB. 5*1000           "
	  AADD(aRecnoSF4,{"119",STR0133,"1","1","2","155"}) //"ARREND.MUEB. 8*1000           "
	  AADD(aRecnoSF4,{"120",STR0134,"1","1","2","161"}) //"ARREND.MUEB. 7*1000           "
	  AADD(aRecnoSF4,{"121",STR0135,"1","1","2","162"}) //"ARREND.MUEB. 10*1000          "
	  AADD(aRecnoSF4,{"123",STR0136,"1","1","2","163"}) //"ARREND.INMU. 3*1000           "
	  AADD(aRecnoSF4,{"124",STR0137,"1","1","2","164"}) //"ARREND.INMU. 5*1000           "
	  AADD(aRecnoSF4,{"125",STR0138,"1","1","2","165"}) //"ARREND.INMU. 8*1000           "
	  AADD(aRecnoSF4,{"126",STR0139,"1","1","2","191"}) //"ARREND.INMU. 7*1000           "
	  AADD(aRecnoSF4,{"127",STR0140,"1","1","2","192"}) //"ARREND.INMU. 10*1000          "
	  AADD(aRecnoSF4,{"128",STR0141,"1","1","2","144"}) //"SERVICIOS 8*1000              "
	  AADD(aRecnoSF4,{"129",STR0142,"1","1","2","193"}) //"COMPRA ACTIVO FIJO            "
	  AADD(aRecnoSF4,{"130",STR0142,"1","1","2","194"}) //"COMPRA ACTIVO FIJO            "
	  AADD(aRecnoSF4,{"131",STR0142,"1","1","2","197"}) //"COMPRA ACTIVO FIJO            "
	  AADD(aRecnoSF4,{"132",STR0142,"1","1","2","198"}) //"COMPRA ACTIVO FIJO            "
	  AADD(aRecnoSF4,{"133",STR0143,"1","1","2","211"}) //"COMPRA FIERA NO ACT.          "
	  AADD(aRecnoSF4,{"134",STR0143,"1","1","2","212"}) //"COMPRA FIERA NO ACT.          "
	  AADD(aRecnoSF4,{"135",STR0143,"1","1","2","213"}) //"COMPRA FIERA NO ACT.          "
	  AADD(aRecnoSF4,{"136",STR0143,"1","1","2","214"}) //"COMPRA FIERA NO ACT.          "
	  AADD(aRecnoSF4,{"300",STR0144,"1","1","1","199"}) //"IMPORTACIONES                 "
	  AADD(aRecnoSF4,{"350",STR0145,"1","1","2","221"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"351",STR0145,"1","1","2","222"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"352",STR0145,"1","1","2","223"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"353",STR0145,"1","1","2","224"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"354",STR0145,"1","1","2","231"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"355",STR0145,"1","1","2","232"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"356",STR0145,"1","1","2","233"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"357",STR0145,"1","1","2","234"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"358",STR0145,"1","1","2","235"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"359",STR0145,"1","1","2","236"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"360",STR0145,"1","1","2","251"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"361",STR0145,"1","1","2","241"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"362",STR0145,"1","1","2","242"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"363",STR0145,"1","1","2","243"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"364",STR0145,"1","1","2","244"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"365",STR0145,"1","1","2","252"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"366",STR0145,"1","1","2","253"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"367",STR0145,"1","1","2","254"}) //"COMPRAS REG.SIMPLIF.          "
	  AADD(aRecnoSF4,{"368",STR0146,"1","1","2","255"}) //"PUBLIC.7*100 (SIN IVA)        "
	  AADD(aRecnoSF4,{"369",STR0146,"1","1","2","261"}) //"PUBLIC.7*100 (SIN IVA)        "
	  AADD(aRecnoSF4,{"370",STR0147,"1","1","2","262"}) //"PUBLIC. RTE 4 IVA             "
	  AADD(aRecnoSF4,{"371",STR0148,"1","1","2","263"}) //"NO CALCULA IPTOS              "
	  AADD(aRecnoSF4,{"501",STR0149,"2","1","1","511"}) //"VENTAS IVA NORMAL             "
	  AADD(aRecnoSF4,{"502",STR0150,"2","2","2","511"}) //"VENTAS PUBLICIDAD             "
	ElseIf cPaisLoc == "URU"
	  AADD(aRecnoSF4,{"001",STR0151,"1","1","1","112"}) //"COFIS+IVA 14% - COMPRAS       "
	  AADD(aRecnoSF4,{"002",STR0152,"1","1","1","112"}) //"COFIS+IVA 23% - COMPRAS       "
	  AADD(aRecnoSF4,{"003",STR0165,"1","1","1","112"}) //"IMEBA                         "
      AADD(aRecnoSF4,{"004",STR0166,"1","1","1","112"}) //"IMEBA+ART 8                   "      
	  AADD(aRecnoSF4,{"005",STR0167,"1","1","1","112"}) //"IMEBA+ART 9                   "
	  AADD(aRecnoSF4,{"006",STR0168,"1","1","1","112"}) //"IMEBA+ART 8+ART 9             "
	  AADD(aRecnoSF4,{"101",STR0169,"1","1","1","112"}) //"IVA 14%+COFIS (INCL)          "
	  AADD(aRecnoSF4,{"102",STR0170,"1","1","1","112"}) //"IVA 23%+COFIS (INCL)          "
	  AADD(aRecnoSF4,{"110",STR0171,"1","1","1","111"}) //"(IVA,INAC,PFI,COF)            "
	  AADD(aRecnoSF4,{"120",STR0172,"1","1","1","111"}) //"(IVA,INAC,FIS,PVI,COF)        "
	  AADD(aRecnoSF4,{"130",STR0173,"1","1","1","111"}) //"(IVA,INAC,FIS,PFI,COF)        "
	  AADD(aRecnoSF4,{"140",STR0174,"1","1","1","111"}) //"(FIS,INAC)                    "
	  AADD(aRecnoSF4,{"150",STR0175,"1","1","1","111"}) //"(IVA MAIOR)                   "
	  AADD(aRecnoSF4,{"160",STR0176,"1","1","1","111"}) //"(ISENTO)                      "
	  AADD(aRecnoSF4,{"170",STR0177,"1","1","1","111"}) //"IVA RETIDO FRETE              "		  
	  AADD(aRecnoSF4,{"501",STR0153,"2","1","1","511"}) //"COFIS+IVA 14% - VENTAS        "
	  AADD(aRecnoSF4,{"502",STR0154,"2","1","1","511"}) //"COFIS+IVA 23% - VENTAS        "
	  AADD(aRecnoSF4,{"503",STR0165,"2","1","1","511"})  //"IMEBA                         "
  	  AADD(aRecnoSF4,{"504",STR0166,"2","1","1","511"})  //"IMEBA+ART 8                   "      
	  AADD(aRecnoSF4,{"505",STR0167,"2","1","1","511"})  //"IMEBA+ART 9                   "
	  AADD(aRecnoSF4,{"506",STR0168,"2","1","1","511"})  //"IMEBA+ART 8+ART 9             "
	  AADD(aRecnoSF4,{"510",STR0171,"2","1","1","511"})  //"(IVA,INAC,PFI,COF)            "
	  AADD(aRecnoSF4,{"520",STR0172,"2","1","1","511"})  //"(IVA,INAC,FIS,PVI,COF)        "
	  AADD(aRecnoSF4,{"530",STR0173,"2","1","1","511"})  //"(IVA,INAC,FIS,PFI,COF)        "
	  AADD(aRecnoSF4,{"540",STR0174,"2","1","1","511"})  //"(FIS,INAC)                    "
	  AADD(aRecnoSF4,{"550",STR0175,"2","1","1","511"})  //"(IVA MAIOR)                   "
	  AADD(aRecnoSF4,{"560",STR0176,"2","1","1","511"})  //"(ISENTO)                      "
	  AADD(aRecnoSF4,{"570",STR0177,"2","1","1","511"})  //"IVA RETIDO FRETE              "
	  AADD(aRecnoSF4,{"601",STR0169,"2","1","1","511"})  //"IVA 14%+COFIS (INCL)          "
	  AADD(aRecnoSF4,{"602",STR0170,"2","1","1","511"})  //"IVA 23%+COFIS (INCL)          "	  
	ElseIf cPaisLoc == "DOM"
	  AADD(aRecnoSF4,{"100",STR0155,"1","1","1","100"}) //"TRANSF.BIENES INDUSTRIAL/SERV."
	  AADD(aRecnoSF4,{"505",STR0155,"2","1","1","524"}) //"TRANSF.BIENES INDUSTRIAL/SERV."
	  AADD(aRecnoSF4,{"001",STR0156,"1","1","1","399"}) //"SERVICIOS - COMPRAS           "
	  AADD(aRecnoSF4,{"501",STR0157,"2","1","1","799"}) //"SERVICIOS - VENTAS            "
	  AADD(aRecnoSF4,{"002",STR0158,"1","1","1","112"}) //"SELECTIVO DE CONSUMO - COMPRAS"
	  AADD(aRecnoSF4,{"502",STR0159,"2","1","1","511"}) //"SELECTIVO DE CONSUMO - VENTAS "
	ElseIf cPaisLoc == "VEN"
	  AADD(aRecnoSF4,{"001",STR0087,"1","1","1","112"}) //"COMPRA IVA INCLUIDO           "
	  AADD(aRecnoSF4,{"501",STR0088,"2","1","1","511"}) //"VENTA IVA INCLUIDO            "
	ElseIf cPaisLoc == "PER"
	  AADD(aRecnoSF4,{"001",STR0160,"1","1","1","112"}) //"COMPRA IGV NO INCLUIDO        "
	  AADD(aRecnoSF4,{"501",STR0161,"2","1","1","511"}) //"VENTA IGV NO INCLUIDO         "
	ElseIf cPaisLoc == "COS"
	  AADD(aRecnoSF4,{"001",STR0085,"1","1","1","112"}) //"COMPRA IVA NO INCLUIDO        "
	  AADD(aRecnoSF4,{"501",STR0086,"2","1","1","511"}) //"VENTA IVA NO INCLUIDO         "
	  AADD(aRecnoSF4,{"002",STR0087,"1","1","1","112"}) //"COMPRA IVA INCLUIDO           "
	  AADD(aRecnoSF4,{"502",STR0088,"2","1","1","511"}) //"VENTA IVA INCLUIDO            "
	  AADD(aRecnoSF4,{"003",STR0156,"1","1","1","399"}) //"SERVICIOS - COMPRAS           "
	  AADD(aRecnoSF4,{"503",STR0157,"2","1","1","799"}) //"SERVICIOS - VENTAS            "
	EndIf
	
	If Len(aRecnoSF4) > 0
		DbSelectArea("SF4")
		DbSetOrder(1)		
		For nI := 1 To Len(aRecnoSF4)
			If !DbSeek(xFilial("SF4")+aRecnoSF4[nI][1])
				RecLock("SF4",.T.)
				SF4->F4_COD  	  := aRecnoSF4[nI][1]
				SF4->F4_DESCRI	  := aRecnoSF4[nI][2]
				SF4->F4_TIPO	  := aRecnoSF4[nI][3]
				SF4->F4_DUPLIC	  := aRecnoSF4[nI][4]
				SF4->F4_ESTOQUE   := aRecnoSF4[nI][5]
				SF4->F4_CF   	  := aRecnoSF4[nI][6]
				SF4->F4_FILIAL    := xFilial("SF4")
				MsUnlock()
			EndIf
		Next nI
	EndIf
EndIf

RestArea(aArea)

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CriaSFC   ³ Autor ³ Fernando Machima      ³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para carga autom. Amarracao TES x Impostos(Loc.)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CriaSFC()								                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaSFC()

LOCAL aArea := GetArea()
LOCAL aRecnoSFC := {}
LOCAL nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o arquivo estiver vazio faz a carga com todos os registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SFC->(RecCount()) == 0
	If cPaisLoc == "ARG"                
		AAdd(aRecnoSFC,{"011","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"011","02","IBP","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"011","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"012","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"012","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"012","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"013","01","IV3","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"013","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"013","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"014","01","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"014","02","IB2","1","1","   ", 0.00,"2","1","3"})		
        AAdd(aRecnoSFC,{"015","01","IV1","1","1","   ", 0.00,"1","1","3"})
	    AAdd(aRecnoSFC,{"015","02","IVP","1","1","   ", 0.00,"2","1","3"})
	    AAdd(aRecnoSFC,{"015","03","IBP","1","1","   ", 0.00,"2","1","3"})
	    AAdd(aRecnoSFC,{"015","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"021","01","IV7","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"022","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"022","02","IV8","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"022","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"022","04","IB2","1","1","   ", 0.00,"2","1","1"})
	    AAdd(aRecnoSFC,{"023","01","IVA","1","1","   ", 0.00,"1","1","3"})
	    AAdd(aRecnoSFC,{"023","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"023","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"023","04","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"024","01","IV7","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"024","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"025","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"025","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"025","03","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"026","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"026","02","IV8","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"026","03","PGA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"026","04","IBP","1","1","   ", 0.00,"2","1","1"})
		AAdd(aRecnoSFC,{"026","05","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"027","01","IV7","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"027","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"027","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"027","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"028","01","IV3","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"028","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"028","03","IBP","1","1","   ", 0.00,"2","1","1"})
		AAdd(aRecnoSFC,{"028","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"100","01","IVA","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"100","02","IV2","1","1","IVA",50.00,"1","1","1"})		
		AAdd(aRecnoSFC,{"100","03","IBP","1","1","   ", 0.00,"2","1","1"})
		AAdd(aRecnoSFC,{"100","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"101","01","IVA","1","1","   ", 0.00,"1","1","3"})					
		AAdd(aRecnoSFC,{"101","02","IV2","1","1","IVA",50.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"101","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"101","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"102","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"102","02","IVP","1","1","IVA",50.00,"2","1","3"})
		AAdd(aRecnoSFC,{"102","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"102","04","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"103","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"103","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"103","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"103","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"111","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"111","02","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"112","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"112","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"113","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"121","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"121","02","IBP","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"122","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"122","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"123","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"131","01","IV3","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"131","02","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"132","01","IV3","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"132","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"133","01","IV3","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"141","01","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"142","01","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"151","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"151","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"151","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"152","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"152","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"152","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"153","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"153","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"161","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"161","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"161","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"162","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"162","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"162","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"163","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"163","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"211","01","IV7","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"211","02","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"212","01","IV7","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"212","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"213","01","IV7","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"221","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"221","02","IV8","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"221","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"222","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"222","02","IV8","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"222","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"223","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"223","02","IV8","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"310","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"311","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"311","02","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"312","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"312","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"313","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"320","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"321","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"321","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"322","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"322","02","IBP","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"323","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"330","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"330","02","IV8","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"340","01","IV1","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"340","02","IV2","1","1","IVA",50.00,"1","1","1"})		
		AAdd(aRecnoSFC,{"341","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"341","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"341","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"342","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"342","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"342","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"343","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"343","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"350","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"350","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"351","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"351","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"351","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"352","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"352","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"352","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"353","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"353","02","IV2","1","1","IVA",50.00,"1","1","3"})
		AAdd(aRecnoSFC,{"521","01","IVA","1","1","   ", 0.00,"1","1","3"})		
		AAdd(aRecnoSFC,{"521","02","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"521","03","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"522","01","IVA","1","1","   ", 0.00,"1","1","1"})		
		AAdd(aRecnoSFC,{"522","02","IBP","1","1","   ", 0.00,"2","1","1"})		
		AAdd(aRecnoSFC,{"522","03","IB2","1","1","   ", 0.00,"2","1","3"}) 
		AAdd(aRecnoSFC,{"523","01","IV7","1","1","   ", 0.00,"1","1","1"})		
		AAdd(aRecnoSFC,{"523","02","IBP","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"523","03","IB2","1","1","   ", 0.00,"2","1","3"})		
	    AAdd(aRecnoSFC,{"524","01","IV3","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"524","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"524","03","IBP","1","1","   ", 0.00,"2","1","1"})
		AAdd(aRecnoSFC,{"524","04","IB2","1","1","   ", 0.00,"2","1","3"})		
		AAdd(aRecnoSFC,{"525","01","IV1","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"525","02","IVP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"525","03","IBP","1","1","   ", 0.00,"2","1","1"})
		AAdd(aRecnoSFC,{"525","04","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"550","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"550","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"550","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"550","04","IB2","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"551","01","IVA","1","1","   ", 0.00,"1","1","3"})
		AAdd(aRecnoSFC,{"551","02","IV2","1","1","IVA",50.00,"1","1","1"})
		AAdd(aRecnoSFC,{"551","03","IBP","1","1","   ", 0.00,"2","1","3"})
		AAdd(aRecnoSFC,{"551","04","IB2","1","1","   ", 0.00,"2","1","3"})		
	ElseIf cPaisLoc == "CHI"
		AADD(aRecnoSFC,{"001","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"002","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"003","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"503","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"003","02","RET","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"503","02","RET","1","1","   ",0.00,"1","1","1"})		
	ElseIf cPaisLoc == "PAR"                                          
		AADD(aRecnoSFC,{"001","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"002","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"003","01","RIR","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"503","01","RIR","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"004","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"004","02","RET","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"504","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"504","02","RET","1","1","   ",0.00,"1","1","1"})		
	ElseIf cPaisLoc == "MEX"
		AADD(aRecnoSFC,{"001","01","IVC","3","3","   ",0.00,"1","1","3"})             	
	    AADD(aRecnoSFC,{"002","01","IVC","3","3","   ",0.00,"1","1","3"})		    
	    AADD(aRecnoSFC,{"002","02","SUC","3","3","   ",0.00,"1","1","3"})		
		AADD(aRecnoSFC,{"100","01","IVS","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"100","02","IRS","2","3",""   ,0.00,"1","1","3"})
		AADD(aRecnoSFC,{"100","03","RIV","2","3","IVS",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"201","01","IVI","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"202","01","IVA","1","1","   ",0.00,"1","1","1"})     
		AADD(aRecnoSFC,{"203","01","IVA","1","1","   ",0.00,"1","1","3"})		
		AADD(aRecnoSFC,{"204","01","IVF","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"205","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"206","01","IVA","1","1","   ",0.00,"1","1","1"})		
		AADD(aRecnoSFC,{"206","02","IPS","1","1","   ",0.00,"1","1","1"})				
	    AADD(aRecnoSFC,{"207","01","IVA","1","1","   ",0.00,"1","1","1"})
	    AADD(aRecnoSFC,{"207","02","SUN","1","1","   ",0.00,"1","1","1"})		
		AADD(aRecnoSFC,{"501","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"502","01","IVE","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"503","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"504","01","IVF","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"505","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"506","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"507","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"508","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"509","01","IVA","1","1","   ",0.00,"1","1","1"})		
		AADD(aRecnoSFC,{"509","02","IPS","1","1","   ",0.00,"1","1","1"})						
	    AADD(aRecnoSFC,{"510","01","IVA","1","1","   ",0.00,"1","1","3"})
	    AADD(aRecnoSFC,{"510","02","SUN","1","1","   ",0.00,"1","1","3"})		
		AADD(aRecnoSFC,{"900","01","IVS","1","1","   ",0.00,"1","1","3"})
	ElseIf cPaisLoc == "POR"                                           
		AADD(aRecnoSFC,{"001","01","ARB","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"132","01","ARB","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"150","01","ARB","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"151","01","ACE","3","3","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"152","01","SRV","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","ARB","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"502","01","ACE","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"511","01","SRV","2","3","   ",0.00,"1","1","3"})
	ElseIf cPaisLoc == "EUA"
		AADD(aRecnoSFC,{"001","01","STX","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"501","01","STX","1","1","   ",0.00,"1","1","1"})
	ElseIf cPaisLoc == "COL"
		AADD(aRecnoSFC,{"100","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"100","02","ICA","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"100","03","RV0","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"100","04","RF0","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"101","01","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"101","02","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"101","03","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"101","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"103","01","ICA","2","2","ICA",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"103","02","IV1","1","1","IV1",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"103","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"103","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"104","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"104","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"104","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"104","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"105","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"105","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"105","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"105","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"106","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"106","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"106","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"106","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"107","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"107","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"107","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"107","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"108","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"108","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"108","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"108","04","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"109","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"109","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"109","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"109","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"110","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"110","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"110","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"110","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"111","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"111","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"111","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"111","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"112","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"112","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"112","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"112","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"113","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"113","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"113","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"113","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"114","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"114","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"114","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"114","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"115","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"115","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"115","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"115","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"116","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"116","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"116","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"116","04","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"117","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"117","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"117","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"117","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"118","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"118","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"118","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"118","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"119","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"119","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"119","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"119","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"120","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"120","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"120","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"120","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"121","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"121","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"121","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"121","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"123","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"123","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"123","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"123","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"124","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"124","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"124","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"124","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"125","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"125","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"125","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"125","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"126","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"126","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"126","03","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"126","04","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"127","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"127","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"127","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"127","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"128","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"128","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"128","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"128","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"129","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"129","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"129","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"129","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"130","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"130","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"130","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"130","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"131","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"131","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"131","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"131","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"132","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"132","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"132","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"132","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"133","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"133","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"133","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"133","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"134","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"134","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"134","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"134","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"135","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"135","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"135","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"135","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"136","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"136","02","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"136","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"136","04","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"350","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"350","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"350","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"351","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"351","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"351","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"352","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"352","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"352","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"353","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"353","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"353","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"354","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"354","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"354","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"355","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"355","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"355","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"356","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"356","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"356","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"357","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"357","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"357","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"358","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"358","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"358","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"359","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"359","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"359","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"360","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"360","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"360","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"361","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"361","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"361","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"362","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"362","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"362","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"363","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"363","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"363","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"364","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"364","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"364","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"365","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"365","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"365","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"366","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"366","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"366","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"367","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"367","02","IV2","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"367","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"368","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"368","02","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"369","01","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"369","02","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"369","03","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"370","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"370","02","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"370","03","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"371","01","RF0","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"371","02","IV0","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"371","03","ICA","2","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","IV1","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","02","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","03","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","04","RF0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","01","IVA","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","02","RV0","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","03","ICA","2","2","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","04","RF0","2","2","   ",0.00,"1","1","3"})
	ElseIf cPaisLoc == "URU"                                           
		AADD(aRecnoSFC,{"001","01","COF","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"001","02","IVA","1","1","COF",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"002","01","COF","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"002","02","IV2","1","1","COF",0.00,"1","1","3"})
	    AADD(aRecnoSFC,{"003","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"004","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"004","02","BA2","2","2","   ",0.00,"1","1","2","1"})	 
		AADD(aRecnoSFC,{"005","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"005","02","BA3","2","2","   ",0.00,"1","1","2","1"})	
		AADD(aRecnoSFC,{"006","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"006","02","BA2","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"006","03","BA3","2","2","   ",0.00,"1","1","2","1"})	
		AADD(aRecnoSFC,{"101","01","IV3","3","3","   ",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"101","02","CFI","3","3","IV3",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"102","01","IV4","3","3","   ",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"102","02","CFI","3","3","IV4",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"110","01","PFI","3","3","IV3",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"110","02","IV3","3","3","PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"110","03","CFI","3","3","IV3;PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"110","04","INC","3","3","IV3;CFI;PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"120","01","PVI","3","3","IV3;CFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"120","02","IV3","3","3","PVI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"120","03","CFI","3","3","IV3;PVI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"120","04","FIS","3","3","IV3;PVI;CFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"120","05","INC","3","3","CFI;IV3;PVI;FIS",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"130","01","PFI","3","3","IV3",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"130","02","IV3","3","3","PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"130","03","CFI","3","3","IV3;PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"130","04","FIS","3","3","IV3;PFI;CFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"130","05","INC","3","3","CFI;IV3;PFI;FIS",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"140","01","FIS","3","3","   ",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"140","02","INC","3","3","FIS",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"150","01","IV4","3","3","   ",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"170","01","IVA","1","1","   ",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"170","02","RIV","2","3","IVA",0.00,"1","1","3",""})			
		AADD(aRecnoSFC,{"501","01","COF","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","02","IVA","1","1","COF",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","01","COF","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","02","IV2","1","1","COF",0.00,"1","1","3"})
	    AADD(aRecnoSFC,{"503","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"504","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"504","02","BA2","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"505","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"505","02","BA3","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"506","01","BA1","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"506","02","BA2","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"506","03","BA3","2","2","   ",0.00,"1","1","2","1"})
		AADD(aRecnoSFC,{"510","01","PFI","3","3","IV3",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"510","02","IV3","3","3","PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"510","03","CFI","3","3","IV3;PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"510","04","INC","3","3","IV3;CFI;PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"520","01","PVI","3","3","IV3;CFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"520","02","IV3","3","3","PVI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"520","03","CFI","3","3","IV3;PVI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"520","04","FIS","3","3","IV3;PVI;CFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"520","05","INC","3","3","CFI;IV3;PVI;FIS",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"530","01","PFI","3","3","IV3",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"530","02","IV3","3","3","PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"530","03","CFI","3","3","IV3;PFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"530","04","FIS","3","3","IV3;PFI;CFI",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"530","05","INC","3","3","CFI;IV3;PFI;FIS",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"540","01","FIS","3","3","   ",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"540","02","INC","3","3","FIS",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"550","01","IV4","3","3","   ",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"570","01","IVA","1","1","   ",0.00,"1","1","3",""})
		AADD(aRecnoSFC,{"570","02","RIV","2","3","IVA",0.00,"1","1","3",""})	
		AADD(aRecnoSFC,{"601","01","IV3","3","3","   ",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"601","02","CFI","3","3","IV3",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"602","01","IV4","3","3","   ",0.00,"1","1","2"})
		AADD(aRecnoSFC,{"602","02","CFI","3","3","IV4",0.00,"1","1","2"})			
	ElseIf cPaisLoc == "DOM"                                          
		AADD(aRecnoSFC,{"100","01","ITB","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"505","01","ITB","3","3","   ",0.00,"1","1","3"})				
		AADD(aRecnoSFC,{"001","01","ISS","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","ISS","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"002","01","ISC","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","01","ISC","1","1","   ",0.00,"1","1","3"})
	ElseIf cPaisLoc == "VEN"
		AADD(aRecnoSFC,{"001","01","IVA","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","IVA","3","3","   ",0.00,"1","1","3"})
	ElseIf cPaisLoc == "PER"
		AADD(aRecnoSFC,{"001","01","IGV","1","1","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"501","01","IGV","1","1","   ",0.00,"1","1","3"})
	ElseIf cPaisLoc == "COS"
		AADD(aRecnoSFC,{"001","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"501","01","IVA","1","1","   ",0.00,"1","1","1"})
		AADD(aRecnoSFC,{"002","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"502","01","IVC","3","3","   ",0.00,"1","1","3"})
		AADD(aRecnoSFC,{"003","01","ISS","1","1","   ",0.00,"2","1","3"})
		AADD(aRecnoSFC,{"503","01","ISS","1","1","   ",0.00,"2","1","3"})
	EndIf

    If Len(aRecnoSFC) > 0
	   DbSelectArea("SFC")
	   DbSetOrder(1)
	   For nI := 1 To Len(aRecnoSFC)
		  If !DbSeek(xFilial("SFC")+aRecnoSFC[nI][1]+aRecnoSFC[nI][2])
			  RecLock("SFC",.T.)
			  SFC->FC_COD      := aRecnoSFC[nI][1]
			  SFC->FC_ITEM 	   := aRecnoSFC[nI][2]
			  SFC->FC_IMPOSTO  := aRecnoSFC[nI][3]
			  SFC->FC_INCDUPL  := aRecnoSFC[nI][4]
			  SFC->FC_INCNOTA  := aRecnoSFC[nI][5]
			  SFC->FC_INCIMP   := aRecnoSFC[nI][6]
			  SFC->FC_BASE	   := aRecnoSFC[nI][7]
			  SFC->FC_CALCULO  := aRecnoSFC[nI][8]
			  SFC->FC_LIQUIDO  := aRecnoSFC[nI][9] 
	  		  SFC->FC_CREDITA  := aRecnoSFC[nI][10]
	  		  SFC->FC_FILIAL   := xFilial("SFC")
			  If Len(aRecnoSFC[nI]) > 10 .And. FieldPos("FC_AGRBASE") > 0
				  Replace FC_AGRBASE  With aRecnoSFC[nI][11]
			  Endif	  		  
			  MsUnlock()
		  EndIf
	   Next nI
    EndIf
EndIf

RestArea(aArea)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A051Gera³ Autor ³ Fernando Machima      ³ Data ³ 18/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera linha no aCols para visualizacao e edicao de impostos ³±±
±±³          ³ no TES                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A051GeraCols(ExpA1)            					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = aHeader      									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2A051   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A051GeraCols(aHeader)

Local nUsado		:= Len(aHeader)
Local nC			:= 0
Local nAcols		:= 0
Local cCampo        := ""

Aadd(oGetDados:aCols,Array(nUsado+1))
nAcols := Len(oGetDados:aCols)
For nC := 1 To nUsado
   cCampo:=Alltrim(aHeader[nC,2])
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Monta o array de 1 elemento vazio                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If aHeader[nC,8] == "C"
      If cCampo == "FC_ITEM"
         oGetDados:aCols[1][nC] := Repl("0",aHeader[nC,4]-1)+"1"
      Else
	     oGetDados:aCols[1][nC] := Space(aHeader[nC,4])
      EndIf
   ElseIf aHeader[nC,8] == "N"
      oGetDados:aCols[1][nC] := 0
   Endif
   If aHeader[nC,10] == "V"
      oGetDados:aCols[1][nC] := CriaVar("SFC",cCampo)
   EndIf
Next nC
oGetDados:aCols[nAcols,nUsado+1] := .F.

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A051ValO³ Autor ³ Fernando Machima      ³ Data ³ 18/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se imposto foi digitado no aCols                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M2A051ValOK()                 					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = aCols        									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM2A051   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A051ValOK()

Local lRet  := .T.
Local nPosImps    := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="FC_IMPOSTO"})
Local nPosIncNF   := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="FC_INCNOTA"})
Local nPosIncDup  := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="FC_INCDUPL"})
Local nPosCalc    := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="FC_CALCULO"})
Local nPosLiq     := aScan(oGetDados:aHeader,{|x|AllTrim(x[2])=="FC_LIQUIDO"})
Local lImpEmpty   := Empty(oGetDados:aCols[oGetDados:nAT][nPosImps])  //Verifica se o Imposto nao foi preenchido na GetDados

If !(oGetDados:aCols[oGetDados:nAT][len(oGetDados:aCols[oGetDados:nAT])])
	If nPosImps > 0
		If lImpEmpty
			If MsgYesNo(STR0021,STR0022)   //"Nao foi vinculado nenhum imposto ao TES. Confirma a gravacao?"###"Atencao"
			   lRet  := .T.
			Else
			   lRet  := .F.			
			EndIf   
		EndIf
	EndIf
	
	If lRet
		If nPosIncDup > 0
			If Empty(oGetDados:aCols[oGetDados:nAT][nPosIncDup]) .And. !lImpEmpty
				HELP(2,"",STR0015,STR0016)  //"Campo obrigatorio Incrementa Duplicata nao preenchido."###"Determine se o imposto incide na Duplicata(1=Incide;2=Subtrai;3=Nao Incide)"                
				lRet  := .F.
			EndIf
		EndIf
	EndIf
	
	If lRet
		If nPosIncNF > 0
			If Empty(oGetDados:aCols[oGetDados:nAT][nPosIncNF]) .And. !lImpEmpty
				HELP(2,"",STR0013,STR0014)  //"Campo obrigatorio Incrementa Nota Fiscal nao preenchido."###"Determine se o imposto incide na Nota Fiscal(1=Incide;2=Subtrai;3=Nao Incide)"                
				lRet  := .F.
			EndIf
		EndIf
	EndIf
	
	If lRet
		If nPosCalc > 0
			If Empty(oGetDados:aCols[oGetDados:nAT][nPosCalc]) .And. !lImpEmpty
				HELP(2,"",STR0017,STR0018)  //"Campo obrigatorio Tipo de Calculo nao preenchido."###"Determine o tipo de calculo do imposto(1=Item;2=Total)"
				lRet  := .F.
			EndIf
		EndIf
	EndIf
	
	If lRet
		If nPosLiq > 0
			If Empty(oGetDados:aCols[oGetDados:nAT][nPosLiq]) .And. !lImpEmpty
				HELP(2,"",STR0019,STR0020)  //"Campo obrigatorio Calcula Sobre Liquido nao preenchido."###"Determine se o imposto incide sobre o valor liquido ou bruto(1=Sobre o liquido;2=Sobre o bruto)"
				lRet  := .F.
			EndIf
		EndIf
	EndIf
EndIf

Return (lRet)