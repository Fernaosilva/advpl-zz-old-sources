#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA229.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA229
Cadastro MVC de Códigos de Motivos de Afastamento 

@author Leandro Prado
@since 09/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA229()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Códigos de Motivos de Afastamento 	
oBrw:SetAlias( 'C8N')
oBrw:SetMenuDef( 'TAFA229' )
oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 09/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA229" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 09/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruC8N := FWFormStruct( 1, 'C8N' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA229' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8N', /*cOwner*/, oStruC8N)
oModel:GetModel( 'MODEL_C8N' ):SetPrimaryKey( { 'C8N_FILIAL' , 'C8N_ID' } )
Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 09/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA229' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8N		:= FWFormStruct( 2, 'C8N' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8N', oStruC8N, 'MODEL_C8N' )

oView:EnableTitleView( 'VIEW_C8N',  STR0001 ) //Códigos de Motivos de Afastamento 

oView:CreateHorizontalBox( 'FIELDSC8N', 100 )

oView:SetOwnerView( 'VIEW_C8N', 'FIELDSC8N' )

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

nVerAtu := 1005.03

If nVerEmp < nVerAtu
	aAdd( aHeader, "C8N_FILIAL" )
	aAdd( aHeader, "C8N_ID" )
	aAdd( aHeader, "C8N_CODIGO" )
	aAdd( aHeader, "C8N_DESCRI" )
	aAdd( aHeader, "C8N_VALIDA" )

	aAdd( aBody, { "", "000001", "01", "ACIDENTE DE TRABALHO", "" } )
	aAdd( aBody, { "", "000002", "02", "NOVO AFASTAMENTO EM DECORRENCIA DO MESMO ACIDENTE DE TRABALHO", "" } )
	aAdd( aBody, { "", "000003", "03", "DOENCA", "" } )
	aAdd( aBody, { "", "000004", "04", "NOVO AFASTAMENTO EM DECORRENCIA DA MESMA DOENCA, DENTRO DE 60 DIAS CONTADOS DA CESSACAO DO AFASTAMENTO ANTERIOR", "" } )
	aAdd( aBody, { "", "000005", "05", "LICENCA PATERNIDADE", "" } )
	aAdd( aBody, { "", "000006", "06", "LICENCA MATERNIDADE (120 DIAS)", "" } )
	aAdd( aBody, { "", "000007", "07", "LICENCA MATERNIDADE -  (A PARTIR DE 120 DIAS ATE 180 DIAS)", "" } )
	aAdd( aBody, { "", "000008", "08", "LICENCA MATERNIDADE DECORRENTE DE ADOCAO OU GUARDA JUDICIAL DE CRIANCA ATE 1 (UM) ANO DE IDADE (120 DIAS)", "" } )
	aAdd( aBody, { "", "000009", "09", "LICENCA MATERNIDADE DECORRENTE DE ADOCAO OU GUARDA JUDICIAL DE CRIANCA A PARTIR DE 1 (UM) ANO ATE 4 (QUATRO) ANOS DE IDADE (60 DIAS)", "" } )
	aAdd( aBody, { "", "000010", "10", "LICENCA MATERNIDADE DECORRENTE DE ADOCAO OU GUARDA JUDICIAL DE CRIANCA A PARTIR DE 4 (QUATRO) ANOS ATE 8 (OITO) ANOS DE IDADE (60 DIAS)", "" } )
	aAdd( aBody, { "", "000011", "11", "ABORTO NAO CRIMINOSO", "" } )
	aAdd( aBody, { "", "000012", "12", "PRESTACAO DE SERVICO MILITAR", "" } )
	aAdd( aBody, { "", "000013", "13", "EXERCICIO DE MANDATO SINDICAL", "" } )
	aAdd( aBody, { "", "000014", "14", "LICENCA SEM VENCIMENTOS", "" } )
	aAdd( aBody, { "", "000015", "15", "EXERCICIO DE MANDATO ELEITORAL", "" } )
	aAdd( aBody, { "", "000016", "16", "PARTICIPACAO DE CURSO OU PROGRAMA DE QUALIFICACAO - ART 476A DA CLT", "" } )
	aAdd( aBody, { "", "000017", "17", "APOSENTADORIA POR INVALIDEZ", "" } )
	aAdd( aBody, { "", "000018", "18", "GOZO DE FERIAS", "" } )
	aAdd( aBody, { "", "000019", "19", "CESSAO DE TRABALHADOR", "" } )
	aAdd( aBody, { "", "000020", "20", "CARCERE", "" } )
	aAdd( aBody, { "", "000021", "99", "OUTROS MOTIVOS DE AFASTAMENTO TEMPORARIO", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )