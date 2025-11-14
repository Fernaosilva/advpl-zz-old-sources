#include "RU01S01.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "FWBROWSE.CH"

/*/{Protheus.doc} RU01S01

Putting into Operation / Storno - Query history log (F43)

@param		None
@return		None
@author 	Fabio Cazarini
@since 		16/02/2017
@version 	1.0
@project	MA3
/*/
function RU01S01()
Local oBrowHis 	as Object
Local oButHis 	as Object
Local oColHis 	as Object
Local oDlgHis	as Object
Local cQuery	as Char

Private bTrackCtb	as block

bTrackCtb	:= { || TrackCtb(TRB->RECF43), oBrowHis:Refresh(.T.) }

cQuery := "SELECT "
cQuery += "			F43.F43_FILIAL, "
cQuery += "			F43.F43_TIPO, "
cQuery += "			F43.F43_DATA, "
cQuery += "			F43.F43_HORA, "
cQuery += "			F43.F43_USER, "
cQuery += "			F43.F43_OPER, "
cQuery += "			F43.R_E_C_N_O_ AS RECF43 "
cQuery += "FROM " + RetSQLName("F43") + " F43 " 
cQuery += "WHERE 	F43.F43_FILIAL = '" + SN1->N1_FILIAL + "' "
cQuery += "		AND F43.F43_SN3KEY LIKE '" + SN1->( N1_CBASE+N1_ITEM ) + "%' "
cQuery += "		AND F43.D_E_L_E_T_ = ' ' "

//-------------------------------------------------------------------
// Define browse window
//-------------------------------------------------------------------
DEFINE MSDIALOG oDlgHis FROM 0,0 TO 600,1000 PIXEL Title STR0001//"Putting into Operation - History"

//-------------------------------------------------------------------
// Define browse
//-------------------------------------------------------------------
DEFINE FWFORMBROWSE oBrowHis DATA QUERY ALIAS "TRB" QUERY cQuery OF oDlgHis

//-------------------------------------------------------------------
// add buttons
//-------------------------------------------------------------------
ADD BUTTON oButHis TITLE STR0002 	ACTION 'Eval(bTrackCtb)' OF oBrowHis//"Accounting Tracker"

//-------------------------------------------------------------------
// add columns
//-------------------------------------------------------------------
//ADD COLUMN oColHis DATA { || F43_FILIAL } 			TITLE STR0003 				OF oBrowHis//"Branch"
ADD COLUMN oColHis DATA { || F43_TIPO } 			TITLE STR0004 			OF oBrowHis//"Asset Type"
ADD COLUMN oColHis DATA { || STOD(F43_DATA) } 		TITLE STR0005 			OF oBrowHis//"Entry Date"
ADD COLUMN oColHis DATA { || F43_HORA } 			TITLE STR0006 		SIZE 08 OF oBrowHis//"Time"
ADD COLUMN oColHis DATA { || UsrRetName(F43_USER) } TITLE STR0007 		SIZE 15	OF oBrowHis		//"User"
ADD COLUMN oColHis DATA { || RetOper(F43_OPER) }	TITLE STR0008 	SIZE 22	OF oBrowHis//"Tp. Oper."

//-------------------------------------------------------------------
// Activate browse
//-------------------------------------------------------------------
ACTIVATE FWFORMBROWSE oBrowHis
	
//-------------------------------------------------------------------
// Activate window
//-------------------------------------------------------------------
ACTIVATE MSDIALOG oDlgHis CENTERED
	
return


//-----------------------------------------------------------------------
/*/{Protheus.doc} RetOper

Return operatio description

@param		cOperation - 	'P' = Process Put in Operation
							'S' = Process Storno
@return		None
@author 	Fabio Cazarini
@since 		20/02/2017
@version 	1.0
@project	MA3
/*/
//-----------------------------------------------------------------------
Static function RetOper( cOperation as Char )
Return Iif(cOperation=="P",STR0009,Padr(STR0010,22))//"Putting Into Operation"//"Storno"


//-----------------------------------------------------------------------
/*/{Protheus.doc} TrackCtb

Accountings postings tracker

@param		nRecOri	-	Recno table
@return		None
@author 	Fabio Cazarini
@since 		20/02/2017
@version 	1.0
@project	MA3
/*/
//-----------------------------------------------------------------------
Static function TrackCtb( nRecOri as Numeric )
Local aArea as Array

aArea 		:= GetArea()

DbSelectArea("F43")
F43->( DbGoTo(nRecOri) )

DbSelectArea("SN3")
DbSetOrder(1) // N3_FILIAL+N3_CBASE+N3_ITEM+N3_TIPO+N3_BAIXA+N3_SEQ                                                                                                              
If DbSeek( F43->F43_FILIAL + Alltrim(F43->F43_SN3KEY) ) 
	CTBC662("F43", nRecOri)	// Alias F43 to identify Putting into Operation
Else
	Help(" ",1,"NAOLANC",,STR0011,1,0)	//"Balances and Amounts record not found"
Endif

RestArea( aArea)

Return

//merge branch 12.1.19