#Include "PROTHEUS.CH"
#INCLUDE "QNCA150.CH"
#INCLUDE "FiveWin.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCA150  ³ Autor ³ Leandro 				³ Data ³ 15/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Tipos de Documento x Etapa					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQNC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()

Local aRotina := {{STR0001, "AxPesqui"	, 0, 1,,.F.},;	//"Pesquisar"
				 {STR0002, "QNCA150ATU"	, 0, 2 },;	    //"Visualizar"
				 {STR0003, "QNCA150ATU"	, 0, 3 },;	    //"Incluir"
				 {STR0004, "QNCA150ATU"	, 0, 4, 82 },;	//"Alterar"
				 {STR0005, "QNCA150ATU"	, 0, 5, 3 }} 	//"Excluir"

Return aRotina

Function QNCA150()
PRIVATE cCadastro := STR0006//"Cadastro de Tipos de Documento x Etapa"
PRIVATE aRotina   := MenuDef()

DbSelectArea("QUT")
DbSetOrder(1)

If !QNCHECK()
	Return(NIL)
Endif	

mBrowse( 6, 1,22,75,"QUT")

DbSelectArea("QUT")
Set Filter To
DbSetOrder(1)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCA150ATU³ Autor ³ Leandro				³ Data ³15/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do cadastro de Tipos de Documentos X Etapa      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCA150ATU(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCA150ATU                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QNCA150ATU(cAlias,nReg,nOpc)
Local oDlg
Local bCampo := { |nCPO| Field(nCPO) }
Local nI     := 0
Local aTela  := {}
Local aGets  := {}
Local lOk    := .F.

AjustaSX7()
AjustaSXB()
AjustaSX3()

DbSelectArea("QUT")
DbSetOrder(1)

If nOpc == 3 
   For nI := 1 To FCount()
       cCampo := Eval( bCampo, nI )
       lInit  := .F.
       If ExistIni( cCampo )
          lInit := .T.
          M->&( cCampo ) := InitPad( SX3->X3_RELACAO )
          If ValType( M->&( cCampo ) ) = "C"
             M->&( cCampo ) := PADR( M->&( cCampo ),SX3->X3_TAMANHO )
          EndIf
          If M->&( cCampo ) == Nil
             lInit := .F.
          EndIf
       EndIf
       If !lInit
          M->&( cCampo ) := FieldGet( nI )
          If ValType( M->&( cCampo ) ) = "C"
             M->&( cCampo ) := Space( Len( M->&( cCampo ) ) )
          ElseIf ValType( M->&( cCampo ) ) = "N"
             M->&( cCampo ) := 0
          ElseIf ValType( M->&( cCampo ) ) = "D"
             M->&( cCampo ) := CtoD( "  /  /  " )
          ElseIf ValType( M->&( cCampo ) ) = "L"
             M->&( cCampo ) := .f.
          EndIf
       EndIf
   Next nI
	M->QUT_FILIAL:= xFilial("QUT") 
Else
   For nI := 1 To FCount()
       M->&( Eval( bCampo, nI ) ) := FieldGet( nI )
   Next nI
EndIf

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro)	FROM 050,000 TO 210,610 OF oMainWnd PIXEL
EnChoice("QUT",nReg,nOpc,,,,,{015,2,075,300},,)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk := If(Obrigatorio(aGets,aTela),oDlg:End(),.F.)},	{||lOk := .F.,oDlg:End()})CENTERED

If (!lOk) .Or. nOpc == 2
	Return NIL
Endif
	
If nOpc == 5
	RecLock("QUT", .F.)
	dbDelete()
	MsUnLock()
	dbSkip()
Else
	If nOpc == 3
		If QNC150Valid()
			RecLock( "QUT", .T. )
		Else
			Return()
		Endif	
	Else
		RecLock( "QUT", .F. )
	EndIf
	For nI := 1 TO FCount()
		FieldPut(nI,M->&(Eval(bCampo,nI)))
	Next nI
	MsUnlock()                  
	FKCOMMIT()
Endif	

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNC150Valid ³ Autor ³ Leandro              ³ Data ³15/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia de documentos cadastradas para uma    ³±±
±±³			 ³ mesma etapa          									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A150Valid                                            	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QNC150Valid()
Local lRetorno  := .T.
Local aArea 	:= GetArea()

dbSelectArea("QUT")
dbSetOrder(1)
dbSeek( xFilial("QUT")+AllTrim(M->QUT_ETAPA)+AllTrim(M->QUT_TIPODC))

If Empty(M->QUT_ETAPA)
	MSGAlert(STR0008)//"Campo Etapa nao foi informado."
	lRetorno := .F.
Else
	If Empty(M->QUT_TIPODC)
		MSGAlert(STR0009)//"Campo Tipo de documento nao foi informado"
		lRetorno := .F.
	Else
		If Found() 
			MSGAlert(STR0007)//"Tipo de documento jA cadastrado para essa etapa."
			lRetorno := .F.
		Endif
	Endif		
EndIf

RestaRea(aArea)

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNC150IniEtapa³ Autor ³ Leandro            ³ Data ³15/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a descrica da etapa								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNC150IniEtapa                                          	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ X3_RELACAO do campo QUT_DESETA                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Q150IniEtapa(cEtapa)
Local cDesc := ""
Local aArea := GetArea()

dbSelectArea("QID")
dbSetOrder(1)
dbSeek( xFilial("QID")+AllTrim(cEtapa))

If Found() 
	cDesc := QID->QID_DESCTP
EndIf

RestaRea(aArea)

Return(cDesc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNC150IniDoc  ³ Autor ³ Leandro            ³ Data ³15/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a descrica da documento  						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNC150IniDoc                                          	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ X3_RELACAO do campo QUT_DESDOC                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Q150IniDoc(cDOC)
Local cDesc := ""
Local aArea := GetArea()

dbSelectArea("QUU")
dbSetOrder(1)
dbSeek( xFilial("QUU")+AllTrim(cDOC))

If Found() 
	cDesc := QUU->QUU_DESCDO
EndIf

RestaRea(aArea)

Return(cDesc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AjustaSX7 ³ Autor ³ Leandro               ³Data  ³ 28/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta Gatilhos - para retornar a descricao da etapa e do   ³±±
±±³          ³documento 											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QNCA150													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX7()
Local aArea	:= GetArea()
dbSelectArea("SX7")
dbSetOrder(1)


If !dbSeek("QUT_ETAPA")       
	Reclock("SX7",.T.)
	SX7->X7_CAMPO	:= "QUT_ETAPA"
	SX7->X7_SEQUENC	:= "001"
	SX7->X7_REGRA	:= "QID->QID_DESCTP"
	SX7->X7_CDOMIN	:= "QUT_DESETA"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "QID"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= 'xFilial("QID")+M->QUT_ETAPA'
	SX7->X7_PROPRI	:= "S"
	MsUnLock()	
Endif

If !dbSeek("QUT_TIPODC")       
	Reclock("SX7",.T.)
	SX7->X7_CAMPO	:= "QUT_TIPODC"
	SX7->X7_SEQUENC	:= "001"
	SX7->X7_REGRA	:= "QUU->QUU_DESCDO"
	SX7->X7_CDOMIN	:= "QUT_DESDOC"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "QUU"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= 'xFilial("QUU")+M->QUT_TIPODC'
	SX7->X7_PROPRI	:= "S"
	MsUnLock()
Else
	If Upper(AllTrim(SX7->X7_CDOMIN)) <> "QUT_DESDOC"
		RecLock("SX7",.F.)
		SX7->X7_SEEK   := "S"   
		SX7->X7_CDOMIN := "QUT_DESDOC"
		SX7->X7_ALIAS  := "QUU"
		SX7->X7_ORDEM  := 1
		SX7->X7_CHAVE  := 'xFilial("QUU")+M->QUT_TIPODC'
		MsUnlock()
	EndIf
Endif

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AjustaSX3 ³ Autor ³ Leandro               ³Data  ³ 19/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta campos da QUT									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QNCA150													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()
Local aArea	:= GetArea()

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUT_FILIAL")       
	If SX3->X3_USADO <> "€€€€€€€€€€€€€€€"
		Reclock("SX3",.F.)
		SX3->X3_USADO:= "€€€€€€€€€€€€€€€"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUT_TIPODC")       
	If SX3->X3_F3 <> "QUU"
		Reclock("SX3",.F.)
		SX3->X3_F3:= "QUU"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUT_ETAPA")       
	If SX3->X3_F3 <> "QXF2"
		Reclock("SX3",.F.)
		SX3->X3_F3:= "QXF2"
		MsUnLock()	
	Endif		
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUT_TIPODC")
	If SX3->X3_WHEN <> "INCLUI"
		Reclock("SX3",.F.)	
		SX3->X3_WHEN := "INCLUI"
		MsUnLock()	
	Endif
Endif


dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUT_ETAPA")
	If SX3->X3_WHEN <> "INCLUI"
		Reclock("SX3",.F.)	
		SX3->X3_WHEN := "INCLUI"
		MsUnLock()	
	Endif 
	If SX3->X3_TRIGGER <> "S"
		Reclock("SX3",.F.)	
		SX3->X3_TRIGGER := "S"
		MsUnLock()	
	Endif
Endif 

RestaRea(aArea)
Return                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCATUSXB ³ Autor ³ Leandro S Sabino      ³ Data ³19/11/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Criacao de pergunta especifica					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aSXB   := {}
Local aEstrut:= {}
Local aArea	 := GetArea()
Local i      := 0
Local j      := 0

aEstrut:= { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"} 

aadd(aSXB,{"QXF2  ",; 	//Alias
	"1",;	    		//Tipo
	"01",;		   		//Sequencia
	"DB",;				//Coluna
	"Tipo de Acao",;    //Descricao portugues
	"",;                //Descricao espanhol
	"",;	    		//Descricao ingles
	"QID",;             //Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",; 	//Alias
	"2",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Codigo",;  	    //Descricao portugues
	"Codigo",;          //Descricao espanhol
	"Code",;	    	//Descricao ingles
	"",;             	//Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",; 	//Alias
	"3",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Cadastra Novo",;   //Descricao portugues
	"Incluye Nuevo",;   //Descricao espanhol
	"Add New",;	    	//Descricao ingles
	"01",;              //Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",;	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Filial",;          //Descricao portugues
	"Sucursal",;        //Descricao espanhol
	"Branch",;	    	//Descricao ingles
	"QID_FILIAL",;      //Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",;	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"02",;				//Coluna
	"Codigo",;    		//Descricao portugues
	"Codigo",;          //Descricao espanhol
	"Code",;	    	//Descricao ingles
	"QID_TPACAO",;      //Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",;  //Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"03",;				//Coluna
	"Descricao",;    	//Descricao portugues
	"Descripcion",;     //Descricao espanhol
	"Description",;	    //Descricao ingles
	"QID_DESCTP",;      //Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",;  //Alias
	"5",;	    		//Tipo
	"01",;		   		//Sequencia
	"",;				//Coluna
	"",;    			//Descricao portugues
	"",;                //Descricao espanhol
	"",;	    		//Descricao ingles
	"QID->QID_TPACAO",; //Contem 
	""})                //WContem

aadd(aSXB,{"QXF2  ",;  //Alias
	"5",;	    		//Tipo
	"02",;		   		//Sequencia
	"",;				//Coluna
	"",;    			//Descricao portugues
	"",;                //Descricao espanhol
	"",;	    		//Descricao ingles
	"QID->QID_DESCTP",; //Contem 
	""})                //WContem

/*aadd(aSXB,{"QXF   ",;	//Alias
	"8",;	    		//Tipo
	"01",;		   		//Sequencia
	"",;				//Coluna
	"",;    			//Descricao portugues
	"",;                //Descricao espanhol
	"",;	    		//Descricao ingles
	"QID",;             //Contem 
	""})                //WContem  */
	
aadd(aSXB,{"QUU   ",;   //Alias
	"1",;	    		 //Tipo
	"01",;		   		 //Sequencia
	"DB",;			     //Coluna
	"Tipo de Documento",;//Descricao portugues
	"Tipo de Documento",;//Descricao espanhol
	"Tipo de Documento",;//Descricao ingles
	"QUU",;              //Contem 
	""})                 //WContem

aadd(aSXB,{"QUU   ",;  //Alias
	"2",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Filial+Tipo Doc",; //Descricao portugues
	"Filial+Tipo Doc",; //Descricao espanhol
	"Filial+Tipo Doc",; //Descricao ingles
	"",;                //Contem 
	""})                //WContem

aadd(aSXB,{"QUU   ",;  //Alias
	"3",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Cadastra Novo",;   //Descricao portugues
	"Incluye Cadastra Novo",;//Descricao espanhol
	"Add New",;         //Descricao ingles
	"01",;              //Contem 
	""})                //WContem

aadd(aSXB,{"QUU   ",;	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"01",;				//Coluna
	"Codigo Doc",; 		//Descricao portugues
	"Codigo Doc",;      //Descricao espanhol
	"Codigo Doc",;      //Descricao ingles
	"QUU_TIPODC",;      //Contem 
	""})                //WContem
	
aadd(aSXB,{"QUU   ",;	//Alias
	"4",;	    		//Tipo
	"01",;		   		//Sequencia
	"02",;				//Coluna
	"Desc. Doc",; 		//Descricao portugues
	"Desc. Doc",;       //Descricao espanhol
	"Desc. Doc",;       //Descricao ingles
	"QUU_DESCDO",;      //Contem 
	""})                //WContem

aadd(aSXB,{"QUU   ",;	//Alias
	"5",;	    		//Tipo
	"01",;		   		//Sequencia
	"",;				//Coluna
	"",; 	   			//Descricao portugues
	"",;       			//Descricao espanhol
	"",;       			//Descricao ingles
	"QUU->QUU_TIPODC",; //Contem 
	""})                //WContem

aadd(aSXB,{"QUU   ",;	//Alias
	"5",;	    		//Tipo
	"02",;		   		//Sequencia
	"",;				//Coluna
	"",; 	   			//Descricao portugues
	"",;       			//Descricao espanhol
	"",;       			//Descricao ingles
	"QUU->QUU_DESCDO",; //Contem 
	""})                //WContem 

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][2])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			RecLock("SXB",.T.)
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

RestArea(aArea)

Return 
