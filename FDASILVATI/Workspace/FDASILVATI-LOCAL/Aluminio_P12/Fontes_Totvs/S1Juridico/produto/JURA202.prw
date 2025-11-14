#INCLUDE "JURA202.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE SIT_CONFERENCIA   '1'  // Conferência
#DEFINE SIT_ANALISE       '2'  // Análise
#DEFINE SIT_ALTERADA      '3'  // Alterada
#DEFINE SIT_EMIFATURA     '4'  // Emitir Fatura
#DEFINE SIT_EMIMINUTA     '5'  // Emitir Minuta
#DEFINE SIT_MINEMITIDA    '6'  // Minuta Emitida
#DEFINE SIT_MINCANCEL     '7'  // Minuta Cancelada
#DEFINE SIT_SUBSTITUIDA   '8'  // Pré-Fatura Substituída

Static nValOld_DGT     //Ultimo Valor TS digitado (NX0)
Static aValOld_DGT     //Ultimo Valor TS digitado (NX8)
Static lCancPre := .F. //Cancela Pre ao termino da funcao (apos commit)

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Operação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JURA202()

Local oRelat2, oFWLayer, oBrowseRight
Local oPanelUp, oPanelRight

Local aCoors  := GetDialogSize( oMainWnd )
Local cFiltro     := ""

Private oDlg202
Private nOperacao := 0
Private oMarkUp 


// Variaveis criadas por causa da rotina JURA144
private CUserLogado := JurUsuario(__cUserId)
Private cPart1_old  := ''
Private nUt_old     := 0
Private nHrFra_old  := 0
Private cMrMin_old  := ''
Private aPart       := {}
Private aCasos      := {}
Private aTSheets    := {}  
Private aLancDiv	:= {}  // array para guardar as informações para a funçao de Divisão lançamentos

//variável criada devido a rotina de retirar os lançamentos ao salvar
Private lRetira     := .F.
 
/*
aPart: {[01] "NX2_CCLIEN", [02] "NX2_CLOJA" , [03] "NX2_CCASO",;
        [04] "NX2_CPART" , [05] "NX2_VALORH", [06] "NX2_VALOR1",;
        [07] "NX2_UTR"   , [08] "NX2_TEMPOR", [09] "NX2_HORAR",;
        [10] "NX2_CODSEQ", [11] oModelNX2:nLine,[12] Alterado?} )        
*/
/*
aCasos: {[01] "NX1_CCLIEN", [02] "NX1_CLOJA" , [03] "NX1_CCASO",;
				 [04] "NX1_VDESP" , [05] "NX1_VTAB"  , [06] "NX1_VTS" )
*/

JA203DLNX5()

Define MsDialog oDlg202 Title STR0001 From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel //"Operação de Pré-Faturas"

oFWLayer := FWLayer():New()
oFWLayer:Init( oDlg202, .F., .T. )

// Painel Superior
oFWLayer:AddLine( 'UP', 50, .F. )
oFWLayer:AddCollumn( 'ALL', 100, .T., 'UP' )
//oFWLayer:AddWindow( 'ALL', 'oPanelUp', "Pré-Faturas", 100, .F., .T.,, 'UP', { || } )
//oPanelUp := oFWLayer:GetWinPanel( 'ALL', 'oPanelUp', 'UP' )
oPanelUp := oFWLayer:GetColPanel( 'ALL', 'UP' )

// MarkBrowse Superior
oMarkUp := FWMarkBrowse():New()
oMarkUp:SetOwner( oPanelUp )
oMarkUp:SetDescription( STR0002 ) //"Pré-Faturas"
oMarkUp:SetAlias( 'NX0' )
oMarkUp:SetMenuDef( 'JURA202' )
oMarkUp:SetFieldMark( 'NX0_OK' )
//oMarkUp:SetMark( , 'NX0', 'NX0_OK' )
oMarkUp:SetProfileID( '1' )
oMarkUp:SetCacheView( .F. )
//oMarkUp:bAllMark := { ||  JA202ALL() }
oMarkUp:SetWalkThru(.F.)
oMarkUp:SetAmbiente(.F.)	

If ExistBlock( 'JA202FS' )
  cFiltro := ExecBlock( 'JA202FS', .F., .F. )
EndIF  
 
If ValType( cFiltro ) == 'C' //.AND. !Empty( cFiltro )
	if !Empty( cFiltro )
		cFiltro := "NX0_SITUAC <> '1' .AND. (" + cFiltro + " )"
	Else
		cFiltro := "NX0_SITUAC <> '1'"
	EndIf
  oMarkUp:SetFilterDefault( cFiltro )
EndIf

JurSetLeg( oMarkUp, 'NX0' )
oMarkUp:Activate()


// Painel Inferior
oFWLayer:addLine( 'DOWN', 50, .F. )
//oFWLayer:AddCollumn( 'LEFT' ,  50, .T., 'DOWN' )
oFWLayer:AddCollumn( 'RIGHT',  100, .T., 'DOWN' )
//oFWLayer:AddWindow( 'ALL', 'oPanelDown', "Casos", 100, .F., .T.,, 'DOWN', { || } )
//oPanelDown := oFWLayer:GetWinPanel( 'ALL', 'oPanelDown', 'DOWN' )
//oPanelLeft  := oFWLayer:GetColPanel( 'LEFT' , 'DOWN'  )
oPanelRight := oFWLayer:GetColPanel( 'RIGHT', 'DOWN' )

/*
// MarkBrowse Esquerdo Contratos
oBrowseLeft  := FWMBrowse():New()
oBrowseLeft:SetOwner( oPanelLeft )
oBrowseLeft:SetDescription( STR0003 ) //"Contratos"
oBrowseLeft:SetMenuDef( 'JURA201' )   // Referencia uma funcao que nao tem menu para que exiba nenhum
oBrowseLeft:DisableDetails()
oBrowseLeft:SetAlias( 'NX8' )
oBrowseLeft:SetProfileID( '2' )
oBrowseLeft:Activate()
*/

// MarkBrowse Direito Casos
oBrowseRight := FWMBrowse():New()
oBrowseRight:SetOwner( oPanelRight )
oBrowseRight:SetDescription( STR0004 ) //"Casos"
oBrowseRight:SetMenuDef( 'JURA201' )   // Referencia uma funcao que nao tem menu para que exiba nenhum
oBrowseRight:DisableDetails()
oBrowseRight:SetAlias( 'NX1' )
oBrowseRight:SetProfileID( '3' )
oBrowseRight:Activate()


// Relacionamento entre os Paineis
/*
oRelation := FWBrwRelation():New()
oRelation:AddRelation( oMarkUp  , oBrowseLeft , { { 'NX8_FILIAL', "xFilial( 'NX8' )" }, { 'NX8_CPREFT', 'NX0_COD'    } } )
oRelation:Activate()
*/
oRelat2   := FWBrwRelation():New()
oRelat2:AddRelation( oMarkUp, oBrowseRight, { { 'NX1_FILIAL', "xFilial( 'NX1' )" }, { 'NX1_CPREFT', 'NX0_COD' } } )
oRelat2:Activate()

Activate MsDialog oDlg202 Center

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@Return aRotina - Estrutura
[n, 1] Nome a aparecer no cabecalho
[n, 2] Nome da Rotina associada
[n, 3] Reservado
[n, 4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - SimplesmeNX0 Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n, 5] Nivel de acesso
[n, 6] Habilita Menu Funcional

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aSubInc := {}
Local aSubSit := {}
Local aSubRev := {}
Local aSubTod := {}
Local aMinuta := {}

aAdd( aSubSit, { STR0005, "JA202SIT( '" + SIT_ANALISE   + "' ) ", 0, 4, 0, NIL } ) //"Análise"
aAdd( aSubSit, { STR0006, "JA202SIT( '" + SIT_EMIMINUTA + "' ) ", 0, 4, 0, NIL } ) //"Minuta"
aAdd( aSubSit, { STR0007, "JA202SIT( '" + SIT_EMIFATURA + "' ) ", 0, 4, 0, NIL } ) //"Definitivo"

aAdd( aSubInc, { STR0008, "JURA202B"        , 0, 3, 0, NIL } ) //"Time-Sheet"
aAdd( aSubInc, { STR0009, 'JURA202C'        , 0, 3, 0, NIL } ) //"Despesas"
aAdd( aSubInc, { STR0010, 'JURA202D'        , 0, 3, 0, NIL } ) //"Lanc.Tabelado"

aAdd( aSubRev, { STR0011, "JA202REV( '1' )" , 0, 4, 0, NIL } ) //"Envio"
aAdd( aSubRev, { STR0012, "JA202REV( '2' )" , 0, 4, 0, NIL } ) //"Retorno"
aAdd( aSubRev, { STR0013, "JA202REV( '3' )" , 0, 4, 0, NIL } ) //"Emitir Fatura"
aAdd( aSubRev, { STR0014, "JA202REV( '4' )" , 0, 4, 0, NIL } ) //"Emitir Minuta"

aAdd( aSubTod, { STR0015, 'JA202ALL( .T. )' , 0, 4, 0, NIL } ) //"Marcar"
aAdd( aSubTod, { STR0016, 'JA202ALL( .F. )' , 0, 4, 0, NIL } ) //"Desmarcar"

aAdd( aMinuta, { STR0104, 'JA203BASS( oMarkUp )' , 0, 5, 0, NIL } ) //"Fila"
aAdd( aMinuta, { STR0066, 'JURA203' , 0, 3, 0, NIL } ) //"Emitir"

aAdd( aRotina, { STR0017, 'PesqBrw'         , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0152, 'J202FltCs( oMarkUp )' , 0, 3, 0, .T. } ) //"Pesq. por Caso"
aAdd( aRotina, { STR0018, 'VIEWDEF.JURA202' , 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0019, 'JA202SBOT( 4 ) ' , 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0020, aSubInc           , 0, 0, 0, NIL } ) //"Novos"
aAdd( aRotina, { STR0021, aSubSit           , 0, 0, 0, NIL } ) //"Situação"
aAdd( aRotina, { STR0022, aSubRev           , 0, 0, 0, NIL } ) //"Revisão"
aAdd( aRotina, { STR0023, aSubTod           , 0, 0, 0, NIL } ) //"Todos"
aAdd( aRotina, { STR0006, aMinuta           , 0, 0, 0, NIL } ) //"Minuta"
aAdd( aRotina, { STR0024, 'JA202CANC'       , 0, 5, 0, NIL } ) //"Cancelar"
aAdd( aRotina, { STR0025, 'J202RefPre()'    , 0, 6, 0, NIL } ) //"Refazer"  
aAdd( aRotina, { STR0123, 'SairTela()'      , 0, 3, 0, NIL } )

Return aRotina
       


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local aAux         := {}
Local oModel       := FWLoadModel( 'JURA202' )
Local oStrNT1Model := oModel:GetModel( 'NT1DETAIL' ):GetStruct()
Local oStrNUEModel := oModel:GetModel( 'NUEDETAIL' ):GetStruct() 
//Local oStrNUIModel := oModel:GetModel( 'NUIDETAIL' ):GetStruct()
Local oStrNV4Model := oModel:GetModel( 'NV4DETAIL' ):GetStruct()
Local oStrNVYModel := oModel:GetModel( 'NVYDETAIL' ):GetStruct()
Local oStrNX0Model := oModel:GetModel( 'NX0MASTER' ):GetStruct()
Local oStrNX1Model := oModel:GetModel( 'NX1DETAIL' ):GetStruct()
Local oStrNX2Model := oModel:GetModel( 'NX2DETAIL' ):GetStruct()
Local oStrNX8Model := oModel:GetModel( 'NX8DETAIL' ):GetStruct()
Local oStrNVVModel := oModel:GetModel( 'NVVDETAIL' ):GetStruct()
Local oStrNX4Model := oModel:GetModel( 'NX4DETAIL' ):GetStruct()
Local oStrNXGModel := oModel:GetModel( 'NXGDETAIL' ):GetStruct()
Local oStructNT1   := FWFormStruct( 2, 'NT1' )  // Fixo
Local oStructNUE   := FWFormStruct( 2, 'NUE' )  // Time Sheet
//Local oStructNUI   := FWFormStruct( 2, 'NUI' )  // Exito
Local oStructNV4   := FWFormStruct( 2, 'NV4' )  // Tabelado
Local oStructNVV   := FWFormStruct( 2, 'NVV' )  // Fat. Adicional
Local oStructNVY   := FWFormStruct( 2, 'NVY' )  // Despesas
Local oStructNX0   := FWFormStruct( 2, 'NX0' )  // Pre-fatura
Local oStructNX1   := FWFormStruct( 2, 'NX1' )  // Caso
Local oStructNX2   := FWFormStruct( 2, 'NX2' )  // Participante
Local oStructNX4   := FWFormStruct( 2, 'NX4' )  // Historico de Cobrança
Local oStructNX8   := FWFormStruct( 2, 'NX8' )  // Contrato
Local oStructNXG   := FWFormStruct( 2, 'NXG' )  // Pagadores
Local oView

oStructNT1:RemoveField( 'NT1_DCONTR' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CCLIEN' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CLOJA'  )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DCLIEN' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CTPHON' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DTPHON' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )

//oStructNUI:RemoveField( "NUI_DCLIEN" ) //Campos Virtuais utilizados na rotina JURA203
//oStructNUI:RemoveField( "NUI_DCASO"  ) //Campos Virtuais utilizados na rotina JURA203

oStructNT1:RemoveField( "NT1_DTAEMI" )  //Campos Virtuais utilizados na rotina JURA203
//oStructNUI:RemoveField( "NUI_DTAEMI" )  //Campos Virtuais utilizados na rotina JURA203
oStructNVV:RemoveField( "NVV_DTAEMI" )  //Campos Virtuais utilizados na rotina JURA203                         

oStructNXG:RemoveField( "NXG_COD" )
oStructNXG:RemoveField( "NXG_CCONTR" )  
oStructNXG:RemoveField( "NXG_FILA" )  

//
// Libera os campos para a alteracao
//
oStrNT1Model:SetProperty( 'NT1_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStrNT1Model:SetProperty( 'NT1_CTPFTU', MODEL_FIELD_NOUPD, .F. )
oStrNT1Model:SetProperty( 'NT1_DTPFTU', MODEL_FIELD_NOUPD, .F. )
oStrNT1Model:SetProperty( 'NT1_SITUAC', MODEL_FIELD_NOUPD, .F. )

oStrNVVModel:SetProperty( 'NVV_TKRET' , MODEL_FIELD_NOUPD, .F. )

oStrNUEModel:SetProperty( 'NUE_CMOEDA', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_CATIVI', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_DATIVI', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_COBRAR', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_CPART2', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_DPART2', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_DATATS', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_HORAR' , MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_REVISA', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_TEMPOR', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_VALOR' , MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_VALORH', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_VALOR1', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_UTR'   , MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_HORAR' , MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_TEMPOR', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_CRETIF', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_DRETIF', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_DESC'  , MODEL_FIELD_NOUPD, .F. )

oStrNUEModel:SetProperty( 'NUE_CGRPCL', MODEL_FIELD_NOUPD, .T. )
oStrNUEModel:SetProperty( 'NUE_CCLIEN', MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_CLOJA' , MODEL_FIELD_NOUPD, .F. )
oStrNUEModel:SetProperty( 'NUE_CCASO' , MODEL_FIELD_NOUPD, .F. )

//oStrNUIModel:SetProperty( 'NUI_TKRET' , MODEL_FIELD_NOUPD, .F. )

oStrNV4Model:SetProperty( 'NV4_COBRAR', MODEL_FIELD_NOUPD, .F. )
oStrNV4Model:SetProperty( 'NV4_DESCRI', MODEL_FIELD_NOUPD, .F. )
oStrNV4Model:SetProperty( 'NV4_TKRET' , MODEL_FIELD_NOUPD, .F. )

oStrNVYModel:SetProperty( 'NVY_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_COBRAR', MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_OBSCOB', MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_CPART' , MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_DPART' , MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_CTPDSP', MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_DTPDSP', MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_TPCOB' , MODEL_FIELD_NOUPD, .F. )
oStrNVYModel:SetProperty( 'NVY_DESCRI', MODEL_FIELD_NOUPD, .F. )

oStrNX0Model:SetProperty( 'NX0_CCONTA', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_DCONTA', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_OBSFAT', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_VLFATD', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_VLFATH', MODEL_FIELD_NOUPD, .T. )//Só alterar valor TS
oStrNX0Model:SetProperty( 'NX0_VTS'   , MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_ALTPER', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_CPART' , MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_DPART' , MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_DESCH' , MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_PDESCH', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_ACRESH', MODEL_FIELD_NOUPD, .F. )
oStrNX0Model:SetProperty( 'NX0_PACREH', MODEL_FIELD_NOUPD, .F. )
//oStrNX0Model:SetProperty( 'NX0_VFATH2', MODEL_FIELD_NOUPD, .F. ) //Campo nao implementado (Valor de Honorarios com Desconto/Acrescimo)
//oStrNX0Model:SetProperty( 'NX0_SITCB' , MODEL_FIELD_NOUPD, .F. )

oStrNX1Model:SetProperty( 'NX1_REDAC' , MODEL_FIELD_NOUPD, .F. )
oStrNX1Model:SetProperty( 'NX1_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStrNX1Model:SetProperty( 'NX1_TSREV' , MODEL_FIELD_NOUPD, .F. )
oStrNX1Model:SetProperty( 'NX1_DSPREV', MODEL_FIELD_NOUPD, .F. )
oStrNX1Model:SetProperty( 'NX1_TABREV', MODEL_FIELD_NOUPD, .F. )
oStrNX1Model:SetProperty( 'NX1_VDESP' , MODEL_FIELD_NOUPD, .F. )
oStrNX1Model:SetProperty( 'NX1_VTS'   , MODEL_FIELD_NOUPD, .F. )

oStrNX2Model:SetProperty( 'NX2_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStrNX2Model:SetProperty( 'NX2_VALOR1', MODEL_FIELD_NOUPD, .F. )
oStrNX2Model:SetProperty( 'NX2_UTR'   , MODEL_FIELD_NOUPD, .F. )
oStrNX2Model:SetProperty( 'NX2_HORAR' , MODEL_FIELD_NOUPD, .F. )
oStrNX2Model:SetProperty( 'NX2_TEMPOR', MODEL_FIELD_NOUPD, .F. )
oStrNX2Model:SetProperty( 'NX2_VLHTBH', MODEL_FIELD_NOUPD, .F. )
oStrNX2Model:SetProperty( 'NX2_VALORH', MODEL_FIELD_NOUPD, .F. )

oStrNX8Model:SetProperty( 'NX8_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStrNX8Model:SetProperty( 'NX8_VTS'   , MODEL_FIELD_NOUPD, .F. )

oStrNX4Model:SetProperty( 'NX4_DTINC' , MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_HRINC' , MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_HIST'  , MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_DTSAID', MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_HRSAID', MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_DTRET' , MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_HRRET' , MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_CPART' , MODEL_FIELD_NOUPD, .F. )
oStrNX4Model:SetProperty( 'NX4_DPART' , MODEL_FIELD_NOUPD, .F. )

JurSetAgrp( 'NX0',, oStructNX0 )

//
// Retira os campos de relacionamento dos grids
//
aAux := oModel:GetModel( 'NX0MASTER' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNX0:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NX8DETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNX8:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NX4DETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNX4:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NVVDETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNVV:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NX1DETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNX1:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NT1DETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNT1:RemoveField( aX[1] ) } )
//aAux := oModel:GetModel( 'NUIDETAIL' ):GetRelation()
//aEVal( aAux[1], { | aX | oStructNUI:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NX2DETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNX2:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NUEDETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNUE:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NVYDETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNVY:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NV4DETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNV4:RemoveField( aX[1] ) } )
aAux := oModel:GetModel( 'NXGDETAIL' ):GetRelation()
aEVal( aAux[1], { | aX | oStructNXG:RemoveField( aX[1] ) } )  

oView := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'JURA202_NX0', oStructNX0, 'NX0MASTER' )
oView:AddGrid(  'JURA202_NT1', oStructNT1, 'NT1DETAIL' )
oView:AddGrid(  'JURA202_NUE', oStructNUE, 'NUEDETAIL' )
//oView:AddGrid(  'JURA202_NUI', oStructNUI, 'NUIDETAIL' )
oView:AddGrid(  'JURA202_NV4', oStructNV4, 'NV4DETAIL' )
oView:AddGrid(  'JURA202_NVV', oStructNVV, 'NVVDETAIL' )
oView:AddGrid(  'JURA202_NVY', oStructNVY, 'NVYDETAIL' )
oView:AddGrid(  'JURA202_NX1', oStructNX1, 'NX1DETAIL' )
oView:AddGrid(  'JURA202_NX2', oStructNX2, 'NX2DETAIL' )
oView:AddGrid(  'JURA202_NX4', oStructNX4, 'NX4DETAIL' )
oView:AddGrid(  'JURA202_NX8', oStructNX8, 'NX8DETAIL' )
oView:AddGrid(  'JURA202_NXG', oStructNXG, 'NXGDETAIL' )

oView:CreateHorizontalBox( 'SUPERIOR' , 35 )
oView:CreateHorizontalBox( 'INFERIOR' , 65 )

oView:CreateFolder( 'FOLDER_01', 'SUPERIOR' )
oView:AddSheet( 'FOLDER_01', 'ABA_01', STR0026 ) //"Pré-Fatura"
oView:AddSheet( 'FOLDER_01', 'ABA_02', STR0027 ) //"Fat. Adicional"
oView:AddSheet( 'FOLDER_01', 'ABA_03', STR0028 ) //"Histórico"
oView:AddSheet( 'FOLDER_01', 'ABA_04', STR0103 ) //"Divisão de Pré-Faturas"

oView:CreateFolder( 'FOLDER_02', 'INFERIOR' )
oView:AddSheet( 'FOLDER_02', 'ABA_01', STR0003 ) //"Contratos"
oView:AddSheet( 'FOLDER_02', 'ABA_02', STR0029 ) //"Fixo"
oView:AddSheet( 'FOLDER_02', 'ABA_03', STR0004 ) //"Casos"
oView:AddSheet( 'FOLDER_02', 'ABA_04', STR0030 ) //"Profissionais"
oView:AddSheet( 'FOLDER_02', 'ABA_05', STR0008 ) //"Time-Sheet"
oView:AddSheet( 'FOLDER_02', 'ABA_06', STR0009 ) //"Despesas"
oView:AddSheet( 'FOLDER_02', 'ABA_07', STR0010 ) //"Lanc.Tabelado"
//oView:AddSheet( 'FOLDER_02', 'ABA_08', STR0031 ) //"Exito"

oView:CreateHorizontalBox( 'FOLDER_NX0', 100,,, 'FOLDER_01', 'ABA_01' )
oView:CreateHorizontalBox( 'FOLDER_NVV', 100,,, 'FOLDER_01', 'ABA_02' )
oView:CreateHorizontalBox( 'FOLDER_NX4', 100,,, 'FOLDER_01', 'ABA_03' )
oView:CreateHorizontalBox( 'FOLDER_NXG', 100,,, 'FOLDER_01', 'ABA_04' )

oView:CreateHorizontalBox( 'FOLDER_NX8', 100,,, 'FOLDER_02', 'ABA_01' )
oView:CreateHorizontalBox( 'FOLDER_NT1', 100,,, 'FOLDER_02', 'ABA_02' )
oView:CreateHorizontalBox( 'FOLDER_NX1', 100,,, 'FOLDER_02', 'ABA_03' )
oView:CreateHorizontalBox( 'FOLDER_NX2', 100,,, 'FOLDER_02', 'ABA_04' )
oView:CreateHorizontalBox( 'FOLDER_NUE', 100,,, 'FOLDER_02', 'ABA_05' )
oView:CreateHorizontalBox( 'FOLDER_NVY', 100,,, 'FOLDER_02', 'ABA_06' )
oView:CreateHorizontalBox( 'FOLDER_NV4', 100,,, 'FOLDER_02', 'ABA_07' )
//oView:CreateHorizontalBox( 'FOLDER_NUI', 100,,, 'FOLDER_02', 'ABA_08' )

oView:SetOwnerView( 'JURA202_NX0', 'FOLDER_NX0' )
oView:SetOwnerView( 'JURA202_NT1', 'FOLDER_NT1'	)
oView:SetOwnerView( 'JURA202_NUE', 'FOLDER_NUE'	)
//oView:SetOwnerView( 'JURA202_NUI', 'FOLDER_NUI'	)
oView:SetOwnerView( 'JURA202_NV4', 'FOLDER_NV4'	)
oView:SetOwnerView( 'JURA202_NVV', 'FOLDER_NVV' )
oView:SetOwnerView( 'JURA202_NVY', 'FOLDER_NVY'	)
oView:SetOwnerView( 'JURA202_NX1', 'FOLDER_NX1'	)
oView:SetOwnerView( 'JURA202_NX2', 'FOLDER_NX2'	)
oView:SetOwnerView( 'JURA202_NX4', 'FOLDER_NX4' )
oView:SetOwnerView( 'JURA202_NX8', 'FOLDER_NX8'	)
oView:SetOwnerView( 'JURA202_NXG', 'FOLDER_NXG' )

If nOperacao == OP_ALTERAR
	oView:SetNoInsertLine( 'JURA202_NX8' )
//	oView:SetNoUpdateLine( 'JURA202_NX8' )
	oView:SetNoDeleteLine( 'JURA202_NX8' )
	
	oView:SetNoInsertLine( 'JURA202_NT1' )
	oView:SetNoDeleteLine( 'JURA202_NT1' )
	
	oView:SetNoInsertLine( 'JURA202_NX1' )
	oView:SetNoDeleteLine( 'JURA202_NX1' )
	
	oView:SetNoInsertLine( 'JURA202_NUE' )
	oView:SetNoDeleteLine( 'JURA202_NUE' )
	
	oView:SetNoInsertLine( 'JURA202_NVY' )
	oView:SetNoDeleteLine( 'JURA202_NVY' )
	
	oView:SetNoInsertLine( 'JURA202_NV4' )
	oView:SetNoDeleteLine( 'JURA202_NV4' )
	
	oView:SetNoInsertLine( 'JURA202_NX2' )
	oView:SetNoDeleteLine( 'JURA202_NX2' )
	
	//oView:SetNoInsertLine( 'JURA202_NUI' )
    //oView:SetNoDeleteLine( 'JURA202_NUI' ) 
	
	oView:AddUserButton( STR0032, "SALVAR"        , { | oView, oButton | JA202REDA1(  oView, '1'     ) } ) //"Copiar Red. PF."
	oView:AddUserButton( STR0033, "EDITABLE"      , { | oView, oButton | JA202MNURED( oView, oButton ) } ) //"Redação"
	oView:AddUserButton( STR0095, "GCTIMG32_OCEAN", { | oView | JURA144Bt1( oView ) } ) //Botão - "Corrigir TS"
	oView:AddUserButton( STR0137, "EDITABLE"      , { | oView | JA202BTOBS( oView, "NUH", STR0139 ) } ) //Botão - "OBS Cliente" / "Observação de Faturamento do Cliente"
	oView:AddUserButton( STR0096, "EDITABLE"      , { | oView | JA202BTOBS( oView, "NVE", STR0140 ) } ) //Botão - "OBS Caso" / "Observação do Caso"
	oView:AddUserButton( STR0034, "RELOAD_OCEAN"  , { | oView, oButton | JA202MNUORI( oView, oButton ) } ) //"Val. Original"  
	oView:AddUserButton( STR0105, "CFGPANEL"      , { | oView | JA202OPERA( oView ) } )  // "Operações"  
	oView:AddUserButton( STR0015, "EDITABLE"      , { | oView, oBotao | J202Marcar(oView, oBotao) } ) // "Marcar"
	
EndIf

oView:AddUserButton( STR0145,	"CLIPS", { | oView, oBotao | J202Anexo(oBotao) } ) // "Anexos"

oView:SetViewProperty( 'JURA202_NUE', "ENABLEDGRIDDETAIL", { 70 } )

//oView:SetViewProperty( 'JURA202_NUI', "ENABLEDGRIDDETAIL", { 70 } )
//oView:SetViewProperty( 'JURA202_NV4', "ENABLEDGRIDDETAIL", { 70 } )
//oView:SetViewProperty( 'JURA202_NVY', "ENABLEDGRIDDETAIL", { 70 } )
//oView:SetViewProperty( 'JURA202_NX1', "ENABLEDGRIDDETAIL", { 70 } )
//oView:SetViewProperty( 'JURA202_NX2', "ENABLEDGRIDDETAIL", { 70 } )
//oView:SetViewProperty( 'JURA202_NX8', "ENABLEDGRIDDETAIL", { 70 } )
//oView:SetViewProperty( 'JURA202_NT1', "ENABLEDGRIDDETAIL", { 70 } )

oView:SetDescription( STR0026 ) //"Pré-Fatura"

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNX0 := FWFormStruct( 1, 'NX0' )  // Pre-fatura
Local oStructNX8 := FWFormStruct( 1, 'NX8' )  // Contrato
Local oStructNT1 := FWFormStruct( 1, 'NT1' )  // Fixo
Local oStructNX1 := FWFormStruct( 1, 'NX1' )  // Caso
Local oStructNX2 := FWFormStruct( 1, 'NX2' )  // Participante
Local oStructNUE := FWFormStruct( 1, 'NUE' )  // Time Sheet
Local oStructNV4 := FWFormStruct( 1, 'NV4' )  // Tabelado
Local oStructNVY := FWFormStruct( 1, 'NVY' )  // Despesas
//Local oStructNUI := FWFormStruct( 1, 'NUI' )  // Exito
Local oStructNVV := FWFormStruct( 1, 'NVV' )  // Fat. Adicional
Local oStructNX4 := FWFormStruct( 1, 'NX4' )  // Historico de cobrança
Local oStructNXG := FWFormStruct( 1, 'NXG' )  // Pagadores

oStructNT1:RemoveField( 'NT1_DCONTR' ) //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CCLIEN' ) //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CLOJA'  ) //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DCLIEN' ) //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CTPHON' ) //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DTPHON' ) //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )

//oStructNUI:RemoveField( "NUI_DCLIEN" ) //Campos Virtuais utilizados na rotina JURA203
//oStructNUI:RemoveField( "NUI_DCASO"  ) //Campos Virtuais utilizados na rotina JURA203

oStructNX0:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
//oStructNUI:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNV4:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNVV:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNVY:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNX1:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNX2:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
//oStructNX4:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
oStructNX8:SetProperty( '*', MODEL_FIELD_NOUPD, .T. ) 
oStructNXG:SetProperty( '*', MODEL_FIELD_NOUPD, .F. ) 

oStructNT1:SetProperty( 'NT1_DESCRI', MODEL_FIELD_NOUPD, .F. )
oStructNT1:SetProperty( 'NT1_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNT1:SetProperty( 'NT1_CTPFTU', MODEL_FIELD_NOUPD, .F. )
oStructNT1:SetProperty( 'NT1_DTPFTU', MODEL_FIELD_NOUPD, .F. )
oStructNUE:SetProperty( 'NUE_TKRET' , MODEL_FIELD_NOUPD, .F. )
//oStructNUI:SetProperty( 'NUI_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNV4:SetProperty( 'NV4_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNVV:SetProperty( 'NVV_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNVY:SetProperty( 'NVY_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNX1:SetProperty( 'NX1_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNX2:SetProperty( 'NX2_TKRET' , MODEL_FIELD_NOUPD, .F. )
oStructNX8:SetProperty( 'NX8_TKRET' , MODEL_FIELD_NOUPD, .F. )  

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel := MPFormModel():New( 'JURA202', /*Pre-Validacao*/, { |oModel| JA202TOK(oModel) }, { |oModel| JA202CM(oModel) } , {|| JA202FwCan(Self) }/* Cancel*/ )
oModel:AddFields( 'NX0MASTER', NIL, oStructNX0, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid( 'NX8DETAIL', 'NX0MASTER', oStructNX8, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NX8_TKRET' ) } )
oModel:AddGrid( 'NX4DETAIL', 'NX0MASTER', oStructNX4, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NVVDETAIL', 'NX0MASTER', oStructNVV, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NVV_TKRET' ) } )
oModel:AddGrid( 'NX1DETAIL', 'NX8DETAIL', oStructNX1, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NX1_TKRET' ) } )
oModel:AddGrid( 'NT1DETAIL', 'NX8DETAIL', oStructNT1, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NT1_TKRET' ) } )
//oModel:AddGrid( 'NUIDETAIL', 'NX1DETAIL', oStructNUI, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NUI_TKRET' ) } )
oModel:AddGrid( 'NX2DETAIL', 'NX1DETAIL', oStructNX2, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NX2_TKRET' ) } )
oModel:AddGrid( 'NUEDETAIL', 'NX1DETAIL', oStructNUE, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NUE_TKRET' ) } )
//Não utilizar a JA202LOAD nas despesas, por ser netos do contrato e bloqueio do campo marcar
//oModel:AddGrid( 'NVYDETAIL', 'NX1DETAIL', oStructNVY, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc, x| JA202LOAD( oStruc, 'NVY_TKRET', x ) } )
oModel:AddGrid( 'NVYDETAIL', 'NX1DETAIL', oStructNVY, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NV4DETAIL', 'NX1DETAIL', oStructNV4, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, { |oStruc| JA202LOAD( oStruc, 'NV4_TKRET' ) } )
oModel:AddGrid( 'NXGDETAIL', 'NX0MASTER', oStructNXG, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )

oModel:SetDescription( STR0035 ) //"Modelo de Dados de Pré Fatura"
oModel:GetModel( 'NX0MASTER' ):SetDescription( STR0036 ) //"Dados da Pré-Fatura"
oModel:GetModel( 'NX8DETAIL' ):SetDescription( STR0046 ) //'Dados dos Contratos da Pré-Fatura'
oModel:GetModel( 'NX1DETAIL' ):SetDescription( STR0043 ) //"Dados dos Casos da Pré-Fatura"
oModel:GetModel( 'NX2DETAIL' ):SetDescription( STR0044 ) //"Dados dos Profissionais dos Casos da Pré-Fatura"
oModel:GetModel( 'NUEDETAIL' ):SetDescription( STR0038 ) //"Dados dos Time Sheets dos Casos da Pré-Fatura"
oModel:GetModel( 'NVYDETAIL' ):SetDescription( STR0042 ) //"Dados das Despesas dos Casos da Pré-Fatura"
oModel:GetModel( 'NV4DETAIL' ):SetDescription( STR0040 ) //"Dados dos Lanc. Tabelado dos Casos da Pré-Fatura"
oModel:GetModel( 'NT1DETAIL' ):SetDescription( STR0037 ) //"Dados dos Fixo da Pré-Fatura"
//oModel:GetModel( 'NUIDETAIL' ):SetDescription( STR0039 ) //"Dados dos Existos dos Casos da Pré-Fatura"
oModel:GetModel( 'NVVDETAIL' ):SetDescription( STR0041 ) //'Dados dos Faturamentos Adicionais'
oModel:GetModel( 'NX4DETAIL' ):SetDescription( STR0045 ) //'Dados dos Historicos da Pré-Fatura'
oModel:GetModel( 'NXGDETAIL' ):SetDescription( STR0103 ) //'Pagadores"

//contratos da pré
oModel:SetRelation( 'NX8DETAIL', { { 'NX8_FILIAL', "xFilial( 'NX8' )" },  ;
																	 { 'NX8_CPREFT', 'NX0_COD'    } }, NX8->( "NX8_FILIAL + NX8_CPREFT" ) )
//Parcelas fixas do contrato selecionado
oModel:SetRelation( 'NT1DETAIL', { { 'NT1_FILIAL', "xFilial( 'NT1' )" }, ;
																	 { 'NT1_CCONTR', 'NX8_CCONTR' },       ;
																	 { 'NT1_CPREFT', 'NX0_COD' } }, NT1->( "NT1_FILIAL +NT1_CCONTR + NT1_CPREFT" ) )

//Casos do contrato selecionado
oModel:SetRelation( 'NX1DETAIL', { { 'NX1_FILIAL', "xFilial( 'NX1' )" },  ;
																	 { 'NX1_CPREFT', 'NX0_COD'    },        ;
																	 { 'NX1_CCONTR', 'NX8_CCONTR' } }, NX1->( "NX1_FILIAL + NX1_CPREFT + NX1_CCONTR" ) )
//Participantes do caso selecionado
oModel:SetRelation( 'NX2DETAIL', { { 'NX2_FILIAL', "xFilial( 'NX2' )" }, ;
																	 { 'NX2_CPREFT', 'NX0_COD'    },       ;
																	 { 'NX2_CCONTR', 'NX1_CCONTR' },       ;
																	 { 'NX2_CCLIEN', 'NX1_CCLIEN' },       ;
																	 { 'NX2_CLOJA' , 'NX1_CLOJA' },        ;
																	 { 'NX2_CCASO' , 'NX1_CCASO'  } }, NX2->( "NX2_FILIAL + NX2_CPREFT + NX2_CCONTR + NX2_CCLIEN + NX2_CLOJA + NX2_CCASO" ) )

//Time-Sheets do caso selecionado

oModel:SetRelation( 'NUEDETAIL', { { 'NUE_FILIAL', "xFilial( 'NUE' )" },;
																	 { 'NUE_CPREFT', 'NX0_COD'  	},       ;
																	 { 'NUE_CCLIEN', 'NX1_CCLIEN' },       ;
																	 { 'NUE_CLOJA' , 'NX1_CLOJA'  },       ;
																	 { 'NUE_CCASO' , 'NX1_CCASO'  } }, NUE->( "NUE_FILIAL + NUE_DATATS"  ) )  //Alteração da ordenação por data (ch 3942)

//Despesas do caso selecionado
oModel:SetRelation( 'NVYDETAIL', { { 'NVY_FILIAL', "xFilial( 'NVY' )" }, ;
																	 { 'NVY_CPREFT', "NX0_COD"    },       ;
																	 { 'NVY_CCLIEN', "NX1_CCLIEN" },       ;
																	 { 'NVY_CLOJA' , "NX1_CLOJA"  },       ;
																	 { 'NVY_CCASO' , 'NX1_CCASO'  } }, NVY->( "NVY_FILIAL + NVY_DATA"  ) ) //Alteração da ordenação por data (ch 3962)
//Tabelados do caso selecionado
oModel:SetRelation( 'NV4DETAIL', { { "NV4_FILIAL", "xFilial( 'NV4' )" }, ;
																	 { "NV4_CPREFT", "NX0_COD"    },       ;
																	 { "NV4_CCLIEN", "NX1_CCLIEN" },       ;
																	 { "NV4_CLOJA" , "NX1_CLOJA"  },       ;
																	 { "NV4_CCASO" , "NX1_CCASO"  } }, NV4->( "NV4_FILIAL + NV4_DTLANC"  ) ) //Alteração da ordenação por data (ch 3963)

//Parcelas de êxito do caso
/*oModel:SetRelation( 'NUIDETAIL', { { 'NUI_FILIAL', "xFilial( 'NUI' )" },  ;
																	 { "NUI_CPREFT", "NX0_COD"    },       ;
																	 { "NUI_CCLIEN", "NX1_CCLIEN" },       ;
																	 { "NUI_CLOJA" , "NX1_CLOJA"  },       ;
																	 { 'NUI_NUMCAS', 'NX1_CCASO'  } }, NUI->( "NUI_FILIAL + NUI_CPREFT + NUI_CCLIEN + NUI_CLOJA + NUI_NUMCAS") )
*/
//Faturas adicionais
oModel:SetRelation( 'NVVDETAIL', { { "NVV_FILIAL", "xFilial( 'NVV' )" },  ;
																	 { "NVV_CPREFT", "NX0_COD"    } }, NVV->( "NVV_FILIAL + NVV_CPREFT" ) )

//Hist Cobrança
oModel:SetRelation( 'NX4DETAIL', { { 'NX4_FILIAL', "xFilial( 'NX4' )" },  ;
																	 { 'NX4_CPREFT', 'NX0_COD'    } }, NX4->( "NX4_FILIAL + NX4_CPREFT") )

//Cliente Pagador
oModel:GetModel( 'NXGDETAIL' ):SetUniqueLine( { "NXG_CLIPG", "NXG_LOJAPG" } )
oModel:SetRelation( 'NXGDETAIL', { { "NXG_FILIAL", "xFilial( 'NXG' )" },  ;
																	 { "NXG_CPREFT", "NX0_COD"    } }, NXG->( "NXG_FILIAL + NXG_CPREFT" ) )

oModel:SetOptional( 'NT1DETAIL', .T. )
oModel:SetOptional( 'NUEDETAIL', .T. )
//oModel:SetOptional( 'NUIDETAIL', .T. )
oModel:SetOptional( 'NV4DETAIL', .T. )
oModel:SetOptional( 'NVVDETAIL', .T. )
oModel:SetOptional( 'NVYDETAIL', .T. )
oModel:SetOptional( 'NX2DETAIL', .T. )
oModel:SetOptional( 'NX4DETAIL', .T. )
oModel:SetOptional( 'NXGDETAIL', .T. )

oModel:SetOptional( 'NX1DETAIL', .T. )
oModel:SetOptional( 'NX2DETAIL', .T. )
oModel:SetOptional( 'NX8DETAIL', .T. )

oModel:GetModel( "NX4DETAIL" ):SetDelAllLine( .T. )

oModel:SetVldActivate( { |oModel| JA202CANAT( oModel ) } )

oModel:SetActivate( { |oModel| JA202CPYMD( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202SBot
Determinar a acao

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202SBot( nOpc )
Local lConfirmou := .F.

nOperacao := nOpc

If     nOperacao == 3
	FWExecView( STR0047, 'JURA202', 3,, { || lConfirmou := .T. } ) //"Operação da Pre-Fatura"
	
ElseIf nOperacao == 4
	FWExecView( STR0047, 'JURA202', 4,, { || lConfirmou := .F. } ) //"Operação da Pre-Fatura"
EndIf

Return NIL


///-------------------------------------------------------------------
/*/{Protheus.doc} JA202CM
Commit dos dados

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function JA202CM( oModel )
Local aArea    := GetArea()
Local nOpc     := oModel:GetOperation()
Local lUpdt    := .F.
Local nI
Local nY
Local nINX8
Local nINT1
Local nINVV
Local nINX1
Local nINX2
Local nINUE
Local nINVY
//Local nQteNX8
//Local nINUI
Local nINV4
Local aSaveLines  := FWSaveRows( oModel )

//Opção para avaliar a alteração de valores do FormFields
//Local bBeforeCommit
//Local bAfterCommit
//Local aDados := {}
Local oModelNX0 := oModel:GetModel( 'NX0MASTER' )
Local aNXOData  := oModelNX0:GetData()
//Local oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
//Local oModelNX2 := oModel:GetModel( 'NX2DETAIL' )
//Local oModelNUE := oModel:GetModel( 'NUEDETAIL' )

Local oModelNX8 := oModel:GetModel( 'NX8DETAIL' )
Local oModelNT1 := oModel:GetModel( 'NT1DETAIL' )
//Local oModelNUI := oModel:GetModel( 'NUIDETAIL' )
Local oModelNVV := oModel:GetModel( 'NVVDETAIL' )
Local oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
Local oModelNX2 := oModel:GetModel( 'NX2DETAIL' )
Local oModelNUE := oModel:GetModel( 'NUEDETAIL' )
Local oModelNVY := oModel:GetModel( 'NVYDETAIL' )
Local oModelNV4 := oModel:GetModel( 'NV4DETAIL' )
Local cCodPreFt := oModelNX0:GetValue("NX0_COD")

//Verifica se houve alteração no modelo de dados
for nI := 1 to len(aNXOData)
	lUpdt := lUpdt .OR. aNXOData[NI][3]
Next

if !lUpdt //Fatura Adicional da pré.
	for nINVV := 1 to oModelNVV:GetQtdLine()
		oModelNVV:GoLine(nINVV)
		lUpdt := lUpdt .OR. oModelNVV:IsUpdated()
		if lUpdt
			Exit
		EndIf
	Next
EndIF
if !lUpdt
	for nINX8 := 1 to oModelNX8:GetQtdLine()   //Contratos da pré
		oModelNX8:GoLine(nINX8)
		lUpdt := lUpdt .OR. oModelNX8:IsUpdated()
		if lUpdt
			Exit
		EndIf
		
		if !lUpdt //Parcelas do contrato
			for nINT1 := 1 to oModelNT1:GetQtdLine()
				oModelNT1:GoLine(nINT1)
				lUpdt := lUpdt .OR. oModelNT1:IsUpdated()
				if lUpdt
					Exit
				EndIf
			Next
		EndIF
		if !lUpdt //Caso do contrato
			for nINX1 := 1 to oModelNX1:GetQtdLine()
				oModelNX1:GoLine(nINX1)
				lUpdt := lUpdt .OR. oModelNX1:IsUpdated()
				if lUpdt
					Exit
				EndIf //Participantes do caso
				if !lUpdt
					for nINX2 := 1 to oModelNX2:GetQtdLine()
						oModelNX2:GoLine(nINX2)
						lUpdt := lUpdt .OR. oModelNX2:IsUpdated()
					Next
				EndIF
				if !lUpdt //Time-Sheets do caso
					for nINUE := 1 to oModelNUE:GetQtdLine()
						oModelNUE:GoLine(nINUE)
						lUpdt := lUpdt .OR. oModelNUE:IsUpdated()
					Next
				EndIF
				if !lUpdt //Despesas do caso
					for nINVY := 1 to oModelNVY:GetQtdLine()
						oModelNVY:GoLine(nINVY)
						lUpdt := lUpdt .OR. oModelNVY:IsUpdated()
					Next
				EndIF
				if !lUpdt //Tabelados do caso
					for nINV4 := 1 to oModelNV4:GetQtdLine()
						oModelNV4:GoLine(nINV4)
						lUpdt := lUpdt .OR. oModelNV4:IsUpdated()
					Next
				EndIF
				/*
				if !lUpdt //Êxitos do caso
					for nINVY := 1 to oModelNUI:GetQtdLine()
						oModelNUI:GoLine(nINVY)
						lUpdt := lUpdt .OR. oModelNUI:IsUpdated()
						if lUpdt
							Exit
						EndIf
					Next
				EndIf
				*/
			Next
		EndIF
		
	Next
EndIF

If (nOpc  == MODEL_OPERATION_UPDATE)
	/*
	// Troca a situacao da Pre-fatura para 3 - Alterada
	If lUpdt
	For nINX8 := 1 to oModelNX8:GetQtdLine()   //Contratos da pré
	oModelNX8:GoLine(nINX8)
	nQteNX8 := 0
	If FwFldGet('NX8_TKRET')
	nQteNX8 += 1
	EndIf
	Next
	If nQteNX8 == oModelNX8:GetQtdLine()
	oModelNX0:LoadValue( 'NX0_SITUAC', SIT_SUBSTITUIDA )
	Else
	oModelNX0:LoadValue( 'NX0_SITUAC', SIT_ALTERADA )
	EndIf
	EndIf
	
	JA202RET( oModel )
	
	//bBeforeCommit := { | oModel, cID, cAlias, lNewRecord | AvaliaPre( oModel, cID, cAlias, lNewRecord, @aDados ) }
	//bAfterCommit  := { | oModel, cID, cAlias, lNewRecord | AvaliaPos( oModel, cID, cAlias, lNewRecord, @aDados ) }
	
	//FWFormCommit( oModel, bBeforeCommit, bAfterCommit, NIL )
	
	FWFormCommit( oModel )
	// Se ainda houver lançamentos marcados, retira
	// Pricipalmente para alteração de período.
	Begin Transaction
	JA202LIB( oModel )
	End Transaction
	*/
	
	If (lRet := oModel:VldData())
		FWFormCommit( oModel )
	EndIf
		
	If lRet .and. len(aLancDiv) > 0 
		Processa({||  lRet := GravLanc() },STR0147, STR0167) // "Aguarde..." ### Atualizando lançamentos... // grava os novos laçamentos de time sheet e despesas divididos
  		aLancDiv	:= {}  // redefine o array que guardas os lançamentos divididos
	EndIf
	
	Begin Transaction
		nINX8 := oModelNX8:GetQtdLine()
		For nI := 1 to nINX8
			oModelNX8:GoLine(nI)
			nINX1 := oModelNX1:GetQtdLine()
			For nY := 1 to nINX1
				oModelNX1:GoLine(nY)
				GravaGenerico(oModelNVY)
				GravaGenerico(oModelNUE)
			Next nY
		Next nI
			
		If lRetira
			JA202LIB( oModel )
		EndIf
	End Transaction
	
	If lRet
		MsgAlert(STR0136,STR0019) //"Registro alterado com sucesso!" ### "Alterar"
	EndIf	
	
	//Verifica se precisa recalcular o valor hora dos TSs
	for nI := 1 to len(aTSheets)  //Contratos da pré
		JA144VALTS(aTSheets[nI][1] )
	Next
	
EndIf

//Reinicia as variaveis estaticas
nValOld_DGT := Nil
aValOld_DGT := Nil

//Verifica se deve cancelar a pre-fatura
//(caso nao existam mais lancamentos vinculados)
If lCancPre
	MsgInfo(STR0156) //"Cancelando a Pré-fatura pois todos os lançamentos foram retirados ou enviados para WO"
	Processa( { || JA202CANPF(cCodPreFt) } , STR0050, STR0051, .F. ) //"Aguarde"###"Cancelando..."
EndIf

lCancPre := .F.

FWRestRows( aSaveLines )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA202CANC
Cancelamento da Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202CANC()

If !MsgYesNo( STR0048 + CRLF + STR0049 ) //"Confirma  o cancelamento ?"###"Atenção! Todas as pré-faturas marcadas serão canceladas."
	Return NIL
Endif

Processa( { || JA202CAUX() } , STR0050, STR0051, .F. ) //"Aguarde"###"Cancelando..."

ApMsgInfo( STR0052 ) //"Cancelamento terminado."

Return NIL

Static Function JA202CAREV()
Local lRet    := .T.
Local aArea   := GetArea()
Local cMarca  := oMarkUp:Mark()
Local cQuery  := ''
Local cTmp    := ''

cQuery := "SELECT COUNT(*) QTD FROM " + RetSqlName( 'NX0' )
cQuery += "   WHERE NX0_OK = '" + cMarca + "' "
cQuery +=	"     AND D_E_L_E_T_ = ' ' "

cTmp := GetNextAlias()
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .T., .F. )

nQdtPF := (cTmp)->QTD
(cTmp)->( dbCloseArea() )

if nQdtPF == 0
	lRet := .F.
	JurMsgErro(STR0144) //"É preciso marcar as pré-faturas para refazer"
EndIf

RestArea( aArea )

Return lRet   

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA202CAUX
Rotina auxiliar Cancelamento da Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202CAUX()
Local aArea       := GetArea()
Local cMarca      := oMarkUp:Mark()
//	Local cPreFat     := NX0->NX0_COD
Local cQuery      := ''
Local cTmp        := ''

cQuery := "SELECT COUNT(*) QTD FROM " + RetSqlName( 'NX0' )
cQuery += "   WHERE NX0_OK = '" + cMarca + "' "
cQuery +=	"     AND D_E_L_E_T_ = ' ' "

cTmp := GetNextAlias()
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .T., .F. )

nQdtPF := (cTmp)->QTD
(cTmp)->( dbCloseArea() )

if nQdtPF == 0
	JurMsgErro(STR0093) //"É preciso marcar as pré-faturas para cancelar"
	Return Nil
EndIf

ProcRegua( nQdtPF )

cQuery := "SELECT NX0_COD, R_E_C_N_O_ NX0RECNO FROM " + RetSqlName( 'NX0' )
cQuery += "   WHERE NX0_OK = '" + cMarca + "' "
cQuery +=	"     AND D_E_L_E_T_ = ' ' "

cTmp := GetNextAlias()
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .T., .F. )

While !(cTmp)->( EOF() )
	
	IncProc()
	
	JA202CANPF( (cTmp)->NX0_COD )
	
	// Cancela a minuta da pre-fatura
	JA202VLMIN( (cTmp)->NX0_COD )
	
	(cTmp)->( dbSkip() )
	
EndDo

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202CANPF
Cancela a Pré-Fatura passada no parâmetro

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202CANPF(cNumPreFt)
local lRet        := .F.
Local oModelOLD   := NIL
Local nLinN2      := 0
Local nLinN3      := 0
Local oModel
//Local oModelNUI
Local oModelNUE
Local oModelNVY
Local oModelNV4
Local oModelNX4
Local oModelNX8
Local oModelNVV
Local oModelNX1
Local oModelNT1
Local aArea := GetArea()
Local aAreaNX0 := NX0->( GetArea() )
Local aAreaNX4 := NX4->( GetArea() )


	if !IsInCallStack( 'JURA202' ) .AND. (FwModelActive(,.T.) <> NIL)//
		oModelOLD := FwModelActive(,.T.)
	EndIf  
	
	                 

		NX0->( dbSetOrder( 1 ) )
		NX0->( dbSeek( xFilial('NX0') + cNumPreFt ) )

		oModel := FWLoadModel( 'JURA202' )
		oModel:SetOperation( MODEL_OPERATION_UPDATE )   
		oModel:SetVldActivate( { |oModel| .T. } )
		oModel:Activate()

		//oModelNUI   := oModel:GetModel( 'NUIDETAIL' )
		oModelNUE   := oModel:GetModel( 'NUEDETAIL' )
		oModelNVY   := oModel:GetModel( 'NVYDETAIL' )
		oModelNV4   := oModel:GetModel( 'NV4DETAIL' )
		oModelNX4   := oModel:GetModel( 'NX4DETAIL' )
		oModelNX8   := oModel:GetModel( 'NX8DETAIL' )
		oModelNVV   := oModel:GetModel( 'NVVDETAIL' )
		oModelNX1   := oModel:GetModel( 'NX1DETAIL' )
		oModelNT1   := oModel:GetModel( 'NT1DETAIL' )
		
		BEGIN TRANSACTION
		
		RecLock( 'NX0', .F. )
		NX0->NX0_OK := '' // Limpa flag de marcacao
		MsUnlock()
		
		If  NX0->NX0_SITUAC $ SIT_EMIMINUTA + SIT_MINEMITIDA
			//
			// Se Situacao "Emitir Minuta" ou "Minuta Emitida" troca para "Minuta Cancelada"
			//
			
			For nLinN2 := 1 To oModelNX8:GetQtdLine()
				
				oModelNX8:GoLine( nLinN2 )
				
				For nLinN3 := 1 To oModelNX1:GetQtdLine()
					
					oModelNX1:GoLine( nLinN3 )
					
					JA202LMP( 'NUE', oModelNUE, 'NUE_CPREFT', .F. )
					JA202LMP( 'NUE', oModelNUE, 'NUE_VALOR1', .F., .T. )
//					JA202LMP( 'NUI', oModelNUI, 'NUI_CPREFT', .F. )
					JA202LMP( 'NV4', oModelNV4, 'NV4_CPREFT', .F. )
					JA202LMP( 'NVY', oModelNVY, 'NVY_CPREFT', .F. )
				Next
				
				JA202LMP( 'NT1', oModelNT1, 'NT1_CPREFT', .F. )
				
			Next
			
			JA202LMP( 'NVV', oModelNVV, 'NVV_CPREFT', .F. ) 
			
			
			RecLock( 'NX0', .F. )
			NX0->NX0_SITUAC := SIT_MINCANCEL
			MsUnlock()
			
			
		ElseIf NX0->NX0_SITUAC $ SIT_ANALISE + SIT_ALTERADA + SIT_EMIFATURA + SIT_MINCANCEL + SIT_SUBSTITUIDA
			
			//
			// Se Situacao "Analise"
			//
			
			//
			// Se tiver historico troca a situacao para 8
			//
			NX4->( dbSetOrder( 2 ) )
			
			If NX0->NX0_SITUAC $ SIT_ANALISE + SIT_EMIFATURA .AND. NX4->( dbSeek( xFilial( 'NX4' ) + cNumPreFt ) )
				
				For nLinN2 := 1 To oModelNX8:GetQtdLine()
					
					oModelNX8:GoLine( nLinN2 )
					
					For nLinN3 := 1 To oModelNX1:GetQtdLine()
						
						oModelNX1:GoLine( nLinN3 )
						
//						JA202LMP( 'NUI', oModelNUI, 'NUI_CPREFT', .F. )
						JA202LMP( 'NUE', oModelNUE, 'NUE_CPREFT', .F. )
						JA202LMP( 'NUE', oModelNUE, 'NUE_VALOR1', .F., .T. )
						JA202LMP( 'NVY', oModelNVY, 'NVY_CPREFT', .F. )
						JA202LMP( 'NV4', oModelNV4, 'NV4_CPREFT', .F. )
					Next
					
					JA202LMP( 'NT1', oModelNT1, 'NT1_CPREFT', .F. )
					
				Next
				
				JA202LMP( 'NVV', oModelNVV, 'NVV_CPREFT', .F. )
				
				RecLock( 'NX0', .F. )
				NX0->NX0_SITUAC := SIT_SUBSTITUIDA
				MsUnlock()
				
			Else
				
				// Marco todos os contratos com retirados para a JA202RET E JA202LIB facam o tratamentO
				For nLinN2 := 1 To oModelNX8:GetQtdLine()
					
					oModelNX8:GoLine( nLinN2 )
					
					If !JMdlNewLine(oModelNX8) .And. !oModelNX8:CanUpdateLine()
						oModelNX8:SetNoUpdateLine(.F.)
					EndIf
					
					oModelNX8:SetValue( 'NX8_TKRET', .T. )
					JurSetValue( oModelNX8, 'NX8_TKRET',, .T. )
					
				Next
				
				JA202RET( oModel )
				JA202LIB( oModel )
				
				JA202LMP( 'NX4', oModelNX4, ''          , .T. )
				JA202LMP( 'NVV', oModelNVV, 'NVV_CPREFT', .F. )
				
				/*
				// Apaga contrato
				NX8->( dbSetOrder( 1 ) )
				NX8->( dbSeek( xFilial( 'NX8' ) + cNumPreFt ) )
				
				While !NX8->( EOF() ) .AND. NX8->NX1_CPREFT == cNumPreFt
				
				RecLock( 'NX8', .F. )
				//dbDelete()
				MsUnlock()
				
				NX1->( dbSkip() )
				End
				*/
				
				// Apaga historico
				NX4->( dbSetOrder( 1 ) )
				NX4->( dbSeek( xFilial( 'NX4' ) + cNumPreFt ) )
				
				While !NX4->( EOF() ) .AND. NX4->NX4_CPREFT == cNumPreFt
					
					RecLock( 'NX4', .F. )
					dbDelete()
					MsUnlock()
					
					NX4->( dbSkip() )
				End
				
				
				RecLock( 'NX0', .F. )
				dbDelete()
				MsUnlock()
				
			EndIf
			
		EndIf
		lRet := .T.
		End Transaction

	RestArea( aAreaNX4 )
	RestArea( aAreaNX0 )
	RestArea( aArea )
	If !Empty(oModelOld)
	  FwModelActive(oModelOld)
	EndIf  
  
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202SIT
Troca situação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202SIT( cNovaSit )
	Local aArea     := GetArea()
	Local cMarca    := oMarkUp:Mark()
	Local cCmd      := ''
	Local nErro     := 0
	Local cLit      := cNovaSit + ' - ' + AllTrim( X3COMBO( 'NX0_SITUAC', cNovaSit ) )
	Local cWhere    := ''
	Local cWhereNot := ''
	Local cTmp      := ''
	Local nQtde     := 0
	Local nSobra    := 0

	// Situacao
	// 4 se a atual for 2 ou 6
	// 5 se a atual for 2
	// 2 se a atual for 4 ou 5  
	// 3, 7, 8 nao alteram    
	
	If !MsgYesNo( STR0080 + cLit + ' ?' + CRLF + STR0081 ) //"Confirma a troca para situação "###"Atenção! Todas as pré-faturas marcadas serão trocadas."
		Return NIL
	Endif
	
	cCmd := "SELECT COUNT( * ) QTDE FROM " + RetSqlName( 'NX0' )
	cCmd += "   WHERE NX0_OK = '" + cMarca + "' "
	cCmd +=	"     AND D_E_L_E_T_ = ' ' "
	
	cTmp := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cCmd ), cTmp, .T., .F. )
	
	nQtde := (cTmp)->QTDE
	(cTmp)->( dbCloseArea() )	
	
	If nQtde > 0
	
		If      cNovaSit == SIT_EMIFATURA
			cWhere    := " AND NX0_SITUAC IN ( '"     + SIT_ANALISE + "', '" + SIT_MINEMITIDA + "' ) "
			cWhereNot := " AND NX0_SITUAC NOT IN ( '" + SIT_ANALISE + "', '" + SIT_MINEMITIDA + "' ) "
		ElseIf  cNovaSit == SIT_EMIMINUTA
			cWhere    := " AND NX0_SITUAC =  '" + SIT_ANALISE + "' "
			cWhereNot := " AND NX0_SITUAC <> '" + SIT_ANALISE + "' "
		ElseIf  cNovaSit == SIT_ANALISE
			cWhere    := " AND NX0_SITUAC IN ( '" + SIT_EMIMINUTA + "', '" + SIT_EMIFATURA + "' ) "
			cWhereNot := " AND NX0_SITUAC NOT IN ( '" + SIT_EMIMINUTA + "', '" + SIT_EMIFATURA + "' ) "
		EndIf
		/*
		cCmd := "SELECT COUNT( * ) SOBRA FROM " + RetSqlName( 'NX0' )
		cCmd += "   WHERE NX0_OK = '" + cMarca + "' "
		cCmd +=	cWhereNot
		cCmd +=	"     AND D_E_L_E_T_ = ' ' "
		
		cTmp := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cCmd ), cTmp, .T., .F. )
		
		nSobra := (cTmp)->SOBRA
		(cTmp)->( dbCloseArea() )
		*/
		cCmd := "UPDATE " + RetSqlName( 'NX0' ) + " SET NX0_SITUAC = '" + cNovaSit + "', NX0_OK = '  ' WHERE NX0_OK = '" + cMarca + "' " + cWhere + " AND D_E_L_E_T_ = ' '"
		
		If ( ( nErro := TcSqlExec( cCmd ) ) == 0 )
			
			cCmd := "SELECT COUNT( * ) SOBRA FROM " + RetSqlName( 'NX0' )
			cCmd += "   WHERE NX0_OK = '" + cMarca + "' "
			cCmd +=	cWhereNot
			cCmd +=	"     AND D_E_L_E_T_ = ' ' "
			
			cTmp := GetNextAlias()
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cCmd ), cTmp, .T., .F. )
			
			nSobra := (cTmp)->SOBRA
			(cTmp)->( dbCloseArea() )
			
			cCmd := "UPDATE " + RetSqlName( 'NX0' ) + " SET NX0_OK = ' ' WHERE NX0_OK = '" + cMarca + "' AND D_E_L_E_T_ = ' '"
			
			If !( ( nErro := TcSqlExec( cCmd ) ) == 0 )
				JurMsgErro( STR0053 + cLit + CRLF + STR0054 + AllTrim( Str( nErro ) ) + "]" ) //"Erro ao atualizar limpar flag de marcação para "###"Erro: ["
			EndIf
			
			If  nSobra > 0
				JurMsgErro( STR0055 ) //"Houve pré-faturas que não sofreram alteração pois a atual situação não permite."
			EndIf
			
		Else
			JurMsgErro( STR0056 + cLit + CRLF + STR0054 + AllTrim( Str( nErro ) ) + "]" ) //"Erro ao atualizar para situação "###"Erro: ["
		EndIf  
		
	Else
  	JurMsgErro( STR0122 ) // "É preciso marcar as pré-faturas para alterar a situação"
	EndIf	
	
	TcRefresh( 'NX0' )
	
	RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202ALL
Marca Todos

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202ALL( lMarcar )
	Local aArea   := GetArea()
	Local cFiltro := oMarkUp:oBrowse:oFWFilter:GetExprADVPL()
	Local bFiltro := { || }
	Local cFilOld := ''
	Local bFilOld := { || }
	Local cMarca  := oMarkUp:Mark()
	
	If !Empty( cFiltro )
		
		cFiltOld := NX0->( dbFilter() )
		bFiltOld := IIf( !Empty( cFiltOld ) , &( ' { || ' + AllTrim( cFiltOld ) + ' } ' ) , '' )
		
		bFiltro  := &( ' { || ' + cFiltro + ' } ' )
		
		NX0->( dbSetFilter( bFiltro, cFiltro ) )
		
	EndIf
	
	NX0->( dbGoTop() )
	
	While !( NX0->( EOF() ) )
		RecLock( 'NX0', .F. )
		NX0->NX0_OK := IIf( lMarcar, cMarca, '  ' )
		MsUnLock()
		NX0->( dbSkip() )
	End
	
	If !Empty( cFiltro )
		
		NX0->( dbClearFilter() )
		
		If !Empty( cFiltOld )
			NX0->( dbSetFilter( bFiltOld, cFiltOld ) )
		EndIf
		
	EndIf
	
	RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202CANAT
Verifca se pode ativar o model

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202CANAT( oModel )
	Local lRet := .T.
	Local nOpc := oModel:GetOperation()
	
	If nOpc  == MODEL_OPERATION_UPDATE .AND.  NX0->NX0_SITUAC <> SIT_ANALISE .AND. NX0->NX0_SITUAC <> SIT_ALTERADA 
		lRet := .F.
		JurMsgErro( STR0057 + SIT_ANALISE  + " - " + AllTrim( X3COMBO( 'NX0_SITUAC', SIT_ANALISE ) ) + '.' ) //"Operação só permitida para pré-Faturas em situação "
	EndIf
	
	If lRet .AND. (NX0->NX0_TS == '1')

	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202LMP
Remvo o vínculo do registro associado com a pré fatura de todo o grid

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202LMP( cAlias, oModel, cCampo, lDeletar, lNumerico )
Local nI         := 1
Local aArea      := GetArea()
Local aAreaAlias := (cAlias)->(GetArea())
Local aDados     := oModel:GetData()
Local nSavLine   := oModel:GetLine()

Default lNumerico := .F.

	For nI := 1 To Len( aDados )
		
		oModel:GoLine( nI )
		
		If aDados[nI][MODEL_GRID_ID] <> 0
			
			(cAlias)->( MsGoto( aDados[nI][MODEL_GRID_ID] ) )
			
			RecLock(cAlias,.F.)
			If lDeletar
				(cAlias)->( dbDelete() )
			Else
			  If lNumerico
					(cAlias)->( FieldPut( FieldPos( cCampo ), 0))
			  Else
					(cAlias)->( FieldPut( FieldPos( cCampo ), ''))
				EndIf
			EndIF
			MsUnLock()
			
		EndIf
		
	Next
	
	oModel:GoLine( nSavLine )

	RestArea( aAreaAlias )
	RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202REV
Revisao da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202REV( cOpera )
Local aArea       := GetArea()
Local aAreaNX0    := NX0->( GetArea() )
Local aAreaNX4    := NX4->( GetArea() )
Local cHora	      := Time()
Local cHst	      := CriaVar( 'NX4_HIST'  )
Local cMarca      := oMarkUp:Mark()
Local cPreFat     := NX0->NX0_COD
Local cQuery      := ''
Local cRev	      := CriaVar( 'NX4_CPART' )
Local cSitCob     := CriaVar( 'NX0_SITCB'  )
Local cTmp        := ''
Local dData	      := Date()
Local nLinN2      := 0
Local nLinN3      := 0
Local oDlg
Local oGet1
Local oGet2
Local oGet3
Local oGet
Local oModel
//Local oModelNUI
Local oModelNX2
Local oModelNUE
Local oModelNVY
Local oModelNV4
Local oModelNX4
Local oModelNX8
Local oModelNVV
Local oModelNX1
Local oModelNT1
	
	cQuery := "SELECT COUNT(*) QTD FROM " + RetSqlName( 'NX0' )
	cQuery += "   WHERE NX0_OK = '" + cMarca + "' "
	cQuery +=	"     AND D_E_L_E_T_ = ' ' "
	
	cTmp := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .T., .F. )
	
	ProcRegua( (cTmp)->QTD )
	
	(cTmp)->( dbCloseArea() )
	
	cQuery := "SELECT R_E_C_N_O_ NX0RECNO FROM " + RetSqlName( 'NX0' )
	cQuery += "   WHERE NX0_OK = '" + cMarca + "' "
	cQuery +=	"     AND D_E_L_E_T_ = ' ' "
	
	cTmp := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cTmp, .T., .F. )
	
	If !(cTmp)->( EOF() )
	
		If cOpera == '1'
			
			DEFINE MSDIALOG oDlg TITLE STR0058 FROM 243,221 TO 423,551 PIXEL //"Informar"
			
			@ 005,005 Say STR0059 Size 030,008 PIXEL OF oDlg //"Data"
			@ 005,040 MsGet oGet1 Var dData Valid IIf( Empty( dData ), JurMsgErro(STR0060 ), .T.) Size 060,009 PIXEL OF oDlg //"Data não pode estar em branco."
			
			@ 020,005 Say STR0061 Size 030,008 PIXEL OF oDlg //"Hora"
			@ 020,040 MsGet oGet2 Var cHora Picture '99:99:99' Valid IIf( Empty( cHora ), JurMsgErro(STR0062 ), .T.) Size 060,009 PIXEL OF oDlg //"Hora não pode estar em branco."
			
			@ 035,005 Say STR0063 Size 030,008  PIXEL OF oDlg //"Revisor"
			@ 035,040 MsGet oGet3 Var cRev Valid  ExistCPO( 'RD0', cRev ) F3 'RD0REV' Size 060,009 PIXEL OF oDlg
			
			@ 050,005 Say STR0028 Size 030,008  PIXEL OF oDlg //"Histórico"
			@ 050,040 Get oGet4 Var cHst MEMO Size 120,020 PIXEL OF oDlg
			
			DEFINE SBUTTON FROM 072,135 TYPE 1 ENABLE OF oDlg Action oDlg:End()
			
			ACTIVATE MSDIALOG oDlg CENTERED
			
		ElseIf cOpera == '2'
			
			DEFINE MSDIALOG oDlg TITLE STR0058 FROM 243,221 TO 403,501 PIXEL //"Informar"
			
			@ 005,005 Say STR0064 Size 030,008 PIXEL OF oDlg //"Sit. Cobrança"
			@ 005,040 MsGet oGet1 Var cSitCob Valid ExistCpo( 'NSC', cSitCob ) F3 'NSC' Size 060,009 PIXEL OF oDlg
			
			DEFINE SBUTTON FROM 050,040 TYPE 1 ENABLE OF oDlg Action oDlg:End()
			
			ACTIVATE MSDIALOG oDlg CENTERED
			
		EndIf
		
		
		While !(cTmp)->( EOF() )
			
			IncProc()
			
			NX0->( dbGoTo( (cTmp)->NX0RECNO ) )
			
			Begin Transaction
			RecLock( 'NX0', .F. )
			NX0->NX0_OK := '  ' // Limpa flag de marcacao
			MsUnlock()
			
			If cOpera == '1'
				RecLock( 'NX4', .T. )
				NX4->NX4_FILIAL  := xFilial( 'NX4' )
				NX4->NX4_COD     := GetSxEnum('NX4','NX4_COD') //Criavar( 'NX4_COD', .T. )
				NX4->NX4_CPREFT  := NX0->NX0_COD
				NX4->NX4_DTINC   := Date()
				NX4->NX4_HRINC   := Time()
				NX4->NX4_HIST    := cHst
				NX4->NX4_USRINC  := cUserName
				NX4->NX4_DTSAID  := dData
				NX4->NX4_HRSAID  := cHora
				
				NX4->NX4_CPART   := cRev
				MsUnlock()
				
				
			ElseIf cOpera == '2'
				NX4->( dbSetOrder( 2 ) )
				NX4->( dbSeek( xFilial( 'NX4' ) + cPreFat ) )
				
				While !NX4->( EOF() ) .AND. NX4->NX4_CPREFT == NX0->NX0_COD
					
					If !Empty( NX4->NX4_DTSAID ) .AND. Empty( NX4->NX4_DTRET )
						RecLock( 'NX4', .F. )
						NX4->NX4_DTRET := Date()
						NX4->NX4_HRRET := Time()
						MsUnlock()
					EndIf
					
					NX4->( dbSkip() )
				End
				RecLock( 'NX0', .F. )
				NX0->NX0_SITCB := cSitCob
				MsUnlock()
				
				
			ElseIf cOpera == '3'
				RecLock( 'NX0', .F. )
				NX0->NX0_TPEMI := '1'
				MsUnlock()
				
			ElseIf cOpera == '4'
				RecLock( 'NX0', .F. )
				NX0->NX0_TPEMI := '2'
				MsUnlock()
				
			EndIf
			
			End Transaction
			
			(cTmp)->( dbSkip() )
			
		End
		JurMsgErro(STR0127) // "Operação concluída!"	
	Else
		JurMsgErro(STR0094) // "É preciso marcar as pré-faturas para Enviar para Revisão"
	EndIF
	
	If __lSX8
		ConfirmSX8()
	EndIf
	
	(cTmp)->( dbCloseArea() )

	RestArea( aAreaNX4 )
	RestArea( aAreaNX0 )	
	RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202TOK
Pos validação

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202TOK( oModel )
Local lRet      := .T.
Local lUpdt     := .F.
Local oModelNX0 := oModel:GetModel( 'NX0MASTER' )
Local oModelNUE := oModel:GetModel( 'NUEDETAIL' )
Local aNXOData  := oModelNX0:GetData()
Local nQtdeNUE  := oModelNUE:GetQtdLine()
Local nI        := 0

If lRet
	lRet := J202ValNXG(oModel:GetModel('NXGDETAIL'), .T.)
EndIF

If lRet .And. (FwFldGet("NX0_SITUAC") <> SIT_ALTERADA .And. FwFldGet("NX0_SITUAC") <> SIT_SUBSTITUIDA)
	For nI := 1 to len(aNXOData)
		lUpdt := lUpdt .OR. aNXOData[nI][3]
	Next
	
	If!lUpdt
		For nI := 1 To nQtdeNUE
			oModelNUE:GoLine( nI )
			lUpdt := lUpdt .OR. oModelNUE:IsUpdated()
		Next
	EndIf
	
	If lUpdt
		RecLock('NX0', .F. )
		NX0->NX0_SITUAC := SIT_ALTERADA
		MsUnlock()
	EndIf
EndIf

//If !(lRet .And. oModel:GetOperation() == 4 .And. oModel:lModify)
//	JurMsgErro(STR0128) // "Não foi possível aplicar as alterações"
//Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202MARCA
Marca todos os filhos quando marca o pai

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202MARCA( oModel )
Local lRet        := .T.
Local nLineNX8
Local nLineNT1
Local nLineNX1
Local nLineNX2
//Local nLineNUI
Local nLineNUE
Local nLineNVY
Local nLineNV4
Local nQtdFixo   := 0
Local nQtdExito  := 0
Local nQtdPart   := 0
Local nQtdTSheet := 0
Local nQtdDesp   := 0
Local nQtdLanTab := 0

Local nTQtFixo   := 0
Local nTQtExito  := 0
Local nTQtTSheet := 0
Local nTQtDesp   := 0
Local nTQtLanTab := 0       
Local nTQtContr  := 0

Local oModelNX8
Local oModelNX1
Local oModelNX2
Local oModelNVY
Local oModelNUE
Local oModelNV4
//Local oModelNUI
Local oModelNT1
Local oModelNVV
Local aSaveLines  := FWSaveRows( oModel )
Local lRemCont
Local lRemCaso

//
//  Verifica se tem que forcar a retirada de algum caso
//
oModelNX8 := oModel:GetModel( 'NX8DETAIL' )
oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
oModelNX2 := oModel:GetModel( 'NX2DETAIL' )
oModelNVY := oModel:GetModel( 'NVYDETAIL' )
oModelNUE := oModel:GetModel( 'NUEDETAIL' )
oModelNV4 := oModel:GetModel( 'NV4DETAIL' )
//oModelNUI := oModel:GetModel( 'NUIDETAIL' )
oModelNT1 := oModel:GetModel( 'NT1DETAIL' )
oModelNVV := oModel:GetModel( 'NVVDETAIL' )

//Fatura Adicional
if oModelNVV:GetValue("NVV_TKRET")
	lRet := .F.
	JurMsgErro(STR0092)//"Para desvincular a fatura adicional é necessário cancelar a pré-fatura"
EndIf

if lRet
	//Contratos
	lRemCont := .F.
	for nLineNX8 := 1 to oModelNX8:GetQtdLine()
		oModelNX8:GoLine(nLineNX8)
		//Se remover o contrato, remove tudo
		If oModelNX8:GetValue("NX8_TKRET")
			lRemCont := .T.
		Else
			lRemCont := .F.
		EndIf
		
		//Parcelas Fixas do contrato (NT1)
		if oModelNX8:GetValue("NX8_FIXO") == '1'
			nQtdFixo := oModelNT1:GetQtdLine()
			for nLineNT1 := 1 to oModelNT1:GetQtdLine()
				oModelNT1:GoLine(nLineNT1)
				if oModelNT1:GetValue("NT1_TKRET") .Or. lRemCont .Or. ( nQtdFixo == 1 .And. JMdlNewLine(oModelNT1) )
					nQtdFixo --
				EndIf
			Next
		EndIf
		lRemCaso := lRemCont
		//Casos do contrato
		for nLineNX1 := 1 to oModelNX1:GetQtdLine()
			oModelNX1:GoLine(nLineNX1)
			if oModelNX1:GetValue("NX1_TKRET")
				lRemCaso := .T.
			else
				lRemCaso := .F.
			EndIf
			//Parcelas de êxitos do caso (NUI)
			/*
			If oModelNX8:GetValue("NX8_CODEXI") == '1' .AND. oModelNX1:GetValue("NX1_CODEXI") == '1'
				nQtdExito := oModelNUI:GetQtdLine()
				for nLineNUI := 1 to oModelNUI:GetQtdLine()
					oModelNUI:GoLine(nLineNT1)
					if oModelNUI:GetValue("NUI_TKRET") .OR. lRemCaso
						nQtdExito --
					EndIf
				Next
			EndIf
			*/
			
			//Participantes do caso
			if oModelNX8:GetValue("NX8_TS") == '1' .AND. oModelNX1:GetValue("NX1_TS") == '1'
				nQtdPart := oModelNX2:GetQtdLine()
				for nLineNX2 := 1 to oModelNX2:GetQtdLine()
					oModelNX2:GoLine(nLineNX2)
					if oModelNX2:GetValue("NX2_TKRET") .OR. lRemCaso .Or. ( nQtdPart == 1 .And. JMdlNewLine(oModelNX2) )
						nQtdPart --
						//Se o participante estiver marcado, retirar todos os TSs dele para este caso
						For nLineNUE := 1 to oModelNUE:GetQtdLine()
							oModelNUE:GoLine(nLineNUE)
							If oModelNX2:GetValue("NX2_CPART") == oModelNUE:GetValue("NUE_CPART1")
								If !oModelNUE:CanUpdateLine()
									oModelNUE:SetNoUpdateLine(.F.)
								EndIf                           
								oModelNUE:SetValue("NUE_TKRET", .T.)
								oModelNUE:SetNoUpdateLine(.T.)
							EndIf
						Next
					Endif
				Next
			EndIf
			
			/******Lançamentos do caso***********/
			
			//Time-Sheets do caso
			if oModelNX8:GetValue("NX8_TS") == '1' .AND. oModelNX1:GetValue("NX1_TS") == '1'
				nQtdTSheet := oModelNUE:GetQtdLine()
				for nLineNUE := 1 to oModelNUE:GetQtdLine()
					oModelNUE:GoLine(nLineNUE)
					if oModelNUE:GetValue("NUE_TKRET") .OR. lRemCaso .Or. ( nQtdTSheet == 1 .And. JMdlNewLine(oModelNUE) )
						nQtdTSheet --
					EndIf
				Next
			EndIf
			//Despesas do caso
			if oModelNX8:GetValue("NX8_DESP") == '1' .AND. oModelNX1:GetValue("NX1_DESP") == '1'
				nQtdDesp := oModelNVY:GetQtdLine()
				for nLineNVY := 1 to oModelNVY:GetQtdLine()
					oModelNVY:GoLine(nLineNVY)
					if oModelNVY:GetValue("NVY_TKRET") .OR. lRemCaso .Or. ( nQtdDesp == 1 .And. JMdlNewLine(oModelNVY) )
						nQtdDesp --
					EndIf
				Next
			EndIf
			//Lanc Tabelados do caso
			if oModelNX8:GetValue("NX8_LANTAB") == '1' .AND. oModelNX1:GetValue("NX1_LANTAB") == '1'
				nQtdLanTab := oModelNV4:GetQtdLine()
				for nLineNV4 := 1 to oModelNV4:GetQtdLine()
					oModelNV4:GoLine(nLineNV4)
					if oModelNV4:GetValue("NV4_TKRET") .OR. lRemCaso .Or. ( nQtdLanTab == 1 .And. JMdlNewLine(oModelNV4) )
						nQtdLanTab --
					EndIf
					//Remove os Time-Sheets Vinculados
					For nLineNUE := 1 to oModelNUE:GetQtdLine()
						oModelNUE:GoLine(nLineNUE)
						If oModelNV4:GetValue("NV4_COD") == oModelNUE:GetValue("NUE_CLTAB")
							oModelNUE:SetValue("NUE_TKRET", oModelNV4:GetValue("NV4_TKRET"))
						EndIf
					Next
				Next
			EndIf
			
			nTQtFixo   += nQtdFixo
			nTQtExito  += nQtdExito
			nTQtTSheet += nQtdTSheet
			nTQtDesp   += nQtdDesp
			nTQtLanTab += nQtdLanTab
			
		Next
		
		If nTQtExito == 0 .AND. nTQtTSheet == 0 .AND. nTQtDesp == 0 .AND. nTQtLanTab == 0 .And. nTQtFixo == 0 
			nTQtContr++
			If !JMdlNewLine(oModelNX8)
				oModelNX8:SetValue("NX8_TKRET",.T.)
			EndIf
		EndIf
		
	Next
	
	if oModelNX8:GetQtdLine() == nTQtContr
	
		lCancPre := .T.

		/*
		lRet := .F.
		JurMsgErro(STR0091) //"Para esta operação, favor cancelar a pre-fatura"
		
	    //Desmarca os contratos para que todos os lançamentos sejam desmarcados
		for nLineNX8 := 1 to oModelNX8:GetQtdLine()
			oModelNX8:GoLine(nLineNX8)             
			JurSetValue( oModelNX8, "NX8_TKRET",, .F. )
		Next
		*/

		JA202RET( oModel )
		
	Else
		//Ajusta as Flags dos casos
		If nTQtExito == 0 .AND. oModelNX1:GetValue("NX1_CODEXI") == '1'
			oModelNX1:LoadValue("NX1_CODEXI",'2')
		EndIf
		If nTQtTSheet == 0 .AND. oModelNX1:GetValue("NX1_TS") == '1'
			oModelNX1:LoadValue("NX1_TS",'2')
		EndIf
		If nTQtDesp == 0 .AND. oModelNX1:GetValue("NX1_DESP") == '1'
			oModelNX1:LoadValue("NX1_DESP",'2')
		EndIf
		If nTQtLanTab == 0 .AND. oModelNX1:GetValue("NX1_LANTAB") == '1'
			oModelNX1:LoadValue("NX1_LANTAB",'2')
		EndIf
		If nTQtFixo == 0 .AND. oModelNX8:GetValue("NX8_FIXO") == '1'
			oModelNX8:LoadValue("NX8_FIXO",'2')
		EndIf
	EndIF
	
	If lRet
		lRet := J202ValNXG(oModel:GetModel('NXGDETAIL'), .T.)
	EndIF
	
EndIf

FWRestRows( aSaveLines )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202REDA2
Redacao da Pre-fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202REDA2( oView, cOpera )
Local aArea     := GetArea()
Local aAreaNX0  := NX0->( GetArea() )
Local cGetFat	  := Criavar('NXA_COD')
Local cMemoReda	:= ''
Local nRadioGrp := 0
Local oGetEscr, oGetFat, oMemoReda, oRadioGrp, oDlg
Private cEscri 	:= Space(5)
	
	DEFINE MSDIALOG oDlg TITLE STR0033 FROM 233,194 TO 603,747 PIXEL //"Redação"
	
	@ 002,002 TO 045,095 LABEL STR0072 PIXEL OF oDlg //" Origem da Redação "
	@ 012,005 Radio oRadioGrp Var nRadioGrp Items STR0073, STR0074, STR0075 3D Size 100,010 PIXEL OF oDlg //"Descrição dos Time Sheets"###"Fatura"###"Caso"
	oRadioGrp:bChange := { || cGetFat := Criavar('NXA_COD'), ;
														IIf( nRadioGrp <> 2, ( oGetEscr:Disable(), oGetFat:Disable() ) , ( oGetEscr:Enable(), oGetFat:Enable() ) ), ;
														oGetEscr:Refresh(), ;
														oGetFat:Refresh() , ;
														oGetFat:Refresh() }
	
	@ 015,097 Say STR0076  Size 030,008 PIXEL OF oDlg //"Escritório"
	@ 025,097 MsGet oGetEscr    Var cEscri F3 "NS7" Size 060,009 PIXEL OF oDlg HasButton
	oGetEscr:Disable()
	
	@ 015,160 Say STR0074      Size 018,008 PIXEL OF oDlg //"Fatura"
	@ 025,160 MsGet oGetFat     Var cGetFat Valid ExistCPO('NXA', cEscri + cGetFat) F3 'NXA1' Size 060,009 PIXEL OF oDlg HasButton
	oGetFat:Disable()
	oGetFat:bWhen := {|| !Empty(cEscri)}
	oGetFat:bF3   := {|| JbF3LookUp("NXA1", oGetFat, @cGetFat)}
	
	@ 007,235 Button STR0077 Size 037,012 PIXEL OF oDlg Action (VldReda2(nRadioGrp, cOpera, cEscri, cGetFat)) //"Ok"
	@ 022,235 Button STR0123 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	oView:Refresh()
	RestArea( aAreaNX0 )
	RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} VldReda2
Valida redacao da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldReda2( nRadioGrp, cOpera, cEscrit, cFatura )
	Local lRet := .T.
	
	If  nRadioGrp == 2 .AND. Empty( cFatura )
		lRet := .F.
		JurMsgErro( STR0078 ) //"Informe a fatura."
	EndIf
	
	If lRet
		SetReda2( nRadioGrp, cOpera, cEscrit, cFatura )  
    JurMsgErro(STR0127) // "Operação concluída!"	
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} SetReda2
Seta redacao da pre-fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetReda2( nRadioGrp, cOpera, cEscrit, cFatura )
Local oModel      := FWModelActive()
Local aArea       := GetArea()
Local aAreaNX1    := NX1->( GetArea() )
Local aSaveLines  := FWSaveRows( oModel )
Local nI, nJ
Local oModelNX1, oModelNUE
	
	//If cOpera == '1' // Redacao da Pre-fatura
	oModelNX1 := oModel:GetModel('NX1DETAIL')				
	Do Case
		Case nRadioGrp == 1 // Time sheet
		 
			oModelNUE := oModel:GetModel('NUEDETAIL')
			For nJ := 1 To oModelNX1:GetQtdLine()
	
				cReda := ''
				oModelNX1:GoLine(nJ)
				For nI := 1 To oModelNUE:GetQtdLine()
					oModelNUE:GoLine(nI)
					cReda += AllTrim(oModelNUE:GetValue('NUE_DESC')) + CRLF
				Next
				JurSetValue(oModelNX1, 'NX1_REDAC',, cReda)

			Next

		Case nRadioGrp == 2 // Fatura

			NXC->(dbSetOrder(1))
			For nI := 1 To oModelNX1:GetQtdLine()
				oModelNX1:GoLine(nI)
				If NXC->(dbSeek(xFilial('NXC')+cEscrit+cFatura+FwFldGet('NX1_CCLIEN')+FwFldGet('NX1_CLOJA')+FwFldGet('NX8_CCONTR')+FwFldGet('NX1_CCASO')))
					JurSetValue(oModelNX1, 'NX1_REDAC',, NXC->NXC_REDAC)
				EndIf

			Next

		Case nRadioGrp == 3 // Caso
			
			For nI := 1 To oModelNX1:GetQtdLine()
				
				oModelNX1:GoLine(nI)
				NVE->( dbSetOrder(2) )
				If NVE->( dbSeek( xFilial('NVE')+ FwFldGet('NX1_CCLIEN') + FwFldGet('NX1_CLOJA') + FwFldGet('NX1_CCASO') ) )
					JurSetValue( oModelNX1, 'NX1_REDAC',, NVE->NVE_REDFAT )
				EndIf
				
			Next
		
	End Case
	
	//EndIf

	FWRestRows( aSaveLines )
	
	RestArea( aAreaNX1 )
	RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202REDA3
Redacao do Caso

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202REDA3( oView, cOpera, nLine )
Local aArea     := GetArea()
Local aAreaNX0  := NX0->( GetArea() )
Local cGetFat	  := CriaVar( 'NX0_COD' )
Local cMemoReda	:= ""
Local nRadioGrp := 0
Local oGetEscr, oGetFat, oMemoReda, oRadioGrp, oDlg
Local oModel    := oView:GetModel() //FWModelActive()
Private cEscri 	:= Space(5)

	oModel:GetModel('NX1DETAIL'):GoLine(nLine)

	Define MsDialog oDlg Title STR0033 FROM 233, 194 To 603, 747 Pixel //"Redação"

	@ 002, 002 To 045, 095 Label STR0072 Pixel Of oDlg //" Origem da Redação "
	@ 012, 005 Radio oRadioGrp Var nRadioGrp Items STR0073, STR0074, STR0075 3D Size 100, 010 Pixel Of oDlg //"Descrição dos Time Sheets"###"Fatura"###"Caso"
	oRadioGrp:bChange := { || cGetFat := CriaVar( 'NX0_COD' ) , 																																						 ;
														IIf( nRadioGrp <> 2, ( oGetEscr:Disable() , oGetFat:Disable() ) , ( oGetEscr:Enable() , oGetFat:Enable() ) ) , ;
														cMemoReda := SetReda3( nRadioGrp, cOpera, cEscri, cGetFat ) , 																							   ;
														oGetEscr:Refresh() , 																																													 ;
														oGetFat:Refresh() , 																																													 ;
														oMemoReda:Refresh() , 																																												 ;
														oGetFat:Refresh() }

	@ 015, 097 Say STR0076 Size 030, 008 Pixel Of oDlg //"Escritório"
	@ 025, 097 MsGet oGetEscr   Var cEscri F3 "NS7" Size 060, 009 Pixel Of oDlg HasButton
	oGetEscr:Disable()
	
	@ 015, 160 Say STR0074     Size 018, 008 Pixel Of oDlg //"Fatura"
	@ 025, 160 MsGet oGetFat    Var cGetFat Valid ExistCPO('NXA', cEscri + cGetFat) F3 'NXA1' Size 060, 009 Pixel Of oDlg HasButton
//	oGetFat:bChange := {|| IIf( nRadioGrp == 2, cEscri := SetReda3( nRadioGrp, cOpera, cEscri, cGetFat ) , ) , oGetEscr:Refresh()}				
	oGetFat:bWhen   := {|| !Empty(cEscri)}
	oGetFat:bF3     := {|| JbF3LookUp("NXA1", oGetFat, @cGetFat)}
	oGetFat:Disable()
	
	@ 047, 004 Say STR0033    Size 032, 008 Pixel Of oDlg //"Redação"
	@ 057, 002 Get oMemoReda    Var  cMemoReda Memo Size 271, 125 Pixel Of oDlg
	
	//@ 002, 235 Button "Ok"       Size 037, 012 Pixel Of oDlg  Action ( oModel:SetValue( 'NX1DETAIL', 'NX1_CLOJA' cMemoReda ) , oDlg:End )
	@ 007, 235 Button STR0077  Size 037, 012 Pixel Of oDlg  Action ( JurSetValue( oModel, 'NX1DETAIL', 'NX1_REDAC', cMemoReda ) , oDlg:End() ) //"Ok"
	@ 025, 235 Button STR0024  Size 037, 012 Pixel Of oDlg  Action oDlg:End() //"Cancelar"
	
	Activate MsDialog oDlg Centered
	
	oView:Refresh()
	RestArea( aAreaNX0 )
	RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} SetReda3
Seta redacao do caso

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetReda3( nRadioGrp, cOpera, cEscrit, cFatura )
Local aArea       := GetArea()
Local aAreaNX1    := NX1->(GetArea())
Local aAreaNXC    := NXC->(GetArea())
Local cReda       := ''
Local cRet        := ''
Local oModel      := FWModelActive()
Local oModelNX1, oModelNUE
Local nSavLineNUE := oModel:GetModel('NUEDETAIL'):GetLine()
Local nI
	
	Do case
		Case nRadioGrp == 1 // Time sheet
			
			oModelNUE := oModel:GetModel('NUEDETAIL')
			cReda     := ''

			For nI := 1 To oModelNUE:GetQtdLine()
				
				oModelNUE:GoLine(nI)				
				cReda += AllTrim(oModelNUE:GetValue('NUE_DESC')) + CRLF
				
			Next
			cRet := cReda
			
		Case nRadioGrp == 2 // Fatura
		
			oModelNX1 := oModel:GetModel('NX1DETAIL')

			NXC->(dbSetOrder(1))
			For nI := 1 To oModelNX1:GetQtdLine()
				oModelNX1:GoLine(nI)
				If NXC->(dbSeek(xFilial('NXC')+cEscrit+cFatura+FwFldGet('NX1_CCLIEN')+FwFldGet('NX1_CLOJA')+FwFldGet('NX8_CCONTR')+FwFldGet('NX1_CCASO')))
					cRet += NXC->NXC_REDAC + CRLF
				EndIf

			Next
			
		Case nRadioGrp == 3 // Caso
			
			oModelNX1 := oModel:GetModel('NX1DETAIL')
	
			NVE->(dbSetOrder(2))
			If NVE->( dbSeek(xFilial('NVE') + oModelNX1:GetValue('NX1_CCLIEN') + oModelNX1:GetValue('NX1_CLOJA') + oModelNX1:GetValue('NX1_CCASO')) )
				cRet := NVE->NVE_REDFAT
			EndIf
		
	End Case
	
	oModel:GetModel( 'NUEDETAIL' ):GoLine( nSavLineNUE )
	
	RestArea(aAreaNX1)
	RestArea(aAreaNXC)
	RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetValue
Faz setvalue de um campo com exibicao de mensagem em caso de erro

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurSetValue( oModel, cRef1, cRef2, xConteudo )
Local lRet  := .T.   
Local lMuda := .F.
//Local cMsg  := ''
//Local oView

Default oModel := FWModelActive()
Default cRef1 := ''
Default cRef2 := ''

If lRet .AND. ValType( oModel ) <> 'O'
	lRet := .F.
EndIf

If lRet .AND. Empty( cRef1 )
	lRet := .F.
EndIf   

If lRet
	If oModel:ClassName()== 'FWFORMGRID' .And. !oModel:CanUpdateLine()
		oModel:SetNoUpdateLine(.F.)  
		lMuda := .T.
	EndIf
EndIf                           				

If Empty( cRef2 )
	lRet := oModel:SetValue( cRef1, xConteudo )
Else
	lRet := oModel:SetValue( cRef1, cRef2, xConteudo )
EndIf

If lMuda
	oModel:SetNoUpdateLine(.T.)
EndIf

If !lRet
	/*
	cMsg := "Não foi possível atribuir valor ao campo." + CRLF + CRLF
	
	If Empty( cRef2 )
	cMsg += "Campo.....: [" + cRef1 + "]" + CRLF
	cMsg += "Descrição: [" + AllTrim( RetTitle( cRef1 ) )+ "]" + CRLF
	Else
	
	cMsg += "Model.......: [" + cRef1 + "]" + CRLF
	cMsg += "Campo.....: [" + cRef2  + "]" + CRLF
	cMsg += "Descrição: [" + AllTrim( RetTitle( cRef2 ) )+ "]" + CRLF
	EndIf
	
	cMsg += "Conteúdo.: [" + cValToChar( xConteudo ) + "]" + CRLF
	cMsg += "Tipo..........: [" + ValType( xConteudo )    + "]" + CRLF
	
	JurMsgErro( cMsg )
	*/
	
	JurShowErro( oModel:GetModel():GetErrormessage() )
	
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202REDA1
Copia da redacao

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202REDA1()
Local oModel      := FWModelActive()
Local aArea       := GetArea()
Local aSaveLines  := FWSaveRows( oModel )
Local nI, nJ
//Local nSavLineNX1 := oModel:GetModel( 'NX1DETAIL' ):GetLine()
//Local nSavLineNX8 := oModel:GetModel( 'NX8DETAIL' ):GetLine()
Local oModelNX8, oModelNX1

If !MsgYesNo( STR0082 ) //"Confirma o copia da redação para os casos originais ?"
	Return NIL
Endif

oModelNX8 := oModel:GetModel( 'NX8DETAIL' )

For nI := 1 To oModelNX8:GetQtdLine()
	
	oModelNX8:GoLine( nI )
	
	oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
	
	For nJ := 1 To oModelNX1:GetQtdLine()
		
		oModelNX1:GoLine( nJ )
		
		NVE->( dbSetOrder(2) )
		
		If NVE->( dbSeek( xFilial('NX1')+FwFldGet('NX1_CCLIEN')+FwFldGet('NX1_CLOJA')+FwFldGet('NX1_CCASO') ) )
			
			RecLock('NVE', .F.)
			NVE->NVE_REDFAT := oModelNX1:GetValue('NX1_REDAC')
			MsUnlock()

			ApMsgInfo(STR0141) // 'Cópia efetuada!'

		EndIf
		
	Next
Next

//oModel:GetModel( 'NX8DETAIL' ):GoLine( nSavLineNX8 )
//oModel:GetModel( 'NX1DETAIL' ):GoLine( nSavLineNX1 )

FWRestRows( aSaveLines )
RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202RET
Retira as amarracoes das tabelas com as pre-faturas

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202RET( oModel )
Local aArea       := GetArea()
Local aSaveLines  := FWSaveRows( oModel )
Local lRetNX1     := .F.
Local lRetNX8     := .F.
Local nI, nJ
Local oModelNX8, oModelNX1, oModelNT1

//Local nSavLineNX8 := oModel:GetModel( 'NX8DETAIL' ):GetLine()
//Local nSavLineNX1 := oModel:GetModel( 'NX1DETAIL' ):GetLine()

oModelNX8   := oModel:GetModel( 'NX8DETAIL' )

For nI := 1 To oModelNX8:GetQtdLine()
	
	oModelNX8:GoLine( nI )
	
	lRetNX8 := oModelNX8:GetValue( 'NX8_TKRET' )
	
	oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
	oModelNT1 := oModel:GetModel( 'NT1DETAIL' )
	
	If lRetNX8
		JA202RETAX( oModelNX1, 'NX1_TKRET' )
		JA202RETAX( oModelNT1, 'NT1_TKRET' )
	EndIf
	
	For nJ := 1 To oModelNX1:GetQtdLine()
		
		oModelNX1:GoLine( nJ )
		
		lRetNX1 := oModelNX1:GetValue( 'NX1_TKRET' )
		
		If lRetNX1
		   //	JA202RETAX( oModel:GetModel( 'NUIDETAIL' ), 'NUI_TKRET' )
			JA202RETAX( oModel:GetModel( 'NV4DETAIL' ), 'NV4_TKRET' )
			JA202RETAX( oModel:GetModel( 'NUEDETAIL' ), 'NUE_TKRET' )
			JA202RETAX( oModel:GetModel( 'NVYDETAIL' ), 'NVY_TKRET' )
			JA202RETAX( oModel:GetModel( 'NX2DETAIL' ), 'NX2_TKRET' )
		EndIf
		
	Next
	
Next

//oModel:GetModel( 'NX8DETAIL' ):GoLine( nSavLineNX8 )
//oModel:GetModel( 'NX1DETAIL' ):GoLine( nSavLineNX1 )
FWRestRows( aSaveLines )

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202RETAX
Marca todas as linhas do grid para serem retiradas

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202RETAX( oModel, cCampo )
Local aDados    := {}
Local nI
Local nSavLine  := oModel:GetLine()

If oModel:GetQtdLine() == 1
	
	oModel:GoLine( 1 )
	
	aDados := oModel:GetData()
	
	If !oModel:IsUpdated()  .AND. aDados[1][MODEL_GRID_ID] == 0
		Return NIL
	EndIf
	
EndIf

For nI := 1 To oModel:GetQtdLine()
	oModel:GoLine( nI )
	//oModel:SetValue( cCampo, .T. )
	If oModel:CanUpdateLine()
		JurSetValue( oModel, cCampo,, .T. )
	EndIf
Next

oModel:GoLine( nSavLine )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202LIB
Desvincula os registros associados da pré-fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202LIB( oModel )
Local aArea       := GetArea()
Local aAreaNX8 := NX8->( GetArea() )
Local aAreaNX1 := NX1->( GetArea() )
Local aAreaNX2 := NX2->( GetArea() )
Local aAreaNVY := NVY->( GetArea() )
Local aAreaNUE := NUE->( GetArea() )
Local aAreaNV4 := NV4->( GetArea() )
//Local aAreaNUI := NUI->( GetArea() )
Local aAreaNT1 := NT1->( GetArea() )
Local aAreaNVV := NVV->( GetArea() )

Local aDados      := {}
Local aSaveLines  := FWSaveRows( oModel )
Local nContr
Local nCaso
//Local nExito
Local nPart
Local nTSheet
Local nDesp
Local nLantab
Local nFatAd
Local nFixo
Local oModelNX8
Local oModelNX1
Local oModelNT1
Local oModelNX2
Local oModelNUE
Local oModelNVY
Local oModelNV4
//Local oModelNUI
Local oModelNVV
Local lRetNX8
Local lRetNX1
Local lRetNX2
//Local lRetNUI
Local lRetNUE
Local lRetNVY
Local lRetNV4
Local lRetNVV
Local lRetNT1 
Local cPreFatura := ''
//	Local lRetNT1
//Local nSavLineNX8 := oModel:GetModel( 'NX8DETAIL' ):GetLine()
//Local nSavLineNX1 := oModel:GetModel( 'NX1DETAIL' ):GetLine()

oModelNX8   := oModel:GetModel( 'NX8DETAIL' )
aDados      := oModelNX8:GetData()

oModelNX8 := oModel:GetModel( 'NX8DETAIL' )
oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
oModelNX2 := oModel:GetModel( 'NX2DETAIL' )
oModelNVY := oModel:GetModel( 'NVYDETAIL' )
oModelNUE := oModel:GetModel( 'NUEDETAIL' )
oModelNV4 := oModel:GetModel( 'NV4DETAIL' )
//oModelNUI := oModel:GetModel( 'NUIDETAIL' )
oModelNT1 := oModel:GetModel( 'NT1DETAIL' )
oModelNVV := oModel:GetModel( 'NVVDETAIL' )     

//Desvincula as parcelas de fatura adicional
For nFatAd := 1 To oModelNVV:GetQtdLine()
	oModelNVV:GoLine( nFatAd )
	lRetNVV := oModelNVV:GetValue( 'NVV_TKRET' )
	
	if lRetNVV
		NVV->( dbseek( xFilial('NVV')+oModelNVV:GetValue( 'NVV_COD' ) ) )
		RecLock('NVV',.F.)
		NVV->NVV_CPREFT := ""
		MsUnLock()
	EndIf
	
Next

//Contratos
For nContr := 1 To oModelNX8:GetQtdLine()
	
	oModelNX8:GoLine( nContr )
	
	lRetNX8 := oModelNX8:GetValue( 'NX8_TKRET' )
	
	//Desvincula as parcelas de FIXO
	For nFixo := 1 To oModelNT1:GetQtdLine()
		oModelNT1:GoLine( nFixo )
		lRetNT1 := oModelNT1:GetValue( 'NT1_TKRET' )
		
		if lRetNT1
			if NT1->( dbseek( xFilial('NT1')+oModelNT1:GetValue( 'NT1_SEQUEN' ) ) )
				RecLock('NT1',.F.)
				cPreFatura:= NT1->NT1_CPREFT
				NT1->NT1_CPREFT := ""
				MsUnLock()
													
			    if NWE->( dbseek( xFilial('NWE')+oModelNT1:GetValue( 'NT1_SEQUEN' ) ) )
					RecLock('NWE',.F.)
//					NWE->NWE_PRECNF := ""
					dbDelete()
					MsUnLock()
				EndIf								
			EndIf
		EndIf
		
	Next
	
	//Casos
	For nCaso := 1 To oModelNX1:GetQtdLine()
		
		oModelNX1:GoLine( nCaso )
		
//		lRetNX1 := oModelNX1:GetValue( 'NX1_TKRET' )
		//Retira tudo do caso
//		If lRetNX1
//			JA202LMP( 'NUI', oModelNUI, 'NUI_CPREFT', .F. )
//			JA202LMP( 'NV4', oModelNV4, 'NV4_CPREFT', .F. )
//			JA202LMP( 'NUE', oModelNUE, 'NUE_CPREFT', .F. )
//			JA202LMP( 'NUE', oModelNUE, 'NUE_VALOR1', .F., .T. )
//			JA202LMP( 'NVY', oModelNVY, 'NVY_CPREFT', .F. )
//			JA202LMP( 'NX2', oModelNX2, 'NX2_CPREFT', .T. )
//		Else
			
			//Retira as parc de Êxito
		
			/*
			For nExito := 1 to oModelNUI:GetQtdLine()
				oModelNUI:GoLine( nExito )
				lRetNUI := oModelNUI:GetValue( 'NUI_TKRET' )
				if lRetNUI
					NUI->( dbseek( xFilial('NUI')+oModelNUI:GetValue( 'NUI_COD' ) ) )
					RecLock('NUI',.F.)
					cPreFatura := NUI->NUI_CPREFT
					NUI->NUI_CPREFT := ""
					MsUnLock()
					
					If NWC->( dbseek( xFilial('NWC')+oModelNUI:GetValue( 'NUI_COD' ) ) )
						RecLock('NWC',.F.)
						//NWC->NWC_PRECNF := ""
						dbDelete()
						MsUnLock()			
					EndIf
				EndIf
			Next
			*/

			//Retira os Time-Sheets
			For nTSheet := 1 to oModelNUE:GetQtdLine()
				oModelNUE:GoLine( nTSheet )
				lRetNUE := oModelNUE:GetValue( 'NUE_TKRET' )
				If lRetNUE
					dbSelectArea('NUE')
					NUE->( dbSetOrder( 1 ) )
					NUE->( dbseek( xFilial('NUE')+oModelNUE:GetValue( 'NUE_COD' ) ) )
					RecLock('NUE',.F.)
  			    	cPreFatura := NUE->NUE_CPREFT
					NUE->NUE_CPREFT := ""
					If !(NUE->NUE_CGRPCL = FWFLDGET('NUE_CGRPCL'))
						NUE->NUE_CGRPCL := FWFLDGET('NUE_CGRPCL')
					EndIf
					If !(NUE->NUE_CCLIEN = FWFLDGET('NUE_CCLIEN'))
						NUE->NUE_CCLIEN := FWFLDGET('NUE_CCLIEN')
					EndIf
					If !(NUE->NUE_CLOJA = FWFLDGET('NUE_CLOJA'))
						NUE->NUE_CLOJA := FWFLDGET('NUE_CLOJA')
					EndIf
					If !(NUE->NUE_CCASO = FWFLDGET('NUE_CCASO'))
						NUE->NUE_CCASO := FWFLDGET('NUE_CCASO')
					EndIf
					NUE->NUE_TKRET := .F.
					MsUnLock() 
					
					dbSelectArea('NW0')
					NW0->( dbSetOrder( 1 ) )
					If NW0->( dbseek( xFilial('NW0')+oModelNUE:GetValue( 'NUE_COD' ) + '1' + cPreFatura) )
						RecLock('NW0',.F.)
//						NW0->NW0_PRECNF := ""
						dbDelete()
						MsUnLock()										
					EndIf	
					
				EndIf
			Next

			//Retira as Despesas
			For nDesp := 1 to oModelNVY:GetQtdLine()
				oModelNVY:GoLine( nDesp )
				lRetNVY := oModelNVY:GetValue( 'NVY_TKRET' )
				if lRetNVY
					NVY->( dbseek( xFilial('NVY')+oModelNVY:GetValue( 'NVY_COD' ) ) )
					RecLock('NVY',.F.)  
					cPreFatura := NVY->NVY_CPREFT
					NVY->NVY_CPREFT := ""
					If !(NVY->NVY_CGRUPO = FWFLDGET('NVY_CGRUPO'))
						NVY->NVY_CGRUPO := FWFLDGET('NVY_CGRUPO')
					EndIf
					If !(NVY->NVY_CCLIEN = FWFLDGET('NVY_CCLIEN'))
						NVY->NVY_CCLIEN := FWFLDGET('NVY_CCLIEN')
					EndIf
					If !(NVY->NVY_CLOJA = FWFLDGET('NVY_CLOJA'))
						NVY->NVY_CLOJA := FWFLDGET('NVY_CLOJA')
					EndIf
					If !(NVY->NVY_CCASO = FWFLDGET('NVY_CCASO'))
						NVY->NVY_CCASO := FWFLDGET('NVY_CCASO')
					EndIf
					NVY->NVY_TKRET := .F.
					MsUnLock() 
					
					NVZ->( dbSetOrder( 1 ) )
					If NVZ->( dbseek( xFilial('NVZ')+oModelNVY:GetValue( 'NVY_COD' ) + '1' + cPreFatura) )
						RecLock('NVZ',.F.)
//						NVZ->NVZ_PRECNF := ""
						dbDelete()
						MsUnLock()													
					EndIf
				EndIf
			Next

			//Retira os Tabelados - os TSs vinculados já devem ter sido marcados pela
			For nLantab := 1 to oModelNV4:GetQtdLine()
				oModelNV4:GoLine( nLantab )
				lRetNV4 := oModelNV4:GetValue( 'NV4_TKRET' )
				if lRetNV4
					NV4->( dbseek( xFilial('NV4')+oModelNV4:GetValue( 'NV4_COD' ) ) )
					RecLock('NV4',.F.)  
					cPreFatura := NV4->NV4_CPREFT
					NV4->NV4_CPREFT := ""
					If !(NV4->NV4_CGRUPO = FWFLDGET('NV4_CGRUPO'))
						NV4->NV4_CGRUPO := FWFLDGET('NV4_CGRUPO')
					EndIf
					If !(NV4->NV4_CCLIEN = FWFLDGET('NV4_CCLIEN'))
						NV4->NV4_CCLIEN := FWFLDGET('NV4_CCLIEN')
					EndIf
					If !(NV4->NV4_CLOJA = FWFLDGET('NV4_CLOJA'))
						NV4->NV4_CLOJA := FWFLDGET('NV4_CLOJA')
					EndIf
					If !(NV4->NV4_CCASO = FWFLDGET('NV4_CCASO'))
						NV4->NV4_CCASO := FWFLDGET('NV4_CCASO')
					EndIf
					NV4->NV4_TKRET := .F.
					MsUnLock()     
					
					NW4->( dbSetOrder( 4 ) )
					If NW4->( dbseek( xFilial('NW4')+oModelNV4:GetValue( 'NV4_COD' ) + '1' ) )
						RecLock('NW4',.F.)
						//NW4->NW4_PRECNF := ""
						dbDelete()
						MsUnLock()
					EndIf	
					
				EndIf
			Next

			//Apaga os participantes - Os TSs deles já foram marcadas na validação
			For nPart := 1 to oModelNX2:GetQtdLine()
				oModelNX2:GoLine( nPart )
				lRetNX2 := oModelNX2:GetValue( 'NX2_TKRET' )
				if lRetNX2
					NX2->( dbseek( xFilial('NX2')+oModelNX2:GetValue('NX2_CPREFT');
					+oModelNX2:GetValue('NX2_CPART') ;
					+oModelNX2:GetValue('NX2_CCLIEN');
					+oModelNX2:GetValue('NX2_CLOJA') ;
					+oModelNX2:GetValue('NX2_CCONTR');
					+oModelNX2:GetValue('NX2_CCASO') ;
					+oModelNX2:GetValue('NX2_CODSEQ') ) )
					RecLock('NX2',.F.)
					NX2->( dbDelete() )
					MsUnLock()
				EndIf
			Next
			
//		EndIf
		
	Next
	
	//Apaga o contrato - os vínculos já foram marcados
	If lRetNX8
		If NX8->( dbSeek( xFilial('NX8')+oModelNX8:GetValue( 'NX8_CPREFT' )+oModelNX8:GetValue( 'NX8_CCONTR' ) ) )
			RecLock( 'NX8',.F.)
			NX8->( dbDelete() )
			MsUnLock()
		EndIf
	ElseIf lRetNX1            
		If NX1->( dbSeek( xFilial('NX1')+oModelNX1:GetValue( 'NX1_CPREFT' ) ) )                 
			While !NX1->( EOF() ) .And. xFilial( 'NX1' ) + oModelNX1:GetValue( 'NX1_CPREFT' ) == NX1->NX1_FILIAL + NX1->NX1_CPREFT 
				If NX1->NX1_CCONTR == oModelNX1:GetValue( 'NX1_CCONTR' ) .And. NX1->NX1_TKRET == .T.
					RecLock( 'NX1',.F.)
					NX1->( dbDelete() )
					MsUnLock()				
				Endif
			NX1->( dbSkip() )
			End			
		EndIf       
	EndIf
	
Next

//oModel:GetModel( 'NX8DETAIL' ):GoLine( nSavLineNX8 )
//oModel:GetModel( 'NX1DETAIL' ):GoLine( nSavLineNX1 )
FWRestRows( aSaveLines )

RestArea( aArea )
RestArea( aAreaNX8 )
RestArea( aAreaNX1 )
RestArea( aAreaNX2 )
RestArea( aAreaNVY )
RestArea( aAreaNUE )
RestArea( aAreaNV4 )
//RestArea( aAreaNUI )
RestArea( aAreaNT1 )
RestArea( aAreaNVV )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202LOAD
Carga dos campos

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202LOAD( oGrid, cCampoTik, lLoad )
Local aStruct := oGrid:oFormModelStruct:GetFields()
Local nPos    := 0
Local aRet    := FormLoadGrid( oGrid, lLoad )

oGrid:SetNoUpdateLine(.F.)

If ( nPos := aScan( aStruct, { |aX| aX[MODEL_FIELD_IDFIELD] == cCampoTik } ) ) > 0
	aEVal( aRet, { |x| x[2][nPos] := .F. } )
EndIf

//Ativa ou desativa a edicao da linha se houver dados na grid
oGrid:SetNoUpdateLine(Empty(aRet))

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202VAL
Processa as alterações dos valores dos Time-Sheets

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202Val(cCampo)
Local lRet       := .T.
Local aArea      := GetArea()
Local oModel     := FwModelActive()
Local oModelNUE  
Local oModelNX2  
Local nValorTS   := 0
Local nValorHTS  := 0	
Local nValor1TS  := 0
Local cJURTS2    := SuperGetMV( 'MV_JURTS2' ,, 1   )  //Tipo de Apontamento
Local cJURTS3    := SuperGetMV( 'MV_JURTS3' ,, .F. )  //Pode fracionar
Local nJURTS1    := SuperGetMV( 'MV_JURTS1' ,, 10  )  //Minutos da UT
Local aRetJUR200 := {}

Local nTempR     := 0
Local nUtRSPart  := 0
Local nUtRCpart  := 0
Local nTempRTot  := 0
Local nValorMPre := 0
Local nValorMTab := 0
Local nValorHTot := 0
Local nUTRevTS   := 0
Local nUtTsNova  := 0
Local nUTNRNova  := 0
Local nSaldo     := 0 //Saldo para distribuir as uts quando não for fracionado

Local Ni         := 0
Local nTipoOrig  := 0
Local cTempoNX2  := ''
Local aSaveLines := FWSaveRows( oModel )
Local nPos       := 0
Local nTipoApon  := 0
Local nSomaTS    := 0
Local nSomaTS1   := 0

Local aValTS     := {}
Local nNVT       := 0 //Novo valor Total
Local nVAD       := 0 //Valor sendo adicionado/subtraido
Local nVSP       := 0 //Valor sem participacao direta do cliente
Local nVCP       := 0 //Valos com participacao direta do cliente
Local nVOS       := 0 //Valor do caso (com participacao)
Local nVOI       := 0 //Valor do caso (sem participacao)
Local nADC       := 0 //Valor adicional calculado por caso
Local nNVC       := 0 //Novo valor por caso
Local nRES       := 0 //Residuo de arredondamento

If !IsInCallStack( 'JURA202' )
	Return lRet
EndIf

oModelNUE  := oModel:GetModel("NUEDETAIL")
oModelNX2  := oModel:GetModel("NX2DETAIL")

If substr(cCampo,1,3) == 'NUE'

	nValorTS   := oModel:GetValue( "NUEDETAIL", "NUE_VALOR" )
	nValorHTS  := oModel:GetValue( "NUEDETAIL", "NUE_VALORH" )
	nValorConv := nValorHTS

	//As conversões dos tempos já foram feitas na JURA144V1()
	If cCampo == 'NUE_VALOR1'	
		if nValorTS == 0 .OR. nValorHTS == 0 .OR. nJURTS1 == 0
			nUTTSNova   :=  0
		Else
			nUTTSNova   := oModel:GetValue( "NUEDETAIL", "NUE_UTR" ) *  (oModel:GetValue( "NUEDETAIL", "NUE_VALOR1" ) / (oModel:GetValue( "NUEDETAIL", "NUE_COTAC1" ) /  oModel:GetValue( "NUEDETAIL", "NUE_COTAC2" )))/oModel:GetValue( "NUEDETAIL", "NUE_VALOR" ) 
		EndIF

		If !cJURTS3   //se não pode fracionar
			nUTTSNova := round( nUTTSNova , 0 )
		EndIf

		if cJURTS2 == 1     //Ut
			lRet := JurSetValue(oModel, "NUEDETAIL", "NUE_UTR"   , nUTTSNova ) //Sem necessidade de conversao (convertendo de Tipo 1 para 1)
		ElseIf cJURTS2 == 2 //h,frac
			lRet := JurSetValue(oModel, "NUEDETAIL", "NUE_TEMPOR", VAL( JURA144C1( 1, 2, str(nUTTSNova) ) )) //Já deve converter os tempos na JURA144V1()
		ElseIf cJURTS2 == 3 //hh:mm
			lRet := JurSetValue(oModel, "NUEDETAIL", "NUE_HORAR" , JURA144C1( 1, 3, str(nUTTSNova) )) //Já deve converter os tempos na JURA144V1()
		EndIf

		If !lRet
			Return lRet
		EndIf

	ElseIf cCampo == "NUE_CPART2"
		/*
		If ApMsgYesNo( STR0150 ) //"Atenção, o valor hora do novo participante só será calculado após a confirmação das alterações, continuar?"
			aadd(aTSheets, { oModelNUE:GetValue("NUE_COD") } )
		Else
			lRet := .F.
			JurMsgErro(STR0151) //"O participante não foi alterado"
		EndIf
		*/
		aRetJUR200 := JURA200( AllTrim( oModelNUE:GetValue("NUE_COD") ), AllTrim( oModelNUE:GetValue("NUE_CPART2") ) )

		If Empty(aRetJUR200)
			lRet := .F.
			JurMsgErro(STR0157) //"Erro ao recuperar o Valor Hora do participante."
		Else
			nTempR := oModel:GetValue( "NUEDETAIL", "NUE_TEMPOR" )
			lRet   := JurSetValue(oModel, "NUEDETAIL", "NUE_CMOEDA", aRetJUR200[1] )
			lRet   := JurSetValue(oModel, "NUEDETAIL", "NUE_VALORH", aRetJUR200[2] )
			lRet   := JurSetValue(oModel, "NUEDETAIL", "NUE_VALOR" , aRetJUR200[2] * nTempR )
		EndIf

	EndIF

	nValorTS  := round( oModel:GetValue( "NUEDETAIL", "NUE_VALORH" ) * oModel:GetValue( "NUEDETAIL", "NUE_TEMPOR" ), 2) //Calcula o valor do TS
	nValor1TS := round( nValorTS * oModel:GetValue( "NUEDETAIL", "NUE_COTAC1" ) * oModel:GetValue( "NUEDETAIL", "NUE_COTAC2" ),2)//Converte o valor para a moeda da pré  //JA202NEWVAL( nValorTS )
//	oModel:LoadValue( "NUEDETAIL", "NUE_VALOR" , nValorTS )
//	oModel:LoadValue( "NUEDETAIL", "NUE_VALOR1", nValor1TS )
	JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR" , nValorTS )
	JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR1" , nValor1TS )

ElseIf substr(cCampo,1,3) == 'NX2'

	nValorHTot := oModelNX2:GetValue( "NX2_VALORH" )
	If cCampo == "NX2_VALOR1"
	
		nUtRSPart  := oModelNX2:GetValue( "NX2_UTR" )    //Total de Uts - sem participacao
		nUtRCpart  := oModelNX2:GetValue( "NX2_UTCLI" )  //Total de Uts - com participacao
		nTempRCPar := oModelNX2:GetValue( "NX2_HFCLI" )  //Tempo - com participacao
		nValorMPre := oModelNX2:GetValue( "NX2_VALOR1" ) //Valor do Ts na moeda da pré
		nValorMTab := oModelNX2:GetValue( "NX2_VLHTBH" ) //Valor do Ts na moeda da tabela de hon
		
		nUtRCpart2 := nTempRCPar * (60 / nJURTS1)
	
		nUTNRNova := (nValorMPre/nValorHTot) *  (60 / nJURTS1)
		nUTNRNova := (nUTNRNova - nUtRCpart2)
		
		If !cJURTS3   //se não pode fracionar, arredonda para +
			nUTNRNova := round( nUTNRNova , 0 )
		EndIf

		nTempRTot := (nUTNRNova + nUtRCpart2 )/ 60 * nJURTS1

		Do Case
			Case cJURTS2 == 1
				lRet := JurSetValue(oModelNX2, 'NX2_UTR'   ,, nUTNRNova ) //Sem necessidade de conversao (convertendo de Tipo 1 para 1)
			Case cJURTS2 == 2
				lRet := JurSetValue(oModelNX2, 'NX2_TEMPOR',, VAL(JURA144C1(1, 2, Str(nUTNRNova))))
			Case cJURTS2 == 3
				lRet := JurSetValue(oModelNX2, 'NX2_HORAR' ,, PADL(JURA144C1(1, 3, nUTNRNova), tamSX3('NX2_HORAR')[1], '0'))
		EndCase

		If FwFldGet('NX2_HORAR') == "****" .Or. (!lRet .And. oModel:AERRORMESSAGE[5] == "FWNOWIDTH" )
			JurMsgErro(STR0134) //"A quantidade de horas para o TS excede o tamanho do campo, não será possivel 
			Return .F.          // alterar o valor do TS. Favor cancelar o procedimento.
		EndIF

		If !lRet
			Return lRet
		EndIf
		JurLoadValue(oModelNX2, "NX2_VLHTBH", , Round(nTempRTot * nValorHTot, 2))
	ElseIf cCampo == "NX2_VALORH"
		nTempRSPar := oModelNX2:GetValue( "NX2_TEMPOR" )  //Tempo Rev total - sem particip
		nTempRCPar := oModelNX2:GetValue( "NX2_HFCLI" ) //Tempo Rev. com participação de cliente
		nValorHTot := oModelNX2:GetValue( "NX2_VALORH" )  //Valor hora  na moeda da tab de honorários		

		JurLoadValue(oModelNX2, "NX2_VLHTBH", , (nTempRSPar + nTempRCPar) * nValorHTot )
		JurLoadValue(oModelNX2, "NX2_VALOR1", , JA202NEWVAL( oModelNX2:GetValue( "NX2_VLHTBH" )) )

	ElseIf cCampo == 'NX2_UTR' .OR. cCampo == 'NX2_TEMPOR' .OR. cCampo == 'NX2_HORAR'
		Do Case
			Case cCampo == 'NX2_UTR'
				nTipoOrig := 1
			Case cCampo == 'NX2_TEMPOR'
				nTipoOrig := 2
				cTempoNX2	:= str(oModelNX2:GetValue('NX2_TEMPOR'))
			Case cCampo == 'NX2_HORAR'
				nTipoOrig := 3
				cTempoNX2 := oModelNX2:GetValue('NX2_HORAR')
		End Case
		//Converter Uts / hora / Tempo, rec valor1 - cCampo = 'NX2_UTR'
		IIF( lRet, lRet := JurLoadValue(oModelNX2, 'NX2_UTR'   , , VAL( JURA144C1(nTipoOrig , 1, cTempoNX2 ) ) ), )//a função JURA144C1 já arredonda qdo precisa
		IIF( lRet, lRet := JurLoadValue(oModelNX2, 'NX2_TEMPOR', , VAL( JURA144C1(nTipoOrig , 2, cTempoNX2 ) ) ), )
		IIF( lRet, lRet := JurLoadValue(oModelNX2, 'NX2_HORAR' , , PADL(JURA144C1(nTipoOrig , 3, cTempoNX2 ), tamSX3('NX2_HORAR')[1], '0') ), )

		If FwFldGet('NX2_HORAR') == "****" .Or. (!lRet .And. oModel:AERRORMESSAGE[5] == "FWNOWIDTH" )
			JurMsgErro(STR0134) //"A quantidade de horas para o TS excede o tamanho do campo, não será possivel 
			Return .F.          // alterar o valor do TS. Favor cancelar o procedimento.
		EndIF

		JurLoadValue(oModelNX2, "NX2_VLHTBH", , (oModelNX2:GetValue('NX2_HFCLI') + oModelNX2:GetValue('NX2_TEMPOR')) * oModelNX2:GetValue("NX2_VALORH" ) )
		JurLoadValue(oModelNX2, "NX2_VALOR1", , JA202NEWVAL(oModelNX2:GetValue("NX2_VLHTBH") ) )

		nUTNRNova := oModelNX2:GetValue('NX2_UTR')
	EndIf 

	/*
	aPart: {[01] "NX1_CCLIEN", [02] "NX1_CLOJA" , [03] "NX1_CCASO",;
			[04] "NX2_CPART" , [05] "NX2_VALORH", [06] "NX2_VALOR1",;
			[07] "NX2_UTR"   , [08] "NX2_TEMPOR", [09] "NX2_HORAR",;
			[10] "NX2_CODSEQ", [11] oModelNX2:nLine [12] Part Alterado?} )
	*/			
	nPos := aScan( aPart, { |x| x[ 1] == oModelNX2:GetValue( "NX2_CCLIEN" ) .AND. ;
								x[ 2] == oModelNX2:GetValue( "NX2_CLOJA"  ) .AND. ;
								x[ 3] == oModelNX2:GetValue( "NX2_CCASO"  ) .AND. ;
								x[ 4] == oModelNX2:GetValue( "NX2_CPART"  ) .AND. ;
								x[10] == oModelNX2:GetValue( "NX2_CODSEQ" ) .AND. ;
								x[11] == oModelNX2:nLine  } )

	aValTS   := {}

	nNVT     := 0 //Novo valor Total
	nVAD     := 0 //Valor sendo adicionado/subtraido
	nVSP     := 0 //Valor sem participacao direta do cliente
	nVCP     := 0 //Valos com participacao direta do cliente
	nVOS     := 0 //Valor do caso (com participacao)
	nVOI     := 0 //Valor do caso (sem participacao)
	nADC     := 0 //Valor adicional calculado por caso
	nNVC     := 0 //Novo valor por caso
	nRES     := 0 //Residuo de arredondamento

	nNVT := oModelNX2:GetValue('NX2_UTR')// - oModelNX2:GetValue( "NX2_UTCLI" )
	//
	For nI := 1 to oModelNUE:GetQtdLine()
		oModelNUE:GoLine(nI)
		If  oModelNUE:GetValue('NUE_CPART2') == oModelNX2:GetValue( "NX2_CPART" ) ;
			.And. oModelNUE:GetValue('NUE_CCASO') == oModelNX2:GetValue( "NX2_CCASO" ) ;
			.And. oModelNUE:GetValue('NUE_VALORH') ==  aPart[nPos][5] ;
			.And. JA202TEMPO( .F., oModelNUE:GetValue( 'NUE_CATIVI' ) )

			nVSP += oModelNUE:GetValue( 'NUE_UTR' )
			AAdd(aValTS,{nI, 0, oModelNUE:GetValue( 'NUE_UTR' ), .T.})

		EndIf
	Next nI

	nVAD := nNVT - (nVSP + nVCP)

	nRES := nNVT

	For nI := 1 To Len(aValTS)
		nVOS := aValTS[nI][2]
		nVOI := aValTS[nI][3]

		nADC := nVAD * (nVOI / nVSP)
		nNVC := nADC + nVOI + nVOS

		If cJURTS3 .OR. cJURTS2 == 2
			nRES := nRES - nNVC
		Else
			nRES := Round(nRES - nNVC,0)
		EndIf

		AAdd(aValTS[nI],nNVC)

	Next nI

	For nI := 1 To Len(aValTS)
		oModelNUE:GoLine(aValTS[nI][1])

		//Ajusta o residuo
		If aValTS[nI][4]
			nNVC := aValTS[nI][5] + nRES
			nRES := 0

			If !cJURTS3
				nNVC := Round(nNVC,0)
			EndIf

		Else
			nNVC := aValTS[nI][5]
		EndIf

		Do Case
			Case cJURTS2 == 1
				IIF(lRet, lRet := JurSetValue(oModelNUE, 'NUE_UTR'   ,, nNVC ), Nil)  //Sem necessidade de conversao (convertendo de Tipo 1 para 1)
			Case cJURTS2 == 2
				IIF(lRet, lRet := JurSetValue(oModelNUE, 'NUE_TEMPOR',, VAL(JURA144C1(1, 2, Str(nNVC)))), Nil)
			Case cJURTS2 == 3
				IIF(lRet, lRet := JurSetValue(oModelNUE, 'NUE_HORAR' ,, JURA144C1(1, 3, nNVC)), Nil)
		End Case

		If FwFldGet('NUE_HORAR') == "****"
			JurMsgErro(STR0134) //"A quantidade de horas para o TS excede o tamanho do campo, não será possivel 
			Return .F.          // alterar o valor do TS. Favor cancelar o procedimento.
		EndIF

		If !lRet
			FWRestRows(aSaveLines)
			RestArea(aArea)
			Return lRet
		EndIF

		lRet     := JurSetValue(oModelNUE, 'NUE_VALORH',, nValorHTot)

	Next nI

	//Tratamento das diferencas de arredondamento
	For nI := 1 To oModelNUE:GetQtdLine()
		oModelNUE:GoLine(nI)
                            
		If  oModelNUE:GetValue('NUE_CPART2') == oModelNX2:GetValue( "NX2_CPART" ) ;
			.And. oModelNUE:GetValue('NUE_CCASO') == oModelNX2:GetValue( "NX2_CCASO" ) ;
			.And. oModelNUE:GetValue('NUE_VALORH') ==  aPart[nPos][5]


			nSomaTS  := nSomaTS + FwFldGet("NUE_VALOR")
			nSomaTS1 := nSomaTS1 + FwFldGet("NUE_VALOR1")

		EndIf
	Next nI

	nSomaTS  := Round(nSomaTS,2)
	nSomaTS1 := Round(nSomaTS1,2)

	nNX2Valor:= Round(oModelNX2:GetValue( "NX2_VALOR1" ),2)
	nNX2VTabH:= Round(oModelNX2:GetValue( "NX2_VLHTBH" ),2)

	nDifTS   := nNX2Valor - nSomaTS
	nDifTS1  := nNX2VTabH - nSomaTS1

	If lRet .And. (nDifTS <> 0 .Or. nDifTS1 <> 0)
		For nI := 1 To oModelNUE:GetQtdLine()
			oModelNUE:GoLine(nI)
			If  oModelNUE:GetValue('NUE_CPART2') == oModelNX2:GetValue( "NX2_CPART" ) ;
				.And. oModelNUE:GetValue('NUE_CCASO') == oModelNX2:GetValue( "NX2_CCASO" ) ;
				.And. oModelNUE:GetValue('NUE_VALORH') ==  aPart[nPos][5] ;
				.And. JA202TEMPO( .F., oModelNUE:GetValue( 'NUE_CATIVI' ) )

				JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR", FwFldGet("NUE_VALOR") + nDifTS )
				JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR1", FwFldGet("NUE_VALOR1") + nDifTS1 )
				Exit
			EndIf
		Next nI
	EndIf
	//============================================

	aPart[nPos][05] := oModelNX2:GetValue( "NX2_VALORH" )
	aPart[nPos][06] := oModelNX2:GetValue( "NX2_VALOR1" )
	aPart[nPos][07] := oModelNX2:GetValue( "NX2_UTR"    )
	aPart[nPos][08] := oModelNX2:GetValue( "NX2_TEMPOR" )
	aPart[nPos][09] := oModelNX2:GetValue( "NX2_HORAR"  )

EndIf

FWRestRows( aSaveLines )
RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA202VAL2
Processa as alterações de valor de time-sheet ou despesas no caso

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202VAL2(cCampo)
Local lRet       := .T.
Local ni         := 0
Local oModel     := FwModelActive()
Local oModelNX1  := oModel:GetModel("NX1DETAIL")
Local oModelNX2  := oModel:GetModel("NX2DETAIL")
Local oModelNUE  := oModel:GetModel("NUEDETAIL")    
Local oModelNX8  := oModel:GetModel("NX8DETAIL")
Local nValh      := 0
Local nUtR       := 0
Local nOldVal    := 0
Local nPos       := 0
Local aSaveLines := FWSaveRows( oModel )
Local nVlRev     := 0
Local nVlPart    := 0      
Local nTipoTS    := SuperGetMV( 'MV_JURTS2' ,, 1   )  //Indiqua o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Hora Minuto (HH:MM)								
Local nNX8, nNX1, nNUE  

Local aValProf   := {}
Local aTmpRet    := {}
Local nNVT       := 0 //Novo valor Total
Local nVAD       := 0 //Valor sendo adicionado/subtraido
Local nVSP       := 0 //Valor sem participacao direta do cliente
Local nVCP       := 0 //Valos com participacao direta do cliente
Local nVOS       := 0 //Valor do caso (com participacao)
Local nVOI       := 0 //Valor do caso (sem participacao)
Local nADC       := 0 //Valor adicional calculado por caso
Local nNVC       := 0 //Novo valor por caso
Local nRES       := 0 //Residuo de arredondamento

Local nLineNX2   := oModelNX2:GetLine()

If cCampo = "NX1_VTS"
	
	If oModel:GetValue("NX0MASTER" , "NX0_ALTPER") == "1" // Tempo - O sistema reduz ou aumenta o tempo revisado dos TSs conforme o fator
		
		/*
		aCasos: {[01] "NX1_CCLIEN", [02] "NX1_CLOJA" , [03] "NX1_CCASO",;
		[04] "NX1_VDESP" , [05] "NX1_VTAB"  , [06] "NX1_VTS" )
		*/
		nPos := aScan( aCasos, { |x| x[ 1] == oModelNX1:GetValue( "NX1_CCLIEN" ) .AND. ;
		x[ 2] == oModelNX1:GetValue( "NX1_CLOJA"  ) .AND. ;
		x[ 3] == oModelNX1:GetValue( "NX1_CCASO"  ) } )
		
		nNewVal   := oModelNX1:GetValue( "NX1_VTS" )
		nOldVal   := aCasos[ nPos ] [ 06 ]
		
		nVlRev	  := 0
		nVlPart   := 0
		nVlPartEx := 0
		For nI := 1 to oModelNX2:GetQtdLine()
			oModelNX2:GoLine(nI)
			
			nVlRevTmp:= oModelNX2:GetValue( "NX2_TEMPOR" ) * oModelNX2:GetValue( "NX2_VALORH" )
			nVlParTmp:= oModelNX2:GetValue( "NX2_HFCLI"  ) * oModelNX2:GetValue( "NX2_VALORH" )
			
			nVlRev	 += nVlRevTmp
			nVlPart  += nVlParTmp
			nVlPartEx+= IIf(nVlRevTmp == 0, nVlParTmp, 0)
		Next
		
		oModelNX2:GoLine(nLineNX2)
		
		If FwFldGet("NX1_VTS") > 0 .And. (FwFldGet("NX1_VTS") < nVlPart) .and. !(oModelNX0:GetValue("NX0_ALTPER") $ "2,3")
			lRet := .F.
			JurMsgErro(STR0143) //"Valor deve ser maior que a soma dos TS com participação de cliente."
		EndIf
		
		If lRet
			
			aValProf := {}
			nNVT     := 0 //Novo valor Total
			nVAD     := 0 //Valor sendo adicionado/subtraido
			nVSP     := 0 //Valor sem participacao direta do cliente
			nVCP     := 0 //Valos com participacao direta do cliente
			nVOS     := 0 //Valor do caso (com participacao)
			nVOI     := 0 //Valor do caso (sem participacao)
			nADC     := 0 //Valor adicional calculado por caso
			nNVC     := 0 //Novo valor por caso
			nRES     := 0 //Residuo de arredondamento
			
			nNVT := nNewVal
			nVAD := nNewVal - (nVlRev + nVlPart)
			
			nVSP := nVlRev
			nVCP := nVlPart
			
			nRES := nNVT - nVlPartEx
			
			For nI := 1 to oModelNX2:GetQtdLine()
				
				oModelNX2:GoLine(nI)
				If oModelNX2:GetValue( "NX2_UTLANC" ) > 0 //Se o caso tem lan‡amentos
					
					nVOI := oModelNX2:GetValue( "NX2_TEMPOR" ) * oModelNX2:GetValue( "NX2_VALORH" )
					nVOS := oModelNX2:GetValue( "NX2_HFCLI"  ) * oModelNX2:GetValue( "NX2_VALORH" )
					
					AAdd(aValProf,{nI, nVOS, nVOI, (nVOI > 0)})
				EndIf
				
			Next nI
			oModelNX2:GoLine(nLineNX2)
			
			For nI := 1 To Len(aValProf)
				oModelNX2:GoLine(aValProf[nI][1])
				nVOS := aValProf[nI][2]
				nVOI := aValProf[nI][3]
				
				nADC := nVAD * (nVOI / nVSP)
				nNVC := nADC + nVOI + nVOS
				nNVC := Round(nNVC,2)
				
				nRES := nRES - nNVC
				
				AAdd(aValProf[nI],nNVC)
				
			Next nI
			oModelNX2:GoLine(nLineNX2)
			
			ProcRegua(Len(aValProf))
			For nI := 1 To Len(aValProf)
				
				IncProc()
				oModelNX2:GoLine(aValProf[nI][1])
				
				//Tratamento das diferencas de arredondamento
				//no primeiro item que contenha valores sem participacao
				If aValProf[nI][4]
					nNVC := aValProf[nI][5] + nRES
					nRES := 0
				Else
					nNVC := aValProf[nI][2]
				EndIf
								
				lRet := JurSetValue(oModelNX2, "NX2_VALOR1",, nNVC) //Deve ajustar o período pela JA202VAL2()
				If !lRet
					Exit                        	
				EndIf
				
			Next nI
			oModelNX2:GoLine(nLineNX2)
			
		EndIf
		
		If lRet .And. FwFldGet("NX0_VTS") == 0
			
		    ProcRegua(oModelNX8:GetQtdLine())
			for nNX8 := 1 to oModelNX8:GetQtdLine()
				
				IncProc()
				oModelNX8:GoLine(nNX8)
				
				ProcRegua(oModelNX1:GetQtdLine())
				For nNX1 := 1 to oModelNX1:GetQtdLine()
					
					IncProc()
					oModelNX1:GoLine(nNX1)
					
					For nNUE := 1 to oModelNUE:GetQtdLine()
						oModelNUE:GoLine(nNUE)
						
						If lRet .And. JA202TEMPO( .F., oModelNUE:GetValue( 'NUE_CATIVI' ) )
							If nTipoTS = 1
								
								lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_UTR", 0 )
								
							ElseIf nTipoTS = 2
								
								lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_TEMPOR", 0 )
								
							ElseIf nTipoTS = 3
								
								lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_HORAR", '00:00' )
								
							EndIf
							
							If lRet
								lRet  := JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR" , 0 )
								
								If lRet
									lRet  := JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR1" , 0 )
								EndIf
								
							EndIf
							
							If !lRet
								Exit
							EndIf
							
						EndIf
						
					Next
					oModelNUE:GoLine(nLineNUE)
					If !lRet
						Exit
					EndIf
				Next
				oModelNX1:GoLine(nLineNX1)
				If !lRet
					Exit
				EndIf
			Next
			oModelNX8:GoLine(nLineNX8)
		EndIf
		
	ElseIf (oModel:GetValue("NX0MASTER" , "NX0_ALTPER") $ "2,3")  // "2" Ultimo - Soma o valor dos TSs até o novo valor, dividindo apenas o último e removendo os demais TSs, caso necessário
	//	lRet := JA202ALTP("NUE")                       			 // "3" Todos - O sistema reduz o tempo revisado dos TSs conforme o fator e cria novos ts com o valor restante
		Processa({||  lRet := JA202ALTP("NUE")  },STR0147, STR0167) // "Aguarde..." ### Atualizando lançamentos...
	EndIf
	
ElseIf cCampo = "NX1_VDESP"
  // lRet := JA202ALTP("NVY")
	Processa({||  lRet := JA202ALTP("NVY")  },STR0147, STR0167) // "Aguarde..." ### Atualizando lançamentos...
EndIF

FWRestRows( aSaveLines )

//	oModelNVY:GetModel():Refresh()
Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA202VAL3
Processa as alterações de valor de time-sheet ou despesas na pré-fatura

@author David G. Fernandes
@since 10/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202VAL3(cCampo)
Local lRet       := .T.
Local aValContr  := {}
Local aValCaso   := {}
Local aTmpRet    := {}
Local aArea      := GetArea()
Local oModel     := FwModelActive()
Local oModelNX0  := oModel:GetModel("NX0MASTER")
Local oModelNX1  := oModel:GetModel("NX1DETAIL")
Local oModelNX8  := oModel:GetModel("NX8DETAIL")
Local oModelNUE  := oModel:GetModel("NUEDETAIL")
Local nNewVCaso  := 0
Local nNewVal    := 0
Local nOldVal    := 0
Local nI         := 0
Local nValorTot  := 0
Local cValorPre
Local cTemLanc
Local cValorCtr
Local cValorCas
Local nTipoTS    := SuperGetMV( 'MV_JURTS2' ,, 1   )  //Indiqua o tipo do apontamente da hora (1 = UT, 2 = Hora Fracionada, 3 = Hora Minuto (HH:MM)								
Local nNX8
Local nNX1
Local nNUE
Local nLineNX8   := oModelNX8:GetLine()
Local aSaveLines := FWSaveRows( oModel )
Local nRecnoNX8  := oModelNX8:aDataModel[nLineNX8][4]

Local nNVT       := 0 //Novo valor Total
Local nVAD       := 0 //Valor sendo adicionado/subtraido
Local nVSP       := 0 //Valor sem participacao direta do cliente
Local nVCP       := 0 //Valos com participacao direta do cliente
Local nVOS       := 0 //Valor do caso (com participacao)
Local nVOI       := 0 //Valor do caso (sem participacao)
Local nADC       := 0 //Valor adicional calculado por caso
Local nNVC       := 0 //Novo valor por caso
Local nRES       := 0 //Residuo de arredondamento

Default cCampo := ""

cCampo := AllTrim(cCampo)

If cCampo == "NX0_VLFATD"
	cValorPre := "NX0_VLFATD" //Valor de Despesas na pré
	cTemLanc  := "NX1_DESP"   //Caso tem Despesa?
	cValorCas := "NX1_VDESP"  //Valor de Despesas no caso

ElseIf cCampo == "NX0_VTS"
	cValorPre := "NX0_VTS"  //Valor de Time-Sheets na pré
	cTemLanc  := "NX8_TS"   //Contrato tem Time-Sheet?
	cValorCtr := "NX8_VTS"	//Valor de Time-Sheets no contrato
	
ElseIf cCampo == "NX8_VTS"
	cValorPre := "NX0_VTS"  //Valor de Time-Sheets na pré
	cTemLanc  := "NX1_TS"   //Caso tem Time-Sheet?
	cValorCas := "NX1_VTS"	//Valor de Time-Sheets no caso
	
	IF Empty(oModelNX0:GetValue(cValorPre)) .And. JA202UMTS(oModel) >= 1
		lRet := .F.
		JurMsgErro(STR0142)	// "Esta pré possiu apenas um TS, favor cancelar ou fazer WO do mesmo."
	EndIf
	
	If lRet .And. !J202VlPart(oModel) .and. !(oModelNX0:GetValue("NX0_ALTPER") $ "2,3")
		lRet := .F.
		JurMsgErro(STR0143) //"Valor deve ser maior que a soma dos TS com participação de cliente."
	EndIf
	
EndIf

If lRet
	
	If cCampo $ "NX0_VLFATD,NX0_VTS"
		nNewVal := oModelNX0:GetValue(cValorPre)

		If nValOld_DGT == NIL
			nValOld_DGT := NX0->&(cValorPre)
		EndIf
		nOldVal := nValOld_DGT
		nValOld_DGT := nNewVal
	
		If oModelNX0:GetValue("NX0_ALTPER") $ "2,3" 
        	If nOldVal < nNewVal
        		lRet := .F.
        		JurMsgErro(STR0097)	//"O Tipo de Ajuste não permite acrescimos ao valor da pré-fatura!"
      	    EndIf
      	EndIf

		If cCampo == "NX0_VLFATD" .And. nNewVal > nOldVal .and. lRet
			lRet := .F.
		ElseIf nNewVal > 0

			aValContr:= {}
			nValorTot:= 0
			nNVT     := 0 //Novo valor Total
			nVAD     := 0 //Valor sendo adicionado/subtraido
			nVSP     := 0 //Valor sem participacao direta do cliente
			nVCP     := 0 //Valos com participacao direta do cliente
			nVOS     := 0 //Valor do caso (com participacao)
			nVOI     := 0 //Valor do caso (sem participacao)
			nADC     := 0 //Valor adicional calculado por caso
			nNVC     := 0 //Novo valor por caso
			nRES     := 0 //Residuo de arredondamento

			nNVT := nNewVal
			nVAD := nNewVal - nOldVal

			For nI := 1 to oModelNX8:GetQtdLine()
				oModelNX8:GoLine(nI)
				
				If oModelNX8:GetValue( cTemLanc ) == '1' //Se o contrato tem lançamentos
					aTmpRet := J202VlRat(oModel,cCampo)

					nVSP += aTmpRet[3]
					nVCP += aTmpRet[2]

					AAdd(aValContr,{nI, aTmpRet[2], aTmpRet[3], aTmpRet[1]})
				EndIf
			Next nI

			nRES := nNVT

			For nI := 1 To Len(aValContr)
				oModelNX8:GoLine(aValContr[nI][1])
				nVOS := aValContr[nI][2]
				nVOI := aValContr[nI][3]

				nADC := nVAD * (nVOI / nVSP)
				nNVC := nADC + nVOI + nVOS
				nNVC := Round(nNVC,2)

				nRES := nRES - nNVC

				AAdd(aValContr[nI],nNVC)

			Next nI
            
            ProcRegua(Len(aValContr)) 

			For nI := 1 To Len(aValContr)
				
				IncProc()
				
				oModelNX8:GoLine(aValContr[nI][1])
                
				//Tratamento das diferencas de arredondamento
				//no primeiro item que contenha valores sem participacao
				If (aValContr[nI][4]) .Or. (oModelNX0:GetValue("NX0_ALTPER") $ "2,3") 
					nNVC := aValContr[nI][5] + nRES
					nRES := 0
				Else
					nNVC := aValContr[nI][2]
				EndIf

				lRet := JurSetValue(oModelNX8, cValorCtr,, nNVC) //Deve ajustar o período das despesas pela JA202VAL2()
				IF !lRet
					Exit
				EndIf

				//Ajusta o valor dos lançamentos se houve arredondamento de UTS
				nValorTot := nValorTot + oModelNX8:GetValue( cValorCtr )
				//oModelNX0:LoadValue( cValorPre, nValorTot )
				JurLoadValue(oModelNX0, cValorPre, , nValorTot )

			Next nI
		
		ElseIf nNewVal == 0	 //Zera os times	
			
			ProcRegua(oModelNX8:GetQtdLine())
			for nNX8 := 1 to oModelNX8:GetQtdLine()
			    
			 	IncProc()
				oModelNX8:GoLine(nNX8)
            				
				ProcRegua(oModelNX1:GetQtdLine())
				For nNX1 := 1 to oModelNX1:GetQtdLine()
					
					IncProc()
					oModelNX1:GoLine(nNX1)
					If oModelNX1:GetValue("NX1_TS") == '1'				
						For nNUE := 1 to oModelNUE:GetQtdLine()
							oModelNUE:GoLine(nNUE)					
							If lRet .And. JA202TEMPO( .F., oModelNUE:GetValue( 'NUE_CATIVI' ) )
								If !oModelNUE:CanUpdateLine()
									oModelNUE:SetNoUpdateLine(.F.)
								EndIf                           

								If nTipoTS = 1						
									lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_UTR", 0 )						
								ElseIf nTipoTS = 2
									lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_TEMPOR", 0 )					
								ElseIf nTipoTS = 3							
									lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_HORAR", '00:00' )							
								EndIf

								If lRet
									lRet  := JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR" , 0 )							
									If lRet
										lRet  := JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR1" , 0 )
									EndIf							
								EndIf

								If lRet
									oModelNUE:SetNoUpdateLine(.T.)	
								Else								
									Exit
								EndIf
							EndIf
						Next				
					EndIf	
					If !lRet
						Exit
					EndIf
				Next
				If !lRet
					Exit
				EndIf
			Next
			oModelNX8:GoLine(nLineNX8)

		EndIf

		if cCampo == "NX0_VLFATD" .And. !lRet
			JurMsgErro(STR0097)	// Não é possível efetuar a alteração, pois o valor novo é maior do que o antigo
		EndIf
	
	ElseIf cCampo == "NX8_VTS"

		//Garante a existencia do array aValOld_DGT (valores dos contratos)
		If aValOld_DGT == NIL
			aValOld_DGT := {}
			
			For nI := 1 to oModelNX8:GetQtdLine()
				oModelNX8:GoLine(nI)
				
				//Posiciona na base fisica
				NX8->(DbGoTo(oModelNX8:aDataModel[nI][4]))
				
				//Adiciona no Array dos ultimos valores digitados (contratos)
				aAdd(aValOld_DGT, NX8->&(cCampo))
				
			Next nI
			
			//Garante o posicionamento no modelo de dados de contratos
			oModelNX8:GoLine(nLineNX8)

		EndIf
		
		//Atualiza o array de valores dos contratos
		nNewVal := oModelNX8:GetValue(cCampo)
		nOldVal := aValOld_DGT[nLineNX8]
		aValOld_DGT[nLineNX8] := nNewVal

		//Garante o posicionamento no contrato corrente		
		NX8->(DbGoTo(nRecnoNX8))
	
		If oModelNX0:GetValue("NX0_ALTPER") $ "2,3" 
        	If nOldVal < nNewVal
        		lRet := .F.
        		JurMsgErro(STR0097)	// Não é possível efetuar a alteração, pois o valor novo é maior do que o antigo
      	    EndIf
      	EndIf
		
		
		If nNewVal > 0 .and. lRet

			aValCaso := {}
			nValorTot:= 0
			nNVT     := 0 //Novo valor Total
			nVAD     := 0 //Valor sendo adicionado/subtraido
			nVSP     := 0 //Valor sem participacao direta do cliente
			nVCP     := 0 //Valos com participacao direta do cliente
			nVOS     := 0 //Valor do caso (com participacao)
			nVOI     := 0 //Valor do caso (sem participacao)
			nADC     := 0 //Valor adicional calculado por caso
			nNVC     := 0 //Novo valor por caso
			nRES     := 0 //Residuo de arredondamento

			nNVT := nNewVal
			nVAD := nNewVal - nOldVal


			For nI := 1 to oModelNX1:GetQtdLine()
				
				oModelNX1:GoLine(nI)
				If oModelNX1:GetValue( cTemLanc ) == '1' //Se o contrato tem lançamentos
					aTmpRet := J202VlRat(oModel,cCampo)

					nVSP += aTmpRet[3]
					nVCP += aTmpRet[2]

					AAdd(aValCaso,{nI, aTmpRet[2], aTmpRet[3], aTmpRet[1]})
				EndIf
			Next nI

			nRES := nNVT

			For nI := 1 To Len(aValCaso)
				oModelNX1:GoLine(aValCaso[nI][1])
				nVOS := aValCaso[nI][2]
				nVOI := aValCaso[nI][3]

				nADC := nVAD * (nVOI / nVSP)
				nNVC := nADC + nVOI + nVOS
				nNVC := Round(nNVC,2)

				nRES := nRES - nNVC

				AAdd(aValCaso[nI],nNVC)

			Next nI
           
			ProcRegua(Len(aValCaso)) 
			For nI := 1 To Len(aValCaso)
				
				IncProc()
				oModelNX1:GoLine(aValCaso[nI][1])

				//Tratamento das diferencas de arredondamento
				//no primeiro item que contenha valores sem participacao
				If aValCaso[nI][4] .Or. (oModelNX0:GetValue("NX0_ALTPER") $ "2,3") 
					nNVC := aValCaso[nI][5] + nRES
					nRES := 0
				Else
					nNVC := aValCaso[nI][2]
				EndIf

				lRet := JurSetValue(oModelNX1, cValorCas,, nNVC) //Deve ajustar o período das despesas pela JA202VAL2()
				IF !lRet
					Exit
				EndIf

				//Ajusta o valor dos lançamentos se houve arredondamento de UTS
				nValorTot := nValorTot + oModelNX1:GetValue( cValorCas )
				//oModelNX0:LoadValue( cValorPre, nValorTot )
				JurLoadValue(oModelNX8, cCampo, , nValorTot )

			Next nI
		
		ElseIf nNewVal == 0	 //Zera os times	
			For nNX1 := 1 to oModelNX1:GetQtdLine()
				oModelNX1:GoLine(nNX1)
				If oModelNX1:GetValue("NX1_TS") == '1'
					For nNUE := 1 to oModelNUE:GetQtdLine()
						oModelNUE:GoLine(nNUE)					
						If lRet .And. JA202TEMPO( .F., oModelNUE:GetValue( 'NUE_CATIVI' ) )
							If !oModelNUE:CanUpdateLine()
								oModelNUE:SetNoUpdateLine(.F.)
							EndIf

							If nTipoTS = 1
								lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_UTR", 0 )
							ElseIf nTipoTS = 2
								lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_TEMPOR", 0 )
							ElseIf nTipoTS = 3							
								lRet := JurLoadValue(oModel, "NUEDETAIL", "NUE_HORAR", '00:00' )
							EndIf

							If lRet
								lRet  := JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR" , 0 )
								If lRet
									lRet  := JurLoadValue(oModel, "NUEDETAIL", "NUE_VALOR1" , 0 )
								EndIf
							EndIf

							If lRet
								oModelNUE:SetNoUpdateLine(.T.)
							Else
								Exit
							EndIf
						EndIf
					Next nNUE
				EndIf	
				If !lRet
					Exit
				EndIf
			Next nNX1
		EndIf
	
	EndIf
	
EndIf

FWRestRows( aSaveLines )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202ALTP
Funcção para alterar o período:
Esta rotina irá retirar os lançamentos mais recentes do caso selecionado 
  para ajustar ao novo valor de TS ou Desp definido no caso da pré

@author David G. Fernandes
@since 10/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202ALTP(cAlias)
//	Local lRet       := .T.
	Local aArea      := GetArea()
	Local oModel     := FwModelActive()
	Local oModelNX1  := oModel:Getmodel('NX1DETAIL')
	Local oModelXXX  := oModel:Getmodel(cAlias+'DETAIL')
	Local aStrucXXX  := oModelXXX:oFormModelStruct:GetFields()
	Local oStrucXXX  := oModel:GetModel( cAlias+'DETAIL' ):GetStruct()
	Local nNewVal 	 := 0
	Local nValorAcum := 0
	Local nLinha     := 0
	Local nI         := 0
	Local nPosXXX	 := 0
	Local nPosData   := 0
	Local nPosValor  := 0
	Local nPosRet    := 0
	Local nPosCot1   := 0
	Local nPosCot2   := 0                                             
	Local nValLanOld := 0
	Local nValLanNew := 0
	Local cCodLanc   := ''
	Local nCotac1    := 1
	Local nCotac2    := 1
	Local aLancto    := {}
	Local lDividido  := .F.
	Local cMsg       := ''
	Local nPos       := 0
	Local aSaveLines := FWSaveRows( oModel )
	Local cPrefat	 := (cAlias)+"_CPREFT"
	Local nVlTmpRD	 := 0
	Local nVlUTRD	 := 0
	Local aCampos	 := {}
	Local nFator	 := 0
	Local cJURTS3    := SuperGetMV('MV_JURTS3' ,, .F. )  //Pode fracionar
	Local nJURTS1    := SuperGetMV('MV_JURTS1' ,, 10  )  //Minutos da UT

	Local nValorDif  := 0 
	Local nTempDif   := 0 
	Local nUTRDif	 := 0
	Local nValUTR    := 0 // novo valor revisado 
	Local nValTmpR   := 0 // novo tempo revisado
	Local nVlUTROld  := 0 // valor revisado antigo 
	Local nVlTpROld  := 0 // tempo revisado antigo 
	
	Local nVlNewUT	 := 0

  //Campos utilizados na rotina:
	if cAlias == 'NUE'
		cNX1Val    := "NX1_VTS"
		cLanCod    := "NUE_COD"
		cLanData   := "NUE_DATATS"
		cLanVal    := "NUE_VALOR"
		cLanRet    := "NUE_TKRET"
		cLanCot1   := "NUE_COTAC1"
		cLanCot2   := "NUE_COTAC2"
		cLanDivid  := "NUE_TSDIV"
		cLanCodPai := "NUE_CODPAI"
		nPosValNX1 := 6
	ElseIf cAlias == 'NVY'
		cNX1Val    := "NX1_VDESP"
		cLanCod    := "NVY_COD"
		cLanData   := "NVY_DATA"
		cLanVal    := "NVY_VALOR"
		cLanRet    := "NVY_TKRET"
		cLanCot1   := "NVY_COTAC1"
		cLanCot2   := "NVY_COTAC2"
		cLanDivid  := "NVY_DESDIV"
		cLanCodPai := "NVY_CODPAI"
		nPosValNX1 := 4   //Campo de valor dedespesas do array aCasos
	Else
		lRet := .F.
		cMsg := STR0099//'Alias inválido para esta operação'
	EndIf
	
	/*
	aCasos: {[01] "NX1_CCLIEN", [02] "NX1_CLOJA" , [03] "NX1_CCASO",;
					 [04] "NX1_VDESP" , [05] "NX1_VTAB"  , [06] "NX1_VTS" )
	*/
	nPos := aScan( aCasos, { |x| x[ 1] == oModelNX1:GetValue( "NX1_CCLIEN" ) .AND. ;
	                             x[ 2] == oModelNX1:GetValue( "NX1_CLOJA"  ) .AND. ;
	                             x[ 3] == oModelNX1:GetValue( "NX1_CCASO"  ) } )

	If  aCasos[nPos][nPosValNX1] < oModelNX1:GetValue( cNX1Val )
		cMsg := STR0097 //"Não é possível efetuar a alteração, pois o valor novo é maior do que o antigo"   
		lRet := .F.
	EndIf

If lRet

oStrucXXX:SetProperty( cPrefat , MODEL_FIELD_NOUPD, .F. ) 
oStrucXXX:SetProperty( cLanRet , MODEL_FIELD_NOUPD, .F. ) 
	
		If oModel:GetValue("NX0MASTER" , "NX0_ALTPER") == "2"
		
		//Alteração de despesa - reduz o período
		
		nNewVal   := oModelNX1:GetValue( cNX1Val )
		
		nPosData  := GdFieldPos( cLanData  , oModelXXX:aHeader)
		nPosValor := GdFieldPos( cLanVal , oModelXXX:aHeader)
		nPosCodig := GdFieldPos( cLanCod   , oModelXXX:aHeader)
		nPosRet   := GdFieldPos( cLanRet , oModelXXX:aHeader)
		nPosCot1  := GdFieldPos( cLanCot1 , oModelXXX:aHeader)
		nPosCot2  := GdFieldPos( cLanCot2 , oModelXXX:aHeader)
		
		//Clona o grid para ordenar pela data sem alterar o original
		aLancto := aClone(  oModelXXX:aCols  )
		If ( nAt := aScan( aStrucXXX, { |e| e[MODEL_FIELD_IDFIELD] ==  cLanData  } ) ) > 0
			aSort( aLancto,,, { |aX,aY| aX[nAt] < aY[nAt] } )
		EndIf
		//Limpa o Retirar dos lançamentos
		for nLinha := 1 to len(aLancto)
			aLancto[ nLinha ][ nPosRet ] := .F.
		Next
		nValorAcum := 0
		lDividido  := .F.
		
		ProcRegua(len(aLancto))
		For nLinha := 1 to len(aLancto)
			
			IncProc()
			nValorAcum := nValorAcum + ( aLancto[ nLinha ][ nPosValor ] * aLancto[ nLinha ][ nPosCot1 ] * aLancto[ nLinha ][ nPosCot2 ] )
			If nValorAcum > nNewVal
				//					aLancto[ nLinha ][ nPosRet ] := .F.
				nPosXXX := ascan( oModelXXX:aCols, { |x| x[ nPosCodig ]  == aLancto[ nLinha ][ nPosCodig ]  } )
				oModelXXX:GoLine( nPosXXX )
				
				//Se for alteração de TS, verificar se a atividade tem part do cliente
				// removido para atender o Exact Amount
				/*
				if cAlias == "NUE"
				if	!JA202TEMPO( .F., oModelXXX:GetValue("NUE_CATIVI"))
				lDividido := .T.
				EndIf
				EndIf
				*/
				
				//Se ultrapassou o valor, e o lançamento for maior do que o necessário, divide
				If (nValorAcum - nNewVal < (oModelXXX:GetValue( cLanVal )*oModelXXX:GetValue( cLanCot1 )*oModelXXX:GetValue( cLanCot2 )  )) .AND. !lDividido
					nValLanOld := round(oModelXXX:GetValue( cLanVal )*oModelXXX:GetValue( cLanCot1 )*oModelXXX:GetValue( cLanCot2 ),2)
					cCodLanc   := oModelXXX:GetValue( cLanCod )
					nCotac1    := oModelXXX:GetValue( cLanCot1 )
					nCotac2    := oModelXXX:GetValue( cLanCot2 )
					//Ajusta o original do lançamento
					
					
					If cAlias == "NUE"
						nValLanNew := Round((nValLanOld - (nValorAcum - nNewVal)) , 2)
						oModelXXX:SetValue( "NUE_VALOR1" , nValLanNew )
						//Verifica se houve arredondamento de UTs e ajusta o valor
						If nValLanNew <> oModelXXX:GetValue( "NUE_VALOR1" )
							nNewVal := round( nNewVal + (oModelXXX:GetValue( "NUE_VALOR1" ) - nValLanNew),2)
							oModelNX1:LoadValue( "NX1_VTS" , nNewVal  )
							nValLanNew := oModelXXX:GetValue( "NUE_VALOR1" )
						EndIf

						nVlTmpRD := (nValLanOld - nValLanNew) / oModelXXX:GetValue( "NUE_VALORH" )
						nVlUTRD	:= ( (nVlTmpRD / nJURTS1) * 60 )                       
						
					   // nVlTmpRD := Round((oModelXXX:GetValue( "NUE_TEMPOL" ) - oModelXXX:GetValue( "NUE_TEMPOR" )),2)
					   // nVlUTRD	:= Round((oModelXXX:GetValue( "NUE_UTL" ) - oModelXXX:GetValue( "NUE_UTR" )),2)
					
					Else   
						nValLanNew := Round((nValLanOld - (nValorAcum - nNewVal)) /  nCotac1 / nCotac2 , 2)
						oModelXXX:LoadValue( cLanVal, nValLanNew )
					EndIf
					
					If ((nValLanOld - nValLanNew) < 0.01 )
	        			cMsg := STR0168	 //"O valor informado é insuficiente para criar novos Time Sheets!"
            			lRet := .F.
            			Exit	
            		EndIf     
					
					oModelXXX:LoadValue( cLanDivid , "1" )
					oModelXXX:LoadValue( cLanRet , .F. )
					
					// grava os dados da estrutura para ser efetivado no banco no commit da tela
					For ni := 1 to len(aStrucXXX)
						Do Case
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == cLanCod // codigo
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , GetSxEnum( cAlias , cLanCod ) } )
								ConfirmSX8()
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_VALOR1"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , nValLanOld - nValLanNew } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_UTL"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , 0 } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_UTR"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , nVlUTRD } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_TEMPOL"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , 0 } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_TEMPOR"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , nVlTmpRD } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_HORAL"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , "00:00" } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_HORAR"
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , JURA144C1( 1, 3, str(nVlUTRD)) } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == cLanVal
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , nValLanOld - nValLanNew } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == cPrefat
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , " " } )
						  	Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == cLanDivid
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , "1" } )
							Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == cLanCodPai
								aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , cCodLanc } )
							Otherwise
								If (aStrucXXX[ni][MODEL_FIELD_VIRTUAL]) != .T. // se não é campo virtual
									aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , aLancto[ nLinha ][ ni ] } )
								EndIf
						EndCase
					Next nI
					
					aAdd(aLancDiv,aCampos)
					
					lDividido  := .T.
					
				Else
					oModelXXX:LoadValue( cPrefat , " " )
				EndIf
				
			Else
	  			oModelXXX:LoadValue( cLanRet , .F. )
			EndIf
		Next nLinha
		//Atualiza o valor de despesas antigo no array de casos
		aCasos[nPos][04] := oModelNX1:GetValue( cNX1Val )
		
	ElseIf oModel:GetValue("NX0MASTER" , "NX0_ALTPER") == "3" .and. cAlias == "NUE"
		
		nFator   := (oModelNX1:GetValue( "NX1_VTS" ) / aCasos[nPos][nPosValNX1] )
	 	
	 	aLancto := aClone(  oModelXXX:aCols  )
        
		ProcRegua(len(aLancto))
		For nLinha := 1 to len(aLancto)
			
			IncProc()
			oModelXXX:GoLine( nLinha )
			
			cCodLanc   := oModelXXX:GetValue( "NUE_COD" )
			    
			nVlUTROld  := oModelXXX:GetValue( "NUE_UTR" )     // valor revisado antigo 
			nVlTpROld  := oModelXXX:GetValue( "NUE_TEMPOR" )  // tempo revisado antigo 
			
			nValUTR  := ( nVlUTROld * nFator )  // novo valor revisado  
			nValTmpR  := ( nVlTpROld * nFator )  // novo tempo revisado
		    		
			If cJURTS3 // se a UT é fracionada
				
				oModelXXX:loadValue( "NUE_UTR" , nValUTR )   // Grava nova UT Revisada
				oModelXXX:loadValue( "NUE_TEMPOR", nValTmpR )  // Grava novo tempo Revisado
				
				nValLanOld := Round(oModelXXX:GetValue( "NUE_VALOR" ) * oModelXXX:GetValue( "NUE_COTAC1" )*oModelXXX:GetValue( "NUE_COTAC2" ),2)
			 	nValLanNew := Round( nValLanOld * nFator, 2)  // Novo valor do Ts
				
				nValorAcum := nValorAcum + nValLanNew   // Acumulador para verificar diferença
				
				nVlUTRD	:= ( nVlUTROld - nValUTR )  // UT Revidada dividida do TS Filho
				
				nVlTmpRD := (nVlTpROld - nValTmpR )  // Tempo revisado dividido do TS Filho
				
			    oModelXXX:LoadValue( "NUE_HORAR", JURA144C1( 1, 3, str(nValUTR) ) )  //Novo valor de Hora revidada Pai
             
            Else // se não for fracionada
              	nUTRDif := nValUTR - Round(nValUTR,0)  // Valor da diferença da UT revisada  
                
                nValUTR := Round(nValUTR + (1- nUTRDif),0) // Adiciona o seu complementar a UT ao valor da diferença
         
                oModelXXX:loadValue( "NUE_UTR" , nValUTR ) 
                
                nValTmpR  := nValUTR * nJURTS1 / 60  // calculo do novo tempo revisado 
                
                oModelXXX:loadValue( "NUE_TEMPOR", nValTmpR )  
                 
                nValLanOld := Round(oModelXXX:GetValue( "NUE_VALOR" ) * oModelXXX:GetValue( "NUE_COTAC1" ) * oModelXXX:GetValue( "NUE_COTAC2" ),2)
			    nValLanNew := Round(nValTmpR * oModelXXX:GetValue( "NUE_VALORH" ),2) // Novo valor do TS Pai 
			 				 	
			 	nVlUTRD	:= Round((nVlUTROld - nValUTR ),0) // UT Revidada dividida do TS Filho
			 	
			 	nVlTmpRD := nVlUTRD * nJURTS1 / 60  // Tempo revisado dividido do TS Filho
              
            EndIf
			
			If ((nValLanOld - nValLanNew) < 0.01 )
	        	cMsg := STR0168	 //"O valor informado é insuficiente para criar novos Time Sheets!"
            	lRet := .F.
            	Exit	
            EndIf    
			
			oModelXXX:LoadValue( "NUE_VALOR" , nValLanNew ) // Grava Novo valor do Ts
			oModelXXX:LoadValue( "NUE_VALOR1" , nValLanNew )
			oModelXXX:LoadValue( "NUE_TSDIV", "1" )

			// grava os dados da estrutura para ser efetivado no banco no commit da tela
			For ni := 1 to len(aStrucXXX)
				Do Case
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_COD"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , GetSxEnum( "NUE" ,"NUE_COD") } )
						ConfirmSX8()
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) $ ("NUE_VALOR,NUE_VALOR1")
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , Round(nValLanOld - nValLanNew,2) } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_UTL"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , 0 } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_UTR"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , nVlUTRD } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_TEMPOL"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , 0 } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_TEMPOR"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , nVlTmpRD } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_HORAL"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , "00:00" } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_HORAR"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , JURA144C1( 1, 3, str(nVlUTRD)) } )	
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_CPREFT"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , " " } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == cLanDivid
				  		aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , "1" } )
					Case AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) == "NUE_CODPAI"
						aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , cCodLanc } )
					Otherwise
						If (aStrucXXX[ni][MODEL_FIELD_VIRTUAL]) != .T. // se não é campo virtual
							aAdd(aCampos, {AllTrim(aStrucXXX[ni][MODEL_FIELD_IDFIELD]) , aLancto[ nLinha ][ ni ] } )
						EndIf
				EndCase
			Next ni
			If len(aCampos) > 0
				aAdd(aLancDiv,aCampos)
				aCampos := {}
			EndIf

		Next nLinha
		
		// ajuste de arredondamento
		If cJURTS3 .and. lRet
			If nValorAcum != oModelNX1:GetValue( "NX1_VTS" )
				oModelXXX:GoLine(1)
				
				nValorDif := Round(( oModelXXX:GetValue( "NUE_VALOR" ) + (oModelNX1:GetValue( "NX1_VTS" ) - nValorAcum) ), 2)
				nTempDif  := oModelXXX:GetValue( "NUE_TEMPOR" ) * nValorDif  / oModelXXX:GetValue( "NUE_VALOR" )
				nUTRDif	  := oModelXXX:GetValue( "NUE_UTR" ) * nTempDif / oModelXXX:GetValue( "NUE_TEMPOR" )
				
				oModelXXX:LoadValue( "NUE_UTR", nUTRDif )
				oModelXXX:LoadValue( "NUE_VALOR", nValorDif )
				oModelXXX:LoadValue( "NUE_VALOR1", nValorDif )
				oModelXXX:LoadValue( "NUE_TEMPOR", nTempDif )
				oModelXXX:LoadValue( "NUE_HORAR", JURA144C1( 1, 3, str(nUTRDif) ) )
				
			EndIF
		EndIf

	EndIf

EndIf


FWRestRows( aSaveLines )
RestArea( aArea )

if !lRet 
	JurMsgErro(cMsg)	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202NEWVAL                                                
Alteracao do valor

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202NEWVAL( nValor )
Local nValorNovo := nValor
Local aArea      := GetArea()
Local aAreaCTP   := CTP->( GetArea() )
Local cMoeFT     := FWFldGet( 'NX0_CMOEDA' )
Local cMoeTS     := FWFldGet( 'NUE_CMOEDA' )
Local cMoeNac    := SuperGetMV( 'MV_JMOENAC',, '01' )
//Local oModel     := FWModelActive()

//If !IsInCallStack( 'JURA202' )
//	Return nValorNovo
//EndIf

CTP->( dbSetOrder( 1 ) )

// Todas as Moedas na moeda nacional deixa o mesmo valor
If    ( cMoeFT == cMoeTS .AND. cMoeTS == cMoeNac ) .OR. ( cMoeFT == cMoeTS )
	
	nValorNovo := nValor
	
Else
	
	// Todas as Moedas diferentes da moeda nacional traz para a nacional e passa para a segunda
	If 		cMoeFT <> cMoeNac .AND. cMoeTS <> cMoeNac
		
		nAux := nValor
		
		If CTP->( dbSeek( xFilial( 'CTP' ) + DToS( Date() ) + cMoeTS ) )
			
			nAux := nAux * CTP->CTP_TAXA
			
		EndIf
		
		If CTP->( dbSeek( xFilial( 'CTP' ) + DToS( Date() ) + cMoeFT ) )
			
			nAux := nAux / CTP->CTP_TAXA
			
		EndIf
		
	ElseIf  cMoeFT == cMoeNac
		// Moeda da pre-fatura igual a nacional, converte
		If CTP->( dbSeek( xFilial( 'CTP' ) + DToS( Date() ) + cMoeTS ) )
			
			nValorNovo := nValor * CTP->CTP_TAXA
			
		EndIf
		
	ElseIf cMoeTS == cMoeNac
		// Moeda da time-sheet igual a nacioanal, converte
		If CTP->( dbSeek( xFilial( 'CTP' ) + DToS( Date() ) + cMoeTS ) )
			
			nValorNovo := nValor / CTP->CTP_TAXA
			
		EndIf
		
	EndIf
	
EndIf

RestArea( aAreaCTP )
RestArea( aArea )

Return nValorNovo


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202MNURED
Menu de opções para redação

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202MNURED( oVw, oBotao )
Local aMenuItem	 := {}
Local oMenu
Local cLine := AllTrim( Str( oVw:GetModel( 'NX1DETAIL'):nLine ) ) 

oMenu := MenuBegin(,,,, .T.,,oBotao, )
aAdd( aMenuItem, MenuAddItem( STR0026, STR0083,,,,,, oMenu, &("{ || JA202REDA2( oVw, '2', " + cLine + " ) }") ,,,,, { || .T. } ) ) //"Pré-Fatura"###"Compor redação da pré-fatura"
aAdd( aMenuItem, MenuAddItem( STR0075, STR0084,,,,,, oMenu, &("{ || JA202REDA3( oVw, '3', " + cLine + " ) }") ,,,,, { || .T. } ) ) //"Caso"###"Compor redação do caso"
MenuEnd()

oMenu:Activate( 10, 10, oBotao )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202MNUORI
Menu de opções para voltar valor original

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202MNUORI( oView, oBotao )
Local aMenuItem	 := {}
Local oMenu

oMenu := MenuBegin(,,,, .T.,,oBotao, )
aAdd( aMenuItem, MenuAddItem( STR0026, STR0085,,,,,, oMenu, { || JA202ORI1( oView ) } ,,,,, { || .T. } ) ) //"Pré-Fatura"###"Volta valor original de toda pré-fatura"
aAdd( aMenuItem, MenuAddItem( STR0075, STR0086,,,,,, oMenu, { || JA202ORI2( oView ) } ,,,,, { || .T. } ) ) //"Caso"###"Volta valor original do caso"
MenuEnd()

oMenu:Activate( 10, 10, oBotao )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202BTOBS
Exibe a janela para alteração da observaçãod e Faturamento do Caso e permite a edição

@author David G. Fernandes
@since 08/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202BTOBS( oView, cTabela, cTitulo )
Local aArea      := GetArea()
Local aAreaNX0   := NX0->( GetArea() )
Local oModel     := oView:GetModel()
Local cClien     := oModel:GetValue('NX1DETAIL','NX1_CCLIEN')
Local cLoja      := oModel:GetValue('NX1DETAIL','NX1_CLOJA')
Local cCaso      := oModel:GetValue('NX1DETAIL','NX1_CCASO')
Local cMemoOBS	 := ""
Local oMemoOBS, oDlg
	
	cMemoOBS	:= Posicione( cTabela, 1, xFilial(cTabela)+cClien+cLoja+cCaso, cTabela+'_OBSFAT' )

	Define MsDialog oDlg Title STR0138 FROM 233, 194 To 603, 747 Pixel // "Observação"

	@ 047, 004 Say cTitulo     Size 100, 008 Pixel Of oDlg //"Redação"
	@ 057, 002 Get oMemoOBS   Var  cMemoOBS Memo Size 271, 125 Pixel Of oDlg

	@ 007, 235 Button STR0077  Size 037, 012 Pixel Of oDlg  Action (J202SetOBS(cTabela, cClien,cLoja,cCaso, cMemoOBS),oDlg:End()) //"Ok"
	@ 025, 235 Button STR0024  Size 037, 012 Pixel Of oDlg  Action oDlg:End() //"Cancelar"

	Activate MsDialog oDlg Centered

	RestArea( aAreaNX0 )
	RestArea( aArea )

Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} J202SetOBS
Exibe a janela para alteração da observaçãod e Faturamento do Caso e permite a edição

@author David G. Fernandes
@since 08/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202SetOBS(cTabela, cClien, cLoja, cCaso, cOBS)
Local aArea    := GetArea()
Local aAreaTAB := &(cTabela)->(GetArea())

	&(cTabela)->(DbSeek(xFilial(cTabela)+cClien+cLoja+cCaso))
	Reclock(cTabela, .F.)
	&(cTabela)->(&(cTabela+"_OBSFAT")) := cOBS
	MsUnlock()
	
	If __lSX8
		ConfirmSX8()
	EndIf

	RestArea(aAreaTAB)
	RestArea(aArea)

Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} JA202ORI1
voltar valor original da pre fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202ORI1( oView )
Local oModel      := FWModelActive()
Local aArea       := GetArea()
Local aSaveLines  := FWSaveRows( oModel )
Local lError      := .F.
Local nI, nJ, nK
Local oModelNX8, oModelNX1, oModelNUE 
//Local nSavLineNX8 := oModel:GetModel( 'NX8DETAIL' ):GetLine()
//Local nSavLineNX1 := oModel:GetModel( 'NX1DETAIL' ):GetLine()
//Local nSavLineNUE := oModel:GetModel( 'NUEDETAIL' ):GetLine()

If !MsgYesNo( STR0087 + CRLF + STR0088 ) //"lançados" //"Confirma a operação ?"###"Serão restaurados os valores STR0079 das time sheets de toda a pré-fatura."
	Return NIL
EndIf

oModelNX8 := oModel:GetModel( 'NX8DETAIL' )

For nI := 1 To oModelNX8:GetQtdLine()
	
	oModelNX8:GoLine( nI )
	
	oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
	
	For nJ := 1 To oModelNX1:GetQtdLine()
		
		oModelNX1:GoLine( nJ )
		
		oModelNUE := oModel:GetModel( 'NUEDETAIL' )

		If !JMdlNewLine(oModelNUE)					
			For nK := 1 To oModelNUE:GetQtdLine()
				oModelNUE:GoLine( nK ) 
				
				If !oModelNUE:CanUpdateLine()
					oModelNUE:SetNoUpdateLine(.F.)
				EndIf				
					
				oModelNUE:LoadValue( 'NUE_TEMPOR', oModelNUE:GetValue( 'NUE_TEMPOL' ) )
				oModelNUE:LoadValue( 'NUE_HORAR' , oModelNUE:GetValue( 'NUE_HORAL'  ) )
				oModelNUE:LoadValue( 'NUE_UTR'   , oModelNUE:GetValue( 'NUE_UTL'    ) )
				oModelNUE:LoadValue( 'NUE_VALOR' , oModelNUE:GetValue( 'NUE_TEMPOR' ) * oModelNUE:GetValue( 'NUE_VALORH' ) )
				oModelNUE:LoadValue( 'NUE_VALOR1', oModelNUE:GetValue( 'NUE_TEMPOR' ) * oModelNUE:GetValue( 'NUE_VALORH' ) )				
				
				If oModel:GetModel():HasErrorMessage()
					lError := .T.
				EndIf
				
			Next nK
		EndIf

		If lError
			Exit
		EndIf

	Next nJ
	
	If lError
		Exit
	EndIf
	
Next nI

If lError
	oView:ShowLastError()
Endif

//oModel:GetModel( 'NX8DETAIL' ):GoLine( nSavLineNX8 )
//oModel:GetModel( 'NX1DETAIL' ):GoLine( nSavLineNX1 )
//oModel:GetModel( 'NUEDETAIL' ):GoLine( nSavLineNUE )
FWRestRows( aSaveLines )

RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202ORI2
voltar valor original da caso

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202ORI2( oView )
Local oModel      := FWModelActive()
Local aArea       := GetArea()
Local lError      := .F.      
Local nK
Local nSavLineNUE := oModel:GetModel( 'NUEDETAIL' ):GetLine()
Local oModelNX1, oModelNUE

oModelNX1 := oModel:GetModel( 'NX1DETAIL' )

If !MsgYesNo( STR0087 + CRLF + STR0089 + oModelNX1:GetValue( 'NX1_CCASO' ) + '.' ) //"lançados" //"Confirma a operação ?"###"Serão restaurados os valores STR0079 do caso "
	Return NIL
EndIf

oModelNUE := oModel:GetModel( 'NUEDETAIL' )    

If !JMdlNewLine(oModelNUE)
	
	For nK := 1 To oModelNUE:GetQtdLine()
		
		oModelNUE:GoLine( nK )  
		
		If !oModelNUE:CanUpdateLine()
			oModelNUE:SetNoUpdateLine(.F.)
		EndIf		
		
		oModelNUE:LoadValue( 'NUE_TEMPOR', oModelNUE:GetValue( 'NUE_TEMPOL' ) )
		oModelNUE:LoadValue( 'NUE_HORAR' , oModelNUE:GetValue( 'NUE_HORAL'  ) )
		oModelNUE:LoadValue( 'NUE_UTR'   , oModelNUE:GetValue( 'NUE_UTL'    ) )
		oModelNUE:LoadValue( 'NUE_VALOR' , oModelNUE:GetValue( 'NUE_TEMPOR' ) * oModelNUE:GetValue( 'NUE_VALORH' ) )   
		oModelNUE:LoadValue( 'NUE_VALOR1', oModelNUE:GetValue( 'NUE_TEMPOR' ) * oModelNUE:GetValue( 'NUE_VALORH' ) )						
		
		If oModel:GetModel():HasErrorMessage()
			lError := .T.
		EndIf 
				
	Next nK
	
EndIf

If lError
	oView:ShowLastError()
Endif

oModel:GetModel( 'NUEDETAIL' ):GoLine( nSavLineNUE )

RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202TEMPO
Valida alteracao de tempo

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202TEMPO( lShowMsg, cPesq )
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNRC  := NRC->( GetArea() )

Default lShowMsg  := .T.
Default cPesq     := FWFldGet( 'NUE_CATIVI' )

NRC->( dbSetOrder( 1 ) )
If NRC->( dbSeek( xFilial( 'NRC' ) + cPesq ) )
	If NRC->NRC_PART == '1'
		lRet  := .F.
		If lShowMsg
			JurMsgErro( STR0090 ) //"Não permitida alteração de tempo para tipo de atividade de participação direta."
		EndIf
	EndIf
EndIf

RestArea( aAreaNRC )
RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Operação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202RTNUE( cCampo )
Local oModel      := FWModelActive()
Local aAreaNRC    := NRC->( GetArea() )
Local aDados      := {}
Local aRef        := {}
Local aSaveLines  := FWSaveRows( oModel )
Local bCond       := { || .F. }
Local cCClien     := ''
Local cCLoja      := ''
Local cCpoNUE     := ''
Local cPart       := ''
Local cTab        := SubStr( cCampo, 1, 3 )
Local lRet        := .T.
Local nAux        := 0
Local nI, nJ, nK
Local nMaior      := 0
Local nTotal      := 0
Local nValorH     := 0
Local oModelNX8, oModelNX1, oModelNX2, oModelNUE
Local xValor      := 0
Local xVlParCli   := 0

cCampo := IIf( cCampo == 'NX1_VTS', 'NX1_VALOR', cCampo )

cCpoNUE     := StrTran( cCampo, cTab + '_', 'NUE_' )

If     cTab == 'NX1'
	bCond := { || .T. }
	
	cCClien     := oModel:GetValue( 'NX1DETAIL', 'NX1_CCLIEN' )
	cCLoja      := oModel:GetValue( 'NX1DETAIL', 'NX1_CLOJA'  )
	xValor      := oModel:GetValue( 'NX1DETAIL', 'NX1_VTS'    )
	
ElseIf cTab == 'NX2'
	bCond := { ||  NUE->NUE_CPART2 == cPart   ;
	.AND. NUE->NUE_CCLIEN == cCClien ;
	.AND. NUE->NUE_CLOJA  == cCLoja  ;
	.AND. NUE->NUE_VALORH == nValorH }
	
	cCClien     := oModel:GetValue( 'NX2DETAIL', 'NX2_CCLIEN' )
	cCLoja      := oModel:GetValue( 'NX2DETAIL', 'NX2_CLOJA'  )
	cPart       := oModel:GetValue( 'NX2DETAIL', 'NX2_CPART'  )
	nValorH     := oModel:GetValue( 'NX2DETAIL', 'NX2_VALORH' )
	xValor      := oModel:GetValue( 'NX2DETAIL', cCampo       )
EndIf

oModelNUE := oModel:GetModel( 'NUEDETAIL' )

For nI := 1 To oModelNUE:GetQtdLine()
	
	oModelNUE:GoLine( nI )
	aDados := oModelNUE:GetData()
	
	If aDados[nI][MODEL_GRID_ID] <> 0
		NUE->( MsGoto( aDados[nI][MODEL_GRID_ID] ) )
		
		If Eval( bCond )
			If JA202TEMPO( .F., oModelNUE:GetValue( 'NUE_CATIVI' ) )
				
				aAdd( aRef, { nI, oModelNUE:GetValue( cCpoNUE ), 0, 0 } )
				
			Else
				
				xVlParCli += IIf( cCampo == 'NX2_UTR', fConvHr( oModelNUE:GetValue( cCpoNUE ), 'D' ), oModelNUE:GetValue( cCpoNUE ) )
				
			EndIf
		EndIf
		
	EndIf
	
Next nI


If Len( aRef ) > 0
	
	aEVal( aRef, { |aX| nTotal += IIf( cCampo == 'NX2_UTR', fConvHr( aX[2], 'D' ), aX[2] )  } )
	aEVal( aRef, { |aX| aX[3]  := aX[2] / nTotal } )
	aEVal( aRef, { |aX| aX[4]  := Round( aX[3] * ( xValor - xVlParCli ), TamSX3( cCpoNUE )[2] ) } )
	
	nMaior := 1
	nAux   := 0
	
	For nI := 1 To Len( aRef )
		
		If nI > 2
			nMaior := IIf( aRef[nI][4] > aRef[nI-1][4], nI, nMaior )
		EndIf
		
		nAux += aRef[nI][4]
		
	Next
	
	If  nAux <> ( xValor - xVlParCli )
		aRef[nMaior][4] += ( ( xValor - xVlParCli ) - nAux)
	EndIf
	
	For nI := 1 To Len( aRef )
		oModelNUE:GoLine( aRef[nI][1] )
		
		oModelNUE:LoadValue( cCpoNUE, IIf( cCampo == 'NX2_UTR', fConvHr( aRef[nI][3], 'H' ), aRef[nI][4] ) )
		
		JA202REC( SubStr( cCpoNUE, At( '_', cCampo ) + 1 ), oModelNUE )
		
	Next
	
EndIf

If     cTab == 'NX1'
	
	For nI := 1 To Len( aRef )
		
		oModel:GetModel( 'NUEDETAIL' ):GoLine( aRef[nI][1] )
		
		For nJ := 1 To oModel:GetModel( 'NX2DETAIL' ):GetLine()
			
			oModel:GetModel( 'NX2DETAIL' ):GoLine( nJ)
			
			If        oModel:GetValue( 'NUEDETAIL', 'NUE_CPART2' ) == oModel:GetValue( 'NX2DETAIL', 'NX2_CPART'  ) ;
				.AND. oModel:GetValue( 'NUEDETAIL', 'NUE_CCLIEN' ) == oModel:GetValue( 'NX2DETAIL', 'NX2_CCLIEN' ) ;
				.AND. oModel:GetValue( 'NUEDETAIL', 'NUE_CLOJA'  ) == oModel:GetValue( 'NX2DETAIL', 'NX2_CLOJA'  ) ;
				.AND. oModel:GetValue( 'NUEDETAIL', 'NUE_VALORH' ) == oModel:GetValue( 'NX2DETAIL', 'NX2_VALORH' )
				
				oModel:LoadValue( 'NX2DETAIL', 'NX2_VALOR1', oModel:GetValue( 'NX2DETAIL', 'NX2_VALOR1' ) - aRef[nI][2] + aRef[nI][4] )
				
				Exit
				
			EndIf
			
		Next
		
	Next
	
ElseIf cTab == 'NX2'
	
	oModel:LoadValue( 'NX1DETAIL', 'NX1_VTS', 0 )
	For nI := 1 To oModel:GetModel( 'NUEDETAIL' ):GetLine()
		oModel:GetModel( 'NUEDETAIL' ):GoLine( nI )
		oModel:LoadValue( 'NX1DETAIL', 'NX1_VTS', oModel:GetValue( 'NX1DETAIL', 'NX1_VTS' ) + oModel:GetValue( 'NUEDETAIL', 'NUE_VALOR1' )  )
	Next
	
	For nI := 1 To Len( aRef )
		oModel:LoadValue( 'NX0MASTER', 'NX0_VTS', oModel:GetValue( 'NX0MASTER', 'NX0_VTS' ) - aRef[nI][2] + aRef[nI][4] )
	Next
	
EndIf

FWRestRows( aSaveLines )

RestArea( aAreaNRC )

Return lRet

/*
aPart: {[01] "NX1_CCLIEN", [02] "NX1_CLOJA" , [03] "NX1_CCASO",;
        [04] "NX2_CPART" , [05] "NX2_VALORH", [06] "NX2_VALOR1",;
        [07] "NX2_UTR"   , [08] "NX2_TEMPOR", [09] "NX2_HORAR",;
        [10] "NX2_CODSEQ", [11] oModelNX2:nLine, [12] Alterado? )
*/
/*
aCasos: {[01] "NX1_CCLIEN", [02] "NX1_CLOJA" , [03] "NX1_CCASO",;
				 [04] "NX1_VDESP" , [05] "NX1_VTAB"  , [06] "NX1_VTS" )
*/
Static Function JA202CPYMD( oModel )
	Local aSaveLines  := FWSaveRows( oModel )
	Local oModelNX1 :=oModel:GetModel("NX1DETAIL")
	Local oModelNX2 :=oModel:GetModel("NX2DETAIL")
	Local oModelNX8 :=oModel:GetModel("NX8DETAIL")
	Local nNX1
	Local nNX2
	Local nNX8
	aPart    := {}
	aCasos   := {}
	aTSheets := {}
	 For nNX8 := 1 to oModelNX8:GetQtdLine()
	 oModelNX8:GoLine(nNX8)
		 For nNX1 := 1 to oModelNX1:GetQtdLine()
			oModelNX1:GoLine(nNX1)
				aadd(aCasos, {oModelNX1:GetValue("NX1_CCLIEN"), oModelNX1:GetValue("NX1_CLOJA") , oModelNX1:GetValue("NX1_CCASO"),;
				              oModelNX1:GetValue("NX1_VDESP") , oModelNX1:GetValue("NX1_VTAB")  , oModelNX1:GetValue("NX1_VTS")} )
	
			If oModelNX1:GetValue('NX1_TS') == '1'
				For nNX2 := 1 to oModelNX2:GetQtdLine()
					oModelNX2:GoLine(nNX2)
					aadd(aPart, {oModelNX1:GetValue("NX1_CCLIEN"), oModelNX1:GetValue("NX1_CLOJA") , oModelNX1:GetValue("NX1_CCASO"),;
					             oModelNX2:GetValue("NX2_CPART") , oModelNX2:GetValue("NX2_VALORH"),oModelNX2:GetValue("NX2_VALOR1"),;
					             oModelNX2:GetValue("NX2_UTR")   , oModelNX2:GetValue("NX2_TEMPOR"), oModelNX2:GetValue("NX2_HORAR"),;
					             oModelNX2:GetValue("NX2_CODSEQ") ,oModelNX2:nLine, .F.} )
				Next
			EndIf                                               
		 Next
	Next
	FWRestRows( aSaveLines )
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Operação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202NX2W(cCampo)
Local nTipoApon  := SuperGetMV( 'MV_JURTS2',, 1 )
Local lRet       := .F.

If     nTipoApon == 1 .and. Alltrim(cCampo) $ 'NX2_UTL / NX2_UTR'
	lRet      := .T.
ElseIf nTipoApon == 2 .and. Alltrim(cCampo) $ 'NX2_TEMPOL / NX2_TEMPOR'
	lRet      := .T.
ElseIf nTipoApon == 3 .and. Alltrim(cCampo) $ 'NX2_HORAL / NX2_HORAR'
	lRet      := .T.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Operação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202REC( cCampo, oModelNUE  )
Local nHoraFrac := oModelNUE:GetValue( "NUE_TEMPOR" )
Local nUTs      := oModelNUE:GetValue( "NUE_UTR"    )
Local cHora     := oModelNUE:GetValue( "NUE_HORAR"  )
Local nValor    := oModelNUE:GetValue( "NUE_VALOR"  )
Local nValorH   := oModelNUE:GetValue( "NUE_VALORH" )

// JURA144C1
// 1- Uts, 2-Hora Fracionada, 3-Hora:minuto

	If     cCampo == 'VALORH'
		
		nValor := nValorH * nHoraFrac
		
		
	ElseIf cCampo == 'TEMPOR' .OR. cCampo == 'VALOR1' .OR. cCampo == 'VALOR'
		
		If      cCampo == 'VALOR1'
			
			nValor := JA202NEWVAL( oModelNUE:GetValue( "NUE_VALOR1" ) )
			// aResult := TCSPExec(xProcedures('JUR100'),SuperGetMV( 'MV_JMOENAC',, '01' ), FWFldGet( 'NX0_CMOEDA' ), FWFldGet( 'NUE_CMOEDA' ), '3', DTOS( Date() ) )
			// nValorNovo := aResult[1]
			
			nHoraFrac := nValor / nValorH
			
		ElseIf 	cCampo == 'VALOR'
			
			nHoraFrac := nValor / nValorH
			
			//ElseIf 	cCampo == 'TEMPOR'
			
			//    nHoraFrac := oModelNUE:GetValue( "NUE_TEMPOR" )
			
		EndIf
		
		nUTs      := Val( JURA144C1( 2, 1, Str( nHoraFrac ) ) )
		
		// Trata UTs
		nUTsNova  := JA202UTS( nUTs )
		
		If nUTs <> nUTsNova
			nHoraFrac := Val( JURA144C1( 1, 2,  Str( nUTsNova ) ) )
			nUTs      :=  nUTsNova
		EndIf
		
		cHora     :=  JURA144C1( 2, 3, Str( nHoraFrac ) )
		
		nValor    := nValorH * nHoraFrac
		
		
	ElseIf cCampo == 'HORAR'
		
		cHora     := oModelNUE:GetValue( "NUE_HORAR" )
		
		nUTs      := Val( JURA144C1( 3, 1, cHora ) )
		
		// Trata UTs
		nUTsNova  := JA202UTS( nUTs )
		
		If nUTs <> nUTsNova
			cHora     := JURA144C1( 1, 3,  Str( nUTsNova ) )
			nUTs      := nUTsNova
		EndIf
		
		nHoraFrac :=  Val( JURA144C1( 2, 3, cHora ) )
		
		nValor    := nValorH * nHoraFrac
		
		
	ElseIf cCampo == 'UTR'
		
		nUTs      := oModelNUE:GetValue( "NUE_UTR"   )
		
		// Trata UTs
		nUTsNova  := JA202UTS( nUTs )
		
		If nUTs <> nUTsNova
			nUTs      := nUTsNova
		EndIf
		
		nHoraFrac :=  Val( JURA144C1( 1, 2, Str( nUTs ) ) )
		cHora     :=       JURA144C1( 1, 3, Str( nUTs ) )
		
		nValor    := nValorH * nHoraFrac
		
	EndIf
	
	oModelNUE:LoadValue( "NUE_TEMPOR" , nHoraFrac  )
	oModelNUE:LoadValue( "NUE_UTR"    , nUTs       )
	oModelNUE:LoadValue( "NUE_HORAR"  , cHora      )
	oModelNUE:LoadValue( "NUE_VALORH" , nValorH    )
	oModelNUE:LoadValue( "NUE_VALOR"  , nValor     )
	
	If FwFldGet('NUE_HORAR') == "****"
		JurMsgErro(STR0134) //"A quantidade de horas para o TS excede o tamanho do campo, não será possivel 
		Return .F.          // alterar o valor do TS. Favor cancelar o procedimento.
	EndIF

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Operação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202UTS( nUTs )
Local  nInteiro  := Int( nUTs )
Local  nDecimal  := nUTs - nInteiro
//Local  nMultiplo := SuperGetMV( 'MV_JURTS1',,  10 ) //Define a quantidade de minutos referentes a 1 UT
Local  lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
//Local  nResto    := 0

If nDecimal <> 0 .AND. !lPodeFrac
	nUTs := nInteiro
Endif

/*
nUTs   := nInteiro * 60 // UT é sempre em minutos

nResto := Mod( nUTs, nMultiplo )

If nResto <> 0

// Areedonda pelo multiplicador
If nResto > ( nMultiplo / 2 )
nUTs += ( nMultiplo - nResto )
Else
nUTs -= nResto
Endif

EndIf

nUTs := nUTs / nMultiplo

*/
Return nUTs


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Operação da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202RTNX0()
Local oModel      := FWModelActive()
Local aArea       := GetArea()
Local aAreaNRC    := NRC->( GetArea() )
Local aDados      := {}
Local aRef        := {}
Local aSaveLines  := FWSaveRows( oModel )
Local bCond       := { || .F. }
Local cCClien     := ''
Local cCLoja      := ''
Local cCpoNUE     := 'NUE_VALOR1'
Local cPart       := ''
Local lRet        := .T.
Local nI, nJ, nK, nL
Local nMaior      := 0
Local nAux        := 0
Local nTotal      := 0
Local nValorH     := 0
Local oModelNX8, oModelNX1, oModelNX2, oModelNUE
Local xValor      := oModel:GetValue( 'NX0MASTER', 'NX0_VTS' )
Local xVlParCli   := 0

oModelNX8 := oModel:GetModel( 'NX8DETAIL' )

For nI := 1 To oModelNX8:GetQtdLine()
	
	oModelNX8:GoLine( nI )
	oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
	
	For nJ := 1 To oModelNX1:GetQtdLine()
		
		oModelNX1:GoLine( nJ )
		oModelNUE := oModel:GetModel( 'NUEDETAIL' )
		
		For nK := 1 To oModelNUE:GetQtdLine()
			
			oModelNUE:GoLine( nK )
			aDados := oModelNUE:GetData()
			
			If aDados[nK][MODEL_GRID_ID] <> 0
				NUE->( MsGoto( aDados[nK][MODEL_GRID_ID] ) )
				
				If JA202TEMPO( .T. )
					aAdd( aRef, { nI, nJ, nK, oModelNUE:GetValue( cCpoNUE ), 0, 0 } )
					
				Else
					
					xVlParCli += oModelNUE:GetValue( cCpoNUE )
					
				EndIf
				
			EndIf
			
		Next
	Next
	
Next


If Len( aRef ) > 0
	
	aEVal( aRef, { |aX| nTotal += aX[4]   } )
	aEVal( aRef, { |aX| aX[5]  := aX[4] / nTotal } )
	aEVal( aRef, { |aX| aX[6]  := Round( aX[5] * ( xValor - xVlParCli ),  TamSX3( cCpoNUE )[2] ) } )
	
	nMaior := 1
	nAux   := 0
	
	For nI := 1 To Len( aRef )
		
		If nI > 2
			nMaior := IIf( aRef[nI][6] > aRef[nI-1][6], nI, nMaior )
		EndIf
		
		nAux += aRef[nI][6]
		
	Next
	
	If  nAux <> ( xValor - xVlParCli )
		aRef[nMaior][6] += ( ( xValor - xVlParCli ) - nAux)
	EndIf
	
	For nI := 1 To Len( aRef )
		oModelNX8 := oModel:GetModel( 'NX8DETAIL' )
		oModelNX8:GoLine( aRef[nI][1] )
		oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
		oModelNX1:GoLine( aRef[nI][2] )
		oModelNUE := oModel:GetModel( 'NUEDETAIL' )
		oModelNUE:GoLine( aRef[nI][3] )
		
		oModelNUE:LoadValue( cCpoNUE, aRef[nI][6]  )
		
		JA202REC( 'VALOR1', oModelNUE )
	Next
	
	
	// Atualizando
	For nI := 1 To oModelNX8:GetQtdLine()
		oModelNX8:GoLine( nI )
		oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
		For nJ := 1 To oModelNX1:GetQtdLine()
			oModelNX1:GoLine( nJ )
			oModelNX2 := oModel:GetModel( 'NX2DETAIL' )
			For nK := 1 To oModelNX2:GetLine()
				oModelNX2:GoLine( nK )
				oModelNX2:LoadValue( 'NX2_VALOR1', 0  )
			Next
		Next
	Next
	
	
	For nI := 1 To oModelNX8:GetQtdLine()
		
		oModelNX8:GoLine( nI )
		oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
		
		For nJ := 1 To oModelNX1:GetQtdLine()
			
			oModelNX1:GoLine( nJ )
			oModel:LoadValue( 'NX1DETAIL', 'NX1_VTS', 0 )
			
			oModelNUE := oModel:GetModel( 'NUEDETAIL' )
			oModelNX2 := oModel:GetModel( 'NX2DETAIL' )
			
			For nK := 1 To oModelNUE:GetQtdLine()
				
				oModelNUE:GoLine( nK )
				oModel:LoadValue( 'NX1DETAIL', 'NX1_VTS', oModel:GetValue( 'NX1DETAIL', 'NX1_VTS' ) + oModel:GetValue( 'NUEDETAIL', 'NUE_VALOR1' )  )
				
				For nL := 1 To oModel:GetModel( 'NX2DETAIL' ):GetLine()
					oModelNX2:GoLine( nL )
					
					If        oModel:GetValue( 'NUEDETAIL', 'NUE_CPART2' ) == oModel:GetValue( 'NX2DETAIL', 'NX2_CPART'  ) ;
						.AND. oModel:GetValue( 'NUEDETAIL', 'NUE_CCLIEN' ) == oModel:GetValue( 'NX2DETAIL', 'NX2_CCLIEN' ) ;
						.AND. oModel:GetValue( 'NUEDETAIL', 'NUE_CLOJA'  ) == oModel:GetValue( 'NX2DETAIL', 'NX2_CLOJA'  ) ;
						.AND. oModel:GetValue( 'NUEDETAIL', 'NUE_VALORH' ) == oModel:GetValue( 'NX2DETAIL', 'NX2_VALORH' )
						
						oModel:LoadValue( 'NX2DETAIL', 'NX2_VALOR1', oModel:GetValue( 'NX2DETAIL', 'NX2_VALOR1' ) + oModel:GetValue( 'NUEDETAIL', 'NUE_VALOR1' )  )
						
						Exit
						
					EndIf
					
				Next
				
			Next
			
		Next
		
	Next
	
EndIf

FWRestRows( aSaveLines )

RestArea( aAreaNRC )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202
Tras as descrições dos campos

@author David G. Fernandes
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202DESCS(cCampo)
Local cRet := ""  
Local cIdioma := ""	
//	Local cCampo := AllTrim(ReadVar())

	Do Case
//Descrições da Pré-Fatura
		Case "NX0_DMOEDA" $ Alltrim(cCampo)
			cRet := Posicione("CTO",1, xFilial("CTO") + NX0->NX0_CMOEDA , "CTO_SIMB" )
		Case "NX0_DESCR" $ Alltrim(cCampo)
			cRet := Posicione("NS7",1, xFilial("NS7") + NX0->NX0_CESCR  , "NS7_NOME" )
		Case "NX0_DCONTR" $ Alltrim(cCampo)
			cRet := Posicione("NT0",1, xFilial("NT0") + NX0->NX0_CCONTR , "NT0_NOME" )
		Case "NX0_DJCONT" $ Alltrim(cCampo)
			cRet := Posicione("NW2",1, xFilial("NW2") + NX0->NX0_CJCONT , "NW2_DESC" )
		Case "NX0_DPART" $ Alltrim(cCampo)
			cRet := Posicione("RD0",1, xFilial("RD0") + NX0->NX0_CPART  , "RD0_NOME" )
		Case "NX0_DGRUPO" $ Alltrim(cCampo)
			cRet := Posicione("ACY",1, xFilial("ACY") + NX0->NX0_CGRUPO , "ACY_DESCRI" )
		Case "NX0_DCLIEN" $ Alltrim(cCampo)
			cRet := Posicione("SA1",1, xFilial("SA1") + NX0->NX0_CCLIEN , "A1_NOME" )
		Case "NX0_DCONTA" $ Alltrim(cCampo)
			cRet := Posicione("SU5",1, xFilial("SU5") + NX0->NX0_CCONTA , "U5_CONTAT" )
		Case "NX0_CTPHON" $ Alltrim(cCampo)
			cRet := Posicione("NT0",1, xFilial("NT0") + NX0->NX0_CCONTR , "NT0_CTPHON" )
		Case "NX0_DTPHON" $ Alltrim(cCampo)
			cRet := Posicione("NT0",1, xFilial("NT0") + NX0->NX0_CCONTR , "NT0_CTPHON" )
			cRet := Posicione("NRA",1, xFilial("NRA") + cRet            , "NRA_DESC" )
		Case "NX0_DSITCB" $ Alltrim(cCampo)
			cRet := Posicione("NSC",1, xFilial("NSC") + NX0->NX0_SITCB  , "NSC_DESC" )
//Descrições dos contratos da pré
		Case "NX8_DCLIEN" $ Alltrim(cCampo)
			cRet := Posicione("SA1",1, xFilial("SA1") + NX8->NX8_CCLIEN + NX8->NX8_CLOJA, "A1_NOME" )
		Case "NX8_DCONTR" $ Alltrim(cCampo)
			cRet := Posicione("NT0",1, xFilial("NT0") + NX8->NX8_CCONTR, "NT0_NOME" )
		Case "NX8_DJCONT" $ Alltrim(cCampo)
			cRet := Posicione("NW2",1, xFilial("NW2") + NX8->NX8_CJCONT, "NW2_DESC" )		
		Case "NX8_DTPREL" $ Alltrim(cCampo)
			cRet := Posicione("NRJ",1, xFilial("NRJ") + NX8->NX8_CTPREL, "NRJ_DESC" )		
		Case "NX8_DMOETH" $ Alltrim(cCampo)
			cRet := Posicione("CTO",1, xFilial("CTO") + NX8->NX8_CMOETH, "CTO_SIMB" )		
		Case "NX8_DPART" $ Alltrim(cCampo)
			cRet := Posicione("RD0",1, xFilial("RD0") + NX8->NX8_CPART , "RD0_NOME" )		
//Descrições dos casos do contrato
		Case "NX1_DCLIEN" $ Alltrim(cCampo)
			cRet := Posicione("SA1",1, xFilial("SA1") + NX1->NX1_CCLIEN + NX1->NX1_CLOJA, "A1_NOME" )
		Case "NX1_DCONTR" $ Alltrim(cCampo)
			cRet := Posicione("NT0",1, xFilial("NT0") + NX1->NX1_CCONTR , "NT0_NOME" )
		Case "NX1_DCASO" $ Alltrim(cCampo)
			cRet := Posicione("NVE",2, xFilial("NVE") + NX1->NX1_CCLIEN + NX1->NX1_CLOJA + NX1->NX1_CCASO, "NVE_TITULO" )
		Case "NX1_DJCONT" $ Alltrim(cCampo)
			cRet := Posicione("NW2",1, xFilial("NW2") + NX1->NX1_CJCONT , "NW2_DESC" )
		Case "NX1_DMOETH" $ Alltrim(cCampo)
			cRet := Posicione("CTO",1, xFilial("CTO") + NX1->NX1_CMOETH , "CTO_SIMB" )
		Case "NX1_DPART" $ Alltrim(cCampo)
			cRet := Posicione("RD0",1, xFilial("RD0") + NX1->NX1_CPART  , "RD0_NOME" )		
		Case "NX1_DTPREL" $ Alltrim(cCampo)
			cRet := Posicione("NRJ",1, xFilial("NRJ") + NX1->NX1_CTPREL, "NRJ_DESC" )		
//Descrições dos participantes do caso
		Case "NX2_DPART" $ Alltrim(cCampo)
			cRet := Posicione("RD0",1, xFilial("RD0") + NX2->NX2_CPART  , "RD0_NOME" )
		Case "NX2_DCATEG" $ Alltrim(cCampo)
		  cIdioma := Posicione("NT0",1, xFilial("NT0") + NX2->NX2_CCONTR , "NT0_CIDIO" )
			cRet := Posicione("NR2",3, xFilial("NR2") + NX2->NX2_CCATEG + cIdioma, "NR2_DESC" )
		Case "NX2_DCLIEN" $ Alltrim(cCampo)
			cRet := Posicione("SA1",1, xFilial("SA1") + NX2->NX2_CCLIEN , "A1_NOME" )
		Case "NX2_DCONTR" $ Alltrim(cCampo)
			cRet := Posicione("NT0",1, xFilial("NT0") + NX2->NX2_CCONTR , "NT0_NOME" )		
		Case "NX2_DCASO" $ Alltrim(cCampo)
			cRet := Posicione("NVE",2, xFilial("NVE") + NX2->NX2_CCLIEN + NX2->NX2_CLOJA  + NX2->NX2_CCASO, "NVE_TITULO" )
		Case "NX2_DMOTBH" $ Alltrim(cCampo)
			cRet := Posicione("CTO",1, xFilial("CTO") + NX2->NX2_CMOTBH, "CTO_SIMB" )
		Case "NX2_DMOPRE" $ Alltrim(cCampo)
			cRet := Posicione("CTO",1, xFilial("CTO") + NX2->NX2_CMOPRE, "CTO_SIMB" )		
//Descrições do hist cobrança
		Case "NX4_DPART" $ Alltrim(cCampo)
			cRet := Posicione("RD0",1, xFilial("RD0") + NX4->NX4_CPART  , "RD0_NOME" )
	Otherwise
		cRet := ""	
	End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Filtra os Lançametos pendente para permitir que sejam associados à pré_fatura

@author David G. Fernandes
@since 25/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
function J202Filtro(cAlias)
Local cRet    := ""
local cPreFat := ""
Local cQry    := GetNextAlias()
Local cQryRes := GetNextAlias()
Local ni := 1
Local cArea    := GetArea()

dbSelectArea("NX0")

cPreFat := 	NX0->NX0_COD
//	dbClo()
/*
cQry := " SELECT NX1_FILIAL, NX1_CPREFT, NX1_CCLIEN, NX1_CLOJA, NX1_CCASO "
cQry += "   FROM " +RetSqlName( 'NX1' )+ " NX1 "
cQry += "  WHERE NX1.D_E_L_E_T_ = '' "
cQry += "    AND NX1.NX1_FILIAL = '"+ xFilial("NX1") +"' "
cQry += "    AND NX1.NX1_CPREFT = '"+ cPreFat +"' " 
*/

cQry := "  SELECT NX1_FILIAL, NX1_CPREFT, NX1_CCLIEN, NX1_CLOJA, NX1_CCASO  "
cQry += "   FROM " +RetSqlName( 'NX1' )+ " NX1, "+RetSqlName( 'NX0' )+ " NX0 "
cQry += "   WHERE  NX1.NX1_CPREFT = NX0.NX0_COD "
cQry += "   AND NX1.D_E_L_E_T_ = ' ' " 
cQry += "   AND NX1.NX1_FILIAL = '"+ xFilial("NX1") +"' "
cQry += "   AND NX0.D_E_L_E_T_ = ' ' " 
cQry += "   AND NX0.NX0_FILIAL =  '"+ xFilial("NX0") +"' " 
cQry += "   AND NX1.NX1_CPREFT = '"+ cPreFat +"' "

If cAlias == "NUE" 
	cQry += "  AND (NX1.NX1_CCLIEN+NX1.NX1_CLOJA+NX1.NX1_CCASO) IN ( "
	cQry += "  SELECT NUE.NUE_CCLIEN+NUE.NUE_CLOJA+NUE.NUE_CCASO " 
	cQry += "  FROM  " +RetSqlName( 'NUE' )+ " NUE "
	cQry += " WHERE NUE.NUE_CPREFT = '  '   "
	cQry += " AND NUE.D_E_L_E_T_ = '' 
    cQry += " AND NUE.NUE_FILIAL = '"+ xFilial("NUE") +"' "
   	cQry += " AND NUE.NUE_SITUAC = '1' "
   	cQry += " AND NUE_DATATS BETWEEN NX0.NX0_DINITS AND NX0.NX0_DFIMTS) "    

Elseif cAlias == "NVY"
	cQry += " AND (NX1.NX1_CCLIEN+NX1.NX1_CLOJA+NX1.NX1_CCASO) IN (  "
	cQry += " SELECT NVY.NVY_CCLIEN+NVY.NVY_CLOJA+NVY.NVY_CCASO  "
	cQry += " FROM  " +RetSqlName( 'NVY' )+ " NVY "
	cQry += " WHERE NVY.NVY_CPREFT = ' ' "
	cQry += " AND NVY.D_E_L_E_T_ = ' ' " 
    cQry += " AND NVY.NVY_FILIAL = '"+ xFilial("NVY") +"' "
    cQry += " AND NVY.NVY_SITUAC = '1' "
	cQry += " AND NVY.NVY_DATA BETWEEN NX0.NX0_DINIDP AND NX0.NX0_DFIMDP) "

Elseif cAlias == "NV4"
	cQry += " AND (NX1.NX1_CCLIEN+NX1.NX1_CLOJA+NX1.NX1_CCASO) IN (  "
	cQry += " SELECT NV4.NV4_CCLIEN+NV4.NV4_CLOJA+NV4.NV4_CCASO "            
	cQry += " FROM " +RetSqlName( 'NV4' )+ " NV4 "
	cQry += " WHERE NV4.NV4_CPREFT = ' ' " 
	cQry += " AND NV4.D_E_L_E_T_ = ' ' "
    cQry += " AND NV4.NV4_FILIAL = '"+ xFilial("NV4Y") +"' "
    cQry += " AND NV4.NV4_CONC = '1'  "
    cQry += " AND NV4.NV4_SITUAC = '1' " 
    If (SuperGetMv('MV_JTPCNVL',,3)) == '1'  
			cQry += " AND NV4.NV4_DTLANC BETWEEN NX0.NX0_DINITB AND NX0.NX0_DFIMTB)  "      
    ElseIf (SuperGetMv('MV_JTPCNVL',,3)) == '2' 
    		cQry += " AND NV4.NV4_DTINC BETWEEN NX0.NX0_DINITB AND NX0.NX0_DFIMTB)  "
    Else
    		cQry += " AND NV4.NV4_DTCONC BETWEEN NX0.NX0_DINITB AND NX0.NX0_DFIMTB) "              
    EndIf
EndIf

cQry := ChangeQuery(cQry, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), cQryRes, .T., .F. )

(cQryRes)->( dbGoTop() )

if (cQryRes)->(EOF())
	cRet := " 1 == 2 "
	cFim := ""
Else
	cRet := cAlias + "_SITUAC = '1' .AND. "+cAlias+"_CPREFT = '' .AND. "+cAlias+"_COBRAR = '1' "
	if cAlias == "NUE"
		cRet := cRet + " .AND.  NUE_CLTAB = '' "
	Elseif cAlias == "NV4"
		cRet := cRet + " .AND.  NV4_CONC = '1' "
	EndIf
	cFim := ""
EndIf

While !(cQryRes)->(EOF())
	If ni == 1
		cRet := cRet + " .AND. ("
		cFim := ")"
	else
		cRet := cRet + " .OR. "
	EndIF
	cRet := cRet + " ( "+cAlias+"_CCLIEN == '"+(cQryRes)->NX1_CCLIEN + "'.AND. "+cAlias+"_CLOJA == '"+(cQryRes)->NX1_CLOJA + "' .AND. "+cAlias+"_CCASO == '"+(cQryRes)->NX1_CCASO+"') "
	ni++
	(cQryRes)->( dbskip()	)
EndDo

cRet := cRet + cFim
dbCloseArea()
RestArea( cArea )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA202REFAZ
Reemite a pré-fatura alterada

@author David G. Fernandes
@since 25/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202REFAZ()
Local aResult := {}

Local cParams
Local cOptions
Local lChkNaoImp

Local lChkTS      := NX0->NX0_TS == '1'
Local dDtIniTS    := iif(Empty(NX0->NX0_DINITS), ctod('  /  /  '),NX0->NX0_DINITS)
Local dDtFinTS    := iif(Empty(NX0->NX0_DFIMTS), ctod('  /  /  '),NX0->NX0_DFIMTS)
Local lChkDes     := NX0->NX0_DESP == '1'
Local dDtIniDes   := iif(Empty(NX0->NX0_DINIDP), ctod('  /  /  '),NX0->NX0_DINIDP)
Local dDtFinDes   := iif(Empty(NX0->NX0_DFIMDP), ctod('  /  /  '),NX0->NX0_DFIMDP)
Local lChkTab     := NX0->NX0_LANTAB == '1'
Local dDtIniTab   := iif(Empty(NX0->NX0_DINITB), ctod('  /  /  '),NX0->NX0_DINITB)
Local dDtFinTab   := iif(Empty(NX0->NX0_DFIMTB), ctod('  /  /  '),NX0->NX0_DFIMTB)
Local lChkFixo    := NX0->NX0_FIXO == '1'
Local dDtIniFixo  := iif(Empty(NX0->NX0_DINIFX), ctod('  /  /  '),NX0->NX0_DINIFX)
Local dDtFinFixo  := iif(Empty(NX0->NX0_DFIMFX), ctod('  /  /  '),NX0->NX0_DFIMFX)
Local lChkAdi     := NX0->NX0_FATADC == '1'
Local dDtIniAdi   := ctod('  /  /  ')
Local dDtFinAdi   := ctod('  /  /  ')
Local lChkExi     := NX0->NX0_CODEXI == '1'
Local dDtIniExi   := ctod('  /  /  ')
Local dDtFinExi   := ctod('  /  /  ')
Local cSocio      := NX0->NX0_CPART
Local cMoeda      := NX0->NX0_CMOEDA
Local cCliente    := NX0->NX0_CCLIEN
Local cLoja       := NX0->NX0_CLOJA
Local cCasos      := ''
Local cGrpCli     := NX0->NX0_CGRUPO
Local cContratos  := ''
Local cExceto     := ''
Local cEscrit     := NX0->NX0_CESCR
Local cTipoDes    := ''
Local lChkPenden  := .F.
Local lChkCobHora := .F.
Local lChkCobFixo := .F.
Local lChkCobNao  := .F.
Local cTipoTS     := ''
Local cCbxSituac  := '2' 
Local cTipRel     := ''  
Local cApagar     := .F.
Local cTipo       := '2' //Reimpressão de pré
Local cCPreFt     := NX0->NX0_COD
Local dOriEmi     := NX0->NX0_DTEMI
Local lChecked    := .F.
Local lOk         := .F.
LOCAL oDlg, oCbxSituac
Local cCbxResult := STR0129//Space( 25 )
//	Local cCbxSituac := '2'
//	Local aCbxResult := { STR0101, STR0102, STR0124,  STR0125, STR0126} //"Impressora","Tela", "PDF", "Excel", "Word"
Local aCbxResult := { STR0101, STR0102, STR0129} //"Impressora","Tela","Nenhum"
Local aCbxSituac := { STR0100, STR0079, STR0065, STR0014 } //"Conferência"###"Análise"###"Emitir Fatura"###"Emitir Minuta"

If !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2'))
	JurMsgErro( STR0067 ) //"Não é permitido Regerar pré-fatura nesta situação"
	Return Nil
EndIf
	
Processa( { || lChecked := JA202CAREV() } , , , .F. ) 

If !lChecked
	Return Nil
EndIf
	
DEFINE MSDIALOG oDlg TITLE STR0068 FROM 243,221 TO 403,501 PIXEL //"Regerar a pré-fatura"

//@ 10, 10 Say "Situação da Pré Fatura"	 Size 060, 008 Pixel Of oDlg //"Situação da Pré Fatura"	
//@ 20, 10 ComboBox cCbxSituac Items aCbxSituac Size 120, 010 Pixel Of oDlg
//oCbxSituac := TComboBox():New( 20,10,{|u|if(PCount()>0,cCbxSituac:=u,cCbxSituac)},aCbxSituac,95,10,oDlg,,{||},,,,.T.,,,,,,,,,'cCbxSituac') //"Situação da Pré Fatura"
//cCbxSituac := aCbxSituac[2]  //"Situação da pré Fatura"


@ 10, 10 Say STR0069 Size 060, 008 Pixel Of oDlg //"Resultado"
@ 20, 10 ComboBox cCbxResult Items aCbxResult Size 120, 010 Pixel Of oDlg

// Botoes
Define SButton From 65, 70 Type 1 Enable Of oDlg  Action ( Iif(  /*cCbxSituac <> '' .AND.*/ cCbxResult <> '',  (lOk := .T. , oDlg:End() ) , jurmsgerro( STR0070 ) ) ) //"Preencher o resultado"
Define SButton From 65, 100 Type 2 Enable Of oDlg  Action ( oDlg:End() )
oDlg:lEscClose := .F.

Activate MsDialog oDlg Centered

If !lOk
	Return Nil
Else

	ProcRegua( 0 )
	IncProc()
	IncProc()
	IncProc()
	IncProc()
	IncProc()

	ChkFile("SA1")
	ChkFile("CTP")
	ChkFile("NRA")
	ChkFile("NRC")
	ChkFile("NT0")
	ChkFile("NTJ")
	ChkFile("NTK")
	ChkFile("NUE")
	ChkFile("NUT")
	ChkFile("NVE")

	ChkFile("NX9")
	ChkFile("NX3")
	ChkFile("NW0")
	ChkFile("NW4")
	ChkFile("NVZ")
	ChkFile("NWC")
	ChkFile("NWD")
	ChkFile("NWE")
	ChkFile("NX0")
	ChkFile("NX1")
	ChkFile("NX2")
	ChkFile("NX4")
	ChkFile("NX8")
	ChkFile("NUE")
	ChkFile("NVY")
	ChkFile("NV4")
	ChkFile("NT1")
	//ChkFile("NUI")
	ChkFile("NVV")

	aResult:= TCSPEXEC( xProcedures( 'JUR201' ),;
	AllTrim( __CUSERID                     ) ,; // [01]
	AllTrim( IIf( lChkTS      , 'T', 'F' ) ) ,; // [02]
	AllTrim( DToS( dDtIniTS  )             ) ,; // [03]
	AllTrim( DToS( dDtFinTS  )             ) ,; // [04]
	AllTrim( IIf( lChkDes     , 'T', 'F' ) ) ,; // [05]
	AllTrim( DToS( dDtIniDes  )            ) ,; // [06]
	AllTrim( DToS( dDtFinDes  )            ) ,; // [07]
	AllTrim( IIf( lChkTab     , 'T', 'F' ) ) ,; // [08]
	AllTrim( DToS( dDtIniTab  )            ) ,; // [09]
	AllTrim( DToS( dDtFinTab  )            ) ,; // [10]
	AllTrim( IIf( lChkFixo    , 'T', 'F' ) ) ,; // [11]
	AllTrim( DToS( dDtIniFixo )            ) ,; // [12]
	AllTrim( DToS( dDtFinFixo )            ) ,; // [13]
	AllTrim( IIf( lChkAdi     , 'T', 'F' ) ) ,; // [14]
	AllTrim( DToS( dDtIniAdi  )            ) ,; // [15]
	AllTrim( DToS( dDtFinAdi  )            ) ,; // [16]
	AllTrim( IIf( lChkExi     , 'T', 'F' ) ) ,; // [17]
	AllTrim( DToS( dDtIniExi  )            ) ,; // [18]
	AllTrim( DToS( dDtFinExi  )            ) ,; // [19]
	AllTrim( cSocio                        ) ,; // [20]
	AllTrim( cMoeda                        ) ,; // [21]
	AllTrim( cCliente                      ) ,; // [22]
	AllTrim( cLoja                         ) ,; // [23]
	AllTrim( cCasos                        ) ,; // [24]
	AllTrim( cGrpCli                       ) ,; // [25]
	AllTrim( cContratos                    ) ,; // [26]
	AllTrim( cExceto                       ) ,; // [27]
	AllTrim( cEscrit                       ) ,; // [28]
	AllTrim( cTipoDes                      ) ,; // [29]
	AllTrim( IIf( lChkPenden  , 'T', 'F' ) ) ,; // [30]
	AllTrim( IIf( lChkCobHora , 'T', 'F' ) ) ,; // [31]
	AllTrim( IIf( lChkCobFixo , 'T', 'F' ) ) ,; // [32]
	AllTrim( IIf( lChkCobNao  , 'T', 'F' ) ) ,; // [33]
	AllTrim( cTipoTS                       ) ,; // [34]
	AllTrim( cCbxSituac                    ) ,; // [35]
	AllTrim( cTipRel                       ) ,; // [36]
	AllTrim( cApagar                       ) ,; // [37]
	AllTrim( SuperGetMv( 'MV_JCONVDS',,1 ) ) ,; // [38]
	AllTrim( cTipo                         ) ,; // [39]
	AllTrim( DToS(dOriEmi)                 ) ,; // [40]
	AllTrim( SuperGetMv('MV_JMOENAC',,'01')) ,; // [41]
	AllTrim( SuperGetMv( 'MV_JCONVLT',,1 ) ) ,; // [42]
	AllTrim( cCPreFt                       ) ,; // [43]
	AllTrim( IIf( lChkTS      , 'T', 'F' ) ) ,; // [44]
	0 )

	If Empty(aResult) .OR. aResult[1] == 0
		lOk := .F.
		ApMsgStop( STR0071 ) //"Erro na execução procedure JUR201."
	EndIf

	/*
	CALLCRYS (rpt , params, options), onde:
	rpt = Nome do relatório, sem o caminho.
	params = Parâmetros do relatório, separados por vírgula ou ponto e vírgula. Caso seja marcado este parâmetro, serão desconsiderados os parâmetros marcados no SX1.
	options = Opções para não se mostrar a tela de configuração de impressão , no formato x;y;z;w ,onde:
	x = Impressão em Vídeo(1), Impressora(2), Impressora(3), Excel (4), Excel Tabular(5), PDF(6) e Texto (7) .
	y = Atualiza Dados  ou não(1)
	z = Número de Cópias, para exportação este valor sempre será 1.
	w =Título do Report, para exportação este será o nome do arquivo sem extensão.

	*/

	cCbxResult := AllTrim( Str( aScan( aCbxResult, cCbxResult ) ) )

	Do Case
		Case cCbxResult = '1'  //Impressora
			cOptions := '2'
		/*
		Case cCbxResult = '3' //PDF
			cOptions := '6'
		Case cCbxResult = '4' //Excel
			cOptions := '4'
		Case cCbxResult = '5' //Word
			cOptions := '8'
		*/
		Otherwise //Tela
			cOptions := '1'
	EndCase

	cOptions := cOptions + ';0;1;' + STR0052

	If lOk .AND. cCbxResult <> '3'
		lChkNaoImp := .F. //  Obs dos casos no relatório
		cParams    := 'X' + ';' + IIf( lChkNaoImp, 'N', 'S' )+';'+__CUSERID+';'+SuperGetMv('MV_JMOENAC',,'01' )+;
		';'+ IF(SuperGetMv('MV_JVINCTS ',,.T.), '1', '2') +';'  								  

		CallCrys( 'JU201', cParams, cOptions, .T. ) //"Relatorio de Faturamento"
	EndIf

	If lOK
		ApMsgInfo(STR0130) // "Pré-Fatura refeita com sucesso"	
	EndIf

EndIf
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J202ValNXG
Função utilizada para validar o percentual da NXG

@author Felipe Bonvicini Conti
@since 23/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202ValNXG(oStruc, lTudoOk)
Local lRet      := .T.
Local nTotal    := 0
Local nLines    := oStruc:GetQtdLine()
Local nLinDel   := 0
Local nFirstLin := 0
Local nX
Local aSaveLines  :=  FWSaveRows()
Default lTudoOk := .F.

	For nX := 1 To nLines
		oStruc:GoLine(nX)
		If oStruc:IsDeleted()
			nLinDel ++
		Else
			If Empty(nFirstLin)
				nFirstLin := nX	// Localiza a primeira linha nao deletada
			Endif	
		Endif
	Next
	
	// Soma total da porcentagem, apenas se houver linhas validas digitadas
	If Round(nLinDel,0) != Round(nLines,0) .And. ;
		( !Empty(oStruc:GetValue("NXG_CLIPG",nFirstLin)) .Or. !Empty(oStruc:GetValue("NXG_PERCEN",nFirstLin)) )
		For nX := 1 To nLines
			If !oStruc:IsDeleted(nX)
				nTotal += oStruc:GetValue("NXG_PERCEN", nX)
			Endif	
		Next

		If lTudoOk
			If Round(nTotal,2) <> 100
				lRet := .F.
				JurMsgErro( STR0111 ) //"Total da porcentagem deve ser igual a 100%"
			Endif
		Else
			If Round(nTotal,2) > 100
				lRet := .F.
				JurMsgErro( STR0112 ) //"Total da porcentagem não pode ser maior que 100%"
			Endif
		Endif
	Endif
FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202OPERA
Executa as opções: Retirar, WO, Transferir ou Débito em Excesso nos lançamentos

@author Jacques Alves Xavier
@since 23/03/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202OPERA(oView)
//Local oModel  := FWLoadModel( 'JURA202' )
Local oModel    := FwModelActive()
Local lAltera   := .F.
Local aParBox   := {}
Local aRetPar   := {}
Local nTipOpe   := 1

//Variaveis do WO de Time Sheet
Local aCodsTS   := {}
Local aPosiTS   := {}
Local cFiltroTS := ""
Local nContTS   := 0

//Variaveis do WO de Despesas
Local aCodsDS   := {}
Local aPosiDS   := {}
Local cFiltroDS := ""
Local nContDS   := 0

//Variaveis do WO de Tabelados
Local aCodsTB   := {}
Local aPosiTB   := {}
Local cFiltroTB := ""
Local nContTB   := 0

//Variaveis do WO de Exito
//Local aCodsEX   := {}
//Local aPosiEX   := {}
//Local cFiltroEX := ""
//Local nContEX   := 0

//Variaveis do WO de Adicional
//Local aCodsAD   := {}
//Local aPosiAD   := {}
//Local cFiltroAD := ""
//Local nContAD   := 0

//Variaveis do WO de Fixo
Local aCodsFX   := {}
Local aPosiFX   := {}
Local cFiltroFX := ""
Local nContFX   := 0

Local lRet      := .T.
Local lCancTmp  := .F.
Local cMsgWO    := 0
Local aPosTemp  := 0
Local nQtde     := 0
Local nNX1      := 0
Local nNX8      := 0
Local cObsWO    := ""
Local nQteNX8   := 0
Local oModelNX1 := oModel:GetModel( 'NX1DETAIL' )
Local oModelNX8 := oModel:GetModel( 'NX8DETAIL' )
Local oModelTmp

aAdd(aParBox,{3, STR0106, nTipOpe, {STR0107,STR0108,STR0109/*,STR0110*/}, 60, "", .F.}) //"Tipo de Operação"###"Retirar"###"WO"###"Transferir"###"Débito em excesso"

If !ParamBox(aParBox, STR0106, @aRetPar,,,,,,,, .F., .F.) //"Pesquisa Direta"
	Return Nil
EndIf

nTipOpe := aRetPar[1]

//Ponto de entrada para permitir a continuidade da operacao
If ExistBlock('JA202CTR') .And. !ExecBlock('JA202CTR',.F.,.F.,{ nTipOpe } )
	Return Nil
EndIf

// Marca todos os filhos ao selecionar o pai
JA202RET( oModel )
lAltera := JA202MARCA( oModel )

lCancTmp := lCancPre

If lAltera .And. MsgYesNo(STR0132, STR0133) // "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela!" e "ATENÇÃO"
	
	Do Case
		Case nTipOpe == 1 // Retirar
			
			If !lCancPre
				JA202RET( oModel )
				lRetira := .T.
			Else
				lRetira := .F.
			EndIf
			
		Case nTipOpe == 2 // WO
		
			lRetira := .F.
			
			cfiltroTS := "(1=2"
			cfiltroDS := "(1=2"
			cfiltroTB := "(1=2"
			//cFiltroEX := "(1=2"
			//cfiltroAD := "(1=2"
			cFiltroFX := "(1=2"
			For nNX8 := 1 To oModelNX8:GetQtdLine()
				oModelNX8:GoLine(nNX8)
				For nNX1 := 1 To oModelNX1:GetQtdLine()
					oModelNX1:GoLine(nNX1)

					// WO dos Time Sheets
					oModelTmp := oModel:GetModel('NUEDETAIL')
					aCodsTS   := JFindMdlM(oModelTmp, "FwFldGet('NUE_TKRET') == .T.", {"NUE_COD"})
					aPosTemp  := JFindMdlM(oModelTmp, "FwFldGet('NUE_TKRET') == .T.", {"POSICAO"})
					If !Empty(aCodsTS)
						AAdd(aPosiTS, {nNX8, nNX1, aPosTemp})
						For nQtde := 1 to len(aCodsTS)
							cFiltroTS += " .OR. NUE_COD == '" + aCodsTS[nQtde] + "'"
						Next
					EndIf

					// WO das Despesas
					oModelTmp := oModel:GetModel('NVYDETAIL')
					aCodsDS   := JFindMdlM(oModelTmp, "FwFldGet('NVY_TKRET') == .T.", {"NVY_COD"})
					aPosTemp  := JFindMdlM(oModelTmp, "FwFldGet('NVY_TKRET') == .T.", {"POSICAO"})
					If !Empty(aCodsDS)
						AAdd(aPosiDS, {nNX8, nNX1, aPosTemp})
						For nQtde := 1 to len(aCodsDS)
							cFiltroDS += " .OR. NVY_COD == '" + aCodsDS[nQtde] + "'"
						Next
					EndIf

					// WO dos Lançamentos Tabelados
					oModelTmp := oModel:GetModel('NV4DETAIL')
					aCodsTB   := JFindMdlM(oModelTmp, "FwFldGet('NV4_TKRET') == .T.", {"NV4_COD"})
					aPosTemp  := JFindMdlM(oModelTmp, "FwFldGet('NV4_TKRET') == .T.", {"POSICAO"})
					If !Empty(aCodsTB)
						AAdd(aPosiTB, {nNX8, nNX1, aPosTemp})
						For nQtde := 1 to len(aCodsTB)
							cFiltroTB += " .OR. NV4_COD == '" + aCodsTB[nQtde] + "'"
						Next
					EndIf

					// WO das Parcelas de Exito
					/*
					oModelTmp := oModel:GetModel('NUIDETAIL')
					aCodsEX   := JFindMdlM(oModelTmp, "FwFldGet('NV4_TKRET') == .T.", {"NUI_COD"})
					aPosTemp  := JFindMdlM(oModelTmp, "FwFldGet('NV4_TKRET') == .T.", {"POSICAO"})
					If !Empty(aCodsEX)
						AAdd(aPosiEX, {nNX8, nNX1, aPosTemp})
						For nQtde := 1 to len(aCodsEX)
							cFiltroEX += " .OR. NUI_COD == '" + aCodsEX[nQtde] + "'"
						Next
					EndIf
					*/
				
					nContTS += Len(aCodsTS)
					nContDS += Len(aCodsDS)
					nContTB += Len(aCodsTB)
					//nContEX += Len(aCodsEX)
					//nContAD += Len(aCodsAD)
					
				Next nNX1
				
				// WO dos Faturamento Fixo
				oModelTmp := oModel:GetModel('NT1DETAIL')
				aCodsFX   := JFindMdlM(oModelTmp, "FwFldGet('NT1_TKRET') == .T.", {"NT1_SEQUEN"})
				aPosTemp  := JFindMdlM(oModelTmp, "FwFldGet('NT1_TKRET') == .T.", {"POSICAO"})
				If !Empty(aCodsFX)
					AAdd(aPosiFX, {nNX8, 0, aPosTemp})
					For nQtde := 1 to len(aCodsFX)
						cFiltroFX += " .OR. NT1_SEQUEN == '" + aCodsFX[nQtde] + "'"
					Next
				EndIf

				nContFX += Len(aCodsFX)
				
			Next nNX8
			
			cFiltroTS += ")"
			cFiltroDS += ")"
			cFiltroTB += ")"
			//cFiltroEX += ")"
			//cFiltroAD += ")"
			cFiltroFX += ")"
			
			If ( nContTS + nContDS + nContTB + /*nContEX + */ nContFX ) == 0
				MsgAlert(STR0159,STR0166) //"WO não efetuado, nenhum lançamento foi selecionado."###"WO de Lançamentos"
				aPosiTS := {}
				aPosiDS := {}
				aPosiTB := {}
				//aPosiEX := {}
				aPosiFX := {}

				lCancPre := .F.
				lRet     := .F.
			Else
			
				cObsWO := JASelOpcao('NUF_OBSEMI')

				If Empty(cObsWO)
					MsgAlert(STR0158,STR0166) //"WO não efetuado."###"WO de Lançamentos"
					aPosiTS := {}
					aPosiDS := {}
					aPosiTB := {}
					//aPosiEX := {}
					aPosiFX := {}

					lCancPre := .F.
					lRet     := .F.
				Else
					nContTS := IIf(cFiltroTS != "(1=2)", JAWOLancto(1, cObsWO, cFiltroTS), 0)
					nContDS := IIf(cFiltroDS != "(1=2)", JAWOLancto(2, cObsWO, cFiltroDS), 0)
					nContTB := IIf(cFiltroTB != "(1=2)", JAWOLancto(3, cObsWO, cFiltroTB), 0)
					//nContEX := IIf(cFiltroEX != "(1=2)", JAWOLancto(4, cObsWO, cFiltroEX), 0)
					nContFX := IIf(cFiltroFX != "(1=2)", J202WOFixo(cObsWO, aPosiFX), 0)

					cMsgWO := STR0160 + CRLF //"Lançamentos enviados para WO:"
					cMsgWO += IIf( nContTS > 0 , AllTrim(Str(nContTS)) + STR0161 + CRLF , "") //" Time Sheet(s)"
					cMsgWO += IIf( nContDS > 0 , AllTrim(Str(nContDS)) + STR0162 + CRLF , "") //" Despesa(s)"
					cMsgWO += IIf( nContTB > 0 , AllTrim(Str(nContTB)) + STR0163 + CRLF , "") //" Lanc. Tabelado(s)"
					//cMsgWO += IIf( nContEX > 0 , AllTrim(Str(nContEX)) + STR0164 + CRLF , "") //" Parc. Êxito"
					cMsgWO += IIf( nContFX > 0 , AllTrim(Str(nContFX)) + STR0165 + CRLF , "") //" Parc. Fixo"

					MsgInfo(cMsgWO,STR0166) //"WO de Lançamentos"
				EndIf
			EndIf
			
		Case nTipOpe == 3 // Transferir
			
			JA202TRANS()
			
		Case nTipOpe == 4 // Débito em excesso
	EndCase
	
	If oModel:VldData()
		oModel:CommitData()
		
		If !lCancTmp
			IIf(!Empty(aPosiTS), JA202LMPEX( "NUE", oModel:getModel("NUEDETAIL"), "NUE_VALOR1", .F., .T., aPosiTS ), Nil )
			IIf(!Empty(aPosiTS), JA202LMPEX( "NUE", oModel:getModel("NUEDETAIL"), "NUE_CPREFT", .F., Nil, aPosiTS ), Nil )
			IIf(!Empty(aPosiDS), JA202LMPEX( "NVY", oModel:getModel("NVYDETAIL"), "NVY_CPREFT", .F., Nil, aPosiDS ), Nil )
			IIf(!Empty(aPosiTB), JA202LMPEX( "NV4", oModel:getModel("NV4DETAIL"), "NV4_CPREFT", .F., Nil, aPosiTB ), Nil )
			//IIf(!Empty(aPosiEX), JA202LMPEX( "NUI", oModel:getModel("NUIDETAIL"), "NUI_CPREFT", .F., Nil, aPosiEX ), Nil )
			IIf(!Empty(aPosiFX), JA202LMPEX( "NT1", oModel:getModel("NT1DETAIL"), "NT1_CPREFT", .F., Nil, aPosiFX ), Nil )
		EndIf
		
		Begin Transaction
		GravaGenerico(oModel:getModel("NUEDETAIL"))
		GravaGenerico(oModel:getModel("NVYDETAIL"))
		GravaGenerico(oModel:getModel("NV4DETAIL"))
		//GravaGenerico(oModel:getModel("NUIDETAIL"))
		//GravaGenerico(oModel:getModel("NT1DETAIL"))
		//	  		JA202LIB( oModel )
		End Transaction
		
		oModel:Deactivate()
		oModel:Activate()
		oView:Refresh()
		
		For nNX8 := 1 to oModelNX8:GetQtdLine()   //Contratos da pré
			oModelNX8:GoLine(nNX8)
			nQteNX8 := 0
			If FwFldGet('NX8_TKRET')
				nQteNX8 += 1
			EndIf
		Next
		If nQteNX8 == oModelNX8:GetQtdLine()
			RecLock('NX0', .F. )
			NX0->NX0_SITUAC := SIT_SUBSTITUIDA
			MsUnlock()
		Else
			If lRet
				RecLock('NX0', .F. )
				NX0->NX0_SITUAC := SIT_ALTERADA
				MsUnlock()
			EndIf
		EndIf
		
		If lRet
			JurMsgErro(STR0127) // "Operação concluída!"
		EndIf
	Else
		JurMsgErro( )//'Não foi possivel aplicar as alterações'
	EndIf
	
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202LMPEX
Remove vinculo de registro especifico

@author Daniel Magalhaes
@since 06/05/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202LMPEX( cAlias, oModel, cCampo, lDeletar, lNumerico, aPos )
Local aArea      := GetArea()
Local aAreaAlias := (cAlias)->(GetArea())
Local aDados     := {} //oModel:GetData()
Local nPos       := 0
Local nI         := 0
Local nY         := 0
Local oMaster    := FwModelActive()
Local oMasterNX1 := oMaster:GetModel( 'NX1DETAIL' )
Local oMasterNX8 := oMaster:GetModel( 'NX8DETAIL' )

Default lNumerico := .F.

For nI := 1 To Len( aPos )

	//Posicao no model NX8 - Contratos
	If aPos[nI][1] > 0
		oMasterNX8:GoLine( aPos[nI][1] )
	EndIf

	//Posicao no model NX1 - Casos
	If aPos[nI][2] > 0
		oMasterNX1:GoLine( aPos[nI][2] )
	EndIf

	For nY := 1 To Len( aPos[nI][3] )

		nPos := aPos[nI][3][nY]

		oModel:GoLine( nPos )
		aDados := oModel:GetData()

		If aDados[nPos][MODEL_GRID_ID] <> 0

			(cAlias)->( MsGoto( aDados[nPos][MODEL_GRID_ID] ) )

			RecLock(cAlias,.F.)
			If lDeletar
				(cAlias)->( dbDelete() )
			Else
				If lNumerico
					(cAlias)->( FieldPut( FieldPos( cCampo ), 0 ))
				Else
					(cAlias)->( FieldPut( FieldPos( cCampo ), ""))
				EndIf
			EndIF
			MsUnLock()

		EndIf
	
	Next nY

Next nI

(cAlias)->( RestArea( aAreaAlias ) )
RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202TRANS
Tela para informar o novo Cliente/Loja/Caso que irão os lançamentos selecionados

@author Jacques Alves Xavier
@since 24/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202TRANS()
Local oModel       := FWModelActive()
Local aArea        := GetArea()
Local aAreaNX0     := NX0->( GetArea() )
Local cCaso        := GETMV('MV_JCASO1') 
Local oGetGrup, oGetClie, oGetLoja, oGetCaso, oDlg
Local aSaveLines   := FWSaveRows( oModel )
Private cGetGrup	 := Criavar( 'NX0_CGRUPO' ) 
Private cGetClie	 := Criavar( 'NX0_CCLIEN' ) 
Private cGetLoja	 := Criavar( 'NX0_CLOJA' ) 
Private cGetCaso	 := Criavar( 'NX2_CCASO' )  

	DEFINE MSDIALOG oDlg TITLE STR0113 FROM 233,194 TO 333,675 PIXEL // "Transferir o(s) Lançamentos marcados para:"

	  oGetGrup := TJurPnlCampo():New(02,06,50,22,oDlg,STR0114,'NX0_CGRUPO',{|| },{|| cGetGrup := oGetGrup:Valor},,,,'ACY') //"Grupo"
		oGetGrup:oCampo:bValid := {|| JA202VLTRA('1', oGetGrup, oGetClie, oGetLoja, oGetCaso) }    

	  oGetClie := TJurPnlCampo():New(02,66,50,22,oDlg,STR0115,'NX0_CCLIEN',{|| },{|| cGetClie := oGetClie:Valor},,,,'SA1NX0') //"Cliente"

	  oGetLoja := TJurPnlCampo():New(02,126,50,22,oDlg,STR0116,'NX0_CLOJA',{|| },{|| cGetLoja := oGetLoja:Valor},,,,) //"Loja"
		oGetLoja:oCampo:bValid  := {|| JA202VLTRA('2', oGetGrup, oGetClie, oGetLoja, oGetCaso) }    

	  oGetCaso := TJurPnlCampo():New(02,186,50,22,oDlg,STR0117,'NX2_CCASO',{|| },{|| cGetCaso := oGetCaso:Valor},,,,'NVENX0') //"Caso"
		oGetCaso:oCampo:bValid  := {|| JA202VLTRA('3', oGetGrup, oGetClie, oGetLoja, oGetCaso) }    

  	@ 030,124 Button STR0077 Size 050,012 PIXEL OF oDlg  Action ( JA202ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso), oDlg:End() ) //"Ok"
  	@ 030,184 Button STR0024 Size 050,012 PIXEL OF oDlg  Action oDlg:End() //"Cancelar"
	
	ACTIVATE MSDIALOG oDlg CENTERED 

	RestArea( aAreaNX0 )
	RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA202F3
Rotina genérica para pesquisa de Cliente/Loja e Caso 

@Param   cTipo      Indica qual o tipo de pesquisa: 1 = Cliente e Loja / 2 = Caso
@Param   cGetGrup   Código do grupo para o filtro
@Param   cGetClie   Código do cliente para o filtro
@Param   cGetLoja   Código da loja para o filtro

@author Jacques Alves Xavier
@since 24/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202F3(cTipo)
Local cRet := "@#@#"

  If cTipo == '1'
    cRet := IIF(Empty(cGetGrup), "@#@#", "@#SA1->A1_GRPVEN == '" + cGetGrup + "'@#")
	Else	
		IF !Empty(cGetClie) .And. !Empty(cGetLoja)
		  cRet := "@#NVE->NVE_CCLIEN == '" + cGetClie + "' .And. NVE->NVE_lCLIEN == '" + cGetLoja + "'@#"
		EndIf  
  EndIf

Return cRet    

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA202VLTRA()
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso na tela de transferência

@Param    cTipo   Tipo da Ação: 1 = Grupo / 2 = Cliente/Loja / 3 = Caso

@author Jacques Alves Xavier
@since 25/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202VLTRA(cTipo, oGetGrup, oGetClie, oGetLoja, oGetCaso)
Local lRet  := .T.     
Local cCaso := GETMV('MV_JCASO1') 

  If cTipo == '1' .And. !Empty(oGetGrup:Valor)   
    lRet := ExistCPO( 'ACY', oGetGrup:Valor ) .Or. Vazio()
    If lRet  
      oGetClie:Limpar() // := Criavar( 'NX0_CCLIEN' ) 
      oGetLoja:Limpar() // := Criavar( 'NX0_CLOJA' ) 
      oGetCaso:Limpar() // := Criavar( 'NX2_CCASO' ) 
	  EndIf  
  EndIf

  If cTipo == '2' .And. !Empty(oGetClie:Valor) .And. !Empty(oGetLoja:Valor) 
		lRet := ExistCPO( 'SA1', oGetClie:Valor + oGetLoja:Valor) .Or. (Empty(oGetClie:Valor) .And. Empty(oGetLoja:Valor) )  
		If lRet
      		if !Empty(oGetGrup)
      		 	oGetGrup:Valor := Posicione('SA1',1,xFilial('SA1')+oGetClie:Valor+oGetLoja:Valor,'A1_GRPVEN')
		    EndIf
		EndIf
  EndIf   
  
  If cTipo == '3' .And. !Empty(oGetCaso:Valor)
    If cCaso == '1' .And. !Empty(oGetClie:Valor) .And. !Empty(oGetLoja:Valor) 
      lRet := ExistCPO( 'NVE', oGetClie:Valor + oGetLoja:Valor + oGetCaso:Valor)
    ElseIf cCaso == '2'
      lRet := ExistCPO( 'NVE', oGetCaso:Valor,3) 
      If lRet 
      	if !Empty(oGetGrup)
      		oGetGrup:Valor := Posicione('NVE',4,xFilial('NVE')+oGetCaso:Valor,'NVE_CGRPCL')
      	EndIf
      	oGetClie:Valor := Posicione('NVE',4,xFilial('NVE')+oGetCaso:Valor,'NVE_CCLIEN')
      	oGetLoja:Valor := Posicione('NVE',4,xFilial('NVE')+oGetCaso:Valor,'NVE_LCLIEN')
      EndIf	
    Else
      lRet := .F.
      oGetCaso:Limpar()   
      JurMsgErro(STR0118) // "Preencher corretamente as informações"
    EndIf 
  EndIf

Return lRet  

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA202ETL
Executa a transferência para o Cliente/Loja/Caso definido

@Param   cGetGrup   Código do grupo para a transferencia
@Param   cGetClie   Código do cliente para a transferencia
@Param   cGetLoja   Código da loja para a transferencia
@Param   cGetCaso   Código do Caso para a transferencia

@author Jacques Alves Xavier
@since 24/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202ETL(oGetGrup, oGetClie, oGetLoja, oGetCaso)
Local lRet       := .T.
Local oModel     := FwModelActive()
Local oModelNUE  := oModel:GetModel( 'NUEDETAIL' )
Local oModelNVY  := oModel:GetModel( 'NVYDETAIL' )
Local oModelNV4  := oModel:GetModel( 'NV4DETAIL' ) 
Local aSaveLines := FWSaveRows( oModel )
Local aCods      := {}  // Array com os lançamentos que serão transferidos (Time Sheet / Despesa / Tabelado)
Local aPreFat    := {}  // Array com as pre-faturas do caso
Local aTSNTrans  := {}  // Array com os Time Sheets não transferidos
Local aDPNTrans  := {}  // Array com as Despesas não transferidas
Local aLTNTrans  := {}  // Array com os Tabelados não transferidos
Local nCount1    := 0   
Local nCount2    := 0  
Local nCount3    := 0
Local lPermTS    := .F. // Verifica se o caso permite lançamento de Time Sheet
Local lPermDP    := .F. // Verifica se o caso permite lançamento de Despesa
Local lPermLT    := .F. // Verifica se o caso permite lançamento de Tabelado
Local lSituac    := .F. // Verifica a situação do caso   
Local dDataLan   := Date() 
Local aArea      := GetArea()  
Local aAreaNX0   := NX0->(GetArea())
Local aAreaNUE   := NUE->( GetArea() )
Local aAreaNVY   := NVY->( GetArea() )
Local aAreaNV4   := NV4->( GetArea() )
Local cMsgTS     := STR0119
Local cMsgDP     := STR0120
Local cMsgLT     := STR0121 
Local nTSNTrans  := 0                                                        
Local nDPNTrans  := 0
Local nLTNTrans  := 0  

  lPermTS := IIF(Posicione('NVE',2,xFilial('NVE')+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,'NVE_LANTS')  == '1', .T., .F.)
  lPermDP := IIF(Posicione('NVE',2,xFilial('NVE')+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,'NVE_LANDSP') == '1', .T., .F.)
  lPermLT := IIF(Posicione('NVE',2,xFilial('NVE')+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,'NVE_LANTAB') == '1', .T., .F.)
  lSituac := IIF(Posicione('NVE',2,xFilial('NVE')+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,'NVE_SITUAC') == '1', .T., .F.)

  aSaveLines := FWSaveRows( oModel )  
  // Transferência dos Time Sheets
  If lPermTS
    // Array com os Time Sheets marcados para transferir
	  aCods := JFindMdlM(oModel:GetModel('NUEDETAIL'),;
	                     "(FwFldGet('NUE_TKRET') == .T. .And. FwFldGet('NUE_CPREFT') == '"+FwFldGet('NX0_COD')+"')",;
	  									 {"NUE_COD"})
	
		If !Empty(aCods)
			For nCount1 := 1 To Len(aCods) 
        dDataLan := GetAdvFVal('NUE', 'NUE_DATATS', xFilial('NUE') + aCods[nCount1] ) // Data do lançamento
	      If !lSituac // Caso encerrado?
	        // Verifica se a data do lançamento está no período de dias para lançamento em caso encerrado
	        lRet := JRetDtEnc(Posicione ("NVE",2,xFilial("NVE")+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,"NVE_DTENCE") , ;
	        									SuperGetMV('MV_JLANC1',,0)) >= dDataLan  
	        If !lRet
            // Inserir no array dos lançamentos que não foram transferidos
    				aadd(aTSNTrans, { aCods[nCount1] } )
	        EndIf									
        EndIf

        If lRet 
          aPreFat := JA202VERPRE(oGetClie:Valor, oGetLoja:Valor, oGetCaso:Valor, dDataLan, 'TS') // Tem Pré-fatura
          If !Empty(aPreFat)
            For nCount2 :=1 To Len(aPreFat)
						  If aPreFat[nCount2][2] == '2'
								NX0->(dbSeek(xFilial('NX0') + aPreFat[nCount2][1]))
								RecLock('NX0',.F.)
								NX0->NX0_SITUAC := '3'
								MsUnlock() 
							Else 
							  lRet := .F.
		            // Inserir no array dos lançamentos que não foram transferidos
		    				aadd(aTSNTrans, { aCods[nCount1] } )
						  EndIf	  
            Next
          EndIf 
        EndIf
		      
	      If lRet
					For nCount3 := 1 to oModelNUE:GetQtdLine()
						oModelNUE:GoLine(nCount3)
						If FwFldGet('NUE_COD') == aCods[nCount1]							

							If ExistBlock('JA202TR')
								ExecBlock('JA202TR',.F.,.F.,{FwFldGet('NUE_CCLIEN'),FwFldGet('NUE_CLOJA'),FwFldGet('NUE_CCASO'),;
																						 oGetClie:Valor,oGetLoja:Valor,oGetCaso:Valor, FwFldGet('NUE_COD') } )
							EndIf
							oModelNUE:LoadValue( 'NUE_CGRPCL', oGetGrup:Valor )
							oModel:LoadValue( 'NUEDETAIL', 'NUE_CCLIEN', oGetClie:Valor )
							oModel:LoadValue( 'NUEDETAIL', 'NUE_CLOJA' , oGetLoja:Valor )
							oModel:LoadValue( 'NUEDETAIL', 'NUE_CCASO' , oGetCaso:Valor )
							oModel:LoadValue( 'NUEDETAIL', 'NUE_CPREFT', '' )

						EndIf
					Next  
  				aadd(aTSheets, { aCods[nCount1] } )
	      EndIf
			Next
		EndIF
  EndIf    
  
  // Transferência das Despesas
  If lPermDP
    // Array com as Despesas marcadas para transferir
	  aCods := JFindMdlM(oModel:GetModel('NVYDETAIL'),;
	                     "(FwFldGet('NVY_TKRET') == .T. .And. FwFldGet('NVY_CPREFT') == '"+FwFldGet('NX0_COD')+"')",;
	  									 {"NVY_COD"})
	
		If !Empty(aCods)
			For nCount1 := 1 To Len(aCods) 
        dDataLan := GetAdvFVal('NVY', 'NVY_DATA', xFilial('NVY') + aCods[nCount1] ) // Data do lançamento
	      If !lSituac // Caso encerrado?
	        // Verifica se a data do lançamento está no período de dias para lançamento em caso encerrado
	        lRet := JRetDtEnc(Posicione ("NVE",2,xFilial("NVE")+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,"NVE_DTENCE") , ;
	        									SuperGetMV('MV_JLANC1',,0)) >= dDataLan  
	        If !lRet
            // Inserir no array dos lançamentos que não foram transferidos
    				aadd(aDPNTrans, { aCods[nCount1] } )
	        EndIf									
        EndIf

        If lRet 
          aPreFat := JA202VERPRE(oGetClie:Valor, oGetLoja:Valor, oGetCaso:Valor, dDataLan, 'DP') // Tem Despesa
          If !Empty(aPreFat)
            For nCount2 :=1 To Len(aPreFat)
						  If aPreFat[nCount2][2] == '2'
								NX0->(dbSeek(xFilial('NX0') + aPreFat[nCount2][1]))
								RecLock('NX0',.F.)
								NX0->NX0_SITUAC := '3'
								MsUnlock() 
							Else 
							  lRet := .F.
		            // Inserir no array dos lançamentos que não foram transferidos
		    				aadd(aDPNTrans, { aCods[nCount1] } )
						  EndIf	  
            Next
          EndIf 
        EndIf

	      If lRet
					For nCount3 := 1 to oModelNVY:GetQtdLine()
						oModelNVY:GoLine(nCount3)
						If FwFldGet('NVY_COD') == aCods[nCount1]
							oModel:LoadValue( 'NVYDETAIL', 'NVY_CGRUPO', oGetGrup:Valor )
							oModel:LoadValue( 'NVYDETAIL', 'NVY_CCLIEN', oGetClie:Valor )
							oModel:LoadValue( 'NVYDETAIL', 'NVY_CLOJA' , oGetLoja:Valor )
							oModel:LoadValue( 'NVYDETAIL', 'NVY_CCASO' , oGetCaso:Valor )
							oModel:LoadValue( 'NVYDETAIL', 'NVY_CPREFT', '' )
						EndIf
					Next  
	      EndIf
			Next
		EndIF
  EndIf  

  // Transferência dos Lançamentos Tabelados
  If lPermLT
    // Array com os Tabelados marcados para transferir
	  aCods := JFindMdlM(oModel:GetModel('NV4DETAIL'),;
	                     "(FwFldGet('NV4_TKRET') == .T. .And. FwFldGet('NV4_CPREFT') == '"+FwFldGet('NX0_COD')+"')",;
	  									 {"NV4_COD"})
	
		If !Empty(aCods)
			For nCount1 := 1 To Len(aCods) 
        dDataLan := GetAdvFVal('NV4', 'NV4_DTLANC', xFilial('NV4') + aCods[nCount1] ) // Data do lançamento
	      If !lSituac // Caso encerrado?
	        // Verifica se a data do lançamento está no período de dias para lançamento em caso encerrado
	        lRet := JRetDtEnc(Posicione ("NVE",2,xFilial("NVE")+oGetClie:Valor+oGetLoja:Valor+oGetCaso:Valor,"NVE_DTENCE") , ;
	        									SuperGetMV('MV_JLANC1',,0)) >= dDataLan  
	        If !lRet
            // Inserir no array dos lançamentos que não foram transferidos
    				aadd(aLTNTrans, { aCods[nCount1] } )
	        EndIf									
        EndIf

        If lRet 
          aPreFat := JA202VERPRE(oGetClie:Valor, oGetLoja:Valor, oGetCaso:Valor, dDataLan, 'LT') // Tem Pré-fatura
          If !Empty(aPreFat)
            For nCount2 :=1 To Len(aPreFat)
						  If aPreFat[nCount2][2] == '2'
								NX0->(dbSeek(xFilial('NX0') + aPreFat[nCount2][1]))
								RecLock('NX0',.F.)
								NX0->NX0_SITUAC := '3'
								MsUnlock() 
							Else 
							  lRet := .F.
		            // Inserir no array dos lançamentos que não foram transferidos
		    				aadd(aLTNTrans, { aCods[nCount1] } )
						  EndIf	  
            Next
          EndIf 
        EndIf
		      
	      If lRet
					For nCount3 := 1 to oModelNV4:GetQtdLine()
						oModelNV4:GoLine(nCount3)
						If FwFldGet('NV4_COD') == aCods[nCount1]
							oModel:LoadValue( 'NV4DETAIL', 'NV4_CGRUPO', oGetGrup:Valor )
							oModel:LoadValue( 'NV4DETAIL', 'NV4_CCLIEN', oGetClie:Valor )
							oModel:LoadValue( 'NV4DETAIL', 'NV4_CLOJA' , oGetLoja:Valor )
							oModel:LoadValue( 'NV4DETAIL', 'NV4_CCASO' , oGetCaso:Valor )
							oModel:LoadValue( 'NV4DETAIL', 'NV4_CPREFT', '' )
						EndIf
					Next  
	      EndIf
			Next
		EndIF
  EndIf   

  If !Empty(aTSNTrans)  
    cMsgTS += CRLF 
    cMsgTS += aTSNTrans[1][1]
    For nTSNTrans := 2 To Len(aTSNTrans) 
      cMsgTS += ' , ' + aTSNTrans[nTSNTrans][1]
    Next
    ApMsgInfo( cMsgTS ) //"Time Sheets que não foram transferidos:" + Os códigos dos lançamentos não transferidos
  EndIf  

  If !Empty(aDPNTrans)  
    cMsgDP += CRLF 
    cMsgDP += aDPNTrans[1][1]
    For nDPNTrans := 2 To Len(aDPNTrans) 
      cMsgDP += ' , ' + aDPNTrans[nDPNTrans][1]
    Next
    ApMsgInfo( cMsgDP ) //"Despesas que não foram transferidas:" + Os códigos dos lançamentos não transferidos
  EndIf  

  If !Empty(aLTNTrans)  
    cMsgLT += CRLF 
    cMsgLT += aLTNTrans[1][1]
    For nLTNTrans := 2 To Len(aLTNTrans) 
      cMsgLT += ' , ' + aLTNTrans[nLTNTrans][1]
    Next
    ApMsgInfo( cMsgLT ) //"Lançamentos Tabelados que não foram transferidos:" + Os códigos dos lançamentos não transferidos
  EndIf   

  FWRestRows( aSaveLines )
  
	RestArea( aAreaNV4 )
	RestArea( aAreaNVY )
	RestArea( aAreaNUE )
	RestArea( aAreaNX0 )	
	RestArea( aArea )	

Return lRet  

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA202VERPRE
Rotina para validar se existe pré-fatura para o Caso

@Param   cCliente   Cliente a ser verificado
@Param   cLoja      Loja a ser verificada
@Param   cCaso      Caso a ser verificado
@Param   dData      Data do lançamento
@Param   cTipo      Indica o tipo do lançamento: TS = Time Sheet / DP = Despesa / LT = lançamento Tabelado     

@Return  aRet       Array com as pre-faturas

@author Jacques Alves Xavier
@since 26/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202VERPRE(cCliente, cLoja, cCaso, dData, cTipo)
Local	aRet := {}
Local cQuery  := ''
Local aArea    := GetArea()
Local cResQRY  := GetNextAlias()

		cQuery := "SELECT DISTINCT NX0.NX0_COD, NX0.NX0_SITUAC  "
		cQuery += "  FROM " + RetSqlName("NX0") + " NX0 "
		cQuery += " INNER JOIN " + RetSqlName("NX1") + " NX1 "
		cQuery += "    ON NX0.NX0_FILIAL = NX1.NX1_FILIAL "
		cQuery += "   AND NX0.NX0_COD = NX1.NX1_CPREFT "
		cQuery += " WHERE NX0.D_E_L_E_T_ = '' "
		cQuery += "   AND NX1.D_E_L_E_T_ = '' "
		cQuery += "   AND NX0.NX0_FILIAL = '" + xFilial( "NVE" ) +"' "
		cQuery += "   AND NX0.NX0_SITUAC IN ('2','4','5','6') "
		cQuery += "   AND NX1.NX1_CCLIEN = '"  + cCliente + "'"
		cQuery += "   AND NX1.NX1_CLOJA = '"  + cLoja + "'"
		cQuery += "   AND NX1.NX1_CCASO = '"  + cCaso + "'"  
		If cTipo = 'TS'
      cQuery += "   AND NX0.NX0_TS = '1' " 
  		cQuery += "   AND " + DtoS(dData) + " BETWEEN NX0.NX0_DINITS AND NX0.NX0_DFIMTS "
  	EndIf
		If cTipo = 'DP'
      cQuery += "   AND NX0.NX0_DESP = '1' " 
  		cQuery += "   AND " + DtoS(dData) + " BETWEEN NX0.NX0_DINIDP AND NX0.NX0_DFIMDP "
  	EndIf
		If cTipo = 'LT'
      cQuery += "   AND NX0.NX0_LANTAB = '1' " 
  		cQuery += "   AND " + DtoS(dData) + " BETWEEN NX0.NX0_DINITB AND NX0.NX0_DFIMTB "
  	EndIf
  		
		cQuery := ChangeQuery(cQuery)
				
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
	 	dbGoTop()
		while !(cResQRY)->(EOF())

			aadd(aRet, { (cResQRY)->NX0_COD, (cResQRY)->NX0_SITUAC } )

  		(cResQRY)->( dbSkip() )		
		EndDo

		dbSelectArea(cResQRY)
  	(cResQRY)->( dbcloseArea() )

	RestArea( aArea )	

Return aRet

Function SairTela()
	oDlg202:End()
Return

//-------------------------------------------------------------------
/*/ { Protheus.doc } J202F3NXA
Rotina para o F3 NXA1

@author Felipe Bonvicini Conti
@since 31/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202F3NXA()
Local cRet := "@#@#"
	
	IF ValType(cEscri) <> 'U'
	  cRet := "@#NXA->NXA_CESCR == '" + cEscri + "'" + " .And. NXA->NXA_SITUAC == '1' .And. NXA->NXA_TIPO == 'FT'" + "@#"
  EndIF

Return cRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J202F3NXA
Rotina para gravar as alterações de NUE, NVY e NV4

@author Jacques Alves Xavier
@since 10/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GravaGenerico(oObjeto)
Local aDados
Local aStruct
Local aTable
Local cAlias
Local nY,nX
aDados    := oObjeto:GetData()
aStruct   := oObjeto:oFormModelStruct:GetFields()
aTable	  := oObjeto:oFormModelStruct:GetTable()

If !Empty(aTable)
	cAlias := aTable[FORM_STRUCT_TABLE_ALIAS_ID]
	
	BEGIN TRANSACTION
	For nY := 1 To Len(aDados)
		If aDados[nY][MODEL_GRID_ID] > 0
			oObjeto:GoLine(nY)
			If !aDados[nY][MODEL_GRID_DELETE]
				(cAlias)->(MsGoto(aDados[nY][MODEL_GRID_ID]))
				RecLock(cAlias,.F.)
				For nX := 1 To Len(aStruct)
					If aDados[nY][MODEL_GRID_DATA][MODEL_GRIDLINE_UPDATE][nX] .Or. aDados[nY][MODEL_GRID_ID] == 0
						If (cAlias)->(FieldPos(aStruct[nX][MODEL_FIELD_IDFIELD])) > 0
							(cAlias)->(FieldPut(FieldPos(aStruct[nX][MODEL_FIELD_IDFIELD]),aDados[nY][MODEL_GRID_DATA][MODEL_GRIDLINE_VALUE][nX]))
						EndIf
					EndIf
				Next nX
				MsUnlock()
			Endif
		Endif
	Next nY
	END TRANSACTION
	
Endif

Return

//-------------------------------------------------------------------
/*/ { Protheus.doc } J202TKTDS
Função recursiva para adicionar a marca aos campos das tabelas.

@author Felipe Bonvicini Conti
@since 14/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202TKTDS(cTabela, lRecur, lMarca)
Local oModel := FwModelActive()
Local aSaveLines := FWSaveRows(oModel)
Local lRet       := .T.
Local cCampo     := cTabela+"_TKRET"
Local oGrid, nQtd, nI

Default lRecur := .F.
Default lMarca := .F.

	If IsInCallStack('JURA202')

		oGrid  := oModel:GetModel(cTabela+"DETAIL")
		If lRecur .And. !JMdlNewLine(oGrid) 

			nQtd   := oGrid:GetQtdLine()
			For nI := 1 to nQtd
				oGrid:GoLine(nI)
				If  !oGrid:CanUpdateLine()  
					oGrid:SetNoUpdateLine(.F.)				
				EndIF				
				If !oGrid:IsDeleted() .And. !oGrid:SetValue(cCampo, lMarca)
					JurMsgErro(STR0131 + cCampo) // "Não foi possivel atribuir valor via recursividade ao campo: "
					lRet := .F.
					Exit
				EndIF                     
				// oGrid:SetNoUpdateLine(.T.) 				
			Next

		EndIf
	
		Do Case
			Case cTabela == "NX8" // Contrato
				IIF(lRet, lRet := J202TKTDS("NT1", .T., FwFldGet(cCampo)), ) // Fixo
				IIF(lRet, lRet := J202TKTDS("NX1", .T., FwFldGet(cCampo)), ) // Casos
	
			Case cTabela == "NX1" // Casos
				IIF(lRet, lRet := J202TKTDS("NX2", .T., FwFldGet(cCampo)), ) // Profissionais
				IIF(lRet, lRet := J202TKTDS("NUE", .T., FwFldGet(cCampo)), ) // TS
				IIF(lRet, lRet := J202TKTDS("NVY", .T., FwFldGet(cCampo)), ) // Despesas
				IIF(lRet, lRet := J202TKTDS("NV4", .T., FwFldGet(cCampo)), ) // Lanc Tabelados
//				IIF(lRet, lRet := J202TKTDS("NUI", .T., FwFldGet(cCampo)), ) // Exito
	
			Case cTabela == "NX2" // Profissionais
//				IIF(lRet, lRet := J202TKTDS("NUE", .T., FwFldGet(cCampo)), ) // TS        
				IIF(lRet, lRet := J202TKLANC(FwFldGet(cCampo)), ) // TS        				
				IIF(lRet, lRet := J202TKTDS("NVY", .T., FwFldGet(cCampo)), ) // Despesas
				IIF(lRet, lRet := J202TKTDS("NV4", .T., FwFldGet(cCampo)), ) // Lanc Tabelados
	
		EndCase

	EndIF

	FWRestRows(aSaveLines)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLoadValue
Faz LoadValue de um campo com exibicao de mensagem em caso de erro

@author Felipe Bonvicini Conti
@since 16/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurLoadValue( oModel, cRef1, cRef2, xConteudo )
Local lRet := .T. 
Local lMuda:= .F.

Default oModel := FWModelActive()
Default cRef1  := ''
Default cRef2  := ''

	If lRet .AND. ValType(oModel) <> 'O'
		lRet := .F.
	EndIf
	
	If lRet .AND. Empty(cRef1)
		lRet := .F.
	EndIf  
	
	If lRet
		If oModel:ClassName()== 'FWFORMGRID' .And. !oModel:CanUpdateLine()
			oModel:SetNoUpdateLine(.F.)
			lMuda:= .T.
		EndIf
	EndIf   	
	
	If Empty(cRef2)
		lRet := oModel:LoadValue(cRef1, xConteudo)
	Else
		lRet := oModel:LoadValue(cRef1, cRef2, xConteudo)
	EndIf
    
	If lMuda	
		oModel:SetNoUpdateLine(.T.)
	EndIf
	
	If !lRet
		JurShowErro( oModel:GetModel():GetErrormessage() )
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202VSU5
Valida se o contato está ativo e a vinculacao do Contato com o Cliente

@author Juliana Iwayama Velho
@since01/09/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202VSU5()
Return JURCONTOK('SA1',M->NX0_CCONTA,xFilial("SA1")+M->NX0_CCLIEN+M->NX0_CLOJA,"SU5->U5_ATIVO=='1'")

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202VLMIN
Valida se a pre-fatura possui minuta emitida ao sofrer alteração na situação e cancela a minuta da pre-fatura

@author Jacques Alves Xavier
@since 21/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202VLMIN(cNumPre)
Local lRet     := .T.
Local cQuery   := ''
Local aArea    := GetArea()    
Local aAreaNXA := NXA->(GetArea())
Local cResQRY  := GetNextAlias()
Local aResult  := {}

	cQuery := "SELECT NXA.*  "
	cQuery += "  FROM " + RetSqlName("NXA") + " NXA "
	cQuery += " WHERE NXA.D_E_L_E_T_ = '' "
	cQuery += "   AND NXA.NXA_FILIAL = '" + xFilial( "NXA" ) +"' "
	cQuery += "   AND NXA_SITUAC = '1' "
	cQuery += "   AND NXA_TIPO   IN ('MP','MF') "
	cQuery += "   AND NXA_CPREFT = '"  + cNumPre + "'"
  		
	cQuery := ChangeQuery(cQuery)
			
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

 	dbGoTop()
	While !(cResQRY)->(EOF())
    If !Empty((cResQRY)->NXA_COD)  
    
      NXA->(dbGoTo((cResQRY)->R_E_C_N_O_))
      
			If (cResQRY)->NXA_TS == '1'
				JA204Cance(xFilial( 'NXA' ), (cResQRY)->NXA_COD, (cResQRY)->NXA_CESCR, 'TS', 'NW0', 'NUE', 'NW0_CTS', .T.)
			EndIf
			If (cResQRY)->NXA_DES == '1'
				JA204Cance(xFilial( 'NXA' ), (cResQRY)->NXA_COD, (cResQRY)->NXA_CESCR, 'DP', 'NVZ', 'NVY', 'NVZ_CDESP', .T.)
			EndIf
			If (cResQRY)->NXA_TAB == '1'
				JA204Cance(xFilial( 'NXA' ), (cResQRY)->NXA_COD, (cResQRY)->NXA_CESCR, 'LT', 'NW4', 'NV4', 'NW4_CLTAB', .T.)
			EndIf
			If (cResQRY)->NXA_FATADC == '1'
				JA204Cance(xFilial( 'NXA' ), (cResQRY)->NXA_COD, (cResQRY)->NXA_CESCR, 'FA', 'NWD', 'NVV', 'NWD_CFTADC', .T.)
			EndIf
/*			If (cResQRY)->NXA_EXITO == '1'
				JA204Cance(xFilial( 'NXA' ), (cResQRY)->NXA_COD, (cResQRY)->NXA_CESCR, 'ET', 'NWC', 'NUI', 'NWC_CEXITO', .T.)
			EndIf 	*/
			If (cResQRY)->NXA_FIXO == '1'
				JA204Cance(xFilial( 'NXA' ), (cResQRY)->NXA_COD, (cResQRY)->NXA_CESCR, 'FX', 'NWE', 'NT1', 'NWE_CFIXO', .T.)
			EndIf
		
			aResult := TCSPEXEC( xProcedures( 'JU203E' )             							,;
						 	      AllTrim(__CUSERID) 																		  ,; // [01]
								    'FT'                                                    ,; // [02]
								    AllTrim( DToS(Date())) 																	,; // [03]
								    AllTrim( IIf(SuperGetMv( 'MV_JUTFECH',,.F. ),'T','F') ) ,; // [04]
								    'FATCAN'                                                ,; // [05]
							 	    0)    	  																						     // [06]

			RecLock( 'NXA', .F. )

			NXA->NXA_TITGER  := ' '
			NXA->NXA_SITUAC  := '2'
			NXA->NXA_DTCANC  := SToD(aResult[1])
			NXA->NXA_USRCAN  := cUserName
			MsUnLock()
      
    EndIf
  	(cResQRY)->( dbSkip() )		
	End

	dbSelectArea(cResQRY)
 	(cResQRY)->( dbcloseArea() )

	RestArea(aAreaNXA)
	RestArea( aArea )	
  
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202UMTS
Verifica a quantidade de TS da Pre-Fatura

@author Felipe Bonvicini Conti
@since 28/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA202UMTS(oModel)
Local oModelNX8  := oModel:GetModel("NX8DETAIL")
Local oModelNX1  := oModel:GetModel("NX1DETAIL")
Local oModelNX2  := oModel:GetModel("NX2DETAIL")
Local oModelNUE  := oModel:GetModel("NUEDETAIL")
Local aSaveLines := FWSaveRows( oModel )
Local nQtd       := 0
Local nI         := 0
Local nY         := 0
Local nNX8       := 0

for nNX8 := 1 to oModelNX8:GetQtdLine()
	oModelNX8:GoLine(nNX8)
	For nI := 1 to oModelNX1:GetQtdLine()
		oModelNX1:GoLine(nI)
		If oModelNX1:GetValue("NX1_DESP") == '1' .Or. oModelNX1:GetValue("NX1_LANTAB") == '1'	
			nQtd := 0
			Exit
		Else
			if oModelNX1:GetValue("NX1_TS") == '1' .And. oModelNX1:GetValue("NX1_DESP") == '2' .And. oModelNX1:GetValue("NX1_LANTAB") == '2'
				For nY := 1 to oModelNX2:GetQtdLine()
					oModelNX2:GoLine(nI)
					
					IF !JMdlNewLine(oModelNUE)
						nQtd += oModelNUE:GetQtdLine()
					EndIf
					
				Next
			Else
				nQtd := 0
				Exit
			EndIF
		EndIF
	Next
Next

oModelNX8:GoLine(1)

FWRestRows(aSaveLines)

Return nQtd

//-------------------------------------------------------------------
/*/{Protheus.doc} J202VlPart
Verifica a se o valor de TS da pré é maior do que a soma dos 
valores de TS com participação de cliente.

@author Felipe Bonvicini Conti
@since 18/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202VlPart(oModel)
Local lRet       := .T.
Local nVlPart    := 0
Local oModelNX1  := oModel:GetModel("NX1DETAIL")
Local oModelNX2  := oModel:GetModel("NX2DETAIL")
Local aSaveLines := FWSaveRows(oModel)
Local nI, nY

For nI := 1 to oModelNX1:GetQtdLine()
	oModelNX1:GoLine(nI)

	For nY := 1 to oModelNX2:GetQtdLine()
		oModelNX2:GoLine(nY)
		nVlPart := nVlPart + FwFldGet("NX2_HFCLI") * FwFldGet("NX2_VALORH")
	Next nY

Next nI

If FwFldGet("NX0_VTS") > 0
	lRet := FwFldGet("NX0_VTS") >= nVlPart
EndIf

FWRestRows(aSaveLines)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202VlRat
Verifica a se a TS possui itens que podem ter seus valores alterados
conforme a atividade informada.             

@author Daniel Oliveira de Magalhaes
@since 12/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202VlRat(oModel,cCampo)
Local lRet       := .F.
Local nVlComPart := 0
Local nVlSemPart := 0
Local oModelNX1  := oModel:GetModel("NX1DETAIL")
Local oModelNUE  := oModel:GetModel("NUEDETAIL")
Local aSaveLines := FWSaveRows(oModel)
Local nNX1       := 0 //Posicionamento no Caso
Local nNUE       := 0 //Posicionamento no Time Sheet
Local nLineNX1   := oModelNX1:GetLine() //Contrato posicionado no momento
Local nNX1Ini    := 0 //Contrato Inicial
Local nNX1Fim    := 0 //Contrato Final

Default cCampo   := ""

If cCampo == "NX0_VTS"
	nNX1Ini := 1
	nNX1Fim := oModelNX1:GetQtdLine()
ElseIf cCampo == "NX8_VTS"
	nNX1Ini := nLineNX1
	nNX1Fim := nLineNX1
EndIf

If !Empty(cCampo)
	For nNX1 := nNX1Ini To nNX1Fim
		oModelNX1:GoLine(nNX1)

		//Ignora Casos que nao possuem TSs
		If !oModelNX1:GetValue( "NX1_TS" ) == '1'
			Loop
		EndIf
		For nNUE := 1 to oModelNUE:GetQtdLine()
			oModelNUE:GoLine(nNUE)

			If JA202TEMPO( .F., oModelNUE:GetValue("NUE_CATIVI"))
				lRet := .T.
				nVlSemPart += oModelNUE:GetValue("NUE_VALOR")
			Else
				nVlComPart += oModelNUE:GetValue("NUE_VALOR")
			EndIf

		Next nNUE
	Next nNX1
EndIf

FWRestRows(aSaveLines)

Return {lRet,nVlComPart,nVlSemPart}


//-------------------------------------------------------------------
/*/ { Protheus.doc } J202TKLANC
Função para marcar os times sheets do participante

@author Juliana Iwayama Velho
@since 27/04/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202TKLANC(lMarca)
Local oModel     := FwModelActive()
Local oGrid      := oModel:GetModel("NUEDETAIL")
Local aSaveLines := FWSaveRows(oModel)
Local lRet       := .T.
Local nQtd       := oGrid:GetQtdLine()
Local nI

If IsInCallStack('JURA202')
	
	If FwFldGet('NX2_TKRET') .And. !JMdlNewLine(oGrid)
		For nI := 1 to nQtd
			oGrid:GoLine(nI)
			If  !oGrid:CanUpdateLine()
				oGrid:SetNoUpdateLine(.F.)
			EndIF
			If !oGrid:IsDeleted() .And. FwFldGet('NX2_CPART') =  oGrid:GetValue('NUE_CPART1') .And. !oGrid:SetValue('NUE_TKRET', lMarca)
				JurMsgErro(STR0131 + 'NUE_TKRET') // "Não foi possivel atribuir valor via recursividade ao campo: "
				lRet := .F.
				Exit
			EndIF
		Next
		
	EndIf
	
EndIF

FWRestRows(aSaveLines)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202Anexo

@author Felipe Bonvicini Conti
@since 29/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202Anexo(oBotao)
Local oMenuAnexo
Local oMenuItem	 := {}

	oMenu := MenuBegin(,,,, .T.,,oBotao, )
	aAdd( oMenuItem, MenuAddItem( STR0146 ,,, .T.,,,, oMenuAnexo, ;
																{ || IF(!Empty(FwFldGet("NX8_CCONTR")), JURANEXDOC("NT0","NX8DETAIL","","NX8_CCONTR"), ) },,,,, { || .T. } ) ) // "Cotnrato ""Anexos"
	MenuEnd()
	
	oMenu:Activate( 10, 10, oBotao )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J202Marcar

@author Felipe Bonvicini Conti
@since 04/05/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J202Marcar(oView, oBotao)
Local oMenuAnexo
Local oMenuItem	 := {}

	oMenu := MenuBegin(,,,, .T.,,oBotao, )
		aAdd( oMenuItem, MenuAddItem( STR0003 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, "NX8DETAIL", "NX8_TKRET") },,,,, { || .T. } ) ) // "Contrato"
		aAdd( oMenuItem, MenuAddItem( STR0029 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NT1DETAIL', "NT1_TKRET") },,,,, { || .T. } ) ) // "Fixo"
		aAdd( oMenuItem, MenuAddItem( STR0004 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NX1DETAIL', "NX1_TKRET") },,,,, { || .T. } ) ) // "Casos"
		aAdd( oMenuItem, MenuAddItem( STR0030 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NX2DETAIL', "NX2_TKRET") },,,,, { || .T. } ) ) // "Profissionais"
		aAdd( oMenuItem, MenuAddItem( STR0008 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NUEDETAIL', "NUE_TKRET") },,,,, { || .T. } ) ) // "Time-Sheet"
		aAdd( oMenuItem, MenuAddItem( STR0009 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NVYDETAIL', "NVY_TKRET") },,,,, { || .T. } ) ) // "Despesas"
		aAdd( oMenuItem, MenuAddItem( STR0010 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NV4DETAIL', "NV4_TKRET") },,,,, { || .T. } ) ) // "Lanc.Tabelado"
//		aAdd( oMenuItem, MenuAddItem( STR0031 ,,, .T.,,,, oMenuAnexo, { || J202MarcALL(oView, 'NUIDETAIL', "NUI_TKRET") },,,,, { || .T. } ) ) // "Exito"
	MenuEnd()

	oMenu:Activate( 10, 10, oBotao )

Return Nil

Static Function J202MarcALL(oView, cDetail, cCpoMrk)
Local oModel   := oView:GetModel():GetModel( cDetail )
Local nQtd     := oModel:GetQtdLine()
Local nSavLine := oModel:GetLine()
Local aDados   := {}
Local nI

	If nQtd == 1
		oModel:GoLine(1)
		aDados := oModel:GetData()
		
		If !JMdlNewLine(oModel) .And. !oModel:CanUpdateLine()
			oModel:SetNoUpdateLine(.F.)
		EndIf
		
		If !oModel:IsUpdated()  .AND. aDados[1][MODEL_GRID_ID] == 0
			Return NIL
		EndIf
	EndIf
	
	For nI := 1 To nQtd
		oModel:GoLine(nI)
		
		If !JMdlNewLine(oModel) .And. !oModel:CanUpdateLine()
			oModel:SetNoUpdateLine(.F.)
		EndIf
		
		If oModel:CanUpdateLine()
			JurSetValue( oModel, cCpoMrk,, !FwFldGet(cCpoMrk) )
		EndIf
	Next
	
	oModel:GoLine(nSavLine)

	oView:Refresh()

Return Nil

Function J202RefPre()
	Processa( {|| JA202REFAZ()}, STR0147, STR0148, .F. ) //"Aguarde..." ### "Refazendo a Pré-Fatura"
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J202FltCs
Tela de paramentros para fazer filtro por caso. 

@oModel		Estrutura da tela de operações de pré-fatura que sofre ação do filtro 

@author Luciano Pereira dos Santos
@since 12/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function J202FltCs(oModel)
Local aArea      	:= GetArea()
Local aAreaNX0     	:= NX0->( GetArea() )
Local oGetGrup      := Nil
Local oGetClie      := Nil
Local oGetLoja		:= Nil
Local oGetCaso		:= Nil
Local oCanSub		:= Nil
Local oDlg			:= Nil
Local lCancSub   	:= .F.
Local lRet			:= .T.
Local cFiltro 		:= "NX0_SITUAC <> '1'"
Private cGetGrup	:= Criavar( 'NX0_CGRUPO' ) 
Private cGetClie	:= Criavar( 'NX0_CCLIEN' ) 
Private cGetLoja	:= Criavar( 'NX0_CLOJA' ) 
Private cGetCaso	:= Criavar( 'NX2_CCASO' )

oModel:SetFilterDefault( cFiltro )

DEFINE MSDIALOG oDlg TITLE STR0153 FROM 0,0 TO 180,360 PIXEL // "Pesquisa por caso"

	oGetClie := TJurPnlCampo():New(05,05,60,22,oDlg,STR0115,'NX0_CCLIEN',{|| },{|| cGetClie := oGetClie:Valor},,,,'SA1NX0') //"Cliente"

	oGetLoja := TJurPnlCampo():New(05,75,25,22,oDlg,STR0116,'NX0_CLOJA',{|| },{|| cGetLoja := oGetLoja:Valor},,,,) //"Loja"
	oGetLoja:oCampo:bValid  := {|| JA202VLTRA('2', oGetGrup, oGetClie, oGetLoja, oGetCaso) }    

	oGetCaso := TJurPnlCampo():New(05,115,60,22,oDlg,STR0117,'NX2_CCASO',{|| },{|| cGetCaso := oGetCaso:Valor},,,,'NVENX0') //"Caso"
	oGetCaso:oCampo:bValid  := {|| JA202VLTRA('3', oGetGrup, oGetClie, oGetLoja, oGetCaso) }
		
	@ 40, 05 CheckBox oCanSub Var lCancSub Prompt STR0154 Size 180, 008 Pixel Of oDlg //"Exibir somente pré-faturas cancelas e substituidas."

  	@ 070,60 Button STR0077 Size 050,012 PIXEL OF oDlg  Action ( lRet := (J202GetFlt(oModel,oGetClie, oGetLoja, oGetCaso,lCancSub)), IIf(lRet == .T.,Odlg:End(),.F.) ) //"Ok"
  	@ 070,125 Button STR0024 Size 050,012 PIXEL OF oDlg  Action (oModel:SetFilterDefault(cFiltro), oDlg:End()) //"Cancelar"
	
ACTIVATE MSDIALOG oDlg CENTERED 

	RestArea( aAreaNX0 )      
	RestArea( aArea )

return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} 202GetFlt()
função que devolve o filtro para a dialog de pesquisa de casos. 


@Param oModel		Estrutura da tela de operações de pré-fatura que sofre ação do filtro 
@Param oGetClie		Objeto contendo o método "valor" com Código do cliente
@Param oGetLoja		Objeto contendo o método "valor" com Código da loja
@Param oGetCaso		Objeto contendo o método "valor" com Código do Caso
@Param lCanSub		filtro de situação de pré-fatura

@Return    @lret retono com exito ou fracaço ao realizar o filtro.

@author Luciano Pereira dos Santos
@since 13/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function J202GetFlt(oModel,oGetClie, oGetLoja, oGetCaso,lCancSub)
Local cCaso     := SuperGetMV("MV_JCASO1",, "1")
Local aArea     := GetArea()
Local cQuery 	:= " "
Local cQryRes   := GetNextAlias()
Local cRet		:= ""
Local lRet 		:= .T.
Local cFiltro 	:= "NX0_SITUAC <> '1'"

Default lCancSub := .F.

If Empty(oGetCaso:Valor)
	JurMsgErro(STR0118) // "Preencher corretamente as informações"
	lRet := .F.
EndIf

If (lRet)
	If  cCaso == "1" .and. (Empty(oGetClie:Valor) .And. Empty(oGetLoja:Valor))
		lRet := .F.
	EndIf
EndIf

If (lRet)
	
	cQuery := " SELECT NX0.NX0_COD FROM " + RetSqlName("NX0") + " NX0, "+CRLF
	cQuery += " 	"+ RetSqlName("NX1") + " NX1  "+CRLF
	cQuery += " 	WHERE NX0_FILIAL = '" + xFilial("NX0") + "' "+CRLF
	cQuery += " 	AND NX1_FILIAL = '" + xFilial("NX0") + "' "+CRLF
	cQuery += " 	AND NX0.NX0_COD=NX1.NX1_CPREFT "+CRLF
	if !(lCancSub)
		cQuery += " 	AND NX0.NX0_SITUAC IN ('2','3','5','6') "+CRLF
	Else
		cQuery += " 	AND NX0.NX0_SITUAC IN ('7','8') "+CRLF
	EndIf
	If !Empty(oGetClie:Valor) .And. !Empty(oGetLoja:Valor)
		cQuery += " 	AND NX1.NX1_CCLIEN = '"+oGetClie:Valor+ "' "+CRLF
		cQuery += " 	AND NX1.NX1_CLOJA = '"+oGetLoja:Valor+ "' "+CRLF
	EndIf
	cQuery += " 	AND NX1.NX1_CCASO = '"+oGetCaso:Valor+"' "+CRLF
	cQuery += " 	AND NX1.D_E_L_E_T_ = '' "+CRLF
	cQuery += " 	AND NX0.D_E_L_E_T_ = '' "+CRLF
	
	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
	While !(cQryRes)->( EOF() )  .and. len(cRet) < (2000 - (len("NX0_COD=='"+(cQryRes)->NX0_COD+"'"))) // proteção para não estourar o limite do filtro
		cRet += "NX0_COD=='"+(cQryRes)->NX0_COD+"'"+".Or."
		(cQryRes)->( dbSkip() )
	EndDo
	
	(cQryRes)->( DbCloseArea() )
	
	if len(cRet)> 0
		cRet := Substr(cRet,1,len(cRet)-len(".Or."))
		oModel:SetFilterDefault( cRet )
	ELse
		JurMsgErro(STR0155) // "Não foram encontradas pré-faturas para o caso informado!"
		oModel:SetFilterDefault( cFiltro )
		lRet := .F.
	EndIf
	
EndIf

RestArea( aArea )
return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GravLanc()
Grava no respectivo model os novo lançamentos.

@Return    @lret retono: .T. - Efetuou os lançamentos; .F. - não efetuou os lançamentos

@author Luciano Pereira dos Santos
@since 19/07/2011
@version 1.0

//-------------------------------------------------------------------
*/

Static Function GravLanc()
Local nY		 := 0
Local nX		 := 0
Local aStruct	 := {}
Local aCampos	 := {}	
Local lRet		 := .T.
Local cAlias	 := ""

If Len(aLancDiv) > 0

	ProcRegua(Len(aLancDiv))

	For nY := 1 To Len(aLancDiv)
		aCampos := aLancDiv[nY]
		
		IncProc()
		cAlias := substr((aCampos[1][1]),1,3)

		If RecLock((cAlias),.T.)
			For nX := 1 To Len( aCampos )
				&(cAlias+"->"+aCampos[nX][1])  := aCampos[nX][2]
			Next nX
			MsUnlock()
		Else
			lRet := .F.
		EndIf
	Next nY

EndIf

Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J202WOFixo
Envia as parcelas de Fixo para WO

@Return nCountWO

@author Daniel Magalhaes
@since 20/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202WOFixo(cObs, aPos)
Local aArea      := GetArea()
Local aAreaNT1   := NT1->(GetArea())
Local nPos       := 0
Local nI         := 0
Local nY         := 0
Local oMaster    := FwModelActive()
Local oMasterNX1 := oMaster:GetModel( 'NX1DETAIL' )
Local oMasterNX8 := oMaster:GetModel( 'NX8DETAIL' )
Local oMasterNT1 := oMaster:GetModel( 'NT1DETAIL' )
Local nCountWO   := 0

For nI := 1 To Len( aPos )

	//Posicao no model NX8 - Contratos
	If aPos[nI][1] > 0
		oMasterNX8:GoLine( aPos[nI][1] )
	EndIf

	//Posicao no model NX1 - Casos
	If aPos[nI][2] > 0
		oMasterNX1:GoLine( aPos[nI][2] )
	EndIf

	For nY := 1 To Len( aPos[nI][3] )

		nPos := aPos[nI][3][nY]

		oMasterNT1:GoLine( nPos )
		
		nCountWO += J96WOFixo(oMaster, cObs, .T.)
	
	Next nY

Next nI

NT1->( RestArea( aAreaNT1 ) )
RestArea( aArea )

Return nCountWO

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202FwCan
Avalia as condicoes de cancelamento do formulario

@Return Nil

@author Daniel Magalhaes
@since 20/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202FwCan(oObj)
//Local oModelNX0 := oObj:GetModel("NX0MASTER")
//Local cCodPreFt := oModelNX0:GetValue("NX0_COD")

nValOld_DGT := Nil
aValOld_DGT := Nil
lCancPre    := .F.

FWFormCancel(oObj)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202W
Condicoes do Modo de edicao dos campos (X3_WHEN) da tabela NX0

@Return lRet

@author Daniel Magalhaes
@since 26/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202W( cCampo )
Local lRet := .T.

Do Case
	Case cCampo == "NX0_DESCH"
		lRet := ( Empty(FwFldGet("NX0_PDESCH")) .And. Empty(FwFldGet("NX0_ACRESH")) .And. Empty(FwFldGet("NX0_PACREH")) )
		
	Case cCampo == "NX0_PDESCH"
		lRet := ( Empty(FwFldGet("NX0_DESCH")) .And. Empty(FwFldGet("NX0_ACRESH")) .And. Empty(FwFldGet("NX0_PACREH")) )
		
	Case cCampo == "NX0_ACRESH"	
		lRet := ( Empty(FwFldGet("NX0_DESCH")) .And. Empty(FwFldGet("NX0_PDESCH")) .And. Empty(FwFldGet("NX0_PACREH")) )
		
	Case cCampo == "NX0_PACREH"	
		lRet := ( Empty(FwFldGet("NX0_DESCH")) .And. Empty(FwFldGet("NX0_PDESCH")) .And. Empty(FwFldGet("NX0_ACRESH")) )
		
	//Case cCampo == "NX0_VFATH2"
		//lRet := ( IsInCallStack("J202DSCACR") )
EndCase

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202DSCACR
Valida os campos de Desconto/Acrescimo no valor de honorarios
(NX0_DESCH, NX0_PDESCH, NX0_ACRESH, NX0_PACREH)

e atualiza o campo de Valor de Honorarios com Desconto/Acrescimo
(NX0_VFATH2)


@Return lRet
.T. - valido
.F. - invalido
Conforme regra de que o valor de desconto nao pode ser maior que
o valor de honorarios e o percentual de desconto nao pode ser
superior a 100%

@author Daniel Magalhaes
@since 26/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202DscAcr( cCampo )
Local nVlCampo  := FwFldGet( cCampo )
Local nVlHonor  := FwFldGet("NX0_VLFATH") //Valor dos honorarios
Local nVlHAjust := 0
Local nVlPercen := 0
Local lRet      := .T.

Do Case
	Case cCampo == "NX0_DESCH"
		lRet := ( Empty(FwFldGet("NX0_PDESCH")) .And. Empty(FwFldGet("NX0_ACRESH")) .And. Empty(FwFldGet("NX0_PACREH")) )
		lRet := lRet .And. nVlCampo <= nVlHonor
		
		If lRet
			nVlHAjust := nVlHonor - nVlCampo
			//lRet := oModelNX0:SetValue( "NX0_VFATH2", nVlHAjust )
		EndIf
			
		
	Case cCampo == "NX0_PDESCH"
		lRet := ( Empty(FwFldGet("NX0_DESCH")) .And. Empty(FwFldGet("NX0_ACRESH")) .And. Empty(FwFldGet("NX0_PACREH")) )
		lRet := lRet .And. nVlCampo <= 100.00
		
		If lRet
			nVlPercen := nVlHonor * (nVlCampo / 100.00)
			nVlHAjust := nVlHonor - nVlPercen
			//lRet := oModelNX0:SetValue( "NX0_VFATH2", nVlHAjust )
		EndIf
		
	Case cCampo == "NX0_ACRESH"	
		lRet := ( Empty(FwFldGet("NX0_DESCH")) .And. Empty(FwFldGet("NX0_PDESCH")) .And. Empty(FwFldGet("NX0_PACREH")) )
		
		If lRet
			nVlHAjust := nVlHonor + nVlCampo
			//lRet := oModelNX0:SetValue( "NX0_VFATH2", nVlHAjust )
		EndIf
		
	Case cCampo == "NX0_PACREH"	
		lRet := ( Empty(FwFldGet("NX0_DESCH")) .And. Empty(FwFldGet("NX0_PDESCH")) .And. Empty(FwFldGet("NX0_ACRESH")) )
		
		If lRet
			nVlPercen := nVlHonor * (nVlCampo / 100.00)
			nVlHAjust := nVlHonor + nVlPercen
			//lRet := oModelNX0:SetValue( "NX0_VFATH2", nVlHAjust )
		EndIf

	/*
	Case cCampo == "NX0_VFATH2"
		If !Empty(FwFldGet("NX0_DESCH")) .Or. !Empty(FwFldGet("NX0_PDESCH"))
			lRet := ( nVlCampo <= nVlHonor )
		ElseIf !Empty(FwFldGet("NX0_ACRESH")) .Or. !Empty(FwFldGet("NX0_PACREH"))
			lRet := ( nVlCampo >= nVlHonor )
		Else
			lRet := .T.
		EndIf
	*/

EndCase

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J202PVL3
Regua de processamento para a função JA202VAL3

@Return lRet

@author Luciano Pereira dos Santos
@since 29/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function J202PVAL3(cCampo)
Local lRet := .T.
	Processa({||  lRet := JA202VAL3(cCampo) },STR0147, STR0167) // "Aguarde..." ### Atualizando lançamentos... 
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202W
Regua de processamento para a função JA202VAL2

@Return lRet

@author Luciano Pereira dos Santos
@since 29/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202PVAL2(cCampo)
Local lRet := .T.
	Processa({||  lRet := JA202VAL2(cCampo) },STR0147, STR0167) // "Aguarde..." ### Atualizando lançamentos... 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J202VALCON
Validação do contato por cliente/loja pagador

@author Jacques Alves Xavier
@since 02/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J202VALCON()
Return JURCONTOK('SA1',FwFldGet("NXG_CCONT"),xFilial("SA1")+FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG"),"SU5->U5_ATIVO=='1'")