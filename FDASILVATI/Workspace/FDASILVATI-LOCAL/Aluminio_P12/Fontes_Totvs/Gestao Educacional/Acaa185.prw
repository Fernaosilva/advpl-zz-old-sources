#INCLUDE "ACAA185.ch"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA185   บ Autor ณ Fabiana Leal       บ Data ณ  10/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Diplomas/Certificados Disponiveis.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAA185

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCadastro := STR0001 //"Diplomas/Certificados Disponํveis"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta um aRotina proprio                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
                     {STR0003,"AxVisual",0,2} ,; //"Visualizar"
                     {STR0004,"ACA185EX",0,3} ,; //"Informar Data"
                     {STR0005,"AC185MNT",0,4} ,; //"Alterar"
                     {STR0006,"ACA185DE",0,5} } //"Excluir"
Private aRotina2

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "JDU"

dbSelectArea("JDU")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Executa a funcao MBROWSE. Sintaxe:                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณACA185EX   ณ Autor ณ Fabiana Leal         ณ Data ณ 10/06/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Informar data dos Diplomas / Certificados Disponํveis      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACA185EX(eXPc1,eXPn1,eXPn2)                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA185 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA185EX (cAlias, nReg, nOpc)
Local cMarca := GetMark()
Private cMarca2
Private cPerg  := "ACA185"
Private cCadastro
Private aCamposTit := {}

	cMarca2 = cMarca

	If nOpc==3	//Informar Data

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ mv_par01 - Curso Padrใo De                                  ณ
		//ณ mv_par02 - Curso Padrใo At้                                 ณ
		//ณ mv_par03 - Perํodo Letivo De                                ณ
		//ณ mv_par04 - Periodo Letivo At้                               ณ
		//ณ mv_par05 - Perํodo De        		                        ณ
		//ณ mv_par06 - Periodo At้		                                ณ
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
		//ณ mv_par17 - Ofํcio De                                        ณ
		//ณ mv_par18 - Ofํcio At้                                       ณ
		//ณ mv_par19 - Lote De                                          ณ
		//ณ mv_par20 - Lote At้                                         ณ
		//ณ mv_par21 - Registro De                                      ณ
		//ณ mv_par22 - Registro At้                                     ณ
		//ณ mv_par23 - Dt Disponํvel                                    ณ
		//ณ mv_par24 - Tipo de Retirada                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		AjustaSx1(cPerg)
		
		If !Pergunte(cPerg, .T.)
			Return NIL
		EndIf

		cQuery := " SELECT '  ' E1_OK, JDU.JDU_ITEM, JDU.JDU_NUMRA, JDU.JDU_CURSO, JAH.JAH_DESC, JDU.JDU_PERLET, JDU.JDU_PERIOD, JDU.JDU_HABILI, JDU.JDU_HABIL2, JDU.JDU_ANOLET, JA3.JA3_CODLOC, X5.X5_CHAVE, JDU.JDU_OFICIO, JDU.JDU_LOTE, JDU.JDU_REGIST, JDU.JDU_DCOLAC, '" +  cValtoChar(mv_par23) + "' DT_DISP, '" + IIf(cValtoChar(mv_par24) == "3", "", cValtoChar(mv_par24)) + "' TIP_RET "
		cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
		cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH "
		cQuery += "	        ON JAH.JAH_CURSO = JDU.JDU_CURSO AND JAH.JAH_VERSAO = JDU.JDU_VERSAO "
		cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 "
		cQuery += "	        ON JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
		cQuery += 	"	    INNER JOIN " + RetSqlName("SX5") + " X5 "
		cQuery += "	        ON X5.X5_CHAVE = JAH_TURNO AND X5.X5_TABELA = 'F5' "	
		cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE "
		cQuery += "	        ON JBE.JBE_NUMRA = JDU.JDU_NUMRA AND JBE.JBE_CODCUR = JAH.JAH_CODIGO AND JBE.JBE_PERLET = JDU.JDU_PERLET "	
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
		cQuery += "	    AND JDU.JDU_LOTE BETWEEN '" + mv_par19 + "' AND '" + mv_par20 + "' "
		cQuery += "	    AND JDU.JDU_REGIST BETWEEN '" + mv_par21 + "' AND '" + mv_par22 + "' "
		cQuery += "	    AND JDU.JDU_DDISP = '' "
		cQuery += "	    AND JBE.JBE_ATIVO = '5' "
		cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
		cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
		cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
		cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "   
		cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("JBE")  + "' "   
		cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND X5.D_E_L_E_T_ = ' ' AND JBE.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY JDU.JDU_NUMRA, JDU.JDU_CURSO "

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
		cCadastro := STR0007		 //"Diplomas/Certificados Disponํveis - Informar Data"
		aCamposTit := {{"E1_OK",,},{"JDU_ITEM",,STR0008},{"JDU_NUMRA",,STR0009},{"JDU_CURSO",,STR0010},{"JAH_DESC",,STR0011},{"JDU_PERLET",,STR0012},{"JDU_PERIOD",,STR0056},; // //"Item"###"RA"###"C๓d. Curso"###"Curso"###"Per. Let"###"Periodo"
				  			{"JDU_HABILI",,STR0013},{"JDU_HABIL2",,STR0055},{"JDU_ANOLET",,STR0014},;  //"C๓d. Habilita็ใo"###"C๓d. Habilita็ใo 2"###"Ano Letivo"
				  			{"JA3_CODLOC",,STR0015},{"X5_CHAVE",,STR0016},{"JDU_OFICIO",,STR0017},; //"C๓d. Unidade"###"C๓d. Turno"###"Num. Ofํcio"
				  			{"JDU_LOTE",,STR0018},{"JDU_REGIST",,STR0019},{"JDU_DCOLAC",,STR0020},{"DT_DISP",,STR0021},{"TIP_RET",,STR0022}}  //"Num. Lote"###"Registro"###"Dt. Cola็ใo"###"Dt. Disponํvel"###"Tipo de Retirada"
		//Guardar itens da MBrowse
		aRotina2 := aRotina

		// Itens para MarkBrow
		aRotina := { {STR0023,"ACA185GR()",0,1} ,; //"Gravar"
             		{STR0024,"ACA185MT()",0,2} ,; //"Selecionar Todas"
             		{STR0025,"ACA185IM()",0,3} } //"Inverter Sele็ใo"
		
		MarkBrow("TMP","E1_OK",,aCamposTit,,cMarca)
			
		DbSelectArea("TMP")
	    DbCloseArea()          
	    //Apagar arquivo temporario
	    Ferase(cArqTemp + ".DBF")
		
		//Voltar itens da MBrowse
		aRotina := {}
		aRotina := aRotina2	
		
	EndIf
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA185GR  บAutor  ณFabiana Leal        บ Data ณ  10/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava as alteracoes no banco (JDU_DDISP, JDU_TIPRET).      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA185 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA185GR()

	// Grava informacoes na tabela JDU	
	DbSelectArea("TMP")
	DbGoTop()
	
	While TMP->(!EOF()) //Existe titulos a cadastrar
	    If TMP->E1_OK <> " " // Gravar somente os itens marcados			
			DbSelectArea("JDU")
	        dbSetOrder(1)  //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA			
	        If JDU->(Dbseek(xFilial("JDU")+TMP->JDU_ITEM+TMP->JDU_CURSO+TMP->JDU_NUMRA) )//JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA
				RecLock("JDU", .F.)
				JDU->JDU_DDISP := cToD(TMP->DT_DISP)
				JDU->JDU_TIPRET := TMP->TIP_RET	    
		    	MsUnlock()
		  	EndIf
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
ฑฑบPrograma  ณAC185MNT  บAutor  ณFabiana Leal        บ Data ณ  13/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Alterar Data Disponํvel e Tipo de Retirada                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA185 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC185MNT(cAlias, nReg, nOpcx)  
Local aEstJDU := JDU->(GetArea())

If dtoc(JDU->JDU_DDISP) <> "  /  /  "
	AxAltera("JDU",,4)
Else
	MsgAlert(STR0026, STR0027) //"Data Disponํvel nใo informada! Nใo serแ possํvel efetuar a altera็ใo!"###"Aviso"
End If 

// Restaura ambiente
RestArea(aEstJDU)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA185DE  บAutor  ณFabiana Leal        บ Data ณ  13/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Visualiza็ใo para Exclusao                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA185 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA185DE(cAlias, nReg, nOpcx)  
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
Local   aAltera := {}

//Cabecalho da Tela
Private cCodCur := JDU->JDU_CURSO	
Private cNumRA := JDU->JDU_NUMRA
Private cItem := JDU->JDU_ITEM

Private aHeader := {}
Private aCols   := {}

If dtoc(JDU->JDU_DDISP) <> "  /  /  "
	
	// Calcula as dimensoes dos objetos
	aSize := MsAdvSize(.T.)
	
	// calcula coordenadas do objeto
	aAdd(aObjects, {100, 50, .T., .T.})
	
	aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 5, 5}
	aPosObj := msObjSize(aInfo, aObjects, .T.)
	aPosGet := msObjGetPos(aSize[3] - aSize[1], 396, {{5,30,140,165,150}})
	
	// Monta dialogo
	Define msDialog oDlg Title OemtoAnsi(cCadastro) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd Pixel

	dbSelectArea("JDU")
	dbSetOrder(1)
	
	JDU->(Dbseek(xFilial("JDU")+cItem+cCodCur+cNumRA)) //JDU_FILIAL+JDU_ITEM+JDU_CURSO+JDU_NUMRA

	cAlias = "JDU"
	AcaMemory(cAlias,"")
	EnChoice( cAlias, JDU->( Recno() ), nOpcx, , , , ,aPosObj[1], , , , , , , ,.T. )
	
	Activate msDialog oDlg on Init EnchoiceBar(oDlg, IIf((nOpcx == 4 .Or. nOpcx == 5), {|| ACA185AGr(nOpcx), oDlg:End()}, {|| oDlg:End()}), {|| oDlg:End()})
	
Else
	MsgAlert(STR0028, STR0027) //"Data Disponํvel nใo informada! Nใo serแ possํvel excluir!"###"Aviso"
End If
 
// Restaura ambiente
RestArea(aEstJDU)

Return 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA185AGr บAutor  ณFabiana Leal        บ Data ณ  13/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Limpa Data e Tipo de Retirada (JDU)                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA185 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA185AGr(nOpcx)

	If nOpcx==5	//"Excluir"
		RecLock("JDU", .F.)
		JDU->JDU_DDISP  := cTod("")
		JDU->JDU_TIPRET := ""
		msUnlock()	
	EndIf 
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA185MT  บAutor  ณFabiana Leal        บ Data ณ  10/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca Todos os itens da MBrowse                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA185 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA185MT()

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
ฑฑบPrograma  ณACA185IM  บAutor  ณFabiana Leal        บ Data ณ  10/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Inverte Marca dos Itens da MBrowse                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA185 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA185IM()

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณAjustaSX1 ณ Autor ณFabiana Leal           ณ Data ณ10/06/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณMonta perguntas no SX1.                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0029 ," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par01") //"Curso Padrใo De"
PutSx1(cPerg,"02",STR0030 ," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par02") //"Curso Padrใo At้"
PutSx1(cPerg,"03",STR0031 ," "," ","mv_ch3" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par03")  //"Perํodo Letivo De"
PutSx1(cPerg,"04",STR0032 ," "," ","mv_ch4" ,"C",02,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"mv_par04")  //"Perํodo Letivo At้"
PutSx1(cPerg,"05",STR0051 ," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par05")  //"Perํodo De"
PutSx1(cPerg,"06",STR0052 ," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"mv_par06")  //"Perํodo At้"
PutSx1(cPerg,"07",STR0033 ," "," ","mv_ch7" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par07")  //"Habilita็ใo De"
PutSx1(cPerg,"08",STR0034 ," "," ","mv_ch8" ,"C",06,0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par08")  //"Habilita็ใo At้"
PutSx1(cPerg,"09",STR0053 ," "," ","mv_ch9" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par09")  //"Habilita็ใo 2 De"
PutSx1(cPerg,"10",STR0054 ," "," ","mv_cha" ,"C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par10")  //"Habilita็ใo 2 At้"                                                                                                                                          
PutSx1(cPerg,"11",STR0035 ," "," ","mv_chb" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par11")  //"Ano De"
PutSx1(cPerg,"12",STR0036 ," "," ","mv_chc" ,"C",04,0,0,"G","'Z' $ MV_PAR12 .OR. naovazio"         ,""    ,,,"mv_par12")  //"Ano At้"
PutSx1(cPerg,"13",STR0037 ," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par13")  //"Unidade De"
PutSx1(cPerg,"14",STR0038 ," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par14")  //"Unidade At้"
PutSx1(cPerg,"15",STR0039 ," "," ","mv_chf" ,"C",03,0,0,"G",""                                     ,""    ,,,"mv_par15")  //"Turno De"
PutSx1(cPerg,"16",STR0040 ," "," ","mv_chg" ,"C",03,0,0,"G","'Z' $ MV_PAR16 .OR. naovazio"         ,""    ,,,"mv_par16")  //"Turno At้"
PutSx1(cPerg,"17",STR0041 ," "," ","mv_chh" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JDV')"         ,"JDV" ,,,"mv_par17")	 //"Ofํcio De"
PutSx1(cPerg,"18",STR0042 ," "," ","mv_chi" ,"C",10,0,0,"G","'Z' $ MV_PAR18 .OR. ExistCpo('JDV')"  ,"JDV" ,,,"mv_par18")   //"Ofํcio At้"
PutSx1(cPerg,"19",STR0043 ," "," ","mv_chj" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JE4')"         ,"JE4" ,,,"mv_par19")	 //"Lote De"
PutSx1(cPerg,"20",STR0044 ," "," ","mv_chk" ,"C",10,0,0,"G","'Z' $ MV_PAR20 .OR. ExistCpo('JE4')"  ,"JE4" ,,,"mv_par20")   //"Lote At้"
PutSx1(cPerg,"21",STR0045 ," "," ","mv_chl" ,"C",16,0,0,"G",""                                     ,""    ,,,"mv_par21")	 //"Registro De"
PutSx1(cPerg,"22",STR0046 ," "," ","mv_chm" ,"C",16,0,0,"G","'Z' $ MV_PAR22 .OR. naovazio"         ,""    ,,,"mv_par22")   //"Registro At้"
PutSx1(cPerg,"23",STR0047 ," "," ","mv_chn" ,"D",08,0,0,"G","naovazio"                             ,""    ,,,"mv_par23")	 //"Dt Disponํvel"
PutSx1(cPerg,"24",STR0022 ," "," ","mv_cho" ,"N",01,0,0,"C",""                                     ,""    ,,,"mv_par24",STR0048,STR0048,STR0048,STR0049,STR0049,STR0049,STR0050,STR0050,STR0050,"","","","" ) //"Tipo de Retirada"###"ATA"###"ATA"###"ATA"###"Carta Registrada"###"Carta Registrada"###"Carta Registrada"###"Outros"###"Outros"###"Outros"
	
Return

