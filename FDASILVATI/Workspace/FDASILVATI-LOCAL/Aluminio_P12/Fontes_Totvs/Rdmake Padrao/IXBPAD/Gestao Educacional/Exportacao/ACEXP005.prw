/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP005 ºAutor  ³Alberto Deviciente  º Data ³ 11/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SPLETIVO.TXT                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP005( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP005( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0

dbSelectArea("JAH")
dbSelectArea("JAR")

//Filtra os registros da tabela JAR
cQuery := "SELECT DISTINCT JAR1.JAR_ANOLET ANOLET, "
cQuery += "                JAR1.JAR_PERIOD PERIOD, "
cQuery += "                (SELECT MAX(JAR2.R_E_C_N_O_) "
cQuery += "                  FROM "+RetSQLName("JAR")+" JAR2"
cQuery += "                 WHERE JAR2.JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "                   AND JAR2.JAR_ANOLET = JAR1.JAR_ANOLET"
cQuery += "                   AND JAR2.JAR_PERIOD = JAR1.JAR_PERIOD"
cQuery += "                   AND JAR2.D_E_L_E_T_ = ' ') MAXREC"
cQuery += "  FROM  "+RetSQLName("JAR")+" JAR1"
cQuery += " WHERE JAR1.JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "   AND JAR1.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP005_1", .F., .F.)

EXP005_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP005_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP005_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SPLETIVO - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()

	JAR->( dbGoTo(EXP005_1->MAXREC) )
	
	JAH->( dbSetOrder(1) ) //JAH_FILIAL+JAH_CODIGO
	if JAH->( dbSeek(xFilial("JAH")+JAR->JAR_CODCUR) )
		
		cQuery := "SELECT JAW_CARGA "
		cQuery += "  FROM "+RetSQLName("JAW")+" JAW, "+RetSQLName("JAH")+" JAH"
		cQuery += " WHERE JAW_FILIAL = '"+xFilial("JAW")+"'"
		cQuery += "   AND JAH_FILIAL = '"+xFilial("JAH")+"'"
		cQuery += "   AND JAW_CURSO = '"+JAH->JAH_CURSO+"'"
		cQuery += "   AND JAW_VERSAO = '"+JAH->JAH_VERSAO+"'"
		cQuery += "   AND JAH_CODIGO = '"+JAR->JAR_CODCUR+"'"
		cQuery += "   AND JAW_PERLET = '"+JAR->JAR_PERLET+"'"
		cQuery += "   AND JAW_HABILI = '"+JAR->JAR_HABILI+"'"
		cQuery += "   AND JAW.D_E_L_E_T_ = ' '"
		cQuery += "   AND JAH.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP005_2", .F., .F.)	
		
		if EXP005_2->( !EoF() )
			cTexto := cEmp+";" 									//CODCOLIGADA
			cTexto += alltrim(str(val(cFil)))+";" 				//CODFILIAL
			cTexto += cTipCur+";" 								//CODTIPOCURSO
			cTexto += alltrim(EXP005_1->(ANOLET+PERIOD))+";" 	//CODPERLET
			cTexto += "PERÍODO "+alltrim(EXP005_1->ANOLET)+"/"+alltrim(EXP005_1->PERIOD)+";" //DESCRICAO (PERIODO XXXX/XX)
			cTexto += ";" 										//DIASLETIVOS <EM BRANCO>
			cTexto += alltrim(str(EXP005_2->JAW_CARGA))+";" 	//CARGAHORARIA
			cTexto += ";" 										//OBS <EM BRANCO>
			//Caso ano do período letivo nao seja anterior ao atual da database, devera ser preenchido com [N] 
			//senao devera ser preenchido com [S] (S=SIM; N=NAO)
			cTexto += if(EXP005_1->ANOLET < alltrim(str(year(dDataBase))),"S","N")+";" //ENCERRADO
			cTexto += ";" 										//DTINICIO <EM BRANCO>
			cTexto += ";" 										//DTPREVISTA <EM BRANCO>
			cTexto += ";" 										//DTFIM <EM BRANCO>
			cTexto += ";" 										//CALENDARIO <EM BRANCO>
			cTexto += "" 										//CODPERLETANT <EM BRANCO>
			
			//Grava o arquivo TXT
			U_AExpGrArq(cArqTXT, cTexto)
		else
			//Nao encontrou o registro relacionado. Gera LOG de erro
			//Grava o arquivo de LOG
			U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - Nao foi encontrada a carga horária (JAW_CARGA) na tabela JAW para o Curso Padrao: "+JAH->JAH_CURSO+", Versão: "+JAH->JAH_VERSAO+", Per. Let.: "+JAR->JAR_PERLET+", Habili: "+JAR->JAR_HABILI)
			lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
		endif
		
		EXP005_2->( dbCloseArea() )
		
	else
		//Se nao encontrou o curso na tabela JAH, gera o LOG de erro
		//Grava o arquivo de LOG
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - Nao foi encontrado o Curso Vigente "+JAR->JAR_CODCUR+" na tabela JAH")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	EXP005_1->( dbSkip() )
end

EXP005_1->( dbCloseArea() )

Return lRet