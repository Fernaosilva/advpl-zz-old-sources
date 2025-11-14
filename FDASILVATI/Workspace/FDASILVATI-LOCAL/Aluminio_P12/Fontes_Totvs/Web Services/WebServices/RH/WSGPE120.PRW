#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE PAGE_LENGTH 10


Function WSGPE120()
Return

WSSTRUCT TVacationNotice
	WSDATA CompanyName					As String
	WSDATA CompanyState					As String
	WSDATA CNPJ							As String
	WSDATA Branch						As String
	WSDATA EmployeeRegistration			As String
	WSDATA EmployeeName					As String
	WSDATA FunctionDescription			As String
	WSDATA AdmissionDate				As Date
	WSDATA LaborCardNumber				As String
	WSDATA LaborCardSeries				As String	
	WSDATA LaborCardState				As String		
	WSDATA CPF							As String
	WSDATA Identity						As String
	WSDATA NoticeType                   AS String

	WSDATA OverdueDate					As Date
	WSDATA EnjoymentStartDate			As Date	
	WSDATA EnjoymentEndDate				As Date
	WSDATA AcquisitiveStartDate			As Date
	WSDATA AcquisitiveEndDate			As Date
	WSDATA ReceiptDate					As Date
	WSDATA NoticeDate					As Date
	
	WSDATA PecuniaryAllowance			as Integer
	WSDATA PaydLeave					as Integer
	WSDATA PaydLeaveFollow				as Integer

	WSDATA IRRFDependents				As Integer
	WSDATA BankName						As String
	WSDATA BankAgency					As String
	WSDATA BankAccount					As String

	WSDATA Logo							As String  Optional
	
	WSDATA Itens						As Array Of TVacationNoticeItem OPTIONAL
ENDWSSTRUCT

WSSTRUCT TVacationNoticeList
	WSDATA EnjoymentStartDate		AS Date
	WSDATA EnjoymentEndDate			AS Date	
	WSDATA AcquisitiveStartDate		AS Date
	WSDATA AcquisitiveEndDate		AS Date	
	WSDATA NoticeType				AS String	
	WSDATA PecuniaryAllowance		AS Integer
ENDWSSTRUCT

WSSTRUCT TVacationNoticeItem
	WSDATA Code					As String
	WSDATA Description			As String
	WSDATA Reference			As Float
	WSDATA Revenue				As Float
	WSDATA Discount				As Float
ENDWSSTRUCT

WSSTRUCT TVacationNoticeBrowse
	WSDATA Itens		AS Array Of TVacationNoticeList	OPTIONAL
	WSDATA PagesTotal	AS Integer 							OPTIONAL
ENDWSSTRUCT


	
WSSERVICE RHVacationNotice DESCRIPTION "Aviso de Férias"
	WSDATA Branch			AS String
	WSDATA Registration		AS String
	WSDATA Messages			As String

	WSDATA AcquisitiveStartDate		AS Date
	WSDATA AcquisitiveEndDate		AS Date	OPTIONAL
	WSDATA EnjoymentStartDate		AS Date
	WSDATA EnjoymentEndDate			AS Date	OPTIONAL
	
	WSDATA VacationNoticeBrowse		As TVacationNoticeBrowse
	WSDATA VacationNotice			AS TVacationNotice
	
	WSDATA CurrentPage				As Integer	OPTIONAL
	WSDATA FilterField  			As String	OPTIONAL
	WSDATA FilterValue				As String	OPTIONAL
	WSDATA PecuniaryAllowance		As Integer  OPTIONAL
	WSDATA NoticeType				As String   OPTIONAL

	WSMETHOD BrowseVacationNotice	DESCRIPTION "Método de consulta ao aviso de férias calculadas ou programadas"
	WSMETHOD GetVacationNotice		DESCRIPTION "Método para consulta dos dados do aviso de férias"
//	WSMETHOD GetMessage				DESCRIPTION "Criação de Mensagem Padrão"	
ENDWSSERVICE                                  


WSMETHOD BrowseVacationNotice;
WSRECEIVE Branch, Registration, CurrentPage, FilterField, FilterValue;
WSSEND VacationNoticeBrowse;
WSSERVICE RHVacationNotice
	Local aDataAux	:= {}
	Local cQuery:= GetNextAlias()
	Local cBranch := xFilial("SRH", Self:Branch)
	Local cRegistration:= Self:Registration
	Local dDataAux		:= CtoD("")
	
	BEGINSQL ALIAS cQuery
        COLUMN RH_DATABAS AS DATE
        COLUMN RH_DBASEAT AS DATE
        COLUMN RH_DATAINI AS DATE
        COLUMN RH_DATAFIM AS DATE
        	      
		SELECT 
			SRH.RH_DATABAS,
			SRH.RH_DBASEAT,
			SRH.RH_DATAINI,
			SRH.RH_DATAFIM,
			SRH.RH_DABONPE
		FROM 
			%Table:SRH% SRH
		WHERE 
			SRH.RH_FILIAL = %Exp:cBranch% AND 
			SRH.RH_MAT = %Exp:cRegistration% AND
			SRH.RH_DATAFIM >= %Exp:dDataBase% AND
			SRH.%NotDel%
		ORDER BY
			SRH.RH_DATABAS DESC		 
	ENDSQL
	   
	Self:VacationNoticeBrowse:= WSClassNew("TVacationNoticeBrowse")
	Self:VacationNoticeBrowse:Itens := {}
	Self:VacationNoticeBrowse:PagesTotal := 0
	
	While !(Eof())
	
		aAdd(aDataAux,{DtoS((cQuery)->RH_DATABAS)+DtoS((cQuery)->RH_DBASEAT)})
	
		oItem:= WSClassNew("TVacationNoticeList")
		oItem:AcquisitiveStartDate	:= (cQuery)->RH_DATABAS
		oItem:AcquisitiveEndDate	:= (cQuery)->RH_DBASEAT
		oItem:EnjoymentStartDate	:= (cQuery)->RH_DATAINI
		oItem:EnjoymentEndDate		:= (cQuery)->RH_DATAFIM
		oItem:PecuniaryAllowance	:= (cQuery)->RH_DABONPE
		oItem:NoticeType			:= "F"
	
		aAdd(Self:VacationNoticeBrowse:Itens, oItem)
		
		(cQuery)->(DBSkip())
	EndDo
	
	(cQuery)->(DBCloseArea())

	//Busca programação de férias	
	BEGINSQL ALIAS cQuery
        COLUMN RF_DATABAS AS DATE
        COLUMN RF_DATAINI AS DATE
        COLUMN RF_DATINI2 AS DATE
        COLUMN RF_DATINI3 AS DATE
        	      
		SELECT 
			SRF.RF_DATABAS,
			SRF.RF_DATAINI,
			SRF.RF_DATINI2,
			SRF.RF_DATINI3,
			SRF.RF_DFEPRO1,
			SRF.RF_DFEPRO2,
			SRF.RF_DFEPRO3,
			SRF.RF_DABPRO1,
			SRF.RF_DABPRO2,
			SRF.RF_DABPRO3
		FROM 
			%Table:SRF% SRF
		WHERE 
			SRF.RF_FILIAL = %Exp:cBranch% AND 
			SRF.RF_MAT = %Exp:cRegistration% AND
			SRF.%NotDel%
	ENDSQL
	
	While !(Eof())
		dDataAux := fCalcFimAq((cQuery)->RF_DATABAS)
		
		//Se já existir férias calculadas para o periodo, não exibe o aviso da programação.
		If Ascan(aDataAux,{ |x| x[1] = DtoS((cQuery)->RF_DATABAS) + DtoS(dDataAux) }) > 0
			(cQuery)->(DBSkip())
			Loop
		EndIf		
	
		If !Empty((cQuery)->RF_DATAINI)
			oItem:= WSClassNew("TVacationNoticeList")
			oItem:AcquisitiveStartDate	:= (cQuery)->RF_DATABAS
			oItem:AcquisitiveEndDate	:= dDataAux
			oItem:EnjoymentStartDate	:= (cQuery)->RF_DATAINI
			oItem:EnjoymentEndDate		:= (cQuery)->RF_DATAINI + ((cQuery)->RF_DFEPRO1 - 1) 
			oItem:PecuniaryAllowance	:= (cQuery)->RF_DABPRO1
			oItem:NoticeType			:= "P"
		
			aAdd(Self:VacationNoticeBrowse:Itens, oItem)
		ElseIf !Empty((cQuery)->RF_DATINI2)
			oItem:= WSClassNew("TVacationNoticeList")
			oItem:AcquisitiveStartDate	:= (cQuery)->RF_DATABAS
			oItem:AcquisitiveEndDate	:= dDataAux
			oItem:EnjoymentStartDate	:= (cQuery)->RF_DATINI2
			oItem:EnjoymentEndDate		:= (cQuery)->RF_DATINI2 + ((cQuery)->RF_DFEPRO2 - 1) 
			oItem:PecuniaryAllowance	:= (cQuery)->RF_DABPRO2
			oItem:NoticeType			:= "P"
		
			aAdd(Self:VacationNoticeBrowse:Itens, oItem)		
		ElseIf !Empty((cQuery)->RF_DATINI3)
			oItem:= WSClassNew("TVacationNoticeList")
			oItem:AcquisitiveStartDate	:= (cQuery)->RF_DATABAS
			oItem:AcquisitiveEndDate	:= dDataAux
			oItem:EnjoymentStartDate	:= (cQuery)->RF_DATINI3
			oItem:EnjoymentEndDate		:= (cQuery)->RF_DATINI3 + ((cQuery)->RF_DFEPRO3 - 1) 
			oItem:PecuniaryAllowance	:= (cQuery)->RF_DABPRO3
			oItem:NoticeType			:= "P"
		
			aAdd(Self:VacationNoticeBrowse:Itens, oItem)
		EndIf		
		(cQuery)->(DBSkip())
	EndDo
	
	(cQuery)->(DBCloseArea())		
		
Return .T.


WSMETHOD GetVacationNotice;
WSRECEIVE Branch, Registration, AcquisitiveStartDate, AcquisitiveEndDate, EnjoymentStartDate, EnjoymentEndDate, PecuniaryAllowance, NoticeType;
WSSEND VacationNotice;
WSSERVICE RHVacationNotice
	Local aInfo

	If !fInfo(@aInfo, Self:Branch)
		Return .F.
	Endif
	
	DBSelectArea("SRA")
	DBSetOrder(1)

	If !DBSeek(xFilial("SRA", Self:Branch) + Self:Registration)
		Return .F.
	Endif

	Self:VacationNotice := WSClassNew("TVacationNotice")

	Self:VacationNotice:CompanyName		:= AllTrim(aInfo[3])
	Self:VacationNotice:CompanyState	:= AllTrim(aInfo[5])
	Self:VacationNotice:CNPJ			:= aInfo[8]
	Self:VacationNotice:Branch			:= Self:Branch
	Self:VacationNotice:Logo			:= RetLogoemp(.T.,cEmpAnt,Self:Branch)
	Self:VacationNotice:EmployeeRegistration	:= SRA->RA_MAT
	
	If ! Empty(SRA->RA_NOMECMP)
		Self:VacationNotice:EmployeeName			:= AllTrim(SRA->RA_NOMECMP) //nome completo
	Else
		Self:VacationNotice:EmployeeName			:= AllTrim(SRA->RA_NOME) //nome
	EndIf
		
	
	
	Self:VacationNotice:AdmissionDate			:= SRA->RA_ADMISSA

	Self:VacationNotice:LaborCardNumber			:= SRA->RA_NUMCP  
	Self:VacationNotice:LaborCardSeries			:= SRA->RA_SERCP  
	Self:VacationNotice:LaborCardState			:= SRA->RA_UFCP   

	Self:VacationNotice:CPF						:= SRA->RA_CIC
	Self:VacationNotice:Identity				:= SRA->RA_RG
	Self:VacationNotice:IRRFDependents			:= Val(SRA->RA_DEPIR)
	
	Self:VacationNotice:BankName				:= Alltrim(Posicione("SA6", 1, xFilial("SA6", Self:Branch) + SRA->RA_BCDEPSA, "SA6->A6_NOME"))
	Self:VacationNotice:BankAgency				:= Alltrim(Posicione("SA6", 1, xFilial("SA6", Self:Branch) + SRA->RA_BCDEPSA, "SA6->A6_AGENCIA"))
	Self:VacationNotice:BankAccount				:= SRA->RA_CTDEPSA
	
	Self:VacationNotice:NoticeType				:= Self:NoticeType

	DBSelectArea("SRH")
	DBSetOrder(1)	//RH_FILIAL,RH_MAT,RH_DATABAS,RH_DATAINI

	If Self:NoticeType == "F"
		If SRH->(DBSeek(xFilial("SRH", Self:Branch) + Self:Registration + DTOS(Self:AcquisitiveStartDate) + DTOS(Self:EnjoymentStartDate)))
		
			Self:VacationNotice:OverdueDate				:= SRH->RH_DBASEAT
			Self:VacationNotice:EnjoymentStartDate		:= SRH->RH_DATAINI
			Self:VacationNotice:EnjoymentEndDate		:= SRH->RH_DATAFIM
			
		   	Self:VacationNotice:ReceiptDate				:= SRH->RH_DTRECIB
		   	Self:VacationNotice:NoticeDate				:= SRH->RH_DTAVISO
			Self:VacationNotice:AcquisitiveStartDate	:= SRH->RH_DATABAS
			Self:VacationNotice:AcquisitiveEndDate		:= SRH->RH_DBASEAT  
			
			Self:VacationNotice:PecuniaryAllowance		:= SRH->RH_DABONPE
			Self:VacationNotice:PaydLeaveFollow			:= SRH->RH_DIALRE1
			Self:VacationNotice:PaydLeave				:= SRH->RH_DIALREM
		
			Self:VacationNotice:FunctionDescription		:= fGetFunction(SRH->RH_DTRECIB)
			
			Self:VacationNotice:Itens:= {}
		
		EndIf
	Else
		Self:VacationNotice:OverdueDate				:= Self:AcquisitiveEndDate
		Self:VacationNotice:EnjoymentStartDate		:= Self:EnjoymentStartDate
		Self:VacationNotice:EnjoymentEndDate		:= Self:EnjoymentEndDate
		
		Self:VacationNotice:AcquisitiveStartDate	:= Self:AcquisitiveStartDate
		Self:VacationNotice:AcquisitiveEndDate		:= Self:AcquisitiveEndDate
		
		Self:VacationNotice:ReceiptDate				:= DataValida(DataValida(Self:EnjoymentStartDate-1,.F.)-1,.F.)
		Self:VacationNotice:NoticeDate				:= Self:EnjoymentStartDate - 30  
		
		Self:VacationNotice:PecuniaryAllowance		:= Self:PecuniaryAllowance
		
		Self:VacationNotice:PaydLeaveFollow			:= 0
		Self:VacationNotice:PaydLeave				:= 0		
	
		Self:VacationNotice:FunctionDescription		:= Alltrim(Posicione("SRJ", 1, xFilial("SRJ", SRA->RA_FILIAL) + SRA->RA_CODFUNC, "SRJ->RJ_DESC"))
		
		Self:VacationNotice:Itens:= {}
	
	EndIf
Return .T.
/*

Static Function BuildItens(oVacationNotice, cBranch, cRegistration, dDataRef)
	Local cQuery:= GetNextAlias()
	Local cTipo
	Local aCodFol
	        
	If !Fp_CodFol(@aCodFol, cBranch)
		Return
	EndIf
			
	BEGINSQL ALIAS cQuery
		COLUMN RR_HORAS AS NUMERIC(6,2)
		COLUMN RR_VALOR AS NUMERIC(12,2)		

		SELECT 
			SRR.RR_PD,
			SRR.RR_HORAS,
			SRR.RR_VALOR
		FROM 
			%Table:SRR% SRR
		WHERE 
			SRR.RR_FILIAL = %Exp:cBranch% AND 
			SRR.RR_MAT = %Exp:cRegistration% AND
			SRR.RR_DATA = %Exp:dDataRef% AND
			SRR.%NotDel%
	ENDSQL
		  
	While !Eof()
		If (cQuery)->RR_PD == aCodFol[102, 1] .OR.;
		   (cQuery)->RR_PD == aCodFol[126, 1]
			(cQuery)->(DBSkip())
			Loop
		EndIf
	
		cTipo:= PosSrv((cQuery)->RR_PD, cBranch, "RV_TIPOCOD", 1)

		If cTipo == "1"
			AddRevenue(oVacationNotice, (cQuery)->RR_PD, (cQuery)->RR_HORAS, (cQuery)->RR_VALOR)
		ElseIf cTipo == "2"
			AddDiscount(oVacationNotice, (cQuery)->RR_PD, (cQuery)->RR_HORAS, (cQuery)->RR_VALOR)
		EndIf

		(cQuery)->(DBSkip())
	EndDo

	(cQuery)->(DBCloseArea())		
Return

Static Function fGetSalary(dDataRef)
	Local nSalario:= fBuscaSal(dDataRef, NIL, NIL, .F.)

	IF (nSalario == 0)
		nSalario := SRA->RA_SALARIO
	EndIf
Return nSalario

Static Function AddRevenue(oVacationNotice, cAllowance, nReference, nValue)
	Local oItem:= WSClassNew("TVacationNoticeItem")
	oItem:Code			:= cAllowance
	oItem:Description	:= PosSrv(cAllowance, oVacationNotice:Branch, "RV_DESC", 1)
	oItem:Reference		:= nReference
	oItem:Revenue		:= nValue
	oItem:Discount		:= 0	
	AAdd(oVacationNotice:Itens, oItem)
	
	oVacationNotice:RevenueTotal += nValue
Return

Static Function AddDiscount(oVacationNotice, cAllowance, nReference, nValue)
	Local oItem:= WSClassNew("TVacationNoticeItem")
	oItem:Code			:= cAllowance
	oItem:Description	:= PosSrv(cAllowance, oVacationNotice:Branch, "RV_DESC", 1)
	oItem:Reference		:= nReference
	oItem:Revenue		:= 0
	oItem:Discount		:= nValue
	
	AAdd(oVacationNotice:Itens, oItem)
	
	oVacationNotice:DiscountTotal += nValue
Return

WSMETHOD GetMessage WSRECEIVE Branch WSSEND Messages WSSERVICE RHVacationNotice

Local lRet    	  := .T.                         
Local lValid  	  := .F.                         
Local cMsg 		  := ""
Local cCodTab	  := "S045"
Local cBranch	  := xFilial("RCC", Self:Branch)
//Local cTeste		:= Substr(Branch, 1, 4) 

    DbSelectArea("RCC")
    DbSetOrder(1)
    If DbSeek(cBranch + cCodTab)
		If Empty(RCC->RCC_CONTEU)  
			::Messages:= ""
		Else	
			::Messages:= Alltrim(RCC->RCC_CONTEU)
		EndIf	
	EndIf		

Return lRet
*/
Static Function fGetFunction(dDataRef)

Local aArea		:= GetArea()
Local aAreaSR7	:= SR7->( GetArea() )
Local aStruSR7	:= {}
Local cAliasSR7 := "SR7"
Local cDesc 	:= ""
Local cQuery    := "" 
Local lQuery    := .F.
Local nX		:= 0

#IFDEF TOP
	lQuery 		:= .T.
	aStruSR7  	:= SR7->(dbStruct())
	cAliasSR7 	:= "QSR7"
	cQuery 		:= "SELECT * "
	cQuery 		+= "FROM " + RetSqlName("SR7") + " SR7 "
	cQuery 		+= "WHERE SR7.R7_FILIAL='" + SRA->RA_FILIAL + "' AND "
	cQuery 		+= "SR7.R7_MAT='" + SRA->RA_MAT + "' AND "
	cQuery 		+= "SR7.D_E_L_E_T_ = ' ' "
	cQuery 		+= "ORDER BY " + SqlOrder(SR7->(IndexKey()))
	cQuery 		:= ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry(Nil, Nil, cQuery), cAliasSR7, .T., .T.)

	For nX := 1 To Len(aStruSR7)
		If ( aStruSR7[nX][2] != "C" )
			TcSetField(cAliasSR7, aStruSR7[nX][1], aStruSR7[nX][2], aStruSR7[nX][3], aStruSR7[nX][4])
		EndIf
	Next nX
#ELSE
	dbSelectArea("SR7")
	SR7->( dbSetOrder( RetOrdem( "SR7", "R7_FILIAL+R7_MAT+DTOS(R7_DATA)+R7_SEQ+R7_TIPO" ) ) )
	SR7->( dbSeek(SRA->RA_FILIAL + SRA->RA_MAT) )
#ENDIF

While !Eof() .And. (cAliasSR7)->R7_FILIAL + (cAliasSR7)->R7_MAT == SRA->RA_FILIAL + SRA->RA_MAT .And. (cAliasSR7)->R7_DATA <= dDataRef
	cDesc := Alltrim(Posicione("SRJ", 1, xFilial("SRJ", (cAliasSR7)->R7_FILIAL) + (cAliasSR7)->R7_FUNCAO, "SRJ->RJ_DESC"))
	dbSkip()
Enddo

If ( lQuery )
	dbSelectArea(cAliasSR7)
	dbCloseArea()
	dbSelectArea("SR7")
EndIf

RestArea( aAreaSR7 )
RestArea( aArea )

IF Empty(cDesc)
	cDesc := Alltrim(Posicione("SRJ", 1, xFilial("SRJ", SRA->RA_FILIAL) + SRA->RA_CODFUNC, "SRJ->RJ_DESC"))
EndIf

Return(cDesc)