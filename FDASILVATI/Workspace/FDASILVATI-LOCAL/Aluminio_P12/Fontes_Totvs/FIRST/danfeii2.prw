#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#include "shell.ch"

#DEFINE VBOX      		070
#DEFINE VSPACE    		006
#DEFINE HSPACE   		006
#DEFINE HMARGEM   		070//030
#DEFINE VMARGEM   		070//030/50
#DEFINE MAXMENLIN 		076 //Máximo de caracteres por linha de dados adicionais
#DEFINE MENLINPAI		037 //Acréscimo de posições para informações adicionais em DANFE PAISAGEM
#DEFINE ALIGN_LEFT 		0
#DEFINE ALIGN_CENTER	2
#DEFINE ALIGN_RIGHT		1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PrtNfeSef ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rdmake de exemplo para impressão da DANFE no formato Retrato³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PrtNfeSef(cIdEnt,cSerie,cNotaIni,cNotaFim,nTipDoc,cPosCBar,cPosCBarOf,aTransm)
Local aArea     := GetArea()
Local oFilial   := FilialHash():New()
Local cLocal    := "\spool\"
Local cLocSaas:= GetMv("MV_DANFTSS")
Local lAdjustToLegacy:= .T.
Local cReport   := "Danfe_" + JustChars(oFilial:Get("CNPJ"), "0123456789") + "_"
Local lContinue := .T.
Local nOrient
Local oDanfe
Local lOk       := .T. 
Local lLocal    := .T.
Local aPerg		:= {}

Private MAXITEM 	:= 18
Private MAXITEMP2	:= 067
Private nTipoLay 	:= 1 // Retrato (1) ou paisagem (2)
Private aUf       := {}

If !(ValType(cNotaIni) == "C" .And. ValType(cNotaFim) == "C" .And. ValType(cSerie) == "C" .And. ValType(nTipDoc) == "N")
	DbSelectArea("SX1")
	DbSetOrder(1)
	If !DBSEEK("NFSIGW01")
		aPerg := {;
		{"NFSIGW","01","Da Nota Fiscal ?",		"?De Factura ?",		"From invoice ?",	"MV_CH1","C",09,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
		{"NFSIGW","02","Ate a Nota Fiscal ?",	"?A Factura ?",			"To invoice ?",		"MV_CH2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""},;
		{"NFSIGW","03","Da Serie ?",			"?De Serie ?",			"From Series ?",	"mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
		{"NFSIGW","04","Tipo de Operacao ?",	"?Tipo de Operacion ?",	"Operation Type ?",	"mv_ch4","N",01,0,2,"C","","mv_par04","NF. Entrada","Factura Entrada","Inflow Invoice","","","NF. Saida","Factura Salida","Outflow Invoice","","","","","","","","","","","","","","","","",""},;
		{"NFSIGW","05","Posicao Cod Barra ?",	"?Posicao Cod Barra ?",	"Posicao Cod Barra ?",	"mv_ch5","C",10,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""},;
		{"NFSIGW","06","Pos.Cod Barra Off ?","Pos.Cod Barra Off ?","Pos.Cod Barra Off ?",	"mv_ch6","C",10,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""}}
		CreateSX1(aPerg)
	EndIf
	lContinue := Pergunte("NFSIGW",.T.)
	aTransm := {}
	cNotaIni	:= Padl(AllTrim(MV_PAR01), 9, "0")
	cNotaFim	:= Padl(AllTrim(MV_PAR02), 9, "0")
	cSerie	:= MV_PAR03
	nTipDoc	:= MV_PAR04                             
	cPosCBar := Alltrim(MV_PAR05)
	cPosCBarOf := MV_PAR06
EndIf

If lContinue
	cReport += cSerie + "_" + Padl(cNotaIni, 9, "0")
	If Padl(cNotaIni, 9, "0") != Padl(cNotaFim, 9, "0")
		cReport += "_"+Padl(cNotaFim, 9, "0")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenchimento do Array de UF                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aUF,{"RO","11"})
	aadd(aUF,{"AC","12"})
	aadd(aUF,{"AM","13"})
	aadd(aUF,{"RR","14"})
	aadd(aUF,{"PA","15"})
	aadd(aUF,{"AP","16"})
	aadd(aUF,{"TO","17"})
	aadd(aUF,{"MA","21"})
	aadd(aUF,{"PI","22"})
	aadd(aUF,{"CE","23"})
	aadd(aUF,{"RN","24"})
	aadd(aUF,{"PB","25"})
	aadd(aUF,{"PE","26"})
	aadd(aUF,{"AL","27"})
	aadd(aUF,{"MG","31"})
	aadd(aUF,{"ES","32"})
	aadd(aUF,{"RJ","33"})
	aadd(aUF,{"SP","35"})
	aadd(aUF,{"PR","41"})
	aadd(aUF,{"SC","42"})
	aadd(aUF,{"RS","43"})
	aadd(aUF,{"MS","50"})
	aadd(aUF,{"MT","51"})
	aadd(aUF,{"GO","52"})
	aadd(aUF,{"DF","53"})
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})
	aadd(aUF,{"EX","99"})
	
	
	If Empty(cLocSaas)
		cLocSaas := "c:\danfe\"
	EndIf	
	If !xMakeDir(cLocSaas)
		SmHelp(2, "", "Não foi possível criar o diretório " + cLocSaas, " Verifique o local informado. ")
		lOk:= .F.
	EndIf
	If lOk
		oDanfe 	:= FWMSPrinter():New(cReport, IMP_PDF, lAdjustToLegacy, cLocal, .T., , , , , , .F., )
		oDanfe:cPathPDF := cLocal
		nOrient := OrientDanf()
		If nOrient == 1
			oDanfe:SetPortrait()
		ElseIf nOrient == 2
			oDanfe:SetLandscape()		
		EndIf 
		
		If nOrient == 1 .Or. nOrient == 2
			RptStatus({|lEnd| SmDanfeProc(@oDanfe,@lEnd,cIdEnt, .f., @cSerie,@cNotaIni,@cNotaFim,@nTipDoc,cPosCBar,cPosCBarOf,@aTransm)},"Imprimindo Danfe...")
		lOk := SmDanfeProc(@oDanfe,.T.,cIdEnt, .f., @cSerie,@cNotaIni,@cNotaFim,@nTipDoc,cPosCBar,cPosCBarOf,@aTransm)
			FClose(oDanfe:nHandle)
			If lOk			
				SmProtExec("File2Printer", {cLocal+cReport+".rel", "PDF"})
				WaitFGen(cLocal+cReport+".PDF", 60, 2)	
				CpyS2T(cLocal + cReport + ".pdf", cLocSaas)			
				If !SmIsHtml()
					ShellExecute("open", cLocSaas + cReport + ".pdf","","",SW_SHOWNORMAL)
				EndIf
				FErase( cLocal + cReport + ".pdf" )
				FClose(oDanfe:nHandle)
				FErase(oDanfe:cFileName)
				FErase(oDanfe:cFilePrint)
			Else			
				oDanfe:Cancel ( ) 
				FClose(oDanfe:nHandle)
			EndIf
		EndIf
	EndIf
	
EndIf

RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
±±³          ³ExpC2: String com o XML da NFe                              ³±±
±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmImpDetD2(oDanfe,oNfe,cCodAutSef,cModalidade,cDtHrRecCab,oNfeDPEC,cCodAutDPEC,nTipDoc, lVisualiza)

PRIVATE oFont06    := TFont():New("Courier New",09,09,,.T.,,,,.T.,.F.)
PRIVATE oFont08    := TFont():New("Times New Roman",10,10,,.F.,,,,.T.,.F.)
PRIVATE oFont08C   := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.) //Informações adicionais
PRIVATE oFont07N   := TFont():New("Courier New",09,09,,.T.,,,,.T.,.F.)
PRIVATE oFont09    := TFont():New("Courier New",11,11,,.T.,,,,.T.,.F.)  
PRIVATE oFont10    := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
PRIVATE oFont10n   := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
PRIVATE oFont11    := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
PRIVATE oFont18N   := TFont():New("Courier New",18,18,,.T.,,,,.T.,.F.)

DEFAULT lVisualiza := .F.

If lVisualiza
	aPerg := {;
	{"VDANFE","01","Posicao Cod Barra ?",	"?Posicao Cod Barra ?",	"Posicao Cod Barra ?",	"mv_ch1","C",10,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
	{"VDANFE","02","Pos.Cod Barra Off ?","Pos.Cod Barra Off ?","Pos.Cod Barra Off ?",	"mv_ch2","C",10,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""}}
	CreateSX1(aPerg)
	Pergunte("VDANFE",.T.)
	nLinUsu := Val(SubStr(MV_PAR01,1,At(";",MV_PAR01)-1))
	nColUsu := Val(SubStr(MV_PAR01,At(";",MV_PAR01)+1,Len(MV_PAR01)))
	nLinUsu2 := Val(SubStr(MV_PAR02,1,At(";",MV_PAR02)-1))
	nColUsu2 := Val(SubStr(MV_PAR02,At(";",MV_PAR02)+1,Len(MV_PAR02)))
EndIf

If lVisualiza
	Pergunte("NFSIGW",.F.)
EndIf

PrtDanfe(@oDanfe,oNfe,cCodAutSef,cModalidade,cDtHrRecCab,oNfeDPEC,cCodAutDPEC,nTipDoc,lVisualiza)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrtDanfe  ³ Autor ³Eduardo Riera          ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do formulario DANFE grafico conforme laytout no   ³±±
±±³          ³formato retrato                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrtDanfe()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                          ³±±
±±³          ³ExpO2: Objeto da NFe                                        ³±±
±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrtDanfe(oDanfe,oNFE,cCodAutSef,cModalidade,cDtHrRecCab,oNfeDPEC,cCodAutDPEC,nTipDoc,lVisualiza)

Local aTamanho   := {}
Local aSitTrib   := {}
Local aTransp    := {}
Local aDest      := {}
Local aFaturas   := {}
Local aItens     := {}
Local aISSQN     := {}
Local aTotais    := {}
Local nHPage     := 0 
Local nVPage     := 0 
Local nPosV      := 0
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAux       := 0
Local nSaveV     := 0
Local nSaveVOld  := 0
Local nX         := 0
Local nY         := 0
Local nTamanho   := 0
Local nFolha     := 1
Local nFolhas    := 0
Local nItem      := 0
Local nBaseICM   := 0
Local nValICM    := 0
Local nValIPI    := 0
Local nPICM      := 0
Local nPIPI      := 0
Local nFaturas   := 0
Local nVTotal    := 0
Local nQtd       := 0
Local nVUnit     := 0
Local cAux       := ""
Local cSitTrib   := ""
Local aMensagem  := {}
Local lPreview   := .F.
Local nLinhas	 := 0
Local nXi 		 := 1
Local lSimples   := (oNFe:_NFe:_infNFe:_Emit:_CRT:TEXT == "1")
Local nDec       := GetMV("MV_DECVUNI", .F., 5)
Local nTamDesc   := GetMV("MV_DANTADE", .F.,45) //"Determina o tamanho da descrição do produto do item da DANFE para quebra de linha da descrição"
Local nTamVTot   := 0
Local lConverte     := .T.
Local nLenItens	:= 0
Local nMsgCompl	:= 0
Local lFlag		:= .T.
Local nMensagem	:= 0
Local nTamMsg     := 0
Local nAcreTam  := 20
Local nDecrTam  := 120
Local cXJust		:= ""
Local cDhCont		:= ""
Local aPos			:= {}

Private oNF       := oNFe:_NFe
Private oEmitente  := oNF:_InfNfe:_Emit
Private oIdent     := oNF:_InfNfe:_IDE
Private oDestino   := oNF:_InfNfe:_Dest
Private oTotal     := oNF:_InfNfe:_Total
Private oTransp    := oNF:_InfNfe:_Transp
Private oDet       := oNF:_InfNfe:_Det
Private oDPEC     := oNfeDPEC
Private oFatura    := IIf(Type("oNF:_InfNfe:_Cobr")=="U",Nil,oNF:_InfNfe:_Cobr)
Private oImposto
Private nPrivate   := 0
Private nPrivate2  := 0
Private MAXMSG     := 0
Default cDtHrRecCab:= ""
Default cCodAutDPEC:= ""
Default nTipDoc    := MV_PAR04
Default lVisualiza := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao da pagina do objeto grafico                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:StartPage()
//oDanfe:SetPaperSize(DMPAPER_A4)
oDanfe:SetPaperSize(Val(GetProfString(GetPrinterSession(),"PAPERSIZE","1",.T.)))
nHPage := oDanfe:nHorzRes()
nHPage *= (300/odanfe:nLogPixelX())
nHPage -= HMARGEM
nVPage := oDanfe:nVertRes() 
nVPage *= (300/odanfe:nLogPixelY())
nVPage -= VBOX
nTipoLay := oDanfe:GetOrientation() // Identifica se é retrato ou paisagem

If	nTipoLay == 1//Retrato
	MAXITEM := 18
	MAXITEMP2 := 067
	MAXMSG	:= 5
Else//Paisagem
	MAXITEM := 7
	MAXITEMP2 := 46 //067
	MAXMSG	:= 5
EndIf

nFaturas   := IIf(oFatura<>Nil,IIf(ValType(oNF:_InfNfe:_Cobr:_Dup)=="A",Len(oNF:_InfNfe:_Cobr:_Dup),1),0)
oDet := IIf(ValType(oDet)=="O",{oDet},oDet)
If GetMv("MV_TPDANFE") == 3 .OR. nTipoLay == 2
	nTamMsg     := MENLINPAI // Se alterar o valor de nTamMSG é necessário alterar no fonte NFESEFAZ.PRW na função XmlNfeSef()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as variaveis de impressao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lSimples
	aadd(aSitTrib,"00") 
	aadd(aSitTrib,"10")
	aadd(aSitTrib,"20")
	aadd(aSitTrib,"30")
	aadd(aSitTrib,"40")
	aadd(aSitTrib,"41")
	aadd(aSitTrib,"50")
	aadd(aSitTrib,"51")
	aadd(aSitTrib,"60")
	aadd(aSitTrib,"70")
	aadd(aSitTrib,"90")
Else
	aadd(aSitTrib,"SN101") //- Tributada pelo Simples Nacional com permissão de crédito
	aadd(aSitTrib,"SN102") //- Tributada pelo Simples Nacional sem permissão de crédito
	aadd(aSitTrib,"SN103") //- Isenção do ICMS no Simples Nacional para faixa de receita bruta
	aadd(aSitTrib,"SN201") //- Tributada pelo Simples Nacional com permissão de crédito e com cobrança do ICMS por substituição tributária
	aadd(aSitTrib,"SN202") //- Tributada pelo Simples Nacional sem permissão de crédito e com cobrança do ICMS por substituição tributária
	aadd(aSitTrib,"SN203") //- Isenção do ICMS no Simples Nacional para faixa de receita bruta e com cobrança do ICMS por substituição tributária
	aadd(aSitTrib,"SN300") //- Imune
	aadd(aSitTrib,"SN400") //- Não tributada pelo Simples Nacional
	aadd(aSitTrib,"SN500") //- ICMS cobrado anteriormente por substituição tributária (substituído) ou por antecipação
	aadd(aSitTrib,"SN900") //- Outros
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Destinatario                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDest := {NoChar(oDestino:_EnderDest:_Xlgr:Text,lConverte)+", "+NoChar(oDestino:_EnderDest:_NRO:Text,lConverte)+IIF(Type("oDestino:_EnderDest:_XCPL") =="U","",+", "+NoChar(oDestino:_EnderDest:_XCPL:Text,lConverte)),;
			NoChar(oDestino:_EnderDest:_XBairro:Text,lConverte),;
			IIF(Type("oDestino:_EnderDest:_Cep")=="U","",Transform(oDestino:_EnderDest:_Cep:Text,"@r 99999-999")),;
			IIF(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",IIF(Type("oIdent:_DHSaiEnt")=="U","",oIdent:_DHSaiEnt:Text),IIF(Type("oIdent:_DSaiEnt")=="U","",oIdent:_DSaiEnt:Text)),;
			oDestino:_EnderDest:_XMun:Text,;
			IIF(Type("oDestino:_EnderDest:_fone")=="U","",oDestino:_EnderDest:_fone:Text),;
			oDestino:_EnderDest:_UF:Text,;
			IIF(Type("oDestino:_IE")=="U","",oDestino:_IE:Text),;
			IIF(oNF:_INFNFE:_VERSAO:TEXT < "3.10", IIF(Type("oIdent:_HSaiEnt:TEXT")=="U","",oIdent:_HSaiEnt:Text), IIF(Type("oIdent:_dhSaiEnt")=="U","",SubStr(oIdent:_dhSaiEnt:TEXT,12,8)))}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do Imposto                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTotais := {"","","","","","","","","","",""}
aTotais[01] := Transform(Val(oTotal:_ICMSTOT:_vBC:TEXT),"@ze 999,999,999.99")
aTotais[02] := Transform(Val(oTotal:_ICMSTOT:_vICMS:TEXT),"@ze 9,999,999.99")
aTotais[03] := Transform(Val(oTotal:_ICMSTOT:_vBCST:TEXT),"@ze 999,999,999.99")
aTotais[04] := Transform(Val(oTotal:_ICMSTOT:_vST:TEXT),"@ze 9,999,999.99")
aTotais[05] := Transform(Val(oTotal:_ICMSTOT:_vProd:TEXT),"@ze 9,999,999.99")
aTotais[06] := Transform(Val(oTotal:_ICMSTOT:_vFrete:TEXT),"@ze 9,999,999.99")
aTotais[07] := Transform(Val(oTotal:_ICMSTOT:_vSeg:TEXT),"@ze 9,999,999.99")
aTotais[08] := Transform(Val(oTotal:_ICMSTOT:_vDesc:TEXT),"@ze 9,999,999.99")
aTotais[09] := Transform(Val(oTotal:_ICMSTOT:_vOutro:TEXT),"@ze 9,999,999.99")
aTotais[10] := Transform(Val(oTotal:_ICMSTOT:_vIPI:TEXT),"@ze 9,999,999.99")
aTotais[11] := Transform(Val(oTotal:_ICMSTOT:_vNF:TEXT),"@ze 999,999,999.99")	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Faturas                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFaturas > 0
	For nX := 1 To Min(3,nFaturas)
		aadd(aFaturas,{PadR("Titulo/Parcela",20),PadR("Vencto",15),PadR("Valor",16)})
	Next nX
	For nX := Len(aFaturas)+1 To 3
		aadd(aFaturas,{PadR("",20),PadR("",15),PadR("",20)})
	Next nX
	If nFaturas > 1
		For nX := 1 To nFaturas
			aadd(aFaturas,{Transform(PadR(oFatura:_Dup[nX]:_nDup:TEXT,20),"@R 999999999/999"),ConvDate(oFatura:_Dup[nX]:_dVenc:TEXT),PadR(TransForm(Val(oFatura:_Dup[nX]:_vDup:TEXT),"@e 9999,999,999.99"),16)})
		Next nX
	Else
			aadd(aFaturas,{PadR(oFatura:_Dup:_nDup:TEXT,20),ConvDate(oFatura:_Dup:_dVenc:TEXT),PadR(TransForm(Val(oFatura:_Dup:_vDup:TEXT),"@e 9999,999,999.99"),16)})
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro transportadora                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTransp := {"","1","","","","","","","","","","","","","",""}

If Type("oTransp:_ModFrete")<>"U"
	aTransp[02] := oTransp:_ModFrete:TEXT	
EndIf

If Type("oTransp:_Transporta")<>"U"
	aTransp[01] := IIf(Type("oTransp:_Transporta:_xNome:TEXT")<>"U",NoChar(oTransp:_Transporta:_xNome:TEXT,lConverte),"")
	aTransp[03] := IIf(Type("oTransp:_Transporta:_RNTC")=="U","",oTransp:_Transporta:_RNTC:TEXT)    
	If !Type("oTransp:_Transporta:_RNTC")=="U"   
		aTransp[03] := oTransp:_Transporta:_RNTC:TEXT 
	ElseIf !Type("oTransp:_VEICTRANSP:_RNTC:TEXT")=="U"   
		aTransp[03] := oTransp:_VEICTRANSP:_RNTC:TEXT
	Else              
		aTransp[03] := ""
	
	EndIf
	aTransp[04] := IIf(Type("oTransp:_VeicTransp:_Placa:TEXT")<>"U",oTransp:_VeicTransp:_Placa:TEXT,"")
	aTransp[05] := IIf(Type("oTransp:_VeicTransp:_UF:TEXT")<>"U",oTransp:_VeicTransp:_UF:TEXT,"")
	If Type("oTransp:_Transporta:_CNPJ:TEXT")<>"U"
		aTransp[06] := Transform(oTransp:_Transporta:_CNPJ:TEXT,IIf(Len(oTransp:_Transporta:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99"))
	ElseIf Type("oTransp:_Transporta:_CPF:TEXT")<>"U"
		aTransp[06] := Transform(oTransp:_Transporta:_CPF:TEXT,IIf(Len(oTransp:_Transporta:_CPF:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99"))
	EndIf
	aTransp[07] := IIf(Type("oTransp:_Transporta:_xEnder:TEXT")<>"U",NoChar(oTransp:_Transporta:_xEnder:TEXT,lConverte),"")
	aTransp[08] := IIf(Type("oTransp:_Transporta:_xMun:TEXT")<>"U",oTransp:_Transporta:_xMun:TEXT,"")
	aTransp[09] := IIf(Type("oTransp:_Transporta:_UF:TEXT")<>"U",oTransp:_Transporta:_UF:TEXT,"")
	aTransp[10] := IIf(Type("oTransp:_Transporta:_IE:TEXT")<>"U",oTransp:_Transporta:_IE:TEXT,"")
EndIf

If Type("oTransp:_Vol")<>"U"
	aTransp[11] := IIf(Type("oTransp:_Vol:_qVol:TEXT")<>"U",oTransp:_Vol:_qVol:TEXT,"")
	aTransp[12] := IIf(Type("oTransp:_Vol:_Esp")=="U","",oTransp:_Vol:_Esp:TEXT)
	aTransp[13] := IIf(Type("oTransp:_Vol:_Marca")=="U","",NoChar(oTransp:_Vol:_Marca:TEXT,lConverte))
	aTransp[14] := IIf(Type("oTransp:_Vol:_nVol:TEXT")=="U","",oTransp:_Vol:_nVol:TEXT)
	aTransp[15] := IIf(Type("oTransp:_Vol:_PesoB:TEXT")<>"U",oTransp:_Vol:_PesoB:TEXT,"")
	aTransp[16] := IIf(Type("oTransp:_Vol:_PesoL:TEXT")<>"U",oTransp:_Vol:_PesoL:TEXT,"")
	//Adequação de peso bruto e peso líquido ao formato brasileiro de separação de decimais.
	If(!Empty(aTransp[15]))
		aTransp[15]:=Transform(Val(aTransp[15]),PesqPict("SF2","F2_PESBRUT")) 
	EndIf 
	If(!Empty(aTransp[16]))
		aTransp[16]:=Transform(Val(aTransp[16]),PesqPict("SF2","F2_PESLIQ"))  
	EndIF
EndIf

nTamVTot := 0
For nX := 1 To Len(oDet)
	nVTotal  := Val(oDet[nX]:_Prod:_vProd:TEXT)
	Transform(nVTotal,PesqPict("SD2","D2_TOTAL"))
	If nTamVTot < Len(AllTrim(Transform(nVTotal,PesqPict("SD2","D2_TOTAL"))))
		nTamVTot := Len(AllTrim(Transform(nVTotal,PesqPict("SD2","D2_TOTAL"))))
	EndIf
Next nX

//nTamDesc -= (nTamVTot/*+13*/) // Ainda estou somando 2 por causa da impressora lexmark, na hp vai sobrar espaço.

//--------------------------------------------------------------------------------------
//Verifica se o tamanho da descrição está consistente.
//Tamanho mínimo: 20
//Tamanho máximo: 40 para retrato e 60 para paisagem
//--------------------------------------------------------------------------------------
If	nTipoLay == 1//Retrato
	If(nTamDesc>40)
		nTamDesc:= 40
	EndIf
Else//Paisagem
	If(nTamDesc>60)
		nTamDesc:= 60
	EndIf
EndIf
If nTamDesc<20
	nTamDesc:= 20
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro Dados do Produto / Serviço                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(oDet)
	nPrivate := nX
	nVTotal  := Val(oDet[nX]:_Prod:_vProd:TEXT)//-Val(IIF(Type("oDet[nPrivate]:_Prod:_vDesc")=="U","",oDet[nX]:_Prod:_vDesc:TEXT))
	nQtd     := Val(oDet[nX]:_Prod:_qTrib:TEXT)
	nVUnit   := Round(Val(oDet[nX]:_Prod:_vUnCom:TEXT),nDec)
	nBaseICM := 0
	nValICM  := 0
	nValIPI  := 0
	nPICM    := 0
	nPIPI    := 0
	oImposto := oDet[nX]
	cSitTrib := ""
	If Type("oImposto:_Imposto")<>"U"
		If Type("oImposto:_Imposto:_ICMS")<>"U"
			For nY := 1 To Len(aSitTrib)
				nPrivate2 := nY
		 		If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nPrivate2])<>"U"
		 			If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nPrivate2]+":_VBC:TEXT")<>"U"
		 	
			 			nBaseICM := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VBC:TEXT"))
			 			nValICM  := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_vICMS:TEXT"))
			 			nPICM    := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_PICMS:TEXT"))
					EndIf
	 				If !lSimples
				 		cSitTrib := &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_ORIG:TEXT")
				 		cSitTrib += &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CST:TEXT")
					Else
						If Type("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VCREDICMSSN:TEXT") <> "U"
				 			nValICSN  := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_VCREDICMSSN:TEXT"))
				 			nPICsn    := Val(&("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_PCREDSN:TEXT"))
						EndIf
				 		cSitTrib := &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_ORIG:TEXT")
				 		cSitTrib += &("oImposto:_Imposto:_ICMS:_ICMS"+aSitTrib[nY]+":_CSOSN:TEXT")
			 		EndIf
		 		EndIf
			Next nY
		EndIf
		If Type("oImposto:_Imposto:_IPI")<>"U"
			If Type("oImposto:_Imposto:_IPI:_IPITrib:_vIPI:TEXT")<>"U"
				nValIPI := Val(oImposto:_Imposto:_IPI:_IPITrib:_vIPI:TEXT)
			EndIf
			If Type("oImposto:_Imposto:_IPI:_IPITrib:_pIPI:TEXT")<>"U"
				nPIPI   := Val(oImposto:_Imposto:_IPI:_IPITrib:_pIPI:TEXT)
			EndIf
			
		EndIf
	EndIf
	
	If Type("oDet["+AllTrim(Str(nX))+"]:_PROD:_MED:_NLOTE")<>"U"
		cLote := oDet[nX]:_PROD:_MED:_NLOTE:TEXT
	Else 
		cLote := ""
	EndIf
	
	If Type("oDet["+AllTrim(Str(nX))+"]:_PROD:_MED:_DVAL")<>"U"
		cDtValid := DtoC(StoD(StrTran(oDet[nX]:_PROD:_MED:_DVAL:TEXT,"-","")))
	Else
		cDtValid := ""
	EndIf

	If nTipoLay == 2 // Identifica se é retrato ou paisagem
		aadd(aItens,{oDet[nX]:_Prod:_cProd:TEXT,;
	 				 SubStr(NoChar(AllTrim(oDet[nX]:_Prod:_xProd:TEXT),lConverte),1,nTamDesc),;   
		             IIF(Type("oDet["+AllTrim(Str(nX))+"]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
					 cSitTrib,;
					 oDet[nX]:_Prod:_CFOP:TEXT,;
					 oDet[nX]:_Prod:_utrib:TEXT,;                                           
					 Transform(nQtd,PesqPict("SD2","D2_QUANT")),;
					 Transform(nVUnit,PesqPict("SD2","D2_PRCUNI")),;
					 Transform(nVTotal,PesqPict("SD2","D2_TOTAL")),;								
					 Transform(nBaseICM,PesqPict("SD2","D2_BASEICM")),;								
					 Transform(nValICM,PesqPict("SD2","D2_VALICM")),;								
					 Transform(nValIPI,PesqPict("SD2","D2_VALIPI")),;								
					 Transform(nPICM,PesqPict("SD2","D2_PICM")),;								
					 Transform(nPIPI,PesqPict("SD2","D2_IPI")),;								
					 cLote,;
					 cDtValid})   	
	Else
		aadd(aItens,{oDet[nX]:_Prod:_cProd:TEXT,;
	 				 SubStr(NoChar(AllTrim(oDet[nX]:_Prod:_xProd:TEXT),lConverte),1,nTamDesc),;
		             IIF(Type("oDet["+AllTrim(Str(nX))+"]:_Prod:_NCM")=="U","",oDet[nX]:_Prod:_NCM:TEXT),;
					 cSitTrib,;
					 oDet[nX]:_Prod:_CFOP:TEXT,;
					 oDet[nX]:_Prod:_utrib:TEXT,;                                           
					 Transform(nQtd,PesqPict("SD2","D2_QUANT")),;
					 Transform(nVUnit,PesqPict("SD2","D2_PRCUNI")),;
					 Transform(nVTotal,PesqPict("SD2","D2_TOTAL")),;								
					 Transform(nBaseICM,PesqPict("SD2","D2_BASEICM")),;								
					 Transform(nValICM,PesqPict("SD2","D2_VALICM")),;								
					 Transform(nValIPI,PesqPict("SD2","D2_VALIPI")),;								
					 Transform(nPICM,PesqPict("SD2","D2_PICM")),;								
					 Transform(nPIPI,PesqPict("SD2","D2_IPI"))})
	EndIf
	
	cAux := AllTrim(SubStr(NoChar(AllTrim(oDet[nX]:_Prod:_xProd:TEXT),lConverte),nTamDesc+1))
	
	While !Empty(cAux)
		If nTipoLay == 2 // Identifica se é retrato ou paisagem
			aadd(aItens,{"",;
						SubStr(cAux,1,nTamDesc),;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;						
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",; //Lote
						""}) //Data de Validade		
		Else
			aadd(aItens,{"",;
						SubStr(cAux,1,nTamDesc),;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						"",;
						""})
		EndIf
			
		cAux := SubStr(cAux,nTamDesc+1)
	EndDo
	
	If Type("oDet["+AllTrim(Str(nX))+"]:_Infadprod:TEXT") <> "U" 
		cAux += AllTrim(SubStr(oDet[nX]:_Infadprod:TEXT,1))
		While !Empty(cAux)
			If nTipoLay == 2 // Identifica se é retrato ou paisagem
				aadd(aItens,{"",;
							SubStr(cAux,1,nTamDesc),;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;						
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",; //Lote
							""}) //Data de Validade		
			Else
				aadd(aItens,{"",;
							SubStr(cAux,1,nTamDesc),;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							"",;
							""})
			EndIf
				
			cAux := SubStr(cAux,nTamDesc+1)
		EndDo
	EndIf

Next nX     
For nX := Len(aItens) To MAXITEM-1
	If nTipoLay == 2 // Identifica se é retrato ou paisagem
		aadd(aItens,{"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;					
					"",;
					"",;
					"",; //Lote
					""}) //Data de Validade
	Else
		aadd(aItens,{"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					"",;
					""})
	EndIf
Next nX
/*nFolhas := 1
If Len(aItens)>30
	nFolhas += Int((Len(aItens)-30)/60)
	If Mod(Len(aItens)-30,60)>0
		nFolhas++
	EndIf
EndIf*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro ISSQN                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aISSQN := {"","","",""}
If Type("oEmitente:_IM:TEXT")<>"U"
	aISSQN[1] := oEmitente:_IM:TEXT
EndIf
If Type("oTotal:_ISSQNTOT")<>"U"//Type("oTotal:_ISSQN")<>"U"
	/*aISSQN[2] := TransForm(Val(oTotal:_ISSQN:_vServ:TEXT),TM(Val(oTotal:_ISSQN:_vServ:TEXT),TamSx3("D2_TOTAL")[1],TamSx3("D2_TOTAL")[2]))
	aISSQN[3] := TransForm(Val(oTotal:_ISSQN:_vBC:TEXT),TM(Val(oTotal:_ISSQN:_vBC:TEXT),TamSx3("D2_BASEICM")[1],TamSx3("D2_BASEICM")[2]))
	aISSQN[4] := TransForm(Val(oTotal:_ISSQN:_vISS:TEXT),TM(Val(oTotal:_ISSQN:_vISS:TEXT),TamSx3("D2_VALICM")[1],TamSx3("D2_VALICM")[2]))*/
	aISSQN[2] := TransForm(Val(oTotal:_ISSQNTOT:_vServ:TEXT),PesqPict("SD2","D2_TOTAL"))
	aISSQN[3] := TransForm(Val(oTotal:_ISSQNTOT:_vBC:TEXT),PesqPict("SD2","D2_BASEICM"))
	aISSQN[4] := TransForm(Val(oTotal:_ISSQNTOT:_vISS:TEXT),PesqPict("SD2","D2_VALICM"))

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro de informacoes complementares                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("oIdent:_DHCONT:TEXT")<>"U"
	cDhCont:= oIdent:_DHCONT:TEXT
EndIf
If Type("oIdent:_XJUST:TEXT")<>"U"
	cXJust:=oIdent:_XJUST:TEXT
EndIf

aMensagem := {}
If Type("oIdent:_tpAmb:TEXT")<>"U" .And. oIdent:_tpAmb:TEXT=="2"
	cAux := "DANFE emitida no ambiente de homologação - SEM VALOR FISCAL"
	PrepInfAdi(@aMensagem, cAux, nTamMsg, nTipoLay, lConverte)
EndIf

If Type("oNF:_InfNfe:_infAdic:_infAdFisco:TEXT")<>"U"
	PrepInfAdi(@aMensagem, oNF:_InfNfe:_infAdic:_infAdFisco:TEXT, nTamMsg, nTipoLay, lConverte)
EndIf


If Type("oNF:_InfNfe:_infAdic:_infCpl:TEXT")<>"U"
	PrepInfAdi(@aMensagem, oNF:_InfNfe:_infAdic:_infCpl:TEXT, nTamMsg, nTipoLay, lConverte)
EndIf
If (Type("oIdent:_tpEmis:TEXT")<>"U" .And. !oIdent:_tpEmis:TEXT$"1,4")
	cAux := "DANFE emitida em contingência."
	If !Empty(cXJust) .and. !Empty(cDhCont) .and. oIdent:_tpEmis:TEXT$"6,7"// SVC-AN e SVC-RS Deve ser impresso o xjust e dhcont
		cAux += " Motivo da adoção da contingência: "+cXJust+ " Data e hora de início de utilização: "+cDhCont
	EndIf
	PrepInfAdi(@aMensagem, cAux, nTamMsg, nTipoLay, lConverte)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do numero de folhas                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nFolhas	  := 1
nLenItens := Len(aItens) - MAXITEM // Todos os produtos/serviços excluindo a primeira página
nMsgCompl := Len(aMensagem) - MAXMSG // Todas as mensagens complementares excluindo a primeira página
lFlag     := .T.
While lFlag
	// Caso existam produtos/serviços e mensagens complementares a serem escritas
	If nLenItens > 0 .And. nMsgCompl > 0
		nFolhas++
		nLenItens -= MAXITEMP2-MAXMSG-4
		nMsgCompl -= MAXMSG
		
	// Caso existam apenas mensagens complementares a serem escritas
	ElseIf nMsgCompl > 0
		nFolhas++
		nMsgCompl -= MAXMSG
		
	// Caso existam apenas produtos/serviços a serem escritos
	ElseIf nLenItens > 0
		nFolhas++
		nLenItens -= MAXITEMP2
	
	// Se não tiver mais nada a ser escrito fecha a contagem
	Else
		lFlag := .F.
	EndIf
EndDo    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Box - Recibo de entrega                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosV    := VBOX+VMARGEM
nPosVOld := VMARGEM
nPosHOld := HMARGEM
nPosH    := nHPage*.8
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nPosHOld+010,"Recebemos de "+NoChar(oEmitente:_xNome:Text,lConverte)+" os produtos constantes da nota fiscal indicada ao lado",oFont07N)
nPosH    += HSPACE 
	If nTipoLay == 1
		oDanfe:Box(nPosVOld,nPosH,nPosV+VBOX,nHPage)
		oDanfe:Say(nPosVOld+nAcreTam+10+Char2PixV("x",oFont06),(nHPage*.85),"Nf-e: "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N)	
	Else
		oDanfe:Box(nPosVOld,nPosH,nPosV+VBOX,nHPage-nDecrTam)
		oDanfe:Say(nPosVOld+nAcreTam+10+Char2PixV("x",oFont06),(nHPage*.85),"Nf-e: "+StrZero(Val(oIdent:_NNf:Text),9),oFont10N)	
	EndIf
nPosVOld := nPosV+VSPACE
nPosV += VBOX
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nHPage*.8)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nHPage*.2)
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nPosHOld+005,"Data de recebimento",oFont06)
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),(nHPage*.2)+005,"Identificação e assinatura do recebedor",oFont06)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("x",oFont06),(nHPage*.85),"Série: "+oIdent:_Serie:Text,oFont10N)
nPosVOld := nPosV
nPosV += VBOX/2
	If nTipolay == 1
		oDanfe:Line(nPosV,nPosHOld,nPosV,nHPage) 
	Else
		oDanfe:Line(nPosV,nPosHOld,nPosV,nHPage-nDecrTam)
	EndIf
	
nPosV := DanfeCab(oDanfe,nPosV,oNFe,oIdent,oEmitente,@nFolha,nFolhas,cCodAutSef,cDtHrRecCab,oNfeDPEC,cCodAutDPEC)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro destinatário/remetente                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"DESTINATÁRIO/REMETENTE",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.9)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Nome/Razão social",oFont06)	
	nAux += Char2Pix(Repl("X",110),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-160,nPosV,Iif(nTipoLay == 1, nPosH*.9, nPosH))//005//090
	nAux += Char2Pix(Repl("X",10),oFont06)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux-150 - Char2Pix(Repl("X",10),oFont06),"CNPJ/CPF",oFont06)	//080
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
		
	oDanfe:Box(nPosVOld,nAux-15,nPosV,nPosH)//-005
	
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux-10,"Data de emissão",oFont06)	
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,NoChar(oDestino:_XNome:TEXT,lConverte),oFont08)
	nAux += Char2Pix(Repl("X",120),oFont06)+010
	Do Case
		Case Type("oDestino:_CNPJ")=="O"
			oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-150- Char2Pix(Repl("X",10)),TransForm(oDestino:_CNPJ:TEXT,"@r 99.999.999/9999-99"),oFont08)	//80
		Case Type("oDestino:_CPF")=="O"
			oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-150- Char2Pix(Repl("X",10)),TransForm(oDestino:_CPF:TEXT,"@r 999.999.999-99"),oFont08)	//80
		OtherWise
			oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,Space(14),oFont08)				
	EndCase
		
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+020//005
	
	If oNF:_INFNFE:_VERSAO:TEXT < "3.10"
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,ConvDate(oIdent:_DEmi:TEXT),oFont08)	
	Else
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,ConvDate(oIdent:_DHEmi:TEXT),oFont08)
	EndIf	

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.9)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Endereço",oFont06)	
	nAux += Char2Pix(Repl("X",80),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-095,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux-90,"Bairro/Distrito",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux+120,nPosV,Iif(nTipoLay == 1, nPosH*.9, nPosH))
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux+125,"CEP",oFont06)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Box(nPosVOld,nAux-15,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux-10,"Data entrada/saida",oFont06)

	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aDest[1],oFont08)
	nAux += Char2Pix(Repl("X",080),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-90,aDest[2],oFont08)	
	nAux += Char2Pix(Repl("X",020),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+125,aDest[3],oFont08)
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+005


	
	If oNF:_INFNFE:_VERSAO:TEXT < "3.10"
		If Type("oIdent:_DSaiEnt:TEXT")<>"U"
			nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+020//005
			oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,ConvDate(oIdent:_DSaiEnt:TEXT),oFont08)		
		EndIf
	Else
		If Type("oIdent:_DHSaiEnt:TEXT")<>"U"
			nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+020//005
			oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,ConvDate(oIdent:_DHSaiEnt:TEXT),oFont08)		
		EndIf	
	EndIf		

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*.9)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Municipio",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Fone/Fax",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH*.9)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"UF",oFont06)	
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,Iif(nTipoLay == 1, nPosH*0.9, nPosH))
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Inscriçao estadual",oFont06)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Box(nPosVOld,nAux-15,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux-10,"Hora entrada/saída",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aDest[5],oFont08)
	nAux += Char2Pix(Repl("X",040),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aDest[6],oFont08)	
	nAux += Char2Pix(Repl("X",040),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aDest[7],oFont08)
	nAux += Char2Pix(Repl("X",010),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aDest[8],oFont08)	
	nAux := nPosH - Char2Pix(Repl("X",15),oFont06)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+20,aDest[9],oFont08)
	
	If 	nTipDoc == 2 .and. SF2->( FieldPos("F2_HRSAIDA") ) > 0// Nota de Saída e se existe o campo hora de saída.
		aAreaSF2 := SF2->( GetArea() )
		DbSelectArea("SF2")
		DbSetOrder(1)
		If 	DbSeek(xFilial("SF2")+StrZero(Val(oIdent:_NNf:Text),6)+oIdent:_Serie:Text) .and. ;
			!Empty(SF2->F2_HRSAIDA) .and. SF2->F2_HRSAIDA <> "00:00"
			nAux := nPosH - Char2Pix(Repl("X",15),oFont06)+020//005
			oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,SF2->F2_HRSAIDA + ":00" ,oFont06)		
		EndIf
		RestArea( aAreaSF2 )
	EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro fatura                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosV += VBOX*((Int((Len(aFaturas)-3)/3)/2))
nPosHOld := HMARGEM
nPosH    := Iif(ntipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"FATURA",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
nPosV    += Char2PixV("XX",oFont06)
	//oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)	
	nSaveV    := nPosV
	nSaveVOld := nPosVOld
	nAux := nPosHOld//+010
	For nX := 1 To Len(aFaturas)
		If nX <= 3
			oDanfe:Box(nPosVOld,nAux,nPosV,nPosH)
		EndIf
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06)-005,nAux+005,aFaturas[nX,1],oFont08)	
		nAux += Char2Pix(Repl("X",Len(aFaturas[1,1])),oFont06)//+010
		If nX <= 3
			oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
		EndIf
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06)-005,nAux+005,aFaturas[nX,2],oFont08)	
		nAux += Char2Pix(Repl("X",Len(aFaturas[1,2])),oFont06)//+010
		If nX <= 3
			oDanfe:Box(nPosVOld,nAux,nPosV,nPosH)
		EndIf
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06)-005,nAux+005,aFaturas[nX,3],oFont08)		                                

		nAux += Char2Pix(Repl("X",Len(aFaturas[1,3])),oFont06)-50
		If Mod(nX,3) == 0
			If nX <> Len(aFaturas)
				nPosVOld += Char2PixV("XX",oFont06)
				nPosV    += Char2PixV("XX",oFont06)
				nPosHOld := HMARGEM
				nPosH    := nHPage			
				nAux := nPosHOld//+010
			EndIf
		Else
			/*nAux += Char2Pix(Repl("X",Len(aFaturas[1,3])),oFont06)-050
			If nX < 3
				//oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)	 
				//oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)	
			EndIf*/
		EndIf
	Next nX	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do imposto                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nSaveV+VSPACE
nPosV    := nSaveV+VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"CALCULO DO IMPOSTO",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nAux+5,"Base de calculo do ICMS",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux+5,"Valor do ICMS",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Base de calculo do ICMS substituição",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Valor do ICMS substituição",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)
	oDanfe:Box(nPosVOld,nAux,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux+15,"Valor total dos produtos / serviços",oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[01],oFont08)
	nAux += Char2Pix(Repl("X",30),oFont06)+010                        
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+50,aTotais[02],oFont08)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[03],oFont08)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[04],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+50,aTotais[05],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010

nPosVOld := nPosV+VSPACE+3
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nAux+005,"Valor do Frete",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Valor do Seguro",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Desconto",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Outras despesas acessórias",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Valor do IPI",oFont06)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-30,nPosV,nPosH+5)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux-25,"Valor Total da Nota",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[06],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[07],oFont08)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[08],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[09],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTotais[10],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-45,aTotais[11],oFont08)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transportador/Volumes transportados                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"TRANSPORTADOR/VOLUMES TRANSPORTADOS",oFont06)
nPosV    += Char2PixV("XX",oFont06)+Char2PixV("XX",oFont06)/2
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nAux,"Razão Social",oFont06)	
	nAux += Char2Pix(Repl("X",65),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Frete por Conta",oFont06)	
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Codigo ANTT",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Placa do veículo",oFont06)	
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"UF",oFont06)
	nAux += Char2Pix(Repl("X",05),oFont06)+015
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"CNPJ/CPF",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[01],oFont08)
	nAux += Char2Pix(Repl("X",65),oFont06)+010
	
	If ( aTransp[02] $ "0/1" )
		oDanfe:Say(nPosVOld+10+Char2PixV("X" ,oFont06),nAux,"0-Emitente    [" + aTransp[02] + "]",oFont06)
		oDanfe:Say(nPosVOld+10+Char2PixV("XX",oFont06),nAux,"1-Destinatário",oFont06)
	ElseIf ( aTransp[02] == "2" )
		oDanfe:Say(nPosVOld+10+Char2PixV("X" ,oFont06),nAux,"[" + aTransp[02] + "]" + " - Terceiros  " ,oFont06)
		oDanfe:Say(nPosVOld+10+Char2PixV("XX",oFont06),nAux,"              ",oFont06)
	Else
		oDanfe:Say(nPosVOld+10+Char2PixV("X" ,oFont06),nAux,"[" + aTransp[02] + "]" + " - Sem Frete  " ,oFont06)
		oDanfe:Say(nPosVOld+10+Char2PixV("XX",oFont06),nAux,"              ",oFont06)
	EndIf	
			
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[03],oFont08)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[04],oFont08)
	nAux += Char2Pix(Repl("X",15),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[05],oFont08)
	nAux += Char2Pix(Repl("X",05),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[06],oFont08)

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH+Iif(nTipoLay==1,0,-5))
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+17+Char2PixV("x",oFont06),nAux,"Endereço",oFont06)	
	nAux += Char2Pix(Repl("X",60),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Municipio",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"UF",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Inscrição Estadual",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[07],oFont08)
	nAux += Char2Pix(Repl("X",60),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[08],oFont08)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[09],oFont08)
	nAux += Char2Pix(Repl("X",10),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[10],oFont08)

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nAux-002,"Quantidade",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Especie",oFont06)	
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Marca",oFont06)	
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Numeração",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Peso Bruto",oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+015
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Peso Liquido",oFont06)
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[11],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[12],oFont08)
	nAux += Char2Pix(Repl("X",25),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[13],oFont08)
	nAux += Char2Pix(Repl("X",30),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[14],oFont08)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[15],oFont08)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aTransp[16],oFont08)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do produto ou servico                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTamanho := 0
/*aadd(aTamanho,FieldDic("B1_CODPROD",SD_FSIZE,"SB1"))
aadd(aTamanho,30)
aadd(aTamanho,FieldDic("B1_NCM",SD_FSIZE,"SB1"))
aadd(aTamanho,FieldDic("B1_CODCST",SD_FSIZE,"SB1"))
aadd(aTamanho,FieldDic("D2_CLASFIS",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("B1_CODUM",SD_FSIZE,"SB1"))
aadd(aTamanho,FieldDic("D2_QUANT",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("D2_PRCUNI",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("D2_TOTAL",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("D2_BASEICM",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("D2_VALICM",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("D2_VALIPI",SD_FSIZE,"SD2"))
aadd(aTamanho,FieldDic("B1_PICM",SD_FSIZE,"SB1"))
aadd(aTamanho,FieldDic("D2_IPI",SD_FSIZE,"SD2"))*/

aadd(aTamanho,Len("Cod.Prod."))
aadd(aTamanho,Len("Descrição do Produto/Serviço"))
aadd(aTamanho,Len("NCM/SH"))
aadd(aTamanho,Len("CST"))
aadd(aTamanho,Len("CFOP"))
aadd(aTamanho,Len("UN"))
aadd(aTamanho,Len("Quantidade"))
aadd(aTamanho,Len("V.Unitário"))
aadd(aTamanho,Len("V.Total"))
aadd(aTamanho,Len("BC.ICMS"))
aadd(aTamanho,Len("V.ICMS"))
aadd(aTamanho,Len("V.IPI"))
aadd(aTamanho,Len("A.ICM"))
aadd(aTamanho,Len("A.IPI"))
If nTipoLay == 2 // Identifica se é retrato ou paisagem
	aadd(aTamanho,Len("Lote"))//Verificar se existe a tag do Lote.
	aadd(aTamanho,Len("Data Validade"))
EndIf

For nX := 1 To Min(MAXITEM,Len(aItens))
	For nY := 1 To Len(aItens[nX])	  //Acrescentado +1
		aTamanho[nY] := Max(Len(AllTrim(aItens[nX][nY])),aTamanho[nY])
	Next nY
Next nX
For nX := 1 To Len(aTamanho)
	aTamanho[nX]++
	nTamanho += aTamanho[nX]+1
Next nX
aTamanho[02] -= Int((Char2Pix(Repl("X",nTamanho))-nHPage)/Char2Pix("X"))
If aTamanho[02] <= 20
	aTamanho[02] := 20
ElseIf aTamanho[02] >= 45
	aTamanho[02] := 45	
EndIf
nPosVOld := nPosV+VSPACE
nPosV += VBOX*.75
nPosHOld := HMARGEM

aPos := {}
AADD(aPos,HMARGEM)
AADD(aPos, aPos[1] + Char2PixV("X",oFont06) + Char2Pix(Repl("X",aTamanho[01]),oFont06)+010)
AADD(aPos, aPos[2] + Char2Pix(Repl("X",aTamanho[02]),oFont06)+020)
AADD(aPos, aPos[3] + Char2Pix(Repl("X",aTamanho[03]),oFont06))
AADD(aPos, aPos[4] + Char2Pix(Repl("X",aTamanho[04]),oFont06)+010)
AADD(aPos, aPos[5] + Char2Pix(Repl("X",aTamanho[05]),oFont06)+010)
AADD(aPos, aPos[6] + Char2Pix(Repl("X",aTamanho[06]),oFont06)+010)
AADD(aPos, aPos[7] + Char2Pix(Repl("X",aTamanho[07]),oFont06)+010)
AADD(aPos, aPos[8] + Char2Pix(Repl("X",aTamanho[08]),oFont06)+009)
AADD(aPos, aPos[9] + Char2Pix(Repl("X",aTamanho[09]),oFont06)+005)
AADD(aPos, aPos[10] + Char2Pix(Repl("X",aTamanho[10]),oFont06)+010)
AADD(aPos, aPos[11] + Char2Pix(Repl("X",aTamanho[11]),oFont06)+010)
AADD(aPos, aPos[12] + Char2Pix(Repl("X",aTamanho[12]),oFont06)+010)
AADD(aPos, aPos[13] + Char2Pix(Repl("X",aTamanho[13]),oFont06)+010)
If nTipoLay == 2
	AADD(aPos, aPos[14] + Char2Pix(Repl("X",aTamanho[14]),oFont06)+010)
	AADD(aPos, aPos[15] + Char2Pix(Repl("X",aTamanho[15]),oFont06))
EndIf
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"DADOS DO PRODUTO / SERVIÇO",oFont06)
	nPosV    += Char2PixV("XX",oFont06)
	nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,aPos[1],nPosV,nPosH)
	nAux := nPosHOld+005
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Cod.Prod.",oFont06)	
	nAux += Char2Pix(Repl("X",aTamanho[01]),oFont06)+010  
	//nAux += Char2Pix(Repl("X",FieldDic("B1_CODPROD",SD_FSIZE,"SB1")),oFont06)+010	
	oDanfe:Box(nPosVOld,aPos[2]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Descrição do Produto/Serviço",oFont06)	
	nAux += Char2Pix(Repl("X",aTamanho[02]),oFont06)+025   
	//nAux += Char2Pix(Repl("X",20),oFont06)-8
	oDanfe:Box(nPosVOld,aPos[3],nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+005,"NCM/SH",oFont06)	
	nAux += Char2Pix(Repl("X",aTamanho[03]),oFont06)-003 
	//nAux += Char2Pix(Repl("X",10),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("B1_NCM",SD_FSIZE,"SB1")),oFont06)+010
	oDanfe:Box(nPosVOld,aPos[4]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+005,IIF(lSimples,"CSOSN","CST"),oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[04]),oFont06)+010 
	//nAux += Char2Pix(Repl("X",3),oFont06)+010
	//nAux += Char2Pix(Repl("X",3),oFont06)+010//FieldDic("B1_CODCST",SD_FSIZE,"SB1")
	oDanfe:Box(nPosVOld,aPos[5]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"CFOP",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[05]),oFont06)+010 
	//nAux += Char2Pix(Repl("X",5),oFont06)//+010 
	//nAux += Char2Pix(Repl("X",5),oFont06)+010//FieldDic("B1_CLFISC",SD_FSIZE,"SB1")
	oDanfe:Box(nPosVOld,aPos[6]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"UN",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[06]),oFont06)+010
	//nAux += Char2Pix(Repl("X",2),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("B1_CODUM",SD_FSIZE,"SB1")),oFont06)+010
	oDanfe:Box(nPosVOld,aPos[7]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Quantidade",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[07]),oFont06)+009  
	//nAux += Char2Pix(Repl("X",FieldDic("D2_QUANT",SD_FSIZE,"SD2")),oFont06)+010 
	oDanfe:Box(nPosVOld,aPos[8]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+005,"V.Unitário",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[08]),oFont06)+005
	//nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Box(nPosVOld,aPos[9]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+005,"V.Total",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[09]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)//+010
	oDanfe:Box(nPosVOld,aPos[10]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"BC.ICMS",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[10]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_BASEICM",SD_FSIZE,"SD2")),oFont06)//+010
	oDanfe:Box(nPosVOld,aPos[11]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"V.ICMS",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[11]),oFont06)+010  
	//nAux += Char2Pix(Repl("X",FieldDic("D2_VALICM",SD_FSIZE,"SD2")),oFont06)//+010
	oDanfe:Box(nPosVOld,aPos[12]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"V.IPI",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[12]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_VALIPI",SD_FSIZE,"SD2")),oFont06)//+010
	oDanfe:Box(nPosVOld,aPos[13]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"A.ICM",oFont06)
	//nAux += Char2Pix(Repl("X",5),oFont06)+010
	nAux += Char2Pix(Repl("X",aTamanho[13]),oFont06)+010
  	oDanfe:Box(nPosVOld,aPos[14]-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"A.IPI",oFont06)
	//nAux += Char2Pix(Repl("X",5),oFont06)+010
	nAux += Char2Pix(Repl("X",aTamanho[14]),oFont06)+010
	//oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
    
	If nTipoLay == 2 // Identifica se é retrato ou paisagem
	    oDanfe:Box(nPosVOld,aPos[15]-005,nPosV,nPosH)
	    oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Lote",oFont06)
	    nAux += Char2Pix(Repl("X",aTamanho[15]),oFont06)+010
	
	    oDanfe:Box(nPosVOld,aPos[16],nPosV,nPosH)
	    oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Data Validade",oFont06)
	    nAux += Char2Pix(Repl("X",aTamanho[16]),oFont06)+010
	EndIf

nPosVOld := nPosV
nPosV += VBOX*0.5*(MAXITEM+1)+10
nSaveVOld := nPosVOld
nSaveV    := nPosV

For nX := 1 To MIN(MAXITEM,Len(aItens))
	nPosHOld := HMARGEM
	nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
			
	If nX == 1
		//Cod. Prod.
		oDanfe:Box(nSaveVOld,nPosHOld,nSaveV,nPosH)
	EndIf
	nAux := nPosHOld+Char2PixV("X",oFont06)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aItens[nX][01],oFont08)
	nAux += Char2Pix(Repl("X",aTamanho[01]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("B1_CODPROD",SD_FSIZE,"SB1")),oFont06)+010
	If nX == 1
		//Descrição do Produto/Serviço
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	aItens[nX][02]:= aItens[nX][02]
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,NoChar(AllTrim(aItens[nX][02]),lConverte),oFont08)
	nAux += Char2Pix(Repl("X",aTamanho[02]),oFont06)+020
	//nAux += Char2Pix(Repl("X",20),oFont06)-8
	If nX == 1
		//NCM
		oDanfe:Box(nSaveVOld,nAux,nSaveV,nPosH)
		//oDanfe:Box(nSaveVOld,600,nSaveV,nPosH)
	EndIf
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux+005,aItens[nX][03],oFont08)
	nAux += Char2Pix(Repl("X",aTamanho[03]),oFont06)
	//nAux += Char2Pix(Repl("X",FieldDic("B1_NCM",SD_FSIZE,"SB1")),oFont06)+010
	If nX == 1
		//CST
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aItens[nX][04],oFont08)
	nAux += Char2Pix(Repl("X",aTamanho[04]),oFont06)+010
	//nAux += Char2Pix(Repl("X",3),oFont06)+010//FieldDic("B1_CODCST",SD_FSIZE,"SB1")
	If nX == 1
		//CFOP
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aItens[nX][05],oFont08)
	nAux += Char2Pix(Repl("X",aTamanho[05]),oFont06)+010
	//nAux += Char2Pix(Repl("X",5),oFont06)+010//FieldDic("B1_CLFISC",SD_FSIZE,"SB1")
	If nX == 1
		//UN
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aItens[nX][06],oFont08)
	nAux += Char2Pix(Repl("X",aTamanho[06]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("B1_CODUM",SD_FSIZE,"SB1")),oFont06)+010
	If nX == 1
		//Quantidade
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	// Quantidade	
	nAux += Char2Pix(Repl("X",aTamanho[07]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_QUANT",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-160,aItens[nX][07],oFont08,,,,ALIGN_RIGHT)	//-005-Char2Pix(aItens[nX][07])
	If nX == 1
		//V. Unitário
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[08]),oFont06)+009	
	//nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-165,aItens[nX][08],oFont08,,,,ALIGN_RIGHT)//-Char2Pix(aItens[nX][08])  ****V.Unitário
	If nX == 1
		//V. Total
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[09]),oFont06)+005	
	//nAux += Char2Pix(Repl("X",FieldDic("D2_TOTAL",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-165,aItens[nX][09],oFont08,,,,ALIGN_RIGHT)//-Char2Pix(aItens[nX][09]) ***V.Total***
	If nX == 1
		//BC. ICMS
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[10]),oFont06)+010	
	//nAux += Char2Pix(Repl("X",FieldDic("D2_BASEICM",SD_FSIZE,"SD2")),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-165,aItens[nX][10],oFont08,,,,ALIGN_RIGHT)//-005-Char2Pix(aItens[nX][10])//130 ***BC.ICMS***
	If nX == 1
		//V. ICMS
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[11]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_VALICM",SD_FSIZE,"SD2")),oFont06)//+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-160,aItens[nX][11],oFont08,,,,ALIGN_RIGHT)//-005-Char2Pix(aItens[nX][11])
	If nX == 1
		//V. IPI
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	
	nAux += Char2Pix(Repl("X",aTamanho[12]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_VALIPI",SD_FSIZE,"SD2")),oFont06)//+010	
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-160,aItens[nX][12],oFont08,,,,ALIGN_RIGHT)//-005-Char2Pix(aItens[nX][12])130
	If nX == 1
		//A. ICMS
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf	
	nAux += Char2Pix(Repl("X",aTamanho[13]),oFont06)+010
	//nAux += Char2Pix(Repl("X",FieldDic("D2_PICM",SD_FSIZE,"SD2")),oFont06)//+010	
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-70,aItens[nX][13],oFont08,,,,ALIGN_RIGHT)//-005-Char2Pix(aItens[nX][13])
	If nX == 1
		//A. IPI
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[14]),oFont06)+010                     
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-70,aItens[nX][14],oFont08,,,,ALIGN_RIGHT)//-005-Char2Pix(aItens[nX][14])
	
	If nTipoLay == 2 // Identifica se é retrato ou paisagem
		If nX == 1
			oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
		EndIf
		//Lote
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aItens[nX][15],oFont08,,,,ALIGN_LEFT)
		nAux += Char2Pix(Repl("X",aTamanho[15]),oFont06)
		
		If nX == 1
			oDanfe:Box(nSaveVOld,nAux,nSaveV,nPosH)
		EndIf
		//Data Validade
		nAux += Char2Pix(Repl("X",aTamanho[16]),oFont06)+010
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux-220,aItens[nX][16],oFont08)
	EndIf
	
	nPosVOld += (VBOX*0.5)+2
Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calculo do ISSQN                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+(VSPACE/2)
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"CáLCULO DO ISSQN",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06)+005,nAux,"Inscrição Municipal",oFont06)	
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06)+005,nAux,"Valor Total dos Serviços",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06)+005,nAux,"Base de Cálculo do ISSQN",oFont06)	
	nAux += Char2Pix(Repl("X",20),oFont06)+005
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06)+005,nAux,"Valor do ISSQN",oFont06)	
	
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aISSQN[1],oFont08)
	nAux += Char2Pix(Repl("X",40),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aISSQN[2],oFont08)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aISSQN[3],oFont08)
	nAux += Char2Pix(Repl("X",20),oFont06)+010                      
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,aISSQN[4],oFont08)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados Adicionais                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+(VSPACE/2)
nPosV += VBOX*4
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+nAcreTam,nPosHold,"DADOS ADICIONAIS",oFont06)
nPosV    += Char2PixV("XX",oFont06)
nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,Iif(nTipoLay == 1, nVPage-130, nVPage+80),nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Informações complementares",oFont06)
	nAux := (nHPage/2)+100
	oDanfe:Box(nPosVOld,nAux,Iif(nTipoLay == 1, nVPage-130, nVPage+80),nPosH)
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"Reservado ao fisco",oFont06)	
	nAux := nPosHOld+010
	nPosV    += Char2PixV("XX",oFont06)
	nPosVOld += Char2PixV("XX",oFont06)	
	If nTipoLay == 2
		For nX := 1 To Min(Len(aMensagem),MAXMSG+(5-Ceiling(Len(aFaturas)/3)))//Len(aMensagem)		
			nPosVOld += Char2PixV("XX",oFont06)
			oDanfe:Say(nPosVOld+12,nAux,aMensagem[nX],oFont08C)
		Next nX
	Else
		For nX := 1 To Min(Len(aMensagem),MAXMSG+(10-Ceiling(Len(aFaturas)/3)))//Len(aMensagem)		
			nPosVOld += Char2PixV("XX",oFont06)
			oDanfe:Say(nPosVOld+nAcreTam,nAux,aMensagem[nX],oFont08C)
		Next nX
	EndIf
	
	nMensagem:= nX 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao da pagina do objeto grafico                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:EndPage()
nItem := MAXITEM+1
While nItem <= Len(aItens) .Or. nMensagem<=Len(aMensagem)
	DanfeCpl(oDanfe,aItens,@nItem,oNFe,oIdent,oEmitente,@nFolha,nFolhas,aTamanho,cDtHrRecCab,cCodAutSef,aMensagem,@nMensagem,oNfeDPEC,cCodAutDPEC)
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza a Impressão                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If lPreview
	oDanfe:Preview()
EndIf
Return(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Cabecalho do documento                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function DanfeCab(oDanfe,nPosV,oNFe,oIdent,oEmitente,nFolha,nFolhas,cCodAutSef,cDtHrRecCab,oNfeDPEC,cCodAutDPEC)

Local cStartPath := GetSrvProfString("Startpath","")
Local cLogo      := cStartPath + GetLogoFst()
Local cUF        := ""
Local cDataEmi   := ""
Local cTPEmis    := ""
Local cValIcm    := ""
Local cICMSp     := ""
Local cICMSs     := ""
Local cChaveCont := ""
Local nHPage     := 0
Local nVPage     := 0 
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAux       := 0
Local nColCB	 := 6
Local nLinCB	 := 1.3
Local nColCB2	 := 6
Local nLinCB2	 := 1.3
Local lConverte  := .T.
Local nAcreTam   := 20
Local nDecrTam   := 120

Private oNF        := oNFe:_NFe 

nHPage := oDanfe:nHorzRes()
nHPage *= (300/odanfe:nLogPixelX())
nHPage -= HMARGEM
nVPage := oDanfe:nVertRes() 
nVPage *= (300/odanfe:nLogPixelY())
nVPage -= VBOX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 1                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+(VBOX/1) //nPosVOld := nPosV+(VBOX/2)
nPosV    := nPosV + 380
nPosHOld := HMARGEM
nPosH    := 910
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,Iif(nTipoLay == 1, nPosH-60, nPosH))
	oDanfe:SayBitmap(nPosVOld+5,nPosHOld+5,cLogo,400,090)
	
	oDanfe:Say(nPosVOld+90+Char2PixV("X",oFont10N)+20,nPosHOld+010,NoChar(oEmitente:_xNome:Text,lConverte),oFont07N)//oFont10N
	oDanfe:Say(nPosVOld+90+Char2PixV("X",oFont10N)+60,nPosHOld+010,NoChar(oEmitente:_EnderEmit:_xLgr:Text,lConverte)+", "+oEmitente:_EnderEmit:_Nro:Text + IIF(Type("oEmitente:_EnderEmit:_xCpl")=="U","", ", "+oEmitente:_EnderEmit:_xCpl:Text),oFont07N)
	oDanfe:Say(nPosVOld+90+Char2PixV("X",oFont10N)+100,nPosHOld+010,NoChar(oEmitente:_EnderEmit:_xBairro:Text,lConverte)+" CEP:"+TransForm(IIF(Type("oEmitente:_EnderEmit:_Cep")=="U","",oEmitente:_EnderEmit:_Cep:Text),"@r 99999-999"),oFont07N)
	oDanfe:Say(nPosVOld+90+Char2PixV("X",oFont10N)+140,nPosHOld+010,oEmitente:_EnderEmit:_xMun:Text+"/"+oEmitente:_EnderEmit:_UF:Text,oFont07N)	
	oDanfe:Say(nPosVOld+90+Char2PixV("X",oFont10N)+180,nPosHOld+010,"Fone: "+IIf(Type("oEmitente:_EnderEmit:_Fone")=="U","",PhoneMask(oEmitente:_EnderEmit:_Fone:Text)),oFont07N)//XxXXX
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 2                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosHOld := nPosH+HSPACE
nPosH    := Iif(nTipoLay == 1, nPosHOld + 360, nPosHOld + 360)
nPosHOld += Iif(nTipoLay == 1, Int(((360-Char2Pix("DANFE")))/3)-140, Int(((360-Char2Pix("DANFE")))/3))
nAux := nPosVOld
oDanfe:Say(nAux+40,nPosHOld,"DANFE",oFont18N)
nAux += Char2PixV("XXX",oFont18N)
oDanfe:Say(nAux,nPosHOld,"Documento Auxiliar da",oFont07N)
nAux += Char2PixV("XX",oFont06)
oDanfe:Say(nAux,nPosHOld,"Nota Fiscal Eletrônica",oFont07N)
nAux += Char2PixV("XXX",oFont06)
oDanfe:Say(nAux+40,nPosHOld,IIf(oIdent:_TpNf:Text=="1","SAÍDA","ENTRADA"),oFont18N)
nAux += Char2PixV("XXX",oFont18N)//XXXX
oDanfe:Say(nAux,nPosHOld,"N. "+StrZero(Val(oIdent:_NNf:Text),9),oFont07N)//50
nAux += Char2PixV("XX",oFont06)
oDanfe:Say(nAux,nPosHOld,"Série "+oIdent:_Serie:Text,oFont07N)//030
//nAux += Char2PixV("XX",oFont06)
oDanfe:Say(nAux,nPosHOld+130,"Folha "+StrZero(nFolha,2)+"/"+StrZero(nFolhas,2),oFont07N)//50
nAux += Char2PixV("XX",oFont06)
nPosHOld := Iif(nTipoLay ==1 , nPosH+HSPACE-100, nPosH+HSPACE+100)
nPosH    := Iif(nTipoLay ==1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)  //Leonardo Voltar

// Box fixo da chave de acesso conforme - Manual de Orientação do Contribuinte Padrões Técnicos de Comunicação.Página 106.
	oDanfe:Box(nPosVOld+135,nPosHOld,nPosV-120,nPosH)


oDanfe:Say(nPosVOld+80+15+Char2PixV("X",oFont10N)+50,nPosHOld+10,"Chave de acesso da NF-e",oFont06)//"Chave de acesso da NF-e - Consulta no site http://www.nfe.fazenda.gov.br"
oDanfe:Say(nPosVOld+80+nAcreTam+Char2PixV("X",oFont10N)+70.5,nPosHOld+10,TransForm(SubStr(oNF:_InfNfe:_ID:Text,4),"@r 99.9999.99.999.999/9999-99-99-999-999.999.999-999.999.999-9"),oFont08)		

If !Empty(cCodAutDPEC) .And. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"4"
	cUF      := aUF[aScan(aUF,{|x| x[1] == oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_UF:Text})][02]
	cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
	cTPEmis  := "4"
	cValIcm  := StrZero(Val(StrTran(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VNF:TEXT,".","")),14)
	cICMSp   := iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VICMS:TEXT)>0,"1","2")
	cICMSs   :=iif(Val(oDPEC:_ENVDPEC:_INFDPEC:_RESNFE:_VST:TEXT)>0,"1","2")
ElseIf (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25"
	cUF      := aUF[aScan(aUF,{|x| x[1] == oNFe:_NFE:_INFNFE:_DEST:_ENDERDEST:_UF:Text})][02]
	cDataEmi := Iif(oNF:_INFNFE:_VERSAO:TEXT >= "3.10",Substr(oNFe:_NFE:_INFNFE:_IDE:_DHEMI:Text,9,2),Substr(oNFe:_NFE:_INFNFE:_IDE:_DEMI:Text,9,2))
	cTPEmis  := oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT
	cValIcm  := StrZero(Val(StrTran(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VNF:TEXT,".","")),14)
	cICMSp   := iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VICMS:TEXT)>0,"1","2")
	cICMSs   :=iif(Val(oNFe:_NFE:_INFNFE:_TOTAL:_ICMSTOT:_VST:TEXT)>0,"1","2")
EndIf

If !Empty(cUF) .And. !Empty(cDataEmi) .And. !Empty(cTPEmis) .And. !Empty(cValIcm) .And. !Empty(cICMSp) .And. !Empty(cICMSs)
	If Type("oNF:_InfNfe:_DEST:_CNPJ:Text")<>"U"
		cCNPJCPF := oNF:_InfNfe:_DEST:_CNPJ:Text
		If cUf == "99"
			cCNPJCPF := STRZERO(val(cCNPJCPF),14)
		EndIf
	ElseIf Type("oNF:_INFNFE:_DEST:_CPF:Text")<>"U"
		cCNPJCPF := oNF:_INFNFE:_DEST:_CPF:Text
		cCNPJCPF := STRZERO(val(cCNPJCPF),14)
	Else
		cCNPJCPF := ""
	EndIf
	cChaveCont += cUF+cTPEmis+cCNPJCPF+cValIcm+cICMSp+cICMSs+cDataEmi
	cChaveCont := cChaveCont+Modulo11(cChaveCont)
EndIf

If !Empty(cCodAutDPEC) .Or. Empty(cChaveCont)
	oDanfe:Say(nPosVOld+80+nAcreTam+Char2PixV("X",oFont10N)+130,nPosHOld+10,"Consulta de autenticidade no portal nacional da NF-e",oFont08)
	oDanfe:Say(nPosVOld+80+nAcreTam+Char2PixV("X",oFont10N)+155,nPosHOld+10,"www.nfe.fazenda.gov.br/portal ou no site da SEFAZ Autorizada",oFont08)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo de barra                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFolha == 1       
	If nTipoLay == 1
		nColCB := (6 + nColUsu) * 2.08
		nLinCB := (0.8 + nLinUsu) * 2.75
		nColCB2 := (6 + nColUsu2) * 2.08
		nLinCB2 := (1.6 + nLinUsu2) * 2.75
	Else
		nColCB := (6 + nColUsu) * 3.27
		nLinCB := (0.8 + nLinUsu) * 2.42
		nColCB2 := (6 + nColUsu2) * 3.27
		nLinCB2 := (1.6 + nLinUsu2) * 2.42
	EndIf
	oDanfe:FWMSBar("CODE128", nLinCB, nColCB, SubStr(oNF:_InfNfe:_ID:Text,4), oDanfe, /*lCheck*/, /*Color*/, /*lHorz*/, .0250, .800, /*lBanner*/ , /*cFont*/, "C", .F.)//9.5
	If !Empty(cChaveCont) .And. Empty(cCodAutDPEC)
		oDanfe:FWMSBar("CODE128",nLinCB2+0.8,nColCB2+0.2,cChaveCont,oDanfe,/*lCheck*/,/*Color*/,/*lHorz*/,.02000,.7200,/*lBanner*/,/*cFont*/,"C",.F.)//9.5
	EndIf
Else
	If nTipoLay == 1
		nColCB := (6 + nColUsu) * 2.08
		nLinCB := (0.8 + nLinUsu) * 0.7
		nColCB2 := (6 + nColUsu2) * 2.08
		nLinCB2 := (1.6 + nLinUsu2) * 0.7
	Else
		nColCB := (6 + nColUsu) * 3.27
		nLinCB := (0.8 + nLinUsu) * 0.56
		nColCB2 := (6 + nColUsu2) * 3.27
		nLinCB2 := (1.6 + nLinUsu2) * 0.56
	EndIf
	oDanfe:FWMSBar("CODE128", nLinCB, nColCB, SubStr(oNF:_InfNfe:_ID:Text,4), oDanfe, /*lCheck*/, /*Color*/, /*lHorz*/, .0250, .800, /*lBanner*/, /*cFont*/, "C", .F.)//16/0.9,12
	If !Empty(cChaveCont) .And. Empty(cCodAutDPEC)
		oDanfe:FWMSBar("CODE128",nLinCB2+0.8,nColCB2,cChaveCont,oDanfe,/*lCheck*/,/*Color*/,/*lHorz*/,.02700,.7200,/*lBanner*/,/*cFont*/,"C",.F.)//9.5
	EndIf
EndIf    


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quadro 4                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := nHPage
	If nTipoLay == 1 // Identifica se é retrato ou paisagem
    	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH+002)
 	Else
		oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH*0.48*2+3)
	EndIf
	nAux := nPosHOld+010

	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nAux,"Nat.da operação",oFont06)	
	oDanfe:Say(nPosVOld+nAcreTam+( Char2PixV("x",oFont06)*4),nAux,oIdent:_NATOP:TEXT,oFont08)

nPosVOld := nPosV+VSPACE
nPosV += VBOX
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+10+Char2PixV("x",oFont06),nAux,"Inscricao estadual",oFont06)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"Insc.Estadual do Subst.Trib.",oFont06)
	nAux += Char2Pix(Repl("X",35),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH+Iif(nTipoLay == 1,0,-5))
	oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"CNPJ",oFont06)	
	nAux += Char2Pix(Repl("X",020),oFont06)+Iif(nTipoLay == 1,10,5)
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH+Iif(nTipoLay == 1,5,0))

	If(!Empty(cCodAutDPEC))
		oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"NÚMERO DE REGISTRO DPEC",oFont06)
	Endif
	If(((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"2") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1")
		oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont06)
	EndIf
	
	If((oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"25")
		oDanfe:Say(nPosVOld+10+Char2PixV("X",oFont06),nAux,"DADOS DA NF-E",oFont06)
	Endif
	//oDanfe:Say(nPosVOld+Char2PixV("X",oFont06),nAux," PROTOCOLO DE AUTORIZAÇÃO DE USO",oFont06)
	oDanfe:Say(nPosVOld+nAcreTam+( Char2PixV("x",oFont08)*4),nAux,IIF(!Empty(cCodAutDPEC),cCodAutDPEC+" "+AllTrim(ConvDate(IIF(oNF:_INFNFE:_VERSAO:TEXT < "3.10", oNF:_InfNfe:_IDE:_DEMI:Text, oNF:_InfNfe:_IDE:_DHEMI:Text )))+" "+AllTrim(cDtHrRecCab),IIF(!Empty(cCodAutSef) .And. ((Val(oNF:_INFNFE:_IDE:_SERIE:TEXT) >= 900).And.(oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"23") .Or. (oNFe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT)$"1",cCodAutSef+" "+AllTrim(ConvDate(IIF(oNF:_INFNFE:_VERSAO:TEXT < "3.10", oNF:_InfNfe:_IDE:_DEMI:Text, oNF:_InfNfe:_IDE:_DHEMI:Text )))+" "+AllTrim(cDtHrRecCab),TransForm(cChaveCont,"@r 9999 9999 9999 9999 9999 9999 9999 9999 9999"))),oFont08)
	nAux := nPosHOld+010
	nPosVOld+=Char2PixV("X",oFont06)*3.5
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,oEmitente:_IE:TEXT,oFont08)
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	If Type("oEmitente:_IEST:TEXT")<>"U"
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,oEmitente:_IEST:TEXT,oFont06)
	Else
		oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,"",oFont06)
	EndIf
	nAux += Char2Pix(Repl("X",35),oFont06)+010
	oDanfe:Say(nPosVOld+nAcreTam+Char2PixV("X",oFont06),nAux,TransForm(oEmitente:_CNPJ:TEXT,IIf(Len(oEmitente:_CNPJ:TEXT)<>14,"@r 999.999.999-99","@r 99.999.999/9999-99")),oFont08)	
	nAux += Char2Pix(Repl("X",20),oFont06)+010
	
nFolha++	
	
Return(nPosV)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Complemento da NFe                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Static Function DanfeCpl(oDanfe,aItens,nItem,oNFe,oIdent,oEmitente,nFolha,nFolhas,aTamanho,cDtHrRecCab,cCodAutSef,aMensagem,nMensagem,oNfeDPEC,cCodAutDPEC)

Local nX := 0
Local nHPage     := 0 
Local nVPage     := 0 
Local nPosV      := 0
Local nPosVOld   := 0
Local nPosH      := 0
Local nPosHOld   := 0
Local nAux       := 0
Local nSaveV     := 0
Local nSaveVOld  := 0
Local nLenMensagens := Len(aMensagem) //Número de linhas da mensagem complementar
Local nMensagemOld  := nMensagem      //Qual linha foi a ultima impressa na pag. anterior
Local lMensagens    := .F.            //Faltam linhas da msg. a serem impressas?
Local lItem		:= .F.				   //Faltam itens a serem impressos?
Local nMaxItem	:= 0				   //N° maximo de itens nesta página
Local nDecrTam  := 120


If (nLenMensagens - (nMensagemOld - 1)) > 0
	lMensagens := .T.
EndIf

If (Len(aItens) - (nItem - 1)) > 0
	lItem := .T.
EndIf

//Caso precise imprimir dados adicionais, imprime menos itens
//da segunda página em diante.
nMaxItem:= Iif(lMensagens,MAXITEMP2-MAXMSG-6,MAXITEMP2)


oDanfe:StartPage()
nPosV := DanfeCab(oDanfe,nPosV,oNFe,oIdent,oEmitente,@nFolha,nFolhas,cCodAutSef,cDtHrRecCab,oNfeDPEC,cCodAutDPEC)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do produto ou servico                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHPage := oDanfe:nHorzRes()
nHPage *= (300/odanfe:nLogPixelX())
nHPage -= HMARGEM
nVPage := oDanfe:nVertRes() 
nVPage *= (300/odanfe:nLogPixelY())
nVPage -= VBOX


nPosVOld := nPosV+VSPACE
nPosV    += VBOX*.75
nPosHOld := HMARGEM
nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+20,nPosHold,"DADOS DO PRODUTO / SERVIÇO",oFont06)
	nPosV    += Char2PixV("XX",oFont06)
	nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,nPosV,nPosH)
	nAux := nPosHOld+005
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Cod.Prod.",oFont06)	
	nAux += Char2Pix(Repl("X",aTamanho[01]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Descrição do Produto/Serviço",oFont06)
	//nAux += Char2Pix(Repl("X",30),oFont06)+010
	nAux += Char2Pix(Repl("X",aTamanho[02]),oFont06)+020
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"NCM/SH",oFont06)	
	nAux += Char2Pix(Repl("X",aTamanho[03]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"CST",oFont06)	
	nAux += Char2Pix(Repl("X",aTamanho[04]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"CFOP",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[05]),oFont06)+010
	//nAux += Char2Pix(Repl("X",05),oFont06)//+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"UN",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[06]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Quantidade",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[07]),oFont06)+009
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"V.Unitário",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[08]),oFont06)+005
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"V.Total",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[09]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"BC.ICMS",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[10]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"V.ICMS",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[11]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"V.IPI",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[12]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"A.ICM",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[13]),oFont06)+010
	oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"A.IPI",oFont06)
	nAux += Char2Pix(Repl("X",aTamanho[14]),oFont06)+010

	If nTipoLay == 2 // Identifica se é retrato ou paisagem
		oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Lote",oFont06)
		nAux += Char2Pix(Repl("X",aTamanho[15]),oFont06)+010
	
		oDanfe:Box(nPosVOld,nAux-005,nPosV,nPosH)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Data Validade",oFont06)
	    nAux += Char2Pix(Repl("X",aTamanho[16]),oFont06)+010
	EndIf
		
nPosVOld  := nPosV+2
nPosV     += VBOX*0.5*nMaxItem+100
nSaveVOld := nPosVOld
nSaveV    := Iif(nTipoLay == 1, nVPage-100, nVPage+80)

//Redução do espaço ocupado pelo Box caso imprima quadro de info. complementares.
nSaveV	   -= Iif(lMensagens,VBOX*0.5*(MAXMSG+4),0)
nX := 0
While nX < nMaxItem 
	nX++
	nPosHOld := HMARGEM
	nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	If nX == 1
		oDanfe:Box(nSaveVOld,nPosHOld,nSaveV,nPosH)
	EndIf
	
	nAux := nPosHOld+Char2PixV("X",oFont06)
	If(lItem) //não imprime se não houver itens remanescentes(somente dados adicionais)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,aItens[nItem][01],oFont08)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[01]),oFont06)+010
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf      
	If(lItem)                 	
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,AllTrim(aItens[nItem][02]),oFont08)
	EndIf
	//nAux += Char2Pix(Repl("X",30),oFont06)+010                                         
	nAux += Char2Pix(Repl("X",aTamanho[02]),oFont06)+020
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,aItens[nItem][03],oFont08)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[03]),oFont06)+010
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,aItens[nItem][04],oFont08)
	EndIf
	//nAux += Char2Pix(Repl("X",05),oFont06)+010
	nAux += Char2Pix(Repl("X",aTamanho[04]),oFont06)+010
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,aItens[nItem][05],oFont08)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[05]),oFont06)+010
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,aItens[nItem][06],oFont08)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[06]),oFont06)+010
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	// Quantidade
	nAux += Char2Pix(Repl("X",aTamanho[07]),oFont06)+010	
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-165,aItens[nItem][07],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[08]),oFont06)+009	
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-165,aItens[nItem][08],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[09]),oFont06)+005	
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-165,aItens[nItem][09],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[10]),oFont06)+010
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-165,aItens[nItem][10],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[11]),oFont06)+010	
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-165,aItens[nItem][11],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[12]),oFont06)+010	
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-165,aItens[nItem][12],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[13]),oFont06)+010	
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-80,aItens[nItem][13],oFont08,,,,ALIGN_RIGHT)
	EndIf
	If nX == 1
		oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
	EndIf
	nAux += Char2Pix(Repl("X",aTamanho[14]),oFont06)+010
	If(lItem)
		oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-80,aItens[nItem][14],oFont08,,,,ALIGN_RIGHT)
	EndIf
	
	If nTipoLay == 2 // Identifica se é retrato ou paisagem
		If nX == 1
			oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
		EndIf
		//Lote
		If(lItem)
			oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,aItens[nItem][15],oFont08,,,,ALIGN_LEFT)
			nAux += Char2Pix(Repl("X",aTamanho[15]),oFont06)
		EndIf
		If nX == 1
			oDanfe:Box(nSaveVOld,nAux-005,nSaveV,nPosH)
		EndIf
		//Data Validade
		nAux += Char2Pix(Repl("X",aTamanho[16]),oFont06)+010
		If(lItem)
			oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux-220,aItens[nItem][16],oFont08)
		EndIf
	EndIf
		
	nPosVOld += (VBOX*0.5)+2	
	nItem++
	If nItem > Len(aItens)
		Exit
	EndIf
EndDo
If(lMensagens)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados Adicionais                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosVOld := nSaveV+(VSPACE/2)
	nPosV += VBOX*4
	nPosHOld := HMARGEM
	nPosH    := Iif(nTipoLay == 1, nHPage, nHPage-nDecrTam)
	oDanfe:Say(nPosVOld+20,nPosHold,"DADOS ADICIONAIS",oFont06)
	nPosV    += Char2PixV("XX",oFont06)
	nPosVOld += Char2PixV("XX",oFont06)
	oDanfe:Box(nPosVOld,nPosHOld,Iif(nTipoLay == 1, nVPage-130, nVPage+80),nPosH)
	nAux := nPosHOld+010
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Informações complementares",oFont06)
	nAux := (nHPage/2)+100
	oDanfe:Box(nPosVOld,nAux,Iif(nTipoLay == 1, nVPage-130, nVPage+80),nPosH)
	oDanfe:Say(nPosVOld+20+Char2PixV("X",oFont06),nAux,"Reservado ao fisco",oFont06)	
	nAux := nPosHOld+010
	nPosV    += Char2PixV("XX",oFont06)
	nPosVOld += Char2PixV("XX",oFont06)	
	For nX := nMensagem To Min(Len(aMensagem),nMensagem+MAXMSG-1)//Len(aMensagem)		
		nPosVOld += Char2PixV("XX",oFont06)
		oDanfe:Say(nPosVOld+20,nAux,aMensagem[nX],oFont08C)
	Next nX
	nMensagem:= nX  //Linha de informação complementar que esta página parou.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao da pagina do objeto grafico                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDanfe:EndPage()
Return(.T.)

Static Function Char2Pix(cTexto,oFont)

Return(GetTextWidht(0,cTexto,oFont)*2)

Static Function Char2PixV(cChar,oFont)

Return(GetTextWidht(0,cChar,oFont)*Len(cChar))

//-----------------------------------------------------------------------
/*/{Protheus.doc} GetXML
Retorna array com informações da(s) nota(s) no TSS

@author Raphael Augustos
@since 27/02/2013
@version 1.0 

@return aRetorno  Array com dados da(s) nota(s).
/*/
//-----------------------------------------------------------------------

Static Function GetXML(cIdEnt,aIdNFe,cModalidade)  

Local aRetorno		:= {}
Local aDados		:= {}

Local cURL			:= PadR(GetMv("MV_SPEDURL"),250)
Local cModel		:= "55"

Local nZ			:= 0
Local nCount		:= 0

Local oWS


If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/sped",250)
EndIf

If Empty(cModalidade)
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nModalidade:= 0
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	oWS:cModelo    := cModel 
	If oWS:CFGModalidade()
		cModalidade    := SubStr(oWS:cCfgModalidadeResult,1,1)
	Else
		cModalidade    := ""
	EndIf  
	
EndIf  
         
oWs := nil

For nZ := 1 To len(aIdNfe) 

    nCount++

	aDados := executeRetorna( aIdNfe[nZ], cIdEnt )
	
	if ( nCount == 10 )
		delClassIntF()
		nCount := 0
	endif
	
	aAdd(aRetorno,aDados)
	
Next nZ

Return(aRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ConvDate  ºAutor  ³Marcelo Alexandre   º Data ³  14/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte data no formato dd/mm/aaaa                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³DANFEII                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ConvDate(cData)

Local dData
cData  := StrTran(cData,"-","")
dData  := Stod(cData)
Return PadR(StrZero(Day(dData),2)+ "/" + StrZero(Month(dData),2)+ "/" + StrZero(Year(dData),4),15)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DANFE     ºAutor  ³Marcos Taranta      º Data ³  10/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega uma posição (nTam) na string cString, e retorna o      º±±
±±º          ³caractere de espaço anterior.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EspacoAt(cString, nTam)

Local nRetorno := 0
/**
* Caso a posição (nTam) for maior que o tamanho da string, ou for um valor
* inválido, retorna 0.
*/
If nTam > Len(cString) .Or. nTam < 1
	nRetorno := 0
	Return nRetorno
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DANFE     ºAutor  ³Fabio Santana	     º Data ³  04/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte caracteres espceiais						          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
STATIC FUNCTION NoChar(cString,lConverte)

Default lConverte := .F.

If lConverte
	cString := (StrTran(cString,"&lt","<"))
	cString := (StrTran(cString,"&gt",">"))
	cString := (StrTran(cString,"&amp","&"))
	cString := (StrTran(cString,"&quot",'"'))
	cString := (StrTran(cString,"&#39","'"))
EndIf

Return(cString)

//-----------------------------------------------------------------------
/*/{Protheus.doc} executeRetorna
Executa o retorna de notas

@author Raphael Augustos
@since 27/02/2013
@version 1.0 
@param  cID ID da nota que sera retornado
@return aRetorno   Array com os dados da nota
/*/
//-----------------------------------------------------------------------
static function executeRetorna( aNfe, cIdEnt )

Local aExecute   := {}  
Local aFalta     := {}
Local aResposta  := {}
Local aRetorno   := {}
Local aDados     := {} 
Local aIdNfe     := {}

Local cAviso     := "" 
Local cDHRecbto  := ""
Local cDtHrRec   := ""
Local cDtHrRec1  := ""
Local cErro      := "" 
Local cModTrans  := ""
Local cProtDPEC  := ""
Local cProtocolo := ""
Local cRetDPEC   := ""
Local cRetorno   := ""
Local cURL       := PadR(GetMv("MV_SPEDURL"),250)
Local cModel     := "55"

Local dDtRecib   := CToD("")

Local lFlag      := .T.

Local nDtHrRec1		:= 0
Local nL			:= 0
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 1
Local nTamNumDoc    := 9
Local cDoc6Dig      := ""
Local nCount		:= 0
Local nLenNFe
Local nLenWS
Local aArea     	:= GetArea()
Local aAreaSF1		:= SF1->(GetArea())
Local aAreaSF2		:= SF2->(GetArea())
Local lRetWSOk		:= .F.


Local oWS

Private oDHRecbto
Private oNFeRet

aAdd(aIdNfe,aNfe)

If Empty(cUrl)
	cUrl := PadR("http://localhost:8080/sped",250)
EndIf

oWS:= WSNFeSBRA():New()
oWS:cUSERTOKEN        := "TOTVS"
oWS:cID_ENT           := cIdEnt
oWS:nDIASPARAEXCLUSAO := 0
oWS:_URL 			  := AllTrim(cURL)+"/NFeSBRA.apw"
oWS:oWSNFEID          := NFESBRA_NFES2():New()
oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()  

//Verifica se a nota tem 6 dígitos ou menos (desconsiderando zeros à esquerda)
While nTamNumDoc > 6 .and. SubStr(aIdNfe[nZ][5], 10-nTamNumDoc, 1) == "0"
	nTamNumDoc--
End
If nTamNumDoc > 6
	nTamNumDoc := 9
Else
	//Monta o número da nota com 6 dígitos para possível uso posterior
	cDoc6Dig := Right(aIdNfe[nZ][5], nTamNumDoc)
EndIf

aadd(aRetorno,{"","",aIdNfe[nZ][4]+aIdNfe[nZ][5],"","","",CToD(""),""})

aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aIdNfe[nZ][4]+aIdNfe[nZ][5]

lRetWSOk := oWS:RETORNANOTASNX()

//Se o Retorno do WS foi OK mas não possui nenhuma nota E o número da NF possui 6 dígitos ou menos (desconsiderando os zeros à esquerda)
//Há a possibilidade dela ter sido enviada na versão 10, onde o número de documento tinha 6 dígitos
//Por isso precisamos tentar novamente a pesquisa, usando a nota com apenas 6 dígitos
//Se esta pesquisa falhar, então realmente a NF não está na base do TSS
If !Empty(lRetWSOk) .and. lRetWSOk .and. Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5) == 0 .and. nTamNumDoc == 6
	aIdNfe[nZ][5] := cDoc6Dig
	atail(aRetorno)[3] := aIdNfe[nZ][4]+cDoc6Dig
	oWS:oWSNFEID          := NFESBRA_NFES2():New()
	oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New()) 
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aIdNfe[nZ][4]+cDoc6Dig
	lRetWSOk := oWS:RETORNANOTASNX()
EndIf

If lRetWSOk
	If Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5) > 0
		For nX := 1 To Len(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5)
			cRetorno        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXML
			cProtocolo      := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CPROTOCOLO
			cDHRecbto  		:= oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSNFE:CXMLPROT
			oNFeRet			:= XmlParser(cRetorno,"_",@cAviso,@cErro)
			cModTrans		:= IIf(Type("oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT") <> "U",IIf (!Empty("oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT"),oNFeRet:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT,1),1)
			If ValType(oWs:OWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:OWSDPEC)=="O"
				cRetDPEC        := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CXML
				cProtDPEC       := oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:oWSDPEC:CPROTOCOLO
			EndIf
					
			//Tratamento para gravar a hora da transmissao da NFe
			If !Empty(cProtocolo)
				oDHRecbto		:= XmlParser(cDHRecbto,"","","")
				cDtHrRec		:= IIf(Type("oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT")<>"U",oDHRecbto:_ProtNFE:_INFPROT:_DHRECBTO:TEXT,"")
				nDtHrRec1		:= RAT("T",cDtHrRec)
				
				If nDtHrRec1 <> 0
					cDtHrRec1   :=	SubStr(cDtHrRec,nDtHrRec1+1)
					dDtRecib	:=	SToD(StrTran(SubStr(cDtHrRec,1,AT("T",cDtHrRec)-1),"-",""))
				EndIf
				
				dbSelectArea("SF2")
				dbSetOrder(1)
				If MsSeek(xFilial("SF2")+aIdNFe[nZ][5]+aIdNFe[nZ][4]+aIdNFe[nZ][6])
					If SF2->((FieldPos("F2_DAUTNFE"))<>0 .And. Empty(F2_DAUTNFE))
						RecLock("SF2")
						SF2->F2_DAUTNFE := dDtRecib
						SF2->F2_HAUTNFE := cDtHrRec1
						MsUnlock()
					EndIf
				EndIf
				dbSelectArea("SF1")
				dbSetOrder(1)
				If MsSeek(xFilial("SF1")+aIdNFe[nZ][5]+aIdNFe[nZ][4]+aIdNFe[nZ][6])
					If SF1->((FieldPos("F1_DAUTNFE"))<>0 .And. Empty(F1_DAUTNFE))
						RecLock("SF1")
						SF1->F1_DAUTNFE := dDtRecib
						SF1->F1_HAUTNFE := cDtHrRec1
						MsUnlock()
					EndIf
				EndIf
			EndIf
			nY := aScan(aIdNfe,{|x| x[4]+x[5] == SubStr(oWs:oWSRETORNANOTASNXRESULT:OWSNOTAS:OWSNFES5[nX]:CID,1,Len(x[4]+x[5]))})
			If nY > 0
				aRetorno[nY][1] := cProtocolo
				aRetorno[nY][2] := cRetorno
				aRetorno[nY][4] := cRetDPEC
				aRetorno[nY][5] := cProtDPEC
				aRetorno[nY][6] := cDtHrRec1
				aRetorno[nY][7] := dDtRecib
				aRetorno[nY][8] := cModTrans
				
				//aadd(aResposta,aIdNfe[nY])
			EndIf
			cRetDPEC := ""
			cProtDPEC:= ""
		Next nX
	EndIf
Else
	Aviso("DANFE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
EndIf 

oWS       := Nil
oDHRecbto := Nil
oNFeRet   := Nil

RestArea(aAreaSF2)
RestArea(aAreaSF1)
RestArea(aArea)
return aRetorno[len(aRetorno)]

//-------------------------------------------------------------------
/*/{Protheus.doc} PrepInfAdi
Esta função ajusta as linhas da informação complementar, de acordo com o layout a imprimir (retrato ou paisagem),
e com o layout devido (se a nota tiver produtos com controle de lote, espera-se layout paisagem, senão, retrato)

@param aArray, array, Uma array com as linhas da mensagem já formatada. Onde as novas linhas processadas serão inseridas. Deve ser passado por referência
@param cMsg, character, Uma string com a mensagem a ser analisada
@param nTamMsg, integer, O tamanho adicional da mensagem em relação ao tamanho padrão (retrato). Se o layout devido for
										retrato, esta variável é zero. Senão, será a quantidade de posições adicionais existentes para
										o layout paisagem.
@param nLayout, integer O layout a imprimir
@param lConverte, boolean, Determina se caracteres especiais serão convertidos por caracteres simples

@author Thiago Oliveira Santos
@since 01/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PrepInfAdi(aArray, cMsg, nTamMsg, nLayout, lConverte)
Local nXi         := 0
Local nY 			:= 0
Local aRet
Local aQuebra		:= {}

aRet := QuebraTexto(cMsg, MAXMENLIN + nTamMsg, " ")
	
For nXi := 1 to Len(aRet)
	aQuebra := {}
	cAux2 := RTrim(aRet[nXi])
	If !Empty(cAux2) //Ignorar linhas em branco, isto é, que contenham somente espaços
		If nLayout == 2 .and. nTamMsg < MENLINPAI
			cAux2 := Padr(cAux2, MAXMENLIN + MENLINPAI)
			If AT("..",cAux2) > 0
				aQuebra := split(cAux2,"..")
				FOR nY := 1 TO LEN(aQuebra)
					aadd(aArray, NoChar(aQuebra[nY], lConverte))
				Next
			Else
				aadd(aArray, NoChar(cAux2, lConverte))
			EndIf
		ElseIf nLayout == 1 .and. nTamMsg > 0
			PrepInfAdi(@aArray, cAux2, 0, nLayout, lConverte)
		Else
			If AT("..",cAux2) > 0
				aQuebra := split(cAux2,"..")
				FOR nY := 1 TO LEN(aQuebra)
					aadd(aArray, NoChar(aQuebra[nY], lConverte))
				Next
			Else
				aadd(aArray, NoChar(cAux2, lConverte))
			EndIf
		EndIf
	EndIf
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} OrientDanf
Esta função define a orientação da impressão do DANFE

@author Janaina de Jesus
@since 19/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function OrientDanf
Local oDlg
Local oButton
Local oRadio
Local aOptions:={"Retrato","Paisagem"}
Local lRetrato
Local lPaisagem   
Local cIdentifi  := "danfeii2_orientacao"    
Local nRadio     := Val(LoadUsrInf(cIdentifi, "1"))

DEFINE MSDIALOG oDlg FROM 0,0 TO 110,240 PIXEL TITLE "Orientação"

oRadio:= tRadMenu():New(10,10,aOptions,;
		{|u|if(PCount()>0,nRadio:=u,nRadio)},;
		oDlg,,,,,,,,100,20,,,,.T.)

@ 40,10 BUTTON oButton PROMPT "Ok" OF oDlg PIXEL ACTION oDlg:End()
@ 40,40 BUTTON oButton PROMPT "Cancelar" OF oDlg PIXEL ACTION (nRadio := 0, oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED

If nRadio != 0
	SaveUsrInf(cIdentifi, cValToChar(nRadio))
EndIf

Return nRadio