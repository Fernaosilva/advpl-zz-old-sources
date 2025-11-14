#INCLUDE "ACAA215.ch"
#INCLUDE "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA215   บ Autor ณ Fabiana Leal       บ Data ณ  16/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Oficios                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA210 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAA215

Private cCadastro := STR0001 //"Cadastro de Oficios"
Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
             {STR0003,"AC215MNT",0,2} ,; //"Visualizar"
             {STR0004,"AC215GO",0,3} ,; //"Gerar Oficio"
             {STR0005,"AC215ALT",0,4} ,; //"Alterar"
             {STR0006,"AC215MNT",0,5} } //"Excluir"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "JDV"

dbSelectArea("JDV")
dbSetOrder(1)

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC215GO    ณ Autor ณ Fabiana Leal         ณ Data ณ 16/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Gerar Oficio                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AC215GO(eXPc1,eXPn1,eXPn2)                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA215 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC215GO (cAlias, nReg, nOpc)
Local cMarca := GetMark()
Private cMarca2
Private cPerg  := "ACA215"
Private cCadastro
Private aCamposTit := {} 
Private cArqTemp
	
	cMarca2 = cMarca

	If nOpc==3	//"Gerar Oficio"

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ mv_par01 - Curso Padrใo De                                  ณ
		//ณ mv_par02 - Curso Padrใo At้                                 ณ
		//ณ mv_par03 - Perํodo Letivo De                                ณ
		//ณ mv_par04 - Periodo Letivo At้                               ณ
		//ณ mv_par05 - Perํodo De                                		ณ	
		//ณ mv_par06 - Periodo At้                               		ณ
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
		//ณ mv_par17 - Codigo Contrato                                  ณ
		//ณ mv_par18 - Numero do Oficio                                 ณ
		//ณ mv_par19 - Data da Emissao do Oficio                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		AjustaSx1(cPerg)
		
		If !Pergunte(cPerg, .T.)
			Return NIL
		EndIf
		
		//Verifica se jแ existe esse numero de oficio cadastrado
		DbSelectArea("JDV")
		DbSetOrder(1) //JDV_FILIAL+JDV_OFICIO
		DbGoTop()
		JDV->(Dbseek(xFilial("JDV")+cValtoChar(mv_par18))) 
		If JDV->(!EOF())
			MsgAlert(STR0007, STR0008) //"Ofํcio jแ cadastrado! Favor informar um outro n๚mero."###"Aten็ใo:"
		Else	
		
			cQuery := " SELECT '  ' E1_OK, JDU.JDU_ITEM, JDU.JDU_NUMRA, JDU.JDU_CURSO, JDU.JDU_VERSAO, JAH.JAH_DESC, JDU.JDU_PERLET, JDU.JDU_PERIOD, JDU.JDU_HABILI, JDK.JDK_DESC, JDU.JDU_HABIL2, JDK2.JDK_DESC JDK_DESC2, JDU.JDU_ANOLET, JA3.JA3_CODLOC, X5.X5_CHAVE, JDU.JDU_OFICIO, JDU.JDU_LOTE, JDU.JDU_REGIST, JDU.JDU_DCOLAC, '" +  cValtoChar(mv_par17) + "' CODCON, '" +  cValtoChar(mv_par18) + "' NUMOFICIO, '" +  cValtoChar(mv_par19) + "' DEMIS "    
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
			cQuery += "	    AND JDU.JDU_OFICIO = '' "
			cQuery += "	    AND JDU.JDU_DCOLAC <> '' "
			cQuery += "	    AND JBE.JBE_ATIVO = '5' "
			cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
			cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
			cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
			cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "   
			cQuery += "   	AND JBE.JBE_FILIAL = '"   + xFilial("JBE")  + "' "
			cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND X5.D_E_L_E_T_ = ' ' AND JBE.D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY JDU.JDU_CURSO "
	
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
		
			//MarkBrowse dos Alunos para Gera็ใo de Diploma / Certificado
			cCadastro := STR0009 //"Diplomas / Certificados Disponํveis"
	
	 		aCamposTit := {{"E1_OK",,},{"JDU_ITEM",,STR0010},{"JDU_NUMRA",,STR0011},{"JDU_CURSO",,STR0012},; //"Item"###"Num. RA"###"C๓d. Curso"
							{"JDU_VERSAO",,STR0013},{"JAH_DESC",,STR0014},{"JDU_PERLET",,STR0015},{"JDU_PERIOD",,STR0065},; //"Versใo"###"Desc. Curso"###"Per. Letivo"###"Perํodo"
							{"JDU_ANOLET",,STR0016},{"JDU_HABILI",,STR0017},{"JDK_DESC",,STR0018},{"JDU_HABIL2",,STR0066},{"JDK_DESC2",,STR0067},; //"Ano Letivo"###"C๓d. Habilita็a๕"###"Habilita็ใo"###"C๓d. Habilita็ใo 2"###"Habilita็ใo 2"
					  		{"JA3_CODLOC",,STR0019},{"X5_CHAVE",,STR0020},{"JDU_DCOLAC",,STR0021},; //"C๓d. Unidade"###"Unidade"###"Dt. Cola็ใo"
					  		{"CODCON",,STR0022},{"NUMOFICIO",,STR0023},{"DEMIS",,STR0024} }  //"Num. Contrato"###"Num. Oficio"###"Dt. Emissใo"
	        
			//Guardar itens da MBrowse
			aRotina2 := aRotina  
	
			// Itens para MarkBrow
			aRotina := { {STR0025,"AC215GR",0,1} ,; //"Gravar"
	             		{STR0026,"AC215MT()",0,2} ,; //"Selecionar Todas"
	             		{STR0027,"AC215IM()",0,3} } //"Inverter Sele็ใo"
			
			MarkBrow("TMP","E1_OK",,aCamposTit,,cMarca)
				
			DbSelectArea("TMP")
		    DbCloseArea()          
		    //Apagar arquivo temporario
		    Ferase(cArqTemp + ".DBF")
			
			//Voltar itens da MBrowse
			aRotina := {}
			aRotina := aRotina2
	
		EndIF
		
	EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออออปฑฑ
ฑฑบPrograma  ณAC215GR   บAutor  ณFabiana Leal        บ Data ณ  16/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออ นฑฑ
ฑฑบDesc.     ณGrava as informacoes no banco (JDV).                         บฑฑ
ฑฑบ          ณAltera o numero do oficio do dilpoma/certificado (JDU_OFICIO)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ นฑฑ
ฑฑบUso       ณ ACAA215 - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC215GR()

Local lInclui := .F.
		
	// Grava informacoes na tabela JDU	
	DbSelectArea("TMP")
	DbGoTop()
	While TMP->(!EOF())
	    If TMP->E1_OK <> " " // Gravar somente os itens marcados
	    	
	    	lInclui := .T.
		    
		    // Alterar o numero do Oficio do certificado / diploma
			DbSelectArea("JDU")
	        DbSetOrder(1) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
	        DbGoTop()
	        JDU->(Dbseek(xFilial("JDU")+TMP->JDU_ITEM+TMP->JDU_CURSO+TMP->JDU_NUMRA)) 
	        If JDU->(!EOF())
		        RecLock("JDU",.F.)
	        	JDU->JDU_OFICIO = TMP->NUMOFICIO 
	        	MsUnlock()
		 	End
		    
		End If			    
		TMP->(dbSkip())
	End

	DbSelectArea("TMP")
	DbGoTop()
	If lInclui == .T. //Caso tenha algum selecionado
		//Incluir oficio na tabela JDV			
		RecLock("JDV",.T.)    	                                        
	 	JDV->JDV_FILIAL := xFilial("JDV")
	    JDV->JDV_OFICIO := TMP->NUMOFICIO
	    JDV->JDV_DEMIS := cToD(TMP->DEMIS)
	    JDV->JDV_CODCON := TMP->CODCON
	    MsUnlock()
	 EndIf
	
	oDlg := GetMBrowse()
	oDlg:End()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC215MT   บAutor  ณFabiana Leal        บ Data ณ  16/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca Todos os itens da MBrowse                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA215 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC215MT()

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
ฑฑบPrograma  ณAC215IM   บAutor  ณFabiana Leal        บ Data ณ  16/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inverte Marca dos Itens da MBrowse                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA215 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC215IM()

	DbSelectArea("TMP")
	DbGoTop()
	
	While TMP->(!EOF()) //Varrer arquivo temporario para Inverter
	    RecLock("TMP", .F.)
	    If TMP->E1_OK <> " " // Gravar somente os itens marcados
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
ฑฑบPrograma  ณAC215MNT  บAutor  ณFabiana Leal        บ Data ณ  16/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela modelo 2                                              บฑฑ
ฑฑบ          ณ Agrupando por Oficio (Visualiza็ใo e Exclusao)             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA215 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC215MNT(cAlias, nReg, nOpcx)  

Local aEstIni := GetArea()
Local aEstJDU := JDV->(GetArea())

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
Private cCodOficio := JDV->JDV_OFICIO
Private cDtDemis := JDV->JDV_DEMIS
Private cCodCon := JDV->JDV_CODCON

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
dbSetOrder(5) //JDU_FILIAL+JDU_OFICIO

	JDU->(Dbseek(xFilial("JDU")+cCodOficio))
	While JDU->(!EOF();
		.And. JDU->JDU_FILIAL == xFilial("JDU");
		.And. JDU->JDU_OFICIO  == cCodOficio)
		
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
aPosGet := msObjGetPos(aSize[3] - aSize[1], 396, {{5,40,140,165,150}})

// Monta dialogo
Define msDialog oDlg Title OemtoAnsi(cCadastro) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd Pixel

@ 25,aPosGet[1][1] Say OemToAnsi(STR0028) Size 40,10 of oDlg Pixel //"Oficio:"
@ 25,aPosGet[1][2] msGet cValToChar(cCodOficio) When .F. Size 100,10 of oDlg Pixel 	

@ 40,aPosGet[1][1] Say OemToAnsi(STR0029) Size 40,20 of oDlg Pixel //"Data da Emissใo do Ofํcio"
@ 40,aPosGet[1][2] msGet cValToChar(cDtDemis)  When .F. Size 100,10 of oDlg Pixel

@ 25,aPosGet[1][3] Say OemToAnsi(STR0030) Size 40,20 of oDlg Pixel //"N๚mero do Contrato"
@ 25,aPosGet[1][4] msGet cValToChar(cCodCon) When .F. Size 50,10 of oDlg Pixel	

oGet := msGetDados():New(aPosObj[2][1], aPosObj[2][2], aPosObj[2][3], aPosObj[2][4], nOpcx, "AlwaysTrue", "AlwaysTrue", , lDel,,, .T.,Len(aCols))

Activate msDialog oDlg on Init EnchoiceBar(oDlg, IIf( nOpcx == 5, {|| AC185EXC(nOpcx), oDlg:End()}, {|| oDlg:End()}), {|| oDlg:End()})

// Restaura ambiente
RestArea(aEstJDU)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC185EXC  บAutor  ณFabiana Leal        บ Data ณ  17/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui informacoes (JDV)                                    บฑฑ
ฑฑบ          ณLimpa o campo JDU_OFICIO                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA215 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC185EXC(nOpcx)
Local nLinha := Len(aCols)
Local i
Local nRa
Local nItRa
Local cCodOficio

	If nOpcx==5	//"Excluir"
		For i := 1 to nLinha //Limpar JDU_OFICIO de todos os itens
			//Pegar Cod. curso, RA e Item
			nItRa := aCols[i][1]
			nRA := aCols[i][2]
			nCodCur := aCols[i][3]
		
			// Posiciona arquivo
			dbSelectArea("JDU")
			DbGoTop()
			dbSetOrder(1)  //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
			If Dbseek(xFilial("JDU")+nItRa+nCodCur+nRA) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
				cCodOficio := JDU->JDU_OFICIO   // Guardar o codigo do Oficio para excluir depois
				RecLock("JDU",.F.)
		        JDU->JDU_OFICIO = ""	        
		        MsUnlock()
			EndIf	
		Next i
		
		//Excluir item da tabela JDV
		dbSelectArea("JDV")
		DbGoTop()
		dbSetOrder(1)  //JDV_FILIAL+JDV_OFICIO
		If Dbseek(xFilial("JDV")+cCodOficio) 
			RecLock("JDV", .F.)
			JDV->(dbDelete())
			JDV->(msUnlock())
		EndIf		
	EndIf
		
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC215ALT   ณ Autor ณ Fabiana Leal         ณ Data ณ 16/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Alterar Alunos que Compoe Oficio                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AC215GO(eXPc1,eXPn1,eXPn2)                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA215 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC215ALT (cAlias, nReg, nOpc)
Local cMarca := GetMark()
Private cMarca2
Private cCadastro
Private aCamposTit := {} 
Private cArqTemp

Private cCodOficio := JDV->JDV_OFICIO
	
	cMarca2 = cMarca

	If nOpc==4	//"Alterar"
		
		cQuery := " SELECT '  ' E1_OK, JDU_ITEM, JDU_NUMRA, JDU_CURSO, JDU_VERSAO, JDU_PERLET, JDU_PERIOD, JDU_ANOLET, JDU_HABILI, JDU_HABIL2, JDU_DCOLAC, JDU_DRECEB, JDU_DDISP, JDU_DENTR, JDU_OFICIO, JDU_LOTE, JDU_REGIST, JDU_DREGIS, JDU_LIVRO, JDU_FOLHA, JDU_IDENT, JDU_DTMAIL, JDU_TIPRET, JDU_STASIT "
		cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
		cQuery += "	WHERE "
		cQuery += "	    JDU.JDU_OFICIO = '" + cCodOficio +  "' "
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
		cCadastro := STR0031 //"Altera็ใo de Contratos"

 		aCamposTit := {{"E1_OK",,},{"JDU_ITEM",,STR0010},{"JDU_NUMRA",,STR0011},{"JDU_CURSO",,STR0012},; //"Item"###"Num. RA"###"C๓d. Curso"
			{"JDU_VERSAO",,STR0013},{"JDU_PERLET",,STR0015},{"JDU_PERIOD",,STR0065},{"JDU_ANOLET",,STR0016},{"JDU_HABILI",,STR0017},{"JDU_HABILI2",,STR0066},; //"Versใo"###"Per. Letivo"###"Perํodo"###"Ano Letivo"###"C๓d. Habilita็a๕"
			{"JDU_DCOLAC",,STR0021},{"JDU_DRECEB",,STR0032},{"JDU_DDISP",,STR0033},{"JDU_DENTR",,STR0034},; //"Dt. Cola็ใo"###"Dt. Receb."###"Dt. Disp."###"Dt. Entrega"
			{"JDU_OFICIO",,STR0023},{"JDU_LOTE",,STR0035},{"JDU_REGISTO",,STR0036},{"JDU_DREGIS",,STR0037},; //"Num. Oficio"###"Lote"###"Num. Registro"###"Dt. Registro"
			{"JDU_LIVRO",,STR0038},{"JDU_FOLHA",,STR0039},{"JDU_IDENT",,STR0040},{"JDU_DTMAIL",,STR0041},; //"Num. Livro"###"Num. Folha"###"Identifica็ใo"###"Dt. E-mail"
			{"JDU_TIPRET",,STR0042},{"JDU_STASIT",,STR0043}}   //"Tp. de Retirada"###"Status"
        
		//Guardar itens da MBrowse
		aRotina2 := aRotina  

		// Itens para MarkBrow
		aRotina := { {STR0025,"AC215GRA",0,1} ,; //"Gravar"
             		{STR0026,"AC215MT()",0,2} ,; //"Selecionar Todas"
             		{STR0027,"AC215IM()",0,3} } //"Inverter Sele็ใo"
		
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
ฑฑบPrograma  ณAC215GRA  บAutor  ณFabiana Leal        บ Data ณ  16/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออ นฑฑ
ฑฑบDesc.     ณGrava as alteracoes do Oficio                                บฑฑ
ฑฑบ          ณAltera o numero do oficio do dilpoma/certificado (JDU_OFICIO)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ นฑฑ
ฑฑบUso       ณ ACAA215 - Gestao Educacional                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC215GRA()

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
		        	JDU->JDU_OFICIO = ""
		        	MsUnlock()
			 	End  
			End If			    
			TMP->(dbSkip())
		End
	Else
		MsgAlert(STR0044, STR0045) //"Para alterar ้ necessแrio deixar selecionado um ou mais itens."###"Aviso"
	EndIF 
		
	oDlg := GetMBrowse()
	oDlg:End()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณAjustaSX1 ณ Autor ณFabiana Leal           ณ Data ณ16/06/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณMonta perguntas no SX1.                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0046 	," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                     ,"JAF" ,,,"mv_par01") //"Curso Padrใo De"
PutSx1(cPerg,"02",STR0047 	," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAF')"  			  ,"JAF" ,,,"mv_par02") //"Curso Padrใo At้"
PutSx1(cPerg,"03",STR0048 	," "," ","mv_ch3" ,"C",02,0,0,"G",""                                     			  ,""    ,,,"mv_par03") //"Perํodo Letivo De"
PutSx1(cPerg,"04",STR0049 	," "," ","mv_ch4" ,"C",02,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         			  ,""    ,,,"mv_par04") //"Periodo Letivo At้"
PutSx1(cPerg,"05",STR0061 	," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     			  ,""    ,,,"mv_par05") //"Perํodo De"
PutSx1(cPerg,"06",STR0062 	," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         			  ,""    ,,,"mv_par06") //"Periodo At้"
PutSx1(cPerg,"07",STR0050 	," "," ","mv_ch7" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         			  ,"J50" ,,,"mv_par07") //"Habilita็ใo De"
PutSx1(cPerg,"08",STR0051 	," "," ","mv_ch8" ,"C",06,0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JDK')"  			  ,"J50" ,,,"mv_par08") //"Habilita็ใo At้"
PutSx1(cPerg,"09",STR0063 	," "," ","mv_ch9" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         			  ,"J50" ,,,"mv_par09") //"Habilita็ใo 2 De"
PutSx1(cPerg,"10",STR0064 	," "," ","mv_cha" ,"C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')"  			  ,"J50" ,,,"mv_par10") //"Habilita็ใo 2 At้"
PutSx1(cPerg,"11",STR0052 	," "," ","mv_chb" ,"C",04,0,0,"G",""                                     			  ,""    ,,,"mv_par11") //"Ano De"
PutSx1(cPerg,"12",STR0053 	," "," ","mv_chc" ,"C",04,0,0,"G","'Z' $ MV_PAR12 .OR. naovazio"         			  ,""    ,,,"mv_par12") //"Ano At้"
PutSx1(cPerg,"13",STR0054 	," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         			  ,"JA3" ,,,"mv_par13") //"Unidade De"
PutSx1(cPerg,"14",STR0055 	," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JA3')"  			  ,"JA3" ,,,"mv_par14") //"Unidade At้"
PutSx1(cPerg,"15",STR0056 	," "," ","mv_chf" ,"C",03,0,0,"G",""                                     			  ,""    ,,,"mv_par15") //"Turno De"
PutSx1(cPerg,"16",STR0057 	," "," ","mv_chg" ,"C",03,0,0,"G","'Z' $ MV_PAR16 .OR. naovazio"         			  ,""    ,,,"mv_par16") //"Turno At้"
PutSx1(cPerg,"17",STR0058 	," "," ","mv_chh" ,"C",10,0,0,"G","ExistCpo('JDT')"                      		      ,"JDT" ,,,"mv_par17") //"C๓digo Contrato"
PutSx1(cPerg,"18",STR0059   ," "," ","mv_chi" ,"C",10,0,0,"G","ExistChav('JDV') .And. FreeForUse('JDV',MV_PAR18)",""    ,,,"mv_par18") //"Numero do Oficio"
PutSx1(cPerg,"19",STR0060	," "," ","mv_chj" ,"D",08,0,0,"G","naovazio"                             			  ,""    ,,,"mv_par19")	 //"Data da Emissใo do Ofํcio:"
	
Return Nil