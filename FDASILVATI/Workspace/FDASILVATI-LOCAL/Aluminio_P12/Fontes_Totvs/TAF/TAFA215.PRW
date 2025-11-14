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
Local aBody		:=	{}
Local aRet		:=	{}

nVerAtu := 1008

If nVerEmp < nVerAtu
	aAdd( aHeader, "C8A_FILIAL" )
	aAdd( aHeader, "C8A_ID" )
	aAdd( aHeader, "C8A_CDFPAS" )
	aAdd( aHeader, "C8A_SITCTB" )
	aAdd( aHeader, "C8A_CODTER" )
	aAdd( aHeader, "C8A_ALIQ" )
	aAdd( aHeader, "C8A_VALIDA" )

	aAdd( aBody, { "", "000001", "507", "SALÁRIO EDUCAÇÃO"					 	, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000002", "507", "INCRA"           						, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000003", "507", "SENAI" 		  					 	, "0004", "1.0", "" } )
	aAdd( aBody, { "", "000004", "507", "SESI"		 	  					 	, "0008", "1.5", "" } )
	aAdd( aBody, { "", "000005", "507", "SEBRAE"		  		   			 	, "0064", "0.6", "" } )
	aAdd( aBody, { "", "000006", "507", "SEM CONVENIO"	  		 			 	, "0079", "5.8", "" } )
	aAdd( aBody, { "", "000007", "507", "COM CONVENIO SESI+SENAI"			 	, "0067", "3.3", "" } )
	aAdd( aBody, { "", "000008", "507", "COM CONVENIO SESI"	  				 	, "0071", "4.3", "" } )
	aAdd( aBody, { "", "000009", "507", "COM CONVENIO SENAI"	  			 	, "0075", "4.8", "" } )
	aAdd( aBody, { "", "000010", "507", "SESCOOP"		  		    		 	, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000011", "507", "SAL. EDUCAÇÃO+INCRA+SEBRAE+SESCOOP" 	, "4163", "5.8", "" } )
	
	aAdd( aBody, { "", "000012", "515", "SALÁRIO EDUCAÇÃO"	  				 	, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000013", "515", "INCRA"		  						 	, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000014", "515", "SENAC"			  					 	, "0016", "1.0", "" } )
	aAdd( aBody, { "", "000015", "515", "SESC"			  					 	, "0032", "1.5", "" } )
	aAdd( aBody, { "", "000016", "515", "SEBRAE"		  					 	, "0064", "0.6", "" } )
	aAdd( aBody, { "", "000017", "515", "SESCOOP"		  					 	, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000018", "515", "SAL. EDUCAÇÃO+INCRA+SENAC+SESC+SEBRAE" , "0115", "5.8", "" } )
	aAdd( aBody, { "", "000019", "515", "SAL. EDUCAÇÃO+INCRA+SEBRAE+SESCOOP" 	, "4163", "5.8", "" } )
	
	aAdd( aBody, { "", "000020", "523", "SALÁRIO EDUCAÇÃO" 						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000021", "523", "INCRA" 								, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000022", "523", "SAL. EDUCAÇÃO+INCRA" 					, "0003", "2.7", "" } )
	
	aAdd( aBody, { "", "000023", "531", "SALARIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000024", "531", "INCRA"									, "0002", "2.7", "" } )
	aAdd( aBody, { "", "000025", "531", "SAL. EDUCAÇÃO+INCRA" 					, "0003", "5.2", "" } )
	
	aAdd( aBody, { "", "000027", "540", "SALÁRIO EDUCAÇÃO" 						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000028", "540", "INCRA" 								, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000029", "540", "DPC" 									, "0128", "2.5", "" } )
	aAdd( aBody, { "", "000030", "540", "SAL. EDUCAÇÃO+INCRA+DPC" 				, "0131", "5.2", "" } )
	
	aAdd( aBody, { "", "000031", "558", "SALÁRIO EDUCAÇÃO" 						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000032", "558", "INCRA" 								, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000033", "558", "FUNDO AEROVIÁRIO" 						, "0256", "2.5", "" } )
	aAdd( aBody, { "", "000034", "558", "SAL. EDUCAÇÃO+INCRA+FUNDO AEROVIÁRIO"	, "0259", "5.2", "" } )

	aAdd( aBody, { "", "000035", "566", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000036", "566", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000037", "566", "SESC"									, "0032", "1.5", "" } )
	aAdd( aBody, { "", "000038", "566", "SEBRAE"								, "0064", "0.3", "" } )
	aAdd( aBody, { "", "000039", "566", "SESCOOP"								, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000040", "566", "SAL. EDUCAÇÃO+INCRA+SESC+SEBRAE"		, "0099", "4.5", "" } )
	aAdd( aBody, { "", "000041", "566", "SAL. EDUCAÇÃO+INCRA+SEBRAE+SESCOOP"	, "4163", "5.5", "" } )
	
	aAdd( aBody, { "", "000035", "574", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000036", "574", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000037", "574", "SESC"									, "0032", "1.5", "" } )
	aAdd( aBody, { "", "000038", "574", "SEBRAE"								, "0064", "0.3", "" } )
	aAdd( aBody, { "", "000039", "574", "SESCOOP"								, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000040", "574", "SAL. EDUCAÇÃO+INCRA+SESC+SEBRAE"		, "0099", "4.5", "" } )
	aAdd( aBody, { "", "000041", "574", "SAL. EDUCAÇÃO+INCRA+SEBRAE+SESCOOP"	, "4163", "5.5", "" } )
	
	aAdd( aBody, { "", "000043", "590", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	
	aAdd( aBody, { "", "000044", "604", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000045", "604", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000046", "604", "SAL. EDUCAÇÃO+INCRA"					, "0003", "2.7", "" } )
	
	aAdd( aBody, { "", "000047", "612", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000048", "612", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000049", "612", "SEBRAE"								, "0064", "0.6", "" } )
	aAdd( aBody, { "", "000050", "612", "SEST"									, "1024", "1.5", "" } )
	aAdd( aBody, { "", "000051", "612", "SENAT"									, "2048", "1.0", "" } )
	aAdd( aBody, { "", "000052", "612", "COM CONVENIO SEST+SENAT"				, "0067", "3.3", "" } )
	aAdd( aBody, { "", "000053", "612", "COM CONVENIO SEST"						, "2115", "4.3", "" } )
	aAdd( aBody, { "", "000054", "612", "COM CONVENIO SENAT"					, "1091", "4.8", "" } )
	aAdd( aBody, { "", "000055", "612", "SEM CONVENIO"							, "3139", "5.8", "" } )
	
	aAdd( aBody, { "", "000056", "620", "SEST"									, "1024", "1.5", "" } )
	aAdd( aBody, { "", "000057", "620", "SENAT"									, "2048", "1.0", "" } )
	aAdd( aBody, { "", "000058", "620", "SEST+SENAT"							, "3072", "2.5", "" } )
	
	aAdd( aBody, { "", "000059", "647", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000060", "647", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000061", "647", "SESC"									, "0032", "1.5", "" } )
	aAdd( aBody, { "", "000062", "647", "SEBRAE"								, "0064", "0.6", "" } )
	aAdd( aBody, { "", "000063", "647", "SAL. EDUCAÇÃO+INCRA+SESC+SEBRAE"	    , "0099", "4.5", "" } )
	
	aAdd( aBody, { "", "000064", "655", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	
	aAdd( aBody, { "", "000065", "680", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000066", "680", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000067", "680", "DPC"									, "0128", "2.5", "" } )
	aAdd( aBody, { "", "000068", "680", "SAL. EDUCAÇÃO+INCRA+DPC"				, "0131", "5.2", "" } )
	
	aAdd( aBody, { "", "000069", "736", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000070", "736", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000071", "736", "SAL. EDUCAÇÃO+INCRA"					, "0003", "2.7", "" } )
	
	aAdd( aBody, { "", "000072", "744", "PREVIDÊNCIA SOCIAL"					, "0512", "2.0", "" } )
	aAdd( aBody, { "", "000073", "744", "GILRAT"								, "0512", "0.1", "" } )
	aAdd( aBody, { "", "000074", "744", "SENAR"									, "0512", "0.2", "" } )
	aAdd( aBody, { "", "000075", "744", "GILRAT+SENAR"							, "0512", "2.3", "" } )
	
	aAdd( aBody, { "", "000076", "787", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000077", "787", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000078", "787", "SENAR"									, "0512", "2.5", "" } )
	aAdd( aBody, { "", "000079", "787", "SESCOOP"								, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000080", "787", "SAL. EDUCAÇÃO+INCRA+SENAR"				, "0515", "5.2", "" } )
	aAdd( aBody, { "", "000081", "787", "SAL. EDUCAÇÃO+INCRA+SESCOOP"			, "4099", "5.2", "" } )
	
	aAdd( aBody, { "", "000082", "787", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000083", "787", "INCRA"									, "0002", "2.7", "" } )
	aAdd( aBody, { "", "000084", "787", "SESCOOP"								, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000085", "787", "SAL. EDUCAÇÃO+INCRA+SESCOOP"			, "4099", "7.7", "" } )
	
	aAdd( aBody, { "", "000086", "825", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000087", "825", "INCRA"									, "0002", "2.7", "" } )
	aAdd( aBody, { "", "000088", "825", "SAL. EDUCAÇÃO+INCRA"					, "0003", "5.2", "" } )
	
	aAdd( aBody, { "", "000089", "833", "SALÁRIO EDUCAÇÃO"						, "0001", "2.5", "" } )
	aAdd( aBody, { "", "000090", "833", "INCRA"									, "0002", "0.2", "" } )
	aAdd( aBody, { "", "000091", "833", "SENAI"									, "0004", "1.0", "" } )
	aAdd( aBody, { "", "000092", "833", "SESI"									, "0008", "1.5", "" } )
	aAdd( aBody, { "", "000093", "833", "SEBRAE"								, "0064", "0.6", "" } )
	aAdd( aBody, { "", "000093", "833", "SESCOOP"								, "4096", "2.5", "" } )
	aAdd( aBody, { "", "000094", "833", "SAL. EDUCAÇÃO+INCRA+SENAI+SESI+SEBRAE"	, "0079", "5.8", "" } )
	aAdd( aBody, { "", "000094", "833", "SAL. EDUCAÇÃO+INCRA+SEBRAE+SESCOOP"	, "4163", "5.8", "" } )
	aAdd( aBody, { "", "000095", "833", "COM CONVENIO SESI+SENAI"				, "0067", "3.3", "" } )
	aAdd( aBody, { "", "000096", "833", "COM CONVENIO SESI"						, "0071", "4.3", "" } )
	aAdd( aBody, { "", "000097", "833", "COM CONVENIO SENAI"					, "0075", "4.8", "" } )
	aAdd( aBody, { "", "000098", "833", "SEM CONVENIO"							, "0079", "5.8", "" } )
	

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )
