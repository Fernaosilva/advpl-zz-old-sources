#INCLUDE "PROTHEUS.CH"

STATIC cBDname	:= Upper( TCGetDB() ) 
STATIC aInfoGrpE:= FWArrFilAtu() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ fEfdS1350   บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1350 - Aquisicao de Producao - eSocial                           บฑฑ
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
Function fEfdS1350(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

MATS1350(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ MATS1350    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1310 - Aquisicao de Producao - eSocial                           บฑฑ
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
Function MATS1350X(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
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
ฑฑบPrograma   ณ MatSocPro   บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1350 - Aquisicao de Producao - eSocial                           บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ cPerIni   - Periodo inicial para geracao dos eventos                                บฑฑ
ฑฑบ           ณ cPerFim   - Periodo final para geracao dos eventos                                  บฑฑ
ฑฑบ           ณ aArrayFil - Array com as filiais selecionadas em tela                               บฑฑ
ฑฑบ           ณ lRetific  - Integracao retificadora                                                 บฑฑ
ฑฑบ           ณ lIndic13  - Integracao tipo de folha 13/Normal                                      บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1350 - Aquisicao de Producao - eSocial                                          บฑฑ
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

MATS1350(cMesAno, oProcess, nOpca, aLogProc, lConsolid, aFilSM0)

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
ฑฑบUso        ณ MATS1350 - S-1350 - Aquisicao de Producao - eSocial                                 บฑฑ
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
ฑฑบPrograma   ณ MATS1350    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Registros evento S-1350 - Aquisicao de Producao - eSocial                           บฑฑ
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
Function MATS1350(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)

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
		aReturn := M1350QRY(cDataIni, cDataFim, aArrayFil[nI], aFilInTaf[nI,3])

		// Efetua gravacao do modelo de dados no TAF
		If Len(aReturn) > 0
			//Tratamento para filial de envio
			cFilEnv := fTafGetFil(aArrayFil[nI], aIncons)

			M1350GRV(cIndApura, cCompete, nOpc, cFilEnv, aReturn)
		Else
			cMsgLog := OemToAnsi("Nใo foram encontratos registros referentes ao evento S1350 no perํodo informado.")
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
ฑฑบPrograma   ณ M1350QRY    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Query registros S-1350 - Aquisicao de Producao - eSocial                            บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cDataIni  - Data inicial para pesquisa de titulos                                   บฑฑ
ฑฑบ           ณ cDataFim  - Data final para pesquisa de titulos                                     บฑฑ
ฑฑบ           ณ cEstab    - Estabelecimento centralizador                                           บฑฑ
ฑฑบ           ณ aFilsTAF  - Array com as filiais centralizadora e centralizadas                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1350 - S-1350 - Aquisicao de Producao - eSocial                                 บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1350QRY(cDataIni, cDataFim, cEstab, aFilsTAF)

Local aTitulos		:= {}
Local aTpAquis		:= {}
Local aFornec		:= {}
Local aReturn		:= {}
Local aSm0			:= FWLoadSM0()
Local aStru			:= SF1->(dbStruct())
Local nTotAquis		:= 0
Local nPosAquis		:= 0
Local nJ			:= 0
Local nX			:= 0
Local nTamEmp		:= Len(FWSM0Layout(,1))
Local nTamUn		:= Len(FWSM0Layout(,2))
Local nTamFil		:= Len(FWSM0Layout(,3))
Local nPosProd		:= 0
Local nPosNF		:= 0
Local nPosFil		:= ASCan(aSm0,{|x| x[SM0_CODFIL] == cEstab })
Local cQuery		:= ""
Local cEmissaoNF	:= ""
Local cTpInsc		:= "1"
Local cTamComp		:= cValToChar(nTamEmp+nTamUn)
Local cAliasQry		:= GetNextAlias()
Local cInscEstab	:= aSm0[nPosFil][SM0_CGC]

// Montagem da query para pesquisa de titulos
cQuery := "SELECT "
cQuery += "SF1.F1_FILIAL,SF1.F1_SERIE,SF1.F1_DOC,SF1.F1_EMISSAO,SF1.F1_FORNECE,SF1.F1_LOJA,SF1.F1_VALBRUT,SF1.F1_BASEINS,SF1.F1_INSS,SF1.F1_FORMUL,"
cQuery += "SD1.D1_ITEM,SD1.D1_COD,SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_DOC,SD1.D1_BASEISS,SD1.D1_BASEINS,SD1.D1_TOTAL,"
cQuery += "SE2.E2_NATUREZ,SE2.E2_INSS,SE2.E2_ORIGEM,SE2.E2_NUM,SE2.E2_PREFIXO,SE2.E2_FORNECE,SE2.E2_LOJA,SE2.E2_PARCELA,SE2.E2_EMISSAO,SE2.E2_BASEINS,"
cQuery += "SA2.A2_CGC,SA2.A2_INDRUR "

cQuery += "FROM " + RetSQLname("SF1") +  " SF1 "

cQuery += "JOIN " + RetSQLname("SD1") +  " SD1 ON "
cQuery += "SF1.F1_FILIAL = SD1.D1_FILIAL AND "
cQuery += "SF1.F1_DOC = SD1.D1_DOC AND "
cQuery += "SF1.F1_SERIE = SD1.D1_SERIE AND "
cQuery += "SF1.F1_FORNECE = SD1.D1_FORNECE AND "
cQuery += "SF1.F1_LOJA = SD1.D1_LOJA "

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

cQuery += " SE2.E2_INSS > 0 AND SE2.E2_PARCELA IN ('A',' ') AND "
cQuery += " SF1.F1_EMISSAO BETWEEN '" +cDataIni+ "' AND '" +cDataFim+ "' AND "
cQuery += " SE2.E2_ORIGEM = 'MATA100' AND SE2.E2_TIPO = 'NF' AND " 
cQuery += " SA2.A2_CGC <> ' ' AND SA2.A2_INDRUR IN ('1','2','3') "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
For nX := 1 to Len(aStru)
	If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
		TCSetField(cAliasQry, aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
	Endif
Next   
       
While !((cAliasQry)->(Eof()))

	// notasFiscais
	aTitulos := Array(11)
	aTitulos[1] := (cAliasQry)->E2_PREFIXO										// serie
	aTitulos[2] := (cAliasQry)->E2_NUM											// numDocto

	cEmissaoNF := Substr((cAliasQry)->E2_EMISSAO,7,2)+"/"
	cEmissaoNF += Substr((cAliasQry)->E2_EMISSAO,5,2)+"/"
	cEmissaoNF += Substr((cAliasQry)->E2_EMISSAO,1,4)
	aTitulos[3] := CTOD(cEmissaoNF)												// dtEmissaoNF

	aTitulos[4] := (cAliasQry)->D1_TOTAL										// vlrBruto
	aTitulos[5] := 0															// vlrContribDescPR
	aTitulos[6] := 0															// vlrGilratDescPR
	aTitulos[7] := 0															// vlrSenarDescPR

	// Elementos para composicao da chave da nota para somatoria dos valores
	aTitulos[8] := (cAliasQry)->F1_FILIAL
	aTitulos[9] := (cAliasQry)->F1_FORNECE
	aTitulos[10] := (cAliasQry)->F1_LOJA
	aTitulos[11] := (cAliasQry)->F1_FORMUL

	// tipoAquisicao
	If Len(aTpAquis) > 0
		nPosAquis := Ascan(aTpAquis, {|x| x[1] == (cAliasQry)->A2_INDRUR})
	EndIf
	If nPosAquis == 0
		AADD(aTpAquis,Array(2))
		nPosAquis := Len(aTpAquis)
		aTpAquis[nPosAquis][1] := (cAliasQry)->A2_INDRUR						// indAquisicao
		aTpAquis[nPosAquis][2] := 0												// vlrTotalAquisicao
	EndIf

	// Array aProdutor
	nPosProd := 0
	If Len(aTpAquis[nPosAquis]) > 2
		nPosProd := Ascan(aTpAquis[nPosAquis][3], {|x| x[2] == (cAliasQry)->A2_CGC})
	EndIf

	If nPosProd == 0
		// ideProdutor
		aFornec := Array(7)
		aFornec[1] := cTpInsc													// tpInscricao
		aFornec[2] := (cAliasQry)->A2_CGC										// nrInscricao
		aFornec[3] := aTitulos[4]												// vlrBruto
		aFornec[4] := aTitulos[5]												// vlrContribDescPR
		aFornec[5] := aTitulos[6]												// vlrGilratDescPR
		aFornec[6] := aTitulos[7]												// vlrSenarDescPR
		aFornec[7] := ""														// nrProcJud

		AADD(aFornec,{aClone(aTitulos)})
		AADD(aTpAquis[nPosAquis],{aClone(aFornec)})
	Else
		If Len(aTpAquis[nPosAquis]) > 0
			nPosNF := Ascan(aTpAquis[nPosAquis][3][nPosProd][8], {|x| x[8]+x[2]+x[1]+x[9]+x[10]+x[11] == (cAliasQry)->F1_FILIAL+;
																											(cAliasQry)->E2_NUM+;
																											(cAliasQry)->E2_PREFIXO+;
																											(cAliasQry)->F1_FORNECE+;
																											(cAliasQry)->F1_LOJA+;
																											(cAliasQry)->F1_FORMUL})
		EndIf
		// Verifica se a nota ja consta no array e efetua a soma dos valores
		If nPosNF == 0
			AADD(aTpAquis[nPosAquis][3][nPosProd][8],aClone(aTitulos))
		Else
			aTpAquis[nPosAquis][3][nPosProd][8][nPosNF][4] += aTitulos[4]		// vlrBruto
			aTpAquis[nPosAquis][3][nPosProd][8][nPosNF][5] += aTitulos[5]		// vlrContribDescPR
			aTpAquis[nPosAquis][3][nPosProd][8][nPosNF][6] += aTitulos[6]		// vlrGilratDescPR
			aTpAquis[nPosAquis][3][nPosProd][8][nPosNF][7] += aTitulos[7]		// vlrSenarDescPR
		EndIf

		// Efetua soma dos valores das notas para o Produtor
		aTpAquis[nPosAquis][3][nPosProd][3] += aTitulos[4]						// vlrBruto
		aTpAquis[nPosAquis][3][nPosProd][4] += aTitulos[5]						// vlrContribDescPR
		aTpAquis[nPosAquis][3][nPosProd][5] += aTitulos[6]						// vlrGilratDescPR
		aTpAquis[nPosAquis][3][nPosProd][6] += aTitulos[7]						// vlrSenarDescPR
	EndIf

	aTpAquis[nPosAquis][2] += aTitulos[4]										// vlrTotalAquisicao

	(cAliasQry)->(dbSkip())
EndDo

// Array aReturn
If Len(aTpAquis) > 0
	AADD(aReturn,{	cTpInsc,	;												// tpInscricao
					cInscEstab,	;												// nrInscricao
					{aClone(aTpAquis)}})										// Array aTpAquis
EndIf

If SELECT(cAliasQry)>0
	 (cAliasQry)->(DbCloseArea())
EndIf

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออัอออออออออออออหอออออออัออออออออออออออออออออออออออออออออออออออออออษออออออัอออออออออออออปฑฑ
ฑฑบPrograma   ณ M1350GRV    บAutor  ณTOTVS                                     บ Data ณ  09/24/14   บฑฑ
ฑฑฬอออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออออออออออออออออออออออออฬออออออุอออออออออออออนฑฑ
ฑฑบDesc.      ณ Gravacao regs. S-1350 - Aquisicao de Producao - eSocial                             บฑฑ
ฑฑบ           ณ                                                                                     บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametros ณ cIndApura - Indicador de apuracao (1 - Normal / 2 - 13 salario)                     บฑฑ
ฑฑบ           ณ cCompete  - Competencia para geracao dos eventos                                    บฑฑ
ฑฑบ           ณ nOpc      - Opcao a executar                                                        บฑฑ
ฑฑบ           ณ cFilEnv   - Filial centralizadora para envio das informacoes                        บฑฑ
ฑฑบ           ณ aReturn   - Array com dados de titulos para gravacao                                บฑฑ
ฑฑฬอออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso        ณ MATS1350 - S-1350 - Aquisicao de Producao - eSocial                                 บฑฑ
ฑฑศอออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function M1350GRV(cIndApura, cCompete, nOpc, cFilEnv, aReturn)

Local aChave	:= {}
Local aIncons	:= {}
Local aTpAquis	:= {}
Local aProdutor	:= {}
Local aTitulos	:= {}
Local nCMS		:= 0
Local nJ		:= 0
Local nCMT		:= 1
Local nCMU		:= 1
Local nCMV		:= 1
Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0
Local nI		:= 0
Local cXml		:= ""
Local cCmpsNoUpd:= ""
Local cInfEvento:= ""
Local cCMSPath	:= ""
Local cCMTPath	:= ""
Local cCMUPath	:= ""
Local cCMVPath	:= ""
Local oDados	:= Nil
Local oModel	:= Nil

/*
// Estrutura do array aReturn
aReturn[N][1]	= tpInscricao
aReturn[N][2]	= nrInscricao

// Estrutura do array aTpAquis
aTpAquis[N][1]	= indAquisicao
aTpAquis[N][2]	= vlrTotalAquisicao

// Estrutura do array aProdutor
aProdutor[N][1]	= tpInscricao
aProdutor[N][2]	= nrInscricao
aProdutor[N][3]	= vlrBruto
aProdutor[N][4]	= vlrContribDescPR
aProdutor[N][5]	= vlrGilratDescPR
aProdutor[N][6]	= vlrSenarDescPR
aProdutor[N][7]	= nrProcJud

// Estrutura do array aTitulos
aTitulos[N][1]	= serie
aTitulos[N][2]	= numDocto
aTitulos[N][3]	= dtEmissaoNF
aTitulos[N][4]	= vlrBruto
aTitulos[N][5]	= vlrContribDescPR
aTitulos[N][6]	= vlrGilratDescPR
aTitulos[N][7]	= vlrSenarDescPR
*/

// Variaveis utilizadas para trabalhar com XML
//cXml := xFunLerXML()

//oDados := TXmlManager():New() 
//oDados:Parse(cXml)

//Aadd( aChave, { "C", "CMR_NOMEVE", "S1350",   .T. } )
Aadd( aChave, { "C", "CMR_INDAPU", cIndApura, .T. } )
Aadd( aChave, { "C", "CMR_PERAPU", cCompete,  .T. } )

Begin Transaction
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFuncao para validar se a operacao desejada pode ser realizadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If FTafVldOpe( 'CMR', 2, @nOpc, cFilEnv, @aIncons, aChave, @oModel, 'TAFA272', cCmpsNoUpd )

		If nOpc <> 5 
		   	oModel:LoadValue( "MODEL_CMR", "CMR_FILIAL", CMR->CMR_FILIAL )
//			oModel:LoadValue( 'MODEL_CMR', 'CMR_NOMEVE', "S1350" )
			oModel:LoadValue( 'MODEL_CMR', 'CMR_INDAPU', cIndApura )
			oModel:LoadValue( 'MODEL_CMR', 'CMR_PERAPU', cCompete )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณINICIO CMS - <ideEstabAdquirente>ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nCMS := 1
			cCMSPath := cInfEvento + "/infoAquisProducao/ideEstabAdquirente[" + AllTrim(Str(nCMS)) + "]"

			//Deleta as linhas existentes se for alteracao
			If nOpc == 4 //.And. oDados:XPathHasNode( cCMSPath )
				For nJ := 1 To oModel:GetModel( 'MODEL_CMS' ):Length()
					oModel:GetModel( 'MODEL_CMS' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CMS' ):DeleteLine()
				Next nJ
			EndIf 

			//Alimenta o modelo CMS
//			While oDados:XPathHasNode( cCMSPath )
			For nX := 1 To Len(aReturn)
				If nOpc == 4 .Or. nCMS > 1
					// Informa que a linha esta valida para que seja incluida uma nova linha
					oModel:GetModel( "MODEL_CMS" ):LVALID := .T.

					// Inclui uma linha a cada volta do laco
					oModel:GetModel( "MODEL_CMS" ):AddLine()
				EndIf

				// Grava dados no model
				oModel:LoadValue( "MODEL_CMS", "CMS_TPINSC", aReturn[nX][1])
				oModel:LoadValue( "MODEL_CMS", "CMS_INSCES", aReturn[nX][2])

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณINICIO CMT - <tipoAquisicao>ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				nCMT := 1
				cCMTPath := cCMSPath + "/tipoAquisicao[" + AllTrim(Str(nCMT)) + "]"

				//Deleta as linhas existentes se for alteraca
				If nOpc == 4 //.And. oDados:XPathHasNode( cCMTPath )
					For nJ := 1 To oModel:GetModel( 'MODEL_CMT' ):Length()
						oModel:GetModel( 'MODEL_CMT' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMT' ):DeleteLine()
					Next nJ
				EndIf

				//Alimenta o modelo CMT
//				While oDados:XPathHasNode( cCMTPath )
				If Len(aReturn[nX]) > 2
					aTpAquis := aClone(aReturn[nX][3][1])
				EndIf
				For nY := 1 To Len(aTpAquis)
					If nOpc == 4 .Or. nCMT > 1
						// Informa que a linha esta valida para que seja incluida uma nova linha
						oModel:GetModel( "MODEL_CMT" ):LVALID := .T.

						// Inclui uma linha a cada volta do laco
						oModel:GetModel( "MODEL_CMT" ):AddLine()
					EndIf

					// Grava dados no model
					oModel:LoadValue( "MODEL_CMT", "CMT_INDAQU", aTpAquis[nY][1])
					oModel:LoadValue( "MODEL_CMT", "CMT_VLAQUI", aTpAquis[nY][2])

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณINICIO CMU - <ideProdutor>ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					nCMU := 1
					cCMUPath := cCMTPath + "/ideProdutor[" + AllTrim(Str(nCMU)) + "]"

					//Deleta as linhas existentes se for alteracao
					If nOpc == 4 //.And. oDados:XPathHasNode( cCMUPath )
						For nJ := 1 To oModel:GetModel( 'MODEL_CMU' ):Length()
							oModel:GetModel( 'MODEL_CMU' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CMU' ):DeleteLine()
						Next nJ
					EndIf

//					While oDados:XPathHasNode( cCMUPath )
					If Len(aTpAquis[nY]) > 2
						aProdutor := aClone(aTpAquis[nY][3])
					EndIf
					For nZ := 1 To Len(aProdutor)
						If nOpc == 4 .Or. nCMU > 1
							// Informa que a linha esta valida para que seja incluida uma nova linha
							oModel:GetModel( "MODEL_CMU" ):LVALID := .T.

							// Inclui uma linha a cada volta do laco
							oModel:GetModel( "MODEL_CMU" ):AddLine()
						EndIf

						// Grava dados no model
						oModel:LoadValue( "MODEL_CMU", "CMU_TPINSC", aProdutor[nZ][1])
						oModel:LoadValue( "MODEL_CMU", "CMU_INSCPR", aProdutor[nZ][2])
						oModel:LoadValue( "MODEL_CMU", "CMU_VLBRUT", aProdutor[nZ][3])
						oModel:LoadValue( "MODEL_CMU", "CMU_VLCONT", aProdutor[nZ][4])
						oModel:LoadValue( "MODEL_CMU", "CMU_VLGILR", aProdutor[nZ][5])
						oModel:LoadValue( "MODEL_CMU", "CMU_VLSENA", aProdutor[nZ][6])

						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณINICIO CMV - <notasFiscais>ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู						
						nCMV := 1
						cCMVPath := cCMUPath + "/notasFiscais[" + AllTrim(Str(nCMV)) + "]"

						//Deleta as linhas existentes se for altera็ใo
						If nOpc == 4 //.And. oDados:XPathHasNode( cCMVPath )
							For nJ := 1 To oModel:GetModel( 'MODEL_CMV' ):Length()
								oModel:GetModel( 'MODEL_CMV' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CMV' ):DeleteLine()
							Next nJ
						EndIf

//						While oDados:XPathHasNode( cCMVPath )
						If Len(aProdutor[nZ]) > 7
							aTitulos := aClone(aProdutor[nZ][8])
						EndIf
						For nI := 1 To Len(aTitulos)
							If nOpc == 4 .Or. nCMV > 1
								// Informa que a linha estแ vแlida para que seja incluํda uma nova linha
								oModel:GetModel( "MODEL_CMV" ):LVALID := .T. 

								// Inclui uma linha a cada volta do la็o
								oModel:GetModel( "MODEL_CMV" ):AddLine()
							EndIf
							
							// Grava dados no model
							oModel:LoadValue( "MODEL_CMV", "CMV_SERIE",  aTitulos[nI][1])
							oModel:LoadValue( "MODEL_CMV", "CMV_NUMDOC", aTitulos[nI][2])
							oModel:LoadValue( "MODEL_CMV", "CMV_DTEMIS", aTitulos[nI][3])
							oModel:LoadValue( "MODEL_CMV", "CMV_VLBRUT", aTitulos[nI][4])
							oModel:LoadValue( "MODEL_CMV", "CMV_VLCONT", aTitulos[nI][5])
							oModel:LoadValue( "MODEL_CMV", "CMV_VLGILR", aTitulos[nI][6])
							oModel:LoadValue( "MODEL_CMV", "CMV_VLSENA", aTitulos[nI][7])

							nCMV++
							cCMVPath := cCMUPath + "/notasFiscais[" + AllTrim(Str(nCMV)) + "]"
//						EndDo
						Next nI
						//ฺฤฤฤฤฤฤฤฟ
						//ณFIM CMVณ
						//ภฤฤฤฤฤฤฤู

//						If oDados:XPathHasNode( cCMUPath + "/infoProcJudicial" )
							oModel:LoadValue( "MODEL_CMU", "CMU_NRPROC", aProdutor[nZ][7])
//						EndIf

						nCMU++
						cCMUPath := cCMTPath + "/ideProdutor[" + AllTrim(Str(nCMU)) + "]"
//					EndDo
					Next nZ
					//ฺฤฤฤฤฤฤฤฟ
					//ณFIM CMUณ
					//ภฤฤฤฤฤฤฤู

					nCMT++
					cCMTPath := cCMSPath + "/tipoAquisicao[" + AllTrim(Str(nCMT)) + "]"
//				EndDo            	
				Next nY
				//ฺฤฤฤฤฤฤฤฟ
				//ณFIM CMTณ
				//ภฤฤฤฤฤฤฤู            	

            	nCMS++
            	cCMSPath := cInfEvento + "/infoAquisProducao/ideEstabAdquirente[" + AllTrim(Str(nCMS)) + "]"
			//EndDo
			Next nX
			//ฺฤฤฤฤฤฤฤฟ
			//ณFIM CMSณ
			//ภฤฤฤฤฤฤฤู

		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEfetiva a opera็ใo desejadaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FWFormCommit( oModel )
		lRet := .T.							 			   
		
		oModel:DeActivate()		         			    							
	EndIf  
End Transaction

Return (aReturn)
