#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA973FSTº Autor ³ Carlos A. Queiroz  º Data ³  28/04/2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento multi-thread da opção 'Submeter' na interface º±±
±±º          ³de Envio XML Tiss.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Totvs                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA973FST(cFileXml, aDados, cTissVer,l974,cSeqBXX,cTipGui,aRet,_oProcess)

LOCAL cHoraIniT := Time()
LOCAL nQtd      := 0
LOCAL nRecAtu
LOCAL nHorIni
LOCAL cArqLog  := "PLSLGRV.LOG"

LOCAL nThreads := 0
LOCAL nCont
LOCAL aRegs    := {}

Local aDadosAux  := {}
Local nLenArray  := 0
Local nCont1     := 0
Local nCont2     := 0
Local nContThr   := 0
Local cRdaVar    := ""
Local nCount     := 0
Local nCount1    := 0
Local nCount2    := 0
Local aValRetItem:= {}
Local aRetXMLVlr := {}
Local aDadXMLVlr := Array(15)

PRIVATE lFinal   := .T.
PRIVATE __cLastTime
PRIVATE aThreads := {}
Private aValRet := {}
Private aGlbRet := {}
Private lTimer   := .T.
Private nProcCount := 0
Private nRegua2 := 0
Private cRandVar := alltrim(STR(Randomize(1,32000)))
Private aDadosGer:= aClone(aDados)

// Tratamento do aDados para distribuir em vários arrays
For nCount := 1 to Len(aDados)
	If "nSeqGui" $ aDados[nCount][3]
		aadd(aRegs,nCount)
		nThreads++
	EndIf
	
	//Ponto de Entrada para tratar os valores enviados
	if ExistBlock("PLSXMLVLR")
	
		do case
			case aDados[nCount,1] == "DATAEXECUCAO"
				aDadXMLVlr[01] := PLSAJUDAT(aDados[nCount,3])
			case aDados[nCount,1] == "HORAINICIAL"
				aDadXMLVlr[02] := aDados[nCount,3]
			case aDados[nCount,1] == "HORAFINAL"
				aDadXMLVlr[03] := aDados[nCount,3]
			case aDados[nCount,1] == "CODIGOTABELA"
				aDadXMLVlr[04] := aDados[nCount,3]
			case aDados[nCount,1] == "CODIGOPROCEDIMENTO"
				aDadXMLVlr[05] := aDados[nCount,3]
			case aDados[nCount,1] == "CODIGODESPESA"
				aDadXMLVlr[06] := aDados[nCount,3]
			case aDados[nCount,1] == "UNIDADEMEDIDA"
				aDadXMLVlr[07] := aDados[nCount,3]
			case aDados[nCount,1] == "QUANTIDADEEXECUTADA"
				aDadXMLVlr[08] := Val(aDados[nCount,3])
			case aDados[nCount,1] == "VIAACESSO"
				aDadXMLVlr[09] := aDados[nCount,3]
			case aDados[nCount,1] == "TECNICAUTILIZADA"
				aDadXMLVlr[10] := aDados[nCount,3]
			case aDados[nCount,1] == "VALORUNITARIO"
				aDadXMLVlr[11] := Val(aDados[nCount,3])
			case aDados[nCount,1] == "VALORTOTAL"
				aDadXMLVlr[12] := Val(aDados[nCount,3])
			case aDados[nCount,1] == "REDUCAOACRESCIMO"
				aDadXMLVlr[13] := aDados[nCount,3]
		endcase
		
		//Se for a tag de valor total significa que todos os valores anteriores ja foram atribuidos
		if aDados[nCount,1] == "VALORTOTAL" .OR. (cTipgui == "01" .AND. aDados[nCount,1] == "VALORPROCEDIMENTO")
			//Faz uma copia do aDados
			aDadXMLVlr[14] := aClone(aDados)
			//Informa que a chamada esta sendo realizada na submissao
			aDadXMLVlr[15] := "1"
			
			If cTipGui == "01" //Guia de consulta não possui a tag de quantidade. Seu valor padrão é 1.
				aDadXMLVlr[08]:= 1
			EndIF
			
			//Executa o PE
			aRetXMLVlr := ExecBlock("PLSXMLVLR",.F.,.F.,aDadXMLVlr)
			//Incrementa a variavel de valor total da guia
			nValTotG += aRetXMLVlr[2]
			//Libera o Array para a proxima Guia
			PlsFreArr(@aDadXMLVlr)
			aDadXMLVlr := Array(15)
		endif
	
	endif
	
Next nCount


// Montam os arrays dinamicamente de acordo com as quebras
For nCount1 := 1 to len(aRegs)
	aadd(aDadosAux,{})
	If nCount1 <> len(aRegs)
		nLenArray := aRegs[nCount1+1]-1
	Else
		nLenArray := Len(aDados)-1
	EndIf
	For nCount2 := aRegs[nCount1] to nLenArray
		
		If nCount2 == aRegs[nCount1]
			aadd(aDadosAux[nCount1],aClone(aDados[1]))
			aadd(aDadosAux[nCount1],aClone(aDados[2]))
			aadd(aDadosAux[nCount1],aClone(aDados[3]))
			aadd(aDadosAux[nCount1],aClone(aDados[4]))
			aadd(aDadosAux[nCount1],aClone(aDados[5]))
			aadd(aDadosAux[nCount1],aClone(aDados[6]))
			aadd(aDadosAux[nCount1],aClone(aDados[7]))
			aadd(aDadosAux[nCount1],aClone(aDados[8]))
		EndIf
		
		aadd(aDadosAux[nCount1],aClone(aDados[nCount2]))
		
	Next nCount2
	aadd(aDadosAux[nCount1],aClone(aDados[Len(aDados)]))
Next nCount1



For nCont := 1 To nThreads
	aadd(aThreads,{{aRegs[nCont]},;           //Array com os Recnos das Pegs
	"ThrPlsSub"+cRandVar+StrZero(nCont,3),; //Codigo ad Theard
	"Não",;                        //Aberta Sim Ou Nao
	nCont,;                       //Total de Eventos
	0,;                         //% concluido
	"",;                        //Hora Inicio
	"",;                        //Hora Fim
	"",;                        //Tempo Total
	"ThrPlsStaSub"+cRandVar+StrZero(nCont,3),; //Status do Processo...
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

If IsInCallStack("PLRRJOB")
	// Esse item se faz necessario devido que quando estiver vindo da importação via roboxml e utilizarmos 
	//a multthreds, ao chamar o StarJob PLSXMLBATCH o retorno dessa função é somente binario, a rotina nao estava
	//trazendo o retorno da validação PNewVldXML, assim ocasionado importação de arquivos com criticas.
	//Esse item so ocorre quando utilizamos o StartJob a a função PutGlbValue não tras o retorno dos arrays necessario
	// para continuar a validação do XML.
	
	For nCont := 1 To  Len(aThreads)
		If aThreads[nCont,4] > 0
			aValRetItem := PNewVldXML(cFileXml, aDadosAux[nCont], cTissVer,l974,cSeqBXX,cTipGui,,aDadosGer)
			aadd(aValRet,aValRetItem)
		Endif
	Next
Endif


For nCont := 1 To  Len(aThreads)
	If aThreads[nCont,4] > 0
		PutGlbValue(aThreads[nCont,2], "0" )
		GlbUnLock()
		
		PutGlbValue(aThreads[nCont,9], "0" )
		GlbUnLock()
		
		aThreads[nCont,6] :=	 Time()
		
		PutGlbVars("GlbAret"+alltrim(str(nCont)),aRet)
		GlbUnLock()
		If !IsInCallStack("PLRRJOB")
			//aRet:= PLSXMLBATCH(cEmpAnt,cFilAnt,@aThreads,nCont,cHoraIniT,cFileXml, aDadosAux[nCont], cTissVer,l974,cSeqBXX,cTipGui,cRandVar,aDadosGer)
			StartJob("PLSXMLBATCH()",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads ,nCont,cHoraIniT,cFileXml, aDadosAux[nCont], cTissVer,l974,cSeqBXX,cTipGui,cRandVar,aDadosGer)
		Else
			If !aValRet[nCont,1] // se nao existir criticar dessa Guia efetuo a importação
	        //aRet:= PLSXMLBATCH(cEmpAnt,cFilAnt,@aThreads,nCont,cHoraIniT,cFileXml, aDadosAux[nCont], cTissVer,l974,cSeqBXX,cTipGui,cRandVar,aDadosGer)
				StartJob("PLSXMLBATCH()",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads ,nCont,cHoraIniT,cFileXml, aDadosAux[nCont], cTissVer,l974,cSeqBXX,cTipGui,cRandVar,aDadosGer)
			Endif
		Endif	
		
	Endif
Next

sleep(4000)


If !IsInCallStack("PLRRJOB")
	_oProcess:setRegua2(Len(aThreads))
	While lTimer
		lTimer :=   StatusSubProc(aThreads,.T.,cHoraIniT,"1",_oProcess)
	EndDo
Endif	

if !ExistBlock("PLSXMLVLR")
	nValTotG  := 0
	If cTipgui == '01'
		nI := 0
		While (nI := aScan(aDados,{|x| alltrim(x[1]) == 'VALORPROCEDIMENTO'  }),(nI+1)) > 0
			nValTotG += val(aDados[nI][3])
		Enddo
	Else
		nI := 0
		While (nI := aScan(aDados,{|x| alltrim(x[1]) == 'VALORTOTAL' }),(nI+1)) > 0
			nValTotG += val(aDados[nI][3])
		Enddo
	EndIf
endif

nValTot3X := nValTotG

For nCont1:=1 to Len(aThreads)
	If !IsInCallStack("PLRRJOB")
		aValRet := {}
		aGlbRet := {}
		GetGlbVars("GlbNamesSub"+cRandVar+alltrim(str(nCont1)),@aGlbRet,@aValRet)
		cRdaVar := aValRet[2]
		If aValRet[1]==.T.
			nContThr++
		EndIf
	Else
		If aValRet[nCont1,1]==.T.
			cRdaVar := [nCont1,2]
			nContThr++
		Endif		
	Endif
Next nCont1          




If nContThr > 0
	aRet := {}
	aadd(aRet,.T.)
	aadd(aRet,cRdaVar)
	aadd(aRet,{})
	If !IsInCallStack("PLRRJOB")
		For nCont1:=1 to Len(aThreads)
			// Retorna os valores das variáveis globais
			aValRet := {}
			aGlbRet := {}
			GetGlbVars("GlbNamesSub"+cRandVar+alltrim(str(nCont1)),@aGlbRet,@aValRet)
			
			For nCont2:=1 to len(aValRet[3])
				aadd(aRet[3],aValRet[3][nCont2])
			Next nCont2
			
		Next nCont1
	Else
		For nCont1:=1 to Len(aThreads)
			// Retorna os valores das variáveis globais
			For nCont2:=1 to len(aValRet[nCont1,3])
				aadd(aRet[3],aValRet[nCont1,3,nCont2])
			Next nCont2
			
		Next nCont1
	Endif
Else
	
	aRet := {}
	aadd(aRet,.F.)
	aadd(aRet,cRdaVar)
	aadd(aRet,{})
	
EndIf


Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSXMLBATCH³ Autor ³ Carlos A. Queiroz³ Data ³ 28/04/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Roda processo theard.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSXMLBATCH(cEmp,cFil,aThreads,nCont,cHoraIniT,cFileXml, aDadosXML, cTissVer,l974,cSeqBXX,cTipGui,cRandVar,aDadosGer,aRet)

Local aGlbPut := {}
Local aRet    := {}
PRIVATE aRotina:={} 

RpcSetType ( 3 )

RpcSetEnv( cEmp, cFil,,,'PLS')

ClearGlbValue(aThreads[nCont,2])
PutGlbValue(aThreads[nCont,2], "1" )
GlbUnLock()


// Alimenta variável global
PutGlbValue("X15CONT","0")
GlbUnLock()
   
If !IsInCallStack("PLRRJOB") // Quando for pelo ROBOXml essa validação ja foi feita
	aRet := PNewVldXML(cFileXml, aDadosXML, cTissVer,l974,cSeqBXX,cTipGui,,aDadosGer)
Endif	


// Alimenta valores das variáveis globais
aGlbPut := {}
ClearGlbValue("GlbNamesSub"+cRandVar+alltrim(str(nCont)))

aadd(aGlbPut,{"aThreads"+cRandVar+alltrim(str(nCont)),"Retorno"})

PutGlbVars("GlbNamesSub"+cRandVar+alltrim(str(nCont)),aGlbPut,aRet)

ClearGlbValue(aThreads[nCont,9])
PutGlbValue(aThreads[nCont,9], "1" )
GlbUnLock()

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³StatusSubProc³ Autor ³ Carlos A. Queiroz ³ Data ³ 28/04/2015 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Analisa status do processamento.					           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function StatusSubProc(aThreads,lRefresh,cHoraIniT,cTipo,_oProcess)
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
	For nCont := nRegua2 to Len(aThreads)
		_oProcess:IncRegua2("Submetida(s) ["+cValToChar(nFinalCount)+"] guia(s) de um total de ["+cValToChar(Len(aThreads))+"]")
	Next nCont
	
	lFinal := .F.
	lTimer := .F.
	sleep(2000)
	
Else
	If nProcCount <> nFinalCount
		_oProcess:IncRegua2("Submetida(s) ["+cValToChar(nFinalCount)+"] guia(s) de um total de ["+cValToChar(Len(aThreads))+"]")
		nRegua2++
	EndIf
	nProcCount := nFinalCount
	
	lTimer := .T.
	sleep(1000)
EndIf

Return(lTimer)
