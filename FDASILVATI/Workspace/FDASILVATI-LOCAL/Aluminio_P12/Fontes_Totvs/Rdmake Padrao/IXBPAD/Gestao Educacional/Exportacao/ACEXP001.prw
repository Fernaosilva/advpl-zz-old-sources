#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEXP001 ºAutor  ³Michelle G. Rolli   º Data ³ 23/Nov/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de dados do SIGAGE para arquivo TXT.            º±±
±±º          ³ Gera o arquivo TXT no LAYOUT que o Classis Net precisa.    º±±
±±º          ³                                                            º±±
±±º          ³ Gera o arquivo SCURSO.TXT                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ACEXP001( ExpC1, ExpC2, ExpC3, ExpC4 )                     º±±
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
User Function ACEXP001( cEmp, cFil, cTipCur, cArqTXT, cArqLOG )
Local lRet 		:= .T. //Retorna (.T.) se nenhum erro ocorreu ou (.F.) caso tenha ocorrido algum erro
Local cTexto 	:= ""
Local nTotRegs  := 0
Local nContador := 0

dbSelectArea("JAH")

//Filtra os registros da tabela JAH referente aos Cursos Vigentes
cQuery := "SELECT DISTINCT JAH.JAH_CODIGO CODIGO, "
cQuery += "                JAH.JAH_DESC DESCR, "
cQuery += "                JAH.JAH_TIPO TIPO "
cQuery += "                FROM  "+RetSQLName("JAH")+" JAH"
cQuery += " WHERE JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "   AND JAH.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"EXP001_1", .F., .F.)

EXP001_1->( dbEval( { || nTotRegs++ } ) ) //Conta qtos. registros serao processados
EXP001_1->( dbGoTop() )

//Atribui a regua, o total de registros que serao processados
oReguaProc:NTOTAL := nTotRegs

//Inicia a regua
oReguaProc:Set(0)

while EXP001_1->( !EoF() )
	
	nContador++
	oReguaProc:Set(nContador)
	cMMProcess := "SCURSO - Exportando registro "+alltrim(str(nContador))+" de "+alltrim(str(nTotRegs))
	oMMProcess:Refresh()

	if EXP001_1->( !EoF() )
			cTexto := alltrim(str(val(cEmp)))+";" //CODCOLIGADA
			cTexto += cTipCur+";" //CODTIPOCURSO
			cTexto += alltrim(EXP001_1->CODIGO)+";" //CODCURSO
			cTexto += alltrim(EXP001_1->DESCR)+";" //NOME
			cTexto += alltrim(EXP001_1->DESCR)+";"//DESCRICAO              
			cTexto += ";" //COMPLEMENTO <BRANCO>
			cTexto += ";" //CODCURINEP <BRANCO> 
			cTexto += ";" //DECRETO <BRANCO> 
			cTexto += ";" //REGCONTRATO <BRANCO>
			cTexto += ";" //CFGMATRICULA <BRANCO>
			cTexto += ";" //HABILITACAO <BRANCO>
			cTexto += ";" //CAPES <BRANCO>
			//Caso o JAH_TIPO for igual a 004  sera D = Distancia, senao sera P = Presencial
			cTexto += if((EXP001_1->TIPO = "004"),"D","P")+";" //CURPRESDIST 
			cTexto += ";" //CODMODALIDADECURSO <BRANCO>
			cTexto += ";" //ESCOLA <BRANCO>
			cTexto += "" //AREA <BRANCO>
			                                                                                		
			//Grava o arquivo TXT
			U_AExpGrArq(cArqTXT, cTexto)
	else
		//Se nao encontrou o curso na tabela JAH, gera o LOG de erro
		//Grava o arquivo de LOG
		U_AExpGrArq(cArqLOG, DToC(Date())+" - "+Time()+" - Nao foram encontrados registros na tabela JAH")
		lRet := .F. //Seta o retorno para .F. indicando que ocorreu erro
	endif
	
	EXP001_1->( dbSkip() )
end

EXP001_1->( dbCloseArea() )

Return lRet