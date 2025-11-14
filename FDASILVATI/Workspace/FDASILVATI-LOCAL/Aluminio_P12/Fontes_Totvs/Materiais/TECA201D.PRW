#Include 'Protheus.ch'
#Include 'FWMVCDEF.ch'   
#Include 'TECA201D.Ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTECA201D	บAutor  ณMicrosiga           บ Data ณ  03/26/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPermiss๕es da Area de trabalho dos contratos                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TECA201D

Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('AA1')
oBrowse:SetDescription(STR0001) //'Permissใo na มrea de Contratos'
oBrowse:Activate()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMenuDef   บAutor  ณMicrosiga           บ Data ณ  03/26/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria็ใo do MenuDef                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTECA201D                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "At201DCpP()" OPERATION 6 ACCESS 0  // "Copiar Permissใo"
ADD OPTION aRotina TITLE STR0003 ACTION "At201DApP(AA1->AA1_CODTEC)" OPERATION 7 ACCESS 0  // "Apagar Permissใo"
ADD OPTION aRotina TITLE STR0004 ACTION "At201DGrP(AA1->AA1_CODTEC)" OPERATION 8 ACCESS 0  // "Gerenciar Permiss๕es"

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAt201DCpP บAutor  ณMicrosiga           บ Data ณ  03/26/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCopia permiss๓es dos atendentes                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTECA201D                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function At201DCpP()

Local aAreaAA1 	:= AA1->(GetArea())
Local aPerm		:= {}
Local cPerg		:= "TEC201D1"
Local cAtendOr  := ""
Local cAtendDt	:= ""
Local cAtOrg	:= ""
Local cAtDst	:= ""
Local nX


Pergunte(cPerg)

cAtendOr := MV_PAR01
cAtendDt := MV_PAR02

DbSelectArea("AAZ")
AAZ->(DbSetOrder(1)) //AAZ_FILIAL+AAZ_CODTEC
If AAZ->(DbSeek(xFilial("AAZ")+cAtendOr))
	cAtOrg := xFilial("AAZ")+cAtendOr
	While AAZ->(!EOF()) .AND. cAtOrg == AAZ->(AAZ_FILIAL+AAZ_CODTEC)
		aAdd(aPerm,{AAZ->AAZ_CONTRT,AAZ->AAZ_TPPERM})
		AAZ->(DbSkip())
	End
EndIf

DbSetOrder(1) //AAZ_FILIAL+AAZ_CODTEC
If AAZ->(DbSeek(xFilial("AAZ")+cAtendDt))
	cAtDst := xFilial("AAZ")+cAtendDt
	While AAZ->(!EOF()) .AND. cAtDst == AAZ->(AAZ_FILIAL+AAZ_CODTEC)
		RecLock("AAZ",.F.)
		AAZ->(DbDelete())
		AAZ->(MsUnLock())
		AAZ->(DbSkip())
	End
EndIf

For nX := 1 To Len(aPerm)
	RecLock("AAZ",.T.)
	AAZ->AAZ_FILIAL := xFilial("AAZ")
	AAZ->AAZ_CODTEC := cAtendDt
	AAZ->AAZ_CONTRT := aPerm[nX][1]
	AAZ->AAZ_TPPERM := aPerm[nX][2]
	AAZ->(MsUnLock())
Next

RestArea(aAreaAA1)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAt201DApP บAutor  ณMicrosiga           บ Data ณ  03/27/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga as permiss๕es do atendente                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTECA201D                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function At201DApP(cAtend)

Local aArea	:= GetArea()
Local lResp	:= .F.

Default cAtend := AA1->AA1_CODTEC

DbSelectArea("AAZ")
AAZ->(DbSetOrder(1)) //AAZ_FILIAL+AAZ_CODTEC
If AAZ->(DbSeek(xFilial("AAZ")+cAtend))
	cTec := xFilial("AAZ")+cAtend
	lResp := MsgNoYes(STR0005) //"Deseja excluir as permiss๕es?"
	If lResp
		While AAZ->(!EOF()) .AND. cTec == AAZ->(AAZ_FILIAL+AAZ_CODTEC)
			RecLock("AAZ",.F.)
			AAZ->(DbDelete())
			AAZ->(MsUnLock())
			AAZ->(DbSkip())
		End
	EndIf
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAt201DGrP บAutor  ณMicrosiga           บ Data ณ  03/27/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGerencia as permiss๕es                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณTECA201D                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function At201DGrP(cAtend)

Local aArea 	:= GetArea()
Local aTree	  	:= {}
Local aAreaAA1	:= {}
Local oTree	  	:= Nil
Local cAlias	:= "AA1"
Local aGetCpos	:= {}
Local lOk 		:= .T.
Local oDlg
Local nX
Local lRet			:= .T.
Local cArquivo		:= CriaTrab(,.F.)
Local aMenu	   		:= {}
Local lChgCols 		:= .F.
Local cFilter 		:= AA1->(DbFilter())
Local nRecAA1		:= 0

PRIVATE cCadastro	:= STR0006 //"Gerenciar permiss๕es"
Private aObj		:= {}
Private oGd			:= {Nil,Nil,Nil}

Default cAtend := AA1->AA1_CODTEC

RegToMemory( cAlias, Inclui )

Begin Transaction

MENU oMenu POPUP

MENUITEM STR0007 ACTION (MngItem(3,@oTree,@aTree,"1",cArquivo,cAtend),RestArea(aArea), Nil)) //"Incluir Cliente"
MENUITEM STR0008 ACTION (MngItem(3,@oTree,@aTree,"2",cArquivo,cAtend),RestArea(aArea), Nil)) //"Incluir Contrato"
MENUITEM STR0009 ACTION (MngItem(5,@oTree,@aTree,,cArquivo,cAtend),RestArea(aArea))) //"Excluir"

ENDMENU

oMenu:aItems[1]:Enable()
oMenu:aItems[2]:Disable()
oMenu:aItems[3]:Disable()

lRet := At201Dlg(cCadastro,@oMenu,@oTree,@aTree,,{||AX201CMenu(@oMenu,oTree,.T.,cArquivo)},@lOk,aMenu,@oDlg,3)
  
If !lRet
	DisarmTransaction()
EndIf	

End Transaction

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAt201Dlg  บAutor  ณMicrosiga           บ Data ณ  03/28/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function At201Dlg(cTitle,oMenu,oTree,aTree,cFilhos,bChange,lConfirma,aMenu,oDlg,nOpcx)

Local oPanel
Local aSVAlias	:= {}
Local aHeadGD	:= {}
Local aColsGD	:= {}
Local nTop      := oMainWnd:nTop+35
Local nLeft     := oMainWnd:nLeft+10
Local nBottom   := oMainWnd:nBottom-12
Local nRight    := oMainWnd:nRight-10
Local nBottomEn	:= 0
Local nOldEnch	:= 3
Local oFont
Local aButtons  := {}
Local nX        := 0
Local lMemory	:= .F.
Local oGetProd	:= Nil
Local nGdOpc	:= IIf(INCLUI .OR. ALTERA,GD_INSERT+GD_UPDATE+GD_DELETE,0)
Local lRet		:= .F.
Local aCampos	:= {}
Local aFolder	:= {}
Local oPanelTree
Local oPanelMsmGet
Local oPanelGD
Local oLayer := FWLayer():new()

Private aTELA[0][0]
Private aGETS[0]

DEFAULT bChange := {|| Nil }
DEFAULT cFilhos := "AA1,SA1,AAH"// Alias que sao amarrados ao TREE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega as variaveis de memoria do AF1.              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory("AA1",.F.)
RegToMemory("SA1",.T.)
RegToMemory("AAH",.T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAltera as variaveis de controle de inclusao/alteracao paraณ
//ณnao gerar erros nos inicializadores padrao da tabela AF3  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
INCLUI	:= .T.
ALTERA	:= .F.

DEFINE FONT oFont NAME "Arial" SIZE 0, -10
DEFINE MSDIALOG oDlg TITLE cTitle OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight
oDlg:lMaximized := .T.

For nx := 1 to Len(aMenu)
	Aadd(aButtons,{aMenu[nx][3],aMenu[nx][2],aMenu[nx][1],aMenu[nx][1],{|| .T.}})
Next

//Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botใo de fechar
oLayer:init(oDlg,.F.)

//Cria as colunas do Layer
oLayer:addCollumn('Col01',40,.F.)
oLayer:addCollumn('Col02',60,.F.)

//Adiciona Janelas as colunas
oLayer:addWindow('Col01','C1_Win01',,100,.F.,.F.,)

oLayer:addWindow('Col02','C2_Win01',,100,.F.,.T.,)

oLayer:setColSplit ('Col02',CONTROL_ALIGN_ALLCLIENT,,)

oPanelTree := oLayer:getWinPanel('Col01','C1_Win01')
oPanelMsmGet := oLayer:getWinPanel('Col02','C2_Win01')

aAdd(aSVAlias,"AAH")
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"SA1")
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"AA1")
aAdd(aObj,{MsMGet():New("AA1",AA1->(RecNo()),2,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet),aClone(aGets),aClone(aTela),Nil,Nil,Nil})
aObj[3][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT

oTree := DBTree():New(14, 2,((oDLg:nBottom-oDLg:nTop)/2)-25, 150, oPanelTree,,,.T.)
oTree:Cargo := {}

oTree:SetFont(oFont)
oTree:Align 	:= CONTROL_ALIGN_ALLCLIENT
oTree:bChange 	:= {|| At201View(@oPanelMsmGet,@oLayer,@oPanelGD,@oTree,@aSVAlias,{0,0,nBottomEn,(nRight-nLeft)/2-145},@nOldEnch,@oPanel,nOpcx),Eval(bChange)}
oTree:lShowHint	:= .F.
oTree:bRClicked:=  {|oObj,nX,nY| oMenu:Activate( nX-30, nY-100, oObj )}

At201ExAAZ(AA1->AA1_CODTEC,oTree)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lRet:=.T.,oDlg:End()},{|| lRet:=.F.,oDlg:End()})

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTECA201D  บAutor  ณMicrosiga           บ Data ณ  04/07/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe registros para o atendente na AAZ        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function At201ExAAZ(cNomAtend,oTree)

Local aAreaAAZ 	:= AAZ->(GetArea())
Local aCont		:= {}
Local cCliOrig		:= ""
Local cCliAnt		:= ""
Local nX			:= 0
Local cCodCli 		:= ""
Local cLjCli 		:= ""
Local cContrato	:= ""
Local cTpPermi		:= ""
Local cCgContr		:= ""

DbSelectArea("AAZ")
AAZ->(DbSetorder(1)) //AAZ_FILIAL+AAZ_CODTEC
If AAZ->(DbSeek(xFilial("AAZ")+cNomAtend))   
	
	DbSelectArea("AA1")
	AA1->(DbSetOrder(1)) //AA1_FILIAL+AA1_CODTEC
	If AA1->(DbSeek(xFilial("AA1")+cNomAtend))
		oTree:AddItem(STR0010+AA1->AA1_CODTEC+" - "+Capital(AA1->AA1_NOMTEC),"AA1"+StrZero(AA1->(RecNo()),15),"BMPUSER","BMPUSER",,,1) //"Atendente: "
	EndIf
	
	cChav	:= xFilial("AAZ")+cNomAtend
	While AAZ->(!EOF()) .AND. cChav == AAZ->(AAZ_FILIAL+AAZ_CODTEC)
		
		cContrato	:= AAZ->AAZ_CONTRT
		cTpPermi	:= AAZ->AAZ_TPPERM
		
		DbSelectArea("AAH")
		AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
		If AAH->(DbSeek(xFilial("AAH")+cContrato))
			cCodCli := AAH->AAH_CODCLI
			cLjCli	:= AAH->AAH_LOJA
		EndIf
		
		aAdd(aCont,{cCodCli,cLjCli,cContrato,cTpPermi})
		
		AAZ->(DbSkip())
	End
	
	aSort(aCont,,,{|x,y| x[1]+x[2] > y[1]+y[2]})
	
	For nX := 1 to Len(aCont)
	
	    DbSelectArea("AAH")
	    AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
	    If AAH->(DbSeek(xFilial("AAH")+aCont[nX][3]))
		    cCgContr := "AAH"+cValToChar(AAH->(RecNo()))
	    EndIf
	
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
		If SA1->(DbSeek(xFilial("SA1")+aCont[nX][1]+aCont[nX][2]))
			
			cCliOrig := SA1->(A1_COD+A1_LOJA)
			
			If cCliOrig <> cCliAnt
		
				If oTree:TreeSeek("AA1")
					cCargo	:= "SA1"+cValToChar(SA1->(RecNo()))
					
					oTree:AddItem(STR0011+AllTrim(Substr(SA1->A1_NOME,1,50)),cCargo,"BMPUSER","BMPUSER",,,2)  //"Cliente: "

					If oTree:TreeSeek(cCargo) .And. !Empty(cCgContr) 	
		                If aCont[nX][4] == "1"  
		                   	oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,50)),cCgContr,"NOTE","NOTE",,,2)  //"Contrato:"
						Else 
						   	oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,50)),cCgContr,"PESQUISA","PESQUISA",,,2)	//"Contrato:" 
						EndIf	
				    EndIf
				Endif
		    
			Else
				If oTree:TreeSeek(cCargo) .And. !Empty(cCgContr)
	                If aCont[nX][4] == "1"
	                	oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,50)),cCgContr,"NOTE","NOTE",,,2) //"Contrato:"
					Else
						oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,50)),cCgContr,"PESQUISA","PESQUISA",,,2)	//"Contrato:"
					EndIf	
			    EndIf
			EndIf                   
			
			cCliAnt := cCliOrig
		
		EndIf   
	
	Next
	
	oTree:TreeSeek("AA1")
	
Else
	oTree:AddItem(STR0010+AA1->AA1_CODTEC+" - "+Capital(AA1->AA1_NOMTEC),"AA1"+StrZero(AA1->(RecNo()),12),"BMPUSER","BMPUSER",,,1) //"Atendente: "
EndIf


oTree:EndUpdate()
oTree:EndTree()

RestArea(aAreaAAZ)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAX201CMenuบAutor  ณMicrosiga           บ Data ณ  03/28/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AX201CMenu(oMenu,oTree,lVisual,cArquivo)

Local aArea		:= GetArea()
Local cAlias
Local nRecView

If oTree == Nil
	cAlias	:= (cArquivo)->ALIAS
	nRecView	:= (cArquivo)->RECNO
Else
	cAlias	:= SubStr(oTree:GetCargo(),1,3)
	nRecView	:= Val(SubStr(oTree:GetCargo(),4,15))
	oTree:TreeSeek(oTree:GetCargo())
EndIf

dbSelectArea(cAlias)
dbGoto(nRecView)

Do Case
	Case cAlias == "SA1"
		oMenu:aItems[1]:Disable()
		oMenu:aItems[2]:Enable()
		oMenu:aItems[3]:Enable()
	Case cAlias == "AAH"
		oMenu:aItems[1]:Disable()
		oMenu:aItems[2]:Disable()
		oMenu:aItems[3]:Enable()
	Otherwise
		oMenu:aItems[1]:Enable()
		oMenu:aItems[2]:Disable()
		oMenu:aItems[3]:Disable()
EndCase

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณMngItem    ณ Autor ณ Vendas Clientes      บ Data ณ 04/07/2013 บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณFuncao de controle de chamada da mBrowse.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MngItem(nOpc,oTree,aTree,cPos,cArquivo,cAtend)

Local aArea		:= GetArea()
Local cCargo	:= ""
Local cPerg		:= "TEC201D2"
Local cPergGer	:= "TEC201D3"
Local cTipo		:= ""
Local lRet		:= .F.  
Local aCli      := {}  
Local aRegDel	:= {}
Local nW		:= 0

Default cAtend := AA1->AA1_CODTEC

If oTree != Nil
	cAlias	:= SubStr(oTree:GetCargo(),1,3)
	nRecAlias	:= Val(SubStr(oTree:GetCargo(),4,15))
Else
	cAlias := (cArquivo)->ALIAS
	nRecAlias := (cArquivo)->RECNO
	If nOpc == 3
		If cAlias == "AAH"
			Aviso(STR0013, STR0014, {STR0015}, 2)//"Opcao invalida."###"A tarefa e o ultimo elemento na estrutura do projeto. Novos niveis e tarefas so poderao ser adicionados a um Cliente."
			Return
		EndIf
	EndIf
Endif

oTree:BeginUpdate()
dbSelectArea(cAlias)
dbGoto(nRecAlias)
Do Case
	Case nOpc == 3
		If cPos == "1"  //Incluir Cliente
			
			aCli :=  At201DCos()
            
            lRet := aCli[1]
            cCod := aCli[2]                                            

			If lRet
				DbSelectArea("SA1")
				SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD+A1_LOJA
				If SA1->(DbSeek(xFilial("SA1")+cCod))
					cCargo	:= "SA1"+cValToChar(SA1->(RecNo()))				
				EndIf	

				oTree:AddItem(STR0011+AllTrim(Substr(SA1->A1_NOME,1,50)),cCargo,"BMPUSER","BMPUSER",,,2)  //"Cliente: "
				
				cCli := SA1->A1_COD
				cLj	 := SA1->A1_LOJA
				
				lRes := MsgNoYes(STR0016,STR0017)  //"Deseja incluir todos os contratos","Aten็ใo"
				
				If lRes
					
					lNiv := oTree:TreeSeek(cCargo)
					
					If lNiv
						Pergunte(cPergGer)
						
						DbSelectArea("AAH")
						AAH->(DbSetOrder(2)) //AAH_FILIAL+AAH_CODCLI+AAH_LOJA
						cCliente := xFilial("AAH")+cCli+cLj
						
						
						While AAH->(!EOF()) .AND. cCliente == xFilial("AAH")+AAH_CODCLI+AAH_LOJA
							
							DbSelectArea("AAZ")
							AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
							If AAZ->(!DbSeek(xFilial("AAZ")+AAH->AAH_CONTRT+cAtend))
								cCargo	:= "AAH"+cValToChar(AAH->(RecNo()))
								If MV_PAR01 == 1
									oTree:AddItem(STR0012+AllTrim(Substr(AAH->AAH_CONTRT,1,50)),cCargo,"NOTE","NOTE",,,2) //"Contrato:"
									cTipo := "1"
								Else
									oTree:AddItem(STR0012+AllTrim(Substr(AAH->AAH_CONTRT,1,50)),cCargo,"PESQUISA","PESQUISA",,,2) //"Contrato:"
									cTipo := "2"
								EndIf
								
								RecLock("AAZ",.T.)
								AAZ->AAZ_FILIAL := xFilial("AAZ")
								AAZ->AAZ_CODTEC	:= cAtend
								AAZ->AAZ_CONTRT := AAH->AAH_CONTRT
								AAZ->AAZ_TPPERM	:= cTipo
								AAZ->(MsUnLock())
								
								aAdd(aTree,{AAZ->AAZ_CODTEC,AAZ->AAZ_CONTRT,AAZ->AAZ_TPPERM})
							EndIf
							
							AAH->(DbSkip())
						End
						
					EndIf
					
				EndIf
				
			EndIf
		Else  //Incluir contrato
			
			If Pergunte(cPerg)
			
				cContrat := MV_PAR02
				If !Empty(cContrat)
					DbSelectArea("AAH")
					AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
					
					If AAH->(DbSeek(xFilial("AAH")+cContrat))
						cRecno := AAH->(RecNo())
						DbSelectArea("AAZ")
						AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
						If AAZ->(!DbSeek(xFilial("AAZ")+cContrat+cAtend))
							cCargo	:= "AAH"+cValToChar(AAH->(RecNo()))
							If MV_PAR01 == 1
								oTree:AddItem(STR0012+AllTrim(Substr(cContrat,1,50)),cCargo,"NOTE","NOTE",,,2) //"Contrato:"
								cTipo := "1"
							Else
								oTree:AddItem(STR0012+AllTrim(Substr(cContrat,1,50)),cCargo,"PESQUISA","PESQUISA",,,2) //"Contrato:"
								cTipo := "2"
							EndIf
							
							RecLock("AAZ",.T.)
							AAZ->AAZ_FILIAL := xFilial("AAZ")
							AAZ->AAZ_CODTEC	:= cAtend
							AAZ->AAZ_CONTRT	:= cContrat
							AAZ->AAZ_TPPERM	:= cTipo
							AAZ->(MsUnLock())
							
							aAdd(aTree,{AAZ->AAZ_CODTEC,AAZ->AAZ_CONTRT,AAZ->AAZ_TPPERM})
						EndIf
					Else
						MsgAlert("Contrato Invalido")
					EndIf	
				Else
					MsgAlert("Preencher Contrato")	
				EndIf	
			EndIf
		EndIf
	Case nOpc == 5
		
		If cAlias == "SA1"
			
				nRecno := Val(SubStr(oTree:GetCargo(),4,15))
			    
			    DbSelectArea("SA1")
			    SA1->(DbGoto(nRecno))
			    cCliLj := SA1->(A1_COD+A1_LOJA)
			    
			    DbSelectArea("AAZ")
			    AAZ->(DbSetOrder(1)) //AAZ_FILIAL+AAZ_CODTEC
			    AAZ->(DbSeek(xFilial("AAZ")+cAtend))
			    cAtendOrig := xFilial("AAZ")+cAtend
			    
		    	DbSelectArea("AAH")
		    	AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT

			    While AAZ->(!Eof()) .And. cAtendOrig == AAZ->(AAZ_FILIAL+AAZ_CODTEC)
			    			                  
			        If DbSeek(xFilial("AAH")+AAZ->AAZ_CONTRT)
			           If AAH->(AAH_CODCLI+AAH_LOJA) == cCliLj    
							aADD(aRegDel,{AAZ->(Recno())})
			           EndIf
			        EndIf		                                                  
			       
			    AAZ->(DbSkip())
			    End 
			    
			    For nW := 1 To Len(aRegDel) 
			            
			    	AAZ->(DbGoto(aRegDel[nW][1]))
			    
					RecLock("AAZ",.F.)
					AAZ->(DbDelete())
					AAZ->(MsUnlock())
					          
				Next
				
		ElseIf cAlias == "AAH"
            
	            nRecno := Val(SubStr(oTree:GetCargo(),4,15))
	                              
				DbSelectArea("AAH")
				AAH->(DbGoTo(nRecno))
				cCodAAZ := AAH->AAH_CONTRT 
				 
				DbSelectArea("AAZ")
				AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
				If AAZ->(DbSeek(xFilial("AAZ")+cCodAAZ+cAtend))                          

					RecLock("AAZ",.F.)
					AAZ->(DbDelete())
					AAZ->(MsUnlock())
					
				EndIf	
			
		EndIf
			
			oTree:Disable()
			oTree:DelItem()
			oTree:Enable()
			

		
EndCase
oTree:EndUpdate()
oTree:Enable()
FreeUsedCode(.T.)

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAt201View บAutor  ณMicrosiga           บ Data ณ  04/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function At201View(oPanelMsmGet,oLayer,oPanelGD,oTree,aSVAlias,aPos,nOldEnch,oPanel,nOpcx)

Local cAlias	:= SubStr(oTree:GetCargo(),1,3)
Local nRecView	:= Val(SubStr(oTree:GetCargo(),4,15))
Local nPosAlias	:= aScan(aSVAlias,cAlias)

If Val(oTree:CurrentNodeID) == 1
	cAlias 		:= "AA1"
	AA1->(DbSetOrder(1))
	AA1->(DbSeek(xFilial("AA1")+M->AA1_CODTEC))
	nRecView	:= AA1->(Recno())
EndIf

If nRecView <> 0
	
	//Oculta Enchoice
	If ( Len(aObj) >= nOldEnch ) .AND. (aObj[nOldEnch][1] <> Nil)
		aObj[nOldEnch][1]:Hide()
	EndIf
	
	//Oculta Folder
	If ( Len(aObj) >= nOldEnch ) .AND. (aObj[nOldEnch][4] <> Nil)
		aObj[nOldEnch][4]:Hide()
	EndIf
	
	If (aObj[nOldEnch][2] <> Nil) .AND. (aObj[nOldEnch][3] <> Nil)
		aObj[nOldEnch][2]	:= aClone(aGets)
		aObj[nOldEnch][3]	:= aClone(aTela)
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOculta Folderณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOldEnch == 3 .AND. (aObj[nOldEnch][4] <> Nil)
		aObj[nOldEnch][4]:Hide()
	EndIf
	
	Do Case
		Case cAlias == "AA1"
			aGets	:= aClone(aObj[3][2])
			aTela	:= aClone(aObj[3][3])
		Case cAlias == "SA1"
			aGets	:= aClone(aObj[2][2])
			aTela	:= aClone(aObj[2][3])
		Case cAlias == "AAH"
			aGets	:= aClone(aObj[1][2])
			aTela	:= aClone(aObj[1][3])
	EndCase
	
	dbSelectArea(cAlias)
	MsGoto(nRecView)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza dadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Do Case
		Case cAlias == "SA1"
			SA1->(dbSetOrder(1)) //A1_FILIAL+A1_COD
			SA1->(DbSeek(xFilial("SA1")+SA1->A1_COD))
			M->A1_COD	:= SA1->A1_COD
		Case cAlias == "AAH"
			AAH->(dbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
			AAH->(DbSeek(xFilial("AAH")+AAH->AAH_CONTRT)) // Verificar
			M->AAH_CONTRT := AAH->AAH_CONTRT
			M->AAH_CODCLI := AAH->AAH_CODCLI
			M->AAH_LOJA	  := AAH->AAH_LOJA
			
	EndCase
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza interfaceณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nPosAlias > 0
		Do Case
			Case cAlias == "AAH"
				If aObj[1][1] == Nil
					aObj[1][1] := MsMGet():New("AAH",AAH->(REcno()),4,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet)
					aObj[1][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				EndIf
				aObj[1][1]:Show()
				aObj[1][1]:Refresh()
				nOldEnch:=1
			Case cAlias == "SA1"
				
				SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD
				SA1->(DbSeek(xFilial("SA1")+SA1->A1_COD))
				nRecView	:= SA1->(Recno())
				
				If aObj[2][1] == Nil
					aObj[2][1] := MsMGet():New("SA1",nRecView,2,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet)
					aObj[2][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				EndIf
				aObj[2][1]:Show()
				aObj[2][1]:Refresh()
				noldEnch:=2
			Case cAlias == "AA1"
				aObj[3][1]:Show()
				aObj[3][1]:Refresh()
				noldEnch:=3
		EndCase
	EndIf
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAt201DCos  บAutor  ณMicrosiga           บ Data ณ  04/23/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConstru็ใo do consulta padrใo da tabela SA1- Clientes       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function At201DCos()

Local oDlg
Local aBrowse	:= {}   
Local lRet		:=.F. 
Local cCod		:=""

DEFINE MSDIALOG oDlg FROM 180,180 TO 550,700 PIXEL TITLE STR0018  //'Consulta Padrใo'

oBrowse := TWBrowse():New( 01 , 01,261, 160,,{STR0019,STR0020,STR0021},{30,20,30}, oDlg, ,,,,{||},,,,,,,.F.,,.T.,,.F.,,, ) //'Codigo','Loja','Descri็ใo'

DbSelectArea("SA1")
DbSetOrder(1)
DbGotop()

While SA1->(!EOF())
	aAdd(aBrowse,{SA1->A1_COD,SA1->A1_LOJA,SA1->A1_NOME})
SA1->(DbSkip())
End
oBrowse:SetArray(aBrowse)
oBrowse:bLine := {||{aBrowse[oBrowse:nAt,01],aBrowse[oBrowse:nAt,02],aBrowse[oBrowse:nAt,03]} }

oBrowse:bLDblClick := {|| aBrowse[oBrowse:nAt][1] := !aBrowse[oBrowse:nAt][1],oBrowse:DrawSelect()}

TButton():New(168,150,STR0022,oDlg,{|| lRet := .T., cCod := aBrowse[oBrowse:nAt,01]+aBrowse[oBrowse:nAt,02] ,oDlg:End() },50,13,,,,.T.) //'Confirmar'
TButton():New(168,205,STR0023,oDlg,{|| lRet := .F. ,oDlg:End() },50,13,,,,.T.) //'Sair'

ACTIVATE MSDIALOG oDlg CENTERED                        

Return {lRet,cCod}