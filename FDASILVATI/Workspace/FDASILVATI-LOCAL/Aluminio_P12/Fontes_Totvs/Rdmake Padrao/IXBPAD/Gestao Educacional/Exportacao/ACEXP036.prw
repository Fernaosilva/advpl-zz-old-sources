#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_ACEXP036ºAutor  ³Cesar A. Bianchi    º Data ³  17/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao das tabelas entre Protheus x ClassisNetº±±
±±º          ³Elabora o arquivo txt das tabela SPARCELA			          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACEXP036(cEmp,cFil,cTipCur,cArq,cLog)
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
If TcCanOpen(retsqlname('JIF'))  .and. empty(xFilial("JIF")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	Return "1" //Abandona a execucao
    endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera a tabela SPARCELA  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lError := AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXP_01   ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo SPARCELA		                              º±±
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe Mensagem na regua de processamento "Preparando Registros"³
//³Esta mensagem foi inserida pois a execução da query abaixo pode³
//³consumir demasiado tempo, uma vez que podem haver mais de 50000³
//³registros em uma unica base.									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMMProcess := "SPARCELA - Preparando registros a exportar ... "
oMMProcess:Refresh()
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os registros a importar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT DISTINCT JAH.JAH_CODIGO CODCUR, JAR.JAR_HABILI HABILI, JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD, SX5.X5_DESCRI TURNO, " 
cQuery += " JA2.JA2_NUMRA NUMRA, JB5.JB5_PARCEL PARCEL, JCC.JCC_DATA DATA, JB5.JB5_VALOR VALOR, JB5.JB5_CODFIN TIPSER, '1' TIPO FROM "
cQuery += retsqlname('JAH') + " JAH, " + retsqlname('JAR') + " JAR, " + retsqlname('JA2') + " JA2, " 
cQuery += retsqlname('JB5') + " JB5, " + retsqlname('JCC') + " JCC, " + retsqlname('JBE') + " JBE, " + retsqlname('SX5') + " SX5 "
cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += "		AND JA2.JA2_FILIAL = '" + xFilial('JA2') + "'"
cQuery += " 	AND JB5.JB5_FILIAL = '" + xFilial('JB5') + "'"
cQuery += " 	AND JCC.JCC_FILIAL = '" + xFilial('JCC') + "'"
cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += "		AND SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
cQuery += " 	AND JAH.JAH_TPPARC = '1' "
cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR " 
cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JBE.JBE_PERLET "
cQuery += " 	AND JBE.JBE_NUMRA = JA2.JA2_NUMRA "
cQuery += " 	AND JAR.JAR_CODCUR = JB5.JB5_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JB5.JB5_PERLET "
cQuery += "		AND SX5.X5_TABELA = 'F5' "
cQuery += " 	AND SX5.X5_CHAVE = JAH.JAH_TURNO "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JA2.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JB5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JCC.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
If TcCanOpen(retsqlname('JIF'))
	cQuery += " UNION ALL SELECT DISTINCT JAH.JAH_CODIGO CODCUR, JAR.JAR_HABILI HABILI, JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD, SX5.X5_DESCRI TURNO, "
	cQuery += " JBE.JBE_NUMRA NUMRA, JIF.JIF_PARCEL PARCEL, JIF.JIF_VENCTO DATA, JIF.JIF_VALOR VALOR, JIF.JIF_CODSER TIPSER, '2' TIPO FROM "
	cQuery += retsqlname('JAH') + " JAH, " + retsqlname('JAR') + " JAR, " + retsqlname('SX5') + " SX5, "
	cQuery += retsqlname('JIE') + " JIE, " + retsqlname('JIF') + " JIF, " + retsqlname('JBE') + " JBE " 
	cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
	cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
	cQuery += " 	AND JIE.JIE_FILIAL = '" + xFilial('JIE') + "'"
	cQuery += " 	AND JIF.JIF_FILIAL = '" + xFilial('JIF') + "'"
	cQuery += " 	AND JBE.JBE_FILIAL = '" + xFilial('JBE') + "'" 
	cQuery += "		AND SX5.X5_FILIAL = '"  + xFilial('SX5') + "'"
	cQuery += " 	AND JAH.JAH_TPPARC = '2' "
	cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR "
	cQuery += " 	AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
	cQuery += " 	AND JAR.JAR_PERLET = JBE.JBE_PERLET "
	cQuery += " 	AND JBE.JBE_NUMRA = JIE.JIE_NUMRA "
	cQuery += " 	AND JIE.JIE_CODPLA = JIF.JIF_CODPLA "
	cQuery += " 	AND JIF.JIF_VALOR > 0 "
	cQuery += " 	AND SX5.X5_TABELA = 'F5' "
	cQuery += " 	AND SX5.X5_CHAVE = JAH.JAH_TURNO "
	cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JIE.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JIF.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JBE.D_E_L_E_T_ = ' ' "
endif 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
TCQ->(dbEval( { || nTamRegua++ } ) ) //Conta qtos. registros serao processados
oReguaProc:NTOTAL :=  nTamRegua       //::Seta Tamanho
oReguaProc:Set(0) 					  //::Inicia a regua em zero                        
TCQ->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os registros selecionados no arquivo TXT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While TCQ->(!Eof())
		
	cAux := alltrim(str(val(cEmp))) + ';'         				   			     		 //CODCOLIGADA    
	cAux += U_AExpLen(TCQ->CODCUR,11,"CODCUR",.F.,cLog,0) + ";"    		 			 //CODCURSO
	IF !Empty(TCQ->HABILI)
		cAux += U_AExpLen(TCQ->HABILI,11,"HABILI",.F.,cLog,0) + ";"  	  				 //CODHABILITACAO
	else
		cAux += U_AExpLen(TCQ->CODCUR,11,"CODCUR",.F.,cLog,0) + ";"  	 				 //CODHABILITACAO
	endif                                                                               	
	cAux += U_AExpLen(TCQ->CODCUR,11,"CODCUR",.F.,cLog,0) + ";"  	 	 				 //CODHABILITACAO
	cAux += substr(TCQ->TURNO,1,15) + ";"   											 //TURNO
	cAux += alltrim(str(val(cFil)))									 				 //CODFILIAL
	cAux += cTipCur + ";"
	cAux += U_AExpLen(TCQ->NUMRA,11,"NUMRA",.F.,cLog,0) + ";"  		 	 			 //RA
	cAux += TCQ->ANOLET+"/"+TCQ->PERIOD + ";"           				 		 		 //CODPERLET
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratativa para gravacao do CodPlanoPgto.                                                    ³
	//³Nao inserir via 'join' na query de selecao pois o resultado pode ser quadriplicado. SIGA3286³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    if TCQ->TIPO == '1'
    	cAux += Posicione('JCB',2,xFilial('JCB')+TCQ->TIPSER,'JCB_DESC') + ";"  		 //CODPLANOPGTO
	else
	    cAux += Posicione('JI7',1,xFilial('JI7')+TCQ->TIPSER,'JI7_DESSER' ) + ";" 		 //CODPLANOPGTO
	endif	
	cAux += U_AExpLen(TCQ->NUMRA,11,"NUMRA",.F.,cLog,0) + ";"  			  			 //CODCONTRATO
	cAux += U_AExpLen(TCQ->PARCEL,11,"PARCEL",.F.,cLog,0) + ";"  	 	  				 //CODCONTRATO
	cAux += "1;"																		 //COTAPARCELA
   	cAux += U_AExpLen(TCQ->VALOR,11,"VALOR",.F.,cLog,0) + ";"  	   					 //VALOR
	cAux += U_AExpData(TCQ->DATA,"DATA",.F.,cLog,0) + ";"  				 			 //DTVENCTIMENTO
    cAux += "0;"																		 //DESCONTO
	cAux += "V;"																		 //TIPODESCONTO
	cAux += "P;"																		 //TIPOPARCELA	
	cAux += "N;"																		 //VALORAUTOMATICO
	cAux += ";"																			 //DTCOMPETENCIA
	cAux += alltrim(str(val(cEmp))) + ';'         				   			     		 //CODCOLCFO
    cAux += ";"                                                                          //CODCFO
																				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro no arquivo SPARCELA  ³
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
	cMMProcess := "SPARCELA - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
	oMMProcess:Refresh()
	                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Proximo registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCQ->(dbSkip())
EndDo                                         

TCQ->(dbCloseArea())

Return