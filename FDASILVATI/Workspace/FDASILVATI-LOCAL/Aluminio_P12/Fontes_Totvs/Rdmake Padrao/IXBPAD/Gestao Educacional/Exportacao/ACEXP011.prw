/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP011 ºAutor  ³Alberto Deviciente  º Data ³ 20/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SGRADE.TXT                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP011( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP011( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local nQTD 		:= 0

dbSelectArea("JAH")
dbSelectArea("JAR")

if empty(xFilial("JAH")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArqTXT) .or. File(cArqLOG)
		Return "1" //Abandona a execucao
	endif
endif

//Busca todos os Cursos Vigentes existentes
cQuery := "SELECT JAH_CODIGO, JAH_DESC, JAH_CARGA "
cQuery += "  FROM "+RetSQLName("JAH")
cQuery += " WHERE JAH_FILIAL = '"+xFilial("JAH")+"'"
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP011_1", .F., .F.)

EXP011_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP011_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP011_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SGRADE - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()

	nQTD := 0
	
	//Verifica se existe alguma Habilitacao para este curso
	cQuery := "SELECT DISTINCT JAR_CODCUR, JAR_HABILI"
	cQuery += "  FROM "+RetSQLName("JAR")
	cQuery += " WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
	cQuery += "   AND JAR_CODCUR = '"+EXP011_1->JAH_CODIGO+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP011_2", .F., .F.)	

	EXP011_2->( dbEval( { || nQTD++ } ) )
	
	if nQTD > 1 //Existe Habilitacao para o curso
	
		EXP011_2->( dbGoTop() )
		
		//Percorre todas as habilitacoes do curso e vai adicionando no arquivo TXT
		while EXP011_2->( !EoF() )

			//Gera a linha para adicionar no arquivo TXT
			cTexto := cEmp+";" 										//CODCOLIGADA
			cTexto += alltrim(EXP011_1->JAH_CODIGO)+";" 			//CODCURSO
			cTexto += alltrim(EXP011_2->JAR_HABILI)+";" 			//CODHABILITACAO
			cTexto += alltrim(EXP011_1->JAH_CODIGO)+";" 			//CODGRADE
			cTexto += alltrim(SubStr(EXP011_1->JAH_DESC,1,60))+";" 	//DESCRICAO
			cTexto += ";" 											//DTINICIO <EM BRANCO>
			cTexto += ";" 											//DTFIM <EM BRANCO>
			cTexto += alltrim(EXP011_1->JAH_CARGA)+";" 				//CARGAHORARIA
			cTexto += "1;" 											//CONTROLEVAGAS (1=Por turma)
			cTexto += "0;" 											//STATUS (0=Ativa)
			cTexto += ";" 											//CODCURSOPROX <EM BRANCO>
			cTexto += ";" 											//CODHABILITACAOPROX <EM BRANCO>
			cTexto += "" 											//CODGRADEPROX <EM BRANCO>
			
			//Grava o arquivo TXT
			U_AExpGrArq(cArqTXT, cTexto)
			
			EXP011_2->( dbSkip() )
		end
		
	else //Nao existe Habilitacao para o curso.
		
		//Neste caso, o codigo do curso Vigente sera considerado tambem como codigo da Habilitacao (CODHABILITACAO) 
		
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";" 										//CODCOLIGADA
		cTexto += alltrim(EXP011_1->JAH_CODIGO)+";" 			//CODCURSO
		cTexto += alltrim(EXP011_1->JAH_CODIGO)+";" 			//CODHABILITACAO
		cTexto += alltrim(EXP011_1->JAH_CODIGO)+";" 			//CODGRADE
		cTexto += alltrim(SubStr(EXP011_1->JAH_DESC,1,60))+";" 	//DESCRICAO
		cTexto += ";" 								   			//DTINICIO <EM BRANCO>
		cTexto += ";" 								   			//DTFIM <EM BRANCO>
		cTexto += alltrim(EXP011_1->JAH_CARGA)+";" 				//CARGAHORARIA
		cTexto += "1;" 											//CONTROLEVAGAS (1=Por turma)
		cTexto += "0;" 											//STATUS (0=Ativa)
		cTexto += ";" 											//CODCURSOPROX <EM BRANCO>
		cTexto += ";" 											//CODHABILITACAOPROX <EM BRANCO>
		cTexto += "" 											//CODGRADEPROX <EM BRANCO>
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
	endif
		
	EXP011_2->( dbCloseArea() )
	
	EXP011_1->( dbSkip() )
end

EXP011_1->( dbCloseArea() )

Return lRet