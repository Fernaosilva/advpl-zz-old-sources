#include "rwmake.ch"      
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEXP024  ºAutor  ³Karen Honda         º Data ³  11/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geração de arquivo para a tabela SNOTAETAPA                º±±
±±º          ³ Exportação para o Classis RM                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP024( ExpC1, ExpC2, ExpC3, ExpC4, ExpC5 )              º±±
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
  
User Function ACEXP024(cEmpresa, cFil, cTipCur, cArqTxt, cArqLog)
Local lRet         := .T.
Local cQuery       := ""                                                                        
Local cTexto       := ""
Local cAlias1      := GetNextAlias()
Local cAlias2      := GetNextAlias()
Local cTextoAnt    := ""
Local nTotRegs     := 0
Local nContador    := 0
                                                                                                        
default cEmpresa := '99'
default cFil := '  '
default cTipCur := '1'
default cArqLog := "c:\SNOTAETAPA_LOG.txt"
default cArqtxt := "c:\SNOTAETAPA.txt"

cQuery := " SELECT JAH.JAH_CODIGO, JAH.JAH_TURNO,JAH.R_E_C_N_O_ JAH_RECNO,JAS.JAS_HABILI, JAS.JAS_CODDIS, SX5.X5_DESCRI,SX5.R_E_C_N_O_ X5_RECNO ,"
cQuery += " JBO.JBO_TURMA,JBO.JBO_PERLET, JBO.JBO_HABILI , JBO.R_E_C_N_O_ JBO_RECNO, "
cQuery += " JAR.JAR_DATA1,JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAR.JAR_CRIAVA,JAR.JAR_PERLET, JAR.R_E_C_N_O_  JAR_RECNO "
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
If Select('QRYDISC')>0
	QRYDISC->(dbCloseArea())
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
	cMMProcess := "SNOTAETAPA - Exportando registro "+alltrim(str(nContador))+" de "+alltrim(str(nTotRegs))
	oMMProcess:Refresh()
	
	cQuery := " SELECT DISTINCT JC7.JC7_NUMRA, JC7.JC7_SITUAC, JC7.JC7_MEDFIM, JC7.JC7_MEDCON"
	cQuery += " FROM " + RetSqlName("JC7") + " JC7 "
	cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7")       + "' "
	cQuery += " AND JC7.JC7_CODCUR   = '" + (cAlias1)->JAH_CODIGO + "' "
	cQuery += " AND JC7.JC7_PERLET   = '" + (cAlias1)->JBO_PERLET + "' "              
	cQuery += " AND JC7.JC7_TURMA    = '" + (cAlias1)->JBO_TURMA  + "' "
	cQuery += " AND JC7.JC7_HABILI   = '" + (cAlias1)->JBO_HABILI  + "' "
	cQuery += " AND JC7.JC7_DISCIP   = '" + (cAlias1)->JAS_CODDIS + "' "
	cQuery += " AND JC7.D_E_L_E_T_   = ' ' "
	cQuery += " ORDER BY JC7.JC7_NUMRA "
	cQuery := changeQuery(cQuery)                                                                                                           
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias2, .F., .F.)
	
	If (cAlias2)->( !Eof() )
		While (cAlias2)->( !Eof() )     
		    If (cAlias2)->JC7_SITUAC == "1" // Se estiver cursando nao imprime
				(cAlias2)->( DBSkip() )
				Loop
			EndIf

		
			If Empty( (cAlias1)->X5_DESCRI ) 
				cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->X5_RECNO )) +  "# - Campo descrição turno (X5_DESCRI) em branco." 
				U_AExpGrArq(cArqLog, cTexto)
				lRet := .F.
			ElseIf Empty( (cAlias1)->JBO_TURMA ) .or. Empty( (cAlias1)->JBO_PERLET )  
				cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JBO_RECNO )) +  "# - Informações da turma (JBO) em branco." 
				U_AExpGrArq(cArqLog, cTexto)
				lRet := .F.
			ElseIf Empty( (cAlias1)->JAH_CODIGO ) .or. Empty( (cAlias1)->JAH_TURNO ) 
				cTexto := dtoc(date()) + " - " + time() + " - #" + Alltrim(str( (cAlias1)->JAH_RECNO )) +  "# - Informações do curso ou turno (JAH) em branco." 
				U_AExpGrArq(cArqLog, cTexto)
				lRet := .F.
			ElseIf Empty( (cAlias1)->JAR_CRIAVA )
				cTexto := dtoc(date()) + " - " + time() +" - #" + Alltrim(str( (cAlias1)->JAR_RECNO )) +  "# - Critério de avaliação em branco. Curso: " +Alltrim((cAlias1)->JAH_CODIGO) + " Período: " +Alltrim((cAlias1)->JBO_PERLET)
				cTexto += " Habilitação: " + (cAlias1)->JBO_HABILI + "."
				U_AExpGrArq(cArqLog, cTexto)
				lRet := .F.
			ElseIf !(cAlias1)->JAR_CRIAVA $ "12" 
				cTexto := dtoc(date()) + " - " + time() +" - #" + Alltrim(str( (cAlias1)->JAR_RECNO )) +  "# - Critério de avaliação diferente de nota ou conceito. Curso: " +Alltrim((cAlias1)->JAH_CODIGO) + " Período: " +Alltrim((cAlias1)->JBO_PERLET)
				cTexto += " Habilitação: " + (cAlias1)->JBO_HABILI + "."
				U_AExpGrArq(cArqLog, cTexto)
				lRet := .F.
			ElseIf ( (cAlias1)->JAR_CRIAVA == "1" .and. Empty( (cAlias2)->JC7_MEDFIM ) ) .or. ( (cAlias1)->JAR_CRIAVA == "2" .and. Empty( (cAlias2)->JC7_MEDCON ) )
				cTexto := dtoc(date()) + " - " + time() +" - #0# - Nota em branco. Curso: " +Alltrim((cAlias1)->JAH_CODIGO) + " Período: " +Alltrim((cAlias1)->JBO_PERLET)
				cTexto += " Habilitação: " + (cAlias1)->JBO_HABILI +  " Disciplina: " + Alltrim((cAlias1)->JAS_CODDIS) + " RA: " + Alltrim((cAlias2)->JC7_NUMRA) + "." 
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
				cTexto += Alltrim( (cAlias2)->JC7_NUMRA  ) + ";" // RA
				cTexto += Alltrim( (cAlias1)->JAH_CODIGO ) + Alltrim( (cAlias1)->JBO_TURMA  ) + ";" // CODTURMA
				cTexto += Alltrim( (cAlias1)->JAR_ANOLET ) + Alltrim( (cAlias1)->JAR_PERIOD ) + ";" // CODPERLET <ANOPERIOD>
				cTexto += Alltrim( (cAlias1)->JAS_CODDIS ) + ";" // CODDISC 
				cTexto += Alltrim( str( val( (cAlias1)->JAR_PERLET ) ) ) + ";" // CODETAPA  <PERLET>
				cTexto += "N;"									  // TIPOETAPA <N> 
				cTexto += Alltrim( (cAlias1)->JAR_CRIAVA ) + ";" // CONCEITO
				If (cAlias1)->JAR_CRIAVA == "1" 				  
					cTexto += Alltrim( str((cAlias2)->JC7_MEDFIM) ) + ";" // NOTA <JC7_MEDFIM se conceito = Nota>
				ElseIf (cAlias1)->JAR_CRIAVA == "2" 
					cTexto += Alltrim( (cAlias2)->JC7_MEDCON ) + ";" // NOTA <JC7_MEDCON se conceito = Conceito>
				EndIf                                                                                            
				cTexto += ""									  // AULAS DADAS <BRANCO> 						
				U_AExpGrArq(cArqtxt, cTexto)
			EndIf                    
			
			(cAlias2)->( DBSkip() )	
		EndDo
		
	Else
		cTexto := dtoc(date()) + " - " + time() + " - #0# - Discplina sem aluno matriculado. Curso: " +Alltrim((cAlias1)->JAH_CODIGO) + " Período: " +Alltrim((cAlias1)->JBO_PERLET)
		cTexto += " Habilitação: " + (cAlias1)->JBO_HABILI +  " Disciplina: " + Alltrim((cAlias1)->JAS_CODDIS) + "."
		U_AExpGrArq(cArqLog, cTexto)
		lRet := .F.
	EndIf	                                          
	
	(cAlias2)->( DBCloseArea() )
	(cAlias1)->( DBSkip() )	
	
EndDo
(cAlias1)->( DBCloseArea() ) 
  
Return lRet