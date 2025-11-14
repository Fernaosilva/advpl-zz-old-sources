/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP002 ºAutor  ³Michelle G. Rolli   º Data ³ 23/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SHABILITACAO.TXT                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP002( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP002( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local nContador := 0

dbSelectArea("JAH")
dbSelectArea("JAR")
dbSelectArea("JDK")

//Filtra os registros da tabela JAR e JAH
cQuery := "SELECT DISTINCT JAR.JAR_CODCUR CODCUR, "
cQuery += "                JAR.JAR_HABILI HABILI, "  
cQuery += "                JAH.JAH_DESC DESCR, " 
cQuery += "                JAH.JAH_TEMPOJ TEMPOJ " 
cQuery += "  FROM "+RetSQLName("JAR")+" JAR, "+RetSQLName("JAH")+" JAH"
cQuery += " WHERE JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "   AND JAH_FILIAL = '" +xFilial("JAH") + "'"
cQuery += "   AND JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "   AND JAH.D_E_L_E_T_ = ' ' "
cQuery += "   AND JAR.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP002_1", .F., .F.)

EXP002_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP002_1->( dbGoTop() )

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP002_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SHABILITACAO - Exportando registro "+alltrim(str(nContador))+" de "+alltrim(str(nTotRegs))
	oMMProcess:Refresh()                    
	
	if EXP002_1->( !EoF() )
		cTexto := alltrim(str(val(cEmp)))+";" //CODCOLIGADA
		cTexto += alltrim(EXP002_1->CODCUR)+";" //CODCURSO 
		//Se o Curso Vigente tiver Habilitacao grava o codigo da habilitacao, caso contrario grava do curso vigente
		cTexto += if(!Empty(EXP002_1->HABILI),alltrim(EXP002_1->HABILI),alltrim(EXP002_1->CODCUR)) + ";" //CODHABILITACAO
		cTexto += if(!Empty(EXP002_1->HABILI),Posicione("JDK",1,cFil+EXP002_1->HABILI,"JDK_DESC"),alltrim(EXP002_1->DESCR)) + ";" //NOME
		cTexto += ";"//DESCRICAO <BRANCO>
		cTexto += ";" //COMPLEMENTO <BRANCO>
		cTexto += ";" //COMPLEMENTO2 <BRANCO>
		cTexto += ";" //CODCURSOHIST <BRANCO>
		cTexto += ";" //CODSERIEHIST <BRANCO>
		cTexto += ";" //TEXTOCONCLUSAO <BRANCO>
		cTexto += ";" //DECRETO <BRANCO>       
		//Caso o Curso Vigente seja Ensino Superior - cTipCur = 1, será gravada a Integralização
		cTexto += if(cTipCur = "1",alltrim(str(EXP002_1->TEMPOJ)),"0") + ";" //INTEGRALIZACAO
		cTexto += ";" //CODHABINEP <BRANCO>
		cTexto += "" //DTPROVAO <BRANCO>
		
		//Grava o arquivo TXT
		U_AExpGrArq(cArqTXT, cTexto)
		
	else
		//Se nao encontrou o curso na tabela JAH, gera o LOG de erro
		//Grava o arquivo de LOG
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - Nao foi encontrado registros na tabela JAH/JAR")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	EXP002_1->( dbSkip() )
end

EXP002_1->( dbCloseArea() )

Return lRet
