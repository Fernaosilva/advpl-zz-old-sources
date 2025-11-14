#INCLUDE "BIXDEFS.CH" 
#INCLUDE "BIXAREAS.CH"
#INCLUDE "FWBROWSE.CH"

#define AREA_WITHOUT 	"0"
#define AREA_COM 	 	"1" 
#define AREA_CONTROL 	"2"                      	
#define AREA_FIN 	 	"3" 
#define AREA_MAT 	 	"4" 
#define AREA_PROD 	 	"5" 
#define AREA_RH 	 	"6" 
#define AREA_PCO     	"7" 
#define AREA_DL 	 	"8"
#define AREA_SERVICO 	"9" 
#define AREA_VAREJO  	"10"
#define AREA_CRM  	 	"11"
#define AREA_JURIDICO 	"12"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetAreas
Gera array com as areas do stage

@param	lWithout, lógico, Define se as áreas sem conceito também serão retornadas
@return aLista, Array com as areas no formato { AREA, SEGMENTO, DESCRICAO, ALIAS}

@author  BI TEAM
@version P12 
@since   09/02/2011
/*/
//-------------------------------------------------------------------
Function BIXAreas( lWithout )                                  
	local aArea 		:= {}
	
	Default lWithout 	:= .F.
	
	aAdd( aArea, {AREA_COM, 		STR0001,	STR0002, "COM"} )	//"Manufatura",	"Comercial" 
	aAdd( aArea, {AREA_CONTROL, 	STR0001,	STR0003, "CTRL"} ) 	//"Manufatura",	"Controladoria"
	aAdd( aArea, {AREA_FIN, 		STR0001,	STR0004, "FIN"} )	//"Manufatura",	"Financeira"
	aAdd( aArea, {AREA_MAT, 		STR0001,	STR0005, "MAT"} )	//"Manufatura",	"Materiais"
	aAdd( aArea, {AREA_PROD, 		STR0001,	STR0006, "PROD"} )	//"Manufatura",	"Produção"
	aAdd( aArea, {AREA_RH, 			STR0001,	STR0007, "RH"} )	//"Manufatura",	"RH"
	aAdd( aArea, {AREA_PCO,			STR0001,	STR0016, "PCO"} )	//"Manufatura",	"PCO"
	aAdd( aArea, {AREA_DL,			STR0001,	STR0017, "DL"} )	//"Manufatura",	"Distribuição e Logística"
	aAdd( aArea, {AREA_SERVICO,		STR0001,	STR0018, "SERV"} )	//"Manufatura",	"Serviços" 	
	aAdd( aArea, {AREA_VAREJO,		STR0001,	STR0019, "VAR"} )	//"Manufatura", "Varejo"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	aAdd( aArea, {AREA_CRM,			STR0001,	STR0020, "CRM"} )	//"Manufatura",	"CRM"
	aAdd( aArea, {AREA_JURIDICO,	STR0001,	STR0023, "JUR"} )	//"Manufatura",	"Jurídico"
	
	If ( lWithout )
		aAdd( aArea, {AREA_WITHOUT,	STR0022,	STR0013, "EDUC"})	//"Sem conceito",	"Educacional"
	EndIf		
return aArea

//---------------------------------------------------------------------------------
/*/{Protheus.doc} BIXSelAreas
Seleciona as áreas para agendamento de extração. 

@param cArea, caracter, Lista de áreas selecionadas separadas por vírgula. 
@return lOk, lógico, Indica se foi selecionada alguma área. 

@author  Valdiney V GOMES
@version P11
@since   21/06/2016         	
/*/
//---------------------------------------------------------------------------------
Function BIXSelAreas( cArea )	
	Local oDialog		:= Nil
	Local oBrowse		:= Nil
	Local aArea			:= BIXAreas()
	Local aMark			:= {}
	Local aReturn		:= {}
	Local aMarked		:= {}
	Local nArea			:= 0
	Local nMark			:= 0
	Local lOk			:= .F. 
	Local lMarked		:= .F. 
	Local bMark			:= { || aMark[oBrowse:nAt][1] := ! aMark[oBrowse:nAt][1] } 
	Local bOK  	   		:= { || lOk := .T., oDialog:End() }
	Local bCancel  		:= { || oDialog:End() } 
	Local bHeaderClick	:= { || BIXMarkAll( aMark, 2 ), oBrowse:Refresh() } 
	
	Default cArea		:= ""

	//-------------------------------------------------------------------
	// Recupera as áreas selecionadas na tela de parâmetros. 
	//-------------------------------------------------------------------
	aMarked	:= aBIToken( cArea, ",", .F. )

	//-------------------------------------------------------------------
	// Recupera a lista de áreas. 
	//-------------------------------------------------------------------
	For nArea := 1 To Len( aArea )
		lMarked := ! Empty( aScan( aMarked, { |x| AllTrim( x ) == aArea[nArea][1] } ) )
		aAdd( aMark, { lMarked, aArea[nArea][1], aArea[nArea][2], aArea[nArea][3] } )
	Next nArea

	//------------------------------------------------------------------- 
	// Monta a lista de áreas. 
	//-------------------------------------------------------------------                     
	DEFINE DIALOG oDialog TITLE STR0008 FROM 050, 150 TO 400,600 PIXEL  //"Áreas"
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aMark NO REPORT NO LOCATE NO CONFIG OF oDialog 
			ADD MARKCOLUMN oColumn DATA { || If( aMark[oBrowse:nAt][1], "LBOK", "LBNO" ) } DOUBLECLICK bMark HEADERCLICK bHeaderClick OF oBrowse 
        	ADD COLUMN oColumn DATA {|| aMark[oBrowse:nAt, 4] } TITLE STR0010 SIZE 10 OF oBrowse // "Área" 
        ACTIVATE FWBROWSE oBrowse
	ACTIVATE DIALOG oDialog CENTERED ON INIT EnChoiceBar( oDialog, bOK, bCancel, .F.,{},,,.F.,.F.,.F.,.T., .F. )

	//------------------------------------------------------------------- 
	// Recupera as áreas selecionadas na tela de seleção. 
	//-------------------------------------------------------------------  	
	If ( lOk )
		For nMark := 1 To Len( aMark )
			If ( aMark[nMark][1] )
				aAdd( aReturn, aMark[nMark][2] )
			EndIf 
		Next nMark	
	EndIf 
		
	//------------------------------------------------------------------- 
	// Retorna a lista de áreas selecionadas. 
	//------------------------------------------------------------------- 	
	cArea := PadR ( cBIConcatWSep( ",", aReturn ), 99 )
Return lOk
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidArea
Valida area digitada no pergunte

@protected
@author  BI TEAM
@version P12
@since   09/02/2011
@return .F. caso inválido
	
/*/
//-------------------------------------------------------------------
function BIXValidArea()
return BIXVldArea()

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVerifPeriodo
Verifica o tipo de filtro de período selecionado para considerar
parâmetros de data

@protected
@author  BI TEAM
@version P12
@since   10/02/2011
@return .F. caso inválido
	
/*/
//-------------------------------------------------------------------
function BIXVerifPeriodo()
return BIXVerPeriodo() 