#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA221.CH'
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA221
Cadastro MVC de Tipos de Lotação

@author Leandro Prado
@since 09/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA221()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Tipos de Lotação
oBrw:SetAlias( 'C8F')
oBrw:SetMenuDef( 'TAFA221' )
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
Return XFUNMnuTAF( "TAFA221" )                                                                          

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 09/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruC8F := FWFormStruct( 1, 'C8F' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA221' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C8F', /*cOwner*/, oStruC8F)
oModel:GetModel( 'MODEL_C8F' ):SetPrimaryKey( { 'C8F_FILIAL' , 'C8F_ID' } )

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
Local oModel		:= FWLoadModel( 'TAFA221' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC8F		:= FWFormStruct( 2, 'C8F' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C8F', oStruC8F, 'MODEL_C8F' )

oView:EnableTitleView( 'VIEW_C8F',  STR0001 ) //Tipos de Lotação

oView:CreateHorizontalBox( 'FIELDSC8F', 100 )

oView:SetOwnerView( 'VIEW_C8F', 'FIELDSC8F' )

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
	aAdd( aHeader, "C8F_FILIAL" )
	aAdd( aHeader, "C8F_ID" )
	aAdd( aHeader, "C8F_CODIGO" )
	aAdd( aHeader, "C8F_DESCRI" )
	aAdd( aHeader, "C8F_VALIDA" )

	aAdd( aBody, { "", "000001", "01", "SETOR, DEPARTAMENTO, ETC. DE QUALQUER ESTABELECIMENTO DO CONTRIBUINTE (MATRIZ OU FILIAL), INCLUSIVE ADMINISTRACAO, NO CASO DE COOPERATIVA DE TRABALHO, E DEPENDENCIAS DO PROPRIO TRABALHADOR (TRABALHO REMOTO).", "" } )
	aAdd( aBody, { "", "000002", "02", "OBRA PROPRIA - PESSOA JURIDICA.", "" } )
	aAdd( aBody, { "", "000003", "03", "OBRA DE CONSTRUCAO CIVIL (EMPREITADA PARCIAL OU SUBEMPREITADA)", "" } )
	aAdd( aBody, { "", "000004", "04", "TOMADOR DE SERVICO - CESSAO DE MAO DE OBRA, INCLUSIVE CONTRATANTE DE COOPERATIVA DE TRABALHO (PJ)", "" } )
	aAdd( aBody, { "", "000005", "05", "TOMADOR DE SERVICO - TRABALHO TEMPORARIO - SUBSTITUICAO DE PESSOAL;", "" } )
	aAdd( aBody, { "", "000006", "06", "TOMADOR DE SERVICO - TRABALHO TEMPORARIO - SERVICOS EXTRAORDINARIOS;", "" } )
	aAdd( aBody, { "", "000007", "07", "PRESTACAO DE SERVICO A PESSAS FISICAS POR COOPERADOS POR INTERMEDIO DE COOPERATIVA DE TRABALHO", "" } )
	aAdd( aBody, { "", "000008", "08", "OPERADOR PORTUARIO", "" } )
	aAdd( aBody, { "", "000009", "09", "EMPRESA CONTRATANTE DE AVULSOS NAO PORTUARIOS POR INTERMEDIO DO SINDICATO;", "" } )
	aAdd( aBody, { "", "000010", "10", "EMBARCACAO INSCRITA NO REGISTRO ESPECIAL BRASILEIRO (REB);", "" } )
	aAdd( aBody, { "", "000011", "11", "SETOR, DEPTO, ETC. DE QUALQUER ESTABELECIMENTO DO CONTRIBUINTE (MATRIZ OU FILIAL) QUE POSSUA CODIGO DE  FPAS/TERCEIROS DIFERENTE DO FPAS/TERCEROS PRINCIPAL DO ESTABELECIMENTO (INDICADO NA TABELA DE ESTABELECIMENTO", "" } )
	aAdd( aBody, { "", "000012", "21", "ESCRITORIO, CONSULTORIO, ETC. -  PESSOA FISICA;", "" } )
	aAdd( aBody, { "", "000013", "22", "OBRA PROPRIA - PESSOA FISICA;", "" } )
	aAdd( aBody, { "", "000014", "23", "ESTABELECIMENTO RURAL – PESSOA FISICA;", "" } )
	aAdd( aBody, { "", "000015", "24", "RESIDENCIA/OUTROS DO EMPREGADOR DOMESTICO", "" } )
	aAdd( aBody, { "", "000016", "90", "LOTACAO FORA DO PAIS.", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )