#INCLUDE "PROTHEUS.CH" 
#INCLUDE "CRMA470.CH"
#INCLUDE "CRMDEF.CH"


//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA470

Rotina que faz a chamada para o cadastro de contatos  

@sample		CRMA470( cVisao )

@param		cVisao - Nome da visão a ser aberta inicialmente no browse 

@return		Nenhum

@author		Thiago Tavares
@since		19/05/2014
@version	P12
/*/
//------------------------------------------admin------------------------------------
Function CRMA470( cVisao , aFilter)

Local aAddFil  := {}
Local cFilPri  := CRMXFilEnt( "SU5", .T. )
Local nX := 0

Default cVisao  := ""
Default aFilter := {}

ProcRegua( 0 ) 
IncProc( STR0001 )   // "Só um momento, localizando os contatos..." 


If !Empty( cFilPri )
	aAdd( aAddFil, { STR0002, cFilPri, .T., .T., "AO4", /*lFilterAsk*/, /*aFilParser*/, "AO4_FILENT" } ) 	// "Filtro CRM"
EndIf	

If !Empty(aFilter)
	For nX := 1 To Len(aFilter)
		aAdd( aAddFil, {aFilter[nX][ADDFIL_TITULO], aFilter[nX][ADDFIL_EXPR], aFilter[nX][ADDFIL_NOCHECK],;
						  aFilter[nX][ADDFIL_SELECTED], aFilter[nX][ADDFIL_ALIAS], aFilter[nX][ADDFIL_FILASK], aFilter[nX][ADDFIL_FILPARSER], aFilter[nX][ADDFIL_ID] } )
	Next nX
EndIf

TMKA070(/*aRotAuto*/, /*nOpc*/, /*xAutoAGA*/, /*xAutoAGB*/, /*xPrefSU5*/, /*cFilDef*/, aAddFil, cVisao) 
		 
Return Nil



//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

MenuDef - Operações que serão utilizadas pela aplicação

@return   	aRotina - Array das operações

@author		Vendas CRM
@since		15/05/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()

Private aRotina := StaticCall( TMKA070 , MENUDEF )

Return( aRotina )