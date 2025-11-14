#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_ACEXP037ºAutor  ³Cesar A. Bianchi    º Data ³  17/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao das tabelas entre Protheus x ClassisNetº±±
±±º          ³Elabora o arquivo txt das tabela SBOLSAALUNO		          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACEXP037(cEmp,cFil,cTipCur,cArq,cLog)
Private lError := .T.        //Variavel de retorno para controle de erros durante a migracao de dados.                                   
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de execucao para tabelas "compartilhadas"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if empty(xFilial("JC5")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	Return "1" //Abandona a execucao
    endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera a tabela SBOLSAALUNO  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lError := AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXP_01   ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo SBOLSAALUNO		                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)     
Local nTamRegua     := 0
Local cQuery     	:= ""
Local cAux       	:= ""
Local nI	  		:= 0
Private lGrava      := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os registros a exportar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                
cQuery := " SELECT JAH.JAH_CODIGO, JAH.JAH_TURNO, JA2.JA2_NUMRA, JAR.JAR_ANOLET, JAR.JAR_PERIOD, JAR.JAR_HABILI, JC4.JC4_DESC, JC5.JC5_CURSO, 
cQuery += " JC5.JC5_DTVAL1, JC5.JC5_DTVAL2, JC5.JC5_PERBOL, JC5.JC5_VLRBOL, "
cQuery += " JAH.R_E_C_N_O_ JAHREC, JA2.R_E_C_N_O_ JA2REC, JAR.R_E_C_N_O_ JAREC, JC4.R_E_C_N_O_ JC4REC, JC5.R_E_C_N_O_ JC5REC FROM "
cQuery += retsqlname('JAH') + " JAH, " + retsqlname('JA2') + " JA2, " + retsqlname('JAR') + " JAR, " + retsqlname('JC4') + " JC4, " 
cQuery += retsqlname('JC5') + " JC5, " + retsqlname('JBE') + " JBE "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JC4.JC4_FILIAL = '" + xFilial('JC4') + "'"
cQuery += " 	AND JC5.JC5_FILIAL = '" + xFilial('JC5') + "'"
cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += " 	AND JA2.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += " 	AND JBE.JBE_CODCUR = JAH.JAH_CODIGO " 
cQuery += " 	AND JC5.JC5_NUMRA = JBE.JBE_NUMRA " 
cQuery += " 	AND JC5.JC5_TIPBOL = JC4.JC4_COD " 
cQuery += " 	AND JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JC4.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JC5.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)                                          
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCQ->(dbEval( { || nTamRegua++ } ) ) //Conta qtos. registros serao processados
oReguaProc:NTOTAL :=  nTamRegua 	//::Seta Tamanho
oReguaProc:Set(0) 					//::Inicia a regua em zero                        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os registros selecionados no arquivo TXT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCQ->(dbGoTop())
While TCQ->(!Eof())
	 
	cAux := alltrim(str(val(cEmp))) + ';'         				   			     		  //CODCOLIGADA    
	cAux += U_AExpLen(TCQ->JAH_CODIGO,11,"JAH_CODIGO",.F.,cLog,TCQ->JAHREC) + ";"  	  //CODHABILITACAO
	If !Empty(TCQ->JAR_HABILI)
		cAux += U_AExpLen(TCQ->JAR_HABILI,11,"JAR_HABILI",.F.,cLog,TCQ->JAHREC) + ";"   //CODHABILITACAO
	else
		cAux += U_AExpLen(TCQ->JAH_CODIGO,11,"JAH_CODIGO",.F.,cLog,TCQ->JAHREC) + ";"   //CODHABILITACAO
	endif cAux += U_AExpLen(TCQ->JAH_CODIGO,11,"JAH_CODIGO",.F.,cLog,TCQ->JAHREC) + ";" //CODGRADE
	cAux += U_AExpSX5('F5',TCQ->JAH_TURNO,15,'JAH_TURNO',.F.,cLog,TCQ->JAHREC) + ";"    //TURNO
    cAux += alltrim(str(val(cFil))) + ";"												  //CODFILIAL
    cAux += cTipCur + ";"
    cAux += U_AExpLen(TCQ->JA2_NUMRA,11,"JA2_NUMRA",.F.,cLog,TCQ->JA2REC) + ";"   	  //RA
 	cAux += TCQ->JAR_ANOLET+"/"+TCQ->JAR_PERIOD + ";"           				 		  //CODPERLET
    cAux += U_AExpLen(TCQ->JA2_NUMRA,11,"JA2_NUMRA",.F.,cLog,TCQ->JA2REC) + ";"   	  //CODCONTRATO
    cAux += U_AExpLen(TCQ->JC4_DESC,11,"JC4_DESC",.F.,cLog,TCQ->JC4REC) + ";"   	  	  //NOMEBOLSA
    cAux += U_AExpLen(TCQ->JC5_CURSO,11,"JC5_CURSO",.F.,cLog,TCQ->JC5REC) + ";"  	  	  //SERVICO
    cAux += U_AExpData(TCQ->JC5_DTVAL1,'JC5_DTVAL1',.F.,cLog,TCQ->JC5REC) + ";"  		  //DTINICIO
    cAux += U_AExpData(TCQ->JC5_DTVAL2,'JC5_DTVAL2',.F.,cLog,TCQ->JC5REC) + ";"  		  //DTFIM
	if TCQ->JC5_PERBOL > 0
	    cAux += U_AExpLen(TCQ->JC5_PERBOL,11,"JC5_PERBOL",.F.,cLog,TCQ->JC5REC) + ";"   //DESCONTO
	    cAux += "P;"                                                                      //TIPDESC
    else
	    cAux += U_AExpLen(TCQ->JC5_VLRBOL,11,"JC5_VLRBOL",.F.,cLog,TCQ->JC5REC) + ";"   //DESCONTO
	    cAux += "V;"                                                                      //TIPDESC
    endif
    cAux += ";"   																		  //OBS	
   	cAux += ";"                                                                           //PARCELAINICIAL
   	cAux += ";"                                                                           //PARCELAFINAL
    cAux += ""                                                                            //CODUSUARIO
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro no arquivo SBOLSAALUNO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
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
	cMMProcess := "SBOLSAALUNO - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
	oMMProcess:Refresh()
	                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Proximo registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCQ->(dbSkip())
EndDo                                         

iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
Return