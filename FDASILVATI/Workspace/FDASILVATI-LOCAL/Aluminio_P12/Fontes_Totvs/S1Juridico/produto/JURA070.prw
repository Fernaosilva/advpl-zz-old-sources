#INCLUDE "JURA070.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//Static aCpoRmvNVE := NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA070
Castro de Casos

@author David Gonçalves Fernandes
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA070()
Local oBrowse
/*
If aCpoRmvNVE == NIL
	aCpoRmvNVE := JUR095CPO( "NVE" )
EndIf
*/
oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NVE" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NVE" )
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

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA070", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA070", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA070", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA070", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Casos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA070" )
Local oStruct    := FWFormStruct( 2, "NVE" )   //Caso
//Local oStructNUU := FWFormStruct( 2, "NUU" )   //Histórico do Caso

//Local oStructNUT := FWFormStruct( 2, "NUT" )   //Relac. Contrato X Casos

//Local oStructNV1 := FWFormStruct( 2, "NV1" )   //Excessão da tab honor - cat
//Local oStructNV2 := FWFormStruct( 2, "NV2" )   //Excessão da tab honor - part
//Local oStructNUW := FWFormStruct( 2, "NUW" )   //Hist. Exc da tab honor - cat
//Local oStructNV0 := FWFormStruct( 2, "NV0" )   //Hist. Exc da tab honor - part

//Local oStructNUI := FWFormStruct( 2, "NUI" )   //Fatura de Êxito

Local oStructNUK := FWFormStruct( 2, "NUK" )   //Participação no Caso
Local oStructNVF := FWFormStruct( 2, "NVF" )   //Participação no Caso - Hist.

//Local oStructNT7 := FWFormStruct( 2, "NT7" )   //Título do Caso por Idioma

// NUK - Participação no Caso
// NUI - Parcela de Êxito

JurSetAgrp( 'NVE',, oStruct ) //Define os agrupamentos dos campos

//Campos de estão no Cadastro Principal
//oStructNUU:RemoveField( "NUU_CCLIEN" )				//Caso
//oStructNUU:RemoveField( "NUU_CLOJA"  )
//oStructNUU:RemoveField( "NUU_CCASO"  )

//oStructNUT:RemoveField( "NUT_CCLIEN" )				//Relac. Contrato X Casos
//oStructNUT:RemoveField( "NUT_CLOJA"  )
//oStructNUT:RemoveField( "NUT_DCLIEN" )
//oStructNUT:RemoveField( "NUT_CCASO"  )
//oStructNUT:RemoveField( "NUT_DCASO"  )

//oStructNV1:RemoveField( "NV1_COD" )    			//Excessão da tab honor - cat
//oStructNV1:RemoveField( "NV1_CCLIEN" )
//oStructNV1:RemoveField( "NV1_CLOJA"  )
//oStructNV1:RemoveField( "NV1_CCASO"  )

//oStructNV2:RemoveField( "NV2_COD" ) 		    //Excessão da tab honor - part
//oStructNV2:RemoveField( "NV2_CCLIEN" )
//oStructNV2:RemoveField( "NV2_CLOJA"  )
//oStructNV2:RemoveField( "NV2_CCASO"  )

//oStructNUW:RemoveField( "NUW_COD"    ) 				//Hist. Exc da tab honor - cat
//oStructNUW:RemoveField( "NUW_CCLIEN" )
//oStructNUW:RemoveField( "NUW_CLOJA"  )
//oStructNUW:RemoveField( "NUW_CCASO"  )

//oStructNV0:RemoveField( "NV0_COD"    )  			//Hist. Exc da tab honor - part
//oStructNV0:RemoveField( "NV0_CCLIEN" )
//oStructNV0:RemoveField( "NV0_CLOJA"  )
//oStructNV0:RemoveField( "NV0_CCASO"  )

//oStructNUK:RemoveField( "NUK_COD" )
oStructNUK:RemoveField( "NUK_CCLIEN" )		   //Particpação no Caso
oStructNUK:RemoveField( "NUK_CLOJA"  )
oStructNUK:RemoveField( "NUK_NUMCAS" )

oStructNVF:RemoveField( "NVF_COD"    )
oStructNVF:RemoveField( "NVF_CCLIEN" )       //Particpação no Caso - Hist
oStructNVF:RemoveField( "NVF_CLOJA"  )
oStructNVF:RemoveField( "NVF_NUMCAS" )

/*oStructNUI:RemoveField( "NUI_CCLIEN" )			//Fatura de Êxito
oStructNUI:RemoveField( "NUI_CLOJA"  )
oStructNUI:RemoveField( "NUI_NUMCAS" )
oStructNUI:RemoveField( "NUI_DTAEMI" )
oStructNUI:RemoveField( "NUI_COD" )
oStructNUI:RemoveField( "NUI_TKRET" )
oStructNUI:RemoveField( "NUI_OK" )

oStructNUI:RemoveField( "NUI_DCLIEN" )		  //Campos Virtuais utilizados na rotina JURA203
oStructNUI:RemoveField( "NUI_DCASO"  )  		//Campos Virtuais utilizados na rotina JURA203
                                        
oStructNT7:RemoveField( "NT7_COD"    )
oStructNT7:RemoveField( "NT7_CCLIEN" )
oStructNT7:RemoveField( "NT7_CLOJA"  )
oStructNT7:RemoveField( "NT7_CCASO"  )  

oStructNUT:SetProperty( 'NUT_CCONTR', MODEL_FIELD_NOUPD, .F. )
*/
oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA070_CASO", oStruct, "NVEMASTER" )

//oView:AddGrid( "JURA070_HIST", oStructNUU, "NUUDETAIL" )

//oView:AddGrid( "JURA070_RELA", oStructNUT, "NUTDETAIL" )
//oView:AddGrid( "JURA070_EXCC", oStructNV1, "NV1DETAIL" )
//oView:AddGrid( "JURA070_EXCP", oStructNV2, "NV2DETAIL" )
//oView:AddGrid( "JURA070_HEXC", oStructNUW, "NUWDETAIL" )
//oView:AddGrid( "JURA070_HEXP", oStructNV0, "NV0DETAIL" )
oView:AddGrid( "JURA070_PART", oStructNUK, "NUKDETAIL" )
oView:AddGrid( "JURA070_HPAR", oStructNVF, "NVFDETAIL" )
//oView:AddGrid( "JURA070_FEXI", oStructNUI, "NUIDETAIL" )
//oView:AddGrid( "JURA070_TITU", oStructNT7, "NT7DETAIL" )

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0007 )  //Caso
//oView:AddSheet("FOLDER_01", "ABA_01_02", STR0010 )  //Histórico do caso
//oView:AddSheet("FOLDER_01", "ABA_01_03", STR0023 )  //Relac. Contrato X Casos
//oView:AddSheet("FOLDER_01", "ABA_01_04", STR0015 )  //Exceção na Tab honorários
//oView:AddSheet("FOLDER_01", "ABA_01_05", STR0016 )  //Exito
oView:AddSheet("FOLDER_01", "ABA_01_06", STR0017 )  //Participação no Caso
//oView:AddSheet("FOLDER_01", "ABA_01_07", STR0051 )  //Título do Caso por Idioma

oView:createHorizontalBox("BOX_01_F01_A01",100,,,"FOLDER_01","ABA_01_01") //Caso
//oView:createHorizontalBox("BOX_01_F01_A02",100,,,"FOLDER_01","ABA_01_02") //Histórico do caso
//oView:createHorizontalBox("BOX_01_F01_A03",100,,,"FOLDER_01","ABA_01_03") //Relac. Contrato X Casos

//oView:createHorizontalBox("BOX_02_F01_A04",100,,,"FOLDER_01","ABA_01_04")   //Exceção Tab H.

//oView:CreateFolder("FOLDER_02","BOX_02_F01_A04")
//oView:AddSheet("FOLDER_02", "ABA_02_01", STR0013 )     //Exceção tab h - categ
//oView:AddSheet("FOLDER_02", "ABA_02_02", STR0014 ) 	   //Exceção tab h - paricip

//oView:createHorizontalBox("BOX_02_F01_A05",100,,,"FOLDER_01","ABA_01_05") //Êxito - Faturas

//oView:createHorizontalBox("BOX_01_F02_A01",30,,,"FOLDER_02","ABA_02_01")  // Exceção Tab H. categ
//oView:createHorizontalBox("BOX_02_F02_A01",70,,,"FOLDER_02","ABA_02_01")  // Exceção Tab H. categ - Hist

//oView:createHorizontalBox("BOX_01_F02_A02",30,,,"FOLDER_02","ABA_02_02")  // Exceção Tab H. particip
//oView:createHorizontalBox("BOX_02_F02_A02",70,,,"FOLDER_02","ABA_02_02")  // Exceção Tab H. particip - Hist.

oView:createHorizontalBox("BOX_01_F01_A06",50,,,"FOLDER_01","ABA_01_06")  // Participação no Caso
oView:createHorizontalBox("BOX_02_F01_A06",50,,,"FOLDER_01","ABA_01_06")  // Participação no Caso - Hist

//oView:createHorizontalBox("BOX_01_F01_A07",100,,,"FOLDER_01","ABA_01_07") // Título do Caso por Idioma

oView:SetOwnerView( "JURA070_CASO", "BOX_01_F01_A01" )
//oView:SetOwnerView( "JURA070_HIST", "BOX_01_F01_A02" )
//oView:SetOwnerView( "JURA070_RELA", "BOX_01_F01_A03" )

//oView:SetOwnerView( "JURA070_EXCC", "BOX_01_F02_A01" )
//oView:SetOwnerView( "JURA070_EXCP", "BOX_01_F02_A02" )

//oView:SetOwnerView( "JURA070_HEXC", "BOX_02_F02_A01" )
//oView:SetOwnerView( "JURA070_HEXP", "BOX_02_F02_A02" )

//oView:SetOwnerView( "JURA070_HEXC", "BOX_02_F02_A01" )
//oView:SetOwnerView( "JURA070_HEXP", "BOX_02_F02_A02" )

oView:SetOwnerView( "JURA070_PART", "BOX_01_F01_A06" )
oView:SetOwnerView( "JURA070_HPAR", "BOX_02_F01_A06" )

//oView:SetOwnerView( "JURA070_FEXI", "BOX_02_F01_A05" )

//oView:SetOwnerView( "JURA070_TITU", "BOX_01_F01_A07" )

//oView:AddIncrementField( "NUIDETAIL", "NUI_PARC" )

//oView:SetNoInsertLine( 'JURA070_RELA' ) 
//oView:SetNoUpdateLine( 'JURA070_RELA' ) 
//oView:SetNoDeleteLine( 'JURA070_RELA' ) 

oView:SetDescription( STR0007 ) // "Caso"
oView:EnableControlBar( .T. )

//oView:AddUserButton( "Sincr. RH", "BMPCPO", { | oView | JURA070SRA( oView ) } )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Casos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0

@obs NVEMASTER - Dados do Assuntos Juridicos

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NVE" )   //Caso

//Local oStructNUU := FWFormStruct( 1, "NUU" )   //Histórico do Caso

//Local oStructNUT := FWFormStruct( 1, "NUT" )   //Relac. Contrato X Casos

//Local oStructNV1 := FWFormStruct( 1, "NV1" )   //Excessão da tab honor - cat
//Local oStructNV2 := FWFormStruct( 1, "NV2" )   //Excessão da tab honor - part
//Local oStructNUW := FWFormStruct( 1, "NUW" )   //Hist. Exc da tab honor - cat
//Local oStructNV0 := FWFormStruct( 1, "NV0" )   //Hist. Exc da tab honor - part

//Local oStructNUI := FWFormStruct( 1, "NUI" )   //Parcela de Êxito

Local oStructNUK := FWFormStruct( 1, "NUK" )   //Participação no Caso
Local oStructNVF := FWFormStruct( 1, "NVF" )   //Participação no Caso - Hist.

//Local oStructNT7 := FWFormStruct( 1, "NT7" )   //Título do Caso por Idioma

//oStructNUI:RemoveField( "NUI_DTAEMI" )
                                                
//oStructNUT:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )  

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------

oModel:= MPFormModel():New( "JURA070", /*Pre-Validacao*/, { |oX| J070POSVAL(oX) }/*Pos-Validacao*/, {|oX| J070COMMIT(oX)}/*Commit*/,/*Cancel*/)
oModel:AddFields( "NVEMASTER", 					,    oStruct,  /*Pre-Validacao*/, /*Pos-Validacao*/)

//oModel:AddGrid( "NUUDETAIL", "NVEMASTER", oStructNUU, /*Pre-Validacao*/, {|oX| JHistValid(oX)} /*Pos-Validacao*/,,,{|oGrid| JLoadGrid(oGrid,"NUU_AMINI",oModel)} )

//oModel:AddGrid( "NUTDETAIL", "NVEMASTER", oStructNUT, /*Pre-Validacao*/, /*Pos-Validacao*/ )

//oModel:AddGrid( "NV1DETAIL", "NVEMASTER", oStructNV1, /*Pre-Validacao*/, /*Pos-Validacao*/ )
//oModel:AddGrid( "NUWDETAIL", "NVEMASTER", oStructNUW, /*Pre-Validacao*/, {|oX| JHistValid(oX,{"NUW_CCAT"})} /*Pos-Validacao*/,,,{|oGrid| JLoadGrid(oGrid,"NUW_AMINI",oModel)} )

//oModel:AddGrid( "NV2DETAIL", "NVEMASTER", oStructNV2, /*Pre-Validacao*/, /*Pos-Validacao*/ )
//oModel:AddGrid( "NV0DETAIL", "NVEMASTER", oStructNV0, /*Pre-Validacao*/, {|oX| JHistValid(oX,{"NV0_CPART","NV0_CCAT"})} /*Pos-Validacao*/,,,{|oGrid| JLoadGrid(oGrid,"NV0_AMINI",oModel)} )

oModel:AddGrid( "NUKDETAIL", "NVEMASTER", oStructNUK, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid( "NVFDETAIL", "NVEMASTER", oStructNVF, /*Pre-Validacao*/, {|oX| JHistValid(oX,{"NVF_CPART","NVF_CTIPO"})} /*Pos-Validacao*/,,,{|oGrid| JLoadGrid(oGrid,"NVF_AMINI",oModel)} )

//oModel:AddGrid( "NUIDETAIL", "NVEMASTER", oStructNUI, /*Pre-Validacao*/, /*Pos-Validacao*/ )

//oModel:AddGrid( "NT7DETAIL", "NVEMASTER", oStructNT7, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Caso"

//oModel:SetActivate( {|oModel| J70AtuCateg(oModel)} )

//Histórico do Caso
//oModel:GetModel( "NUUDETAIL" ):SetDelAllLine(.T.)
//oModel:GetModel( "NUUDETAIL" ):SetUniqueLine( { "NUU_AMINI" } )
//oModel:SetRelation( "NUUDETAIL", { { "NUU_FILIAL", "xFilial( 'NUU' ) " } , ;
  //																 { "NUU_CCLIEN", "NVE_CCLIEN" },         ;
	//															 { "NUU_CLOJA" , "NVE_LCLIEN" },         ;
	  //															 { "NUU_CCASO" , "NVE_NUMCAS" } } , NUU->( IndexKey( 2 ) ) )
//Relac. Contrato X Casos
//oModel:GetModel( 'NUTDETAIL' ):SetUniqueLine( { 'NUT_CCONTR' } )
//oModel:SetRelation( "NUTDETAIL", { { "NUT_FILIAL", "xFilial( 'NUT' ) " } , ;
  //																 { "NUT_CCLIEN", "NVE_CCLIEN" },         ;
	//															 { "NUT_CLOJA" , "NVE_LCLIEN" },         ;
	  //															 { "NUT_CCASO" , "NVE_NUMCAS" } } , NUT->( IndexKey( 2 ) ) )
//Excessão da tab honor - cat
/*oModel:GetModel( "NV1DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NV1DETAIL" ):SetUniqueLine( { "NV1_CCAT" } )
oModel:SetRelation( "NV1DETAIL",  { { "NV1_FILIAL", "xFilial( 'NV1' ) " } , ;
																  { "NV1_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NV1_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NV1_CCASO" , "NVE_NUMCAS" } } , NV1->( IndexKey( 2 ) ) )
//Hist. Exc da tab honor - cat																
oModel:GetModel( "NUWDETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NUWDETAIL" ):SetUniqueLine( { "NUW_CCAT", "NUW_AMINI" } )
oModel:SetRelation( "NUWDETAIL",  { { "NUW_FILIAL", "xFilial( 'NUW' ) " } , ;
																  { "NUW_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NUW_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NUW_CCASO" , "NVE_NUMCAS" } } , NUW->( IndexKey( 3 ) ) )//,         ;
//																  { "NUW_COD" , "NV1_COD"      } } , NUW->( IndexKey( 3 ) ) )
//Excessão da tab honor - part
oModel:GetModel( "NV2DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NV2DETAIL" ):SetUniqueLine( { "NV2_CPART" } )
oModel:SetRelation( "NV2DETAIL",  { { "NV2_FILIAL", "xFilial( 'NV2' ) " } , ;
																  { "NV2_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NV2_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NV2_CCASO" , "NVE_NUMCAS" } } , NV2->( IndexKey( 2 ) ) )
//Hist. Exc da tab honor - part
oModel:GetModel( "NV0DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NV0DETAIL" ):SetUniqueLine( { "NV0_CPART", "NV0_AMINI" } )
oModel:SetRelation( "NV0DETAIL",  { { "NV0_FILIAL", "xFilial( 'NV0' ) " } , ;
																  { "NV0_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NV0_CLOJA" , "NVE_LCLIEN" },        ;
																  { "NV0_CCASO" , "NVE_NUMCAS" } } , NV0->( IndexKey( 3 ) ) )//,         ;
//																  { "NV0_COD" , "NV2_COD"      } } , NV0->( IndexKey( 3 ) ) )
  */
//Participacao No caso
oModel:GetModel( "NUKDETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NUKDETAIL" ):SetUniqueLine( { "NUK_CPART" } )
oModel:SetRelation( "NUKDETAIL",  { { "NUK_FILIAL" , "xFilial( 'NUK' ) " } , ;
																  { "NUK_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NUK_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NUK_NUMCAS", "NVE_NUMCAS" } } , NUK->( IndexKey( 2 ) ) )

//Hist. Participação no caso
oModel:GetModel( "NVFDETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NVFDETAIL" ):SetUniqueLine( { "NVF_CPART", "NVF_AMINI" } )
oModel:SetRelation( "NVFDETAIL",  { { "NVF_FILIAL" , "xFilial( 'NVF' ) " } , ;
																  { "NVF_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NVF_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NVF_NUMCAS", "NVE_NUMCAS" } } , NVF->( IndexKey( 4 ) ) )//,  			  ;
//																  { "NVF_COD"   , "NUK_COD"    } } , NVF->( IndexKey( 4 ) ) )
/*
//Êxito - Faturas
//oModel:AddIncrementField("NUIDETAIL", "NUI_PARC")
oModel:GetModel( "NUIDETAIL" ):SetUniqueLine( { "NUI_PARC" } )
oModel:SetRelation( "NUIDETAIL",  { { "NUI_FILIAL" , "xFilial( 'NUI' ) " } , ;
																  { "NUI_CCLIEN", "NVE_CCLIEN" },        ;
																  { "NUI_CLOJA" , "NVE_LCLIEN" },        ;
																  { "NUI_NUMCAS", "NVE_NUMCAS" } } , NUI->( IndexKey( 1 ) ) )


//Título do Caso por Idioma
oModel:GetModel( "NT7DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NT7DETAIL" ):SetUniqueLine( { "NT7_CIDIOM"} )
oModel:SetRelation( "NT7DETAIL",  { { "NT7_FILIAL" , "xFilial( 'NT7' ) " } , ;
																  { "NT7_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NT7_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NT7_CCASO" , "NVE_NUMCAS" } } , NT7->( IndexKey( 2 ) ) )
  */
/*oModel:GetModel( "NUUDETAIL" ):SetDescription( STR0052 ) // Histórico do Caso
oModel:GetModel( "NUTDETAIL" ):SetDescription( STR0053 ) // Relac. Contrato X Casos
oModel:GetModel( "NV1DETAIL" ):SetDescription( STR0054 ) // Excessão da tab honor - cat
oModel:GetModel( "NUWDETAIL" ):SetDescription( STR0055 ) // Hist. Exc da tab honor - cat
oModel:GetModel( "NV2DETAIL" ):SetDescription( STR0056 ) // Excessão da tab honor - part
oModel:GetModel( "NV0DETAIL" ):SetDescription( STR0057 ) // Hist. Exc da tab honor - part
*/
oModel:GetModel( "NUKDETAIL" ):SetDescription( STR0058 ) // Participacao No Caso
oModel:GetModel( "NVFDETAIL" ):SetDescription( STR0059 ) // Hist. Participação no caso
/*
oModel:GetModel( "NUIDETAIL" ):SetDescription( STR0060 ) // Êxito - Faturas
oModel:GetModel( "NT7DETAIL" ):SetDescription( STR0051 ) // Título do Caso por Idioma
 
oModel:SetOptional( "NUUDETAIL", .T.)
oModel:SetOptional( "NUTDETAIL", .T.)
oModel:SetOptional( "NV1DETAIL", .T.)
oModel:SetOptional( "NUWDETAIL", .T.)
oModel:SetOptional( "NV2DETAIL", .T.)
oModel:SetOptional( "NV0DETAIL", .T.)
*/
oModel:SetOptional( "NUKDETAIL", .T.)
oModel:SetOptional( "NVFDETAIL", .T.)
/*
oModel:SetOptional( "NUIDETAIL", .T.)
oModel:SetOptional( "NT7DETAIL", .T.)
*/
JurSetRules( oModel, "NVEMASTER",, "NVE" )
/*JurSetRules( oModel, "NUUDETAIL",, "NUU" )
JurSetRules( oModel, "NUTDETAIL",, "NUT" )
JurSetRules( oModel, "NV1DETAIL",, "NV1" )
JurSetRules( oModel, "NV2DETAIL",, "NV2" )
  */
Return oModel

//-------------------------------------------------------------------
/*/ { Protheus.doc } JURA070VL1(oModel)
Valida se existe histórico para a tabela de honorários

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0

Ajuste Histórico

/*/
//-------------------------------------------------------------------
function JURA070VL1()
Local lRet    := .T.
Local cQuery  := ""
Local cResQRY := GetNextAlias()
Local aArea   := GetArea()
Local oModel  := NIL
	

	oModel := FWModelActive()

	cQuery := " 	SELECT COUNT(NTV.NTV_AMINI) COUNT "
	cQuery += "	  	FROM "+ RetSqlName( "NTV" )   +" NTV "
	cQuery += "		 WHERE NTV.NTV_FILIAL  = '" + xFilial( "NUU" ) + "' "
	cQuery += "		   AND NTV.NTV_AMINI  <= '" + oModel:GetValue("NUUDETAIL","NUU_AMINI") + "' "
	cQuery += "		   AND NTV.NTV_CTAB    = '" + oModel:GetValue("NUUDETAIL","NUU_CTABH") + "' "
	cQuery += "		   AND NTV.D_E_L_E_T_  = ' ' "

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
	If ((cResQRY)->COUNT == 0 )
		lRet := .F.
	  JurMsgErro(STR0018) // "Não existe histórico da tabela de honorários neste período"	
	EndIf
	
	dbSelectArea(cResQRY)
	dbCloseArea()
	
	RestArea( aArea )
	
return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J070POSVAL(oModel)
Rotinas executadas no pós-validação do model

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
function J070POSVAL(oModel)
Local lok	     := .T.
Local aArea    := GetArea()
Local aAreaNVE := NVE->(GetArea())

	if (oModel:GetOperation()) ==  3 // se for Inclusão
		if !JA070VNCAS(oModel)  //Valida a numeração
			lok := .F.
		EndIf
	EndIf
	
	If lok             					.And. ;
 		 !(JA070ENCER(oModel) 		.And. ;
		 JA070REABR(oModel)   		.And. ;
		 JA070ENCOB(oModel)   		.And. ;
		 JA070CLIEN(oModel) )  	  //.And.;
		 //JA070VNV2(oModel, "NV2") .And. ;
		 //JA070VNV2(oModel, "NV0"))
		 //JA070VPART(oModel))
		 //JA070CONTR(oModel)   		.And. ;
		lok := .F.
	EndIf
	
	If lok .And. (oModel:GetOperation() == OP_ALTERAR  .Or. oModel:GetOperation() == OP_EXCLUIR) // Alteração ou Exclusão
		//lok := JA070VERPRE(oModel)  //Valida se o Caso tem pré-fatura e valida
	EndIf
	
	/*If lok .And. FwFldGet('NVE_EXITO') == '2'
		If oModel:IsFieldUpdated('NVEMASTER','NVE_EXITO')
			lok := JA070DEXIT(oModel)	
		Else
			//lok := JA070EXITO(oModel)
		EndIf
	EndIf
	*/
	//If lok .And. oModel:IsFieldUpdated("NVEMASTER","NVE_TITULO")
	//	J70ATUNT7(oModel:GetModel("NT7DETAIL"))
	//EndIF

	//--Valida se existe contrato para esse caso, pois as tabelas NVE e NUT estao no mesmo Model, o SX9 nao efetua a validacao.
	/*NUT->(dbsetorder(2))		//-- NUT_FILIAL+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO
	If lok .And. oModel:GetOperation() == OP_EXCLUIR .And. NUT->(DBSeek(xFilial("NUT")+FwFldGet('NVE_CCLIEN')+FwFldGet('NVE_LCLIEN')+FwFldGet('NVE_NUMCAS')))
	  	JurMsgErro(STR0064)
   	lok := .F.
	EndIf
    */
	RestArea(aAreaNVE)
	RestArea(aArea)

return lok

//-------------------------------------------------------------------
/*/ { Protheus.doc } J070COMMIT(oModel)
Rotinas executadas no commit do model

@author Felipe Bonvicini Conti
@since 07/12/09
@version 1.0

Ajuste Histórico
/*/
//-------------------------------------------------------------------
function J070COMMIT(oModel)
Local lRet	:= .T.
Local aArea := GetArea()
	
	IF !oModel:GetOperation() == OP_EXCLUIR
	  //lRet := J70HISTNVE(oModel)// .And. J70HSTNV1(oModel) .And. J70HSTNV2(oModel) .And. J70HSTNUK(oModel)
	EndIF

	If lRet
		FWFormCommit(oModel)
	EndIf
	
	RestArea(aArea)

return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70HISTNVE(oModel)
Rotinas de histórico para o caso

@author Felipe Bonvicini Conti
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70HISTNVE(oModel)
Local lRet      := .F.
Local lUsaHist  := SuperGetMV( 'MV_JURHS1',, .F. )
Local oModelNUU := oModel:GetModel( "NUUDETAIL" )
Local cAnoMes   := ""
Local nI, nLineOld

	If !lUsaHist

	  nLineOld := oModelNUU:nLine
		cAnoMes  := AnoMes(MsDate())

		If oModelNUU:GetQtdLine() == 1 .And. Empty(oModelNUU:GetValue( "NUU_AMINI", 1))
		  cAnoMes := AnoMes(FwFldGet("NVE_DTENTR"))
		EndIf

		//Retorna o Menor Ano-Mês que estiver no Grid de histórico
		For nI := 1 To oModelNUU:GetQtdLine()
			oModelNUU:GoLine(nI)
			If !Empty(oModelNUU:GetValue( "NUU_AMINI", nI )  ) .And. (oModelNUU:GetValue( "NUU_AMINI", nI ) < cAnoMes)
				cAnoMes := oModelNUU:GetValue( "NUU_AMINI", nI )
			EndIf
		Next
		oModelNUU:GoLine(nLineOld)
	EndIf

	lRet := JURHIST(oModel, "NVEMASTER", "NUUDETAIL", ;
									{"NVE_CTABH","NVE_CTABS","NVE_TPHORA","NVE_VLHORA","NVE_CESCRI","NVE_CAREAJ","NVE_CSUBAR"}, ;
									{"NUU_CTABH","NUU_CTABS","NUU_TPHORA","NUU_VLHORA","NUU_CESCR","NUU_CAREAJ","NUU_CSUBAR"},  ;
									cAnoMes)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70HSTNV1(oModel)
Rotinas de histórico para Exceção na tabela de honorários - Categoria

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70HSTNV1(oModel) 
Local lRet := .T., nI
Local oModelNV1 := oModel:GetModel( "NV1DETAIL" )
Local nQtdAll   := oModelNV1:GetQtdLine()
Local nQtd			:= nQtdAll
Local nSucesso  := 0
Local nLineOld  := oModelNV1:nLine
	
	For nI := 1 to nQtdAll
	  oModelNV1:GoLine(nI)
	  If oModelNV1:IsDeleted()
	  	nQtd -= 1
	  EndIF
	Next

	For nI := 1 to nQtdALL
		oModelNV1:GoLine(nI)
		IF !oModelNV1:IsDeleted() .And. JURHIST(oModel, "NV1DETAIL", "NUWDETAIL", ;
																				    {"NV1_CCAT","NV1_REGRA","NV1_VALOR2","NV1_COD"}, ;
																				    {"NUW_CCAT","NUW_REGRA","NUW_VALOR2","NUW_COD"}, ;
																				    , ;
										 												"NV1_COD", ;
										 												"NUW_COD")
			nSucesso += 1
		EndIF
	Next

	lRet := nSucesso == nQtd
  oModelNV1:GoLine(nLineOld)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70HSTNV2(oModel)
Rotinas de histórico para Exceção na tabela de honorários - Participante

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70HSTNV2(oModel)
Local lRet := .T., nI
Local oModelNV2 := oModel:GetModel("NV2DETAIL")
Local nSucesso  := 0
Local nQtdALL   := oModelNV2:GetQtdLine()
Local nQtd			:= nQtdALL
Local nLineOld  := oModelNV2:nLine

	For nI := 1 to nQtdAll
	  oModelNV2:GoLine(nI)
	  If oModelNV2:IsDeleted()
	  	nQtd -= 1
	  EndIF
	Next

	For nI := 1 to nQtdALL
		oModelNV2:GoLine(nI)
		IF !oModelNV2:IsDeleted() .And. JURHIST(oModel, "NV2DETAIL", "NV0DETAIL", ;
								    												{"NV2_CPART","NV2_CCAT","NV2_REGRA","NV2_EXCCAT","NV2_VALOR2","NV2_COD"}, ;
										 												{"NV0_CPART","NV0_CCAT","NV0_REGRA","NV0_EXCCAT","NV0_VALOR2","NV0_COD"}, ;
										 												, ;
										 												"NV2_COD", ;
										 												"NV0_COD")
			nSucesso += 1
		EndIF
	Next

	lRet := nSucesso == nQtd
  oModelNV2:GoLine(nLineOld)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70HSTNUK(oModel)
Rotinas de histórico para Participação no Caso

@author Felipe Bonvicini Conti
@since 08/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70HSTNUK(oModel)
Local lRet := .T., nI
Local oModelNUK := oModel:GetModel("NUKDETAIL")
Local nSucesso  := 0
Local nQtdAll   := oModelNUK:GetQtdLine()
Local nQtd			:= nQtdAll
Local nLineOld  := oModelNUK:nLine

	For nI := 1 to nQtdAll
	  oModelNUK:GoLine(nI)
	  If oModelNUK:IsDeleted()
	  	nQtd -= 1
	  EndIF
	Next

	For nI := 1 to nQtdALL
		oModelNUK:GoLine(nI)
		IF !oModelNUK:IsDeleted() .And. JURHIST(oModel, "NUKDETAIL", "NVFDETAIL", ;
								    												{"NUK_CPART","NUK_CTIPO","NUK_PERC","NUK_DTINI","NUK_DTFIN","NUK_COD"}, ;
								    												{"NVF_CPART","NVF_CTIPO","NVF_PERC","NVF_DTINI","NVF_DTFIN","NVF_COD"}, ;
								    												, ;
										 												"NUK_COD", ;
											 											"NVF_COD")
			nSucesso += 1
		EndIF
	Next

	lRet := nSucesso == nQtd

  oModelNUK:GoLine(nLineOld)
  
Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JURA070VL0
Rotina para obter o valor hora da categoria da tabh do caso

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA070VL0(cAlias, oModel)
Local nValor := 0
Local cCateg, cPart, cTabh, cTPHora
//Local oStruct
Local nLineOld

Default oModel := FWModelActive()

nLineOld := oModel:GetModel(cAlias+"DETAIL"):nLine

cTPHora := oModel:GetValue("NVEMASTER","NVE_TPHORA")
	
If cTPHora == "1" // "Fixo"
	nValor := oModel:GetValue("NVEMASTER","NVE_VLHORA")
Else
	cTabh := oModel:GetValue("NVEMASTER","NVE_CTABH")
	If !Empty(cTabh)
		Do Case
		Case cAlias == "NV1"
			cCateg  := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_CCAT")
			If !Empty(cCateg)
				nValor := Posicione("NS9",3,xFilial("NS9")+cTabh+cCateg,"NS9_VALORH") // Honorários - Categoria
			EndIf

		Case cAlias == "NUW"
			nValor := J70VlONUW(oModel)
		
		Case cAlias == "NV2"
			cPart  := oModel:GetValue(cAlias+"DETAIL", cAlias+"_CPART")
			cCateg := Posicione("NUR",1,xFilial("NUR")+cPart,"NUR_CCAT")

			If oModel:GetValue(cAlias+"DETAIL", cAlias+"_EXCCAT") == '1' // Acumulativo
				nValor := JFindMdl(oModel:GetModel("NV1DETAIL"),"NV1_CCAT",cCateg,{"NV1_VALOR3"})[1]
			EndIf

			IF Empty(nValor)
				nValor := Posicione("NSD",1,xFilial("NSD")+cTabh+cPart,"NSD_VALORH") // Honorários - Profissional
				If Empty(nValor)
					If !Empty(cCateg)
						nValor := Posicione("NS9",3,xFilial("NS9")+cTabh+cCateg,"NS9_VALORH") // Honorários - Categoria
					EndIf		      
				EndIF	
        
	        EndIF

			Case cAlias == "NV0"
        		nValor := J70VlONV0(oModel)

		End Case

	EndIf		

EndIf

If cTPHora == "2" .And. (cAlias == "NV1" .Or. cAlias == "NV2") .And. !Empty(nValor) .And. nValor > oModel:GetValue("NVEMASTER","NVE_VLHORA")
  	nValor := oModel:GetValue("NVEMASTER","NVE_VLHORA")
EndIf

If (!Empty(cCateg) .Or. !Empty(cPart)) .And. nValor == 0
	JurMsgErro(STR0028)
EndIf

oModel:GetModel(cAlias+"DETAIL"):GoLine(nLineOld)

Return nValor

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70VlONUW
Rotina para obter o valor hora da categoria no histórico

@author Felipe Bonvicini Conti
@since 08/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70VlONUW(oModel)
Local nValor     := 0
Local nValorFixo := 0
Local cTPHora, cTabh, cCateg
Local cSQL, aSqlRet

  IF !Empty(JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NUW_AMINI')+"').Or."+;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') = '"+FwFldGet('NUU_AMFIM')+"')", ;
									     {"NUU_AMINI"}))
		cTPHora := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
												  "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NUW_AMINI')+"').Or."+;
					   				      "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') = '"+FwFldGet('NUU_AMFIM')+"')", ;
												  {"NUU_TPHORA"})[1]
		nValorFixo := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
												     "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"'.And.FwFldGet('NUU_AMFIM') >='"+FwFldGet('NUW_AMINI')+"').Or."+;
					   				         "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"'.And.FwFldGet('NUU_AMFIM') = '"+FwFldGet('NUU_AMFIM')+"')", ;
												     {"NUU_VLHORA"})[1]
		cTabh := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
				 							  "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NUW_AMINI')+"').Or."+;
					   				    "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') = '"+FwFldGet('NUU_AMFIM')+"')", ;
												{"NVE_CTABH"})[1]
	Else
		JurMsgErro(STR0030+CRLF+STR0031+FwFldGet('NUW_AMINI'))
		cTPHora    := "1"
		nValorFixo := 0
	EndIf

  If cTPHora == "1" // "Fixo"
		nValor := nValorFixo
	Else

		cCateg := oModel:GetValue("NUWDETAIL", "NUW_CCAT")
		If !Empty(cCateg)

			cSQL := "Select NTU_VALORH, Count(*) QTD"
			cSQL += "  From "+RetSqlname('NTV')+" NTV, "+RetSqlname('NTU')+ " NTU "
			cSQL += " WHERE NTV.NTV_FILIAL = '" + xFilial("NTV") +"' "
			cSQL += "   And NTU.NTU_FILIAL = '" + xFilial("NTU") +"' "
			cSQL += "   And NTV.D_E_L_E_T_ = ' ' "
			cSQL += "   And NTU.D_E_L_E_T_ = ' ' "
			cSQL += "   And ((NTV.NTV_AMINI <= '"+FwFldGet('NUW_AMINI')+"' And NTV.NTV_AMFIM >= '"+FwFldGet('NUW_AMINI')+ "') Or "
			cSQL += "        (NTV.NTV_AMINI <= '"+FwFldGet('NUW_AMINI')+"' And NTV.NTV_AMFIM  = '"+FwFldGet('NUW_AMFIM')+ "') ) "
			cSQL += "   And NTU.NTU_CHIST = NTV.NTV_COD "
			cSQL += "   And NTU.NTU_CCAT  = '"+cCateg+"' "
			cSQL += "   And NTU.NTU_CTAB  = '"+cTabh+"' "
			cSQL += " Group By NTU.NTU_VALORH "
			aSqlRet := JurSQL(cSQL, {"NTU_VALORH", "QTD"})

			If !Empty(aSqlRet) .And. aSqlRet[1][2] > 0
			  nValor := aSqlRet[1][1]
			Else
				JurMsgErro(STR0030+CRLF+STR0032+FwFldGet('NUW_AMINI'))
				nValor := 0
			EndIF

		EndIf

	  If cTPHora == "2" .And. !Empty(nValor) .And. nValor > nValorFixo // "Limite"
	  	nValor := nValorFixo
	  EndIf

	EndIf

Return nValor

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70VlONV0
Rotina para obter o valor hora do participante no histórico

@author Felipe Bonvicini Conti
@since 08/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70VlONV0(oModel)
Local nValor     := 0
Local nValorFixo := 0
Local cTPHora, cTabh, cPart, cCateg
Local cSQL, aSqlRet
Local aRet

  IF !Empty(JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') = '"+FwFldGet('NV0_AMFIM')+"')", ;
									     {"NUU_AMINI"}))
		cTPHora := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
												  "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				      "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') = '"+FwFldGet('NV0_AMFIM')+"')", ;
												  {"NUU_TPHORA"})[1]
		nValorFixo := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
												     "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUU_AMFIM') >='"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				         "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUU_AMFIM') = '"+FwFldGet('NV0_AMFIM')+"')", ;
												     {"NUU_VLHORA"})[1]
		cTabh := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
				 							  "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				    "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM')  = '"+FwFldGet('NV0_AMFIM')+"')", ;
												{"NVE_CTABH"})[1]
	Else
		JurMsgErro(STR0033+CRLF+STR0031+FwFldGet('NV0_AMINI'))
		cTPHora    := "1"
		nValorFixo := 0
	EndIf

  If cTPHora == "1" // "Fixo"
  	nValor := nValorFixo
	Else
	
		cPart  := oModel:GetValue("NV0DETAIL", "NV0_CPART")

		cSQL := "	SELECT NUS_CCAT "
		cSQL += "   FROM "+RetSqlname('NUS')+" NUS "
		cSQL += "  WHERE NUS_FILIAL = '" + xFilial("NUS") +"' "
		cSQL += "    AND NUS.D_E_L_E_T_ = ' ' "
		cSQL += "    AND ((NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And NUS_AMFIM >= '"+FwFldGet('NV0_AMINI')+"' ) Or "
		cSQL += "         (NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And NUS_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' ) ) "
		cSQL += "    AND NUS_CPART = '"+cPart+"' "
		aSqlRet := JurSQL(cSQL, {"NUS_CCAT"}) //Pegar a categoria pelo histórico do participante

	  cCateg := IIf(!Empty(aSqlRet), aSqlRet[1][1], "")
		
	  If oModel:GetValue("NV0DETAIL", "NV0_EXCCAT") == '1' //Acumulativo
			aRet := JFindMdlM(oModel:GetModel("NUWDETAIL"),;
										    "(FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				    "(FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM')  = '"+FwFldGet('NV0_AMFIM')+"')", ;
								        {"NUW_VALOR3"})
			If !Empty(aRet)
				nValor := aRet[1]
			EndIf
		EndIf
	
		IF Empty(nValor)

			cSQL := " SELECT NTT_VALORH VALOR "
			cSQL += "   FROM "+RetSqlname('NTV')+" NTV, "+RetSqlname('NTT')+" NTT "
			cSQL += "  WHERE NTV_FILIAL = '" +xFilial("NTV")+"' "
			cSQL += "    AND NTT_FILIAL = '" +xFilial("NTT")+"' "
			cSQL += "    AND NTV.D_E_L_E_T_ = ' ' "
			cSQL += "    AND NTT.D_E_L_E_T_ = ' ' "
			cSQL += "    AND ((NTV_AMINI <= '"+FwFldGet('NV0_AMINI')+"' AND NTV_AMFIM >= '"+FwFldGet('NV0_AMINI')+"' ) OR "
			cSQL += "         (NTV_AMINI <= '"+FwFldGet('NV0_AMINI')+"' AND NTV_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' ) ) "
			cSQL += "    AND NTV_COD   = NTT_CHIST "
			cSQL += "    AND NTV_CTAB  = '"+cTabh+"' "
			cSQL += "    AND NTT_CPART = '"+cPart+"' "
			cSQL += "    AND NTT_CCAT  = '"+cCateg+"' "
			cSQL += "  UNION ALL "
			cSQL += " SELECT NTU_VALORH VALOR "
			cSQL += "   FROM "+RetSqlname('NTV')+" NTV, "+RetSqlname('NTU')+" NTU "
			cSQL += "  WHERE NTV_FILIAL = '" +xFilial("NTV")+"' "			
			cSQL += "    AND NTU_FILIAL = '" +xFilial("NTU")+"' "			
			cSQL += "    AND NTV.D_E_L_E_T_ = ' ' "
			cSQL += "    AND NTU.D_E_L_E_T_ = ' ' "
			cSQL += "    AND ((NTV_AMINI <= '"+FwFldGet('NV0_AMINI')+"' AND NTV_AMFIM >= '"+FwFldGet('NV0_AMINI')+"' ) OR "
			cSQL += "         (NTV_AMINI <= '"+FwFldGet('NV0_AMINI')+"' AND NTV_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' ) ) "
			cSQL += "    AND NTV_COD   = NTU_CHIST "
			cSQL += "    AND NTV_CTAB  = '"+cTabh+"' "
			cSQL += "    AND NTU_CCAT  = '"+cCateg+"' "
			aSqlRet := JurSQL(cSQL, {"VALOR"}) //Pegar o valor Hora pelo histórico da tab honor do part. na categoria
	
			If !Empty(aSqlRet)
			  nValor := aSqlRet[1][1]
			Else
 		    JurMsgErro(STR0033+CRLF+STR0032+FwFldGet('NV0_AMINI'))				
				nValor := 0
			EndIF

		EndIF
	
	  If cTPHora == "2" .And. !Empty(nValor) .And. nValor > nValorFixo // "Limite"
	  	nValor := nValorFixo
	  EndIf

	EndIf
	
Return nValor

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070NUMER
Rotina para sugerir a próxima numeração no cadasdo do caso

@author David Gonçalves Fernandes
@since 11/09/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA070NUMER(cCliente, cLoja)
Local cRet		 := Criavar( 'NVE','NVE_NUMCAS', .F. )
Local nNumero    := 0
Local nMinNumero := 1
Local cQuery     := ''
Local oModel     := FWModelActive()
Local cResQRY    := GetNextAlias()
Local aArea      := GetArea()
Local cNumClien  := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local lUsaLacuna := SuperGetMV( 'MV_JCASO2',, .F. )
Local lUsado     := .F.

Default	cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
Default	cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")

if !Empty( cCliente ) .AND. !Empty( cLoja )
	
	if (cNumClien == '1')
		if lUsaLacuna
			cQuery := " SELECT NVE_NUMCAS "
		else
			cQuery := " SELECT MAX(NVE_NUMCAS) NVE_NUMCAS "
		EndIF
		cQuery += "   FROM "+ RetSqlName( "NVE" ) +" NVE "
		cQuery += "  WHERE NVE.D_E_L_E_T_ = ' '
		cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial("NVE") +"' "
		cQuery += "    AND NVE_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NVE_LCLIEN = '" + cLoja    +"' "
		cQuery += "  ORDER BY NVE_NUMCAS"
	Else
		if lUsaLacuna
			cQuery := " SELECT NVE_NUMCAS "
		else
			cQuery := " SELECT MAX(NVE_NUMCAS) NVE_NUMCAS "
		EndIF
		cQuery += "   FROM "+ RetSqlName( "NVE" ) +" NVE "
		cQuery += "  WHERE NVE.D_E_L_E_T_ = ' '
		cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial("NVE") +"' "
		cQuery += "  ORDER BY NVE_NUMCAS "
	EndIf
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.F.)
	
	If !EMPTY((cResQRY)->NVE_NUMCAS)
		if lUsaLacuna
			
			While !(cResQRY)->(EOF())
				if !nMinNumero == Val( (cResQRY)->NVE_NUMCAS )
					Exit
				EndIf
				nMinNumero ++
				(cResQRY)->( dbSkip() )
			End
			nNumero := nMinNumero
			
		else
			
			While !(cResQRY)->(EOF())
				nNumero := Val( (cResQRY)->NVE_NUMCAS )+1
				(cResQRY)->( dbSkip() )
			End
			
		EndIf
	EndIf
	
	if Empty(nNumero)
		cRet := strzero( 1 ,6 )
	else
		cRet := strzero( nNumero, 6 )
	endIf
	
	dbSelectArea(cResQRY)
	dbCloseArea()
	
	If !Empty(cRet) .And. !Empty(nNumero)
		
		If cNumClien == '1'
			If !MayIUseCode( 'NVE' + xFilial( 'NVE' ) + cCliente +  cLoja + cRet )
				lUsado := .T.
			EndIf
		Else
			If !MayIUseCode( 'NVE' + xFilial( 'NVE' ) + cRet )
				lUsado := .T.
			EndIf
		EndIf
		
		If lUsado
			nNumero++
			cRet := strzero( nNumero, 6 )
		EndIf
		
	EndIf
	
EndIf

RestArea( aArea )

Return cRet


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070SUGES
Rotina para sugerir os campos de "Tabela de Honorários", 
"Revisor do Faturamento", "Idioma dos lançamentos", 
"Escritório de Faturamento" e "Discrimina Despesas" conforme o cliente.

@Params		cCliente	Código do Cliente
@Params		cLoja			Código da Loja

@author Felipe Bonvicini Conti
@since 23/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070SUGES(oModel, cCliente, cLoja)
Local cQuery  := ''
Local cResQRY := GetNextAlias()
Local aArea   := GetArea()
Local cRet	  := ""

Default oModel   := FWModelActive()
Default	cCliente := FwFldGet("NVE_CCLIEN")
Default	cLoja    := FwFldGet("NVE_LCLIEN")

If !Empty(cCliente) .And. !Empty(cLoja)
	
	cQuery += " SELECT NUH_CTABH, NUH_CPART, NUH_CIDIO, NUH_CESCR2, NUH_DSPDIS "
	cQuery += "   FROM "+ RetSqlName( "NUH" ) +" NUH "
	cQuery += "  WHERE NUH.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NUH.NUH_FILIAL = '" + xFilial( "NUH" ) +"' "
	cQuery += "    AND NUH_COD  = '" + cCliente +"' "
	cQuery += "    AND NUH_LOJA = '" + cLoja    +"' "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
	cRet := (cResQRY)->NUH_CTABH
	oModel:SetValue("NVEMASTER","NVE_CPART1", (cResQRY)->NUH_CPART)
	oModel:SetValue("NVEMASTER","NVE_CIDIO",  (cResQRY)->NUH_CIDIO)
	oModel:SetValue("NVEMASTER","NVE_CESCRI", (cResQRY)->NUH_CESCR2)
	oModel:SetValue("NVEMASTER","NVE_DSPDIS", (cResQRY)->NUH_DSPDIS)
	
	dbSelectArea(cResQRY)
EndIf

dbCloseArea()
RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070VNCAS
Rotina para validar se a numeração do caso ja existe, quando salvar

@author David Gonçalves Fernandes
@since 12/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VNCAS(oModel)
Local	lRet    	:= .T.
Local cQuery    := ''
Local cCliente  := ''
Local cLoja     := ''
Local cCaso     := ''
Local cNumCas 	:= ''
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)

Default oModel  := FWModelActive()

	cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")	
	cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")	
	cCaso    := oModel:GetValue("NVEMASTER","NVE_NUMCAS")
		
	cQuery := " SELECT NVE.NVE_CCLIEN, NVE_LCLIEN, NVE_NUMCAS "
	cQuery += "   FROM "+ RetSqlName( "NVE" )   +" NVE "
	cQuery += "  WHERE NVE.D_E_L_E_T_ = ' '
	cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) +"' "
	cQuery += "    AND NVE_NUMCAS = '" + cCaso    +"' "

	if (cNumClien == '1')
		cQuery += "    AND NVE_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NVE_LCLIEN = '" + cLoja    +"' "
	EndIf

	cQuery := ChangeQuery(cQuery)
			
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	If !EMPTY((cResQRY)->NVE_NUMCAS)

		cNumCas := JA070NUMER()
	 	JurMsgErro(STR0038+cCliente+"/"+cLoja+STR0039+cNumCas)
	 	lRet := .F.
	EndIf

	dbSelectArea(cResQRY)
	dbCloseArea()
		
	RestArea( aArea )
	
return lRet
//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070ENCER
Rotina para validar o encerramento do caso

@author David Gonçalves Fernandes
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
function JA070ENCER(oModel)
Local	lRet := .T.
Local oModelNVE := oModel:GetModel("NVEMASTER" )

  If oModel:GetOperation() == OP_ALTERAR
		if  ( oModelNVE:GetValue("NVE_SITUAC") == '2' ) .AND. !Empty(NVE->NVE_SITUAC) .And.;
				( oModelNVE:GetValue("NVE_SITUAC")  != NVE->NVE_SITUAC )
			if Empty( oModelNVE:GetValue("NVE_DETENC") )
		  	jurmsgerro(STR0043)
				lRet := .F.
			EndIf
			if Empty( oModelNVE:GetValue("NVE_CPART3") )
		  	jurmsgerro(STR0044)
				lRet := .F.
			EndIf		
	
			if lRet == .T.
				if !oModelNVE:SetValue( "NVE_DTENCE",date() )
			  	jurmsgerro(STR0045)
					lRet := .F.		  	
				EndIf
			EndIf
	
		EndIf
	EndIf

Return lRet
//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070REABR
Rotina para validar a reabertura do caso

@author David Gonçalves Fernandes
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
function JA070REABR(oModel)
Local	lRet := .T.
Local oModelNVE := oModel:GetModel("NVEMASTER" )
  
  If oModel:GetOperation() == OP_ALTERAR
		if  ( oModelNVE:GetValue("NVE_SITUAC") == '1' ) .AND. !Empty(NVE->NVE_SITUAC) .And.;
				( oModelNVE:GetValue("NVE_SITUAC") != NVE->NVE_SITUAC )
			if Empty( oModelNVE:GetValue("NVE_DETREA") )
		  	jurmsgerro(STR0046)
				lRet := .F.
			EndIf
			if Empty( oModelNVE:GetValue("NVE_CPART4") )
		  	jurmsgerro(STR0047)
				lRet := .F.
			EndIf		
	
			if lRet == .T.
				if !oModelNVE:SetValue( "NVE_DTREAB", date() )
			  	jurmsgerro(STR0048)
					lRet := .F.		  	
				EndIf
			EndIf
	
		EndIf
	EndIF

return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070ENCOB
Rotina para validar se há lançamentos pendentes quando encerrar a
Cobrança do caso

@author David Gonçalves Fernandes
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070ENCOB(oModel)
Local	lAviso    := .T.
Local cQuery    := ''
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()
Local oModelNVE := oModel:GetModel("NVEMASTER" )
Local cAviso    := ""

	cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")	
	cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")	
	cCaso    := oModel:GetValue("NVEMASTER","NVE_NUMCAS")
  // Honorário
	if ( oModelNVE:GetValue("NVE_ENCHON") == '1' ) .AND. ( NVE->NVE_ENCHON == '2' )
		cQuery := " SELECT COUNT(NUE.NUE_CCASO) COUNTTS "
		cQuery += "   FROM "+ RetSqlName( "NUE" )   +" NUE "
		cQuery += "  WHERE NUE.D_E_L_E_T_ = ' '
		cQuery += "    AND NUE.NUE_FILIAL = '" + xFilial( "NVE" ) +"' "
		cQuery += "    AND NUE.NUE_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NUE.NUE_CLOJA  = '" + cLoja    +"' "
		cQuery += "    AND NUE.NUE_CCASO  = '" + cCaso    +"' "
		cQuery += "    AND NUE.NUE_SITUAC = '1' "

		cQuery := ChangeQuery(cQuery)
				
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
		If (cResQRY)->COUNTTS > 0
			lAviso := .F.
	  	cAviso := STR0040+CRLF
		EndIf

		dbSelectArea(cResQRY)
		dbCloseArea()		

	EndIf

	// Despesas
	if ( oModelNVE:GetValue("NVE_ENCDES") == '1' ) .AND. ( NVE->NVE_ENCDES == '2' )
		cQuery := " SELECT COUNT(NVY.NVY_CCASO) COUNTDES "
		cQuery += "   FROM "+ RetSqlName( "NVY" )   +" NVY "
		cQuery += "  WHERE NVY.D_E_L_E_T_ = ' '
		cQuery += "    AND NVY.NVY_FILIAL = '" + xFilial( "NVE" ) +"' "
		cQuery += "    AND NVY.NVY_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NVY.NVY_CLOJA  = '" + cLoja    +"' "
		cQuery += "    AND NVY.NVY_CCASO  = '" + cCaso    +"' "
		cQuery += "    AND NVY.NVY_SITUAC = '1' "

		cQuery := ChangeQuery(cQuery)
		
		cResQRY := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

		If (cResQRY)->COUNTDES > 0
			lAviso := .F.
			cAviso += STR0041+CRLF
		EndIf

		dbSelectArea(cResQRY)
		dbCloseArea()		
		
	EndIf

// Serviços tabelados
	if ( oModelNVE:GetValue("NVE_ENCTAB") == '1' ) .AND. ( NVE->NVE_ENCTAB == '2' )
		cQuery := " SELECT COUNT(NV4.NV4_CCASO) COUNTLAN "
		cQuery += "   FROM "+ RetSqlName( "NV4" )   +" NV4 "
		cQuery += "  WHERE NV4.D_E_L_E_T_ = ' '
		cQuery += "    AND NV4.NV4_FILIAL = '" + xFilial( "NVE" ) +"' "
		cQuery += "    AND NV4.NV4_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NV4.NV4_CLOJA  = '" + cLoja    +"' "
		cQuery += "    AND NV4.NV4_CCASO  = '" + cCaso    +"' "
		cQuery += "    AND NV4.NV4_SITUAC = '1' "

		cQuery := ChangeQuery(cQuery)

		cResQRY := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

		If (cResQRY)->COUNTLAN > 0
			lAviso := .F.
	  	cAviso += STR0042
		EndIf

		dbSelectArea(cResQRY)
		dbCloseArea()
	EndIf
	
	RestArea( aArea )
	
	IF !lAviso
		Alert(cAviso)
	EndIF

return .T.

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070DTENC
Rotina para limpar a data de Encerramento

@author Felipe Bonvicini Conti
@since 02/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070DTENC() //Encerramento
Local dData

Do Case
	Case M->NVE_SITUAC == '1' // Em andamento
		dData := ''
		
	Case M->NVE_SITUAC == '2' // Encerrado
		dData := IIF(Empty(NVE->NVE_DTENCE), Date(), NVE->NVE_DTENCE)
		
EndCase

Return dData

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070DTREAB
Rotina para limpar a data de Reabertura

@author Felipe Bonvicini Conti
@since 02/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070DTREAB() // Reabertura
Local dData

Do Case
	Case M->NVE_SITUAC == '1' // Em andamento
		dData := IIF(Empty(NVE->NVE_DTREAB), Date(), NVE->NVE_DTREAB)
		
	Case M->NVE_SITUAC == '2' // Encerrado
		dData := ''
		
EndCase

Return dData

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070CLIEN
Rotina para validar se o cliente pode incluir casos

@author Felipe Bonvicini Conti
@since 05/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070CLIEN(oModel)
Local lRet := .T.

	If oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4
	
		NUH->(DBSetOrder(1))
		NUH->(DBSeek(xFILIAL('NUH') + M->NVE_CCLIEN + M->NVE_LCLIEN))
	
		If NUH->NUH_AJNV == '2'
		  JurMsgErro(STR0019)
		  lRet := .F.
		EndIf
	
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J070F3GRUPO
Rotina específica para a consulta padrão do grupo.

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070F3GRUPO()
Local lRet := .T.

	IF !Empty(M->NVE_CCLIEN)

		SA1->(DBSetOrder(1))
		SA1->(DBSeek(xFILIAL('SA1') + M->NVE_CCLIEN + M->NVE_LCLIEN))

	  lRet := IIF(Empty(SA1->A1_GRPVEN), .T., ACY->ACY_GRPVEN == SA1->A1_GRPVEN)

	EndIF

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J070GRUPO
Rotina utilizada para setar o grupo referente ao cliente.

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070GRUPO()
Local cQuery   := ''
Local cResQRY  := GetNextAlias()
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cCliente := ''
Local cLoja    := ''
Local cRet 		 := ''

	cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
	cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")

	cQuery += " SELECT A1_GRPVEN "
	cQuery += "   FROM "+ RetSqlName("SA1") +" SA1 "
	cQuery += "  WHERE SA1.D_E_L_E_T_ = ' ' "
	cQuery += "    AND SA1.A1_FILIAL = '" + xFilial( "SA1" ) +"' "
	cQuery += "    AND A1_COD  = '" + cCliente +"' "
	cQuery += "    AND A1_LOJA = '" + cLoja    +"' "
	cQuery := ChangeQuery(cQuery)
			
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	cRet := (cResQRY)->A1_GRPVEN

	dbSelectArea(cResQRY)
	dbCloseArea()
	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J070VALNUM
Rotina utilizada para setar o grupo referente ao cliente.

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070VALNUM()
Local lRet   := .T.
Local oModel := FWModelActive()

	If SuperGetMV( 'MV_JCASO1',, '1' ) == '1' // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
  	lRet := !Empty(oModel:GetValue("NVEMASTER","NVE_CCLIEN")) .And. !Empty(oModel:GetValue("NVEMASTER","NVE_LCLIEN"))
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J070F3GRUPO
Rotina específica para a consulta padrão de Cliente/Loja

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070F3CLI()
Local lRet := .T.

	IF !Empty(M->NVE_CGRPCL)
	  lRet := SA1->A1_GRPVEN == M->NVE_CGRPCL
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70GATICASO
Função utilizada para o gatilho do campo NUT_CCASO.

@author Felipe Bonvicini Conti
@since 17/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70GATICASO()
Local cTitulo   := ""
Local aArea     := GetArea()
Local aAreaNVE  := NVE->( GetArea() )
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local oModel    := FWModelActive()
Local bFiltro, cFiltro

	If IsInCallStack('JURA096') .Or. oModel:GetId() == "JURA096"
		cFiltro := NVE->( dbFilter() )
		bFiltro := IIf(!Empty(cFiltro), &('{|| '+AllTrim(cFiltro)+'}'), '')
		NVE->( dbClearFilter() )
		If cNumClien == "1" // 1 - Por cliente

		  NVE->(dbsetorder(2))
			IF NVE->(DBSeek(xFilial("NVE")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA')+FwFldGet('NUT_CCASO')))
				cTitulo := NVE->NVE_TITULO
			EndIF

		Else // 2 - Independente

		  NVE->(dbsetorder(4))
			IF NVE->(DBSeek(xFilial("NVE")+FwFldGet('NUT_CCASO')))
				oModel:LoadValue("NUTDETAIL","NUT_CCLIEN", NVE->NVE_CCLIEN)
				oModel:LoadValue("NUTDETAIL","NUT_CLOJA",  NVE->NVE_LCLIEN)
				oModel:LoadValue("NUTDETAIL","NUT_DCLIEN", POSICIONE("SA1",1,XFILIAL("SA1")+NVE->NVE_CCLIEN+NVE->NVE_LCLIEN,"A1_NOME"))
				cTitulo := NVE->NVE_TITULO
			EndIF

		EndIf
		
	ElseIf IsInCallStack('JURA070')
	
	  cTitulo := FwFldGet('NVE_TITULO')
	
	EndIf

	If !Empty(cFiltro)
		NVE->(dbSetFilter(bFiltro, cFiltro))
	EndIf

	RestArea(aAreaNVE)
	RestArea(aArea)

Return IIF(cTitulo == NIL, "", cTitulo)

//-------------------------------------------------------------------
/*/{Protheus.doc} J70VCONTR
Função utilizada para validar o campo de contrato

@author Felipe Bonvicini Conti
@since 18/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70VCONTR(cTipo)
Local cRet  := "@#@#"
Local aArea := GetArea()

  If FwFldGet('NVE_LITIS') == '2' // Não for Litsconsórcio

		Do Case
	    Case cTipo == 'C'
	
	      If !Empty(FwFldGet('NVE_CGRPCL'))
		      cRet := "@#NT0->NT0_CGRPCL == '" + M->NVE_CGRPCL + "'@#"
	      Else 
	  	    cRet := "@#NT0->NT0_CCLIEN == '" + M->NVE_CCLIEN + "' .And. NT0->NT0_CLOJA == '" + M->NVE_LCLIEN + "'@#"
	      EndIf
	
	  End Case

  EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070CONTR
Rotina para validar o relacionamento com contrato

@author Felipe Bonvicini Conti
@since 05/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070CONTR(oModel)
Local nI, lRet  := .T.
Local oModelNUT := oModel:GetModel("NUTDETAIL")
Local aHora := {}, aDesp := {}, aTab := {}
Local cErro := ''
Local aArea := GetArea()

	If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR

		NT0->(DBSetOrder(1))
		For nI := 1 to LEN(oModelNUT:aCols)

			If JModelGoLn(oModelNUT, nI)	.And. !oModelNUT:IsDeleted()
	 			
	 			NT0->(DBSeek(xFilial("NT0") + oModelNUT:GetValue("NUT_CCONTR")))
				If !Empty(NT0->NT0_CTPHON)
					NRA->(DBSetOrder(1))
		 			IF NRA->(DBSeek(xFilial("NRA") + NT0->NT0_CTPHON)) .And. NRA->NRA_COBRAH == '1'
						aAdd(aHora, oModelNUT:GetValue("NUT_CCONTR"))
		 			EndIF
	      EndIF
				
				If NT0->NT0_DESPES == '1'
					aAdd(aDesp, oModelNUT:GetValue("NUT_CCONTR"))
	      EndIF
	      
				IF NT0->NT0_SERTAB == '1'
					aAdd(aTab, oModelNUT:GetValue("NUT_CCONTR"))
	      EndIF
	      
			EndIF

		Next

		If Len(aHora) > 1
		  cErro := STR0024 + AtoC(aHora) + STR0027 + CRLF
		  lRet := .F.
		EndIF
		If Len(aDesp) > 1
		  cErro += STR0025 + AtoC(aDesp) + STR0027 + CRLF
		  lRet := .F.
		EndIF
		If Len(aTab) > 1
		  JurMsgErro(cErro + STR0026 + AtoC(aTab) + STR0027)
		  lRet := .F.
		EndIF

	EndIF

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70NPARCEL
Rotina para o preencher o campo de parcela

@author Felipe Bonvicini Conti
@since 21/12/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function J70NPARCEL()             

Local nRet, cRet := CriaVar("NUI_PARC", .F.)
Local	oModel     := FWModelActive()
Local oModelNUI  := oModel:GetModel("NUIDETAIL")
Local nI, aCods  := {}

	For nI := 1 to LEN(oModelNUI:aCols)
	
		If JModelGoLn(oModelNUI, nI)	.And. !oModelNUI:IsDeleted()
			aAdd(aCods, oModelNUI:GetValue("NUI_PARC"))
		EndIF

	Next

	aSort(aCods)
  If !Empty(aCods) 
		nRet := Val(aCods[LEN(aCods)])+1
	Else
		nRet := 1
	EndIF
	cRet := PADL(nRet,LEN(cRet),'0')

Return  cRet


//-------------------------------------------------------------------
/*/ { Protheus.doc } J70VLRAJUST
Rotina para ajuste de valor de categoria e participante

@author Felipe Bonvicini Conti
@since 23/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
function J70VLRAJUST(cAlias, oModel)
Local nValor  := 0
Local nValor1, nValor2, cRegra

Default oModel := FWModelActive()

nValor1 := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_VALOR1")
nValor2 := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_VALOR2")
cRegra  := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_REGRA")

	Do Case
	Case cRegra == "1" // Percentual
		nValor := nValor1 + (nValor1 * (nValor2/100))
	Case cRegra == "2" // Soma
		nValor := nValor1 + nValor2
	Case cRegra == "3" // Fixo
		nValor := nValor2
	Case cRegra == "4" // Categoria
		nValor := nValor1
	End Case

Return nValor

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070VNV2
Rotina para validar a categoria da exceção de Exceção da Tabela de Honorários

@author Felipe Bonvicini Conti
@since 23/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VNV2(oModel, cAlias)
Local lRet := .T.

	/*If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR
	  If !Empty(oModel:GetValue(cAlias+"DETAIL", cAlias+"_CPART")) .And. !Empty(oModel:GetValue(cAlias+"DETAIL", cAlias+"_CCAT"))
			If oModel:GetValue(cAlias+"DETAIL", cAlias+"_REGRA") == '4' .And. Empty(oModel:GetValue(cAlias+"DETAIL", cAlias+"_VALOR1"))
				lRet := .F.
				JurMsgErro(STR0029) // " Exceção na Tab honorários(Participante): O valor da categoria deve esta preenchido
			EndIf									//   quando a regra estiver definida como 'Categoria' "
		EndIf
	EndIF
   */
Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70ATUCATEG
Rotina para atualizar os campos das categorias.

@author Felipe Bonvicini Conti
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70AtuCateg(oModel, cAlias)
Local oModelNV1, oModelNV2, oModelNUW, oModelNV0
Local nI, nLinNV1Old, nLinNUWOld, nLinNV2Old, nLinNV0Old

Default oModel := FWModelActive()
Default cAlias := ""

oModelNV1 := oModel:GetModel("NV1DETAIL")
oModelNUW := oModel:GetModel("NUWDETAIL")
oModelNV2 := oModel:GetModel("NV2DETAIL")
oModelNV0 := oModel:GetModel("NV0DETAIL")

//Salva as linhas posicionadas para restaurá-las quando atualizar a tela
nLinNV1Old := oModelNV1:nLine
nLinNUWOld := oModelNUW:nLine
nLinNV2Old := oModelNV2:nLine
nLinNV0Old := oModelNV0:nLine

//	If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR // Inclusão ou Alteração

If Empty(cAlias) .Or. cAlias == "NV1"
	
	For nI := 1 to Len(oModelNV1:aCols)
		oModelNV1:GoLine(nI)
		If !oModelNV1:IsDeleted()
			J70SetCateg("NV1", oModel)
		EndIf
	Next
	
EndIF

If Empty(cAlias) .Or. cAlias == "NUW"
	
	For nI := 1 to Len(oModelNUW:aCols)
		oModelNUW:GoLine(nI)
		If !oModelNUW:IsDeleted()
			J70SetCateg("NUW", oModel)
		EndIf
	Next
	
EndIF

If Empty(cAlias) .Or. cAlias == "NV2"
	
	For nI := 1 to Len(oModelNV2:aCols)
		oModelNV2:GoLine(nI)
		If !oModelNV2:IsDeleted() .And. !Empty(oModel:GetValue("NV2DETAIL", "NV2_CPART"))
			J70SetCateg("NV2", oModel)
		EndIf
	Next
	
EndIf

If Empty(cAlias) .Or. cAlias == "NV0"
	
	For nI := 1 to Len(oModelNV0:aCols)
		oModelNV0:GoLine(nI)
		If !oModelNV0:IsDeleted() .And. !Empty(oModel:GetValue("NV0DETAIL", "NV0_CPART"))
			J70SetCateg("NV0", oModel)
		EndIf
	Next
	
EndIf

//  EndIF

//Restaura as linhas posicionadas para não perder as referências em tela
oModelNV1:GoLine(nLinNV1Old)
oModelNUW:GoLine(nLinNUWOld)
oModelNV2:GoLine(nLinNV2Old)
oModelNV0:GoLine(nLinNV0Old)

//	oModel:Refresh()

Return Nil

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70SetCateg
Rotina para setar os campos de categoria.

@author Felipe Bonvicini Conti
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70SetCateg(cAlias, oModel)
Local nOpc := oModel:GetOperation()

If !Empty(oModel:GetValue(cAlias+"DETAIL", cAlias+"_CCAT"))
	If nOpc == 1	
		oModel:LoadValue(cAlias+"DETAIL",cAlias+"_VALOR1", JURA070VL0(cAlias, oModel))
		oModel:LoadValue(cAlias+"DETAIL",cAlias+"_VALOR3", J70VLRAJUST(cAlias, oModel))
	Else
		oModel:SetValue(cAlias+"DETAIL",cAlias+"_VALOR1", JURA070VL0(cAlias, oModel))
		oModel:SetValue(cAlias+"DETAIL",cAlias+"_VALOR3", J70VLRAJUST(cAlias, oModel))
	EndIf
EndIf

If cAlias == "NV2" .Or. cAlias == "NV0"
	If nOpc == 1
		oModel:LoadValue(cAlias+"DETAIL",cAlias+"_DCAT1", J70GATDCAT(cAlias))
	Else                                                                     
		oModel:SetValue(cAlias+"DETAIL",cAlias+"_DCAT1", J70GATDCAT(cAlias))
	EndIf
EndIf

Return Nil


//-------------------------------------------------------------------
/*/ { Protheus.doc } J70GATDCAT
Rotina para o gatilho do campo de categoria

@author Felipe Bonvicini Conti
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70GATDCAT(cAlias)
Local cCateg := Posicione("NUR",1,XFILIAL("NUR")+FwFldGet(cAlias+"_CPART"),"NUR_CCAT")
Return Posicione("NRN",1,xFilial("NRN")+cCateg,"NRN_DESC")

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070VLDCP
Rotina para validar o campo de tipo de originação

@author Felipe Bonvicini Conti
@since 14/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VLDCP(cStrunt, cCampo)
Local lRet := .T.

	lRet := JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_ATIVO','1') .AND. ( JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_TIPO','1') .OR. ;
																																	 JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_TIPO','3') )

  If !lRet
		JurMsgErro( STR0034 ) // "Código inválido"
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VPART
Valida se há participações obrigatórias não preenchidas
Valida se os percentuais de participação e os participantes
correspondem aos parâmestros do tipo de originação

@Return lRet	 		A validação está ok

@author Felipe Bonvicini Conti
@since 14/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VPART(oModel)
Local lRet      := .T.
Local aParticip := {} //Vetor com a soma do percentual das participações por tipo de originação
 											//{ tipo , soma }
Local oModelNUK := oModel:GetModel("NUKDETAIL")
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
Local nAtOldNUK := oModelNUK:nLine
	
	cQuery := " SELECT NRI.NRI_COD, NRI.NRI_DESC "
	cQuery += "   FROM "+RetSqlName("NRI")+ " NRI "
	cQuery += "  WHERE NRI.D_E_L_E_T_ = '' "
	cQuery += "    AND NRI.NRI_FILIAL = '" + xFilial("NRI") + "' "
	cQuery += "    AND ( NRI.NRI_TIPO = 1 OR NRI.NRI_TIPO = 3 )"
	cQuery += "    AND NRI.NRI_ATIVO  = 1 "
	cQuery += "    AND NRI.NRI_OBRIGA = 1 "
	
	cQuery := ChangeQuery(cQuery)
					
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
	cMsg := STR0035 + CRLF
	dbGoTop()
	while !(cResQRY)->(EOF())

		nPosCpo := aScan( oModelNUK:aHeader, { |x| x[2] == "NUK_CTIPO" } )
		nPos 		:= aScan( oModelNUK:aCols,   { |x| x[nPosCpo] == (cResQRY)->NRI_COD .AND. !x[len(x)] } )
                                                             //    
		If nPos == 0  .OR. ( nPos > 0 .AND. JModelGoLn(oModelNUK, nPos) .And. oModelNUK:IsDeleted() )
			cMsg +=  (cResQRY)->NRI_COD + " - " +AllTrim( (cResQRY)->NRI_DESC) + ". " + CRLF
			lRet := .F.
		EndIf
		(cResQRY)->( dbSkip() )
	End

  nQdtLinha := oModelNUK:GetQtdLine()
	if nQdtLinha > 0 .AND. lRet
		cMsg := STR0036 +CRLF
		For nLinha := 1 to nQdtLinha	
			oModelNUK:GoLine(nLinha)
			if !oModelNUK:IsDeleted()
				cIncSocio := Posicione('NRI',1,xFilial('NRI')+ FwFldGet("NUK_CTIPO",nLinha), 'NRI_INCSOC' )	
		    If cIncSocio == '1'
		    	cSocio := Posicione('NUR',1,xFilial('NUR')+ FwFldGet("NUK_CPART",nLinha), 'NUR_SOCIO' )	
					IF cSocio <> '1'
						lRet := .F.
						if at( allTrim( FwFldGet("NUK_CTIPO",nLinha) ) , cMsg ) == 0
							cMsg +=  allTrim( FwFldGet("NUK_CTIPO",nLinha) + " - " + FwFldGet("NUK_DTIPO",nLinha) ) + ". "+CRLF
						EndIf
					EndIF
		    EndIf
		  EndIf
		Next
	EndIf

  nQdtLinha := oModelNUK:GetQtdLine()
	if nQdtLinha > 0 .AND. lRet
		For nLinha := 1 to nQdtLinha
			oModelNUK:GoLine( nLinha )
			if !Empty(FwFldGet("NUK_CTIPO",nLinha))			 
				nPos := aScan( aParticip, { |aX| aX[1] ==  FwFldGet("NUK_CTIPO",nLinha) } )

				if  !oModelNUK:IsDeleted()
					If nPos > 0 
						aParticip[nPos][2] := aParticip[nPos][2] + FwFldGet("NUK_PERC",nLinha)
					Else
						aAdd( aParticip,  { allTrim( FwFldGet("NUK_CTIPO",nLinha) ) , FwFldGet("NUK_PERC",nLinha), allTrim( FwFldGet("NUK_DTIPO",nLinha) )  } )		
					EndIf
				EndIf
			EndIF		
		Next
	  cMsg := STR0037 + CRLF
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

	oModelNUK:GoLine( nAtOldNUK )                                      

	If !lRet
		JurMsgErro( cMsg )		
	EndIf

	(cResQRY)->( dbCloseArea() )
	
	RestArea(aAreaNUH)	
	RestArea(aAreaSA1)	
	RestArea(aArea)	

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070VERPRE
Rotina para validar se exite pré-fatura para o Caso

@author Jacques Alves Xavier
@since 25/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VERPRE(oModel)
Local	lRet := .T.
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
		cQuery += "   AND NX1.NX1_CCLIEN = '"  + M->NVE_CCLIEN + "'"
		cQuery += "   AND NX1.NX1_CLOJA = '"  + M->NVE_LCLIEN + "'"
		cQuery += "   AND NX1.NX1_CCASO = '"  + M->NVE_NUMCAS + "'"
		
		cQuery := ChangeQuery(cQuery)
				
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
	
		If !Empty((cResQRY)->NX0_COD)
	  	If MsgYesNo(STR0049) // Existe pré-fatura para este Caso. Deseja apagar a pré-fatura para efetuar a alteração?.
        JA202CANPF((cResQRY)->NX0_COD)
	  	Else
	  	  lRet := .F.  
	  	  If !lRet
	  	    JurMsgErro(STR0050) // Não foi possível realizar as alterações!      
	  	  EndIf
    	EndIf
		EndIf

		dbSelectArea(cResQRY)
  	(cResQRY)->( dbcloseArea() )
//		dbCloseArea()		

	RestArea( aArea )	

return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70ATUNT7
Rotina para Atualizar o valor do campo revisado da tabela NT7

@author Felipe Bonvicini Conti
@since 02/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70ATUNT7(oModelNT7)
Local nQtd     := oModelNT7:GetQtdLine()
Local nLineOld := oModelNT7:nLine
Local nI

	For nI:=1 to nQtd
	  oModelNT7:GoLine(nI)
	  If !oModelNT7:IsDeleted()
	  	oModelNT7:SetValue("NT7_REV", "2")
	  EndIF
	Next

	oModelNT7:GoLine(nLineOld)

Return Nil   

//-------------------------------------------------------------------
/*/{Protheus.doc} J070ValCpo
Validação dos campos: Grupo, Cliente e Loja

@Return   lRet  .T. ou .F.

@author Jacques Alves Xavier
@since 11/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070ValCpo()

Local lRet := .T.
Local oModel  := FwModelActive()
Local cGrupo  := oModel:GetValue("NVEMASTER", "NVE_CGRPCL")
Local cClien  := oModel:GetValue("NVEMASTER", "NVE_CCLIEN")
Local cLoja   := oModel:GetValue("NVEMASTER", "NVE_LCLIEN")

// Para o código do grupo do cliente
/*
If __ReadVar $ "M->NVE_CGRPCL"
	// Se o cliente anteriormente selecionado não fizer parte do grupo, limpa ele
	If Empty( cGrupo ) .Or. !ExistCpo( "ACY", cGrupo, 1 ) .Or. (!Empty(cClien) .And. !Empty(cLoja) .And. Posicione("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_GRPVEN") <> cGrupo)
		oModel:ClearField( "NVEMASTER", "NVE_CCLIEN" )
		oModel:ClearField( "NVEMASTER", "NVE_LCLIEN" )
		oModel:ClearField( "NVEMASTER", "NVE_DCLIEN" )
		If Empty( cGrupo )
			oModel:ClearField( "NVEMASTER", "NVE_DGRPCL" )
		EndIf			
		oModel:ClearField( "NVEMASTER", "NVE_CESCRI" )
		oModel:ClearField( "NVEMASTER", "NVE_DESCRI" )
		oModel:ClearField( "NVEMASTER", "NVE_CPART1" )
		oModel:ClearField( "NVEMASTER", "NVE_DPART1" )
		oModel:ClearField( "NVEMASTER", "NVE_CTABH" )
		oModel:ClearField( "NVEMASTER", "NVE_DTABH" )
		oModel:ClearField( "NVEMASTER", "NVE_CIDIO" )
		oModel:ClearField( "NVEMASTER", "NVE_DIDIO" )
	Else
		oModel:LoadValue( "NVEMASTER", "NVE_DGRPCL", Posicione("ACY", 1, xFilial("ACY") + cGrupo, "ACY_DESCRI" ) )		
	EndIf
EndIf
  */
// Para o código do cliente
If lRet .And. __ReadVar $ "M->NVE_CCLIEN|M->NVE_LCLIEN"
	If __ReadVar $ "M->NVE_CCLIEN" .And. !Empty(cLoja)
		oModel:ClearField( "NVEMASTER", "NVE_LCLIEN" )
		cLoja := ""	
	EndIf 
	
	If Empty(cClien)
		oModel:ClearField( "NVEMASTER", "NVE_LCLIEN" )	
		oModel:ClearField( "NVEMASTER", "NVE_DCLIEN" )	  			
		oModel:ClearField( "NVEMASTER", "NVE_CESCRI" )
		oModel:ClearField( "NVEMASTER", "NVE_DESCRI" )
		oModel:ClearField( "NVEMASTER", "NVE_CPART1" )
		oModel:ClearField( "NVEMASTER", "NVE_DPART1" )
		oModel:ClearField( "NVEMASTER", "NVE_CTABH" )
		oModel:ClearField( "NVEMASTER", "NVE_DTABH" )
		oModel:ClearField( "NVEMASTER", "NVE_CIDIO" )
		oModel:ClearField( "NVEMASTER", "NVE_DIDIO" )		
	Else
		// Se a loja estiver preenchida, considera ela na procura, se não, por enquanto só avalia o cliente
		If !Empty(cLoja)
			lRet := ExistCpo( "SA1", cClien + cLoja, 1 )
		Else
			Return .T.
		EndIf
		// Repreenche o código do grupo (Independentemente de já estar certo ou não)
		If lRet
			//oModel:LoadValue( "NVEMASTER", "NVE_CGRPCL", Posicione("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" ) )
			//cGrupo := Posicione( "SA1", 1, xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" ) 	
			//oModel:LoadValue( "NVEMASTER", "NVE_DGRPCL", Posicione("ACY",1,xFilial("ACY") + cGrupo,"ACY_DESCRI" ) )
			oModel:LoadValue( "NVEMASTER", "NVE_DCLIEN", Posicione("SA1",1,xFilial("SA1") + cClien + cLoja, "SA1->A1_NOME" ) )
		EndIf        
	EndIf
EndIf  
Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070EXITO
Rotina para validar se o caso possui êxito

@author Juliana Iwayama Velho
@since 17/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070EXITO(oModel)
Local lRet     := .T.
Local oModelNUI:= oModel:GetModel('NUIDETAIL')
Local nQtdeNUI := oModelNUI:GetQtdLine()
Local nNUI     := 0    
Local nCt      := 0

If (oModel:GetOperation()) == 3 .Or. (oModel:GetOperation()) == 4
	
	For nCt := 1 To nQtdeNUI
		
		oModelNUI:GoLine( nCt )
		
		If !oModelNUI:IsDeleted()
			
			If oModelNUI:IsUpdated() 
				nNUI++
			EndIf
			
		EndIf
		
	Next
	
	if nNUI  > 0
		JurMsgErro(STR0062)
		lRet := .F.
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070DEXIT
Rotina para apagar as parcelas de êxito quando o mesmo for alterado

@author Juliana Iwayama Velho
@since 17/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JA070DEXIT(oModel)
Local lRet     := .T.
Local oModelNUI:= oModel:GetModel('NUIDETAIL')
Local nQtdeNUI := oModelNUI:GetQtdLine()
Local nNUI     := 0
Local nCt      := 0

If (oModel:GetOperation()) == 3 .Or. (oModel:GetOperation()) == 4
	
	For nCt := 1 To nQtdeNUI		
		oModelNUI:GoLine( nCt )		
		If !oModelNUI:IsDeleted() .And. oModelNUI:GetValue('NUI_SITUAC') == '1' .And. oModelNUI:IsUpdated()			
			nNUI++		
		EndIf		
	Next
	
	if nNUI  > 0
		If MsgYesNo(STR0063)
			For nCt := 1 To nQtdeNUI				
				oModelNUI:GoLine( nCt )				
				If !oModelNUI:IsDeleted() .And. oModelNUI:GetValue('NUI_SITUAC') == '1'
					oModelNUI:DeleteLine()					
				EndIf				
			Next
		Else
			JurMsgErro(STR0061) 
			lRet := .F.
		EndIf
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70VACONTR
Função utilizada para validar o campo de contrato

@author Jacques Alves Xavier
@since 24/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70VACONTR(cTipo)
Local lRet  := .T.
Local aArea := GetArea()

  If FwFldGet('NVE_LITIS') == '2' // Não for Litsconsórcio

		Do Case
	    Case cTipo == 'V'
	
		  NT0->(dbsetorder(1))		  
		  If !Empty(FwFldGet('NVE_CGRPCL'))
			  NT0->(dbsetorder(1))
  			lRet := NT0->(DBSeek(xFilial("NT0")+FwFldGet('NUT_CCONTR'))) .And. FwFldGet('NVE_CGRPCL') == NT0->NT0_CGRPCL
  		Else 
  			lRet := NT0->(DBSeek(xFilial("NT0")+FwFldGet('NUT_CCONTR'))) .And. ;
  					    FwFldGet('NVE_CCLIEN') == NT0->NT0_CCLIEN .And. FwFldGet('NVE_LCLIEN') == NT0->NT0_CLOJA
  		EndIf
	
	  End Case

  EndIf

	RestArea(aArea)

Return lRet

