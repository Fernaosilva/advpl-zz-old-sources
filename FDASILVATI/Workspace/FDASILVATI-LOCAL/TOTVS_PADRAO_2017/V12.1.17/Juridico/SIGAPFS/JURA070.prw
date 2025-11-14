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


Static aShow         := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"},{.F.,Nil},{.F.,Nil}}
Static _J96GrpCli
Static _J96CodCli
Static _J96LojCli
Static _aCnt070      := {}

Static _cNumCaso     := SuperGetMV('MV_JCASO1',,'1') // 1 = Depende do Cliente; 2 = Independente de Cliente
Static _lPreservCaso := (_cNumCaso == "2") .And. SuperGetMV('MV_JCASO3',,.F.) // .T./.F. = Preserva ou não o número do Caso de Origem quando for Independente de Cliente.
Static __InMsgRun    := .F.
Static lIntegracao   := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') //Adicionado para não afetar a performance da tela quando o parâmetro de fila de integração está desativado
Static lIntRevis     := lIntegracao .And. (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA070
Cadastro de Casos

@author David Gonçalves Fernandes
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA070()
Local cLojaAuto := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Private oBrowse := Nil

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NVE" )
oBrowse:SetLocate()
Iif(cLojaAuto == "1".And. FindFunction("JurBrwRev"), JurBrwRev(oBrowse, "NVE", {"NVE_LCLIEN","NVE_CLJNV"}), )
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

aAdd( aRotina, { STR0001, "PesqBrw"              , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA070"      , 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA070"      , 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA070"      , 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA070"      , 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0065, "JA070REVAL()"         , 0, 4, 0, NIL } ) // "Revalorizar TSs"
aAdd( aRotina, { STR0090, "JA070DLG()"           , 0, 8, 0, NIL } ) // "Casos Sem Contrato"
If _lPreservCaso
	aAdd( aRotina, { STR0109, "JA070NoRev()"     , 0, 8, 0, NIL } ) // "Casos não revisados"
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
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

JurSetAgrp( 'NVE',, oStruct ) //Define os agrupamentos dos campos

If (cLojaAuto == "1")
	oStruct:RemoveField( "NVE_LCLIEN" )
	oStructREM:RemoveField( "NVE_CLOJAN" )
	oStructREM:RemoveField( "NVE_CLJNV" )
	oStructNY1:RemoveField( "NY1_CLOJA" )
EndIf

oStruct:RemoveField( "NVE_CPART1" )
oStruct:RemoveField( "NVE_CPART2" )
oStruct:RemoveField( "NVE_CPART3" )
oStruct:RemoveField( "NVE_CPART4" )
If (NVE->( FieldPos( "NVE_CPART5" )) > 0 )
	oStruct:RemoveField( "NVE_CPART5" )
EndIf
oStruct:RemoveField( "NVE_CPARTR" )

//Campos de estão no Cadastro Principal
oStructNUU:RemoveField( "NUU_CCLIEN" ) //Caso
oStructNUU:RemoveField( "NUU_CLOJA"  )
oStructNUU:RemoveField( "NUU_CCASO"  )

oStructNUT:RemoveField( "NUT_CCLIEN" ) //Relac. Contrato X Casos
oStructNUT:RemoveField( "NUT_CLOJA"  )
oStructNUT:RemoveField( "NUT_DCLIEN" )
oStructNUT:RemoveField( "NUT_CCASO"  )
oStructNUT:RemoveField( "NUT_DCASO"  )
oStructNUT:RemoveField( "NUT_CPART1" )

oStructNUW:RemoveField( "NUW_COD"    ) //Hist. Exc da tab honor - cat
oStructNUW:RemoveField( "NUW_CCLIEN" )
oStructNUW:RemoveField( "NUW_CLOJA"  )
oStructNUW:RemoveField( "NUW_CCASO"  )

oStructNV0:RemoveField( "NV0_COD"    ) //Hist. Exc da tab honor - part
oStructNV0:RemoveField( "NV0_CCLIEN" )
oStructNV0:RemoveField( "NV0_CLOJA"  )
oStructNV0:RemoveField( "NV0_CCASO"  )
oStructNV0:RemoveField( "NV0_CPART"  )

oStructNUK:RemoveField( "NUK_CCLIEN" ) //Particpação no Caso
oStructNUK:RemoveField( "NUK_CLOJA"  )
oStructNUK:RemoveField( "NUK_NUMCAS" )
oStructNUK:RemoveField( "NUK_CPART"  )
oStructNUK:RemoveField( "NUK_MARCA"  )

oStructNVF:RemoveField( "NVF_COD"    )
oStructNVF:RemoveField( "NVF_CCLIEN" ) //Particpação no Caso - Hist
oStructNVF:RemoveField( "NVF_CLOJA"  )
oStructNVF:RemoveField( "NVF_NUMCAS" )
oStructNVF:RemoveField( "NVF_CPART"  )
oStructNVF:RemoveField( "NVF_MARCA"  )

oStructNWL:RemoveField(	"NWL_COD"    ) //Condição de Êxito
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

oView:CreateHorizontalBox("BOX_01_F01_A01",100,,,"FOLDER_01","ABA_01_01") //Caso
oView:CreateHorizontalBox("BOX_01_F01_A02",100,,,"FOLDER_01","ABA_01_02") //Histórico do caso
oView:CreateHorizontalBox("BOX_01_F01_A03",100,,,"FOLDER_01","ABA_01_03") //Relac. Contrato X Casos
oView:CreateHorizontalBox("BOX_02_F01_A04",100,,,"FOLDER_01","ABA_01_04") //Exceção Tab H.

oView:CreateFolder("FOLDER_02","BOX_02_F01_A04")
oView:AddSheet("FOLDER_02", "ABA_02_01", STR0013 )     //Exceção tab h - categ
oView:AddSheet("FOLDER_02", "ABA_02_02", STR0014 )     //Exceção tab h - paricip

oView:CreateHorizontalBox("BOX_02_F01_A05",100,,,"FOLDER_01","ABA_01_05") //Êxito
oView:CreateFolder("FOLDER_03","BOX_02_F01_A05")
oView:AddSheet("FOLDER_03", "ABA_03_01", STR0072 ) 	   //Êxito - Condição

oView:CreateHorizontalBox("BOX_01_F02_A01",100,,,"FOLDER_02","ABA_02_01")  // Exceção Tab H. categ - Hist
oView:CreateHorizontalBox("BOX_01_F02_A02",100,,,"FOLDER_02","ABA_02_02")  // Exceção Tab H. particip - Hist.
oView:CreateHorizontalBox("BOX_01_F01_A06",50,,,"FOLDER_01","ABA_01_06")  // Participação no Caso
oView:CreateHorizontalBox("BOX_02_F01_A06",50,,,"FOLDER_01","ABA_01_06")  // Participação no Caso - Hist
oView:CreateHorizontalBox("BOX_01_F03_A05",100,,,"FOLDER_03","ABA_03_01") //Êxito - Condição
oView:CreateHorizontalBox("BOX_01_F01_A07",100,,,"FOLDER_01","ABA_01_07") // Título do Caso por Idioma

If _lPreservCaso
	oView:CreateHorizontalBox("BOX_01_F01_A08",50,,,"FOLDER_01","ABA_01_08") //Field de remanejamento
	oView:CreateHorizontalBox("BOX_02_F01_A08",50,,,"FOLDER_01","ABA_01_08") // Histórico do remanejamento
Else
	oView:CreateHorizontalBox("BOX_01_F01_A08",100,,,"FOLDER_01","ABA_01_08") //Field de remanejamento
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

oView:EnableTitleView( "JURA070_HEXC" )
oView:EnableTitleView( "JURA070_HEXP" )
oView:EnableTitleView( "JURA070_HPAR" )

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
Local oStructNUU := FWFormStruct( 1, "NUU" )   //Histórico do Caso
Local oStructNUT := FWFormStruct( 1, "NUT" )   //Relac. Contrato X Casos
Local oStructNUW := FWFormStruct( 1, "NUW" )   //Hist. Exc da tab honor - cat
Local oStructNV0 := FWFormStruct( 1, "NV0" )   //Hist. Exc da tab honor - part
Local oStructNWL := FWFormStruct( 1, "NWL" )   //Condição de Êxito
Local oStructNUK := FWFormStruct( 1, "NUK" )   //Participação no Caso
Local oStructNVF := FWFormStruct( 1, "NVF" )   //Participação no Caso - Hist.
Local oStructNT7 := FWFormStruct( 1, "NT7" )   //Título do Caso por Idioma
Local oStructNY1 := FWFormStruct( 1, "NY1" )   //Histórico do remanejamento
Local bPosVldNVF := {|oX| JHistValid(oX,{"NVF_CPART","NVF_CTIPO"}) .And. Jur070LOk(oX, "NVFDETAIL" )}
Local bPosVldNV0 := {|oX| JHistValid(oX,{"NV0_CPART"}) .And. Jur070LOk(oX, "NV0DETAIL" )}
Local oCommit    := JA070COMMIT():New()

//Bloqueia a edicao da NUT quando chamada pela rotina de cadastro de contratos
If IsInCallStack("JURA096")
	oStructNUT:SetProperty( '*', MODEL_FIELD_NOUPD, .T. )
EndIf

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------

oModel:= MPFormModel():New( "JURA070", /*Pre-Validacao*/, { |oX| J070POSVAL(oX) }/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)

oModel:AddFields( "NVEMASTER", Nil, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/, /*Carga de Dados*/)
oModel:AddGrid( "NUUDETAIL", "NVEMASTER", oStructNUU, Nil /*bLinePre*/      , {|oX| JHistValid(oX)}              , Nil /*bPreVal*/ , Nil /*bPosVal*/      , {|oGrid| JLoadGrid(oGrid,"NUU_AMINI",oModel)} )
oModel:AddGrid( "NUTDETAIL", "NVEMASTER", oStructNUT, {|oX| J070NUTPre(oX)} , {|oX| J070NUTPos(oX)}              , Nil             , {|oX| J70NUTPosF(oX)}, Nil /*bLoad*/                                 )
oModel:AddGrid( "NUWDETAIL", "NVEMASTER", oStructNUW, Nil /*bLinePre*/      , {|oX| JHistValid(oX,{"NUW_CCAT"})} , Nil             , Nil /*bPosVal*/      , {|oGrid| JLoadGrid(oGrid,"NUW_AMINI",oModel)} )
oModel:AddGrid( "NV0DETAIL", "NVEMASTER", oStructNV0, Nil /*bLinePre*/      , bPosVldNV0                         , Nil             , Nil /*bPosVal*/      , {|oGrid| JLoadGrid(oGrid,"NV0_AMINI",oModel)} )
oModel:AddGrid( "NUKDETAIL", "NVEMASTER", oStructNUK, Nil /*bLinePre*/      , {|oX| Jur070LOk(oX, "NUKDETAIL" )} , Nil             , Nil /*bPosVal*/      , Nil /*bLoad*/                                 )
oModel:AddGrid( "NVFDETAIL", "NVEMASTER", oStructNVF, Nil /*bLinePre*/      , bPosVldNVF                         , Nil             , Nil /*bPosVal*/      , {|oGrid| JLoadGrid(oGrid,"NVF_AMINI",oModel)} )
oModel:AddGrid( "NT7DETAIL", "NVEMASTER", oStructNT7, Nil /*bLinePre*/      , Nil  /*bLinePost*/                 , Nil             , Nil /*bPosVal*/      , Nil /*bLoad*/                                 )
oModel:AddGrid( "NY1DETAIL", "NVEMASTER", oStructNY1, Nil /*bLinePre*/      , Nil  /*bLinePost*/                 , Nil             , Nil /*bPosVal*/      , Nil /*bLoad*/                                 )
oModel:AddGrid( "NWLDETAIL", "NVEMASTER", oStructNWL, Nil /*bLinePre*/      , {|oX| JA070VldExi()}               , Nil             , Nil /*bPosVal*/      , Nil /*bLoad*/                                 )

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
																  { "NUW_CCASO" , "NVE_NUMCAS" } } , NUW->( IndexKey( 1 ) ) )
//Hist. Exc da tab honor - part
oModel:GetModel( "NV0DETAIL" ):SetDelAllLine(.T.)
oModel:GetModel( "NV0DETAIL" ):SetUniqueLine( { "NV0_CPART", "NV0_AMINI" } )
oModel:SetRelation( "NV0DETAIL",  { { "NV0_FILIAL", "xFilial( 'NV0' ) " } , ;
																  { "NV0_CCLIEN", "NVE_CCLIEN" },         ;
																  { "NV0_CLOJA" , "NVE_LCLIEN" },        ;
																  { "NV0_CCASO" , "NVE_NUMCAS" } } , NV0->( IndexKey( 1 ) ) )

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

oModel:InstallEvent("JA070COMMIT", /*cOwner*/, oCommit)

JFldNoUpd("*", oStructNUW, FwBuildFeature( STRUCT_FEATURE_WHEN , 'JA070WhExc()'), MODEL_FIELD_WHEN)
JFldNoUpd("*", oStructNV0, FwBuildFeature( STRUCT_FEATURE_WHEN , 'JA070WhExc()'), MODEL_FIELD_WHEN)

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
Function JURA070VL1()
Local lRet      := .T.
Local cQuery    := ""
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()
Local oModel    := NIL
Local cIntegra  := SuperGetMV("MV_JFTJURI",, "2" ) //Indica se ha Integracao entre SIGAJURI e SIGAPFS (1=Sim;2=Nao)

oModel := FWModelActive()

If !Empty(oModel:GetValue("NUUDETAIL","NUU_CTABH"))
	cQuery := " SELECT COUNT(NTV.NTV_AMINI) COUNT "
	cQuery +=   " FROM "+ RetSqlName( "NTV" ) +" NTV "
	cQuery +=  " WHERE NTV.NTV_FILIAL  = '" + xFilial( "NUU" ) + "' "
	cQuery +=    " AND ((NTV.NTV_AMINI <= '" + FwFldGet("NUU_AMINI") + "' AND NTV.NTV_AMFIM = '') OR
	cQuery +=    " (NTV.NTV_AMINI <= '" + FwFldGet("NUU_AMINI") + "' AND NTV.NTV_AMFIM >= '" + FwFldGet("NUU_AMINI") + "') )
	cQuery +=    " AND NTV.NTV_CTAB = '" + oModel:GetValue("NUUDETAIL","NUU_CTABH") + "' "
	cQuery +=    " AND NTV.D_E_L_E_T_ = ' ' "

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
Function J070POSVAL(oModel)
Local lOk       := .T.
Local aArea     := GetArea()
Local aAreaNVE  := NVE->(GetArea())
Local oModelNUK := oModel:GetModel('NUKDETAIL')
Local oModelNUU := oModel:GetModel('NUUDETAIL')
Local oModelNUW := oModel:GetModel('NUWDETAIL')
Local oModelNV0 := oModel:GetModel('NV0DETAIL')
Local oModelNVF := oModel:GetModel('NVFDETAIL')
Local nI        := 0
Local cMarca    := AllTrim(DtoS(Date())+Substr(Time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2))
Local nLinha    := 0
Local cIntegra  := SuperGetMV("MV_JFTJURI",, "2" ) //Indica se ha Integracao entre SIGAJURI e SIGAPFS (1=Sim;2=Nao)

If (oModel:GetOperation()) ==  3 .Or. (oModel:GetOperation()) ==  4 // se for Inclusão ou Alteração
	If Empty(oModel:GetValue("NVEMASTER","NVE_CPART2"))
		lOk := .F.
		JurMsgErro( STR0147 ) // "O campo Solicitante deve ser preenchido."
	EndIf

	If lOk .And. cIntegra == "1"
		If Empty(oModel:GetValue("NVEMASTER","NVE_CTABH"))
			lOk := .F.
			JurMsgErro( STR0102 ) // "É necessário preencher o campo código da tabela de honorários!"
		EndIf
EndIf

	If lOk .And. cIntegra == "1"
		If Empty(oModel:GetValue("NVEMASTER","NVE_CPART1"))
		lOk := .F.
			JurMsgErro( STR0122 ) // "O campo Revisor deve ser preenchido."
		EndIf
	EndIf

	If lOk .And. cIntegra == "1"
		If Empty(oModel:GetValue("NVEMASTER","NVE_CIDIO"))
			lOk := .F.
			JurMsgErro( STR0158 ) // "O campo Código Idioma Lançamentos deve ser preenchido."
		EndIf
	EndIf

	If lOk .And. (oModel:GetOperation()) ==  3 // se for Inclusão

		lOk := JA070CLIEN(oModel) //Valida se o cliente pode incluir casos

		If lOk
			lOk := JA070VNCAS(oModel)  //Valida a numeração
		EndIf

	EndIf

	If lOk .And. (oModel:GetOperation()) ==  4 // se for Alteração

		If lOk
			lOk := JA070ENCER(oModel) //Rotina para validar o encerramento do caso
		EndIf

		If lOk
			lOk := JA070REABR(oModel) //Rotina para validar a reabertura do caso
		EndIf

		If lOk
			lOk := JA070ENCOB(oModel) //Valida se há lançamentos pendentes quando encerrar
		EndIf

		If lOk
			lOk := J070VldAnd(oModel) //validar ao reabrir o caso se já existe outro caso em andamento
		EndIf

		If lOk
			J070PreFt(oModel) //Exbir as pré-fatura que estao associadas ao caso
	EndIf
EndIf

	If lOk .And.; // Valida duplicidade de período e lacunas de período no Histórico do caso
		!JURPerHist(oModelNUU, .T.)
		lOk := .F.
	EndIf

	If lOk .And.; // Valida duplicidade de período no Histórico Exc tab hon - categoria
		!JURPerHist(oModelNUW, .F., {"NUW_CCAT"})
		lOk := .F.
	EndIf

	If lOk .And.; // Valida duplicidade de período no Histórico Exc tab hon - participante
		!JURPerHist(oModelNV0, .F., {"NV0_SIGLA"})
		lOk := .F.
	EndIf

	If lOk .And.; // Valida duplicidade de período no Histórico part Caso
		!JURPerHist(oModelNVF, .F., {"NVF_SIGLA"})
		lOk := .F.
	EndIf

	If lOk
		lOk := JA070CONTR() //Valida o relacionamento com contrato
	EndIf

	If lOk
		lOk := JA070VNV2(oModel, "NV0") //Valida a categoria da exceção de Exceção da Tabela de Honorários
	EndIf

	If lOk
		lOk := JA070VPART(oModel) //Valida se há participações obrigatórias e os percentuais não preenchidos
	EndIf

	If lOk
		lOk := JA070EXITC(oModel) //Valida se o Caso possui na Aba Êxito a Fatura ou Condição
	EndIf

	If lOk .And. oModel:IsFieldUpdated("NVEMASTER","NVE_TITULO")
		J70ATUNT7(oModel:GetModel("NT7DETAIL")) //Atualiza o valor do campo revisado da tabela NT7
	EndIF

	If lOk .and. !IsInCallStack('JURA063') // não carrega se for remanejamento de caso
		J70AtuCateg( oModel, Nil ) //Rotina para atualizar os campos das categorias
	EndIf

	If lOk
		nLinha := oModelNUK:GetLine()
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

	If oModel:GetValue("NVEMASTER","NVE_REVISA") == "1"
		oModel:LoadValue("NVEMASTER","NVE_CPARTR", JurUsuario(__CUSERID))
		oModel:LoadValue("NVEMASTER","NVE_DTREVI", dDataBase)
	Else
		oModel:ClearField("NVEMASTER","NVE_CPARTR")
		oModel:ClearField("NVEMASTER","NVE_DTREVI")
	EndIf


EndIf

If lOk .And. (oModel:GetOperation()) ==  5 // se for Exclusão

	//--Valida se existe contrato para esse caso, pois as tabelas NVE e NUT estao no mesmo Model, o SX9 nao efetua a validacao.
	NUT->(dbsetorder(2)) //-- NUT_FILIAL+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO
	If lOk .And. NUT->(DBSeek(xFilial("NUT")+oModel:GetValue("NVEMASTER","NVE_CCLIEN") +;
													oModel:GetValue("NVEMASTER","NVE_LCLIEN") +;
													oModel:GetValue("NVEMASTER","NVE_NUMCAS")) )
	JurMsgErro(STR0064)
	lOk := .F.
EndIf

	If lOk .And. !J070VLTLot(oModel)  //Valida vinculo com lançamento tabalado em lote
		JurMsgErro( STR0130 + Capital(AllTrim( INFOSX2( "NWM", 'X2_NOME' )))+'.' ) //#"Violação de Integridade! Foi encontrada referência deste caso em "
		lOk := .F.
	EndIf

EndIf

RestArea(aAreaNVE)
RestArea(aArea)

Return lOk

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA070COMMIT
Classe interna implementando o FWModelEvent, para execução de função
durante o commit.

@author Cristina Cintra Santos
@since 23/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA070COMMIT FROM FWModelEvent
    Method New()
    Method Before()
	Method After()
    Method InTTS()
End Class

Method New() Class JA070COMMIT
Return

Method Before(oSubModel, cModelId, cAlias, lNewRecord) Class JA070COMMIT
	J070BefCom(oSubModel:GetModel())
Return

Method After(oSubModel, cModelId, cAlias, lNewRecord) Class JA070COMMIT
	J070AftCom(oSubModel:GetModel())
Return

Method InTTS(oSubModel, cModelId) Class JA070COMMIT
	J070FSinc(oSubModel:GetModel())
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J070FSinc
Faz a gravação do Caso na Fila de Sincronização (NYS).

@author Cristina Cintra
@since 23/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070FSinc(oModel)
	J170GRAVA(oModel,xFilial('NVE') + oModel:GetValue("NVEMASTER","NVE_CCLIEN") + oModel:GetValue("NVEMASTER","NVE_LCLIEN") + oModel:GetValue("NVEMASTER","NVE_NUMCAS"))
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J070BefCom
Executa ações antes da efetivação do commit do modelo.
Ajuste Histórico

@author Cristina Cintra
@since 23/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070BefCom(oModel)
Local lRet := .T.

IF !oModel:GetOperation() == OP_EXCLUIR  .And. !IsInCallStack('JURA063') // não carrega se for remanejamento de caso
	lRet := J70HISTNVE(oModel) .And. J70HSTNUK(oModel)
EndIF
If lRet
	J070AtvCnt()
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J070AftCom(oModel)
Executa ações após a efetivação do commit do modelo.

@author Felipe Bonvicini Conti
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070AftCom(oModel)
Local lRet    := .T.
Local aArea   := GetArea()
Local cClient := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
Local cLoja   := oModel:GetValue("NVEMASTER","NVE_LCLIEN")
Local cCaso   := oModel:GetValue("NVEMASTER","NVE_NUMCAS")
Local cTitulo := oModel:GetValue("NVEMASTER","NVE_TITULO")

//Verifica a Existencia das Pastas do GED
If ( oModel:GetOperation() == 3 .or. oModel:GetOperation() == 4 )
	//FLUIG
	If SuperGetMV('MV_JDOCUME',,"2") == "3"
		J070PFluig(cClient + cLoja + cCaso, cTitulo)
	EndIf

	//WorkSite
	If SuperGetMV('MV_JDOCUME',,"2") == "1"
		J070PWork(cClient + cLoja + cCaso, cTitulo)
	EndIf
EndIf

If ExistBlock("JA070SOEX") //Ponto de entrada na Alteração do Sócio e Executor
	ExecBlock("JA070SOEX", .F., .F., {oModel})
EndIf

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J70HISTNVE(oModel)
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
/*/{Protheus.doc} J70HSTNUK(oModel)
Rotinas de histórico para Participação no Caso

@author Felipe Bonvicini Conti
@since 08/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70HSTNUK(oModel)
Local lRet      := .T.
Local oModelNUK := oModel:GetModel("NUKDETAIL")
Local oModelNVF := oModel:GetModel("NVFDETAIL")
Local nSucesso  := 0
Local nQtdNUK   := oModelNUK:Length()
Local nQtdNVF   := oModelNVF:Length()
Local nQtd      := nQtdNUK
Local nLineOld  := oModelNUK:nLine
Local nI        := 0
Local nY        := 0
Local lUsaHist  := SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos
Local nLnOld    := oModelNVF:nLine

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
	EndIf

Next

lRet := nSucesso == nQtd
oModelNUK:GoLine(nLineOld)
oModelNVF:GoLine(nLnOld)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA070VL0
Rotina para obter o valor hora da categoria da tabh do caso

@author David Gonçalves Fernandes
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA070VL0(cAlias, oModel)
Local nValor   := 0
Local cCateg   := ''
Local cPart    := ''
Local cTabh    := ''
Local cTPHora  := ''
Local aValor   := {}
Local nLineOld := 0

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
				EndIf

			EndIf

		Case cAlias == "NV0"
			nValor := J70VlONV0(oModel)

		EndCase

	EndIf

EndIf

If cTPHora == "2" .And. (cAlias == "NV1" .Or. cAlias == "NV2") .And. !Empty(nValor) .And. nValor > oModel:GetValue("NVEMASTER","NVE_VLHORA")
	nValor := oModel:GetValue("NVEMASTER","NVE_VLHORA")
EndIf

oModel:GetModel(cAlias+"DETAIL"):GoLine(nLineOld)

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J70VlONUW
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
Local cSQL       := ""
Local aSqlRet    := {}

If !Empty(JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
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
/*/{Protheus.doc} J70VlONV0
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
Local cPart      := ""
Local cCateg     := ""
Local cSQL       := ""
Local aSqlRet    := {}
Local aRet       := {}
Local cCategoria := ""
Local aValores   := {}

If !Empty(JFindMdlM(oModel:GetModel("NUUDETAIL"), ;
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

	cSQL := " SELECT NUS_CCAT "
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

	If Empty(nValor)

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
/*/{Protheus.doc} JA070NUMER
Rotina para sugerir a próxima numeração no cadastro do caso

@author David Gonçalves Fernandes
@since 11/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070NUMER(cCliente, cLoja)
Local cRet       := Criavar( 'NVE_NUMCAS', .F. )
Local nNumero    := 0
Local nMinNumero := 1
Local cQuery     := ''
Local oModel     := FWModelActive()
Local cResQRY    := GetNextAlias()
Local aArea      := GetArea()
Local cNumClien  := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local lUsaLacuna := SuperGetMV( 'MV_JCASO2',, .F. )
Local lUsado     := .F.

Default cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
Default cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")

If !Empty( cCliente ) .AND. !Empty( cLoja )

	If ExistBlock('J070NUM') // PE para customizar o controle de numeração do Caso
		cQuery := ExecBlock('J070NUM',.F.,.F.,{ '1', cCliente, '', cNumClien, lUsaLacuna } )
	Else
		If (cNumClien == '1')
			If lUsaLacuna
			//não foi adicionado o distinct aqui porque nunca o cliente terá dois registros com o mesmo número de caso.
			cQuery := " SELECT NVE_NUMCAS "
		Else
			cQuery := " SELECT MAX(NVE_NUMCAS) NVE_NUMCAS "
		EndIf
		cQuery += "   FROM "+ RetSqlName( "NVE" ) +" NVE "
		cQuery += "  WHERE NVE.D_E_L_E_T_ = ' ' "
		cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial("NVE") +"' "
		cQuery += "    AND NVE_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NVE_LCLIEN = '" + cLoja    +"' "
		cQuery += "  ORDER BY NVE_NUMCAS"
	Else
		If lUsaLacuna
		//colocado o distinct para que a rotina consiga trazer casos com lacuna mesmo quando o número de caso já foi usado em outro cliente.
			cQuery := " SELECT DISTINCT NVE_NUMCAS "
		Else
			cQuery := " SELECT MAX(NVE_NUMCAS) NVE_NUMCAS "
		EndIF
		cQuery += "   FROM "+ RetSqlName( "NVE" ) +" NVE "
		cQuery += "  WHERE NVE.D_E_L_E_T_ = ' ' "
		cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial("NVE") +"' "
		cQuery += "  ORDER BY NVE_NUMCAS "
	EndIf
EndIf

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.F.)

	If !Empty((cResQRY)->NVE_NUMCAS)
		If lUsaLacuna

			While !(cResQRY)->(EOF())
				If !nMinNumero == Val( (cResQRY)->NVE_NUMCAS )
					Exit
				EndIf
				nMinNumero ++
				(cResQRY)->( dbSkip() )
			End
			nNumero := nMinNumero

		Else

			While !(cResQRY)->(EOF())
				nNumero := Val( (cResQRY)->NVE_NUMCAS )+1
				(cResQRY)->( dbSkip() )
			End

		EndIf
	EndIf

	If Empty(nNumero)
		cRet := strzero( 1 ,6 )
	Else
		cRet := strzero( nNumero, 6 )
	EndIf

	(cResQRY)->(dbCloseArea())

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
/*/{Protheus.doc} JA070SUGES
Rotina para sugerir os campos de "Tabela de Honorários",
"Revisor do Faturamento", "Idioma dos lançamentos",
"Escritório de Faturamento" e "Discrimina Despesas" conforme o cliente.

@Params		cCliente  Código do Cliente
@Params		cLoja      Código da Loja

@author Felipe Bonvicini Conti
@since 23/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070SUGES(oModel, cCliente, cLoja)
Local cQuery  := ''
Local cResQRY := GetNextAlias()
Local aArea   := GetArea()
Local cRet    := ""

Default oModel   := FWModelActive()
Default cCliente := FwFldGet("NVE_CCLIEN")
Default cLoja    := FwFldGet("NVE_LCLIEN")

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

	(cResQRY)->(dbCloseArea())
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VNCAS
Rotina para validar se a numeração do caso ja existe, quando salvar

@author David Gonçalves Fernandes
@since 12/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VNCAS(oModel)
Local	lRet     := .T.
Local cQuery    := ''
Local cCliente  := ''
Local cLoja     := ''
Local cCaso     := ''
Local cNumCas   := ''
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)

Default oModel  := FWModelActive()

cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")
cCaso    := oModel:GetValue("NVEMASTER","NVE_NUMCAS")

If ExistBlock('J070NUM')
	cQuery := ExecBlock('J070NUM',.F.,.F.,{ '2', cCliente, cCaso, cNumClien, .F. } )
Else
	cQuery := " SELECT NVE.NVE_CCLIEN, NVE_LCLIEN, NVE_NUMCAS "
	cQuery += "   FROM "+ RetSqlName( "NVE" )   +" NVE "
	cQuery += "  WHERE NVE.D_E_L_E_T_ = ' ' "
	cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) +"' "
	cQuery += "    AND NVE_SITUAC = '1' "
	cQuery += "    AND NVE_NUMCAS = '" + cCaso +"' "

	If (cNumClien == '1')
		cQuery += "    AND NVE_CCLIEN = '" + cCliente +"' "
		cQuery += "    AND NVE_LCLIEN = '" + cLoja    +"' "
	EndIf
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

If !Empty((cResQRY)->NVE_NUMCAS)
	cNumCas := JA070NUMER()
	JurMsgErro(STR0038+cCliente+"/"+cLoja+STR0039+cNumCas)
	lRet := .F.
EndIf

(cResQRY)->(dbCloseArea())

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}JA070ENCER
Rotina para validar o encerramento do caso

@author David Gonçalves Fernandes
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070ENCER(oModel)
Local lRet      := .T.
Local oModelNVE := oModel:GetModel("NVEMASTER" )

If oModel:GetOperation() == OP_ALTERAR

	If ( oModelNVE:GetValue("NVE_SITUAC") == '2' ) .AND. !Empty(NVE->NVE_SITUAC) .And.;
			( oModelNVE:GetValue("NVE_SITUAC")  != NVE->NVE_SITUAC )

		If Empty( oModelNVE:GetValue("NVE_DETENC") )
			JurMsgErro(STR0043)
			lRet := .F.
		EndIf

		If Empty( oModelNVE:GetValue("NVE_CPART3") )
			JurMsgErro(STR0044)
			lRet := .F.
		EndIf

		If lRet

			//Verifica se o conteudo do campo já está preenchido para não atualizar
			If Empty(oModelNVE:GetValue("NVE_DTENCE"))

				If !oModelNVE:SetValue( "NVE_DTENCE", Date() )
					JurMsgErro(STR0045)
					lRet := .F.
				EndIf

			Endif

		EndIf

	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070REABR
Rotina para validar a reabertura do caso

@author David Gonçalves Fernandes
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070REABR(oModel)
Local lRet      := .T.
Local oModelNVE := oModel:GetModel("NVEMASTER" )

If oModel:GetOperation() == OP_ALTERAR

	If  ( oModelNVE:GetValue("NVE_SITUAC") == '1' ) .AND. !Empty(NVE->NVE_SITUAC) .And.;
			( oModelNVE:GetValue("NVE_SITUAC") != NVE->NVE_SITUAC )

		If Empty( oModelNVE:GetValue("NVE_DETREA") )
			JurMsgErro(STR0046)
			lRet := .F.
		EndIf

		If Empty( oModelNVE:GetValue("NVE_CPART4") )
			JurMsgErro(STR0047)
			lRet := .F.
		EndIf

		If lRet

			// Verifica se o conteúdo do campo já está preenchido
			If Empty(oModelNVE:GetValue("NVE_DTREAB"))

				If !oModelNVE:SetValue( "NVE_DTREAB", Date() )

					JurMsgErro(STR0048)
					lRet := .F.

				EndIf

			Endif

		EndIf

	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070ENCOB
Rotina para validar se há lançamentos pendentes quando encerrar a
Cobrança do caso

@author David Gonçalves Fernandes
@since 14/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070ENCOB(oModel)
Local lAviso	:= .T.
Local cQuery    := ''
Local cResQRY   := ''
Local aArea     := GetArea()
Local oModelNVE := oModel:GetModel("NVEMASTER" )
Local cAviso    := ""

cCliente := oModel:GetValue("NVEMASTER","NVE_CCLIEN")
cLoja    := oModel:GetValue("NVEMASTER","NVE_LCLIEN")
cCaso    := oModel:GetValue("NVEMASTER","NVE_NUMCAS")

// Honorário
If ( oModelNVE:GetValue("NVE_ENCHON") == '1' ) .AND. ( NVE->NVE_ENCHON == '2' )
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
If ( oModelNVE:GetValue("NVE_ENCDES") == '1' ) .AND. ( NVE->NVE_ENCDES == '2' )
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
If ( oModelNVE:GetValue("NVE_ENCTAB") == '1' ) .AND. ( NVE->NVE_ENCTAB == '2' )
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

If !lAviso
	Alert(cAviso)
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070DTENC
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
/*/{Protheus.doc} JA070DTREAB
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
/*/{Protheus.doc} JA070CLIEN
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

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070F3GRUPO
Rotina específica para a consulta padrão do grupo.

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070F3GRUPO()
Local lRet := .T.

If !Empty(M->NVE_CCLIEN)

	SA1->(DBSetOrder(1))
	SA1->(DBSeek(xFILIAL('SA1') + M->NVE_CCLIEN + M->NVE_LCLIEN))

	lRet := IIF(Empty(SA1->A1_GRPVEN), .T., ACY->ACY_GRPVEN == SA1->A1_GRPVEN)

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070GRUPO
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
Local cRet     := ''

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

(cResQRY)->(dbCloseArea())

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070VALNUM
Rotina utilizada para setar o grupo referente ao cliente.

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070VALNUM()
Local lRet        := .T.
Local oModelSAVE  := Nil
Local oModelNow   := FWModelActive()
Local oModel      := Nil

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
/*/{Protheus.doc} J070F3GRUPO
Rotina específica para a consulta padrão de Cliente/Loja

@author Felipe Bonvicini Conti
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070F3CLI()
Local lRet := .T.

If !Empty(M->NVE_CGRPCL)
	lRet := SA1->A1_GRPVEN == M->NVE_CGRPCL
EndIf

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
Local bFiltro
Local cFiltro   := ""

If IsInCallStack('JURA096') .Or. oModel:GetId() == "JURA096" .OR. IsInCallStack('JURA056')
	cFiltro := NVE->( dbFilter() )
	bFiltro := IIf(!Empty(cFiltro), &('{|| '+AllTrim(cFiltro)+'}'), '')
	NVE->( dbClearFilter() )
	If cNumClien == "1" // 1 - Por cliente

		NVE->(dbsetorder(1))
		IF NVE->(DBSeek(xFilial("NVE")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA')+FwFldGet('NUT_CCASO')))
			cTitulo := NVE->NVE_TITULO
		EndIf

	Else // 2 - Independente

		lRet := ExistCpo('NVE',FwFldGet('NUT_CCASO'),3)

		lRet := lRet .And. JAEXECPLAN("NUTDETAIL", "", "NUT_CCLIEN", "NUT_CLOJA", "NUT_CCASO", "NUT_CCASO")

		If lRet
			oModel:LoadValue("NUTDETAIL","NUT_DCLIEN", JurGetDados("SA1",1,XFILIAL("SA1")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA'),"A1_NOME"))
			cTitulo := JurGetDados("NVE",1,XFILIAL("NVE")+FwFldGet('NUT_CCLIEN')+FwFldGet('NUT_CLOJA')+FwFldGet('NUT_CCASO'),"NVE_TITULO")
		EndIf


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
/*/{Protheus.doc} JA070CONTR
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

				If NT0->NT0_SERTAB == "1" .And. (NT0->NT0_ATIVO == "1" .Or. _aCnt070[nI][3])
					aAdd(aTab, oModelNUT:GetValue("NUT_CCONTR"))
				EndIf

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
/*/{Protheus.doc} J70VLRAJUST
Rotina para ajuste de valor de categoria e participante

@author Felipe Bonvicini Conti
@since 23/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70VLRAJUST(cAlias, oModel)
Local nValor       := 0
Local cCateg       := ""
Local cTabela      := ""
Local lAcumulativo := .F.
Local nValor1      := ""
Local nValor2      := ""
Local cRegra       := ""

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
	EndCase

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VNV2
Rotina para validar a categoria da exceção de Exceção da Tabela de Honorários

@author Felipe Bonvicini Conti
@since 23/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VNV2(oModel, cAlias)
Local lRet := .T.
Local nI   := 0
Local oGrid

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR

	oGrid := oModel:GetModel(cAlias+"DETAIL")
	For nI := 1 to oGrid:Length()
		If !oGrid:IsDeleted(nI) .And. oGrid:GetValue(cAlias+"_REGRA", nI) == '4'
			If !Empty(oGrid:GetValue(cAlias+"_CPART", nI)) .And. Empty(oGrid:GetValue(cAlias+"_CCAT", nI))
				lRet := .F.
				JurMsgErro(STR0029) // " Exceção na Tab honorários(Participante): O valor da categoria deve estar preenchido
			EndIf						//   quando a regra estiver definida como 'Categoria' "
		EndIf
	Next
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70ATUCATEG
Rotina para atualizar os campos das categorias.

@author Felipe Bonvicini Conti
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70AtuCateg(oModel, cAlias)
Local oModelNUW  := Nil
Local oModelNV0  := Nil
Local nI         := 0
Local nLinNUWOld := 0
Local nLinNV0Old := 0

Default oModel := FWModelActive()
Default cAlias := ""

oModelNUW := oModel:GetModel("NUWDETAIL")
oModelNV0 := oModel:GetModel("NV0DETAIL")

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR // Inclusão ou Alteração

	If Empty(cAlias) .Or. cAlias == "NUW"
		nLinNUWOld := oModelNUW:nLine
		For nI := 1 to oModelNUW:GetQtdLine()
			oModelNUW:GoLine(nI)
			If !oModelNUW:IsDeleted()
				J70SetCateg("NUW", oModel)
			EndIf
		Next
		oModelNUW:GoLine(nLinNUWOld)
	EndIF

	If Empty(cAlias) .Or. cAlias == "NV0"
		nLinNV0Old := oModelNV0:nLine
		For nI := 1 to oModelNV0:GetQtdLine()
			oModelNV0:GoLine(nI)
			If !oModelNV0:IsDeleted() .And. !Empty(oModel:GetValue("NV0DETAIL", "NV0_CPART"))
				J70SetCateg("NV0", oModel)
			EndIf
		Next
		oModelNV0:GoLine(nLinNV0Old)
	EndIf

EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J70SetCateg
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
/*/{Protheus.doc} J70GATDCAT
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

	cSQL := " SELECT NUS_CCAT "
	cSQL += " FROM "+RetSqlname('NUS')+" NUS "
	cSQL += " WHERE NUS_FILIAL = '" + xFilial("NUS") +"' "
	cSQL +=   " AND NUS.D_E_L_E_T_ = ' ' "
	cSQL +=   " AND ((NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And NUS_AMFIM >= '"+FwFldGet('NV0_AMINI')+"' ) Or "
	cSQL +=        " (NUS_AMINI <= '"+FwFldGet('NV0_AMINI')+"' And (NUS_AMFIM  = '"+FwFldGet('NV0_AMFIM')+"' OR NUS_AMFIM  = '"+CriaVar("NUS_AMFIM",.F.)+"' ) ) ) "
	cSQL +=   " AND NUS_CPART = '"+FwFldGet(cAlias+"_CPART")+"' "
	aSql := JurSQL(cSQL, {"NUS_CCAT"}) //Pegar a categoria pelo histórico do participante

	cCateg := IIf(!Empty(aSql), aSql[1][1], "")
EndIf

If Empty(cCateg)
	cCateg := JurGetDados("NUR",1,XFILIAL("NUR")+FwFldGet(cAlias+"_CPART"),"NUR_CCAT")
EndIf

Return JurGetDados("NRN",1,xFilial("NRN")+cCateg,"NRN_DESC")

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VLDCP
Rotina para validar o campo de tipo de originação

@author Felipe Bonvicini Conti
@since 14/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070VLDCP(cStrunt, cCampo)
Local lRet := .T.

	lRet := JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_ATIVO','1') .AND. ( JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_TIPO','2') .OR. ;
		JAVLDCAMPO(cStrunt,cCampo,'NRI','NRI_TIPO','3') )

	If !lRet
		JurMsgErro( STR0034 ) // "Código inválido"
	EndIf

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
Local nI        := 0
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

	While !(cResQRY)->(EOF())

		nPos := 0
		For nI := 1 To oModelNUK:GetQtdLine()
			If oModelNUK:GetValue("NUK_CTIPO", nI) == (cResQRY)->NRI_COD
				nPos := nI
			EndIf
		Next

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
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VERPRE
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

(cResQRY)->( dbcloseArea() )

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J70ATUNT7
Rotina para Atualizar o valor do campo revisado da tabela NT7

@author Felipe Bonvicini Conti
@since 02/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J70ATUNT7(oModelNT7)
Local nQtd     := oModelNT7:GetQtdLine()
Local nLineOld := oModelNT7:GetLine()
Local nI       := 0

If !oModelNT7:IsEmpty()
	For nI:=1 to nQtd
		If !oModelNT7:IsDeleted(nI) .And. !oModelNT7:IsFieldUpdated("NT7_TITULO",nI)
			oModelNT7:GoLine(nI)
			oModelNT7:SetValue("NT7_REV", "2")
		EndIf
	Next
EndIf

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
Local cPerfil := '' //PROTEÇÃO - Variável utilizada na 12.1.17

If (oModel:cId != 'JURA070')			// Se o Model que vier carregado for diferente do JURA070, carrega o Modelo correspondente do JURA070
	oModel := FWLoadModel( 'JURA070' )
	oModel:Activate()
EndIf

cGrupo  := oModel:GetValue("NVEMASTER", "NVE_CGRPCL")
cClien  := oModel:GetValue("NVEMASTER", "NVE_CCLIEN")
cLoja   := oModel:GetValue("NVEMASTER", "NVE_LCLIEN")

If FindFunction("JurVldCli")
	If __ReadVar $ "M->NVE_CGRPCL"

		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"GRP")

	ElseIf __ReadVar $ "M->NVE_CCLIEN"
		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"CLI")

	ElseIf __ReadVar $ "M->NVE_LCLIEN"
		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"LOJ")
	EndIf

Else //PROTEÇÃO 12.1.17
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

	If lRet .and. IsInCallStack("JURA070") // validação para verificar se o contrato tem somente o caso em questão

		oModel    := FwModelActive()
		oModelNUT := oModel:GetModel('NUTDETAIL')
		nPos      := oModelNUT:GetLine()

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
	Local aArea       := GetArea()
	Local cQuery      := ""
	Local cQueryRes   := GetNextAlias()
	Local cCodPreTS   := ""
	Local oModel      := FwLoadModel("JURA070")
	Local lOk         := .T.
	Local cCClien     := NVE->NVE_CCLIEN
	Local cLClien     := NVE->NVE_LCLIEN
	Local cNumCas     := NVE->NVE_NUMCAS
	Local cLCPRE      := JurGetDados ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_LCPRE")
	Local cCodTS      := ''
	Local cCodTSReval := ''
	Local cCodTSPre   := ''
	Local cMsg        := ''
	Local cCodTSErro  := ''
	Local lLiberaTudo := .F.
	Local lLibAltera  := .F.
	Local lContinua   := .T.
	Local aRetBlqTS   := {}
	Local aTimeSheets := {}

	oModel:SetOperation(4)

	If ApMsgYesNo(STR0066) //"Deseja revalorizar os Time-Sheets dos casos do contrato selecionado?"

		cQuery    := " SELECT NUE.NUE_COD, NUE.NUE_CPREFT, NUE.NUE_DATATS, NUE.R_E_C_N_O_ NUERECNO" + CRLF
		cQuery    +=   " FROM " + RetSqlName("NUE") + " NUE " + CRLF
		cQuery    +=   " WHERE NUE.D_E_L_E_T_ = ' ' " + CRLF
		cQuery    +=     " AND NUE.NUE_FILIAL = '" + xFilial( "NT0" ) +"' " + CRLF
		cQuery    +=     " AND NUE.NUE_SITUAC = '1' " + CRLF
		cQuery    +=     " AND NUE.NUE_CCLIEN = '" + cCClien +"' " + CRLF
		cQuery    +=     " AND NUE.NUE_CLOJA = '" + cLClien +"' " + CRLF
		cQuery    +=     " AND NUE.NUE_CCASO = '" + cNumCas +"' " + CRLF
		cQuery    +=     " AND NUE.NUE_CPREFT > '"+ Space(TamSx3('NUE_CPREFT')[1]) +"' " + CRLF

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)
		TcSetField((cQueryRes),"NUE_DATATS","D",8,0)

		If !(cQueryRes)->(EOF())
			If cLCPRE == "1"
				If ApMsgYesNo(STR0067) // "Existe pré-fatura para este Caso. Deseja apagar a pré-fatura para efetuar a alteração?."
					While !(cQueryRes)->(EOF())
						If ASCAN(aTimeSheets, (cQueryRes)->NUE_CPREFT ) == 0
							aRetBlqTS :=  JBlqTSheet((cQueryRes)->NUE_DATATS)
							lLiberaTudo   := aRetBlqTS[1]
							lLibAltera    := aRetBlqTS[3]
							If lLiberaTudo .And. lLibAltera
								If JA202CANPF((cQueryRes)->NUE_CPREFT)
									J202HIST('5', (cQueryRes)->NUE_CPREFT , JurUsuario(__CUSERID))	//Insere o Histórico na pré-fatura // (cQueryRes)->NUE_CPREFT
									NUE->(DBGoTo((cQueryRes)->NUERECNO))
									RecLock( 'NUE', .F. )
									NUE->NUE_CPREFT:=''
									NUE->(MsUnlock())
									//Grava na fila de sincronização a alteração
									J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
									Aadd(aTimeSheets, (cQueryRes)->NUE_CPREFT)
								EndIf
							Else
								cCodPreTS := (cQueryRes)->NUE_CPREFT + CRLF
							EndIf
						EndIf
						(cQueryRes)->( dbSkip() )
					EndDo
					aTimeSheets := Nil
					lOk := .T.
				EndIf
			Else
				lOk := .F.
				JurMsgErro(STR0148) //"Não é possivel revalorizar o TSs pois há pré-fatura para o caso"\\Msg Confirmação da Valorização
			EndIf

		EndIf

		(cQueryRes)->(dbCloseArea())

		If lOk
			cQuery    := " SELECT NUE_COD, NUE_CPART2, NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, NUE_ANOMES, NUE_DATATS " + CRLF
			cQuery    +=   " FROM " + RetSqlName("NUE") + " NUE " + CRLF
			cQuery    +=  " WHERE NUE.D_E_L_E_T_ = ' ' " + CRLF
			cQuery    +=    " AND NUE.NUE_FILIAL = '" + xFilial( "NT0" )+"' " + CRLF
			cQuery    +=    " AND NUE.NUE_SITUAC = '1' "  + CRLF
			cQuery    +=    " AND NUE.NUE_CCLIEN = '" + cCClien +"' " + CRLF
			cQuery    +=    " AND NUE.NUE_CLOJA = '" + cLClien +"' " + CRLF
			cQuery    +=    " AND NUE.NUE_CCASO = '" + cNumCas +"' " + CRLF
			cQuery    +=    " AND NUE.NUE_CPREFT = '"+ Space(TamSx3('NUE_CPREFT')[1]) +"' " + CRLF

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)
			TcSetField((cQueryRes),"NUE_DATATS","D",8,0)

			While !(cQueryRes)->(EOF())
				aRetBlqTS :=  JBlqTSheet((cQueryRes)->NUE_DATATS)
				lLiberaTudo   := aRetBlqTS[1]
				lLibAltera    := aRetBlqTS[3]
				lContinua     := .T.
				If !lLiberaTudo .And. !lLibAltera
					cCodTS += AllTrim((cQueryRes)->NUE_COD)+ CRLF
					(cQueryRes)->( dbSkip() )
					Loop
				EndIf

				dbSelectarea('NUE')
				If NUE->(dbSeek(xFilial('NUE') + (cQueryRes)->NUE_COD) ) .AND. NUE->NUE_SITUAC == '1'

					If !Empty(NUE->NUE_CPREFT)
						lContinua := !(JurGetDados("NX0", 1, xFilial("NX0") + aTimeSheets[nI,2], "NX0_SITUAC") $ "C|F")
					EndIf

					If lContinua
						// Revaloriza TS - não considera o parâmetro
					aResult:= JURA200((cQueryRes)->NUE_COD, (cQueryRes)->NUE_CPART2, (cQueryRes)->NUE_CCLIEN, (cQueryRes)->NUE_CLOJA, (cQueryRes)->NUE_CCASO, (cQueryRes)->NUE_ANOMES)

					If Len(aResult) == 3 .And. Empty(aResult[2]) .And. Empty(aResult[3])
						cCodTSErro +=  (cQueryRes)->NUE_COD + CRLF
					Else
						If (NUE->NUE_VALORH != aResult[2]) .Or. (NUE->NUE_CCATEG != aResult[3])
							cCodTSReval += (cQueryRes)->NUE_COD + CRLF

							RecLock("NUE",.F.)
							NUE->NUE_CMOEDA := aResult[1]
							NUE->NUE_VALORH := aResult[2]
							NUE->NUE_VALOR  := aResult[2]*NUE->NUE_TEMPOR
							NUE->NUE_CCATEG := aResult[3]
							NUE->(MsUnlock())

							// Grava na fila de sincronização
							J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
						EndIf
					EndIf
					Else
						cCodTSPre += AllTrim((cQueryRes)->NUE_COD)+ CRLF
					EndIf
				EndIf

				(cQueryRes)->( dbSkip() )
			EndDo
			(cQueryRes)->(dbCloseArea())

			If ! Empty(cCodTSPre)
				cMsg := STR0159 + CRLF + AllTrim(cCodTSPre) + CRLF  // "Não foi possível a revalorização dos seguintes Time Sheets devido a vínculo com pré-fatura em revisão :"
			EndIf

			If ! Empty(cCodTSReval)
				cMsg := STR0085 + ": " + CRLF + AllTrim(cCodTSReval) + CRLF // "Time Sheet revalorizado"
			EndIf

			If ! Empty(cCodPreTS)
				cMsg += STR0149 + cCodPreTS + CRLF // "Por falta de permissão não será possível alterar e revalorizar os seguintes Time Sheets em Pré-Fatura: "
			EndIf

			If ! Empty(cCodTS)
				cMsg += STR0139 + cCodTS + CRLF // "Por falta de permissão não será possível alterar e revalorizar os seguintes Time Sheets: "
			EndIf

			If ! Empty(cCodTSErro)
				cMsg += STR0068 + CRLF + cCodTSErro // Erro na valorização do Time Sheet
			EndIf

			If ! Empty(cMsg)
				JurErrLog(cMsg,STR0140) // "Atenção"
			Else
				MsgInfo(STR0141,STR0140) //   "Não há dados para revalorização de Time Sheets." ### "Atenção"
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
Local nLineNWL  := oModelNWL:nLine
Local cReg      := JurGetDados("NWL",1 ,xFilial('NWL') + oModelNWL:GetValue("NWL_COD",nLineNWL),"NWL_CCLIEN")

If oModelNWL:GetOperation()== 4 .And. !Empty(cReg) .And. FwfldGet("NVE_EXITO") == "1" .And. !oModelNWL:IsDeleted()
	If oModelNWL:IsUpdated()
		JurMsgErro(STR0076) //"Para alterar a Condição de Êxito é necessário apagar todos os registro e inserir novamente"
		lRet := .F.
	EndIF
EndIf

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

			cQuery := " select count(NUT.R_E_C_N_O_) as QTDE" + CRLF
			cQuery += " from " + RetSqlName("NUT") + " NUT" + CRLF
			cQuery += " where NUT.NUT_FILIAL = '" + xFilial("NUT") + "'" + CRLF
			cQuery +=   " and NUT.NUT_CCONTR = '" + cCurrContr + "'" + CRLF
			cQuery +=   " and not (NUT.NUT_CCLIEN = '" + oView:GetValue("NUT_CCLIEN") + "'" + CRLF
			cQuery +=             " and NUT.NUT_CLOJA = '" + oView:GetValue("NUT_CLOJA") + "'" + CRLF
			cQuery +=             " and NUT.NUT_CCASO = '" + oView:GetValue("NUT_CCASO") + "')" + CRLF
			cQuery +=   " and NUT.D_E_L_E_T_ = ' '" + CRLF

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

@Param cGetGrup - Texto contendo o Grupo do cliente para o filtro
@Param cGetClie - Texto contendo o Código do cliente para o filtro
@Param cGetLoja - Texto contendo o Loja do cliente para o filtro
@Param lSemCon  - Filtro de casos sem contrato
@Param lCobHora - Filtro de casos por hora sem contrato
@Param lCobDesp - Filtro de casos com despesas sem contrato
@Param lCobTab  - Filtro de casos com tabelados sem contrato
@Param dDtIni -   Filtro de casos por data de entrada inicial
@Param dDtFim  -  Filtro de casos por data de entrada final

@author Clóvis Teixeira
@since 02/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070NoCont(cGetGrup, cGetClie, cGetLoja, lSemCon, lCobHora, lCobDesp, lCobTab, dDtIni, dDtFim)
Local lRet       := .T.
Local nI         := 0
Local aFields    := {}
Local aOrder     := {}
Local aCoors     := {}
Local aTabTmp    := {}
Local oDlg       := Nil
Local oColumn    := Nil
Local cTabTmp    := ''
Local aIndex     := {}
Local cQryNCnt   := ''
Local oTempTbCnt := Nil //Tabela temporária a ser criada
Local oBrwNCnt   := Nil
Local aStruAdic  := {}
Local aTmpFld    := {}
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

Begin Sequence
	If !lSemCon .And. !lCobHora .And. !lCobDesp .And. !lCobTab
		lRet := .F.
		JurMsgErro(STR0153,,STR0133) //#"Nenhuma opção foi selecionada."  ##"Necessário marcar ao menos uma das situações."
		Break
	EndIf

	Aadd(aStruAdic, { STR0129, STR0129, "C", 100, 0,"@XS100"})

	cQryNCnt := JA070QRY( lSemCon, lCobHora, lCobDesp, lCobTab, cGetGrup, cGetClie, cGetLoja, dDtIni, dDtFim)
	aTabTmp  := JurCriaTmp(GetNextAlias(),cQryNCnt,"NVE",, aStruAdic)

	oTempTbCnt := aTabTmp[1]
	aTmpFld    := aTabTmp[2]
	aOrder     := aTabTmp[3]
	cTabTmp    := oTempTbCnt:GetAlias()

	//Remover campos do browser
	Iif(cLojaAuto == "1" ,AEVAL(aTmpFld , {|aX| Iif (aX[1] $ "NVE_LCLIEN||NVE_CLJNV " ,,Aadd(aFields,aX))}), aFields := aTmpFld)

	If !(cTabTmp)->(EOF())
		aCoors  := FWGetDialogSize( oMainWnd )
		Define MsDialog oDlg Title STR0124 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] STYLE nOR(WS_VISIBLE,WS_POPUP) Pixel //"Casos sem vínculo com contrato"

		//-------------------------------------------------------------------
		// Define o Browse
		//-------------------------------------------------------------------
		Define FWFormBrowse oBrwNCnt DATA TABLE ALIAS (cTabTmp) DESCRIPTION STR0090 SEEK ACTION { |oSeek| MySeek(oSeek, oBrwNCnt) } SEEK ORDER aOrder NO LOCATE Of oDlg
		oBrwNCnt:SetAlias( cTabTmp )
		oBrwNCnt:SetTemporary(.T.)
		oBrwNCnt:SetDBFFilter(.T.)
		oBrwNCnt:SetUseFilter()
		oBrwNCnt:SetFieldFilter(aFields)

		//-------------------------------------------------------------------
		// Adiciona as colunas do Browse
		//-------------------------------------------------------------------
		oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0125 + "',100)", "RED"    , STR0125 )
		oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0126 + "',100)", "BLUE"   , STR0126 )
		oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0127 + "',100)", "HGREEN" , STR0127 )
		oBrwNCnt:AddLegend( "" + STR0129 + " == PADR('" + STR0128 + "',100)", "ORANGE" , STR0128 )

		For nI := 1 To Len( aFields )
			ADD COLUMN oColumn DATA &('{|| ' + aFields[nI][1] + '}') Title aFields[nI][2]  PICTURE aFields[nI][6] Of oBrwNCnt
		Next nI

		//-------------------------------------------------------------------
		// Adiciona os botoes do Browse
		//-------------------------------------------------------------------
		ADD Button oBtVisual  Title STR0002 Action {||JA070VNVE((cTabTmp)->(NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS) , 1)} OPERATION MODEL_OPERATION_VIEW Of oBrwNCnt //"Visualizar"
		ADD Button oBtAltera  Title STR0004 Action {||JA070VNVE((cTabTmp)->(NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS) , 4)} OPERATION MODEL_OPERATION_UPDATE Of oBrwNCnt //"Alterar"
		ADD Button oBtRefresh Title STR0134 Action {||JA070ATU(aStruAdic, cQryNCnt, @oBrwNCnt, @oTempTbCnt) } OPERATION MODEL_OPERATION_VIEW Of oBrwNCnt //"Atualizar"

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
		JurMsgErro(STR0132,,STR0154) //# "Não há casos a serem exibidos." ## "Verifique os filtros selecionados."
	EndIf

oTempTbCnt:Delete()

End Sequence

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
Local oModel    := FwModelActive()
Local oModelNWL := oModel:GetModel("NWLDETAIL")
Local oModelNVE := oModel:GetModel("NVEMASTER")
Local nQtdNWL   := oModelNWL:getQtdLine()
Local aCondEx   := {}
Local nQtdeGrid := 0
Local nI        := 0
Local nY        := 0
Local lRet      := .T.
Local cCondExi  := oModelNWL:GetValue('NWL_CONDEX')

For nI := 1 To nQtdNWL
	If !oModelNWL:IsDeleted( nI ) .And. !Empty(oModelNWL:GetValue('NWL_CONDEX',nI))
		nQtdeGrid += 1
		aAdd(aCondEx, oModelNWL:GetValue('NWL_CONDEX', nI))
	EndIf
Next nI

If nQtdeGrid == 0 .and. (oModelNVE:GetValue('NVE_EXITO') == '1' )
	JurMsgErro(STR0075)// "Se possuir Êxito no caso, é necessário preencher a aba "+STR0016+"!"
	lRet := .F.
EndIf

If lRet
	if nQtdeGrid > 1 .And. !(oModelNWL:GetValue('NWL_CONDEX') $ "2,3")
		JurMsgErro(STR0077)//"Campo Cond. Êxito(NWL_CONDEX) com as opções 1,4 e 5 não pode conter mais de uma linha"
		lRet := .F.
	Endif
Endif

If lRet .And. !JA070VlCodEx(aCondEx) //(oModelNWL:GetValue('NWL_CONDEX') $ "2,3")
	JurMsgErro(STR0079)//"As linhas na Condição Êxito não pode conter itens diferentes"
	lRet := .F.
EndIf

If lRet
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
			EndIf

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
			EndIf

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
Local nQtdNWL   := oModelNWL:getQtdLine()
Local nQtdeGrid := 0
Local nI        := 0
Local lRet      := .F.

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
/*/{Protheus.doc} J070CPYCnt(oModel)
Rotina para guardar as informações dos vinvulos de contratos"

@Param  oModel  Modelo de dados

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
Local aSaveLines  := FWSaveRows()
Local aArea       := GetArea()
Local oModelNUT   := oModel:GetModel("NUTDETAIL")
Local nQtdLn	  := oModelNUT:GetQtdLine()
Local nNUT		  := 0
Local cContr	  := ""
Local cCClien	  := ""
Local cLClien	  := ""
Local cNumCas	  := ""
Local lCntNovo	  := .F.

_aCnt070 := {}

For nNUT := 1 to nQtdLn

	cContr	:= oModelNUT:GetValue("NUT_CCONTR", nNUT)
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
Return  lRet		Se tiverem mais casos no contrato rentorna .F.
					caso contrario retorna .T.

@author Luciano Pereira dos Santos
@since 28/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070UltCs(cCClien, cLClien, cNumCas, cContr,lnAtivo)
Local lRet      := .F.
Local aArea     := GetArea()
Local cQuery    := ""
Local cQueryRes := GetNextAlias()

cQuery := " SELECT NUT.R_E_C_N_O_ " + CRLF
cQuery +=   " FROM " + RetSqlName("NUT") + " NUT, " + CRLF
cQuery +=        " " + RetSqlName("NT0") + " NT0 " + CRLF
cQuery +=     " WHERE NUT.NUT_FILIAL = '" + xFilial( "NUT" ) +"' " + CRLF
cQuery +=       " AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) +"' " + CRLF
cQuery +=       " AND NUT.NUT_CCONTR = '" + cContr  +"' " + CRLF
cQuery +=       " AND NT0.NT0_COD = NUT.NUT_CCONTR " + CRLF
cQuery +=       " AND (NOT (NUT.NUT_CCLIEN = '" + cCClien + "' " + CRLF
cQuery +=                 " AND NUT.NUT_CLOJA = '" + cLClien + "' " + CRLF
cQuery +=                 " AND NUT.NUT_CCASO = '" + cNumCas + "') " + CRLF
If lnAtivo
	cQuery +=               " OR NT0.NT0_ATIVO = '2' " + CRLF
EndIf
cQuery +=           " )" + CRLF
cQuery +=       " AND NUT.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=       " AND NT0.D_E_L_E_T_ = ' ' " + CRLF

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)

lRet := (cQueryRes)->(EOF())

(cQueryRes)->(dbCloseArea())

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
Local aArea  := GetArea()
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
				J170GRAVA("NT0", xFilial("NT0") + NT0->NT0_COD, "4")
			EndIf
		EndIf
	Next nI

	NT0->(DbCloseArea())

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070VldPerc

@author Totvs
@since 25/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070VldPerc(oModel, cCpoMarca, cCpoTipo, cCpoTipoD, cCpoPerc, cCpoPart)
Local cMsg        := ""
Local nQdtLinha   := 0
Local nLinha      := 0
Local aParticip   := {}
Local nPercent    := 0
Local nAtOld      := oModel:nLine
Local lRet        := .T.
Local cIncSocio   := ""
Local cSocio      := ""
Local nTamDec     := TamSX3("NRI_SOMAOR")[2]
Local lArredondar := SuperGetMV("MV_JARPART",.F.,"2") == '1' //Arredondar participação? 1 - Sim; 2 - Não.
Local nTotPerc    := 0
Local nTotPartic  := 0

nQdtLinha := oModel:GetQtdLine()
If nQdtLinha > 0
	cMsg := STR0036 +CRLF
	For nLinha := 1 to nQdtLinha
		oModel:GoLine(nLinha)
		If !oModel:IsDeleted()
			cIncSocio := JurGetDados('NRI',1,xFilial('NRI')+ FwFldGet(cCpoTipo,nLinha), 'NRI_INCSOC' )
			If cIncSocio == '1'
				cSocio := JurGetDados('NUR',1,xFilial('NUR')+ FwFldGet(cCpoPart,nLinha), 'NUR_SOCIO' )
				If cSocio <> '1'
					lRet := .F.
					If at( allTrim( FwFldGet(cCpoTipo,nLinha) ) , cMsg ) == 0
						cMsg +=  allTrim( FwFldGet(cCpoTipo,nLinha) + " - " + FwFldGet(cCpoTipoD,nLinha) ) + ". "+CRLF
					EndIf
				EndIf
			EndIf
		EndIf
	Next
EndIf

If nQdtLinha > 0 .and. lRet
	For nLinha := 1 to nQdtLinha
		oModel:GoLine( nLinha )
		If !Empty(FwFldGet(cCpoTipo,nLinha))
			nPos := aScan( aParticip, { |aX| aX[2] == FwFldGet(cCpoTipo,nLinha)} )

			If !oModel:IsDeleted()
				If nPos > 0
					aParticip[nPos][3] := aParticip[nPos][3] + FwFldGet(cCpoPerc,nLinha)
				Else
					aAdd( aParticip,  { FwFldGet(cCpoMarca, nLinha), allTrim( FwFldGet(cCpoTipo,nLinha) ) , FwFldGet(cCpoPerc,nLinha), allTrim( FwFldGet(cCpoTipoD,nLinha) )  } )
				EndIf
			EndIf
		EndIF
	Next
	cMsg := STR0037 + CRLF
	nQdtLinha := Len(aParticip)
	If nQdtLinha > 0
		For nLinha := 1 to  nQdtLinha
			nPercent := JurGetDados('NRI',1,xFilial('NRI')+ aParticip[nLinha][2], 'NRI_SOMAOR' )
			If nPercent > 0
				nTotPartic := aParticip[nLinha][3]
				nTotPerc   := Iif(lArredondar, Round(aParticip[nLinha][3], nTamDec), aParticip[nLinha][3])
				IF nPercent <> nTotPerc
					lRet := .F.
					cMsg +=  aParticip[nLinha][2] + " - " + aParticip[nLinha][4] + " -> "+ AllTrim(str(nPercent)) + "%. "  +CRLF
				EndIF
			EndIf
		Next

		If lRet .And. nTotPartic > 100
			lRet := .F.
			cMsg :=  STR0100 + cValToChar(nTotPartic)	//"A soma de participação deve ser menor ou igual a 100%. Valor atual: "
		EndIf
	EndIf
EndIf
oModel:GoLine( nAtOld )

cMsg :=	IIF(lRet, "", cMsg)

Return cMsg

//-------------------------------------------------------------------
/*/{Protheus.doc} J070VldMarc

@author Totvs
@since 25/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070VldMarc(oModelNVF)
Local cRet      := ""
Local nI        := 0
Local nJ        := 0
Local nQtdNVF   := oModelNVF:GetQtdLine()
Local aPeriodo  := {}
Local aTipos    := {}
Local aAux      := {}
Local aRet      := {}
Local nAtual    := 0
Local nQtdPerio := 0
Local nQtdTipos := 0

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

	nQtdTipos := Len(aTipos)
	nQtdPerio := Len(aPeriodo)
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

//-------------------------------------------------------------------
/*/{Protheus.doc} J070VldTp
Rotina para validar o periodo

@author Totvs
@since 25/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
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

//-------------------------------------------------------------------
/*/{Protheus.doc} J070GetDts
Rotina para retornar a quantidade de mes entre datas

@author Totvs
@since 25/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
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

EndDo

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
Local lRet    := .F.
Local aAux    := {}
Local cCpos   := "NVE_PESO,NVE_TPHORA,NVE_VLHORA,NVE_CTABH,NVE_CTABS,NVE_CESCRI,NVE_DESPAD,NVE_CIDIO,NVE_ENCHON,NVE_ENCDES,NVE_ENCTAB,NVE_LANTS,NVE_LANDSP,NVE_LANTAB"
Local cGrids  := "NUTDETAIL,NUUDETAIL"
Local nI      := 0
Local nY      := 0
Local nQtdMdl := 0
Local oMdlAux := Nil

aAux := StrTokArr(cCpos,",")

For nI := 1 To Len(aAux)
	If lRet := oModel:IsFieldUpdated( "NVEMASTER", aAux[nI] )
		Exit
	EndIf
Next nI

If !lRet
	aAux := StrTokArr(cGrids,",")

	For nI := 1 To Len(aAux)
		oMdlAux := oModel:GetModel(aAux[nI])

		nQtdMdl := oMdlAux:GetQtdLine()

		For nY := 1 To nQtdMdl

			If oMdlAux:IsDeleted(nY) .Or. oMdlAux:IsUpdated(nY) .Or.;
				(oMdlAux:IsInserted(nY) .And. !oMdlAux:IsEmpty(nY))
				lRet := .T.
				Exit
			EndIf

		Next nY

	Next nI

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070PreFt(oModel)
Função para exbir as pré-fatura que estao associadas ao caso
e nao sofrerão alteração.

@author Luciano Pereira dos Santos
@since 23/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J070PreFt(oModel)
Local oMoldelNVE := oModel:GetModel("NVEMASTER")
Local cClient    := oMoldelNVE:GetValue("NVE_CCLIEN")
Local cLoja      := oMoldelNVE:GetValue("NVE_LCLIEN")
Local cCaso      := oMoldelNVE:GetValue("NVE_NUMCAS")
Local aCodPre    := {}
Local cQuery     := ""
Local cMsgErr    := ""
Local nFor       := 0
Local nLenCod    := 0

If J70AltCas(oModel)

	cQuery := " Select NX0.NX0_COD" + CRLF
	cQuery += " from " + RetSqlName("NX1") + " NX1 " + CRLF
	cQuery +=    " inner join " + RetSqlName("NX0") + " NX0 " + CRLF
	cQuery +=             " on( NX0.NX0_FILIAL = '" + xFilial("NX0") + "'" + CRLF
	cQuery +=                 " and NX0.NX0_COD = NX1.NX1_CPREFT" + CRLF
	cQuery +=                 " and NX0.NX0_SITUAC in ('1','2','3','4','5')" + CRLF
	cQuery +=                 " and NX0.D_E_L_E_T_ = ' ')" + CRLF
	cQuery += " where NX1.NX1_FILIAL = '" + xFilial("NX1") + "'" + CRLF
	cQuery +=   " and NX1.NX1_CCLIEN = '" + cClient + "'" + CRLF
	cQuery +=   " and NX1.NX1_CLOJA = '" + cLoja + "'" + CRLF
	cQuery +=   " and NX1.NX1_CCASO = '" + cCaso + "'" + CRLF
	cQuery +=   " and NX1.D_E_L_E_T_ = ' '" + CRLF
	cQuery += " group by NX0.NX0_COD" + CRLF
	cQuery += " order by NX0.NX0_COD" + CRLF

	aCodPre := JurSQL(cQuery,{"NX0_COD"})
	nLenCod := Len(aCodPre)

	If nLenCod > 0
		cMsgErr := STR0103 //"Atenção: as alterações feitas não refletirão na(s) pré-fatura(s) em aberto: "
		For nFor := 1 To nLenCod
			cMsgErr += aCodPre[nFor][1] + Iif(nFor < nLenCod , ", ", ".")
		Next nFor
		If !(__InMsgRun)
			MsgAlert(cMsgErr)
		EndIf
	EndIf

EndIf

Return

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
Local nQtd         := 0
Local nI           := 0
Local cMsg         := ""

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
Local aTmpCps    := {}
Local aStru      := {}
Local aAux       := {}
Local cRotina    := "" //'MotEnc'
Local aFields    := {}
Local aTmpFld    := {}
Local oBrw
Local oColumn
Local oDlg
Local oTela
Local oPnlBrw
Local oPnlRoda
Local bConfir    := {||}
Local oLayer     := FWLayer():new()
Local oMainColl  := Nil
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

	Define MsDialog oDlg FROM 0, 0 To 400, 600 Title STR0110 Pixel /*style DS_MODALFRAME*/ //"Casos remanejados e não revisados"

	oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
	oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
	oMainColl := oLayer:GetColPanel( 'MainColl' )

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
		aAdd( aTmpCps, aAux )

		aAux := AvSX3( aStru[nI][1] )
		aAdd( aTmpFld, {aStru[nI][1], ; // X3_CAMPO
		                RetTitle(aStru[nI][1]), ; // X3_TITULO
		                aAux[2], ; // X3_TIPO
		                aAux[3], ; // X3_TAMANHO
		                aAux[4], ; // X3_DECIMAL
		                aAux[7]  ; // X3_PICTURE
		                } )

	Next

	If(cLojaAuto = "1")
		AEVAL(aTmpFld , {|aX| Iif ("NVE_LCLIEN" != aX[1],Aadd(aFields  ,aX),)})
		AEVAL(aTmpCps , {|aX| Iif ("NVE_LCLIEN" != aX[1],Aadd(aCampos  ,aX),)})
	Else
		aFields := aTmpFld
		aCampos := aTmpCps
	EndIf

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

	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	bConfir := {|| JA070ALT( (cTrab)->NVE_CCLIEN, (cTrab)->NVE_LCLIEN, (cTrab)->NVE_NUMCAS ), oBrw:Refresh(.T.)}

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar;
				(oDlg,;
				 bConfir,; //Confirma
				{|| oDlg:End() },; //Sair
				, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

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

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070MsgRun
Função utilizada alterar a variavel __InMsgRun.

@author TOTVS
@since 11/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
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
Local lRet      := .T.
Local oModel    := Nil
Local oModelXXX := Nil
local cTab      := ''

oModel := FWModelActive()

If !Empty(cCampo)
	cCampo := Iif( VALTYPE(cCampo) != 'C', ALLTRIM(STR(cCampo)),ALLTRIM(cCampo))
EndIf

If !Empty(cCampo).And.Len(cCampo)> 3 .And. oModel != NIL

	cTab := LEFT(cCampo,3)
	If !Empty(cTab)
		oModelXXX  :=  oModel:GetModel(cTab+'DETAIL') // GRID CORRESPONDENTE PARA VERICAÇÃO DE ACORDO COM O PARAMETRO

		Do Case

		Case (oModelXXX:GetValue(cTab+"_VALOR2") < 0) .And.(oModelXXX:GetValue(cTab+"_REGRA") == '3')
			lRet := .F.
			JurMsgErro(i18N(STR0113+'#1'+STR0114,{Alltrim(RetTitle(cCampo))}  ))	// "Para o tipo de Regra 'Fixo', o valor ajustado ("+ cCampo +") deverá ser positivo !"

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
Local lRet      := .T.
Local oModel    := FWModelActive()
Local cCampo    := ''
Local oModelXXX := Nil

Default cTab := ""
cTab := Alltrim(cTab)

	Do Case

		Case ( __READVAR $ 'M->NV2_REGRA')
			oModelXXX	:= oModel:GetModel("NV2DETAIL")

			If (oModelXXX:GetValue("NV2_REGRA") == '4')
				oModelXXX:Activate()

				If !(oModel:ClearField(oModelXXX:getId(), "NV2_VALOR2"))  // Limpa o conteudo do campo VlrAjuste NV2_Valor2
					lRet := .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV2_VALOR2')))
				EndIF

				If LEN(cTab) > 4.And. Empty(oModelXXX:GetValue(cCampo))   // Se a quantidade de caracteres do parametro for maior que 4, significa que é o nome do campo para verificação
					lRet	:= .F.
					JurMsgErro( i18N(STR0119 + '#1' + " !",{Alltrim(RetTitle(cCampo))})) //"Favor preencher o campo " + '#1' + " !",{Alltrim(RetTitle(cCampo))}
				EndIF

			Else
				IF !(oModel:ClearField(oModelXXX:getId(), "NV2_CCAT" )) //Limpa o codigo de categoria
					lRet	:= .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV2_CCAT')))
				EndIf

				If !(oModel:ClearField(oModelXXX:getId(), "NV2_DCAT" )) // Limpa a descrição de categoria
					lRet	:= .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV2_DCAT')))
				EndIf
			END

		Case ( __READVAR $ 'M->NV0_REGRA')
			oModelXXX	:= oModel:GetModel("NV0DETAIL")

			If (oModelXXX:GetValue("NV0_REGRA") == '4')
				oModelXXX:Activate()

				If !(oModel:ClearField(oModelXXX:getId(), "NV0_VALOR2")) // Limpa o conteundo do campo VlrAjuste NV0_Valor2
					lRet := .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV0_VALOR2')))
				EndIF

				If !(oModel:ClearField(oModelXXX:getId(), "NV0_VALOR3")) // Limpa o conteundo do campo VlrAjustado NV0_Valor3
					lRet := .F.
					JurMsgErro(STR0121 + Alltrim(RetTitle('NV0_VALOR3')))
				EndIF

				If LEN(cTab) > 4.And. Empty(oModelXXX:GetValue(cCampo)) // OBS: Se a quantidade de caracteres do parametro for maior que 4, significa que é o nome do camp para verificação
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

				If !(oModel:ClearField(oModelXXX:getId(), "NV0_VALOR2")) // Limpa o conteundo do campo VlrAjuste NV0_Valor2
					lRet := .F.
					JurMsgErro(STR0121 + Iif(cTab == 'NV0', Alltrim(RetTitle('NV0_VALOR2')),Alltrim(RetTitle('NV2_VALOR2'))))
				EndIF

				If (Empty(oModelXXX:GetValue(cCampo)))
					lRet	:= .F.
					JurMsgErro( i18N(STR0119 + '#1' + " !",{Alltrim(RetTitle(cCampo))}) ) //"Favor preencher o campo " + '#1' + " !",{Alltrim(RetTitle(cCampo))}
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

@Params  cChave   Chave Tabela NVE Ordem 1
@Params  nModo    Alteração (4) ou Visualização (1)

@author Cristina Cintra
@since 09/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070VNVE(cChave, nModo )
Local aArea    := GetArea()
Local aAreaNVE := NVE->(GetArea())
Local cMsg     := STR0007 //"Caso"

Default nModo := 1 //Visualizar

oBrowse:CleanFilter() // Remover filtros do Browse principal.

NVE->(DbSetOrder(1)) // NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
If NVE->(dbSeek(cChave))
	If nModo == 1
		MsgRun(STR0088, cMsg,{|| FWExecView(STR0002, 'JURA070', 1,, { || lOk := .T., lOk }) }) //#Carregando... ##"Visualizar"
	ElseIf nModo == 4
		MsgRun(STR0088, cMsg,{|| FWExecView(STR0004, 'JURA070', 4,, { || lOk := .T., lOk }) }) //#Carregando... ##"Alterar"
	EndIf
Else
	JurMsgErro( STR0131 ) //"Caso não encontrado!"
EndIf

RestArea( aAreaNVE )
RestArea( aArea )
oBrowse:ExecuteFilter() //Retorna os filtros do Browse princípal

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070QRY()
Função para retornar a query que será utilizada na montagem e validação
da tela Casos sem contratos

@Param  lSemCon     Casos cobráveis sem contrato vinculado
@Param  lCobHora    Caso que permite faturamento de TS, sem vínculo a contrato que cobre hora
@Param  lCobDesp    Caso que permite faturamento de Despesa, sem vínculo a contrato que cobre despesa
@Param  lCobTab     Caso que permite faturamento de Tabelado, sem vínculo a contrato que cobre tabelado
@Param  cGetGrup    Texto com Grupo (filtro da tela)
@Param  cGetClie    Texto com o Cliente (filtro da tela)
@Param  cGetLoja    Texto com a Loja (filtro da tela)
@Param  dDtIni      Data com data de entrada incial para o filtro
@Param  dDtFim      Data com data de entrada final para o filtro

@author Bruno Ritter
@since 21/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070QRY( lSemCon, lCobHora, lCobDesp, lCobTab, cGetGrup, cGetClie, cGetLoja, dDtIni, dDtFim)
Local cQuery     := ""
Local nI         := 0
Local cDtIni     := DTOS(dDtIni)
Local cDtFim     := DTOS(dDtFim)
Local cFilPrd    := ""
Local cRelQry    := ""
Local cSelcQry   := ""

//-------------------------------------------------------------------
//Campos select
//-------------------------------------------------------------------
cSelcQry := "Select "+CRLF
cSelcQry += " NVE_FILIAL, NVE_CGRPCL, NVE_CCLIEN, NVE_LCLIEN, NVE_NUMCAS,"+CRLF
cSelcQry += " NVE_TITULO, NVE_CCLINV, NVE_CLJNV, NVE_CCASNV,"+CRLF
cSelcQry += JurCaseCB({'NVE_SITUAC'}) //Criar Case com campo cBox
cSelcQry += " A1_NOME NVE_DCLIEN, "+CRLF
cSelcQry += " CASE" //Tratamento para caso a descrição do grupo for null
cSelcQry +=     " WHEN ACY_DESCRI IS NULL THEN ' ' "+CRLF
cSelcQry +=     " ELSE ACY_DESCRI "+CRLF
cSelcQry += " END NVE_DGRPCL "+CRLF

//-------------------------------------------------------------------
//Relacionamento
//-------------------------------------------------------------------
cRelQry += " FROM "+RetSqlName("NVE")+" NVE" +CRLF
cRelQry += " INNER JOIN "+RetSqlName("SA1")+" SA1" +CRLF
cRelQry +=       " ON NVE.NVE_CCLIEN = SA1.A1_COD" +CRLF
cRelQry +=       " AND NVE.NVE_LCLIEN = SA1.A1_LOJA " +CRLF
cRelQry +=       " AND SA1.D_E_L_E_T_ = ' ' " +CRLF
cRelQry += " LEFT JOIN "+RetSqlName("ACY")+" ACY" +CRLF
cRelQry +=       " ON NVE.NVE_CGRPCL = ACY.ACY_GRPVEN" +CRLF
cRelQry +=       " AND ACY.D_E_L_E_T_ = ' ' " +CRLF
cRelQry += " LEFT JOIN "+RetSqlName("NUT")+" NUT" +CRLF
cRelQry +=       " ON NUT.NUT_CCLIEN = NVE.NVE_CCLIEN" +CRLF
cRelQry +=       " AND NUT.NUT_CLOJA = NVE.NVE_LCLIEN" +CRLF
cRelQry +=       " AND NUT.NUT_CCASO = NVE.NVE_NUMCAS" +CRLF
cRelQry +=       " AND NUT.D_E_L_E_T_ = ' ' " +CRLF
cRelQry +=       " AND NUT.NUT_FILIAL = '" + xFilial("NUT") + "' " +CRLF
cRelQry += " LEFT JOIN "+RetSqlName("NT0")+" NT0" +CRLF
cRelQry +=       " ON NT0.NT0_COD = NUT.NUT_CCONTR" +CRLF
cRelQry +=       " AND NT0.D_E_L_E_T_ = ' ' " +CRLF
cRelQry +=       " AND NT0.NT0_FILIAL = '" + xFilial("NT0") + "' " +CRLF

//-------------------------------------------------------------------
// Filtros Padrões da query
//-------------------------------------------------------------------
Iif (!Empty(cGetGrup), cFilPrd += " AND NVE.NVE_CGRPCL = '" +cGetGrup+"' " +CRLF, ) //Grupo
Iif (!Empty(cGetClie), cFilPrd += " AND NVE.NVE_CCLIEN = '" +cGetClie+"' " +CRLF, ) //Cliente
Iif (!Empty(cGetLoja), cFilPrd += " AND NVE.NVE_LCLIEN = '" +cGetLoja+"' " +CRLF, ) //Loja
Iif (!Empty(cDtIni)  , cFilPrd += " AND NVE.NVE_DTENTR >= '"+cDtIni+  "' " +CRLF, ) //Data Inicio
Iif (!Empty(cDtFim)  , cFilPrd += " AND NVE.NVE_DTENTR <= '"+cDtFim+  "' " +CRLF, ) //Data Fim
cFilPrd += " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' " +CRLF
cFilPrd += " AND NVE.D_E_L_E_T_ = ' ' " +CRLF

//-------------------------------------------------------------------
// Criando a Query
//-------------------------------------------------------------------
If lSemCon
	//Casos cobravéis sem contrato vinculado
	cQuery := cSelcQry
	cQuery += ", '"+StrTran(STR0125,",","-")+"' "+STR0129+" "  +CRLF   //Status
	cQuery += cRelQry // From e Joins

	cQuery += " WHERE NVE.NVE_COBRAV = '1' " +CRLF
	cQuery += cFilPrd //Filtros Padrões
	cQuery += " AND ( " +CRLF
	cQuery +=           " NUT.R_E_C_N_O_ IS NULL " +CRLF //Sem contrato
	cQuery +=        " OR NT0.NT0_SIT = '1' " +CRLF   //Provisório
	cQuery +=        " OR NT0.NT0_ATIVO = '2' " +CRLF //Inativo
	cQuery +=      " ) " +CRLF
EndIf

If lCobHora
	//Caso por hora, mas com o contrato com honorarios diferente de por hora
	Iif (!Empty(cQuery), cQuery += " UNION " +CRLF, )

	cQuery += cSelcQry
	cQuery += ", '"+StrTran(STR0126,","," -")+"' "+STR0129+" "  +CRLF  //Status
	cQuery += cRelQry // From e Joins
	cQuery += " INNER JOIN "+RetSqlName("NRA")+" NRA" +CRLF
	cQuery +=       " ON NRA.NRA_COD = NT0.NT0_CTPHON" +CRLF
	cQuery +=       " AND NRA.D_E_L_E_T_ = ' ' " +CRLF
	cQuery +=       " AND NRA.NRA_FILIAL = '" + xFilial("NRA") + "' " +CRLF

	cQuery += " WHERE NVE_LANTS = '1' " +CRLF
	cQuery += " AND NVE_ENCHON = '2' " +CRLF
	cQuery += " AND NVE_COBRAV = '1' " +CRLF
	cQuery += " AND NT0.NT0_SIT = '2' " +CRLF   //Definitivo
	cQuery += " AND NT0.NT0_ATIVO = '1' " +CRLF //Ativo
	cQuery += " AND (NRA.NRA_COBRAH = '2' OR NT0.NT0_ENCH = '1') " +CRLF
	cQuery += cFilPrd //Filtros Padrões

EndIf

If lCobDesp
	//Caso com Despesa, verifica se está vinculado a algum contrato que cobre Despesas
	Iif (!Empty(cQuery), cQuery += " UNION " +CRLF, )

	cQuery += cSelcQry
	cQuery += ", '"+StrTran(STR0127,","," -")+"' "+STR0129+" "  +CRLF //Status
	cQuery += cRelQry // From e Joins

	cQuery += " WHERE NVE_LANDSP = '1' " +CRLF
	cQuery += " AND NVE_ENCDES = '2' " +CRLF
	cQuery += " AND NVE_COBRAV = '1' " +CRLF
	cQuery += " AND NT0.NT0_SIT = '2' " +CRLF   //Definitivo
	cQuery += " AND NT0.NT0_ATIVO = '1' " +CRLF //Ativo
	cQuery += " AND (NT0.NT0_DESPES = '2' OR NT0.NT0_ENCD = '1') " +CRLF
	cQuery += cFilPrd //Filtros Padrões

EndIf

If lCobTab
	//Caso Tabelados, verifica se está vinculado a algum contrato que cobre Tabelado.
	Iif (!Empty(cQuery), cQuery += " UNION " +CRLF, )

	cQuery += cSelcQry
	cQuery += ", '"+StrTran(STR0128,","," -")+"' "+STR0129+" "  +CRLF //Status
	cQuery += cRelQry // From e Joins

	cQuery += " WHERE NVE_LANTAB = '1' " +CRLF
	cQuery += " AND NVE_ENCTAB = '2' " +CRLF
	cQuery += " AND NVE_COBRAV = '1' " +CRLF
	cQuery += " AND NT0.NT0_SIT = '2' " +CRLF   //Definitivo
	cQuery += " AND NT0.NT0_ATIVO = '1' " +CRLF //Ativo
	cQuery += " AND (NT0.NT0_SERTAB = '2' OR NT0.NT0_ENCT = '1') " +CRLF
	cQuery += cFilPrd //Filtros Padrões

EndIf

Return cQuery
//-------------------------------------------------------------------
/*/{Protheus.doc} JA070ATU()
Atualiza a tela de Casos sem Contratos ao acionar o botão Atualizar.

@param  aStruAdic     Estrutora adicional para a função oTempTbCnt
@param  cQryNCnt      Query para ser criado novamente a tabela temporária
@param  @oBrwNCnt     Objeto do browse passado por referência, para ser executado o Refresh()
@param  @oTempTbCnt   Objeto da tabela temporária passado por referência, para a tabela ser excluída e ser criada novamente

@author Cristina Cintra
@since 09/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070ATU(aStruAdic, cQryNCnt, oBrwNCnt, oTempTbCnt)
Local aArea  := GetArea()
Local cAlias := oTempTbCnt:GetAlias()

oTempTbCnt:Delete()

MsgRun(STR0088, STR0088,{|| oTempTbCnt  := (JurCriaTmp(cAlias,cQryNCnt,"NVE",, aStruAdic))[1]}) //# Carregando...

oBrwNCnt:Refresh()
oBrwNCnt:GoTop(.T.)

RestArea(aArea)
Return Nil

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
	cSQL +=   " FROM "+RetSqlname('NTV')+" NTV, "+RetSqlname('NTU')+" NTU "
	cSQL +=  " WHERE NTV_FILIAL = '" +xFilial("NTV")+"' "
	cSQL +=    " AND NTU_FILIAL = '" +xFilial("NTU")+"' "
	cSQL +=    " AND NTV.D_E_L_E_T_ = ' ' "
	cSQL +=    " AND NTU.D_E_L_E_T_ = ' ' "
	cSQL +=    " AND ((NTV_AMINI <= '"+cAmIni+"' AND NTV_AMFIM >= '"+cAmIni+"' ) OR "
	cSQL +=        " (NTV_AMINI <= '"+cAmIni+"' AND (NTV_AMFIM  = '"+cAmFim+"' OR NTV_AMFIM = '"+CriaVar("NTV_AMFIM",.F.)+"' ) ) ) "
	cSQL +=    " AND NTV_COD   = NTU_CHIST "
	cSQL +=    " AND NTV_CTAB  = '"+cTabh+"' "
	cSQL +=    " AND NTV_CTAB  = NTU_CTAB "
	cSQL +=    " AND NTU_CCAT  = '"+cCateg+"' "

	aSqlRet := JurSQL(cSQL, {"NTU_VALORH"})

	If !Empty(aSqlRet)
		nValor := aSqlRet[1][1]
	EndIf

EndIf

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J070PFluig()
Cria ou altera as pastas relacionadas ao caso incluido ou alterado.

@param  cChave Chave da Tabela NZ7
		cTitulo Titulo do Caso

@author Andre Lago
@since 10/04/2015
@version 1.0

@Obs Não retirar o DbCommitAll() é preciso confirmar a inclusão do registro
dentro da transação do remanejamento de caso.
/*/
//-------------------------------------------------------------------
Function J070PFluig(cChave, cTitulo, cTipoAssJu)
Local aArea     := GetArea()
Local aAreaNVE  := NVE->( GetArea() )
Local aAreaNYB  := NYB->( GetArea() )
Local aAreaNZ7  := NZ7->( GetArea() )
Local nPstPai   := 0
Local xRet
Local cIdPst    := ""
Local cErro     := ""
Local cAviso    := ""
Local cStatus   := ""
Local cUsuario  := AllTrim(SuperGetMV('MV_ECMUSER',,""))
Local cSenha    := AllTrim(SuperGetMV('MV_ECMPSW' ,,""))
Local nEmpresa  := AllTrim(SuperGetMV('MV_ECMEMP' ,,0))
Local aPstFil   := StrtoKArr(AllTrim(SuperGetMV('MV_JFLSUBP' ,,"")),";/\,")
Local cPstFil   := ""
Local cColId    := ""
Local ni        := 0
Local aDadosNYB	:= {}

Default cTipoAssJu := ""

//Carrega tipo do assunto juridico
If Empty(cTipoAssJu) .And. Type("cTipoAsj") == "C" .And. !Empty(cTipoAsj)
	cTipoAssJu := cTipoAsj
EndIf

If Empty(cTipoAssJu)
	NSZ->( DbSetOrder(2) )	// NSZ_FILIAL+NSZ_CCLIEN+NSZ_LCLIEN+NSZ_NUMCAS
	If NSZ->( DbSeek(xFilial("NSZ") + cChave) )
		cTipoAssJu := NSZ->NSZ_TIPOAS
	EndIf
EndIf

//Carrega informações do tipo do assunto jurídico
aDadosNYB := JurGetDados("NYB", 1, xFilial("NYB") + cTipoAssJu, {"NYB_IDGED", "NYB_IDGRP"})

If Len(aDadosNYB) == 0

	cErro := STR0161		//"Não foi possível carrega informações do tipo de assunto jurídico."
Else

	ProcRegua(0)
	IncProc()
	IncProc()

	NZ7->(dbSetOrder(1))
	If NZ7->(dbSeek(xFilial("NZ7")+cChave))

		//Codigo da pasta do caso no fluig
		nPstPai := Left(NZ7->NZ7_LINK, At(";", NZ7->NZ7_LINK) - 1)

		//Verifica se ja tem link entre o fluig x caso ou o titulo do caso foi alterado
		If Empty(nPstPai) .Or. ( !Empty(cTitulo) .And. AllTrim(cTitulo) <> AllTrim(NZ7->NZ7_TITULO) )

			If Empty(cTitulo)
				cTitulo := AllTrim(NZ7->NZ7_TITULO)
			EndIf

			If Empty(nPstPai)

				//Codigo da pasta do assunto jurídico no fluig
				nPstPai := Left(aDadosNYB[1], At(";", aDadosNYB[1]) - 1)

				//Criar um diretorio no Fluig (Pasta do caso)
				cErro := J070AtPstF("1", nPstPai, NZ7->NZ7_CCLIEN+"-"+NZ7->NZ7_LCLIEN+"-"+NZ7->NZ7_NUMCAS+"-"+AllTrim(cTitulo), cUsuario, cSenha, nEmpresa, @cIdPst)

				If !Empty(cErro)
					cIdPst 	:= ""
					cStatus := "1"
				Else
					cStatus := "2"
				EndIf

			Else

				//Atualiza um diretorio, no Fluig
				cErro := J070AtPstF("2", nPstPai, NZ7->NZ7_CCLIEN+"-"+NZ7->NZ7_LCLIEN+"-"+NZ7->NZ7_NUMCAS+"-"+AllTrim(FwNoAccent(cTitulo)), cUsuario, cSenha, nEmpresa, @cIdPst)

				If !Empty(cErro)
					cIdPst  := NZ7->NZ7_LINK
					cStatus := "1"
				Else
					cStatus := "2"
				EndIf
			EndIf

			If Empty(cErro)
				RecLock("NZ7",.F.)
					NZ7->NZ7_TITULO	:= cTitulo
					NZ7->NZ7_STATUS := cStatus
					NZ7->NZ7_LINK 	:= cIdPst
				NZ7->( MsUnLock() )

				//Retorna pastas do fluig que existem abaixo da pasta do caso
				cColId  := JColId(cUsuario, cSenha, nEmpresa, cUsuario)
				cPstFil := JGetSPst(nPstPai,cUsuario,cSenha,nEmpresa,cColid)
			EndIf
		EndIf

	Else

		NVE->( DbSetOrder(1) )
		If NVE->( DbSeek(xFilial("NVE") + cChave) )

			//Codigo da pasta do assunto jurídico no fluig
			nPstPai := Left(aDadosNYB[1], At(";", aDadosNYB[1]) - 1)

			//Criar um diretorio no Fluig (Pasta do caso)
			cErro := J070AtPstF("1", nPstPai, NVE->NVE_CCLIEN+"-"+NVE->NVE_LCLIEN+"-"+NVE->NVE_NUMCAS+"-"+AllTrim(NVE->NVE_TITULO), cUsuario, cSenha, nEmpresa, @cIdPst)

			If !Empty(cErro)
				cIdPst  := ""
				cStatus := "1"
			Else
				cStatus := "2"
			EndIf

			If Empty(cErro)
				RecLock("NZ7", .T.)
					NZ7->NZ7_FILIAL := xFilial("NZ7")
					NZ7->NZ7_CCLIEN := NVE->NVE_CCLIEN
					NZ7->NZ7_LCLIEN := NVE->NVE_LCLIEN
					NZ7->NZ7_NUMCAS := NVE->NVE_NUMCAS
					NZ7->NZ7_CAREAJ := NVE->NVE_CAREAJ
					NZ7->NZ7_CPART1 := NVE->NVE_CPART1
					NZ7->NZ7_TITULO := NVE->NVE_TITULO
					NZ7->NZ7_STATUS := cStatus
					NZ7->NZ7_LINK 	:= cIdPst
				NZ7->( MsUnLock() )
				DbCommitAll()
			EndIf
		EndIf

	EndIf

	If Empty(cErro)

		//Verifica se a pasta foi criada no fluig
		nPstPai := Left(cIdPst, At(";", cIdPst) - 1)
		If ( Empty(cStatus) .Or. cStatus == "2" ) .And. !Empty(nPstPai)

			//Inclui permissão a pasta do caso para o grupo do assunto juridico, no Fluig.
			cErro := J163SetPer(nPstPai, cUsuario, cSenha, nEmpresa, "2", AllTrim(aDadosNYB[2]), .T.)
		EndIf

		//Cria pastas abaixo do caso no fluig definidas pelo parâmetro MV_JFLSUBP quando não existirem
		For ni:=1 to Len(aPstfil)
			If !"<documentDescription>"+AllTrim(aPstFil[ni]) $ cPstFil
				xRet := JMkPst(nPstPai,AllTrim(aPstFil[ni]),cUsuario,cSenha,nEmpresa)
			EndIf
		Next
	EndIf

EndIf

//Grava erro
If !Empty(cErro)
	JurConout(cErro)
EndIf

RestArea(aAreaNZ7)
RestArea(aAreaNYB)
RestArea(aAreaNVE)
RestArea(aArea)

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

//-------------------------------------------------------------------
/*/{Protheus.doc} J070PWork()
Cria ou altera as pastas relacionadas ao caso incluido ou alterado na
tabela NZ7 que é usada pelo WorkSitye..

@param  cChave Chave da Tabela NZ7 cTitulo Titulo do Caso

@author André Spirigoni Pinto
@since 28/04/2016
@version 1.0

@Obs Não retirar o DbCommitAll() é preciso confirmar a inclusão do registro
dentro da transação do remanejamento de caso.
/*/
//-------------------------------------------------------------------
Function J070PWork(cChave,cTitulo)
Local aArea    	:= GetArea()
Local aAreaNVE 	:= NVE->( GetArea() )

NZ7->(dbSetOrder(1))
If NZ7->(dbSeek(xFilial("NZ7")+cChave))
	//Atualiza o título do caso e muda para pendente
	If (!(AllTrim(cTitulo) == AllTrim(NZ7->NZ7_TITULO)))

		If Empty(cTitulo)
			cTitulo := AllTrim(NZ7->NZ7_TITULO)
		EndIf

		RecLock("NZ7",.F.)
		NZ7->NZ7_TITULO := cTitulo
		NZ7->NZ7_STATUS := "1" //pendente
		NZ7->(MsUnLock())

	EndIf
Else
	//linha nova na NZ7
	NVE->(dbSetOrder(1))
	If NVE->(dbSeek(xFilial("NVE")+cChave))
		RecLock("NZ7",.T.)
		NZ7->NZ7_FILIAL := xFilial("NZ7")
		NZ7->NZ7_CCLIEN := NVE->NVE_CCLIEN
		NZ7->NZ7_LCLIEN := NVE->NVE_LCLIEN
		NZ7->NZ7_NUMCAS := NVE->NVE_NUMCAS
		NZ7->NZ7_CAREAJ := NVE->NVE_CAREAJ
		NZ7->NZ7_CPART1 := NVE->NVE_CPART1
		NZ7->NZ7_TITULO := NVE->NVE_TITULO
		NZ7->NZ7_STATUS := "1" //pendente
		NZ7->(MsUnLock())
		DbCommitAll()
	EndIf

EndIf

RestArea(aAreaNVE)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070DLG()
Tela de parâmetros para fazer filtro dos casos sem contrato.

@obs: Campos cGetGrup, cGetClie, cGetLoja devem ser privados devido a função JA202VLTRA , que válida os campos

@author Bruno Ritter
@since 16/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070DLG()
Local aArea      := GetArea()
Local oGetGrup   := Nil
Local oGetClie   := Nil
Local oGetLoja   := Nil
Local oDlg       := Nil
Local lSemCon    := .T.
Local oSemCon    := Nil
Local lCobHora   := .T.
Local oCobHora   := Nil
Local lCobDesp   := .T.
Local oCobDesp   := Nil
Local lCobTab    := .T.
Local oCobTab    := Nil
Local lRet       := .T.
Local dDtIni     := CToD( '01/01/1900' )
Local dDtFim     := Date()
Local oDtIni     := Nil
Local oDtFim     := Nil
Local bBtOk      := {|| }
Local oLayer     := FWLayer():new()
Local oMainColl  := Nil
Local bTitulo    := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }
Local cTitDtIni  := Eval(bTitulo, 'NVE_DTENTR') +" "+STR0151 //"início"
Local cTitDtFim  := Eval(bTitulo, 'NVE_DTENTR') +" "+STR0152 //"fim"
Local cTitGruCl  := Eval(bTitulo, 'NVE_CGRPCL')
Local cTitCodCl  := Eval(bTitulo, 'NVE_CCLIEN')
Local cTitLojCl  := Eval(bTitulo, 'NVE_LCLIEN')
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

Private cGetGrup := Criavar("NVE_CGRPCL",.F.)
Private cGetClie := Criavar("NVE_CCLIEN",.F.)
Private cGetLoja := Criavar("NVE_LCLIEN",.F.)

DEFINE MSDIALOG oDlg TITLE STR0090 FROM 0,0 TO 280,480 PIXEL // "# Casos sem contrato"

oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
oMainColl := oLayer:GetColPanel( 'MainColl' )

If FindFunction("JurTrgGCLC") //PROTEÇÃO
	oGetGrup := TJurPnlCampo():New(05,05,50,22, oMainColl, cTitGruCl, ("A1_GRPVEN"),{|| }, {|| },,,,'ACY') // "Grupo"
	oGetGrup:SetValid({||  JurTrgGCLC( @oGetGrup, @cGetGrup, @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, , , "GRP") })

	oGetClie := TJurPnlCampo():New(05,70,50,22,oMainColl, cTitCodCl ,("A1_COD"),{|| },{|| },,,,'SA1NVE') // "Cliente"
	oGetClie:SetValid({|| JurTrgGCLC( @oGetGrup, @cGetGrup, @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, , , "CLI") })

	oGetLoja := TJurPnlCampo():New(05,130,25,22, oMainColl, cTitLojCl,("A1_LOJA"),{|| },{|| },,,,) // "Loja"
	oGetLoja:SetValid({|| JurTrgGCLC( @oGetGrup, @cGetGrup, @oGetClie, @cGetClie, @oGetLoja, @cGetLoja, , , "LOJ")})
	oGetLoja:Visible(cLojaAuto == "2")

Else
	oGetGrup := TJurPnlCampo():New(05,05,50,22, oMainColl, cTitGruCl, ("NVE_CGRPCL"),{|| }, {|| },,,,'ACY') // "Grupo"
	oGetGrup:oCampo:bValid := {|| JA202VLTRA('1', oGetGrup, oGetClie, oGetLoja, , "NVE") }
	oGetGrup:SetChange({|| (cGetGrup := oGetGrup:Valor) })

	oGetClie := TJurPnlCampo():New(05,70,50,22,oMainColl, cTitCodCl ,("NVE_CCLIEN"),{|| },{|| },,,,'SA1NVE') // "Cliente"
	oGetClie:SetChange({|| (cGetClie := oGetClie:Valor, cGetGrup := oGetGrup:Valor) })

	oGetLoja := TJurPnlCampo():New(05,130,25,22, oMainColl, cTitLojCl,("NVE_LCLIEN"),{|| },{|| },,,,) // "Loja"
	oGetLoja:oCampo:bValid  := {|| JA202VLTRA('2', oGetGrup, oGetClie, oGetLoja, , "NVE") }
	oGetLoja:SetChange({|| (cGetLoja := oGetLoja:Valor)})

Endif

//@ 35, 05 CheckBox oSemCon  Var lSemCon  Prompt STR0125 Size 180, 008 Pixel Of oMainColl //# "Cobrável sem contrato vinculado"
oSemCon := TJurCheckBox():New(35, 05, STR0125,  {|| }, oMainColl, 220, 008, ,{|| } , , , , , , .T., , , ) //"Apresenta minutas?"
oSemCon:SetCheck(lSemCon)
oSemCon:bChange := {|| lSemCon := oSemCon:Checked() }

//@ 45, 05 CheckBox oCobHora Var lCobHora Prompt STR0126 Size 200, 008 Pixel Of oMainColl //# "Fatura timesheet sem contrato que cobre hora"
oCobHora := TJurCheckBox():New(45, 05, STR0126,  {|| }, oMainColl, 220, 008, ,{|| } , , , , , , .T., , , ) //"Apresenta minutas?"
oCobHora:SetCheck(lCobHora)
oCobHora:bChange := {|| lCobHora := oCobHora:Checked() }

//@ 55, 05 CheckBox oCobDesp Var lCobDesp Prompt STR0127 Size 220, 008 Pixel Of oMainColl //# "Fatura despesa sem contrato que cobre despesa"
oCobDesp := TJurCheckBox():New(55, 05, STR0127,  {|| }, oMainColl, 220, 008, ,{|| } , , , , , , .T., , , ) //"Apresenta minutas?"
oCobDesp:SetCheck(lCobDesp)
oCobDesp:bChange := {|| lCobDesp := oCobDesp:Checked() }

//@ 65, 05 CheckBox oCobTab  Var lCobTab  Prompt STR0128 Size 220, 008 Pixel Of oMainColl //# "Fatura tabelado sem contrato que cobre tabelado"
oCobTab := TJurCheckBox():New(65, 05, STR0128,  {|| }, oMainColl, 220, 008, ,{|| } , , , , , , .T., , , ) //"Apresenta minutas?"
oCobTab:SetCheck(lCobTab)
oCobTab:bChange := {|| lCobTab := oCobTab:Checked() }

oDtIni := TJurPnlCampo():New(80,05,60,22,oMainColl, cTitDtIni, 'NVE_DTENTR',{|| },{|| },DtoC(dDtIni),,,) // "Data Entrada início: "
oDtIni:SetChange({|| (dDtIni := oDtIni:Valor)})

oDtFim := TJurPnlCampo():New(80,70,60,22,oMainColl, cTitDtFim, 'NVE_DTENTR',{|| },{|| },DtoC(dDtFim),,,) // "Data Entrada fim: "
oDtFim:SetChange({|| (dDtFim := oDtFim:Valor)})

bBtOk := {|| (lRet := (JA070NoCont(cGetGrup, cGetClie, cGetLoja, lSemCon, lCobHora, lCobDesp, lCobTab, dDtIni, dDtFim)), IIf(lRet == .T.,Odlg:End(),.F.)) }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,;
															{||MsgRun(STR0088, STR0088,bBtOk)},; //# "Carregando..."
															{|| (oDlg:End())},;
															, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J070AtPstF()
Efetua alteração em uma pasta no Fluig.

@param	cTipo - 1=Inclui 2=Altera

@author  Rafael Tenorio da Costa
@since   08/07/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070AtPstF(cTipo, cPasta, cDescPasta, cUsuario, cSenha, cEmpresa, cIdPst)

	Local cErro    := ""
	Local cAviso   := ""
	Local xRet	   := ""
	Local cJMkPst  := "oXml:_SOAP_ENVELOPE:_SOAP_BODY:_NS1_CREATESIMPLEFOLDERRESPONSE:_RESULT:_ITEM"	//Informa o caminho para acessar o cabecalho da msg XML de criação
	Local cJUpSPst := "oXml:_SOAP_ENVELOPE:_SOAP_BODY:_NS1_UPDATESIMPLEFOLDERRESPONSE:_RESULT:_ITEM"	//Informa o caminho para acessar o cabecalho da msg XML de atualização
	Local cXml	   := ""

	Private oXml := Nil		//Necessario por causa da macro execução

	//Criar um diretorio no Fluig (Pasta do caso)
	If cTipo == "1"
		cXml := cJMkPst
		xRet := JMkPst(cPasta, cDescPasta, cUsuario, cSenha, cEmpresa)

	//Atualiza um diretorio, no Fluig
	Else
		cXml := cJUpSPst
		xRet := JUpSPst(cPasta, cDescPasta, cUsuario, cSenha, cEmpresa)
	EndIf

	If "WEBSERVICEMESSAGE" $ Upper(xRet)

		oXml := XmlParser(xRet, "_", @cErro, @cAviso)

		If oXml <> Nil

			If XmlChildEx( &(cXml), "_WEBSERVICEMESSAGE") <> Nil

				If &(cXml + ":_WEBSERVICEMESSAGE:TEXT") <> "ok"
					cIdPst := ""
					cErro  := &(cXml + ":_WEBSERVICEMESSAGE:TEXT")
				Else
					cIdPst := AllTrim( &(cXml + ":_DOCUMENTID:TEXT") ) + ";"
					cIdPst += AllTrim( &(cXml + ":_VERSION:TEXT") )
				EndIf
			EndIf

		Else
			//³Retorna falha no parser do XML³
			cErro := I18n(STR0142 + " #1 - #2", {cPasta, cDescPasta})	//"Objeto XML nao criado, verificar a estrutura do XML"
		EndIf

		FwFreeObj(oXml)
	Else

		cErro := I18n(STR0160, {"(J070AtPstF)", xRet})	//"Retorno desconhecido: #1 #2"
	EndIf

Return cErro

//-------------------------------------------------------------------
/*/{Protheus.doc} J70CasoEnc()
Verifica se o caso esta encerrado a partir do link com o fluig.

@author  Rafael Tenorio da Costa
@since   21/08/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J70CasoEnc(cLink)

	Local aArea	   := GetArea()
	Local lRetorno := .F.
	Local cSql	   := ""
	Local aSqlRet  := {}

	cSql := " SELECT NSZ_FILIAL, NSZ_COD"
	cSql += " FROM " + RetSqlname("NSZ") + " NSZ INNER JOIN " + RetSqlname("NZ7") + " NZ7"
	cSql +=   " ON NZ7_FILIAL = '" + xFilial("NZ7") + "' AND NSZ_CCLIEN = NZ7_CCLIEN AND NSZ_LCLIEN = NZ7_LCLIEN AND NSZ_NUMCAS = NZ7_NUMCAS AND NSZ.D_E_L_E_T_ = NZ7.D_E_L_E_T_"
	cSql +=	" WHERE NSZ_FILIAL = '" +xFilial("NSZ") + "'"
	cSql +=   " AND NSZ_SITUAC = '2'"		//2=Encerrado
	cSql +=	  " AND NZ7_LINK LIKE '" + cLink + ";" + "%'"
	cSql +=   " AND NSZ.D_E_L_E_T_ = ' '"

	aSqlRet := JurSQL(cSql, {"NSZ_FILIAL", "NSZ_COD"})

	If Len(aSqlRet) > 0
		lRetorno := .T.
	EndIf

	RestArea(aArea)

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J070ClxGr()
Rotina para verificar se o cliente/loja pertence ao grupo.
Usado nos gatilhos de Grupo

@Return - lRet  .T. quando o cliente PERTENCE ao grupo informado OU
                .F. quando o cliente NÃO pertence ao grupo informado

@author Bruno Ritter
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070ClxGr()
Local lRet    := .F.
Local oModel  := FwModelActive()
Local cGrupo  := ''
Local cClien  := ''
Local cLoja   := ''

If (oModel:cId != 'JURA070') // Se o Model que vier carregado for diferente do JURA070, carrega o Modelo correspondente do JURA070
	oModel := FWLoadModel( 'JURA070' )
	oModel:Activate()	// Ativa o model.
EndIf

cGrupo  := oModel:GetValue("NVEMASTER", "NVE_CGRPCL")
cClien  := oModel:GetValue("NVEMASTER", "NVE_CCLIEN")
cLoja   := oModel:GetValue("NVEMASTER", "NVE_LCLIEN")

If FindFunction("JurClxGr") //PROTEÇÃO
	lRet := JurClxGr(cClien, cLoja, cGrupo)
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J070ArPart()
Função para pré arredondar um percentual de participação.

@Return - nRet - Valor Arredondado ou o próprio valor.

@author Bruno Ritter
@since 14/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J070ArPart()
Local oModel     := FWModelActive()
Local cTipoOrig  := oModel:GetValue("NUKDETAIL", "NUK_CTIPO")
Local nPerc      := oModel:GetValue("NUKDETAIL", "NUK_PERC")
Local nRet       := 0

If FindFunction("JurArrPart") .And. NUK->(ColumnPos("NUK_PERC")) > 0 //PROTEÇÃO

	nRet := JurArrPart ("NUK_PERC", nPerc, cTipoOrig)

	If (nRet != nPerc)
		oModel:LoadValue("NUKDETAIL", "NUK_PERC", nRet)
	EndIf

EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070WhExc
Verifica a operação do modelo e retorna se é inclusão ou não.
Usado para bloquear as abas de Exceção na Tab Honorários, pois suas info
não deverão ficar disponíveis na inclusão. 

@Return   lRet  .T. quando a operação do modelo for diferente de Inclusão
                .F. quando a operação do modelo for Inclusão

@author Cristina Cintra
@since 23/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA070WhExc()
Local oModel   := FWModelActive()
Local lRet     := oModel:GetOperation() != 3

Return lRet