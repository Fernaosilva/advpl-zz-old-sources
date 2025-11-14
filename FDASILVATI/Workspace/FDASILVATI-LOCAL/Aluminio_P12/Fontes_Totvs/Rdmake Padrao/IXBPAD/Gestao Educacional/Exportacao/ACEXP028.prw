/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACEXP028 บAutor  ณAlberto Deviciente  บ Data ณ 07/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exportacao de dados do SIGAGE para arquivo TXT.            บฑฑ
ฑฑบ          ณ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ Gera o arquivo SMATRICULA.TXT                       		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ ACEXP028( ExpC1, ExpC2, ExpC3, ExpC4 )                     บฑฑ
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
User Function ACEXP028( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cQuery 	:= ""
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local cDescTurno:= ""
Local cCodPerLet:= ""
Local cStatusDis:= ""
Local cTipoDisc := ""

dbSelectArea("JAH")
dbSelectArea("JAR")
dbSelectArea("JBE")

//Busca os Alunos na JBE
cQuery := "SELECT DISTINCT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_CHAMAD, JBE_DTMATR, JBE_ATIVO, JBE_SITUAC"
cQuery += "  FROM "+RetSQLName("JBE")
cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP028_1", .F., .F.)

EXP028_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP028_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))
cFil := alltrim(str(val(cFil)))

JAH->( dbSetOrder(1) ) //JAH_FILIAL, JAH_CODIGO
JAR->( dbSetOrder(1) ) //JAR_FILIAL, JAR_CODCUR, JAR_PERLET, JAR_HABILI

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP028_1->( !EoF() )
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SMATRICULA - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	cDescTurno := ""
	
	//Posiciona na JAH para buscar o Turno e a Descricao do Turno do Curso
	if JAH->( dbSeek(xFilial("JAH")+EXP028_1->JBE_CODCUR) )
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
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - O Curso Vigente: ("+EXP028_1->JBE_CODCUR+") nใo foi encontrado na tabela "+RetSQLName("JAH")+".")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	//Posiciona na JAR para compor o Codigo do Periodo Letivo
	JAR->( dbSeek(xFilial("JAR")+EXP028_1->JBE_CODCUR+EXP028_1->JBE_PERLET+EXP028_1->JBE_HABILI) )
	cCodPerLet := alltrim(JAR->(JAR_ANOLET+JAR_PERIOD))
	
	//Busca na JC7 as disciplinas do aluno para o CodCur+PerLet+Habili+Turma em questao
	cQuery := "SELECT DISTINCT JC7_DISCIP, JC7_SITUAC, JC7_SITDIS"
	cQuery += "  FROM "+RetSQLName("JC7")
	cQuery += " WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
	cQuery += "   AND JC7_NUMRA  = '"+EXP028_1->JBE_NUMRA+"'"
	cQuery += "   AND JC7_CODCUR = '"+EXP028_1->JBE_CODCUR+"'"
	cQuery += "   AND JC7_PERLET = '"+EXP028_1->JBE_PERLET+"'"
	cQuery += "   AND JC7_HABILI = '"+EXP028_1->JBE_HABILI+"'"
	cQuery += "   AND JC7_TURMA  = '"+EXP028_1->JBE_TURMA+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP028_2", .F., .F.)
	
	while EXP028_2->( !EoF() )
		
		//Define a Situacao do Aluno na Disciplina
		cStatusDis := AEXPSitDis(EXP028_1->JBE_NUMRA,EXP028_1->JBE_CODCUR,EXP028_1->JBE_PERLET,EXP028_1->JBE_HABILI,EXP028_1->JBE_TURMA,EXP028_1->JBE_ATIVO,EXP028_1->JBE_SITUAC,EXP028_2->JC7_SITUAC)
		
		//Define o tipo da Disciplina
		//==> "N" (N=Normal) - Quando a disciplina for 'Matriculado'
		//==> "D" (D=Dependencia) - Para 'Dependencia' e 'Adaptacao')
		cTipoDisc := if(EXP028_2->JC7_SITDIS $ "001|002", "D", "N") //001=Adaptacao; 002=Dependencia
		
		
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";"																				//CODCOLIGADA
		cTexto += alltrim(EXP028_1->JBE_CODCUR)+";"														//CODCURSO
		cTexto += alltrim(if(empty(EXP028_1->JBE_HABILI),EXP028_1->JBE_CODCUR,EXP028_1->JBE_HABILI))+";"//CODHABILITACAO
		cTexto += alltrim(EXP028_1->JBE_CODCUR)+";"														//CODGRADE
		cTexto += cDescTurno+";"																		//TURNO
		cTexto += cFil+";"																				//CODFILIAL
		cTexto += cTipCur+";"																			//CODTIPOCURSO
		cTexto += alltrim(EXP028_1->JBE_CODCUR)+alltrim(EXP028_1->JBE_TURMA)+";"						//CODTURMA
		cTexto += cCodPerLet+";"																		//CODPERLET
		cTexto += alltrim(EXP028_2->JC7_DISCIP)+";"														//CODDISC
		cTexto += alltrim(EXP028_1->JBE_NUMRA)+";"														//RA
		cTexto += cStatusDis+";"																		//STATUSRES
		cTexto += cStatusDis+";"																		//STATUS
		cTexto += ";"																					//NUMDIARIO <EM BRANCO>
		cTexto += SubStr(EXP028_1->JBE_DTMATR,7,2)+"/"+SubStr(EXP028_1->JBE_DTMATR,5,2)+"/"+SubStr(EXP028_1->JBE_DTMATR,1,4)+";" //DTMATRICULA
		cTexto += ";"																					//OBSHISTORICO <EM BRANCO>
		cTexto += ";"																					//TIPOMAT <EM BRANCO>
		cTexto += cTipoDisc+";"																			//TIPODISCIPLINA
		cTexto += ";"																					//DTALTERACAO <EM BRANCO>
		cTexto += ""																					//DTALTERACAOSIST <EM BRANCO>

		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
		EXP028_2->( dbSkip() )
	end
	
	EXP028_2->( dbCloseArea() )
	
	EXP028_1->( dbSkip() )
end

EXP028_1->( dbCloseArea() )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAEXPSitDisบAutor  ณAlberto Deviciente  บ Data ณ 07/Dez/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a Situacao do aluno na disciplina em questao.      บฑฑ
ฑฑบ          ณ Faz DE/PARA das Situacoes do Protheus e do Classis Net.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso		 ณ Migracao de Dados - GE (Gestao Educacional) p/ Classis Net ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AEXPSitDis(cNumRa, cCodCur, cPerLet, cHabili, cTurma, cJBEAtivo, cJBESituac, cJC7Situac)
Local cRet 		:= ""

Do Case
	Case cJBESituac == "1" //1=Pre-Matricula
		cRet := "Pr้-Matriculado"
	Case cJBEAtivo == "3" //3=Transferido
		cRet := "Transferido"
	Case cJBEAtivo == "6" //6=Cancelado
		cRet := "Cancelado"
	Case cJBEAtivo == "7" //7=Desistencia
		cRet := "Desistente"
EndCase

if empty(cRet)
	//Verifica se o alno possui alguma disciplina CURSANDO
	if cJC7Situac $ "1|6|7|9|A" //1=Cursando; 6=Exame; 7=Trancado; 9=Cancelado; A=A cursar
		cRet := "Matriculado"
	endif

	if empty(cRet)
		//Verifica se o alno possui alguma disciplina REPROVADO
		if cJC7Situac $ "3|4|5" //3=Reprovado por nota; 4=Reprovado por falta; 5=Reprov. Exame
			cRet := "Retido"
		endif
	endif
	
	if empty(cRet)
		cRet := "Aprovado"
	endif
endif

Return cRet