#INCLUDE "PROTHEUS.CH"
#INCLUDE "ORGA020.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "APDTREEN.CH"
#INCLUDE "HEADERGD.CH"

#DEFINE TREE_PERMISSION {"UNCHECKED_15", "CHECKED_15", "NOCHECKED_15", "CHECKED_MASTER_15", "NOCHECKED_MASTER_15", "CHECKED_CHILD_15", "NOCHECKED_CHILD_15"}
#DEFINE GRID_PERMISSION {"NONE_15", "OK_15", "CANCEL_15"}

//DEFINE TAB_ESTRUT_ORG	1
//DEFINE TAB_ESTRUT_COM	2
//DEFINE TAB_DEPTO		3
//DEFINE TAB_POSTO		4
                         
#DEFINE TAB_ESTRUT_ORG	1
#DEFINE TAB_DEPTO		2

Static lChanged:= .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณ ORGA020  ณ Autor ณ Rogerio Ribeiro       ณ Data ณ 18/10/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Configurador de Permissoes					              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณData      ณ Programador   ณManutencao Efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ29/11/2010ณEmerson Campos ณAjuste para nova interface 11. Projeto      ณฑฑ
ฑฑณ          ณ               ณversใo 11.5                                 ณฑฑ
ฑฑณ24/04/2013ณClaudinei S.   ณAjuste em Org020Tree() e em SaveDataset()   ณฑฑ
ฑฑณ          ณ0000006769/2013ณpara que as visoes de niveis diferentes nao ณฑฑ
ฑฑณ          ณ         TGXJBVณherdem as permissoes dadas ou removidas.    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ORGA020()
	Local nCombo:= 1
	Local aSQBHeader, aRCLHeader
	Local nCount
	Local aGdCoord
	Local aGdCoord1
	
	Private htbRows:= Hashtable():New()
	Private htbVisOrg:= HashTable():New()
/*	Private htbVisCom:= HashTable():New()*/
	Private aAdvSize	:=	MsAdvSize(.T., .F.)
	Private aInfoAdvSize:=	{ aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	Private aObjCoords	:=	{	{0, 25, .T. , .F. },; 								
								{0,  0, .T. , .T. }	}       
	Private aObjSize	:=	MsObjSize( aInfoAdvSize , aObjCoords )
	Private aListaEmpresas	:= fGetSM0(.T.)
	
	aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*95), (((aObjSize[1,4])/100)*95) }	//1,3 Vertical /1,4 Horizontal
	aGdCoord1	:= { (aObjSize[2,1]), (aObjSize[2,2]+5), (((aObjSize[2,3])/100)*95), (((aObjSize[2,4])/100)*95) }	//1,3 Vertical /1,4 Horizontal
		
	ResetStaticVariables()
	OpenTables()

	//
	//frmConfigurador
	//
	Private frmConfigurador:= MSDialog():Create(GetWndDefault())
	frmConfigurador:cName := "frmConfigurador"
	frmConfigurador:cCaption := STR0001 //"Configurador de Permissoes"
	frmConfigurador:nLeft := 0
	frmConfigurador:nTop := aAdvSize[7]
	frmConfigurador:nWidth := aAdvSize[5]
	frmConfigurador:nHeight := aAdvSize[6]
	frmConfigurador:bInit := {|| FormInit() }
	//
	//grpTipo
	//
	Private grpTipo:= TGroup():Create(frmConfigurador)
	grpTipo:nTop := aGdCoord1[1] 
	grpTipo:nLeft := aGdCoord1[2]+10 
	grpTipo:nWidth := (((aObjSize[2,4])/100)*25)
	grpTipo:nHeight := (((aObjSize[2,3])/100)*35)
	grpTipo:cCaption := STR0002 //"Tipo"
	//
	//radTipo
	//
	Private radTipo:= TRadMenu():Create(grpTipo)
	radTipo:cName := "radTipo"
	radTipo:nTop := aGdCoord1[1]+15
	radTipo:nLeft := aGdCoord1[2]+20
	radTipo:nWidth := 100
	radTipo:nHeight := 40
	radTipo:bSetGet := {|u| If(PCount() > 0, radTipo:cVariable:=Str(u), Val(radTipo:cVariable)) }
	radTipo:aItems := {STR0003, STR0004} // "Usuแrio", "Grupo"

	
	radTipo:nOption := 1
	radTipo:bChange := {|| RadioChanged() }
	radTipo:bWhen := {|| RadioWhen() }
	//
	//sayUsrOrGrp
	//
	Private sayUsrOrGrp := TSay():Create(frmConfigurador)
	sayUsrOrGrp:nTop := aGdCoord1[1]+10
	sayUsrOrGrp:nLeft := (((aObjSize[2,4])/100)*30)
	sayUsrOrGrp:nWidth := 50
	sayUsrOrGrp:nHeight := 20
	sayUsrOrGrp:cCaption := STR0003 + ":" //"Usuแrio:"
	//
	//getUsrOrGrp
	//
	Private getUsrOrGrp := TGet():Create(frmConfigurador)
	getUsrOrGrp:nTop := aGdCoord1[1]+5
	getUsrOrGrp:nLeft := (((aObjSize[2,4])/100)*44)
	getUsrOrGrp:nWidth := 158
	getUsrOrGrp:nHeight := 22
	getUsrOrGrp:cF3:= "US2"
	getUsrOrGrp:bValid := {|| ValidUser()}
	getUsrOrGrp:bSetGet := {|value| If(PCount() > 0, getUsrOrGrp:cVariable:=value, getUsrOrGrp:cVariable) }
	getUsrOrGrp:cText := SPACE(6)
	//			
	//sayNameOrDesc
	//
	Private sayNameOrDesc := TSay():Create(frmConfigurador)
	sayNameOrDesc:nTop := aGdCoord1[1]+10
	sayNameOrDesc:nLeft := (((aObjSize[2,4])/100)*93)
	sayNameOrDesc:nWidth := 50
	sayNameOrDesc:nHeight := 20
	sayNameOrDesc:cCaption := STR0005 + ":" //"Nome:"
	//
	//getNameOrDesc
	//
	Private getNameOrDesc := TGet():Create(frmConfigurador)
	getNameOrDesc:nTop := aGdCoord1[1]+5
	getNameOrDesc:nLeft := (((aObjSize[2,4])/100)*104)
	getNameOrDesc:nWidth := 258
	getNameOrDesc:nHeight := 22
	getNameOrDesc:bSetGet := {|value| If(PCount() > 0, getNameOrDesc:cVariable:=value, getNameOrDesc:cVariable) }
	getNameOrDesc:cText := Space(30)
	getNameOrDesc:lReadOnly := .T.	
	//
	//fldPermissoes
	//
	Private fldPermissoes:= TFolder():New(NIL, NIL, NIL, NIL, frmConfigurador)
	fldPermissoes:cName := "fldPermissoes"
	fldPermissoes:nTop := (((aObjSize[2,3])/100)*50)
	fldPermissoes:nLeft := aGdCoord1[2]+10
	fldPermissoes:nHeight:= (frmConfigurador:nHeight - (fldPermissoes:nTop + 30))
	fldPermissoes:nWidth:= (frmConfigurador:nWidth - (fldPermissoes:nLeft + 13))
	fldPermissoes:AddItem(STR0006) //"Estrutura Organizacional"
	//fldPermissoes:AddItem(STR0007) //"Estrutura de Comunica็ใo"
	fldPermissoes:AddItem(STR0008) //"Departamentos"
	//fldPermissoes:AddItem(STR0009) //"Postos"
	fldPermissoes:SetOption(1)
	fldPermissoes:bSetOption := {|nDest| TabChanged(nDest) }
	fldPermissoes:bWhen := {|| FolderWhen() }
	//
	//sayCdVisOrg
	//	
	Private sayCdVisOrg := TSay():Create(fldPermissoes:aDialogs[TAB_ESTRUT_ORG])
	sayCdVisOrg:nTop := (((aObjSize[2,3])/100)*6)
	sayCdVisOrg:nLeft := aGdCoord1[2]+10
	sayCdVisOrg:nWidth := 96
	sayCdVisOrg:nHeight := 26
	sayCdVisOrg:cCaption := STR0010 + ":" //"Visao:"
	//
	//getCdVisOrg
	//
	Private getCdVisOrg := TGet():Create(fldPermissoes:aDialogs[TAB_ESTRUT_ORG])
	getCdVisOrg:nTop := (((aObjSize[2,3])/100)*5)
	getCdVisOrg:nLeft := aGdCoord1[2]+52
	getCdVisOrg:nWidth := 98
	getCdVisOrg:nHeight := 22
	getCdVisOrg:bSetGet := {|value| If(PCount() > 0, getCdVisOrg:cVariable:=value, getCdVisOrg:cVariable) }
	getCdVisOrg:cText := Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
	getCdVisOrg:cF3:= "RDKORG"
	getCdVisOrg:bValid:= {|| ValidOrgVision() }
	getCdVisOrg:lReadOnly := .F.
	//
	//sayDsVisOrg
	//
	Private sayDsVisOrg := TSay():Create(fldPermissoes:aDialogs[TAB_ESTRUT_ORG])
	sayDsVisOrg:nTop := (((aObjSize[2,3])/100)*6)
	sayDsVisOrg:nLeft := aGdCoord1[2]+200
	sayDsVisOrg:nWidth := 52
	sayDsVisOrg:nHeight := 26
	sayDsVisOrg:cCaption := STR0011 + ":" //"Descricao:"
	//
	//getDsVisOrg
	//
	Private getDsVisOrg := TGet():Create(fldPermissoes:aDialogs[TAB_ESTRUT_ORG])
	getDsVisOrg:nTop := (((aObjSize[2,3])/100)*5)
	getDsVisOrg:nLeft := aGdCoord1[2]+270
	getDsVisOrg:nWidth := 258
	getDsVisOrg:nHeight := 22
	getDsVisOrg:bSetGet := {|value| If(PCount() > 0, getDsVisOrg:cVariable:=value, getDsVisOrg:cVariable) }
	getDsVisOrg:cText := Space(GetSx3Cache("RDK_DESC", "X3_TAMANHO"))
	getDsVisOrg:lReadOnly := .T.
	//                                                            
	//dbtVisOrg
	//
  	Private dbtVisOrg:= DBTree():New(NIL, NIL, NIL, NIL, fldPermissoes:aDialogs[TAB_ESTRUT_ORG])
	dbtVisOrg:cName:= "dbtVisOrg"
	dbtVisOrg:nTop := (((aObjSize[2,3])/100)*20)
	dbtVisOrg:nLeft := aGdCoord1[2]+10
	dbtVisOrg:nHeight := (fldPermissoes:aDialogs[TAB_ESTRUT_ORG]:nClientHeight - (dbtVisOrg:nTop + 13))
	dbtVisOrg:nWidth := (fldPermissoes:aDialogs[TAB_ESTRUT_ORG]:nClientWidth - (dbtVisOrg:nLeft + 13))
	dbtVisOrg:lCargo:= .T.  
	//
	//sayCdVisCom              
	//
	/*Private sayCdVisCom := TSay():Create(fldPermissoes:aDialogs[TAB_ESTRUT_COM])
	sayCdVisCom:nTop := 15
	sayCdVisCom:nLeft := 12
	sayCdVisCom:nWidth := 96
	sayCdVisCom:nHeight := 26
	sayCdVisCom:cCaption := STR0010 + ":" //"Visao:"
	//
	//getCdVisCom
	//
	Private getCdVisCom := TGet():Create(fldPermissoes:aDialogs[TAB_ESTRUT_COM])
	getCdVisCom:nTop := 11
	getCdVisCom:nLeft := 52
	getCdVisCom:nWidth := 98
	getCdVisCom:nHeight := 22
	getCdVisCom:bSetGet := {|value| If(PCount() > 0, getCdVisCom:cVariable:=value, getCdVisCom:cVariable) }
	getCdVisCom:cText := Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
	getCdVisCom:cF3:= "RDKORG"
	getCdVisCom:bValid:= {|| ValidComVision() }
	getCdVisCom:lReadOnly := .F.
	//
	//sayDsVisCom
	//
	Private sayDsVisCom := TSay():Create(fldPermissoes:aDialogs[TAB_ESTRUT_COM])
	sayDsVisCom:nTop := 15
	sayDsVisCom:nLeft := 200
	sayDsVisCom:nWidth := 50
	sayDsVisCom:nHeight := 26
	sayDsVisCom:cCaption := STR0011 + ":" //"Descricao:"
	//
	//getDsVisCom
	//	
	Private getDsVisCom := TGet():Create(fldPermissoes:aDialogs[TAB_ESTRUT_COM])
	getDsVisCom:nTop := 11
	getDsVisCom:nLeft := 260
	getDsVisCom:nWidth := 258
	getDsVisCom:nHeight := 22
	getDsVisCom:bSetGet := {|value| If(PCount() > 0, getDsVisCom:cVariable:=value, getDsVisCom:cVariable) }
	getDsVisCom:cText := Space(GetSx3Cache("RDK_DESC", "X3_TAMANHO"))
	getDsVisCom:lReadOnly := .T.
	//
	//dbtVisCom
	//
	Private dbtVisCom:= DBTree():New(NIL, NIL, NIL, NIL, fldPermissoes:aDialogs[TAB_ESTRUT_COM])
	dbtVisCom:cName:= "dbtVisCom"
	dbtVisCom:nTop := 46
	dbtVisCom:nLeft := 12
	dbtVisCom:nHeight := (fldPermissoes:aDialogs[TAB_ESTRUT_COM]:nClientHeight - (dbtVisCom:nTop + 13))
	dbtVisCom:nWidth := (fldPermissoes:aDialogs[TAB_ESTRUT_COM]:nClientWidth - (dbtVisCom:nLeft + 13))	
	dbtVisCom:lCargo:= .T.*/
	//
	//ngdDepartamentos
	//					
	Private ngdDepartamentos := MsNewGetDados():New( aObjSize[2,1]		,;
									   			aObjSize[2,2]+6			,;
											   ((frmConfigurador:nHeight - (fldPermissoes:nTop + 60))/2)		,;
												aObjSize[2,4]-20		,;
												NIL						,;
												NIL						,;
												NIL						,;
												NIL						,;
												NIL						,;
												0						,;
												999						,; 
												NIL						,;
												NIL						,;
												NIL						,;
												fldPermissoes:aDialogs[TAB_DEPTO],;
												aSQBHeader:= GdMontaHeader(NIL, NIL, NIL, "SQB", NIL, .T., NIL, { { "COLBMP" , GRID_PERMISSION[REVOKE]} }),;
												GetBlankRow("SQB", aSQBHeader);
											  )
	//ngdDepartamentos:aCols:= GetBlankRow("SQB", ngdDepartamentos:aHeader)
	ngdDepartamentos:oBrowse:bRClicked:= {|o,x,y| DepPopMenu(ngdDepartamentos, x, y) }	
	//
	//cmbDeptoBusca
	//
	Private cmbDeptoBusca := TComboBox():New(NIL,NIL, bSETGET(nCombo), GetIndexes("SQB"), NIL, NIL, fldPermissoes:aDialogs[TAB_DEPTO])
	cmbDeptoBusca:nTop := aObjSize[2,1]-10
	cmbDeptoBusca:nLeft := aGdCoord1[2]+9
	cmbDeptoBusca:nWidth := 230
	cmbDeptoBusca:nHeight := 22
	cmbDeptoBusca:lReadOnly := .F.
	//
	//getDeptoBusca
	//
	Private getDeptoBusca := TGet():Create(fldPermissoes:aDialogs[TAB_DEPTO])
	getDeptoBusca:nTop := aObjSize[2,1]-10
	getDeptoBusca:nLeft := aGdCoord1[2]+245
	getDeptoBusca:nWidth := 230
	getDeptoBusca:nHeight := 22
	getDeptoBusca:bSetGet := {|value| If(PCount() > 0, getDeptoBusca:cVariable:=value, getDeptoBusca:cVariable) }
	getDeptoBusca:cText := Space(30)
	getDeptoBusca:lReadOnly := .F.
	//
	//btnDeptoBusca
	//
	Private btnDeptoBusca:= TButton():Create(fldPermissoes:aDialogs[TAB_DEPTO])   
	btnDeptoBusca:nTop := aObjSize[2,1]-10
	btnDeptoBusca:nLeft := aGdCoord1[2]+485//(fldPermissoes:aDialogs[TAB_DEPTO]:nClientWidth - (20 + 180))
	btnDeptoBusca:nWidth := 90
	btnDeptoBusca:nHeight := 22
	btnDeptoBusca:cCaption := STR0012 //"Buscar"	
	btnDeptoBusca:bAction := {|| BtnSearchClick(@ngdDepartamentos, cmbDeptoBusca:nAt, AllTrim(getDeptoBusca:cText), "SQB") }	
	//
	//btnDeptoFilter
	//
	Private btnDeptoFilter:= TButton():Create(fldPermissoes:aDialogs[TAB_DEPTO])   
	btnDeptoFilter:nTop := aObjSize[2,1]-10
	btnDeptoFilter:nLeft := aGdCoord1[2]+585//(fldPermissoes:aDialogs[TAB_DEPTO]:nClientWidth - (13 + 90)) 
	btnDeptoFilter:nWidth := 90
	btnDeptoFilter:nHeight := 22
	btnDeptoFilter:cCaption := STR0013 //"Filtrar"	
	btnDeptoFilter:bAction := {|| BtnFilterClick(@ngdDepartamentos) }
	//
	//ngdPostos
	//
   	/*Private ngdPostos := MsNewGetDados():New(	aObjSize[2,1]-14		,;
										aObjSize[2,2]+6			,;
										aObjSize[2,3]-80		,;
										aObjSize[2,4]-20		,;
										NIL						,;
										NIL						,;
										NIL						,;
										""						,;
										NIL						,;
										0						,;
										999						,; 
										NIL						,;
										NIL						,;
										NIL						,;
										fldPermissoes:aDialogs[TAB_POSTO],;
										aRCLHeader:= GdMontaHeader(NIL, NIL, NIL, "RCL", NIL, .T., NIL, { { "COLBMP" , GRID_PERMISSION[REVOKE]} }),;
										GetBlankRow("RCL", aRCLHeader);
									  )
	//ngdPostos:aCols:=	GetBlankRow("RCL", ngdPostos:aHeader)
	ngdPostos:oBrowse:bRClicked:= {|o,x,y| DepPopMenu(ngdPostos, x, y) }
	//
	//cmbPostoBusca
	//
	Private cmbPostoBusca := TComboBox():New(NIL,NIL, bSETGET(nCombo), GetIndexes("RCL"), NIL, NIL, fldPermissoes:aDialogs[TAB_POSTO])
	cmbPostoBusca:nTop := 15
	cmbPostoBusca:nLeft := 12
	cmbPostoBusca:nWidth := 250
	cmbPostoBusca:nHeight := 22
	cmbPostoBusca:lReadOnly := .F.
	//
	//getPostoBusca
	//
	Private getPostoBusca := TGet():Create(fldPermissoes:aDialogs[TAB_POSTO])
	getPostoBusca:nTop := 15
	getPostoBusca:nLeft := 272
	getPostoBusca:nWidth := 250
	getPostoBusca:nHeight := 22
	getPostoBusca:bSetGet := {|value| If(PCount() > 0, getPostoBusca:cVariable:=value, getPostoBusca:cVariable) }
	getPostoBusca:cText := Space(30)
	getPostoBusca:lReadOnly := .F.
	//
	//btnPostoBusca
	//
	Private btnPostoBusca:= TButton():Create(fldPermissoes:aDialogs[TAB_POSTO])   
	btnPostoBusca:nTop := 15
	btnPostoBusca:nLeft := 532
	btnPostoBusca:nWidth := 90
	btnPostoBusca:nHeight := 22
	btnPostoBusca:cCaption := STR0012 //"Buscar"	
	btnPostoBusca:bAction := {|| BtnSearchClick(@ngdPostos, cmbPostoBusca:nAt, AllTrim(getPostoBusca:cText), "RCL") }
	//
	//btnPostoFilter
	//
	Private btnPostoFilter:= TButton():Create(fldPermissoes:aDialogs[TAB_POSTO])   
	btnPostoFilter:nTop := 15
	btnPostoFilter:nLeft := (fldPermissoes:aDialogs[TAB_POSTO]:nClientWidth - (13 + 90)) 
	btnPostoFilter:nWidth := 90
	btnPostoFilter:nHeight := 22
	btnPostoFilter:cCaption := STR0013 //"Filtrar"	
	btnPostoFilter:bAction := {|| BtnFilterClick(@ngdPostos) }*/
	
	ACTIVATE DIALOG frmConfigurador
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Org020Tree(objTree, aTreeCoords, htbVisoes)
	Local cAlias:= "RDK"
	Local nReg:= RDK->(RecNo())
	
	Local aComplDesc		:= {}
	Local aDbTreeInfo		:= {}
	Local bRd4TreeAddItem 	:= { |cLastItemNum| Rd4TreeAddItem( cAlias , nReg , cLastItemNum ) }
	Local cFilRDK			:= xFilial("RDK")
	Local cKeyFilter		:= ""
	Local nOrderItem		:= RetOrdem( "RD4" , "RD4_FILIAL+RD4_CODIGO+RD4_ITEM+RD4_TREE" )
	Local nOrderTree		:= RetOrdem( "RD4" , "RD4_FILIAL+RD4_CODIGO+RD4_TREE+RD4_ITEM" )

	Local aMenuPopUp:=	{	{OemToAnsi(STR0014), { || CursorWait(), lChanged:= .T., OrgTreeRevoke(@&(objTree:cName)), CursorArrow() }, .T., NIL, TREE_PERMISSION[REVOKE]},;	 																	//"Remover Permissใo"
							{OemToAnsi(STR0015 + "..."), NIL, .T., {;//"Conceder Permissใo..."
									{OemToAnsi(STR0016), { || CursorWait(), lChanged:= .T., OrgTreeGrant(@&(objTree:cName), .F.), CursorArrow() }, .T., NIL, TREE_PERMISSION[GRANT]},;	 														//"Somente neste departamento"
									{OemToAnsi(STR0017), { || CursorWait(), lChanged:= .T., OrgTreeGrant(@&(objTree:cName), .T.), CursorArrow() }, .T., NIL, TREE_PERMISSION[MASTER_GRANT]}		}, TREE_PERMISSION[GRANT]		},;				//"A partir deste ponto da arquitetura"
							{OemToAnsi(STR0018 + "..."), NIL, .T., {; //"Negar Permissใo..."
									{OemToAnsi(STR0016), { || CursorWait(), lChanged:= .T., OrgTreeDeny(@&(objTree:cName), .F.), CursorArrow() }, .T., NIL, TREE_PERMISSION[DENY]},;															//"Somente neste departamento"
									{OemToAnsi(STR0017), { || CursorWait(), lChanged:= .T., OrgTreeDeny(@&(objTree:cName), .T.), CursorArrow() }, .T., NIL, TREE_PERMISSION[MASTER_DENY]}			}, TREE_PERMISSION[DENY]		}		}	//"A partir deste ponto da arquitetura"
/*

	Local aMenuPopUp:=	{;
							{OemToAnsi(STR0014), { || CursorWait(), lChanged:= .T., OrgTreeRevoke(@&(objTree:cName)), CursorArrow() }, .T., NIL, TREE_PERMISSION[REVOKE]},;	 		//"Remover Permissใo"
							{OemToAnsi(STR0015), { || CursorWait(), lChanged:= .T., OrgTreeGrant(@&(objTree:cName), .T.), CursorArrow() }, .T., NIL, TREE_PERMISSION[GRANT]},;		//"Conceder Permissใo"
							{OemToAnsi(STR0018), { || CursorWait(), lChanged:= .T., OrgTreeDeny(@&(objTree:cName), .F.), CursorArrow() }, .T., NIL, TREE_PERMISSION[DENY]}; 		//"Negar Permissใo..."
						}
*/
	aAdd( aComplDesc , "RD4_EMPIDE" )
	aAdd( aComplDesc , "RD4_FILIDE" )
	aAdd( aComplDesc , "RD4_CODIDE" )
	
	RDK->( MsGoto( nReg ) )
	cKeyFilter := RDK->RDK_CODIGO


	If !htbVisoes:ContainsKey(RDK->RDK_CODIGO)
		htbVisoes:SetItem(	RDK->RDK_CODIGO,;
							SelectTreeRows("SQB", GdMontaHeader(NIL, NIL, NIL, "RD4", NIL, .T., NIL, { { "COLBMP" , TREE_PERMISSION[REVOKE]} }), "1", RDK->RDK_CODIGO, RDK->RDK_DESC, RDK->(RECNO()));
						 )	
	End
	
	/*/
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณ Define aDbTreeInfo                                      	   ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
	aDbTreeInfo :=	{;
	 			    	{;
	 			    		cAlias,;				//01 , 01 -> Alias Mestre do Tree
	 			    		nReg,;					//01 , 02 -> Recno para o Posicionamento do Tree
	 			    		cFilRDK,;				//01 , 03 -> Filial para a Montagem do Tree
	 			    		cKeyFilter,;			//01 , 04 -> Chave para a Montagem do Tree
	 			    		"RDK_DESC",;			//01 , 05 -> Descricao do Tree
	 			    		{|| "NORMAS"},;
	 			    		{|| "NORMAS"};
	 			    	},;
	 			    	{;
	 			    		"RD4",;			//02 , 01 -> Alias Filho do Tree
	 			    		"RD4_ITEM",;			//02 , 02 -> Item
	 			    		nOrderItem,;			//02 , 03 -> Ordem do Item
	 			    		"RD4_TREE",;			//02 , 04 -> Tree (Grupo Superior)
	 			    		nOrderTree,;			//02 , 05 -> Ordem do Tree
	 			    		"(RD4_CODIDE + ' - ' + RD4_DESC)",;			//02 , 06 -> Descricao do Item
	 			    		NIL,;					//02 , 07 -> Bloco para o DelOk
	 			    		"RD4SetPdFilter()",;	//02 , 08 -> Funcao Para Setar o Filtro
	 			    		NIL,;					//02 , 09 -> Bloco para Validar o Cut
	 			    		NIL,;					//02 , 10 -> Bloco para Get das Informacoes
	 			    		{|| PERMISSION[REVOKE]},;	//02 , 11 -> Campo para Get do Resource1
	 			    		{|| PERMISSION[REVOKE]},;	//02 , 12 -> Campo para Get do Resource2
	 			    		"RD4_FILIAL",;			//02 , 13 -> Campo de Filial
	 			    		"RD4_CODIGO",;			//02 , 14 -> Campo de Codigo
	 			    		bRd4TreeAddItem,;		//02 , 15 -> Bloco para Adicao de Novo Item
	 			    		"RD4",;					//02 , 16 -> Alias para a Consulta Padrao
	 			    	};
	 			    }
	
	/*/
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณMonta o Tree             												 ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู/*/
	oTree:= OrgBldTree(	aDbTreeInfo,;		// Array Com Informacoes do tree
						STR0007,;			// Titulo do DBTree
						NIL,;				// Bloco TreeOk
						NIL,;				// Bloco TreeChange				
						NIL,;				// Bloco TreeInit
						.F.,;				// Logico Grava
						{aTreeCoords},;		// Array ObjSize
						100,;				// Numero WidthTree
						objTree:oWnd,; 			// Objeto Dialog
						.T.,;				// Logico MenuPopUp
						NIL,;				// Array MenuDisable
						aMenuPopUp,;		// Array MenuPopUp
						NIL,;				// Bloco TreeRightClick
						NIL,;				// Array FormalAdvSize
						@objTree,;		// 
						htbVisoes:GetItem(RDK->RDK_CODIGO))		// 
Return oTree



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidUser()
	Static cUsrOrGrp:= Space(6)
	
	If (cUsrOrGrp == getUsrOrGrp:cText)
		Return .T.
	EndIf
	
	If (cUsrOrGrp != getUsrOrGrp:cText) .AND. lChanged
		If (	Aviso(	STR0019,; //"Atencao"
						STR0020,; //"Nao foram gravadas as alteracoes apos edicao. Abandona sem gravar?"
						{STR0021, STR0022},;//"Sim" "Nao"
						2) == 2)
						
			Return .F.
		EndIf
	EndIF

	ResetForm()	
	
	cUsrOrGrp:= getUsrOrGrp:cText
	
	If Empty(getUsrOrGrp:cText)
		getNameOrDesc:cText:= ""
		fldPermissoes:SetOption(1)
				
		Return .T.
	EndIf

	If radTipo:nOption == 1
		getNameOrDesc:cText:= UsrRetName(getUsrOrGrp:cText)
	Else
		getNameOrDesc:cText:= GrpRetName(getUsrOrGrp:cText)	
	EndIf
	
	IF Empty(getNameOrDesc:cText)
		If radTipo:nOption == 1
			Alert(STR0023) //"Usuario nใo encontrado!"
		else
			Alert(STR0024) //"Grupo nใo encontrado!"
	 	EndIf               

		Return .F.
	EndIf
	
	fldPermissoes:SetOption(fldPermissoes:nOption)
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ValidOrgVision()
	Static cCodOrg:= Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))

	If getCdVisOrg:cText == cCodOrg
		Return .T.
	EndIf
	
	If Empty(getCdVisOrg:cText)
		htbVisOrg:SetItem(cCodOrg, OrgGetTreeNodes())
		OrgTreeCacheClear()
		
		cCodOrg:= getCdVisOrg:cText
		getDsVisOrg:cText:= ""
		dbtVisOrg:Reset() 
		
		Return .T.
	EndIf
	
	If !(RDK->(DBSeek(XFilial("RDK") + getCdVisOrg:cText)))
		Alert(STR0025)
		getDsVisOrg:cText:= ""
		Return .F.
	EndIf
	
	If RDK->RDK_HIERAR != '1'
		Alert(STR0026) //"Visao deve ser do tipo organizacional!"
		getCdVisOrg:cText:= Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
		getDsVisOrg:cText:= ""
		Return .F.
	EndIf
                             
	If !Empty(cCodOrg)
		htbVisOrg:SetItem(cCodOrg, OrgGetTreeNodes())
	EndIf

	cCodOrg:= getCdVisOrg:cText
	getDsVisOrg:cText:= RDK->RDK_DESC
	
	dbtVisOrg:= Org020Tree(dbtVisOrg,;
							{	aObjSize[2,1]-14,;
								aObjSize[2,2]+6,;
								aObjSize[2,3]-62,;
								aObjSize[2,4]-16,;
							},;
							@htbVisOrg)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
/*Static Function ValidComVision()     
	Static cCodCom:= Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
	
	If getCdVisCom:cText == cCodCom
		Return .T.
	EndIf
	
	If Empty(getCdVisCom:cText)
		htbVisCom:SetItem(cCodOrg, OrgGetTreeNodes())
		OrgTreeCacheClear()
		
		cCodCom:= getCdVisCom:cText
		getDsVisCom:cText:= ""
		dbtVisCom:Reset()
		
		Return .T.
	EndIf    
	                  
	If !(RDK->(DBSeek(XFilial("RDK")+getCdVisCom:cText)))
		Alert(STR0025) //"C๓digo invแlido!"
		getDsVisCom:cText:= ""
		Return .F.
	EndIf
	
	If RDK->RDK_HIERAR != '2'
		Alert(STR0027)//"Visao deve ser do tipo comunicacao!"
		getCdVisCom:cText:= Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
		getDsVisCom:cText:= ""
		Return .F.
	EndIf
                      
	If !Empty(cCodCom)
		htbVisCom:SetItem(cCodCom, OrgGetTreeNodes())
	EndIf
	
	cCodCom:= getCdVisCom:cText
	getDsVisCom:cText:= RDK->RDK_DESC
	
	dbtVisCom:= Org020Tree(dbtVisCom,;
							{	aObjSize[2,1]-14,;
								aObjSize[2,2]+6,;
								aObjSize[2,3]-62,;
								aObjSize[2,4]-16,;
							},;
							@htbVisCom)
Return .T.
*/        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function DepPopMenu(oSender, nX, nY)
	//Local aDiff:= GetDiffPosition(oSender)
	Local oMenu:= OrgBldMnuTree(	{	{OemToAnsi(STR0014),	{|| MnuRevokeClick(@oSender) }, .T., NIL, TREE_PERMISSION[REVOKE]},;	//"Remover Permissใo"
										{OemToAnsi(STR0015),	{|| MnuGrantClick(@oSender) }, .T., NIL, TREE_PERMISSION[GRANT]},;		//"Conceder Permissao"
										{OemToAnsi(STR0018),	{|| MnuDenyClick(@oSender) }, .T., NIL, TREE_PERMISSION[DENY]}	}, {})	//"Negar Permissใo"

	
	//oMenu:Activate( nX + aDiff[1] , nY + aDiff[2] + 18 , oSender:oWnd)
	oMenu:Activate( nX , nY , oSender:oWnd)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MnuRevokeClick(oGetDados)
	lChanged:= .T.	
	oGetDados:aCols[oGetDados:oBrowse:nAt, 1]:= GRID_PERMISSION[REVOKE] //"ORG_NONE"
	oGetDados:oBrowse:Refresh(.T.)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MnuGrantClick(oGetDados)
	lChanged:= .T.	
	oGetDados:aCols[oGetDados:oBrowse:nAt, 1]:= GRID_PERMISSION[GRANT] //"ORG_OK"
	oGetDados:oBrowse:Refresh(.T.)
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MnuDenyClick(oGetDados)
	lChanged:= .T.	
	oGetDados:aCols[oGetDados:oBrowse:nAt, 1]:= GRID_PERMISSION[DENY] //"ORG_CANCEL"
	oGetDados:oBrowse:Refresh(.T.)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TabChanged(nDest)
	If (nDest == TAB_ESTRUT_ORG)
		/*If !Empty(getCdVisCom:cText)
			htbVisCom:SetItem(getCdVisCom:cText, OrgGetTreeNodes())
		EndIf*/

		OrgSetTreeNodes(htbVisOrg:GetItem(getCdVisOrg:cText))
	/*ElseIf (nDest == TAB_ESTRUT_COM)
		If !Empty(getCdVisOrg:cText)
			htbVisOrg:SetItem(getCdVisOrg:cText, OrgGetTreeNodes())
		EndIf
		
		OrgSetTreeNodes(htbVisCom:GetItem(getCdVisCom:cText))*/
	ElseIf (nDest == TAB_DEPTO)	
		If !htbRows:ContainsKey("SQB")
			htbRows:SetItem("SQB", SelectPlainRows("SQB", ngdDepartamentos:aHeader, "3"))

			ApplyFilter(@ngdDepartamentos, "SQB", "")
		EndIf
	/*ElseIf (nDest == TAB_POSTO)	
		If !htbRows:ContainsKey("RCL")
			htbRows:SetItem("RCL", SelectPlainRows("RCL", ngdPostos:aHeader, "4"))

			ApplyFilter(@ngdPostos, "RCL", "")
		EndIf*/
		
	EndIf
	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function RadioChanged()
	If radTipo:nOption == 1
		sayUsrOrGrp:SetText(STR0003 + ":") //"Usuario:"
		sayNameOrDesc:SetText(STR0005 + ":") //"Nome:")
		getUsrOrGrp:cF3:= "US2"
	Else
		sayUsrOrGrp:SetText(STR0004 + ":") //"Grupo:"
		sayNameOrDesc:SetText(STR0028 + ":")	//"Descri็ใo:"
		getUsrOrGrp:cF3:= "GRP2"
	EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function RadioWhen()
	If Type("getUsrOrGrp") == NIL
		Return .T.
	EndIF
	
	If Empty(getUsrOrGrp:cText)
		Return .T.
	EndIF	
Return .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FolderWhen()
Return !RadioWhen()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnFilterClick(oGetDados)
	Static htbFilter:= Hashtable():New()
	Local cFilter:= ""
	Local cAlias:= IIF(oGetDados == ngdDepartamentos, "SQB", "RCL")
	
	If htbFilter:ContainsKey(cAlias)
		cFilter:= htbFilter:GetItem(cAlias)
	EndIf
	
	If (cAlias)->(GpFltBldExp(cAlias, frmConfigurador, @cFilter) )
		If cFilter!= htbFilter:GetItem(cAlias)
			htbFilter:SetItem(cAlias, cFilter)
	
			ApplyFilter(@oGetDados, cAlias, cFilter)
		EndIf
	EndIf
Return                                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ApplyFilter(oGetDados, cAlias, cFilter)
	Local nCount
	Local arlFilter:= Arraylist():New()
	Local aRows:= htbRows:GetItem(cAlias)
	Local bVerify:= {|| .T.}

	If !Empty(cFilter)
		bVerify:= BuildVerifyBlock(cAlias, cFilter, oGetDados:aHeader)

		For nCount:= 1 To Len(aRows)	
			If Eval(bVerify, aRows[nCount]) == .T.
				arlFilter:Add(aRows[nCount])	
			EndIf
		Next
	
		oGetDados:aCols:= arlFilter:ToArray()
	Else
		oGetDados:aCols:= aRows
	EndIf
	
	oGetDados:Refresh()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BuildVerifyBlock(cAlias, cFilter, aHeader)
	Local nCount
	
	cFilter:= StrTran(cFilter, cAlias + "->", "")

	For nCount:= 1 to Len(aHeader)
		If At(aHeader[nCount, 2], cFilter) > 0
			cFilter:= StrTran(cFilter, aHeader[nCount, 2], "aCells[" + AllTrim(Str(nCount)) + "]")
		EndIf
	Next
Return  &("{|aCells| " + cFilter + "}")



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetIndexes(cAlias)
	Local arlReturn:= Arraylist():New()

	DbSelectArea("SIX")
	DbSetOrder(1)
	
	DBSeek(cAlias)
	While	!SIX->(EOF()) .AND.;
			SIX->INDICE == cAlias
#ifdef SPANISH
		arlReturn:Add("Filial + " + SIX->DESCSPA)
#else
#ifdef ENGLISH
		arlReturn:Add("Filial + " + SIX->DESCENG)
#else
		arlReturn:Add("Filial + " + SIX->DESCRICAO)
#endif
#endif
		DBSkip()
	EndDo
Return arlReturn:ToArray()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetBlankRow(cAlias, aColumns)
	Local nCount
	Local arlRow:= ArrayList():New()
            
	arlRow:Add(aColumns[1, __AHEADER_INITPAD__])
	
	For nCount:= 2 To Len(aColumns)
		arlRow:Add(GetValType(aColumns[nCount, __AHEADER_TYPE__] , aColumns[nCount, __AHEADER_WIDTH__]))
    Next
	    
    arlRow:Add(.F.)
Return {arlRow:ToArray()}



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnSearchClick(oGetDados, nOption, cKey, cAlias)
	Local nPos
	Local nCount
	Local bSeek
	Local cSeek:= ""	
	Static htbIndex:= Hashtable():New()
	
	If !htbIndex:ContainsKey(cAlias + Str(nOption, 1))
		DbSelectArea("SIX")
		DbSetOrder(1)
		
		If DBSeek(cAlias + Str(nOption, 1))
			aFields:= StrToArray(SIX->CHAVE)
			  
			For nCount:= 1 To Len(aFields)
				nPos:= AScan(oGetDados:aHeader, {|aColumn| aColumn[__AHEADER_FIELD__] == aFields[nCount]}    )
				
				If (nPos > 0)		
					cSeek+= IIF(!Empty(cSeek), "+", "") + "aSearchRow["+ AllTrim(Str(nPos)) + "]"
				EndIf
			Next

			htbIndex:SetItem(cAlias + Str(nOption, 1), cSeek)
		Else
		    //Error
		EndIf
	Else		
		cSeek:= htbIndex:GetItem(cAlias + Str(nOption, 1))		
	EndIf

	bSeek:= &("{ |aSearchRow| SubStr(" + cSeek + ",1," + LTrim(Str(Len(cKey))) + ") == '" + cKey + "'}")
	nPos:= AScan(oGetDados:aCols, bSeek)
	
	If (nPos > 0)
		oGetDados:oBrowse:nAt:= nPos
		oGetDados:Refresh()
		oGetDados:oBrowse:SetFocus()
	Else
		Alert(STR0029) //"Registro nใo encontrado!"
	EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function	OpenTables()	
	DbSelectArea("RD4")
	DbSetOrder(1)	
	DbSelectArea("RDK")
	DbSetOrder(1)	
	DbSelectArea("SQB")
	DbSetOrder(1)	
	DbSelectArea("RCL")
	DbSetOrder(1)
	DbSelectArea("RBV")
	DbSetOrder(1)
	DbSelectArea("RBZ")
	DbSetOrder(1)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function	ResetStaticVariables()
	cUsrOrGrp:= Space(6)
	cCodOrg:= Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
	cCodCom:= Space(GetSx3Cache("RDK_CODIGO", "X3_TAMANHO"))
	
	lChanged:= .F.
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function	ResetChanges()
	lChanged:= .F.

	htbRows:Clear()
	htbVisOrg:Clear()	
/*	htbVisCom:Clear()*/
Return



Static Function	ResetForm()
	ResetChanges()
                     	
	getCdVisOrg:cText:= cCodOrg:= Space(Len(getCdVisOrg:cText))
	getDsVisOrg:cText:= Space(Len(getDsVisOrg:cText))
	dbtVisOrg:Reset()
/*		
	getCdVisCom:cText:= cCodCom:= Space(Len(getCdVisCom:cText))
	getDsVisCom:cText:= Space(Len(getDsVisCom:cText))
	dbtVisCom:Reset()
*/
	ngdDepartamentos:aCols := GetBlankRow("SQB", ngdDepartamentos:aHeader)
	ngdDepartamentos:Refresh()
/*
	ngdPostos:aCols := GetBlankRow("RCL", ngdPostos:aHeader)
	ngdPostos:Refresh()	
*/
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FormInit()
	Local bGrava	:=	{ || BtnSaveClick()		}
	Local bOk		:=	{ || BtnOkClick()		}
	Local bCancel	:=	{ || BtnCancelClick()	}
	Local bRevoke	:=	{ || BtnRevokeClick()	}
	Local bGrant	:=	{ || BtnGrantClick(.T.)	}
	Local bDeny		:=	{ || BtnDenyClick(.F.)	}
	Local aButtons:= {}
	
	AAdd(aButtons, {"UNCHECKED",		bRevoke,	OemToAnsi(STR0030 + "...<F5>"), OemToAnsi(STR0030)})	//"Remover"
	AAdd(aButtons, {"CHECKED", 			bGrant,		OemToAnsi(STR0031 + "...<F6>"), OemToAnsi(STR0031)})	//"Conceder"
	AAdd(aButtons, {"NOCHECKED", 		bDeny,		OemToAnsi(STR0034 + "...<F7>"), OemToAnsi(STR0034)})	//"Negar"
	AAdd(aButtons, {"SALVAR",			bGrava,		OemToAnsi(STR0037 + "...<F9>"), OemToAnsi( STR0037 )})	//"Salvar"
	
	SetKey(VK_F5, bRevoke)
	SetKey(VK_F6, bGrant)
	SetKey(VK_F7, bDeny)
	SetKey(VK_F9, bGrava)			

	EnchoiceBar(frmConfigurador, bOk, bCancel, NIL, aButtons)
Return


/*
Static Function FormInit()
	Local bGrava	:=	{ || BtnSaveClick()		}
	Local bOk		:=	{ || BtnOkClick()		}
	Local bCancel	:=	{ || BtnCancelClick()	}
	Local bRevoke	:=	{ || BtnRevokeClick()	}
	Local bGrant	:=	{ || BtnGrantClick(.F.)	}
	Local bDeny		:=	{ || BtnDenyClick(.F.)	}
	Local bGrantInh	:=	{ || BtnGrantClick(.T.)	}
	Local bDenyInh	:=	{ || BtnDenyClick(.T.)	}
	Local aButtons:= {}
	
	AAdd(aButtons, {"UNCHECKED",		bRevoke,	OemToAnsi(STR0030 + "...<F4>"), OemToAnsi(STR0030)})	//"Remover"
	AAdd(aButtons, {"CHECKED", 			bGrant,		OemToAnsi(STR0031 + "...<F5>"), OemToAnsi(STR0031)})	//"Conceder"
	AAdd(aButtons, {"NOCHECKED", 		bDeny,		OemToAnsi(STR0034 + "...<F6>"), OemToAnsi(STR0034)})	//"Negar"
	AAdd(aButtons, {"MASTER_CHECKED",	bGrantInh,	OemToAnsi(STR0032 + "...<F7>"), OemToAnsi(STR0033)})	//"Conceder por Heran็a"	//"Conced. H."
	AAdd(aButtons, {"MASTER_NOCHECKED",	bDenyInh,	OemToAnsi(STR0035 + "...<F6>"), OemToAnsi(STR0036)})	//"Negar por Heran็a" 		//"Negar H."
	AAdd(aButtons, {"SALVAR",			bGrava,		OemToAnsi(STR0037 + "...<F9>"), OemToAnsi( STR0037 )})	//"Salvar"
	
	SetKey(VK_F4, bRevoke)
	SetKey(VK_F5, bGrant)
	SetKey(VK_F6, bDeny)
	SetKey(VK_F7, bGrantInh)
	SetKey(VK_F8, bDenyInh)
	SetKey(VK_F9, bGrava)			

	EnchoiceBar(frmConfigurador, bOk, bCancel, NIL, aButtons)
Return
*/


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MakeDataSet(oHashtable)
	Local nCount
	Local aKeys:= oHashtable:GetKeys()
	Local oDataset:= ArrayList():New()
	
	For nCount:= 1 to Len(aKeys)	
		aTreeNodes:= htbVisOrg:GetItem(aKeys[nCount])
		
		If ValType(aTreeNodes) == "A" .AND. Len(aTreeNodes) > 0
			oDataset:Add(GetRowsRecursively(aTreeNodes[1]))
		EndIf
	Next
Return oDataset


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetRowsRecursively(aTreeNodes)
	Local oReturn := Arraylist():New()
	Local nCount

	If aTreeNodes[NODE_ACOLS] != NIL
		oRow:= aTreeNodes[NODE_ACOLS]
		oRow:SetItem("COLBMP", aTreeNodes[NODE_RESOURCE1])
		
		oReturn:Add(oRow)		
	EndIf
	
	For nCount := 1 to Len(aTreeNodes[NODE_TREE])
		oRecursively:= GetRowsRecursively(aTreeNodes[NODE_TREE, nCount])

		If oRecursively:GetCount() > 0
			oReturn:AddRange(oRecursively:ToArray())
		EndIf
	Next
Return oReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnSaveClick()
	Local nCount
	Local cAlias:= IIF(radTipo:nOption == 1	, "RBZ", "RBV")
	Local oDtsOrg
/*	Local oDtsCom*/

	If fldPermissoes:nOption == TAB_ESTRUT_ORG
		htbVisOrg:SetItem(getCdVisOrg:cText, OrgGetTreeNodes())
	/*ElseIf fldPermissoes:nOption == TAB_ESTRUT_COM
		htbVisCom:SetItem(getCdVisCom:cText, OrgGetTreeNodes())	*/
	EndIf
	
	oDtsOrg:= MakeDataset(htbVisOrg)
/*	oDtsCom:= MakeDataset(htbVisCom)*/
		
	Begin Transaction
		For nCount:= 1 to oDtsOrg:GetCount()
			SaveDataset(cAlias, "1", oDtsOrg:GetItem(nCount), "SQB", "RD4_CODIDE", "RD4_CODIGO")
		Next
		
/*		For nCount:= 1 to oDtsCom:GetCount()
			SaveDataset(cAlias, "2", oDtsCom:GetItem(nCount), "RCL", "RD4_CODIDE", "RD4_CODIGO")
		Next		
*/		             
		If htbRows:ContainsKey("SQB")
			SaveArray(cAlias, "3", htbRows:GetItem("SQB"), ngdDepartamentos:aHeader, "SQB", "QB_DEPTO")
		EndIf
		
/*		If htbRows:ContainsKey("RCL")
			SaveArray(cAlias, "4", htbRows:GetItem("RCL"), ngdPostos:aHeader, "RCL", "RCL_POSTO")
		EndIf
*/
	End Transaction   
	
	lChanged:= .F.

	MsgInfo(STR0038) //"Dados gravados com sucesso!"
Return
                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SaveArray(cAlias, cTipo, aRows, aHeader, cAliasIdent, cColIdent)
	Local aRow
	Local nCount
	Local lFound  
	Local nAcao
	Local nPosIdent:= AScan(aHeader, { |aColumn| aColumn[__AHEADER_FIELD__] == cColIdent })
	Local nPosBmp:= AScan(aHeader, { |aColumn| aColumn[__AHEADER_FIELD__] == "COLBMP" })
	Local cKey:= xFilial(cAlias) + getUsrOrGrp:cText + cTipo
	Local cEmpIde:= xEmpresa(cAliasIdent)
	Local cFilIde:= xFilial(cAliasIdent)

	DBSelectArea(cAlias)
	DBSetOrder(1)

	For nCount:= 1 To Len(aRows)
		aRow:= aRows[nCount]
		cIdent:= aRow[nPosIdent]
		nAcao:= GetAction(aRow[nPosBmp])
		lFound:= (cAlias)->(DBSeek(cKey + cEmpIde + cFilIde + cIdent))

		If nAcao == REVOKE
			If lFound
				RecLock(cAlias, .F., .T.)
				DBDelete()
				MsUnlock()
			EndIf
		Else
			RecLock(cAlias, !lFound)
			SetData(cAlias, cTipo, nAcao, cAliasIdent, cEmpIde, cFilIde, cIdent)
			MsUnlock()
		EndIf
	Next


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SaveDataset(cAlias, cTipo, oDataset, cAliasIdent)
	Local aRow
	Local nCount
	Local lFound
	Local lPrimeira	:= .F.
	Local lPerTodos	:= .F.
	Local lRemTodos	:= .F.
	Local nAcao
	Local nAcaoHerd
	Local nIdentIni
	Local cKey:= xFilial(cAlias) + getUsrOrGrp:cText + cTipo
	Local cEmpIde:= xEmpresa(cAliasIdent)
	Local cFilIde:= xFilial(cAliasIdent)
	Local cEmpVis:= xEmpresa("RDK")
	Local cFilVis:= xFilial("RDK")
	Local nFieldSize:= GetSX3Cache(If(cTipo=="1", "QB_DEPTO", "RCL_POSTO"), "X3_TAMANHO")
	Local cIdentA := "000"
	Local cItem	:= ""
	Local lHeader := .F.
	
	DBSelectArea(cAlias)
	DBSetOrder(1)

	For nCount:= 1 To oDataset:GetCount()
		aRow:= oDataset:GetItem(nCount)		
		cIdent:= SubStr(aRow:GetItem("RD4_CODIDE"), 1, nFieldSize)
		cItem := substr(aRow:GetItem("RD4_CHAVE"),1,3)
		
		nAcao:= GetAction(aRow:GetItem("COLBMP")) 
		
		cVisao:= aRow:GetItem("RD4_CODIGO")
		lFound:= (cAlias)->(DBSeek(cKey + cEmpIde + cFilIde + cIdent + cEmpVis + cFilVis + cVisao))
		
		If substr(aRow:GetItem("RD4_CHAVE"),1,3) > cIdentA  .Or. (!lPerTodos .and. !lRemTodos)
			lHeader := .T.
			cIdentA := cItem
			lPerTodos := .F.
			lRemTodos := .F.
			If nAcao == 4
				lPerTodos := .T.
				nAcao := 2
				nAcaoHerd := 6
			Elseif nAcao == 5
				lRemTodos := .T.
				nAcao := 3      
				nAcaoHerd := 7  
			Endif
		Else
			lHeader := .F.
		EndIf	

		If  lPerTodos
			nAcao := 2
			nAcaoHerd := 6
		Elseif  lRemTodos
			nAcao := 3
			nAcaoHerd := 7
		Endif
		
		If nAcao == REVOKE .OR. nAcao == CHILD_GRANT .OR. nAcao == CHILD_DENY
			If lFound
				RecLock(cAlias, .F., .T.)
				DBDelete()
				MsUnlock()
			EndIf
		Else
			RecLock(cAlias, !lFound)
			
			If (lPerTodos .Or. lRemTodos ) .And. !lHeader 
				nAcao := nAcaoHerd
			Endif
			
			SetData(cAlias, cTipo, nAcao, cAliasIdent, cEmpIde, cFilIde, cIdent, cEmpVis, cFilVis, cVisao)
			MsUnlock()
		EndIf
		
	Next


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetAction(cBitmap)
	Local nReturn
	
	If	cBitmap == TREE_PERMISSION[GRANT] .OR.;
		cBitmap == GRID_PERMISSION[GRANT] .OR.;
		cBitmap == TREE_PERMISSION[CHILD_GRANT] 
		
	   nReturn:= GRANT
	   
	ElseIf cBitmap == TREE_PERMISSION[DENY] .OR.;
		   cBitmap == GRID_PERMISSION[DENY]  .OR.;
		   cBitmap == TREE_PERMISSION[CHILD_DENY] 
		   
	   nReturn:= DENY
	   
	ElseIf cBitmap == TREE_PERMISSION[MASTER_GRANT]
	
	   nReturn:= MASTER_GRANT
	   
	ElseIf cBitmap == TREE_PERMISSION[MASTER_DENY]
	
	   nReturn:= MASTER_DENY
	   
	Else
	
	   nReturn:= REVOKE
	   
	EndIf
	
Return nReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SetData(cAlias, cTipo, nAcao, cAliasIde, cEmpIde, cFilIde, cCodIde, cEmpVis, cFilVis,cCodVis)
	If cAlias == "RBZ"
		RBZ->RBZ_FILIAL:= xFilial("RBZ")
		RBZ->RBZ_CODUSR:= getUsrOrGrp:cText
		RBZ->RBZ_TIPO:= cTipo
		RBZ->RBZ_ACAO:= AllTrim(Str(nAcao))
		RBZ->RBZ_EMPIDE:= cEmpIde
		RBZ->RBZ_FILIDE:= cFilIde
		RBZ->RBZ_CODIDE:= cCodIde

		If cCodVis != NIL
			RBZ->RBZ_EMPVIS:= cEmpVis
			RBZ->RBZ_FILVIS:= cFilVis
			RBZ->RBZ_CODVIS:= cCodVis
		EndIf
	Else
		RBV->RBV_FILIAL:= xFilial("RBV")
		RBV->RBV_CODGRP:= getUsrOrGrp:cText
		RBV->RBV_TIPO:= cTipo
		RBV->RBV_ACAO:= AllTrim(Str(nAcao))
		RBV->RBV_EMPIDE:= cEmpIde
		RBV->RBV_FILIDE:= cFilIde
		RBV->RBV_CODIDE:= cCodIde

		If cCodVis != NIL
			RBV->RBV_EMPVIS:= cEmpVis
			RBV->RBV_FILVIS:= cFilVis
			RBV->RBV_CODVIS:= cCodVis
		EndIf
	EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnOkClick()
	If lChanged
		BtnSaveClick()
	EndIf
	
	frmConfigurador:End()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  31/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnCancelClick()
	If lChanged
		If (Aviso(	STR0019,; 				//"Atencao"
					STR0020,; 				//"Nao foram gravadas as alteracoes apos edi็ใo. Abandona sem gravar?"
					{STR0021, STR0022},;	//"Sim" //"Nao"
					2) == 2)
			Return
		EndIf
	EndIf
	
	frmConfigurador:End()
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  28/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function xEmpresa(cAlias)
	Local cReturn := cEmpAnt
	Local aSaveArea := GetArea()
	Local aSM0Area := SM0->(GetArea())
	Local iEmp :=0
	
	If SM0->(RecCount()) == 1
		For iEmp := 1 to Len(aListaEmpresas)
			If aListaEmpresas[iEmp][SM0_EMPRESA] != cEmpAnt
				If !EqualFullName(cAlias , cEmpAnt , aListaEmpresas[iEmp][SM0_EMPRESA])
					cReturn:= cEmpAnt
					Exit
				EndIf
			EndIf	                   
		Next iEmp
	EndIF

	RestArea(aSM0Area)
	RestArea(aSaveArea)
Return cReturn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  28/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SelectPlainRows(cAliasIde, aHeader, cTipo)
	Local cQuery
	Local aCells	
	Local nCount
	Local cAliasPerm := IIF(radTipo:nOption == 1, "RBZ", "RBV")
	Local cAlias := GetNextAlias()
	Local oRows:= ArrayList():New()
	
	cQuery:= "SELECT"
	cQuery+= " CASE WHEN " + cAliasPerm + "." + cAliasPerm + "_ACAO IS NULL THEN '1' ELSE " + cAliasPerm + "." + cAliasPerm + "_ACAO END AS COLBMP "
	
	For nCount:= 2 to Len(aHeader)
		If Upper(aHeader[nCount, __AHEADER_CONTEXT__]) != "V"
			cQuery+= ", " + cAliasIde + "." + aHeader[nCount, __AHEADER_FIELD__]
		EndIf
	Next

	cQuery+= " "
	cQuery+= "FROM "
	cQuery+= " " + RetSqlName(cAliasIde) + " " + cAliasIde + " "
	cQuery+= "LEFT OUTER JOIN " + RetSqlName(cAliasPerm) + " " + cAliasPerm + " "
	cQuery+= "ON " + cAliasPerm + "." + cAliasPerm + "_CODIDE = " + cAliasIde + "." + IIF(cAliasIde == "SQB", "QB_DEPTO", "RCL_POSTO") + " "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_FILIDE = " + cAliasIde + "." + IIF(cAliasIde == "SQB", "QB_FILIAL", "RCL_FILIAL") + " "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_EMPIDE = '" + xEmpresa(cAliasIde) + "' "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_TIPO = '" + cTipo + "' "	
	cQuery+= "AND " + cAliasPerm + "." + IIF(cAliasPerm == "RBZ", "RBZ_CODUSR", "RBV_CODGRP") + " = '" + getUsrOrGrp:cText + "' "
	cQuery+= "AND " + cAliasPerm + ".D_E_L_E_T_ = ' ' "	
	cQuery+= "WHERE "
	cQuery+= " " + cAliasIde + ".D_E_L_E_T_ = ' '"

	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuery), cAlias,.T.,.T.)	

	                
	While !(cAlias)->(Eof())
		aCells:= Array(Len(aHeader) + 1)
		aCells[Len(aCells)]:= .F.
		aCells[1]:= GRID_PERMISSION[Val((cAlias)->COLBMP)]
		
		For nCount:= 2 to Len(aHeader)
			If Upper(aHeader[nCount, __AHEADER_CONTEXT__]) != "V"
				aCells[nCount]:= (cAlias)->(__ExecMacro(aHeader[nCount, __AHEADER_FIELD__]))
			Else
				IF !Empty(aHeader[nCount , __AHEADER_INITPAD__ ] )
					IF !CheckExecForm( __ExecMacro( " { || aCells[nCount] := " + aHeader[nCount , __AHEADER_INITPAD__ ] + " } " ) , .F. )
						aCells[nCount] := GetValType( aHeader[nCount, __AHEADER_TYPE__] , aHeader[nCount, __AHEADER_WIDTH__] )
					EndIf
				Else
					aCells[nCount] := GetValType( aHeader[nCount, __AHEADER_TYPE__] , aHeader[nCount, __AHEADER_WIDTH__] )
				EndIf
			EndIf
		Next
		
		oRows:Add(aCells)

		(cAlias)->(DBSkip())
	EndDo
Return oRows:ToArray()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  28/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnRevokeClick()
	If OrgGetTreeNodes() == NIL .AND.;
	   (fldPermissoes:nOption == TAB_ESTRUT_ORG)/* .OR.;
	    fldPermissoes:nOption == TAB_ESTRUT_COM)*/
		Return
	EndIf
	
	DO CASE
		CASE fldPermissoes:nOption == TAB_ESTRUT_ORG
			OrgTreeRevoke(@dbtVisOrg, .F.)				
		/*CASE fldPermissoes:nOption == TAB_ESTRUT_COM
			OrgTreeRevoke(@dbtVisCom, .F.)*/
		CASE fldPermissoes:nOption == TAB_DEPTO
			MnuRevokeClick(@ngdDepartamentos)
		/*CASE fldPermissoes:nOption == TAB_POSTO
			MnuRevokeClick(@ngdPostos)*/
	END CASE
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  28/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnGrantClick(lInherited)
	If OrgGetTreeNodes() == NIL .AND.;
	   (fldPermissoes:nOption == TAB_ESTRUT_ORG)/* .OR.;
	    fldPermissoes:nOption == TAB_ESTRUT_COM)*/
		Return
	EndIf
	
	If lInherited .AND.;
	   (fldPermissoes:nOption == TAB_DEPTO)/*  .OR.;
		fldPermissoes:nOption == TAB_POSTO)*/
		MsgStop(STR0039) //"Op็ใo disponํvel apenas para permissoes por estrutura!"
		Return
	EndIf

	DO CASE
		CASE fldPermissoes:nOption == TAB_ESTRUT_ORG
			OrgTreeGrant(@dbtVisOrg, lInherited)
		/*CASE fldPermissoes:nOption == TAB_ESTRUT_COM
			OrgTreeGrant(@dbtVisCom, lInherited)*/
		CASE fldPermissoes:nOption == TAB_DEPTO
			MnuGrantClick(@ngdDepartamentos)
		/*CASE fldPermissoes:nOption == TAB_POSTO
			MnuGrantClick(@ngdPostos)*/
	END CASE
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  28/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BtnDenyClick(lInherited)
	If OrgGetTreeNodes() == NIL .AND.;
	   (fldPermissoes:nOption == TAB_ESTRUT_ORG)/* .OR.;
	    fldPermissoes:nOption == TAB_ESTRUT_COM)*/
		Return
	EndIf
	
	If lInherited .AND.;
	   (fldPermissoes:nOption == TAB_DEPTO)/* .OR.;
		fldPermissoes:nOption == TAB_POSTO)*/
		MsgStop(STR0039) //"Op็ใo disponํvel apenas para permissoes por estrutura!"
		Return
	EndIf
	
	DO CASE
		CASE fldPermissoes:nOption == TAB_ESTRUT_ORG
			OrgTreeDeny(@dbtVisOrg, lInherited)
		/*CASE fldPermissoes:nOption == TAB_ESTRUT_COM
			OrgTreeDeny(@dbtVisCom, lInherited)*/
		CASE fldPermissoes:nOption == TAB_DEPTO
			MnuDenyClick(@ngdDepartamentos)
		/*CASE fldPermissoes:nOption == TAB_POSTO
			MnuDenyClick(@ngdPostos)*/
	END CASE
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SelectTreeRows(cAliasIde, aHeader, cTipo, cCodVisao, cDescVisao, nRecVisao)
	Local cQuery
	Local oRows:= ArrayList():New()
	Local oCells	
	Local nCount
	Local cAliasPerm := IIF(radTipo:nOption == 1, "RBZ", "RBV")
	Local cAlias := GetNextAlias()
	Local xValue
	
	cQuery:= "SELECT"
	cQuery+= " CASE WHEN " + cAliasPerm + "." + cAliasPerm + "_ACAO IS NULL THEN '1' ELSE " + cAliasPerm + "." + cAliasPerm + "_ACAO END AS COLBMP"
	
	For nCount:= 2 to Len(aHeader)
		If Upper(aHeader[nCount, __AHEADER_CONTEXT__]) != "V"
			cQuery+= ", RD4." + aHeader[nCount, __AHEADER_FIELD__]
		EndIf
	Next

	cQuery+= ", RD4.R_E_C_N_O_ "
	cQuery+= "FROM " + RetSqlName("RD4") + " RD4 "
	cQuery+= "INNER JOIN " + RetSqlName(cAliasIde) + " " + cAliasIde
	cQuery+= " ON RD4.RD4_EMPIDE = '" + xEmpresa(cAliasIde) + "' "
	cQuery+= "AND RD4.RD4_FILIDE = " + cAliasIde + "." + IIF(cAliasIde == "SQB", "QB_FILIAL", "RCL_FILIAL") + " "
	cQuery+= "AND RD4.RD4_CODIDE = " + cAliasIde + "." + IIF(cAliasIde == "SQB", "QB_DEPTO", "RCL_POSTO") + " "
	cQuery+= "LEFT OUTER JOIN " + RetSqlName(cAliasPerm) + " " + cAliasPerm
	cQuery+= " ON " + cAliasPerm + "." + cAliasPerm + "_CODIDE = " + cAliasIde + "." + IIF(cAliasIde == "SQB", "QB_DEPTO", "RCL_POSTO") + " "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_FILIDE = " + cAliasIde + "." + IIF(cAliasIde == "SQB", "QB_FILIAL", "RCL_FILIAL") + " "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_EMPIDE = '" + xEmpresa(cAliasIde) + "' "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_CODVIS = RD4.RD4_CODIGO "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_FILVIS = RD4.RD4_FILIAL "
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_EMPVIS = '" + xEmpresa("RD4") + "' "	
	cQuery+= "AND " + cAliasPerm + "." + cAliasPerm + "_TIPO = '" + cTipo + "' "	
	cQuery+= "AND " + cAliasPerm + "." + IIF(cAliasPerm == "RBZ", "RBZ_CODUSR", "RBV_CODGRP") + " = '" + getUsrOrGrp:cText + "' "
	cQuery+= "AND " + cAliasPerm + "." + "D_E_L_E_T_ = ' ' "
	cQuery+= "WHERE "
	cQuery+= " RD4.RD4_CODIGO = '" + cCodVisao + "' AND "	
	cQuery+= " RD4.D_E_L_E_T_ = ' ' AND "
	cQuery+= " " + cAliasIde + ".D_E_L_E_T_ = ' ' "
	cQuery+= "ORDER BY RD4_CHAVE"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN", TcGenQry(,,cQuery), cAlias,.T.,.T.)		
             
	While !(cAlias)->(Eof())	
		oCells:= HashTable():New()
		oCells:SetItem("COLBMP", TREE_PERMISSION[Val((cAlias)->COLBMP)])
		
		For nCount:= 2 to Len(aHeader)
			xValue:= NIL
			
			If Upper(aHeader[nCount, __AHEADER_CONTEXT__]) != "V"
				xValue:= (cAlias)->(__ExecMacro(aHeader[nCount, __AHEADER_FIELD__]))
			Else
				IF !Empty(aHeader[nCount , __AHEADER_INITPAD__ ] )
					CheckExecForm( __ExecMacro( " { || xValue := " + aHeader[nCount , __AHEADER_INITPAD__ ] + " } " ) , .F. )
				EndIf
			EndIf

			If xValue != NIL
				oCells:SetItem(aHeader[nCount, __AHEADER_FIELD__], xValue)
			Else
				oCells:SetItem(aHeader[nCount, __AHEADER_FIELD__], GetValType( aHeader[nCount, __AHEADER_TYPE__] , aHeader[nCount, __AHEADER_WIDTH__] ) )
			EndIf
		Next

		oCells:SetItem("RECNO", (cAlias)->R_E_C_N_O_)
		oRows:Add(oCells)

		(cAlias)->(DBSkip())	
	EndDo

Return BuildTree(oRows, cDescVisao, nRecVisao)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function BuildTree(oRows, cDescVisao, nRecVisao)
	Local cCodNode:= Replicate("0", GetSx3Cache("RD4_TREE", "X3_TAMANHO"))
	Local aNodeMaster:= CreateNewNode(	cCodNode,; 
										cCodNode,;
										cDescVisao,; 
										"NORMAS",; 
										nRecVisao)
	
	AddRowsRecursively(	@aNodeMaster[NODE_TREE],;
						@oRows,;
						"",;
						TREE_PERMISSION[REVOKE])
Return {aNodeMaster}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AddRowsRecursively(aNodes, oRows, cChave, cMasterResource)
	Local nCount
	Local cTempKey
	Local oChildNodes:= ArrayList():New()
	Local aNewNode
	Local cResouce
	Local cItem
	Local cPrompt
	
	For nCount:= oRows:GetCount() to 1 step -1		  
		cTempKey:= AllTrim(oRows:GetItem(nCount):GetItem("RD4_CHAVE"))
		
		If SubStr(cTempKey, 1, Len(cTempKey) - 3) == cChave
			oChildNodes:Add(oRows:GetItem(nCount))
			oRows:RemoveAt(nCount)
		EndIf	
	Next
	
	For nCount:= 1 to oChildNodes:GetCount()
		oRow:= oChildNodes:GetItem(nCount)
	
		cItem:= oRow:GetItem("RD4_ITEM")
		cPrompt:= PadR(cItem + " - " + oRow:GetItem("RD4_DESC"),  NODE_DESC_SIZE )
		cResouce:= oRow:GetItem("COLBMP")
		
		If (;
				cMasterResource == TREE_PERMISSION[MASTER_GRANT] .AND.;
			   (cResouce == TREE_PERMISSION[REVOKE] .OR.;
			    cResouce == TREE_PERMISSION[GRANT] .OR.;
			    cResouce == TREE_PERMISSION[MASTER_GRANT]	);
		    )
			cResouce:= PERMISSION[CHILD_GRANT]
		ElseIf (cMasterResource == TREE_PERMISSION[MASTER_DENY])
			cResouce:= PERMISSION[CHILD_DENY]
		EndIf
	

		aNewNode:= CreateNewNode(	cItem,; 
									oRow:GetItem("RD4_TREE"),;
									cPrompt,; 
									cResouce,;
									oRow:GetItem("RECNO"),;
									oRow)
									
		If cResouce == PERMISSION[MASTER_GRANT] .OR.;
		   cResouce == PERMISSION[MASTER_DENY]
			cMasterResource := cResouce
		EndIf

		AddRowsRecursively(	@aNewNode[NODE_TREE],;
							@oRows,;
							AllTrim(oChildNodes:GetItem(nCount):GetItem("RD4_CHAVE")),;
							cMasterResource)

		AAdd(aNodes, aNewNode)
	Next	
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณRogerio Ribeiro     บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function CreateNewNode(	cInferior	,;
								cSuperior	,;
								cPrompt		,;
								cResource	,;
								nRecno		,;
								oRow		;
						  )
	Local aNode := Array(NODE_ELEMENTS)
	Default cSuperior:= cInferior

	aNode[ NODE_INFERIOR 	]	:= cInferior
	aNode[ NODE_SUPERIOR 	]	:= cSuperior
	aNode[ NODE_PROMPT   	]	:= cPrompt
	aNode[ NODE_ACOLS	 	]	:= oRow
	aNode[ NODE_ACTIVE   	]	:= .T.
	aNode[ NODE_TREE     	]	:= {}
	aNode[ NODE_SEQ			]	:= ""
	aNode[ NODE_RESOURCE1	]	:= cResource
	aNode[ NODE_RESOURCE2	]	:= cResource
	aNode[ NODE_RECNO		] 	:= nRecno
Return aNode



