#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA501.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA501
Cadastro MVC do R-5001 - Tabela Espelho - Informações de bases e tributos por evento

@author Denis Souza
@since 22/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------

Function TAFA501()

Local oBrw As object

oBrw := FWmBrowse():New()

If TAFAlsInDic( "V0W" )

	oBrw:SetDescription( "R-5001 - "+STR0001 )	//"Informações de bases e tributos por evento"
	oBrw:SetAlias( 'V0W')
	oBrw:SetMenuDef( 'TAFA501' )	
	oBrw:SetFilterDefault( "V0W_ATIVO == '1'" )
	
	TafLegend(2,"V0W",@oBrw)
	
	oBrw:Activate()
Else
	Aviso( STR0002, TafAmbInvMsg(), { STR0003 }, 3 ) //##"Dicionário Incompatível" ##"Encerrar"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Função genérica MVC com as opções de menu

@author Denis Souza
@since 22/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}
/*
aAdd( aFuncao, { "", "TAF501Xml", "1" } )
aAdd( aFuncao, { "", "xFunNewHis( 'V0W', 'TAFA501' )", "3" } )
aAdd( aFuncao, { "", "TAFXmlLote( 'V0W', 'R-5001', 'TotalBasTrib', 'TAF501Xml', 5 )", "5" } )
*/
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0004 	ACTION 'VIEWDEF.TAFA501' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	ADD OPTION aRotina Title STR0004 	ACTION 'VIEWDEF.TAFA501' OPERATION 2 ACCESS 0 //"Visualizar"
EndIf

Return (aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Função genérica MVC do model

@return oModel - Objeto do Modelo MVC

@author Denis Souza
@since 22/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruV0W  as object
Local oStruV0X  as object
Local oStruV0Y  as object
Local oStruV0Z  as object
Local oModel	as object

oStruV0W  :=  FWFormStruct( 1, 'V0W' )
oStruV0X  :=  FWFormStruct( 1, 'V0X' )
oStruV0Y  :=  FWFormStruct( 1, 'V0Y' )
oStruV0Z  :=  FWFormStruct( 1, 'V0Z' )

oModel    :=  MPFormModel():New( 'TAFA501' ,,,{|oModel| SaveModel(oModel)}) 

//V0W – Informações de Identificação do Evento
oModel:AddFields('MODEL_V0W', /*cOwner*/, oStruV0W)
oModel:GetModel( "MODEL_V0W" ):SetPrimaryKey( { "V0W_ID", "V0W_VERSAO" } )

//V0X – Informações de ocorrências registradas
oModel:AddGrid('MODEL_V0X', 'MODEL_V0W', oStruV0X)
oModel:GetModel('MODEL_V0X'):SetUniqueLine({'V0X_SEQUEN'})
oModel:GetModel('MODEL_V0X'):SetOptional(.T.)

//V0Y – Totalizador do evento R-2040 (RepAssocDesport)
oModel:AddGrid('MODEL_V0Y', 'MODEL_V0W', oStruV0Y)
oModel:GetModel('MODEL_V0Y'):SetUniqueLine({'V0Y_CNPJAD'})
oModel:GetModel('MODEL_V0Y'):SetOptional(.T.)

//V0Z – Totalizador do evento R-2060 (CPRB)
oModel:AddGrid('MODEL_V0Z', 'MODEL_V0W', oStruV0Z)
oModel:GetModel('MODEL_V0Z'):SetOptional(.T.)
oModel:GetModel('MODEL_V0Z'):SetUniqueLine({'V0Z_CODREC'})
oModel:GetModel('MODEL_V0Z'):SetMaxLine(4)

oModel:SetRelation("MODEL_V0X",{ {"V0X_FILIAL","xFilial('V0X')"}, {"V0X_ID","V0W_ID"}, {"V0X_VERSAO","V0W_VERSAO"}}	,V0X->(IndexKey(1)))
oModel:SetRelation("MODEL_V0Y",{ {"V0Y_FILIAL","xFilial('V0Y')"}, {"V0Y_ID","V0W_ID"}, {"V0Y_VERSAO","V0W_VERSAO"}}	,V0Y->(IndexKey(1)))
oModel:SetRelation("MODEL_V0Z",{ {"V0Z_FILIAL","xFilial('V0Z')"}, {"V0Z_ID","V0W_ID"}, {"V0Z_VERSAO","V0W_VERSAO"}}	,V0Z->(IndexKey(1)))

Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Função genérica MVC do View

@return oView - Objeto da View MVC

@author Denis Souza
@since 22/03/2018
@version 1.0
/*/
//---------------------------------------------------------------------

Static Function ViewDef()

Local oModel   	As object
Local oStruV0Wa	As object
Local oStruV0Wb	As object
Local oStruV0X	As object
Local oStruV0Y	As object
Local oStruV0Z	As object
Local oView		As object
Local nI        As numeric
Local aCmpGrp   As array
Local cCmpFil  	As Char
Local cGrpCom1	As Char
Local cGrpCom2	As Char
Local cGrpCom3	As Char
Local cGrpCom4	As Char

oModel   	:= FWLoadModel( 'TAFA501' )
oStruV0Wa	:= Nil
oStruV0Wb	:= Nil
oStruV0X	:= FWFormStruct( 2, 'V0X' )
oStruV0Y	:= FWFormStruct( 2, 'V0Y' )
oStruV0Z	:= FWFormStruct( 2, 'V0Z' )

oView		:= FWFormView():New()
cCmpFil  	:= ''
nI        	:= 0

aCmpGrp   	:= {}
cGrpCom1  	:= ""
cGrpCom2  	:= ""
cGrpCom3	:= ""
cGrpCom4	:= ""

oView:SetModel( oModel )
//oView:SetContinuousForm(.T.)

//Período Apuração  / Informações Recibo Retorno
cGrpCom1  	:= "V0W_PERAPU|V0W_CODRET|V0W_DSCRET|V0W_PROTEN|V0W_DTPROC|V0W_HRPROC|V0W_TPEVEN|V0W_IDEVEN|V0W_HASH|V0W_NRRECB|"

//"Serviços Tomados Apuração R-2010"
cGrpCom2 	:= "V0W_CNPJ10|V0W_VLTTBR|V0W_VLTTRP|V0W_VLTTRA|V0W_VLTTNP|V0W_VLTTNA|"

//"Serviços Prestados Apuração R-2020"
cGrpCom3 	:= "V0W_TPINST|V0W_NRINST|V0W_VLPTBR|V0W_VLPTRP|V0W_VLPTRA|V0W_VLPTNP|V0W_VLPTNA|V0W_VLCPAP|V0W_VLRATA|V0W_VLSENA|V0W_VLCPSU|V0W_VLRATS|V0W_VLSENS|V0W_VLRCTT|V0W_VLCPTT|V0W_VLCPST|"

cCmpFil   	:= cGrpCom1 + cGrpCom2 + cGrpCom3
oStruV0Wa 	:= FwFormStruct( 2, 'V0W', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Protocolo de Transmissão"
cGrpCom4	:= 'V0W_PROTUL|'
cCmpFil   	:= cGrpCom4
oStruV0Wb 	:= FwFormStruct( 2, 'V0W', {|x| AllTrim( x ) + "|" $ cCmpFil } )
      
/*-----------------------------------------------------------------------------------
Grupo de campos
-------------------------------------------------------------------------------------*/

// V0Wa
oStruV0Wa:AddGroup( "GRP_CAMPOS_01", STR0005, "", 1)	//"Período Apuração  / Informações Recibo Retorno"
oStruV0Wa:AddGroup( "GRP_CAMPOS_02", STR0006, "", 1)	//"Serviços Tomados Apuração R-2010"
oStruV0Wa:AddGroup( "GRP_CAMPOS_03", STR0007, "", 1)	//"Serviços Prestados Apuração R-2020"

// V0WB
oStruV0Wb:AddGroup( "GRP_CAMPOS_04", STR0008, "", 1) 	//"Protocolo de Transmissão"

// V0Wa
aCmpGrp := StrToKArr(cGrpCom1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruV0Wa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CAMPOS_01")
Next nI

aCmpGrp := StrToKArr(cGrpCom2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruV0Wa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CAMPOS_02")
Next nI

aCmpGrp := StrToKArr(cGrpCom3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruV0Wa:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CAMPOS_03")
Next nI

// V0WB
aCmpGrp := StrToKArr(cGrpCom4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruV0Wb:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CAMPOS_04")
Next nI

/*--------------------------------------------------------------------------------------------
Ordem Campos
---------------------------------------------------------------------------------------------*/

oStruV0Wa:SetProperty( "V0W_PERAPU", MVC_VIEW_ORDEM, "01" )
oStruV0Wa:SetProperty( "V0W_CODRET", MVC_VIEW_ORDEM, "02" )
oStruV0Wa:SetProperty( "V0W_DSCRET", MVC_VIEW_ORDEM, "03" )
oStruV0Wa:SetProperty( "V0W_PROTEN", MVC_VIEW_ORDEM, "04" )
oStruV0Wa:SetProperty( "V0W_DTPROC", MVC_VIEW_ORDEM, "05" )
oStruV0Wa:SetProperty( "V0W_HRPROC", MVC_VIEW_ORDEM, "06" )
oStruV0Wa:SetProperty( "V0W_TPEVEN", MVC_VIEW_ORDEM, "07" )
oStruV0Wa:SetProperty( "V0W_IDEVEN", MVC_VIEW_ORDEM, "08" )
oStruV0Wa:SetProperty( "V0W_HASH"  , MVC_VIEW_ORDEM, "09" )
oStruV0Wa:SetProperty( "V0W_NRRECB", MVC_VIEW_ORDEM, "10" )
oStruV0Wa:SetProperty( "V0W_CNPJ10", MVC_VIEW_ORDEM, "11" )
oStruV0Wa:SetProperty( "V0W_VLTTBR", MVC_VIEW_ORDEM, "12" )
oStruV0Wa:SetProperty( "V0W_VLTTRP", MVC_VIEW_ORDEM, "13" )
oStruV0Wa:SetProperty( "V0W_VLTTRA", MVC_VIEW_ORDEM, "14" )
oStruV0Wa:SetProperty( "V0W_VLTTNP", MVC_VIEW_ORDEM, "15" )
oStruV0Wa:SetProperty( "V0W_VLTTNA", MVC_VIEW_ORDEM, "16" )
oStruV0Wa:SetProperty( "V0W_TPINST", MVC_VIEW_ORDEM, "17" )
oStruV0Wa:SetProperty( "V0W_NRINST", MVC_VIEW_ORDEM, "18" )
oStruV0Wa:SetProperty( "V0W_VLPTBR", MVC_VIEW_ORDEM, "19" )
oStruV0Wa:SetProperty( "V0W_VLPTRP", MVC_VIEW_ORDEM, "20" )
oStruV0Wa:SetProperty( "V0W_VLPTRA", MVC_VIEW_ORDEM, "21" )
oStruV0Wa:SetProperty( "V0W_VLPTNP", MVC_VIEW_ORDEM, "22" )
oStruV0Wa:SetProperty( "V0W_VLPTNA", MVC_VIEW_ORDEM, "23" )
oStruV0Wa:SetProperty( "V0W_VLCPAP", MVC_VIEW_ORDEM, "24" )
oStruV0Wa:SetProperty( "V0W_VLRATA", MVC_VIEW_ORDEM, "25" )
oStruV0Wa:SetProperty( "V0W_VLSENA", MVC_VIEW_ORDEM, "26" )
oStruV0Wa:SetProperty( "V0W_VLCPSU", MVC_VIEW_ORDEM, "27" )
oStruV0Wa:SetProperty( "V0W_VLRATS", MVC_VIEW_ORDEM, "28" )
oStruV0Wa:SetProperty( "V0W_VLSENS", MVC_VIEW_ORDEM, "29" )
oStruV0Wa:SetProperty( "V0W_VLRCTT", MVC_VIEW_ORDEM, "30" )
oStruV0Wa:SetProperty( "V0W_VLCPTT", MVC_VIEW_ORDEM, "31" )
oStruV0Wa:SetProperty( "V0W_VLCPST", MVC_VIEW_ORDEM, "32" )

oStruV0X:SetProperty( "V0X_SEQUEN", MVC_VIEW_ORDEM, "01" )
oStruV0X:SetProperty( "V0X_TPOCOR", MVC_VIEW_ORDEM, "02" )
oStruV0X:SetProperty( "V0X_LOCERR", MVC_VIEW_ORDEM, "03" )
oStruV0X:SetProperty( "V0X_CODRES", MVC_VIEW_ORDEM, "04" )
oStruV0X:SetProperty( "V0X_DSRESP", MVC_VIEW_ORDEM, "05" )
      
oStruV0Y:SetProperty( "V0Y_CNPJAD", MVC_VIEW_ORDEM, "01" )
oStruV0Y:SetProperty( "V0Y_VLTREP", MVC_VIEW_ORDEM, "02" )
oStruV0Y:SetProperty( "V0Y_VLTRET", MVC_VIEW_ORDEM, "03" )
oStruV0Y:SetProperty( "V0Y_VLTNRT", MVC_VIEW_ORDEM, "04" )

oStruV0Z:SetProperty( "V0Z_CODREC", MVC_VIEW_ORDEM, "01" )
oStruV0Z:SetProperty( "V0Z_VLCPAT", MVC_VIEW_ORDEM, "02" )
oStruV0Z:SetProperty( "V0Z_VLCSUS", MVC_VIEW_ORDEM, "03" )
      
/*--------------------------------------------------------------------------------------------
Esrutura da View
---------------------------------------------------------------------------------------------*/
oView:AddField( "VIEW_V0Wa", oStruV0Wa, "MODEL_V0W" )
oView:AddField( "VIEW_V0Wb", oStruV0Wb, "MODEL_V0W" )

oView:AddGrid ( "VIEW_V0X", oStruV0X, "MODEL_V0X" )
oView:AddIncrementField( 'VIEW_V0X', 'V0X_SEQUEN' ) 

oView:AddGrid ( "VIEW_V0Y", oStruV0Y, "MODEL_V0Y" )

oView:AddGrid ( "VIEW_V0Z", oStruV0Z, "MODEL_V0Z" )

/*-----------------------------------------------------------------------------------
Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_PRINCIPAL",100)

oView:CreateFolder("FOLDER_PRINCIPAL","PAINEL_PRINCIPAL")

oView:AddSheet("FOLDER_PRINCIPAL","ABA01",STR0009) 	//"Informações de bases e tributos por evento"
oView:CreateHorizontalBox("V0Wa",70,,,"FOLDER_PRINCIPAL","ABA01") 

oView:AddSheet("FOLDER_PRINCIPAL","ABA02",STR0010)	//"Recibo de Transmissão"
oView:CreateHorizontalBox("V0Wb",70,,,'FOLDER_PRINCIPAL',"ABA02")

oView:CreateHorizontalBox("PAINEL_TPCOM",30,,,"FOLDER_PRINCIPAL","ABA01")
oView:CreateFolder( 'FOLDER_TPCOM', 'PAINEL_TPCOM' )

oView:AddSheet( 'FOLDER_TPCOM', 'ABA01', STR0011)	//"Informações de ocorrências registradas"
oView:CreateHorizontalBox ( 'V0X', 100,,, 'FOLDER_TPCOM'  , 'ABA01' )

oView:AddSheet( 'FOLDER_TPCOM', 'ABA02', STR0012) 	//"Totalizador do evento R-2060 (CPRB)"
oView:CreateHorizontalBox ( 'V0Y', 100,,, 'FOLDER_TPCOM'  , 'ABA02' )
  
oView:AddSheet("FOLDER_TPCOM","ABA03", STR0013)		//"Totalizador do evento R-2040 (RepAssocDesport)"
oView:CreateHorizontalBox("V0Z",100,,,"FOLDER_TPCOM","ABA03")

/*-----------------------------------------------------------------------------------
Amarração para exibição das informações
-------------------------------------------------------------------------------------*/
oView:SetOwnerView( "VIEW_V0Wa", "V0Wa")
oView:SetOwnerView( "VIEW_V0Wb", "V0Wb")
oView:SetOwnerView( "VIEW_V0X",  "V0X" )
oView:SetOwnerView( "VIEW_V0Y",  "V0Y" )
oView:SetOwnerView( "VIEW_V0Z",  "V0Z" )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruV0Wa,"V0W")
EndIf

/*-----------------------------------------------------------------------------------
Remoção Campos
-------------------------------------------------------------------------------------*/
oStruV0Wa:RemoveField( "V0W_FILIAL" )
oStruV0Wa:RemoveField( "V0W_ID" )
oStruV0Wa:RemoveField( "V0W_STATUS" )
oStruV0Wa:RemoveField( "V0W_VERSAO" )
oStruV0Wa:RemoveField( "V0W_VERANT" )
oStruV0Wa:RemoveField( "V0W_PROTPN" )
oStruV0Wa:RemoveField( "V0W_EVENTO" )
oStruV0Wa:RemoveField( "V0W_ATIVO" )

oStruV0X:RemoveField( "V0X_ID" )
oStruV0X:RemoveField( "V0X_VERSAO" )

oStruV0Y:RemoveField( "V0Y_ID" )
oStruV0Y:RemoveField( "V0Y_VERSAO" )

oStruV0Z:RemoveField( "V0Z_ID" )
oStruV0Z:RemoveField( "V0Z_VERSAO" )

Return (oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Denis Souza
@since 22/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

	Local nOperation	As Numeric
	Local lRetorno		As Logical

	nOperation	:= oModel:GetOperation()
	lRetorno	:= .T.

	FWFormCommit( oModel )

Return (lRetorno)



//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition

@author Roberto Souza
@since 23/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BrowseDef( cFilter )

	Local oBrw As object

	lMenuDif 	:= Iif( Type( "lMenuDif" ) == "U", .T., lMenuDif ) 
	cPerAReinf	:= Iif( Type( "cPerAReinf" ) == "U", "", cPerAReinf ) 

	oBrw := FWmBrowse():New()

	oBrw:SetDescription( "R-5001 - "+STR0001 )	//"Informações de bases e tributos por evento"
	oBrw:SetAlias( 'V0W')
	oBrw:SetMenuDef( 'TAFA501' )	
	oBrw:SetFilterDefault( "V0W_ATIVO == '1'" + IIf( !Empty(cPerAReinf) ," .AND. V0W_PERAPU =='"+cPerAReinf+"'","" ))
	
	TafLegend(2,"V0W",@oBrw)
	
	oBrw:Activate()

Return( oBrw )


