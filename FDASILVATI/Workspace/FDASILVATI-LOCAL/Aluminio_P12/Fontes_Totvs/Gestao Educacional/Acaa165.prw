#INCLUDE "ACAA165.ch"
#Include "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA165   บ Autor ณ Fabiana Leal       บ Data ณ  02/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Diplomas / Certificados.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAA165

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCadastro := STR0001 //"Cadastro de Diplomas / Certificados"
Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
             {STR0003,"AC165MNT",0,2} ,; //"Visualizar"
             {STR0004,"ACA165EX",0,3} ,; //"Gerar Dip./Cert."
             {STR0005,"AC165MNT",0,4} ,; //"Alterar"
             {STR0006,"AC165MNT",0,5} } //"Excluir Grupo"
Private aRotina2 := {}
Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

dbSelectArea("JDU")
dbSetOrder(1)

dbSelectArea("JDU")
mBrowse( 6,1,22,75,"JDU")

Return
     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณACA165EX   ณ Autor ณ Fabiana Leal         ณ Data ณ 02/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Grava Diplomas / Certificados                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACA165EX(eXPc1,eXPn1,eXPn2)                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA165 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA165EX (cAlias, nReg, nOpc)
Local cMarca := GetMark()
Private cMarca2
Private cPerg  := "ACA165"
Private cCadastro
Private aCamposTit := {} 
Private cArqTemp
	
	cMarca2 = cMarca

	If nOpc==3	//"Gerar Dip./Cert."

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ mv_par01 - Curso Padrใo De                                  ณ
		//ณ mv_par02 - Curso Padrใo At้                                 ณ
		//ณ mv_par03 - Perํodo Letivo De                                ณ
		//ณ mv_par04 - Periodo Letivo At้                               ณ
		//ณ mv_par05 - Perํodo De		                                ณ
		//ณ mv_par06 - Periodo At้      		                        ณ
		//ณ mv_par07 - Habilita็ใo De                                   ณ
		//ณ mv_par08 - Habilita็ใo At้                                  ณ
		//ณ mv_par09 - Ano De                                           ณ
		//ณ mv_par10 - Ano At้                                          ณ
		//ณ mv_par11 - Unidade De                                       ณ
		//ณ mv_par12 - Unidade At้                                      ณ
		//ณ mv_par13 - Turno De                                         ณ
		//ณ mv_par14 - Turno At้                                        ณ
		//ณ mv_par15 - Data Cola็ใo                                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AjustaSx1(cPerg)
		If !Pergunte(cPerg, .T.)
			Return NIL
		EndIf
		
		cQuery := "	SELECT '  ' E1_OK,  JBE.JBE_NUMRA, JAF.JAF_COD, JAF.JAF_VERSAO, JAF.JAF_DESC, JAR.JAR_PERLET, JAR.JAR_PERIOD, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAR.JAR_HABILI, JDK.JDK_DESC, '      ' JDU_HABIL2, '" + Space(60) + "' JDU_DHABI2, '" + cValtoChar(mv_par15) + "' DT_COLACAO, JAF.JAF_DIPCER, JBE.JBE_CODCUR, '     ' VAZIO " 
		cQuery += "	from " + RetSqlName("JBE") + " JBE "                                                                                                                            
		cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH "
		cQuery += "	        ON JAH.JAH_CODIGO = JBE.JBE_CODCUR "
		cQuery += "	    INNER JOIN " + RetSqlName("JAF") + " JAF "
		cQuery += "	        ON JAF.JAF_COD = JAH.JAH_CURSO AND JAH.JAH_VERSAO = JAF.JAF_VERSAO  AND JAF.JAF_ATIVO = '1' "
		cQuery += "	    INNER JOIN " + RetSqlName("JAR") + " JAR "
		cQuery += "	        ON JAR.JAR_CODCUR = JBE.JBE_CODCUR AND JAR.JAR_PERLET = JBE.JBE_PERLET  AND JBE.JBE_HABILI = JAR.JAR_HABILI "
		cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 "
		cQuery += "	        ON JA3_CODLOC = JAH.JAH_UNIDAD "
		cQuery += "	    INNER JOIN " + RetSqlName("SX5") + " X5 "
		cQuery += "	        ON X5.X5_CHAVE = JAH_TURNO AND X5.X5_TABELA = 'F5' "
		cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK "
		cQuery += "	        ON JDK.JDK_CODIGO = JAR.JAR_HABILI "
		cQuery += "	WHERE "
		cQuery += "	    JAF.JAF_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
		cQuery += "	    AND JAR.JAR_PERLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
		cQuery += "	    AND JAR.JAR_HABILI BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "'     "
		cQuery += "	    AND JAR.JAR_ANOLET BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
		cQuery += "	    AND JA3.JA3_CODLOC BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "'     "
		cQuery += "	    AND X5.X5_CHAVE BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' " 	  
		cQuery += "	    AND JAR.JAR_PERIOD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
		cQuery += "     AND NOT EXISTS(SELECT * FROM " + RetSqlName("JDU") + " JDU WHERE JDU.JDU_NUMRA = JBE.JBE_NUMRA AND JDU.JDU_CURSO = JAF.JAF_COD AND JDU.JDU_PERLET = JAR.JAR_PERLET AND JDU.JDU_HABILI = JAR.JAR_HABILI AND JDU.JDU_PERIOD = JAR.JAR_PERIOD AND JDU.D_E_L_E_T_ = ' ' AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' )"
		cQuery += "   	AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
		cQuery += "   	AND JAF.JAF_FILIAL = '" + xFilial("JAF") + "' "
		cQuery += "   	AND JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "   
		cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
		cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "   
		cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "   
		cQuery += "   	AND JBE.JBE_ATIVO = '5' "   
		cQuery += "	    AND JBE.D_E_L_E_T_ = ' ' AND JAF.D_E_L_E_T_ = ' ' AND JAR.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND X5.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery(cQuery)	
	    
		cArqTemp  := CriaTrab(NIL,.F.)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)

		dbSelectArea("TMP") 
		__dbCopy(cArqTemp,{ },,,,,.F.,)
		DbCloseArea()

		dbUseArea(.T.,,cArqTemp,"TMP",.F.)
		TCSetField("TMP", "DT_COLACAO", "D")
		
		DbSelectArea("TMP")
		DbGoTop()
		
		While TMP->(!EOF()) //Verificar se tem segunda habilita็ใo	
			DbSelectArea("JBE")
			dbSetOrder(1) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			DbGoTop()
			JBE->(Dbseek(xFilial("JBE")+TMP->JBE_NUMRA+TMP->JBE_CODCUR))
			While JBE->(!EOF() .And. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR == xFilial("JBE")+TMP->JBE_NUMRA+TMP->JBE_CODCUR)
				If JBE->JBE_ATIVO = "2" .And. JBE->JBE_HABILI <> TMP->JAR_HABILI // Ver se o Tipo e nao(2) e se a segunda habilitacao e diferente da primeira
					DbSelectArea("JDK")
					dbSetOrder(1) //JDK_FILIAL+JDK_CODIGO
					DbGoTop()
					If JDK->(Dbseek(xFilial("JDK")+JBE->JBE_HABILI))
						RecLock("TMP",.F.)
						TMP->JDU_HABIL2 := JBE->JBE_HABILI
					    TMP->JDU_DHABI2 := JDK->JDK_DESC
					    MsUnlock()
					EndIf					
					JBE->(dbGobottom()) //Vai para o ultimo registro para sair do loop
				EndIf
				JBE->(dbSkip())
			End
			TMP->(dbSkip())
		End
		
		DbSelectArea("TMP")
		DbGoTop()		
	
		//MarkBrowse dos Alunos para Gera็ใo de Diploma / Certificado
		cCadastro := STR0007		 //"Lista de Alunos"
		aCamposTit := {{"E1_OK",,},{"JBE_NUMRA",,STR0008},{"JAF_COD",,STR0009},{"JAF_VERSAO",,STR0010},; //"Num. RA"###"C๓d. Curso"###"Versใo"
				  			{"JAF_DESC",,STR0011},{"JAR_PERLET",,STR0012},{"JAR_ANOLET",,STR0013},{"JAR_PERIOD",,STR0041}, ; //"Desc. Curso"###"Per. Letivo"###"Ano Letivo"###"Perํodo"
				  			{"JAR_HABILI",,STR0014},{"JDK_DESC",,STR0015},{"JDU_HABIL2",,STR0044},{"JDU_DHABI2",,STR0045}, ; //"C๓d. Habilita็a๕"###"Habilita็ใo"###"C๓d. Habilita็ใo 2"###"Habilita็ใo 2"
				  			{"DT_COLACAO",,STR0016},{"JAF_DIPCER",,STR0017}, {"VAZIO",,}} //"Dt. Cola็ใo"###"Tipo Dip. Cert."
		//Guardar itens da MBrowse
		aRotina2 := aRotina

		// Itens para MarkBrow
		aRotina := { {STR0018,"ACA165GR()",0,1} ,;  //"Gravar"
             		{STR0019,"ACA165MT()",0,2} ,; //"Selecionar Todas"
             		{STR0020,"ACA165IM()",0,3} } //"Inverter Sele็ใo"
		
		MarkBrow("TMP","E1_OK",,aCamposTit,,cMarca)
			
		DbSelectArea("TMP")
	    DbCloseArea()          
	    //Apagar arquivo temporario
	    Ferase(cArqTemp + ".DBF")
		
		//Voltar itens da MBrowse
		aRotina := {}
		aRotina := aRotina2
	
	End If
	
Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA165GR  บAutor  ณFabiana Leal        บ Data ณ  03/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava as informacoes no banco (JDU).                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacacional                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA165GR()
Local ACBPDOC
Local ACBPFIN
Local lPendDoc
Local lPendFin
Local cStatus
Local nItem := "00"

	// Grava informacoes na tabela JDU	
	DbSelectArea("TMP")
	DbGoTop()
	
	While TMP->(!EOF()) //Existe titulos a cadastrar
	    If TMP->E1_OK <> " " // Gravar somente os itens marcados
			
			nItem := "00"
			DbSelectArea("JDU")
	        DbSetOrder(3)
	        JDU->(Dbseek(xFilial("JDU")+TMP->JBE_NUMRA))
	        While JDU->(!EoF() .and. JDU_FILIAL+JDU_NUMRA == xFilial("JDU")+TMP->JBE_NUMRA) //Numero RA+Item
		        nItem := JDU->JDU_ITEM	        	
	        	JDU->(dbSkip())
			End
			nItem := Val(nItem) + 1
			
			RecLock("JDU",.T.)    
	                                        
	        JDU->JDU_FILIAL := xFilial("JDU")
			JDU->JDU_ITEM  := StrZero(nItem,2)
		    JDU->JDU_NUMRA := TMP->JBE_NUMRA    
			JDU->JDU_CURSO := TMP->JAF_COD    				    
			JDU->JDU_VERSAO := TMP->JAF_VERSAO
			JDU->JDU_PERLET := TMP->JAR_PERLET
			JDU->JDU_PERIOD := TMP->JAR_PERIOD
			JDU->JDU_ANOLET := TMP->JAR_ANOLET
			JDU->JDU_HABILI := TMP->JAR_HABILI
			JDU->JDU_HABIL2 := TMP->JDU_HABIL2
			JDU->JDU_DCOLAC := cToD(TMP->DT_COLACAO)
	        
	        //Verificar Parametros
	        ACBPDOC := GETMV("MV_ACBPDOC")
			If ACBPDOC = .T. //Verificar se tem pendencia de documentos 
				lPendDoc := .F.	
				DbSelectArea("JC6")
		        DbSetOrder(2)
		        JC6->(Dbseek(xFilial("JC6")+TMP->JAF_COD+TMP->JBE_NUMRA))
		        While JC6->(!EoF() .and. JC6_FILIAL+JC6_CODCUR+JC6_NUMRA == xFilial("JC6")+TMP->JAF_COD+TMP->JBE_NUMRA) //Cod.Curso + Numero RA + Cod.Document
		        	If JC6->JC6_STATUS = "1"
		        		lPendDoc = .T.
		        	EndIf
		        	JC6->(dbSkip())
				End	  		
	  		Else
	  			lPendDoc := .F.	
			EndIf

	        //Verificar Parametro
			ACBPFIN := GETMV("MV_ACBPFIN")				
			If ACBPFIN = .T. //Verificar se tem pendencias financeiras
				lPendFin := .F.	
				DbSelectArea("SE1")
		        DbSetOrder(18) //I
		        SE1->( Dbseek(xFilial("SE1") + TMP->JBE_NUMRA) )		        
		        While SE1->(!EoF() .and. E1_FILIAL+E1_NUMRA == xFilial("SE1")+TMP->JBE_NUMRA ) //Numero RA + Vencimento + Prefixo
		        	If SE1->E1_SALDO > 0
		        		lPendFin = .T.
		        	EndIf		        
			        SE1->(dbSkip())
				End
			Else
	  			lPendFin := .F.	
			EndIf
			
			If lPendDoc = .T. .And. lPendFin = .T.
				cStatus = "4" //4 - Pend๊ncia Ambos
			ElseIf lPendDoc = .T. 
				cStatus = "3" //3 - Pend๊ncia Documentos
			ElseIf lPendFin = .T. 
				cStatus = "2" //2=Pend๊ncia Financeira
			Else
				cStatus = "1" //1=Ok
			EndIf

	        JDU->JDU_STASIT := cStatus
	    
		    MsUnlock()
		End If			    
		TMP->(dbSkip())
	End
	oDlg := GetMBrowse()
	oDlg:End()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA165MT  บAutor  ณFabiana Leal        บ Data ณ  07/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca Todos os itens da MBrowse                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA165MT()

	DbSelectArea("TMP")
	DbGoTop()
	
	While TMP->(!EOF()) //Varrer arquivo temporario para Marcar
	    RecLock("TMP", .F.)
			TMP->E1_OK = cMarca2
		msUnlock()
		TMP->(dbSkip())
	End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA165IM  บAutor  ณFabiana Leal        บ Data ณ  07/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inverte Marca dos Itens da MBrowse                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA165IM()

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

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC165MNT  บAutor  ณFabiana Leal        บ Data ณ  06/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela modelo 2                                              บฑฑ
ฑฑบ          ณ Agrupando por Curso, Habilitacao, Periodo Letivo e Ano     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC165MNT(cAlias, nReg, nOpcx)  

Local aEstIni := GetArea()
Local aEstJDU := JDU->(GetArea())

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
Private cCodCur := JDU->JDU_CURSO	
Private cDesCur := POSICIONE("JAF",1,XFILIAL("JAF")+JDU->JDU_CURSO+JDU->JDU_VERSAO,"JAF_DESC") //JDU->JDU_DCURSO	
Private cPerLet := JDU->JDU_PERLET
Private cAnoLet := JDU->JDU_ANOLET
Private cCodHab := JDU->JDU_HABILI
Private cDesHab := POSICIONE("JDK",1,XFILIAL("JDK")+JDU->JDU_HABILI,"JDK_DESC") //JDU->JDU_DHABILI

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
dbSetOrder(2)

	JDU->(Dbseek(xFilial("JDU")+cCodCur+cPerLet+cCodHab+cAnoLet)) //JDU_FILIAL+JDU_CURSO+JDU_PERLET+JDU_HABILI+JDU_ANOLET
	While JDU->(!EOF();
		.And. JDU->JDU_FILIAL == xFilial("JDU");
		.And. JDU->JDU_CURSO  == cCodCur;
		.And. JDU->JDU_PERLET  == cPerLet;
		.And. JDU->JDU_ANOLET  == cAnoLet;		
		.And. JDU->JDU_HABILI  == cCodHab)
		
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
aPosGet := msObjGetPos(aSize[3] - aSize[1], 396, {{5,30,140,165,150}})

// Monta dialogo
Define msDialog oDlg Title OemtoAnsi(cCadastro) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd Pixel

@ 25,aPosGet[1][1] Say OemToAnsi(STR0021) Size 40,10 of oDlg Pixel 	 //"Curso:"
@ 25,aPosGet[1][2] msGet (cValToChar(cCodCur) + " - " + cValToChar(cDesCur)) When .F. Size 100,10 of oDlg Pixel 	

@ 40,aPosGet[1][1] Say OemToAnsi(STR0022) Size 40,10 of oDlg Pixel //"Habilita็ใo:"
If AllTrim(cValToChar(cCodHab)) <> ""
	@ 40,aPosGet[1][2] msGet (cValToChar(cCodHab) + " - " + cValToChar(cDesHab)) When .F. Size 100,10 of oDlg Pixel
Else
	@ 40,aPosGet[1][2] msGet ("") When .F. Size 100,10 of oDlg Pixel
End If

@ 25,aPosGet[1][3] Say OemToAnsi(STR0023) Size 40,10 of oDlg Pixel	 //"Per. Letivo:"
@ 25,aPosGet[1][4] msGet cPerLet When .F. Size 50,10 of oDlg Pixel	

@ 40,aPosGet[1][3] Say OemToAnsi(STR0024) Size 40,10 of oDlg Pixel //"Ano Letivo:"
@ 40,aPosGet[1][4] msGet cAnoLet When .F. Size 50,10 of oDlg Pixel

oGet := msGetDados():New(aPosObj[2][1], aPosObj[2][2], aPosObj[2][3], aPosObj[2][4], nOpcx, "ACA165LOk", "ACA165TOk", , lDel,,, .T.,Len(aCols))

Activate msDialog oDlg on Init EnchoiceBar(oDlg, IIf((nOpcx == 4 .Or. nOpcx == 5), {|| ACA165AGr(nOpcx), oDlg:End()}, {|| oDlg:End()}), {|| oDlg:End()})

// Restaura ambiente
RestArea(aEstJDU)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA165LOk บAutor  ณFabiana Leal        บ Data ณ  07/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida linha da getdados                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA165LOk()
Local nDtCol := aScan(aHeader, {|x| rTrim(x[2]) == "JDU_DCOLAC"}) 

// Verifica se linha esta deletada
If aCols[n][Len(aHeader) + 1]
	Return(.T.)
EndIf

// Verifica se campos estao preenchidos
If Empty(aCols[n][nDtCol])
	MsgAlert(STR0025 + aHeader[nDtCol][1] + STR0026, STR0027) //"O campo '"###"' deve ser informado!"###"Aviso"
	Return(.F.)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA165TOk บAutor  ณFabiana Leal        บ Data ณ  07/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida toda getdados                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA165TOk()
Local nDtCol := aScan(aHeader, {|x| rTrim(x[2]) == "JDU_DCOLAC"})
Local nLinha := Len(aCols)
Local nUsado := Len(aHeader)
Local i

For i := 1 to nLinha
	// Verifica se linha esta deletada
	If aCols[i][nUsado + 1]
		Return(.T.)
	EndIf
	
	// Verifica se campos estao preenchidos
	If Empty(aCols[i][nDtCol])
		MsgAlert(STR0025 + aHeader[nDtCol][1] + STR0026, STR0027) //"O campo '"###"' deve ser informado!"###"Aviso"
		Return(.F.)
	EndIf

Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA165AGr บAutor  ณFabiana Leal        บ Data ณ  07/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Altera / Exclui informacoes (JDU)                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA165 - Gestao Educacacinal                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA165AGr(nOpcx)
Local nUsado := Len(aHeader)
Local nLinha := Len(aCols)
Local i, j
Local nRa
Local nItRa
    
	If nOpcx==4	//"Alterar"

		// Grava acols
		For i := 1 to nLinha
					
			//Pegar Cod. Curso, RA e Item
			nItRa := aCols[i][1]
			nRA := aCols[i][2]
			nCodCur := aCols[i][3]
			
			// Posiciona arquivo
			dbSelectArea("JDU")
			DbGoTop()
			dbSetOrder(1)   //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
			
			If Dbseek(xFilial("JDU")+nItRa+nCodCur+nRA) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
				RecLock("JDU", .F.)
			Else
				RecLock("JDU", .T.)
			EndIf
			
			For j := 1 to nUsado
				If aHeader[j][10] != "V"
					FieldPut(FieldPos(aHeader[j][2]), aCols[i][j])
				EndIf
			Next j
			
			JDU->JDU_FILIAL := xFilial("JDU")
			JDU->JDU_CURSO  := cCodCur
			JDU->JDU_PERLET := cPerLet
			JDU->JDU_ANOLET := cAnoLet		
			JDU->JDU_HABILI := cCodHab
			
			msUnlock()
		Next i

	ElseIf nOpcx==5	//"Excluir"
	
		// Grava acols
		For i := 1 to nLinha
		    
			//Pegar Cod. curso, RA e Item
			nItRa := aCols[i][1]
			nRA := aCols[i][2]
			nCodCur := aCols[i][3]
		
			// Posiciona arquivo
			dbSelectArea("JDU")
			DbGoTop()
			dbSetOrder(1)  //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
			
			If Dbseek(xFilial("JDU")+nItRa+nCodCur+nRA) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
				RecLock("JDU", .F.)
				dbDelete()
				msUnlock()
				Loop
			EndIf
			
		Next i
	EndIf 
		
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ AcaX3Cmb       ณ Autor ณ Fabiana Leal    ณ Data ณ 09/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna o conteudo do campo X3_Combo referente ao campo    ณฑฑ
ฑฑณ          ณ passado como parametro.                     				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ ACAA165 - Gestao Educacacinal                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AcaX3Cmb(cCampo,cCodCur,cCodVer)

Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, cCampo, "X3CBox()" ),,, 1 )
Local cConteudo :=POSICIONE("JAF",1,XFILIAL("JAF")+cCodCur+cCodVer,"JAF_DIPCER")

REturn Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cConteudo } )][3] ))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณAjustaSX1 ณ Autor ณFabiana Leal           ณ Data ณ02/06/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta perguntas no SX1.                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ ACAA165 - Gestao Educacacinal                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0028 ," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par01") //"Curso Padrใo De"
PutSx1(cPerg,"02",STR0040 ," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par02") //"Curso Padrใo At้"
PutSx1(cPerg,"03",STR0029 ," "," ","mv_ch3" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par03") //"Perํodo Letivo De"
PutSx1(cPerg,"04",STR0030 ," "," ","mv_ch4" ,"C",02,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"mv_par04") //"Periodo Letivo At้"
PutSx1(cPerg,"05",STR0042 ," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par05") //"Perํodo De"
PutSx1(cPerg,"06",STR0043 ," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"mv_par06") //"Periodo At้"
PutSx1(cPerg,"07",STR0031 ," "," ","mv_ch7" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par07") //"Habilita็ใo De"
PutSx1(cPerg,"08",STR0032 ," "," ","mv_ch8" ,"C",06,0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par08") //"Habilita็ใo At้"
PutSx1(cPerg,"09",STR0033 ," "," ","mv_ch9" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par09") //"Ano De"
PutSx1(cPerg,"10",STR0034 ," "," ","mv_cha" ,"C",04,0,0,"G","'Z' $ MV_PAR10 .OR. naovazio"         ,""    ,,,"mv_par10") //"Ano At้"
PutSx1(cPerg,"11",STR0035 ," "," ","mv_chb" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par11") //"Unidade De"
PutSx1(cPerg,"12",STR0036 ," "," ","mv_chc" ,"C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par12") //"Unidade At้"
PutSx1(cPerg,"13",STR0037 ," "," ","mv_chd" ,"C",03,0,0,"G",""                                     ,""    ,,,"mv_par13") //"Turno De"
PutSx1(cPerg,"14",STR0038 ," "," ","mv_che" ,"C",03,0,0,"G","'Z' $ MV_PAR14 .OR. naovazio"         ,""    ,,,"mv_par14") //"Turno At้"
PutSx1(cPerg,"15",STR0039 ," "," ","mv_chf" ,"D",08,0,0,"G","naovazio"                             ,""    ,,,"mv_par15") //"Data Cola็ใo"
	
Return