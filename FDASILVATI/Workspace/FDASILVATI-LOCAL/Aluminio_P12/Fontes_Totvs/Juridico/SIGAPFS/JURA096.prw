#INCLUDE 'JURA096.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FWMBROWSE.CH'

// Vetor aCpoBotoes
#DEFINE CTPHON 1
#DEFINE BOTAO  2
#DEFINE CONFIG 3

// Posicao 3 tem os campo e atributos
#DEFINE CAMPO  1
#DEFINE INICIA 2
#DEFINE VISIV  3
#DEFINE OBRIGA 4

// Numero dos botoes da Tela
#DEFINE BOTAOCDF 1
#DEFINE BOTAOFXA 2

Static aCpoBotoes := NIL
Static aCpoInBot  := NIL
Static cUser      := '1' //1 = AlteraÁıes do usu·rio, 2 = AlteraÁıes so sistema (para permitir manipulaÁ„o de parcelas autom·ticas)
Static lCtrlMsg   :=.T. //Controlar as mensagens STR0132 exibida na CondiÁ„o de Faturamento.
Static lCtlCndFat :=.T. //Para controlar o bot„o de "Parcelar" e o "Confirmar"
Static aArmzNT0	  := {}

Static nBotaoAtv  := 0 //Criado devido as parcelas fixas serem mostradas no bot„o Faixa Fat, n„o mais apenas no Cond. Fat.

Static _J70GrpCli
Static _J70CodCli
Static _J70LojCli
Static _aCnt096     := {} //salva os valores especificados na funÁ„o J096CPYCnt()
Static lJ170GRAVA   := FindFunction("J170GRAVA") //ProteÁ„o em caso de atualizaÁ„o deste fonte sem os demais da integraÁ„o com Legal Desk

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA096
Contratos do Faturamento

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA096(cCliente, cLoja, cCaso, lChgAll)
Private oBrowse  := Nil

Default cCliente := ''
Default cLoja    := ''
Default cCaso    := ''
Default lChgAll  := .T. 

INCLUI := .F.
ALTERA := .F.

oBrowse := FWMBrowse():New()
oBrowse:SetChgAll( lChgAll ) 
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NT0" )
oBrowse:SetLocate()

If !Empty( cCliente ) .And. !Empty( cLoja ) .And. !Empty( cCaso )
	oBrowse:SetFilterDefault( "NT0_CCLIEN == '" + cCliente + "' .AND. NT0_CLOJA == '"+ cLoja + "'" )
	oBrowse:AddFilter("Contrato","NUT_CCLIEN = '"+cCliente+"' AND NUT_CLOJA = '"+cLoja+"' AND NUT_CCASO = '"+cCaso+"' AND D_E_L_E_T_ = ' '",.T.,.T.,"NUT")
EndIf

oBrowse:SetMenuDef( 'JURA096' )
JurSetLeg( oBrowse, "NT0" )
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
[n,4] Tipo de TransaÁ„o a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - AlteraÁ„o sem inclus„o de registros
7 - CÛpia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aPesq   := {}

aAdd( aRotina, { STR0001, aPesq                  , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aPesq,   { STR0001, 'PesqBrw'              , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aPesq,   { STR0160, 'JFiltraCaso( oBrowse )' , 0, 3, 0, .T. } ) //"Filtro por Caso"
If JA162AcRst('10')
	aAdd( aRotina, { STR0002, 'VIEWDEF.JURA096', 0, 2, 0, NIL } ) //"Visualizar"
EndIf
If JA162AcRst('10', 3)
	aAdd( aRotina, { STR0003, 'J096VldTpH(3)', 0, 3, 0, NIL } ) //"Incluir"
EndIf
If JA162AcRst('10', 4)
	aAdd( aRotina, { STR0004, 'VIEWDEF.JURA096', 0, 4, 0, NIL } ) //"Alterar"
EndIf
If JA162AcRst('10', 5)
	aAdd( aRotina, { STR0005, 'VIEWDEF.JURA096', 0, 5, 0, NIL } ) //"Excluir"
EndIf
If !IsInCallStack( 'JURA162' )
	aAdd( aRotina, { STR0006, 'VIEWDEF.JURA096', 0, 8, 0, NIL } ) //"Imprimir"
	aAdd( aRotina, { STR0088, 'JA096REVAL(NT0->NT0_COD)', 0, 8, 0, NIL } ) //"Revalorizar TSs"
	aAdd( aRotina, { STR0077, 'JA096REPLI()', 0, 3, 0, NIL } ) //Replicar
EndIf

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Contratos do Faturamento

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local cAux       := ''
Local oModel     := FWLoadModel( 'JURA096' )
Local oStruct    := FWFormStruct( 2, 'NT0', { |cCampo| cAux := cCampo, aScan( aCpoInBot, { |x| Alltrim(cAux) == Alltrim(x[CAMPO]) } ) == 0 } )
Local oStructNTK := FWFormStruct( 2, 'NTK' )
Local oStructNTJ := FWFormStruct( 2, 'NTJ' )
Local oStructNUT := FWFormStruct( 2, 'NUT' )
Local oStructNVN := FWFormStruct( 2, 'NVN' )
Local oStructNW3 := FWFormStruct( 2, 'NW3' )
Local oStructNT5 := FWFormStruct( 2, 'NT5' )
Local oStructNXP := FWFormStruct( 2, 'NXP' )
//Local oStructNTR := FWFormStruct( 2, 'NTR' )
//Local oStructNTW := FWFormStruct( 2, 'NTW' )
Local nAt        := 0
Local aAux       := {}
Local cGrpRest   := JurGrpRest()
Local cParam     := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))  

/*
oStructNT1:RemoveField( 'NT1_DCONTR' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CCLIEN' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CLOJA' )     //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DCLIEN' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CTPHON' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DTPHON' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
*/
//oStructNUT:RemoveField( "NUT_CCLIEN" )				//Relac. Contrato X Casos
//oStructNUT:RemoveField( "NUT_CLOJA" )
//oStructNUT:RemoveField( "NUT_DCLIEN" )  

oStruct:RemoveField( 'NT0_CPART1' )
oStruct:RemoveField( 'NT0_QTPARC' )
oStruct:RemoveField( 'NT0_DTENC' )
oStruct:RemoveField( 'NT0_TPCORR' )
oStruct:RemoveField( 'NT0_CINDIC' )
oStruct:RemoveField( 'NT0_DINDIC' )
oStruct:RemoveField( 'NT0_PARCE' )
oStruct:RemoveField( 'NT0_DISPON' )
oStruct:RemoveField( 'NT0_DESPAR' )
oStruct:RemoveField( 'NT0_DECPAR' )
oStruct:RemoveField( 'NT0_CFXCVL' )
oStruct:RemoveField( 'NT0_CTBCVL' )
oStruct:RemoveField( 'NT0_CFACVL' )
oStruct:RemoveField( 'NT0_CEXCVL' )
oStruct:RemoveField( 'NT0_CTIPOF' )
oStruct:RemoveField( 'NT0_DTIPOF' )

oStructNUT:RemoveField( 'NUT_CCONTR' )
oStructNUT:RemoveField( 'NUT_DCONTR' )
oStructNUT:RemoveField( 'NUT_CPART1' )

oStructNTK:RemoveField( 'NTK_CCONTR' )
oStructNTK:RemoveField( 'NTK_DCONTR' )

oStructNTJ:RemoveField( 'NTJ_CCONTR' )
oStructNTJ:RemoveField( 'NTJ_DCONTR' )

oStructNVN:RemoveField( 'NVN_CCONTR' )
oStructNVN:RemoveField( 'NVN_CFATAD' )
//oStructNTR:RemoveField( 'NTR_CCONTR' )
//oStructNTW:RemoveField( 'NTW_CCONTR' )

oStructNT5:RemoveField( "NT5_COD"    )
oStructNT5:RemoveField( "NT5_CCONTR" )

oStructNXP:RemoveField( "NXP_COD"    )
oStructNXP:RemoveField( "NXP_CJCONT" )
oStructNXP:RemoveField( "NXP_CCONTR" )

oStructNVN:RemoveField( "NVN_CJCONT" )
oStructNVN:RemoveField( "NVN_CCONTR" )
oStructNVN:RemoveField( "NVN_CLIPG"  )
oStructNVN:RemoveField( "NVN_LOJPG"  )
oStructNVN:RemoveField( "NVN_CPREFT"  )
oStructNVN:RemoveField( "NVN_CFATAD"  )


oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( 'JURA096_VIEW'   , oStruct   , 'NT0MASTER' )
oView:AddGrid(  'JURA096_GRIDNUT', oStructNUT, 'NUTDETAIL' )
oView:AddGrid(  'JURA096_GRIDNTK', oStructNTK, 'NTKDETAIL' )
oView:AddGrid(  'JURA096_GRIDNTJ', oStructNTJ, 'NTJDETAIL' )
oView:AddGrid(  'JURA096_GRIDNVN', oStructNVN, 'NVNDETAIL' )
oView:AddGrid(  'JURA096_GRIDNW3', oStructNW3, 'NW3DETAIL' )
oView:AddGrid(  'JURA096_GRIDNT5', oStructNT5, 'NT5DETAIL' )
oView:AddGrid(  'JURA096_GRIDNXP', oStructNXP, 'NXPDETAIL' )

oView:CreateFolder('FOLDER_01')
oView:AddSheet('FOLDER_01', 'ABA_01', STR0007 ) //"Contratos do Faturamento"
oView:AddSheet('FOLDER_01', 'ABA_02', STR0008 ) //"Despesas n„o cobr·veis"
oView:AddSheet('FOLDER_01', 'ABA_03', STR0009 ) //"Atividades n„o cobr·veis"
//oView:AddSheet('FOLDER_01', 'ABA_04', STR0080 ) //"Encaminhamento de fatura"
oView:AddSheet('FOLDER_01', 'ABA_05', STR0081 ) //"Contratos Vinculados"
oView:AddSheet('FOLDER_01', 'ABA_06', STR0087 ) //"TÌtulo do Contrato por Idioma"
oView:AddSheet('FOLDER_01', 'ABA_07', STR0118 ) //"Pagadores do Contrato"

oView:CreateHorizontalBox('BOX_A01_F01',  50,,, 'FOLDER_01', 'ABA_01')
oView:CreateHorizontalBox('BOX_A01_F02',  50,,, 'FOLDER_01', 'ABA_01')
oView:CreateHorizontalBox('BOX_A02_F01', 100,,, 'FOLDER_01', 'ABA_02')
oView:CreateHorizontalBox('BOX_A03_F01', 100,,, 'FOLDER_01', 'ABA_03')
//oView:CreateHorizontalBox('BOX_A04_F01', 100,,, 'FOLDER_01', 'ABA_04')
oView:CreateHorizontalBox('BOX_A05_F01', 100,,, 'FOLDER_01', 'ABA_05')
oView:CreateHorizontalBox('BOX_A06_F01', 100,,, 'FOLDER_01', 'ABA_06')
oView:CreateHorizontalBox('BOX_A07_F01',  50,,, 'FOLDER_01', 'ABA_07')
oView:CreateHorizontalBox('BOX_A07_F02',  50,,, 'FOLDER_01', 'ABA_07')

oView:CreateFolder('FOLDER_02','BOX_A01_F02')
oView:AddSheet('FOLDER_02','ABA_01_01', STR0012 )  //Contrato X Casos
oView:CreateHorizontalBox('BOX_A01_F02_01',100,,,'FOLDER_02','ABA_01_01')
oView:CreateHorizontalBox('BOX_A01_F02_02',100,,,'FOLDER_02','ABA_01_02')

oView:CreateFolder('FOLDER_03','BOX_A07_F02')
oView:AddSheet('FOLDER_03','ABA_07_01', STR0080 )  //"Encaminhamento de fatura"
oView:CreateHorizontalBox('BOX_A07_F02_01',100,,,'FOLDER_03','ABA_07_01')
oView:CreateHorizontalBox('BOX_A07_F02_02',100,,,'FOLDER_03','ABA_07_02')

oView:SetOwnerView( 'JURA096_VIEW'   , 'BOX_A01_F01' )
oView:SetOwnerView( 'JURA096_GRIDNUT', 'BOX_A01_F02_01' )
oView:SetOwnerView( 'JURA096_GRIDNTK', 'BOX_A02_F01' )
oView:SetOwnerView( 'JURA096_GRIDNTJ', 'BOX_A03_F01' )
//oView:SetOwnerView( 'JURA096_GRIDNVN', 'BOX_A04_F01' )
oView:SetOwnerView( 'JURA096_GRIDNW3', 'BOX_A05_F01' )
oView:SetOwnerView( 'JURA096_GRIDNT5', 'BOX_A06_F01' )
oView:SetOwnerView( 'JURA096_GRIDNXP', 'BOX_A07_F01' )
oView:SetOwnerView( 'JURA096_GRIDNVN', 'BOX_A07_F02_01' )

If IsInCallStack("JURA070")
	oView:SetNoInsertLine( 'JURA096_GRIDNUT' )
	oView:SetNoUpdateLine( 'JURA096_GRIDNUT' )
	oView:SetNoDeleteLine( 'JURA096_GRIDNUT' )
EndIf

oView:SetNoInsertLine( 'JURA096_GRIDNW3' )
oView:SetNoUpdateLine( 'JURA096_GRIDNW3' )
oView:SetNoDeleteLine( 'JURA096_GRIDNW3' )

oView:AddUserButton( STR0013,	'MENURUN', { | oView | JURA96CDF( oView ) } ) // "Cond.Fat.Fixo"
oView:AddUserButton( STR0014,	'LJPRECO', { | oView | JURA96FXA( oView ) } ) // "Fx.Val."

If !(cParam == '1' .AND. IsPlugin())
	oView:AddUserButton( STR0035,	"CLIPS"	 , { | oView | J096RetRecno("NT0_COD"), JURANEXDOC("NT0","NT0MASTER","","NT0_COD") } )
EndIf

oView:AddIncrementField( 'NVNDETAIL', 'NVN_COD' )

oView:SetDescription( STR0007 ) //"Contratos do Faturamento"
oView:EnableControlBar( .T. )     

// JAX: Comentado atÈ que seja corrigido o problema de frame, chamado 4305
//oView:SetViewProperty( 'JURA096_GRIDNXP', "ENABLEDGRIDDETAIL", { 70 } )

oView:SetProgressBar(.T.)

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contratos do Faturamento

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0

@obs NT0MASTER - Dados do Contratos do Faturamento
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NT0' )  //Contratos
Local oStructNT1 := FWFormStruct( 1, 'NT1' )  //Vencimentos
Local oStructNTR := FWFormStruct( 1, 'NTR' )  //Faixas
Local oStructNUT := FWFormStruct( 1, 'NUT' )  //Casos do Contrato
Local oStructNTK := FWFormStruct( 1, 'NTK' )  //Tipos de Despesas Nao Cobraveis
Local oStructNTJ := FWFormStruct( 1, 'NTJ' )  //Tipos de Atividade Nao Cobravel
//Local oStructNTW := FWFormStruct( 1, 'NTW' )  //Tipo de Acao Nao Cobraveis
Local oStructNVN := FWFormStruct( 1, 'NVN' )  //CÛpia da fatura
Local oStructNW3 := FWFormStruct( 1, 'NW3' )  //Contratos Vinculados
Local oStrcNW3_  := FWFormStruct( 1, 'NW3' )  //Contratos Vinculados (Auxiliar)
Local oStructNT5 := FWFormStruct( 1, 'NT5' )  //TÌtulo do Contrato por Idioma
Local oStructNXP := FWFormStruct( 1, 'NXP' )  //Pagadores do Contrato
Local oStructNWE := FWFormStruct( 1, 'NWE' )  //Fixo Faturamento

Local nAt        := 0

IF Empty(aCpoBotoes)
	aCpoBotoes := {}
	aCpoInBot  := {}
	JUR096CPO()
EndIF

//-----------------------------------------
//Monta o modelo do formul·rio
//-----------------------------------------
//oStructNT1:RemoveField( 'NT1_CCONTR' )
oStructNT1:RemoveField( 'NT1_DCONTR' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CCLIEN' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CLOJA' )     //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DCLIEN' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CTPHON' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DTPHON' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
//oStructNTR:RemoveField( 'NTR_CCONTR' )

//oStructNUT:RemoveField( 'NUT_CCONTR' )
//oStructNUT:RemoveField( 'NUT_DCONTR' )
//oStructNTK:RemoveField( 'NTK_CCONTR' )
//oStructNTJ:RemoveField( 'NTJ_CCONTR' )
//oStructNTK:RemoveField( 'NTW_CCONTR' )

//Libera ediÁ„o apenas de faturamentos pendentes e n„o deletados
oStructNT1:setProperty("*", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" } )

oModel:= MPFormModel():New( 'JURA096', /*Pre-Validacao*/, {|oX| JUR96TUDOK(oX)}/*Pos-Validacao*/,  { |oX| J096Commit(oX) }/*Commit*/,/*Cancel*/)
oModel:AddFields( 'NT0MASTER', NIL, oStruct, /*Pre-Validacao*/,  /*Pos-Validacao*/ )

//oModel:AddGrid( 'NT1DETAIL', 'NT0MASTER' /*cOwner*/, oStructNT1, { || JA096VE( oModel ) }/*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( 'NT1DETAIL', 'NT0MASTER' /*cOwner*/, oStructNT1, { |oModel| JA096VE( oModel ) }/*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ ) 
oModel:AddGrid( 'NTRDETAIL', 'NT0MASTER' /*cOwner*/, oStructNTR, /*bLinePre*/, { || JA125VLFX( oModel:GetModel('NTRDETAIL') , 'NTRDETAIL' ) } /*bLinePost*/,/*bPre*/, /*bPost*/ )
//oModel:AddGrid( 'NTWDETAIL', 'NT0MASTER' /*cOwner*/, oStructNTW, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NUTDETAIL', 'NT0MASTER' /*cOwner*/, oStructNUT, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/,{|oModelGrid,lLoad|JA096NUT(oModelGrid,lLoad)} )
oModel:AddGrid( 'NTKDETAIL', 'NT0MASTER' /*cOwner*/, oStructNTK, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NTJDETAIL', 'NT0MASTER' /*cOwner*/, oStructNTJ, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NW3_DETAIL','NT0MASTER' /*cOwner*/, oStrcNW3_ , /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NW3DETAIL', 'NW3_DETAIL'/*cOwner*/, oStructNW3, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NT5DETAIL', 'NT0MASTER' /*cOwner*/, oStructNT5, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NWEDETAIL', 'NT1DETAIL' /*cOwner*/, oStructNWE, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NXPDETAIL', 'NT0MASTER' /*cOwner*/, oStructNXP, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NVNDETAIL', 'NXPDETAIL' /*cOwner*/, oStructNVN, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModel:SetDescription( STR0015 ) //"Modelo de Dados de Contratos do Faturamento"
oModel:GetModel( 'NT0MASTER' ):SetDescription( STR0016 ) //"Dados de Contratos do Faturamento"

oModel:GetModel( 'NT1DETAIL' ):SetUniqueLine( { 'NT1_PARC'   } )
oModel:GetModel( 'NTRDETAIL' ):SetUniqueLine( { 'NTR_COD'    } )
//oModel:GetModel( 'NTWDETAIL' ):SetUniqueLine( { 'NTW_CTIPAC' } )
oModel:GetModel( 'NUTDETAIL' ):SetUniqueLine( { 'NUT_CCLIEN', 'NUT_CLOJA', 'NUT_CCASO'  } )
oModel:GetModel( 'NTKDETAIL' ):SetUniqueLine( { 'NTK_CTPDSP' } )
oModel:GetModel( 'NTJDETAIL' ):SetUniqueLine( { 'NTJ_CTPATV' } )
oModel:GetModel( 'NW3_DETAIL'):SetUniqueLine( { 'NW3_CJCONT','NW3_CCONTR' } )
oModel:GetModel( 'NW3DETAIL' ):SetUniqueLine( { 'NW3_CJCONT','NW3_CCONTR' } )
oModel:GetModel( 'NT5DETAIL' ):SetUniqueLine( { 'NT5_CIDIOM' } )
oModel:GetModel( 'NWEDETAIL' ):SetUniqueLine( { 'NWE_CFIXO'  } )
oModel:GetModel( 'NXPDETAIL' ):SetUniqueLine( { 'NXP_CLIPG', 'NXP_LOJAPG' } )
oModel:GetModel( 'NVNDETAIL' ):SetUniqueLine( { 'NVN_CCONT'} )

oModel:SetRelation( 'NT1DETAIL', { { 'NT1_FILIAL', "XFILIAL('NT1')" }, { 'NT1_CCONTR', 'NT0_COD' } }, NT1->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NTRDETAIL', { { 'NTR_FILIAL', "XFILIAL('NTR')" }, { 'NTR_CCONTR', 'NT0_COD' } }, NTR->( IndexKey( 1 ) ) )
//oModel:SetRelation( 'NTWDETAIL', { { 'NTW_FILIAL', "XFILIAL('NTW')" }, { 'NTW_CCONTR', 'NT0_COD' } }, NTW->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NUTDETAIL', { { 'NUT_FILIAL', "XFILIAL('NUT')" }, { 'NUT_CCONTR', 'NT0_COD' } }, NUT->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NTKDETAIL', { { 'NTK_FILIAL', "XFILIAL('NTK')" }, { 'NTK_CCONTR', 'NT0_COD' } }, NTK->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NTJDETAIL', { { 'NTJ_FILIAL', "XFILIAL('NTJ')" }, { 'NTJ_CCONTR', 'NT0_COD' } }, NTJ->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NW3_DETAIL',{ { 'NW3_FILIAL', "XFILIAL('NW3')" }, { 'NW3_CCONTR', 'NT0_COD' } }, NW3->( IndexKey( 3 ) ) )
oModel:SetRelation( 'NW3DETAIL', { { 'NW3_FILIAL', "XFILIAL('NW3')" }, { 'NW3_CJCONT', 'NW3_CJCONT' } }, NW3->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NT5DETAIL', { { 'NT5_FILIAL', "XFILIAL('NT5')" }, { 'NT5_CCONTR', 'NT0_COD' } }, NT5->( IndexKey( 2 ) ) )
oModel:SetRelation( 'NWEDETAIL', { { 'NWE_FILIAL', "XFILIAL('NWE')" }, { 'NWE_CFIXO', 'NT1_SEQUEN' } }, NWE->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NXPDETAIL', { { 'NXP_FILIAL', "XFILIAL('NXP')" }, { 'NXP_CCONTR', 'NT0_COD' } }, NXP->( IndexKey( 2 ) ) )
oModel:SetRelation( 'NVNDETAIL', { { 'NVN_FILIAL', "XFILIAL('NVN')" }, { 'NVN_CCONTR', 'NT0_COD' }, { 'NVN_CLIPG', 'NXP_CLIPG' }, { 'NVN_LOJPG', 'NXP_LOJAPG' } }, NVN->( IndexKey( 5 ) ) )

oModel:GetModel( 'NT1DETAIL' ):SetDelAllLine( .T. )
oModel:GetModel( "NUTDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NTKDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NTJDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NTRDETAIL" ):SetDelAllLine( .T. )
//oModel:GetModel( "NW3DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NT5DETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NWEDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NXPDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NVNDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NW3DETAIL" ):SetOnlyView( .T. )

oModel:SetOptional("NT1DETAIL", .T. )
oModel:SetOptional("NUTDETAIL", .T. )
oModel:SetOptional("NTKDETAIL", .T. )
oModel:SetOptional("NTJDETAIL", .T. )
oModel:SetOptional("NTRDETAIL", .T. )
oModel:SetOptional("NW3DETAIL", .T. )
oModel:SetOptional("NT5DETAIL", .T. )
oModel:SetOptional("NTRDETAIL", .T. )
//oModel:SetOptional("NTWDETAIL", .T. )
oModel:SetOptional("NW3_DETAIL",.T. )
oModel:SetOptional("NWEDETAIL", .T. )
oModel:SetOptional("NXPDETAIL", .T. )
oModel:SetOptional("NVNDETAIL", .T. )

oStructNT1:SetProperty( 'NT1_SEQUEN' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_SITUAC' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_CPREFT' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_COTAC1' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_COTAC2' , MODEL_FIELD_NOUPD, .T. )

// ---
//Aumenta a capacidade de linhas no grid
oModel:GetModel( "NUTDETAIL" ):SetMaxLine(999999)

JurSetRules( oModel, 'NT0MASTER',, 'NT0' )
JurSetRules( oModel, 'NT1DETAIL',, 'NT1' )
JurSetRules( oModel, 'NTRDETAIL',, 'NTR' )
//JurSetRules( oModel, 'NTWDETAIL',, 'NTW' )
JurSetRules( oModel, 'NUTDETAIL',, 'NUT' )
JurSetRules( oModel, 'NTKDETAIL',, 'NTK' )
JurSetRules( oModel, 'NTJDETAIL',, 'NTJ' )
JurSetRules( oModel, 'NW3DETAIL',, 'NW3' )
JurSetRules( oModel, 'NT5DETAIL',, 'NT5' )
JurSetRules( oModel, 'NWEDETAIL',, 'NWE' )
JurSetRules( oModel, 'NXPDETAIL',, 'NXP' )
JurSetRules( oModel, 'NVNDETAIL',, 'NVN' )

oModel:SetActivate( {|oModel| J096Active(oModel)} )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA96CDF
SubView de CondiÁıes de Faturamento de Fixo

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA96CDF( oViewPai )
//-----------------------------------------------
// Funcao que monta um mini view para a digitacao
//-----------------------------------------------
Local oView        := Nil
Local oFWMVCWindow := Nil
Local oStruct      := Nil
Local oStructNT1   := Nil
Local oStructNWE   := Nil
Local cAux         := ''
Local nAt          := 0
Local nI           := 0
Local bOk          := { |oModel| JUR96BOK( oModel, oView, BOTAOCDF, 'NT1DETAIL' ) }
Local oModel       := oViewPai:GetModel()
Local oModelNT1    := oModel:GetModel('NT1DETAIL')
Local lParcPend    := .F.
Local cTpHon       := FwFldGet('NT0_CTPHON')
Local aOrd         := SaveOrd({"NTH"})

If (nAt := J096TemCpo(BOTAOCDF)) == 0

	Return NIL

ElseIf J096ObrigOk(oModel, aCpoBotoes[nAt][CONFIG], STR0013) // "Cond.Fat.Fixo"
	nBotaoAtv  := BOTAOCDF
	oStruct    := FWFormStruct(2, 'NT0', { |cCampo| Jur96Exibe( cCampo, aCpoBotoes[nAt][CONFIG] ) })
	oStructNT1 := FWFormStruct(2, 'NT1')
	oStructNWE := FWFormStruct(2, 'NWE')
	
	oStructNT1:RemoveField('NT1_CCONTR')
	oStructNT1:RemoveField('NT1_SEQUEN')
	oStructNT1:RemoveField('NT1_TKRET' )
	oStructNT1:RemoveField('NT1_DCONTR')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_CCLIEN')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_CLOJA' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_DCLIEN')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_CTPHON')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_DTPHON')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_OK'    )
	oStructNWE:RemoveField('NWE_CFIXO' )
	
	oView := FWFormView():New(oViewPai)
	oView:SetModel(oModel)
	
	oView:AddField( 'JURA96CDF_VIEW', oStruct, 'NT0MASTER' )
	
	if JUR96TPFIX() .And. !(JUR96FAIXA())  //Verificar o Tipo de Honor·rios para exibir ou n„o o Grid NT1
		oView:AddGrid('JURA096_GRIDNT1', oStructNT1, 'NT1DETAIL')
		oView:AddGrid('JURA096_GRIDNWE', oStructNWE, 'NWEDETAIL')
		oView:CreateHorizontalBox('FORMFIELD', 50)
		oView:CreateHorizontalBox('FORMGRID', 50)
		
		oView:CreateFolder('FOLDER_01', 'FORMGRID')
		oView:AddSheet('FOLDER_01', 'ABA_01', STR0163) // "Parcelas"
		oView:AddSheet('FOLDER_01', 'ABA_02', STR0164) // "Faturamento"
		oView:CreateHorizontalBox('BOX_A01_F01',100,,,'FOLDER_01','ABA_01')
		oView:CreateHorizontalBox('BOX_A02_F01',100,,,'FOLDER_01','ABA_02')
		
		oView:SetOwnerView('JURA96CDF_VIEW' , 'FORMFIELD')
		oView:SetOwnerView('JURA096_GRIDNT1', 'BOX_A01_F01')
		oView:SetOwnerView('JURA096_GRIDNWE', 'BOX_A02_F01')
		oView:AddIncrementField('NT1DETAIL' , 'NT1_PARC')
		
		oView:SetNoDeleteLine('JURA096_GRIDNWE')
		oView:SetNoInsertLine('JURA096_GRIDNWE')
		oView:SetNoUpdateLine('JURA096_GRIDNWE')
		
		//Verifica se geraÁ„o de parcelas È autom·tica
		If J96TPHPAut()
			oView:SetNoDeleteLine('JURA096_GRIDNT1')
			oView:SetNoInsertLine('JURA096_GRIDNT1')
			
			//Verifica a existÍncia de parcelas pendentes
			lParcPend	:= .F.
			
			If !JMdlNewLine(oModelNT1)
				For nI := 1 To oModelNT1:GetQtdLine()
					oModelNT1:goLine(nI)
					If !oModelNT1:isDeleted().AND. oModelNT1:getValue("NT1_SITUAC") == "1"
						lParcPend	:= .T.
						Exit
					EndIf
				Next
				oModelNT1:goLine(1) //JIV - AlteraÁÁ„o para posicionar no primeiro registro, caso contr·rio se perde
			Else
				J096SetNo(oModelNT1, .T.)
			EndIf
			
			If lParcPend
				If JA096ValTpHon()
					oStruct:setProperty("NT0_DTBASE",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_CMOEF" ,  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_VLRBAS",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_TPCORR",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_CINDIC",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_PERCOR",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_DESPAR",  MVC_VIEW_CANCHANGE, .T.)
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PERFIX","NTH_VISIV")) == 1 //Verifica se o campo est· visÌvel
						oStruct:setProperty("NT0_PERFIX",  MVC_VIEW_CANCHANGE, .T.)
					EndIf
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PEREX","NTH_VISIV")) == 1 //Verifica se o campo est· visÌvel
						oStruct:setProperty("NT0_PEREX" ,  MVC_VIEW_CANCHANGE, .T.)
					EndIf
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_TPCEXC","NTH_VISIV")) == 1
						oStruct:setProperty("NT0_TPCEXC",  MVC_VIEW_CANCHANGE, .T.)
					EndIf
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_LIMEXH","NTH_VISIV")) == 1
						oStruct:setProperty("NT0_LIMEXH",  MVC_VIEW_CANCHANGE, .T.)
					EndIf
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PERCD","NTH_VISIV")) == 1
						oStruct:setProperty("NT0_PERCD" , MVC_VIEW_CANCHANGE, .T.)
					EndIf
					
				Else
					oStruct:setProperty("*", MVC_VIEW_CANCHANGE, .F.)
				Endif
				
				J096EdtNT1() //Libera NT1 para ediÁ„o de acordo com Tipo de Hono
				
			EndIf
		Else
			J096EdtNT1() //Libera NT1 para ediÁ„o de acordo com Tipo de Hono
		EndIf
		
	Else
		oView:CreateHorizontalBox( 'FORMFIELD', 100 )
		oView:SetOwnerView( 'JURA96CDF_VIEW' ,  'FORMFIELD' )
	EndIF
	//oView:EnableControlBar( .T. )
	oView:SetDescription( STR0019 ) // "CondiÁıes de Faturamento"
	oView:SetOperation( oModel:GetOperation() )
	
	If (JUR96TPFIX()) .And. !(JUR96FAIXA())
		oView:AddUserButton( STR0112, 'MENURUN'  , { |oView| J96CorrCDF(oView:GetModel()) } ) //"Corrigir Valor"
		oView:AddUserButton( STR0114, 'NOCHECKED', { |oView| J96WOFixo(oView) } ) //"WO"
		If !(AllTrim(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PARCE","NTH_VLPAD")) == "2" .And. ;
				AllTrim(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PARFIX","NTH_VLPAD")) == "2")
			oView:AddUserButton( STR0126, 'MENURUN', { |oView| J096Parcela(oView) }	)//"Parcelas"
		EndIf
	EndIf
	
	J96AltParc() //Habilita alteraÁ„o manual da parcela de fixo.
	
	J96DtRef() // sugere a data de referencia inicial da paracela de fixo com base no caso mais antigo
	
	aArmzNT0 := J096ArmzNT0()//Armazena Valores do NT0
	
	oView:SetCloseOnOk({||.T.})
	
	oFWMVCWindow := FWMVCWindow():New()
	oFWMVCWindow:SetView( oView )
	oFWMVCWindow:SetUseControlBar(.T.)
	oFWMVCWindow:SetCentered( .T. )
	oFWMVCWindow:SetPos( 0, 0 )
	oFWMVCWindow:SetSize( 550, 850 )
	oFWMVCWindow:SetTitle( '' )
	oFWMVCWindow:Activate( , bOk )
	
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA96FXA
SubView de Faixa de Valores

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA96FXA( oViewPai )
//-----------------------------------------------
// Funcao que monta um mini view para a digitacao
//-----------------------------------------------
Local oView        := Nil
Local oFWMVCWindow := Nil
Local oStruct      := Nil
Local oStructNTR   := Nil
Local oStructNT1   := Nil
Local oStructNWE   := Nil
Local cAux         := ''
Local nAt          := 0
Local nI           := 0
Local cTpHon       := FwFldGet('NT0_CTPHON')
Local lFixo        := .F.
Local oModel       := oViewPai:GetModel()
Local bOk          := { |oModel| JUR96BOK( oModel, oView, BOTAOFXA, 'NTRDETAIL' ) }

If (nAt := J096TemCpo(BOTAOFXA)) == 0

	Return NIL

ElseIf J096ObrigOk(oModel, aCpoBotoes[nAt][CONFIG], STR0014) // "Fx.Val."
	
	nBotaoAtv  := BOTAOFXA
	oStruct    := FWFormStruct( 2, 'NT0', { |cCampo| Jur96Exibe( cCampo, aCpoBotoes[nAt][CONFIG] ) } )
	oStructNTR := FWFormStruct( 2, 'NTR' )
	If JUR96TPFIX() .And. JUR96FAIXA() //Verifica se o tipo de honor·rios cobra Fixo e se o campo ìNT0_FXABM" ou o ìNT0_FXENCMî est„o visÌveis (NTH_VISIV = ì1î) (Quantidade de Casos).
		oStructNT1 := FWFormStruct( 2, 'NT1' )
		oStructNWE := FWFormStruct( 2, 'NWE' )
		lFixo := .T.
	EndIf
	//oStructNTW := FWFormStruct( 2, 'NTW' )
	
	oStructNTR:RemoveField( 'NTR_CCONTR' )
	oStructNTR:RemoveField( 'NTR_COD' )
	If lFixo
		oStructNT1:RemoveField('NT1_CCONTR')
		oStructNT1:RemoveField('NT1_SEQUEN')
		oStructNT1:RemoveField('NT1_TKRET' )
		oStructNT1:RemoveField('NT1_DCONTR')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_CCLIEN')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_CLOJA' )    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_DCLIEN')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_CTPHON')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_DTPHON')    //campos virtuais utilizados na tela de emiss„o de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_OK'    )
		oStructNWE:RemoveField('NWE_CFIXO' )
	EndIf
	//oStructNTW:RemoveField( 'NTW_CCONTR' )
	
	JurSetAgrp( 'NT0',, oStruct )
	JurSetAgrp( 'NT0',, oStruct )
	JurSetAgrp( 'NT0',, oStruct )
	
	oView := FWFormView():New( oViewPai )
	oView:SetModel( oModel )
	
	oView:AddField( 'JURA96FXA_VIEW' , oStruct   , 'NT0MASTER' )
	oView:AddGrid(  'JURA096_GRIDNTR', oStructNTR, 'NTRDETAIL' )
	If lFixo
		oView:AddGrid(  'JURA096_GRIDNT1', oStructNT1, 'NT1DETAIL' )
		oView:AddIncrementField('NT1DETAIL' , 'NT1_PARC')
		oView:AddGrid(  'JURA096_GRIDNWE', oStructNWE, 'NWEDETAIL' )
		oView:SetNoDeleteLine('JURA096_GRIDNWE')
		oView:SetNoInsertLine('JURA096_GRIDNWE')
		oView:SetNoUpdateLine('JURA096_GRIDNWE')
	EndIf

	oView:CreateHorizontalBox( "BOX_A01_F01", 30 )
	oView:CreateHorizontalBox( "BOX_A01_F02", 70 )
	
	oView:CreateFolder('FOLDER_02','BOX_A01_F02')

	
	oView:AddSheet('FOLDER_02','ABA_01_01', STR0020 )  //"Faixa de Valores"
	If lFixo
		oView:AddSheet('FOLDER_02','ABA_01_02', STR0163 )  //"Parcelas"
		oView:AddSheet('FOLDER_02','ABA_01_03', STR0164 )  //"Faturamento"
	EndIf
	
	oView:CreateHorizontalBox('BOX_A01_F02_01',100,,,'FOLDER_02','ABA_01_01')
	oView:CreateHorizontalBox('BOX_A01_F02_02',100,,,'FOLDER_02','ABA_01_02')
	oView:CreateHorizontalBox('BOX_A01_F02_03',100,,,'FOLDER_02','ABA_01_03')
	
	oView:SetOwnerView( 'JURA96FXA_VIEW' , 'BOX_A01_F01' )
	oView:SetOwnerView( 'JURA096_GRIDNTR', 'BOX_A01_F02_01' )
	If lFixo
		oView:SetOwnerView( 'JURA096_GRIDNT1', 'BOX_A01_F02_02' )
		oView:SetOwnerView( 'JURA096_GRIDNWE', 'BOX_A01_F02_03' )
	EndIf

	oView:SetDescription( STR0020 ) // "Faixa de Valores"
	
	oView:SetOperation( oModel:GetOPeration() )
	
	If lFixo
		oView:AddUserButton( STR0112, 'MENURUN',   { |oView| J96CorrCDF(oView:GetModel()) } ) //"Corrigir Valor"
		oView:AddUserButton( STR0113, 'MENURUN',   { |oView| J96CalcCDF(oView:GetModel()) } ) //"Calcular"
		oView:AddUserButton( STR0114, 'NOCHECKED', { |oView| J96WOFixo(oView) } ) //"WO"
		oView:AddUserButton( STR0126, 'MENURUN',   { |oView| J096Parcela(oView) }	)//"Parcelar"
		J096EdtNT1()
	EndIf
	
	oView:SetCloseOnOk({||.T.})
	
	oFWMVCWindow := FWMVCWindow():New()
	oFWMVCWindow:SetView( oView )
	oFWMVCWindow:SetUseControlBar(.T.)
	oFWMVCWindow:SetCentered( .T. )
	oFWMVCWindow:SetPos( 0, 0 )
	oFWMVCWindow:SetSize( 550, 850 )
	oFWMVCWindow:SetTitle( '' )
	oFWMVCWindow:Activate( , bOk )
	
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96BOK
TudoOk dos botoes com SubView

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR96BOK( oModel, oView, nBotao, cId )
Local aArea     := GetArea()
Local aAreaNTH  := NTH->( GetArea() )
Local aErro     := {}
Local lRet      := .T.
Local lGeraParc := .F.
Local lNewLine  := .F.
Local nI        := 0
Local nJ        := 0
Local oModelAct := FwModelActive()
Local cCTPHON   := FwFldGet( 'NT0_CTPHON' )
Local cNT0Parce := FwFldGet( 'NT0_PARCE' )
Local cNT0Ench  := FwFldGet( 'NT0_ENCH' )
Local cContr    := FwFldGet( 'NT0_COD' )
Local cTpCalc   := FwFldGet( 'NT0_CALFX' )
Local nAt       := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotao} )
Local cCampo    := ''
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local nQtdLine  := oModelNT1:GetQtdLine()
Local nQtdLines := oModelNT1:GetQtdLine()
Local aCpoGrd   := {}
Local nNumParc  := 1
Local oModelNTR := nil
Local nPerFix   := FwFldGet( "NT0_PERFIX" )
Local cDescPar  := ""
Local lFimDtRef := .T.	//Controle do while na geraÁ„o de parcelas
Local dDataIni			//Data de referencia inicial para geraÁ„o de parcelas
Local dDataFim			//Data de referencia final para geraÁ„o de parcelas
Local dDataVenc			//Data de vencimento das parcelas
Local lNT0Parce			//Flag de geracao parcelas pre-definidas ou apenas 1 parcela
Local lOk       := .F.	//Valida o Bot„o da Tela Confirmar
Local lDt       := .T.
Local dDataNT0  := FwFldGet('NT0_DTBASE')
Local cTpCorrecao := FwFldGet('NT0_TPCORR')
Local lQtdCas   := Iif(JUR96FAIXA(),.T.,.F.)
Local nLinhaAtu := 0

cUser := '2'    //AlteraÁıes feitas pelo sistema, deve permitir a manipulaÁ„o autom·tica das parcelas

lRet := J096VlDtNT1() //Valida Datas do Grid NT1

If lRet  // Quando o campo 'NT0_DTBASE' n„o for obrigatÛrio, mas o campo NT0_TPCORR for diferente de '1', obrigar a digitaÁıa do campo: NT0_DTBASE.
	NTH->(DbSetOrder(1)) // NTH_FILIAL+NTH_CTPHON+NTH_CAMPO
	If NTH->(DbSeek(xFilial("NTH")+cCTPHON+"NT0_DTBASE")) .And. (NTH->NTH_OBRIGA == "2")
		If Empty(dDataNT0) .And. AllTrim(cTpCorrecao) == "2"
			lRet := .F.
			ApMsgInfo(STR0185) // "O campo 'Data Base' deve ser preenchido."
		EndIf
	EndIf
	
EndIf

If lRet
	For nI := 1 To Len( aCpoBotoes[nAt][CONFIG] )
		cCampo := AllTrim( aCpoBotoes[nAt][CONFIG][nI][CAMPO] )
		If aCpoBotoes[nAt][CONFIG][nI][OBRIGA] .AND. Empty( FwFldGet( cCampo ) )
			lRet := .F.
			Do Case
			Case nBotao == BOTAOCDF
				JurMsgErro( STR0021 + AllTrim( RetTitle( cCampo ) ) + " (" + cCampo + STR0022 )
			Case nBotao == BOTAOFXA
				JurMsgErro( STR0082 + AllTrim( RetTitle( cCampo ) ) + " (" + cCampo + STR0022 )
			End Case
			Exit
		EndIf
		If (cCampo == 'NT0_DTREFI' .Or. cCampo == 'NT0_DTVENC') .And. aCpoBotoes[nAt][CONFIG][nI][VISIV] == .F. //Analisa se os campos de Data est· visÌvel
			lDt := .F.
		EndIf
	Next
EndIf

//Valida a situaÁ„o do contrato, se o cliente for provisorio o contrato tambem deve ser
Iif(lRet, lRet := J096VldDef(), )

If lRet .and. cId = 'NT1DETAIL' .And. FwFldGet("NT0_TPCORR") == "2" .And. Empty(FwFldGet("NT0_CINDIC"))
	JurMsgErro( STR0097 )// "… preciso preencher o indice!"
	lRet := .F.
EndIF

If lRet
	lRet := oModel:VldData( cId )
	If !lRet
		aErro := oModel:GetErrorMessage()
		JurMsgErro( aErro[6] )
	EndIf
EndIf

If lRet .And. cId = 'NTRDETAIL'
	
	oModelNTR := oModel:GetModel('NTRDETAIL')
	
	If J096TemCpo(BOTAOFXA, .F.) > 0
		
		IF !JMdlNewLine(oModelNTR)
			If !JA125VLFX(oModelNTR , cId)
				lRet := .F.
			EndIf
			
			If lRet
				If !JA125VLTP( oModelNTR , cId , cTpCalc )
					lRet := .F.
				EndIf
			EndIf
		Else
			lRet := .F.
			JurMsgErro( STR0083 )
		EndIf
		
		//Valida se h· faixa iniciada em 0 e uma terminada em 99999.
		If lRet .And. !JVldPerFx(oModelNTR, "NTR_VLINI", "NTR_VLFIM", lQtdCas )
			lRet := .F.
		EndIf
		
		//Valida se h· lacunas entre as faixas
		If lRet .And. !JVldLacFx(oModelNTR, "NTR_VLINI", "NTR_VLFIM", lQtdCas )
			lRet := .F.
		EndIf
		
	EndIf
	
EndIf

If lRet .And. cId = 'NT1DETAIL'
	nLinhaAtu := oModelNT1:GetLine()
	For nI := 1 To nQtdLines
		oModelNT1:GoLine(nI)
		If oModelNT1:IsDeleted()
			Loop
		EndIf
		If !Empty(oModelNT1:GetValue("NT1_DATAIN")) .Or. !Empty(oModelNT1:GetValue("NT1_DATAFI")) .Or. !Empty(oModelNT1:GetValue("NT1_VALORB")) .Or. ;
				!Empty(oModelNT1:GetValue("NT1_DATAVE")) .Or. !Empty(oModelNT1:GetValue("NT1_DESCRI")) .Or. !Empty(oModelNT1:GetValue("NT1_CMOEDA"))
			Do Case
			Case Empty(oModelNT1:GetValue("NT1_DATAIN"))
				JurMsgErro(STR0133+oModelNT1:GetValue("NT1_PARC")+". "+STR0198 ) // Erro na Parcela ### "O campo 'Data Referencia Inicial' deve ser preenchido."
				lRet := .F.
			Case Empty(oModelNT1:GetValue("NT1_DATAFI"))
				JurMsgErro(STR0133+oModelNT1:GetValue("NT1_PARC")+". "+STR0199) // Erro na Parcela ### "O campo 'Data Referencia Final' deve ser preenchido."
				lRet := .F.
			Case Empty(oModelNT1:GetValue("NT1_VALORB"))
				JurMsgErro(STR0133+oModelNT1:GetValue("NT1_PARC")+". "+STR0200) // Erro na Parcela ### "O campo 'Valor Base' deve ser preenchido."
				lRet := .F.
			Case Empty(oModelNT1:GetValue("NT1_DATAVE"))
				JurMsgErro(STR0133+oModelNT1:GetValue("NT1_PARC")+". "+STR0201) // Erro na Parcela ### "O campo 'Data de Vencimento' deve ser preenchido."
				lRet := .F.
			Case Empty(oModelNT1:GetValue("NT1_DESCRI"))
				JurMsgErro(STR0133+oModelNT1:GetValue("NT1_PARC")+". "+STR0202) // Erro na Parcela ### "O campo 'Descricao' deve ser preenchido."
				lRet := .F.
			Case Empty(oModelNT1:GetValue("NT1_CMOEDA"))
				JurMsgErro(STR0133+oModelNT1:GetValue("NT1_PARC")+". "+STR0203) // Erro na Parcela ### "O campo 'Codigo Moeda Fatura' deve ser preenchido."
				lRet := .F.
			EndCase
		EndIf
	Next
	oModelNT1:GoLine(nLinhaAtu)
EndIf

//oView != Nil: na Tela de Contrato n„o È informada, sÛ È informado no bot„o Confirmar da tela "Cond de Faturamente" e "Faixa Faturamento"
If lRet .And. oView != nil .And. JUR96TPFIX()
	J096ConfPa(oModel)
EndIf

If lRet .And. oView <> Nil
	lCtlCndFat:= .T.
EndIf

cUser := '1' //Retorna a alteraÁıes do usu·rio

NTH->(RestArea( aAreaNTH ))
RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR096CPO
Carga dos campos configuraveis

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR096CPO()
Local aArea     := GetArea()
Local aAreaNTH  := NTH->( GetArea() )
Local cFilNTH   := xFilial( 'NTH' )
Local nAt       := 0
Local cConcat	:= ""

NTH->( dbSetOrder( 1 ) )
NTH->( DbSeek( cFilNTH ) )

While !NTH->( EOF() )

	If ( nAt := aScan( aCpoBotoes, { |x| x[CTPHON] == NTH->NTH_CTPHON .AND. X[BOTAO] == NTH->NTH_BOTAO } ) ) == 0
		aAdd( aCpoBotoes, { NTH->NTH_CTPHON, NTH->NTH_BOTAO, {} } )
		nAt := Len( aCpoBotoes )
	EndIf
	
	If Posicione('SX3', 2, NTH->NTH_CAMPO, 'X3_TIPO') == 'C' 
		cConcat := "'"
	Else
		cConcat := ""
	EndIf

	aAdd( aCpoBotoes[nAt][CONFIG], { NTH->NTH_CAMPO, &( '{|| ' +cConcat+ AllTrim( NTH->NTH_VLPAD ) +cConcat+ ' }' ), ( NTH->NTH_VISIV == '1' ), ( NTH->NTH_OBRIGA == '1' ) } )

	If aScan( aCpoInBot, { |x| x[1] == NTH->NTH_CAMPO } ) == 0
		aAdd( aCpoInBot, { NTH->NTH_CAMPO, } )
	EndIf

	NTH->( dbSkip() )
End

NTH->(RestArea( aAreaNTH ))
RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96INI
Inicializacao dos campos configuraveis na troca do tipo

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR96INI()
Local cCTPHON := FwFldGet( 'NT0_CTPHON' )
Local lRet    := cCTPHON
Local nI      := 0
Local nJ      := 0
Local oModel  := FwModelActive()
Local aErro   := {}
Local cMsg    := ''
Local cCampo  := ''
Local lErro   := .F.

For nI := 1 To Len( aCpoBotoes )

	If aCpoBotoes[nI][CTPHON] == cCTPHON

		For nJ := 1 To Len( aCpoBotoes[nI][CONFIG] )
			cCampo := AllTrim( aCpoBotoes[nI][CONFIG][nJ][CAMPO]  )

			If !oModel:LoadValue( FwFindId( cCampo ), cCampo, Eval( aCpoBotoes[nI][CONFIG][nJ][INICIA] ) )

				aErro := oModel:GetErrorMessage()

				cMsg  := STR0024 + cCampo + ; // "N„o foi possÌvel inicializar o campo "
				STR0025  +  GetCbSource( aCpoBotoes[nI][CONFIG][nJ][INICIA] ) + CRLF + aErro[6] //" com o conte˙do "

				JurMsgErro( cMsg )

				Alert( cMsg )

				lErro := .T.

				Exit

			EndIf

			If lErro
				Exit
			EndIf

		Next

	EndIf

Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96EXIBE
Verificacao dos campos a serem exibidos na SubView

@author David GonÁalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR96EXIBE( pCampo, paCampos )
Local lRet := .F.
Local vPosicao  := 0

vPosicao := aScan( paCampos, { |x| PadR( x[CAMPO], 10 ) == PadR( pCampo, 10 ) } )

lRet := ( vPosicao > 0 .AND. paCampos[vPosicao][VISIV] )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96TPFIX
Verifica se o Tipo de Honor·rios È Fixo

@author Fabio Crespo Arruda
@since 22/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR96TPFIX( cTpHon )
Local lRet      := .F.
Local vaArea    := GetArea()

Default cTpHon  := FwFldGet('NT0_CTPHON') 

	If !Empty(cTpHon)
		NRA->( dbSetOrder( 1 ) )
		NRA->( dbSeek( xFilial('NRA') + cTpHon ) )
		lRet := NRA->NRA_COBRAF == '1'
	EndIF
	RestArea( vaArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96FAIXA
Verifica se o campo ìNT0_FXABM" ou o ìNT0_FXENCMî est„o visÌveis 
(NTH_VISIV = ì1î) na configuraÁ„o de Tipo de Honor·rios, o que 
caracteriza os tipos de honor·rios por Faixa - Quantidade de Casos.

@author Cristina Cintra
@since 10/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR96FAIXA( cTpHon )
Local lRet      := .F.
Local aArea     := GetArea()
Local aAreaNTH  := NTH->( GetArea() )

Default cTpHon  := FwFldGet('NT0_CTPHON') 

	If !Empty(cTpHon)
		NTH->( dbSetOrder( 1 ) ) //NTH_FILIAL+NTH_CTPHON+NTH_CAMPO                                                                                                                                 
		NTH->( dbSeek( xFilial('NTH') + cTpHon + 'NT0_FXABM' ) )
		lRet := NTH->NTH_VISIV == '1'
		If !lRet
			NTH->( dbSeek( xFilial('NTH') + cTpHon + 'NT0_FXENCM' ) )
			lRet := NTH->NTH_VISIV == '1'		
		EndIf
	EndIf
	NTH->(RestArea( aAreaNTH ))
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96TUDOK
Valida os campos na hora de salvar

@author Fabio Crespo Arruda
@since 22/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR96TUDOK(oModel)
Local lRet      := .T.
Local aArea     := GetArea()
Local oModelNUT := oModel:GetModel('NUTDETAIL')
Local oModelNTK := oModel:GetModel('NTKDETAIL')
Local oModelNTJ := oModel:GetModel('NTJDETAIL')
Local oModelNXP := oModel:GetModel('NXPDETAIL')
Local nQtdNUT   := oModelNUT:GetQtdLine()
Local nQtdNXP   := oModelNXP:GetQtdLine()
Local nI        := 0
Local aQtTD     := 0
Local aTpAti    := {}
Local aTpDsp    := {}
Local aNTJAti   := {}
Local aNTKDsp   := {}
Local nLinNTJ   := oModelNTJ:nLine
Local nLinNTK   := oModelNTK:nLine
Local nLinNUT   := oModelNUT:nLine
Local nPosAti   := 0
Local nPosDsp   := 0
Local nQtdDel   := 0
Local nValDiv   := 0
Local aCodPre   := {}
Local cQuery    := ""
Local cMsgErr   := ""
Local cCodCtr   := ""
Local nFor      := 0
Local nLenCod   := 0

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR
	
	If !JUR96TPHAT(oModel)
		JurMsgErro(STR0028) //"N„o È possÌvel utilizar este tipo de honor·rios, pois n„o est· ativo"
		lRet := .F.
	EndIf
	
	If lRet .AND. (oModel:GetValue("NT0MASTER","NT0_DISCAS") = "2" .AND. Empty(oModel:GetValue("NT0MASTER","NT0_TITFAT")) )
		JurMsgErro(STR0029) // "… necess·rio preencher o TÌtulo de Faturamento quando este n„o discriminado na fatura"
		lRet := .F.
	EndIf
	
	If lRet .And. FwFldGet('NT0_ATIVO') == '1' // Indica que o contrato est· ativo
		nQtdDel := 0
		For nI := 1 To nQtdNUT
			If oModelNUT:IsDeleted(nI)
				nQtdDel += 1
			EndIf
			
			If Empty(oModelNUT:GetValue('NUT_CCASO',nI)) .And. !oModelNUT:IsDeleted(nI) .And. !IsInCallStack("JURA070")
				lRet := .F.
				JurMsgErro( STR0137 )	// "… obrigatÛrio informar o n˙mero do caso!"
				Exit
			EndIf
		Next nI
	Endif
	
	If lRet .And. nQtdDel == nQtdNUT .And. !IsInCallStack("JURA070") .And. FwFldGet('NT0_ATIVO') == '1' // Indica que o contrato est· ativo
		lRet := .F.
		JurMsgErro( STR0108 )	// "… obrigatÛrio vincular pelo menos um caso "
	EndIf
	
	If lRet
		If !JUR96BOK( oModel,, BOTAOFXA, 'NTRDETAIL' ) .Or. ;
			!JUR96BOK( oModel,, BOTAOCDF, 'NT1DETAIL' )
			lRet := .F.
		Endif
	Endif
	
	IF lRet .AND. FwFldGet("NT0_SIT") == '2'   //Obriga os preenchimeo para contr. definitivo
		IF Empty(FwFldGet("NT0_CPART1"))
			lRet := .F.
			JurMsgErro(STR0208) //"O Revisor deve ser preenchido quando o contrato for definitivo. Verifique!"
		EndIf
		IF lRet .AND.  Empty(FwFldGet("NT0_CESCR"))
			lRet := .F.
			JurMsgErro(STR0098 +alltrim(RETTITLE('NT0_CESCR'))+ " (NT0_CESCR)" +  STR0099) //O campo "" deve ser preenchido quando o contrato for definitivo
		EndIf
		
	EndIF
	
EndIf

If lRet .And. (oModel:IsFieldUpdated("NT0MASTER","NT0_TITFAT") .Or. oModel:IsFieldUpdated("NT0MASTER","NT0_NOME"))
	J96ATUNT5(oModel:GetModel("NT5DETAIL"))
EndIf

If lRet .And. oModel:GetOperation() == OP_INCLUIR
	// Verifica se existe Tipo de Atividade n„o cobr·vel no contrato
	If JMdlNewLine(oModelNTJ)
		aTpAti := J096QTDE('NUB', '2', FwFldGet("NT0_CCLIEN"), FwFldGet("NT0_CLOJA"))
		For nI := 1 To Len(aTpAti)
			If oModelNTJ:GetQtdLine() == 1 .And.  Empty(oModelNTJ:GetValue("NTJ_CTPATV"))
				oModelNTJ:GoLine( 1 )
			Else
				oModelNTJ:AddLine()
			EndIf
			oModel:SetValue("NTJDETAIL", "NTJ_CTPATV", aTpAti[nI])
		Next
		
	Else
		aTpAti := J096QTDE('NUB', '2', FwFldGet("NT0_CCLIEN"), FwFldGet("NT0_CLOJA"))
		For nI := 1 To oModelNTJ:GetQtdLine()
			oModelNTJ:GoLine( nI )
			If !oModelNTJ:IsDeleted( nI )
				aadd(aNTJAti, oModelNTJ:GetValue("NTJ_CTPATV") )
			EndIf
		Next
		aSort(aTpAti)
		aSort(aNTJAti)
		If Len(aTpAti) == Len(aNTJAti)
			For nI := 1 To Len(aTpAti)
				If aTpAti[nI] == aNTJAti[nI]
					nPosAti := 1
				Else
					nPosAti := 0
					Exit
				EndIf
			Next
		Else
			nPosAti := 0
		EndIf
		If nPosAti = 0
			If ApMsgYesNo( STR0104 )  //"O cadastro de tipo de atividade n„o cobr·vel do contrato est· diferente do cadastro de cliente. Deseja atualizar com o cadastro do cliente?"
				For nI := 1 To oModelNTJ:GetQtdLine()
					oModelNTJ:GoLine( nI )
					If !oModelNTJ:IsDeleted( nI )
						oModelNTJ:DeleteLine()
					EndIf
				Next
				
				For nI := 1 To Len(aTpAti)
					oModelNTJ:AddLine()
					oModel:SetValue("NTJDETAIL", "NTJ_CTPATV", aTpAti[nI])
				Next
			EndIf
		EndIf
		oModelNTJ:GoLine( nLinNTJ )
	EndIf
	
	// Verifica se existe Tipo de Despesa n„o cobr·vel no contrato
	If JMdlNewLine(oModelNTK)
		
		aTpDsp := J096QTDE('NUC', '2', FwFldGet("NT0_CCLIEN"), FwFldGet("NT0_CLOJA"))
		For nI := 1 To Len(aTpDsp)
			If oModelNTK:GetQtdLine() == 1 .And.  Empty(oModelNTK:GetValue("NTK_CTPDSP"))
				oModelNTK:GoLine( 1 )
			Else
				oModelNTK:AddLine()
			EndIf
			oModel:SetValue("NTKDETAIL", "NTK_CTPDSP", aTpDsp[nI])
		Next
		
	Else
		aTpDsp := J096QTDE('NUC', '2', FwFldGet("NT0_CCLIEN"), FwFldGet("NT0_CLOJA"))
		For nI := 1 To oModelNTK:GetQtdLine()
			oModelNTK:GoLine( nI )
			If !oModelNTK:IsDeleted( nI )
				aadd(aNTKDsp, oModelNTK:GetValue("NTK_CTPDSP") )
			EndIf
		Next
		aSort(aTpDsp)
		aSort(aNTKDsp)
		If Len(aTpDsp) == Len(aNTKDsp)
			For nI := 1 To Len(aTpDsp)
				If aTpDsp[nI] == aNTKDsp[nI]
					nPosDsp := 1
				Else
					nPosDsp := 0
					Exit
				EndIf
			Next
		Else
			nPosDsp := 0
		EndIf
		If nPosDsp = 0
			If ApMsgYesNo( STR0105 )  //"O cadastro de tipo de despesa n„o cobr·vel do contrato est· diferente do cadastro de cliente. Deseja atualizar com o cadastro do cliente?"
				For nI := 1 To oModelNTK:GetQtdLine()
					oModelNTK:GoLine( nI )
					If !oModelNTK:IsDeleted( nI )
						oModelNTK:DeleteLine()
					EndIf
				Next
				
				For nI := 1 To Len(aTpDsp)
					oModelNTK:AddLine()
					oModel:SetValue("NTKDETAIL", "NTK_CTPDSP", aTpDsp[nI])
				Next
			EndIf
		EndIf
		oModelNTK:GoLine( nLinNTK )
	EndIf
EndIf

If lRet .And. !IsInCallStack("JURA070") .and. FwFldGet("NT0_ATIVO") == "1"
	For nI := 1 To nQtdNUT
		oModelNUT:goLine(nI)
		If !oModelNUT:IsDeleted(nI)
			lRet := J96VldCaso()
			If !lRet
				Exit
			EndIf
		EndIf
	Next
	oModelNUT:goLine(nLinNUT)
EndIf

If lRet
	For nI := 1 To nQtdNXP
		oModelNXP:GoLine( nI )
		If !oModelNXP:IsDeleted( nI )
			nValDiv := nValDiv + oModelNXP:GetValue("NXP_PERCEN")
			
			If (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4) .And. ;
				!Empty(oModelNXP:GetValue("NXP_CBANCO")) .And. !Empty(oModelNXP:GetValue("NXP_CAGENC")) .And. !Empty(oModelNXP:GetValue("NXP_CCONTA"))
				lRet := JURGETDADOS("SA6",1,XFILIAL("SA6")+oModelNXP:GetValue("NXP_CBANCO")+oModelNXP:GetValue("NXP_CAGENC")+oModelNXP:GetValue("NXP_CCONTA"),"A6_BLOCKED") == "2"
				If !lRet
					JurMsgErro(STR0102 + CRLF + STR0121 + oModelNXP:GetValue("NXP_CBANCO") + CRLF + STR0122 + oModelNXP:GetValue("NXP_CAGENC") + CRLF + STR0123 + oModelNXP:GetValue("NXP_CCONTA")) // "A conta corrente est· Inativa e n„o pode ser usada para Faturamento!"
				EndIf
			EndIf
			
			If oModel:IsFieldUpdated('NXPDETAIL','NXP_CLIPG') .or. oModel:IsFieldUpdated('NXPDETAIL','NXP_LOJAPG')
				If !(lRet := J096VldCon(oModel))
					Exit
				EndIf
			EndIf
			
		EndIf
	Next
	
	If lRet .and. (nValDiv <> 100.00)
		lRet := .F.
		JurMsgErro(STR0119 + AllTrim(Str(nValDiv))) // "A soma dos pagadores deve ser igual a 100%. " +CRLF+ "Valor atual: "
	EndIf
EndIf

If lRet .And. oModel:GetOperation() == OP_ALTERAR
	
	cCodCtr := oModel:GetValue("NT0MASTER","NT0_COD")
	
	If J96AltCtr(oModel)
		
		cQuery := " select distinct" + CRLF
		cQuery += "     NX0.NX0_COD" + CRLF
		cQuery += " from" + CRLF
		cQuery += "     " + RetSqlName("NX8") + " NX8 (nolock)" + CRLF
		cQuery += "     inner join " + RetSqlName("NX0") + " NX0 (nolock)" + CRLF
		cQuery += "         on( NX0.NX0_FILIAL     = '" + xFilial("NX0") + "'" + CRLF
		cQuery += "             and NX0.NX0_COD    = NX8.NX8_CPREFT" + CRLF
		cQuery += "             and NX0.NX0_SITUAC IN ('2','3','4','5','6','7','9','A','B')" + CRLF
		cQuery += "             and NX0.D_E_L_E_T_ = ' ')" + CRLF
		cQuery += " where" + CRLF
		cQuery += "     NX8.NX8_FILIAL     = '" + xFilial("NX8") + "'" + CRLF
		cQuery += "     and NX8.NX8_CCONTR = '" + cCodCtr + "'" + CRLF
		cQuery += "     and NX8.D_E_L_E_T_ = ' '" + CRLF
		cQuery += " order by" + CRLF
		cQuery += "     NX0.NX0_COD" + CRLF
		
		aCodPre := JurSQL(cQuery,"*")
		nLenCod := Len(aCodPre)
		
		If nLenCod > 0
			cMsgErr := STR0151 //"AtenÁ„o: as alteraÁıes feitas n„o refletir„o na(s) prÈ-fatura(s) em aberto: "
			For nFor := 1 To nLenCod
				cMsgErr += aCodPre[nFor][1] + IIf(nFor < nLenCod , ", ", ".")
			Next nFor
			MsgAlert(cMsgErr, STR0150) //"AtenÁ„o"
		EndIf
		
	EndIf
EndIf

If  oModel:GetOperation() == OP_EXCLUIR
	
	cCodCtr := oModel:GetValue("NT0MASTER","NT0_COD")
	
	cQuery := "SELECT NW3.NW3_CJCONT FROM " + RetSqlName("NW3") + " NW3" +CRLF
	cQuery += " Where NW3.NW3_FILIAL = '" + xFilial("NW3") + "'" + CRLF
	cQuery += " AND EXISTS (SELECT '1' FROM " + RetSqlName("NT0") + " NT0" +CRLF
	cQuery += " WHERE NT0.NT0_FILIAL = '" + xFilial("NT0") + "'" + CRLF
	cQuery += " AND NT0.D_E_L_E_T_ = ' '" + CRLF
	cQuery += " AND NT0.NT0_COD = NW3.NW3_CCONTR " + CRLF
	cQuery += " AND NW3.NW3_CCONTR = '"+ cCodCtr +"')"+ CRLF  
	cQuery += " AND NW3.D_E_L_E_T_ = ' ' " + CRLF
	
	aQtTD := JurSQL(cQuery,"NW3_CJCONT")
	
	If Len(aQtTD) > 0
		lRet := .F.
		JurMsgErro( STR0153+aQtTD[1][1]+"." ) // "O contrato n„o pode ser excluido pois pertence a junÁ„o "
	EndIf
	
EndIf

RestArea( aArea )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J096VldCon
Rotina para validadar os contatos do encaminhamento de fatura.
 

@author Luciano Pereira dos Santos
@since 16/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096VldCon(oModel)
Local lRet		:= .T.
Local nI 		:= 0
Local oModelNVN := oModel:GetModel('NVNDETAIL')

For nI := 1 to oModelNVN:GetQtdLine()
	oModelNVN:goLine(nI) 
	If !oModelNVN:IsDeleted(nI)
		If !(lRet := J096VldCnt(,.T.))
			Exit
		EndIf
	EndIf	
Next nI

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96TPHAT
Verifica se o Tipo de honor·rios esta ativo

@author Fabio Crespo Arruda
@since 22/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR96TPHAT(oModel)
Local lRet   := .T.
Local aArea := GetArea()
Local cAtivo := ''

If !Empty( oModel:GetValue('NT0MASTER','NT0_CTPHON') )
	cAtivo := JURGETDADOS('NRA', 1 , xFilial('NRA') + oModel:GetValue('NT0MASTER','NT0_CTPHON'), 'NRA_ATIVO')
	lRet := cAtivo == '1'
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA96TIT()
Preenche o TÌtulo do Contrato do campo de descriÁ„o

Uso Geral.
@Return cRet	         	Retorna o tÌtulo do caso
@sample
@author Fabio Crespo ARruda
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA96TIT(cCliente, cLoja, cCaso)
Local cRet      := ""
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seq¸Íncia da numeraÁ„o do caso (1 - Por cliente / 2 - Independente)

Default cCliente := ""
Default cLoja    := ""
Default cCaso    := ""

IF IsInCallStack('JURA096') .OR.  IsInCallStack('JURA056') .Or. IsInCallStack('JURA109')
//	cRet := GetAdvFVal('NVE',"NVE_TITULO",,XFILIAL("NVE")+cCliente+cLoja+cCaso,1)
	If cNumClien == "1"
		cRet := JURGETDADOS('NVE',1,XFILIAL("NVE")+cCliente+cLoja+cCaso,"NVE_TITULO")
	Else
		cRet := JURGETDADOS('NVE',3,XFILIAL("NVE")+cCaso,"NVE_TITULO")
	EndIF
EndIF

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc}
CriaÁ„o da validaÁ„o na consulta padr„o de cliente para filtrar de acordo com o
grupo ou de acordo com o cliente do contrato

Uso Geral.
@Return nRet	         	Cliente e Loja
@sample
@author Fabio Crespo ARruda
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96SA1NT0()
Local oModel := FwModelActive()
Local cRet   := "@#@#"
Local cCampo := AllTrim(ReadVar())

If oModel:GetId() == 'JURA096'
//	If !FwFldGet("NT0_TPFAT") == '1'
	If !Empty(FwFldGet("NT0_CGRPCL"))
		//cRet := "@#SA1->A1_GRPVEN == '"+oModel:GetValue('NT0MASTER','NT0_CGRPCL')+"'@#"
	Else
		Do Case
			Case "NT0_" $ cCampo
				cRet := "@#@#"
			Case "NUT_" $ cCampo
				cRet := "@#SA1->A1_COD == '" + FwFldGet("NT0_CCLIEN") + "' .And. SA1->A1_LOJA == '" + FwFldGet("NT0_CLOJA") + "'@#"
		End Case
	EndIf
//  EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur096VFim
ValidaÁ„o do valor Final no cadastro de faixa de valors do contrato

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Claudio Donizete de Souza
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function Jur096VFim
Local lRet := M->&("NTR_VLFIM") >= FwFldGet("NTR_VLINI")

	If !lRet
		JurMsgErro(STR0115) //"Valor final deve ser maior ou igual ao valor inicial"
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur096VIni
ValidaÁ„o do valor inicial no cadastro de faixa de valors do contrato

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Claudio Donizete de Souza
@since 01/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function Jur096VIni
Local lRet := M->&("NTR_VLINI") <= FwFldGet("NTR_VLFIM") .Or. FwFldGet("NTR_VLFIM") == 0

	If !lRet
		JurMsgErro(STR0116) //"Valor inicial deve ser menor ou igual ao valor final"
	EndIf

Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096Commit∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  17/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Validacao da amarracao de clientes e casos versus contrato  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function J096Commit(oModel)
Local aSaveLn 	:= FWSaveRows()
Local oModelNVN	:= oModel:GetModel("NVNDETAIL")
Local oModelNUT	:= oModel:GetModel("NUTDETAIL")
Local nQtdLines	:= oModelNVN:GetQtdLine()
Local cContrato	:= oModel:GetValue("NT0MASTER","NT0_COD")
Local cFilAc8	:= xFilial('AC8')
Local cFilEnt	:= xFilial('NVN')
Local nX		:= 0
Local cContato	:= ""
Local cCodEnt	:= ""
Local lRet 		:= .T.
Local aArea     := GetArea()
Local nNUT		:= 1
Local aNUT		:= {}

IF !JMdlNewLine(oModelNVN)

	For nX := 1 To nQtdLines
		cContato := oModelNVN:GetValue('NVN_CCONT', nX )
		cCodEnt  := oModelNVN:GetValue('NVN_COD', nX )
	  // Relacao de Contatos x Entidade
		AC8->( dbSetOrder( 2 ) ) //AC8_FILIAL+AC8_ENTIDA+AC8_FILENT+AC8_CODENT+AC8_CODCON
		If AC8->( dbSeek( cFilAc8+'NVN'+cFilEnt+PadR(cContrato+cCodEnt, TamSx3('AC8_CODENT')[1] ), .T.) )
			If oModelNVN:IsDeleted( nX )
				RecLock('AC8',.F.)
				AC8->( dbDelete() )
				AC8->( MsUnLock() )
			ElseIf oModelNVN:IsUpdated()
				RecLock('AC8',.F.)
				AC8->AC8_FILIAL := cFilAc8
				AC8->AC8_ENTIDA	:= 'NVN'
				AC8->AC8_FILENT	:= cFilEnt
				AC8->AC8_CODENT	:= PadR(cContrato+cCodEnt, TamSx3('AC8_CODENT')[1] )
				AC8->AC8_CODCON	:= cContato
				AC8->( MsUnLock() )
			EndIf
		ElseIf !oModelNVN:IsDeleted( nX ) //Gravar Novo
			RecLock('AC8',.T.)
			AC8->AC8_FILIAL := cFilAc8
			AC8->AC8_ENTIDA	:= 'NVN'
			AC8->AC8_FILENT	:= cFilEnt
			AC8->AC8_CODENT	:= PadR(cContrato+cCodEnt, TamSx3('AC8_CODENT')[1] )
			AC8->AC8_CODCON	:= cContato
			AC8->( MsUnLock() )
		EndIf

	Next nX

EndIF

RestArea( aArea )
IF !oModel:GetOperation() == OP_INCLUIR

	lRet := FWFormCommit(oModel)
	
	NT0->( DbSetOrder(1) ) // recolocado pois estava deposicionando no commit da alteraÁ„o
	NT0->( DbSeek( xFilial('NT0')+cContrato ) )
	
	IF oModel:GetOperation() == 4
		IF oModel:IsFieldUpdated("NT0MASTER","NT0_DESPAD") .Or. oModel:IsFieldUpdated("NT0MASTER","NT0_TPERCD")
			lRet := J096DesCs(oModel)
		
		ElseIf !Empty(oModel:GetValue("NT0MASTER","NT0_DESPAD"))
			For nNUT := 1 to oModelNUT:GetQtdLine()
				If !oModelNUT:IsDeleted(nNUT) .and. (oModelNUT:IsInserted(nNUT) .or. oModelNUT:IsUpdated(nNUT)) 
					aAdd(aNUT,nNUT)
				EndIf
			Next nNUT
		    
		    If !Empty(aNUT) 
		    	lRet := J096DesCs(oModel,aNUT)
		    EndIf
		
		EndIf
	EndIf
	
	If !lRet
		JurMsgErro( STR0134 ) //"N„o foi possivel alterar o desconto em pelo menos um dos casos do contrato!"
	EndIf
	
Else

	lRet := FWFormCommit(oModel)

	NT0->( DbSetOrder(1) ) // recolocado pois estava deposicionando no commit da alteraÁ„o
	NT0->( DbSeek( xFilial('NT0')+cContrato ) )

	IF lRet .And. oModel:GetOperation() != 5
		IF !Empty(oModel:GetValue("NT0MASTER","NT0_DESPAD"))
			lRet := J096DesCs(oModel)
		EndIf
	EndIf

	If !lRet
		JurMsgErro( STR0134 ) //"N„o foi possivel alterar o desconto em pelo menos um dos casos do contrato!"
	EndIf

EndIF

If lRet
	J096CPYCnt( oModel ) //atualiza o conteudo do array _aCnt096 
EndIf

//Fila de sincronizaÁ„o
If lRet .And. lJ170GRAVA
	J170GRAVA(oModel, xFilial('NT0') + cContrato)
EndIf

FWRestRows( aSaveLn )

Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J96SA1NTOV∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  17/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Validacao da amarracao de clientes e casos versus contrato  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J96SA1NT0V()
Local lRet := .T.
Local oModel  := FwModelActive()
Local cGrupo  := ""
Local cClien  := ""
Local cLoja   := ""

If IsInCallStack( 'JURA096' )
	
	cGrupo  :=  oModel:GetValue("NT0MASTER", "NT0_CGRPCL")
	cClien  :=  oModel:GetValue("NT0MASTER", "NT0_CCLIEN")
	cLoja   :=  oModel:GetValue("NT0MASTER", "NT0_CLOJA")
	
	//<-Para validar se a sigla do revisor n„o esta bloqueada e se a mesma È v·lida ->
	//<- FindFunction("J33RgBloq") --> Verifica se a funÁ„o esta presente no RPO para evidar erroLog ->
	If __ReadVar $ "M->NT0_SIGLA1".And.FindFunction("J33RgBloq")
		// Valida se o registro esta bloqueado atraves de ???_MSBLQL
		IF !J33RgBloq('NT0_SIGLA1',9)
			lRet := .F.
		EndIf
	EndIf
	
	// Para o cÛdigo do grupo do cliente
	If __ReadVar $ "M->NT0_CGRPCL"
		// Se o cliente anteriormente selecionado n„o fizer parte do grupo, limpa ele
		If Empty( cGrupo ) .Or. !ExistCpo( "ACY", cGrupo, 1 ) .Or. (!Empty(cClien) .And. !Empty(cLoja) .And. JURGETDADOS("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_GRPVEN") <> cGrupo)
			oModel:ClearField( "NT0MASTER", "NT0_CCLIEN")
			oModel:ClearField( "NT0MASTER", "NT0_CLOJA")
			oModel:ClearField( "NT0MASTER", "NT0_DCLIEN")
			If Empty( cGrupo )
				oModel:ClearField( "NT0MASTER", "NT0_DGRPCL")
			EndIf
			
			// Campos especÌficos do NT0
			oModel:ClearField( "NT0MASTER", "NT0_CPART1")
			oModel:ClearField( "NT0MASTER", "NT0_DPART1")
			oModel:ClearField( "NT0MASTER", "NT0_CESCR")
			oModel:ClearField( "NT0MASTER", "NT0_DESCR")
			oModel:ClearField( "NT0MASTER", "NT0_CMOE")
			oModel:ClearField( "NT0MASTER", "NT0_DMOE")
			oModel:ClearField( "NT0MASTER", "NT0_CIDIO")
			oModel:ClearField( "NT0MASTER", "NT0_DIDIO")
			
		Else
			oModel:LoadValue( "NT0MASTER", "NT0_DGRPCL", JURGETDADOS("ACY", 1, xFilial("ACY") + cGrupo, "ACY_DESCRI" ) )
		EndIf
	EndIf
	
	// Para o cÛdigo do cliente
	If lRet .And. __ReadVar $ "M->NT0_CCLIEN|M->NT0_CLOJA"
		
		If Empty(cClien) .Or. __ReadVar $ "M->NT0_CCLIEN"
			oModel:ClearField( "NT0MASTER", "NT0_CLOJA")
			oModel:ClearField( "NT0MASTER", "NT0_DCLIEN")
			
			// Campos especÌficos do NT0
			oModel:ClearField( "NT0MASTER", "NT0_SIGLA1")
			oModel:ClearField( "NT0MASTER", "NT0_DPART1")
			oModel:ClearField( "NT0MASTER", "NT0_CESCR")
			oModel:ClearField( "NT0MASTER", "NT0_DESCR")
			oModel:ClearField( "NT0MASTER", "NT0_CMOE")
			oModel:ClearField( "NT0MASTER", "NT0_DMOE")
			oModel:ClearField( "NT0MASTER", "NT0_CIDIO")
			oModel:ClearField( "NT0MASTER", "NT0_DIDIO")
			
		Else
			// Se a loja estiver preenchida, considera ela na procura, se n„o, por enquanto sÛ avalia o cliente.
			If !Empty(cLoja)
				lRet := ExistCpo( "SA1", cClien + cLoja, 1 ) .And. JURGETDADOS('NUH',1,xFilial('NUH')+cClien + cLoja,'NUH_PERFIL') == '1'
			Else
				return .T.
			EndIf
			// Repreenche o cÛdigo do grupo (Independentemente de j· estar certo ou n„o)
			If lRet
				oModel:LoadValue( "NT0MASTER", "NT0_CGRPCL", JURGETDADOS("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" ) )
				cGrupo := JURGETDADOS( "SA1", 1, xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" )
				oModel:LoadValue( "NT0MASTER", "NT0_DGRPCL", JURGETDADOS("ACY",1,xFilial("ACY") + cGrupo,"ACY_DESCRI" ) )
				oModel:LoadValue( "NT0MASTER", "NT0_DCLIEN", JURGETDADOS("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_NOME" ) )
			EndIf
		EndIf
	EndIF
	
EndIf

If lRet .And. __ReadVar $ "M->NXP_CLIPG"
	If !Empty(FwFldGet("NXP_CLIPG")) .And. Empty(FwFldGet("NXP_LOJAPG"))
		lRet := ExistCpo('SA1', FwFldGet("NXP_CLIPG"))
	EndIF
EndIF

If lRet .And. __ReadVar $ "M->NXP_LOJAPG"
	If !Empty(FwFldGet("NXP_CLIPG")) .And. !Empty(FwFldGet("NXP_LOJAPG"))
		lRet := ExistCpo( "SA1", FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG"), 1 )
		If lRet
			If Empty(JURGETDADOS('NUH',1,xFilial('NUH')+FwFldGet("NXP_CLIPG") + FwFldGet("NXP_LOJAPG"),'NUH_COD'))
				lRet := .F.
				JurMsgErro(STR0092) // "O Cliente/Loja inv·lido"
			EndIf
		EndIf
	EndIF
EndIF


If lRet .And. __ReadVar $ "M->NXG_CLIPG"
	If !Empty(FwFldGet("NXG_CLIPG")) .And. Empty(FwFldGet("NXG_LOJAPG"))
		lRet := ExistCpo('SA1', FwFldGet("NXG_CLIPG"))
	EndIF
EndIF

If lRet .And. __ReadVar $ "M->NXG_LOJAPG"
	If !Empty(FwFldGet("NXG_CLIPG")) .And. !Empty(FwFldGet("NXG_LOJAPG"))
		lRet := ExistCpo( "SA1", FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG"), 1 )
		If lRet
			If Empty(JURGETDADOS('NUH',1,xFilial('NUH')+FwFldGet("NXG_CLIPG") + FwFldGet("NXG_LOJAPG"),'NUH_COD'))
				lRet := .F.
				JurMsgErro(STR0092) // "O Cliente/Loja inv·lido"
			EndIf
		EndIf
	EndIF
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldCaso
FunÁ„o utilizada para validar o caso da tabela NUT

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Felipe Bonvicini Conti
@since 02/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VldCaso()
Local lRet      := .T.
Local oModel    := FwModelActive()
Local oModelNUT := Nil
Local oModelNT0 := Nil
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seq¸Íncia da numeraÁ„o do caso (1 - Por cliente / 2 - Independente)
Local aArea     := GetArea()
Local aAreaNVE  := NVE->( GetArea() )
Local cCobravel := ""
Local cClient	:= ""
Local cLoja     := ""
Local cContr    := ""
Local cTpHon    := ""
Local cAtivo    := ""
Local aCliLoj   := {}
Local cCaso     := ""

Chkfile('NVE')

If oModel:GetId() == 'JURA096'
	
	oModelNT0 := oModel:GetModel('NT0MASTER')
	oModelNUT := oModel:GetModel('NUTDETAIL')
	
	If !Empty(oModelNUT:GetValue('NUT_CCASO'))
		
		If cNumClien == "1"
			If Empty(oModelNUT:GetValue('NUT_CCLIEN')) .Or. Empty(oModelNUT:GetValue('NUT_CLOJA'))
				lRet := .F.
			Else
				cClient	:= oModelNUT:GetValue('NUT_CCLIEN')
				cLoja   := oModelNUT:GetValue('NUT_CLOJA')
				cCaso   := oModelNUT:GetValue('NUT_CCASO')
				
				NVE->(DbSetOrder(1)) // NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_SITUAC
				If NVE->(DbSeek(xFilial("NVE")+cClient+cLoja+cCaso))
					cCobravel := NVE->NVE_COBRAV
				Else
					JurMsgErro(STR0196) //"Cliente, loja e caso inv·lidos."
					lRet := .F.
				EndIf
			EndIf
			
		ElseIf cNumClien == "2"
			cCaso   := oModelNUT:GetValue('NUT_CCASO')
			
			NVE->(dbSetOrder(3)) //NVE_FILIAL+NVE_NUMCAS+NVE_SITUAC
			If NVE->(dbSeek(xFilial('NVE')+cCaso))
				cCobravel := NVE->NVE_COBRAV
				aCliLoj := JCasoAtual(cCaso)
				If !Empty(aCliLoj)
					cClient := aCliLoj[1][1]
					cLoja   := aCliLoj[1][2]
				EndIf
			Else
				JurMsgErro(STR0197) //"Caso inv·lido." 
				lRet := .F.
			EndIf
		EndIf
		
		If lRet .And. cCobravel == "2"
			JurMsgErro(STR0120) //"Este caso n„o pode ser vinculado pois È um caso n„o cobr·vel."
			lRet := .F.
		Elseif lRet .And. cCobravel == "1"
			cContr := oModelNT0:GetValue("NT0_COD")
			cTpHon := oModelNT0:GetValue("NT0_CTPHON")
			cAtivo := oModelNT0:GetValue("NT0_ATIVO")
			
			lRet := J096VlTpHo(cCaso, cContr, cClient, cLoja, cTpHon, cAtivo)
			
			If lRet
				lRet := J096VDespTab(cClient, cLoja, cCaso)
			EndIf
			
		Endif
		
	EndIf
	
EndIf

RestArea(aAreaNVE)
RestArea(aArea)

Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096FilRev∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  19/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Filtro para SeleÁ„o de Revisores para o Contrato            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096FilRev()
Local lRet := .T.
Local aArea	:= GetArea()

If !Empty( RD0->RD0_DTADEM ) .Or. RD0->RD0_MSBLQL == '1'
	lRet := .F.
Else
	NUR->( dbSetOrder( 1 ) ) //NUR_FILIAL+NUR_CPART
	If !NUR->( dbSeek( xFilial('NUR')+RD0->RD0_CODIGO ) )
		lRet := .F.
	Else
		If NUR->NUR_REVFAT <> '1' .AND. NUR->NUR_SOCIO <> '1'
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea) 

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096ValRev∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  19/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Valida se o revisor informado pode ser utilizado            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096ValRev(cCodRev)
Local lRet := .T.
Local aArea		:= GetArea()

If IsInCallStack("JURA056")
	DEFAULT cCodRev := M->NW2_CPART
Else
	DEFAULT cCodRev := M->NT0_CPART1
EndIF

RD0->( dbSetOrder( 1 ) ) //RD0_FILIAL+RD0_CODIGO
If RD0->( dbSeek( xFilial('RD0') + cCodRev ) )
	lRet := J096FilRev()
EndIf

RestArea(aArea) 

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VTpHon∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  20/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Funcao para validar os tipos de honorarios ja informados e ∫±±
±±∫          ≥apagar as informacoes geradas pelo usuario caso ele mude o  ∫±±
±±∫          ≥tipo de honorario                                           ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096VTpHon()
Local lRet		    := .T.
Local nA			:= 0
Local oModel  	:= FwModelActive()
Local oView		:= FWViewActive()
Local oModelNT1  	:= oModel:GetModel('NT1DETAIL')
Local oModelNTR  	:= oModel:GetModel('NTRDETAIL')
Local cTipHon	  	:= FwFldGet('NT0_CTPHON') //JUR96TPFIX(FwFldGet('NT0_CTPHON'))
Local cCodCtr	  	:= FwFldGet('NT0_COD')    //Codigo do contrato
Local cOldTipHon	:= JURGETDADOS('NT0',1,xFilial('NT0')+cCodCtr,'NT0_CTPHON')
Local nQtdLine	:= oModelNT1:GetQtdLine()
Local nLineActive := 0
Local nSavNT1		:= 0
Local nSavNTR 	:= 0

cUser := '2'
NRA->( dbSetOrder( 1 ) ) //NRA_FILIAL+NRA_COD

If !JMdlNewLine(oModelNT1)

	J096SetNo(oModelNT1, .F.)
	nSavNT1 := oModelNT1:GetLine()
	For nA := 1 To nQtdLine
		oModelNT1:GoLine(nA)
		If !oModelNT1:IsDeleted(nA)
			nLineActive++
			If Empty(oModelNT1:GetValue("NT1_SEQUEN"))
				oModelNT1:SetValue(JurGetNum("NT1","NT1_SEQUEN"))
			EndIf
		EndIf
	Next nA

	If JUR96TPFIX(cOldTipHon) .or. JUR96TPFIX(cTipHon)
		If nLineActive > 0
			lRet := ApMsgYesNo( STR0036+CRLF+STR0037, STR0038 )  //"Esta operaÁ„o ira excluir todas as parcelas pendentes do formul·rio de parcelas,"###" confirma a exclus„o das parcelas geradas e/ou digitadas?"###"Exclus„o Autom·tica"
		EndIf
		If lRet
			For nA := 1 To nQtdLine
				oModelNT1:GoLine( nA )
				If !oModelNT1:IsDeleted( nA ) .AND. ((oModelNT1:GetValue("NT1_SITUAC") =='1') .OR. Empty(oModelNT1:GetValue("NT1_SITUAC")))
					If !oModelNT1:CanDeleteLine()
						oModelNT1:SetNoDeleteLine(.F.)
						oModelNT1:DeleteLine()
						oModelNT1:SetNoDeleteLine(.T.)
					Else
						oModelNT1:DeleteLine()
					EndIf
				EndIf
			Next nA
		Else
			JurMsgErro(STR0072)
		EndIf
	EndIf

	If J96TPHPAut(cTipHon)
		J096SetNo(oModelNT1, .T.)
	EndIf
	oModelNT1:Goline(nSavNT1)
EndIf

nLineActive := 0
nQtdLine    := oModelNTR:GetQtdLine()
nSavNTR	  := oModelNTR:GetLine()	

IF !JMdlNewLine(oModelNTR)

	For nA := 1 To nQtdLine
		If !oModelNTR:IsDeleted( nA ) .AND. !Empty( oModelNTR:GetValue("NTR_VLFIM") )
			nLineActive++
		EndIf
	Next nA

	If nLineActive > 0
		lRet := ApMsgYesNo( STR0070+CRLF+STR0071, STR0038 )  //"Esta operaÁ„o ira excluir todas as Faixas de faturamento do formul·rio de faixas,"###" confirma a exclus„o das Faixas?"###"Exclus„o Autom·tica"
	EndIf
	If lRet
		For nA := 1 To nQtdLine
			oModelNTR:GoLine( nA )
			If !oModelNTR:IsDeleted( nA )
				If JUR96FAIXA()
					oModelNTR:SetValue( 'NTR_VLINI', Int( oModelNTR:GetValue( 'NTR_VLINI' ) ) )
					oModelNTR:SetValue( 'NTR_VLFIM', Int( oModelNTR:GetValue( 'NTR_VLFIM' ) ) )
				EndIf
				oModelNTR:DeleteLine()
			EndIf
		Next nA
	Else
		JurMsgErro(STR0073)
	EndIf
	
	oModelNTR:Goline(nSavNTR)
EndIf

cuser := '1'

If lRet
	If JUR96TPHAT(oModel)
		JUR096CPO()
	Else
		lRet := .F.
	EndIf
EndIf 

If oView <> NIL
	oView:Refresh()
EndIf

Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096CtCaso∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  25/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Funcao para calcular o numero de CASOS disponÌvel para cada∫±±
±±∫          ≥Contrato                                                    ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096CtCaso(cCodCtr)
Local aArea   := GetArea()
Local cQuery  := ''
Local nQtdCtr := ''
Local cQryRes := GetNextAlias()

DEFAULT cCodCtr 	:= Space(TamSx3('NT0_COD')[1])

cQuery := " SELECT COUNT( NUT_CCASO ) QTDCASOS "
cQuery += " 	FROM "+RetSqlName('NT0')+" NT0 INNER JOIN "+RetSqlName('NUT')+" NUT ON NUT.D_E_L_E_T_ = ' ' "
cQuery += " 								AND NUT.NUT_FILIAL = NT0.NT0_FILIAL "
cQuery += " 								AND NUT.NUT_CCONTR = NT0.NT0_COD "
cQuery += " 	WHERE NT0.D_E_L_E_T_ = ' ' "
cQuery += " 	AND NT0.NT0_COD = '"+cCodCtr+"' "

dbUseArea(.T., 'TOPCONN', TcGenQry(,,cQuery), cQryRes, .F., .F. )

nQtdCtr:=(cQryRes)->QTDCASOS

(cQryRes)->( dbCloseArea() )

RestArea(aArea)

Return( nQtdCtr )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VldDef∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  25/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Funcao validar a situacao do contrato, se o tipo de        ∫±±
±±∫          ≥Contrato for definitivo o principal cliente do contrato     ∫±±
±±∫          ≥tambem deve ser definitivo                                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function J096VldDef(cCodCli, cLojCli, cTipSit)
Local lRet := .T.
Local aArea  := GetArea()
Local oModel  := FwModelActive()

Default cTipSit	:= FwFldGet('NT0_SIT')
Default cCodCli	:= FwFldGet('NT0_CCLIEN')
Default cLojCli	:= FwFldGet('NT0_CLOJA')

	If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR

		NUH->( dbSetOrder( 1 ) ) //NUH_FILIAL+NUH_COD+NUH_LOJA
		If NUH->( dbSeek( xFilial('NUH') + cCodCli + cLojCli, .F. ) )
			If NUH->NUH_SITCAD == '1' //PROVISORIO
				If cTipSit == '2' //DEFINITIVO
					lRet := .F.
					JurMsgErro( STR0042+STR0043 ) //'o Cliente deste contrato est· em situaÁ„o provisorio, '###'portanto a situaÁ„o do contrato deve ser definida como provisÛrio'
			   Endif
			EndIf
		Else
			lRet := .F.
			JurMsgErro( STR0044 + STR0045 ) //'SituaÁ„o cadastral do cliente n„o est· definida,'###' favor completar o cadastro do cliente'
		EndIf

	EndIF

RestArea(aArea)

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VldDes∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Valida se o tipo de despesa nao cobravel esta ativa ou nao ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function j096VldDes(cCodDesp)
Local lRet		:= .T.
Local aArea     := GetArea()

Default cCodDesp := FwFldGet('NTK_CTPDSP')

NRH->( dbSetOrder( 1 ) ) //NRH_FILIAL+NRH_COD
If NRH->( dbSeek( xFilial('NRH') + cCodDesp, .F. ) )
	If !NRH->NRH_ATIVO == '1'
		JurMsgErro( STR0046 ) //'Esta despesa n„o pode ser utilizada pois est· desabilitada'
		lRet := .F.
	EndIf
Else
	JurMsgErro( STR0047 ) //'Despesa N„o Cadastrada...'
	lRet := .F.
EndIf

RestArea(aArea)

Return( lRet )


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VldAtv∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Valida se o tipo de atividade e cobravel                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096VldAtv(cCodAtv)
Local lRet 		:= .T.
Local aArea     := GetArea()

Default cCodAtv	:= FwFldGet('NTJ_CTPATV')

NRC->( dbSetOrder( 1 ) )
If NRC->( dbSeek( xFilial('NRC')+cCodAtv, .F. ) )
	If NRC->NRC_ATIVO ==  "2"
		lRet := .F.
		JurMsgErro( STR0124 )
	EndIf
Else
	lRet := .F.
	JurMsgErro( STR0049 )
EndIf

RestArea(aArea)

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VldRel∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Validacao para impedir que seja informado um relatorio     ∫±±
±±∫          ≥ desabilitado para este usuario                             ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096VldRel(cTabela)
Local lRet 		:= .T.
Local aArea     := GetArea()
Local cCodRel	:= ""
Local cCodCli	:= ""
Local cLojCli	:= ""

	Do Case
	Case cTabela == "NXA"
		cCodRel	:= FwFldGet('NXA_TPREL')
		cCodCli	:= FwFldGet('NXA_CCLIEN')
		cLojCli	:= FwFldGet('NXA_CLOJA')
	Case cTabela == "NXG"
		cCodRel	:= FwFldGet('NXG_CRELAT')
		cCodCli	:= FwFldGet('NXG_CLIPG')
		cLojCli	:= FwFldGet('NXG_LOJAPG')
	Case cTabela == "NXP"
		cCodRel	:= FwFldGet('NXP_CRELAT')
		cCodCli	:= FwFldGet('NXP_CLIPG')
		cLojCli	:= FwFldGet('NXP_LOJAPG')
	End Case
	
	NUA->( dbSetOrder( 1 ) ) //NUA_FILIAL+NUA_CCLIEN+NUA_CLOJA+NUA_CTPREL
	If NUA->( dbSeek( xFilial('NUA') + cCodCli + cLojCli + cCodRel ) )
		lRet := .F.
		JurMsgErro( STR0050 ) //'Este RelatÛrio est· desabilitado para este cliente, informe um relatÛrio que n„o esteja desabilitado'
	EndIf
	
	NRJ->( dbSetOrder( 1 ) ) //NRJ_FILIAL+NRJ_COD
	If NRJ->( dbSeek( xFilial('NRJ') + cCodRel ) )
		If NRJ->NRJ_ATIVO == "2"
			lRet := .F.
			JurMsgErro( STR0125 ) //"Este RelatÛrio est· inativo, informe um relatÛrio que esteja ativo!"
		EndiF
	EndIf

RestArea(aArea)

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096FilRel∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Filtro para n„o permitir exibir relatorios que estejam     ∫±±
±±∫          ≥ desabilitados para o cliente do contrato                   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096FilRel(cCodRel, cCodCli, cLojCli)
Local lRet 			:= .T.
Local aArea     := GetArea()

Default cCodRel	:= NRJ->NRJ_COD

If IsInCallStack("JURA202")
	Default cCodCli	:= FwFldGet('NXG_CLIPG')
	Default cLojCli	:= FwFldGet('NXG_LOJAPG')
Else
	Default cCodCli	:= FwFldGet('NXP_CLIPG')
	Default cLojCli	:= FwFldGet('NXP_LOJAPG')
EndIf

NUA->( dbSetOrder( 1 ) ) //NUA_FILIAL+NUA_CCLIEN+NUA_CLOJA+NUA_CTPREL
If NUA->( dbSeek( xFilial('NUA') + cCodCli + cLojCli + cCodRel ) )
	lRet := .F.
EndIf  

RestArea(aArea)  

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VldCnt∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Valida se o Contato esta ativo                             ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096VldCnt(cContato,lEncFat,cCliPg,cLojPg)
Local lRet       := .T.
Local aArea     := GetArea()

Default cContato := FwFldGet( "NVN_CCONT"  )
Default lEncFat  := .F.

If !Empty(cContato)
	If IsInCallStack("JURA033") .Or. IsInCallStack("JURA202") 
		cCliPg   := FwFldGet( "NXG_CLIPG"  )
		cLojPg   := FwFldGet( "NXG_LOJAPG" )
	Else
		Default cCliPg   := FwFldGet( "NXP_CLIPG"  )
		Default cLojPg   := FwFldGet( "NXP_LOJAPG" )
	EndIf
	
	SU5->( dbSetOrder( 1 ) ) //U5_FILIAL+U5_CODCONT
	If SU5->( dbSeek( xFilial('SU5') + cContato, .F. ) )
		If SU5->U5_ATIVO == '2'
			lRet := .F.
			JurMsgErro( STR0051 ) //'O Contato informado n„o pode ser utilizado porque est· inativo...'
		EndIf
	Else
		lRet := .F.
		JurMsgErro( STR0052 ) //'O Contato informado n„o est· cadastrado...'
	EndIf
	
	If lRet .And. lEncFat
		lRet := JurContOK('SA1',cContato,xFilial("SA1")+cCliPg+cLojPg,"SU5->U5_ATIVO=='1'")
	EndIf
EndIf

RestArea(aArea)

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥j096WhenCs∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Permite a digitacao ou nao do campo de caso de acordo com  ∫±±
±±∫          ≥o paramatro MV_JCASO1                                       ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096WhenCs(cCodCli, cLojCli, cCodCaso)
Local lRet		 := .T.
Local cMvJCaso := GetMv('MV_JCASO1',.F.,'1') //Determina se o caso È por cliente (1) ou independente de cliente (2)

If 'JURA096' $ Upper( FunName() )
	
	Default cCodCli	 := FwFldGet('NUT_CCLIEN')
	Default cLojCli	 := FwFldGet('NUT_CLOJA')
	Default cCodCaso := FwFldGet('NUT_CCASO')
	
	If cMvJCaso	== '1' .and. ( Empty(cCodCli) .Or. Empty(cLojCli) )
		lRet := .F.
	EndIf
	
EndIf

Return( lRet )


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VldCas∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥-Valida o Caso amarrado ao contrato                         ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096VldCas(cCodCaso, cCodCli, cLojCli, cLitis)
Local lRet		 := .T.
Local aArea     := GetArea()
Local cMvJCaso := GetMv('MV_JCASO1',.F.,'1') //determina se o caso È por cliente (1) ou independente de cliente (2)
Local cChave	:= ""
Local cContr	:= ""
Local cTpHon 	:= ""
Local cAtivo 	:= ""

Default cCodCli	 := FwFldGet('NUT_CCLIEN')
Default cLojCli	 := FwFldGet('NUT_CLOJA ')
Default cCodCaso := FwFldGet('NUT_CCASO ')

If cMvJCaso	== '1'
	NVE->( dbSetOrder( 1 ) ) //NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
	cChave := cCodCli+cLojcli+cCodCaso
Else
	NVE->( dbSetOrder( 3 ) ) //NVE_FILIAL+NVE_NUMCAS+NVE_SITUAC
	cChave := cCodCaso+"1"
EndIf
If NVE->( MsSeek( xFilial('NVE')+cChave ) )
	
	//Verificar tipo se tipo de honorario È por hora e se esta vinculado a outro contrato.
	If lRet
		cContr := FwFldget("NT0_COD")
		cTpHon := FwFldget("NT0_CTPHON")
		cAtivo := FwFldget("NT0_ATIVO")
		lRet := J096VlTpHo(cCodCaso, cContr, cCodCli, cLojCli, cTpHon, cAtivo)
	EndIf
Else
	lRet := .F.
	JurMsgErro(STR0055) //'Caso n„o cadastrado., Informe um cÛdigo de Caso j· cadastrado!'
EndIf

RestArea(aArea)

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VlLits∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  26/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫          ≥VALIDACAO DO CAMPO NT0_LITIS                                ∫±±
±±∫Desc.     ≥-Valida se o tipo de caso informado e LitisconÁırcio        ∫±±
±±∫          ≥para um contrato do tipo litisconsÛrcio n„o pode ser gravado∫±±
±±∫          ≥casos que n„o sejam litisconsorcio.                         ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096VlLits()
Local aArea     := GetArea()
Local oModel  	:= FwModelActive()
Local oModelNUT := oModel:GetModel('NUTDETAIL')
Local nQtdLine	:= oModelNUT:GetQtdLine()
Local cMvJCaso	:= GetMv('MV_JCASO1',.F.,'1') //determina se o caso È por cliente (1) ou independente de cliente (2)
Local lRet 		  := .T.
Local nI			  := 0
Local cChave	  := ''
Local cMsg		  := ''
Local cFiltro, bFiltro

If !JMdlNewLine(oModelNUT) 

	cFiltro := NVE->( dbFilter() )
	bFiltro := IIf(!Empty(cFiltro), &('{|| '+AllTrim(cFiltro)+'}'), '')
	NVE->( dbClearFilter() )
	If cMvJCaso == '1'
		NVE->( dbSetOrder( 1 ) ) //NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
	Else
		NVE->( dbSetOrder( 3 ) ) //NVE_FILIAL+NVE_NUMCAS
	EndIf

	For nI := 1 To nQtdLine
		If !oModelNUT:IsDeleted(nI)
			If !Empty(oModelNUT:GetValue('NUT_CCASO',nI))
				If cMvJCaso=='1'
					cChave := oModelNUT:GetValue('NUT_CCLIEN',nI)+oModelNUT:GetValue('NUT_CLOJA',nI)+oModelNUT:GetValue('NUT_CCASO',nI)
				Else
					cChave := oModelNUT:GetValue('NUT_CCASO',nI)+"1"
				EndIf
				If NVE->( MsSeek( xFilial('NVE')+cChave ) )
		/*			If NVE->NVE_LITIS <> '1' //Litisconsorcio  // descontinuado - chamado 4215
						lRet := .F.
						cMsg := STR0056+STR0057 //'Existem casos que nao sao LitisconsÛrcio amarrados a este contrato, exclua todos os casos que n„o s„o LitisconsÛrcio para continuar!'
						Exit
					EndIf    */  
				Else
					lRet := .F.
					cMsg := STR0058+oModelNUT:GetValue('NUT_CCASO', nI)+STR0059 //'CÛdigo de CASO inv·lido: '###', este caso n„o est· cadastrado!'
					Exit
				EndIf 
			EndIf	
		EndIf
	Next nI

EndIf

If !lRet
	JurMsgErro( cMsg )
EndIf

If !Empty(cFiltro)
	NVE->(dbSetFilter(bFiltro, cFiltro))
EndIF

RestArea(aArea)

Return( lRet )

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096VlTpHo∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  30/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫          ≥VALIDACAO DE CASO X TIPO DE HONORARIO                       ∫±±
±±∫Desc.     ≥-Impede que seja informado casos amarrados a contratos por  ∫±±
±±∫          ≥cobranca por hora em outro contrato com cobranca por hora   ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function J096VlTpHo(cCodCaso, cContr, cCodCli, cLojCli, cTipHon, cAtivo)
Local aArea		 := GetArea()
Local cAlias	 := GetNextAlias()
Local lRet 		 := .T.
Local cQuery	 := ''
Local cMsgErr	 := ''
Local cVirgula   := ", "

Default cTipHon := FwFldGet('NT0_CTPHON')
Default cAtivo  := FwFldGet('NT0_ATIVO')

If cAtivo == "1"
	NRA->( dbSetOrder( 1 ) ) //NRA_FILIAL+NRA_COD
	If NRA->( dbSeek( xFilial('NRA') + cTipHon ) ) .and. NRA->NRA_COBRAH == '1'
		cQuery := " SELECT NT0.NT0_COD "
		cQuery += " FROM "+RetSqlName('NUT')+" NUT "
		cQuery += " INNER JOIN "+RetSqlName('NT0')+" NT0 "
		cQuery +=   " ON NT0.D_E_L_E_T_ = ' ' "
		cQuery +=   " AND NT0.NT0_FILIAL = '"+XFILIAL('NT0')+"' "
		cQuery +=   " AND NT0.NT0_COD = NUT.NUT_CCONTR "
		cQuery +=   " AND NT0.NT0_COD <> '"+cContr+"' "
		cQuery +=   " AND NT0.NT0_ATIVO = '1' "
		cQuery += " INNER JOIN "+RetSqlName('NRA')+" NRA "
		cQuery +=   " ON NRA.D_E_L_E_T_ = ' ' "
		cQuery +=   " AND NRA.NRA_FILIAL = '"+XFILIAL('NRA')+"' "
		cQuery +=   " AND NRA.NRA_COD    = NT0_CTPHON "
		cQuery +=   " AND NRA.NRA_COBRAH = '1' "
		cQuery += " WHERE NUT.D_E_L_E_T_ = ' ' "
		cQuery +=   " AND NUT.NUT_FILIAL = '"+XFILIAL('NUT')+"' "
		cQuery +=   " AND NUT.NUT_CCLIEN = '"+cCodCli+"' "
		cQuery +=   " AND NUT.NUT_CLOJA  = '"+cLojCli+"' "
		cQuery +=   " AND NUT.NUT_CCASO  = '"+cCodCaso+"' "
		
		dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQuery), cAlias, .T., .T. )
		While !(cAlias)->( Eof() )
			lRet := .F.
			cMsgErr += (cAlias)->NT0_COD + cVirgula
			(cAlias)->( dbSkip() )
		EndDo
		(cAlias)->( dbCloseArea() )
		
		cMsgErr := Substr(cMsgErr,1,Len(cMsgErr)-Len(cVirgula))+'.'
		
		If !lRet
			JurMsgErro( STR0060+AllTrim(cCodCaso)+STR0061+AllTrim(cContr)+STR0062+CRLF+STR0063+cMsgErr ) //'O caso '###' n„o pode ser vinculado ao contrato '###' porque j· faz parte de outros(s) contrato(s) com faturamento por Hora! '###'Contrato(s) Vinculado(s) ao caso: '
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VDespTab
FunÁ„o utilizada para validar se o caso j· esta associado a algum outro contrato q cobre Despesa ou Tabelado

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Felipe Bonvicini Conti
@since 01/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096VDespTab(cCliente, cLoja, cCaso)
Local aArea		  := GetArea()
Local cAlias	  := ""
Local lRet 		  := .T.
Local cQuery	  := ""
Local cMsgErrTB	  := ""
Local cMsgErrDP	  := ""
Local cMsgErr	  := ""
Local cContrato := FwFldGet('NT0_COD')
Local cCobTab     := FWFldGet("NT0_SERTAB")
Local cCobDes     := FWFldGet("NT0_DESPES")
Local cAtivo      := FWFldGet("NT0_ATIVO")
Local cVirgula    := ", "

If cAtivo == '1' .and. (cCobTab == '1' .or. cCobDes == '1')
	cQuery := "SELECT NT0.NT0_COD, NT0.NT0_DESPES, NT0.NT0_SERTAB "
	cQuery += " FROM "+RetSqlName('NUT')+" NUT "
	cQuery += " INNER JOIN "+RetSqlName('NT0')+" NT0 "
	cQuery +=    " ON NT0.NT0_FILIAL = '"+xFilial('NT0')+"' "
	cQuery +=    " AND NT0.D_E_L_E_T_ = ' ' "
	cQuery +=    " AND NT0.NT0_COD = NUT.NUT_CCONTR "
	cQuery +=    " AND NT0.NT0_COD <> '"+cContrato+"' "
	cQuery +=    " AND NT0.NT0_ATIVO = '1' "
	If cCobTab == '1' .and. cCobDes == '1'
		cQuery += " AND (NT0.NT0_SERTAB = '1' OR NT0.NT0_DESPES = '1') "
	ElseIf cCobTab == '1' .and. cCobDes == '2'
		cQuery += " AND NT0.NT0_SERTAB = '1' "
	ElseIf cCobTab == '2' .and. cCobDes == '1'
		cQuery += " AND NT0.NT0_DESPES = '1' "
	EndIf
	cQuery += " WHERE NUT.NUT_FILIAL = '"+xFilial('NUT')+"' "
	cQuery +=    " AND NUT.D_E_L_E_T_ = ' ' "
	cQuery +=    " AND NUT.NUT_CCLIEN = '"+cCliente+"' "
	cQuery +=    " AND NUT.NUT_CLOJA  = '"+cLoja+"' "
	cQuery +=    " AND NUT.NUT_CCASO  = '"+cCaso+"' "
	
	cAlias	  := GetNextAlias()
	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQuery), cAlias, .T., .T. )
	While !(cAlias)->( Eof() )
		
		If (cAlias)->NT0_SERTAB == "1" .and. cCobTab == "1"
			cMsgErrTB += (cAlias)->NT0_COD + cVirgula
		EndIf
		
		If (cAlias)->NT0_DESPES == "1" .and. cCobDes == "1"
			cMsgErrDP += (cAlias)->NT0_COD + cVirgula
		EndIf
		
		(cAlias)->( dbSkip() )
		lRet := .F.
	EndDo
	(cAlias)->( dbCloseArea() )
	
	If !lRet
		If !Empty(cMsgErrTB)
			cMsgErr += STR0060+AllTrim(cCaso)+STR0061+AllTrim(cContrato)+STR0076+CRLF+STR0063+cMsgErrTB //'O caso '###' n„o pode ser vinculado ao contrato '###' porque j· faz parte de outros(s) contrato(s) quem cobrem despesa! '###'Contrato(s) Vinculado(s) ao caso: '
			cMsgErr := substr(cMsgErr,1,Len(cMsgErr)-Len(cVirgula))+'.'+CRLF
		EndIf
		
		If !Empty(cMsgErrDP)
			cMsgErr += Iif(!Empty(cMsgErrTB),CRLF,"")+ STR0060+AllTrim(cCaso)+STR0061+AllTrim(cContrato)+STR0075+CRLF+STR0063+cMsgErrDP //'O caso '###' n„o pode ser vinculado ao contrato '###' porque j· faz parte de outros(s) contrato(s) quem cobrem tabelado! '###'Contrato(s) Vinculado(s) ao caso: '
			cMsgErr := substr(cMsgErr,1,Len(cMsgErr)-Len(cVirgula))+'.'
		EndIf
		If !Empty(cMsgErr)
			JurMsgErro(cMsgErr)
		EndIf
	EndIf
	
EndIf
RestArea( aArea )

Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥J096FilCtr∫Autor  ≥Evaldo V. Batista   ∫ Data ≥  30/11/2009 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫          ≥VALIDACAO DE CASO X TIPO DE HONORARIO                       ∫±±
±±∫Desc.     ≥ Efetua Filtro de Contrados conforme a condicao do contrato ∫±±
±±∫          ≥-se nao for litisconsorcio, exibir somente contratos do     ∫±±
±±∫          ≥grupo de clientes do contrato atual                         ∫±±
±±∫          ≥                                                            ∫±±
±±∫          ≥- se for litisconsorcio, pode vincular qualquer contrato do ∫±±
±±∫          ≥tipo litisconsorcio                                         ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                         ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function J096FilCtr(cTipCtr) //Tipo do contrato atual
Local cRet		:= "@#@#"
Local cGrpCli	:= FwFldGet('NT0_CGRPCL')
Local cCodCli	:= FwFldGet('NT0_CCLIEN')
Local cLojCli	:= FwFldGet('NT0_CLOJA ')

cRet := "@#((NT0->NT0_CCLIEN == '"+cCodCli+"' .AND. NT0->NT0_CLOJA == '"+cLojCli+"') .OR. NT0->NT0_CGRPCL == '"+cGrpCli+"')@#"

Return( cRet )



Function J096CHAV()
Local lRet := .F.
Local cCampo := AllTrim(ReadVar())
Local aArea		:= GetArea()

If IsInCallStack('JURA096')
	Do case
	Case 'NT1_CCONTR' $ cCampo
		lRet := ExistChav('NT1',FWFLDGET("NT0_COD")+FWFLDGET("NT1_CCONTR"),2)
	Case 'NT1_PARC' $ cCampo
		lRet := ExistChav('NT1',FWFLDGET("NT0_COD")+FWFLDGET("NT1_PARC"),2)
	OtherWise
		lRet := .F.
	End Case
EndIf

RestArea( aArea )

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J096WhenTP
FunÁ„o utilizada para verificar validar o When do campo de tipo de Faturamento

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Felipe Bonvicini Conti
@since 02/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096WhenTP()
Local lRet      := .T.
Local aArea		:= GetArea()
Local oModel    := FwModelActive()
Local oModelNUT := oModel:GetModel('NUTDETAIL')
Local nQtdLine	:= 0
Local nDeleteds := 0
Local nI

IF ALTERA .And. !JMdlNewLine(oModelNUT)
	
	nQtdLine := oModelNUT:GetQtdLine()
	
	For nI := 1 To nQtdLine
		If oModelNUT:IsDeleted(nI)
			nDeleteds++
		EndIf
	Next
	
	If !nDeleteds == nQtdLine //.And. NT0->NT0_TPFAT == '1' .And. J096VlLits() // JAX: Comentado devido a inutilizaÁ„o do campo NT0_TPFAT
		lRet := .F.
	EndIf
	
EndIF

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96TPHPAut
FunÁ„o utilizada para verificar se o tipo de honor·rios gera parcelas autom·ticas

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Felipe Bonvicini Conti
@since 19/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96TPHPAut(cTpHonor)
Local lRet	:= .F.
Local aArea	:= GetArea()

Default cTpHonor := FwFldGet('NT0_CTPHON')

lRet := JURGETDADOS('NRA',1, xFilial('NRA')+cTpHonor,'NRA_PARCAT') == "1"

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96CalcCDF
FunÁ„o utilizada para calcular o valor base da parcela fixa quando o 
tipo de faixa de faturamento for Quantidade de Casos (Partido, OcorrÍncia e
PrÈ-definido).
Usada tambÈm na JURA203C para rec·lculo do valor base no momento da inserÁ„o
da parcela fixa na fila de emiss„o. 

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Felipe Bonvicini Conti
@since 19/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96CalcCDF(oModel)
Local oModelNUT  := oModel:GetModel('NUTDETAIL') // Relacionamento Caso x Contrato
Local oModelNT1  := oModel:GetModel('NT1DETAIL') // Vencimentos
Local oModelNTR  := oModel:GetModel('NTRDETAIL') // Faixa de valores
Local nQtdNTR    := oModelNTR:GetQtdLine()
Local nQtdNUT    := oModelNUT:GetQtdLine()
Local nLnOldNUT  := oModelNUT:nLine
Local nLnOldNTR  := oModelNTR:nLine
Local oStructNT1 := oModelNT1:GetStruct()
Local nValor     := 0
Local nDif       := 0
Local nI
Local aValores   := {}

If JUR96FAIXA() .And. !JMdlNewLine(oModelNUT) .And. !JMdlNewLine(oModelNT1) .And. FwFldGet("NT1_SITUAC") == "1"
	
	For nI:=1 To oModelNUT:GetQtdLine()
		oModelNUT:GoLine(nI)
		If oModelNUT:IsDeleted() .Or. ;
				!J96ConsCaso(FwFldGet("NUT_CCLIEN"),FwFldGet("NUT_CLOJA"),FwFldGet("NUT_CCASO"))
			nQtdNUT--
		EndIf
	Next
	
	If nQtdNUT > 0 //.And. !oModelNT1:IsDeleted()
		
		Do Case
		Case FwFldGet("NT0_TPFX") == "1" // Est·tica
			aValores := JFindMdlM(oModelNTR, ;
				"FwFldGet('NTR_VLINI') <= "+AllTrim(STR(nQtdNUT))+" .And. FwFldGet('NTR_VLFIM') >= "+AllTrim(STR(nQtdNUT)), ;
				{"NTR_VALOR","NTR_TPVL"})
			If !Empty(aValores)
				nValor := aValores[1]
				If aValores[2] == "2"
					nValor := nValor * nQtdNUT
				EndIf
			EndIf
			
		Case FwFldGet("NT0_TPFX") == "2" // Progressiva
			For nI := 1 To nQtdNTR
				
				Iif(nI > 1, nDif := 1, nDif := 0)
				oModelNTR:GoLine(nI)
				If !oModelNTR:IsDeleted()
					If FwFldGet('NTR_VLINI') <= FwFldGet('NTR_VLFIM') .And. FwFldGet('NTR_VLINI') <= nQtdNUT
						
						If FwFldGet("NTR_TPVL") == "2" //Valor Unit·rio
							If nQtdNUT <= FwFldGet('NTR_VLFIM')
								nValor += ((nQtdNUT - (FwFldGet('NTR_VLINI') - nDif)) * FwFldGet("NTR_VALOR"))
							Else
								nValor += ((FwFldGet('NTR_VLFIM') - (FwFldGet('NTR_VLINI') - nDif)) * FwFldGet("NTR_VALOR"))
							EndIf
						Else
							nValor += FwFldGet("NTR_VALOR") //Valor Fixo
						EndIf
						
					EndIf
				EndIf
				
			Next
			
		End Case
		
		If !Empty(nValor)
			J096SetNo(oModelNT1, .F.)
			oStructNT1:setProperty("NT1_VALORB", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
			oStructNT1:setProperty("NT1_VALORA", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
			oModelNT1:SetValue("NT1_VALORB", nValor)
			J096EdtNT1()
		Else
			Alert(STR0170) //"N„o foi possÌvel calcular o valor da parcela. Verifique se h· faixas cadastradas e/ou casos para o perÌodo da parcela."
		EndIf
		
	Else
		J096SetNo(oModelNT1, .F.)
		oStructNT1:setProperty("NT1_VALORB", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
		oStructNT1:setProperty("NT1_VALORA", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
		oModelNT1:SetValue("NT1_VALORB", 0)
		J096EdtNT1()
	EndIf
	
Else
	Alert(STR0084) //"SÛ È possivel calcular parcelas pendentes!"
EndIf

oModelNUT:GoLine(nLnOldNUT)
oModelNTR:GoLine(nLnOldNTR)

Return Nil


Static Function J96ConsCaso(cCliente,cLoja,cCaso)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNVE := NVE->(GetArea())
Local lFxAber  := FwFldGet("NT0_FXABM")  == '1' //Considera casos abertos no mÍs de referÍncia
Local lFxEnce  := FwFldGet("NT0_FXENCM") == '1' //Considera casos encerrados no mÍs de referÍncia
Local dDTRefIni, dDTRefFim

dDTRefIni := FwFldGet("NT1_DATAIN")
dDTRefFim := FwFldGet("NT1_DATAFI")

If Empty(dDTRefIni) .Or. Empty(dDTRefFim)
	lRet := .F.
EndIf

If lRet
	
	NVE->(dbSetOrder(1))
	If NVE->(dbSeek(xFilial('NVE')+cCliente+cLoja+cCaso))
		
		If NVE->NVE_SITUAC == "1" // Andamento
			If lFxAber
				lRet := NVE->NVE_DTENTR < dDTRefFim+1
			Else
				lRet := NVE->NVE_DTENTR < dDTRefIni
			EndIf
		Else // Encerrado
			If lFxAber
				If lFxEnce
					lRet := NVE->NVE_DTENTR < dDTRefFim+1 .AND. NVE->NVE_DTENCE > dDTRefIni-1
				Else
					lRet := NVE->NVE_DTENTR < dDTRefFim+1 .AND. NVE->NVE_DTENCE > dDTRefFim
				EndIf
			Else
				If lFxEnce
					lRet := NVE->NVE_DTENTR < dDTRefIni .AND. NVE->NVE_DTENCE > dDTRefIni-1
				Else
					lRet := NVE->NVE_DTENTR < dDTRefIni .AND. NVE->NVE_DTENCE > dDTRefFim
				EndIf
			EndIf
		EndIf
	Else
		lRet := .F.
	EndIf
	
EndIf

NVE->(RestArea(aAreaNVE))
RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA096VERPRE
Rotina para validar se exite prÈ-fatura para o Contrato

@author Jacques Alves Xavier
@since 24/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096VERPRE(oModel)
Local	lRet      := .T.
Local cQuery    := ''
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()

cQuery := "SELECT DISTINCT NX0.NX0_COD, NX0.NX0_SITUAC, NX0.NX0_TS, NX0.NX0_DESP, NX0.NX0_LANTAB, NX0.NX0_FIXO "
cQuery += "  FROM " + RetSqlName("NX0") + " NX0 "
cQuery += " INNER JOIN " + RetSqlName("NX8") + " NX8 "
cQuery += "    ON NX0.NX0_FILIAL = NX8.NX8_FILIAL "
cQuery += "   AND NX0.NX0_COD = NX8.NX8_CPREFT "
cQuery += " WHERE NX0.D_E_L_E_T_ = ' ' "
cQuery += "   AND NX8.D_E_L_E_T_ = ' ' "
cQuery += "   AND NX0.NX0_FILIAL = '" + xFilial( "NT0" ) +"' "
cQuery += "   AND NX0.NX0_SITUAC IN ('2','4','5','6') "
cQuery += "   AND NX8.NX8_CCONTR = '"  + M->NT0_COD + "'"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

If !Empty((cResQRY)->NX0_COD)
	If ApMsgYesNo(STR0085) // Existe prÈ-fatura para este Contrato. Deseja apagar a prÈ-fatura para efetuar a alteraÁ„o?.
		If JA202CANPF((cResQRY)->NX0_COD)
			J202HIST('5', (cResQRY)->NX0_COD, JurUsuario(__CUSERID))	//Insere o HistÛrico na prÈ-fatura
		EndIf
	Else
		lRet := .F.
		if !lRet
			JurMsgErro(STR0086) // N„o foi possÌvel realizar as alteraÁıes!
		endif
	EndIf
EndIf

(cResQRY)->(dbCloseArea())

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096TemCpo
FunÁ„o utilizada para validar se o contrato ter· faixa de faturamento

@Param  nBotao    Bot„o a ser validado como base para a validaÁ„o (Faixa de Valores ou CondiÁıes de Faturamento)
@Param  lShowMsg  Exibe ou n„o mensagem quanto ao tipo de honor·rio

@Return nAt	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Felipe Bonvicini Conti
@since 25/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096TemCpo(nBotao, lShowMsg)
Local lTemCpo := .F.
Local nAt := 0
Local nI  := 0

Default lShowMsg := .T.

If ( nAt := aScan( aCpoBotoes, { |x| x[CTPHON] == FwFldGet('NT0_CTPHON') .AND. X[BOTAO] == nBotao } ) ) == 0
	ApMsgStop( STR0017 + FwFldGet('NT0_CTPHON') + STR0018 ) //### //"N„o existe configuraÁ„o de relacionamento de campos para o tipo de contrato "###" e este bot„o ou o tipo n„o foi informado."
	Return 0
EndIf

For nI := 1 To Len( aCpoBotoes[nAt][CONFIG] )
	If ( lTemCpo := Iif( aCpoBotoes[nAt][CONFIG][nI][VISIV], .T.,  lTemCpo ) )
		Exit
	EndIf
Next

If !lTemCpo
	Iif(lShowMsg, ApMsgStop( STR0027 ), ) //"N„o h· campos a serem utilizados para este tipo de honor·rios"
	Return 0
EndIf

Return nAt


//-------------------------------------------------------------------
/*/ { Protheus.doc } J70ATUNT5
Rotina para Atualizar o valor do campo revisado da tabela NT5

@author Felipe Bonvicini Conti
@since 02/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96ATUNT5(oModelNT5)
Local nQtd     := oModelNT5:GetQtdLine()
Local nLineOld := oModelNT5:nLine
Local nI

	For nI:=1 to nQtd
	  oModelNT5:GoLine(nI)
	  If !oModelNT5:IsDeleted()
	  	oModelNT5:SetValue("NT5_REV", "2")
	  EndIF
	Next

	oModelNT5:GoLine(nLineOld)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144REVAL
Revaloriza os Time-Sheets dos casos do contrato

@Param cCodCont			CÛdigo do Contrato

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096REVAL(cCodCont)
Local lRet := .F.
	MsgRun("Revalorizando TS", ,{|| lRet := JA096REVTS(cCodCont) } )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096REVTS
Revaloriza os Time-Sheets dos casos do contrato

@Param cCodCont			CÛdigo do Contrato

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096REVTS(cCodCont)
Local aArea     := GetArea()
Local aAreaNUE  := NUE->(GetArea())
Local cQuery    := ""
Local cQueryRes := ""
Local oModel    := FwModelActive(,.T.)
Local lOk       := .T.
Local lRet      := .T.
Local lLock     := .F.
Local cMsg      := ""
Local aResult   := {}

If ApMsgYesNo(STR0089) //"Deseja revalorizar os Time-Sheets dos casos do contrato selecionado?"
	
	cQuery    := " SELECT DISTINCT NUE_CPREFT, NUE.R_E_C_N_O_  NUERECNO  "
	cQuery    += "   FROM " + RetSqlName("NUE") + " NUE               "
	cQuery    += "   WHERE NUE.D_E_L_E_T_ = ' '                        "
	cQuery    += "     AND NUE.NUE_FILIAL = '" + xFilial( "NT0" ) +"' "
	cQuery    += "     AND NUE.NUE_SITUAC = '1'                       "
	cQuery    += "     AND EXISTS ( SELECT NUT.NUT_CCONTR, NUT.NUT_CCLIEN, NUT.NUT_CLOJA, NUT.NUT_CCASO "
	cQuery    += "                    FROM " + RetSqlName("NUT") + " NUT               "
	cQuery    += "                   WHERE NUT.D_E_L_E_T_ = ' '                         "
	cQuery    += "                     AND NUT.NUT_FILIAL = '" + xFilial( "NT0" ) +"'  "
	cQuery    += "                     AND NUT.NUT_CCONTR = '" + cCodCont + "'         "
	cQuery    += "                     AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN             "
	cQuery    += "                     AND NUT.NUT_CLOJA  = NUE.NUE_CLOJA              "
	cQuery    += "                     AND NUT.NUT_CCASO  = NUE.NUE_CCASO )            "
	
	cQuery := ChangeQuery(cQuery)
	cQueryRes := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)
	
	lLock := LockByName("SIGAPFS_CONTR_"+cCodCont+"_TIMESHEET", .T., .T., /*lMayIUseDisk*/)
	
	IF lLock .AND. !Empty( (cQueryRes)->NUE_CPREFT )
		
		If ApMsgYesNo(STR0085) // "Existe prÈ-fatura para este Contrato. Deseja apagar a prÈ-fatura para efetuar a alteraÁ„o?."
			While !(cQueryRes)->(EOF())
				If JA202CANPF((cQueryRes)->NUE_CPREFT)
					J202HIST('5', (cQueryRes)->NUE_CPREFT, JurUsuario(__CUSERID))	//Insere o HistÛrico na prÈ-fatura
					NUE->(DBGoTo((cQueryRes)->NUERECNO))
					RecLock( 'NUE', .F. )
					NUE->NUE_CPREFT:=''
					lOk := .T.
					NUE->(MsUnlock())
					//Grava na fila de sincronizaÁ„o a alteraÁ„o
					If lJ170GRAVA
						J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
					EndIf
				EndIf
				
				(cQueryRes)->( dbSkip() )
			End
			lOk := .T.
		Else
			lOk := .F.
		EndIf
	Else
		cMsg	:= STR0154 + CRLF + STR0155 //"O contrato est· sendo processado por outra rotina." / "Tente novamente em alguns instantes."
	EndIf
	(cQueryRes)->(dbCloseArea())
	If lOk .AND. lLock
		
		cQuery    := " SELECT NUE_COD, NUE_CPART2, NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, NUE_ANOMES "
		cQuery    += "   FROM " + RetSqlName("NUE") + " NUE               "
		cQuery    += "   WHERE NUE.D_E_L_E_T_ = ' '                        "
		cQuery    += "     AND NUE.NUE_FILIAL = '" + xFilial( "NT0" ) +"' "
		cQuery    += "     AND NUE.NUE_SITUAC = '1'                       "
		cQuery    += "     AND EXISTS ( SELECT NUT.NUT_CCONTR, NUT.NUT_CCLIEN, NUT.NUT_CLOJA, NUT.NUT_CCASO "
		cQuery    += "                    FROM " + RetSqlName("NUT") + " NUT               "
		cQuery    += "                   WHERE NUT.D_E_L_E_T_ = ' '                         "
		cQuery    += "                     AND NUT.NUT_FILIAL = '" + xFilial( "NT0" ) +"'  "
		cQuery    += "                     AND NUT.NUT_CCONTR = '" + cCodCont + "'         "
		cQuery    += "                     AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN             "
		cQuery    += "                     AND NUT.NUT_CLOJA  = NUE.NUE_CLOJA              "
		cQuery    += "                     AND NUT.NUT_CCASO  = NUE.NUE_CCASO ) 	         "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)
		
		While !(cQueryRes)->(EOF())
			dbSelectarea('NUE')
			If NUE->(dbSeek(xFilial('NUE') + (cQueryRes)->NUE_COD) ) .AND. NUE->NUE_SITUAC == '1'
				PtInternal(1, "JA096REVTS: Reval TS - "+(cQueryRes)->NUE_COD )
				// Revaloriza TS - n„o considera o par‚metro
				aResult:= JURA200((cQueryRes)->NUE_COD, (cQueryRes)->NUE_CCPART2, (cQueryRes)->NUE_CCLIEN, (cQueryRes)->NUE_CLOJA, (cQueryRes)->NUE_CCASO, (cQueryRes)->NUE_ANOMES)
				/*
				aResult:= TCSPEXEC( xProcedures( 'JUR200' ),;
					(cQueryRes)->NUE_COD  ,; // [01]
				'',;
					0) // [03]
				*/
				If Empty(aResult)
					lRet := .F.
					JurMsgErro( STR0025 ) // Erro na valorizaÁ„o do Time Sheet
				else
					If (oModel == NIL) .OR. (oModel <>NIL .AND. (oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ))
						RecLock("NUE",.F.)
						NUE->NUE_CMOEDA := aResult[1]
						NUE->NUE_VALORH := aResult[2]
						NUE->NUE_VALOR  := aResult[2]*NUE->NUE_TEMPOR
						NUE->(MsUnlock())
						//Grava na fila de sincronizaÁ„o a alteraÁ„o
						If lJ170GRAVA
							J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
						EndIf
					EndIf
					
				EndIf
			EndIf
			
			(cQueryRes)->( dbSkip() )
		EndDo
		(cQueryRes)->(dbCloseArea())
		PtInternal(1, "JA096REVTS: Reval TS - OK" )
		If lRet
			JurMsgErro(STR0117)//Msg ConfirmaÁ„o da ValorizaÁ„o
		EndIf
	EndIf
EndIf

If lLock
	lRet := UnLockByName("SIGAPFS_CONTR_"+cCodCont+"_TIMESHEET", .T., .T., /*lMayIUseDisk*/)
	
Else
	JurMsgErro(STR0156 + CRLF + cMsg )//"Os Tss n„o foram revalorizados"
EndIf

RestArea( aAreaNUE )
RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96CorrCDF
FunÁ„o utilizada para corrigir o valor.

@author Felipe Bonvicini Conti
@since 09/04/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96CorrCDF(oModel)
Local oModelNT1  := oModel:GetModel('NT1DETAIL') // Vencimentos
Local nValor     := 0
Local cTabela    := ""
Local nValorBase := 0
Local lAutomatic := J96TPHPAut()
Local nI         := 0
Local aResult    := {}

If !JMdlNewLine(oModelNT1) .And. !FwFldGet("NT0_TPCORR") == "1"
	If lAutomatic
		cTabela := "NT0"
		nValorBase := FwFldGet("NT0_VLRBAS")
	Else
		If FwFldGet("NT1_SITUAC") == "1" //Parcela Pendente
			cTabela := "NT1"
			nValorBase := oModelNT1:GetValue("NT1_VALORB")
		Else
			Alert(STR0090) //"SÛ È possivel corrigir parcelas pendentes!"
		EndIf
	EndIf
	
	If !cTabela == ""
		
		//			Do Case
		//			Case FwFldGet("NT0_TPCORR") == "2"
		//				nValor := JCorrIndic(nValorBase, 						 ;
			//													   FwFldGet("NT0_DTBASE"), ;
			//													   FwFldGet("NT1_DATAVE"), ;
			//													   FwFldGet("NT0_PERCOR"), ;
			//													   FwFldGet("NT0_CINDIC"), ;
			//													   "V")
		//			Case FwFldGet("NT0_TPCORR") == "3"
		//				nValor := JCorrMoeda(nValorBase, cDataBase, cDataVenc, cMoeda1, cMoeda2)
		//			End Case
		
		If lAutomatic
			aResult := JFindMdl(oModelNT1,"NT1_SITUAC","1",{"POSICAO"})
			IF !Empty(aResult)
				oModelNT1:goLine(aResult[1])
			Else
				JurMsgErro(STR0100) // "N„o foi possivel encontrar parcela pendente."
				Return Nil
			EndIF
			J096SetNo(oModelNT1, .F.)
		EndIf
		
		For nI := 1 To oModelNT1:GetQtdLine()
			oModelNT1:goLine(nI)
			nValor := JCorrIndic(nValorBase, 						 ;
				FwFldGet("NT0_DTBASE"), ;
				FwFldGet("NT1_DATAVE"), ;
				FwFldGet("NT0_PERCOR"), ;
				FwFldGet("NT0_CINDIC"), ;
				"V")
			
			If !Empty(nValor) .and. FwFldGet("NT1_SITUAC") == '1'
				If !oModelNT1:isDeleted()
					oModelNT1:LoadValue( "NT1_VALORA", nValor )
					oModelNT1:LoadValue( "NT1_DATAAT", Date() )
				EndIf
			EndIF
		Next
		oModelNT1:goLine(1)
		
		If lAutomatic
			J096SetNo(oModelNT1, .T.)
		EndIf
		
	EndIf
	
EndIF

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VLDCP
FunÁ„o para validar os campos do contrato pelo dicion·rio

@author David G. Fernandes
@since 05/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096VLDCP(cCampo)
Local lRet   := .T.
Local cMsg   := ""
Local oModel := FwModelActive()

Do Case
	Case cCampo == "NT0_DIAEMI"
		lRet := FwFldGet("NT0_DIAEMI") >= 0   .AND. FwFldGet("NT0_DIAEMI") <= 31
		cMsg :=	STR0091 //"O dia deve estar entre 0 e 31"
		
	Case cCampo == "NUT_CLOJA"
		If !Empty(FwFldGet('NUT_CCLIEN')) .and. !Empty(FwFldGet('NUT_CLOJA'))
			If !Empty(JURGETDADOS('NUH',1,xFilial('NUH')+FwFldGet('NUT_CCLIEN') + FwFldGet('NUT_CLOJA'),'NUH_COD'))
				If Empty(FwFldGet('NUT_CCLIEN')) .Or. !JAEXECPLAN("NUTDETAIL", "", "NUT_CCLIEN", "NUT_CLOJA", "NUT_CCASO", "NUT_CLOJA")
					lRet := .F.
					cMsg := STR0092 // "O Cliente/Loja inv·lido"
				EndIf
			Else
				lRet := .F.
				cMsg := STR0092 // "O Cliente/Loja inv·lido"			
			EndIf
		EndIf
		
	Case cCampo == "NT0_TPCEXC"
		If FwFldGet("NT0_TPCEXC") == "1"
			oModel:LoadValue("NT0MASTER", "NT0_PERCD", 0)
		Else
			oModel:LoadValue("NT0MASTER", "NT0_LIMEXH", 0)
		EndIf
	End Case
	
	If !lRet
		JurMsgErro(cMsg)
	EndIf
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldDTE
FunÁ„o utilizada para validar o intervalo de datas.

@author Felipe Bonvicini Conti
@since 13/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VldDTE(dDataIni, dDataFim)
Local lRet := dDataIni <= dDataFim

	If !lRet
		JurMsgErro(STR0095) //"A data final deve ser maior que a data inicial."
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096RELA
FunÁ„o para inicializador padr„o

@author Jacques Alves Xavier
@since 13/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096RELA(cCampo)
Local cRet := ""
Local oModel := FWModelActive()
Local aArea   := GetArea()

	If oModel:GetID() == 'JURA096'
		Do Case
			Case cCampo == "NUT_DCLIEN"
	  		cRet := JURGETDADOS("SA1",1,xFilial("SA1")+NUT->NUT_CCLIEN+NUT->NUT_CLOJA,"A1_NOME")
		End Case
	EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldDTE
FunÁ„o para inicializador padr„o

@author Jacques Alves Xavier
@since 14/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096VLENC()
Local lRet := .T.

  If FwFldGet("NT0_DTENC") < FwFldGet("NT0_DTINC")
    lRet := .F.
    JurMsgErro(STR0096) // "A data de encerramento deve ser maior ou igual a data de inclus„o."
  EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096SetNo
FunÁ„o utilizada para bloquar o grid.

@author Felipe Bonvicini Conti
@since 18/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096SetNo(oModel, lLiga)
	oModel:SetNoDeleteLine(lLiga)
	oModel:SetNoInsertLine(lLiga)
	oModel:SetNoUpdateLine(lLiga)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096NUT
Verifica os casos vinculados a serem carregados na tela, a partir da
tela de processo

@param  	oModelGrid  	Model do Grid
@param 		lLoad           Indica se ir· carregar
@return 	aRet			Array de linhas do grid

@author Juliana Iwayama Velho
@since 26/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096NUT(oModelGrid,lLoad)
Local aArea   := GetArea()
Local aRet    := {}
Local aRet2   := {}
Local oStruct := oModelGrid:GetStruct()
Local aFields := oStruct:GetFields()
Local nPos    := 0
Local nI      := 0

aRet  := FormLoadGrid(oModelGrid,lLoad)
aRet2 := aClone( aRet ) 

If IsInCallStack( 'JURA162' )

	nPos := aScan(aFields, {|aX|  aX[MODEL_FIELD_IDFIELD] == 'NUT_CCASO' } )

	If nPos > 0
		aRet2 := {}
		For nI:=1 to Len(aRet)
			If aRet[nI][2][nPos] == NSZ->NSZ_NUMCAS
				aAdd(aRet2,aClone(aRet[nI]))
			EndIf
		Next
	EndIf

EndIf

RestArea( aArea )

Return aRet2

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096VACY
Preenche o nome do grupo de clientes

@return 	cRet	Nome do grupo

@author Juliana Iwayama Velho
@since 26/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096VACY()
Local aArea   := GetArea()
Local cRet:= ''

IF IsInCallStack('JURA162') .Or. (!IsInCallStack('JURA162') .And. !INCLUI)
	cRet:= JURGETDADOS("ACY",1,XFILIAL("ACY")+FwFldGet("NT0_CGRPCL"),"ACY_DESCRI")
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096VSA1
Preenche o nome do cliente

@return 	cRet	Nome do cliente

@author Juliana Iwayama Velho
@since 26/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096VSA1()
Local aArea	:= GetArea()
Local cRet	:= ''

IF IsInCallStack('JURA162') .Or. (!IsInCallStack('JURA162') .And. !INCLUI)
	cRet := JURGETDADOS("SA1",1,XFILIAL("SA1")+FwFldGet("NT0_CCLIEN")+FwFldGet("NT0_CLOJA"),"A1_NOME")
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096SGCAS
Verifica se os campos  de casos vinculados ao contrato devem ser
preenchidos ao entrar na tela. UtilizaÁ„o
desta rotina ao invÈs de inicializador padr„o em cada campo

@param 	oModel  	Model a ser verificado

@author Juliana Iwayama Velho
@since 23/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096SGCAS(oModel)
Local aArea   := GetArea()
Local nOpc    := oModel:GetOperation()

If nOpc == 3
	If IsInCallStack('JURA162')
		oModel:SetValue("NUTDETAIL",'NUT_CCLIEN',NSZ->NSZ_CCLIEN)
		oModel:SetValue("NUTDETAIL",'NUT_CLOJA' ,NSZ->NSZ_LCLIEN)
		oModel:SetValue("NUTDETAIL",'NUT_CCASO' ,NSZ->NSZ_NUMCAS)
	ElseIf IsInCallStack('JA096REPLI')//Rotina de replicaÁ„o de contrato
		JA096SGNT0(NT0->NT0_COD,oModel)
	EndIf
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096REPLI
Bot„o para replicar as informaÁıes do contrato

@author Juliana Iwayama Velho
@since 24/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096REPLI()
Local aArea     := GetArea()

If ApMsgYesNo(STR0078)
	FWExecView(STR0003,'JURA096',3,,{||.T.})
EndIf

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096SGNT0
Rotina para sugerir as informaÁıes do contrato selecionado para a
replicaÁ„o

@param 	oModel  	Model a ser verificado
@param  cCodCont 	CÛdigo do contrato

@author Juliana Iwayama Velho
@since 24/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096SGNT0(cCodCont,oModel)
Local aArea     := GetArea()
Local aAreaNT0  := NT0->(GetArea())
Local aAreaNXP  := NXP->(GetArea())
Local aAreaNVN  := NVN->(GetArea())
Local aAreaNT5  := NT5->(GetArea())
Local aAreaNTK  := NTK->(GetArea())
Local aAreaNTJ  := NTJ->(GetArea())
Local aAreaSX3  := SX3->( GetArea() )
Local oModelNXP  := oModel:GetModel('NXPDETAIL')
Local oModelNVN  := oModel:GetModel('NVNDETAIL')
Local oModelNT5  := oModel:GetModel('NT5DETAIL')
Local oModelNTK  := oModel:GetModel('NTKDETAIL')
Local oModelNTJ  := oModel:GetModel('NTJDETAIL')
Local aNT0      := {}
Local aNXP      := {}
Local aNVN      := {}
Local aNT5      := {}
Local aNTK      := {}
Local aNTJ      := {}
Local aNVN2      := {}
Local lOk       := .T.
Local nPosNXP    := 1
Local nI     
Local nI2    
Local nI3
Local cCliNVN    := ""
Local cLojNVN    := ""   
Local cCliLojOld := ""

NT0->( dbSetOrder( 1 ) )
If NT0->( dbSeek( xFilial( 'NT0' ) + cCodCont ) )
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NT0'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NT0'
		aAdd( aNT0, {SX3->X3_CAMPO, NT0->&(SX3->X3_CAMPO), SX3->X3_CONTEXT, SX3->X3_INIBRW})
	SX3->(DbSkip())
	End
EndIf

NXP->( dbSetOrder( 2 ) )  //NXP_FILIAL+NXP_CCONTR+NXP_CLIPG+NXP_LOJAPG                                                                                                                      
If NXP->( dbSeek( xFilial( 'NXP' ) + cCodCont ) )
	While !NXP->(Eof()) .And. NXP->NXP_CCONTR == cCodCont  	
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NXP'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NXP'
		If SX3->X3_CONTEXT == 'V'
				aAdd( aNXP, {SX3->X3_CAMPO,, SX3->X3_CONTEXT})
		Else
				aAdd( aNXP, {SX3->X3_CAMPO, NXP->&(SX3->X3_CAMPO), SX3->X3_CONTEXT})
		EndIf
	SX3->(DbSkip())
	End
	NXP->(DbSkip())
	End
EndIf

NVN->( dbSetOrder( 5 ) )  //NVN_FILIAL+NVN_CCONTR+NVN_CLIPG+NVN_LOJPG                                                                                                                       
If NVN->( dbSeek( xFilial( 'NVN' ) + cCodCont ) )
	While !NVN->(Eof()) .And. NVN->NVN_CCONTR == cCodCont
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NVN'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NVN'
		If SX3->X3_CONTEXT == 'V'
				aAdd( aNVN, {SX3->X3_CAMPO,, SX3->X3_CONTEXT})
		Else
				aAdd( aNVN, {SX3->X3_CAMPO, NVN->&(SX3->X3_CAMPO), SX3->X3_CONTEXT})
		EndIf
	SX3->(DbSkip())
	End
	NVN->(DbSkip())
	End
EndIf

NT5->( dbSetOrder( 2 ) )
If NT5->( dbSeek( xFilial( 'NT5' ) + cCodCont ) )
	While !NT5->(Eof()) .And. NT5->NT5_CCONTR == cCodCont
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NT5'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NT5'
		If SX3->X3_CONTEXT == 'V'
				aAdd( aNT5, {SX3->X3_CAMPO,, SX3->X3_CONTEXT})
		Else
				aAdd( aNT5, {SX3->X3_CAMPO, NT5->&(SX3->X3_CAMPO), SX3->X3_CONTEXT})
		EndIf
	SX3->(DbSkip())
	End
	NT5->(DbSkip())
	End
EndIf

NTK->( dbSetOrder( 1 ) )
If NTK->( dbSeek( xFilial( 'NTK' ) + cCodCont ) )
	While !NTK->(Eof()) .And. NTK->NTK_CCONTR == cCodCont
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NTK'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NTK'
		If SX3->X3_CONTEXT == 'V'
				aAdd( aNTK, {SX3->X3_CAMPO,, SX3->X3_CONTEXT})
		Else
				aAdd( aNTK, {SX3->X3_CAMPO, NTK->&(SX3->X3_CAMPO), SX3->X3_CONTEXT})
		EndIf
	SX3->(DbSkip())
	End
	NTK->(DbSkip())
	End
EndIf

NTJ->( dbSetOrder( 1 ) )
If NTJ->( dbSeek( xFilial( 'NTJ' ) + cCodCont ) )
	While !NTJ->(Eof()) .And. NTJ->NTJ_CCONTR == cCodCont
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NTJ'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NTJ'
		If SX3->X3_CONTEXT == 'V'
				aAdd( aNTJ, {SX3->X3_CAMPO,, SX3->X3_CONTEXT})
		Else
				aAdd( aNTJ, {SX3->X3_CAMPO, NTJ->&(SX3->X3_CAMPO), SX3->X3_CONTEXT})
		EndIf
	SX3->(DbSkip())
	End
	NTJ->(DbSkip())
	End
EndIf

If !Empty(aNT0)
	For nI := 1 To Len( aNT0 )
		If !(AllTrim(aNT0[nI][1]) == 'NT0_COD') .And. !(AllTrim(aNT0[nI][1]) == 'NT0_FILIAL')
			If aNT0[nI][3] == 'V'
				If !Empty(aNT0[nI][4])
					oModel:LoadValue("NT0MASTER",aNT0[nI][1],AllTrim(&(aNT0[nI][4])))      
				EndIf
			Else
				If !oModel:LoadValue("NT0MASTER",aNT0[nI][1],aNT0[nI][2])
					JurMsgErro( STR0079 + aNT0[nI][1] + STR0101 + AllToChar( aNT0[nI][2] ) )
					lOk := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
	oModel:SetValue("NUTDETAIL",'NUT_CCLIEN',FwFldGet('NT0_CCLIEN'))
	oModel:SetValue("NUTDETAIL",'NUT_CLOJA' ,FwFldGet('NT0_CLOJA'))
EndIf

If !Empty(aNXP)
	nPosNXP := oModelNXP:GetLine()
	For nI := 1 To Len( aNXP )
		If (AllTrim(aNXP[nI][1]) == 'NXP_FILIAL') .And. nI > 1
			oModelNXP:AddLine()
			oModelNXP:GoLine(oModelNXP:GetQtdLine())
		EndIf
		If !(AllTrim(aNXP[nI][1]) == 'NXP_CCONTR') .And. !(AllTrim(aNXP[nI][1]) == 'NXP_FILIAL') .And. !(AllTrim(aNXP[nI][1]) == 'NXP_COD')
			If aNXP[nI][3] == 'V'
				oModel:LoadValue("NXPDETAIL",aNXP[nI][1],JA096DESC( aNXP[nI][1] ) )    
			Else
				If !oModel:LoadValue("NXPDETAIL",aNXP[nI][1],aNXP[nI][2])
					JurMsgErro( STR0079 + aNXP[nI][1] + STR0101 + AllToChar( aNXP[nI][2] ) )
					lOk := .F.
					Exit
				EndIf
			EndIf
		EndIf
	
	Next
	oModelNXP:GoLine(nPosNXP)
EndIf


If !Empty(aNVN)

	aNVN2 := aClone(aNVN)

	nPosNXP := oModelNXP:GetLine()

	For nI := 1 To Len( aNVN )

		If AllTrim(aNVN[nI][1]) == 'NVN_FILIAL' 
			cCliLojOld := AllTrim(cCliNVN+cLojNVN)
			For nI2 := nI To Len( aNVN2 )
				If AllTrim(aNVN2[nI2][1]) == 'NVN_CLIPG' 
					cCliNVN := AllTrim(aNVN2[nI2][2]) 
				ElseIf AllTrim(aNVN2[nI2][1]) == 'NVN_LOJPG' 
					cLojNVN := AllTrim(aNVN2[nI2][2]) 
					Exit
				EndIf
	    	Next

	       	If AllTrim(oModelNXP:GetValue("NXP_CLIPG")+oModelNXP:GetValue("NXP_LOJAPG")) <> AllTrim(cCliNVN+cLojNVN)
				For nI3 := 1 To oModelNXP:GetQtdLine() 
					oModelNXP:GoLine(nI3)
					If AllTrim(oModelNXP:GetValue("NXP_CLIPG")+oModelNXP:GetValue("NXP_LOJAPG")) == AllTrim(cCliNVN+cLojNVN)
		                Exit
					EndIf
				Next
			EndIf
        	
			If cCliLojOld == AllTrim(cCliNVN+cLojNVN)
				oModelNVN:AddLine()
			Else    
				// Precisa ser adicionado desta forma, pois neste momento ainda n„o temos a View para fazer o AddIncrementField, apenas o modelo.
				oModelNVN:LoadValue("NVN_COD", PADL(AllTrim(str(1)), tamSX3('NVN_COD')[1], '0'))		
			EndIf	        	

		EndIf
		
		If !(AllTrim(aNVN[nI][1]) == 'NVN_CCONTR') .And. !(AllTrim(aNVN[nI][1]) == 'NVN_FILIAL') .And. !(AllTrim(aNVN[nI][1]) == 'NVN_COD')
			If aNVN[nI][3] == 'V'
				oModel:LoadValue("NVNDETAIL",aNVN[nI][1],JA096DESC( aNVN[nI][1] ) )      
			Else
				If !oModel:LoadValue("NVNDETAIL",aNVN[nI][1],aNVN[nI][2])
					JurMsgErro( STR0079 + aNVN[nI][1] + STR0101 + AllToChar( aNVN[nI][2] ) )
					lOk := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
	oModelNXP:GoLine(nPosNXP)
	
EndIf

If !Empty(aNT5)
	For nI := 1 To Len( aNT5 )
		If (AllTrim(aNT5[nI][1]) == 'NT5_FILIAL') .And. nI > 1
			oModelNT5:AddLine()
			oModelNT5:GoLine(oModelNT5:GetQtdLine())
		EndIf
		If !(AllTrim(aNT5[nI][1]) == 'NT5_CCONTR') .And. !(AllTrim(aNT5[nI][1]) == 'NT5_FILIAL') .And. !(AllTrim(aNT5[nI][1]) == 'NT5_COD')
			If aNT5[nI][3] == 'V'
				oModel:LoadValue("NT5DETAIL",aNT5[nI][1],JA096DESC( aNT5[nI][1] ) )       
			Else
				If !oModel:LoadValue("NT5DETAIL",aNT5[nI][1],aNT5[nI][2])
					JurMsgErro( STR0079 + aNT5[nI][1] + STR0101 + AllToChar( aNT5[nI][2] ) )
					lOk := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
EndIf

If !Empty(aNTK)
	For nI := 1 To Len( aNTK )
		If (AllTrim(aNTK[nI][1]) == 'NTK_FILIAL') .And. nI > 1
			oModelNTK:AddLine()
			oModelNTK:GoLine(oModelNTK:GetQtdLine())
		EndIf
		If !(AllTrim(aNTK[nI][1]) == 'NTK_CCONTR') .And. !(AllTrim(aNTK[nI][1]) == 'NTK_FILIAL') 
			If aNTK[nI][3] == 'V'
				oModel:LoadValue("NTKDETAIL",aNTK[nI][1],JA096DESC( aNTK[nI][1] ) )      
			Else
				If !oModel:LoadValue("NTKDETAIL",aNTK[nI][1],aNTK[nI][2])
					JurMsgErro( STR0079 + aNTK[nI][1] + STR0101 + AllToChar( aNTK[nI][2] ) )
					lOk := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
EndIf  

If !Empty(aNTJ)
	For nI := 1 To Len( aNTJ )
		If (AllTrim(aNTJ[nI][1]) == 'NTJ_FILIAL') .And. nI > 1
			oModelNTJ:AddLine()
			oModelNTJ:GoLine(oModelNTJ:GetQtdLine())
		EndIf
		If !(AllTrim(aNTJ[nI][1]) == 'NTJ_CCONTR') .And. !(AllTrim(aNTJ[nI][1]) == 'NTJ_FILIAL')
			If aNTJ[nI][3] == 'V'
				oModel:LoadValue("NTJDETAIL",aNTJ[nI][1],JA096DESC( aNTJ[nI][1] ) )       
			Else
				If !oModel:LoadValue("NTJDETAIL",aNTJ[nI][1],aNTJ[nI][2])
					JurMsgErro( STR0079 + aNTJ[nI][1] + STR0101 + AllToChar( aNTJ[nI][2] ) )
					lOk := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next
EndIf

RestArea( aAreaNT0 )
RestArea( aAreaNXP )
RestArea( aAreaNVN )
RestArea( aAreaNT5 )
RestArea( aAreaNTK )
RestArea( aAreaNTJ )
RestArea( aAreaSX3 )
RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J096QTDE
Rotina para retornar a qtde ou os registros de Tipo de Despesas ou
Tipo de Atividades n„o cobr·veis do cliente/loja do contrato

@Param 	cTabela  	Tabela que ser· feita a query (NUB / NUC)
@Param  cTipo     Tipo de Retorno (1 = Qtde / 2 = tipos n„o cobr·veis
                  cadastrados no cliente)
@Param  cCliente  Cliente do contrato
@Param  cLoja     Loja do contrato
@Return aRet      Retorna um Array com a qtde ou com os tipos
                  cadastrados no cliente (dependendo do parametro cTipo)

@author Jacques Alves Xavier
@since 13/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096QTDE(cTabela, cTipo, cCliente, cLoja)
Local aArea		 := GetArea()
Local cAlias	 := GetNextAlias()
Local cQuery	 := ''
Local aRet 		 := {}

  If cTabela = 'NUB'
    // Tipo de Atividade n„o cobravel no cliente
    If cTipo == '1'
      cQuery := "SELECT COUNT(*) QTDE " + CRLF
    Else
      cQuery := "SELECT NUB.NUB_CTPATI CODIGO" + CRLF
    EndIf
    cQuery += "  FROM " + RetSqlName('NUB') + " NUB " + CRLF
    cQuery += " WHERE NUB.NUB_FILIAL = '" + xFilial('NUB') + "' " + CRLF
    cQuery += "   AND NUB.D_E_L_E_T_ = ' ' " + CRLF
    cQuery += "   AND NUB.NUB_CCLIEN = '" + cCliente + "' " + CRLF
    cQuery += "   AND NUB.NUB_CLOJA = '" + cLoja + "' "

  Else
    // Tipo de despesa n„o cobravel no cliente
    If cTipo == '1'
      cQuery := "SELECT COUNT(*) QTDE " + CRLF
    Else
      cQuery := "SELECT NUC.NUC_CTPDES CODIGO" + CRLF
    EndIf
	  cQuery += "  FROM " + RetSqlName('NUC') + " NUC " + CRLF
	  cQuery += " WHERE NUC.NUC_FILIAL = '" + xFilial('NUC') + "' " + CRLF
	  cQuery += "   AND NUC.D_E_L_E_T_ = ' ' " + CRLF
	  cQuery += "   AND NUC.NUC_CCLIEN = '" + cCliente + "' " + CRLF
	  cQuery += "   AND NUC.NUC_CLOJA = '" + cLoja + "' "

  EndIf

	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQuery), cAlias, .T., .T. )

	If cTipo == '1'
  	aadd(aRet, (cAlias)->QTDE)
  Else
		While !(cAlias)->( Eof() )
    	aadd(aRet, (cAlias)->CODIGO )
    	(cAlias)->( dbSkip() )
		EndDo
  EndIf

	(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return( aRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} J096SUGCLI
Sugere as informaÁıes de cliente no contrato

@author Jacques Alves Xavier
@since 16/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096SUGCLI()
Local oModel := FWModelActive()
Local cPart  := ''

	If IsInCallStack('JURA096')
		cPart := JURGETDADOS("NUH",1,xFilial("NUH")+FwFldGet("NT0_CCLIEN")+FwFldGet("NT0_CLOJA"),"NUH_CPART")
		If __ReadVar $ "M->NT0_CLOJA"
			If  !oModel:SetValue("NT0MASTER","NT0_SIGLA1", JURGETDADOS("RD0",1,xFilial("RD0")+cPart,"RD0_SIGLA"))
				oModel:SetValue("NT0MASTER","NT0_SIGLA1", Space(TamSx3('NT0_SIGLA1')[1]))
				MsgAlert( STR0159 ) //"N„o foi possÌvel sugerir o revisor constante no cliente pois ele est· demitido/inativo."
			EndIf

			oModel:SetValue("NT0MASTER","NT0_CMOE", JURGETDADOS("NUH",1,xFilial("NUH")+FwFldGet("NT0_CCLIEN")+FwFldGet("NT0_CLOJA"),"NUH_CMOE"))
			oModel:SetValue("NT0MASTER","NT0_CESCR", JURGETDADOS("NUH",1,xFilial("NUH")+FwFldGet("NT0_CCLIEN")+FwFldGet("NT0_CLOJA"),"NUH_CESCR2"))
		EndIf
	EndIf	
	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J096SUGVIC
Sugere as informaÁıes de cliente no casos vinculados

@author ClÛvis Eduardo Teixeira
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096SUGVIC()  
Local oModel     := FwModelActive()
Local oModelGrid := oModel:GetModel("NUTDETAIL" )
Local cClien     := oModel:GetValue("NT0MASTER", "NT0_CCLIEN")
Local cLoja      := oModel:GetValue("NT0MASTER", "NT0_CLOJA")  
Local cDClien    := oModel:GetValue("NT0MASTER", "NT0_DCLIEN")  
Local nOpc       := oModel:GetOperation()
Local lRet       := .T.

//Preenchimento dos campos cliente e loja da tabela NUT
If nOpc == 3 .And. !Empty(cClien) .And. !Empty(cLoja)  .And. JMdlNewLine(oModelGrid) .And. !IsInCallStack("JURA070")
  lRet := oModel:LoadValue( "NUTDETAIL", "NUT_CCLIEN", cClien)
  lRet := oModel:LoadValue( "NUTDETAIL", "NUT_CLOJA", cLoja)
  lRet := oModel:LoadValue( "NUTDETAIL", "NUT_DCLIEN", cDClien)     
Endif                                                       

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA96DPART1
Nome do Revisor na Aba de Caso

@author ClÛvis Eduardo Teixeira
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA96DPART1(nTipo, cCampo)
Local cRet   := ""
Local cValor := ""
Local aArea  := GetArea()

Default nTipo  := 1
Default cCampo := "RD0_NOME"

	If nTipo == 1
		cValor := JurGetDados("NVE", 1, xFilial("NVE")+NUT->(NUT_CCLIEN+NUT_CLOJA+NUT_CCASO), "NVE_CPART1")
	ElseIf nTipo == 2
		cValor := JurGetDados("NVE", 1, xFilial("NVE")+FWFLDGET('NUT_CCLIEN')+FWFLDGET('NUT_CLOJA')+FWFLDGET('NUT_CCASO'), "NVE_CPART1")
	EndIf	

	cRet := JurGetDados("RD0", 1, xFilial("RD0")+cValor, cCampo)

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA96VALCON
ValidaÁ„o do contato por cliente/loja pagador

@author ClÛvis Eduardo Teixeira
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA96VALCON()
Return JURCONTOK('SA1',FwFldGet("NXP_CCONT"),xFilial("SA1")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG"),"SU5->U5_ATIVO=='1'")

//-------------------------------------------------------------------
/*/{Protheus.doc} J96WOFixo
FunÁ„o para efetuar WO na parcela de Fixo

@author Jacques Alves Xavier
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96WOFixo(oView, aObs)
Local ncountWO   := 0
Local aArea      := GetArea()
Local oModel     := oView:GetModel()
Local aAreaWO    := NT1->( GetArea() )
Local cContrato  := FwFldGet('NT1_CCONTR')
Local cParcela   := FwFldGet('NT1_SEQUEN')
Local cPrefat    := FwFldGet('NT1_CPREFT')
Local cSituac    := FwFldGet('NT1_SITUAC')
Local cWoCodig   := ''
Local nI         := 0
Local aParcela   := {}
Local aQtde      := {}
Local cSQL       := ''
Local nOpc       := oModel:GetOperation()
Local lTela      := .T.
Local lRet       := .T.
local lIsJ202    := IsJura202()
Local oModelNT1  := oModel:GetModel('NT1DETAIL')

Default aObs     := {}

If nOpc == 4
	
	If oModelNT1:IsEmpty()
		ApMsgStop(STR0194) // "N„o existem dados para realizaÁ„o do WO."
		lRet := .F.
	EndIf
	
	If lRet .And. oModel:lModify .and. !lIsJ202 .and. Empty(aObs)
		If ApMsgYesNo(STR0175, STR0150) //# "Ao realizar esta operaÁ„o o sistema salvar· todas as alteraÁıes feitas na tela!" ## "ATEN«√O"
			If lRet := oModel:VldData()
				lRet := FWFormCommit(oModel)
			Else
				JurShowErro( oModel:GetModel():GetErrormessage() )
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		
		If cSituac == '1'
			
			cSQL := "SELECT COUNT(NUT.R_E_C_N_O_) QTDE "
			cSQL +=  " FROM " + RetSqlName('NUT') + " NUT "
			cSQL +=  " WHERE NUT.NUT_FILIAL = '" + xFilial('NUT') + "' "
			cSQL +=   " AND NUT.D_E_L_E_T_ = ' ' "
			cSQL +=   " AND NUT.NUT_CCONTR = '" + cContrato + "' "
			
			aQtde := JurSQL(cSQL, "QTDE")
			
			If aQtde[1][1] > 0
				
				BEGIN TRANSACTION
					
					cSQL := "SELECT DISTINCT NUT.NUT_CCLIEN CLIENTE, NUT_CLOJA LOJA, NUT_CCASO CASO, NT0.NT0_CMOEF MOEDA, NT1.NT1_VALORA / " + alltrim(str(aQtde[1][1])) + " VAL_PARC "
					cSQL +=  " FROM " + RetSqlName('NT1') + " NT1 INNER JOIN " + RetSqlName('NUT') + " NUT "
					cSQL +=                                     " ON NT1.NT1_FILIAL = NUT.NUT_FILIAL AND NT1.NT1_CCONTR = NUT.NUT_CCONTR "
					cSQL +=                            			" INNER JOIN " + RetSqlName('NT0') + " NT0 "
					cSQL +=                                     " ON NT1.NT1_FILIAL = NT0.NT0_FILIAL AND NT1.NT1_CCONTR = NT0.NT0_COD "
					cSQL += " WHERE NT1.NT1_FILIAL = '" + xFilial('NT1') + "' "
					cSQL +=    " AND NT1.D_E_L_E_T_ = ' ' "
					cSQL +=    " AND NUT.D_E_L_E_T_ = ' ' "
					cSQL +=    " AND NT0.D_E_L_E_T_ = ' ' "
					cSQL +=    " AND NT1.NT1_CCONTR = '" + cContrato + "' "
					cSQL +=    " AND NT1.NT1_SEQUEN = '" + cParcela + "' "
					
					aParcela := JurSQL(cSQL, {"CLIENTE", "LOJA", "CASO", "MOEDA", "VAL_PARC"})
					
					If lTela := Empty(aObs)
						aObs := JurMotWO('NUF_OBSEMI', STR0135, STR0136 )
					EndIf
					
					
					If !Empty(aObs)
						
						cWoCodig := JAWOInclui(aObs)
						
						lRet := J96WOLanc(cPrefat, cParcela, cWoCodig, lTela, cContrato ) //Faz os ajustes de WO na parcela
						
						If lRet
							For nI := 1 To Len(aParcela)
								JAWOCasInc(cWoCodig, aParcela[nI][1], aParcela[nI][2], aParcela[nI][3], aParcela[nI][4], 0)  // N„o preencher o valor do campo valor (NUG_VALOR) na tabela NUG.
							Next
						EndIf
						
						J203NParc(cContrato) //Cria uma nova parcela conforme o tipo de honor·rio e condiÁıes do contrato.
						
						ncountWO := 1
						
						If lTela
							If lRet  // Esta mensagem sÛ pode ser exibida se o WO for efetivado.
								ApMsgInfo(STR0110) // "WO realizado com sucesso!"
							EndIf
						EndIf
						
					EndIf
					
					If lRet
						While GetSX8Len() > 0
							ConfirmSX8()
						EndDo
					Else
						While GetSx8Len() > 0
							RollBackSX8()
						EndDo
						DisarmTransaction()
					EndIf
					
				END TRANSACTION
				
			Else
				If !IsInCallStack("JURA070")
					ApMsgStop(STR0108) // "… obrigatÛrio vincular pelo menos um caso "
				EndIf
			EndIf
		Else
			ApMsgStop(STR0109) // "SÛ ser· possÌvel efetuar WO em parcelas pendentes."
		EndIf
		
		If !lIsJ202
			oModel:Deactivate()
			NT0->( DbSetOrder(1) ) // recolocado pois estava deposicionando no commit da alteraÁ„o
			NT0->( DbSeek( xFilial('NT0')+cContrato ) )
			aArea  := GetArea()
			oModel:Activate()
		EndIf
		
	EndIf
	
Endif

RestArea( aAreaWO )
RestArea( aArea )

Return ncountWO



//-------------------------------------------------------------------
/*/{Protheus.doc} J96WOLanc
Efetua as alteraÁıes WO na parcela de Fixo

@param cParcela	Parcela de fixo
@param cPrefat		N˙mero da PrÈ-fatura
@param cWoCodig   
@param lTela      Exibir mensagens na tela (.T./.F.)
@param cContrato    CÛdigo do Contrato

@Return lRet	

@author Luciano Pereira dos Santos
@since 14/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96WOLanc(cPrefat, cParcela, cWoCodig, lTela, cContrato)
Local lRet		:= .T.
Local aArea		:= GetArea()
Local aAreaNT1	:= NT1->(GetArea())
Local aAreaNX0	:= NX0->(GetArea())
local lIsJ202   := IsJura202()
Local lHaMaisLanc := .F.
Local lJVINCTS    := GetMV("MV_JVINCTS",,.F.)
Local cClien,cLoja, dDataIni, dDataFim
Local aOrd := SaveOrd({"NRA","NX0","NX1","NT0","NT1","NUE"})
Local aIncLanc    := {}

If !Empty(cPrefat) //.and. !lIsJ202  // Esta rotina deve ser compartilhada com o WO de despesas do tipo fixo, a partir da rotina operaÁıes de PrÈ-fatura (JURA202.PRW).
	If NX0->(dbSeek(xFilial('NX0') + cPreFat) )
		If NX0->NX0_SITUAC $ '2|3'  //PrÈ-Fatura alterÈvel
			NT0->(DbSetOrder(1))
			NT0->(DbSeek(xFilial('NT0')+cContrato))
			cClien := NT0->NT0_CCLIEN
			cLoja  := NT0->NT0_CLOJA
			
			NRA->(DbSetOrder(1))
			NRA->(DbSeek(xFilial("NRA")+NT0->NT0_CTPHON))
			If NRA->NRA_COBRAF = "1" .And. NRA->NRA_COBRAH == "2"
				lHaMaisLanc := (JA144Quant(cPrefat, .F.) > 0)
			ElseIf NRA->NRA_COBRAF = "1" .And. NRA->NRA_COBRAH == "1"
				lHaMaisLanc := (JA144Quant(cPrefat, .T.) > 0)
			EndIf
			
			If lHaMaisLanc
				If ApMsgYesNo(STR0180 +AllTrim(cParcela)+STR0181+AllTrim(cPrefat)+STR0182+AllTrim(JurSitGet(NX0->NX0_SITUAC))+STR0187) // "A parcela '" ### "' est· vinculada a prÈ-fatura '" ### "' com a situaÁ„o '" ### "', a situaÁ„o da prÈ-fatura ficar· como alterada! Deseja continuar?î
					RecLock("NX0",.F.)
					NX0->NX0_SITUAC := '3'
					NX0->NX0_USRALT := JurUsuario(__CUSERID)
					NX0->NX0_DTALT  := date()
					NX0->(MsUnlock())
					NX0->(DbCommit())
					If lJVINCTS
						aIncLanc := {}
						NT1->( dbSetOrder( 1 ) ) //NT1_FILIAL+NT1_SEQUEN
						If NT1->( dbseek( xFilial('NT1') + cParcela ) )
							dDataIni  := NT1->NT1_DATAIN
							dDataFim  := NT1->NT1_DATAFI
							Aadd(aIncLanc,NT1->NT1_CMOEDA)
							NT1->(RecLock('NT1',.F.))
							NT1->NT1_SITUAC := "2"
							NT1->NT1_CPREFT := ""
							NT1->(MsUnLock())
							NT1->(DbCommit())
							//Grava na fila de sincronizaÁ„o a alteraÁ„o
							If lJ170GRAVA
								J170GRAVA("NT0", xFilial("NT0") + NT1->NT1_CCONTR, "4")
							EndIf
						EndIf
						
						NX1->(DbSetOrder(3)) // NX1_FILIAL+NX1_CPREFT+NX1_CCONTR+NX1_CCLIEN+NX1_CLOJA+NX1_CCASO
						NX1->(DbSeek(xFilial("NX1")+cPrefat+cContrato+cClien+cLoja))
						
						NUE->(DbSetOrder(2)) // NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+NUE_CPREFT
						NUE->(DbSeek(xFilial("NUE")+NX1->(NX1_CCLIEN+NX1_CLOJA+NX1_CCASO )))
						Do While ! NUE->(Eof()) .And. NUE->(NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO) == xFilial("NUE")+NX1->(NX1_CCLIEN+NX1_CLOJA+NX1_CCASO )
							If dDataIni >= NUE->NUE_DATATS .And. dDataFim >= NUE->NUE_DATATS
								NUE->(RecLock('NUE',.F.))
								NUE->NUE_CPREFT := ""
								NUE->(MsUnLock())
								NUE->(DbCommit())
								//Grava na fila de sincronizaÁ„o a alteraÁ„o
								If lJ170GRAVA
									J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
								EndIf
							EndIf
							
							NUE->(DbSkip())
						EndDo
						
						J202HIST('5', cPrefat, JurUsuario(__CUSERID))	//Insere o HistÛrico na prÈ-fatura

						JACanVinc("FX", cPrefat, cParcela ) // Cancela o vÌnculo da parcela com a prÈ-fatura
						JACanVinc("TS", cPrefat, cParcela ) // Cancela o vÌnculo da parcela com TimeSheet
						
						JAUSALANC('NT1', cParcela, '3', cWoCodig, __CUSERID,aIncLanc) //cria o histÛrico de WO de Fixo
					EndIf
					lRet := .T.
				Else
					lRet := .F.
				EndIf
			Else
				If ApMsgYesNo(STR0180 +AllTrim(cParcela)+STR0181+AllTrim(cPrefat)+STR0182+AllTrim(JurSitGet(NX0->NX0_SITUAC))+STR0188) // "A parcela '" ### "' est· vinculada a prÈ-fatura '" ### "' com a situaÁ„o '" ### "', a situaÁ„o da prÈ-fatura ficar· como alterada! Deseja continuar?î
					aIncLanc := {}
					NT1->( dbSetOrder( 1 ) ) //NT1_FILIAL+NT1_SEQUEN
					If NT1->( dbseek( xFilial('NT1') + cParcela ) )
						Aadd(aIncLanc,NT1->NT1_CMOEDA)
						RecLock('NT1',.F.)
						NT1->NT1_SITUAC := "2"
						NT1->NT1_CPREFT := ""
						NT1->(MsUnLock())
						NT1->(DbCommit())
						//Grava na fila de sincronizaÁ„o a alteraÁ„o
						If lJ170GRAVA
							J170GRAVA("NT0", xFilial("NT0") + NT1->NT1_CCONTR, "4")
						EndIf
					EndIf
					
					If JA202CANPF(cPrefat)
						J202HIST('5', cPrefat, JurUsuario(__CUSERID))	//Insere o HistÛrico na prÈ-fatura
					EndIf
					
					If lTela
						ApMsgStop( I18N(STR0178, {cPrefat}) ) //# "A prÈ-fatura #1 foi cancelada por n„o conter mais lanÁamentos."
					EndIf
					
					JACanVinc("FX", cPrefat, cParcela ) //Cancela o vÌnculo da parcela com a prÈ-fatura
					
					JAUSALANC('NT1', cParcela, '3', cWoCodig, __CUSERID,aIncLanc) //cria o histÛrico de WO de Fixo
					lRet := .T.
				Else
					lRet := .F.
				EndIf
			EndIf
			
		ElseIf NX0->NX0_SITUAC $ '4|5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta SÛcio | Minuta SÛcio Emitida | Minuta SÛcio Cancelada
			If lTela
				ApMsgStop( I18N(STR0177 + CRLF,{cParcela, cPrefat, JurSitGet(NX0->NX0_SITUAC)}) ) //# "A parcela '#1' est· vinculada a prÈ-fatura '#2' com a situaÁ„o '#3' e n„o poder· realizar o WO!
			EndIf
			lRet	:= .F.
			
		EndIf
	EndIf
ElseIf !lIsJ202
	aIncLanc := {}
	NT1->( dbSetOrder( 1 ) ) //NT1_FILIAL+NT1_SEQUEN
	If NT1->( dbseek( xFilial('NT1') + cParcela ) )
		Aadd(aIncLanc,NT1->NT1_CMOEDA)
		RecLock('NT1',.F.)
		NT1->NT1_SITUAC := "2"
		NT1->NT1_CPREFT := ""
		NT1->(MsUnLock())
		NT1->(DbCommit())
		//Grava na fila de sincronizaÁ„o a alteraÁ„o
		If lJ170GRAVA
			J170GRAVA("NT0", xFilial("NT0") + NT1->NT1_CCONTR, "4")
		EndIf
	EndIf
	
	JAUSALANC('NT1', cParcela, '3', cWoCodig, __CUSERID,aIncLanc) //cria o histÛrico de WO de Fixo
	lRet := .T.
	
EndIf


RestArea(aAreaNT1)
RestArea(aAreaNX0)
RestArea(aArea)
RestOrd(aOrd)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096SDLIM
Retorna o saldo disponivel do valor limite

@Return nSaldo	

@author Jacques Alves Xavier
@since 03/03/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096SDLIM()
Local aArea    := GetArea()
Local nSaldo   := 0

	If !Empty(FwFldGet('NT0_CMOELI')) .And. !Empty(FwFldGet('NT0_VLRLI'))
	
		nSaldo := J201GSldLm(FwFldGet('NT0_COD'),'2')

	EndIf
	
RestArea(aArea)

Return nSaldo

//-------------------------------------------------------------------
/*/{Protheus.doc} J096ValDiv
FunÁ„o utilizada para validar o valor informado do campo NT0_VALDIV

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Paulo Borges                                 
@since 23-03-11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096ValDiv()
Local lRet		:= .T.
// JAX: Comentado devido a inutilizaÁ„o do campo NT0_TPFAT
//Local cTipCtr	:= oModel:GetValue('NT0MASTER', 'NT0_TPFAT') 

 	If FwFldGet("NXP_PERCEN") > 100
		lRet := .F.     
		JurMsgErro(STR0111) // "O valor de percentual n„o pode ser maior que 100%"
	EndIf

Return lRet                      

//-------------------------------------------------------------------
/*/{Protheus.doc} J096GerNT1
Permite ou nao a inclusao de nova parcela na NT1 sob certas condicoes

@Return lRet	 	.T. -> Permite   -  .F. -> Nao permite

@author Ricardo Camargo
@since 25-04-11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096GerNT1( cCodHon, cNT0Parce, cEncCobH )

Local lRet := .T.

//Verifica se foi encerrado a cobranca de honorarios no contrato
if cEncCobH == "1"

	//Verifica se tipo de honorarios e fixo
	if JUR96TPFIX( cCodHon )

		//Verifica se Gera parcela automatica
		//- Aproveita o pocionamento na tabela NRA da funcao acima.
		if NRA->NRA_PARCAT == '1'
		
			//Verifica a config. PARCELAR
			if cNT0Parce == "2"

				lRet := .F.
							
			endif
		
		endif

    endif
    
endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096DePar
Funcao utilizada para retornar a descricao da parcela conforme o   
idioma informado

@Return cRet

@author Daniel Magalhaes
@since 26/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096DePar(cCodNXK, cIdioma)
Local aArea := GetArea()
Local cRet  := ""

Default cCodNXK := ""
Default cIdioma := ""

cRet := Alltrim(JurGetDados("NXL", 3, xFilial("NXL")+ cCodNXK + cIdioma, "NXL_DESC"))

RestArea( aArea )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA096ValTpHon()
Valida cÛdigo honon·rio para liberaÁ„o de campo

@Return cRet

@author Tiago Martins
@since 19/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096ValTpHon()
Local lRet := .F.
Local cTipHon := FwFldGet("NT0_CTPHON")  
Local cTipo := ''

cTipo := JURGETDADOS('NRA',1,xFilial('NRA')+cTipHon,"NRA_COBRAF")

If cTipo == '1'

 lRet := .T.	

Endif

Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096AdCndFat(oModel, nQtdLine)
Atualiza Dados do Grid(NT1) na tela de CondiÁıes de Faturamento

@param oModel: 	 Model
@param nQtdLine: N˙mero linhas no grid

@author Tiago Martins
@since 04/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JA096AdCndFat(oModel, nQtdLine)
Local aSaveLn   := FWSaveRows()
Local dDataIni  := CToD( '  /  /  ' )
Local dDataFim  := CToD( '  /  /  ' )
Local dDataVenc := CToD( '  /  /  ' )
Local cDescPar  := ""
Local nA        := 0
Local nNumParc  := 0
Local nCtrlParc := 0 
Local nI        := 0
Local nPerFix   := 1 
Local nParcPend := 0 //Parcelas pendentes
Local nParcFatu := 0  
Local lDt       := .T.
Local lFimDtRef := .T.
Local nNT0QtPar := FwFldGet( 'NT0_QTPARC' )
Local oModelNT1 := oModel:GetModel('NT1DETAIL')  
Local cNT0Parce := FwFldGet( 'NT0_PARCE' )
Local cCTPHON   := FwFldGet( 'NT0_CTPHON' )
Local nAt       := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotaoAtv} )
Local cCodTpFat := ""
Local lRet      := .T.
Local cMoeFixo  := ""
Local nVlrbase  := 0
Local cCampo    := ""
Local aCpoGrd   := {}

	//Valida campos na tela para criaÁ„o das parcelas
	For nI := 1 To Len( aCpoBotoes[nAt][CONFIG] )
		cCampo := AllTrim( aCpoBotoes[nAt][CONFIG][nI][CAMPO] )
		If (cCampo == 'NT0_DTREFI' .Or. cCampo == 'NT0_DTVENC') .And. !aCpoBotoes[nAt][CONFIG][nI][VISIV] //Analisa se os campos de Data est„o visÌveis
			lDt := .F.
		EndIf
		
		IIF(cCampo == 'NT0_PARCE', cNT0Parce := Eval(aCpoBotoes[nAt][CONFIG][nI][INICIA]),"")//Obtenho o "PARCELAR?" Sim ou N„o   

		nPerFix := FwFldGet( 'NT0_PERFIX' )		
		If cCampo == 'NT0_PERFIX' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV] //Se campo È Visivel entro com dados da tela (evitar erro com criaÁ„o de datas)
			If nPerFix == 0 			
				MsgInfo(STR0171) //"Informe a periodicidade das parcelas." 
				lRet := .F.
				Exit
			EndIf
		EndIf

		nNT0QtPar := FwFldGet( 'NT0_QTPARC' )
		If cCampo == 'NT0_QTPARC' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV] 
			If nNT0QtPar == 0 			
				MsgInfo(STR0172) //"Informe a quantidade de parcelas."                                                                                                                      
				lRet:=.F.
				Exit
			EndIf
		EndIf

		nVlrbase := FwFldGet('NT0_VLRBAS')
		If cCampo == 'NT0_VLRBAS' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV]
			If nVlrbase == 0
				MsgInfo(STR0173) //"Informe o valor base da parcela."
				lRet:=.F.
				Exit
			ElseIf FwFldGet('NT0_FIXEXC') == '2' .And. !Empty(FwFldGet('NT0_PEREX')) .And. !Empty(FwFldGet('NT0_PERFIX')) //Para c·lculo do valor da parcela de Misto
				nVlrbase := FwFldGet('NT0_VLRBAS') / (FwFldGet('NT0_PEREX') / FwFldGet('NT0_PERFIX'))
			EndIf
			If lDesc
				nVlrbase := nVlrbase - ( nVlrbase * ( FwFldGet('NT0_PERCD') / 100 ) )
			EndIf
		EndIf

		cMoeFixo := FwFldGet('NT0_CMOEF')
		If cCampo == 'NT0_CMOEF' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV]
			If Empty(cMoeFixo) 			
				MsgInfo(STR0174) //"Informe a moeda das parcelas."                                                                                                                     
				lRet:=.F.
				Exit
			EndIf
		EndIf

	Next
	
	
	//CondiÁ„o para saida do loop abaixo
	lFimDtRef 	:= .T.
	
	oModelNT1:GoLine(nQtdLine)	
	cCodTpFat := oModelNT1:getValue("NT1_CTPFTU")

	If lRet .And. !JMdlNewLine(oModelNT1) //Verifica se a linha Ò È nova
		//Excluir parcela Pendentes existentes para inserir novos registros
		For nA := 1 To nQtdLine
			oModelNT1:GoLine( nA ) 

			If !oModelNT1:IsDeleted( nA ) .AND. ((oModelNT1:GetValue("NT1_SITUAC") =='1') .OR. Empty(oModelNT1:GetValue("NT1_SITUAC"))) .And. J096CndFat(nA)
				
				If cCodTpFat != oModelNT1:getValue("NT1_CTPFTU")
					cCodTpFat := "" 
				EndIf
								
				J096SetNo( oModelNT1, .F. ) //Libera linha p/ alteraÁ„o
				oModelNT1:DeleteLine() 
				J096SetNo( oModelNT1, .T. )	//Bloq. linha p/ alteraÁ„o
				nParcPend := nA

			EndIf
			
			If !oModelNT1:IsDeleted( nA ) .AND. oModelNT1:GetValue("NT1_SITUAC") =='2' .And. J096CndFat(nA)
				nParcFatu  := nA

			EndIf
			
		Next
	EndIf
		
	//Posiciono na ˙ltima linha do Grid e pego a descriÁ„o da parcela
	oModelNT1:goLine(nQtdLine)
	If nParcPend != 0  .and. nParcFatu == 0
		If lDt
			dDataIni	:= 	ctod( "01/" + strzero( month( FwFldGet( "NT0_DTREFI" ) ), 2 ) + "/" +  ;
							substr( str( year( FwFldGet( "NT0_DTREFI" ) ), 4 ), 3, 2 ) )
			dDataFim	:=  lastday(stod( JurDtAdd( dDataIni , "M", nPerFix-1 ) )) 
			dDataVenc	:=  FwFldGet( "NT0_DTVENC" )

			If FwfldGet("NT0_DTVENC") < FwFldGet( "NT0_DTREFI" ) //<= dDataFim   // A data de vencimento deve ser maior ou igual a data de referencia inicial.
				MsgInfo(STR0189) // " A primeira data de vencimento deve ser a partir da data de referÍncia inicial. "  //  STR0130) //"A primeira data de vencimento deve ser a partir do mÍs seguinte ao da Data de ReferÍncia Final"
			EndIf

		Else 
			dDataIni := dDataFim := dDataVenc := CToD(' / / ')
		EndIf
		nNumParc := 0 

	ElseIf nParcFatu != 0
		If lDt
			dDataFim  := LastDay(StoD(JurDtAdd( oModelNT1:GetValue("NT1_DATAFI",nParcFatu), 'M', FwFldGet( "NT0_PERFIX" ) )))
			dDataVenc := StoD(JurDtAdd( oModelNT1:GetValue("NT1_DATAVE",nParcFatu), 'M', FwFldGet( "NT0_PERFIX" ) ))
			dDataIni  := StoD(J203DtIni(DToS(dDataFim), FwFldGet( "NT0_PERFIX" )))
		Else 
			dDataIni := dDataFim := dDataVenc := CToD(' / / ')
		EndIf
		nNumParc := Val(oModelNT1:GetValue("NT1_PARC",nParcFatu)) //pego ˙ltimo valor para iniciar novas parcelas 
	EndIf
	

	If J96TPHPAut() .And. cNT0Parce=='2'  //Se for parcelas Autom·tica e Tipo Hono for Parcelar?=2(N„o), considerar 1 parcela
		nNT0QtPar := 1
	EndIf

If lRet
	Do while nCtrlParc < nNT0QtPar 
		nCtrlParc += 1 		
		nNumParc  += 1
		
		//ForÁa liberaÁ„o de ediÁ„o no modelo NT1
		J096SetNo( oModelNT1, .F. )
		
		If !Empty(FwFldGet( "NT0_DESPAR" )) .And. !Empty(FwFldGet( "NT0_CIDIO" ))
			cDescPar := JA096DePar(FwFldGet( "NT0_DESPAR" ), FwFldGet( "NT0_CIDIO" ))
			Else
			cDescPar := STR0041 + strzero( nNumParc, TamSx3( 'NT1_PARC' )[ 1 ] ) //Parcela XXXX
		EndIf

		aCpoGrd := {}
		
		aAdd( aCpoGrd, { 'NT1_CCONTR', FwFldGet( "NT0_COD" ) } )
		aAdd( aCpoGrd, { 'NT1_PARC'  , strzero( nNumParc, TamSx3( 'NT1_PARC' )[ 1 ] ) } )
		aAdd( aCpoGrd, { 'NT1_CTPFTU', space( TamSx3( 'NT1_CTPFTU' )[ 1 ] ) } )
		aAdd( aCpoGrd, { 'NT1_DATAIN', dDataIni } )
		aAdd( aCpoGrd, { 'NT1_DATAFI', dDataFim } )
		aAdd( aCpoGrd, { 'NT1_VALORB', nVlrbase } )
		aAdd( aCpoGrd, { 'NT1_VALORA', nVlrbase } )
		aAdd( aCpoGrd, { 'NT1_DATAAT', Date()   } )
		aAdd( aCpoGrd, { 'NT1_DATAVE', dDataVenc} )
		aAdd( aCpoGrd, { 'NT1_DESCRI', cDescPar } )
		aAdd( aCpoGrd, { 'NT1_CMOEDA', cMoeFixo } )
		aAdd( aCpoGrd, { 'NT1_DMOEDA', JurGetDados("CTO",1, xFilial("CTO") + M->NT0_CMOEF , "CTO_SIMB" )  } )
		aAdd( aCpoGrd, { 'NT1_SITUAC', '1'  } )

		//Posiciona no ultimo elemento
		If nQtdLine > 0
			oModelNT1:GoLine(nQtdLine)
		EndIf

		oModelNT1:AddLine()

		//Grava conteudos nos campos
		For nI := 1 To Len( aCpoGrd )


			//Grava conteudos nos campos
			For nI := 1 To Len( aCpoGrd )
				lRet := lRet .AND. JurLoadValue(oModelNT1, aCpoGrd[nI,1], , aCpoGrd[nI,2] )
			Next nI

			If Empty(oModelNT1:GetValue("NT1_SEQUEN"))
				JurLoadValue(oModelNT1, "NT1_SEQUEN", , JurGetNum("NT1","NT1_SEQUEN") )
			EndIf
			
			If !oModelNT1:VldData()
				JurShowErro( oModel:GetModel():GetErrormessage() )
				Return lRet
			EndIf

		Next nI

		//Forca o bloqueio de edicao no modelo NT1
		J096SetNo(oModelNT1, .T.)
		 
		If lDt	
			dDataFim  := LastDay(StoD(JurDtAdd( oModelNT1:GetValue("NT1_DATAFI"), 'M', nPerFix )))
			dDataVenc := StoD(JurDtAdd( oModelNT1:GetValue("NT1_DATAVE"), 'M', nPerFix ))
			dDataIni  := StoD(J203DtIni(DToS(dDataFim), nPerFix ))
		Else 
			dDataIni := dDataFim := dDataVenc := CToD(' / / ')
		EndIf
		
		nParcPend += 1
	EndDo
EndIf

	FWRestRows(aSaveLn)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096Active
Funcao executada na ativacao do modelo 

@Return Nil

@sample oModel:SetActivate( {|oModel| J070Active(oModel)} )

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J096Active( oModel )
Local   lRet   := .T.
Default oModel := FWModelActive()

JA096SGCAS( oModel )

J96GetCli( oModel )

J096CPYCnt( oModel ) //atualiza o conteudo do array _aCnt096 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96GetCli
Preenche os campos de Grupo de Clientes, Cod Cliente e Loja
quando chamado a partir da rotina JURA070 (Cad Contratos)

@Return Nil

@sample J96GetCli( oModel )

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function J96GetCli( oModel )
Local oModelNT0
Default oModel := FWModelActive()

oModelNT0 := oModel:GetModel("NT0MASTER")

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR
	If IsInCallStack("JURA070")
		If !Empty(_J70GrpCli)
			oModelNT0:SetValue("NT0_CGRPCL",_J70GrpCli)
		EndIf

		If !Empty(_J70CodCli) .And. !Empty(_J70LojCli)
			oModelNT0:SetValue("NT0_CCLIEN",_J70CodCli)
			oModelNT0:SetValue("NT0_CLOJA" ,_J70LojCli)
		EndIf
		
		oModelNT0:SetValue("NT0_ATIVO","2")        

	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J96SetVar
Configura as variaveis estaticas passadas por parametro

@Return Nil

@sample J96SetVar("_J70GrpCli","000011")

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J96SetVar(cNomVar,xValue)

&(cNomVar) := xValue

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J096When
Configura o modo de edicao dos campos (X3_WHEN)

@Return Nil

@sample J096When("NT0_CGRPCL")

@author Daniel Magalhaes
@since 12/08/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J096When( cCampo )
Local lRet := .T.

cCampo := AllTrim(cCampo)

Do Case
	Case cCampo == "NT0_CGRPCL"
		lRet := !IsInCallStack("JURA070") .Or. IsInCallStack("J96GETCLI")
	Case cCampo == "NT0_CCLIEN"
		lRet := !IsInCallStack("JURA070") .Or. IsInCallStack("J96GETCLI")
	Case cCampo == "NT0_CLOJA"
		lRet := !IsInCallStack("JURA070") .Or. IsInCallStack("J96GETCLI")
	Case cCampo == "NT0_DESPAD"
	    lRet := J096CHon()	
	Case cCampo == "NT0_ATIVO"
		lRet := !IsInCallStack("JURA070") .Or. IsInCallStack("J96GETCLI")
	Otherwise
		lRet := .T.
EndCase

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096CndFat()
Valida se houve alteraÁıes nos campos na Cond. Faturamento

@Return lRet

@author Tiago Martins
@since 30/08/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J096CndFat(nPosicLin)
Local oModel	 := FwModelActive()
Local oModelNT1  := oModel:GetModel('NT1DETAIL')
Local nOperation := oModel:GetOperation()
Local nAt		 := 0  		 
Local nI		 := 0
Local lRet       := .F.
Local cSitNT1	 := JURGETDADOS('NT1',2, xFilial('NT1') + oModelNT1:GetValue('NT1_CCONTR') + oModelNT1:GetValue('NT1_PARC'),'NT1_SITUAC') //NT1_FILIAL+NT1_CCONTR+NT1_PARC
Local oStruct
	 
	If !(nAt := J096TemCpo(nBotaoAtv)) == 0 .And. (nOperation == 4 .Or. nOperation == 3)
	   	oStruct:= FWFormStruct(2, 'NT0', { |cCampo| Jur96Exibe( cCampo, aCpoBotoes[nAt][CONFIG] ) })
	   	
	   	For nI := 1 To Len(oStruct:aFields)
			If oModel:IsFieldUpdated("NT0MASTER", oStruct:aFields[nI][1]) 
   				lRet := .T.
   			EndIf
		Next		  
	EndIf
	//Analisa Valor SituaÁ„o no Banco == Valor SituaÁ„o no Grid
	If cSitNT1 == oModelNT1:GetValue('NT1_SITUAC')
		lRet := .T.
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096Parcela(oView)
Rotina para gerar parcela na Cond. Faturamento

@Return lRet

@author Tiago Martins
@since 22/09/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J096Parcela(oView)
Local lRet        := .T.
Local oModel      := oView:GetModel()
Local oModelNT1   := oModel:GetModel('NT1DETAIL')
Local aSaveLn     := FWSaveRows()
Local lGeraParc   := .F.
Local lNewLine    := .F.
Local nI          := 0
Local nA          := 0
Local cCTPHON     := FwFldGet( 'NT0_CTPHON' )
Local nAt         := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotaoAtv} )
Local cNT0Parce   := ''
Local cNT0Ench    := FwFldGet( 'NT0_ENCH' )
Local nQtdLine    := 0
Local aCpoGrd     := {}
Local nNumParc    := 0
Local nNT0QtPar   := FwFldGet( 'NT0_QTPARC' )
Local nPerFix     := 1
Local cDescPar    := ""
Local lFimDtRef   := .T.		//Controle do while na geraÁ„o de parcelas
Local dDataIni				//Data de referencia inicial para geraÁ„o de parcelas
Local dDataFim				//Data de referencia final para geraÁ„o de parcelas
Local dDataVenc				//Data de vencimento das parcelas
Local lDt         := .T.
Local lDesc       := .F.		//Verifica se h· desconto para os tipos de excedente Valor dos tipos de honor·rios MÌnimo e Misto
Local cCodTpFat   := ""
Local oStructNT1  := oModelNT1:GetStruct()
Local cMoeFixo    := ""
Local lParNT1     := .F.
Local dNT1Data
Local dDtVenc
Local nVlrbase   := 0
Local cCampo     := ""


Private CINSTANC := ""


//Valida
If lRet
	For nI := 1 To Len( aCpoBotoes[nAt][CONFIG] )
		cCampo := AllTrim( aCpoBotoes[nAt][CONFIG][nI][CAMPO] )
		
		If cCampo == 'NT0_PERCD' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV]
			Iif(FwFldGet('NT0_PERCD') <> 0, lDesc := .T., lDesc := .F. )
		EndIf
		
		If (cCampo == 'NT0_DTREFI' .Or. cCampo == 'NT0_DTVENC') .And. !aCpoBotoes[nAt][CONFIG][nI][VISIV] //Analisa se os campos de Data est„o visÌveis
			lDt := .F.
		EndIf
		
		IIF(cCampo == 'NT0_PARCE', cNT0Parce := Eval(aCpoBotoes[nAt][CONFIG][nI][INICIA]),"")//Obtenho o "PARCELAR?" Sim ou N„o
		
		nPerFix := FwFldGet( 'NT0_PERFIX' )
		If cCampo == 'NT0_PERFIX' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA] //Se campo È Visivel entro com dados da tela (evitar erro com criaÁ„o de datas)
			If nPerFix == 0
				MsgInfo(STR0171) //"Informe a periodicidade das parcelas."
				lRet:=.F.
				Exit
			EndIf
		EndIf
		
		If cCampo == 'NT0_PEREX' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA]
			If FwFldGet( 'NT0_PEREX' ) == 0
				MsgInfo(STR0193) //"A periodicidade de excedente deve ser preenchida. Verifique!"
				lRet := .F.
				Exit
			ElseIf !Empty(FwFldGet( 'NT0_PERFIX' )) .And. (FwFldGet( 'NT0_PERFIX' ) > FwFldGet( 'NT0_PEREX' ))
				MsgInfo(STR0192) //"A periodicidade de cobranÁa n„o pode ser maior do que a periodicidade de excedente. Verifique!"
				lRet := .F.
				Exit
			EndIf
		EndIf
		
		nNT0QtPar := FwFldGet( 'NT0_QTPARC' )
		If cCampo == 'NT0_QTPARC' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA] //Se campo È Visivel entro com dados da tela (evitar erro com criaÁ„o de datas)
			If nNT0QtPar == 0
				MsgInfo(STR0172) //"Informe a quantidade de parcelas."
				lRet:=.F.
				Exit
			EndIf
		EndIf
		
		If cCampo == 'NT0_VLRBAS' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV]
			nVlrbase := FwFldGet('NT0_VLRBAS')
			If nVlrbase == 0
				MsgInfo(STR0173) //"Informe o valor base da parcela."
				lRet:=.F.
				Exit
			ElseIf FwFldGet('NT0_FIXEXC') == '2' .And. !Empty(FwFldGet('NT0_PEREX')) .And. !Empty(FwFldGet('NT0_PERFIX')) //Para c·lculo do valor da parcela de Misto
				nVlrbase := FwFldGet('NT0_VLRBAS') / (FwFldGet('NT0_PEREX') / FwFldGet('NT0_PERFIX'))
			EndIf
			If lDesc
				nVlrbase := nVlrbase - ( nVlrbase * ( FwFldGet('NT0_PERCD') / 100 ) )
			EndIf
		EndIf
		
		cMoeFixo := FwFldGet('NT0_CMOEF')
		If cCampo == 'NT0_CMOEF' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA]
			If Empty(cMoeFixo)
				MsgInfo(STR0174) //"Informe o valor base da parcela."
				lRet:=.F.
				Exit
			EndIf
		EndIf
		
	Next
	
EndIf

//Verifica se o tipo de honor·rios È fixo e autom·tico
If  lRet .And. JUR96TPFIX(cCTPHON) //.AND. J96TPHPAut()
	//Utilizado para criar o item de parcela automatica no formulario
	
	nQtdLine := oModelNT1:GetQtdLine()
	
	//Verifica a existÍncia de parcelas pendentes
	lGeraParc	:= .T.
	lNewLine 	:= .F.
	
	If !JMdlNewLine(oModelNT1)
		
		oModelNT1:goLine(nQtdLine)
		
		cCodTpFat := oModelNT1:getValue("NT1_CTPFTU")
		
		nNumParc := val(oModelNT1:getValue("NT1_PARC"))
		For nI := 1 To nQtdLine
			oModelNT1:goLine(nI)
			If !oModelNT1:isDeleted()
				If oModelNT1:getValue("NT1_SITUAC") == "1"
					lGeraParc	:= .F.
					Exit
				Else
					//Verifica a data da Parcela
					lParNT1  := .T.
					dNT1Data := oModelNT1:getValue("NT1_DATAIN")
					dDtVenc	 := oModelNT1:getValue( "NT1_DATAVE" )
					
				EndIf
				
				If cCodTpFat != oModelNT1:getValue("NT1_CTPFTU")
					cCodTpFat := ""
				EndIf
				
			EndIf
		Next
		
	Else
		lNewLine := .T.
	EndIf
	
	If J96TPHPAut() .And. cNT0Parce=='2'  //Se for parcelas Autom·tica e Tipo Hono for Parcelar?=2(N„o), considerar 1 parcela
		nNT0QtPar := 1
	EndIf
	
	//Se n„o existirem parcelas pendentes, gera parcela autom·tica
	If lGeraParc .and. J096GerNT1( cCTPHON, cNT0Parce, cNT0Ench )
		
		//CondiÁ„o para saida do loop abaixo
		lFimDtRef 	:= .T.
		
		//Start das datas de referencia e vencimento
		If lDt
			//Caso existam parcelas j· concluÌdas
			If lParNT1
				
				dDataIni := STOD(JurDtAdd(DToS(dNT1Data), 'M', 1 ))
				dDataFim	:= lastday(stod( JurDtAdd( DTOS(dDataIni) , "M", 0 ) ))
				dDataVenc	:= STOD(JurDtAdd(DToS(dDtVenc), 'M', 1 ))
				
			Else
				
				dDataIni	:= 	ctod( "01/" + strzero( month( FwFldGet( "NT0_DTREFI" ) ), 2 ) + "/" +  ;
					substr( str( year( FwFldGet( "NT0_DTREFI" ) ), 4 ), 3, 2 ) )
				
				dDataFim	:= lastday(stod( JurDtAdd( dDataIni , "M", nPerFix-1 ) ))
				
				dDataVenc	:= FwFldGet( "NT0_DTVENC" )
				
			Endif
			
			If FwfldGet("NT0_DTVENC") < FwFldGet("NT0_DTREFI")
				ApMsgInfo(STR0189) // " A primeira data de vencimento deve ser a partir da data de referÍncia inicial. "
				lRet:=.F.
			EndIf
		Else
			dDataIni := dDataFim := dDataVenc := CToD(' / / ')
		EndIf
		
		//GeraÁ„o das parcelas na tabela NT1
		If lRet
			For nA := 1 To nNT0QtPar
				//Verifica se a proxima data de referencia final ultrapassa a data de referencia digitada  OU  se deve gerar apenas uma parcela
				
				//ForÁa liberaÁ„o de ediÁ„o no modelo NT1
				J096SetNo( oModelNT1, .F. )
				
				//Controle de numercaÁ„o das parcelas
				nNumParc += 1
				
				If !Empty(FwFldGet( "NT0_DESPAR" )) .And. !Empty(FwFldGet( "NT0_CIDIO" ))
					cDescPar := JA096DePar(FwFldGet( "NT0_DESPAR" ), FwFldGet( "NT0_CIDIO" ))
				Else
					cDescPar := STR0041 + strzero( nNumParc, TamSx3( 'NT1_PARC' )[ 1 ] ) //Parcela XXXX
				EndIf
				
				aCpoGrd := {}
				
				aAdd( aCpoGrd, { 'NT1_CCONTR', FwFldGet( "NT0_COD" ) } )
				aAdd( aCpoGrd, { 'NT1_PARC'  , strzero( nNumParc, TamSx3( 'NT1_PARC' )[ 1 ] ) } )
				aAdd( aCpoGrd, { 'NT1_CTPFTU', space  ( TamSx3 ( 'NT1_CTPFTU' ) [ 1 ] )})
				aAdd( aCpoGrd, { 'NT1_DATAIN', dDataIni  } )
				aAdd( aCpoGrd, { 'NT1_DATAFI', dDataFim  } )
				aAdd( aCpoGrd, { 'NT1_VALORB', nVlrbase  } )
				aAdd( aCpoGrd, { 'NT1_VALORA', nVlrbase  } )
				aAdd( aCpoGrd, { 'NT1_DATAAT', Date()    } )
				aAdd( aCpoGrd, { 'NT1_DATAVE', dDataVenc } )
				aAdd( aCpoGrd, { 'NT1_DESCRI', cDescPar  } )
				aAdd( aCpoGrd, { 'NT1_CMOEDA', cMoeFixo  } )
				aAdd( aCpoGrd, { 'NT1_DMOEDA', JurGetDados("CTO",1, xFilial("CTO") + M->NT0_CMOEF , "CTO_SIMB" )  } )
				aAdd( aCpoGrd, { 'NT1_SITUAC', '1'       } )
				
				//Posiciona no ultimo elemento
				If nQtdLine > 0
					oModelNT1:GoLine(nQtdLine)
				EndIf
				
				//Adiciona um novo registro
				If ! lNewLine
					oModelNT1:AddLine()
				EndIf
				
				//Grava conteudos nos campos
				For nI := 1 To Len( aCpoGrd )
					lRet := lRet .AND. JurLoadValue(oModelNT1, aCpoGrd[nI,1], , aCpoGrd[nI,2] )
				Next nI
				
				If Empty(oModelNT1:GetValue("NT1_SEQUEN"))
					JurLoadValue(oModelNT1, "NT1_SEQUEN", , JurGetNum("NT1","NT1_SEQUEN") )
				EndIf
				
				If !oModelNT1:VldData()
					JurShowErro( oModel:GetModel():GetErrormessage() )
					Return lRet
				EndIf
				//Forca o bloqueio de edicao no modelo NT1
				oModelNT1:SetNoUpdateLine(.F.)
				J96AltParc() //Habilita alteraÁ„o manual da parcela de fixo.
				
				//Acrescenta novos periodos as datas de referencia inicial e final
				If lDt
					
					dDataIni	:= 	ctod( "01/" + strzero( month( stod( JurDtAdd( oModelNT1:getValue("NT1_DATAFI"), 'M', 1 ) ) ), 2 ) + "/" +  ;
						substr( str( year( stod( JurDtAdd( oModelNT1:getValue("NT1_DATAFI"), 'M', 1 ) ) ), 4 ), 3, 2 ) )
					dDataVenc	:= stod( JurDtAdd( oModelNT1:getValue("NT1_DATAVE"), 'M', nPerFix ) )
					
					dDataFim	:= lastday(stod( JurDtAdd( dDataIni , "M", nPerFix-1 ) ))
					
				Else
					dDataIni := dDataFim := dDataVenc := CToD(' / / ')
				EndIf
				
				//Permite a insercao de novas linhas na NT1
				lNewLine := .F.
				
			Next nA
		EndIf
		
	Else
		ApMsgStop( I18N(STR0176, {STR0126}) ) //# "Existem parcelas cadastradas, a opÁ„o '#1' n„o pode mais ser usada."
	Endif
	
	J096EdtNT1()// verifica se libera o Grid NT1 pra ediÁ„o conforme Tipo Honor·rio
	
Endif

lCtlCndFat := .F.
FWRestRows( aSaveLn )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096ConfPa(oModel)
Rotina para validar e chama rotina para gerar parcela na Cond. Faturamento atravÈs do bot„o de Confirmar 

@Return Nil

@author Tiago Martins
@since 30/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------                
Function J096ConfPa(oModel)
Local aSaveLn     := FWSaveRows()
Local oModelNT1   := oModel:GetModel('NT1DETAIL')
Local nQtdLine    := oModelNT1:GetQtdLine()
Local nQtPendent  := 0
Local nI          := 0
Local lAut        := .T. //gera autom·tico

If !oModelNT1:IsEmpty()
	For nI := 1 To nQtdLine 
		If !oModelNT1:isDeleted(nI) .And. oModelNT1:getValue("NT1_SITUAC", nI) == "1" //conta se h· algum pendente
			nQtPendent += 1
		EndIf
	Next
EndIf

If nQtPendent > 0 .And. lCtlCndFat .And. J096VldVlr()
	If MsgYesNo(STR0129)   //"Houve alteraÁ„o na tela. Deseja salvar a alteraÁ„o?"	
		J096Parcela(oModel) 
		lAut := .F.
	EndIf
EndIf

If lAut //Gera Autom·tico
	If oModelNT1:IsEmpty() .And. J96TPHPAut()
		J096Parcela(oModel)
	EndIf
EndIf

FWRestRows(aSaveLn)
	 
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J096VldNT1()
Verifica se os campos ObrigatÛrios na NT1 est„o preenchidos de acordo com Tipo Honor·rio

@author Tiago Martins
@since 05/10/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096VldNT1()
Local lRet        := .T.
Local oModel      := FwModelActive()
Local cCtpHon     := FwFldGet( 'NT0_CTPHON' )
Local oModelNT1   := oModel:GetModel('NT1DETAIL')
Local cMsgErro    := ''
Local cMsg        := ''

If JUR96TPFIX(cCtpHon) .AND. !J96TPHPAut()  //Se tiver fixo, valida se os campos est„o preenchidos
	
	If ( !oModelNT1:isDeleted() .And. oModelNT1:getValue("NT1_SITUAC") == "1" )
		
		If lRet .AND. !Empty(FwFldGet( 'NT1_DATAIN')) .And. ( FwfldGet('NT1_DATAFI') < FwFldGet( 'NT1_DATAIN') )
			cMsgErro += "-" + STR0095 + CRLF	 //"A data final deve ser maior que a data inicial."
			lRet:=.F.
		EndIf
		
		If lRet .AND. !Empty(FwfldGet('NT1_DATAIN')) .And. (FwfldGet('NT1_DATAVE') < FwfldGet('NT1_DATAIN'))
			cMsgErro += "-" + STR0189 + CRLF // " A primeira data de vencimento deve ser a partir da data de referÍncia inicial. " // STR0130 + CRLF	 // "A primeira data de vencimento deve ser a partir do mÍs seguinte ao da Data de ReferÍncia Final"
			lRet:=.F.
		EndIf
	EndIF
	
EndIf

If !Empty(cMsgErro) 
	cMsg += STR0133 + FwFldGet('NT1_PARC') + ":" + CRLF + cMsgErro	//  "Erro na parcela "
	JurMsgErro(cMsg)
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J096EdtNT1()
Verifica se Tipo Hono È Parcelas Autom·ticas, se Sim habilita EdiÁ„o do Grid NT1

@author Tiago Martins
@since 18/10/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096EdtNT1()
Local oModel     := FwModelActive()
Local oModelNT1  := oModel:GetModel('NT1DETAIL')
Local oStructNT1 := oModelNT1:GetStruct()
Local cTpHon     := oModel:GetValue('NT0MASTER', 'NT0_CTPHON')

oStructNT1:setProperty("*", MODEL_FIELD_WHEN, {|| .F.}) //Bloqueia todas colunas

oStructNT1:setProperty("NT1_CCONTR", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
oStructNT1:setProperty("NT1_CTPFTU", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
oStructNT1:setProperty("NT1_DTPFTU", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
oStructNT1:setProperty("NT1_DATAIN", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
oStructNT1:setProperty("NT1_DATAFI", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
oStructNT1:setProperty("NT1_DATAVE", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
oStructNT1:setProperty("NT1_DESCRI", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })

If !J96TPHPAut()//verifica se È Parc. Autom·tica
	oStructNT1:setProperty("NT1_VALORB", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
	oStructNT1:setProperty("NT1_VALORA", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" }) //Se desabilitar pelo When n„o poder· gatilhar.
	oModelNT1:SetNoUpdateLine(.F.)
Else
	oModelNT1:SetNoUpdateLine(.F.)
EndIF

J96AltParc() //Habilita alteraÁ„o manual da parcela de fixo.

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J096ArmzNT0()
Armazena dados da tela Cond Faturamento NT0 em Array 

@author Tiago Martins
@since 04/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096ArmzNT0()
Local cCTPHON   := FwFldGet( 'NT0_CTPHON' )
Local nAt       := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotaoAtv} )
Local aCpoGrd   := {}
Local nI        := 0

For nI := 1 to Len(aCpoBotoes[nAt][CONFIG])
	If aCpoBotoes[nAt][CONFIG][nI][VISIV]
		aAdd( aCpoGrd, {aCpoBotoes[nAt][CONFIG][nI][CAMPO], FwFldGet( aCpoBotoes[nAt][CONFIG][nI][CAMPO] ) } ) //[CampoNT0, Valor]
	EndIf
Next

Return aCpoGrd


//-------------------------------------------------------------------
/*/{Protheus.doc} J096VldVlr()
Valida os Valores do NT1 para confirmar se houve alteraÁ„o do Grid NT1

@Return lRet		Se .T. È que houve alteraÁ„o no campo NT0 da Cond. Faturamento 

@author Tiago Martins
@since 04/11/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J096VldVlr() 
Local lRet      := .F.
Local cCTPHON   := FwFldGet( 'NT0_CTPHON' )
Local nAt       := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotaoAtv} )
Local aCpoGrd   := {}
Local nI        := 0
Local nA        := 0

For nI := 1 to Len(aCpoBotoes[nAt][CONFIG])
	If aCpoBotoes[nAt][CONFIG][nI][VISIV]
		For nA:=1 to Len(aArmzNT0)
			If aCpoBotoes[nAt][CONFIG][nI][CAMPO] ==  aArmzNT0[nA][1];
					.And. FwFldGet( aCpoBotoes[nAt][CONFIG][nI][CAMPO] ) != aArmzNT0[nA][2] //Campara os Campos & os Valores
				lRet = .T.
				Exit
			EndIf
		Next
		If lRet
			Exit
		EndIf
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VlDtNT1()
Valida as Datas do NT1 para confirmar se houve alteraÁ„o do Grid NT1

@Return lRet		Se .T. È que houve alteraÁ„o no campo NT0 da Cond. Faturamento 

@author Tiago Martins
@since 04/11/2011
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J096VlDtNT1()
Local lRet		:= .T.
Local nI		:= 0     
Local oModel	:= FwModelActive()
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local nQtdLine	:= oModelNT1:GetQtdLine()
 
	For nI:= 1 to nQtdLine
		oModelNT1:GoLine( nI )
		If !oModelNT1:IsDeleted()
			lRet:= J096VldNT1() //Verifica se os campos ObrigatÛrios na NT1 est„o preenchidos de acordo com Tipo Honor·rio
			If !lRet
				Exit
			EndIf
		EndIf
	Next
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J096DesCs()
Aplica o desconto nos casos do contrato

@Return lRet	.T. se  efetuado as alteraÁıes nos casos do contrato 

@author Luciano Pereira dos Santos
@since 21/12/2011
@version 1.0
/*/
//------------------------------------------------------------------- 

Static Function J096DesCs(oModel,aNUT)
Local lRet			:= .T.
Local aArea    		:= GetArea()
Local oModelNT0 	:= oModel:GetModel('NT0MASTER')
Local nDesPad		:= oModelNT0:getValue("NT0_DESPAD")
Local oModelNUT 	:= oModel:GetModel('NUTDETAIL')
Local nLine 		:= oModelNUT:nLine
Local nQtdNUT   	:= oModelNUT:GetQtdLine()
Local cClient		:= ""
Local cLoja			:= ""
Local cCaso			:= ""
Local nI			:= 0
Local cMemoCab      := (STR0146 + CRLF+CRLF) //"O desconto n„o pode ser alterado no(s) caso(s): "
Local cMemoErr      := ""

Default aNUT		:= {}

If len(aNUT) == 0
	For nI := 1 To nQtdNUT
		If !oModelNUT:IsDeleted(nI) .and. !Empty(oModelNUT:getValue("NUT_CCASO", nI ))
			cClient	:= oModelNUT:getValue("NUT_CCLIEN", nI )
			cLoja	:= oModelNUT:getValue("NUT_CLOJA", nI )
			cCaso	:= oModelNUT:getValue("NUT_CCASO", nI )
			
			cMemoErr += J096GrDCas(cClient, cLoja, cCaso, nDesPad, .F.)
		EndIf
	Next nI
	
Else
	For nI := 1 To len(aNUT)
		If !oModelNUT:IsDeleted(aNUT[nI])
			cClient	:= oModelNUT:getValue("NUT_CCLIEN", aNUT[nI] )
			cLoja	:= oModelNUT:getValue("NUT_CLOJA", aNUT[nI] )
			cCaso	:= oModelNUT:getValue("NUT_CCASO", aNUT[nI] )
			
			cMemoErr += J096GrDCas(cClient, cLoja, cCaso, nDesPad, .F.)
		EndIf
	Next nI
	
EndIf


oModelNUT:GoLine(nLine)

RestArea( aArea )

If !Empty(cMemoErr)
	JurErrLog(cMemoCab+cMemoErr,STR0146) //"AlteraÁ„o de desconto"
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA096VLIM()
ValidaÁ„o do valor limite   

@Return lRet	.T. se  o valor e maior ou igual ao valor faturado

@author Luciano Pereira dos Santos
@since 30/01/2012
@version 1.0
/*/
//------------------------------------------------------------------- 

Function JA096VLIM()
Local lRet		:= .T.

If IsInCallStack( 'JURA096' )
	If (JA096SDLIM() < 0 ) 
		JurMsgErro(STR0138) //"O Valor Limite do contrato n„o pode ser menor que a soma do saldo inicial mais os valores j· faturados!"
		lRet := .F.
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J096NVENUT
Consulta padr„o de casos do contrato filtrando pelo cliente, loja ou
grupo do contrato

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@author Juliana Iwayama Velho
@since 27/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096NVENUT()
Local aArea     := GetArea()   
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seq¸Íncia da numeraÁ„o do caso (1 - Por cliente / 2 - Independente)
Local lRet     := .F.
Local aSearch := {/*{'NVE_CCLIEN',1},*/{'NVE_NUMCAS',3},{'NVE_TITULO',4}} //Campos para pesquisa e indice 
Local aCampos := {'NVE_NUMCAS','NVE_TITULO'}  //Campos de colunas   
Local aFiltro := {}           

J70SetVar( "_J96GrpCli", FwFldGet("NT0_CGRPCL") )
J70SetVar( "_J96CodCli", FwFldGet("NT0_CCLIEN") )
J70SetVar( "_J96LojCli", FwFldGet("NT0_CLOJA")  )

/* Filtro
[1] CondiÁ„o para adicionar o filtro ou n„o
[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
[3] Titulo do filtro
[4] Comando
[5] Tabela para filtro relacional (apenas para comando SQL)
*/
aAdd( aFiltro, {cNumClien == "1" .And. !Empty(FwFldGet('NUT_CCLIEN')) .And. !Empty(FwFldGet('NUT_CLOJA')), 'A', STR0140,;
	 "NVE_CCLIEN == '"+ FwFldGet('NUT_CCLIEN') +"' .AND. NVE_LCLIEN == '" + FwFldGet('NUT_CLOJA') + "' .AND. NVE_COBRAV == '1'"} )
	 
	 
aAdd( aFiltro, {cNumClien == "2" .And. !Empty(FwFldGet('NT0_CGRPCL')), 'A', STR0142, "NVE_COBRAV == '1'"} )   
//aAdd( aFiltro, {cNumClien == "2" .And. !Empty(FwFldGet('NT0_CGRPCL')), 'S', STR0141, "A1_GRPVEN = '"+ FwFldGet('NT0_CGRPCL') +"'", 'SA1'} )


RestArea(aArea)

If JurF3Tab( aSearch, 'NVE', aFiltro, aCampos, 'JURA070', STR0179 ) 
	lRet:= .T.
EndIf
                                               
Return lRet 
             
//-------------------------------------------------------------------
/*/{Protheus.doc} J096VerCli
Verifica se o campo de cliente do contrato est· preenchido para habilitar
campos de casos

@author Juliana Iwayama Vrlho
@since 01/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096VerCli()
Local lRet   := .T.
Local oModel := FwModelActive()

	If IsInCallStack('JURA096')
		If lRet .And. (oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4)
			 If Empty(FwFldGet("NT0_CCLIEN")) .Or. Empty(FwFldGet("NT0_CLOJA"))
				lRet := .F.	
			EndIf    
		Endif	
	EndIf		   	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096RetRecno
Retorna o Recno para que seja feita a rotina de anexos

@author Jorge Luis Branco Martins Junior
@since 22/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096RetRecno(cCod)
//Local aArea := GetArea()

JURGETDADOS('NT0',1,XFILIAL('NT0')+FwfldGet(cCod),'NT0_COD')
/*	
	Alert( NT0->(Recno()) )
	Alert( FwfldGet(cCod) )	
	dbSelectArea("NT0")
	NT0->(dbSetOrder(1))
	If NT0->(dbSeek(cCod))
		Alert( NT0->(Recno()) )	
		JURANEXDOC("NT0","NT0MASTER","","NT0_COD")
	EndIf

	RestArea(aArea)
*/
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} J096CHon()
Verifica de o contrato cobra honorarios

@Return lRet	.T. se o tipo de honorarios cobrar hora

@author Luciano Pereira dos Santos
@since 28/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096CHon()
Local lRet		:= .T.
Local aArea 	:= GetArea()
Local cTipHon	:= FwFldGet('NT0_CTPHON')

If !Empty(cTipHon)
	NRA->( dbSetOrder( 1 ) )
	NRA->( dbSeek( xFilial('NRA') + cTipHon ) )
	lRet := NRA->NRA_COBRAH == '1'
EndIF

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096CPYCnt(oModel)
Rotina para guardar as informaÁıes dos campos do contrato"

@Params  oModel  Modelo de dados 

@Return Nil

@author Luciano Pereira dos Santos
@since 28/02/2012
@version 1.0
/*/
//------------------------------------------------------------------- 

Static Function J096CPYCnt( oModel )
Local aSaveLines  := FWSaveRows(  )
Local oModelNT0   := oModel:GetModel("NT0MASTER")
Local aStrucNT0   := oModelNT0:oFormModelStruct:GetFields()	
Local nI		  := 0
Local aArea 	  := GetArea()
	
_aCnt096 := {} //prevate da rotina JURA096

For nI := 1 to Len(aStrucNT0)
	aadd(_aCnt096, { aStrucNT0[nI][MODEL_FIELD_IDFIELD], oModelNT0:GetValue(aStrucNT0[nI][MODEL_FIELD_IDFIELD]) } )
Next nI

FWRestRows( aSaveLines )

RestArea( aArea )

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J096CntVl()
Retorna o valor do campo guardado no array de _aCnt096 

@author Luciano Pereira dos Santos
@since 29/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096CntVl(cCampo)
Local aSaveLines := FWSaveRows()
Local oModel     := FwModelActive()
Local oModelNT0  := oModel:GetModel("NT0MASTER")
Local nPos   	 := 0
Local uValor 	 := nil

If oModel:GetOperation() != OP_INCLUIR
	nPos := aScan( _aCnt096, { |x| x[ 1] == cCampo} )
	uValor := _aCnt096[nPos][2]
Else
	uValor := oModelNT0:getValue(cCampo)
EndIf

FWRestRows( aSaveLines )

Return uValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J096GrDCas()
Grava o valor do desconto na tabela de casos 

@author Luciano Pereira dos Santos
@since 29/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096GrDCas(cClient, cLoja, cCaso, nDesPad, lNewCaso)
Local cRet	   := ""
Local lRet	   := .T.
Local aArea    := GetArea()
Local lGravDif := .T.
Local lGravIgl := .T.

Default lNewCaso := .F.

NVE->( dbSetOrder( 1 ) ) //NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
If NVE->( dbSeek( xFilial('NVE') + cClient + cLoja + cCaso ) )

lGravDif := (NVE->NVE_DESPAD != J096CntVl("NT0_DESPAD")) .and. (NVE->NVE_DESPAD != nDesPad)
lGravIgl := (NVE->NVE_DESPAD == J096CntVl("NT0_DESPAD")) .and. (NVE->NVE_DESPAD != nDesPad) .Or. lNewCaso

	If lGravDif .and. lNewCaso // se o desconto for diferente e for um casso novo 
		If MsgYesNo(STR0060 + (NVE->NVE_NUMCAS) + STR0143 + Transform(NVE->NVE_DESPAD,"@E 999.99999999")  + STR0144) //'O caso ' ## " esta com o desconto de " ## ". Deseja substituir o desconto?"
			RecLock("NVE",.F.)
			NVE->NVE_DESPAD := nDesPad
			NVE->(MsUnlock())
			NVE->(DbCommit())
			//Grava na fila de sincronizaÁ„o a alteraÁ„o
			If lJ170GRAVA
				J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
			EndIf
		EndIf
	ElseIf lGravIgl  //se for um desconto igual ao do contrato replica a alteraÁ„o
		RecLock("NVE",.F.)
		NVE->NVE_DESPAD := nDesPad
		NVE->(MsUnlock())
		NVE->(DbCommit())
		//Grava na fila de sincronizaÁ„o a alteraÁ„o
		If lJ170GRAVA
			J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
		EndIf
	EndIf
	//	J070DescPF(cClient,cLoja,cCaso,nDesPad)	// comentado para nao alterar a pre-fatura
Else
	lRet := .F.
EndIf

If !lRet
	cRet +=( STR0147 + cClient	  				)+ CRLF //"Cliente : "
	cRet +=( STR0148 + cLoja 	  				)+ CRLF //"Loja ...: "
	cRet +=( STR0149 + cCaso      				)+ CRLF //"Caso ...: "
	cRet +=( Replicate('-',LEN(STR0146))    	)+ CRLF+CRLF  //"O desconto n„o pÙde ser alterado no(s) caso(s): "
EndIf

RestArea( aArea )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldDsc()
Grava o valor do desconto no caso (validaÁ„o do campo NUT_CCASO) 

@author Luciano Pereira dos Santos
@since 29/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VldDsc()
Local lRet 	  := .T.
Local cClient := ''
Local cLoja   := ''
Local cCaso   := ''
Local nDesPad := 0
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seq¸Íncia da numeraÁ„o do caso (1 - Por cliente / 2 - Independente)
Local aCliLoj	:= {}
Local cRet	    := ''

If IsInCallStack("JURA096")

	cCaso := FwFldGet("NUT_CCASO")
	
	If cNumClien == "1"
		cClient := FwFldGet("NUT_CCLIEN")
		cLoja   := FwFldGet("NUT_CLOJA")
	ElseIf cNumClien == "2"
		aCliLoj := JCasoAtual(cCaso)
		If !Empty(aCliLoj)
			cClient := aCliLoj[1][1]
			cLoja   := aCliLoj[1][2]
		EndIf
	EndIf
	
	If !Empty(cClient) .And. !Empty(cLoja) .And. !Empty(cCaso)
		nDesPad := FwFldGet("NT0_DESPAD")
		cRet := J096GrDCas(cClient, cLoja, cCaso, nDesPad, .T.)
		J96DtRef()
		If !Empty(cRet)
			ApMsgInfo(cRet)
		EndIf
	Else
		cRet := RetTitle("NUT_CCLIEN") +", "+ RetTitle("NUT_CLOJA") + STR0191 + RetTitle("NUT_CCASO") //" e "

		lRet := .F.
		JurMsgErro(I18N(STR0190, {Iif(cNumClien == "1", cRet, RetTitle("NUT_CCASO"))})) //#Informe #1.  
	EndIf
	
EndIf	
	 		
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96DtRef(oModel)
Rotina para sugest„o de preenchimento do campo NT0_DTREFI 
"Dt ReferÍncia inicial"
 
@author Luciano Pereira dos Santos
@since 20/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96DtRef()
Local lRet       := .T.
Local oModel     := FwModelActive()
Local aSaveLines := FWSaveRows()
Local oModelNT0  := oModel:GetModel("NT0MASTER")
Local oModelNUT  := oModel:GetModel('NUTDETAIL')
Local oModelNT1  := oModel:GetModel('NT1DETAIL')
Local nI         := 0
Local dDtRefIni  := oModelNT0:getValue("NT0_DTREFI")
Local dDtCaso    := Date()
Local dDtTroca   := Date()
Local nPos       := 0
Local cClient    := ""
Local cLoja      := ""
Local cCaso      := ""
 
IF JUR96TPFIX( oModelNT0:getValue("NT0_CTPHON") )

	For nI := 1 To oModelNUT:GetQtdLine()
		
		If !oModelNUT:IsDeleted(nI)
			cClient	:= oModelNUT:getValue("NUT_CCLIEN", nI)
			cLoja	:= oModelNUT:getValue("NUT_CLOJA",  nI)
			cCaso	:= oModelNUT:getValue("NUT_CCASO",  nI)
			
			dDtCaso := JURGETDADOS("NVE",1,xFilial('NVE')+cClient+cLoja+cCaso, "NVE_DTENTR" )
			
			If dDtCaso < dDtTroca
				dDtTroca := dDtCaso	
			EndIf 
			
		EndIf
	
	Next nI 
	
	nPos := aScan( _aCnt096, { |x| x[ 1] == "NT0_DTREFI"} )
	dDtRefIni := _aCnt096[nPos][2]

	If Empty(dDtRefIni) .and. !J96TemNT1(oModelNT1) 
		lRet := oModel:LoadValue("NT0MASTER","NT0_DTREFI", dDtTroca)
	EndIf

EndIf

FWRestRows( aSaveLines )
 
Return lRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} J96TemNT1()
Rotina que verifica se foram inseridos registros no model NT1 

@Params		oModelNT1 Modelo de dados da tabela NT1

@Returns    .T. se existem registros gravados
 
@author Luciano Pereira dos Santos
@since 20/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96TemNT1(oModelNT1)
Local lRet	:= .F.
Local nLine	:= 0
Local nI	:= 0	

For nI := 1 To oModelNT1:GetQtdLine()
	If !oModelNT1:IsDeleted(nI) .and. !Empty(oModelNT1:getValue("NT1_DATAIN", nI))
		nLine++
	EndIf
Next nI

If nLine > 0
	lRet := .T.
EndIf

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} J96AltCtr
Verifica alteracao dos campos que afetam a geracao das pre-faturas

@author Daniel Magalhaes
@since 24/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96AltCtr(oModel)
Local aArea   := GetArea()
Local aAux    := {}
Local cCpos   := "NT0_CMOE,NT0_CIDIO,NT0_CTPHON,NT0_DESPES,NT0_SERTAB,NT0_DESPAD,NT0_ENCH,NT0_ENCD,NT0_ENCT"
Local cGrids  := "NUTDETAIL,NTJDETAIL,NTKDETAIL,NXPDETAIL"
Local nFor    := 0
Local nQtdMdl := 0
Local lRet    := .F.
Local oMdlAux

aAux := StrTokArr(cCpos,",")

For nFor := 1 To Len(aAux)
	
	If lRet := oModel:IsFieldUpdated( "NT0MASTER", aAux[nFor] )
		Exit
	EndIf
	
Next nFor

If !lRet
	aAux := StrTokArr(cGrids,",")
	
	For nFor := 1 To Len(aAux)
		oMdlAux := oModel:GetModel(aAux[nFor])
		
		nQtdMdl := oMdlAux:GetQtdLine()
		
		If lRet := ( Len(oMdlAux:GetLinesChanged()) > 0 )
			Exit
		EndIf
		
	Next nFor
	
EndIf


RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096VE
Valida se na exclus„o de uma parcela de fixo n„o exista registro de faturamento vinculado

@author Jacques Alves Xavier
@since 24/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096VE(oModel)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNWE  := NWE->( GetArea() )
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local cMoeda
Local cSimbolo
Local oStrucNT1 := oModel:GetStruct()
Local nValBas

NWE->( dbSetOrder(1) )
NWE->( dbSeek(xFilial("NWE")+FwFldGet("NT1_SEQUEN") ))

While !NWE->( EOF() ) .And. xFilial("NWE")+NWE->NWE_CFIXO == xFilial("NT1")+FwFldGet("NT1_SEQUEN")
	
	If NWE->NWE_SITUAC == "2" .Or. NWE->NWE_SITUAC == "3"
		lRet := .F.
		JurMsgErro(STR0158) // "A Parcela n„o pode ser excluÌda, pois existe faturamento/wo."
		Exit
	EndIf
	
	NWE->( dbSkip() )
	
EndDo
RestArea(aAreaNWE)

// Validar e carregar automaticamente no grid a moeda e o simbolo.

If oModelNT1:getValue("NT1DETAIL", "NT1_SITUAC")=="1"
	cMoeda := oModelNT0:GetValue("NT0MASTER","NT0_CMOEF")
	cSimbolo := JurGetDados("CTO",1, xFilial("CTO") + cMoeda , "CTO_SIMB" )
	nValBas  := oModelNT0:GetValue("NT0MASTER","NT0_VLRBAS")
	
	If !Empty(cMoeda)
		If Empty(oModelNT1:GetValue("NT1DETAIL","NT1_CMOEDA"))  // Alterar a moeda apenas se estiver vazia.
			oModelNT1:LoadValue("NT1DETAIL", "NT1_CMOEDA",cMoeda )
			oModelNT1:LoadValue("NT1DETAIL", "NT1_DMOEDA",cSimbolo)
		EndIf
	EndIf
	
	If !Empty(nValBas) .And. Empty(oModelNT0:GetValue("NT1DETAIL","NT1_VALORB"))
		oModelNT1:LoadValue("NT1DETAIL", "NT1_VALORB",nValBas )
	EndIf
	oStrucNT1:SetProperty( '*' , MODEL_FIELD_WHEN, {|| .T.} )  // Habilita a ediÁ„o dos campos, caso tenham sido bloqueados e a parcela n„o estiver concluida.
Else
	oStrucNT1:SetProperty( '*' , MODEL_FIELD_WHEN, {|| .F.} ) // N„o permitir a alteraÁ„o de campos quando uma parcela estiver liquidada.
EndIf

J96AltParc() //Habilita alteraÁ„o manual da parcela de fixo.

If lRet
	lRet := J96VerPreFat()
EndIf
If !lRet
	JurMsgErro(STR0195) // "OperaÁ„o de AlteraÁ„o/Exclus„o cancelada!"
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096DESC
Retorna as descriÁıes para os campos virtuais utilizados na rotina

@author Cristina Cintra Santos
@since 29/08/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096DESC( cCampo )                                           
Local oModel := FwModelActive()
Local cRet   := ""

	Do Case
		Case  "NTK_DTPDSP" $ cCampo 
			cRet :=  JurGetDados("NRH",1,XFILIAL("NRH")+oModel:GetValue("NTKDETAIL","NTK_CTPDSP"),"NRH_DESC")
		
		Case "NXP_DIDIO2" $ cCampo
			cRet :=  JurGetDados("NR1",1,XFILIAL("NR1")+oModel:GetValue("NXPDETAIL","NXP_CIDIO2"),"NR1_DESC")

		Case "NXP_DCARTA" $ cCampo
			cRet :=  JurGetDados("NRG",1,XFILIAL("NRG")+oModel:GetValue("NXPDETAIL","NXP_CCARTA"),"NRG_DESC")

 		Case "NXP_DIDIO" $ cCampo
			cRet :=  JurGetDados("NR1",1,XFILIAL("NR1")+oModel:GetValue("NXPDETAIL","NXP_CIDIO"),"NR1_DESC")

 		Case "NXP_DRELAT" $ cCampo
			cRet :=  JurGetDados("NRJ",1,XFILIAL("NRJ")+oModel:GetValue("NXPDETAIL","NXP_CRELAT"),"NRJ_DESC")

 		Case "NXP_DMOE" $ cCampo
			cRet :=  JurGetDados("CTO",1,XFILIAL("CTO")+oModel:GetValue("NXPDETAIL","NXP_CMOE"),"CTO_SIMB")

 		Case "NXP_DAGENC" $ cCampo
			cRet :=  JurGetDados("SA6",1,XFILIAL("SA6")+oModel:GetValue("NXPDETAIL","NXP_CBANCO")+oModel:GetValue("NXPDETAIL","NXP_CAGENC")+oModel:GetValue("NXPDETAIL","NXP_CCONTA"),"A6_NOMEAGE")

 		Case "NXP_DBANCO" $ cCampo
			cRet :=  JurGetDados("SA6",1,XFILIAL("SA6")+oModel:GetValue("NXPDETAIL","NXP_CBANCO")+oModel:GetValue("NXPDETAIL","NXP_CAGENC")+oModel:GetValue("NXPDETAIL","NXP_CCONTA"),"A6_NOME")

 		Case "NXP_DCDPGT" $ cCampo
			cRet :=  JurGetDados("SE4",1,XFILIAL("SE4")+oModel:GetValue("NXPDETAIL","NXP_CCDPGT"),"E4_DESCRI")

 		Case "NXP_DCONT" $ cCampo
			cRet :=  JurGetDados("SU5",1,XFILIAL("SU5")+oModel:GetValue("NXPDETAIL","NXP_CCONT"),"U5_CONTAT")

 		Case "NXP_DCLIPG" $ cCampo
			cRet :=  JurGetDados("SA1",1,XFILIAL("SA1")+oModel:GetValue("NXPDETAIL","NXP_CLIPG")+oModel:GetValue("NXPDETAIL","NXP_LOJAPG"),"A1_NOME")
		
		Case  "NVN_DCONT" $ cCampo 
			cRet :=  JurGetDados("SU5",1,XFILIAL("SU5")+oModel:GetValue("NVNDETAIL","NVN_CCONT"),"U5_CONTAT")

		Case  "NT5_DIDIOM" $ cCampo 
			cRet :=  JurGetDados("NR1",1,XFILIAL("NR1")+oModel:GetValue("NT5DETAIL","NT5_CIDIOM"),"NR1_DESC")

		Case  "NTJ_DTPATV" $ cCampo 
			cRet :=  JurGetDados("NRC",1,XFILIAL("NRC")+oModel:GetValue("NTJDETAIL","NTJ_CTPATV"),"NRC_DESC")		
		
		Otherwise
			cRet :=  ""
	EndCase


Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096GrvMoeda
Gravar nos campos moedas da grid da tela de condiÁ„o de pagamento do contrato, 
as moedas informadas na capa das condiÁıes de pagamenteo.

@author Julio de Paula Paz
@since 10/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096GrvMoeda() 
Local lRet := .T.
Local oModel    := FwModelActive()
Local oModelNT0
Local oModelNT1
Local cMoeda
Local cSimbolo
Local nI
Local nLineGrid
Local lUpdateGrid
Local nValBas

Begin Sequence
	If !IsInCallStack( 'JURA096' )
		Break
	EndIf
	
	oModelNT0 := oModel:GetModel('NT0MASTER')
	oModelNT1 := oModel:GetModel('NT1DETAIL')
	lUpdateGrid := oModelNT1:lUpdateline
	
	cMoeda := oModelNT0:GetValue("NT0_CMOEF")
	nValBas := oModelNT0:GetValue("NT0_VLRBAS")
	
	If ! Empty(cMoeda) .Or. !Empty(nValBas)
		If ! Empty(cMoeda)
			cSimbolo := JurGetDados("CTO",1, xFilial("CTO") + cMoeda , "CTO_SIMB" )
		EndIf
		nLineGrid := oModelNT1:GetLine()
		oModelNT1:goLine(1)
		
		For nI := 1 To oModelNT1:GetQtdLine()
			oModelNT1:goLine(nI)
			If !oModelNT1:isDeleted() .And. oModelNT1:getValue("NT1_SITUAC")=="1" .And. oModelNT1:lUpdateline
				oModelNT1:lUpdateline := .T.
				
				If ! Empty(cMoeda) .And. Empty(oModelNT1:getValue("NT1_CMOEDA")) //Empty(oModelNT1:getValue("NT1_CPREFT"))
					oModelNT1:LoadValue("NT1_CMOEDA",cMoeda )
					oModelNT1:LoadValue("NT1_DMOEDA",cSimbolo )
				EndIf
				
				If ! Empty(nValBas).And. Empty(oModelNT1:getValue("NT1_VALORB"))
					oModelNT1:LoadValue("NT1_VALORB",nValBas)
				EndIf
				
				oModelNT1:lUpdateline := lUpdateGrid
			EndIf
		Next
		
		oModelNT1:Goline(nLineGrid)
		
	EndIf
	
End Sequence

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldTpVl
ValidaÁ„o do campo ìTipo Valorî (NTR_TPVL) do cadastro de Faixa de
Faturamento.

@author Cristina Cintra Santos
@since 03/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VldTpVl()
Local lRet     := .T.
Local cTpHon   := FwFldGet('NT0_CTPHON')
Local oModel   := FWModelActive()

	If !Empty(FwFldGet("NT0_CALFX")) .Or. (JUR96TPFIX(cTpHon) .And. JUR96FAIXA(cTpHon))
		If FwFldGet("NT0_CALFX") == '1' .And. ( FwFldGet("NTR_TPVL") == '2' .Or. FwFldGet("NTR_TPVL") == '4'  )
			lRet := .F.
			JurMsgErro(STR0165) //Quando utilizado o C·lculo de Faixa 'Valor' sÛ ser„o permitidos os Tipos 1=Valor Fixo e 3=% a Cobrar. Corrija o campo 'Calc Faixa' ou escolha outra opÁ„o no 'Tipo Valor'. 
		ElseIf FwFldGet("NT0_CALFX") == '2' .And. ( FwFldGet("NTR_TPVL") == '2' )
			lRet := .F.
			JurMsgErro(STR0166) //Quando utilizado o C·lculo de Faixa 'Hora' sÛ ser„o permitidos os Tipos 1=Valor Fixo, 3=% a Cobrar e 4=Tab Honor·rios. Corrija o campo 'Calc Faixa' ou escolha outra opÁ„o no 'Tipo Valor'.
		ElseIf (JUR96TPFIX(cTpHon) .And. JUR96FAIXA(cTpHon)) .And. ( FwFldGet("NTR_TPVL") == '3' .Or. FwFldGet("NTR_TPVL") == '4'  ) 
			lRet := .F.
			JurMsgErro(STR0167) //Quando utilizado o tipo de Faixa 'Quantidade de Casos' sÛ ser„o permitidos os Tipos 1=Valor Fixo e 2=Valor Unit·rio.
		EndIf	
	Else
		lRet := .F.
		JurMsgErro(STR0168) //"Preencha o campo de C·lculo de Faixa antes de preencher o Tipo de Valor."
	EndIf

	//Efetua a limpeza dos campos de tabela de honor·rios / valor util de faixas, de acordo com o conte˙do do Tipo de Valor
	If lRet .And. !Empty(FwFldGet("NTR_TPVL")) 
		If FwFldGet("NTR_TPVL") <> '4' .And. !Empty(FwFldGet("NTR_CTABH"))
			oModel:ClearField("NTRDETAIL","NTR_CTABH")
			oModel:ClearField("NTRDETAIL","NTR_DTABH")
		EndIf
		
		If FwFldGet("NTR_TPVL") == '4' .And. !Empty(FwFldGet("NTR_VALOR"))
			oModel:ClearField("NTRDETAIL","NTR_VALOR")
		EndIf
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldCalFx
ValidaÁ„o do campo ìCalc Faixaî (NT0_CALFX) do cadastro de Faixa de
Faturamento.

@author Cristina Cintra Santos
@since 11/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldCalFx()
Local lRet        := .T.
Local oModel      := FWModelActive()
Local oModelNTR   := oModel:GetModel('NTRDETAIL')

	If ( oModelNTR:GetQtdLine() > 1 .And. !oModelNTR:isDeleted() ) .Or. ( !JMdlNewLine(oModelNTR) .And. !Empty(FwFldGet("NTR_TPVL")) .And. !oModelNTR:isDeleted() )
		lRet := .F.
		JurMsgErro(STR0169) //"SÛ È possÌvel alterar o C·lculo da Faixa quando n„o houverem registros na grid de Faixas de Valores."
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96AltParc
Rotina para permitir a alteraÁ„o do grid de parcelas de fixo de
forma manual quando no tipo de honor·rios, a parcela n„o for autom·tica
e a cobranÁa de honor·rios n„o estiver encerrada.

@Return	lRet	.T. quando permite inclus„o/alteraÁ„o manual est· permitida.

@author Luciano Pereira dos Santos
@since 21/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96AltParc()
Local aArea     := GetArea()
Local lRet      := .T. 
Local oModel    := FwModelActive()
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local lParcAut  := .F.
Local lEncHon   := .F.

//Verifica se a cobranca honorarios est· encerrada no contrato
lEncHon := oModelNT0:GetValue('NT0_ENCH') == '1'

//Verifica se o tipo de honorario È parcela automatica
lParcAut  := JurGetDados("NRA", 1, xFilial("NRA") + oModelNT0:GetValue('NT0_CTPHON'), "NRA_PARCAT" ) == '1'

If lParcAut .Or. lEncHon
	oModelNT1:SetNoDeleteLine(.T.)
	oModelNT1:SetNoInsertLine(.T.)
	lRet := .F.
Else
	oModelNT1:SetNoDeleteLine(.F.)
	oModelNT1:SetNoInsertLine(.F.)
	lRet := .T.
EndIf

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96VerPreFat
Esta funÁ„o refere-se ao Requisito 003232 - Roadmap 2014  e tem por 
objetivo validar e definir tratamentos para a alteraÁ„o das parcelas 
das condiÁıes de faturamento, com base na situaÁ„o de uma prÈ-fatura,
caso exista. 

@author Julio de Paula Paz
@since 26/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VerPreFat()
Local lRet      := .T.
Local aOrd      := SaveOrd({"NX0"})
Local oModel    := FwModelActive()
Local cPreFat   := ""
Local cParcela  := ""
Local cSituacao := ""
Local oModelNWE := Nil
Local nI        := 0
Local cSequenc  := ""
Local nLine     := 0

Begin Sequence
	NX0->(DbSetOrder(1)) // NX0_FILIAL+NX0_COD+NX0_SITUAC
	
	cPreFat := oModel:GetValue('NT1DETAIL', 'NT1_CPREFT')
	cParcela := oModel:GetValue('NT1DETAIL', 'NT1_PARC')
	cSequenc := oModel:GetValue('NT1DETAIL', 'NT1_SEQUEN')
	
	If !Empty(cPreFat) .And. NX0->(DbSeek(xFilial("NX0")+cPreFat))
		cSituacao := tabela( 'JS', NX0->NX0_SITUAC, .F. )
		
		If AllTrim(NX0->NX0_SITUAC) $ "2/3/D/E"
			If ApMsgYesNo(STR0180+ AllTrim(cParcela)+ STR0181 +cPreFat + STR0182+ AllTrim(cSituacao) + STR0183) // "A parcela '" ### "' est· vinculada a prÈ-fatura '" ### "' com a situaÁ„o '" ### "', ser· necess·rio cancelar para realizar a alteraÁ„o! Deseja continuar?"
				If JA202CANPF(NX0->NX0_COD)
					J202HIST('5', NX0->NX0_COD, JurUsuario(__CUSERID))	//Insere o HistÛrico na prÈ-fatura
				EndIf
			Else
				lRet := .F.
			EndIf
		ElseIf AllTrim(NX0->NX0_SITUAC) $ "4/5/6/7/9/A/B/C/F"
			ApMsgInfo(STR0180+ AllTrim(cParcela)+ STR0181 + cPreFat + STR0182 + AllTrim(cSituacao) + STR0184) // "A parcela '" ### "' est· vinculada a prÈ-fatura '" ### "' com a situaÁ„o '" ### "' e n„o poder· ser alterada!"
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		oModelNWE := oModel:Getmodel("NWEDETAIL")
		nLine := oModelNWE:GetLine()
		For nI := 1 To oModelNWE:Length()
			If oModelNWE:GetValue('NWE_CFIXO',nI) == cSequenc .And. oModelNWE:GetValue('NWE_PRECNF',nI) == cPreFat
				oModelNWE:Goline(nI)
				J096SetNo(oModelNWE,.F.)
				lRet := oModelNWE:LoadValue("NWE_CANC", "1")
				J096SetNo(oModelNWE,.T.)
			EndIf
		Next nI
		oModelNWE:Goline(nLine)
	EndIf
	
End Sequence

RestOrd(aOrd)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J96PICTPFX()
Verifica se o tipo de honor·rios È por faixa de faturamento usando 
Quantidade de Casos ou Hora/Valor. Quando se tratar de Quantidade de 
Casos, a picture dever· ser alterada para formato sem decimais.  
Usado no X3_PICTVAR dos campos NTR_VLINI e NTR_VLFIM.
Caso seja feita alteraÁ„o nas casas decimais, necess·rio ajustar a 
funÁ„o JVldPerFx.

@Return cRet	 		M·scara para os campos NTR_VLINI e NTR_VLFIM

@author Cristina Cintra Santos
@since 26/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96PICTPFX()
Local cRet := ''

If JUR96FAIXA() //Quantidade de Casos
	cRet := "@E 999,999,999,999"
Else
	cRet := "@E 999,999,999,999.99"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VldTpH
Executa a inclus„o do cadastro de Contrato apenas se existir algum tipo 
de honor·rio cadastrado, pois ele que determina quais campos ser„o 
mostrados no bot„o. Caso n„o exista tipo de honor·rios, propıe a carga 
inicial.
Sem esta verificaÁ„o, quando n„o h· tipo de honor·rios, os campos de Fixo, 
Faixa e Limite s„o exibidos na tela principal.

@param nOpc   OpÁ„o de execuÁ„o da view

@author Cristina Cintra santos
@since 06/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096VldTpH(nOpc)
Local aArea     := GetArea()
Local aAreaNTH  := NTH->( GetArea() )

Default nOpc := 3

NTH->(DbSetOrder(1)) // NTH_FILIAL+NTH_CTPHON+NTH_CAMPO
If NTH->(DbSeek(xFilial("NTH")))
	FWExecView( STR0003, 'JURA096', 3,, { || .T. } )
Else
	ApMsgInfo(STR0204) //"N„o existem tipos de honor·rios cadastrados, desta forma, n„o È permitida a manipulaÁ„o de contratos. Efetue a carga inicial."
EndIf

NTH->(RestArea( aAreaNTH ))
RestArea( aArea )

Return NIL



//-------------------------------------------------------------------
/*/{Protheus.doc} J096ObrigOk
Rotina para verificar se todos os campos obrigatorios do modelo MASTER foram
preenchidos antes de abrir a mini view do contrato.

@param oModel     Modelo da dados da tela de contrato
@param aCpoView   Array com os campos da miniViwe
@param cButon     DescriÁ„o do Bot„o da Mini View

@author Luciano Pereira dos Santos
@since 02/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096ObrigOk(oModel, aCpoView, cButon )
Local lRet      := .T.
Local aArea     := GetArea()
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local aCampos   := {}
Local nI        := 0
Local cCampo    := ''

aCampos  := JurCpoObrig("NT0")

For nI := 1 to Len(aCampos)

	cCampo := Alltrim(aCampos[nI])
	
	If !Jur96Exibe( cCampo , aCpoView ) //Se o campo for obrigatÛrio e n„o est· na MiniView 

		If Empty( oModelNT0:GetValue(cCampo ) )
			lRet := .F.
			ApMsgStop(I18N(STR0205, {cButon, AVSX3(cCampo)[5] })) // "Antes de clicar em '#1', preencha a informaÁ„o do campo '#2'." 
			Exit
		EndIf

	EndIf
	
Next nI

RestArea( aArea )

Return lRet

