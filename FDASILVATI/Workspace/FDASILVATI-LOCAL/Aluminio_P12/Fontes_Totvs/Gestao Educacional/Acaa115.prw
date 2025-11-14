#Include "Protheus.ch"
#Define TOT_DOC 20 //--  Total de documentos pendentes.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA115A ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Verifica se o Aluno atende os requisitos    ³±±
±±³          ³para Monitoria.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA115A( nPosConcur, nPosDiscip, nPosCurso, nPosPerLet, nPosHabili )

Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local lInscOk := .F.
Local aRet    := ACScriptReq( JBH->JBH_NUM )
Local cCodDis := ""
Local cNumRa  := ""
Local cNumIns := CriaVar( 'JEP_NUMINS' )
Local lGrvOk  := .F.

If Empty( aRet )
	Return( .F. )
EndIf

cConcurso := aRet[nPosConcur] //-- Concurso
cCodDis   := aRet[nPosDiscip] //-- Disciplina
cCodCur   := aRet[nPosCurso]  //-- Curso
cPerLet   := aRet[nPosPerLet] //-- Periodo Letivo
cCodHab   := aRet[nPosHabili] //-- Habilitacao
cNumRa    := JBH->JBH_CODIDE  //-- Ra do Aluno

//-- Verifica se o aluno cursou a disciplina disponivel para Monitoria.
cQuery := "SELECT JBE.JBE_NUMRA FROM " + RetSqlName("JBE") + " JBE, " + RetSqlName("JC7") + " JC7"
cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_ATIVO  = '1' AND"
cQuery += " JBE.JBE_NUMRA  = '" + cNumRa + "' AND"
cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND"
cQuery += " JC7.JC7_NUMRA  = JBE.JBE_NUMRA AND"
cQuery += " JC7.JC7_DISCIP = '" + cCodDis + "' AND"
cQuery += " JC7.JC7_MEDFIM >= 8 AND ("
cQuery += " JC7.JC7_SITUAC = '2' OR"
cQuery += " JC7.JC7_SITUAC = '8' ) AND"
cQuery += " JBE.D_E_L_E_T_ = ' ' AND"
cQuery += " JC7.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )

//-- Verifica se a inscricao pode ser realizada.
lInscOk := (cAlias)->( !Eof() )

If !lInscOk
	//-- Caso não seja encontrada a disciplina disponivel, verifica se o aluno cursou uma disciplina equivalente.
	cAlias := GetNextAlias()
	cQuery := "SELECT JBE.JBE_NUMRA FROM " + RetSqlName("JBE") + " JBE, " + RetSqlName("JC8") + " JC8, " + RetSqlName("JC7") + " JC7"
	cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
	cQuery += " JBE.JBE_NUMRA  = '" + cNumRA + "' AND"
	cQuery += " JBE.JBE_ATIVO  = '1' AND"
	cQuery += " JC8.JC8_FILIAL = '" + xFilial("JC8") + "' AND"
	cQuery += " JC8.JC8_DISC2 = '" + cCodDis + "' AND ("
	cQuery += " JC8.JC8_TIPO = '1' OR"
	cQuery += " JC8.JC8_TIPO = '2' )  AND"
	cQuery += " JC7.JC7_FILIAL = '" + xFilial("JC7") + "' AND"
	cQuery += " JC7.JC7_NUMRA  = JBE.JBE_NUMRA AND"
	cQuery += " JC7.JC7_DISCIP = JC8.JC8_DISC1 AND"
	cQuery += " JC7.JC7_MEDFIM >= 8 AND ("
	cQuery += " JC7.JC7_SITUAC = '2' OR"
	cQuery += " JC7.JC7_SITUAC = '8' ) AND"
	cQuery += " JBE.D_E_L_E_T_ = ' ' AND"
	cQuery += " JC8.D_E_L_E_T_ = ' ' AND
	cQuery += " JC7.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
	
	//-- Verifica se a inscricao pode ser realizada.
	lInscOk := (cAlias)->( !Eof() )
EndIf

If lInscOk
	Begin Transaction
		lGrvOk := U_ACAA115B( cConcurso, cCodDis, cCodCur, cPerLet, cCodHab, cNumRa, cNumIns )
	End Transaction

	If lGrvOk
		If __lSX8
			ConfirmSX8()
		EndIf
	
		RecLock( "JBH", .F. )
		JBH->JBH_STATUS := StrZero( 1, Len( JBH->JBH_STATUS ) ) //-- Deferido.
		JBH->( MsUnLock() )	
	Else
		If	__lSX8
			RollBackSX8()
		EndIf
	EndIf
Else
	If	__lSX8
		RollBackSX8()
	EndIf

	RecLock( "JBH", .F. )
	JBH->JBH_STATUS := StrZero( 2, Len( JBH->JBH_STATUS ) ) //-- Indeferido.
	JBH->( MsUnLock() )	
EndIf	

Return( lInscOk )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA115B ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Executa a Inscricao do Aluno para Monitoria ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA115B( cConcurso, cCodDis, cCodCur, cPerLet, cCodHab, cNumRa, cNumIns )
Local lRet := .T.

//-- Header do Calendario de Provas.
JGP->( dbSetOrder( 1 ) )
If JGP->( MsSeek( xFilial("JGP") + cConcurso + cCodDis + cCodCur + cPerLet + cCodHab ) )

	JEP->( dbSetOrder( 2 ) )
	If !JEP->( MsSeek( xFilial("JEP") + cConcurso + Padr( cNumRa, TamSX3("JEP_NUMRA")[1] ) + cCodCur + cPerLet + cCodHab + cCodDis ) )
		RecLock( "JEP", .T. )
		JEP->JEP_FILIAL := xFilial("JEP")
		JEP->JEP_NUMINS := cNumIns
		JEP->JEP_CODCON := JGP->JGP_CODCON
		JEP->JEP_NUMRA  := cNumRa
		JEP->JEP_CODCUR := JGP->JGP_CODCUR
		JEP->JEP_PERLET := JGP->JGP_PERLET
		JEP->JEP_CODHAB := JGP->JGP_CODHAB
		JEP->JEP_CODDIS := JGP->JGP_CODDIS
		//JEP->JEP_SITPRO := StrZero( 3, Len( JEP->JEP_SITPRO ) )
		JEP->( MsUnLock() )
		
		//-- Itens do Calendario de Provas.
		JEO->( dbSetOrder( 1 ) )
		JEO->( MsSeek( cSeekJEO := xFilial("JEO") + JGP->( JGP_CODCON + JGP_CODCUR + JGP_PERLET + JGP_CODHAB + JGP_CODDIS ) ) )
		While JEO->( !Eof() .And. JEO_FILIAL + JEO_CODCON + JEO_CODCUR + JEO_PERLET + JEO_CODHAB + JEO_CODDIS ==  cSeekJEO )
			
			RecLock( "JEQ", .T. )
			JEQ->JEQ_FILIAL := xFilial("JEQ")
			JEQ->JEQ_NUMINS := cNumIns
			JEQ->JEQ_TIPPRO := JEO->JEO_TIPPRO
			JEQ->JEQ_SITPR  := StrZero( 3, Len( JEQ->JEQ_SITPR ) ) //-- Nao consta.
			JEQ->( MsUnLock() )
			
			JEO->( dbSkip() )
		EndDo		
	Else
		MsgStop( OemToAnsi( "O Aluno : " + cNumRa + "já foi inscrito nesse Concurso." ) )
		lRet := .F.
	EndIf
Else
	MsgStop( OemToAnsi( "Não existe Concurso cadastrado." ) )
	lRet := .F.
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA115C ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Validacao na digitacao do script.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA115C( cCampo )
Local lRet   := .T.

JGP->( dbSetOrder( 1 ) )
If !JGP->( MsSeek( xFilial("JGP") + M->( JBH_SCP01 + JBH_SCP02 + JBH_SCP03 + JBH_SCP04 + JBH_SCP05 ) ) )
	Help(" ", 1, "REGNOIS")
	lRet := .F.
EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA115B ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Impressao do Protocolo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA115D()
Local aDados	:= {}
Local aOpcoes	:= {}
Local nDias		:= 0
Local nCont		:= 0
Local nInd		:= 0
Local nValor	:= 0
Local cRA		:= PadR(JBH->JBH_CODIDE, TamSX3("JA2_NUMRA")[1])
Local cUteis	:= ""
Local cDoc      := ""
Local cSituacao := " "

//-- Posiciona no curso ativo do aluno e o cadastro de alunos.
JBE->( dbSetOrder( 3 ) )

If ! JBE->( dbSeek( xFilial( "JBE" ) + "1" + SubStr( JBH->JBH_CODIDE, 1, TamSX3("JA2_NUMRA")[1] ) ) )
	JBE->( dbSetOrder( 1 ) )
	JBE->( dbSeek( xFilial( "JBE" ) + SubStr( JBH->JBH_CODIDE, 1, TamSX3("JA2_NUMRA")[1] ) ) )
EndIf

JAH->( dbSetOrder( 1 ) )
JAH->( dbSeek( xFilial( "JAH" ) + JBE->JBE_CODCUR ) )

JA2->( dbSetOrder( 1 ) )
JA2->( dbSeek( xFilial( "JA2" ) + cRA ) )

Do Case
	Case JBE->JBE_ATIVO == "1"
		aOpcoes := RetSx3Box(Posicione("SX3",2,"JBE_SITUAC","X3_CBOX"),,,14)
		If Val(JBE->JBE_SITUAC) >= 1 .and. Val(JBE->JBE_SITUAC) <= Len(aOpcoes)
			cSituacao := aOpcoes[Val(JBE->JBE_SITUAC)][3]
		EndIf
	Case JBE->JBE_ATIVO == "2"
		cSituacao := "Inativo"
	Case Val(JBE->JBE_ATIVO) > 2
		aOpcoes := RetSx3Box(Posicione("SX3",2,"JBE_ATIVO","X3_CBOX"),,,14)
		If Val(JBE->JBE_ATIVO) <= Len(aOpcoes)
			cSituacao := aOpcoes[Val(JBE->JBE_ATIVO)][3]
		EndIf
EndCase

AAdd( aDados, { "RA"      , JBH->JBH_CODIDE															} )
AAdd( aDados, { "NOME"    , JA2->JA2_NOME									    						} )
AAdd( aDados, { "EMAIL"   , JA2->JA2_EMAIL															} )
AAdd( aDados, { "FCOML"   , JA2->JA2_FCOML															} )
AAdd( aDados, { "FRESID"  , JA2->JA2_FRESID															} )
AAdd( aDados, { "PASTA"   , JA2->JA2_PASTA 															} )
AAdd( aDados, { "ARQMOR"  , JA2->JA2_ARQMOR															} )
AAdd( aDados, { "CURSO"   , JAH->JAH_DESC										    					} )
AAdd( aDados, { "SERIE"   , JBE->JBE_PERLET															} )
AAdd( aDados, { "HABILI"  , Posicione( "JDK", 1, xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")         } )
AAdd( aDados, { "TURMA"   , JBE->JBE_TURMA															} )
AAdd( aDados, { "SITUACAO", cSituacao 												    				} )
AAdd( aDados, { "AASS"    , JBE->JBE_ANOLET + "-" + JBE->JBE_PERIOD							} )
AAdd( aDados, { "UNIDADE" , Posicione( "JA3", 1, xFilial("JA3") + JAH->JAH_UNIDAD, "JA3_DESLOC")	} )

//-- Preenche os documentos pendentes do prontuario do aluno.
JC6->( dbSetOrder( 1 ) )
JC6->( dbSeek( xFilial( "JC6" ) + cRA ) )

Do While JC6->( ! EoF() .and. xFilial( "JC6" ) == JC6_FILIAL .and. JC6_NUMRA == cRA )
	
	//-- Caso chegue no limite de 20 documentos, encerra a adicao de documentos.
	If nCont == TOT_DOC
		Exit
	EndIf
	
	If JC6->JC6_STATUS == "1" //-- Pendente.
		nCont ++
		cDoc  := JC6->JC6_DOC + " - " + Tabela( "F0", JC6->JC6_DOC, .F. )
		AAdd( aDados, { "DA" + AllTrim( Str( nCont ) ), cDoc } )
		AAdd( aDados, { "DS" + AllTrim( Str( nCont ) ), cDoc } )
	EndIf
	
	JC6->( dbSkip() )
EndDo

//-- Atualiza as opcoes do array que nao serao preenchidas por documentos pendentes.
If nCont < TOT_DOC
	nCont	:= nCont + 1
	cDoc 	:= " "
	For nInd := nCont To TOT_DOC
		AAdd( aDados, { "DA" + AllTrim( Str( nInd ) ), cDoc } )
		AAdd( aDados, { "DS" + AllTrim( Str( nInd ) ), cDoc } )
	Next nInd
EndIf

//-- Verifica o numero de dias para entrega.
nDias := A410DtPart( JBH->JBH_DATA, .F., .T. ) 

AAdd( aDados, { "cDescd" 	, " " } )
AAdd( aDados, { "cCurd"    , " "	} )
AAdd( aDados, { "cTurd"    , " "	} )
AAdd( aDados, { "cTurMd"   , " "	} )
AAdd( aDados, { "cUNIDD"   , " "	} )

If nDias <= 1
	nDias := 1
EndIf	

If JBF->JBF_DUTEIS == "1"
	If nDias > 1
		cUteis	:= " dias úteis"
	Else
		cUteis	:= " dia útil"
	EndIf	
Else
	cUteis := " dia(s)"
EndIf

AAdd( aDados, { "PROTOCOLO"  , JBH->JBH_NUM } )
AAdd( aDados, { "A_PARTIR_DE", LTrim( Str( nDias ) ) + cUteis } )
AAdd( aDados, { "DESCRICAO"  , RTrim( JBF->JBF_COD ) + " - " + RTrim( JBF->JBF_DESC ) } )
AAdd( aDados, { "VALOR"      , Transform( nValor, "@E 99,999,999.99" ) } )
AAdd( aDados, { "HOJE"       , JBH->JBH_DATA } )
AAdd( aDados, { "FUNCIONARIO", cUserName } )

//-- Emite o protocolo de Inscricao para Monitoria.
ACImpDoc( JBF->JBF_DOCUM, aDados )

Return( .T. )