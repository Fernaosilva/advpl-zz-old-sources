#include "TOTVS.CH"
#include "FILEIO.CH"
#include "PLSM371.CH"
#define lLinux IsSrvUnix()
#IFDEF lLinux
	#define CRLF Chr(13) + Chr(10)
#ELSE
	#define CRLF Chr(10)
#ENDIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSM371   บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณGeracao do arquivo XML de dados dos prestadores para ANS    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSM371
Local aSays     := {}
Local aButtons  := {}
Local nOpca	    := 0
Local cCadastro := STR0001//"Gera็ใo do arquivo de prestadores m้dicos - CFM"
Local cPerg     := "PLSM371"
Local lResPer   := .F. //Indica se o usuario ja (.T.) respondeu ou nao (.F.) as perguntas SX1

If !VerifAmb()
	Return Nil
EndIf

aAdd(aSays,STR0002)//"Esta rotina irแ gerar o arquivo XML com informa็๕es dos prestadores."
aAdd(aButtons, { 5,.T.,{|| Pergunte(@cPerg,.T.,STR0001,.F.), lResPer := .T.}})
aAdd(aButtons, { 1,.T.,{|| nOpca := 1, If( VldPerg(lResPer),FechaBatch(),nOpca := 0)}}) //Processamento
aAdd(aButtons, { 2,.T.,{|| FechaBatch()}})

FormBatch(cCadastro, aSays, aButtons, , 160)

If nOpca == 1
	Processa({||PLSM371PRC(;
			 /*Operadora ?*/mv_par01,;
/*Rede de Atendimento de ?*/mv_par02,;
/*Rede de Atendimento ate?*/mv_par03,;
/*Classe Rede Atendimento?*/mv_par04,;
	/*Tipo da Rede de Ate?*/mv_par05,;
/*Considera RDA bloqueado?*/mv_par06==1,;
/*Considera Esp bloqueada?*/mv_par07==1,;
	 /*Data de vinculo em?*/mv_par08,;
/*Considera Cad. Profissi?*/mv_par09==1,;
/*Profissional  Saude de ?*/mv_par10,;
/*Profissional Saude ate ?*/mv_par11,;
/*Cons. Prof. Saude Bloqu?*/mv_par12==1,;
 /*Considera CNS da Vida ?*/mv_par13==1,;
		 /*Mensagem p/ ANS*/mv_par14,;
	/*Mensagem p/ ANS cont*/mv_par15)},;
		STR0003,STR0004,.T.)//"Gera็ใo do arquivo CPM - XML","Processando..."
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldPerg  บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValida o preenchimento das perguntas de execucao da rotina  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบRetorno   ณ.T. - Tudo ok com as perguntas / .F. - Falta responder algu บฑฑ
ฑฑบ          ณma pergunta                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldPerg(lResPer)
Local lVldPerg := .T. //Indica se o preenchimento das perguntas e valido
Local cMsgInfo := STR0005 + CRLF + CRLF //"Nใo foi possํvel iniciar o processamento. Informe o(s) parโmetro(s):" Mensagem informativa das perguntas que precisam ser respondidas

If !lResPer
	MsgInfo(STR0019)//"Clique primeiro na op็ใo parโmetros!"
	Return .F.
EndIf

If Empty(mv_par01)
	cMsgInfo += STR0006 + CRLF //"Operadora"
	lVldPerg := .F.
EndIf

If Empty(mv_par03)
	cMsgInfo += STR0007 + CRLF //"Rede de Atendimento at้"
	lVldPerg := .F.
EndIf

If Empty(mv_par04)
	cMsgInfo += STR0008 + CRLF //"Classe da Rede de Atendimento"
	lVldPerg := .F.
EndIf

If mv_par09 == 1 .And. Empty(mv_par11)
	cMsgInfo += STR0009 + CRLF //"Profissional de Sa๚de at้"
	lVldPerg := .F.
EndIf

If !lVldPerg
	MsgInfo(cMsgInfo)
EndIf

Return lVldPerg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSM371PRCบAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณProcessamento da geracao do arquivo XML (CPM) para ANS      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณcCodInt - Codigo da Operadora                               บฑฑ
ฑฑบ          ณcRdaDe - Rede de atendimento de - limite inicial            บฑฑ
ฑฑบ          ณcRdaAte - Rede de atendimento ate - limite final            บฑฑ
ฑฑบ          ณcClsRda - Lista de classe da rede de atendimento            บฑฑ
ฑฑบ          ณnTpRda - Tipo da rede de atendimento PF/PJ/Ambos            บฑฑ
ฑฑบ          ณlConRdaBlq - Considera RDA bloqueado ? .T.=Sim .F.=Nao      บฑฑ
ฑฑบ          ณlConEspBlq - Consid especialidade bloqueada  .T.=Sim .F.=Naoบฑฑ
ฑฑบ          ณnCmpDtVin - Indica campo p/ informar Dt de Vinculo          บฑฑ
ฑฑบ          ณlConCadPrf - Indica se considera o cadastro de Prof BB0     บฑฑ
ฑฑบ          ณcProfSauDe - Profissional de saude de - limite inicial      บฑฑ
ฑฑบ          ณcProfSauAte - Profissional de saude ate - limite final      บฑฑ
ฑฑบ          ณlConPrfBlq - Indica se considera ou nao prof saude bloq     บฑฑ
ฑฑบ          ณlConCNSVid - Indica se busca CNS na BTS caso nao tem informaบฑฑ
ฑฑบ          ณdo no BAU/BB0                                               บฑฑ
ฑฑบ          ณcMsgANS1 - Primeira parte da mensagem enviada a ANS         บฑฑ
ฑฑบ          ณcMsgANS2 - Segunda parte da mensagem enviada a ANS          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSM371PRC(cCodInt,cRdaDe,cRdaAte,cClsRda,nTpRda,lConRdaBlq,lConEspBlq,nCmpDtVin,lConCadPrf,cProfSauDe,cProfSauAte,lConPrfBlq,lConCNSVid,cMsgANS1,cMsgANS2)
Local aDadEspe      := Array(9) //Matriz das especialidades atendidas pelo profissional
Local aAtuacao      := {"",{},{}} //Matriz dos locais de atendimento/atuacao do profissional
Local aTitulos      := {} //Matriz das titulacoes adquiridas pelo profissional
Local aFileXML      := {} //Recebe o handle[1] do arquivo e o registro da operadora[2]
Default cCodInt     := PlsIntPad()
Default cRdaDe      := Space(6)
Default cRdaAte     := "ZZZZZZ"
Default cClsRda     := "MED"
Default nTpRda      := 3
Default lConRdaBlq  := .T.
Default lConEspBlq  := .T.
Default nCmpDtVin   := 3
Default lConCadPrf  := .F.
Default cProfSauDe  := Space(6)
Default cProfSauAte := "ZZZZZZ"
Default lConPrfBlq  := .F.
Default lConCNSVid  := .F.
Default cMsgANS1    := ""
Default cMsgANS2    := ""

IniciaXML(cCodInt,cMsgANS1,cMsgANS2,@aFileXML)

//Processamentos da RDAs - BAU - !lConCadPrf
If CargaDados(cCodInt,cRdaDe,cRdaAte,cClsRda,nTpRda,lConRdaBlq,.F.)

	While !TRBB->(Eof())

		aDadEspe[1] := TRBB->NOME
		aDadEspe[2] := Iif(TRBB->SEXO == "0","M",Iif(TRBB->SEXO == "1","F",""))
		aDadEspe[3] := TRBB->NUMCR
		aDadEspe[4] := TRBB->UFCR
		aDadEspe[5] := TRBB->CPF
		aDadEspe[6] := Iif( !Empty(TRBB->CNS) , TRBB->CNS , Iif( lConCNSVid,RetornaCNS(TRBB->BAU_MATVID),"" ) )
		aDadEspe[7] := SubStr(TRBB->DATNAS,1,4) +"-"+ SubStr(TRBB->DATNAS,5,2) +"-"+ SubStr(TRBB->DATNAS,7,2)
		aDadEspe[8] := TRBB->EMAIL
		aDadEspe[9] := TRBB->FONE

		Do Case
			Case nCmpDtVin == 1
				aAtuacao[1] := TRBB->BAU_DTINCL //Dt. Inclusao
			Case nCmpDtVin == 2
				aAtuacao[1] := TRBB->BAU_DTINSE //Dt Ini Serv
			Case nCmpDtVin == 3
				aAtuacao[1] := TRBB->BAU_DTINCL //Dt Ini Contr
			Otherwise
				aAtuacao[1] := TRBB->BAU_DTINCL //Dt. Inclusao
		EndCase		
		aAtuacao[1] := SubStr(aAtuacao[1],1,4) +"-"+ SubStr(aAtuacao[1],5,2) +"-"+ SubStr(aAtuacao[1],7,2)

		//Vou atualizar aAtuacao com os locais de atendimento da RDA
		aTmp := RetAtuEsp(TRBB->BAU_CODIGO,lConEspBlq)
		aAtuacao[2] := aTmp[1]
		aAtuacao[3] := aTmp[2]

		//Vou atualizar aTitulos com os titulos obtidos pelo RDA
		aTitulos := RetTitulos(TRBB->BAU_CODIGO)

		EscreveXML(aDadEspe,aAtuacao,aTitulos,aFileXML)

		aTmp := {}
		aAtuacao := {"",{},{}}
		aDadEspe := Array(9)

		TRBB->(dbSkip())

	EndDo

EndIf
TRBB->(dbCloseArea())

//Processamentos dos Profissionais - BB0 - lConCadPrf
If lConCadPrf 

	If CargaDados(cCodInt,cRdaDe,cRdaAte,cClsRda,nTpRda,lConRdaBlq,lConCadPrf,cProfSauDe,cProfSauAte)

		While !TRBB->(Eof())

			aDadEspe[1] := TRBB->NOME
			aDadEspe[2] := Iif(TRBB->SEXO == "0","M",Iif(TRBB->SEXO == "1","F",""))
			aDadEspe[3] := Iif(!Empty(TRBB->CNS),TRBB->CNS,"")
			aDadEspe[4] := TRBB->NUMCR
			aDadEspe[5] := TRBB->UFCR
			aDadEspe[6] := TRBB->CNS
			aDadEspe[7] := TRBB->DATNAS
			aDadEspe[8] := TRBB->EMAIL
			aDadEspe[9] := TRBB->FONE

			//Vou atualizar aAtuacao com o clinica medica e endereco do profissional
			aAtuacao[1] := SubStr(TRBB->BB0_DATVIN,1,4) +"-"+ SubStr(TRBB->BB0_DATVIN,5,2) +"-"+ SubStr(TRBB->BB0_DATVIN,7,2)
			aAtuacao[2] := {"16"}
			aAtuacao[3] := {{TRBB->ENDERE,TRBB->NUM,TRBB->COMPL,TRBB->CIDADE,TRBB->UF}}

			//Vou atualizar aTitulos com clinica medica
			aTitulos := {{"18",0,"",0,""}}
		
			EscreveXML(aDadEspe,aAtuacao,aTitulos,aFileXML)

			aTmp := {}
			aAtuacao := {"",{},{}}
			aDadEspe := Array(9)

			TRBB->(dbSkip())

		EndDo

	EndIf
	TRBB->(dbCloseArea())

EndIf

EncerraXML(aFileXML)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCargaDadosบAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณCria a area de trabalho com os dados dos RDA / Profissional บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณcCodInt - Codigo da Operadora                               บฑฑ
ฑฑบ          ณcRdaDe - Rede de atendimento de - limite inicial            บฑฑ
ฑฑบ          ณcRdaAte - Rede de atendimento ate - limite final            บฑฑ
ฑฑบ          ณcClsRda - Lista de classe da rede de atendimento            บฑฑ
ฑฑบ          ณnTpRda - Tipo da rede de atendimento PF/PJ/Ambos            บฑฑ
ฑฑบ          ณlConRdaBlq - Considera RDA bloqueado ? .T.=Sim .F.=Nao      บฑฑ
ฑฑบ          ณlConEspBlq - Consid especialidade bloqueada  .T.=Sim .F.=Naoบฑฑ
ฑฑบ          |cProfSauDe - Profissional de saude de - limite inicial      บฑฑ
ฑฑบ          |cProfSauAte - Profissional de saude ate - limite final      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CargaDados(cCodInt,cRdaDe,cRdaAte,cClsRda,nTpRda,lConRdaBlq,lConCadPrf,cProfSauDe,cProfSauAte)
Local cSqlDados := ""
Local lTemDados := .F. //Indica se o resultado da query retornou algum registro

If lConCadPrf

	cSqlDados := "SELECT BB0_NOME NOME, BB0_SEXO SEXO, BB0_NUMCR NUMCR, BB0_ESTADO UFCR, BB0_CGC CPF, BB0_NRCRNA CNS, BB0_DATNAS DATNAS, BB0_EMAIL EMAIL, BB0_TEL FONE, BB0_DATVIN, BB0_ENDERE ENDERE, "
	cSqlDados += " BB0_NUMERO NUM, BB0_COMPLE COMPL, BB0_CIDADE CIDADE, BB0_UF UF FROM " + RetSqlName("BB0") + " WHERE BB0_FILIAL = '" + xFilial("BB0") + "' "
	cSqlDados += " AND BB0_CODIGO BETWEEN '" + cProfSauDe + "' AND '" + cProfSauAte + "' AND BB0_CODOPE = '" + cCodInt + "' AND BB0_VINC = '2'" //Profissional vinculado com BAU e enviado na carga do BAU
	cSqlDados += " AND D_E_L_E_T_ <> '*'"

Else

	cSqlDados := "SELECT BAU_CODIGO, BAU_NOME NOME, BAU_SEXO SEXO, BAU_CONREG NUMCR, BAU_ESTCR UFCR, BAU_CPFCGC CPF, BAU_NASFUN DATNAS, BAU_EMAIL EMAIL, BAU_TEL FONE, BAU_DTINSE, BAU_DTINCL, BAU_DTINCT, "
	cSqlDados += " BAU_NRCRNA CNS, BAU_MATVID,BAU_END ENDERE, BAU_NUMERO NUM, BAU_COMPL COMPL, BAU_MUN CIDADE, BAU_EST UF FROM " + RetSqlName("BAU") + " WHERE BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSqlDados += " AND BAU_CODIGO BETWEEN '" + cRdaDe + "' AND '" + cRdaAte + "'"
	If !Empty(cClsRda)//Filtra classes das RDAs
		cClsRda := "'" + StrTran(AllTrim(cClsRda),",","','",1) + "'"
		cSqlDados += " AND BAU_TIPPRE IN (" + cClsRda + ") "
	EndIf
	If nTpRda != 3//Tipo de RDA 1=F,2=J,3=Ambas
		cSqlDados += " AND BAU_TIPPE = '" + Iif(nTpRda == 1,"F","J") + "'"
	EndIf
	If !lConRdaBlq //Nao considera RDAs com bloqueio
		cSqlDados += " AND BAU_DATBLO = ' '"
	EndIf
	cSqlDados += " AND D_E_L_E_T_ <> '*'"

EndIf

cSqlDados := ChangeQuery(cSqlDados)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlDados),"TRBB",.F.,.T.)

If TRBB->(Eof())
	lTemDados := .F.
Else
	lTemDados := .T.
EndIf

Return lTemDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetornaCNSบAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRetorna CNS (BTS_NRCRNA) do cadastro de Vidas               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametro ณMatricula da Vida(BTS) vinculada ao profissional(B??_MATVID)บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบRetorno   ณCNS da Vida - BTS_NRCRNA                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetornaCNS(cMatVida)
Local cRetCNS    := ""
Local cSqlCNS    := ""
Default cMatVida := ""

cSqlCNS := "SELECT BTS_NRCRNA FROM " + RetSqlName("BTS") + " WHERE BTS_FILIAL = '" + xFilial("BTS") + "' AND BTS_MATVID = '" + cMatVida + "' AND D_E_L_E_T_<>'*'"
cSqlCNS := ChangeQuery(cSqlCNS)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlCNS),"TRBCNS",.F.,.T.)

If !TRBCNS->(Eof())
	cRetCNS := TRBCNS->BTS_NRCRNA
EndIf

TRBCNS->(dbCloseArea())

Return cRetCNS

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerifAmb บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se o ambiente necessita de atualizacao             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบRetorno   ณSe .T. - Todos os campos novos necessarios foram criados    บฑฑ
ฑฑบ          ณSe .F. - Falta rodar o compatibilizador                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerifAmb()
Local lAmbOk := .T.

If BAU->(FieldPos("BAU_NRCRNA")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BB0->(FieldPos("BB0_NRCRNA")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BB0->(FieldPos("BB0_EMAIL")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BB0->(FieldPos("BB0_TEL")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BB0->(FieldPos("BB0_DATVIN")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BAQ->(FieldPos("BAQ_ESPCFM")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BLJ->(FieldPos("BLJ_CODTIT")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BLJ->(FieldPos("BLJ_DESTIT")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BLJ->(FieldPos("BLJ_ORGREG")) <= 0
	lAmbOk := .F.
EndIf

If lAmbOk .And. BAU->(FieldPos("BAU_MATVID")) <= 0
	lAmbOk := .F.
EndIf

If !lAmbOk
	MsgInfo(STR0010)//"Ambiente necessita de atualiza็ใo. Execute o compatibilizador UPDPLS0W."
EndIf

Return lAmbOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEscreveXMLบAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณEscreve no arquivo XML (CPM) as informacoes do profissional บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณaDadEspe[1] - Nome                                          บฑฑ
ฑฑบ          ณaDadEspe[2] - Sexo M/F                                      บฑฑ
ฑฑบ          ณaDadEspe[3] - Numero de registro no conselho                บฑฑ
ฑฑบ          ณaDadEspe[4] - Estado de registro do conselho                บฑฑ
ฑฑบ          ณaDadEspe[5] - CPF                                           บฑฑ
ฑฑบ          ณaDadEspe[6] - CNS - Cartao Nacional de Saude                บฑฑ
ฑฑบ          ณaDadEspe[7] - Data de nascimento                            บฑฑ
ฑฑบ          ณaDadEspe[8] - E-mail                                        บฑฑ
ฑฑบ          ณaDadEspe[9] - Telefone                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณaAtuacao[1] - Data de vinculo com a operadora               บฑฑ
ฑฑบ          ณaAtuacao[2,nFor] - Lista de codigos das especialidade CFM   บฑฑ
ฑฑบ          ณaAtuacao[3,nFor,1] - Nome do logradouro                     บฑฑ
ฑฑบ          ณaAtuacao[3,nFor,2] - Numero do logradouro                   บฑฑ
ฑฑบ          ณaAtuacao[3,nFor,3] - Complemento do endereco                บฑฑ
ฑฑบ          ณaAtuacao[3,nFor,4] - Nome do municipio                      บฑฑ
ฑฑบ          ณaAtuacao[3,nFor,5] - Sigla do estado                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณaTitulos[nFor,1] - Codigo da titulacao de acordo com CFM    บฑฑ
ฑฑบ          ณaTitulos[nFor,2] - Obtencao via AMB ? 1=Sim; 0=Nao          บฑฑ
ฑฑบ          ณaTitulos[nFor,3] - Data de obtencao via AMB aaaa-mm-dd      บฑฑ
ฑฑบ          ณaTitulos[nFor,4] - Obtencao via CNRM ? 1=Sim; 0=Nao         บฑฑ
ฑฑบ          ณaTitulos[nFor,5] - Data de obtencao via CNRM aaa-mm-dd      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณaFileXML[1] - Handle do arquivo XML (CPM) criado            บฑฑ
ฑฑบ          ณaFileXML[2] - Registro da operadora - BA0_SUSEP             บฑฑ
ฑฑบ          ณaFileXML[3] - Nome do arquivo .cpm gerado no servidor       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EscreveXML(aDadEspe,aAtuacao,aTitulos,aFileXML)
Local nFor := 0 //Indice para o For Next

A371Tag(4,"especialista","",.T.,.F.,.T.,aFileXML[1])

/* Dados especialista - inicio */
A371Tag(6,"dadosEspecialista","",.T.,.F.,.T.,aFileXML[1])
A371Tag(8,"nome",aDadEspe[1],.T.,.T.,.T.,aFileXML[1])
A371Tag(8,"sexo",aDadEspe[2],.T.,.T.,.T.,aFileXML[1])
A371Tag(10,"crm","",.T.,.F.,.T.,aFileXML[1])
A371Tag(12,"numero",aDadEspe[3],.T.,.T.,.T.,aFileXML[1])
A371Tag(12,"uf",aDadEspe[4],.T.,.T.,.T.,aFileXML[1])
A371Tag(10,"crm","",.F.,.T.,.T.,aFileXML[1])
A371Tag(8,"cpf",aDadEspe[5],.T.,.T.,.T.,aFileXML[1])
A371Tag(8,"cns",aDadEspe[6],.T.,.T.,.T.,aFileXML[1])
A371Tag(8,"dataNascimento",aDadEspe[7],.T.,.T.,.T.,aFileXML[1])
A371Tag(8,"email",aDadEspe[8],.T.,.T.,.T.,aFileXML[1])
A371Tag(8,"telefone",aDadEspe[9],.T.,.T.,.T.,aFileXML[1])
A371Tag(6,"dadosEspecialista","",.F.,.T.,.T.,aFileXML[1])
/* Dados especialista - termino */

/* Dados atuacao - inicio */
A371Tag(6,"dadosAtuacao","",.T.,.F.,.T.,aFileXML[1])
A371Tag(8,"dataVinculoOperadora",aAtuacao[1],.T.,.T.,.T.,aFileXML[1])
A371Tag(8,"especialidades","",.T.,.F.,.T.,aFileXML[1])

For nFor := 1 To Len(aAtuacao[2]) //Especialidades

	A371Tag(10,"especialidade",Str(Val(aAtuacao[2,nFor])),.T.,.T.,.T.,aFileXML[1])

Next nFor

A371Tag(8,"especialidades","",.F.,.T.,.T.,aFileXML[1])
A371Tag(8,"consultorios","",.T.,.F.,.T.,aFileXML[1])

For nFor := 1 To Len(aAtuacao[3]) //Consultorios

	A371Tag(10,"consultorio","",.T.,.F.,.T.,aFileXML[1])
	A371Tag(12,"logradouro",aAtuacao[3,nFor,1],.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"numero",aAtuacao[3,nFor,2],.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"complemento",aAtuacao[3,nFor,3],.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"municipio",aAtuacao[3,nFor,4],.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"uf",aAtuacao[3,nFor,5],.T.,.T.,.T.,aFileXML[1])
	A371Tag(10,"consultorio","",.F.,.T.,.T.,aFileXML[1])

Next nFor

A371Tag(8,"consultorios","",.F.,.T.,.T.,aFileXML[1])
A371Tag(6,"dadosAtuacao","",.F.,.T.,.T.,aFileXML[1])
/* Dados atuacao - termino */

/* Dados titulos - inicio */
A371Tag(6,"dadosTitulacao","",.T.,.F.,.T.,aFileXML[1])
A371Tag(8,"titulacoes","",.T.,.F.,.T.,aFileXML[1])

For nFor := 1 To Len(aTitulos) //Titulos

	A371Tag(10,"titulacao","",.T.,.F.,.T.,aFileXML[1])
	A371Tag(12,"titulo",Str(Val(aTitulos[nFor,1])),.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"obtencaoViaAMB",Str(aTitulos[nFor,2]),.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"dataObtencaoAMB",aTitulos[nFor,3],.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"obtencaoViaCNRM",Str(aTitulos[nFor,4]),.T.,.T.,.T.,aFileXML[1])
	A371Tag(12,"dataObtencaoCNRM",aTitulos[nFor,5],.T.,.T.,.T.,aFileXML[1])
	A371Tag(10,"titulacao","",.F.,.T.,.T.,aFileXML[1])

Next nFor

A371Tag(8,"titulacoes","",.F.,.T.,.T.,aFileXML[1])
A371Tag(6,"dadosTitulacao","",.F.,.T.,.T.,aFileXML[1])
/* Dados titulos - termino */

A371Tag(4,"especialista","",.F.,.T.,.T.,aFileXML[1])

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CriaXML  บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria o arquivo fisico e grava o cabecalho do XML           บฑฑ
ฑฑบ          ณ Retorna o handle do arquivo criado, o registro da operadoraบฑฑ
ฑฑบ          ณ na ANS (BA0_SUSEP) e o nome do arquivo no servidor         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณcCodInt - Codigo da Operadora                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบRetorno   ณaFileXML[1] - Handle do arquivo XML (CPM) criado            บฑฑ
ฑฑบ          ณaFileXML[2] - Registro da operadora - BA0_SUSEP             บฑฑ
ฑฑบ          ณaFileXML[3] - Nome do arquivo .cpm gerado no servidor       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaXML(cCodInt)
Local cNomeArq := "_cadastro_prestadores.cpm" //Nome do arquivo a ser criado
Local nNomeArq := 0 //Handle do arquivo a ser criado

//Vou pegar o numero de registro da operadora para o nome do arquivo
dbSelectArea("BA0")
BA0->(dbSetOrder(1))
If BA0->(dbSeek(xFilial("BA0")+cCodInt))
	cNomeArq := AllTrim(BA0->BA0_SUSEP) + cNomeArq
EndIf
BA0->(dbCloseArea())

nNomeArq := FCreate(cNomeArq,0,,.F.)

If nNomeArq > 0 //Vou gravar o cabecalho
	FWrite(nNomeArq,'<?xml version="1.0" encoding="UTF-8"?>' + CRLF)
Else
	MsgInfo(STR0011 + cNomeArq)//"Nใo foi possํvel gravar o arquivo de dados "
	Return nNomeArq
EndIf

Return {nNomeArq,SubStr(cNomeArq,1,6),cNomeArq} //Retorno o handle do arquivo criado a ser passado para as funcoes de escrita e o registro da operadora

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetAtuEsp บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna um array com as especialidades e os locais de atua บฑฑ
ฑฑบ          ณ cao da RDA                                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณ cCodRda    - Codigo do profissional (BAU_CODIGO)           บฑฑ
ฑฑบ          ณ lConEspBlq - Indica se considera .T. ou nao .F. especialidaบฑฑ
ฑฑบ          ณ bloqueada para a RDA                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบRetorno   ณ aAtuacao[1,nFor]   - Especialidade CFM                     บฑฑ
ฑฑบ          ณ aAtuacao[2,nFor,1] - Endereco                              บฑฑ
ฑฑบ          ณ aAtuacao[2,nFor,2] - Numero                                บฑฑ
ฑฑบ          ณ aAtuacao[2,nFor,3] - Complemento                           บฑฑ
ฑฑบ          ณ aAtuacao[2,nFor,4] - Cidade                                บฑฑ
ฑฑบ          ณ aAtuacao[2,nFor,5] - UF                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetAtuEsp(cCodRda,lConEspBlq)
Local aAtuacao := {{},{}}
Local cSqlAtEs := ""

/*Na primeira posicao da matriz vou adicionar as especialidades*/

cSqlAtEs := "SELECT BAQ_ESPCFM, BBF_DATBLO FROM " + RetSqlName("BBF") + " , " + RetSqlName("BAQ") + " WHERE BBF_FILIAL = '" + xFilial("BBF") + "'"
cSqlAtEs += " AND BBF_FILIAL = BAQ_FILIAL AND BBF_CODESP = BAQ_CODINT+BAQ_CODESP AND BBF_CODIGO = '" + cCodRda + "'"
cSqlAtEs += " AND " + RetSqlName("BBF") + ".D_E_L_E_T_<>'*' AND " + RetSqlName("BAQ") + ".D_E_L_E_T_<>'*'"

cSqlAtEs := ChangeQuery(cSqlAtEs)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlAtEs),"TRBAE",.F.,.T.)

If TRBAE->(Eof())
	aAdd(aAtuacao[1],"16") //Se a RDA nao possui especialidade cadastrada, assumo que tem clinica medica
Else

	While !TRBAE->(Eof())

		If !lConEspBlq .And. !Empty(TRBAE->BBF_DATBLO) //Nao considero especialidade com data de bloqueio
			TRBAE->(dbSkip())
			Loop
		EndIf

		If !Empty(TRBAE->BAQ_ESPCFM)
	    	aAdd(aAtuacao[1],TRBAE->BAQ_ESPCFM) //Vou adicionar todos os codigos de especialidades cadastradas na RDA
		EndIf

		TRBAE->(dbSkip())

	EndDo

EndIf
TRBAE->(dbCloseArea())

/* Na segunda posicao da matriz vou adicionar os locais de atendimento */

cSqlAtEs := "SELECT BB8_END, BB8_NR_END, BB8_COMEND, BB8_MUN, BB8_EST FROM " + RetSqlName("BB8") + " WHERE BB8_FILIAL = '" + xFilial("BB8") + "' "
cSqlAtEs += " AND BB8_CODIGO='" + cCodRda + "' AND D_E_L_E_T_<>'*'"

cSqlAtEs := ChangeQuery(cSqlAtEs)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlAtEs),"TRBAE",.F.,.T.)

If TRBAE->(Eof()) //Nao tenho nenhum local de atendimento cadastrado
	aAdd(aAtuacao[2],{TRBB->ENDERE,TRBB->NUM,TRBB->COMPL,TRBB->CIDADE,TRBB->UF})//Envio o endereco da RDA
Else

	While !TRBAE->(Eof())
		//Monto a matriz de locais de atendimento / consultorios
		aAdd(aAtuacao[2],{TRBAE->BB8_END,TRBAE->BB8_NR_END,TRBAE->BB8_COMEND,TRBAE->BB8_MUN,TRBAE->BB8_EST})
		TRBAE->(dbSkip())
	EndDo

EndIf

TRBAE->(dbCloseArea())

Return aAtuacao

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetTitulosบAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna um array com a formacao profissional(titulos) adquiบฑฑ
ฑฑบ          ณ ridos pelo RDA                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณ cCodRda - Codigo do profissional (BAU_CODIGO)              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบRetorno   ณ aTitulos[nFor,1] - Codigo do titulo                        บฑฑ
ฑฑบ          ณ aTitulos[nFor,2] - Reconhecido pela AMB, 1=Sim,0=Nao       บฑฑ
ฑฑบ          ณ aTitulos[nFor,3] - Data de conclusao da titulacao          บฑฑ
ฑฑบ          ณ aTitulos[nFor,4] - Reconhecido pela CNRM, 1=Sim,0=Nao      บฑฑ
ฑฑบ          ณ aTitulos[nFor,5] - Data de conclusao da titulacao          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetTitulos(cCodRda)
Local aTitulos := {}
Local cSqlTits := "SELECT BLJ_CODTIT, BLJ_ORGREG, BLJ_DATFIN FROM " + RetSqlName("BLJ") + " WHERE BLJ_FILIAL='" + xFilial("BLJ") + "' AND BLJ_CODIGO='" + cCodRda + "' AND BLJ_ORGREG IN ('1','2') AND D_E_L_E_T_<>'*'"

cSqlTits := ChangeQuery(cSqlTits)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlTits),"TRBT",.F.,.T.)

If TRBT->(Eof())
	aTitulos := {{"18",0,,0,}} //Quando nao econtro formacao profissional assumo que ele so tem clinica medica
Else

	While !TRBT->(Eof())

		If TRBT->BLJ_ORGREG == "1" //Titulacao reconhecida pela AMB
			aAdd(aTitulos,{TRBT->BLJ_CODTIT,1,SubStr(TRBT->BLJ_DATFIN,1,4)+"-"+SubStr(TRBT->BLJ_DATFIN,5,2)+"-"+SubStr(TRBT->BLJ_DATFIN,7,2),0,""})
		ElseIf TRBT->BLJ_ORGREG == "2" //Titulacao reconhecida pela CNRM
			aAdd(aTitulos,{TRBT->BLJ_CODTIT,0,"",1,SubStr(TRBT->BLJ_DATFIN,1,4)+"-"+SubStr(TRBT->BLJ_DATFIN,5,2)+"-"+SubStr(TRBT->BLJ_DATFIN,7,2)})
		EndIf
		TRBT->(dbSkip())

	EndDo

EndIf

TRBT->(dbCloseArea())

Return aTitulos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ A371Tag  บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao criada para escrever tag, conteudo e identar o xml  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณnSpc - Quantidade de espacos para identar o arquivo XML     บฑฑ
ฑฑบ          ณcTag - Nome da tag a ser gravada no arquivo                 บฑฑ
ฑฑบ          ณcVal - Valor da tag a ser gravada                           บฑฑ
ฑฑบ          ณlIni - Indica se deve inicializar a tag <tag>               บฑฑ
ฑฑบ          ณlFin - Indiga se deve finalizar a tag </tag>                บฑฑ
ฑฑบ          ณlPerNul - Indica se essa tag permite valor nulo, tag nao    บฑฑ
ฑฑบ          ณobrigatoria                                                 บฑฑ
ฑฑบ          ณnNomeArq - handle do arquivo a ser gravado                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A371Tag(nSpc,cTag,cVal,lIni,lFin,lPerNul,nNomeArq)
Local cRetTag    := "" // String a ser gravada no arquivo texto
Default nSpc     := 0
Default cTag     := ""
Default cVal     := ""
Default lIni     := .T.
Default lFin     := .F.
Default lPerNul  := .F.
Default nNomeArq := 0

If !Empty(cVal) .Or. lPerNul //Se o valor nao for vazio, ou e permitido nulo

	If lIni // Inicializa a tag ?
		cRetTag += '<' + cTag + '>'
		cRetTag += AllTrim(cVal)
	EndIf

	If lFin // Finaliza a tag ?
		cRetTag += '</' + cTag + '>'
	EndIf

	cRetTag := Space(nSpc) + cRetTag + CRLF // Identa o arquivo

	If nNomeArq > 0 // Escreve conteudo da tag no arquivo
		FWrite(nNomeArq,cRetTag)
	EndIf

EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIniciaXML บAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria o arquivo xml e escreve o cabecalho                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณcCodInt - Codigo da Operadora                               บฑฑ
ฑฑบ          ณcMsgANS1 - Primeira parte da mensagem a ser enviada para ANSบฑฑ
ฑฑบ          ณcMsgANS2 - Segunda parte da mensagem a ser enviada para ANS บฑฑ
ฑฑบ          ณaFileXML[1] - Handle do arquivo XML (CPM) criado            บฑฑ
ฑฑบ          ณaFileXML[2] - Registro da operadora - BA0_SUSEP             บฑฑ
ฑฑบ          ณaFileXML[3] - Nome do arquivo .cpm gerado no servidor       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function IniciaXML(cCodInt,cMsgANS1,cMsgANS2,aFileXML)
Local cData := SubStr(DTOS(dDataBase),1,4) +"-"+ SubStr(DTOS(dDataBase),5,2) +"-"+ SubStr(DTOS(dDataBase),7,2)

aFileXML := CriaXML(cCodInt)

A371Tag(0,"cpm","",.T.,.F.,.T.,aFileXML[1])

/* Cabecalho - inicio */
A371Tag(2,"operadora","",.T.,.F.,.T.,aFileXML[1])
A371Tag(4,"registroANS",aFileXML[2],.T.,.T.,.T.,aFileXML[1])
A371Tag(4,"mensagemParaANS",AllTrim(cMsgANS1)+" "+AllTrim(cMsgANS2),.T.,.T.,.T.,aFileXML[1])
A371Tag(4,"data",cData,.T.,.T.,.T.,aFileXML[1])
A371Tag(2,"operadora","",.F.,.T.,.T.,aFileXML[1])
/* Cabecalho - termino */

A371Tag(2,"especialistas","",.T.,.F.,.T.,aFileXML[1])

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEncerraXMLบAutor  ณ TOTVS S/A          บ Data ณ  13/05/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณEscreve o rodape, fecha o arquivo xml e permite salvar localบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบParametrosณaFileXML[1] - Handle do arquivo XML (CPM) criado            บฑฑ
ฑฑบ          ณaFileXML[2] - Registro da operadora - BA0_SUSEP             บฑฑ
ฑฑบ          ณaFileXML[3] - Nome do arquivo .cpm gerado no servidor       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EncerraXML(aFileXML)
Local cDestino := "" //Local informado pelo usuario para copiar o arquivo gerado no servidor

A371Tag(2,"especialistas","",.F.,.T.,.T.,aFileXML[1])
A371Tag(0,"cpm","",.F.,.T.,.T.,aFileXML[1])
FClose(aFileXML[1])

If MsgNoYes(STR0012 + CRLF + STR0013) //"Gerado o arquivo .cpm no servidor." + CRLF + "Deseja informar um local para gravar o arquivo ?"
	cDestino := cGetFile("",STR0014,0,"*.*",.T.,GETF_LOCALHARD+GETF_RETDIRECTORY,.F.,.T.)//"Selecione um diret๓rio"
	If !Empty(cDestino)
		If !CpyS2T(aFileXML[3],cDestino,.F.)
			MsgInfo(STR0015,STR0016)//"Nใo foi possํvel salvar o arquivo no diret๓rio destino.","Aviso"
		Else
			MsgInfo(STR0017 + aFileXML[3] + STR0018 + cDestino,STR0016)//"Arquivo '","' disponํvel em: ","Aviso"
		EndIf
	EndIf
EndIf

Return Nil