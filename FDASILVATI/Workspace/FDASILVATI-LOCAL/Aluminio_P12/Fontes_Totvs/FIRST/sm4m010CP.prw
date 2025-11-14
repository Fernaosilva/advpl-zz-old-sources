#INCLUDE "sm4m010.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF do Pedido de Venda
@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel     :=  FWLoadModel( "SM4M030" )
// Cria a estrutura a ser usada na View
Local oStruSC5   := FWFormStruct( 2, "SC5" )  
Local oStruSC6   := FWFormStruct( 2, "SC6" )
Local oStruSEA   := FWFormStruct( 2, "SEA" )
Local oStruTot   := DefStrVieT()
Local oStruDes   := DefStrVieD()
Local oStruFin   := DefStrVieF()
Local oView  

// Campos do folder Totais
oStruTot:AddGroup( "Grupo01", ".", "Mercadoria", 1 )
oStruTot:AddGroup( "Grupo02", ".", "Pedido", 1 )

oStruTot:SetProperty( "*"         , MVC_VIEW_GROUP_NUMBER, "Grupo02" ) 
oStruTot:SetProperty( "TOT_VALMER", MVC_VIEW_GROUP_NUMBER, "Grupo01" )
oStruTot:SetProperty( "TOT_FRETE" , MVC_VIEW_GROUP_NUMBER, "Grupo01" )

// Campos do folder desconto/frete/despesa
oStruDes:AddGroup( "Grupo01", ".", STR0026+"/"+STR0027, 1 ) //"Frete/Despesa"
oStruDes:AddGroup( "Grupo02", ".", STR0025, 1 ) //"Desconto"

oStruDes:SetProperty( "*"         , MVC_VIEW_GROUP_NUMBER, "Grupo02" ) 
oStruDes:SetProperty( "DES_VALDES", MVC_VIEW_GROUP_NUMBER, "Grupo01" )

//Grid do Pedido de venda
oStruSC6:SetProperty( "C6_PRCUNI" , MVC_VIEW_CANCHANGE   , GETMV("MV_PVALTPR",.F.,"N") == "S" )

//Comissão vendedor
oStruSC5:SetProperty( "C5_COMIS1" , MVC_VIEW_CANCHANGE   , GETMV("MV_ALTCOMV",.F.,"N") == "S" )
oStruSC5:SetProperty( "C5_COMIS2" , MVC_VIEW_CANCHANGE   , GETMV("MV_ALTCOMV",.F.,"N") == "S" )
oStruSC5:SetProperty( "C5_COMIS3" , MVC_VIEW_CANCHANGE   , GETMV("MV_ALTCOMV",.F.,"N") == "S" )

//oStruSEA:SetProperty( "*"         , MVC_VIEW_CANCHANGE, "EA_MOEDA" ) 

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
//

//Bloqueia alguns campos do cabeçalho que não devem ser alterados. 
BlockField(oStruSC5) 
//Todos os campos do financeiro e itens são read-only
oStruSEA:SetProperty( "*"         , MVC_VIEW_CANCHANGE, .F. )
oStruSC6:SetProperty( "*"         , MVC_VIEW_CANCHANGE, .F. )
oStruFin:SetProperty( '*' , MVC_VIEW_CANCHANGE,.F.)
oStruFin:SetProperty( 'FIN_CODCAT' , MVC_VIEW_CANCHANGE,.T.)
oStruSC5:SetProperty( 'C5_TIPO' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_PESSOA' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_EMISSAO' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_REVENC' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_TABELA' , MVC_VIEW_CANCHANGE,.F.)
//oStruSC5:SetProperty( 'C5_QTDVOL' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_PESBRUT' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_PESBRUT' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_ENDALT' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_UFDEST' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_CSHOPID' , MVC_VIEW_CANCHANGE,.F.)
oStruSC5:SetProperty( 'C5_CSHOPST' , MVC_VIEW_CANCHANGE,.F.)

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5", oStruSC5, "SC5MASTER" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5_TOT", oStruTot, "SC5TOTAIS" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5_DES", oStruDes, "SC5DESCON" )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SC5_FIN", oStruFin, "SC5FINANC" )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_SC6", oStruSC6, "SC6DETAIL" )
//oView:AddIncrementField("VIEW_SC6","C6_ITEM")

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
oView:addSheet("MYFOLDER", STR0015, STR0015) // Folder Totais
oView:addSheet("MYFOLDER", STR0016, STR0016) // Folder Desconto/Frete/Despesas
oView:addSheet("MYFOLDER", STR0017, STR0017) // Folder Impostos
oView:addSheet("MYFOLDER", STR0018, STR0018) // Folder Titulos a Receber

// Criação dos box horizontais
oView:CreateHorizontalBox( "TOTAIS_PEDIDO"  , 100 , , , "MYFOLDER" , STR0015 ) // Box do folder totais do pedido
oView:CreateHorizontalBox( "DESCONTO"   	, 100 , , , "MYFOLDER" , STR0016 ) // Box do folder Desconto/Frete/Despesa
oView:CreateHorizontalBox( "IMPOSTOS"   	, 100 , , , "MYFOLDER" , STR0017 ) // Box do folder Impostos

// Criação dos box verticais
oView:CreateVerticalBox( "TITULOS_COND"  , 35 , , , "MYFOLDER" , STR0018 )  // Box para Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:CreateVerticalBox( "TITULOS_VENC"  , 65 , , , "MYFOLDER" , STR0018 )  // Grid de vencimentos

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( "VIEW_SC5"	    , "SUPERIOR" )  // Cabeçalho do pedido de venda
oView:SetOwnerView( "VIEW_SC6"	    , "MEIO" )      // Itens do pedido de venda
// Folders do rodapé da tela
oView:SetOwnerView(	"VIEW_SC5_TOT"	, "TOTAIS_PEDIDO" ) // Folder Totais
oView:SetOwnerView(	"VIEW_SC5_DES"	, "DESCONTO" )      // Folder Desconto/Frete/Despesa
oView:SetOwnerView(	"IMPOSTOS"	    , "IMPOSTOS" )      // Folder Impostos
// Folder Titulos a receber
oView:SetOwnerView(	"VIEW_SC5_FIN"	, "TITULOS_COND" )  // Campos de Condição de Pagamento, Descrição, Categoria, Moeda
oView:SetOwnerView(	"VIEW_SEA"      , "TITULOS_VENC" )  // Grid de vencimentos

// Valida a ativação da view
oView:SetViewCanActivate({|oModel|M4M010OsVA(oModel,oView)})

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} BlockField
Desabilita o "Can Change" dos campos do cabeçalho
@author Felipe Leno
@since 01/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BlockField(oModel)
Local aBlockeds 	:= GetBlocked() //Campos da SC5 que não devem ser alterados
Local nI		:= 0

For nI := 1 To Len(aBlockeds)
	oModel:SetProperty(aBlockeds[nI], MVC_VIEW_CANCHANGE, .F. )
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetBlocked
Retorna campos da SC5 que não podem ser alterados;
@author Felipe Leno
@since 01/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetBlocked(oModel)
Local aBlockeds := {}

Aadd(aBlockeds,"C5_NUM")
Aadd(aBlockeds,"C5_TIPO")
Aadd(aBlockeds,"C5_PESSOA")
//Aadd(aBlockeds,"C5_TIPOCLI")
Aadd(aBlockeds,"C5_TABELA")

Return aBlockeds

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrModT
Estrutura auxiliar para o model de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrModT(  )
Local aArea    := GetArea()
Local bValid   := { || }
Local bWhen    := { || }
Local bRelac   := { || }

oStruct := FWFormModelStruct():New()

bValid :=  bValid := { |A,B,C,D| FwInitCpo(A,B,C), lRetorno := .T., FwCloseCpo( A, B, C, lRetorno ), lRetorno }
bWhen  :=  {||.F.} //Campos Read-Only
oStruct:AddField( ;
	STR0019               , ;              // [01] Titulo do campo
	STR0019               , ;              // [02] ToolTip do campo
	"TOT_VALMER"          , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	14                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	Nil                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                   // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0021                , ;              // [01] Titulo do campo
    STR0021                , ;              // [02] ToolTip do campo
	"TOT_FRETE"            , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0020                , ;              // [01] Titulo do campo
	STR0020                , ;              // [02] ToolTip do campo
	"TOT_VALDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 		                            // [14] Indica se o campo é virtual
                              
oStruct:AddField( ;
	STR0022                , ;              // [01] Titulo do campo
	STR0022                , ;              // [02] ToolTip do campo
	"TOT_DESPES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0023                , ;              // [01] Titulo do campo
	STR0023                , ;              // [02] ToolTip do campo
	"TOT_IMPOST"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0308                , ;              // [01] Titulo do campo
	STR0308                , ;              // [02] ToolTip do campo
	"TOT_OUTDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

oStruct:AddField( ;
	STR0024                , ;              // [01] Titulo do campo
	STR0024                , ;              // [02] ToolTip do campo
	"TOT_PEDIDO"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                    , ;              // [11] Code-block de inicializacao do campo
	Nil                    , ;              // [12] Indica se trata-se de um campo chave
	.T.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

RestArea( aArea )

Return oStruct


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
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"TOT_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0021                , ;              // [03] Titulo
	STR0021                , ;              // [04] Descricao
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
	STR0020                , ;              // [03] Titulo
	STR0020                , ;              // [04] Descricao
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
	STR0022                , ;              // [03] Titulo
	STR0022                , ;              // [04] Descricao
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
	STR0023                , ;              // [03] Titulo
	STR0023                , ;              // [04] Descricao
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
	STR0308                , ;              // [03] Titulo
	STR0308                , ;              // [04] Descricao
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
	"07"                   , ;              // [02] Ordem
	STR0024                , ;              // [03] Titulo
	STR0024                , ;              // [04] Descricao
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
/*/{Protheus.doc} DefStrModD
Estrutura auxiliar para o model de desconto
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrModD(  )
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := {||.F.} //Campos Read-only
Local bRelac   := Nil

oStruct := FWFormModelStruct():New()

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_FRETE).And.A010VFold("NF_FRETE",M->DES_FRETE)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0026               , ;              // [01] Titulo do campo
	STR0026               , ;              // [02] ToolTip do campo
	"DES_FRETE"           , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	14                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_DESPES).And.A010VFold("NF_DESPESA",M->DES_DESPES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0027                , ;              // [01] Titulo do campo
	STR0027                , ;              // [02] ToolTip do campo
	"DES_DESPES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual

bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := IIF(VldDesSC6(.F.),(Positivo(M->DES_VALDES) .And. FValDesc() .And. A010VFold("NF_DESCONTO",M->DES_VALDES)),.F.), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ') 

oStruct:AddField( ;
	STR0025                , ;              // [01] Titulo do campo
	STR0025                , ;              // [02] ToolTip do campo
	"DES_VALDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.) 		                            // [14] Indica se o campo é virtual
                              
bValid :=  &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Positivo(M->DES_OUTDES).And.A010VFold("NF_OUTDESP",M->DES_OUTDES)), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0307                , ;              // [01] Titulo do campo
	STR0307                , ;              // [02] ToolTip do campo
	"DES_OUTDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                    // [14] Indica se o campo é virtual

bValid := Nil
bRelac := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (oModel:GetValue("DES_FRETE")+oModel:GetValue("DES_DESPES")+oModel:GetValue("DES_OUTDES")), FwCloseCpo( oModel, cID, xValue, .T.), lRetorno } ' ) 

oStruct:AddField( ;
	STR0028                , ;              // [01] Titulo do campo
	STR0028                , ;              // [02] ToolTip do campo
	"DES_FREDES"           , ;              // [03] Id do Field
	"N"                    , ;              // [04] Tipo do campo
	14                     , ;              // [05] Tamanho do campo
	2                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	Nil                    , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	NIL                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 		    	                    // [14] Indica se o campo é virtual

oStruct:AddTrigger( ;
	"DES_FRETE"    , ;                                 // [01] Id do campo de origem
	"DES_FREDES"   , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES")}  )   // [04] Bloco de codigo de execução do gatilho
	
oStruct:AddTrigger( ;
	"DES_DESPES"  , ;                                  // [01] Id do campo de origem
	"DES_FREDES"  , ;                                  // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES")} )   // [04] Bloco de codigo de execução do gatilho

oStruct:AddTrigger( ;
	"DES_OUTDES"  , ;                                  // [01] Id do campo de origem
	"DES_FREDES"  , ;                                  // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| oModel:GetValue("DES_FRETE")+ oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_OUTDES")} )   // [04] Bloco de codigo de execução do gatilho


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
	.F.)                                    // [16] Virtual

oStruct:AddField( ;
	"DES_FRETE"            , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0026                , ;              // [03] Titulo
	STR0026                , ;              // [04] Descricao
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
	"DES_DESPES"           , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0027                , ;              // [03] Titulo
	STR0027                , ;              // [04] Descricao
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
	"DES_OUTDES"           , ;              // [01] Campo
	"04"                   , ;              // [02] Ordem
	STR0307                , ;              // [03] Titulo
	STR0307                , ;              // [04] Descricao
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
	"DES_FREDES"           , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	STR0028                , ;              // [03] Titulo
	STR0028                , ;              // [04] Descricao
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
/*/{Protheus.doc} DefStrModF
Estrutura auxiliar para o model de titulos do financeiro
@author Wilson Jorge Tedokon
@since 30/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrModF(  )
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := {||.F.}
Local bRelac   := Nil
Local aCombo   := {}

oStruct := FWFormModelStruct():New()

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (ExistCPO("SE6") .And. A010DuplMV()), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0031               , ;              // [01] Titulo do campo
	STR0031               , ;              // [02] ToolTip do campo
	"FIN_COND"            , ;              // [03] Id do Field
	"C"                   , ;              // [04] Tipo do campo
	3                     , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual

bValid := Nil

oStruct:AddField( ;
	STR0032                , ;              // [01] Titulo do campo
	STR0032                , ;              // [02] ToolTip do campo
	"FIN_DESCRI"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	20                     , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                    // [14] Indica se o campo é virtual

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (Vazio() .Or. (SMVldCat(oModel:GetValue("FIN_CODCAT"),"1") .And. ValidCat())), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	STR0033                , ;              // [01] Titulo do campo
	STR0033                , ;              // [02] ToolTip do campo
	"FIN_CODCAT"           , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	10                     , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	Nil                    , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.) 		                            // [14] Indica se o campo é virtual
                              
bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (A010DuplMV()), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )
bRelac := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ("1"), FwCloseCpo( oModel, cID, xValue, .T.), lRetorno } ' ) 

aCombo := {	STR0029,; // Moeda Corrente
			"2=" + GetMv("MV_MOEDA2"),;
			"3=" + GetMv("MV_MOEDA3"),;
			"4=" + GetMv("MV_MOEDA4"),;
			"5=" + GetMv("MV_MOEDA5")}

oStruct:AddField( ;
	STR0034                , ;              // [01] Titulo do campo
	STR0034                , ;              // [02] ToolTip do campo
	"FIN_MOEDA"            , ;              // [03] Id do Field
	"C"                    , ;              // [04] Tipo do campo
	1                      , ;              // [05] Tamanho do campo
	0                      , ;              // [06] Decimal do campo
	bValid                 , ;              // [07] Code-block de validação do campo
	bWhen                  , ;              // [08] Code-block de validação When do campo
	aCombo  , ;              // [09] Lista de valores permitido do campo
	.F.                    , ;              // [10] Indica se o campo tem preenchimento obrigatório
	bRelac                 , ;              // [11] Code-block de inicializacao do campo
	NIL                    , ;              // [12] Indica se trata-se de um campo chave
	.F.                    , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.F.) 		    	                    // [14] Indica se o campo é virtual

oStruct:AddTrigger( ;
	"FIN_COND"    , ;                                 // [01] Id do campo de origem
	"FIN_DESCRI"   , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| Posicione("SE6",1,oModel:GetValue("FIN_COND"), "E6_DESCRI")}  )   // [04] Bloco de codigo de execução do gatilho

RestArea( aArea )

Return oStruct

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
Local oModelSC6  := oModel:GetModel("SC6DETAIL")
Local nOperation := oModel:GetOperation()
Local l010Visual := .T.//nOperation == MODEL_OPERATION_VIEW

PRIVATE bListRefresh	

bListRefresh	:= {|| (	MaFisToCols(oModelSC6:aHeader,oModelSC6:aCols,,"MT100")),;
							oModel:LoadValue("SC5MASTER","C5_STATUS",oModel:GetValue("SC5MASTER","C5_STATUS")),;
							oView:Refresh()}	// Carrega os valores da Funcao fiscal e executa o Refresh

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
		
MaFisRodape(1,oDlg,,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l010Visual)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010OsVA
Valida a ativação da view
@param oModel - objeto do Model
		oView - objeto da View
@return lRet - Verdadeiro
@author Bruno Akyo Kubagawa
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010OsVA(oModel,oView)
Local lRet := .T.
Local nOperation := oModel:GetOperation()

oView:aUserButtons := {} // Limpo os botões

// Criação dos botões específicos da rotina.
If ((nOperation == MODEL_OPERATION_VIEW .Or. nOperation == MODEL_OPERATION_UPDATE) .And. !(SC5->C5_STATUS $ "7/8")) .or. MV_PAR02 == 2 // Pedido de Venda
	oView:AddUserButton(STR0171, "RECALC_MDI",{ |oView| M4M010OsLt(oView) },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//Lote
	oView:AddUserButton(STR0132, "CARGA",		{ |oView| M4M010Rate(oView) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE,MODEL_OPERATION_VIEW} )//"Incluir rateio por item" ## "Rateio"
	oView:AddUserButton(STR0154, "POSCLI",		{ |oView| If(!Empty(oModel:GetValue("SC5MASTER", "C5_PESSOA")), ConPessoa(,"S","SC5"),) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Consulta dados do Cliente" ## "Pessoa"
	oModel:SetDescription(STR0008)
Else     
	oView:AddUserButton(STR0154, "POSCLI",		{ ||If(!Empty(oModel:GetValue("SC5MASTER", "C5_PESSOA")), ConPessoa(,"S","SC5"), ) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//"Consulta dados do Cliente" ## "Pessoa"
	oModel:SetDescription(STR0134)
EndIf

oModel:GetModel( "SC6DETAIL" ):SetNoInsertLine(.T.) //Bloqueia a inserção de linha
oModel:GetModel( "SC6DETAIL" ):SetNoDeleteLine(.T.) //Bloqueia a exclusão de linha

aColsSDE := {}

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010OSLt
Executa o processo de alteração do lote do item do pedido de venda
@param oView - Objeto da View
@author Bruno Akyo Kubagawa
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010OSLt(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       

If oModel:GetValue("SC5MASTER","C5_TIPO") <>  "2"
	SmBrwLote(oModel:GetValue("SC6DETAIL","C6_CODPROD"), oModel:GetValue("SC6DETAIL","C6_LOCAL"),"","SC6")
EndIf

RestArea( aArea )

Return Nil