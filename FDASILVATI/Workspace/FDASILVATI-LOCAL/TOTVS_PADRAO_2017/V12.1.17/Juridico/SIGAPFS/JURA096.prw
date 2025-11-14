#INCLUDE 'JURA096.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FWMBROWSE.CH'

Static aCpoBotoes := NIL
Static aCpoInBot  := NIL
Static cUser      := ''
Static lCtrlMsg   := .T.
Static lCtlCndFat := .T.
Static aArmzNT0   := {}

Static _J70GrpCli
Static _J70CodCli
Static _J70LojCli
Static _aCnt096   := {}

// Vetor aCpoBotoes
Static CTPHON := 0
Static BOTAO  := 0
Static CONFIG := 0

// Posicao 3 tem os campo e atributos
Static CAMPO  := 0
Static INICIA := 0
Static VISIV  := 0
Static OBRIGA := 0

// Numero dos botoes da Tela
Static BOTAOCDF := 0
Static BOTAOFXA := 0

//-------------------------------------------------------------------
/*/{Protheus.doc} J096SetSta
Set de valores iniciais das variavéis Static
Essa função foi desenvolvida para ser chamado na criação do modelo,
assim os valores definidos aqui ficam no modelo quando é chamado por
um serviço (Rest, automação e etc...).
@author bruno.ritter
@since 02/06/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096SetSta()
aCpoBotoes := NIL
aCpoInBot  := NIL
cUser      := '1' //1 = Alterações do usuário, 2 = Alterações so sistema (para permitir manipulação de parcelas automáticas)
lCtrlMsg   := .T. //Controlar as mensagens STR0132 exibida na Condição de Faturamento.
lCtlCndFat := .T. //Para controlar o botão de "Parcelar" e o "Confirmar"
aArmzNT0   := {}

_aCnt096   := {} //salva os valores especificados na função J096CPYCnt()

// Vetor aCpoBotoes
CTPHON := 1
BOTAO  := 2
CONFIG := 3
// Posicao 3 tem os campo e atributos
CAMPO  := 1
INICIA := 2
VISIV  := 3
OBRIGA := 4
// Numero dos botoes da Tela
BOTAOCDF := 1
BOTAOFXA := 2

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA096
Contratos do Faturamento

@author David Gonçalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA096(cCliente, cLoja, cCaso)
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Private oBrowse  := Nil

Default cCliente := ''
Default cLoja    := ''
Default cCaso    := ''

INCLUI := .F.
ALTERA := .F.

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NT0" )
Iif(cLojaAuto == "1", JurBrwRev(oBrowse, "NT0", {"NT0_CLOJA"}), )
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
/*/{Protheus.doc} ViewDef()
View de dados de Contratos do Faturamento

@author David Gonçalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      := Nil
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
Local oStructOH5 := Nil
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local lSiscoserv := SuperGetMv( "MV_JSISSRV" , .F. , .T. ,  ) //Indica se existe integração entre o SIGAPFS e o Siscoserv
Local nAt        := 0
Local aAux       := {}
Local cParam     := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))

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

If SuperGetMV("MV_JFSINC",.F.,'2') == '2' .And. ( NT0->(ColumnPos( "NT0_CASMAE" )) > 0 .And. NT0->(ColumnPos( "NT0_CCLICM" )) > 0 )
    oStruct:RemoveField( 'NT0_CASMAE' )
    oStruct:RemoveField( 'NT0_CCLICM' )
    oStruct:RemoveField( 'NT0_CLOJCM' )
    oStruct:RemoveField( 'NT0_CCASCM' )
EndIf

If (cLojaAuto == "1")
	oStruct:RemoveField( "NT0_CLOJA" )
	oStructNUT:RemoveField( "NUT_CLOJA" )
	If NT0->(ColumnPos( "NT0_CLOJCM" )) > 0
		oStruct:RemoveField( 'NT0_CLOJCM' )
	EndIf
EndIf

oStructNUT:RemoveField( 'NUT_CCONTR' )
oStructNUT:RemoveField( 'NUT_DCONTR' )
oStructNUT:RemoveField( 'NUT_CPART1' )

oStructNTK:RemoveField( 'NTK_CCONTR' )
oStructNTK:RemoveField( 'NTK_DCONTR' )

oStructNTJ:RemoveField( 'NTJ_CCONTR' )
oStructNTJ:RemoveField( 'NTJ_DCONTR' )

oStructNVN:RemoveField( 'NVN_CCONTR' )
oStructNVN:RemoveField( 'NVN_CFATAD' )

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

If lSiscoserv
	oStructOH5 := FWFormStruct( 2, 'OH5' )
	oStructOH5:RemoveField( "OH5_CJCONT" )
	oStructOH5:RemoveField( "OH5_CCONTR" )
	oStructOH5:RemoveField( "OH5_CLIPG"  )
	oStructOH5:RemoveField( "OH5_LOJAPG"  )
EndIf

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
If lSiscoserv
	oView:AddGrid(  'JURA096_GRIDOH5', oStructOH5, 'OH5DETAIL' )
EndIf

oView:CreateFolder('FOLDER_01')
oView:AddSheet('FOLDER_01', 'ABA_01', STR0007 ) //"Contratos do Faturamento"
oView:AddSheet('FOLDER_01', 'ABA_02', STR0008 ) //"Despesas não cobráveis"
oView:AddSheet('FOLDER_01', 'ABA_03', STR0009 ) //"Atividades não cobráveis"
oView:AddSheet('FOLDER_01', 'ABA_05', STR0081 ) //"Contratos Vinculados"
oView:AddSheet('FOLDER_01', 'ABA_06', STR0087 ) //"Título do Contrato por Idioma"
oView:AddSheet('FOLDER_01', 'ABA_07', STR0118 ) //"Pagadores do Contrato"

oView:CreateHorizontalBox('BOX_A01_F01',  50,,, 'FOLDER_01', 'ABA_01')
oView:CreateHorizontalBox('BOX_A01_F02',  50,,, 'FOLDER_01', 'ABA_01')
oView:CreateHorizontalBox('BOX_A02_F01', 100,,, 'FOLDER_01', 'ABA_02')
oView:CreateHorizontalBox('BOX_A03_F01', 100,,, 'FOLDER_01', 'ABA_03')
oView:CreateHorizontalBox('BOX_A05_F01', 100,,, 'FOLDER_01', 'ABA_05')
oView:CreateHorizontalBox('BOX_A06_F01', 100,,, 'FOLDER_01', 'ABA_06')
If lSiscoserv
	oView:CreateHorizontalBox('BOX_A07_F01',  34,,, 'FOLDER_01', 'ABA_07')
	oView:CreateHorizontalBox('BOX_A07_F02',  33,,, 'FOLDER_01', 'ABA_07')
	oView:CreateHorizontalBox('BOX_A07_F03',  33,,, 'FOLDER_01', 'ABA_07')
Else
	oView:CreateHorizontalBox('BOX_A07_F01',  50,,, 'FOLDER_01', 'ABA_07')
	oView:CreateHorizontalBox('BOX_A07_F02',  50,,, 'FOLDER_01', 'ABA_07')
EndIf

oView:CreateFolder('FOLDER_02','BOX_A01_F02')
oView:AddSheet('FOLDER_02','ABA_01_01', STR0012 )  //Contrato X Casos
oView:CreateHorizontalBox('BOX_A01_F02_01',100,,,'FOLDER_02','ABA_01_01')
oView:CreateHorizontalBox('BOX_A01_F02_02',100,,,'FOLDER_02','ABA_01_02')

oView:CreateFolder('FOLDER_03','BOX_A07_F02')
oView:AddSheet('FOLDER_03','ABA_07_01', STR0080 )  //"Encaminhamento de fatura"
oView:CreateHorizontalBox('BOX_A07_F02_01',100,,,'FOLDER_03','ABA_07_01')
oView:CreateHorizontalBox('BOX_A07_F02_02',100,,,'FOLDER_03','ABA_07_02')

If lSiscoserv
	oView:CreateFolder('FOLDER_04','BOX_A07_F03')
	oView:AddSheet('FOLDER_04','ABA_07_02', STR0215 )  //"SISCOSERV"
	oView:CreateHorizontalBox('BOX_A07_F03_01',100,,,'FOLDER_04','ABA_07_01')
	oView:CreateHorizontalBox('BOX_A07_F03_02',100,,,'FOLDER_04','ABA_07_02')
EndIf

oView:SetOwnerView( 'JURA096_VIEW'   , 'BOX_A01_F01' )
oView:SetOwnerView( 'JURA096_GRIDNUT', 'BOX_A01_F02_01' )
oView:SetOwnerView( 'JURA096_GRIDNTK', 'BOX_A02_F01' )
oView:SetOwnerView( 'JURA096_GRIDNTJ', 'BOX_A03_F01' )
oView:SetOwnerView( 'JURA096_GRIDNW3', 'BOX_A05_F01' )
oView:SetOwnerView( 'JURA096_GRIDNT5', 'BOX_A06_F01' )
oView:SetOwnerView( 'JURA096_GRIDNXP', 'BOX_A07_F01' )
oView:SetOwnerView( 'JURA096_GRIDNVN', 'BOX_A07_F02_01' )
If lSiscoserv
	oView:SetOwnerView( 'JURA096_GRIDOH5', 'BOX_A07_F03_02' )
EndIf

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

oView:SetProgressBar(.T.)

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contratos do Faturamento

@author David Gonçalves Fernandes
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
Local oStructNVN := FWFormStruct( 1, 'NVN' )  //Cópia da fatura
Local oStructNW3 := FWFormStruct( 1, 'NW3' )  //Contratos Vinculados
Local oStrcNW3_  := FWFormStruct( 1, 'NW3' )  //Contratos Vinculados (Auxiliar)
Local oStructNT5 := FWFormStruct( 1, 'NT5' )  //Título do Contrato por Idioma
Local oStructNXP := FWFormStruct( 1, 'NXP' )  //Pagadores do Contrato
Local oStructNWE := FWFormStruct( 1, 'NWE' )  //Fixo Faturamento
Local oStructOH5 := Nil
Local lSiscoserv := SuperGetMv( "MV_JSISSRV" , .F. , .T. ,  ) //Indica se existe integração entre o SIGAPFS e o Siscoserv
Local oCommit    := JA096COMMIT():New()

Local nAt        := 0

//Aplicar valores de default nas váriaveis estática, de forma que quando for chamado o modelo, essas váriaves existam com os valores iniciais.
J096SetSta()

IF Empty(aCpoBotoes)
	aCpoBotoes := {}
	aCpoInBot  := {}
	JUR096CPO()
EndIF

oStructNT1:RemoveField( 'NT1_DCONTR' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CCLIEN' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CLOJA' )     //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DCLIEN' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_CTPHON' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
oStructNT1:RemoveField( 'NT1_DTPHON' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )

//Libera edição apenas de faturamentos pendentes e não deletados
oStructNT1:setProperty("*", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" } )

oModel:= MPFormModel():New( 'JURA096', /*Pre-Validacao*/, {|oX| JUR96TUDOK(oX)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NT0MASTER', NIL, oStruct, /*Pre-Validacao*/,  /*Pos-Validacao*/ )

oModel:AddGrid( 'NT1DETAIL', 'NT0MASTER' /*cOwner*/, oStructNT1, { |oSubModel,nLinha,cAction,cCampo,xComp,xValue| JA096VE(oSubModel,nLinha,cAction,cCampo,xComp,xValue) }/*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, {|oGrid| JLoadGrid(oGrid,"NT1_SEQUEN",oModel)})
oModel:AddGrid( 'NTRDETAIL', 'NT0MASTER' /*cOwner*/, oStructNTR, /*bLinePre*/, { || JA125VLFX( oModel:GetModel('NTRDETAIL') , 'NTRDETAIL' ) } /*bLinePost*/,/*bPre*/, /*bPost*/ )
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
oModel:GetModel( 'NUTDETAIL' ):SetUniqueLine( { 'NUT_CCLIEN', 'NUT_CLOJA', 'NUT_CCASO'  } )
oModel:GetModel( 'NTKDETAIL' ):SetUniqueLine( { 'NTK_CTPDSP' } )
oModel:GetModel( 'NTJDETAIL' ):SetUniqueLine( { 'NTJ_CTPATV' } )
oModel:GetModel( 'NW3_DETAIL'):SetUniqueLine( { 'NW3_CJCONT','NW3_CCONTR' } )
oModel:GetModel( 'NW3DETAIL' ):SetUniqueLine( { 'NW3_CJCONT','NW3_CCONTR' } )
oModel:GetModel( 'NT5DETAIL' ):SetUniqueLine( { 'NT5_CIDIOM' } )
oModel:GetModel( 'NWEDETAIL' ):SetUniqueLine( { 'NWE_CFIXO','NWE_CWO','NWE_CFATUR','NWE_CESCR','NWE_PRECNF' } )
oModel:GetModel( 'NXPDETAIL' ):SetUniqueLine( { 'NXP_CLIPG', 'NXP_LOJAPG' } )
oModel:GetModel( 'NVNDETAIL' ):SetUniqueLine( { 'NVN_CCONT'} )

oModel:SetRelation( 'NT1DETAIL', { { 'NT1_FILIAL', "XFILIAL('NT1')" }, { 'NT1_CCONTR', 'NT0_COD' } }, NT1->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NTRDETAIL', { { 'NTR_FILIAL', "XFILIAL('NTR')" }, { 'NTR_CCONTR', 'NT0_COD' } }, NTR->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NUTDETAIL', { { 'NUT_FILIAL', "XFILIAL('NUT')" }, { 'NUT_CCONTR', 'NT0_COD' } }, NUT->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NTKDETAIL', { { 'NTK_FILIAL', "XFILIAL('NTK')" }, { 'NTK_CCONTR', 'NT0_COD' } }, NTK->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NTJDETAIL', { { 'NTJ_FILIAL', "XFILIAL('NTJ')" }, { 'NTJ_CCONTR', 'NT0_COD' } }, NTJ->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NW3_DETAIL',{ { 'NW3_FILIAL', "XFILIAL('NW3')" }, { 'NW3_CCONTR', 'NT0_COD' } }, NW3->( IndexKey( 3 ) ) )
oModel:SetRelation( 'NW3DETAIL', { { 'NW3_FILIAL', "XFILIAL('NW3')" }, { 'NW3_CJCONT', 'NW3_CJCONT' } }, NW3->( IndexKey( 1 ) ) )
oModel:SetRelation( 'NT5DETAIL', { { 'NT5_FILIAL', "XFILIAL('NT5')" }, { 'NT5_CCONTR', 'NT0_COD' } }, NT5->( IndexKey( 2 ) ) )
oModel:SetRelation( 'NWEDETAIL', { { 'NWE_FILIAL', "XFILIAL('NWE')" }, { 'NWE_CFIXO',  'NT1_SEQUEN' } }, "R_E_C_N_O_" )
oModel:SetRelation( 'NXPDETAIL', { { 'NXP_FILIAL', "XFILIAL('NXP')" }, { 'NXP_CCONTR', 'NT0_COD' } }, NXP->( IndexKey( 2 ) ) )
oModel:SetRelation( 'NVNDETAIL', { { 'NVN_FILIAL', "XFILIAL('NVN')" }, { 'NVN_CCONTR', 'NT0_COD' }, { 'NVN_CLIPG', 'NXP_CLIPG' }, { 'NVN_LOJPG', 'NXP_LOJAPG' } }, NVN->( IndexKey( 5 ) ) )

oModel:GetModel( 'NT1DETAIL' ):SetDelAllLine( .T. )
oModel:GetModel( "NUTDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NTKDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NTJDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NTRDETAIL" ):SetDelAllLine( .T. )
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
oModel:SetOptional("NW3_DETAIL",.T. )
oModel:SetOptional("NWEDETAIL", .T. )
oModel:SetOptional("NXPDETAIL", .T. )
oModel:SetOptional("NVNDETAIL", .T. )

// Retirar esta linha se houver algum erro de TOP relacionado a tabela NT1 ou NWE.
oModel:GetModel('NWEDETAIL'):SetOnlyView ( .T. )

oStructNT1:SetProperty( 'NT1_SEQUEN' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_SITUAC' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_CPREFT' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_COTAC1' , MODEL_FIELD_NOUPD, .T. )
oStructNT1:SetProperty( 'NT1_COTAC2' , MODEL_FIELD_NOUPD, .T. )

// ---
//Aumenta a capacidade de linhas no grid
oModel:GetModel( "NUTDETAIL" ):SetMaxLine(999999)

oModel:InstallEvent("JA096COMMIT", /*cOwner*/, oCommit)

JurSetRules( oModel, 'NT0MASTER',, 'NT0' )
JurSetRules( oModel, 'NT1DETAIL',, 'NT1' )
JurSetRules( oModel, 'NTRDETAIL',, 'NTR' )
JurSetRules( oModel, 'NUTDETAIL',, 'NUT' )
JurSetRules( oModel, 'NTKDETAIL',, 'NTK' )
JurSetRules( oModel, 'NTJDETAIL',, 'NTJ' )
JurSetRules( oModel, 'NW3DETAIL',, 'NW3' )
JurSetRules( oModel, 'NT5DETAIL',, 'NT5' )
JurSetRules( oModel, 'NWEDETAIL',, 'NWE' )
JurSetRules( oModel, 'NXPDETAIL',, 'NXP' )
JurSetRules( oModel, 'NVNDETAIL',, 'NVN' )

If lSiscoserv
	oStructOH5 := FWFormStruct( 1, 'OH5' )  //Siscoserv
	oModel:AddGrid( 'OH5DETAIL', 'NXPDETAIL' /*cOwner*/, oStructOH5, /*bLinePre*/, {|oX| JurSiscLOk(oX)} /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( 'OH5DETAIL' ):SetUniqueLine( { 'OH5_CLIPG', 'OH5_LOJAPG', 'OH5_CCONTR', 'OH5_CJCONT', 'OH5_CODNBS' } )
	oModel:SetRelation( 'OH5DETAIL', { { 'OH5_FILIAL', "XFILIAL('OH5')" }, { 'OH5_CCONTR', 'NT0_COD' }, { 'OH5_CLIPG', 'NXP_CLIPG' }, { 'OH5_LOJAPG', 'NXP_LOJAPG' } }, OH5->( IndexKey( 1 ) ) )
	oModel:GetModel( "OH5DETAIL" ):SetDelAllLine( .T. )
	oModel:SetOptional("OH5DETAIL", .T. )
	JurSetRules( oModel, 'OH5DETAIL',, 'OH5' )
EndIf

oModel:SetActivate( {|oModel| J096Active(oModel)} )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA96CDF
SubView de Condições de Faturamento de Fixo

@author David Gonçalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA96CDF( oViewPai )
Local oView        := Nil
Local oExecView    := Nil
Local oStruct      := Nil
Local oStructNT1   := Nil
Local cAux         := ''
Local nAt          := 0
Local nI           := 0
Local lSubView     := .T.
Local bOk          := { |oModel| JUR96BOK( oModel, lSubView, BOTAOCDF, 'NT1DETAIL' ) }
Local oModel       := oViewPai:GetModel()
Local oModelNT1    := oModel:GetModel('NT1DETAIL')
Local lParcPend    := .F.
Local cTpHon       := FwFldGet('NT0_CTPHON')
Local aOrd         := SaveOrd({"NTH"})
Local cTitulo      := FwFldGet('NT0_DTPHON')
Local lRet         := .T.
Local nBotaoAtv    := BOTAOCDF //1 = Condições de Faturamento de Fixo

If (nAt := J096TemCpo(BOTAOCDF)) == 0
	lRet := .F.
EndIf

If lRet .AND. J096ObrgOk(oModel, aCpoBotoes[nAt][CONFIG], STR0013) // "Cond.Fat.Fixo"

	oStruct    := FWFormStruct(2, 'NT0', { |cCampo| Jur96Exibe( cCampo, aCpoBotoes[nAt][CONFIG] ) })
	oStructNT1 := FWFormStruct(2, 'NT1')
	oStructNWE := FWFormStruct(2, 'NWE')

	oStructNT1:RemoveField('NT1_CCONTR')
	oStructNT1:RemoveField('NT1_SEQUEN')
	oStructNT1:RemoveField('NT1_TKRET' )
	oStructNT1:RemoveField('NT1_DCONTR')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_CCLIEN')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_CLOJA' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_DCLIEN')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_CTPHON')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
	oStructNT1:RemoveField('NT1_DTPHON')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
	If NT1->(ColumnPos('NT1_COTAC')) > 0 //Proteção
		oStructNT1:RemoveField('NT1_COTAC')
		oStructNWE:RemoveField('NWE_COTAC')
	EndIf
	oStructNT1:RemoveField('NT1_OK'    )
	oStructNWE:RemoveField('NWE_CFIXO' )
	oStructNT1:SetProperty( 'NT1_PARC'   , MVC_VIEW_CANCHANGE, .F. )

	oView := FWFormView():New(oViewPai)
	oView:SetModel(oModel)

	oView:AddField( 'JURA96CDF_VIEW', oStruct, 'NT0MASTER' )

	if JUR96TPFIX(cTpHon) .And. !(JUR96FAIXA(cTpHon))  //Verificar o Tipo de Honorários para exibir ou não o Grid NT1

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

		//Verifica se geração de parcelas é automática
		If J96TPHPAut(cTpHon)
			oView:SetNoDeleteLine('JURA096_GRIDNT1')
			oView:SetNoInsertLine('JURA096_GRIDNT1')

			//Verifica a existência de parcelas pendentes
			lParcPend	:= .F.

			If !oModelNT1:IsEmpty()
				For nI := 1 To oModelNT1:GetQtdLine()
					If !oModelNT1:isDeleted(nI).AND. oModelNT1:getValue("NT1_SITUAC",nI) == "1"
						lParcPend	:= .T.
						Exit
					EndIf
				Next
			Else
				J096SetNo(oModelNT1, .T.)
			EndIf

			If lParcPend
				If JA096ValTpHon(oModel)
					oStruct:setProperty("NT0_DTBASE",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_CMOEF" ,  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_VLRBAS",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_TPCORR",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_CINDIC",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_PERCOR",  MVC_VIEW_CANCHANGE, .T.)
					oStruct:setProperty("NT0_DESPAR",  MVC_VIEW_CANCHANGE, .T.)
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PERFIX","NTH_VISIV")) == 1 //Verifica se o campo está visível
						oStruct:setProperty("NT0_PERFIX",  MVC_VIEW_CANCHANGE, .T.)
					EndIf
					If VAL(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PEREX","NTH_VISIV")) == 1 //Verifica se o campo está visível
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

				J096EdtNT1(oModel) //Libera NT1 para edição de acordo com Tipo de Hono

			EndIf
		Else
			J096EdtNT1(oModel) //Libera NT1 para edição de acordo com Tipo de Hono
		EndIf

		Else
		oView:CreateHorizontalBox( 'FORMFIELD', 100 )
		oView:SetOwnerView( 'JURA96CDF_VIEW' ,  'FORMFIELD' )
	EndIF
	//oView:EnableControlBar( .T. )
	oView:SetDescription( STR0019 ) // "Condições de Faturamento"
	oView:SetOperation( oModel:GetOperation() )

	If (JUR96TPFIX(cTpHon)) .And. !(JUR96FAIXA(cTpHon))
		oView:AddUserButton( STR0112, 'MENURUN', { |oView| J96CorrCDF(oView:GetModel()) } ) //"Corrigir Valor"
		oView:AddUserButton( STR0114, 'NOCHECKED', { |oView| J96WOFixo(oView) } ) //"WO"
		If !(AllTrim(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PARCE","NTH_VLPAD")) == "2" .And. ;
				AllTrim(JURGETDADOS('NTH',1,xFilial('NTH')+cTpHon+"NT0_PARFIX","NTH_VLPAD")) == "2")
			oView:AddUserButton( STR0126, 'MENURUN', { |oModel| J096Parcela(oModel, nBotaoAtv) }	)//"Parcelas"
		EndIf
	EndIf

	J96DtRef() // sugere a data de referencia inicial da paracela de fixo com base no caso mais antigo

	aArmzNT0 := J096ArmzNT0(oModel, nBotaoAtv)//Armazena Valores do NT0

	oView:SetCloseOnOk({||.T.})

	oExecView:= FwViewExec():New()
	oExecView:setView(oView)
	oExecView:setReduction(30)
	oExecView:setTitle(cTitulo)
	oExecView:setOk(bOK)
	oExecView:openView(.F.)
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA96FXA
SubView de Faixa de Valores

@author David Gonçalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA96FXA( oViewPai )
//-----------------------------------------------
// Funcao que monta um mini view para a digitacao
//-----------------------------------------------
Local oView      := Nil
Local oExecView  := Nil
Local oStruct    := Nil
Local oStructNTR := Nil
Local oStructNT1 := Nil
Local oStructNWE := Nil
Local lSubView   := .T.
Local cAux       := ''
Local nAt        := 0
Local nI         := 0
Local lFixo      := .F.
Local oModel     := oViewPai:GetModel()
Local bOk        := { |oModel| J96BOKNTR( oModel, lSubView, BOTAOFXA, 'NTRDETAIL') }
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local cTitulo    := oModelNT0:GetValue('NT0_DTPHON')
Local cTpHon     := oModelNT0:GetValue('NT0_CTPHON')
Local nBotaoAtv  := BOTAOFXA // 2 = Faixa de Valores

If (nAt := J096TemCpo(BOTAOFXA)) == 0

	Return NIL

ElseIf J096ObrgOk(oModel, aCpoBotoes[nAt][CONFIG], STR0014) // "Fx.Val."

	oStruct    := FWFormStruct( 2, 'NT0', { |cCampo| Jur96Exibe( cCampo, aCpoBotoes[nAt][CONFIG] ) } )
	oStructNTR := FWFormStruct( 2, 'NTR' )
	If JUR96TPFIX(cTpHon) .And. JUR96FAIXA(cTpHon) //Verifica se o tipo de honorários cobra Fixo e se o campo “NT0_FXABM" ou o “NT0_FXENCM” estão visíveis (NTH_VISIV = “1”) (Quantidade de Casos).
		oStructNT1 := FWFormStruct( 2, 'NT1' )
		oStructNWE := FWFormStruct( 2, 'NWE' )
		oStructNT1:SetProperty( 'NT1_PARC', MVC_VIEW_CANCHANGE, .F. )
		lFixo := .T.
	EndIf

	oStructNTR:RemoveField( 'NTR_CCONTR' )
	oStructNTR:RemoveField( 'NTR_COD' )

	If lFixo
		oStructNT1:RemoveField('NT1_CCONTR')
		oStructNT1:RemoveField('NT1_SEQUEN')
		oStructNT1:RemoveField('NT1_TKRET' )
		oStructNT1:RemoveField('NT1_DCONTR')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_CCLIEN')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_CLOJA' )    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_DCLIEN')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_CTPHON')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_DTPHON')    //campos virtuais utilizados na tela de emissão de fatura ( JURA203 )
		oStructNT1:RemoveField('NT1_OK'    )
		oStructNWE:RemoveField('NWE_CFIXO' )
	EndIf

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
		oView:AddUserButton( STR0126, 'MENURUN',   { |oModel| J096Parcela(oModel, nBotaoAtv) } )//"Parcelar"
		J096EdtNT1(oModel)
	EndIf

	oView:SetCloseOnOk({||.T.})

	oExecView:= FwViewExec():New()
	oExecView:setView(oView)
	oExecView:setReduction(30)
	oExecView:setTitle(cTitulo)
	oExecView:setOk(bOK)
	oExecView:openView(.F.)

EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96BOK
TudoOk dos botoes com SubView

@obs Função chamada na Automação.

@author David Gonçalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR96BOK( oModel, lSubView, nBotao, cId )
Local aArea      := GetArea()
Local aAreaNTH   := NTH->( GetArea() )
Local aErro      := {}
Local lRet       := .T.
Local lGeraParc  := .F.
Local lNewLine   := .F.
Local nI         := 0
Local nJ         := 0
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local cCTPHON    := oModelNT0:GetValue('NT0_CTPHON' )
Local cNT0Parce  := oModelNT0:GetValue('NT0_PARCE' )
Local cNT0Ench   := oModelNT0:GetValue('NT0_ENCH' )
Local cContr     := oModelNT0:GetValue('NT0_COD' )
Local cTpCalc    := oModelNT0:GetValue('NT0_CALFX' )
Local nAt        := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotao} )
Local cCampo     := ''
Local oModelNT1  := oModel:GetModel('NT1DETAIL')
Local nQtdLine   := oModelNT1:GetQtdLine()
Local nQtdLines  := oModelNT1:GetQtdLine()
Local aCpoGrd    := {}
Local nNumParc   := 1
Local oModelNTR  := nil
Local nPerFix    := oModelNT0:GetValue("NT0_PERFIX")
Local cDescPar   := ""
Local lFimDtRef  := .T.  // Controle do while na geração de parcelas
Local dDataIni           // Data de referencia inicial para geração de parcelas
Local dDataFim           // Data de referencia final para geração de parcelas
Local dDataVenc          // Data de vencimento das parcelas
Local lOk         := .F. // Valida o Botão da Tela Confirmar
Local lDt         := .T.
Local dDataNT0    := oModelNT0:GetValue('NT0_DTBASE')
Local cTpCorr     := oModelNT0:GetValue('NT0_TPCORR')
Local lQtdCas     := Iif(JUR96FAIXA(cCTPHON),.T.,.F.)
Local nLinhaAtu   := 0

cUser := '2'    // Alterações feitas pelo sistema, deve permitir a manipulação automática das parcelas

lRet := J096VlDtNT1(oModel) //Valida Datas do Grid NT1

If lRet  // Quando o campo 'NT0_DTBASE' não for obrigatório, mas o campo NT0_TPCORR for diferente de '1', obrigar a digitaçõa do campo: NT0_DTBASE.
	NTH->(DbSetOrder(1)) // NTH_FILIAL+NTH_CTPHON+NTH_CAMPO
	If NTH->(DbSeek(xFilial("NTH")+cCTPHON+"NT0_DTBASE")) .And. NTH->NTH_OBRIGA <> "1"
		If Empty(dDataNT0) .And. AllTrim(cTpCorr) <> "1"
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
				// #"Botão Cond. Fat.: " ##"O campo " ###") não foi preenchido"
				JurMsgErro( STR0214+CRLF+STR0098 + AllTrim( RetTitle( cCampo ) ) + " (" + cCampo + STR0022 )
			Case nBotao == BOTAOFXA
				JurMsgErro( STR0082 + AllTrim( RetTitle( cCampo ) ) + " (" + cCampo + STR0022 )
			End Case
			Exit
		EndIf
		If (cCampo == 'NT0_DTREFI' .Or. cCampo == 'NT0_DTVENC') .And. aCpoBotoes[nAt][CONFIG][nI][VISIV] == .F. //Analisa se os campos de Data está visível
			lDt := .F.
		EndIf
	Next
EndIf

// Valida a situação do contrato, se o cliente for provisorio o contrato tambem deve ser
Iif(lRet, lRet := J096VldDef(), )

If lRet .and. cId = 'NT1DETAIL' .And. cTpCorr == "2" .And. Empty(oModelNT0:GetValue("NT0_CINDIC"))
	JurMsgErro( STR0097 )// "É preciso preencher o indice!"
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

		IF !oModelNTR:IsEmpty()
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

		// Valida se há faixa iniciada em 0 e uma terminada em 99999.
		If lRet .And. !JVldPerFx(oModelNTR, "NTR_VLINI", "NTR_VLFIM", lQtdCas )
			lRet := .F.
		EndIf

		// Valida se há lacunas entre as faixas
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

// lSubView: na Tela de Contrato não é informada, só é informado no botão Confirmar da tela "Cond de Faturamente" e "Faixa Faturamento"
If lRet .And. lSubView .And. JUR96TPFIX(cCTPHON)
	J096ConfPa(oModel, nBotao)
EndIf

If lRet .And. lSubView
	lCtlCndFat:= .T.
EndIf

cUser := '1' // Retorna a alterações do usuário

RestArea( aAreaNTH )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR096CPO
Carga dos campos configuraveis

@author David Gonçalves Fernandes
@since 26/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR096CPO()
Local aArea     := GetArea()
Local aAreaNTH  := NTH->( GetArea() )
Local cFilNTH   := xFilial( 'NTH' )
Local nAt       := 0
Local cConcat   := ""

NTH->( dbSetOrder( 1 ) )
NTH->( DbSeek( cFilNTH ) )

While !NTH->( EOF() )

	If ( nAt := aScan( aCpoBotoes, { |x| x[CTPHON] == NTH->NTH_CTPHON .AND. X[BOTAO] == NTH->NTH_BOTAO } ) ) == 0
		aAdd( aCpoBotoes, { NTH->NTH_CTPHON, NTH->NTH_BOTAO, {} } )
		nAt := Len( aCpoBotoes )
	EndIf

	If GetSx3Cache(NTH->NTH_CAMPO, 'X3_TIPO') == 'C'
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

@author David Gonçalves Fernandes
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

				cMsg  := STR0024 + cCampo + ; // "Não foi possível inicializar o campo "
				STR0025  +  GetCbSource( aCpoBotoes[nI][CONFIG][nJ][INICIA] ) + CRLF + aErro[6] //" com o conteúdo "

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

@author David Gonçalves Fernandes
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
Verifica se o Tipo de Honorários é Fixo

@author Fabio Crespo Arruda
@since 22/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR96TPFIX( cTpHon )
Local lRet      := .F.
Local aArea     := GetArea()

Default cTpHon  := FwFldGet('NT0_CTPHON')

If !Empty(cTpHon)
	NRA->( dbSetOrder( 1 ) )
	If NRA->( dbSeek( xFilial('NRA') + cTpHon ) )
		lRet := NRA->NRA_COBRAF == '1'
	EndIF
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96FAIXA
Verifica se o campo “NT0_FXABM" ou o “NT0_FXENCM” estão visíveis
(NTH_VISIV = “1”) na configuração de Tipo de Honorários, o que
caracteriza os tipos de honorários por Faixa - Quantidade de Casos.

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
	If NTH->( dbSeek( xFilial('NTH') + cTpHon + 'NT0_FXABM' ) )
		lRet := NTH->NTH_VISIV == '1'
		If !lRet
			If NTH->( dbSeek( xFilial('NTH') + cTpHon + 'NT0_FXENCM' ) )
				lRet := NTH->NTH_VISIV == '1'
			EndIf
		EndIf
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
Local lRet       := .T.
Local aArea      := GetArea()
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local oModelNUT  := oModel:GetModel('NUTDETAIL')
Local oModelNTK  := oModel:GetModel('NTKDETAIL')
Local oModelNTJ  := oModel:GetModel('NTJDETAIL')
Local oModelNXP  := oModel:GetModel('NXPDETAIL')
Local oModelNW3  := Nil
Local oModelOH5  := Nil
Local nQtdNUT    := oModelNUT:GetQtdLine()
Local nQtdNXP    := oModelNXP:GetQtdLine()
Local nQtdLnNW3  := 0
Local nQtdLnOH5  := 0
Local nI         := 0
Local nL         := 0
Local aQtTD      := 0
Local aTpAti     := {}
Local aTpDsp     := {}
Local aNTJAti    := {}
Local aNTKDsp    := {}
Local nLinNTJ    := oModelNTJ:GetLine()
Local nLinNTK    := oModelNTK:GetLine()
Local nLinNUT    := oModelNUT:GetLine()
Local nPosAti    := 0
Local nPosDsp    := 0
Local nQtdDel    := 0
Local nValDiv    := 0
Local aCodPre    := {}
Local cQuery     := ""
Local cMsgErr    := ""
Local cCodCtr    := oModelNT0:GetValue("NT0_COD")
Local nFor       := 0
Local nLenCod    := 0
Local lSiscoserv := SuperGetMv( "MV_JSISSRV" , .F. , .T. ,  ) //Indica se existe integração entre o SIGAPFS e o Siscoserv
Local cLojaAuto  := ""
Local lAltera    := .F.
Local lSubView   := .F.
Local lCasMaeNUT := .F.

If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR

	If !JUR96TPHAT(oModel)
		JurMsgErro(STR0028) //"Não é possível utilizar este tipo de honorários, pois não está ativo"
		lRet := .F.
	EndIf

	If lRet .AND. (oModelNT0:GetValue("NT0_DISCAS") = "2" .AND. Empty(oModelNT0:GetValue("NT0_TITFAT")) )
		JurMsgErro(STR0029) // "É necessário preencher o Título de Faturamento quando este não discriminado na fatura"
		lRet := .F.
	EndIf

	If lRet .And. oModelNT0:GetValue("NT0_ATIVO") == '1' // Indica que o contrato está ativo
		nQtdDel := 0
		For nI := 1 To nQtdNUT
			If oModelNUT:IsDeleted(nI)
				nQtdDel += 1
			EndIf

			If Empty(oModelNUT:GetValue('NUT_CCASO',nI)) .And. !oModelNUT:IsDeleted(nI) .And. !IsInCallStack("JURA070")
				lRet := .F.
				JurMsgErro( STR0137 )	// "É obrigatório informar o número do caso!"
				Exit
			EndIf
		Next nI
	Endif

	If lRet .And. nQtdDel == nQtdNUT .And. !IsInCallStack("JURA070") .And. oModelNT0:GetValue("NT0_ATIVO") == '1' // Indica que o contrato está ativo
		lRet := .F.
		JurMsgErro( STR0108 )	// "É obrigatório vincular pelo menos um caso "
	EndIf

	If lRet
		If !JUR96BOK( oModel, lSubView, BOTAOFXA, 'NTRDETAIL' ) .Or. ;
			!JUR96BOK( oModel, lSubView, BOTAOCDF, 'NT1DETAIL' )
			lRet := .F.
		Endif
	Endif

	IF lRet .AND. oModelNT0:GetValue("NT0_SIT") == '2'   //Obriga os preenchimeo para contr. definitivo
		IF Empty(oModelNT0:GetValue("NT0_CPART1"))
			lRet := .F.
			JurMsgErro(I18N(STR0208, {RetTitle("NT0_SIGLA1")} ) ) //"O campo '#1' deve ser preenchido quando o contrato for definitivo. Verifique!"
		EndIf
		IF lRet .AND.  Empty(oModelNT0:GetValue("NT0_CESCR"))
			lRet := .F.
			JurMsgErro(STR0098 +alltrim(RETTITLE('NT0_CESCR'))+ " (NT0_CESCR)" +  STR0099) //O campo "" deve ser preenchido quando o contrato for definitivo
		EndIf

	EndIF

	If lRet
		lRet := JurVldPag(oModel) //Validação de pagadores
	EndIf

	//Verifica o preenchimento do Cliente/Loja/Caso mãe e se ele faz parte da NUT
	If lRet .And. NT0->(ColumnPos( "NT0_CASMAE" )) > 0 .And. oModelNT0:GetValue("NT0_CASMAE") == '1'
		If (Empty(oModelNT0:GetValue("NT0_CCLICM")) .Or. Empty(oModelNT0:GetValue("NT0_CLOJCM")) .Or. Empty(oModelNT0:GetValue("NT0_CCASCM")))
			lRet := .F.
			cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
			// STR0222="Para utilizar o conceito de Alocação Unificada/Caso Mãe é necessário o preenchimento das informações do Cliente/Caso no Contrato." STR0223="Verifique o preenchimento dos seguintes campos:"
			If cLojaAuto == "2"
				JurMsgErro( STR0222,, STR0223 + CRLF + Alltrim(RETTITLE('NT0_CASMAE')) + CRLF + Alltrim(RETTITLE('NT0_CCLICM')) + CRLF + Alltrim(RETTITLE('NT0_CLOJCM'))+ CRLF + Alltrim(RETTITLE('NT0_CCASCM ')) )
			Else
				JurMsgErro( STR0222,, STR0223 + CRLF + Alltrim(RETTITLE('NT0_CASMAE')) + CRLF + Alltrim(RETTITLE('NT0_CCLICM')) + CRLF + Alltrim(RETTITLE('NT0_CCASCM ')) )
			EndIf
		Else
			For nI := 1 To nQtdNUT
				oModelNUT:GoLine( nI )
				If !oModelNUT:IsDeleted(nI) .And. (oModelNT0:GetValue("NT0_CCLICM") == oModelNUT:GetValue("NUT_CCLIEN")) .And. (oModelNT0:GetValue("NT0_CLOJCM") == oModelNUT:GetValue("NUT_CLOJA")) ;
				   .And. (oModelNT0:GetValue("NT0_CCASCM") == oModelNUT:GetValue("NUT_CCASO"))
					lCasMaeNUT := .T.
					Exit
				EndIf
			Next nI
			oModelNUT:GoLine( nLinNUT )
			If !lCasMaeNUT
				lRet := .F.
				JurMsgErro(STR0224,,STR0225) //"Necessário que o Caso Mãe esteja relacionado a este Contrato!" "Verifique os casos vinculados a este contrato adicionando o caso mãe, ou troque o caso mãe para um vinculado a este contrato."
			EndIf
		EndIf
	EndIf
EndIf

If lRet .And. (oModel:IsFieldUpdated("NT0MASTER","NT0_TITFAT") .Or. oModel:IsFieldUpdated("NT0MASTER","NT0_NOME"))
	J96ATUNT5(oModel:GetModel("NT5DETAIL"))
EndIf

If lRet .And. oModel:GetOperation() == OP_INCLUIR
	// Verifica se existe Tipo de Atividade não cobrável no contrato
	If oModelNTJ:IsEmpty()
		aTpAti := J096QTDE('NUB', '2', oModelNT0:GetValue("NT0_CCLIEN"), oModelNT0:GetValue("NT0_CLOJA"))
		For nI := 1 To Len(aTpAti)
			If oModelNTJ:GetQtdLine() == 1 .And.  Empty(oModelNTJ:GetValue("NTJ_CTPATV"))
				oModelNTJ:GoLine( 1 )
			Else
				oModelNTJ:AddLine()
			EndIf
			oModel:SetValue("NTJDETAIL", "NTJ_CTPATV", aTpAti[nI])
		Next

	Else
		aTpAti := J096QTDE('NUB', '2', oModelNT0:GetValue("NT0_CCLIEN"), oModelNT0:GetValue("NT0_CLOJA"))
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
			If ApMsgYesNo( STR0104 )  //"O cadastro de tipo de atividade não cobrável do contrato está diferente do cadastro de cliente. Deseja atualizar com o cadastro do cliente?"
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

	// Verifica se existe Tipo de Despesa não cobrável no contrato
	If oModelNTK:IsEmpty()

		aTpDsp := J096QTDE('NUC', '2', oModelNT0:GetValue("NT0_CCLIEN"), oModelNT0:GetValue("NT0_CLOJA"))
		For nI := 1 To Len(aTpDsp)
				If oModelNTK:GetQtdLine() == 1 .And.  Empty(oModelNTK:GetValue("NTK_CTPDSP"))
					oModelNTK:GoLine( 1 )
				Else
					oModelNTK:AddLine()
				EndIf
				oModel:SetValue("NTKDETAIL", "NTK_CTPDSP", aTpDsp[nI])
			Next

	Else
		aTpDsp := J096QTDE('NUC', '2', oModelNT0:GetValue("NT0_CCLIEN"), oModelNT0:GetValue("NT0_CLOJA"))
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
			If ApMsgYesNo( STR0105 ) // "O cadastro de tipo de despesa não cobrável do contrato está diferente do cadastro de cliente. Deseja atualizar com o cadastro do cliente?"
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

If lRet .And. !IsInCallStack("JURA070") .and. oModelNT0:GetValue("NT0_ATIVO") == "1"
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


If lRet .And. oModel:GetOperation() == OP_ALTERAR

	If J96AltCtr(oModel)

		cQuery := " select distinct NX0.NX0_COD" + CRLF
		cQuery += " from " + RetSqlName("NX8") + " NX8 " + CRLF
		cQuery += " Inner Join " + RetSqlName("NX0") + " NX0 " + CRLF
		cQuery +=         " on( NX0.NX0_FILIAL = '" + xFilial("NX0") + "'" + CRLF
		cQuery +=             " and NX0.NX0_COD = NX8.NX8_CPREFT" + CRLF
		cQuery +=             " and NX0.NX0_SITUAC IN ('2','3','4','5','6','7','9','A','B')" + CRLF
		cQuery +=             " and NX0.D_E_L_E_T_ = ' ')" + CRLF
		cQuery += " where NX8.NX8_FILIAL = '" + xFilial("NX8") + "'" + CRLF
		cQuery +=   " and NX8.NX8_CCONTR = '" + cCodCtr + "'" + CRLF
		cQuery +=   " and NX8.D_E_L_E_T_ = ' '" + CRLF
		cQuery +=   " order by NX0.NX0_COD" + CRLF

		aCodPre := JurSQL(cQuery,"*")
		nLenCod := Len(aCodPre)

		If nLenCod > 0 .And. !FwIsInCallStack("JA095NCaso") // Se não for inclusão de caso no contrato através do SIGAJURI
			cMsgErr := STR0151 // "Atenção: as alterações feitas não refletirão na(s) pré-fatura(s) em aberto: "
			For nFor := 1 To nLenCod
				cMsgErr += aCodPre[nFor][1] + IIf(nFor < nLenCod , ", ", ".")
			Next nFor
			MsgAlert(cMsgErr, STR0150) //"Atenção"
		EndIf

	EndIf
EndIf

If  oModel:GetOperation() == OP_EXCLUIR

	cQuery := "SELECT NW3.NW3_CJCONT FROM " + RetSqlName("NW3") + " NW3" +CRLF
	cQuery += " Where NW3.NW3_FILIAL = '" + xFilial("NW3") + "'" + CRLF
	cQuery += " AND EXISTS (SELECT NT0.R_E_C_N_O_ FROM " + RetSqlName("NT0") + " NT0" +CRLF
	cQuery += " WHERE NT0.NT0_FILIAL = '" + xFilial("NT0") + "'" + CRLF
	cQuery += " AND NT0.D_E_L_E_T_ = ' '" + CRLF
	cQuery += " AND NT0.NT0_COD = NW3.NW3_CCONTR " + CRLF
	cQuery += " AND NW3.NW3_CCONTR = '"+ cCodCtr +"')"+ CRLF
	cQuery += " AND NW3.D_E_L_E_T_ = ' ' " + CRLF

	aQtTD := JurSQL(cQuery,"NW3_CJCONT")

	If Len(aQtTD) > 0
		lRet := .F.
		JurMsgErro( STR0153+aQtTD[1][1]+"." ) // "O contrato não pode ser excluido pois pertence a junção "
	EndIf

EndIf

If lSiscoserv .And. lRet .And. oModel:GetOperation() != OP_EXCLUIR
	oModelNW3 := oModel:GetModel('NW3DETAIL')
	oModelOH5 := oModel:GetModel('OH5DETAIL')

	nQtdLnNW3 := oModelNW3:GetQtdLine()
	nQtdLnOH5 := oModelOH5:GetQtdLine()
	nQtdNXP   := oModelNXP:GetQtdLine()

	NW3->(DbSetOrder(2))	//NW3_FILIAL+NW3_CCONTR
	If NW3->(DbSeek(xFilial("OH5") + cCodCtr))
		// Verifica se houve alterações no Siscoserv, caso exista Junção
		For nI := 1 To nQtdNXP
			oModelNXP:GoLine( nI )
			If !oModelNXP:IsDeleted( nI ) .And. !JMdlNewLine(oModelNXP)
				For nL := 1 To nQtdLnOH5
					If oModelOH5:IsUpdated(nL) .Or. oModelOH5:IsDeleted(nL)
						lAltera := .T.
						Exit
					EndIf
				Next
			EndIf
		Next
	EndIf

	If lAltera
		lRet := ApMsgYesNo(STR0218) // "Este contrato possui NBSs cadastradas nos seus pagadores, no entanto, está vinculada a uma Junção de Contratos. Confirma a operação?"
		If !lRet
			JurMsgErro(STR0219) // Não foi possível realizar as alterações!
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR96TPHAT
Verifica se o Tipo de honorários esta ativo

@author Fabio Crespo Arruda
@since 22/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR96TPHAT(oModel)
Local lRet   := .T.
Local aArea  := GetArea()
Local cAtivo := ''

If !Empty( oModel:GetValue('NT0MASTER','NT0_CTPHON') )
	cAtivo := JURGETDADOS('NRA', 1 , xFilial('NRA') + oModel:GetValue('NT0MASTER','NT0_CTPHON'), 'NRA_ATIVO')
	lRet := cAtivo == '1'
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA96TIT()
Preenche o Título do Contrato do campo de descrição

Uso Geral.
@Return cRet	         	Retorna o título do caso
@author Fabio Crespo ARruda
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA96TIT(cCliente, cLoja, cCaso)
Local cRet      := ""
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)

Default cCliente := ""
Default cLoja    := ""
Default cCaso    := ""

IF IsInCallStack('JURA096') .OR.  IsInCallStack('JURA056') .Or. IsInCallStack('JURA109')
	If cNumClien == "1"
		cRet := JURGETDADOS('NVE',1,XFILIAL("NVE")+cCliente+cLoja+cCaso,"NVE_TITULO")
	Else
		cRet := JURGETDADOS('NVE',3,XFILIAL("NVE")+cCaso,"NVE_TITULO")
	EndIF
EndIF

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96SA1NT0()
Criação da validação na consulta padrão de cliente para filtrar de acordo com o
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

If IsInCallStack('J203FilUsr')
	If !Empty(oGrClien:GetValue())
		cRet := "@#SA1->A1_GRPVEN == '" + oGrClien:GetValue() + "'@#"
	EndIf
Else
	If oModel:GetId() == 'JURA096'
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
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur096VFim
Validação do valor Final no cadastro de faixa de valors do contrato

@Return lRet	 	.T./.F. As informações são válidas ou não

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
Validação do valor inicial no cadastro de faixa de valors do contrato

@Return lRet	 	.T./.F. As informações são válidas ou não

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

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096CMBEF
Funções pré-Commit

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Evaldo V. Batista
@since 17/11/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096CMBEF(oModel)
Local aArea      := GetArea()
Local aSaveLn    := FWSaveRows()
Local oModelNVN  := oModel:GetModel("NVNDETAIL")
Local oModelNUT  := oModel:GetModel("NUTDETAIL")
Local nQtdLines  := oModelNVN:GetQtdLine()
Local cContrato  := oModel:GetValue("NT0MASTER","NT0_COD")
Local cFilAc8    := xFilial('AC8')
Local cFilEnt    := xFilial('NVN')
Local nX         := 0
Local cContato   := ""
Local cCodEnt    := ""
Local lRet       := .T.

IF !oModelNVN:IsEmpty()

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

FWRestRows( aSaveLn )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096CMAFT
Funções pós-Commit

@author Evaldo V. Batista
@since 17/11/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096CMAFT( oModel )
Local cContrato  := oModel:GetValue("NT0MASTER","NT0_COD")
Local oModelNUT  := oModel:GetModel("NUTDETAIL")
Local nNUT       := 1
Local aNUT       := {}
Local lRet       := .T.

If !oModel:GetOperation() == OP_INCLUIR

	NT0->( DbSetOrder(1) ) // recolocado pois estava deposicionando no commit da alteração
	NT0->( DbSeek( xFilial('NT0') + cContrato ) )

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
		JurMsgErro( STR0134 ) //"Não foi possivel alterar o desconto em pelo menos um dos casos do contrato!"
	EndIf

Else

	NT0->( DbSetOrder(1) ) // recolocado pois estava deposicionando no commit da alteração
	NT0->( DbSeek( xFilial('NT0')+cContrato ) )

	IF lRet .And. oModel:GetOperation() != 5
		IF !Empty(oModel:GetValue("NT0MASTER","NT0_DESPAD"))
			lRet := J096DesCs(oModel)
		EndIf
	EndIf

	If !lRet
		JurMsgErro( STR0134 ) //"Não foi possivel alterar o desconto em pelo menos um dos casos do contrato!"
	EndIf

EndIF

If lRet
	J096CPYCnt( oModel ) //atualiza o conteudo do array _aCnt096
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J96SA1NTOVºAutor  ³Evaldo V. Batista   º Data ³  17/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao da amarracao de clientes e casos versus contrato  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J96SA1NT0V()
Local lRet    := .T.
Local oModel  := FwModelActive()
Local cGrupo  := ""
Local cClien  := ""
Local cLoja   := ""

If IsInCallStack( 'JURA096' )

	cGrupo  :=  oModel:GetValue("NT0MASTER", "NT0_CGRPCL")
	cClien  :=  oModel:GetValue("NT0MASTER", "NT0_CCLIEN")
	cLoja   :=  oModel:GetValue("NT0MASTER", "NT0_CLOJA")

	// Para o código do cliente
	If __ReadVar $ "M->NT0_CCLIEN" .And. FindFunction("JurVldCli")
		lRet := JurVldCli(cGrupo, cClien, cLoja,,,"CLI")

	//<-Para validar se a sigla do revisor não esta bloqueada e se a mesma é válida ->
	//<- FindFunction("J33RgBloq") --> Verifica se a função esta presente no RPO para evidar erroLog ->
	ElseIf __ReadVar $ "M->NT0_SIGLA1" .And. FindFunction("J33RgBloq")
		// Valida se o registro esta bloqueado atraves de ???_MSBLQL
		If !J33RgBloq('NT0_SIGLA1',9)
			lRet := .F.
		EndIf

	// Para o código do grupo do cliente
	ElseIf __ReadVar $ "M->NT0_CGRPCL"
		If FindFunction("JurVldCli")
			lRet := JurVldCli(cGrupo, cClien, cLoja,,,"GRP")
		Else
			// Se o cliente anteriormente selecionado não fizer parte do grupo, limpa ele
			If Empty( cGrupo ) .Or. !ExistCpo( "ACY", cGrupo, 1 ) .Or. (!Empty(cClien) .And. !Empty(cLoja) .And. JURGETDADOS("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_GRPVEN") <> cGrupo)
				oModel:ClearField( "NT0MASTER", "NT0_CCLIEN")
				oModel:ClearField( "NT0MASTER", "NT0_CLOJA")
				oModel:ClearField( "NT0MASTER", "NT0_DCLIEN")
				If Empty( cGrupo )
					oModel:ClearField( "NT0MASTER", "NT0_DGRPCL")
				EndIf

				// Campos específicos do NT0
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

	ElseIf lRet .And. __ReadVar $ "M->NT0_CCLIEN|M->NT0_CLOJA"

		If FindFunction("JurVldCli")
			lRet := JurVldCli(cGrupo, cClien, cLoja,,,"LOJ")
		Else
			If Empty(cClien) .Or. __ReadVar $ "M->NT0_CCLIEN"
				oModel:ClearField( "NT0MASTER", "NT0_CLOJA")
				oModel:ClearField( "NT0MASTER", "NT0_DCLIEN")

				// Campos específicos do NT0
				oModel:ClearField( "NT0MASTER", "NT0_SIGLA1")
				oModel:ClearField( "NT0MASTER", "NT0_DPART1")
				oModel:ClearField( "NT0MASTER", "NT0_CESCR")
				oModel:ClearField( "NT0MASTER", "NT0_DESCR")
				oModel:ClearField( "NT0MASTER", "NT0_CMOE")
				oModel:ClearField( "NT0MASTER", "NT0_DMOE")
				oModel:ClearField( "NT0MASTER", "NT0_CIDIO")
				oModel:ClearField( "NT0MASTER", "NT0_DIDIO")

			Else
				// Se a loja estiver preenchida, considera ela na procura, se não, por enquanto só avalia o cliente.
				If !Empty(cLoja)
					lRet := ExistCpo( "SA1", cClien + cLoja, 1 ) .And. JURGETDADOS('NUH',1,xFilial('NUH')+cClien + cLoja,'NUH_PERFIL') == '1'
				Else
					return .T.
				EndIf
				// Repreenche o código do grupo (Independentemente de já estar certo ou não)
				If lRet
					oModel:LoadValue( "NT0MASTER", "NT0_CGRPCL", JURGETDADOS("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" ) )
					cGrupo := JURGETDADOS( "SA1", 1, xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" )
					oModel:LoadValue( "NT0MASTER", "NT0_DGRPCL", JURGETDADOS("ACY",1,xFilial("ACY") + cGrupo,"ACY_DESCRI" ) )
					oModel:LoadValue( "NT0MASTER", "NT0_DCLIEN", JURGETDADOS("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_NOME" ) )
				EndIf
			EndIf
		EndIf
	EndIf

EndIf

If __ReadVar $ "M->NXP_CLIPG"
	If !Empty(FwFldGet("NXP_CLIPG")) .And. Empty(FwFldGet("NXP_LOJAPG"))
		lRet := ExistCpo('SA1', FwFldGet("NXP_CLIPG"))
	EndIf

ElseIf __ReadVar $ "M->NXP_LOJAPG"
	If !Empty(FwFldGet("NXP_CLIPG")) .And. !Empty(FwFldGet("NXP_LOJAPG"))
		lRet := ExistCpo( "SA1", FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG"), 1 )
		If lRet
			If Empty(JURGETDADOS('NUH',1,xFilial('NUH')+FwFldGet("NXP_CLIPG") + FwFldGet("NXP_LOJAPG"),'NUH_COD'))
				lRet := .F.
				JurMsgErro(STR0092) // "O Cliente/Loja inválido"
			EndIf
		EndIf
	EndIf

ElseIf __ReadVar $ "M->NXG_CLIPG"
	If !Empty(FwFldGet("NXG_CLIPG")) .And. Empty(FwFldGet("NXG_LOJAPG"))
		lRet := ExistCpo('SA1', FwFldGet("NXG_CLIPG"))
	EndIf

ElseIf __ReadVar $ "M->NXG_LOJAPG"
	If !Empty(FwFldGet("NXG_CLIPG")) .And. !Empty(FwFldGet("NXG_LOJAPG"))
		lRet := ExistCpo( "SA1", FwFldGet("NXG_CLIPG")+FwFldGet("NXG_LOJAPG"), 1 )
		If lRet
			If Empty(JURGETDADOS('NUH',1,xFilial('NUH')+FwFldGet("NXG_CLIPG") + FwFldGet("NXG_LOJAPG"),'NUH_COD'))
				lRet := .F.
				JurMsgErro(STR0092) // "O Cliente/Loja inválido"
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldCaso
Função utilizada para validar o caso da tabela NUT

@Return lRet	 	.T./.F. As informações são válidas ou não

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
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local aArea     := GetArea()
Local aAreaNVE  := NVE->( GetArea() )
Local cCobravel := ""
Local cClient   := ""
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
				cClient := oModelNUT:GetValue('NUT_CCLIEN')
				cLoja   := oModelNUT:GetValue('NUT_CLOJA')
				cCaso   := oModelNUT:GetValue('NUT_CCASO')

				NVE->(DbSetOrder(1)) // NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_SITUAC
				If NVE->(DbSeek(xFilial("NVE")+cClient+cLoja+cCaso))
					cCobravel := NVE->NVE_COBRAV
				Else
					JurMsgErro(STR0196) //"Cliente, loja e caso inválidos."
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
				JurMsgErro(STR0197) //"Caso inválido."
				lRet := .F.
			EndIf
		EndIf

		If lRet .And. cCobravel == "2"
			JurMsgErro(STR0120) //"Este caso não pode ser vinculado pois é um caso não cobrável."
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096FilRevºAutor  ³Evaldo V. Batista   º Data ³  19/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtro para Seleção de Revisores para o Contrato            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096FilRev()
Local lRet   := .T.
Local aArea  := GetArea()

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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096ValRevºAutor  ³Evaldo V. Batista   º Data ³  19/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se o revisor informado pode ser utilizado            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VTpHonºAutor  ³Evaldo V. Batista   º Data ³  20/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Funcao para validar os tipos de honorarios ja informados e º±±
±±º          ³apagar as informacoes geradas pelo usuario caso ele mude o  º±±
±±º          ³tipo de honorario                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096VTpHon()
Local lRet        := .T.
Local nA          := 0
Local oModel      := FwModelActive()
Local oModelNT0   := oModel:GetModel('NT0MASTER')
Local oModelNT1   := oModel:GetModel('NT1DETAIL')
Local oModelNTR   := oModel:GetModel('NTRDETAIL')
Local cTipHon     := oModelNT0:GetValue('NT0_CTPHON')
Local cCodCtr     := oModelNT0:GetValue('NT0_COD')    //Codigo do contrato
Local cOldTipHon  := JURGETDADOS('NT0',1,xFilial('NT0')+cCodCtr,'NT0_CTPHON')
Local nQtdLine    := oModelNT1:GetQtdLine()
Local nLineActive := 0
Local nSavNT1     := 0
Local nSavNTR     := 0

cUser := '2'
NRA->( dbSetOrder( 1 ) ) //NRA_FILIAL+NRA_COD

If !oModelNT1:IsEmpty()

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
			lRet := ApMsgYesNo( STR0036+CRLF+STR0037, STR0038 )  //"Esta operação ira excluir todas as parcelas pendentes do formulário de parcelas,"###" confirma a exclusão das parcelas geradas e/ou digitadas?"###"Exclusão Automática"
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

IF !oModelNTR:IsEmpty()

	For nA := 1 To nQtdLine
		If !oModelNTR:IsDeleted( nA ) .AND. !Empty( oModelNTR:GetValue("NTR_VLFIM") )
			nLineActive++
		EndIf
	Next nA

	If nLineActive > 0
		lRet := ApMsgYesNo( STR0070+CRLF+STR0071, STR0038 )  //"Esta operação ira excluir todas as Faixas de faturamento do formulário de faixas,"###" confirma a exclusão das Faixas?"###"Exclusão Automática"
	EndIf
	If lRet
		For nA := 1 To nQtdLine
			oModelNTR:GoLine( nA )
			If !oModelNTR:IsDeleted( nA )
				If JUR96FAIXA(cTipHon )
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

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VldDefºAutor  ³Evaldo V. Batista   º Data ³  25/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Funcao validar a situacao do contrato, se o tipo de        º±±
±±º          ³Contrato for definitivo o principal cliente do contrato     º±±
±±º          ³tambem deve ser definitivo                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function J096VldDef(cCodCli, cLojCli, cTipSit)
Local lRet    := .T.
Local aArea   := GetArea()
Local oModel  := FwModelActive()

Default cTipSit := FwFldGet('NT0_SIT')
Default cCodCli := FwFldGet('NT0_CCLIEN')
Default cLojCli := FwFldGet('NT0_CLOJA')

	If oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR

		NUH->( dbSetOrder( 1 ) ) //NUH_FILIAL+NUH_COD+NUH_LOJA
		If NUH->( dbSeek( xFilial('NUH') + cCodCli + cLojCli, .F. ) )
			If NUH->NUH_SITCAD == '1' //PROVISORIO
				If cTipSit == '2' //DEFINITIVO
					lRet := .F.
					JurMsgErro( STR0042+STR0043 ) //'o Cliente deste contrato está em situação provisorio, '###'portanto a situação do contrato deve ser definida como provisório'
			   Endif
			EndIf
		Else
			lRet := .F.
			JurMsgErro( STR0044 + STR0045 ) //'Situação cadastral do cliente não está definida,'###' favor completar o cadastro do cliente'
		EndIf

	EndIF

RestArea(aArea)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VldDesºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Valida se o tipo de despesa nao cobravel esta ativa ou nao º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function j096VldDes(cCodDesp)
Local lRet    := .T.
Local aArea   := GetArea()

Default cCodDesp := FwFldGet('NTK_CTPDSP')

NRH->( dbSetOrder( 1 ) ) //NRH_FILIAL+NRH_COD
If NRH->( dbSeek( xFilial('NRH') + cCodDesp, .F. ) )
	If !NRH->NRH_ATIVO == '1'
		JurMsgErro( STR0046 ) //'Esta despesa não pode ser utilizada pois está desabilitada'
		lRet := .F.
	EndIf
Else
	JurMsgErro( STR0047 ) //'Despesa Não Cadastrada...'
	lRet := .F.
EndIf

RestArea(aArea)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VldAtvºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Valida se o tipo de atividade e cobravel                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096VldAtv(cCodAtv)
Local lRet     := .T.
Local aArea    := GetArea()

Default cCodAtv := FwFldGet('NTJ_CTPATV')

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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VldRelºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Validacao para impedir que seja informado um relatorio     º±±
±±º          ³ desabilitado para este usuario                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096VldRel(cTabela)
Local lRet    := .T.
Local aArea   := GetArea()
Local cCodRel := ""
Local cCodCli := ""
Local cLojCli := ""

	Do Case
	Case cTabela == "NXA"
		cCodRel := FwFldGet('NXA_TPREL')
		cCodCli := FwFldGet('NXA_CCLIEN')
		cLojCli := FwFldGet('NXA_CLOJA')
	Case cTabela == "NXG"
		cCodRel := FwFldGet('NXG_CRELAT')
		cCodCli := FwFldGet('NXG_CLIPG')
		cLojCli := FwFldGet('NXG_LOJAPG')
	Case cTabela == "NXP"
		cCodRel := FwFldGet('NXP_CRELAT')
		cCodCli := FwFldGet('NXP_CLIPG')
		cLojCli := FwFldGet('NXP_LOJAPG')
	End Case

	NUA->( dbSetOrder( 1 ) ) //NUA_FILIAL+NUA_CCLIEN+NUA_CLOJA+NUA_CTPREL
	If NUA->( dbSeek( xFilial('NUA') + cCodCli + cLojCli + cCodRel ) )
		lRet := .F.
		JurMsgErro( STR0050 ) //'Este Relatório está desabilitado para este cliente, informe um relatório que não esteja desabilitado'
	EndIf

	NRJ->( dbSetOrder( 1 ) ) //NRJ_FILIAL+NRJ_COD
	If NRJ->( dbSeek( xFilial('NRJ') + cCodRel ) )
		If NRJ->NRJ_ATIVO == "2"
			lRet := .F.
			JurMsgErro( STR0125 ) //"Este Relatório está inativo, informe um relatório que esteja ativo!"
		EndiF
	EndIf

	RestArea(aArea)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096FilRelºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Filtro para não permitir exibir relatorios que estejam     º±±
±±º          ³ desabilitados para o cliente do contrato                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096FilRel(cCodRel, cCodCli, cLojCli)
Local lRet      := .T.
Local aArea     := GetArea()

Default cCodRel := NRJ->NRJ_COD

If IsInCallStack("JURA202") .Or. IsInCallStack("JURA033")
	Default cCodCli := FwFldGet('NXG_CLIPG')
	Default cLojCli := FwFldGet('NXG_LOJAPG')
ElseIf IsInCallStack("JURA204")
	Default cCodCli := FwFldGet('NXA_CLIPG')
	Default cLojCli := FwFldGet('NXA_LOJPG')
Else
	Default cCodCli := FwFldGet('NXP_CLIPG')
	Default cLojCli := FwFldGet('NXP_LOJAPG')
EndIf

NUA->( dbSetOrder( 1 ) ) //NUA_FILIAL+NUA_CCLIEN+NUA_CLOJA+NUA_CTPREL
If NUA->( dbSeek( xFilial('NUA') + cCodCli + cLojCli + cCodRel ) )
	lRet := .F.
EndIf

RestArea(aArea)

Return( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³j096WhenCsºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Permite a digitacao ou nao do campo de caso de acordo com  º±±
±±º          ³o paramatro MV_JCASO1                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096WhenCs(cCodCli, cLojCli, cCodCaso)
Local lRet     := .T.
Local cMvJCaso := GetMv('MV_JCASO1',.F.,'1') //Determina se o caso é por cliente (1) ou independente de cliente (2)

If 'JURA096' $ Upper( FunName() )

	Default cCodCli  := FwFldGet('NUT_CCLIEN')
	Default cLojCli  := FwFldGet('NUT_CLOJA')
	Default cCodCaso := FwFldGet('NUT_CCASO')

	If cMvJCaso == '1' .and. ( Empty(cCodCli) .Or. Empty(cLojCli) )
		lRet := .F.
	EndIf

EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VldCasºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³-Valida o Caso amarrado ao contrato                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096VldCas(cCodCaso, cCodCli, cLojCli, cLitis)
Local lRet     := .T.
Local aArea    := GetArea()
Local cMvJCaso := GetMv('MV_JCASO1',.F.,'1') //determina se o caso é por cliente (1) ou independente de cliente (2)
Local cChave   := ""
Local cContr   := ""
Local cTpHon   := ""
Local cAtivo   := ""

Default cCodCli  := FwFldGet('NUT_CCLIEN')
Default cLojCli  := FwFldGet('NUT_CLOJA ')
Default cCodCaso := FwFldGet('NUT_CCASO ')

If cMvJCaso == '1'
	NVE->( dbSetOrder( 1 ) ) //NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
	cChave := cCodCli+cLojcli+cCodCaso
Else
	NVE->( dbSetOrder( 3 ) ) //NVE_FILIAL+NVE_NUMCAS+NVE_SITUAC
	cChave := cCodCaso+"1"
EndIf
If NVE->( MsSeek( xFilial('NVE')+cChave ) )

	//Verificar tipo se tipo de honorario é por hora e se esta vinculado a outro contrato.
	If lRet
		cContr := FwFldget("NT0_COD")
		cTpHon := FwFldget("NT0_CTPHON")
		cAtivo := FwFldget("NT0_ATIVO")
		lRet := J096VlTpHo(cCodCaso, cContr, cCodCli, cLojCli, cTpHon, cAtivo)
	EndIf
Else
	lRet := .F.
	JurMsgErro(STR0055) //'Caso não cadastrado., Informe um código de Caso já cadastrado!'
EndIf

RestArea(aArea)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VlLitsºAutor  ³Evaldo V. Batista   º Data ³  26/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³VALIDACAO DO CAMPO NT0_LITIS                                º±±
±±ºDesc.     ³-Valida se o tipo de caso informado e Litisconçõrcio        º±±
±±º          ³para um contrato do tipo litisconsórcio não pode ser gravadoº±±
±±º          ³casos que não sejam litisconsorcio.                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096VlLits()
Local aArea     := GetArea()
Local oModel    := FwModelActive()
Local oModelNUT := oModel:GetModel('NUTDETAIL')
Local nQtdLine  := oModelNUT:GetQtdLine()
Local cMvJCaso  := GetMv('MV_JCASO1',.F.,'1') //determina se o caso é por cliente (1) ou independente de cliente (2)
Local lRet      := .T.
Local nI        := 0
Local cChave    := ''
Local cMsg      := ''
Local cFiltro   := ''
Local bFiltro   := {|| }

If !oModelNUT:IsEmpty()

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
				If !NVE->( MsSeek( xFilial('NVE')+cChave ) )
					lRet := .F.
					cMsg := STR0058+oModelNUT:GetValue('NUT_CCASO', nI)+STR0059 //'Código de CASO inválido: '###', este caso não está cadastrado!'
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096VlTpHoºAutor  ³Evaldo V. Batista   º Data ³  30/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³VALIDACAO DE CASO X TIPO DE HONORARIO                       º±±
±±ºDesc.     ³-Impede que seja informado casos amarrados a contratos por  º±±
±±º          ³cobranca por hora em outro contrato com cobranca por hora   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function J096VlTpHo(cCodCaso, cContr, cCodCli, cLojCli, cTipHon, cAtivo)
Local aArea    := GetArea()
Local cAlias   := GetNextAlias()
Local lRet     := .T.
Local cQuery   := ''
Local cMsgErr  := ''
Local cVirgula := ", "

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
			JurMsgErro( STR0060+AllTrim(cCodCaso)+STR0061+AllTrim(cContr)+STR0062+CRLF+STR0063+cMsgErr ) //'O caso '###' não pode ser vinculado ao contrato '###' porque já faz parte de outros(s) contrato(s) com faturamento por Hora! '###'Contrato(s) Vinculado(s) ao caso: '
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VDespTab
Função utilizada para validar se o caso já esta associado a algum outro contrato q cobre Despesa ou Tabelado

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 01/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096VDespTab(cCliente, cLoja, cCaso)
Local aArea     := GetArea()
Local cAlias    := ""
Local lRet      := .T.
Local cQuery    := ""
Local cMsgErrTB := ""
Local cMsgErrDP := ""
Local cMsgErr   := ""
Local cContrato := FwFldGet('NT0_COD')
Local cCobTab   := FWFldGet("NT0_SERTAB")
Local cCobDes   := FWFldGet("NT0_DESPES")
Local cAtivo    := FWFldGet("NT0_ATIVO")
Local cVirgula  := ", "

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
	cQuery +=    " AND NUT.NUT_CLOJA = '"+cLoja+"' "
	cQuery +=    " AND NUT.NUT_CCASO = '"+cCaso+"' "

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
			cMsgErr += STR0060+AllTrim(cCaso)+STR0061+AllTrim(cContrato)+STR0076+CRLF+STR0063+cMsgErrTB //'O caso '###' não pode ser vinculado ao contrato '###' porque já faz parte de outros(s) contrato(s) quem cobrem despesa! '###'Contrato(s) Vinculado(s) ao caso: '
			cMsgErr := substr(cMsgErr,1,Len(cMsgErr)-Len(cVirgula))+'.'+CRLF
		EndIf

		If !Empty(cMsgErrDP)
			cMsgErr += Iif(!Empty(cMsgErrTB),CRLF,"")+ STR0060+AllTrim(cCaso)+STR0061+AllTrim(cContrato)+STR0075+CRLF+STR0063+cMsgErrDP //'O caso '###' não pode ser vinculado ao contrato '###' porque já faz parte de outros(s) contrato(s) quem cobrem tabelado! '###'Contrato(s) Vinculado(s) ao caso: '
			cMsgErr := substr(cMsgErr,1,Len(cMsgErr)-Len(cVirgula))+'.'
		EndIf
		If !Empty(cMsgErr)
			JurMsgErro(cMsgErr)
		EndIf
	EndIf

EndIf
	RestArea( aArea )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³J096FilCtrºAutor  ³Evaldo V. Batista   º Data ³  30/11/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³VALIDACAO DE CASO X TIPO DE HONORARIO                       º±±
±±ºDesc.     ³ Efetua Filtro de Contrados conforme a condicao do contrato º±±
±±º          ³-se nao for litisconsorcio, exibir somente contratos do     º±±
±±º          ³grupo de clientes do contrato atual                         º±±
±±º          ³                                                            º±±
±±º          ³- se for litisconsorcio, pode vincular qualquer contrato do º±±
±±º          ³tipo litisconsorcio                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function J096FilCtr(cTipCtr) //Tipo do contrato atual
Local cRet    := "@#@#"
Local cGrpCli := FwFldGet('NT0_CGRPCL')
Local cCodCli := FwFldGet('NT0_CCLIEN')
Local cLojCli := FwFldGet('NT0_CLOJA ')

cRet := "@#((NT0->NT0_CCLIEN == '"+cCodCli+"' .AND. NT0->NT0_CLOJA == '"+cLojCli+"') .OR. NT0->NT0_CGRPCL == '"+cGrpCli+"')@#"

Return( cRet )

Function J096CHAV()
Local lRet    := .F.
Local cCampo  := AllTrim(ReadVar())
Local aArea   := GetArea()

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
Função utilizada para verificar validar o When do campo de tipo de Faturamento

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 02/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096WhenTP()
Local lRet      := .T.
Local aArea     := GetArea()
Local oModel    := FwModelActive()
Local oModelNUT := oModel:GetModel('NUTDETAIL')
Local nQtdLine  := 0
Local nDeleteds := 0
Local nI        := 0

IF ALTERA .And. !oModelNUT:IsEmpty()

	nQtdLine := oModelNUT:GetQtdLine()

	For nI := 1 To nQtdLine
		If oModelNUT:IsDeleted(nI)
			nDeleteds++
		EndIf
	Next

	If !nDeleteds == nQtdLine //.And. NT0->NT0_TPFAT == '1' .And. J096VlLits() // JAX: Comentado devido a inutilização do campo NT0_TPFAT
		lRet := .F.
	EndIf

EndIF

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96TPHPAut
Função utilizada para verificar se o tipo de honorários gera parcelas automáticas

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 19/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96TPHPAut(cTpHonor)
Local lRet   := .F.
Local aArea  := GetArea()

Default cTpHonor := FwFldGet('NT0_CTPHON')

lRet := JURGETDADOS('NRA',1, xFilial('NRA')+cTpHonor,'NRA_PARCAT') == "1"

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96CalcCDF
Função utilizada para calcular o valor base da parcela fixa quando o
tipo de faixa de faturamento for Quantidade de Casos (Partido, Ocorrência e
Pré-definido).
Usada também na JURA203C para recálculo do valor base no momento da inserção
da parcela fixa na fila de emissão.

@Return nValor	 	Valor atualizado da parcela

@author Felipe Bonvicini Conti
@since 19/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96CalcCDF(oModel, cSequen)
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local oModelNUT  := oModel:GetModel('NUTDETAIL') // Relacionamento Caso x Contrato
Local oModelNT1  := oModel:GetModel('NT1DETAIL') // Vencimentos
Local oModelNTR  := oModel:GetModel('NTRDETAIL') // Faixa de valores
Local nQtdNTR    := oModelNTR:GetQtdLine()
Local nQtdNUT    := oModelNUT:GetQtdLine()
Local nLnOldNT1  := oModelNT1:GetLine()
Local nQtdLnNUT  := nQtdNUT
Local nLnOldNUT  := oModelNUT:GetLine()
Local nLnOldNTR  := oModelNTR:GetLine()
Local oStructNT1 := oModelNT1:GetStruct()
Local nValor     := 0
Local nDif       := 0
Local nI         := 0
Local nQtdCasPro := 0
Local nQtdNT1    := 0
Local aValores   := {}
Local cNT1Descri := ""
Local lCanDelNT1 := oModelNT1:CanDeleteLine()
Local lCanUptNT1 := oModelNT1:CanUpdateLine()
Local lCanInsNT1 := oModelNT1:CanInsertLine()

Default cSequen  := ""

If JUR96FAIXA(oModelNT0:GetValue('NT0_CTPHON')) .And. !oModelNUT:IsEmpty() .And. oModelNT1:Length(.T.) > 0 .And. oModelNT1:GetValue("NT1_SITUAC") == "1"

	If !Empty(cSequen)
		nQtdNT1   := oModelNT1:GetQtdLine()
		For nI := 1 To nQtdNT1
			If oModelNT1:IsDeleted(nI)
				Loop
			EndIf
			If oModelNT1:GetValue("NT1_SEQUEN", nI) == cSequen
				oModelNT1:GoLine(nI)
				Exit
			EndIf
		Next nI
	EndIf

	If NT0->(ColumnPos( "NT0_CASPRO" )) > 0 .And. oModelNT0:GetValue('NT0_CASPRO') == "1" //Casos
		For nI := 1 To nQtdLnNUT
			If oModelNUT:IsDeleted(nI) .Or. ;
					!J96ConsCaso(oModelNUT:GetValue("NUT_CCLIEN",nI),oModelNUT:GetValue("NUT_CLOJA",nI),oModelNUT:GetValue("NUT_CCASO",nI))
				nQtdNUT--
			EndIf
		Next nI
		nQtdCasPro := nQtdNUT
	Else // Processos - Utiliza função do SIGAJURI que retorna o número de processos, considerando os parâmetros passados
		nQtdCasPro   := JurQtdProc(oModelNT1:GetValue('NT1_DATAIN'), oModelNT1:GetValue('NT1_DATAFI'), .T. /*Em andamento*/, oModelNT0:GetValue('NT0_FXABM') == "1", oModelNT0:GetValue('NT0_FXENCM') == "1", oModelNT0:GetValue('NT0_COD'))
	EndIf

	If nQtdCasPro > 0
		Do Case
		Case oModelNT0:GetValue("NT0_TPFX") == "1" // Estática
			aValores := JFindMdlM(oModelNTR, ;
				"FwFldGet('NTR_VLINI') <= "+AllTrim(STR(nQtdCasPro))+" .And. FwFldGet('NTR_VLFIM') >= "+AllTrim(STR(nQtdCasPro)), ;
				{"NTR_VALOR","NTR_TPVL"})
			If !Empty(aValores)
				nValor := aValores[1]
				If aValores[2] == "2"
					nValor := nValor * nQtdCasPro
				EndIf
			EndIf

		Case oModelNT0:GetValue("NT0_TPFX") == "2" // Progressiva
			For nI := 1 To nQtdNTR
				Iif(nI > 1, nDif := 1, nDif := 0)
				If !oModelNTR:IsDeleted(nI)
					If oModelNTR:GetValue('NTR_VLINI',nI) <= oModelNTR:GetValue('NTR_VLFIM',nI) .And. oModelNTR:GetValue('NTR_VLINI',nI) <= nQtdCasPro
						If oModelNTR:GetValue("NTR_TPVL",nI) == "2" //Valor Unitário
							If nQtdCasPro <= oModelNTR:GetValue('NTR_VLFIM',nI)
								nValor += ((nQtdCasPro - (oModelNTR:GetValue('NTR_VLINI',nI) - nDif)) * oModelNTR:GetValue("NTR_VALOR",nI))
							Else
								nValor += ((oModelNTR:GetValue('NTR_VLFIM',nI) - (oModelNTR:GetValue('NTR_VLINI',nI) - nDif)) * oModelNTR:GetValue("NTR_VALOR",nI))
							EndIf
						Else
							nValor += oModelNTR:GetValue("NTR_VALOR",nI) //Valor Fixo
						EndIf
					EndIf
				EndIf
			Next
		End Case
	EndIf

	// Gravação dos valores
	J096SetNo(oModelNT1, .F.)
	oStructNT1:setProperty("NT1_VALORB", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
	oStructNT1:setProperty("NT1_VALORA", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
	oModelNT1:SetValue("NT1_VALORB", nValor)
	oModelNT1:SetValue("NT1_QTDADE", nQtdCasPro)
	cNT1Descri := Iif(oModelNT0:GetValue('NT0_CASPRO') == "1", STR0220, STR0221) //"Quantidade de casos: ", "Quantidade de processos:"
	oModelNT1:SetValue("NT1_DESCRI", oModelNT1:GetValue("NT1_DESCRI") + CRLF + cNT1Descri + Alltrim(Str(nQtdCasPro)))

	If Empty(nValor)
		Alert(STR0170) // "Não foi possível calcular o valor da parcela. Verifique se há faixas cadastradas e/ou casos/processos para o período da parcela."
	EndIf

Else
	Alert(STR0084) // "Só é possivel calcular parcelas pendentes!"
EndIf

oModelNT1:GoLine(nLnOldNT1)
oModelNUT:GoLine(nLnOldNUT)
oModelNTR:GoLine(nLnOldNTR)

// Retorna os valores padrões
oModelNT1:SetNoDeleteLine(!lCanDelNT1)
oModelNT1:SetNoInsertLine(!lCanInsNT1)
oModelNT1:SetNoUpdateLine(!lCanUptNT1)

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J96ConsCaso
Função utilizada para verificar se o caso deve entrar ou não no cálculo
de Quantidade de Casos, considerando sua data de entrada/encerramento.

@Param  cCliente  Cliente do Caso a ser consultado
@Param  cLoja     Loja do Caso a ser consultado
@Param  cCaso     Caso a ser consultado

@Return lRet      .T./.F. Considera ou não

@author Cristina Cintra
@since 13/07/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96ConsCaso(cCliente, cLoja, cCaso)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNVE  := NVE->(GetArea())
Local lFxAber   := FwFldGet("NT0_FXABM")  == '1' //Considera casos abertos no mês de referência
Local lFxEnce   := FwFldGet("NT0_FXENCM") == '1' //Considera casos encerrados no mês de referência
Local dDTRefIni := FwFldGet("NT1_DATAIN")
Local dDTRefFim := FwFldGet("NT1_DATAFI")

If Empty(dDTRefIni) .Or. Empty(dDTRefFim)
	lRet := .F.
EndIf

If lRet
	NVE->(dbSetOrder(1))
	If NVE->(dbSeek(xFilial('NVE')+cCliente+cLoja+cCaso)) .And. (NVE->NVE_ENCHON = '2')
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
/*/{Protheus.doc} J096TemCpo
Função utilizada para validar se o contrato terá faixa de faturamento

@Param  nBotao Botão a ser validado como base para a validação (Faixa de Valores ou Condições de Faturamento)
@Param  lShowMsg  Exibe ou não mensagem quanto ao tipo de honorário

@Return nAt	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 25/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096TemCpo(nBotao, lShowMsg)
Local lTemCpo := .F.
Local nAt     := 0
Local nI      := 0

Default lShowMsg := .T.

If ( nAt := aScan( aCpoBotoes, { |x| x[CTPHON] == FwFldGet('NT0_CTPHON') .AND. X[BOTAO] == nBotao } ) ) == 0
	ApMsgStop( STR0017 + FwFldGet('NT0_CTPHON') + STR0018 ) //### //"Não existe configuração de relacionamento de campos para o tipo de contrato "###" e este botão ou o tipo não foi informado."
	Return 0
EndIf

For nI := 1 To Len( aCpoBotoes[nAt][CONFIG] )
	If ( lTemCpo := Iif( aCpoBotoes[nAt][CONFIG][nI][VISIV], .T.,  lTemCpo ) )
		Exit
	EndIf
Next

If !lTemCpo
	Iif(lShowMsg, ApMsgStop( STR0027 ), ) //"Não há campos a serem utilizados para este tipo de honorários"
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

@Param cCodCont			Código do Contrato

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096REVAL(cCodCont)
Local lRet := .F.
	MsgRun(STR0209, ,{|| lRet := JA096REVTS(cCodCont) } ) //"Revalorizando TS"
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096REVTS
Revaloriza os Time-Sheets dos casos do contrato

@Param cCodCont			Código do Contrato

@author Jacques Alves Xavier
@since 08/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096REVTS(cCodCont)
Local aArea       := GetArea()
Local aAreaNUE    := NUE->(GetArea())
Local cQuery      := ""
Local cQueryRes   := ""
Local oModel      := FwModelActive(,.T.)
Local lOk         := .T.
Local lRet        := .T.
Local lLock       := .F.
Local cMsg        := ""
Local aResult     := {}
Local aTimeSheets := {}
Local aTsOk       := {}
Local lTemPreFat  := .F.
Local lTodosTSBloq:= .T.
Local nI          := 0
Local cCodTS      := ""
Local cCodTSPre   := ""
Local lLiberaTudo := .F.
Local lLibAltera  := .F.
Local aRetBlqTS   := {}
Local lLCPRE    := JurGetDados ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_LCPRE") == "1"

If ApMsgYesNo(STR0089) //"Deseja revalorizar os Time-Sheets dos casos do contrato selecionado?"
	lLock := LockByName("SIGAPFS_CONTR_"+cCodCont+"_TIMESHEET", .T., .T., /*lMayIUseDisk*/)

	If lLock
		cQuery    := " SELECT NUE_CPREFT, NUE.R_E_C_N_O_  NUERECNO, NUE_DATATS, NUE_COD "
		cQuery    +=    " FROM " + RetSqlName("NUE") + " NUE "
		cQuery    +=    " WHERE NUE.D_E_L_E_T_ = ' ' "
		cQuery    +=      " AND NUE.NUE_FILIAL = '" + xFilial( "NT0" ) +"' "
		cQuery    +=      " AND NUE.NUE_SITUAC = '1' "
		cQuery    +=      " AND EXISTS ( SELECT NUT.R_E_C_N_O_ "
		cQuery    +=                   " FROM " + RetSqlName("NUT") + " NUT "
		cQuery    +=                   " WHERE NUT.D_E_L_E_T_ = ' ' "
		cQuery    +=                     " AND NUT.NUT_FILIAL = '" + xFilial( "NT0" ) +"' "
		cQuery    +=                     " AND NUT.NUT_CCONTR = '" + cCodCont + "' "
		cQuery    +=                     " AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN "
		cQuery    +=                     " AND NUT.NUT_CLOJA  = NUE.NUE_CLOJA "
		cQuery    +=                     " AND NUT.NUT_CCASO  = NUE.NUE_CCASO ) "

		cQuery := ChangeQuery(cQuery)
		cQueryRes := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQueryRes,.T.,.T.)

		TcSetField((cQueryRes),"NUE_DATATS","D",8,0)


		While !(cQueryRes)->(EOF())
			Aadd(aTimeSheets,{(cQueryRes)->NUE_DATATS,(cQueryRes)->NUE_CPREFT,(cQueryRes)->NUE_COD,(cQueryRes)->NUERECNO})
             //                      1                              2                       3                4
			(cQueryRes)->( dbSkip() )
		EndDo

		(cQueryRes)->(dbCloseArea())

		For nI := 1 To Len(aTimeSheets)
			lOk := .F.

			aRetBlqTS :=  JBlqTSheet(aTimeSheets[nI,1])  // Parâmetro da função: Data do Timesheet
			lLiberaTudo   := aRetBlqTS[1]
			lLibAltera    := aRetBlqTS[3]
			If lLiberaTudo .And. lLibAltera
				lTodosTSBloq := .F.
				lOk          := .T.
			EndIf

			If lOk .And. !Empty(aTimeSheets[nI,2])
			  lOk := !(JurGetDados("NX0", 1, xFilial("NX0") + aTimeSheets[nI,2], "NX0_SITUAC") $ "C|F")
			  If !lOk
			  	cCodTSPre +=  aTimeSheets[nI,3] + CRLF
			  EndIf
			ElseIf !lOk
				cCodTS +=  aTimeSheets[nI,3] + CRLF  // Código dos times sheets que não há permissão para alterar.
			EndIf

			If lOk
				If !Empty(aTimeSheets[nI,2]) // Numero de Pré-fatura preenchido?
					If lLCPRE
						If lTemPreFat := ApMsgYesNo(STR0085) // "Existe pré-fatura para este Contrato. Deseja apagar a pré-fatura para efetuar a alteração?."
							If ASCAN(aTsOk, aTimeSheets[nI,2] ) == 0
								If JA202CANPF(aTimeSheets[nI,2])
									J202HIST('5', aTimeSheets[nI,2] , JurUsuario(__CUSERID))	//Insere o Histórico na pré-fatura // (cQueryRes)->NUE_CPREFT
									NUE->(DBGoTo(aTimeSheets[nI,4]))
									RecLock( 'NUE', .F. )
									NUE->NUE_CPREFT := ''
									NUE->(MsUnlock())
									//Grava na fila de sincronização a alteração
									J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
									lOk := .T.
									Aadd(aTsOk,aTimeSheets[nI,4])
								EndIf
							EndIf
						EndIf
					EndIf
				Else
					Aadd(aTsOk,aTimeSheets[nI,4])
				EndIf
			EndIf
		Next

		If lTodosTSBloq .And. Len(aTimeSheets) > 0
			cMsg := STR0206 + CRLF + cCodTS // "Você não tem permissão para alterar os seguintes Time Sheets: "
		Else
			dbSelectarea('NUE')

			For nI := 1 To Len(aTsOk)
				NUE->(DbGoTo(aTsOk[nI]))
				If NUE->NUE_SITUAC == '1'
					PtInternal(1, "JA096REVTS: Reval TS - "+NUE->NUE_COD )
				// Revaloriza TS - não considera o parâmetro
					aResult:= JURA200(NUE->NUE_COD, NUE->NUE_CPART2, NUE->NUE_CCLIEN, NUE->NUE_CLOJA, NUE->NUE_CCASO, NUE->NUE_ANOMES)

					If Empty(aResult[1])
						lRet := .F.
						cCodTS += NUE->NUE_COD + CRLF //JurMsgErro( STR0025 ) // Erro na valorização do Time Sheet
					Else
						If (oModel == NIL) .OR. (oModel != NIL .AND. (oModel:GetOperation() == 3  .OR.  oModel:GetOperation() == 4 ))
							RecLock("NUE",.F.)
							NUE->NUE_CMOEDA := aResult[1]
							NUE->NUE_VALORH := aResult[2]
							NUE->NUE_VALOR  := aResult[2] * NUE->NUE_TEMPOR
							NUE->(MsUnlock())
							//Grava na fila de sincronização a alteração
							J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
						EndIf
					EndIf
				EndIf
			Next
		EndIf
		PtInternal(1, "JA096REVTS: Reval TS - OK" )
		lRet := UnLockByName("SIGAPFS_CONTR_"+cCodCont+"_TIMESHEET", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If !Empty(cCodTSPre)
		MsgAlert(STR0226 + CRLF + cCodTSPre) // "Os seguintes Time Sheets não foram revalorizados pois estão vinculados a pré-fatura em processo de revisão: "
	EndIf

	If !lTodosTSBloq
		If !Empty(cCodTS)
			JurErrLog(STR0207 + CRLF + cCodTS) // "Alguns Time Sheets não foram revalorizados. Você não tem permissão para alterar os seguintes Time Sheets: "
		EndIf
	Else
		JurErrLog(cMsg, STR0156) // "Os Time Sheets não foram revalorizados"
	EndIf

	If lRet .And. !lTodosTSBloq .And. Empty(cCodTSPre)
		MsgInfo(STR0117) // "Time Sheet revalorizado"
	EndIf

EndIf

RestArea( aAreaNUE )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96CorrCDF
Função utilizada para corrigir o valor.

@Param  oModel modelo de dados do cadastro de contratos

@Obs     Ao realizar manutenção da rotina, verificar a rotina original J201ECorrF

@author Felipe Bonvicini Conti
@since 09/04/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96CorrCDF(oModel)
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local oModelNT1  := oModel:GetModel('NT1DETAIL') // Vencimentos
Local cTpHon     := oModelNT0:GetValue('NT0_CTPHON')
Local nValor     := 0
Local cTabela    := ""
Local nValorBase := 0
Local nValorAtu  := 0
Local lAutomatic := J96TPHPAut(cTpHon) //Indica se a geração das parcelas é automática ou manual
Local nI         := 0
Local nQtdNT1    := 0
Local nLineNT1   := 0
Local aResult    := {}
Local lRet       := .T.
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01' )

/* Quando o tipo for geração automática será atualizado o valor no contrato e em todas as parcelas pendentes considerando o seu período
Já quando for manual, será atualizada apenas a parcela em que o usuário estiver posicionado e o valor atual no contrato.
*/

lRet := J96VerPreFat(oModel)

If lRet .And. !oModelNT1:IsEmpty() .And. !oModelNT0:GetValue("NT0_TPCORR") == "1"

	nLineNT1 := oModelNT1:GetLine()

	If lAutomatic
		cTabela := "NT0"
		nValorBase := oModelNT0:GetValue("NT0_VLRBAS")
	Else
		If !oModelNT1:IsDeleted() .And. oModelNT1:GetValue("NT1_SITUAC") == "1" //Parcela Pendente
			cTabela := "NT1"
			nValorBase := oModelNT1:GetValue("NT1_VALORB")
		Else
			ApMsgStop(STR0090) //"Só é possivel corrigir parcelas pendentes!"
		EndIf
	EndIf

	If !Empty(cTabela)

		If lAutomatic
			aResult := JFindMdl(oModelNT1,"NT1_SITUAC","1",{"POSICAO"})
			IF !Empty(aResult)
				oModelNT1:goLine(aResult[1])
			Else
				ApMsgStop(STR0100) // "Não foi possivel encontrar parcela pendente."
				Return Nil
			EndIf
			J096SetNo(oModelNT1, .F.)

			nQtdNT1 := oModelNT1:GetQtdLine()
			For nI := oModelNT1:GetLine() To nQtdNT1

				If !oModelNT1:IsDeleted(nI) .And. oModelNT1:GetValue("NT1_SITUAC", nI) == '1'

					nValorAtu := 0

					If Iif(Empty(oModelNT1:GetValue("NT1_CMOEDA", nI)), oModelNT0:GetValue("NT0_CMOEF"), oModelNT1:GetValue("NT1_CMOEDA", nI)) == cMoedaNac  //Só Faz a correção da parcela se o valor for em moeda nacional.

						nValorAtu := JCorrIndic(nValorBase, ;
							oModelNT0:GetValue("NT0_DTBASE"), ;
							oModelNT1:GetValue("NT1_DATAVE", nI), ;
							oModelNT0:GetValue("NT0_PERCOR"), ;
							oModelNT0:GetValue("NT0_CINDIC"), ;
							"V")
					Else
						nValorAtu := oModelNT1:GetValue("NT1_VALORB", nI)
					EndIF

				EndIf

				// Ajusta o valor da parcela quando se tratar de Misto
				If oModelNT0:GetValue('NT0_FIXEXC') == '2' .And. !Empty(oModelNT0:GetValue('NT0_PEREX')) .And. !Empty(oModelNT0:GetValue('NT0_PERFIX'))
					nValorAtu := nValorAtu / (oModelNT0:GetValue('NT0_PEREX') / oModelNT0:GetValue('NT0_PERFIX'))
				EndIf
				If !Empty(oModelNT0:GetValue('NT0_PERCD'))
					nValorAtu := nValorAtu - ( nValorAtu * ( oModelNT0:GetValue('NT0_PERCD') / 100 ) )
				EndIf

				If !Empty(nValorAtu)
					oModelNT1:goLine(nI)
					oModelNT1:LoadValue( "NT1_VALORA", nValorAtu )
					oModelNT1:LoadValue( "NT1_DATAAT", Date() )
				EndIf

			Next nI

			// Preenche o valor base atualizado do contrato
			nValorAtu := JCorrIndic(nValorBase,   ;
				oModelNT0:GetValue("NT0_DTBASE"), ;
				Nil, ;
				oModelNT0:GetValue("NT0_PERCOR"), ;
				oModelNT0:GetValue("NT0_CINDIC"), ;
				"V")

			If !Empty(nValorAtu)
				oModelNT0:LoadValue( "NT0_VALORA", nValorAtu )
				oModelNT0:LoadValue( "NT0_DATAAT", Date() )
			EndIf

		Else // Correção monetaria de uma unica parcela

			If !oModelNT1:IsDeleted() .And. oModelNT1:GetValue("NT1_SITUAC") == '1'

				If Iif(Empty(oModelNT1:GetValue("NT1_CMOEDA")), oModelNT0:GetValue("NT0_CMOEF"), oModelNT1:GetValue("NT1_CMOEDA")) == cMoedaNac  //Só Faz a correção da parcela se o valor for em moeda nacional.

					nValorAtu := JCorrIndic(nValorBase,   ;
				oModelNT0:GetValue("NT0_DTBASE"), ;
				oModelNT1:GetValue("NT1_DATAVE"), ;
				oModelNT0:GetValue("NT0_PERCOR"), ;
				oModelNT0:GetValue("NT0_CINDIC"), ;
				"V")

					If !Empty(nValorAtu)
						oModelNT1:LoadValue( "NT1_VALORA", nValorAtu )
						oModelNT1:LoadValue( "NT1_DATAAT", Date() )

						// Preenche o valor base atualizado do contrato
						nValorAtu := JCorrIndic(oModelNT0:GetValue("NT0_VLRBAS"),   ;
							oModelNT0:GetValue("NT0_DTBASE"), ;
							Nil, ;
							oModelNT0:GetValue("NT0_PERCOR"), ;
							oModelNT0:GetValue("NT0_CINDIC"), ;
							"V")
					Else
						nValorAtu := oModelNT1:GetValue("NT1_VALORB", nI)
					EndIf

					If !Empty(nValorAtu)
						oModelNT0:LoadValue( "NT0_VALORA", nValorAtu )
						oModelNT0:LoadValue( "NT0_DATAAT", Date() )
					EndIf

				EndIf

			EndIF

			oModelNT1:goLine(nLineNT1)

			If lAutomatic
				J096SetNo(oModelNT1, .T.)
			EndIf

		EndIF

	EndIf

EndIF

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} J096VLDCP
Função para validar os campos do contrato pelo dicionário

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
	lRet := FwFldGet("NT0_DIAEMI") >= 0 .AND. FwFldGet("NT0_DIAEMI") <= 31
	cMsg := STR0091 //"O dia deve estar entre 0 e 31"

Case cCampo == "NUT_CLOJA"
	If !Empty(FwFldGet('NUT_CCLIEN')) .and. !Empty(FwFldGet('NUT_CLOJA'))
		If !Empty(JURGETDADOS('NUH',1,xFilial('NUH')+FwFldGet('NUT_CCLIEN') + FwFldGet('NUT_CLOJA'),'NUH_COD'))
			If Empty(FwFldGet('NUT_CCLIEN')) .Or. !JAEXECPLAN("NUTDETAIL", "", "NUT_CCLIEN", "NUT_CLOJA", "NUT_CCASO", "NUT_CLOJA")
				lRet := .F.
				cMsg := STR0092 // "O Cliente/Loja inválido"
			EndIf
		Else
			lRet := .F.
			cMsg := STR0092 // "O Cliente/Loja inválido"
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
Função utilizada para validar o intervalo de datas.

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
Função para inicializador padrão

@author Jacques Alves Xavier
@since 13/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096RELA(cCampo)
Local cRet   := ""
Local oModel := FWModelActive()
Local aArea  := GetArea()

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
Função para inicializador padrão

@author Jacques Alves Xavier
@since 14/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA096VLENC()
Local lRet := .T.

If FwFldGet("NT0_DTENC") < FwFldGet("NT0_DTINC")
	lRet := .F.
	JurMsgErro(STR0096) // "A data de encerramento deve ser maior ou igual a data de inclusão."
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096SetNo
Função utilizada para bloquar o grid.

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
@param 		lLoad           Indica se irá carregar
@return 	aRet			Array de linhas do grid

@author Juliana Iwayama Velho
@since 26/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096NUT(oModelGrid,lLoad)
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
Local aArea  := GetArea()
Local cRet   := ''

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
Local aArea := GetArea()
Local cRet  := ''

IF IsInCallStack('JURA162') .Or. (!IsInCallStack('JURA162') .And. !INCLUI)
	cRet := JURGETDADOS("SA1",1,XFILIAL("SA1")+FwFldGet("NT0_CCLIEN")+FwFldGet("NT0_CLOJA"),"A1_NOME")
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096SGCAS
Verifica se os campos  de casos vinculados ao contrato devem ser
preenchidos ao entrar na tela. Utilização
desta rotina ao invés de inicializador padrão em cada campo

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
	ElseIf IsInCallStack('JA096REPLI')//Rotina de replicação de contrato
		JA096SGNT0(NT0->NT0_COD,oModel)
	EndIf
EndIf

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096REPLI
Botão para replicar as informações do contrato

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
Rotina para sugerir as informações do contrato selecionado para a
replicação

@param 	oModel  	Model a ser verificado
@param  cCodCont 	Código do contrato

@author Juliana Iwayama Velho
@since 24/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096SGNT0(cCodCont,oModel)
Local aArea      := GetArea()
Local aAreaNT0   := NT0->(GetArea())
Local aAreaNXP   := NXP->(GetArea())
Local aAreaNVN   := NVN->(GetArea())
Local aAreaNT5   := NT5->(GetArea())
Local aAreaNTK   := NTK->(GetArea())
Local aAreaNTJ   := NTJ->(GetArea())
Local aAreaSX3   := SX3->( GetArea() )
Local oModelNXP  := oModel:GetModel('NXPDETAIL')
Local oModelNVN  := oModel:GetModel('NVNDETAIL')
Local oModelNT5  := oModel:GetModel('NT5DETAIL')
Local oModelNTK  := oModel:GetModel('NTKDETAIL')
Local oModelNTJ  := oModel:GetModel('NTJDETAIL')
Local aNT0       := {}
Local aNXP       := {}
Local aNVN       := {}
Local aNT5       := {}
Local aNTK       := {}
Local aNTJ       := {}
Local aNVN2      := {}
Local lOk        := .T.
Local nPosNXP    := 1
Local nI         := 0
Local nI2        := 0
Local nI3        := 0
Local cCliNVN    := ""
Local cLojNVN    := ""
Local cCliLojOld := ""

NT0->( dbSetOrder( 1 ) )
If NT0->( dbSeek( xFilial( 'NT0' ) + cCodCont ) )
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('NT0'))
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'NT0'
		If !(SX3->X3_CAMPO $ 'NT0_VALORA|NT0_DATAAT')
		aAdd( aNT0, {SX3->X3_CAMPO, NT0->&(SX3->X3_CAMPO), SX3->X3_CONTEXT, SX3->X3_INIBRW})
		EndIf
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
				// Precisa ser adicionado desta forma, pois neste momento ainda não temos a View para fazer o AddIncrementField, apenas o modelo.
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
Tipo de Atividades não cobráveis do cliente/loja do contrato

@Param 	cTabela  	Tabela que será feita a query (NUB / NUC)
@Param  cTipo     Tipo de Retorno (1 = Qtde / 2 = tipos não cobráveis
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
Local aArea   := GetArea()
Local cAlias  := GetNextAlias()
Local cQuery  := ''
Local aRet    := {}

If cTabela = 'NUB'
	// Tipo de Atividade não cobravel no cliente
	If cTipo == '1'
		cQuery := "SELECT COUNT(NUB.R_E_C_N_O_) QTDE " + CRLF
	Else
		cQuery := "SELECT NUB.NUB_CTPATI CODIGO" + CRLF
	EndIf
	cQuery += "  FROM " + RetSqlName('NUB') + " NUB " + CRLF
	cQuery += " WHERE NUB.NUB_FILIAL = '" + xFilial('NUB') + "' " + CRLF
	cQuery += "   AND NUB.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND NUB.NUB_CCLIEN = '" + cCliente + "' " + CRLF
	cQuery += "   AND NUB.NUB_CLOJA = '" + cLoja + "' "

Else
	// Tipo de despesa não cobravel no cliente
	If cTipo == '1'
		cQuery := "SELECT COUNT(NUC.R_E_C_N_O_) QTDE " + CRLF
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
Sugere as informações de cliente no contrato

@author Jacques Alves Xavier
@since 16/09/2010
@version 1.0

@Obs Mantida por compatibilidade, remover apos P12.1.17

/*/
//-------------------------------------------------------------------
Function J096SUGCLI()
Local oModel    := FWModelActive()
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local cClient   := oModelNT0:GetValue("NT0_CCLIEN")
Local cLoja     := oModelNT0:GetValue("NT0_CLOJA")
Local cPart     := ''

	If IsInCallStack('JURA096')
		cPart := JURGETDADOS("NUH",1,xFilial("NUH")+cClient+cLoja,"NUH_CPART")
		If __ReadVar $ "M->NT0_CLOJA"
			If  !oModel:SetValue("NT0MASTER","NT0_SIGLA1", JURGETDADOS("RD0",1,xFilial("RD0")+cPart,"RD0_SIGLA"))
				oModel:SetValue("NT0MASTER","NT0_SIGLA1", Space(TamSx3('NT0_SIGLA1')[1]))
				MsgAlert( STR0159 ) //"Não foi possível sugerir o revisor constante no cliente pois ele está demitido/inativo."
			EndIf

			oModel:SetValue("NT0MASTER","NT0_CMOE", JURGETDADOS("NUH",1,xFilial("NUH")+cClient+cLoja,"NUH_CMOE"))
			oModel:SetValue("NT0MASTER","NT0_CESCR", JURGETDADOS("NUH",1,xFilial("NUH")+cClient+cLoja,"NUH_CESCR2"))
		EndIf
	EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J096SUGVIC
Sugere as informações de cliente no casos vinculados

@author Clóvis Eduardo Teixeira
@since 18/10/2010
@version 1.0

@Obs Mantida por compatibilidade, remover apos P12.1.17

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
If nOpc == 3 .And. !Empty(cClien) .And. !Empty(cLoja)  .And. oModelGrid:IsEmpty() .And. !IsInCallStack("JURA070")
	lRet := oModel:LoadValue( "NUTDETAIL", "NUT_CCLIEN", cClien)
	lRet := oModel:LoadValue( "NUTDETAIL", "NUT_CLOJA", cLoja)
	lRet := oModel:LoadValue( "NUTDETAIL", "NUT_DCLIEN", cDClien)
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA96DPART1
Nome do Revisor na Aba de Caso

@author Clóvis Eduardo Teixeira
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
Validação do contato por cliente/loja pagador

@author Clóvis Eduardo Teixeira
@since 18/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA96VALCON()
Return JURCONTOK('SA1',FwFldGet("NXP_CCONT"),xFilial("SA1")+FwFldGet("NXP_CLIPG")+FwFldGet("NXP_LOJAPG"),"SU5->U5_ATIVO=='1'")

//-------------------------------------------------------------------
/*/{Protheus.doc} J96WOFixo
Função para efetuar WO na parcela de Fixo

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
		ApMsgStop(STR0194) // "Não existem dados para realização do WO."
		lRet := .F.
	EndIf

	If lRet .And. oModel:lModify .and. !lIsJ202 .and. Empty(aObs)
		If ApMsgYesNo(STR0175, STR0150) //# "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela!" ## "ATENÇÃO"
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
					cSQL +=                                     " INNER JOIN " + RetSqlName('NT0') + " NT0 "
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
								JAWOCasInc(cWoCodig, aParcela[nI][1], aParcela[nI][2], aParcela[nI][3], aParcela[nI][4], 0)  // Não preencher o valor do campo valor (NUG_VALOR) na tabela NUG.
							Next
						EndIf

						J203NParc(cContrato) //Cria uma nova parcela conforme o tipo de honorário e condições do contrato.

						ncountWO := 1

						If lTela
							If lRet  // Esta mensagem só pode ser exibida se o WO for efetivado.
								ApMsgInfo(STR0110) // "WO realizado com sucesso!"
							EndIf
						EndIf

					EndIf

					If lRet
						While GetSX8Len()>0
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
					ApMsgStop(STR0108) // "É obrigatório vincular pelo menos um caso "
				EndIf
			EndIf
		Else
			ApMsgStop(STR0109) // "Só será possível efetuar WO em parcelas pendentes."
		EndIf

		If !lIsJ202
			oModel:Deactivate()
			NT0->( DbSetOrder(1) ) // recolocado pois estava deposicionando no commit da alteração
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
Efetua as alterações WO na parcela de Fixo

@param cParcela	Parcela de fixo
@param cPrefat		Número da Pré-fatura
@param cWoCodig
@param lTela      Exibir mensagens na tela (.T./.F.)
@param cContrato    Código do Contrato

@Return lRet

@author Luciano Pereira dos Santos
@since 14/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96WOLanc(cPrefat, cParcela, cWoCodig, lTela, cContrato)
Local lRet        := .T.
Local aArea       := GetArea()
Local aAreaNT1    := NT1->(GetArea())
Local aAreaNX0    := NX0->(GetArea())
local lIsJ202     := IsJura202()
Local lHaMaisLanc := .F.
Local lJVINCTS    := GetMV("MV_JVINCTS",,.F.)
Local cClien      := ""
Local cLoja       := ""
Local dDataIni
Local dDataFim
Local aOrd        := SaveOrd({"NRA","NX0","NX1","NT0","NT1","NUE"})
Local aIncLanc    := {}
Local cNx0SitAnt  := ''
Local cPartLog    := JurUsuario(__CUSERID)

If !Empty(cPrefat) //.and. !lIsJ202  // Esta rotina deve ser compartilhada com o WO de despesas do tipo fixo, a partir da rotina operações de Pré-fatura (JURA202.PRW).
	If NX0->(dbSeek(xFilial('NX0') + cPreFat) )
		If NX0->NX0_SITUAC $ '2|3'  //Pré-Fatura alterável
			NT0->(DbSetOrder(1))
			NT0->(DbSeek(xFilial('NT0')+cContrato))
			cClien := NT0->NT0_CCLIEN
			cLoja  := NT0->NT0_CLOJA

			NRA->(DbSetOrder(1))
			NRA->(DbSeek(xFilial("NRA")+NT0->NT0_CTPHON))
			If NRA->NRA_COBRAF = "1" .And. NRA->NRA_COBRAH == "2"
				lHaMaisLanc := (JurLancPre(cPrefat, .F.) > 0)
			ElseIf NRA->NRA_COBRAF = "1" .And. NRA->NRA_COBRAH == "1"
				lHaMaisLanc := (JurLancPre(cPrefat, .T.) > 0)
			EndIf

			If lHaMaisLanc
				If ApMsgYesNo(STR0180 +AllTrim(cParcela)+STR0181+AllTrim(cPrefat)+STR0182+AllTrim(JurSitGet(NX0->NX0_SITUAC))+STR0187) // "A parcela '" ### "' está vinculada a pré-fatura '" ### "' com a situação '" ### "', a situação da pré-fatura ficará como alterada! Deseja continuar?”
					cNx0SitAnt := NX0->NX0_SITUAC
					RecLock("NX0",.F.)
					NX0->NX0_SITUAC := '3'
					NX0->NX0_USRALT := JurUsuario(__CUSERID)
					NX0->NX0_DTALT  := date()
					NX0->(MsUnlock())
					NX0->(DbCommit())

					If cNx0SitAnt != '3'
						J202HIST('99', NX0->NX0_COD, cPartLog, I18N(STR0227, {cParcela,cContrato})) // "Efetuado WO da parcela '#1' no contrato '#2'."
					EndIf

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
							//Grava na fila de sincronização a alteração
							J170GRAVA("NT0", xFilial("NT0") + NT1->NT1_CCONTR, "4")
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
								//Grava na fila de sincronização a alteração
								J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
							EndIf

							NUE->(DbSkip())
						EndDo

						JACanVinc("FX", cPrefat, cParcela ) // Cancela o vínculo da parcela com a pré-fatura
						JACanVinc("TS", cPrefat, cParcela ) // Cancela o vínculo da parcela com TimeSheet

						JAUSALANC('NT1', cParcela, '3', cWoCodig, __CUSERID,aIncLanc) // Cria o histórico de WO de Fixo
					EndIf
					lRet := .T.
				Else
					lRet := .F.
				EndIf
			Else
				If ApMsgYesNo(STR0180 +AllTrim(cParcela)+STR0181+AllTrim(cPrefat)+STR0182+AllTrim(JurSitGet(NX0->NX0_SITUAC))+STR0188) // "A parcela '" ### "' está vinculada a pré-fatura '" ### "' com a situação '" ### "', a situação da pré-fatura ficará como alterada! Deseja continuar?”
					aIncLanc := {}
					NT1->( dbSetOrder( 1 ) ) //NT1_FILIAL+NT1_SEQUEN
					If NT1->( dbseek( xFilial('NT1') + cParcela ) )
						Aadd(aIncLanc,NT1->NT1_CMOEDA)
						RecLock('NT1',.F.)
						NT1->NT1_SITUAC := "2"
						NT1->NT1_CPREFT := ""
						NT1->(MsUnLock())
						NT1->(DbCommit())
						// Grava na fila de sincronização a alteração
						J170GRAVA("NT0", xFilial("NT0") + NT1->NT1_CCONTR, "4")
					EndIf

					If JA202CANPF(cPrefat)
						J202HIST('5', cPrefat, JurUsuario(__CUSERID))	// Insere o Histórico na pré-fatura
					EndIf

					If lTela
						ApMsgStop( I18N(STR0178, {cPrefat}) ) // # "A pré-fatura #1 foi cancelada por não conter mais lançamentos."
					EndIf

					JACanVinc("FX", cPrefat, cParcela ) // Cancela o vínculo da parcela com a pré-fatura

					JAUSALANC('NT1', cParcela, '3', cWoCodig, __CUSERID,aIncLanc) // Cria o histórico de WO de Fixo
					lRet := .T.
				Else
					lRet := .F.
				EndIf
			EndIf

		ElseIf NX0->NX0_SITUAC $ '4|5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada
			If lTela
				ApMsgStop( I18N(STR0177 + CRLF,{cParcela, cPrefat, JurSitGet(NX0->NX0_SITUAC)}) ) //# "A parcela '#1' está vinculada a pré-fatura '#2' com a situação '#3' e não poderá realizar o WO!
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
		// Grava na fila de sincronização a alteração
		J170GRAVA("NT0", xFilial("NT0") + NT1->NT1_CCONTR, "4")
	EndIf

	JAUSALANC('NT1', cParcela, '3', cWoCodig, __CUSERID,aIncLanc) //cria o histórico de WO de Fixo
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
Função utilizada para validar o valor informado do campo NT0_VALDIV

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Paulo Borges
@since 23-03-11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096ValDiv()
Local lRet  := .T.

If FwFldGet("NXP_PERCEN") > 100
	lRet := .F.
	JurMsgErro(STR0111) // "O valor de percentual não pode ser maior que 100%"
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
Static Function J096GerNT1( cCodHon, cNT0Parce, cEncCobH )
Local lRet  := .T.
Local aArea := GetArea()

// Verifica se foi encerrado a cobranca de honorarios no contrato
If cEncCobH == "1"

	// Verifica se tipo de honorarios e fixo
	If JUR96TPFIX( cCodHon )

		// Verifica se Gera parcela automatica
		NRA->( dbSetOrder( 1 ) )
		If NRA->(dbSeek(xFilial('NRA')+cCodHon)) .And. NRA->NRA_PARCAT == '1'
			// Verifica a config. PARCELAR
			If cNT0Parce == "2"
				lRet := .F.
			EndIf
		EndIf

	EndIf

EndIf

RestArea( aArea )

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
Local cRet := ""

Default cCodNXK := ""
Default cIdioma := ""

cRet := Alltrim(JurGetDados("NXL", 3, xFilial("NXL")+ cCodNXK + cIdioma, "NXL_DESC"))

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096ValTpHon()
Valida código hononário para liberação de campo

@Return cRet

@author Tiago Martins
@since 19/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096ValTpHon(oModel)
Local lRet       := .F.
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local cCTPHON    := oModelNT0:GetValue('NT0_CTPHON')
Local cTipo      := ''

cTipo := JURGETDADOS('NRA',1,xFilial('NRA')+cCTPHON,"NRA_COBRAF")

If cTipo == '1'
	lRet := .T.
Endif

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
Local lRet     := .T.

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
/*/{Protheus.doc} J096Parcela(oModel, nBotaoAtv)
Rotina para gerar parcela na Cond. Faturamento

@param nBotaoAtv = Referente ao campo NTH_BOTAO
                     1 = Condições de Faturamento de Fixo
                     2 = Faixa de Valores

@Return lRet

@obs Função chamada na Automação.

@author Tiago Martins
@since 22/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096Parcela(oModel, nBotaoAtv)
Local lRet       := .T.
Local oModelNT1  := oModel:GetModel('NT1DETAIL')
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local aSaveLn    := FWSaveRows()
Local lGeraParc  := .F.
Local lNewLine   := .F.
Local nI         := 0
Local nA         := 0
Local cCTPHON    := oModelNT0:GetValue('NT0_CTPHON')
Local nAt        := aScan( aCpoBotoes, { |x| x[CTPHON] == cCTPHON .AND. X[BOTAO] == nBotaoAtv} )
Local cNT0Parce  := ''
Local cNT0Ench   := oModelNT0:GetValue('NT0_ENCH')
Local nQtdLine   := 0
Local aCpoGrd    := {}
Local nNumParc   := 0
Local nParcMax   := 0
Local nNT0QtPar  := oModelNT0:GetValue('NT0_QTPARC')
Local nPerFix    := 1
Local cDescPar   := ""
Local lFimDtRef  := .T. //Controle do while na geração de parcelas
Local dDataIni   := CToD(' / / ') //Data de referencia inicial para geração de parcelas
Local dDataFim   := CToD(' / / ') //Data de referencia final para geração de parcelas
Local dDataVenc  := CToD(' / / ') //Data de vencimento das parcelas
Local lDt        := .T.
Local lDesc      := .F. //Verifica se há desconto para os tipos de excedente Valor dos tipos de honorários Mínimo e Misto
Local cCodTpFat  := ""
Local oStructNT1 := oModelNT1:GetStruct()
Local cMoeFixo   := ""
Local lParNT1    := .F.
Local dNT1Data   := CToD(' / / ')
Local dDtVenc    := CToD(' / / ')
Local nVlrbase   := 0
Local cCampo     := ""

Private CINSTANC := ""

If lRet
	For nI := 1 To Len( aCpoBotoes[nAt][CONFIG] )
		cCampo := AllTrim( aCpoBotoes[nAt][CONFIG][nI][CAMPO] )

		If cCampo == 'NT0_PERCD' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV]
			Iif(oModelNT0:GetValue('NT0_PERCD') <> 0, lDesc := .T., lDesc := .F. )
		EndIf

		If (cCampo == 'NT0_DTREFI' .Or. cCampo == 'NT0_DTVENC') .And. !aCpoBotoes[nAt][CONFIG][nI][VISIV] //Analisa se os campos de Data estão visíveis
			lDt := .F.
		EndIf

		IIF(cCampo == 'NT0_PARCE', cNT0Parce := Eval(aCpoBotoes[nAt][CONFIG][nI][INICIA]),"")//Obtenho o "PARCELAR?" Sim ou Não

		nPerFix := oModelNT0:GetValue( 'NT0_PERFIX' )
		If cCampo == 'NT0_PERFIX' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA] //Se campo é Visivel entro com dados da tela (evitar erro com criação de datas)
			If nPerFix == 0
				MsgInfo(STR0171) //"Informe a periodicidade das parcelas."
				lRet:=.F.
				Exit
			EndIf
		EndIf

		If cCampo == 'NT0_PEREX' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA]
			If oModelNT0:GetValue(  'NT0_PEREX' ) == 0
				MsgInfo(STR0193) //"A periodicidade de excedente deve ser preenchida. Verifique!"
				lRet := .F.
				Exit
			ElseIf !Empty(oModelNT0:GetValue( 'NT0_PERFIX' )) .And. (oModelNT0:GetValue( 'NT0_PERFIX' ) > oModelNT0:GetValue( 'NT0_PEREX' ))
				MsgInfo(STR0192) //"A periodicidade de cobrança não pode ser maior do que a periodicidade de excedente. Verifique!"
				lRet := .F.
				Exit
			EndIf
		EndIf

		nNT0QtPar := oModelNT0:GetValue( 'NT0_QTPARC' )
		If cCampo == 'NT0_QTPARC' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA] //Se campo é Visivel entro com dados da tela (evitar erro com criação de datas)
			If nNT0QtPar == 0
				MsgInfo(STR0172) //"Informe a quantidade de parcelas."
				lRet:=.F.
				Exit
			EndIf
		EndIf

		If cCampo == 'NT0_VLRBAS' .And. aCpoBotoes[nAt][CONFIG][nI][VISIV]
			nVlrbase := oModelNT0:GetValue('NT0_VLRBAS')
			If nVlrbase == 0
				MsgInfo(STR0173) //"Informe o valor base da parcela."
				lRet:=.F.
				Exit
			ElseIf oModelNT0:GetValue('NT0_FIXEXC') == '2' .And. !Empty(oModelNT0:GetValue('NT0_PEREX')) .And. !Empty(oModelNT0:GetValue('NT0_PERFIX')) //Para cálculo do valor da parcela de Misto
				nVlrbase := oModelNT0:GetValue('NT0_VLRBAS') / (oModelNT0:GetValue('NT0_PEREX') / oModelNT0:GetValue('NT0_PERFIX'))
			EndIf
			If lDesc
				nVlrbase := nVlrbase - ( nVlrbase * ( oModelNT0:GetValue('NT0_PERCD') / 100 ) )
			EndIf
		EndIf

		cMoeFixo := oModelNT0:GetValue('NT0_CMOEF')
		If cCampo == 'NT0_CMOEF' .And. aCpoBotoes[nAt][CONFIG][nI][OBRIGA]
			If Empty(cMoeFixo)
				MsgInfo(STR0174) //"Informe o valor base da parcela."
				lRet:=.F.
				Exit
			EndIf
		EndIf

	Next

EndIf

// Verifica se o tipo de honorários é fixo e automático
If  lRet .And. JUR96TPFIX(cCTPHON)
	//Utilizado para criar o item de parcela automatica no formulario

	nQtdLine := oModelNT1:GetQtdLine()

	//Verifica a existência de parcelas pendentes
	lGeraParc	:= .T.
	lNewLine 	:= .F.

	If !oModelNT1:IsEmpty()

		oModelNT1:goLine(nQtdLine)

		cCodTpFat := oModelNT1:getValue("NT1_CTPFTU")

		For nI := 1 To nQtdLine
			If !oModelNT1:isDeleted(nI)
				If oModelNT1:getValue("NT1_SITUAC",nI) == "1"
					lGeraParc := .F.
					Exit
				Else
					lParNT1  := .T.
				EndIf

				If cCodTpFat != oModelNT1:getValue("NT1_CTPFTU",nI)
					cCodTpFat := ""
				EndIf

				nNumParc := Val(oModelNT1:getValue("NT1_PARC",nI))
				If nParcMax < nNumParc
					nParcMax := nNumParc
					//Verifica a data da maior Parcela
					dNT1Data := oModelNT1:getValue("NT1_DATAIN",nI)
					dDtVenc  := oModelNT1:getValue( "NT1_DATAVE",nI )
				EndIf

			EndIf
		Next

	Else
		lNewLine := .T.
	EndIf

	If J96TPHPAut(cCTPHON) .And. cNT0Parce=='2'  //Se for parcelas Automática e Tipo Hono for Parcelar?=2(Não), considerar 1 parcela
		nNT0QtPar := 1
	EndIf

	//Se não existirem parcelas pendentes, gera parcela automática
	If lGeraParc .and. J096GerNT1( cCTPHON, cNT0Parce, cNT0Ench )

		//Condição para saida do loop abaixo
		lFimDtRef 	:= .T.

		nNumParc := Strzero( nParcMax, TamSx3( 'NT1_PARC' )[ 1 ] )

		//Start das datas de referencia e vencimento
		If lDt
			//Caso existam parcelas já concluídas
			If lParNT1

				dDataIni := STOD(JurDtAdd(DToS(dNT1Data), 'M', 1 ))
				dDataFim	:= lastday(stod( JurDtAdd( DTOS(dDataIni) , "M", 0 ) ))
				dDataVenc	:= STOD(JurDtAdd(DToS(dDtVenc), 'M', 1 ))

			Else

				dDataIni	:= 	ctod( "01/" + strzero( month( oModelNT0:GetValue( "NT0_DTREFI" ) ), 2 ) + "/" +  ;
					substr( str( year( oModelNT0:GetValue( "NT0_DTREFI" ) ), 4 ), 3, 2 ) )

				dDataFim	:= lastday(stod( JurDtAdd( dDataIni , "M", nPerFix-1 ) ))

				dDataVenc	:= oModelNT0:GetValue( "NT0_DTVENC" )

			Endif

			If oModelNT0:GetValue("NT0_DTVENC") < oModelNT0:GetValue("NT0_DTREFI")
				ApMsgInfo(STR0189) // " A primeira data de vencimento deve ser a partir da data de referência inicial. "
				lRet:=.F.
			EndIf
		Else
			dDataIni := dDataFim := dDataVenc := CToD(' / / ')
		EndIf

		//Geração das parcelas na tabela NT1
		If lRet
			For nA := 1 To nNT0QtPar
				//Verifica se a proxima data de referencia final ultrapassa a data de referencia digitada  OU  se deve gerar apenas uma parcela

				//Força liberação de edição no modelo NT1
				J096SetNo( oModelNT1, .F. )

				//Controle de numercação das parcelas
				nNumParc := Soma1(nNumParc)

				If !Empty(oModelNT0:GetValue( "NT0_DESPAR" )) .And. !Empty(oModelNT0:GetValue( "NT0_CIDIO" ))
					cDescPar := JA096DePar(oModelNT0:GetValue( "NT0_DESPAR" ), oModelNT0:GetValue( "NT0_CIDIO" ))
				Else
					cDescPar := STR0041 + nNumParc //Parcela XXXX
				EndIf

				aCpoGrd := {}

				aAdd( aCpoGrd, { 'NT1_PARC'  , nNumParc  } )
				aAdd( aCpoGrd, { 'NT1_CTPFTU', Space(TamSx3('NT1_CTPFTU')[1])})
				aAdd( aCpoGrd, { 'NT1_DATAIN', dDataIni  } )
				aAdd( aCpoGrd, { 'NT1_DATAFI', dDataFim  } )
				aAdd( aCpoGrd, { 'NT1_VALORB', nVlrbase  } )
				aAdd( aCpoGrd, { 'NT1_VALORA', nVlrbase  } )
				aAdd( aCpoGrd, { 'NT1_DATAAT', Date()    } )
				aAdd( aCpoGrd, { 'NT1_DATAVE', dDataVenc } )
				aAdd( aCpoGrd, { 'NT1_DESCRI', cDescPar  } )
				aAdd( aCpoGrd, { 'NT1_CMOEDA', cMoeFixo  } )
				aAdd( aCpoGrd, { 'NT1_DMOEDA', JurGetDados("CTO",1, xFilial("CTO") + M->NT0_CMOEF , "CTO_SIMB" )  } )
				aAdd( aCpoGrd, { 'NT1_SITUAC', '1'  } )

				//Adiciona um novo registro
				If ! lNewLine
					oModelNT1:AddLine()
				EndIf

				//Grava conteudos nos campos
				For nI := 1 To Len( aCpoGrd )
					If !(lRet := JurLoadValue(oModelNT1, aCpoGrd[nI,1], , aCpoGrd[nI,2] ))
						Exit
					EndIf
				Next nI

				If lRet .And. Empty(oModelNT1:GetValue("NT1_SEQUEN"))
					lRet := JurLoadValue(oModelNT1, "NT1_SEQUEN", , JurGetNum("NT1","NT1_SEQUEN") )
				EndIf

				If !lRet .or. !oModelNT1:VldData()
					JurShowErro( oModel:GetModel():GetErrormessage() )
					Return lRet
				EndIf
				//Forca o bloqueio de edicao no modelo NT1
				oModelNT1:SetNoUpdateLine(.F.)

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
		ApMsgInfo( I18N(STR0176, {STR0126}) ) //# "Existem parcelas pendentes cadastradas, a opção '#1' não pode mais ser usada."
	Endif

Endif

lCtlCndFat := .F.
FWRestRows( aSaveLn )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096ConfPa(oModel, nBotaoAtv)
Rotina para validar e chama rotina para gerar parcela na Cond. Faturamento através do botão de Confirmar

@param nBotaoAtv = Referente ao campo NTH_BOTAO
                     1 = Condições de Faturamento de Fixo
                     2 = Faixa de Valores

@Return Nil

@author Tiago Martins
@since 30/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096ConfPa(oModel, nBotaoAtv)
Local aSaveLn    := FWSaveRows()
Local oModelNT1  := oModel:GetModel('NT1DETAIL')
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local cCTPHON    := oModelNT0:GetValue('NT0_CTPHON')
Local nQtdLine   := oModelNT1:GetQtdLine()
Local nQtPendent := 0
Local nI         := 0
Local lAut       := .T. //gera automático

If !oModelNT1:IsEmpty()
	For nI := 1 To nQtdLine
		If !oModelNT1:isDeleted(nI) .And. oModelNT1:getValue("NT1_SITUAC", nI) == "1" //conta se há algum pendente
			nQtPendent += 1
		EndIf
	Next
EndIf

If nQtPendent > 0 .And. lCtlCndFat .And. J096VldVlr(oModel, nBotaoAtv)
	If MsgYesNo(STR0129)   //"Houve alteração na tela. Deseja salvar a alteração?"
		J096Parcela(oModel, nBotaoAtv)
		lAut := .F.
	EndIf
EndIf

If lAut //Gera Automático
	If oModelNT1:IsEmpty() .And. J96TPHPAut(cCTPHON)
		J096Parcela(oModel, nBotaoAtv)
	EndIf
EndIf

FWRestRows(aSaveLn)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VldNT1(oModel)
Verifica se os campos Obrigatórios na NT1 estão preenchidos de acordo com Tipo Honorário

@author Tiago Martins
@since 05/10/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096VldNT1(oModel)
Local lRet      := .T.
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local cCtpHon   := oModelNT0:GetValue('NT0_CTPHON')
Local cMsgErro  := ''
Local cMsg      := ''

If JUR96TPFIX(cCtpHon) .AND. !J96TPHPAut(cCtpHon)  //Se tiver fixo, valida se os campos estão preenchidos

	If ( !oModelNT1:isDeleted() .And. oModelNT1:getValue("NT1_SITUAC") == "1" )

		If lRet .AND. !Empty(oModelNT1:GetValue('NT1_DATAIN')) .And. ( oModelNT1:GetValue('NT1_DATAFI') < FwFldGet( 'NT1_DATAIN') )
			cMsgErro += "-" + STR0095 + CRLF	 //"A data final deve ser maior que a data inicial."
			lRet:=.F.
		EndIf

		If lRet .AND. !Empty(oModelNT1:GetValue('NT1_DATAIN')) .And. (oModelNT1:GetValue('NT1_DATAVE') < oModelNT1:GetValue('NT1_DATAIN'))
			cMsgErro += "-" + STR0189 + CRLF // " A primeira data de vencimento deve ser a partir da data de referência inicial. " // STR0130 + CRLF	 // "A primeira data de vencimento deve ser a partir do mês seguinte ao da Data de Referência Final"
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
/*/{Protheus.doc} J096EdtNT1(oModel)
Verifica se Tipo Hono é Parcelas Automáticas, se Sim habilita Edição do Grid NT1

@author Tiago Martins
@since 18/10/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096EdtNT1(oModel)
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

If !J96TPHPAut(cTpHon)//verifica se é Parc. Automática
	oStructNT1:setProperty("NT1_VALORB", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" })
	oStructNT1:setProperty("NT1_VALORA", MODEL_FIELD_WHEN, {|model| !model:isDeleted() .and. model:getValue("NT1_SITUAC")=="1" }) //Se desabilitar pelo When não poderá gatilhar.
	oModelNT1:SetNoUpdateLine(.F.)
Else
	oModelNT1:SetNoUpdateLine(.F.)
EndIF

J96AltParc(oModel) //Habilita alteração manual da parcela de fixo.

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} J096ArmzNT0(oModel)
Armazena dados da tela Cond Faturamento NT0 em Array

@param nBotaoAtv = Referente ao campo NTH_BOTAO
                     1 = Condições de Faturamento de Fixo
                     2 = Faixa de Valores

@author Tiago Martins
@since 04/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096ArmzNT0(oModel, nBotaoAtv)
Local oModelNT0 := oModel:GetModel("NT0MASTER")
Local cCTPHON   := oModelNT0:GetValue('NT0_CTPHON')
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
/*/{Protheus.doc} J096VldVlr(oModel, nBotaoAtv)
Valida os Valores do NT1 para confirmar se houve alteração do Grid NT1

@param nBotaoAtv = Referente ao campo NTH_BOTAO
                     1 = Condições de Faturamento de Fixo
                     2 = Faixa de Valores
@Return lRet		Se .T. é que houve alteração no campo NT0 da Cond. Faturamento

@author Tiago Martins
@since 04/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096VldVlr(oModel, nBotaoAtv)
Local lRet      := .F.
Local oModelNT0 := oModel:GetModel("NT0MASTER")
Local cCTPHON   := oModelNT0:GetValue('NT0_CTPHON')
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
/*/{Protheus.doc} J096VlDtNT1(oModel)
Valida as Datas do NT1 para confirmar se houve alteração do Grid NT1

@Return lRet		Se .T. é que houve alteração no campo NT0 da Cond. Faturamento

@author Tiago Martins
@since 04/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096VlDtNT1(oModel)
Local lRet      := .T.
Local nI        := 0
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local nQtdLine  := oModelNT1:GetQtdLine()

For nI:= 1 to nQtdLine
	oModelNT1:GoLine( nI )
	If !oModelNT1:IsDeleted()
		lRet:= J096VldNT1(oModel) //Verifica se os campos Obrigatórios na NT1 estão preenchidos de acordo com Tipo Honorário
		If !lRet
			Exit
		EndIf
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096DesCs()
Aplica o desconto nos casos do contrato

@Return lRet	.T. se  efetuado as alterações nos casos do contrato

@author Luciano Pereira dos Santos
@since 21/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096DesCs(oModel,aNUT)
Local lRet       := .T.
Local aArea      := GetArea()
Local oModelNT0  := oModel:GetModel('NT0MASTER')
Local nDesPad    := oModelNT0:getValue("NT0_DESPAD")
Local oModelNUT  := oModel:GetModel('NUTDETAIL')
Local nLine      := oModelNUT:nLine
Local nQtdNUT    := oModelNUT:GetQtdLine()
Local cClient    := ""
Local cLoja      := ""
Local cCaso      := ""
Local nI         := 0
Local cMemoCab   := (STR0146 + CRLF+CRLF) //"O desconto não pode ser alterado no(s) caso(s): "
Local cMemoErr   := ""

Default aNUT     := {}

If len(aNUT) == 0
	For nI := 1 To nQtdNUT
		If !oModelNUT:IsDeleted(nI) .and. !Empty(oModelNUT:getValue("NUT_CCASO", nI ))
			cClient := oModelNUT:getValue("NUT_CCLIEN", nI )
			cLoja   := oModelNUT:getValue("NUT_CLOJA", nI )
			cCaso   := oModelNUT:getValue("NUT_CCASO", nI )

			cMemoErr += J096GrDCas(cClient, cLoja, cCaso, nDesPad, .F.)
		EndIf
	Next nI

Else
	For nI := 1 To len(aNUT)
		If !oModelNUT:IsDeleted(aNUT[nI])
			cClient := oModelNUT:getValue("NUT_CCLIEN", aNUT[nI] )
			cLoja   := oModelNUT:getValue("NUT_CLOJA", aNUT[nI] )
			cCaso   := oModelNUT:getValue("NUT_CCASO", aNUT[nI] )

			cMemoErr += J096GrDCas(cClient, cLoja, cCaso, nDesPad, .F.)
		EndIf
	Next nI

EndIf

oModelNUT:GoLine(nLine)

RestArea( aArea )

If !Empty(cMemoErr)
	JurErrLog(cMemoCab+cMemoErr,STR0146) //"Alteração de desconto"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096VLIM()
Validação do valor limite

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
		JurMsgErro(STR0138) //"O Valor Limite do contrato não pode ser menor que a soma do saldo inicial mais os valores já faturados!"
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096NVENUT
Consulta padrão de casos do contrato filtrando pelo cliente, loja ou
grupo do contrato

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096NVENUT()
Local aArea     := GetArea()
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local lRet     := .F.
Local aSearch := {{'NVE_CCLIEN',1},{'NVE_NUMCAS',3},{'NVE_TITULO',4}} //Campos para pesquisa e indice
Local aCampos := {'NVE_NUMCAS','NVE_TITULO'}  //Campos de colunas
Local aFiltro := {}
Local cFiltro   := ".T."

J70SetVar( "_J96GrpCli", FwFldGet("NT0_CGRPCL") )
J70SetVar( "_J96CodCli", FwFldGet("NT0_CCLIEN") )
J70SetVar( "_J96LojCli", FwFldGet("NT0_CLOJA")  )

/* Filtro
[1] Condição para adicionar o filtro ou não
[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
[3] Titulo do filtro
[4] Comando
[5] Tabela para filtro relacional (apenas para comando SQL)
*/

If !Empty(FwFldGet('NUT_CCLIEN'))
	cFiltro += " .AND. NVE_CCLIEN == '"+ FwFldGet('NUT_CCLIEN')+"'"
EndIf

If !Empty(FwFldGet('NUT_CLOJA'))
	cFiltro += " .AND. NVE_LCLIEN == '" + FwFldGet('NUT_CLOJA') + "'"
EndIf

aAdd( aFiltro, { .T. , 'A', STR0142, "NVE_COBRAV == '1'"} )
aAdd( aFiltro, { Len(cFiltro) > 3, 'A', STR0140, cFiltro} )

RestArea(aArea)

If JurF3Tab( aSearch, 'NVE', aFiltro, aCampos, 'JURA070' )
	lRet:= .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VerCli
Verifica se o campo de cliente do contrato está preenchido para habilitar
campos de casos

@author Juliana Iwayama Vrlho
@since 01/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096VerCli()
Local lRet      := .T.
Local oModel    := FwModelActive()
Local oModelNT0 := oModel:GetModel("NT0MASTER")

	If IsInCallStack('JURA096')
		If lRet .And. (oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4)
			 If Empty(oModelNT0:GetValue("NT0_CCLIEN")) .Or. Empty(oModelNT0:GetValue("NT0_CLOJA"))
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

JURGETDADOS('NT0',1,XFILIAL('NT0')+FwfldGet(cCod),'NT0_COD')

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
Local lRet    := .T.
Local aArea   := GetArea()
Local cTipHon := FwFldGet('NT0_CTPHON')

If !Empty(cTipHon)
	NRA->( dbSetOrder( 1 ) )
	NRA->( dbSeek( xFilial('NRA') + cTipHon ) )
	lRet := NRA->NRA_COBRAH == '1'
EndIF

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096CPYCnt(oModel)
Rotina para guardar as informações dos campos do contrato"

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
Local nI          := 0
Local aArea       := GetArea()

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
Local cRet      := ""
Local lRet      := .T.
Local aArea     := GetArea()
Local lGravDif  := .T.
Local lGravIgl  := .T.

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
			//Grava na fila de sincronização a alteração
			J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
		EndIf
	ElseIf lGravIgl  //se for um desconto igual ao do contrato replica a alteração
		RecLock("NVE",.F.)
		NVE->NVE_DESPAD := nDesPad
		NVE->(MsUnlock())
		NVE->(DbCommit())
		//Grava na fila de sincronização a alteração
		J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
	EndIf
	//	J070DescPF(cClient,cLoja,cCaso,nDesPad)	// comentado para nao alterar a pre-fatura
Else
	lRet := .F.
EndIf

If !lRet
	cRet +=( STR0147 + cClient	  				)+ CRLF //"Cliente : "
	cRet +=( STR0148 + cLoja 	  				)+ CRLF //"Loja ...: "
	cRet +=( STR0149 + cCaso      				)+ CRLF //"Caso ...: "
	cRet +=( Replicate('-',LEN(STR0146))    	)+ CRLF+CRLF  //"O desconto não pôde ser alterado no(s) caso(s): "
EndIf

RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96VldDsc()
Grava o valor do desconto no caso (validação do campo NUT_CCASO)

@author Luciano Pereira dos Santos
@since 29/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VldDsc()
Local lRet      := .T.
Local cClient   := ''
Local cLoja     := ''
Local cCaso     := ''
Local nDesPad   := 0
Local cNumClien := SuperGetMV( 'MV_JCASO1',, '1' ) // Seqüência da numeração do caso (1 - Por cliente / 2 - Independente)
Local aCliLoj   := {}
Local cRet      := ''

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
Rotina para sugestão de preenchimento do campo NT0_DTREFI
"Dt Referência inicial"

@author Luciano Pereira dos Santos
@since 20/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96DtRef()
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
			cClient := oModelNUT:getValue("NUT_CCLIEN", nI)
			cLoja   := oModelNUT:getValue("NUT_CLOJA",  nI)
			cCaso   := oModelNUT:getValue("NUT_CCASO",  nI)

			dDtCaso := JURGETDADOS("NVE",1,xFilial('NVE')+cClient+cLoja+cCaso, "NVE_DTENTR" )

			If dDtCaso < dDtTroca
				dDtTroca := dDtCaso
			EndIf

		EndIf

	Next nI

	nPos := aScan( _aCnt096, { |x| x[ 1] == "NT0_DTREFI"} )
	dDtRefIni := _aCnt096[nPos][2]

	If Empty(dDtRefIni) .and. !oModelNT1:IsEmpty()
		lRet := oModel:LoadValue("NT0MASTER","NT0_DTREFI", dDtTroca)
	EndIf

EndIf

FWRestRows( aSaveLines )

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
Valida se na exclusão de uma parcela de fixo não exista registro de faturamento vinculado

@author Jacques Alves Xavier
@since 24/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA096VE(oSubModel,nLinha,cAction,cCampo,xComp,xValue)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNWE  := NWE->( GetArea() )
Local oModel    := FwModelActive()
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local cCTPHON   := oModelNT0:GetValue('NT0_CTPHON')
Local oStrucNT1 := oModelNT1:GetStruct()
Local cMoeda    := ""
Local nValBas   := 0

If cAction != "CANSETVALUE"
	If !J96TPHPAut(cCTPHON)
		NWE->( dbSetOrder(1) )
		NWE->( dbSeek(xFilial("NWE")+oModelNT1:GetValue("NT1_SEQUEN") ))

		While !NWE->( EOF() ) .And. xFilial("NWE")+NWE->NWE_CFIXO == xFilial("NT1")+oModelNT1:GetValue("NT1_SEQUEN")
			If (NWE->NWE_SITUAC == "2" .Or. NWE->NWE_SITUAC == "3") .And. NWE->NWE_CANC == '2'
				lRet := .F.
				Exit
			EndIf

			NWE->( dbSkip() )
		EndDo

		RestArea(aAreaNWE)
	EndIf
EndIf

If lRet
	// Validar e carregar automaticamente no grid a moeda e o simbolo.
	If oModelNT1:getValue("NT1_SITUAC")=="1"
		If "CANSETVALUE" <> cAction .And. "SETVALUE" <> cAction
			cMoeda := oModelNT0:GetValue("NT0_CMOEF")
			nValBas  := oModelNT0:GetValue("NT0_VLRBAS")

			If !Empty(cMoeda)
				If Empty(oModelNT1:GetValue("NT1_CMOEDA"))  // Alterar a moeda apenas se estiver vazia.
						oModelNT1:SetValue("NT1_CMOEDA", cMoeda )
				EndIf
			EndIf

			If !Empty(nValBas) .And. Empty(oModelNT1:GetValue("NT1_VALORB"))
				oModelNT1:LoadValue("NT1_VALORB", nValBas )
			EndIf

		EndIf

		oStrucNT1:SetProperty( '*' , MODEL_FIELD_WHEN, {|| .T.} )  // Habilita a edição dos campos, caso tenham sido bloqueados e a parcela não estiver concluida.
	Else
		oStrucNT1:SetProperty( '*' , MODEL_FIELD_WHEN, {|| .F.} ) // Não permitir a alteração de campos quando uma parcela estiver liquidada.
	EndIf

	lRet := J96VerPreFat(oModel)
EndIf

If !lRet
	JurMsgErro(STR0195) // "Operação de Alteração/Exclusão cancelada!"
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA096DESC
Retorna as descrições para os campos virtuais utilizados na rotina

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
/*/{Protheus.doc} J96VldTpVl
Validação do campo “Tipo Valor” (NTR_TPVL) do cadastro de Faixa de
Faturamento.

@author Cristina Cintra Santos
@since 03/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96VldTpVl()
Local lRet      := .T.
Local cTpHon    := FwFldGet('NT0_CTPHON')
Local oModel    := FWModelActive()
Local cCalFX    := FwFldGet('NT0_CALFX')
Local cTpVl     := FwFldGet('NTR_TPVL')

If !Empty(cCalFX) .Or. (JUR96TPFIX(cTpHon) .And. JUR96FAIXA(cTpHon))
	If cCalFX == '1' .And. ( cTpVl == '2' .Or. cTpVl == '4'  )
		lRet := .F.
		JurMsgErro(STR0165) //Quando utilizado o Cálculo de Faixa 'Valor' só serão permitidos os Tipos 1=Valor Fixo e 3=% a Cobrar. Corrija o campo 'Calc Faixa' ou escolha outra opção no 'Tipo Valor'.
	ElseIf cCalFX == '2' .And. ( cTpVl == '2' )
		lRet := .F.
		JurMsgErro(STR0166) //Quando utilizado o Cálculo de Faixa 'Hora' só serão permitidos os Tipos 1=Valor Fixo, 3=% a Cobrar e 4=Tab Honorários. Corrija o campo 'Calc Faixa' ou escolha outra opção no 'Tipo Valor'.
	ElseIf (JUR96TPFIX(cTpHon) .And. JUR96FAIXA(cTpHon)) .And. ( cTpVl == '3' .Or. cTpVl == '4'  )
		lRet := .F.
		JurMsgErro(STR0167) //Quando utilizado o tipo de Faixa 'Quantidade de Casos' só serão permitidos os Tipos 1=Valor Fixo e 2=Valor Unitário.
	EndIf
Else
	lRet := .F.
	JurMsgErro(STR0168) //"Preencha o campo de Cálculo de Faixa antes de preencher o Tipo de Valor."
EndIf

//Efetua a limpeza dos campos de tabela de honorários / valor util de faixas, de acordo com o conteúdo do Tipo de Valor
If lRet .And. !Empty(cTpVl)
	If cTpVl <> '4' .And. !Empty(FwFldGet("NTR_CTABH"))
		oModel:ClearField("NTRDETAIL","NTR_CTABH")
		oModel:ClearField("NTRDETAIL","NTR_DTABH")
	EndIf

	If cTpVl == '4' .And. !Empty(FwFldGet("NTR_VALOR"))
		oModel:ClearField("NTRDETAIL","NTR_VALOR")
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldCalFx
Validação do campo “Calc Faixa” (NT0_CALFX) do cadastro de Faixa de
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

	If ( oModelNTR:GetQtdLine() > 1 .And. !oModelNTR:IsDeleted() ) .Or. ( !oModelNTR:IsEmpty() .And. !Empty(oModelNTR:GetValue("NTR_TPVL")) .And. !oModelNTR:isDeleted() )
		lRet := .F.
		JurMsgErro(STR0169) //"Só é possível alterar o Cálculo da Faixa quando não houverem registros na grid de Faixas de Valores."
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J96AltParc(oModel)
Rotina para permitir a alteração do grid de parcelas de fixo de
forma manual quando no tipo de honorários, a parcela não for automática
e a cobrança de honorários não estiver encerrada.

@Return	lRet	.T. quando permite inclusão/alteração manual está permitida.

@author Luciano Pereira dos Santos
@since 21/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96AltParc(oModel)
Local aArea     := GetArea()
Local lRet      := .T.
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local oModelNT1 := oModel:GetModel('NT1DETAIL')
Local lParcAut  := .F.
Local lEncHon   := .F.

//Verifica se a cobranca honorarios está encerrada no contrato
lEncHon := oModelNT0:GetValue('NT0_ENCH') == '1'

//Verifica se o tipo de honorario é parcela automatica
lParcAut := JurGetDados("NRA", 1, xFilial("NRA") + oModelNT0:GetValue('NT0_CTPHON'), "NRA_PARCAT" ) == '1'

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
Esta função refere-se ao Requisito 003232 - Roadmap 2014  e tem por
objetivo validar e definir tratamentos para a alteração das parcelas
das condições de faturamento, com base na situação de uma pré-fatura,
caso exista.

@author Julio de Paula Paz
@since 26/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96VerPreFat(oModel)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNX0  := NX0->(GetArea())
Local oModelNT1 := oModel:Getmodel('NT1DETAIL')
Local cPreFat   := oModelNT1:GetValue('NT1_CPREFT')
Local cParcela  := oModelNT1:GetValue('NT1_PARC')
Local cSituacao := oModelNT1:GetValue('NT1_SEQUEN')
Local oModelNWE := Nil
Local nI        := 0
Local cSequenc  := ""
Local nLine     := 0


NX0->(DbSetOrder(1)) // NX0_FILIAL+NX0_COD+NX0_SITUAC

If ! Empty(cPreFat) .And. NX0->(DbSeek(xFilial("NX0")+cPreFat))
	cSituacao := tabela( 'JS', NX0->NX0_SITUAC, .F. )

	If AllTrim(NX0->NX0_SITUAC) $ "2/3/D/E"
		If ApMsgYesNo(STR0180+ AllTrim(cParcela)+ STR0181 +cPreFat + STR0182+ AllTrim(cSituacao) + STR0183) // "A parcela '" ### "' está vinculada a pré-fatura '" ### "' com a situação '" ### "', será necessário cancelar para realizar a alteração! Deseja continuar?"
			If JA202CANPF(cPreFat)
				J202HIST('5', cPreFat, JurUsuario(__CUSERID))	//Insere o Histórico na pré-fatura
			EndIf
		Else
			lRet := .F.
		EndIf
	ElseIf AllTrim(NX0->NX0_SITUAC) $ "4/5/6/7/9/A/B/C/F"
		ApMsgInfo(STR0180+ AllTrim(cParcela)+ STR0181 + cPreFat + STR0182 + AllTrim(cSituacao) + STR0184) // "A parcela '" ### "' está vinculada a pré-fatura '" ### "' com a situação '" ### "' e não poderá ser alterada!"
		lRet := .F.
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

EndIf

RestArea(aAreaNX0)
RestArea(aArea)

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J96PICTPFX()
Verifica se o tipo de honorários é por faixa de faturamento usando
Quantidade de Casos ou Hora/Valor. Quando se tratar de Quantidade de
Casos, a picture deverá ser alterada para formato sem decimais.
Usado no X3_PICTVAR dos campos NTR_VLINI e NTR_VLFIM.
Caso seja feita alteração nas casas decimais, necessário ajustar a
função JVldPerFx.

@Return cRet	 		Máscara para os campos NTR_VLINI e NTR_VLFIM

@author Cristina Cintra Santos
@since 26/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J96PICTPFX()
Local cRet := AllTrim(X3Picture('NTR_VLINI'))

If JUR96FAIXA() // Quantidade de Casos
	cRet := SubStr(cRet,1,At(".",cRet)-1)
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096VldTpH
Executa a inclusão do cadastro de Contrato apenas se existir algum tipo
de honorário cadastrado, pois ele que determina quais campos serão
mostrados no botão. Caso não exista tipo de honorários, propõe a carga
inicial.
Sem esta verificação, quando não há tipo de honorários, os campos de Fixo,
Faixa e Limite são exibidos na tela principal.

@param nOpc   Opção de execução da view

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
	ApMsgInfo(STR0204) //"Não existem tipos de honorários cadastrados, desta forma, não é permitida a manipulação de contratos. Efetue a carga inicial."
EndIf

RestArea( aAreaNTH )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J96BOKNTR
Chama a validação para a tabela NTR e verificar se o tipo de honorário informado faz manutenção na tabela NT1.
Caso haja dados na tabela NT1, roda as validações da tabela NT1.

@param nBotao = Referente ao campo NTH_BOTAO
                  1 = Condições de Faturamento de Fixo
                  2 = Faixa de Valores

@author Julio de Paula Paz
@since 09/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J96BOKNTR( oModel, lSubView, nBotao, cId)
Local lRet      := .T.
Local oModelNT1 := oModel:GetModel('NT1DETAIL')

Begin Sequence
	lRet := JUR96BOK( oModel, lSubView, nBotao, cId)

	If !oModelNT1:IsEmpty()
		lRet := JUR96BOK( oModel, lSubView, nBotao, 'NT1DETAIL')
	EndIf

End Sequence

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096ObrgOk
Rotina para verificar se todos os campos obrigatorios do modelo MASTER foram
preenchidos antes de abrir a mini view do contrato.

@param oModel     Modelo da dados da tela de contrato
@param aCpoView   Array com os campos da miniViwe
@param cButon     Descrição do Botão da Mini View

@author Luciano Pereira dos Santos
@since 02/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J096ObrgOk(oModel, aCpoView, cButon )
Local lRet      := .T.
Local aArea     := GetArea()
Local oModelNT0 := oModel:GetModel('NT0MASTER')
Local aCampos   := {}
Local nI        := 0
Local cCampo    := ''

aCampos  := JurCpoObrig("NT0")

For nI := 1 to Len(aCampos)

	cCampo := Alltrim(aCampos[nI])

	If !Jur96Exibe( cCampo , aCpoView ) //Se o campo for obrigatório e não está na MiniView

		If Empty( oModelNT0:GetValue(cCampo ) )
			lRet := .F.
			ApMsgStop(I18N(STR0205, {cButon, AVSX3(cCampo)[5] })) // "Antes de clicar em '#1', preencha a informação do campo '#2'."
			Exit
		EndIf

	EndIf

Next nI

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J096ClxGr()
Rotina para verificar se o cliente/loja pertence ao grupo.
Usado nos gatilhos de Grupo

@Return - lRet  .T. quando o cliente PERTENCE ao grupo informado OU
                .F. quando o cliente NÃO pertence ao grupo informado

@author Bruno Ritter
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096ClxGr()
Local lRet    := .F.
Local oModel  := FwModelActive()
Local cGrupo  := ""
Local cClien  := ""
Local cLoja   := ""

If IsInCallStack( 'JURA096' )

	cGrupo  :=  oModel:GetValue("NT0MASTER", "NT0_CGRPCL")
	cClien  :=  oModel:GetValue("NT0MASTER", "NT0_CCLIEN")
	cLoja   :=  oModel:GetValue("NT0MASTER", "NT0_CLOJA")

	lRet := JurClxGr(cClien, cLoja, cGrupo)

EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J096ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@param lNT0     Indica se a chamada é de um campo da NT0. Usado para os
				gatilhos de Caso Mãe

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author Bruno Ritter
@since 30/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J096ClxCa(lNT0)
Local lRet    := .T.
Local oModel  := FwModelActive()
Local cCaso   := ""
Local cClien  := ""
Local cLoja   := ""

Default lNT0  := .F.

If lNT0
	cCaso   :=  oModel:GetValue("NT0MASTER", "NT0_CCLICM")
	cClien  :=  oModel:GetValue("NT0MASTER", "NT0_CLOJCM")
	cLoja   :=  oModel:GetValue("NT0MASTER", "NT0_CCASCM")
ElseIf IsInCallStack( 'JURA096' )
	cCaso   :=  oModel:GetValue("NUTDETAIL", "NUT_CCASO")
	cClien  :=  oModel:GetValue("NUTDETAIL", "NUT_CCLIEN")
	cLoja   :=  oModel:GetValue("NUTDETAIL", "NUT_CLOJA")
EndIf

If !Empty(cCaso) .Or. !Empty(cClien) .Or. !Empty(cLoja)
	lRet := JurClxCa(cClien, cLoja, cCaso)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA096COMMIT
Classe interna implementando o FWModelEvent, para execução de função
durante o commit.

@author Cristina Cintra Santos
@since 21/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA096COMMIT FROM FWModelEvent
    Method New()
    Method BeforeTTS()
    Method InTTS()
End Class

Method New() Class JA096COMMIT
Return

Method BeforeTTS(oSubModel, cModelId) Class JA096COMMIT
	JA096CMBEF(oSubModel:GetModel())
Return

Method InTTS(oSubModel, cModelId) Class JA096COMMIT
	JA096CMAFT(oSubModel:GetModel())
	JFILASINC(oSubModel:GetModel(), "NT0", "NT0MASTER", "NT0_COD")
Return
