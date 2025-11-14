#INCLUDE "PROTHEUS.CH"

STATIC cBDname	:= Upper( TCGetDB() ) 
STATIC aInfoGrpE:= FWArrFilAtu() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ fEfdS1310   บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial บฑฑ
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
Function fEfdS1310(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

MATS1310(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ MATS1310    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial บฑฑ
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
Function MATS1310X(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
// Funcao utilizada para abertura de interface com perguntes e log de processo, por enquanto nao sera necessaria

Local oProcess	 := Nil
Local cPerg		 := "GPEM023"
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ MATS1310    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial บฑฑ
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
Static Function MatSocPro(oProcess, aTitle, cPerg, lConsolid, aFilSM0)
Local dDataRef := dDataBase//MV_PAR01 //Data de Referencia
Local cTabelas := MV_PAR02 //Tabelas 
Local nOpca    := MV_PAR03 //Opcao de Processamento
Local cMesAno  := STRZERO(MONTH(dDataRef), 2) + STRZERO(YEAR(dDataRef), 4)
Local aLogProc := {}

oProcess:SaveLog(OemToAnsi("Inicio do processamento")) //

//Evento 1310

MATS1310(cMesAno, oProcess, nOpca, aLogProc, lConsolid, aFilSM0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ FEsocialOK  บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Funcao que verifica se os campos necessarios ao eSocial constam no dicionario       บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1310 - S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial       บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
ฑฑบPrograma   ณ MATS1310    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial บฑฑ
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
Function MATS1310(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

Local aReturn	:= {}
Local aLogs		:= {}
Local aFilInTaf	:= {}
Local aIncons	:= {}
Local nUltDia	:= 0
Local nI		:= 0
Local nOpc		:= 3
Local cIndApura	:= IIF(lIndic13,"2","1")
Local dDataIni	:= CTOD( "  /  /  " )
Local dDataAux	:= CTOD( "  /  /  " )
Local dDataFim	:= CTOD( "  /  /  " )
Local cDataIni	:= ""
Local cDataFim	:= ""
Local cFilEnv	:= ""
Local cMsgLog	:= ""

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
		aReturn := M1310QRY(cDataIni, cDataFim, aArrayFil[nI], aFilInTaf[nI,3])

		// Efetua gravacao do modelo de dados no TAF
		If Len(aReturn) > 0
			//Tratamento para filial de envio
			cFilEnv := fTafGetFil(aArrayFil[nI], aIncons)

			M1310GRV(cIndApura, cCompete, nOpc, cFilEnv, aReturn)
		Else
			cMsgLog := OemToAnsi("Nใo foram encontratos registros referentes ao evento S1310 no perํodo informado.")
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
ฑฑบPrograma   ณ M1310QRY    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Query registros S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial  บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cDataIni  - Data inicial para pesquisa de titulos                                   บฑฑ
ฑฑบ           ณ cDataFim  - Data final para pesquisa de titulos                                     บฑฑ
ฑฑบ           ณ cEstab    - Estabelecimento centralizador                                           บฑฑ
ฑฑบ           ณ aFilsTAF  - Array com as filiais centralizadora e centralizadas                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1310 - S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial       บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1310QRY(cDataIni, cDataFim, cEstab, aFilsTAF)

Local aItensNf		:= {}
Local aTitulos		:= {}
Local aPrestador	:= {}
Local aFornec		:= {}
Local aReturn		:= {}
Local aSm0			:= FWLoadSM0()
Local aStru			:= SF1->(dbStruct())
Local nTamEmp		:= Len(FWSM0Layout(,1))
Local nTamUn		:= Len(FWSM0Layout(,2))
Local nTamFil		:= Len(FWSM0Layout(,3))
Local nJ			:= 0
Local nX			:= 0
Local nPosPrest		:= 0
Local nPosNF		:= 0
Local nItemNF		:= 0
Local nTamItem		:= TamSX3("CRO_NRITEM")[1]
Local nPosFil		:= ASCan(aSm0,{|x| x[SM0_CODFIL] == cEstab })
Local cQuery		:= ""
Local cEmissaoNF	:= ""
Local cItemNF		:= ""
Local cTpInsc		:= "1"
Local cTamComp		:= cValToChar(nTamEmp+nTamUn)
Local cAliasQry		:= GetNextAlias()
Local cInscEstab	:= aSm0[nPosFil][SM0_CGC]

// Montagem da query para pesquisa de titulos
cQuery := "SELECT "
cQuery += "SF1.F1_FILIAL,SF1.F1_SERIE,SF1.F1_DOC,SF1.F1_EMISSAO,SF1.F1_FORNECE,SF1.F1_LOJA,SF1.F1_VALBRUT,SF1.F1_BASEINS,SF1.F1_INSS,SF1.F1_FORMUL,"
cQuery += "SD1.D1_ITEM,SD1.D1_COD,SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_DOC,SD1.D1_BASEISS,SD1.D1_BASEINS,SD1.D1_CNO,SD1.D1_TOTAL,"
cQuery += "SE2.E2_NATUREZ,SE2.E2_INSS,SE2.E2_ORIGEM,SE2.E2_NUM,SE2.E2_PREFIXO,SE2.E2_FORNECE,SE2.E2_LOJA,SE2.E2_PARCELA,SE2.E2_EMISSAO,SE2.E2_BASEINS,"
cQuery += "SB5.B5_COD,SB5.B5_TPESOC,SA2.A2_CGC,SED.ED_CODIGO,SED.ED_PERCINS,SED.ED_TPAPOS,SON.ON_IDOBRA,SON.ON_CGC "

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
Endif
cQuery += "SB5.B5_COD = SD1.D1_COD "         	

cQuery += "JOIN " + RetSQLname("SE2") +  " SE2 ON "
If FWModeAccess("SE2")=="E" .And. FWModeAccess("SF1")=="E"
	cQuery += "SE2.E2_FILIAL = SF1.F1_FILIAL AND "
Else
	cQuery += "SUBSTRING(SE2.E2_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SF1.F1_FILIAL,1,"+cTamComp+")"+" AND "
Endif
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
Endif
cQuery += "SA2.A2_COD = SF1.F1_FORNECE AND SA2.A2_LOJA = SF1.F1_LOJA "

cQuery += "JOIN "	+ RetSQLname("SON") +  " SON ON "
If FWModeAccess("SON")=="E" .And. FWModeAccess("SF1")=="E"
	cQuery += "SON.ON_FILIAL = SF1.F1_FILIAL AND "
Else
	cQuery += "SUBSTRING(SON.ON_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SF1.F1_FILIAL,1,"+cTamComp+")"+" AND "
Endif
cQuery += "SON.ON_CODIGO = SD1.D1_CNO "

cQuery += "JOIN "+ RetSQLname("SED") +  " SED ON "
If FWModeAccess("SED")=="E" .And. FWModeAccess("SE2")=="E"
	cQuery += "SED.ED_FILIAL = SE2.E2_FILIAL AND "
Else
	cQuery += "SUBSTRING(SED.ED_FILIAL,1,"+cTamComp+")"+" = "
	cQuery += "SUBSTRING(SE2.E2_FILIAL,1,"+cTamComp+")"+" AND "
Endif
cQuery += "SED.ED_CODIGO = SE2.E2_NATUREZ "

cQuery += "WHERE "

	
cQuery += " SF1.F1_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SF1',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SD1.D1_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SD1',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SB5.B5_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SB5',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SA2.A2_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SA2',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SE2.E2_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SE2',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SON.ON_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SON',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SED.ED_FILIAL IN ("
For nJ:=1 To Len(aFilsTAF)
	If nJ > 1
		cQuery += ","	
	Endif
	cQuery += "'" + xFilial('SED',aFilsTAF[nJ])+ "'"
Next nJ
cQuery += ") AND "

cQuery += " SE2.E2_INSS>0 AND SE2.E2_PARCELA IN ('A',' ') AND SB5.B5_TPESOC <> ' ' AND "
cQuery += " SF1.F1_EMISSAO BETWEEN '" +cDataIni+ "' AND '" +cDataFim+ "' AND "
cQuery += " SE2.E2_ORIGEM = 'MATA100' AND SE2.E2_TIPO = 'NF' AND " 
cQuery += " SA2.A2_CGC <> ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
For nX := 1 to Len(aStru)
	If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
		TCSetField(cAliasQry, aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
	Endif
Next   
       
While !((cAliasQry)->(Eof()))

	// itensNfs
	aItensNf := Array(4)
	nItemNF := Val((cAliasQry)->D1_ITEM)
	cItemNF := PADL(nItemNF,nTamItem,"0")
	aItensNf[1] := cItemNF														// nrItem
	aItensNf[2] := (cAliasQry)->B5_TPESOC										// tpServico
	aItensNf[3] := (cAliasQry)->D1_TOTAL										// vlrBruto
	aItensNf[4] := (cAliasQry)->D1_BASEINS										// vlrBaseRetencao

	// nfsTerceiros
	aTitulos := Array(22)
	aTitulos[1] := (cAliasQry)->E2_PREFIXO										// Serie
	aTitulos[2] := (cAliasQry)->E2_NUM											// numDocto

	cEmissaoNF := Substr((cAliasQry)->E2_EMISSAO,7,2)+"/"
	cEmissaoNF += Substr((cAliasQry)->E2_EMISSAO,5,2)+"/"
	cEmissaoNF += Substr((cAliasQry)->E2_EMISSAO,1,4)
	aTitulos[3] := CTOD(cEmissaoNF)												// dtEmissaoNF

	If !Empty((cAliasQry)->D1_CNO)
		SON->(DbSetOrder(1))
		SON->(dbSeek( xFilial("SON",(cAliasQry)->F1_FILIAL) + (cAliasQry)->D1_CNO))
		aTitulos[4] := SON->ON_IDOBRA											// indObra
		aTitulos[5] := SON->ON_CNO												// nrCno
	Else
		aTitulos[4] := "0"														// indObra
		aTitulos[5] := ""														// nrCno
	EndIf 

	aTitulos[6] := (cAliasQry)->D1_TOTAL										// vlrBruto
	aTitulos[7] := (cAliasQry)->E2_BASEINS										// vlrBaseRetencao
	aTitulos[8] := (cAliasQry)->E2_INSS										// vlrRetencaoApurada

	If aTitulos[4] == "3"
		aTitulos[9] := (cAliasQry)->E2_INSS									// vlrRetencaoSubEmpreitada
	Else
		aTitulos[9] := 0														// vlrRetencaoSubEmpreitada
	EndIf

	aTitulos[10] := aTitulos[8] - aTitulos[9]									// vlrRetencao

	// servPrestCondEspeciais
	aTitulos[12] := 0															// vlrServicos15
	aTitulos[13] := 0															// vlrServicos20
	aTitulos[14] := 0															// vlrServicos25
	SED->(DbSetOrder(1))
	SED->(dbSeek( xFilial("SED",(cAliasQry)->F1_FILIAL) + (cAliasQry)->E2_NATUREZ))
	Do Case 
		Case SED->ED_TPAPOS $ "2"
			aTitulos[12] := (cAliasQry)->E2_INSS								// vlrServicos15
		Case SED->ED_TPAPOS $ "3"
			aTitulos[13] := (cAliasQry)->E2_INSS								// vlrServicos20
		Case SED->ED_TPAPOS $ "4"
			aTitulos[14] := (cAliasQry)->E2_INSS								// vlrServicos25
	EndCase

	aTitulos[11] := aTitulos[12] * 0.04										// vlrAdicional
	aTitulos[11] += aTitulos[13] * 0.03
	aTitulos[11] += aTitulos[14] * 0.02

	// infoProcJudicial
	aTitulos[15] := ""															// nrProcJud
	aTitulos[16] := 0															// nrProcJud

	// proprietarioCNO
	If aTitulos[4] == "3"
		aTitulos[17] := SON->ON_TIPO											// tpInscProprietario
		aTitulos[18] := SON->ON_CGC												// nrInscProprietario
	Else
		aTitulos[17] := ""														// tpInscProprietario
		aTitulos[18] := ""														// nrInscProprietario
	EndIf

	// Elementos para composicao da chave da nota para somatoria dos valores
	aTitulos[19] := (cAliasQry)->F1_FILIAL
	aTitulos[20] := (cAliasQry)->F1_FORNECE
	aTitulos[21] := (cAliasQry)->F1_LOJA
	aTitulos[22] := (cAliasQry)->F1_FORMUL

	// Array aPrestador
	If Len(aPrestador) > 0
		nPosPrest := Ascan(aPrestador, {|x| x[1] == (cAliasQry)->A2_CGC})
	EndIf

	If nPosPrest == 0
		aFornec := Array(6)

		// idePrestadorServicos
		aFornec[1] := (cAliasQry)->A2_CGC										// cnpjPrestador
		aFornec[2] := (cAliasQry)->D1_TOTAL									// vlrBruto
		aFornec[3] := (cAliasQry)->E2_BASEINS									// vlrBaseRetencao
		aFornec[4] := aTitulos[8] - aTitulos[9]								// vlrRetencao
		aFornec[5] := aTitulos[11]												// vlrAdicional
		aFornec[6] := 0															// vlrNaoRetido

		AADD(aTitulos,{aClone(aItensNf)})
		AADD(aFornec,{aClone(aTitulos)})
		AADD(aPrestador,aClone(aFornec))
	Else
		If Len(aPrestador) > 0
			// Verifica se nota ja esta no array para incluir o item sob a referida nota
			nPosNF := Ascan(aPrestador[nPosPrest][7], {|x| x[19]+x[2]+x[1]+x[20]+x[21]+x[22] == (cAliasQry)->F1_FILIAL+;
																									(cAliasQry)->E2_NUM+;
																									(cAliasQry)->E2_PREFIXO+;
																									(cAliasQry)->F1_FORNECE+;
																									(cAliasQry)->F1_LOJA+;
																									(cAliasQry)->F1_FORMUL})
		EndIf

		If nPosNF == 0
			aPrestador[nPosPrest,3] += (cAliasQry)->E2_BASEINS					// vlrBaseRetencao
			aPrestador[nPosPrest,4] += aTitulos[8] - aTitulos[9]				// vlrRetencao
			aPrestador[nPosPrest,4] += aTitulos[11]								// vlrAdicional
			AADD(aTitulos,{aClone(aItensNf)})
			AADD(aPrestador[nPosPrest][7],aClone(aTitulos))
		Else
			aPrestador[nPosPrest][7][nPosNF][6] += (cAliasQry)->D1_TOTAL		// vlrBruto
			AADD(aPrestador[nPosPrest][7][nPosNF][23],aClone(aItensNf))
		EndIf
		
		aPrestador[nPosPrest,2] += (cAliasQry)->D1_TOTAL						// vlrBruto

	EndIf

	(cAliasQry)->(dbSkip())
EndDo

// Array aReturn
If Len(aPrestador) > 0
	AADD(aReturn,{	cTpInsc,	;												// tpInscricao
					cInscEstab,	;												// nrInscricao
					aClone(aPrestador)})										// Array aPrestador
EndIf

If SELECT(cAliasQry)>0
	 (cAliasQry)->(DbCloseArea())
EndIf

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ M1310GRV    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Gravacao regs. S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial   บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cIndApura - Indicador de apuracao (1 - Normal / 2 - 13 salario)                     บฑฑ
ฑฑบ           ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ nOpc      - Opcao a executar                                                        บฑฑ
ฑฑบ           ณ cFilEnv   - Filial centralizadora para envio das informacoes                        บฑฑ
ฑฑบ           ณ aReturn   - Array com dados de titulos para gravacao                                บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1310 - S-1310 - Servicos Tomados mediante cessao de mao de obra - eSocial       บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1310GRV(cIndApura, cCompete, nOpc, cFilEnv, aReturn)

Local aChave	:= {}
Local aIncons	:= {}
Local aTerceiros:= {}
Local aTitulos	:= {}
Local aItensNF	:= {}
Local nCMO		:= 0
Local nCRO		:= 0
Local cCMP		:= 0
Local cCMQ		:= 0
Local cCMOPath	:= ""
Local cCMPPath	:= ""
Local cCMQPath	:= ""
Local cCROPath	:= ""
Local cCmpsNoUpd:= ""
Local cInfEvento:= ""
Local nI		:= 0
Local nJ		:= 0
Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0
Local oModel	:= Nil
Local oDados	:= Nil

If Len(aReturn) > 0
	aTerceiros := aClone(aReturn[1][3])
EndIf

/*
// Estrutura do array aReturn
aReturn[N][1] =		tpInscricao
aReturn[N][2] =		nrInscricao

// Estrutura do array aTerceiros
aTerceiros[N][1] =	cnpjPrestador
aTerceiros[N][2] =	vlrBruto
aTerceiros[N][3] =	vlrBaseRetencao
aTerceiros[N][4] =	vlrRetencao
aTerceiros[N][5] =	vlrAdicional
aTerceiros[N][6] =	vlrNaoRetido

// Estrutura do array aTitulos
aTitulos[N][1] =	Serie
aTitulos[N][2] =	numDocto
aTitulos[N][3] =	dtEmissaoNF
aTitulos[N][4] =	indObra
aTitulos[N][5] =	nrCno
aTitulos[N][6] =	vlrBruto
aTitulos[N][7] =	vlrBaseRetencao
aTitulos[N][8] =	vlrRetencaoApurada
aTitulos[N][9] =	vlrRetencaoSubEmpreitada
aTitulos[N][10] =	vlrRetencao
aTitulos[N][11] =	vlrAdicional
aTitulos[N][12] =	vlrServicos15
aTitulos[N][13] =	vlrServicos20
aTitulos[N][14] =	vlrServicos25
aTitulos[N][15] =	nrProcJud
aTitulos[N][16] =	vlrNaoRetido
aTitulos[N][17] =	tpInscProprietario
aTitulos[N][18] =	nrInscProprietario

// Estrutura do array aItensNF
aItensNF[N][1] =	nrItem
aItensNF[N][1] =	tpServico
aItensNF[N][1] =	vlrBruto
aItensNF[N][1] =	vlrBaseRetencao
*/

Aadd( aChave, { "C", "CMN_NOMEVE", "S1310",   .T. } )
Aadd( aChave, { "C", "CMN_INDAPU", cIndApura, .T. } )
Aadd( aChave, { "C", "CMN_PERAPU", cCompete,  .T. } )

Begin Transaction
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao para validar se a operacao desejada pode ser realizadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If FTafVldOpe( 'CMN', 2, @nOpc, cFilEnv, @aIncons, aChave, @oModel, 'TAFA271', cCmpsNoUpd )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQuando se tratar de uma Exclusao direta, e preciso apenas realizar ณ
		//ณo Commit(), nao sendo necessaria nenhuma manutencao nas informacoesณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpc <> 5
			oModel:LoadValue( "MODEL_CMN", "CMN_FILIAL", CMN->CMN_FILIAL )
			oModel:LoadValue( 'MODEL_CMN', 'CMN_NOMEVE', "S1310" )
			oModel:LoadValue( 'MODEL_CMN', 'CMN_INDAPU', cIndApura )
			oModel:LoadValue( 'MODEL_CMN', 'CMN_PERAPU', cCompete )

			// CMO
			nCMO := 1
			cCMOPath := cInfEvento + "/infoServTomados/ideEstabelecimento[" + AllTrim(Str(nCMO)) + "]"

			If nOpc == 4 //.And. oDados:XPathHasNode( cCMOPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_CMO' ):Length()
					oModel:GetModel( 'MODEL_CMO' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CMO' ):DeleteLine()
				Next nJ
			EndIf

//			While oDados:XPathHasNode( cCMOPath )
			For nX := 1 To Len(aReturn)

				If nOpc == 4 .Or. nCMO > 1
					// Informa que a linha esta valida para que seja incluida uma nova linha
					oModel:GetModel( "MODEL_CMO" ):LVALID := .T.

					// Inclui uma linha a cada volta do laco
					oModel:GetModel( "MODEL_CMO" ):AddLine()
				EndIf

				// Grava dados no model
				oModel:LoadValue( "MODEL_CMO", "CMO_TPINSC", aReturn[nX][1])
				oModel:LoadValue( "MODEL_CMO", "CMO_INSCES", aReturn[nX][2])

				// CMP
				nCMP := 1
				cCMPPath := cCMOPath + "/idePrestadorServicos[" + AllTrim(Str(nCMP)) + "]"

				If nOpc == 4 //.And. oDados:XPathHasNode( cCMPPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMP' ):Length()
						oModel:GetModel( 'MODEL_CMP' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMP' ):DeleteLine()
					Next nJ
				EndIf

//				While oDados:XPathHasNode( cCMPPath )
				For nY :=1 To Len(aTerceiros)
					If nOpc == 4 .Or. nCMP > 1
						// Informa que a linha esta para que seja incluida uma nova linha
						oModel:GetModel( "MODEL_CMP" ):LVALID := .T.

						// Inclui uma linha a cada volta do laco
						oModel:GetModel( "MODEL_CMP" ):AddLine()
					EndIf

					oModel:LoadValue( "MODEL_CMP", "CMP_INSCCO", aTerceiros[nY][1])
					oModel:LoadValue( "MODEL_CMP", "CMP_VLBRUT", aTerceiros[nY][2])
					oModel:LoadValue( "MODEL_CMP", "CMP_BCRETE", aTerceiros[nY][3])
					oModel:LoadValue( "MODEL_CMP", "CMP_VLRETE", aTerceiros[nY][4])
					oModel:LoadValue( "MODEL_CMP", "CMP_VLADIC", aTerceiros[nY][5])
					oModel:LoadValue( "MODEL_CMP", "CMP_VLNRET", aTerceiros[nY][6])

					// CMQ
					nCMQ := 1
					cCMQPath := cCMPPath + "/nfsTerceiros[" + AllTrim(Str(nCMQ)) + "]"

					If nOpc == 4 //.And. oDados:XPathHasNode( cCMQPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_CMQ' ):Length()
							oModel:GetModel( 'MODEL_CMQ' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CMQ' ):DeleteLine()
						Next nJ
					EndIf

//					While oDados:XPathHasNode( cCMQPath )
					aTitulos := aClone(aTerceiros[nY][7])
					For nZ := 1 To Len(aTitulos)
						If nOpc == 4 .Or. nCMQ > 1
							// Informa que a linha esta para que seja incluida uma nova linha
							oModel:GetModel( "MODEL_CMQ" ):LVALID := .T.

							// Inclui uma linha a cada volta do laco
							oModel:GetModel( "MODEL_CMQ" ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_CMQ", "CMQ_SERIE", aTitulos[nZ][1])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_NUMDOC", aTitulos[nZ][2])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_DTEMIS", aTitulos[nZ][3])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_INDOBR", aTitulos[nZ][4])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_NRCNO", aTitulos[nZ][5])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLBRUT", aTitulos[nZ][6])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_BCRETE", aTitulos[nZ][7])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLAPUR", aTitulos[nZ][8])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSUBE", aTitulos[nZ][9])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRETE", aTitulos[nZ][10])
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLADIC", aTitulos[nZ][11])

//						If oDados:XPathHasNode( cCMQPath + "/servPrestCondEspeciais" )
						If aTitulos[nZ][12] > 0 .Or. aTitulos[nZ][13] > 0 .Or. aTitulos[nZ][14] > 0
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV15", aTitulos[nZ][12])
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV20", aTitulos[nZ][13])
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV25", aTitulos[nZ][14])
						EndIf

//						If oDados:XPathHasNode( cCMQPath + "/infoProcJudicial" )
						If !Empty(aTitulos[nZ][15]) .Or. aTitulos[nZ][16] > 0
							oModel:LoadValue( "MODEL_CMQ", "CMQ_NRPROC", aTitulos[nZ][15])
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLNRET", aTitulos[nZ][16])
						EndIf

//						If oDados:XPathHasNode( cCMQPath + "/proprietarioCNO" )
						If !Empty(aTitulos[nZ][17]) .And. !Empty(aTitulos[nZ][18])
							oModel:LoadValue( "MODEL_CMQ", "CMQ_TPINSC", aTitulos[nZ][17])
							oModel:LoadValue( "MODEL_CMQ", "CMQ_INSCPR", aTitulos[nZ][18])
						EndIf

						// CRO
						nCRO := 1
						cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"

						If nOpc == 4 //.And. oDados:XPathHasNode( cCROPath )
							For nJ := 1 to oModel:GetModel( 'MODEL_CRO' ):Length()
								oModel:GetModel( 'MODEL_CRO' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CRO' ):DeleteLine()
							Next nJ
						EndIf
			
//						While oDados:XPathHasNode( cCROPath )
						aItensNF := aClone(aTitulos[nZ][23])
						For nI := 1 To Len(aItensNF)
							If nOpc == 4 .Or. nCRO > 1
								// Informa que a linha esta para que seja incluida uma nova linha
								oModel:GetModel( "MODEL_CRO" ):LVALID := .T.
								// Inclui uma linha a cada volta do laco
								oModel:GetModel( "MODEL_CRO" ):AddLine()
							EndIf

							oModel:LoadValue( "MODEL_CRO", "CRO_NRITEM", aItensNF[nI][1])
							oModel:LoadValue( "MODEL_CRO", "CRO_TPSERV", FGetIdInt("tpServico","",aItensNF[nI][2],"",.F.))
							oModel:LoadValue( "MODEL_CRO", "CRO_VLRBRU", aItensNF[nI][3])
							oModel:LoadValue( "MODEL_CRO", "CRO_VBSRET", aItensNF[nI][4])

							nCRO++
							cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"
//						EndDo // Fim - CRO
						Next nI

						nCMQ++
						cCMQPath := cCMPPath + "/nfsTerceiros[" + AllTrim(Str(nCMQ)) + "]"
//					EndDo // Fim - CMQ
					Next nZ

					nCMP++
					cCMPPath := cCMOPath + "/idePrestadorServicos[" + AllTrim(Str(nCMP)) + "]"
//				EndDo // Fim - CMP
				Next nY

				nCMO++
				cCMOPath := cInfEvento + "/infoServTomados/ideEstabelecimento[" + AllTrim(Str(nCMO)) + "]"
//			EndDo // Fim - CMO
			Next nX
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEfetiva a operacao desejadaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FWFormCommit( oModel )
		lRet := .T.

		oModel:DeActivate()
	EndIf
End Transaction

Return (aReturn)
