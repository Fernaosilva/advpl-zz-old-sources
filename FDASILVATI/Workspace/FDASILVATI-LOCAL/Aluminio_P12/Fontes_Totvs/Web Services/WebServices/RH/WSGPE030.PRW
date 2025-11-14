#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE PAGE_LENGTH 10 


Function WSGPE030()
Return

WSSTRUCT TPaymentReceipts
	WSDATA CompanyName					As String
	WSDATA CNPJ						As String
	WSDATA Branch						As String
	WSDATA EmployeeRegistration				As String
	WSDATA EmployeeName					As String
	WSDATA FunctionDescription				As String
	WSDATA AdmissionDate				   	As Date
	WSDATA Address						As String
	WSDATA District						As String
	WSDATA ZipCode						As String
	WSDATA City						As String
	WSDATA State						As String
	WSDATA PIS						As String
	WSDATA CPF						As String
	WSDATA Identity						As String
	WSDATA Competence					As String
	WSDATA MonthCompetence				AS Integer
	WSDATA FamilyAllowanceDependents			As Integer
	WSDATA IRRFDependents					As Integer
	WSDATA FixedSalary					As Float
	WSDATA PaymentDate					As Date
	WSDATA BankName						As String
	WSDATA BankAgency					As String
	WSDATA BankAccount					As String
	WSDATA FGTSBase						As Float
	WSDATA MontlyFGTS					As Float				// FGTS do mes
	WSDATA RevenueTotal					As Float				// Total de Proventos
	WSDATA IRRFCalculationBasis				As Float				// Base Cálc. IRRF
	WSDATA Alimony						As Float				// Pensão Alimentícia Judicial
	WSDATA DiscountTotal				    	As Float				// Total de Descontos
	WSDATA INSSSalaryContribution				As Float				// Sal. Contribuição. INSS
	WSDATA ReceivableNetValue 				As Float				// Líquido a Receber
	WSDATA Logo							As String  Optional
	WSDATA Itens						As Array Of TPaymentReceiptsItem OPTIONAL
	WSDATA BirthDate					As Date    				//Data de nascmineto do funcionario
	
ENDWSSTRUCT

WSSTRUCT TPaymentReceiptsList
	WSDATA Year			As Integer
	WSDATA Month		   As Integer
	WSDATA Week			As String
	WSDATA Type	   		As Integer
	WSDATA Archived 	   As Boolean
	WSDATA Branch		   As String
	WSDATA Registration	As String
	WSDATA Emp			AS String
ENDWSSTRUCT

WSSTRUCT TPaymentReceiptsItem
	WSDATA Code					As String
	WSDATA Description			As String
	WSDATA Reference			   As Float
	WSDATA Revenue				As Float
	WSDATA Discount				As Float
ENDWSSTRUCT

WSSTRUCT TPaymentReceiptsBrowse
	WSDATA Itens		         AS Array Of TPaymentReceiptsList	OPTIONAL
	WSDATA PagesTotal	      AS Integer 							OPTIONAL
ENDWSSTRUCT



WSSERVICE RHPaymentReceipts DESCRIPTION "Recibos de Pagamento"
	WSDATA WsNull   	   		   As String	OPTIONAL
	WSDATA Branch				   As String
	WSDATA Registration		   As String
	WSDATA Month				   As Integer
	WSDATA Year					As Integer
	WSDATA Week					As String	OPTIONAL
	WSDATA Type					As Integer
	WSDATA Archived				As Boolean
	WSDATA RHBranch				As String	OPTIONAL
	WSDATA RHReg				As String	OPTIONAL
	WSDATA RHMat				As String OPTIONAL
	WSDATA Company			    As String OPTIONAL

	WSDATA PaymentReceiptsBrowse	As TPaymentReceiptsBrowse
	WSDATA PaymentReceipt			AS TPaymentReceipts
	
	WSDATA CurrentPage				As Integer	OPTIONAL
	WSDATA FilterField  			As String	OPTIONAL
	WSDATA FilterValue				As String	OPTIONAL
	
	WSMETHOD BrowsePaymentReceipts	DESCRIPTION "Método de consulta os recibos de pagamentos disponibilizados"
	WSMETHOD GetPaymentReceipt		DESCRIPTION "Método para consulta dos dados do recibo de pagamento"	
ENDWSSERVICE                                  


WSMETHOD BrowsePaymentReceipts;
WSRECEIVE Branch, Registration, CurrentPage, FilterField, FilterValue, RHMat;
WSSEND PaymentReceiptsBrowse;
WSSERVICE RHPaymentReceipts
	Local cQuery:= GetNextAlias()
	Local cSRCBranch := xFilial("SRC", Self:Branch)
	Local cSRIBranch := xFilial("SRI", Self:Branch)		
	Local cSRDBranch := xFilial("SRD", Self:Branch)	
	Local cRegistration:= Self:Registration   
	Local aCodFol
	Local aVerbas
	Local cVerbas
	Local cWhrSRC
	Local cWhrSRD
	Local cWhrSRI 
	Local aLibDemo := {	Val(getmv("MV_TCFDADT", NIL, "0")),;
						Val(getmv("MV_TCFDFOL", NIL, "0")),;
						Val(getmv("MV_TCFD131", NIL, "0")),;
						Val(getmv("MV_TCFD132", NIL, "0")),;
						Val(getmv("MV_TCFDEXT", NIL, "0")),;
						0,;
						0	}
	Local lMostraRec	:=	.F.
	Local dDataLib	:=	CtoD('')
	Local dDataPag	:=	CtoD('')
	Local nDifData	:=	0
	Local nI		:= 0
	Local nIAux		:= 0
	Local nTamArray	:= 0
	Local aTransf	:= {}
	Local lFiltro	:= !Empty(Self:FilterValue)
	Local cOpReg 	:= SuperGetMv('MV_TCF013A',,'01.02.03.04.05')
	Local cMat 		:= Self:RHMat
	Local nTotHol 	:= SuperGetMv( "MV_TCFQHOL" , NIL , 0)
	Local nQtdHol 	:= 0
	Local lVldHol 	:= .T.
	Local aTransAux  	:= {}
	Local lTransfEmp	:= .F.
	
	DBSelectArea("SRA")
	DBSetOrder(1)

	If !DBSeek(xFilial("SRA", Self:Branch) + cMat)
		Return .T.
	Endif
	
	If !Fp_CodFol(@aCodFol, Self:Branch, .F.)
		Return .T.
	EndIf
	
	aVerbas:= {	{'007', aCodFol[07, 1]},;//Desconto de Adiantamento
				{'047', aCodFol[47, 1]},;//Liquido a Receber
				{'022', aCodFol[22, 1]},;//1¦ Parc. 13§ Sal.
				{'021', aCodFol[21, 1]},;//Liquido 2a. Parc. 13o.
				{'045', aCodFol[45, 1]},;//Prov. Insuficiencia Saldo
				{'010', aCodFol[10, 1]},;//Base I.R. Adto
				{'102', aCodFol[102, 1]}}//Líquido de férias
	cVerbas:= "'" + aVerbas[1,2] + "', '" + aVerbas[2,2] + "', '" + aVerbas[3,2] + "', '" + aVerbas[4,2] +  "', '" + aVerbas[5,2] + "', '" + aVerbas[6,2] + "', '" + aVerbas[7,2] + "'" 
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Carrega Todas as Transferencias Anteriores do Funcionario     ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	fTransfAll(@aTransf,,,.T.)
	nTamArray	:= Len(aTransf)
	
	// - Verifica se houve transferência apenas entre empresas e com troca de matrículas.
	aEval( aTransf , { |x| If( x[1] != x[4] , ( lTransfEmp := .T. ) , NIL ) } )			
	
// - Caso haja transferências entre empresas com troca de matrículas.	
If	lTransfEmp
	
	
	For nIAux := 1 To Len(aTransf)
		
		nPosTransf := aScan(aTransAux, {|x| x[1] == aTransf[nIAux][1]} )
		
		If ( nPosTransf > 0 )
			aAdd(aTransAux[nPosTransf],{aTransf[nIAux][8],aTransf[nIAux][9],"",""})
		Else
			aAdd(aTransAux,{aTransf[nIAux][1],{aTransf[nIAux][8],aTransf[nIAux][9],aTransf[nIAux][12],aTransf[nIAux][4]}})
		EndIf
		
		If nIAux == Len(aTransf)
			nPosTransf := 0
			nPosTransf := aScan(aTransAux, {|x| x[1] == aTransf[nIAux][4]} )
			
			If ( nPosTransf > 0 )
				aAdd(aTransAux[nPosTransf],{aTransf[nIAux][10],aTransf[nIAux][11],"",""})
			Else
				aAdd(aTransAux,{aTransf[nIAux][4],{aTransf[nIAux][10],aTransf[nIAux][11],aTransf[nIAux][12],aTransf[nIAux][4]}})
			EndIf
		
		EndIf
	Next nIAux
	
	// - Passa a lista de dados para a função
	Self:PaymentReceiptsBrowse:= WSClassNew("TPaymentReceiptsBrowse")
	Self:PaymentReceiptsBrowse:Itens := {}
	Self:PaymentReceiptsBrowse:PagesTotal := 0
	
	// - Faz a impressão corretamente para as empresas do funcionário
	fImpTransfEmp(@Self:PaymentReceiptsBrowse,Self:Branch,Self:Registration,Self:FilterField,Self:FilterValue,aTransf,aTransAux,lTransfEmp,lVldHol,lMostraRec,aLibDemo,aVerbas,cVerbas)
		
Else	

	// - Criação do where para Query quando não há transferência entre empresas.
	cWhrSRC := "%"
	cWhrSRD := "%"
	cWhrSRI := "%" 
	
 	If nTamArray > 0
 		cWhrSRC += "("
		cWhrSRD += "("
		cWhrSRI += "(" 
		
		For nI := 1 To nTamArray
			If nI > 1
				cWhrSRC += " OR "
				cWhrSRD += " OR "
				cWhrSRI += " OR "
			EndIf
			
			cWhrSRC += " (SRC.RC_FILIAL = '" +aTransf[nI,8]+ "'"
			cWhrSRC += " AND SRC.RC_MAT = '" +aTransf[nI,9]+ "') "
	        
			cWhrSRD += " (SRD.RD_FILIAL = '"+aTransf[nI,8]+"'"
			cWhrSRD += " AND SRD.RD_MAT = '"+aTransf[nI,9]+"') "
			
			cWhrSRI += " (SRI.RI_FILIAL = '"+aTransf[nI,8]+"'"
			cWhrSRI += " AND SRI.RI_MAT = '"+aTransf[nI,9]+"') "
		Next nI
		
		cWhrSRC += " OR "
		cWhrSRD += " OR "
		cWhrSRI += " OR "					 		
  	EndIf   	
  	
	cWhrSRC += " (SRC.RC_FILIAL = '" +cSRCBranch+ "'"
	cWhrSRC += " AND SRC.RC_MAT = '" +cRegistration+ "') "
        
	cWhrSRD += " (SRD.RD_FILIAL = '"+cSRDBranch+"'"
	cWhrSRD += " AND SRD.RD_MAT = '"+cRegistration+"') "
	
	cWhrSRI += " (SRI.RI_FILIAL = '"+cSRIBranch+"'"
	cWhrSRI += " AND SRI.RI_MAT = '"+cRegistration+"') "
	
	If nTamArray > 0
		cWhrSRC += ")"
		cWhrSRD += ")"
		cWhrSRI += ")"
	EndIf
				
	cWhrSRC += " AND SRC.RC_PD IN (" +cVerbas+ ")" 
	cWhrSRC += " AND SRC.D_E_L_E_T_ = ' '"
	cWhrSRC += " %"	
	
	
	cWhrSRD += " AND SRD.RD_PD IN (" +cVerbas+ ")" 
	cWhrSRD += " AND SRD.D_E_L_E_T_ = ' '"		
	cWhrSRD += " %"

	
	cWhrSRI += " AND SRI.RI_PD IN (" +cVerbas+ ")"
	cWhrSRI += " AND SRI.D_E_L_E_T_ = ' '"		
	cWhrSRI += " %"


	BEGINSQL ALIAS cQuery
        COLUMN RC_DATA as Date
        	      
		SELECT DISTINCT 
			RC_DATA, 
			RC_SEMANA, 
			RC_PD,
			' ' AS RD_DATARQ,
			0 AS ARCHIVED,
			RC_FILIAL AS FILIAL, 
			RC_MAT AS MATRICULA
		FROM 
			%Table:SRC% SRC
		WHERE 
			%exp:cWhrSRC%
		UNION

		SELECT
			RD_DATPGT, 
			RD_SEMANA, 
			RD_PD,
			RD_DATARQ,
			1 AS ARCHIVED, 
			RD_FILIAL AS FILIAL, 
			RD_MAT AS MATRICULA
		FROM 
			%Table:SRD% SRD
		WHERE 
			%exp:cWhrSRD%
		UNION
				
		SELECT  
			RI_DATA,
			'  ', 
			RI_PD,
			' ',
			0 AS ARCHIVED, 
			RI_FILIAL AS FILIAL, 
			RI_MAT AS MATRICULA
		FROM 
			%Table:SRI% SRI
		WHERE 
			%exp:cWhrSRI% 
		ORDER BY 
			1 DESC, 
			2 DESC
	ENDSQL	
EndIf

If !lTransfEmp
	Self:PaymentReceiptsBrowse:= WSClassNew("TPaymentReceiptsBrowse")
	Self:PaymentReceiptsBrowse:Itens := {}
	Self:PaymentReceiptsBrowse:PagesTotal := 0
	
	While (cQuery)->(!Eof() .and. lVldHol)
		oItem:= WSClassNew("TPaymentReceiptsList")
		oItem:Week := (cQuery)->RC_SEMANA
	    oItem:Type := If ( cValToChar( aScan(aVerbas, {|aItemVerba| aItemVerba[2] == (cQuery)->RC_PD } ) ) $ "5*6*7", 2 , aScan(aVerbas, {|aItemVerba| aItemVerba[2] == (cQuery)->RC_PD } ))
	    oItem:Archived := ((cQuery)->ARCHIVED == 1)
	    oItem:Branch := (cQuery)->FILIAL
	    oItem:Registration := (cQuery)->MATRICULA
	    
	    If oItem:Archived
	    	oItem:Year 	:= Val(SubStr((cQuery)->RD_DATARQ,1,4))
	    	oItem:Month := Val(SubStr((cQuery)->RD_DATARQ,5,2))
	    	cMesCorrente := right(Alltrim((cQuery)->RD_DATARQ),2)+ left(Alltrim((cQuery)->RD_DATARQ),4)	
	    Else
	    	cMesCorrente := getmv("MV_FOLMES")
	    	cMesCorrente := right(cMesCorrente,2)+ left(cMesCorrente,4)
	    	oItem:Year 	:= Val(SubStr(cMesCorrente,3,4))
	    	oItem:Month := Val(SubStr(cMesCorrente,1,2))
	    Endif
	    
		// - Empresa utilizada para processamento dos dados.
	    oItem:Emp := cEmpAnt
	    
	    lMostraRec := .F. 
	    If ( oItem:Type == 2 ) 
	    	dDataAux:= fMontaDtTcf(cMesCorrente,aLibDemo[oItem:Type]) 
	      	// Trata o parametro "MV_TCFDFOL" como excecao, pois este parametro indica a quantidade de dias para liberacao 
	      	// do demonstrativo. Os demais parametros, indicam a data inicial de liberacao. 
      	 	lMostraRec 	:= dDataBase >= dDataAux
	      
		Else
			dDataLib	:=	STOD( MesAno((cQuery)->RC_DATA) + STRZERO(aLibDemo[oItem:Type] , 2) )			
			lMostraRec	:= ( dDataBase  >= dDataLib )
		EndIf
		
		If ( lMostraRec )		
			If !lFiltro .Or.;				 
			   ( lFiltro .And. Self:FilterField == "FILIAL" .AND. Self:FilterValue == (cQuery)->FILIAL ) .Or.;
			   ( lFiltro .And. Self:FilterField == "MATRIC" .AND. Self:FilterValue == (cQuery)->MATRICULA )
				If aScan( Self:PaymentReceiptsBrowse:Itens, {|x| AllTrim( cValToChar( x:Month ) ) + AllTrim( cValToChar( x:Year ) ) + AllTrim( x:Week ) + AllTrim( cValToChar( x:Type ) ) == AllTrim( cValToChar( oItem:Month ) ) + AllTrim( cValToChar( oItem:Year ) ) + AllTrim( oItem:Week ) + AllTrim( cValToChar( oItem:Type ) ) } ) == 0
					 If ( cValToChar(oItem:Type) $ cOpReg )
						AAdd(Self:PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 ElseIF (oItem:Type == 6) 
						AAdd(Self:PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 ElseIF (oItem:Type == 7)
					 	AAdd(Self:PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 ElseIF Empty(cOpReg)
					 	AAdd(Self:PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 EndIF
				EndIf
			EndIf
		EndIf

		If nTotHol > 0
    	  //Controla quantidade de holerites
      	  //a serem devolvidos como resposta do serviço 
      	  If nQtdHol >= nTotHol
		     lVldHol := .F.
	      Endif	
		EndIf
		
		(cQuery)->(DBSkip())
	EndDo
		
	(cQuery)->(DBCloseArea())	
EndIf	
Return .T.


WSMETHOD GetPaymentReceipt;
WSRECEIVE Branch, Registration, Month, Year, Week, Type, Archived, RHBranch, RHReg,Company;
WSSEND PaymentReceipt;
WSSERVICE RHPaymentReceipts
	Local aInfo
	Local aTransf	:= {}
	Local dDataRef	:= CToD("01/" + AllTrim(Str(Self:Month)) + "/" + AllTrim(Str(Self:Year)))
	Local dLastData	:= CToD(AllTrim(Str(Last_Day( dDataRef )))+"/" + AllTrim(Str(Self:Month)) + "/" + AllTrim(Str(Self:Year)))
	Local cCodFunc
	Local cDescFunc
	Local lAchouMat := .T.
	Local nCont		:= 0
	Local lRANumEnde:= SRA->( FieldPos( "RA_NUMENDE" ) ) != 0
	Local cEnde		:= ""
	Local lTransfemp := .F.
	Local cAlias  	 := "SRA"
	Local cAliasSRJ  := "SRJ"
	Local cAliasSA6  := "SA6"
	Local cAliasSR3  := "SR3"
	Local cAliasSR7  := "SR7"
	Local cAliasSRC	 := "SRC"
	Local cAliasSRD	 := "SRD"
	Local cAliasSRI  := "SRI"
	Local cAliasSRV	 := "SRV"
	Local cAliasSR1	 := "SR1"
	Local cAliasSRQ	 := "SRQ"
	Local cBkpEmp	 := cEmpAnt
	Local cModo		 := FWModeAccess(cAlias)
	Local cModoSRC	 := FWModeAccess(cAliasSRC)
	Local cModoSRD	 := FWModeAccess(cAliasSRD)
	Local cModoSRI	 := FWModeAccess(cAliasSRI)
	Local cModoSRV	 := FWModeAccess(cAliasSRV)
	Local cModoSR1	 := FWModeAccess(cAliasSR1)
	Local cModoSRQ	 := FWModeAccess(cAliasSRQ)
	Local cModoSA6	 := FWModeAccess(cAliasSA6)
	Local cModoSR3	 := FWModeAccess(cAliasSR3)
	Local cModoSR7	 := FWModeAccess(cAliasSR7)
	Local cModoSRJ	 := FWModeAccess(cAliasSRJ)

	Default Company := cEmpAnt
	
	OpenSx2Temp(Self:Company)

	MyOpenFilePortal(cAlias,cAlias,1,.T.,Self:Company,@cModo)
	MyOpenFilePortal(cAliasSA6,cAliasSA6,1,.T.,Self:Company,@cModoSA6)
	MyOpenFilePortal(cAliasSR3,cAliasSR3,1,.T.,Self:Company,@cModoSR3)
	MyOpenFilePortal(cAliasSR7,cAliasSR7,1,.T.,Self:Company,@cModoSR7)
	MyOpenFilePortal(cAliasSRJ,cAliasSRJ,1,.T.,Self:Company,@cModoSRJ)
	
	DBSelectArea("SRA")
	SRA->( DBSetOrder(1) )
    
    If SRA->( DBSeek(xFilial("SRA", Self:Branch) + Self:Registration) )
		    
		//Se a matricula requerida for diferente da matricula de login, verifica se a matricula 
		//requerida e' uma matricula anterior do funcionario (ex: transferencias)
	    If  !Empty( Self:RHBranch + Self:RHReg) .AND. !(Self:RHBranch + Self:RHReg == Self:Branch + Self:Registration)
	    	lAchouMat := .F.
	    	If cEmpAnt != Self:Company
				If !DBSeek(xFilial("SRA", Self:RHBranch) + Self:RHReg)
					SetSoapFault(PorEncode('Dados inválidos'),PorEncode('Filial e Matrícula não encontradas.'))
					Return .F.
				Endif
			EndIf
			
			fTransfAll(@aTransf,,,.T.)
		
			For nCont := 1 To Len(aTransf)
				If ( aScan(aTransf, { |aTransf| aTransf[1]+aTransf[8]+aTransf[9] == cBkpEmp+Self:RHBranch+Self:RHReg .Or. aTransf[4]+aTransf[10]+aTransf[11] == cBkpEmp+Self:RHBranch+Self:RHReg } ) ) > 0
					lAchouMat := .T.
				EndIf
			Next nCont
		Endif
	    
		If !lAchouMat
			SetSoapFault(PorEncode('Dados inválidos'),PorEncode('Filial e Matrícula não encontradas.'))
			Return .F.	
		EndIf
			
		If cEmpAnt != Self:Company
			If !DBSeek(xFilial("SRA", Self:Branch) + Self:Registration)
				SetSoapFault(PorEncode('Dados inválidos'),PorEncode('Filial e Matrícula não encontradas.'))
				Return .F.
			Endif
		EndIf
	
		If !fInfo(@aInfo, Self:Branch)
			SetSoapFault(PorEncode('Dados inválidos'),PorEncode('Filial e Matrícula não encontradas.'))
			Return .F.
		Endif
		
		Self:PaymentReceipt := WSClassNew("TPaymentReceipts")
		Self:PaymentReceipt:CompanyName := aInfo[3]
		Self:PaymentReceipt:CNPJ		:= aInfo[8]
		Self:PaymentReceipt:Branch		:= Self:Branch
		Self:PaymentReceipt:Logo		:= RetLogoemp(.T.,Self:Company,Self:Branch)
		Self:PaymentReceipt:EmployeeRegistration:= SRA->RA_MAT
	
		If ! Empty(SRA->RA_NOMECMP)
			Self:PaymentReceipt:EmployeeName	:= SRA->RA_NOMECMP
		Else
			Self:PaymentReceipt:EmployeeName	:= SRA->RA_NOME
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega Funcao do Funcion. de acordo com a Dt Referencia     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		fBuscaFunc(dLastData,@cCodFunc, @cDescFunc, TamSx3("RJ_DESC")[1] ) 
		
		If lRANumEnde .AND. !Empty(SRA->RA_NUMENDE)
			cEnde := Alltrim(SRA->RA_ENDEREC) + " " +  SRA->RA_NUMENDE
		Else
			cEnde := SRA->RA_ENDEREC
		EndIf
		
		Self:PaymentReceipt:FunctionDescription	:= cDescFunc //Alltrim(Posicione("SRJ", 1, xFilial("SRJ", Self:Branch) + SRA->RA_CODFUNC, "SRJ->RJ_DESC"))
		Self:PaymentReceipt:AdmissionDate		:= SRA->RA_ADMISSA
		Self:PaymentReceipt:Address				:= FSubst(cEnde)
		Self:PaymentReceipt:District			:= FSubst(SRA->RA_BAIRRO)
		Self:PaymentReceipt:City				:= SRA->RA_MUNICIP
		Self:PaymentReceipt:State				:= SRA->RA_ESTADO
		Self:PaymentReceipt:ZipCode				:= SRA->RA_CEP
		Self:PaymentReceipt:PIS					:= SRA->RA_PIS
		Self:PaymentReceipt:CPF					:= SRA->RA_CIC
		Self:PaymentReceipt:Identity			:= SRA->RA_RG
		Self:PaymentReceipt:BirthDate			:= SRA->RA_NASC 
		
		Self:PaymentReceipt:MonthCompetence				:= If(Self:Month == 13, 12, Self:Month) //Mes da competencia 
		Self:PaymentReceipt:Competence					:= AllTrim( MesExtenso( If(Self:Month == 13, 12, Self:Month) ) ) + "/" + AllTrim(Str(Self:Year)) 
		Self:PaymentReceipt:FamilyAllowanceDependents	:= Val(SRA->RA_DEPSF)
		Self:PaymentReceipt:IRRFDependents				:= Val(SRA->RA_DEPIR)
	
		Self:PaymentReceipt:FixedSalary					:= fGetSalary(dDataRef)
		Self:PaymentReceipt:PaymentDate					:= fGetPayDate(Self:Branch, Self:Registration, Self:Month, Self:Year, Self:Week, Self:Type, Self:Archived)
	
		Self:PaymentReceipt:BankName					:= Alltrim(Posicione("SA6", 1, xFilial("SA6", Self:Branch) + SRA->RA_BCDEPSA, "SA6->A6_NOME"))
		Self:PaymentReceipt:BankAgency					:= Alltrim(Posicione("SA6", 1, xFilial("SA6", Self:Branch) + SRA->RA_BCDEPSA, "SA6->A6_AGENCIA"))
		Self:PaymentReceipt:BankAccount					:= SRA->RA_CTDEPSA
		
		Self:PaymentReceipt:FGTSBase				:= 0							//nBaseFgts
		Self:PaymentReceipt:MontlyFGTS				:= 0							//nFgts
		Self:PaymentReceipt:IRRFCalculationBasis	:= 0							//nBaseIr
		Self:PaymentReceipt:INSSSalaryContribution	:= 0
		Self:PaymentReceipt:Alimony					:= 0
		
		Self:PaymentReceipt:DiscountTotal			:= 0
		Self:PaymentReceipt:RevenueTotal			:= 0
		Self:PaymentReceipt:ReceivableNetValue		:= 0
		
		If ExistBlock("WSGP030")
			uRetBlock := ExecBlock( "WSGP030", .F., .F.,  Self:PaymentReceipt  )
		    IF ( ValType( uRetBlock ) == "O" )
				Self:PaymentReceipt := ( uRetBlock )
			EndIF
		EndIf
		
		Self:PaymentReceipt:Itens:= {}
	
		fBuildItens(Self:PaymentReceipt, Self:Branch, Self:Registration, Self:Month, Self:Year, Self:Week, Self:Type, Self:Archived, dDataRef,Self:Company)
	
		Self:PaymentReceipt:ReceivableNetValue:= Self:PaymentReceipt:RevenueTotal - Self:PaymentReceipt:DiscountTotal

		OpenSx2Temp(cBkpEmp)		
	
		MyOpenFilePortal(cAlias,cAlias,1,.T.,Self:Company,@cModo)
		MyOpenFilePortal(cAliasSA6,cAliasSA6,1,.T.,Self:Company,@cModoSA6)
		MyOpenFilePortal(cAliasSR3,cAliasSR3,1,.T.,Self:Company,@cModoSR3)
		MyOpenFilePortal(cAliasSR7,cAliasSR7,1,.T.,Self:Company,@cModoSR7)
		MyOpenFilePortal(cAliasSRJ,cAliasSRJ,1,.T.,Self:Company,@cModoSRJ)
		MyOpenFilePortal(cAliasSRC,cAliasSRC,1,.T.,Self:Company,@cModoSRC)
		MyOpenFilePortal(cAliasSRD,cAliasSRD,1,.T.,Self:Company,@cModoSRD)
		MyOpenFilePortal(cAliasSRI,cAliasSRI,1,.T.,Self:Company,@cModoSRI)
		MyOpenFilePortal(cAliasSRV,cAliasSRV,1,.T.,Self:Company,@cModoSRV)
		MyOpenFilePortal(cAliasSR1,cAliasSR1,1,.T.,Self:Company,@cModoSR1)
		MyOpenFilePortal(cAliasSRQ,cAliasSRQ,1,.T.,Self:Company,@cModoSRQ)
		
		cEmpAnt := cBkpEmp
	Else
		SetSoapFault(PorEncode('Dados inválidos'),PorEncode('Filial e Matrícula não encontradas.'))
		Return .F.
	EndIf.
Return .T.

Static Function fBuildItens(oPaymentReceipt, cBranch, cRegistration, nMonth, nYear, cWeek, nTipoFolha, lArchived, dDataRef,Company)
	Local aCodFol
	Local nBInssPA:= fGetINSSCeiling(dDataRef)
	Local cIRefSem:= GetMv("MV_IREFSEM",,"S")
	Local lGestPub:= GetMv("MV_GSPUBL",,"1") == "2" //Gestao Publica 1=Nao; 2=Sim
	Local nHoras
	Local cAlias	:= "SRC"
	Local cAliasSRD	:= "SRD"
	Local cAliasSRI := "SRI"
	Local cAliasSRV	:= "SRV"
	Local cAliasSR1	:= "SR1"
	Local cAliasSRQ	:= "SRQ"
	Local cModoSRC	:= FWModeAccess(cAlias)
	Local cModoSRD	:= FWModeAccess(cAliasSRD)
	Local cModoSRI	:= FWModeAccess(cAliasSRI)
	Local cModoSRV	:= FWModeAccess(cAliasSRV)
	Local cModoSR1	:= FWModeAccess(cAliasSR1)
	Local cModoSRQ	:= FWModeAccess(cAliasSRQ)
	Local cTblPrefix
	Local cAcessaSR1  := &("{ || " + ChkRH("GPER030","SR1","2") + "}")
	Local cAcessaSRA  := &("{ || " + ChkRH("GPER030","SRA","2") + "}")
	Local cAcessaSRC  := &("{ || " + ChkRH("GPER030","SRC","2") + "}")
	Local cAcessaSRD  := &("{ || " + ChkRH("GPER030","SRD","2") + "}")	
	Local cAcessaSRI  := &("{ || " + ChkRH("GPER030","SRI","2") + "}")
	Local cMesArqRef  := ""
	Local cNroHoras
	Local aCodBenef
	Local oItem
	Local nx

	Private aProve := {}
	Private aDesco := {}
	Private aBases := {}
	Private aLanca := {}
	Private aLancR := {}
	
	Default Company := cEmpAnt
	
	MyOpenFilePortal(cAlias,cAlias,1,.T.,Company,@cModoSRC)
	MyOpenFilePortal(cAliasSRD,cAliasSRD,1,.T.,Company,@cModoSRD)
	MyOpenFilePortal(cAliasSRI,cAliasSRI,1,.T.,Company,@cModoSRI)
	MyOpenFilePortal(cAliasSRV,cAliasSRV,1,.T.,Company,@cModoSRV)
	MyOpenFilePortal(cAliasSR1,cAliasSR1,1,.T.,Company,@cModoSR1)
	MyOpenFilePortal(cAliasSRQ,cAliasSRQ,1,.T.,Company,@cModoSRQ)
	
	If Fase4() .Or. lGestPub
		cAlias:= IIF(lArchived, "SRD", "SRC")
	Else	
		If cPaisLoc $ "URU|ARG|PAR"  
			If nTipoFolha == 3
				cMesArqRef := "13" + StrZero(nYear, 4)
			ElseIf nTipoFolha == 4
				cMesArqRef := "23" + StrZero(nYear, 4)
			Else
				cMesArqRef := cMesAnoRef
			Endif
   		Else
			If nTipoFolha == 4
				cMesArqRef := "13" + StrZero(nYear, 4)
			Else
				cMesArqRef := StrZero(nMonth, 2) + StrZero(nYear, 4)
			Endif
		Endif
		
		If !OpenSrc(cMesArqRef, NIL, {}, NIL, @dDataRef, NIL, .T.,)
			IF lArchived
				cAlias:= "SRD"
			EndIf				
		Else
			// Caso ja tenha sido gerado recibo de periodos fechados, ao solicitar um recibo de periodo aberto,
			// forcar a reabertura da SRC para nao buscar informacoes da RC de fechamento indevidamente.
			If !lArchived
				SRC->( dbCloseArea() )
				DbSelectArea("SRC")
			Else
				lArchived:= .F.
			Endif	
		EndIf
	EndIf
	
	cTblPrefix:= cAlias + "->" + PrefixoCpo(cAlias) + "_"	
	cNroHoras   := &("{ || If(" + cTblPrefix + "QTDSEM > 0 .And. cIRefSem == 'S', " + cTblPrefix + "QTDSEM, " + cTblPrefix + "HORAS) }")		
        
	If !Fp_CodFol(@aCodFol, cBranch)
		Return
	EndIf
	
	If nTipoFolha == 1 .OR. nTipoFolha == 2
		fBusCadBenef(@aCodBenef, "FOL")
		DbSelectArea(cAlias)
		dbSetOrder(1)

		If dbSeek(SRA->RA_FILIAL + SRA->RA_MAT + IIF(lArchived, StrZero(nYear, 4) + StrZero(nMonth, 2), ""))						
			While !Eof() .And.;
					&(cTblPrefix + "FILIAL") == SRA->RA_FILIAL .And.;
					&(cTblPrefix + "MAT") == SRA->RA_MAT .AND.;
					IIF(lArchived, (SRD->RD_DATARQ == StrZero(nYear, 4) + StrZero(nMonth, 2)), .T.)				
				If &(cTblPrefix + "SEMANA") != cWeek
					dbSkip()
					Loop
				Endif
								
				If !Eval(IIF(lArchived, cAcessaSRD, cAcessaSRC))
					dbSkip()
					Loop
				EndIf
				
				If (nTipoFolha == 1) .And. (&(cTblPrefix + "PD") == aCodFol[7,1])      // Desconto de Adto
					AddRevenue(oPaymentReceipt, aCodFol[6,1], Eval(cNroHoras), &(cTblPrefix + "VALOR"))
				Elseif (nTipoFolha == 1) .And. (&(cTblPrefix + "PD") == aCodFol[12,1])
					AddDiscount(oPaymentReceipt, aCodFol[9,1],Eval(cNroHoras), &(cTblPrefix + "VALOR"))
				Elseif (nTipoFolha == 1) .And. (&(cTblPrefix + "PD") == aCodFol[8,1])
					AddRevenue(oPaymentReceipt, aCodFol[8,1],Eval(cNroHoras), &(cTblPrefix + "VALOR"))
				Else
					If fDesc("SRV", &(cTblPrefix + "PD"), "RV_TIPOCOD", Nil, SRA->RA_FILIAL) == "1"
						If (nTipoFolha != 1) .Or. (nTipoFolha == 1 .And. SRV->RV_ADIANTA == "S")
							If cPaisLoc == "PAR" .and. Eval(cNroHoras) == 30
								LocGHabRea(Ctod("01/"+SubStr(DTOC(dDataRef),4)), Ctod(StrZero(F_ULTDIA(dDataRef),2)+"/"+Strzero(Month(dDataRef),2)+"/"+right(str(Year(dDataRef)),2),"ddmmyy"),@nHoras)
							Else
								nHoras := Eval(cNroHoras)
							Endif

							AddRevenue(oPaymentReceipt, &(cTblPrefix + "PD"), nHoras, &(cTblPrefix + "VALOR"))
						Endif
					Elseif SRV->RV_TIPOCOD == "2"
						If (nTipoFolha == 2) .AND. Ascan(aCodBenef, { |x| &(cTblPrefix + "PD")  $ x[1] + "/" + x[14] }) > 0
							AddDiscount(oPaymentReceipt, &(cTblPrefix + "PD"), Eval(cNroHoras), &(cTblPrefix + "VALOR"), .T.)						
						ElseIf (nTipoFolha != 1) .Or. (nTipoFolha == 1 .And. SRV->RV_ADIANTA == "S")
							AddDiscount(oPaymentReceipt, &(cTblPrefix + "PD"), Eval(cNroHoras),&(cTblPrefix + "VALOR"))
						Endif
					/*Elseif SRV->RV_TIPOCOD == "3"
						//No Paraguai imprimir somente o valor liquido
						If cPaisLoc <> "PAR" .Or. (&(cTblPrefix + "PD") == aCodFol[047,1])
							If (nTipoFolha != 1) .Or. (nTipoFolha == 1 .And. SRV->RV_ADIANTA == "S")
								fSomaPdRec("B",&(cTblPrefix + "PD"), Eval(cNroHoras),&(cTblPrefix + "VALOR"))
							Endif
						Endif
					*/
					Endif
				Endif
				
				If nTipoFolha = 1
					If &(cTblPrefix + "PD") == aCodFol[10,1]
						oPaymentReceipt:IRRFCalculationBasis := &(cTblPrefix + "VALOR")
					Endif
				ElseIf &(cTblPrefix + "PD") == aCodFol[13,1]
					oPaymentReceipt:INSSSalaryContribution += &(cTblPrefix + "VALOR")
				ElseIf &(cTblPrefix + "PD") == aCodFol[221,1] 
					oPaymentReceipt:INSSSalaryContribution += &(cTblPrefix + "VALOR")
					oPaymentReceipt:INSSSalaryContribution := Min(oPaymentReceipt:INSSSalaryContribution, nBInssPA )
				Elseif &(cTblPrefix + "PD") $ aCodFol[108,1]+'*'+aCodFol[17,1]+'*'+ aCodFol[337,1]+'*'+aCodFol[398,1]				// BASE FGTS SAL, 13.SAL E DIF DISSIDIO E DIF DISSIDIO 13
					oPaymentReceipt:FGTSBase += &(cTblPrefix + "VALOR")
				Elseif &(cTblPrefix + "PD") $ aCodFol[109,1]+'*'+aCodFol[18,1]+'*'+aCodFol[339,1]+'*'+aCodFol[400,1]				// VALOR FGTS SAL, 13.SAL E DIF DISSIDIO E DIF.DISSIDIO 13
					oPaymentReceipt:MontlyFGTS += &(cTblPrefix + "VALOR")
				Elseif &(cTblPrefix + "PD") == aCodFol[15,1]
					oPaymentReceipt:IRRFCalculationBasis += &(cTblPrefix + "VALOR")
				Endif
				
				dbSelectArea(cAlias)
				dbSkip()
			Enddo
		Endif
	Elseif nTipoFolha == 3 .And. !(cPaisLoc $ "URU|ARG|PAR")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca os codigos de pensao definidos no cadastro beneficiario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		fBusCadBenef(@aCodBenef, "131",{aCodfol[172,1]})
		dbSelectArea(cAlias)
		dbSetOrder(1)
		
		If dbSeek(SRA->RA_FILIAL + SRA->RA_MAT)
			While !Eof() .And. SRA->RA_FILIAL + SRA->RA_MAT == &(cTblPrefix + "FILIAL") + &(cTblPrefix + "MAT")
				If !Eval(IIF(lArchived, cAcessaSRD, cAcessaSRC))
					dbSkip()
					Loop
				EndIf
				
				If &(cTblPrefix + "PD") == aCodFol[22,1] .And. !(&(cTblPrefix + "TIPO2") $ "K/R")
					AddRevenue(oPaymentReceipt, &(cTblPrefix + "PD"), Eval(cNroHoras), &(cTblPrefix + "VALOR"))
				Elseif Ascan(aCodBenef, { |x| x[1] == &(cTblPrefix + "PD") }) > 0
					AddDiscount(oPaymentReceipt, &(cTblPrefix + "PD"), Eval(cNroHoras), &(cTblPrefix + "VALOR"), .T.)
				Endif

				If &(cTblPrefix + "PD") == aCodFol[108,1] .or. &(cTblPrefix + "PD") == aCodFol[398,1] // base fgts 13.sal e base fgts dif.dissidio 13.sal. 
					oPaymentReceipt:FGTSBase := &(cTblPrefix + "VALOR")
				Elseif &(cTblPrefix + "PD") == aCodFol[109,1] .or. &(cTblPrefix + "PD") == aCodFol[400,1] // vlr fgts 13.sal e vlr fgts dif. dissidio 13.sal.
					oPaymentReceipt:MontlyFGTS     := &(cTblPrefix + "VALOR")
				Endif
				
				dbSelectArea(cAlias)
				dbSkip()
			Enddo
		Endif
	Elseif nTipoFolha == 4 .or. If(cPaisLoc $ "URU|ARG|PAR", nTipoFolha == 3, .F.)
		fBusCadBenef(@aCodBenef, "132")
		dbSelectArea("SRI")
		dbSetOrder(1)
		If dbSeek(SRA->RA_FILIAL + SRA->RA_MAT)
			While !Eof() .And. SRA->RA_FILIAL + SRA->RA_MAT == SRI->RI_FILIAL + SRI->RI_MAT
				If !Eval(cAcessaSRI)
					dbSkip()
					Loop
				EndIf
				
				If fDesc("SRV", SRI->RI_PD, "RV_TIPOCOD", Nil, SRA->RA_FILIAL) == "1"
					AddRevenue(oPaymentReceipt, SRI->RI_PD, SRI->RI_HORAS, SRI->RI_VALOR)
				Elseif Ascan(aCodBenef, { |x| x[1] == SRI->RI_PD }) > 0
					AddDiscount(oPaymentReceipt, SRI->RI_PD, SRI->RI_HORAS, SRI->RI_VALOR, .T.)				
				Elseif SRV->RV_TIPOCOD == "2"
					AddDiscount(oPaymentReceipt, SRI->RI_PD,SRI->RI_HORAS,SRI->RI_VALOR)
				Endif
				
				If SRI->RI_PD == aCodFol[19,1]
					oPaymentReceipt:INSSSalaryContribution += SRI->RI_VALOR
				Elseif SRI->RI_PD$ aCodFol[108,1] .or.  SRI->RI_PD$ aCodFol[398,1] // acrescido base fgts dif.dissidio 13.sal.
					oPaymentReceipt:FGTSBase += SRI->RI_VALOR
				Elseif SRI->RI_PD$ aCodFol[109,1] .or.  SRI->RI_PD$ aCodFol[400,1] // acrescido vlr fgts dif.dissidio 13.sal.
					oPaymentReceipt:MontlyFGTS += SRI->RI_VALOR
				Elseif SRI->RI_PD == aCodFol[27,1]
					oPaymentReceipt:IRRFCalculationBasis += SRI->RI_VALOR
				Endif

				dbSkip()
			Enddo
		Endif
	Elseif nTipoFolha == 5
		dbSelectArea("SR1")
		dbSetOrder(1)
		
		If dbSeek( SRA->RA_FILIAL + SRA->RA_MAT )
			While !Eof() .And. SRA->RA_FILIAL + SRA->RA_MAT ==	SR1->R1_FILIAL + SR1->R1_MAT
				If cWeek != "99"
					If SR1->R1_SEMANA != cWeek
						dbSkip()
						Loop
					Endif
				Endif
				
				If !Eval(cAcessaSR1)
					dbSkip()
					Loop
				EndIf
				
				If fDesc("SRV", SR1->R1_PD, "RV_TIPOCOD", Nil, SRA->RA_FILIAL) == "1"
					AddRevenue(oPaymentReceipt, SR1->R1_PD, SR1->R1_HORAS, SR1->R1_VALOR)
				Elseif SRV->RV_TIPOCOD == "2"
					AddDiscount(oPaymentReceipt, SR1->R1_PD, SR1->R1_HORAS, SR1->R1_VALOR)
				Endif
				
				dbskip()
			Enddo
		Endif
	Endif
	
	For nX:=1 to Len(aLancR)
		oItem:= WSClassNew("TPaymentReceiptsItem")
		oItem:Code			:= aLancR[nx][1]
		oItem:Description	:= aLancR[nx][2]
		oItem:Reference		:= aLancR[nx][3]
		oItem:Revenue		:= aLancR[nx][4]
		oItem:Discount		:= aLancR[nx][5]       
		AAdd(oPaymentReceipt:Itens, oItem)
	Next
Return

Static Function fGetSalary(dDataRef)
	Local nSalario:= fBuscaSal(dDataRef, NIL, NIL, .F.)

	IF (nSalario == 0)
		nSalario := SRA->RA_SALARIO
	EndIf
Return nSalario


Static Function fGetPayDate(cBranch, cRegistration, nMonth, nYear, cWeek, nType, lArchived)
	Local aCodFol:= {"0007", "0047", "0022", "0021"}
	Local cVerbaLiq	:= fDesc("SRV", aCodFol[nType], "RV_COD", Nil, xFilial("SRA", cBranch), RetOrdem("SRV", "RV_FILIAL+RV_CODFOL"))
	Local dDataPagto:= CToD("")

	If nType == 4 .And. !lArchived
		SRI->(dbSetOrder(1))	//RI_FILIAL+RI_MAT+RI_PD

		
		IF SRI->(dbSeek(cBranch + cRegistration + cVerbaLiq))
			dDataPagto := SRI->RI_DATA
		EndIf
	ElseIF lArchived
		SRD->(dbSetOrder(1))	//RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD+RD_SEMANA+RD_SEQ+RD_CC
										 
		IF SRD->(dbSeek(cBranch + cRegistration + StrZero(nYear, 4) + StrZero(nMonth, 2) + cVerbaLiq))
			While !SRD->(Eof()) .AND.;
					SRD->RD_FILIAL == cBranch  .AND.;
					SRD->RD_MAT == cRegistration  .AND.;
					SRD->RD_DATARQ == StrZero(nYear, 4) + StrZero(nMonth, 2)
				IF Empty(cWeek) .or. SRD->RD_SEMANA == cWeek
					dDataPagto := SRD->RD_DATPGT					
					Exit
				EndIF
				
				SRD->( DBSkip() )
			End While
		EndIF	
	Else
		// Caso ja tenha sido gerado recibo de periodos fechados, ao solicitar um recibo de periodo aberto,
		// forcar a reabertura da SRC para nao buscar informacoes da RC de fechamento indevidamente.
		SRC->( dbCloseArea() )
		DbSelectArea("SRC")	
		SRC->(dbSetOrder(1))	//RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ

		IF SRC->(dbSeek(cBranch + cRegistration + cVerbaLiq))
			While !SRC->(Eof()) .AND.;
					SRC->RC_FILIAL == cBranch  .AND.;
					SRC->RC_MAT == cRegistration
				IF Empty(cWeek) .or. SRC->RC_SEMANA == cWeek
					dDataPagto := SRC->RC_DATA				
					Exit
				EndIF
				
				SRC->( DBSkip() )
			End While
		EndIF	
	EndIf

/*	If cPaisLoc == "ARG"
		dbSelectArea("SRD")
		If dbSeek(SRA->RA_FILIAL + SRA->RA_MAT)
			While !Eof() .And. (SRA->RA_FILIAL+SRA->RA_MAT == SRD->RD_FILIAL+SRD->RD_MAT)
				If (SRA->RA_FILIAL+SRA->RA_MAT == SRD->RD_FILIAL+SRD->RD_MAT).And. SRD->RD_DATARQ == cAnoMesAnt
					If nTipoFolha == 1 .Or. nTipoFolha == 2
						cDtPago := dtoc(SRD->RD_DATPGT)
					ElseIf nTipoFolha == 3
						If SRD->RD_TIPO2 == "P"
							cDtPago := dtoc(SRD->RD_DATPGT)
						Endif
					ElseIf Esc == 4
						If SRD->RD_TIPO2 == "S"
							cDtPago := dtoc(SRD->RD_DATPGT)
						Endif
					Endif
				Endif
				dbSkip()
			Enddo
		Endif
	Endif
*/
Return dDataPagto

Static Function fGetINSSCeiling(dDataRef)
	Local aTInss:= {}
	Local nRet:= 0
	
	Car_inss(@aTInss, MesAno(dDataRef))	//Carrega tabela de INSS para utilizacao nos pro-labores/autonomos
	
	If aTinss != NIL .AND. Len(aTinss) > 0	
		nRet := aTinss[Len(aTinss),1]
	EndIf
Return nRet



Static Function AddRevenue(oPaymentReceipt, cAllowance, nReference, nValue)
	Local nPos	:= 0    
		
	If (nPos:=aScan(aLancR,{|x| x[1] == cAllowance })) > 0   
	    aLancR[nPos][3]+= nReference
	    aLancR[nPos][4]+= nValue
	Else
		AAdd(aLancR,{cAllowance,FSubst(fDesc("SRV", cAllowance, "RV_DESC", Nil, oPaymentReceipt:Branch)),nReference,nValue,0})
	Endif

	oPaymentReceipt:RevenueTotal += nValue  
	
Return

Static Function AddDiscount(oPaymentReceipt, cAllowance, nReference, nValue, lAlimony)
	Local nPos	:= 0   
	
	Default lAlimony := .F.
	
	If (nPos:=aScan(aLancR,{|x| x[1] == cAllowance })) > 0   
	    aLancR[nPos][3]+= nReference
	    aLancR[nPos][5]+= nValue
	Else
		AAdd(aLancR,{cAllowance,FSubst(fDesc("SRV", cAllowance, "RV_DESC", Nil, oPaymentReceipt:Branch)),nReference,0,nValue})
	Endif   
	
	oPaymentReceipt:DiscountTotal += nValue  
	
	If lAlimony
		oPaymentReceipt:Alimony += nValue
	EndIf 
	
Return

/*/{Protheus.doc} fImpTransfEmp()
- Faz a impressão dos registros quando houver transferências de empresas com troca de matrículas.
@author: Matheus Bizutti
@since:  13/06/2016
/*/
Static Function fImpTransfEmp(PaymentReceiptsBrowse,Branch,Registration,FilterField,FilterValue,aTransf,aTransAux,lTransfEmp,lVldHol,lMostraRec,aLibDemo,aVerbas,cVerbas)

Local cQuery 	   		:= GetNextAlias()
Local cSRCEmp			:= ""
Local cSRDEmp			:= ""
Local cSRIEmp 			:= ""
Local cWhrSRC			:= ""
Local cWhrSRD			:= ""
Local cWhrSRI 			:= ""
Local cSRCBranch 		:= xFilial("SRC", Branch)
Local cSRIBranch 		:= xFilial("SRI", Branch)		
Local cSRDBranch 		:= xFilial("SRD", Branch)	
Local cRegistration 	:= Registration
Local cOpReg 			:= SuperGetMv('MV_TCF013A',,'01.02.03.04.05')
Local cMatOrig   		:= ""
Local cMatQry   		:= ""
Local cFilQry	   		:= ""
Local nTamFil			:= FWGETTAMFILIAL
Local nQtdHol    		:= 0
Local nCount			:= 0
Local nI		   		:= 0
Local nTotHol 			:= SuperGetMv( "MV_TCFQHOL" , NIL , 0)
Local dDataLib			:= CtoD('')
Local dDataPag			:= CtoD('')
Local dDataAux   		:= CtoD('')
Local lFiltro			:= !Empty(FilterValue)
Local aCodFol    		:= {}
Local lCondWhr			:= .F.

Default aTransAux 	:= {}
Default lTransfEmp 	:= .T.
Default lVldHol    	:= .T.
Default lMostraRec 	:= .F.
Default aLibDemo   	:= {	Val(getmv("MV_TCFDADT", NIL, "0")),;
							Val(getmv("MV_TCFDFOL", NIL, "0")),;
							Val(getmv("MV_TCFD131", NIL, "0")),;
							Val(getmv("MV_TCFD132", NIL, "0")),;
							Val(getmv("MV_TCFDEXT", NIL, "0")),;
							0,;
							0	}

// - Captura as verbas utilizadas.
If !Fp_CodFol(@aCodFol, Branch, .F.)
	Return .T.
EndIf

Default aVerbas    	:= {	{'007', aCodFol[07, 1]},;//Desconto de Adiantamento
							{'047', aCodFol[47, 1]},;//Liquido a Receber
							{'022', aCodFol[22, 1]},;//1¦ Parc. 13§ Sal.
							{'021', aCodFol[21, 1]},;//Liquido 2a. Parc. 13o.
							{'045', aCodFol[45, 1]},;//Prov. Insuficiencia Saldo
							{'010', aCodFol[10, 1]},;//Base I.R. Adto
							{'102', aCodFol[102, 1]}}//Líquido de férias
Default cVerbas    	:= "'" + aVerbas[1,2] + "', '" + aVerbas[2,2] + "', '" + aVerbas[3,2] + "', '" + aVerbas[4,2] +  "', '" + aVerbas[5,2] + "', '" + aVerbas[6,2] + "', '" + aVerbas[7,2] + "'"											
	
// - Percorre todas as empresas do funcionário 
// - Exibe os registros e pula para a próxima empresa
// - Corrigindo o bug de que ao haver transferências entre empresas e troca de matrícula
// - Não sejam exibidos os dados na nova empresa, de funcionários com a matrícula igual a matrícula origem.

// - Percorrer as transfêrencias do funcionário.
For nCount := 1 To Len(aTransAux)
	
	/*******************************************************
	 - Efetua a montagem da query com os dados corretos.	
	********************************************************/
	If nCount > 1
		cQuery := ""
		cQuery := GetNextAlias()
	EndIf
		
	// - Empresa utilizada para a busca dos resultados.
	cSRCEmp := "%SRC"+aTransAux[nCount][1]+"0%"
	cSRDEmp := "%SRD"+aTransAux[nCount][1]+"0%"
	cSRIEmp := "%SRI"+aTransAux[nCount][1]+"0%"
	
	cWhrSRC := "%"
	cWhrSRD := "%"
	cWhrSRI := "%" 
	
	cWhrSRC += "("
	cWhrSRD += "("
	cWhrSRI += "(" 
		
	For nI := 2 To Len(aTransAux[nCount])
		If nI > 2 
			If cFilQry != aTransAux[nCount][nI][1] .Or. cMatQry != aTransAux[nCount][nI][2] 
				cWhrSRC += " OR "
				cWhrSRD += " OR "
				cWhrSRI += " OR "
			EndIf
		EndIf
			
		If cFilQry != aTransAux[nCount][nI][1] .Or. cMatQry != aTransAux[nCount][nI][2] 		
			cWhrSRC += " (SRC.RC_FILIAL = '" +aTransAux[nCount][nI][1]+ "'"
			cWhrSRC += " AND SRC.RC_MAT = '" +aTransAux[nCount][nI][2]+ "') "
	        
			cWhrSRD += " (SRD.RD_FILIAL = '" +aTransAux[nCount][nI][1]+ "'"
			
			lCondWhr := .T.
			
			// -  Validação para exibir os recibos de cada empresa no período correto.
			// - Por exemplo:
			// - Ao possuir recibo na empresa 01 com o período 03/2016 e efetuar a transferência em 01/04/2016 p empresa 02
			// - os valores irão para a SRD ou SRC da empresa destino, e iriam ser exibidos no Portal como empresa 02
			// - porém o recibo foi da Empresa 01.
			// - Com essa validação é respeitado o período de cálculo e exibido na empresa correta.
			
			If !Empty(aTransAux[nCount][nI][4])
				If aTransAux[nCount][1] != aTransAux[nCount][nI][4]	
					cWhrSRD += " AND SRD.RD_MAT = '" +aTransAux[nCount][nI][2]+ "'"
					cWhrSRD += " AND SRD.RD_DATARQ <= '" +aTransAux[nCount][nI][3]+ "') "
				Else
					cWhrSRD += " AND SRD.RD_MAT = '" +aTransAux[nCount][nI][2]+ "'"
					cWhrSRD += " AND SRD.RD_DATARQ >= '" +aTransAux[nCount][nI][3]+ "') "
				EndIf
			Else				
				cWhrSRD += " AND SRD.RD_MAT = '" +aTransAux[nCount][nI][2]+ "') "
			EndIf
			
			cWhrSRI += " (SRI.RI_FILIAL = '" +aTransAux[nCount][nI][1]+ "'"
			cWhrSRI += " AND SRI.RI_MAT = '" +aTransAux[nCount][nI][2]+ "') "
		EndIf
		
		cFilQry := aTransAux[nCount][nI][1]	
		cMatQry := aTransAux[nCount][nI][2]
	
	Next nI

	// - Valor Padrão
	lCondWhr := .F.		

	cWhrSRC += ")"
	cWhrSRD += ")"
	cWhrSRI += ")"
	
	cWhrSRC += " AND SRC.RC_PD IN (" +cVerbas+ ")" 
	cWhrSRC += " AND SRC.D_E_L_E_T_ = ' '"
	cWhrSRC += " %"	
	
	cWhrSRD += " AND SRD.RD_PD IN (" +cVerbas+ ")" 
	cWhrSRD += " AND SRD.D_E_L_E_T_ = ' '"		
	cWhrSRD += " %"
	
	cWhrSRI += " AND SRI.RI_PD IN (" +cVerbas+ ")"
	cWhrSRI += " AND SRI.D_E_L_E_T_ = ' '"		
	cWhrSRI += " %"	 
	
	BEGINSQL ALIAS cQuery
        COLUMN RC_DATA as Date
        	      
		SELECT DISTINCT 
			RC_DATA, 
			RC_SEMANA, 
			RC_PD,
			' ' AS RD_DATARQ,
			0 AS ARCHIVED,
			RC_FILIAL AS FILIAL, 
			RC_MAT AS MATRICULA
		FROM 
			%exp:cSRCEmp% SRC
		WHERE 
			%exp:cWhrSRC%
		UNION

		SELECT
			RD_DATPGT, 
			RD_SEMANA, 
			RD_PD,
			RD_DATARQ,
			1 AS ARCHIVED, 
			RD_FILIAL AS FILIAL, 
			RD_MAT AS MATRICULA
		FROM 
			%exp:cSRDEmp% SRD
		WHERE 
			%exp:cWhrSRD%
		UNION
				
		SELECT  
			RI_DATA,
			'  ', 
			RI_PD,
			' ',
			0 AS ARCHIVED, 
			RI_FILIAL AS FILIAL, 
			RI_MAT AS MATRICULA
		FROM 
			%exp:cSRIEmp% SRI
		WHERE 
			%exp:cWhrSRI% 
		ORDER BY 
			1 DESC, 
			2 DESC
	ENDSQL
	
	// - Limpa o filtro da empresa e matrícula.
	cSRCEmp := ""
	cSRDEmp := ""
	cSRIEmp := ""
	cFilQry := ""
	cMatQry := ""
	
	// - Faz a exibição dos demonstrativos de acordo com a empresa encontrada
	// - e a matrícula utilizada corretamente.
		
	While (cQuery)->(!Eof() .and. lVldHol)
		oItem:= WSClassNew("TPaymentReceiptsList")
		oItem:Week := (cQuery)->RC_SEMANA
	    oItem:Type := If ( cValToChar( aScan(aVerbas, {|aItemVerba| aItemVerba[2] == (cQuery)->RC_PD } ) ) $ "5*6*7", 2 , aScan(aVerbas, {|aItemVerba| aItemVerba[2] == (cQuery)->RC_PD } ))
	    oItem:Archived := ((cQuery)->ARCHIVED == 1)
	    oItem:Branch := (cQuery)->FILIAL
	    oItem:Registration := (cQuery)->MATRICULA
	    
	    If oItem:Archived
	    	oItem:Year 	:= Val(SubStr((cQuery)->RD_DATARQ,1,4))
	    	oItem:Month := Val(SubStr((cQuery)->RD_DATARQ,5,2))
	    	cMesCorrente := right(Alltrim((cQuery)->RD_DATARQ),2)+ left(Alltrim((cQuery)->RD_DATARQ),4)	
	    Else
	    	cMesCorrente := getmv("MV_FOLMES")
	    	cMesCorrente := right(cMesCorrente,2)+ left(cMesCorrente,4)
	    	oItem:Year 	:= Val(SubStr(cMesCorrente,3,4))
	    	oItem:Month := Val(SubStr(cMesCorrente,1,2))
	    Endif
	    
	    // - Empresa utilizada para processamento.
	    oItem:Emp := aTransAux[nCount][1]
	    
	    lMostraRec := .F. 
	    If ( oItem:Type == 2 ) 
	    	dDataAux:= fMontaDtTcf(cMesCorrente,aLibDemo[oItem:Type]) 
	      	// Trata o parametro "MV_TCFDFOL" como excecao, pois este parametro indica a quantidade de dias para liberacao 
	      	// do demonstrativo. Os demais parametros, indicam a data inicial de liberacao. 
      	 	lMostraRec 	:= dDataBase >= dDataAux
	      
		Else
			dDataLib	:=	STOD( MesAno((cQuery)->RC_DATA) + STRZERO(aLibDemo[oItem:Type] , 2) )			
			lMostraRec	:= ( dDataBase  >= dDataLib )
		EndIf
		
		If ( lMostraRec )		
			If !lFiltro .Or.;				 
			   ( lFiltro .And. FilterField == "FILIAL" .AND. FilterValue == (cQuery)->FILIAL ) .Or.;
			   ( lFiltro .And. FilterField == "MATRIC" .AND. FilterValue == (cQuery)->MATRICULA )
				If aScan( PaymentReceiptsBrowse:Itens, {|x| AllTrim( cValToChar( x:Month ) ) + AllTrim( cValToChar( x:Year ) ) + AllTrim( x:Week ) + AllTrim( cValToChar( x:Type ) ) + Alltrim(x:Registration) == AllTrim( cValToChar( oItem:Month ) ) + AllTrim( cValToChar( oItem:Year ) ) + AllTrim( oItem:Week ) + AllTrim( cValToChar( oItem:Type ) ) + Alltrim(oItem:Registration) } ) == 0
					 If ( cValToChar(oItem:Type) $ cOpReg )
						AAdd(PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 ElseIF (oItem:Type == 6) 
						AAdd(PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 ElseIF (oItem:Type == 7)
					 	AAdd(PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 ElseIF Empty(cOpReg)
					 	AAdd(PaymentReceiptsBrowse:Itens, oItem)
						nQtdHol := nQtdHol+1
					 EndIF
				EndIf
			EndIf
		EndIf

		If nTotHol > 0
    	  //Controla quantidade de holerites
      	  //a serem devolvidos como resposta do serviço 
      	  If nQtdHol >= nTotHol
		     lVldHol := .F.
	      Endif	
		EndIf
		
		(cQuery)->(DBSkip())
	EndDo
		
	(cQuery)->(DBCloseArea())

Next nCount 

// - Ordena o PaymentReceiptsBrowse:Itens por Ano e Mês
aSort(PaymentReceiptsBrowse:Itens,,,{|x,y| cValtoChar(x:Year)+cValToChar(x:Month) > cValtoChar(y:Year)+cValToChar(y:Month)})

Return( Nil )

/*/{Protheus.doc} MyOpenFilePortal()
- Abertura de arquivo para a empresa especificada.
@param: x1 - Alias - Tabela utilizada
@param: x2 - Alias - Tabela utilizada
@param: x3 - Padrão - .T.
@param: x4 - Company - Código da empresa utilizada.
@param: x5 - Modo de compartilhamento da tabela.
/*/
Static Function MyOpenFilePortal(x1,x2,x3,x4,x5,x6)
Local cSavE := cEmpAnt, cSavF := cFilAnt, xRet

xRet	:= EmpOpenFile(@x1,@x2,@x3,@x4,@x5,@x6)

cEmpAnt := x5

Return( xRet )

/*/{Protheus.doc} FSubst(cTexto)
- Função Migrada para o Portal, para remover não apenas acentos mais também caracteres especiais.
@author: Microsiga RH.
@param: cTexto - Conteúdo para verificação.
/*/
Function FSubst(cTexto)

Local aAcentos:={}
Local aAcSubst:={}
Local cImpCar := Space(01)
Local cImpLin :=""
Local cAux 	  :=""
Local cAux1	  :=""   
Local nTamTxt := Len(cTexto)	
Local j
Local nPos
  
// Para alteracao/inclusao de caracteres, utilizar a fonte TERMINAL no IDE com o tamanho
// maximo possivel para visualizacao dos mesmos.
// Utilizar como referencia a tabela ASCII anexa a evidencia de teste (FNC 807/2009).

aAcentos :=	{;
			Chr(199),Chr(231),Chr(196),Chr(197),Chr(224),Chr(229),Chr(225),Chr(228),Chr(170),;
			Chr(201),Chr(234),Chr(233),Chr(237),Chr(244),Chr(246),Chr(242),Chr(243),Chr(186),;
			Chr(250),Chr(097),Chr(098),Chr(099),Chr(100),Chr(101),Chr(102),Chr(103),Chr(104),;
			Chr(105),Chr(106),Chr(107),Chr(108),Chr(109),Chr(110),Chr(111),Chr(112),Chr(113),;
			Chr(114),Chr(115),Chr(116),Chr(117),Chr(118),Chr(120),Chr(122),Chr(119),Chr(121),;
			Chr(065),Chr(066),Chr(067),Chr(068),Chr(069),Chr(070),Chr(071),Chr(072),Chr(073),;
			Chr(074),Chr(075),Chr(076),Chr(077),Chr(078),Chr(079),Chr(080),Chr(081),Chr(082),;
			Chr(083),Chr(084),Chr(085),Chr(086),Chr(088),Chr(090),Chr(087),Chr(089),Chr(048),;
			Chr(049),Chr(050),Chr(051),Chr(052),Chr(053),Chr(054),Chr(055),Chr(056),Chr(057),;
			Chr(038),Chr(195),Chr(212),Chr(211),Chr(205),Chr(193),Chr(192),Chr(218),Chr(220),;
			Chr(213),Chr(245),Chr(227),Chr(252);
			}
			
aAcSubst :=	{;
			"C","c","A","A","a","a","a","a","a",;
			"E","e","e","i","o","o","o","o","o",;
			"u","a","b","c","d","e","f","g","h",;
			"i","j","k","l","m","n","o","p","q",;
			"r","s","t","u","v","x","z","w","y",;
			"A","B","C","D","E","F","G","H","I",;
			"J","K","L","M","N","O","P","Q","R",;
			"S","T","U","V","X","Z","W","Y","0",;
			"1","2","3","4","5","6","7","8","9",;
			"E","A","O","O","I","A","A","U","U",;
			"O","o","a","u";
			}

For j:=1 TO Len(AllTrim(cTexto))
	cImpCar	:=SubStr(cTexto,j,1)
	//-- Nao pode sair com 2 espacos em branco.
	cAux	:=Space(01)  
    nPos 	:= 0
	nPos 	:= Ascan(aAcentos,cImpCar)
	If nPos > 0
		cAux := aAcSubst[nPos]
	Elseif (cAux1 == Space(1) .And. cAux == space(1)) .Or. Len(cAux1) == 0
		cAux :=	""
	EndIf		
    cAux1 	:= 	cAux
	cImpCar	:=	cAux
	cImpLin	:=	cImpLin+cImpCar

Next j

//--Volta o texto no tamanho original
cImpLin := Left(cImpLin+Space(nTamTxt),nTamTxt)

Return cImpLin 

Static Function OpenSx2Temp(cEmp)

	SX2->(dbclosearea())
	Use ("SX2" + cEmp + "0") Shared New Alias "SX2" via __LocalDriver
	Set index to ("SX2" + cEmp + "0")
	
Return