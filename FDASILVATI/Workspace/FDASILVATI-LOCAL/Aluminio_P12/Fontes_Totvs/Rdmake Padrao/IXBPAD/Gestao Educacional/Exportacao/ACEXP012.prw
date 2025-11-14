/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP012 ºAutor  ³Alberto Deviciente  º Data ³ 21/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SPERIODO.TXT                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP012( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP012( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local nQTD 		:= 0
Local cCodHabili:= ""

dbSelectArea("JAH")
dbSelectArea("JAR")

if empty(xFilial("JAR")) //Verifica se a tabela estah em modo compartilhado
	//Verifica se o arquivo TXT ou arquivo de LOG ja existe
	if File(cArqTXT) .or. File(cArqLOG)
		Return "1" //Abandona a execucao
	endif
endif

//Busca todos os Cursos Vigentes existentes
cQuery := "SELECT DISTINCT JAR_CODCUR, JAR_HABILI, JAR_ANOLET, JAR_PERIOD, JAR_PERLET "
cQuery += "  FROM "+RetSQLName("JAR")+" JAR "
cQuery += " WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "   AND JAR_CODCUR IN ( SELECT JAH_CODIGO "
cQuery += "                         FROM "+RetSQLName("JAH")+" JAH "
cQuery += "                        WHERE JAH_FILIAL = '"+xFilial("JAH")+"'"
cQuery += "                          AND JAH.D_E_L_E_T_ = ' ' )"
cQuery += "   AND JAR.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY JAR_CODCUR"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP012_1", .F., .F.)

EXP012_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP012_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP012_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SPERIODO - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	if empty(EXP012_1->JAR_HABILI)
		//Neste caso, o codigo do curso Vigente sera considerado tambem como codigo da Habilitacao (CODHABILITACAO) 
		cCodHabili := EXP012_1->JAR_CODCUR
	else
		cCodHabili := EXP012_1->JAR_HABILI
	endif
	
	//Gera a linha para adicionar no arquivo TXT
	cTexto := cEmp+";" 										//CODCOLIGADA
	cTexto += alltrim(EXP012_1->JAR_CODCUR)+";" 			//CODCURSO
	cTexto += alltrim(cCodHabili)+";" 						//CODHABILITACAO
	cTexto += alltrim(EXP012_1->JAR_CODCUR)+";" 			//CODGRADE
	cTexto += alltrim(EXP012_1->JAR_PERLET)+";"				//CODPERIODO
	cTexto += "PERÍODO "+alltrim(EXP012_1->JAR_ANOLET)+"/"+alltrim(EXP012_1->JAR_PERIOD) //DESCRICAO (PERIODO XXXX/XX)
	
	//Grava o arquivo TXT
	U_AExpGrArq(cArqTXT, cTexto)
	
	EXP012_1->( dbSkip() )
end

EXP012_1->( dbCloseArea() )

Return lRet
