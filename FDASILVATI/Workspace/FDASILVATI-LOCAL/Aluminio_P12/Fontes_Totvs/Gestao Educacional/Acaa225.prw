#INCLUDE "ACAA225.ch"
#INCLUDE "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA225   บ Autor ณ Fabiana Leal       บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Lotes                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAA225

Private cCadastro := STR0001 //"Cadastro de Lotes"
Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
             {STR0003,"AC225MANUT",0,2} ,; //"Visualizar"
             {STR0004,"AC225GELOT",0,3} ,; //"Gerar Lotes"
             {STR0005,"AC225ALTER",0,4} ,; //"Alterar"
             {STR0006,"AC225MANUT",0,5} } //"Excluir"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "JE4"

dbSelectArea("JE4")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC225GELOT ณ Autor ณ Fabiana Leal         ณ Data ณ 20/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Gerar Lote                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AC225GELOT(eXPc1,eXPn1,eXPn2)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA225 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC225GELOT (cAlias, nReg, nOpc)
Local cMarca := GetMark()
Private cMarca2
Private cPerg  := "ACA225"
Private cCadastro
Private aCamposTit := {} 
Private cArqTemp
	
	cMarca2 = cMarca

	If nOpc==3	//"Gerar Lote"

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ mv_par01 - Curso Padrใo De                                  ณ
		//ณ mv_par02 - Curso Padrใo At้                                 ณ
		//ณ mv_par03 - Perํodo Letivo De                                ณ
		//ณ mv_par04 - Periodo Letivo At้                               ณ
		//ณ mv_par05 - Perํodo De                                		ณ
		//ณ mv_par06 - Periodo At้                                		ณ
		//ณ mv_par07 - Habilita็ใo De                                   ณ
		//ณ mv_par08 - Habilita็ใo At้                                  ณ
		//ณ mv_par09 - Habilita็ใo 2 De                                 ณ
		//ณ mv_par10 - Habilita็ใo 2 At้                                ณ
		//ณ mv_par11 - Ano De                                           ณ
		//ณ mv_par12 - Ano At้                                          ณ
		//ณ mv_par13 - Unidade De                                       ณ
		//ณ mv_par14 - Unidade At้                                      ณ
		//ณ mv_par15 - Turno De                                         ณ
		//ณ mv_par16 - Turno At้                                        ณ
		//ณ mv_par17 - Oficio De                                        ณ
		//ณ mv_par18 - Oficio Ate                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		AjustaSx1(cPerg)
		
		If !Pergunte(cPerg, .T.)
			Return NIL
		EndIf
			
		cQuery := " SELECT '  ' E1_OK, JDU.JDU_ITEM, JDU.JDU_NUMRA, JDU.JDU_CURSO, JDU.JDU_VERSAO, JAH.JAH_DESC, JDU.JDU_PERLET, JDU.JDU_PERIOD, JDU.JDU_HABILI, JDK.JDK_DESC, JDU.JDU_HABIL2, JDK2.JDK_DESC JDK_DESC2, JDU.JDU_ANOLET, JA3.JA3_CODLOC, X5.X5_CHAVE, JDU.JDU_OFICIO, JDU.JDU_LOTE, JDU.JDU_REGIST, JDU.JDU_DCOLAC, JDU_OFICIO, '    ' TESTE "
		cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
		cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH "
		cQuery += "	        ON JAH.JAH_CURSO = JDU.JDU_CURSO AND JAH.JAH_VERSAO = JDU.JDU_VERSAO "
		cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 "
		cQuery += "	        ON JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
		cQuery += "	    INNER JOIN " + RetSqlName("SX5") + " X5 "
		cQuery += "	        ON X5.X5_CHAVE = JAH_TURNO AND X5.X5_TABELA = 'F5' "	
		cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE "
		cQuery += "	        ON JBE.JBE_NUMRA = JDU.JDU_NUMRA AND JBE.JBE_CODCUR = JAH.JAH_CODIGO AND JBE.JBE_PERLET = JDU.JDU_PERLET "
		cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK "
		cQuery += "	        ON JDK.JDK_CODIGO = JDU.JDU_HABILI "
		cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK2 "
		cQuery += "	        ON JDK2.JDK_CODIGO = JDU.JDU_HABIL2 "
		cQuery += "	WHERE "
		cQuery += "	    JDU.JDU_CURSO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
		cQuery += "	    AND JDU.JDU_PERLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
		cQuery += "	    AND JDU.JDU_PERIOD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
		cQuery += "	    AND JDU.JDU_HABILI BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
		cQuery += "	    AND JDU.JDU_HABIL2 BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
		cQuery += "	    AND JDU.JDU_ANOLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' "
		cQuery += "	    AND JA3.JA3_CODLOC BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "'     "
		cQuery += "	    AND X5.X5_CHAVE BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' " 	
		cQuery += "	    AND JDU.JDU_OFICIO BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' " 	
		cQuery += "   	AND JDU.JDU_LOTE = '' "
		cQuery += "   	AND JDU_OFICIO <> '' "
		cQuery += "   	AND JDU_STASIT = '1' "
		cQuery += "	    AND JBE.JBE_ATIVO = '5' "
		cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
		cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
		cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
		cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "
		cQuery += "   	AND JBE.JBE_FILIAL = '"   + xFilial("JBE") + "' "   
		cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND X5.D_E_L_E_T_ = ' ' AND JBE.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY JDU.JDU_CURSO,JDU.JDU_PERLET,JDU.JDU_HABILI,JDU.JDU_ANOLET,JDU_OFICIO "

		cQuery := ChangeQuery(cQuery)	
	    
		cArqTemp  := CriaTrab(NIL,.F.)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
		TCSetField("TMP", "JDU_DCOLAC", "D")

		dbSelectArea("TMP") 
		__dbCopy(cArqTemp,{ },,,,,.F.,)
		DbCloseArea()

		dbUseArea(.T.,,cArqTemp,"TMP",.F.)

		DbSelectArea("TMP")
		DbGoTop()
	
		//MarkBrowse dos Diplomas / Certificados conforme filtro
		cCadastro := STR0007 //"Diplomas / Certificados Disponํveis"

 		aCamposTit := {{"E1_OK",,},{"JDU_ITEM",,STR0008},{"JDU_NUMRA",,STR0009},{"JDU_CURSO",,STR0010},; //"Item"###"Num. RA"###"C๓d. Curso"
						{"JDU_VERSAO",,STR0011},{"JAH_DESC",,STR0012},{"JDU_PERLET",,STR0013},{"JDU_PERIOD",,STR0062},; //"Versใo"###"Desc. Curso"###"Per. Letivo"###"Perํodo"
						{"JDU_ANOLET",,STR0014},{"JDU_HABILI",,STR0015},{"JDK_DESC",,STR0016},{"JDU_HABIL2",,STR0063},{"JDK_DESC2",,STR0064},; //"Ano Letivo"###"C๓d. Habilita็a๕"###"Habilita็ใo"###"C๓d. Habilita็ใo 2"###"Habilita็ใo 2"
				  		{"JA3_CODLOC",,STR0017},{"X5_CHAVE",,STR0018},{"JDU_DCOLAC",,STR0019},; //"C๓d. Unidade"###"Unidade"###"Dt. Cola็ใo"
				  		{"JDU_OFICIO",,STR0020}, {"TESTE",,""} }  //"Num. Oficio"
        
		//Guardar itens da MBrowse
		aRotina2 := aRotina  

		// Itens para MarkBrow
		aRotina := { {STR0021,"AC225GRAVA",0,1} ,; //AC215GR //"Gravar"
             		{STR0022,"AC225MT()",0,2} ,; //"Selecionar Todas"
             		{STR0023,"AC225IM()",0,3} } //"Inverter Sele็ใo"
		
		MarkBrow("TMP","E1_OK",,aCamposTit,,cMarca)
			
		DbSelectArea("TMP")
	    DbCloseArea()          
	    //Apagar arquivo temporario
	    Ferase(cArqTemp + ".DBF")
		
		//Voltar itens da MBrowse
		aRotina := {}
		aRotina := aRotina2
		
	EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณAC225GRAVAบAutor  ณFabiana Leal        บ Data ณ  20/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออ นฑฑ
ฑฑบDesc.     ณGrava as informacoes no banco (JE4).                         บฑฑ
ฑฑบ          ณAltera o numero do lote do dilpoma/certificado (JDU_LOTE)    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ นฑฑ
ฑฑบUso       ณ ACAA225 - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC225GRAVA()
//Variaveis que compoe o numero do lote
Local cAnoLote := Year(dDataBase)
Local nNumLote := 0
//Variaveis dos Parametros
Local ACLLOTE
//Variaveis para controle do numero do lote
Local nCurso := ""
Local nPerLet := ""
Local nHabil := ""
Local nAno := ""  
Local nNumOficio := ""
Local nSeq := 0

Local lInclui := .F.
                  
	//Verificar Parametros
	ACLLOTE := GETMV("MV_ACLLOTE")
	
	If ACLLOTE <= 0
		MsgAlert(STR0024, STR0025) //"Favor informar o limite de registros em um lote. Parโmetro: MV_ACLLOTE"###"Aviso:"
		oDlg := GetMBrowse()
		oDlg:End()
		Return Nil
	EndIf
	
	// Grava informacoes na tabela JDU	
	DbSelectArea("TMP")
	DbGoTop()
	While TMP->(!EOF())
	    If TMP->E1_OK <> " " // Gravar somente os itens marcados
	    
		    If !(nCurso==TMP->JDU_CURSO .AND. nPerLet==TMP->JDU_PERLET .AND. nHabil==TMP->JDU_HABILI .AND. nAno==TMP->JDU_ANOLET .AND. nNumOficio==TMP->JDU_OFICIO .AND. nSeq < ACLLOTE)
				//Verificar o proximo numero do lote 
				cQuery := " Select Right(JE4.JE4_LOTE, 3) JE4_LOTE "
				cQuery += "	FROM " + RetSqlName("JE4") + " JE4 "
				cQuery += " WHERE LEFT(JE4.JE4_LOTE, 4) = '" + cValToChar(cAnoLote) + "' "
				cQuery += " 	AND JE4.JE4_FILIAL = '"   + xFilial("JE4")  + "' "   
				cQuery += "		AND JE4.D_E_L_E_T_ = ' ' "
				cQuery += " order by 1 Desc "
				
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"LTE", .F., .T.)
				DbSelectArea("LTE")
				DbGoTop()
				If LTE->(!EOF())
					nNumLote := Val(LTE->JE4_LOTE) + 1
					nNumLote := StrZero(nNumLote,3)
				Else
					nNumLote := "001"
				EndIf
				
				DbSelectArea("LTE")
				DbCloseArea()
				
				//Carregar variaveis
				nCurso:=TMP->JDU_CURSO 
				nPerLet:=TMP->JDU_PERLET 
				nHabil:=TMP->JDU_HABILI
				nAno:=TMP->JDU_ANOLET 
				nNumOficio:=TMP->JDU_OFICIO
				
				nSeq := 0
				
				lInclui := .T.
		    End If
		    
	    	// Alterar o numero do Lote do certificado / diploma
			DbSelectArea("JDU")
	        DbSetOrder(1) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
	        DbGoTop()
	        JDU->(Dbseek(xFilial("JDU")+TMP->JDU_ITEM+TMP->JDU_CURSO+TMP->JDU_NUMRA)) 
	        If JDU->(!EOF())
		        RecLock("JDU",.F.)
	        	JDU->JDU_LOTE = cValtoChar(cAnoLote) + cValtoChar(TMP->JDU_CURSO) + cValtoChar(nNumLote)
	        	MsUnlock()
		 	End
		 	
		 	nSeq := nSeq + 1 // Contador para verificar quantos alunos ja tenho no lote
		 	
		 	DbSelectArea("TMP")		 	
		 	If lInclui == .T. //Caso seja um novo lote
				//Incluir Lote na tabela JE4
				RecLock("JE4",.T.)    	                                        
			 	JE4->JE4_FILIAL := xFilial("JE4")
			    JE4->JE4_LOTE := cValtoChar(cAnoLote) + cValtoChar(TMP->JDU_CURSO) + cValtoChar(nNumLote)
			    JE4->JE4_OFICIO := TMP->JDU_OFICIO
			    JE4->JE4_DABERT := dDataBase
			    MsUnlock()
			    lInclui := .F.
			EndIf
		    
		End If			    
		TMP->(dbSkip())
	End
	
	oDlg := GetMBrowse()
	oDlg:End()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC225MT   บAutor  ณFabiana Leal        บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca Todos os itens da MBrowse                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA225 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC225MT()

	DbSelectArea("TMP")
	DbGoTop()
	
	While TMP->(!EOF()) //Varrer arquivo temporario para Marcar
	    RecLock("TMP", .F.)
			TMP->E1_OK = cMarca2
		msUnlock()
		TMP->(dbSkip())
	End

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC225IM   บAutor  ณFabiana Leal        บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inverte Marca dos Itens da MBrowse                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA225 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC225IM()

	DbSelectArea("TMP")
	DbGoTop()
	
	While TMP->(!EOF()) //Varrer arquivo temporario para Inverter
	    RecLock("TMP", .F.)
	    If TMP->E1_OK <> " "
		    TMP->E1_OK = " "
	    Else
		    TMP->E1_OK = cMarca2
	    EndIf
		msUnlock()
	    
		TMP->(dbSkip())
	End

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC225MANUTบAutor  ณFabiana Leal        บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela modelo 2                                              บฑฑ
ฑฑบ          ณ Agrupando por Lote (Visualiza็ใo e Exclusao)               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA225 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC225MANUT(cAlias, nReg, nOpcx)  

Local aEstIni := GetArea()
Local aEstJE4 := JE4->(GetArea())

Local aSize    := {}
Local aObjects := {}
Local aInfo    := {}
Local aPosObj  := {}
Local aPosGet  := {}
Local nUsado   := 0
Local npCodPro := 0
Local lDel := .F.
Local oDlg
Local oGet
Local i

//Cabecalho da Tela
Private cCodLote := JE4->JE4_LOTE
Private cCodOficio := JE4->JE4_OFICIO
Private cDAbert := JE4->JE4_DABERT
Private cDFecha := JE4->JE4_DFECHA

Private aHeader := {}
Private aCols   := {}

// Carrega aHeader
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JDU")

While !EOF() .And. X3_ARQUIVO == "JDU"
	If x3Uso(X3_USADO);
		 .And. cNivel >= X3_NIVEL		

		nUsado += 1
		
		aAdd(aHeader, {Trim(X3_TITULO), X3_CAMPO, X3_PICTURE, ;
		X3_TAMANHO, X3_DECIMAL, X3_VLDUSER, ;
		X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT})
	EndIf
		
	dbSelectArea("SX3")
	dbSkip()
EndDo                                                                              

// Carrega aCols
dbSelectArea("JDU")
dbSetOrder(6) //JDU_FILIAL+JDU_LOTE

	JDU->(Dbseek(xFilial("JDU")+cCodLote))
	While JDU->(!EOF();
		.And. JDU->JDU_FILIAL == xFilial("JDU");
		.And. JDU->JDU_LOTE  == cCodLote)
		
		aAdd(aCols, Array(nUsado + 1))
		
		For i := 1 to nUsado	
			If	aHeader[i,10] = "V"
				aCols[Len( aCols ), i] := CriaVar(aHeader[i,2])
			Else
				aCols[Len(aCols)][i] := FieldGet(FieldPos(aHeader[i][2]))
			EndIf
		Next i
		
		aCols[Len(aCols)][nUsado + 1] := .F.
		
		JDU->(dbSkip())
	EndDo

// Calcula as dimensoes dos objetos
aSize := MsAdvSize(.T.)

// calcula coordenadas do objeto
aAdd(aObjects, {100, 20, .T., .T.})
aAdd(aObjects, {100, 100, .T., .T.})

aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 5, 5}
aPosObj := msObjSize(aInfo, aObjects, .T.)
aPosGet := msObjGetPos(aSize[3] - aSize[1], 396, {{5,25,130,170,200}})

// Monta dialogo
Define msDialog oDlg Title OemtoAnsi(cCadastro) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd Pixel

@ 25,aPosGet[1][1] Say OemToAnsi(STR0026) Size 40,10 of oDlg Pixel //"Lote"
@ 25,aPosGet[1][2] msGet cValToChar(cCodLote) When .F. Size 100,10 of oDlg Pixel 	

@ 40,aPosGet[1][1] Say OemToAnsi(STR0027) Size 40,10 of oDlg Pixel //"Oficio"
@ 40,aPosGet[1][2] msGet cValToChar(cCodOficio)  When .F. Size 100,10 of oDlg Pixel

@ 25,aPosGet[1][3] Say OemToAnsi(STR0028) Size 60,10 of oDlg Pixel //"Data de Abertura"
@ 25,aPosGet[1][4] msGet cValToChar(cDAbert) When .F. Size 50,10 of oDlg Pixel	

@ 40,aPosGet[1][3] Say OemToAnsi(STR0029) Size 60,10 of oDlg Pixel //"Data de Fechamento"
@ 40,aPosGet[1][4] msGet cValToChar(cDFecha) When .F. Size 50,10 of oDlg Pixel	

oGet := msGetDados():New(aPosObj[2][1], aPosObj[2][2], aPosObj[2][3], aPosObj[2][4], nOpcx, "AlwaysTrue", "AlwaysTrue", , lDel,,, .T.,Len(aCols))

Activate msDialog oDlg on Init EnchoiceBar(oDlg, IIf( nOpcx == 5, {|| AC225EXCLU(nOpcx), oDlg:End()}, {|| oDlg:End()}), {|| oDlg:End()})

// Restaura ambiente
RestArea(aEstJE4)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC225EXCLUบAutor  ณFabiana Leal        บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui informacoes (JE4)                                    บฑฑ
ฑฑบ          ณLimpa o campo JDU_LOTE                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA225 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC225EXCLU(nOpcx)
Local nLinha := Len(aCols)
Local i
Local nRa
Local nItRa
Local cCodLote

	If nOpcx==5	//"Excluir"
		For i := 1 to nLinha //Limpar JDU_LOTE de todos os itens
			//Pegar Cod. curso, RA e Item
			nItRa := aCols[i][1]
			nRA := aCols[i][2]
			nCodCur := aCols[i][3]
		
			// Posiciona arquivo
			dbSelectArea("JDU")
			DbGoTop()
			dbSetOrder(1)  //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
			If Dbseek(xFilial("JDU")+nItRa+nCodCur+nRA) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
				cCodLote := JDU->JDU_LOTE   // Guardar o codigo do Oficio para excluir depois
				RecLock("JDU",.F.)
		        JDU->JDU_LOTE = ""	        
		        MsUnlock()
			EndIf	
		Next i
		
		//Excluir item da tabela JDV
		dbSelectArea("JE4")
		DbGoTop()
		dbSetOrder(1)  //JE4_FILIAL+JE4_LOTE
		If Dbseek(xFilial("JE4")+cCodLote) 
			RecLock("JE4", .F.)
			JE4->(dbDelete())
			JE4->(msUnlock())
		EndIf		
	EndIf
		
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC225ALTER ณ Autor ณ Fabiana Leal         ณ Data ณ 20/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Alterar Alunos que Compoe LOTE                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AC225ALTER(eXPc1,eXPn1,eXPn2)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA225 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC225ALTER (cAlias, nReg, nOpc)
Local cMarca := GetMark()
Private cMarca2
Private cCadastro
Private aCamposTit := {} 
Private cArqTemp

Private cCodLote := JE4->JE4_LOTE
	
	cMarca2 = cMarca

	If nOpc==4	//"Alterar"
		
		cQuery := " SELECT '  ' E1_OK, JDU_ITEM, JDU_NUMRA, JDU_CURSO, JDU_VERSAO, JDU_PERLET, JDU_PERIOD, JDU_ANOLET, JDU_HABILI, JDU_HABIL2, JDU_DCOLAC, JDU_DRECEB, JDU_DDISP, JDU_DENTR, JDU_OFICIO, JDU_LOTE, JDU_REGIST, JDU_DREGIS, JDU_LIVRO, JDU_FOLHA, JDU_IDENT, JDU_DTMAIL, JDU_TIPRET, JDU_STASIT "
		cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
		cQuery += "	WHERE "
		cQuery += "	    JDU.JDU_LOTE = '" + cCodLote +  "' "
		cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
		cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY JDU.JDU_CURSO "

		cQuery := ChangeQuery(cQuery)	
	    
		cArqTemp  := CriaTrab(NIL,.F.)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
		TCSetField("TMP", "JDU_DCOLAC", "D")
		TCSetField("TMP", "JDU_DDISP", "D")	
		TCSetField("TMP", "JDU_DENTR", "D")
		TCSetField("TMP", "JDU_DREGIS", "D")
		TCSetField("TMP", "JDU_DTMAIL", "D")

		dbSelectArea("TMP") 
		__dbCopy(cArqTemp,{ },,,,,.F.,)
		DbCloseArea()

		dbUseArea(.T.,,cArqTemp,"TMP",.F.)
		TCSetField("TMP", "JDU_DCOLAC", "D")
		DbSelectArea("TMP")
		DbGoTop()
	
		//MarkBrowse dos Alunos para Gera็ใo de Diploma / Certificado
		cCadastro := STR0030 //"Exclusใo de Lotes"

 		aCamposTit := {{"E1_OK",,},{"JDU_ITEM",,STR0008},{"JDU_NUMRA",,STR0009},{"JDU_CURSO",,STR0010},; //"Item"###"Num. RA"###"C๓d. Curso"
			{"JDU_VERSAO",,STR0011},{"JDU_PERLET",,STR0013},{"JDU_PERIOD",,STR0062},{"JDU_ANOLET",,STR0014},{"JDU_HABILI",,STR0015},{"JDU_HABIL2",,STR0063},;  //"Versใo"###"Per. Letivo"###"Perํodo"###"Ano Letivo"###"C๓d. Habilita็a๕"###"C๓d. Habilita็ใo 2"
			{"JDU_DCOLAC",,STR0019},{"JDU_DRECEB",,STR0031},{"JDU_DDISP",,STR0032},{"JDU_DENTR",,STR0033},; //"Dt. Cola็ใo"###"Dt. Receb."###"Dt. Disp."###"Dt. Entrega"
			{"JDU_OFICIO",,STR0020},{"JDU_LOTE",,STR0026},{"JDU_REGISTO",,STR0034},{"JDU_DREGIS",,STR0035},; //"Num. Oficio"###"Lote"###"Num. Registro"###"Dt. Registro"
			{"JDU_LIVRO",,STR0036},{"JDU_FOLHA",,STR0037},{"JDU_IDENT",,STR0038},{"JDU_DTMAIL",,STR0039},;  //"Num. Livro"###"Num. Folha"###"Identifica็ใo"###"Dt. E-mail"
			{"JDU_TIPRET",,STR0040},{"JDU_STASIT",,STR0041}} //"Tp. de Retirada"###"Status"
        
		//Guardar itens da MBrowse
		aRotina2 := aRotina  

		// Itens para MarkBrow
		aRotina := { {STR0021,"AC225ALTGR",0,1} ,; //AC215GRA //"Gravar"
             		{STR0022,"AC225MT()",0,2} ,; //"Selecionar Todas"
             		{STR0023,"AC225IM()",0,3} } //"Inverter Sele็ใo"
		
		MarkBrow("TMP","E1_OK",,aCamposTit,,cMarca)
			
		DbSelectArea("TMP")
	    DbCloseArea()          
	    //Apagar arquivo temporario
	    Ferase(cArqTemp + ".DBF")
		
		//Voltar itens da MBrowse
		aRotina := {}
		aRotina := aRotina2
	
	EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณAC225ALTGRบAutor  ณFabiana Leal        บ Data ณ  20/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออ นฑฑ
ฑฑบDesc.     ณGrava as alteracoes do Lote                                  บฑฑ
ฑฑบ          ณAltera o numero do lote do dilpoma/certificado (JDU_LOTE)    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ นฑฑ
ฑฑบUso       ณ ACAA225 - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC225ALTGR()

Local lAltera := .F.

	// Verificar se ficou algum selecionado
	DbSelectArea("TMP")
	DbGoTop()
	While TMP->(!EOF())
	    If TMP->E1_OK <> " "
		    lAltera := .T.
		End If			    
		TMP->(dbSkip())
	End
	
	If lAltera == .T.	
		DbSelectArea("TMP")
		DbGoTop()
		While TMP->(!EOF())
		    If TMP->E1_OK == "  " // Limpar na tabela JDU(JDU_OFICIO) os que nใo tiverem marcados		    
				DbSelectArea("JDU")
		        DbSetOrder(1) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
		        DbGoTop()
		        JDU->(Dbseek(xFilial("JDU")+TMP->JDU_ITEM+TMP->JDU_CURSO+TMP->JDU_NUMRA)) 
		        If JDU->(!EOF())
			        RecLock("JDU",.F.)
		        	JDU->JDU_LOTE = ""
		        	MsUnlock()
			 	End  
			End If			    
			TMP->(dbSkip())
		End
	Else
		MsgAlert(STR0042, STR0043) //"Para alterar ้ necessแrio deixar selecionado um ou mais itens."###"Aviso"
	EndIF
		
	oDlg := GetMBrowse()
	oDlg:End()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณAjustaSX1 ณ Autor ณFabiana Leal           ณ Data ณ20/06/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณMonta perguntas no SX1.                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0044 	," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par01")  //"Curso Padrใo De"
PutSx1(cPerg,"02",STR0045 	," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par02")  //"Curso Padrใo At้"
PutSx1(cPerg,"03",STR0046 	," "," ","mv_ch3" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par03")  //"Perํodo Letivo De"
PutSx1(cPerg,"04",STR0047 	," "," ","mv_ch4" ,"C",02,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"mv_par04")  //"Periodo Letivo At้"
PutSx1(cPerg,"05",STR0058 	," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par05")  //"Perํodo De"
PutSx1(cPerg,"06",STR0059 	," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"mv_par06")  //"Periodo At้"
PutSx1(cPerg,"07",STR0048 	," "," ","mv_ch7" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par07")  //"Habilita็ใo De"
PutSx1(cPerg,"08",STR0049 	," "," ","mv_ch8" ,"C",06,0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par08")  //"Habilita็ใo At้"
PutSx1(cPerg,"09",STR0060 	," "," ","mv_ch9" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par09")  //"Habilita็ใo 2 De"
PutSx1(cPerg,"10",STR0061 	," "," ","mv_cha" ,"C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par10")  //"Habilita็ใo 2 At้"
PutSx1(cPerg,"11",STR0050 	," "," ","mv_chb" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par11")  //"Ano De"
PutSx1(cPerg,"12",STR0051 	," "," ","mv_chc" ,"C",04,0,0,"G","'Z' $ MV_PAR12 .OR. naovazio"         ,""    ,,,"mv_par12")  //"Ano At้"
PutSx1(cPerg,"13",STR0052 	," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par13")  //"Unidade De"
PutSx1(cPerg,"14",STR0053 	," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par14")  //"Unidade At้"
PutSx1(cPerg,"15",STR0054 	," "," ","mv_chf" ,"C",03,0,0,"G",""                                     ,""    ,,,"mv_par15")  //"Turno De"
PutSx1(cPerg,"16",STR0055 	," "," ","mv_chg" ,"C",03,0,0,"G","'Z' $ MV_PAR16 .OR. naovazio"         ,""    ,,,"mv_par16")  //"Turno At้"
PutSx1(cPerg,"17",STR0056 	," "," ","mv_chh" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JDV')"      ,"JDV" ,,,"mv_par17")  //"Ofํcio De"
PutSx1(cPerg,"18",STR0057 	," "," ","mv_chi" ,"C",10,0,0,"G","'Z' $ MV_PAR18 .OR. ExistCpo('JDV')"  ,"JDV" ,,,"mv_par18")  //"Ofํcio At้"

Return Nil

