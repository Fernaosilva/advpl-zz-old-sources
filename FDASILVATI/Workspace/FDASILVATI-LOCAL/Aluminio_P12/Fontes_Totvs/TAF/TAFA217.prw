#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA217.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA217
Cadastro MVC de Classificação de Serviços Sujeitos a Retenção de Contribuição Previdênciária

@author Leandro Prado
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA217()

Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Cadastro de Classificação de Serviços Sujeitos a Retenção de Contribuição Previdênciária	
oBrw:SetAlias( 'C8C')
oBrw:SetMenuDef( 'TAFA217' )
oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Return XFUNMnuTAF( "TAFA217" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruC8C	:= FWFormStruct( 1, 'C8C' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel 		:= MPFormModel():New('TAFA217' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8C', /*cOwner*/, oStruC8C)
oModel:GetModel( 'MODEL_C8C' ):SetPrimaryKey( { 'C8C_FILIAL' , 'C8C_ID' } )


Return oModel             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= FWLoadModel( 'TAFA217' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8C	:= FWFormStruct( 2, 'C8C' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8C', oStruC8C, 'MODEL_C8C' )
oView:EnableTitleView( 'VIEW_C8C',  STR0001 ) //Cadastro de Classificação de Serviços Sujeitos a Retenção de Contribuição Previdênciária	
oView:CreateHorizontalBox( 'FIELDSC8C', 100 )

oView:SetOwnerView( 'VIEW_C8C', 'FIELDSC8C' )


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} FAtuCont

Rotina para carga e atualização da tabela autocontida.

@Param		nVerEmp	-	Versão corrente na empresa
			nVerAtu	-	Versão atual ( passado como referência )

@Return	aRet		-	Array com estrutura de campos e conteúdo da tabela

@Author	Felipe de Carvalho Seolin
@Since		24/11/2015
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function FAtuCont( nVerEmp, nVerAtu )

Local aHeader	:=	{}
Local aBody	:=	{}
Local aRet		:=	{}

nVerAtu := 1010

If nVerEmp < nVerAtu

	aAdd( aHeader, "C8C_FILIAL" )
	aAdd( aHeader, "C8C_ID" )
	aAdd( aHeader, "C8C_CODIGO" )
	aAdd( aHeader, "C8C_DESCRI" )
	aAdd( aHeader, "C8C_VALIDA" )

	aAdd( aBody, { "", "000001", "01", "LIMPEZA, CONSERVACAO OU ZELADORIA", "" } )
	aAdd( aBody, { "", "000002", "02", "VIGILANCIA OU SEGURANCA", "" } )
	aAdd( aBody, { "", "000003", "03", "CONSTRUCAO CIVIL", "" } )
	aAdd( aBody, { "", "000004", "04", "SERVICOS DE NATUREZA RURAL", "" } )
	aAdd( aBody, { "", "000005", "05", "DIGITACAO", "" } )
	aAdd( aBody, { "", "000006", "06", "PREPARACAO DE DADOS PARA PROCESSAMENTO", "" } )
	aAdd( aBody, { "", "000007", "07", "ACABAMENTO", "" } )
	aAdd( aBody, { "", "000008", "08", "EMBALAGEM", "" } )
	aAdd( aBody, { "", "000009", "09", "ACONDICIONAMENTO", "" } )
	aAdd( aBody, { "", "000010", "10", "COBRANCA", "" } )
	aAdd( aBody, { "", "000011", "11", "COLETA OU RECICLAGEM DE LIXO OU DE RESIDUOS", "" } )
	aAdd( aBody, { "", "000012", "12", "COPA", "" } )
	aAdd( aBody, { "", "000013", "13", "HOTELARIA", "" } )
	aAdd( aBody, { "", "000014", "14", "CORTE OU LIGACAO DE SERVICOS PUBLICOS", "" } )
	aAdd( aBody, { "", "000015", "15", "DISTRIBUICAO", "" } )
	aAdd( aBody, { "", "000016", "16", "TREINAMENTO E ENSINO", "" } )
	aAdd( aBody, { "", "000017", "17", "ENTREGA DE CONTAS E DE DOCUMENTOS", "" } )
	aAdd( aBody, { "", "000018", "18", "LIGACAO DE MEDIDORES", "" } )
	aAdd( aBody, { "", "000019", "19", "LEITURA DE MEDIDORES", "" } )
	aAdd( aBody, { "", "000020", "20", "MANUTENCAO DE INSTALACOES, DE MAQUINAS OU DE EQUIPAMENTOS", "" } )
	aAdd( aBody, { "", "000021", "21", "MONTAGEM", "" } )
	aAdd( aBody, { "", "000022", "22", "OPERACAO DE MAQUINAS, DE EQUIPAMENTOS E DE VEICULOS", "" } )
	aAdd( aBody, { "", "000023", "23", "OPERACAO DE PEDAGIO OU DE TERMINAL DE TRANSPORTE", "" } )
	aAdd( aBody, { "", "000024", "24", "OPERACAO DE TRANSPORTE DE PASSAGEIROS", "" } )
	aAdd( aBody, { "", "000025", "25", "PORTARIA, RECEPCAO OU ASCENSORISTA", "" } )
	aAdd( aBody, { "", "000026", "26", "RECEPCAO, TRIAGEM OU MOVIMENTACAO DE MATERIAIS", "" } )
	
/*	Itens retirados na 1º versão da Reinf
	aAdd( aBody, { "", "000027", "27", "PROMOCAO DE VENDAS OU DE EVENTOS", "" } )
	aAdd( aBody, { "", "000028", "28", "SECRETARIA E EXPEDIENTE", "" } )
	aAdd( aBody, { "", "000029", "29", "SAUDE", "" } )
	aAdd( aBody, { "", "000030", "30", "TELEFONIA OU TELEMARKETING", "" } ) */

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )