#INCLUDE "SMTree.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"

#Define CAMPOTREE &(cTAlias + "->" + cCampoTree)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ SMTREE   ณ Autor ณ Jorge Cury            ณ Data ณ 14/02/2008 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Cadastro de Centro de Custo no formato TREE    			       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ctbatree(<alias cadastro>)                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ SMALL   		                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SMTree(cTAlias, bVideo)

Local aSize		:= {}
Local aObjects	:= {}
Local nTamMasc	:= 0
Local lStopWin  := .F.

Local nOpcA    := 3
Local cCpoFil  := ""
Local cCpoDesc	:= ""
Local bTxtTree	:= {|| Transform(AllTrim(&(cTAlias + "->" + cCampoTree)),FRetPict(IIf(cTAlias == "CTT",GetMv("MV_MASCCUS"),Iif(cTAlias == "CT1",GetMv("MV_MASCCTA"),GetMv("MV_MASCNAT"))))) + " - "+&(cCpoDesc)}
//Local bTxtTree	:= {|| AllTrim(&(cTAlias + "->" + cCampoTree)) +" - "+&(cCpoDesc) }
Local cMemo    := ""
LOcal nX       := 0
Local lVirtual:=.F. // Qdo .F. carrega inicializador padrao nos campos virtuais
Local cChave	:= ""
Local cArqInd	:= ""
Local nIndex	:= 0         
Local cCargoAtu	:= ""
Local cFiltro   := ""

Default bVideo     := Nil

If Empty(cTAlias)
	cTAlias := Alias()
Endif

Private cCadastro	:= 	ALLTRIM(X2Nome(cTAlias))

Private oDlgTree
Private oTree
Private oMnuTree
Private oBarTree
Private oLPanel
Private oEnc3Vis
Private aHeader		:= {}
Private aTree		:= {}

Private Altera :=.F.
Private aTELA[0][0]
Private Inclui :=.F.
Private aGETS[0]

Do Case
	Case cTAlias == "CTT"
		cCampoTree	:= "CTT_CUSTO"
		nTamCpoTree	:= 9
		cMascara	   := GetMV("MV_MASCCUS")
		cCpoSup		:= "CTT_CCSUP"       
		cChave		:= "CTT_FILIAL+CTT_CCSUP+CTT_CUSTO"
		cCpoFil  	:= "CTT_FILIAL"
		cCpoDesc		:= cTAlias+"->"+cTAlias+"_DESC01"
		cCpoClasse  := "CTT_CLASSE"
	Case cTAlias == "SED"
		cCampoTree	:= "ED_CODCAT"
		nTamCpoTree	:= 10
		cMascara	   := GetMV("MV_MASCNAT")
		cCpoSup		:= "ED_CATSUP"       
		cChave		:= "ED_FILIAL+ED_CATSUP+ED_CODCAT"
		cCpoFil  	:= "ED_FILIAL"
		cCpoDesc		:= cTAlias+"->ED_DESCRI"
		cCpoClasse  := "ED_CLASSE"
	Case cTAlias == "CT1"
		cCampoTree	:= "CT1_CONTA"
		nTamCpoTree	:= 20
		cMascara	:= GetMV("MV_MASCCTA")
		cCpoSup		:= "CT1_CTASUP"       
		cChave		:= "CT1_FILIAL+CT1_CTASUP+CT1_CONTA"
		cCpoFil  	:= "CT1_FILIAL"
		cCpoDesc	:= cTAlias+"->CT1_DESC01"
		cCpoClasse  := "CT1_CLASSE"
EndCase
      
cFiltro := cCpoFil + " == xFilial('" + cCpoFil + "')"      
dbSelectArea(cTAlias)
dbSetOrder(1)
DbSetFilter({|| &cFiltro },cFiltro)
cArqInd	:= CriaTrab(Nil, .F.)

IndRegua(cTAlias,cArqInd,cChave,,,STR0016)  //"Selecionando Registros..."

nIndex	:= RetIndex(cTAlias)

dbSelectArea(cTAlias)
#IFNDEF TOP
	dbSetIndex(cArqInd+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

nTamMasc	 	:= nTamCpoTree+Len(cMascara)-1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz o calculo de dimensoes do objetos    			 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//aSize		:= MsAdvSize(,.F.,430)
aSize		:= MsAdvSize()
//comprimento fixo de 170 pixels para a arvore.
Aadd(aObjects,{ 170, 100 , .F., .T. })
Aadd(aObjects,{ 100, 100 , .T., .T. ,.T.})
aInfo		:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPosObj	:= MsObjSize( aInfo, aObjects,,.T. )

DbSelectArea(cTAlias)
dbGoTop()

While !lStopWin
	lStopWin := .T.
	DEFINE MSDIALOG oDlgTree TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5]	OF oMainWnd PIXEL
	
	//oTree:= DbTree():New(15, 5, (aPosObj[1,3]-15), 170,oDlgTree,,,.T.)
	oTree:= DbTree():New(aPosObj[1,1], aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],oDlgTree,,,.T.)
	oTree:lShowHint:= .T.
	oTree:Align := CONTROL_ALIGN_LEFT
	
	MENU oMnuTree POPUP
		MENUITEM STR0001	 	    Action Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex)
		MENUITEM STR0002 		    Action cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)
		MENUITEM STR0003 	       Action cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu) 
		MENUITEM STR0004 	       Action cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)
		MENUITEM STR0005			 Action CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup)
		MENUITEM STR0006 	       Action oDlgTree:End()
	ENDMENU
	
	oTree:bRClicked := {|o,x,y| (ctba3mnu(o, oMnuTree), oMnuTree:Activate(x,y,o)) } // Posi็ใo x,y em rela็ใo ao Tree

	If (cTAlias)->(FieldPos(cCpoFil)) <> 0 .Or. (cTAlias)->(FieldGet(FieldPos(cCpoFil))) == xFilial(cTAlias)
		//oEnc3Vis := Msmget():New(15,172,(aPosObj[1,3]-15),(aPosObj[1][4]-5),cTAlias,2,)
		oEnc3Vis := Msmget():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,4],aPosObj[2,3],cTAlias,2,)
		//oEnc3Vis:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	Else
		Help(2,"A000FI",STR0019,STR0020)
		nOpcA := 3
	EndIf
	
	oTree:bChange:= {|| ctba3Show(oDlgTree,cTAlias,Ret3Recno(oTree))}
	
	CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup)

   	ctba3Show(oDlgTree,cTAlias,Ret3Recno(oTree))
   	
	ACTIVATE MSDIALOG oDlgTree ON INIT ctba3Bar(cTAlias,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex, bVideo)	/// MONTA DIALOG (INICIALIZA ENCHOICEBAR E ENCHOICE DO TREE POSICIONADO)
EndDo

SET KEY VK_F6 TO //K_ALT_P - PESQUISAR
SET KEY VK_F7 TO //K_ALT_I - INCLUIR
SET KEY VK_F8 TO //K_ALT_A - ALTERAR
SET KEY VK_F9 TO //K_ALT_E - EXCLUIR
SET KEY VK_F5 TO //K_ALT_R - RECALCULAR TREE
SET KEY VK_F10 TO 
//SET KEY 287 TO 		//K_ALT_S - SAIR

//Apaga indice temporario
Ferase(cArqInd + OrdBagExt())      

dbSelectArea(cTAlias)
dbSetOrder(1)
dbClearFilter()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ ctba3show   ณ Autor ณ Jorge Cury            ณ Data ณ14/02/2008ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Monta BROWSE padrao da consulta com TREE                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ .T.                                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Demonstra os lancamentos da data escolhida                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ParC1 = Alias atual usado no BROWSE                           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ctba3Show(oDlgTree,cTAlias,nRec2Go)

DbSelectArea(cTAlias)
If ValType(nRec2Go) == "N" .and. nRec2Go > 0
	MsGoTo(nRec2Go)
Else
	DbGoTop()
	nRec2Go := Recno()
Endif

If ValType(oEnc3Vis) == "O" 														//// SE O OBJETO AINDA NAO EXISTIR (ABERTURA DA TELA)
	RegToMemory(cTAlias, .F., .T.,"SMTREE" )							//// SO ATUALIZA COM OS DADOS POSICIONADOS
	oEnc3Vis:Refresh(.T.)
Endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณctba3Bar     ณ Autor ณ Jorge Cury            ณ Data ณ 21/10/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ ToolBar especifica da rotina de CONSULTA com PARAMETROS       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ctbatreeCT2(oDlgTree)                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Nenhum                                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ SMALL                                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ParO1 = Objeto dialog atual                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ctba3Bar(cTAlias,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,lStopWin,nIndex, bVideo)

Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4
Local oBtn5
Local oBtn6
Local oBtn7
Local oBtn8

//DEFINE BUTTONBAR oBarTree SIZE 25,0 3D TOP OF oDlgTree
oBarTree := TBar():New( oDlgTree, 25, 0,.T.,,,,.F. )
DEFINE BUTTON oBtn1 RESOURCE "S4WB008N" 		OF oBarTree 	  ACTION Calculadora() TOOLTIP STR0010  		//"Calculadora..."
oBtn1:cTitle:=""

//DEFINE BUTTON RESOURCE "S4WB009N" 		OF oBarTree 	  ACTION Agenda() 	TOOLTIP STR0011  			//"Agenda"
//DEFINE BUTTON RESOURCE "S4WB010N" 		OF oBarTree 	  ACTION OurSpool()	TOOLTIP STR0012  			//"Spool"
//DEFINE BUTTON RESOURCE "S4WB016N" 		OF oBarTree       ACTION HelProg()	TOOLTIP STR0013  			//"Ajuda"

DEFINE BUTTON oBtOk RESOURCE "FINAL" 	OF oBarTree GROUP ACTION oDlgTree:End()	TOOLTIP "ALT+F4 - "+STR0006		 				//"Sair"
oBtOk:cTitle:=""
DEFINE BUTTON oBtn2 RESOURCE "PESQUISA"		OF oBarTree GROUP ACTION Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex) TOOLTIP "F6 - "+STR0001		//"Pesquisar"
oBtn2:cTitle:=""
DEFINE BUTTON oBtn3 RESOURCE "S4WB001N" 	OF oBarTree       ACTION cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu) TOOLTIP "F7 - "+STR0002		//"Incluir"
oBtn3:cTitle:=""
DEFINE BUTTON oBtn4 RESOURCE "ALTERA" 		OF oBarTree 	  ACTION cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu) TOOLTIP "F8 - "+STR0003		//"Alterar"
oBtn4:cTitle:=""
DEFINE BUTTON oBtn5 RESOURCE "EXCLUIR" 		OF oBarTree 	  ACTION cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu) TOOLTIP "F9 - "+STR0004		//"Excluir"
oBtn5:cTitle:=""
DEFINE BUTTON oBtn6 RESOURCE "RECALC" 		OF oBarTree 	  ACTION CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup) TOOLTIP "F5 - "+STR0005 //"Recalcula arvore"
oBtn6:cTitle:=""
If IsTPT(cTAlias)
	DEFINE BUTTON oBtn7 RESOURCE "S4WB005N" 	OF oBarTree       ACTION AxAcelera(cTAlias), CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup) TOOLTIP "F10 - "+STR0024	//"Acelerador"
	oBtn7:cTitle:=""
EndIf

If !Empty(bVideo)
	DEFINE BUTTON oBtn8 RESOURCE "CRITICA" 	OF oBarTree       ACTION Eval(bVideo,.T.) TOOLTIP STR0026	//"Vํdeo de Treinamento"
	oBtn8:cTitle:=""
EndIf

SETKEY(VK_F6,{|| Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex)})	//// "K_ALT_P" (ALT+P) 281
SETKEY(VK_F7,{|| cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_I" (ALT+I) 279
SETKEY(VK_F8,{|| cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_A" (ALT+A) 286
SETKEY(VK_F9,{|| cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_E" (ALT+E) 274
SETKEY(VK_F5,{|| CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup), lStopWin := .F.})													//// "K_ALT_R" (ALT+R) 275
SETKEY(VK_F10,{|| AxAcelera(cTAlias),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup), lStopWin := .F.})

IF lStopWin
	ctba3Show(oDlgTree,cTAlias)			/// EXECUTA A ATUALIZAวรO DA ENCHOICE PELA 1ช VEZ.
Endif

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณctba3mnu     ณ Autor ณ Jorge Cury            ณ Data ณ 21/10/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Retorna String com a data atual para consulta dos lancamentos ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ ctbatree                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ctba3mnu(oTree, oMnuTree)

Local cCargo	:= oTree:GetCargo()

If Left(cCargo, 1) == "1"		// Indica se tratar de conta sintetica
	oMnuTree:aItems[1]:Enable()	// (permite incluir abaixo)
	oMnuTree:aItems[2]:Enable()
	oMnuTree:aItems[3]:Enable()
	oMnuTree:aItems[4]:Enable()
	oMnuTree:aItems[5]:Enable()
	oMnuTree:aItems[6]:Enable()
ElseIf Left(cCargo,1) == "2"
	oMnuTree:aItems[1]:Enable()
	oMnuTree:aItems[2]:Disable()
	oMnuTree:aItems[3]:Enable()
	oMnuTree:aItems[4]:Enable()
	oMnuTree:aItems[5]:Enable()
	oMnuTree:aItems[6]:Enable()
Else
	oMnuTree:aItems[1]:Disable()
	oMnuTree:aItems[2]:Enable()
	oMnuTree:aItems[3]:Disable()
	oMnuTree:aItems[4]:Disable()
	oMnuTree:aItems[5]:Enable()
	oMnuTree:aItems[6]:Disable()
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณCtba3VarSup  ณ Autor ณ Marcos S. Lobo        ณ Data ณ 21/10/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Varre os niveis superiores a partir da entidade passada       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ ctbatree                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Ctba3VarSup(oTree, cCodEnt, cCampoTree, cMascara, nTamCpoTree, nTamMasc, nIndex, bTxtTree,lNewTree)

Local bAvalia
Local bCampo
Local aAreaEnt	:= GetArea()
Local lTipoTree	:= .F.
Local cTAlias	:= Alias()
Local cBmpCls := "BMPTABLE"
Local cBmpOpn := "BMPTABLE"//"BMPTRG"
Local cTreeSup:= ""
Local cClasse
Local cCargo
Local cCodSup
Local nLevel	:= 2
DEFAULT nIndex 	:= 2
DEFAULT lNewTree := .T.

Do Case
	Case cTAlias == 'CTT'
		bAvalia	:= { || CTT->CTT_FILIAL = xFilial("CTT") .And. CTT->CTT_CCSUP == cCodEnt .And. !Eof() }
		bCampo	:= { || CTT->CTT_CUSTO }
	Case cTAlias == 'SED'
		bAvalia	:= { || SED->ED_FILIAL = xFilial("SED") .And. SED->ED_CATSUP == cCodEnt .And. !Eof() }
		bCampo	:= { || SED->ED_CODCAT }
	Case cTAlias == 'CT1'
		bAvalia	:= { || CT1->CT1_FILIAL = xFilial("CT1") .And. CT1->CT1_CTASUP == cCodEnt .And. !Eof() }
		bCampo	:= { || CT1->CT1_CONTA }
/*
	Case cTAlias	== 'CTD'
		bAvalia	:= { || CTD->CTD_FILIAL = xFilial() .And. CTD->CTD_ITSUP == cCodEnt .And. !Eof() }
		bCampo	:= { || CTD->CTD_ITEM }
	Case cTAlias = 'CTH'
		bAvalia	:= { || CTH->CTH_FILIAL = xFilial() .And. CTH->CTH_CLSUP == cCodEnt .And. !Eof() }
		bCampo	:= { || CTH->CTH_CLVL }
*/		
	OtherWise
		Return
EndCase

cClasse	:= Alltrim((cTAlias)->(&(cCpoClasse)))
cCargo	:= cClasse + StrZero((cTAlias)->(RecNo()),12)
cCodSup	:= &(cTAlias+"->"+cCpoSup)
   
If !Empty(cCodSup) .and. !lNewTree
	dbSelectArea(cTAlias)
	nOrdAtu := IndexOrd()
	nRecAtu := Recno()
	dbSetOrder(1)
	If MsSeek(xFilial(cTAlias)+cCodSup)
		cTreeSup := Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12)
	Endif
	dbSetOrder(nOrdAtu)
	dbGoTo(nRecAtu)
	oTree:TreeSeek(cTreeSup)
Else
	oTree:TreeSeek("")
	oTree:CurrentNodeId := ""
	nLevel := 1
Endif

If cClasse == "1"
	cBmpCls := "FOLDER12"    /// 12=Azul Fechada / 13=Azul Aberta
	cBmpOpn := "FOLDER13"
Endif

If lNewTree
	DBADDTREE oTree PROMPT Eval(bTxtTree) RESOURCE cBmpCls,cBmpOpn CARGO cCargo	// Adiciono como nivel "
Else
	oTree:addItem(Eval(bTxtTree),Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12),cBmpCls,cBmpOpn,,,nLevel)
Endif

lTipoTree := .T.

DbSetOrder(nIndex)
MsSeek(xFilial("cTAlias") + cCodEnt)
While Eval(bAvalia)
	aAuxArea := GetArea()
	RestArea(aAreaENT)
	RestArea(aAuxArea)
	Ctba3VarSup(oTree,Eval(bCampo),cCampoTree,cMascara,nTamCpoTree,nTamMasc,nIndex,bTxtTree,lNewTree,cCpoSup)
	DbSkip()
EndDo

RestArea(aAreaENT)

DBENDTREE oTree

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณX2Nome    บAutor  ณMarcos S. Lobo      บ Data ณ  10/21/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o nome do cadastro em uso.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function X2Nome(cAliasTab)

Local cNameTab := ""

Do Case
	Case cAliasTab == "CTT"
		cNameTab := STR0018
	Case cAliasTab == "SED"
		cNameTab := STR0025	//"Categoria Financeira"
	Case cAliasTab == "CT1"
		cNameTab := "Conta Contแbil"		
EndCase		

Return(cNameTab)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRet3Recno บAutor  ณMarcos S. Lobo      บ Data ณ  10/22/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o Recno do ponteiro no Tree.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ret3Recno(oTree)

Local nRecno := 0

nRecno := val(Substr(oTree:GetCargo(),2,12))

Return(nRecno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtba3Pes  บAutor  ณMarcos S. Lobo      บ Data ณ  10/29/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a pesquisa no Tree baseado no cadastro.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,lStopWin,nIndex)

If Empty(cTAlias)
	cTAlias := Alias()
ElseIf cTAlias <> Alias()
	dbSelectArea(cTAlias)
Endif

If (cTAlias)->(RecCount()) == 0
	HELP(2,"ARQVAZIO",STR0021,STR0022)
	Return
Endif

If ValType(oTree) <> "O"
	HELP(2,"ARQVAZIO",STR0021,STR0022)
	Return
Else
	cCargo := oTree:GetCargo()
	If Empty(cCargo)
		HELP(2,"ARQVAZIO",STR0021,STR0022)
		Return
	Endif
Endif

cCadAnt 		:= cCadastro
cCadastro		+= " - "+STR0001

SET KEY VK_F6 TO //K_ALT_P - PESQUISAR
SET KEY VK_F7 TO //K_ALT_I - INCLUIR
SET KEY VK_F8 TO //K_ALT_A - ALTERAR
SET KEY VK_F9 TO //K_ALT_E - EXCLUIR
SET KEY VK_F5 TO //K_ALT_R - RECALCULAR TREE
SET KEY VK_F10 TO 

dbSelectArea(cTAlias)
nRecPos := Recno()
AxPesqui()

If ValType(oTree) == "O"
	If nRecPos <> (cTAlias)->(Recno())
		oTree:TreeSeek(Padr(Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12),80))
		oTree:Refresh()
		ctba3Show(oDlgTree,cTAlias,Ret3Recno(oTree))			/// SO ATUALIZA O ENCHOICE ภ DIREITA (JA ALTERADO)
	Endif
Endif

cCadastro 		:= cCadAnt

SETKEY(VK_F6,{|| Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex)})	//// "K_ALT_P" (ALT+P) 281
SETKEY(VK_F7,{|| cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_I" (ALT+I) 279
SETKEY(VK_F8,{|| cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_A" (ALT+A) 286
SETKEY(VK_F9,{|| cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_E" (ALT+E) 274
SETKEY(VK_F5,{|| CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup) , lStopWin := .F.})													//// "K_ALT_R" (ALT+R) 275
SETKEY(VK_F10,{|| AxAcelera(cTAlias),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup), lStopWin := .F.})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtba3Inc  บAutor  ณMarcos S. Lobo      บ Data ณ  10/22/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOperacao de Inclusao no cadastro, atualizando o tree        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,lStopWin,nIndex)
                                       
Local aSaveArea	:= GetArea()
Local nRecPos		:= 0
Local cTreeCont		:= ""
Local cBmpCls		:= "BMPTABLE"
Local cBmpOpn		:= "BMPTABLE" /// "BMPTRG"
PRIVATE INCLUI  	:= .T.
PRIVATE ALTERA	 	:= .F.
PRIVATE lRefresh	:= .F.

cCadAnt				:= cCadastro
cCadastro			+= " - "+STR0002		/// "Incluir"

If ValType(oTree) == "O"
	nRecPos		:= Ret3Recno(oTree)
	cTreeCont	:= oTree:GetCargo()
Endif

SET KEY VK_F6 TO //K_ALT_P - PESQUISAR
SET KEY VK_F7 TO //K_ALT_I - INCLUIR
SET KEY VK_F8 TO //K_ALT_A - ALTERAR
SET KEY VK_F9 TO //K_ALT_E - EXCLUIR
SET KEY VK_F5 TO //K_ALT_R - RECALCULAR TREE
SET KEY VK_F10 TO 

Do Case
	Case cTAlias == "SED"
		m1a030Mnt(cTAlias,,3, SED->ED_CODCAT, SED->ED_TPCART, SED->ED_CTADEB, SED->ED_CTACRED)
	Case cTAlias == "CTT"
		M1A200inc(cTAlias,nRecPos,3)
	Case cTAlias == "CT1"
		M1A220inc(cTAlias,nRecPos,3)		
ENDCASE

cClasse	:= Alltrim((cTAlias)->(&(cCpoClasse)))

If ValType(oTree) <> "O"			///Indica que ainda nใo hแ registros no cadastro tree nao foi criado
	cCadastro	:= cCadAnt
	If (cTAlias)->(RecCount()) > 0
		oDlgTree:End()
		lStopWin := .F.
		Return
	Endif
	
	If ValType(oTree) == "O"
		nRecPos		:= Ret3Recno(oTree)
		cTreeCont	:= oTree:GetCargo()
		
		oTree:TreeSeek(Padr("",80))
		oTree:Refresh()
		ctba3Show(oDlgTree,cTAlias,nRecPos)			/// SO ATUALIZA O ENCHOICE ภ DIREITA (JA ALTERADO)
	Endif
Else								///Inclusao ap๓s jแ existirem registros
	If cClasse == "1"
		cBmpCls := "FOLDER12"    /// 12=Azul Fechada / 13=Azul Aberta
		cBmpOpn := "FOLDER13"
	Endif
	
	If (cTAlias)->(Recno()) <> nRecPos .and. !Eof()	//// SE O RECNO POSICIONADO FOR DIFERENTE DO ANTERIOR
		cCodSup := ALLTRIM((cTAlias)->(&(cCpoSup)))
		If Empty(cCodSup)								/// SE FOR SINTETICA E O CODIGO SUPERIOR ESTIVER VAZIO (DE NIVEL 1)
			oTree:TreeSeek(Padr("",80))
			oTree:addItem(Eval(bTxtTree),Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12),cBmpCls,cBmpOpn,,,1)
			DBENDTREE oTree
		Else											/// SE TIVER A SUPERIOR PREENCHIDA
			nOrdNew	:= (cTAlias)->(IndexOrd())
			nRecNew := (cTAlias)->(Recno())
			dbSelectArea(cTAlias)						/// VERIFICA SE O REGISTRO CADASTRADO FAZ PARTE DO MESMO GRUPO
			dbSetOrder(1)
			If MsSeek(xFilial(cTAlias)+cCodSup)
				If Recno() <> nRecPos				//// SE O CODIGO SUPERIOR FOR DIFERENTE DO TREE POSICIONADO
					cTreeCont := Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12)				//// USA O TREE DO CODIGO SUPERIOR ADICIONADO
				Endif
			Endif
			dbSetOrder(nOrdNew)
			dbGoTo(nRecNew)
			oTree:TreeSeek(Padr(cTreeCont,80))													//// PESQUISA A POSICAO DO SUPERIOR NO TREE
			If (cTAlias)->(&(cCpoClasse)) == "1"			/// SE FOR SINTETICA
				oTree:addItem(Eval(bTxtTree),Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12),cBmpCls,cBmpOpn,,,2)
				DBENDTREE oTree
			Else  																		/// SE FOR ANALITICA
				oTree:addItem(Eval(bTxtTree),Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12),cBmpCls,cBmpOpn,,,2)
			Endif
		Endif
		oTree:Refresh()
		ctba3Show(oDlgTree,cTAlias,Ret3Recno(oTree))			/// SO ATUALIZA O ENCHOICE ภ DIREITA (JA ALTERADO)
	Endif
Endif

cCadastro	:= cCadAnt

SETKEY(VK_F6,{|| Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex)})	//// "K_ALT_P" (ALT+P) 281
SETKEY(VK_F7,{|| cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu,nIndex)})	//// "K_ALT_I" (ALT+I) 279
SETKEY(VK_F8,{|| cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu,nIndex)})	//// "K_ALT_A" (ALT+A) 286
SETKEY(VK_F9,{|| cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_E" (ALT+E) 274
SETKEY(VK_F5,{|| CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup) , lStopWin := .F.})													//// "K_ALT_R" (ALT+R) 275
SETKEY(VK_F10,{|| AxAcelera(cTAlias),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup), lStopWin := .F.})

RestArea(aSaveARea)

Return(oTree:GetCargo())

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtba3Alt  บAutor  ณMarcos S. Lobo      บ Data ณ  10/22/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOperacao de Alteracao do Cadastro, atualizando o tree       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,lStopWin,nIndex)

Local nRecPos		:= 0
Local cTreeCont		:= ""
Local lCabeca		:= .F.
PRIVATE INCLUI := .F.
PRIVATE ALTERA := .T.
PRIVATE lRefresh	:= .F.

If cTAlias <> Alias()
	dbSelectArea(cTAlias)
Endif

If (cTAlias)->(RecCount()) == 0 .or. ValType(oTree) <> "O"
	HELP(2,"ARQVAZIO",STR0021,STR0022)
	Return
Endif

If ValType(oTree) == "O"
	nRecPos		:= Ret3Recno(oTree)
	cTreeCont	:= oTree:GetCargo()
	
	If Empty(cTreeCont)
		HELP(2,"ARQVAZIO",STR0021,STR0022)
		Return
	Endif
	
	If nRecPos <> Recno()
		dbGoTo(nRecPos)
	Endif
Endif

cCadAnt 		:= cCadastro
cCadastro		+= " - "+STR0003		/// "Alterar"

cDescEnt	:= (cTAlias)->(&(cCpoDesc))					//// DESCRICAO ANTES DA ALTERACAO
cCodSupOri	:= (cTAlias)->(&(cCpoSup))				//// CODIGO SUPERIOR ANTES DA ALTERACAO

SET KEY VK_F6 TO //K_ALT_P - PESQUISAR
SET KEY VK_F7 TO //K_ALT_I - INCLUIR
SET KEY VK_F8 TO //K_ALT_A - ALTERAR
SET KEY VK_F9 TO //K_ALT_E - EXCLUIR
SET KEY VK_F5 TO //K_ALT_R - RECALCULAR TREE
SET KEY VK_F10 TO 

DO CASE
	CASE cTAlias == "CTT"
		M1A200Alt(cTAlias,nRecPos,4)
	CASE cTAlias == "SED"
		RegToMemory(cTAlias,.F.,.F.)
		m1a030Mnt(cTAlias,,4)
	CASE cTAlias == "CT1"
		M1A220Alt(cTAlias,nRecPos,4)		
ENDCASE

cCodSup := (cTAlias)->(&(cCpoSup))			/// CODIGO SUPERIOR DO REGISTRO ALTERADO

If ValType(oTree) <> "O"			///Indica que ainda nใo hแ registros no cadastro tree nao foi criado
	If (cTAlias)->(RecCount()) > 0
		oDlgTree:End()
		lStopWin := .F.
		Return
	Endif
	
	If ValType(oTree) == "O"
		nRecPos		:= Ret3Recno(oTree)
		cTreeCont	:= oTree:GetCargo()
		
		oTree:TreeSeek(Padr("",80))
		oTree:Refresh()
		ctba3Show(oDlgTree,cTAlias,nRecPos)			/// SO ATUALIZA O ENCHOICE ภ DIREITA (JA ALTERADO)
	Endif
Else
	If cDescEnt <> (cTAlias)->(&(cCpoDesc)) .or. cCodSupOri <> cCodSup  //// RECRIA O ITEM SOMENTE SE A DESCRICAO/COD SUP. FOR ALTERADO
		oTree:DelItem()
		If !Empty(cCodSup)					/// SE FOR SINTETICA DE NIVEL 1
			If cCodSupOri <> cCodSup										  //// SE O COD SUP FOI ALTERADO LOCALIZA O NOVO SUPERIOR
				nOrdNew	:= (cTAlias)->(IndexOrd())
				nRecNew := (cTAlias)->(Recno())
				dbSelectArea(cTAlias)						/// VERIFICA SE O REGISTRO CADASTRADO FAZ PARTE DO MESMO GRUPO
				dbSetOrder(1)
				If MsSeek(xFilial(cTAlias)+cCodSup)
					cTreeCont := Alltrim((cTAlias)->(&(cCpoClasse))) + StrZero((cTAlias)->(RecNo()),12)				//// USA O TREE DO CODIGO SUPERIOR ADICIONADO
				Endif
				dbSetOrder(nOrdNew)
				dbGoTo(nRecNew)
			Endif
			lCabeca := .F.	
		Else
			lCabeca := .T.
		Endif
		oTree:TreeSeek(Padr(cTreeCont,80))
		Ctba3VarSup(oTree, &(cTAlias+"->"+cCampoTree) ,cCampoTree, cMascara, nTamCpoTree,nTamMasc,nIndex,bTxtTree,lCabeca,cCpoSup)
	Endif
	
	oTree:Refresh()
	ctba3Show(oDlgTree,cTAlias,Ret3Recno(oTree))			/// SO ATUALIZA O ENCHOICE ภ DIREITA (JA ALTERADO)
Endif

cCadastro 		:= cCadAnt

SETKEY(VK_F6,{|| Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex)})	//// "K_ALT_P" (ALT+P) 281
SETKEY(VK_F7,{|| cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_I" (ALT+I) 279
SETKEY(VK_F8,{|| cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_A" (ALT+A) 286
SETKEY(VK_F9,{|| cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_E" (ALT+E) 274
SETKEY(VK_F5,{|| CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup) , lStopWin := .F.})													//// "K_ALT_R" (ALT+R) 275
SETKEY(VK_F10,{|| AxAcelera(cTAlias),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup), lStopWin := .F.})

Return(oTree:GetCargo())

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtba3Exc  บAutor  ณMarcos S. Lobo      บ Data ณ  10/22/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณOperacao de Exclusใo do cadastro, atualizando o tree.                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,lStopWin,nIndex)

Local nRecPos		:= 0
Local cTreeCont		:= ""
PRIVATE INCLUI := .F.
PRIVATE ALTERA := .F.
PRIVATE lRefresh	:= .F.

If cTAlias <> Alias()
	dbSelectArea(cTAlias)
Endif

If (cTAlias)->(RecCount()) == 0 .or. ValType(oTree) <> "O"
	HELP(2,"ARQVAZIO",STR0021,STR0022)
	Return
Endif

If ValType(oTree) == "O"
	nRecPos		:= Ret3Recno(oTree)
	cTreeCont	:= oTree:GetCargo()
	
	If Empty(cTreeCont)
		HELP(2,"ARQVAZIO",STR0021,STR0022)
		Return
	Endif
	
	If nRecPos <> Recno()
		dbGoTo(nRecPos)
	Endif
Endif

cCadAnt 		:= cCadastro
cCadastro		+= " - "+STR0004		/// "Excluir"

SET KEY VK_F6 TO //K_ALT_P - PESQUISAR
SET KEY VK_F7 TO //K_ALT_I - INCLUIR
SET KEY VK_F8 TO //K_ALT_A - ALTERAR
SET KEY VK_F9 TO //K_ALT_E - EXCLUIR
SET KEY VK_F5 TO //K_ALT_R - RECALCULAR TREE

DO CASE
	CASE cTAlias == "CTT"
		M1A200Del(cTAlias,nRecPos,5)
	CASE cTAlias == "SED"
		M1A030Exc(cTAlias,cCadastro,5)
	CASE cTAlias == "CT1"
		M1A220Del(cTAlias,nRecPos,5)		
ENDCASE
                        
If ValType(oTree) <> "O"			///Indica que ainda nใo hแ registros no cadastro tree nao foi criado
	If (cTAlias)->(RecCount()) > 0
		oDlgTree:End()
		lStopWin := .F.
		Return
	Endif
Else
	If (cTAlias)->(Deleted()) .and. oTree:TreeSeek(Padr(cTreeCont,80))
		oTree:DelItem()
		oTree:Refresh()
	Endif
	ctba3Show(oDlgTree,cTAlias,Ret3Recno(oTree))			/// SO ATUALIZA O ENCHOICE ภ DIREITA (JA ALTERADO)
Endif

cCadastro 		:= cCadAnt

SETKEY(VK_F6,{|| Ctba3Pes(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex)})	//// "K_ALT_P" (ALT+P) 281
SETKEY(VK_F7,{|| cCargoAtu := Ctba3Inc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_I" (ALT+I) 279
SETKEY(VK_F8,{|| cCargoAtu := Ctba3Alt(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_A" (ALT+A) 286
SETKEY(VK_F9,{|| cCargoAtu := Ctba3Exc(cTAlias,cCampoTree,nTamCpoTree,cMascara,nTamMasc,cCpoSup,bTxtTree,cCpoDesc,@lStopWin,nIndex),CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)})	//// "K_ALT_E" (ALT+E) 274
SETKEY(VK_F5,{|| CTTreeRfsh(cTAlias,nIndex,@oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup) , lStopWin := .F.})													//// "K_ALT_R" (ALT+R) 275

Return(oTree:GetCargo())
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTTReeRfshบAutor  ณSimone Mie Sato     บ Data ณ  05/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh do Tree.                                            บฑฑ                                                     
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTTreeRfsh(cTAlias,nIndex,oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)

Return Processa({||AuxTreeRfsh(cTAlias,nIndex,oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu) },STR0017) //"Carregando Estrutura. Aguarde..."

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณAuxTreeRfshบAutor  ณSimone Mie Sato     บ Data ณ  10/05/05  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณRefresh do Tree.                                            บฑฑ                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AuxTreeRfsh(cTAlias,nIndex,oTree,cMascara, nTamCpoTree, nTamMasc,nIndex,bTxtTree,cCpoSup,cCargoAtu)

dbSelectArea(cTAlias)
ProcRegua((cTAlias)->(RecCount()))
If (cTAlias)->(RecCount()) > 0
	oEnc3Vis:Hide()
	oTree:Hide()
	oTree:BeginUpdate()
	oTree:Reset()
		
	dbSelectArea(cTAlias)
	dbSetOrder(nIndex+1)
	MsSeek(xFilial(cTAlias),.T.)		// Busco o nivel da conta inicial		

	DO CASE
		CASE cTAlias == 'CTT'
			MsSeek(xFilial(cTAlias),.T.)		// Busco o nivel da conta inicial
			While !Eof() .and. CTT->CTT_FILIAL == xFilial("CTT") .AND. Empty(CTT->CTT_CCSUP)
				If !Empty(CTT->CTT_CUSTO)
					Ctba3VarSup(oTree, CTT->CTT_CUSTO,cCampoTree, cMascara, nTamCpoTree,nTamMasc,nIndex+1,bTxtTree,.T.,cCpoSup)
				EndIf
				dbSkip()
			Enddo
		CASE cTAlias == 'SED'
			MsSeek(xFilial(cTAlias),.T.)		// Busco o nivel da conta inicial
			While !Eof() .and. SED->ED_FILIAL == xFilial("SED") .AND. Empty(SED->ED_CATSUP)
				If !Empty(SED->ED_CODCAT)
					Ctba3VarSup(oTree, SED->ED_CODCAT,cCampoTree, cMascara, nTamCpoTree,nTamMasc,nIndex+1,bTxtTree,.T.,cCpoSup)
				EndIf
				dbSkip()
			Enddo
		CASE cTAlias == 'CT1'
			MsSeek(xFilial(cTAlias),.T.)		// Busco o nivel da conta inicial
			While !Eof() .and. CT1->CT1_FILIAL == xFilial("CT1") .AND. Empty(CT1->CT1_CTASUP)
				If !Empty(CT1->CT1_CONTA)
					Ctba3VarSup(oTree, CT1->CT1_CONTA,cCampoTree, cMascara, nTamCpoTree,nTamMasc,nIndex+1,bTxtTree,.T.,cCpoSup)
				EndIf
				dbSkip()
			Enddo			
	EndCase
	oTree:Refresh()
	oTree:EndUpdate()     
	If cCargoAtu <> Nil
		oTree:TreeSeek(cCargoAtu)		
	EndIf
	oTree:Show()	
	oEnc3Vis:Show()
Endif

Return
