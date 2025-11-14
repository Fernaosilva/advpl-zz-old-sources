#INCLUDE "JURA148.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE CAMPOS_TABELA    1
#DEFINE CAMPOS_ADICIONAR 2
#DEFINE CAMPOS_REMOVER   3
#DEFINE CAMPOS_ORDEM     4


Static aParticip     := {} // Vetor com a soma do parcentual das participações para validar com a originação

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA148
Clientes

@author David Gonçalves Fernandes
@since 30/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA148()
Local oBrowse
Private  A1_USADDA := ""
private AGETS

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "SA1" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "SA1" )
JurSetBSize( oBrowse )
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

@author David Gonçalves Fernandes
@since 30/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA148", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA148", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA148", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA148", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Clientes

@author David Gonçalves Fernandes
@since 30/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA148" )
Local lHstPartic	:= SuperGetMV( 'MV_JURHS3',, .T. )
Local oStructSA1	:= FWFormStruct( 2, "SA1" ) //Clientes
Local oStructNUH	:= FWFormStruct( 2, "NUH" ) //Dados Cliente - Jurídico
Local oStructNUB	:= FWFormStruct( 2, "NUB" ) //Ativ. Não cobráveis
Local oStructNUC	:= FWFormStruct( 2, "NUC" ) //Desp. Não cobráveis
Local oStructNUA	:= FWFormStruct( 2, "NUA" ) //Relatórios
Local oStructNU9	:= FWFormStruct( 2, "NU9" ) //Participação do cliente
Local oStructNUD	:= FWFormStruct( 2, "NUD" ) //Hist. Participação Cliente
Local oStructAC8	:= FWFormStruct( 2, "AC8" ) //Contatos
Local oStructNZB	:= FWFormStruct( 2, "NZB" ) //Tipos de Serviços Correspondentes
Local aCampos		:= {}
Local lJA148FLDS	:= ExistBlock('JA148FLDS')
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nPos			:= 0
Local aX			:= {}

oStructNUH:RemoveField("NUH_COD")
oStructNUH:RemoveField("NUH_LOJA")
oStructNUH:RemoveField("NUH_CPART")
oStructNUB:RemoveField("NUB_CCLIEN")
oStructNUB:RemoveField("NUB_CLOJA")
oStructNUC:RemoveField("NUC_CCLIEN")
oStructNUC:RemoveField("NUC_CLOJA")
oStructNUA:RemoveField("NUA_CCLIEN")
oStructNUA:RemoveField("NUA_CLOJA")
oStructNU9:RemoveField("NU9_CCLIEN")
oStructNU9:RemoveField("NU9_CLOJA")
oStructNU9:RemoveField("NU9_CPART")
if lHstPartic
	oStructNUD:RemoveField("NUD_CCLIEN")
	oStructNUD:RemoveField("NUD_CLOJA")
	oStructNUD:RemoveField("NUD_CPART")
	oStructNUD:RemoveField("NUD_COD")
EndIf
oStructAC8:RemoveField( "AC8_ENTIDA" )
oStructAC8:RemoveField( "AC8_CODENT" )
oStructNZB:RemoveField("NZB_CCLIEN")
oStructNZB:RemoveField("NZB_LCLIEN")




JurSetAgrp( 'SA1',, oStructSA1 )
JurSetAgrp( 'NUH',, oStructNUH )

//--------------------------------------------------------------------
//PE - Manipulacao dos campos
//--------------------------------------------------------------------
If lJA148FLDS

	aCampos := ExecBlock('JA148FLDS',.F.,.F.)

	If ValType( aCampos ) == 'A'

		For nX := 1 To Len( aCampos )
			For nY := Len( aCampos[nX] ) + 1 To 4
				aAdd( aCampos[nX], {} )
			Next

			If     aCampos[nX][2] == NIL
				aCampos[nX][2]  := {}
			ElseIf aCampos[nX][3] == NIL
				aCampos[nX][3]  := {}
			ElseIf aCampos[nX][4] == NIL
				aCampos[nX][4]  := {}
			EndIf

		Next

		aStructs := { ;
		{ 'SA1', oStructSA1, 'SA1MASTER' },;
		{ 'NUH', oStructNUH, 'NUHMASTER' },;
		{ 'NUB', oStructNUB, 'NUBDETAIL' },;
		{ 'NUC', oStructNUC, 'NUCDETAIL' },;
		{ 'NUA', oStructNUA, 'NUADETAIL' },;
		{ 'NU9', oStructNU9, 'NU9DETAIL' },;
		{ 'NUD', oStructNUD, 'NUDDETAIL' },;
		{ 'AC8', oStructAC8, 'AC8DETAIL' },;
		{ 'NZB', oStructNZB, 'NZBDETAIL' }}

		For nZ := 1 To Len( aStructs )

			If ( nPos := aScan( aCampos, { |aX| aX[CAMPOS_TABELA] == aStructs[nZ][1] } ) ) > 0

				//Adiciona Campos
				If Len( aCampos[nPos][CAMPOS_ADICIONAR] ) > 0

					aRelation := oModel:GetModel( aStructs[nZ][3] ):GetRelation()

					For nX := 1 To Len( aCampos[nPos][CAMPOS_ADICIONAR] )

						If !aStructs[nZ][2]:HasField( aCampos[nPos][CAMPOS_ADICIONAR][nX] )

							AddCampo( 2, aCampos[nPos][CAMPOS_ADICIONAR][nX], aStructs[nZ][2] )

							If aScan( aRelation[1], { |aX| aX[1] == aCampos[nPos][CAMPOS_ADICIONAR][nX] } ) > 0
								aStructs[nZ][2]:SetProperty( aCampos[nPos][CAMPOS_ADICIONAR][nX], MVC_VIEW_CANCHANGE , .F. )
							EndIf

						EndIf

					Next

				EndIf

				//Remove Campos
				For nX := 1 To Len( aCampos[nPos][CAMPOS_REMOVER] )
					If aStructs[nZ][2]:HasField( aCampos[nPos][CAMPOS_REMOVER][nX] )
						aStructs[nZ][2]:RemoveFields( aCampos[nPos][CAMPOS_REMOVER][nX] )
					EndIf
				Next

				// Ordem
				For nX := 1 To Len( aCampos[nPos][CAMPOS_ORDEM] )
					aStructs[nZ][2]:SetOrder( aCampos[nPos][CAMPOS_ORDEM][nX][1], aCampos[nPos][CAMPOS_ORDEM][nX][2] )
				Next

			EndIf

		Next

	Else

		aCampos := {}

	EndIf

EndIf
//--------------------------------------------------------------------------------------------------

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA148_SA1", oStructSA1, "SA1MASTER"  )
oView:AddField( "JURA148_NUH", oStructNUH, "NUHMASTER"  )

oView:AddGrid( "JURA148_NUB", oStructNUB, "NUBDETAIL"  ) //Ativ. Não cobráveis
oView:AddGrid( "JURA148_NUC", oStructNUC, "NUCDETAIL"  ) //Desp. Não cobráveis
oView:AddGrid( "JURA148_NUA", oStructNUA, "NUADETAIL"  ) //Relatórios não utilizados
oView:AddGrid( "JURA148_NU9", oStructNU9, "NU9DETAIL"  ) //Participação do cliente
if lHstPartic
	oView:AddGrid( "JURA148_NUD", oStructNUD, "NUDDETAIL"  ) //Hist. Participação Cliente
EndIf
oView:AddGrid( "JURA148_AC8", oStructAC8, "AC8DETAIL"  ) //"Dados de Relacionamento Entidade x Contato"
oView:AddGrid( "JURA148_NZB", oStructNZB, "NZBDETAIL"  ) //Tipos de Serviços Correspondentes

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0010 )  //"Clientes"
oView:AddSheet("FOLDER_01", "ABA_01_02", STR0011 )  //"Atividades não cobráveis"
oView:AddSheet("FOLDER_01", "ABA_01_03", STR0012 )  //"Despesas não cobráveis"
oView:AddSheet("FOLDER_01", "ABA_01_04", STR0013 )  //Relatórios não utilizados"
oView:AddSheet("FOLDER_01", "ABA_01_05", STR0014 )  //"Participação do cliente" // + Histórico da participação
oView:AddSheet("FOLDER_01", "ABA_01_06", STR0080 )	//"Contatos"
oView:AddSheet("FOLDER_01", "ABA_01_07", STR0081 )	//"Tipos de Serviços Correspondentes"

oView:createHorizontalBox("SA1FIELDS", 40,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("HUHFIELDS", 60,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("NUBGRID",  100,,,"FOLDER_01","ABA_01_02" ) //Ativ. Não cobráveis
oView:createHorizontalBox("NUCGRID",  100,,,"FOLDER_01","ABA_01_03" ) //Desp. Não cobráveis
oView:createHorizontalBox("NUAGRID",  100,,,"FOLDER_01","ABA_01_04" ) //Relatórios não utilizados
if lHstPartic
	oView:createHorizontalBox("NU9GRID",   30,,,"FOLDER_01","ABA_01_05" ) //Participação do cliente
	oView:createHorizontalBox("NUDGRID",   70,,,"FOLDER_01","ABA_01_05" ) //Hist. Participação Cliente
else
	oView:createHorizontalBox("NU9GRID",   100,,,"FOLDER_01","ABA_01_05" ) //Participação do cliente
EndIf
oView:createHorizontalBox("AC8GRID",  100,,,"FOLDER_01","ABA_01_06" ) //"Dados de Relacionamento Entidade x Contato"
oView:createHorizontalBox("NZBGRID",  100,,,"FOLDER_01","ABA_01_07" ) //"Tipos de Serviços Correspondentes"

oView:SetOwnerView( "JURA148_SA1", "SA1FIELDS" )
oView:SetOwnerView( "JURA148_NUH", "HUHFIELDS" )
oView:SetOwnerView( "JURA148_NUB", "NUBGRID" )
oView:SetOwnerView( "JURA148_NUC", "NUCGRID" )
oView:SetOwnerView( "JURA148_NUA", "NUAGRID" )
oView:SetOwnerView( "JURA148_NU9", "NU9GRID" )
if lHstPartic
	oView:SetOwnerView( "JURA148_NUD", "NUDGRID" )
EndIf
oView:SetOwnerView( "JURA148_AC8", "AC8GRID" )
oView:SetOwnerView( "JURA148_NZB", "NZBGRID" )

oView:SetDescription( STR0007 ) // "Clientes"
oView:EnableControlBar( .T. )

oView:EnableTitleView( "JURA148_NUH" )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Clientes

@author David Gonçalves Fernandes
@since 30/06/09
@version 1.0

@obs NUHMASTER - Dados do Clientes

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructSA1 := FWFormStruct( 1, "SA1" )
Local oStructNUH := FWFormStruct( 1, "NUH" )
//Sem chance de usar isso...
//Local oStNUH_OLD := FWFormStruct( 1, "NUH" ) //Dados originais da tabela antes da alteração
Local oStructNUB := FWFormStruct( 1, "NUB" ) //Ativ. Não cobráveis
Local oStructNUC := FWFormStruct( 1, "NUC" ) //Desp. Não cobráveis
Local oStructNUA := FWFormStruct( 1, "NUA" ) //Relatórios
Local oStructNU9 := FWFormStruct( 1, "NU9" ) //Participação do cliente
Local oStructNUD := FWFormStruct( 1, "NUD" ) //Hist. Participação Cliente
Local oStructAC8 := FWFormStruct( 1, "AC8", , .F. ) //Contatos
Local oStructNZB := FWFormStruct( 1, "NZB" ) //"Tipos de Serviços Correspondentes"
Local lHstPartic := SuperGetMV( 'MV_JURHS3',, .T. )

oStructNUH:RemoveField("NUH_COD")
oStructNUH:RemoveField("NUH_LOJA")

oStructNUB:RemoveField("NUB_CCLIEN")
oStructNUB:RemoveField("NUB_CLOJA")
oStructNUC:RemoveField("NUC_CCLIEN")
oStructNUC:RemoveField("NUC_CLOJA")
oStructNUA:RemoveField("NUA_CCLIEN")
oStructNUA:RemoveField("NUA_CLOJA")
oStructNU9:RemoveField("NU9_CCLIEN")
oStructNU9:RemoveField("NU9_CLOJA")
if lHstPartic
	oStructNUD:RemoveField("NUD_CCLIEN")
	oStructNUD:RemoveField("NUD_CLOJA")
EndIf
//oStNUH_OLD:RemoveField("NUH_COD")
//oStNUH_OLD:RemoveField("NUH_LOJA")
oStructNZB:RemoveField("NZB_CCLIEN")
oStructNZB:RemoveField("NZB_LCLIEN")

// Isto faz com que senpre seja chamado o bLinePre do "AC8DETAIL".
oStructAC8:SetProperty( 'AC8_CODCON', MODEL_FIELD_WHEN, FwBuildFeature( STRUCT_FEATURE_WHEN, '.T.' ) )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA148", { | oX | J148PREVAL( oStructSA1, oStructNUH ) }/*Pre-Validacao*/,{ | oX | JA148TUDOK( oX ) } /*Pos-Validacao*/,  { | oX | JURA148CM( oX ) } /*Commit*/,/*Cancel*/)
oModel:AddFields( "SA1MASTER", NIL         /*cOwner*/, oStructSA1 , /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddFields( "NUHMASTER", "SA1MASTER" /*cOwner*/, oStructNUH , /*Pre-Validacao*/, /*Pos-Validacao*/ )
///oModel:AddFields( "oldNUHMASTER", "SA1MASTER" /*cOwner*/, oStNUH_OLD , /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:AddGrid( "NUBDETAIL" , "SA1MASTER"   /*cOwner*/, oStructNUB, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NUCDETAIL" , "SA1MASTER"   /*cOwner*/, oStructNUC, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NUADETAIL" , "SA1MASTER"   /*cOwner*/, oStructNUA, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NU9DETAIL" , "SA1MASTER"   /*cOwner*/, oStructNU9, /*bLinePre*/, { |oGrid| Jur148LOk(oGrid, "NU9" ) } /*bLinePost*/, /*bPre*/, /*bPost*/ )
if lHstPartic
	oModel:AddGrid( "NUDDETAIL" , "SA1MASTER" /*cOwner*/, oStructNUD, /*bLinePre*/, { |oGrid| Jur148LOk(oGrid, "NUD" ) }/*bLinePost*/, /*bPre*/, /*bPost*/, { |oGrid| LoadNUD( oGrid ) } )
EndIf
oModel:AddGrid( "AC8DETAIL" , "SA1MASTER"   /*cOwner*/, oStructAC8, { |oModelGrid, nLine, nOpc, cField, xValue, xCurrentValue| JA148DELAC8(oModelGrid, nLine, nOpc, cField, xValue, xCurrentValue)  } , /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( "NZBDETAIL" , "SA1MASTER"   /*cOwner*/, oStructNZB, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )

oModel:SetRelation( "NUHMASTER"    , { { "NUH_FILIAL", "xFilial('NUH')" } , { "NUH_COD"   , "A1_COD" }, { "NUH_LOJA",  "A1_LOJA" } } , NUH->( IndexKey( 1 ) ) )
oModel:SetRelation( "NUBDETAIL"    , { { "NUB_FILIAL", "xFilial('NUB')" } , { "NUB_CCLIEN", "A1_COD" }, { "NUB_CLOJA", "A1_LOJA" } } , NUB->( IndexKey( 1 ) ) )
oModel:SetRelation( "NUCDETAIL"    , { { "NUC_FILIAL", "xFilial('NUC')" } , { "NUC_CCLIEN", "A1_COD" }, { "NUC_CLOJA", "A1_LOJA" } } , NUC->( IndexKey( 1 ) ) )
oModel:SetRelation( "NUADETAIL"    , { { "NUA_FILIAL", "xFilial('NUA')" } , { "NUA_CCLIEN", "A1_COD" }, { "NUA_CLOJA", "A1_LOJA" } } , NUA->( IndexKey( 1 ) ) )
oModel:SetRelation( "NU9DETAIL"    , { { "NU9_FILIAL", "xFilial('NU9')" } , { "NU9_CCLIEN", "A1_COD" }, { "NU9_CLOJA", "A1_LOJA" } } , NU9->( IndexKey( 1 ) ) )
if lHstPartic
	oModel:SetRelation( "NUDDETAIL", { { "NUD_FILIAL", "xFilial('NUD')" } , { "NUD_CCLIEN", "A1_COD" }, { "NUD_CLOJA", "A1_LOJA" } } , NUD->( IndexKey( 1 ) ) )
EndIf
//oModel:SetRelation( "oldNUHMASTER" , { { "NUH_FILIAL", "xFilial('NUH')" } , { "NUH_COD"   , "A1_COD" }, { "NUH_LOJA",  "A1_LOJA" } } , NUH->( IndexKey( 1 ) ) )
oModel:SetRelation( "AC8DETAIL", { {"AC8_FILIAL", "XFILIAL('AC8')" }, {"AC8_FILENT", "xFilial('SA1')"	},{"AC8_ENTIDA", '"SA1"'	},{"AC8_CODENT","PadR(SA1->(A1_COD+A1_LOJA), TamSX3('AC8_CODENT')[1] )" } }, 'AC8_CODENT' )
oModel:SetRelation( "NZBDETAIL", { {"NZB_FILIAL", "xFilial('NZB')" }, {"NZB_CCLIEN", "A1_COD" 			},{"NZB_LCLIEN", "A1_LOJA" 	} } , NZB->( IndexKey( 1 ) ) )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Clientes"
oModel:GetModel( "SA1MASTER" ):SetDescription( STR0007 ) // "Clientes"
oModel:GetModel( "NUHMASTER" ):SetDescription( STR0009 ) // "Dados de Clientes"
oModel:GetModel( "NUBDETAIL" ):SetDescription( STR0011 ) //Ativ. Não cobráveis
oModel:GetModel( "NUCDETAIL" ):SetDescription( STR0012 ) //Desp. Não cobráveis
oModel:GetModel( "NUADETAIL" ):SetDescription( STR0013 ) //Relatórios
oModel:GetModel( "NU9DETAIL" ):SetDescription( STR0014 ) //Participação do cliente
if lHstPartic
	oModel:GetModel( "NUDDETAIL" ):SetDescription( STR0015 ) // "Hist. Participação do cliente"
EndIF
//oModel:GetModel( "oldNUHMASTER" ):SetDescription( STR0009 ) // "Dados de Clientes antes da alteração"
oModel:GetModel( "AC8DETAIL" ):SetDescription( STR0040 ) //Dados de Relacionamento Entidade x Contato
oModel:GetModel( "NZBDETAIL" ):SetDescription( STR0081 ) //"Tipos de Serviços Correspondentes"

//para permitir que todas as linhas do grid sejam excluídas
oModel:GetModel( "NUBDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NUCDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NUADETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NU9DETAIL" ):SetDelAllLine( .T. )
if lHstPartic
	oModel:GetModel( "NUDDETAIL" ):SetDelAllLine( .T. )
endIf
oModel:GetModel( "AC8DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NZBDETAIL" ):SetDelAllLine( .T. )

//Define as linhas que não podem ser repe
oModel:GetModel( "NUBDETAIL" ):SetUniqueLine( { "NUB_CTPATI" } )
oModel:GetModel( "NUCDETAIL" ):SetUniqueLine( { "NUC_CTPDES" } )
oModel:GetModel( "NUADETAIL" ):SetUniqueLine( { "NUA_CTPREL" } )
oModel:GetModel( "NU9DETAIL" ):SetUniqueLine( { "NU9_CPART" , "NU9_CTIPO" } )
if lHstPartic
	oModel:GetModel( "NUDDETAIL" ):SetUniqueLine( { "NUD_CPART" , "NUD_CTPORI", "NUD_AMINI" } )
EndIf
oModel:GetModel( "AC8DETAIL" ):SetUniqueLine( { "AC8_CODCON" } )
oModel:GetModel( "NZBDETAIL" ):SetUniqueLine( { "NZB_CTPSER" } )

JurSetRules( oModel, "SA1MASTER",, "SA1",, )
JurSetRules( oModel, "NUHMASTER",, "NUH",, )
JurSetRules( oModel, "NUBDETAIL",, "NUB",, )
JurSetRules( oModel, "NUCDETAIL",, "NUC",, )
JurSetRules( oModel, "NUADETAIL",, "NUA",, )
JurSetRules( oModel, "NU9DETAIL",, "NU9",, )
if lHstPartic
	JurSetRules( oModel, "NUDDETAIL",, "NUD",,  )
EndIF
JurSetRules( oModel, "NZBDETAIL",, "NZB",,)

oModel:SetOptional("NUBDETAIL", .T.)
oModel:SetOptional("NUCDETAIL", .T.)
oModel:SetOptional("NUADETAIL", .T.)
oModel:SetOptional("NU9DETAIL", .T.)
If lHstPartic
	oModel:SetOptional("NUDDETAIL", .T.)
EndIf
oModel:SetOptional("AC8DETAIL", .T.)
oModel:SetOptional("NZBDETAIL", .T.)

If FWIsInCallStack( 'A30DELJUR' ) // Exclusao pela rotina MATA030 Cadastro de Cliente Financeiro
	oModel:SetOnlyQuery("SA1MASTER")
EndIf

oModel:SetActivate( { |oModel| JA148NUH( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/ { Protheus.doc } JURA148CM
Executa rotinas ao comitar as alterações no Model

@author David Gonçalves Fernandes
@since 17/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA148CM( oModel )
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaSA1 := SA1->( GetArea() )
Local aAreaNUH := NUH->( GetArea() )
Local lUpdate  := ( oModel:GetValue("SA1MASTER","A1_GRPVEN") <> SA1->A1_GRPVEN )
Local cTabOld  := NUH->NUH_CTABH

//Opção para avaliar a alteração de valores do FormFields
Local bBeforeCommit,bAfterCommit
Local aDados :={}

bBeforeCommit := {|oModel,cID,cAlias,lNewRecord|AvaliaPre(oModel,cID,cAlias,lNewRecord, @aDados)}
bAfterCommit  := {|oModel,cID,cAlias,lNewRecord|AvaliaPos(oModel,cID,cAlias,lNewRecord, @aDados)}

Begin Transaction

	lRet := FWFormCommit(oModel,bBeforeCommit,bAfterCommit,nil)
	
	If oModel:GetOperation() == 4
	
		If lUpdate
			JA148UPDGR( oModel, "NVE", "NVE_CGRPCL", "NVE_CCLIEN", "NVE_LCLIEN" )
			JA148UPDGR( oModel, "NT0", "NT0_CGRPCL", "NT0_CCLIEN", "NT0_CLOJA" )
			JA148UPDGR( oModel, "NVV", "NVV_CGRUPO", "NVV_CCLIEN", "NVV_CLOJA" )
			JA148UPDGR( oModel, "NWF", "NWF_CGRPCL", "NWF_CCLIEN", "NWF_CLOJA" )
			JA148UPDGR( oModel, "NVY", "NVY_CGRUPO", "NVY_CCLIEN", "NVY_CLOJA" )
			JA148UPDGR( oModel, "NV4", "NV4_CGRUPO", "NV4_CCLIEN", "NV4_CLOJA" )
			JA148UPDGR( oModel, "NXA", "NXA_CGRPCL", "NXA_CCLIEN", "NXA_CLOJA" )
			JA148UPDGR( oModel, "NX0", "NX0_CGRUPO", "NX0_CCLIEN", "NX0_CLOJA" )
			JA148UPDGR( oModel, "NUE", "NUE_CGRPCL", "NUE_CCLIEN", "NUE_CLOJA" )
			JA148UPDGR( oModel, "NW2", "NW2_CGRUPO", "NW2_CCLIEN", "NW2_CLOJA" )
		EndIf
	
		If lRet .AND. oModel:GetValue("NUHMASTER","NUH_CTABH") <> cTabOld
			If ApMsgYesNo(STR0058 +" '" + alltrim(cTabOld) + "' " + STR0059 + " '" + alltrim(oModel:GetValue("NUHMASTER","NUH_CTABH")) + "' ?" + CRLF + STR0060 ) // "Deseja alterar todos os casos definidos com a tabela XXX para YYY"  / "Atenção: A alteração não será refletida em pré-faturas pendentes destes casos!"
				MsgRun(STR0061, ,{|| lRet := JA148Caso(oModel, cTabOld)} ) // "Atualizando casos"
			EndIf
		EndIF
	
	EndIf
	
	//Fila de sincronização
	If lRet
		J170GRAVA(oModel,xFilial('SA1') + oModel:GetValue("SA1MASTER","A1_COD") + oModel:GetValue("SA1MASTER","A1_LOJA"))
	Endif

End Transaction

RestArea( aAreaNUH )
RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/ { Protheus.doc } AvaliaPre
Avalia as informações do model entes de aplicar as alterações

@author David Gonçalves Fernandes
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AvaliaPre(oModel,cID,cAlias,lNewRecord, aDados)
Local nX
Local aStruct := oModel:GetStruct()
Local aFields := aStruct:aFields
Local POSIDCAMPO := 3
Local POSVIRTUAL := 14
If cALIAS == "NUH" .And. !lNewRecord
	For nX:= 1 to Len(aFields)
		//Precisa ver se o campo é virtual
		If FieldGet(  FieldPos(  aFields[nX][ POSIDCAMPO ] )  ) != oMOdel:GetValue(  aFields[nX][ POSIDCAMPO ]  ) .AND. !aFields[nX][ POSVIRTUAL ]
			aAdd( aDados, { aFields[nX][POSIDCAMPO], FieldGet(  FieldPos(  aFields[nX][ POSIDCAMPO ] )  ), oMOdel:GetValue(  aFields[nX][ POSIDCAMPO ]) } )
		Endif
	Next nX
Endif

Return
//-------------------------------------------------------------------
/*/ { Protheus.doc } AvaliaPos
Avalia as informações do model após aplicar as alterações

@author David Gonçalves Fernandes
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AvaliaPos(oModel,cID,cAlias,lNewRecord, aDados)

if cAlias =='NUH'
	JA148ALTCT(aDados)
EndIf

Return
//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148TUDOK
Executa as de validação antes de confirmar as alterações do Model

@author David Gonçalves Fernandes
@since 07/10/09
@version 1.0
/*/
//-------------------------------------------------------------------//
Static Function JA148TUDOK( oModel )
Local lRet       := .T.
Local aArea      := GetArea()
Local aAreaSA1   := SA1->( GetArea() )
Local oModelNUD  := oModel:GetModel( "NUDDETAIL" )
Local lHstPartic := SuperGetMV( 'MV_JURHS3',, .F. ) // Utilizar o historico para participacoes de cliente / casos
Local lIntegraJu := IIF(SuperGetMV( 'MV_JFTJURI',, "2" ) == '1', .T., .F.)

//<-- Valida a aba de contato de instancias -->
IF !J148VConta(oModel)
	lRet := .F.
EndIF

If ( oModel:GetOperation() == 3  .OR. oModel:GetOperation() == 4 )

	//		oStructSA1:SetProperty('A1_END', MODEL_FIELD_OBRIGAT, .T.)
	/*		JA148HIST( oModel )  .AND.;  //Atualiza os históricos conforme as alterações nas tabelas de serviços*/


	//Validação para verificar se a flag "Cria Caso" esta como 2(Não) e a flag "Caso Automático" esta como 1 (sim)
	If oModel:GetValue("NUHMASTER","NUH_AJNV") == '2'.AND.oModel:GetValue("NUHMASTER","NUH_CASAUT") == '1'
		lRet := .F.
		//Atenção: "Atenção: Se o campo " +  Alltrim(RetTitle('NUH_CASAUT')) +" estiver como 'Sim', será necessário que o campo "+ RetTitle('NUH_AJNV') + " também esteja preenchido como 'Sim'" )
		JurMsgErro( STR0070 +Alltrim(RetTitle('NUH_CASAUT'))+ STR0071 +Alltrim(RetTitle('NUH_AJNV'))+ STR0072)
	EndIf

	//Validação para verificar se o Pefil de Cliente como "Somente Pagador" e a flag "Caso Automático" esta como 1 (sim)
	If lRet .And. oModel:GetValue("NUHMASTER","NUH_PERFIL") == '2' .And. lIntegraJu
		If oModel:GetValue("NUHMASTER","NUH_CASAUT") == '1'
			lRet := .F.
			// "Atenção: Se o cliente estiver com " +Alltrim(RetTitle('NUH_PERFIL'))+ " Somente Pagador não poderá está com o campo "+Alltrim(RetTitle('NUH_CASAUT'))+" como 'Sim' "
			JurMsgErro(STR0077 +Alltrim(RetTitle('NUH_PERFIL'))+ STR0078 +Alltrim(RetTitle('NUH_CASAUT'))+ STR0079)
		EndIf

		If lRet.AND. oModel:GetValue("NUHMASTER","NUH_AJNV") == '1'
			lRet := .F.
			// "Atenção: Se o cliente estiver com " +Alltrim(RetTitle('NUH_PERFIL'))+ " Somente Pagador não poderá está com o campo "+Alltrim(RetTitle('NUH_AJNV'))+" como 'Sim' "
			JurMsgErro(STR0077 +Alltrim(RetTitle('NUH_PERFIL'))+ STR0078 +Alltrim(RetTitle('NUH_AJNV'))+ STR0079)
		EndIf
	EndIf

	If lRet .And. lHstPartic
		lRet :=	JURPerHist(oModelNUD, .F., {"NUD_CTPORI", "NUD_SIGLA"})
	EndIF

	If lRet .And. JA148VCAD(oModel)     .AND.;  //Valida os dados do caso
		JA148DADOS( oModel ) .AND.;	//Ajuste os dados do cadastro automaticamente
		JA148ATIV( oModel )  .AND.;  //Copia as atividades com padrão não cobrar cliente
		JA148DESP( oModel )  .AND.;  //Copia as despesas com padrão não cobrar cliente
		JA148VPART(oModel)   .AND.;  //Valida perctual das participações, participações obrigatórias
		J148VLPER(oModel)    .AND.;  //Valida a soma das participações (Menor que 100%)
		IIF(lHstPartic, J148HTNUD(oModel), .T.) .AND.;  //Preenche Histórico da Participação
		IIF(lIntegraJu, JA148Cont(), .T.)
		lRet := .T.
	Else
		lRet := .F.
	EndIF

	//Validação de e-billing
	If lRet
		lRet := JA148VEBIL()
	EndIf

EndIf

RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148VCAD
Valida as informações do cadastro de cliente antes da confirmação do cadastro

@Param  oModel	 	objeto com as regras de negócio da tela
@Return lRet	 	  .T./.F. As informações são válidas ou não

@author David Gonçalves Fernandes
@since 07/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148VCAD( oModel )
Local lRet		 := .T.
Local cQuery	 := ''
Local cResQRY	 := GetNextAlias()
Local aArea		 := GetArea()
Local aAreaSA1	 := SA1->( GetArea() )
Local aAreaNUH	 := NUH->( GetArea() )
Local lIntegraJu := IIF(SuperGetMV( 'MV_JFTJURI',, "2" ) == '1', .T., .F.)

	// Verifica se o cliente é Definitivo e Potencial
	// "NUH_SITCAD" -> 1=Provisorio;2=Definitivo
	// "NUH_SITCLI" -> 1=Potencial;2=Efetivo
	if lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. oModel:GetValue("NUHMASTER","NUH_SITCLI") == '1'
		lRet := .F.
		JurMsgErro( STR0017  ) // Um cliente Potencial só pode ter cadastro provisório.
	EndIf

	If lIntegraJu
		// Verifica se o cliente é Definitivo e a tabela de honorários está preenchida
		if lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CTABH"))
			lRet := .F.
			JurMsgErro( STR0044 ) // "A tabela de honorários deve ser preenchida se a situação do cliente for 'Definitivo'"
		EndIf

		// Verifica se o cliente é Definitivo e o escritório está preenchido
		if lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CESCR2"))
			lRet := .F.
			JurMsgErro( STR0019 ) // "O Escritório de Faturamento deve ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

		If lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CMOE"))
			lRet := .F.
			JurMsgErro( STR0064 ) // "O Código da Moeda deve ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

		If lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CIDIO"))
			lRet := .F.
			JurMsgErro( STR0065 ) // "O Código do Idioma do Relatório deve ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

		If lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CIDIO2"))
			lRet := .F.
			JurMsgErro( STR0066 ) // "O Código do Idioma da Carta de Cobrança deve ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

		If lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CRELAT"))
			lRet := .F.
			JurMsgErro( STR0067 ) // "O Código do Relatório deve ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

		// Verifica se o cliente é Definitivo e o modelo da carta de cobrança não está preenchido
		if lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. Empty(oModel:GetValue("NUHMASTER","NUH_CCARTA"))
			lRet := .F.
			JurMsgErro( STR0039 ) // "O campo de modelo da carta deve ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

		//Validação preenchimento NUH_SILGA/NUH_CPART
		If lRet
			If Empty(FwFldGet("NUH_CPART"))
				lRet := .F.
				JurMsgErro( STR0069 ) // "O campo Revisor deve ser preenchido."
			Endif
		Endif
		
		// Verifica se o cliente é Definitivo e o os dados da conta não estão preenchidos
		if lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '2' .AND. ;
			( Empty(oModel:GetValue("NUHMASTER","NUH_CBANCO")) .OR. ;
			Empty(oModel:GetValue("NUHMASTER","NUH_CAGENC")) .OR. ;
			Empty(oModel:GetValue("NUHMASTER","NUH_CCONTA")) )
			lRet := .F.
			JurMsgErro( STR0020 ) // "Os dados de Banco, Agência e Conta devem ser preenchido se a situação do cliente for 'Definitivo'"
		EndIf

	EndIf

	// Verifica se algum dos campos de Banco agência e conta estão preenchidos, se estiver, os outros também devem ser preenchidos
	if lRet  .AND. ;
		( (!Empty(oModel:GetValue("NUHMASTER","NUH_CBANCO")).AND.Empty(oModel:GetValue("NUHMASTER","NUH_CAGENC")).AND.Empty(oModel:GetValue("NUHMASTER","NUH_CCONTA"))  ).OR. ;
		( !Empty(oModel:GetValue("NUHMASTER","NUH_CBANCO")).AND.!Empty(oModel:GetValue("NUHMASTER","NUH_CAGENC")).AND.Empty(oModel:GetValue("NUHMASTER","NUH_CCONTA")) ))
		lRet := .F.
		JurMsgErro( STR0035 ) // "Os dados de Banco, Agência e Conta devem ser preenchidos"
	EndIf

	If lRet .And. !Empty(FwFldGet("NUH_CBANCO")) .AND. !Empty(FwFldGet("NUH_CAGENC")) .AND. !Empty(FwFldGet("NUH_CCONTA"))
		lRet := Posicione("SA6",1,XFILIAL("SA6")+FwFldGet("NUH_CBANCO")+FwFldGet("NUH_CAGENC")+FwFldGet("NUH_CCONTA"),"A6_BLOCKED") == "2"
		IF !lRet
			JurMsgErro( STR0038 ) // "Esta conta esta bloqueada!"
		EndIF
	EndIf

	// Verifica se há Contratos definitivos para cliente provisório
	if lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCAD") == '1' //

		cQuery := " SELECT COUNT(NT0.NT0_CCLIEN) COUNTNT0 "
		cQuery += "   FROM "+RetSqlName("NT0")+" NT0 "
		cQuery += "  WHERE NT0.D_E_L_E_T_ = ' ' "
		cQuery += "    AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) + "' "
		cQuery += "    AND NT0.NT0_CCLIEN = '" + oModel:GetValue("SA1MASTER","A1_COD")  + "' "
		cQuery += "    AND NT0.NT0_CLOJA  = '" + oModel:GetValue("SA1MASTER","A1_LOJA") + "' "
		cQuery += "    AND NT0.NT0_SIT    = '2' "

		cQuery := ChangeQuery(cQuery, .F.)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

		If (cResQRY)->COUNTNT0 > 0
			lRet := .F.
			JurMsgErro( STR0018  ) // Não é possível alterar a situação do cliente para 'Provisório' pois exitem contratos definitivos
		EndIf

		dbSelectArea(cResQRY)
		dbCloseArea()
		// ??? Verifica se há casos definitivos para cliente provisório

	EndIf

	If lRet .And. FwFldGet("NUH_UTEBIL") == "1"

		If Empty(FWFLDGET("NUH_CEMP"))
			lRet := .F.
			JurMsgErro(STR0043) // "O Código da Empresa de E-Billing deve ser preenchido!"
		EndIF

	EndIf

	RestArea(aAreaNUH)
	RestArea(aAreaSA1)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148DADOS
Valida as informações do cadastro de cliente antes da confirmação do cadastro

@Param  oModel	 	objeto com as regras de negócio da tela
@Return lRet	 	  .T./.F. As informações são válidas ou não

@author David Gonçalves Fernandes
@since 07/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148DADOS( oModel )
Local lRet       := .T.

// Seta a Data de Efetivação do Cliente
// "NUH_SITCAD" -> 1=Provisorio;2=Definitivo
// "NUH_SITCLI" -> 1=Potencial;2=Efetivo
if oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4
	If lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCLI") == '2'
		If !oModel:LoadValue("NUHMASTER","NUH_DTEFT", date() )
			lRet := .F.
			JurMsgErro( STR0026  ) // Erro ao alterar a situação do cliente
		EndIF
	ElseIf lRet .AND. oModel:GetValue("NUHMASTER","NUH_SITCLI") == '1'
		If !oModel:LoadValue("NUHMASTER","NUH_DTEFT", cTod('') )
			lRet := .F.
			JurMsgErro( STR0026  ) // Erro ao alterar a situação do cliente
		EndIF
	EndIf

	// Seta a Data de encerramento do Cliente
	If lRet .AND. oModel:GetValue("NUHMASTER","NUH_ATIVO") == '2'
		If !oModel:LoadValue("NUHMASTER","NUH_DTENC", date() )
			lRet := .F.
			JurMsgErro( STR0027  ) // Erro ao encerrar o Cliente
		EndIF
	ElseIf lRet .AND. oModel:GetValue("NUHMASTER","NUH_ATIVO") == '1'
		If !oModel:LoadValue("NUHMASTER","NUH_DTENC", cTod('') )
			lRet := .F.
			JurMsgErro( STR0033  ) // "Erro ao reativar o cliente"
		EndIF
	EndIf


EndIf

Return lRet
//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148ATIV
Copia os tipos de atividade padrão não cobráveis para o cliente

@Param  oModel	 	objeto com as regras de negócio da tela
@Return lRet	 	  .T./.F. As informações são válidas ou não

@author David Gonçalves Fernandes
@since 07/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148ATIV( oModel )
Local lRet        := .T.
Local cQuery		    := ''
Local cResQRY     := GetNextAlias()
Local aAreaSA1    := SA1->( GetArea() )
Local aAreaNUH    := NUH->( GetArea() )
Local aArea       := GetArea()
Local oModelNUB   := oModel:GetModel("NUBDETAIL") //Ativ. Não cobráveis
Local nPos        := 0
Local nI          := 0
Local nQtdNUB     := 0

if oModel:GetOperation() == 3 //Se for inclusão
	cQuery := " SELECT NRC.NRC_COD NRC_COD"
	cQuery += "   FROM "+RetSqlName("NRC")+" NRC "
	cQuery += "  WHERE NRC.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NRC.NRC_FILIAL = '" + xFilial('NRC') +"' "
	cQuery += "    AND NRC.NRC_COBRAR = '2' "
	cQuery += "    AND NRC.NRC_ATIVO  = '1' "

	cQuery := ChangeQuery(cQuery , .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	dbGoTop()
	while !(cResQRY)->(EOF())

		nPos    := 0
		nQtdNUB := oModelNUB:GetQtdLine()
		For nI := 1 To nQtdNUB
			If oModelNUB:GetValue("NUB_CTPATI", nI) == (cResQRY)->NRC_COD
				nPos := nI
			EndIf
		Next

		If nPos > 0
			oModelNUB:GoLine( nPos )
			If oModelNUB:IsDeleted()
				oModelNUB:UnDeleteLine()
			Endif
		Else
			If nQtdNUB == 1 .AND. Empty(oModelNUB:GetValue( "NUB_CTPATI"))
				oModelNUB:GoLine( 1 )
			Else
				oModelNUB:AddLine()
			EndIf
			If !( oModelNUB:LoadValue( "NUB_CTPATI" , (cResQRY)->NRC_COD ) )
				JurMsgErro( STR0021 ) //"Erro ao incluir atividades não cobráveis para o cliente"
				lRet := .F.
			EndIf
		ENDIF

		(cResQRY)->( dbSkip() )
	End

	dbSelectArea(cResQRY)
	dbCloseArea()

EndIf
RestArea( aAreaNUH )
RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148DESP
Copia os tipos de atividade padrão não cobráveis para o cliente

@Param  oModel	 	objeto com as regras de negócio da tela
@Return lRet	 	  .T./.F. As informações são válidas ou não

@author David Gonçalves Fernandes
@since 07/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148DESP( oModel )
Local lRet        := .T.
Local cQuery		    := ''
Local cResQRY     := GetNextAlias()
Local aAreaSA1    := SA1->( GetArea() )
Local aAreaNUH    := NUH->( GetArea() )
Local aArea       := GetArea()
Local oModelNUC   := oModel:GetModel("NUCDETAIL") //Ativ. Não cobráveis
Local nPos        := 0
Local nI          := 0
Local nQtdNUC     := 0

if oModel:GetOperation() == 3 //Se for inclusão
	cQuery := " SELECT NRH.NRH_COD NRH_COD"
	cQuery += "   FROM "+RetSqlName("NRH")+" NRH "
	cQuery += "  WHERE NRH.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NRH.NRH_FILIAL = '" + xFilial('NRH') +"' "
	cQuery += "    AND NRH.NRH_COBRAR = '2' "
	cQuery += "    AND NRH.NRH_ATIVO  = '1' "

	cQuery := ChangeQuery(cQuery ,.F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	dbGoTop()
	while !(cResQRY)->(EOF())

		nPos    := 0
		nQtdNUC := oModelNUC:GetQtdLine()
		For nI := 1 To nQtdNUC
			If oModelNUC:GetValue("NUC_CTPDES", nI) == (cResQRY)->NRH_COD
				nPos := nI
			EndIf
		Next

		If nPos > 0
			oModelNUC:GoLine( nPos )
			If oModelNUC:IsDeleted()
				oModelNUC:UnDeleteLine()
			Endif
		Else
			If nQtdNUC == 1 .AND.  Empty(oModelNUC:GetValue( "NUC_CTPDES"))
				oModelNUC:GoLine( 1 )
			Else
				oModelNUC:AddLine()
			EndIf
			If !( oModelNUC:SetValue( "NUC_CTPDES" , (cResQRY)->NRH_COD ) )
				JurMsgErro( STR0036 ) //"Erro ao incluir despesas não cobráveis para o cliente"
				lRet := .F.
			EndIf
		EndIf

		(cResQRY)->( dbSkip() )
	End

	dbSelectArea(cResQRY)
	dbCloseArea()

EndIf
RestArea( aAreaNUH )
RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148NUM
Rotina para sugerir a próxima numeração no cadasdo do cliente
Esta rotina será utilizada como opção na iplantação dos clientes jurídicos

@param 	cTipo      	Tipo da numeração a ser retornada:
1 - Numeração do Cleinte
2 - Numeração da Loja
@param 	lUsaLacuna 	Indica se utiliza as lacunas na numeração para sugerir o próximo numero (.T. / .F.)

@author David Gonçalves Fernandes
@since 08/10/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA148NUM (cTipo, lLacuna )
Local nMinNumero := 1
Local cQuery     := ''
Local cResQRY    := GetNextAlias()
Local aArea      := GetArea()
Local aAreaSA1   := SA1->( GetArea() )
Local oModel     := Nil
Local cCodigo    := ''
Local cNumero    := ''

If FWModelActive(,.T.) <> NIL

	oModel := FWModelActive()
	if cTipo == '1'
		cNumero := Criavar('A1_COD', .F.)
	ElseIF cTipo == '2'
		cNumero := Criavar('A1_LOJA', .F.)
	EndIf

	if cTipo == '1'
		cQuery := " SELECT SA1.A1_COD CODIGO, SA1.A1_LOJA "
	ElseIF cTipo == '2'
		cQuery := " SELECT SA1.A1_COD, SA1.A1_LOJA CODIGO"
	EndIf
	cQuery += "   FROM SA1010 SA1 "
	cQuery += "  WHERE SA1.D_E_L_E_T_ = ' ' "
	cQuery += "    AND SA1.A1_FILIAL = '" + xFilial('SA1') +"' "

	if (cTipo == '2' .AND. !Empty( oModel:GetValue("SA1MASTER", "A1_COD")  )  )
		cQuery += "    AND SA1.A1_COD = '" + oModel:GetValue("SA1MASTER", "A1_COD")  +"' "
	EndIf
	cQuery += "  ORDER BY SA1.A1_COD, SA1.A1_LOJA "

	cQuery := ChangeQuery(cQuery , .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	If !EMPTY((cResQRY)->CODIGO)
		if lLacuna == .T.

			While !(cResQRY)->(EOF())
				if nMinNumero < 	val( (cResQRY)->CODIGO )
					cCodigo := nMinNumero
					Exit
				else
					nMinNumero ++
					(cResQRY)->( dbSkip() )
				EndIf
			End
		else
			While !(cResQRY)->(EOF())
				cCodigo := (cResQRY)->CODIGO
				(cResQRY)->( dbSkip() )
			End
			/*
			(cResQRY)->( DBGOBOTTOM() )
			(cResQRY)->( dbSkip(-1) )
			cNumero := (cResQRY)->NVE_NUMCAS
			*/
		EndIf
	EndIf

	if !Empty(cCodigo)
		If ( VALTYPE(cCodigo) == 'C' )
			cNumero := strzero( val( cCodigo ) +1, len(cNumero))
		else
			cNumero := strzero( cCodigo +1, len(cNumero))
		EndIf
	else
		cNumero := strzero(  1  ,len(cNumero))
	endIf
	if !Empty(oModel:GetValue("SA1MASTER", "A1_LOJA"))
		oModel:SetValue("SA1MASTER", "A1_LOJA", "  ")
	EndIF

	dbSelectArea(cResQRY)
	dbCloseArea()

EndIf

RestArea( aAreaSA1 )
RestArea( aArea )

Return cNumero


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148VLCLI
Ajusta o campo loja para não validar na sugestão ao digitar o cliente

@author David Gonçalves Fernandes
@since 07/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148VLCLI(lLacuna)
Local oModel
Local cAux := JA148NUM ('2', lLacuna  )


If FWModelActive(,.T.) <> NIL
	oModel := FWModelActive()
	If !oModel:SetValue("SA1MASTER", "A1_LOJA", cAux )
		JurMsgErro( 'Erro'  )
	EndIf

EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JA148NRJ
Verifica se o valor do campo de relatório é válido quando é digitado
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@param cCampo	  	Campo a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não

@sample
ExistCpo('RD0',M->NTE_CPART,1).AND.JURRD0('NTEDETAIL','NTE_CPART')

@author David Gonçalves Fernandes
@since 08/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148NRJ(cMaster, cCampo)
Local lRet     := .F.
Local aAreaSA1 := SA1->( GetArea() )
Local aAreaNUH := NUH-> ( GetArea() )
Local aArea    := GetArea()
Local cQuery   := JA148QRY('NRJ')
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

cQuery := ChangeQuery(cQuery , .F.)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NRJ_COD == oModel:GetValue(cMaster,cCampo)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0016) //Código inválido
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aAreaNUH)
RestArea(aAreaSA1)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3NRJ
Monta a consulta padrão participantes ativos
Uso Geral.
@param 	cTipo Tipo do retorno dos participantes
1 - Funcionários Ativos
2 - Sócios
3 - Sócios ou Revisores
4 - Assinam Fatura

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica RD0ATV

@author David Gonçalves Fernandes
@since 08/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148F3NRJ()
Local lRet     := .F.
Local aAreaSA1 := SA1->( GetArea() )
Local aAreaNUH := NUH->( GetArea() )
Local aArea    := GetArea()
Local cQuery   := JA148QRY('NRJ')
Local aPesq    := {"NRJ_COD","NRJ_DESC"}
Local cTabela  := "NRJ"
Local cTela    := "JURA046" //Modelo utilizado para visualizacao do registro
Local lVisual  := .T. //Indica se a opcao de visualizacao estara presente

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aAreaNUH )
RestArea( aAreaSA1 )
RestArea( aArea )

If JurF3Qry( cQuery, 'NRJNUH', 'NRJRECNO', @uRetorno, Nil, aPesq, cTela, Nil, Nil, lVisual, cTabela )
	NRJ->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURQRYRD0
Monta a query de Relatórios que podem ser exibidos pela consulta padrão ou
podem ser permitidos na digitação no cadastro do cliente

@Param cCliente	Código do cliente
@Param cLoja		Código da loja do cliente

@Return cQuery	 	Query montada

@author David Gonçalves Fernandes
@since 08/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148QRY(cAliasF3)
Local cQuery := ''
if cAliasF3 == 'NRJ'
	cQuery := " SELECT NRJ.NRJ_COD, NRJ.NRJ_DESC, NRJ.R_E_C_N_O_  NRJRECNO       "
	cQuery += "   FROM "+RetSqlName("NRJ")+" NRJ                                 "
	cQuery += "  WHERE                                                           "
	cQuery += "    NRJ.NRJ_FILIAL = '" + xFilial( "NRJ" ) + "'                   "
	cQuery += "    AND NRJ.NRJ_ATIVO = '1'                                       "
	cQuery += "    AND NRJ.NRJ_COD NOT IN (                                      "
	cQuery += " 							SELECT NUA.NUA_CTPREL                "
	cQuery += " 							FROM "+RetSqlName("NUA")+"  NUA      "
	cQuery += " 							WHERE                                "
	cQuery += " 								NUA.NUA_FILIAL = '" + xFilial( "NUA" ) + "' "
	cQuery += " 								AND NUA.NUA_CCLIEN = '" + M->A1_COD  + "' "
	cQuery += " 								AND NUA.NUA_CLOJA  = '" + M->A1_LOJA + "' "
	cQuery += " 								AND NUA.D_E_L_E_T_ = ' ' )       "
	cQuery += "    AND NRJ.D_E_L_E_T_ = ' '                                      "

EndIf

Return cQuery
//-------------------------------------------------------------------
/*/{Protheus.doc} JA148ORIDT
Sugere a data final da participação confirme o prazo de validade da orignação
Funação para ser utilziada no campo Tipo de Originação e Data Inicio da
participação

@Param cCampo		Campo alterado: NU9_CTIPO / NU9_DTINI

@Return cData	 	Data final da participação ajustada

@author David Gonçalves Fernandes
@since 12/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148ORIDT()
Local dData    := cToD ('')
Local aAreaSA1 := SA1->( GetArea() )
Local aAreaNUH := NUH->( GetArea() )
Local aArea    := GetArea()
local nPrazo	 := 0
Local oModel   := FWModelActive()
Local ddataini := oModel:GetValue("NU9DETAIL","NU9_DTINI")
Local cTipo    := oModel:GetValue("NU9DETAIL","NU9_CTIPO")

If !Empty(ddataini) .AND. !Empty(cTipo)
	//GETADVFVAL('RD0','RD0_NOME',  xFilial('RD0')+NVE->NVE_CPART2)

	nPrazo := GetAdvFVal( 'NRI', 'NRI_PRAZOV', XFILIAL('NRI') + cTipo )
	if nPrazo > 0
		dData := ddataini + nPrazo
	EndIF
Else
	dData := cToD ('')
EndIf

RestArea(aAreaNUH)
RestArea(aAreaSA1)
RestArea(aArea)
Return dData
//-------------------------------------------------------------------
/*/{Protheus.doc} JA148CHAV
Valida a chave da tabla

@Param cTabela		Tabela para validar a existencia de campo duplicado

@Return lRet	 		Existe registro repedido

@author David Gonçalves Fernandes
@since 12/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148CHAV(cTabela)
Local lRet := .T.

If     cTabela == 'NU9'
	lRet :=	EXISTCHAV('NU9',M->A1_COD + M->A1_LOJA + FWFLDGET('NU9_CPART')+FWFLDGET('NU9_CTIPO'),1)
ElseIf cTabela == 'NUA'
	lRet :=	EXISTCHAV('NUA',M->A1_COD + M->A1_LOJA + FWFLDGET('NUA_CTPREL'),1)
ElseIf cTabela == 'NUB'
	lRet :=	EXISTCHAV('NUB',M->A1_COD + M->A1_LOJA + FWFLDGET('NUB_CTPATI'),1)
ElseIf cTabela == 'NUC'
	lRet :=	EXISTCHAV('NUC',M->A1_COD + M->A1_LOJA + FWFLDGET('NUC_CTPDES'),1)
ElseIf cTabela == 'NUD'
	lRet :=	EXISTCHAV('NUD',M->A1_COD + M->A1_LOJA + FWFLDGET('NUD_CPART')+FWFLDGET('NUD_CTPORI')+FWFLDGET('NUD_AMINI')+FWFLDGET('NUD_AMFIM'),1)
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA148VPART
Valida se há participações obrigatórias não preenchidas
Valida se os percentuais de participação e os participantes
correspondem aos parâmestros do tipo de originação

@Return lRet	 		A validação está ok

@author David Gonçalves Fernandes
@since 12/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148VPART(oModel)
Local lRet      := .T.
Local aParticip := {} //Vetor com a soma do percentual das participações por tipo de originação
//{ tipo , soma }
Local oModelNU9 := oModel:GetModel("NU9DETAIL")
Local nLinha    := 0
Local nPos      := 0
Local nPercent  := 0
Local cResQRY   := GetNextAlias()
Local aAreaSA1  := SA1->( GetArea() )
Local aAreaNUH  := NUH->( GetArea() )
Local aArea     := GetArea()
Local cQuery    := ''
Local cIncSocio := ''
Local cSocio    := ''
Local nQdtLinha := 0
Local nAtOldNU9 := oModelNU9:nLine

cQuery := " SELECT NRI.NRI_COD, NRI.NRI_DESC "
cQuery += "   FROM "+RetSqlName("NRI")+ " NRI "
cQuery += "  WHERE NRI.D_E_L_E_T_ = ' ' "
cQuery += "    AND NRI.NRI_FILIAL = '" + xFilial("NRI") + "' "
cQuery += "    AND ( NRI.NRI_TIPO = '1' OR NRI.NRI_TIPO = '3' )"
cQuery += "    AND NRI.NRI_ATIVO  = '1' "
cQuery += "    AND NRI.NRI_OBRIGA = '1' "

cQuery := ChangeQuery(cQuery , .F.)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

cMsg := STR0022 + CRLF
dbGoTop()
while !(cResQRY)->(EOF())

	nPos      := 0
	nQdtLinha := oModelNU9:GetQtdLine()
	For nLinha := 1 To nQdtLinha
		If oModelNU9:GetValue("NU9_CTIPO", nLinha) == (cResQRY)->NRI_COD
			nPos := nLinha
		EndIf
	Next

	If nPos == 0  .OR. ( nPos > 0 .AND. JModelGoLn(oModelNU9, nPos) .And. oModelNU9:IsDeleted() )
		cMsg +=  (cResQRY)->NRI_COD + " - " +AllTrim( (cResQRY)->NRI_DESC) + ". " + CRLF
		lRet := .F.
	EndIf
	(cResQRY)->( dbSkip() )
End

nQdtLinha := oModelNU9:GetQtdLine()
If nQdtLinha > 0 .AND. lRet
	cMsg := STR0023 +CRLF
	For nLinha := 1 to nQdtLinha
		oModelNU9:GoLine( nLinha )
		if !oModelNU9:IsDeleted()
			cIncSocio := Posicione('NRI',1,xFilial('NRI')+ FwFldGet("NU9_CTIPO",nLinha), 'NRI_INCSOC' )
			If cIncSocio == '1'
				cSocio := Posicione('NUR',1,xFilial('NUR')+ FwFldGet("NU9_CPART",nLinha), 'NUR_SOCIO' )
				IF cSocio <> '1'
					lRet := .F.
					if at( allTrim( FwFldGet("NU9_CTIPO",nLinha) ) , cMsg ) == 0
						cMsg +=  allTrim( FwFldGet("NU9_CTIPO",nLinha) + " - " + FwFldGet("NU9_DTIPO",nLinha) ) + ". "+CRLF
					EndIf
				EndIF
			EndIf
		EndIf
	Next
EndIf

nQdtLinha := oModelNU9:GetQtdLine()
if nQdtLinha > 0 .AND. lRet
	For nLinha := 1 to nQdtLinha
		oModelNU9:GoLine( nLinha )
		if !Empty(FwFldGet("NU9_CTIPO",nLinha))
			nPos := aScan( aParticip, { |aX| aX[1] ==  FwFldGet("NU9_CTIPO",nLinha) } )

			if  !oModelNU9:IsDeleted()
				If nPos > 0
					aParticip[nPos][2] := aParticip[nPos][2] + FwFldGet("NU9_PERC",nLinha)
				Else
					aAdd( aParticip,  { allTrim( FwFldGet("NU9_CTIPO",nLinha) ) , FwFldGet("NU9_PERC",nLinha), allTrim( FwFldGet("NU9_DTIPO",nLinha) )  } )
				EndIf
			EndIf
		EndIF
	Next
	cMsg := STR0024 + CRLF
	nQdtLinha := len(aParticip)
	if  nQdtLinha > 0
		For nLinha := 1 to  nQdtLinha
			nPercent := Posicione('NRI',1,xFilial('NRI')+ aParticip[nLinha][1], 'NRI_SOMAOR' )
			If nPercent > 0
				IF nPercent <> aParticip[nLinha][2]
					lRet := .F.
					cMsg +=  aParticip[nLinha][1] + " - " + aParticip[nLinha][3] + " -> "+ AllTrim(str(nPercent)) + "%. "  +CRLF
				EndIF
			EndIf
		Next
	EndIf

EndIf

oModelNU9:GoLine( nAtOldNU9 )

If !lRet
	JurMsgErro( cMsg )
EndIf

(cResQRY)->( dbCloseArea() )

RestArea(aAreaNUH)
RestArea(aAreaSA1)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148HIST
Atualiza os históricos conforme as alterações na participação do cliente

@Param  oModel	 	objeto com as regras de negócio da tela
@Return lRet	 	  .T./.F. A operação foi bem sucedida ou não

@author David Gonçalves Fernandes
@since 12/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148HIST( oModel )
Local lRet       := .T.
Local oModelNU9 //Participação para o cliente
Local oModelNUD //Hist. participação para o cliente
Local nOperation
Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .T. ) // Habilitar a gravação dos históricos
Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .T. ) // Considerar a alteração dos cadatros ajustando o históricos no mês anterior
Local lHstPartic := SuperGetMV( 'MV_JURHS3',, .T. ) // Utilizar histórico para as participações do cliente e do caso
//	Local cQuery     := ""
//	Local cResQRY    := GetNextAlias()
Local aArea      := GetArea()
Local aAreaSA1   := SA1->( GetArea() )
Local aAreaNUH   := NUH->( GetArea() )
Local nQtLinNU9  := 0
Local nQtLinNUD  := 0
Local nLinha     := 0
Local nLinhaNU9  := 0
Local nLinhaNUD  := 0
Local dData      := date()
Local cAnoMesIni := ""
Local cAnoMesFim := ""
Local cAnoMes	 := ''
Local cMaxAnoMes := ''
//	Local nPosCPART  := 0
//	Local nPosTPORI  := 0
//	Local nPosAMIni  := 0
//	Local nPosAMFim  := 0
//	Local nposSobre  := 0
Local nNU9Line   := 0
Local nNUDLine   := 0
//	Local cAMFimOld  := ''
//	Local cAmIniNew  := ''
//	Local cAmFimNew  := ''
//	Local aAmVerify  :={}
//	Local nI         := 0
//	Local nOperation := 0

if lHstPartic

	oModelNU9 := oModel:GetModel( "NU9DETAIL" )
	oModelNUD := oModel:GetModel( "NUDDETAIL" )

	nNU9Line := oModelNU9:nLine
	nNUDLine := oModelNUD:nLine

	// cria os históricos
	nOperation := oModel:GetOperation()

	If !lUsaHist
		dData   := MsDate()	    // Ver qual data
		cAnoMesINI := AnoMes(dData)

		//Retorna o Menor Ano-Mês que estiver no Grid de histórico
		nQtLinNUD := oModelNUD:GetQtdLine()
		For nLinhaNUD := 1 To nQtLinNUD
			oModelNUD:GoLine( nLinhaNUD )
			if !Empty(oModelNUD:GetValue( "NUD_AMINI" )  ) .AND. (oModelNUD:GetValue( "NUD_AMINI" ) < cAnoMesIni)
				cAnoMesIni := oModelNUD:GetValue( "NUD_AMINI" )
			endif
		Next
	Else
		If !lHstMesAnt
			cAnoMesINI := AnoMes(dData)
			cAnoMesFim := AnoMes(MsSomaMes(dData,-1))
		Else
			cAnoMesINI := AnoMes(MsSomaMes(dData,-1))
			cAnoMesFim := AnoMes(MsSomaMes(dData,-2))
		EndIf
	EndIf

	nQtLinNU9	:= oModelNU9:GetQtdLine()
	if nQtLinNU9 >= 1 .AND. !Empty(oModelNU9:GetValue( "NU9_CPART", 1 )) .AND. !Empty(oModelNU9:GetValue( "NU9_CTIPO", 1 ) )

		For nLinhaNU9 := 1 To nQtLinNU9
			oModelNU9:GoLine(nLinhaNU9)
			nQtlinNUD := oModelNUD:GetQtdLine()
			nLinhaNUD := 0
			nLinha     := 0
			cMaxAnoMes := ''
			//Verifica se a 1ª linha (padrão FW) está vazia
			if nQtLinNUD == 1 .AND. ;
				Empty(oModelNUD:GetValue( "NUD_AMINI" ) ) .AND. ;
				Empty(oModelNUD:GetValue( "NUD_AMFIM" ) ) .AND. ;
				Empty(oModelNUD:GetValue( "NUD_CPART" ) ) .AND. ;
				Empty(oModelNUD:GetValue( "NUD_CTPORI") )
				nLinha := 1
			else
				//Busca o histórico mais recente do registro corrente
				For nLinhaNUD := 1 To nQtLinNUD
					oModelNUD:GoLine( nLinhaNUD )
					if  oModelNUD:GetValue( "NUD_CPART" ) == oModelNU9:GetValue( "NU9_CPART", nLinhaNU9 ) .AND. ;
						oModelNUD:GetValue( "NUD_CTPORI") == oModelNU9:GetValue( "NU9_CTIPO", nLinhaNU9 )
						//Se o maior histórico já estiver encerrado antes do período, não poderá ajustar o ano-mês final
						if Empty(oModelNUD:GetValue( "NUD_AMFIM" )) .OR. (!Empty(oModelNUD:GetValue( "NUD_AMFIM" )) .AND. oModelNUD:GetValue( "NUD_AMFIM" ) >= cAnoMesFim )
							if cMaxAnoMes == ''
								cMaxAnoMes := oModelNUD:GetValue( "NUD_AMINI" )
								if cMaxAnoMes > cAnoMesIni
									cMaxAnoMes := cAnoMesIni
								EndIF
								nLinha := nLinhaNUD
							Elseif cMaxAnoMes < cAnoMesIni //O maior período não pode ser maior do que o atual
								if lUsaHist //se usar histórico localiza a linha com o maior período.
									if oModelNUD:GetValue( "NUD_AMINI" ) >= cMaxAnoMes
										cMaxAnoMes := oModelNUD:GetValue( "NUD_AMINI" )
										nLinha := nLinhaNUD
									EndIf
								else //Senão, localiza a linha com o menor período
									if oModelNUD:GetValue( "NUD_AMINI" ) <= cMaxAnoMes
										cMaxAnoMes := cAnoMesIni
										nLinha := nLinhaNUD
									EndIf
								EndIf
							EndIf
						EndIf
					EndIF
				Next
			EndIf

			if nLinha == 0
				cAnoMes    := cAnoMesINI
				cMaxAnoMes := cAnoMesIni
				oModelNUD:AddLine()

			Else
				//Posiciona na linha do histórico que deve ser alterada
				oModelNUD:GoLine(nLinha)
				if cMaxAnoMes = '' .OR. !lUsaHist
					cAnoMes    := cAnoMesINI
					cMaxAnoMes := cAnoMesINI
				else
					cAnoMes := cMaxAnoMes
				EndIf
				//Verifica que o registro mudou em relação ao histórico
				If !Empty( oModelNUD:GetValue( "NUD_CPART"  )) .AND. ;
					!Empty( oModelNUD:GetValue( "NUD_CTPORI" ))
					if 	(oModelNU9:IsDeleted() .OR.;
						oModelNUD:GetValue( "NUD_PERC"  ) <> oModelNU9:GetValue( "NU9_PERC" , nLinhaNU9 )  .OR. ;
						oModelNUD:GetValue( "NUD_DTINI"  ) <> oModelNU9:GetValue( "NU9_DTINI", nLinhaNU9 )  .OR. ;
						oModelNUD:GetValue( "NUD_DTFIM"  ) <> oModelNU9:GetValue( "NU9_DTFIM", nLinhaNU9 ) )
						//Caso haja diferença, encerra o periodo posicionado e encerra para incluir o novo.
						IF (oModelNUD:GetValue( "NUD_AMINI") <> cAnoMesIni ) .OR. (oModelNU9:IsDeleted() .AND. !Empty(oModelNUD:GetValue( "NUD_AMINI")) )
							IF !( oModelNUD:SetValue( "NUD_AMFIM" ,  If( oModelNUD:GetValue( "NUD_AMINI") > cAnoMesFim, oModelNUD:GetValue( "NUD_AMINI"), cAnoMesFim ) ) )
								lRet := .F.
								oModelNUD:DeleteLine()
								JurMsgErro( STR0028 )//"Erro ao Gravar o histórico da participação do cliente"
							EndIf
							if !oModelNU9:IsDeleted()
								cAnoMes    := cAnoMesINI
								cMaxAnoMes := cAnoMesIni
								oModelNUD:AddLine()
							EndIf
						EndIf
					EndIf

				EndIf

				If oModelNUD:IsDeleted()
					oModelNUD:UnDeleteLine()
				EndIf

			EndIF

			if !oModelNU9:IsDeleted()
				//Insere os dados no registro localizado ou criado
				IF!( oModelNUD:SetValue( "NUD_AMINI" , cAnoMes ) .AND. ;
					oModelNUD:SetValue( "NUD_AMFIM" , '' )         .AND. ;
					oModelNUD:SetValue( "NUD_CPART" , oModelNU9:GetValue( "NU9_CPART", nLinhaNU9 ) ) .AND. ;
					oModelNUD:SetValue( "NUD_CTPORI", oModelNU9:GetValue( "NU9_CTIPO", nLinhaNU9 ) ) .AND. ;
					oModelNUD:SetValue( "NUD_PERC"  , oModelNU9:GetValue( "NU9_PERC" , nLinhaNU9 ) ) .AND. ;
					oModelNUD:SetValue( "NUD_DTINI" , oModelNU9:GetValue( "NU9_DTINI", nLinhaNU9 ) ) .AND. ;
					oModelNUD:SetValue( "NUD_DTFIM" , oModelNU9:GetValue( "NU9_DTFIM", nLinhaNU9 ) ) )
					lRet := .F.
					oModelNUD:DeleteLine()
					JurMsgErro( STR0028 )//"Erro ao Gravar o histórico da participação do cliente"
				EndIf

			EndIf

			//Varre os históricos do registro corrente para retirar inconsistências
			For nLinhaNUD := 1 To nQtLinNUD
				oModelNUD:GoLine( nLinhaNUD )
				if ( !oModelNUD:IsDeleted() .AND. ;
					oModelNUD:GetValue( "NUD_CPART" ) == oModelNU9:GetValue( "NU9_CPART", nLinhaNU9 ) .AND. ;
					oModelNUD:GetValue( "NUD_CTPORI") == oModelNU9:GetValue( "NU9_CTIPO", nLinhaNU9 )  )
					//Periodos antigos em aberto
					if (oModelNUD:GetValue( "NUD_AMINI" ) < cMaxAnoMes) .AND. Empty(oModelNUD:GetValue( "NUD_AMFIM" ))
						IF !( oModelNUD:SetValue( "NUD_AMFIM" , cAnoMesFim ) )
							lRet := .F.
							oModelNUD:DeleteLine()
							JurMsgErro( STR0028  )//"Erro ao Gravar o histórico da participação do cliente"
						EndIf
					EndIf
					//Apaga ano-mês futuro
					if ( oModelNUD:GetValue( "NUD_AMINI" ) > cAnoMesIni ) .OR. ;
						(!Empty(oModelNUD:GetValue( "NUD_AMFIM" )) .AND. oModelNUD:GetValue( "NUD_AMFIM" )  > cAnoMesFim)
						oModelNUD:DeleteLine()
					EndIf
					//Excluídos no mesmo ano-mês
					If( oModelNU9:isDeleted() .AND. ;
						!Empty(oModelNUD:GetValue( "NUD_AMFIM" )) .AND.  oModelNUD:GetValue( "NUD_AMFIM" ) <= oModelNUD:GetValue( "NUD_AMINI" ) )
						oModelNUD:DeleteLine()
					EndIf

				EndIf
			Next //NUD 2
		Next //NU9
	EndIf

	oModelNU9:GoLine(nNU9Line)
	oModelNUD:GoLine(nNUDLine)
EndIf

RestArea( aAreaSA1 )
RestArea( aAreaNUH )
RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} LoadNUD
Faz a carga dos dados da grid do NUD e ordena decrescente pelo ano-mês

@author David Gonçalves Fernandes
@since 15/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadNUD( oGrid )
Local nOperacao := oGrid:GetModel():GetOperation()
Local aStruct   := oGrid:oFormModelStruct:GetFields()
Local nAt       := 0
Local aRet      := {}

If nOperacao <> OP_INCLUIR // <- requer o INCLUDE do "FWMVCDEF.CH"

	aRet := FormLoadGrid( oGrid )

	// Ordena decrescente pelo Ano/Mes
	If ( nAt := aScan( aStruct, { |aX| aX[MODEL_FIELD_IDFIELD] == 'NUD_AMINI' } ) ) > 0
		aSort( aRet,,, { |aX,aY| aX[2][nAt] > aY[2][nAt] } )
	EndIf

EndIf

Return aRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA148ALTCT
Atualiza no contrato as informações alteradas no cadastro do cliente

@author David Gonçalves Fernandes
@since 15/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148ALTCT( aDados )
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaSA1  := SA1->( GetArea() )
Local aAreaNUH  := NUH->( GetArea() )
Local aAreaNXP  := NXP->( GetArea() )
Local aAreaNXG  := NXG->( GetArea() )
Local aAreaNT0  := NT0->( GetArea() )
Local cResQRY   := GetNextAlias()
Local cResNXP		:= GetNextAlias()
Local cResNXG		:= GetNextAlias()
Local cQuery    := ''
Local cQryNXP   := ''
Local cQryNXG		:= ''
Local lAltContr := SuperGetMV( 'MV_JALTCT',, .T. ) // Ajusta nos contratos, os campos correspondentes alterados no cliente
Local lAltClien := .F.
Local nPos      := 0
Local oModel 		:= FWModelActive()

NXP->(DBSetOrder(2))
NXP->(dbGoTop())

If lAltContr .AND. (;
	aScan( aDados,{ | x |  x[1] == 'NUH_CPART'  .OR. ;
	x[1] == 'NUH_CMOE'   .OR. ;
	x[1] == 'NUH_CESCR2' .OR. ;
	x[1] == 'NUH_CRELAT' .OR. ;
	x[1] == 'NUH_CCARTA' .OR. ;
	x[1] == 'NUH_FPAGTO' .OR. ;
	x[1] == 'NUH_CBANCO' .OR. ;
	x[1] == 'NUH_CAGENC' .OR. ;
	x[1] == 'NUH_CCONTA' .OR. ;
	x[1] == 'NUH_CIDIO'  .OR. ;
	x[1] == 'NUH_CIDIO2'}  ) > 0 )
	lAltClien	:= ApMsgYesNo(STR0025) //"Deseja que as alterações sejam refletidas nos contratos do cliente?"
EndIf

if  lAltClien
	cQuery := " SELECT NT0.R_E_C_N_O_  NT0RECNO										 								"
	cQuery += "   FROM "+RetSqlName("NT0")+ " NT0                                 "
	cQuery += "  WHERE NT0.D_E_L_E_T_ = ' '                                        "
	cQuery += "    AND NT0.NT0_FILIAL = '" + xFilial("NT0") + "'                  "
	cQuery += "    AND NT0.NT0_CCLIEN = '"+oModel:GetValue('SA1MASTER','A1_COD') +"' "
	cQuery += "    AND NT0.NT0_ClOJA  = '"+oModel:GetValue('SA1MASTER','A1_LOJA')+"' "

	cQuery := ChangeQuery(cQuery , .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	(cResQRY)->(dbGoTop())
	while !(cResQRY)->(EOF())

		If (cResQRY)->NT0RECNO > 0

			NT0->( dbGoTo( (cResQRY)->NT0RECNO ) )
			RecLock( 'NT0', .F. )

			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CPART'} ) ) > 0
				NT0->NT0_CPART1 := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CESCR2'} ) ) > 0
				NT0->NT0_CESCR := aDados[nPos][3]
			EndIF
			MsUnlock()
		EndIf

		(cResQRY)->(dbskip())
	End

	(cResQRY)->( dbCloseArea() )

	cQryNXP := " SELECT NXP.R_E_C_N_O_  NXPRECNO																	 	"
	cQryNXP += "   FROM "+RetSqlName("NXP")+ " NXP                                 	"
	cQryNXP += "  WHERE NXP.D_E_L_E_T_ = ' '                                        "
	cQryNXP += "    AND NXP.NXP_FILIAL 	= '" + xFilial("NXP") + "'                  "
	cQryNXP += "    AND NXP.NXP_CLIPG 	= '"+oModel:GetValue('SA1MASTER','A1_COD') +"' "
	cQryNXP += "    AND NXP.NXP_LOJAPG = '"+oModel:GetValue('SA1MASTER','A1_LOJA')+"' "

	cQryNXP := ChangeQuery(cQryNXP , .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryNXP),cResNXP,.T.,.T.)

	(cResNXP)->(dbGoTop())
	while !(cResNXP)->(EOF())

		If (cResNXP)->NXPRECNO > 0

			NXP->( dbGoTo( (cResNXP)->NXPRECNO ) )
			RecLock( 'NXP', .F. )

			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CMOE'} ) ) > 0
				NXP->NXP_CMOE := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CRELAT'} ) ) > 0
				NXP->NXP_CRELAT := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_FPAGTO'} ) ) > 0
				NXP->NXP_FPAGTO := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CCARTA'} ) ) > 0
				NXP->NXP_CCARTA := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CBANCO'} ) ) > 0
				NXP->NXP_CBANCO := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CAGENC'} ) ) > 0
				NXP->NXP_CAGENC := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CCONTA'} ) ) > 0
				NXP->NXP_CCONTA := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CIDIO'} ) ) > 0
				NXP->NXP_CIDIO := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CIDIO2'} ) ) > 0
				NXP->NXP_CIDIO2 := aDados[nPos][3]
			EndIF

			MsUnlock()

		EndIf

		(cResNXP)->(dbskip())
	End

	(cResNXP)->( dbCloseArea() )

	cQryNXG := " SELECT NXG.R_E_C_N_O_  NXGRECNO																	 	"
	cQryNXG += "   FROM "+RetSqlName("NXG")+ " NXG                                 	"
	cQryNXG += "  WHERE NXG.D_E_L_E_T_ = ' '                                        "
	cQryNXG += "    AND NXG.NXG_FILIAL 	= '" + xFilial("NXG") + "'                  "
	cQryNXG += "    AND NXG.NXG_CLIPG 	= '"+oModel:GetValue('SA1MASTER','A1_COD') +"' "
	cQryNXG += "    AND NXG.NXG_LOJAPG  = '"+oModel:GetValue('SA1MASTER','A1_LOJA')+"' "
	cQryNXG += "    AND NXG.NXG_CFATAD <> ''"
	cQryNXG += "    AND NXG.NXG_CPREFT  = ''"
	cQryNXG += "    AND NXG.NXG_CFATUR  = ''"

	cQryNXG := ChangeQuery(cQryNXG , .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryNXG),cResNXG,.T.,.T.)

	(cResNXG)->(dbGoTop())
	while !(cResNXG)->(EOF())

		If (cResNXG)->NXGRECNO > 0

			NXG->( dbGoTo( (cResNXG)->NXGRECNO ) )
			RecLock( 'NXG', .F. )

			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CMOE'} ) ) > 0
				NXG->NXG_CMOE := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CRELAT'} ) ) > 0
				NXG->NXG_CRELAT := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_FPAGTO'} ) ) > 0
				NXG->NXG_FPAGTO := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CCARTA'} ) ) > 0
				NXG->NXG_CCARTA := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CBANCO'} ) ) > 0
				NXG->NXG_CBANCO := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CAGENC'} ) ) > 0
				NXG->NXG_CAGENC := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CCONTA'} ) ) > 0
				NXG->NXG_CCONTA := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CIDIO'} ) ) > 0
				NXG->NXG_CIDIO := aDados[nPos][3]
			EndIF
			If (nPos := aScan( aDados,{ | x | x[1] == 'NUH_CIDIO2'} ) ) > 0
				NXG->NXG_CIDIO2 := aDados[nPos][3]
			EndIF

			MsUnlock()

		EndIf

		(cResNXG)->(dbskip())
	End

	(cResNXG)->( dbCloseArea() )

EndIf

RestArea( aAreaNUH )
RestArea( aAreaSA1 )
RestArea( aAreaNXP )
RestArea( aAreaNXG )
RestArea( aAreaNT0 )
RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA148F3NU9
Função para definir a consulta padrão co campo NU9_CPART conforme o
tipo de originação utilziado.
Se a originação permitir a inclusão de sócios, exibirá somente os sócios
caso contrário, exibirá todos os participantes ativos.

@author David Gonçalves Fernandes
@since 15/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148F3NU9()
Local lRet      := .T.
//	Local oModel    := FWModelActive()
Local cTipOrig  := ''
Local cIncSocio := ''

cTipOrig := FwFldGet("NU9_CTIPO")
cIncSocio := Posicione('NRI',1,xFilial('NRI')+ cTipOrig, 'NRI_INCSOC' )

If cIncSocio == '1'
	lRet := JURF3RD0AT('2') //Somente os sócios
Else
	lRet := JURF3RD0AT('1') //Todos os ativos
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA148TPORI
Função para validação do campo NU9_CPART conforme o tipo de originação
utilizado. se a originação permite inclusão somente para sócios ou para
todos os participantes ativos.

@author David Gonçalves Fernandes
@since 15/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148TPORI()
Local cRet      := ''
Local cTipOrig  := ''
Local cIncSocio := ''

cTipOrig := FwFldGet("NU9_CTIPO")
cIncSocio := Posicione('NRI',1,xFilial('NRI')+ cTipOrig, 'NRI_INCSOC' )

If cIncSocio == '1'
	cRet := '2' //Somente os sócios
Else
	cRet := '1' //Todos os ativos
EndIf

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA148VLDCP
Função para validação dos campos o cadastro de cliente

@author David Gonçalves Fernandes
@since 15/10/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148VLDCP(cCampo)
Local lRet      := .T.
Local cMsg := ''
Local oModel := FWModelActive()

if cCampo == 'NUD_AMFIM' .OR.  cCampo == 'NUD_AMINI'
	if !Empty(FWFLDGET('NUD_AMFIM')) .AND. !Empty(FWFLDGET('NUD_AMINI'))
		lRet := ( FWFLDGET('NUD_AMINI')<=FWFLDGET('NUD_AMFIM') )
		cMsg := STR0030//"O ano-mês final deve ser maior do que o final"
	EndIf
ElseIf cCampo == 'NU9_CTIPO'
	lRet := JAVLDCAMPO('NU9DETAIL','NU9_CTIPO','NRI','NRI_ATIVO','1')	 .AND. ( JAVLDCAMPO('NU9DETAIL','NU9_CTIPO','NRI','NRI_TIPO','1') .OR. JAVLDCAMPO('NU9DETAIL','NU9_CTIPO','NRI','NRI_TIPO','3') )
	cMsg := STR0016 //Código inválido
ElseIf cCampo == 'NU9_DTINI' .OR. cCampo == 'NU9_DTFIM'
	if !Empty(FWFLDGET('NU9_DTINI')) .AND. !Empty(FWFLDGET('NU9_DTFIM'))
		lRet := ( FWFLDGET('NU9_DTINI')<FWFLDGET('NU9_DTFIM') )
		cMsg := STR0034 //"A Data Final deve ser maior do que a Data Inicial"
	EndIf
ElseIf cCampo =="NUH_UTEBIL"
	If FWFLDGET("NUH_UTEBIL") = "2" .AND. !Empty( FWFLDGET("NUH_CEMP") )
		oModel:ClearField("NUHMASTER","NUH_CEMP")
		oModel:ClearField("NUHMASTER","NUH_DEMP")
	EndIf

EndIf

if !lRet
	JurMsgErro( cMsg  )
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} Jur148LOk
Validação da data final no cadastro de histórico de Participação do cliente
Validação de linha:
Não permitir inclusão de mais de 1 hist com ano-mês final em branco para o mesmo participante e mesma horiginação
Não permitir inclusão com mesmo ano-mes inicial ou final para o mesmo participante e mesma horiginação
Não permitir históricos futuros
Não permitir períodos sobrepostos

@Return lRet	 	.T./.F. As informações são válidas ou não

@author David Gonçalves Fernandes
@since 04/11/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur148LOk(oGrid, cAliasG)
Local lRet       := .T.
Local aColsOrd   := {}
Local nPosAmIni  := 1
Local nPosAmFim  := 2
Local nPosTPORI  := 3
Local nPosCPART  := 4
Local nAscanNU9  := 0
Local nLinhaNU9  := 0
Local nLinhaNUD  := 0
Local nOperation := oGrid:GetModel():GetOperation()
Local nposSobre  := 0
Local nPosBranco := 0
Local nI         := 0
Local nLines     := 0

If nOperation == 3 .OR. nOperation == 4 //Inclusão (3) ou Alteração (4)

	If cAliasG == "NUD"
	oStructNU9 := oGrid:GetModel():GetModel( "NU9DETAIL" )
	oStructNUD := oGrid:GetModel():GetModel( "NUDDETAIL" )

	nLinhaNU9 := oStructNU9:nLine
	nLinhaNUD := oStructNUD:nLine

		//Valida o preenchimento do participante
		nLines := oStructNUD:GetQtdLine()

		For nI := 1 to nLines
			If !oStructNUD:IsDeleted(nI) .And. !oStructNUD:IsEmpty(nI) .And. Empty(FwFldget("NUD_CPART"))
				lRet := .F.
				JurMsgErro(STR0084) //"O participante não foi preenchido. Verifique!"
				Exit
			EndIf
		Next
		oStructNUD:GoLine(nLinhaNUD)

		If lRet
	//Não permitir históricos Futuros
			If oStructNUD:GetValue(cAliasG+"_AMINI") > AnoMes(MsDate())
		JurMsgErro(STR0032) // "Não é permitido gravar histórico futuros"
		lRet := .F.
	EndIf

			If lRet .AND. !Empty(oStructNUD:GetValue(cAliasG+"_AMFIM")) .AND. oStructNUD:GetValue(cAliasG+"_AMFIM") > AnoMes(MsDate())
		JurMsgErro(STR0032) // "Não é permitido gravar histórico futuros"
		lRet := .F.
	EndIF

	//	Não permitir inclusão de mais de 1 hist com ano-mês final em branco para o mesmo participante e mesma originação
			If lRet .AND. Empty(oStructNUD:GetValue(cAliasG+"_AMFIM"))

				nLines := oStructNU9:GetQtdLine()
				//Se não houver nenhuma participação, exige o preenchimento do ano-mês final
				For nI := 1 To nLines
			If !oStructNU9:IsDeleted() .And. ;
				 oStructNU9:GetValue("NU9_CTIPO", nI) == oStructNUD:GetValue("NUD_CTPORI") .And. ;
				 oStructNU9:GetValue("NU9_CPART", nI) == oStructNUD:GetValue("NUD_CPART")
				nAscanNU9 := nI
			EndIf
		Next

				nLines := oStructNUD:GetQtdLine()
				For nI := 1 To nLines
			If !oStructNUD:IsDeleted() .And. ;
				 Empty(oStructNUD:GetValue("NUD_AMFIM", nI)) .And. ;
				 oStructNUD:GetValue("NUD_AMINI", nI) <> oStructNUD:GetValue("NUD_AMINI") .And. ;
				 oStructNUD:GetValue("NUD_CPART", nI) == oStructNUD:GetValue("NUD_CPART") .And. ;
				 oStructNUD:GetValue("NUD_CTPORI", nI) == oStructNUD:GetValue("NUD_CTPORI")
				nPosBranco := nI
			EndIf
		Next

		If nPosBranco > 0 .OR. (nPosBranco == 0 .AND. nAscanNU9 == 0)
			JurMsgErro(STR0031) // "É preciso preencher o ano-mês final deste histórico"
			lRet := .F.
		Endif
	Endif

	If lRet

		nLines := oStructNUD:GetQtdLine()
		//Não permitir períodos sobrepostos
		For nI := 1 To nLines
			If !oStructNUD:IsDeleted() .And. !oStructNUD:IsEmpty()
				aAdd(aColsOrd, {oStructNUD:GetValue("NUD_AMINI",nI), oStructNUD:GetValue("NUD_AMFIM",nI), ;
							oStructNUD:GetValue("NUD_CTPORI",nI), oStructNUD:GetValue("NUD_CPART",nI)})
			EndIf
		Next
		aSort( aColsOrd,,, { |aX,aY| aX[nPosAmIni] > aY[nPosAmIni] } )

		//Verifica se o ano-mês inicial é menor ou igual a algum ano-mês final de período anterior
		If nPosSobre == 0 .AND. !oStructNUD:IsDeleted() .And. !oStructNUD:IsEmpty() .And. !Empty(oStructNUD:GetValue("NUD_AMFIM"))
			nposSobre :=		ascan(aColsOrd, {|x| x[ nPosCPART ] == oStructNUD:GetValue("NUD_CPART") .AND. 	;
			x[ nPosTPORI ] == oStructNUD:GetValue("NUD_CTPORI").AND.   ;
			x[ nPosAMIni ]   <  oStructNUD:GetValue("NUD_AMINI") .AND. ; //períodos anteriores
			x[ nPosAMFim ]  >= oStructNUD:GetValue("NUD_AMINI") .AND.  ;
			x[ nPosAMIni ] <> x[ nPosAMFim ]				.AND.						    ;
			!x[  len(x)   ] }  )
		EndIf
		//Verifica se o ano-mês final é maior ou igual a algum ano-mês inicial de período posterior
		if nPosSobre == 0 .AND. !oStructNUD:IsDeleted() .And. !oStructNUD:IsEmpty() .And. !Empty(oStructNUD:GetValue("NUD_AMFIM"))
			nposSobre :=		ascan(aColsOrd, {|x| x[ nPosCPART ] == oStructNUD:GetValue("NUD_CPART") .AND. 	;
			x[ nPosTPORI ] == oStructNUD:GetValue("NUD_CTPORI").AND.   ;
			x[ nPosAMIni ]   >  oStructNUD:GetValue("NUD_AMINI") .AND. ; //períodos posteriores
			x[ nPosAMIni ]  <= oStructNUD:GetValue("NUD_AMFIM") .AND.  ;
			x[ nPosAMIni ] <> x[ nPosAMFim ]				.AND.						    ;
			!x[  len(x)   ]  }  )
		EndIf
		//Verifica se o ano-mês inicial do período aberto é menor ou igual a algum ano-mês final
		if nPosSobre == 0 .AND. !oStructNUD:IsDeleted() .And. !oStructNUD:IsEmpty() .And. Empty(oStructNUD:GetValue("NUD_AMFIM"))
			nposSobre :=		ascan(aColsOrd, {|x| x[ nPosCPART ] == oStructNUD:GetValue("NUD_CPART") .AND. 	;
			x[ nPosTPORI ] == oStructNUD:GetValue("NUD_CTPORI").AND.   ;
			x[ nPosAMFim ] >= oStructNUD:GetValue("NUD_AMINI") .AND.   ;
			!Empty( x[ nPosAMFim ] ) .AND.   	                            ; //Períodos fechados
			!x[  len(x)   ] }  )
		EndIf
		//Verifica se o ano-mês inicial é maior que algum ano-mês inicial em aberto
		if nPosSobre == 0 .AND. !oStructNUD:IsDeleted() .And. !oStructNUD:IsEmpty() .And. !Empty(oStructNUD:GetValue("NUD_AMFIM"))
			nposSobre :=		ascan(aColsOrd, {|x| x[ nPosCPART ] == oStructNUD:GetValue("NUD_CPART") .AND. 	;
			x[ nPosTPORI ] == oStructNUD:GetValue("NUD_CTPORI").AND.   ;
			x[ nPosAMIni ] <= oStructNUD:GetValue("NUD_AMINI") .AND.   ;
			Empty( x[ nPosAMFim ] )  .AND.   	                            ; //Período aberto
			!x[  len(x)   ] }  )
		EndIf

		If nposSobre > 0
			lRet := .F.
			JurMsgErro( STR0029  )//"Períodos sobrepostos no histórico das participações"
		EndIf

	EndIf
	oStructNU9:goLine(nLinhaNU9)
	oStructNUD:goLine(nLinhaNUD)
EndIf

	ElseIf cAliasG == "NU9"

		oStructNU9 := oGrid:GetModel():GetModel( "NU9DETAIL" )
		nLinhaNU9 := oStructNU9:nLine
		nLines := oStructNU9:GetQtdLine()

		For nI := 1 to nLines
			If !oStructNU9:IsDeleted(nI) .And. !oStructNU9:IsEmpty(nI) .And. Empty(FwFldget("NU9_CPART"))
				lRet := .F.
				JurMsgErro(STR0084) //"O participante não foi preenchido. Verifique!"
				Exit
			EndIf
		Next

		oStructNU9:GoLine(nLinhaNU9)

	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J148VLDCP
Função para validar os campos do cliente pelo dicionário

@author David G. Fernandes
@since 05/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J148VLDCP(cCampo)
Local lRet := .T.
Local cMsg := ""

If cCampo == "NUH_DIAVEN"
	If !Empty(FwFldGet("NUH_DIAVEN"))
		lRet := FwFldGet("NUH_DIAVEN") >= 1 .AND. FwFldGet("NUH_DIAVEN") <= 31
		cMsg := STR0037 //"O dia deve estar entre 1 e 31"
	EndIf

ElseIf cCampo == "NUH_DIAEMI"
	If !Empty(FwFldGet("NUH_DIAEMI"))
		lRet := FwFldGet("NUH_DIAEMI") >= 1 .AND. FwFldGet("NUH_DIAEMI") <= 31
		cMsg := STR0037 //"O dia deve estar entre 1 e 31"
	EndIf
EndIf

If !lRet
	JurMsgErro(cMsg)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J148PREVAL
Altera a propriedade dos campos como nao obrigatorio.
Quando o cliente for do tipo "Exportacao".

@author Andre Godoi
@since 16/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J148PREVAL( oStructSA1, oStructNUH )
Local lOk        := !FwFldGet("A1_TIPO")== "X"
Local lRet       := .T.

//oStructSA1:SetProperty('A1_END',     MODEL_FIELD_OBRIGAT, lOk )
//oStructSA1:SetProperty('A1_EST',     MODEL_FIELD_OBRIGAT, lOk )
//oStructSA1:SetProperty('A1_COD_MUN', MODEL_FIELD_OBRIGAT, lOk )
//oStructSA1:SetProperty('A1_MUN',     MODEL_FIELD_OBRIGAT, lOk )
//oStructSA1:SetProperty('A1_CGC',     MODEL_FIELD_OBRIGAT, lOk )
oStructNUH:SetProperty('NUH_ENDI',   MODEL_FIELD_OBRIGAT, !lOk )

/*
If !lOk
	oStructSA1:SetProperty('A1_EST',     MODEL_FIELD_VALID, {|| .T. } )
	oStructSA1:SetProperty('A1_COD_MUN', MODEL_FIELD_VALID, {|| .T. } )
EndIf
*/

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA148DELAC8
Validacao da delecao do Contato

@author Ernani Forastieri
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148DELAC8(oModelGrid, nLine, nOpc, cField, xValue, xCurrentValue)
Local cContato := ''
Local cCliente := ''
Local cLoja    := ''
Local cQuery   := ''
Local lRet     := .T.
Local cTmp     := ''
Local aArea    := {}
Local oModel   := FWModelActive()

Default oModelGrid := oModel:GetModel( 'AC8DETAIL' )
Default nOpc 			 := ""

	If !oModelGrid:IsInserted()

		aArea    := GetArea()
		cContato := oModelGrid:GetValue( 'AC8_CODCON' )
		cCliente := oModel:GetValue( 'SA1MASTER', 'A1_COD' )
		cLoja    := oModel:GetValue( 'SA1MASTER', 'A1_LOJA' )

		cQuery   += "SELECT 'NXG' TABELA FROM " + RetSqlName( 'NXG' ) + " NXG "   //Pré-Fatura
		cQuery   += " WHERE NXG.NXG_FILIAL = '" + xFilial( 'NXG' ) + "' "
		cQuery   += " AND NXG.NXG_CCONT  = '" + cContato + "' "
		cQuery   += " AND NXG.NXG_CLIPG  = '" + cCliente + "' "
		cQuery   += " AND NXG.NXG_LOJAPG = '" + cLoja + "' "
		cQuery   += " AND NOT EXISTS (SELECT NX0.R_E_C_N_O_ FROM "
		cQuery   +=     " "+ RetSqlName( 'NX0' ) + " NX0 "
		cQuery   += 	" WHERE NX0.NX0_FILIAL = '" + xFilial( 'NX0' ) + "' "
		cQuery   +=     " AND NX0.NX0_SITUAC = '1' "
		cQuery   +=     " AND NX0.NX0_COD = NXG.NXG_CPREFT "
		cQuery   +=     " AND NX0.D_E_L_E_T_ = ' ') "
		cQuery   += " AND NXG.D_E_L_E_T_ = ' ' "
		cQuery   += "UNION "
		cQuery   +=	"SELECT 'NXP' TABELA FROM " +  RetSqlName( 'NXP' ) + " NXP "  //Contrato
		cQuery   +=	" WHERE NXP.NXP_FILIAL  = '" + xFilial( 'NXP' ) + "' "
		cQuery   +=	"	AND NXP.NXP_CCONT   = '" + cContato + "' "
		cQuery   +=	"	AND NXP.NXP_CLIPG   = '" + cCliente + "' "
		cQuery   +=	"	AND NXP.NXP_LOJAPG  = '" + cLoja + "' "
		cQuery   +=	"	AND NXP.D_E_L_E_T_ = ' ' "
		cQuery   += "UNION "
		cQuery   +=	"SELECT 'NVN' TABELA FROM " +  RetSqlName( 'NVN' ) + " NVN "  //Encaminhamento de Fatura
		cQuery   +=	" WHERE NVN.NVN_FILIAL = '" + xFilial( 'NVN' ) + "' "
		cQuery   +=	"  AND NVN.NVN_CCONT = '" + cContato + "' "
		cQuery   +=	"  AND NVN.NVN_CLIPG = '" + cCliente + "' "
		cQuery   +=	"  AND NVN.NVN_LOJPG = '" + cLoja + "' "
		cQuery   +=	"  AND NVN.D_E_L_E_T_ = ' ' "
		cQuery   += "UNION "
		cQuery   +=	"SELECT 'NXA' TABELA FROM " +  RetSqlName( 'NXA' ) + " NXA "  //Encaminhamento de Fatura
		cQuery   +=	" WHERE NXA.NXA_FILIAL = '" + xFilial( 'NXA' ) + "' "
		cQuery   +=	"  AND NXA.NXA_CCONT = '" + cContato + "' "
		cQuery   +=	"  AND NXA.NXA_CLIPG = '" + cCliente + "' "
		cQuery   +=	"  AND NXA.NXA_LOJPG = '" + cLoja + "' "
		cQuery   +=	"  AND NXA.D_E_L_E_T_ = ' ' "


		cQuery := ChangeQuery(cQuery, .F.)

		cTmp     := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmp,.T.,.T.)

		If !(cTmp)->( EOF() )
			If (!nOpc == "CANSETVALUE" .AND. xValue <> xCurrentValue .And. cField == 'AC8_CODCON') .Or. nOpc == "DELETE"
				lRet := .F.
			EndIf

			cMsg := STR0041 + (cTmp)->TABELA+' - '+ Capital(AllTrim( INFOSX2( (cTmp)->TABELA, 'X2_NOME' )))+'.'   //#"Violação de Integridade. Foi encontrada referência deste contato na tabela "

		EndIf

		(cTmp)->( dbCloseArea() )

		If !lRet
			JurMsgErro(cMsg +CRLF+CRLF+ STR0068) //# "Este contato não pode ser alterado ou excluido!"
		EndIf

		RestArea( aArea )

	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J148ALTCON
Validacao da delecao do Contato

@author Ernani Forastieri
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J148ALTCON()
Local lRet      := .T.
Local oModel    := FWModelActive()
Local oModelAC8 := oModel:GetModel( 'AC8DETAIL' )

//	lRet := oModelAC8:IsInserted()
//	If !lRet
		lRet := JA148DELAC8(oModelAC8, , , .T.)
//	EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148UPDGR
Função responsavel por atualizar o campo GRUPO das seguintes tabelas
	NVE -	Caso 											==> INDICE 01 -- NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
	NT0 - Contratos 								==> INDICE 05 -- NT0_FILIAL+NT0_CCLIEN+NT0_CLOJA
	NVV - Fatura Adicional 					==> INDICE 02 -- NVV_FILIAL+NVV_CCLIEN+NVV_CLOJA+NVV_PARC
	NWF - Controle de Adiantamentos ==> INDICE 02 -- NWF_FILIAL+NWF_CGRPCL+NWF_CCLIEN+NWF_CLOJA
	NVY - Despesa 									==> INDICE 02 -- NVY_FILIAL+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO
	NV4 - Lançamento Tabelado 	 		==> INDICE 02 -- NV4_FILIAL+NV4_CCLIEN+NV4_CLOJA+NV4_CCASO
	NXA - Operação em Fatura 		 		==> INDICE 06 -- NXA_FILIAL+NXA_CGRPCL+NXA_CCLIEN+NXA_CLOJA
	NX0 - Operação em Pré-fatura 		==>	INDICE 03 -- NX0_FILIAL+NX0_CCLIEN+NX0_CLOJA
	NUE - Time Sheet						 		==> INDICE 02 -- NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO

@author Adalberto de Sousa Monteiro
@since 04/11/10
@version 1.0
/*/
//-------------------------------------------------------------------//
Static Function JA148UPDGR( oModel, cTabela, cCampo, cCliente, cLoja)
Local aArea    := GetArea()
Local aAreaTab := (cTabela)->(GetArea())
Local cQuery   := ""
Local cResQRY  := GetNextAlias()
Local cGrupo   := oModel:GetValue("SA1MASTER","A1_GRPVEN")

cQuery := " SELECT " + cTabela +".R_E_C_N_O_ RECNOTAB "
cQuery += " FROM " + RetSqlName(cTabela) + " " + cTabela
cQuery += " WHERE " + cTabela +"." + cTabela +"_FILIAL = '" + xFilial( cTabela ) + "' "
cQuery +=   " AND " + cTabela +"." + cCliente +" = '" + oModel:GetValue("SA1MASTER","A1_COD") + "' "
cQuery +=   " AND " + cTabela +"." + cLoja +" = '" + oModel:GetValue("SA1MASTER","A1_LOJA") + "' "
cQuery +=   " AND " + cTabela +".D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery, .F.)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

While !(cResQRY)->(Eof())
	(cTabela)->(dbGoto((cResQRY)->(RECNOTAB)))
	RecLock(cTabela,.F.)
	&(cTabela+"->"+cCampo) := cGrupo
	(cTabela)->(MsUnLock())
	(cResQRY)->(dbSkip())
EndDo

(cResQRY)->(dbCloseArea())

RestArea( aAreaTab )
RestArea( aArea )

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} JA148Cont
Validação dos campos de Contatos - AC8
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 13/11/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148Cont()
Local oModel     := FWModelActive()
Local oModelAC8  := oModel:GetModel('AC8DETAIL')
Local aArea      := GetArea()
Local nContato   := 0
Local lRet       := .T.
Local nI

For nI := 1 To oModelAC8:GetQtdLine()
 oModelAC8:GoLine( nI )

  If !oModelAC8:IsDeleted() .and. !Empty(oModelAC8:GetValue('AC8_CODCON'))
		nContato++
	EndIf
Next

If nContato == 0
	JurMsgErro(STR0042)
	lRet:= .F.
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA148NUH
Inicializa os campos da NUH na alteracao
@author Ernani Forastieri
@since 23/12/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148NUH( oModel )
Local aArea      := GetArea()
Local aAreaNUH   := NUH->( GetArea() )
Local aCampos    := {}
Local nI         := 0
Local nOperation := oModel:GetOperation()
Local oModelNUH
Local xInit      := ""

If nOperation == MODEL_OPERATION_UPDATE
	oModelNUH := oModel:GetModel( 'NUHMASTER')

	NUH->( dbSetOrder( 1 ) )
	If !NUH->( dbSeek( xFilial( 'NUH' ) + oModel:GetValue( 'SA1MASTER', 'A1_COD' ) + oModel:GetValue( 'SA1MASTER',  'A1_LOJA' ) ) )
		aCampos := oModelNUH:GetStruct():GetFields()

		For nI :=  1 to Len( aCampos )
			If aCampos[nI][MODEL_FIELD_INIT] <> NIL
				xInit := oModelNUH:InitValue( aCampos[nI][MODEL_FIELD_IDFIELD] )
				If !Empty( xInit )
					oModelNUH:LoadValue( aCampos[nI][MODEL_FIELD_IDFIELD], xInit )
				EndIf
			EndIf
		Next
	EndIf
EndIf

RestArea( aAreaNUH )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA148VEBIL
Validação para ao alterar o cliente para utilizar e-billing, verificar
se há time-sheets com os campos de fase e tarefa sem preenchimento

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/05/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148VEBIL()
Local cQuery  := ''
Local cResQRY := GetNextAlias()
Local lRet    := .T.
Local cCliente:= FwFldGet("A1_COD")
Local cLoja   := FwFldGet("A1_LOJA")
Local nQtde   := 0
Local aEbil		:= {}

If FwFldGet("NUH_UTEBIL") == "1"

	cQuery := " SELECT COUNT(NUE.NUE_COD) COUNTNUE "
	cQuery += "   FROM "+RetSqlName("NUE")+" NUE "
	cQuery += "  WHERE NUE.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NUE.NUE_FILIAL = '" + xFilial( "NUE" ) + "' "
	cQuery += "    AND NUE.NUE_CCLIEN = '" + cCliente  + "' "
	cQuery += "    AND NUE.NUE_CLOJA  = '" + cLoja + "' "
	cQuery += "	   AND NUE.NUE_SITUAC = 1"  //Situação: Pendente
	cQuery += "    AND NUE.NUE_CFASE  = '' "
	cQuery += "    AND NUE.NUE_CTAREF = '' "

	cQuery := ChangeQuery(cQuery, .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	nQtde := (cResQRY)->COUNTNUE

	If (cResQRY)->COUNTNUE > 0
		Alert( STR0046 +  AllTrim( Str( (cResQRY)->COUNTNUE ) ) + STR0047 ) // "Existem "###" time-sheets sem fase/tarefa. Por favor, selecionar na tela seguinte as informações para preenchimento!"
		aEbil := JA148AEBIL(cCliente,cLoja,FwFldGet("NUH_CEMP"))
		lRet 	:= aEbil[1]

		If lRet
			lRet := JA148REbil(aEbil[3],aEbil[4],aEbil[5],aEbil[6],aEbil[7])
		EndIf
	EndIf

	dbSelectArea(cResQRY)
	dbCloseArea()

	If !lRet
		JurMsgErro(STR0051)
	ElseIf nQtde > 0
		MsgAlert(STR0052)
	EndIf

Endif
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA148AEBIL
Tela para escolha da fase e tarefa e atividade e-billing para preenchimento nos
time-sheets

@param  cCliente  Código do cliente
@param  cLoja     Código da loja
@param  cDocEbi   Código do documento e-billing do cliente
@param  lEb        Se .T. indica que mesmo a fase, tarefa e atividade Ebil. esiverem preenchidos
					Irá substituir os valores para gravar os novos que estão sendo passados.

@param cTSCod      Codigo do Time-sheet
@param cNewCodTS   Codigo do Novo Time-sheet

@Return aRet       Array com as informaçoes digitadas na tela


@author Juliana Iwayama Velho
@since 27/05/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148AEBIL(cCliente,cLoja,cDocEbi,lEb,cTSCod, cNewCodTS)
Local lRet        := .F.
Local aArea       := GetArea()
Local oGetFase    := Nil
Local oDesFase    := Nil
Local oGetTar     := Nil
Local oDesTar     := Nil
Local oGetAtiv    := Nil
Local oDesAtiv    := Nil
Local oDlg        := Nil
Local aEbil       := {}
Local cOrigem     := 'JA148AEBIL'
Local oLayer      := FWLayer():new()
Local oMainColl   := Nil

Private cFaseTS   := CriaVar('NUE_CFASE',  .F. )
Private cTarefaTS := CriaVar('NUE_CTAREF', .F. )
Private cAtivEBTS := CriaVar('NUE_CTAREB', .F. )

Default lEb       := .F.
Default cTsCod    := ''
Default cNewCodTS := ''

Default cDocEbi    := JAEMPEBILL(cCliente,cLoja)


DEFINE MSDIALOG oDlg TITLE STR0048 FROM 0,0 TO 260, 450  PIXEL //Define fase/tarefa e-billing

oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
oMainColl := oLayer:GetColPanel( 'MainColl' )


oGetFase := TJurPnlCampo():New(005,006,085,022, oMainColl, ,'NUE_CFASE', {|| },{|| },Nil,Nil,Nil,'NRYNUH' ) //"Fase"
oGetFase:oCampo:bValid := {|| IIf( Empty(oGetFase:Valor).Or.JAEBILLCPO(cCliente, cLoja, cFaseTS,,,.F.),.T.,(lRet := JurMsgErro(STR0054, cOrigem, STR0053)) )  }
oGetFase:SetChange({|| (cFaseTS := oGetFase:Valor, oDesFase:Valor := J148DesEbi('1', cDocEbi, cFaseTS), oDesFase:Refresh(), oGetTar:Limpar(), oGetTar:Refresh(), oDesTar:Limpar(), oDesTar:Refresh() ) })

oDesFase := TJurPnlCampo():New(005,095,120,022, oMainColl, ,'NUE_DFASE', {|| },{|| },Nil,Nil,Nil, ) //"Descr Fase"
oDesFase:Enable(.F.)

oGetTar := TJurPnlCampo():New(035,006,085,022, oMainColl, ,'NUE_CTAREF', {|| },{|| },Nil,Nil,Nil,'NRZNUH' ) //"Tarefa"
oGetTar:oCampo:bValid := {|| IIf( Empty(oGetTar:Valor).Or.JAEBILLCPO(cCliente, cLoja, cFaseTS, cTarefaTS,,.F.),.T.,(lRet := JurMsgErro(STR0055, cOrigem, STR0053)) )  }
oGetTar:SetChange({|| (cTarefaTS := oGetTar:Valor, oDesTar:Valor := J148DesEbi('2', cDocEbi, cFaseTS, cTarefaTS), oDesTar:Refresh()) })
oGetTar:oCampo:bWhen  := {|| !Empty(cFaseTS)}
oGetTar:Refresh()

oDesTar := TJurPnlCampo():New(035,095,120,022, oMainColl, ,'NUE_DTAREF', {|| },{|| },Nil,Nil,Nil, ) //"Descr Fase"
oDesTar:Enable(.F.)


oGetAtiv := TJurPnlCampo():New(065,006,085,022, oMainColl, ,'NUE_CTAREB', {|| },{||  },Nil,Nil,Nil,'NS0NUH' ) //"Atividade"
oGetAtiv:oCampo:bValid := {|| IIf( Empty(oGetAtiv:Valor).Or.JAEBILLCPO(cCliente, cLoja, cFaseTS,cTarefaTS,cAtivEBTS,.F.),.T.,(lRet := JurMsgErro(STR0056, cOrigem, STR0053)) )  }
oGetAtiv:SetChange({|| (cAtivEBTS := oGetAtiv:Valor, oDesAtiv:Valor := J148DesEbi('3', cDocEbi, , , cAtivEBTS), oDesAtiv:Refresh()) })
oGetAtiv:oCampo:bWhen  := {|| !Empty(cTarefaTS)}
oGetAtiv:Refresh()

oDesAtiv := TJurPnlCampo():New(065,095,120,022, oMainColl, ,'NUE_DTAREB', {|| },{|| },Nil,Nil,Nil, ) //"Descr Fase"
oDesAtiv:Enable(.F.)

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| (Iif(lRet := J148VldEbi(cCliente, cLoja, cFaseTS, cTarefaTS, cAtivEBTS), oDlg:End(), Nil) )},;
																{|| (lRet := .F.,oDlg:End())},, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

If lRet
	If Empty(cTSCod) .And. !Empty(cNewCodTS)
		cTSCod := cNewCodTS
	EndIf
EndIf

aEbil := {lRet,cTSCod,cCliente,cLoja,cFaseTS,cTarefaTS,cAtivEBTS,lEb}

RestArea( aArea )

Return aEbil


//-------------------------------------------------------------------
/*/{Protheus.doc} J148VldEbi(cCliente, cLoja, cFase, cTarefa, cAtivid)
Rotina para validar a fase, tarefa ou atividade e-billing

@param cCliente   Código do cliente
@param cLoja      Código da loja
@param cFase      Código da fase e-billing
@param cTarefa    Código da tarefa e-billing
@param cAtivid    Código da atividade e-billing

@author Luciano Pereira dos Santos
@since 27/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J148VldEbi(cCliente, cLoja, cFase, cTarefa, cAtivid)
Local cOrigem := 'JA148AEBIL'
Local lRet    := .F.

If Empty(cFase) .Or. Empty(cTarefa) .Or. Empty(cAtivid)
	ApMsgStop(STR0053, cOrigem)
	lRet := .F.
Else
	lRet := JAEBILLCPO(cCliente, cLoja, cFase, cTarefa, cAtivid,.T.)
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J148DesEbi(cTipo, cDocEbi, cFase, cTarefa, cAtivid)
Rotina para retornar a descrição do codigo da fase, tarefa ou atividade e-billing

@Param   cTipo      Tipo de retorno:  1-Descr. fase, 2-Descr. Tarefa, 2-Descr Atividade
@Param   cDocEbi    Código do documento e-billing
@param   cFase      Código da fase e-billing
@param   cTarefa    Código da tarefa e-billing
@param   cAtivid    Código da atividade e-billing

@Return  cRet       Descrição conforme o paramentro cTipo

@author Luciano Pereira dos Santos
@since 27/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J148DesEbi(cTipo, cDocEbi, cFase, cTarefa, cAtivid)
Local aArea    := GetArea()
Local aAreaNRY := NRY->( GetArea() )
Local cRet     := ""
Local cCodEbi  := ""

Default cTipo := ""

Do Case
Case cTipo == '1'
	cRet  := JurGetDados("NRY",5, xFilial("NRY")+ cFase + cDocEbi,"NRY_DESC")

Case cTipo == '2'

	NRY->( dbSetOrder(1) )
	If NRY->( dbSeek( xFilial('NRY') + cDocEbi ) )

		While !NRY->(EOF()) .AND. NRY->NRY_CDOC == cDocEbi
			If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
				cCodEbi := NRY->NRY_COD
				Exit
			EndIf
			NRY->( dbSkip() )
		End
	EndIf

	cRet := JurGetDados("NRZ",2, xFilial("NRZ")+ cDocEbi + cCodEbi + cTarefa ,"NRZ_DESC")

Case cTipo == '3'

	cRet := JurGetDados('NS0',2, xFilial('NS0') + cDocEbi + cAtivid, 'NS0_DESC')

Otherwise

	cRet := ""

EndCase

RestArea(aAreaNRY)
RestArea(aArea)

Return cRet



//-------------------------------------------------------------------
/*/ { Protheus.doc } JA148VTAEB()
Filtro de tarefa de e-billing

@Param    cDoc   	Número do documento
@Param    cFaseTaf  Código da fase relacionada a tarefa

@author Juliana Iwayama Velho
@since 27/05/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148VTAEB()
Local cFase    := ''
Local aArea    := GetArea()
//Local cCliente := FwFldGet("A1_COD")
//Local cLoja    := FwFldGet("A1_LOJA")
Local cCliente := SA1->A1_COD
Local cLoja    := SA1->A1_LOJA
Local cDoc     := JAEMPEBILL(cCliente,cLoja)

NRY->( dbSetOrder( 1 ) )
NRY->( dbSeek( xFilial('NRY') + cDoc ) )

While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDoc
	If AllTrim(NRY->NRY_CFASE) == AllTrim(cFaseTS)
		cFase := AllTrim(NRY->NRY_COD)
		Exit
	EndIf
	NRY->( dbSkip() )
End
restArea( aArea )
Return cFase

//-------------------------------------------------------------------
/*/ { Protheus.doc } J148HTNUD(oModel)
Rotinas de histórico para Participação no Cliente

@author Jacques Alves Xavier
@since 23/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J148HTNUD(oModel)
Local lRet      := .T.
Local oModelNU9 := oModel:GetModel("NU9DETAIL")
Local oModelNUD := oModel:GetModel("NUDDETAIL")
Local nQtdNU9   := oModelNU9:Length()
Local nQtdNUD   := oModelNUD:Length()
Local nQtd      := nQtdNU9
Local nI        := 0
Local nY        := 0
Local nSucesso  := 0
Local lUsaHist  := SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos

For nI := 1 to nQtdNU9
	oModelNU9:GoLine(nI)
	If !oModelNU9:IsDeleted()
		If JMdlNewLine(oModelNU9)
			nSucesso += 1
		ElseIf JURHIST(oModel, "NU9DETAIL", "NUDDETAIL", ;
				{"NU9_CPART","NU9_CTIPO" ,"NU9_PERC","NU9_DTINI","NU9_DTFIM", "NU9_COD", "NU9_SIGLA"}, ;
				{"NUD_CPART","NUD_CTPORI","NUD_PERC","NUD_DTINI","NUD_DTFIM", "NUD_COD", "NUD_SIGLA"}, ;
				, ;
				"NU9_SIGLA", ;
				"NUD_SIGLA")
			nSucesso += 1
		EndIf
	ElseIf oModelNU9:IsDeleted() .and. !lUsaHist //Ch 7719 - apagar o hist. do part. conforme parametro
		For nY :=  1 to nQtdNUD
			If oModelNUD:GetValue( "NUD_CPART", nY )  == oModelNU9:GetValue("NU9_CPART")
				oModelNUD:GoLine(nY)
				oModelNUD:DeleteLine()
			EndIf
		Next nY
		nQtd -= 1
	Else
		nQtd -= 1
	EndIF

Next

lRet := nSucesso == nQtd

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J148VLPER(oModel)
Rotinas de histórico para Participação no Cliente

@author Jacques Alves Xavier
@since 23/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J148VLPER(oModel)
Local lRet       := .T.
Local lHstPartic := SuperGetMV( 'MV_JURHS3',, .T. )
Local oModelNU9  := oModel:GetModel('NU9DETAIL')
Local oModelNUD  := oModel:GetModel('NUDDETAIL')
Local nQtdNU9    := 0
Local nQtdNUD    := 0
Local nI         := 0
Local nValNU9    := 0
Local nValNUD    := 0

If lRet .And. (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4)
	nQtdNU9 := oModelNU9:GetQtdLine()
	For nI := 1 To nQtdNU9
		oModelNU9:GoLine( nI )
		If !oModelNU9:IsDeleted( nI )
			nValNU9 := nValNU9 + FwFldGet("NU9_PERC")
		EndIf
	Next nI

	If nValNU9 > 100.00
		lRet := .F.
		JurMsgErro(STR0057 + AllTrim(Str(nValNU9)))	// "A soma de participação deve ser maior que 100%. " +CRLF+ "Valor atual: "
    EndIf

	If lRet .And. lHstPartic
	  nQtdNUD := oModelNUD:GetQtdLine()
		For nI := 1 To nQtdNUD
			oModelNUD:GoLine( nI )
			If !oModelNUD:IsDeleted( nI ) .And. Empty(oModelNUD:GetValue("NUD_AMFIM"))
				nValNUD := nValNUD + FwFldGet("NUD_PERC")
			EndIf
		Next nI

		If nValNUD > 100.00
			lRet := .F.
			JurMsgErro(STR0057 + AllTrim(Str(nValNUD)))	// "A soma de participação deve ser maior que 100%. " +CRLF+ "Valor atual: "
		EndIf
	EndIf
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA148REbil()
Verificação para Clientes Ebilling

@author Jorge Luis Branco Martins Junior
@since 06/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA148REbil(cCliente,cLoja,cFase,cTarefa,cAtivi)
Local aArea  := GetArea()
Local lRet	 := .T.

dbSelectArea('NUE')
NUE->( dbSetOrder(2) )
	If NUE->( dbSeek(xFilial("NUE") + cCliente + cLoja))
		While !NUE->( EOF() ) .AND. NUE->NUE_CCLIEN == cCliente .AND. NUE->NUE_CLOJA == cLoja
			If NUE->NUE_SITUAC == '1'
				RecLock( 'NUE', .F. )
				NUE->NUE_CFASE  := cFase
				NUE->NUE_CTAREF	:= cTarefa
				NUE->NUE_CTAREB := cAtivi
  			MsUnlock()

  			//Grava na fila de sincronização a alteração
				J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
			EndIf
			NUE->( dbSkip() )
		End
	EndIf

RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA148Caso()
Ajuste da tabela de honorários dos casos

@author David Fernandes
@since 07/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA148Caso(oModel, cTabOld )
Local lRet 		:= .T.
Local aArea 	:= GetArea()
Local aAreaNVE	:= NVE->(GetArea())
Local oModelNVE := FWLoadModel("JURA070")
Local nCount	:= 0
Local cMsg      := ""

	NVE->(dbSetOrder(1))
	NVE->(dbSeek(xFilial("NVE")+oModel:GetValue("SA1MASTER","A1_COD")+oModel:GetValue("SA1MASTER","A1_LOJA")))
	While ( NVE->(NVE_CCLIEN+NVE_LCLIEN) == oModel:GetValue("SA1MASTER","A1_COD")+oModel:GetValue("SA1MASTER","A1_LOJA")  )

		If NVE->NVE_CTABH == cTabOld
			oModelNVE:SetOperation(MODEL_OPERATION_UPDATE)
			oModelNVE:Activate()
			JA070MsgRun(.T.)
			oModelNVE:SetValue("NVEMASTER", "NVE_CTABH", oModel:GetValue("NUHMASTER","NUH_CTABH"))

			If !(oModelNVE:VldData() .And. oModelNVE:CommitData())
				cMsg += NVE->NVE_NUMCAS + CRLF
				lRet := .F.
			Else
				nCount += 1
			EndIF
			JA070MsgRun(.F.)
			oModelNVE:DeActivate()

		EndIf

		NVE->(dbSkip())
	End
 	
 	If !lRet
		MsgAlert( STR0062 + CRLF + cMsg + STR0089 ) //"Falha ao ajustar o(s) seguinte(s) caso(s): " + cMsg + "Verifique!"
	Else
		MsgInfo( STR0063 + Alltrim(str(nCount)) ) // "Núm. de casos alterados: "
	EndIf

	RestArea(aAreaNVE)
	RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J148LdCas()
Função para verificar o status do combo "Caso Aut", variando-se
de acordo com o valor do combo "Cria Caso"

@param nOP  		Indica de onde vem a chamada para a função.
					(1= Inicializador padrão do campo "NUH_CASAUT"
					 2= Gatilho do campo NUH_AJNV para o campo NUH_CASAUT)
@param nStCriaCas	 É o conteudo do combo NUH_AJNV (Cria Caso?)

@author Rafael Rezende Costa
@since 09/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J148LdCas(nOp,nStCriaCas)
Local lRet := .F.

Default nOp:= '0'
Default nStCriaCas := 0
	If INCLUI()
		IF nOp == '1'
			lRet := IIF(nStCriaCas == '1',.T.,.F.)
		ElseIF nOp == '2'
			lRet := IIF(nStCriaCas == '1',.T.,.F.)
		ENDIF
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J148VConta
Valida a aba de contatos, para que não seja escolhido um contato
que esteja inativo.

@author Rafael Rezende Costa
@since 23/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J148VConta(oModel)
Local lRet	:= .T.
Local cSit	:= ''
Local cContato	:= ''
Local nI :=0
Local oMAC8
Local cCod

Default oModel := NIL

	If oModel <> NIL
		oMAC8:= oModel:GetModel("AC8DETAIL")

		For nI := 1 To oMAC8:GetQtdLine()
			if oMAC8:IsUpdated(nI) .and. !oMAC8:IsDeleted(nI)

				cCod := oMAC8:GetValue("AC8_CODCON",nI)

				If !Empty(cCod)
					 cSit 	  :=  JurGetDados("SU5",1, xFilial("SU5")+cCod, "U5_ATIVO")

					If cSit == '2' // Inativo no cadastro
						cContato:= JurGetDados("SU5",1,xFilial("SU5")+cCod,"U5_CONTAT")
						cContato:= Alltrim(cContato)

						lRet := .F.

						IF !EMPTY( cContato )
							//JurMsgErro("O Contato de número "+ alltrim(cCod) + " ( "+cContato  +" ) não pode ser utilizado porque está inativo...")
							JurMsgErro(STR0073+ alltrim(cCod) + STR0074 +cContato  +STR0075 + STR0076)
						Else
							//JurMsgErro("O Contato de número "+ alltrim(cCod) + " não pode ser utilizado porque está inativo...")
							JurMsgErro(STR0073+ alltrim(cCod) + STR0076)
						EndIF

					    EXIT
					EndIf
				EndIf

			EndIf
		Next

	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J148vTpSer
Verifica se os campos de tipo de serviço podem ser preenchidos dependendo do parametro de fluxo de correspondente.
Uso nos campos NZB_CTPSER\NZB_REEMBO\NRO_CTPSER
@return 	lRet - .T./.F. As informações são válidas ou não
@author		Rafael Tenorio da Costa
@since 		27/04/15
@version	1.0
/*/
//-------------------------------------------------------------------
Function J148vTpSer(cConteudo)

	Local lRet     		:= .T.
	Local nFlxCorres	:= SuperGetMV("MV_JFLXCOR", , 1)	//Fluxo de correspondente por Follow-up ou Assunto Jurídico? (1=Follow-up ; 2=Assunto Jurídico)"

	If nFlxCorres == 2

		If !Empty(cConteudo)
			JurMsgErro(STR0082)		//Fluxo de correspondente configurado para ser preenchido no Assunto Jurídico, por isso esse campo não deverá ser preenchido. Verifique o parâmetro MV_JFLXCOR."
			lRet := .F.
		EndIf
	EndIf

Return lRet