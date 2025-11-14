#include "BIXDefs.ch" 
#include "BIXAREAS.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetAreas
Gera array com as areas do stage

@protected
@author  BI TEAM
@version P11 
@since   09/02/2011
@return Array com as areas
	aParam[1] -> Código area  
	aParam[2] -> Segmento
	aParam[3] -> Descrição da area
/*/
//-------------------------------------------------------------------
Function BIXAreas()
	local aLista := {}
	aAdd(aLista, {AREA_COM, 		STR0001,	STR0002})	//"Manufatura",	"Comercial"
	aAdd(aLista, {AREA_CONTROL, 	STR0001,	STR0003}) 	//"Manufatura",	"Controladoria"
	aAdd(aLista, {AREA_FIN, 		STR0001,	STR0004})	//"Manufatura",	"Financeira"
	aAdd(aLista, {AREA_MAT, 		STR0001,	STR0005})	//"Manufatura",	"Materiais"
	aAdd(aLista, {AREA_PROD, 		STR0001,	STR0006})	//"Manufatura",	"Produção"
	aAdd(aLista, {AREA_RH, 			STR0001,	STR0007})	//"Manufatura",	"RH"
	aAdd(aLista, {AREA_PCO,			STR0001,	STR0016})	//"Manufatura",	"PCO" 
return aLista

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSelAreas
Tela para selecionar areas

@author  BI TEAM
@version P11
@since   09/02/2011
@param cRetValue, parâmetros como referencia dos tipos selecionados
/*/
//-------------------------------------------------------------------
function BIXSelAreas(cRetValue)
	Local lRet      := .F.
	Local nOpcA     := 0
	Local nInd      := 0
	Local oBrowse   := Nil
	Local bOK       := { || nOpca := 1, oDlg:End() }
	Local bCancel   := { || oDlg:End() }
	Local aLista    := BIXAreas() 
	Local aValues	:= aBIToken(cRetValue,",",.F.)
	Local aCheck	:= {}

	For nInd := 1 to Len(aLista)
		aAdd( aCheck, Ascan(aValues,{|x| AllTrim(x) == aLista[nInd][1]}) > 0  )
	next

	Define MsDialog oDlg Title STR0008 From 050, 150 To 400,600 Of oMainWnd Pixel  //Selecione as Áreas

	   oBrowse := TcBrowse():New(015,005,220,140,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )

	   oBrowse:AddColumn(TcColumn():New(" ",{ || IF(aCheck[oBrowse:nAt],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
            "@c",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))

	   oBrowse:AddColumn(TcColumn():New(STR0009,{ || OemToAnsi(aLista[oBrowse:nAt,2]) },; //Segmento
            "",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))

	   oBrowse:AddColumn(TcColumn():New(STR0010,{ || OemToAnsi(aLista[oBrowse:nAt,1] + " - " +aLista[oBrowse:nAt,3]) },; //Área
            "",nil,nil,nil,150,.F.,.F.,nil,nil,nil,.F.,nil))

	   oBrowse:SetArray(aLista)
	   oBrowse:bLDblClick := { || aCheck[oBrowse:nAt] := !aCheck[oBrowse:nAt] }
	   oBrowse:bHeaderClick := { |a,b| iif(b == 1,MarkAll(aCheck),), oBrowse:Refresh()}

  	 Activate MSDialog oDlg Centered On Init EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

		If nOpcA == 1
			cRetValue := ""
			For nInd := 1 to Len(aLista)
				If aCheck[nInd]
					If Len(cRetValue) > 0
						cRetValue += ","
					EndIf
					cRetValue += aLista[nInd,1]
				EndIf
			Next nInd
	  		lRet := .T.
		EndIf
		cRetValue := padr(cRetValue,99)
Return lRet

static function MarkAll(aLista)
	local lMark := .f.

	aEval(aLista, {|x| iif (!x, lMark := .t.,)  })
	aEval(aLista, {|x,i| aLista[i] := lMark })
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXValidArea
Valida area digitada no pergunte

@protected
@author  BI TEAM
@version P11
@since   09/02/2011
@return .F. caso inválido

/*/
//-------------------------------------------------------------------
function BIXValidArea()
	local aValue 	:= strTokArr(MV_PAR04,",")
	local nItem 	:= 0
	local lValid 	:= .F.
	local aLista 	:= BIXAreas()          
	local aVerif	:= {}
	local cMsg		:= ""
	   
	If ( Empty( MV_PAR04 ) )
		lValid := .T. 
	EndIf 
	     
	If ! ( lValid )	
		lValid := .T.
		
		For nItem := 1 to len(aValue)                     
			//Verifica se a área já não foi indicada anteriormente
			if (aScan(aVerif, {|x| x == AllTrim(aValue[nItem]) })) > 0
				lValid := .F.		
				cMsg += STR0011 + aValue[nItem] + CRLF //Área duplicada: 
			Else
			  	aAdd(aVerif, aValue[nItem])
			EndIf
			//Verifica se a área indicada está disponível		
			if ( aScan(aLista, {|x| x[1] == AllTrim(aValue[nItem]) }) == 0 )
				lValid := .F.
				cMsg += STR0012 + aValue[nItem] + CRLF //Área inválida: 
			endif
		Next  
	EndIf
	
	//Exibe a mensagem de inconsistência da seleção de área
	If !( lValid )
		APMsgStop(cMsg)
	EndIf      
return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVerifPeriodo
Verifica o tipo de filtro de período selecionado para considerar
parâmetros de data

@protected
@author  BI TEAM
@version P11 
@since   10/02/2011
@return .F. caso inválido
/*/
//-------------------------------------------------------------------
function BIXVerifPeriodo()
	local aValue 	:= MV_PAR01
	local lValid 	:= .T.

	//Verifica se o período é de data específica
	If aValue <> 5
		//Limpa os parâmetros que não serão utilizados
		MV_PAR02 := cTod("//")
		MV_PAR03 := cTod("//")
	EndIf	
return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXListAreas
Retorna em string, o nome da área que está sendo executada no momento

@protected
@author  BI TEAM
@version P11 
@since   06/09/2013
@return cNome
	
/*/
//-------------------------------------------------------------------
Function BIXListAreas()
	Local aLista := {}
	Local cNome  := ""
	Local nI     := 0
	
	aLista := BIXAreas()

	For nI := 1 To Len(aLista)
		If aLista[nI][1] == BIXAreaRunning()
			cNome := aLista[nI][3]
		EndIf
	Next nI
Return cNome