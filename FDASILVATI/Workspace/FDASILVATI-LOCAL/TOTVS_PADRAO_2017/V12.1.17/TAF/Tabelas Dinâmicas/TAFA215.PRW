#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA215.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA001
Cadastro MVC dos Códigos e AlIquotas de Fpas/Terceiros

@author Rodrigo Aguilar
@since 06/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA215()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 )	//Cadastro de Códigos e Alíquotas de Fpas/Terceiros
oBrw:SetAlias( 'C8A' )
oBrw:SetMenuDef( 'TAFA215' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Rodrigo Aguilar
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA215" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@author Rodrigo Aguilar
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8A 	:= 	FWFormStruct( 1, 'C8A' )
Local oModel 	:= 	MPFormModel():New( 'TAFA215' )

oModel:AddFields('MODEL_C8A', /*cOwner*/, oStruC8A)
oModel:GetModel('MODEL_C8A'):SetPrimaryKey({'C8A_FILIAL','C8A_ID'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Rodrigo Aguilar
@since 06/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA215' )
Local 	oStruC8A 	:= 	FWFormStruct( 2, 'C8A' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8A', oStruC8A, 'MODEL_C8A' )

oView:EnableTitleView( 'VIEW_C8A', STR0001 )	//Cadastro de Códigos e Alíquotas de Fpas/Terceiros
oView:CreateHorizontalBox( 'FIELDSC8A', 100 )
oView:SetOwnerView( 'VIEW_C8A', 'FIELDSC8A' )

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

nVerAtu := 1022.01

If nVerEmp < nVerAtu
	aAdd( aHeader, "C8A_FILIAL" )
	aAdd( aHeader, "C8A_ID" )
	aAdd( aHeader, "C8A_CDFPAS" )
	aAdd( aHeader, "C8A_SITCTB" )
	aAdd( aHeader, "C8A_CODTER" )
	aAdd( aHeader, "C8A_ALIQ" )
	aAdd( aHeader, "C8A_VALIDA" )

	aAdd( aBody, { "", "000001", "507", "Com convenio Sal. Educ. + SENAI + SESI", "0066", "0.8", "" } )
	aAdd( aBody, { "", "000002", "507", "Com convenio SESI + SENAI", "0067", "3.3", "" } )
	aAdd( aBody, { "", "000003", "507", "Com convenio Sal. Educ. + SESI", "0070", "1.8", "" } )
	aAdd( aBody, { "", "000004", "507", "Com convenio SESI", "0071", "4.3", "" } )
	aAdd( aBody, { "", "000005", "507", "Com convenio Sal. Educ. + SENAI", "0074", "2.3", "" } )
	aAdd( aBody, { "", "000006", "507", "Com convenio SENAI", "0075", "4.8", "" } )
	aAdd( aBody, { "", "000007", "507", "Com convenio Sal. Educacao", "0078", "3.3", "" } )
	aAdd( aBody, { "", "000008", "507", "Sem convenio", "0079", "5.8", "" } )
	aAdd( aBody, { "", "000009", "507", "Com convenio Sal. Educacao (SESCOOP)", "4162", "3.3", "" } )
	aAdd( aBody, { "", "000010", "507", "Sem convenio Sal. Educacao (SESCOOP)", "4163", "5.8", "" } )
	aAdd( aBody, { "", "000011", "663", "Com convenio Sal. Educ. + SENAI + SESI", "0066", "0.8", "" } )
	aAdd( aBody, { "", "000012", "663", "Com convenio SESI + SENAI", "0067", "3.3", "" } )
	aAdd( aBody, { "", "000013", "663", "Com convenio Sal. Educ. + SESI", "0070", "1.8", "" } )
	aAdd( aBody, { "", "000014", "663", "Com convenio SESI", "0071", "4.3", "" } )
	aAdd( aBody, { "", "000015", "663", "Com convenio Sal. Educ. + SENAI", "0074", "2.3", "" } )
	aAdd( aBody, { "", "000016", "663", "Com convenio SENAI", "0075", "4.8", "" } )
	aAdd( aBody, { "", "000017", "663", "Com convenio Sal. Educacao", "0078", "3.3", "" } )
	aAdd( aBody, { "", "000018", "663", "Sem convenio", "0079", "5.8", "" } )
	aAdd( aBody, { "", "000019", "698", "Com convenio Sal. Educ. + SENAI + SESI", "0066", "0.8", "" } )
	aAdd( aBody, { "", "000020", "698", "Com convenio SESI + SENAI", "0067", "3.3", "" } )
	aAdd( aBody, { "", "000021", "698", "Com convenio Sal. Educ. + SESI", "0070", "1.8", "" } )
	aAdd( aBody, { "", "000022", "698", "Com convenio SESI", "0071", "4.3", "" } )
	aAdd( aBody, { "", "000023", "698", "Com convenio Sal. Educ. + SENAI", "0074", "2.3", "" } )
	aAdd( aBody, { "", "000024", "698", "Com convenio SENAI", "0075", "4.8", "" } )
	aAdd( aBody, { "", "000025", "698", "Com convenio Sal. Educacao", "0078", "3.3", "" } )
	aAdd( aBody, { "", "000026", "698", "Sem convenio", "0079", "5.8", "" } )
	aAdd( aBody, { "", "000027", "515", "Com convenio Salario Educacao", "0114", "3.3", "" } )
	aAdd( aBody, { "", "000028", "515", "Sem convenio", "0115", "5.8", "" } )
	aAdd( aBody, { "", "000029", "515", "Com convenio Salario Educacao (SESCOOP)", "4162", "3.3", "" } )
	aAdd( aBody, { "", "000030", "515", "Sem convenio Salario Educacao (SESCOOP)", "4163", "5.8", "" } )
	aAdd( aBody, { "", "000031", "671", "Com convenio Salario Educacao", "0114", "3.3", "" } )
	aAdd( aBody, { "", "000032", "671", "Sem convenio", "0115", "5.8", "" } )
	aAdd( aBody, { "", "000033", "701", "Com convenio Salario Educacao", "0114", "3.3", "" } )
	aAdd( aBody, { "", "000034", "701", "Sem convenio", "0115", "5.8", "" } )
	aAdd( aBody, { "", "000035", "523", "Com convenio Salario Educacao", "0002", "0.2", "" } )
	aAdd( aBody, { "", "000036", "523", "Sem convenio", "0003", "2.7", "" } )
	aAdd( aBody, { "", "000037", "604", "Com convenio Salario Educacao", "0002", "0.2", "" } )
	aAdd( aBody, { "", "000038", "604", "Sem convenio", "0003", "2.7", "" } )
	aAdd( aBody, { "", "000039", "736", "Com convenio Salario Educacao", "0002", "0.2", "" } )
	aAdd( aBody, { "", "000040", "736", "Sem convenio", "0003", "2.7", "" } )
	aAdd( aBody, { "", "000041", "531", "Com convenio Salario Educacao", "0002", "2.7", "" } )
	aAdd( aBody, { "", "000042", "531", "Sem convenio", "0003", "5.2", "" } )
	aAdd( aBody, { "", "000043", "540", "Com convenio Salario Educacao", "0130", "2.7", "" } )
	aAdd( aBody, { "", "000044", "540", "Sem convenio", "0131", "5.2", "" } )
	aAdd( aBody, { "", "000045", "680", "Com convenio Salario Educacao", "0130", "2.7", "" } )
	aAdd( aBody, { "", "000046", "680", "Sem convenio", "0131", "5.2", "" } )
	aAdd( aBody, { "", "000047", "710", "Com convenio Salario Educacao", "0130", "2.7", "" } )
	aAdd( aBody, { "", "000048", "710", "Sem convenio", "0131", "5.2", "" } )
	aAdd( aBody, { "", "000049", "558", "Com convenio Salario Educacao", "0258", "2.7", "" } )
	aAdd( aBody, { "", "000050", "558", "Sem convenio", "0259", "5.2", "" } )
	aAdd( aBody, { "", "000051", "566", "Com convenio Salario Educacao", "0098", "2", "" } )
	aAdd( aBody, { "", "000052", "566", "Sem convenio", "0099", "4.5", "" } )
	aAdd( aBody, { "", "000053", "566", "Com convenio Salario Educacao (SESCOOP)", "4162", "3", "" } )
	aAdd( aBody, { "", "000054", "566", "Sem convenio Salario Educacao (SESCOOP)", "4163", "5.5", "" } )
	aAdd( aBody, { "", "000055", "574", "Com convenio Salario Educacao ou excecao prevista na MP n. 1.518/96.", "0098", "2", "" } )
	aAdd( aBody, { "", "000056", "574", "Sem convenio", "0099", "4.5", "" } )
	aAdd( aBody, { "", "000057", "574", "Com convenio Salario Educacao ou excecao prevista na MP n. 1.518/96 (SESCOOP)", "4162", "3", "" } )
	aAdd( aBody, { "", "000058", "574", "Sem convenio Salario Educacao (SESCOOP)", "4163", "5.5", "" } )
	aAdd( aBody, { "", "000059", "590", "Com convenio Salario Educacao", "0000", "0", "" } )
	aAdd( aBody, { "", "000060", "590", "Sem convenio", "0001", "2.5", "" } )
	aAdd( aBody, { "", "000061", "612", "Com convenio Salario Educacao", "3138", "3.3", "" } )
	aAdd( aBody, { "", "000062", "612", "Com convenio Sal. Educacao + SEST", "2114", "1.8", "" } )
	aAdd( aBody, { "", "000063", "612", "Com convenio Sal. Educacao + SENAT", "1090", "2.3", "" } )
	aAdd( aBody, { "", "000064", "612", "Com convenio Sal. Educ. + SEST + SENAT", "0066", "0.8", "" } )
	aAdd( aBody, { "", "000065", "612", "Com convenio SEST + SENAT", "0067", "3.3", "" } )
	aAdd( aBody, { "", "000066", "612", "Com convenio SEST", "2115", "4.3", "" } )
	aAdd( aBody, { "", "000067", "612", "Com convenio SENAT", "1091", "4.8", "" } )
	aAdd( aBody, { "", "000068", "612", "Sem convenio", "3139", "5.8", "" } )
	aAdd( aBody, { "", "000069", "612", "Com convenio Sal. Educacao (SESCOOP)", "4162", "3.3", "" } )
	aAdd( aBody, { "", "000070", "612", "Sem convenio Sal. Educacao (SESCOOP)", "4163", "5.8", "" } )
	aAdd( aBody, { "", "000071", "620", "Com convenio SEST", "2048", "1", "" } )
	aAdd( aBody, { "", "000072", "620", "Com convenio SENAT", "1024", "1.5", "" } )
	aAdd( aBody, { "", "000073", "620", "Com convenio SEST + SENAT", "0000", "0", "" } )
	aAdd( aBody, { "", "000074", "620", "Sem convenio", "3072", "2.5", "" } )
	aAdd( aBody, { "", "000075", "647", "Com convenio Salario Educacao", "0098", "2", "" } )
	aAdd( aBody, { "", "000076", "647", "Sem convenio", "0099", "4.5", "" } )
	aAdd( aBody, { "", "000077", "655", "Sem convenio", "0001", "2.5", "" } )
	aAdd( aBody, { "", "000078", "744", "Adquirente, Consignatario, Cooperativa, Produtor Rural PJ, Produtor Rural PF e Segurado Especial (qu", "0512", "2.05", "" } )
	aAdd( aBody, { "", "000079", "", "Adquirente, Consignatario, Cooperativa, Produtor Rural PF e Segurado Especial (quando comercializare", "0512", "0.2", "" } )
	aAdd( aBody, { "", "000080", "", "Produtor Rural PJ e Agroindustria (exceto a de piscicultura, carcinicultura, suinocultura e de avicu", "0512", "0.25", "" } )
	aAdd( aBody, { "", "000081", "787", "Com convenio Salario Educacao", "0514", "2.7", "" } )
	aAdd( aBody, { "", "000082", "787", "Com convenio Salario Educacao + SENAR", "0002", "0.2", "" } )
	aAdd( aBody, { "", "000083", "787", "Sem convenio", "0515", "5.2", "" } )
	aAdd( aBody, { "", "000084", "787", "Com convenio Salario Educacao (SESCOOP)", "4098", "2.7", "" } )
	aAdd( aBody, { "", "000085", "787", "Sem convenio Salario Educacao (SESCOOP)", "4099", "5.2", "" } )
	aAdd( aBody, { "", "000086", "795", "Com convenio Salario Educacao", "0514", "5.2", "" } )
	aAdd( aBody, { "", "000087", "795", "Sem convenio", "0515", "7.7", "" } )
	aAdd( aBody, { "", "000088", "795", "Com convenio Salario Educacao (SESCOOP)", "4098", "5.2", "" } )
	aAdd( aBody, { "", "000089", "795", "Sem convenio Salario Educacao (SESCOOP)", "4099", "7.7", "" } )
	aAdd( aBody, { "", "000090", "825", "Com convenio Salario Educacao", "0002", "2.7", "" } )
	aAdd( aBody, { "", "000091", "825", "Sem convenio", "0003", "5.2", "" } )
	aAdd( aBody, { "", "000092", "833", "Com convenio Sal. Educ. + SENAI + SESI", "0066", "0.8", "" } )
	aAdd( aBody, { "", "000093", "833", "Com convenio SESI + SENAI", "0067", "3.3", "" } )
	aAdd( aBody, { "", "000094", "833", "Com convenio Sal. Educ. + SESI", "0070", "1.8", "" } )
	aAdd( aBody, { "", "000095", "833", "Com convenio SESI", "0071", "4.3", "" } )
	aAdd( aBody, { "", "000096", "833", "Com convenio Sal. Educ. + SENAI", "0074", "2.3", "" } )
	aAdd( aBody, { "", "000097", "833", "Com convenio SENAI", "0075", "4.8", "" } )
	aAdd( aBody, { "", "000098", "833", "Com convenio Sal. Educacao", "0078", "3.3", "" } )
	aAdd( aBody, { "", "000099", "833", "Sem convenio", "0079", "5.8", "" } )
	aAdd( aBody, { "", "000100", "639", "Entidade Beneficente de Assistência Social", "0000", "0", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} TAFAGetId

Rotina para carga e atualização da tabela autocontida.
Retorna próximo ID a ser utilizado.

@Return		cRet - ID disponível para utilização

@Author		Felipe de Carvalho Seolin
@Since		17/10/2017
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function TAFAGetId( )

	Local cRet			:= ''
	Local aAreaC8A		:= C8A->(GetArea())
	Local lContinua		:= .T.
	
	C8A->(DbSetOrder(1))	//C8A_FILIAL+C8A_ID
	
	While lContinua
		cRet	:= GetSX8Num('C8A','C8A_ID')
	
		lContinua := ( C8A->(MsSeek(xFilial('C8A') + cRet)) )
		ConfirmSX8()
	EndDo
	
	RestArea(aAreaC8A)

Return(cRet)
