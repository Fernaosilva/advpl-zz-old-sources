#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA006.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA006
Cadastro MVC dos Tipos de Logradouros

@author Mauro A. Goncalves
@since 03/07/2012
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA006()
Local	oBrw		:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Cadastro de Tipos de Logradouros
oBrw:SetAlias( 'C06')
oBrw:SetMenuDef( 'TAFA006' )
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Mauro A. Goncalves
@since 03/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return XFUNMnuTAF( "TAFA006" )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mauro A. Goncalves
@since 03/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC06 	:= 	FWFormStruct( 1, 'C06' )
Local oModel 	:= 	MPFormModel():New( 'TAFA006' )

oModel:AddFields('MODEL_C06', /*cOwner*/, oStruC06)

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mauro A. Goncalves
@since 03/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local 	oModel 		:= 	FWLoadModel( 'TAFA006' )
Local 	oStruC06 	:= 	FWFormStruct( 2, 'C06' )
Local 	oView 		:= 	FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C06', oStruC06, 'MODEL_C06' )

oView:EnableTitleView( 'VIEW_C06', STR0001 ) //Cadastro de Tipos de Logradouros
oView:CreateHorizontalBox( 'FIELDSC06', 100 )
oView:SetOwnerView( 'VIEW_C06', 'FIELDSC06' )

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

nVerAtu := 1003

If nVerEmp < nVerAtu
	aAdd( aHeader, "C06_FILIAL" )
	aAdd( aHeader, "C06_ID" )
	aAdd( aHeader, "C06_CODIGO" )
	aAdd( aHeader, "C06_DESCRI" )
	aAdd( aHeader, "C06_CESOCI" )

	aAdd( aBody, { "", "000001", "01", "AEROPORTO", "AER" } )
	aAdd( aBody, { "", "000002", "02", "ALAMEDA", "AL" } )
	aAdd( aBody, { "", "000003", "03", "AREA", "A" } )
	aAdd( aBody, { "", "000004", "04", "AVENIDA", "AV" } )
	aAdd( aBody, { "", "000005", "05", "CAMPO", "CPO" } )
	aAdd( aBody, { "", "000006", "06", "CHACARA", "CH" } )
	aAdd( aBody, { "", "000007", "07", "COLONIA", "COL" } )
	aAdd( aBody, { "", "000008", "08", "CONDOMINIO", "CON" } )
	aAdd( aBody, { "", "000009", "09", "CONJUNTO", "CJ" } )
	aAdd( aBody, { "", "000010", "10", "DISTRITO", "DT" } )
	aAdd( aBody, { "", "000011", "11", "ESPLANADA	", "ESP" } )
	aAdd( aBody, { "", "000012", "12", "ESTACAO", "ETC" } )
	aAdd( aBody, { "", "000013", "13", "ESTRADA", "EST" } )
	aAdd( aBody, { "", "000014", "14", "FAVELA", "FAV" } )
	aAdd( aBody, { "", "000015", "15", "FAZENDA", "FAZ" } )
	aAdd( aBody, { "", "000016", "16", "FEIRA", "FRA" } )
	aAdd( aBody, { "", "000017", "17", "JARDIM", "JD" } )
	aAdd( aBody, { "", "000018", "18", "LADEIRA", "LD" } )
	aAdd( aBody, { "", "000019", "19", "LAGO", "LG" } )
	aAdd( aBody, { "", "000020", "20", "LAGOA", "LGA" } )
	aAdd( aBody, { "", "000021", "21", "LARGO", "LRG" } )
	aAdd( aBody, { "", "000022", "22", "LOTEAMENTO", "LOT" } )
	aAdd( aBody, { "", "000023", "23", "MORRO", "MRO" } )
	aAdd( aBody, { "", "000024", "24", "NUCLEO", "NUC" } )
	aAdd( aBody, { "", "000025", "25", "PARQUE", "PRQ" } )
	aAdd( aBody, { "", "000026", "26", "PASSARELA", "PSA" } )
	aAdd( aBody, { "", "000027", "27", "PATIO", "PAT" } )
	aAdd( aBody, { "", "000028", "28", "PRACA", "PC" } )
	aAdd( aBody, { "", "000029", "29", "QUADRA", "Q" } )
	aAdd( aBody, { "", "000030", "30", "RECANTO", "REC" } )
	aAdd( aBody, { "", "000031", "31", "RESIDENCIAL", "RES" } )
	aAdd( aBody, { "", "000032", "32", "RODOVIA", "ROD" } )
	aAdd( aBody, { "", "000033", "33", "RUA", "R" } )
	aAdd( aBody, { "", "000034", "34", "SETOR", "ST" } )
	aAdd( aBody, { "", "000035", "35", "SITIO", "SIT" } )
	aAdd( aBody, { "", "000036", "36", "TRAVESSA", "TV" } )
	aAdd( aBody, { "", "000037", "37", "TRECHO", "TR" } )
	aAdd( aBody, { "", "000038", "38", "TREVO", "TRV" } )
	aAdd( aBody, { "", "000039", "39", "VALE", "VLE" } )
	aAdd( aBody, { "", "000040", "40", "VEREDA", "VER" } )
	aAdd( aBody, { "", "000041", "41", "VIA", "V" } )
	aAdd( aBody, { "", "000042", "42", "VIADUTO", "VD" } )
	aAdd( aBody, { "", "000043", "43", "VIELA", "VLA" } )
	aAdd( aBody, { "", "000044", "44", "VILA", "VL" } )
	aAdd( aBody, { "", "000045", "99", "OUTROS", "O" } )
	aAdd( aBody, { "", "000046", "00", "LINHA", "" } )
	aAdd( aBody, { "", "000047", "00", "MARGEM", "" } )
	aAdd( aBody, { "", "000048", "00", "PASSAGEM", "" } )
	aAdd( aBody, { "", "000049", "00", "PRAIA", "" } )
	aAdd( aBody, { "", "000050", "00", "SUPERQUADRA", "" } )

	aAdd( aRet, { aHeader, aBody } )
EndIf

Return( aRet )