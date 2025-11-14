#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE PAGE_LENGTH 10

Function WSGPE080()
Return

WSSTRUCT TAnnualReceiptsList
	WSDATA Company		As String
	WSDATA Branch		As String
	WSDATA TaxYear		As String
	WSDATA DMRelease	As String
	WSDATA DMReport		As String
	WSDATA Responsible	As String
	WSDATA InformeOK	as boolean
ENDWSSTRUCT

WSSTRUCT TAnnualReceiptsBrowse
	WSDATA Itens		AS Array Of TAnnualReceiptsList	OPTIONAL
	WSDATA PagesTotal	AS Integer 						OPTIONAL
ENDWSSTRUCT

WSSERVICE RHAnnualReceipts DESCRIPTION "Informe de Rendimento"
	WSDATA WsNull   	   		As String	OPTIONAL
	WSDATA Branch				As String
	WSDATA Registration			As String
	WSDATA Type					As Integer

	WSDATA CurrentPage			As Integer	OPTIONAL
	WSDATA FilterField  		As String	OPTIONAL
	WSDATA FilterValue			As String	OPTIONAL
	
	WSDATA TaxYear   	   		As String	OPTIONAL				
	WSDATA DMRelease   	   		As String	OPTIONAL
	WSDATA DMReport   	   		As String	OPTIONAL
	WSDATA Responsible   	   	As String	OPTIONAL
	
	WSDATA ContHtml				AS String	OPTIONAL
	
	WSDATA AnnualReceiptsBrowse	As TAnnualReceiptsBrowse 
	
	
	WSMETHOD BrowseAnnualReceipts	DESCRIPTION "Método de consulta do informe de rendimento disponibilizados"
	WSMETHOD GetAnnualReceipt		DESCRIPTION "Método para consulta o informe de rendimento selecionado"	
ENDWSSERVICE                                  

WSMETHOD BrowseAnnualReceipts;
WSRECEIVE Branch, Registration, CurrentPage, FilterField, FilterValue;
WSSEND AnnualReceiptsBrowse;
WSSERVICE RHAnnualReceipts   
	Local aArea     := GetArea()
	Local aDados	:= {}
	Local aTransf	:= {}	
	Local cARAlias
	Local cFiltro	:= ""
	Local nCont		:= 0
	Local nTamTransf:= 0
	Local nX        := 0

	dbSelectArea("SRA")
	dbSetOrder(1)

	If !dbSeek( Self:Branch + Self:Registration)
		Return .F.
	Endif

	fTransfAll(@aTransf, Nil, Nil, .T.)
	nTamTransf	:= Len(aTransf)

 	If nTamTransf > 0
 		cFiltro += "("
		
		For nCont := 1 To nTamTransf
			If nCont > 1
				cFiltro += " OR "
			EndIf
			cFiltro += " (SR4.R4_FILIAL = '" +aTransf[nCont, 8]+ "'"
			cFiltro += " AND SR4.R4_MAT = '" +aTransf[nCont, 9]+ "') "
		Next nCont
		cFiltro += " OR "				 		
  	EndIf  	

	cFiltro	+= " SR4.R4_FILIAL = '" + Self:Branch + "' AND SR4.R4_MAT = '" + Self:Registration + "'"
	
	If nTamTransf > 0
		cFiltro += ")"
	EndIf

	cFiltro	+= " AND RHX.RHX_FILIAL = '" + xFilial("RHX", Self:Branch) + "'"
	
	If FilterField == "TaxYear" .AND. Len(FilterValue) > 0
		cFiltro	+= " AND RHX.RHX_ANOBAS = '" + FilterValue + "'"
	EndiF
	
	cFiltro := "% " + cFiltro + " %"
		 
	cARAlias:= GetNextAlias()  
	
	BeginSql alias cARAlias
	
		SELECT DISTINCT(SR4.R4_ANO)
			 , RHX.RHX_FILIAL
			 , RHX.RHX_ANOBAS
		     , RHX.RHX_DMLIBE
		     , RHX.RHX_DMINFO
		     , RHX.RHX_RESPON
		  FROM %table:RHX% RHX
    INNER JOIN %table:SR4% SR4
            ON SR4.R4_ANO = RHX.RHX_ANOBAS
         WHERE %exp:cFiltro% 
           AND RHX.%notDel% 
           AND SR4.%notDel%
      ORDER BY RHX_ANOBAS DESC
	EndSql
	
	While (cARAlias)->( !Eof())
		If Date() >= SToD( Soma1((cARAlias)->RHX_ANOBAS) + Substr( (cARAlias)->RHX_DMLIBE, 3, 4) + Substr( (cARAlias)->RHX_DMLIBE, 1, 2) ) 
	
			oItem:= WSClassNew("TAnnualReceiptsList")
			oItem:TaxYear		:= (cARAlias)->RHX_ANOBAS
			oItem:DMRelease		:= Substr((cARAlias)->RHX_DMLIBE,1,2) + "/" + Substr((cARAlias)->RHX_DMLIBE,3,2)
			oItem:DMReport		:= Substr((cARAlias)->RHX_DMINFO,1,2) + "/" + Substr((cARAlias)->RHX_DMINFO,3,2)
			oItem:Responsible	:= (cARAlias)->RHX_RESPON				
			oItem:Branch		:= (cARAlias)->RHX_FILIAL				
			oItem:Company		:= (cARAlias)->RHX_FILIAL
			oItem:InformeOK		:= Date() >= SToD( Soma1((cARAlias)->RHX_ANOBAS) + Substr( (cARAlias)->RHX_DMINFO, 3, 4) + Substr( (cARAlias)->RHX_DMINFO, 1, 2) )
			AAdd(Self:AnnualReceiptsBrowse:Itens, oItem)
		
		EndIf	

		(cARAlias)->( dbSkip() )
	EndDo 
	(cARAlias)->( dbCloseArea() )
	RestArea(aArea)
	  		
Return .T.

WSMETHOD GetAnnualReceipt;
WSRECEIVE Branch, Registration, TaxYear, DMRelease, DMReport, Responsible;
WSSEND ContHtml;
WSSERVICE RHAnnualReceipts
	Local lTerminal	:= .T.
	Local lPortal	:= .T.
	Local lRet		:= .F.
	Local cARAlias
	Local aArea		:= GetArea()
	Private cNomeResp := Responsible 	
	
	cARAlias:= GetNextAlias()  
	
	BeginSql alias cARAlias
	
		SELECT  RHX.RHX_FILIAL
			 , RHX.RHX_ANOBAS
		     , RHX.RHX_DMLIBE
		     , RHX.RHX_DMINFO
		     , RHX.RHX_RESPON
		  FROM %table:RHX% RHX
         WHERE RHX.RHX_FILIAL = %exp:xFilial("RHX", Self:Branch) %
         	AND RHX.RHX_ANOBAS =%exp:self:TaxYear%
           AND RHX.%notDel% 
      ORDER BY RHX_ANOBAS DESC
	EndSql
	
	If !(cARAlias)->(Eof())
		If Date() >= SToD( Soma1((cARAlias)->RHX_ANOBAS) + Substr( (cARAlias)->RHX_DMINFO, 3, 4) + Substr( (cARAlias)->RHX_DMINFO, 1, 2) )
			Self:ContHtml := GPEM580(lTerminal, Branch, Registration, TaxYear, lPortal)
			lRet := .T.
		EndIf
	EndIf
	(cARAlias)->( dbCloseArea() )
	
	If !lRet
		SetSoapFault("GetAnnualReceipt","Informe de rendimento não liberado ainda.")
	EndIf
	
	RestArea(aArea)
Return lRet