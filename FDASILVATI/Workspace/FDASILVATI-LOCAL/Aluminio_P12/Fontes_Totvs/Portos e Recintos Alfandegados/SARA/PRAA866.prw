#include "TOTVS.CH"
#include "PRCONST.CH"
#include "PROTHEUS.CH"
#include "FWBROWSE.CH"
#include "FWMVCDEF.CH"
#include "PARMTYPE.CH"
#include "DBINFO.CH"
#include "PRAA866.CH"

#define __FILIAL__   1
#define __COD__      2
#define __DESC__     3
#define __IDLEG__    4
#define __PARENT__   5
#define __SIS__      6
#define __TIPO__     7
#define __STATUS__   8
#define __POSX__     9
#define __POSY__    10
#define __HEIGHT__  11
#define __WIDTH__   12
#define __VISIVEL__ 13
#define __OBS__     14
#define __COR__     15
#define __IMG__     16
#define __IMGH__    17
#define __IMGD__    18
#define __FUNDO__    19

#define __CODSYS__   1
#define __DESSYS__   2
#define __URLWSV__   3
#define __URLWSE__   4
#define __CODARE__   5
#define __DESARE__   6
#define __CORARE__   7
#define __DBSIMG__   8
#define __DBSIMG__   8
#define __DBSIMGH__  9
#define __DBSIMGD__ 10

//Private nConfigVirtualizacao := nil

Function PRAA866()
	Private nConfigVirtualizacao := 1	
    If (GetRemoteType() == 5)
   		Alert(STR0046)          
	    return .F.
    endif  
	PRAA866_00_Cria_Tela()
Return

Function PRAA8661()
	Private nConfigVirtualizacao := 0
	PRAA866_00_Cria_Tela()
Return

Static Function PRAA866_00_Cria_Tela()
	Local nSpaceL := 0
	Local nSpaceT := 0
	Local oScroll := nil

	Private oListSis             := nil
	Private oDlgSis              := nil
	Private oTPanelVirtualizacao := nil
	Private oTPanelC1            := nil
	Private oTPanelC2            := nil
	Private oTPanelL3            := nil
	Private oBrowseT             := nil
	Private oColumns             := nil
	Private oTGetItem            := nil
	Private oTGetID              := nil
	Private oTGetWidth           := nil
	Private oTGetHeight          := nil
	Private oTGetStatus          := nil
	Private oTGetTipo            := nil
	Private oTGetObs             := nil

	Private lClick               := .F.
	Private lClickPesq           := .F.
	Private lAbreTela            := .F.
	Private lUltimoNivel         := .F.
	Private lAlterou             := .F.

	Private aSystemsParam        := {}
	Private aTFolder             := {}
	Private aImgUltNvl           := {}

	Private nSystemSelect        := 0
	Private cParentIni           := '0                                                 '
	Private cParentAtu           := cParentIni
	Private cParentAnt           := cParentIni
	Private nShapeAtu            := 0
	Private nShapeAnt            := 0
	Private nTamCntLarg          := 0
	Private nTamCntAltu          := 0
	Private nTamCelLarg          := 50
	Private nTamCelAltu          := 50
	Private nReg                 := 0
	Private nQtdImgUltNvl        := 0

	Private nTst := 0

	Private cFileTab              := ""
	Private cAliasGeral           := GetNextAlias()
	Private cAlias                := GetNextAlias()
	Private cAliasWS              := ""
	Private cFiltro               := ""
	Private cItemEdit             := ""
	Private cIDEdit               := ""
	Private cWidthEdt             := "   "
	Private cHeightEdt            := "   "
	Private cStatusEdt            := ""
	Private cTipoEdt              := ""
	Private cObsEdt               := ""
	Private cMV_CBS               := SuperGetMv('MV_SARACBS', .T., '#FF0000')
	Private cMV_CBN               := SuperGetMv('MV_SARACBN', .T., '#000000')
	Private cMV_CS                := SuperGetMv('MV_SARACS' , .T., '#DDDDDD')
	Private cMV_CP                := SuperGetMv('MV_SARACP' , .T., '#000000')
	Private cMV_DIMG              := SuperGetMv('MV_SARADIM', .T., '\\SARA\\IMAGENS\\')
	Private cMV_SIMG              := SuperGetMv('MV_SARASIM', .T., 'noimage.png')
	Private cMV_DTMP              := SuperGetMv('MV_SARATMP', .T., 'C:\Temp\')
	Private aFiltroHier	:= {}
	Private aCoors := FWGetDialogSize(oMainWnd)

	Private oLayer                 := nil
	Private oFont                  := nil
	Private oTButtonRefresh        := nil
	Private oTButtonAdd            := nil
	Private oTButtonAddArea        := nil
	Private oTButtonDel            := nil
	Private oTButtonDistrib        := nil
	Private oTButtonSave           := nil
	Private oTButtonClose          := nil
	Private oTButtonPesq           := nil
	Private oTButtonPesqNiv        := nil
	Private oTButtonDelPesq        := nil
	Private oTFolder               := nil
	Private oSayArea 		          := nil
	Private oSayAltura             := nil
	Private oSayLargura            := nil
	Private oSayStatus             := nil
	Private oSayTipo               := nil
	Private oSayObs                := nil

	Private cTitulo := ''

	Private  cFileTabPesq
	Private  aCamposPesq := {}
	Private  cAliasPesq := SGetNAlias()
	Private  aDadosPesq  := {}
	Private  oPnlAct
	Private  aHierarq := {}
	Private  nHierarq := 0
	conout('------------- Inicio Log -------------')
	
	conout('cMV_CBS: ' + cMV_CBS)
	conout('cMV_CBN: ' + cMV_CBN)
	conout('cMV_CS: ' + cMV_CS)
	conout('cMV_CP: ' + cMV_CP)
	conout('cMV_DIMG: ' + cMV_DIMG)
	conout('cMV_SIMG: ' + cMV_SIMG)    

	PRAA866_35_SelecionaSistema()

	If lAbreTela == .F.
		Return
	Endif

	PRAA866_58_CpyImage()

	If nConfigVirtualizacao == 1
		cTitulo := STR0031 + ' ' + STR0001
	Else
		cTitulo := STR0030 + ' ' + STR0001
	EndIf

	DEFINE DIALOG oDlg PIXEL FROM aCoors[1], aCoors[2] TO aCoors[3], aCoors[4]
//	DEFINE DIALOG oDlg TITLE STR0001 FROM 180,180 TO 900,900 PIXEL

	cQuery := ""
	cQuery += " SELECT DBU_FILIAL, "
	cQuery += "        DBU_COD, "
	cQuery += "        DBU_DESC, "
	cQuery += "        DBU_IDLEG, "
	cQuery += "        DBU_PARENT, "
	cQuery += "        DBU_SIS, "
	cQuery += "        DBU_TIPO, "
	cQuery += "        DBU_STATUS, "
	cQuery += "        DBU_X, "
	cQuery += "        DBU_Y, "
	cQuery += "        DBU_HEIGHT, "
	cQuery += "        DBU_WIDTH, "
	cQuery += "        DBU_VISUAL, "
	cQuery += "        DBU_OBS,  "
	cQuery += "        DBS_COR, "
	cQuery += "        DBS_IMG, "
	cQuery += "        DBS_IMGH, "
	cQuery += "        DBS_IMGD, "
	cQuery += "        DBS_FUNDO "
	cQuery += "   FROM " + RetSQLName('DBU')
	cQuery += "  INNER JOIN " + RetSQLName('DBS')
	cQuery += "     ON DBS_FILIAL = DBU_FILIAL "
	cQuery += "    AND DBS_COD    = DBU_TIPO "
	cQuery += "    AND DBS_SIS    = DBU_SIS "
	cQuery += "  WHERE DBU_FILIAL = '" + xFilial('DBU') + "' "
	cQuery += "    AND DBU_SIS = '" + aSystemsParam[nSystemSelect][__CODSYS__] + "' "
	
	If nConfigVirtualizacao == 0
		cQuery += "    AND DBU_VISUAL = 1 "
	endif
	
	cQuery += "    AND " + RetSQLName('DBU') + " .D_E_L_E_T_ <> '*' "
	cQuery += "    AND " + RetSQLName('DBS') + " .D_E_L_E_T_ <> '*' "
	cQuery += "  ORDER BY DBS_FUNDO, DBU_IDLEG"

	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasGeral,.F.,.T.)

	cFileTab := CriaTrab(Nil,.F.)
	dbSelectArea(cAliasGeral)
	(cAliasGeral)->(DbGoTop())
	Copy to &cFileTab
	(cAliasGeral)->(DbCloseArea())

	dbUseArea(.T.,,cFileTab,(cAlias),.F.,)

	// Cria o arquivo de indice para a tabela temporaria
	IndRegua(cAlias, cFileTab + 'A' , 'DBU_FILIAL+DBU_COD'   ,,, /*STR0052*/) //"Selecionando Registros..."
	IndRegua(cAlias, cFileTab + 'B' , 'DBU_FILIAL+DBU_PARENT',,, /*STR0052*/) //"Selecionando Registros..."
	IndRegua(cAlias, cFileTab + 'C' , 'DBU_FILIAL+DBU_IDLEG',,, /*STR0052*/) //"Selecionando Registros..."

	(cAlias)->(dbClearIndex())
	(cAlias)->(dbSetIndex(cFileTab + 'A' + OrdBagExt()))
	(cAlias)->(dbSetIndex(cFileTab + 'B' + OrdBagExt()))
	(cAlias)->(dbSetIndex(cFileTab + 'C' + OrdBagExt()))

//	oPanelS := TPanel():Create(oDlg,00,00,"",,,,,, 363, 218)
//	oPanelI := TPanel():Create(oDlg,00,00,"",,,,,, 200, 140)
//
//	//oPanelS:Align := CONTROL_ALIGN_TOP
//	oPanelI:Align := CONTROL_ALIGN_BOTTOM
//
	oLayer := FWLayer():new()
//	oLayer:Init(oPanelS, .T.)
	oLayer:Init(oDlg,.F.)

//	oLayer:addCollumn('Col01',70,.F.)
		oLayer:addCollumn('Col01',65,.F.)
		oLayer:addCollumn('Col02',35,.F.)
	

	If nConfigVirtualizacao == 1
		cTitulo := STR0031 + ' ' + STR0001
	Else
		cTitulo := STR0030 + ' ' + STR0001
	EndIf

//	oLayer:addWindow('Col01','C1_Win01',cTitulo, 100,.F.,.F.,,,)
	If nConfigVirtualizacao == 1
		oLayer:addWindow('Col01','C1_Win02',cTitulo, 70,.T.,.F.,,,)
		oLayer:addWindow('Col01','C1_Win03',"Edição", 30,.T.,.F.,,,)
		oLayer:addWindow('Col02','C2_Win01',cTitulo, 100,.T.,.F.,,,)
		oLayer:setColSplit('Col02', CONTROL_ALIGN_LEFT)
		oPanelI := TPanel():Create(oLayer:GetWinPanel('Col01','C1_Win03'),00,00,"",,,,,, 200, 140)
		oPanelI:Align := CONTROL_ALIGN_ALLCLIENT
	Else
		oLayer:addWindow('Col01','C1_Win02',cTitulo, 70,.T.,.F.,,,)
		oLayer:addWindow('Col01','C1_Win03',"Pesquisa", 30,.T.,.F.,,,)
		oLayer:addWindow('Col02','C1_Win01',"Detalhes", 100,.T.,.F.,,,)
		oLayer:setColSplit('Col02', CONTROL_ALIGN_LEFT)
		oPanelS := oLayer:GetWinPanel('Col02','C1_Win01')
		oPanelS := TPanel():Create(oPanelS,00,00,"",,,,,, 200, 140)
		oPanelS:Align := CONTROL_ALIGN_ALLCLIENT
		oPanelL := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 2)
		oPanelL:Align := CONTROL_ALIGN_LEFT
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 2)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oPanelR := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 2)
		oPanelR:Align := CONTROL_ALIGN_RIGHT
	EndIf
	
	
	If nConfigVirtualizacao == 1
		cTitulo := STR0031 + ' ' + STR0002
	Else
		cTitulo := STR0030 + ' ' + STR0002
	EndIf
	
	
	//oLayer:addWindow('Col02','C2_Win01',cTitulo, 100,.F.,.F.,,,)
	
//	oTPanelC1 := oLayer:getWinPanel('Col01','C1_Win01')
	//oTPanelC2 := oLayer:getWinPanel('Col02','C2_Win01')
//	oTPanelC2 := oLayer:getColPanel('Col02')
	//oLayer:setColSplit('Col02', CONTROL_ALIGN_LEFT)

	//oTPanelC1:Align := CONTROL_ALIGN_ALLCLIENT
	//oTPanelC2:Align := CONTROL_ALIGN_ALLCLIENT

	oFont := TFont():New('Arial',,15,.T.)
	
	oTPanelVirtualizacao := TPaintPanel():new(0,0,1,1,oLayer:GetWinPanel('Col01','C1_Win02'))
	oTPanelVirtualizacao:Align       := CONTROL_ALIGN_ALLCLIENT
//	If GetRemoteType() == 5
//		oTPanelVirtualizacao:blDblClick   := {|x,y| PRAA866_25_ClickShape(x,y,oTPanelVirtualizacao)}
//		oTPanelVirtualizacao:blClicked  := {|x,y| PRAA866_17_DblClickShape(x,y,oTPanelVirtualizacao)}
//	Else
		oTPanelVirtualizacao:blClicked   := {|x,y| PRAA866_25_ClickShape(x,y,oTPanelVirtualizacao)}
		oTPanelVirtualizacao:blDblClick  := {|x,y| PRAA866_17_DblClickShape(x,y,oTPanelVirtualizacao)}
//	EndIf
 	oTPanelVirtualizacao:SetReleaseButton(.T.)
 	
	If nConfigVirtualizacao == 1

		oSayArea    := TSay():Create( oPanelI,{||STR0004 },  4+nSpaceT, 13+nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		oSayID      := TSay():Create( oPanelI,{||STR0029 },  18+nSpaceT, 13+nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		oSayAltura  := TSay():Create( oPanelI,{||STR0006 }, 32+nSpaceT, 10+nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		oSayLargura := TSay():Create( oPanelI,{||STR0005 }, 32+nSpaceT, 80+nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)

		oTGetItem   := TGet():Create( oPanelI,{|u| If( PCount() > 0, cItemEdit  := u, cItemEdit)},  3+nSpaceT,  30+nSpaceL, 106, 009, "!@" ,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,cItemEdit ,,,,)
		oTGetID     := TGet():Create( oPanelI,{|u| If( PCount() > 0, cIDEdit  := u, cIDEdit)},  17+nSpaceT,  30+nSpaceL, 106, 009, "!@" ,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,cIDEdit ,,,,)

		oTGetHeight := TGet():Create( oPanelI,{|u| If( PCount() > 0, cHeightEdt := u, cHeightEdt)},31+nSpaceT,  30+nSpaceL, 030, 009, "@@@",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cHeightEdt,,,,)
		oTGetWidth  := TGet():Create( oPanelI,{|u| If( PCount() > 0, cWidthEdt  := u, cWidthEdt)}, 31+nSpaceT, 106+nSpaceL, 030, 009, "@@@",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cWidthEdt ,,,,)

		oTButtonRefresh  := TButton():Create( oPanelI,45+nSpaceT, 30+nSpaceL,STR0007 ,{||PRAA866_19_AtualizaTamanho()},40,11,,,,.T.,,,,,,)
		oTButtonDistrib  := TButton():Create( oPanelI,45+nSpaceT, 75+nSpaceL,STR0008 ,{||PRAA866_07_DistribuirItens()},40,11,,,,.T.,,,,,,)

		oTButtonAdd      := TButton():Create( oPanelI, 2+nSpaceT,145+nSpaceL,STR0009 ,{||PRAA866_11_addItemButton()}  ,65,11,,,,.T.,,,,,,)
		oTButtonAddArea  := TButton():Create( oPanelI,17+nSpaceT,145+nSpaceL,STR0010 ,{||PRAA866_15_AddAreaComum()}   ,65,11,,,,.T.,,,,,,)
		oTButtonDel      := TButton():Create( oPanelI,31+nSpaceT,145+nSpaceL,STR0011 ,{||PRAA866_08_removeItButton()} ,65,11,,,,.T.,,,,,,)
		oTButtonDelAll   := TButton():Create( oPanelI,46+nSpaceT,145+nSpaceL,STR0039 ,{||PRAA866_52_removeAllButton()} ,65,11,,,,.T.,,,,,,)
		
		oPnlAct := TPanel():Create(oLayer:GetWinPanel('Col01','C1_Win02'),00,00,"",,,,,RGB(236,240,244), 10, 10)
		oPnlAct:Align := CONTROL_ALIGN_TOP
		
		oTButtonSave	:= THButton():New(1,1,STR0014,oPnlAct,{||PRAA866_34_BtnSalvar()},25,10,,)
		oTButtonSave:Align := CONTROL_ALIGN_LEFT
		oTButtonSave:SetColor(RGB(006,067,113),)
		
		oTButtonBack	:= THButton():New(1,1,STR0012,oPnlAct,{||PRAA866_16_VoltaTela()},25,10,,)
		oTButtonBack:Align := CONTROL_ALIGN_LEFT
		oTButtonBack:SetColor(RGB(006,067,113),)
		
		oTButtonClose	:= THButton():New(1,1,STR0013,oPnlAct,{||PRAA866_29_FecharTela()},20,10,,)
		oTButtonClose:Align := CONTROL_ALIGN_RIGHT
		oTButtonClose:SetColor(RGB(006,067,113),)
		
//		oTButtonSave     := TButton():Create( oPanelI,17+nSpaceT,228+nSpaceL,STR0014 ,{||PRAA866_34_BtnSalvar()} ,65,11,,,,.T.,,,,,,)
//		oTButtonClose    := TButton():Create( oPanelI,31+nSpaceT,228+nSpaceL,STR0013 ,{||PRAA866_29_FecharTela()},65,11,,,,.T.,,,,,,)
//		oTButtonBack     := TButton():Create( oPanelI, 2+nSpaceT,228+nSpaceL,STR0012 ,{||PRAA866_16_VoltaTela()} ,65,11,,,,.T.,,,,,,)
		
		PRAA866_02_CriaFWBrowse()

	Else
		//oTPanelL2:Align := CONTROL_ALIGN_ALLCLIENT

//		aTFolder := { STR0032, STR0033 }
//        oTFolder := TFolder():New( 1,2,aTFolder,,oPanelI,,,,.T.,,359,/*53*/138 )

		//Folder 1

		//////criar tabela temporaria vazia	para aliar com o oBrowse//////////////
		Aadd(aCamposPesq, {'ID', 'C', 10, 0})
		cFileTabPesq := CriaTrab(aCamposPesq) // Cria o arquivo físico da tabela temporária com base na estrutura

		//Disponibiliza a tabela temporária para uso pelo programa
		dbUseArea(.T.,,cFileTabPesq,(cAliasPesq),.F.,)

		// Cria o arquivo de indice para a tabela temporaria
		IndRegua(cAliasPesq, cFileTabPesq + 'A' , 'ID',,, /*STR0052*/) //"Selecionando Registros..."

		dbClearIndex()

		dbSetIndex(cFileTabPesq + 'A' + OrdBagExt())
		/////////////fim cricao da tabela temporaria vazia///////////////////////

		//oBrowsePesq := FWMarkBrowse():New(oTFolder:aDialogs[1])
		oBrowsePesq := FWBrowse():New(oLayer:GetWinPanel('Col01','C1_Win03'))
//		oBrowsePesq:Align := CONTROL_ALIGN_ALLCLIENT
		oBrowsePesq:SetDataTable()
		oBrowsePesq:SetAlias(cAliasPesq)
		oBrowsePesq:SetDescription(STR0040)
		//oBrowsePesq:AddButton('Pesquisar',{| | PRAA866_55_Pesquisar(aSystemsParam[nSystemSelect][__CODSYS__],cParentAtu)},,1,2)
		//oBrowsePesq:AddButton('Pesquisar em Nivel',{| | PRAA866_55_PesquisarNivel(aSystemsParam[nSystemSelect][__CODSYS__],cParentAtu)},,1,2)
		oBrowsePesq:DisableSeek()
		oBrowsePesq:DisableConfig()
		oBrowsePesq:DisableReport()
		//oBrowsePesq:Activate(oTFolder:aDialogs[1])
		oBrowsePesq:Activate()

		//Folder 2
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oSayArea    := TSay():Create( oPanelT,{||STR0004 }, 2, nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oTGetItem   := TGet():Create( oPanelT, {|u| If( PCount() > 0, cItemEdit := u , cItemEdit)}, 0, nSpaceL, 106, 009, "!@",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,cItemEdit)
		oTGetItem:Align:= CONTROL_ALIGN_ALLCLIENT
		
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oSayStatus  := TSay():Create( oPanelT,{||STR0027 }, 2, nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oTGetStatus := TGet():Create( oPanelT,{|u| If( PCount() > 0, cStatusEdt := u, cStatusEdt)}, 0,  nSpaceL, 50, 009,  "!@",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,cStatusEdt/*,, , , , , , STR0027 ,1, , , */)
		oTGetStatus:Align:= CONTROL_ALIGN_ALLCLIENT
		
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oSayTipo    := TSay():Create( oPanelT,{||STR0028 }, 2, nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oTGetTipo   := TGet():Create( oPanelT,{|u| If( PCount() > 0, cTipoEdt := u  , cTipoEdt)}  , 0,  nSpaceL, 50, 009,  "!@",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.T.,.F.,,cTipoEdt/*  ,, , , , , , STR0028 ,1, , , */)
		oTGetTipo:Align:= CONTROL_ALIGN_ALLCLIENT
		
		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 10)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oSayObs     := TSay():Create( oPanelT,{||STR0029 }, 2, nSpaceL,,oFont,,,,.T.,CLR_BLACK,CLR_RED,500,500)
		
//		oTGetObs    := TMultiGet():Create( oPanelS,{|u| If( PCount() > 0, cObsEdt := u   , cObsEdt)} , 2+nSpaceT, 258+nSpaceL,120, 035)

		oPanelT := TPanel():Create(oPanelS,00,00,"",,,,,, 2, 50)
		oPanelT:Align := CONTROL_ALIGN_TOP
		oTGetObs    := TMultiGet():New( 0,nSpaceL,bSETGET(cObsEdt), oPanelT, 120, 035,,.F.,,,,.T.,,,,,,.T.,,,,,.T.,/*STR0029,1,,*/)
		oTGetObs:Align:= CONTROL_ALIGN_ALLCLIENT
		
		oPnlAct := TPanel():Create(oLayer:GetWinPanel('Col01','C1_Win02'),00,00,"",,,,,RGB(236,240,244), 10, 10)
		oPnlAct:Align := CONTROL_ALIGN_TOP
		
		oTButtonPesq	:= THButton():New(1,1,STR0041,oPnlAct,{||PRAA866_55_Pesquisar(aSystemsParam[nSystemSelect][__CODSYS__],cParentAtu)},30,10,,)
		oTButtonPesq:Align := CONTROL_ALIGN_LEFT
		oTButtonPesq:SetColor(RGB(006,067,113),)
		
		oTButtonBack	:= THButton():New(1,1,STR0012,oPnlAct,{||PRAA866_16_VoltaTela()},30,10,,)
		oTButtonBack:Align := CONTROL_ALIGN_LEFT
		oTButtonBack:SetColor(RGB(006,067,113),)
		
		oTButtonClose	:= THButton():New(1,1,STR0013,oPnlAct,{||PRAA866_29_FecharTela()},20,10,,)
		oTButtonClose:Align := CONTROL_ALIGN_RIGHT
		oTButtonClose:SetColor(RGB(006,067,113),)
		
//		oTButtonBack     := TButton():Create( oTFolder:aDialogs[2], 1+nSpaceT,285+nSpaceL,STR0012 ,{||PRAA866_16_VoltaTela()} ,65,11,,,,.T.,,,,,,)
//		oTButtonPesq     := TButton():Create( oTFolder:aDialogs[2],15+nSpaceT,285+nSpaceL,STR0041 ,{||PRAA866_55_Pesquisar(aSystemsParam[nSystemSelect][__CODSYS__],cParentAtu)},65,11,,,,.T.,,,,,,)
////		oTButtonPesqNiv := TButton():Create( oTFolder:aDialogs[2],30+nSpaceT,285+nSpaceL,STR0042 ,{||PRAA866_56_PesquisarNivel(aSystemsParam[nSystemSelect][__CODSYS__],cParentAtu)},65,11,,,,.T.,,,,,,)
//		//oTButtonDelPesq := TButton():Create( oTFolder:aDialogs[2],60+nSpaceT,285+nSpaceL,'Limpa pesquisa' ,{||PRAA866_54_LimpaPesquisa()},65,11,,,,.T.,,,,,,)
//		oTButtonClose    := TButton():Create( oTFolder:aDialogs[2],30+nSpaceT,285+nSpaceL,STR0013 ,{||PRAA866_29_FecharTela()},65,11,,,,.T.,,,,,,)
	Endif

// 	nTamCntLarg := oTPanelC1:nWidth
// 	nTamCntAltu := oTPanelC1:nHeight

	//oScroll := TScrollArea():New(oTPanelC1,01,01,1000,1000,.T.,.T.,.T.)

	//oScroll:Align := CONTROL_ALIGN_ALLCLIENT
	//oScroll:SetFrame( oTPanelVirtualizacao )

	//PRAA866_04_CriaCnt(oTPanelVirtualizacao, nTamCntLarg, nTamCntAltu)

	PRAA866_03_BuscaShapes()

	ACTIVATE DIALOG oDlg CENTER
Return

Static Function PRAA866_02_CriaFWBrowse()

	//oBrowseT := FWMarkBrowse():New(oTPanelC2)

	oBrowseT := FWBrowse():New(oLayer:GetColPanel('Col02'))
	oBrowseT:SetDataTable()
	oBrowseT:SetAlias(cAlias)
	oBrowseT:SetDescription('Visualização detalhe item')
	oBrowseT:DisableConfig()
	oBrowseT:DisableLocate()
	oBrowseT:DisableReport()
	//oBrowseT:SetFixedBrowse(.T.)

	oBrowseT:AddLegend( "DBU_VISUAL=='1'", "BLUE", "Visível" )
	oBrowseT:AddLegend( "DBU_VISUAL=='0'", "RED" , "Oculto" )

	oBrowseT:SetDoubleClick({|| PRAA866_10_BrowseDoubleClick() })
	oBrowseT:SetChange({|| PRAA866_06_BrowseChangeLine() })

/*
	oColumns := FWBrwColumn():New()
	oColumns:SetData( &("{|| DBU_VISUAL}") )
	oColumns:SetTitle(STR0024)
	oColumns:SetSize(2)
	oBrowseT:SetColumns({oColumns})
*/
	oColumns := FWBrwColumn():New()
	oColumns:SetData( &("{|| DBU_DESC}") )
	oColumns:SetTitle(STR0015)
	oColumns:SetSize(10)
	oBrowseT:SetColumns({oColumns})

	oColumns := FWBrwColumn():New()
	oColumns:SetData( &("{|| DBU_OBS}") )
	oColumns:SetTitle('Obs')
	oColumns:SetSize(15)
	oBrowseT:SetColumns({oColumns})

	oColumns := FWBrwColumn():New()
	oColumns:SetData( &("{|| DBU_IDLEG}") )
	oColumns:SetTitle('Obs')
	oColumns:SetSize(15)
	oBrowseT:SetColumns({oColumns})

	oBrowseT:Activate()

	//oBrowseT:Activate(oTPanelC2)

Return

Static Function PRAA866_03_BuscaShapes(lWS)
	Local cCod
	Local cDesc
	Local nPosX
	Local nPosY
	Local nHeight
	Local nWidth
	Local cColor
	Local cBorder
	Local nVisivel
	Local nImg
	Local cParent
	Local nX
	Local cHier
	Local cRep := ""
	Default lWS := .T.
	
	If nConfigVirtualizacao == 1
		cHier := STR0031 + ' ' + STR0001
	Else
		cHier := STR0030 + ' ' + STR0001
	EndIf
	
	cBorder := cMV_CBN
	lUltimoNivel := .F.

	If ((nConfigVirtualizacao == 1) .and. (lWS))
		BeginTran()
		PRAA866_42_BuscaDadosWS()
	Endif

    dbSelectArea(cAlias)
	(cAlias)->(DbSetOrder(1))	
	PRAA866_04_CriaCnt(oTPanelVirtualizacao, nTamCntLarg, nTamCntAltu)		
	PRAA866_32_SetFilterDB(cParentAtu)
	(cAlias)->(DbGoTop())

	nReg := 0

	While (cAlias)->(!EOF())

		cCod     := (cAlias)->(Fieldget(__COD__))
		nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
		cParent  := (cAlias)->(Fieldget(__PARENT__))

		nReg++

		If nVisivel == 1 .And. cParent == cParentAtu

			cDesc   := (cAlias)->(Fieldget(__OBS__)) //JOAO
			nPosX   := (cAlias)->(Fieldget(__POSX__))
			nPosY   := (cAlias)->(Fieldget(__POSY__))
			nHeight := (cAlias)->(Fieldget(__HEIGHT__))
			nWidth  := (cAlias)->(Fieldget(__WIDTH__))
			nImg    := Val((cAlias)->(Fieldget(__IMG__)))
			
   		    Conout('nImg: ' + cValToChar(nImg))			  
			If nImg == 0
				cColor := (cAlias)->(Fieldget(__COR__))
				PRAA866_14_AddShape(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cColor,cBorder,cDesc)
			Else
				cImage := (cAlias)->(Fieldget(__IMGD__))
				PRAA866_38_AddShapeImg(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cImage,cDesc)
			Endif

		Endif

		(cAlias)->(DbSkip())

	Enddo

	(cAlias)->(DbGoTop())

	If nReg == 0 .And. nConfigVirtualizacao == 0 .And. lClickPesq
		lUltimoNivel := .T.
	EndIf

	nShapeAnt := Val((cAlias)->(Fieldget(__COD__)))
	nShapeAtu := Val((cAlias)->(Fieldget(__COD__)))
	
	If nHierarq > Len(aHierarq)
		If nHierarq <= 1
			aAdd(aHierarq,AllTrim(cItemEdit))
		Else
			cRep := ""
			For nX := 2 to nHierarq-1
				cRep += aHierarq[nX]
			Next nX
			aAdd(aHierarq,StrTran(If(nConfigVirtualizacao == 1,cIDEdit,cObsEdt),cRep,""))
		EndIf
	Else
		aSize(aHierarq,nHierarq)
	EndIf
	
	If !Empty(SubStr((cAlias)->(Fieldget(__IDLEG__)),1,5))
		
		aSize(aFiltroHier,0)
		If nHierarq > 0
	
			If nHierarq >= 1
				aAdd(aFiltroHier,{"ARM_ID","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),1,5) + "'"})
			EndIf
	
			If nHierarq >= 2
				If SubStr((cAlias)->(Fieldget(__IDLEG__)),6,5) != Replicate("0",5)
					aAdd(aFiltroHier,{"CEL_QUADRA","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),6,5) + "'"})
				Else
					aAdd(aFiltroHier,{"CEL_BLOCO","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),16,5) + "'"})
				EndIf
			EndIf
	
			If nHierarq >= 3
				If SubStr((cAlias)->(Fieldget(__IDLEG__)),11,5) != Replicate("0",5)
					aAdd(aFiltroHier,{"CEL_RUA","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),11,5) + "'"})
				Else
					aAdd(aFiltroHier,{"CEL_NIVEL","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),21,5) + "'"})
					aAdd(aFiltroHier,{"CEL_POSICAO","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),26,5) + "'"})	
				EndIf
			EndIf
	
			If nHierarq >= 4
				aAdd(aFiltroHier,{"CEL_PRATELEIRA","'" + SubStr((cAlias)->(Fieldget(__IDLEG__)),31,5) + "'"})
			EndIf
			
		EndIf
	EndIf	
	For nX := 1 To Len(aHierarq)
		cHier += " -> " + AllTrim(aHierarq[nX])
	Next nX
	oLayer:SetWinTitle('Col01','C1_Win02',cHier)
		
	PRAA866_26_Mark()
	If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf

	If lUltimoNivel
		PRAA866_50_CarregaImagensUltimoNivel(cParentAtu)
	Else
		If lClickPesq
			PRAA866FNVL(AllTrim(cParentAtu))
		EndIf
	EndIf

Return

Static Function PRAA866_04_CriaCnt(oTPanel, nWidth, nHeight)
	Local cFundo := ''
	
	PRAA866_32_SetFilterDB(cParentAtu)
	(cAlias)->(DbGoTop())
		
	While (cAlias)->(!EOF())
	   if !SEmpty((cAlias)->(Fieldget(__FUNDO__))) 
	      cFundo := (cAlias)->(Fieldget(__FUNDO__))
	   endif 
	   (cAlias)->(DbSkip())  
	enddo
		
	if SEmpty( (cAlias)->(cFundo) )
		oTPanel:AddShape(	"id=0;type=1;left=0;top=0;width="+cValToChar(nWidth)+";height="+cValToChar(nHeight)+";gradient=1,0,0,0,0,0.0,#FFFFFF;pen-width=0;pen-color=#FFFFFF;can-move=0;can-mark=0;is-container=1;")
	else
	
		If (GetRemoteType() == 5)
			ConOut("SmartClient HTML")
		else
			ConOut("SmartClient Desktop")
			cFundo := AllTrim(cMV_DTMP) + AllTrim(cFundo)
		EndIf	    
	
		ConOut("CriaCnt: id=0;type=8;left=0;top=0;width="+cValToChar(nWidth)+";height="+cValToChar(nHeight)+";image-file=" + AllTrim( cFundo ) + ";pen-width=0;pen-color=#FFFFFF;can-move=0;can-mark=0;is-container=1;")
		oTPanel:addShape("id=0;type=8;left=0;top=0;width="+cValToChar(nWidth)+";height="+cValToChar(nHeight)+";image-file=" + AllTrim( cFundo ) + ";pen-width=0;pen-color=#FFFFFF;can-move=0;can-mark=0;is-container=1;")
		
	endif
	
Return

Static Function PRAA866_05_DeleteAllShapes(cParent)
	Local cCod

	DBSelectArea(cAlias)
	(cAlias)->(DbSetOrder(1))
	PRAA866_32_SetFilterDB(cParent)
	(cAlias)->(DbGoTop())
	Conout('PRAA866_05_DeleteAllShapes')
	oTPanelVirtualizacao:DeleteItem(0)
	While (cAlias)->(!EOF())
		nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
		cCod := (cAlias)->(Fieldget(__COD__))
		If nVisivel == 1	.and. Alltrim(cCod) <> ''

			Conout('cCod: ' + cCod)

			oTPanelVirtualizacao:DeleteItem(Val(cCod))
		Endif
		(cAlias)->(DbSkip())
	Enddo
Return

Static Function PRAA866_06_BrowseChangeLine()

	nShapeAnt  := nShapeAtu
	nShapeAtu  := Val( (cAlias)->(Fieldget(__COD__)) )

	PRAA866_26_Mark()

Return

Static Function PRAA866_07_DistribuirItens()
	Local cCod
	Local nWidth
	Local nHeight
	Local nI

	If 	nReg == 0
		Return
	Endif

	If MsgYesNo(STR0026, STR0025) == .F.
		Return
	Endif
	
	nI := 0

	nHeight := Val(cHeightEdt)
	nWidth  := Val(cWidthEdt)

	if (nHeight <= 10)
		nHeight := 15
	endif
	if (nWidth <= 10)
		nWidth := 15
	endif

	nQtdItensCol := NoRound( (nTamCntLarg - 20) / (nWidth +  10) ,0)
	nQtdItensLin := NoRound( (nTamCntAltu - 20) / (nHeight + 10) ,0)

	nPosColInicial := ( nTamCntLarg - ( nQtdItensCol * ( nWidth  + 10 ) ) ) / 2
	nPosLinInicial := ( nTamCntAltu - ( nQtdItensLin * ( nHeight + 10 ) ) ) / 2

	nPosColInicial := 10
	nPosColInicial := 10

	nPosColAtual := nPosColInicial
	nPosLinAtual := nPosColInicial

	PRAA866_05_DeleteAllShapes(cParentAtu)

    dbSelectArea(cAlias)
	(cAlias)->(DbSetOrder(1))	
	PRAA866_04_CriaCnt(oTPanelVirtualizacao, nTamCntLarg, nTamCntAltu)		
	PRAA866_32_SetFilterDB(cParentAtu)
	(cAlias)->(DbGoTop())
	
	While (cAlias)->(!EOF())

		nI++

		cCod    := (cAlias)->(Fieldget(__COD__))
		cDesc   := (cAlias)->(Fieldget(__OBS__)) //JOAO

		PRAA866_33_Posiciona_DBU_COD( cCod )
		RecLock( 'DBU', .F. )
		DBU->( FieldPut( __HEIGHT__,  nHeight ) )
		DBU->( FieldPut( __WIDTH__,  nWidth ) )
		DBU->( FieldPut( __POSX__,  nPosColAtual ) )
		DBU->( FieldPut( __POSY__,  nPosLinAtual ) )
		DBU->( FieldPut( __VISIVEL__,  '1' ) )
		MsUnlock()

		RecLock( cAlias, .F. )
		(cAlias)->( FieldPut( __HEIGHT__, nHeight ) )
		(cAlias)->( FieldPut( __WIDTH__ , nWidth  ) )
		(cAlias)->( FieldPut( __POSX__,  nPosColAtual ) )
		(cAlias)->( FieldPut( __POSY__,  nPosLinAtual ) )
		(cAlias)->( FieldPut( __VISIVEL__,  '1' ) )
		MsUnlock()

		nImg := Val((cAlias)->(Fieldget(__IMG__)))
		Conout('nImg: ' + cValToChar(nImg))			
		If nImg == 0
			cColor   := (cAlias)->(Fieldget(__COR__))
			cBorder  := cMV_CBN
			PRAA866_14_AddShape(oTPanelVirtualizacao,cCod,nPosColAtual,nPosLinAtual,nHeight,nWidth,cColor,cBorder,cDesc)
		Else
			cImage := (cAlias)->(Fieldget(__IMGD__))
			PRAA866_38_AddShapeImg(oTPanelVirtualizacao,cCod,nPosColAtual,nPosLinAtual,nHeight,nWidth,cImage,cDesc)
		Endif

		If nQtdItensCol == nI
			nI := 0
			nPosColAtual := nPosColInicial
			nPosLinAtual := nPosLinAtual + nHeight + 10
		Else
			nPosColAtual := nPosColAtual + nWidth + 10
		Endif

		(cAlias)->(DbSkip())
	EndDo

	nShapeAnt := 0

	PRAA866_26_Mark()
   If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf

	lAlterou := .T.

Return

Static Function PRAA866_08_removeItButton()

	PRAA866_09_removeItem()

Return

Static Function PRAA866_52_removeAllButton()
	Local cCod
	Local nI

	If 	nReg == 0
		Return
	Endif

	PRAA866_05_DeleteAllShapes(cParentAtu)

	nI := 0

	PRAA866_32_SetFilterDB(cParentAtu)
	(cAlias)->(DbGoTop())

	While (cAlias)->(!EOF())
		cCod    := (cAlias)->(Fieldget(__COD__))

		PRAA866_33_Posiciona_DBU_COD( cCod )
		RecLock( 'DBU', .F. )
		DBU->( FieldPut( __VISIVEL__,  '0' ) )
		MsUnlock()

		RecLock( cAlias, .F. )
		(cAlias)->( FieldPut( __VISIVEL__,  '0' ) )
		MsUnlock()

		(cAlias)->(DbSkip())
	EndDo

	(cAlias)->(DbGoTop())
    If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf

    dbSelectArea(cAlias)
	(cAlias)->(DbSetOrder(1))	
	PRAA866_04_CriaCnt(oTPanelVirtualizacao, nTamCntLarg, nTamCntAltu)		
	PRAA866_32_SetFilterDB(cParentAtu)
	(cAlias)->(DbGoTop())
	
	lAlterou := .T.
Return

Static Function PRAA866_09_removeItem()
	Local cCod

	nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
	cDesc    := (cAlias)->(Fieldget(__DESC__))
	If nVisivel == 0
		Alert(AllTrim(cDesc) + STR0016)
		Return
	Endif

	cCod := (cAlias)->(Fieldget(__COD__))
	PRAA866_33_Posiciona_DBU_COD( cCod )

	If AllTrim( (cAlias)->(Fieldget(__TIPO__)) ) == AllTrim( aSystemsParam[nSystemSelect][__CODARE__] )
		RecLock( 'DBU', .F. )
		DBU->( dbdelete() )
		MsUnlock()
		DBU->( dbskip() )

		RecLock( cAlias, .F. )
		(cAlias)->( dbdelete() )
		MsUnlock()
		(cAlias)->( dbskip() )

	Else
		RecLock( 'DBU', .F. )
		DBU->( FieldPut( __VISIVEL__,  '0' ) )
		MsUnlock()

		RecLock( cAlias, .F. )
		(cAlias)->( FieldPut( __VISIVEL__, '0' ) )
		MsUnlock()
	Endif

	oTPanelVirtualizacao:DeleteItem( Val(cCod) )

	nShapeAnt := 0
	nShapeAtu := Val( (cAlias)->(Fieldget(__COD__)) )

	If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf

	PRAA866_26_Mark()


	lAlterou := .T.

Return

Static Function PRAA866_10_BrowseDoubleClick()
	Local nVisivel

	If nConfigVirtualizacao == 1
		nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
		If nVisivel == 1
			PRAA866_09_removeItem()
		Else
			PRAA866_12_adicionaItem()
		Endif
	Endif

	PRAA866_26_Mark()

Return

Static Function PRAA866_11_addItemButton()
	Local nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
	Local cDesc    := (cAlias)->(Fieldget(__DESC__))

	If nVisivel == 1
		Alert(AllTrim(cDesc) + STR0017)
		Return
	Endif

	PRAA866_12_adicionaItem()
	PRAA866_26_Mark()

Return

Static Function PRAA866_12_adicionaItem()

	nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
	cDesc    := (cAlias)->(Fieldget(__OBS__)) //JOAO

	If nVisivel == 1
		Alert(AllTrim(cDesc) + STR0017)
		Return
	Endif

	cCod     := (cAlias)->(Fieldget(__COD__))
	nPosX    := 10
	nPosY    := 10
	nHeight  := 50
	nWidth   := 50

	PRAA866_33_Posiciona_DBU_COD( cCod )
	RecLock( 'DBU', .F. )
	DBU->( FieldPut( __VISIVEL__,  '1' ) )
	DBU->( FieldPut( __HEIGHT__,  nHeight ) )
	DBU->( FieldPut( __WIDTH__,  nWidth ) )
	DBU->( FieldPut( __POSX__,  nPosX ) )
	DBU->( FieldPut( __POSY__,  nPosY ) )
	MsUnlock()

	RecLock( cAlias, .F. )
	(cAlias)->( FieldPut( __VISIVEL__, '1' ) )
	(cAlias)->( FieldPut( __HEIGHT__,  nHeight ) )
	(cAlias)->( FieldPut( __WIDTH__,  nWidth ) )
	(cAlias)->( FieldPut( __POSX__,  nPosX ) )
	(cAlias)->( FieldPut( __POSY__,  nPosY ) )
	MsUnlock()

	nShapeAtu := Val(cCod)
	nImg := Val((cAlias)->(Fieldget(__IMG__)))
	Conout('nImg: ' + cValToChar(nImg))	
	If nImg == 0		
		cColor   := (cAlias)->(Fieldget(__COR__))
		cBorder  := cMV_CBN
		PRAA866_14_AddShape(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cColor,cBorder,cDesc)
	Else
		cImage := (cAlias)->(Fieldget(__IMGH__))
		PRAA866_38_AddShapeImg(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cImage,cDesc)
	Endif
      
    If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf

    lAlterou := .T.

Return

Static Function PRAA866_14_AddShape(oTPanel, cCod, nPosX, nPosY, nHeight, nWidth, cColor, cBorder, cDesc)
	Local nTamDesc
	nTamDesc := Len(AllTrim(cDesc)) * 4.15

	oTPanel:addShape("id="+AllTrim(cCod)+";type=1;left="+cValToChar(nPosX)+";top="+cValToChar(nPosY)+";width="+cValToChar(nWidth)+";height="+cValToChar(nHeight)+";gradient=1,0,0,0,0,0.0,"+AllTrim(cColor)+";tooltip="+AllTrim(cDesc)+";pen-width=1;pen-color="+AllTrim(cBorder)+";can-move="+cValtoChar(nConfigVirtualizacao)+";can-deform=0;can-mark=0")
	//If nConfigVirtualizacao == 1
		oTPanel:addShape("id="+AllTrim(cCod)+";type=7;pen-width=1;font=arial,6,0,0,1;left="+cValToChar(Abs((nPosX + (nWidth/2)) - nTamDesc/2))+";top="+cValToChar(nPosY)+";width="+cValToChar(nTamDesc)+";height=25;text="+AllTrim(cDesc)+";gradient=0,0,0,0,0,0,#FFFFFF;can-move="+cValtoChar(nConfigVirtualizacao)+";can-deform=0;can-mark=0;")
	//endif
	
	conout('------------ AddShape --------------')
	Conout('cCod: ' + cCod)
    Conout('cDesc: ' + cDesc)
    Conout('cBorder: ' + cBorder)
    Conout('cColor: ' + cColor)
    conout('------------------------------------')
    	
Return

Static Function PRAA866_38_AddShapeImg(oTPanel, cCod, nPosX, nPosY, nHeight, nWidth, cImage, cDesc)
	Local nTamDesc
	nTamDesc := Len(AllTrim(cDesc)) * 4.15

	If AllTrim(cImage) == ''
		cImage := cMV_SIMG
	EndIf

	If (GetRemoteType() == 5)
		ConOut("SmartClient HTML")
	else
		ConOut("SmartClient Desktop")
		cImage := AllTrim(cMV_DTMP) + AllTrim(cImage)
	EndIf

	oTPanel:addShape("id="+AllTrim(cCod)+";type=8;left="+cValToChar(nPosX)+";top="+cValToChar(nPosY)+";width="+cValToChar(nWidth)+";height="+cValToChar(nHeight)+";image-file=" + AllTrim(cImage) + ";tooltip=" + AllTrim(cDesc) + ";can-move="+cValtoChar(nConfigVirtualizacao)+";can-deform=0;can-mark=0;" )
	oTPanel:addShape("id="+AllTrim(cCod)+";type=7;pen-width=1;font=arial,6,0,0,1;left="+cValToChar(Abs((nPosX + (nWidth/2)) - nTamDesc/2))+";top="+cValToChar(nPosY)+";width="+cValToChar(nTamDesc)+";height=25;text="+AllTrim(cDesc)+";gradient=0,0,0,0,0,0,#FFFFFF;can-move="+cValtoChar(nConfigVirtualizacao)+";can-deform=0;can-mark=0;")
	
	conout('------------ AddShapeImg --------------')	
	Conout('cCod: ' + cCod)
	Conout('cDesc: ' + cDesc)
    Conout('cImage: ' + cImage)
    conout('---------------------------------------')
	
Return

Static Function PRAA866_15_AddAreaComum()
	Local cQuery
	Local cAliasTemp := GetNextAlias()

	cQuery := " select max(convert(int,dbu_cod))+1 "
	cQuery += "   from " + RetSQLName('DBU')
	cQuery += "  where dbu_filial = '" + xFilial('DBU') + "' "
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)

	dbSelectArea(cAliasTemp)
	(cAliasTemp)->(DbGoTop())

	cCod     := cValtoChar((cAliasTemp)->(Fieldget(1)))
 	cDesc    := aSystemsParam[nSystemSelect][__DESARE__]
 	nPosX    := 10
 	nPosY    := 10
 	nHeight  := 50
	nWidth   := 50

	RecLock( 'DBU', .T. )
	DBU->( FieldPut(__FILIAL__ , xFilial('DBU') ))
	DBU->( FieldPut(__COD__    , cCod ))
	DBU->( FieldPut(__DESC__   , cDesc ))
	DBU->( FieldPut(__IDLEG__  , '' ))
	DBU->( FieldPut(__PARENT__ , cParentAtu ))
	DBU->( FieldPut(__SIS__    , aSystemsParam[nSystemSelect][__CODSYS__] ))
	DBU->( FieldPut(__TIPO__   , aSystemsParam[nSystemSelect][__CODARE__] ))
	DBU->( FieldPut(__STATUS__ , '1' ))
	DBU->( FieldPut(__POSX__   , nPosX ))
	DBU->( FieldPut(__POSY__   , nPosY ))
	DBU->( FieldPut(__HEIGHT__ , nHeight ))
	DBU->( FieldPut(__WIDTH__  , nWidth ))
	DBU->( FieldPut(__VISIVEL__, '1' ))
	DBU->( FieldPut(__OBS__    , STR0043 ))
	MsUnlock()

	RecLock( cAlias, .T. )
	(cAlias)->( FieldPut(__FILIAL__ , xFilial('DBU') ))
	(cAlias)->( FieldPut(__COD__    , cCod ))
	(cAlias)->( FieldPut(__DESC__   , cDesc ))
	(cAlias)->( FieldPut(__IDLEG__  , '' ))
	(cAlias)->( FieldPut(__PARENT__ , cParentAtu ))
	(cAlias)->( FieldPut(__SIS__    , aSystemsParam[nSystemSelect][__CODSYS__] ))
	(cAlias)->( FieldPut(__TIPO__   , aSystemsParam[nSystemSelect][__CODARE__] ))
	(cAlias)->( FieldPut(__STATUS__ , '1' ))
	(cAlias)->( FieldPut(__POSX__   , nPosX ))
	(cAlias)->( FieldPut(__POSY__   , nPosY ))
	(cAlias)->( FieldPut(__HEIGHT__ , nHeight ))
	(cAlias)->( FieldPut(__WIDTH__  , nWidth ))
	(cAlias)->( FieldPut(__VISIVEL__, '1' ))
	(cAlias)->( FieldPut(__OBS__    , STR0043 ))
	(cAlias)->( FieldPut(__COR__    , aSystemsParam[nSystemSelect][__CORARE__] ))
	(cAlias)->( FieldPut(__IMG__    , aSystemsParam[nSystemSelect][__DBSIMG__] ))
	(cAlias)->( FieldPut(__IMGH__    , aSystemsParam[nSystemSelect][__DBSIMGH__] ))
	(cAlias)->( FieldPut(__IMGD__    , aSystemsParam[nSystemSelect][__DBSIMGD__] ))
	MsUnlock()

	nImg := Val((cAlias)->(Fieldget(__IMG__)))
	Conout('nImg: ' + cValToChar(nImg))				
	If nImg == 0
		cColor   := aSystemsParam[nSystemSelect][__CORARE__]
		cBorder  := cMV_CBN
		PRAA866_14_AddShape(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cColor,cBorder,cDesc)
	Else
		cImgD := aSystemsParam[nSystemSelect][__DBSIMGH__]
		PRAA866_38_AddShapeImg(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cImgD,cDesc)
	Endif

	nShapeAtu := Val(cCod)

   If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf
	PRAA866_26_Mark()

Return

Static Function PRAA866_16_VoltaTela()
	Local cParentAux := cParentAtu
	
	If cParentAnt <> cParentIni .Or. cParentAtu <> cParentIni
		If PRAA866_31_FindDb_Parent(cParentAnt)

			If cParentAnt <> cParentIni
				If PRAA866_45_FindDb_IdLeg(cParentAnt)
					cParentAtu := cParentAnt
					cParentAnt := (cAlias)->(Fieldget(__PARENT__))
				Endif
			Else
				cParentAtu := cParentIni
				cParentAnt := cParentIni
			Endif

			PRAA866_32_SetFilterDB(cParentAtu)
			(cAlias)->( DBGoTop() )

			nShapeAtu  := Val((cAlias)->(Fieldget(__COD__)))
			nShapeAnt  := Val((cAlias)->(Fieldget(__COD__)))

		Endif

		PRAA866_28_SalveItens()

		If lUltimoNivel
			PRAA866_51_ApagaImagensUltimoNivel()
		Else
			PRAA866_05_DeleteAllShapes(cParentAux)
		EndIf
		nHierarq--
		PRAA866_03_BuscaShapes(.F.)
		
	EndIf
	
Return

Static Function PRAA866_17_DblClickShape(x,y,oTPanel)
	PRAA866_18_AvancaTela()
Return

Static Function PRAA866_18_AvancaTela()

	Conout('PRAA866_18_AvancaTela')

	If nShapeAtu == 0
		Return
	Endif

	PRAA866_28_SalveItens()

	cParentAnt := cParentAtu
	cParentAtu := (cAlias)->(Fieldget(__IDLEG__))
	nShapeAnt  := nShapeAtu
	nShapeAtu  := Val((cAlias)->(Fieldget(__COD__)))

	PRAA866_05_DeleteAllShapes(cParentAnt)
	nHierarq++
	PRAA866_03_BuscaShapes()
	

Return

Static Function PRAA866_19_AtualizaTamanho()
	Local cCod
 	Local nPosX
 	Local nPosY
 	Local nHeight
 	Local nWidth
	Local cColor
 	Local cBorder
	Local cImage

	cCod     := (cAlias)->(Fieldget(__COD__))
 	cDesc    := (cAlias)->(Fieldget(__OBS__)) //JOAO
 	nPosX    := (cAlias)->(Fieldget(__POSX__))
 	nPosY    := (cAlias)->(Fieldget(__POSY__))
 	nHeight  := Val(cHeightEdt)
	nWidth   := Val(cWidthEdt)

	oTPanelVirtualizacao:DeleteItem(Val(cCod))

	nImg := Val((cAlias)->(Fieldget(__IMG__)))
	Conout('nImg: ' + cValToChar(nImg))			
	If nImg == 0
		cColor   := (cAlias)->(Fieldget(__COR__))
		cBorder  := cMV_CBN
		PRAA866_14_AddShape(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cColor,cBorder,cDesc)
	Else
		cImage := (cAlias)->(Fieldget(__IMGH__))
		PRAA866_38_AddShapeImg(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cImage,cDesc)
	Endif

	PRAA866_33_Posiciona_DBU_COD( cCod )
	RecLock( 'DBU', .F. )
	DBU->( FieldPut( __HEIGHT__,  nHeight ) )
	DBU->( FieldPut( __WIDTH__,  nWidth ) )
	MsUnlock()

	RecLock( cAlias, .F. )
	(cAlias)->( FieldPut( __HEIGHT__, nHeight ) )
	(cAlias)->( FieldPut( __WIDTH__ , nWidth  ) )
	MsUnlock()

	PRAA866_26_Mark()

	lAlterou := .T.

Return

Static Function PRAA866_20_AlteraBorda(nShape, cBorder, cColor, cImage)
	Local cCod
 	Local nPosX
 	Local nPosY
 	Local nHeight
 	Local nWidth
 	Local nImg

	cCod     := (cAlias)->(Fieldget(__COD__))
 	cDesc    := (cAlias)->(Fieldget(__OBS__)) //JOAO
 	nPosX    := (cAlias)->(Fieldget(__POSX__))
 	nPosY    := (cAlias)->(Fieldget(__POSY__))
 	nHeight  := (cAlias)->(Fieldget(__HEIGHT__))
	nWidth   := (cAlias)->(Fieldget(__WIDTH__))
	nImg     := Val((cAlias)->(Fieldget(__IMG__)))

	oTPanelVirtualizacao:DeleteItem(Val(cCod))

	Conout('nImg: ' + cValToChar(nImg))			
	If nImg == 0
		PRAA866_14_AddShape(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cColor,cBorder,cDesc)
	Else
		PRAA866_38_AddShapeImg(oTPanelVirtualizacao,cCod,nPosX,nPosY,nHeight,nWidth,cImage,cDesc)
	Endif

Return

Static Function PRAA866_25_ClickShape(x,y,oTPanel)
	Local nPosX
	Local nPosY
	Local nShape := oTPanel:ShapeAtu

	PRAA866_32_SetFilterDB(cParentAtu)
	If !PRAA866_30_FindDb_Cod(nShape)
		Conout('Shape não encontrado: ' + cValtoChar(nShape) )
		Return
	Endif

	nShapeAtu  := nShape
	Conout(TIME() + ' - Click! nShapeAtu: ' + cvaltochar(nShapeAtu))

	//If lClick

		lClick := .F.

		If nConfigVirtualizacao == 1
			nPosX := oTPanel:LeftAtu - ( oTPanel:LeftOld - (cAlias)->(Fieldget(__POSX__)))
			nPosY := oTPanel:TopAtu  - ( oTPanel:TopOld  - (cAlias)->(Fieldget(__POSY__)))

			If nPosX <> (cAlias)->(Fieldget(__POSX__))
				lAlterou := .T.
			Endif

			If nPosY <> (cAlias)->(Fieldget(__POSY__))
				lAlterou := .T.
			Endif

			RecLock( cAlias, .F. )
			(cAlias)->( FieldPut( __POSX__,  nPosX ) )
			(cAlias)->( FieldPut( __POSY__,  nPosY ) )
			MsUnlock()

			PRAA866_33_Posiciona_DBU_COD( cValtoChar(nShapeAtu) )
			RecLock( 'DBU', .F. )
			DBU->( FieldPut( __POSX__,  nPosX ) )
			DBU->( FieldPut( __POSY__,  nPosY ) )
			MsUnlock()

			oTPanel:setPosition(nShapeAtu, nPosX, nPosY)
		Endif
	//Else

	//	lClick := .T.

	//	Conout("-----------------------------")
	//	Conout("Você clicou no shape: " + cValToChar(nShapeAtu))
	//	Conout("-----------------------------")

	//Endif

	If nConfigVirtualizacao == 1
		oBrowseT:Refresh()
	EndIf
	PRAA866_26_Mark()

Return

Static Function PRAA866_47_UnselectShape(nShape)
	Local cCor
	Local cImage
	Local nVisivel

	If nShape > 0
		If PRAA866_30_FindDb_Cod(nShape)
			nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
			cCor := (cAlias)->(Fieldget(__COR__))
			If nVisivel == 1	.And. nConfigVirtualizacao == 1
				cImage := (cAlias)->(Fieldget(__IMGD__))
				PRAA866_20_AlteraBorda(nShape, cMV_CBN, cCor, cImage  )
			Endif
		Endif
	Endif
Return

Static Function PRAA866_46_SelectShape(nShape)
	Local cImage
	Local nVisivel

	If nShape > 0
		If PRAA866_30_FindDb_Cod(nShape)
			Conout(TIME() + ' - SelectShape! Parent: ' + (cAlias)->(Fieldget(__PARENT__)))
			nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
			If nVisivel == 1	.And. nConfigVirtualizacao == 1
				cImage := (cAlias)->(Fieldget(__IMGH__))
				PRAA866_20_AlteraBorda(nShape, cMV_CBS, cMV_CS, cImage  )
			Endif
		Endif
	Endif
Return

Static Function PRAA866_26_Mark()

	PRAA866_47_UnselectShape(nShapeAnt)
	PRAA866_46_SelectShape(nShapeAtu)
	PRAA866_27_atualizaEdit(nShapeAtu)

	nShapeAnt := nShapeAtu

Return

Static Function PRAA866_27_AtualizaEdit()
	Local cStatus := ''
	Local cTipo := ''
	Local cObs := ''

	cItemEdit  := STRTRAN( (cAlias)->(Fieldget(__DESC__)), CHR(10), '')
	oTGetItem:CtrlRefresh()

	If nConfigVirtualizacao == 1

		cObs := STRTRAN((cAlias)->(Fieldget(__OBS__)) , CHR(10), '')
		cObs := Alltrim(cObs)
		cIDEdit  := cObs
		oTGetId:CtrlRefresh()

		cHeightEdt  := Replicate(' ', 3 - Len( cValtoChar((cAlias)->(Fieldget(__HEIGHT__))) ) );
		 + cValtoChar((cAlias)->(Fieldget(__HEIGHT__)))

		cHeightEdt := STRTRAN(cHeightEdt , CHR(10), '')

		cWidthEdt  := Replicate(' ', 3 - Len( cValtoChar((cAlias)->(Fieldget(__WIDTH__))) ) );
		 + cValtoChar((cAlias)->(Fieldget(__WIDTH__)))

		cWidthEdt := STRTRAN(cWidthEdt , CHR(10), '')

		oTGetWidth:CtrlRefresh()
		oTGetHeight:CtrlRefresh()
	else

		cStatus := STRTRAN((cAlias)->(Fieldget(__STATUS__)) , CHR(10), '')
		cStatus := Alltrim(cStatus)
		cStatusEdt := PRAA866_44_BuscaDescStatus(cStatus)

		cTipo := STRTRAN((cAlias)->(Fieldget(__TIPO__)) , CHR(10), '')
		cTipo := Alltrim(cTipo)
		cTipoEdt := PRAA866_43_BuscaDescTipo(cTipo)

		cObs := STRTRAN((cAlias)->(Fieldget(__OBS__)) , CHR(10), '')
		cObs := Alltrim(cObs)
		cObsEdt := cObs

		oTGetStatus:CtrlRefresh()
		oTGetTipo:CtrlRefresh()
//		oTGetObs:CtrlRefresh()
		oTGetObs:Refresh()
		

	Endif

Return

Static Function PRAA866_28_SalveItens()

	If lAlterou
		lAlterou := .F.
		If MsgYesNo(STR0018, STR0019)
			EndTran()
			Return
		Endif
	Endif

	If nConfigVirtualizacao == 1
		DisarmTransaction()
	Endif

Return

Static Function PRAA866_29_FecharTela()

	PRAA866_28_SalveItens()
	oDlg:End()

Return

Static Function PRAA866_30_FindDb_Cod(nValue)

	DbSelectArea(cAlias)
	(cAlias)->( DbGoTop() )
	(cAlias)->( DbSetOrder(1) )

Return (cAlias)->( DbSeek( xFilial(cAlias) + cValToChar(nValue)) )

Static Function PRAA866_45_FindDb_idLeg(cValue)

	DbSelectArea(cAlias)
	(cAlias)->( DbClearFilter() )
	(cAlias)->( DbGoTop() )
	(cAlias)->( DbSetOrder(3) )

Return (cAlias)->( DbSeek( xFilial(cAlias) + cValue) )

Static Function PRAA866_31_FindDb_Parent(cValue)

	DbSelectArea(cAlias)
	(cAlias)->( DbClearFilter() )
	(cAlias)->( DbGoTop() )
	(cAlias)->( DbSetOrder(2) )

Return (cAlias)->( DbSeek( xFilial(cAlias) + cValue) )


Static Function PRAA866_32_SetFilterDB(cValue)
	Local cFiltro

	DBSelectArea(cAlias)
	(cAlias)->( DbClearFilter() )

	cFiltro := " DBU_PARENT = '" + cValue + "'"

	(cAlias)->( DbSetFilter({||&cFiltro},cFiltro) )

Return

Static Function PRAA866_33_Posiciona_DBU_COD(cCod)

	DbSelectArea('DBU')
	('DBU')->( DbGoTop() )
	('DBU')->( DbSetOrder(1) )
	('DBU')->( DbSeek( xFilial('DBU') + cCod) )

Return

Static Function PRAA866_34_BtnSalvar()

	PRAA866_28_SalveItens()
	BeginTran()

Return

Static Function PRAA866_35_SelecionaSistema()
	Local aItens := {}
	Local nCount

	Local cQuery
	Local cAliasTemp := GetNextAlias()

	Local oList
	Local oPanelBottom
	Local oPanelAllClient
	Local oTButtonAbrir
	Local oTButtonSair

	nCount := 0

	cQuery := ""
	cQuery += " select dbt_cod, "
	cQuery += "        dbt_desc, "
	cQuery += " 		 dbt_urlwsv, "
	cQuery += " 	 	 dbt_urlwse, "
	cQuery += " 		 dbt_arcom, "
	cQuery += " 		 dbs_desc, "
	cQuery += " 		 dbs_cor, "
	cQuery += " 		 dbs_img, "
	cQuery += " 		 dbs_imgh, "
	cQuery += " 		 dbs_imgd "
	cQuery += "   from " + RetSQLName("DBS") + " inner join " +  RetSQLName("DBT")
	cQuery += " 		on dbs_cod = dbt_arcom "
	cQuery += " 	   and dbs_sis = dbt_cod "
	cQuery += "  where " + RetSQLName("DBS") + " .D_E_L_E_T_ <> '*' "
	cQuery += "    and " + RetSQLName("DBT") + " .D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)

	dbSelectArea(cAliasTemp)
	(cAliasTemp)->(DbGoTop())

	While (cAliasTemp)->(!EOF())


		// 1 - Cód Sistema
		// 2 - Desc. Sistema
		// 3 - Url WSV
		// 4 - Url WSE
		// 5 - Cód. Área Comum
		// 7 - Desc. Área Comum
		// 8 - Cor Área Comum


		aAdd(aSystemsParam, {;
			(cAliasTemp)->(Fieldget(__CODSYS__)),;
			(cAliasTemp)->(Fieldget(__DESSYS__)),;
			(cAliasTemp)->(Fieldget(__URLWSV__)),;
			(cAliasTemp)->(Fieldget(__URLWSE__)),;
			(cAliasTemp)->(Fieldget(__CODARE__)),;
			(cAliasTemp)->(Fieldget(__DESARE__)),;
			(cAliasTemp)->(Fieldget(__CORARE__)),;
			(cAliasTemp)->(Fieldget(__DBSIMG__)),;
			(cAliasTemp)->(Fieldget(__DBSIMGH__)),;
			(cAliasTemp)->(Fieldget(__DBSIMGD__));
		})

		aAdd(aItens, (cAliasTemp)->(Fieldget(__DESSYS__)))

		nCount++

		(cAliasTemp)->(DbSkip())
	Enddo

	(cAliasTemp)->(DbCloseArea())

	nSystemSelect := nCount

	nList := 1

	If nSystemSelect == 0
		MsgAlert(STR0020)
		Return
	Endif

	If nSystemSelect == 1

		If aSystemsParam[nSystemSelect][__CODARE__] == nil
			MsgAlert(STR0021)
			Return
		Endif

		lAbreTela := .T.
		Return

	Endif

	DEFINE MSDIALOG oDlgSis TITLE STR0022 FROM 0,0 TO 200,200 PIXEL

	oPanelBottom  := TPanel():Create(oDlgSis,01,01,"",,,,,,10,15)
	oPanelBottom:Align := 4 //CONTROL_ALIGN_BOTTOM

	oPanelAllClient  := TPanel():Create(oDlgSis,01,102,"",,,,,,100,100)
	oPanelAllClient:Align := 5 //CONTROL_ALIGN_ALLCLIENT

	oListSis:= TListBox():New(10,10,{|u|If(Pcount()>0,nList:=u,nList)} ,aItens,100,100,,oPanelAllClient,,,,.T.,,)
	oListSis:Align := 5 //CONTROL_ALIGN_ALLCLIENT

	oTButtonAbrir := TButton():Create( oPanelBottom,01,01,STR0023,{||PRAA866_36_AbrirSistema()()},40,10,,,,.T.,,,,,,)
	oTButtonSair  := TButton():Create( oPanelBottom,01,42,STR0013,{||oDlgSis:end()},40,10,,,,.T.,,,,,,)

	ACTIVATE MSDIALOG oDlgSis CENTERED

Return

Static Function PRAA866_36_AbrirSistema()

	nSystemSelect := oListSis:GetPos()

	If aSystemsParam[nSystemSelect][__CODARE__] == nil
		MsgAlert(STR0021)
		Return
	Endif

	lAbreTela := .T.
	oDlgSis:End()

Return

Static Function PRAA866_37_CodSistema()
Return aSystemsParam[nSystemSelect][__CODSYS__]

Static Function PRAA866_42_BuscaDadosWS()
	Local cQuery := ''
	Local nI := 0
	Local nMax := 0
	Local cAliasTemp := GetNextAlias()
	Local aCampos := {}
	Local bVirtSearch := {}
	Local oWSVirt := nil
	Local oXML := nil
	Local cXML := ''
	Local cError := ''
	Local cWarning := ''
	Local cCod := ''

	BEGIN SEQUENCE

		if (len(STransType(aSystemsParam[nSystemSelect][__URLWSV__])) <= 0)
			alert(STR0044)
			return .F.
		endif


		bVirtSearch := { ||	oWSVirt := WSIVirtualizacaoservice():New(), ;
								oWSVirt:cURL := aSystemsParam[nSystemSelect][__URLWSV__],;
								oWSVirt:ccParent := AllTrim(cParentAtu),;
								oWSVirt:getVirtualization() }

		MsgRun( STR0034 , STR0035 , bVirtSearch )

		//************ CRIA TABELA TEMPORARIA ************//
		Aadd(aCampos, {'cod', 'C', 10, 0})
		Aadd(aCampos, {'descricao', 'C', 10, 0})
		Aadd(aCampos, {'obs', 'C', 10, 0})
		Aadd(aCampos, {'status', 'C', 10, 0})
		Aadd(aCampos, {'tipo', 'C', 10, 0})

		// Cria o arquivo físico da tabela temporária com base na estrutura
		cFileTab := CriaTrab(aCampos)

		//Disponibiliza a tabela temporária para uso pelo programa
		cAliasWS := GetNextAlias()
		dbUseArea(.T.,,cFileTab,(cAliasWS),.F.,)

		// Cria o arquivo de indice para a tabela temporaria
		IndRegua(cAliasWS, cFileTab + 'A' , 'cod'       ,,, '')
		IndRegua(cAliasWS, cFileTab + 'B' , 'descricao' ,,, '')
		IndRegua(cAliasWS, cFileTab + 'C' , 'obs'       ,,, '')
		IndRegua(cAliasWS, cFileTab + 'D' , 'status'    ,,, '')
		IndRegua(cAliasWS, cFileTab + 'E' , 'tipo'      ,,, '')

		//Limpa Index
		(cAliasWS)->( dbClearIndex() )
		(cAliasWS)->( dbSetIndex(cFileTab + 'A' + OrdBagExt()) )
		(cAliasWS)->( dbSetIndex(cFileTab + 'B' + OrdBagExt()) )
		(cAliasWS)->( dbSetIndex(cFileTab + 'C' + OrdBagExt()) )
		(cAliasWS)->( dbSetIndex(cFileTab + 'D' + OrdBagExt()) )
		(cAliasWS)->( dbSetIndex(cFileTab + 'E' + OrdBagExt()) )

		if (len(STransType(oWSVirt:cReturn)) <= 0)
			return .F.
		endif

		cXML := EncodeUTF8( oWSVirt:cReturn )
		oXML := XmlParser( cXML , "_" , @cError , @cWarning )

		if At('line', cXML) > 0 .AND. valtype(oXml:_root:_line) == 'A'
			nMax := Len(oXml:_root:_line)
		elseif At('line', cXML) > 0
			nMax := 1
		else
			nMax := 0
		endif

		For nI := 1 to nMax

			if valtype(oXml:_root:_line) == 'A'
				cIdLeg  := oXml:_root:_line[nI]:_cod:Text
				cDesc   := AllTrim(oXml:_root:_line[nI]:_descricao:Text)
				cObs    := AllTrim(oXml:_root:_line[nI]:_obs:Text)
				cStatus := AllTrim(oXml:_root:_line[nI]:_status:Text)
				cTipo   := AllTrim(oXml:_root:_line[nI]:_tipo:Text)
			else
				cIdLeg  := oXml:_root:_line:_cod:Text
				cDesc   := AllTrim(oXml:_root:_line:_descricao:Text)
				cObs    := AllTrim(oXml:_root:_line:_obs:Text)
				cStatus := AllTrim(oXml:_root:_line:_status:Text)
				cTipo   := AllTrim(oXml:_root:_line:_tipo:Text)
			endif

			RecLock( cAliasWS, .T. )
			(cAliasWS)->( FieldPut( 1 , cIdLeg) )
			(cAliasWS)->( FieldPut( 2 , cDesc) )
			(cAliasWS)->( FieldPut( 3 , cObs) )
			(cAliasWS)->( FieldPut( 4 , cStatus) )
			(cAliasWS)->( FieldPut( 5 , cTipo) )
			MsUnlock()

			cQuery := " select dbs_cor, dbs_img, dbs_imgh, dbs_imgd "
			cQuery += "   from " + RetSQLName('DBS')
			cQuery += "  where dbs_filial = '" + xFilial('DBS') + "' "
			cQuery += "    and dbs_cod = '" + AllTrim(cTipo) + "'"
			cQuery += "    and dbs_sis = '" + AllTrim(PRAA866_37_CodSistema()) + "'"
			cQuery += "    and " + RetSQLName("DBS") + ".D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)
			dbSelectArea(cAliasTemp)
			(cAliasTemp)->(DbGoTop())
			cCor  := cValtoChar((cAliasTemp)->(Fieldget(1)))
			cImg  := cValtoChar((cAliasTemp)->(Fieldget(2)))
			cImgh := cValtoChar((cAliasTemp)->(Fieldget(3)))
			cImgd := cValtoChar((cAliasTemp)->(Fieldget(4)))
			(cAliasTemp)->(DbCloseArea())

			DBSelectArea(cAlias)
			PRAA866_32_SetFilterDB(cParentAtu)
			(cAlias)->( DbSetOrder(1) )
			(cAlias)->( DbGoTop() )

			if PRAA866_41_FindDb_IdLeg( cIdLeg )

				//Atualiza Registro DBU
				if PRAA866_40_Posiciona_DBU_IDLEG(cIdLeg)
					RecLock( 'DBU', .F. )
					DBU->( FieldPut( __DESC__  , cDesc ) )
					DBU->( FieldPut( __OBS__   , cObs ) )
					DBU->( FieldPut( __STATUS__, cStatus ) )
					DBU->( FieldPut( __TIPO__  , cTipo ) )
					MsUnlock()
				endif

				RecLock( cAlias, .F. )
				(cAlias)->( FieldPut( __DESC__  , cDesc ) )
				(cAlias)->( FieldPut( __OBS__   , cObs ) )
				(cAlias)->( FieldPut( __STATUS__, cStatus ) )
				(cAlias)->( FieldPut( __TIPO__  , cTipo ) )
				(cAlias)->( FieldPut( __COR__   , cCor ))
				(cAlias)->( FieldPut( __IMG__   , cImg ))
				(cAlias)->( FieldPut( __IMGH__  , cImgh ))
				(cAlias)->( FieldPut( __IMGD__  , cImgd ))
				MsUnlock()

			else

				//Insere Registo DBU
				cQuery := " select max(convert(int,dbu_cod))+1 "
				cQuery += "   from " + RetSQLName('DBU')
				cQuery += "  where dbu_filial = '" + xFilial('DBU') + "' "
				cQuery := ChangeQuery(cQuery)
				DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)
				dbSelectArea(cAliasTemp)
				(cAliasTemp)->(DbGoTop())
				cCod := cValtoChar((cAliasTemp)->(Fieldget(1)))
				if cCod == '0'
					cCod := '1'
				endif
				(cAliasTemp)->(DbCloseArea())

				RecLock( 'DBU', .T. )
				DBU->( FieldPut(__FILIAL__ , xFilial('DBU') ))
				DBU->( FieldPut(__COD__    , cCod ))
				DBU->( FieldPut(__DESC__   , cDesc ))
				DBU->( FieldPut(__IDLEG__  , cIdLeg ))
				DBU->( FieldPut(__PARENT__ , cParentAtu ))
				DBU->( FieldPut(__SIS__    , PRAA866_37_CodSistema() ))
				DBU->( FieldPut(__TIPO__   , cTipo ))
				DBU->( FieldPut(__STATUS__ , cStatus ))
				DBU->( FieldPut(__POSX__   , 10 ))
				DBU->( FieldPut(__POSY__   , 10 ))
				DBU->( FieldPut(__HEIGHT__ , 50 ))
				DBU->( FieldPut(__WIDTH__  , 50 ))
				DBU->( FieldPut(__VISIVEL__, '0' ))
				DBU->( FieldPut(__OBS__    , cObs ))
				MsUnlock()

				RecLock( cAlias, .T. )
				(cAlias)->( FieldPut(__FILIAL__ , xFilial('DBU') ))
				(cAlias)->( FieldPut(__COD__    , cCod ))
				(cAlias)->( FieldPut(__DESC__   , cDesc ))
				(cAlias)->( FieldPut(__IDLEG__  , cIdLeg ))
				(cAlias)->( FieldPut(__PARENT__ , cParentAtu) )
				(cAlias)->( FieldPut(__SIS__    , PRAA866_37_CodSistema() ))
				(cAlias)->( FieldPut(__TIPO__   , cTipo ))
				(cAlias)->( FieldPut(__STATUS__ , cStatus ))
				(cAlias)->( FieldPut(__POSX__   , 10 ))
				(cAlias)->( FieldPut(__POSY__   , 10 ))
				(cAlias)->( FieldPut(__HEIGHT__ , 50 ))
				(cAlias)->( FieldPut(__WIDTH__  , 50 ))
				(cAlias)->( FieldPut(__VISIVEL__, '0' ))
				(cAlias)->( FieldPut(__OBS__    , cObs ))
				(cAlias)->( FieldPut(__COR__    , cCor ))
				(cAlias)->( FieldPut(__IMG__    , cImg ))
				(cAlias)->( FieldPut(__IMGH__   , cImgh ))
				(cAlias)->( FieldPut(__IMGD__   , cImgd ))
				MsUnlock()

	     		cCod := cValtoChar(Val(cCod) + 1)

			endif

		Next

		DBSelectArea(cAlias)
		(cAlias)->( DbSetOrder(1) )
		PRAA866_32_SetFilterDB(cParentAtu)
		(cAlias)->( DbGoTop() )

		While (cAlias)->(!EOF())

			If AllTrim(aSystemsParam[nSystemSelect][__CODARE__]) <> AllTrim((cAlias)->(Fieldget(__TIPO__)))

				cIdLeg := (cAlias)->(Fieldget(__IDLEG__))

				If PRAA866_39_FindWS_IdLeg( cIdLeg ) == .F.
					If PRAA866_40_Posiciona_DBU_IDLEG(cIdLeg)
						RecLock( 'DBU', .F. )
						DBU->( dbdelete() )
						MsUnlock()
						DBU->( Dbskip() )
					Endif

					RecLock( cAlias, .F. )
					(cAlias)->( dbdelete() )
					MsUnlock()
					(cAlias)->( DbSkip() )
				Endif

			Endif

			(cAlias)->(DbSkip())

		Enddo

		(cAliasWS)->(DbCloseArea())

		lAlterou := .T.

	END SEQUENCE

Return

Static Function PRAA866_39_FindWS_IdLeg(cValue)

	DbSelectArea(cAliasWS)
	(cAliasWS)->( DbGoTop() )
	(cAliasWS)->( DbSetOrder(1) )

Return (cAliasWS)->( DbSeek( cValue ) )

Static Function PRAA866_40_Posiciona_DBU_IDLEG(cIdLeg)

	DbSelectArea('DBU')
	('DBU')->( DbGoTop() )
	('DBU')->( DbSetOrder(6) )

Return ('DBU')->( DbSeek( xFilial('DBU') + cIdLeg) )

Static Function PRAA866_41_FindDb_IdLeg(cValue)

	DbSelectArea(cAlias)
	(cAlias)->( DbGoTop() )
	(cAlias)->( DbSetOrder(3) )

Return (cAlias)->( DbSeek( xFilial(cAlias) + cValue ) )

Static Function PRAA866_43_BuscaDescTipo(cTipo)
	Local cDesc := ''
	Local cQuery := ''
	Local cAliasT := GETNEXTALIAS()

	cQuery := " select dbs_desc "
	cQuery += "   from " + RetSQLName('DBS')
	cQuery += "  where dbs_filial = '" + xFilial('DBS') + "' "
	cQuery += "    and dbs_cod = '" + AllTrim(cTipo) + "' "
	cQuery += "    and dbs_sis = '" + AllTrim(PRAA866_37_CodSistema()) + "' "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasT,.F.,.T.)
	dbSelectArea(cAliasT)

	(cAliasT)->(DbGoTop())

	cDesc := cValtoChar((cAliasT)->(Fieldget(1)))

	(cAliasT)->(dbCloseArea())

Return cDesc

Static Function PRAA866_44_BuscaDescStatus(cStatus)
	Local cDesc := ''
	Local cQuery := ''
	Local cAliasT := GetNextAlias()

	cQuery := " select dbr_desc "
	cQuery += "   from " + RetSQLName('DBR')
	cQuery += "  where dbr_filial = '" + xFilial('DBR') + "' "
	cQuery += "    and dbr_cod = '" + AllTrim(cStatus) + "' "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasT,.F.,.T.)
	dbSelectArea(cAliasT)

	(cAliasT)->(DbGoTop())

	cDesc := cValtoChar((cAliasT)->(Fieldget(1)))

	(cAliasT)->(dbCloseArea())

Return cDesc

Static Function PRAA866_48_SelecionaLotes()
	Local cIdLeg
	Local aArea := (cAlias)->(GetArea())
	Local nVisivel
	Local nShape
	Local cCor
	Local cImage
	Local nX
	Static aRecPaint := {}//Ultimos shapes que foram pintados
	
	For nX := 1 To Len(aRecPaint)//Reseta somente os shapes alterados do parent atual
		If aRecPaint[nX] != NIL .And. aRecPaint[nX] > 0 
			(cAlias)->(DbGoTo(aRecPaint[nX]))
			If (cAlias)->(Fieldget(__PARENT__)) == cParentAtu
				nVisivel := Val((cAlias)->(Fieldget(__VISIVEL__)))
				If nVisivel == 1
					nShape := Val((cAlias)->(Fieldget(__COD__)))
					cCor 	:= (cAlias)->(Fieldget(__COR__))
					cImage	:= (cAlias)->(Fieldget(__IMGD__))
					PRAA866_20_AlteraBorda(nShape, cMV_CBN, cCor, cImage)
				Endif
			EndIf
		EndIf
	Next nX
	
	aSize(aRecPaint,0)
	
	dbSelectArea(cAliasPesq)
	(cAliasPesq)->(DbGoTop())

	While (cAliasPesq)->(!EOF())
		cIdleg := (cAliasPesq)->IDLEG
		aAdd(aRecPaint,PRAA866_49_SelectIdLeg(cIdleg))// Adiciona os shapes que foram pintados
		(cAliasPesq)->(DbSkip())
	Enddo
		
	RestArea(aArea)
	
	(cAliasPesq)->(DbGoTop())
	oBrowsePesq:Refresh()
	lClickPesq := .T.

Return

Static Function PRAA866_49_SelectIdLeg(cIdLeg)
	Local nRecNo
	If PRAA866_41_FindDb_idLeg(cIdLeg)
		nRecNo		:= (cAlias)->(RecNo())
		nVisivel	:= Val((cAlias)->(Fieldget(__VISIVEL__)))
		If nVisivel == 1
			nShape := Val((cAlias)->(Fieldget(__COD__)))
			cImage := (cAlias)->(Fieldget(__IMGH__))
			PRAA866_20_AlteraBorda(nShape, cMV_CBS, cMV_CS, cImage  )
		Endif
	Else
		nRecNo := 0
	Endif
Return nRecNo

Static Function PRAA866_50_CarregaImagensUltimoNivel(cParentAtu)
	Local cCod
	Local cImage
	Local cDesc
	Local nId := 0

	Local nI := 0
	Local nQtdItensCol := 0
	Local nQtdItensLin := 0
	Local nPosColInicial := 0
	Local nPosLinInicial := 0
	Local nPosColAtual := 0
	Local nPosLinAtual := 0
	Local nWidth := 40
	Local nHeight := 40

	nQtdItensCol := NoRound( (nTamCntLarg - 20) / (nWidth +  10) ,0)
	nQtdItensLin := NoRound( (nTamCntAltu - 20) / (nHeight + 10) ,0)

	nPosColInicial := ( nTamCntLarg - ( nQtdItensCol * ( nWidth  + 10 ) ) ) / 2
	nPosLinInicial := ( nTamCntAltu - ( nQtdItensLin * ( nHeight + 10 ) ) ) / 2

	nPosColAtual := nPosColInicial
	nPosLinAtual := nPosColInicial

	PRAA866_53_PesqNivelIDLeg(cParentAtu)

	dbSelectArea(cAliasPesq)
	(cAliasPesq)->(DbGoTop())

	While (cAliasPesq)->(!EOF())

		cImage := (cAliasPesq)->IMAGEM
		If AllTrim(cImage) == ''
			cImage := cMV_SIMG
		EndIf

		nId++
		cCod   := cValtoChar(nId)
		cDesc  := AllTrim((cAliasPesq)->DESCRICAO)

		PRAA866_38_AddShapeImg(oTPanelVirtualizacao, cCod, nPosColAtual, nPosLinAtual, nWidth, nHeight, cImage, cDesc)

		nI++
		If nQtdItensCol == nI
			nI := 0
			nPosColAtual := nPosColInicial
			nPosLinAtual := nPosLinAtual + nHeight + 10
		Else
			nPosColAtual := nPosColAtual + nWidth + 10
		Endif

		(cAliasPesq)->(DbSkip())
	Enddo
	(cAliasPesq)->(DbGoTop())

	If nId == 0
		PRAA866FNVL('')
	EndIf

	nQtdImgUltNvl := nId

Return

Static Function PRAA866_51_ApagaImagensUltimoNivel()
	Local nI

	For nI := 1 to nQtdImgUltNvl
		oTPanelVirtualizacao:DeleteItem( nI )
	Next

Return
/*
Static Function PRAA866_54_LimpaPesquisa()
	if Select(cAliasPesq) > 0
		(cAliasPesq)->(Zap)
		//(cAliasPesq)->(DBCloseArea())
		//oBrowsePesq:refresh()
	endif
return
*/
Static Function PRAA866_55_Pesquisar(cCodSistema, cParent)

	aDadosPesq := PRAC867(cCodSistema, '',aFiltroHier)

	if Len(aDadosPesq) != 0

		PRAA866FNVL(cParent)
		if aDadosPesq != nil .And. Len(aDadosPesq) > 0
			PRAA866_57_MontaGridPesquisa(aDadosPesq)
		endif
	endif

return

Static Function PRAA866_56_PesquisarNivel(cCodSistema, cParent)

	if (AllTrim(cParentAtu) == '0')
		Alert(STR0045)
		return
	endif

	aDadosPesq := PRAC867(cCodSistema, cParent)

	if len(aDadosPesq) != 0
		PRAA866_57_MontaGridPesquisa(aDadosPesq)
		PRAA866_48_SelecionaLotes()
	endif

return

function PRAA866FNVL(cParent)
	Local cFilter  := ""

	DBSelectArea(cAliasPesq)
	(cAliasPesq)->( DbClearFilter() )

	cFilter := " PARENT = '" + Alltrim(cParent) + "'"

	(cAliasPesq)->(DbSetFilter({||&cFilter},cFilter))
	PRAA866_48_SelecionaLotes()

return

Static function PRAA866_53_PesqNivelIDLeg(cIDLeg)
	Local cFilter  := ""

	DBSelectArea(cAliasPesq)
	(cAliasPesq)->( DbClearFilter() )

	cFilter := " IDLEG = '" + Alltrim(cIDLeg) + "'"
	(cAliasPesq)->(DbSetFilter({||&cFilter},cFilter))
	oBrowsePesq:updateBrowse()
	
return

Static Function PRAA866_57_MontaGridPesquisa(aDadosPesq)
	Local nI
	Local aDesc := {}
	Local cCampo := ''
	Local aStruct := {}
	Local nColSize := 0

	if aDadosPesq != nil
		aDesc := aDadosPesq[2]
		aStruct := (cAliasPesq)->(DbStruct())
	endif

	nColSize := Len(oBrowsePesq:aColumns)
	for nI := 1 to nColSize
		oBrowsePesq:DelColumn(nI)
	next

	if aDadosPesq == nil
		oColumnPesq := FWBrwColumn():New()
		oColumnPesq:SetTitle( '' )
		oColumnPesq:SetSize(20)
		oBrowsePesq:SetColumns({oColumnPesq})
	else
		for nI := 2 to Len(aStruct)
			//if   ( (lower(STrim(aStruct[nI][1])) != 'parent') .AND.;
			//       (lower(STrim(aStruct[nI][1])) != 'imagem') .AND.;
			//       (lower(STrim(aStruct[nI][1])) != 'idleg') )

				oColumnPesq := FWBrwColumn():New()
				cCampo := "{|| "+STrim(aStruct[nI][1])+"}"
				oColumnPesq:SetData( &(cCampo) )
				oColumnPesq:SetTitle( aDesc[nI] )

			    if  (lower(STrim(aStruct[nI][1])) == 'obs')
			    	oColumnPesq:SetSize(50)
			    else
					oColumnPesq:SetSize(20)
				endif

				oBrowsePesq:SetColumns({oColumnPesq})
			//endif
		next
	endif

	oBrowsePesq:updateBrowse()

return

Static Function PRAA866_58_CpyImage()

	Local cQuery
	Local cAliasTemp := GetNextAlias()
	
	Local cImage := ""
	Local cImageD := ""
	Local cFundo := ""
		
	cQuery := ""
	cQuery += " select dbs_imgh, "
	cQuery += " 		 dbs_imgd, "
	cQuery += " 		 dbs_fundo "
	cQuery += "   from " + RetSQLName("DBS")
	cQuery += "  where " + RetSQLName("DBS") + " .D_E_L_E_T_ <> '*' "
	cQuery += "    and dbs_img = 1 "
	cQuery += "    and dbs_sis = '" + aSystemsParam[nSystemSelect][__CODSYS__] + "' "
	
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)

	DbSelectArea(cAliasTemp)
	(cAliasTemp)->(DbGoTop())

	While (cAliasTemp)->(!EOF())
		
		cImage  := (cAliasTemp)->(Fieldget(1))
		cImageD := (cAliasTemp)->(Fieldget(2))
		cFundo  := (cAliasTemp)->(Fieldget(3))
		
		If (GetRemoteType() == 5)
		
			ConOut("Copy Image HTML")
			
			If !SEmpty(cImage)
				CpyS2TW(cMV_DIMG + AllTrim(cImage), .F.)
			EndIf			
			
			If !SEmpty(cImageD)
				CpyS2TW(cMV_DIMG + AllTrim(cImageD), .F.)
			EndIf
			
			If !SEmpty(cFundo)
				CpyS2TW(cMV_DIMG + AllTrim(cFundo), .F.)
			EndIf
			
		Else
		
			ConOut("Copy Image Desktop")
			
			If !SEmpty(cImage)
				CpyS2T(cMV_DIMG + AllTrim(cImage), cMV_DTMP, .F.)
			EndIf
			
			If !SEmpty(cImageD)
				CpyS2T(cMV_DIMG + AllTrim(cImageD), cMV_DTMP, .F.)
			EndIf
			
			If !SEmpty(cFundo)
				CpyS2T(cMV_DIMG + AllTrim(cFundo), cMV_DTMP, .F.)
			EndIf
			
		EndIf
		
		(cAliasTemp)->(DbSkip())
		
	EndDo

	(cAliasTemp)->(DbCloseArea())

Return