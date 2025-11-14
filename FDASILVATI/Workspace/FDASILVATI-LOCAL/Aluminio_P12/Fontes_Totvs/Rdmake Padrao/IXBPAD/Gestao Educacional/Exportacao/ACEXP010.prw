/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP010 ºAutor  ³Alberto Deviciente  º Data ³ 19/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SHABILITACAOFILIAL.TXT                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP010( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP010( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local cTotRegs  := ""
Local nContador := 0
Local nQTD 		:= 0
Local cCCusto 	:= ""

dbSelectArea("JAF")
dbSelectArea("JAH")
dbSelectArea("JAR")

//Busca todos os Cursos Vigentes existentes
cQuery := "SELECT JAH_CURSO, JAH_VERSAO, JAH_CODIGO, JAH_TURNO "
cQuery += "  FROM "+RetSQLName("JAH")
cQuery += " WHERE JAH_FILIAL = '"+xFilial("JAH")+"'"
cQuery += "   AND D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP010_1", .F., .F.)

EXP010_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP010_1->( dbGoTop() )

cTotRegs := alltrim(str(nTotRegs))
cEmp := alltrim(str(val(cEmp)))

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP010_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SHABILITACAOFILIAL - Exportando registro "+alltrim(str(nContador))+" de "+cTotRegs
	oMMProcess:Refresh()
	
	//Busca o Centro de Custo do Curso
	JAF->( dbSetOrder(1) ) //JAF_FILIAL+JAF_COD+JAF_VERSAO
	if JAF->( dbSeek(xFilial("JAF")+EXP010_1->JAH_CURSO+EXP010_1->JAH_VERSAO) )
		cCCusto := alltrim(JAF->JAF_CCUSTO)
	else
		cCCusto := "" //Se nao encontrou, deixa em branco pois nao eh um campo obrigatorio
	endif

	nQTD := 0
	
	//Verifica se existe alguma Habilitacao para este curso
	cQuery := "SELECT DISTINCT JAR_CODCUR, JAR_HABILI, X5_DESCRI "
	cQuery += "  FROM "+RetSQLName("JAR") + " JAR, " + retsqlname('SX5') + " SX5 "
	cQuery += " WHERE JAR.JAR_FILIAL = '"+xFilial("JAR") + "'"
	cQuery += "   AND SX5.X5_FILIAL = '"+xFilial("SX5") + "'"
	cQuery += "   AND JAR.JAR_CODCUR = '"+EXP010_1->JAH_CODIGO+"'"
	cQuery += "   AND SX5.X5_TABELA = 'F5' " 
	cQuery += "   AND SX5.X5_CHAVE = '" + EXP010_1->JAH_TURNO + "'"
	cQuery += "   AND JAR.D_E_L_E_T_ = ' '"
	cQuery += "   AND SX5.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP010_2", .F., .F.)	

	EXP010_2->( dbEval( { || nQTD++ } ) )
	
	if nQTD > 1 //Existe Habilitacao para o curso
	
		EXP010_2->( dbGoTop() )
		
		//Percorre todas as habilitacoes do curso e vai adicionando no arquivo TXT
		while EXP010_2->( !EoF() )

			//Gera a linha para adicionar no arquivo TXT
			cTexto := cEmp+";" 							//CODCOLIGADA
			cTexto += alltrim(str(val(cFil)))+";" 		//CODFILIAL
			cTexto += cTipCur+";" 						//CODTIPOCURSO
			cTexto += alltrim(EXP010_1->JAH_CODIGO)+";" //CODCURSO
			cTexto += alltrim(EXP010_2->JAR_HABILI)+";" //CODHABILITACAO
			cTexto += alltrim(EXP010_1->JAH_CODIGO)+";" //CODGRADE
			//cTexto += alltrim(SubStr(Posicione("SX5",1,xFilial("SX5")+"F5"+EXP010_1->JAH_TURNO,"X5_DESCRI"),1,15))+";" //TURNO
			cTexto += alltrim(substr(EXP010_2->X5_DESCRI,1,15)) + ";" //TURNO
			cTexto += cCCusto+";" 						//CODCCUSTO
			cTexto += "S" 								//ATIVO (S=Sim)
			
			//Grava o arquivo TXT
			U_AExpGrArq(cArqTXT, cTexto)
			
			EXP010_2->( dbSkip() )
		end
		
	else //Nao existe Habilitacao para o curso.
		
		//Neste caso, o codigo do curso Vigente sera considerado tambem como codigo da Habilitacao (CODHABILITACAO) 
		
		//Gera a linha para adicionar no arquivo TXT
		cTexto := cEmp+";" 							//CODCOLIGADA
		cTexto += alltrim(str(val(cFil)))+";" 		//CODFILIAL
		cTexto += cTipCur+";" 						//CODTIPOCURSO
		cTexto += alltrim(EXP010_1->JAH_CODIGO)+";" //CODCURSO
		cTexto += alltrim(EXP010_1->JAH_CODIGO)+";" //CODHABILITACAO
		cTexto += alltrim(EXP010_1->JAH_CODIGO)+";" //CODGRADE
		cTexto += alltrim(SubStr(Posicione("SX5",1,xFilial("SX5")+"F5"+EXP010_1->JAH_TURNO,"X5_DESCRI"),1,15))+";" //TURNO
		cTexto += cCCusto+";" 						//CODCCUSTO
		cTexto += "S" 								//ATIVO (S=Sim)
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
	endif
		
	EXP010_2->( dbCloseArea() )
	
	EXP010_1->( dbSkip() )
end

EXP010_1->( dbCloseArea() )

Return lRet