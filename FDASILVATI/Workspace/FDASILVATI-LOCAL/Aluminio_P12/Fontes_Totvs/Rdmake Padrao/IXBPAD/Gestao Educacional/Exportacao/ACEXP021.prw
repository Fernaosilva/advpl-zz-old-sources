#include "rwmake.ch"      
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEXP021  ºAutor  ³Karen Honda         º Data ³  11/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração de arquivo para a tabela SETAPAS                   º±±
±±º          ³ Exportação para o Classis RM                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP021( ExpC1, ExpC2, ExpC3, ExpC4, ExpC5 )              º±±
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
  
User Function ACEXP021(cEmpresa, cFil, cTipCur, cArqTxt, cArqLog)
Local lRet         := .T.
Local cQuery       := ""                                                                        
Local cTexto       := ""
Local cAlias1      := GetNextAlias()
Local nTotRegs     := 0
Local nContador    := 0

cQuery := " SELECT JAH.JAH_CODIGO, JAH.JAH_TURNO,JAH.R_E_C_N_O_ JAH_RECNO,JAS.JAS_HABILI, JAS.JAS_CODDIS, SX5.X5_DESCRI,SX5.R_E_C_N_O_ X5_RECNO ,"
cQuery += " JBO.JBO_TURMA,JBO.JBO_PERLET, JBO.JBO_HABILI , JBO.R_E_C_N_O_ JBO_RECNO, "
cQuery += " JAR.JAR_DATA1,JAR.JAR_DATA2, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAR.JAR_PERLET,JAR.JAR_DPERLE,JAR.JAR_MEDAPR, JAR.R_E_C_N_O_  JAR_RECNO "
cQuery += " FROM " + RetSqlName("JAH") + " JAH, " + RetSqlName("JAS") + " JAS, " + RetSqlName("JAR") + " JAR, " 
cQuery += RetSqlName("SX5") + " SX5, " + RetSqlName("JBO") + " JBO "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial("JAH") +"' "
cQuery += " AND JAS.JAS_FILIAL = '" + xFilial("JAS") +"' "
cQuery += " AND JBO.JBO_FILIAL = '" + xFilial("JBO") +"' "
cQuery += " AND JAR.JAR_FILIAL = '" + xFilial("JAR") +"' "
cQuery += " AND SX5.X5_FILIAL = '" + xFilial("SX5") +"' "
cQuery += " AND JAH.JAH_TURNO = SX5.X5_CHAVE "
cQuery += " AND SX5.X5_TABELA = 'F5'  "
cQuery += " AND JAH.JAH_CODIGO = JAS.JAS_CODCUR "
cQuery += " AND JAH.JAH_CODIGO = JBO.JBO_CODCUR "
cQuery += " AND JAS.JAS_PERLET = JBO.JBO_PERLET "
cQuery += " AND JAS.JAS_HABILI = JBO.JBO_HABILI "
cQuery += " AND JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " AND JBO.JBO_PERLET = JAR.JAR_PERLET "
cQuery += " AND JBO.JBO_HABILI = JAR.JAR_HABILI "
cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " AND JAR.D_E_L_E_T_ = ' ' "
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
	cMMProcess := "SETAPAS - Exportando registro "+alltrim(str(nContador))+" de "+alltrim(str(nTotRegs))
	oMMProcess:Refresh()
	
	If Empty( (cAlias1)->X5_DESCRI ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->X5_RECNO ) ) +  "# - Campo descrição (X5_DESCRI) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JBO_TURMA ) .or. Empty( (cAlias1)->JBO_PERLET )  
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JBO_RECNO ) ) +  "# - Informações da turma (JBO) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JAH_CODIGO ) .or. Empty( (cAlias1)->JAH_TURNO ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAH_RECNO ) ) +  "# - Informações do curso ou turno (JAH) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JAR_DATA1 ) .or. Empty( (cAlias1)->JAR_DATA2 ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAR_RECNO ) ) +  "# - Informações de data do período (JAR) em branco." 
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JAR_DPERLE )		
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAR_RECNO ) ) +  "# - Informações de descrição do período (JAR) em branco. Curso: " +Alltrim((cAlias1)->JAH_CODIGO) + "Período: " +Alltrim((cAlias1)->JBO_PERLET)
		cTexto += "Habilitação: " + (cAlias1)->JBO_HABILI +  "Disciplina: " + Alltrim( (cAlias1)->JAS_CODDIS ) + "."
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	ElseIf Empty( (cAlias1)->JAR_MEDAPR ) 
		cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAR_RECNO )) +  "# - Informações de nota mínima (JAR) em branco. Curso: " +Alltrim((cAlias1)->JAH_CODIGO) + " Período: " +Alltrim((cAlias1)->JBO_PERLET)
		cTexto += " Habilitação: " + (cAlias1)->JBO_HABILI +  " Disciplina: " + Alltrim((cAlias1)->JAS_CODDIS) + "."
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	Else
		cTexto := Alltrim( str( val(cEmpresa) ) )  + ";" // CODCOLIGADA 
		cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + ";" // CODCURSO
		cTexto += Alltrim( IIf(Empty( (cAlias1)->JAS_HABILI ), (cAlias1)->JAH_CODIGO, (cAlias1)->JAS_HABILI ) ) + ";" // CODHABILITACAO
		cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + ";" // CODGRADE
		cTexto += Alltrim( SubStr( (cAlias1)->X5_DESCRI, 1, 15 ) ) + ";" // TURNO
		cTexto += Alltrim( str( val(cFil) ) )      + ";" // CODFILIAL 
		cTexto += Alltrim( cTipCur )                + ";" // CODTIPOCURSO
		cTexto += Alltrim( (cAlias1)->JAR_ANOLET ) + Alltrim( (cAlias1)->JAR_PERIOD ) + ";" // CODPERLET <ANOPERIOD>
		cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + Alltrim( (cAlias1)->JBO_TURMA  ) + ";" // CODTURMA
		cTexto += Alltrim( (cAlias1)->JAS_CODDIS ) + ";" // CODDISC 
		cTexto += Alltrim( str( val( (cAlias1)->JAR_PERLET ) ) ) + ";" // CODETAPA<PERLET>
		cTexto += "N;"                                     // TIPOETAPA <N>
		cTexto += Alltrim( SubStr((cAlias1)->JAR_DPERLE,1,60) ) + ";" // DESCRICAO
		cTexto += "10;"                                     // PONTDIST <10>
		cTexto += Alltrim( str( (cAlias1)->JAR_MEDAPR )  ) + ";" // MEDIA
		cTexto += ";"                                     // FREQMIN <BRANCO>
		cTexto += substr((cAlias1)->JAR_DATA1,7,2) + "/" + substr((cAlias1)->JAR_DATA1,5,2) +"/" + substr((cAlias1)->JAR_DATA1,1,4) +";" // DTINICIO <DD/MM/AAAA>
		cTexto += substr((cAlias1)->JAR_DATA2,7,2) + "/" + substr((cAlias1)->JAR_DATA2,5,2) +"/" + substr((cAlias1)->JAR_DATA2,1,4) +";" // DTFIM <DD/MM/AAAA>		
		cTexto += substr((cAlias1)->JAR_DATA1,7,2) + "/" + substr((cAlias1)->JAR_DATA1,5,2) +"/" + substr((cAlias1)->JAR_DATA1,1,4) +";" // DTINICIODIGITACAO <DD/MM/AAAA>
		cTexto += ";"                                     // DTLIMITEDIGITACAO <BRANCO>
		cTexto += "N;"                                    // DIGAULASDADAS <N>
		cTexto += "S;"                                    // EXIBENAWEB <S>
		cTexto += "S"                                     // ETAPAFINAL <S>
		U_AExpGrArq(cArqtxt, cTexto)
	EndIf                    
	(cAlias1)->( DBSkip() )	
EndDo
(cAlias1)->( DBCloseArea() ) 
  
Return lRet