#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA234.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA234
Código de incidência tributária da rubrica para o IRRF

@author Anderson Costa
@since 14/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA234()
Local   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Código de incidência tributária da rubrica para o IRRF"
oBrw:SetAlias( 'C8U')
oBrw:SetMenuDef( 'TAFA234' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 14/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA234" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 14/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8U  :=  FWFormStruct( 1, 'C8U' )
Local oModel    :=  MPFormModel():New( 'TAFA234' )

oModel:AddFields('MODEL_C8U', /*cOwner*/, oStruC8U)
oModel:GetModel('MODEL_C8U'):SetPrimaryKey({'C8U_FILIAL', 'C8U_ID'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 14/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local   oModel      :=  FWLoadModel( 'TAFA234' )
Local   oStruC8U    :=  FWFormStruct( 2, 'C8U' )
Local   oView       :=  FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8U', oStruC8U, 'MODEL_C8U' )

oView:EnableTitleView( 'VIEW_C8U', STR0001 )    //"Código de incidência tributária da rubrica para o IRRF"
oView:CreateHorizontalBox( 'FIELDSC8U', 100 )
oView:SetOwnerView( 'VIEW_C8U', 'FIELDSC8U' )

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

nVerAtu := 1005

If nVerEmp < nVerAtu
	aAdd( aHeader, "C8U_FILIAL" )
	aAdd( aHeader, "C8U_ID" )
	aAdd( aHeader, "C8U_CODIGO" )
	aAdd( aHeader, "C8U_DESCRI" )
	aAdd( aHeader, "C8U_VALIDA" )

	aAdd( aBody, { "", "000001", "00", "NAO E BASE DE CALCULO (BC)", "" } )
	aAdd( aBody, { "", "000002", "11", "BASE DE CALCULO DO IRRF - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000003", "12", "BASE DE CALCULO DO IRRF - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000004", "13", "BASE DE CALCULO DO IRRF - FERIAS", "" } )
	aAdd( aBody, { "", "000005", "14", "VALOR DO IRRF - PLR", "" } )
	aAdd( aBody, { "", "000006", "15", "BASE DE CALCULO DO IRRF - RENDIMENTOS RECEBIDOS ACUMULADAMENTE - RRA", "" } )
	aAdd( aBody, { "", "000007", "31", "VALOR DO IRRF - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000008", "32", "VALOR DO IRRF - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000009", "33", "VALOR DO IRRF - FERIAS", "" } )
	aAdd( aBody, { "", "000010", "34", "VALOR DO IRRF - PLR", "" } )
	aAdd( aBody, { "", "000011", "35", "VALOR DO IRRF - RRA", "" } )
	aAdd( aBody, { "", "000012", "41", "PREVIDENCIA SOCIAL OFICIAL - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000013", "42", "PREVIDENCIA SOCIAL OFICIAL - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000014", "43", "PREVIDENCIA SOCIAL OFICIAL - FERIAS", "" } )
	aAdd( aBody, { "", "000015", "44", "PREVIDENCIA SOCIAL OFICIAL - RRA", "" } )
	aAdd( aBody, { "", "000016", "46", "PREVIDENCIA PRIVADA - SALARIO MENSAL", "" } )
	aAdd( aBody, { "", "000017", "47", "PREVIDENCIA PRIVADA - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000018", "51", "PENSAO ALIMENTICIA - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000019", "52", "PENSAO ALIMENTICIA - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000020", "53", "PENSAO ALIMENTICIA - FERIAS", "" } )
	aAdd( aBody, { "", "000021", "54", "PENSAO ALIMENTICIA - RRA", "" } )
	aAdd( aBody, { "", "000022", "56", "DEPENDENTE - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000023", "57", "DEPENDENTE - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000024", "58", "DEPENDENTE - FERIAS", "" } )
	aAdd( aBody, { "", "000025", "61", "FUNDO DE APOSENTADORIA PROGRAMADA INDIVIDUAL - FAPI - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000026", "62", "FUNDO DE APOSENTADORIA PROGRAMADA INDIVIDUAL - FAPI - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000027", "63", "FUNDAÇAO DE PREVIDENCIA COMPLEMENTAR DO SERVIDOR PUBLICO FEDERAL - FUNPRESP - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000028", "64", "FUNDAÇAO DE PREVIDENCIA COMPLEMENTAR DO SERVIDOR PUBLICO FEDERAL - FUNPRESP - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000029", "71", "PARCELA ISENTA 65 ANOS - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000030", "72", "PARCELA ISENTA 65 ANOS - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000031", "73", "DIARIA E AJUDA DE CUSTO", "" } )
	aAdd( aBody, { "", "000032", "74", "INDENIZAÇAO E RESCISAO DE CONTRATO, INCLUSIVE A TITULO DE PDV", "" } )
	aAdd( aBody, { "", "000033", "75", "ABONO PECUNIARIO", "" } )
	aAdd( aBody, { "", "000034", "76", "PENSAO, APOSENTADORIA OU REFORMA POR MOLESTIA GRAVE OU ACIDENTE EM SERVIÇO - REMUNERAÇAO MENSAL", "" } )
	aAdd( aBody, { "", "000035", "77", "PENSAO, APOSENTADORIA OU REFORMA POR MOLESTIA GRAVE OU ACIDENTE EM SERVIÇO - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000036", "78", "VALORES PAGOS A TITULAR OU SOCIO DE MICROEMPRESA OU EMPRESA DE PEQUENO PORTE, EXCETO PRO-LABORE E ALUGUEIS", "" } )
	aAdd( aBody, { "", "000037", "79", "OUTROS (O NOME DA RUBRICA DEVE SER CLARO PARA IDENTIFICAÇAO)", "" } )
	aAdd( aBody, { "", "000038", "81", "DEPOSITO JUDICIAL", "" } )
	aAdd( aBody, { "", "000039", "82", "COMPENSAÇAO JUDICIAL DO ANO CALENDARIO", "" } )
	aAdd( aBody, { "", "000040", "83", "COMPENSAÇAO JUDICIAL DE ANOS ANTERIORES", "" } )
	aAdd( aBody, { "", "000041", "91", "INCIDENCIA SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC IRRF REMUNERAÇAO MENSAL)", "" } )
	aAdd( aBody, { "", "000042", "92", "INCIDENCIA SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC IRRF 13. SALARIO)", "" } )
	aAdd( aBody, { "", "000043", "93", "INCIDENCIA SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC IRRF FERIAS)", "" } )
	aAdd( aBody, { "", "000044", "94", "INCIDENCIA SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC IRRF PLR)", "" } )
	aAdd( aBody, { "", "000045", "95", "INCIDENCIA SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC IRRF RRA)", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )