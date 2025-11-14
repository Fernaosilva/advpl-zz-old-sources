#INCLUDE "SM1M200.CH"
#include "Protheus.ch"
#include "fileio.ch"
#INCLUDE "ISAMQry.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M210  ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorno da comunica‡„o banc ria                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M210()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                        
Function SM1M210(cAlias, nReg, nOpcx, nOpcAuto)

Local aAreaOld := GetArea()
Local lRet := .T.
Local bBlock

PRIVATE cPerg	:= "M210FI"
PRIVATE nTotAbat := 0,cConta := " "
PRIVATE nHdlBco:= 0,nHdlConf := 0,nSeq := 0 ,cMotBx := "NOR",nTotAGer:=0
PRIVATE nValEstrang := 0

PRIVATE aRotina:= { 	{OemToAnsi(STR0001) ,"fA210Par",1},;  // "Parametros"
{OemToAnsi(STR0002) ,"AxVisual", 2},;  // "Visualizar"
{OemToAnsi(STR0003) ,"fA210Gera",4},;  // "Receber Arquivo"
{OemToAnsi(STR0024) ,"SM1C300",3} }  // "Ret.Comu.Bancária"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de baixas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemToAnsi(STR0006)  //"Comunica‡„o Banc ria-Retorno"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M1M210Ret()
//pergunte("M210FI",.T.)


dbSelectArea("SEG")
dbSelectArea("SEM")
dbSelectArea("SEJ")
dbSelectArea("SEO")
dbSelectArea("SEN")
dbSelectArea("SE5")
dbSelectArea("SA6")
dbSelectArea("SE2")
If nOpcAuto <> Nil
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nOpcAuto,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, cAlias, nReg, nOpcX, nOpcAuto)
Else
	mBrowse("SE2",OemToAnsi(STR0006),aRotina,,,,)
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os Arquivos ASCII ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FCLOSE(nHdlBco)
FCLOSE(nHdlConf)           

RestArea(aAreaOld)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fA210Ger ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Comunicacao Bancaria - Retorno                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fA210Ger()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M210                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa210gera(cAlias)
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall   := !( Empty(oDados) )
Local lRet		 := .T.
 
If lRestCall
	lRet := fa210Ger(cAlias,lRestCall,oDados)
Else
	Processa({|lEnd| fa210Ger(cAlias)})  // Chamada com regua
Endif	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fA210Gera³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Comunicacao Bancaria - Retorno                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fA210Ger()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA210Ger(cAlias,lRestCall,oDados)

Local aAreaOld := GetArea()
Local cPosNum,cPosData,cPosDesp,cPosDesc,cPosAbat,cPosPrin,cPosJuro,cPosMult
Local cPosOcor,cPosTipo,cPosCC,cPosDtCC,cSaveMenuh,cColorAnt,cPosMot
Local lPosNum  :=.f.,lPosData:=.f.,lPosMot  :=.f.
Local lPosDesp :=.f.,lPosDesc:=.f.,lPosAbat :=.f.
Local lPosPrin :=.f.,lPosJuro:=.f.,lPosMult :=.f.
Local lPosOcor :=.f.,lPosTipo:=.f.,lPosOutrD:= .F.
Local lPosCC   :=.f.,lPosDtCC:=.f.,lPosNsNum:=.f.
Local nLidos,nLenNum,nLenData,nLenDesp,nLenDesc,nLenAbat,nLenMot, nTamDet
Local nLenPrin,nLenJuro,nLenMult,nLenOcor,nLenTipo,nLenCC,nLenDtCC
Local cArqConf,cArqEnt,xBuffer
Local cData
Local cPosNsNum , nLenNsNum , cPosOutrD, nLenOutrD
Local lBaixou 	:= .f.
Local nSavRecno:= Recno()
Local lRet, nPos
Local aTabela 	:= {}
Local lNaoExiste:= .f.
Local cIndex	:= " "
LOCAL lFirst	:= .F.
Local cMotSist	:= Space(2)					// motivo da ocorrencia no sistema
Local cMotBan	:= Space(10)				// motivo da ocorrencia no banco
Local nCont, cMotivo, lSai := .f.
Local aLeitura := {}
Local aValores := {}
LOCAL cNomeArq
LOCAL aCampos  := {}
Local lAchou	:= .F.
Local nTamParc := Len(SE2->E2_PARCELA) //TAMSX3("E1_PARCELA")[1]
Local cDirCfg	:= "\CFG_CNAB\"
Local cDirEnvio	:= GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) +"\REMESSA\
Local cDirRet 	:= GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) +"\RETORNO\
Local cItem		:= ""
Local cBcoPdr	:= AllTrim(GetMv("MV_BANCO"))

Local nProc       := 0
Local aParamBankId
Local cConteudo

MakeDir2(cDirCfg)
MakeDir2(cDirEnvio)
MakeDir2(cDirRet)

nHdlBco   	:= 0
nHdlConf   	:= 0
nSeq       	:= 0
nTotAGer   	:= 0
nTotDesp   	:= 0 // Total de Despesas para uso com MV_BXCNAB
nTotOutD   	:= 0 // Total de outras despesas para uso com MV_BXCNAB
nTotValCC   := 0 // Total de outros creditos para uso com MV_BXCNAB
nValEstrang := 0

Private cBanco
Private cAgencia
Private cConta
Private lAut:=.f.,nTotAbat := 0
Private cArquivo
Private dDataCred
Private nTotal := 0

Default lRestCall := .F.

If  lRestCall
	cDirEnvio := "\system\tmptransfp\REMESSA\"
	cDirRet   := "\system\tmptransfp\RETORNO\"
EndIf

If  lRestCall

	aParamBankId := SmParentKey(oDados[#"parametersBankid"], "parametersBank")
	
	If ValType(aParamBankId) != "A" .Or. Len(aParamBankId) < 4
		Help(2,"Sub-Conta","Parametros referente a Sub-Conta nao recebidos!","")
		Return .F.
	Endif
	
	cBanco    := Pad(aParamBankId[1], Len(SEG->EG_CODIGO))
	cAgencia  := Pad(aParamBankId[2], Len(SEG->EG_AGENCIA))
	cConta    := Pad(aParamBankId[3], Len(SEG->EG_CONTA))
	cSubCta   := Pad(aParamBankId[4], Len(SEG->EG_SUBCTA))
	
	If  Empty(cBanco) .Or. Empty(cAgencia) .Or. Empty(cConta) .Or. Empty(cSubCta)
		Help(2,"Sub-Conta","Parametros referente a Sub-Conta nao recebidos!","")
		Return .F.
	EndIf
	
	cArqEnt   := cDirRet + oDados[#"fileName"]
	cConteudo := Decode64(oDados[#"fileContent"])
	
	If  Empty(oDados[#"fileName"]) .Or. Empty(cConteudo)
		Help(2,"ARQUIVO","Parametros referente a arquivo ou conteudo do arquivo estão em branco","")
		Return .F.
	Endif	

	MemoWrite(cArqEnt, cConteudo)

Else
	pergunte("M210FI",.T.)
	cBanco  := mv_par01
	cAgencia:= mv_par02
	cConta  := mv_par03
	cSubCta := mv_par04
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Banco indicado                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA6")
DbSetOrder(1)
SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )

dbSelectArea("SEG")
DbSetOrder(1)
SEG->( dbSeek(xFilial("SEG")+cBanco+cAgencia+cConta+cSubCta) )
If !SEG->( found() )
	Help(2, "CONFCNAB", STR0015, "")//"Parametros do banco informado nao encontrado."
	RestArea(aAreaOld)
	Return .F.
Endif

nTamDet := Iif( Empty (SEG->EG_NRBYTES), 400 , SEG->EG_NRBYTES )
nTamDet+=2  // ajusta tamanho do detalhe para ler o CR+LF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a tabela existe           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SEJ")
dbSeek(xFilial("SEJ"))
If SEJ->( Eof() )
	Help(2, "RETCNAB", STR0016, "") //"Nao Encontrado Tabela Tipos de Titulos x Instrucao CNAB"
	RestArea(aAreaOld)
	Return .F.
Endif

While SEJ->(!Eof()) .And. SEJ->EJ_FILIAL == xFilial("SEJ")
	AADD(aTabela,{Alltrim(SEJ->EJ_CDCNAB),AllTrim(SEJ->EJ_CODTIP)})
	SEJ->(dbSkip( ))
Enddo

If (SEG->EG_NRBYTES == 400) //CNAB MODELO 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre arquivo de configuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//cArqConf:="BCO"+cBanco+".RET"
	If  lRestCall
		cArqConf:= cDirCfg+cBanco+"CP.2PR"
	Else
		cArqConf:= cGetFile("*.2PR|*.2PR",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR"+cDirCfg,.T.,GETF_NOCHANGEDIR,.T.)//	"C:\TOTVS\First\First_Data\cnab\cfg\ITAUR.2PR"
	Endif	
	IF !FILE(cArqConf)
		help(2,"CONFCNAB", STR0017, "")//"Arquivo de configuracao CNAB nao encontrado."
		RestArea(aAreaOld)
		Return .F.
	Else
		nHdlConf:=FOPEN(cArqConf,0+64)
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Lˆ arquivo de configuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLidos:=0
	FSEEK(nHdlConf,0,0)
	nTamArq:=FSEEK(nHdlConf,0,2)
	FSEEK(nHdlConf,0,0)
	
	While nLidos <= nTamArq
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tipo de qual registro foi lido ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xBuffer:=Space(85)
		FREAD(nHdlConf,@xBuffer,85)
		IF SubStr(xBuffer,1,1) == CHR(1)
			nLidos+=85
			Loop
		EndIF
		IF !lPosNum
			cPosNum:=Substr(xBuffer,17,10)
			nLenNum:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosNum:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosData
			cPosData:=Substr(xBuffer,17,10)
			nLenData:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosData:=.t.
			nLidos+=85
			Loop
		End
		IF !lPosDesp
			cPosDesp:=Substr(xBuffer,17,10)
			nLenDesp:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosDesp:=.t.
			nLidos+=85
			Loop
		End
		IF !lPosDesc
			cPosDesc:=Substr(xBuffer,17,10)
			nLenDesc:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosDesc:=.t.
			nLidos+=85
			Loop
		End
		IF !lPosAbat
			cPosAbat:=Substr(xBuffer,17,10)
			nLenAbat:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosAbat:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosPrin
			cPosPrin:=Substr(xBuffer,17,10)
			nLenPrin:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosPrin:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosJuro
			cPosJuro:=Substr(xBuffer,17,10)
			nLenJuro:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosJuro:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosMult
			cPosMult:=Substr(xBuffer,17,10)
			nLenMult:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosMult:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosOcor
			cPosOcor:=Substr(xBuffer,17,10)
			nLenOcor:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosOcor:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosTipo
			cPosTipo:=Substr(xBuffer,17,10)
			nLenTipo:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosTipo:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosOutrD
			cPosOutrD:=Substr(xBuffer,17,10)
			nLenOutrD:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosOutrD:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosCC
			cPosCC:=Substr(xBuffer,17,10)
			nLenCC:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosCC:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosDtCc
			cPosDtCc:=Substr(xBuffer,17,10)
			nLenDtCc:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosDtCc:=.t.
			nLidos+=85
			Loop
		EndIF
		IF !lPosNsNum
			cPosNsNum := Substr(xBuffer,17,10)
			nLenNsNum := 1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosNsNum := .t.
			nLidos += 85
			Loop
		EndIF
		IF !lPosMot									// codigo do motivo da ocorrencia
			cPosMot:=Substr(xBuffer,17,10)
			nLenMot:=1+Int(Val(Substr(xBuffer,20,3)))-Int(Val(Substr(xBuffer,17,3)))
			lPosMot:=.t.
			nLidos+=85
			Loop
		EndIF
		Exit
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ fecha arquivo de configuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Fclose(nHdlConf)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre arquivo enviado pelo banco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cArqEnt:=Alltrim(mv_par05)C:\TOTVS\First\First_Data\cnab\cfg\ITAU.2RR
If  lRestCall
	nHdlBco := FOPEN(cArqEnt,0+64)
Else                
	cArqEnt := cGetFile("*.RET|*.RET",OemToAnsi("Abrir Arquivo..."),,cDirRet,.T.,GETF_LOCALHARD+GETF_NOCHANGEDIR,.T.)//	"C:\TOTVS\First\First_Data\cnab\PAGAR\retorno\1.RET"
Endif	
//cArqConf:= cGetFile("*.2PR|*.2PR",OemToAnsi("Abrir Arquivo..."),,cDirRet,.T.,GETF_NOCHANGEDIR,.T.)//	"C:\TOTVS\First\First_Data\cnab\cfg\ITAUR.2PR"
IF !FILE(cArqEnt)
	Help(2,"CNAB",STR0018,"")//"Arquivo nao encontrado."
	RestArea(aAreaOld)
	Return .F.
Else
	nHdlBco:=FOPEN(cArqEnt,0+64)
EndIF

If !(Chk210File(lRestCall))
	RestArea(aAreaOld)
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lˆ arquivo enviado pelo banco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLidos:=0
FSEEK(nHdlBco,0,0)
nTamArq:=FSEEK(nHdlBco,0,2)
FSEEK(nHdlBco,0,0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha o cursor e o salva para poder moviment -lo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRestCall
	ProcRegua( nTamArq/nTamDet , 24 )
Endif	

lFirst := .F.
nTotAger := 0  
If !Empty(cBcoPdr)
	cArqConf:= cDirCfg+cBcoPdr+"CP.2PR"
Else
	If  lRestCall
		cArqConf:= cDirCfg+cBanco+"CP.2PR"
	Else
		cArqConf:=cGetFile("*.2PR|*.2PR",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR\"+cDirCfg,.T.,GETF_NOCHANGEDIR,.T.)
	Endif	
EndIf

IF !FILE(cArqConf)
	HELP(2,"CONFCNAB",STR0017,"")//"Arquivo de configuracao CNAB nao encontrado."
	RestArea(aAreaOld)
	Return .F.
EndIF

While nLidos <= nTamArq
	If !lRestCall
		IncProc()
	Endif	
	nDespes :=0
	nDescont:=0
	nAbatim :=0
	nValRec :=0
	nJuros  :=0
	nMulta  :=0
	nValCc  :=0
	nCM     :=0
	nOutrDesp :=0
	If (SEG->EG_NRBYTES == 400) //CNAB MODELO 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tipo qual registro foi lido ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xBuffer:=Space(nTamDet)
		FREAD(nHdlBco,@xBuffer,nTamDet)
		
		IF SubStr(xBuffer,1,1) == "0"
			nLidos+=nTamDet
			Loop
		EndIF
		IF SubStr(xBuffer,1,1) == "1"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Lˆ os valores do arquivo Retorno ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumTit :=Substr(xBuffer,Int(Val(Substr(cPosNum, 1,3))),nLenNum )
			cData   :=Substr(xBuffer,Int(Val(Substr(cPosData,1,3))),nLenData)
			cData   :=ChangDate(cData,Val(SEG->EG_TIPODAT))
			dBaixa  :=Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5,2),"ddmmyy")
			cTipo   :=Substr(xBuffer,Int(Val(Substr(cPosTipo, 1,3))),nLenTipo )
			cTipo   := Iif(Empty(cTipo),"NF ",cTipo)		// Bradesco
			cNsNum  := " "
			cEspecie:= " "
			dDataCred := Ctod("//")
			IF !Empty(cPosDesp)
				nDespes:=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosDesp,1,3))),nLenDesp))/100,2)
			EndIF
			IF !Empty(cPosDesc)
				nDescont:=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosDesc,1,3))),nLenDesc))/100,2)
			EndIF
			IF !Empty(cPosAbat)
				nAbatim:=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosAbat,1,3))),nLenAbat))/100,2)
			EndIF
			IF !Empty(cPosPrin)
				nValRec :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosPrin,1,3))),nLenPrin))/100,2)
			EndIF
			IF !Empty(cPosJuro)
				nJuros  :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosJuro,1,3))),nLenJuro))/100,2)
			EndIF
			IF !Empty(cPosMult)
				nMulta  :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosMult,1,3))),nLenMult))/100,2)
			EndIF
			IF !Empty(cPosOutrd)
				nOutrDesp  :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosOutrd,1,3))),nLenOutrd))/100,2)
			EndIF
			IF !Empty(cPosCc)
				nValCc :=Round(Val(Substr(xBuffer,Int(Val(Substr(cPosCc,1,3))),nLenCc))/100,2)
			EndIF
			IF !Empty(cPosDtCc)
				cData  :=Substr(xBuffer,Int(Val(Substr(cPosDtCc,1,3))),nLenDtCc)
				cData    := ChangDate(cData,Val(SEG->EG_TIPODAT))
				dDataCred:=Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5,2),"ddmmyy")
				dDataUser:=dDataCred
			End
			IF !Empty(cPosNsNum)
				cNsNum  :=Substr(xBuffer,Int(Val(Substr(cPosNsNum,1,3))),nLenNsNum)
			End
			If nLenOcor == 2
				cOcorr  :=Substr(xBuffer,Int(Val(Substr(cPosOcor,1,3))),nLenOcor) + " "
			Else
				cOcorr  :=Substr(xBuffer,Int(Val(Substr(cPosOcor,1,3))),nLenOcor)
			EndIf
			If !Empty(cPosMot)
				cMotBan:=Substr(xBuffer,Int(Val(Substr(cPosMot,1,3))),nLenMot)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ o array aValores ir  permitir ³
			//³ que qualquer exce‡„o ou neces-³
			//³ sidade seja tratado no ponto  ³
			//³ de entrada em PARAMIXB        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// Estrutura de aValores
			//	Numero do T¡tulo	- 01
			//	data da Baixa		- 02
			// Tipo do T¡tulo		- 03
			// Nosso Numero		- 04
			// Valor da Despesa	- 05
			// Valor do Desconto	- 06
			// Valor do Abatiment- 07
			// Valor Recebido    - 08
			// Juros					- 09
			// Multa					- 10
			// Outras Despesas	- 11
			// Valor do Credito	- 12
			// Data Credito		- 13
			// Ocorrencia			- 14
			// Motivo da Baixa 	- 15
			// Linha Inteira		- 16
			
			aValores := ( { cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nOutrDesp, nValCc, dDataCred, cOcorr, cMotBan, xBuffer })
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica especie do titulo    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)})
			If nPos != 0
				cEspecie := aTabela[nPos][2]
			Else
				cEspecie	:= " "
			EndIf
			/*
			If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
				nLidos += nTamDet
				Loop
			Endif
			*/
		Else
			nLidos += nTamDet
			Loop
		Endif
	Else
		
		//cArqConf:="BCO"+cBanco+".2RR"C:\TOTVS\First\First_Data\cnab\receber\retorno\3.RET      
		IF !FILE(cArqConf)
			Help(2, "CONFCNAB", STR0017,"")//"Arquivo de configuracao CNAB nao encontrado."
			RestArea(aAreaOld)
			Return .F.
		EndIF
		
		aLeitura := ReadCnab2(nHdlBco,cArqConf, nTamDet)
		If ( Empty(aLeitura[1]) )
			nLidos += nTamDet
			Loop
		Endif
		cNumTit  := SubStr(aLeitura[1],1,20)
		cData    := aLeitura[04]
		cData    := ChangDate(cData,Val(SEG->EG_TIPODAT))
		dBaixa   := Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5,2),"ddmmyy")
		cTipo    := aLeitura[02]
		cTipo    := Iif(Empty(cTipo),"NF ",cTipo)		// Bradesco
		cNsNum   := aLeitura[11]
		nDespes  := aLeitura[06]
		nDescont := aLeitura[07]
		nAbatim  := aLeitura[08]
		nValRec  := aLeitura[05]
		nJuros   := aLeitura[09]
		nMulta   := aLeitura[10]
		cOcorr   := PadR(aLeitura[03],3)
		nValOutrD:= aLeitura[12]
		nValCC   := aLeitura[13]
		cData    := aLeitura[14]
		cData    := ChangDate(cData,val(SEG->EG_TIPODAT))
		dDataCred:= Ctod(Substr(cData,1,2)+"/"+Substr(cData,3,2)+"/"+Substr(cData,5,2),"ddmmyy")
		dDataUser:= dDataCred
		cMotBan  := aLeitura[15]
		xBuffer  := aLeitura[17]
		
		aValores := ( { cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nVaLOutrD, nValCc, dDataCred, cOcorr, cMotBan, xBuffer })
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica especie do titulo    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos := Ascan(aTabela, {|aVal|aVal[1] == Alltrim(Substr(cTipo,1,3))})
		If nPos != 0
			cEspecie := aTabela[nPos][2]
		Else
			cEspecie	:= " "
		EndIf
		/*
		If cEspecie $ MVABATIM			// Nao lˆ titulo de abatimento
		Loop
		EndIf
		*/
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica codigo da ocorrencia ³
	//³ ¡ndice: banco+cod banco+tipo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEM")
	If !(dbSeek(xFilial("SEM")+cBanco+cOcorr+"2"))
		
		Help(2,"", STR0019+cBanco+STR0020+cOcorr, "")//"Ocorrencia nao encontrada no cadastro Ocorr.CNAB Banco x Sistema - Banco "##" Ocorrencia: "
		If lRestCall
			EXIT
		Endif	 
		
	Endif
	lHelp 		:= .F.
	lNaoExiste  := .F.				// Verifica se registro de reciclagem existe no SE2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o titulo no SE1. Caso este titulo nao seja ³
	//³ localizado, passa-se para a proxima linha do arquivo retorno. ³
	//³ O texto do help sera' mostrado apenas uma vez, tendo em vista ³
	//³ a possibilidade de exist6irem muitos titulos de outras filiais.³
	//³ OBS: Sera verificado inicialmente se nao existe outra chave   ³
	//³ igual para tipos de titulo diferentes.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	If SEM->EM_OCORR != "39"		// cod 39 -> indica reciclagem	
		lAchou := .F.
		dbSelectArea("SE2")
		dbSetOrder(15) //E2_FILIAL+E2_SEUNUM

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Primeiro pesquisar por E2_SEUNUM                              ³
		//³ Indice criado em 14/12/2010 - Permitir pesquisa de titulos    ³
		//³ pelo campo E2_SEUNUM                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If dbSeek(xFilial("SE2") + aLeitura[1])
			// Buscar na tabela as posições do campo E2_SEUNUM
		
			cEspecie := SE2->E2_TIPO  
			lAchou := .T.
			nPos   := 1
		Endif


		If !lAchou		
			dbSetOrder(1) // E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso não tenha encontrado o titulo na chave anterior, utilizar³
			//³ a chave atual                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If dbSeek(xFilial("SE2")+cNumTit)
				cEspecie := SE2->E2_TIPO                                       
				lAchou := .T.
				nPos   := 1
			Endif

			If !lAchou .and. dbSeek(xFilial("SE2")+Substr(cNumTit,1,9))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso não tenha encontrado o titulo, preencher chave com       ³
				//³ numero do titulo + parcela + tipo                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cEspecie := SE2->E2_TIPO
				lAchou := .T.
				nPos   := 1
			Endif
		Endif
			
		While !lAchou
			// Busca por chave antiga
			dbSetOrder(1)
			If !dbSeek(xFilial("SE2")+AllTrim(cNumTit))//dbSeek(xFilial("SE2")+cNumTit+Space(nTamParc)+cEspecie)//
				nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)},nPos+1)
				If nPos != 0
					cEspecie := aTabela[nPos][2]
				Else
					Exit
				Endif
			Else
				Exit
			Endif
		Enddo
		If nPos == 0
			lHelp := .T.
		EndIF
		
		If lHelp
			Help(2,"TITULO",STR0021+cNumTit+" "+cEspecie+")", "")//"Titulo nao Localizado ("
		Endif
	Else
		
		Help(2,"TITULO", STR0021+cNumTit+" "+cEspecie+")", "")//"Titulo nao Localizado ("
		lNaoExiste := .T.
		
	EndIF
	If  lHelp .Or. lNaoExiste
		lRet := .F.
		If lRestCall
			EXIT
		Endif
	Else
		lSai := .f.
		IF SEM->EM_OCORR $ "03ü15ü16ü17ü40ü41ü42"		//Registro rejeitado
			For nCont := 1 To Len(cMotBan) Step 2
				cMotivo := Substr(cMotBan,nCont,2)
				If fa210Rejeita(cMotivo)
					lSai := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Trata tarifas da retirada do titulo do banco	³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					IF nDespes > 0 .or. nOutrDesp > 0		//Tarifas diversas
						Fa210Tarifa()
					Endif
					
					Exit
					
				EndIf
				
			Next nCont
			
			If lSai
				If (SEG->EG_NRBYTES == 400) //CNAB MODELO 1
					nLidos += nTamDet
				Endif
				Loop
			EndIf
		Endif
		
		BEGIN TRANSACTION
		
		IF SEM->EM_OCORR $ "00ü06ü07ü08ü36ü37ü38ü39"		//Baixa do Titulo
			
			nValEstrang := SE2->E2_SALDO
			nTotAbat	:= 0//SumAbatRec(SE1->E1_SERIE,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"S",dBaixa)
			cBanco      := Iif(Empty(SE2->E2_BANCO),cBanco,SE2->E2_BANCO)
			cAgencia    := Iif(Empty(SE2->E2_AGENCIA),cAgencia,SE2->E2_AGENCIA)
			cConta      := Iif(Empty(SE2->E2_CONTA),cConta,SE2->E2_CONTA)
			
			SA6->(DbSetOrder(1))
			SA6->(dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a despesa est     ³
			//³ descontada do valor principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SEG->EG_DESPCRD == "1"
				nValRec := nValRec+nDespes + nOutrDesp - nValCC
			EndIf
			// Calcula a data de credito, se esta estiver vazia
			If dDataCred == Nil .Or. Empty(dDataCred)
				dDataCred := dBaixa // Assume a data da baixa
			EndIf
			dDataUser := dDataCred
			
			lBaixou:=M210GRV(cNsNum,.T.,dDataCred,.f.,cArqEnt,SEM->EM_OCORR)
			
			If lBaixou
				nTotAGer+=nValRec
				//Para baixa totalizadora somente gravo o movimento de titulos que
				//nao estejam em carteira descontada (2 ou 7) pois este movimento bancario
				//já foi gerado no momento da transferencia ou montagem do bordero
				/*IF !(SE2->E2_SITUACA $ "2/7")
					//IMPLEMNTACOES FUTURAS
				Endif*/
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava Outros Cr‚ditos, se houver valor                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nValcc > 0
				fa210Outros()
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Credito em C.Corrente -> gera ³
			//³ arquivo de reciclagem         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SEM->EM_OCORR $ "39"
				//IMPLEMNTACOES FUTURAS
			EndIf
		Endif
		
		IF nDespes > 0 .or. nOutrDesp > 0		//Tarifas diversas
			Fa210Tarifa()
		Endif
		
		If SEM->EM_OCORR == "02"			// Confirma‡„o
			RecLock("SE2")
			SE2->E2_OCORREN := "01"
			If Empty(SE2->E2_NUMBCO)
				SE2->E2_NUMBCO  := cNsNUM
			EndIf
			MsUnLock()
		Endif 
		
		cItem := GetSx8Num( "SEX" , "EX_ITEM" )
		Iif( __lSx8,ConfirmSx8(),RollBackSx8())
		
		RecLock( "SEX" , .T. )
		SEX->EX_FILIAL	:= xFilial("SEX")
		SEX->EX_NUM		:= SE2->E2_NUM
		SEX->EX_PARCELA	:= SE2->E2_PARCELA
		SEX->EX_TIPO	:= SE2->E2_TIPO
		SEX->EX_PESSOA	:= SE2->E2_PESSOA
		SEX->EX_NOME	:= SE2->E2_NOME
		SEX->EX_SERIE	:= SE2->E2_SERIE
		SEX->EX_ITEM	:= cItem
		SEX->EX_VENCTO	:= SE2->E2_VENCREA
		SEX->EX_VALOR 	:= SE2->E2_SALDO
		SEX->EX_MOTIV1	:= SubStr(cOcorr,1,2)
		SEX->EX_DESCM1	:= SEM->EM_DESCRI
		SEX->EX_DTDIGIT	:= dDataBase()
		MsUnlock()
		        
		END TRANSACTION
		++nProc
		lRet := .T.

	EndIf
		
	// Avanca uma linha do arquivo retorno
	nLidos+=nTamDet
	
Enddo

If  lRestCall
	If  !( lRet ) .And. Type("lHelp") == "U"
		Help(2,"ProcesCNAB","Problema no processamento do arquivo! Titulos processados: " + cValToChar(nProc),"")  
	Else
		SmRestResponse('{"message" : "' + "Arquivo CNAB processado!" + '", "counted" : ' + SmTrimJSon(nProc) + '}')
	EndIf
EndIf


dbSelectArea("SE2")
dbGoTo( nSavRecno )
RestArea(aAreaOld)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA210Par  ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Aciona parametros do Programa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA210Par()
Pergunte( cPerg )
mv_par05 := UPPER(mv_par05)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA210Rejei³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Trata titulo rejeitado.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fa210Rejei                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa210Rejei(cMotivo)
Local cAlias := Alias()
Local lRet := .F.
Private cSituant := "0"

dbSelectArea("SEM")
// Procura pela chave completa->banco+ocorrencia+tipo+motivo banco
If dbSeek(xFilial("SEM")+cBanco+cOcorr+"2"+cMotivo)
	IF SEM->EM_MOTSIS == "01" .OR. EMPTY(SEM->EM_MOTSIS)	// Titulo protestado ou nao pago
		dbSelectArea("SEN")											// Retorna p/ carteira
		dbSetOrder(1)
		If dbSeek(xFilial("SEN")+SE2->E2_NUMBOR+SE2->E2_SERIE+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO)
			Reclock( "SEN" , .F. , .T.)
			SEN->(dbDelete( ))
			MsUnlock()
		EndIf
		
		//cSituant := SE2->E2_SITUACA
		Reclock( "SE2" )
		//SE2->E2_SITUACA := "0"
		SE2->E2_BANCO   := Space(Len(SE2->E2_BANCO) )
		SE2->E2_AGENCIA := Space(Len(SE2->E2_AGENCIA ) )
		SE2->E2_CONTA   := Space(Len(SE2->E2_CONTA  ) )
		SE2->E2_DATABOR := CtoD ("  /  /  ")
		SE2->E2_NUMBOR  := Space(Len(SE2->E2_NUMBOR ) )
		SE2->E2_NUMBCO  := Space(Len(SE2->E2_NUMBCO ) )
		lRet := .T.
		MsUnlock()
	EndIf
EndIf
MsUnlock()
dbSelectArea( cAlias )
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA210Tarif³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata uma determinada tarifa.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fa210Tarifa( )                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa210Tarifa(nTotDesp, nTotOutD)

Local cAlias := Alias()

nDespes   := If(nTotDesp == Nil, nDespes  , nTotDesp)
nOutrDesp := If(nTotOutD == Nil, nOutrDesp, nTotOutD)

If nDespes == 0 .and. nOutrDesp == 0
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula a data de credito, se esta estiver vazia		³
//³ Se aplica apenas nos casos de confirma‡Æo de entrada do	³
//³ titulo e tenha lancamento de Despesas Banc rias, pois 	³
//³ nas ocorrencias de baixa, essa data ja estara calculada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataCred == Nil .Or. Empty(dDataCred)
	dDataCred := dBaixa // Assume a data da baixa
EndIf

If nDespes > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera registro na movimenta‡„o ³
	//³ bancaria.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reclock( "SE5" , .T. )
	SE5->E5_FILIAL := xFilial("SE5")
	SE5->E5_DATA   := dBaixa
	SE5->E5_VALPAG := nDespes
	SE5->E5_CODCAT:= SE2->E2_CODCAT
	SE5->E5_RECPAG := "P"
	SE5->E5_DTDIGIT:= dDataBase
	SE5->E5_BANCO  := SE2->E2_BANCO
	SE5->E5_AGENCIA:= SE2->E2_AGENCIA
	SE5->E5_CONTA  := SE2>E2_CONTA
	SE5->E5_SERIE	 := SE2->E2_SERIE
	SE5->E5_NUM := SE2->E2_NUM
	SE5->E5_PARCELA:= SE2->E2_PARCELA
	SE5->E5_TIPO   := SE2->E2_TIPO
	SE5->E5_PESSOA := SE2->E2_PESSOA
	SE5->E5_HISTORI := SEM->EM_DESCRI
	SE5->E5_MOVBCO	:= "1"
	SE5->E5_DTCRED	:= dDataCred
	
	MsUnlock()
	
	
	SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA, SE5->E5_CONTA, SE5->E5_DATA, SE5->E5_VALPAG, "-", SE5->E5_DTCRED)
	
	dbSelectArea("SE5")
	
Endif

If nOutrDesp > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera registro na movimenta‡„o ³
	//³ bancaria.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Reclock( "SE5" , .T. )
	SE5->E5_FILIAL  := xFilial("SE5")
	SE5 ->E5_DATA   := dBaixa
	SE5 ->E5_VALPAG := nOutrDesp
	SE5 ->E5_CODCAT:= SE2->E2_CODCAT
	SE5 ->E5_RECPAG := "P"
	SE5 ->E5_DTDIGIT:= dDataBase
	SE5 ->E5_SERIE  := SE2->E2_SERIE
	SE5 ->E5_NUM := SE2->E2_NUM
	SE5 ->E5_PARCELA:= SE2->E2_PARCELA
	SE5 ->E5_TIPO   := SE2->E2_TIPO
	SE5 ->E5_PESSOA := SE2->E2_PESSOA
	SE5 ->E5_HISTORI := SEM->EM_DESCRI
	SE5 ->E5_BANCO  := SE2->E2_BANCO
	SE5 ->E5_AGENCIA:= SE2->E2_AGENCIA
	SE5 ->E5_CONTA  := SE2->E2_CONTA
	SE5->E5_MOVBCO	:= "1"
	SE5->E5_DTCRED	:= dDataCred
	
	MsUnlock()
	
	SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA, SE5->E5_CONTA, SE5->E5_DATA, SE5->E5_VALPAG, "-", SE5->E5_DTCRED)
	
	dbSelectArea("SE5")
	
Endif
dbSelectArea(cAlias)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA210Outro³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata uma determinada tarifa.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fa210Tarifa( )                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa210Outros( nTotValcc )
Local cAlias := Alias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera registro na movimenta‡„o ³
//³ bancaria.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nValCC := If(nTotValCC = Nil, nValCC, nTotValCC)

If nValCC <= 0
	Return .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera registro na movimenta‡„o ³
//³ bancaria.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reclock( "SE5" , .T. )
SE5->E5_FILIAL := xFilial("SE5")
SE5->E5_DATA   := dBaixa
SE5->E5_VALPAG := nValcc
SE5->E5_CODCAT:= SE2->E2_CODCAT
SE5->E5_RECPAG := "R"
SE5->E5_DTDIGIT:= dDataBase
SE5->E5_BANCO  := SE2->E2_BANCO
SE5->E5_AGENCIA:= SE2->E2_AGENCIA
SE5->E5_CONTA  := SE2->E2_CONTA
SE5->E5_SERIE:= SE2->E2_SERIE
SE5->E5_NUM := SE2->E2_NUM
SE5->E5_PARCELA:= SE2->E2_PARCELA
SE5->E5_TIPO   := SE2->E2_TIPO
SE5->E5_PESSOA := SE2->E2_PESSOA
SE5->E5_HISTORI := SEM->EM_DESCRI
SE5->E5_MOVBCO	:= "1"
SE5->E5_DTCRED	:= dDataCred


MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza saldo bancario.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SmAtuSalBco(cBanco, cAgencia, cConta, dBaixa, nValcc, "+", SE5->E5_DTCRED)

dbSelectArea("SE5")

dbSelectArea( cAlias )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Chk210File³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 24/11/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Checa se arquivo de TB j  foi processado anteriormente	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Chk210File()  											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM1M210													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Chk210File(lRestCall)
LOCAL cNumEmp := "SMALL"
LOCAL cFile := "TB"+cNumEmp+".VRF"
LOCAL lRet	:= .F.
LOCAL aFiles:= {}
LOCAL cString
LOCAL nTam
LOCAL nHdlFile
Local nA       := 0

Default lRestCall := .F. 

If !FILE(cFile)
	ConOut("Arquivo não existe")
	nHdlFile := fCreate(cFile)
ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tenta abrir o arquivo em modo exclusivo e Leitura/Gravacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While (nHdlFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE))==-1 .AND. ;
		(!lRestCall .Or. MsgYesNo( STR0013+cNumEmp+STR0014, STR0012 )) 
		// Se não conseguiu abrir o arquivo, tenta 5 vezes
		If (lRestCall .And. (++nA > 5))
			Exit
		Endif
		If  lRestCall
			Sleep(3000)  //Aguarda 3 segundos
		EndIf 
	End
Endif

If nHdlFile > 0
	nTam := 24 //TamSx1("AFI210","04")[1] // Tamanho do parametro
	xBuffer := SPACE(nTam)
	// Le o arquivo e adiciona na matriz
	While fReadLn(nHdlFile,@xBuffer,nTam)
		Aadd(aFiles, Trim(xBuffer))
	Enddo
	
	/*If ASCAN(aFiles,AllTrim(mv_par05)) > 0
		MsgStop(STR0022)//"Arquivo de Transmissao Bancaria j  processado"
	Else*/
		fSeek(nHdlFile,0,2) // Posiciona no final do arquivo
		cString := Alltrim(mv_par05)+Chr(13)+Chr(10)
		fWrite(nHdlFile,cString)	// Grava nome do arquivo a ser processado
		lRet := .T.
//	endif
	fClose (nHdlFile)
Else
	Help(2, "ERROLEITURA", STR0023,"")//"Erro na leitura do arquivo de entrada"
EndIf
Return lRet


///----------------------------------------------------------------------------------///

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M210GRV ³ Autor ³ Wagner Xavier 		³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fun‡„o utilizada para atualizar a baixa efetuada			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M210GRV()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gen‚rico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M210GRV(cNsNum,lExterno,dDtCredito,lJuros,cArqEnt,cOcorr,nTxMoeda,lGerChqAdt)

Local nSaldo
Local cNum,cPrefixo,cParcela
Local aBaixas     := {}
Local nSE2Rec := 0
Local lDuplDesc  := .F.

DEFAULT nTxMoeda := 0
DEFAULT lGerChqAdt := .F. // Gera cheque para Adiant ? Pergunta na baixa manual.

lJuros		:= Iif(lJuros == NIL, .F., lJuros )
cNsNum		:= Iif(cNsNum==NIL," ",cNsNum)
cArqEnt     := Iif(cArqEnt==Nil," ",cArqEnt)		// Oriundo do Fina210 (Arquivo Cnab)
nAcresc     := If(Type("nAcresc") != "N",0,nAcresc)
nDecresc    := If(Type("nDecresc") != "N",0,nDecresc)
cOcorr      := Iif(cOcorr==Nil,"  ",cOcorr)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a baixa do titulo											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExterno
	nValPadrao := nValRec-(nJuros+Iif(SE2->E2_MOEDA<="1",nCm,0)+nMulta-nDescont-nTotAbat+nAcresc-nDecresc)
	If nValPadrao < SE2->E2_SALDO
		nValpadrao -= nTotAbat
	Endif
Else
	nValPadrao := nValRec-(nJuros+Iif(SE2->E2_MOEDA<="1",nCm,0)+nMulta-nDescont+nAcresc-nDecresc)
Endif

If SE2->E2_SALDO == 0
	Return .f.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se saldo estava em outra moeda, caso estiver, converte valor ³
//³recebido pela taxa diaria da moeda												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE2->E2_MOEDA > "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Taxa Moeda ‚ contratada                             ³
	//³Permite diferenca menor que 0.01 na compara‡„o...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"
		nCalc := nValEstrang
	Else
		nCalc := nValestrang+Round(xMoeda(nDescont-nMulta-nJuros-nAcresc+nDecresc,1,Val(SE2->E2_MOEDA),dBaixa,4,,nTxMoeda),2)
	Endif
	If (SE2->E2_SALDO+SE2->E2_ACRESC-SE2->E2_DECRESC) - nCalc >= 0.01
		nSaldo := SE2->E2_SALDO-nCalc
	Else
		nSaldo := 0
	Endif
Else
	// lExterno == .T. ==> CNAB
	nSaldo := SE2->E2_SALDO - nValPadrao
	If Round(NoRound(nSaldo,3),2) <= 0.00999
		nSaldo := 0
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o saldo restante  seja igual ao valor dos abatimentos,  ³
//³ considerar a baixa total do titulo.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Str(nSaldo,16,2)=Str(nTotAbat,16,2)
	nSaldo := 0
Endif

RecLock("SE2")
nSE2Rec := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava um registro para cada Movimenta‡„o Banc ria 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDescont := nDescont + nDecresc
nJuros   := nJuros +nAcresc

lDuplDesc := .F.
SEO->(dbSetOrder(1))

/*If SEO->(dbSeek(xFilial("SEO")+SE2->E2_SITUACA))
	lDuplDesc := (SEO->EO_DESCONT == "1")      // DUPLICATA DESCONTADA
EndIf*/

FA210Mov( lDuplDesc,dDtCredito,@aBaixas,cArqEnt,cOcorr,nTxMoeda)

dbSelectArea("SE2")
cNum	  	:= SE2->E2_NUM
cPrefixo	:= SE2->E2_SERIE
cParcela	:= SE2->E2_PARCELA
cCliente	:= SE2->E2_PESSOA
cTipo   	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Complementa grava‡Æo da baixa tit. principal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE2")
dbGoto(nSE2Rec)                           
RecLock("SE2",.F.)
Replace E2_SALDO	  With nSaldo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se saldo for menor que zero, for‡a o seu zeramento pois ocorre de o u-³
//³suario realmente receber o valor em real a maior que o saldo em dolar ³
//³gerando uma cota‡„o a maior e consequente saldo negativo, indevido    ³
//³SOMENTE PARA BAIXA MANUAL.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE2->E2_SALDO < 0
	Replace E2_SALDO With 0
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava "Nosso Numero" apenas se o campo for vazio e a variavel³
//³ possuir conte£do. A variavel  "cNsNum" vem preenchida somente³
//³ quando esta fun‡„o M210GRV for chamada pelo programa FINA210³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cNsNum) .and. Empty(SE2->E2_NUMBCO)
	SE2->E2_NUMBCO := cNsNum
Endif

SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
SE2->(MsUnlock())

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FA210Mov ³ Autor ³ Wagner Xavier 		³ Data ³ 06/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera‡„o da Movimenta‡„o Banc ria 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA210Mov(ExpC1)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Hist Padrao 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA070													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA210Mov( lDuplDesc, dDtCredito, aBaixas, cArqEnt, cOcorr, nTxMoeda)
Local cAlias:=ALIAS(),cHistMov:=""

LOCAL cCodLP    := Mv_Par06
LOCAL cArqLP
LOCAL nTotLP	:= 0
LOCAL nHdlPrv	:= 0		
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall   := !( Empty(oDados) )

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := Posicione("SX5",1,"09FIN","X5_DESCRI")

cArqEnt     := Iif(cArqEnt==Nil," ",cArqEnt)
cOcorr      := Iif(cOcorr==Nil,"  ",cOcorr)

cHistMov:= "Valor recebido s/ titulo"

dbSelectArea("SA6")
SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )

dbSelectArea("SE5")
RecLock("SE5",.T.)
SE5->E5_FILIAL 	:= xFilial("SE5")
SE5->E5_BANCO	:= cBanco
SE5->E5_AGENCIA	:= cAgencia
SE5->E5_CONTA	:= cConta
SE5->E5_DATA	:= If(Empty(dBaixa),dDataBase,dBaixa)
SE5->E5_VALPAG	:= nValRec
SE5->E5_CODCAT	:= SE2->E2_CODCAT
SE5->E5_RECPAG	:= "P"
SE5->E5_TIPO	:= SE2->E2_TIPO
SE5->E5_HISTORI	:= cHistMov
SE5->E5_SERIE	:= SE2->E2_SERIE
SE5->E5_NUM		:= SE2->E2_NUM
SE5->E5_PARCELA	:= SE2->E2_PARCELA
SE5->E5_PESSOA	:= SE2->E2_PESSOA
SE5->E5_DTDIGIT	:= dDataBase
SE5->E5_ARQCNAB	:= cArqEnt
SE5->E5_CNABOC	:= cOcorr
SE5->E5_FILORIG := SE2->E2_FILORIG 
SE5->E5_FLUXO   := SA6->A6_FLUXO
SE5->E5_DTCRED	:= dDataCred
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os valores agregados ao titulo no totalizador ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Replace E5_JUROS   With nJuros
Replace E5_MULTA   With nMulta
Replace E5_DESC   With nDescont
Replace E5_MOVBCO	With If(!lDuplDesc, "1", "2")

MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para Lan‡amento Contabil 						³
//³ por Daniel A.M. Moreira em 04/12/08         		³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRestCall .And. !Empty(cCodLP)
	nHdlPrv:=HeadProva(cLote,"SM1M210",cUsuario(),@cArqLP)
	nTotLP+=DetProva(nHdlPrv,cCodLP,"SM1M210",cLote)
	RodaProva(nHdlPrv,nTotLP)

	CTB_Incl(cArqLP,nHdlPrv,3,cLote,Iif(Mv_Par05==1,.F.,.T.),.F.,,,,,,,"FIN")
EndIf

If ! lDuplDesc // somente atualiza saldo bancario se nao for desconto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar Saldo Banc rio 											        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SmAtuSalBco(cBanco,cAgencia,cConta,dDtCredito,nValRec,"-", SE5->E5_DTCRED)

EndIf

dbSelectArea(cAlias)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M210Ret ºAutor  ³Paulo Carnelossi    º Data ³  27/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria Pergunte com parametros banco agencia conta           º±±
±±º          ³ e nome do arquivo cnab de retorno do banco                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1M210Ret()
Local aPerg := {}
Local cPerg := "M210FI"
//                       PORTUGUES      		ESPANHOL        		INGLES
Aadd(aPerg, {cPerg,"01","Banco"					,"Banco"				,"Banco"				,"mv_ch1","C",3,0,1,"G"," ","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","","SEG"})
Aadd(aPerg, {cPerg,"02","Agencia"				,"Agencia"				,"Agencia"				,"mv_ch2","C",5,0,1,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"03","Conta"					,"Conta"				,"Conta"				,"mv_ch3","C",10,0,1,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"04","Sub-Conta"				,"Sub-Conta"			,"Sub-Conta"			,"mv_ch4","C",03,0,1,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"05","Visualiza LP"          ,"Visualiza LP"         ,"Visualiza LP"         ,"mv_ch5","N",1,0,1,"C","","mv_par05","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"06","LP Default"            ,"LP Default"           ,"LP Default"           ,"mv_ch6","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par06,'5'))","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","VA5"})
CreateSX1(aPerg)

Return

// Função criada apenas para setar parâmetros via REST, pois precisa do arquivo de configuração
Function M1M210Perg(nOpcRest)
Local lRet := .T.
Local cPerg := "M210FIR" // GRUPO CRIADO APENAS PARA REST
Local aValParam	:= {}
Local cMensagem
Local nA
Local aPerg := {}
Local oDados 	:= SmRestContent()

Aadd(aPerg, {cPerg,"01","Banco"					,"Banco"				,"Banco"				,"mv_ch1","C",3,0,1,"G"," ","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","","SEG"})
Aadd(aPerg, {cPerg,"02","Agencia"				,"Agencia"				,"Agencia"				,"mv_ch2","C",5,0,1,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"03","Conta"					,"Conta"				,"Conta"				,"mv_ch3","C",10,0,1,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"04","Sub-Conta"				,"Sub-Conta"			,"Sub-Conta"			,"mv_ch4","C",03,0,1,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"05","Arquivo Conf"	  	    ,"Arquivo Conf"			,"Arquivo Conf"			,"mv_ch5","C",20,0,1,"G"," ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)
Pergunte(cPerg,.F.)

If !Empty(oDados)
	If nOpcRest == 1 //GET
		
		cResp := '{'			
		cResp += ' "parametersBankid":' + SmTrimJson(SmRestKeyId({ "MV_PAR01", "MV_PAR02", "MV_PAR03", "MV_PAR04"} )) 
		cResp += ',"filename":' + SmTrimJson(MV_PAR05) 
		cResp += '}'
		SmRestResponse(cResp)	
	
	ElseIf nOpcRest == 2 //PUT
		
		aParamBankId := SmParentKey(oDados[#"parametersBankid"], "parametersBank")
	
		If ValType(aParamBankId) != "A" .Or. Len(aParamBankId) < 4
			Help(2,"Sub-Conta","Parametros referente a Sub-Conta nao recebidos!","")
			Return .F.
		Endif
		
		MV_PAR01    := Pad(aParamBankId[1], Len(SEG->EG_CODIGO))
		MV_PAR02  	:= Pad(aParamBankId[2], Len(SEG->EG_AGENCIA))
		MV_PAR03    := Pad(aParamBankId[3], Len(SEG->EG_CONTA))
		MV_PAR04   	:= Pad(aParamBankId[4], Len(SEG->EG_SUBCTA))
		MV_PAR05   	:= oDados[#"filename"]
		
		AADD(aValParam, MV_PAR01)
		AADD(aValParam, MV_PAR02)
		AADD(aValParam, MV_PAR03)
		AADD(aValParam, MV_PAR04)
		AADD(aValParam, MV_PAR05)
				
		lRet := WritePergunte(cPerg, aValParam, @cMensagem, @nA)

		If !lRet
			Help(2, "Parametros", cMensagem+" "+STR(nA), "")
		EndIf
	
	EndIf
Endif

Return lRet

Function SmCmbCnabP(cField0)
Local aLista
Local cDirCfg	:= "\CFG_CNAB\"
Local cPerg := "M210FIR" // GRUPO CRIADO APENAS PARA REST
Local aRet := {}

If Empty(cField0)
	aAdd(aRet, FullCombo("FileName"))
Else
	cField0 := Upper(cField0)
	If cField0 == "FILENAME"
		aLista := Directory(cDirCfg+"*CP.2PR")
		aEval(aLista, {|e| Aadd(aRet, e[1] + "=" + e[1] )})		
	Endif
EndIf

Return aRet

Static Function FullCombo(cCampo)

Return {cCampo, SmCmbCnabP(cCampo)}