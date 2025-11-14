#INCLUDE "ACAA285.ch"
#Include "Protheus.ch"
#Define TOT_DOC 20 //--  Total de documentos pendentes.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA285A ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Verifica se o Aluno pode solicitar o documen³±±
±±³          ³to - Regra Script.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA285A( nPosCurso, nPosEmissao, nPosTpEmis )

Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local lRet    := .T.
Local cNumRa  := ""
Local aArea := GetArea()

cCodCur   := M->JBH_SCP01  //-- Curso
cEmissao  := M->JBH_SCP02  //-- Emissao - 1 = Diploma ; 2 = Certificado
cTpEmis   := M->JBH_SCP03  //-- Tipo Emissao - 1 = 1a Via ; 2 = 2a Via
cNumRa    := M->JBH_CODIDE //-- Ra do Aluno

If Empty( cNumRa )
	MsgStop( OemToansi( STR0001 ) ) //"O código do solicitante( Identif. ) não foi informado. Verifique o preenchimento deste campo na tela principal."
	lRet := .F.
EndIF

//-- Diploma - 1a Via
If lRet .And. cEmissao == "1" .And. cTpEmis == "1"
	
	//-- Verifico alocação do Aluno.
	JBE->( dbSetOrder( 1 ) )
	If JBE->( MsSeek( xFilial("JBE") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + cCodCur ) )	

		//-- Verifico Curso Vigente.
		JAH->( dbSetOrder( 1 ) )
		If JAH->( MsSeek( xFilial("JAH") + cCodCur ) )	
		
			//-- Verifico se o curso esta configurado para emissao de Diploma.
			JAF->( dbSetOrder( 1 ) )
			If JAF->( MsSeek( xFilial("JAF") + JAH->( JAH_CURSO + JAH_VERSAO ) ) ) .And.;
				JAF->JAF_DIPCER <> "1"
				
				MsgStop( OemToAnsi( STR0002 ) ) //"O curso informado não foi configurado para emissão de Diploma."
				lRet := .F.
			EndIf
			
			If lRet
				//-- Verifico Alunos X Cursos X Diplomas/Certificados.
				cQuery := "SELECT JDU_DCOLAC, JDU_STASIT, JDU_DENTR FROM " + RetSqlName("JDU")
				cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
				cQuery += " JDU_CURSO = '"  + JAH->JAH_CURSO  + "' AND"
				cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
				cQuery += " JDU_NUMRA = '"  + Padr( cNumRa, TamSX3("JDU_NUMRA")[1] ) + "' AND"
				cQuery += " D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery( cQuery )
				
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
				
				If (cAlias)->( !Eof() )
					
					//-- Verifico se o aluno fez a colação de grau.
					If Empty( (cAlias)->JDU_DCOLAC )
						MsgStop( STR0003 ) //"O aluno informado não fez a colação de grau."
						lRet := .F.
					EndIf
					
					//-- Verifico se o aluno possui pendencias..
					If lRet .And. (cAlias)->JDU_STASIT <> "1"
						MsgStop( STR0004 ) //"O aluno informado possui pendência Financeira e/ou Documentos."
						lRet := .F.
					EndIf
					
					//-- Verifico se o aluno ja recebeu a 1o Via do Diploma.
					If !Empty( (cAlias)->JDU_DENTR )
						MsgStop( STR0005 ) //"O aluno informado já recebeu a 1o Via do Diploma."
						lRet := .F.
					EndIf

				Else
					MsgStop( STR0006 ) //"Não existem Alunos X Cursos X Diplomas/Certificados cadastrados."
					lRet := .F.
				EndIf
				
				(cAlias)->( dbCloseArea() )
			EndIf
		Else
			MsgStop( STR0007 ) //"Não existe Curso Vigente cadastrado."
			lRet := .F.
		EndIf
	Else
		MsgStop( STR0008 ) //"Não existe alocação do aluno informado."
		lRet := .F.
	EndIf
	
//-- Diploma - 2a Via
ElseIf lRet .And. cEmissao == "1" .And. cTpEmis == "2"

	//-- Verifico alocação do Aluno.
	JBE->( dbSetOrder( 1 ) )
	If JBE->( MsSeek( xFilial("JBE") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + cCodCur ) )	
	
		//-- Verifico Curso Vigente.
		JAH->( dbSetOrder( 1 ) )
		If JAH->( MsSeek( xFilial("JAH") + cCodCur ) )	
		
			//-- Verifico se o curso esta configurado para emissao de Diploma.
			JAF->( dbSetOrder( 1 ) )
			If JAF->( MsSeek( xFilial("JAF") + JAH->( JAH_CURSO + JAH_VERSAO ) ) ) .And.;
				JAF->JAF_DIPCER <> "1"
					
				MsgStop( OemToAnsi( STR0002 ) ) //"O curso informado não foi configurado para emissão de Diploma."
				lRet := .F.
			EndIf

			If lRet
				//-- Verifico se o Aluno ja solicitou a 2o Via do Diploma.
				cQuery := "SELECT * FROM " + RetSqlName("JDU")
				cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
				cQuery += " JDU_CURSO = '"  + JAH->JAH_CURSO  + "' AND"
				cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
				cQuery += " JDU_NUMRA = '"  + cNumRa + "' AND"
				cQuery += " JDU_IDENT = '2' AND"
				cQuery += " D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery( cQuery )
				
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
				
				If (cAlias)->( !Eof() )
					MsgStop( STR0009 ) //"O aluno informado já solicitou a 2o Via do Diploma."
					lRet := .F.
				EndIf
				
				(cAlias)->( dbCloseArea() )
				
				cAlias := GetNextAlias()
				
				If lRet	
					//-- Verifico Alunos X Cursos X Diplomas/Certificados.
					cQuery := "SELECT * FROM " + RetSqlName("JDU")
					cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
					cQuery += " JDU_CURSO = '"  + JAH->JAH_CURSO  + "' AND"
					cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
					cQuery += " JDU_NUMRA = '"  + cNumRa + "' AND"
					cQuery += " D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery( cQuery )
					
					dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
					
					If (cAlias)->( !Eof() )
						
						//-- Verifico se o aluno ja recebeu a 1o Via do Diploma.
						If Empty( (cAlias)->JDU_DENTR )
							MsgStop( STR0010 ) //"O aluno informado ainda não recebeu a 1a Via do Diploma."
							lRet := .F.
						EndIf
						
						//-- Verifico se o aluno possui pendencias..
						If lRet .And. (cAlias)->JDU_STASIT <> "1"
							MsgStop( STR0004 ) //"O aluno informado possui pendência Financeira e/ou Documentos."
							lRet := .F.
						EndIf
					Else
						MsgStop( STR0006 ) //"Não existem Alunos X Cursos X Diplomas/Certificados cadastrados."
						lRet := .F.
					EndIf
					
					(cAlias)->( dbCloseArea() )
				EndIf
			EndIf
		Else
			MsgStop( STR0007 ) //"Não existe Curso Vigente cadastrado."
			lRet := .F.
		EndIf
	Else
		MsgStop( STR0008 ) //"Não existe alocação do aluno informado."
		lRet := .F.
	EndIf

//-- Certificado - 1a Via
ElseIf lRet .And. cEmissao == "2" .And. cTpEmis == "1"
	MsgStop( STR0011 ) //"Não existe Requerimento para retirada da 1o Via do Certificado."
	lRet := .F.

//-- Certificado - 2a Via
ElseIf lRet .And. cEmissao == "2" .And. cTpEmis == "2"

	//-- Verifico alocação do Aluno.
	JBE->( dbSetOrder( 1 ) )
	If JBE->( MsSeek( xFilial("JBE") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + cCodCur ) )	
	
		//-- Verifico Curso Vigente.
		JAH->( dbSetOrder( 1 ) )
		If JAH->( MsSeek( xFilial("JAH") + cCodCur ) )	
		
			//-- Verifico se o curso esta configurado para emissao de Diploma.
			JAF->( dbSetOrder( 1 ) )
			If JAF->( MsSeek( xFilial("JAF") + JAH->( JAH_CURSO + JAH_VERSAO ) ) ) .And.;
				JAF->JAF_DIPCER <> "2"
					
				MsgStop( OemToAnsi( STR0012 ) ) //"O curso informado não foi configurado para emissão de Certificado."
				lRet := .F.
			EndIf

			If lRet
				//-- Verifico se o Aluno ja solicitou a 2o Via do Certificado.
				cQuery := "SELECT * FROM " + RetSqlName("JDU")
				cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
				cQuery += " JDU_CURSO = '"  + JAH->JAH_CURSO  + "' AND"
				cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
				cQuery += " JDU_NUMRA = '"  + cNumRa + "' AND"
				cQuery += " JDU_IDENT = '2' AND"
				cQuery += " D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery( cQuery )
				
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
				
				If (cAlias)->( !Eof() )
					MsgStop( STR0013 ) //"O aluno informado já solicitou a 2o Via do Certificado."
					lRet := .F.
				EndIf
				
				(cAlias)->( dbCloseArea() )
				
				cAlias := GetNextAlias()

            If lRet
					//-- Verifico Alunos X Cursos X Diplomas/Certificados.
					cQuery := "SELECT * FROM " + RetSqlName("JDU")
					cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
					cQuery += " JDU_CURSO = '"  + JAH->JAH_CURSO  + "' AND"
					cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
					cQuery += " JDU_NUMRA = '"  + cNumRa + "' AND"
					cQuery += " D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery( cQuery )
					
					dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
					
					If (cAlias)->( !Eof() )
						
						//-- Verifico se o aluno ja recebeu a 1o Via do Certificado.
						If Empty( (cAlias)->JDU_DENTR )
							MsgStop( STR0014 ) //"O aluno informado ainda não recebeu a 1a Via do Certificado."
							lRet := .F.
						EndIf
						
						//-- Verifico se o aluno possui pendencias..
						If lRet .And. (cAlias)->JDU_STASIT <> "1"
							MsgStop( STR0004 ) //"O aluno informado possui pendência Financeira e/ou Documentos."
							lRet := .F.
						EndIf
					Else
						MsgStop( STR0006 ) //"Não existem Alunos X Cursos X Diplomas/Certificados cadastrados."
						lRet := .F.
					EndIf
					
					(cAlias)->( dbCloseArea() )
				EndIf
			EndIf
		Else
			MsgStop( STR0007 ) //"Não existe Curso Vigente cadastrado."
			lRet := .F.
		EndIf
	Else
		MsgStop( STR0008 ) //"Não existe alocação do aluno informado."
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA285B ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Verifica se o usuario do departamento pode  ³±±
±±³          ³mudar o status do Requerimento para Deferido -Regra Processa³±±
±±³          ³mento.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA285B( nPosCurso, nPosEmissao, nPosTpEmis )
Local lRet       := .T.
Local nA         := 0
Local aRet       := ACScriptReq( M->JBH_NUM )
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local lDoctoDisp := .F.
Local aArea      := GetArea()

cCodCur   := aRet[nPosCurso]   //-- Curso
cEmissao  := aRet[nPosEmissao] //-- Emissao - 1 = Diploma ; 2 = Certificado
cTpEmis   := aRet[nPosTpEmis]  //-- Tipo Emissao - 1 = 1a Via ; 2 = 2a Via
cNumRa    := JBH->JBH_CODIDE   //-- Ra do Aluno

//-- Verifico alocação do Aluno.
JBE->( dbSetOrder( 1 ) )
If JBE->( MsSeek( xFilial("JBE") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + cCodCur ) )	
	
	//-- Verifico Curso Vigente.
	JAH->( dbSetOrder( 1 ) )
	If JAH->( MsSeek( xFilial("JAH") + cCodCur ) )	

		cQuery := "SELECT JDU_NUMRA, MAX( JDU_ITEM ) JDU_ITEM FROM " + RetSqlName("JDU")
		cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
		cQuery += " JDU_CURSO  = '" + JAH->JAH_CURSO  + "' AND"
		cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
		cQuery += " JDU_NUMRA  = '" + cNumRa + "' AND"
		cQuery += " D_E_L_E_T_ = ' '"
		cQuery += " GROUP BY JDU_NUMRA"
		cQuery := ChangeQuery( cQuery )
						
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
		
		If (cAlias)->( !Eof() )
		
			JDU->( dbSetOrder( 3 ) )
			If JDU->( MsSeek( xFilial("JDU") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + (cAlias)->JDU_ITEM ) )
				lDoctoDisp := dDataBase >= JDU->JDU_DDISP
			EndIf
			
			For nA := 1 To Len( aCols )
				If !GDDeleted( nA ) .And. GDFieldGet( "JBI_STATUS", nA ) == "1" .And. !lDoctoDisp
				    lRet := .F.
				    Exit
				EndIf
			Next nA
			
			If !lRet
				MsgStop( STR0015 ) //"O Diploma\Certificado ainda não está disponivel, por esse motivo o Requerimento não pode ser Deferido.."
			EndIf
		EndIf
		
		(cAlias)->( dbCloseArea() )
	EndIf
EndIf

RestArea( aArea )

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA285C ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Executa a Regra Final do Requerimento       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA285C( nPosCurso, nPosEmissao, nPosTpEmis )

Local aRet    := ACScriptReq( M->JBH_NUM )
Local nA      := 0
Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local aRegCop := {}
Local aArea   := GetArea()

cCodCur   := aRet[nPosCurso]   //-- Curso
cEmissao  := aRet[nPosEmissao] //-- Emissao - 1 = Diploma ; 2 = Certificado
cTpEmis   := aRet[nPosTpEmis]  //-- Tipo Emissao - 1 = 1a Via ; 2 = 2a Via
cNumRa    := JBH->JBH_CODIDE   //-- Ra do Aluno

//-- Verifico se o Requerimento foi Deferido.
/*
If JBH->JBH_STATUS == StrZero( 1, Len( JBH->JBH_STATUS ) ) .And.;
	( cEmissao == "1" .And. cTpEmis == "2" .Or.;  //-- 2o via do Diploma.
	  cEmissao == "2" .And. cTpEmis == "2" )      //-- 2o via do Certificado.
*/
If cEmissao == "1" .And. cTpEmis == "2" .Or.;  //-- 2o via do Diploma.
	cEmissao == "2" .And. cTpEmis == "2"        //-- 2o via do Certificado.
	
	//-- Verifico alocação do Aluno.
	JBE->( dbSetOrder( 1 ) )
	If JBE->( MsSeek( xFilial("JBE") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + cCodCur ) )
		
		//-- Verifico Curso Vigente.
		JAH->( dbSetOrder( 1 ) )
		If JAH->( MsSeek( xFilial("JAH") + cCodCur ) )
			
			cQuery := "SELECT JDU_NUMRA, MAX( JDU_ITEM ) JDU_ITEM FROM " + RetSqlName("JDU")
			cQuery += " WHERE JDU_FILIAL = '" + xFilial("JDU") + "' AND"
			cQuery += " JDU_CURSO  = '" + JAH->JAH_CURSO  + "' AND"
			cQuery += " JDU_VERSAO = '" + JAH->JAH_VERSAO + "' AND"
			cQuery += " JDU_NUMRA  = '" + cNumRa + "' AND"
			cQuery += " D_E_L_E_T_ = ' '"
			cQuery += " GROUP BY JDU_NUMRA"
			cQuery := ChangeQuery( cQuery )
							
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
			
			If (cAlias)->( !Eof() )
			
				//-- Efetuo uma copia do registro origem para gerar um novo registro referente a re-emissao do Diploma\Certificado.

				dbSelectArea("JDU")
				dbSetOrder( 3 )
				If MsSeek( xFilial("JDU") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + (cAlias)->JDU_ITEM )
					
					For nA := 1 To FCount()
						If  "JDU_ITEM" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Soma1( (cAlias)->JDU_ITEM ) } )
						ElseIf "JDU_IDENT"  $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , "2" } )
						ElseIf "JDU_OFICIO" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Space( Len( JDU->JDU_OFICIO ) ) } )
						ElseIf "JDU_LOTE"   $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Space( Len( JDU->JDU_LOTE ) ) } )
						ElseIf "JDU_REGIST" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Space( Len( JDU->JDU_REGIST ) ) } )
						ElseIf "JDU_DDISP" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Ctod("") } )
						ElseIf "JDU_DENTR" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Ctod("") } )
						ElseIf "JDU_DREGIS" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Ctod("") } )
						ElseIf "JDU_LIVRO" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , Space( Len( JDU->JDU_LIVRO ) ) } )
						ElseIf "JDU_FOLHA" $ FieldName(nA)
							Aadd( aRegCop, { FieldName(nA) , 0 } )
						Else
							Aadd( aRegCop, { FieldName(nA) , FieldGet( nA ) } )
						EndIf
					Next nB
					
					//-- Gravo o novo registro referente a re-emissao do documento Diploma\Certificado.
					RecLock( "JDU", .T. )
					For nA := 1 To Len( aRegCop )
						FieldPut( FieldPos( aRegCop[nA, 1] ), aRegCop[nA, 2] )
					Next nA
					MsUnlock()
				EndIf
			EndIf
			
			(cAlias)->( dbCloseArea() )
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return( .T. )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA285D ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Executa a Regra para desconto na emissao da ³±±
±±³          ³1o Via do Diploma.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA285D( nPosCurso, nPosEmissao, nPosTpEmis, nValTit )

Local aRet  := ACScriptReq( JBH->JBH_NUM )
Local cCodCur, cEmissao, cTpEmis, cNumRa
Local nRet  := nValTit
Local aArea := GetArea()

If Empty( aRet )
	MsgStop( STR0016 ) //"Não foi possível ler os dados do Script. Entre em contato com o administrador do Sistema."
	Return( nRet )
EndIf

cCodCur  := aRet[nPosCurso  ]	//-- Curso.
cEmissao := aRet[nPosEmissao]	//-- Emissao - 1 = Diploma ; 2 = Certificado.
cTpEmis  := aRet[nPosTpEmis ]	//-- Tipo Emissao - 1 = 1a Via ; 2 = 2a Via.
cNumRa   := JBH->JBH_CODIDE	//-- Ra do Aluno.

//-- Diploma - 1o Via
If cEmissao == "1" .And. cTpEmis == "1"
	
	//-- Verifico alocação do Aluno.
	JBE->( dbSetOrder( 1 ) )
	If JBE->( MsSeek( xFilial("JBE") + Padr( cNumRa, TamSX3("JBE_NUMRA")[1] ) + cCodCur ) )

		//-- Verifico Curso Vigente.
		JAH->( dbSetOrder( 1 ) )
		If JAH->( MsSeek( xFilial("JAH") + cCodCur ) )

			JBT->( dbSetOrder( 1 ) )
			JE7->( dbSetOrder( 1 ) )
	
			If JBT->( MsSeek( xFilial("JBT") + cCodCur + JBE->JBE_ANOLET + JAH->JAH_UNIDAD ) )
				If JE7->( MsSeek( xFilial("JE7") + JBT->JBT_EQUIV + JBT->JBT_CONCEI ) )			
					nRet := nRet - ( ( nRet * JE7->JE7_PERC ) / 100 )
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return( nRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA285E ³ Autor ³ Robson Alves          ³ Data ³09.03.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requerimento - Impressao do Protocolo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Universo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACAA285E()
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

If ! Empty( JBF->JBF_REGVAL )
	nValor := Eval( &( "{ ||" + JBF->JBF_REGVAL + "}" ) )
	If ValType( nValor ) <> "N"
		nValor := 0
	EndIf	
Else
	nValor := JBF->JBF_VALOR
EndIf	

AAdd( aDados, { STR0017  , JBH->JBH_NUM } ) //"PROTOCOLO"
AAdd( aDados, { STR0018, LTrim( Str( nDias ) ) + cUteis } ) //"A_PARTIR_DE"
AAdd( aDados, { STR0019  , RTrim( JBF->JBF_COD ) + STR0020 + RTrim( JBF->JBF_DESC ) } ) //"DESCRICAO"###" - "
AAdd( aDados, { STR0021      , Transform( nValor, "@E 99,999,999.99" ) } ) //"VALOR"
AAdd( aDados, { STR0022       , JBH->JBH_DATA } ) //"HOJE"
AAdd( aDados, { STR0023, cUserName } ) //"FUNCIONARIO"

//-- Emite o protocolo de Inscricao para Monitoria.
ACImpDoc( JBF->JBF_DOCUM, aDados )

Return( .T. )