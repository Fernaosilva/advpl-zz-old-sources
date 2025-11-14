/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP013 ºAutor  ³Alberto Deviciente  º Data ³ 22/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SDISCGRADE.TXT                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP013( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP013( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local nQTD 		:= 0
Local cDescDisc := ""
Local cCodHabili:= ""

dbSelectArea("JAS")
dbSelectArea("JAR")

if empty(xFilial("JAS")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArqTXT) .or. File(cArqLOG)
		Return "1" //Abandona a execucao
	endif
endif

//Filtra todas as disciplinas obrigatorias
cQuery := "SELECT DISTINCT JAS_CODCUR, "
cQuery += "                JAS_PERLET, "
cQuery += "                JAS_HABILI, "
cQuery += "                JAS_CODDIS, "
cQuery += "                JAS_ITEM,   "
cQuery += "                JAS_CARGA,  "
cQuery += "               (SELECT JAR2.JAR_CRIAVA"
cQuery += "                  FROM "+RetSQLName("JAR")+" JAR2 "
cQuery += "                 WHERE JAR2.JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "                   AND JAR2.JAR_CODCUR = JAS_CODCUR"
cQuery += "                   AND JAR2.JAR_PERLET = JAS_PERLET"
cQuery += "                   AND JAR2.JAR_HABILI = JAS_HABILI"
cQuery += "                   AND JAR2.D_E_L_E_T_ = ' ') JAR_CRIAVA "
cQuery += "  FROM "+RetSQLName("JAS")
cQuery += " WHERE JAS_FILIAL = '"+xFilial("JAS")+"'
cQuery += "   AND JAS_TIPO = '1'" //1=Obrigatoria (Filtra somente disciplinas obrigatorias)
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP013_1", .F., .F.)

EXP013_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP013_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

dbSelectArea("JAE")
JAE->( dbSetOrder(1) ) //JAE_FILIAL+JAE_CODIGO

while EXP013_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SDISCGRADE - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	
	if EXP013_1->JAR_CRIAVA == "3" //3=Frequencia
		//Tipo de Criterio de Avaliacao por "Frequencia". Gera LOG de erro
		//Grava o arquivo de LOG
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - Foi encontrado curso com Critério de Avaliação por 'Frequência' (JAR_CRIAVA = '3'). "+"Cur. Vig.: "+EXP013_1->JAS_CODCUR+", Habilitação: "+EXP013_1->JAS_HABILI+", Per. Let.: "+EXP013_1->JAS_PERLET)
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	else		
		
		if empty(EXP013_1->JAS_HABILI)
			//Neste caso, o codigo do curso Vigente sera considerado tambem como codigo da Habilitacao (CODHABILITACAO) 
			cCodHabili := EXP013_1->JAS_CODCUR
		else
			cCodHabili := EXP013_1->JAS_HABILI
		endif
		
		//Busca a descricao da diciplina
		JAE->( dbSeek(xFilial("JAE")+EXP013_1->JAS_CODDIS) )
		cDescDisc := SubStr(JAE->JAE_DESC,1,60)
		
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";" 										//CODCOLIGADA
		cTexto += alltrim(EXP013_1->JAS_CODCUR)+";" 			//CODCURSO
		cTexto += alltrim(cCodHabili)+";" 						//CODHABILITACAO
		cTexto += alltrim(EXP013_1->JAS_CODCUR)+";" 			//CODGRADE
		cTexto += alltrim(EXP013_1->JAS_PERLET)+";" 			//CODPERIODO
		cTexto += alltrim(EXP013_1->JAS_CODDIS)+";" 			//CODDISC
		cTexto += alltrim(cDescDisc)+";" 						//DESCRICAO
		cTexto += alltrim(str(val(EXP013_1->JAS_ITEM)))+";" 	//POSHIST
		cTexto += alltrim(str(EXP013_1->JAS_CARGA))+";" 		//CH
		cTexto += "2;"  										//DECIMAIS
		cTexto += "1;"  										//ATIVIDADE (1=Disciplina)
		cTexto += "S;"  										//DESEMPENHOALUNO ("S"=Sim)
		cTexto += "S;"  										//IMPBOLETIM ("S"=Sim)
		cTexto += if(EXP013_1->JAR_CRIAVA == "1","N","C")  		//TIPONOTA (No Protheus: 1=Nota, 2=Conceito ) - (No Classis:- N=Numerica, C=Conceitual)
		
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
	endif
	
	EXP013_1->( dbSkip() )
end

EXP013_1->( dbCloseArea() )

Return lRet