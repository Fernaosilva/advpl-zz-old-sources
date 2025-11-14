#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
#INCLUDE "MSOLE.CH" 
#INCLUDE "GCPXFUN.CH" 
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "FWEVENTVIEWCONSTS.CH" 

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ GCRUSRF3     ∫Autor  ≥ Totvs          ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para montar consulta F3 customizada de usuarios do  ∫±±
±±∫          ≥ sistema. Usado no SXB customizado _CO5                     ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Function GCPUSRF3()

Local oDlg, oPswBrw, oPswCbx, oPswGet, oBtn1, oBtn2
Local aPswBrw := {}, cPswGet := Space(6), cPswOrd, aPswOrd := {STR0001,STR0002}//"CÛdigo"##"Nome"
Local aHeaders, aColsizes, bLine, aData, cCaption, nAt := 1
Local cCodigo, lExport := .F., nPos := 0
Local aWndPos := {}
Local nTop
Local nLeft
Local nBottom
Local nRight
Local lCenter
Local oTopPanel
Local oMainPanel
Local oBtnPanel1
Local oBtnPanel2
Local lBrwPos := .T.

Local cVarRet := ReadVar()

cCaption := STR0003 //"Usu·rio"
aData := AllUsers()
aEval(aData,{|cVal,nInd| Aadd(aPswBrw,{aData[nInd][1][1],aData[nInd][1][2],If(aData[nInd][1][1] <> "000000",aData[nInd][1][4],""),aData[nInd][1][14]})})
aHeaders := {STR0001, STR0002, STR0004}//"Nome Completo"##"CÛdigo"##"Nome"
aColSizes := {50,100,100}
bLine := {|| {aPswBrw[oPswBrw:nAt][1],;
	OemToAnsi(aPswBrw[oPswBrw:nAt][2]),;
	OemToAnsi(aPswBrw[oPswBrw:nAt][3])}}

nTop := 0
nLeft := 0
nBottom := 390
nRight := 515
lCenter := .T.

DEFINE MSDIALOG oDlg FROM nTop,nLeft TO nBottom,nRight TITLE STR0005 + OemToAnsi(cCaption) PIXEL OF oMainWnd //"Consulta Padr„o - "  

oDlg:SetMinimumSize(515,390)

@00,00 MSPANEL oTopPanel SIZE 250,43
oTopPanel:Align := CONTROL_ALIGN_TOP

@00,00 MSPANEL oMainPanel SIZE 250,39
oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

@00,00 MSPANEL oBtnPanel1 SIZE 250,15
oBtnPanel1:Align := CONTROL_ALIGN_BOTTOM

@03,03 COMBOBOX oPswCbx VAR cPswOrd ITEMS aPswOrd SIZE 210,36 OF oDlg PIXEL ;
ON CHANGE (If(oPswCbx:nAt==1,cPswGet:=Space(6),cPswGet:=Space(15)),;
aPswBrw := ASort(aPswBrw,,,{|x,y| x[oPswCbx:nAt]<y[oPswCbx:nAt]}),oPswBrw:Refresh(),oPswGet:cText(cPswGet),;
FastSeek(@aPswBrw,cCodigo,1,@oPswBrw))

@17,03 MSGET oPswGet VAR cPswGet SIZE 210,10 OF oDlg PIXEL
oPswGet:bLostFocus := {|| FastSeek(@aPswBrw,@cPswGet,oPswCbx:nAt,@oPswBrw)}

@03,215 BUTTON STR0006 SIZE 40,11 PIXEL OF oTopPanel ; //"Pesquisar" 	
ACTION FastSeek(@aPswBrw,@cPswGet,oPswCbx:nAt,@oPswBrw)

@31,03 CHECKBOX lBrwPos PROMPT STR0007  SIZE 210,10 PIXEL OF oTopPanel FONT oTopPanel:oFont	//"Posicionar no browse na abertura"

oPswBrw := TwBrowse():New(10,12,nRight,nBottom,,aHeaders,aColSizes,oMainPanel, , , ,{|| cCodigo := aPswBrw[oPswBrw:nAt][1]},{|| nAt := oPswBrw:nAt,lExport := .T., oDlg:End()}, , , , , , , , ,.T.)
oPswBrw:Align := CONTROL_ALIGN_ALLCLIENT
oPswBrw:SetArray(aPswBrw)
oPswBrw:bLine := bLine

@00,00 MSPANEL oBtnPanel2 SIZE 250,15 OF oBtnPanel1
oBtnPanel2:Align := CONTROL_ALIGN_ALLCLIENT

DEFINE SBUTTON oBtn1 FROM 02,02 TYPE 1 ENABLE OF oBtnPanel2 ACTION (nAt := oPswBrw:nAt,lExport := .T., oDlg:End())
oBtn1:lAutDisable := .f.

DEFINE SBUTTON oBtn2 FROM 02,32 TYPE 2 ENABLE OF oBtnPanel2 ACTION oDlg:End()

If lBrwPos
	oPswBrw:SetFocus()
Else
	oPswGet:SetFocus()
EndIf

oDlg:Activate(,,,lCenter,{|| .T.},,;
{|| oDlg:ReadClientCoors(.T.),oDlg:Cargo := {oDlg:nWidth,oDlg:nHeight},SetKey(15,oBtn1:bAction),;
SetKey(24,oBtn2:bAction),oDlg:bSet15 := oBtn1:bAction,oDlg:bSet24 := oBtn2:bAction},,)
            
If ( lExport )                             
	&(cVarRet) := aPswBrw[nAt][1]
EndIf

Return lExport


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ GCRUSRF3     ∫Autor  ≥ Totvs              ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao de busca de usuario da funcao GCRUSRF3()            ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Static Function FastSeek(aBrw,cGet,nAt,oBrw)

Local nPos := 0

If (nPos := Ascan(aBrw,{|x| SubStr(x[nAt],1,Len(Trim(cGet)))==Trim(cGet)})) <> 0
	If ( oBrw:nAt <> nPos )
		oBrw:Skip(nPos - oBrw:nAt)
		oBrw:Refresh()
	EndIf
EndIf
Return NIL

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ GCRCO6F3     ∫Autor  ≥ Totvs              ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para montar consulta F3 customizada de busca de     ∫±±
±±∫          ≥ pre-fornecedor ou fornecedor. Usado no SXB customizado _CO6∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Function GCRCO6F3()

Local xRet    		:= .F.
Local cVarRet	 		:= ReadVar()
Local nI      		:= oGetPart:oBrowse:nAt
Local nLoja   		:= aScan(oGetPart:aHeader,{|x| Trim(x[2])=="CO3_LOJA"})
Local cTipo			:= oGetPart:aCOLS[nI,aScan(oGetPart:aHeader,{|x| Trim(x[2])=="CO3_TIPO"})]

If cTipo == "1"
	If M->CO1_MODALI == "LL"
		xRet := ConPad1(,,,"CO6C")  // filtra cliente
	Else	
		xRet := ConPad1(,,,"CO6")  // filtra fornecedores 
	Endif
Else           
	If M->CO1_MODALI == "LL"
		xRet := ConPad1(,,,"SA1")
	Else
		xRet := ConPad1(,,,"SA2")
	Endif	
Endif	
                       
If xRet
	If "M->" $ Upper(cVarRet)
		If cTipo == "1"
			&(cVarRet) := CO6->CO6_CODIGO   
			aCols[n,nLoja]:= CO6->CO6_LOJFOR
		Else	
			If M->CO1_MODALI == "LL"
				&(cVarRet)    := SA1->A1_COD
				aCols[n,nLoja]:= SA1->A1_LOJA
			Else	
				&(cVarRet)    := SA2->A2_COD
				aCols[n,nLoja]:= SA2->A2_LOJA
			Endif	
		Endif	
	Endif	
Endif	


Return(xRet) 

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ GeraArq  ∫Autor  ≥ Totvs              ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Gera arquivo Word                                          ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function GCPGeraArq(cArquivo,cArqDest,aCampos)

Local cArqDot := cArquivo+".DOT"     // Nome do Arquivo MODELO do Word
Local cPathDot:= AllTrim(GETMV("MV_GCPDOT",,"\samples\documents\gcp\dot\")) // PATH DO ARQUIVO MODELO WORD
//NO SERVIDOR ; CONFIGURAR PATH ABAIXO DO ROOTPATH PROTHEUS E INFORMAR NO PARAMETRO
Local cPathDoc:= AllTrim(GETMV("MV_GCPDOC",,"\samples\documents\gcp\doc\")) + AllTrim(cCodEdt)+"\" // PATH PARA GRAVACAO DOS ARQUIVO WORD GERADOS
Local nCount
Private oWord := OLE_CreateLink()
Private nCntLin := 0 ; nCntCol := 0
Private cPathEst:= Alltrim(GetNewPar("MV_GCPDEST","C:\WORDTMP\")) + AllTrim(cCodEdt)+"\" // PATH DO ARQUIVO A SER ARMAZENADO NA

If Empty(cArquivo)
	Return("")
Endif

If Empty(cPathEst)
	cPathEst := "C:\WORDTMP\" + AllTrim(cCodEdt)+"\"
EndIf
	
MontaDir(cPathEst)

If !File(cPathDot + cArqDot) // Verifica a existencia do DOT no ROOTPATH Protheus / Servidor 
	cMsg := STR0008 + cPathDot + cArqDot + STR0009 //" nao encontrado no Servidor" 
	Help("",1,"GCPARQ","",cMsg,1,0)
	Return("")
EndIf

// Caso encontre arquivo ja gerado na estacao
//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
If File( cPathEst + cArqDot )
	Ferase( cPathEst + cArqDot )
EndIf

CopiaArq(cPathDot,cPathEst,cArqDot)
//CpyS2T(cPathDot,cPathEst,.T.) // Copia do Server para o Remote, eh necessario
//para que o wordview e o proprio word possam preparar o arquivo para impressao e
// ou visualizacao .... copia o DOT que esta no ROOTPATH Protheus para o PATH da
// estacao , por exemplo C:\WORDTMP

//Cria novo arquivo no Word na estacao
OLE_NewFile( oWord, cPathEst + cArqDot)

//Salva o arquivo com o novo nome na estacao
OLE_SaveAsFile( oWord, cPathEst + cArqDest+".DOT", , , .F., oleWdFormatDocument )

// Preenche Variaveis do .DOT
// Verificar nomes de variaveis no .DOT via Word ... atraves da tecla ALT+F9
For nCount:=1 To Len(aCampos)
	OLE_SetDocumentVar(oWord, aCampos[nCount,1], aCampos[nCount,2])
Next

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Executa macro do Word                                                 ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
//OLE_ExecuteMacro(oWord,cArqDest)

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Atualizando as variaveis do documento do Word                         ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

OLE_UpdateFields(oWord)
OLE_SaveAsFile( oWord, cPathEst + cArqDest+".DOC", , , .F., oleWdFormatDocument )

// Alterado o MsgYesNo para Aviso, retirando a pergunta Sim ou Nao
While .T.
	Aviso(STR0023,STR0010,{STR0024})// "Emiss„o de Termo" / "Deseja fechar o documento ?" / Sim 
		OLE_CloseFile(oWord)	
		OLE_CloseLink(oWord)
		Exit
EndDo

If File(cPathEst + cArqDest+".DOT")
	FErase(cPathEst + cArqDest+".DOT")
EndIf

//Caso nao exista, cria o diretorio no servidor
MontaDir(cPathDoc)

// Caso encontre arquivo ja gerado no Servidor
//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
If File( cPathDoc + cArqDest+".DOC" )
	Ferase( cPathDoc + cArqDest+".DOC" )
EndIf

//COPIA O ARQUIVO GERADO NO SERVIDOR
CopiaArq(cPathEst,cPathDoc,cArqDest+".DOC")

Return(cPathDot+cArqDest+".DOC")


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ CopiaArq ∫Autor  ≥ Totvs              ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Realiza a copia de arquivo do servidor para o remote       ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Static Function CopiaArq(cAtuDir,cNomeDir,cArquivo)

cNomeDir := Alltrim(cNomeDir)
#IFNDEF TOP
	MSCOPYFILE(cAtuDir+cArquivo,cNomeDir+cArquivo)
#ELSE
	__COPYFILE(cAtuDir+cArquivo,cNomeDir+cArquivo)
#ENDIF 	

Return .T.


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ GCPRetMes   ∫Autor  ≥ Totvs              ∫ Data ≥  01/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Retorna descricao do mes                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function GCPRetMes(nMes)

Local cMes   := ""
Local aMeses := {}

AAdd(aMeses,STR0011)//"janeiro"
AAdd(aMeses,STR0012)//"fevereiro"
AAdd(aMeses,STR0013)//"marÁo"
AAdd(aMeses,STR0014 )//"abril"
AAdd(aMeses,STR0015)//"maio"
AAdd(aMeses,STR0016)//"junho"
AAdd(aMeses,STR0017 )//"julho"
AAdd(aMeses,STR0018 )//"agosto"
AAdd(aMeses,STR0019 )//"setembro"
AAdd(aMeses,STR0020 )//"outubro"
AAdd(aMeses,STR0021 )//"novembro"
AAdd(aMeses,STR0022 )//"dezembro"

cMes := aMeses[nMes]

Return(cMes)


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GCPValTab ∫Autor  ≥Alvaro Camillo Neto ∫ Data ≥  20/04/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Valida se as tabelas est„o criadas no mÛdulo               ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function GCPValTab()
Local aArea 	:= GetArea()
Local lRet 		:= .T.
Local aCampos 	:= {}
Local aTabela 	:= {}
Local nX		:= 0

aAdd(aTabela,'CO1')
aAdd(aTabela,'CO2')
aAdd(aTabela,'CO3')
aAdd(aTabela,'CO4')
aAdd(aTabela,'CO5')
aAdd(aTabela,'CO6')
aAdd(aTabela,'CO7')
aAdd(aTabela,'CO8')
aAdd(aTabela,'CO9')
aAdd(aTabela,'CO0')
aAdd(aTabela,'COD')

aAdd(aCampos,{'SC1','C1_TPSC'})
aAdd(aCampos,{'SC1','C1_CODED'})
aAdd(aCampos,{'SC1','C1_NUMPR'})
aAdd(aCampos,{'SC1','C1_MODAL'})
aAdd(aCampos,{'SC1','C1_TPMOD'})
aAdd(aCampos,{'SC5','C5_CODED'})
aAdd(aCampos,{'SC5','C5_NUMPR'})
aAdd(aCampos,{'SC7','C7_CODED'})
aAdd(aCampos,{'SC7','C7_NUMPR'})
aAdd(aCampos,{'CN9','CN9_CODED'})
aAdd(aCampos,{'CN9','CN9_NUMPR'})
aAdd(aCampos,{'CNC','CNC_CODED'})
aAdd(aCampos,{'CNC','CNC_NUMPR'})
aAdd(aCampos,{'CO1','CO1_REGRA'})

//Cria o Help
aHelpPor :=	{"Dicionario desatualizado, por favor ","executar a ultima versao ","do compatibilizador u_UPDGCP" }
aHelpEng := {"Dicionario desatualizado, por favor ","executar a ultima versao ","do compatibilizador u_UPDGCP" }
aHelpEsp := {"Dicionario desatualizado, por favor ","executar a ultima versao ","do compatibilizador u_UPDGCP" }
PutHelp("PGCPNOTAB",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{	"Funcionalidade disponivel apenas para ambiente TOP"}
aHelpEng := {   "Funcionalidade disponivel apenas para ambiente TOP"}
aHelpEsp := {   "Funcionalidade disponivel apenas para ambiente TOP"}
PutHelp("PGCPTOP",aHelpPor,aHelpEng,aHelpEsp,.T.)


For nX := 1 to Len(aTabela)
	If  !AliasIndic(aTabela[nX])		
		lRet := .F.
		Exit
	EndIf
Next nX

For nX := 1 to Len(aCampos)
	If  AliasIndic(aCampos[nX][1]) 
		If (aCampos[nX][1])->(FieldPos(aCampos[nX][2])) <= 0
			lRet := .F.
			Exit
		EndIf
	EndIf
Next nX

If !lRet
   	Help(" ",1,"GCPNOTAB") // "Dicionario desatualizado, por favor executar a ultima versao do compatibilizador u_UPDGCP"
EndIf

If !IfTopGCP()
	Help(" ",1,"GCPTOP") // "Funcionalidade disponivel apenas para ambiente TOP"
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet    

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ IfTopGCP ≥ Autor ≥ TOTVS SA					 ≥ Data ≥ 23/04/10 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Identifica se e TOP ou nao. Utilizada nos onde nao pode-se usar ≥±±
±±≥          ≥ a diretiva #IFDEFTOP ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ IfTopGCP()                                                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ Logico                                                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                                 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function IfTopGCP()

Local lTop := .F.

#IFDEF TOP
	If TcSrvType() <> "AS/400"
		lTop := .T.
	EndIf
#ENDIF

Return( lTop )

                                                                        
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥GCPValDesc∫Autor  ≥    Eduardo Dias    ∫ Data ≥  16/10/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Verifica se existe descriÁ„o na tabela SB5, caso exista, o ∫±±
±±∫          ≥ campo CO2_DESC dever· considerar o B5_DESC, caso nao tenha ∫±±
±±∫          ≥ devera considera o campo B1_DESC                           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GCPA002                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function GCPValDesc(cCodPro)   

Local lPos    
Local cDescPro                                                

dbSelectArea("SB5")
dbSetOrder(1) //B5_FILIAL+B5_COD
lPos := SB5->(dbSeek(xFilial("SB5")+cCodPro))

If lPos                                                                       
	cDescPro := POSICIONE( "SB5", 1, XFILIAL( "SB5" ) + cCodPro, "B5_CEME" )
Else                                                                    
	cDescPro := POSICIONE( "SB1", 1, XFILIAL( "SB1" ) + cCodPro, "B1_DESC" )   
EndIf

Return(cDescPro)



//-------------------------------------------------------------------
/*/{Protheus.doc} GCPCOPF3()
FunÁ„o para definir o F3 do Codigo do fornecedor ou do participante,
dependendo do tipo selecionado na Rotina GCPA100 - Analise de Mercado ;
- 1 = PrÈ-Fornecedor / Participante
- 2 = Fornecedor
Usado no SXB Customizado _CPO

@author alexandre.gimenez
@return lRet LÛgico para identificar se a consulta foi bem sucedida.
@since 17/07/2013
@version P11
/*/
//-------------------------------------------------------------------
Function GCPCOPF3()
Local oModel 	:= FWModelActive()
Local lRet    	:= .T.
Local cTipo	:= oModel:GetModel('COP_DETAIL'):GetValue('COP_TIPO')
Local cGerDoc	:= oModel:GetModel('CO1MASTER'):GetValue('CO1_GERDOC')

If cTipo == "1"
	lRet := ConPad1(,,,"CO6")  // pre-licitantes de compras e vendas 
Else           
	If cGerDoc == 2 // Vendas
		lRet := ConPad1(,,,"SA1") // Clientes
	Else
		lRet := ConPad1(,,,"SA2") // Fornecedores
	EndIf
Endif	
                       
If lRet
	If cTipo == "1"
		oModel:GetModel('COP_DETAIL'):SetValue('COP_CODFOR', CO6->CO6_CODIGO )
		oModel:GetModel('COP_DETAIL'):SetValue('COP_LOJFOR', CO6->CO6_LOJFOR )
	Else
		If cGerDoc == 2 // Vendas
			oModel:GetModel('COP_DETAIL'):SetValue('COP_CODFOR', SA1->A1_COD )
			oModel:GetModel('COP_DETAIL'):SetValue('COP_LOJFOR', SA1->A1_LOJA )	
		Else
			oModel:GetModel('COP_DETAIL'):SetValue('COP_CODFOR', SA2->A2_COD )
			oModel:GetModel('COP_DETAIL'):SetValue('COP_LOJFOR', SA2->A2_LOJA )	
		EndIf	
	Endif	
Endif	

Return lRet 



//-------------------------------------------------------------------
/*{Protheus.doc} GCPLCTF3()
FunÁ„o para definir o F3 do Codigo do fornecedor ou do participante,
dependendo do tipo selecionado na Rotina GCPA100 - Analise de Mercado ;
- 1 = PrÈ-Fornecedor / Participante
- 2 = Fornecedor
Usado no SXB Customizado _COP

@author alex.egydio
@return lRet LÛgico para identificar se a consulta foi bem sucedida.
@since 17/07/2013
@version P11
*/
//-------------------------------------------------------------------

Function GCPLCTF3(cIdModel,cCampo)
Local oModel 	:= FWModelActive()
Local lRet    := .T.
Local cTipo	:= oModel:GetModel(cIdModel):GetValue(cCampo)
Local cGerDoc	:= IIF(cIdModel # "COP_DETAIL",oModel:GetModel('CO1MASTER'):GetValue('CO1_GERDOC'),"1")

If cIdModel # "COP_DETAIL"
	oModel:GetModel('CO1MASTER'):GetValue('CO1_GERDOC')
EndIf
If cTipo == "1"
	If cGerDoc == "2" // Vendas
		lRet := ConPad1(,,,"CO6C")  // pre-licitantes de vendas
	Else
		lRet := ConPad1(,,,"CO6")  // pre-licitantes de compras
	EndIf
Else           
	If cGerDoc == "2" // Vendas
		lRet := ConPad1(,,,"SA1CLI") // Clientes
	Else
		lRet := ConPad1(,,,"SA2") // Fornecedores
	EndIf
Endif	

VAR_IXB := {}                       
If lRet
	If cTipo == "1"
		aadd(VAR_IXB, CO6->CO6_CODIGO )
		aadd(VAR_IXB, CO6->CO6_LOJFOR )
		aadd(VAR_IXB, CO6->CO6_NOME )
	Else
		If cGerDoc == "2" // Vendas
			aadd(VAR_IXB, SA1->A1_COD )
			aadd(VAR_IXB, SA1->A1_LOJA )
			aadd(VAR_IXB, SA1->A1_NOME)
		Else
			aadd(VAR_IXB, SA2->A2_COD )
			aadd(VAR_IXB, SA2->A2_LOJA )
			aadd(VAR_IXB, SA2->A2_NOME)
		Endif
	Endif	
Endif	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPPREVENC()
FunÁ„o para GravaÁ„o do prÈ-fornecedor como fornecedor 


@author alexandre.gimenez
@return lRet LÛgico.
@since 09/09/2013
@version P11
/*/
//-------------------------------------------------------------------
Function GCPPREVENC()
Local lRet    		:= .T.
local cAliasSql	:= GetNextAlias()
Local cEdital		:= CO1->CO1_CODEDT
Local cNProc		:= CO1->CO1_NUMPRO
Local cRevisa		:= CO1->CO1_REVISA
Local cCodPre		:= ''
Local cCodFor		:= ''
Local cCodLoj		:= ''
Local cTipo		:= ''
Local cTab			:= ''
Local aDados		:= {}
Local cOrdem		:= "% CO3.CO3_CODIGO %" 

Local cMsgFor		:= ''
Local cMsgPro		:= ''
Local cMsgCod		:= ''

BeginSQL Alias cAliasSql
			
	SELECT 
		CO3.R_E_C_N_O_  AS RecCO3,
		CO6.R_E_C_N_O_  AS RecCO6
	FROM 
		%table:CO3% CO3
	INNER JOIN %table:CO6% CO6
		ON CO3.CO3_CODIGO = CO6.CO6_CODIGO
	  	AND CO3.CO3_LOJA = CO6.CO6_LOJFOR
	WHERE 
			CO3.CO3_FILIAL = %xfilial:CO3%
		AND CO3.CO3_CODEDT = %exp:cEdital%
		AND CO3.CO3_NUMPRO = %exp:cNProc%
		AND CO3.CO3_REVISA = %exp:cRevisa%
		AND CO3.CO3_TIPO	 = '1'
		AND CO3.CO3_STATUS  = '5'
		AND CO3.%NotDel%
	ORDER BY %exp:cOrdem%					
EndSql

While !(cAliasSql)->(eof())
	CO3->(dbGoto((cAliasSql)->RecCO3))
	CO6->(dbGoto((cAliasSql)->RecCO6))
	cCodFor := CO6->CO6_FORNEC  // VALIDA SE NOVO PRE FORNECEDOR	
	cCodLoj := CO6->CO6_LOJFOR
	cCodPre := CO3->CO3_CODIGO
	cTipo	 := CO6->CO6_TIPO
	cTab	 := IIF(cTipo == "F", "SA2", "SA1" )
	cMsgFor := IIF(cTipo == "F", STR0025 , STR0026 )//Fornecedor # Cliente
	cMsgPro := IIF(CO1->CO1_AVAL == '1', STR0027 , STR0028) // 'Produto' # 'Lote'
	cMsgCod := IIF(CO1->CO1_AVAL == '1', CO3->CO3_CODPRO, CO3->CO3_LOTE)
	
	If !((cTab)->(dbSeek(xFilial(cTab)+cCodFor+cCodLoj)))
		//--------------------------------------------------------//
		// Estruturas de Arrays abaixo devem ser mantidas apenas //
		// ate a convers„o das rotinas de cadastros de clientes  //
		// e fornecedores em MVC, apÛs esta rotina deve ser     //
		// atualizada para execView									//
		//-----------------------------------------------------//
		If MsgYesNo(STR0029 + cMsgFor +' '+ AllTrim(cCodPre) + STR0030 + cMsgPro +' '+AllTrim(cMsgCod) + STR0031 + cMsgFor + STR0032 , STR0033 )// 'O PrÈ-'#' ganhador do '#' deve ser cadastrado como '#'. Deseja Cadastra-lo?'#'Aviso' 		
			If cTipo == 'F'
				aDados := {	{"A2_COD",cCodPre},						{"A2_LOJA",cCodLoj},;
								{"A2_TIPO","J"},							{"A2_CGC",CO6->CO6_CNPJ},;
								{"A2_NOME",CO6->CO6_NOME},		{"A2_TEL",CO6->CO6_TEL},;
								{"A2_CONTATO",CO6->CO6_CONTAT},{"A2_END",CO6->CO6_END},;
								{"A2_BAIRRO",CO6->CO6_BAIRRO},	{"A2_MUN",CO6->CO6_MUN},;
								{"A2_UF",CO6->CO6_UF},			{"A2_CEP",CO6->CO6_CEP},;
								{"A2_EMAIL",CO6->CO6_EMAIL},	{"A2_INSCR",CO6->CO6_INSCR}	}
				lRet := (A020WebbIc(aDados)) == 1
			Else
				aDados := {	{"A1_COD",cCodPre},						{"A1_LOJA",cCodLoj},;
								{"A1_PESSOA","J"},						{"A1_CGC",CO6->CO6_CNPJ},;
								{"A1_NOME",CO6->CO6_NOME},		{"A1_TEL",CO6->CO6_TEL},;
								{"A1_CONTATO",CO6->CO6_CONTAT},{"A1_END",CO6->CO6_END},;
								{"A1_BAIRRO",CO6->CO6_BAIRRO},	{"A1_MUN",CO6->CO6_MUN},;
								{"A1_ESTADO",CO6->CO6_UF},		{"A1_CEP",CO6->CO6_CEP},;
								{"A1_EMAIL",CO6->CO6_EMAIL},	{"A1_INSCR",CO6->CO6_INSCR},;
								{"A1_TIPO","F"}	}
				lRet := (A030WebbIc(aDados)) == 1
			EndIf
			If lRet
				RecLock("CO6",.F.)
				CO6->CO6_FORNEC 	:= (cTab)->&(Substr(cTab,2,2)+"_COD")
				CO6->CO6_LOJA 	:= (ctab)->&(Substr(cTab,2,2)+"_LOJA")
				CO6->(MsUnLock())
			Else
				lRet := .F.
				Exit
			EndIf
		Else
			lRet := .F.
			Exit
		EndIf		
	EndIf
	
	If lRet
		RecLock("CO3",.F.)
		CO3->CO3_CODIGO := CO6->CO6_FORNEC
		CO3->CO3_LOJA   := CO6->CO6_LOJFOR 
		CO3->CO3_TIPO   := "2"
		CO3->(MsUnLock())
	Else
		Exit
	EndIf
			
	(cAliasSql)->(DBSkip())	
End

(cAliasSql)->(DbCloseArea())

Return lRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} GCPWinner()
FunÁ„o para definiÁ„o do vencedor 
GravaÁ„o do prÈ-fornecedor como fornecedor
GravaÁ„o do fornecedor vencedor do lote. 

@author alexandre.gimenez
@return lRet LÛgico.
@since 09/09/2013
@version P11
/*/
//-------------------------------------------------------------------
Function GCPWinner(oModel)
Local lRet    	:= .T.
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModEdt		:= oModel:GetModel("CO1MASTER")
Local oModLic		:= oModel:GetModel("CO3DETAIL")
local oModLote	:= IIF(lUsaLote,oModel:GetModel("CP6DETAIL"),Nil)
Local oModProd	:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local aSaveLines	:= FWSaveRows()
Local lWinner		:= .F.
Local nX			:= 0
Local nY			:= 0
Local nL			:= 0
Local cMsgFor		:= ''
Local cMsgPro		:= ''
Local cMsgCod		:= ''
Local cCodPre		:= ''
Local cCodLoj		:= ''
Local cCodFor		:= ''
Local lFracass	:= .T.

Private cCadastro := ''

For nX := 1 To oModProd:length()
	oModProd:GoLine(nX)
	For nY := 1 To oModLic:length()
		oModLic:GoLine(nY)
		
		cMsgPro := IIF(lUsaLote, STR0028, STR0027  ) //'Lote' #  'Produto' 
		cMsgCod := IIF(lUsaLote, oModProd:GetValue("CP3_LOTE"), oModProd:GetValue("CO2_CODPRO"))
		
		If oModLic:GetValue("CO3_STATUS") == "5"
		 	
		 	lWinner := .T.
		 	cCodPre := oModLic:GetValue("CO3_CODIGO")
			cCodLoj := oModLic:GetValue("CO3_LOJA")
			cTipo	 := IIF(oModEdt:GetValue("CO1_MODALI") == "LL","C","F") 
			cTab	 := IIF(cTipo == "F", "SA2", "SA1" )
			cMsgFor := IIF(cTipo == "F", STR0025 , STR0026 )//Fornecedor # Cliente
			
			If oModLic:GetValue("CO3_TIPO") == '1' .And. CO6->(dbSeek(xFilial("CO6")+cCodPre+cCodLoj))
			
				cCodFor := CO6->CO6_FORNEC // VALIDA SE NOVO PRE FORNECEDOR	
					
				If !((cTab)->(dbSeek(xFilial(cTab)+cCodFor+cCodLoj)))
					//--------------------------------------------------------//
					// Estruturas de Arrays abaixo devem ser mantidas apenas //
					// ate a convers„o das rotinas de cadastros de clientes  //
					// e fornecedores em MVC, apÛs esta rotina deve ser     //
					// atualizada para execView									//
					//-----------------------------------------------------//
					If MsgYesNo(STR0029 + cMsgFor +' '+ AllTrim(cCodPre) + STR0030 + cMsgPro +' '+AllTrim(cMsgCod) + STR0031 + cMsgFor + STR0032 , STR0033 )// 'O PrÈ-'#' ganhador do '#' deve ser cadastrado como '#'. Str0032 - Deseja Cadastra-lo?'#'Aviso'
					 			
						If cTipo == 'F'
							cCadastro := "Cadastro de Fornecedor para o Edital"
							aDados := {	{"A2_COD",cCodPre},				{"A2_LOJA",cCodLoj},;
											{"A2_TIPO","J"},					{"A2_CGC",CO6->CO6_CNPJ},;
											{"A2_NOME",CO6->CO6_NOME},		{"A2_TEL",CO6->CO6_TEL},;
											{"A2_CONTATO",CO6->CO6_CONTAT},{"A2_END",CO6->CO6_END},;
											{"A2_BAIRRO",CO6->CO6_BAIRRO},	{"A2_MUN",CO6->CO6_MUN},;
											{"A2_UF",CO6->CO6_UF},			{"A2_CEP",CO6->CO6_CEP},;
											{"A2_EMAIL",CO6->CO6_EMAIL},	{"A2_INSCR",CO6->CO6_INSCR}	}
							lRet := (A020WebbIc(aDados)) == 1
						Else
							cCadastro := "Cadastro de Cliente para o Edital"
							aDados := {	{"A1_COD",cCodPre},				{"A1_LOJA",cCodLoj},;
											{"A1_PESSOA","J"},				{"A1_CGC",CO6->CO6_CNPJ},;
											{"A1_NOME",CO6->CO6_NOME},		{"A1_TEL",CO6->CO6_TEL},;
											{"A1_CONTATO",CO6->CO6_CONTAT},{"A1_END",CO6->CO6_END},;
											{"A1_BAIRRO",CO6->CO6_BAIRRO},	{"A1_MUN",CO6->CO6_MUN},;
											{"A1_ESTADO",CO6->CO6_UF},		{"A1_CEP",CO6->CO6_CEP},;
											{"A1_EMAIL",CO6->CO6_EMAIL},	{"A1_INSCR",CO6->CO6_INSCR},;
											{"A1_TIPO","F"}	}
							lRet := (A030WebbIc(aDados)) == 1
						EndIf
						If lRet
							RecLock("CO6",.F.)
							CO6->CO6_FORNEC := (cTab)->&(Substr(cTab,2,2)+"_COD")
							CO6->CO6_LOJA := (ctab)->&(Substr(cTab,2,2)+"_LOJA")
							CO6->(MsUnLock())
							oModLic:SetNoUpdateLine(.F.)
							oModLic:SetValue("CO3_TIPO",'2')
							oModLic:SetValue("CO3_CODIGO",CO6->CO6_FORNEC)
							oModLic:SetValue("CO3_LOJA",CO6->CO6_LOJFOR)
							oModLic:SetNoUpdateLine(.T.)
						Else
							lRet := .F.
						EndIf
					Else
						lRet := .F.
					EndIf
				ElseIf !Empty(CO6->CO6_FORNEC)
					oModLic:SetNoUpdateLine(.F.)
					oModLic:SetValue("CO3_TIPO",'2')
					oModLic:SetValue("CO3_CODIGO",CO6->CO6_FORNEC)
					oModLic:SetValue("CO3_LOJA",CO6->CO6_LOJFOR)
					oModLic:SetNoUpdateLine(.T.)		
				EndIf
			EndIf
			Exit
		EndIf
	Next nY
	
	// Define Lote ou item Fracassado
	If lRet
		If lWinner
			lFracass := .F.
			// Grava Fornecedor ao lote do edital
			If lUsaLote
				For nL := 1 To oModLote:length()
					oModLote:GoLine(nL)
					oModLote:SetNoUpdateLine(.F.)
					oModLote:SetValue("CP6_CODIGO",cCodPre) 
					oModLote:SetValue("CP6_LOJA",cCodLoj)
				Next nL
				lRet := GCP201VlLt(oModel)
			End				
		Else	
			If lUsaLote
				If MsgYesNo("O "+cMsgPro +' '+AllTrim(cMsgCod)+" n„o possui licitante vencedor, Deseja revoga-lo?",STR0033) // "O" + " n„o possui licitante vencedor, Deseja revoga-lo?" # Aviso
					oModProd:SetNoUpdateLine(.F.)
					oModProd:SetValue("CP3_STATUS","2")
					oModProd:SetNoUpdateLine(.T.)
					//Desfazer Lote do edital
					For nL := 1 To oModLote:length()
						oModLote:GoLine(nL)
						oModLote:DeleteLine()
					Next nL
				Else
					lRet := .F.
				EndIf				
			Else
				If MsgYesNo("O "+cMsgPro +' '+AllTrim(cMsgCod)+" n„o possui licitante vencedor, Deseja revoga-lo?",STR0033) // "O" + " n„o possui licitante vencedor, Deseja revoga-lo?" # Aviso
					oModProd:SetNoUpdateLine(.F.)
					oModProd:SetValue("CO2_STATUS","2")
					oModProd:SetNoUpdateLine(.T.)
				Else
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
	lWinner := .F.
	If !lRet
		Exit
	EndIf 
Next nX	

If lRet .And. lFracass
	oModEdt:SetValue("CO1_STATUS","5")	
EndIf

FWRestRows( aSaveLines )

Return lRet 

//------------------------------------------------------------------------
/*/{Protheus.doc} GCPGrdOrd
Botoes de movimentacao

@author Flavio Lopes Rasta
@since 10/09/2013
@version P11
/*/
//------------------------------------------------------------------------
Function GCPGrdOrd( oPanel, oView, cIdGrid, cOrdGrid )
Local lOrigEdt:= cIdGrid  == 'CO3DETAIL'
Local lWhen 	:= .T.
Local oModel := FWModelActive() 

If oModel:GetOperation() == MODEL_OPERATION_VIEW
	lWhen := .F.
ElseIf lOrigEdt
	lWhen := !GCPExistW()  
EndIf

@ oPanel:nTop + 15, 5 Button "Acima" Size 37, 10 Message "Move linha para cima" Pixel Action GridMove(.T.,.T.,.F.,.F.,cIdGrid,cOrdGrid) of oPanel When lWhen //"Acima"###"Move linha para cima"
@ oPanel:nTop + 27, 5 Button "Abaixo" Size 37, 10 Message "Move linha para baixo" Pixel Action GridMove(.F.,.T.,.F.,.F.,cIdGrid,cOrdGrid) of oPanel When lWhen //"Abaixo"###"Move linha para baixo"
@ oPanel:nTop + 40, 5 Button "Inicio" Size 37, 10 Message "Move linha para inicio" Pixel Action GridMove(.F.,.T.,.T.,.F.,cIdGrid,cOrdGrid) of oPanel When lWhen //"Inicio"###"Move linha para inicio"
@ oPanel:nTop + 52, 5 Button "Final" Size 37, 10 Message "Move linha para final" Pixel Action GridMove(.F.,.T.,.F.,.T.,cIdGrid,cOrdGrid) of oPanel When lWhen //"Final"###"Move linha para final"
	
Return NIL


//------------------------------------------------------------------------
/*/{Protheus.doc} GridMove
Movimentacao da linha

@author Flavio Lopes Rasta
@since 10/09/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function GridMove( lAcima, lRefresh, lIni, lFim, cId, cSeq )
Local nFrom    := 0
Local nLine    := 0
Local nTo      := 0
Local nX       := 0
Local oGrid, oModel
Local lOrigEdt 

oModel := FwModelActive()
oGrid  := oModel:GetModel( cId )
nLine  := oGrid:GetLine()
lOrigEdt:= oModel:GetId() $ 'GCPA200|GCPA201'

If lIni
                
	If nLine == 1
		Return NIL
	EndIf
                
	For nX := nLine To 2 Step -1
		GridChange( oGrid, nX, nX-1, cId, cSeq)
	Next
                
ElseIf lFim
                
	If nLine == oGrid:Length()
		Return NIL
	EndIf
                
	For nX := nLine To oGrid:Length() - 1
		GridChange( oGrid, nX, nX+1, cId, cSeq)
	Next
                
Else
	If lAcima
		nFrom := nLine
		nTo   := nLine - 1
	Else
	nFrom := nLine
	nTo   := nLine + 1
EndIf
                
	GridChange( oGrid, nFrom, nTo, cId, cSeq)
                
EndIf

If lOrigEdt .And. oModel:GetModel("CO1MASTER"):GetValue("CO1_ETAPA") == "JP"
	A200KeepWn(oGrid)
EndIf

Return NIL



//------------------------------------------------------------------------
/*/{Protheus.doc} GridChange

Troca linha do Grid

@author Flavio Lopes Rasta
@since 10/09/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function GridChange( oGrid, nFrom, nTo, cId, cSeq )
Local cSeqAux1	:= ""
Local cSeqAux2	:= ""
Local oView		:= FwViewActive()
Local aRows		:= FwSaveRows()


If oGrid:LineShift( nFrom, nTo )
	//aRows		:= FwSaveRows()
	cSeqAux1	:= oGrid:GetValue( cSeq, nTo   )
	cSeqAux2	:= oGrid:GetValue( cSeq, nFrom )
                
	oGrid:GoLine( nTo )
	oGrid:LoadValue( cSeq, cSeqAux2 )
	oGrid:GoLine( nFrom )
	oGrid:LoadValue( cSeq, cSeqAux1 )
	FwRestRows(aRows)
	oView:Refresh(cId)
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} GCPSCS(oModel,cModProd, cModSC, cCpoNSC, cCpoISC, cModLote)
Rotina que retorna um array com as SC's Selecionadas 
Obs: Rotina retirada do GCPA100

@author Matheus Lando Raimundo
@param oModel - Modelo de dados
@param cModProd - Modelo de Produtos
@param cModProd - Modelo de SolicitaÁıes de Compra
@param cCpoNSC - Campo Numero da SolicitaÁ„o de Compra
@param cCpoISC - Campo Item da SolicitaÁ„o de Compra
@param cModLote - Modelo de Lote - Opicional
@return aSCs Vetor com as SC's
@since 22/07/2013
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCPSCS(oModel,cModProd, cModSC, cCpoNSC, cCpoISC, cModLote)
Local nI 			:= 0
Local nI2 			:= 0
Local nI3 			:= 0
Local aSCs 		:= {}
Local aSaveLines 	:= FWSaveRows()
Local oModProd 	:= oModel:GetModel(cModProd)
Local oModSC		:= oModel:GetModel(cModSC)
Local oModLote 	:= IIF(ValType(cModLote)=="C",oModel:GetModel(cModLote),)


IF ValType(cModLote)=="C"
// Por Lote
	For nI := 1 To oModLote:Length()
			oModLote:GoLine( nI )
		For nI2 := 1 To oModProd:Length()
			oModProd:GoLine( nI2 )
		  	For nI3:= 1 To oModSC:Length()
	    		oModSC:GoLine( nI3 )             
	        	aadd(aSCs, oModSC:GetValue(cCpoNSC)+oModSC:GetValue(cCpoISC))                                                                                 
	    	Next nI3
		Next nI2
	Next nI	
Else
// Por Item
	For nI := 1 To oModProd:Length()
		oModProd:GoLine( nI )
	  	For nI2:= 1 To oModSC:Length()
    		oModSC:GoLine( nI2 )             
        	aadd(aSCs, oModSC:GetValue(cCpoNSC)+oModSC:GetValue(cCpoISC))                                                                                 
    	Next nI2
	Next nI	
EndIf

FWRestRows(aSaveLines)
      
Return aSCs

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPSelSC
Tela de seleÁ„o de solicitaÁ„o de Compra
Obs: FunÁ„o Removiada GCPA002
@author alexandre.gimenez
@since 08/04/2010
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCPSelSC(cProduto,cEdital,cProcesso,aSolC,lClick, lWndManutEdit, aSCs, aProds, aHeadC1)
Local oDlg         
Local cTitulo  := "SolicitaÁıes de compra" //"SolicitaÁıes de compra"
Local nX
Local aVetor		:= {}
Local aTam			:= {}
Local aCmbItens		:= {}
Local aCmbOrdem		:= {}
Local nOpcX			:= 0
Local nCmbOp		:= 1
Local cPesq			:= Space(100)
Local cCombo		:= ""
Local aDados		:= {}
Local nNumSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_NUM"})
Local nItemSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_ITEM"})
Local nProdSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_PRODUTO"})
Local nDescrSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_DESCRI"})
Local aRet 		:= {}
Local cQuery 	:= ""
Local cAliasTmp := GetNextAlias()
Local nY		:= 0
Local lRet		:= .T.
Local aArea		:= GetArea()   
Local cQrTst, cQrOk	
Local aFilter		:= {}
Local aRetFil		:= {} 
Local aVetTst       := {}
Local aButtons		:= {}

Private oOk      	:= LoadBitmap( GetResources(), "LBOK" )
Private oNo      	:= LoadBitmap( GetResources(), "LBNO" )
Private oLbx
Private aTitulo := {}
Default lWndManutEdit := .F.
Default cProduto := ""
Default cEdital := ""
Default cProcesso := ""
Default aSolC := {}
Default lClick := .T.
Default aSCs := {}
Default aProds := {}
Default aHeadC1     := {}

aHeadC1 := CriaHeader(Nil,Nil,Nil,"SC1")

nNumSc		:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_NUM"})
nItemSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_ITEM"})
nProdSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_PRODUTO"})
nDescrSc	:= aScan(aHeadC1,{|x| Trim(x[2])=="C1_DESCRI"})

   
If Len(aSolC) <= 0

	cQuery := " SELECT * "
	cQuery += " FROM " + RetSqlTab("SC1")
	cQuery += " WHERE C1_CODED = '' "
	cQuery += " AND C1_NUMPR = '' "
	cQuery += " AND C1_QUJE = 0 "
		If Funname() != 'GCPA100' .And. Funname() != 'GCPA101'
        	cQuery += " AND SC1.C1_TPSC = '2'"
		EndIf
	cQuery += " AND C1_QUANT > 0"
	cQuery += " AND C1_RESIDUO <> 'S'"
	cQuery += " AND C1_APROV NOT IN ('R','B')"
    cQuery += " AND C1_COTACAO = '' "
                  
	If FindFunction("ALIASINDIC") .And. AliasIndic('COO')
    	cQuery += " AND NOT EXISTS (SELECT 1 FROM "+ RetSqlTab("COO")
        cQuery += " WHERE SC1.C1_NUM = COO.COO_NUMSC AND SC1.C1_ITEM = COO.COO_ITEMSC AND D_E_L_E_T_ <> '*')"
	EndIf

	cQuery += " AND " + RetSQLCond("SC1")
	cQuery := ChangeQuery(cQuery)
	IncProc("Selecionando as SolicitaÁıes de Compra...") //"Selecionando as SolicitaÁıes de Compra..."
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp)
	
	If (cAliasTmp)->(!Eof())
		TcFieldAll(cAliasTmp)
		While (cAliasTmp)->(!Eof())
			aVetor:= {}			
	        //CÛdigo para verificar se a SC j· foi selecionada - An·lise de Mercado - Matheus Lando
	        If aScan(aSCs,{|x| x == (cAliasTmp)->C1_NUM+C1_ITEM}) > 0 .Or. ;                
	               aScan(aProds,{|x| x == (cAliasTmp)->C1_PRODUTO}) > 0 
	                            
	               (cAliasTmp)->(dbSkip())                           
	               Loop
	     	EndIf
                    
			aAdd( aVetor, .F. )
						
			For nY:= 1 To Len(aHeadC1)-2
				If	SC1->(FieldPos(aHeadC1[nY,2] ) ) > 0 .And. !Empty((cAliasTmp)->( FieldGet( SC1->(FieldPos(aHeadC1[nY,2] ) ) ) ))
					aAdd( aVetor, (cAliasTmp)->( FieldGet(FieldPos(aHeadC1[nY,2] ) ) ) )
				Else
					AAdd( aVetor, CriaVar(aHeadC1[nY,2]))
				EndIf
			Next nY
				aAdd( aDados , aVetor )
			(cAliasTmp)->(dbSkip())
		End
	ElseIf !Empty(xFilial("SC1")) .And. FindFunction("MaComCent") .And. SC1->(FieldPos("C1_COMPRAC")) > 0
		If (lRet := MsgYesNo("N„o existem solicitaÁıes de licitaÁ„o nesta filial. Deseja buscar solicitaÁıes de outras filiais?")) //N„o existem solicitaÁıes de licitaÁ„o nesta filial. Deseja buscar solicitaÁıes de outras filiais?
			GCPXComCen(oLbx,cQuery,lWndManutEdit,@aDados)
	        If Len(aDados) == 0
				(cAliasTmp)->(DbCloseArea())
				lRet := .F.
			EndIf
		EndIf
	Else
		Help("",1,"GCP02SOLIC") //"N„o h· dados de solicitaÁ„o de compras"
		(cAliasTmp)->(DbCloseArea())
		lRet := .F.
	EndIf
Else
	aDados := aClone(aSolC)
EndIf

If lRet
	if Len(aDados) > 0
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Define o titulo das colunas do browse≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		aAdd( aTitulo, "" )
		aAdd( aTam, 10 )
		For nX:= 1 To Len(aHeadC1)
			If !("_WT" $ aHeadC1[nX,2])
				aAdd( aTitulo, aHeadC1[nX,1] )
				aAdd( aTam, GetTextWidth( 0, Replicate( ";", 5+Max( TamSX3( aHeadC1[nX,2] )[1], Len( aHeadC1[nX,1] ) ) ) ) )
			EndIf
		Next
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥Definicao da Dialog ≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 300,700 PIXEL
		
		//Definicao dos paineis (superior e inferiror)
		oTPane1 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,0,16,.T.,.F.)
		oTPane1:Align := CONTROL_ALIGN_TOP
		
		//Definicao dos objetos de busca
		aAdd(aCmbItens, aHeadC1[nNumSc ,  1] + " + " + aHeadC1[nItemSc ,1])
		aAdd(aCmbItens, aHeadC1[nProdSc , 1])
		aAdd(aCmbItens, aHeadC1[nDescrSc, 1])
		
		aAdd( aFilter, { 1, 'Numero da SC de  ?', Space(6), '@!', '', 'SC1', '', 40, .F. } )	// 'Numero da SC de  ?'
		aAdd( aFilter, { 1, 'Numero da SC ate ?', Space(6), '@!', '', 'SC1', '', 40, .F. } )	// 'Numero da SC ate ?'
		@ 03,03 COMBOBOX oCombo VAR cCombo ITEMS aCmbItens SIZE 100,20 ON CHANGE (nCmbOp:=oCombo:nAt) PIXEL OF oTPane1
		@ 03,105 MSGET cPesq SIZE 100,09 PIXEL OF oTPane1
		@ 03,207 BUTTON '&Buscar' SIZE 35,11 PIXEL OF oTPane1 ACTION ( oLbx:nAt := BuscaScm(aDados,cPesq,oLbx:nAt,nCmbOp,aHeadC1),oLbx:Refresh()) // '&Buscar'
		@ 03,244 BUTTON '&Filtro' SIZE 35,11 PIXEL OF oTPane1 ACTION ( If( ParamBox( aFilter, 'Filtro recursivo', @aRetFil ), GCAFilter( @aDados, aHeadC1, aRetFil, cAliasTmp ), Nil ) ) // '&Filtro'		// 'Filtro recursivo'
		
		//Definacao do MarkBrowse
		oLbx := TwBrowse():New(0,0,0,0,,aTitulo,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oLbx:Align := CONTROL_ALIGN_ALLCLIENT
		oLbx:aColSizes := aTam
		oLbx:SetArray( aDados )
		If lClick
			oLbx:bLDblClick := {|| aDados[oLbx:nAt,1] := !aDados[oLbx:nAt,1],oLbx:Refresh()}
		EndIf
		
		oLbx:bLine := GCAbLine( aDados )
		
		//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
		//≥por Icaro Queiroz em 28 de Setembro de 2010                          ≥
		//≥Faz a inversao da marcacao pelo clique no canto superior do cabecalho≥
		//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
		olbx:bheaderclick := { |x,y| If( Len( aDados )== 0, Alert( 'N„o existe dados para seleÁ„o' ), If( y == 1, GCAMarkAll( @aDados ), Nil ) ) }	// 'N„o existe dados para seleÁ„o'
		
		If FindFunction("MaComCent") .And. SC1->(FieldPos("C1_COMPRAC")) > 0
			aAdd(aButtons,{'PROJETPMS',{|| GCPXComCen(oLbx,cQuery,lWndManutEdit,@aDados)},"Compra Centralizada"}) //-- Compra Centralizada
		EndIf
				
		ACTIVATE MSDIALOG oDlg CENTER ON INIT EnchoiceBar(oDlg,{|| (oDlg:End(),nOpcX:= 1)},{||oDlg:End()},,aButtons)
	else	
		Help("",1,"GCP02SOLIC") //"N„o h· dados de solicitaÁ„o de compras"
 	   (cAliasTmp)->(DbCloseArea())
		lRet := .F.
	endif	
	
	If nOpcX == 1
		aRet := aClone(aDados)
	EndIf
	
EndIf


If Select(cAliasTmp) > 0
	(cAliasTmp)->(DbCloseArea())
EndIf

RestArea(aArea)
Return aRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥CriaHeader∫Autor  ≥Alvaro Camillo Neto ∫ Data ≥  21/02/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Cria o Aheader da getdados                                  ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GENERICO                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function CriaHeader(cCampos,cExcessao,aHeader,cAlias)
Local   lPrjCni := FindFunction("ValidaCNI") .And. ValidaCNI()
Local 	aArea		:= GetArea()   
Local   lGCP2FHEA   := iif ( lPrjCni, Existblock( 'GCP2FHEA'), .F.)
Local   lRetTst := .F., lRetProibe := .F.
Default aHeader 	:= {}
DEFAULT cCampos 	:= "" // Campos a serem conciderados
DEFAULT cExcessao	:= "" // Campos que n„o conciderados

SX3->(dbSetOrder(1))
SX3->(dbSeek(cAlias))
While SX3->(!EOF()) .And.  SX3->X3_ARQUIVO == cAlias
	If (X3USO(SX3->X3_USADO) .Or. ( AllTrim(SX3->X3_CAMPO) $ Alltrim(cCampos) )) .AND. (cNivel >= SX3->X3_NIVEL) .AND. !(AllTrim(SX3->X3_CAMPO) $ Alltrim(cExcessao)) 
	   
		if lPrjCni   
			if lGCP2FHEA
				lRetTst :=	Execblock( "GCP2FHEA", .F., .F., {cAlias, AllTrim(SX3->X3_CAMPO)} )
				if ValType(lRetTst) == "L"
					lRetProibe := lRetTst
				EndIf
		    EndIf
		    
			if !lRetProibe
				aAdd( aHeader, { AlLTrim( X3Titulo() ), ; // 01 - Titulo
				SX3->X3_CAMPO	, ;			// 02 - Campo
				SX3->X3_Picture	, ;			// 03 - Picture
				SX3->X3_TAMANHO	, ;			// 04 - Tamanho
				SX3->X3_DECIMAL	, ;			// 05 - Decimal
				SX3->X3_Valid  	, ;			// 06 - Valid
				SX3->X3_USADO  	, ;			// 07 - Usado
				SX3->X3_TIPO   	, ;			// 08 - Tipo
				SX3->X3_F3		   , ;		// 09 - F3
				SX3->X3_CONTEXT   , ;       // 10 - Contexto
				SX3->X3_CBOX	  , ; 		// 11 - ComboBox
				SX3->X3_RELACAO    } )   // 12 - Relacao
			EndIf
		Else
			aAdd( aHeader, { AlLTrim( X3Titulo() ), ; // 01 - Titulo
			SX3->X3_CAMPO	, ;			// 02 - Campo
			SX3->X3_Picture	, ;			// 03 - Picture
			SX3->X3_TAMANHO	, ;			// 04 - Tamanho
			SX3->X3_DECIMAL	, ;			// 05 - Decimal
			SX3->X3_Valid  	, ;			// 06 - Valid
			SX3->X3_USADO  	, ;			// 07 - Usado
			SX3->X3_TIPO   	, ;			// 08 - Tipo
			SX3->X3_F3		   , ;		// 09 - F3
			SX3->X3_CONTEXT   , ;       // 10 - Contexto
			SX3->X3_CBOX	  , ; 		// 11 - ComboBox
			SX3->X3_RELACAO    } )   // 12 - Relacao
		EndIf		
	Endif
	SX3->(dbSkip())
End

If cAlias # "COC"
	ADHeadRec(cAlias,aHeader)
EndIf

RestArea(aArea)
Return(aHeader)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥TcFieldAll∫Autor  ≥Alvaro Camillo Neto ∫ Data ≥  06/02/08   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Aplica o comando TcSetField em todos os campos de uma query ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                        ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function TcFieldAll(qQuery)
Local aStruQry 	:= {}
Local nI		:= 0
Local aArea		:= GetArea()
Local AAreaSX3	:= SX3->(GetArea())

SX3->(dbSetOrder(2)) //X3_CAMPO
aStruQry   := (qQuery)->(dbStruct())
For nI := 1 To Len(aStruQry)
	If SX3->(dbSeek(aStruQry[nI][1]))
		aStruQry[nI][2] := SX3->X3_TIPO
		If aStruQry[nI][2] <> "C"
			TcSetField(qQuery ,aStruQry[nI][1],aStruQry[nI][2],aStruQry[nI][3],aStruQry[nI][4])
		EndIf
	EndIf
Next nI
RestArea(AAreaSX3)
RestArea(aArea)
Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ GCAbLine ≥ Autor ≥      Icaro Queiroz    ≥ Data ≥29/09/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥	Indica o bloco de codigo da lista de campos				  ≥±±
±±≥			 ≥	@param  aData	Itens disponiveis para selecao			  ≥±±
±±≥			 ≥	@Return bMyLine	blogo de codigo da lista de campos        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ GCAFilter                                                  ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Static Function GCAbLine( aData )
Local bMyLine
Local cLine		:= ''

cLine := '{ Iif( aData[oLbx:nAt,1], oOk, oNo )'
aEval( aTitulo, { |x,y| cLine += ',aData[oLbx:nAt,' + LTrim( Str(y) ) + ']' }, 2 ); cLine += '}'

bMyLine := & ( '{|| ' + cLine + '}' )

Return( bMyLine )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥GCAMarkAll≥ Autor ≥      Icaro Queiroz    ≥ Data ≥28/09/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥ Marca ou desmarca todos os itens;	    				  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ GCAMarkAll                                                 ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function GCAMarkAll( aData )

aEval( aData, { |x| If( Empty( aData ), Nil, x[1] := !x[1] ) }, oLbx:Refresh() )

oLbx:bLine := GCAbLine( aData )
oLbx:Refresh()

Return( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPCadProd(oModel, aDados, aHeader, cAliasPrd,cAliasSC, cModFor, cAliasLt)
Rotina que carrega os Produtos das SC's.
retirada do GPCA100

@author Matheus Lando Raimundo
@param oModel  Modelo de dados
@param aDados  Matriz com as SC's
@param aHeader 
@param cAliasPrd Alias de Produto
@param cAliasSC Alias de SolicitaÁ„o de Compras
@param cModFor Modelo do Fornecedor, padr„o COP_Detail(analise de mercado)
@param CAliasLt Alias do Lote, Padr„o COQ (Analise de Mercado)
@since 22/07/2013
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCPCadProd(oModel, aDados, aHeader, cAliasPrd,cAliasSC, cModFor, cAliasLt)
Local nI    		:= 0
Local nAux  		:= 0
Local nQtde 		:= 0
Local nQtdeSegu	:= 0
Local lAddLine  	:= .T.  
Local cAjustaMod	:= IIF(cAliasPrd == "CO2","","_")            
Local oModProd 	:= oModel:GetModel(cAliasPrd+cAjustaMod+'DETAIL')
Local oModSC 		:= oModel:GetModel(cAliasSC+cAjustaMod+'DETAIL')
Local oModFor 	:= IIF(ValType(cModFor)=="C",oModel:GetModel(cModFor),oModel:GetModel('COP_DETAIL'))
Local oModLt		:= oModel:GetModel(cAliasLt+cAjustaMod+'DETAIL')
Local aSaveLines 	:= FWSaveRows()
Local cPrefProd	:= PrefixoCpo(cAliasPrd)
Local cPrefSC		:= PrefixoCpo(cAliasSC)
Local lOriEdit	:= (oModel:GetId() == 'GCPA200' .Or. oModel:GetId() == 'GCPA201')		
Local lUsaLote	:= (oModel:GetId() == 'GCPA101' .Or. oModel:GetId() == 'GCPA201')

Default aHeader  	:= {}

// desbloqueia linhas 
oModSC:SetNoInsertLine( .F. )
                  	
If (oModel:GetId() == 'GCPA100') .Or. (oModel:GetId() == 'GCPA200') .Or. ( lUsaLote .And. ;
	MsgYesNo("Os Produtos Selecionados ser„o inclusos para o Lote "  + Trim(oModLt:GetValue(cAliasLt+'_LOTE')) + ' ' ;//"Os Produtos Selecionados ser„o inclusos para o Lote "
				+ "Deseja Continuar?","Inclus„o de Produtos"))//"Deseja Continuar?"//"Inclus„o de Produtos"
	aSort(aDados,,,{|x,y| If(x[1],"0","1") < If(y[1],"0","1")})
															 
	If Len(aDados) > 0                                
		For nI := 1 to Len(aDados)
			lAddLine := .T.
			If !(aDados[nI,  1])	       
				Exit
			Else 					           
				//Primeiro roda a aglutinaÁ„o de Produtos.
				For nAux := 1 To oModProd:Length()                   
					oModProd:GoLine( nAux )

	            	//Compara o cÛdigo do Model com o cÛdigo do Vetor.
					If aDados[nI, GDFieldPos("C1_PRODUTO",aHeader) + 1] == oModProd:GetValue(cPrefProd+'_CODPRO')
						nQtde := oModProd:GetValue(cPrefProd+'_QUANT')
						nQtdeSegu := oModProd:GetValue(cPrefProd+'_QTSEGU')	         				 
            			If oModProd:IsDeleted() 
							oModProd:UnDeleteLine()
							If lOriEdit
								nQtde := GCPSumSC(oModel,'CP4DETAIL','CP4')
							Else
								nQtde := GCPSumSC(oModel,'COO_DETAIL','COO')
							EndIf	
						EndIf	                                                	
                	                                                                                                      
						//Soma as Quantidades
						oModProd:LoadValue(cPrefProd+'_QUANT', nQtde + aDados[nI, GDFieldPos("C1_QUANT",aHeader) + 1])
						oModProd:LoadValue(cPrefProd+'_QTSEGU', nQtdeSegu + aDados[nI, GDFieldPos("C1_QTSEGUM",aHeader) + 1])
	                                  
                    	//Insere a SC
						If !Empty(oModSC:GetValue(cPrefSC+'_NUMSC')) // N„o È primeira linha, ent„o inseri
							oModSC:AddLine()					          		                       				
                   	EndIf
						oModSC:SetValue(cPrefSC+'_NUMSC' , aDados[nI, GDFieldPos("C1_NUM",aHeader) + 1])                          
						oModSC:SetValue(cPrefSC+'_ITEMSC', aDados[nI, GDFieldPos("C1_ITEM",aHeader) + 1])
						lAddLine := .F.   
						//Caso esteja inserindo por Lote, Atualiza as quantidades.
						If ((oModel:GetId() == 'GCPA101') .And. (!Empty(oModFor:GetValue('COP_CODFOR'))))
							GCP101APrd(oModProd:GetValue(cPrefProd+'_CODPRO'),oModProd:GetValue(cPrefProd+'_QUANT'), @oModel)	                    
						EndIf                               
					EndIf                           
				Next nAux                                                        			                    
	          	//Caso n„o tenha aglutinado insere um produto novo.
				If lAddLine            	 	            	           	 	   
					oModProd:GoLine( oModProd:Length() )
					If !Empty(oModProd:GetValue(cPrefProd+'_CODPRO'))
						oModProd:AddLine()
					EndIf
					oModProd:SetValue(cPrefProd+'_CODPRO'	, aDados[nI, GDFieldPos("C1_PRODUTO",aHeader) + 1])   
					oModProd:SetValue(cPrefProd+'_DESCR' 	, aDados[nI, GDFieldPos("C1_DESCRI",aHeader) + 1])  
					oModProd:LoadValue(cPrefProd+'_QUANT'	, aDados[nI, GDFieldPos("C1_QUANT",aHeader) + 1])
					oModProd:SetValue(cPrefProd+'_UM'    	, aDados[nI, GDFieldPos("C1_UM",aHeader) + 1])
					oModProd:LoadValue(cPrefProd+'_QTSEGU' 	, aDados[nI, GDFieldPos("C1_QTSEGUM",aHeader) + 1])
					oModProd:SetValue(cPrefProd+'_SEGUM'    , aDados[nI, GDFieldPos("C1_SEGUM",aHeader) + 1])
					
					If !lOriEdit
						oModProd:SetValue('CON_METODO' , '1')
					EndIf
						
					//Insere a SC                                        							
				 	If !Empty(oModSC:GetValue(cPrefSC+'_NUMSC')) // N„o È primeira linha, ent„o inseri
						oModSC:AddLine()					          		                       				
                 	EndIf												                															                                                 	              
	              
					oModSC:SetValue(cPrefSC+'_NUMSC'  , aDados[nI, GDFieldPos("C1_NUM",aHeader) + 1])                         
	              oModSC:SetValue(cPrefSC+'_ITEMSC' , aDados[nI, GDFieldPos("C1_ITEM",aHeader) + 1])                
	              	                
					//Caso esteja incluindo um produto novo, adiciona na composiÁ„o do Lote
					If ((lUsalote) .And. !lOriEdit .And. (!Empty(oModFor:GetValue('COP_CODFOR'))))
						GCP101Load()
					EndIf	               
				EndIf                                                                                        	        	        	       
			EndIf	        	        	
		Next nI      	  
	EndIf
EndIf
oModProd:GoLine(1)

// volta bloqueio de linhas
oModSC:SetNoInsertLine( .T. )

//Recalcular o Lote
If lUsaLote .And. lOriEdit
	GCP201CVLT()
ElseIf lUsaLote .And. !lOriEdit 
	GCP101CVLT()
EndIf
FWRestRows(aSaveLines)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPSldPrd()
Valida se a quantidade informada È igual ou maior a quantidade a soma das SC

@author alexandre.gimenez
@since 12/09/2013
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCPSldPrd()
Local oModel 	:= FWModelActive()
Local lOriEdit:= (oModel:GetId() == 'GCPA200' .Or. oModel:GetId() == 'GCPA201') //Originaria de Edital
Local lret		:= .T.
local nInf		:= &(ReadVar())
Local nSum		:= 0
Local lCopyEdt:= IsInCallStack("GCP200Cpy")

If !lCopyEdt
	If lOriEdit
		nSum := GCPSumSC(oModel,'CP4DETAIL','CP4')
		lRet := nInf >= nSum	
	Else
		nSum := GCPSumSC(oModel,'COO_DETAIL','COO')
		lRet := nInf >= nSum
		If lRet
			//Recalcula valor total dos fornecedores
			GCPAllForn()
		EndIf	
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPSumSC(oModel,cModSC,cAliasSC)
Rotina que retorna a quantidade somada das solicitaÁıes de compra n„o deletadas.

@author alexandre.gimenez
@param oModel Modelo de dados
@param oModSC Modelo de SolicitaÁ„o de Compra
@param cAliasSC Alias da SolicitaÁ„o de Compra
@since 12/09/2013
@version 1.1
/*/
//-------------------------------------------------------------------
Function GCPSumSC(oModel,cModSC,cAliasSC)
Local oModSC 	:= oModel:GetModel(cModSC)
Local cPrefSC	:= PrefixoCpo(cAliasSC)
Local nX		:= 0
Local nRet		:= 0
Local aSaveLines 	:= FWSaveRows()

//Posiciona o registro na SC1 para recuperar a quantidade da SC.
SC1->(dbSetOrder(1))
For Nx := 1 to oModSC:Length()
	oModSC:GoLine( Nx )
	If !oModSC:IsDeleted() 
		If SC1-> (dbSeek(xFilial('SC1')+oModSC:GetValue(cPrefSC+'_NUMSC')+oModSC:GetValue(cPrefSC+'_ITEMSC')))
			nRet := SC1->C1_QUANT 
		EndIf
	EndIf
Next Nx
FWRestRows(aSaveLines)
Return nRet

//-------------------------------------------------------------------
/*{Protheus.doc} GCPXGrvCOW
Inicializa a pasta Edital x Check-List 

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPXGrvCOW(cCodEdt,cNumPro,cRegra,cModali,cRevisa)
Local cChkLst	:= ""
Local cEtapa	:= ""
                                                               

//-- Checklist
//-- O checklist nao eh obrigatorio
//-- CP1_FILIAL + CP1_REGRA + CP1_MODALI + CP1_ETAPA + CP1_CHECK
CP1->(DbSetOrder(1))
If	CP1->(DbSeek(xFilial("CP1")+cRegra+cModali))
	//-- Check-List
	//-- CP1_FILIAL + CP1_REGRA + CP1_MODALI + CP1_ETAPA + CP1_CHECK
	While CP1->( !Eof() .And. CP1->CP1_FILIAL + CP1->CP1_REGRA + CP1->CP1_MODALI == xFilial("CP1") + cRegra + cModali )
		cChkLst := CP1->CP1_CHECK
		cEtapa	:= CP1->CP1_ETAPA
		If !CP1->CP1_USADO
			CP1->(DbSkip())
			Loop
		EndIf
		//-- COW_FILIAL+COW_CODEDT+COW_NUMPRO+COW_REVISA+COW_ETAPA+COW_CHKLT+COW_CHKIT                                                                                       
		COW->(DbSetOrder(1))
		If	! COW->(DbSeek(xFilial("COW")+cCodEdt+cNumPro+cRevisa+cEtapa+cChkLst))
			//-- COX_FILIAL + COX_CODIGO + COX_ITEM
			COX->(DbSetOrder(1))
			If	COX->(DbSeek(xFilial("COX")+cChkLst))
				While COX->( ! Eof() .And. COX->COX_FILIAL+COX->COX_CODIGO == xFilial("COX") + cChkLst )
					RecLock("COW",.T.)
					COW->COW_FILIAL	:= xFilial("COW")
					COW->COW_CODEDT	:= cCodEdt
					COW->COW_NUMPRO	:= cNumPro
					COW->COW_REVISA	:= cRevisa
					COW->COW_ETAPA	:= cEtapa
					COW->COW_CHKLT	:= cChkLst
					COW->COW_CHKIT	:= COX->COX_ITEM
					COW->COW_DESC	:= COX->COX_DESC
					COW->COW_PROPRI	:= COX->COX_PROPRI
					COW->COW_COND	:= COX->COX_COND
					COW->COW_OBRIGA	:= COX->COX_OBRIGA
					COW->COW_DPSLEG	:= COX->COX_DPSLEG
					COW->COW_CHKOK	:= .F.
					COW->COW_DESCDE	:= COX->COX_DESCDE

					MsUnLock()
					COX->(DbSkip())
				EndDo
			EndIf
		EndIf
		CP1->(DbSkip())
	EndDo
EndIf
Return
//-------------------------------------------------------------------
/*{Protheus.doc} GCPXGrvCP2
Gera a tabela CP2 - Edital X Etapa de Licitacao com base na tabela CP0

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPXGrvCP2(cCodEdt,cNumPro,cRevisa,cRegra,cModali,cEtapa)
Local lRet	:= .T.
Default cEtapa := ""

CP0->(DbSetOrder(1))
lRet := CP0->(DbSeek(xFilial("CP0")+cRegra+cModali))
	
If	lRet
	//-- CP2_FILIAL+CP2_CODEDT+CP2_NUMPRO+CP2_REVISA+CP2_ETAPA
	CP2->(DbSetOrder(1))
	lRet := CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa))
		
	If	! lRet
		lRet := .T.
		//-- Se nao encontrar Edital x Etapa de Licitacao, sera gerado o CP2 
		//-- CP0_FILIAL + CP0_REGRA + CP0_MODALI + CP0_ETAPA
		While CP0->( !Eof() .And. CP0->CP0_FILIAL + CP0->CP0_REGRA + CP0->CP0_MODALI == xFilial("CP0") + cRegra + cModali )
					
			RecLock("CP2",.T.)
			CP2->CP2_FILIAL := xFilial("CP2")
			CP2->CP2_CODEDT := cCodEdt
			CP2->CP2_NUMPRO := cNumPro
			CP2->CP2_REVISA := cRevisa
			CP2->CP2_ETAPA	:= CP0->CP0_ETAPA
			CP2->CP2_CONDIC	:= CP0->CP0_CONDIC
			CP2->CP2_PROXIV	:= CP0->CP0_PROXIV
			CP2->CP2_PROXIF	:= CP0->CP0_PROXIF
			CP2->CP2_ETPANT := CP0->CP0_ETPANT
			CP2->(MsUnLock())
		
			CP0->(DbSkip())
		EndDo
		
	EndIf
		
EndIf
		
Return(lRet)

//-------------------------------------------------------------------
/*{Protheus.doc} GCPXGerPed
Programa para gerar os pedidos de compra do Edital  

@author Leandro.Moura
@since 17/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPXGerPed()

Local aArea		:= GetArea()
Local aResiduos 	:= {}
Local aParam    	:= {}
Local aRetParam 	:= {}
Local aDados    	:= {}
Local aRatCTB		:= {}
Local aRatAux		:= {}
Local aCTBEnt		:= If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local cFileLog  	:= ""
Local cPath     	:= ""
Local cCondPag  	:= ""
Local cTes      	:= ""
Local cFornec   	:= ""
Local cLoja     	:= ""
Local cCodpro   	:= ""
Local cLote		:= ""
Local cCodEdt   	:= ""
Local cNumProc  	:= ""
Local cFilEnt		:= ""
Local cQuebra   	:= ""
Local cNumPed   	:= ""
Local cPedidos  	:= ""
Local cNumSC 		:= ""
Local cItemSC 	:= ""
Local cFilBkp		:= cFilAnt
Local cFilPC		:= xFilial("SC7")
Local cCadastro 	:= STR0034 //-- Pedido de Compra
Local cSep      	:= STR0035 //-- Pedidos de Compra Gerados:
Local cObs      	:= STR0036+Alltrim(CO1->CO1_CODEDT) //-- Ref. Edital
Local nItem		:= 1
Local nCampos		:= 0
Local nQuant    	:= 0
Local nVlUnit   	:= 0
Local nX			:= 0
Local nY			:= 0
Local lRet      	:= .F.                               
Local cTpCto  	:= ''
Local cQuery 		:= ""
Local nIndxItens	:= 1
Local cAliasNw 	:= "TRB_SC1"
Local lRatItens	:= SuperGetMV("MV_GCPRATP",.F.,.F.)	//-- Rateio do pedido por edital
Local cGCPFiAP	:= SuperGetMV("MV_GCPFIAP",.F.,"C")		//-- Filial que administrara o pedido de compra
Local aPedAux		:= {} 
Local aPedCom		:= {} 
Local nPosPC		:= 0
Local lHlpSld		:= .T.
Local aAreaCO3	:= CO3->(GetArea())
Local dDtEntreg	:= CTOD("  /  /  ")

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.

If	CO1->CO1_COPC == "1"
    MsgAlert(STR0037)						//"Este edital originou a geraÁ„o de um Contrato, e n„o pode ser substituido para uma PC"
	lRet := .F.
Else
	lRet := .T.
EndIf

If	lRet
	//-- Retorna array com os fornecedores e dados dos pedidos a gerar
	MsgRun(STR0038,,{|| aDados := GCPXPedCV()}) //"Verificando ganhadores..."
	If	Len(aDados) == 0
		lRet := .F.
	Endif	
EndIf

If	lRet
	//-- Solicita condicao de pagamento e tes para geracao do pedido de compra
	aPedCom := {}
	For nX := 1 To Len(aDados)
		lRet := .T.
		cFilEnt := xFilial("SC7",If(Empty(aDados[nX,14]),cFilAnt,aDados[nX,14]))
		//-- Formato do vetor aPedAux
		//-- [01] = Fornecedor
		//-- [02] = Loja
		//-- [03] = Filial de Entrega
		//-- [04] = Condicao de Pagamento
		//-- [05] = TES
		nPosPC := ASCan(aPedAux,{|x| x[1]+x[2]+x[3]==aDados[nX,1]+aDados[nX,2]+cFilEnt })
		
		If	nPosPC > 0
			cCondPag := aPedAux[nPosPC,4]
			cTes     := aPedAux[nPosPC,5]
		Else
					
			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Busca cond. pgto do fornecedor≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			SA2->(dbSetOrder(1))
			If SA2->( dbSeek( xFilial("SA2")+aDados[nX,1]+aDados[nX,2]) ) .AND. !Empty(SA2->A2_COND)

				cCondPag := SA2->A2_COND
				AAdd(aPedAux,{aDados[nX,1],aDados[nX,2],cFilEnt,cCondPag,cTes})

			Else
		        lRet := .F.
		        MsgAlert(STR0043) //"Deve ser cadastrada uma condicao de pagamento para o fornecedor ganhador. O pedido n„o ser· gerado."
			EndIf
			
		EndIf
		
		If	lRet
			AAdd(aPedCom,{cCondPag,cTes})
		Else
			Exit
		EndIf
		
	Next

EndIf

//Verifica se È processo remanescente, busca o saldo do pedido de venda
If	lRet .And. CO1->CO1_REMAN        
	aResiduos := GCPLimpRes(CO1->CO1_COPC,aDados)
	lRet      := Iif(Empty(aResiduos),.F.,aResiduos[1,1])
EndIf

If	!lRet .And. CO1->CO1_COPC == "2" .And. lHlpSld
    //MsgAlert(STR0042)						//"Existe Pedido de Compra em aberto, dever· encerra-lo para gerar o remanescente"
	lRet := .F.
EndIf

DbSelectArea('CO3')
CO3->(DbSetOrder(1))
CO3->(DbGoTop())

//-- gera pedido para os primeiros colocados de cada produto
If	lRet .And. (CO1->CO1_COPC == "2" .Or. CO1->CO1_COPC == "3" .Or. CO1->CO1_COPC == " ")

	Begin Transaction

	For nX := 1 To Len(aDados)			
		cFornec := aDados[nX,1]
		cLoja   := aDados[nX,2]
		cCodpro := aDados[nX,3]
		cLote	 := aDados[nX,15]
		nQuant  := aDados[nX,4]
		nVlUnit := aDados[nX,5]
		cCodEdt := aDados[nX,6]
		cNumProc:= aDados[nX,7]    
		cFilEnt := xFilial("SC7",If(Empty(aDados[nX,14]),cFilAnt,aDados[nX,14]))
		cCondPag:= aPedCom[nX,1]
		cTes	:= aPedCom[nX,2]
			
    	// Posiciona no Edital
		CO1->(dbSetOrder(1))
		CO1->(MsSeek(xFilial("CO1")+cCodEdt+cNumProc))					

		If (cGCPFiAP := SuperGetMV("MV_GCPFIAP")) == "E"
			cFilPC := xFilial("SC7",cFilEnt)
		EndIf
			
		// Posiciona no Produto
		SB1->(dbSetOrder(1))
		If !SB1->(MsSeek(xFilial("SB1",cFilPC)+cCodPro))
			cGCPFiAP := "C"
		EndIf
	
		// Posiciona no SA2
		SA2->(dbSetOrder(1))
		If !SA2->(MsSeek(xFilial("SA2",cFilPC)+cFornec+cLoja))
			cGCPFiAP := "C"
		EndIf
		
		// Posiciona no particante
		dDtEntreg	:= CTOD("  /  /  ")
		If CO3->(MsSeek(xFilial('CO3')+cCodEdt+cNumProc+cCodPro+'2'+cFornec+cLoja))
			dDtEntreg	:= CO3->CO3_PRZENT
		Elseif CO3->(MsSeek(xFilial('CO3')+cCodEdt+cNumProc+cCodPro))
			While CO3->(!Eof()) .And. ;
			xFilial('CO3')+cCodEdt+cNumProc+cCodPro == CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO
				If CO3->(CO3_TIPO) == '1' .And. Posicione('CO6',1,xFilial('CO6')+CO3->CO3_CODIGO+CO3->CO3_LOJA,'CO6_FORNEC') == cFornec
					dDtEntreg	:= CO3->CO3_PRZENT
					Exit
				Endif
				CO3->(dbSkip())
			EndDo
		Endif
		
		// Verifica se ha data de entrega do participante
		dDtEntreg := Iif(!Empty(dDtEntreg),dDtEntreg,dDataBase)
			
		If cGCPFiAP == "C"
			cFilPC := xFilial("SC7")
		EndIf
	
		If cFilPC+cFornec+cLoja+cFilEnt <> cQuebra
			cQuebra := cFilPC+cFornec+cLoja+cFilEnt
				
			//-- Se filial administradora do PC for a solicitante, troca filial
			If cGCPFiAP == "E" .And. PadR(cFilAnt,Len(AllTrim(cFilEnt))) # AllTrim(cFilEnt)
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(cFilEnt)))
				cFilAnt := FWCodFil()
			EndIf			
			
			//-- Preenche cabecalho
			aCab    := {}
	
			AAdd(aCab,{"C7_EMISSAO", dDataBase			,NIL})
			AAdd(aCab,{"C7_FORNECE", cFornec   			,NIL})
			AAdd(aCab,{"C7_LOJA"   , cLoja      		,NIL})
			AAdd(aCab,{"C7_CONTATO", SA2->A2_CONTATO	,NIL})
			AAdd(aCab,{"C7_COND"   , cCondPag   		,NIL})
			AAdd(aCab,{"C7_FILENT" , cFilEnt     		,NIL})
		
			aItens := {}
			aRatCTB	:= {}
	    Endif
	    	
		cC7Item := StrZero(nItem,TamSX3("C7_ITEM")[1])

		//Verifica se È processo remanescente, busca o saldo do pedido de compra  
		If CO1->CO1_REMAN
			nPos := aScan(aResiduos,{|x| x[2] == cCodPro .And. If(!Empty(aDados[nX,12]),x[4] == aDados[nX,12]+aDados[nX,13],.T.)})
			If Empty(nPos) //-- Se nao tem saldo para remanescente, pula
				nQuant := 0
			Else
				nQuant := aResiduos[nPos,3]
			EndIf
		EndIf
		
		
		If	nQuant > 0
			//-- Preenche itens
			aAdd(aItens,{})
			aAdd(aTail(aItens), {"C7_ITEM"		, cC7Item  		, Nil} ) 
			aAdd(aTail(aItens), {"C7_PRODUTO"	, cCodPro		, Nil} ) 
			aAdd(aTail(aItens), {"C7_FISCORI"	, xFilial("SC7",cFilBkp), Nil} )
			aAdd(aTail(aItens), {"C7_NUMSC"		, aDados[nX,12]	, NIL} )
			aAdd(aTail(aItens), {"C7_ITEMSC"	, aDados[nX,13]	, NIL} )
			aAdd(aTail(aItens), {"C7_QUANT"		, nQuant		, Nil} ) 
			aAdd(aTail(aItens), {"C7_PRECO"		, nVlUnit		, Nil} ) 
			aAdd(aTail(aItens), {"C7_DATPRF"	, dDtEntreg	, Nil} ) 
			aAdd(aTail(aItens), {"C7_TES"		, cTes			, Nil} ) 
			aAdd(aTail(aItens), {"C7_FLUXO"		, "S"			, Nil} ) 
			aAdd(aTail(aItens), {"C7_OBS"		, cObs			, Nil} ) 
			aAdd(aTail(aItens), {"C7_LOCAL"		, SB1->B1_LOCPAD, Nil} ) 
			aAdd(aTail(aItens), {"C7_CODED"		, cCodEdt		, Nil} )	
			aAdd(aTail(aItens), {"C7_NUMPR" 	, cNumProc		, Nil} ) 
			aAdd(aTail(aItens), {"C7_CC"		, aDados[nX,8]	, Nil} )
			aAdd(aTail(aItens), {"C7_CONTA"		, aDados[nX,9]	, Nil} )
			aAdd(aTail(aItens), {"C7_ITEMCTA"	, aDados[nX,10] , Nil} )
			aAdd(aTail(aItens), {"C7_CLVL"		, aDados[nX,11]	, Nil} )
			aAdd(aTail(aItens), {"C7_GCPLT"	, cLote	, Nil} )
			For nY := 1 To Len(aCTBEnt)
				If Len(aDados[nX])>15 .And. SC7->(FieldPos("C7_EC" +aCTBEnt[nY] +"CR")) > 0 
					aAdd(aTail(aItens),{"C7_EC"+aCTBEnt[nY]+"CR", aDados[nX,14 + (nY * 2)],Nil})
					aAdd(aTail(aItens),{"C7_EC"+aCTBEnt[nY]+"DB", aDados[nX,15 + (nY * 2)],Nil})   
				EndIf
			Next nY
			
			If lRatItens .And. Len(aDados[nX]) > 7 .And. AliasInDic("SCH") .And. !Empty(aRatAux := GCPA011RAT(cC7Item,cCodPro))
				aTail(aItens)[aScan(aTail(aItens),{|x| x[1] == "C7_CC"}),2] := CriaVar("C7_CC",.F.)
				aAdd(aRatCTB,{cC7Item,aRatAux})
			EndIf
			
			nItem	+= 1
		EndIf
			
		//-- Se ainda a itens a gerar, avalia a quebra de acordo com a filial de adm do pedido
		If nX < Len(aDados)
			If (cGCPFiAP := SuperGetMV("MV_GCPFIAP")) == "E"
				cFilPC := xFilial("SC7",If(Empty(aDados[nX+1,14]),cFilAnt,aDados[nX+1,14]))
			EndIf
				
			// Posiciona no Produto
			SB1->(dbSetOrder(1))
			If !SB1->(MsSeek(xFilial("SB1",cFilPC)+aDados[nX+1,3]))
				cGCPFiAP := "C"
			EndIf
		
			// Posiciona no SA2
			SA2->(dbSetOrder(1))
			If !SA2->(MsSeek(xFilial("SA2",cFilPC)+aDados[nX+1,1]+aDados[nX+1,2]))
				cGCPFiAP := "C"
			EndIf
				
			If cGCPFiAP == "C"
				cFilPC := xFilial("SC7",cFilBkp)
			EndIf
		EndIf
		
		If nX == Len(aDados) .Or. cFilPC+aDados[nX+1,1]+aDados[nX+1,2]+xFilial("SC7",If(Empty(aDados[nX+1,14]),cFilAnt,aDados[nX+1,14])) <> cQuebra
			If cGCPFiAP == "E" .And. Substr(cQuebra,1,FwSizeFilial()) # cFilAnt
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(Substr(cQuebra,1,FwSizeFilial()))))
				cFilAnt := FWCodFil()
			EndIf
			nItem	:= 1                                       
	        //⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	        //≥ Ponto de entrada para tratamento de campos ≥
    	    //≥ especificos na geracao do pedido de compra ≥
        	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	        If	ExistBlock("GCP011PED")
	            aRet := ExecBlock("GCP011PED",.f.,.f.,{aCab,aItens,aRatCTB})    
				If	Valtype(aRet) == "A"
					aCab := aRet[1]
					aItens := aRet[2]
					aRatCTB := aRet[3]
				EndIf
	        EndIf				
			lMsErroAuto := .F.
			lMsHelpAuto := .T.
			MsgRun(STR0044,, {||MSExecAuto({|v,x,y,z,w,a| MATA120(v,x,y,z,w,a)},1,aCab,aItens,3,.F.,aRatCTB)}) //"Gerando Pedido de Compra"
		      
			
			If lMsErroAuto
				DisarmTransaction()
				lMsErroAuto := .F.
				lRet := .F.
			Else
				cPedidos += cSep + cNumPed
				cSep := ","	
			Endif
		EndIf
		//-- Restaura filial
		If cFilAnt # cFilBkp
			SM0->(dbSetOrder(1))
			SM0->(dbSeek(cEmpAnt+cFilBkp))
			cFilAnt := FWCodFil()
		EndIf
	Next nX

	End Transaction
EndIf

cFileLog := NomeAutoLog()

If !Empty(cFileLog) .And. !lRet
	MostraErro(cPath,cFileLog)
	Help(" ",1,"GCP11EDT")//"N„o foi possÌvel gerar o pedido para o Edital "
Endif

RestArea(aAreaCO3)
RestArea(aArea)

Return({lRet,cPedidos})
//
function aR()

Return aRetorno

//-------------------------------------------------------------------
/*{Protheus.doc} GCPXGerCt
Programa para gerar os pedidos de compra do Edital  

@author Leandro.Moura
@since 17/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPXGerCt(oModel)

Local aParam    	:= {}
Local aRet      	:= {}
Local aDados    	:= {}
Local aLogReg   	:= {}
Local aNumCtr		:= {}
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->(GetArea())
Local aCTBEnt   	:= If(FindFunction("CTBEntArr"),CTBEntArr(),{})
//Local aRetorno 	:= {}
Local aCtrRev  	:= {}
Local aArea2 		:= {}
Local cTit1		:= ""
Local cQuebra   	:= ""
Local cPartic   	:= ""
Local cLoja     	:= ""
Local cCodProLt  	:= ""
Local cCodEdt   	:= ""
Local cNumProc  	:= ""
Local cContrato 	:= ""
Local cNumContr 	:= ""
Local cCondPgto 	:= ""
Local cItemCto	:= ""
Local cFilEnt		:= ""
Local cFilBkp		:= cFilAnt
Local cAcao  	  	:= "1"
Local cFilSC1		:= xFilial("SC1")
Local lRet   	  	:= .T.
Local lEncontrou 	:= .T.
Local lHlpSld  	:= .T.
Local nQuant    	:= 0
Local nVlUnit   	:= 0
Local nY        	:= 0
Local nX        	:= 0
Local nPosNCtr  	:= 0

Local cLoteAnt	:= ""
Local lLote := (CO1->CO1_AVAL == '2')
Local oModel300 	:= Nil
Local oModelCN9	:= Nil
Local oModelCNA	:= Nil
Local oModelCNB	:= Nil

Static aRetorno 	:= {}

Private lRevisad 	:= .F.
Private nRevRtp	:= 0
Private aHdFor	:= {}
Private aItFor	:= {}
Private cContra	:= ""

If	lRet
	//-- chama funcao para criar os fornecedores a partir dos participantes. Retorna array com os fornecedores
	MsgRun("Verificando ganhadores...",,{|| aDados := GCPXPedCV()})
	If	Len(aDados) == 0
		lRet := .F.
	Endif	
EndIf

If	lRet
	//Abertura das Tabelas de Contrato
	DbSelectArea("CN9")
	DbSetOrder(1)
	
	DbSelectArea("CNA")
	DbSetOrder(1)
	                 
	DbSelectArea("CNB")
	DbSetOrder(1)
	
	DbSelectArea("CNC")
	DbSetOrder(1)
	
	DbSelectArea("CNN")
	DbSetOrder(1)

EndIf


//Verifica se È processo remanescente, busca o saldo do contrato
If lRet .And. CO1->CO1_REMAN        
	aRetorno := GCPLimpRes(CO1->CO1_COPC,aDados)
	lRet     := Iif(Empty(aRetorno),.F.,aRetorno[1,1])
Endif	

If	!lRet .And. CO1->CO1_COPC == "1" .And. lHlpSld          
	MsgAlert("Existe Contrato em aberto, dever· encerra-lo para gerar o remanescente")
	lRet := .F.
EndIf

If lRet .And. (CO1->CO1_COPC == "1" .Or. CO1->CO1_COPC == " ")
	
	Begin Transaction
	//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
	//≥Informa que esta incluindo um contrato≥
	//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
	INCLUI := .T.
	
	For nY := 1 To Len(aDados)
		
		cPartic 	:= aDados[nY,1]
		cLoja   	:= aDados[nY,2]
		cCodProLt 	:= aDados[nY,3]
		nQuant    	:= aDados[nY,4]
		nVlUnit	:= aDados[nY,5]
		cCodEdt	:= aDados[nY,6]
		cNumProc	:= aDados[nY,7]
		//cLote		:= aDados[nY,8]
		
		//Verificar se a aÁ„o È 1 ou 4 e se o lote È o mesmo ainda
		If lLote .And. (cLoteAnt == cCodProLt) .And. (cAcao $ '1|4') 
			Loop
		Else
			cLoteAnt := cCodProLt 	
		EndIf
	
		//Verifica se È processo remanescente, busca o saldo do contrato
		If CO1->CO1_REMAN
			If lLote
				nPosNCtr := aScan(aRetorno,{|x| x[8] == cCodProLt .And. If(!Empty(aDados[nY,12]),x[4] == aDados[nY,12]+aDados[nY,13],.T.)})
			Else
				nPosNCtr := aScan(aRetorno,{|x| x[2] == cCodProLt .And. If(!Empty(aDados[nY,12]),x[4] == aDados[nY,12]+aDados[nY,13],.T.)})
			EndIf
			If Empty(nPosNCtr) .Or. Empty(aRetorno[nPosNCtr,3]) //-- Se nao tem saldo para remanescente, pula
				nQuant := 0
			Else
				nQuant := aRetorno[nPosNCtr,3]
			EndIf
			//-- 1. se remanescente de todos os produtos do contrato
			//-- se o contrato estiver em elaboracao - estorna o contrato atual e gera novo contrato
			//-- caso contrario                      - gera revisao de troca do fornecedor

			//-- 2. se remanescente parcial
			//-- se o contrato estiver em elaboracao - retira do contrato os produtos(CNB) marcados no remanescente e altera os valores direto no CN9 e CNA
			//-- caso contratio                      - gera revisao
			If	nQuant > 0
				CNB->(DbGoTo(aRetorno[nPosNCtr,5])) //RecNo da CNB
				
				
				CN9->(DbGoTo(aRetorno[nPosNCtr,7])) //RecNo da CN9
				//-- remanescente de todos os itens do contrato
				If	GCPXCTR(CNB->CNB_CONTRA,CNB->CNB_REVISA,CNB->CNB_NUMERO,aRetorno)
					If	aRetorno[nPosNCtr,6] == "02"			//-- Contrato em elaboracao
						cAcao := "1"	//-- estorna o contrato atual e gera novo contrato
					Else
						cAcao := "4"	//-- gera revisao de troca do fornecedor
					EndIf
				//-- remanescente parcial do contrato
				Else
					If	aRetorno[nPosNCtr,6] == "02"			//-- Contrato em elaboracao
						cAcao := "3"	//-- retira do contrato os produtos(CNB) marcados no remanescente e altera os valores direto no CN9 e CNA
					Else
						cAcao := "2"	//-- gera revisao e gera novo contrato
					EndIf
				EndIf

				//-- Estorna o contrato atual que esta em elaboracao e gera novo contrato
				If	cAcao=="1" .And. AScan(aCtrRev,{|x| x[1]+x[2]==CNB->CNB_CONTRA+CNB->CNB_REVISA})==0
					AAdd(aCtrRev,{CNB->CNB_CONTRA,CNB->CNB_REVISA})

					oModel300 := FWLoadModel('CNTA300')
					oModel300:SetOperation(5)
					
					CN9->(DbGoTo(aRetorno[nPosNCtr,7]))
					
					If oModel300:Activate() 
						If oModel300:VldData() 
							oModel300:CommitData()
						EndIf
					EndIf
				EndIf

				//-- gera revisao
				If	cAcao=="2" .And. AScan(aCtrRev,{|x| x[1]+x[2]==CNB->CNB_CONTRA+CNB->CNB_REVISA})==0
					AAdd(aCtrRev,{CNB->CNB_CONTRA,CNB->CNB_REVISA})
					//-- Aditivo de contrato
					CN140GerRev(CNB->CNB_CONTRA,CNB->CNB_REVISA,GetMV("MV_REMADT"),"Processo Remanescente",      ,       ,dDataBase,      ,      ,     ,         ,     ,        ,         ,         ,         ,         ,      ,.F.    ,       ,aDados)
				EndIf
					
				//-- Retira do contrato os produtos marcados no remanescente
				If	cAcao=="3"

					CN9->(DbGoTo(aRetorno[nPosNCtr,7]))
					CNA->(DbSetOrder(1))
					If	CNA->(DbSeek(xFilial("CNA")+CNB->CNB_CONTRA+CNB->CNB_REVISA+CNB->CNB_NUMERO))

						oModel300 := FWLoadModel('CNTA300')
						oModel300:SetOperation(4)
						
						If oModel300:Activate() 
							If oModel300:VldData()
								//deletar o produto - DeleteLine
								oModelCNA := oModel300:GetModel('CNADETAIL')
								oModelCNB := oModel300:GetModel('CNBDETAIL')
								CNTA300BlMd(oModelCNA, .F.)
								CNTA300BlMd(oModelCNB, .F.)
								For nX := 1 to oModelCNB:Length()
									oModelCNB:Goline(nX)
									lEncontrou := If(lLote, oModelCNB:GetValue('CNB_GCPLT') == cCodProLt, oModelCNB:GetValue('CNB_PRODUT') == cCodProLt)
									If lEncontrou
										lRet := oModelCNB:DeleteLine()
									EndIf
								Next nX
								oModel300:CommitData()
								CNTA300BlMd(oModelCNA, .T.)
								CNTA300BlMd(oModelCNB, .T.)
							EndIf
						EndIf

					EndIf

				EndIf
					
				//-- Marca o contrato como cancelado e gera outro
				If	cAcao=="4"
					CN9->(DbGoTo(aRetorno[nPosNCtr,7]))
					RecLock("CN9",.F.)
					CN9-> CN9_SITUAC:= '01'
					CN9->(MsUnLock())
				EndIf

			EndIf
			
		EndIf	
	
	Next nY   
			
	//GeraÁ„o efetiva dos contratos
	If CO1->CO1_AVAL == '1'
		lRet := GCP200Ctrs(oModel)
	Else
		lRet := GCP201Ctrs(oModel)
	EndIf

	If	ExistBlock("GCP13GRV")
		ExecBlock("GCP13GRV",.F.,.F.,{aLogReg})
	EndIf
	
	End Transaction
	
EndIf

RestArea(aArea)
Return({lRet,cContrato})

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ LancaPCO ∫Autor  ≥ Andre Anjos		 ∫ Data ≥  07/01/13   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Encapsulamento da PCODetLan para tratar o novo parametro   ∫±±
±±∫          ≥ MV_CFILPCO.                                                ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function LancaPCO(cProcesso,cItem,cPrograma,lDeleta,cFilEnt)
Local aArea		:= GetArea()
Local aAreaSM0  := SM0->(GetArea())
Local lPCOFilen := SuperGetMV("MV_CFILPCO",.F.,.F.)
Local cFilBkp	:= cFilAnt

Default lDeleta := .F.

If lPCOFilen
	SM0->(dbSetOrder(1))
	SM0->(dbSeek(cEmpAnt+AllTrim(cFilEnt)))
	cFilAnt := FWCodFil()
EndIf

PcoDetLan(cProcesso,cItem,cPrograma,lDeleta)

SM0->(RestArea(aAreaSM0))
cFilAnt := cFilBkp
RestArea(aArea)
Return       

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPXCTR 
Analisa o contrato para saber se o processo remanescente esta sendo realizado em todos os itens ou parcial

@author Alex Egydio
@since 06/05/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Static Function GCPXCTR(cContrat,cRevisa,cPlanilha,aRetorno)
Local aAreaAnt := GetArea()
Local aAreaCNB := CNB->(GetArea())
Local cSeek    := ""
Local lRet := .T.

CNB->(DbSetOrder(1))
If	CNB->(DbSeek(cSeek:=xFilial("CNB")+cContrat+cRevisa+cPlanilha))
	While CNB->(CNB->CNB_FILIAL+CNB->CNB_CONTRA+CNB->CNB_REVISA+CNB->CNB_NUMERO==cSeek)
		//-- Nao achou o produto no vetor aretorno, entao esta fazendo o processo remanescente parcial do contrato
		If	AScan(aRetorno,{|x| x[2]==CNB->CNB_PRODUT})==0
			lRet := .F.
			Exit
		EndIf
		CNB->(DbSkip())
	EndDo
EndIf
RestArea(aAreaCNB)
RestArea(aAreaAnt)
Return(lRet)
//-------------------------------------------------------------------
/*/{Protheus.doc} GCPXStaCO3
Altera o status da CO3 de acordo com o status no cadastro do 
fornecedor habilitado 

@author Flavio Lopes Rasta
@since 25/09/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Function GCPXStaCO3(oModelCO3,lTotal)
Local aSaveLines	:= FWSaveRows()
Local nAux 		:= 0
Local cCodForn		:= ""
Local cLojForn		:= ""

Default lTotal := .T.

COR->(DbSetOrder(1))
For nAux := 1 To oModelCO3:Length()
	if lTotal
		oModelCO3:GoLine( nAux )
	EndIF
	If 	(oModelCO3:GetValue('CO3_STATUS') $ '1|5|6') // Habilitado  //Ganhador //Inabilitado
		cCodForn := oModelCO3:GetValue('CO3_CODIGO')
		cLojForn := oModelCO3:GetValue('CO3_LOJA')
		If !Empty(cCodForn)
			If COR->(DbSeek(xFilial("COR")+cCodForn+cLojForn))
				If COR->COR_STATUS == '3' 
					oModelCO3:LoadValue('CO3_STATUS','6')//Inabilitado
				ElseIf COR->COR_STATUS == '2' .And. oModelCO3:GetValue('CO3_STATUS') <> '5'
					oModelCO3:LoadValue('CO3_STATUS','1')//Habilitado
				Endif			
			Endif
		Endif
	Endif
	if !lTotal
		Exit
	EndIF		
Next

FWRestRows( aSaveLines )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExistAM(cCodEdt,cNumPro)
FunÁ„o que verifica se um Edital possui Analise de Mercado

@author guilherme.pimentel
@param cCodEdt Codigo do edital
@param cNumPro Numero do processo
@return lRet Resultado da verificaÁ„o 
@since 30/09/2013
@version 1.0
/*/
//------------------------------------------------------------------

Function ExistAM(cCodEdt,cNumPro)
Local lRet

dbSelectArea("COM")
dbSetOrder(2)
dbGoTop()
lRet := COM->(DbSeek(xFilial("COM")+cCodEdt+cNumPro ) )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPXImport
Rotina de importaÁ„o genÈrica para rotinas MVC

@author Raphael F. Augustos
@since 30/09/2013
/*/
//-------------------------------------------------------------------
Class GCPXImport

DATA aField		//Utilizado para popular o ID do AddFields 
DATA aGrids		//Utilizado para popular o ID do AddGrid
DATA nOpetarion	//Tipo de operaÁ„o
DATA cModel		//Informar o nome MODEL
DATA cIDForm		//Informar os ID do Form (AddFields)
DATA aIDGrid		//Informa os IDS do GRID (AddGrid)
DATA oModel		//Objeto do MODEL
DATA lRet			//Status de processamento
DATA lMostraErro	//Indica de mostra erro na tela ou n„o
DATA lValidLine	//Se informado .T. a classe ira validar por linhas do contr·rio sÛ valida o modelo totalmente preenchido

METHOD New()
METHOD Import()
METHOD Commit()
EndClass

METHOD New( cModel , nOpetarion , cIDForm , aIDGrid ) CLASS GCPXImport
	::cModel		:= cModel 
	::cIDForm		:= cIDForm
	::aIDGrid		:= aIDGrid
	::nOpetarion	:= nOpetarion
	::aField		:= {}
	::aGrids		:= {}		
	::oModel		:= nil
	::lRet 		:= .T.
	::lMostraErro      := .T.
	::lValidLine   := .T.
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Import
Efetua carga de dados no model
 
@author Raphael F. Augustos
@since 30/09/2013
/*/
//-------------------------------------------------------------------
METHOD Import( aField , aGrids )CLASS GCPXImport
Local nX 		:= 0
Local nY 		:= 0
Local nI 		:= 0
Local nPos 	:= 0
Local lRet 	:= .T.
Local aAux 	:= {}
Local oAux
Local oStruct

PARAMTYPE 0 VAR aField		AS ARRAY	OPTIONAL DEFAULT {}
PARAMTYPE 1 VAR aGrids		AS ARRAY	OPTIONAL DEFAULT {}

::lRet := .T.
::aField := aField
::aGrids := aGrids


::oModel := FWLoadModel( ::cModel )
::oModel:SetOperation( ::nOpetarion )
::oModel:Activate()

If !Empty(::cIDForm)
	oAux 		:= 	::oModel:GetModel( ::cIDForm )
	oStruct 	:=	oAux:GetStruct()
	aAux 		:= 	oStruct:GetFields()
	//------------------------------------------------------------------
	// Fields - Seta ID criado pelo Metodo AddFields
	//------------------------------------------------------------------
	For nX := 1 To Len(::aField)
		For nI := 1 To Len( ::aField[nX] )
			If ( nPos := aScan(aAux,{|x| AllTrim( x[3] )== AllTrim(::aField[nX][nI][1]) } ) ) > 0
				If !( lAux := ::oModel:SetValue( ::cIDForm, ::aField[nX][nI][1], ::aField[nX][nI][2] ) )
					::lRet := .F.
					Exit
				EndIf
			EndIf
		Next nI		
	Next nX

	//------------------------------------------------------------------
	// Grid - Seta ID criado pelo Metodo AddGrid
	//------------------------------------------------------------------
	If Len(::aIDGrid) > 0 .And. ::lRet
		//------------------------------------------------------------------
		// Modelo de dados - nY
		//------------------------------------------------------------------
		For nY := 1 To Len (::aIDGrid)
			oAux := ::oModel:GetModel( ::aIDGrid[nY] )
			oStruct := oAux:GetStruct()
			aAux := oStruct:GetFields()
			//------------------------------------------------------------------
			// aCols  - nX
			//------------------------------------------------------------------
			For nX := 1 To Len(::aGrids[nY])
				If nX > 1
					oAux:AddLine()
					oAux:GoLine(nX)
				EndIf
				//------------------------------------------------------------------
				// aHeader - Ni
				//------------------------------------------------------------------				
				For nI := 1 To Len( aGrids[nY][nX] )
					If ( nPos := aScan(aAux,{|x| AllTrim( x[3] )== AllTrim(aGrids[nY][nX][nI][1]) } ) ) > 0
						If !( lAux := ::oModel:SetValue( ::aIDGrid[nY], aGrids[nY][nX][nI][1], aGrids[nY][nX][nI][2] ) )
							::lRet := .F.
							Exit
						EndIf
					EndIf
				Next nI
				If ::lValidLine .And. !oAux:VldData()
					::lRet := .F.
				 	Exit
				EndIf
			Next nX
		Next nY
	EndIf	
EndIf
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} Commit
Efetua o Commit no modelo de dados

@author Raphael F. Augustos
@since 30/09/2013
/*/
//-------------------------------------------------------------------
METHOD Commit( oAux ) CLASS GCPXImport
Local aErro	:= {}

If ::lRet
	If ( ::lRet := ::oModel:VldData() )
		::oModel:CommitData()
	EndIf
EndIf	

If !::lRet
	aErro := ::oModel:GetErrorMessage()	
	AutoGrLog( "Id do formul·rio de origem:" + ' [' + AllToChar( aErro[1] ) + ']' )
	AutoGrLog( "Id do campo de origem: " + ' [' + AllToChar( aErro[2] ) + ']' )
	AutoGrLog( "Id do formul·rio de erro: " + ' [' + AllToChar( aErro[3] ) + ']' )
	AutoGrLog( "Id do campo de erro: " + ' [' + AllToChar( aErro[4] ) + ']' )
	AutoGrLog( "Id do erro: " + ' [' + AllToChar( aErro[5] ) + ']' )
	AutoGrLog( "Mensagem do erro: " + ' [' + AllToChar( aErro[6] ) + ']' )
	AutoGrLog( "Mensagem da soluÁ„o: " + ' [' + AllToChar( aErro[7] ) + ']' )
	AutoGrLog( "Valor atribuÌdo: " + ' [' + AllToChar( aErro[8] ) + ']' )
	AutoGrLog( "Valor anterior: " + ' [' + AllToChar( aErro[9] ) + ']' )
	If ::lMostraErro 
		MostraErro()
	EndIf
EndIf
::oModel:DeActivate()		
Return ::lRet

//

Function GCPXPedCV()
Local aRet 		:= {}
Local aParticip := {}
Local aGCP9QRY	:= {}
Local cQuery  	:= ""
Local cFornec 	:= ""
Local cLoja   	:= ""
Local nGCP9QTD	:= 0
Local nPos    	:= 0
Local nX	  	:= 0
Local aCTBEnt 	:= If(FindFunction("CTBEntArr"),CtbEntArr(),{})
Local oDlg		:= NIL
Local oLbx		:= NIL
Local lGCP9QRY  := Existblock('GCP9QRY')
Local lRatItens	:= .F.  //-- Grava dados contabeis do pedido como rateio (SCH)
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI()
Local lLote := (CO1->CO1_AVAL == '2')

BeginSQL Alias "USARAT"
	SELECT COUNT(*) AS USARAT
	FROM %Table:SC1% SC1
	WHERE SC1.%NotDel% AND
		SC1.C1_FILIAL = %xFilial:SC1% AND
		SC1.C1_CODED = %Exp:CO1->CO1_CODEDT% AND
		SC1.C1_NUMPR = %Exp:CO1->CO1_NUMPRO% AND
		SC1.C1_FILIAL <> SC1.C1_FILENT
EndSQL

//-- Caso o edital seja de compra compartilhada,
//-- desabilita a utilizacao do rateio por item do pedido (SCH)
lRatItens := SuperGetMV("MV_GCPRATP",.F.,.F.) .And. Empty(USARAT->USARAT)
USARAT->(dbCloseArea())

cQuery := "SELECT CO3.CO3_FILIAL FILIAL, "
cQuery += " CO3.CO3_CODEDT CODEDT, "
cQuery += " CO3.CO3_NUMPRO NUMPROC, "
cQuery += " CO3.CO3_CODIGO CODIGO, "
cQuery += " CO3.CO3_LOJA LOJA, "
cQuery += " CO3.CO3_TIPO TIPO, "
cQuery += " CO2.CO2_CODPRO CODPRO, "
cQuery += " CO2.CO2_LOTE LOTE, "
If CO1->CO1_SRP == '1'
	cQuery += " CO3.CO3_VALATU VLUNIT, "
Else
	cQuery += " CO3.CO3_VLUNIT VLUNIT, "
EndIf
cQuery += " CO3.CO3_LOTE LOTE, "
If lRatItens
	cQuery += " CO2.CO2_QUANT QUANT, " 
	cQuery += " CO2.CO2_ITEM ITEM, "
Else
	cQuery += " ISNULL(SC1.C1_QUANT,CO2.CO2_QUANT) QUANT, " 
	cQuery += " ISNULL(SC1.C1_ITEM,CO2.CO2_ITEM) ITEM, "      
EndIf      
cQuery += " ISNULL(SC1.C1_CC,SB1.B1_CC) CC, "
cQuery += " ISNULL(SC1.C1_CONTA,SB1.B1_CONTA) CONTA, "
cQuery += " ISNULL(SC1.C1_ITEMCTA,SB1.B1_ITEMCC) ITEMCTA, "
cQuery += " ISNULL(SC1.C1_CLVL,SB1.B1_CLVL) CLVL, "
cQuery += " ISNULL(SC1.C1_NUM,'') NUMSC, "
cQuery += " ISNULL(SC1.C1_FILENT,'') FILENT "

//-- Adiciona campos das novas entidades contabeis
For nPos := 1 To Len(aCTBEnt)
	If SC1->(FieldPos("C1_EC" +aCTBEnt[nPos] +"CR")) > 0
		cQuery += ", ISNULL(SC1.C1_EC" +aCTBEnt[nPos] +"CR,SB1.B1_EC" +aCTBEnt[nPos] +"CR) EC" +aCTBEnt[nPos] +"CR "
		cQuery += ", ISNULL(SC1.C1_EC" +aCTBEnt[nPos] +"DB,SB1.B1_EC" +aCTBEnt[nPos] +"DB) EC" +aCTBEnt[nPos] +"DB "
	Else
		cQuery += ", SB1.B1_EC" +aCTBEnt[nPos] +"CR EC" +aCTBEnt[nPos] +"CR "
		cQuery += ", SB1.B1_EC" +aCTBEnt[nPos] +"DB EC" +aCTBEnt[nPos] +"DB "
	EndIf
Next nPos

//-- Ponto de entrada para adicao de campos na query
If lGCP9QRY
	aGCP9QRY := Execblock('GCP9QRY',.F.,.F.)
	
	If (lGCP9QRY := ValType(aGCP9QRY[1]) == "C" .And. ValType(aGCP9QRY[2]) == "C")
		cQuery += aGCP9QRY[1]
	EndIf
EndIf

cQuery += "FROM " +RetSqlName("CO3") +" CO3 "

cQuery += "JOIN " +RetSQLName("CO2") +" CO2 ON "
cQuery += " CO2.D_E_L_E_T_ <> '*' AND "
cQuery += " CO2.CO2_FILIAL = '" +xFilial("CO2") +"' AND "
cQuery += " CO2.CO2_CODEDT = CO3.CO3_CODEDT AND "
cQuery += " CO2.CO2_NUMPRO = CO3.CO3_NUMPRO AND "
If !lLote
	cQuery += " CO2.CO2_CODPRO = CO3.CO3_CODPRO "
Else
	cQuery += " CO2.CO2_LOTE = CO3.CO3_LOTE "
EndIf    

cQuery += "JOIN " +RetSQLName("SB1") +" SB1 ON "
cQuery += " SB1.D_E_L_E_T_ <> '*' AND "
cQuery += " SB1.B1_FILIAL = '" +xFilial("SB1") +"' AND "
cQuery += " SB1.B1_COD = CO2.CO2_CODPRO "

cQuery += "LEFT JOIN " +RetSQLName("SC1") +" SC1 ON "
cQuery += " SC1.D_E_L_E_T_ <> '*' AND "
cQuery += " SC1.C1_FILIAL = '"+xFilial("SC1")+"' AND "	
cQuery += " SC1.C1_CODED = CO2.CO2_CODEDT AND "
cQuery += " SC1.C1_NUMPR = CO2.CO2_NUMPRO AND "
cQuery += " SC1.C1_PRODUTO = CO2.CO2_CODPRO "

//-- Se rateio contabil na SCH, forca nao trazer SC1
If lRatItens
	cQuery += " AND SC1.C1_PRODUTO = '' "
EndIf

cQuery += "WHERE CO3.CO3_FILIAL = '"+xFilial("CO3")+"' "
cQuery += " AND CO3.CO3_CODEDT = '" +CO1->CO1_CODEDT+ "' "
cQuery += " AND CO3.CO3_NUMPRO = '" +CO1->CO1_NUMPRO+ "' "
cQuery += " AND CO3.CO3_STATUS = '5' "

If CO1->CO1_REMAN
	cQuery += " AND CO2.CO2_REMAN = 'T' "
EndIf

//-- Ponto de entrada para adicao de filtro
If lGCP9QRY
	cQuery += aGCP9QRY[2]
EndIf

cQuery += " AND CO3.D_E_L_E_T_ <> '*' "

If lRatItens
	If lPrjCni
		cQuery += "ORDER BY FILIAL,CODIGO,LOJA,TIPO,FILENT"
	Else
		cQuery += "ORDER BY FILIAL,ITEM,TIPO,CODIGO,LOJA"
	EndIf
Else
	cQuery += "ORDER BY FILIAL,CODIGO,LOJA,FILENT,ITEM,CODPRO" 
EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY01")

While QRY01->(!Eof())
	cFornec := QRY01->CODIGO
	cLoja   := QRY01->LOJA
		
	aAdd(aRet,Array(15))
	  
	aTail(aRet)[1] := cFornec																//-- 1. Codigo do fornecedor
	aTail(aRet)[2] := cLoja																	//-- 2. Loja do fornecedor
//	aTail(aRet)[3] := If(!lLote,QRY01->CODPRO,QRY01->Lote)								//-- 3. Codigo do produto ou Lote
    aTail(aRet)[3] := QRY01->CODPRO
	//-- Ponto de entrada para manipulacao da quantidade
	If Existblock('GCP9QTD')
		nGCP9QTD := Execblock('GCP9QTD',.F.,.F.,{"QRY01"})
		aTail(aRet)[4] := If(ValType(nGCP9QTD) == "N" .And. nGCP9QTD > 0,nGCP9QTD,QRY01->QUANT)
	Else
		aTail(aRet)[4] := QRY01->QUANT														//-- 4. Quantidade
	EndIf
	aTail(aRet)[5] := QRY01->VLUNIT							   								//-- 5. PreÁo unitario
	aTail(aRet)[6] := QRY01->CODEDT							  								//-- 6. Codigo do edital
	aTail(aRet)[7] := QRY01->NUMPROC														//-- 7. Numero do processo
	aTail(aRet)[8] := If(!lRatItens,QRY01->CC,"")											//-- 8. Centro de custo
	aTail(aRet)[9] := If(!lRatItens,QRY01->CONTA,"")										//-- 9. Conta contabil
	aTail(aRet)[10] := If(!lRatItens,QRY01->ITEMCTA,"")									//-- 11. Item de conta
	aTail(aRet)[11] := If(!lRatItens,QRY01->CLVL,"")										//-- 10. Classe de valor]
	aTail(aRet)[12] := If(!lRatItens .And. !Empty(QRY01->NUMSC),QRY01->NUMSC,"")			//-- 12. Solicitacao
	aTail(aRet)[13] := If(!lRatItens .And. !Empty(QRY01->NUMSC),PadR(QRY01->ITEM,TamSX3("C1_ITEM")[1]),"")	//-- 13. Item
	aTail(aRet)[14] := QRY01->FILENT														//-- 14. Filial de Entrega
	aTail(aRet)[15] := QRY01->LOTE															//-- 15. Lote
	//-- Adiciona entidades contabeis
	For nPos := 1 To Len(aCTBEnt)
		aAdd(aTail(aRet),If(!lRatItens,QRY01->&("EC"+aCTBEnt[nPos]+"CR"),""))
		aAdd(aTail(aRet),If(!lRatItens,QRY01->&("EC"+aCTBEnt[nPos]+"DB"),""))
	Next nPos
	
	QRY01->(dbSkip())
End

QRY01->(DbCloseArea())
Return(aRet)
//-------------------------------------------------------------------
/*/{Protheus.doc} GCPSUMEDT()
Calcula o valor total do edital

@author alexandre.gimenez
@since 30/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCPSUMEDT()
Local nRet			:= 0
Local nX			:= 0
Local oModel 		:= FWModelActive()
Local lUsaLote	:= oModel:GetId() == 'GCPA201'
Local oModSum		:= IIF(lUsaLote,oModel:GetModel("CP3DETAIL"),oModel:GetModel("CO2DETAIL"))
Local aSaveLines	:= FWSaveRows()

For nX := 1 To oModSum:Length()
	oModSum:GoLine( nX )
	If	!oModSum:IsDeleted()
		If lUsaLote
			nRet += oModSum:GetValue("CP3_VLRTOT")
		Else
			nRet += oModSum:GetValue("CO2_VLESTI") * oModSum:GetValue("CO2_QUANT")
		EndIf
	EndIf
Next nX

FWRestRows(aSaveLines)
Return nRet

/*-------------------------------------------------------------------
{Protheus.doc} GCPSmartCL(cCodEdt,cNumPro,cRevisa,cEtapa,cChkLt,cChkIt,cDesc,cDescDe,lChkOk,cObriga,bCond,cPropri,cCondChk,cDpsLeg)
FunÁ„o para adicionar ou remover Check-List Inteligente

@author alexandre.gimenez
@since 08/10/2013
@version 1.0
-------------------------------------------------------------------*/
Function GCPSmartCL(cCodEdt,cNumPro,cRevisa,cEtapa,cChkLt,cChkIt,cDesc,cDescDe,lChkOk,cObriga,bCond,cPropri,cCondChk,cDpsLeg)
Local lRet := .T.
Default bCond := {|| .T. }
Default cDescDe := "   "
Default cPropri := "1"
Default cCondChk:= ""
Default cDpsLeg	:= ""

COW->(DbSetOrder(1))
If	Eval(bCond)
	If	!(COW->(DbSeek(xFilial("COW")+cCodEdt+cNumPro+cRevisa+cEtapa+cChkLt+cChkIt)))
		RecLock("COW",.T.)
		COW->COW_FILIAL	:= xFilial("COW")
		COW->COW_CODEDT	:= cCodEdt
		COW->COW_NUMPRO	:= cNumPro
		COW->COW_REVISA	:= cRevisa
		COW->COW_ETAPA	:= cEtapa
		COW->COW_CHKLT	:= cChkLt
		COW->COW_CHKIT	:= cChkIt
		COW->COW_DESC	:= cDesc
		COW->COW_PROPRI	:= cPropri
		COW->COW_COND	:= cCondChk
		COW->COW_OBRIGA	:= cObriga
		COW->COW_DPSLEG	:= cDpsLeg
		COW->COW_CHKOK	:= lChkOk
		COW->COW_DESCDE	:= cDescDe
		MsUnLock()
	EndIf
Else
	If	COW->(DbSeek(xFilial("COW")+cCodEdt+cNumPro+cRevisa+cEtapa+cChkLt+cChkIt))
		RecLock("COW",.F.)
		COW->(dbDelete())
		MsUnLock()			
	EndIf
EndIf

Return lRet	

//-------------------------------------------------------------------
/*{Protheus.doc} GCPChkData
Valida se a data passada esta entre a data de abertura do Edital e a data de vigencia do Edital  

@author Alex Egydio
@since 10/10/2013
@version P11.90
*/
//-------------------------------------------------------------------
Function GCPChkData(dData,cDscEtp,cEtapa,dDtAber,cTpPraz,nPrazo,dDataVenc,lHelp)
Local lRet := .T.
Local nAnoQuant := 0
Local nAnoVenc	:= 0
Local nMesVenc	:= 0
Local nDiaVenc	:= 0
DEFAULT cDscEtp := ""
DEFAULT dDataVenc:= CToD("")
DEFAULT lHelp	:= .T.

If	Empty(cDscEtp)
	cDscEtp:=AllTrim(Posicione("SX5",1,xFilial("SX5")+'LE'+cEtapa,"X5_DESCRI"))
EndIf

If	lHelp .And. DToS(dData) < DToS(dDtAber)
	Help("",1,"GCPXFUN01",,"Data "+cDscEtp+" menor que a data de Abertura do Edital: "+DToc(dDtAber),4,1)
	lRet := .F.
EndIf

If	cTpPraz == "1"
	dDataVenc := dDtAber + nPrazo

	If	lHelp .And. DToS(dData) > DToS(dDataVenc)
		Help("",1,"GCPXFUN01",,"Data "+cDscEtp+" maior que a data de VigÍncia do Edital: "+DToC(dDataVenc),4,1)
		lRet := .F.
	EndIf
	
Else
   	nAnoQuant:= (NOROUND(((nPrazo + Month(dDtAber))/12), 0)) //validade do Edital em anos
    nAnoVenc:= (Year(dDtAber) + nAnoQuant) //ano de vencimento do edital		
	nMesVenc:= ((nPrazo + Month(dDtAber)) - (nAnoQuant * 12)) //validade do Edital em meses
    if(nMesVenc == 0)
    	nMesVenc := 12
    	nAnoVenc := (nAnoVenc - 1)
    Endif 
	nDiaVenc:= (Day(dDtAber)) //dia de vencimento do edital
	dDataVenc:= CTOD(CVALTOCHAR(nDiaVenc)+"/"+CVALTOCHAR(nMesVenc)+"/"+SUBSTR(CVALTOCHAR(nAnoVenc),-2,2)) //data de vencimento do edital
		
	If (Trim(Substr(DTOC(dDataVenc),1,2)) == '') .And. (nMesVenc == 2)
		dDataVenc:= CTOD("01/03/"+SUBSTR(CVALTOCHAR(nAnoVenc),-2,2))
	EndIf

	If	lHelp .And. DToS(dData) > DToS(dDataVenc)
		Help("",1,"GCPXFUN01",,"Data "+cDscEtp+" maior que a data de VigÍncia do Edital: "+DToC(dDataVenc),4,1)
		lRet := .F.
	EndIf

EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPExistW(oModel)
ValidaÁ„o para verificar se existe ganhador no edital

@author alexandre.gimenez	 
@since 15/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function GCPExistW()
Local aSaveLines	:= FWSaveRows()
Local oModel 		:= FWModelActive()
Local lRet			:= .F.
Local lUsaLote	:= oModel:GetId() == 'GCPA201'  
Local nX			:= 0
Local nY			:= 0
Local oModCO3		:= oModel:GetModel('CO3DETAIL')
Local oModProd	:= IIF(lUsaLote,oModel:GetModel('CP3DETAIL'),oModel:GetModel('CO2DETAIL'))

//Buscar ganhador
For nX := 1 to oModProd:Length()
	oModProd:GoLine(nX)
	For nY := 1 to oModCO3:Length()
		oModCO3:GoLine(nY)
		If oModCO3:GetValue("CO3_STATUS") == '5'
			lRet := .T.
		Endif
		If lRet
			Exit
		EndIf
	Next nY
	If lRet
		Exit
	EndIf
Next nX					

If oModel:GetModel("CO1MASTER"):GetValue("CO1_ETAPA") == "JP"
	lRet := .F.
EndIf

FWRestRows( aSaveLines )

Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÑo    ≥ GCPLimpRes  ≥ Autor ≥      TOTVS            ≥ Data ≥28/06/2011≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÑo ≥	A rotina tem como objetivo eliminar residuos de pedidos de≥±±
±±≥			 ≥	de compras e pedido de venda                			  ≥±±
±±≥			 ≥	Para contratos o cancelamento                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametro ≥	GCPLimpRes( cTipo, aDados )                                  ≥±±
±±≥			 ≥	cTipo : PC ( Pedido de Compra )                           ≥±±
±±≥			 ≥	        PV ( Pedido de Venda )                            ≥±±
±±≥			 ≥	        CO ( Contrato )                                   ≥±±
±±≥			 ≥	aDados : C6_NUM / C7_NUM / CN9_NUMERO, CN9_REVISA         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ DATAPREV                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Function GCPLimpRes(cTipo,aDados)
Local aArea   := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local aRet     := {}
Local aAux     := {}
Local lRet     := .T.
Local cNumPro  := CO1->CO1_NUMPRO
Local lLote 	 := (CO1->CO1_AVAL == '2')
Local cQuery   := ""
Local cFilSC1  := ""
Local cSitAnt  := " "
Local cFilBkp  := cFilAnt
Local lCancelCN9:= .F.
Local lCancelSC7:= .F.

If Empty(Alltrim(cTipo)) .Or. !(Alltrim(UPPER(cTipo)) $ '1_2_3')
	Help( "", 1, "Tipo de operaÁ„o inv·lido") //"Tipo de operaÁ„o inv·lido ! - GCPLIMPRES()"
	aAdd(aRet,{.F.,''})
	lRet := .F.
EndIf

If lRet
	Do Case
	
	Case cTipo == '1' //-- Contrato
	
		cQuery := "SELECT CN9.R_E_C_N_O_ CN9RECNO, CNB.R_E_C_N_O_ CNBRECNO "
		cQuery += "FROM " +RetSqlName("CN9") +" CN9 "
		cQuery += "JOIN " +RetSqlName("CNB") +" CNB ON CNB.D_E_L_E_T_ <> '*' AND "
		If CNB->(FieldPos("CNB_FILORI")) == 0
			cQuery += "	CNB.CNB_FILIAL = '" +xFilial('CNB') +"' AND "
		Else
			cQuery += "	CNB.CNB_FILORI = '" +xFilial('CNB') +"' AND "
		EndIf
		cQuery += "	CNB.CNB_CONTRA = CN9.CN9_NUMERO AND "
		cQuery += "	CNB.CNB_REVISA = CN9.CN9_REVATU AND "
		cQuery += "	CNB.CNB_SLDREC > 0 "
		cQuery += "WHERE CN9.D_E_L_E_T_ <> '*' AND "
		If CN9->(FieldPos("CN9_FILORI")) == 0
			cQuery += "	CN9.CN9_FILIAL = '" +xFilial('CN9') +"' AND "
		Else
			cQuery += "	CN9.CN9_FILORI = '" +xFilial('CN9') +"' AND "
		EndIf
		cQuery += "	CN9.CN9_NUMERO = CNB.CNB_CONTRA AND "
		cQuery += " CN9.CN9_REVATU = CNB.CNB_REVISA AND "
		cQuery += "	CN9.CN9_CODED = '" +CO1->CO1_CODEDT +"' AND "
		cQuery += "	CN9.CN9_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
		cQuery += "	CN9_RESREM <> 'S'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"CN9TMP")

		Begin Transaction
								
		While lRet .And. !CN9TMP->(EOF())

			CNB->(dbGoTo(CN9TMP->CNBRECNO))

			dbSelectArea("CN9")
			dbGoTo(CN9TMP->CN9RECNO)
			cSitAnt := CN9->CN9_SITUAC

			//-- o vetor adados contem os dados do ganhador durante o processo remanescente (edital, processo, produto e fornecedor)
			//-- somente o contrato com o fornecedor substituido no processo remanescente sera cancelado. 
			lCancelCN9 := .F.
			If	!Empty(aDados) .And. CNB->CNB_CONTRA+CNB->CNB_REVISA == CN9->CN9_NUMERO+CN9->CN9_REVATU .And.;
				Ascan(aDados,{|x| x[6] + x[7] + x[3] == CN9->CN9_CODED + CN9->CN9_NUMPR + If(!lLote,CNB->CNB_PRODUT,CNB->CNB_GCPLT) }) > 0
				lCancelCN9 := .T.  //-- Cancela somente o contrato com o fornecedor substituido no processo remanescente
			EndIf
			//-- Verifica se e originado de compra centralizada,
			//-- Se sim troca filial para execucao das eliminacoes
			If CN9->CN9_FILIAL # xFilial("CN9")
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(CN9->CN9_FILIAL)))
				cFilAnt := FWCodFil()
			EndIf			
			If CN9->CN9_SITUAC == "09"
				Help("",1,"GCPLIMPRES",,"O contrato "+CN9->CN9_NUMERO +" est· em processo de revis„o. Exclua ou aprove a revis„o para que o remanescente possa ser processado.",1,1)	//"O contrato "###" est· em processo de revis„o. Exclua ou aprove a revis„o para que o remanescente possa ser processado."
				aAdd(aRet,{.F.,''})
				lRet := .F.
			ElseIf CN9->CN9_SITUAC <> '01' .And. lCancelCN9 .And. !(lRet := CN100Cance(,,aRet))
				Help("",1,"GCPLIMPRES",,"Erro ao cancelar o contrato/revis„o : " +AllTrim(CN9->CN9_NUMERO) +'/' +CN9->CN9_REVISA,1,1) //"Erro ao cancelar o contrato/revis„o : "
				aAdd(aRet,{.F.,''})
				lRet := .F.
			EndIf
			
			//-- se houver Pedido de Compra aret eh preenchido na funcao CN100Cance, caso contrario devera ser preenchido no if abaixo
			If	lRet .And. lCancelCN9 .And. Empty(aScan(aAux,{|x| x == CN9TMP->CNBRECNO}))
	
				CNB->(dbGoTo(CN9TMP->CNBRECNO))
				aAdd(aRet,{lRet,CNB->CNB_PRODUT,CNB->CNB_SLDREC,CNB->(CNB_NUMSC+CNB_ITEMSC),CN9TMP->CNBRECNO,cSitAnt,CN9TMP->CN9RECNO,CNB->CNB_GCPLT})
				aAdd(aAux,CN9TMP->CNBRECNO)
			EndIf

           SM0->(RestArea(aAreaSM0))
			cFilAnt := cFilBkp
			CN9TMP->(dbSkip())
		End
		
		If !lRet
			DisarmTransaction()
		EndIf
		
		End Transaction
							
		CN9TMP->(dbCloseArea())
	
	Case cTipo == '2' //-- Pedido de Compra
	
		cQuery := "SELECT R_E_C_N_O_ SC7RECNO "
		cQuery += "FROM " +RetSqlName('SC7') +" WHERE "
		cQuery += "	D_E_L_E_T_ <> '*' AND "
		If SC7->(FieldPos("C7_FISCORI")) == 0
			cQuery += "	C7_FILIAL = '" +xFilial('SC7') +"' AND "
		Else
			cQuery += "	CASE C7_FISCORI WHEN '" +Space(FWSizeFilial()) +"' THEN C7_FILIAL "
			cQuery += " ELSE C7_FISCORI END = '" +xFilial('SC7') +"' AND "
		EndIf
		cQuery += "	C7_CODED = '" +CO1->CO1_CODEDT +"' AND "
		cQuery += "	C7_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
		cQuery += "	C7_QUANT - C7_QUJE > 0 AND "
		cQuery += "	C7_RESREM <> 'S'"
		cQuery := ChangeQuery(cQuery)		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SC7TMP")

		Begin Transaction

		While lRet .And. SC7TMP->(!EOF())			
			dbSelectArea('SC7')
			dbGoTo(SC7TMP->SC7RECNO)
							
			lCancelSC7:=.F.
			If	!Empty(aDados) .And. Ascan(aDados,{|x| x[6] + x[7] + x[3] + x[15] == SC7->C7_CODED + SC7->C7_NUMPR + SC7->C7_PRODUTO + SC7->C7_GCPLT }) > 0
				lCancelSC7:=.T.
			EndIf

			If	lCancelSC7
				If AllTrim(SC7->C7_RESIDUO) <> "S"
					lRet := MA235ElRes()
					SC7->(dbGoTo(SC7TMP->SC7RECNO))
				EndIf
				
				If !lRet
					Help("",1,"GCPLIMPRES",,"Erro ao eliminar o resÌduo do pedido de compra : " +SC7->C7_NUM +"/" +SC7->C7_ITEM,1,1) //"Erro ao eliminar o resÌduo do pedido de compra : "
					aAdd(aRet,{.F.,''})
					DisarmTransaction()
					lRet := .F.
				Else	
					RecLock("SC7",.F.)
					SC7->C7_RESREM := "S"
					SC7->(MsUnLock())
					aAdd(aRet,{lRet,SC7->C7_PRODUTO,SC7->(C7_QUANT - C7_QUJE),SC7->(C7_NUMSC-C7_ITEMSC)})
				EndIf
			EndIf
	
			SC7TMP->(dbSkip())				
		End
		
		End Transaction
		
		SC7TMP->(dbCloseArea())		
		
	Case cTipo == '3' //-- Pedido de venda
	
		cQuery := "SELECT SC6.R_E_C_N_O_ SC6RECNO "
		cQuery += "FROM " +RetSqlName("SC6") +" SC6 "
		cQuery += "JOIN " +RetSqlName("SC5") +" SC5 ON SC5.D_E_L_E_T_ <> '*' AND "
		cQuery += "	SC5.C5_FILIAL = '" + xFilial('SC5') + "' AND "
		cQuery += "	SC5.C5_NUM = SC6.C6_NUM AND "
		cQuery += "	SC5.C5_CODED = '" +CO1->CO1_CODEDT +"' AND "
		cQuery += "	SC5.C5_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
		cQuery += "	SC5.C5_RESREM <> 'S' "
		cQuery += "WHERE SC6.D_E_L_E_T_ <> '*' AND SC6.C6_FILIAL = '" + xFilial('SC6') + "' AND"
		cQuery += "	SC6.C6_QTDVEN - SC6.C6_QTDENT > 0
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SC6TMP")
		
		Begin Transaction
		
		While lRet .And. SC6TMP->(!EOF())			
			dbSelectArea("SC6")
			dbGoTo(SC6TMP->SC6RECNO)
			
			If AllTrim(SC6->C6_BLQ) <> "R"
				lRet := MAResDoFat()
				SC6->(dbGoTo(SC6TMP->SC6RECNO))
			EndIf
			
			If !lRet
				Help("",1,"GCPLIMPRES",,"Erro ao eliminar o resÌduo do pedido de venda : " +SC6->C6_NUM +"/" +SC6->C6_ITEM,1,1) //"Erro ao eliminar o resÌduo do pedido de venda : "
				aAdd(aRet,{.F.,''})
				DisarmTransaction()
				lRet := .F.
			Else
				aAdd(aRet,{lRet,SC6->C6_PRODUTO,SC6->(C6_QTDVEN - C6_QTDENT)})

				SC5->(dbSetOrder(1))
				SC5->(dbSeek(xFilial("SC5")+SC6->C6_NUM))
				RecLock("SC5",.F.)
				SC5->C5_RESREM := "S"
				SC5->(MsUnLock())
			EndIf
			
			SC6TMP->(dbSkip())
		End
		
		End Transaction
		
		SC6TMP->(DbCloseArea())
		
	EndCase
Endif	

RestArea(aArea)
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPVldHr()
ValidaÁ„o dos campos Hora
FunÁ„o retirado do gcpa002 - antiga GCP02HR()

@author alexandre.gimenez	 
@since 15/10/2013
@version 1.1
@return lRet
/*/
//-------------------------------------------------------------------
Function GCPVldHr()       
Local cHora := &(ReadVar())
 
If "-" $ cHora .Or. "  " $ cHora
	Help(" ",1,"HORAINVALI")
	Return(.F.)
Endif

If ! Empty(cHora)
	If Val(Left(ALLTRIM(cHora), 2)) > 23 .Or. Val(Right(ALLTRIM(cHora), 2)) > 59
		Help(" ",1,"HORAINVALI")
		Return(.F.)
	Endif
Endif

Return .T.
/*-------------------------------------------------------------------
{Protheus.doc} GCPXLmpCk
Necessario limpar a resposta do checklist, caso a etapa tenha voltado.

@author Alex Egydio
@since 17/10/2013
@version P11.90
--------------------------------------------------------------------*/
Function GCPXLmpCk(oModel,cCodEdt, cNumPro,cRevisa,cEtapa)
Local oModelCOW := oModel:GetModel('COWDETAIL')
Local nAux := 0

For nAux := 1 To oModelCOW:Length()
	oModelCOW:GoLine( nAux )
	If	Empty(oModelCOW:GetValue('COW_ETAPA'))
		Exit
	EndIf
	oModelCOW:LoadValue('COW_CHKOK',.F.)
	oModelCOW:LoadValue('COW_USER',Space(Len(COW->COW_USER)))
	oModelCOW:LoadValue('COW_DTCONC',CToD(''))
	oModelCOW:LoadValue('COW_HRCONC',Space(Len(COW->COW_HRCONC)))
	
	CP2->(DBSETORDER(1))
	If	CP2->(DbSeek(xFilial("CP2")+cCodEdt+cNumPro+cRevisa+cEtapa))	
		RecLock("CP2",.F.)
		CP2->CP2_USER := Space(Len(CP2->CP2_USER))
		CP2->CP2_DATA := CToD('')
		CP2->CP2_HORA := Space(Len(CP2->CP2_HORA))
		CP2->(MsUnLock())			
	EndIf
Next

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPSldItm(cCodPro)
VerificaÁ„o de existencia de saldo no produto

@author guilherme.pimentel	 
@since 21/10/2013
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------

Function GCPSldItm(cProd,cLote,lValor)
Local aAreaAnt:= GetArea()
Local cQuery  := ""
Local nRet    := 0
Local lRet		:= .T.

Default cProd		:= ''
Default cLote		:= ''
Default lValor	:= .F.

nRet := CO2->CO2_QUANT
   cQuery += "SELECT "

If CO1->CO1_COPC == "1"
	cQuery += "MAX(CNB.CNB_SLDREC) AS SLDREM "
ElseIf CO1->CO1_COPC == "2"
	cQuery += "DISTINCT SC7.C7_CODED,SC7.C7_NUMPR,SC7.C7_RESREM,SC7.C7_PRODUTO,SC7.C7_QUANT QUANT,SC7.C7_QUJE QUJE "
ElseIf CO1->CO1_COPC == "3"
	cQuery += "SUM(SC6.C6_QTDVEN - SC6.C6_QTDENT) AS SLDREM "
EndIf

cQuery += "FROM " +RetSqlName("CO3") +" CO3 "

Do Case
Case CO1->CO1_COPC == "1"
	cQuery += "JOIN " +RetSQLName("CN9") + " CN9 ON CN9.D_E_L_E_T_ <> '*' AND "
	If CN9->(FieldPos("CN9_FILORI")) == 0
		cQuery += "CN9.CN9_FILIAL = '" +xFilial("CN9") +"' AND "
	Else
		cQuery += "CN9.CN9_FILORI = '" +xFilial("CN9") +"' AND "
	EndIf
	cQuery += "CN9.CN9_CODED = '" +CO1->CO1_CODEDT +"' AND CN9.CN9_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
	cQuery += "CN9.CN9_REVATU = '" +Space(TamSX3("CN9_REVATU")[1]) +"' AND CN9.CN9_RESREM <> 'S' "
	
	cQuery += "JOIN " +RetSQLName("CNB") + " CNB ON CNB.D_E_L_E_T_ <> '*' AND "
	If CNB->(FieldPos("CNB_FILORI")) == 0
		cQuery += "CNB.CNB_FILIAL = '" +xFilial("CNB") +"' AND "
	Else
		cQuery += "CNB.CNB_FILORI = '" +xFilial("CNB") +"' AND "
	EndIf
	cQuery += "CNB.CNB_CONTRA = CN9.CN9_NUMERO AND CNB.CNB_REVISA = CN9.CN9_REVISA "
	If CO1->CO1_AVAL == '1'
		cQuery += "AND CNB.CNB_PRODUT = CO3.CO3_CODPRO "
		cQuery += "AND CNB.CNB_PRODUT =  '"+cProd+"'"
	Else
//		cQuery += "AND CNB.CNB_GCPIT = CO3.CO3_LOTE "
		cQuery += "AND CNB.CNB_GCPLT = '"+cLote+"' "
		cQuery += "AND CNB.CNB_PRODUT = '"+cProd+"' "
	EndIf
Case CO1->CO1_COPC == "2"
	cQuery += "JOIN " +RetSQLName("SC7") + " SC7 ON SC7.D_E_L_E_T_ <> '*' AND "
	If SC7->(FieldPos("C7_FISCORI")) == 0
		cQuery += "SC7.C7_FILIAL = '" +xFilial("SC7") +"' AND "
	Else
		cQuery += "CASE SC7.C7_FISCORI WHEN '" +Space(FWSizeFilial()) +"' THEN SC7.C7_FILIAL "
		cQuery += "ELSE SC7.C7_FISCORI END = '" +xFilial("SC7") +"' AND "
	EndIf
	cQuery += "SC7.C7_CODED = '" +CO1->CO1_CODEDT +"' AND SC7.C7_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
	cQuery += "SC7.C7_RESREM <> 'S' "
	If CO1->CO1_AVAL == '1'
		cQuery += "AND SC7.C7_PRODUTO = CO3.CO3_CODPRO "
	EndIf	
Case CO1->CO1_COPC == "3"
	cQuery += "JOIN " +RetSQLName("SC5") + " SC5 ON SC5.D_E_L_E_T_ <> '*' AND SC5.C5_FILIAL = '" +xFilial("SC5") +"' AND "
	cQuery += "SC5.C5_CODED = '" +CO1->CO1_CODEDT +"' AND SC5.C5_NUMPR = '" +CO1->CO1_NUMPRO +"' AND "
	cQuery += "SC5.C5_RESREM <> 'S' "
	
	cQuery += "JOIN " +RetSQLName("SC6") + " SC6 ON SC6.D_E_L_E_T_ <> '*' AND SC6.C6_FILIAL = '" +xFilial("SC6") +"' AND "
	cQuery += "SC6.C6_NUM = SC5.C5_NUM"
EndCase

cQuery += "WHERE CO3.D_E_L_E_T_ <> '*' AND CO3.CO3_FILIAL = '" +xFilial("CO3") +"' AND "
cQuery += "CO3.CO3_CODEDT = '" +CO1->CO1_CODEDT +"' AND CO3.CO3_NUMPRO = '" +CO1->CO1_NUMPRO +"'"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SLDREM")

If SLDREM->(!EOF())
	If CO1->CO1_COPC == "1"
		nRet := SLDREM->SLDREM
	ElseIf	CO1->CO1_COPC == "2"
		nRet := SLDREM->QUANT - SLDREM->QUJE
	ElseIf CO1->CO1_COPC == "3"
		nRet := SLDREM->SLDREM
	EndIf
EndIf

SLDREM->(dbCloseArea())

lRet := (nRet > 0)

RestArea(aAreaAnt)	
Return If(lValor,nRet,lRet)
/*-------------------------------------------------------------------
{Protheus.doc} GCPXVlRem
Verifica se ha item no edital com saldo para remanescente e com fornecedores ainda nao utilizados.

@author Andre Anjos
@since 18/04/2012
@version P11.90
--------------------------------------------------------------------*/
Function GCPXVlRem(cEdit,cNumPro)
Local lRet      := .T.
Local cQuery	:= ""

cQuery += "SELECT CO3.R_E_C_N_O_ CO3RECNO FROM " +RetSqlName("CO3") +" CO3 "

cQuery += "WHERE CO3.D_E_L_E_T_ <> '*' AND CO3.CO3_FILIAL = '" +xFilial("CO3") +"' AND "
cQuery += "CO3.CO3_CODEDT = '" +cEdit +"' AND CO3.CO3_NUMPRO = '" +cNumPro +"' AND "
cQuery += "CO3.CO3_STATUS NOT IN ('2','3','4','5')"
cQuery += "GROUP BY CO3.R_E_C_N_O_ "

Do Case
Case CO1->CO1_COPC == "P"
	cQuery += "HAVING SUM(SC7.C7_QUANT - SC7.C7_QUJE) > 0"
Case CO1->CO1_COPC == "F"
	cQuery += "HAVING SUM(SC6.C6_QTDVEN - SC6.C6_QTDENT) > 0"
Case CO1->CO1_COPC == "C"
	cQuery += "HAVING SUM(CNB.CNB_SLDREC) > 0"
EndCase

cQuery := ChangeQuery(cQuery) 
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery),"CO3TMP", .T., .F. )
If Empty(CO3TMP->CO3RECNO)
	Help(" ",1,"GCP05NOFO")// "N„o existe participante disponivel"
  	lRet := .F.
EndIf
CO3TMP->(dbCloseArea())

Return lRet

/*-------------------------------------------------------------------
{Protheus.doc} GCPVlrImov
Calculo do valor do bem imovel e verificacao dos 5% de garantia conforme lei 8666 art. 18

@author Alex Egydio
@since 17/10/2013
@version P11.90
--------------------------------------------------------------------*/
Function GCPVlrImov(oModel,lChkPgto)
Local aCnd		:= {}
Local oModelCO2 := oModel:GetModel("CO2DETAIL")
Local n1Cnt		:= 0
Local n2Cnt		:= 0
Local nRet		:= 0
Local lLote       	:= oModel:GetId() == 'GCPA201'
Local oModelCP4 	:= If(lLote, oModel:GetModel("CP3DETAIL"), Nil)

Default lChkPgto	:= .F.
//-- Lei 8.666/93 Art. 18 concorrÍncia para a venda de bens imÛveis
If	oModel:GetValue("CO1MASTER","CO1_MODALI")=="CC" .And. oModel:GetValue("CO1MASTER","CO1_GERDOC")=="2" 
	If lLote
		For n1Cnt := 1 To oModelCP4:Length()
			oModelCP4:GoLine( n1Cnt )
			If	!oModelCP4:IsDeleted()
				For n2Cnt := 1 To oModelCO2:Length()
					oModelCO2:GoLine( n2Cnt )
					If	!oModelCO2:IsDeleted()
						If	oModelCO2:GetValue("CO2_TPBEM")=="3"
							nRet += oModelCO2:GetValue("CO2_VLESTI") * oModelCO2:GetValue("CO2_QUANT")
						EndIf
					EndIf
				Next n2Cnt
			EndIf					 						
		Next n1Cnt	
	Else			
	For n1Cnt := 1 To oModelCO2:Length()
		oModelCO2:GoLine( n1Cnt )
		If	!oModelCO2:IsDeleted()
			If	oModelCO2:GetValue("CO2_TPBEM")=="3"
				nRet += oModelCO2:GetValue("CO2_VLESTI") * oModelCO2:GetValue("CO2_QUANT")
			EndIf
		EndIf
	Next
	EndIf		
	
	
	If	lChkPgto
		aCnd := Condicao(nRet,oModel:GetValue("CO1MASTER","CO1_CONDPG"),,oModel:GetValue("CO1MASTER","CO1_DATARP"))
		For n1Cnt := 1 To Len(aCnd)
			If	DToS(aCnd[n1Cnt,1])==DToS(oModel:GetValue("CO1MASTER","CO1_DATARP"))
				If	! ( ( ( aCnd[n1Cnt,2] * 100 ) / nRet ) >= 5 )
					nRet := 0
				EndIf
			EndIf
		Next
	EndIf
EndIf
Return(nRet)

/*-------------------------------------------------------------------
{Protheus.doc} GCPXComCen
Monta a interface de tela para compra centralizada.

@author Rodrigo Toledo 
@since 27/12/2012
@version P11.90
--------------------------------------------------------------------*/
Function GCPXComCen(oLbx,cQuery,lWndManutEdit,aDados)
Local aArea	  := GetArea()
Local aHeadC1 := CriaHeader(Nil,Nil,Nil,"SC1")
Local aVetTst := {}
Local aVetor  := {}
Local nY	  := 0

If MaComCent()
	aDados := {}
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"ARQTRB")
	
	TcFieldAll("ARQTRB")
	While ARQTRB->(!Eof())
		aVetor := {}		
		If FindFunction("ValidaCNI") .And. ValidaCNI()
			If lWndManutEdit
				If ExistBlock("GCP2HEAD")
			   		aVetTst := Execblock("GCP2HEAD",.F.,.F. ,{ARQTRB->C1_NUMPR,aVetor})
			   		If ValType(aVetTst) == "A"
			 			aVetor := aVetTst
			   		EndIf
				EndIf
			Else
				aAdd(aVetor,.F.)
			EndIf
		Else
			aAdd(aVetor,.F.)
		EndIf
		
		For nY := 1 To Len(aHeadC1)-2
			If SC1->(FieldPos(aHeadC1[nY,2] ) ) > 0 .And. !Empty(ARQTRB->(FieldGet(FieldPos(aHeadC1[nY,2]))))
				aAdd(aVetor,ARQTRB->(FieldGet(FieldPos(aHeadC1[nY,2]))))
			Else
				aAdd(aVetor,CriaVar(aHeadC1[nY,2]))
			EndIf
		Next nY
		aAdd(aDados,aVetor)
		ARQTRB->(dbSkip())
	End
	ARQTRB->(dbCloseArea())
	
	If ValType(oLbx) == "O"
		oLbx:SetArray(aDados)
		oLbx:bLine := GCAbLine(aDados)
		oLbx:Refresh()
	EndIf
EndIf

RestArea(aArea)
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPWHEGERD()
FunÁ„o para habilitar a ediÁ„o do campo GERDOC se a modalidade do edital for CC ou DL.
ValidaÁ„o no campo when do CO1_GERDOC
@author antenor.silva
@return LÛgico para identificar se a consulta foi bem sucedida.
@since 12/11/2013
@version P11.9
/*/
//-------------------------------------------------------------------
Function GCPWHEGERD()
Local lRet	:= FWFLDGET("CO1_MODALI") $ "CC|DL" .And. FwFldGet("CO1_SRP")=="2"
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPCNet
Rotina respons·vel pela integraÁ„o com o ComprasNet

@author guilherme.pimentel

@param oModel - Modelo de dados
@return lRet
@since 11/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GCPCNet(oModel)
Local lRet := .T.
Local oWS  := Nil
Local nX   := 0
Local nY   := 0

oWS := WSIntegracaoSistemasExternosService():New()

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	// <IdentificacaoLicitacao>
	oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cNumeroUasg := oModel:GetValue('CO1MASTER','CO1_CODORG') // Preencher com cÛdigo que ser· colocado no org„o
	oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cModalidadeLicitacao := '05' // Preg„o 
	oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cNumeroLicitacao := Substr(oModel:GetValue('CO1MASTER','CO1_CODEDT'),1,6) // Pegar 6 PosiÁıes
	oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cAnoLicitacao := Str(Year(oModel:GetValue('CO1MASTER','CO1_DTABER')),4) // Somente o Ano
	
	lRet := oWS:excluirLicitacaoSISPP()

Else
	// --POR ITEM
	If oModel:GetValue('CO1MASTER','CO1_AVAL') == '1' 
	
		// <IdentificacaoLicitacao>
		oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cNumeroUasg := oModel:GetValue('CO1MASTER','CO1_CODORG') // Preencher com cÛdigo que ser· colocado no org„o
		oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cModalidadeLicitacao := '05' // Preg„o 
		oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cNumeroLicitacao := Substr(oModel:GetValue('CO1MASTER','CO1_CODEDT'),1,6) // Pegar 6 PosiÁıes
		oWS:oWSincluirLicitacaoSISPPIdentificacaoLicitacao:cAnoLicitacao := Str(Year(oModel:GetValue('CO1MASTER','CO1_DTABER')),4) // Somente o Ano
					
		// <DadosLicitacao>
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cTipoLicitacao := '1' //Menor PreÁo
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cFormaRealizacao := '1' //Eletronica
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cNumeroProcesso := oModel:GetValue('CO1MASTER','CO1_NUMPRO')
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cEqualizacaoICMS := 'N'
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cLicitacaoInternacional := 'N' //Somente valido para concorrencia
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cQuantidadeItens := AllTrim(Str(oModel:GetModel('CO2DETAIL'):Length()))
		//oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cJustificativaNaoUtilizacaoPregao := '' //A modalidade ser· preg„o
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cObjeto := oModel:GetValue('CO1MASTER','CO1_OBJETO')
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cInformacoesGerais := oModel:GetValue('CO1MASTER','CO1_OBS1')
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cLicitacaoExclusivaMEEPPCooperativas := '' // AVALIAR!
		oWS:oWSincluirLicitacaoSISPPDadosLicitacao:cObrasServicosEngenharia := IIF(oModel:GetValue('CO1MASTER','CO1_OBS1')=='1','S','N')
		//WSDATA   oWSRecurso                AS IntegracaoSistemasExternosService_RecursoLicitacao OPTIONAL
		//WSDATA   oWSResponsavelAutorizacao AS IntegracaoSistemasExternosService_ResponsavelLicitacao OPTIONAL
		
		If (lRet := oWS:incluirLicitacaoSISPP())
			//Itens da licitaÁ„o
			For nX := 1 To oModel:GetModel('CO2DETAIL'):Length()
				If lRet
					// <IdentificacaoLicitacao>
					oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cNumeroUasg := oModel:GetValue('CO1MASTER','CO1_CODORG') // Preencher com cÛdigo que ser· colocado no org„o
					oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cModalidadeLicitacao := '05' // Preg„o 
					oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cNumeroLicitacao := Substr(oModel:GetValue('CO1MASTER','CO1_CODEDT'),1,6) // Pegar 6 PosiÁıes
					oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cAnoLicitacao := Str(Year(oModel:GetValue('CO1MASTER','CO1_DTABER')),4) // Somente o Ano
		
					// <ItensLicitacao>
					oWS:oWSincluirItensLicitacaoItensLicitacao:cNumeroItem := oModel:GetValue('CO2DETAIL','CO2_ITEM')
					oWS:oWSincluirItensLicitacaoItensLicitacao:cTipoItem := '1'
					oWS:oWSincluirItensLicitacaoItensLicitacao:cCodigoCatalogo := oModel:GetValue('CO2DETAIL','CO2_CODPRO') //CÛdigo do produto no CATMAT
					oWS:oWSincluirItensLicitacaoItensLicitacao:cDescricaoDetalhada := oModel:GetValue('CO2DETAIL','CO2_DESCR')
					oWS:oWSincluirItensLicitacaoItensLicitacao:cQuantidadeTotal := AllTrim(Str(oModel:GetValue('CO2DETAIL','CO2_QUANT')))
					oWS:oWSincluirItensLicitacaoItensLicitacao:cUnidadeFornecimento := oModel:GetValue('CO2DETAIL','CO2_UM') // Recuperar a descricao da unidade de medida, deve estra igual ao CATMAT
					//oWS:oWSincluirItensLicitacaoItensLicitacao:cSiglaUnidadeFornecimento := oModel:GetValue('CO2DETAIL','CO2_UM') //Verificar sigla correta no CATMAT
					//oWs:oWSincluirItensLicitacaoItensLicitacao:cCapacidadeUnidadeMedida :=  //N„o obrigatorio
					oWS:oWSincluirItensLicitacaoItensLicitacao:cSiglaUnidadeMedida := oModel:GetValue('CO2DETAIL','CO2_UM') // Verificar CATMAT
					oWS:oWSincluirItensLicitacaoItensLicitacao:cCriterioJulgamento := '1'
					oWS:oWSincluirItensLicitacaoItensLicitacao:cValorTotalEstimado := oModel:GetValue('CO2DETAIL','CO2_QUANT')*oModel:GetValue('CO2DETAIL','CO2_VLESTI')
					oWS:oWSincluirItensLicitacaoItensLicitacao:cNumeroGrupo := '' //Lote
					oWS:oWSincluirItensLicitacaoItensLicitacao:cTratamentoDecreto7174 := 'N'
					
					//<Beneficio> N„o h· tratamento no sistema para isso
					//oWSLocaisEntrega - Opcionais         
					//oWSPesquisasPrecoMercado - Opcionais  
					//oWSFatoresEqualizacaoICMS - Opcionais
					
					lRet := oWS:incluirLicitacaoSISPP()
				EndIf
			
			Next nX
			
		EndIf
	
	Else
	// --POR LOTE
		For nX := 1 to oModel:GetModel('CP3DETAIL'):Length()
			// <IdentificacaoLicitacao>
			oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cNumeroUasg := oModel:GetValue('CO1MASTER','CO1_CODORG') // Preencher com cÛdigo que ser· colocado no org„o
			oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cModalidadeLicitacao := '05' // Preg„o 
			oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cNumeroLicitacao := Substr(oModel:GetValue('CO1MASTER','CO1_CODEDT'),1,6) // Pegar 6 PosiÁıes
			oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cAnoLicitacao := Str(Year(oModel:GetValue('CO1MASTER','CO1_DTABER')),4) // Somente o Ano
		
			// <GruposPrecoGlobal>
			oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cNumeroGrupo := oModel:GetValue('CP3DETAIL','CP3_LOTE') 
			// -- Os campos abaixo n„o s„o obrigatÛrios e em alguns casos nao temos algo compativel com a informaÁ„o desejada
			//oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cTipoBeneficio :=  
			//oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cJustificativaFormacao := 
			//oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cNumeroGrupoParticipacaoExclusiva := 
			//oWS:oWSincluirGruposPrecoGlobalIdentificacaoLicitacao:cPercentualMargemPreferencia := 
			
			If (lret := oWS:incluirGruposPrecoGlobal())
				For nY := 1 to oModel:GetModel('CO2DETAIL'):Length()
					If lRet
						// <IdentificacaoLicitacao>
						oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cNumeroUasg := oModel:GetValue('CO1MASTER','CO1_CODORG') // Preencher com cÛdigo que ser· colocado no org„o
						oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cModalidadeLicitacao := '05' // Preg„o 
						oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cNumeroLicitacao := Substr(oModel:GetValue('CO1MASTER','CO1_CODEDT'),1,6) // Pegar 6 PosiÁıes
						oWS:oWSincluirItensLicitacaoIdentificacaoLicitacao:cAnoLicitacao := Str(Year(oModel:GetValue('CO1MASTER','CO1_DTABER')),4) // Somente o Ano
			
						// <ItensLicitacao>
						oWS:oWSincluirItensLicitacaoItensLicitacao:cNumeroItem := oModel:GetValue('CO2DETAIL','CO2_ITEM')
						oWS:oWSincluirItensLicitacaoItensLicitacao:cTipoItem := '1'
						oWS:oWSincluirItensLicitacaoItensLicitacao:cCodigoCatalogo := oModel:GetValue('CO2DETAIL','CO2_CODPRO') //CÛdigo do produto no CATMAT
						oWS:oWSincluirItensLicitacaoItensLicitacao:cDescricaoDetalhada := oModel:GetValue('CO2DETAIL','CO2_DESCR')
						oWS:oWSincluirItensLicitacaoItensLicitacao:cQuantidadeTotal := AllTrim(Str(oModel:GetValue('CO2DETAIL','CO2_QUANT')))
						oWS:oWSincluirItensLicitacaoItensLicitacao:cUnidadeFornecimento := oModel:GetValue('CO2DETAIL','CO2_UM') // Recuperar a descricao da unidade de medida, deve estra igual ao CATMAT
						//oWS:oWSincluirItensLicitacaoItensLicitacao:cSiglaUnidadeFornecimento := oModel:GetValue('CO2DETAIL','CO2_UM') //Verificar sigla correta no CATMAT
						//oWs:oWSincluirItensLicitacaoItensLicitacao:cCapacidadeUnidadeMedida :=  //N„o obrigatorio
						oWS:oWSincluirItensLicitacaoItensLicitacao:cSiglaUnidadeMedida := oModel:GetValue('CO2DETAIL','CO2_UM') // Verificar CATMAT
						oWS:oWSincluirItensLicitacaoItensLicitacao:cCriterioJulgamento := '1'
						oWS:oWSincluirItensLicitacaoItensLicitacao:cValorTotalEstimado := oModel:GetValue('CO2DETAIL','CO2_QUANT')*oModel:GetValue('CO2DETAIL','CO2_VLESTI')
						oWS:oWSincluirItensLicitacaoItensLicitacao:cNumeroGrupo := oModel:GetValue('CP3DETAIL','CP3_LOTE') //Lote
						oWS:oWSincluirItensLicitacaoItensLicitacao:cTratamentoDecreto7174 := 'N'
						
						//<Beneficio> N„o h· tratamento no sistema para isso
						//oWSLocaisEntrega - Opcionais         
						//oWSPesquisasPrecoMercado - Opcionais  
						//oWSFatoresEqualizacaoICMS - Opcionais
						
					EndIf
				
				Next nY
			EndIf
		Next nX
	
	EndIf
	
EndIf

If Empty(lRet)
	lRet := .F.
EndIf

Return lret
/*-------------------------------------------------------------------
{Protheus.doc} BuscaScm
Funcao de busca da usada pela tela de 
inclusao da analise de mercado via solicitacao de compra. 

@author Leonardo Quintania
@since 27/11/2013
@version P11.90
--------------------------------------------------------------------*/
Static Function BuscaScm(aDados,cPesq,nPosAtu,nIndex,aHeadC1)
Local nPos
//Definicao do criterio de pesquisa
If nIndex == 1
	nPos:= aScan(aDados,{|x| RTrim(cPesq) $ RTrim(x[aScan(aHeadC1,{|x| Trim(x[2])=="C1_NUM"}) + 1]) + RTrim(x[aScan(aHeadC1,{|x| Trim(x[2])=="C1_ITEM"}) + 1])},nPosAtu + 1)
ElseIf nIndex == 2
	nPos:= aScan(aDados,{|x| RTrim(cPesq) $ RTrim(x[aScan(aHeadC1,{|x| Trim(x[2])=="C1_PRODUTO"}) + 1])},nPosAtu + 1)
ElseIf nIndex == 3
	nPos:= aScan(aDados,{|x| RTrim(cPesq) $ RTrim(x[aScan(aHeadC1,{|x| Trim(x[2])=="C1_DESCRI"}) + 1])},nPosAtu + 1)
EndIf

If nPos == 0
	Help("",1,"GCP02BUS") //"InformaÁ„o n„o localizada"
	nPos:= 1
Endif

Return nPos

/*-------------------------------------------------------------------
{Protheus.doc} GCAFilter
Filtro recursivo - SC de|ate
@param  aData	Itens disponiveis para selecao
@param  aHeadC1	Itens disponiveis para selecao
@param  aRetFil	Retorna da selecao dos parametros
@author Leonardo Quintania
@since 27/11/2013
@version P11.90
--------------------------------------------------------------------*/
Static Function GCAFilter( aData, aHeadC1, aRetFil, cAliasTmp )
Local nX		:= 0
Local nY		:= 0
Local aAuxData	:= {}
Local aVetor := {}

aData := {}
dbSelectArea(cAliasTmp)
dbGoTop()
If (cAliasTmp)->(!Eof())
	TcFieldAll(cAliasTmp)
	While (cAliasTmp)->(!Eof())
		aVetor:= {}
		aAdd( aVetor, .F. )
		For nY:= 1 To Len(aHeadC1)-2
			If SC1->(FieldPos(aHeadC1[nY,2] ) ) > 0 .And. !Empty((cAliasTmp)->(FieldGet(FieldPos(aHeadC1[nY,2]))))
				aAdd(aVetor,(cAliasTmp)->(FieldGet(FieldPos(aHeadC1[nY,2]))))
			Else
				aAdd(aVetor,CriaVar(aHeadC1[nY,2]))
			EndIf
		Next nY
		aAdd( aData , aVetor )
		(cAliasTmp)->(dbSkip())
	End
EndIf

aEval( aData, { |y| nX++, If( aRetFil[1] <= aData[nX][ aScan( aHeadC1, { |z| Trim( z[2] ) == 'C1_NUM' } ) + 1] .And. aRetFil[2] >= aData[nX][ aScan( aHeadC1, { |z| Trim( z[2] ) == 'C1_NUM' } ) + 1], aAdd( aAuxData, y ), Nil ) }, oLbx:Refresh() )

aData := aClone( aAuxData )

oLbx:SetArray( aData )
oLbx:bLine := GCAbLine( aData )
oLbx:Refresh()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPXVldCnd
ValidaÁ„o da existencia da condiÁ„o de execuÁ„o 

@author guilherme.pimentel

@return lRet
@since 28/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function GCPXVldCnd(oModel,cField,cValue,cOldValue)
Local lRet  := .T.
Local lCond := FWFldGet(cField) 

If AT('(',FWFldGet(cField)) > 0
	lCond := Substr(lCond,0,AT('(',FWFldGet(cField) )-1)
End 

lRet := FindFunction(lCond)

If !lRet
	Help("",1,"A017VldCnd",,"FunÁ„o n„o encontrada no repositÛrio. Favor verificar.",4,1)
EndIf

Return lRet
/*-------------------------------------------------------------------
{Protheus.doc} GCPXAndOk
Verifica o status dos Lotes e Produtos para permitir o andamento do edital

@author Alex Egydio
@since 30/11/2013
@version P11.90
--------------------------------------------------------------------*/
Function GCPXAndOk(oModel)
Local cMsg		:= ""
Local lRet		:= .F.
Local n1Cnt		:= 0
Local oModelCO1	:= oModel:GetModel("CO1MASTER")
Local lLote		:= (oModelCO1:GetValue("CO1_AVAL")=="2")
Local cEtapa	:= oModelCO1:GetValue("CO1_ETAPA") 
Local oModelCP3	:= NIL

//-- Lotes
If	lLote
	oModelCP3 := oModel:GetModel("CP3DETAIL")
	For n1Cnt := 1 To oModelCP3:Length()
		oModelCP3:GoLine( n1Cnt )
		If	!oModelCP3:IsDeleted()
			If	oModelCP3:GetValue("CP3_STATUS")$"1|4"
				lRet := GCPXAndPr(oModel,cEtapa)
				If	lRet
					Exit
				EndIf
			EndIf
		EndIf
		If	lRet
			Exit
		EndIf
	Next
	If	!lRet
		cMsg:=STR0046	//"Verifique o status dos Lotes, Produtos e Licitantes, pois n„o permitem o andamento do Edital!"
	EndIf
Else
	lRet := GCPXAndPr(oModel,cEtapa)
	If	!lRet
		cMsg:=STR0045	//"Verifique o status dos Produtos e Licitantes, pois n„o permitem o andamento do Edital!"
	EndIf
EndIf

If	!lRet
	Help("",1,"GCPXAndOk",,cMsg,4,1)
EndIf

Return lRet
/*-------------------------------------------------------------------
{Protheus.doc} GCPXAndPr
Verifica o status dos produtos para permitir o andamento do edital

@author Alex Egydio
@since 30/11/2013
@version P11.90
--------------------------------------------------------------------*/
Function GCPXAndPr(oModel,cEtapa)
Local lRet		:= .F.
Local n1Cnt		:= 0
Local oModelCO2 := oModel:GetModel("CO2DETAIL")

For n1Cnt := 1 To oModelCO2:Length()
	oModelCO2:GoLine( n1Cnt )
	If	!oModelCO2:IsDeleted()
		If	oModelCO2:GetValue("CO2_STATUS")$"1|4"
			//-- Analisa o status dos licitante apenas se estiver nas etapas de Julgamento e Adjudicacao
			If	cEtapa$"JP|AD"
				lRet := GCPXAndLc(oModel)
			Else
				lRet := .T.
			EndIf
			Exit
		EndIf
	EndIf
Next

Return lRet
/*-------------------------------------------------------------------
{Protheus.doc} GCPXAndLc
Verifica o status dos licitantes para permitir o andamento do edital

@author Alex Egydio
@since 30/11/2013
@version P11.90
--------------------------------------------------------------------*/
Function GCPXAndLc(oModel)
Local lRet		:= .F.
Local n1Cnt		:= 0
Local oModelCO3 := oModel:GetModel("CO3DETAIL")

For n1Cnt := 1 To oModelCO3:Length()
	oModelCO3:GoLine( n1Cnt )
	If	!oModelCO3:IsDeleted()
		If	oModelCO3:GetValue("CO3_STATUS")$"1|4|5|7"
			lRet := .T.
			Exit
		EndIf
	EndIf
Next

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GCPXQtdLic
Quantidade licitada do Org„o participante n„o pode ficar zerada

@author Taniel Balsanelli
@param cCPIModel
@since 11/12/2013
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------

Function GCPXQtdLic(cCPIModel)
Local oModel  := FWModelActive()
Local oModCPI := oModel:GetModel(cCPIModel)  
Local oModCO2 := oModel:GetModel('CO2DETAIL')
Local lRet    := .T.
Local nQtdLic := 0


If !oModCPI:IsDeleted()
	nQtdLic := oModCPI:GetValue('CPI_QTDLIC')
	If nQtdLic == 0
    		lRet := .F.
    		Help("",1,"A200QtdLic",,STR0047+oModCO2:GetValue('CO2_CODPRO') ,4,1)//"A quantidade deve ser maior que zero(0). Produto: "                                                                                                                                                                                                                                                                                                                                                                                                                                                                		    								
	EndIf 
EndIf

Return lRet


/*-------------------------------------------------------------------
{Protheus.doc} GCPWHENSRP()
Habilita o campo SRP somente quando a modalidade for pregao ou concorrencia menor preco

@author Taniel Balsanelli
@since 12/12/2013
@version P11.90
--------------------------------------------------------------------*/
Function GCPWHENSRP()
Local lRet   := FWFLDGET("CO1_MODALI") $ "CC|PG" .And. FWFLDGET("CO1_TIPO") <> "MT"
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPIncPreF(aDados)
FunÁ„o que inclui um prÈ fornecedor

@author Matheus Lando
@since 02/12/2013
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function GCPIncPreF(aDados)
Local lRet 			:= .F.
Local oModel  			:= FWLoadModel('GCPA003')
Local oCO6Master  	:= oModel:GetModel('CO6MASTER')

oModel:SetOperation(3)                                 
oModel:Activate()

oCO6Master:SetValue('CO6_CODIGO',aDados[1])
oCO6Master:SetValue('CO6_TIPO',aDados[2])
oCO6Master:SetValue('CO6_CNPJ',aDados[3])
oCO6Master:SetValue('CO6_NOME',Trim(aDados[4]))
oCO6Master:SetValue('CO6_LOJFOR',aDados[5])

If oModel:VldData()
	lRet := .T.  
	oModel:CommitData()	
EndIf	

oModel:DeActivate()		

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPWorkDay( dDate1 , nDias , lSaturday , lSunday , lHoliday )
Retorna a data somada com a quantidade de dias ˙teis informada.

@author Antenor Silva
@since 07/02/2014
@version P11.90
@return lRet
/*/
//-------------------------------------------------------------------
Function GCPWorkDay( dDate1 , nDias , lSaturday , lSunday , lHoliday )
Local aHoliday		:= RetFeriados()
Local nX			:= 0

Default lSaturday	:= .T.
Default lSunday  	:= .T.
Default lHoliday 	:= .T.

For nX := 1 To nDias
	lOk := .T.
	While lOk
		If Dow(dDate1) == 1 .And. !lSunday
			dDate1++
		ElseIf Dow(dDate1) == 7 .And. !lSaturday
			dDate1++
		ElseIf Ascan(aHoliday,DTOS(dDate1)) > 0 .And. lHoliday
			dDate1++
		Else
			dDate1++
			lOk := .F.
		EndIf   
	End
Next nX

Return dDate1

//-------------------------------------------------------------------
/*/{Protheus.doc} ValPrzEnt( )
//Valida a Data do prazo de entrega do licitante CO3_PRZENT

@author JosÈ Eul·lio
@since 15/09/2014
@version P12
@return lRet
/*/
//-------------------------------------------------------------------
Function ValPrzEnt()
Local lRet 	 	:= .T.
Local oModel   	:= FWModelActive()
Local lMVC		 	:= ValType(oModel) <> "U"
Local oModCO3     := If(lMVC, oModel:GetModel('CO3DETAIL'), Nil) 

If lMVC
	If oModCO3:GetValue("CO3_PRZENT") < dDataBase
		Help('',1,'A200PRZENT') //Data inv·lida // O valor dever· ser igual ou maior que a Data Base
		lRet := .F.
	EndIf
Else
	If M->CO3_PRZENT < dDataBase
		Help('',1,'A200PRZENT') //Data inv·lida // O valor dever· ser igual ou maior que a Data Base
		lRet := .F.
	EndIf				
EndIf

Return(lRet)