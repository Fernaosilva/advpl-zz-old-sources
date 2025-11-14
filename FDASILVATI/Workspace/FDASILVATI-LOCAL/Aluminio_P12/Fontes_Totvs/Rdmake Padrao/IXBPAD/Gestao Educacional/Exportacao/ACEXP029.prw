/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP029 ºAutor  ³Alberto Deviciente  º Data ³ 08/Dez/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SMATRICPL.TXT                       		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP029( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP029( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cQuery 	:= ""
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local cDescTurno:= ""
Local cCodPerLet:= ""
Local cStatPerLet:= ""

dbSelectArea("JAH")
dbSelectArea("JAR")
dbSelectArea("JBE")

//Busca os Alunos na JBE
cQuery := "SELECT DISTINCT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_CHAMAD, JBE_DTMATR, JBE_ATIVO, JBE_SITUAC"
cQuery += "  FROM "+RetSQLName("JBE")
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP029_1", .F., .F.)

EXP029_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP029_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))
cFil := alltrim(str(val(cFil)))

JAH->( dbSetOrder(1) ) //JAH_FILIAL, JAH_CODIGO
JAR->( dbSetOrder(1) ) //JAR_FILIAL, JAR_CODCUR, JAR_PERLET, JAR_HABILI

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP029_1->( !EoF() )
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SMATRICPL - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	cDescTurno := ""
	
	//Posiciona na JAH para buscar o Turno e a Descricao do Turno do Curso
	if JAH->( dbSeek(xFilial("JAH")+EXP029_1->JBE_CODCUR) )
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
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - O Curso Vigente: ("+EXP029_1->JBE_CODCUR+") não foi encontrado na tabela "+RetSQLName("JAH")+".")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	//Posiciona na JAR para compor o Codigo do Periodo Letivo
	JAR->( dbSeek(xFilial("JAR")+EXP029_1->JBE_CODCUR+EXP029_1->JBE_PERLET+EXP029_1->JBE_HABILI) )
	cCodPerLet := alltrim(JAR->(JAR_ANOLET+JAR_PERIOD))

		
	//Define a Situacao do Aluno no Periodo
	cStatPerLet := AEXPSitPer(EXP029_1->JBE_NUMRA,EXP029_1->JBE_CODCUR,EXP029_1->JBE_PERLET,EXP029_1->JBE_HABILI,EXP029_1->JBE_TURMA,EXP029_1->JBE_ATIVO,EXP029_1->JBE_SITUAC)
	
	
	//Gera a linha para adicionar no arquivo TXT
	cTexto := cEmp+";"																				//CODCOLIGADA
	cTexto += alltrim(EXP029_1->JBE_CODCUR)+";"														//CODCURSO
	cTexto += alltrim(if(empty(EXP029_1->JBE_HABILI),EXP029_1->JBE_CODCUR,EXP029_1->JBE_HABILI))+";"//CODHABILITACAO
	cTexto += alltrim(EXP029_1->JBE_CODCUR)+";"														//CODGRADE
	cTexto += cDescTurno+";"																		//TURNO
	cTexto += cFil+";"																				//CODFILIAL
	cTexto += cTipCur+";"																			//CODTIPOCURSO
	cTexto += alltrim(EXP029_1->JBE_CODCUR)+alltrim(EXP029_1->JBE_TURMA)+";"						//CODTURMA
	cTexto += cCodPerLet+";"																		//CODPERLET
	cTexto += alltrim(EXP029_1->JBE_NUMRA)+";"														//RA
	cTexto += cStatPerLet+";"																		//STATUSRES
	cTexto += cStatPerLet+";"																		//STATUS
	cTexto += SubStr(EXP029_1->JBE_DTMATR,7,2)+"/"+SubStr(EXP029_1->JBE_DTMATR,5,2)+"/"+SubStr(EXP029_1->JBE_DTMATR,1,4)+";" //DTMATRICULA
	cTexto += ";" 																					//DTRESULTADO <EM BRANCO>
	cTexto += ";" 																					//IDENTIFICADOR <EM BRANCO>
	cTexto += ";" 																					//NUMCARTEIRA <EM BRANCO>
	cTexto += ";" 																					//CARTEIRAEMITIDA <EM BRANCO>
	cTexto += ";" 																					//VIACARTEIRA <EM BRANCO>
	cTexto += ";" 																					//PERIODO <EM BRANCO>
	cTexto += ""  																					//NUMALUNO <EM BRANCO>
	
	
	//Grava o arquivo TXT
	U_AExpGrArq(cArqTXT, cTexto)
	
	EXP029_1->( dbSkip() )
end

EXP029_1->( dbCloseArea() )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEXPSitPerºAutor  ³Alberto Deviciente  º Data ³ 08/Dez/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a Situacao do aluno na disciplina em questao.      º±±
±±º          ³ Faz DE/PARA das Situacoes do Protheus e do Classis Net.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso		 ³ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AEXPSitPer(cNumRa, cCodCur, cPerLet, cHabili, cTurma, cJBEAtivo, cJBESituac)
Local cRet 		:= ""
Local cQuery 	:= ""

Do Case
	Case cJBESituac == "1" //1=Pre-Matricula
		cRet := "Pré-Matriculado"
	Case cJBEAtivo == "3" //3=Transferido
		cRet := "Transferido"
	Case cJBEAtivo == "6" //6=Cancelado
		cRet := "Cancelado"
	Case cJBEAtivo == "7" //7=Desistencia
		cRet := "Desistente"
	Case cJBEAtivo == "1" .and. cJBESituac == "2" //JBE_ATIVO: 1=Sim  -  JBE_SITUAC: 2=Matricula
		cRet := "Matriculado"
EndCase

if empty(cRet)
	//Verifica se o alno possui alguma disciplina CURSANDO
	cQuery := "SELECT COUNT(JC7_DISCIP) QTD"
	cQuery += "  FROM "+RetSQLName("JC7")
	cQuery += " WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
	cQuery += "   AND JC7_NUMRA  = '"+cNumRa+"'"
	cQuery += "   AND JC7_CODCUR = '"+cCodCur+"'"
	cQuery += "   AND JC7_PERLET = '"+cPerLet+"'"
	cQuery += "   AND JC7_HABILI = '"+cHabili+"'"
	cQuery += "   AND JC7_TURMA  = '"+cTurma+"'"
	cQuery += "   AND JC7_SITUAC IN ( '1', '6', '7', '9', 'A')" //1=Cursando; 6=Exame; 7=Trancado; 9=Cancelado; A=A cursar
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP029_2", .F., .F.)
	
	if EXP029_2->( !EoF() ) .and. EXP029_2->QTD > 0
		cRet := "Matriculado"
	endif
	EXP029_2->( dbCloseArea() )

	if empty(cRet)
		//Verifica se o alno possui alguma disciplina REPROVADO
		cQuery := "SELECT COUNT(JC7_DISCIP) QTD"
		cQuery += "  FROM "+RetSQLName("JC7")
		cQuery += " WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
		cQuery += "   AND JC7_NUMRA  = '"+cNumRa+"'"
		cQuery += "   AND JC7_CODCUR = '"+cCodCur+"'"
		cQuery += "   AND JC7_PERLET = '"+cPerLet+"'"
		cQuery += "   AND JC7_HABILI = '"+cHabili+"'"
		cQuery += "   AND JC7_TURMA  = '"+cTurma+"'"
		cQuery += "   AND JC7_SITUAC IN ( '3', '4', '5') " //3=Reprovado por nota; 4=Reprovado por falta; 5=Reprov. Exame
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP029_2", .F., .F.)
		
		if EXP029_2->( !EoF() ) .and. EXP029_2->QTD > 0
			cRet := "Retido"
		endif
		EXP029_2->( dbCloseArea() )
		
		if empty(cRet)
			cRet := "Aprovado"
		endif
	endif
	
endif

Return cRet