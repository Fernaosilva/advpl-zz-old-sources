#INCLUDE "SM1M200.CH"
#include "Protheus.ch"
#include "fileio.ch"
#INCLUDE "ISAMQry.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M200  ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorno da comunica‡„o banc ria                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M200()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M200

Local aAreaOld := GetArea()

PRIVATE cArqEnt2
PRIVATE cPerg	:= "M200FI"
PRIVATE nTotAbat := 0,cConta := " "
PRIVATE nHdlBco:= 0, nHdlConf := 0, nSeq := 0 , cMotBx := "NOR", nTotAGer:=0
PRIVATE nValEstrang := 0

PRIVATE aRotina:= { 	{OemToAnsi(STR0001) ,"fA200Par",1},;  // "Parametros"
{OemToAnsi(STR0002) ,"AxVisual" , 2},;  // "Visualizar"
{OemToAnsi(STR0003) ,"fA200Gera",4},;  // "Receber Arquivo"
{OemToAnsi(STR0024) ,"SM1C300"  ,3} }  // "Ret.comu.bancária"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de baixas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemToAnsi(STR0006)  //"Comunica‡„o Banc ria-Retorno"      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M1M200Ret()
//mv_par05 := UPPER(mv_par05)

dbSelectArea("SEG")
dbSelectArea("SEM")
dbSelectArea("SEJ")
dbSelectArea("SEO")
dbSelectArea("SEN")
dbSelectArea("SE5")
dbSelectArea("SA6")
dbSelectArea("SE1")

mBrowse("SE1",OemToAnsi(STR0006),aRotina,,,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os Arquivos ASCII ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FCLOSE(nHdlBco)
FCLOSE(nHdlConf)

If SmIsHtml() .And. File(cArqEnt2)
	FERASE(cArqEnt2)
EndIf	

RestArea(aAreaOld)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fA200Ger ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Comunicacao Bancaria - Retorno                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fA200Ger()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa200gera(cAlias)
Processa({|lEnd| fa200Ger(cAlias)})  // Chamada com regua
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fA200Gera³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Comunicacao Bancaria - Retorno                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fA200Ger()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M200                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA200Ger(cAlias)   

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
Local cData       := ""
Local cPosNsNum   := ""
Local nLenNsNum   := 0
Local cPosOutrD   := ""
Local nLenOutrD   := 0
Local lBaixou     := .F.
Local nSavRecno   := Recno()
Local lRet        := .F.
Local nPos        := 0
Local aTabela     := {}
Local lNaoExiste  := .F.
Local cIndex      := " "
Local lFirst      := .F.
Local cMotSist    := Space(2)		// motivo da ocorrencia no sistema
Local cMotBan     := Space(10)		// motivo da ocorrencia no banco
Local nCont       :=  0
Local cMotivo     := ""
Local lSai        := .F.
Local aLeitura    := {}
Local aValores    := {}
Local cNomeArq    := ""
Local aCampos     := {}
Local lAchou      := .F.
Local nTamParc    := Len(SE1->E1_PARCELA) //TAMSX3("E1_PARCELA")[1]
Local cDirCfg     := "\CFG_CNAB\"
Local cDirEnvio   := GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB"))) + "\REMESSA\
Local cDirRet     := GetMv("MV_DRCNAB")+ IIF(EMPTY(GetMV("MV_LOCCNAB")), GetEnvServer() , Alltrim(GetMV("MV_LOCCNAB")))  +"\RETORNO\
Local cItem       := "" 
Local cBcoPdr     := AllTrim(GetMv("MV_BANCO"))
Local cChave      := ""
Local cConteudo   := ""
Local cSubCta     := ""

Local aJson       := SmRestContent()
Local lAPI        := !( Empty(aJson) )
Local lRet        := .F.
Local nProc       := 0

Private cBanco    := ""
Private cAgencia  := ""
Private cConta    := ""
Private lAut      := .F.
Private nTotAbat  := 0
Private cArquivo  := ""
Private dDataCred := CtoD(Space(8))
Private nTotal    := 0

If  lAPI
	cDirEnvio := "\system\tmptransf\REMESSA\"
	cDirRet   := "\system\tmptransf\RETORNO\"
EndIf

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

If  lAPI

	aParamBankId := SmParentKey(aJson[#"parametersBankid"], "parametersBank")

	cBanco    := aParamBankId[1]
	cAgencia  := aParamBankId[2]
	cConta    := aParamBankId[3]
	cSubCta   := aParamBankId[4]

	cArqEnt   := cDirRet + aJson[#"fileName"]
	cConteudo := Decode64(aJson[#"fileContent"])

	MemoWrite(cArqEnt, cConteudo)

Else
	pergunte("M200FI",.T.)
	cBanco  := mv_par01
	cAgencia:= mv_par02
	cConta  := mv_par03
	cSubCta := mv_par04
EndIf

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
	Help(2,"Parametros",STR0015,nil)//"Parametros do banco informado nao encontrado."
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
	Help(2,"TiposTitulo",STR0016,nil) //"Nao Encontrado Tabela Tipos de Titulos x Instrucao CNAB"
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
	//cArqConf:=cGetFile("*.2RR|*.2RR",OemToAnsi("Abrir Arquivo..."),,cDirRet,.T.,GETF_LOCALHARD+GETF_NOCHANGEDIR,.T.)//	"C:\TOTVS\First\First_Data\cnab\cfg\ITAU.2RR"
	If !Empty(cBcoPdr)
		cArqConf:= cDirCfg+cBcoPdr+"CR.2RR"
	Else
		If  lAPI
			cArqConf:= cDirCfg+cBanco+"CR.2RR"
		Else
			cArqConf:=cGetFile("*.2RR|*.2RR",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR"+cDirCfg,.T.,GETF_NOCHANGEDIR,.T.)//"SERVIDOR\cnab\cfg\"			"C:\TOTVS\First\First_Data\cnab\cfg\ITAU.2RR"
		EndIf
	EndIf
	IF !HtmlFile(cArqConf)
		Help(2,"ConfCNAB",STR0017,nil)//"Arquivo de configuracao CNAB nao encontrado."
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
		FREAD(nHdlConf,@xBuffer,502)//85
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

If  lAPI
	nHdlBco := FOPEN(cArqEnt,0+64)
Else
	//cArqEnt:=Alltrim(mv_par05)C:\TOTVS\First\First_Data\cnab\cfg\ITAU.2RR                
	cArqEnt := cGetFile("*.RET|*.RET",OemToAnsi("Abrir Arquivo..."),,cDirRet,.T.,GETF_LOCALHARD+GETF_NOCHANGEDIR,.T.)//	"C:\TOTVS\First\First_Data\cnab\receber\retorno\3.RET"
	IF !HtmlFile(cArqEnt)
		MsgStop(STR0018)//"Arquivo nao encontrado."
		RestArea(aAreaOld)
		Return .F.
	ElseIf SmIsHtml()
		xMakeDir("\system\tmptransf\")
		CpyT2S(cArqEnt,"\system\tmptransf", .F.)
		cArqEnt2 := "\system\tmptransf\"+JustFName(cArqEnt)
		nHdlBco:=FOPEN(cArqEnt2,0+64)
	Else	
		nHdlBco:=FOPEN(cArqEnt,0+64)	
	EndIF
EndIf

If !(Chk200File(cArqEnt))
	RestArea(aAreaOld)
	Return .F.
EndIf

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
If  !( lAPI )
	ProcRegua( nTamArq/nTamDet , 24 )
EndIf

lFirst := .F.
nTotAger := 0
If !Empty(cBcoPdr)
	cArqConf:= cDirCfg+cBcoPdr+"CR.2RR"
Else
	If  lAPI
		cArqConf:= cDirCfg+cBanco+"CR.2RR"
	Else
		cArqConf:= cGetFile("*.2RR|*.2RR",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR"+cDirCfg,.T.,GETF_NOCHANGEDIR,.T.)//"SERVIDOR\cnab\cfg\"			"C:\TOTVS\First\First_Data\cnab\cfg\ITAU.2RR"
	EndIf
EndIf

If !HtmlFile(cArqConf)
	Help(2,"ConfCNAB",STR0017,nil)//"Arquivo de configuracao CNAB nao encontrado."
	RestArea(aAreaOld)
	Return .F.
EndIF

While nLidos <= nTamArq
	
	If  !( lAPI )
		IncProc()
	EndIf
	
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
	
		//cArqConf:="BCO"+cBanco+".2RR"C:\TOTVS\First\First_Data\cnab\receber\retorno\3.RET      
		If !HtmlFile(cArqConf)
			Help(2,"ConfCNAB",STR0017,nil)//"Arquivo de configuracao CNAB nao encontrado."
			RestArea(aAreaOld)
			Return .F.
		EndIf
		
		aLeitura := ReadCnab3(nHdlBco,cArqConf,nTamDet)    
		If ( Empty(aLeitura[1]) )
			nLidos += nTamDet
			Loop
		Endif
		cNumTit  := SubStr(aLeitura[1],1,25)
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
		
		//aValores := ( { cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nVaLOutrD, nValCc, dDataCred, cOcorr, cMotBan, xBuffer })
		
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
		
	Else
		
		//cArqConf:="BCO"+cBanco+".2RR"C:\TOTVS\First\First_Data\cnab\receber\retorno\3.RET      
		If !HtmlFile(cArqConf)
			Help(2,"ConfCNAB",STR0017,nil)//"Arquivo de configuracao CNAB nao encontrado."
			RestArea(aAreaOld)
			Return .F.
		EndIf
		
		aLeitura := ReadCnab2(nHdlBco,cArqConf, nTamDet)
		If ( Empty(aLeitura[1]) )
			nLidos += nTamDet
			Loop
		EndIf

		cNumTit  := SubStr(aLeitura[1],1,25) 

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
		
		//aValores := ( { cNumTit, dBaixa, cTipo, cNsNum, nDespes, nDescont, nAbatim, nValRec, nJuros, nMulta, nVaLOutrD, nValCc, dDataCred, cOcorr, cMotBan, xBuffer })
		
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

		Help(2,"OcorrCNAB",STR0019+cBanco+STR0020+cOcorr,nil)//"Ocorrencia nao encontrada no cadastro Ocorr.CNAB Banco x Sistema - Banco "##" Ocorrencia: "

	EndIf
	lHelp       := .F.
	lNaoExiste  := .F.				// Verifica se registro de reciclagem existe no SE1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe o titulo no SE1. Caso este titulo nao seja ³
	//³ localizado, passa-se para a proxima linha do arquivo retorno. ³
	//³ O texto do help sera' mostrado apenas uma vez, tendo em vista ³
	//³ a possibilidade de exist6irem muitos titulos de outras filiais.³
	//³ OBS: Sera verificado inicialmente se nao existe outra chave   ³
	//³ igual para tipos de titulo diferentes.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	If SEM->EM_OCORR != "39"		// cod 39 -> indica reciclagem
		lAchou := .F.
		dbSetOrder(13) //E1_FILIAL+E1_SEUNUM

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Primeiro pesquisar por E1_SEUNUM                              ³
		//³ Indice criado em 23/10/2010 - Permitir pesquisa de titulos    ³
		//³ pelo campo E1_SEUNUM                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If dbSeek(xFilial("SE1") + aLeitura[1])
			// Buscar na tabela as posições do campo E1_SEUNUM
		
			cEspecie := SE1->E1_TIPO                                       
			lAchou := .T.
			nPos   := 1
		EndIf

		If !lAchou		
			dbSetOrder(1) // E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso não tenha encontrado o titulo na chave anterior, utilizar³
			//³ a chave atual                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If dbSeek(xFilial("SE1")+cNumTit)
				cEspecie := SE1->E1_TIPO                                       
				lAchou := .T.
				nPos   := 1
			EndIf

			If !lAchou .and. dbSeek(xFilial("SE1")+Substr(cNumTit,1,9))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso não tenha encontrado o titulo, preencher chave com       ³
				//³ numero do titulo + parcela + tipo                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cEspecie := SE1->E1_TIPO                                       
				lAchou := .T.
				nPos   := 1
			Endif
		EndIf
			
		While !lAchou
			// Busca por chave antiga
			
			dbSetOrder(1)
			If !dbSeek(xFilial("SE1")+AllTrim(cNumTit))//dbSeek(xFilial("SE1")+cNumTit+Space(nTamParc)+cEspecie)
				nPos := Ascan(aTabela, {|aVal|aVal[1] == Substr(cTipo,1,2)},nPos+1)
				If nPos != 0
					cEspecie := aTabela[nPos][2]
				Else
					Exit
				Endif
			Else
				Exit
			EndIf
		Enddo
	
		If nPos == 0
			lHelp := .T.
		EndIf
		
		If lHelp
			Help(2,"Titulo",STR0021+cNumTit+" "+cEspecie+")", nil)//"Titulo nao Localizado ("
		EndIf
	Else
		
		Help(2,"Titulo",STR0021+cNumTit+" "+cEspecie+")",nil)//"Titulo nao Localizado ("
		lNaoExiste := .T.
		
	EndIf
	
	If  lHelp .Or. lNaoExiste
		lRet := .F.
	Else
		lSai := .F.
		If SEM->EM_OCORR $ "03ü15ü16ü17ü40ü41ü42"		//Registro rejeitado
			For nCont := 1 To Len(cMotBan) Step 2
				cMotivo := Substr(cMotBan,nCont,2)
				If fa200Rejei(cMotivo)
					lSai := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Trata tarifas da retirada do titulo do banco	³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					If nDespes > 0 .or. nOutrDesp > 0		//Tarifas diversas
						Fa200Tarifa()
					Endif
					
					Exit
					
				EndIf
				
			Next nCont
			
			If lSai
				If (SEG->EG_NRBYTES == 400) //CNAB MODELO 1
					nLidos += nTamDet
				EndIf
				Loop
			EndIf
		EndIf
		
		BEGIN TRANSACTION
		
		If SEM->EM_OCORR $ "06ü07ü08ü36ü37ü38ü39"		//Baixa do Titulo
			
			nValEstrang := SE1->E1_SALDO
			nTotAbat	:= 0//SumAbatRec(SE1->E1_SERIE,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_MOEDA,"S",dBaixa)
			cBanco      := Iif(Empty(SE1->E1_BANCO),cBanco,SE1->E1_BANCO)
			cAgencia    := Iif(Empty(SE1->E1_AGENCIA),cAgencia,SE1->E1_AGENCIA)
			cConta      := Iif(Empty(SE1->E1_CONTA),cConta,SE1->E1_CONTA)
			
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
			
			lBaixou:=fA070Grv(cNsNum,.T.,dDataCred,.f.,cArqEnt,SEM->EM_OCORR)
			
			If lBaixou
				nTotAGer+=nValRec
				//Para baixa totalizadora somente gravo o movimento de titulos que
				//nao estejam em carteira descontada (2 ou 7) pois este movimento bancario
				//já foi gerado no momento da transferencia ou montagem do bordero
				If !(SE1->E1_SITUACA $ "2/7")
					//IMPLEMNTACOES FUTURAS
				EndIf				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava Outros Cr‚ditos, se houver valor                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nValcc > 0
				fa200Outros()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Credito em C.Corrente -> gera ³
			//³ arquivo de reciclagem         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SEM->EM_OCORR $ "39"
				//IMPLEMNTACOES FUTURAS
			EndIf
		EndIf
		
		If nDespes > 0 .or. nOutrDesp > 0		//Tarifas diversas
			Fa200Tarifa()
		EndIf
		
		If SEM->EM_OCORR == "02"			// Confirma‡„o
			RecLock("SE1")
			SE1->E1_OCORREN := "02"
			If Empty(SE1->E1_NUMBCO)
				SE1->E1_NUMBCO  := cNsNUM
			EndIf
			MsUnLock()
		EndIf        
		
		cItem := GetSx8Num( "SEQ" , "EQ_ITEM" )
		Iif( __lSx8,ConfirmSx8(),RollBackSx8())
		
		RecLock( "SEQ" , .T. )
		SEQ->EQ_FILIAL	:= xFilial("SEQ")
		SEQ->EQ_NUM		:= SE1->E1_NUM
		SEQ->EQ_PARCELA	:= SE1->E1_PARCELA
		SEQ->EQ_TIPO	:= SE1->E1_TIPO
		SEQ->EQ_PESSOA	:= SE1->E1_PESSOA
		SEQ->EQ_NOME	:= SE1->E1_NOME
		SEQ->EQ_SERIE	:= SE1->E1_SERIE
		SEQ->EQ_ITEM	:= cItem
		SEQ->EQ_VENCTO	:= SE1->E1_VENCREA
		SEQ->EQ_FILORIG	:= SE1->E1_FILORIG
		SEQ->EQ_VALOR 	:= IIF(EMPTY(SE1->E1_SALDO), SE1->E1_VALOR, SE1->E1_SALDO)
		If !Empty(cMotBan)
			SEQ->EQ_MOTIV1	:= SubStr(cMotBan,1,2)
			SEQ->EQ_DESCM1	:= Posicione( "SEI",1,SubStr(cMotBan,1,2),"EI_DESCRI")
		EndIf
		SEQ->EQ_OCORR1	:= cOcorr
		SEQ->EQ_DESCO1	:= SEM->EM_DESCRI
		SEQ->EQ_DTDIGIT	:= dDataBase()
		MsUnlock()
		
		END TRANSACTION

		++nProc
		lRet := .T.

	EndIf
	// Avanca uma linha do arquivo retorno
	nLidos+=nTamDet

EndDo

If  lAPI
	If  !( lRet )
		Help(2,"ProcesCNAB",STR0025 + SmTrimJSon(nProc),nil)  //"Problema no processamento do arquivo! Titulos processados: "
	Else
		SmRestResponse('{"message" : "' + STR0026 + '", "counted" : ' + SmTrimJSon(nProc) + '}') //"Arquivo CNAB processado!"
	EndIf
EndIf

dbSelectArea("SE1")
dbGoTo( nSavRecno )
RestArea(aAreaOld)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA200Par  ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Aciona parametros do Programa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA200Par()
Pergunte( cPerg )
//mv_par05 := UPPER(mv_par05)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA200Rejei³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Trata titulo rejeitado.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fa200Rejei                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa200Rejei(cMotivo)
Local cAlias := Alias()
Local lRet := .F.
Private cSituant := "0"

dbSelectArea("SEM")
// Procura pela chave completa->banco+ocorrencia+tipo+motivo banco
If dbSeek(xFilial("SEM")+cBanco+cOcorr+"2"+cMotivo)
	IF SEM->EM_MOTSIS == "01" .OR. EMPTY(SEM->EM_MOTSIS)	// Titulo protestado ou nao pago
		dbSelectArea("SEN")											// Retorna p/ carteira
		dbSetOrder(1)
		If dbSeek(xFilial("SEN")+SE1->E1_NUMBOR+SE1->E1_SERIE+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)
			Reclock( "SEN" , .F. , .T.)
			SEN->(dbDelete( ))
			MsUnlock()
		EndIf
		
		cSituant := SE1->E1_SITUACA
		Reclock( "SE1" )
		SE1->E1_SITUACA := "0"
		SE1->E1_BANCO   := Space(Len(SE1->E1_BANCO) )
		SE1->E1_AGENCIA := Space(Len(SE1->E1_AGENCIA ) )
		SE1->E1_CONTA   := Space(Len(SE1->E1_CONTA  ) )
		SE1->E1_DATABOR := CtoD ("  /  /  ")
		SE1->E1_NUMBOR  := Space(Len(SE1->E1_NUMBOR ) )
		SE1->E1_NUMBCO  := Space(Len(SE1->E1_NUMBCO ) )
		//Exclui movimento e atualiza saldo de Cobrança Descontada
		If(SE1->E1_STATUS=="B")
			DelTitCD()
			SE1->E1_STATUS := " "
		EndIf
		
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
±±³Fun‡…o    ³fA200Tarif³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata uma determinada tarifa.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fa200Tarifa( )                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa200Tarifa(nTotDesp, nTotOutD)

Local cAlias := Alias()
Local cCodCat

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

If !Empty(SEG->EG_CATDESP)
	cCodCat := SEG->EG_CATDESP
Else 
	cCodCat := SE1->E1_CODCAT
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
	SE5->E5_CODCAT:= cCodCat
	SE5->E5_RECPAG := "P" 
	SE5->E5_DTDIGIT:= dDataBase
	SE5->E5_BANCO  := SE1->E1_BANCO
	SE5->E5_AGENCIA:= SE1->E1_AGENCIA
	SE5->E5_CONTA  := SE1->E1_CONTA
	SE5->E5_SERIE	 := SE1->E1_SERIE
	SE5->E5_NUM := SE1->E1_NUM
	SE5->E5_PARCELA:= SE1->E1_PARCELA
	SE5->E5_TIPO   := SE1->E1_TIPO
	SE5->E5_PESSOA := SE1->E1_PESSOA
	SE5->E5_HISTORI := SEM->EM_DESCRI
	SE5->E5_MOVBCO	:= "1"
	SE5->E5_DTCRED	:= dDataCred
	
	MsUnlock()
	
	
	SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG,"-", SE5->E5_DTCRED)
	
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
	SE5 ->E5_CODCAT:= cCodCat
	SE5 ->E5_RECPAG := "P"
	SE5 ->E5_DTDIGIT:= dDataBase
	SE5 ->E5_SERIE  := SE1->E1_SERIE
	SE5 ->E5_NUM := SE1->E1_NUM
	SE5 ->E5_PARCELA:= SE1->E1_PARCELA
	SE5 ->E5_TIPO   := SE1->E1_TIPO
	SE5 ->E5_PESSOA := SE1->E1_PESSOA
	SE5 ->E5_HISTORI := SEM->EM_DESCRI
	SE5 ->E5_BANCO  := SE1->E1_BANCO
	SE5 ->E5_AGENCIA:= SE1->E1_AGENCIA
	SE5 ->E5_CONTA  := SE1->E1_CONTA
	SE5->E5_MOVBCO	:= "1"
	SE5->E5_DTCRED	:= dDataCred
	
	MsUnlock()
	
	SmAtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALPAG,"-", SE5->E5_DTCRED)
	
	dbSelectArea("SE5")
	
Endif
dbSelectArea(cAlias)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fA200Outro³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Trata uma determinada tarifa.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fa200Tarifa( )                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fa200Outros( nTotValcc )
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
SE5->E5_DATA   := Iif(Empty(dBaixa),dDataBase,dBaixa)
SE5->E5_VALPAG := nValcc
SE5->E5_CODCAT:= SE1->E1_CODCAT
SE5->E5_RECPAG := "R"
SE5->E5_DTDIGIT:= dDataBase
SE5->E5_BANCO  := SE1->E1_BANCO
SE5->E5_AGENCIA:= SE1->E1_AGENCIA
SE5->E5_CONTA  := SE1->E1_CONTA
SE5->E5_SERIE:= SE1->E1_SERIE
SE5->E5_NUM := SE1->E1_NUM
SE5->E5_PARCELA:= SE1->E1_PARCELA
SE5->E5_TIPO   := SE1->E1_TIPO
SE5->E5_PESSOA := SE1->E1_PESSOA
SE5->E5_HISTORI := SEM->EM_DESCRI
SE5->E5_MOVBCO	:= "1"
SE5->E5_DTCRED	:= dDataCred


MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza saldo bancario.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SmAtuSalBco(cBanco,cAgencia,cConta,dBaixa,nValcc,"+", SE5->E5_DTCRED)

dbSelectArea("SE5")

dbSelectArea( cAlias )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Chk200File³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 24/11/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Checa se arquivo de TB j  foi processado anteriormente	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Chk200File()  											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SM1M200													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Chk200File(cArqVal, lAPI)

Local nA       := 0
LOCAL cNumEmp  := "SMALL"
LOCAL cFile    := "TB"+cNumEmp+".VRF"
LOCAL lRet     := .F.
LOCAL aFiles   := {}
LOCAL cString  := ""
LOCAL nTam     := 0
LOCAL nHdlFile := 0
Local nPosBar  := 1

Default lAPI := .F.

nPosBar :=  at("\",cArqVal) 
While nPosBar > 0
	cArqVal := substr(cArqVal,nPosBar+1,Len(cArqVal))
	nPosBar :=  at("\",cArqVal)
	If nPosBar == Len(cArqVal)
		Return .F.  
	EndIf
EndDo

If !HtmlFile(cFile)
	nHdlFile := fCreate(cFile)
ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tenta abrir o arquivo em modo exclusivo e Leitura/Gravacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do  While ((nHdlFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)) == -1) .And. ;
			   ( (!(lAPI) .And. MsgYesNo(STR0013+cNumEmp+STR0014, STR0012)) .Or. (lAPI .And. (++nA < 5)) )
		If  lAPI
			Inkey(3)  //Aguarda 3 segundos
		EndIf
	EndDo
Endif

If  (nHdlFile > 0)
	nTam := 35 //TamSx1("AFI200","04")[1] // Tamanho do parametro
	xBuffer := SPACE(nTam)
	// Le o arquivo e adiciona na matriz
	While fReadLn(nHdlFile,@xBuffer,nTam)
		Aadd(aFiles, Trim(xBuffer))
	EndDo
	
	If ASCAN(aFiles,AllTrim(cArqVal)) > 0
		Help(2,"ARQTRANS", STR0022, nil)//"Arquivo de Transmissao Bancaria j  processado"
	Else
		fSeek(nHdlFile,0,2) // Posiciona no final do arquivo
		cString := Alltrim(cArqVal)+Chr(13)+Chr(10)
		fWrite(nHdlFile,cString)	// Grava nome do arquivo a ser processado
		lRet := .T.
	EndIf
	fClose(nHdlFile)
Else
	Help(2,"ERROLEITURA",STR0023,nil)//"Erro na leitura do arquivo de entrada"
EndIf

Return lRet


///----------------------------------------------------------------------------------///

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ fA070Grv ³ Autor ³ Wagner Xavier 		³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fun‡„o utilizada para atualizar a baixa efetuada			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fA070Grv()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gen‚rico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA070Grv(cNsNum,lExterno,dDtCredito,lJuros,cArqEnt,cOcorr,nTxMoeda,lGerChqAdt)

Local nSaldo
Local cNum,cPrefixo,cParcela
Local aBaixas     := {}
Local nSE1Rec := 0
Local lDuplDesc  := .F.

DEFAULT nTxMoeda := 0
DEFAULT lGerChqAdt := .F. // Gera cheque para Adiant ? Pergunta na baixa manual.

lJuros		:= Iif(lJuros == NIL, .F., lJuros )
cNsNum		:= Iif(cNsNum==NIL," ",cNsNum)
cArqEnt     := Iif(cArqEnt==Nil," ",cArqEnt)		// Oriundo do Fina200 (Arquivo Cnab)
nAcresc     := If(Type("nAcresc") != "N",0,nAcresc)
nDecresc    := If(Type("nDecresc") != "N",0,nDecresc)
cOcorr      := Iif(cOcorr==Nil,"  ",cOcorr)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a baixa do titulo											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExterno
	nValPadrao := nValRec-(nJuros+Iif(SE1->E1_MOEDA<="1",nCm,0)+nMulta-nDescont-nTotAbat+nAcresc-nDecresc)
	If nValPadrao < SE1->E1_SALDO
		nValpadrao -= nTotAbat
	Endif
Else
	nValPadrao := nValRec-(nJuros+Iif(SE1->E1_MOEDA<="1",nCm,0)+nMulta-nDescont+nAcresc-nDecresc)
Endif

If SE1->E1_SALDO == 0
	Return .f.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se saldo estava em outra moeda, caso estiver, converte valor ³
//³recebido pela taxa diaria da moeda												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE1->E1_MOEDA > "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Taxa Moeda ‚ contratada                             ³
	//³Permite diferenca menor que 0.01 na compara‡„o...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"
		nCalc := nValEstrang
	Else
		nCalc := nValestrang+Round(xMoeda(nDescont-nMulta-nJuros-nAcresc+nDecresc,1,Val(SE1->E1_MOEDA),dBaixa,4,,nTxMoeda),2)
	Endif
	If (SE1->E1_SALDO+SE1->E1_ACRESC-SE1->E1_DECRESC) - nCalc >= 0.01
		nSaldo := SE1->E1_SALDO-nCalc
	Else
		nSaldo := 0
	Endif
Else
	// lExterno == .T. ==> CNAB
	nSaldo := SE1->E1_SALDO - nValPadrao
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

RecLock("SE1")
nSE1Rec := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava um registro para cada Movimenta‡„o Banc ria 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDescont := nDescont + nDecresc
nJuros   := nJuros +nAcresc

lDuplDesc := .F.
SEO->(dbSetOrder(1))

If SEO->(dbSeek(xFilial("SEO")+SE1->E1_SITUACA))
	lDuplDesc := (SEO->EO_DESCONT == "1")      // DUPLICATA DESCONTADA
EndIf

FA070Mov( lDuplDesc,dDtCredito,@aBaixas,cArqEnt,cOcorr,nTxMoeda)

dbSelectArea("SE1")
cNum	  	:= SE1->E1_NUM
cPrefixo	:= SE1->E1_SERIE
cParcela	:= SE1->E1_PARCELA
cCliente	:= SE1->E1_PESSOA
cTipo   	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Complementa grava‡Æo da baixa tit. principal  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
dbGoto(nSE1Rec)
RecLock("SE1",.F.)
Replace E1_SALDO	  With nSaldo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se saldo for menor que zero, for‡a o seu zeramento pois ocorre de o u-³
//³suario realmente receber o valor em real a maior que o saldo em dolar ³
//³gerando uma cota‡„o a maior e consequente saldo negativo, indevido    ³
//³SOMENTE PARA BAIXA MANUAL.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE1->E1_SALDO < 0
	Replace E1_SALDO With 0
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava "Nosso Numero" apenas se o campo for vazio e a variavel³
//³ possuir conte£do. A variavel  "cNsNum" vem preenchida somente³
//³ quando esta fun‡„o fa070grv for chamada pelo programa FINA200³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cNsNum) .and. Empty(SE1->E1_NUMBCO)
	SE1->E1_NUMBCO := cNsNum
Endif

SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
MsUnlock()

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FA070Mov ³ Autor ³ Wagner Xavier 		³ Data ³ 06/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera‡„o da Movimenta‡„o Banc ria 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA070Mov(ExpC1)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Hist Padrao 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA070													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA070Mov( lDuplDesc, dDtCredito, aBaixas, cArqEnt, cOcorr, nTxMoeda)
Local cAlias:=ALIAS(),cHistMov:=""

LOCAL cCodLP    := Mv_Par06
LOCAL cArqLP
LOCAL nTotLP	:= 0
LOCAL nHdlPrv	:= 0		
Local lCobDesc:= SE1->E1_STATUS=="B" //Indica se o título já foi baixado como cobrança descontada
Local cChave1 := ""
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := Posicione("SX5",1,"09FIN","X5_DESCRI")

cArqEnt     := Iif(cArqEnt==Nil," ",cArqEnt)
cOcorr      := Iif(cOcorr==Nil,"  ",cOcorr)

If EMPTY(Alltrim(GetMv("MV_MENRET")))
	cHistMov:= "Valor recebido s/ titulo"
Else
	cHistMov:= Alltrim(GetMv("MV_MENRET"))
EndIf

dbSelectArea("SA6")
SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )

dbSelectArea("SE5")
RecLock("SE5",.T.)
SE5->E5_FILIAL := xFilial("SE5")
SE5->E5_BANCO	:= cBanco
SE5->E5_AGENCIA	:= cAgencia
SE5->E5_CONTA	:= cConta
SE5->E5_DATA	:= dBaixa
SE5->E5_VALPAG	:= nValRec
SE5->E5_CODCAT	:= SE1->E1_CODCAT
SE5->E5_RECPAG	:= "R"
SE5->E5_TIPO	:= SE1->E1_TIPO
SE5->E5_HISTORI	:= cHistMov
SE5->E5_SERIE	:= SE1->E1_SERIE
SE5->E5_NUM	:= SE1->E1_NUM
SE5->E5_PARCELA	:= SE1->E1_PARCELA
SE5->E5_PESSOA	:= SE1->E1_PESSOA
SE5->E5_DTDIGIT	:= dDataBase
SE5->E5_ARQCNAB	:= cArqEnt
SE5->E5_CNABOC	:= cOcorr
SE5->E5_FILORIG := SE1->E1_FILORIG
SE5->E5_FLUXO := SA6->A6_FLUXO
SE5->E5_DTCRED	:= dDataCred
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os valores agregados ao titulo no totalizador ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Replace E5_JUROS   With nJuros
Replace E5_MULTA   With nMulta
Replace E5_DESC   With nDescont
Replace E5_MOVBCO	With If(!lDuplDesc, "1", "2")

//Para cobrança descontada, gera movimento bancário sem atualizar saldo.
If(lCobDesc)
	SE5->E5_TIPODOC := "TR"
	SE5->E5_MOVBCO  := "2"
	SE5->E5_FLUXO   := "2"
EndIf

SE5->E5_CTRCOM 		:= SmGetSX8("SE5", "E5_CTRCOM", 12)
SE5->(ConfirmSx8())

MsUnlock()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para Lan‡amento Contabil 						³
//³ por Daniel A.M. Moreira em 04/12/08         		³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodLP)
	nHdlPrv:=HeadProva(cLote,"SM1M200",cUsuario(),@cArqLP)
	nTotLP+=DetProva(nHdlPrv,cCodLP,"SM1M200",cLote)
	RodaProva(nHdlPrv,nTotLP)
	cChave1 := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG)
	CTB_Incl(cArqLP,nHdlPrv,3,cLote,Iif(Mv_Par05==1,.F.,.T.),.F.,,,,,,,"FIN",cChave1)
EndIf

M130ComBx(SE1->E1_NUM,SE1->E1_SERIE,SE1->E1_VALOR,SE5->E5_VALPAG - nJuros - nMulta,SE5->E5_CTRCOM,,,SE1->E1_PARCELA,,,,,SE1->E1_IMPIPI, SE1->E1_IMPST)

If ! lDuplDesc .And. !lCobDesc // somente atualiza saldo bancario se nao for desconto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravar Saldo Banc rio 											        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SmAtuSalBco(cBanco,cAgencia,cConta,dDtCredito,nValRec,"+", SE5->E5_DTCRED)

EndIf

dbSelectArea(cAlias)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M200Ret ºAutor  ³Paulo Carnelossi    º Data ³  27/04/04   º±±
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
Static Function M1M200Ret()
Local aPerg := {}
Local cPerg := "M200FI"
//                       PORTUGUES      		ESPANHOL        		INGLES
Aadd(aPerg, {cPerg,"01","Banco"					,"Banco"				,"Banco"				,"mv_ch1","C",3,0,1,"G"," ","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","","SEG"})
Aadd(aPerg, {cPerg,"02","Agencia"				,"Agencia"				,"Agencia"				,"mv_ch2","C",5,0,1,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"03","Conta"					,"Conta"				,"Conta"				,"mv_ch3","C",10,0,1,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"04","Sub-Conta"				,"Sub-Conta"			,"Sub-Conta"			,"mv_ch4","C",03,0,1,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"05","Visualiza LP"          ,"Visualiza LP"         ,"Visualiza LP"         ,"mv_ch6","N",1,0,1,"C","","mv_par05","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""})
Aadd(aPerg, {cPerg,"06","LP Default"            ,"LP Default"           ,"LP Default"           ,"mv_ch7","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par06,'5'))","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","VA5"})
CreateSX1(aPerg)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fReadLn   ³ Autor ³ Claudio D. de Souza   ³ Data ³ 24/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta funcao tenta ler uma linha a partir do arquivo especi- ³±±
±±³          ³ficado pelo fHandle. Sera assumido que a linha termina com  ³±±
±±³          ³um CR / LF.			                                         ³±±
±±³          ³O retorno da linha sera o parametro cbuffer que precisa ser ³±±
±±³          ³passado por referencia. Esta versao ‚ bufferizada para      ³±±
±±³          ³melhor performance                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fReadLn( nHandle, @cLinha, 1024 )	-> .T. Se a linha foi lida³±±
±±³          ³                                     .F. Fim do arquivo	  ³±±							
±±³          ³fHandle  - Handle retornado por FOpen() ou fCreate()        ³±±
±±³          ³cBuffer  - Onde a linha sera retornada (por referencia.)    ³±±
±±³          ³nMaxLine - Tamanho maximo da linha                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Generica																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION FReadLn(fHandle, cBuffer, nMaxLine)
LOCAL cLine, nEol, nNumRead, nSavePos

cLine   := Space(nMaxLine)
cBuffer := ""

// Salva posi‡ao corrente do arquivo para reposicionar posteriormente
nSavePos := fSeek(fHandle,0,FS_RELATIVE)
nNumRead := FRead(fHandle, @cLine, nMaxLine)

IF (nEol := At(CHR(13)+CHR(10), SubStr(cLine, 1, nNumRead))) == 0
	cBuffer := cLine                     // Fim da linha lida ou EOF
ELSE
	cBuffer := SubStr(cLine, 1, nEol - 1)  // Copia ate o EOL
	
	// Posiciona na proxima linha (skip) ...
	FSeek(fHandle, nSavePos + nEol + 1, FS_SET)
	
ENDIF

RETURN nNumRead != 0        // Se a ultima leitura nao teve sucesso ou eof
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChangDate ³ Autor ³ Wagner Xavier         ³ Data ³ 23/06/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte um string data para o formato ddmmaa de acordo com ³±±
±±³          ³um determionado tipo passado para a fun‡„o.                 ³±±
±±³          ³Tipo 1 - ddmmaa                                             ³±±
±±³          ³Tipo 2 - mmddaa                                             ³±±
±±³          ³Tipo 3 . aammdd                                             ³±±
±±³          ³Tipo 4 - ddmmaaaa                                           ³±±
±±³          ³Tipo 5 - aaaammdd                                           ³±±
±±³          ³Tipo 6 - mmddaaaa                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ChangDate(__cData,nPosicao)
LOCAL nPosDia:=0,nPosMes:=0,nPosAno:=0
LOCAL aSubs  := {}

// posicao do dia,mes,ano,tamanho do ano;
AADD( aSubs,{ 01,03,05,2 } )
AADD( aSubs,{ 03,01,05,2 } )
AADD( aSubs,{ 05,03,01,2 } )
AADD( aSubs,{ 01,03,05,4 } )
AADD( aSubs,{ 07,05,01,4 } )
AADD( aSubs,{ 03,01,05,4 } )

If nPosicao == 0
	nPosicao++
Endif

nPosDia := aSubs[nPosicao][1]
nPosMes := aSubs[nPosicao][2]
nPosAno := aSubs[nPosicao][3]

__cData := Substr(__cData,nPosDia,2)+Substr(__cData,nPosMes,2)+Substr(__cData,nPosAno,aSubs[nPosicao][4])

If Len(__cData) == 8
	__cData := Substr(__cData,1,4)+Substr(__cData,7,2)
Endif
Return(__cData)
