#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'   
#INCLUDE 'TECA201D.CH'

Static aTemp 		:= {}
Static aRegDel	:= {}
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
Local cAtendOr := ""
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
		aAdd(aPerm,{AAZ->AAZ_CONTRT,AAZ->AAZ_TPPERM,AAZ->AAZ_TPCONT})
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
	AAZ->AAZ_TPCONT := aPerm[nX][3]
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
		MsgAlert(I18N(STR0028,{Alltrim(AA1->AA1_NOMTEC)}))		//"Permiss๕es do(a) Atendente "##" apagadas com sucesso")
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
Local lRet			:= .T.
Local cArquivo		:= CriaTrab(,.F.)
Local aMenu	   		:= {}
Local lChgCols 		:= .F.
Local cFilter 		:= AA1->(DbFilter())
Local nRecAA1		:= 0
Local nX		:= 0
Local nZ		:= 0

PRIVATE cCadastro	:= STR0006 //"Gerenciar permiss๕es"
Private aObj		:= {}
Private oGd			:= {Nil,Nil,Nil}

Default cAtend := AA1->AA1_CODTEC

RegToMemory( cAlias, Inclui )

MENU oMenu POPUP

MENUITEM STR0007 ACTION (MngItem(3,@oTree,@aTree,"1",cArquivo,cAtend,@oMenu),RestArea(aArea), Nil) //"Incluir Cliente"
MENUITEM STR0008 ACTION (MngItem(3,@oTree,@aTree,"2",cArquivo,cAtend,@oMenu),RestArea(aArea), Nil) //"Incluir Contrato"
MENUITEM STR0026 ACTION (MngItem(3,@oTree,@aTree,"3",cArquivo,cAtend,@oMenu),RestArea(aArea), Nil) //"Incluir Contr.GCT"
MENUITEM STR0009 ACTION (MngItem(5,@oTree,@aTree,,cArquivo,cAtend,@oMenu),RestArea(aArea)) //"Excluir"

ENDMENU

oMenu:aItems[1]:Enable()
oMenu:aItems[2]:Disable()
oMenu:aItems[3]:Disable()
oMenu:aItems[4]:Disable()

lRet := At201Dlg(cCadastro,@oMenu,@oTree,@aTree,,{||AX201CMenu(@oMenu,oTree,.T.,cArquivo)},@lOk,aMenu,@oDlg,3)
  
If lRet
	
	For nX := 1 To Len(aTemp)
		If aTemp[nX][1] == .T.
			RecLock("AAZ",.T.)
			AAZ->AAZ_FILIAL := aTemp[nX][2]
			AAZ->AAZ_CODTEC := aTemp[nX][3]
			AAZ->AAZ_CONTRT := aTemp[nX][4]
			AAZ->AAZ_TPPERM := aTemp[nX][5]
			AAZ->AAZ_TPCONT := aTemp[nX][6]
			AAZ->(MsUnLock())
		EndIf									
	Next
	
Else
	
	For nZ := 1 To Len(aRegDel)                         	
			RecLock("AAZ",.T.)
			AAZ->AAZ_FILIAL := xFilial("AAZ")
			AAZ->AAZ_CODTEC := aRegDel[nZ][3]
			AAZ->AAZ_CONTRT := aRegDel[nZ][4]
			AAZ->AAZ_TPPERM := aRegDel[nZ][5]
			AAZ->AAZ_TPCONT := aRegDel[nZ][6]
			AAZ->(MsUnLock())	
	Next
	
EndIf	

	aTemp := {}
	aRegDel := {}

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
Local aHeadGD		:= {}
Local aColsGD		:= {}
Local nTop      	:= oMainWnd:nTop+35
Local nLeft     	:= oMainWnd:nLeft+10
Local nBottom   	:= oMainWnd:nBottom-12
Local nRight    	:= oMainWnd:nRight-10
Local nBottomEn	:= 0
Local nOldEnch	:= 4
Local oFont
Local aButtons  	:= {}
Local nX        	:= 0
Local lMemory		:= .F.
Local oGetProd	:= Nil
Local nGdOpc		:= IIf(INCLUI .OR. ALTERA,GD_INSERT+GD_UPDATE+GD_DELETE,0)
Local lRet			:= .F.
Local aCampos		:= {}
Local aFolder		:= {}
Local oPanelTree
Local oPanelMsmGet
Local oPanelGD
Local oLayer 		:= FWLayer():new()

Private aTELA[0][0]
Private aGETS[0]

DEFAULT bChange := {|| Nil }
DEFAULT cFilhos := "AA1,SA1,AAH,CN9"// Alias que sao amarrados ao TREE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega as variaveis de memoria do AF1.              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory("AA1",.F.)
RegToMemory("SA1",.T.)
RegToMemory("AAH",.T.)
RegToMemory("CN9",.T.,NIL,.F.)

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

aAdd(aSVAlias,"CN9")
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"AAH")
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"SA1")
AAdd(aObj,{Nil,{},{},Nil})

aAdd(aSVAlias,"AA1")
aAdd(aObj,{MsMGet():New("AA1",AA1->(RecNo()),2,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet),aClone(aGets),aClone(aTela),Nil,Nil,Nil})
aObj[4][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT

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
ฑฑบPrograma  ณAt201ExAAZบAutor  ณMicrosiga           บ Data ณ  04/07/13   บฑฑ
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
Local cCliOrig	:= ""
Local cCliAnt		:= ""
Local nX			:= 0
Local cCodCli 	:= ""
Local cLjCli 		:= ""
Local cContrato	:= ""
Local cTpPermi	:= ""
Local cCgContr	:= ""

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
		
		cTpContr	:= AAZ->AAZ_TPCONT
		cContrato	:= AAZ->AAZ_CONTRT
		cTpPermi	:= AAZ->AAZ_TPPERM
		
		If cTpContr == "1"
		
			DbSelectArea("AAH")
			AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
			If AAH->(DbSeek(xFilial("AAH")+cContrato))
				cCodCli := AAH->AAH_CODCLI
				cLjCli	:= AAH->AAH_LOJA
			EndIf
			
		ElseIf cTpContr == "2"
			
			DbSelectArea("CN9")
			CN9->(DbSetOrder(1)) //CN9_FILIAL+CN9_NUMERO
			If CN9->(DbSeek(xFilial("CN9")+cContrato))
				DbSelectArea("TFJ")
				TFJ->(DbSetOrder(5)) //TFJ_FILIAL+TFJ_CONTRT+TFJ_CONREV
				If TFJ->(DbSeek(xFilial("TFJ")+cContrato+CN9->CN9_REVATU)) 
					cCodCli:= TFJ->TFJ_CODENT
					cLjCli	:= TFJ->TFJ_LOJA
				EndIf
			EndIf
		
		
		EndIf
		
		aAdd(aCont,{cCodCli,cLjCli,cContrato,cTpPermi,cTpContr})
		
		AAZ->(DbSkip())
	End
	
	aSort(aCont,,,{|x,y| x[1]+x[2]+x[3]+x[5] < y[1]+y[2]+y[3]+y[5]})
	
	For nX := 1 to Len(aCont)
	
		If aCont[nX][5] == "1" //Contrato
		
		    DbSelectArea("AAH")
		    AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
		    If AAH->(DbSeek(xFilial("AAH")+aCont[nX][3]))
			    cCgContr := "AAH"+cValToChar(AAH->(RecNo()))
		    EndIf
		    
		ElseIf aCont[nX][5] == "2" //Contrato GCT
		
			DbSelectArea("CN9")
		    CN9->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
		    If CN9->(DbSeek(xFilial("CN9")+aCont[nX][3]))
			    cCgContr := "CN9"+cValToChar(CN9->(RecNo()))
		    EndIf    
	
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
		              
		              	If aCont[nx][5] == "1" //Contrato    
								oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"NOTE","NOTE",,,2)  //"Contr.MNT:"
								aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
							ElseIf aCont[nx][5] == "2" //Contrato GCT
		                  	oTree:AddItem(STR0027+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"NOTE","NOTE",,,2) //"Contr.GCT:"
		                  	aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
							Endif 	
						
						ElseIf aCont[nX][4] == "2"
						
							If aCont[nX][5] == "1" //Contrato
						   		oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"PESQUISA","PESQUISA",,,2)	//"Contr.MNT:"
						   		aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
							ElseIf aCont[nx][5] == "2" //Contrato GCT
		                  	oTree:AddItem(STR0027+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"PESQUISA","PESQUISA",,,2) //"Contr.GCT:"
		                  	aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
							Endif						   		 
						
						EndIf	
				    
				    EndIf
				Endif
		    
			Else
				
				If oTree:TreeSeek(cCargo) .And. !Empty(cCgContr)
				
					If aCont[nX][4] == "1"
						
						If aCont[nX][5] == "1" //Contrato
							oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"NOTE","NOTE",,,2) //"Contr.MNT:"
							aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
						ElseIf aCont[nx][5] == "2" //Contrato GCT
		                 	oTree:AddItem(STR0027+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"NOTE","NOTE",,,2) //"Contr.GCT:"
		                 	aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
						Endif
					
					ElseIf aCont[nX][4] == "2"
					
						If aCont[nX][5] == "1" //Contrato
							oTree:AddItem(STR0012+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"PESQUISA","PESQUISA",,,2)	//"Contr.MNT:"
							aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
						ElseIf aCont[nx][5] == "2" //Contrato GCT
		                 	oTree:AddItem(STR0027+AllTrim(Substr(aCont[nX][3],1,60)),cCgContr,"PESQUISA","PESQUISA",,,2) //"Contr.GCT:"
		                 	aAdd(aTemp,{.F.,xFilial("AAZ"),cNomAtend,aCont[nX][3],aCont[nX][4],aCont[nx][5]})
						Endif
											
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
		oMenu:aItems[4]:Enable()
	Case cAlias == "AAH"
		oMenu:aItems[1]:Disable()
		oMenu:aItems[2]:Disable()
		oMenu:aItems[3]:Disable()
		oMenu:aItems[4]:Enable()
	Case cAlias == "CN9"
		oMenu:aItems[1]:Disable()
		oMenu:aItems[2]:Disable()
		oMenu:aItems[3]:Disable()
		oMenu:aItems[4]:Enable()
	Otherwise
		oMenu:aItems[1]:Enable()
		oMenu:aItems[2]:Disable()
		oMenu:aItems[3]:Disable()
		oMenu:aItems[4]:Disable()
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
Static Function MngItem(nOpc,oTree,aTree,cPos,cArquivo,cAtend,oMenu)

Local aArea		:= GetArea()
Local cCargo		:= ""
Local cPerg		:= "TEC201D2"
Local cPergGer	:= "TEC201D3"
Local cPergGCT	:= "TEC201D4"
Local cTipo		:= ""
Local lRet			:= .F.  
Local aCli      	:= {}  
Local nW			:= 0
Local cFiliSA1	:= xFilial("SA1")
Local cFiliTFJ	:= xFilial("TFJ")
Local cSituac		:= '05'
Local cAliasCN9	:= GetNextAlias()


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
				
				If oTree:TreeSeek(cCargo)
					MsgAlert(STR0029)			//"Cliente jแ adicionado na estrutura"
				Else
					oTree:AddItem(STR0011+AllTrim(Substr(SA1->A1_NOME,1,50)),cCargo,"BMPUSER","BMPUSER",,,2)  //"Cliente: "
					
					cCli := SA1->A1_COD
					cLj	 := SA1->A1_LOJA
					
					lRes := MsgNoYes(STR0016,STR0017)  //"Deseja incluir todos os contratos","Aten็ใo"
					
					If lRes
						
						lNiv := oTree:TreeSeek(cCargo)
						
						If lNiv
							Pergunte(cPergGer) 
							
							If MV_PAR02 == 1 .OR. MV_PAR02 == 3
								DbSelectArea("AAH")
								AAH->(DbSetOrder(2)) //AAH_FILIAL+AAH_CODCLI+AAH_LOJA
								cCliente := xFilial("AAH")+cCli+cLj
															
								While AAH->(!EOF()) .AND. cCliente == xFilial("AAH")+AAH_CODCLI+AAH_LOJA
									
									DbSelectArea("AAZ")
									AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC+AAZ_TPCONT
									If AAZ->(!DbSeek(xFilial("AAZ")+AAH->AAH_CONTRT+cAtend+"1"))
										cCargo	:= "AAH"+cValToChar(AAH->(RecNo()))
										If MV_PAR01 == 1
											oTree:AddItem(STR0012+AllTrim(Substr(AAH->AAH_CONTRT,1,50)),cCargo,"NOTE","NOTE",,,2) //"Contr.MNT:"
											cTipo := "1"
										Else
											oTree:AddItem(STR0012+AllTrim(Substr(AAH->AAH_CONTRT,1,50)),cCargo,"PESQUISA","PESQUISA",,,2) //"Contr.MNT:"
											cTipo := "2"
										EndIf									
										aAdd(aTemp,{.T.,xFilial("AAZ"),cAtend,AAH->AAH_CONTRT,cTipo,"1"})
										aAdd(aTree,{cAtend,AAH->AAH_CONTRT,cTipo})									
									EndIf
									
									AAH->(DbSkip())
								End
							EndIf
							
							If MV_PAR02 == 2 .OR. MV_PAR02 == 3
								
								BeginSQL alias cAliasCN9
								
								Select CN9_NUMERO,CN9_REVISA
								from %table:CN9% CN9
								LEFT JOIN 
								%table:TFJ% TFJ ON (TFJ.TFJ_FILIAL = %exp:cFiliTFJ% AND TFJ.TFJ_CONTRT = CN9.CN9_NUMERO;
								 AND TFJ.TFJ_CONREV = CN9.CN9_REVATU AND TFJ.%notDel%)
								INNER JOIN 
								%table:SA1% SA1 ON (SA1.A1_FILIAL = %exp:cFiliSA1% AND SA1.A1_COD = TFJ.TFJ_CODENT;
														 AND SA1.A1_LOJA = TFJ.TFJ_LOJA AND SA1.%notDel%)
								Where 	CN9.CN9_SITUAC = %exp:cSituac%
										AND SA1.A1_COD = %exp:cCli%
										AND SA1.A1_LOJA = %exp:cLj%
										AND CN9.%notDel%
								Order By CN9.CN9_NUMERO						
								
								EndSql
								
								While (cAliasCN9)->(!EOF())
									DbSelectArea("AAZ")
									AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC+AAZ_TPCONT
									If AAZ->(!DbSeek(xFilial("AAZ")+(cAliasCN9)->(CN9_NUMERO)+cAtend+"2"))
										DbSelectArea("CN9")
										DbSetOrder(1)
										DbSeek(xFilial("CN9")+(cAliasCN9)->(CN9_NUMERO)+(cAliasCN9)->(CN9_REVISA))
										cCargo	:= "CN9"+cValToChar(CN9->(RecNo()))
										If MV_PAR01 == 1
											oTree:AddItem(STR0027+AllTrim(Substr((cAliasCN9)->CN9_NUMERO,1,50)),cCargo,"NOTE","NOTE",,,2) //"Contr.GCT:"
											cTipo := "1"
										Else
											oTree:AddItem(STR0027+AllTrim(Substr((cAliasCN9)->CN9_NUMERO,1,50)),cCargo,"PESQUISA","PESQUISA",,,2) //"Contr.GCT:"
											cTipo := "2"
										EndIf
										aAdd(aTemp,{.T.,xFilial("AAZ"),cAtend,(cAliasCN9)->CN9_NUMERO,cTipo,"2"})
										aAdd(aTree,{cAtend,(cAliasCN9)->CN9_NUMERO,cTipo})
									EndIf
									
									(cAliasCN9)->(DbSkip())							
								End
							EndIf
							
						EndIf
						
					EndIf
					
				EndIf
				
			EndIf
			
		ElseIf cPos == "2"  //Incluir contrato
			
			cRegCli := SubStr((oTree:GetCargo()),4)
			DbGoto(VAL(cRegCli))		
			
			If Pergunte(cPerg)
			
				cContrat := MV_PAR02
				If !Empty(cContrat)
					DbSelectArea("AAH")
					AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
					
					If AAH->(DbSeek(xFilial("AAH")+cContrat))
						cRecno := AAH->(RecNo())
						cCargo	:= "AAH"+cValToChar(AAH->(RecNo()))
						If oTree:TreeSeek(cCargo)
							MsgAlert(STR0030)			//"Contrato jแ adicionado na estrutura"
						Else
							DbSelectArea("AAZ")
							AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC+AAZ_TPCONT
							If AAZ->(!DbSeek(xFilial("AAZ")+cContrat+cAtend+"1"))
							
								If MV_PAR01 == 1
									oTree:AddItem(STR0012+AllTrim(Substr(cContrat,1,50)),cCargo,"NOTE","NOTE",,,2) //"Contr.MNT:"
									cTipo := "1"
								Else
									oTree:AddItem(STR0012+AllTrim(Substr(cContrat,1,50)),cCargo,"PESQUISA","PESQUISA",,,2) //"Contr.MNT:"
									cTipo := "2"
								EndIf
								aAdd(aTemp,{.T.,xFilial("AAZ"),cAtend,cContrat,cTipo,"1"})
								aAdd(aTree,{cAtend,cContrat,cTipo})
							EndIf
						EndIf
					Else
						MsgAlert(STR0024)  //"Contrato Invalido"
					EndIf	
				Else
					MsgAlert(STR0025)  //"Preencher Contrato"	
				EndIf
				
				oTree:PTRefresh()
					
			EndIf
			
		ElseIf cPos == "3" //Incluir Contrato GCT
			
			cRegCli := SubStr((oTree:GetCargo()),4)
			DbGoto(VAL(cRegCli))
			
			If Pergunte(cPergGCT)
			
				cContrat := MV_PAR02
				If !Empty(cContrat)
					DbSelectArea("CN9")
					CN9->(DbSetOrder(1)) //CN9_FILIAL+CN9_NUMERO
					
					If CN9->(DbSeek(xFilial("CN9")+cContrat))				
						cRecno := CN9->(RecNo())
						cCargo	:= "CN9"+cValToChar(CN9->(RecNo()))
						If oTree:TreeSeek(cCargo)
							MsgAlert(STR0030)			//"Contrato jแ adicionado na estrutura"
						Else
							DbSelectArea("AAZ")
							AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC+AAZ_TPCONT
							If AAZ->(!DbSeek(xFilial("AAZ")+cContrat+cAtend+"2"))
							
								If MV_PAR01 == 1
									oTree:AddItem(STR0027+AllTrim(Substr(cContrat,1,50)),cCargo,"NOTE","NOTE",,,2) //"Contr.GCT:"
									cTipo := "1"
								Else
									oTree:AddItem(STR0027+AllTrim(Substr(cContrat,1,50)),cCargo,"PESQUISA","PESQUISA",,,2) //"Contr.GCT:"
									cTipo := "2"
								EndIf
								
								aAdd(aTemp,{.T.,xFilial("AAZ"),cAtend,cContrat,cTipo,"2"})
								aAdd(aTree,{cAtend,cContrat,cTipo})
							EndIf
						EndIf
					Else
						MsgAlert(STR0024)  //"Contrato Invalido"
					EndIf
				Else
					MsgAlert(STR0025)  //"Preencher Contrato"	
				EndIf
				
				oTree:PTRefresh()
			
			EndIf		
		EndIf
	Case nOpc == 5
		
		If cAlias == "SA1"
			
				nRecno := Val(SubStr(oTree:GetCargo(),4,15))
			    
			    DbSelectArea("SA1")
			    SA1->(DbGoto(nRecno))
			    cCliLj := SA1->(A1_COD+A1_LOJA)
			    
		    	DbSelectArea("AAH")
		    	AAH->(DbSetOrder(1)) //AAH_FILIAL+AAH_CONTRT
		    	
		    	DbSelectArea("CN9")
		    	CN9->(DbsetOrder(1)) //CN9_FILIAL+CN9_NUMERO
		    	
		    	DbSelectArea("TFJ")
		    	TFJ->(DbSetOrder(5)) //TFJ_FILIAL+TFJ_CONTRT+TFJ_CONREV

			    For nW := 1 to Len(aTemp)
			    	
			    	If aTemp[nW][6] == "1"
			    			                  
				   		If AAH->(DbSeek(xFilial("AAH")+aTemp[nW][4]))
				       	If AAH->(AAH_CODCLI+AAH_LOJA) == cCliLj    
								aTemp[nW][1] := .F.
								aAdd( aRegDel,{aTemp[nW][1],aTemp[nW][2],aTemp[nW][3],aTemp[nW][4],aTemp[nW][5],aTemp[nW][6]})
								
								DbSelectArea("AAZ")
								AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
								If AAZ->(DbSeek(xFilial("AAZ")+aTemp[nW][4]+aTemp[nW][3]+aTemp[nW][6]))                          
										
									RecLock("AAZ",.F.)
									AAZ->(DbDelete())
									AAZ->(MsUnlock())
										
								EndIf
				       	EndIf
				       EndIf	
				    
				    ElseIf aTemp[nW][6] == "2"    
				    
				    	If CN9->(DbSeek(xFilial("CN9")+aTemp[nW][4]))
				    		If TFJ->(DbSeek(xFilial("TFJ")+aTemp[nW][4]+CN9->CN9_REVATU))
					    	   	If TFJ->(TFJ_CODENT+TFJ_LOJA) == cCliLj
					    	   		aTemp[nW][1] := .F.
					    	   		aAdd( aRegDel,{aTemp[nW][1],aTemp[nW][2],aTemp[nW][3],aTemp[nW][4],aTemp[nW][5],aTemp[nW][6]})
					    			
									DbSelectArea("AAZ")
									AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
									If AAZ->(DbSeek(xFilial("AAZ")+aTemp[nW][4]+aTemp[nW][3]+aTemp[nW][6]))                          
											
										RecLock("AAZ",.F.)
										AAZ->(DbDelete())
										AAZ->(MsUnlock())
											
									EndIf					    			
					    		EndIf
					    	EndIf	
				    	EndIf				    
				    
				    EndIf
				        	                                                  
			    Next   

				
		ElseIf cAlias == "AAH"
            
	          	nRecno := Val(SubStr(oTree:GetCargo(),4,15))
	                              
				DbSelectArea("AAH")
				AAH->(DbGoTo(nRecno))
				cCodAAZ := AAH->AAH_CONTRT 
				 
				
				nPosContr := aScan(aTemp,{|x| x[3] == cAtend .AND. x[4] == cCodAAZ .AND. x[6] == "1"})
				If nPosContr > 0
					aTemp[nPosContr][1] := .F.
					aAdd( aRegDel,{aTemp[nPosContr][1],aTemp[nPosContr][2],aTemp[nPosContr][3],aTemp[nPosContr][4],aTemp[nPosContr][5],aTemp[nPosContr][6]})
					
					DbSelectArea("AAZ")
					AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
					If AAZ->(DbSeek(xFilial("AAZ")+aTemp[nPosContr][4]+aTemp[nPosContr][3]+aTemp[nPosContr][6]))                          
							
						RecLock("AAZ",.F.)
						AAZ->(DbDelete())
						AAZ->(MsUnlock())
							
					EndIf 
				EndIf	
			
		ElseIf cAlias == "CN9"
			    
			    nRecno := Val(SubStr(oTree:GetCargo(),4,15))
	                              
				DbSelectArea("CN9")
				CN9->(DbGoTo(nRecno))
				cCodAAZ := CN9->CN9_NUMERO 
				
				nPosContr := aScan(aTemp,{|x| x[3] == cAtend .AND. x[4] == cCodAAZ .AND. x[6] == "2"})
				If nPosContr > 0
					aTemp[nPosContr][1] := .F.
					aAdd( aRegDel,{aTemp[nPosContr][1],aTemp[nPosContr][2],aTemp[nPosContr][3],aTemp[nPosContr][4],aTemp[nPosContr][5],aTemp[nPosContr][6]})
					
					DbSelectArea("AAZ")
					AAZ->(DbSetOrder(2)) //AAZ_FILIAL+AAZ_CONTRT+AAZ_CODTEC
					If AAZ->(DbSeek(xFilial("AAZ")+aTemp[nPosContr][4]+aTemp[nPosContr][3]+aTemp[nPosContr][6]))                          
							
						RecLock("AAZ",.F.)
						AAZ->(DbDelete())
						AAZ->(MsUnlock())
							
					EndIf
				EndIf
				
		EndIf
		
			oTree:Disable()
			oTree:DelItem()
			oTree:Enable()
			oTree:PTRefresh()
			
EndCase
oTree:EndUpdate()
oTree:Enable()
FreeUsedCode(.T.)

AX201CMenu(oMenu,oTree,.T.,CriaTrab(,.F.))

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
	If nOldEnch == 4 .AND. (aObj[nOldEnch][4] <> Nil)
		aObj[nOldEnch][4]:Hide() 
	EndIf
	
	Do Case
		Case cAlias == "AA1"
			aGets	:= aClone(aObj[4][2])
			aTela	:= aClone(aObj[4][3])
		Case cAlias == "SA1"
			aGets	:= aClone(aObj[3][2])
			aTela	:= aClone(aObj[3][3])
		Case cAlias == "AAH"
			aGets	:= aClone(aObj[2][2])
			aTela	:= aClone(aObj[2][3])
		Case cAlias == "CN9"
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
		Case cAlias == "CN9"
			CN9->(DbSetOrder(1)) //CN9_FILIAL+CN9_NUMERO
			CN9->(DbSeek(xFilial("CN9")+CN9->CN9_NUMERO))
			M->CN9_NUMERO := CN9->CN9_NUMERO
				
	EndCase
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza interfaceณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nPosAlias > 0
		Do Case
			Case cAlias == "CN9"
				If aObj[1][1] == Nil
					aObj[1][1] := MsMGet():New("CN9",CN9->(REcno()),2,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet)
					aObj[1][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				EndIf
				aObj[1][1]:Show()
				aObj[1][1]:Refresh()
				nOldEnch:=1	
			Case cAlias == "AAH"
				If aObj[2][1] == Nil
					aObj[2][1] := MsMGet():New("AAH",AAH->(REcno()),2,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet)
					aObj[2][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				EndIf
				aObj[2][1]:Show()
				aObj[2][1]:Refresh()
				nOldEnch:=2
			Case cAlias == "SA1"
				
				SA1->(DbSetOrder(1)) //A1_FILIAL+A1_COD
				SA1->(DbSeek(xFilial("SA1")+SA1->A1_COD))
				nRecView	:= SA1->(Recno())
				
				If aObj[3][1] == Nil				
					aObj[3][1] := MsMGet():New("SA1",nRecView			,2,,,,,{0,0,oPanelMsmGet:NHEIGHT/2,oPanelMsmGet:NWIDTH/2},,,,,,oPanelMsmGet)					
					aObj[3][1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				EndIf
				aObj[3][1]:Show()
				aObj[3][1]:Refresh()
				noldEnch:=3
			Case cAlias == "AA1"
				aObj[4][1]:Show()
				aObj[4][1]:Refresh()
				noldEnch:=4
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

oBrowse:bLDblClick := {|| oBrowse:DrawSelect()}

TButton():New(168,150,STR0022,oDlg,{|| lRet := .T., cCod := aBrowse[oBrowse:nAt,01]+aBrowse[oBrowse:nAt,02] ,oDlg:End() },50,13,,,,.T.) //'Confirmar'
TButton():New(168,205,STR0023,oDlg,{|| lRet := .F. ,oDlg:End() },50,13,,,,.T.) //'Sair'

ACTIVATE MSDIALOG oDlg CENTERED                        

Return {lRet,cCod}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณAt201DClGcบAutor  ณMicrosiga           บ Data ณ  04/23/13  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                           บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function At201DClGc(cCodCli,cLoja,cCont,cRev)

Local aArea:= GetArea()
Local lRet := .F.

If CN9->CN9_SITUAC == "05"
	DbSelectArea("TFJ")
	DbSetOrder(5) //TFJ_FILIAL+TFJ_CONTRT+TFJ_CONREV
	If DbSeek(xFilial("TFJ")+cCont+cRev)
		If cCodCli+cLoja == TFJ->(TFJ_CODENT+TFJ_LOJA)
			lRet := .T.
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} At201DHas
	Verifica se um determinado atendente tem permissใo para visualiza็ใo/edi็ใo dos contratos
	quando a pesquisa ้ realizada por c๓digo de usuแrio, se o usuแrio nใo estiver vinculado a 
	algum atendente... a visualiza็ใo/edi็ใo ้ permitida.

@sample 	At201DHas('2','"+__cUserId+"',Posicione('TFJ',5,xValueNew,'TFJ_CONTRT'),'2', .T.) 

@version  	V12 
@since    	23/04/2013 

@return		ExpL, Logico, tem permissใo para o contrato (.T.) ou nใo (.F.)

@param		ExpC, Caracter, Tipo da consulta 1=Atendente|2=Usuแrio
@param		ExpC, Caracter, c๓digo da equipe a validar
@param		ExpC, Caracter, c๓digo do usuแrio a realizar a valida็ใo
@param		ExpC, Caracter, c๓digo do usuแrio a realizar a valida็ใo
@param		ExpL, Caracter, c๓digo do usuแrio a realizar a valida็ใo

/*/
//------------------------------------------------------------------------------
Function At201DHas( cTipo, cValorConsulta, cCtrAvaliar, cTpPerm, lShowHelp )

Local lRet            := .F.
Local lBuscaAAZ        := .T.

Local aSave            := GetArea()
Local aSaveAAZ         := AAZ->(GetArea())
Local aSaveAA1         := AA1->(GetArea())
Local lContrPerm		:= SuperGetMv("MV_TECPCON",,.F.)

DEFAULT cValorConsulta  := ''
DEFAULT cCtrAvaliar     := ''
DEFAULT lShowHelp       := .F.

If !(cTipo $ '1&2')
	cTipo := '1'
EndIf

If !(cTpPerm $ '1&2')
	cTpPerm := '2'
EndIf

If !Empty(cValorConsulta) .And. !Empty(cCtrAvaliar)

	// quando a pesquisa ้ pelo c๓digo de usuแrio, procura pelo c๓digo de atendente deste usuแrio
	If cTipo == '2'
		
		DbSelectArea('AA1')
		AA1->(DbSetOrder(4)) //AA1_FILIAL+AA1_CODUSR
		
		If AA1->( DbSeek( xFilial('AA1')+cValorConsulta ) )
			cValorConsulta := AA1->AA1_CODTEC
			lBuscaAAZ := .T.
		Else			
			lBuscaAAZ := .F.
			//Caso controle de permiss๕es seja de bloqueio (MV_TECPCON==.T.) bloqueia acesso
			lRet := !lContrPerm
		EndIf
		
	EndIf
	
	If lBuscaAAZ
	
		DbSelectArea('AAZ')
		AAZ->(DbSetOrder(2))
		
		If AAZ->( DbSeek( xFilial('AAZ')+cCtrAvaliar+cValorConsulta+'2' ) )
			lRet := ( AAZ->AAZ_TPPERM <= cTpPerm )
		Else			
			//Caso controle de permiss๕es seja de bloqueio (MV_TECPCON==.T.) bloqueia acesso
			lRet := !lContrPerm
		EndIf
	
	EndIf
	
EndIf

If !lRet .And. lShowHelp
	Help( " ", 1, "AT201DHASPERM", , STR0031+ CRLF +;  // 'Atendente nใo tem permissใo para o contrato.'
										STR0010 + cValorConsulta + CRLF +;  // 'Atendente: '
										STR0033 + cCtrAvaliar, 1, 0 )  // 'Contrato: '
EndIf

RestArea(aSaveAA1)
RestArea(aSaveAAZ)
RestArea(aSave)

Return lRet
