#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA230.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA230
Cadastro de Motivos de Desligamento

@author Anderson Costa
@since 09/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA230()
Local   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de Motivos de Desligamento"
oBrw:SetAlias( 'C8O')
oBrw:SetMenuDef( 'TAFA230' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 09/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA230" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 09/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8O  :=  FWFormStruct( 1, 'C8O' )
Local oModel    :=  MPFormModel():New( 'TAFA230' )

oModel:AddFields('MODEL_C8O', /*cOwner*/, oStruC8O)
oModel:GetModel('MODEL_C8O'):SetPrimaryKey({'C8O_FILIAL', 'C8O_ID'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 09/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local   oModel      :=  FWLoadModel( 'TAFA230' )
Local   oStruC8O    :=  FWFormStruct( 2, 'C8O' )
Local   oView       :=  FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8O', oStruC8O, 'MODEL_C8O' )

oView:EnableTitleView( 'VIEW_C8O', STR0001 )    //"Cadastro de Motivos de Desligamento"
oView:CreateHorizontalBox( 'FIELDSC8O', 100 )
oView:SetOwnerView( 'VIEW_C8O', 'FIELDSC8O' )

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
	aAdd( aHeader, "C8O_FILIAL" )
	aAdd( aHeader, "C8O_ID" )
	aAdd( aHeader, "C8O_CODIGO" )
	aAdd( aHeader, "C8O_DESCRI" )
	aAdd( aHeader, "C8O_VALIDA" )

	aAdd( aBody, { "", "000001", "01", "RESCISAO COM JUSTA CAUSA, POR INICIATIVA DO EMPREGADOR", "" } )
	aAdd( aBody, { "", "000002", "02", "RESCISAO SEM JUSTA CAUSA, POR INICIATIVA DO EMPREGADOR, INCLUSIVE RESCISAO INDIRETA", "" } )
	aAdd( aBody, { "", "000003", "03", "RESCISAO ANTECIPADA DO CONTRATO A TERMO", "" } )
	aAdd( aBody, { "", "000004", "04", "RESCISAO POR CULPA RECIPROCA OU FORCA MAIOR", "" } )
	aAdd( aBody, { "", "000005", "05", "RESCISAO POR TERMINO DO CONTRATO A TERMO", "" } )
	aAdd( aBody, { "", "000006", "06", "RESCISAO SEM JUSTA CAUSA DO CONTRATO DE TRABALHO DO EMPREGADO DOMESTICO, POR INICIATIVA DO EMPREGADOR", "" } )
	aAdd( aBody, { "", "000007", "07", "RESCISAO DO CONTRATO DE TRABALHO POR INICIATIVA DO EMPREGADO", "" } )
	aAdd( aBody, { "", "000008", "08", "RESCISAO A PEDIDO DO EMPREGADO OU POR INICIATIVA DO EMPREGADOR, COM JUSTA CAUSA, NO CASO DE EMPREGADO NAO OPTANTE, COM MENOS DE UM ANO DE SERVICO", "" } )
	aAdd( aBody, { "", "000009", "09", "RESCISAO DO CONTRATO DE TRABALHO POR MORTE DO EMPREGADO", "" } )
	aAdd( aBody, { "", "000010", "10", "RESCISAO DO CONTRATO DE TRABALHO POR MORTE DO EMPREGADO POR ACIDENTE DO TRABALHO", "" } )
	aAdd( aBody, { "", "000011", "11", "TRANSFERENCIA DE EMPREGADO PARA OUTRA EMPRESA DO MESMO GRUPO EMPRESARIAL QUE TENHA ASSUMIDO OS ENCARGOS TRABALHISTAS, SEM QUE TENHA HAVIDO RESCISAO DE CONTRATO DE TRABALHO", "" } )
	aAdd( aBody, { "", "000012", "12", "TRANSFERENCIA DE EMPREGADO PARA OUTRA EMPRESA QUE TENHA ASSUMIDO OS ENCARGOS TRABALHISTAS POR MOTIVO DE SUCESSAO, SEM QUE TENHA HAVIDO RESCISAO DE CONTRATO DE TRABALHO", "" } )
	aAdd( aBody, { "", "000013", "13", "RESCISAO POR ENCERRAMENTO DA EMPRESA, DE SEUS ESTABELECIMENTOS OU SUPRESSAO DE PARTE DE SUAS ATIVIDADES", "" } )
	aAdd( aBody, { "", "000014", "14", "RESCISAO POR TERMINO DA CESSAO", "" } )
	aAdd( aBody, { "", "000015", "15", "DECLARACAO DE NULIDADE DO CONTRATO DE TRABALHO POR INFRINGENCIA AO INCISO II DO ART. 37 DA CONSTITUICAO FEDERAL, QUANDO MANTIDO O DIREITO AO SALARIO", "" } )
	aAdd( aBody, { "", "000016", "16", "REFORMA DE MILITAR PARA RESERVA", "" } )
	aAdd( aBody, { "", "000017", "17", "RESCISAO INDIRETA DO CONTRATO DE TRABALHO, RECONHECIDA PELA JUSTICA DO TRABALHO", "" } )
	aAdd( aBody, { "", "000018", "99", "OUTROS MOTIVOS DE RESCISAO DO CONTRATO DE TRABALHO", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )