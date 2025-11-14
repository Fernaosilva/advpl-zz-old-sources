#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³U_ACEXP033ºAutor  ³Cesar A. Bianchi    º Data ³  17/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de importacao das tabelas entre Protheus x ClassisNetº±±
±±º          ³Elabora o arquivo txt das tabela SPARCPLANO                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ACEXP033(cEmp,cFil,cTipCur,cArq,cLog)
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
if TcCanOpen(retsqlname('JIG')) .and. empty(xFilial("JIG")) 
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArq) .or. File(cLog)
    	Return "1" //Abandona a execucao
    endif
endif                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera a tabela SPARCPLANO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lError := AEXP_01(cEmp,cFil,cTipCur,cArq,cLog)

Return lError

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXP_01   ºAutor  ³Cesar A. Bianchi    º Data ³  12/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo SPARCPLANO                                   º±±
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
Local lMSSQL 		:= "MSSQL"$Upper(TCGetDB())
Private lGrava      := .T.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a regua de processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT JB5.JB5_CODCUR CODCUR, JB5.JB5_PARCEL PARCEL, JB5.JB5_VALOR VALOR, JAR.JAR_ANOLET ANOLET, "
cQuery += " JAR.JAR_PERIOD PERIOD, JCC.JCC_DATA DATAV"
cQuery += " FROM " + retsqlname('JB5') + " JB5, " + retsqlname('JAR') + " JAR, " + retsqlname('JCC') + " JCC, " + retsqlname('JAH') + " JAH "
cQuery += " WHERE JB5.JB5_FILIAL = '" + xFilial('JB5') + "'"
cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
cQuery += " 	AND JCC.JCC_FILIAL = '" + xFilial('JCC') + "'"
cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " 	AND JAH.JAH_TPPARC = '1' "
cQuery += " 	AND JAR.JAR_CODCUR = JB5.JB5_CODCUR "
cQuery += " 	AND JAR.JAR_PERLET = JB5.JB5_PERLET "
cQuery += " 	AND JB5.JB5_CODFIN = JCC.JCC_CODFIN "
cQuery += " 	AND JAR.JAR_ANOLET = JCC.JCC_ANOLET "
cQuery += " 	AND JAR.JAR_PERLET = JCC.JCC_PERLET "
cQuery += " 	AND JB5.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JCC.D_E_L_E_T_ = ' ' "
cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
if TcCanOpen(retsqlname('JIG'))
	cQuery += " UNION ALL SELECT DISTINCT JIG.JIG_CODCUR CODCUR , JF7.JF7_PARCEL PARCEL, ((JF7.JF7_PERPAR * JF6.JF6_VALTOT) / 100) VALOR, "
	cQuery += " JAR.JAR_ANOLET ANOLET,  JAR.JAR_PERIOD PERIOD, "
	if lMSSQL
		cQuery += " '2009' + SUBSTRING(JF7_PARCEL,2,2) + CONVERT(VARCHAR,JF7_DIACOB) DATAV FROM "	
	else
		cQuery += " '2009' || SUBSTR(JF7_PARCEL,2,2) || CAST(JF7_DIACOB AS VARCHAR(2)) DATAV FROM "
	endif
	cQuery += retsqlname('JF6') + " JF6, " + retsqlname('JF7') + " JF7, " + retsqlname('JIG') + " JIG, "  
	cQuery += retsqlname('JAH') + " JAH, " + retsqlname('JAR') + " JAR " 
	cQuery += " WHERE JF6.JF6_FILIAL = '" + xFilial('JF6') + "'"
	cQuery += " 	AND JF7.JF7_FILIAL = '" + xFilial('JF7') + "'"
	cQuery += " 	AND JIG.JIG_FILIAL = '" + xFilial('JIG') + "'"
	cQuery += " 	AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "'"
	cQuery += " 	AND JAR.JAR_FILIAL = '" + xFilial('JAR') + "'"
	cQuery += " 	AND JAH.JAH_TPPARC = '2' "
	cQuery += " 	AND JAH.JAH_CODIGO = JAR.JAR_CODCUR "
	cQuery += " 	AND JIG.JIG_CODCUR = JAR.JAR_CODCUR "
	cQuery += " 	AND JIG.JIG_PERLET = JAR.JAR_PERLET "
	cQuery += " 	AND JF6.JF6_CODFOR = JF7.JF7_CODFOR "
	cQuery += " 	AND JF6.JF6_VALTOT > 0 "
	cQuery += " 	AND JF7.JF7_CODFOR = JIG.JIG_CODFOR "
	cQuery += "     AND JF7.JF7_PERPAR > 0 "
	cQuery += " 	AND JF6.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JF7.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JIG.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAH.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND JAR.D_E_L_E_T_ = ' ' "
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
	
	cAux := alltrim(str(val(cEmp))) + ';'  										//CODCOLIGADA
	cAux += "PERÍODO "+alltrim(TCQ->ANOLET)+"/"+alltrim(TCQ->PERIOD)+";" 			//PERIODOLETIVO
	cAux += cTipCur + ";"                                                          	//TIPOCURSO
	cAux += U_AExpData(TCQ->CODCUR,"CODCUR",.F.,cLog,0) + ";"  		  			//CODPLANOPGTO
	cAux += U_AExpData(TCQ->PARCEL,"PARCEL",.F.,cLog,0) + ";"  		  			//PARCELA
	cAux += "1;"																	//COTA
	cAux += "MENSALIDADE"															//NOMESERVICO		
	cAux += alltrim(str(TCQ->VALOR)) + ";"	  		  					 			//VALOR
	cAux += U_AExpData(TCQ->DATAV,"DATAV",.F.,cLog,0) + ";"				   			//DTVENCIMENTO
	cAux += ";"																		//DESCONTO	
    cAux += ";"																		//TIPODESC
    cAux += "N;"																	//VALORAUTOMATICO
    cAux += ";"																		//DTCOMPETENCIA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o registro no arquivo SPESSOA³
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
	cMMProcess := "SPARCPLANO - Exportando registro "+alltrim(str(nI))+" de "+alltrim(str(nTamRegua))
	oMMProcess:Refresh()
		                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pula para proximo registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCQ->(dbSkip())
EndDo

Return