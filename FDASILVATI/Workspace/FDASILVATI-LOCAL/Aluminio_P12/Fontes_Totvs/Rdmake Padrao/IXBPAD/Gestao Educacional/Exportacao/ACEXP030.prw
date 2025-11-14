/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP030 ºAutor  ³Alberto Deviciente  º Data ³ 10/Dez/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SHISTDISCFACEXT.TXT                      	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP030( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP030( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cQuery 	:= ""
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local cDescTurno:= ""
Local cCodPerLet:= ""

dbSelectArea("JCO")
dbSelectArea("JAH")
dbSelectArea("JAR")
dbSelectArea("JBE")

//Busca os Alunos na JBE
cQuery := "SELECT DISTINCT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI"
cQuery += "  FROM "+RetSQLName("JBE")
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP030_1", .F., .F.)

EXP030_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP030_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))
cFil := alltrim(str(val(cFil)))

JAH->( dbSetOrder(1) ) //JAH_FILIAL, JAH_CODIGO
JAR->( dbSetOrder(1) ) //JAR_FILIAL, JAR_CODCUR, JAR_PERLET, JAR_HABILI

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP030_1->( !EoF() )
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SHISTDISCFACEXT - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	cDescTurno := ""
	
	//Posiciona na JAH para buscar o Turno e a Descricao do Turno do Curso
	if JAH->( dbSeek(xFilial("JAH")+EXP030_1->JBE_CODCUR) )
		if empty(JAH->JAH_TURNO) //Verifica se o campo JAH_TURNO esta em branco
			//Grava o arquivo de LOG
			U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - O campo JAH_TURNO do Curso Vigente: ("+JAH->JAH_CODIGO+") deve ser preenchido.")
			lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
		else
			cDescTurno := alltrim(SubStr(Posicione("SX5",1,xFilial("SX5")+"F5"+JAH->JAH_TURNO,"X5_DESCRI"),1,15))
			if empty(cDescTurno)
				//Grava o arquivo de LOG
				U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - Nao foi encontrado o Turno [JAH_TURNO]: ("+JAH->JAH_TURNO+") na tabela 'F5' do 'SX5', referente ao Curso Vigente: ("+JAH->JAH_CODIGO+")")
				lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
			endif
		endif
	else //O curso nao foi encontrado
		//Grava o arquivo de LOG
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - O Curso Vigente: ("+EXP030_1->JBE_CODCUR+") não foi encontrado na tabela "+RetSQLName("JAH")+".")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	//Posiciona na JAR para compor o Codigo do Periodo Letivo
	JAR->( dbSeek(xFilial("JAR")+EXP030_1->JBE_CODCUR+EXP030_1->JBE_PERLET+EXP030_1->JBE_HABILI) )
	cCodPerLet := alltrim(JAR->(JAR_ANOLET+JAR_PERIOD))
	
	//Busca na JCO as disciplinas Dispensadas do aluno para o CodCur+PerLet+Habili+Turma em questao	
	cQuery := "SELECT DISTINCT JCO_DISCIP"
	cQuery += "  FROM "+RetSQLName("JCO")
	cQuery += " WHERE JCO_FILIAL = '"+xFilial("JCO")+"'"
	cQuery += "   AND JCO_NUMRA  = '"+EXP030_1->JBE_NUMRA+"'"
	cQuery += "   AND JCO_CODCUR = '"+EXP030_1->JBE_CODCUR+"'"
	cQuery += "   AND JCO_PERLET = '"+EXP030_1->JBE_PERLET+"'"
	cQuery += "   AND JCO_HABILI = '"+EXP030_1->JBE_HABILI+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP030_2", .F., .F.)
	
	while EXP030_2->( !EoF() )
		
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";"																				//CODCOLIGADA
		cTexto += alltrim(EXP030_1->JBE_CODCUR)+";"														//CODCURSO
		cTexto += alltrim(if(empty(EXP030_1->JBE_HABILI),EXP030_1->JBE_CODCUR,EXP030_1->JBE_HABILI))+";"//CODHABILITACAO
		cTexto += alltrim(EXP030_1->JBE_CODCUR)+";"														//CODGRADE
		cTexto += cDescTurno+";"																		//TURNO
		cTexto += cFil+";"																				//CODFILIAL
		cTexto += cTipCur+";"																			//CODTIPOCURSO
		cTexto += cCodPerLet+";"																		//CODPERLET
		cTexto += alltrim(EXP030_1->JBE_NUMRA)+";"														//RA
		cTexto += alltrim(EXP030_2->JCO_DISCIP)+";"														//CODDISC
		cTexto += "Dispensado;"																			//STATUS
		cTexto += ";"																					//ANOSEMESTREEXT <EM BRANCO>
		cTexto += ";"																					//CODDISCEXT <EM BRANCO>
		cTexto += ";"																					//NOMEDISC <EM BRANCO>
		cTexto += ";"																					//CARGAHORARIA <EM BRANCO>
		cTexto += ";"																					//NOTA <EM BRANCO>
		cTexto += ";"																					//FALTAS <EM BRANCO>
		cTexto += ";"																					//CONCEITO <EM BRANCO>
		cTexto += ""																					//NUMCREDITOS <EM BRANCO>
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
		EXP030_2->( dbSkip() )
	end
	
	EXP030_2->( dbCloseArea() )
	
	EXP030_1->( dbSkip() )
end

EXP030_1->( dbCloseArea() )

Return lRet