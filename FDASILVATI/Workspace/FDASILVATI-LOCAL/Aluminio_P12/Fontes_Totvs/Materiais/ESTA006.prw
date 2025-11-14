#Include "Protheus.ch"
#INCLUDE "ESTA006.ch"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTXDEF.CH"

Static cAliasTMP	:= GetNextAlias()                 
Static cArquivo	:= "" 
//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA006()
Compensações e Ajustes Locais
@author miguel.santos
@since 09/09/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTA006()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("INF")
oBrowse:SetDescription(STR0001) //'Compensações e Ajustes Locais'

//Legendas
oBrowse:AddLegend("INF->INF_SITUAC == '00' "	,"WHITE"	,"Em Elaboração")	// "Em Elaboração"
oBrowse:AddLegend("INF->INF_SITUAC == '01' "	,"VIOLET"	,"Em Definição de Itens")	// "Em Definição de Itens"
oBrowse:AddLegend("INF->INF_SITUAC == '02' "	,"BLUE"	,"Em Definição de Contagens")	// "Em Definição de Contagens"
oBrowse:AddLegend("INF->INF_SITUAC == '03' "	,"GREEN"	,"Execução")	// "Execução"
oBrowse:AddLegend("INF->INF_SITUAC == '04' "	,"YELLOW"	,"Em Apuração")	// "Em Apuração"
oBrowse:AddLegend("INF->INF_SITUAC == '05' "	,"RED"		,"Finalizado")	// "Finalizado"
oBrowse:AddLegend("INF->INF_SITUAC == '06' "	,"BLACK"	,"Cancelado")	// "Cancelado"

oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author miguel.santos
@since 09/09/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina:={}

ADD OPTION aRotina TITLE "Compensação" ACTION "A006CompAj" 	OPERATION MODEL_OPERATION_VIEW	ACCESS 0 	//-- Pesquisar

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} A006CompAj()
Abre tela de compensação
@author Leonardo Quintania
@since 28/03/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function A006CompAj()

Local oDlg			:= NIL
Local oSize 		:= FwDefSize():New(.T.)
Local oPanelUP	:= NIL
Local oPanelMeio	:= NIL
Local oBrwPrd		:= NIL
Local oFWLayer	:= NIL

Local aCoors		:= FWGetDialogSize( oMainWnd )
Local aFolders	:= {"Sobras/Faltas","Compensações"}
Local aButtons	:= {}

Local bOk			:= {|| lConfirmou:= A006CrgComp(oBrwFaltas,oBrwSobras,oBrwComp) }
Local bOkDev		:= {|| lConfirmDev:= A006DevComp(oBrwFaltas,oBrwSobras,oBrwComp) }

Local cFilter		:= ""

Local lConfirmou	:= .F.

Private cCadastro	:= ""

If INF->INF_SITUAC == DEF_SAPUR 

	Define MsDialog oDlg Title cCadastro From oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] Pixel
	
	oSize:AddObject("UP"	  , 100, 10, .T., .T.) 		// Totalmente dimensionavel
	oSize:AddObject("MEIO" , 100, 35, .T., .T.) 		// Totalmente dimensionavel
	oSize:AddObject("DOWN" , 100, 55, .T., .T.) 		// Totalmente dimensionavel
	
	oSize:lProp 	 	:= .T. 							// Proporcional
	oSize:aMargins 	:= {3, 3, 3, 3}					// Espaco ao lado dos objetos 0, entre eles 3 
	oSize:Process() 
	
	@ oSize:GetDimension("UP","LININI"),oSize:GetDimension("UP","COLINI") ;
		MSPANEL oPanelUP PROMPT "" SIZE oSize:GetDimension("UP","XSIZE"),oSize:GetDimension( "UP","YSIZE") OF oDlg
	
	oMaster := MsMGet():New("INF",INF->(Recno()),2,,,,{"INF_CODINV","INF_DTREFE","INF_CPLANO"},{0,0,0,0},,3,,,,oPanelUP)
	oMaster:oBox:align := CONTROL_ALIGN_ALLCLIENT
	
	@ oSize:GetDimension("MEIO","LININI"),oSize:GetDimension("MEIO","COLINI") ;
		MSPANEL oPanelMeio PROMPT "" SIZE oSize:GetDimension("MEIO","XSIZE"),oSize:GetDimension( "MEIO","YSIZE") OF oDlg
	
	oBrwPrd:= A006CriaTmp(INF->INF_CODINV,oPanelMeio) //-- Tabela criada dinamicamente conforme INB e INH
	
	@ oSize:GetDimension("DOWN","LININI"),oSize:GetDimension("DOWN","COLINI") ;
		MSPANEL oPanelDown PROMPT "" SIZE oSize:GetDimension("DOWN","XSIZE"),oSize:GetDimension( "DOWN","YSIZE") OF oDlg
	
	oFolder := TFolder():New(,,aFolders,aFolders,oPanelDown,,,,.T.,.T.,,)
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT
	
	oSize2 := FwDefSize():New(.T.)
	oSize2:aWorkArea := oSize:GetNewCallArea("DOWN") 
	oSize2:AddObject("SOBRA" , 50, 100, .T., .T.) 		// Totalmente dimensionavel
	oSize2:AddObject("FALTA" , 50, 100, .T., .T.) 		// Totalmente dimensionavel
	
	oSize2:lLateral 	:= .T.            //Calculo em Lateral
	oSize2:lProp 	 	:= .T. 			// Proporcional
	oSize2:aMargins 	:= {3, 3, 3, 15}	// Espaco ao lado dos objetos 0, entre eles 3 
	oSize2:Process() 
	
	@ oSize2:GetDimension("SOBRA","LININI"),oSize2:GetDimension("SOBRA","COLINI") ;
		MSPANEL oPanelS PROMPT "" SIZE oSize2:GetDimension("SOBRA","XSIZE"),oSize2:GetDimension( "SOBRA","YSIZE") OF oFolder:aDialogs[1]
	
	//-- Browser de sobras
	DEFINE FWBROWSE oBrwSobras  DATA TABLE ALIAS "INB" DESCRIPTION "Sobras" NO CONFIG  NO REPORT NO LOCATE FILTER OF oPanelS
	ADD COLUMN oColumn DATA &( '{ || INB_FILORI }' ) TITLE "Filial Origem"SIZE TamSX3("INB_FILORI")[1] PICTURE PesqPict("INB","INB_FILORI") READVAR "M->INB_FILORI" OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_LOCAL  }' ) TITLE "Local"  		SIZE TamSX3("INB_LOCAL") [1] PICTURE PesqPict("INB","INB_LOCAL")  READVAR "M->INB_LOCAL"  OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_LOCALI }' ) TITLE "Endereço"		SIZE TamSX3("INB_LOCALI")[1] PICTURE PesqPict("INB","INB_LOCALI") READVAR "M->INB_LOCALI" OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_NSERIE }' ) TITLE "Num.Serie"		SIZE TamSX3("INB_NSERIE")[1] PICTURE PesqPict("INB","INB_NSERIE") READVAR "M->INB_NSERIE" OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_LOTECT }' ) TITLE "Lote" 			SIZE TamSX3("INB_LOTECT")[1] PICTURE PesqPict("INB","INB_LOTECT") READVAR "M->INB_LOTECT" OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_NUMLOT }' ) TITLE "Sub.Lote" 		SIZE TamSX3("INB_NUMLOT")[1] PICTURE PesqPict("INB","INB_NUMLOT") READVAR "M->INB_NUMLOT" OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_QUANT  }' ) TITLE "Quantidade" 	SIZE TamSX3("INB_QUANT") [1] PICTURE PesqPict("INB","INB_QUANT")  READVAR "M->INB_QUANT"  OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_SALDO  }' ) TITLE "Saldo"		 	SIZE TamSX3("INB_SALDO") [1] PICTURE PesqPict("INB","INB_SALDO")  READVAR "M->INB_SALDO"  OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || INB_CUSTO  }' ) TITLE "Custo" 		SIZE TamSX3("INB_CUSTO") [1] PICTURE PesqPict("INB","INB_CUSTO")  READVAR "M->INB_CUSTO"  OF oBrwSobras
	ADD COLUMN oColumn DATA &( '{ || RECNO() }' ) TITLE "RECNO" 		SIZE 3 READVAR "M->Recno()" OF oBrwSobras
	
	//oBrwSobras:SetFilterDefault( "INB_SALDO > 0")
	//oBrwSobras:AddFilter( "INB_SALDO > 0","INB_SALDO > 0")
	
	//-- Relacionamento entre os Browses
	oRelation:= FWBrwRelation():New()
	oRelation:AddRelation( oBrwPrd, oBrwSobras, { { 'INB_CODINV' , INF->INF_CODINV  },{ 'INB_CODPRO' , 'IN4_CODPRO'  } } )
	oRelation:Activate()
	
	//Adiciona ao filtro padrão somente linhas com saldo
	cFilter := "INB_CODINV==INF->INF_CODINV .And. INB_CODPRO==IN4_CODPRO .And. INB_SALDO > 0"
	oBrwSobras:SetFilterDefault(cfilter)
	
	oBrwSobras:Activate()
	
	@ oSize2:GetDimension("FALTA","LININI"),oSize2:GetDimension("FALTA","COLINI") ;
		MSPANEL oPanelF PROMPT "" SIZE oSize2:GetDimension("FALTA","XSIZE"),oSize2:GetDimension( "FALTA","YSIZE") OF oFolder:aDialogs[1]
	
	//-- Browser de faltas
	DEFINE FWBROWSE oBrwFaltas DATA TABLE ALIAS "INH" DESCRIPTION "Faltas" NO CONFIG  NO REPORT NO LOCATE FILTER OF oPanelF
	ADD COLUMN oColumn DATA &( '{ || INH_FILORI }' ) TITLE "Filial" 		SIZE TamSX3("INH_FILORI")[1] PICTURE PesqPict("INH","INH_FILORI") READVAR "M->INH_FILORI" OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_LOCAL  }' ) TITLE "Local"  		SIZE TamSX3("INH_LOCAL") [1] PICTURE PesqPict("INH","INH_LOCAL")  READVAR "M->INH_LOCAL"  OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_LOCALI }' ) TITLE "Endereço"		SIZE TamSX3("INH_LOCALI")[1] PICTURE PesqPict("INH","INH_LOCALI") READVAR "M->INH_LOCALI" OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_NSERIE }' ) TITLE "Num.Serie"		SIZE TamSX3("INH_NSERIE")[1] PICTURE PesqPict("INH","INH_NSERIE") READVAR "M->INH_NSERIE" OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_LOTECT }' ) TITLE "Lote" 			SIZE TamSX3("INH_LOTECT")[1] PICTURE PesqPict("INH","INH_LOTECT") READVAR "M->INH_LOTECT" OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_NUMLOT }' ) TITLE "Sub.Lote" 		SIZE TamSX3("INH_NUMLOT")[1] PICTURE PesqPict("INH","INH_NUMLOT") READVAR "M->INH_NUMLOT" OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_QUANT  }' ) TITLE "Quantidade" 	SIZE TamSX3("INH_QUANT") [1] PICTURE PesqPict("INH","INH_QUANT")  READVAR "M->INH_QUANT"  OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_SALDO  }' ) TITLE "Saldo" 		SIZE TamSX3("INH_SALDO") [1] PICTURE PesqPict("INH","INH_SALDO")  READVAR "M->INH_SALDO"  OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || INH_CUSTO  }' ) TITLE "Custo" 		SIZE TamSX3("INH_CUSTO") [1] PICTURE PesqPict("INH","INH_CUSTO")  READVAR "M->INH_CUSTO"  OF oBrwFaltas
	ADD COLUMN oColumn DATA &( '{ || RECNO() }' ) TITLE "RECNO" 		SIZE 3 READVAR "M->Recno()" OF oBrwFaltas
	
	//oBrwFaltas:SetFilterDefault( "INH_SALDO > 0")
	
	//-- Relacionamento entre os Browses
	oRelation:= FWBrwRelation():New()
	oRelation:AddRelation( oBrwPrd, oBrwFaltas, { { 'INH_CODINV' , INF->INF_CODINV  },{ 'INH_CODPRO' , 'IN4_CODPRO'  } } )
	oRelation:Activate()
	
	//Adiciona ao filtro padrão somente linhas com saldo
	cFilter := "INH_CODINV==INF->INF_CODINV .And. INH_CODPRO==IN4_CODPRO .And. INH_SALDO > 0"
	oBrwFaltas:SetFilterDefault(cfilter)
	
	oBrwFaltas:Activate()
	
	//-- Browser de compensações
	DEFINE FWBROWSE oBrwComp  DATA TABLE ALIAS "IN6" DESCRIPTION "Produtos" NO CONFIG  NO REPORT NO LOCATE FILTER OF oFolder:aDialogs[2]
	ADD COLUMN oColumn DATA &( '{ || IN6_CODPRO }' ) TITLE "Produto" 		SIZE TamSX3("IN6_CODPRO")[1] READVAR "M->IN6_CODPRO" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_FILORI }' ) TITLE "Fil. Origem" 	SIZE TamSX3("IN6_FILORI")[1] READVAR "M->IN6_FILORI" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_LOCORI }' ) TITLE "Local Origem" SIZE TamSX3("IN6_LOCORI")[1] READVAR "M->IN6_LOCORI" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_ENDORI }' ) TITLE "End. Origem" 	SIZE TamSX3("IN6_ENDORI")[1] READVAR "M->IN6_ENDORI" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_LOTORI }' ) TITLE "Lote Origem" 	SIZE TamSX3("IN6_LOTORI")[1] READVAR "M->IN6_LOTORI" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_NTORIG }' ) TITLE "SubLote Orig" SIZE TamSX3("IN6_NTORIG")[1] READVAR "M->IN6_NTORIG" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_NSEORI }' ) TITLE "Num.Ser Orig" SIZE TamSX3("IN6_NSEORI")[1] READVAR "M->IN6_NSEORI" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_FILDES }' ) TITLE "Filial Dest." SIZE TamSX3("IN6_FILDES")[1] READVAR "M->IN6_FILDES" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_LOCDES }' ) TITLE "Local Dest." 	SIZE TamSX3("IN6_LOCDES")[1] READVAR "M->IN6_LOCDES" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_ENDDES }' ) TITLE "Ender. Dest." SIZE TamSX3("IN6_ENDDES")[1] READVAR "M->IN6_ENDDES" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_LOTDES }' ) TITLE "Lote Dest." 	SIZE TamSX3("IN6_LOTDES")[1] READVAR "M->IN6_LOTDES" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_NLTDES }' ) TITLE "SubLote Dest."SIZE TamSX3("IN6_NLTDES")[1] READVAR "M->IN6_NLTDES" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_NSEDES }' ) TITLE "Num. Serie" 	SIZE TamSX3("IN6_NSEDES")[1] READVAR "M->IN6_NSEDES" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_QUANTI }' ) TITLE "Quantidade" 	SIZE TamSX3("IN6_QUANTI")[1] PICTURE PesqPict("IN6","IN6_QUANTI")  READVAR "M->IN6_QUANTI" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_SRVWMS }' ) TITLE "Serv. WMS" 	SIZE TamSX3("IN6_SRVWMS")[1] READVAR "M->IN6_SRVWMS" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_RECINB }' ) TITLE "RECNO SOBRA" 	SIZE TamSX3("IN6_RECINB")[1] READVAR "M->IN6_RECINB" OF oBrwComp
	ADD COLUMN oColumn DATA &( '{ || IN6_RECINH }' ) TITLE "RECNO FALTA" 	SIZE TamSX3("IN6_RECINH")[1] READVAR "M->IN6_RECINH" OF oBrwComp
	
	oBrwComp:Activate()
	
	//-- Relacionamento entre os Browses
	oRelation:= FWBrwRelation():New()
	oRelation:AddRelation( oBrwPrd, oBrwComp,  { { 'IN6_CODINV' , INF->INF_CODINV } ,{ 'IN6_CODPRO' , 'IN4_CODPRO'  } } )
	oRelation:Activate()
	
	// Posicionar no Plano
	IN1->(DbSetOrder(2))
	IN1->(DBSeek(xFilial("IN1")+INF->INF_CPLANO))
	
	If IN1->IN1_SUGCOM
		 A006CompAt(INF->INF_CODINV)
	EndIf
	
	AADD( aButtons, {"HISTORIC", bOk , "Gerar Compensação", "Gerar Compensação" , {|| .T.}} )
	AADD( aButtons, {"HISTORIC", bOkDEV , "Estornar Compensação", "Estornar Compensação" , {|| .T.}} )
	
	Activate MsDialog oDlg ON INIT (EnchoiceBar(oDlg,{||lOk:=.T.,oDlg:End()},{||oDlg:End()},           ,@aButtons,,,.F.,.F.,.F.,.F.,.F.)) CENTERED
	
	(cAliasTMP)->(dbCloseArea())
	fErase(cArquivo+".*") 

Else
	Help( ,, 'A006CompAj',, "A compensação só é permitida para inventários em apuração." , 1, 0 )
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A006CriaTmp()

@since  07/03/2016
@version 11.8

/*/
//-------------------------------------------------------------------	
Static Function A006CriaTmp(cInvent,oPanelMeio)

Local oBrwPrd		:= NIL
Local aArqTmp		:= {}
Local aColumns	:= {}

Local cQuery		:= ""

Local nX			:= 0

Local lRet 		:= .T.

aArqTmp:= {}
AADD(aArqTmp,{"IN4_CODPRO"	,"C", TamSX3("IN4_CODPRO")[1], 0})
AADD(aArqTmp,{"B1_DESC"		,"C", TamSX3("B1_DESC")   [1], 0})
AADD(aArqTmp,{"IN4_SOBRAQ"	,"N", TamSX3("IN4_SOBRAQ")[1], TamSX3("IN4_SOBRAQ") [2]})     
AADD(aArqTmp,{"IN4_SOBRAC"	,"N", TamSX3("IN4_SOBRAC")[1], TamSX3("IN4_SOBRAC") [2]})
AADD(aArqTmp,{"IN4_FALTAQ"	,"N", TamSX3("IN4_FALTAQ")[1], TamSX3("IN4_FALTAQ") [2]})
AADD(aArqTmp,{"IN4_FALTAC"	,"N", TamSX3("IN4_FALTAC")[1], TamSX3("IN4_FALTAC") [2]})
AADD(aArqTmp,{"IN4_DIVERG"	,"N", TamSX3("IN4_DIVERG")[1], TamSX3("IN4_DIVERG") [2]})     
AADD(aArqTmp,{"IN4_DIVERC"	,"N", TamSX3("IN4_DIVERC")[1], TamSX3("IN4_DIVERC") [2]})

For nX := 1 To Len(aArqTmp)
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aArqTmp[nX][1]+"}") )
	aColumns[Len(aColumns)]:SetTitle(RetTitle(aArqTmp[nX][1])) 
	aColumns[Len(aColumns)]:SetSize(aArqTmp[nX][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aArqTmp[nX][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict(FWTabPref(aArqTmp[nX][1],3),aArqTmp[nX][1])) 
Next nX 

cQuery := 	" SELECT "
cQuery += 	"   IN4_CODPRO, "
cQuery += 	"   B1_DESC, "
cQuery += 	"   ISNULL(SUM(IN4_SOBRAQ),0) IN4_SOBRAQ, "
cQuery += 	"   ISNULL(SUM(IN4_SOBRAC),0) IN4_SOBRAC, "
cQuery += 	"   ISNULL(SUM(IN4_FALTAQ),0) IN4_FALTAQ, "
cQuery += 	"   ISNULL(SUM(IN4_FALTAC),0) IN4_FALTAC, "
cQuery += 	"   ISNULL(SUM(IN4_DIVERG),0) IN4_DIVERG, "
cQuery += 	"   ISNULL(SUM(IN4_DIVERC),0) IN4_DIVERC "
cQuery += 	"   FROM " + RetSqlName('IN4') + "  IN4 "
cQuery += 	"  LEFT JOIN " + RetSqlName('INH') + "  INH "
cQuery += 	"     ON INH.INH_CODPRO = IN4.IN4_CODPRO "
cQuery += 	"     AND INH.D_E_L_E_T_ = '' "
cQuery += 	"     AND INH.INH_CODINV = '"+cInvent+"' "
cQuery += 	"     AND INH.INH_LOCAL = IN4.IN4_LOCAL "
cQuery += 	"     AND INH.INH_LOCALI = IN4.IN4_LOCALI "
cQuery += 	"     AND INH.INH_NSERIE = IN4.IN4_NUMSER "
cQuery += 	"     AND INH.INH_LOTECT = IN4.IN4_LOTECT "
cQuery += 	"     AND INH.INH_NUMLOT = IN4.IN4_NUMLOT "
cQuery += 	"   LEFT JOIN " + RetSqlName('INB') + "  INB "
cQuery += 	"     ON INB.INB_CODPRO = IN4.IN4_CODPRO "
cQuery += 	"     AND INB.D_E_L_E_T_ = '' "
cQuery += 	"     AND INB.INB_CODINV = '"+cInvent+"' "
cQuery += 	"     AND INB.INB_LOCAL = IN4.IN4_LOCAL "
cQuery += 	"     AND INB.INB_LOCALI = IN4.IN4_LOCALI "
cQuery += 	"     AND INB.INB_NSERIE = IN4.IN4_NUMSER "
cQuery += 	"     AND INB.INB_LOTECT = IN4.IN4_LOTECT "
cQuery += 	"     AND INB.INB_NUMLOT = IN4.IN4_NUMLOT "
cQuery += 	"   INNER JOIN " + RetSqlName('SB1') + " SB1 "
cQuery += 	"     ON SB1.B1_COD = IN4.IN4_CODPRO " 
cQuery += 	"     AND SB1.D_E_L_E_T_ = '' "
cQuery += 	"  WHERE IN4.D_E_L_E_T_ = '' AND (IN4_DIVERG <> 0 OR IN4_DIVERC <> 0) AND IN4.IN4_CODINV = '"+cInvent+"' "
cQuery += 	" GROUP BY IN4.IN4_CODPRO,B1_DESC "

cQuery := ChangeQuery(cQuery)
cArquivo := CriaTrab(aArqTmp,.T.)

dbUseArea(.T.,,cArquivo,cAliasTMP,.F.,.F.)
SQLToTrb(cQuery,aArqTmp,cAliasTMP)
cChave := "IN4_CODPRO"
Index on &(cChave) To &cArquivo 

//-- Browser de produtos
DEFINE FWBROWSE oBrwPrd  DATA TABLE ALIAS cAliasTMP DESCRIPTION "Produtos Inventariados" NO CONFIG  NO REPORT NO LOCATE FILTER OF oPanelMeio
oBrwPrd:SetColumns(aColumns)
oBrwPrd:Activate()

Return oBrwPrd

//-------------------------------------------------------------------
/*/{Protheus.doc} A006CompAt()

@since  07/03/2016
@version 11.8

/*/
//-------------------------------------------------------------------	
Static Function A006CompAt(cInvent)
Local cAliasINB	:= GetNextAlias()
Local cAliasINH	:= GetNextAlias()

Local nSobra		:= 0
Local nFalta		:= 0

If !IN6->(dbSeek(xFilial("IN6")+cInvent))
	// Criando a tabela temporária de Sobra
	cQuery := 	" SELECT * FROM "+ RetSqlName('INB')
	cQuery += " WHERE INB_FILIAL ='" + xFilial("INB") + "'"
	cQuery += " AND INB_CODINV = '" + cInvent + "' "
	cQuery += " AND D_E_L_E_T_ = ' '
	cQuery += " ORDER BY INB_CODPRO,INB_LOCAL,INB_LOCALI,INB_NSERIE,INB_LOTECT,INB_NUMLOT,INB_QUANT"
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasINB, .T., .T. )

	
	While (cAliasINB)->(!(EoF())) //-- Sobras
		nSobra:= (cAliasINB)->INB_QUANT
						
		// Criando a tabela temporária de Falta
		cQuery := 	" SELECT * FROM " + RetSqlName('INH')
		cQuery += " WHERE INH_FILIAL ='" + xFilial("INH")+ "'"
		cQuery += " AND INH_CODINV = '" + cInvent + "' "
		cQuery += " AND INH_CODPRO = '" + (cAliasINB)->INB_CODPRO + "' "
		If !IN1->IN1_COMPLO //-- Compensações Entre Lotes 
			cQuery += " AND INH_LOTECT = '" + (cAliasINB)->INB_LOTECT + "' "
			cQuery += " AND INH_NUMLOT = '" + (cAliasINB)->INB_NUMLOT + "' "
		EndIf
		cQuery += " AND D_E_L_E_T_ = '' 
		cQuery += " ORDER BY INH_CODPRO,INH_LOCAL,INH_LOCALI,INH_NSERIE,INH_LOTECT,INH_NUMLOT,INH_QUANT"
		
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasINH, .T., .T. )
		
		While (cAliasINH)->(!(EoF())) //-- Faltas
			nFalta := (cAliasINH)->INH_QUANT
			If nSobra > 0
				RecLock("IN6",.T.)
				IN6->IN6_FILIAL	:= xFilial("IN6")
				IN6->IN6_FILORI	:= (cAliasINB)->INB_FILIAL
				IN6->IN6_LOCORI	:= (cAliasINB)->INB_LOCAL
				IN6->IN6_ENDORI	:= (cAliasINB)->INB_LOCALI
				IN6->IN6_LOTORI	:= (cAliasINB)->INB_LOTECT
				IN6->IN6_NTORIG	:= (cAliasINB)->INB_NUMLOT
				IN6->IN6_NSEORI	:= (cAliasINB)->INB_NSERIE
				IN6->IN6_FILDES	:= (cAliasINH)->INH_FILIAL
				IN6->IN6_LOCDES	:= (cAliasINH)->INH_LOCAL
				IN6->IN6_ENDDES	:= (cAliasINH)->INH_LOCALI
				IN6->IN6_LOTDES	:= (cAliasINH)->INH_LOTECT
				IN6->IN6_NSEDES	:= (cAliasINH)->INH_NSERIE
				IN6->IN6_CODPRO	:= (cAliasINH)->INH_CODPRO
				IN6->IN6_CODINV	:= (cAliasINH)->INH_CODINV
				IN6->IN6_DTREFE	:= INF->INF_DTREFE
				IN6->IN6_QUANTI 	:= Min(nSobra,nFalta)						
				IN6->(MsUnlock())
				//-- Subtrair a compensação da Sobra
				nSobra := nSobra - IN6->IN6_QUANTI
				//-- Subtrair a compensação da Falta
				nFalta := nFalta - IN6->IN6_QUANTI
				
				//-- Atualiza tabela de sobra
				INB->(dbGoto((cAliasINB)->R_E_C_N_O_))
				RecLock("INB",.F.)
				INB->INB_SALDO := nSobra
				INB->(MsUnlock())
				
				//-- Atualiza tabela de faltas
				INH->(dbGoto((cAliasINH)->R_E_C_N_O_))
				RecLock("INH",.F.)
				INH->INH_SALDO := nFalta
				INH->(MsUnlock())
			EndIf
			(cAliasINH)->(DbSkip())
		EndDo
		(cAliasINH)->(dbCloseArea())
		(cAliasINB)->(DbSkip())
	EndDo
	(cAliasINB)->(dbCloseArea())
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A006CrgComp
Realiza carga da aba de compensações.

@author jose.eulalio
@since  18/05/2016
@version 11.80
@return Nil
/*/
//-------------------------------------------------------------------
Static Function A006CrgComp(oBrwFaltas,oBrwSobras,oBrwComp)
Local lRet 		:= .T.
Local nSobra		:= 0
Local nFalta		:= 0
Local aAreaIN1	:= IN1->(GetArea())

//Verifica se permite compensação entre lotes distintos
IN1->(DbSetOrder(2))
If IN1->(DbSeek(xFilial("IN1") + INF->INF_CPLANO))
	If IN1->IN1_COMPLO .And. INB->(INB_LOTECT+INB_NUMLOT) == INH->(INH_LOTECT+INH_NUMLOT)
		Help( ,, 'A006CgCp02',, "Este inventário não permite compensação entre lotes." , 1, 0 )
		lRet := .F.
	EndIf
EndIf

//Realiza carga nas Compensações
If lRet
	RecLock("IN6",.T.)
	
	nSobra	:= INB->INB_SALDO
	nFalta	:= INH->INH_SALDO
	
	//info base
	IN6->IN6_CODPRO	:= INH->INH_CODPRO
	IN6->IN6_CODINV	:= INH->INH_CODINV
	IN6->IN6_DTREFE	:= INF->INF_DTREFE
	IN6->IN6_QUANTI	:= Min(nSobra,nFalta)
		
	//Info origem
	IN6->IN6_FILORI	:= INB->INB_FILIAL
	IN6->IN6_LOCORI	:= INB->INB_LOCAL
	IN6->IN6_ENDORI	:= INB->INB_LOCALI
	IN6->IN6_LOTORI	:= INB->INB_LOTECT
	IN6->IN6_NTORIG	:= INB->INB_NUMLOT
	IN6->IN6_NSEORI	:= INB->INB_NSERIE
	IN6->IN6_RECINB	:= INB->(Recno())
	
	//info destino
	IN6->IN6_FILDES	:= INH->INH_FILIAL
	IN6->IN6_LOCDES	:= INH->INH_LOCAL
	IN6->IN6_ENDDES	:= INH->INH_LOCALI
	IN6->IN6_LOTDES	:= INH->INH_LOTECT
	IN6->IN6_NLTDES	:= INH->INH_NUMLOT
	IN6->IN6_NSEDES	:= INH->INH_NSERIE
	IN6->IN6_RECINH	:= INH->(Recno())
	IN6->(MsUnlock())
	
	//-- Subtrair a compensação da Sobra
	nSobra := nSobra - IN6->IN6_QUANTI
	//-- Subtrair a compensação da Falta
	nFalta := nFalta - IN6->IN6_QUANTI
	
	//-- Atualiza quantidade e custo da sobra
	RecLock("INB",.F.)
	INB->INB_SALDO := nSobra
	INB->INB_CUSTO := nSobra * INB->INB_CM1
	INB->(MsUnlock())
			
	//-- Atualiza quantidade e custo da falta
	RecLock("INH",.F.)
	INH->INH_SALDO := nFalta
	INH->INH_CUSTO := nFalta * INH->INH_CM1
	INH->(MsUnlock())
	
	//-- Atualiza contagens Online conforme o que foi compensado - Sobras
	IN4->(DbSetOrder(5)) //IN4_FILIAL+IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT
	If IN4->(DbSeek(xFilial("IN4")+INB->(INB_CODINV+INB_CODPRO+INB_LOCAL+INB_LOCALI+INB_NSERIE+INB_LOTECT+INB_NUMLOT)))
		While !(IN4->(Eof())) .And. IN4->(IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT) ==;
										INB->(INB_CODINV+INB_CODPRO+INB_LOCAL+INB_LOCALI+INB_NSERIE+INB_LOTECT+INB_NUMLOT)
			RecLock("IN4",.F.)
			IN4->IN4_DIVERG	:= IN4->IN4_DIVERG - nSobra
			IN4->IN4_DIVERC	:= IN4->IN4_DIVERG * INB->INB_CM1
			IN4->IN4_SOBRAQ	:= nSobra
			IN4->IN4_SOBRAC	:= nSobra * INB->INB_CM1
			IN4->(MsUnlock())
			IN4->(DbSkip())
		EndDo
	EndIf
	
	aChavNivel := {}
	AADD(aChavNivel,{'IN4_CODPRO'	,INB->INB_CODPRO	})//Nível 1
	AADD(aChavNivel,{'IN4_LOCAL'	,INB->INB_LOCAL	})//Nível 2
	AADD(aChavNivel,{'IN4_LOCALI'	,INB->INB_LOCALI	})//Nível 3
	AADD(aChavNivel,{'IN4_NUMSER'	,INB->INB_NSERIE	})//Nível 3
	AADD(aChavNivel,{'IN4_LOTECT'	,INB->INB_LOTECT	})//Nível 4
	AADD(aChavNivel,{'IN4_NUMLOT'	,INB->INB_NUMLOT	})//Nível 4
	
	EstAtuSF(AllTrim(INB->INB_CODINV),aChavNivel)
		
	//-- Atualiza contagens Online conforme o que foi compensado - Faltas
	IN4->(DbSetOrder(5)) //IN4_FILIAL+IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT
	If IN4->(DbSeek(xFilial("IN4")+INH->(INH_CODINV+INH_CODPRO+INH_LOCAL+INH_LOCALI+INH_NSERIE+INH_LOTECT+INH_NUMLOT)))
		While !(IN4->(Eof())) .And. IN4->(IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT) ==;
										INH->(INH_CODINV+INH_CODPRO+INH_LOCAL+INH_LOCALI+INH_NSERIE+INH_LOTECT+INH_NUMLOT)
			RecLock("IN4",.F.)
			IN4->IN4_DIVERG	:= IN4->IN4_DIVERG + nFalta
			IN4->IN4_DIVERC	:= IN4->IN4_DIVERG * INH->INH_CM1
			IN4->IN4_FALTAQ	:= nFalta
			IN4->IN4_FALTAC	:= nFalta * INH->INH_CM1
			IN4->(MsUnlock())
			IN4->(DbSkip())
		EndDo
	EndIf
	
	aChavNivel := {}
	AADD(aChavNivel,{'IN4_CODPRO'	,INH->INH_CODPRO	})//Nível 1
	AADD(aChavNivel,{'IN4_LOCAL'	,INH->INH_LOCAL	})//Nível 2
	AADD(aChavNivel,{'IN4_LOCALI'	,INH->INH_LOCALI	})//Nível 3
	AADD(aChavNivel,{'IN4_NUMSER'	,INH->INH_NSERIE	})//Nível 3
	AADD(aChavNivel,{'IN4_LOTECT'	,INH->INH_LOTECT	})//Nível 4
	AADD(aChavNivel,{'IN4_NUMLOT'	,INH->INH_NUMLOT	})//Nível 4
	
	EstAtuSF(AllTrim(INB->INB_CODINV),aChavNivel)
	MsgInfo("Compensação gerada com sucesso.","COMPSUCESS")

EndIf

oBrwFaltas:ExecuteFilter(.T.)
oBrwSobras:ExecuteFilter(.T.)
oBrwFaltas:Refresh(.T.)
oBrwSobras:Refresh(.T.)
oBrwComp:Refresh(.T.)

RestArea(aAreaIN1)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A006DevComp
Devolve quantidades da compensação para as sobras e faltas.

@author jose.eulalio
@since  18/05/2016
@version 11.80
@return Nil
/*/
//-------------------------------------------------------------------
Static Function A006DevComp(oBrwFaltas,oBrwSobras,oBrwComp)
Local aAreaINB	:= INB->(GetArea())
Local aAreaINH	:= INH->(GetArea())
Local lRet			:= .T.

If IN6->IN6_QUANTI > 0

	//atualiza quantidade e custo da sobra
	INB->(DbGoTo(IN6->IN6_RECINB))
	RecLock("INB",.F.)

	INB->INB_SALDO	:= INB->INB_SALDO + IN6->IN6_QUANTI
	INB->INB_CUSTO	:= INB->INB_SALDO * INB->INB_CM1
	
	//atualiza quantidade e custo da falta
	INH->(DbGoTo(IN6->IN6_RECINH))
	RecLock("INH",.F.)
	INH->INH_SALDO	:= INH->INH_SALDO + IN6->IN6_QUANTI
	INH->INH_CUSTO	:= INH->INH_SALDO * INH->INH_CM1
	
	RecLock("IN6",.F.)
	IN6->(DbDelete())		
	IN6->(MsUnlock())
	INH->(MsUnlock())
	INB->(MsUnlock())
	
	//-- Atualiza contagens Online conforme o que foi compensado - Sobras
	IN4->(DbSetOrder(5)) //IN4_FILIAL+IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT
	If IN4->(DbSeek(xFilial("IN4")+INB->(INB_CODINV+INB_CODPRO+INB_LOCAL+INB_LOCALI+INB_NSERIE+INB_LOTECT+INB_NUMLOT)))
		While !(IN4->(Eof())) .And. IN4->(IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT) ==;
										INB->(INB_CODINV+INB_CODPRO+INB_LOCAL+INB_LOCALI+INB_NSERIE+INB_LOTECT+INB_NUMLOT)
			RecLock("IN4",.F.)
			IN4->IN4_DIVERG	:= IN4->IN4_DIVERG + IN6->IN6_QUANTI
			IN4->IN4_DIVERC	:= IN4->IN4_DIVERG * INB->INB_CM1
			IN4->IN4_SOBRAQ	:= INB->INB_SALDO
			IN4->IN4_SOBRAC	:= INB->INB_SALDO * INB->INB_CM1
			IN4->(MsUnlock())
			IN4->(DbSkip())
		EndDo
	EndIf
	
	aChavNivel := {}
	AADD(aChavNivel,{'IN4_CODPRO'	,INB->INB_CODPRO	})//Nível 1
	AADD(aChavNivel,{'IN4_LOCAL'	,INB->INB_LOCAL	})//Nível 2
	AADD(aChavNivel,{'IN4_LOCALI'	,INB->INB_LOCALI	})//Nível 3
	AADD(aChavNivel,{'IN4_NUMSER'	,INB->INB_NSERIE	})//Nível 3
	AADD(aChavNivel,{'IN4_LOTECT'	,INB->INB_LOTECT	})//Nível 4
	AADD(aChavNivel,{'IN4_NUMLOT'	,INB->INB_NUMLOT	})//Nível 4
	
	EstAtuSF(AllTrim(INB->INB_CODINV),aChavNivel)
		
	//-- Atualiza contagens Online conforme o que foi compensado - Faltas
	IN4->(DbSetOrder(5)) //IN4_FILIAL+IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT
	If IN4->(DbSeek(xFilial("IN4")+INH->(INH_CODINV+INH_CODPRO+INH_LOCAL+INH_LOCALI+INH_NSERIE+INH_LOTECT+INH_NUMLOT)))
		While !(IN4->(Eof())) .And. IN4->(IN4_CODINV+IN4_CODPRO+IN4_LOCAL+IN4_LOCALI+IN4_NUMSER+IN4_LOTECT+IN4_NUMLOT) ==;
										INH->(INH_CODINV+INH_CODPRO+INH_LOCAL+INH_LOCALI+INH_NSERIE+INH_LOTECT+INH_NUMLOT)
			RecLock("IN4",.F.)
			IN4->IN4_DIVERG	:= IN4->IN4_DIVERG - IN6->IN6_QUANTI
			IN4->IN4_DIVERC	:= IN4->IN4_DIVERG * INH->INH_CM1
			IN4->IN4_FALTAQ	:= INH->INH_SALDO
			IN4->IN4_FALTAC	:= INH->INH_SALDO * INH->INH_CM1
			IN4->(MsUnlock())
			IN4->(DbSkip())
		EndDo
	EndIf
	
	aChavNivel := {}
	AADD(aChavNivel,{'IN4_CODPRO'	,INH->INH_CODPRO	})//Nível 1
	AADD(aChavNivel,{'IN4_LOCAL'	,INH->INH_LOCAL	})//Nível 2
	AADD(aChavNivel,{'IN4_LOCALI'	,INH->INH_LOCALI	})//Nível 3
	AADD(aChavNivel,{'IN4_NUMSER'	,INH->INH_NSERIE	})//Nível 3
	AADD(aChavNivel,{'IN4_LOTECT'	,INH->INH_LOTECT	})//Nível 4
	AADD(aChavNivel,{'IN4_NUMLOT'	,INH->INH_NUMLOT	})//Nível 4
	
	EstAtuSF(AllTrim(INB->INB_CODINV),aChavNivel)
	
	MsgInfo("O Saldo foi devolvido para as Sobras e Faltas.","COMPESTORN")
	
EndIf
	
RestArea(aAreaINB)
RestArea(aAreaINH)

oBrwFaltas:Refresh(.T.)
oBrwSobras:Refresh(.T.)
oBrwComp:Refresh(.T.)

Return lRet


