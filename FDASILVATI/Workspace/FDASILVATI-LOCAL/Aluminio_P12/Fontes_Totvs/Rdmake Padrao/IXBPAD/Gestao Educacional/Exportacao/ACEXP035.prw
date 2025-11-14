#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_ACEXP035ºAutor  ³Cesar A. Bianchi    º Data ³  17/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao das tabelas entre Protheus x ClassisNetº±±
±±º          ³Elabora o arquivo txt das tabela SCONTRATO		          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACEXP035(cEmp,cFil,cTipCur,cArq,cLog)
Private lError := .T.        //Variavel de retorno para controle de erros durante a migracao de dados.
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Controle de execucao para tabelas "compartilhadas"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if empty(xFilial("JB5")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	Return "1" //Abandona a execucao
    endif
endif 
if TcCanOpen(retsqlname('JIE')) .and. empty(xFilial("JIE")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	Return "1" //Abandona a execucao
    endif
endif 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera a tabela SCONTRATO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lError := AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXP_01   ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo SCONTRATO		                              º±±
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Conta os Regs. do Calendario Financeiro
cQuery := " SELECT DISTINCT JAH.JAH_CODIGO CODCUR, JA2.JA2_NUMRA NUMRA, JAR.JAR_ANOLET ANOLET, " 
cQuery += " JAR.JAR_PERIOD PERIOD, JAR.JAR_HABILI HABILI, SX5.X5_DESCRI TURNO, JB5.JB5_CODCUR PLANO FROM "
cQuery += retsqlname('JAH') + " JAH, " + retsqlname('JAR') + " JAR, " + retsqlname("JBE") + " JBE, "
cQuery += retsqlname('JA2') + " JA2, " + retsqlname('JBD') + " JBD, " + retsqlname("JB5") + " JB5, " + retsqlname('SX5') + " SX5 "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JBD.JBD_FILIAL = '" + xFilial('JBD') + "'"
cQuery += " 	AND JB5.JB5_FILIAL = '" + xFilial('JB5') + "'"
cQuery += " 	AND SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
cQuery += " 	AND JAH.JAH_TPPARC = '1' "
cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR " 
cQuery += " 	AND JAR.JAR_CODCUR = JB5.JB5_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JB5.JB5_PERLET "
cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " 	AND JBE.JBE_NUMRA = JA2.JA2_NUMRA "
cQuery += "		AND SX5.X5_TABELA = 'F5' "
cQuery += " 	AND SX5.X5_CHAVE = JAH.JAH_TURNO "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBD.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JB5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
//Conta os Regs. da Forma de Pagamento
if TcCanOpen(retsqlname('JIE'))
	cQuery += " UNION ALL SELECT DISTINCT JAH.JAH_CODIGO CODCUR, JA2.JA2_NUMRA NUMRA, JAR.JAR_ANOLET ANOLET, " 
	cQuery += " JAR.JAR_PERIOD PERIOD, JAR.JAR_HABILI HABILI, SX5.X5_DESCRI TURNO, JIE.JIE_CODPLA PLANO FROM "
	cQuery += retsqlname('JAH') + " JAH, " + retsqlname('JAR') + " JAR, " + retsqlname("JBE") + " JBE, "
	cQuery += retsqlname('JA2') + " JA2, " + retsqlname('JBD') + " JBD, " + retsqlname("JIE") + " JIE, " + retsqlname('SX5') + " SX5 "
	cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
	cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
	cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
	cQuery += " 	AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
	cQuery += " 	AND JBD.JBD_FILIAL = '" + xFilial('JBD') + "'"
	cQuery += " 	AND JIE.JIE_FILIAL = '" + xFilial('JIE') + "'"
	cQuery += " 	AND SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
	cQuery += " 	AND JAH.JAH_TPPARC = '2' "
	cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR " 
	cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
	cQuery += " 	AND JAR.JAR_PERLET = JBE.JBE_PERLET "
	cQuery += " 	AND JBE.JBE_NUMRA = JA2.JA2_NUMRA "
	cQuery += " 	AND JIE.JIE_NUMRA = JBE.JBE_NUMRA "
	cQuery += "		AND SX5.X5_TABELA = 'F5' "
	cQuery += " 	AND SX5.X5_CHAVE = JAH.JAH_TURNO "
	cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JBD.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JIE.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
endif
cQuery := ChangeQuery(cQuery)                                          
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
TCQ->(dbEval( { || nTamRegua++ } ) ) //Conta qtos. registros serao processados
oReguaProc:NTOTAL :=  nTamRegua 	//::Seta Tamanho
oReguaProc:Set(0) 					//::Inicia a regua em zero                        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os registros selecionados no arquivo TXT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCQ->(dbGoTop())
While TCQ->(!Eof())
	
	cAux := alltrim(str(val(cEmp))) + ';'         				   			     		//CODCOLIGADA    
	cAux += U_AExpLen(TCQ->CODCUR,11,"CODCUR",.F.,cLog,0) + ";"    	 				//CODCURSO
	IF !Empty(TCQ->HABILI)
		cAux += U_AExpLen(TCQ->HABILI,11,"HABILI",.F.,cLog,0) + ";"  					//CODHABILITACAO
	else
		cAux += U_AExpLen(TCQ->CODCUR,11,"JAH_CODCUR",.F.,cLog,0) + ";"  				//CODHABILITACAO
	endif                                                                               	
	cAux += U_AExpLen(TCQ->CODCUR,11,"CODCUR",.F.,cLog,0) + ";"  	 			 		//CODHABILITACAO
	cAux += substr(TCQ->TURNO,1,15) + ";"   											//TURNO
	cAux += alltrim(str(val(cFil)))									 				//CODFILIAL
	cAux += cTipCur + ";"
	cAux += U_AExpLen(TCQ->NUMRA,11,"NUMRA",.F.,cLog,0) + ";"  		 				//RA
	cAux += TCQ->ANOLET+"/"+TCQ->PERIOD + ";"           				 				//CODPERLET
	cAux += U_AExpLen(TCQ->NUMRA,11,"NUMRA",.F.,cLog,0) + ";"  		 				//CODCONTRATO
	cAux += U_AExpLen(TCQ->PLANO,11,"PLANO",.F.,cLog,0) + ";"  	 					//CODPLANOPGTO
	cAux += U_AExpData(dtoS(dDataBase),'dDataBase',.F.,cLog,0) + ";"  				    //DTCONTRATO
	cAux += U_AExpData(dtos(dDataBase),'dDataBase',.F.,cLog,0) + ";"  				    //DTASSINATURA
	cAux += ";"																			//DIAFIXO	
	cAux += ";"																			//DIAVENCIMENTO
	cAux += "P;"																		//TIPOCONTRATO	
	cAux += "S;"																		//TIPOBOLSA	
	cAux += ";"																			//CODCCUSTO
	cAux += "N;"																		//ASSINADO	
	cAux += "S;"																		//STATUS	
	cAux += ""																			//DTCANCELAMENTO
																				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro no arquivo SCONTRATO ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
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
	cMMProcess := "SHABMODELOPAGTO - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
	oMMProcess:Refresh()
	                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Proximo registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCQ->(dbSkip())
EndDo                                         

TCQ->(dbCloseArea())
Return