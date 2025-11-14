#Include "PROTHEUS.CH"
#INCLUDE "QNCA130.CH"
#INCLUDE "FiveWin.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCA130  ³ Autor ³ Leandro 				³ Data ³ 13/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Etapa x Habilidade    						  ³±±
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
				 {STR0002, "QNCA130ATU"	, 0, 2 },;	    //"Visualizar"
				 {STR0003, "QNCA130ATU"	, 0, 3 },;	    //"Incluir"
				 {STR0004, "QNCA130ATU"	, 0, 4, 82 },;	//"Alterar"
				 {STR0005, "QNCA130ATU"	, 0, 5, 3 }} 	//"Excluir"

Return aRotina

Function QNCA130()
PRIVATE cCadastro := STR0006//"Etapa x Habilidade"
PRIVATE aRotina   := MenuDef()

If !QNCHECK()
	Return(NIL)
Endif	

DbSelectArea("QUQ")
DbSetOrder(1)

mBrowse( 6, 1,22,75,"QUQ")

DbSelectArea("QUQ")
Set Filter To
DbSetOrder(1)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCA130ATU³ Autor ³ Leandro				³ Data ³13/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do cadastro de Etapa x Habilidade				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCA130ATU(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCA130ATU                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QNCA130ATU(cAlias,nReg,nOpc)
Local oDlg
Local bCampo := { |nCPO| Field(nCPO) }
Local nI     := 0
Local aTela  := {}
Local aGets  := {}
Local lOk    := .F.

AjustaSXB()
AjustaSX3()
AjustaSX7()

DbSelectArea("QUQ")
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
	M->QUQ_FILIAL:= xFilial("QUQ") 
Else
   For nI := 1 To FCount()
       M->&( Eval( bCampo, nI ) ) := FieldGet( nI )
   Next nI
EndIf

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro)	FROM 005,000 TO 250,570 OF oMainWnd PIXEL
EnChoice("QUQ",nReg,nOpc,,,,,{15,2,110,280},,)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk := If(Obrigatorio(aGets,aTela) .And. A130Valid(nOpc),oDlg:End(),.F.)},	{||lOk := .F.,oDlg:End()})CENTERED

If (!lOk) .Or. nOpc == 2
	Return NIL
Endif
	
If nOpc == 5
	RecLock("QUQ", .F.)
	dbDelete()
	MsUnLock()
	dbSkip()                                                                
Else
	If nOpc == 3
		If A130Valid()
			RecLock( "QUQ", .T. )
		Else
			Return()
		Endif	
	Else
		RecLock( "QUQ", .F. )
	EndIf
	For nI := 1 TO FCount()
		FieldPut(nI,M->&(Eval(bCampo,nI)))
	Next nI
	MsUnlock()                  
	FKCOMMIT()
End                                                   

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A130Valid ³ Autor ³ Leandro                ³ Data ³13/02/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a existencia da habilidades cadastradas para uma   ³±±
±±³			 ³ mesma etapa          									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A130Valid                                            	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A130Valid(nOpc)
Local lRetorno  := .T.
Local aArea 	:= GetArea()

dbSelectArea("QUQ")
dbSetOrder(1)
dbSeek( xFilial("QUQ")+AllTrim(M->QUQ_TPACAO)+AllTrim(M->QUQ_HABIL))

If Empty(M->QUQ_TPACAO)
	MsgAlert(STR0008)//"Campo codigo da acao nao foi preenchido"
	lRetorno := .F.
Else
	If Empty(M->QUQ_HABIL)
		MsgAlert(STR0009)//"Campo habilidade nao foi preenchido"
		lRetorno := .F.
	Else
		If Found() .And. nOpc == 3 
			MSGAlert(STR0007)//"Amarracao Etapa x Habilidade ja cadastrados."
			lRetorno := .F.
		EndIf
	Endif
Endif

RestaRea(aArea)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AjustaSX7 ³ Autor ³ Leandro               ³Data  ³ 28/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta Gatilhos - para retornar a descricao da etapa        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QNCA130													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX7()

Local aArea	:= GetArea()

dbSelectArea("SX7")
dbSetOrder(1)
If !dbSeek("QUQ_TPACAO")       
	Reclock("SX7",.T.)
	SX7->X7_CAMPO	:= "QUQ_TPACAO"
	SX7->X7_SEQUENC	:= "001"
	SX7->X7_REGRA	:= "QID->QID_DESCTP"
	SX7->X7_CDOMIN	:= "QUQ_DESETA"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "QID"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= 'xFilial("QID")+M->QUQ_TPACAO'
	SX7->X7_PROPRI	:= "S"
	MsUnLock()	
Else
	If Alltrim(SX7->X7_CHAVE) <> 'xFilial("QID")+M->QUQ_TPACAO'
		RecLock("SX7",.f.)
		SX7->X7_CHAVE	:= 'xFilial("QID")+M->QUQ_TPACAO'
		MsUnlock()	
	Endif
Endif

dbSelectArea("SX7")
dbSetOrder(1)
If !dbSeek("QUQ_HABIL")       
	Reclock("SX7",.T.)
	SX7->X7_CAMPO	:= "QUQ_HABIL"
	SX7->X7_SEQUENC	:= "001"
	SX7->X7_REGRA	:= "RBG->RBG_DESC"
	SX7->X7_CDOMIN	:= "QUQ_DESHAB"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "S"
	SX7->X7_ALIAS	:= "RBG"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:= 'xFilial("RBG")+M->QUQ_HABIL'
	SX7->X7_PROPRI	:= "S"
	MsUnLock()	
Else
	If Alltrim(SX7->X7_CHAVE) <> 'xFilial("RBG")+M->QUQ_HABIL'
		Reclock("SX7",.F.)
		SX7->X7_CHAVE	:= 'xFilial("RBG")+M->QUQ_HABIL'
		MsUnlock()
	Endif
Endif

RestArea(aArea)

Return Nil
		
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³AjustaSX3 ³ Autor ³ Leandro               ³Data  ³ 30/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta campos da QUQ									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QNCA130													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()
Local aArea	:= GetArea()

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUQ_TPACAO")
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
	If SX3->X3_F3 <> "QXF3"
		Reclock("SX3",.F.)	
		SX3->X3_F3 := "QXF3"
		MsUnLock()	
	Endif     	
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUQ_HABIL")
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

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUQ_DESETA")
	If SX3->X3_RELACAO <> "IF(!INCLUI,Posicione('QID',1,xFilial('QID')+QUQ->QUQ_TPACAO,'QID_DESCTP'),'')" 
		Reclock("SX3",.F.)	
		SX3->X3_RELACAO := "IF(!INCLUI,Posicione('QID',1,xFilial('QID')+QUQ->QUQ_TPACAO,'QID_DESCTP'),'')" 
		MsUnLock()		                                                                                   
	Endif	

	If SX3->X3_BROWSE <> "S"
		Reclock("SX3",.F.)	
		SX3->X3_BROWSE := "S"
		MsUnLock()	
	Endif
	
Endif

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QUQ_DESHAB")
	If SX3->X3_RELACAO <> "IF(!INCLUI,Posicione('RBG',1,xFilial('RBG')+QUQ->QUQ_HABIL,'RBG_DESC'),'')"
		Reclock("SX3",.F.)	
		SX3->X3_RELACAO := "IF(!INCLUI,Posicione('RBG',1,xFilial('RBG')+QUQ->QUQ_HABIL,'RBG_DESC'),'')"
		MsUnLock()		                                                                                   
	Endif	

	If SX3->X3_BROWSE <> "S"
		Reclock("SX3",.F.)	
		SX3->X3_BROWSE := "S"
		MsUnLock()	
	Endif

	If !Empty(SX3->X3_OBRIGAT)
		Reclock("SX3",.F.)	
		SX3->X3_OBRIGAT := ""
		MsUnLock()	
	Endif

Endif


RestaRea(aArea)
Return                                                  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³Denis Martins       º Data ³  01/20/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Acerta consulta SXB - QXF2                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QNCA130                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aSXB := {{"QXF3  ",     "1",      "01",      "DB",       "Tipo de Acao",             "QID",     "Tipo de Accion",        "Action Type"},;
			   {"QXF3  ",     "2",      "01",      "01","Filial + Tp de Acao",               " ",  "Sucur+Tipo Accion", "Branch+Action Type"},;
			   {"QXF3  ",     "4",      "01",      "01",             "Código",      "QID_TPACAO",             "Codigo",               "Code"},;
			   {"QXF3  ",     "4",      "01",      "02",          "Descrição",      "QID_DESCTP",        "Descripcion",        "Description"},;
			   {"QXF3  ",     "5",      "01",      "  ",                  " ", "QID->QID_TPACAO",                  " ",                  " "},; 
			   {"QXF3  ",     "5",      "02",      "  ",                  " ", "QID->QID_DESCTP",                  " ",                  " "}}			   

Local nX := 0

SXB->(dbSetOrder(1))             

// Verifica se a tabela SXB está atualizada
If SXB->(Dbseek( "QXF3  ")) .and. (SXB->XB_DESCSPA = " " .or. SXB->XB_DESCENG = " ")  
	SXB->(dbSeek("QXF3  "))
	While SXB->(!EOF()) .And. SXB->XB_ALIAS == "QXF3  "
		RecLock("SXB",.F.)
		DbDelete()
		MsUnLock()
		SXB->(dbSkip())
	EndDo
EndIf

If SXB->(!DBSeek( "QXF3  ")) 
	For nX := 1 To Len(aSXB)
		RecLock('SXB',.T.)
		SXB->XB_ALIAS   := aSXB[nX][1]
		SXB->XB_TIPO    := aSXB[nX][2]
		SXB->XB_SEQ     := aSXB[nX][3]
		SXB->XB_COLUNA  := aSXB[nX][4]
		SXB->XB_DESCRI  := aSXB[nX][5]
		SXB->XB_CONTEM  := aSXB[nX][6]
		SXB->XB_DESCSPA := aSXB[nX][7]		
		SXB->XB_DESCENG := aSXB[nX][8]		
		MsUnLock()
	Next
Endif	          

Return		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Q130NoHablºAutor  ³Microsiga           º Data ³  04/03/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a nota de habilidade do ambiente de treinamento	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³QNCA130                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Q130NoHabl(lDic)
Local aArea := GetArea()
Local oDlgN                       
Local oListBox
Local cVlrHb
Local lConfOK := .F.
Local aEtapa := {}
Local cVlrEts := ""
Local cSeek
Local nPQURVal
Local nAchQUR := 0
Local lRet := .T.
Local nPQURHab
Local nPQURDes 

Default lDic := .F.

If lDic
	cSeek := M->QUR_HABIL
	nPQURHab  := Ascan(aHeader,{|x| x[2] = "QUR_HABIL"})	
	nPQURVal  := Ascan(aHeader,{|x| x[2] = "QUR_NOTAHB"})	
	nPQURDes  := Ascan(aHeader,{|x| x[2] = "QUR_DESHAB"})	
	//Verifica se a habilidade ja existe no aCols

	nAchQUR := Ascan(aCols,{|x| Alltrim(x[1]) = Alltrim(M->QUR_HABIL)})		
	
	If nAchQUR > 0 
		MessageDlg("O codigo da habilidade ja esta cadastrado!")		
		M->QUR_HABIL := CriaVar("QUR_HABIL",.T.) 
		If nPQURHab > 0 
			aCols[n,nPQURHab]:= CriaVar("QUR_HABIL",.T.) 
		Endif
		If nPQURDes > 0
			aCols[n,nPQURDes]:= CriaVar("QUR_DESHAB",.T.)			
		Endif	
		lRet := .f.
	Endif		
Else
	cSeek := M->QUQ_HABIL
Endif
If lRet
	dbSelectArea("RBG")
	dbSetOrder(1)
	If dbSeek(xFilial("RBG")+cSeek)
		dbSelectArea("RBK")
		dbSetOrder(1)
		If dbSeek(xFilial("RBK")+RBG->RBG_ESCALA)            
			dbSelectArea("RBL")
			dbSetOrder(1)
			If dbSeek(xFilial("RBL")+RBK->RBK_ESCALA)
				While !RBL->(Eof())
					If RBL->RBL_FILIAL+RBL->RBL_ESCALA == RBG->RBG_FILIAL+RBG->RBG_ESCALA
						Aadd(aEtapa,{RBL->RBL_ITEM,Alltrim(Str(RBL->RBL_VALOR))})		
					Endif	
					dbSkip()
				Enddo
			Else
				MessageDlg(STR0010) //"Nao existe Escala cadastrada no ambiente de Treinamento"
			Endif	
	
		    If Len(aEtapa) > 0
				DEFINE MSDIALOG oDlgN TITLE OemToAnsi(STR0011) FROM 005,000 TO 180,320 OF oMainWnd PIXEL	 //"Escolha o Item/Valor"
				
					@ 005,003 LISTBOX oListBox VAR cVlrHb	FIELDS HEADER TitSX3("RBL_ITEM")[1],TitSX3("RBL_VALOR")[1],;
								           SIZE 154,60 OF oDlgN PIXEL
							
					oListBox:SetArray(aEtapa)                                               
					oListBox:bLine  := {||{aEtapa[oListBox:nAt,1],cVlrEts := aEtapa[oListBox:nAt,2]}}
				
					DEFINE SBUTTON FROM 70,10	S	 TYPE 1 ACTION {|| lConfOK := .T., oDlgN:End() }  ENABLE OF oDlgN PIXEL
				
				ACTIVATE MSDIALOG oDlgN CENTERED VALID lConfOk
				If lConfOK
					If lDic
						M->QUR_NOTAHB := cVlrEts	
						If nPQURVal > 0 
							aCols[n,nPQURVal] := cVlrEts
						Endif
					Else
						M->QUQ_NOTAHB := cVlrEts
					Endif
				Endif	
			Else
				MessageDlg(STR0012)//"Nao existe(m) item(ns)/valor(es) cadastrados no ambiente de Treinamento!"			
			Endif
		Else
			MessageDlg(STR0013)//"Escala nao cadastrada no ambiente de Treinamento!"
		Endif
	Else
		MessageDlg(STR0014) //"Nao existe habilidade cadastrada no ambiente de Treinamento!"
	Endif
Endif

Return lConfOK