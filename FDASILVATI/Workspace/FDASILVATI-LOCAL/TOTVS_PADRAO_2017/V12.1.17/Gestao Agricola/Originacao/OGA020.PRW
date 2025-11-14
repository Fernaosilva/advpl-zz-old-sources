#INCLUDE "OGA020.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"


/** {Protheus.doc} OGA020
Rotina para cadastro tributos para composição de preço cheio

@param: 	Nil
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA020()
	Local oMBrowse	:= Nil

	//-- Proteção de Código
	If .Not. TableInDic('N88')
		MsgNextRel() //-- É necessário a atualização do sistema para a expedição mais recente
		Return()
	Endif

	OGA020OUTC()
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "N88" )
	oMBrowse:SetDescription( STR0001 )
	oMBrowse:DisableDetails()
	oMBrowse:Activate()

Return( Nil )

/** {Protheus.doc} OGA020OUTC
Rotina inclusão dos tributos padrão
@param: 	Nil
@author: 	Daniel Maniglia
@since: 	25/09/2017
@Uso:
*/
Function OGA020OUTC()
	Local aTributos := {}
	Local nCont 	:= 1
	Local cCodigo 	:= ' '

	//Valor inicial dos tributos
	aADD(aTributos,  {FWxFilial("N88"), STR0015  , STR0016, STR0017,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0018  , STR0019, STR0020,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0021  , STR0022, STR0023,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0024  , STR0024, STR0025,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0026  , STR0027, STR0028,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0029  , STR0029, STR0030,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0031  , STR0031, STR0032,"1" } )
	aADD(aTributos,  {FWxFilial("N88"), STR0033  , STR0033, STR0034,"1" } )

	For nCont := 1  to Len(aTributos)
		cCodigo := ''
		cCodigo := GetDataSql("SELECT N88_CODIGO FROM " + RetSqlName("N88") +" N88 WHERE N88_FILIAL = '" + FWxFilial( "N88" ) + "'" +  " AND N88_CODIGO = '" + aTributos[nCont,2] + "' AND D_E_L_E_T_ <> '*' ")
		If Empty(cCodigo)
			// Inclusão do registro
			RecLock("N88",.T.)
			N88->N88_FILIAL := FWxFilial( "N88" )
			N88->N88_CODIGO	:= aTributos[nCont,2]
			N88->N88_IMPREL	:= aTributos[nCont,3]
			N88->N88_DESCRI	:= aTributos[nCont,4]
			N88->N88_ATIVO	:= "1"
			MSUnLock()
		EndIf
	Next nCont
Return

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@return:	aRotina - Array com os itens do menu
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Static Function MenuDef()
	Local aRotina := {}

	aAdd( aRotina, { STR0002   , "PesqBrw"       , 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0003   , "ViewDef.OGA020", 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0004   , "ViewDef.OGA020", 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0005   , "ViewDef.OGA020", 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0006   , "ViewDef.OGA020", 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0009   , "OGA020HIS"     , 0, 7, 0, Nil } ) //"Histórico"

Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Static Function ModelDef()
	Local oStruN88 := FWFormStruct( 1, "N88" )
	Local oModel := MPFormModel():New( "OGA020", , {| oModel | PosModelo( oModel ) } )
	Local nOperation	:= oModel:GetOperation()

	oModel:AddFields( "N88UNICO", Nil, oStruN88 )
	oModel:SetDescription( STR0011 )

	oModel:GetModel( "N88UNICO" ):SetDescription( STR0010 )
	oModel:SetPrimaryKey({'N88_CODIGO'}) // Seta chave primária

	oModel:SetVldActivate( { | oModel | OGA020HDC(oModel)  } )

Return( oModel )

/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Static Function ViewDef()
	Local oStruN88 := FWFormStruct( 2, "N88" )
	Local oModel   := FWLoadModel( "OGA020" )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( "VIEW_N88", oStruN88, "N88UNICO" )
	oView:CreateHorizontalBox( "TRIBUTOS"  , 100 )
	oView:SetOwnerView( "VIEW_N88", "TRIBUTOS"   )

	oView:SetCloseOnOk( {||.t.} )

Return( oView )


/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Static Function PosModelo( oModel )
	Local lRetorno		:= .T.
	Local aAreaAtu		:= GetArea()
	Local nOperation	:= oModel:GetOperation()
	Local cCodigo		:= oModel:GetValue( "N88UNICO", "N88_CODIGO" )

	OGA020HIST(oModel)

	RestArea( aAreaAtu )
Return( lRetorno )

/** {Protheus.doc} OGA020HDC
Função altera a forma de edição dos campos

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Function OGA020HDC(oModel)
	Local oStruN88   := oModel:GetModel("N88UNICO"):GetStruct()
	Local nOperation := oModel:GetOperation()

	If  nOperation == 3
		oStruN88:SetProperty("N88_CODIGO", MODEL_FIELD_WHEN, {||.T.})
	Else
		oStruN88:SetProperty("N88_CODIGO", MODEL_FIELD_WHEN, {||.F.})
	EndIf

Return .T.


/** {Protheus.doc} OGA020HIST
Função grava o histórico de alteração

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Function OGA020HIST(oModel)
	Local lRetorno		:= .T.
	Local aAreaAtu		:= GetArea()
	Local nOperation	:= oModel:GetOperation()
	Local cCodigo		:= oModel:GetValue( "N88UNICO", "N88_CODIGO" )
	Local cMsg 			:= STR0035 + alltrim(cCodigo) + Chr(10) + Chr(13) + ;
						   STR0036 + oModel:GetValue( "N88UNICO", "N88_DESCRI" ) + Chr(10) + Chr(13) + ;
						   STR0037 + oModel:GetValue( "N88UNICO", "N88_IMPREL" ) + Chr(10) + Chr(13) + ;
						   STR0038 + oModel:GetValue( "N88UNICO", "N88_ATIVO" )

	If nOperation == MODEL_OPERATION_INSERT
		AGRGRAVAHIS(,,,,{"N88",xFilial("N88")+cCodigo,"3",cMsg}) //Incluir
	elseIf nOperation == MODEL_OPERATION_UPDATE
		AGRGRAVAHIS(,,,,{"N88",xFilial("N88")+cCodigo,"4",cMsg}) //Alterar
	elseIf nOperation == MODEL_OPERATION_DELETE
		AGRGRAVAHIS(,,,,{"N88",xFilial("N88")+cCodigo,"5",cMsg}) //Excluir
	Endif

Return

/** {Protheus.doc} VLDCODIGO
Função que valida o códigodo tributo

@return:	lRetorno - verdadeiro ou falso
@author: 	Daniel Maniglia
@since: 	26/09/2017
@Uso: 		OGA020
*/
Function VldCodigo()
	Local lRetorno		:= .T.
	Local cCodigo		:= M->N88_CODIGO

	If cCodigo = GetDataSql("SELECT N88_CODIGO FROM " + RetSqlName("N88") +" N88 WHERE N88_FILIAL = '" + FWxFilial( "N88" ) + "'" +  " AND N88_CODIGO = '" + allTrim(cCodigo) + "' AND D_E_L_E_T_ <> '*' ")
		Alert(STR0012 + allTrim(cCodigo) + STR0013)
		lRetorno = .F.
	EndIf

Return( lRetorno )


/** {Protheus.doc} OGA020HIS
Descrição: Mostra em tela de Historico do contrato

@author:    Daniel Maniglia
@since:     26/09/2017
@Uso:       OGA020
*/
Function OGA020HIS()
	Local cChaveI := "N88->("+Alltrim(AGRSEEKDIC("SIX","N88",1,"CHAVE"))+")"
	Local cChaveA := &(cChaveI)+Space(Len(NK9->NK9_CHAVE)-Len(&cChaveI))

	AGRHISTTABE("N88",cChaveA)
Return