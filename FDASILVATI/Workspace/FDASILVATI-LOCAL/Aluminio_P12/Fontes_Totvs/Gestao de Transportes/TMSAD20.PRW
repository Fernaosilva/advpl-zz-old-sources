#Include 'TMSAD20.ch'
#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSAD20  ³ Autor ³Vitor Raspa            ³ Data ³ 28.Ago.06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastro de Documentos Exigidos X Fornecedores               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAD20()

Private cCadastro := STR0001 //-- 'Documentos Exigidos X Fornecedores'
Private aRotina	  := MenuDef()

AjustaSX3()
AjustaSX7()
TMSAD20HP()

MBrowse( ,,,,'DD1')

RetIndex('DD1')
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAD20Mnt³ Autor ³ Vitor Raspa           ³ Data ³ 28.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao de Documentos Exigidos X Fornecedores           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20Mnt(cExpC1, nExpN1, nExpN2, aExpA1, lExpL1, lExpL2) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExpC1 = Alias do arquivo                                   ³±±
±±³          ³nExpN1 = Numero do registro                                 ³±±
±±³          ³nExpN2 = Opcao selecionada                                  ³±±
±±³          ³aExpA2 = Array com a Estrutura de cAlias (cExpC1)           ³±±
±±³          ³lExpL1 = Processo para realizar a Liberacao Temporaria?     ³±±
±±³          ³lExpL2 = Exibe o botao 'Mais Detalhes' na Enchoice?         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAD20Mnt( cAlias, nReg, nOpc, aStruct, lLibTemp, lDetail ) 
Local oEnchoice    := Nil
Local lOk          := .F.
Local oDlg         := Nil
Local aSize        := {}
Local aObjects     := {}
Local aInfo        := {}
Local aNoFields    := {'DD3_CODFOR', 'DD3_LOJFOR', 'DD3_OK'}
Local aYesFields   := {}
Local aAltCposEnch := Nil
Local aAltCposGetD := Nil
Local aButtons     := Nil
Local nMaxLin      := 99
Local cQuery       := ''
Local cAliasQry    := ''
Local cQueryB      := ''
Local cAliasQryB   := ''
Local nAux         := 0
Local lContinua    := .T.

Private oGetDados  := Nil
Private aHeader    := {}
Private aCols      := {}
Private aPosObj    := {}
Private aTela[0][0]
Private aGets[0]

Default cAlias   := 'DD1'
Default nReg	 := 1
Default nOpc	 := 2
Default lLibTemp := .F.
Default lDetail  := .F.

/* Verifica se o registro n„o est  em uso por outra esta‡„o. */   
If nOpc == 4 .Or. nOpc == 5 //-- 4=Alteracao ; 5=Exclusao
	If !SoftLock("DD1")
		Return Nil
	EndIf	
EndIf
If !lLibTemp .And. !lDetail
	AAdd( aNoFields, 'DD3_TOLERA' )
ElseIf lLibTemp
	aAltCposEnch := {}
	aAltCposGetD := {'DD3_TOLERA'}
EndIf

If lDetail
	aButtons := {{'DESTINOS',{|| TMSAD20Det() } , STR0007, STR0008 }} //-- 'Mais Detalhes...' # 'Mais Det.'
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura variaveis da Enchoice³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( cAlias, nOpc==3 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura variaveis da GetDados Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMSFillGetDados( 	nOpc, 'DD3', 1, xFilial( 'DD3' ) + M->(DD1_CODFOR+DD1_LOJFOR) ,; 
					{ ||  DD3->(DD3_FILIAL + DD3_CODFOR + DD3_LOJFOR ) },;
				 	{ || .T. }, aNoFields,	aYesFields )

cAliasQry  := GetNextAlias()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se pode prosseguir com a Exclusao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 5 //-- Exclusao
	cQuery := "SELECT DUC.DUC_CODDOC, DUC.DUC_CODFOR, DUC.DUC_LOJFOR"
	cQuery += " FROM " + RetSQLName('DUC') + " DUC"
	cQuery += " WHERE DUC.DUC_FILIAL = '" + xFilial('DUC') + "' AND"
	cQuery += " DUC.DUC_CODFOR = '" + DD1->DD1_CODFOR + "' AND"
	cQuery += " DUC.DUC_LOJFOR = '" + DD1->DD1_LOJFOR + "' AND"
	cQuery += " (
	For nAux := 1 To Len(aCols)
		cQuery += " DUC.DUC_CODDOC = '" + GDFieldGet('DD3_CODDOC',nAux) + "'" 
		If nAux < Len(aCols)
			cQuery += " OR "
		EndIf
	Next
	cQuery += " ) AND"
	cQuery += " DUC.D_E_L_E_T_ = ''"
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasQry, .F., .T.)
	lContinua := (cAliasQry)->(EoF()) 
	(cAliasQry)->(DbCloseArea())

	If !lContinua
		Help('',1,'TMSAD2005') //-- 'Existem bloqueios de viagem referente a este Fornecedor. Exclusao nao permitida.'
		Return
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³BLOQUEIO DE EXCLUSAO CASO REALIZADA ALGUMA MANUTENCAO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasQryB := GetNextAlias()
	cQueryB := "SELECT DD5_CODDOC, DD5_CODFOR "
	cQueryB += "FROM " + RetSQLName('DD5') + " DD5 "
	cQueryB += "JOIN " + RetSQLName('DD3') + " DD3 ON DD5_CODDOC = DD3_CODDOC "
	cQueryB += "WHERE DD5_CODFOR = '" + DD1->DD1_CODFOR + "' "
	cQueryB += "AND DD5.D_E_L_E_T_ = '' "
	cQueryB += "AND DD3.D_E_L_E_T_ = '' "
	cQueryB += "GROUP BY DD5_CODFOR,DD5_CODDOC "
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryB), cAliasQryB, .F., .T.)
    
    If (cAliasQryB)->(!EoF())
    	Help('',1,'TMSAD3008')//Exclusão não permitida. Ja foi realizada a manutenção deste documento")

  	    (cAliasQryB)->(DbCloseArea()) 	
        DD1-> ( MsUnLock() )

    	Return
    Endif
    (cAliasQryB)->(DbCloseArea()) 	
    
EndIf


If lLibTemp
	nMaxLin := Len(aCols)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche o Numero do Item³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(GDFieldGet("DD3_ITEM",1))
	GDFieldPut("DD3_ITEM",StrZero(1,Len(DD3->DD3_ITEM)),1)
EndIf
	
//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 85, 100, .T., .T. } )
AAdd( aObjects, { 235, 235, .T., .T. } )
aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj	:= MsObjSize( aInfo, aObjects,.T.)

//-- Ajuste do Ponteiro da tabela da GetDados para nao 
//-- Trazer sujeira na adicao de novas linhas, quando a operacao for
//-- de alteracao de registro.
DD3->(DbGoTo(0))

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
oEnchoice	:= MsMGet():New( cAlias, nReg, nOpc,,,,, aPosObj[1],aAltCposEnch,3,,,,,,.T.)

oGetDados 	:= MSGetDados():New(	aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ],; 
											nOpc, 'TMSAD20LOk','TMSAD20TOk','+DD3_ITEM',;
											IIf((nOpc==3 .Or. nOpc==4) .And. !lLibTemp,.T.,Nil),;
											aAltCposGetD,,,nMaxLin)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg,	{|| If(TMSAD20TOk(), ( lOk := .T.,oDlg:End()), lOk := .F. )} ,;
													{|| lOk := .F., oDlg:End()},,aButtons) CENTERED

If nOpc != 2 .And. lOk
	TMSAD20Grv( M->DD1_CODFOR, M->DD1_LOJFOR, nOpc, lLibTemp )
EndIf

DD1-> ( MsUnLock() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAD20LOk³ Autor ³ Vitor Raspa           ³ Data ³ 28.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes da linha da GetDados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20LOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAD20LOk()
Local lRet      	:= .T.
Local aCpoCheck 	:= {'DD3_CODDOC'}

If !GDDeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
	//-- Analisa se ha itens duplicados na GetDados.
	lRet := GDCheckKey(aCpoCheck,4)
EndIf 

If lRet .And. !GDDeleted(n)
	If Empty(GDFieldGet('DD3_TOLERA',n))
		If GDFieldGet('DD3_PRXAPR',n) < dDataBase
			Help('',1,'TMSAD2004') //-- "Data para apresentacao do documento invalida!"
			lRet := .F.
		EndIf
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAD20TOk³ Autor ³ Vitor Raspa           ³ Data ³ 17.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tudo Ok da GetDados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20TOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAD20TOk()
Local lRet	:= .T.
Local nAux
Local nDel	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a Enchoice³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := Obrigatorio( aGets, aTela )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a GetDados Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := TMSAD20LOk()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se as linhas estao Ativas³
//³GetDados Principal                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	nDel := 0	
	For nAux := 1 To Len(aCols)
		If aCols[nAux,Len(aHeader)+1]
			nDel++
		EndIf
	Next
	If Len(aCols) == nDel
		Help('',1,'TMSAD2001') //--'Informe pelo menos um Documento para o Fornecedor'
		lRet := .F.
	EndIf
EndIf 

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAD20Grv ³ Autor ³ Vitor Raspa          ³ Data ³ 28.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20Grv( cExpC1, cExpC2, nExpN1 )                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExpC1 : Codigo do Fornecedor                              ³±±
±±³          ³ cExpC2 : Loja do Fornecedor                                ³±±
±±³          ³ nExpN1 : Opcao Selecionada                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAD20Grv( cCodFor, cLojFor, nOpc, lLibTemp )
Local nAux	     := 0
Local nAux2	     := 0
Local cQuery     := ''
Local cAliasQry  := ''
Local aAvaliaBlq := {}
Local aArea      := GetArea()
Local aAreaDD1   := DD1->(Getarea())
Local aAreaDD3   := DD3->(Getarea())
Local aRetUsr    := PswRet()

Begin Transaction
	If	nOpc == 5                                           
		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//³ EXCLUSAO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄ¿
		//³CABECALHO³
		//ÀÄÄÄÄÄÄÄÄÄÙ
		RecLock('DD1', .F.)
		DbDelete()
		MsUnLock()
	
		//ÚÄÄÄÄÄ¿
		//³ITENS³
		//ÀÄÄÄÄÄÙ
		DD3->(DbSetOrder(1))
		While DD3->( MsSeek( xFilial('DD3') + cCodFor + cLojFor, .F. ) )
			RecLock('DD3', .F.)
			DbDelete()
			MsUnLock()
		EndDo
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ INCLUSAO/ALTERACAO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄ¿
		//³CABECALHO³
		//ÀÄÄÄÄÄÄÄÄÄÙ
		RecLock("DD1",(nOpc == 3))
		Aeval( dbStruct(),{|aFieldName,nI| FieldPut( nI, If('FILIAL' $ aFieldName[1],;
													   xFilial( "DD1" ), M->&(aFieldName[1]) ) ) } )
		MsUnLock()

		//ÚÄÄÄÄÄ¿
		//³ITENS³
		//ÀÄÄÄÄÄÙ
		For nAux := 1 To Len( aCols )
			DD3->(dbSetOrder(1))
			If	!GDDeleted( nAux ) 
				If	DD3->( MsSeek( xFilial('DD3') + cCodFor + cLojFor + GDFieldGet( 'DD3_ITEM', nAux ), .F. ) )
					RecLock('DD3', .F.)
				Else
					RecLock('DD3', .T.)
					DD3->DD3_FILIAL := xFilial('DD3')
					DD3->DD3_CODFOR  := cCodFor
					DD3->DD3_LOJFOR  := cLojFor
				EndIf
			
				For nAux2 := 1 To Len(aHeader)
					If	aHeader[nAux2,10] != 'V'
						FieldPut(FieldPos(aHeader[nAux2,2]), aCols[nAux,nAux2])
					EndIf
				Next
				MsUnLock()
			
			    If lLibTemp .And. !Empty(GDFieldGet('DD3_TOLERA',nAux))
				    cAliasQry := GetNextAlias()
					//-- Verifica se Existem Bloqueios relacionado ao Documento
					//-- que esta sendo lancada a data de Tolerancia. Caso afirmativo, elimina o bloqueio
					cQuery := "SELECT DUC.DUC_CODBLQ,DUC.DUC_CODDOC,DUC.DUC_CODFOR,DUC.DUC_LOJFOR, DUC.R_E_C_N_O_ DUCRecNo "
					cQuery += "FROM " + RetSQLName('DUC') + " DUC, " + RetSQLName('DTQ') + " DTQ "
					cQuery += "WHERE DUC.DUC_FILIAL = '" + xFilial('DUC') + "' AND "
					cQuery += "DUC.DUC_CODFOR = '" + cCodFor + "' AND "
					cQuery += "DUC.DUC_LOJFOR = '" + cLojFor + "' AND "
					cQuery += "DUC.DUC_CODDOC = '" + GDFieldGet('DD3_CODDOC', nAux) + "' AND "
					cQuery += "DUC.DUC_STATUS = '1' AND "
					cQuery += "DUC.DUC_FILORI = DTQ.DTQ_FILORI AND "
					cQuery += "DUC.DUC_VIAGEM = DTQ.DTQ_VIAGEM AND "
					cQuery += "DTQ.DTQ_DATGER <= '" + DtoS(GDFieldGet('DD3_TOLERA',nAux)) + "' AND "
					cQuery += "DUC.D_E_L_E_T_ = '' "

					cQuery := ChangeQuery(cQuery)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
					While !(cAliasQry)->(EoF())
						DUC->(DbGoTo( (cAliasQry)->DUCRecNo ))
						//-- Monta Array para reavaliacao dos status
						AAdd( aAvaliaBlq, {	DUC->DUC_CODBLQ, DUC->DUC_CODFOR, DUC->DUC_LOJFOR,;
											DUC->DUC_CODMOT, DUC->DUC_DTAAPR, DUC->DUC_DTAAFA,;
											DUC->DUC_DTARET, .F. } )

						//-- Exclui o registro de Bloqueio									
						RecLock('DUC', .F.)
						DbDelete()
						MsUnLock()
						(cAliasQry)->(DbSkip())
					EndDo
					(cAliasQry)->(DbCloseArea())
					
					//Gravar o Historico na Liberacao Temporaria
					RecLock('DD5',.T.)
					DD5->DD5_FILIAL := xFilial('DD5')
					DD5->DD5_CODFOR := cCodFor
					DD5->DD5_LOJFOR := cLojFor
					DD5->DD5_CODDOC := GDFieldGet('DD3_CODDOC', nAux)
					DD5->DD5_DTAAPR := dDataBase
					DD5->DD5_RESPON := aRetUsr[1][2]
					DD5->DD5_TIPO := "2" //--Liberacao por Tolerancia
					DD5->(MsUnLock())
				EndIf
			Else
				If	DD3->( MsSeek( xFilial('DD3') + cCodFor + cLojFor + GDFieldGet( 'DD3_ITEM', nAux ), .F. ) )
					RecLock('DD3',.F.)
					DbDelete()
					MsUnLock()
				EndIf			
			EndIf
		Next
		TMSAvlBlqDoc( aAvaliaBlq )
	EndIf
End Transaction	

RestArea(aAreaDD1)
RestArea(aAreaDD3)
RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAD20Det ³ Autor ³ Vitor Raspa          ³ Data ³ 30.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe detalhes do Documento selecionado na GetDados        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20Det()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAD20Det()
Local aArea     := GetArea()
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local oDlg      := NIL
Local oLstBox   := NIL
Local aDados    := {}
Local cCodDoc   := CriaVar('DD0_CODDOC')
Local cDesDoc   := CriaVar('DD0_DESDOC')
Local cDesc     := ""
Local nSeek     := 0
Local aSx3Box   := RetSx3Box( Posicione('SX3', 2, 'DD5_TIPO', 'X3CBox()' ),,, 1 )

cQuery := "SELECT DD5.DD5_CODFOR, DD5.DD5_LOJFOR, DD5.DD5_CODDOC, DD5.DD5_DTAAPR, DD5.DD5_RESPON, DD5.DD5_TIPO "
cQuery += "FROM " + RetSQLName('DD5') + " DD5 "
cQuery += "WHERE DD5.DD5_FILIAL = '" + xFilial('DD5') + "' AND "
cQuery += "DD5.DD5_CODDOC = '" + GDFieldGet('DD3_CODDOC') + "' AND "
cQuery += "DD5.DD5_CODFOR = '" + DD1->DD1_CODFOR + "' AND "
cQuery += "DD5.DD5_LOJFOR = '" + DD1->DD1_LOJFOR + "' AND "
cQuery += "DD5.D_E_L_E_T_ = '' "
cQuery += "ORDER BY DD5.DD5_FILIAL, DD5.DD5_DTAAPR"
cQuery := ChangeQuery(cQuery)	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
TcSetField(cAliasQry,"DD5_DTAAPR","D",8,0)
If !(cAliasQry)->(EoF())
	While !(cAliasQry)->(EoF())
		If	( nSeek := Ascan( aSx3Box, { |x| x[ 2 ] == (cAliasQry)->DD5_TIPO } ) ) > 0
			cDesc :=  aSx3Box[ nSeek, 3 ]
		EndIf
		AAdd( aDados, {DD5->DD5_DTAAPR, (cAliasQry)->DD5_RESPON, cDesc } )
		(cAliasQry)->(DbSkip())
	EndDo

	cCodDoc := AllTrim(GDFieldGet('DD3_CODDOC')) 
	cDesDoc := GDFieldGet('DD3_DESDOC') 

	DEFINE MSDIALOG oDlg FROM 94 ,104 TO 442,655 TITLE STR0008 Of oMainWnd PIXEL //'Mais Detalhes...'
	@ 020,010 SAY RetTitle('DD1_CODFOR') OF oDlg PIXEL
	@ 028,010 MSGET M->DD1_CODFOR When .F. OF oDlg PIXEL

	@ 020,50 SAY RetTitle('DD1_LOJFOR') OF oDlg PIXEL
	@ 028,50 MSGET M->DD1_LOJFOR When .F. OF oDlg PIXEL

	@ 020,070 SAY RetTitle('DD1_NOMFOR') OF oDlg PIXEL
	@ 028,070 MSGET M->DD1_NOMFOR When .F. SIZE 150,010 OF oDlg PIXEL

	@ 045,010 SAY RetTitle('DD3_CODDOC') OF oDlg PIXEL
	@ 053,010 MSGET cCodDoc When .F. OF oDlg PIXEL
	
	@ 045,050 SAY RetTitle('DD3_DESDOC') OF oDlg PIXEL
	@ 053,050 MSGET cDesDoc When .F. OF oDlg PIXEL
	
										 	
	@ 070,002 LISTBOX oLstBox FIELDS HEADER	RetTitle('DD5_DTAAPR')+"/"+RetTitle('DD3_TOLERA'),;
										 	RetTitle('DD5_RESPON'),RetTitle('DD5_TIPO');
										 	OF oDlg SIZE 272,100 PIXEL
										 	
	oLstBox:SetArray(aDados)
	oLstBox:bLine := {|| {	aDados[ oLstBox:nAT, 1 ],;
							aDados[ oLstBox:nAT, 2 ], aDados[ oLstBox:nAT, 3 ]} }
							

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg,	{|| oDlg:End() } ,;
														{|| oDlg:End()}) CENTERED
	(cAliasQry)->(DbCloseArea())
Else
	Help('',1,'TMSAD2002') //-- 'Nao existe historio de Apresentacao para este Documento/Fornecedor'
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAD20Vld ³ Autor ³ Vitor Raspa          ³ Data ³ 28.Ago.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de Campos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAD20Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAD20Vld()
Local lRet		:= .T.
Local cCampo	:= ReadVar()
Local nFator    := 0
Local aAreaDD0  := DD0->(GetArea())

If cCampo == 'M->DD1_DTCALC' //-- Data para Calculo
	If !Empty(M->DD1_DIATRB)
		M->DD1_DTAAFA := M->DD1_DTCALC + M->DD1_DIATRB
	EndIf
	If !Empty(M->DD1_DTAAFA)
		M->DD1_DTARET := M->DD1_DTAAFA + M->DD1_DIAAFA
	EndIf
	
ElseIf cCampo == 'M->DD1_DIATRB' //-- Dias Trabalhados    
    M->DD1_DTAAFA := M->DD1_DTCALC + M->DD1_DIATRB
	If !Empty(M->DD1_DTAAFA)
		M->DD1_DTARET := M->DD1_DTAAFA + M->DD1_DIAAFA
	EndIf

ElseIf cCampo == 'M->DD1_DIAAFA' //-- Dias Afastado
	If !Empty(M->DD1_DTAAFA)
		M->DD1_DTARET := M->DD1_DTAAFA + M->DD1_DIAAFA
	EndIf

ElseIf cCampo == 'M->DD3_CODDOC'
	DD0->(DbSetOrder(1))
	If DD0->(MsSeek(xFilial('DD0') + M->DD3_CODDOC))
		If 	DD0->DD0_PESSOA == M->DD1_PESSOA .Or. DD0->DD0_PESSOA == 'N' .And.;
			( DD0->DD0_OBRIGA == '1' .Or. DD0->DD0_OBRIGA == '3' )
			lRet := .T.
		Else
			Help('',1,'TMSAD1001') //-- Documento Invalido para esta amarracao
			lRet := .F.
		EndIf

		If lRet
			If DD0->DD0_TIPPER == '1' //-- Diario
				nFator := 1
			ElseIf DD0->DD0_TIPPER == '2' //-- Mensal
				nFator := 30
			ElseIf DD0->DD0_TIPPER == '3' //-- Diario
				nFator := 365
			EndIf
			GDFieldPut('DD3_PRXAPR', (dDataBase + (DD0->DD0_PERAPR * nFator)), n)
		EndIf
	EndIf

ElseIf cCampo == 'M->DD3_PERAPR' 
	If !Empty(M->DD3_PERAPR) .And. !Empty(GDFieldGet('DD3_TIPPER',n))
		If GDFieldGet('DD3_TIPPER',n) == '1' //-- Diario
			nFator := 1
		ElseIf GDFieldGet('DD3_TIPPER',n) == '2' //-- Mensal
			nFator := 30
		ElseIf GDFieldGet('DD3_TIPPER',n) == '3' //-- Diario
			nFator := 365
		EndIf
		GDFieldPut('DD3_PRXAPR', (dDataBase + (M->DD3_PERAPR * nFator)), n)
	EndIf

ElseIf cCampo == 'M->DD3_TIPPER' 
	If !Empty(GDFieldGet('DD3_PERAPR',n)) .And. !Empty(M->DD3_TIPPER)
		If M->DD3_TIPPER == '1' //-- Diario
			nFator := 1
		ElseIf M->DD3_TIPPER == '2' //-- Mensal
			nFator := 30
		ElseIf M->DD3_TIPPER == '3' //-- Diario
			nFator := 365
		EndIf
		GDFieldPut('DD3_PRXAPR', (dDataBase + (GDFieldGet('DD3_PERAPR',n) * nFator)), n)
	EndIf

ElseIf cCampo == 'M->DD3_TOLERA'
	If !Empty(M->DD3_TOLERA)
		If GDFieldGet('DD3_PRXAPR',n) > M->DD3_TOLERA
			Help('',1,'TMSAD2003') //-- 'Data invalida!
			lRet := .F.
		ElseIf M->DD3_TOLERA <= GDFieldGet('DD3_PRXAPR',n)
			Help('',1,'TMSAD2007') //--Tolerancia tem que ser maior que a data da proxima apresentacao
			lRet := .F.
		EndIf
	Else
		DD3->(DbSetOrder(2))
		If DD3->(MsSeek(xFilial("DD3")+M->DD1_CODFOR+M->DD1_LOJFOR+GDFieldGet('DD3_CODDOC',n)))
			If !Empty(DD3->DD3_TOLERA)
				Help('',1,'TMSAD2006') //--Ja existe tolerancia registrada para este documento
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaDD0)
Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Rodolfo K. Rosseto         ³ Data ³01/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Private aRotina	  := {	{STR0002,'AxPesqui',0,1,0,.F.},;	//"Pesquisar"
						{ STR0003,'TMSAD20Mnt',0,2,0,.T.},; //'Visualizar'
						{ STR0004,'TMSAD20Mnt',0,3,0,.T.},; //'Incluir'
						{ STR0005,'TMSAD20Mnt',0,4,0,.T.},; //'Alterar'
						{ STR0006,'TMSAD20Mnt',0,5,0,.T.} } //'Excluir'

If ExistBlock("TMAD20MNU")
	ExecBlock("TMAD20MNU",.F.,.F.)
EndIf

Return(aRotina)       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSAD20   ºAutor  ³Microsiga           º Data ³  06/15/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³AJUSTA O HELP                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TMSAD20HP()
Local aHlpPor := {}
Local aHlpEsp := {}
Local aHlpIng := {}

AAdd(aHlpPor, "Exclusão não permitida.")
AAdd(aHlpPor, "Ja foi realizada a manutenção ")
AAdd(aHlpPor, "deste documento" )   

PutHelp("PTMSAD3008",aHlpPor,aHlpIng,aHlpEsp,.T.)

Return Nil

/*ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX3    ³ Autor ³Katia           	³ Data ³31.05.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua ajuste no Dicionario de Dados.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX3()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAD20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/    
Static Function AjustaSX3()              

Local aArea:= GetArea()

SX3->(dbSetOrder(2))
If SX3->(MsSeek("DD1_CODFOR")) .And. AllTrim(SX3->X3_VALID) <> "ExistCpo('SA2',M->DD1_CODFOR) .And. ExistChav('DD1',M->DD1_CODFOR+M->DD1_LOJFOR,,'EXISTFOR')"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "ExistCpo('SA2',M->DD1_CODFOR) .And. ExistChav('DD1',M->DD1_CODFOR+M->DD1_LOJFOR,,'EXISTFOR')"
	MsUnlock()
EndIf

If SX3->(MsSeek("DD1_LOJFOR")) .And. AllTrim(SX3->X3_VALID) <> "ExistCpo('SA2',M->(DD1_CODFOR+DD1_LOJFOR)) .And. ExistChav('DD1',M->DD1_CODFOR+M->DD1_LOJFOR,,'EXISTFOR')"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "ExistCpo('SA2',M->(DD1_CODFOR+DD1_LOJFOR)) .And. ExistChav('DD1',M->DD1_CODFOR+M->DD1_LOJFOR,,'EXISTFOR')"
	MsUnlock()
EndIf

RestArea(aArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX7 ³ Autor ³ Katia                 ³ Data ³31.05.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta o SX7 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX7()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAD20                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX7()

Local aArea:= GetArea()

SX7->(DbSetOrder(1)) //--X7_CAMPO+X7_SEQUENC
If SX7->(DbSeek('DD1_LOJFOR' + StrZero(1, Len(X7_SEQUENC)))) .And. SX7->X7_ALIAS <> 'SA2'
	RecLock('SX7', .F.)
	SX7->X7_ALIAS := "SA2"
	SX7->(MsUnLock())
EndIf 

RestArea(aArea)
Return Nil

