/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP031 ºAutor  ³Alberto Deviciente  º Data ³ 12/Dez/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SSERVICO.TXT            		          	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP031( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP031( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cQuery 	:= ""
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local lExecJCB 	:= .T.
Local lExecJI7 	:= .T.

dbSelectArea("JCB")

if empty(xFilial("JCB")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArqTXT) .or. File(cArqLOG)
		lExecJCB := .F. //Nao executa a exportacao de dados para a tabela JCB
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1a. Parte - Busca registros na tabela JCB (Calendario Financeiro)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExecJCB
	cQuery := "SELECT JCB_DESC DESCSERV"
	cQuery += "  FROM "+RetSQLName("JCB")
	cQuery += " WHERE JCB_FILIAL = '"+xFilial("JCB")+"' "
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP031_1", .F., .F.)
	
	EXP031_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
	EXP031_1->( dbGoTop() )
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³2a. Parte - Busca registros na tabela JI7 (Servicos - Referente a implementacao de Formas de Pagamento)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if TCCanOpen(RetSqlName("JI7")) //(Servicos) - Referente a implementacao de Formas de Pagamento)
	dbSelectArea("JI7")
	if empty(xFilial("JI7")) //Verifica se a tabela estah em modo compartilhado
		//Verifica se o arquivo TXT ou arquivo de LOG ja existe
		if File(cArqTXT) .or. File(cArqLOG)
			lExecJI7 := .F. //Nao executa a exportacao de dados para a tabela JI7
		endif
	endif
    
	if lExecJI7
		cQuery := "SELECT JI7_DESSER DESCSERV"
		cQuery += "  FROM "+RetSQLName("JI7")
		cQuery += " WHERE JI7_FILIAL = '"+xFilial("JI7")+"' "
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP031_2", .F., .F.)
		
		EXP031_2->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
		EXP031_2->( dbGoTop() )
	endif
endif

if !lExecJCB .and. !lExecJI7
	Return "1" //Abandona a execucao
endif

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))
cFil := alltrim(str(val(cFil)))

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³1o. Laco - Exporta registros da tabela JCB (Calendario Financeiro)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExecJCB
	while EXP031_1->( !EoF() )
		nContador++
		oReguaProc:Set(nContador)
		cMMProcess := "SSERVICO - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
		oMMProcess:Refresh()
				
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";"										//CODCOLIGADA
		cTexto += alltrim(SubStr(EXP031_1->DESCSERV,1,60))+";"	//NOME
		cTexto += "0;"											//VALOR
		cTexto += cTipCur+";"									//CODTIPOCURSO
		cTexto += ";"											//CODCOLCXA <EM BRANCO>
		cTexto += ""											//CODCXA <EM BRANCO>
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
		EXP031_1->( dbSkip() )
	end
	
	EXP031_1->( dbCloseArea() )
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³2o. Laco - Exporta registros da tabela JI7 (Servicos - Referente a implementacao de Formas de Pagamento)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExecJCB .and. TCCanOpen(RetSqlName("JI7")) //(Servicos) - Referente a implementacao de Formas de Pagamento)
	while EXP031_2->( !EoF() )
		nContador++
		oReguaProc:Set(nContador)
		cMMProcess := "SSERVICO - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
		oMMProcess:Refresh()
				
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";"										//CODCOLIGADA
		cTexto += alltrim(SubStr(EXP031_2->DESCSERV,1,60))+";"	//NOME
		cTexto += "0;"											//VALOR
		cTexto += cTipCur+";"									//CODTIPOCURSO
		cTexto += ";"											//CODCOLCXA <EM BRANCO>
		cTexto += ""											//CODCXA <EM BRANCO>
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
		EXP031_2->( dbSkip() )
	end
	
	EXP031_2->( dbCloseArea() )
endif

Return lRet