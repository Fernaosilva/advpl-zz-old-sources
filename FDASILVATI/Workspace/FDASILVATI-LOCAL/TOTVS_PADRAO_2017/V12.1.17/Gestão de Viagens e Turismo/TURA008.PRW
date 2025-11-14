#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA008.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} TURA008

Cadastro de cartões de clientes.

@author J.L.Camatta
@since 12/03/2015
@version 12.1.4
/*/
//-------------------------------------------------------------------
Function TURA008()

Local oBrowse:= FWMBrowse():New()

oBrowse:SetAlias('G3J') // Tabela de cartões de clientes.
oBrowse:AddLegend( "G3J_MSBLQL $ ' 2'", "GREEN" , STR0002 ) // 'Ativo'
oBrowse:AddLegend( "G3J_MSBLQL == '1'", "GRAY"  , STR0003 ) // 'Bloqueado'
oBrowse:SetDescription( STR0001 ) // 'Cadastro de Cartões de Clientes'
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef() 
Menus do Browse

@return aRotina: array com rotinas do menu
@author J.L.Camatta
@since 12/03/2015
@version 12.1.4
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina:= {}  

ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TURA008' OPERATION 2 ACCESS 0 // 'Visualizar' 
ADD OPTION aRotina Title STR0006 Action 'VIEWDEF.TURA008' OPERATION 3 ACCESS 0 // 'Incluir' 
ADD OPTION aRotina Title STR0007 Action 'VIEWDEF.TURA008' OPERATION 4 ACCESS 0 // 'Alterar' 
ADD OPTION aRotina Title STR0008 Action 'VIEWDEF.TURA008' OPERATION 5 ACCESS 0 // 'Excluir' 
ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TURA008' OPERATION 8 ACCESS 0 // 'Imprimir' 
 
Return aRotina          

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef() 
Modelo de Dados

@return oModel: objeto do modelo de dados
@author   J.L.Camatta
@since    12/03/2015
@version  12.1.4
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local bPosValid	:= { | oMdl | TA008POSVLD( oMdl ) }	
Local bLoad		:= { | oMdl | TA008LOAD( oMdl ) }
Local oModel  	:= MPFormModel():New( 'TURA008',/*bPreValid*/, bPosValid )
Local oStruG3J	:= FWFormStruct( 1, 'G3J', /*bAvalCampo*/, /*lViewUsado*/ )

oModel:AddFields( 'G3JMASTER', /*cOwner*/, oStruG3J, /*bPreValidacao*/, /*bPosValidacao*/, bLoad)
oModel:SetDescription( STR0010 ) // 'Cadastro de cartões de Clientes'
oModel:GetModel( 'G3JMASTER' ):SetDescription( STR0011 ) // 'Cartões de Clientes'
oModel:SetPrimaryKey({})

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef() 
View de Dados

@return oView: obejto da visão
@author J.L.Camatta
@since 12/03/2015
@version 12.1.4
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'TURA008' )
Local oStruG3J := FWFormStruct( 2, 'G3J' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_G3J', oStruG3J, 'G3JMASTER' )
oView:CreateHorizontalBox( 'TELA', 100 )
oView:SetOwnerView( 'VIEW_G3J', 'TELA' )

Return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TUPosValidacao( oModel )

Grava as informações criptografadas.

@sample 	TA008POSVLD(oModel)
@return  	lRet: indica se dados informados foram validados
@author  	J.L.Camatta
@since   	05/03/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Static Function TA008POSVLD( oModel )
	
Local aSaveLines	:= FWSaveRows()
Local aArea 		:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local oMdl			:= oModel:GetModel('G3JMASTER')
Local lRet      	:= .T.

If ( nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE )

	// Obriga preenchimento de ao menos um Segmento de Negócio
	If !TA008VLDSEG(oMdl)
		Help( "TURA008", 1, STR0015, , STR0013, 1, 0) // "Atenção" - 'Escolha pelo menos um segmento'
		lRet := .F.
	EndIf
EndIf

If lRet .And. nOperation == MODEL_OPERATION_INSERT

	// Valida se numero do cartão/Tipo já estão cadastrados
	If !TA008VLDKEY()
		Help( "TURA008", 1, STR0015, , STR0012, 1, 0 )  // ' Atenção' | 'Cartão já cadastrado para este tipo'
		lRet := .F.
	EndIf

	// Criptografa o campo do código de segurança do cartão do cliente
	If lRet
		TA008CRPTN(oMdl)
	EndIf
EndIf

RestArea( aArea )

FWRestRows( aSaveLines )

Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA008LOAD
Carrega dados descriptografados na exclusão e na visualização.

@sample 	TA008LOAD(oModel)
@return  	aDados: dados descriptografados
@author  	J.L.CAMATTA
@since   	05/03/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Static Function TA008LOAD( oModel )

Local aArea      := GetArea()
Local oStructG3J := oModel:GetStruct()
Local aCampos    := oStructG3J:GetFields()
Local aLoad      := {}
Local nOperation := oModel:GetOperation()
Local nX         := 0
Local cChave     := G3J->G3J_CODIGO
Local cCodSeg    := G3J->G3J_CODSEG
Local cNCard     := G3J->G3J_NCARD
Local cNResu     := G3J->G3J_NRESU
Local uValor     := Nil

// Carrega campos G3J_CODSEG e G3J_NCARD descriptografados quando operação
// for diferente de insert
If ( nOperation <> MODEL_OPERATION_INSERT )

	For nX := 1 To Len( aCampos )
    	If !( aCampos[nX][MODEL_FIELD_VIRTUAL] )

       		Do Case
       			Case AllTrim( aCampos[nX][3] ) == 'G3J_CODSEG' .And. !Empty(G3J->G3J_CODSEG)        			
       				uValor	:= rc4crypt( TurHex2Crypt(cCodSeg), cChave, .f. ) 
        				aAdd( aLoad, uValor )
       			Case AllTrim( aCampos[nX][3] ) == 'G3J_NCARD' 
			    	uValor	:= rc4crypt( TurHex2Crypt(cNCard) , cChave, .f. )
     				aAdd( aLoad, uValor )
         		OtherWise
         			uValor	:= G3J->&( aCampos[nX][MODEL_FIELD_IDFIELD] )
     		 		aAdd( aLoad, uValor )
       		EndCase
       	Else
			uValor	:= CriaVar( aCampos[nX][MODEL_FIELD_IDFIELD], .F. )
			aAdd( aLoad, uValor )
        EndIf
	Next

	aDados:= { aLoad, G3J->( Recno() ) }
EndIf

RestArea( aArea )

Return aDados

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA008VLDKEY
Valida chave da tabela G3J

@sample 	TA008VLDKEY()
@return  	lRet: indica se o número do cartão já foi cadastrado anteriormente
@author  	Veronica de Almeida
@since   	10/09/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Static Function TA008VLDKEY()

Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local cCodBan   := FwFldGet('G3J_CODBAN')
Local cCodigo   := FwFldGet('G3J_CODIGO')
Local cNCard    := FwFldGet('G3J_NCARD')
Local cNCardQry := ''
Local cNumResu  := FwFldGet('G3J_NRESU')
Local cTipo     := FwFldGet('G3J_TIPO')
Local lRet      := .T.

// Pesquisa registros com mesmo tipo, código bancário e número resumido
// para deduzir a comparação do número do cartão
BeginSql Alias cAliasQry
	SELECT G3J_FILIAL, G3J_CODIGO, G3J_TIPO, G3J_NCARD
	FROM %table:G3J% G3J
	WHERE G3J_FILIAL	= %xFilial:G3J%
	AND G3J_TIPO		= %Exp:cTipo%
	AND G3J_NRESU		= %Exp:cNumResu%
	AND G3J_CODBAN		= %Exp:cCodBan%
  	AND G3J.%NotDel%
EndSql

// para os registros selecionados, descriptografa e compara com valor informado
// pelo usuário. Caso sejam iguais, não permite inclusão e exibe mensagem de Help
If (cAliasQry)->(!EOF())
	While lRet .And. (cAliasQry)->(!EOF())
		cNCardQry := RC4CRYPT( Left((cAliasQry)->G3J_NCARD,16), (cAliasQry)->G3J_CODIGO, .t. )
		If  cNCardQry == cNCard
			lRet := .F.
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
EndIf

(cAliasQry)->( DbCloseArea() )
RestArea( aArea )

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA008VLDSEG
Obriga seleção de no minimo um Segmento de Negócio

@sample 	TA008VLDSEG(oModel)
@return  	lRet: indica se segmento está validado
@author  	Veronica de Almeida
@since   	10/09/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------

Static Function TA008VLDSEG(oMdl)

Local lLazer  := oMdl:GetValue( "G3J_LAZER" )
Local lCorpor := oMdl:GetValue( "G3J_CORP" )
Local lEvento := oMdl:GetValue( "G3J_EVENTO" )
Local lRet    := .T.

// Se ao menos um segmento não for informado, não permite inclusão/alteração
If !lCorpor .AND. !lEvento .AND. !lLazer
	lRet:= .F.
EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA008CRPTN
Criptografa código de segurança (G3J_CODSEG) e número do cartão (G3J_NCARD) utilizando como
chave de criptografia o código do cartão (G3J_CODIGO)

@sample 	TA008CRPTN(oMdl)
@author  	Veronica de Almeida
@since   	11/09/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Static Function TA008CRPTN(oMdl)

Local cChave   := M->G3J_CODIGO
Local cCodSeg  := Left(oMdl:GetValue( "G3J_CODSEG" ),3)
Local cNumCard := Left(oMdl:GetValue( "G3J_NCARD" ),16)
Local cNumResu := Left(oMdl:GetValue( "G3J_NRESU" ),19)

// Criptografa o número completo do cartão
cNumCard := rc4crypt( cNumCard, cChave, .t. )

// Criptografa o codigo de segurança do cartão
If !Empty(cCodSeg)
	cCodSeg := rc4crypt( cCodSeg, cChave, .t. )
	// Atualiza o campo
	oMdl:SetValue( "G3J_CODSEG", cCodSeg )
EndIf

// Atualiza campos
oMdl:SetValue( "G3J_NCARD" , cNumCard )
oMdl:SetValue( "G3J_NRESU" , cNumResu )

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA008VLDDT
Valida se o mês/ano informado é menor que a mes/ano corrente.
Chamado do X3_VALID do campo G3J_AVALID

@sample 	TA008VLDDT(cAno)
@return  	lRet: indica se o mes/ano é válido
@author  	Veronica de Almeida
@since   	10/09/2015
@version  	12.1.4
@param		cAno - Ano Informado pelo usuario
/*/
//------------------------------------------------------------------------------------------
Function TA008VLDDT(cAno)

Local cMes := STRZERO(Val(FwFldGet("G3J_MVALID")),2)
Local lRet := .T.
Default cAno := FwFldGet("G3J_AVALID")
If !Empty(cMes) .And. !Empty(cAno)
	If Val(AnoMes(Date())) > Val( cAno + cMes )
		Help('TURA008', 1, STR0015, , STR0016, 1, 0 ) // "Atenção" - "Mês/Ano de validade deve ser maior ou igual a data do sistema."
		lRet := .F.
	EndIf
EndIf

Return(lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

Função para chamar o Adapter para integração via Mensagem Única 

@sample 	IntegDef( cXML, nTypeTrans, cTypeMessage )
@param		cXml – O XML recebido pelo EAI Protheus
			cType – Tipo de transação
				'0'- para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				'1'- para mensagem sendo enviada (DEFINE TRANS_SEND) 
			cTypeMessage – Tipo da mensagem do EAI
				'20' – Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				'21' – Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				'22' – Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				'23' - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)
@return  	aRet[1] – Variável lógica, indicando se o processamento foi executado com sucesso (.T.) ou não (.F.)
			aRet[2] – String contendo informações sobre o processamento
			aRet[3] – String com o nome da mensagem única deste cadastro                        
@author  	Jacomo Lisa
@since   	07/10/2015
@version  	P12.1.8
/*/
//------------------------------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )

Local aRet := {}

aRet:= TURI008( cXml, nTypeTrans, cTypeMessage )

Return aRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TurHex2Crypt

Conversão de HexaDecimal para String, Retornar valor string para descriptografar no rc4crypt
                   
/*/
//------------------------------------------------------------------------------------------
Function TurHex2Crypt(cWord)
Local cVar	:= ""
Local nX	:= 0
	For nX := 0 To Len(cWord)-2 Step 2
		cVar += chr(CTON(Substr(cWord,1+nX,2), 16))
	Next
Return cVar
