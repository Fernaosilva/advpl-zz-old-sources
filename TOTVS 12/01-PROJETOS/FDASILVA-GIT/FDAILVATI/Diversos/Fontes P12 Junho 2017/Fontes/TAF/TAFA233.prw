#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA233.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA233
Cadastro de incidência tributária da rubrica para a Previdência Social

@author Anderson Costa
@since 14/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA233()
Local   oBrw        :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de incidência tributária da rubrica para a Previdência Social"
oBrw:SetAlias( 'C8T')
oBrw:SetMenuDef( 'TAFA233' )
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
Return XFUNMnuTAF( "TAFA233" )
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
Local oStruC8T  :=  FWFormStruct( 1, 'C8T' )
Local oModel    :=  MPFormModel():New( 'TAFA233' )

oModel:AddFields('MODEL_C8T', /*cOwner*/, oStruC8T)
oModel:GetModel('MODEL_C8T'):SetPrimaryKey({'C8T_FILIAL', 'C8T_ID'})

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
Local   oModel      :=  FWLoadModel( 'TAFA233' )
Local   oStruC8T    :=  FWFormStruct( 2, 'C8T' )
Local   oView       :=  FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8T', oStruC8T, 'MODEL_C8T' )

oView:EnableTitleView( 'VIEW_C8T', STR0001 )    //"Cadastro de incidência tributária da rubrica para a Previdência Social"
oView:CreateHorizontalBox( 'FIELDSC8T', 100 )
oView:SetOwnerView( 'VIEW_C8T', 'FIELDSC8T' )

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
	aAdd( aHeader, "C8T_FILIAL" )
	aAdd( aHeader, "C8T_ID" )
	aAdd( aHeader, "C8T_CODIGO" )
	aAdd( aHeader, "C8T_DESCRI" )
	aAdd( aHeader, "C8T_VALIDA" )

	aAdd( aBody, { "", "000001", "00", "NAO E BASE DE CALCULO", "" } )
	aAdd( aBody, { "", "000002", "11", "BASE DE CALCULO (BC) DO SALARIO DE CONTRIBUIÇAO (SC)MENSAL", "" } )
	aAdd( aBody, { "", "000003", "12", "BASE DE CALCULO DA CONTRIB. PREV. SOBRE 13. SALARIO", "" } )
	aAdd( aBody, { "", "000004", "21", "BASE DE CALCULO DA CONTRIB. PREV. SAL. MATERNIDADE", "" } )
	aAdd( aBody, { "", "000005", "22", "BASE DE CALCULO DA CONTRIB. PREV. SAL. MATERNIDADE - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000006", "23", "BASE DE CALCULO DA CONTRIB. PREV. AUXILIO DOENÇA -REGIME PROPRIO DE PREVIDENCIA SOCIAL", "" } )
	aAdd( aBody, { "", "000007", "24", "BASE DE CALCULO DA CONTRIB. PREV. AUXILIO DOENÇA - 13. SALARIO DOENÇA - REGIME PROPRIO DE PREVIDENCIA SOCIAL", "" } )
	aAdd( aBody, { "", "000008", "31", "CONTRIBUIÇAO DESCONTADA DO SEGURADO - SC MENSAL", "" } )
	aAdd( aBody, { "", "000009", "32", "CONTRIBUCAO DESCONTADA DO SEGURADO - 13. SALARIO", "" } )
	aAdd( aBody, { "", "000010", "34", "CONTRIBUCAO DESCONTADA DO SEGURADO - SEST + SENAT", "" } )
	aAdd( aBody, { "", "000011", "51", "SALARIO-FAMILIA", "" } )
	aAdd( aBody, { "", "000012", "61", "COMPLEMENTO DE SALARIO-MINIMO - REGIME PROPRIO DE PREVIDENCIA SOCIAL", "" } )
	aAdd( aBody, { "", "000013", "91", "INCID. SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC SC MENSAL)", "" } )
	aAdd( aBody, { "", "000014", "92", "INCID. SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC 13. SALARIO)", "" } )
	aAdd( aBody, { "", "000015", "93", "INCID. SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC SAL. MATERNIDADE)", "" } )
	aAdd( aBody, { "", "000016", "94", "INCID. SUSPENSA EM DECORRENCIA DE DECISAO JUDICIAL OU CONSULTA INTERNA RFB (BC SAL. MATERNIDADE 13. SALARIO)", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )