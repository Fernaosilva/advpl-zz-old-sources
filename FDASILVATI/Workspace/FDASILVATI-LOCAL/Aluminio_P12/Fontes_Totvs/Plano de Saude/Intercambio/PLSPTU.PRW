#Include "Fileio.ch"
#Include "PROTHEUS.CH"
#include "PLSMGER.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsPTU    บAutor  ณEQUIPE PLS          บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 - Pls                                                  บฑฑ
ฑฑบAlexander ณ Troca do DbSeek por MsSeek								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PlsPTU(cCodLay,cNomArq,cNovDir,lMsg)
LOCAL 	cSistem
PRIVATE cDirEnv 
PRIVATE nLinha := 0
PRIVATE aCont := {}
PRIVATE cFileMd5		:= lower( allTrim( getNextAlias() ) ) + "_" + dtos( dDataBase ) + "_" + strTran( time(),":","" ) + ".tmp"

DEFAULT cNovDir := ""
DEFAULT lMsg    := .T.

If Empty(cNovDir)
	cDirEnv := PLSMUDSIS( "\ptu\" )
Else            
	cDirEnv := PLSMUDSIS( AllTrim(cNovDir)+"\" )
EndIf	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcura o layoutณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DBSelectArea("DE9")
DBSetOrder(1)
If !MsSeek(xFilial("DE9")+cCodLay)
	MsgStop("Layout "+cCodLay+" nใo encontrado.")
	Return
EndIF                      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNa criacao do arquivo se nao existir o diretorio o mesmo vai ser criadoณ
//ณa criacao do arquivo estava na funcao PTUProc logo apos o ultimo stor  ณ
//ณ FERROR() = 430 caminho nao encontrado								  ณ
//ณAlexander 12/04/2005                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nH := FCreate(cDirEnv+cNomArq,0,,.F.) 
if FERROR() = 430 
   MakeDir(cDirEnv)
   nH := FCreate(cDirEnv+cNomArq,0,,.F.) 
endif   
if nH == -1
   MsgInfo('Nใo foi possivel CRIAR o ARQUIVO!')
   return
endif

cFileMd5 := cDirEnv + cFileMd5

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFoi trocado o parametro nome do arquivo por nH. a funcao nao vai mais criar o arquivo.	    ณ
//ณAlexander 12/04/2005                                                                 		ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Processa({|| PTUProc(cCodLay,nH)},AllTrim(DE9->DE9_DSCLAY))

If lMsg .and. File(cDirEnv+cNomArq)
   MsgInfo('Arquivo gerado. '+cDirEnv+cNomArq)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPTUProc   บAutor  ณEQUIPE PLS          บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 - Pls                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PTUProc(cCodLay,nH)
Local cCodReg
Local nJ,nI
Local cCampo 
Local lProcessa  := .T.
Private aCabDE0  := {}
Private aDadDE0  := {}
Private aTrabDE0 := {}
Private aCabDE1  := {}
Private aDadDE1  := {}
Private aTrabDE1 := {}
Private aInfoHash:= {}
Private nPosReg    := 0
Private nPosRegDE0 := 0
Private nPosRegCp1 := 0
Private nPosRegCp2 := 0
Private nPosRegCp3 := 0 
Private nPosRegCp4 := 0
Private nPosRegCp5 := 0

Private aHeader
Private cLinStr := ""
Private cNomLay := cCodLay

Store Header "DE0" to aCabDE0 For ! AllTrim(SX3->X3_CAMPO) $ "DE0_DSCLAY/DE0_DSCREG/DE0_QUERY/DE0_DSCRCP"
DbSelectArea("DE0")
DbSetOrder(1)
MsSeek(xFilial("DE0")+cCodLay)
Store COLS "DE0" TO aDadDE0 FROM aCabDE0 VETTRAB aTrabDE0 While xFilial("DE0") == DE0->DE0_FILIAL .and. cCodLay == DE0->DE0_CODLAY

Store Header "DE1" to aCabDE1 For .T.
aHeader := aClone(aCabDE1)  // MANTER COMPATIBILIDADE COM INICIALIZADORES PADRAO
DbSelectArea("DE1")
DbSetOrder(2)
MsSeek(xFilial("DE1")+cCodLay)
Store COLS "DE1" TO aDadDE1 FROM aCabDE1 VETTRAB aTrabDE1 While xFilial("DE1") == DE1->DE1_FILIAL .and. cCodLay == DE1->DE1_CODLAY

nPosReg    := GDFieldPos("DE1_CODREG",aCabDE1)
If nPosReg == 0
   MsgInfo('Favor criar, via configurador, o campo DE1_CODREG!')
   lProcessa := .F.
EndIf
nPosRegDE0 := GDFieldPos("DE0_CODREG",aCabDE0)
If nPosRegDE0 == 0
   MsgInfo('Favor criar, via configurador, o campo DE0_CODREG!')
   lProcessa := .F.
EndIf
nPosRegCp1 := GDFieldPos("DE0_CODRCP",aCabDE0)
If nPosRegCp1 == 0
   MsgInfo('Favor criar, via configurador, o campo DE0_CODRCP!')
   lProcessa := .F.
EndIf
nPosRegCp2 := GDFieldPos("DE0_CODRC2",aCabDE0)
If nPosRegCp2 == 0
   MsgInfo('Favor criar, via configurador, o campo DE0_CODRC2!')
   lProcessa := .F.
EndIf
nPosRegCp3 := GDFieldPos("DE0_CODRC3",aCabDE0)
If nPosRegCp3 == 0
   MsgInfo('Favor criar, via configurador, o campo DE0_CODRC3!')
   lProcessa := .F.
EndIf
nPosRegCp4 := GDFieldPos("DE0_CODRC4",aCabDE0)
If nPosRegCp4 == 0
   MsgInfo('Para executar esta rotina ้ necessแrio rodar o compatibilizador UPDPLSG7')
   lProcessa := .F.
EndIf
nPosRegCp5 := GDFieldPos("DE0_CODRC5",aCabDE0)
If nPosRegCp5 == 0
   MsgInfo('Para executar esta rotina ้ necessแrio rodar o compatibilizador UPDPLSG7')
   lProcessa := .F.
EndIf   
nPosRegCp6 := GDFieldPos("DE0_CODRC6",aCabDE0)
If nPosRegCp6 == 0
   MsgInfo('Para executar esta rotina ้ necessแrio rodar o compatibilizador UPDPLX84')
   lProcessa := .F.
EndIf   

If lProcessa
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArquivo criado na funcao PlsPTU. nH esta vindo da mesma funcao 	 ณ
	//ณAlexander 12/04/2005              								 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//nH := FCreate(cNomArq)             

	cLinStr := ""
	For nI := 1 to Len(aDadDE0)
		cCodReg  := GDFieldGet("DE0_CODREG",nI,,aCabDE0,aDadDE0)
		If aScan(aDadDE0,{|x|x[nPosRegCp1]==cCodReg .or. x[nPosRegCp2]==cCodReg .or. x[nPosRegCp3]==cCodReg .or. x[nPosRegCp4]==cCodReg .or. x[nPosRegCp5]==cCodReg} ) == 0
		   PtuProcReg(cCodReg,nI,nH)
		EndIf
	Next	          
	ChkGrava(nH,@cLinStr,.t.)
EndIf
PTUHash("", .T.)
FClose(nH)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPTUProcRegบAutor  ณEQUIPE PLS          บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 - Pls                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PTUProcReg(cCodReg,nPosDE0,nH)
Local cAlias
Local lPosic
Local cOrdem
Local cKey
Local cWhile
Local cValid
Local nLinDE0
Local nLinDE1
Local nPosDE1 := aScan(aDadDE1,{|x|x[nPosReg]==cCodReg } )
Local nCont   := 1
Local nJ
Local cCampo
Local cVal
Local aVar 		:= {}
Local aVar2 		:= {}
Local lSkip 		:= .T.
Local lGeraTpReg	:= .T.
Local nFlgRCP 	:= 0

If GDFieldGet("DE0_STATUS",nPosDE0,,aCabDE0,aDadDE0) # "1"  // SE ESTIVER DESATIVADO
	Return
EndIf

For nJ := 1 To Len(aCabDE0)
	cCampo := AllTrim(aCabDE0[nJ,2])
	PtuPutVar(cCampo,GDFieldGet(cCampo,nPosDE0,,aCabDE0,aDadDE0),aVar)
Next
cAlias := PtuGetVar("DE0_ALIAS",aVar)
lPosic := (PtuGetVar("DE0_POSICI",aVar)=="1")
cOrdem := PtuGetVar("DE0_POSORD",aVar)
cKey   := PtuGetVar("DE0_POSCHV",aVar)
cWhile := PtuGetVar("DE0_COND",aVar)
cValid := PtuGetVar("DE0_VALID",aVar)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ponto de entrada para tratamento se o tipo de registo sera gerado em arquivo ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If  Existblock("PLSPTUREG")
    lGeraTpReg := Execblock("PLSPTUREG",.F.,.F.,{cNomLay,cCodReg})
    If Valtype(lGeraTpReg) <> "L"
    	lGeraTpReg	:= .T.
    Endif
Endif                     

If Empty(cWhile)
	cWhile := ".T."
EndIf
If Empty(cValid)
	cValid := ".T."
EndIf
If !Empty(cAlias)
	DbSelectArea(cAlias)
	If lPosic
		If Val(cOrdem) # 0
			DbSetOrder(Val(cOrdem))
		Else
			DbSetOrder(Asc(cOrdem)-55)
		EndIf
	EndIf
	If !Empty(cKey)
		MsSeek(&cKey,.t.)
	EndIf
EndIf
While &cWhile
	nFlgRCP 	:= 0
    lSkip := .t.
	If &cValid
		nLinDE1 := nPosDE1
		While Len(aDadDE1) >= nLinDE1 .and. aDadDE1[nLinDE1,nPosReg] == cCodReg
			aVar2 	  := {} 
			For nJ := 1 To Len(aCabDE1)
				cCampo := AllTrim(aCabDE1[nJ,2])
				PtuPutVar(cCampo,GDFieldGet(cCampo,nLinDE1,,aCabDE1,aDadDE1),aVar2)
			Next
		    cVal    := &(AllTrim(PtuGetVar("DE1_REGRA",aVar2)))
		    cVal    := PadR(cVal,PtuGetVar("DE1_LAYTAM",aVar2))
		    If !Empty(cAlias) .AND. (cAlias)->(FieldPos('GERARCP')) > 0 .AND. (cAlias)->(GERARCP) == '1'
				lGeraTpReg := .F.
				nFlgRCP++
				If nFlgRCP == 1 // Valida็ใo para remover uma linha do sequenciador ja que esta linha vai ser removida do texto.
					nLinha--
				EndIf
			ElseIf !Empty(cAlias) .AND. (cAlias)->(FieldPos('GERARCP')) > 0 .AND. (cAlias)->(GERARCP) == '0'
				lGeraTpReg := .T.
			EndIf  
		    If lGeraTpReg
	  		    cLinStr += cVal
  		    Endif
		    nLinDE1++
		EndDo
	  	ChkGrava(nH,@cLinStr)
		If nLinDE1 # nPosDE1
			If lGeraTpReg
			    cLinStr+=Chr(13)+Chr(10)
		    Endif
  		    ChkGrava(nH,@cLinStr)
			If !Empty(PtuGetVar("DE0_CODRCP",aVar))
				nLinDE0 := aScan(aDadDE0,{|x|x[nPosRegDE0]==PtuGetVar("DE0_CODRCP",aVar)} )
				If nLinDE0 > 0
				    If GDFieldGet("DE0_ALIAS",nLinDE0,,aCabDE0,aDadDE0)==cAlias
				       lSkip := .F.
				    EndIf
					PtuProcReg(PtuGetVar("DE0_CODRCP",aVar),nLinDE0,nH)
				EndIf
			EndIf
			
			If !Empty(PtuGetVar("DE0_CODRC2",aVar))
				nLinDE0 := aScan(aDadDE0,{|x|x[nPosRegDE0]==PtuGetVar("DE0_CODRC2",aVar)} )
				If nLinDE0 > 0
					PtuProcReg(PtuGetVar("DE0_CODRC2",aVar),nLinDE0,nH)
				EndIf
			EndIf
			
			If !Empty(PtuGetVar("DE0_CODRC3",aVar))
				nLinDE0 := aScan(aDadDE0,{|x|x[nPosRegDE0]==PtuGetVar("DE0_CODRC3",aVar)} )
				If nLinDE0 > 0
					PtuProcReg(PtuGetVar("DE0_CODRC3",aVar),nLinDE0,nH)
				EndIf
			EndIf   
			
			If !Empty(PtuGetVar("DE0_CODRC4",aVar))
				nLinDE0 := aScan(aDadDE0,{|x|x[nPosRegDE0]==PtuGetVar("DE0_CODRC4",aVar)} )
				If nLinDE0 > 0
					PtuProcReg(PtuGetVar("DE0_CODRC4",aVar),nLinDE0,nH)
				EndIf
			EndIf
			
			If !Empty(PtuGetVar("DE0_CODRC5",aVar))
				nLinDE0 := aScan(aDadDE0,{|x|x[nPosRegDE0]==PtuGetVar("DE0_CODRC5",aVar)} )
				If nLinDE0 > 0
					PtuProcReg(PtuGetVar("DE0_CODRC5",aVar),nLinDE0,nH)
				EndIf
			EndIf

			If !Empty(PtuGetVar("DE0_CODRC6",aVar))
				nLinDE0 := aScan(aDadDE0,{|x|x[nPosRegDE0]==PtuGetVar("DE0_CODRC6",aVar)} )
				If nLinDE0 > 0
					PtuProcReg(PtuGetVar("DE0_CODRC6",aVar),nLinDE0,nH)
				EndIf
			EndIf
		EndIf
	EndIf
	
	If !Empty(cAlias)
		DbSelectArea(cAlias)
		If lSkip
  		   DbSkip()
  		EndIf   
	Else
		Exit
	EndIf
EndDo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPTUGetVar บAutor  ณEQUIPE PLS          บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 - Pls                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PTUGetVar(cCampo,aVar)
Local nPos
Local uRet                                                         
nPos := aScan(aVar,{|x|Upper(AllTrim(x[1]))==Upper(AllTrim(cCampo))})
If nPos # 0
	uRet := aVar[nPos,2]
EndIf
Return uRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPTUPutVar บAutor  ณEQUIPE PLS          บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 - Pls                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PTUPutVar(cCampo,uVal,aVar)
Local nPos
Local uRet
nPos := aScan(aVar,{|x|Upper(AllTrim(x[1]))==Upper(AllTrim(cCampo))})
If nPos # 0
	aVar[nPos,2] := uVal
Else
	aadd(aVar,{cCampo,uVal})
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPTULn     บAutor  ณEQUIPE PLS          บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o numero sequencial da linha + registro                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 - Pls                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PTULn(cTipReg,lInic,lTotal)
Local nPos
Local nRet := 0
Local nTam := 8
Local cRet
//STATIC nLinha := 0
//STATIC aCont := {}
DEFAULT lInic  := .F.
DEFAULT lTotal := .F.

If lInic
	aCont  := {}
	nLinha := 0
	Return
EndIf
If lTotal
	nPos := aScan(aCont,{|x| x[1]==cTipReg})
	If nPos # 0
		nRet := aCont[nPos,2]
	EndIf
	nTam := 4
Else
	nPos := aScan(aCont,{|x| x[1]==cTipReg})
	If nPos == 0
		aadd(aCont,{cTipReg,0})
		nPos := Len(aCont)
	EndIf
	aCont[nPos,2] := aCont[nPos,2] + 1
	
	If  Existblock("PLSPTUREG")
		lGeraTpReg := Execblock("PLSPTUREG",.F.,.F.,{cNomLay,cTipReg})
		If Valtype(lGeraTpReg) <> "L"
			lGeraTpReg:=.T.
		Endif
		If lGeraTpReg
			nLinha++
		EndIf
    Else                    
    	nLinha++
	EndIf
	nRet := nLinha
EndIf    
cRet :=StrZero(nRet,nTam)
IncProc("Processando... "+cRet)
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsPtuApl บAutor  ณ Eduardo Motta      บ Data ณ  10/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para enviar lay-outs de PTU para a base do sistema   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PlsPtuApl()
Local cPerg   := "PLSPTU"
Local cCodLay
Local cPath
If Pergunte(cPerg,.T.)
   Processa({|| PtuCopia(cCodLay,cPath)},"Aplicando LayOut na base de dados")
EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPtuCopia  บAutor  ณMicrosiga           บ Data ณ  01/10/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCopia os resgistros para a tabela principal                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PtuCopia(cCodLay,cPath)
Local aCodReg := {}
Local nPos
Local nI
Local aStruDE0 := DE0->(DbStruct())
Local aStruDE1 := DE1->(DbStruct())
Local aStruDE3 := DE3->(DbStruct())
Local aStruDE9 := DE9->(DbStruct())
Local  i

PRIVATE bPtuCpEr := .F.

   cCodLay := MV_PAR01 
   If Empty(cCodLay)
		Aviso("Aten็ใo",'ษ necessแrio preencher o parโmetro: "LayOut".',{"Ok"},2)
		Return    
   EndIf
     
   cPath   := AllTrim(MV_PAR02)
   If !File(cPath+"DE0.DBF")
      Aviso("Aten็ใo","Arquivo ["+cPath+"DE0.DBF"+"] nao encontrado.",{"Ok"},2)
      Return
   EndIf   
   ProcRegua(9)
   
   oError := ErrorBlock({|e| PtuCpErr(e)})
   Begin Sequence
	   DbCreate(cPath+"DE0BKP",aStruDE0)	   
	   DbCreate(cPath+"DE1BKP",aStruDE1)
	   DbCreate(cPath+"DE3BKP",aStruDE3)
	   DbCreate(cPath+"DE9BKP",aStruDE9)
   End Sequence
   
   If bPtuCpEr
       Return
   EndIf
         
   Use &(cPath+"DE0") New Alias DE0TMP	//DE0
   DbSelectArea("DE0TMP")
   DbGoTop()
   While !Eof()
	   RecLock("DE0TMP",.F.)
	   DE0_FILIAL:=xFilial("DE0")
	   MsUnlock()
	   DbSkip()
   Enddo
   Use &(cPath+"DE1") New Alias DE1TMP 	//DE1  
   DbSelectArea("DE1TMP")
   DbGoTop()
   While !Eof()
	   RecLock("DE1TMP",.F.)
	   DE1_FILIAL:=xFilial("DE1")
	   MsUnlock()
	   DbSkip()
   Enddo
   Use &(cPath+"DE3") New Alias DE3TMP	//DE3
   DbSelectArea("DE3TMP")
   DbGoTop()
   While !Eof()
	   RecLock("DE3TMP",.F.)
	   DE3_FILIAL:=xFilial("DE3")
	   MsUnlock()
	   DbSkip()
   Enddo
   Use &(cPath+"DE9") New Alias DE9TMP	//DE9
   DbSelectArea("DE9TMP")
   DbGoTop()
   While !Eof()
	   RecLock("DE9TMP",.F.)
	   DE9_FILIAL:=xFilial("DE9")
	   MsUnlock()
	   DbSkip()
   Enddo
   

   IncProc()
   DbSelectArea("DE0")
   Copy To &(cPath+"DE0BKP") For DE0_CODLAY == cCodLay 
   DbSetOrder(1)
   MsSeek(xFilial()+cCodLay)
   While xFilial()+cCodLay==DE0->DE0_FILIAL+DE0->DE0_CODLAY
      nPos := aScan(aCodReg,DE0->DE0_CODREG)
      If nPos == 0
         aadd(aCodReg,DE0->DE0_CODREG)
      EndIf
      DbSkip()
   EndDo   
      
   IncProc()
   DbSelectArea("DE1")
   Copy To &(cPath+"DE1BKP") For DE1_CODLAY == cCodLay 
   IncProc()
   DbSelectArea("DE3")
   Copy To &(cPath+"DE3BKP") For aScan(aCodReg,DE3->DE3_CODREG) > 0 
   IncProc()
   DbSelectArea("DE9")
   Copy To &(cPath+"DE9BKP") For DE9_CODLAY == cCodLay 
   IncProc()
   DbSelectArea("DE0")
   DbSetOrder(1)
   MsSeek(xFilial()+cCodLay)
   While xFilial()+cCodLay==DE0->DE0_FILIAL+DE0->DE0_CODLAY
      RecLock("DE0",.F.)
      DbDelete()
      DbUnlock()
      DbSkip()
   EndDo
   IncProc()
   DbSelectArea("DE1")
   DbSetOrder(1)
   MsSeek(xFilial()+cCodLay)
   While xFilial()+cCodLay==DE1->DE1_FILIAL+DE1->DE1_CODLAY
      RecLock("DE1",.F.)
      DbDelete()
      DbUnlock()
      DbSkip()
   EndDo
   IncProc()
   For nI := 1 to Len(aCodReg)
      DbSelectArea("DE3")
      DbSetOrder(1)
      MsSeek(xFilial()+aCodReg[nI])
      While xFilial()+aCodReg[nI]==DE3->DE3_FILIAL+DE3->DE3_CODREG
         RecLock("DE3",.F.)
         DbDelete()
         DbUnlock()
         DbSkip()
      EndDo
   Next
   IncProc()
   DbSelectArea("DE9")
   DbSetOrder(1)
   MsSeek(xFilial()+cCodLay)
   While xFilial()+cCodLay==DE9->DE9_FILIAL+DE9->DE9_CODLAY
      RecLock("DE9",.F.)
      DbDelete()
      DbUnlock()
      DbSkip()
   EndDo
   IncProc()
   aCodReg := {}
   DbSelectArea("DE0TMP")
   DbGoTop()
   While !Eof()
      If DE0TMP->DE0_CODLAY == cCodLay
         nPos := aScan(aCodReg,DE0TMP->DE0_CODREG)
         If nPos == 0
            aadd(aCodReg,DE0TMP->DE0_CODREG)
         EndIf   
      EndIf
      DbSkip()
   EndDo
   
   DbSelectArea("DE0")
   Append From DE0TMP For DE0TMP->DE0_CODLAY == cCodLay
   DbGoTop()
   aRecEDI:={}
   
   While !Eof()
      If DE0->DE0_CODLAY == cCodLay
		  AaDd(aRecEDI,DE0->(RECNO()))
      EndIf
      DbSkip()
   EndDo              

   For i:=1 to len(aRecEDI)
		dBgoto(aRecEDI[i])
		RecLock("DE0",.F.)
		DE0->DE0_FILIAL=xFilial("DE0")
		MsUnlock()
   Next i
   
   aRecEDI:={}

   DbSelectArea("DE1")
   Append From DE1TMP For DE1TMP->DE1_CODLAY == cCodLay
   DbGoTop()
   While !Eof()
      If DE1->DE1_CODLAY == cCodLay
		  AaDd(aRecEDI,DE1->(RECNO()))
      EndIf
      DbSkip()
   EndDo 
   
   For i:=1 to len(aRecEDI)
		dBgoto(aRecEDI[i])
	    RecLock("DE1",.F.)
		DE1->DE1_FILIAL=xFilial("DE1")
		MsUnlock()
   Next i
   
   aRecEDI:={}

   DbSelectArea("DE3")
   Append From DE3TMP For aScan(aCodReg,DE3TMP->DE3_CODREG) > 0
   
   For i=1 to len(aCodReg)
	   DbGoTop()
	   While !Eof()
	      If DE3->DE3_CODREG == aCodReg[I]
			  AaDd(aRecEDI,DE3->(RECNO()))
	      EndIf
	      DbSkip()
	   EndDo 
  Next i   

  For i:=1 to len(aRecEDI)
		DBgoto(aRecEDI[i])
	    RecLock("DE3",.F.)
		DE3->DE3_FILIAL=xFilial("DE3")
		MsUnlock()
   Next i   



   aRecEDI:={}
   DbSelectArea("DE9")
   Append From DE9TMP For DE9TMP->DE9_CODLAY == cCodLay
   
   DbGoTop()
   While !Eof()
      If DE9->DE9_CODLAY == cCodLay
	      AaDd(aRecEDI,DE9->(RECNO()))
      EndIf
      DbSkip()
   EndDo
   
    For i:=1 to len(aRecEDI)
		  dBgoto(aRecEDI[i])
	      RecLock("DE9",.F.)
	      DE9->DE9_FILIAL=xFilial("DE9")
	      MsUnlock()
   Next i


   DE0TMP->(DbCloseArea())   
   DE1TMP->(DbCloseArea())   
   DE3TMP->(DbCloseArea())   
   DE9TMP->(DbCloseArea())   
   
   
   
   DE0->(dbSetOrder(1))   
   If DE0->(MsSeek(xFilial("DE0")+cCodLay))	
   		Aviso("Aten็ใo",'LayOut: "'+AllTrim(cCodLay)+'" aplicado com sucesso.',{"Ok"},2)      		
   Else
   		Aviso("Aten็ใo",'LayOut: "'+AllTrim(cCodLay)+'" nใo encontrado.',{"Ok"},2)      		
   		Return
   EndIf     
 
Return .t.

//+------------------------------------------------------------------
/*/{Protheus.doc} ChkGrava

@author  PLS TEAM
@version P11
@since   22/09/16
/*/
//+------------------------------------------------------------------ 
Function ChkGrava(nH,cLinStr,lForce)
DEFAULT lForce := .F.
If Len(cLinStr) > 10240 .or. lForce
   PTUHash(cLinStr)
   FWrite(nH,cLinStr,Len(cLinStr))   
   cLinStr := ""
EndIf   
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ PLSMUDSIS  ณ Autor ณ Alexander           ณ Data ณ 05.10.07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Verifica o sistema operacional usado e ajusta as barras	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSMUDSIS(cConteudo)

If  !ISSRVUNIX()
	cConteudo := StrTran(cConteudo,"/","\")
Else
	cConteudo := StrTran(cConteudo,"\","/")
EndIf   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fim da rotina															   |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
Return cConteudo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ PtuCpErr   ณ Autor ณ TOTVS             ณ Data ณ 18/11/2010 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Verifica se o caminho informado pelo usuแrio ้ vแlido	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PtuCpErr(e)
	If e:gencode > 0 .And. !bPtuCpEr
		MsgAlert("Caminho informado no parโmetro ้ invแlido!" +chr(10) +chr(10)+ e:Description)
		bPtuCpEr := .T.
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PTUHash
Funcao de gera็ใo do hash para o PTU Batch, implementado na versใo 8.0

@author  Lucas Nonato
@version P11
@since   22/09/16
/*/
//------------------------------------------------------------------- 
Function PTUHash(cLin, lEnd, nHandle)
	local cHash			:= ""
	local nHash			:= 1
	local nTam 			:= 0
	local lGeraHash 	:= .T.
	local cFnHash     := "MD5File"	// Definicao da fun็ใo MD5File
	local nHdlMd5

	default lEnd 		:= .F.
	default nHandle		:= 0

	// Validacao para nao gerar o hash em versoes antigas, 
	// lGeraHash iniciado como .T. devido a alguns layous nao utilizarem as funcoes genericas para exportacao
	if( select( 'DE9' ) > 0 .And. allTrim( DE9->DE9_VERLAY ) < '8.0' )
		lGeraHash := .F.
	EndIf

	if( lGeraHash )
		if( !lEnd )
			if (! file( cFileMd5 ) )
				nHdlMd5 := fCreate( cFileMd5,0,,.F. )
			else
				nHdlMd5 := fOpen( cFileMd5,FO_READWRITE + FO_SHARED )
			endif
		
			if ( nHdlMd5 >= 0 )
			 	nTam := fSeek( nHdlMd5,0,2 )
				cHash := strTran( cLinStr,chr( 13 ) + chr( 10 ),"" )
				fWrite( nHdlMd5,cHash,len( cHash ) )
				fClose( nHdlMd5 )
			else
				conout( "Nใo foi possํvel criar arquivo MD5" )
			endIf
		Else
			// Utilizado a macro-execucao por solicitacao da tecnologia, para evitar  
			// erro na funcao MD5File decorrente a utilizacao de binarios mais antigos
			cHash := padR( PTULN( "R998" ),8 ) + '998' + padR( &( cFnHash + "('" + cFileMd5 + "',2)" ), 32 )
		
			if( nHandle <> 0 )
				fWrite( nHandle,cHash,len( cHash ) )
			else
				fWrite( nH,cHash,len( cHash ) )
			endIf

			if( file( cFileMd5 ) )
				fClose( nHdlMd5 )
				fErase( cFileMd5 )
			endIf
		endIf
	endIf
return

//-------------------------------------------------------------------
/*/{Protheus.doc} RetPonto
Remove caracter especial para nใo ocorrer erro na valida็ใo do WebStart
@author Lucas Nonato
@since  07/12/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function RetPonto(cExp)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Corrige campos...                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cExp := StrTran(cExp," "," ") 
cExp := StrTran(cExp," "," ") 
cExp := StrTran(cExp,"	"," ")  
cExp := StrTran(cExp,"-"," ")                                       
cExp := StrTran(cExp,"."," ")
cExp := StrTran(cExp,"ด"," ") 
cExp := StrTran(cExp,","," ") 
cExp := StrTran(cExp,"("," ") 
cExp := StrTran(cExp,")"," ") 
cExp := StrTran(cExp,"/"," ") 
cExp := StrTran(cExp,"\"," ") 
cExp := StrTran(cExp,":"," ") 
cExp := StrTran(cExp,"^"," ")
cExp := StrTran(cExp,"*"," ")
cExp := StrTran(cExp,"$"," ")
cExp := StrTran(cExp,"#"," ")
cExp := StrTran(cExp,"!"," ")
cExp := StrTran(cExp,"["," ")
cExp := StrTran(cExp,"]"," ")
cExp := StrTran(cExp,"?"," ")
cExp := StrTran(cExp,";"," ")
cExp := StrTran(cExp,"็","c")
cExp := StrTran(cExp,"`"," ")
cExp := StrTran(cExp,Chr(166)," ")
cExp := StrTran(cExp,Chr(167)," ")
cExp := StrTran(cExp,"แ","a")
cExp := StrTran(cExp,"ใ","a")                                     
cExp := StrTran(cExp,"เ","a")
cExp := StrTran(cExp,"โ","a")
cExp := StrTran(cExp,"้","e")
cExp := StrTran(cExp,"่","e")
cExp := StrTran(cExp,"๊","e")
cExp := StrTran(cExp,"ํ","i")
cExp := StrTran(cExp,"์","i")
cExp := StrTran(cExp,"๓","o")
cExp := StrTran(cExp,"๒","o")
cExp := StrTran(cExp,"๕","o")
cExp := StrTran(cExp,"๔","o")
cExp := StrTran(cExp,"๚","u")
cExp := StrTran(cExp,"๙","u")
cExp := StrTran(cExp,"ม","A")
cExp := StrTran(cExp,"ภ","A")
cExp := StrTran(cExp,"ย","A")
cExp := StrTran(cExp,"ร","A")
cExp := StrTran(cExp,"ษ","E")
cExp := StrTran(cExp,"ศ","E")
cExp := StrTran(cExp,"ส","E")
cExp := StrTran(cExp,"อ","I")
cExp := StrTran(cExp,"ฬ","I")
cExp := StrTran(cExp,"ำ","O")
cExp := StrTran(cExp,"า","O")
cExp := StrTran(cExp,"ี","O")
cExp := StrTran(cExp,"ิ","O")
cExp := StrTran(cExp,"ฺ","U")
cExp := StrTran(cExp,"ว","C")
cExp := StrTran(cExp,"@"," ")
cExp := StrTran(cExp,"%"," ")
cExp := StrTran(cExp,"~"," ")
cExp := StrTran(cExp,"จ"," ")
cExp := StrTran(cExp,"{"," ")
cExp := StrTran(cExp,"}"," ")
cExp := StrTran(cExp,"+"," ")
cExp := StrTran(cExp,"-"," ")
cExp := StrTran(cExp,"="," ")
cExp := StrTran(cExp,"_"," ")
cExp := StrTran(cExp,"<"," ")
cExp := StrTran(cExp,">"," ")
cExp := StrTran(cExp,"&"," ")
cExp := StrTran(cExp,"|"," ")
                       
If ExistBlock("PLS500RP")
	cExp := ExecBlock("PLS500RP",.F.,.F.,{cExp})  
Endif   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fim da funcao...                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Return(cExp)