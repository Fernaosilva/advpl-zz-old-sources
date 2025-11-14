#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA220.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA220
Cadastro MVC de Tipos de Arquivo da e-Social 

@author Leandro Prado
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA220()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Cadastro de Tipos de Arquivo da e-Social 	
oBrw:SetAlias( 'C8E')
oBrw:SetMenuDef( 'TAFA220' )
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
Return XFUNMnuTAF( "TAFA220" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 08/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruC8E := FWFormStruct( 1, 'C8E' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA220' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8E', /*cOwner*/, oStruC8E)
oModel:GetModel( 'MODEL_C8E' ):SetPrimaryKey( { 'C8E_FILIAL' , 'C8E_ID' } )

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
Local oModel		:= FWLoadModel( 'TAFA220' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8E		:= FWFormStruct( 2, 'C8E' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8E', oStruC8E, 'MODEL_C8E' )

oView:EnableTitleView( 'VIEW_C8E',  STR0001 ) //Cadastro de Tipos de Arquivo da e-Social 	

oView:CreateHorizontalBox( 'FIELDSC8E', 100 )

oView:SetOwnerView( 'VIEW_C8E', 'FIELDSC8E' )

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
	aAdd( aHeader, "C8E_FILIAL" )
	aAdd( aHeader, "C8E_ID" )
	aAdd( aHeader, "C8E_CODIGO" )
	aAdd( aHeader, "C8E_DESCRI" )
	aAdd( aHeader, "C8E_VALIDA" )

	aAdd( aBody, { "", "000001", "S-1000", "INFORMACOES DO EMPREGADOR", "" } )
	aAdd( aBody, { "", "000002", "S-1010", "TABELA DE RUBRICAS", "" } )
	aAdd( aBody, { "", "000003", "S-1020", "TABELA DE LOTACOES/DEPARTAMENTOS", "" } )
	aAdd( aBody, { "", "000004", "S-1030", "TABELA DE CARGOS", "" } )
	aAdd( aBody, { "", "000005", "S-1040", "TABELA DE FUNCOES", "" } )
	aAdd( aBody, { "", "000006", "S-1050", "TABELA DE HORARIOS/TURNOS DE TRABALHO", "" } )
	aAdd( aBody, { "", "000007", "S-1060", "TABELA DE ESTABELECIMENTOS/OBRAS", "" } )
	aAdd( aBody, { "", "000008", "S-1070", "TABELA DE PROCESSOS ADMINISTRATIVOS/JUDICIAIS", "" } )
	aAdd( aBody, { "", "000009", "S-1080", "TABELA DE OPERADORES PORTUARIOS", "" } )
	aAdd( aBody, { "", "000010", "S-1100", "ESOCIAL MENSAL – ABERTURA", "" } )
	aAdd( aBody, { "", "000011", "S-1200", "ESOCIAL MENSAL – REMUNERACAO DO TRABALHADOR", "" } )
	aAdd( aBody, { "", "000012", "S-1310", "ESOCIAL MENSAL – OUTRAS INFORMACOES - SERV. TOMADOS (CESSAO DE MAO DE OBRA)", "" } )
	aAdd( aBody, { "", "000013", "S-1320", "ESOCIAL MENSAL – OUTRAS INFORMACOES - SERV. PRESTADOS (CESSAO DE MAO DE OBRA)", "" } )
	aAdd( aBody, { "", "000014", "S-1330", "ESOCIAL MENSAL – OUTRAS INFORMACOES - SERV. TOMADOS DE COOPERATIVA DE TRABALHO", "" } )
	aAdd( aBody, { "", "000015", "S-1340", "ESOCIAL MENSAL – OUTRAS INFORMACOES - SERV. PRESTADOS PELA COOPERATIVA DE TRABALHO", "" } )
	aAdd( aBody, { "", "000016", "S-1350", "ESOCIAL MENSAL – OUTRAS INFORMACOES - AQUISICAO DE PRODUCAO", "" } )
	aAdd( aBody, { "", "000017", "S-1360", "ESOCIAL MENSAL – OUTRAS INFORMACOES - COMERCIALIZACAO DA PRODUCAO", "" } )
	aAdd( aBody, { "", "000018", "S-1370", "ESOCIAL MENSAL – OUTRAS INFORMACOES - REC. RECEBIDOS OU REPASSADOS P/ CLUBE DE FUTEBOL", "" } )
	aAdd( aBody, { "", "000019", "S-1400", "ESOCIAL MENSAL – BASES, RETENCAO, DEDUCOES E E CONTRIBUICOES", "" } )
	aAdd( aBody, { "", "000020", "S-1500", "ESOCIAL MENSAL – RESUMO DA FOLHA E ENCERRAMENTO DAS INFORMACOES", "" } )
	aAdd( aBody, { "", "000021", "S-2100", "EVENTO - CADASTRAMENTO INICIAL DO VINCULO", "" } )
	aAdd( aBody, { "", "000022", "S-2200", "EVENTO - ADMISSAO DE TRABALHADOR", "" } )
	aAdd( aBody, { "", "000023", "S-2220", "EVENTO - ALTERACAO DE DADOS CADASTRAIS DO TRABALHADOR", "" } )
	aAdd( aBody, { "", "000024", "S-2240", "EVENTO - ALTERACAO DE CONTRATO DE TRABALHO", "" } )
	aAdd( aBody, { "", "000025", "S-2260", "EVENTO - COMUNICACAO DE ACIDENTE DE TRABALHO", "" } )
	aAdd( aBody, { "", "000026", "S-2280", "EVENTO - ATESTADO DE SAUDE OCUPACIONAL", "" } )
	aAdd( aBody, { "", "000027", "S-2300", "EVENTO - AVISO DE FERIAS", "" } )
	aAdd( aBody, { "", "000028", "S-2320", "EVENTO - AFASTAMENTO TEMPORARIO", "" } )
	aAdd( aBody, { "", "000029", "S-2325", "EVENTO - ALTERACAO DE MOTIVO DE AFASTAMENTO", "" } )
	aAdd( aBody, { "", "000030", "S-2330", "EVENTO - RETORNO DE AFASTAMENTO TEMPORARIO", "" } )
	aAdd( aBody, { "", "000031", "S-2340", "EVENTO - ESTABILIDADE – INICIO", "" } )
	aAdd( aBody, { "", "000032", "S-2345", "EVENTO - ESTABILIDADE – TERMINO", "" } )
	aAdd( aBody, { "", "000033", "S-2360", "EVENTO - CONDICAO DIFERENCIADA DE TRABALHO - INICIO", "" } )
	aAdd( aBody, { "", "000034", "S-2365", "EVENTO - CONDICAO DIFERENCIADA DE TRABALHO - TERMINO", "" } )
	aAdd( aBody, { "", "000035", "S-2400", "EVENTO - AVISO PREVIO", "" } )
	aAdd( aBody, { "", "000036", "S-2405", "EVENTO - CANCELAMENTO DE AVISO PREVIO", "" } )
	aAdd( aBody, { "", "000037", "S-2420", "EVENTO - ATIVIDADES DESEMPENHADAS PELO TRABALHADOR", "" } )
	aAdd( aBody, { "", "000038", "S-2440", "EVENTO - COMUNICACAO DE FATO RELEVANTE", "" } )
	aAdd( aBody, { "", "000039", "S-2600", "EVENTO - TRABALHADOR SEM VINCULO DE EMPREGO - INICIO", "" } )
	aAdd( aBody, { "", "000040", "S-2620", "EVENTO - TRABALHADOR SEM VINCULO DE EMPREGO - ALT. CONTRATUAL", "" } )
	aAdd( aBody, { "", "000041", "S-2680", "EVENTO - TRABALHADOR SEM VINCULO DE EMPREGO - DESLIGAMENTO", "" } )
	aAdd( aBody, { "", "000042", "S-2800", "EVENTO – DESLIGAMENTO", "" } )
	aAdd( aBody, { "", "000043", "S-2820", "EVENTO - REINTEGRACAO", "" } )
	aAdd( aBody, { "", "000044", "S-2900", "EVENTO - EXCLUSAO DE EVENTO ENVIADO INDEVIDAMENTE", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )