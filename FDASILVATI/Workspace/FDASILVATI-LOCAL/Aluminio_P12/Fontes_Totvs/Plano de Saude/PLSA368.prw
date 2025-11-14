#Include "Plsmger.ch"
#Include "Plsa476.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "Colors.ch"
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSAB8O
Cadastro de Contrato Preestabelecido X Procedimentos

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Function PLSA368()
Private aRotina   := MenuDef()
Private cCadastro := "RDA X Contrato Preestabelecido" 
Private cCodPSA	  := ""

B8O->(DbSetOrder(1))
B8O->(DbGoTop())
B8O->(mBrowse(06,01,22,75,"B8O",,,20))

Return Nil

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu da rotina

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
Private aRotina := {{ STR0001 , 'AxPesqui' , 0 ,K_Pesquisar	  ,0 ,.F.},; //"Pesquisar"
{ STR0002 , 'PLSB8OMov' , 0 ,K_Visualizar ,0 ,Nil},; //"Visualizar"
{ STR0003 , 'PLSB8OMov' , 0 ,K_Incluir	  ,0 ,Nil},; //"Incluir"
{ STR0004 , 'PLSB8OMov' , 0 ,K_Alterar	  ,0 ,Nil},; //"Alterar"
{ STR0005 , 'PLSB8OMov' , 0 ,K_Excluir	  ,0 ,Nil} } //"Excluir"
Return(aRotina)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSB8OMov
Manutencao da rotina

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Function PLSB8OMov(cAlias,nReg,nOpc)
Local I__f 	:= 0
Local nOpca		:= 0
Local nFor		:= 0
Local aPosObj	:= {}
Local aObjects	:= {}
Local aSize		:= {}
Local aInfo		:= {}
Local aCabB8P	:= {}
Local aDadB8P	:= {}
Local aTrbB8P	:= {}
Local lLock 	:= .F.
Local nOpcx		:= nOpc
Local oDlgFolder
Local oEncB8O
Local oFolder
Local oFont
Local oDlg
Local aDifSize		:= {,,,,35,3,,}//array com dimenções para correção de telas na versão 12
Local cDesIte		:= "RDA x Contr. x Procedimento"
Private aCols		:= {}
Private aHeader:= {}
Private oBrwB8P

DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD

Store Header "B8P" TO aCabB8P For .T.

If nOpcx == K_Incluir
	Store COLS Blank "B8P" TO aDadB8P FROM aCabB8P
Else
	B8P->(DbSetOrder(1))
	If !B8P->(DbSeek(xFilial("B8P")+B8O->(B8O_CODINT+B8O_CODRDA+B8O_IDCOPR)))
		Store COLS Blank "B8P" TO aDadB8P FROM aCabB8P
	Else
		Store COLS "B8P" TO aDadB8P FROM aCabB8P VETTRAB aTrbB8P While B8P->(B8P_FILIAL+B8P_CODINT+B8P_CODRDA+B8P_IDCOPR) == xFilial("B8O")+B8O->(B8O_CODINT+B8O_CODRDA+B8O_IDCOPR)
	EndIf
	If Len(aDadB8P) == 0
		Store COLS Blank "B8P" TO aDadB8P FROM aCabB8P
	EndIf
EndIf

aSize	 := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 100, .T., .T. } )
AAdd( aObjects, { 100, 100, .T., .T. } )
aInfo	:= { aSize[1], aSize[2], aSize[3], aSize[4], 5, 5 }
aPosObj	:= MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlgFolder TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL

If nOpcx == K_Incluir
	Copy "B8O" TO Memory Blank
Else
	Copy "B8O" TO Memory
EndIf

cAlias:="B8O"
nReg := B8O->(RecNo())

if Val(GetVersao(.F.)) >= 12 //Valida versão 12
	oEncB8O := MSMGet():New(cAlias,nReg,nOpcx,,,,,aPosObj[1],,,,,,oDlgFolder,,,.F.)
	oBrwB8P := TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],nil,oDlgFolder,nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabB8P,aDadB8P,.F.,"B8P",nOpcx,cDesIte,nil,nil,nil,aTrbB8P,'PlsVldB8P',,,,,,,,,,,,aDifSize)
	oBrwB8P:bGotFocus := {||If(!Obrigatorio(oEncB8O:aGets, oEncB8O:aTela),oEncB8O:SetFocus(),.T.)}
Else
	oEncB8O := MSMGet():New(cAlias,nReg,nOpcx,,,,,aPosObj[1],,,,,,oDlgFolder,,,.F.)
	oBrwB8P := TPLSBrw():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],nil,oDlgFolder,nil,nil,nil,nil,nil,.T.,nil,.T.,nil,aCabB8P,aDadB8P,.F.,"B8P",nOpcx,cDesIte,nil,nil,nil,aTrbB8P,'PlsVldB8P',,)
	oBrwB8P:bGotFocus := {||If(!Obrigatorio(oEncB8O:aGets, oEncB8O:aTela),oEncB8O:SetFocus(),.T.)}
Endif

ACTIVATE MSDIALOG oDlgFolder ON INIT EnchoiceBar(oDlgFolder,{|| If( P476TudoOk(nOpcx) ,(PlsEndBrw(),nOpca := 1,oDlgFolder:End()),.F.)},{|| PlsEndBrw(), nOpca :=2 , oDlgFolder:End() },K_MsgDel)

If nOpca == K_OK
	If nOpcx <> K_Visualizar
		B8O->(DbGoTo(nReg))
		PLUPTENC("B8O",nOpc)
		aChave := {}
		aAdd(aChave,{"B8P_CODINT",M->B8O_CODINT})
		aAdd(aChave,{"B8P_CODRDA",M->B8O_CODRDA})
		aAdd(aChave,{"B8P_IDCOPR",M->B8O_IDCOPR})
		For nFor := 1 To Len(oBrwB8P:aCols)
			oBrwB8P:aCols[nFor,1] := M->B8O_CODINT
			oBrwB8P:aCols[nFor,2] := M->B8O_CODRDA
			oBrwB8P:aCols[nFor,3] := M->B8O_IDCOPR
		Next
		oBrwB8P:Grava(aChave)
	EndIf
EndIf

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} P476TudoOk
Validacao do botao confirmar

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Static Function P476TudoOk(nOpc)
Local lRet := .T.

B8O->(DbSetOrder(1))
B8O->(DbSeek(xFilial("B8O")+M->B8O_CODRDA+M->B8O_IDCOPR))
If nOpc == K_Incluir .And. !B8O->(Eof())
	Help("",1,"JAGRAVADO")
	Return .F.
EndIf

If ! (oBrwB8P:TudoOk())
	lRet := .F.
EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsVldB8P
Funcao de validacao de cadastro

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Function PlsVldB8P()
Local lRet     := .T.
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsVldB8P
Carrega a descricao do procedimento informado 

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Function PLB8OPRO()
Local lRet := .T.

If !Empty(M->B8P_CODPAD) .And. !Empty(M->B8P_CODPRO)
	M->B8P_DESPRO := Posicione("BR8",1,xFilial("BR8")+M->B8P_CODPAD+M->B8P_CODPRO,"BR8_DESCRI")
EndIf

If ReadVar() == "M->B8P_CODPRO"

	If Empty(M->B8P_CODPAD)
		MsgInfo(STR0024)//"É necessário informar o campo 'Cod.Tab.Pad.'"
		lRet := .F.		
	ElseIf !ExistCPO("BR8",M->B8P_CODPAD+M->B8P_CODPRO,1)
		lRet := .F.
	Endif

ElseIf ReadVar() == "M->B8P_CODPAD"

	If !ExistCPO("BR4",M->B8P_CODPAD,1)
		lRet := .F.
	EndIf

Endif

Return lRet
                  
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLB8OPesq
Consulta especifica de tipos de tabela  

@author    timoteo.bega
@since     29/04/2017
/*/
//------------------------------------------------------------------------------------------
Function PLB8OPesq()
Local lRet    := .F.
Local cCodPad := ""
Local cCodPSA := ""

If Type("M->B8P_CODPAD") <> "U"
	cCodPad := M->B8P_CODPAD
Endif

lRet := PLSPESPROC(cCodPad,.F.)
cCodPSA := BR8->BR8_CODPAD

Return lRet