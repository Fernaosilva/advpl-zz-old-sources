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
Local oBrw	as object

oBrw := FWmBrowse():New()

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
Local oStruC8E as object
Local oModel   as object

oStruC8E := FWFormStruct( 1, 'C8E' )// Cria a estrutura a ser usada no Modelo de Dados
oModel   := MPFormModel():New('TAFA220' )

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
Local oModel		as object
Local oStruC8E		as object
Local oView			as object

oModel		:= FWLoadModel( 'TAFA220' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
oStruC8E	:= FWFormStruct( 2, 'C8E' )// Cria a estrutura a ser usada na View
oView		:= FWFormView():New()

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

Local aHeader	as array
Local aBody		as array
Local aRet		as array

aHeader	:=	{}
aBody	:=	{}
aRet	:=	{}

nVerAtu := 1022.01

If (nVerEmp < nVerAtu) .AND. TafAtualizado(.F.)
	aAdd( aHeader, "C8E_FILIAL" )
	aAdd( aHeader, "C8E_ID" )
	aAdd( aHeader, "C8E_CODIGO" )
	aAdd( aHeader, "C8E_DESCRI" )
	aAdd( aHeader, "C8E_VALIDA" )

	aAdd( aBody, { "", "000001", "S-1000", "INFORMACOES DO EMPREGADOR/CONTRIBUINTE/ÓRGÃO PÚBLICO", "" } )
	aAdd( aBody, { "", "000002", "S-1005", "TABELA DE ESTABELECIMENTOS, OBRAS DE CONSTRUÇÃO CIVIL OU UNIDADES DE ÓRGÃO PÚBLICOS", "" } )
	aAdd( aBody, { "", "000003", "S-1010", "TABELA DE RUBRICAS", "" } )
	aAdd( aBody, { "", "000004", "S-1020", "TABELA DE LOTACOES TRIBUTARIAS", "" } )
	aAdd( aBody, { "", "000005", "S-1030", "TABELA DE CARGOS/EMPREGOS PUBLICOS", "" } )
	aAdd( aBody, { "", "000006", "S-1040", "TABELA DE FUNCOES/CARGOS EM COMISSAO", "" } )
	aAdd( aBody, { "", "000007", "S-1050", "TABELA DE HORARIOS/TURNOS DE TRABALHO", "" } )
	aAdd( aBody, { "", "000008", "S-1060", "TABELA DE AMBIENTES DE TRABALHO", "" } )
	aAdd( aBody, { "", "000009", "S-1070", "TABELA DE PROCESSOS ADMINISTRATIVOS/JUDICIAIS", "" } )
	aAdd( aBody, { "", "000010", "S-1080", "TABELA DE OPERADORES PORTUARIOS", "" } )
	aAdd( aBody, { "", "000011", "S-1200", "MENSAL - REMUNERACAO DO TRABALHADOR VINCULADO AO REGIME GERAL DE PREVIDÊNCIA SOCIAL - RGPS", "" } )
	aAdd( aBody, { "", "000012", "S-1210", "MENSAL - PAGAMENTOS DE RENDIMENTOS DO TRABALHO", "" } )
	aAdd( aBody, { "", "000013", "S-1250", "MENSAL - AQUISICAO DE PRODUCAO RURAL", "" } )
	aAdd( aBody, { "", "000014", "S-1260", "MENSAL - COMERCIALIZACAO DA PRODUCAO RURAL PESSOA FISICA", "" } )
	aAdd( aBody, { "", "000015", "S-1270", "MENSAL - CONTRATACAO DE TRABALHADORES AVULSOS NAO PORTUARIOS", "" } )
	aAdd( aBody, { "", "000016", "S-1280", "MENSAL - INFORMACOES COMPLEMENTARES AOS EVENTOS PERIODICOS", "" } )
	aAdd( aBody, { "", "000017", "S-1298", "MENSAL - REABERTURA DOS EVENTOS PERIODICOS", "" } )
	aAdd( aBody, { "", "000018", "S-1299", "MENSAL - FECHAMENTO DOS EVENTOS PERIODICOS", "" } )
	aAdd( aBody, { "", "000020", "S-1300", "MENSAL - CONTRIBUICAO SINDICAL PATRONAL", "" } )	
	aAdd( aBody, { "", "000021", "S-2100", "EVENTO - CADASTRAMENTO INICIAL DO VINCULO", "20170707" } )
	aAdd( aBody, { "", "000022", "S-2190", "EVENTO - ADMISSAO DE TRABALHADOR - REGISTRO PRELIMINAR", "" } )
	aAdd( aBody, { "", "000023", "S-2200", "EVENTO - ADMISSAO DE TRABALHADOR/INGRESSO DE TRABALHADOR", "" } )
	aAdd( aBody, { "", "000024", "S-2205", "EVENTO - ALTERACAO DE DADOS CADASTRAIS DO TRABALHADOR", "" } )
	aAdd( aBody, { "", "000025", "S-2206", "EVENTO - ALTERACAO DE CONTRATO DE TRABALHO", "" } )
	aAdd( aBody, { "", "000026", "S-2210", "EVENTO - COMUNICACAO DE ACIDENTE DE TRABALHO", "" } )
	aAdd( aBody, { "", "000027", "S-2220", "EVENTO - MONITORAMENTO DA SAUDE DO TRABALHADOR", "" } )
	aAdd( aBody, { "", "000028", "S-2230", "EVENTO - AFASTAMENTO TEMPORARIO", "" } )
	aAdd( aBody, { "", "000029", "S-2240", "EVENTO - CONDICOES AMBIENTAIS DO TRABALHO - FATORES DE RISCO", "" } )	
	aAdd( aBody, { "", "000030", "S-2241", "EVENTO - INSALUBRIDADE, PERICULOSIDADE E APOSENTADORIA ESPECIAL", "" } )	
	aAdd( aBody, { "", "000031", "S-2250", "EVENTO - AVISO PREVIO", "" } )	
	aAdd( aBody, { "", "000032", "S-2298", "EVENTO - REINTEGRACAO", "" } )	
	aAdd( aBody, { "", "000033", "S-2299", "EVENTO - DESLIGAMENTO", "" } )	
	aAdd( aBody, { "", "000034", "S-2300", "EVENTO - TRABALHADOR SEM VINCULO DE EMPREGADO/ESTATUTÁRIO - INICIO", "" } )	
	aAdd( aBody, { "", "000035", "S-2306", "EVENTO - TRABALHADOR SEM VINCULO DE EMPREGADO/ESTATUTÁRIO - ALT. CONTRATUAL", "" } )	
	aAdd( aBody, { "", "000036", "S-2399", "EVENTO - TRABALHADOR SEM VINCULO DE EMPREGADO/ESTATUTÁRIO - TERMINO", "" } )	
	aAdd( aBody, { "", "000037", "S-3000", "EVENTO - EXCLUSAO DE EVENTOS", "" } )
	aAdd( aBody, { "", "000038", "S-4000", "TOTALIZADOR - SOLICITACAO DE TOTALIZACAO DE BASES E CONTRIBUICOES", "20170707" } )
	aAdd( aBody, { "", "000039", "S-5001", "TOTALIZADOR - INFORMACOES DAS CONTRIBUICOES SOCIAIS POR TRABALHADOR", "" } )
	aAdd( aBody, { "", "000040", "S-5002", "TOTALIZADOR - IMPOSTO DE RENDA RETIDO NA FONTE POR TRABALHADOR", "" } )
	aAdd( aBody, { "", "000041", "S-5011", "TOTALIZADOR - INFORMACOES DAS CONTRIBUICOES SOCIAIS CONSOLIDADAS POR CONTRIBUINTE", "" } )
	aAdd( aBody, { "", "000042", "S-5012", "TOTALIZADOR - INFORMACOES DO IRRF CONSOLIDADAS POR CONTRIBUINTE", "" } )
	aAdd( aBody, { "", "000043", "S-1035", "TABELA DE CARREIRAS PÚBLICAS", "" } )
	aAdd( aBody, { "", "000044", "S-1202", "MENSAL - REMUNERAÇÃO DO TRABALHADOR VINCULADO AO REGIME PRÓPRIO DE PREVIDÊNCIA SOCIAL - RPPS", "" } )
	aAdd( aBody, { "", "000045", "S-1207", "MENSAL - BENEFÍCIOS PREVIDENCIÁRIOS - RPPS", "" } )
	aAdd( aBody, { "", "000046", "S-2400", "EVENTO - CADASTRO DE BENEFICIOS PREVIDENCIÁRIOS - RPPS", "" } )
	aAdd( aBody, { "", "000047", "S-1295", "EVENTO - SOLICITAÇÃO DE TOTALIZAÇÃO PARA PAGAMENTO EM CONTINGÊNCIA", "" } )
	aAdd( aBody, { "", "000048", "S-2260", "EVENTO - CONVOCAÇÃO PARA TRABALHO INTERMITENTE", "" } )
	
	aAdd( aRet, { aHeader, aBody } )

EndIf

Return( aRet )
