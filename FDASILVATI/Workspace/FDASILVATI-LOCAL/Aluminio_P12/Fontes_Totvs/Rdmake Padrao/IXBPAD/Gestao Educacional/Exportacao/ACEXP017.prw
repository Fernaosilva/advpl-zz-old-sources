#include "rwmake.ch"      
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEXP017  ºAutor  ³Karen Honda         º Data ³  11/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração de arquivo para a tabela STURMADISC                º±±
±±º          ³ Exportação para o Classis RM                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP017( ExpC1, ExpC2, ExpC3, ExpC4, ExpC5 )              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo da Empresa do Protheus                       º±±
±±º          ³ExpC2 - Codigo da Filial do Protheus                        º±±
±±º          ³ExpC3 - Tipo de Curso escolhido para processamento          º±±
±±º          ³ExpC4 - Path e nome do arquivo para gerar o TXT             º±±
±±º          ³ExpC5 - Path e nome do arquivo para gerar o LOG de erro     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
  
User Function ACEXP017(cEmpresa, cFil, cTipCur, cArqTxt, cArqLog)
Local lRet         := .T.
Local cQuery       := ""                                                                        
Local cTexto       := ""
Local dData1       := ""
Local dData2       := ""
Local cAlias1      := GetNextAlias()
Local cAlias2      := GetNextAlias()
Local nTotRegs     := 0
Local nContador    := 0
                                                                                                        
cQuery := " SELECT JAH.JAH_CODIGO, JAH.JAH_TURNO,JAH.R_E_C_N_O_ JAH_RECNO,JAS.JAS_HABILI, JAS.JAS_CODDIS, SX5.X5_DESCRI,SX5.R_E_C_N_O_ X5_RECNO ,"
cQuery += " JBO.JBO_TURMA,JBO.JBO_PERLET,JBO.JBO_CODPRE, JBO.JBO_CODSAL, JBO.JBO_LUGAR, JBO.R_E_C_N_O_ JBO_RECNO, JAF.JAF_CCUSTO, JAF.R_E_C_N_O_  JAF_RECNO, "
cQuery += " JAR.JAR_DATA1, JAR.JAR_DATA2,JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAR.R_E_C_N_O_  JAR_RECNO "
cQuery += " FROM " + RetSqlName("JAH") + " JAH, " + RetSqlName("JAS") + " JAS, " + RetSqlName("JAR") + " JAR, " 
cQuery += RetSqlName("SX5") + " SX5, " + RetSqlName("JBO") + " JBO, " + RetSqlName("JAF") + " JAF "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial("JAH") +"' "
cQuery += " AND JAS.JAS_FILIAL = '" + xFilial("JAS") +"' "
cQuery += " AND JAF.JAF_FILIAL = '" + xFilial("JAF") +"' "
cQuery += " AND JBO.JBO_FILIAL = '" + xFilial("JBO") +"' "
cQuery += " AND JAR.JAR_FILIAL = '" + xFilial("JAR") +"' "
cQuery += " AND SX5.X5_FILIAL = '" + xFilial("SX5") +"' "
cQuery += " AND JAH.JAH_TURNO = SX5.X5_CHAVE "
cQuery += " AND SX5.X5_TABELA = 'F5'  "
cQuery += " AND JAH.JAH_CURSO  = JAF.JAF_COD "
cQuery += " AND JAH.JAH_VERSAO  = JAF.JAF_VERSAO "
cQuery += " AND JAH.JAH_CODIGO = JAS.JAS_CODCUR "
cQuery += " AND JAH.JAH_CODIGO = JBO.JBO_CODCUR "
cQuery += " AND JAS.JAS_PERLET = JBO.JBO_PERLET "
cQuery += " AND JAS.JAS_HABILI = JBO.JBO_HABILI "
cQuery += " AND JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " AND JBO.JBO_PERLET = JAR.JAR_PERLET "
cQuery += " AND JBO.JBO_HABILI = JAR.JAR_HABILI "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " AND JAF.D_E_L_E_T_ = ' ' "
cQuery += " AND JAS.D_E_L_E_T_ = ' ' "
cQuery += " AND JBO.D_E_L_E_T_ = ' ' "
cQuery += " AND SX5.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY  JAH.JAH_CODIGO,JBO.JBO_PERLET, JAS.JAS_HABILI, JBO.JBO_TURMA"
cQuery := changeQuery(cQuery)                                                                                                           
If Select(cAlias1)>0
	(cAlias1)->(dbCloseArea())
EndIf	
	
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias1, .F., .F.)

(cAlias1)->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
(cAlias1)->( dbGoTop() )

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

While (cAlias1)->( !Eof() )

	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "STURMADISC - Exportando registro "+alltrim(str(nContador))+" de "+alltrim(str(nTotRegs))
	oMMProcess:Refresh()

	dData1 := (cAlias1)->JAR_DATA1	
	dData2 := (cAlias1)->JAR_DATA2			

	cQuery := " SELECT DISTINCT JBL.JBL_DATA1,JBL.JBL_DATA2 "
	cQuery += " FROM " + RetSqlName("JBL") + " JBL "
	cQuery += " WHERE JBL.JBL_FILIAL = '" + xFilial("JBL")      + "' "
	cQuery += " AND JBL.JBL_CODCUR   = '" + (cAlias1)->JAH_CODIGO + "' "
	cQuery += " AND JBL.JBL_PERLET   = '" + (cAlias1)->JBO_PERLET + "' "
	cQuery += " AND JBL.JBL_TURMA    = '" + (cAlias1)->JBO_TURMA  + "' "
	cQuery += " AND JBL.JBL_CODDIS   = '" + (cAlias1)->JAS_CODDIS + "' "
	cQuery += " AND JBL.D_E_L_E_T_   = ' ' "
	cQuery := changeQuery(cQuery)                                                                                                           
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias2, .F., .F.)
	
	If (cAlias2)->( !Eof() )  
		If !Empty( (cAlias2)->JBL_DATA1 ) .and. !Empty( (cAlias2)->JBL_DATA2 )
			dData1 := (cAlias2)->JBL_DATA1	
			dData2 := (cAlias2)->JBL_DATA2			
		EndIf	
	EndIf 
	(cAlias2)->( DBCloseArea() )
	
	If Empty( (cAlias1)->X5_DESCRI ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->X5_RECNO )) +  "# - Campo descrição (X5_DESCRI) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JBO_TURMA ) .or. Empty( (cAlias1)->JBO_PERLET ) .or. Empty( (cAlias1)->JBO_CODPRE ) .or. Empty( (cAlias1)->JBO_CODSAL ) .or. Empty( (cAlias1)->JBO_LUGAR ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JBO_RECNO )) +  "# - Informações de local da turma (JBO) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JAH_CODIGO ) .or. Empty( (cAlias1)->JAH_TURNO ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAH_RECNO )) +  "# - Informações do curso ou turno (JAH) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( dData1 ) .or. Empty( dData2 )
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAR_RECNO )) +  "# - Informações de data início ou fim (JAR) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	Else
		cTexto := Alltrim( str( val(cEmpresa) ) )  + ";" // CODCOLIGADA 
		cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + ";" // CODCURSO
		cTexto += Alltrim( IIf(Empty( (cAlias1)->JAS_HABILI ), (cAlias1)->JAH_CODIGO, (cAlias1)->JAS_HABILI ) ) + ";" // CODHABILITACAO
		cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + ";" // CODGRADE
		cTexto += Alltrim( Substr( (cAlias1)->X5_DESCRI, 1, 15 )  ) + ";" // TURNO
		cTexto += Alltrim( str( val(cFil) ) )      + ";" // CODFILIAL
		cTexto += Alltrim( cTipCur )                + ";" // CODTIPOCURSO
		cTexto += Alltrim( (cAlias1)->JAR_ANOLET ) + Alltrim( (cAlias1)->JAR_PERIOD ) + ";" // CODPERLET <ANOPERIOD>
		cTexto += Alltrim( (cAlias1)->JAS_CODDIS ) + ";" // CODDISC
		cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + Alltrim( (cAlias1)->JBO_TURMA  ) + ";" // CODTURMA 
		cTexto += /*Alltrim( (cAlias1)->JBO_CODPRE ) + */ ";" // CODPREDIO
		cTexto += /*Alltrim( (cAlias1)->JBO_CODSAL ) +*/  ";" // CODSALA
		cTexto += Alltrim( (cAlias1)->JAF_CCUSTO ) + ";" // CODCUSTO
		cTexto += Alltrim( str( (cAlias1)->JBO_LUGAR) ) + ";" // MAXALUNOS
		cTexto += "0;"                                    // MINALUNOS <0>
		cTexto += substr(dData1,7,2) + "/" + substr(dData1,5,2) +"/" + substr(dData1,1,4) +";"  //DTINICIAL <DD/MM/AAAA>
		cTexto += substr(dData2,7,2) + "/" + substr(dData2,5,2) +"/" + substr(dData2,1,4) +";"  //DTFINAL <DD/MM/AAAA>
		cTexto += ";"                                     // NUMAULASEM <BRANCO>
		cTexto += ";"                                     // DURACAOAULA <BRANCO>
		cTexto += ""                                      // CUSTOMEDIO <BRANCO>
		U_AExpGrArq(cArqtxt, cTexto)
	EndIf
	(cAlias1)->( DBSkip() )	
	
EndDo
(cAlias1)->( DBCloseArea() ) 
  
Return lRet