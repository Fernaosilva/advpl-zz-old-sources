#INCLUDE "PROTHEUS.CH"

STATIC cBDname	:= Upper( TCGetDB() )
STATIC aInfoGrpE:= FWArrFilAtu()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ fEfdS1330   บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros do evento S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ cPerIni   - Periodo inicial para geracao dos eventos                                บฑฑ
ฑฑบ           ณ cPerFim   - Periodo final para geracao dos eventos                                  บฑฑ
ฑฑบ           ณ aArrayFil - Array com as filiais selecionadas em tela                               บฑฑ
ฑฑบ           ณ lRetific  - Integracao retificadora                                                 บฑฑ
ฑฑบ           ณ lIndic13  - Integracao tipo de folha 13/Normal                                      บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ GPEM034 - Tela chamadora das rotinas periodicas - eSocial                           บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function fEfdS1330(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

MATS1330(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ MATS1330    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros do evento S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ cPerIni   - Periodo inicial para geracao dos eventos                                บฑฑ
ฑฑบ           ณ cPerFim   - Periodo final para geracao dos eventos                                  บฑฑ
ฑฑบ           ณ aArrayFil - Array com as filiais selecionadas em tela                               บฑฑ
ฑฑบ           ณ lRetific  - Integracao retificadora                                                 บฑฑ
ฑฑบ           ณ lIndic13  - Integracao tipo de folha 13/Normal                                      บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ GPEM034 - Tela chamadora das rotinas periodicas - eSocial                           บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function MATS1330X(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
// Funcao utilizada para abertura de interface com perguntes e log de processo, por enquanto nao sera necessaria

Local oProcess	 := Nil
Local cPerg		 := "GPEM034"
Local aArea		 := GetArea()
Local aTitle	 := {}
Local bProcesso	 := {|oSelf| MatSocPro(oSelf, aTitle, cPerg, lConsolid, aFilSM0)}
Local cCadastro	 := OemToAnsi("Monitoramento de eventos das integra็๕es com TAF e gera็ใo de logs gerados nos processos")
Local lConsolid := .F.
Local aFilSM0	:= {}

Static lEfd := If( cPaisLoc == 'BRA', FEsocialOK(), .F. )	//Statics com carga devido ao acesso via outros modulos destas variaveis

If lEfd
	//Verifica se consolidado ou descentralizado
	fGp23Cons(aFilSM0)//lConsolid := fGp23Cons()	
	
	//Adiciona titulo para Log
	Aadd(aTitle, OemToAnsi("Monitoramento Envio de Eventos - TAF")) //##"Monitoramento Envio de Eventos - TAF" 
	
	//Ajusta Perguntas
	Pergunte(cPerg, .F.)
	
	oProcess := tNewProcess():New(cPerg, OemToAnsi("Envio de Eventos - TAF"), bProcesso, cCadastro,,,,,, .T., .T.) //##"Envio de Eventos - TAF" 
Else
	MsgAlert( OemToAnsi("Os campos disponibilizados pelo compatibilizador eSocial versใo 1.1, nใo encontramos no ambiente em uso.")+" "+ OemToAnsi("Assim esta rotina nใo poderแ ser utilizada.")+" "+ OemToAnsi("Entre em contato com o Administrador do Sistema."),OemToAnsi("Atencao")) //"Os campos disponibilizados pelo compatibilizador eSocial versใo 1.1, nใo encontramos no ambiente em uso."##"Assim esta rotina nใo poderแ ser utilizada."##"Entre em contato com o Administrador do Sistema."##Atencao			 
EndIf	

RestArea(aArea)

Return()



Static Function MatSocPro(oProcess, aTitle, cPerg, lConsolid, aFilSM0)
Local dDataRef := dDataBase//MV_PAR01 //Data de Referencia
Local cTabelas := MV_PAR02 //Tabelas 
Local nOpca    := MV_PAR03 //Opcao de Processamento
Local cMesAno  := STRZERO(MONTH(dDataRef), 2) + STRZERO(YEAR(dDataRef), 4)
Local aLogProc := {}

oProcess:SaveLog(OemToAnsi("Inicio do processamento")) //

//Evento 1330

MATS1330(cMesAno, oProcess, nOpca, aLogProc, lConsolid, aFilSM0)

Return


Static Function FEsocialOK()
Local lRet := .F.
dbSelectArea("SX2")
SX2->(DbSetorder(1))

If SX2->(dbSeek("SON"))  
	lRet := .T.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ MATS1330    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros do evento S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ cPerIni   - Periodo inicial para geracao dos eventos                                บฑฑ
ฑฑบ           ณ cPerFim   - Periodo final para geracao dos eventos                                  บฑฑ
ฑฑบ           ณ aArrayFil - Array com as filiais selecionadas em tela                               บฑฑ
ฑฑบ           ณ lRetific  - Integracao retificadora                                                 บฑฑ
ฑฑบ           ณ lIndic13  - Integracao tipo de folha 13/Normal                                      บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ GPEM034 - Tela chamadora das rotinas periodicas - eSocial                           บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function MATS1330(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

Local cMsgLog := ""
Local aLogs := {}
Local aFilInTaf := {}
Local dDataIni	:= CTOD( "  /  /  " )
Local dDataAux	:= CTOD( "  /  /  " )
Local dDataFim	:= CTOD( "  /  /  " )
Local nUltDia := 0

Local cNomeLog	:= "MATS1310"+Dtos(dDataBase)
Local cIndApura := IIF(lIndic13,"2","1")

//variaveis para integracao com o TAF
Local aChave  := {}
Local oModel  := Nil
Local aIncons := {}     
Local cFilEnv := ""
Local nJ
Local nI
Local nOpc := 3
Local aReturn := {}
Local cDataIni := ""
Local cDataFim := ""


Local cCodFilE	:= ""
Local cCodFilC	:= ""

Static lEfd := If( cPaisLoc == 'BRA', FEsocialOK(), .F. )	//Statics com carga devido ao acesso via outros modulos destas variaveis

//Cria periodos 
dDataIni := CTOD("01/"+Substr(cPerIni,1,2) + "/" +Substr(cPerIni,3,4))
dDataAux := CTOD("01/"+Substr(cPerFim,1,2) + "/" +Substr(cPerFim,3,4))
nUltDia := f_UltDia(dDataAux)   //Ultimo dia do Mes            
dDataFim := CTOD(StrZero(nUltDia,2)+"/"+Substr(cPerFim,1,2)+"/"+Substr(cPerFim,3,4))
cDataIni := DTOS(dDataIni)
cDataFim := DTOS(dDataFim)

// Verificacao se filial para envio ao TAF e consolidada ou descentralizada
// aFilInTaf - Array com filiais consolidadas
// aArrayFil - Array com filiais selecionadas no extrator
fGp23Cons(aFilInTaf, aArrayFil)	

If lEfd
	For nI := 1 To Len(aArrayFil)

		// Executa query para busca de notas emitidas no periodo informado
		aReturn := M1330QRY(cDataIni, cDataFim, aArrayFil[nI], aFilInTaf[nI,3])

		// Efetua gravacao do modelo de dados no TAF
		If Len(aReturn) > 0
			//Tratamento para filial de envio
			cFilEnv := fTafGetFil(aArrayFil[nI], aIncons)

			M1330GRV(cIndApura, cCompete, nOpc, cFilEnv, aReturn)
		Else
			cMsgLog := OemToAnsi("Nใo foram encontratos registros referentes ao evento S1330 no perํodo informado.")
			aAdd(aLogs, cMsgLog)
		EndIf

	Next nI
Else
	cMsgLog := OemToAnsi("Os campos disponibilizados pelo compatibilizador eSocial versใo 1.1 nใo foram encontrados no ambiente em uso.")
	aAdd(aLogs, cMsgLog)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ M1330QRY    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Query registros S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial     บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ cPerIni   - Periodo inicial para geracao dos eventos                                บฑฑ
ฑฑบ           ณ cPerFim   - Periodo final para geracao dos eventos                                  บฑฑ
ฑฑบ           ณ aArrayFil - Array com as filiais selecionadas em tela                               บฑฑ
ฑฑบ           ณ lRetific  - Integracao retificadora                                                 บฑฑ
ฑฑบ           ณ lIndic13  - Integracao tipo de folha 13/Normal                                      บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1330 - S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial          บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1330QRY(cDataIni, cDataFim, cEstab, aFilsTAF)

Local aSm0		:= FWLoadSM0()
Local aTerceiros:= {}
Local aTotal	:= Array(7)
Local aTitulos	:= Array(25)
Local aReturn	:= {}
Local aStru		:= SF1->(dbStruct())   
Local nTamEmp	:= Len(FWSM0Layout(,1))
Local nTamUn	:= Len(FWSM0Layout(,2))
Local nTamFil	:= Len(FWSM0Layout(,3))
Local nPosFil	:= ASCan(aSm0,{|x| x[SM0_CODFIL] == cEstab })
Local nTotVret	:= 0
Local nTotVlAd	:= 0
Local nJ		:= 0
Local nX		:= 0
Local nVlrBruto	:= 0
Local nPos		:= 0
Local cQuery	:= ""
Local cTpInsc	:= "1"
Local cInscEstab:= aSm0[nPosFil][SM0_CGC]
Local cTamComp	:= cValToChar(nTamEmp+nTamUn)
Local cQuery	:= ""
Local cAliasQry	:= GetNextAlias()
Local cIndIncid	:= ""
Local cEmissaoNF:= ""
Local cPagtoNF	:= ""
Local cClasTrib	:= "01"

// Inicializa elementos totalizadores do array aTotal
aTotal[4] := 0
aTotal[5] := 0
aTotal[6] := 0
aTotal[7] := 0

// Montagem da query para pesquisa de titulos
cQuery := "SELECT "
cQuery += "SF1.F1_FILIAL,SF1.F1_SERIE,SF1.F1_DOC,SF1.F1_EMISSAO,SF1.F1_FORNECE,SF1.F1_LOJA,SF1.F1_VALBRUT,SF1.F1_BASEINS,SF1.F1_INSS,SF1.F1_FORMUL,"
cQuery += "SD1.D1_COD,SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_DOC,SD1.D1_BASEISS,SD1.D1_BASEINS,SD1.D1_CNO,SD1.D1_TOTAL,"
cQuery += "SE2.E2_NATUREZ,SE2.E2_INSS,SE2.E2_ORIGEM,SE2.E2_NUM,SE2.E2_PREFIXO,SE2.E2_FORNECE,SE2.E2_LOJA,SE2.E2_PARCELA,SE2.E2_SALDO,SE2.E2_BAIXA,SE2.E2_TPESOC,SE2.E2_CNO,SE2.E2_BASEINS,SE2.E2_EMISSAO,"
cQuery += "SB5.B5_COD,SB5.B5_TPESOC,SA2.A2_CGC,SA2.A2_TIPO,SED.ED_CODIGO,SED.ED_PERCINS,SED.ED_TPAPOS,SON.ON_IDOBRA,SON.ON_CGC "

cQuery += "FROM " + RetSQLname("SF1") +  " SF1 "

cQuery += "JOIN " + RetSQLname("SD1") +  " SD1 ON "
cQuery += "SF1.F1_FILIAL = SD1.D1_FILIAL AND "
cQuery += "SF1.F1_DOC = SD1.D1_DOC AND "
cQuery += "SF1.F1_SERIE = SD1.D1_SERIE AND "
cQuery += "SF1.F1_FORNECE = SD1.D1_FORNECE AND "
cQuery += "SF1.F1_LOJA = SD1.D1_LOJA "

cQuery += "JOIN " + RetSQLname("SB5") +  " SB5 ON "
If FWModeAccess("SB5")=="E" .And. FWModeAccess("SD1")=="E"
	cQuery += "SB5.B5_FILIAL = SD1.D1_FILIAL AND "
Else
	cQuery += "SUBSTRING(SB5.B5_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SD1.D1_FILIAL,1,"+cTamComp+")"+" AND "
EndIf
cQuery += "SB5.B5_COD = SD1.D1_COD "         	

cQuery += "JOIN " + RetSQLname("SE2") +  " SE2 ON "
If FWModeAccess("SE2")=="E" .And. FWModeAccess("SF1")=="E"
	cQuery += "SE2.E2_FILIAL = SF1.F1_FILIAL AND "
Else
	cQuery += "SUBSTRING(SE2.E2_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SF1.F1_FILIAL,1,"+cTamComp+")"+" AND "
EndIf
cQuery += "SE2.E2_PREFIXO = SF1.F1_SERIE AND "
cQuery += "SE2.E2_NUM = SF1.F1_DOC AND "
cQuery += "SE2.E2_FORNECE = SF1.F1_FORNECE AND "
cQuery += "SE2.E2_LOJA = SF1.F1_LOJA "

cQuery += "JOIN " + RetSQLname("SA2") +  " SA2 ON "
If FWModeAccess("SA2")=="E" .And. FWModeAccess("SF1")=="E"
	cQuery += "SA2.A2_FILIAL = SF1.F1_FILIAL AND "
Else
	cQuery += "SUBSTRING(SA2.A2_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SF1.F1_FILIAL,1,"+cTamComp+")"+" AND "
EndIf
cQuery += "SA2.A2_COD = SF1.F1_FORNECE AND SA2.A2_LOJA = SF1.F1_LOJA "

cQuery += "JOIN "	+ RetSQLname("SON") +  " SON ON "
If FWModeAccess("SON")=="E" .And. FWModeAccess("SF1")=="E"
	cQuery += "SON.ON_FILIAL = SF1.F1_FILIAL AND "
Else
	cQuery += "SUBSTRING(SON.ON_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SF1.F1_FILIAL,1,"+cTamComp+")"+" AND "
EndIf
cQuery += "SON.ON_CODIGO = SD1.D1_CNO "

cQuery += "JOIN "+ RetSQLname("SED") +  " SED ON "
If FWModeAccess("SED")=="E" .And. FWModeAccess("SE2")=="E"
	cQuery += "SED.ED_FILIAL = SE2.E2_FILIAL AND "
Else
	cQuery += "SUBSTRING(SED.ED_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SE2.E2_FILIAL,1,"+cTamComp+")"+" AND "
EndIf
cQuery += "SED.ED_CODIGO = SE2.E2_NATUREZ "

cQuery += "WHERE "

	
cQuery += " SF1.F1_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SF1',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SD1.D1_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SD1',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SB5.B5_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SB5',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SA2.A2_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SA2',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SE2.E2_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SE2',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SON.ON_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SON',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SED.ED_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	EndIf
	cQuery += "'" + xFilial('SED',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SE2.E2_INSS>0 AND SE2.E2_PARCELA IN ('A',' ') AND SB5.B5_TPESOC = ' ' AND "
cQuery += " SF1.F1_EMISSAO BETWEEN '" +cDataIni+ "' AND '" +cDataFim+ "' AND "
cQuery += " SE2.E2_ORIGEM = 'MATA100' AND SE2.E2_TIPO = 'NF' AND " 
cQuery += " SA2.A2_CGC <> ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
For nX := 1 to Len(aStru)
	If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
		TCSetField(cAliasQry, aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
	EndIf
Next   

While !((cAliasQry)->(Eof()))

	// Array aTitulos
	// nfsTerceiros
	aTitulos[1] := (cAliasQry)->A2_CGC											// cnpjCooperativa
	aTitulos[2] := (cAliasQry)->E2_PREFIXO										// serie
	aTitulos[3] := (cAliasQry)->E2_NUM											// numDocto

	cEmissaoNF := Substr((cAliasQry)->E2_EMISSAO,7,2)+"/"
	cEmissaoNF += Substr((cAliasQry)->E2_EMISSAO,5,2)+"/"
	cEmissaoNF += Substr((cAliasQry)->E2_EMISSAO,1,4)
	aTitulos[4] := CTOD(cEmissaoNF)												// dtEmissaoNF

	If (cAliasQry)->E2_SALDO == 0
		cPagtoNF := Substr((cAliasQry)->E2_BAIXA,7,2)+"/"
		cPagtoNF += Substr((cAliasQry)->E2_BAIXA,5,2)+"/"
		cPagtoNF += Substr((cAliasQry)->E2_BAIXA,1,4)
		aTitulos[5] := CTOD(cPagtoNF)											// dtPagtoNF
	Else
		aTitulos[5] := ""
	EndIf

	If !Empty((cAliasQry)->D1_CNO)
		SON->(DbSetOrder(1))
		SON->(dbSeek( xFilial("SON",(cAliasQry)->F1_FILIAL) + (cAliasQry)->D1_CNO))
		aTitulos[6] := SON->ON_IDOBRA											// indObra
		aTitulos[7] := SON->ON_CNO												// nrCno
	Else
		aTitulos[6] := "0"														// indObra
		aTitulos[7] := ""														// nrCno
	EndIf
	aTitulos[8] := (cAliasQry)->D1_TOTAL										// vlrBruto
	aTitulos[9] := 0															// vlrMatEquip
	aTitulos[10] := (cAliasQry)->D1_TOTAL										// vlrServicos
	aTitulos[11]:= 0															// vlrDeducoes
	aTitulos[12]:= (cAliasQry)->E2_BASEINS										// vlrBaseCoop

	// servCoopCondEspeciais
	aTitulos[13] := 0															// vlrServicos15
	aTitulos[14] := 0															// vlrServicos20
	aTitulos[15] := 0															// vlrServicos25
	SED->(DbSetOrder(1))
	SED->(dbSeek( xFilial("SED",(cAliasQry)->F1_FILIAL) + (cAliasQry)->E2_NATUREZ))
	Do Case 
		Case SED->ED_TPAPOS $ "2"
			aTitulos[13] := (cAliasQry)->E2_INSS								// vlrServicos15
		Case SED->ED_TPAPOS $ "3"
			aTitulos[14] := (cAliasQry)->E2_INSS								// vlrServicos20
		Case SED->ED_TPAPOS $ "4"
			aTitulos[15] := (cAliasQry)->E2_INSS								// vlrServicos25
	EndCase

	// servPrestAtivConcomitantes
	aTitulos[16] := 0															// vlrBaseCoop
	aTitulos[17] := 0															// vlrServicos15
	aTitulos[18] := 0															// vlrServicos20
	aTitulos[19] := 0															// vlrServicos25

	// proprietarioCNO
	If aTitulos[6] == "3"
		aTitulos[20] := SON->ON_TIPO											// tpInscProprietario
		aTitulos[21] := SON->ON_CGC												// nrInscProprietario
	Else
		aTitulos[20] := ""														// tpInscProprietario
		aTitulos[21] := ""														// nrInscProprietario
	EndIf
	// Elementos para composicao da chave da nota para somatoria dos valores
	aTitulos[22] := (cAliasQry)->F1_FILIAL
	aTitulos[23] := (cAliasQry)->F1_FORNECE
	aTitulos[24] := (cAliasQry)->F1_LOJA
	aTitulos[25] := (cAliasQry)->F1_FORMUL

	// Array aTerceiros
	// X2_UNICO = F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_FORMUL
	If Len(aTerceiros) > 0
		nPos := Ascan(aTerceiros, {|x| x[22]+x[3]+x[2]+x[23]+x[24]+x[25] == (cAliasQry)->F1_FILIAL+;
																				(cAliasQry)->E2_NUM+;
																				(cAliasQry)->E2_PREFIXO+;
																				(cAliasQry)->F1_FORNECE+;
																				(cAliasQry)->F1_LOJA+;
																				(cAliasQry)->F1_FORMUL})
	EndIf
	If nPos == 0
		AADD(aTerceiros,aClone(aTitulos))

		// Array com totalizadores totBaseCoop
		cIndIncid := "1"
		aTotal[3] := cIndIncid														// indIncidencia

		If cClasTrib != "03"
			aTotal[4] += aTitulos[12]												// vlrBaseCoop
			aTotal[5] += aTitulos[17]												// vlrBaseCoop15
			aTotal[6] += aTitulos[18]												// vlrBaseCoop20
			aTotal[7] += aTitulos[19]												// vlrBaseCoop25
		ElseIf cIndIncid == "2"
			aTotal[4] += aTitulos[16]
			aTotal[5] += aTitulos[17]
			aTotal[6] += aTitulos[18]
			aTotal[7] += aTitulos[19]
		ElseIf cIndIncid == "1"
			aTotal[4] += aTitulos[12] - aTitulos[16]
			aTotal[5] += aTitulos[13] - aTitulos[17]
			aTotal[6] += aTitulos[14] - aTitulos[18]
			aTotal[7] += aTitulos[15] - aTitulos[19]
		EndIf

	Else
		aTerceiros[nPos,8]  += (cAliasQry)->D1_TOTAL								// vlrBruto
		aTerceiros[nPos,9]  += 0													// vlrMatEquip
		aTerceiros[nPos,10] := (aTerceiros[nPos,8] - aTerceiros[nPos,9])			// vlrServicos
		aTerceiros[nPos,11] += 0													// vlrDeducoes
	EndIf

	(cAliasQry)->(dbSkip())
EndDo

// Array aReturn
If Len(aTerceiros) > 0
	aTotal[1] := cTpInsc														// tpInscricao
	aTotal[2] := cInscEstab														// nrInscricao
	AADD(aReturn,aClone(aTotal))												// totBaseCoop
	AADD(aReturn,aClone(aTerceiros))											// nfsTerceiros
EndIf

If SELECT(cAliasQry)>0
	 (cAliasQry)->(DbCloseArea())
EndIf                              

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ M1330GRV    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Gravacao registros S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial  บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ cPerIni   - Periodo inicial para geracao dos eventos                                บฑฑ
ฑฑบ           ณ cPerFim   - Periodo final para geracao dos eventos                                  บฑฑ
ฑฑบ           ณ aArrayFil - Array com as filiais selecionadas em tela                               บฑฑ
ฑฑบ           ณ lRetific  - Integracao retificadora                                                 บฑฑ
ฑฑบ           ณ lIndic13  - Integracao tipo de folha 13/Normal                                      บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1330 - S-1330 - Servicos Tomados de Cooperativas de Trabalho - eSocial          บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1330GRV(cIndApura, cCompete, nOpc, cFilEnv, aReturn)

Local oDados	:= Nil
Local oModel	:= Nil
Local aChave	:= {}
Local aIncons	:= {}
Local aTitulos	:= {}
Local aTotal	:= {}
Local cXml		:= ""
Local cCmpsNoUpd:= ""
Local cCMOPath	:= ""
Local cCMQPath	:= ""
Local lRet		:= .F.
Local nCMQ		:= 0
Local nCMO		:= 0
Local nJ		:= 0
Local nX		:= 0
Local nY		:= 0

// Variaveis utilizadas para trabalhar com XML
// cXml := xFunLerXML()

// oDados := TXmlManager():New() 
// oDados:Parse(cXml)
// cCMOPath := ""
// cCMQPath := ""

aTotal   := aReturn[1]
aTitulos := aReturn[2]

/*
// Estrutura do array aTotal
aTotal[1]			= tpInscricao
aTotal[2]			= nrInscricao
aTotal[3]			= indIncidencia
aTotal[4]			= vlrBaseCoop
aTotal[5]			= vlrBaseCoop15
aTotal[6]			= vlrBaseCoop20
aTotal[7]			= vlrBaseCoop25

// Estrutura do array aTitulos
aTitulos[N][1]		= cnpjCooperativa
aTitulos[N][2]		= serie
aTitulos[N][3]		= numDocto
aTitulos[N][4]		= dtEmissaoNF
aTitulos[N][5]		= dtPagtoNF
aTitulos[N][6]		= indObra
aTitulos[N][7]		= nrCno
aTitulos[N][8]		= vlrBruto
aTitulos[N][9]		= vlrMatEquip
aTitulos[N][10]		= vlrServicos
aTitulos[N][11]		= vlrDeducoes
aTitulos[N][12]		= vlrBaseCoop
aTitulos[N][13]		= vlrServicos15
aTitulos[N][14]		= vlrServicos20
aTitulos[N][15]		= vlrServicos25
aTitulos[N][16]		= vlrBaseCoop
aTitulos[N][17]		= vlrBaseCoop15
aTitulos[N][18]		= vlrBaseCoop20
aTitulos[N][19]		= vlrBaseCoop25
aTitulos[N][20]		= tpInscProprietario
aTitulos[N][21]		= nrInscProprietario
*/


Aadd( aChave, { "C", "CMN_NOMEVE", "S1330",   .T. } )
Aadd( aChave, { "C", "CMN_INDAPU", cIndApura, .T. } )
Aadd( aChave, { "C", "CMN_PERAPU", cCompete,  .T. } )

Begin Transaction
	If FTafVldOpe( 'CMN', 2, @nOpc, cFilEnv, @aIncons, aChave, @oModel, 'TAFA289', cCmpsNoUpd )
		If nOpc <> 5
		   	oModel:LoadValue( "MODEL_CMN", "CMN_FILIAL", CMN->CMN_FILIAL )
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_NOMEVE', "S1330" )
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_INDAPU', cIndApura )
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_PERAPU', cCompete )

			// CMO
			nCMO := 1
//			cCMOPath := cInfEvento + "/infoServTomados/ideEstabelecimento[" + AllTrim(Str(nCMO)) + "]"

			If nOpc == 4 //.And. oDados:XPathHasNode( cCMOPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_CMO' ):Length()
					oModel:GetModel( 'MODEL_CMO' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CMO' ):DeleteLine()
				Next nJ
			EndIf 

//			While oDados:XPathHasNode( cCMOPath )
			If Len(aTotal) > 0

				If nOpc == 4 .Or. nCMO > 1
					// Informa que a linha estแ vแlida para que seja incluํda uma nova linha
					oModel:GetModel( "MODEL_CMO" ):LVALID := .T.
					// Inclui uma linha a cada volta do la็o
					oModel:GetModel( "MODEL_CMO" ):AddLine()
				EndIf
				
				// Grava dados no model
				oModel:LoadValue( "MODEL_CMO", "CMO_TPINSC", aTotal[1])
				oModel:LoadValue( "MODEL_CMO", "CMO_INSCES", aTotal[2])
				oModel:LoadValue( "MODEL_CMO", "CMO_INDINC", aTotal[3])
				oModel:LoadValue( "MODEL_CMO", "CMO_BCTOT" , aTotal[4])
				oModel:LoadValue( "MODEL_CMO", "CMO_BCCP15", aTotal[5])
				oModel:LoadValue( "MODEL_CMO", "CMO_BCCP20", aTotal[6])
				oModel:LoadValue( "MODEL_CMO", "CMO_BCCP25", aTotal[7])
		            
				// CMQ
				nCMQ := 1
//				cCMQPath := cCMOPath + "/nfsTerceiros[" + AllTrim(Str(nCMQ)) + "]"

				If nOpc == 4 //.And. oDados:XPathHasNode( cCMQPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMQ' ):Length()
						oModel:GetModel( 'MODEL_CMQ' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMQ' ):DeleteLine()
					Next nJ
				EndIf

//				While oDados:XPathHasNode( cCMQPath  )
				For nY := 1 To Len(aTitulos)

					If nOpc == 4 .Or. nCMQ > 1
						// Informa que a linha estแ para que seja incluํda uma nova linha
						oModel:GetModel( "MODEL_CMQ" ):LVALID := .T.

						// Inclui uma linha a cada volta do la็o
						oModel:GetModel( "MODEL_CMQ" ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_CMQ", "CMQ_CNPJCO", aTitulos[nY][1])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_SERIE" , aTitulos[nY][2])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_NUMDOC", aTitulos[nY][3])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_DTEMIS", aTitulos[nY][4])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_DTPGTO", aTitulos[nY][5])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_INDOBR", aTitulos[nY][6])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_NRCNO" , aTitulos[nY][7])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLBRUT", aTitulos[nY][8])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLMATE", aTitulos[nY][9])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSERV", aTitulos[nY][10])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLDEDU", aTitulos[nY][11])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_BCCOOP", aTitulos[nY][12])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV15", aTitulos[nY][13])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV20", aTitulos[nY][14])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV25", aTitulos[nY][15])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_BCCONC", aTitulos[nY][16])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_BCCO15", aTitulos[nY][17])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_BCCO20", aTitulos[nY][18])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_BCCO25", aTitulos[nY][19])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_TPINSC", aTitulos[nY][20])
					oModel:LoadValue( "MODEL_CMQ", "CMQ_INSCPR", aTitulos[nY][21])

					nCMQ++
//					cCMQPath := cCMOPath + "/nfsTerceiros[" + AllTrim(Str(nCMQ)) + "]"
//				EndDo // Fim - CMQ
				Next nY

				nCMO++
//				cCMOPath := cInfEvento + "/infoServTomados/ideEstabelecimento[" + AllTrim(Str(nCMO)) + "]"
//			EndDo // Fim - CMO
			EndIf
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEfetiva a opera็ใo desejadaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FWFormCommit( oModel )	 
		lRet := .T.							 			   
		
		oModel:DeActivate()		         			    							
	EndIf  
End Transaction

Return lRet
