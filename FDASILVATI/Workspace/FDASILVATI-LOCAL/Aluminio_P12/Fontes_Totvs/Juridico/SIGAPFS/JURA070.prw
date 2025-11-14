#INCLUDE "JURA070.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWMBROWSE.CH"

#DEFINE ANOMES  1
#DEFINE PERC    3
#DEFINE OK      4

#DEFINE AMINI   1
#DEFINE AMFIM   2
#DEFINE PART    3
#DEFINE TIPO    4
#DEFINE PERCENT 5
#DEFINE DTIPO   6

//Static aCpoRmvNVE := NIL

Static aShow         := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"},{.F.,Nil},{.F.,Nil}}
Static _J96GrpCli
Static _J96CodCli
Static _J96LojCli
Static _aCnt070      := {}

Static _cNumCaso     := SuperGetMV('MV_JCASO1',,'1') // 1 = Depende do Cliente; 2 = Independente de Cliente
Static _lPreservCaso := (_cNumCaso == "2") .And. SuperGetMV('MV_JCASO3',,.F.) // .T./.F. = Preserva ou não o número do Caso de Origem quando for Independente de Cliente.
Static __InMsgRun    := .F.
Static lJ170GRAVA   := FindFunction("J170GRAVA") //Proteção em caso de atualização deste fonte sem os demais da integração com Legal Desk
Static lIntegracao  := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') //Adicionado para não afetar a performance da tela quando o parâmetro de fila de integração está desativado
Static lIntRevis    := lIntegracao .And. (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA070
// Cadastro de Casos

@author David Gonçalves Fernandes
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA070()
Private oBrowse := Nil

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
aAdd( aRotina, { STR0065, "JA070REVAL()"   , 0, 8, 0, NIL } ) // "Revalorizar TSs"
aAdd( aRotina, { STR0090, "JFiltraCaso(oBrowse)"  , 0, 8, 0, NIL } ) // "Casos Sem Contrato"
If _lPreservCaso
	aAdd( aRotina, { STR0109, "JA070NoRev()"   , 0, 8, 0, NIL } ) // "Casos não revisados"
EndIf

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
Local oView      := Nil
Local bNVECas    := {|xAux| !AllTrim(xAux) $ 'NVE_CCLINV|NVE_CLJNV|NVE_CCASNV|NVE_CCLIAN|NVE_CLOJAN|NVE_CCASAN|NVE_REVISA|NVE_DTREVI|NVE_SGLREV|NVE_CPARTR|NVE_DPARTR|NVE_OBSREV'}
Local bNVERem    := {|xAux|  AllTrim(xAux) $ 'NVE_CCLINV|NVE_CLJNV|NVE_CCASNV|NVE_CCLIAN|NVE_CLOJAN|NVE_CCASAN|NVE_REVISA|NVE_DTREVI|NVE_SGLREV|NVE_CPARTR|NVE_DPARTR|NVE_OBSREV'}
Local oModel     := FWLoadModel( "JURA070",  )
Local oStruct    := FWFormStruct( 2, "NVE", bNVECas )  //Caso
Local oStructNUU := FWFormStruct( 2, "NUU" )   //Histórico do Caso
Local oStructREM := FWFormStruct( 2, "NVE", bNVERem )  //Remanejamento de Caso
Local oStructNUT := FWFormStruct( 2, "NUT" )   //Relac. Contrato X Casos
Local oStructNUW := FWFormStruct( 2, "NUW" )   //Hist. Exc da tab honor - cat
Local oStructNV0 := FWFormStruct( 2, "NV0" )   //Hist. Exc da tab honor - part
Local oStructNWL := FWFormStruct( 2, "NWL" )   //Condição de Êxito
Local oStructNUK := FWFormStruct( 2, "NUK" )   //Participação no Caso
Local oStructNVF := FWFormStruct( 2, "NVF" )   //Participação no Caso - Hist.
Local oStructNT7 := FWFormStruct( 2, "NT7" )   //Título do Caso por Idioma
Local oStructNY1 := FWFormStruct( 2, "NY1" )   //histórico do remanejamento

JurSetAgrp( 'NVE',, oStruct ) //Define os agrupamentos dos campos

oStruct:RemoveField( "NVE_CPART1" )
oStruct:RemoveField( "NVE_CPART2" )
oStruct:RemoveField( "NVE_CPART3" )
oStruct:RemoveField( "NVE_CPART4" )
If (NVE->( FieldPos( "NVE_CPART5" )) > 0 )
	oStruct:RemoveField( "NVE_CPART5" )
EndIf
oStruct:RemoveField( "NVE_CPARTR" )

//Campos de estão no Cadastro Principal
oStructNUU:RemoveField( "NUU_CCLIEN" )				//Caso
oStructNUU:RemoveField( "NUU_CLOJA"  )
oStructNUU:RemoveField( "NUU_CCASO"  )

oStructNUT:RemoveField( "NUT_CCLIEN" )				//Relac. Contrato X Casos
oStructNUT:RemoveField( "NUT_CLOJA"  )
oStructNUT:RemoveField( "NUT_DCLIEN" )
oStructNUT:RemoveField( "NUT_CCASO"  )
oStructNUT:RemoveField( "NUT_DCASO"  )
oStructNUT:RemoveField( "NUT_CPART1" )

oStructNUW:RemoveField( "NUW_COD"    ) 				//Hist. Exc da tab honor - cat
oStructNUW:RemoveField( "NUW_CCLIEN" )
oStructNUW:RemoveField( "NUW_CLOJA"  )
oStructNUW:RemoveField( "NUW_CCASO"  )

oStructNV0:RemoveField( "NV0_COD"    )  			//Hist. Exc da tab honor - part
oStructNV0:RemoveField( "NV0_CCLIEN" )
oStructNV0:RemoveField( "NV0_CLOJA"  )
oStructNV0:RemoveField( "NV0_CCASO"  )
oStructNV0:RemoveField( "NV0_CPART"  )

oStructNUK:RemoveField( "NUK_CCLIEN" )		   //Particpação no Caso
oStructNUK:RemoveField( "NUK_CLOJA"  )
oStructNUK:RemoveField( "NUK_NUMCAS" )
oStructNUK:RemoveField( "NUK_CPART"  )
oStructNUK:RemoveField( "NUK_MARCA"  )

oStructNVF:RemoveField( "NVF_COD"    )
oStructNVF:RemoveField( "NVF_CCLIEN" )       //Particpação no Caso - Hist
oStructNVF:RemoveField( "NVF_CLOJA"  )
oStructNVF:RemoveField( "NVF_NUMCAS" )
oStructNVF:RemoveField( "NVF_CPART"  )
oStructNVF:RemoveField( "NVF_MARCA"  )

oStructNWL:RemoveField(	"NWL_COD"	 )		//Condição de Êxito
oStructNWL:RemoveField(	"NWL_CCLIEN" )
oStructNWL:RemoveField(	"NWL_CLOJA"  )
oStructNWL:RemoveField(	"NWL_DCLIEN" )
oStructNWL:RemoveField(	"NWL_NUMCAS" )
oStructNWL:RemoveField(	"NWL_DCASO"  )

oStructNT7:RemoveField( "NT7_COD"    )
oStructNT7:RemoveField( "NT7_CCLIEN" )
oStructNT7:RemoveField( "NT7_CLOJA"  )
oStructNT7:RemoveField( "NT7_CCASO"  )

If _lPreservCaso
	oStructNY1:RemoveField( "NY1_CPART" )
	oStructNY1:RemoveField( "NY1_CPARTR" )
EndIF

//Bloqueia a edicao da NUT quando chamada pela rotina de cadastro de contratos
If IsInCallStack("JURA096")
	oStructNUT:SetProperty( 'NUT_CCONTR', MODEL_FIELD_NOUPD, .F. )
EndIf

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA070_CASO", oStruct  , "NVEMASTER" )

oView:AddGrid( "JURA070_HIST", oStructNUU, "NUUDETAIL" )

oView:AddGrid( "JURA070_RELA", oStructNUT, "NUTDETAIL" )
oView:AddGrid( "JURA070_HEXC", oStructNUW, "NUWDETAIL" )
oView:AddGrid( "JURA070_HEXP", oStructNV0, "NV0DETAIL" )
oView:AddGrid( "JURA070_PART", oStructNUK, "NUKDETAIL" )
oView:AddGrid( "JURA070_HPAR", oStructNVF, "NVFDETAIL" )
oView:AddGrid( "JURA070_CEXI", oStructNWL, "NWLDETAIL" )
oView:AddGrid( "JURA070_TITU", oStructNT7, "NT7DETAIL" )
oView:AddField( "JURA070_REM", oStructREM, "NVEMASTER" )

If _lPreservCaso
	oView:AddGrid( "JURA070_HISREM", oStructNY1, "NY1DETAIL" ) // Histórico do remanejamento
EndIf

oView:CreateFolder("FOLDER_01")
oView:AddSheet("FOLDER_01", "ABA_01_01", STR0007 )  //Caso
oView:AddSheet("FOLDER_01", "ABA_01_02", STR0010 )  //Histórico do caso
oView:AddSheet("FOLDER_01", "ABA_01_03", STR0023 )  //Relac. Contrato X Casos
oView:AddSheet("FOLDER_01", "ABA_01_04", STR0015 )  //Exceção na Tab honorários
oView:AddSheet("FOLDER_01", "ABA_01_05", STR0016 )  //"Condição de Êxito"
oView:AddSheet("FOLDER_01", "ABA_01_06", STR0017 )  //Participação no Caso
oView:AddSheet("FOLDER_01", "ABA_01_07", STR0051 )  //Título do Caso por Idioma
oView:AddSheet("FOLDER_01", "ABA_01_08", STR0136 )  // Remanejamento

oView:createHorizontalBox("BOX_01_F01_A01",100,,,"FOLDER_01","ABA_01_01") //Caso
oView:createHorizontalBox("BOX_01_F01_A02",100,,,"FOLDER_01","ABA_01_02") //Histórico do caso
oView:createHorizontalBox("BOX_01_F01_A03",100,,,"FOLDER_01","ABA_01_03") //Relac. Contrato X Casos

oView:createHorizontalBox("BOX_02_F01_A04",100,,,"FOLDER_01","ABA_01_04")   //Exceção Tab H.

oView:CreateFolder("FOLDER_02","BOX_02_F01_A04")
oView:AddSheet("FOLDER_02", "ABA_02_01", STR0013 )     //Exceção tab h - categ
oView:AddSheet("FOLDER_02", "ABA_02_02", STR0014 ) 	   //Exceção tab h - paricip

oView:createHorizontalBox("BOX_02_F01_A05",100,,,"FOLDER_01","ABA_01_05") //Êxito
oView:CreateFolder("FOLDER_03","BOX_02_F01_A05")
oView:AddSheet("FOLDER_03", "ABA_03_01", STR0072 ) 	   //Êxito - Condição

oView:createHorizontalBox("BOX_01_F02_A01",100,,,"FOLDER_02","ABA_02_01")  // Exceção Tab H. categ - Hist
oView:createHorizontalBox("BOX_01_F02_A02",100,,,"FOLDER_02","ABA_02_02")  // Exceção Tab H. particip - Hist.
oView:createHorizontalBox("BOX_01_F01_A06",50,,,"FOLDER_01","ABA_01_06")  // Participação no Caso
oView:createHorizontalBox("BOX_02_F01_A06",50,,,"FOLDER_01","ABA_01_06")  // Participação no Caso - Hist
oView:createHorizontalBox("BOX_01_F03_A05",100,,,"FOLDER_03","ABA_03_01") //Êxito - Condição
oView:createHorizontalBox("BOX_01_F01_A07",100,,,"FOLDER_01","ABA_01_07") // Título do Caso por Idioma

If _lPreservCaso
	oView:createHorizontalBox("BOX_01_F01_A08",50,,,"FOLDER_01","ABA_01_08") //Field de remanejamento
	oView:createHorizontalBox("BOX_02_F01_A08",50,,,"FOLDER_01","ABA_01_08") // Histórico do remanejamento
Else
	oView:createHorizontalBox("BOX_01_F01_A08",100,,,"FOLDER_01","ABA_01_08") //Field de remanejamento
EndIf

oView:SetOwnerView( "JURA070_CASO", "BOX_01_F01_A01" )
oView:SetOwnerView( "JURA070_HIST", "BOX_01_F01_A02" )
oView:SetOwnerView( "JURA070_RELA", "BOX_01_F01_A03" )
oView:SetOwnerView( "JURA070_HEXC", "BOX_01_F02_A01" )
oView:SetOwnerView( "JURA070_HEXP", "BOX_01_F02_A02" )
oView:SetOwnerView( "JURA070_PART", "BOX_01_F01_A06" )
oView:SetOwnerView( "JURA070_HPAR", "BOX_02_F01_A06" )
oView:SetOwnerView( "JURA070_CEXI", "BOX_01_F03_A05" )
oView:SetOwnerView( "JURA070_TITU", "BOX_01_F01_A07" )
oView:SetOwnerView( "JURA070_REM",  "BOX_01_F01_A08" )

If _lPreservCaso

	oView:SetOwnerView( "JURA070_HISREM", "BOX_02_F01_A08" )

	oView:SetNoInsertLine( "JURA070_HISREM" )
	oView:SetNoUpdateLine( "JURA070_HISREM" )
	oView:SetNoDeleteLine( "JURA070_HISREM" )
	oView:EnableTitleView( "JURA070_HISREM" )

EndIf

//Bloqueia a edicao da NUT quando chamada pela rotina de cadastro de contratos
If IsInCallStack("JURA096")
	oView:SetNoInsertLine( 'JURA070_RELA' )
	oView:SetNoUpdateLine( 'JURA070_RELA' )
	oView:SetNoDeleteLine( 'JURA070_RELA' )
EndIf

oView:SetDescription( STR0007 ) // "Caso"
oView:EnableControlBar( .T. )

oView:EnableTitleView( "JURA070_HEXC"   )
oView:EnableTitleView( "JURA070_HEXP"   )
oView:EnableTitleView( "JURA070_HPAR"   )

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
Local oStruct    := FWFormStruct( 1, "NVE" )//, bNVECas )   //Caso
Local oStructNUU := FWFormStruct( 1, "NUU" )   //Histórico do Caso
Local oStructNUT := FWFormStruct( 1, "NUT" )   //Relac. Contrato X Casos
Local oStructNUW := FWFormStruct( 1, "NUW" )   //Hist. Exc da tab honor - cat
Local oStructNV0 := FWFormStruct( 1, "NV0" )   //Hist. Exc da tab honor - part
Local oStructNWL := FWFormStruct( 1, "NWL" )   //Condição de Êxito
Local oStructNUK := FWFormStruct( 1, "NUK" )   //Participação no Caso
Local oStructNVF := FWFormStruct( 1, "NVF" )   //Participação no Caso - Hist.
Local oStructNT7 := FWFormStruct( 1, "NT7" )   //Título do Caso por Idioma
Local oStructNY1 := FWFormStruct( 1, "NY1" )   //Histórico do remanejamento

//Bloqueia a edicao da NUT quando chamada pela rotina de cadastro de contratos
If IsInCallStack("JURA096")
	oStructNUT:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
EndIf

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------

oModel:= MPFormModel():New( "JURA070", /*Pre-Validacao*/, { |oX| J070POSVAL(oX) }/*Pos-Validacao*/, {|oX| J070COMMIT(oX,.T.)}/*Commit*/,/*Cancel*/)

oModel:AddFields("NVEMASTER", Nil, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/, /*Carga de Dados*/)

//     AddGrid( Id Model   , Owner Model, Estrutura , Pre-Validacao Linha   , Pos-Validacao Linha                            , Pre Form, Pos Form             , Carga de Dados                                )
oModel:AddGrid( "NUUDETAIL", "NVEMASTER", oStructNUU, Nil                   , {|oX| JHistValid(oX)}                          , Nil     , Nil                  , {|oGrid| JLoadGrid(oGrid,"NUU_AMINI",oModel)} )
oModel:AddGrid( "NUTDETAIL", "NVEMASTER", oStructNUT, {|oX| J070NUTPre(oX)} , {|oX| J070NUTPos(oX)}                          , Nil     , {|oX| J70NUTPosF(oX)}, Nil                                           )
//oModel:AddGrid( "NV1DETAIL", "NVEMASTER", oStructNV1, Nil                   , Nil                                            , Nil     , Nil                  , Nil                                           )
oModel:AddGrid( "NUWDETAIL", "NVEMASTER", oStructNUW, Nil                   , {|oX| JHistValid(oX,{"NUW_CCAT"})}             , Nil     , Nil                  , {|oGrid| JLoadGrid(oGrid,"NUW_AMINI",oModel)} )
//oModel:AddGrid( "NV2DETAIL", "NVEMASTER", oStructNV2, Nil                   , Nil                                            , Nil     , Nil                  , Nil                                           )
oModel:AddGrid( "NV0DETAIL", "NVEMASTER", oStructNV0, Nil                   , {|oX| JHistValid(oX,{"NV0_CPART"}) .And. Jur070LOk(oX, "NV0DETAIL" )}, Nil     , Nil                  , {|oGrid| JLoadGrid(oGrid,"NV0_AMINI",oModel)} )
oModel:AddGrid( "NUKDETAIL", "NVEMASTER", oStructNUK, Nil                   , {|oX| Jur070LOk(oX, "NUKDETAIL" )}                   , Nil     , Nil                  , Nil                                           )
oModel:AddGrid( "NVFDETAIL", "NVEMASTER", oStructNVF, Nil                   , {|oX| JHistValid(oX,{"NVF_CPART","NVF_CTIPO"}) .And. Jur070LOk(oX, "NVFDETAIL" )}, Nil     , Nil                  , {|oGrid| JLoadGrid(oGrid,"NVF_AMINI",oModel)} )
oModel:AddGrid( "NT7DETAIL", "NVEMASTER", oStructNT7, Nil                   , Nil                                            , Nil     , Nil                  , Nil                                           )
oModel:AddGrid( "NY1DETAIL", "NVEMASTER", oStructNY1, Nil                   , Nil                                            , Nil     , Nil                  , Nil                                           )
oModel:AddGrid( "NWLDETAIL", "NVEMASTER", oStructNWL, Nil                   , {|oX| JA070VldExi()}						  	           , Nil     , Nil                  , Nil                                           )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Caso"

oModel:SetActivate( {|oModel| J070Active(oModel)} )

//Histórico do Caso
oModel:GetModel( "NUUDETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NUUDETAIL" ):SetUniqueLine( { "NUU_AMINI","NUU_AMFIM" } )
oModel:SetRelation( "NUUDETAIL", { { "NUU_FILIAL", "xFilial( 'NUU' ) " } , ;
																 { "NUU_CCLIEN", "NVE_CCLIEN" },         ;
																 { "NUU_CLOJA" , "NVE_LCLIEN" },         ;
																 { "NUU_CCASO" , "NVE_NUMCAS" } } , NUU->( IndexKey( 2 ) ) )
//Relac. Contrato X Casos
oModel:GetModel( 'NUTDETAIL' ):SetUniqueLine( { 'NUT_CCONTR' } )
oModel:SetRelation( "NUTDETAIL", { { "NUT_FILIAL", "xFilial( 'NUT' ) " } , ;
																 { "NUT_CCLIEN", "NVE_CCLIEN" },         ;
																 { "NUT_CLOJA" , "NVE_LCLIEN" },         ;
																 { "NUT_CCASO" , "NVE_NUMCAS" } } , NUT->( IndexKey( 2 ) ) )
//Hist. Exc da tab honor - cat
oModel:GetModel( "NUWDETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NUWDETAIL" ):SetUniqueLine( { "NUW_CCAT", "NUW_AMINI" } )
oModel:SetRelation( "NUWDETAIL",  { { "NUW_FILIAL", "xFilial( 'NUW' ) " } , ;
																  { "NUW_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NUW_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NUW_CCASO" , "NVE_NUMCAS" } } , NUW->( IndexKey( 1 ) ) )//,         ;
//Hist. Exc da tab honor - part
oModel:GetModel( "NV0DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NV0DETAIL" ):SetUniqueLine( { "NV0_CPART", "NV0_AMINI" } )
oModel:SetRelation( "NV0DETAIL",  { { "NV0_FILIAL", "xFilial( 'NV0' ) " } , ;
																  { "NV0_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NV0_CLOJA" , "NVE_LCLIEN" },        ;
																  { "NV0_CCASO" , "NVE_NUMCAS" } } , NV0->( IndexKey( 1 ) ) )//,         ;
//																  { "NV0_COD" , "NV2_COD"      } } , NV0->( IndexKey( 3 ) ) )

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
																  { "NVF_NUMCAS", "NVE_NUMCAS" }} , NVF->( IndexKey( 1 ) ) )
//																  { "NVF_COD"   , "NUK_COD"    } } , NVF->( IndexKey( 2 ) ) )

//Êxito - Condição
oModel:GetModel( "NWLDETAIL" ):SetUniqueLine( { "NWL_COD" } )
oModel:SetRelation( "NWLDETAIL",  { { "NWL_FILIAL" , "xFilial( 'NWL' ) " } , ;
																  { "NWL_CCLIEN", "NVE_CCLIEN" },        ;
																  { "NWL_CLOJA" , "NVE_LCLIEN" },        ;
																  { "NWL_NUMCAS", "NVE_NUMCAS" } } , NWL->( IndexKey( 1 ) ) )

//Título do Caso por Idioma
oModel:GetModel( "NT7DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NT7DETAIL" ):SetUniqueLine( { "NT7_CIDIOM"} )
oModel:SetRelation( "NT7DETAIL",  { { "NT7_FILIAL" , "xFilial( 'NT7' ) " } , ;
																  { "NT7_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NT7_CLOJA" , "NVE_LCLIEN" },         ;
																  { "NT7_CCASO" , "NVE_NUMCAS" } } , NT7->( IndexKey( 2 ) ) )

//Histórico do remanejamento
oModel:GetModel( "NY1DETAIL" ):SetDelAllLine(.T.)
oModel:SetRelation( "NY1DETAIL",  { { "NY1_FILIAL" , "xFilial( 'NY1' ) " } , ;
																  { "NY1_CCASO" , "NVE_NUMCAS" } } , NY1->( IndexKey( 2 ) ) )

oModel:GetModel( "NUUDETAIL" ):SetDescription( STR0052 ) // Histórico do Caso
oModel:GetModel( "NUTDETAIL" ):SetDescription( STR0053 ) // Relac. Contrato X Casos
oModel:GetModel( "NUWDETAIL" ):SetDescription( STR0055 ) // Hist. Exc da tab honor - cat
oModel:GetModel( "NV0DETAIL" ):SetDescription( STR0057 ) // Hist. Exc da tab honor - part
oModel:GetModel( "NUKDETAIL" ):SetDescription( STR0058 ) // Participacao No Caso
oModel:GetModel( "NVFDETAIL" ):SetDescription( STR0059 ) // Hist. Participação no caso
oModel:GetModel( "NWLDETAIL" ):SetDescription( STR0074 ) // Êxito - Condição
oModel:GetModel( "NT7DETAIL" ):SetDescription( STR0051 ) // Título do Caso por Idioma
oModel:GetModel( "NY1DETAIL" ):SetDescription( STR0108 ) // Histórico do remanejamento

oModel:SetOptional( "NUUDETAIL", .T.)
oModel:SetOptional( "NUTDETAIL", .T.)
oModel:SetOptional( "NUWDETAIL", .T.)
oModel:SetOptional( "NV0DETAIL", .T.)
oModel:SetOptional( "NUKDETAIL", .T.)
oModel:SetOptional( "NVFDETAIL", .T.)
oModel:SetOptional( "NWLDETAIL", .T.)
oModel:SetOptional( "NT7DETAIL", .T.)
oModel:SetOptional( "NY1DETAIL", .T.)

JurSetRules( oModel, "NVEMASTER",, "NVE" )
JurSetRules( oModel, "NUUDETAIL",, "NUU" )
JurSetRules( oModel, "NUTDETAIL",, "NUT" )
JurSetRules( oModel, "NWLDETAIL",, "NWL" )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA070VL1(oModel)
Valida se existe histórico para a tabela de honorários

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0

Ajuste Histórico
/*/
//-------------------------------------------------------------------
function JURA070VL1()
Local lRet      := .T.
Local cQuery    := ""
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()
Local oModel    := NIL
Local cIntegra  := SuperGetMV("MV_JFTJURI",, "2" ) //Indica se ha Integracao entre SIGAJURI e SIGAPFS (1=Sim;2=Nao)


	oModel := FWModelActive()

If !Empty(oModel:GetValue("NUUDETAIL","NUU_CTABH"))
	cQuery := " 	SELECT COUNT(NTV.NTV_AMINI) COUNT "
	cQuery += "	  	FROM "+ RetSqlName( "NTV" )   +" NTV "
	cQuery += "		 WHERE NTV.NTV_FILIAL  = '" + xFilial( "NUU" ) + "' "
	cQuery += "		   AND ((NTV.NTV_AMINI <= '" + FwFldGet("NUU_AMINI") + "' AND NTV.NTV_AMFIM = '') OR
	cQuery += "		   			(NTV.NTV_AMINI <= '" + FwFldGet("NUU_AMINI") + "' AND NTV.NTV_AMFIM >= '" + FwFldGet("NUU_AMINI") + "') )
	cQuery += "		   AND NTV.NTV_CTAB    = '" + oModel:GetValue("NUUDETAIL","NUU_CTABH") + "' "
	cQuery += "		   AND NTV.D_E_L_E_T_  = ' ' "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	If ((cResQRY)->COUNT == 0 )
		lRet := .F.
	  JurMsgErro(STR0018) // "Não existe histórico da tabela de honorários neste período"
	EndIf

	(cResQRY)->(dbCloseArea())

	RestArea( aArea )
ElseIf cIntegra == "1"
		lRet := .F.
	  JurMsgErro(STR0123) // "A tabela de honorários deve ser preenchida também no histórico do caso."
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070POSVAL(oModel)
Rotinas executadas no pós-validação do model

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
function J070POSVAL(oModel)
Local lok				:= .T.
Local aArea			:= GetArea()
Local aAreaNVE		:= NVE->(GetArea())
Local oModelNUK		:= oModel:GetModel('NUKDETAIL')
Local oModelNUU		:= oModel:GetModel('NUUDETAIL')
Local oModelNUW		:= oModel:GetModel('NUWDETAIL')
Local oModelNV0		:= oModel:GetModel('NV0DETAIL')
Local oModelNVF		:= oModel:GetModel('NVFDETAIL')
//Local oModelNV2		:= oModel:GetModel('NV2DETAIL')
//Local nQtdNUK		:= 0
//Local nQtdNVF		:= 0
Local nI				:= 0
//Local nValNUK		:= 0
//Local nValNVF		:= 0
Local cMarca			:= AllTrim(DtoS(Date())+Substr(Time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2))
Local nLinha			:= 0
Local aCodPre			:= {}
Local cQuery			:= ""
Local cMsgErr			:= ""
Local cCodCli			:= ""
Local cCodLoj			:= ""
Local cCodCas			:= ""
Local nFor				:= 0
Local nLenCod			:= 0
Local cIntegra		:= SuperGetMV("MV_JFTJURI",, "2" ) //Indica se ha Integracao entre SIGAJURI e SIGAPFS (1=Sim;2=Nao)

If (oModel:GetOperation()) ==  3 .Or. (oModel:GetOperation()) ==  4 // se for Inclusão ou Alteração
	If Empty(oModel:GetValue("NVEMASTER","NVE_CPART2"))
		lok := .F.
		JurMsgErro( STR0147 ) // "O campo Solicitante deve ser preenchido."
	EndIf
	If (NVE->( FieldPos( "NVE_CPART5" )) > 0 ) .And. lIntRevis
		If Empty(oModel:GetValue("NVEMASTER","NVE_CPART5"))
			lok := .F.
			JurMsgErro( STR0150 ) // "O campo Sócio deve ser preenchido."
		EndIf
	EndIf
EndIf

If lok .And. (oModel:GetOperation()) ==  3 // se for Inclusão
	if !JA070VNCAS(oModel)  //Valida a numeração
		lok := .F.
	EndIf
EndIf

if lok .And. (oModel:GetOperation()) ==  5 // se for Exclusão
	if !J070VLTLot(oModel)  //Valida vinculo com lançamento tabalado em lote
		JurMsgErro( STR0130 + Capital(AllTrim( INFOSX2( "NWM", 'X2_NOME' )))+'.' ) //#"Violação de Integridade! Foi encontrada referência deste caso em "
		lok := .F.
	EndIf
EndIf


If lok .And. cIntegra == "1"
	If Empty(oModel:GetValue("NVEMASTER","NVE_CTABH"))
		lok := .F.
		JurMsgErro( STR0102 ) // "É necessário preencher o campo código da tabela de honorários!"
	EndIf
EndIf

If lok .And. cIntegra == "1"
	If Empty(oModel:GetValue("NVEMASTER","NVE_CPART1"))
		lok := .F.
		JurMsgErro( STR0122 ) // "O campo Revisor deve ser preenchido."
	EndIf
EndIf

If lok .And. JURIN(oModel:GetOperation(), {OP_INCLUIR, OP_ALTERAR} )

	If lok .And.; //CH8119 Valida duplicidade de período e lacunas de período no Histórico do caso
		!JURPerHist(oModelNUU, .T.)
		lok := .F.
	EndIf

	If lok .And.; //CH8119 Valida duplicidade de período no Histórico Exc tab hon - categoria
		!JURPerHist(oModelNUW, .F., {"NUW_CCAT"})
		lok := .F.
	EndIf

	If lok .And.; //CH8119 Valida duplicidade de período no Histórico Exc tab hon - participante
		!JURPerHist(oModelNV0, .F., {"NV0_SIGLA"})
		lok := .F.
	EndIf

	If lok .And.; //CH8119 Valida duplicidade de período no Histórico part Caso
		!JURPerHist(oModelNVF, .F., {"NVF_SIGLA"})
		lok := .F.
	EndIf

	If lok .and. (oModel:GetOperation()) !=  5
		nLinha := oModelNUK:nLine
		If oModelNUK:IsUpdated()
		  For nI := 1 to oModelNUK:GetQtdLine()
				oModelNUK:GoLine(nI)
				If !oModelNUK:IsDeleted()
					oModelNUK:SetValue( "NUK_MARCA", cMarca )
				EndIf
			Next
		EndIf
		oModelNUK:GoLine(nLinha)
	EndIf

EndIf

If lok                     .And. ;
	!(JA070ENCER(oModel)     .And. ;
	JA070REABR(oModel)       .And. ;
	JA070ENCOB(oModel)       .And. ;
	JA070CLIEN(oModel)       .And. ;
	JA070CONTR()             .And. ;
	JA070VNV2(oModel, "NV0") .And. ;
	JA070VPART(oModel)       .And. ;
	JA070EXITC(oModel))
	lok := .F.
EndIf

/*
//Retirada de funcionalidade de acordo com o chamado 4194
If lok .And. (oModel:GetOperation() == OP_ALTERAR  .Or. oModel:GetOperation() == OP_EXCLUIR) // Alteração ou Exclusão
lok := JA070VERPRE(oModel)  //Valida se o Caso tem pré-fatura e valida
EndIf
*/

/*
If lok
IF FwFldGet('NVE_EXITO') == '2'
If oModel:IsFieldUpdated('NVEMASTER','NVE_EXITO')
lok := JA070DEXIT(oModel)
Else
lok := JA070EXITO(oModel)
EndIf
//	Else
//		lOk := JA070
EndIF
EndIf
*/  //-  removido chamado 4349

If lok .And. oModel:IsFieldUpdated("NVEMASTER","NVE_TITULO")
	J70ATUNT7(oModel:GetModel("NT7DETAIL"))
EndIF

//--Valida se existe contrato para esse caso, pois as tabelas NVE e NUT estao no mesmo Model, o SX9 nao efetua a validacao.
NUT->(dbsetorder(2))		//-- NUT_FILIAL+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO
If lok .And. oModel:GetOperation() == OP_EXCLUIR .And. NUT->(DBSeek(xFilial("NUT")+FwFldGet('NVE_CCLIEN')+FwFldGet('NVE_LCLIEN')+FwFldGet('NVE_NUMCAS')))
	JurMsgErro(STR0064)
	lok := .F.
EndIf

If lok .and. !IsInCallStack('JURA063') // não carrega se for remanejamento de caso
	J70AtuCateg( oModel, Nil )
EndIf
/*
If lok .And. (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4)
	nQtdNUK := oModelNUK:GetQtdLine()
	For nI := 1 To nQtdNUK
		oModelNUK:GoLine( nI )
		If !oModelNUK:IsDeleted( nI )
			nValNUK := nValNUK + FwFldGet("NUK_PERC")
		EndIf
	Next nI

	If nValNUK > 100.00
		lok := .F.
		JurMsgErro(STR0100 + AllTrim(Str(nValNUK)))	// "A soma de participação deve ser menor que 100%. " +CRLF+ "Valor atual: "
  EndIf

	If lok
	  nQtdNVF := oModelNVF:GetQtdLine()
		For nI := 1 To nQtdNVF
			oModelNVF:GoLine( nI )
			If !oModelNVF:IsDeleted( nI )
				nValNVF := nValNVF + FwFldGet("NVF_PERC")
			EndIf
		Next nI

		If nValNVF > 100.00
			lok := .F.
			JurMsgErro(STR0100 + AllTrim(Str(nValNVF)))	// "A soma de participação deve ser menor que 100%. " +CRLF+ "Valor atual: "
		EndIf
	EndIf
EndIf
*/

If lok .And. oModel:GetOperation() == OP_ALTERAR

	cCodCli := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
	cCodLoj := oModel:GetValue("NVEMASTER","NVE_LCLIEN")
	cCodCas := oModel:GetValue("NVEMASTER","NVE_NUMCAS")

	If J70AltCas(oModel)

		cQuery := " select distinct" + CRLF
		cQuery += "     NX0.NX0_COD" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName("NX1") + " NX1 (nolock)" + CRLF
		cQuery += "     inner join " + RetSqlName("NX0") + " NX0 (nolock)" + CRLF
		cQuery += "         on( NX0.NX0_FILIAL     = '" + xFilial("NX0") + "'" + CRLF
		cQuery += "             and NX0.NX0_COD    = NX1.NX1_CPREFT" + CRLF
		cQuery += "             and NX0.NX0_SITUAC in ('1','2','3','4','5')" + CRLF
		cQuery += "             and NX0.D_E_L_E_T_ = ' ')" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NX1.NX1_FILIAL     = '" + xFilial("NX1") + "'" + CRLF
		cQuery += "     and NX1.NX1_CCLIEN = '" + cCodCli + "'" + CRLF
		cQuery += "     and NX1.NX1_CLOJA  = '" + cCodLoj + "'" + CRLF
		cQuery += "     and NX1.NX1_CCASO  = '" + cCodCas + "'" + CRLF
		cQuery += "     and NX1.D_E_L_E_T_ = ' '" + CRLF
		cQuery += " order by" + CRLF
		cQuery += "     NX0.NX0_COD" + CRLF

		aCodPre := JurSQL(cQuery,"*")
		nLenCod := Len(aCodPre)

		If nLenCod > 0
			cMsgErr := STR0103 //"Atenção: as alterações feitas não refletirão na(s) pré-fatura(s) em aberto: "
			For nFor := 1 To nLenCod
				cMsgErr += aCodPre[nFor][1] + IIf(nFor < nLenCod , ", ", ".")
			Next nFor
			If !(__InMsgRun)
				MsgAlert(cMsgErr, STR0102) //"Atenção"
			EndIf
		EndIf

	EndIf
EndIf

If lOk
	lOk := J070VldAnd(oModel)
EndIf

If lOk .And. oModel:GetOperation() != OP_EXCLUIR
	If oModel:GetValue("NVEMASTER","NVE_REVISA") == "1"
		oModel:LoadValue("NVEMASTER","NVE_CPARTR", JurUsuario(__CUSERID))
		oModel:LoadValue("NVEMASTER","NVE_DTREVI", dDataBase)
	Else
		oModel:ClearField("NVEMASTER","NVE_CPARTR")
		oModel:ClearField("NVEMASTER","NVE_DTREVI")
	EndIf
EndIf


// Alteracao conforme chamado THHPK4
// Validação na alteração do registro do Participante, torna-se obrigatório o preenchimento da categoria ajustada no histórico.
/*
If lOk.And.(oModelNV2:GetOperation()== 4).And.(oModelNV2:isUpdated())
	If (oModelNV2:GetValue("NV2_CCAT") == "")
		lOk = .F.
		JurMsgErro(STR0120)    //"Favor preencher o campo de categoria ajustada.. "
	EndIF
EndIf
*/
RestArea(aAreaNVE)
RestArea(aArea)

Return lok


//-------------------------------------------------------------------
/*/ { Protheus.doc } J070COMMIT(oModel)

Rotinas executadas no commit do model

@author Felipe Bonvicini Conti
@since 07/12/09
@version 1.0

Ajuste Histórico
*/
//-------------------------------------------------------------------
function J070COMMIT(oModel,lShowErr)
Local lRet	:= .T.
Local aArea := GetArea()
/*comentado para não afetar a pré-fatura - implementação posterior
/*
//Local cClient 	:= oModel:GetValue("NVEMASTER","NVE_CCLIEN")
//Local cLoja   	:= oModel:GetValue("NVEMASTER","NVE_LCLIEN")
//Local cCaso   	:= oModel:GetValue("NVEMASTER","NVE_NUMCAS")
//Local cTperCD := oModel:GetValue("NVEMASTER","NVE_TPERCD")
//Local nDesPad 	:= oModel:GetValue("NVEMASTER","NVE_DESPAD")
*/
	IF !oModel:GetOperation() == OP_EXCLUIR  .and. !IsInCallStack('JURA063') // não carrega se for remanejamento de caso
//	  lRet := J70HISTNVE(oModel) .And. J70HSTNV1(oModel) .And. J70HSTNV2(oModel) .And. J70HSTNUK(oModel)
	  lRet := J70HISTNVE(oModel) .And. J70HSTNUK(oModel)
	EndIF

	If lRet
	/* comentado para não afetar a pré-fatura
		IF oModel:GetOperation() == 4
			IF oModel:IsFieldUpdated("NVEMASTER","NVE_DESPAD")  //.Or. oModel:IsFieldUpdated("NVEMASTER","NVE_TPERCD")
				J070DescPF(cClient,cLoja,cCaso,cTperCD,nDesPad)
		    EndIf
		EndIf
	 */
		J070AtvCnt()

		lRet := FWFormCommit( oModel )
		
		//Fila de sincronização
		If lRet .And. lJ170GRAVA
			J170GRAVA(oModel,xFilial('NVE') + FWFldGet('NVE_CCLIEN') + FWFldGet('NVE_LCLIEN') + FWFldGet('NVE_NUMCAS'))                                                                                                         
		Endif

    Else
    	If lShowErr
    		JurShowErro( oModel:GetModel():GetErrormessage() )
    	EndIf
	EndIf

	//30/07/2012 - Tania - Ajuste na Alteração do Sócio e Executor
	If ExistBlock("JA070SOEX")
		ExecBlock("JA070SOEX", .F., .F., {oModel})
 	EndIf
 	//30/07/2012 - Tania - Fim da alteração Sócio e Executor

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
Local lRet 		  := .T.
Local oModelNV1 := oModel:GetModel( "NV1DETAIL" )
Local oModelNUW := oModel:GetModel( "NUWDETAIL" )
Local nQtdNV1   := oModelNV1:Length()
Local nQtdNUW   := oModelNUW:Length(.T.)
Local nQtd		    := nQtdNV1
Local nSucesso  := 0
Local nLineOld  := oModelNV1:nLine
Local lUsaHist	  := SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos
Local nI		      := 0
Local nY         := 0
Local nLnOld 	  := oModelNUW:nLine
Local lForceAdd := .F.

	If nQtdNUW == 0 .Or. JMdlNewLine(oModelNUW) .Or. J70GridIsUpd(oModelNV1, {"NV1_CCAT","NV1_REGRA","NV1_VALOR2"})
		lForceAdd := .T.
	EndIf

	For nI := 1 to nQtdNV1
		oModelNV1:GoLine(nI)
		If !oModelNV1:IsDeleted()
			If JMdlNewLine(oModelNV1)
				nSucesso += 1
			ElseIf 	JURHIST(oModel, "NV1DETAIL", "NUWDETAIL", ;
										 {"NV1_CCAT","NV1_REGRA","NV1_VALOR2","NV1_COD"}, ;
										 {"NUW_CCAT","NUW_REGRA","NUW_VALOR2","NUW_COD"}, ;
										 /*cPAnoMes*/, ;
										 "NV1_CCAT", ;
										 "NUW_CCAT", ;
										 lForceAdd)
					nSucesso += 1
			EndIf
		ElseIf oModelNV1:IsDeleted() .and. !lUsaHist  //Ch 7719 - apagar o hist. de cat. conforme parametro
		  For nY :=  1 to nQtdNUW
				If oModelNUW:GetValue( "NUW_CCAT", nY )  == oModelNV1:GetValue("NV1_CCAT")
		   		oModelNUW:GoLine(nY)
		   	 	oModelNUW:DeleteLine()
		   	EndIf
			Next nY
			nQtd -= 1
		Else
			nQtd -= 1
		EndIF
	Next nI

	lRet := nSucesso == nQtd
	oModelNV1:GoLine(nLineOld)
	oModelNUW:GoLine(nLnOld)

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
Local lRet			:= .T.
Local oModelNV2 := oModel:GetModel("NV2DETAIL")
Local oModelNV0 := oModel:GetModel("NV0DETAIL")
Local nSucesso  := 0
Local nQtdNV2   := oModelNV2:Length()
Local nQtdNV0   := oModelNV0:Length(.T.)
Local nQtd			  := nQtdNV2
Local nLineOld  := oModelNV2:nLine
Local lUsaHist  	:= SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos
Local nI				  := 0
Local nY         := 0
Local nLnOld		  := oModelNV0:nLine
Local lForceAdd := .F.

	For nI := 1 to nQtdNV2

		If nQtdNV0 == 0 .Or. JMdlNewLine(oModelNV0) .Or. J70GridIsUpd(oModelNV2, {"NV2_CPART","NV2_CCAT","NV2_REGRA","NV2_EXCCAT","NV2_VALOR2"})
			lForceAdd := .T.
		EndIf

		oModelNV2:GoLine(nI)
		If !oModelNV2:IsDeleted()

			If JMdlNewLine(oModelNV2)
				nSucesso += 1
			ElseIf JURHIST(oModel, "NV2DETAIL", "NV0DETAIL", ;
										 {"NV2_CPART","NV2_SIGLA","NV2_CCAT","NV2_REGRA","NV2_EXCCAT","NV2_VALOR2","NV2_COD"}, ;
										 {"NV0_CPART","NV0_SIGLA","NV0_CCAT","NV0_REGRA","NV0_EXCCAT","NV0_VALOR2","NV0_COD"}, ;
										 /*cPAnoMes*/, ;
										 "NV2_SIGLA", ;
										 "NV0_SIGLA", ;
										 lForceAdd)
				nSucesso += 1
			EndIf

		ElseIf oModelNV2:IsDeleted() .and. !lUsaHist //Ch 7719 - apagar o hist. do part. conforme parametro
	    For nY :=  1 to nQtdNV0
				If oModelNV0:GetValue( "NV0_CPART", nY )  == oModelNV2:GetValue("NV2_CPART")
		    	oModelNV0:GoLine(nY)
		    	oModelNV0:DeleteLine()
		    EndIf
			Next nY
			nQtd -= 1
		Else
			nQtd -= 1
		EndIF

	Next nI

	lRet := nSucesso == nQtd

	oModelNV2:GoLine(nLineOld)
	oModelNV0:GoLine(nLnOld)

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
Local lRet 		:= .T.
Local oModelNUK := oModel:GetModel("NUKDETAIL")
Local oModelNVF := oModel:GetModel("NVFDETAIL")
Local nSucesso  := 0
Local nQtdNUK   := oModelNUK:Length()
Local nQtdNVF   := oModelNVF:Length()
Local nQtd		:= nQtdNUK
Local nLineOld  := oModelNUK:nLine
Local nI		:= 0
Local nY        := 0
Local lUsaHist	:= SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos
Local nLnOld 	:= oModelNVF:nLine


	For nI := 1 to nQtdNUK
		oModelNUK:GoLine(nI)
		If !oModelNUK:IsDeleted()
			If JMdlNewLine(oModelNUK)
				nSucesso += 1
			ElseIf JURHIST(oModel, "NUKDETAIL", "NVFDETAIL", ;
					{"NUK_CPART","NUK_CTIPO","NUK_PERC","NUK_DTINI","NUK_DTFIN", "NUK_COD", "NUK_SIGLA", "NUK_MARCA"}, ;
					{"NVF_CPART","NVF_CTIPO","NVF_PERC","NVF_DTINI","NVF_DTFIN", "NVF_COD", "NVF_SIGLA", "NVF_MARCA"}, ;
					, ;
					"NUK_SIGLA", ;
					"NVF_SIGLA")
				nSucesso += 1
			EndIf
		ElseIf oModelNUK:IsDeleted() .and. !lUsaHist //Ch 7719 - apagar o hist. do part. conforme parametro
		    For nY :=  1 to nQtdNVF
				If oModelNVF:GetValue( "NVF_CPART", nY )  == oModelNUK:GetValue("NUK_CPART")
		    		oModelNVF:GoLine(nY)
		    	 	oModelNVF:DeleteLine()
		    	EndIf
			Next nY
			nQtd -= 1
		Else
			nQtd -= 1
		EndIF

	Next

	lRet := nSucesso == nQtd
	oModelNUK:GoLine(nLineOld)
	oModelNVF:GoLine(nLnOld)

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
Local aValor := {}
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
					nValor := JurGetDados("NS9",3,xFilial("NS9")+cTabh+cCateg,"NS9_VALORH") // Honorários - Categoria
				EndIf

			Case cAlias == "NUW"
				nValor := J70VlONUW(oModel)

			Case cAlias == "NV2"
				cPart  := oModel:GetValue(cAlias+"DETAIL", cAlias+"_CPART")
				cCateg := JurGetDados("NUR",1,xFilial("NUR")+cPart,"NUR_CCAT")

				If oModel:GetValue(cAlias+"DETAIL", cAlias+"_EXCCAT") == '1' // Acumulativo
					aValor := JFindMdl(oModel:GetModel("NV1DETAIL"),"NV1_CCAT",cCateg,{"NV1_VALOR3"})
					If len(aValor) > 0
						nValor := aValor[1]
					EndIf
				EndIf

				IF Empty(nValor)
					nValor := JurGetDados("NSD",1,xFilial("NSD")+cTabh+cPart,"NSD_VALORH") // Honorários - Profissional
					If Empty(nValor)
						If !Empty(cCateg)
							nValor := JurGetDados("NS9",3,xFilial("NS9")+cTabh+cCateg,"NS9_VALORH") // Honorários - Categoria
						EndIf
					EndIF

		        EndIF

				Case cAlias == "NV0"
		   		nValor := J70VlONV0(oModel)

			EndCase

		EndIf

	EndIf

	If cTPHora == "2" .And. (cAlias == "NV1" .Or. cAlias == "NV2") .And. !Empty(nValor) .And. nValor > oModel:GetValue("NVEMASTER","NVE_VLHORA")
	  	nValor := oModel:GetValue("NVEMASTER","NVE_VLHORA")
	EndIf

	//If (!Empty(cCateg) .Or. !Empty(cPart)) .And. nValor == 0
	//	JurMsgErro(STR0028)
	//EndIf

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
Local cTPHora    := ""
Local nValorFixo := 0
Local cTabh      := ""
Local cCateg     := ""
Local cSQL, aSqlRet

  IF !Empty(JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NUW_AMINI')+"').Or."+;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. (FwFldGet('NUU_AMFIM') = '"+FwFldGet('NUU_AMFIM')+"' .Or. FwFldGet('NUU_AMFIM') = '"+CriaVar("NUU_AMFIM", .F.)+"') )", ;
									     {"NUU_AMINI"}))
		aValores := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
												  "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NUW_AMINI')+"').Or."+;
												  "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NUW_AMINI')+"' .And. (FwFldGet('NUU_AMFIM') = '"+FwFldGet('NUU_AMFIM')+"' .Or. FwFldGet('NUU_AMFIM') = '"+CriaVar("NUU_AMFIM", .F.)+"') )", ;
												  {"NUU_TPHORA", "NUU_VLHORA", "NUU_CTABH"})
		If !Empty(aValores)
			cTPHora    := aValores[1]
			nValorFixo := aValores[2]
			cTabh      := aValores[3]
		EndIf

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

			cSQL := " SELECT NTU_VALORH "
			cSQL += "   FROM "+RetSqlname('NTV')+" NTV, "+RetSqlname('NTU')+" NTU "
			cSQL += "  WHERE NTV_FILIAL = '" +xFilial("NTV")+"' "
			cSQL += "    AND NTU_FILIAL = '" +xFilial("NTU")+"' "
			cSQL += "    AND NTV.D_E_L_E_T_ = ' ' "
			cSQL += "    AND NTU.D_E_L_E_T_ = ' ' "
			cSQL += "    AND ((NTV_AMINI <= '"+FwFldGet('NUW_AMINI')+"' AND NTV_AMFIM >= '"+FwFldGet('NUW_AMINI')+"' ) OR "
			cSQL += "         (NTV_AMINI <= '"+FwFldGet('NUW_AMINI')+"' AND (NTV_AMFIM  = '"+FwFldGet('NUW_AMFIM')+"' OR NTV_AMFIM = '"+CriaVar("NTV_AMFIM",.F.)+"' ) ) ) "
			cSQL += "    AND NTV_COD   = NTU_CHIST "
			cSQL += "    AND NTV_CTAB  = '"+cTabh+"' "
			cSQL += "    AND NTV_CTAB  = NTU_CTAB "
			cSQL += "    AND NTU_CCAT  = '"+cCateg+"' "
			aSqlRet := JurSQL(cSQL, {"NTU_VALORH"})

			If !Empty(aSqlRet)
			  nValor := aSqlRet[1][1]
			Else
				JurMsgErro(STR0030+CRLF+STR0032+FwFldGet('NUW_AMINI')) //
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
Local cTPHora    := ""
Local nValorFixo := 0
Local cTabh      := ""
Local cPart, cCateg
Local cSQL, aSqlRet
Local aRet
Local cCategoria := ""
Local aValores   := {}

  IF !Empty(JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				   "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. (FwFldGet('NUU_AMFIM') = '"+FwFldGet('NV0_AMFIM')+"' .Or. FwFldGet('NUU_AMFIM') = '"+CriaVar("NUU_AMFIM", .F.)+"') )", ;
									     {"NUU_AMINI"}))
		aValores := JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
													"(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. FwFldGet('NUU_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
					   				      "(FwFldGet('NUU_AMINI') <= '"+FwFldGet('NV0_AMINI')+"' .And. (FwFldGet('NUU_AMFIM') = '"+FwFldGet('NV0_AMFIM')+"' .Or. FwFldGet('NUU_AMFIM') = '"+CriaVar("NUU_AMFIM", .F.)+"') )", ;
												  {"NUU_TPHORA", "NUU_VLHORA", "NUU_CTABH"})
		If !Empty(aValores)
			cTPHora    := aValores[1]
			nValorFixo := aValores[2]
			cTabh      := aValores[3]
		EndIf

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
  	cSQL += "         (NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And (NUS_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' OR NUS_AMFIM  = '"+CriaVar("NUS_AMFIM",.F.)+"' ) ) ) "

		cSQL += "    AND NUS_CPART = '"+cPart+"' "
		aSqlRet := JurSQL(cSQL, {"NUS_CCAT"}) //Pegar a categoria pelo histórico do participante

	  cCateg := IIf(!Empty(aSqlRet), aSqlRet[1][1], "")

	  If oModel:GetValue("NV0DETAIL", "NV0_EXCCAT") == '1' //Acumulativo

	  	If FwFldGet('NV0_REGRA') == '4'
				cCategoria := FwFldGet('NV0_CCAT')
		  Else
		  	cCategoria := JurGetDados("NUR",1,XFILIAL("NUR")+FwFldGet("NV0_CPART"),"NUR_CCAT")
		  EndIf

	  	aRet := JFindMdlM(oModel:GetModel("NUWDETAIL"),;
										"(FwFldGet('NUW_CCAT') == '"+cCategoria+"' ) .And. "+;
								    "((FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
		   				      "(FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.(FwFldGet('NUW_AMFIM') = '"+FwFldGet('NV0_AMFIM')+"' .Or. FwFldGet('NUW_AMFIM') = '"+CriaVar("NUW_AMFIM", .F.)+"') ) )", ;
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
			cSQL += "         (NTV_AMINI <= '"+FwFldGet('NV0_AMINI')+"' AND (NTV_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' OR NTV_AMFIM  = '"+CriaVar("NTV_AMFIM",.F.)+"' ) ) ) "

			cSQL += "    AND NTV_COD   = NTT_CHIST "
			cSQL += "    AND NTV_CTAB  = '"+cTabh+"' "
			cSQL += "    AND NTT_CTAB  = '"+cTabh+"' "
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
			cSQL += "         (NTV_AMINI <= '"+FwFldGet('NV0_AMINI')+"' AND (NTV_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' OR NTV_AMFIM = '"+CriaVar("NTV_AMFIM",.F.)+"' ) ) ) "

			cSQL += "    AND NTV_COD   = NTU_CHIST "
			cSQL += "    AND NTV_CTAB  = '"+cTabh+"' "
			cSQL += "    AND NTU_CTAB  = '"+cTabh+"' "
			cSQL += "    AND NTV_CTAB  = NTU_CTAB "
			cSQL += "    AND NTU_CCAT  = '"+cCateg+"' "
			aSqlRet := JurSQL(cSQL, {"VALOR"}) //Pegar o valor Hora pelo histórico da tab honor do part. na categoria

			//			cSQL += "    AND NTU_CTAB  = '"+cTabh+"' "
			//			cSQL += "    AND NTV_CTAB  = NTU_CTAB "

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
Rotina para sugerir a próxima numeração no cadastro do caso

@author David Gonçalves Fernandes
@since 11/09/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA070NUMER(cCliente, cLoja)
Local cRet		 := Criavar( 'NVE_NUMCAS', .F. )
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
			//não foi adicionado o distinct aqui porque nunca o cliente terá dois registros com o mesmo número de caso.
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
			//colocado o distinct para que a rotina consiga trazer casos com lacuna mesmo quando o número de caso já foi usado em outro cliente.
			cQuery := " SELECT DISTINCT NVE_NUMCAS "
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
	If (NVE->( FieldPos( "NVE_CPART5" )) > 0 )	
		oModel:SetValue("NVEMASTER","NVE_CPART5", (cResQRY)->NUH_CPART)
	EndIf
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
	cQuery += "    AND NVE_SITUAC = '1' "
	cQuery += "    AND NVE_NUMCAS = '" + cCaso +"' "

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
	
			if lRet 
						
				//Verifica se o conteudo do campo já está preenchido para não atualizar
				If Empty(oModelNVE:GetValue("NVE_DTENCE"))
				
					if !oModelNVE:SetValue( "NVE_DTENCE",date() )
				  		jurmsgerro(STR0045)
						lRet := .F.		  	
					EndIf
					
				Endif 	
				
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
	
			if lRet 
				// Verifica se o conteúdo do campo já está preenchido 
				If Empty(oModelNVE:GetValue("NVE_DTREAB"))

					if !oModelNVE:SetValue( "NVE_DTREAB", date() )
				  		jurmsgerro(STR0048)
						lRet := .F.		  	
					EndIf
					
				Endif 					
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
Local cResQRY   := ''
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
		
		cResQRY   := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

		If (cResQRY)->COUNTTS > 0
			lAviso := .F.
			cAviso := STR0040+CRLF
		EndIf

		(cResQRY)->(dbCloseArea())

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

		(cResQRY)->(dbCloseArea())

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

		(cResQRY)->(dbCloseArea())
	
	EndIf

	RestArea( aArea )

	IF !lAviso
		Alert(cAviso)
	EndIF

Return .T.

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
Local lRet   			:= .T.
Local oModelSAVE
Local oModelNow		:= FWModelActive()
Local oModel

	If SuperGetMV( 'MV_JCASO1',, '1' ) == '1' // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)

		If (oModelNow:cId != 'JURA070')							// Se o Model que vier carregado for diferente do JURA070
			oModelSAVE := FWModelActive()					// Salva o contexto do modelo

			oModel		:= FWLoadModel( 'JURA070' )
			oModel:Activate()	// Ativa o model.

			lRet := !Empty(oModel:GetValue("NVEMASTER","NVE_CCLIEN")) .And. !Empty(oModel:GetValue("NVEMASTER","NVE_LCLIEN"))

			 FWModelActive(oModelSAVE,.T.)						// Restaura o contexto do modelo
		EndIF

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

		  NVE->(dbsetorder(1))
			IF NVE->(DBSeek(xFilial("NVE")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA')+FwFldGet('NUT_CCASO')))
				cTitulo := NVE->NVE_TITULO
			EndIF

		Else // 2 - Independente

      lRet := ExistCpo('NVE',FwFldGet('NUT_CCASO'),3)

			lRet := lRet .And. JAEXECPLAN("NUTDETAIL", "", "NUT_CCLIEN", "NUT_CLOJA", "NUT_CCASO", "NUT_CCASO")

      If lRet
				oModel:LoadValue("NUTDETAIL","NUT_DCLIEN", JurGetDados("SA1",1,XFILIAL("SA1")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA'),"A1_NOME"))
				cTitulo := JurGetDados("NVE",1,XFILIAL("NVE")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA')+FwFldGet('NUT_CCASO'),"NVE_TITULO")
			EndIf

/*
		  NVE->(dbsetorder(3))
			IF NVE->(DBSeek(xFilial("NVE")+FwFldGet('NUT_CCASO')+"1"))
				oModel:LoadValue("NUTDETAIL","NUT_CCLIEN", NVE->NVE_CCLIEN)
				oModel:LoadValue("NUTDETAIL","NUT_CLOJA",  NVE->NVE_LCLIEN)
				oModel:LoadValue("NUTDETAIL","NUT_DCLIEN", JurGetDados("SA1",1,XFILIAL("SA1")+NVE->NVE_CCLIEN+NVE->NVE_LCLIEN,"A1_NOME"))
				cTitulo := NVE->NVE_TITULO
			EndIF
*/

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
/*/ { Protheus.doc } JA070CONTR
Rotina para validar o relacionamento com contrato

@author Felipe Bonvicini Conti
@since 05/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070CONTR()
Local nI        := 0
Local lRet      := .T.
Local oModel    := FwModelActive()
Local oModelNUT := oModel:GetModel("NUTDETAIL")
Local aHora     := {}
Local aDesp     := {}
Local aTab      := {}
Local cErro     := ''
Local aArea     := GetArea()
Local cContr    := ''

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR
	
	NT0->(DBSetOrder(1))
	For nI := 1 to oModelNUT:GetQtdLine()
		oModelNUT:GoLine(nI)
		
		If !oModelNUT:IsDeleted()
			
			If NT0->(DBSeek(xFilial("NT0") + oModelNUT:GetValue("NUT_CCONTR")))
				If !Empty(NT0->NT0_CTPHON) .And. (NT0->NT0_ATIVO == "1" .Or. _aCnt070[nI][3])
					NRA->(DBSetOrder(1))
					If NRA->(DBSeek(xFilial("NRA") + NT0->NT0_CTPHON)) .And. NRA->NRA_COBRAH == '1'
						aAdd(aHora, oModelNUT:GetValue("NUT_CCONTR"))
					EndIF
				EndIF
				
				If NT0->NT0_DESPES == "1" .And. (NT0->NT0_ATIVO == "1" .Or. _aCnt070[nI][3])
					aAdd(aDesp, oModelNUT:GetValue("NUT_CCONTR"))
				EndIF
				
				IF NT0->NT0_SERTAB == "1" .And. (NT0->NT0_ATIVO == "1" .Or. _aCnt070[nI][3])
					aAdd(aTab, oModelNUT:GetValue("NUT_CCONTR"))
				EndIF
				
			EndIf
			
			J070CPYCnt( oModel )
			
		Else
			cContr := _aCnt070[nI][2]
			
			If !_aCnt070[nI][3] .and. J070UltCs(oModelNUT:GetValue("NUT_CCLIEN",nI), oModelNUT:GetValue("NUT_CLOJA",nI),;
					oModelNUT:GetValue("NUT_CCASO",nI), cContr, .T.)
				lRet  := .F.
				cErro := (STR0098 + cContr + STR0099) //"O contrato "+cContr+ ##" " não pode ser removido pois estará sem nenhum vínculo com os casos! ""
			Else
				J070CPYCnt( oModel )
			EndIf
			
		EndIF
		
	Next nI
	
	If Len(aHora) > 1
		cErro := STR0024 + AtoC(aHora) + STR0027 + CRLF //"É possível relacionar apenas um contrato que cobre por hora. ("###")"
		lRet := .F.
	EndIf
	
	If Len(aDesp) > 1
		cErro += STR0025 + AtoC(aDesp) + STR0027 + CRLF //"É possível relacionar apenas um contrato que cobre despesa. ("###")"
		lRet := .F.
	EndIf
	
	If Len(aTab) > 1
		cErro += STR0026 + AtoC(aTab) + STR0027 //"É possível relacionar apenas um contrato que cobre tabelado. ("###")"
		lRet := .F.
	EndIf
	
EndIF

If !lRet
	JurMsgErro(cErro)
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70NPARCEL
Rotina para o preencher o campo de parcela

@author Felipe Bonvicini Conti
@since 21/12/09
@version 1.0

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

/*/	//Fatura de Êxito - removido chamado 4349

//-------------------------------------------------------------------
/*/ { Protheus.doc } J70VLRAJUST
Rotina para ajuste de valor de categoria e participante

@author Felipe Bonvicini Conti
@since 23/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
function J70VLRAJUST(cAlias, oModel)
Local nValor       := 0
Local cCateg       := ""
Local cTabela      := ""
Local lAcumulativo := .F.
Local nValor1, nValor2, cRegra
//Local oSaveModel := FWModelActive(,.T.)

Default oModel := FWModelActive()

nValor1 := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_VALOR1")
nValor2 := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_VALOR2")
cRegra  := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_REGRA")
cCateg  := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_CCAT")
cTabela := oModel:GetValue("NVEMASTER","NVE_CTABH")

If cAlias == "NV2" .or. cAlias == "NV0"
	lAcumulativo := FwFldGet(cAlias+"_EXCCAT") == "1"
Endif

	Do Case
	Case cRegra == "1" // Percentual
		nValor := nValor1 + (nValor1 * (nValor2/100))
	Case cRegra == "2" // Soma
		nValor := nValor1 + nValor2
	Case cRegra == "3" // Fixo
		nValor := nValor2
	Case cRegra == "4" // Categoria
		nValor := J70TABVAL(cTabela, cCateg, lAcumulativo, oModel)
//		nValor2:= nValor
	EndCase

//FWModelActive(oSaveModel,.T.)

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
Local nI
Local oGrid

	If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR

		oGrid := oModel:GetModel(cAlias+"DETAIL")
	  For nI := 1 to oGrid:Length()
			If !oGrid:IsDeleted(nI) .And. oGrid:GetValue(cAlias+"_REGRA", nI) == '4'
			  If !Empty(oGrid:GetValue(cAlias+"_CPART", nI)) .And. Empty(oGrid:GetValue(cAlias+"_CCAT", nI))
					lRet := .F.
					JurMsgErro(STR0029) // " Exceção na Tab honorários(Participante): O valor da categoria deve estar preenchido
				EndIf									//   quando a regra estiver definida como 'Categoria' "
			EndIf
		Next
	EndIF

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
Local /*oModelNV1, oModelNV2, */oModelNUW, oModelNV0
Local nI, /*nLinNV1Old, nLinNV2Old, */ nLinNUWOld,  nLinNV0Old
//Local oSaveModel := FWModelActive(,.T.)

Default oModel := FWModelActive()
Default cAlias := ""

//oModelNV1 := oModel:GetModel("NV1DETAIL")
oModelNUW := oModel:GetModel("NUWDETAIL")
//oModelNV2 := oModel:GetModel("NV2DETAIL")
oModelNV0 := oModel:GetModel("NV0DETAIL")

/*
//Salva as linhas posicionadas para restaurá-las quando atualizar a tela
nLinNV1Old := oModelNV1:nLine
nLinNUWOld := oModelNUW:nLine
nLinNV2Old := oModelNV2:nLine
nLinNV0Old := oModelNV0:nLine
*/

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR // Inclusão ou Alteração
	/*
	If Empty(cAlias) .Or. cAlias == "NV1"
		nLinNV1Old := oModelNV1:nLine
		For nI := 1 to Len(oModelNV1:aCols)
			oModelNV1:GoLine(nI)
			If !oModelNV1:IsDeleted()
				J70SetCateg("NV1", oModel)
			EndIf
		Next
		oModelNV1:GoLine(nLinNV1Old)
	EndIF
	*/
	If Empty(cAlias) .Or. cAlias == "NUW"
		nLinNUWOld := oModelNUW:nLine
		For nI := 1 to Len(oModelNUW:aCols)
			oModelNUW:GoLine(nI)
			If !oModelNUW:IsDeleted()
				J70SetCateg("NUW", oModel)
			EndIf
		Next
		oModelNUW:GoLine(nLinNUWOld)
	EndIF
	/*
	If Empty(cAlias) .Or. cAlias == "NV2"
		nLinNV2Old := oModelNV2:nLine
		For nI := 1 to Len(oModelNV2:aCols)
			oModelNV2:GoLine(nI)
			If !oModelNV2:IsDeleted() .And. !Empty(oModel:GetValue("NV2DETAIL", "NV2_CPART"))
				J70SetCateg("NV2", oModel)
			EndIf
		Next
		oModelNV2:GoLine(nLinNV2Old)
	EndIf
	*/
	If Empty(cAlias) .Or. cAlias == "NV0"
		nLinNV0Old := oModelNV0:nLine
		For nI := 1 to Len(oModelNV0:aCols)
			oModelNV0:GoLine(nI)
			If !oModelNV0:IsDeleted() .And. !Empty(oModel:GetValue("NV0DETAIL", "NV0_CPART"))
				J70SetCateg("NV0", oModel)
			EndIf
		Next
		oModelNV0:GoLine(nLinNV0Old)
	EndIf
	
EndIF
/*
//Restaura as linhas posicionadas para não perder as referências em tela
oModelNV1:GoLine(nLinNV1Old)
oModelNUW:GoLine(nLinNUWOld)
oModelNV2:GoLine(nLinNV2Old)
oModelNV0:GoLine(nLinNV0Old)
*/

//FWModelActive(oSaveModel,.T.)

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
Local nRegra := oModel:GetValue(cAlias+"DETAIL" ,cAlias+"_REGRA")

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
		oModel:LoadValue(cAlias+"DETAIL",cAlias+"_VALOR1", JURA070VL0(cAlias))
		oModel:LoadValue(cAlias+"DETAIL",cAlias+"_VALOR3", J70VLRAJUST(cAlias))
	Else
		oModel:SetValue(cAlias+"DETAIL",cAlias+"_DCAT1", J70GATDCAT(cAlias))
		oModel:SetValue(cAlias+"DETAIL",cAlias+"_VALOR1", JURA070VL0(cAlias))
		oModel:SetValue(cAlias+"DETAIL",cAlias+"_VALOR3", J70VLRAJUST(cAlias))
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
Local oModel
Local cCateg
Local cSQL, aSQL

	If cAlias = "NV0"
		oModel := FWModelActive()

 		cSQL := "	SELECT NUS_CCAT "
		cSQL += "   FROM "+RetSqlname('NUS')+" NUS "
		cSQL += "  WHERE NUS_FILIAL = '" + xFilial("NUS") +"' "
		cSQL += "    AND NUS.D_E_L_E_T_ = ' ' "
		cSQL += "    AND ((NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And NUS_AMFIM >= '"+FwFldGet('NV0_AMINI')+"' ) Or "
  	cSQL += "         (NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And (NUS_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' OR NUS_AMFIM  = '"+CriaVar("NUS_AMFIM",.F.)+"' ) ) ) "
		cSQL += "    AND NUS_CPART = '"+FwFldGet(cAlias+"_CPART")+"' "
		aSql := JurSQL(cSQL, {"NUS_CCAT"}) //Pegar a categoria pelo histórico do participante

	  cCateg := IIf(!Empty(aSql), aSql[1][1], "")
	EndIf

	If Empty(cCateg)
		cCateg := JurGetDados("NUR",1,XFILIAL("NUR")+FwFldGet(cAlias+"_CPART"),"NUR_CCAT")
	EndIf

Return JurGetDados("NRN",1,xFilial("NRN")+cCateg,"NRN_DESC")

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

	lRet := JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_ATIVO','1') .AND.;
	       (JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_TIPO' ,'2') .OR. ;
	        JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_TIPO' ,'3') )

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
Local oModelNUK := oModel:GetModel("NUKDETAIL")
Local oModelNVF := oModel:GetModel("NVFDETAIL")
Local nPos      := 0
Local cResQRY   := GetNextAlias()
Local aAreaSA1  := SA1->( GetArea() )
Local aAreaNUH  := NUH->( GetArea() )
Local aArea     := GetArea()
Local cQuery    := ''

If !(oModel:GetOperation() == 5)

	cQuery := " SELECT NRI.NRI_COD, NRI.NRI_DESC "
	cQuery += "   FROM "+RetSqlName("NRI")+ " NRI "
	cQuery += "  WHERE NRI.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NRI.NRI_FILIAL = '" + xFilial("NRI") + "' "
	cQuery += "    AND ( NRI.NRI_TIPO = '2' OR NRI.NRI_TIPO = '3' )"
	cQuery += "    AND NRI.NRI_ATIVO  = '1' "
	cQuery += "    AND NRI.NRI_OBRIGA = '1' "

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

	If lRet
		cMsg := J070VldPerc(oModelNUK, "NUK_MARCA", "NUK_CTIPO", "NUK_DTIPO", "NUK_PERC", "NUK_CPART")
		lRet := Empty(cMsg)
	EndIf

	If lRet
		If !(__InMsgRun)
 			MsgRun(STR0101, cMsg,{|| cMsg := J070VldMarc(oModelNVF)  }) // "Aguarde... Validando percentuais!"
 		Else
	 		cMsg := J070VldMarc(oModelNVF)
 		EndIf
		lRet := Empty(cMsg)
	EndIf

	If !lRet
		JurMsgErro( cMsg )
	EndIf

	(cResQRY)->( dbCloseArea() )

	RestArea(aAreaNUH)
	RestArea(aAreaSA1)
	RestArea(aArea)
Endif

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
		cQuery += " WHERE NX0.D_E_L_E_T_ = ' ' "
		cQuery += "   AND NX1.D_E_L_E_T_ = ' ' "
		cQuery += "   AND NX0.NX0_FILIAL = '" + xFilial( "NVE" ) +"' "
		cQuery += "   AND NX0.NX0_SITUAC IN ('2','4','5','6') "
		cQuery += "   AND NX1.NX1_CCLIEN = '"  + M->NVE_CCLIEN + "'"
		cQuery += "   AND NX1.NX1_CLOJA = '"  + M->NVE_LCLIEN + "'"
		cQuery += "   AND NX1.NX1_CCASO = '"  + M->NVE_NUMCAS + "'"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

		If !Empty((cResQRY)->NX0_COD)
	  	If ApMsgYesNo(STR0049) // Existe pré-fatura para este Caso. Deseja apagar a pré-fatura para efetuar a alteração?.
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
Local cGrupo  := ''
Local cClien  := ''
Local cLoja   := ''
Local cPerfil := ''

If (oModel:cId != 'JURA070')			// Se o Model que vier carregado for diferente do JURA070, carrega o Modelo correspondente do JURA070
		oModel		:= FWLoadModel( 'JURA070' )
		oModel:Activate()	// Ativa o model.
EndIf

 cGrupo  := oModel:GetValue("NVEMASTER", "NVE_CGRPCL")
 cClien  := oModel:GetValue("NVEMASTER", "NVE_CCLIEN")
 cLoja   := oModel:GetValue("NVEMASTER", "NVE_LCLIEN")

// Para o código do grupo do cliente
If __ReadVar $ "M->NVE_CGRPCL"
	// Se o cliente anteriormente selecionado não fizer parte do grupo, limpa ele
	If Empty( cGrupo ) .Or. !ExistCpo( "ACY", cGrupo, 1 ) .Or. (!Empty(cClien) .And. !Empty(cLoja) .And. JurGetDados("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_GRPVEN") <> cGrupo)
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
		oModel:LoadValue( "NVEMASTER", "NVE_DGRPCL", JurGetDados("ACY", 1, xFilial("ACY") + cGrupo, "ACY_DESCRI" ) )
	EndIf
EndIf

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
			cPerfil:= JurGetDados('NUH', 1, xFilial('NUH') + cClien+cLoja, 'NUH_PERFIL')
			If ExistCpo( "SA1", cClien + cLoja, 1 ) .And. Empty(cPerfil)
				JurMsgErro(STR0112)//"Cadastro de cliente incompleto, verificar preenchimento dos dados complementares pelo módulo Jurídico"
				lRet:= .F.
			Else
				lRet := ExistCpo( "SA1", cClien + cLoja, 1 ) .And. cPerfil == '1'
			EndIf
		Else
			Return .T.
		EndIf
		// Repreenche o código do grupo (Independentemente de já estar certo ou não)
		If lRet
			cGrupo := JurGetDados( "SA1", 1, xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" )
			oModel:LoadValue( "NVEMASTER", "NVE_CGRPCL", cGrupo )
			oModel:LoadValue( "NVEMASTER", "NVE_DGRPCL", JurGetDados("ACY",1,xFilial("ACY") + cGrupo,"ACY_DESCRI" ) )
			oModel:LoadValue( "NVEMASTER", "NVE_DCLIEN", JurGetDados("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_NOME" ) )
		EndIf
	EndIf
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{ Protheus.doc } JA070EXFAT
Verifica se ha linha validas no na fatura de exito

@author Daniel Magalhaes
@since 24/11/2011
@version 1.0
/*/	//Fatura de Exito - removido chamado 4349
//-------------------------------------------------------------------
Static Function JA070EXFAT(oModel)
Local lRet      := .F.
Local oModelNWL := oModel:GetModel('NWLDETAIL')
Local nQtdNWL   := oModelNWL:GetQtdLine()
Local nQtdeGrid := 0
Local nI        := 0

For nI := 1 To nQtdNWL
	oModelNWL:GoLine( nI )
	If !oModelNWL:IsDeleted( nI ) .And. !Empty(oModelNWL:GetValue('NWL_CONDEX',nI))
		nQtdeGrid += 1
	EndIf
Next nI

If nQtdeGrid > 0
	lRet := .T.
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
Local lRet      := .T.
Local aArea     := GetArea()
Local oModel    := nil
Local oModelNUT := nil
Local cCClien   := NVE->NVE_CCLIEN
Local cLClien   := NVE->NVE_LCLIEN
Local cNumCas   := NVE->NVE_NUMCAS
Local cContr    := ""
Local lUnico    := .F.
Local nPos      := 0

Do Case
	Case cTipo == 'V'
		/*
		NT0->(dbsetorder(1))
		If !Empty(FwFldGet('NVE_CGRPCL'))
			NT0->(dbsetorder(1))
			lRet := NT0->(DBSeek(xFilial("NT0")+FwFldGet('NUT_CCONTR'))) .And. FwFldGet('NVE_CGRPCL') == NT0->NT0_CGRPCL
		Else
			lRet := NT0->(DBSeek(xFilial("NT0")+FwFldGet('NUT_CCONTR'))) .And. ;
			FwFldGet('NVE_CCLIEN') == NT0->NT0_CCLIEN .And. FwFldGet('NVE_LCLIEN') == NT0->NT0_CLOJA
		EndIf
		*/
		If lRet .and. IsInCallStack("JURA070") // validação para verificar se o contrato tem somente o caso em questão

			oModel		:= FwModelActive()
			oModelNUT	:= oModel:GetModel('NUTDETAIL')
			nPos		:= oModelNUT:GetLine()

			If !oModelNUT:IsInserted()

				cContr := _aCnt070[nPos][2]

				lUnico := J070UltCs(cCClien, cLClien, cNumCas, cContr, .T.)

				If lUnico
					lRet   := .F.
					JurMsgErro(STR0098 + cContr + STR0099 ) //"O contrato "+cContr+ ##" não pode ser removido pois estará sem nenhum vínculo com os casos! ""
				Else
					J070CPYCnt( oModel )
				EndIf

			Else
				J070CPYCnt( oModel )
			EndIf
		
		EndIf
		
EndCase

If !lUnico
	/*
	If !lRet
		JurMsgErro(STR0069) //"Cód de contrato inválido. Informe um código de contrato que esteja vinculado ao Cliente/Grupo de Clientes deste caso."
	EndIf
	*/

	If lRet .And. FwFldGet("NVE_COBRAV") == "2"
		JurMsgErro(STR0089) //"Este caso não pode ser vinculado a nenhum contrato, pois é um caso não cobrável."
		lRet := .F.
	Endif

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70TABVAL
Função utilizada para retornar o valor conforme
tabela de honorários
@author Roberto Vagner Gomes
@since 31/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70TABVAL(cTabela, cCategoria, lAcumulativo, oModel)
Local nValor := 0

	nValor := JA070VLCAT(cTabela, cCategoria, FwFldGet('NV0_AMINI'), FwFldGet('NV0_AMFIM'))

	If lAcumulativo

	  IF !Empty(JFindMdlM(oModel:GetModel("NUWDETAIL"), ;
											"(FwFldGet('NUW_CCAT') == '"+FwFldGet('NV0_CCAT')+"' ) .And. "+;
									    "((FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
				   				    "(FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM')  = '"+FwFldGet('NV0_AMFIM')+"'))", ;
 								      {"NUW_AMINI"}))
			nValor := JFindMdlM(oModel:GetModel("NUWDETAIL"), ;
											"(FwFldGet('NUW_CCAT') == '"+FwFldGet('NV0_CCAT')+"' ) .And. "+;
									    "((FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM') >= '"+FwFldGet('NV0_AMINI')+"').Or."+;
				   				    "(FwFldGet('NUW_AMINI') <= '"+FwFldGet('NV0_AMINI')+"'.And.FwFldGet('NUW_AMFIM')  = '"+FwFldGet('NV0_AMFIM')+"'))", ;
										  {"NUW_VALOR3"})[1]
		EndIf

	Endif

Return nValor


//-------------------------------------------------------------------
/*/{Protheus.doc} JA070REVAL()
Revaloriza os Time-Sheets dos casos

@author Tiago Martins
@since 06/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070REVAL()

	Local aArea     := GetArea()
	Local cQuery    := ""
	Local cQueryRes := GetNextAlias()
	Local oModel    := FwModelActive(,.T.)
	Local lOk       := .T.
	Local lRet		:= .T.
	Local cCClien	:= NVE->NVE_CCLIEN
	Local cLClien	:= NVE->NVE_LCLIEN
	Local cNumCas	:= NVE->NVE_NUMCAS
	Local cLCPRE    := JurGetDados ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_LCPRE")

	If ApMsgYesNo(STR0066) //"Deseja revalorizar os Time-Sheets dos casos do contrato selecionado?"

		cQuery    := " SELECT NUE.NUE_CPREFT  " + CRLF
		cQuery    += "   FROM " + RetSqlName("NUE") + " NUE                 " + CRLF
		cQuery    += "   WHERE NUE.D_E_L_E_T_ = ' '                          " + CRLF
		cQuery    += "     AND NUE.NUE_FILIAL = '" + xFilial( "NT0" ) +"'   " + CRLF
		cQuery    += "     AND NUE.NUE_SITUAC = '1'                         " + CRLF
		cQuery    += "     AND NUE.NUE_CCLIEN = '" + cCClien +"' 			" + CRLF
		cQuery    += "     AND NUE.NUE_CLOJA  = '" + cLClien +"' 			" + CRLF
		cQuery    += "     AND NUE.NUE_CCASO =  '" + cNumCas +"' 			" + CRLF
		cQuery    += "     AND NUE.NUE_CPREFT <>  ' ' 		            	" + CRLF
		cQuery    += "  GROUP BY NUE.NUE_CPREFT 		            	    " + CRLF


		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)

		IF !(cQueryRes)->(EOF())
			If cLCPRE == "1"

				If ApMsgYesNo(STR0067) // "Existe pré-fatura para este Caso. Deseja apagar a pré-fatura para efetuar a alteração?."
					While !(cQueryRes)->(EOF())

						If JA202CANPF((cQueryRes)->NUE_CPREFT)

							/*
							NUE->(DBGoTo((cQueryRes)->NUERECNO))
							RecLock( 'NUE', .F. )
							  NUE->NUE_CPREFT:=''
							  lOk := .T.
							MsUnlock()
							*/
						EndIf

						(cQueryRes)->( dbSkip() )
					EndDo
					lOk := .T.
				EndIf
			Else
				lOk := .F.
				JurMsgErro("Não é possivel revalorizar o TSs pois há pré-fatura para o caso")//Msg Confirmação da Valorização
			EndIf

		EndIf

   		(cQueryRes)->(dbCloseArea())

	   	If lOk

			cQuery    := " SELECT NUE_COD, NUE_CPART2, NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, NUE_ANOMES " + CRLF
			cQuery    += "   FROM " + RetSqlName("NUE") + " NUE                 " + CRLF
			cQuery    += "  WHERE NUE.D_E_L_E_T_ = ' '                          " + CRLF
			cQuery    += "    AND NUE.NUE_FILIAL = '" + xFilial( "NT0" )+"'    " + CRLF
			cQuery    += "    AND NUE.NUE_SITUAC = '1'                         "  + CRLF
  		cQuery    += "    AND NUE.NUE_CCLIEN = '" + cCClien +"'				" + CRLF
			cQuery    += "    AND NUE.NUE_CLOJA  = '" + cLClien +"'				" + CRLF
			cQuery    += "    AND NUE.NUE_CCASO =  '" + cNumCas +"' 			" + CRLF
			cQuery    += "    AND NUE.NUE_CPREFT =  ' ' 		             	" + CRLF

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)

			While !(cQueryRes)->(EOF())

				dbSelectarea('NUE')
			  	If NUE->(dbSeek(xFilial('NUE') + (cQueryRes)->NUE_COD) ) .AND. NUE->NUE_SITUAC == '1'

                    // Revaloria TS - não considera o parâmetro
					aResult:= JURA200((cQueryRes)->NUE_COD, (cQueryRes)->NUE_CPART2, (cQueryRes)->NUE_CCLIEN, (cQueryRes)->NUE_CLOJA, (cQueryRes)->NUE_CCASO, (cQueryRes)->NUE_ANOMES)

					If Empty(aResult)
				    lRet := .F.
				    ApMsgStop( STR0068 ) // Erro na valorização do Time Sheet
					else
						If (oModel == NIL) .OR. (oModel <>NIL .AND. (oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ))
							RecLock("NUE",.F.)
							NUE->NUE_CMOEDA := aResult[1]
							NUE->NUE_VALORH := aResult[2]
							NUE->NUE_VALOR  := aResult[2]*NUE->NUE_TEMPOR
							NUE->NUE_CCATEG := aResult[3]
							NUE->(MsUnlock())

							// Grava na fila de sincronização
							If lJ170GRAVA
								J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
							EndIf
					  	EndIf

					EndIf
				EndIf

				(cQueryRes)->( dbSkip() )
			End
			(cQueryRes)->(dbCloseArea())

			If lRet
   				MsgInfo(STR0085)//Msg Confirmação da Valorização
   			EndIf

		EndIf
	EndIf

	RestArea(aArea)

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} JA070EXITC
Rotina para validar se o Caso possui na Aba Êxito a Fatura ou Condição

@author Tiago Martins
@since 12/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070EXITC(oModel)
Local lRet      := .T.
Local oModelNWL := oModel:GetModel('NWLDETAIL')
Local cReg      := JurGetDados("NWL",1 ,xFilial('NWL') + oModelNWL:GetValue("NWL_COD"),"NWL_CCLIEN")


If oModelNWL:GetOperation()== 4 .And. !Empty(cReg) .And. FwfldGet("NVE_EXITO") == "1" .And. !oModelNWL:IsDeleted()
	If oModelNWL:IsUpdated()
		JurMsgErro(STR0076) //"Para alterar a Condição de Êxito é necessário apagar todos os registro e inserir novamente"
		lRet := .F.
	EndIF
EndIf

/*
If ((oModel:GetOperation()) == 3 .Or. (oModel:GetOperation()) == 4) .And. FwfldGet("NVE_EXITO") == "1"
	If !JA070VlLinExi(oModel)
		JurMsgErro(STR0075)	//"Se possuir Êxito no caso, é necessário preencher a aba "+STR0016+"!"
		lRet := .F.
	EndIf
EndIf
*/

If ((oModel:GetOperation()) == 3 .Or. (oModel:GetOperation()) == 4) .And. FwfldGet("NVE_EXITO") == "2" .And. JA070VlLinExi(oModel)
	JurMsgErro(STR0096)	//"Êxito identificado como Não, apagar os registro na aba de Êxito antes de confirmar"
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070NUTPre
Pre Validacao da linha de Contratos x Casos

@Param oModel - Modelo de Dados da rotina

@author Daniel Magalhaes
@since 13/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070NUTPre(oView)
Local oModel    := FwModelActive()
Local oModelNUT := oModel:GetModel("NUTDETAIL")
Local lRet      := .T.

If oModel:GetOperation() == 3 //Inclusao

	//Inicializa os campos de No. Caso, Cliente e Loja da tabela de Contratos x Casos (NUT)
	lRet := oModelNUT:LoadValue( "NUT_CCASO", FwFldGet("NVE_NUMCAS") )
	lRet := lRet .And. oModelNUT:LoadValue( "NUT_CCLIEN", FwFldGet("NVE_CCLIEN") )
	lRet := lRet .And. oModelNUT:LoadValue( "NUT_CLOJA" , FwFldGet("NVE_LCLIEN") )

	If !lRet
		JurMsgErro(STR0070) //"Erro ao incluir relacionamento entre contratos e casos. Preencha primeiramente os dados da pasta 'Caso'."
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070NUTPos
Pos Validacao da linha de Contratos x Casos

@Param oModel - Modelo de Dados da rotina

@author Daniel Magalhaes
@since 13/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070NUTPos(oView)
Local lRet := .T.

lRet := JA070CONTR()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70NUTPosF
Pos Validacao do formulario de Contratos x Casos

@Param oModel - Modelo de Dados da rotina

@author Daniel Magalhaes
@since 13/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70NUTPosF(oView)
Local aArea     := GetArea()
Local aAreaNT0  := NT0->( GetArea() )
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local cCurrContr:= ""
Local nNUT      := 0
Local cContrErr := ""

//Se exclusao da linha
//	Verifica se o Contrato eh ativo (NT0_ATIVO == "1")
//	E
//	Verifica a quantidade de Casos deste Contrato eh menor ou igual a 1 (count NUT onde NUT_CCONTR == No. na View)
//	lRet falso se afirmativo

For nNUT := 1 To oView:GetQtdLine()
	oView:GoLine(nNUT)

	If oView:IsDeleted() .And. !oView:IsInserted()

		cCurrContr := oView:GetValue("NUT_CCONTR")

		NT0->( DbSetOrder(1) )

		If NT0->( DbSeek( xFilial("NT0") + cCurrContr ) ) .And. NT0->NT0_ATIVO == "1"

			cQuery := " select" + CRLF
			cQuery += "     count(*) as QTDE" + CRLF
			cQuery += " from" + CRLF
			cQuery += "     " + RetSqlName("NUT") + " NUT" + CRLF
			cQuery += " where" + CRLF
			cQuery += "     NUT.NUT_FILIAL = '" + xFilial("NUT") + "'" + CRLF
			cQuery += "     and NUT.NUT_CCONTR = '" + cCurrContr + "'" + CRLF
    		cQuery += "     and not (NUT.NUT_CCLIEN = '" + oView:GetValue("NUT_CCLIEN") + "'" + CRLF
			cQuery += "              and NUT.NUT_CLOJA = '" + oView:GetValue("NUT_CLOJA") + "'" + CRLF
			cQuery += "              and NUT.NUT_CCASO = '" + oView:GetValue("NUT_CCASO") + "')" + CRLF
			cQuery += "     and NUT.D_E_L_E_T_ = ' '" + CRLF

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)

			//Verifica se este eh o ultimo caso do contrato ativo
			If ( (cAliasQry)->QTDE <= 0 )
				lRet := .F.
				cContrErr += IIf(Empty(cContrErr),"", ",") + cCurrContr
			EndIf

			(cAliasQry)->( DbCloseArea() )
		EndIf
	EndIf
Next nNUT

If !lRet
	JurMsgErro(STR0071 + cContrErr + STR0086 ) //"O(s) contrato(s): + cContrErr +  " não pode(m) ser removemovido(s) pois estará(ão) sem nenhum vínculo com o(s) caso(s)! "
EndIf

NT0->( RestArea(aAreaNT0) )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070NoCont
Função utilizada para filtrar os casos que não possuem contrato vinculado.

@Param oModel   - Modelo de Dados da rotina
@Param oGetGrup - Objeto contendo o Grupo do cliente
@Param oGetClie - Objeto contendo o Código do cliente
@Param oGetLoja - Objeto contendo o Loja do cliente
@Param lSemCon  - Filtro de casos sem contrato
@Param lCobHora - Filtro de casos por hora sem contrato 
@Param lCobDesp - Filtro de casos com despesas sem contrato
@Param lCobTab  - Filtro de casos com tabelados sem contrato
                                
@author Clóvis Teixeira
@since 02/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070NoCont(oModel, oGetGrup, oGetClie, oGetLoja, lSemCon, lCobHora, lCobDesp, lCobTab, aRet)
Local lRet       := .T.
Local nI         := 0
Local nAt        := 0
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aCodMot    := {} 
Local aFields    := {}
Local aOrder     := {}
Local aFldsFilt  := {}
Local cRotina    := 'MotEnc' 
Local oColumn, oDlg, oTela, oPnlBrw, oPnlRoda   
Local oBtnOk, oBtnCancel
Local cChave     := ''
Local cCamposQry := ""
Local cCampoCBox
Local aIndex     := {}

Private oBrwNCnt := Nil
Private cQryNCnt := ''
Private TABNoCnt := ''

Default aRet     := {}

Begin Sequence 
   If !lSemCon .And. !lCobHora .And. !lCobDesp .And. !lCobTab  
      lRet := .F.
      JurMsgErro(STR0133) //"Necessário marcar ao menos uma das situações."
      Break
   EndIf

   aRet := JA070CRTAB("NVE", cQryNCnt, {{STR0129, "C", 100, 0,"@XS100"}}) 
   
   TABNoCnt   := aRet[1] 
   aFields    := aRet[2]
   aOrder     := aRet[3]
   aFldsFilt  := aRet[4]
   cCamposQry	:= aRet[5]
	
   cQryNCnt := JA070QRY( lSemCon, lCobHora, lCobDesp, lCobTab, oGetGrup, oGetClie, oGetLoja , ,cCamposQry)
   
   J70TRANSFD(TABNoCnt,cQryNCnt,cCamposQry)

	If !Empty((TABNoCnt)->NVE_NUMCAS)
		aCoors  := FWGetDialogSize( oMainWnd )
		Define MsDialog oDlg Title STR0124 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] STYLE nOR(WS_VISIBLE,WS_POPUP) Pixel //"Casos sem vínculo com contrato" 
		
		//-------------------------------------------------------------------
		// Define o Browse
		//-------------------------------------------------------------------
		Define FWFormBrowse oBrwNCnt DATA TABLE ALIAS TABNoCnt DESCRIPTION STR0090 SEEK ORDER aOrder SEEK ACTION { |oSeek| MySeek(oSeek, oBrwNCnt) } NO LOCATE Of oDlg //"Casos sem contrato"  
			oBrwNCnt:SetAlias( TABNoCnt )
			oBrwNCnt:SetTemporary(.T.)
			oBrwNCnt:SetDBFFilter(.T.) 
			oBrwNCnt:SetUseFilter() 
			bseek := {|oSeek| MySeek(oSeek,oBrowse)}
			oBrwNCnt:SetFieldFilter(aFldsFilt)
			//oBrwNCnt:DisableDetails()

			//-------------------------------------------------------------------
			// Adiciona as colunas do Browse
			//-------------------------------------------------------------------
			oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0125 + "',100)", "RED"   , STR0125 ) 
			oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0126 + "',100)", "BLUE"  , STR0126 ) 
			oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0127 + "',100)", "YELLOW", STR0127 ) 
			oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0128 + "',100)", "BROWN" , STR0128 ) 

			SX3->( dbSetOrder( 2 ) )
			
			For nI := 1 To Len( aFields )
				If SX3->( dbSeek( aFields[nI][2] ) ) .And. aFields[nI][2] $ "NVE_FILIAL|NVE_CGRUPO|NVE_DGRUPO|NVE_CCLIEN|NVE_LCLIEN|NVE_DCLIEN|NVE_NUMCAS|NVE_TITULO|NVE_SITUAC|NVE_CCLINV|NVE_CLJNV|NVE_CCASNV" 
					If SX3->X3_BROWSE == 'S'
                     ADD COLUMN oColumn DATA &( ' { || ' + SX3->X3_CAMPO + ' } ' ) Title SX3->X3_TITULO  PICTURE SX3->X3_PICTURE Of oBrwNCnt
					EndIf
				EndIf
			Next	
			
			//-------------------------------------------------------------------
			// Adiciona os botoes do Browse
			//-------------------------------------------------------------------			
			ADD Button oBtVisual  Title STR0002 Action "JA070VNVE(TABNoCnt , 1)" OPERATION MODEL_OPERATION_VIEW Of oBrwNCnt //"Visualizar"
			ADD Button oBtAltera  Title STR0004 Action "JA070VNVE(TABNoCnt , 4)" OPERATION MODEL_OPERATION_UPDATE Of oBrwNCnt //"Alterar"
			ADD Button oBtRefresh Title STR0134 Action 'JA070ATU()'  OPERATION MODEL_OPERATION_VIEW Of oBrwNCnt //"Atualizar" 

			//-------------------------------------------------------------------
			// Ativação do Browse
			//-------------------------------------------------------------------
			Activate FWFormBrowse oBrwNCnt
			
		//-------------------------------------------------------------------
		// Ativação do janela
		//-------------------------------------------------------------------
		Activate MsDialog oDlg Centered	
	Else 	
		lRet := .F. 
		JurMsgErro(STR0132) //"Não há casos a serem exibidos."
	EndIf

End Sequence

If Select(TABNoCnt) > 0
   //Apaga a Tabela temporária
   ( TABNoCnt )->( dbCloseArea() )
	FErase( TABNoCnt + IndexExt() )  
	FErase( TABNoCnt + GetDBExtension() )  
EndIf

Return lRet   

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
Static Function JA070ALT(cClien, cLClien, cNumcas)
Local cRotina  := 'JURA070'
Local cMsg     := STR0007
Local cMsgErro := STR0071

If !Empty(cClien)
	NVE->(DBSetOrder(1))

	If NVE->(dbSeek(xFilial('NVE') + cClien + cLClien + cNumcas))
 		MsgRun(STR0088, cMsg,{|| FWExecView(STR0087, cRotina, 4,, { || lOk := .T., lOk },,,aShow) }) //Carregando...
	Endif

Else
  JurMsgErro( cMsgErro )
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J070Active
Funcao executada na ativacao do modelo

@Return Nil

@sample oModel:SetActivate( {|oModel| J070Active(oModel)} )

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070Active( oModel )
Default oModel := FWModelActive()

J70GetCli( oModel )

If !IsInCallStack('JURA063') // não carrega se for remanejamento de caso
	J70AtuCateg( oModel, Nil )
EndIf

J070CPYCnt(oModel)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J70GetCli
Preenche os campos de Grupo de Clientes, Cod Cliente e Loja
quando chamado a partir da rotina JURA096 (Cad Contratos)

@Return Nil

@sample J70GetCli( oModel )

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70GetCli( oModel )
Local oModelNVE
Default oModel := FWModelActive()

oModelNVE := oModel:GetModel("NVEMASTER")

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR
	If IsInCallStack("JURA096")
		If !Empty(_J96GrpCli)
			oModelNVE:SetValue("NVE_CGRPCL",_J96GrpCli)
		EndIf

		If !Empty(_J96CodCli) .And. !Empty(_J96LojCli)
			oModelNVE:SetValue("NVE_CCLIEN",_J96CodCli)
			oModelNVE:SetValue("NVE_LCLIEN",_J96LojCli)
		EndIf

	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J70SetVar
Configura as variaveis estaticas passadas por parametro

@Return Nil

@sample J70SetVar("_J96GrpCli","000011")

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70SetVar(cNomVar,xValue)

&(cNomVar) := xValue

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J070When
Configura o modo de edicao dos campos (X3_WHEN)

@Return Nil

@sample J070When("NVE_CGRPCL")

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070When( cCampo )
Local lRet := .T.

cCampo := AllTrim(cCampo)

Do Case
	Case cCampo == "NVE_CGRPCL"
		lRet := !IsInCallStack("JURA096") .Or. IsInCallStack("J70GETCLI")
	Case cCampo == "NVE_CCLIEN"
		lRet := !IsInCallStack("JURA096") .Or. IsInCallStack("J70GETCLI")
	Case cCampo == "NVE_LCLIEN"
		lRet := !IsInCallStack("JURA096") .Or. IsInCallStack("J70GETCLI")
	Otherwise
		lRet := .T.
EndCase

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VldExi(oModel)
Validação dos grids de êxito
@Return lRet
@author Tiago Martins
@since 16/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070VldExi()
Local oModel	:= FwModelActive()
Local oModelNWL := oModel:GetModel("NWLDETAIL")
Local oModelNVE := oModel:GetModel("NVEMASTER")
Local nQtdNWL	:= oModelNWL:getQtdLine()
Local aCondEx   := {}
Local nQtdeGrid := 0
Local nI        := 0
Local nY		:= 0
Local lRet      := .T.
Local cCondExi  := oModelNWL:GetValue('NWL_CONDEX')

	For nI := 1 To nQtdNWL
		If !oModelNWL:IsDeleted( nI ) .And. !Empty(oModelNWL:GetValue('NWL_CONDEX',nI))
			nQtdeGrid += 1
			aAdd(aCondEx, oModelNWL:GetValue('NWL_CONDEX', nI))
		EndIf
	Next nI

	if nQtdeGrid == 0 .and. (oModelNVE:GetValue('NVE_EXITO') == '1' )
		JurMsgErro(STR0075)// "Se possuir Êxito no caso, é necessário preencher a aba "+STR0016+"!"
		lRet := .F.
	EndIf

    if lRet
    	if nQtdeGrid > 1 .And. !(oModelNWL:GetValue('NWL_CONDEX') $ "2,3")
			JurMsgErro(STR0077)//"Campo Cond. Êxito(NWL_CONDEX) com as opções 1,4 e 5 não pode conter mais de uma linha"
	  		lRet := .F.
    	Endif
    Endif

    if lRet .And. !JA070VlCodEx(aCondEx) //(oModelNWL:GetValue('NWL_CONDEX') $ "2,3")
      	JurMsgErro(STR0079)//"As linhas na Condição Êxito não pode conter itens diferentes"
      	lRet := .F.
    Endif

    if lRet
	    For nY := 1 To nQtdNWL
	    	Do Case
			    Case cCondExi == '1'
					If !oModelNWL:IsDeleted( nY ) .And. Empty(oModelNWL:GetValue('NWL_PERCEN',nY))
						JurMsgErro(STR0080)//"Para está condição de Êxito é necessário preencher o campo Percentual"
						nQtdeGrid += 1
						lRet = .F.
					ElseIf !oModelNWL:IsDeleted( nY ) .And. oModelNWL:GetValue('NWL_PERCEN',nY) == 0
						JurMsgErro(STR0091)//"Para está condição de Êxito o campo Percentual deve ser diferente de Zero"
						nQtdeGrid += 1
						lRet = .F.
			        Endif

			    Case cCondExi == '2'
					If !oModelNWL:IsDeleted( nY ) .And. Empty(oModelNWL:GetValue('NWL_PERCEN',nY));
					.And. Empty(oModelNWL:GetValue('NWL_VALINI',nY)) .And. Empty(oModelNWL:GetValue('NWL_VALFIN',nY))
						JurMsgErro(STR0092)//"Para está condição de Êxito é necessário preencher os campos de Valor Inicial, Final e Percentual"
						nQtdeGrid += 1
						lRet = .F.
					ElseIf !oModelNWL:IsDeleted( nY )
					    If oModelNWL:GetValue('NWL_VALINI',nY) > oModelNWL:GetValue('NWL_VALFIN',nY)
					   		JurMsgErro(STR0083)//"Valor Inicial maior que valor Final"
						lRet:= .F.
					  EndIf
			        Endif

			    Case cCondExi == '3'
					If !oModelNWL:IsDeleted( nY ) .And. (Empty(oModelNWL:GetValue('NWL_PERCEN',nY));
					 .Or. Empty(oModelNWL:GetValue('NWL_ANOINI',nY)) .Or. Empty(oModelNWL:GetValue('NWL_ANOFIN',nY)))
						JurMsgErro(STR0093)//"Para está condição de Êxito é necessário preencher os campos de Ano Inicial, Final e Percentual"
						nQtdeGrid += 1
						lRet = .F.
					ElseIf !oModelNWL:IsDeleted( nY )
					  If oModelNWL:GetValue('NWL_ANOINI',nY) > oModelNWL:GetValue('NWL_ANOFIN',nY)
						JurMsgErro(STR0081)//"Ano Inicial maior que ano Final"
						lRet:= .F.
					  EndIf
					EndIf

			    Case cCondExi == '4'
				   If !oModelNWL:IsDeleted( nY ) .And. Empty(oModelNWL:GetValue('NWL_VALLIM',nY)) .And. Empty(oModelNWL:GetValue('NWL_PERCEN',nY))
						JurMsgErro(STR0094)//"Para está condição de Êxito é necessário preencher os campos Percentual e Valor Limite"
						nQtdeGrid += 1
						lRet:= .F.
			        Endif
			    Case cCondExi == '5'
					If !oModelNWL:IsDeleted( nY ) .And.( (Empty(oModelNWL:GetValue('NWL_VALFEC',nY)) .Or. oModelNWL:GetValue('NWL_VALFEC',nY) == 0);
					.Or. Empty(oModelNWL:GetValue('NWL_DTBASE',nY)).Or. Empty(oModelNWL:GetValue('NWL_TPCORR',nY));
					.Or. IIf(oModelNWL:GetValue('NWL_TPCORR',nY)=="2",Empty(oModelNWL:GetValue('NWL_VALCOR',nY)), ))
						JurMsgErro(STR0095)//"Para está condição de Êxito é necessário preencher os campos Data Base,Valor Fechado,Cód Índice,Tipo Correção e Valor Correção"
						nQtdeGrid += 1
						lRet:= .F.
					ElseIf oModelNWL:GetValue('NWL_TPCORR',nY) == '2' .And. Empty(oModelNWL:GetValue('NWL_CINDIC',nY))
						JurMsgErro(STR0097)//"Para está condição de Êxito com Correção do tipo Índice é necessário preencher o Código do Índice"
						nQtdeGrid += 1
						lRet:= .F.
			        Endif
		    EndCase
	    Next

   Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VlCodEx(aCondEx)
Validação do Código de êxito está selecionado em mais de uma linha
@Return lRet
@author Tiago Martins
@since 16/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070VlCodEx(aCondEx)
Local lRet  := .T.
Local cTipo := ''

	If Len(aCondEx) > 0
	    cTipo := aCondEx[1]
		If aScan( aCondEx, {|x| x <> cTipo} ) > 0
		  lRet := .F.
        EndIf
	EndIf

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VlLinExi(oModel)
Verifica se há linha validas no êxito
@Return lRet
@author Tiago Martins
@since 16/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070VlLinExi(oModel)
Local oModelNWL := oModel:GetModel("NWLDETAIL")
Local nQtdNWL	:= oModelNWL:getQtdLine()
Local nQtdeGrid := 0
Local nI		:= 0
Local lRet		:= .F.

For nI := 1 To nQtdNWL
	If !oModelNWL:IsDeleted( nI ) .And. !Empty(oModelNWL:GetValue('NWL_CONDEX',nI))
		nQtdeGrid += 1
	EndIf
Next

If nQtdeGrid > 0
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070VCondEx()
Validação do campo para limpar os campos de valores no êxito
@Return lRet
@author Tiago Martins
@since 16/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070VCondEx()
Local cCond		:= FwFldGet('NWL_CONDEX')
Local oModel	:= FwModelActive()
Local oModelNWL := oModel:GetModel("NWLDETAIL")

 Do Case
 	Case cCond == '1'
		oModelNWL:LoadValue('NWL_VALINI',0		 )
		oModelNWL:LoadValue('NWL_VALFIN',0 		 )
		oModelNWL:LoadValue('NWL_ANOINI',''		 )
		oModelNWL:LoadValue('NWL_ANOFIN',''		 )
		oModelNWL:LoadValue('NWL_VALLIM',0		 )
		oModelNWL:LoadValue('NWL_DTBASE',cTod(''))
		oModelNWL:LoadValue('NWL_VALFEC',0		 )
		oModelNWL:LoadValue('NWL_TPCORR',''		 )
		oModelNWL:LoadValue('NWL_CINDIC',''		 )
		oModelNWL:LoadValue('NWL_VALCOR',0		 )
 	Case cCond == '2'
		oModelNWL:LoadValue('NWL_ANOINI',''		 )
		oModelNWL:LoadValue('NWL_ANOFIN',''		 )
		oModelNWL:LoadValue('NWL_VALLIM',0		 )
		oModelNWL:LoadValue('NWL_DTBASE',cTod(''))
		oModelNWL:LoadValue('NWL_VALFEC',0		 )
		oModelNWL:LoadValue('NWL_TPCORR',''		 )
		oModelNWL:LoadValue('NWL_CINDIC',''		 )
		oModelNWL:LoadValue('NWL_VALCOR',0		 )
 	Case cCond == '3'
		oModelNWL:LoadValue('NWL_VALINI',0		 )
		oModelNWL:LoadValue('NWL_VALFIN',0 		 )
		oModelNWL:LoadValue('NWL_VALLIM',0		 )
		oModelNWL:LoadValue('NWL_DTBASE',cTod(''))
		oModelNWL:LoadValue('NWL_VALFEC',0		 )
		oModelNWL:LoadValue('NWL_TPCORR',''		 )
		oModelNWL:LoadValue('NWL_CINDIC',''		 )
		oModelNWL:LoadValue('NWL_VALCOR',0		 )
 	Case cCond == '4'
		oModelNWL:LoadValue('NWL_VALINI',0		 )
		oModelNWL:LoadValue('NWL_VALFIN',0 		 )
		oModelNWL:LoadValue('NWL_ANOINI',''		 )
		oModelNWL:LoadValue('NWL_ANOFIN',''		 )
		oModelNWL:LoadValue('NWL_DTBASE',cTod(''))
		oModelNWL:LoadValue('NWL_VALFEC',0		 )
		oModelNWL:LoadValue('NWL_TPCORR',''		 )
		oModelNWL:LoadValue('NWL_CINDIC',''		 )
		oModelNWL:LoadValue('NWL_VALCOR',0		 )
 	Case cCond == '5'
		oModelNWL:LoadValue('NWL_DTBASE',cTod(''))
		oModelNWL:LoadValue('NWL_VALFEC',0		 )
		oModelNWL:LoadValue('NWL_TPCORR',''		 )
		oModelNWL:LoadValue('NWL_CINDIC',''		 )
		oModelNWL:LoadValue('NWL_VALCOR',0		 )
 EndCase

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} J070DescPF()
Rotina para alterar o desconto na pré-fatura em situação de analise
mudando o seu status para "alterada"

@Params  cClient	Cliente do caso
@Params  cLoja		Loja do caso
@Params  cCaso		caso da pré-farura
@Params  nDesPad	percetual de desconto

@Return Nil

@author Luciano Pereira dos Santos
@since 15/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function J070DescPF(cClient, cLoja, cCaso, nDesPad)

Local aArea  	:= GetArea()
Local cQuery  	:= ""
Local cQryRes 	:= GetNextAlias()

cQuery := " SELECT NX0.R_E_C_N_O_ NX0RECNO, NX1.R_E_C_N_O_ NX1RECNO, " + CRLF
cQuery += " NX1.NX1_VTS, NX1.NX1_VTAB, NX1.NX1_VLDESC " + CRLF
cQuery += "	FROM "+ RetSqlName("NX0") + " NX0  (NOLOCK), " + CRLF
cQuery += "		"+ RetSqlName("NX8") + " NX8  (NOLOCK), " + CRLF
cQuery += "		"+ RetSqlName("NX1") + " NX1  (NOLOCK)  " + CRLF
cQuery += "		WHERE NX0.NX0_FILIAL = '" + xFilial("NX0") + "' " + CRLF
cQuery += "		AND NX8.NX8_FILIAL = '" + xFilial("NX8") + "' " + CRLF
cQuery += "		AND NX1.NX1_FILIAL = '" + xFilial("NX1") + "' " + CRLF
cQuery += "		AND NX0.NX0_COD = NX8.NX8_CPREFT " + CRLF
cQuery += "		AND (NX8.NX8_TS = '1' OR NX8.NX8_LANTAB = '1') " + CRLF
cQuery += "		AND NX8.NX8_CPREFT = NX1.NX1_CPREFT " + CRLF
cQuery += "		AND NX1.NX1_CCLIEN = '"+cClient +"' " + CRLF
cQuery += "		AND NX1.NX1_CLOJA  = '"+cLoja+"' " + CRLF
cQuery += "		AND NX1.NX1_CCASO  = '"+cCaso+"' " + CRLF
cQuery += "		AND NX0.NX0_SITUAC IN ('2','3')  " + CRLF
cQuery += "		AND NX0.D_E_L_E_T_ = ' '  " + CRLF
cQuery += "		AND NX8.D_E_L_E_T_ = ' '  " + CRLF
cQuery += "		AND NX1.D_E_L_E_T_ = ' '  " + CRLF

cQuery := ChangeQuery(cQuery, .F.)
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

While !( (cQryRes)->(EOF()) )

	NX1->( DBGoto( (cQryRes)->NX1RECNO ) )
	RecLock( 'NX1', .F. )
	NX1->NX1_VDESCO := (cQryRes)->NX1_VTS*(nDesPad/100.00)
	NX1->NX1_PDESCH := nDesPad
	NX1->(MsUnlock())
	NX1->(DbCommit())
/*
	NX0->( DBGoto( (cQryRes)->NX0RECNO ) )     //comentado pra posterior avaliação dos campos do caso que impactam na pre-fatura
	If NX0->NX0_SITUAC != "3"
		RecLock('NX0',.F.)
		NX0->NX0_SITUAC := "3"
		NX0->(MsUnlock())
		NX0->(DbCommit())
	EndIf
*/
	(cQryRes)->(DbSkip())

EndDo

(cQryRes)->(DbCloseArea())

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J070ALTPRE(oModel)
Rotina para guardar as informações dos vinvulos de contratos"

@Params  oModel  Modelo de dados

@Sample _aCnt070[1] linha do grid NUT
		_aCnt070[2] numero do contrato
		_aCnt070[3] .T. se é novo contrato adicionado

@Return Nil

@author Luciano Pereira dos Santos
@since 28/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function J070CPYCnt( oModel )
Local aSaveLines	:= FWSaveRows()
Local aArea		:= GetArea()
Local oModelNUT	:= oModel:GetModel("NUTDETAIL")
Local nQtdLn		:= oModelNUT:GetQtdLine()
Local nNUT			:= 0
Local cContr		:= ""
Local cCClien		:= ""
Local cLClien		:= ""
Local cNumCas		:= ""
Local lCntNovo	:= .F.

_aCnt070 := {}

For nNUT := 1 to nQtdLn

	cContr		:= oModelNUT:GetValue("NUT_CCONTR", nNUT)
	cCClien	:= oModelNUT:GetValue("NUT_CCLIEN", nNUT)
	cLClien	:= oModelNUT:GetValue("NUT_CLOJA", nNUT)
	cNumCas	:= oModelNUT:GetValue("NUT_CCASO", nNUT)

	lCntNovo := Empty(JurGetDados('NUT', 3 , xFilial('NUT') + cContr + cCClien + cLClien + cNumCas, 'NUT_CCONTR')) .and.;
				J070UltCs(cCClien, cLClien, cNumCas, cContr, .F.)

	aadd(_aCnt070, { nNUT, cContr, lCntNovo } )

Next nNUT

FWRestRows( aSaveLines )
RestArea(aArea)

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} J070UltCs(oModel)
Rotina para verificar se o contrato tem somente o caso em questão

@Params  cCClien	Cliente do caso
@Params  cCLlien	loja do caso
@Params  cNumCas	Numero do caso
@Params  cContr		Contrato que sera verificado
@Params  lnAtivos	Considera os contratos não ativos
Return   lRet		Se tiverem mais casos no contrato rentorna .F.
					caso contrario retorna .T.

@author Luciano Pereira dos Santos
@since 28/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function J070UltCs(cCClien, cLClien, cNumCas, cContr, lnAtivo)
Local lRet			:= .F.
Local aArea		:= GetArea()
Local cQuery		:= ""
Local cQueryRes	:= GetNextAlias()

cQuery := " SELECT NUT.R_E_C_N_O_ " + CRLF
cQuery +=    " FROM " + RetSqlName("NUT") + " NUT (nolock), " + CRLF
cQuery +=         " " + RetSqlName("NT0") + " NT0 (nolock) " + CRLF
cQuery +=    " WHERE NUT.NUT_FILIAL = '" + xFilial( "NUT" ) +"' " + CRLF
cQuery +=      " AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) +"' " + CRLF
cQuery +=      " AND NUT.NUT_CCONTR = '" + cContr  +"' " + CRLF
cQuery +=      " AND NT0.NT0_COD = NUT.NUT_CCONTR " + CRLF
cQuery +=      " AND (NOT (NUT.NUT_CCLIEN = '" + cCClien + "' " + CRLF
cQuery +=               " AND NUT.NUT_CLOJA = '" + cLClien + "' " + CRLF
cQuery +=               " AND NUT.NUT_CCASO = '" + cNumCas + "') " + CRLF
If lnAtivo
	cQuery +=            " OR NT0.NT0_ATIVO  = '2' )" + CRLF
Else
	cQuery +=       " )" + CRLF
EndIf
cQuery +=      " AND NUT.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=      " AND NT0.D_E_L_E_T_ = ' ' " + CRLF

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)

lRet := (cQueryRes)->(EOF())

(cQueryRes)->(dbCloseArea())
DbSelectArea('NVE')

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070AtvCnt()
Rotina para verificar se contrato incluido atraves da tela
caso e alertar seu status para "Ativo" no commit do model.


@Return  lRet		Retorna .T.

@author Luciano Pereira dos Santos
@since 30/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function J070AtvCnt()
Local lRet		:= .T.
Local aArea	:= GetArea()
Local nI		:= 0

If !IsInCallStack("JURA096")

	DbSelectArea('NT0')
	NT0->(DbSetOrder(1))

	For nI := 1 to Len(_aCnt070)
		If _aCnt070[nI][3]
			If NT0->(DBSeek(xFilial("NT0")+ _aCnt070[nI][2] ))
				RecLock("NT0", .F.)
				NT0->NT0_ATIVO := "1"
				NT0->NT0_DTENC := CToD('  /  /  ')
				NT0->(MsUnlock())
				NT0->(DbCommit())
				//Grava na fila de sincronização
				If lJ170GRAVA
					J170GRAVA("NT0", xFilial("NT0") + NT0->NT0_COD, "4")
				EndIf
			EndIf
		EndIf
	Next nI

	NT0->(DbCloseArea())

EndIf

RestArea(aArea)

Return lRet




Static Function J070VldPerc(oModel, cCpoMarca, cCpoTipo, cCpoTipoD, cCpoPerc, cCpoPart)
Local cMsg      := ""
Local nQdtLinha := 0
Local nLinha    := 0
Local aParticip := {}
Local nPercent  := 0
Local nAtOld    := oModel:nLine
Local lRet      := .T.
Local cIncSocio := ""
Local cSocio    := ""

  nQdtLinha := oModel:GetQtdLine()
	if nQdtLinha > 0
		cMsg := STR0036 +CRLF
		For nLinha := 1 to nQdtLinha
			oModel:GoLine(nLinha)
			if !oModel:IsDeleted()
				cIncSocio := JurGetDados('NRI',1,xFilial('NRI')+ FwFldGet(cCpoTipo,nLinha), 'NRI_INCSOC' )
		    If cIncSocio == '1'
		    	cSocio := JurGetDados('NUR',1,xFilial('NUR')+ FwFldGet(cCpoPart,nLinha), 'NUR_SOCIO' )
					IF cSocio <> '1'
						lRet := .F.
						if at( allTrim( FwFldGet(cCpoTipo,nLinha) ) , cMsg ) == 0
							cMsg +=  allTrim( FwFldGet(cCpoTipo,nLinha) + " - " + FwFldGet(cCpoTipoD,nLinha) ) + ". "+CRLF
						EndIf
					EndIF
		    EndIf
		  EndIf
		Next
	EndIf

	if nQdtLinha > 0 .and. lRet
		For nLinha := 1 to nQdtLinha
			oModel:GoLine( nLinha )
			if !Empty(FwFldGet(cCpoTipo,nLinha))
				nPos := aScan( aParticip, { |aX| aX[1] == FwFldGet(cCpoMarca,nLinha) .And. aX[2] == FwFldGet(cCpoTipo,nLinha)} )

				if  !oModel:IsDeleted()
					If nPos > 0
						aParticip[nPos][3] := aParticip[nPos][3] + FwFldGet(cCpoPerc,nLinha)
					Else
						aAdd( aParticip,  { FwFldGet(cCpoMarca, nLinha), allTrim( FwFldGet(cCpoTipo,nLinha) ) , FwFldGet(cCpoPerc,nLinha), allTrim( FwFldGet(cCpoTipoD,nLinha) )  } )
					EndIf
				EndIf
			EndIF
		Next
	  cMsg := STR0037 + CRLF
		nQdtLinha := len(aParticip)
		if nQdtLinha > 0
			For nLinha := 1 to  nQdtLinha
				nPercent := JurGetDados('NRI',1,xFilial('NRI')+ aParticip[nLinha][2], 'NRI_SOMAOR' )
				If nPercent > 0
					IF nPercent <> aParticip[nLinha][3]
						lRet := .F.
						cMsg +=  aParticip[nLinha][2] + " - " + aParticip[nLinha][4] + " -> "+ AllTrim(str(nPercent)) + "%. "  +CRLF
					EndIF
				EndIf
			Next
		EndIf
	EndIf
	oModel:GoLine( nAtOld )

	cMsg :=	IIF(lRet, "", cMsg)

Return cMsg

Static Function J070VldMarc(oModelNVF)
Local cRet := ""
Local nLine, nI, nJ
Local nQtdNVF  := oModelNVF:GetQtdLine()
Local aPeriodo := {}
Local aTipos   := {}
Local aAux     := {}
Local aRet     := {}
Local nAtual   := 0
Local nQtdPerio, nQtdTipos

	nLinha := oModelNVF:nLine
	If oModelNVF:IsUpdated()
	  For nI := 1 to nQtdNVF
			oModelNVF:GoLine(nI)
			If !oModelNVF:IsDeleted()
				nAtual += 1
				aAdd(aPeriodo, { FwfldGet("NVF_AMINI"), FwfldGet("NVF_AMFIM"), FwFldGet("NVF_CPART"), FwFldGet("NVF_CTIPO"), FwFldGet("NVF_PERC"), FwFldGet("NVF_DTIPO") } )
				If aScan( aTipos, { |aX| aX[1] == aPeriodo[nAtual][TIPO]} ) == 0
					aAdd(aTipos, { aPeriodo[nAtual][TIPO], AllTrim(aPeriodo[nAtual][DTIPO]) })
				EndIf
			EndIf
		Next
	EndIf
	oModelNVF:GoLine(nLinha)

	nQtdTipos := LEN(aTipos)
	nQtdPerio := LEN(aPeriodo)
	For nI := 1 to nQtdTipos

		aAux := {}
		For nJ := 1 to nQtdPerio
			If aPeriodo[nJ][4] == aTipos[nI][1]
				aAdd(aAux, aPeriodo[nJ])
			EndIF
		Next

		aRet := J070VldTp(aAux, aTipos[nI][1], aTipos[nI][2])
		If !aRet[1]
			cRet := aRet[2]
			Exit
		EndIf

	Next

Return cRet

Static Function J070VldTp(aPeriodo, cTipo, cDTipo)
Local lRet := .T.
Local cRet := ""
Local aAux := {}
Local cAMMenor, cAMMaior
Local nI, nJ
Local nPercNRI := 0

Default aPeriodo := {}
Default cTipo    := ""
Default cDTipo   := ""

	aAux := aClone(aPeriodo)

	aSort( aAux,,, { |aX,aY| aX[1] < aY[1] } )
	cAMMenor := aAux[1][1]
	aSort( aAux,,, { |aX,aY| aX[2] > aY[2] } )
	cAMMaior := aAux[1][2]

	aAux := J070GetDts(cAMMenor, cAMMaior, cTipo)

	nPercNRI := JurGetDados('NRI', 1, xFilial('NRI')+ cTipo, 'NRI_SOMAOR')
	For nI := 1 to LEN(aAux)

		For nJ := 1 to LEN(aPeriodo)
			If  ( aPeriodo[nJ][TIPO] == aAux[nI][2] ) .And. ;
					( (aPeriodo[nJ][AMINI] <= aAux[nI][ANOMES] .And. aPeriodo[nJ][AMFIM] >= aAux[nI][ANOMES]) .Or. ;
					  (aPeriodo[nJ][AMINI] <= aAux[nI][ANOMES] .And. Empty(aPeriodo[nJ][AMFIM])) )
				aAux[nI][PERC] += aPeriodo[nJ][PERCENT]
				aAux[nI][OK] := .T.
			EndIF
		Next

		If aAux[nI][OK]
			If (nPercNRI == 0 .and. aAux[nI][PERC] > 100) .Or. (nPercNRI <> 0 .And. aAux[nI][PERC] <> nPercNRI)
				lRet := .F.
				cRet := CRLF + STR0037 + CRLF + Transform(aAux[nI][ANOMES],"9999-99") + " |  " + ;
								cTipo + " - " + cDTipo + " -> "+ AllTrim(str(aAux[nI][PERC])) + "%. " +CRLF
				Exit
			EndIF
		EndIF

	Next

Return {lRet, cRet}

Static Function J070GetDts(cAMMenor, cAMMaior, cTipo)
Local aRet     := {}
Local cAMAtual := cAMMenor
Local nMonth   := 0

Default cTipo := ""

	aAdd(aRet, {cAMAtual,cTipo,0, .F.})
	While SToD(cAMAtual+"01") < SToD(cAMMaior+"01")

		nMonth := Month(SToD(cAMAtual+"01"))
		nYear  := Year(SToD(cAMAtual+"01"))
		If nMonth == 12
			nMonth := 1
			nYear += 1
		Else
			nMonth += 1
		EndIf
		cAMAtual := StrZero(nYear, 4) + StrZero(nMonth,2)

		aAdd(aRet, {cAMAtual,cTipo,0, .F.})

	End

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70AltCas
Verifica alteracao dos campos que afetam a geracao das pre-faturas

@author Daniel Magalhaes
@since 25/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70AltCas(oModel)
Local aArea   := GetArea()
Local aAux    := {}
Local cCpos   := "NVE_PESO,NVE_TPHORA,NVE_VLHORA,NVE_CTABH,NVE_CTABS,NVE_CESCRI,NVE_DESPAD,NVE_CIDIO,NVE_ENCHON,NVE_ENCDES,NVE_ENCTAB,NVE_LANTS,NVE_LANDSP,NVE_LANTAB"
Local cGrids  := "NUTDETAIL,NUUDETAIL"
Local nFor    := 0
Local nForMdl := 0
Local nQtdMdl := 0
Local cCodCli := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
Local cCodLoj := oModel:GetValue("NVEMASTER","NVE_LCLIEN")
Local cCodCas := oModel:GetValue("NVEMASTER","NVE_NUMCAS")
Local lRet    := .F.
Local oMdlAux

NVE->(DbSetOrder(1))
If NVE->(DbSeek( xFilial("NVE")+cCodCli+cCodLoj+cCodCas ))

	aAux := StrTokArr(cCpos,",")

	For nFor := 1 To Len(aAux)

		If lRet := oModel:IsFieldUpdated( "NVEMASTER", aAux[nFor] ) //!( oModel:GetValue("NVEMASTER",aAux[nFor]) == &("NVE->"+aAux[nFor]) )
			Exit
		EndIf

	Next nFor

	If !lRet
		aAux := StrTokArr(cGrids,",")

		For nFor := 1 To Len(aAux)
			oMdlAux := oModel:GetModel(aAux[nFor])

			nQtdMdl := oMdlAux:GetQtdLine()

			For nForMdl := 1 To nQtdMdl
				oMdlAux:goLine(nForMdl)

				If oMdlAux:IsDeleted() .Or. oMdlAux:IsUpdated() .Or. (oMdlAux:IsInserted() .And. !JMdlNewLine(oMdlAux))
					lRet := .T.
					Exit
				EndIf

			Next nForMdl

		Next nFor

	EndIf

EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070VldAnd
Função para quando os parametros MV_JCASO1 for 2 e o MV_JCASO3 for .T.,
validar ao reabrir o caso se ja existe outro caso em andamento, se sim,
então nao permitir reabrir.

@author Felipe Bonvicini Conti
@since 07/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070VldAnd(oModel)
Local lRet         := .T.
Local cNumCaso     := SuperGetMV('MV_JCASO1',,'1') // 1 = Depende do Cliente; 2 = Independente de Cliente
Local lPreservCaso := (cNumCaso == "2") .And. SuperGetMV('MV_JCASO3',,.F.) // .T./.F. = Preserva ou não o número do Caso de Origem quando for Independente de Cliente.
Local cQuery       := ""
Local aSQL         := {}
Local nQtd, nI, cMsg := ""

	If lPreservCaso .And. oModel:GetOperation() == OP_ALTERAR
		cSituac := oModel:GetValue("NVEMASTER","NVE_SITUAC")
		If cSituac == "1" .And. NVE->NVE_SITUAC == "2" // Esta reabrindo o caso!

			cQuery := " SELECT NVE_CCLIEN, NVE_LCLIEN " + CRLF
			cQuery +=   " FROM " + RetSqlName("NVE") + " NVE (nolock) " + CRLF
			cQuery +=  " WHERE NVE_FILIAL = '" + xFilial("NVE") +"' "+CRLF
			cQuery +=    " AND NVE_SITUAC = '1' "+CRLF
			cQuery +=    " AND NVE_NUMCAS = '"+oModel:GetValue("NVEMASTER","NVE_NUMCAS")+"' "+CRLF
			cQuery +=    " AND D_E_L_E_T_ = ' ' "+CRLF

			aSQL := JurSQL(cQuery, {"NVE_CCLIEN", "NVE_LCLIEN"})

			If !Empty(aSQL) .And. (nQtd := Len(aSQL)) > 0
				lRet := .F.
				cMsg := STR0105 + CRLF
				For nI := 1 to nQtd
					cMsg += STR0106 + aSQL[nI][1] + " / " + STR0107 + aSQL[nI][2] + CRLF // "Cliente: " e "Loja: "
				Next
				JurMsgErro(cMsg) // "Este caso não pode ser reaberto pois já existe outro caso com o mesma numeração em andamento. Verifique!"
			EndIf

		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070NoRev
Exibe os casos que foram remanejados e nao estao revisados

@author Daniel Magalhaes
@since 09/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070NoRev()
Local nI         := 0
Local nAt        := 0
Local cTrab      := "NVE"
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aCodMot    := {}
Local cRotina    := "" //'MotEnc'
Local aFields    := {}
Local oBrw
Local oColumn
Local oDlg
Local oTela
Local oPnlBrw
Local oPnlRoda
Local oBtnOk
Local oBtnCancel

	Define MsDialog oDlg FROM 0, 0 To 400, 600 Title STR0110 Pixel /*style DS_MODALFRAME*/ //"Casos remanejados e não revisados"

	oTela     := FWFormContainer():New(oDlg)
	cIdBrowse := oTela:CreateHorizontalBox(84)
	cIdRodape := oTela:CreateHorizontalBox(16)
	oTela:Activate( oDlg, .F. )
	oPnlBrw   := oTela:GeTPanel( cIdBrowse )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrw DATA TABLE ALIAS cTrab NO LOCATE Of oPnlBrw

	oBrw:SetFilterDefault("NVE_REVISA == '2'")

	aStru := ( cTrab )->( dbStruct())
	For nI := 1 To Len(aStru)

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

		aAux := AvSX3( aStru[nI][1] )
		aAdd( aFields, {aStru[nI][1], ; // X3_CAMPO
		                RetTitle(aStru[nI][1]), ; // X3_TITULO
		                aAux[2], ; // X3_TIPO
		                aAux[3], ; // X3_TAMANHO
		                aAux[4], ; // X3_DECIMAL
		                aAux[7]  ; // X3_PICTURE
		                } )

	Next

	oBrw:SetFieldFilter(aFields)
	oBrw:SetUseFilter(1)

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrw
	Next

	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrw

	//Botão Ok
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnOk  Prompt STR0004 ; //'Alterar'
	Size 25 , 12 Of oPnlRoda Pixel Action (JA070ALT( (cTrab)->NVE_CCLIEN, (cTrab)->NVE_LCLIEN, (cTrab)->NVE_NUMCAS ), oBrw:Refresh(.T.))

	//Botão Cancelar
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnCancel Prompt STR0111; //'Sair'
	Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() )
	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J070PosRev
Função utilizada para buscar os valores de revisao do caso.

@author Felipe Bonvicini Conti
@since 11/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070PosRev(cCampo, cClien, cLoja, cCaso)
Local cRet := ""

	If !Empty(cCampo) .And. !Empty(cClien) .And. !Empty(cLoja) .And. !Empty(cCaso)
		cRet := JurGetDados('NVE',1,XFILIAL('NVE')+cClien+cLoja+cCaso, cCampo)
	EndIf

Return cRet

Function JA070MsgRun(lMsRun)
	__InMsgRun := lMsRun
Return nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J70ValNeg
Função utilizada para validação quando a regra for do tipo FIXO
e o valor ajustado (Vlr ajuste) for negativo

@author Rafael Rezende Costa
@since 25/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70ValNeg(cCampo)
Local lRet := .T.
Local oModel
Local oModelXXX
local cTab    			:= ''


	oModel 	:= FWModelActive()

	If !Empty(cCampo)
		cCampo := Iif( VALTYPE(cCampo) != 'C', ALLTRIM(STR(cCampo)),ALLTRIM(cCampo))
	EndIf

	If !Empty(cCampo).And.Len(cCampo)> 3 .And. oModel != NIL

		cTab := LEFT(cCampo,3)
			If !Empty(cTab)
				oModelXXX  :=  oModel:GetModel(cTab+'DETAIL')			// GRID CORRESPONDENTE PARA VERICAÇÃO DE ACORDO COM O PARAMETRO

					Do Case

						Case (oModelXXX:GetValue(cTab+"_VALOR2") < 0) .And.(oModelXXX:GetValue(cTab+"_REGRA") == '3')
							lRet := .F.
							JurMsgErro(i18N(STR0113+'#1'+STR0114,{Alltrim(RetTitle(cCampo))}  ))				// "Para o tipo de Regra 'Fixo', o valor ajustado ("+ cCampo +") deverá ser positivo !"

						Case (oModelXXX:GetValue(cTab+"_VALOR2") < 0) .And.( (oModelXXX:GetValue(cTab+"_REGRA") != '3').Or.(oModelXXX:GetValue(cTab+"_REGRA") != '4'))

							If (J70VLRAJUST(cTab,oModel) < 0 )
								lRet := .F.
								JurMsgErro(i18N(STR0115+'#1'+STR0117+'#3'+ STR0118,{Alltrim(RetTitle(cCampo)), RetTitle(LEFT(cCampo,Len(cCampo)-1)+'1'),RetTitle(LEFT(cCampo,Len(cCampo)-1)+'3')  } ))
								//*	STR0115 -> "Favor verificar o valor preenchido no campo "  	STR0117 -> ", pois o valor do campo "	STR0118 -> " será negativo !"	*/
							EndIf

						Otherwise
							lRet := .T.
					EndCase
			EndIF
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70CodCat
Função utilizada para validação do campo de codigo de categoria.

@author Rafael Rezende Costa
@since 12/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70CodCat(cTab)
Local lRet 				:= .T.
Local oModel 			:= FWModelActive()
Local cCampo 	    := ''
Local oModelXXX

Default cTab := ""
cTab := Alltrim(cTab)

	Do Case

		Case ( __READVAR $ 'M->NV2_REGRA')
			oModelXXX	:= oModel:GetModel("NV2DETAIL")

			If (oModelXXX:GetValue("NV2_REGRA") == '4')
				oModelXXX:Activate()

				If !(oModel:ClearField(oModelXXX:getId(), "NV2_VALOR2"))   							// Limpa o conteudo do campo VlrAjuste NV2_Valor2
					lRet := .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV2_VALOR2')))
				EndIF

				If LEN(cTab) > 4.And. Empty(oModelXXX:GetValue(cCampo))   									// Se a quantidade de caracteres do parametro for maior que 4, significa que é o nome do campo para verificação
					lRet	:= .F.
					JurMsgErro( i18N(STR0119 + '#1' + " !",{Alltrim(RetTitle(cCampo))}))		//"Favor preencher o campo " + '#1' + " !",{Alltrim(RetTitle(cCampo))}
				EndIF

			Else
				IF !(oModel:ClearField(oModelXXX:getId(), "NV2_CCAT" ))  									//Limpa o codigo de categoria
					lRet	:= .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV2_CCAT')))
				EndIf

				If !(oModel:ClearField(oModelXXX:getId(), "NV2_DCAT" ))									// Limpa a descrição de categoria
					lRet	:= .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV2_DCAT')))
				EndIf
			END

		Case ( __READVAR $ 'M->NV0_REGRA')
			oModelXXX	:= oModel:GetModel("NV0DETAIL")

			If (oModelXXX:GetValue("NV0_REGRA") == '4')
				oModelXXX:Activate()

				If !(oModel:ClearField(oModelXXX:getId(), "NV0_VALOR2"))								// Limpa o conteundo do campo VlrAjuste NV0_Valor2
					lRet := .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV0_VALOR2')))
				EndIF
				
				If !(oModel:ClearField(oModelXXX:getId(), "NV0_VALOR3"))								// Limpa o conteundo do campo VlrAjustado NV0_Valor3
					lRet := .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV0_VALOR3')))
				EndIF

				If LEN(cTab) > 4.And. Empty(oModelXXX:GetValue(cCampo))									// OBS: Se a quantidade de caracteres do parametro for maior que 4, significa que é o nome do camp para verificação
					lRet	:= .F.
					JurMsgErro( i18N(STR0119 + '#1' + " !",{Alltrim(RetTitle(cCampo))}) )   //"Favor preencher o campo " + '#1' + " !",{Alltrim(RetTitle(cCampo))}
				EndIF

			Else
				IF !(oModel:ClearField(oModelXXX:getId(),"NV0_CCAT"))
					lRet	:= .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV0_CCAT')))
				EndIF

				If !(oModel:ClearField(oModelXXX:getId(),"NV0_DCAT"))
					lRet	:= .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV0_DCAT')))
				EndIF
				
			END

		Otherwise

			Iif(!Empty(cTab)  ,cCampo	:= Alltrim(cTab)  ,cCampo := '')
			Iif(!Empty(cCampo),cTab    := LEFT(cCampo,3) ,cTab := '')

			oModelXXX  :=  oModel:GetModel(cTab+'DETAIL')

			If (oModelXXX:GetValue(cTab+"_REGRA") == '4')

				If !(oModel:ClearField(oModelXXX:getId(), "NV0_VALOR2"))								// Limpa o conteundo do campo VlrAjuste NV0_Valor2
					lRet := .F.
					JurMsgErro(STR0121 + Iif(cTab == 'NV0', Alltrim(RetTitle('NV0_VALOR2')),Alltrim(RetTitle('NV2_VALOR2'))))
				EndIF

				If (Empty(oModelXXX:GetValue(cCampo)))
					lRet	:= .F.
					JurMsgErro( i18N(STR0119 + '#1' + " !",{Alltrim(RetTitle(cCampo))}) )   //"Favor preencher o campo " + '#1' + " !",{Alltrim(RetTitle(cCampo))}
				EndIF

			Else
				IF !(oModel:ClearField(oModelXXX:getId(), Iif(cTab == 'NV0',"NV0_CCAT","NV2_CCAT")))
					lRet	:= .F.
					JurMsgErro(STR0121 + Iif(cTab == 'NV0', Alltrim(RetTitle("NV0_CCAT")), Alltrim(RetTitle("NV2_CCAT"))))
				EndIF

				If !(oModel:ClearField(oModelXXX:getId(), Iif(cTab == 'NV0',"NV0_DCAT","NV2_DCAT")))
					lRet	:= .F.
					JurMsgErro(STR0121 +Iif(cTab == 'NV0', Alltrim(RetTitle("NV0_DCAT")), Alltrim(RetTitle("NV2_DCAT"))))
				EndIF
			END

	End Case

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70GridIsUpd
Função utilizada para validar se os campos sofreram alteração.


@author Cristina Cintra Santos
@since 19/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70GridIsUpd(oGrid, aCampos)
Local lRet := .F.
Local nI, nQtd

Default oGrid   := Nil
Default aCampos := {}

	nQtd := Len(aCampos)
	For nI := 1 to nQtd
		If oGrid:IsFieldUpdated(aCampos[nI])
			lRet := .T.
			Exit
		EndIf
	Next

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J070VLTLot
Função utilizada para validar se o caso tem lançamento tabelado em lote.


@author Luciano Pereira dos Santos
@since 19/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070VLTLot(oModel) 
Local lRet    := .T.
Local cSQL    := ""
Local aArea   := GetArea()
Local cClient := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
Local cLoja   := oModel:GetValue("NVEMASTER","NVE_LCLIEN")
Local cCaso   := oModel:GetValue("NVEMASTER","NVE_NUMCAS")

cSQL := "SELECT NWM.R_E_C_N_O_ RECNO " + CRLF
cSQL +=    " FROM " + RetSqlName("NWM") + " NWM  " + CRLF
cSQL +=    " INNER JOIN " + RetSqlName("NWN") + " NWN  " + CRLF
cSQL +=           " ON NWM.NWM_COD = NWN.NWN_CLOTE " + CRLF
cSQL +=           " AND NWN.NWN_FILIAL = '"+xFilial("NWN")+"' " + CRLF
cSQL +=           " AND NWN.NWN_CCASO  = '"+cCaso+"' " + CRLF
cSQL +=           " AND NWN.D_E_L_E_T_ = ' ' " + CRLF
cSQL +=    " WHERE NWM.NWM_FILIAL = '"+xFilial("NWM")+"' " + CRLF
cSQL +=      " AND NWM.NWM_CCLIEN = '"+cClient+"' " + CRLF
cSQL +=      " AND NWM.NWM_CLOJA  = '"+cLoja+"' " + CRLF
cSQL +=      " AND NWM.D_E_L_E_T_ = ' ' " + CRLF

lRet := Empty(JurSQL(cSQL, {"RECNO"}))

RestArea(aArea)
 	
Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VNVE()
Visualização ou Alteração do caso com base em tabela temporária.
Usado no botão Casos sem Contrato (JA070NOCONT).

@Params  TABNoCnt	Tabela temporária
@Params  nModo		Alteração (4) ou Visualização (1)	 

@author Cristina Cintra
@since 09/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Function JA070VNVE( TABNoCnt, nModo )
Local aArea    := GetArea()
Local aAreaNVE := NVE->( GetArea() )
Local cRotina  := 'JURA070'
Local cMsg     := STR0007
Local cMsgErro := STR0131 //"Caso não encontrado!" 
Local lOk      := .T.

Default nModo := 1 //Visualizar 

Private cCadastro := STR0007 //"Caso"

NVE->( dbSetOrder( 1 ) )

If NVE->( dbSeek( (TABNoCnt)->(NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS)) )
	If nModo == 1 
		MsgRun(STR0088, cMsg,{|| FWExecView(STR0002, cRotina, 1,, { || lOk := .T.} ) }) //Carregando...
	ElseIf nModo == 4
		MsgRun(STR0088, cMsg,{|| FWExecView(STR0087, cRotina, 4,, { || lOk := .T.} ) }) //Carregando...
	EndIf
Else
	JurMsgErro( cMsgErro )
EndIf


RestArea( aAreaNVE )
RestArea( aArea )

Return NIL   

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070QRY()
Função para retornar a query que será utilizada na montagem e validação 
da tela Casos sem contratos

@Params  lSemCon	Casos cobráveis sem contrato vinculado 	
@Params  lCobHora	Caso que permite faturamento de TS, sem vínculo a contrato que cobre hora
@Params  lCobDesp	Caso que permite faturamento de Despesa, sem vínculo a contrato que cobre despesa
@Params  lCobTab	Caso que permite faturamento de Tabelado, sem vínculo a contrato que cobre tabelado
@Params  oGetGrup	Objeto com Grupo (filtro da tela)
@Params  oGetClie	Objeto com o Cliente (filtro da tela)
@Params  oGetLoja	Objeto com a Loja (filtro da tela)
@Params  cRecno		R_E_C_N_O_ do Caso em edição, para validar se após a alteração, deverá ser removido da tabela temporária 

@author Cristina Cintra
@since 06/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070QRY( lSemCon, lCobHora, lCobDesp, lCobTab, oGetGrup, oGetClie, oGetLoja, cRecno ,cCamposQry) 
Local cQuery := ""

	If lSemCon
		//Casos cobravéis sem contrato vinculado
		cQuery += " SELECT A1_NOME NVE_DCLIEN, "+cCamposQry+", '"+StrTran(STR0125,",","-")+"' "+STR0129+" "  +CRLF   //Status 
		cQuery += " , NVE.R_E_C_N_O_, NVE.D_E_L_E_T_ " 
		
		cQuery += " FROM "+RetSqlName("NVE")+" NVE, " + RetSqlName("SA1")+" SA1 " +CRLF 
		cQuery += " WHERE NVE_COBRAV = '1' " +CRLF
		cQuery += " AND NVE_CCLIEN = A1_COD AND NVE_LCLIEN = A1_LOJA "
		If !Empty(oGetGrup:Valor)
			cQuery += " AND NVE.NVE_CGRPCL = '"+oGetGrup:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetClie:Valor)
			cQuery += " AND NVE.NVE_CCLIEN = '"+oGetClie:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetLoja:Valor)
			cQuery += " AND NVE.NVE_LCLIEN = '"+oGetLoja:Valor+"' " +CRLF	
		EndIf
		cQuery += " AND NOT EXISTS (SELECT * " +CRLF  
		cQuery += " FROM "+RetSqlName("NUT")+" NUT " +CRLF   		
		cQuery += " WHERE NUT_CCLIEN = NVE_CCLIEN " +CRLF  
		cQuery += " AND NUT_CLOJA  = NVE_LCLIEN " +CRLF   
		cQuery += " AND NUT_CCASO  = NVE_NUMCAS " +CRLF  
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
		cQuery += " AND NUT.D_E_L_E_T_ = '') " +CRLF
		cQuery += " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' " +CRLF
		cQuery += " AND NVE.D_E_L_E_T_ = ''  " +CRLF  
		cQuery += " AND SA1.D_E_L_E_T_ = ''  " +CRLF
		   
		If !Empty(cRecno)
			cQuery += " AND NVE.R_E_C_N_O_ = '"+cRecno+"' " +CRLF	
		EndIf
		
		If lCobHora .Or. lCobDesp .Or. lCobTab 
			cQuery += " UNION " +CRLF
		EndIf
	EndIf
	
	If lCobHora	
		//Caso por hora, mas com o contrato com honorarios diferente de por hora
		cQuery += " SELECT A1_NOME NVE_DCLIEN, "+cCamposQry+", '"+StrTran(STR0126,","," -")+"' "+STR0129+" "  +CRLF  //Status 
		cQuery += " , NVE.R_E_C_N_O_, NVE.D_E_L_E_T_ " 
		
		cQuery += " FROM "+RetSqlName("NVE")+" NVE, " + RetSqlName("SA1")+" SA1 " +CRLF
		cQuery += " WHERE NVE_LANTS = '1' " +CRLF
		cQuery += " AND NVE_ENCHON = '2' " +CRLF
		cQuery += " AND NVE_COBRAV = '1' " +CRLF
		cQuery += " AND NVE_CCLIEN = A1_COD AND NVE_LCLIEN = A1_LOJA "
		
		If !Empty(oGetGrup:Valor)
			cQuery += " AND NVE.NVE_CGRPCL = '"+oGetGrup:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetClie:Valor)
			cQuery += " AND NVE.NVE_CCLIEN = '"+oGetClie:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetLoja:Valor)
			cQuery += " AND NVE.NVE_LCLIEN = '"+oGetLoja:Valor+"' " +CRLF	
		EndIf
		cQuery += " AND NOT EXISTS ( SELECT * " +CRLF
		cQuery += " FROM "+RetSqlName("NUT")+" NUT, "+RetSqlName("NT0")+" NT0, "+RetSqlName("NRA")+" NRA" +CRLF    //Status
		cQuery += " WHERE NUT.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NT0.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NRA.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NT0.NT0_FILIAL = '" + xFilial("NT0") + "' " +CRLF
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
		cQuery += " AND NRA.NRA_FILIAL = '" + xFilial("NRA") + "' " +CRLF
		cQuery += " AND NUT.NUT_CCONTR = NT0.NT0_COD " +CRLF
		cQuery += " AND NUT.NUT_CCLIEN = NVE.NVE_CCLIEN " +CRLF
		cQuery += " AND NUT.NUT_CLOJA  = NVE.NVE_LCLIEN " +CRLF
		cQuery += " AND NUT.NUT_CCASO  = NVE.NVE_NUMCAS " +CRLF
		cQuery += " AND NRA.NRA_COD    = NT0.NT0_CTPHON  " +CRLF
		cQuery += " AND NRA.NRA_COBRAH = '1' " +CRLF
		cQuery += " ) " +CRLF
		cQuery += " AND EXISTS (SELECT * " +CRLF  
		cQuery += " FROM "+RetSqlName("NUT")+" NUT " +CRLF   		
		cQuery += " WHERE NUT_CCLIEN = NVE_CCLIEN " +CRLF  
		cQuery += " AND NUT_CLOJA  = NVE_LCLIEN " +CRLF   
		cQuery += " AND NUT_CCASO  = NVE_NUMCAS " +CRLF  
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
		cQuery += " AND NUT.D_E_L_E_T_ = '') " +CRLF
		cQuery += " AND NVE.NVE_FILIAL = '" + xFilial("NRA") + "' " +CRLF
		cQuery += " AND NVE.D_E_L_E_T_ = '' " +CRLF 
		cQuery += " AND SA1.D_E_L_E_T_ = ''  " +CRLF
		
		If !Empty(cRecno)
			cQuery += " AND NVE.R_E_C_N_O_ = '"+cRecno+"' " +CRLF	
		EndIf
	
		If lCobDesp .Or. lCobTab
			cQuery += " UNION " +CRLF
		EndIf
	EndIf
	
	If lCobDesp  
	  //Caso com Despesa, verifica se está vinculado a algum contrato que cobre Despesas 
		cQuery += " SELECT A1_NOME NVE_DCLIEN, "+cCamposQry+", '"+StrTran(STR0127,","," -")+"' "+STR0129+" "  +CRLF //Status  
		cQuery += " , NVE.R_E_C_N_O_, NVE.D_E_L_E_T_ " 
		
		cQuery += " FROM "+RetSqlName("NVE")+" NVE, " + RetSqlName("SA1")+" SA1 " +CRLF
		cQuery += " WHERE NVE_LANDSP = '1' " +CRLF
		cQuery += " AND NVE_ENCDES = '2' " +CRLF
		cQuery += " AND NVE_COBRAV = '1' " +CRLF
		cQuery += " AND NVE_CCLIEN = A1_COD AND NVE_LCLIEN = A1_LOJA "
		
		If !Empty(oGetGrup:Valor)
			cQuery += " AND NVE.NVE_CGRPCL = '"+oGetGrup:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetClie:Valor)
			cQuery += " AND NVE.NVE_CCLIEN = '"+oGetClie:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetLoja:Valor)
			cQuery += " AND NVE.NVE_LCLIEN = '"+oGetLoja:Valor+"' " +CRLF	
		EndIf
		cQuery += " AND NOT EXISTS ( SELECT * " +CRLF
		cQuery += " FROM "+RetSqlName("NUT")+" NUT, "+RetSqlName("NT0")+" NT0 " +CRLF
		cQuery += " WHERE NUT.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NT0.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NT0.NT0_FILIAL = '" + xFilial("NT0") + "' " +CRLF
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF				  
		cQuery += " AND NUT.NUT_CCONTR = NT0.NT0_COD" +CRLF
		cQuery += " AND NT0_DESPES     = '1' " +CRLF
		cQuery += " AND NUT.NUT_CCLIEN = NVE.NVE_CCLIEN " +CRLF
		cQuery += " AND NUT.NUT_CLOJA  = NVE.NVE_LCLIEN " +CRLF
		cQuery += " AND NUT.NUT_CCASO  = NVE.NVE_NUMCAS " +CRLF
		cQuery += " ) " +CRLF
		cQuery += " AND EXISTS (SELECT * " +CRLF  
		cQuery += " FROM "+RetSqlName("NUT")+" NUT " +CRLF   		
		cQuery += " WHERE NUT_CCLIEN = NVE_CCLIEN " +CRLF  
		cQuery += " AND NUT_CLOJA  = NVE_LCLIEN " +CRLF   
		cQuery += " AND NUT_CCASO  = NVE_NUMCAS " +CRLF  
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
		cQuery += " AND NUT.D_E_L_E_T_ = '') " +CRLF
		cQuery += " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' " +CRLF 
		cQuery += " AND NVE.D_E_L_E_T_ = '' " +CRLF 
		
		If !Empty(cRecno)
			cQuery += " AND NVE.R_E_C_N_O_ = '"+cRecno+"' " +CRLF	
		EndIf
		
		If lCobTab
			cQuery += " UNION " +CRLF
		EndIf
	EndIf
	
	If lCobTab	 
	  //Caso Tabelados, verifica se está vinculado a algum contrato que cobre Tabelado.		 
		cQuery += " SELECT A1_NOME NVE_DCLIEN, "+cCamposQry+", '"+StrTran(STR0128,","," -")+"' "+STR0129+" "  +CRLF //Status 
		cQuery += " , NVE.R_E_C_N_O_, NVE.D_E_L_E_T_ " 
		
		cQuery += " FROM "+RetSqlName("NVE")+" NVE, " + RetSqlName("SA1")+" SA1 " +CRLF
		cQuery += " WHERE NVE_LANTAB = '1' " +CRLF
		cQuery += " AND NVE_ENCTAB = '2' " +CRLF
		cQuery += " AND NVE_COBRAV = '1' " +CRLF
		cQuery += " AND NVE_CCLIEN = A1_COD AND NVE_LCLIEN = A1_LOJA "
		
		If !Empty(oGetGrup:Valor)
			cQuery += " AND NVE.NVE_CGRPCL = '"+oGetGrup:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetClie:Valor)
			cQuery += " AND NVE.NVE_CCLIEN = '"+oGetClie:Valor+"' " +CRLF	
		EndIf
		If !Empty(oGetLoja:Valor)
			cQuery += " AND NVE.NVE_LCLIEN = '"+oGetLoja:Valor+"' " +CRLF	
		EndIf
		cQuery += " AND NOT EXISTS ( SELECT * " +CRLF
		cQuery += " FROM "+RetSqlName("NUT")+" NUT, "+RetSqlName("NT0")+" NT0 " +CRLF
		cQuery += " WHERE NUT.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NT0.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND NT0.NT0_FILIAL = '" + xFilial("NT0") + "' " +CRLF
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
		cQuery += " AND NUT.NUT_CCONTR = NT0.NT0_COD " +CRLF
		cQuery += " AND NT0_SERTAB = '1' " +CRLF
		cQuery += " AND NUT.NUT_CCLIEN = NVE.NVE_CCLIEN " +CRLF
		cQuery += " AND NUT.NUT_CLOJA  = NVE.NVE_LCLIEN " +CRLF
		cQuery += " AND NUT.NUT_CCASO  = NVE.NVE_NUMCAS " +CRLF
		cQuery += " ) " +CRLF
		cQuery += " AND EXISTS (SELECT * " +CRLF  
		cQuery += " FROM "+RetSqlName("NUT")+" NUT " +CRLF   		
		cQuery += " WHERE NUT_CCLIEN = NVE_CCLIEN " +CRLF  
		cQuery += " AND NUT_CLOJA  = NVE_LCLIEN " +CRLF   
		cQuery += " AND NUT_CCASO  = NVE_NUMCAS " +CRLF  
		cQuery += " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
		cQuery += " AND NUT.D_E_L_E_T_ = '') " +CRLF
		cQuery += " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' " +CRLF
		cQuery += " AND NVE.D_E_L_E_T_ = '' " +CRLF
		cQuery += " AND SA1.D_E_L_E_T_ = ''  " +CRLF
		
		If !Empty(cRecno)
			cQuery += " AND NVE.R_E_C_N_O_ = '"+cRecno+"' " +CRLF	
		EndIf
	EndIf   
	
Return cQuery


//-------------------------------------------------------------------
/*/{Protheus.doc} JA070ATU(oBrwNCnt, TABNoCnt, oBrwNCnt)
Atualiza a tela de Casos sem Contratos ao acionar o botão Atualizar. 	 


@author Luciano Pereira dos Santos 
@since 20/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
//-------------------------------------------------------------------
Function JA070ATU()

MsgRun(STR0135 , STR0090 , {|| JA070ATUR() /*(oBrwNCnt, TABNoCnt , cQryNCnt )*/} ) //"Atualizando..." "Casos sem contrato"

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JA070ATU()
Atualiza a tela de Casos sem Contratos ao acionar o botão Atualizar. 	 

@author Cristina Cintra
@since 09/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070ATUR() //(oBrwNCnt, TABNoCnt, cQryNCnt)

(TABNoCnt)->(dbCloseArea()) 
FErase( TABNoCnt + IndexExt() )
FErase( TABNoCnt + GetDBExtension() )
TABNoCnt := JATabFilt('NVE', cQryNCnt, {{STR0129, 'C', 100, 0,'@XS100'}})[1]
DbSelectArea((TABNoCnt))
oBrwNCnt:SetAlias(TABNoCnt)
oBrwNCnt:Refresh()
oBrwNCnt:GoTop(.T.)

Return TABNoCnt

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VLCAT()
Retorna o valor hora da categoria na tabela de honorários e dentro do período 
informado. 	 

@author Cristina Cintra
@since 03/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070VLCAT(cTabh, cCateg, cAmIni, cAmFim)
Local nValor    := 0
Local cSQL      := ""

Default cTabh   := ""
Default cCateg  := ""
Default cAmIni  := ""
Default cAmFim  := ""

If !Empty(cTabh) .And. !Empty(cCateg) .And. !Empty(cAmIni)

	cSQL := " SELECT NTU_VALORH "
	cSQL += "   FROM "+RetSqlname('NTV')+" NTV, "+RetSqlname('NTU')+" NTU "
	cSQL += "  WHERE NTV_FILIAL = '" +xFilial("NTV")+"' "
	cSQL += "    AND NTU_FILIAL = '" +xFilial("NTU")+"' "
	cSQL += "    AND NTV.D_E_L_E_T_ = ' ' "
	cSQL += "    AND NTU.D_E_L_E_T_ = ' ' "
	cSQL += "    AND ((NTV_AMINI <= '"+cAmIni+"' AND NTV_AMFIM >= '"+cAmIni+"' ) OR "
	cSQL += "         (NTV_AMINI <= '"+cAmIni+"' AND (NTV_AMFIM  = '"+cAmFim+"' OR NTV_AMFIM = '"+CriaVar("NTV_AMFIM",.F.)+"' ) ) ) "
	cSQL += "    AND NTV_COD   = NTU_CHIST "
	cSQL += "    AND NTV_CTAB  = '"+cTabh+"' "
	cSQL += "    AND NTV_CTAB  = NTU_CTAB "
	cSQL += "    AND NTU_CCAT  = '"+cCateg+"' "
		
	aSqlRet := JurSQL(cSQL, {"NTU_VALORH"})
	
	If !Empty(aSqlRet)
		nValor := aSqlRet[1][1]
	EndIf

EndIf

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070CRTAB()
Ler todos os campos da tabela informada e montar uma string que será utilizada em query.	
Retornar arrays contendo campos para a instrução Define FWFormBrouse.

@param  cNomeTab   Nome da tabela
         
@return aRet Array contendo: String com os campos da tabela informada e campos para filtros.         
@author Julio de Paula Paz
@since 16/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070CRTAB(cNomeTab,cQry,aStruAdic) 
Local aRet := ""
Local aOrd := SaveOrd({"SX3"})
Local nTamanho, aOpcoes
Local aStruDest := {}
Local aStruVirt := {}
Local aFields   := {}
Local aFldsFilt := {}
Local nI, cArq  
Local nOldArea := Select()
Local aOrder := {}
Local cCamposQry := ""

Begin Sequence
   // Cria a estrutura da tabela temporaria com a mesma estrutura da tabela do lançamento
   SX3->( DbSetOrder( 1 ) )
   If SX3->( DbSeek( cNomeTab ) )
      Do While SX3->( SX3->X3_ARQUIVO == cNomeTab )
         nTamanho := 1
         If !Empty(SX3->X3_CBOX) 
            aOpcoes := StrToArray( Alltrim(SX3->X3_CBOX) ,";")
            For nI := 1 To Len( aOpcoes )
                If Len( Alltrim(aOpcoes[nI]) ) > nTamanho
                   nTamanho := Len( Alltrim(aOpcoes[nI]) )
                EndIf
            Next nI
         Else
            nTamanho := SX3->X3_TAMANHO
         EndIf
	
         Aadd( aStruDest,  { SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL } )
	
         If SX3->X3_CONTEXTO == 'V' .OR. !Empty(SX3->X3_CBOX)
            aAdd( aStruVirt, { SX3->X3_TITULO , SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE, SX3->X3_INIBRW, SX3->X3_CBOX }   )
         EndIf
	
         If !(SX3->X3_CAMPO $ cNomeTab+'_FILIAL /'+cNomeTab+'_OK    ') .AND. cNivel >= SX3->X3_NIVEL .AND. SX3->X3_BROWSE == 'S' .AND.  X3USO( SX3->X3_USADO)
            aAdd( aFields	, { SX3->X3_TITULO, SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE }  )
            aAdd( aFldsFilt , { SX3->X3_CAMPO , SX3->X3_TITULO, SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE }  )				
         EndIf
			
         If SX3->X3_CONTEXTO <> 'V' .And. SX3->X3_TIPO <> "M"
            cCamposQry += IIf(Empty(cCamposQry),"",", ")+ AllTrim(SX3->X3_CAMPO)				   
         EndIf
			
         //[n][01] Descrição do campo
         //[n][02] Nome do campo
         //[n][03] Tipo
         //[n][04] Tamanho
         //[n][05] Decimal
         //[n][06] Picture
          
         SX3->( DbSkip( ) )
		EndDo
		
	EndIf
	
	If !Empty(aStruAdic) 
		For nI := 1 To Len(aStruAdic)
			If aScan( aStruDest, { | aX | aX[1] == aStruAdic[nI][1] } ) == 0
				aAdd( aStruDest,  { aStruAdic[nI][1], aStruAdic[nI][2], aStruAdic[nI][3], aStruAdic[nI][4] } )
				aAdd(aFields, {aStruAdic[nI][1],aStruAdic[nI][1],aStruAdic[nI][2],aStruAdic[nI][3],aStruAdic[nI][4],aStruAdic[nI][5]})
				aAdd(aFldsFilt, {aStruAdic[nI][1],aStruAdic[nI][1],aStruAdic[nI][2],aStruAdic[nI][3],aStruAdic[nI][4],aStruAdic[nI][5]})
			EndIf
		Next nI
			
	EndIf

	// Cria a fisicamente a tabela de trabalho
	//
	cArq := CriaTrab( , .F. )
	dbCreate( cArq, aStruDest )
	dbUseArea( .T.,, cArq, cArq, .T., .F. )
	DbSelectArea(cArq)
	nI := 1
	SIX->( dbSetOrder( 1 ) )
	cNomInd	:= ""
	cIndExpr := ""
	While !Empty(cIndExpr:= &(cNomeTab)->( IndexKey( nI ) ))
	
		MsOpenIdx(cArq+AllTrim(Str(nI)),(cNomeTab)->( IndexKey( nI )),.T.,.t. , ,cArq)
		DbSetOrder(nI)
		cIndice := cNomeTab + alltrim( str(nI) )
		
		If SIX->( dbSeek(  cIndice ) )
			cNomInd := allTrim(SIX->DESCRICAO)
		Else
			cNomInd	:= &(cNomeTab)->( IndexKey( nI ) )
		EndIF
		Aadd(aOrder, {cNomInd,{{"","C",JurIndxTam(cIndExpr),0,cIndExpr,}},nI,.T.})
		nI++
	EndDo

	(cArq)->(DbSetOrder(1))
	
	aRet := {cArq , aFields, aOrder, aFldsFilt,cCamposQry} 
		
End Sequence

DbSelectArea(nOldArea)
RestOrd(aOrd)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70TRANSFD()
Transfere dados da query da rotina de "Casos Sem Contrato" para a tabela temporária que exibirá os dados na tela.	 

@param  cArq Nome da tabela temporária

@author Julio de Paula Paz
@since 16/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70TRANSFD(cArq,cQry,cCamposQry)
Local cArqQRY

Begin Sequence
   // Executa a Query e abre como tabela temporária.
   cArqQRY := CriaTrab( , .F. ) 
   If Select(cArqQRY) > 0
      (cArqQRY)->(DbCloseArea())
   EndIf
   
   cQry := ChangeQuery(cQry, .F.)
   dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), cArqQRY, .T., .F. )
   
   TCSetField ( cArqQRY, "NVE_DTENTR", "D", 8, 0)
   TCSetField ( cArqQRY, "NVE_DTENCE", "D", 8, 0)
   TCSetField ( cArqQRY, "NVE_DTREAB", "D", 8, 0)
   TCSetField ( cArqQRY, "NVE_DTREVI", "D", 8, 0)

   // Transfere os dados da query para a tabela temporária.
	Do While ! (cArqQRY)->(Eof())
	   (cArq)->(Reclock(cArq,.T.))
	   	   
       AvReplace(cArqQRY,cArq)
	   (cArq)->NVE_SITUAC := IIF((cArqQRY)->NVE_SITUAC=="1",STR0137 , STR0138)  // "Andamento" ###  "Encerrado"                                                                                
	   (cArq)->NVE_DCLIEN := POSICIONE('SA1',1,XFILIAL('SA1')+(cArqQRY)->NVE_CCLIEN+(cArqQRY)->NVE_LCLIEN,'A1_NOME')
	   (cArq)->(MsUnlock())
	   
	   (cArqQRY)->(DbSkip())
	EndDo
	
   (cArq)->(DbGoTop())

   (cArqQRY)->(DbCloseArea())
   
End Sequence

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur070LOk
Validação de linha:
Não permitir inclusão de linha sem participante preenchido. NUK, NVF e NV0.

@Return lRet             .T./.F. As informações são válidas ou não

@author Cristina Cintra
@since 30/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Jur070LOk(oGrid, cAliasG)
Local lRet       := .T.
Local nLinha     := 0
Local nOperation := oGrid:GetModel():GetOperation()
Local nI         := 0
Local nLines     := 0
Local oStruct

If nOperation == 3 .OR. nOperation == 4

	oStruct := oGrid:GetModel():GetModel( cAliasG )
	nLinha  := oStruct:nLine
	nLines  := oStruct:GetQtdLine()
	
	For nI := 1 to nLines
		If !oStruct:IsDeleted(nI) .And. !oStruct:IsEmpty(nI) .And. Empty(FwFldget(Substr(cAliasG, 1, 3) + "_CPART")) 
			lRet := .F.
			JurMsgErro(STR0145) //"O participante não foi preenchido. Verifique!"
			Exit
		EndIf
	Next
	
	oStruct:GoLine(nLinha)
	
EndIf

Return lRet


