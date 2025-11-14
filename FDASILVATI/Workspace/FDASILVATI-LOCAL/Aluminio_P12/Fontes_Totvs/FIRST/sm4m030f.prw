#INCLUDE "sm4m030.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.ch"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF do Documento de saída para o faturamento pelo pedido de venda
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/ 
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baSE1do no ModelDef do fonte informado

Local oModel     := FWModelActive()

// Cria a estrutura a ser usada na View
Local oStruSF2   := FWFormStruct( 2, "SF2" )  
Local oStruSD2   := FWFormStruct( 2, "SD2" )
Local oStruSEA   := FWFormStruct( 2, "SEA" )
Local oStruTot   := DefStrVieT()
Local oStruDes   := DefStrVieD()
Local oStruFin   := DefStrVieF()
Local oView  

// Incluindo campos na estrutura dos vencimentos
DefChkView(@oStruSEA)

// Campos do folder Totais
oStruTot:AddGroup( 'Grupo01', '.', 'Mercadoria', 1 )
oStruTot:AddGroup( 'Grupo02', '.', 'Pedido', 1 )

oStruTot:SetProperty( '*'         , MVC_VIEW_GROUP_NUMBER, 'Grupo02' ) 
oStruTot:SetProperty( 'TOT_VALMER', MVC_VIEW_GROUP_NUMBER, 'Grupo01' )
oStruTot:SetProperty( 'TOT_FRETE' , MVC_VIEW_GROUP_NUMBER, 'Grupo01' )
oStruTot:SetProperty( 'TOT_SEGURO', MVC_VIEW_GROUP_NUMBER, 'Grupo01' )

// Campos do folder desconto/frete/despesa
oStruDes:AddGroup( 'Grupo01', '.', 'Frete/Despesa', 1 )
oStruDes:AddGroup( 'Grupo02', '.', 'Desconto', 1 )

oStruDes:SetProperty( '*'         , MVC_VIEW_GROUP_NUMBER, 'Grupo02' ) 
oStruDes:SetProperty( 'DES_VALDES', MVC_VIEW_GROUP_NUMBER, 'Grupo01' )

// NÃO permite alterar os campos da VIEW

oStruSF2:SetProperty( '*'			, MVC_VIEW_CANCHANGE, .F. ) 
oStruSD2:SetProperty( '*'			, MVC_VIEW_CANCHANGE, .F. ) 
oStruTot:SetProperty( '*'			, MVC_VIEW_CANCHANGE, .F. ) 
oStruDes:SetProperty( '*'			, MVC_VIEW_CANCHANGE, .F. ) 

// Campos do folder DADOS DA NOTA
oStruSF2:SetProperty( 'F2_EMISSAO' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_TRANSP' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_QTDVOL' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_ESPVOL' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MARCA' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_PEDCLI' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_PESBRUT' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_PESLIQ' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_TPFRETE' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_LANPAD' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_NFELETR' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_EMINFE' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_HORNFE' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_CREDNFE' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_CODNFE' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_DTSAIDA' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_HRSAIDA' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MUNPRES' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_DESCMUN' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_TABELA' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_ESPECIE' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_INDPRES' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_DTSAIDA' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_HRSAIDA' 	, MVC_VIEW_CANCHANGE, .T. )

// Campos do folder MENSAGENS
oStruSF2:SetProperty( 'F2_MENNOTA' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MENPAD1' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MENPAD2' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MENPAD3' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MENPAD4' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_MENPAD5' 	, MVC_VIEW_CANCHANGE, .T. ) 

// Campos do folder VEICULOS
oStruSF2:SetProperty( 'F2_CODANTT' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_PLACA' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_UFPLACA' 	, MVC_VIEW_CANCHANGE, .T. ) 

// Campos do folder VENDEDOR
oStruSF2:SetProperty( 'F2_COMIS1' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_VEND1' 	, MVC_VIEW_CANCHANGE, .T. ) 
oStruSF2:SetProperty( 'F2_PEMISS1' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_PBAIXA1' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_COMIS2' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_VEND2' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_PEMISS2' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_PBAIXA2' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_COMIS3' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_VEND3' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_PEMISS3' 	, MVC_VIEW_CANCHANGE, .T. )
oStruSF2:SetProperty( 'F2_PBAIXA3' 	, MVC_VIEW_CANCHANGE, .T. )

//Campos do folder DESCONTO/DESPESA/FRETE
oStruDes:SetProperty( 'DES_VALDES'	, MVC_VIEW_CANCHANGE, .T. ) 
oStruDes:SetProperty( 'DES_FRETE'	, MVC_VIEW_CANCHANGE, .T. ) 
oStruDes:SetProperty( 'DES_DESPES'	, MVC_VIEW_CANCHANGE, .T. )
oStruDes:SetProperty( 'DES_OUTDES'	, MVC_VIEW_CANCHANGE, .T. )
oStruDes:SetProperty( 'DES_SEGURO'	, MVC_VIEW_CANCHANGE, .T. )

//Campos do folder TITULOS A RECEBER
If Empty(FIN_COND)
	oStruFin:SetProperty( 'FIN_COND'	, MVC_VIEW_CANCHANGE, .T. )
	oStruSEA:SetProperty( '*'			, MVC_VIEW_CANCHANGE, .T. ) 
EndIf
If Empty(FIN_CODCAT)                                          
	oStruFin:SetProperty( 'FIN_CODCAT'	, MVC_VIEW_CANCHANGE, .T. )
EndIf
 
// Altero propriedades dos campos da estrutura, no caso colocando cada campo no seu grupo
//
// SetProperty( <Campo>, <Propriedade>, <Valor> )
//
// Propriedades existentes para View (lembre-se de incluir o FWMVCDEF.CH):
//			MVC_VIEW_IDFIELD
//			MVC_VIEW_ORDEM
//			MVC_VIEW_TITULO
//			MVC_VIEW_DESCR
//			MVC_VIEW_HELP
//			MVC_VIEW_PICT
//			MVC_VIEW_PVAR
//			MVC_VIEW_LOOKUP
//			MVC_VIEW_CANCHANGE
//			MVC_VIEW_FOLDER_NUMBER
//			MVC_VIEW_GROUP_NUMBER
//			MVC_VIEW_COMBOBOX
//			MVC_VIEW_MAXTAMCMB
//			MVC_VIEW_INIBROW
//			MVC_VIEW_VIRTUAL
//			MVC_VIEW_PICTVAR	    

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2", oStruSF2, "SF2MASTER" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2_TOT", oStruTot, "SF2TOTAIS" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2_DES", oStruDes, "SF2DESCON" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SF2_FIN", oStruFin, "SF2FINANC" )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SD2", oStruSD2, "SD2DETAIL" )
//oView:AddIncrementField("VIEW_SD2","D2_ITEM")

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SEA", oStruSEA, "SEADETAIL" )

// Objeto do folder IMPOSTO
oView:AddOtherObject("IMPOSTOS", 	{|oOwner| Impostos(oOwner)	})

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( "SUPERIOR", 	30 ) // Box dos Cabeçalho do pedido de venda
oView:CreateHorizontalBox( "MEIO", 		37 ) // Box dos Itens do pedido e venda
oView:CreateHorizontalBox( "BAIXO", 	33 ) // Box dos folders do rodapé

// Folders do rodapé da tela do pedido de venda.
oView:CreateFolder("MYFOLDER","BAIXO")
oView:addSheet("MYFOLDER", STR0011, STR0011) // Folder Totais
oView:addSheet("MYFOLDER", STR0012, STR0012) // Folder Desconto/Frete/Despesas
oView:addSheet("MYFOLDER", STR0013, STR0013) // Folder Impostos
oView:addSheet("MYFOLDER", STR0014, STR0014) // Folder Titulos a Receber

// Criação dos box horizontais
oView:CreateHorizontalBox( "TOTAIS_PEDIDO"  , 100 , , , "MYFOLDER" , STR0011 ) // Box do folder totais do pedido
oView:CreateHorizontalBox( "DESCONTO"   	, 100 , , , "MYFOLDER" , STR0012 ) // Box do folder Desconto/Frete/Despesa
oView:CreateHorizontalBox( "IMPOSTOS"   	, 100 , , , "MYFOLDER" , STR0013 ) // Box do folder Impostos

// Criação dos box verticais
oView:CreateVerticalBox( "TITULOS_COND"  , 35 , , , "MYFOLDER" , STR0014 )  // Box para Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:CreateVerticalBox( "TITULOS_VENC"  , 65 , , , "MYFOLDER" , STR0014 )  // Grid de vencimentos

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( "VIEW_SF2"	    , "SUPERIOR" )  // Cabeçalho do pedido de venda
oView:SetOwnerView( "VIEW_SD2"	    , "MEIO" )      // Itens do pedido de venda
// Folders do rodapé da tela
oView:SetOwnerView(	"VIEW_SF2_TOT"	, "TOTAIS_PEDIDO" ) // Folder Totais
oView:SetOwnerView(	"VIEW_SF2_DES"	, "DESCONTO" )      // Folder Desconto/Frete/Despesa
oView:SetOwnerView(	"IMPOSTOS"	    , "IMPOSTOS" )      // Folder Impostos
// Folder Titulos a receber
oView:SetOwnerView(	"VIEW_SF2_FIN"	, "TITULOS_COND" )  // Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:SetOwnerView(	"VIEW_SEA"      , "TITULOS_VENC" )  // Grid de vencimentos

If !(FunName() == "SM4M010")
	oView:AddUserButton(STR0119, "CARGA",		{ |oView| If(M4M030RaOk(oView), M4M030Rate(oView), ) },,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_VIEW} )//"Incluir rateio por item" ## "Rateio"
	oView:AddUserButton(STR0147, "RECALC_MDI",	{ |oView| M4030Grade(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Inclui produto com grade
	
EndIf
oView:AddUserButton(STR0129, "POSCLI",		{ |oView| If(!Empty(oModel:GetValue("SF2MASTER", "F2_PESSOA")), ConPessoa(,"S","SF2"),) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE, MODEL_OPERATION_VIEW} )//"Consulta dados do Cliente" ## "Pessoa"
oView:AddUserButton(STR0170, "RECALC_MDI",	{ |oView| M4M030Lot(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Lote   

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} Impostos
Folder Impostos
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Impostos(oDlg)
Local oView 	 := FWViewActive()
Local oModel 	 := oView:GetModel()
Local oModelSD2  := oModel:GetModel("SD2DETAIL")
Local nOperation := oModel:GetOperation()
Local l010Visual := nOperation == MODEL_OPERATION_VIEW

PRIVATE bListRefresh	

bListRefresh	:= {|| (MaFisToCols(oModelSD2:aHeader,oModelSD2:aCols,,"MT100")),oView:Refresh()}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.,460)
aObjects := {}
AAdd( aObjects, { 120 , 86 ,.T. ,.F. } )
AAdd( aObjects, {  90 , 93 ,.T. ,.T. } )
AAdd( aObjects, {   0 , 75 ,.T. ,.F. } )

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects )

aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
		{{5,70,160,205,295},;
		{6,34,200,215},;
		{6,34,80,113,160,175},;
		{6,34,245,268,260},;
		{11,50,150,190},;
		{273,130,190,293,205}})
		
//aObjM010[9] := MaFisRodape(1,oDlg,,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l010Visual)
MaFisRodape(1,oDlg,,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l010Visual)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrModT
Estrutura auxiliar para o model de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVieT
Estrutura auxiliar para a view de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVieT( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''

bValid := &('{|| Nil}')
bRelac := &('{|| Nil}')

oStruct:AddField( ;
	"TOT_VALMER"           , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	STR0015                , ;              // [03] Titulo
	STR0015                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0017                , ;              // [03] Titulo
	STR0017                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_VALDES"           , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0016                , ;              // [03] Titulo
	STR0016                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_DESPES"           , ;              // [01] Campo
	"04"                   , ;              // [02] Ordem
	STR0018                , ;              // [03] Titulo
	STR0018                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_IMPOST"           , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	STR0019                , ;              // [03] Titulo
	STR0019                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_OUTDES"           , ;              // [01] Campo
	"06"                   , ;              // [02] Ordem
	STR0223                , ;              // [03] Titulo
	STR0223                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_SEGURO"           , ;              // [01] Campo
	"07"                   , ;              // [02] Ordem
	STR0253                , ;              // [03] Titulo
	STR0253                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_PEDIDO"           , ;              // [01] Campo
	"08"                   , ;              // [02] Ordem
	STR0094                , ;              // [03] Titulo
	STR0094                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVieD
Estrutura auxiliar para a view de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVieD( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''
bPictVar := Nil
bValid := &('{|| Nil}')
bRelac := &('{|| Nil}')

oStruct:AddField( ;
	"DES_VALDES"           , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	STR0021                , ;              // [03] Titulo
	STR0021                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0023                , ;              // [03] Titulo
	STR0023                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual


oStruct:AddField( ;
	"DES_DESPES"           , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0024                , ;              // [03] Titulo
	STR0024                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_OUTDES"           , ;              // [01] Campo
	"04"                   , ;              // [02] Ordem
	STR0222                , ;              // [03] Titulo
	STR0222                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_SEGURO"           , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	STR0252                , ;              // [03] Titulo
	STR0252                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_FREDES"           , ;              // [01] Campo
	"06"                   , ;              // [02] Ordem
	STR0025                , ;              // [03] Titulo
	STR0025                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999,999,999.99"    , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefChkView
Estrutura da view dos campos com os dados de cheque
@author Guilherme Spadaccia
@since 25/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefChkView(oStruSEA)

oStruSEA:AddField( ;
	"EA_BANCO"             , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	"Banco"                , ;              // [03] Titulo
	"Banco"                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    				   , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.T.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual
	
oStruSEA:AddField( ;
	"EA_AGENCIA"             , ;              // [01] Campo
	"02"                     , ;              // [02] Ordem
	"Agencia"                , ;              // [03] Titulo
	"Agencia"                , ;              // [04] Descricao
	NIL                      , ;              // [05] Help
	"GET"                    , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   		     , ;              // [07] Picture
	                         , ;              // [08] PictVar
	                         , ;              // [09] F3
	.T.   	                 , ;              // [10] Editavel
	                         , ;              // [11] Folder
	                         , ;              // [12] Group
	                         , ;              // [13] Lista Combo
	                         , ;              // [14] Tam Max Combo
	                         , ;              // [15] Inic. Browse
	.F.)                                      // [16] Virtual
	
oStruSEA:AddField( ;
	"EA_CONTA"               , ;              // [01] Campo
	"03"                     , ;              // [02] Ordem
	"Conta"                  , ;              // [03] Titulo
	"Conta"                  , ;              // [04] Descricao
	NIL                      , ;              // [05] Help
	"GET"                    , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   		     , ;              // [07] Picture
	                         , ;              // [08] PictVar
	                         , ;              // [09] F3
	.T.   	                 , ;              // [10] Editavel
	                         , ;              // [11] Folder
	                         , ;              // [12] Group
	                         , ;              // [13] Lista Combo
	                         , ;              // [14] Tam Max Combo
	                         , ;              // [15] Inic. Browse
	.F.)                                      // [16] Virtual 
	
oStruSEA:AddField( ;
	"EA_NUMCHK"                  , ;              // [01] Campo
	"04"                         , ;              // [02] Ordem
	"Num. Cheque"                , ;              // [03] Titulo
	"Num. Cheque"                , ;              // [04] Descricao
	NIL                          , ;              // [05] Help
	"GET"                        , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   	    	     , ;              // [07] Picture
	                             , ;              // [08] PictVar
	                             , ;              // [09] F3
	.T.   	                     , ;              // [10] Editavel
	                             , ;              // [11] Folder
	                             , ;              // [12] Group
	                             , ;              // [13] Lista Combo
	                             , ;              // [14] Tam Max Combo
	                             , ;              // [15] Inic. Browse
	.F.)                                          // [16] Virtual
	
oStruSEA:AddField( ;
	"EA_HISTORI"                 , ;              // [01] Campo
	"05"                         , ;              // [02] Ordem
	"Histórico"                  , ;              // [03] Titulo
	"Histórico"                  , ;              // [04] Descricao
	NIL                          , ;              // [05] Help
	"GET"                        , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	""    		   	    	     , ;              // [07] Picture
	                             , ;              // [08] PictVar
	                             , ;              // [09] F3
	.T.   	                     , ;              // [10] Editavel
	                             , ;              // [11] Folder
	                             , ;              // [12] Group
	                             , ;              // [13] Lista Combo
	                             , ;              // [14] Tam Max Combo
	                             , ;              // [15] Inic. Browse
	.F.)                                          // [16] Virtual
	
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} M4030Grade 
Executa o processo de grade de produtos    
@author Guilherme Spadaccia Leme
@since 14/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4030Grade(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()
Local lContinua  := .T.

If !Empty(oModel:GetValue("SD2DETAIL", "D2_CODPROD"))
	HELP(2,"GRADE",STR0148,STR0149) //"O campo produto deve estar em branco"###"Limpar o campo produto"
	lContinua := .F.
EndIf      
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_TIPO"))
	HELP(2,"GRADE",STR0150,STR0151) //"O campo Tipo não foi preenchido"###"Preencha o campo Tipo"
	lContinua := .F.
EndIf     
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_DOC"))
	HELP(2,"GRADE",STR0152,STR0153) //"O campo Documento n'ao foi preenchido"###"Preencha o campo Documento"
	lContinua := .F.
EndIf 
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_PESSOA"))
	HELP(2,"GRADE",STR0154,STR0155) //"O campo Pessoa n'ao foi preenchido"###"Preencha o campo Pessoa"
	lContinua := .F.
EndIf                                                                                               
If lContinua .AND. Empty(oModel:GetValue("SF2MASTER", "F2_ESPECIE"))
	HELP(2,"GRADE",STR0156,STR0157) //"O campo Especie n'ao foi preenchido"###"Preencha o campo Especie"
	lContinua := .F.
EndIf 

If lContinua .AND. Pergunte("M4M03G",.T.) 
	SetFocus(5272) //Altera o foco para o campo DS_CODPROD unica forma GETGRADE funcionar corretamente
	GetGrade("SD2", MV_PAR01)	
EndIf


RestArea( aArea )            

Pergunte("M4M030",.F.)

Return Nil	     


//-------------------------------------------------------------------
/*/{Protheus.doc} M4M030Lot
Executa o processo de alteração do lote do item do pedido de venda
@author David Moraes
@since 15/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M030Lot(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       

If oModel:GetValue("SF2MASTER","F2_TIPO") <> "2"
	SmBrwLote(oModel:GetValue("SD2DETAIL","D2_CODPROD"), ,"","SD2")
EndIf

RestArea( aArea )

Return Nil