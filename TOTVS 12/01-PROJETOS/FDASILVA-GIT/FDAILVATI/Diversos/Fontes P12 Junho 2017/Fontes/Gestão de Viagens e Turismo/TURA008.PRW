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

Local oBrowse:= Nil

// Cria um objeto Browse. 
oBrowse:= FWMBrowse():New()

// Define a tabela que será utilizada.
oBrowse:SetAlias('G3J') // Tabela de cartões de clientes.

// Define o título.
oBrowse:SetDescription( STR0001 ) // 'Cadastro de Cartões de Clientes'

// Defina as legendas
oBrowse:AddLegend( "G3J_STATUS == '1'", "GREEN" , STR0002 ) // 'Ativo'
oBrowse:AddLegend( "G3J_STATUS == '2'", "GRAY"  , STR0003 ) // 'Bloqueado'
oBrowse:AddLegend( "G3J_STATUS == '3'", "RED"   , STR0004 ) // 'Vencido'

// Ativa a classe.
oBrowse:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef() 
Menus do Browse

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

@author   J.L.Camatta
@since    12/03/2015
@version  12.1.4
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
                    
// Cria a estrutura a ser usada no Modelo de Dados.
Local oStruG3J:= FWFormStruct( 1, 'G3J', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel  := Nil

// Cria o objeto do Modelo de Dados.
oModel:= MPFormModel():New( 'TURA008', /*bPreValidacao*/, { | oModel | TUPosValidacao( oModel ) }, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo.
oModel:AddFields( 'G3JMASTER', /*cOwner*/, oStruG3J, /*bPreValidacao*/, /*bPosValidacao*/, { |oModel| TUbCarga( oModel ) } )

// Adiciona a descrição do Modelo de Dados.
oModel:SetDescription( STR0010 ) // 'Cadastro de cartões de Clientes'

// Adiciona a descrição do Componente do Modelo de Dados.
oModel:GetModel( 'G3JMASTER' ):SetDescription( STR0011 ) // 'Cartões e Clientes'

// Chave primária
oModel:SetPrimaryKey( { "", "" } )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef() 
View de Dados

@author J.L.Camatta
@since 12/03/2015
@version 12.1.4
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado.
Local oModel:= FWLoadModel( 'TURA008' )

// Cria a estrutura a ser usada na View.
Local oStruG3J:= FWFormStruct( 2, 'G3J' )
Local oView

oView:= FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo FormFields.
oView:AddField( 'VIEW_G3J', oStruG3J, 'G3JMASTER' )

// Criar um "box" horizontal para receber algum elemento da view.
oView:CreateHorizontalBox( 'TELA', 100 )

// Relaciona o ID da View com o "box" para exibição.
oView:SetOwnerView( 'VIEW_G3J', 'TELA' )

Return oView
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TUPosValidacao( oModel )

Grava as informações criptografadas.

@sample 	TURA008()
@return  	.t.ou .f.                       
@author  	J.L.Camatta
@since   	05/03/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Static Function TUPosvalidacao( oModel )

Local aAreaG3J  := G3J->( GetArea() )
Local nOperation:= oModel:GetOperation()
Local cPassWd	:= ''
Local cChave	:= M->G3J_CODIGO
Local cCriptog	:= ''
Local lRet      := .t.

Local cBloco4:= '****.****.****.'

Local cCorp  := ''
Local cEvento:= ''
Local cLazer := ''

//------------------------------------------------------------------------------------------
// Criptografa o campo do código de segurança do cartão do cliente
//------------------------------------------------------------------------------------------
If lRet
	If !Empty( oModel:GetModel( "G3JMASTER" ):GetValue( "G3J_CODSEG" ) )
		If nOperation == MODEL_OPERATION_INSERT
			// Criptografa o número completo do cartão
			cPassWd := oModel:GetModel( "G3JMASTER" ):GetValue( "G3J_NCARD" )
			
			// Salva último bloco do número do cartão para o código resumido
			cBloco4+= Right( AllTrim( cPassWd ), 4 ) 
			
			cCriptog:= rc4crypt( cPassWd, cChave, .F. )
			oModel:GetModel( "G3JMASTER" ):SetValue( "G3J_NCARD", cCriptog )
					
			// Criptografa o codigo de segurança do cartão.
			cPassWd := oModel:GetModel( "G3JMASTER" ):GetValue( "G3J_CODSEG" )
			
			cCriptog:= rc4crypt( cPassWd, cChave, .F. )
			oModel:GetModel( "G3JMASTER" ):SetValue( "G3J_CODSEG", cCriptog )
			oModel:GetModel( "G3JMASTER" ):SetValue( "G3J_NRESU" , cBloco4 )
		EndIf
	Else
		Help( "TUVldTpCart", 1, STR0015, , STR0014, 1, 0 )  // ' Atenção' | 'Digite o tipo do cartão' 	
		lRet:= .f.
	EndIf	
EndIf

If lRet
	cCorp  := IIf( FWFLDGET('G3J_CORP'  ), 't', '' )
	cEvento:= IIf( FWFLDGET('G3J_EVENTO'), 't', '' )
	cLazer := IIf( FWFLDGET('G3J_LAZER' ), 't', '' )

	If Len(cCorp + cEvento + cLazer) = 0
		Help( "TUVldSet", 1, STR0015, , STR0013, 1, 0 )  // ' Atenção' | 'Escolha pelo menos um segmento'
		lRet:= .f.
	EndIf
EndIf

RestArea( aAreaG3J )

Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TUbCarga()

Carrega dados descriptografados na exclusão e na visualização.

@sample 	TURA008()
@return  	.t.                       
@author  	J.L.CAMATTA
@since   	05/03/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Static Function TUbCarga( oModel )

Local oStructG3J:= oModel:GetStruct()
Local aCampos   := oStructG3J:GetFields()
Local nOperation:= oModel:GetOperation()
Local aArea	    := GetArea()
Local nX		:= 0
Local aLoad		:= {}
Local uValor 	:= Nil
Local nRecNo    := G3J->( RecNo() )

Local cPassWd1  := ""
Local cPassWd2  := ""
Local cChave    := G3J->G3J_CODIGO 
Local cCodSeg   := G3J->G3J_CODSEG 
Local cNCard    := G3J->G3J_NCARD

If ( nOperation <> MODEL_OPERATION_INSERT )
	For nX:= 1 To Len( aCampos )
    	If !( aCampos[nX][MODEL_FIELD_VIRTUAL] )
    		uValor:= G3J->&( aCampos[nX][MODEL_FIELD_IDFIELD] )
       		Do Case
       			Case AllTrim( aCampos[nX][3] ) == 'G3J_CODSEG'
       				cPassWd1:= CriaVar( aCampos[nX][MODEL_FIELD_IDFIELD], .F. )
       				cPassWd1:= rc4crypt( cCodSeg, cChave, .f. )
        			aAdd( aLoad, cPassWd1 )
       			Case AllTrim( aCampos[nX][3] ) == 'G3J_NCARD' 
				    cPassWd2:= CriaVar( aCampos[nX][MODEL_FIELD_IDFIELD], .F. )
				    cPassWd2:= rc4crypt( cNCard , cChave, .f. )
         			aAdd( aLoad, cPassWd2 )
         		OtherWise
         		 	aAdd( aLoad, uValor )	
       		EndCase
       	Else
			uValor:= CriaVar( aCampos[nX][MODEL_FIELD_IDFIELD], .F. )
			aAdd( aLoad, uValor )	
        EndIf
	Next

	aDados:= { aLoad, G3J->( Recno() ) }

EndIf

RestArea( aArea )

Return aDados
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} TUA008ExCh()

Não permite gravar um tipo de cartão com o mesmo número.
Chamada validador do campo G3J_NCARD

@sample 	TUA008ExCh()
@return  	.t. ou .f.                       
@author  	J.L.Camatta
@since   	12/03/2015
@version  	12.1.4
/*/
//------------------------------------------------------------------------------------------
Function TUA008ExCh()

Local cAliasQry:= GetNextAlias()
Local aArea    := GetArea()
Local lRet     := .t.
Local cCodigo  := FWFLDGET('G3J_CODIGO')
Local cTipo    := FWFLDGET('G3J_TIPO')
Local cNCard   := FWFLDGET('G3J_NCARD')
Local cNresu   := Right( FWFLDGET('G3J_NCARD'), 4 ) 

If !Empty( cTipo )
	BeginSql Alias cAliasQry
		SELECT G3J_FILIAL, G3J_CODIGO, G3J_TIPO, G3J_NCARD
		FROM %table:G3J% 
		WHERE G3J_FILIAL = %xFilial:G3J% 
		AND G3J_TIPO     = %Exp:cTipo%
		AND RIGHT( G3J_NRESU, 4 ) = %Exp:cNresu%
	  	AND %notDel%
	EndSql
	
	(cAliasQry)->( DbGoTop() )
	
	While !Eof()
		If 	RC4CRYPT( G3J_NCARD, G3J_CODIGO, .F. ) = cNCard
			Help( "TUVldDupCart", 1, STR0015, , STR0012, 1, 0 )  // ' Atenção' | 'Cartão já cadastrado para este tipo'
			lRet:= .f.
			Exit
		EndIf
		DbSkip()
	EndDo	

	(cAliasQry)->( DbCloseArea() )
Else
	Help( "TUVldTpCart", 1, STR0015,, STR0014, 1, 0 )  // ' Atenção' | 'Digite o tipo do cartão'
	lRet:= .f.
EndIf	

RestArea( aArea )
                    
Return lRet