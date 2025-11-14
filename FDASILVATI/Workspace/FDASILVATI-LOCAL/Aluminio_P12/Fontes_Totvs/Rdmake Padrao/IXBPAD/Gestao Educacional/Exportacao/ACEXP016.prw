#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_ACEXP016ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao das tabelas entre Protheus x ClassisNetº±±
±±º          ³Elabora o arquivo txt da tabelas STURMA                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACEXP016(cEmp,cFil,cTipCur,cArq,cLog)
Private lError := .T.        //Variavel de retorno para controle de erros durante a migracao de dados.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o Arquivo STURMA  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXP_01   ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a o arquivo STURMA                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)
Local nI		:= 0
Local cQuery  	:= ""                                                                                         
Local cAux    	:= ""
Local lMSSQL 	:= "MSSQL"$Upper(TCGetDB())
Private lGrava  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT COUNT(*) TAMREGUA "
cQuery += " FROM " + retsqlname('JAH') + " JAH, " + retsqlname('JAS') + " JAS, " + retsqlname('JBO') + " JBO, " + retsqlname('JAF') + " JAF "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAS.JAS_FILIAL = '" + xFilial('JAS') + "'"
cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO "
cQuery += " 	AND JAH.JAH_CURSO = JAS.JAS_CODCUR "
cQuery += " 	AND JAH.JAH_CURSO = JBO.JBO_CODCUR " 
cQuery += " 	AND JAS.JAS_PERLET = JBO.JBO_PERLET " 
cQuery += " 	AND JAS.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
nTamRegua := TCQ->TAMREGUA
oReguaProc:NTOTAL := nTamRegua  //::Seta Tamanho
oReguaProc:Set(0) //::Inicia a regua em zero

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca os registros a serem gravados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT DISTINCT JAH.JAH_CODIGO, JAS.JAS_HABILI, JAH.JAH_TURNO, "
if lMSSQL
	cQuery += " MIN(JAR.JAR_ANOLET + JAR.JAR_PERIOD) ANOPER, "
else
	cQuery += " MIN(JAR.JAR_ANOLET || JAR.JAR_PERIOD) ANOPER, "	
endif
cQuery += " JBO.JBO_PERLET, JBO.JBO_TURMA, JBO.JBO_CODPRE, JBO.JBO_CODSAL, JAF.JAF_CCUSTO, JBO.JBO_LUGAR "
//cQuery += " JAH.R_E_C_N_O_ JAHREC, JAS.R_E_C_N_O_ JASREC, JBO.R_E_C_N_O_ JBOREC, JAF.R_E_C_N_O_ JAFREC " 
cQuery += " FROM " + retsqlname('JAH') + " JAH, " + retsqlname('JAS') + " JAS, " 
cQuery += retsqlname('JBO') + " JBO, " + retsqlname('JAF') + " JAF, " + retsqlname('JAR') + " JAR "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAS.JAS_FILIAL = '" + xFilial('JAS') + "'"
cQuery += " 	AND JBO.JBO_FILIAL = '" + xFilial('JBO') + "'"
cQuery += " 	AND JAF.JAF_FILIAL = '" + xFilial('JAF') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JAF.JAF_COD = JAH.JAH_CURSO " 
cQuery += " 	AND JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += " 	AND JAH.JAH_CODIGO = JAS.JAS_CODCUR "
cQuery += " 	AND JAH.JAH_CODIGO = JBO.JBO_CODCUR " 
cQuery += " 	AND JAS.JAS_PERLET = JBO.JBO_PERLET " 
cQuery += " 	AND JAS.JAS_HABILI = JBO.JBO_HABILI "
cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " 	AND JAS.JAS_PERLET = JAR.JAR_PERLET " 
cQuery += " 	AND JAS.JAS_HABILI = JAR.JAR_HABILI "
cQuery += " 	AND JAS.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBO.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAF.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' " 
cQuery += " GROUP BY   JAH.JAH_CODIGO, JAS.JAS_HABILI, JAH.JAH_TURNO, "
cQuery += " JBO.JBO_PERLET, JBO.JBO_TURMA, JBO.JBO_CODPRE, JBO.JBO_CODSAL, JAF.JAF_CCUSTO, JBO.JBO_LUGAR, "
cQuery += " JAH.R_E_C_N_O_ , JAS.R_E_C_N_O_ , JBO.R_E_C_N_O_ , JAF.R_E_C_N_O_ " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)

While TCQ->(!Eof())

	cAux := alltrim(str(val(cEmp))) + ";" 
	cAux += U_AExpLen(TCQ->JAH_CODIGO,10,'JAH_CODIGO',.T.,cLog,0) + ";" 				//CODCURSO
    if !Empty(TCQ->JAS_HABILI)
		cAux += U_AExpLen(TCQ->JAS_HABILI,10,'JAS_HABILI',.T.,cLog,0) + ";"			//CODHABILITACAO
	else
		cAux += U_AExpLen(TCQ->JAH_CODIGO,10,'JAH_CODIGO',.T.,cLog,0) + ";"			//CODHABILITACAO
	endif
	cAux += U_AExpLen(TCQ->JAH_CODIGO,10,'JAH_CODIGO',.T.,cLog,0) + ";" 				//CODGRADE
	cAux += U_AExpSX5('F5',TCQ->JAH_TURNO,15,'JAH_TURNO',.F.,cLog,0)  	+ ";" 		//TURNO
	cAux += alltrim(str(val(cFil))) + ";" 
	cAux += cTipCur + ";"
	cAux += TCQ->ANOPER + ";"
	cAux += U_AExpLen(alltrim(TCQ->JAH_CODIGO)+alltrim(TCQ->JBO_TURMA),20,'JAH_CODIGO+JBO_TURMA',.T.,cLog,0) + ";"
	cAux += ';'
	cAux += /*U_AExpLen(TCQ->JBO_CODPRE,5,'JBO_CODPRE',.F.,cLog,TCQ->JBOREC) + */";"
	cAux += /*U_AExpLen(TCQ->JBO_CODSAL,10,'JBO_CODSAL',.F.,cLog,TCQ->JBOREC) +*/ ";"
	cAux += U_AExpLen(TCQ->JAF_CCUSTO,25,'JBO_CCUSTO',.F.,cLog,0) + ";"
	cAux += ';'
	cAux += ';'
	cAux += U_AExpLen(TCQ->JBO_LUGAR,4,'JBO_LUGAR',.F.,cLog,0) + ";"
	cAux += ';'
	cAux += ';'
	cAux += ';'
	cAux += ';'
	cAux += ' '
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro no arquivo STURMA ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if lGrava
		U_AExpGrArq(cArq,cAux)
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Reinicia o controle de gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lGrava := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incrementa a regua de processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReguaProc:Set(nI++)
	cMMProcess := "STURMA - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
	oMMProcess:Refresh()
		                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pula para proximo registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCQ->(dbSkip())
EndDo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

Return