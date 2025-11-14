/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACEXP027 บAutor  ณAlberto Deviciente  บ Data ณ 06/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exportacao de dados do SIGAGE para arquivo TXT.            บฑฑ
ฑฑบ          ณ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ Gera o arquivo SHABILITACAOALUNO.TXT                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ ACEXP027( ExpC1, ExpC2, ExpC3, ExpC4 )                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Codigo da Empresa do Protheus                       บฑฑ
ฑฑบ          ณExpC2 - Codigo da Filial do Protheus                        บฑฑ
ฑฑบ          ณExpC3 - Tipo de Curso escolhido para processamento          บฑฑ
ฑฑบ          ณExpC4 - Path e nome do arquivo para gerar o TXT             บฑฑ
ฑฑบ          ณExpC5 - Path e nome do arquivo para gerar o LOG de erro     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ACEXP027( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cQuery 	:= ""
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local cDescTurno:= ""
Local cStatusAlu:= ""

dbSelectArea("JAH")
dbSelectArea("JBE")

//Busca os Alunos na JBE
cQuery := "SELECT DISTINCT JBE1.JBE_NUMRA NUMRA, "
cQuery += "                JBE1.JBE_CODCUR HABILI, "
cQuery += "                (SELECT MAX(R_E_C_N_O_) RECJBE"
cQuery += "                   FROM "+RetSQLName("JBE")+" JBE2"
cQuery += "                  WHERE JBE2.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "                    AND JBE2.JBE_NUMRA = JBE1.JBE_NUMRA"
cQuery += "                    AND JBE2.JBE_CODCUR = JBE1.JBE_CODCUR"
cQuery += "                    AND JBE1.JBE_HABILI = '      '"
cQuery += "                    AND JBE2.D_E_L_E_T_ = ' ') RECJBE"
cQuery += "  FROM "+RetSQLName("JBE")+" JBE1"
cQuery += " WHERE JBE1.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   AND JBE1.JBE_HABILI = '      '"
cQuery += "   AND JBE1.D_E_L_E_T_ = ' '"
cQuery += " UNION "
cQuery += "SELECT DISTINCT JBE1.JBE_NUMRA NUMRA, "
cQuery += "                JBE1.JBE_HABILI HABILI, "
cQuery += "                (SELECT MAX(R_E_C_N_O_) RECJBE"
cQuery += "                   FROM "+RetSQLName("JBE")+" JBE2"
cQuery += "                  WHERE JBE2.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "                    AND JBE2.JBE_NUMRA = JBE1.JBE_NUMRA"
cQuery += "                    AND JBE2.JBE_HABILI = JBE1.JBE_HABILI"
cQuery += "                    AND JBE1.JBE_HABILI <> '      '"
cQuery += "                    AND JBE2.D_E_L_E_T_ = ' ') RECJBE"
cQuery += "  FROM "+RetSQLName("JBE")+" JBE1"
cQuery += " WHERE JBE1.JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   AND JBE1.JBE_HABILI <> '      '"
cQuery += "   AND JBE1.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY NUMRA"
//cQuery := ChangeQuery( cQuery )
//ChangeQuery Comentado pois em alguns SGDB's esta apresentando incosistencia na compatibilizacao da query acima.
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP027_1", .F., .F.)

EXP027_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP027_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))
cFil := alltrim(str(val(cFil)))

JAH->( dbSetOrder(1) ) //JAH_FILIAL, JAH_CODIGO

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP027_1->( !EoF() )
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SHABILITACAOALUNO - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	JBE->( dbGoTo(EXP027_1->RECJBE) )
	
	cDescTurno := ""
	
	//Posiciona na JAH para buscar o Turno e a Descricao do Turno do Curso
	if JAH->( dbSeek(xFilial("JAH")+JBE->JBE_CODCUR) )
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
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - O Curso Vigente: ("+JBE->JBE_CODCUR+") nใo foi encontrado na tabela "+RetSQLName("JAH")+".")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	//Define a Situacao do Aluno na HABILITACAO
	cStatusAlu := AEXPSitAlu(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, JBE->JBE_ATIVO, JBE->JBE_SITUAC)
	
	//Gera a linha para adicionar no arquivo TXT
	cTexto := cEmp+";" 													//CODCOLIGADA
	cTexto += alltrim(JBE->JBE_CODCUR)+";" 								//CODCURSO
	cTexto += alltrim(EXP027_1->HABILI)+";" 							//CODHABILITACAO
	cTexto += alltrim(JBE->JBE_CODCUR)+";" 								//CODGRADE
	cTexto += cDescTurno+";" 											//TURNO
	cTexto += cFil+";" 													//CODFILIAL
	cTexto += cTipCur+";" 												//CODTIPOCURSO
	cTexto += alltrim(JBE->JBE_NUMRA)+";" 								//RA
	cTexto += ";" 														//INGRESSO <EM BRANCO>
	cTexto += ";" 														//INSTITUICAO <EM BRANCO>
	cTexto += cStatusAlu+";" 											//STATUS
	cTexto += ";" 														//DTINGRESSO <EM BRANCO>
	cTexto += ";" 														//PONTOSVESTIBULAR <EM BRANCO>
	cTexto += ";" 														//CLASSIFICACAOVESTIBULAR <EM BRANCO>
	cTexto += ";" 														//MEDIAVESTIBULAR <EM BRANCO>
	cTexto += ";" 														//DTCOLACAOGRAU <EM BRANCO>
	cTexto += ";" 														//DTEMISDIPLOMA <EM BRANCO>
	cTexto += ";" 														//REGISTROCONCLUSAO <EM BRANCO>
	cTexto += ";" 														//LIVROREGISTRO <EM BRANCO>
	cTexto += ";" 														//PAGINAREGISTRO <EM BRANCO>
	cTexto += ";" 														//DTCONCLUSAOCURSO <EM BRANCO>
	cTexto += ";" 														//CR <EM BRANCO>
	cTexto += ";" 														//MEDIAGLOBAL <EM BRANCO>
	cTexto += ";" 														//DTPROVAO <EM BRANCO>
	cTexto += ";" 														//PROCESSOREGISTRO <EM BRANCO>
	cTexto += ";" 														//INSTITUICAODIPLOMA <EM BRANCO>
	cTexto += ";" 														//REALIZOUPROVAO <EM BRANCO>
	cTexto += ";" 														//CODCURSOTRANSF <EM BRANCO>
	cTexto += ";" 														//CODHABILITACAOTRANSF <EM BRANCO>
	cTexto += ";" 														//CODGRADETRANSF <EM BRANCO>
	cTexto += ";" 														//TURNOTRANSF <EM BRANCO>
	cTexto += cTipCur+";" 												//CODTIPOCURSOTRANSF
	cTexto += ";" 														//CODFILIALTRANSF <EM BRANCO>
	cTexto += ";" 														//MOTIVOTRANSF <EM BRANCO>
	cTexto += "" 														//INDICECARENCIA <EM BRANCO>
	
	//Grava o arquivo TXT
	U_AExpGrArq(cArqTXT, cTexto)
	
	EXP027_1->( dbSkip() )
end

EXP027_1->( dbCloseArea() )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAEXPSitAluบAutor  ณAlberto Deviciente  บ Data ณ 06/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a Situacao do aluno da Habilitacao em questao.     บฑฑ
ฑฑบ          ณ Faz DE/PARA das Situacoes do Protheus e do Classis Net.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AEXPSitAlu(cNumRa, cCodCur, cPerLet, cHabili, cTurma, cJBEAtivo, cJBESituac)
Local cRet 		:= ""
Local cQuery 	:= ""

Do Case
	Case cJBESituac == "1" //1=Pre-Matricula
		cRet := "Pr้-Matriculado"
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
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP027_2", .F., .F.)
	
	if EXP027_2->( !EoF() ) .and. EXP027_2->QTD > 0
		cRet := "Matriculado"
	endif
	EXP027_2->( dbCloseArea() )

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
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP027_2", .F., .F.)
		
		if EXP027_2->( !EoF() ) .and. EXP027_2->QTD > 0
			cRet := "Retido"
		endif
		EXP027_2->( dbCloseArea() )
		
		if empty(cRet)
			cRet := "Aprovado"
		endif
	endif
	
endif

Return cRet