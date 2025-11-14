#INCLUDE "AGRA860.CH"
#INCLUDE "PROTHEUS.CH"
#Include "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

Static oArqTemp   := Nil
Static __oOBrowse := Nil

/*/{Protheus.doc} AGRA860
Programação de Entrega
@author joaquim.burjack
@since 22/12/2016
@version undefined

@type function
/*/
Function AGRA860()
	Local oBrowse  	 := Nil
	Local bKeyF12    := {||AGRA860PERG()}
	Local aSeek      := {}
	Local aFieFilter := {}
	//Local nRecSM0 := SM0->(RECNO())

	Private _cAliasTRB  := ""
	Private _aTPTB      := {}	

	/* Grupo de perguntas AGRA860
	mv_par01 - Safra
	mv_par02 - Data De
	mv_par03 - Data Ate
	*/

	If !isv12("12")
		AjustaSX1()
	EndIf

	SetKey( VK_F12, bKeyF12)
	Pergunte('AGRA860', .T.)

	//Monta a estrutura da tabela temporária
	AGRA860STT()

	//Monta tabela temporaria
	AGRA860TRB()

	Aadd(aSeek,{"Filial+Pedido" ,{{"", TamSX3("C9_PEDIDO")[3] , TamSX3("C9_FILIAL")[1]+TamSX3("C9_PEDIDO")[1] , TamSX3("C9_PEDIDO")[2] , PesqPict("SC9","C9_PEDIDO") }}, 2, .T. } )

	//Campos que irão compor a tela de filtro
	Aadd(aFieFilter,{"(_cAliasTRB)->FILIAL"   , "Filial"     , TamSX3("C9_FILIAL")[3]  , TamSX3("C9_FILIAL")[1]  , TamSX3("C9_FILIAL")[2]  ,PesqPict("SC9","C9_FILIAL") })
	Aadd(aFieFilter,{"(_cAliasTRB)->PEDIDO"   , "Pedido"     , TamSX3("C9_PEDIDO")[3]  , TamSX3("C9_PEDIDO")[1]  , TamSX3("C9_PEDIDO")[2]  ,PesqPict("SC9","C9_PEDIDO") })
	Aadd(aFieFilter,{"(_cAliasTRB)->ITEM"     , "Item"       , TamSX3("C9_ITEM")[3]    , TamSX3("C9_ITEM")[1]    , TamSX3("C9_ITEM")[2]    ,PesqPict("SC9","C9_ITEM")})
	Aadd(aFieFilter,{"(_cAliasTRB)->SEQUENCIA", "Sequencia"  , TamSX3("C9_SEQUEN")[3]  , TamSX3("C9_SEQUEN")[1]  , TamSX3("C9_SEQUEN")[2]  ,PesqPict("SC9","C9_SEQUEN")})
	Aadd(aFieFilter,{"(_cAliasTRB)->PRODUTO"  , "Produto"    , TamSX3("C9_PRODUTO")[3] , TamSX3("C9_PRODUTO")[1] , TamSX3("C9_PRODUTO")[2] ,PesqPict("SC9","C9_PRODUTO")})
	Aadd(aFieFilter,{"(_cAliasTRB)->CLIENTE"  , "Cliente"    , TamSX3("C6_CLI")[3]     , TamSX3("C6_CLI")[1]     , TamSX3("C6_CLI")[2]     ,PesqPict("SC6","C6_CLI")})
	Aadd(aFieFilter,{"(_cAliasTRB)->LOJA"     , "Loja"       , TamSX3("C6_LOJA")[3]    , TamSX3("C6_LOJA")[1]    , TamSX3("C6_LOJA")[2]    ,PesqPict("SC6","C6_LOJA")})
	Aadd(aFieFilter,{"(_cAliasTRB)->NOME"     , "Nome"       , TamSX3("A1_NOME")[3]    , TamSX3("A1_NOME")[1]    , TamSX3("A1_NOME")[2]    ,PesqPict("SA1","A1_NOME")})
	Aadd(aFieFilter,{"(_cAliasTRB)->MUNICIPIO", "Município"  , TamSX3("A1_MUN")[3]     , TamSX3("A1_MUN")[1]     , TamSX3("A1_MUN")[2]     ,PesqPict("SA1","A1_MUN")})
	Aadd(aFieFilter,{"(_cAliasTRB)->VENDEDOR" , "Vendedor"   , TamSX3("C5_VEND1")[3]   , TamSX3("C5_VEND1")[1]   , TamSX3("A1_EST")[2]     ,PesqPict("SA1","A1_EST")})
	Aadd(aFieFilter,{"(_cAliasTRB)->UF"       , "UF"         , TamSX3("A1_EST")[3]     , TamSX3("A1_EST")[1]     , TamSX3("C5_VEND1")[2]   ,PesqPict("SC5","C5_VEND1")})
	Aadd(aFieFilter,{"(_cAliasTRB)->TPFRETE"  , "Tipo Frete" , TamSX3("C5_TPFRETE")[3] , TamSX3("C5_TPFRETE")[1] , TamSX3("C5_TPFRETE")[2] ,PesqPict("SC5","C5_TPFRETE")})
	Aadd(aFieFilter,{"(_cAliasTRB)->CULTURA"  , "Cultura"    , TamSX3("C6_CULTRA")[3]  , TamSX3("C6_CULTRA")[1]  , TamSX3("C6_CULTRA")[2]  ,PesqPict("SC6","C6_CULTRA")})
	Aadd(aFieFilter,{"(_cAliasTRB)->CULTIVAR" , "Cultivar"   , TamSX3("C6_CTVAR")[3]   , TamSX3("C6_CTVAR")[1]   , TamSX3("C6_CTVAR")[2]   ,PesqPict("SC6","C6_CTVAR")})
	Aadd(aFieFilter,{"(_cAliasTRB)->CATEGORIA", "Categoria"  , TamSX3("C6_CATEG")[3]   , TamSX3("C6_CATEG")[1]   , TamSX3("C6_CATEG")[2]   ,PesqPict("SC6","C6_CATEG")})
	Aadd(aFieFilter,{"(_cAliasTRB)->PENEIRA"  , "Peneira"    , TamSX3("C6_PENE")[3]    , TamSX3("C6_PENE")[1]    , TamSX3("C6_PENE")[2]    ,PesqPict("SC6","C6_PENE")})
	Aadd(aFieFilter,{"(_cAliasTRB)->LOCAL"    , "Local"      , TamSX3("C6_LOCAL")[3]   , TamSX3("C6_LOCAL")[1]   , TamSX3("C6_LOCAL")[2]   ,PesqPict("SC6","C6_LOCAL")})
	Aadd(aFieFilter,{"(_cAliasTRB)->SAFRA"    , "Safra"      , TamSX3("C5_CODSAF")[3]  , TamSX3("C5_CODSAF")[1]  , TamSX3("C5_CODSAF")[2]  ,PesqPict("SC5","C5_CODSAF")})
	Aadd(aFieFilter,{"(_cAliasTRB)->QTDVEN"   , "Qtd Vendida", TamSX3("C6_QTDVEN")[3]  , TamSX3("C6_QTDVEN")[1]  , TamSX3("C6_QTDVEN")[2]  ,PesqPict("SC6","C6_QTDVEN")})
	Aadd(aFieFilter,{"(_cAliasTRB)->QTDVEN2"  , "Qtd Vend2"  , TamSX3("C6_UNSVEN")[3]  , TamSX3("C6_UNSVEN")[1]  , TamSX3("C6_UNSVEN")[2]  ,PesqPict("SC6","C6_UNSVEN")})
	Aadd(aFieFilter,{"(_cAliasTRB)->QTDLIB"   , "Qtd Lib"    , TamSX3("C9_QTDLIB")[3]  , TamSX3("C9_QTDLIB")[1]  , TamSX3("C9_QTDLIB")[2]  ,PesqPict("SC9","C9_QTDLIB")})
	Aadd(aFieFilter,{"(_cAliasTRB)->QTDLIB2"  , "Qtd Lib2"   , TamSX3("C9_QTDLIB2")[3] , TamSX3("C9_QTDLIB2")[1] , TamSX3("C9_QTDLIB2")[2] ,PesqPict("SC9","C9_QTDLIB2")})
	Aadd(aFieFilter,{"(_cAliasTRB)->UM"       , "Un. medida" , TamSX3("C6_UM")[3]      , TamSX3("C6_UM")[1]      , TamSX3("C6_UM")[2]      ,PesqPict("SC6","C6_UM")})
	Aadd(aFieFilter,{"(_cAliasTRB)->UM2"      , "Un. med. 2" , TamSX3("C6_SEGUM")[3]   , TamSX3("C6_SEGUM")[1]   , TamSX3("C6_SEGUM")[2]   ,PesqPict("SC6","C6_SEGUM")})
	Aadd(aFieFilter,{"(_cAliasTRB)->DTPROG"   , "Data Prog"  , TamSX3("NJ5_DTPROG")[3] , TamSX3("NJ5_DTPROG")[1] , TamSX3("NJ5_DTPROG")[2] ,PesqPict("NJ5","NJ5_DTPROG")})
	Aadd(aFieFilter,{"(_cAliasTRB)->DTPREV"   , "Data Prev"  , TamSX3("C9_DATENT")[3]  , TamSX3("C9_DATENT")[1]  , TamSX3("C9_DATENT")[2]  ,PesqPict("SC9","C9_DATENT")})

	(_cAliasTRB) -> (DbSetOrder(1))
	//Instancia o objeto Browse
	oBrowse := FWMBrowse():New()
	oBrowse:SetTemporary(.T.)
	oBrowse:SetAlias(_cAliasTRB)
	oBrowse:SetDescription( STR0001 ) //Programação de entrega
	oBrowse:SetSeek(.T.,aSeek)
	oBrowse:DisableDetails()
	oBrowse:SetUseFilter(.T.)
	oBrowse:SetUseCaseFilter(.T.)
	oBrowse:SetFieldFilter(aFieFilter)
	oBrowse:SetDBFFilter(.T.)

	oBrowse:AddLegend( "(_cAliasTRB)->status == '1'"	, "RED"			, "Agd. Aprovação")                   
	oBrowse:AddLegend( "(_cAliasTRB)->status == '2'"	, "YELLOW"		, "Aprovado")                         
	oBrowse:AddLegend( "(_cAliasTRB)->status == '3'"	, "GREEN"		, "Aprovado manualmente")             
	oBrowse:AddLegend( "(_cAliasTRB)->status == '4'"	, "WHITE"		, "Item sem liberação")               
	oBrowse:AddLegend( "(_cAliasTRB)->status == '5'"	, "BLUE"		, "Item liberado sem prog de entrega")
	oBrowse:AddLegend( "(_cAliasTRB)->status == '6'"	, "PINK"		, "Carga Montada" ) 
	oBrowse:AddLegend( "(_cAliasTRB)->status == '7'"	, "BLACK"		, "Nota emitida" ) 	

	ADD COLUMN oColumn DATA { || &(_aTPTB[1,1]) } TITLE "Filial"        SIZE  _aTPTB[1,3]  ;
	PICTURE PesqPict("SC9","C9_FILIAL") 	TYPE TamSX3("C9_FILIAL")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[7,1]) } TITLE "Pedido"        SIZE  _aTPTB[7,3]  ;
	PICTURE PesqPict("SC9","C9_PEDIDO") 	TYPE TamSX3("C9_PEDIDO")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[8,1]) } TITLE "Item"          SIZE  _aTPTB[8,3]  ;
	PICTURE PesqPict("SC9","C9_ITEM") 	    TYPE TamSX3("C9_ITEM")    [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[3,1]) } TITLE "Cliente"       SIZE  _aTPTB[3,3]  ;
	PICTURE PesqPict("SC6","C6_CLI") 		TYPE TamSX3("C6_CLI")     [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[25,1]) } TITLE "Loja"         SIZE  _aTPTB[25,3] ;
	PICTURE PesqPict("SC6","C6_LOJA") 	TYPE TamSX3("C6_LOJA")       [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[4,1]) } TITLE "Nome"          SIZE  _aTPTB[4,3]  ;
	PICTURE PesqPict("SA1","A1_NOME") 		TYPE TamSX3("A1_NOME")    [3]	OF oBrowse	
	ADD COLUMN oColumn DATA { || &(_aTPTB[5,1]) } TITLE "Município"     SIZE  _aTPTB[5,3]  ;
	PICTURE PesqPict("SA1","A1_MUN") 		TYPE TamSX3("A1_MUN")     [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[6,1]) } TITLE "UF"            SIZE  _aTPTB[6,3]  ;
	PICTURE PesqPict("SA1","A1_EST") 		TYPE TamSX3("A1_EST")     [3]	OF oBrowse	
	ADD COLUMN oColumn DATA { || &(_aTPTB[11,1])} TITLE "Qtd Venda"     SIZE _aTPTB[11,3]  ;
	PICTURE PesqPict("SC6","C6_QTDVEN") 	TYPE TamSX3("C6_QTDVEN")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[12,1])} TITLE "Un. Med"       SIZE _aTPTB[12,3]  ;
	PICTURE PesqPict("SC6","C6_UM") 		TYPE TamSX3("C6_UM")      [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[13,1])} TITLE "Qtd Venda 2"   SIZE  _aTPTB[13,3] ;
	PICTURE PesqPict("SC6","C6_UNSVEN") 	TYPE TamSX3("C6_UNSVEN")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[14,1])} TITLE "Un. Med 2"     SIZE  _aTPTB[14,3] ;
	PICTURE PesqPict("SC6","C6_SEGUM") 		TYPE TamSX3("C6_SEGUM")   [3]	OF oBrowsE
	ADD COLUMN oColumn DATA { || &(_aTPTB[16,1])} TITLE "Qtd Liberada"  SIZE _aTPTB[16,3] ;
	PICTURE PesqPict("SC9","C9_QTDLIB") 	TYPE TamSX3("C9_QTDLIB")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[17,1])} TITLE "Qtd Lib 2"     SIZE _aTPTB[17,3] ;
	PICTURE PesqPict("SC9","C9_QTDLIB2") 	TYPE TamSX3("C9_QTDLIB2") [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[18,1])} TITLE "Dt Prevista"   SIZE _aTPTB[18,3] ;
	PICTURE PesqPict("SC9","C9_DATENT") 	TYPE TamSX3("C9_DATENT")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[27,1])} TITLE "Dt Programada" SIZE _aTPTB[27,3] ;
	PICTURE PesqPict("NJ5","NJ5_DTPROG") 	TYPE TamSX3("NJ5_DTPROG")  [3]	OF oBrowse		 
	ADD COLUMN oColumn DATA { || &(_aTPTB[10,1])} TITLE "Produto"       SIZE _aTPTB[10,3]  ;
	PICTURE PesqPict("SC9","C9_PRODUTO") 	TYPE TamSX3("C9_PRODUTO") [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[9,1]) } TITLE "Sequen"        SIZE  _aTPTB[9,3]  ;
	PICTURE PesqPict("SC9","C9_SEQUEN") 	TYPE TamSX3("C9_SEQUEN")  [3]	OF oBrowse	 	
	ADD COLUMN oColumn DATA { || &(_aTPTB[26,1])} TITLE "Vendedor"      SIZE  _aTPTB[26,3] ;
	PICTURE PesqPict("SC5","C5_VEND1") 		TYPE TamSX3("C5_VEND1")   [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[28,1])} TITLE "Nome Vendedor" SIZE  _aTPTB[28,3]  ;
	PICTURE PesqPict("SA3","A3_NOME") 		TYPE TamSX3("A3_NOME")    [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[15,1])} TITLE "Tp Frete"      SIZE  15 ;
	PICTURE "@!" 	TYPE TamSX3("C5_TPFRETE") [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[19,1])} TITLE "Cultura"       SIZE _aTPTB[19,3] ;
	PICTURE PesqPict("SC6","C6_CULTRA") 	TYPE TamSX3("C6_CULTRA")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[20,1])} TITLE "Cultivar"      SIZE _aTPTB[20,3] ;
	PICTURE PesqPict("SC6","C6_CTVAR") 	    TYPE TamSX3("C6_CTVAR")   [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[21,1])} TITLE "Categoria"     SIZE _aTPTB[21,3] ;
	PICTURE PesqPict("SC6","C6_CATEG") 	    TYPE TamSX3("C6_CATEG")   [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[22,1])} TITLE "Peneira"       SIZE _aTPTB[22,3] ;
	PICTURE PesqPict("SC6","C6_PENE") 	    TYPE TamSX3("C6_PENE")    [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[23,1])} TITLE "Local"         SIZE _aTPTB[23,3] ;
	PICTURE PesqPict("SC9","C6_LOCAL") 	    TYPE TamSX3("C6_LOCAL")   [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[24,1])} TITLE "Safra"         SIZE _aTPTB[24,3] ;
	PICTURE PesqPict("SC5","C5_CODSAF") 	TYPE TamSX3("C5_CODSAF")  [3]	OF oBrowse
	ADD COLUMN oColumn DATA { || &(_aTPTB[30,1])} TITLE "Dt Emissao" SIZE  _aTPTB[30,3]  ;
	PICTURE PesqPict("SC5","C5_EMISSAO") 	TYPE TamSX3("C5_EMISSAO") [3]	OF oBrowse

	__oOBrowse := oBrowse

	//Ativa o Browse
	oBrowse:Activate()

	//Elimina a tabela temporária, se houver
	AGRDLTPTB(oArqTemp)

Return()


/*/{Protheus.doc} CriaArray
Responsável 
@author brunosilva
@since 17/01/2017
@version undefined

@type function
/*/
Static Function CriaArray()
	Private aCampos := {}

	aAdd(aCampos,{"Pedido"  , TamSX3("C9_PEDIDO")[3] , TamSX3("C9_PEDIDO")[1] , TamSX3("C9_PEDIDO")[2]})
	aAdd(aCampos,{"Cliente" , TamSX3("C6_CLI")[3]    , TamSX3("C6_CLI")[1]    , TamSX3("C6_CLI")[2]})

Return aCampos

/*/{Protheus.doc} AGRA860STT
Responsável pela criação da estrutura da tabela temporária
@author brunosilva
@since 31/01/2017
@version undefined

@type function
/*/
Static Function AGRA860STT()
	Local aIndice := {}
	
	aAdd(_aTPTB, {"Filial"    , TamSX3("C9_FILIAL")[3]  , TamSX3("C9_FILIAL")[1]  , TamSX3("C9_FILIAL")[2]})
	aAdd(_aTPTB, {"Status"    , "C", 1 , 0})
	aAdd(_aTPTB, {"Cliente"   , TamSX3("C6_CLI")[3]     , TamSX3("C6_CLI")[1]     , TamSX3("C6_CLI")[2]})
	aAdd(_aTPTB, {"Nome"      , TamSX3("A1_NOME")[3]    , TamSX3("A1_NOME")[1]    , TamSX3("A1_NOME")[2]})
	aAdd(_aTPTB, {"Municipio" , TamSX3("A1_MUN")[3]     , TamSX3("A1_MUN")[1]     , TamSX3("A1_MUN")[2]})
	aAdd(_aTPTB, {"UF"        , TamSX3("A1_EST")[3]     , TamSX3("A1_EST")[1]     , TamSX3("A1_EST")[2]})
	aAdd(_aTPTB, {"Pedido"    , TamSX3("C9_PEDIDO")[3]  , TamSX3("C9_PEDIDO")[1]  , TamSX3("C9_PEDIDO")[2]})
	aAdd(_aTPTB, {"Item"      , TamSX3("C9_ITEM")[3]    , TamSX3("C9_ITEM")[1]    , TamSX3("C9_ITEM")[2]})
	aAdd(_aTPTB, {"Sequencia" , TamSX3("C9_SEQUEN")[3]  , TamSX3("C9_SEQUEN")[1]  , TamSX3("C9_SEQUEN")[2]})
	aAdd(_aTPTB, {"Produto"   , TamSX3("C9_PRODUTO")[3] , TamSX3("C9_PRODUTO")[1] , TamSX3("C9_PRODUTO")[2]})
	aAdd(_aTPTB, {"QtdVen"    , TamSX3("C6_QTDVEN")[3]  , TamSX3("C6_QTDVEN")[1]  , TamSX3("C6_QTDVEN")[2]})
	aAdd(_aTPTB, {"UM"        , TamSX3("C6_UM")[3]      , TamSX3("C6_UM")[1]      , TamSX3("C6_UM")[2]})
	aAdd(_aTPTB, {"QtdVen2"   , TamSX3("C6_UNSVEN")[3]  , TamSX3("C6_UNSVEN")[1]  , TamSX3("C6_UNSVEN")[2]})
	aAdd(_aTPTB, {"UM2"       , TamSX3("C6_SEGUM")[3]   , TamSX3("C6_SEGUM")[1]   , TamSX3("C6_SEGUM")[2]})
	aAdd(_aTPTB, {"TpFrete"   , TamSX3("C5_TPFRETE")[3] , 15                      , TamSX3("C5_TPFRETE")[2]})
	aAdd(_aTPTB, {"QtdLib"    , TamSX3("C9_QTDLIB")[3]  , TamSX3("C9_QTDLIB")[1]  , TamSX3("C9_QTDLIB")[2]})
	aAdd(_aTPTB, {"QtdLib2"   , TamSX3("C9_QTDLIB2")[3] , TamSX3("C9_QTDLIB2")[1] , TamSX3("C9_QTDLIB2")[2]})
	aAdd(_aTPTB, {"DtPrev"    , TamSX3("C9_DATENT")[3]  , TamSX3("C9_DATENT")[1]  , TamSX3("C9_DATENT")[2]})
	aAdd(_aTPTB, {"Cultura"   , TamSX3("C6_CULTRA")[3]  , TamSX3("C6_CULTRA")[1]  , TamSX3("C6_CULTRA")[2]})
	aAdd(_aTPTB, {"Cultivar"  , TamSX3("C6_CTVAR")[3]   , TamSX3("C6_CTVAR")[1]   , TamSX3("C6_CTVAR")[2]})
	aAdd(_aTPTB, {"Categoria" , TamSX3("C6_CATEG")[3]   , TamSX3("C6_CATEG")[1]   , TamSX3("C6_CATEG")[2]})
	aAdd(_aTPTB, {"Peneira"	  , TamSX3("C6_PENE")[3]    , TamSX3("C6_PENE")[1]    , TamSX3("C6_PENE")[2]})
	aAdd(_aTPTB, {"Locali"    , TamSX3("C6_LOCAL")[3]   , TamSX3("C6_LOCAL")[1]   , TamSX3("C6_LOCAL")[2]})
	aAdd(_aTPTB, {"Safra"     , TamSX3("C5_CODSAF")[3]  , TamSX3("C5_CODSAF")[1]  , TamSX3("C5_CODSAF")[2]})
	aAdd(_aTPTB, {"Loja"      , TamSX3("C6_LOJA")[3]    , TamSX3("C6_LOJA")[1]    , TamSX3("C6_LOJA")[2]})
	aAdd(_aTPTB, {"Vendedor"  , TamSX3("C5_VEND1")[3]   , TamSX3("C5_VEND1")[1]   , TamSX3("C5_VEND1")[2]})
	aAdd(_aTPTB, {"DtProg"    , TamSX3("NJ5_DTPROG")[3] , TamSX3("NJ5_DTPROG")[1] , TamSX3("NJ5_DTPROG")[2]})
	aAdd(_aTPTB, {"NomeVend"  , TamSX3("A3_NOME")[3]    , TamSX3("A3_NOME")[1]    , TamSX3("A3_NOME")[2]})
	aAdd(_aTPTB, {"TpF"       , TamSX3("C5_TPFRETE")[3] , TamSX3("C5_TPFRETE")[1] , TamSX3("C5_TPFRETE")[2]})
	aAdd(_aTPTB, {"Emissao"   , TamSX3("C5_EMISSAO")[3] , TamSX3("C5_EMISSAO")[1] , TamSX3("C5_EMISSAO")[2]})	

	//-- Cria Indice de Trabalho
	_cAliasTRB := GetNextAlias()
	aAdd (aIndice, {"", "FILIAL+PEDIDO+ITEM+SEQUENCIA+PRODUTO"})
	aAdd (aIndice, {"", "FILIAL+PEDIDO"})
	aAdd (aIndice, {"", "FILIAL+CLIENTE"})

	oArqTemp := AGRCRTPTB(_cAliasTRB, {_aTPTB, aIndice },,,,.F. ) 

	//(_cAliasTRB) -> (DbSetOrder(1))
Return 


/*/{Protheus.doc} ModelDef
Retorna o Modelo de dados da rotina de Programação de Entrega
@author joaquim.burjack
@since 22/12/2016
@version undefined

@type function
/*/
Static Function ModelDef()
	Local oModel   	:= Nil
	Local oStruSC9 	:= FwFormStruct(1,"SC9")//,{|cCampo| (Alltrim(cCampo) $ "C9_FILIAL","C9_PEDIDO","C9_ITEM","C9_SEQUEN","C9_CLIENTE","C6_LOJA","C9_PRODUTO","C9_QTDLIB","C9_QTDLIB2","C9_DATENT")} )//Liberação de pedidos
	Local oStruNJ5 	:= FWFormStruct(1,"NJ5")

	// Instancia o modelo de dados
	oModel := MpFormModel():New( 'AGRA860_SC9',/*bPre*/,/*{ |oModel| }*/,{ |oModel| AGRA860POS( oModel ) } , /*bCancel*/ )
	oModel:SetDescription( STR0001 ) //Programação de entrega

	// Adiciona estrutura de campos no modelo de dados
	oModel:AddFields( 'SC9MASTER', /*cOwner*/, oStruSC9 )
	oModel:AddFields( 'NJ5FIELD', 'SC9MASTER', oStruNJ5 )
	oModel:SetDescription( STR0008 ) // Liberações de Pedidos
	oModel:GetModel('NJ5FIELD'):SetDescription( STR0001 ) //Programação de entrega

	// Seta chave primaria
	oModel:SetPrimaryKey( {"C9_FILIAL","C9_PEDIDO","C9_ITEM","C9_SEQUEN","C9_PRODUTO"} )

	//Set the relationship between  to both
	oModel:SetRelation( 'NJ5FIELD', { { 'NJ5_FILIAL', 'FWxFilial( "NJ5" )' }, { 'NJ5_NUMPV', 'C9_PEDIDO' }, {'NJ5_ITEM', 'C9_ITEM'},;
	{'NJ5_SEQUEN', 'C9_SEQUEN'}, {'NJ5_PRODUT', 'C9_PRODUTO'} }, NJ5->( IndexKey( 1 ) ) )

	//Deixa todos os campos da SC9 travados para edição.
	oStruSC9:SetProperty('*',MODEL_FIELD_WHEN,{||.F.})

	//Seta função de execução na ativação do model
	oModel:SetActivate( { |oMdl| AGRA860ACT( oMdl ) } )

Return oModel

/*/{Protheus.doc} ViewDef
Retorna a View (tela) da rotina de Programação de entregas
@author joaquim.burjack
@since 22/12/2016
@version undefined

@type function
/*/
Static Function ViewDef()
	Local oView		:= Nil
	Local oModel	:= FwLoadModel( "AGRA860" )
	Local oStruSC9 	:= FwFormStruct( 2, "SC9",{|cCampo| (Alltrim(cCampo) $;
	"C9_FILIAL,C9_PEDIDO,C9_ITEM,C9_SEQUEN,C9_CLIENTE,C6_LOJA,C9_PRODUTO,C9_QTDLIB,C9_QTDLIB2,C9_DATENT")} )//Liberação de pedidos
	Local oStruNJ5  := FWFormStruct( 2, 'NJ5' )
	// Instancia modelo de visualização
	oView := FwFormView():New()

	// Seta o modelo de dados
	oView:SetModel( oModel )

	// Adciona os campos na estrutura do modelo de dados
	oView:AddField("VIEW_SC9",oStruSC9,"SC9MASTER")

	oView:AddField( "VIEW_NJ5", oStruNJ5, "NJ5FIELD" )

	oStruNJ5:RemoveField( "NJ5_CODCAR" )
	oStruNJ5:RemoveField( "NJ5_DTPREV" )

	oView:CreateHorizontalBox( "SUPERIOR" , 30)
	oView:CreateHorizontalBox( "INFERIOR" , 70)

	oView:SetOwnerView( "VIEW_SC9", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NJ5", "INFERIOR" )

	oView:EnableTitleView( "VIEW_SC9" )
	oView:EnableTitleView( "VIEW_NJ5" )

Return oView


/*/{Protheus.doc} MenuDef
Retorna o Menu da rotina de Programação de entrega
@author joaquim.burjack
@since 22/12/2016
@version undefined

@type function
/*/
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title OemToAnsi(STR0002)		Action 'AGRA860VIS' 		OPERATION 2  ACCESS 0 //Visualizar
	ADD OPTION aRotina Title OemToAnsi(STR0003)		Action 'AGRA860INC'			OPERATION 4  ACCESS 0 //Incluir	
	ADD OPTION aRotina Title OemToAnsi(STR0004)		Action 'AGRA860ALT' 		OPERATION 4  ACCESS 0 //Alterar
	ADD OPTION aRotina Title OemToAnsi(STR0005)		Action 'AGRA860EXC' 		OPERATION 5  ACCESS 0 //Excluir
	ADD OPTION aRotina Title OemToAnsi(STR0006)		Action 'VIEWDEF.AGRA860' 	OPERATION 6  ACCESS 0 //Imprimir
	ADD OPTION aRotina Title OemToAnsi(STR0007)		Action 'AGRA860APR' 	 	OPERATION 7  ACCESS 0 //Aprov. manual

	ADD OPTION aRotina Title OemToAnsi(STR0009)		Action "AGRA860EXE"  	    OPERATION 10 ACCESS 0 //Executar
	ADD OPTION aRotina Title OemToAnsi(STR0010)		Action "AGRA950VLG('NJ5')"  OPERATION 11 ACCESS 0 //Histórico
	ADD OPTION aRotina Title OemToAnsi(STR0019)		Action "AGRA860DES()"  		OPERATION 12 ACCESS 0 //Desmembrar

Return aRotina

/*/{Protheus.doc} AGRA860INC
Responsável por verificar se não existe programação para a liberação.
@author brunosilva
@since 11/01/2017
@version undefined

@type function
/*/
Function AGRA860INC()

	If (_cAliasTRB)->STATUS = '5' //Item liberado sem prog. de entrega
		dbSelectArea("SC9")
		dbSetOrder(1)
		DbSeek(FWxFILIAL("SC9")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)	
		FWExecView("Programação",'AGRA860', MODEL_OPERATION_UPDATE,,{ || .T. })
	ElseIf (_cAliasTRB)->STATUS $ '1|2|3'
		Help(,,STR0018,,STR0011,1,0) //Atenção//Programação de entrega já efetuada.
	ElseIf (_cAliasTRB)->STATUS $ '6'
		Help(,,STR0018,,"Carga já montada",1,0) //Atenção
	Else
		Help(,,STR0018,,"Liberação de pedido ainda não foi efetuada",1,0)
	EndIf

Return

/*/{Protheus.doc} AGRA860ALT
Responsável por verificar se já existe programação para a liberação.
@author brunosilva
@since 11/01/2017
@version undefined

@type function
/*/
Function AGRA860ALT()

	If (_cAliasTRB)->STATUS $ '1|2|3' //Prog já efetuada.
		dbSelectArea("SC9")
		dbSetOrder(1)
		DbSeek(FWxFILIAL("SC9")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)	
		FWExecView("Programação",'AGRA860', MODEL_OPERATION_UPDATE,,{ || .T. })
	ElseIf (_cAliasTRB)->STATUS = '5' //Item liberado sem prog. de entrega
		Help(,,STR0018,,STR0012,1,0) //Atenção //Não existe programação de entrega para ser alterada.
	Else
		Help(,,STR0018,,"Liberação de pedido ainda não foi efetuada",1,0)
	EndIf
Return

/*/{Protheus.doc} AGRA860VIS
Responsável por permitir que o usuário apenas visualize uam programação que já tenha sido anteriormente incluida.
@author brunosilva
@since 13/01/2017
@version undefined

@type function
/*/
Function AGRA860VIS()

	If (_cAliasTRB)->STATUS $ '1|2|3|6|7' //Prog já efetuada.
		dbSelectArea("SC9")
		dbSetOrder(1)
		DbSeek(FWxFILIAL("SC9")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)	
		FWExecView("Programação",'AGRA860', MODEL_OPERATION_VIEW,,{ || .T. })
	Else
		Help(,,STR0018,,STR0013,1,0) //Não existe programação de entrega para ser visualizada.
	EndIf
Return

/*/{Protheus.doc} AGRA860ACT
Rotina responsável trazer os valores da tabela NJ5 par alteração da data prevista de carregamento.
@author brunosilva
@since 28/12/2016
@version undefined
@param oModel, object, descricao
@type function
/*/
Function AGRA860ACT(oModel)
	Local oFieldNJ5 := oModel:GetModel("NJ5FIELD")

	If IsIncallStack("AGRA860INC")
		oFieldNJ5:LoadValue("NJ5_FILIAL", FWxfilial("NJ5"))
		oFieldNJ5:LoadValue("NJ5_NUMPV",  (_cAliasTRB)->Pedido)
		oFieldNJ5:LoadValue("NJ5_ITEM",   (_cAliasTRB)->Item)
		oFieldNJ5:LoadValue("NJ5_SEQUEN", (_cAliasTRB)->Sequencia)
		oFieldNJ5:LoadValue("NJ5_PRODUT", (_cAliasTRB)->Produto)
		oFieldNJ5:LoadValue("NJ5_QTDE",   (_cAliasTRB)->QtdLib)
		oFieldNJ5:LoadValue("NJ5_UM",     (_cAliasTRB)->UM)
		oFieldNJ5:LoadValue("NJ5_QTDUM2", (_cAliasTRB)->QtdLib2)
		oFieldNJ5:LoadValue("NJ5_UM2",    (_cAliasTRB)->UM2)
		oFieldNJ5:LoadValue("NJ5_LOCAL",  (_cAliasTRB)->Locali)
		oFieldNJ5:LoadValue("NJ5_CULTRA", (_cAliasTRB)->Cultura)
		oFieldNJ5:LoadValue("NJ5_CTVAR",  (_cAliasTRB)->Cultivar)
		oFieldNJ5:LoadValue("NJ5_CATEG",  (_cAliasTRB)->Categoria)
		oFieldNJ5:LoadValue("NJ5_PENE",   (_cAliasTRB)->Peneira)
		oFieldNJ5:LoadValue("NJ5_TPFRET", (_cAliasTRB)->TpF)
		oFieldNJ5:LoadValue("NJ5_CODSAF", (_cAliasTRB)->Safra)
		oFieldNJ5:LoadValue("NJ5_DTPREV", (_cAliasTRB)->DtPrev)
		//oFieldNJ5:LoadValue("NJ5_DTPROG", dDatabase)

	EndIf
Return

/*/{Protheus.doc} AGR860APR
Rotina responsável pela aprovação manual.
@author brunosilva
@since 03/01/2017
@version undefined

@type function
/*/
Function AGRA860APR()
	Local oModel := FwLoadModel( "AGRA860" )
	Local oView  := Nil

	//Instacia a View
	oView := FwFormView():New()
	//Seta a model na view
	oView:SetModel(oModel)
	//Caso a tela tenha sido alterada, ele verifica.
	oView:Refresh()

	dbSelectArea("NJ5")
	dbSetOrder(1)
	DbSeek(FWxFILIAL("NJ5") + (_cAliasTRB)->PEDIDO + (_cAliasTRB)->ITEM + (_cAliasTRB)->SEQUENCIA + (_cAliasTRB)->PRODUTO)

	If NJ5->NJ5_STATUS $ "1"
		If NJ5->( MsRLock() )
			If AGRGRAVAHIS(STR0007,"NJ5",FWxFilial("NJ5")+NJ5->NJ5_CODCAR+NJ5->NJ5_NUMPV+NJ5->NJ5_ITEM+NJ5->NJ5_SEQUEN+NJ5->NJ5_PRODUT+"VALIDACAO","A") = 1 //Aprov. manual
				If RecLock("NJ5", .F.)
					NJ5->NJ5_STATUS := "3" //Aprovado manualmente
					NJ5->(MsUnlock())
					DbSelectArea("SC9")
					DbSetOrder(1)
					DbSeek(FWxFILIAL("SC9") + NJ5->NJ5_NUMPV + NJ5->NJ5_ITEM + NJ5->NJ5_SEQUEN + NJ5->NJ5_PRODUT)
					If RecLock("SC9", .F.)
						SC9->C9_DATENT := NJ5->NJ5_DTPROG
						SC9->(MsUnlock())
					EndIf
				EndIf
			EndIf
			NJ5->(MsRUnlock())
		Else
			Help(,,STR0018,,STR0014,1,0) //Atenção //Registro em uso no momento, favor repetir ação em seguida.
			Return
		EndIf
	ElseIf NJ5->NJ5_STATUS $ "2|3"
		Help(,,STR0018,,STR0015,1,0) //Atenção //Pedido já aprovado.
	Else
		Help(,,STR0018,,STR0016,1,0) //Atenção //Não existe Programação de entrega para este registro.
	EndIf

	//Refaz a select e a tela
	AGRA860TRB()
Return

/*/{Protheus.doc} AGRA860EXC
Função responsável pela exclusão da liberação apenas na NJ5.
@author brunosilva
@since 04/01/2017
@version undefined

@type function
/*/
Function AGRA860EXC()
	dbSelectArea("NJ5")
	dbSetOrder(1)
	If dbSeek(FWxFILIAL("NJ5")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)
		If RecLock("NJ5",.F.)
			dbDelete()
			NJ5->(MsUnlock())
			Help(,,"Atenção",,STR0017,1,0) //Programação de entrega excluída com sucesso.		
			If RecLock("SC9",.F.) 
				SC9->C9_DATENT := NJ5->NJ5_DTPREV
				SC9 -> (MsUnlock())
			EndIf
		EndIf
	Else
		Help(,,STR0018,,STR0016,1,0) //Atenção //Programação de entrega não encontrada. 
	EndIf

	//Refaz a select e a tela
	AGRA860TRB()
Return

/*/{Protheus.doc} AGRA860EXE
//Responsável por submeter os registros às funções de aprovação novamente.
@author brunosilva
@since 21/03/2017
@version undefined

@type function
/*/
Function AGRA860EXE()
	dbSelectArea("NJ5")
	dbSetOrder(1)
	dbSeek(FWxFILIAL("NJ5")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)
	If AGRA950VAL('NJ5')
		If RecLock("NJ5", .F.)
			NJ5->NJ5_STATUS := "2" //Aprovado
			NJ5->(MsUnlock())
			DbSelectArea("SC9")
			DbSetOrder(1)
			DbSeek(FWxFILIAL("SC9")+FwFldGet("NJ5_NUMPV")+FwFldGet("NJ5_ITEM")+FwFldGet("NJ5_SEQUEN")+FwFldGet("NJ5_PRODUT"))
			If RecLock("SC9", .F.)
				SC9->C9_DATENT := NJ5->NJ5_DTPROG
				SC9->(MsUnlock())
			EndIf
		EndIf
	Else
		If RecLock("NJ5", .F.)
			NJ5->NJ5_STATUS := "1" //Agd. Aprovação
			NJ5->(MsUnlock())
		Endif
	EndIf
	AGRA860TRB()
Return

/*/{Protheus.doc} AGRA860POS
Função responsável pela gravação e validação das regras.
@author brunosilva
@since 04/01/2017
@version undefined
@param oMdl, object, descricao
@type function
/*/
Function AGRA860POS(oMdl)
	FwFormCommit(oMdl)
	DbSeek(FWxFILIAL("NJ5")+FwFldGet("NJ5_NUMPV")+FwFldGet("NJ5_ITEM")+FwFldGet("NJ5_SEQUEN")+FwFldGet("NJ5_PRODUT"))
	If AGRA950VAL('NJ5')
		If RecLock("NJ5", .F.)
			NJ5->NJ5_STATUS := "2" //Aprovado
			NJ5->(MsUnlock())
			DbSelectArea("SC9")
			DbSetOrder(1)
			DbSeek(FWxFILIAL("SC9")+FwFldGet("NJ5_NUMPV")+FwFldGet("NJ5_ITEM")+FwFldGet("NJ5_SEQUEN")+FwFldGet("NJ5_PRODUT"))
			If RecLock("SC9", .F.)
				SC9->C9_DATENT := NJ5->NJ5_DTPROG
				SC9->(MsUnlock())
			EndIf
		EndIf
	Else
		If RecLock("NJ5", .F.)
			NJ5->NJ5_STATUS := "1" //Agd. Aprovação
			NJ5->(MsUnlock())
		Endif
	EndIf

	AGRA860PERG()
Return .T.

/*-------------------------------------------------------------------                                                                           
{Protheus.doc}AGRA860DES
Monta tela para informar desmembramento da liberação do pedido

@author Tamyris Ganzenmueller
@since 13/03/2017
@version 1.0
-------------------------------------------------------------------*/ 
Function AGRA860DES()
	Local nX       := 0
	Local nUsado   := 0
	Local cAliasGD := "SC9"
	Local aCpoEnch := {}

	// Cria Fonte para visualização
	Local oFont := TFont():New('Courier new',,-18,.T.)

	Local aButtons  := {}
	Local aCpoGDa   := {{},{},{},{},{}}
	Local aHeader   := {{},{},{},{},{}}
	Local aCols     := {}
	Local aColsBkp  := {}
	Local aAlterGDa := {}
	Local aPos := {000,000,080,400}

	Private oDlg
	Private oGetD
	Private oEnch

	//Valida se já foi realizada programação de entrega
	If ! ((_cAliasTRB)->STATUS $ "1|5")
		If((_cAliasTRB)->STATUS $ "2|3")
			Help(,,STR0018,,"Programação de entrega já aprovado.",1,0)
		ElseIf ((_cAliasTRB)->STATUS = "4")
			Help(,,STR0018,,"Item sem liberação de entrega.",1,0)
		ElseIf ((_cAliasTRB)->STATUS = "6")
			Help(,,STR0018,,"Carga já montada.",1,0)
		EndIf
		Return .F. 
	Else
		DbSelectArea("SX3")
		DbSetOrder(1)
		MsSeek(cAliasGD)
		While !Eof() .And. SX3->X3_ARQUIVO == cAliasGD	
			If (AllTrim(SX3->X3_CAMPO) == "C9_QTDLIB" ) .And. cNivel >= SX3->X3_NIVEL .And. X3Uso(SX3->X3_USADO)		
				aCpoGDa[1] := SX3->X3_CAMPO	
			ElseIf ( AllTrim(SX3->X3_CAMPO) == "C9_QTDLIB2") .And. cNivel >= SX3->X3_NIVEL .And. X3Uso(SX3->X3_USADO)		
				aCpoGDa[3] := SX3->X3_CAMPO	
			ElseIf (AllTrim(SX3->X3_CAMPO) == "C9_DATALIB") .And. cNivel >= SX3->X3_NIVEL .And. X3Uso(SX3->X3_USADO)		
				aCpoGDa[5] := SX3->X3_CAMPO	
			EndIf	
			DbSkip()
		End

		DbSelectArea("SX3")
		DbSetOrder(1)
		MsSeek("SC6")
		While !Eof() .And. SX3->X3_ARQUIVO == "SC6"	
			If (AllTrim(SX3->X3_CAMPO) == "C6_UM" ) .And. cNivel >= SX3->X3_NIVEL .And. X3Uso(SX3->X3_USADO)		
				aCpoGDa[2] := SX3->X3_CAMPO	
			ElseIf ( AllTrim(SX3->X3_CAMPO) == "C6_SEGUM") .And. cNivel >= SX3->X3_NIVEL .And. X3Uso(SX3->X3_USADO)		
				aCpoGDa[4] := SX3->X3_CAMPO	
			EndIf	
			DbSkip()
		End

		aAlterGDa := aClone(aCpoGDa)
		nUsado:=0

		dbSelectArea("SX3")
		dbSeek("SC9")
		While !Eof().And.(x3_arquivo=="SC9")	
			If X3USO(x3_usado).And.cNivel>=x3_nivel.And.(AllTrim(x3_campo)=="C9_QTDLIB")
				nUsado++	
				aHeader[1] := { TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal,"A860CONV()", x3_usado, x3_tipo, x3_F3, x3_context }
			ElseIf X3USO(x3_usado).And.cNivel>=x3_nivel.And.(AllTrim(x3_campo)=="C9_QTDLIB2")		
				nUsado++	
				aHeader[3] := { TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal,"A860CONV()", x3_usado, x3_tipo, x3_F3, x3_context }	
			ElseIf X3USO(x3_usado).And.cNivel>=x3_nivel.And.(AllTrim(x3_campo)=="C9_DATALIB")		
				nUsado++
				aHeader[5] := { TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal,"AllwaysTrue()", x3_usado, x3_tipo, x3_F3, x3_context, , , , "V" }
			Endif	
			dbSkip()
		End

		dbSelectArea("SX3")
		dbSeek("SC6")
		While !Eof().And.(x3_arquivo=="SC6")	
			If X3USO(x3_usado).And.cNivel>=x3_nivel.And.(AllTrim(x3_campo)=="C6_UM")		
				nUsado++	
				aHeader[2] := { TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal,"AllwaysTrue()", x3_usado, x3_tipo, x3_arquivo, x3_context, , "(_cAliasTRB)->UM" }
			ElseIf X3USO(x3_usado).And.cNivel>=x3_nivel.And.(AllTrim(x3_campo)=="C6_SEGUM")		
				nUsado++	
				aHeader[4] := { TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal,"AllwaysTrue()", x3_usado, x3_tipo, x3_arquivo, x3_context, , "(_cAliasTRB)->UM2 "}	
			Endif	
			dbSkip()
		End

		aCols:={Array(nUsado+1)}	
		aCols[1,nUsado+1]:=.F.	

		For nX := 1 to nUsado		
			If (nX = 2) .or. (nX = 4)
				If nX = 2
					aCols[1,nX] := (_cAliasTRB)->UM
				ElseIf nX = 4
					aCols[1,nX] := (_cAliasTRB)->UM2
				EndIf
			Else
				aCols[1,nX]:=CriaVar(aHeader[nX,2])
			EndIf
		Next

		AColsBkp := aClone(aCols)

		oDlg := MSDIALOG():New(000,000,400,500, STR0019,,,,,,,,,.T.)

		// Monta o Texto no formato HTML
		cTextHtml := '<hr size="1">'+;
		'<table border="1" cellpadding="1" cellspacing="0">'+;
		'<tr>'+;
		'<td width="100" bgcolor="#f24848">Quantidade</td>'+;
		'<td width="50" bgcolor="#f24848">UM</td>'+;
		'<td width="100" bgcolor="#f24848">Quant. 2</td>'+;
		'<td width="50" bgcolor="#f24848">UM2</td>'+;
		'</tr>'+;
		'<tr>'+;
		'<td>' + cValToChar((_cAliasTRB)->QtdLib) + '</td>'+;
		'<td>' + (_cAliasTRB)->UM + '</td>'+;
		'<td>' + cValToChar((_cAliasTRB)->QtdLib2) + '</td>'+;
		'<td>' + (_cAliasTRB)->UM2 + '</td>'+;
		'</tr>'+;
		'</table>'+;
		'<hr size="1">'

		// Usan1do o método New
		oSay1:= TSay():New(01,20 ,{||'Quantidades originais'},oDlg,,oFont,,,,.T.,CLR_BLUE,,200,20)

		oSay1:= TSay():New(10,10 ,{||cTextHtml},oDlg,,oFont,,,,.T.,CLR_BLUE,,300,100,,,,,,.T.)

		oGetD:= MsNewGetDados():New(60,000,300,250, 3, "AllwaysTrue", "AllwaysTrue","C9_DATALIB",;
		aAlterGDa,000,999, "AllwaysTrue","","AllwaysFalse", oDLG, aHeader, aCols)
		oGetD:oBrowse:lUseDefaultColors := .F.
		oDlg:bInit := {|| EnchoiceBar(oDlg, {||AGR860DEOK()}, {||oDlg:End()},,aButtons)}
		oDlg:lCentered := .T.
		oDlg:Activate()
	EndIF

Return// Função para tratamento das regras de cores para a grid da MsNewGetDadosStatic 

/*-------------------------------------------------------------------                                                                           
{Protheus.doc}AGR860DEOK
Efetua desmembramento da liberação do pedido

@author Tamyris Ganzenmueller
@since 13/03/2017
@version 1.0
-------------------------------------------------------------------*/ 
Static Function AGR860DEOK() 

	Local aCols   := oGetD:aCols
	Local nX := 1
	Local nSaldo := 0, nSumSdo := 0
	Local cTab := "SC9"

	Private aTab := {}

	If Len(aCols) < 2

		Help(,,STR0018,, STR0020 ,1,0) 
		Return .F.
	EndIf

	nSumSdo := 0
	For nX := 1 to Len(aCols)
		nSumSdo += aCols[nX][1] 	

		If Empty(aCols[nX][5])
			Help(,,STR0018,, STR0021,1,0) 
			Return .F.
		EndIf

		If Empty(aCols[nX][1]) .OR. Empty(aCols[nX][3])
			Help(,,STR0018,, STR0022,1,0) 
			Return .F.
		EndIf
	Next nX

	//Verifica se a quantidade informada confere com o saldo
	//nSaldo := (_cAliasTRB)->QtdLib
	If nSumSdo <> (_cAliasTRB)->QtdLib
		Help(,,STR0018,, STR0023,1,0) 
		Return .F.
	EndIf


	//Sequencia
	cNameQry := "MAGRAVASC9"
	cQuery := "SELECT MAX(C9_SEQUEN) SEQUEN "
	cQuery +=   "FROM "+RetSqlName("SC9")+" SC9 "
	cQuery +=   "WHERE C9_FILIAL='"+xFilial("SC9")+"' AND "
	cQuery +=         "C9_PEDIDO='"+(_cAliasTRB)->PEDIDO+"' AND "
	cQuery +=         "C9_ITEM='"+(_cAliasTRB)->ITEM+"' AND "
	cQuery +=         "SC9.D_E_L_E_T_<>'*'"
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cNameQry,.T.,.T.)
	If !Empty(SEQUEN)
		cSeqSC9 := AllTrim(SEQUEN)
	EndIf
	dbCloseArea()


	BEGIN TRANSACTION

		//já foi realizada programação de entrega
		dbSelectArea("NJ5")
		dbSetOrder(1)
		If dbSeek(FWxFILIAL("NJ5")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)
			If NJ5->NJ5_STATUS == "1"
				RecLock("NJ5", .F.)
				NJ5->(dbDelete())   
				NJ5->(MsUnlock())
			EndIF
		EndIf

		dbSelectArea("SX3")
		SX3->(dbSetOrder(1))
		SX3->(dbGoTop())

		SX3->(dbSeek(cTab))

		dbSelectArea("SC9")
		dbSetOrder(1)
		DbSeek(FWxFilial("SC9")+(_cAliasTRB)->PEDIDO+(_cAliasTRB)->ITEM+(_cAliasTRB)->SEQUENCIA+(_cAliasTRB)->PRODUTO)
		While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == cTab
			If SX3->X3_CONTEXT <> "V"
				AAdd(aTab,&(cTab + "->" + SX3->X3_CAMPO))
			EndIf
			SX3->(dbSkip())
		End

		//Copia o registro atual
		IF RecLock("SC9", .F.)
			//Elimina o registro atual
			SC9->(dbDelete())   
			SC9->(MsUnlock())

			//Cria cópia da tabela 
			For nX:= 1 to Len(aCols)
				AGR860CPRG("SC9")
				cSeqSC9 := Soma1(cSeqSC9,Len(SC9->C9_SEQUEN))
				SC9->C9_SEQUEN   := cSeqSC9
				SC9->C9_QTDLIB   := aCols[nX][1] //Quantidade
				SC9->C9_QTDLIB2  := aCols[nX][3] //Quantidade
				SC9->C9_DATALIB  := aCols[nX][5] //Data	
				MsUnlock("SC9")
			Next nX

		Else
			MsgInfo("Não foi possivel dar reclock")
		EndIf

	END TRANSACTION		

	oDlg:End()

	AGRA860TRB()

Return .T.

/*-------------------------------------------------------------------                                                                           
{Protheus.doc}AGR860CPRG
Copia todos os campos da tabela especificada do registro atual

@author Tamyris Ganzenmueller
@since 13/03/2017
@version 1.0
-------------------------------------------------------------------*/ 
Static Function AGR860CPRG(cTab)

	Local nCount

	SX3->(dbSetOrder(1))
	SX3->(dbGoTop())
	SX3->(dbSeek(cTab))

	RecLock(cTab, .T.)
	nCount := 0
	While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == cTab
		If SX3->X3_CONTEXT <> "V"
			nCount++
			&(cTab+"->"+ALLTRIM(SX3->X3_CAMPO))  := aTab[nCount]
		EndIf
		SX3->(dbSkip())
	End

	dbSelectArea(cTab)
Return aTab

/*/{Protheus.doc} AGRA860TRB
//Cria tabela temporaria
@author joaquim.burjack
@since 15/03/2017
@version undefined

@type function
/*/
Function AGRA860TRB()	
	Local cAliasTMP := ""
	Local aCampos   := {}

//	If RECCOUNT(_cAliasTRB) > 0
//		(_cAliasTRB)->(dbCloseArea())
//		dbUseArea(.T.,,oArqTemp[1],_cAliasTRB,.F.,)
//		ZAP
//	EndIf

	cAliasTMP := GetNextAlias()

	//Criando um array com os campos que serão usados na query, para que o cliente possa manipulá-los.
	aCampos := " SC6.C6_FILIAL, SC6.C6_CLI, SC6.C6_LOJA, SC6.C6_ITEM, SC6.C6_PRODUTO, SC6.C6_QTDVEN, SC6.C6_UNSVEN, SC6.C6_UM,  SC6.C6_SEGUM, SC6.C6_CULTRA, SC6.C6_CTVAR, SC6.C6_CATEG, SC6.C6_PENE, SC6.C6_LOCAL, SC5.C5_TPFRETE, SC5.C5_CODSAF, SC5.C5_VEND1, SC5.C5_EMISSAO, (CASE WHEN SC5.C5_TPFRETE = 'C' THEN 'CIF' WHEN SC5.C5_TPFRETE = 'F' THEN 'FOB' WHEN SC5.C5_TPFRETE = 'T' THEN 'TERCEIROS' WHEN SC5.C5_TPFRETE = 'S' THEN 'SEM FRETE' ELSE '-' END) TPFRETE " 

	/**
	 * RETORNA AS PROG. DE ENTREGA (NJ5) E PEGA SO RESPECTIVOS STATUS DIRETO DA TABELA(NJ5_STATUS).
	 * STATUS 1 - AGD APROVAÇÃO | 2 - APROVADO | 3 - APROVADO MANUALMENTE
	 */	
	cQry := "SELECT SC6.C6_NUM, NJ5.NJ5_STATUS AS SITUACAO, CAST(NJ5.NJ5_DTPROG AS DATE) NJ5_DTPROG,  SC9.C9_QTDLIB, SC9.C9_QTDLIB2, SC9.C9_SEQUEN, CAST(NJ5.NJ5_DTPREV AS DATE) DTPREV," + aCampos
	cQry += "  FROM " + RetSqlName("SC5") + " SC5 INNER JOIN " + RetSqlName("SC6") + " SC6 ON SC5.C5_FILIAL = SC6.C6_FILIAL "
	cQry += "								      AND SC5.C5_NUM = SC6.C6_NUM "
	cQry += "				  LEFT JOIN " + RetSqlName("SC9") + " SC9 ON SC6.C6_FILIAL = SC9.C9_FILIAL AND "
	cQry += "                                           SC6.C6_NUM = SC9.C9_PEDIDO AND "
	cQry += "                                           SC6.C6_ITEM = SC9.C9_ITEM AND "
	cQry += "                                           SC6.C6_PRODUTO = SC9.C9_PRODUTO "
	cQry += "				   LEFT JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL = NJ5.NJ5_FILIAL AND "
	cQry += "								    	    SC9.C9_PEDIDO = NJ5.NJ5_NUMPV AND "
	cQry += "						    			    SC9.C9_ITEM = NJ5.NJ5_ITEM AND "
	cQry += "										    SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND "
	cQry += "										    SC9.C9_SEQUEN = NJ5.NJ5_SEQUEN "
	cQry += "   WHERE SC5.D_E_L_E_T_ = ' ' AND "
	cQry += "		  SC6.D_E_L_E_T_ = ' ' AND "
	cQry += "         SC9.D_E_L_E_T_ = ' ' AND "
    cQry += "         NJ5.D_E_L_E_T_ = ' ' AND "
    cQry += "         SC9.R_E_C_N_O_ NOT IN  (SELECT SC9A.R_E_C_N_O_                                                                  "
    cQry += "         							  FROM " + RetSqlName("SC6") + " SC6S LEFT JOIN " + RetSqlName("SC9") + " SC9A 		  "
    cQry += " 																				ON SC6S.C6_FILIAL = SC9A.C9_FILIAL AND    "
    cQry += "         																		   SC6S.C6_NUM = SC9A.C9_PEDIDO AND       "
    cQry += "         																		   SC6S.C6_ITEM = SC9A.C9_ITEM AND        "
    cQry += "         																		   SC6S.C6_PRODUTO = SC9A.C9_PRODUTO      "
    cQry += "         												   LEFT JOIN " + RetSqlName("NJ5") + " NJ5D ON SC9A.C9_FILIAL = NJ5D.NJ5_FILIAL AND "
    cQry += "         								    										SC9A.C9_PEDIDO = NJ5D.NJ5_NUMPV AND   "
    cQry += "         						    												SC9A.C9_ITEM = NJ5D.NJ5_ITEM AND      "
    cQry += "         																			SC9A.C9_PRODUTO = NJ5D.NJ5_PRODUT AND "
    cQry += "         																			SC9A.C9_SEQUEN = NJ5D.NJ5_SEQUEN      "
    cQry += "         								   WHERE SC6S.D_E_L_E_T_ = ' ' AND                                                "
	cQry += "         										 SC9A.D_E_L_E_T_ = ' ' AND                                                "
    cQry += "         										 NJ5D.D_E_L_E_T_ = ' ' AND                                                "
    cQry += "         										 (SC9A.C9_CARGA <> ' ' AND                                                "
    cQry += "         										  SC9A.C9_BLEST <> '10' AND                                               "
	cQry += "         										  SC9A.C9_BLCRED <> '10')) AND                                            "
    cQry += "         SC9.R_E_C_N_O_ NOT IN   (SELECT SC9Q.R_E_C_N_O_                                                                "
    cQry += "         							FROM " + RetSqlName("SC6") + " SC6W LEFT JOIN " + RetSqlName("SC9") + " SC9Q "
    cQry += " 																		   ON SC6W.C6_FILIAL = SC9Q.C9_FILIAL AND         "
    cQry += "         																	  SC6W.C6_NUM = SC9Q.C9_PEDIDO AND            "
	cQry += "         																	  SC6W.C6_ITEM = SC9Q.C9_ITEM AND             "
    cQry += "         																	  SC6W.C6_PRODUTO = SC9Q.C9_PRODUTO           "
    cQry += "         											 LEFT JOIN " + RetSqlName("NJ5") + " NJ5E ON SC9Q.C9_FILIAL = NJ5E.NJ5_FILIAL AND "
    cQry += "         								    								  SC9Q.C9_PEDIDO = NJ5E.NJ5_NUMPV AND         "
	cQry += "         						    										  SC9Q.C9_ITEM = NJ5E.NJ5_ITEM AND            "
    cQry += "         																	  SC9Q.C9_PRODUTO = NJ5E.NJ5_PRODUT AND       "
    cQry += "         																	  SC9Q.C9_SEQUEN = NJ5E.NJ5_SEQUEN            "
    cQry += "         							 WHERE SC6W.D_E_L_E_T_ = ' ' AND     "                                                "
    cQry += "         								   SC9Q.D_E_L_E_T_ = ' ' AND     "
	cQry += "										   NJ5E.D_E_L_E_T_ = ' ' AND     "
    cQry += "         								   ((SC9Q.C9_CARGA = ' '  AND    "
	cQry += "										   SC9Q.C9_BLEST = '10' AND      "
	cQry += "										   SC9Q.C9_BLCRED = '10') OR     "
	cQry += "										  (SC9Q.C9_CARGA <> ' '  AND     "
	cQry += "										   SC9Q.C9_BLEST = '10' AND      "
	cQry += "										   SC9Q.C9_BLCRED = '10')))     "
	
	If ! Empty(MV_PAR01)  	
		cQry += " AND SC5.C5_CODSAF = '" + MV_PAR01 + "' "
	EndIf	

	If ! Empty(MV_PAR02)  	
		cQry += " AND NJ5.NJ5_DTPROG >= '" +  DTOS(MV_PAR02) + "' "
	EndIf

	If ! Empty(MV_PAR03)  	
		cQry += " AND NJ5.NJ5_DTPROG <= '" + DTOS(MV_PAR03) + "' "
	EndIf
	
	If ! Empty(MV_PAR04)  	
		cQry += " AND SC9.C9_DATENT >= '" + DTOS(MV_PAR04) + "' "
	EndIf
	
	If ! Empty(MV_PAR05)  	
		cQry += " AND SC9.C9_DATENT <= '" + DTOS(MV_PAR05) + "' "
	EndIf
	
	If ! Empty(MV_PAR06)  	
		cQry += " AND SC5.C5_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
	EndIf
	
	If ! Empty(MV_PAR07)  	
		cQry += " AND SC5.C5_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
	EndIf
	
	cQry += " UNION "
	
	/*
	 * RETORNA OS ITENS(SC6) QUE FORAM PARCIALMENTE LIBERADOS(SC9), OU SEJA: (QTD VENDIDA < SOMA DAS QTD LIBERADAS) POR ITEM.
	 * STATUS 4 - ITEM SEM LIBERAÇÃO
	 * OBS: NESTE CASO EM ESPECIFICO, ITEM QUE AINDA TEM SALDO A LIBERAR.
	 */
	cQry += " SELECT DISTINCT SC6.C6_NUM, '4' AS SITUACAO, CAST(NULL AS DATE), CAST(NULL AS INTEGER), CAST(NULL AS INTEGER), '00', CAST(SC9.C9_DATENT AS DATE)," + aCampos
	cQry += "  FROM " + RetSqlName("SC5") + " SC5 INNER JOIN " + RetSqlName("SC6") + " SC6 ON SC5.C5_FILIAL = SC6.C6_FILIAL "
	cQry += "								      AND SC5.C5_NUM = SC6.C6_NUM "
	cQry += "				  LEFT JOIN " + RetSqlName("SC9") + " SC9 ON      "
	cQry += "							SC6.C6_FILIAL = SC9.C9_FILIAL AND     "
	cQry += "							SC6.C6_NUM = SC9.C9_PEDIDO AND        "
	cQry += "							SC6.C6_ITEM = SC9.C9_ITEM AND         "
	cQry += "							SC6.C6_PRODUTO = SC9.C9_PRODUTO       "
	cQry += "   WHERE SC5.D_E_L_E_T_ = ' ' AND                                "
	cQry += "		  SC6.D_E_L_E_T_ = ' ' AND                                "
	cQry += "		  SC9.D_E_L_E_T_ = ' ' AND                                "
	cQry += "		  SC6.C6_NUM IN                                           "
	cQry += "		  (SELECT TOT.C6_NUM                                      "
	cQry += "			  FROM (SELECT SC6A.C6_NUM, SC6A.C6_QTDVEN, SUM(SC9Q.C9_QTDLIB) AS TOTLIB "
	cQry += "					  FROM " + RetSqlName("SC6") + " SC6A                                              "
	cQry += "						LEFT JOIN " + RetSqlName("SC9") + " SC9Q ON SC6A.C6_FILIAL = SC9Q.C9_FILIAL      "
	cQry += "											AND SC6A.C6_NUM = SC9Q.C9_PEDIDO        "
	cQry += "											AND SC6A.C6_ITEM = SC9Q.C9_ITEM         "
	cQry += "											AND SC6A.C6_PRODUTO = SC9Q.C9_PRODUTO   "
	cQry += "					  WHERE SC6A.D_E_L_E_T_ = ' '                                   "
	cQry += "						AND SC9Q.D_E_L_E_T_ = ' '                                   "
	cQry += "						AND SC6A.C6_FILIAL = SC9Q.C9_FILIAL                         "
	cQry += "						AND SC6A.C6_NUM = SC9Q.C9_PEDIDO                            "
	cQry += "						AND SC6A.C6_ITEM = SC9Q.C9_ITEM                             "
	cQry += "						AND SC6A.C6_PRODUTO = SC9Q.C9_PRODUTO                       "
	cQry += "					 GROUP BY SC6A.R_E_C_N_O_, SC6A.C6_NUM, SC6A.C6_ITEM, SC6A.C6_QTDVEN) TOT, " + RetSqlName("SC6") + " SC6S, " + RetSqlName("SC9") + " SC9Q	"
	cQry += "			   WHERE SC6S.D_E_L_E_T_ = ' ' AND              "
	cQry += "					  SC6S.C6_FILIAL = SC9Q.C9_FILIAL AND   "
	cQry += "					  SC6S.C6_NUM = SC9Q.C9_PEDIDO AND      "
	cQry += "					  SC6S.C6_ITEM = SC9Q.C9_ITEM AND       "
	cQry += "					  SC6S.C6_PRODUTO = SC9Q.C9_PRODUTO AND "
	cQry += "					  SC9Q.D_E_L_E_T_ = ' ' AND             "
	cQry += "					  (TOT.C6_QTDVEN > TOT.TOTLIB)          "
	cQry += "			   GROUP BY TOT.C6_NUM)                         "
	
	If ! Empty(MV_PAR01)  	
		cQry += " AND SC5.C5_CODSAF = '" + MV_PAR01 + "' "
	EndIf	
	
	If ! Empty(MV_PAR04) .AND.  ! Empty(MV_PAR05)  	
		cQry += " AND SC5.C5_NUM IS NULL"
	EndIf
	
	If ! Empty(MV_PAR06)  	
		cQry += " AND SC5.C5_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
	EndIf
	
	If ! Empty(MV_PAR07)  	
		cQry += " AND SC5.C5_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
	EndIf
	
	cQry += " UNION "
	
	/**
	 * RETORNA OS ITENS DO PEDIDO(SC6) QUE NÃO FORAM LIBERADOS OU QUE TIVERAM SUA LIBERAÇÃO DELETADA.
	 * STATUS 4 - ITEM SEM LIBERAÇÃO.
	 */	
	cQry += " SELECT SC6.C6_NUM, '4' AS SITUACAO, CAST(NULL AS DATE), SC9.C9_QTDLIB, SC9.C9_QTDLIB2, SC9.C9_SEQUEN, CAST(NULL AS DATE)," + aCampos
	cQry += " FROM " + RetSqlName("SC5") + " SC5 INNER JOIN " + RetSqlName("SC6") + " SC6 ON SC5.C5_FILIAL = SC6.C6_FILIAL "
	cQry += "								      										 AND SC5.C5_NUM = SC6.C6_NUM "
	cQry += "				  LEFT JOIN " + RetSqlName("SC9") + " SC9 ON   "
	cQry += "							SC6.C6_FILIAL = SC9.C9_FILIAL AND  "
	cQry += "							SC6.C6_NUM = SC9.C9_PEDIDO AND     "
	cQry += "							SC6.C6_ITEM = SC9.C9_ITEM AND      "
	cQry += "							SC6.C6_PRODUTO = SC9.C9_PRODUTO    "
	cQry += "   WHERE SC5.D_E_L_E_T_ = ' ' AND                             "
	cQry += "		 SC6.D_E_L_E_T_ = ' ' AND                              "
	cQry += "		 (SC9.D_E_L_E_T_ IS NULL OR SC9.D_E_L_E_T_ = '*') AND  "
	cQry += "	     SC6.R_E_C_N_O_ NOT IN (SELECT SC6Y.R_E_C_N_O_         "
	cQry += "								   FROM " + RetSqlName("SC6") + " SC6Y INNER JOIN " + RetSqlName("SC9") + " SC9Y ON "
	cQry += "									   SC6Y.C6_FILIAL = SC9Y.C9_FILIAL AND "
	cQry += "									   SC6Y.C6_NUM = SC9Y.C9_PEDIDO AND    "
    cQry += "									   SC6Y.C6_ITEM = SC9Y.C9_ITEM AND     "
    cQry += "									   SC6Y.C6_PRODUTO = SC9Y.C9_PRODUTO   "
    cQry += "								   WHERE SC6Y.D_E_L_E_T_ = ' ' AND         "
    cQry += "										 SC9Y.D_E_L_E_T_ = ' ') AND        "
    cQry += "		 SC6.R_E_C_N_O_ NOT IN (SELECT SC6X.R_E_C_N_O_                     "
    cQry += "								   FROM " + RetSqlName("SC6") + " SC6X LEFT JOIN " + RetSqlName("SC9") + " SC9X ON "
    cQry += "										SC6X.C6_FILIAL = SC9X.C9_FILIAL AND         "
    cQry += "										SC6X.C6_NUM = SC9X.C9_PEDIDO AND            "
    cQry += "										SC6X.C6_ITEM = SC9X.C9_ITEM AND             "
    cQry += "										SC6X.C6_PRODUTO = SC9X.C9_PRODUTO           "
    cQry += "									LEFT JOIN " + RetSqlName("NJ5") + " NJ5 ON      "
    cQry += "											   SC9X.C9_FILIAL = NJ5.NJ5_FILIAL AND  "
	cQry += "											   SC9X.C9_PEDIDO = NJ5.NJ5_NUMPV AND   "
    cQry += "											   SC9X.C9_ITEM = NJ5.NJ5_ITEM AND      "
    cQry += "											   SC9X.C9_PRODUTO = NJ5.NJ5_PRODUT AND "
    cQry += "											   SC9X.C9_SEQUEN = NJ5.NJ5_SEQUEN      "
	cQry += "											WHERE SC6X.D_E_L_E_T_ = ' ' AND         "
    cQry += "												  SC9X.D_E_L_E_T_ = ' ' AND         "
    cQry += "												  NJ5.D_E_L_E_T_ = ' ')				"		
    
    If ! Empty(MV_PAR01)  	
		cQry += " AND SC5.C5_CODSAF = '" + MV_PAR01 + "' "
	EndIf	
	
	If ! Empty(MV_PAR04) .AND.  ! Empty(MV_PAR05)  	
		cQry += " AND SC5.C5_NUM IS NULL"
	EndIf
	
	If ! Empty(MV_PAR06)  	
		cQry += " AND SC5.C5_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
	EndIf
	
	If ! Empty(MV_PAR07)  	
		cQry += " AND SC5.C5_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
	EndIf							 

	cQry += "UNION "
	
	/**
	 *	RETORNA AS LIBERAÇÕES(SC9).
	 *  STATUS 5 - ITEM LIBERADO SEM PROG. DE ENTREGA
	 * OBS: UNICO STATUS QUE PERMITE INCLUIR PROG. DE ENTREGA.
	 */	
	cQry += " SELECT SC6.C6_NUM, '5' AS SITUACAO, CAST(NULL AS DATE), SC9.C9_QTDLIB, SC9.C9_QTDLIB2, SC9.C9_SEQUEN, CAST(SC6.C6_ENTREG AS DATE)," + aCampos
    cQry += " FROM " + RetSqlName("SC5") + " SC5 INNER JOIN " + RetSqlName("SC6") + " SC6 ON SC5.C5_FILIAL = SC6.C6_FILIAL "
    cQry += " 					                                                         AND SC5.C5_NUM = SC6.C6_NUM "
    cQry += "  LEFT JOIN " + RetSqlName("SC9") + " SC9 ON SC6.C6_FILIAL = SC9.C9_FILIAL AND "
	cQry += " 						 SC6.C6_NUM = SC9.C9_PEDIDO AND   "
    cQry += " 						 SC6.C6_ITEM = SC9.C9_ITEM AND    "
    cQry += " 						 SC6.C6_PRODUTO = SC9.C9_PRODUTO  "
    cQry += "    WHERE SC5.D_E_L_E_T_ = ' ' AND  "
	cQry += " 		   SC6.D_E_L_E_T_ = ' ' AND  "
	cQry += "          SC9.D_E_L_E_T_ = ' ' AND  "
	cQry += "          SC9.R_E_C_N_O_ NOT IN (SELECT SC9X.R_E_C_N_O_ "
	cQry += " 				                   FROM " + RetSqlName("SC6") + " SC6X LEFT JOIN " + RetSqlName("SC9") + " SC9X ON "
	cQry += " 				                 	    	SC6X.C6_FILIAL = SC9X.C9_FILIAL AND   "
	cQry += " 				                 	    	SC6X.C6_NUM = SC9X.C9_PEDIDO AND      "
	cQry += " 				                 	    	SC6X.C6_ITEM = SC9X.C9_ITEM AND       "
	cQry += " 				                 	    	SC6X.C6_PRODUTO = SC9X.C9_PRODUTO     "
	cQry += " 				                    LEFT JOIN " + RetSqlName("NJ5") + " NJ5 ON    "
	cQry += " 				                 	   		SC9X.C9_FILIAL = NJ5.NJ5_FILIAL AND   "
	cQry += " 				                 	   		SC9X.C9_PEDIDO = NJ5.NJ5_NUMPV AND    "
	cQry += " 				                 	   		SC9X.C9_ITEM = NJ5.NJ5_ITEM AND       "
	cQry += " 				                 	   		SC9X.C9_PRODUTO = NJ5.NJ5_PRODUT AND  "
	cQry += " 				                 	   		SC9X.C9_SEQUEN = NJ5.NJ5_SEQUEN       "
	cQry += " 				                    WHERE SC6X.D_E_L_E_T_ = ' ' AND               "
	cQry += " 				                 		  SC9X.D_E_L_E_T_ = ' ' AND               "
	cQry += " 				                 		  NJ5.D_E_L_E_T_ = ' ')                   "

	If ! Empty(MV_PAR01)  	
		cQry += " AND SC5.C5_CODSAF = '" + MV_PAR01 + "' "
	EndIf	
	
	If ! Empty(MV_PAR04)  	
		cQry += " AND SC9.C9_DATENT >= '" + DTOS(MV_PAR04) + "' "
	EndIf
	
	If ! Empty(MV_PAR05)  	
		cQry += " AND SC9.C9_DATENT <= '" + DTOS(MV_PAR05) + "' "
	EndIf
	
	If ! Empty(MV_PAR06)  	
		cQry += " AND SC5.C5_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
	EndIf
	
	If ! Empty(MV_PAR07)  	
		cQry += " AND SC5.C5_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
	EndIf

	cQry += " UNION "
	
	/**
	 * RETORNA OS AS PROG. DE ENTREGA QUE JÁ TIVERAM CARGA MONTADA.
	 * STATUS 6 - CARGA MONTADA
	 */	
	cQry += " SELECT SC6.C6_NUM, '6' AS SITUACAO, CAST(NJ5.NJ5_DTPROG AS DATE), SC9.C9_QTDLIB, SC9.C9_QTDLIB2, SC9.C9_SEQUEN, CAST(NJ5.NJ5_DTPREV AS DATE)," + aCampos "
	cQry += " FROM " + RetSqlName("SC5") + " SC5 LEFT JOIN " + RetSqlName("SC6") + " SC6 ON SC5.C5_FILIAL = SC6.C6_FILIAL "
	cQry += " 					                  AND SC5.C5_NUM = SC6.C6_NUM "
	cQry += "          	              LEFT JOIN " + RetSqlName("SC9") + " SC9 ON SC6.C6_FILIAL = SC9.C9_FILIAL AND      "
	cQry += "                                                 SC6.C6_NUM = SC9.C9_PEDIDO AND                            "
	cQry += "                                                 SC6.C6_ITEM = SC9.C9_ITEM AND                             "
	cQry += "                                                 SC6.C6_PRODUTO = SC9.C9_PRODUTO                           "
	cQry += "          				   LEFT JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL = NJ5.NJ5_FILIAL AND    "
	cQry += "          								    	   SC9.C9_PEDIDO = NJ5.NJ5_NUMPV AND                        "
	cQry += "          						    			   SC9.C9_ITEM = NJ5.NJ5_ITEM AND                           "
	cQry += "          										   SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND                      "
	cQry += "          										   SC9.C9_SEQUEN = NJ5.NJ5_SEQUEN                           "
	cQry += "             WHERE SC5.D_E_L_E_T_ = ' ' AND "
	cQry += "          		    SC6.D_E_L_E_T_ = ' ' AND "
	cQry += "                   SC9.D_E_L_E_T_ = ' ' AND "
	cQry += "                   NJ5.D_E_L_E_T_ = ' ' AND "
	cQry += "                   (SC9.C9_CARGA <> ' ' AND "
	cQry += "          		    SC9.C9_BLEST <> '10' AND "
	cQry += "          		    SC9.C9_BLCRED <> '10')   "
	
	If ! Empty(MV_PAR01)  	
		cQry += " AND SC5.C5_CODSAF = '" + MV_PAR01 + "' "
	EndIf	

	If ! Empty(MV_PAR02)  	
		cQry += " AND NJ5.NJ5_DTPROG >= '" +  DTOS(MV_PAR02) + "' "
	EndIf

	If ! Empty(MV_PAR03)  	
		cQry += " AND NJ5.NJ5_DTPROG <= '" + DTOS(MV_PAR03) + "' "
	EndIf
	
	If ! Empty(MV_PAR04)  	
		cQry += " AND SC9.C9_DATENT >= '" + DTOS(MV_PAR04) + "' "
	EndIf
	
	If ! Empty(MV_PAR05)  	
		cQry += " AND SC9.C9_DATENT <= '" + DTOS(MV_PAR05) + "' "
	EndIf
	
	If ! Empty(MV_PAR06)  	
		cQry += " AND SC5.C5_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
	EndIf
	
	If ! Empty(MV_PAR07)  	
		cQry += " AND SC5.C5_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
	EndIf

	cQry += " UNION "
	
	/**
	 *	RETORNA AS PROG. DE ENTREGA(NJ5) QUE JÁ FORAM FATURADAS.
	 *  STATUS 7 - NOTA EMITIDA
	 */	
	cQry += " SELECT SC6.C6_NUM, '7' AS SITUACAO, CAST(NJ5.NJ5_DTPROG AS DATE), SC9.C9_QTDLIB, SC9.C9_QTDLIB2, SC9.C9_SEQUEN, CAST(NJ5.NJ5_DTPREV AS DATE)," + aCampos "
	cQry += " FROM " + RetSqlName("SC5") + " SC5 INNER JOIN " + RetSqlName("SC6") + " SC6  ON SC5.C5_FILIAL = SC6.C6_FILIAL "
	cQry += " 								        AND SC5.C5_NUM = SC6.C6_NUM "
	cQry += " 				  LEFT JOIN " + RetSqlName("SC9") + " SC9 ON SC6.C6_FILIAL = SC9.C9_FILIAL AND "
	cQry += "                                             SC6.C6_NUM = SC9.C9_PEDIDO AND   "
	cQry += "                                             SC6.C6_ITEM = SC9.C9_ITEM AND    "
	cQry += "                                             SC6.C6_PRODUTO = SC9.C9_PRODUTO  "
	cQry += " 				   LEFT JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL = NJ5.NJ5_FILIAL AND "
	cQry += " 								    	   SC9.C9_PEDIDO = NJ5.NJ5_NUMPV AND   "
	cQry += " 						    			   SC9.C9_ITEM = NJ5.NJ5_ITEM AND      "
	cQry += " 										   SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND "
	cQry += " 										   SC9.C9_SEQUEN = NJ5.NJ5_SEQUEN      "
	cQry += "    WHERE SC5.D_E_L_E_T_ = ' ' AND "
	cQry += " 		   SC6.D_E_L_E_T_ = ' ' AND "
	cQry += "          SC9.D_E_L_E_T_ = ' ' AND "
	cQry += "          NJ5.D_E_L_E_T_ = ' ' AND "
	cQry += "          ((SC9.C9_CARGA = ' ' AND "
	cQry += " 		   SC9.C9_BLEST = '10'  AND "
    cQry += " 		   SC9.C9_BLCRED = '10') OR "
	cQry += " 		  (SC9.C9_CARGA <> ' '  AND "
	cQry += " 		   SC9.C9_BLEST = '10'  AND	"
	cQry += " 		   SC9.C9_BLCRED = '10'))	"
	
	If ! Empty(MV_PAR01)  	
		cQry += " AND SC5.C5_CODSAF = '" + MV_PAR01 + "' "
	EndIf	

	If ! Empty(MV_PAR02)  	
		cQry += " AND NJ5.NJ5_DTPROG >= '" +  DTOS(MV_PAR02) + "' "
	EndIf

	If ! Empty(MV_PAR03)  	
		cQry += " AND NJ5.NJ5_DTPROG <= '" + DTOS(MV_PAR03) + "' "
	EndIf
	
	If ! Empty(MV_PAR04)  	
		cQry += " AND SC9.C9_DATENT >= '" + DTOS(MV_PAR04) + "' "
	EndIf
	
	If ! Empty(MV_PAR05)  	
		cQry += " AND SC9.C9_DATENT <= '" + DTOS(MV_PAR05) + "' "
	EndIf
	
	If ! Empty(MV_PAR06)  	
		cQry += " AND SC5.C5_EMISSAO >= '" + DTOS(MV_PAR06) + "' "
	EndIf
	
	If ! Empty(MV_PAR07)  	
		cQry += " AND SC5.C5_EMISSAO <= '" + DTOS(MV_PAR07) + "' "
	EndIf
	
	cQry := ChangeQuery(cQry)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),cAliasTMP,.F.,.T.)

	Processa({|| AGRA860P(cAliasTMP)}, "Processando...")

	(cAliasTMP)-> (DbCloseArea())
	DbSelectArea(_cAliasTRB)
Return

/*/{Protheus.doc} AGRA860P
Responsável pelo processamento da temptable.
@author brunosilva
@since 17/01/2017
@version undefined

@type function
/*/
Static Function AGRA860P(cAliasTMP)
	Local i := 0
	Local aDados := {}
	Local cChave := ""
	dbselectArea(_cAliasTRB)
	If RECCOUNT(_cAliasTRB) > 0
//		(_cAliasTRB)->(dbCloseArea())
//		dbUseArea(.T.,,oArqTemp[1],_cAliasTRB,.F.,)
		ZAP
	EndIf
	(cAliasTMP) -> (DbGoTop())
	While (cAliasTMP) ->(!Eof())
		cStatus  := (cAliasTMP)->SITUACAO
		cFilia   := (cAliasTMP)->C6_FILIAL
		cCliente := (cAliasTMP)->C6_CLI
		cNome    := Posicione("SA1",1,FWxFilial("SA1")+(cAliasTMP)->C6_CLI + (cAliasTMP)->C6_LOJA,"A1_NOME")	
		cMun     := Posicione("SA1",1,FWxFilial("SA1")+(cAliasTMP)->C6_CLI + (cAliasTMP)->C6_LOJA,"A1_MUN")	
		cUF      := Posicione("SA1",1,FWxFilial("SA1")+(cAliasTMP)->C6_CLI + (cAliasTMP)->C6_LOJA,"A1_EST")	
		cPedido  := (cALiasTMP)->C6_NUM
		cItem    := (cALiasTMP)->C6_ITEM
		cSequen  := (cALiasTMP)->C9_SEQUEN
		cProduto := (cALiasTMP)->C6_PRODUTO
		nQtdVen  := (cALiasTMP)->C6_QTDVEN
		nUM      := (cALiasTMP)->C6_UM
		nQtdVen2 := (cALiasTMP)->C6_UNSVEN
		nUM2     := (cALiasTMP)->C6_SEGUM
		nQtdLib  := (cALiasTMP)->C9_QTDLIB
		nQtdLib2 := (cALiasTMP)->C9_QTDLIB2
		cTpFrete := (cALiasTMP)->TPFRETE
		dDtPrev  := (cAliasTMP)->DTPREV
		cCultra  := (cALiasTMP)->C6_CULTRA
		cCtvar   := (cALiasTMP)->C6_CTVAR
		cCateg   := (cALiasTMP)->C6_CATEG
		cPene	 := (cALiasTMP)->C6_PENE
		cLocal   := (cALiasTMP)->C6_LOCAL
		cSafra   := (cALiasTMP)->C5_CODSAF
		cLoja    := (cALiasTMP)->C6_LOJA
		dDtProg  := (cALiasTMP)->NJ5_DTPROG
		cVend    := (cALiasTMP)->C5_VEND1
		cNomeV   := Posicione("SA3",1,FWxFilial("SA3")+(cAliasTMP)->C5_VEND1, "A3_NOME")	
		cTpF     := (cALiasTMP)->C5_TPFRETE
		dEmissao := (cALiasTMP)->C5_EMISSAO

		DbSelectArea(_cAliasTRB)
		RecLock(_cAliasTRB, .T.)
		Replace Status    With cStatus
		Replace Filial    With cFilia
		Replace Cliente   With cCliente
		Replace Nome      With cNome
		Replace Municipio With cMun
		Replace UF        With cUF
		Replace Pedido    With cPedido
		Replace Item      With cItem
		Replace Sequencia With cSequen
		Replace Produto   With cProduto
		Replace QtdVen    With nQtdVen
		Replace UM        With nUM
		Replace QtdVen2   With nQtdVen2
		Replace UM2       With nUM2
		Replace QtdLib    With nQtdLib
		Replace QtdLib2   With nQtdLib2
		Replace TpFrete   With cTpFrete
		Replace DtPrev	  With dDtPrev //SToD(dDtPrev)
		Replace Cultura   With cCultra
		Replace Cultivar  With cCtvar
		Replace Categoria With cCateg
		Replace Peneira   With cPene
		Replace Loja 	  With cLoja
		Replace Safra     With cSafra
		Replace Locali    With cLocal
		Replace DtProg    With dDtProg   //SToD(dDtProg)
		Replace Vendedor  With cVend
		Replace NomeVend  With cNomeV
		Replace TpF       With cTpF
		Replace Emissao   With SToD(dEmissao)
		MsUnlock()

		(cAliasTMP)->(dbSkip())
		
	EndDo

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
Função para ajustar parametros da consulta
@author Aécio Ferreira Gomes
@since 21/05/2013
@version MP11.8
/*/
//-------------------------------------------------------------------
Static Function AjustaSX1()

	Local aPerg := {{"Safra?"		,TamSX3("C5_CODSAF")[3] ,TamSX3("C5_CODSAF")[1] ,TamSX3("C5_CODSAF")[2],,'NJU'	,'G',,'.AGRA86001.',,,,,,,'@!'},;
	{"Programado de ?"	,'D'		,8                      ,0 ,,,'G',,'.AGRA86002.',,,,,,,'@!'},;
	{"Programado até ?"	,'D'		,8                      ,0 ,,,'G',,'.AGRA86003.',,,,,,,'@!'},;
	{"Previsão de ?"    ,'D'		,8                      ,0 ,,,'G',,'.AGRA86004.',,,,,,,'@!'},; 
	{"Previsão até ?"   ,'D'		,8                      ,0 ,,,'G',,'.AGRA86005.',,,,,,,'@!'},;
	{"Emitido de ?"	    ,'D'		,8                      ,0 ,,,'G',,'.AGRA86006.',,,,,,,'@!'},;
	{"Emitido até ?"    ,'D'   		,8                      ,0 ,,,'G',,'.AGRA86006.',,,,,,,'@!'}}

	AGRCRIASX1('AGRA860',Aperg)
Return .T.

/*/{Protheus.doc} AGRA860PERG
//Função responsável por armazenar as perguntas do programa
@author brunosilva
@since 22/03/2017
@version undefined
@type function
/*/
Static Function AGRA860PERG()
	If IsInCallStack('AGRA860INC') .OR. IsInCallStack('AGRA860ALT') .OR. IsInCallStack('AGRA860VIS')
		Pergunte('AGRA860', .F.)	
	Else
		Pergunte('AGRA860', .T.)
	EndIf
	AGRA860TRB()

	__oOBrowse:DeActivate()
	__oOBrowse:Refresh()

Return

/*/{Protheus.doc} A860CONV
//Função responsável pela conversãp na moeda do produto.
@author brunosilva
@since 22/03/2017
@version undefined
@type function
/*/
Function A860CONV()
	If oGetD:oBrowse:nColPos = 1
		aCols[oGetD:oBrowse:nRowPos][3] := ConvUm((_cAliasTRB)->PRODUTO , M->C9_QTDLIB, aCols[oGetD:oBrowse:nLinhas][3], 2)
	ElseIf oGetD:oBrowse:nColPos = 3
		aCols[oGetD:oBrowse:nRowPos][1] := ConvUm((_cAliasTRB)->PRODUTO ,aCols[oGetD:oBrowse:nLinhas][1], M->C9_QTDLIB2, 1)
	EndIf
	oGetD:ForceRefresh ()
Return .T.