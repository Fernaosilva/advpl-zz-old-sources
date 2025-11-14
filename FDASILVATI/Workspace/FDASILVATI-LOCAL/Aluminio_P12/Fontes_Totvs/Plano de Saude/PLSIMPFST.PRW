#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSIMPFSTº Autor ³ Carlos A. Queiroz  º Data ³  28/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento multi-thread da opção 'Importar' na interface º±±
±±º          ³de Envio XML Tiss.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Totvs                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLSIMPFST(oProcess,nTotGui,aMatM,lOk,l974Xml,aRet,cGuia,cNomeArq,cDatHor,aMatC,lHasAr,lHasCo,cCodPeg,aMatBWT)

LOCAL cHoraIniT := Time()
LOCAL nThreads := 0
LOCAL nCont
Local aDadosAux  := {}
Local nCont1     := 0
Local nContThr   := 0
Local cGlbName   := ""

PRIVATE lFinal   := .T.
PRIVATE __cLastTime
PRIVATE aThreads := {}
Private aValRet := {}
Private aGlbRet := {}
Private _aXRet    := {}
Private lTimer   := .T.
Private nProcCount := 0
Private nRegua2 := 0
Private cRandVar := alltrim(STR(Randomize(1,32000)))

Default aMatBWT:={}

nThreads := nTotGui

For nCont := 1 To nThreads
	aadd(aThreads,{{nCont},;           //Array com os Recnos das Pegs
	"ThrPlsImp"+cRandVar+StrZero(nCont,3),; //Codigo ad Theard
	"Não",;                        //Aberta Sim Ou Nao
	nCont,;                       //Total de Eventos
	0,;                         //% concluido
	"",;                        //Hora Inicio
	"",;                        //Hora Fim
	"",;                        //Tempo Total
	"ThrPlsStaImp"+cRandVar+StrZero(nCont,3),; //Status do Processo...
	"BR_VERMELHO",; //Imagem Browse
	"Perc"+StrZero(nCont,3),; //Percentual concluido variavel
	nil,; //uso livre
	"ThrSPRO"+StrZero(nCont,3),; //status do processo
	"EvProc"+StrZero(nCont,3),;
	0,;
	"EvDes"+StrZero(nCont,3),;
	0,;
	"Normal",; //"Normal"
	0,;
	0,;
	.F.,;
	{}})
Next

_aXRet    := {}

For nCont := 1 To Len(aThreads)
	If aThreads[nCont,4] > 0
		ClearGlbValue(aThreads[nCont,2])
		PutGlbValue(aThreads[nCont,2], "0" )
		GlbUnLock()
		
		ClearGlbValue(aThreads[nCont,9])
		PutGlbValue(aThreads[nCont,9], "0" )
		GlbUnLock()
		
		aThreads[nCont,6] :=	 Time()
		
		StaticCall( PLSA973, PlsAjsArT, @aMatM, nCont)
		
		If lOk
			StartJob("U_PLSIMPBATCH()",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,nCont,cHoraIniT,cGuia,cNomeArq,cDatHor,aMatC,aMatM[nCont],lHasAr,lHasCo,cCodPeg,lOk,l974Xml,oProcess,nTotGui,cRandVar,aMatBWT)
			//		U_PLSIMPBATCH(cEmpAnt,cFilAnt,@aThreads,nCont,cHoraIniT,cGuia,cNomeArq,cDatHor,aMatC,aMatM[nCont],lHasAr,lHasCo,cCodPeg,lOk,l974Xml,oProcess,nTotGui,cRandVar)
		EndIf
	Endif
Next

sleep(4000)

While lTimer
	
	lTimer := StatusImpProc(aThreads,.T.,cHoraIniT,"1",nTotGui,oProcess)
	
EndDo


For nCont1:=1 to Len(aThreads)
	aValRet := {}
	aGlbRet := {}
	GetGlbVars("GlbNamesImp"+cRandVar+alltrim(str(nCont1)),@aGlbRet,@aValRet)
	nContThr++
Next nCont1

If nContThr > 0
	_aXRet := {}
	
	For nCont1:=1 to Len(aThreads)
		// Retorna os valores das variáveis globais
		aValRet := {}
		aGlbRet := {}
		GetGlbVars("GlbNamesImp"+cRandVar+alltrim(str(nCont1)),@aGlbRet,@aValRet)
		cGlbName := "GlbNamesImp"+cRandVar+alltrim(str(nCont1))
		AaDd( _aXRet, aValRet)
		ClearGlbValue(cGlbName)
	Next nCont1
	
Else
	For nCont1:=1 to Len(aThreads)
		aAdd(_aXRet,{})
	Next nCont1
EndIf

Return _aXRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSIMPBATCH³ Autor ³ Carlos A. Queiroz³ Data ³ 28/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Roda processo theard.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function PLSIMPBATCH(cEmp,cFil,aThreads,nCont,cHoraIniT,cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo,cCodPeg,lOk,_l974Xml,oProcess,nTotGui,cRandVar,aMatBWT)
Local aGlbPut := {}
Private __aXRft   := {}
PRIVATE aRotina:={}
Private l974Xml  := .F.

RpcSetType ( 3 )

RpcSetEnv( cEmp, cFil,,,'PLS')

ClearGlbValue(aThreads[nCont,2])
PutGlbValue(aThreads[nCont,2], "1" )
GlbUnLock()

l974Xml  := _l974Xml

If l974Xml
	
	__aXRft    := {}
	
	__aXRft := PLSLGSP3( cGuia,cNomeArq,cDatHor,aMatC,aMatM,lHasAr,lHasCo, .F.,cCodPeg,lOk,nCont,aMatBWT)
	
EndIf

// Alimenta valores das variáveis globais
aGlbPut := {}
ClearGlbValue("GlbNamesImp"+cRandVar+alltrim(str(nCont)))

aadd(aGlbPut,{"aThreads"+cRandVar+alltrim(str(nCont)),"Retorno"})
PutGlbVars("GlbNamesImp"+cRandVar+alltrim(str(nCont)),aGlbPut,__aXRft)


ClearGlbValue(aThreads[nCont,9])
PutGlbValue(aThreads[nCont,9], "1" )
GlbUnLock()

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³StatusImpProc³ Autor ³ Carlos A. Queiroz ³ Data ³ 28/04/2015 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Analisa status do processamento.					           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function StatusImpProc(aThreads,lRefresh,cHoraIniT,cTipo,nTotGui,oProcess)
LOCAL lSaida     := .T.
LOCAL nCont
LOCAL lTime      := .F.
LOCAL nFinalCount:= 0
DEFAULT cTipo    := "1"

For nCont := 1 To Len(aThreads)
	If aThreads[nCont,4] > 0
		
		If GetGlbValue(aThreads[nCont,9]) == "1"
			aThreads[nCont,7]  := Time()
		Endif
	Endif
Next


For nCont := 1 To Len(aThreads)
	If !Empty(aThreads[nCont,7])
		nFinalCount++
	EndIf
Next nCont

If Len(aThreads) == nFinalCount  .and. lFinal
	For nCont := nRegua2 to (nTotGui+1)
		oProcess:IncRegua2("Processada(s) ["+cValToChar(nFinalCount)+"] guia(s) de um total de ["+cValToChar(nTotGui)+"]")
	Next nCont
	
	lFinal := .F.
	lTimer := .F.
	sleep(2000)
Else
	If nProcCount <> nFinalCount
		oProcess:IncRegua2("Processada(s) ["+cValToChar(nFinalCount)+"] guia(s) de um total de ["+cValToChar(nTotGui)+"]")
		nRegua2++
	EndIf
	
	nProcCount := nFinalCount
	
	lTimer := .T.
	sleep(1000)
EndIf

Return(lTimer)