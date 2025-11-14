#INCLUDE "Protheus.ch"
#INCLUDE "ACAA525.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACAA525  ³ Autor ³ Fabiana Leal Pereira  ³ Data ³ 30/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gerar os titulos de restituicao da bolsa.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA525                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA525()

Local nOpca		:= 0
Local aSays		:= {}
Local aButtons	:= {}
Local cCadastro	:= OemToAnsi( STR0001 ) //"Geração de Restituição"
Local cPerg		:= "ACA525"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Unidade de                                        ³
//³ mv_par02 - Unidade ate                                       ³
//³ mv_par03 - Curso Padrao de                                   ³
//³ mv_par04 - Curso Padrao ate                                  ³
//³ mv_par05 - RA do Aluno de                                    ³
//³ mv_par06 - RA do Aluno ate                                   ³
//³ mv_par07 - Bolsa de                                          ³
//³ mv_par08 - Bolsa ate                                         ³
//³ mv_par09 - Data Inicial de Vencimento                        ³
//³ mv_par10 - Período do Ano para valor                         ³
//³ mv_par11 - Ano Letivo para Valor                             ³
//³ mv_par12 - Período do Ano Original de                        ³
//³ mv_par13 - Período do Ano Original ate                       ³
//³ mv_par14 - Ano letivo Original de                            ³
//³ mv_par15 - Ano Letivo Original ate                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSx1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte( cPerg, .F. )

AADD( aSays, OemToAnsi( STR0002 ) ) //"Este programa irá gerar os títulos a receber referentes à"
AADD( aSays, OemToAnsi( STR0003 ) ) //"restituição da bolsa de estudo dos alunos formados."
	
AADD(aButtons, { 5,.T.,{| | Pergunte( cPerg, .T.) } } )			//-- Botao Parametros    					
AADD(aButtons, { 1,.T.,{| | ( FechaBatch(), nOpca := 1 ) } } )	//-- Botao OK - Processa
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )						//-- Botao Cancelar 

FormBatch( cCadastro, aSays, aButtons,,200,425 ) //-- Monta Tela de Processamento

If nOpca == 1
	MsgRun( OemToAnsi( STR0004 ),, { ||CursorWait(), ACA525Proc(),CursorArrow() } ) //"Aguarde, processando a Seleção de Alunos..."
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA525Proc³ Autor ³ Fabiana Leal Pereira  ³ Data³ 30/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento para Selecao dos Alunos. 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACA525Proc()

Local cQuery	:= ""
Local nValRest	:= 0
Local nValPrim	:= 0
Local nValSeg	:= 0
Local nValTerc	:= 0
Local nVlMulta	:= 0
Local cNum		:= ""
Local dDtVenc	:= CtoD("  /  /  ")
Local cArqTRB
Local cParcela := "" 
Local cRAAnt	:= ""
Local cParAnt	:= ""
Local lExit    := .f. 

Private cAlias	:= GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento para Selecao dos Alunos.					               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT "
cQuery += "JET_NUM,JET_PARCEL,JET_NUMRA,JET_CODCUR,JET_PERLET,JET_PREFIX,JET_TIPO,JET_CLIENT,JET_LOJA,JAR_HABILI, "
cQuery += "JBE.JBE_DCOLAC,JC4.JC4_PERRES,JC4.JC4_VLRRES,JC5.JC5_PERRES,SA1.A1_NOME,JAH_CURSO,JAH_UNIDAD, JAH_TURNO "

cQuery += "FROM  "  + RetSQLName("JAH") + " JAH " 
cQuery += "		INNER JOIN " + RetSQLName("JET") + " JET " 
cQuery += "	        ON JET.JET_CODCUR = JAH.JAH_CODIGO "
cQuery += "	    INNER JOIN " + RetSqlName("JAR") + " JAR " 
cQuery += "	        ON JAR.JAR_CODCUR = JET.JET_CODCUR AND JAR.JAR_PERLET = JET.JET_PERLET "
cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE " 
cQuery += "	        ON JET.JET_NUMRA=JBE.JBE_NUMRA AND JET.JET_CODCUR = JBE.JBE_CODCUR"
cQuery += "	    INNER JOIN " + RetSqlName("JC5") + " JC5 "
cQuery += "	        ON JC5.JC5_NUMRA = JET.JET_NUMRA AND  JC5_CURSO = JET_CODCUR "
cQuery += "	    INNER JOIN " + RetSqlName("JC4") + " JC4 " 
cQuery += "	        ON JC4.JC4_COD = JC5.JC5_TIPBOL AND JC4.JC4_VERSAO = JC5.JC5_VERBOL"	//Verificar codigo+versao da bolsa
cQuery += "	    INNER JOIN " + RetSqlName("JA2") + " JA2 " 
cQuery += "	        ON  JA2.JA2_NUMRA = JC5.JC5_NUMRA  "
cQuery += "	    INNER JOIN " + RetSqlName("SA1") + " SA1 " 
cQuery += "	        ON SA1.A1_COD = JA2.JA2_CLIENT AND SA1.A1_LOJA = JA2.JA2_LOJA "   

cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JAH.JAH_UNIDAD >= '" + mv_par01 + "' AND"
cQuery += " JAH.JAH_UNIDAD <= '" + mv_par02 + "' AND"
cQuery += " JAH.JAH_CURSO  >= '" + mv_par03 + "' AND"
cQuery += " JAH.JAH_CURSO  <= '" + mv_par04 + "' AND"

cQuery += " JET.JET_FILIAL = '" + xFilial("JET") + "' AND"
cQuery += " JET.JET_NUMRA >= '" + mv_par05 + "' AND"
cQuery += " JET.JET_NUMRA <= '" + mv_par06 + "' AND"
cQuery += " JET.JET_STATUS = '1' AND"
cQuery += " JET.JET_NUMRE = '' AND " 		//So restituir os titulos que ainda nao tenham geracao

cQuery += " JC4.JC4_FILIAL = '" + xFilial("JC4") + "' AND"
cQuery += " JC4.JC4_COD >= '" + mv_par07 + "' AND"
cQuery += " JC4.JC4_COD  <= '" + mv_par08 + "' AND"

cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND"
cQuery += " JAR.JAR_PERIOD >= '" + mv_par12 + "' AND"
cQuery += " JAR.JAR_PERIOD <= '" + mv_par13 + "' AND"
cQuery += " JAR.JAR_ANOLET >= '" + mv_par14 + "' AND"
cQuery += " JAR.JAR_ANOLET <= '" + mv_par15 + "' AND"

cQuery += " JAH.D_E_L_E_T_ = ' ' AND"
cQuery += " JET.D_E_L_E_T_ = ' ' AND"
cQuery += " JC4.D_E_L_E_T_ = ' ' AND"
cQuery += " JAR.D_E_L_E_T_ = ' ' AND"

cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += " JBE.JBE_ATIVO = '5' AND"
cQuery += " JBE.D_E_L_E_T_ = ' ' AND "

cQuery += " JC5.JC5_FILIAL = '" + xFilial("JC5") + "' AND"
cQuery += " JC5.D_E_L_E_T_ = ' ' AND "

cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA2.D_E_L_E_T_ = ' ' AND "

cQuery += " SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND"
cQuery += " SA1.D_E_L_E_T_ = ' ' "

cQuery += " ORDER BY JET.JET_NUM, JET.JET_PARCEL "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
TCSetField(cAlias,"JBE_DCOLAC","D")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Arquivo de Trabalho  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := ACA525Trab()

(cAlias)->(dbCloseArea())

dbSelectArea("TRB")
dbGoTop()

If TRB->( Eof() )
	MsgStop( STR0005 ) //"Não existem dados para os parâmetros informados."
Else
	
	
	While TRB->( !Eof() )
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Compatibiliza numero da parcela. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Val(TRB->JET_PARCEL) == 0
			If GetMV("MV_1DUP") == "1"
				cParcela := StrZero(ASC(TRB->JET_PARCEL)-55,2)
			Else
				cParcela := StrZero(ASC(TRB->JET_PARCEL)-64,2)
			EndIf
		Else
			cParcela := StrZero(Val(TRB->JET_PARCEL),2)
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para buscar o curso vigente atual em relacao ao curso padrao, ano e periodo informados ³
		//³ nos parametros para apuracao do valor atual do curso.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT "
		cQuery += "JAR_CODCUR, JAR_PERLET, JAR_HABILI,JB5_VALOR,JCC.JCC_DATA,JB5_PAGTO1,JB5_TPPAG1,JB5_DESC1, "
		cQuery += "JB5_PERC1,JB5_PAGTO2,JB5_TPPAG2,JB5_DESC2,JB5_PERC2,JB5_PAGTO3,JB5_TPPAG3,JB5_DESC3,JB5_PERC3 "

		cQuery += "FROM  "  
		cQuery += RetSQLName("JAH") + " JAH, " // Tabela de Cursos Vigente
		cQuery += RetSQLName("JAR") + " JAR, " // Tabela de Periodos Letivos
		cQuery += RetSQLName("JB5") + " JB5, " // Tabela de Curso Vigente X Financeiro
		cQuery += RetSQLName("JCC") + " JCC "  // Tabela de Itens Calendario Academico

		cQuery += "WHERE "
		cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH")	+ "' AND "
		cQuery += "JAH.JAH_UNIDAD = '" + TRB->JAH_UNIDAD+ "' AND "
		cQuery += "JAH.JAH_CURSO  = '" + TRB->JAH_CURSO + "' AND "
		cQuery += "JAH.JAH_TURNO  = '" + TRB->JAH_TURNO + "' AND "		
		cQuery += "JAH.D_E_L_E_T_ = ' ' AND "                    
		cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR")	+ "' AND "
		cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO AND "
		cQuery += "JAR.JAR_PERLET = '" + mv_par10+ "' AND "
		cQuery += "JAR.JAR_ANOLET = '" + mv_par11+ "' AND "
		cQuery += "JAR.D_E_L_E_T_ = ' ' AND "
		cQuery += "JB5.JB5_FILIAL = '" + xFilial("JB5")	+ "' AND "
		cQuery += "JB5.JB5_CODCUR = JAR.JAR_CODCUR AND "
		cQuery += "JB5.JB5_PERLET = JAR.JAR_PERLET AND "
		cQuery += "JB5.JB5_HABILI = JAR.JAR_HABILI AND "
		cQuery += "JB5.JB5_PARCEL = '" + cParcela+ "' AND "
		cQuery += "JB5.D_E_L_E_T_ = ' ' AND "
		cQuery += "JCC.JCC_FILIAL = '" + xFilial("JCC")	+ "' AND "
		cQuery += "JCC.JCC_CODFIN = JB5.JB5_CODFIN AND "
		cQuery += "JCC.JCC_PARCEL = JB5.JB5_PARCEL AND "
		cQuery += "JCC.D_E_L_E_T_ = ' ' "

		cQuery += "ORDER BY JAR_CODCUR, JAR_PERLET"

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB2", .T., .T. )

		TCSetField("TRB2","JCC_DATA","D")
		
		dbSelectArea("TRB2")
		dbGoTop()
		
		If TRB2->(Eof())
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ STR0026 - Não existem informações financeiras referentes a Ano e Periodo informados para  ³
			//³           valor do curso atual.                                                           ³
			//³ STR0007 - Aviso                                                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MsgStop(STR0026,STR0007) 

			lExit := .t.
			
			TRB2->( dbCloseArea() )
			
		  	Exit
		  				
		EndIf
		
		nValPrim := 0                                                        
		nValSeg  := 0
		nValTerc := 0
		
		If TRB->JC4_PERRES <> 0 //Caso a restituição seja um percentual
			nValRest := TRB2->JB5_VALOR * (TRB->JC5_PERRES/100)
			
			//Calcular o Primeiro Desconto
			If TRB2->JB5_DESC1 <> 0 
				nValPrim := TRB2->JB5_DESC1 * (TRB->JC5_PERRES / 100)
			ElseIf TRB2->JB5_PERC1 <> 0
				nValPrim := nValRest * (TRB2->JB5_PERC1 / 100)
			Else
				nValPrim := 0
			EndIf
			
			//Calcular o Segundo Desconto
			If TRB2->JB5_DESC2 <> 0 
				nValSeg := TRB2->JB5_DESC2 * (TRB->JC5_PERRES / 100)
			ElseIf TRB2->JB5_PERC2 <> 0
				nValSeg := nValRest * (TRB2->JB5_PERC2 / 100)
			Else
				nValSeg := 0
			EndIf

			//Calcular o Terceiro Desconto
			If TRB2->JB5_DESC3 <> 0 
				nValTerc := TRB2->JB5_DESC3 * (TRB->JC5_PERRES / 100)
			ElseIf TRB2->JB5_PERC3 <> 0
				nValTerc := nValRest * (TRB2->JB5_PERC3 / 100)
			Else
				nValTerc := 0
			EndIf
		
		EndIf
		
		cNum := GetSXENum("SE1","E1_NUM")
		cParcela := If (cRAAnt <> TRB->JET_NUMRA, GetMv("MV_1DUP"), cParcela := Soma1(cParAnt))
		dDtVenc := IF (cRAAnt <> TRB->JET_NUMRA, mv_par09, dDtVenc + 30)
		cRAAnt := TRB->JET_NUMRA                                                              
		cParAnt := cParcela

		Begin Transaction
	    RecLock("SE1",.T.)

	    E1_FILIAL := xFilial("SE1")
	    E1_PREFIXO := GetMV("MV_ACPRFRE")
		E1_NUM := cNum
		E1_PARCELA := cParcela
		E1_TIPO := GetMV("MV_ACTPTRE")
		E1_NATUREZ := GetMV("MV_ACNATRE")
		E1_CLIENTE := TRB->JET_CLIENT
		E1_LOJA := TRB->JET_LOJA 
		E1_NOMCLI := TRB->A1_NOME
		E1_EMISSAO := dDataBase
		E1_VENCTO := dDtVenc
		E1_VENCREA := DataValida(dDtVenc)
		E1_VENCORI := dDataBase

		If TRB->JC4_PERRES <> 0
			E1_VALOR := nValRest 
			E1_SALDO := nValRest
			E1_VLCRUZ := nValRest
			nVlMulta := nValRest * (GetMV("MV_ACMULTA")/100)  //Valor da multa
		Else
			E1_VALOR := TRB->JC4_VLRRES 
			E1_SALDO := TRB->JC4_VLRRES
			E1_VLCRUZ := TRB->JC4_VLRRES	
			nVlMulta := TRB->JC4_VLRRES * (GetMV("MV_ACMULTA")/100)  //Valor da multa
		EndIf

		E1_MOEDA := 1
		E1_FLUXO := "S"
		E1_NUMRA := TRB->JET_NUMRA 
		E1_DESCON1 := nValPrim 
		E1_DESCON2 := nValSeg
		E1_DESCON3 := nValTerc   

		E1_DTDESC1 := RetData(dDtVenc,TRB2->JB5_PAGTO1,TRB2->JB5_TPPAG1)
		E1_DTDESC2 := RetData(dDtVenc,TRB2->JB5_PAGTO2,TRB2->JB5_TPPAG2)
		E1_DTDESC3 := RetData(dDtVenc,TRB2->JB5_PAGTO3,TRB2->JB5_TPPAG3)

		E1_VLMULTA := nVlMulta
		E1_NRDOC := TRB->JET_CODCUR + TRB->JET_PERLET
		E1_OCORREN := "01"
		E1_STATUS := "A"
		E1_ORIGEM := "ACAA525" 
		E1_MULTNAT := "2" 
		E1_MSFIL := cfilant
		E1_MSEMP := cempant
	
		SE1->( MsUnlock() )

		IF ( __lSx8 )
			ConfirmSX8()
		Else 
			RollBackSX8()
		EndIF

		//Dar update no JET para controle dos titulos de restituicao.  
		DbSelectArea("JET")
		dbSetOrder(1) //JET_FILIAL+JET_NUMRA+JET_CODCUR+JET_PERLET+JET_PREFIX+JET_NUM+JET_PARCEL+JET_TIPO
		DbGoTop()	

		If JET->(Dbseek(xFilial("JET")+TRB->(JET_NUMRA+JET_CODCUR+JET_PERLET+JET_PREFIX+JET_NUM+JET_PARCEL+JET_TIPO)))
			RecLock("JET",.F.)
			JET_PREFRE := GetMV("MV_ACPRFRE")
			JET_NUMRE := cNum
			JET_PACRE := cParcela
			JET_TIPORE := GetMV("MV_ACTPTRE")
			JET_STATUS := "2"
			JET->( MsUnlock() )
		EndIf					
		
	    End Transaction

		TRB2->( dbCloseArea() )
				
		TRB->(dbSkip())
		
	EndDo

    
	If !lExit
		MsgAlert( STR0024 ) //"Títulos de restituição gerados com sucesso."
	EndIf	
	
EndIf	

dbSelectArea("TRB")
dbCloseArea()



FErase(cArqTRB + ".DBF")
FErase(cArqTRB + OrdBagExt() )

Return Nil  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC525VALPEº Autor ³Fabiana Leal Pereiraº Data ³  20/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida se a bolsa selecionada possui percentual diferente  º±±
±±º          ³ de zero ou valor a restituir        						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC525VALPE(cBolsa)

Local lRet := .F.

DbSelectArea("JC4")
dbSetOrder(1) //JC4_FILIAL+JC4_COD+JC4_VERSAO
DbGoTop()   

If JC4->(Dbseek(xFilial("JC4")+cBolsa))  
	If JC4->JC4_PERRES <> 0 .OR. JC4->JC4_VLRRES > 0
		lRet := .T.
	Else
		MsgAlert(STR0006,STR0007) //"Favor selecionar uma bolsa que possua percentual diferente de zero ou valor a restituir."###"Aviso"
	EndIf
Else
	MsgAlert(STR0008,STR0007) //"Problemas na localização da Bolsa. Favor verificar."###"Aviso"
EndIf	       

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RetData   ºAutor  ³Mauro C. Pichiliani º Data ³  08/04/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetData(dData,cDia,cTipo)

Local nDia := Val(cDia)
Local lLast := .F.
Local cMVACSABU

If cMVACSABU == NIL
	cMVACSABU := GETMV("MV_ACSABU")
EndIf

If cTipo $ "12"
	If nDia <= 0
		nDia := 1
	ElseIf nDia >= 29
		nDia := 28
		lLast := .T.
	End
	if ! cTipo == "2"
		While ! nDia == Day(dData)
			dData --
		End
	EndIf
	If lLast
		dData := LastDay(dData)
	ElseIf cTipo == "2"
		dData := FirstDay(dData)-1
		While nDia > 0
			dData ++
			If Str(dow(dData),1) $ If(cMVACSABU=="S","234567","23456")
				nDia --
			EndIf
		EndDo
	EndIf
ElseIf cTipo == "3"
	dData := dData - nDia
EndIf

Return dData


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fabiana Leal Pereira   ³ Data ³19/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0009	," "," ","mv_ch1","C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"        						 ,"JA3"    ,,,"mv_par01") //"Unidade De ?"
PutSx1(cPerg,"02",STR0010	," "," ","mv_ch2","C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA3')" 						 ,"JA3"    ,,,"mv_par02") //"Unidade Ate ?"
PutSx1(cPerg,"03",STR0011	," "," ","mv_ch3","C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"        						 ,"JAF"    ,,,"mv_par03") //"Curso Padrão De ?"
PutSx1(cPerg,"04",STR0012	," "," ","mv_ch4","C",06,0,0,"G","'Z' $ MV_PAR04 .OR. ExistCpo('JAF')" 						 ,"JAF"    ,,,"mv_par04") //"Curso Padrão Ate ?"
PutSx1(cPerg,"05",STR0013	," "," ","mv_ch5","C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"        						 ,"JA2"    ,,,"mv_par05") //"RA do Aluno De ?"
PutSx1(cPerg,"06",STR0014	," "," ","mv_ch6","C",15,0,0,"G","'Z' $ MV_PAR06 .OR. ExistCpo('JA2')" 						 ,"JA2"    ,,,"mv_par06") //"RA do Aluno Ate ?"
PutSx1(cPerg,"07",STR0015	," "," ","mv_ch7","C",06,0,0,"G","Vazio() .OR. (ExistCpo('JC4') .AND. AC525VALPE(mv_par07))"    ,"JC4001" ,,,"mv_par07") //"Bolsa De ?"
PutSx1(cPerg,"08",STR0016	," "," ","mv_ch8","C",06,0,0,"G","'Z'$MV_PAR08 .OR. (ExistCpo('JC4').AND.AC525VALPE(mv_par08))" ,"JC4001" ,,,"mv_par08") //"Bolsa Ate ?"
PutSx1(cPerg,"09",STR0017	," "," ","mv_ch9","D",08,0,0,"G",""                                    						 ,""       ,,,"mv_par09") //"Data Inicial de Vencimento ?"
PutSx1(cPerg,"10",STR0018	," "," ","mv_cha","C",02,0,0,"G","Len(AllTrim(MV_PAR10)) == 2"         						 ,""       ,,,"mv_par10") //"Período do Ano para valor ?"
PutSx1(cPerg,"11",STR0019	," "," ","mv_chb","C",04,0,0,"G","A525AnoVal()"         						 ,""       ,,,"mv_par11") //"Ano Letivo para valor ?"
PutSx1(cPerg,"12",STR0020	," "," ","mv_chc","C",02,0,0,"G","Len(AllTrim(MV_PAR12)) == 2"         						 ,""       ,,,"mv_par12") //"Período do Ano Original De ?"
PutSx1(cPerg,"13",STR0021	," "," ","mv_chd","C",02,0,0,"G","Len(AllTrim(MV_PAR13)) == 2"         						 ,""       ,,,"mv_par13") //"Período do Ano Original Ate ?"
PutSx1(cPerg,"14",STR0022	," "," ","mv_che","C",04,0,0,"G","Len(AllTrim(MV_PAR14)) == 4"        						     ,""       ,,,"mv_par14") //"Ano Letivo Original De ?"
PutSx1(cPerg,"15",STR0023	," "," ","mv_chf","C",04,0,0,"G","Len(AllTrim(MV_PAR15)) == 4"         						 ,""       ,,,"mv_par15") //"Ano Letivo Original Ate ?"
        
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACA525Trab³ Autor ³ Regiane R. Barreira   ³ Data³ 29/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o Arquivo de Trabalho. 					  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACA525Trab()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos do Arquivo de Trabalho.					                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoTRB := {	{ "JET_NUMRA",  "C",   15,	0 },;
				{ "JET_CODCUR", "C",   15,	0 },;
				{ "JET_PERLET", "C",	2,	0 },;
				{ "JET_PREFIX", "C",	3,	0 },;
				{ "JET_NUM", 	"C",	6,	0 },;
				{ "JET_PARCEL", "C",	2,	0 },;
				{ "JET_TIPO", 	"C",	3,	0 },;
				{ "JET_CLIENT", "C",	6,	0 },;
				{ "JET_LOJA", 	"C",	2,	0 },;
				{ "JET_PREFRE", "C",	3,	0 },;
				{ "JC4_PERRES", "N",	6,	2 },;
				{ "JC4_VLRRES", "N",   12,	2 },;
				{ "JC5_PERRES", "N",	6,	2 },;
				{ "JAH_UNIDAD", "C",	TamSX3( "JAH_UNIDAD")[1],0 },;
				{ "JAH_CURSO" , "C",	TamSX3( "JAH_CURSO" )[1],0 },;
				{ "JAH_TURNO" , "C",	TamSX3( "JAH_TURNO" )[1],0 },;
				{ "A1_NOME", 	"C",   40,	0 }}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria e Abre o Arquivo de Trabalho.					                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,, cArqTRB, "TRB", .T., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario p/ o Arquivo de Trabalho.					   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndTRB := CriaTrab(Nil, .F.)
cChave  := "JET_NUM+JET_PARCEL"

IndRegua("TRB",cIndTRB,cChave,,, "Criando Indice Temporario...")

dbSelectArea(cAlias)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Loop para validar se o tempo de formatura do aluno atingiu o prazo em dias determinados ³
//³ no parametro MV_ACTREST.                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While (cAlias)->(!Eof())
		
	if !Empty((cAlias)->JBE_DCOLAC)
		If ( (dDataBase - (cAlias)->JBE_DCOLAC) > GetMV("MV_ACTREST"))
	
			RecLock("TRB", .T.)
	
			TRB->JET_NUMRA	:= (cAlias)->JET_NUMRA
			TRB->JET_CODCUR	:= (cAlias)->JET_CODCUR
			TRB->JET_PERLET	:= (cAlias)->JET_PERLET
			TRB->JET_PREFIX	:= (cAlias)->JET_PREFIX	
			TRB->JET_NUM	:= (cAlias)->JET_NUM
			TRB->JET_PARCEL	:= (cAlias)->JET_PARCEL
			TRB->JET_TIPO	:= (cAlias)->JET_TIPO
			TRB->JET_CLIENT	:= (cAlias)->JET_CLIENT
			TRB->JET_LOJA	:= (cAlias)->JET_LOJA
			TRB->JC4_PERRES	:= (cAlias)->JC4_PERRES
			TRB->JC4_VLRRES	:= (cAlias)->JC4_VLRRES
			TRB->JC5_PERRES	:= (cAlias)->JC5_PERRES
			TRB->A1_NOME	:= (cAlias)->A1_NOME
			TRB->JAH_UNIDAD	:= (cAlias)->JAH_UNIDAD
			TRB->JAH_CURSO	:= (cAlias)->JAH_CURSO
			TRB->JAH_TURNO	:= (cAlias)->JAH_TURNO			
	
			TRB->( MsUnlock() )
			
		EndIf
	Endif
	
	(cAlias)->(dbSkip())
	
EndDo

Return(cArqTRB)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A525AnoVal³ Autor ³ Marco Aurelio           ³ Data ³ 08/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±            
±±³Descri‡„o ³ Valida conteudo digitado no parametro(11) do pergunte ACA525 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A525AnoVal()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA525 - Chamada a partir do VALID do pergunte ACA525       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A525AnoVal()
Local lRet := .t. // Conteudo de retorno

If Val(MV_PAR11) < Year(dDataBase) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ STR0025 - Ano não pode ser menor que o ano referente a data do sistema.  ³
	//³ STR0007 - Aviso                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgStop(STR0025,STR0007) 
    
	lRet := .f.

EndIf

Return(lRet)

