#INCLUDE "JURA095.CH"    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWBROWSE.CH'
#INCLUDE "FWMVCDEF.CH"
#include "sdic.ch"

//*******************************************************************************************
//Campos para montar o grupo de instancia, inclusão de campo NSZ_COD devido validação no SX9
//*******************************************************************************************
#DEFINE CAMPOSCAB 'NSZ_COD|NSZ_DCOMAR|NSZ_NUMPRO|NSZ_DLOC2N|NSZ_DLOC3N|NSZ_DNATUR|NSZ_DTIPAC|NSZ_PATIVO|NSZ_PPASSI|NSZ_DSITUA|NSZ_TIPOPR|NSZ_QTINCI|NSZ_QTVINC|'

Static aShow := {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.F.,Nil},{.T.,Nil},{.F.,Nil},{.F.,Nil},{.T.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"}}

//Static aCpoRmvNSZ := NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095
Assuntos Juridicos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095(cCod)
Local nFlt:=0
Local oBrowse  
Private cTipoAJ :="01" 
aTables := JURRELASX9('NSZ', .F.)   

//IF __cUserID <> "000000"
//	Dbselectarea("NZY")
//	DbSetOrder(2)
//	If !DbSeek(xFilial("NZY")+__cUserID)
//		Help(2,"SEMPERM","Usuario não possui perfil configurado.","Solicite ao Administrador do sistema, a configuração do seu perfil de acesso.")
//		Return
//	Endif	
//Endif


//JA061CONFG()
//RegToMemory("NSZ")//,.T.,,.F.)
oBrowse := FWMBrowse():New()
oBrowse:SetDescription(STR0007)
oBrowse:SetAlias( "NSZ" )
oBrowse:SetLocate()
//oBrowse:DisableDetails()   
oBrowse:SetCacheView(.F.)
//oBrowse:SetUseCursor(.F.)                                

/*
If !Empty(cCod)    
	oBrowse:SetFilterDefault( "NSZ_COD ==('"+cCod+"')")
Endif	

IF __CUSERID <> "000000"  
	cTpAs :=JurTpAsJr(__CUSERID,.F.)
	cTpAs :=STRTRAN(cTpAs,"'",,,)
	oBrowse:SetFilterDefault( "NSZ_TIPOAS $ ('"+cTpAs+"')")
ENDIF
*/	
JurSetLeg( oBrowse, "NSZ" )
JurSetBSize( oBrowse,"50,50,50" )   

oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA095", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA095", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA095", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA095", 0, 5, 0, NIL } ) // "Excluir"    
aAdd( aRotina, { STR0096, "JURA002({NSZ->NSZ_COD},aTables,.T.)", 0, 3, 0, NIL } ) // "Correção Valores"
aAdd( aRotina, { STR0103, "Processa({||ProcCMonet()})", 0, 3, 0, NIL } ) // "Correção Valores"
aAdd( aRotina, { "Documentos", "MsDocument", 0, 4, 0, NIL } )

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Assuntos Juridicos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA095" )
Local oStructNT9 := FWFormStruct( 2, "NT9" )
Local oStructNUQ := FWFormStruct( 2, "NUQ" )
//***************************************                                                   
//Campos para montar o grupo de instancia
//***************************************
Local oStruct    := FWFormStruct( 2, "NSZ", { | cCampo | JUR095CPO(cCampo, xFilial('NSZ'), NSZ->NSZ_COD) } )
Local oStruct2   := FWFormStruct( 2, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSCAB } ) 
Local oModelSAVE                     
Local aBotoes    := {}

//***************************************************
//Para não aparecer as folders no grupo de instância
//***************************************************
oStruct2:aFolders := {}
//*******************************************************************************************************
//Campo é repetido no model devido rotina de validação na SX9 ao excluir registro, mas escondido no view
//*******************************************************************************************************
oStruct:RemoveField( "NSZ_PATIVO" )
oStruct:RemoveField( "NSZ_PPASSI" )
oStruct:RemoveField( "NSZ_DCOMAR" )
oStruct:RemoveField( "NSZ_DLOC2N" )
oStruct:RemoveField( "NSZ_DLOC3N" )


oStruct2:RemoveField( "NSZ_COD" )

oStructNT9:RemoveField( "NT9_CAJURI" )
oStructNUQ:RemoveField( "NUQ_CAJURI" )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA095_VIEW"   , oStruct   , "NSZMASTER"  )
oView:AddField( "JURA095_VIEW2"  , oStruct2  , "NSZMASTER2" )
oView:AddGrid(  "JURA095_GRIDNT9", oStructNT9, "NT9DETAIL"  )
oView:AddGrid(  "JURA095_GRIDNUQ", oStructNUQ, "NUQDETAIL"  )     

oView:AddIncrementField( 'JURA095_GRIDNUQ', 'NUQ_COD' )
oView:AddIncrementField( 'JURA095_GRIDNT9', 'NT9_COD' )

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0007 )
oView:AddSheet("FOLDER_01", "ABA_01_02", STR0014 )
oView:AddSheet("FOLDER_01", "ABA_01_03", STR0010 )

oView:createHorizontalBox("BOX_01_F01_A011", 30,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("BOX_01_F01_A01" , 70,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("BOX_01_F01_A02" ,100,,,"FOLDER_01","ABA_01_02")
oView:createHorizontalBox("BOX_01_F01_A03" ,100,,,"FOLDER_01","ABA_01_03") 

oView:SetOwnerView( "JURA095_VIEW"   , "BOX_01_F01_A01"  )
oView:SetOwnerView( "JURA095_VIEW2"  , "BOX_01_F01_A011" )
oView:SetOwnerView( "JURA095_GRIDNUQ", "BOX_01_F01_A02"  )
oView:SetOwnerView( "JURA095_GRIDNT9", "BOX_01_F01_A03"  )

oView:SetDescription( STR0007 ) // "Assuntos Juridicos"
oView:EnableControlBar( .T. )                      

//If Existblock( 'JA95RETBOT' )
  //	aBotoes := Execblock('JA95RETBOT', .F., .F.)
//EndIf

If !INCLUI
	//If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT01"} ) <= 0 )
	//	oView:AddUserButton( STR0040, "APTIMG32", { | oView | oModelSAVE := FWModelActive(), MenuPop(FwFldGet('NSZ_CPRORI'), FwFldGet('NSZ_COD'),oView), FWModelActive(oModelSAVE),oView:Refresh()})
	//EndIf
	//If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT02"} ) <= 0 )
	//	oView:AddUserButton( STR0064, "GACIMG32", { | oView | oModelSAVE := FWModelActive(), JA095Tela(FwFldGet('NSZ_COD'),'2'), FWModelActive(oModelSAVE),oView:Refresh()} )		
	//EndIf
	//If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT03"} ) <= 0 )
	//	oView:AddUserButton( STR0016, "CLIPS",    { | | MsDocument() } )
	//EndIf
	If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT04"} ) <= 0 )
		oView:AddUserButton( STR0015, "PCOIMG32", { | oView | oModelSAVE := FWModelActive(), JURA100(NSZ->NSZ_COD,NSZ->NSZ_NUMPRO), FWModelActive(oModelSAVE) } )
	EndIf
	If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT05"} ) <= 0 )
		oView:AddUserButton( STR0030, "AGENDA",   { | oView | oModelSAVE := FWModelActive(), JURA106(NSZ->NSZ_COD,NSZ->NSZ_NUMPRO), FWModelActive(oModelSAVE) } )
	EndIf
	If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT06"} ) <= 0 )
		oView:AddUserButton( STR0031, "BUDGET",   { | oView | oModelSAVE := FWModelActive(), JURA094(NSZ->NSZ_COD), FWModelActive(oModelSAVE) } )
	EndIf
	If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT07"} ) <= 0 )
		oView:AddUserButton( STR0032, "COMPTITL", { | oView | oModelSAVE := FWModelActive(), JURA098(NSZ->NSZ_COD,NSZ->NSZ_NUMPRO), FWModelActive(oModelSAVE) } )
	EndIf
	If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT08"} ) <= 0 )
		oView:AddUserButton( STR0033, "LJPRECO",  { | oView | oModelSAVE := FWModelActive(), JURA099(NSZ->NSZ_COD,NSZ->NSZ_NUMPRO), FWModelActive(oModelSAVE) } )
	EndIf	
	If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT09"} ) <= 0 )
		oView:AddUserButton( STR0006, "ImpreProc",  { | oView | oModelSAVE := FWModelActive(), ImpreProc(), FWModelActive(oModelSAVE) } )
	EndIf
	//If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT09"} ) <= 0 )
	//	oView:AddUserButton( STR0034, "ESTIMG32", { | oView | oModelSAVE := FWModelActive(), IIF(JUR095Cont(FwFldGet('NSZ_COD'), FwFldGet('NUQ_COD'), FwFldGet('NUQ_CCORRE')), ;
	//	JURA088(FwFldGet('NSZ_COD'), FwFldGet('NUQ_INSTAN'), FwFldGet('NUQ_CCORRE'), FwFldGet('NUQ_LCORRE')),),FWModelActive(oModelSAVE) })
	//EndIf
	//If Empty(aBotoes) .Or. (Valtype( aBotoes ) == 'A' .And. aScan(aBotoes, {|x| AllTrim(x)=="BT10"} ) <= 0 )
	//	oView:AddUserButton( STR0077, "ALT_CAD", { | oView | oModelSAVE := FWModelActive(), JURA096(NSZ->NSZ_CCLIEN,NSZ->NSZ_LCLIEN,NSZ->NSZ_NUMCAS), FWModelActive(oModelSAVE) } )
	//EndIf
Endif
//If Existblock( 'JA95VIEW' )
//	ExecBlock( 'JA95VIEW', .F., .F., oView )
//EndIf

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Assuntos Juridicos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0

@obs NSZMASTER - Dados do Assuntos Juridicos

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local nAux       := 0
Local oStructNT9 := FWFormStruct( 1, "NT9" )
Local oStructNUQ := FWFormStruct( 1, "NUQ" )
//***************************************
//Campos para montar o grupo de instancia
//***************************************
Local oStruct    := FWFormStruct( 1, "NSZ")
Local oStruct2   := FWFormStruct( 1, "NSZ", { | cCampo |  AllTrim( cCampo ) + '|' $ CAMPOSCAB } )  
//*********************************************************************************************
// Inclusão apenas no model para apagar os registros relacionados ao excluir o registro da NSZ
//*********************************************************************************************
Local oStructNUV := FWFormStruct( 1, "NUV" )

//*********************************************************************************************
//Alteração de propriedade do campo NSZ_COD para não incluir registro em branco
//*********************************************************************************************
nAux := aScan( oStruct2:aFields, {  |aX| PadR( aX[3], 10 ) == PadR( 'NSZ_COD', 10 ) } )
//obrigatório?
oStruct2:aFields[nAux][10] := .F.
//inicializador padrão
oStruct2:aFields[nAux][11] := {|A,B,C| FWINITCPO(A,B,C), LRETORNO := IF(!INCLUI,NSZ->NSZ_COD,''),FWCLOSECPO(A,B,C,.T.),LRETORNO } 
// virtual?
oStruct2:aFields[nAux][14] := .T.    

oStructNT9:RemoveField( "NT9_CAJURI" )
oStructNUQ:RemoveField( "NUQ_CAJURI" )
//oStructNUV:RemoveField( "NUV_CAJURI" )
//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA095", /*Pre-Validacao*/, {|oX| JURA095TOK(oX)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NSZMASTER", NIL, oStruct , /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddFields( "NSZMASTER2", "NSZMASTER", oStruct2, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid( "NT9DETAIL", "NSZMASTER" /*cOwner*/, oStructNT9, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( "NUQDETAIL", "NSZMASTER" /*cOwner*/, oStructNUQ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( "NUVDETAIL", "NSZMASTER" /*cOwner*/, oStructNUV, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Assuntos Juridicos"
oModel:GetModel( "NSZMASTER" ):SetDescription( STR0009 ) // "Dados de Assuntos Juridicos"

//oModel:GetModel( "NUQDETAIL" ):SetUniqueLine( { "NUQ_COD" } )
//oModel:GetModel( "NT9DETAIL" ):SetUniqueLine( { "NT9_COD" } )
oModel:GetModel( "NUVDETAIL" ):SetUniqueLine( { "NUV_COD" } )

oModel:SetRelation( "NT9DETAIL", { { "NT9_FILIAL", "XFILIAL('NT9')" }, { "NT9_CAJURI", "NSZ_COD" } }, NT9->( IndexKey( 1 ) ) )
oModel:SetRelation( "NUQDETAIL", { { "NUQ_FILIAL", "XFILIAL('NUQ')" }, { "NUQ_CAJURI", "NSZ_COD" } }, NUQ->( IndexKey( 1 ) ) )
oModel:SetRelation( "NUVDETAIL", { { "NUV_FILIAL", "XFILIAL('NUV')" }, { "NUV_CAJURI", "NSZ_COD" } }, NUV->( IndexKey( 2 ) ) )                                                    

oModel:SetOnlyQuery( "NSZMASTER2", .T. )

oModel:SetOptional( "NUVDETAIL" , .T. )

JurSetRules( oModel, "NSZMASTER",, "NSZ" )
JurSetRules( oModel, "NT9DETAIL",, "NT9" )
JurSetRules( oModel, "NUQDETAIL",, "NUQ" )


oStruct:SetProperty("NSZ_DCLIEN",MODEL_FIELD_INIT,{||IF(!INCLUI,Posicione("SA1",1,xFilial("SA1")+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,"A1_NOME"),JurGetCliente())})
oStruct:SetProperty("NSZ_DESCRI",MODEL_FIELD_INIT,{||IF(!INCLUI, Posicione("NS7",1,xFilial("NS7")+NSZ->NSZ_CESCRI,"NS7_NOME"),JurGatilho("NSZ_CESCRI","NS7","NS7_NOME","NSZMASTER"))})
oStruct:SetProperty("NSZ_DAREAJ",MODEL_FIELD_INIT,{||IF(!INCLUI,Posicione("NRB",1,xFilial("NRB")+NSZ->NSZ_CAREAJ,"NRB_DESC"),JurGatilho("NSZ_CAREAJ","NRB","NRB_DESC","NSZMASTER"))})
oStruct:SetProperty("NSZ_DPART2",MODEL_FIELD_INIT,{||IF(!INCLUI,Posicione("RD0",1,xFilial("RD0")+NSZ->NSZ_CPART2,"RD0_NOME"),JurGatilho("NSZ_CPART2","RD0","RD0_NOME","NSZMASTER"))})


//If Existblock( 'JA95MOD' )
//	ExecBlock( 'JA95MOD', .F., .F., oModel )
//EndIf

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095FUN
Preenche as informações funcionais do envolvido conforme o cadastro de funcionários.
Uso no cadastro de Envolvidos.

@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095FUN()
Local lRet     := .T.
/*
Local aArea    := GetArea()
Local aAreaSRA := SRA->( GetArea() )
Local oModel   := FWModelActive()
Local oModelNT9:= oModel:GetModel('NT9DETAIL')
Local cQuery   := ""
Local cAlias   := GetNextAlias()
Local nI       := 0

Local aDePara  := {}

if !Empty(oModelNT9:GetValue("NT9_CGC")) .And. SuperGetMV('MV_JINTERH',, '2') == '1'
	
	cQuery := "SELECT SRA.R_E_C_N_O_ RARECNO "
	cQuery += " FROM "+RetSqlName("RD0")+" RD0,"+RetSqlName("SRA")+" SRA,"+RetSqlName("RDZ")+" RDZ"
	cQuery += " WHERE RD0_FILIAL = '" + xFilial( "RD0" ) + "'"
	cQuery += " AND RA_FILIAL = '" + xFilial("SRA") + "'"
	cQuery += " AND RDZ_FILIAL = '" + xFilial("RDZ") + "'"
	cQuery += " AND RDZ_CODRD0 = RD0_CODIGO "
	cQuery += " AND RDZ_ENTIDA = 'SRA' "
	cQuery += " AND RA_FILIAL = SUBSTRING( RDZ_CODENT, 1," + AllTrim( Str( TamSX3('RA_FILIAL')[1] ) ) + ")"
	cQuery += " AND RA_MAT    = SUBSTRING( RDZ_CODENT, 3," + AllTrim( Str( TamSX3('RA_MAT')[1] ) ) + ")"
	cQuery += " AND SRA.D_E_L_E_T_ = ' '"
	cQuery += " AND RD0.D_E_L_E_T_ = ' '"
	cQuery += " AND RDZ.D_E_L_E_T_ = ' '"
	cQuery += " AND SRA.RA_CIC = '"+AllTrim(oModelNT9:GetValue("NT9_CGC"))+"'"	
	cQuery := ChangeQuery(cQuery)
	
	uRetorno := ''
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAlias, .T., .F. )
	uRetorno := (cAlias)->RARECNO
	
	If !Empty(uRetorno)
		
		SRA->( dbGoto( uRetorno ) )
		
		aDePara := {}
		aAdd( aDePara, { "NT9_NOME"  ,SRA->RA_NOME    } )
		aAdd( aDePara, { "NT9_DTADM" ,SRA->RA_ADMISSA } )
		aAdd( aDePara, { "NT9_DTNASC",SRA->RA_NASC    } )
		aAdd( aDePara, { "NT9_DTDEMI",SRA->RA_DEMISSA } )
		aAdd( aDePara, { "NT9_EMAIL" ,SRA->RA_EMAIL   } )
		aAdd( aDePara, { "NT9_TELEFO",SRA->RA_TELEFON } )
		aAdd( aDePara, { "NT9_CTPS"  ,SRA->RA_NUMCP   } )
		aAdd( aDePara, { "NT9_SERIE" ,SRA->RA_SERCP   } )
		aAdd( aDePara, { "NT9_VLRUSA",SRA->RA_SALARIO } )
		aAdd( aDePara, { "NT9_PIS"   ,SRA->RA_PIS     } )
		aAdd( aDePara, { "NT9_CCRGDP",SRA->RA_CARGO   } )
		aAdd( aDePara, { "NT9_CFUNDP",SRA->RA_CODFUNC } )
		
		oModelNT9:SetValue("NT9_NOME"  ,SRA->RA_NOME )
		
		//Erro no setValue - pendente framework
		For nI := 1 To Len( aDePara )
			If !oModelNT9:SetValue(aDePara[nI][1],aDePara[nI][2])
				lRet := .F.
				JurMsgErro( STR0035 + aDePara[nI][1] + STR0036 + AllToChar( aDePara[nI][2] ) )
				Exit
			EndIf
		Next
		
	EndIf

(cAlias)->( dbcloseArea() )
	
Else
	JurMsgErro( STR0018 +RetTitle('NT9_CGC'))
EndIf

RestArea( aAreaSRA )
RestArea( aArea )
*/
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095TOK
Valida informações ao salvar.
Uso no cadastro de Assunto Jurídico.

@param 	oModel  	Model a ser verificado	
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095TOK(oModel)
Local lRet      := .T.
Local nOpc      := oModel:GetOperation()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local cTipo     := ''
Local nCt       := 0
Local dDataPrev := cTod('')
Local aColsNUQ  := oModelNUQ:aCols 
Local aHeadNUQ  := oModelNUQ:aHeader
Local nX        :=0
Local cNumProOri := ""
Private _lSituac:=.F.       




If nOpc == 3
	aArea1	:= GetArea()
		Dbselectarea('NSZ')
		DbSetOrder(1)
		If (Dbseek(xFilial("NSZ")+M->NSZ_COD))
			lRet := .F.
			Help(2,'','Já existe processo com esse código      interno.','Corrija o arquivo de controle de        numeração sequencial')
		Endif
	RestArea(aArea1)
Endif


If nOpc == 3 .Or. nOpc == 4    

	
	If lRet 
		lRet := JA095PRO(nOpc)//Trava de numero de processo duplicado
	Endif
	
	if lRet
		lRet := JURA95DTEN()
	Endif
	
	If lRet
		lRet := JURA95VINS()
	EndIf
	
	if lRet
		lRet := JA095ENVOL() //Validação do grid de envolvidos
	Endif
	      		      	      	
	if lRet
		    		
		dDataPrev := JURA95PRVT()                                                 
				
		If oModel:GetValue('NSZMASTER','NSZ_PRETER') <> dDataPrev
			lRet:= oModel:LoadValue('NSZMASTER','NSZ_PRETER', dDataPrev)
		EndIf
		
	EndIf
	
	
	If lRet
		lRet := JURA95VCAU()
	EndIf
	
	If lRet
		lRet := JURA95VHIS()
	EndIf
		
	If lRet
	
		For nCt := 1 To oModelNUQ:GetQtdLine()
			
			oModelNUQ:GoLine( nCt )
			
			If oModelNUQ:GetValue('NUQ_INSATU') == '1' .And. !oModelNUQ:IsDeleted()
				
				cTipo := Posicione('NQ1', 1 , xFilial('NQ1') + oModelNUQ:GetValue('NUQ_CNATUR') , 'NQ1_TIPO')
				Exit
				
			EndIf
			
		Next
		
		//*******************************************************************
		//Verifica se o processo é um desdobramento, para bloqueio de campos
		//*******************************************************************
		If !Empty( M->NSZ_CPRORI )
			
			If !Empty( M->NSZ_COBJET) .Or. !Empty( M->NSZ_CPROGN)
				
				JurMsgErro(STR0023+AllTrim(RetTitle('NSZ_COBJET'))+', '+AllTrim(RetTitle('NSZ_CPROGN')))
				lRet:= .F.
				//*********************************************************************************************************
				//se a natureza for recurso ou incidente, não deixar preencher o valor envolvido nem alterar o inestimável
				//*********************************************************************************************************
			ElseIf cTipo == '2' .Or. cTipo == '3'
				
				If  M->NSZ_VLINES == '1'
					
					JurMsgErro(STR0024+RetTitle('NSZ_VLINES'))
					lRet:= .F.
					
				ElseIf !Empty( M->NSZ_VLENVO) .Or. !Empty( M->NSZ_DTENVO)
					
					JurMsgErro(STR0023+AllTrim(RetTitle('NSZ_VLENVO'))+','+AllTrim(RetTitle('NSZ_DTENVO')))
					lRet:= .F.
					
				EndIf				
			EndIf			
		Endif		
	Endif	                                                      
	
	if lRet
	  lRet := JA095EnCnt(oModel) //Validação do encerramento dos contratos da instância anterior
	End  		
		      		
	 */	 
	//****************************************************************************************************
	//Validar o valor envolvido quando o processo for principal ou, quando for desdobramento e de natureza
	// do tipo natureza
	//****************************************************************************************************
	If lRet .And. ( Empty(  M->NSZ_CPRORI )	.Or. ( !Empty(  M->NSZ_CPRORI ) .And. cTipo == '1') )
		lRet := JURA95VENV()
	EndIf
	
	If lRet
		lRet := JURA105TOK(oModel)
		
	EndIf  	                                                                       
	
	//***********************************************************************
	// Verifica se alguma instância foi excluída para excluir os docs anexos
	//***********************************************************************
	If lRet .And. nOpc == 4
		
		For nCt := 1 To oModelNUQ:GetQtdLine()
			
			oModelNUQ:GoLine( nCt )
			
			If oModelNUQ:IsDeleted()
				
				lRet :=.T.//MSDOCUMENT JurExcAnex ('NUQ',oModelNUQ:GetValue("NUQ_COD"))
				
			EndIf
			
		Next
		
	EndIf
	If lRet .And. M->NSZ_SITUAC == '2'//oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC')
      lRet := JURSITPROC(oModel:GetValue('NSZMASTER',"NSZ_COD"), 'MV_JTVENPR',oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC'))	
    Endif 
  
	if lRet .And. ALTERA
	  lRet := JURA95ENC()       
	Endif  	
	
	if lRet
	  lRet := JA095EnCnt(oModel) //Validação do encerramento dos contratos da instância anterior
	End    
	
	cNumProOri := Posicione("NUQ",1,xFilial("NUQ")+NSZ->NSZ_COD,"NUQ_NUMPRO")
	If lRet .And. nOpc == 4 .And. oModelNUQ:GetValue("NUQ_NUMPRO") != cNumProOri
		JA095AtuPro(oModel)
    EndIf	
    
    cCliOri := Posicione("NSZ",1,xFilial("NSZ")+NSZ_COD,"NSZ_CCLIEN")
    If lRet .And. nOpc == 4 .And. M->NSZ_CCLIEN != cCliOri
		JA095AtuCli(oModel)
    EndIf
			
	//********************************************************
	//Rotina para exibição de mensagem de alteração no Model                
	//********************************************************
	If lRet .And. nOpc == 4 .And. oModel:lModify
	  MsgAlert('Alteração realizada com sucesso!','Alterar')
	Endif  

	If lRet
		nPosNum := aScan( aHeadNUQ, { |x| Alltrim(x[2]) == 'NUQ_NUMPRO' } )
		nPosAtu := aScan( aHeadNUQ, { |x| Alltrim(x[2]) == 'NUQ_INSATU' } )
    	For nX:=1 to Len(aColsNUQ)
			IF aColsNUQ[nX][nPosAtu] == '1'	
				oModel:SetValue("NSZMASTER","NSZ_NUMPRO",aColsNUQ[nX][nPosNum] )
			Endif
		Next nX		
	Endif      

EndIf            

If nOpc > 2 .And. lRet	
	
	If nOpc == 5 .And. lRet
	
        if M->NSZ_SITUAC == '2'//oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC')        	
        	lRet := JURSITPROC(oModel:GetValue('NSZMASTER',"NSZ_COD"), 'MV_JTVENPR',oModel:IsFieldUpdated('NSZMASTER','NSZ_SITUAC'))
        Endif		
		
		//******************************************************
		// Verifica de incidentes vinculados ao processo
		//******************************************************
		lRet := JA095IncOk(oModel:GetValue("NSZMASTER","NSZ_COD"))
		
		//******************************************************
		// Verifica de vinculo entre processos
		//******************************************************
		If lRet
			lRet := JA095VincOk(oModel:GetValue("NSZMASTER","NSZ_COD"))
		Endif
		
		/*If lRet
			//*************************************************
			// Exclui os docs da(s) instância(s) e do processo
			//*************************************************
			For nCt := 1 To oModelNUQ:GetQtdLine()
				
				oModelNUQ:GoLine( nCt )
				
				If !JurExcAnex ('NUQ',oModelNUQ:GetValue("NUQ_COD"))
					lRet := .F.
					Exit
				EndIf
				
			Next
			
			If lRet
				lRet := JurExcAnex ('NSZ',oModel:GetValue("NSZMASTER","NSZ_COD"))
			EndIf
			
		Endif*/
		
	EndIf
	
EndIf   

//***********************************************************************  
//Verificação da rotina de encerramento automático - Reabertura de caso  
//***********************************************************************
if lRet .And. nOpc == 4 .And. NSZ->NSZ_SITUAC == '2'  .And.  M->NSZ_SITUAC == '1'
  JUR095Rea( M->NSZ_CCLIEN, M->NSZ_LCLIEN, M->NSZ_NUMCAS)
Endif  

//**********************************************************************************************
// Verificação da rotina de abertura automática de caso - DEIXAR SEMPRE COMO ULTIMA VALIDAÇÃO
//**********************************************************************************************
if lRet .And. nOpc == 3
  lRet := JA095NCaso()  
Endif     

//Rotina para forçar a atualização do model - CH 3988                             
/*If lRet
	If oModel:lModify
		oModel:AMODELSTRUCT[1][3]:aDataModel[1][3] := .T.
	Endif	   
Endif */


If nOpc == 5
     
	DbSelectArea("NTA")
	DbSetOrder(3)

	If DbSeek(xFilial("NTA")+NSZ->NSZ_COD)
		lRet:=.F.    
		Help(2,'','Há follow up relacionado com esse       processo.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif
	
	If lRet
		DbSelectArea("NT4")
		DbSetOrder(3)

		If DbSeek(xFilial("NT4")+NSZ->NSZ_COD)
			lRet:=.F.    
			Help(2,'','Há andamento relacionado com esse       processo.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif
	
	If lRet
		DbSelectArea("NT2")
		DbSetOrder(3)

		If DbSeek(xFilial("NT2")+NSZ->NSZ_COD)
			lRet:=.F.    
			Help(2,'','Há garantia relacionada com esse        processo.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif
	
	If lRet
		DbSelectArea("NT3")
		DbSetOrder(3)

		If DbSeek(xFilial("NT3")+NSZ->NSZ_COD)
			lRet:=.F.    
			Help(2,'','Há despesa relacionada com esse         processo.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif                        
	
	If lRet
		DbSelectArea("NSY")
		DbSetOrder(3)

		If DbSeek(xFilial("NSY")+NSZ->NSZ_COD)
			lRet:=.F.    
			Help(2,'','Há valores em discussão relacionado com esse processo.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif
    
    If lRet
		DbSelectArea("NUE")
		DbSetOrder(4)

		If DbSeek(xFilial("NUE")+NSZ->NSZ_NUMCAS)
			lRet:=.F.    
			Help(2,'','Há time sheet relacionado com esse      processo.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif                                                                            

Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR095CPO
Campos a serem exibidos

@param 	cTabela  	Tabela a ser verificada	
@Return aArray	 	Array de campos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR095CPO(cCampo, cFil, cAssJur)
Local lRet       := .F.
Local aArea      := GetArea()
Local aAreaNUZ   := NUZ->( GetArea() )
Local cTipoAjCPO := ''

If INCLUI
	cTipoAjCPO := cTipoAj	
Elseif NSZ->(dbSeek(xFilial('NSZ') + cAssJur))
	
	cTipoAjCPO := NSZ->NSZ_TIPOAS
	
Endif

If FieldInfo( PadR( cCampo, 10 ) )[SD_FUSED]
	
	lRet := .T.
	Return lRet
	
Else
	
	NUZ->( dbSetOrder( 1 ) )
	
	If NUZ->( dbSeek( xFilial( 'NUZ' ) + PadR( cCampo, 10 ) + cTipoAjCPO ) )
		
		lRet := .T.
		Return lRet
		
	EndIf
	
EndIf

RestArea( aAreaNUZ )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA095SIT
Preenchimento automatico da descricao da situacao do processo (NSZ_DSITUA)

@param 	cSituacao  	Situação do processo	
@Return cRet	 	Descrição da situação do processo

@author Romeu Calmon Braga Mendonça
@since 17/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA095SIT(cSituacao)

If cSituacao = '1'
	cRet := STR0011
Else
	cRet := STR0012
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VENV
Valida os campos de valor envolvido
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VENV()
Local lRet      := .T.
Local aArea     := GetArea() 

If (SuperGetMV('MV_JVLENOB',, '2') == '1' .And.  M->NSZ_VLINES == '2')
	If Empty( M->NSZ_DTENVO) .Or. Empty( M->NSZ_VLENVO)
		JurMsgErro(STR0013)
		lRet:= .F.
	Else
	  //lRet := JurVinMoe(FwFldGet('NSZ_DTENVO'), FwFldGet('NSZ_CMOENV'))	  			
	EndIf	
ElseIf  M->NSZ_VLINES == '2'
	If (!Empty( M->NSZ_DTENVO) .Or. !Empty( M->NSZ_VLENVO)) .And.;
		!(!Empty( M->NSZ_DTENVO) .And. !Empty( M->NSZ_VLENVO))
		JurMsgErro(STR0013)
		lRet:= .F.  
	Else
	  //lRet := JurVinMoe(FwFldGet('NSZ_DTENVO'), FwFldGet('NSZ_CMOENV'))	  			
	EndIf
EndIf

If lRet
    lRet := JurVDtDist("NSZ_COD",'NSZ_DTENVO')	
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA12L2OK
Valida se o campo de Localização de 2. Nivel está vinculado ao de
Comarca e se o digitado é da instância
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95L2OK()

Local lRet     := .T.

Local aArea    
Local aAreaNQC 
Local oModel   
Local cComarca 
Local cLoc2N   
Local cInst    


If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else
			lRet     := .F.
			aArea    := GetArea()
			aAreaNQC := NQC->( GetArea() )
			oModel   := FWModelActive()
			cComarca := oModel:GetValue("NUQDETAIL","NUQ_CCOMAR")
			cLoc2N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC2N")
			cInst    := oModel:GetValue("NUQDETAIL","NUQ_INSTAN")
		
		If Empty(cInst)
		
			JurMsgErro(STR0018+RetTitle("NUQ_INSTAN"))
		
		Else
			
			NQC->( dbSetOrder( 3 ) )
			NQC->( dbSeek( xFilial( 'NQC' ) + cLoc2N + cInst) )
			
			While !NQC->( EOF() ) .AND. xFilial( 'NQC' ) + cLoc2N + cInst == NQC->NQC_FILIAL + NQC->NQC_COD + NQC->NQC_INSTAN
				If cComarca == NQC->NQC_CCOMAR
					lRet := .T.
				Endif
				NQC->( dbSkip() )
			End
			
			If !lRet
				JurMsgErro(STR0017+RetTitle("NUQ_CLOC2N"))
				lRet := .F.
			EndIf
		EndIf
		RestArea( aAreaNQC )
		RestArea( aArea )
Endif		

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA12L3OK
Valida se o campo de Localização de 3. Nivel está vinculado ao de
Localização de 2. Nivel
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95L3OK()
Local lRet     := .T.
Local aArea    
Local aAreaNQE 
Local oModel   
Local cLoc2N   
Local cLoc3N   
                 

If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" )  // flavio

Else
	lRet     := .F.
	
	aArea    := GetArea()
	aAreaNQE := NQE->( GetArea() )
	oModel   := FWModelActive()
	cLoc2N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC2N")
	cLoc3N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC3N")
	
	If !Empty(cLoc3N)
		
		NQE->( dbSetOrder( 1 ) )
		NQE->( dbSeek( xFilial( 'NQE' ) + cLoc3N ) )
		
		While !NQE->( EOF() ) .AND. xFilial( 'NQE' ) + cLoc3N == NQE->NQE_FILIAL + NQE->NQE_COD
			If cLoc2N == NQE->NQE_CLOC2N
				lRet := .T.
			Endif
			NQE->( dbSkip() )
		End
		
		If !lRet
			JurMsgErro(STR0017+RetTitle("NUQ_CLOC3N"))
			lRet := .F.
		EndIf       
		
	EndIf
	
	RestArea( aAreaNQE )
	RestArea( aArea )
Endif
	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQU
Monta a query de tipo de ação partir de parâmetro de natureza
Uso no cadastro de Instância.

@Return cNatureza   Campo de código de Natureza
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA95NQU(cNatureza)
Local cQuery   := ""

		cQuery += "SELECT NQU_COD, NQU_DESC, NQU.R_E_C_N_O_ NQURECNO "
		cQuery += " FROM "+RetSqlName("NQU")+" NQU "
		cQuery += " WHERE NQU_FILIAL = '"+xFilial("NQU")+"'"
		cQuery += " AND NQU.D_E_L_E_T_ = ' '"
	
	If !Empty(cNatureza)
		cQuery += " AND NQU_ORIGEM IN ( "
		cQuery += "  SELECT DISTINCT NQ1_TIPO FROM "+RetSqlName("NQ1")+" NQ1 "
		cQuery += " 	WHERE NQ1_FILIAL = '"+xFilial("NQ1")+"'"
		cQuery += "     AND NQ1_COD = '"+cNatureza+"'"
		cQuery += "     AND NQ1.D_E_L_E_T_ = ' ')"			
	EndIf
	
Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J95F3NQU
Customiza a consulta padrão de tipo de ação conforme a natureza
Uso no cadastro de Instância.

@param 	cMaster  	NUQDETAIL - Dados da Instância
@Return cCampo	    NUQ_CNATUR - Campo de código da natureza
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95F3NQU(cMaster, cCampo)
Local lRet   := .F.
Local aArea  := GetArea()
Local oModel
Local cQuery
Local aPesq  := {"NQU_COD","NQU_DESC"}

Default cMaster := ''
Default cCampo 	:= ''

	If IsPesquisa()
		cQuery   := JURA95NQU(M->NUQ_CNATUR)
	Else
		oModel   := FWModelActive()
		cQuery   := JURA95NQU(oModel:GetValue(cMaster,cCampo))
	EndIF

	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURA95F3', 'NQURECNO', @uRetorno, { 0, 0, 400, 600 }, aPesq )
		NQU->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J95VLNQU
Verifica se o valor do campo de tipo de ação é válido
Uso no cadastro de Instância.

@param 	cMaster  	NUQDETAIL - Dados da Instância
@Return cCampo	    NUQ_CNATUR - Campo de código da natureza
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95VLNQU(cMaster, cCampo)

Local lRet     := .T.
Local aArea    
Local oModel   
Local cQuery   
Local cAlias   


If  IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else

		lRet     := .F.
		
		aArea    := GetArea()
		oModel   := FWModelActive()
		cQuery   := JURA95NQU(oModel:GetValue(cMaster,cCampo))
		cAlias   := GetNextAlias()
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		
		(cAlias)->( dbSelectArea( cAlias ) )
		(cAlias)->( dbGoTop() )
		
		While !(cAlias)->( EOF() )
			If (cAlias)->NQU_COD == oModel:GetValue(cMaster,'NUQ_CTIPAC')
				lRet := .T.
				Exit
			EndIf
			(cAlias)->( dbSkip() )
		End
		
		If !lRet
			JurMsgErro(STR0017)
		EndIf
		
		(cAlias)->( dbcloseArea() )
		RestArea(aArea)

Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQ1
Filtra consulta padrão de natureza conforme o processo é principal ou desdobramento
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NQ1()
Local lRet := .F.

	If IsPesquisa()
	  	lRet:= .T.
	Else
		lRet:= IIF(EMPTY( M->NSZ_CPRORI), NQ1->NQ1_ORIGEM == '1', .T.)
	EndIf
	
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQC
Filtra consulta padrão de localização de 2. nivel conforme instância e comarca
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@sample 
@#JURA95NQC()

@author Juliana Iwayama Velho     
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NQC()
Local cRet := "@#NQC->NQC_FILIAL == '--'@#"
	
	If IsPesquisa() .and. !IsInCallStack('JA095INC')
		cRet := "@#NQC->NQC_INSTAN == '"+M->NUQ_INSTAN+"' .AND. NQC->NQC_CCOMAR == '"+M->NUQ_CCOMAR+"'@#"
	Elseif !Empty( M->NUQ_CCOMAR)
		cRet := "@#NQC->NQC_INSTAN == '"+ M->NUQ_INSTAN+"' .AND. NQC->NQC_CCOMAR == '"+ M->NUQ_CCOMAR+"'@#"
	EndIf
	
return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95NQE
Filtra consulta padrão de localização de 3. nivel conforme localização de 2. nivel
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@#JURA95NQE()

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95NQE()
Local cRet := "@#NQE->NQE_FILIAL == '--'@#"
	
	If IsPesquisa() .and. !IsInCallStack('JA095INC')
		cRet := "@#NQE->NQE_CCOMAR == '"+M->NUQ_CCOMAR+"' .AND. NQE->NQE_CLOC2N == '"+M->NUQ_CLOC2N+"'@#"
	Else
		cRet := "@#NQE->NQE_CCOMAR == '"+ M->NUQ_CCOMAR+"' .AND. NQE->NQE_CLOC2N == '"+ M->NUQ_CLOC2N+"'@#"
	EndIf
	
return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VNQ1
Verifica se o valor do campo de natureza é válido
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VNQ1()

Local lRet     := .T.
Local aArea    
Local aAreaNQ1 

If  IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else

		lRet     := .F.
		aArea    := GetArea()
		aAreaNQ1 := NQ1->( GetArea() )

		NQ1->( dbSetOrder( 1 ) )
		NQ1->( dbSeek( xFilial( 'NQ1' ) +  M->NUQ_CNATUR ) )
		
		If !NQ1->( EOF() ) .AND. xFilial( 'NQ1' ) +  M->NUQ_CNATUR == NQ1->NQ1_FILIAL + NQ1->NQ1_COD
			If !Empty( M->NSZ_CPRORI)
				lRet := .T.
			Else
				lRet := NQ1->NQ1_ORIGEM == '1'
			Endif
		EndIf
		
		If !lRet
			JurMsgErro(STR0017)
		EndIf
		
		RestArea( aAreaNQ1 )
		RestArea( aArea )
		
EndIf
 
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95SPRO
Sugere o prognóstico conforme o objeto
Uso no Gatilho de Processo, com configuração de parâmetro 'MV_JSUGPRO'.

@Return cRet	 	Código do Prognóstico

@author Juliana Iwayama Velho
@since 29/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95SPRO()

Local cRet := .T.
Local cProg
Local aArea
                   
If  IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else

		cRet :=  M->NSZ_CPROGN
		cProg:= ""
		aArea := GetArea()
		
		If !Empty( M->NSZ_COBJET)
			cProg := Posicione('NQ4', 1 , xFilial('NQ4') +  M->NSZ_COBJET , 'NQ4_CPROG')
			If !Empty(cProg)
				cRet := cProg
			EndIf
		EndIf
		
		RestArea( aArea )
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95DTEN
Validação da data de entrada a partir de parâmetro
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 31/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95DTEN()
Local oModel:= FWModelActive()
Local nOpc  := oModel:GetOperation()
Local dData := Date() - SuperGetMV('MV_JDTENTR',, 0)
Local lRet  := .T.
Local aArea := GetArea()

If nOpc == 3 .Or. (nOpc == 4 .And. oModel:IsFieldUpdated('NSZMASTER','NSZ_DTENTR'))

	If  M->NSZ_DTENTR < dData
		JurMsgErro(STR0019 + DTOC(dData))
		lRet := .F.
	EndIf
	
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95ENC()
Validação dos campos de encerramento, ao encerrar o processo
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 31/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95ENC()
Local lRet  := .T. 
Local oModel:= FWModelActive()
Local nOpc  := oModel:GetOperation()
Local dData := Date() - SuperGetMV('MV_JDTENCE',, 0)
Local aArea := GetArea()


If  M->NSZ_SITUAC == '2'
_lSituac	:=.T.
	If Empty( M->NSZ_CMOENC)
		JurMsgErro(STR0018+RetTitle("NSZ_CMOENC"))
		lRet:= .F.
	EndIf
	
	If lRet
	
		If SuperGetMV('MV_JOBRENC',, '2') == '1'
		
			If Empty( M->NSZ_DTENCE) .Or. Empty( M->NSZ_CMOFIN) .Or.;
				Empty( M->NSZ_VLFINA) .Or. Empty( M->NSZ_DETENC)
				JurMsgErro(STR0018+RetTitle('NSZ_DTENCE')+', '+RetTitle('NSZ_CMOFIN')+', '+RetTitle('NSZ_VLFINA')+' e '+RetTitle('NSZ_DETENC'))
				lRet := .F.
			EndIf
		
		Else
		
			lRet:= JURA95VFIN()
			
		EndIf	
		
	EndIf
	
	If lRet .And. nOpc == 4
		
		If oModel:IsFieldUpdated('NSZMASTER','NSZ_DTENCE') .And. !Empty( M->NSZ_DTENCE)
			
			If  M->NSZ_DTENCE  < dData
				JurMsgErro(STR0021 + DTOC(dData))
				lRet := .F.
			ElseIf  M->NSZ_DTENCE > Date()
				JurMsgErro(STR0022)
				lRet := .F.
			EndIf
			
		EndIf
		
	EndIf      
	
 	If lRet .And. SuperGetMV('MV_JENCINC',.F.,'2') == '1' //Encerramento automatico de incidentes
 	  lRet := JA095Ini(oModel:GetValue('NSZMASTER','NSZ_COD'))  
 	Endif	
	
	If lRet	    
	  lRet := JA095EncAut(oModel)
	Endif
		
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95PRVT
Realiza o cálculo da previsão de término do processo
Uso no cadastro de Processo.

@Return dData	 	Data de previsão de término

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95PRVT()
Local dData     := ctod('')
Local nCt       := 0
Local aArea     := GetArea()
Local oModel    := FWModelActive()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')

For nCt := 1 To oModelNUQ:GetQtdLine()
	
	oModelNUQ:GoLine( nCt )        
	
	If oModelNUQ:GetValue('NUQ_INSATU') == '1'
		
		If oModelNUQ:GetValue('NUQ_EXECUC') == '1'
			
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI'),1)
			
		ElseIf oModelNUQ:GetValue('NUQ_INSTAN') == '1' .And. !Empty(GetMV('MV_JQMES1A'))

			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI'), GetMV('MV_JQMES1A'))
			
		ElseIf oModelNUQ:GetValue('NUQ_INSTAN') == '2' .And. !Empty(GetMV('MV_JQMES2A'))
			
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI'), GetMV('MV_JQMES2A'))
			
		ElseIf oModelNUQ:GetValue('NUQ_INSTAN') == '3' .And. !Empty(GetMV('MV_JQMESTS'))
			
			dData := JurPrxData(oModelNUQ:GetValue('NUQ_DTDECI'), GetMV('MV_JQMESTS'))
			
		ElseIf !Empty( M->NUQ_DTDIST) .And. !Empty(GetMV('MV_JQMESDT'))
			
			dData := JurPrxData( M->NUQ_DTDIST, GetMV('MV_JQMESDT'))
			
		EndIf
		
		Exit
		
	EndIf
	
Next

RestArea( aArea )

Return dData      

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VINS
Validação dos campos de instância
Uso no cadastro de instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VINS()
Local lRet       := .T.
Local aArea      := GetArea()
Local oModel     := FWModelActive()
Local oModelNUQ  := oModel:GetModel('NUQDETAIL')
Local nCt        := 0
Local nInstancia := 0

For nCt := 1 To oModelNUQ:GetQtdLine()
	
	oModelNUQ:GoLine( nCt )
	
	If oModelNUQ:GetValue('NUQ_INSATU') == '1' .And. !oModelNUQ:IsDeleted()
		
		nInstancia++
		
		If oModelNUQ:GetValue('NUQ_EXECUC') == '1' .And. Empty(oModelNUQ:GetValue('NUQ_DTEXEC'))
			
			JurMsgErro(STR0025)
			lRet:= .F.
			Exit
			
		EndIf
		
		If lRet
			If (!Empty( M->NUQ_DTDECI) .Or. !Empty( M->NUQ_CDECIS) .Or. !Empty( M->NUQ_OBSERV)) .And.;
				!(!Empty( M->NUQ_DTDECI) .And. !Empty( M->NUQ_CDECIS) .And. !Empty( M->NUQ_OBSERV))

				JurMsgErro(STR0026+RetTitle('NUQ_DTDECI')+', '+RetTitle('NUQ_CDECIS')+', '+RetTitle('NUQ_OBSERV'))
				lRet:= .F.
				Exit
				
			EndIf
			
		EndIf
		
	EndIf
	
	If lRet
		
		If (!Empty(oModelNUQ:GetValue('NUQ_CCORRE')) .Or. !Empty(oModelNUQ:GetValue('NUQ_LCORRE'))) .And.;
			!(!Empty(oModelNUQ:GetValue('NUQ_CCORRE')) .And. !Empty(oModelNUQ:GetValue('NUQ_LCORRE')))
			JurMsgErro(STR0037)
			lRet:= .F.
			Exit
			
		EndIf
		
	EndIf
	
	If lRet
	
	  If !oModelNUQ:IsDeleted() .And. oModelNUQ:GetValue('NUQ_EXECUC') = '1' .And. Empty(oModelNUQ:GetValue('NUQ_DTEXEC'))
	  
		 JurMsgErro(STR0091)
		 lRet := .F.                                                                                
		 Exit	  		  
	  Endif
	  
	Endif  
	
Next

If lRet
	
	If nInstancia == 0 .Or. nInstancia > 1
		
		JurMsgErro(STR0029)
		lRet:= .F.
		
	EndIf
	
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VCAU
Validação o preenchimento dos campos de valor da causa
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VCAU()
Local lRet     := .T.
Local aArea    := GetArea()

If !Empty( M->NSZ_DTCAUS) .And. Empty( M->NSZ_VLCAUS)
	
	JurMsgErro(STR0027)
	lRet:= .F.       
	
Else
  //lRet := JurVinMoe(FwFldGet('NSZ_DTCAUS'), FwFldGet('NSZ_CMOCAU'))	
	
EndIf     

If lRet
    lRet := JurVDtDist("NSZ_COD",'NSZ_DTCAUS')	
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VHIS
Validação o preenchimento dos campos de valor histórico
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VHIS()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty( M->NSZ_DTHIST) .Or. !Empty( M->NSZ_VLHIST)) .And.;
	!(!Empty( M->NSZ_DTHIST) .And. !Empty( M->NSZ_VLHIST))

	JurMsgErro(STR0028)
	lRet:= .F.  
	
Else
	//lRet := JurVinMoe(FwFldGet('NSZ_DTHIST'), FwFldGet('NSZ_CMOHIS'))		
EndIf	
	
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95VFIN
Validação o preenchimento dos campos de valor final (encerramento)
Uso no cadastro de Processo.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95VFIN()
Local lRet     := .T.
Local aArea    := GetArea()

If (!Empty( M->NSZ_CMOFIN) .Or. !Empty( M->NSZ_VLFINA)) .And.;
	!(!Empty( M->NSZ_CMOFIN) .And. !Empty( M->NSZ_VLFINA))

	JurMsgErro(STR0020)
	lRet := .F.

EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CCOM
Preenchimento automatico da descricao da comarca do processo, conforme
a instância atual

@param 	cComarca  	Código da comarca
@Return cRet	 	Descrição da comarca do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CCOM(cComarca)
Local cRet := POSICIONE('NQ6',1,XFILIAL('NQ6')+cComarca,'NQ6_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CL2N
Preenchimento automatico da descricao da localização de 2º nível do processo,
conforme a instância atual

@param 	cLoc2n  	Código da localização de 2º nivel
@Return cRet	 	Descrição da localização de 2º nivel do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CL2N(cChave)
Local cRet := Posicione('NQC',5,xFilial('NQC')+cChave,'NQC_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CL3N
Preenchimento automatico da descricao da localização de 3º nível do processo,
conforme a instância atual

@param 	cLoc3n  	Código da localização de 3º nivel
@Return cRet	 	Descrição da localização de 3º nivel do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CL3N(cChave)
Local cRet := Posicione('NQE',4,xFilial('NQE')+cChave,'NQE_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CNAT
Preenchimento automatico da descricao da natureza do processo,
conforme a instância atual

@param 	cNatureza  	Código da natureza
@Return cRet	 	Descrição da natureza do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CNAT(cNatureza)
Local cRet := Posicione('NQ1',1,xFilial('NQ1')+cNatureza,'NQ1_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95CTPA
Preenchimento automatico da descricao do tipo de ação do processo,
conforme a instância atual

@param 	cTipoAcao  	Código do tipo de ação
@Return cRet	 	Descrição do tipo de ação do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95CTPA(cTipoAcao)
Local cRet := Posicione('NQU',1,xFilial('NQU')+cTipoAcao,'NQU_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA95MES
Quando o processo está encerrado, verifica a quantidade de meses entre 
a data de encerramento e a de distribuição do processo. Quando o processo
está em andamento, verifica a data atual e a data de distribuição.
@Return nRet	 	Quantidade de meses
@author Juliana Iwayama Velho
@since 03/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA95MES()
Local nRet       := 0
Local cSituacao  := M->NSZ_SITUAC
Local cDtDistrib := POSICIONE('NUQ',2,XFILIAL('NUQ')+M->NSZ_COD+'1','NUQ_DTDIST') 
Local cDtEncerra := M->NSZ_DTENCE

If !Empty(cSituacao) .And. !Empty(cDtDistrib)
	
	If cSituacao == '1'
		
		nRet := DateDiffMonth(Date(),cDtDistrib)
		
	Elseif cSituacao == '2'
		
		If !Empty(cDtEncerra)
			nRet := DateDiffMonth(cDtEncerra, cDtDistrib)
		Endif
		
	EndIf
	
Endif

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95SU5            
Monta a query de advogado a partir de parâmetro para filtro de
correspondente
Uso no cadastro de Instância.

@Param cCorresp    Campo de código de Correspondente
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA95SU5(cCorresp)
Local cQuery   := ""

If !Empty(cCorresp)
	cQuery += "SELECT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
	cQuery += " FROM "+RetSqlName("SU5")+" SU5,"+RetSqlName("SA2")+" SA2,"+RetSqlName("AC8")+" AC8"
	cQuery += " WHERE U5_FILIAL = '"+xFilial("SU5")+"'"
	cQuery += " AND A2_FILIAL = '"+xFilial("SA2")+"'"
	cQuery += " AND AC8_FILIAL = '"+xFilial("AC8")+"'"
	cQuery += " AND AC8_CODCON = U5_CODCONT"
	cQuery += " AND AC8_ENTIDA = 'SA2'"
	cQuery += " AND A2_COD     = SUBSTRING( AC8_CODENT, 1," + AllTrim( Str( TamSX3('A2_COD')[1] ) ) + ")"
	cQuery += " AND A2_LOJA    = SUBSTRING( AC8_CODENT, 7," + AllTrim( Str( TamSX3('A2_LOJA')[1] ) ) + ")"
	cQuery += " AND A2_MJURIDI = '1'"
	cQuery += " AND U5_ATIVO = '1'"
	cQuery += " AND SU5.D_E_L_E_T_ = ' '"
	cQuery += " AND SA2.D_E_L_E_T_ = ' '"
	cQuery += " AND AC8.D_E_L_E_T_ = ' '"        
	cQuery += " AND SA2.A2_COD = '"+cCorresp+"'"
Else
	cQuery += "SELECT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
	cQuery += " FROM "+RetSqlName("SU5")+" SU5"
	cQuery += " WHERE U5_FILIAL = '"+xFilial("SU5")+"'"
	cQuery += " AND U5_ATIVO = '1'"
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA95F3SU5             
Customiza a consulta padrão de advogado para verificar o correspondente
da instância
Uso no cadastro de Instância

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95F3SU5()
Local lRet      := .F.
Local aArea     := GetArea()
Local oModel
Local oModelNUQ
Local cQuery

	If IsPesquisa()
		cQuery   := JA95SU5(M->NUQ_CCORRE)
	Else
		oModel    := FWModelActive()
		oModelNUQ := oModel:GetModel('NUQDETAIL')
		cQuery    := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') )		
	EndIf
	
	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )
	
	If JurF3Qry( cQuery, 'JURA95F3', 'SU5RECNO', @uRetorno )
		SU5->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet            
                 
//-------------------------------------------------------------------
/*/{Protheus.doc} JA95VSU5            
Verifica se o valor do campo de advogado é válido
Uso no cadastro de Instância

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA95VSU5()
Local lRet      := .F.
Local aArea     := GetArea()
Local oModel    := FWModelActive()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local cQuery    := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') )
Local cAlias    := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->U5_CODCONT == oModel:GetValue('NUQDETAIL','NUQ_CADVOG')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0017)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet     

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095TICAS            
Verifica o título do caso do processo
Uso Geral.

@Param cAssJur     Código do Assunto Jurídico
@Param cCliente    Código do Cliente
@Param cLoja       Código da Loja
@Param cNumCaso    Código do Número do Caso

@Return cRet	   Título do Caso

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095TICAS(cAssJur,cCliente,cLoja,cNumCaso)
Local cRet := IF(!EMPTY(FWFLDGET(''+cAssJur+'')),POSICIONE('NVE',2,XFILIAL('NVE')+FWFLDGET(''+cCliente+'')+;
				FWFLDGET(''+cLoja+'')+FWFLDGET(''+cNumCaso+''),'NVE_TITULO'),'')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CASO            
Verifica o título do caso do processo
Uso Geral. Campos de inicialização padrão

@Return cRet	   Título do Caso

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095CASO()
Local cRet := POSICIONE('NVE',2,XFILIAL('NVE')+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN+NSZ->NSZ_NUMCAS,'NVE_TITULO')
Return cRet                                      	


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CLI
Filtra a consulta padrão de (cliente e loja) conforme grupo do
assunto jurídico
Uso no cadastro de Processo.

@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JA095CLI()
Local lRet    := .T.  
Local oModel
/*
	If IsPesquisa()
		lRet := .T.
	Else
		oModel  := FWModelActive()
		if !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI'))
		  lRet := SA1->A1_GRPVEN == oModel:GetValue('NSZMASTER','NSZ_CGRCLI')
		Endif
	EndIf
*/
Return lRet                   
                  
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VLD
Validação dos campo de Grupo, Cliente e Caso
Verifica se o Cliente, Loja, Caso pertence ao grupo selecionado
@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JA095VLD()
Local oM     := FWModelActive()
Local lRet   := .T.   
Local cGrupo := ''  
                                   
if !Empty(oM:GetValue('NSZMASTER','NSZ_CGRCLI')) 

  cGrupo := Posicione('SA1', 1, xFilial('SA1') + oM:GetValue('NSZMASTER','NSZ_CCLIEN') + oM:GetValue('NSZMASTER','NSZ_LCLIEN'), 'A1_GRPVEN')
  if cGrupo <> oM:GetValue('NSZMASTER','NSZ_CGRCLI')   
	  JurMsgErro(STR0038)
	  lRet := .F.
	  Return lRet	  
  Endif               
  
Endif                    
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095PRO
Verificação de Numero de Duplicado por tipo de assunto jurídico
@Return lRet	.T./.F. As informações são válidas ou não
@param  nOpc    Número da operação
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095PRO(nOpc)
Local lRet      := .T.
Local oM        := FWModelActive()
Local oMNUQ     := oM:GetModel('NUQDETAIL')
Local cAlias    := GetNextAlias()
Local cQuery    := ''
Local aArea     := GetArea()
Local cProcDpl  := SuperGetMV('MV_JNUMPRO',.F.,'2')
Local lAterado  := .F.             
Local nCt       

If nOpc == 4
	
	For nCt := 1 To oMNUQ:GetQtdLine()
		
		oMNUQ:GoLine( nCt )
		
		If oMNUQ:IsFieldUpdated('NUQ_NUMPRO') .And. !oMNUQ:IsDeleted()
			lAterado := .T.
			Exit
		EndIf
		
	Next
	
EndIf

If nOpc == 3 .Or. lAterado
	
	cQuery += "SELECT COUNT(*) QTDE "
	cQuery += "  FROM "+RetSqlName("NUQ")+" NUQ,"+RetSqlName("NSZ")+" NSZ"
	cQuery += " WHERE NUQ_FILIAL = '"+xFilial("NUQ")+"' AND NSZ_FILIAL = '"+xFilial("NSZ")+"'"
	cQuery += "   AND NUQ.D_E_L_E_T_ = ' ' AND NSZ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NSZ_COD = NUQ_CAJURI"
	cQuery += "   AND NUQ_NUMPRO = '"+AllTrim(oM:GetValue('NUQDETAIL','NUQ_NUMPRO'))+"'"
	cQuery += "   AND NUQ_COD   <> '"+oM:GetValue('NUQDETAIL','NUQ_COD')+"'"
//	cQuery += "   AND NSZ_TIPOAS = '"+oM:GetValue('NSZMASTER','NSZ_TIPOAS')+"'"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	If !(cAlias)->( EOF() )
		If (cAlias)->QTDE > 0
			If cProcDpl == '2'
				If !MsgYesNo(STR0085)
					JurMsgErro(STR0086)
					lRet := .F.
				EndIf
			ElseIf cProcDpl == '1'
				JurMsgErro(STR0039)
				lRet := .F.
			EndIf
		EndIf
	End
	
	(cAlias)->( dbcloseArea() )
	
EndIf

RestArea(aArea)

Return lRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuPop(cCajurOri, cCajur)
Função utilizada para não permitir que processo seja origem 
e incidentes dentro da mesma familia de incidentes.
Uso Geral.                                  
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------           
Function MenuPop(cCajurOri, cCajur, oView)
Local oMenu
Local oMenuItem	 := {}
MENU oMenu POPUP
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes do MENU.  	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( oMenuItem, MenuAddItem( STR0062,,, .T.,,,, oMenu, { || JA095Tela(cCajur,'1'),oView:Refresh() },,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( STR0063,,, .T.,,,, oMenu, { || JA095ProcOrig(cCajurOri) },,,,, { || .T. } ) )  

ENDMENU
ACTIVATE POPUP oMenu AT CoordX(), CoordY()
Return NIL              

Static Function CoordX()
Local nRet := 130
//If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
//nRet := 285
//EndIf
Return nRet

Static Function CoordY()
Local nRet := 160
//If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
//nRet := 170
//EndIf
Return nRet
         
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095ProcOrig(cCajur)
Função utilizada para não permitir que processo seja origem e incidentes 
dentro da mesma familia de incidentes.
Uso Geral.                                  
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095ProcOrig(cCajur)                              
Local cRotina := 'JURA095'     
Local aArea   := GetArea()

If !Empty(cCajur)
	NSZ->(DBSetOrder(1))
	
	If NSZ->(dbSeek(xFilial('NSZ') + cCajur))	
		MsgRun(STR0047, STR0061,{|| FWExecView( STR0061, cRotina, 4,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Processo Origem 				
	Endif	

Else
 JurMsgErro( STR0060 )		
EndIf     

RestArea(aArea)

Return NIL        

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Tela(cAssJur, cTela)
Função para visualização e alteração do Incidente 
@Return lRet	.T./.F. As informações são válidas ou não
@sample  
@param cAssJur - Código do assunto jurídico
@param cTela - 1 - Incidentes 2 - Vinculo
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------           
Function JA095Tela(cAssJur, cTela)
Local aArea      := GetArea()
Local aAreaNSZ   := NSZ->( GetArea() )  
Local aAreaNT9   := NT9->( GetArea() )
Local aAreaNUQ   := NUQ->( GetArea() ) 
Local oM         := FWModelActive()
Local nOpc       := oM:GetOperation()                                             
Local cTipoAJ    := oM:GetValue('NSZMASTER','NSZ_TIPOAS') 
Local cIdBrowse  := ''
Local cIdRodape  := ''
Local cQuery     := ''
Local nI         := 0
Local nAt        := 0
Local cTrab      := GetNextAlias()
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aDesdobra  := {}
Local cRotina    := 'JA095Tela'  
Local cTitle     := IIF(cTela == '1', STR0040, STR0066)
Local oBrowse, oColumn, oDlg, oTela, oPnlBrw, oPnlRoda   
Local oBtnIncluir, oBtnAlterar, oBtnExcluir, oBtnVincular, oBtnSair 

if !nOpc == 3
   
  If cTela == '1' //Verificação do tipo de tela para montagem da query   
                  
		cQuery +=	"SELECT NSZ.NSZ_COD, NSZ.NSZ_NUMCAS, NUQ.NUQ_INSATU, NUQ.NUQ_INSTAN, NUQ.NUQ_NUMPRO "
		cQuery +=	"  FROM "+RetSqlName("NSZ")+" NSZ,"+RetSqlName("NUQ")+" NUQ"
		cQuery +=	" WHERE NSZ.NSZ_COD    = NUQ.NUQ_CAJURI "
		cQuery +=	"   AND NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"'"
		cQuery +=	"   AND NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
		cQuery +=	"   AND NUQ.D_E_L_E_T_ = ' '"
		cQuery +=	"   AND NSZ.D_E_L_E_T_ = ' '"
		cQuery += "   AND NSZ.NSZ_CPRORI = '"+cAssJur+"'"  
    cQuery += "   AND NUQ.NUQ_INSATU = '1' "		

		cQuery := ChangeQuery( cQuery )				
	Else				
    cQuery += "SELECT NSZ.NSZ_COD, NSZ.NSZ_NUMCAS, NUQ.NUQ_INSATU, NUQ.NUQ_INSTAN, NUQ.NUQ_NUMPRO "
    cQuery += "  FROM "+RetSqlName("NSZ")+" NSZ,"+RetSqlName("NUQ")+" NUQ"
    cQuery += " WHERE NSZ.NSZ_COD    = NUQ.NUQ_CAJURI " 
    cQuery += "   AND NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
    cQuery += "   AND NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"'"
    cQuery += "   AND NUQ.D_E_L_E_T_ = ' '"
    cQuery += "   AND NSZ.D_E_L_E_T_ = ' '"
    cQuery += "   AND NSZ.NSZ_COD = '"+cAssJur+"'"	
    cQuery += "   AND NUQ.NUQ_INSATU = '1' "			

		cQuery := ChangeQuery( cQuery )			
	Endif	
	
	Define MsDialog oDlg FROM 0, 0 To 400, 600 Title cTitle Pixel style DS_MODALFRAME
	
	nAt := aScan(aDesdobra, {|aX|  aX[1] == PadR( cRotina, 10 ) } )
	
	oTela     := FWFormContainer():New( oDlg )
	cIdBrowse := oTela:CreateHorizontalBox( 84 )
	cIdRodape := oTela:CreateHorizontalBox( 16 )
	oTela:Activate( oDlg, .F. )
	oPnlBrw   := oTela:GeTPanel( cIdBrowse )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )
	
	If !Empty( cRotina )	
		If nAt == 0
			aAdd( aDesdobra, { PadR( cRotina, 10 ) , cQuery, {} } )
		Else
			cQuery := aDesdobra[nAt][2]
		EndIf	
	EndIf
	
	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK {||JA095ALT(AllTrim((cTrab)->(FieldGet(1))),cTela)} NO LOCATE Of oPnlBrw
	
	If !Empty( cRotina )
	
		If nAt == 0
	
			aStru := ( cTrab )->( dbStruct() )
	
			For nI := 1 To Len( aStru )
				aAux    := {}
				aAdd( aAux, aStru[nI][1] )
	
				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf
	
				aAdd( aCampos, aAux )
			Next
	
			If !Empty( cRotina )
				aDesdobra[Len( aDesdobra ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aDesdobra[nAt][3] )
		EndIf
	
	EndIf
	
	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
	Next
	
	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse              


	//Botão Visualizar
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 073 Button oBtnVisual Prompt STR0002;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIS(AllTrim((cTrab)->(FieldGet(1))), cTela))		                                                      
		                                                                                        
	//Botão Alterar
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAlterar Prompt STR0004;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( JA095ALT(AllTrim((cTrab)->(FieldGet(1))), cTela))
	                                                                                     
	//Botão Vincular
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnVincular Prompt STR0052; 
	  Size 25 , 12 Of oPnlRoda Pixel Action ( JA095VIN(cAssJur,cTipoAJ, cTela), oBrowse:DeActivate(.T.), oBrowse:Activate()) 
	
	If cTela == '1'
		//Botão Incluir                                                                                                                      
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnIncluir Prompt STR0003; 
		  Size 25 , 12 Of oPnlRoda Pixel Action (JA095INC(), oBrowse:DeActivate(.T.), oBrowse:Activate())
	Endif
		                                                   
	//Botão Excluir                                                   
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnExcluir  Prompt STR0005 ;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( JA095DEL(AllTrim((cTrab)->(FieldGet(1))), cAssJur, cTela), ;
	                                          oBrowse:DeActivate(.T.), oBrowse:Activate() ) 
	                                                       
	//Botão Sair                                          
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnSair Prompt STR0051;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() ) 	
	
	if nOpc < 3
	  oBtnAlterar:Disable() 
	  oBtnVincular:Disable() 
	  if cTela == '1'
  	  oBtnIncluir:Disable() 
  	Endif  
	  oBtnExcluir:Disable()
	Else
	  oBtnAlterar:Enable() 
	  oBtnVincular:Enable()
	  if cTela == '1'
  	  oBtnIncluir:Enable() 
  	Endif	  
	  oBtnExcluir:Enable()  
	Endif	
		
	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered  

	If nOpc == 3 .Or. nOpc == 4
		oM:LoadValue('NSZMASTER2','NSZ_QTINCI',JA095Qtde(cAssJur,'1'))  
		oM:LoadValue('NSZMASTER2','NSZ_QTVINC',JA095Qtde(cAssJur,'2'))
	EndIf
			
Else   
  If cTela == '1'
    JurMsgErro(STR0057) //Para acessar a tela de incidentes é preciso salvar o registro!
  Else                                                                                    
    JurMsgErro(STR0065) //Para acessar a tela de vinculo é preciso salvar o registro!    
  Endif    
Endif	

RestArea( aAreaNT9 )
RestArea( aAreaNUQ )
RestArea( aAreaNSZ )
RestArea( aArea )        

Return NIL
             
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VIS(cCajur, cTela)
Função para visualização do Incidente 
@Return lRet	.T./.F. As informações são válidas ou não
@sample JA095VIS(NSZ->NSZ_COD)
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA095VIS(cCajur, cTela) 
Local cRotina  := 'JURA095'
Local cMsg     := IIF (cTela == '1', STR0046 , STR0066 )
Local cMsgErro := IIF (cTela == '1', STR0049 , STR0067 )

If !Empty(cCajur)
	NSZ->(DBSetOrder(1))
	
	If NSZ->(dbSeek(xFilial('NSZ') + cCajur))			
 		MsgRun(STR0047, cMsg,{|| FWExecView( cMsg, cRotina, 1,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Incidentes do Processo/Vinculo do Processo 				  		
	Endif	

Else
  JurMsgErro( cMsgErro )		
EndIf

Return NIL      
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095ALT(cCajur, cTela)
Função para visualização e alteração do Incidente 
@Return lRet	.T./.F. As informações são válidas ou não
@sample JA095ALT(NSZ->NSZ_COD)
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA095ALT(cCajur, cTela) 
Local cRotina  := 'JURA095'
Local cMsg     := IIF (cTela == '1', STR0046 , STR0066 )
Local cMsgErro := IIF (cTela == '1', STR0049 , STR0067 )

If !Empty(cCajur)
	NSZ->(DBSetOrder(1))
	
	If NSZ->(dbSeek(xFilial('NSZ') + cCajur))			
 		MsgRun(STR0047, cMsg,{|| FWExecView( cMsg, cRotina, 4,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Incidentes do Processo/Vinculo do Processo 				  		
	Endif	

Else
  JurMsgErro( cMsgErro )		
EndIf

Return NIL      

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DEL(cCajur, cCajurPai, cTela)
Função para desvincular um incidente de seu processo origem
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA095DEL(cCajur, cCajurPai, cTela)  
Local cMsgConf := IIF (cTela == '1', STR0053 , STR0068 ) 
Local cMsgErro := IIF (cTela == '1', STR0049 , STR0067 ) 
                         
If !Empty(cCajur) .And. MsgYesNo(cMsgConf)  
  If cTela == '1'  
    If NSZ->(dbSeek(xFilial('NSZ') + cCajur))	 //Exclusão de Incidente
      RecLock('NSZ', .F.)
      NSZ->NSZ_CPRORI := ''
      MsUnlock()

      If __lSX8
    	  ConFirmSX8()
    	  ApMsgInfo(STR0070) 
      EndIf 
    Else
      JurMsgErro(STR0054)
    Endif 	     
  Else         
    If NVO->(dbSeek(xFilial('NVO') +cCajurPai +cCajur))	//Exclusão de Vinculo
      RecLock('NVO', .F.)
      dbDelete()
      MsUnlock()

      If __lSX8
    	  ConFirmSX8() 
    	  ApMsgInfo(STR0071) 
      EndIf 
    Else
      JurMsgErro(STR0054)
    Endif 	       
  Endif  
Elseif Empty(cCajur)
  JurMsgErro( cMsgErro )		  
EndIf	
	
Return NIL   

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095INC(cCodAJ, cTipoAs, cCGrupo, cCliente, cLoja, 
                           cCaso, cEscri, cCArea, cSubArea, cCordena, 
                           cCAdvg, cCEstag, cComar)
Função que exibe a tela de incidentes.  

@Return lRet NIL
@sample
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA095INC()                                    
Local cRotina     := 'JURA095'                                    
Local nOper       := 3  
Local oM          := FWModelActive()                                                                 
Private cAssJur   := oM:GetValue('NSZMASTER','NSZ_COD')   
Private cTipoAJ   := oM:GetValue('NSZMASTER','NSZ_TIPOAS') 
Private cGrupo    := oM:GetValue('NSZMASTER','NSZ_CGRCLI')
Private cCodCli   := oM:GetValue('NSZMASTER','NSZ_CCLIEN')
Private cCodLoja  := oM:GetValue('NSZMASTER','NSZ_LCLIEN')
Private cNumCaso  := oM:GetValue('NSZMASTER','NSZ_NUMCAS')
Private cCodEsc   := oM:GetValue('NSZMASTER','NSZ_CESCRI')
Private cCodArea  := oM:GetValue('NSZMASTER','NSZ_CAREAJ')
Private cCodSArea := oM:GetValue('NSZMASTER','NSZ_CSUBAR')
Private cCord     := oM:GetValue('NSZMASTER','NSZ_CPART1')
Private cAdvg     := oM:GetValue('NSZMASTER','NSZ_CPART2')
Private cEstag    := oM:GetValue('NSZMASTER','NSZ_CPART3')
Private cComarc   := oM:GetValue('NUQDETAIL','NUQ_CCOMAR')         

INCLUI := .T.
ALTERA := .F.
	
MsgRun(STR0047, STR0046,{|| FWExecView(STR0046,cRotina, nOper,,{|| lRet := .T., lRet},,,aShow) }) //"Carregando..." e "Incidentes do Processos"  
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VIN(cCajurPai,cTipoAs,cTela) 
Função para vincular como incidente um processo já cadastrado
@Return lRet	.T./.F. As informações são válidas ou não
@sample
@author Clóvis Eduardo Teixeira
@since 20/10/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA095VIN(cCajurPai, cTipoAs, cTela)                                    
//Local oM         := FWModelActive()
Local cTitulo    := STR0041 //Incidentes do Processo     
Local oGetNumPro, cGetNumPro := CriaVar('NSZ','NSZ_NUMPRO', .F.)
Local oGetCaso  , cGetCaso   := CriaVar('NSZ','NSZ_NUMCAS', .F.)
Local oGetDetail, cGetDetail := CriaVar('NSZ','NSZ_DETALH', .F.)
Local oGetTombo,  cGetTombo  := CriaVar('NSZ','NSZ_TOMBO' , .F.)  
Local oDescPro, oDescCli, oDescCaso, oDescDetail, oDescTombo, oDescLoja 
Local oPnlPesq, oPnlList, oPnlBtn    
Local oDlg, oLbx    
Local aVetor := {}           
                                               
Private oGetClien, cGetClien := CriaVar('NSZ','NSZ_CCLIEN', .F.)
Private oGetLoja, cGetLoja   := CriaVar('NSZ','NSZ_LCLIEN', .F.)
	                                      
DEFINE MSDIALOG oDlg TITLE STR0048 FROM 0, 0 TO 400, 600 OF oDlg PIXEL //"Pesquisa de Processos"	 	  
	oPnlPesq       := TPanel():New(0,0,'',oDlg,,,,,,0,50)
	oPnlList       := TPanel():New(0,0,'',oDlg,,,,,,0,00)
	oPnlBtn        := TPanel():New(0,0,'',oDlg,,,,,,0,20)
	oPnlPesq:Align := CONTROL_ALIGN_TOP
	oPnlList:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlBtn:Align  := CONTROL_ALIGN_BOTTOM
	                                         
	oDescPro       := TSay():New(003,010,{||RetTitle('NSZ_NUMPRO')},oPnlPesq,,,,,,.T.,,,40,10)
  oGetNumPro     := TGet():New(010,010,{|u| if(Pcount()>0, cGetNumPro := u, cGetNumPro)},oPnlPesq,075,0,;
                    PesqPict('NSZ','NSZ_NUMPRO'),{|| },,,,,,.T.,,,,,,,,,,'cGetNumPro')     

	oDescCli       := TSay():New(003,095,{||RetTitle('NSZ_CCLIEN')},oPnlPesq,,,,,,.T.,,,40,10)
  oGetClien      := TGet():New(010,095,{|u| if(Pcount()>0, cGetClien  := u, cGetClien )},oPnlPesq,050,0,;
                    PesqPict('NSZ','NSZ_CCLIEN'),{|| },,,,,,.T.,,,,,,,,,'SA1','cGetClien',,,,.T.)
                    
	oDescLoja      := TSay():New(003,150,{||RetTitle('NSZ_LCLIEN')},oPnlPesq,,,,,,.T.,,,40,10)
  oGetLoja       := TGet():New(010,150,{|u| if(Pcount()>0, cGetLoja  := u, cGetLoja )},oPnlPesq,040,0,;
                    PesqPict('NSZ','NSZ_LCLIEN'),{|| },,,,,,.T.,,,,,,,,,,'cGetLoja',,,,.T.)                    

	oDescCaso      := TSay():New(003,200,{||RetTitle('NSZ_NUMCAS')},oPnlPesq,,,,,,.T.,,,40,10)
  oGetCaso       := TGet():New(010,200,{|u| if(Pcount()>0, cGetCaso   := u, cGetCaso  )},oPnlPesq,050,0,;
                    PesqPict('NSZ','NSZ_NUMCAS'),{|| },,,,,,.T.,,,,,,,,,'NVEPES','cGetCaso',,,,.T.)                                           
                    
	oDescDetail    := TSay():New(023,010,{||RetTitle('NSZ_DETALH')},oPnlPesq,,,,,,.T.,,,40,10)                  	
  oGetDetail     := TMultiget():New(030,10,{|u| if(Pcount()>0, cGetDetail := u, cGetDetail) },oPnlPesq,135,12,,,,,,.T.)                                              

	oDescTombo     := TSay():New(023,150,{||RetTitle('NSZ_TOMBO')},oPnlPesq,,,,,,.T.,,,40,10)                    
  oGetTombo      := TGet():New(030,150,{|u| if(Pcount()>0, cGetTombo  := u, cGetTombo )},oPnlPesq,100,0,;
                    PesqPict('NSZ','NSZ_TOMBO'),{|| },,,,,,.T.,,,,,,,,,,'cGetTombo')   		                      
  
  oLbx := MsNewGetDados():New(000,000,000,000,0,,,,,,,,,,oPnlList,ListaHead(),{})
  oLbx:oBrowse:blDblClick := {||VincProc(GetListaCod(oLbx), cCajurPai,cTela), oDlg:End()}
	oLbx:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oLbx:ACOLS := ListaCol(oLbx:aHEADER)
	oLbx:Refresh()  

  @ oPnlPesq:nTop+ 010, oPnlPesq:nLeft+ 263 Button oBtnPesquisar Prompt STR0001; //Botão Pesquisar
    Size 25,12 Of oPnlPesq Pixel Action AtuLista(oLbx, cTipoAs, cCajurPai, cTela, cGetNumPro, ;
                                                 cGetClien, cGetLoja, cGetCaso, cGetDetail, cGetTombo) 		
                                                                                                  
  @ oPnlPesq:nTop+ 030, oPnlPesq:nLeft+ 263 Button oBtnLimpar Prompt STR0072; //Botão Limpar
    Size 25,12 Of oPnlPesq Pixel Action {||cGetNumPro := CriaVar('NSZ','NSZ_NUMPRO', .F.), cGetClien  := CriaVar('NSZ','NSZ_CCLIEN', .F.),;
                                           cGetLoja   := CriaVar('NSZ','NSZ_LCLIEN', .F.), cGetCaso   := CriaVar('NSZ','NSZ_NUMCAS', .F.),; 
                                           cGetDetail := CriaVar('NSZ','NSZ_DETALH', .F.), cGetTombo  := CriaVar('NSZ','NSZ_TOMBO' , .F.) }
    
  @ oPnlBtn:nTop + 005, oPnlBtn:nLeft + 221 Button oBtnVincular Prompt STR0052; //Botão Vincular
    Size 25,12 Of oPnlBtn  Pixel Action Eval({||VincProc(GetListaCod(oLbx), cCajurPai,cTela), oDlg:End()}) 
    
  @ oPnlBtn:nTop + 005, oPnlBtn:nLeft + 273 Button oBtnSair Prompt STR0051; //Botão Sair 
    Size 25,12 Of oPnlBtn  Pixel Action oDlg:End()
	
	Activate MsDialog oDlg Center  
      
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaHead()
Função utilizada para configurar o cabeçalho da lista
Uso Geral.                                  
@Return		aHead	Array com o cabeçalho
@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaHead()
Local aHead  := {}
Local nUsado := 0
Local nI

aStru := NSZ->( dbStruct() )
	
For nI:=1 To Len(aStru)
	IF AllTrim(aStru[nI][1]) $ 'NSZ_COD,NSZ_CCLIEN,NSZ_NUMCAS,NSZ_NUMPRO'
		aAdd( aHead, { ;
		AllTrim( RetTitle( aStru[nI][1] ) ),;// 01 - Titulo
		aStru[nI][1],;          			 // 02 - Campo
		FieldDic(aStru[nI][1],7,"NUE"),;     // 03 - Picture
		aStru[nI][3],;    				     // 04 - Tamanho
		aStru[nI][4],;    					 // 05 - Decimal
		FieldDic(aStru[nI][1],14,"NUE"),;    // 06 - Valid
		X3Uso(aStru[nI][1],"NUE"),;    	     // 07 - Usado
		aStru[nI][2],;    				     // 08 - Tipo
		""         , ;    					 // 09 - F3
		""    , ;    						 // 10 - Contexto
		FieldDic(aStru[nI][1],10,"NUE"),;    // 11 - ComboBox
		FieldDic(aStru[nI][1],11,"NUE"),;    // 12 - Relacao
		FieldDic(aStru[nI][1],15,"NUE"),;    // 13 - Alterar
		""     , ;                           // 14 - Visual
		""      } )                          // 15 - Valid Usuario           
	 ENDIF

Next
Return aHead

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaCol(aHead, cTipoAs, cCajur, cTela, cNumPro, 
                           cClien, cLoja, cCaso, cDetail, cTombo) 
Função utilizada para preencher a lista.
Uso Geral.                                  
@author Clóvis Eduardo Teixeira
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaCol(aHead, cTipoAs, cCajur, cTela, cNumPro, ;
                         cClien, cLoja, cCaso, cDetail, cTombo)
Local aCol   := {}
Local aArea  := GetArea()
Local nCols  := 0
Local cLista := GetNextAlias()
Local nX     := 0
Local nQtd   := 0
Local cSQL	 := ''
//Local nIncid := 0

Default cTipoAs   := ''
Default cCajur    := ''
Default cTela     := ''
Default cNumPro   := ''
Default cClien    := ''
Default cLoja     := ''
Default cCaso     := ''
Default cDetail   := ''
Default cTombo    := ''

If Empty(cNumPro) .And. Empty(cClien) .And. Empty(cCaso) .And. Empty(cDetail) .And. Empty(cTombo)
	cSQL := "SELECT NSZ_COD,NSZ_CCLIEN,NSZ_NUMCAS FROM " + RetSqlname('NSZ') + " WHERE 1=2"
Else
	cSQL := "SELECT NSZ_COD,NSZ_CCLIEN,NSZ_NUMCAS, NUQ_NUMPRO"
	cSQL += "  FROM "+RetSqlName("NSZ")+" NSZ,"+RetSqlName("NUQ")+" NUQ"
	cSQL += " WHERE NSZ.NSZ_COD    = NUQ.NUQ_CAJURI
	cSQL += "   AND NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cSQL += "   AND NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
	cSQL += "   AND NUQ.D_E_L_E_T_ = ' '"
	cSQL += "   AND NSZ.D_E_L_E_T_ = ' '"
	cSQL += "   AND NSZ.NSZ_CPRORI = ' '"
	cSQL += "   AND NSZ.NSZ_COD <> '"+cCaJur+"'"
	
	If !Empty(cNumPro)
		cSQL += " AND NUQ.NUQ_NUMPRO LIKE "+"'%" +AllTrim(cNumPro)+ "%'"
	Endif
	
	if !Empty(cClien)
		cSQL += " AND NSZ.NSZ_CCLIEN = '"+cClien+"' AND NSZ.NSZ_LCLIEN = '"+cLoja+"'
	Endif
	
	if !Empty(cCaso)
		cSQL += " AND NSZ.NSZ_NUMCAS = '"+cCaso+"'
	Endif
	
	/*  if !Empty(cDetail)
	cSQL += " AND NSZ.NSZ_DETALH = "+"'%" +AllTrim(cDetail)+ "%'"
	Endif
	*/
	if !Empty(cTombo)
		cSQL += " AND NSZ.NSZ_TOMBO LIKE "+"'%" +AllTrim(cTombo)+ "%'"
	Endif
	

	
	if cTela == '1'
		cSQL += "   AND NUQ.NUQ_INSATU = '1' "
		cSQL += "   AND NSZ.NSZ_COD NOT IN (SELECT NSZ_COD "
		cSQL += "                             FROM "+RetSqlName("NSZ")
		cSQL += "                            WHERE NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
		cSQL += "                              AND NSZ.D_E_L_E_T_ = ' '"
		cSQL += "                              AND NSZ.NSZ_CPRORI <> '')"		
   //  	cSQL += "   AND NSZ_TIPOAS IN (" + JurSetTS(oCmbConfig, .F.) + ")" 		
//  	cSQL += "   AND NSZ_TIPOAS IN (" + JurSetInc() + ")" 				
	Elseif cTela == '2'
		cSQL += "   AND NUQ.NUQ_INSATU = '1' "
		cSQL += "   AND NSZ.NSZ_COD NOT IN (SELECT NVO_CAJUR1 "
		cSQL += "                             FROM "+RetSqlName("NVO")
		cSQL += "                            WHERE NVO_FILIAL = '"+xFilial("NVO")+"'"
		cSQL += "                              AND D_E_L_E_T_ = ' ' "
		cSQL += "                              AND NVO_CAJUR2 = '"+cCaJur+"')"
		cSQL += "   AND NUQ.NUQ_INSATU = '1'  "
//  	cSQL += "   AND NSZ_TIPOAS IN (" + JurSetInc() + ")" 				
	Endif
	
//	If __CUSERID <> "000000"
//		cSQL += " AND NSZ.NSZ_TIPOAS IN ("+ JurTpAsJr(__CUSERID) +") "	
//    Endif
Endif

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

dbSelectArea(cLista)
(cLista)->(dbGoTop())


NSZ->(DBSetOrder(1))

While (cLista)->(!Eof())
	aAdd(aCol,Array(LEN(aHead)+1))
	nCols++
	nQtd++
	
	For nX := 1 To LEN(aHead)
		NSZ->(dbSeek(xFilial('NSZ')+(cLista)->NSZ_COD))
		If ( aHead[nX][10] != "V")
			aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))
		Else
			aCol[nCols][nX] := CriaVar(aHead[nX][2],.T.)
		Endif
	Next nX
	
	aCol[nCols][LEN(aHead)+1] := .F.
	dbSelectArea(cLista)
	(cLista)->(dbSkip())

End

(cLista)->( dbCloseArea() )
RestArea( aArea )

Return aCol


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetInc

Função utilizada para preencher a lista dos processos por perfil selecionado
Uso Geral.                                  
@author Paulo Borges
@since 06/01/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetInc()

Local lset
Local cPesq     := oCmbConfig:cValor


if at("Contencioso",cPesq) == 0
   lset := "02"
else
   lset := "01"
endif          


Return(lset)


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuLista(oLbx, cTipoAs, cCajurPai, cTela, cGetNumPro, 
cGetClien, cGetLoja, cGetCaso, cGetDetail, cGetTombo
Função utilizada para preencher a lista.
Uso Geral.                                  
@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuLista(oLbx, cTipoAs, cCajur, cTela, cNumPro,; 
                         cClien, cLoja, cCaso, cDetail, cTombo)
	
	oLbx:ACOLS := ListaCol(oLbx:aHEADER, cTipoAs, cCajur, cTela, cNumPro,; 
                         cClien, cLoja, cCaso, cDetail, cTombo)
	oLbx:Refresh()
	
Return Nil       

//-------------------------------------------------------------------
/*/{Protheus.doc} VincProc(cCajur,cCajurPai,cTela)
Função utilizada para vincular um incidente ao processo origem
Uso Geral.                                  
@param cCajur - Código do incidente
@param cCajurPi - Código do processo origem
@author Clóvis Eduardo Teixeira
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VincProc(cCajur, cCajurPai, cTela)      
Local cMsg  := IIF (cTela == '1', STR0055 , STR0069 ) 

if !Empty(cCajur)

  If MsgYesNo(cMsg)	  
    //Incidentes do Processo 
    If cTela == '1' .And. NSZ->(dbSeek(xFilial('NSZ') + cCajur))
      If  lIncdtTOK(cCajurPai, cCajur)	  	  	  
	    RecLock('NSZ', .F.)
	    NSZ->NSZ_CPRORI := cCajurPai 
	    MsUnlock()	  		    
	 	ApMsgInfo(STR0059)     	
      Endif                        
       
  	//Vinculo entre Processos
	Else	  	  
	  RecLock('NVO', .T.)
	  NVO->NVO_CAJUR1 := cCajurPai 
	  NVO->NVO_CAJUR2 := cCajur 
	  MsUnlock()
		 
	  RecLock('NVO', .T.)		  
	  NVO->NVO_CAJUR2 := cCajurPai 
	  NVO->NVO_CAJUR1 := cCajur		  
	  MsUnlock()				 
 	  ApMsgInfo(STR0059)     					 	    		    			
    Endif  	
  Else
	JurMsgErro(STR0050)
  Endif	
End	
	                                          
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GetListaCod(oLstPesq)
Função utilizada para pegar o código(NSZ_COD) do registro.
Uso Geral.                                  
@author Clóvis Eduardo Teixeira   
@param oLstPesq - Objeto ListBox
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetListaCod(oLstPesq)         
Local nPos := 1 
Local nX

For nX := 1 To LEN(oLstPesq:aHeader)
  if AllTrim(oLstPesq:aHeader[nX][2]) == 'NSZ_COD'
    nPos := nX
    Exit
  Endif  
Next  

Return IIF( LEN(oLstPesq:aCols)>0, oLstPesq:aCols[oLstPesq:NAT][nPos], )
//-----------------------------------------------------------------------
/*/{Protheus.doc} lIncdtTOK(cProcOrigem, cIncidente)
Função utilizada para não permitir que processo seja origem e incidentes 
dentro da mesma familia de incidentes.
Uso Geral.                                  
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function lIncdtTOK(cProcOrigem, cIncidente)
Local lRet      := .T.
Local cAliasQry := GetNextAlias()

 BeginSql Alias cAliasQry    
	
   SELECT NSZ.NSZ_COD, NSZ.NSZ_CPRORI 
     FROM %table:NSZ% NSZ
    WHERE NSZ.NSZ_COD    = %Exp:cProcOrigem%
      AND NSZ.NSZ_FILIAL = %XFilial:NSZ%
      AND NSZ.%notDEL%	                           			
   		 		
 EndSql
 dbSelectArea(cAliasQry)  
	
 if !Empty((cAliasQry)->NSZ_CPRORI)	
   lRet:= lIncdtTOK((cAliasQry)->NSZ_CPRORI, cIncidente)
       	    
 Elseif cIncidente == (cAliasQry)->NSZ_COD      
   JurMsgErro(STR0058)
   lRet := .F.                   
 Endif    
           
 (cAliasQry)->( dbCloseArea() )  
 cAliasQry := GetNextAlias()

Return lRet                                                             

//----------------------------------------------------------------------
/*/{Protheus.doc} JA095Ini(cCajur)
Função inicial para encerramento de desdobramentos automático
Uso Geral.                      
@param cCajur - Código do Assunto Jurídico          
@author Clóvis Eduardo Teixeira 
@since 05/11/09
@version 1.0
/*/
//----------------------------------------------------------------------                   
Function JA095Ini(cCajur)
Local lRet := .T.

cCajurPai := JurCodPai(cCajur)   
If ALTERA
	lRet := JA095EncInc(cCajurPai)
	lRet := JA095UpdInc(cCajurPai)
Endif	

Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} JA095EncInc(cCajur)
Função que verifica se o assunto jurídico possui incidentes vinculados, 
caso tenha ele efetua o encerramento automatico dos incidentes.
Uso Geral.
@param cCajur - Código do Assunto Jurídico                                  
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//----------------------------------------------------------------------
Static Function JA095EncInc(cCajur)
Local cAliasQry := GetNextAlias() 
Local lRet      := .T.          

  BeginSql Alias cAliasQry
  	SELECT NSZ.NSZ_COD 
  	  FROM %Table:NSZ% NSZ
     WHERE NSZ.NSZ_CPRORI = %Exp:cCajur%
	     AND NSZ.NSZ_FILIAL = %xFilial:NSZ%  
   		 AND NSZ.%notDEL%
	EndSql   	
	dbSelectArea(cAliasQry)	  
		
  While !(cAliasQry)->( EOF())  
    lRet := JA095UpdInc((cAliasQry)->NSZ_COD)
    lRet := JA095EncInc((cAliasQry)->NSZ_COD)   
		(cAliasQry)->( dbSkip())		
	End    
		
(cAliasQry)->(dbCloseArea())  
cAliasQry := GetNextAlias()			
	
Return lRet	

//----------------------------------------------------------------------
/*/{Protheus.doc} JA095UpdInc(cCajur)
Função que encerra o processo e preenche as informações de encerramento 
de acordo com os dados preenchidos no oModel
Uso Geral.                                  
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//----------------------------------------------------------------------                  
Static Function JA095UpdInc(cCajur) 
Local oModel    := FWModelActive()
Local dDtEnc    := oModel:GetValue('NSZMASTER','NSZ_DTENCE')
Local cMoeda    := oModel:GetValue('NSZMASTER','NSZ_CMOFIN')
Local cVlFinal  := oModel:GetValue('NSZMASTER','NSZ_VLFINA')
Local cMotivo   := oModel:GetValue('NSZMASTER','NSZ_CMOENC')
Local cDetalhe  := oModel:GetValue('NSZMASTER','NSZ_DETENC')
Local cUserEnc  := oModel:GetValue('NSZMASTER','NSZ_USUENC')     
Local aArea     := GetArea()
Local aAreaNSZ  := NSZ->(GetArea() )  
Local aAreaNT9  := NT9->(GetArea() )
Local aAreaNUQ  := NUQ->(GetArea() )
Local lRet      := .T.                  
                         
	If NSZ->(dbSeek(xFilial('NSZ') + cCajur))	
	  RecLock('NSZ', .F.)
		  NSZ->NSZ_DTENCE := dDtEnc 
		  NSZ->NSZ_CMOFIN := cMoeda 
		  NSZ->NSZ_VLFINA := cVlFinal
		  NSZ->NSZ_CMOENC := cMotivo 
		  NSZ->NSZ_DETENC := cDetalhe
		  NSZ->NSZ_USUENC := cUserEnc 
		  NSZ->NSZ_SITUAC := '2'
	  MsUnlock()
	
	  If __lSX8
	  	ConFirmSX8()
	  EndIf 
	Else
	  JurMsgErro(STR0054)     
	  lRet := .F.
	Endif  
	
  RestArea( aAreaNT9 )
  RestArea( aAreaNUQ )
	RestArea( aAreaNSZ )
	RestArea( aArea )  	
	                       
Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuAnexos
Monta o menu de opções de anexos
Uso no cadastro de Assunto Jurídico.

@author Juliana Iwayama Velho
@since 11/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function MenuAnexos()
Local oMenuAnexo
Local oMenuItem	 := {}
MENU oMenuAnexo POPUP

aAdd( oMenuItem, MenuAddItem( STR0007,,, .T.,,,, oMenuAnexo, { || JURANEXDOC("NSZ","NSZMASTER","NSZ_COD","NSZ_COD") },,,,, { || .T. } ) )
aAdd( oMenuItem, MenuAddItem( STR0014,,, .T.,,,, oMenuAnexo, { || JURANEXDOC("NSZ","NSZMASTER","NSZ_COD","NSZ_COD","NUQ","NUQDETAIL","NUQ_COD") },,,,, { || .T. } ) )  

ENDMENU
ACTIVATE POPUP oMenuAnexo AT CoordXAnex(), CoordY()
Return NIL              

//-------------------------------------------------------------------
/*/{Protheus.doc} CoordXAnex
Monta as coordenadas do menu de anexos
Uso no cadastro de Assunto Jurídico.

@author Juliana Iwayama Velho
@since 11/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CoordXAnex()
Local nRet := 180
//If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
//	nRet := 385
//EndIf
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU095CAS
Filtra a consulta padrão de caso conforme o cliente
Uso na pesquisa de processo da tela de vinculo.
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 13/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU095CAS()
Local cRet := "@#@#" 

	If !(Empty(cGetClien) .And. Empty(cGetLoja)) 
		cRet := "@#NVE->NVE_CCLIEN == '"+cGetClien+"' .AND. NVE->NVE_LCLIEN == '"+cGetLoja+"'@#"
	EndIF	

Return cRet         

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095ENVOL
Validação dos campos de Envolvido
Uso na pesquisa de processo para vinculo.
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 13/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095ENVOL()
Local oModel     := FWModelActive()
Local oModelNT9  := oModel:GetModel('NT9DETAIL')
Local aArea      := GetArea()
Local nEnvolvido := 0   
Local lRet       := .T.
Local nI            

For nI := 1 To oModelNT9:GetQtdLine()

 oModelNT9:GoLine( nI )	

  If !oModelNT9:IsDeleted() .and. !Empty(oModelNT9:GetValue('NT9_TIPOEN'))
		nEnvolvido++ 
	EndIf    	
	
	
	If oModelNT9:IsDeleted() 
		DbSelectArea("NT2")
		DbSetOrder(3)
		If DbSeek(xFilial("NT2")+NSZ->NSZ_COD+oModelNT9:acols[nI][2])
			lRet:=.F.    
			Help(2,'','Há garantia relacionada com esse        envolvido.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	
		If lRet
			DbSelectArea("NSY")
			DbSetOrder(3)
			If DbSeek(xFilial("NSY")+NSZ->NSZ_COD+oModelNT9:acols[nI][2])
				lRet:=.F.    
				Help(2,'','Há valores em discussão relacionado com esse envolvido.','Efetue primeiramente a exclusão do      relacionamento.')
			Endif   
		Endif  
	
	Endif
	
		 	
Next
		
If nEnvolvido == 0 		
	JurMsgErro(STR0073)
	lRet:= .F.		
EndIf	

RestArea( aArea )

Return lRet		

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095TIPOP
Preenchimento automatico do tipo de processo (principal ou incidente)
Uso no cadastro de Processos.

@return 	cRet   Descrição do tipo do processo	 

@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095TIPOP()
Local cRet := ''
If !Empty(  M->NSZ_CPRORI )
	cRet := STR0075
Else               
	cRet := STR0074
EndIf
Return cRet
                          
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095IncOk
Preenchimento automatico do tipo de processo (principal ou incidente)
Uso no cadastro de Processos.
@return 	cRet   Descrição do tipo do processo	 
@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095IncOk(cCajur)
Local cAliasQry := GetNextAlias() 
Local lRet      := .T.          

  BeginSql Alias cAliasQry
  	SELECT NSZ.NSZ_COD 
  	  FROM %Table:NSZ% NSZ
     WHERE NSZ.NSZ_CPRORI = %Exp:cCajur%
	     AND NSZ.NSZ_FILIAL = %xFilial:NSZ%  
   		 AND NSZ.%notDEL%
	EndSql   	
	dbSelectArea(cAliasQry)	  
	
	If !(cAliasQry)->(EOF())
   	JurMsgErro(STR0076)
	  lRet := .F.
	Endif
		
(cAliasQry)->(dbCloseArea())  
cAliasQry := GetNextAlias()			
	
Return lRet	           

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VincOk
Preenchimento automatico do tipo de processo (principal ou incidente)
Uso no cadastro de Processos.
@return 	cRet   Descrição do tipo do processo	 
@author Juliana Iwayama Velho
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095VincOk(cCajur)
Local cAliasQry := GetNextAlias() 
Local lRet      := .T.          

//Validação desabilitada -> referente a rotina de vinculados.

/*  BeginSql Alias cAliasQry   		 
   SELECT NVO.NVO_CAJUR1, NVO.NVO_CAJUR2
     FROM %Table:NVO% NVO
	  WHERE (NVO.NVO_CAJUR1 = %Exp:cCajur% OR NVO_CAJUR2 = %Exp:cCajur%)   	
      AND NVO.NVO_FILIAL  = %xFilial:NSZ%  
  	  AND NVO.%notDEL%	  	    		 
	EndSql   	
	dbSelectArea(cAliasQry)	  
	
	If !(cAliasQry)->(EOF())
   	JurMsgErro(STR0076)
	  lRet := .F.
	Endif
		
(cAliasQry)->(dbCloseArea())  
cAliasQry := GetNextAlias()			*/
	
Return lRet	   

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA095NVE            
Filtra a consulta padrão de caso pelo cliente, loja e situação em andamento
Uso Geral.
Return lRet	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 30/09/09
@version 1.0
/*/
//-------------------------------------------------------------------                                                   
Function JA095NVE()
Local lRet := .T.
Local oModel

	If IsPesquisa()

	  If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN))
			lRet := (NVE->NVE_CCLIEN == M->NSZ_CCLIEN) .AND. (NVE->NVE_LCLIEN == M->NSZ_LCLIEN)
		EndIF

	Else    
    	oModel  := FWModelActive()
		lRet := (NVE->NVE_CCLIEN ==  M->NSZ_CCLIEN) .AND. (NVE->NVE_LCLIEN ==  M->NSZ_LCLIEN) .AND.;
				(NVE->NVE_SITUAC == '1')
	EndIf

Return lRet       

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NumCas
Validação do campo de numero do caso de acordo com o parametro MV_JCASO1
Uso no cadastro de Processos.
@return lRet   	 
@author Clóvis Eduardo Teixeira
@since 03/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NumCas()
Local lRet     := .T.
Local oModel   := FWModelActive()
Local cCliente := oModel:GetValue('NSZMASTER','NSZ_CCLIEN')
Local cLoja    := oModel:GetValue('NSZMASTER','NSZ_LCLIEN')
Local cNumCaso := oModel:GetValue('NSZMASTER','NSZ_NUMCAS')
//--------------------------------------------------------------------
if SuperGetMV('MV_JCASO1',, '1') == '2' 
  lRet := ExistCPo('NVE', cNumCaso, 4) .Or. Vazio()
Else
  lRet := ExistCpo('NVE',cCliente +cLoja +cNumCaso,2) .OR. Vazio()
Endif
  
if !lRet  
  JurMsgErro(STR0078)
Endif     

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NCaso()
Função responsável pela geração automática de Caso
Uso no cadastro de Processos.
@return lRet   	 
@author Clóvis Eduardo Teixeira
@since 07/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095NCaso()                  
Local oModel, oModelNSZ, oAux, oStruct  
Local aAux	   := {}    
Local aCampos  := {}        
Local nI       := 0
Local nPos     := 0    
Local lRet     := .T.   
Local cNumcas  := ''    
Local cCliente := ''
Local cLoja    := ''
Local cContra  := ''  

oModelNSZ := FWModelActive()
cCliente  := oModelNSZ:GetValue("NSZMASTER","NSZ_CCLIEN")   
cLoja     := oModelNSZ:GetValue("NSZMASTER","NSZ_LCLIEN")
cProc     := oModelNSZ:GetValue("NSZMASTER","NSZ_COD")
cNumProc  := oModelNSZ:GetValue("NSZMASTER","NSZ_NUMPRO")

cSituac   := oModelNSZ:GetValue("NSZMASTER","NSZ_SITUAC")		
cDetenc   := oModelNSZ:GetValue("NSZMASTER","NSZ_DETENC")
//cContra   := JurGetCon(cCliente, cLoja)
                                             
//if cContra <> ''
	oModel  := FWLoadModel("JURA070")
	oModel:SetOperation(3)
	oModel:Activate()

	oAux    := oModel:GetModel("NVEMASTER")
	oStruct := oAux:GetStruct()
	aAux	  := oStruct:GetFields()
	cNumCas := GETSXENUM("NVE","NVE_NUMCAS")
	
	aAdd( aCampos, { "NVE_CCLIEN", cCliente } )
	aAdd( aCampos, { "NVE_LCLIEN", cLoja } )
	aAdd( aCampos, { "NVE_NUMCAS", cNumCas })
	aAdd( aCampos, { "NVE_TITULO", ("Caso: "+cNumCas+" / Processo: "+cNumProc)})//JA095TCaso(oModelNSZ) })  
//    aAdd( aCampos, { "NVE_DTENCE" , Date() } )  
//  aAdd( aCampos, { "NVE_ENCHON", '2'     } )     
//	aAdd( aCampos, { "NVE_ENCDES", '2'     } )     
	aAdd( aCampos, { "NVE_ENCTAB", '1'     } ) 
//	aAdd( aCampos, { "NVE_EXITO" , '2'     } ) 
	aAdd( aCampos, { "NVE_VIRTUA", '2'     } ) 
	aAdd( aCampos, { "NVE_LANTS",  '1'     } )
	aAdd( aCampos, { "NVE_LANDSP", '1'     } )
	aAdd( aCampos, { "NVE_LANTAB", '1'     } )
	aAdd( aCampos, { "NVE_LITIS",  '2'     } )
	aAdd( aCampos, { "NVE_DTENTR", Date()  } )  
	aAdd( aCampos, { "NVE_NUMPRO", cNumProc  } )  
	
	If FunName() <> "ATUVER"
		If INCLUI .And. cSituac == "2"
    		aAdd( aCampos, { "NVE_SITUAC" , cSituac     } ) 
    		aAdd( aCampos, { "NVE_DETENC" , cDetenc     } ) 
	    Endif
	Endif
	
	For nI := 1 To Len( aCampos )                                          
	  If ( nPos := aScan( aAux, {|x| AllTrim(x[3]) == AllTrim(aCampos[nI][1] ) } ) ) > 0    
	  	If !(lAux := oModel:SetValue("NVEMASTER", aCampos[nI][1], aCampos[nI][2] ) )        
	    	lRet := .F.
		    Exit      	    
	  	Endif                                                                                  	
	  Endif  
	Next nI    
	
  If lRet           
		If ( lRet := oModel:VldData())
			oModel:CommitData() 
			If Type('Altera') != "U"
				If !Altera .And. __lSX8
					ConFirmSX8()
				EndIf
			EndIf
			If Funname() <>"ATUVER"
				oModelNSZ:LoadValue("NSZMASTER","NSZ_NUMCAS",cNumCas)  
			Else  
		    	RecLock('NSZ', .F.)		 
				NSZ_NUMCAS:= cNumCas
		   		MsUnlock()
		    Endif  
		  
		EndIf	    
	Else
	  aErro := oModel:GetErrorMessage()          
	EndIf
	oModel:DeActivate()
//Else
//  lRet := .F.
//  JurMsgErro(STR0084)
//	Endif	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095GetCaso()
Função responsável pela composição do titulo do Caso
Uso no cadastro de Processos.
@return cTitulo Titulo do Caso   	 
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095TCaso(oModel)     
Local cTitulo   := ''  
Local cAliasMaster := ''
Local cAliasQry := GetNextAlias()   
Local cTipoAj   := oModel:GetValue("NSZMASTER","NSZ_TIPOAS")
Local cAreaJur  := oModel:GetValue("NSZMASTER","NSZ_CAREAJ")   

BeginSql Alias cAliasQry

  SELECT NRQ_CAMPO, NRQ_ABREV, NRQ_QTDCAR, NRQ_SEPARA
    FROM %table:NRQ% NRQ
   WHERE NRQ_CTIPAS = %Exp:cTipoAj%
     AND NRQ_CAREA  = %Exp:cAreaJur% 
     AND NRQ_FILIAL = %xFilial:NRQ%
     AND NRQ.%NotDel%
   ORDER BY NRQ_POSICA     
   
EndSql  

dbSelectArea(cAliasQry)     
(cAliasQry)->(dbGoTop())

If (cAliasQry)->(EOF())                 
  cTitulo := rTrim(SubStr(JA095Aut(oModel),1,20))+'/'+ rTrim(SubStr(JA095Reu(oModel),1,20))+'/'+rTrim(SubStr(Ja095NPro(oModel),1,20))  
Else 
  While !(cAliasQry)->( EOF())             
		Do case
			Case SubStr((cAliasQry)->NRQ_CAMPO,1,3) == 'NSZ'
			  cAliasMaster := "NSZMASTER"
			Case SubStr((cAliasQry)->NRQ_CAMPO,1,3) == 'NT9'
			  cAliasMaster := "NT9DETAIL"
			Case SubStr((cAliasQry)->NRQ_CAMPO,1,3) == 'NUQ'
				cAliasMaster := "NUQDETAIL"
		End Case  
  
    If (cAliasQry)->NRQ_QTDCAR == 'S'        
      cTitulo += rTrim(SubStr(oModel:GetValue(cAliasMaster,(cAliasQry)->NRQ_CAMPO),1,(cAliasQry)->NRQ_QTDCAR))
    Else
      cTitulo += rTrim(oModel:GetValue(cAliasMaster,(cAliasQry)->NRQ_CAMPO))  
    Endif
   
    If !Empty((cAliasQry)->NRQ_SEPARA)
      cTitulo += (cAliasQry)->NRQ_SEPARA  
    Endif                              
    (cAliasQry)->(dbSkip())
  End  
Endif 

(cAliasQry)->( dbCloseArea() )  
cAliasQry := GetNextAlias()
                            
Return cTitulo  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Aut(cCajur)
Informa o nome do autor principal do processo
Uso no cadastro de Processos.             
@param  oModel Modelo de dados do cadastro de processo
@return cAutor   	 
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA095Aut(oModel)
Local cAutor := '' 
Local nI     

	oModelGrid := oModel:GetModel("NT9DETAIL")
	
	For nI := 1 To Len( oModelGrid:aCols )
		
		If !oModelGrid:IsDeleted( nI ) .And. oModelGrid:GetValue('NT9_TIPOEN', nI) == '1' .And. oModelGrid:GetValue('NT9_PRINCI', nI) == '1'
			cAutor := (oModelGrid:GetValue('NT9_NOME', nI)) 
			Exit
		EndIf
		
	Next	

Return cAutor
                   
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095GetCaso()
Informa o nome do réu principal do processo 
Uso no cadastro de Processos.               
@param  oModel Modelo de dados do cadastro de processo
@return cReu   	 
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------   
Static Function JA095Reu(oModel)
Local cReu := '' 
Local nI     

	oModelGrid := oModel:GetModel("NT9DETAIL")
	
	For nI := 1 To Len( oModelGrid:aCols )
		
		If !oModelGrid:IsDeleted( nI ) .And. oModelGrid:GetValue('NT9_TIPOEN', nI) == '2' .And. oModelGrid:GetValue('NT9_PRINCI', nI) == '1'
			cReu := (oModelGrid:GetValue('NT9_NOME', nI)) 
			Exit
		EndIf
		
	Next	

Return cReu
                       
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095NPro(oModel)
Informa o número do processo da instância atual
Uso no cadastro de Processos.  
@param  oModel Modelo de dados do cadastro de processo
@return cNumPro   	 
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------   
Static Function JA095NPro(oModel)
Local cNumPro := ''   
Local nI     

	oModelGrid := oModel:GetModel("NUQDETAIL")
	
	For nI := 1 To Len( oModelGrid:aCols )
		
		If !oModelGrid:IsDeleted( nI ) .And. oModelGrid:GetValue('NUQ_INSATU', nI) == '1' 
			cNumPro := (oModelGrid:GetValue( 'NUQ_NUMPRO', nI ))
			Exit
		EndIf
		
	Next	

Return cNumPro                                                                                           
              
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095EncAut(oModel)
Encerra o caso automáticamente ao encerrar o processo.
Uso no cadastro de Processos.  
@param  oModel Modelo de dados do cadastro de processo
@return lRet   	 
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095EncAut(oModel)               
Local cCliente  := oModel:GetValue('NSZMASTER','NSZ_CCLIEN')
Local cLoja     := oModel:GetValue('NSZMASTER','NSZ_LCLIEN')
Local cNumCas   := oModel:GetValue('NSZMASTER','NSZ_NUMCAS')
Local cDtEnc    := oModel:GetValue('NSZMASTER','NSZ_DTENCE')
Local cMotivo   := oModel:GetValue('NSZMASTER','NSZ_CMOENC')
Local lRet      := .T.    
Local lEnc      := .T.         
Local cAliasQry := GetNextAlias()   

BeginSql Alias cAliasQry

  SELECT NSZ_SITUAC
    FROM %Table:NSZ% NSZ
   WHERE NSZ_CCLIEN = %Exp:cCliente%
     AND NSZ_LCLIEN  = %Exp:cLoja% 
     AND NSZ_NUMCAS = %Exp:cNumCas%      
     AND NSZ_FILIAL = %xFilial:NSZ%
     AND NSZ.%NotDel%
   
EndSql  

dbSelectArea(cAliasQry)     
(cAliasQry)->(dbGoTop())

While !(cAliasQry)->( EOF()) 
  if (cAliasQry)->NSZ_SITUAC == '1'
    lEnc := .F.
    Exit 
  Endif    
  (cAliasQry)->( dbSkip())
End

If NVE->(dbSeek(xFilial('NVE') +cCliente +cLoja +cNumCas)) .And. lEnc
  Begin TransAction
    if RecLock('NVE', .F.)		 
		  NVE->NVE_SITUAC := '2'
  		NVE->NVE_DTENCE := cDtEnc
  		NVE->NVE_CPART3 := __cUserID
  		NVE->NVE_DETENC := cMotivo 
   		MsUnlock()
    Else		
      lRet := .F.
      JurMsgErro(STR0079)
    Endif  
  End TransAction  	     
Else
  lRet := .F.	
  JurMsgErro(STR0080)  
Endif                         
      
(cAliasQry)->( dbCloseArea())  
cAliasQry := GetNextAlias()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095EncAut(oModel)
Função que valida o numero do caso de acordo com o parametro MV_JCASO1
Uso no cadastro de Processos.  
@param  cCliente Código do Cliente
@param  cLoja    Código da Loja
@param  cCaso    Código do Caso
@return lRet   	 
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095Cas(cCliente, cLoja, cNumCaso)   
Local lRet      := .T.

if SuperGetMV("MV_JCASO1",, "1") == "1" 
  lRet := ExistCpo('NVE',cCliente + cLoja + cNumCaso,2)
  If lRet
  	If Posicione('NVE',2,xFilial('NVE')+cCliente+ cLoja + cNumCaso ,'NVE_SITUAC') == '2'
  		lRet := .F.
  	EndIf  	
  EndIf    
Else
  lRet := ExistCpo('NVE',cNumCaso,4) 
  lRet := JAEXECPLAN("NSZMASTER", 'NSZ_CGRCLI', 'NSZ_CCLIEN', 'NSZ_LCLIEN', 'NSZ_NUMCAS', 'NSZ_NUMCAS')
  If lRet
  	If Posicione('NVE',4,xFilial('NVE')+cNumCaso ,'NVE_SITUAC') == '2'
  		lRet := .F.
  	EndIf  	
  EndIf      
Endif    

Return lRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetCon(cCliente, cLoja)
Função que verifica os tipo de assuntos jurídicos que o usuário esta 
habilitado a incluir processo e para qual tipo de assunto jurídico 
será incluído o novo processo.
Uso Geral.                                  
@param  cUser 	Código do Usuário
@param  lTela 	Boleano para mostrar tela (.T./.F.)
@author Clóvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurGetCon(cCliente, cLoja)
Local cAliasQry := GetNextAlias()
Local aVetor    := {}                                            
Local cContra   := ''

BeginSql Alias cAliasQry       
                 
  SELECT NT0.NT0_COD, NT0.NT0_NOME 
    FROM %Table:NT0% NT0,
   WHERE NT0.NT0_CCLIEN = %Exp:cCliente%
     AND NT0.NT0_CLOJA  = %Exp:cLoja%
     AND NT0.NT0_FILIAL = %xFilial:NT0%     
     AND NT0.%NotDel%
                                                           
EndSql     
            
dbSelectArea(cAliasQry)                                              
(cAliasQry)->(DbgoTop())   
  
While !(cAliasQry)->( EOF())  

	aAdd(aVetor, {(cAliasQry)->NT0_COD , (cAliasQry)->NT0_NOME })  
  (cAliasQry)->(DbSkip())
    
End 

If Len(aVetor) == 0
  Return cContra         
  
ElseIf Len(aVetor) == 1                  
  cContra := aVetor[1][1]
  
Else  
  cContra := SelContrato(cCliente, cLoja)

Endif
            
(cAliasQry)->( dbCloseArea() )  
cAliasQry := GetNextAlias()                                

Return cContra

//-------------------------------------------------------------------
/*/{Protheus.doc} SelContrato(cUser)
Função utilizada para o usuário selecionar o contrato padrão
Uso Geral.                                  
@param  cUser Código do Usuário
@author Clóvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SelContrato(cCliente, cLoja) 
Local cIdBrowse  := ''
Local cIdRodape  := ''
Local cQuery     := ''
Local nI         := 0
Local nAt        := 0
Local cTrab      := GetNextAlias()
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aContra    := {}
Local cRotina    := 'JA095Tela'   
Local cContra    := ''
Local oBrowse, oColumn, oDlg, oTela, oPnlBrw, oPnlRoda   
Local oBtnOk, oBtnCancel  

cQuery += " SELECT NT0.NT0_COD, NT0.NT0_NOME "
cQuery += "   FROM "+RetSqlName("NT0")+" NT0"
cQuery += "  WHERE NT0.NT0_CCLIEN = '"+cCliente+"'"         
cQuery += "    AND NT0.NT0_CLOJA  = '"+cLoja+"'"         
cQuery += "    AND NT0.NT0_FILIAL = '"+xFilial("NT0")+"'"
cQuery += "    AND NT0.D_E_L_E_T_ = ' '" 

Define MsDialog oDlg FROM 0, 0 To 400, 600 Title STR0081 Pixel style DS_MODALFRAME   
	
oTela     := FWFormContainer():New( oDlg )
cIdBrowse := oTela:CreateHorizontalBox( 84 )
cIdRodape := oTela:CreateHorizontalBox( 16 )
oTela:Activate( oDlg, .F. )
oPnlBrw   := oTela:GeTPanel( cIdBrowse )
oPnlRoda  := oTela:GeTPanel( cIdRodape )
	
If !Empty( cRotina )	
	If nAt == 0
		aAdd( aContra, { PadR( cRotina, 10 ) , cQuery, {} } )
	Else
		cQuery := aContra[nAt][2]
	EndIf	
EndIf
  
	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK {||cContra := AllTrim((cTrab)->(FieldGet(1))),oDlg:End()} NO LOCATE Of oPnlBrw
	
	If !Empty( cRotina )
	
		If nAt == 0
	
			aStru := ( cTrab )->( dbStruct() )
	
			For nI := 1 To Len( aStru )
				aAux    := {}
				aAdd( aAux, aStru[nI][1] )
	
				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf
	
				aAdd( aCampos, aAux )
			Next
	
			If !Empty( cRotina )
				aContra[Len( aContra ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aContra[nAt][3] )
		EndIf
	
	EndIf
	
	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
	Next
	
	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse              			                                                                                     
		                                                   
	//Botão Ok                                                   
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnOk  Prompt 'Ok' ;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( cContra := AllTrim((cTrab)->(FieldGet(1))), oDlg:End()) 
	                                                       
	//Botão Cancelar
//	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnCancel Prompt 'Cancelar';
//	  Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() ) 
	
	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

Return cContra    
             
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095CAut()
Função utilizada para verificar se o cliente possui abertura automática
de caso
Uso Geral.                                  
@param  cUser Código do Usuário
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095CAut()   
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()             
Local oModel    := FWModelActive()                                     
Local cCliente  := oModel:GetValue("NSZMASTER","NSZ_CCLIEN")   
Local cLoja     := oModel:GetValue("NSZMASTER","NSZ_LCLIEN")    
Local lRet      := .T.
Local cQuery    
                            
/*if !Empty(cCliente) .And. !Empty(cLoja)
	//BeginSql Alias cAliasQry       
	//ALTERADO A QUERY PARA PEGAR INFORMAÇÕES DO SA1 AO INVÉS DO NUH                 
	  cQuery := "SELECT SA1.A1_CASAUT" + CRLF
	  cQuery += "FROM " + RetSqlName("SA1") + " SA1 " + CRLF
	  cQuery += "WHERE SA1.A1_COD    = '" + cCliente + "'" + CRLF
	  cQuery += "   AND SA1.A1_LOJA   = '" + cLoja + "'" + CRLF
	  cQuery += "	AND SA1.A1_FILIAL = '" + xFilial("SA1") + "'" + CRLF     
	  cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "
	                                                           
	//EndSql     
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )
	dbSelectArea(cAliasQry) 
	
	If (cAliasQry)->A1_CASAUT == '1' 
	  lRet := .F.                       	  
	Endif  
	
  (cAliasQry)->(dbCloseArea())  
  cAliasQry := GetNextAlias()  	
	
Endif   

RestArea(aArea)            */

Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} SelContrato(cCliente, cLoja, cNumCaso)
Função para reabertura automático do caso 
de caso
Uso Geral.                                  
@param  cCliente Código do Cliente
@param  cLoja    Código da Loja
@param  cNumCaso Código do Caso
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR095Rea(cCliente, cLoja, cNumCaso)
Local cAliasQry := GetNextAlias()  
Local aArea     := GetArea()
Local lRet      := .T.

BeginSQL Alias cAliasQry
  
  SELECT NVE_SITUAC
    FROM %Table:NVE% NVE
   WHERE NVE.NVE_CCLIEN = %Exp:cCliente%
     AND NVE.NVE_LCLIEN = %Exp:cLoja%
     AND NVE.NVE_NUMCAS = %Exp:cNumCaso%     
     AND NVE.NVE_FILIAL = %xFilial:NVE%
     AND NVE.%NotDel%
     
EndSQL

dbSelectArea(cAliasQry)

if (cAliasQry)->NVE_SITUAC == '2' 

	If NVE->(dbSeek(xFilial('NVE') +cCliente +cLoja +cNumCaso)) 
	  Begin TransAction
	    if RecLock('NVE', .F.)		 
			  NVE->NVE_SITUAC := '1'
	  		NVE->NVE_DTREAB := Date()
	  		NVE->NVE_CPART4 := __cUserID
	  		NVE->NVE_DETREA := STR0082
	   		MsUnlock()
	    Endif  
	  End TransAction  	      
	Endif    	
Endif  
           
RestArea(aArea)

Return lRet     

//-------------------------------------------------------------------
/*/{Protheus.doc} SelContrato(cCliente, cLoja, cNumCaso)
Função para reabertura automático do caso 
de caso
Uso Geral.                                  
@param  cCliente Código do Cliente
@param  cLoja    Código da Loja
@param  cNumCaso Código do Caso
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------    
Function JUR095Cont(cCajuri, cCodInstan, cCodCorresp) 
Local lRet := .F.

If !Empty(cCodCorresp) .And. !Empty(cCodInstan)
	NUQ->( dbSetOrder( 5 ))
	If NUQ->(dbSeek(xFilial('NUQ') + cCajuri + cCodInstan))
	  lRet := .T.
	Else
	  JurMsgErro(STR0088)  
  Endif
Else
  JurMsgErro(STR0087)
Endif  

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095VSA2
Validação o correspondente conforme a disponibilidade do módulo 
Jurídico
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@param  cCorresp	Código do correspondente
@param  cLoja		Loja do correspondente

@author Juliana Iwayama Velho
@since 06/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA095VSA2()
Local lRet     := .T.
Local cCorresp := ''      
Local cLoja    := ''    

If isPesquisa()
	cCorresp := M->NUQ_CCORRE
	cLoja    := M->NUQ_LCORRE
Else
	cCorresp :=  M->NUQ_CCORRE
	cLoja    :=  M->NUQ_LCORRE
EndIf

If Posicione('SA2', 1 , xFilial('SA2') + cCorresp + cLoja , 'A2_MJURIDI') <> '1'
	lRet := .F.
EndIf

Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetCliente
Função para trazer a descrição do campo de nome do cliente

@return cResultPad	 	Descrição do código

IIF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC'), JurGatilho('NTA_CPREPO','NQM','NQM_DESC' ))
@author Clóvis Eduardo Teixeira
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetCliente()
Local aArea       := GetArea()
Local cResultPad1 := ''
Local cResultPad2 := ''
Local oModel      := FWModelActive()
Local oM          := oModel:GetModel('NSZMASTER')

If INCLUI

	cResultPad1 := oM:GetValue('NSZ_CCLIEN')
	cResultPad2 := oM:GetValue('NSZ_LCLIEN')

	If !Empty(cResultPad1) .AND. !Empty(cResultPad2)

		cResultPad := Posicione('SA1', 1 , xFilial('SA1') + cResultPad1 + cResultPad2 , 'A1_NOME')

	EndIf

EndIf

RestArea( aArea )

Return cResultPad


//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetTitulo
Função para trazer o titulo do caso

@param 	cCod 	     	Campo de código a ser verificado
@param 	cCod2           Campo de código2 a ser verificado
@return cResultPad	 	Descrição do código

IIF(!INCLUI,Posicione('NQM',1,xFilial('NQM')+NTA->NTA_CPREPO,'NQM_DESC'), JurGatilho('NTA_CPREPO','NQM','NQM_DESC' ))

@author Clóvis Eduardo Teixeira
@since 01/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetTitulo()
Local aArea  := GetArea()
Local cRPad1 := ''
Local cRPad2 := ''
Local cRPad3 := ''
Local cResultPad := ''
Local oModel := FWModelActive()
Local oM     := oModel:GetModel('NSZMASTER')

If INCLUI

	cRPad1 := oM:GetValue('NSZ_CCLIEN')
	cRPad2 := oM:GetValue('NSZ_LCLIEN')
	cRPad3 := oM:GetValue('NSZ_NUMCAS')	

	If !Empty(cRPad1) .AND. !Empty(cRPad2) .AND. !Empty(cRPad3)

		cResultPad := Posicione('NVE',2, xFilial('NVE') + cRPad1 + cRPad2 + cRPad3, 'NVE_TITULO')
		
	EndIf

EndIf

RestArea( aArea )

Return cResultPad

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095Qtde
Função para contabilizar a quantidade de incidentes e processos 
vinculados
@Return cQtde		Quantidade de processo

@param cAssJur 		- Código do assunto jurídico
@param cTela 		- 1 - Incidentes 2 - Vinculo
@author Juliana Iwayama Velho
@since 01/07/10
@version 1.0
/*/
//-------------------------------------------------------------------           
Function JA095Qtde(cAssJur, cTela)
Local aArea      := GetArea()
Local cQuery     := ''
Local cAlias     := GetNextAlias()
Local cQtde      := '0'

If cTela == '1' //Verificação do tipo de tela para montagem da query
	
	cQuery += "SELECT COUNT(*) QTDE "
	cQuery += "  FROM "+RetSqlName("NSZ")+" NSZ,"+RetSqlName("NUQ")+" NUQ"
	cQuery += " WHERE NSZ.NSZ_COD    = NUQ.NUQ_CAJURI "
	cQuery += "   AND NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cQuery += "   AND NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"'"
	cQuery += "   AND NUQ.D_E_L_E_T_ = ''"
	cQuery += "   AND NSZ.D_E_L_E_T_ = ''"
	cQuery += "   AND NSZ.NSZ_CPRORI = '"+cAssJur+"'"
	cQuery += "   AND NUQ.NUQ_INSATU = '1' "
Else
	cQuery += "SELECT COUNT(NVO.NVO_CAJUR1) QTDE "
    cQuery += "  FROM "+RetSqlName("NVO")+" NVO"
    cQuery += "	WHERE (NVO.NVO_CAJUR1 = '"+cAssJur+"')"   	
    cQuery += "   AND NVO.NVO_FILIAL  = '"+xFilial("NVO")+"'"
  	cQuery += "   AND NVO.D_E_L_E_T_  = '' "
Endif

cQuery := ChangeQuery( cQuery )
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

If !(cAlias)->( EOF() )
	cQtde := AllTrim(Str((cAlias)->QTDE))
EndIf

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return cQtde

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095EnCnt(oModel)
Função para verificar a necessidade de encerramento dos contratos da
instancia anterior.
@Return cQtde		Quantidade de processo

@param  oModel 	- Modelo de Dados
@return lRet 	
@author Clóvis Eduardo Teixeira
@since 01/07/10
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function JA095EnCnt(oModel) 
Local cCajuri   := oModel:GetValue('NSZMASTER','NSZ_COD')
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local nUltLin   := oModelNUQ:GetQtdLine()                    
Local cAlias    := GetNextAlias()   
Local cAlsNUQ   := GetNextAlias()  
Local nQtdeInst := 0 
Local cFimVgn   := ''
Local cInstAtu  := ''
Local lRet      := .T. 
Local cHoje     := dToS(Date()) 
Local nI          

If nUltLin > 0

  BeginSql Alias cAlsNUQ

	  SELECT COUNT(*) QTDE 
	    FROM %Table:NUQ% NUQ
	   WHERE NUQ.NUQ_CAJURI = %Exp:cCajuri%
	     AND NUQ.NUQ_FILIAL = %xFilial:NUQ%
       AND NUQ.%notDEL%
       
  EndSql     
	dbSelectArea(cAlsNUQ) 
		      		
	nQtdeInst := (cAlsNUQ)->QTDE     
	
	If nUltLin > nQtdeInst .Or. oModel:IsFieldUpdated('NUQDETAIL','NUQ_INSATU')
	
	  oModelGrid := oModel:GetModel("NUQDETAIL")  
	
		For nI := 1 To Len(oModelGrid:aCols)
			
			If (!oModelGrid:IsDeleted( nI )) .And. (oModelGrid:GetValue('NUQ_INSATU', nI) == '1')
				cInstAtu := (oModelGrid:GetValue('NUQ_INSTAN', nI ))
				Exit
			EndIf
			
		Next
                
		BeginSql Alias cAlias
	   		 
	    SELECT NSU_CAJURI, NSU_CFORNE, NSU_LFORNE, NSU_INSTAN, NSU_FLGREJ
	           NSU_CPADRA, NSU_CTCONT, NSU_CTCONT, NSU_SEQUEN, NSU_SEQORI
	      FROM %Table:NSU% NSU
	     WHERE (NSU.NSU_FIMVGN = %Exp:cFimVgn% OR NSU.NSU_FIMVGN >= %Exp:cHoje%)  
	       AND NSU.NSU_CAJURI  = %Exp:cCajuri%
	       AND NSU.NSU_INSTAN <> %Exp:cInstAtu%
	 	     AND NSU.NSU_FILIAL  = %xFilial:NSU%    
//			    AND NSU.NSU_FLGREJ <> "1" FILTRO PARA CONTRATOS NAO REAJUSTADOS
	       AND NSU.%notDEL%
	   		    		    		 		
		EndSql
		dbSelectArea(cAlias) 
		
		If !(cAlias)->(Eof()) .And. MsgYesNo(STR0092)  
			  
		 	While !(cAlias)->( EOF() )
	    	lRet := JAEnc((cAlias)->NSU_CAJURI,(cAlias)->NSU_CFORNE,(cAlias)->NSU_LFORNE,;
	    	              (cAlias)->NSU_INSTAN,(cAlias)->NSU_CTCONT,(cAlias)->NSU_SEQUEN, (cAlias)->NSU_SEQORI)    	 	    		    	               	
		  	(cAlias)->( dbSkip() )	  	
	    End                     
	    
		Endif
	
	  (cAlias)->(dbCloseArea() )	
    cAlias  := GetNextAlias()	    	  
			
	Endif	

  (cAlsNUQ)->(dbCloseArea())    
  cAlsNUQ := GetNextAlias()	    

Endif
     
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAEnc(cCajuri, cCForne, cLForne, cInstan, cCodCont, , cSequen, cSeqOri)
Função para encerrar os contratos do processo.
@Return cQtde		Quantidade de processo

@param cCajuri 		- Código do Assunto Jurídico
@param cCForne 		- Código do Forncedor
@param cLForne 		- Código da Loja do Fornecedor
@param cInstan 		- Código da Instancia
@param cCodCont		- Código do Contrato
@return lRet
@author Clóvis Eduardo Teixeira
@since 05/07/10
@version 1.0
/*/
//-------------------------------------------------------------------       
Static Function JAEnc(cCajuri, cCForne, cLForne, cInstan, cCodCont, cSequen, cSeqOri)
Local lRet := .T.       

  If NSU->(dbSeek(xFilial('NSU') + cCajuri + cCForne + cLForne + cInstan + cCodCont + cSequen + cSeqOri))	 //Exclusão de Incidente
    RecLock('NSU', .F.)
    NSU->NSU_FIMVGN := Date()
    MsUnlock()   
  Else         
    JurMsgErro(STR0093)
    lRet := .F.                      
  Endif        
  
Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JAAtuNT9()
Função que replica a alteração dos campos: NSZ_CCLIEN e NSZ_LCLIEN, para a tabela de envolvidos (NT9)

@return lRet

@author Jacques Alves Xavier
@since 04/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------          


Function JAATUNT9()                    

Local lRet      := .T.                                        
Local oModel    := FWModelActive()
Local oModelNT9 := oModel:GetModel("NT9DETAIL")          
Local nI                                                                        
Local nLinAn  := 0
If IsInCallStack( 'JURA055' ) .or. oModelNT9 == NIL
	Return lRet
Endif               
nLinAnt   := oModelNT9:getLine()      

	For nI := 1 To oModelNT9:GetQtdLine()
	  oModelNT9:GoLine(nI)	
	  If !oModelNT9:IsDeleted() .And. oModelNT9:GetValue("NT9_TIPOCL") == '1'
			oModelNT9:SetValue("NT9_CEMPCL",  M->NSZ_CCLIEN)
			oModelNT9:SetValue("NT9_LOJACL",  M->NSZ_LCLIEN)
		EndIf
	Next   
	
	oModelNT9:GoLine(nLinAnt)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095DTDIS
Função que valida a data de distribuição do prcesso para que não 
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------       
Function JA095DTDIS()

Local lRet   := .T.
Local oModel 
Local cDtIni 
Local cDtTdy 


If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else
       	oModel := FWModelActive()
		cDtIni := oModel:GetValue("NUQDETAIL","NUQ_DTDIST")
		cDtTdy := Date()

		If cDtIni > cDtTdy .And. !Empty(cDtIni)
		  lRet := .F.
		  JurMsgErro(STR0095)
		Endif
Endif		

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J095NT9When
Função que valida a data de distribuição do prcesso para que não 
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------   
Function J095NT9When()      

	Local lRet      := .T.      
	Local lfunc		:= .F.  
	Local oModel    
	Local oModelNT9


If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else
		oModel    := FWModelActive()          
		oModelNT9 := oModel:GetModel("NT9DETAIL")
		
	  If !oModelNT9:GetValue("NT9_TIPOCL") == '1' 
	  	If ReadVar() $ "M->NT9_CEMPCL|M->NT9_LOJACL"
	    	lRet := .F.
	  	Endif		
	  	
	  Endif
	  
Endif
  
Return lRet


//oBrowse:SetFilterDefault( "NSZ_COD $ (" +JurProc(__CUSERID,.F.)+")" )
//oBrowse:Gotop()
//oBrowse:Refresh()

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcCMonet
Perguntes para atualização multipla da Correção Monetária

@author Guilherme SPadaccia
@since 17/07/2013
/*/
//-------------------------------------------------------------------   
Function ProcCMonet()
Local cPerg      := "JRA095"
Local cFilter    := ""
Local aRet       := {}
Local aPerg      := {;
	{cPerg,"01",STR0097,STR0097,STR0097,"mv_ch1","C",10,0,0,"G","","mv_par01","","","","          ","","","","","","","","","","","","","","","","","","","","","SZ2"},;//"Processo De?"
	{cPerg,"02",STR0098,STR0098,STR0098,"mv_ch2","C",10,0,0,"G","","mv_par02","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SZ2"},;//"Processo Até?"
	{cPerg,"03",STR0099,STR0099,STR0099,"mv_ch3","C",06,0,0,"G","","mv_par03","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"},;//"Cliente De?"
	{cPerg,"04",STR0101,STR0101,STR0101,"mv_ch4","C",02,0,0,"G","","mv_par04","","","","  ","","","","","","","","","","","","","","","","","","","","",""},;//"Loja De?"
	{cPerg,"05",STR0100,STR0100,STR0100,"mv_ch5","C",06,0,0,"G","","mv_par05","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"},;//"Cliente Até?"
	{cPerg,"06",STR0102,STR0102,STR0102,"mv_ch6","C",02,0,0,"G","","mv_par06","","","","ZZ","","","","","","","","","","","","","","","","","","","","",""},; //"Loja Até?"
	{cPerg,"07",STR0104,STR0104,STR0104,"mv_ch7","C",05,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","NRB"},;//"Área Juridica De?"
	{cPerg,"08",STR0105,STR0105,STR0105,"mv_ch8","C",05,0,0,"G","","mv_par08","","","","ZZZZZ","","","","","","","","","","","","","","","","","","","","","NRB"}} //"Área Juridica Até?"
	
CreateSX1(aPerg)

If Pergunte(cPerg,.T.)
	NSZ->(DBSetOrder(1))
	
	cFilter := "NSZ->NSZ_COD    >= mv_par01 .And. NSZ->NSZ_COD    <= mv_par02 .And. "
	cFilter += "NSZ->NSZ_CCLIEN >= mv_par03 .And. NSZ->NSZ_LCLIEN >= mv_par04 .And. "
	cFilter += "NSZ->NSZ_CCLIEN <= mv_par05 .And. NSZ->NSZ_LCLIEN <= mv_par06 .And. "
	cFilter += "NSZ->NSZ_CAREAJ >= mv_par07 .And. NSZ->NSZ_CAREAJ <= mv_par08" 
	
	NSZ->(DbSetFilter({||&cFilter},cFilter))
	DbGoTop()
	
	While !NSZ->(EOF()) .And. &cFilter
		Aadd(aRet,NSZ->NSZ_COD)
		NSZ->(DbSkip())
	EndDo

	JURA002(aRet,aTables,.T.)
	
	NSZ->(DbClearFilter())
		
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpreProc
Impressão do Processo a partir do Mbrowse

@author Rafael Santos Machado
@since 21/08/2013
/*/
//-------------------------------------------------------------------  

Function ImpreProc()
Local aArea      := GetArea()
Local aPerg := {;
				{"JUR095","01","Cliente De:","Cliente De:","Cliente De:","mv_ch01","C",6,0,0,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
				{"JUR095","02","Loja De:","Loja De:","Loja De:","mv_ch02","C",2,0,0,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""},;
				{"JUR095","03","Cliente Até:","Cliente Até:","Cliente Até:","mv_ch03","C",6,0,0,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
				{"JUR095","04","Loja Até:","Loja Até:","Loja Até:","mv_ch04","C",2,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""},;
				{"JUR095","05","Processo De:","Processo De:","Processo De:","mv_ch05","C",10,0,0,"G"," ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","NSZ"},;
				{"JUR095","06","Processo Até:","Processo Até:","Processo Até:","mv_ch06","C",10,0,0,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","NSZ"},;                  
				{"JUR095","07","Area De:","Area De:","Area De:","mv_ch07","C",5,0,0,"G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","NRB"},;
				{"JUR095","08","Area Até:","Area Até:","Area Até:","mv_ch08","C",5,0,0,"G"," ","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","NRB"},;                  
				{"JUR095","09","Status do Processo:","Status do Processo:","Status do Processo:","mv_ch09","N",1,0,1,"C"," ","mv_par09","Em andamento","","","","","Encerrado","","","","","Todos","","","","","","","","","","","","","",""},;
				{"JUR095","10","Imprime Andamentos?","Imprime Andamentos?","Imprime Andamentos?","mv_ch10","N",1,0,1,"C"," ","mv_par10","Sim","","","","","Não","","","","","Apenas o último","","","","","","","","","","","","","",""},;
				{"JUR095","11","Imprime Follow-ups?","Imprime Follow-ups?","Imprime Follow-ups?","mv_ch11","N",1,0,1,"C"," ","mv_par11","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""},;
				{"JUR095","12","Ordenar por?","Ordenar por?","Ordenar por?","mv_ch12","N",1,0,1,"C"," ","mv_par12","Cod.Proc.","Cod.Proc.","Cod.Proc.","","","Cliente","Cliente","Cliente","","","Pasta","Pasta","Pasta","","","","","","","","","","","",""},;
				{"JUR095","13","Comarca","Comarca","Comarca","mv_ch13","C",4,0,0,"G"," ","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","NQ6"},;
				{"JUR095","14","Foro","Foro","Foro","mv_ch14","C",5,0,0,"G"," ","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","QC1"},;
				{"JUR095","15","UF","UF","UF","mv_ch15","C",2,0,0,"G"," ","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
				{"JUR095","16","Tipo de Ação","Tipo de Ação","Tipo de Ação","mv_ch16","C",3,0,0,"G"," ","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","NQU"},;
				{"JUR095","17","Grupo Empresa","Grupo Empresa","Grupo Empresa","mv_ch17","C",6,0,0,"G"," ","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","NST"},;
				{"JUR095","18","Responsável De:","Responsável De:","Responsável De:","mv_ch18","C",6,0,0,"G"," ","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","RD0"},;
				{"JUR095","19","Responsável Até:","Responsável Até:","Responsável Até:","mv_ch19","C",6,0,0,"G"," ","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","RD0"}}
CreateSX1(aPerg)

	FAtuSX1("JUR095", "01", NSZ->NSZ_CCLIEN)
	FAtuSX1("JUR095", "03", NSZ->NSZ_CCLIEN)
	FAtuSX1("JUR095", "02", NSZ->NSZ_LCLIEN)
	FAtuSX1("JUR095", "04", NSZ->NSZ_LCLIEN)
	FAtuSX1("JUR095", "05", NSZ->NSZ_COD)
	FAtuSX1("JUR095", "06", NSZ->NSZ_COD)
	FAtuSX1("JUR095", "07", NSZ->NSZ_CAREAJ)
	FAtuSX1("JUR095", "08", NSZ->NSZ_CAREAJ)
	FAtuSX1("JUR095", "09", "3" )
	FAtuSX1("JUR095", "13"," " )
	FAtuSX1("JUR095", "14"," " )
	FAtuSX1("JUR095", "15"," " )
	FAtuSX1("JUR095", "16"," " )
	FAtuSX1("JUR095", "17"," " )
	FAtuSX1("JUR095", "18", NSZ->NSZ_CPART2)
	FAtuSX1("JUR095", "19", NSZ->NSZ_CPART2)
	
Pergunte("JUR095",.T.)	
	
Jurr095(.T.)

RestArea( aArea )

Return(.T.)
     
//-------------------------------------------------------------------
/*/{Protheus.doc} JA095AltPro
Validação que impede a alteração do número do processo através de qualquer rotina que não seja a do próprio processo.

@author Rafael Santos Machado
@since 28/08/2013
/*/
//-------------------------------------------------------------------  

Function JA095AltPro(cNumPro)
Local oModel:= FWModelActive()
Local nOpc  := oModel:GetOperation()
Local lRet := .T.

If nOpc == 4 .And. !Empty(cNumPro)
		Help(2,"ERRO","Não é possível alterar o número do processo através desta rotina", "Faça a alteração através da rotina Processos")
	lRet := .F.
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JA095AtuPro
Atualiza o número do processo em todas as tabelas correlacionadas ao mesmo. (NTA, NT2, NT3 e NT4)

@author Rafael Santos Machado
@since 29/08/2013
/*/
//-------------------------------------------------------------------  

Function JA095AtuPro(oModel)
Local aArea      := GetArea()
Local cCodPro    := NSZ->NSZ_COD
Local cNumCaso   := NSZ->NSZ_NUMCAS
Local oModelNUQ  := oModel:GetModel('NUQDETAIL')
Local cNumPro    := oModelNUQ:GetValue("NUQ_NUMPRO")
Local cChaveNTA  := xFilial("NTA")+cCodPro
Local cChaveNT2  := xFilial("NT2")+cCodPro
Local cChaveNT3  := xFilial("NT3")+cCodPro
Local cChaveNT4  := xFilial("NT4")+cCodPro
Local cChaveNVE  := xFilial("NT4")+cNumCaso

Begin Transaction

DBSelectArea("NTA")
dbSetOrder(3)
If DbSeek(cChaveNTA)
	While !EoF() .And. cChaveNTA == xFilial("NTA")+NTA->NTA_CAJURI
		RecLock("NTA",.F.)
		NTA->NTA_NUMPRO	:= cNumPro
		MsUnlock()	
		DbSkip()
	End
EndIf

DBSelectArea("NT2")
dbSetOrder(3)			
If DbSeek(cChaveNT2)
	While !EoF() .And. cChaveNT2 = xFilial("NT2")+NT2->NT2_CAJURI
		RecLock("NT2",.F.)
		NT2->NT2_NUMPRO	:= cNumPro
		MsUnlock()	
		DbSkip()
	End
EndIf

DBSelectArea("NT3")
dbSetOrder(3)			
If DbSeek(cChaveNT3)
	While !EoF() .And. cChaveNT3 = xFilial("NT3")+NT3->NT3_CAJURI
		RecLock("NT3",.F.)
		NT3->NT3_NUMPRO	:= cNumPro
		MsUnlock()	
		DbSkip()
	End
EndIf

DBSelectArea("NT4")
dbSetOrder(3)			
If DbSeek(cChaveNT4)
	While !EoF() .And. cChaveNT4 = xFilial("NT4")+NT4->NT4_CAJURI
		RecLock("NT4",.F.)
		NT4->NT4_NUMPRO	:= cNumPro
		MsUnlock()	
		DbSkip()
	End
EndIf

DBSelectArea("NVE")
dbSetOrder(4)			
If DbSeek(cChaveNVE)
	While !EoF() .And. cChaveNVE = xFilial("NVE")+NVE->NVE_NUMCAS
		RecLock("NVE",.F.)
		NVE->NVE_NUMPRO	:= cNumPro
		MsUnlock()	
		DbSkip()
	End
EndIf

DBSelectArea("NVE")
dbSetOrder(4)			
If DbSeek(cChaveNVE)
	While !EoF() .And. cChaveNVE = xFilial("NVE")+NVE->NVE_NUMCAS
		RecLock("NVE",.F.)
		NVE->NVE_TITULO	:= ("Caso: "+cNumCaso+" / Processo: "+cNumPro)
		MsUnlock()	
		DbSkip()
	End
EndIf
		
End Transaction
	
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA095AtuCli
Atualiza o código do cliente na tabela NVE
@author Rafael Santos Machado
@since 03/09/2013
/*/
//------------------------------------------------------------------- 

Function JA095AtuCli(oModel)
Local aArea      := GetArea()
Local cClien    := M->NSZ_CCLIEN
Local cNumCaso   := NSZ->NSZ_NUMCAS
Local cChaveNVE  := xFilial("NVE")+cNumCaso


Begin Transaction

DBSelectArea("NVE")
dbSetOrder(4)			
If DbSeek(cChaveNVE)
	While !EoF() .And. cChaveNVE = xFilial("NVE")+NVE->NVE_NUMCAS
		RecLock("NVE",.F.)
		NVE->NVE_CCLIEN	:= cClien
		MsUnlock()	
		DbSkip()
	End
EndIf
		
End Transaction
	
RestArea(aArea)


Return



/*/{Protheus.doc} SmNextSeq
Calcula o próximo valor em uma sequência e retorna
@author Rafael Machado
@since 10/06/2014
@version 1.0
		
@param uSeq, undefined, Nome da sequência ou bloco de código que retorna seu valor
@param cTable, character, nome da tabela onde a sequência é procurada
@param nIndex, numeric, número do indíce a procurar
@param nMax, numeric, número máximo de tentativas de obter uma chave não utilizada
@param bNext, codeblock, bloco de código para retornar o próximo número da sequência
@param cPartKey, character, início da chave a buscar, onde a sequência restante é concatenada

@return undefined, retorno da função

/*/
Function SmNextSeq(uSeq, cTable, nIndex, nMax, bNext, cPartKey, cError)
Local cChave     := Alltrim(IIF(ValType(uSeq) == "B", Eval(uSeq), GetMv(uSeq)))
Local aArea      := GetArea(cTable)
Local nCont      := 0
Local cIndex
Local cNewChave

If !Empty(cChave)
	Default cPartKey := ""
	Default cIndex := xFilial(cTable)+cPartKey+cChave
	Default nIndex := 1
	Default nMax := 0
	Default bNext := {|| Soma1(cChave, Len(cChave)) }
	
	dbSelectArea(cTable)
	dbSetOrder(nIndex)
	If dbSeek(cIndex)
		While !Eof() .And. (nMax == 0 .Or. nCont < nMax) ;
			.And. Left(&(IndexKey()), Len(cIndex)) == cIndex
			//
			nCont++
			//O While abaixo é para evitar registros que já estão duplicados na tabela
			While !Eof() .And. Left(&(IndexKey()), Len(cIndex)) == cIndex
				dbSkip()
			End
			cNewChave := Eval(bNext)
			If cChave > cNewChave //Significa que estourou o número máximo de combinações e voltou para a inicial
				cError := STR0016
				cChave := Space(Len(cChave))
				Exit
			EndIf
			cChave := cNewChave
			cIndex := xFilial(cTable)+cPartKey+cChave
		End
	EndIf
	
	RestArea(aArea)
EndIf

Return cChave

/*/{Protheus.doc} SmGetSXE
Calcula o próximo valor em uma sequência e retorna
@author Rafael Machado
@since 10/06/2014
@version 1.0
		
@param uSeq, undefined, Nome da sequência ou bloco de código que retorna seu valor
@param cTable, character, nome da tabela onde a sequência é procurada
@param nIndex, numeric, número do indíce a procurar
@param nMax, numeric, número máximo de tentativas de obter uma chave não utilizada
@param bNext, codeblock, bloco de código para retornar o próximo número da sequência
@param cPartKey, character, início da chave a buscar, onde a sequência restante é concatenada

@return undefined, retorno da função

/*/
Function SmGetSXE(cTable, cField, nIndex, nMax, cPartKey, cError)
Default cPartKey := ""

Return SmNextSeq({|| GETSXENUM(cTable, cField)}, cTable, nIndex, nMax;
				, {|| ConfirmSxE(), GETSXENUM(cTable, cField)}, cPartKey, cError)