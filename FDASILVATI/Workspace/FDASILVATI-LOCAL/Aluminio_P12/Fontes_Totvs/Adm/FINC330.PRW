#Include "PROTHEUS.CH"
#Include "APWIZARD.CH"
#Include "TBICONN.CH"
#Include "FINC330.CH"
#Include "REPORT.CH"

//Alterado FSW - 05/11 (CNI) - Adaptacao da rotina para apresentar dados utilizando Tree e tReport para relatorio.

Static nNivelGlb := 1
// PACOTE FNC 00000018102010
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FINC330   บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPosicao Geral Contas a Pagar Consolidada                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FINC330()  

	Private oFolder		:= Nil
	Private aTmpTabs	:= {}
	Private aMarks		:= {}
	Private aPanels		:= {}
	Private aCampos     := {}
	Private aCpos   	:= {}
	Private oWizard 	:= Nil
	Private aIndexCab	:= {}
	Private aGetD 		:= Nil	
	Private aSM0        := AdmAbreSM0()
	Private cFilExpr    := ""
	Private cFilFormat  := xFilial("SE2") //c๓digo da empresa filial unidade de neg๓cio jแ no formato usado pelo CNI (Formato:EEUUFFFF		)

    FC330MTRB(aSM0)
    
	aCpos:=	{{"TRB_OK"  	,""	,STR0001    		,""},;	//"OK"
			{"TRB_GRUPO"	,""	,STR0002  			,""},;	//"Grupo"
			{"TRB_EMP"		,""	,STR0003			,""},;	//"Empresa"
			{"TRB_UNID"		,""	,STR0004			,""},;	//"Unid.Org."
			{"TRB_FILEMP"	,""	,OemToAnsi(STR0005)	,""}}	//"Descri็ใo"

	FC330WZD()

 	dbSelectArea('TRB')
	dbCloseArea()
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |FC330Wzd()บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de telas geradas atraves do Wizard                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330WZD() 

	Local	cMarca		:=	GetMark ()
	Local	lInverte	:= .F.
	Local 	lMark		:= .F.
	
	Local	c2Procura	:=	Space(50)
	Local	o2Procura
	Local	aList		:=	{}
	Local	aList2		:=	{}
	Local   oFont
	Local	oMSSelect
	Local   nIndBox
	
	Local alPergs	:= {}
	Local alRetEmp	:= {}
	Local alGrpEmp	:= {}   
	
    //////////////////////////////////////////
	//Variaveis de usa na tela 3- parametros//
	////////////////////////////////////////// 
	Local nlTela	:= 0  
	
	Local nlI		:= 0	                                                            

	Local alOpc1	:= 	{STR0006		,STR0007} 										//"1=Filial"##"2=Empresa"
	Local alOpc2	:= 	{STR0008		,OemToAnsi(STR0009)	,OemToAnsi(STR0010)}		//"1=Da Baixa"##"2=Data Digita็ใo"##"3=De Cr้dito"
	Local alOpc3	:= 	{STR0011		,OemToAnsi(STR0012)}  							//"1=Sim"##"2=Nใo"
	Local alOpc4	:= 	{STR0013		,OemToAnsi(STR0014)}                           	//"1=Considera"##"2=Nใo Considera"
	Local alOpc5	:= 	{STR0015		,STR0016			,STR0017,STR0018,STR0019}	//"1=Moeda1"##"2=Moeda2"##"3=Moeda3"##"4=Moeda4"##"5=Moeda5"
	Local alOpc6	:= 	{STR0020		,OemToAnsi(STR0021)}							//"1=Converter"##"2=Nใo Imprimir"
	Local clPicDat	:= 	CtoD("//")    	
	
	Private aIndBox		:= {STR0002,STR0003,STR0022,STR0005}   							//Grupo##Empresa##Unidade##Filial
	Private apRet 		:= 	Array(1,1) 	 													
	Private aStru  		:= {}                                          
	Private aReturn := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"		                                 

	Define FONT oFont NAME "Arial" SIZE 0, -11
	Define FONT oFontB NAME "Arial" SIZE 0, -11 BOLD

	DEFINE WIZARD oWizard TITLE OemToAnsi(STR0023); //"Resumo Geral do Contas  a Pagar"
		HEADER OemToAnsi(STR0024); 					//"Parametriza็ใo Resumo Geral do Contas  a Pagar"
	    MESSAGE "";
	    TEXT OemToAnsi(STR0025) +;					//"Esta rotina define os parโmetros necessarios Resumo Geral "
	    STR0026 + ;									//"do Contas  a Pagar."
	    CRLF +; 
	    OemToAnsi(STR0027) + ;						//"Informe todos os parโmetros corretamente e defina como serแ o"
	    OemToAnsi(STR0028) + ;                     	//"processamento que pode ser executado ao final dos  parโmetros"
	    OemToAnsi(STR0029) ;                       	//"ou deixado para execu็ใo posterior."	
	    NEXT {||.T.} ;
	    FINISH {|| .T. } ;
	    PANEL
	
		//Segunda Pagina 
	   	CREATE PANEL oWizard ;
    	HEADER OemToAnsi(STR0030) ;					//"Sele็ใo das Empresas do Grupo"
    	MESSAGE STR0031 ;                          	//"Selecione as empresas"
        BACK {|| .T. } ;
        NEXT {|| alRetEmp := FC330VRFOK(), alGrpEmp := alRetEmp[1], alRetEmp[2] } ;
        FINISH {|| .T. } ;
        PANEL
			
		@25,05 TO 132,282 LABEL STR0032 OF oWizard:oMPanel[2] PIXEL	//"Grupo de Empresas"
		oMSSelect	:=	MsSelect():New ("TRB", "TRB_OK",,aCpos, @lInverte, @cMarca, {40, 10, 126, 276},,,oWizard:oMPanel[2])
		oMSSelect:oBrowse:lHasMark 	:= 	.f.
		oMSSelect:oBrowse:lCanAllMark	:=	.f.
		
		oChkMark := TCHECKBOX():Create(oWizard:oMPanel[2])
	    oChkMark:cName 		:= "oChkMark"                                      
	    oChkMark:cCaption 	:= STR0033 //'Selecionar Todos '
	    oChkMark:nLeft 		:= 10
	    oChkMark:nTop 		:= 05
		oChkMark:nWidth 	:= 100
		oChkMark:nHeight 	:= 60
		oChkMark:lShowHint 	:= .F.
		oChkMark:lReadOnly 	:= .F.
		oChkMark:Align 		:= 0
		oChkMark:cVariable 	:= "lMark"
		oChkMark:bSetGet 	:= {|u| If(PCount()>0,lMark:=u,lMark) }
		oChkMark:bChange 	:= {||FC330MARC(lMark, cMarca ), oMSSelect:oBrowse:Refresh() }
		oChkMark:lVisibleControl := .T.

		oIndBox := TCOMBOBOX():Create(oWizard:oMPanel[2])
		oIndBox:cName 		:= "oIndBox"
		oIndBox:cCaption 	:= "Indice"
		oIndBox:nLeft 		:= 05
		oIndBox:nTop 		:= 30
		oIndBox:nWidth 		:= 200
		oIndBox:nHeight 	:= 21
		oIndBox:lShowHint 	:= .F.
		oIndBox:lReadOnly 	:= .F.
		oIndBox:Align 		:= 0
		oIndBox:cVariable 	:= "nIndBox"
		oIndBox:bSetGet 	:= {|u| If(PCount()>0,nIndBox:=u,nIndBox) }
		oIndBox:aItems 		:= aIndBox
		oIndBox:nAt 		:= 1
		oIndBox:bChange 	:= {|| TRB->( dbSetOrder(oIndBox:nAt ) ) }
		oIndBox:lVisibleControl := .T.
									
        TSay ():New (17, 150, {||STR0034}, oWizard:oMPanel[2],,oFont,.F.,.F.,.F., .T.,,, 100, 10, .F., .F., .F., .F., .F.)	//"Pesquisar"
        o2Procura := TGet ():New (15, 176, {|u| Iif(PCount()==0,c2Procura,c2Procura:=u)}, oWizard:oMPanel[2], 100, 9, "@!",{|| FC330FIND(2,oMSSelect,c2Procura,aList2)},,,,,, .T.)
	
		//Terceira Pagina 
		CREATE PANEL oWizard ;
		HEADER OemToAnsi(STR0035) ;		//"Parโmetros"
		MESSAGE OemToAnsi(STR0036) ; 	//"Informe os parโmetros"
		BACK {|| TRB->(DbGoTop()), .T. } ;
		NEXT {|| .T. } ;
   		FINISH {|| MsgRun('Gerando Drill-Down de Visualiza็ใo...','Aguarde',{|| FC330DRILL(alGrpEmp)}),.T. } ;
		PANEL 
		
		aADD(alPergs ,{2,STR0038 ,''			   	  	,alOpc2				,50	,'Pertence("123")' 	, .F.})//'Lista baixas por'
		aADD(alPergs ,{2,STR0039 ,''			   	  	,alOpc3			   	,25	,'Pertence("12")' 	, .F.})//'Seleciona Tipos'

		aADD(alPergs ,{1,STR0040 ,''		  			,'@!'				,''	,''					,''	  	,25,.F.})//'Prefixo Inicial' 
		aADD(alPergs ,{1,STR0041 ,''		  			,'@!'				,''	,''					,''	  	,25,.F.})//'Prefixo Final'

		aADD(alPergs ,{2,STR0042 ,''		   			,alOpc3			   	,25	,'Pertence("12")' 	, .F.})//'Considera Juros'
		aADD(alPergs ,{2,STR0043 ,''					,alOpc3		  		,50	,'Pertence("12")' 	, .F.})//'Considera Pedido de Compras'
		aADD(alPergs ,{2,STR0044 ,''		  			,alOpc3		   		,25	,'Pertence("12")' 	, .F.})//'Compoe Saldo Retroativo'
		aADD(alPergs ,{2,STR0045 ,''					,alOpc5		  		,50	,'Pertence("12345")', .F.})//'Qual Moeda'
		aADD(alPergs ,{2,STR0046 ,''					,alOpc6		  		,50	,'Pertence("12")'	, .F.})//'Outras Moedas'
		aADD(alPergs ,{2,STR0047 ,''					,alOpc4				,50 ,'Pertence("12")'	, .F.})//'Quanto a TES Pedido de Compra'
                               
		If Len(apRet[1]) == 1
			apRet[1] := Array(Len(alPergs)) 
			For nlI := 1 to Len(apRet[1])
				apRet[1][nlI] := Space(03)
			Next nlI
		EndIf  
		                                  
	 	ParamBox(alPergs ,STR0048 ,apRet[1],,, .T.,,,oWizard:oMPanel[3],, .F.,)   		

	ACTIVATE WIZARD oWizard CENTERED

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |FC330MTrb บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta Trabalho							                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330MTRB(aTrb)

	Local aCampos	:=	{}
	Local cArq		:=	""
	Local nI,Na		:=	0
	Local aIndBox	:= {}
	Local aIndBoxK	:= 	{}
	Local cNewAlias := "TRB"
	
    aAdd( aCampos,  { "TRB_OK"     ,"C",02,0 } ) 
	aAdd( aCampos,  { "TRB_GRUPO"  ,"C",03,0 } ) 
	aAdd( aCampos,  { "TRB_EMP"    ,"C",03,0 } ) 
	aAdd( aCampos,  { "TRB_UNID"   ,"C",02,0 } ) 
	aAdd( aCampos,  { "TRB_FILEMP" ,"C",40,0 } ) 	

	cArq	:=	CriaTrab(aCampos)
	dbUseArea(.T., __LocalDriver, cArq, cNewAlias )

	//Adiciona as Chaves de indices
	aAdd( aIndBoxK , "TRB_GRUPO" )
	aAdd( aIndBoxK , "TRB_EMP" )
	aAdd( aIndBoxK , "TRB_UNID" )
	aAdd( aIndBoxK , "TRB_FILEMP" )
	 
	dbSelectArea( "TRB" ) 
    For nA := 1 To Len( aIndBoxK )
	    INDEX ON &(aIndBoxK[nA]) TO (cNewAlias+StrZero(nA,2))
    Next nA

    (cNewAlias)->( dbClearIndex() ) 
    
    For nA := 1 To Len( aIndBoxK ) 
	    (cNewAlias)->( dbSetIndex(cNewAlias+StrZero(nA,2)) ) 
    Next nA

	For nI := 1 To Len(aTRB)
		RecLock("TRB", .T.) 
		TRB->TRB_GRUPO   := aTRB[nI][1]
	    TRB->TRB_EMP     := aTRB[nI][3]
		TRB->TRB_UNID    := aTRB[nI][4]
		TRB->TRB_FILEMP  := aTRB[nI][5]
		TRB->(MSUNLOCK())
	Next nI 
	
	TRB->(dbGotop())
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFC330Find บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcura  de acordo com rotina do Wizard                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330FIND(nOpcao,oObj,cProcura,aList) 
	
	Local	lRet	:=	.T.
	Local	nPos	:=	0
	
	
	nPos	:=	aScan(aList,{|aX| AllTrim(cProcura)==Left(aX[1],Len(AllTrim(cProcura)))})
	
	If nOpcao==1
		oObj:nAT := Iif(nPos==0,1,nPos)
		oObj:Refresh()
	Else
		dbSelectArea("TRB")
		TRB->(dbSeek(AllTrim(cProcura)))
		oObj:oBrowse:Refresh()
	EndIf  

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |FC330Marc บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeleciona opcoes.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330MARC(llMarc,cpMarca)

Local cRec := RECNO()

	dbSelectArea("TRB")
	TRB->(dbGoTop())

	If llMarc
		While TRB->(!Eof())
			If RecLock("TRB",.F.)
				Replace TRB->TRB_OK With cpMarca
				MsUnLock()
			EndIf
			TRB->(dbSkip())
		EndDo
	Else
		While TRB->(!Eof())
			If RecLock("TRB",.F.)
				Replace TRB->TRB_OK With Space(2)
				MsUnLock()
			EndIf
			TRB->(dbSkip())
		EndDo
	EndIf

	TRB->(dbGoto(cRec))    //Posiciona no registro Atual

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao	 |FC330VrfOKบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica selecao.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330VRFOK()

	Local llReturn := .T.
	Local alOk := {}
	
	DbSelectArea('TRB')
	TRB->(DbGoTop())
	While TRB->(!EOF())
		If !Empty(TRB->TRB_OK) 
			aAdd(alOk,{TRB->TRB_OK,Iif(!Empty(TRB->TRB_GRUPO),TRB->TRB_GRUPO,"-");
								,Iif(!Empty(TRB->TRB_FILEMP),TRB->TRB_FILEMP,"-");
								,Iif(!Empty(TRB->TRB_EMP),TRB->TRB_EMP,"-");
								,Iif(!Empty(TRB->TRB_UNID),TRB->TRB_UNID,"-")})				
		EndIf
		TRB->(DbSkip())
	EndDo  
	
	If Empty(alOk)
		llReturn := .F.		
		Aviso(OemToAnsi(STR0049),STR0050,{STR0051}) 
		TRB->(DbGoTop())		
	EndIf

Return {alOk, llReturn}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |FC330DrillบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta toda estrutura do Drill-Down e atualizacao dos valoresบฑฑ                                                          
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330DRILL(alGrpEmp)                                           

	Local aVal := {}
	Local cArqTmp	:= ""
	Local clAlias	:= ""
	Local clHeader	:= "" 
	     
	Local lEnchBar  := .F. // Se a janela de diแlogo possuirแ enchoicebar (.T.)
	Local lPadrao   := .F. // Se a janela deve respeitar as medidas padr๕es do Protheus (.T.) ou usar o mแximo disponํvel (.F.)
	Local nMinY	    := 400 // Altura mํnima da janela

  	Local aSize		:= MsAdvSize(lEnchBar, lPadrao, nMinY) 

	Local oOk		:= LoadBitmap( GetResources() , 'PMSMAIS'  ) // Sinal de mais ( + )
	Local oNo		:= LoadBitmap( GetResources() , 'PMSMENOS' ) // Sinal de menos( - )
	Local oFnt1		:= Nil
	Local oDlg		:= Nil

	Local nX		:= 0  
	Local nY		:= 0  	
	Local nZ 		:= 0 
	Local nlI		:= 0
	Local nlK		:= 0
	Local nlJ		:= 0
	Local nlF		:= 0
	Local nlAte		:= 0  
	Local nlTamGlo	:= 0
	Local llNum     := .T.
	Local nlAux		:= 0
	 
	Local alNiv2	:= {}
	Local alNiv3	:= {}
	Local alNiv4	:= {}
	Local alNiv5	:= {}
	Local clNivel 	:= ""
	
	Local nlGuarda	:= 0 
    Local nlCont	:= 1
	Local nlCont2	:= 1          
    Local nlCt 		:= 0
    Local clDesc 	:= ""            
    Local nlTotSup 	:= 0
	
		
	Local aHeadLst	:= {}

	Local clAux   	:= ""
	Local clBLine	:= ""    
	Local clBkpEmp	:= ""
	
	Local mv_par07 := Val(apRet[1][7])  
	Local clFil    	:= ""

	Local aButtons    := {}
	Private aNivel2	:= {}
	Private aNivel3	:= {}
	Private aNivel4	:= {}
	Private aNivel5	:= {}	
	Private aCols	:= {}
	Private aHeader := {}
	Private oGetDados
	Private oTree   
	Private aRotina := {{"Pesquisar"	, "AxPesqui", 0, 1},;
                    {"Visualizar"	, "AxVisual", 0, 2},;
                    {"Incluir"		, "AxInclui", 0, 3},;
                    {"Alterar"		, "AxAltera", 0, 4},;
                    {"Excluir"		, "AxDeleta", 0, 5}}
	
	Private cpCondic:= "" 
	Private oLbx	:= Nil
	Private aLbx	:= {}
	Private aGlobal	:= {}
	Private nNivelMin:= 6  

	
//Alterado FSW - 05/11 (CNI)                      
//	AADD(aButtons,{"PMSEXCEL"	, {|| FC330EXCEL(aLbx)}		,STR0094,STR0094 })
//  AADD(aButtons,{"TRIRIGHT" 	, {|| FC330DTREE(1,.F.)}	,STR0097,STR0097 })
//  AADD(aButtons,{"TRILEFT"	, {|| FC330DTREE(2,.F.)}	,STR0098,STR0098 })
//  AADD(aButtons,{"PGNEXT"		, {|| FC330DTREE(1,.T.)}	,STR0099,STR0099 })
//  AADD(aButtons,{"PGPREV"		, {|| FC330DTREE(2,.T.)}	,STR0100,STR0100 })
    AADD(aButtons,{"RELAT"		, {|| FC330REL()}			,STR0101,STR0101 }) //Relatorio
                         

    clBkpEmp := cEmpAnt  
    clBkpFil := cFilAnt  
          
	For nlI := 1 to Len(alGrpEmp)
	     clFil := AllTRim(alGrpEmp[nlI][4])+AllTrim(alGrpEmp[nlI][5])+AllTrim(alGrpEmp[nlI][3])		
		If cFilAnt != clFil	
			cFilAnt := clFil 
	   	EndIf		
		aAdd(aVal, FC330Calc(,,,,,@llNum))
	Next nlI           
	
    cEmpAnt := clBkpEmp  
    cFilAnt := clBkpFil 
                                           
	aADD(aGlobal,{1, .F.,STR0052," "," "," "," ",0	,0	,"01"})  	//"COMPRAS (no mes)"
	aADD(aGlobal,{1, .F.,STR0053," "," "," "," ",0	,0	,"02"}) 	//"A Vista"
	aADD(aGlobal,{1, .F.,STR0054," "," "," "," ",0	,0	,"03"}) 	//"A Prazo"
	                                   	
	aADD(aGlobal,{1, .F.,STR0055 ," "," "," "," ",0	,0	,"04"}) //"VALORES BAIXADOS"
	aADD(aGlobal,{1, .F.,STR0056 ," "," "," "," ",0 ,0	,"05"}) //"Recebido"
	aADD(aGlobal,{1, .F.,STR0057 ," "," "," "," ",0	,0	,"06"}) //"Taxa de Juros"
	aADD(aGlobal,{1, .F.,STR0058 ," "," "," "," ",0	,0	,"07"}) //"Multa"
	aADD(aGlobal,{1, .F.,STR0059 ," "," "," "," ",0	,0	,"08"}) //"Correcao"
	aADD(aGlobal,{1, .F.,STR0060 ," "," "," "," ",0	,0	,"09"}) //"Descontos"
	aADD(aGlobal,{1, .F.,STR0061 ," "," "," "," ",0	,0	,"10"}) //"Pgto Antecipado"
	aADD(aGlobal,{1, .F.,STR0062 ," "," "," "," ",0	,0	,"11"})	//"ORIGINAL"
	
	aADD(aGlobal,{1, .F.,STR0063 ," "," "," "," ",0	,0	,"12"	})  //"TITULOS A VENCER"
	aADD(aGlobal,{1, .F.,STR0064 ," "," "," "," ",0	,0	,"13"	})	//"Ate 15 Dias"
	aADD(aGlobal,{1, .F.,STR0065 ," "," "," "," ",0	,0	,"14"	})	//"De 16 a 30 dias"
	aADD(aGlobal,{1, .F.,STR0066 ," "," "," "," ",0	,0	,"15"	})	//"De 31 a 60 dias"
	aADD(aGlobal,{1, .F.,STR0067 ," "," "," "," ",0	,0	,"16"	})	//"De 61 a 90 dias"
	aADD(aGlobal,{1, .F.,STR0068 ," "," "," "," ",0	,0	,"17"	})	//"Acima de 90 Dias

	aADD(aGlobal,{1, .F.,STR0069 ," "," "," "," ",0	,0	,"18"	}) 	//"TITULOS VENCIDOS"
	aADD(aGlobal,{1, .F.,STR0064 ," "," "," "," ",0	,0	,"19"	}) 	//"Ate 15 Dias"
	aADD(aGlobal,{1, .F.,STR0065 ," "," "," "," ",0	,0	,"20"	}) 	//"De 16 a 30 dias"
	aADD(aGlobal,{1, .F.,STR0066 ," "," "," "," ",0	,0	,"21"	}) 	//"De 31 a 60 dias"
	aADD(aGlobal,{1, .F.,STR0067 ," "," "," "," ",0	,0	,"22"	}) 	//"De 61 a 90 dias"
	aADD(aGlobal,{1, .F.,STR0068 ," "," "," "," ",0	,0	,"23"	}) 	//"Acima de 90 Dias
	
	aADD(aGlobal,{1, .F.,STR0070 ," "," "," "," ",0	,0	,"24"	}) 	//"POR TIPO DE TITULO"
	aADD(aGlobal,{1, .F.,STR0071 ," "," "," "," ",0	,0	,"25"	}) 	//"Duplicatas"
	aADD(aGlobal,{1, .F.,STR0072 ," "," "," "," ",0	,0	,"26"	}) 	//"Notas Fiscais"
	aADD(aGlobal,{1, .F.,STR0073 ," "," "," "," ",0	,0	,"27"	}) 	//"Cheque Pre-Datados" 
	aADD(aGlobal,{1, .F.,STR0090 ," "," "," "," ",0	,0	,"28"	}) 	//"Carne de Pagamento" 
	aADD(aGlobal,{1, .F.,STR0074 ," "," "," "," ",0	,0	,"29"	}) 	//"Impostos"
	aADD(aGlobal,{1, .F.,STR0075 ," "," "," "," ",0	,0	,"30"	}) 	//"Pagamentos Antecipados"
	aADD(aGlobal,{1, .F.,STR0076 ," "," "," "," ",0	,0	,"31"	}) 	//"Notas de Debito"
	aADD(aGlobal,{1, .F.,STR0077 ," "," "," "," ",0	,0	,"32"	}) 	//"Outros"
	
	// Pedidos de Compras
	If Val(apRet[1][6]) == 1
		aADD(aGlobal,{1, .F.,STR0078 ," "," "," "," ",0	 ,0	,"33"	})	//"PEDIDOS DE COMPRA ATRASADOS"
		aADD(aGlobal,{1, .F.,STR0064 ," "," "," "," ",0	,0	,"34"	}) 	//"Ate 15 Dias"
		aADD(aGlobal,{1, .F.,STR0065 ," "," "," "," ",0	,0	,"35"	}) 	//"De 16 a 30 dias"
		aADD(aGlobal,{1, .F.,STR0066 ," "," "," "," ",0	,0	,"36"	}) 	//"De 31 a 60 dias"
		aADD(aGlobal,{1, .F.,STR0067 ," "," "," "," ",0	,0	,"37"	}) 	//"De 61 a 90 dias"
		aADD(aGlobal,{1, .F.,STR0068 ," "," "," "," ",0	,0	,"38"	}) 	//"Acima de 90 Dias
		
		aADD(aGlobal,{1, .F.,STR0079 ," "," "," "," ",0	,0	,"39"	})	//"PEDIDOS DE COMPRA ADIANTADOS"
		aADD(aGlobal,{1, .F.,STR0064 ," "," "," "," ",0	,0	,"40"	}) 	//"Ate 15 Dias"
		aADD(aGlobal,{1, .F.,STR0065 ," "," "," "," ",0	,0	,"41"	}) 	//"De 16 a 30 dias"
		aADD(aGlobal,{1, .F.,STR0066 ," "," "," "," ",0	,0	,"42"	}) 	//"De 31 a 60 dias"
		aADD(aGlobal,{1, .F.,STR0067 ," "," "," "," ",0	,0	,"43"	}) 	//"De 61 a 90 dias"
		aADD(aGlobal,{1, .F.,STR0068 ," "," "," "," ",0	,0	,"44"	}) 	//"Acima de 90 Dias
	EndIf                                          		

	nlTamGlo := Len(aGlobal)
 	For nlI	:= 1 to nlTamGlo
		alNiv2	:= {}
		alNiv3	:= {}
		alNiv4	:= {}	
		alNiv5	:= {}		
				
		aAdd(alNiv2,{" ","00"})
		aAdd(alNiv3,{" ","00"})
		aAdd(alNiv4,{" ","00"})
		aAdd(alNiv5,{" ","00"})
		For nlJ :=1 to Len(alGrpEmp)                                       	
			clNivel := "" 
			For nlK := 2 to Len(alGrpEmp[nlJ])
				If nlK == 2                           
					If (nlPos:= aScan(alNiv2,{|x| x[1] == alGrpEmp[nlJ][2] })) > 0
				 		clNivel += aGlobal[nlI][10]+"."+alNiv2[nlPos][2]
                	Else                               
                		aAdd(alNiv2, {alGrpEmp[nlJ][2], Soma1(alNiv2[Len(alNiv2)][2])})	
                		clNivel += aGlobal[nlI][10]+"."+alNiv2[Len(alNiv2)][2]          
	                	aAdd(aGlobal, {nlK, .F.,aGlobal[nlI][3],alGrpEmp[nlJ][2]," "," "," ",0 	,0,clNivel })
                	EndIf                                                         
				ElseIf nlK == 3 
			 		If (nlPos:= aScan(alNiv3,{|x| x[1] == alGrpEmp[nlJ][4] })) > 0
				 		clNivel += "."+alNiv3[nlPos][2]    
                	Else                               
                		aAdd(alNiv3, {alGrpEmp[nlJ][4], Soma1(alNiv3[Len(alNiv3)][2])})	
                		clNivel += "."+alNiv3[Len(alNiv3)][2]          
	    		 		aAdd(aGlobal, {nlK, .F.,aGlobal[nlI][3],aGlobal[Len(aGlobal)][4],alGrpEmp[nlJ][4]," "," ",0 	,0, clNivel})  						
                	EndIf 
				ElseIf nlK == 4 
					If (nlPos:= aScan(alNiv4,{|x| x[1] == alGrpEmp[nlJ][5] })) > 0
				 		clNivel += "."+alNiv4[nlPos][2]
                	Else                               
                		aAdd(alNiv4, {alGrpEmp[nlJ][5], Soma1(alNiv4[Len(alNiv4)][2])})	
                		clNivel += "."+alNiv4[Len(alNiv4)][2]          
    			 		aAdd(aGlobal, {nlK, .F.,aGlobal[nlI][3],aGlobal[Len(aGlobal)][4],aGlobal[Len(aGlobal)][5],alGrpEmp[nlJ][5]," ",0 	,0 ,clNivel}) 
	               	EndIf 
			 	ElseIf nlK == 5 
			 		If (nlPos:= aScan(alNiv5,{|x| x[1] == alGrpEmp[nlJ][3] })) > 0
				 		clNivel += "."+alNiv5[nlPos][2]
	    		 		aAdd(aGlobal, {nlK, .F.,aGlobal[nlI][3],aGlobal[Len(aGlobal)][4],aGlobal[Len(aGlobal)][5],aGlobal[Len(aGlobal)][6],alGrpEmp[nlJ][3],0 ,0	,clNivel }) 									
                	Else                               
                		aAdd(alNiv5, {alGrpEmp[nlJ][3], Soma1(alNiv5[Len(alNiv5)][2])})	
                		clNivel += "."+alNiv5[Len(alNiv5)][2]          
	    		 		aAdd(aGlobal, {nlK, .F.,aGlobal[nlI][3],aGlobal[Len(aGlobal)][4],aGlobal[Len(aGlobal)][5],aGlobal[Len(aGlobal)][6],alGrpEmp[nlJ][3],0 ,0	,clNivel }) 									
                	EndIf 
				EndIf																																									 
			Next nlK
		Next nlJ
	Next nlI

	nlAte := Iif(!Empty(aGlobal),Len(aGlobal[1])-2,(Aviso(STR0081, STR0080, {STR0001}), -1)) //"Atencao"##"Nenhum arquivo encontrado"##"Ok"
	If nlAte == -1
		Return .F.
	EndIf
	aSort(aGlobal,,,{|aLx, aLy| aLx[10]  <  aLy[10]  })		 
	
	FC330Tot(aVal)
                                         
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Alimenta a ListBox apenas com o Grupo        ณ
	//ณ neste caso sendo o nivel 1 da Array aGlobal  ณ
	//ณ ignorando os demais niveis que serao abertos ณ
	//ณ quando clicar no sinal de mais(+) da ListBox ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 To Len(aGlobal)
		If aGlobal[nX][1] == 1
			aAdd(aLbx, aGlobal[nX])
		EndIf
	Next nX 
	aSort(aLbx,,,{|aLx, aLy| aLx[10] <  aLy[10] })		 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria Cabecalho do TwBrowse |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aHeadLst,''		)	//Ok -> (+)(-)              
	
	aAdd(aHeadLst, STR0082 	)	//DESCRICAO 
	aAdd(aHeadLst, STR0083	)	//GRUPO
	aAdd(aHeadLst, STR0084	)	//EMPRESA
	aAdd(aHeadLst, STR0085	)	//UNIDADE
	aAdd(aHeadLst, STR0086	)	//FILIAL
	aAdd(aHeadLst, STR0087	)	//VALORES
	aAdd(aHeadLst, STR0088	)	//QUANTIDADE
	
	//Define dimensoes da tela
	aSize		:= MsAdvSize(,.F.,430)
	aObjects	:= {{ 100, 157 , .T., .T. }}
	aInfo		:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
	aPosObj		:= MsObjSize( aInfo, aObjects )
	
	Define MsDialog oDlg Title STR0089 FROM aSize[7],aSize[2] To aSize[6],aSize[5] Pixel  //"Posicao Geral Contas a Pagar Consolidada"
				
		//Monta GetDados
		FC330MtaGetDad(@oDlg, @oGetDados,aPosObj) 						
		
		//Monta Tree						
		FC330MtaTree(@oDlg, aPosObj) 		

	
	/*---------------------------------------------------------------------------------------------------------------------------------------------
		oLbx := TWBrowse():New( 12, 00, aSize[3]-3,aSize[4]-12,, ;
			aHeadLst, {5, 110, 70, 40, 40, 40}, ;
			oDlg,,,,,{|nRow,nCol,nFlags| FC330ATULIS(aHeadLst) },,,,,,,,, .T.,,,,.T.,.T.)
		
		Define Font oFnt1 Name 'COURIER NEW' Size 08, 14
		oLbx:oFont := oFnt1
		oLbx:SetArray( aLbx )
        oLbx:bLine := {|| { If( aLbx[oLbx:nAt][1] <= nNivelMin, If( aLbx[oLbx:nAt][2], oNo, oOk ) , NIL ) ,; 
        	Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][3],;
        	Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][4],;
        	Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][5],;
        	Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][6],;
        	Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][7],;
        	Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-2]	,'@E 99,999,999,999.99') ,;
       		Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-1]	,'@E 99,999,999,999.99')}}

		oLbx:lUseDefaultColors := .F.  
    ---------------------------------------------------------------------------------------------------------------------------------------------*/
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,aButtons)
	
Return .T.
		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบFuncao    |FC330AtuLisบAutor  ณMicrosiga           บ Data ณ  30/11/10  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณMaximiza e minimiza TwBrowse                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330ATULIS(aHeadLst)

	Local nX 		 := 0
	Local nY 	 	 := 0
	Local nSubTrai	 := 0
	Local nNivel     := aLbx[oLbx:nAt][1]
	Local cQuebra    := Len( AllTrim( aLbx[oLbx:nAt][3] ) )
	Local cGrupo 	 := AllTrim( SubStr( aLbx[oLbx:nAt][3], 1, cQuebra ) )
	Local clEmp		 := aLbx[oLbx:nAt][3]                               
	
	Local nlI		:= 1
	Local nlQntCol	:= Len(aGlobal[1]) - 3
	
	For nlI := 3 to nlQntCol
		&("cpGrupo"+AllTrim(Str(nlI))) := aLbx[oLbx:nAt][nlI]	
	Next nlI
		                             
	If aLbx[oLbx:nAt][2] // Funcao do Botao (-) Regressao

		nNivel := nNivel - 1
		aLbx[oLbx:nAt][2] := !( aLbx[oLbx:nAt][2] )
		
		nX := oLbx:nAt + 1
		nY := Len( aLbx ) - ( oLbx:nAt )
		While nY > 0
			If aLbx[nX][3] == aLbx[oLbx:nAt][3]  .And. SubStr(aLbx[nX][10],1,Len(aLbx[oLbx:nAt][10])) == aLbx[oLbx:nAt][10] .And. aLbx[nX][1] > aLbx[oLbx:nAt][1]
				aDel( aLbx, nX )
				nSubtrai++
			EndIf
			nY--
		EndDo
	
		aSize(aLbx, Len(aLbx)-nSubtrai)
	Else //Funcao do Botao (+) Expandir
		nNivel  := nNivel + 1
		nNivel  := Max( nNivel, nNivelMin )
		aLbx[oLbx:nAt][2] := !( aLbx[oLbx:nAt][2] )
		
		For nX := 1 To Len( aGlobal )
			If aGlobal[nX][3] == clEmp .And. aLbx[oLbx:nAt][10] == SubStr(aGlobal[nX][10],1,Len(aLbx[oLbx:nAt][10])) .And. Len(aGlobal[nX][10]) == (Len(aLbx[oLbx:nAt][10])+3)  .AND. aGlobal[nX][1] <= nNivel
				If FC330VerDup(nlQntCol, nX) .AND. aGlobal[nX][1] == (aLbx[oLbx:nAt][1]+1) 
					aAdd( aLbx, aGlobal[nX] )
					If aGlobal[nX, 1] == (nNivel-1)
						aLbx[Len(aLbx)][2] := .T.
					Else
						aLbx[Len(aLbx)][2] := .F.
					EndIf				
				EndIf
			EndIf
		Next nX
  		aSort(aLbx,,,{|aLx, aLy| aLx[10]  <  aLy[10] })		 
	EndIf
	oLbx:Refresh()

Return .T.                          
             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao	 |FC330VerDupบAutor  ณMicrosiga          บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica Duplicidade                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330VerDup(nlQntCol, nX)
           
	Local nlI		:= 1   
	Local nlInicio	:= 3
	Local nlComp	:= 0                     

	Local llOk		:= .F. 
	
	For nlI := nlInicio to nlQntCol 
		If aGlobal[nX][nlI] != &("cpGrupo"+AllTrim(Str(nlI)))
			If nlComp == (aGlobal[nX][1]-1)
		 		llOk := .T.
				Exit                   
	        EndIf
		Else
			nlComp++		
		EndIf           
	Next nlI    
                 
Return llOk  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |FC330Tot  บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTotaliza Valores e quantidades                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330Tot(aVal)

	Local alNiv2	:= {}
	Local alNiv3	:= {}
	Local alNiv4	:= {}
	Local alNiv5	:= {}
	
	Local nlI		:= 0
	Local nlJ		:= 0 
	Local nlK		:= 0
	Local nlAux		:= 0             
	Local nlCt		:= 0
	Local nlCont	:= 1                         
	Local nlCont2	:= 1
	                                              
	Local clDesc	:= ""   
	Local aRecebido := {}
	Local aTxJuros  := {}
	Local aMulta    := {}
	Local aCorrecao := {}
	Local aDesconto := {}
	                     
	// Gera os Valores do ultimo Nivel: FILIAL
   For nlI := 1 to Len(aGlobal)
      	If aGlobal[nlI][1] == 1
    		clDesc := aGlobal[nlI][3]
    		nlAux := nlI   
    		nlCt++  
    		
			alNiv5	:= {}
    		While nlAux <= Len(aGlobal) .And. clDesc == aGlobal[nlAux][3]
				If aGlobal[nlAux][1] == 5
					aAdd(alNiv5, nlAux)       
    			EndIf	
    			nlAux++ 
    		EndDo   
    		If nlCt == 4 .Or. nlCt == 12 .Or. nlCt == 18 .Or. nlCt == 24 .Or. nlCt == 33 .Or. nlCt == 39
    			nlCont++
    			nlCont2 := 1
    		EndIf  
    		nlGuarda := nlCont2
    		For nlK := 1 to Len(alNiv5)
    			nlCont2 := nlGuarda 
    			If nlCont == 1
    				aGlobal[alNiv5[nlK]][8] := aVal[nlK][nlCont][nlCont2]
		   		   	aGlobal[alNiv5[nlK]][9] := 0	    
    			ElseIf nlCont == 2
    				If nlCont == 2 .And. nlCont2 == 1
	    			  	if clDesc == "VALORES BAIXADOS"
		    			  	aGlobal[alNiv5[nlK]][8] := aVal[nlK][2][1]
	    				Else
    	    				aGlobal[alNiv5[nlK]][8] := 0
				   	   		aGlobal[alNiv5[nlK]][9] := 0
		   				EndIf
		   			ElseIf nlCont == 2 .And. (nlCont2-1) == 7
		   				if clDesc == "Original"
        					aGlobal[alNiv5[nlK]][8] := aRecebido[nlK] + aTxJuros[nlK] + aMulta[nlK] + aCorrecao[nlK] + aDesconto[nlK] //Original  //aVal[nlK][2,1]+aVal[nlK][2,2]+aVal[nlK][2,3]+aVal[nlK][2,4]+aVal[nlK][2,5]
		   		   		Else
							aGlobal[alNiv5[nlK]][8] := aRecebido[nlK] - aTxJuros[nlK] - aMulta[nlK] - aCorrecao[nlK] + aDesconto[nlK] //Original  //aVal[nlK][2,1]+aVal[nlK][2,2]+aVal[nlK][2,3]+aVal[nlK][2,4]+aVal[nlK][2,5]		   		   		
			   		   	EndIf
			   		   	
		   		   		aGlobal[alNiv5[nlK]][9] := 0
    				Else                                             
			   			aGlobal[alNiv5[nlK]][8] := aVal[nlK][nlCont][nlCont2-1]
			                          
					    if clDesc == STR0056
				 			aadd (aRecebido, aGlobal[alNiv5[nlK]][8])
			   		    EndIf
						
						if clDesc == STR0057
							aadd (aTxJuros,  aGlobal[alNiv5[nlK]][8])
			   		    EndIf
						
						if clDesc == STR0058
							aadd (aMulta,    aGlobal[alNiv5[nlK]][8])
			   		    EndIf
				    	
				    	if clDesc == STR0059
					    	aadd (aCorrecao, aGlobal[alNiv5[nlK]][8])
			   		    EndIf
						
						if clDesc == STR0060
							aadd (aDesconto, aGlobal[alNiv5[nlK]][8])
			   		    EndIf
						                                       //oswaldo
			   			
			   			aGlobal[alNiv5[nlK]][9] := 0
			   		EndIf
        		ElseIf nlCont > 2 .And. nlCont < 5
 	        			aGlobal[alNiv5[nlK]][8]  := aVal[nlK][nlCont][nlCont2][1]
	        	   		aGlobal[alNiv5[nlK]][9]  := aVal[nlK][nlCont][nlCont2][2]
	      		ElseIf nlCont == 5     

					If nlCont == 5 .And. nlCont2 == 1
						aGlobal[alNiv5[nlK]][8] := aVal[nlK][5,1]+aVal[nlK][5,2]+aVal[nlK][5,3]+aVal[nlK][5,4]+aVal[nlK][5,5]+aVal[nlK][5,6]+aVal[nlK][5,7]+aVal[nlK][5,8]
	        			aGlobal[alNiv5[nlK]][9]:= 0
	     			Else
						aGlobal[alNiv5[nlK]][8] := aVal[nlK][nlCont][nlCont2-1]
		   		   		aGlobal[alNiv5[nlK]][9] := 0
					EndIf        			
        		ElseIf nlCont == 6 
        			If nlCont == 6 .And. nlCont2 == 1
        				aGlobal[alNiv5[nlK]][8] := aVal[nlK][6,1]+aVal[nlK][6,2]+aVal[nlK][6,3]+aVal[nlK][6,4]+aVal[nlK][6,5]  
        				aGlobal[alNiv5[nlK]][9]:= 0
        			Else
        				aGlobal[alNiv5[nlK]][8] := aVal[nlK][nlCont][nlCont2-1]
		   		   		aGlobal[alNiv5[nlK]][9] := 0
        			EndIf	
     			ElseIf nlCont == 7 
     				If nlCont == 7 .And. nlCont2 == 1                                 
     				    aGlobal[alNiv5[nlK]][8] := aVal[nlK][7,1]+aVal[nlK][7,2]+aVal[nlK][7,3]+aVal[nlK][7,4]+aVal[nlK][7,5]
        				aGlobal[alNiv5[nlK]][9]:= 0                                                                            
        			Else
        				aGlobal[alNiv5[nlK]][8] := aVal[nlK][nlCont][nlCont2-1]
		   		   		aGlobal[alNiv5[nlK]][9] := 0     				
     				EndIf
        		EndIf
        		nlCont2++
        	Next nlK
       		nlI := nlAux-1    	
    	EndIf
    Next nlI 
                                              
    
    // Sobre a Arvore de niveis e vai gerando a totalizacao nos niveis
	alNiv2	:= {}
	alNiv3	:= {}
	alNiv4	:= {}
	alNiv5	:= {}	
   
	For nlI := Len(aGlobal) to 1 Step -1
		If aGlobal[nlI][1] == 5
			aAdd(alNiv5, {aGlobal[nlI][6], aGlobal[nlI][8], aGlobal[nlI][9]})
		ElseIf aGlobal[nlI][1] == 4
			For nlJ := 1 to Len(alNiv5)
				If alNiv5[nlJ][1] == aGlobal[nlI][6]
					aGlobal[nlI][8] += alNiv5[nlJ][2] 
					aGlobal[nlI][9] += alNiv5[nlJ][3]			
				EndIf
			Next nlJ		                               
			aAdd(alNiv4, {aGlobal[nlI][5],aGlobal[nlI][8], aGlobal[nlI][9]})
		ElseIf aGlobal[nlI][1] == 3
			For nlJ := 1 to Len(alNiv4)
				If alNiv4[nlJ][1] == aGlobal[nlI][5]
					aGlobal[nlI][8] += alNiv4[nlJ][2] 
					aGlobal[nlI][9] += alNiv4[nlJ][3]			
				EndIf
			Next nlJ		                               
			aAdd(alNiv3, {aGlobal[nlI][4],aGlobal[nlI][8], aGlobal[nlI][9]})
		ElseIf aGlobal[nlI][1] == 2
			For nlJ := 1 to Len(alNiv3)
				If alNiv3[nlJ][1] == aGlobal[nlI][4]
					aGlobal[nlI][8] += alNiv3[nlJ][2] 
					aGlobal[nlI][9] += alNiv3[nlJ][3]			
				EndIf
			Next nlJ		                               
			aAdd(alNiv2, {aGlobal[nlI][3],aGlobal[nlI][8], aGlobal[nlI][9]})						
		ElseIf aGlobal[nlI][1] == 1
			For nlJ := 1 to Len(alNiv2)
				If alNiv2[nlJ][1] == aGlobal[nlI][3]
					aGlobal[nlI][8] += alNiv2[nlJ][2] 
					aGlobal[nlI][9] += alNiv2[nlJ][3]			
				EndIf
			Next nlJ
			alNiv2	:= {}
			alNiv3	:= {}
			alNiv4	:= {}
			alNiv5	:= {}		                               
		EndIf
	Next nlI
	
Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณFC330Calc ณ Autor ณ Adrianne Furtado      ณ Data ณ 30/11/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna o saldo do item do pedido                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe e ณ FC330Calc()                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330Calc(lEnd,wnRel,cString,oReport,clFilial,llNum)
               
	Local mv_par01 := 1						//1
	Local mv_par02 := Val(apRet[1][1]) 	//1
	Local mv_par03 := 2						//Val(apRet[1][2])
	Local mv_par04 := apRet[1][3] 			//"XXX"
	Local mv_par05 := apRet[1][4] 			//"XXX"
	Local mv_par06 := Val(apRet[1][5]) 	//1
	Local mv_par07 := Val(apRet[1][6]) 	//1
	Local mv_par08 := Val(apRet[1][7]) 	//2
	Local mv_par09 := Val(apRet[1][8]) 	//1
	Local mv_par10 := Val(apRet[1][9]) 	//1
	Local mv_par11 := Val(apRet[1][10]) 	//1
	LOCAL CbCont,CbTxt
	LOCAL tamanho:="P"                  	
	
	//Acumuladores
	LOCAL aCompras 	:= {}
	LOCAL aBaixados	:= {}
	LOCAL aVencer 		:= {}
	LOCAL aVencidos 	:= {}
	LOCAL aAcessoFil  := {}
	LOCAL aTipos 		:= {}
	LOCAL aAdiantados := {}
	LOCAL aAtrasados 	:= {}
	Local aValores 	:= {}
	Local aMedia      := {}
	LOCAL nx 			:= 0
	LOCAL nSaldo 		:= 0
	Local nDias			:= 0
	Local nSaldoAtu	:= 0
	LOCAL cArq 			:= ""
	Local cCondFil
	Local cFilterUser :=	aReturn[7]
	Local nDecs 		:= MsDecimais(mv_par09)
	Local cFiltro
	Local cIndTmp
	Local cAliasTmp
	Local nTipoData 	:= 1     
	Local cSQLSE2		:=	Nil
	Local cFiltSED		:=	Nil
	LOCAL dDataBaixa
	Local nIndex
	Local nMoedaBco := 1
	LOCAL nRecebido:=0       

	#IFDEF TOP
		Local cQuery
		IF TcSrvType() != "AS/400"
			cSQLSE2	:=	If(oReport<>Nil,oReport:Section(1):GetSqlExp('SE2'),Nil)
		Endif
	#ENDIF 
	//cfilant := "0202001"
	//conout(cfilant)	 
	aAcessoFil := 	MatFilCalc(.F.)
	
	If oReport <> Nil
		cFiltSED		:=	If(oReport<>Nil,oReport:Section(1):GetAdvplExp('SED'),Nil)
		IF TcSrvType() != "AS/400"
			#IFNDEF TOP
				cFilterUser	:=	If(oReport<>Nil,oReport:Section(1):GetAdvplExp('SE2'),Nil)
			#ENDIF	
		Endif
	Endif
	//Tipo da data para a composicao do saldo via SaldoTit()
	If mv_par02 == 1			// Data da baixa (E5_BAIXA)
		nTipoData := 1
	ElseIf mv_par02 == 2 	//Data de Digitacao (E5_DTDIGIT)
		nTipoData := 3
	Else							//Data de Disponibilidade (E5_DTDISPO)
		nTipoData := 2
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cbtxt    := SPACE(10)
	cbcont   := 0
	li       := 80
	m_pag    := 1
	PRIVATE  cTipos := ""
	
	//Zerar os Acumuladores
	
	FOR nx:=1 TO 3
		Aadd(aCompras, 0 )
	Next nx
	
	FOR nx:=1 TO 7
		Aadd(aBaixados, 0 )
	Next nx
	
	FOR nx:=1 TO 6
		Aadd(aVencer, { 0, 0 } )
	Next nx
	
	FOR nx:=1 TO 6
		Aadd(aVencidos, { 0, 0 } )
	Next nx
	
	FOR nx:=1 TO 10
		Aadd(aTipos, 0 )
	Next nx
	
	FOR nx:=1 TO 6
		Aadd(aAtrasados, 0 )
	Next nx
	
	FOR nx:=1 TO 5
		Aadd(aAdiantados, 0 )
	Next nx
	
	For nx:=1 TO 2
		Aadd(aMedia, {0,0})
	Next
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se seleciona tipos para total pagamento           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If mv_par03 == 1  
		If llNum
			finaTipos()
			llNum := .F.
		EndIf
	Endif
	
	dbSelectArea("SE2")
	
	dbSetOrder(1)
	If mv_par01 == 1
		dbSeek(xFilial("SE2"))
	Else 
		dbGotop()
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Filtra APENAS os emitidos antes da database, pois este relaณ
	//ณ torio pode ser retroativo.                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	#IFDEF TOP
		IF TcSrvType() != "AS/400"
			aStru  := SE2->(dbStruct())
			cAliasTmp := "FINR330"
			cQuery := ""
			aEval(aStru,{|x| cQuery += ","+AllTrim(x[1])})
			cQuery := "SELECT "+SubStr(cQuery,2)
			cQuery +=         ",R_E_C_N_O_ RECNO "
			cQuery += "FROM "+RetSqlName("SE2")+ " SE2 "
			cQuery += "WHERE "
			
			If mv_par01 == 1                   
				cQuery += "SE2.E2_FILIAL ='"+cFilFormat+"' AND "     //Formato adotado pela CNI: 01DN0001
			Else 
				cQuery += "SE2.E2_FILIAL IN ( "
				For nx:= 1 to len(aAcessoFil)
					If nx == 1
						cQuery += "'" + aAcessoFil[nx][2] + "'"
					Else
						cQuery += ",'" + aAcessoFil[nx][2] + "'"
					Endif
				Next	 
				cQuery += ") AND "		 
			Endif	     
			
			                                         
			cQuery += "SE2.E2_EMISSAO <= '"+Dtos(dDataBase)+"' AND "
			cQuery += "SE2.E2_PREFIXO >= '"+MV_PAR04+"' AND "	
			cQuery += "SE2.E2_PREFIXO <= '"+MV_PAR05+"' AND "
			If mv_par10 == 2 
				cQuery += "SE2.E2_MOEDA = "+Str(MV_PAR09,2)+" AND "
			Endif	
	        
	
			If !Empty(cSQLSE2)
				cQuery += "("+cSqlSE2 +") AND "			
			Endif                                  
	          
			cQuery += "SE2.D_E_L_E_T_=' ' "
	   	
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)	
			For nX :=  1 To Len(aStru)
				If aStru[nX][2] <> "C"
					TcSetField(cAliasTmp,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])                   
				EndIf
			Next nX
		Else
	#ENDIF
			cFiltro := ""
			If Mv_par01 == 1
				cFiltro += "E2_FILIAL>='"+xFilial("SE2")+"'.And."
			Endif
			cFiltro += "Dtos(E2_EMISSAO)<='"+Dtos(dDataBase)+"'.And."
			cFiltro += "E2_PREFIXO>='"+MV_PAR04+"'.And."	
			cFiltro += "E2_PREFIXO<='"+MV_PAR05+"'"
			If mv_par10 == 2 
				cFiltro += ".And.E2_MOEDA ==" +Str(MV_PAR09,2)
			Endif	
			dbSelectArea("SE2")
			dbSetOrder(1)
			cIndTmp := CriaTrab(,.F.)
			IndRegua("SE2",cIndTmp,IndexKey(),,cFiltro)
			nIndTmp := RetIndex("SE2")+1
			#IFNDEF TOP
				DbSetIndex(cIndTmp+OrdBagExt())
			#ENDIF
			DbSetOrder(nIndTmp)
			dbGotop()
			cAliasTmp := "SE2"
	#IFDEF TOP
		Endif
	#ENDIF
	
	// Leitura do SE2 (Contas a Pagar)
	
	dbSelectArea(cAliasTmp)
	
 	While !Eof()
	
		dbSelectArea(cAliasTmp)
	
		IF lEnd 
		
			Exit
		End
	            
		If mv_par03 == 1
			If !FC330InSd(E2_TIPO,mv_par03)
			
				dbSkip()
				Loop
			Endif
		Endif
	   
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Considera filtro do usuario                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !Empty(cFilterUser).and.!(&cFilterUser)
		
			dbSkip()
			Loop
		Endif
			
		IF !Empty(E2_FATURA) .and. Substr(E2_FATURA,1,6) != "NOTFAT" .and. E2_DTFATUR <= dDataBase
		
			dbSkip()
			Loop
		Endif
			
		If mv_par01 == 1 .and. E2_FILIAL != xFilial("SE2")
		
			Exit
		EndIF
	   
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	   //ณ Verifica se  provisขrio ou abatimento ณ
	   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If E2_TIPO $ MVPROVIS+"/"+MVABATIM
		
			dbSkip()
			Loop
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Considera filtro do usuario - SED                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !Empty(cFiltSED)                       
			SED->(DbSetOrder(1))
			SED->(MsSeek(xFilial()+(cAliasTmp)->E2_NATUREZ)) 
			If SED->(!&(cFiltSED))
			
				DbSkip()
				Loop
			Endif
		Endif		
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Calcula o faturamento baseado na data base/item 1 analise    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Month(E2_EMISSAO) == Month(dDatabase) .and. Year(E2_EMISSAO) == Year(dDataBase)
			If FC330InSd(E2_TIPO,mv_par03) .and. !(E2_TIPO $MV_CPNEG+"/"+MVPAGANT)
				nDias := (E2_VENCREA - E2_EMISSAO)
				aCompras[1] += xMoeda(E2_VALOR,E2_MOEDA,MV_PAR09,,,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
				If nDias <= 1                                                                  
					aCompras[2] += xMoeda(E2_VALOR,E2_MOEDA,MV_PAR09,,,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
				Else
					aCompras[3] += xMoeda(E2_VALOR,E2_MOEDA,MV_PAR09,,,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
				Endif
			Endif
		Endif
	    
		nSaldoAtu := 0
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Acumula titulos vencidos/vencer / Item 2 e 3 da analise      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If mv_par08 == 1
			#IFDEF TOP
				IF TcSrvType() != "AS/400"
					// Posiciona SE2 ou SE1 para pegar o saldo do titulo correto
					SE2->(DbGoto((cAliasTmp)->RECNO))
				Endif	
			#ENDIF
			nSaldoAtu := SaldoTit( 	E2_PREFIXO,;
											E2_NUM,;
											E2_PARCELA,;
											E2_TIPO,;
											E2_NATUREZ,;
											"P",;
											E2_FORNECE,;
											MV_PAR09,;
											dDataBase,;
											dDataBase,;
											E2_LOJA,;
											E2_FILIAL,;
											IIf(cPaisLoc=="BRA",E2_TXMOEDA,0),nTipoData )
	
		Else
	    	If cPaisLoc == "BRA"
				nSaldoAtu := xMoeda(E2_SALDO,E2_MOEDA,mv_par09,,,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
			Else
				nSaldoAtu := xMoeda(E2_SALDO,E2_MOEDA,mv_par09,E2_EMISSAO,nDecs+1,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
			EndIf
		Endif                                  
		
		If nSaldoAtu > 0
			nSaldoAtu-=SomaAbat(E2_PREFIXO,E2_NUM,E2_PARCELA,"P",1,,E2_FORNECE,E2_LOJA,E2_FILIAL)
		Endif  
		nSaldoAtu:=Round(NoRound(nSaldoAtu,3),2)
	
		If E2_TIPO $ (MVPAGANT + "/" + MV_CPNEG)		// Substrai as Notas de Debitou ou Adiantamentos
			nSaldoAtu := nSaldoAtu * -1
		Endif
					
		If nSaldoAtu <> 0
			dBaixa := dDataBase
			nJuros := 0
			If mv_par06 == 1
				fa080juros(mv_par09)
			Endif
			If dDataBase < E2_VENCREA .OR. E2_TIPO $ MVPAGANT		//Titulos a vencer			//Titulos a vencer
				nSaldoAtu+=nJuros
				aVencer[1][1] += nSaldoAtu
				aVencer[1][2] ++		
		        nDias := (E2_VENCREA - dDatabase)
				If nDias <= 15
					aVencer[2][1] += nSaldoAtu
					aVencer[2][2] ++

				ElseIf nDias > 15 .And. nDias <= 30
					aVencer[3][1] += nSaldoAtu
					aVencer[3][2] ++
				ElseIf nDias > 30 .And. nDias <= 60
					aVencer[4][1] += nSaldoAtu
					aVencer[4][2] ++
				ElseIf nDias > 60 .And. nDias <= 90
					aVencer[5][1] += nSaldoAtu
					aVencer[5][2] ++
				Else
					aVencer[6][1] += nSaldoAtu
					aVencer[6][2] ++
				Endif
			Else		 	// Titulos Vencidos
				aVencidos[1][1] += nSaldoAtu
				aVencidos[1][2] ++
				nDias := (dDatabase - E2_VENCTO)
				If nDias <= 15                              
	            	aVencidos[2][1] += nSaldoAtu
	            	aVencidos[2][2] ++
		        ElseIf nDias > 15 .And. nDias <= 30
	    	        aVencidos[3][1] += nSaldoAtu
	    	        aVencidos[3][2] ++
		        ElseIf nDias > 30 .And. nDias <= 60
	    	       aVencidos[4][1] += nSaldoAtu
	    	       aVencidos[4][2] ++
		        ElseIf nDias > 60 .And. nDias <= 90
	    	       aVencidos[5][1] += nSaldoAtu
	    	       aVencidos[5][2] ++
		        Else
	    	       aVencidos[6][1] += nSaldoAtu
	    	       aVencidos[6][2] ++
	    	    Endif
			Endif
		Endif
	    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Calcula Tipo de Titulo
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nSaldoAtu <> 0 .and. E2_EMISSAO <= dDatabase
			Do Case
				Case E2_TIPO  $ MVDUPLIC                    //Duplicatas
					aTipos[1] += nSaldoAtu
	            Case E2_TIPO  $ MVNOTAFIS                   //Notas fiscais
					aTipos[2] += nSaldoAtu
				Case E2_TIPO  $ MVCHEQUES                   //Cheque Pre
					aTipos[3] += nSaldoAtu
				Case E2_TIPO   = "CN"                       //Carne de Pagamento
					aTipos[4] += nSaldoAtu
				Case E2_TIPO  $ MVTAXA						//Juros
					aTipos[5] += nSaldoAtu
				Case E2_TIPO  $ MVPAGANT                    //Pagamento antecipado
					aTipos[6] += nSaldoAtu
				Case E2_TIPO $ MV_CPNEG						//Nota de Debito
					aTipos[7] += nSaldoAtu
				OtherWise                                   //Total
					aTipos[8] += nSaldoAtu
			EndCase
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Calcula o P.M.A e P.M.P - indices / item 7 da analise        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nSaldoAtu != 0
			aMedia[1][1] +=(E2_VENCREA-E2_EMISSAO)
			aMedia[1][2] += 1
			aMedia[2][1] += (E2_VENCREA-E2_EMISSAO)*;
						   xMoeda(nSaldoAtu,E2_MOEDA,mv_par09,E2_EMISSAO,nDecs+1,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
			aMedia[2][2] += xMoeda(nSaldoAtu,E2_MOEDA,mv_par09,E2_EMISSAO,nDecs+1,If(cPaisLoc=="BRA",E2_TXMOEDA,0))
		EndIf                                                             
		
		
		dbSelectArea("SE5")
		dbSetOrder(7)			
		If dbSeek(xFilial("SE5")+ (cAliasTmp)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE) )
			If SE5->E5_MOTBX $ 'DSD'                
				aCompras[1] -= xMoeda((cAliasTmp)->E2_VALOR,(cAliasTmp)->E2_MOEDA,MV_PAR09,,,If(cPaisLoc=="BRA",(cAliasTmp)->E2_TXMOEDA,0))
				aCompras[2] -= xMoeda((cAliasTmp)->E2_VALOR,(cAliasTmp)->E2_MOEDA,MV_PAR09,,,If(cPaisLoc=="BRA",(cAliasTmp)->E2_TXMOEDA,0))
			EndIF	
		EndIf   
		 
		dbSelectArea(cAliasTmp)                
		dbSkip()
	EndDo
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Valor Recebido.     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SE5") 
	If mv_par01 == 1
		dbSeek(xFilial("SE5"))
	Else
		dbGotop()
	Endif
	#IFDEF TOP
		aStru  := SE5->(dbStruct())
		cAliasSe5 := "NEWSE5"
		cCondFil := ""
		aEval(aStru,{|x| cCondFil += ","+AllTrim(x[1])})
		cCondFil := "SELECT "+SubStr(cCondFil,2)
		cCondFil +=         ",R_E_C_N_O_ RECNO "
		cCondFil += "FROM "+RetSqlName("SE5") + " SE5 "
		cCondFil += "WHERE " 
		If mv_par01 == 1
			cCondFil += "E5_FILIAL = '" + xFilial("SE5") + "' AND " 
		Else 
			cQuery += "SE5.E5_FILIAL IN ( "
			For nx:= 1 to len(aAcessoFil)
				If nx == 1
					cQuery += "'" + aAcessoFil[nx][2] + "'"
				Else
					cQuery += ",'" + aAcessoFil[nx][2] + "'"
				Endif
			Next
			cQuery += ") AND "			 
		Endif
		cCondFil += "E5_TIPODOC IN ('VL','V2','JR','J2','CM','C2','MT','M2','DC','D2','TL','BA','PA') AND E5_RECPAG = 'P' AND "
		cCondFil += "E5_PREFIXO >= '"+MV_PAR04+"' AND "	
		cCondFil += "E5_PREFIXO <= '"+MV_PAR05+"' AND "
	    If mv_par02 == 1
			cCondFil += "E5_DATA >= '"
		ElseIf mv_par02 == 2
			cCondFil += "E5_DTDIGIT >= '"
		ElseIf mv_par02 == 3
			cCondFil += "E5_DTDISPO >= '"
		Endif				
		cCondFIl += Subs(dtos(dDataBase),1,6)+"01"+"' AND "
	    If mv_par02 == 1
			cCondFil += "E5_DATA <= '"
		ElseIf mv_par02 == 2
			cCondFil += "E5_DTDIGIT <= '"
		ElseIf mv_par02 == 3
			cCondFil += "E5_DTDISPO <= '"
		Endif				
		cCondFIl += Dtos(LastDay(dDataBase))+"' AND "
		cCondFil += "D_E_L_E_T_=' ' "
	   	
		cCondFil := ChangeQuery(cCondFil)
			   	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCondFil),cAliasSe5,.T.,.T.)
		For nX :=  1 To Len(aStru)
			If aStru[nX][2] <> "C"
				TcSetField(cAliasSe5,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
			EndIf
		Next nX
	#ELSE
		cCondFil := ""
		If mv_par01 == 1
			cCondFil += "E5_FILIAL=='" + xFilial("SE5") + "' .And. "
		Endif
		cCondFil += "E5_TIPODOC$'VL/V2/JR/J2/CM/C2/MT/M2/DC/D2/TL/BA/"+MVPAGANT+"' .and. E5_RECPAG == 'P' .and. "
		cCondFil += "E5_PREFIXO>='"+MV_PAR04+"'.And."	
		cCondFil += "E5_PREFIXO<='"+MV_PAR05+"'.And."
	   	If mv_par02 == 1
			cCondFil += "DTOS(E5_DATA) >= '"
		ElseIf mv_par02 == 2
			cCondFil += "DTOS(E5_DTDIGIT) >= '"
		ElseIf mv_par02 == 3
			cCondFil += "DTOS(E5_DTDISPO) >= '"
		Endif				
		cCondFIl += Subs(dtos(dDataBase),1,6)+"01"+"'.and."
		If mv_par02 == 1
	
			cCondFil += "DTOS(E5_DATA) <= '"
		ElseIf mv_par02 == 2
			cCondFil += "DTOS(E5_DTDIGIT) <= '"
		ElseIf mv_par02 == 3
			cCondFil += "DTOS(E5_DTDISPO) <= '"
		Endif				
		cCondFIl += Dtos(LastDay(dDataBase))+"'"
		cArq := CriaTrab(NIL,.F.)
		IndRegua("SE5",cArq,IndexKey(),,)	
		nIndex:=RetIndex("SE5")+1
		#IFNDEF TOP
			dbSetIndex(cArq+OrdBagExt())
		#ENDIF					
		dbSetOrder(nIndex)
		cAliasSe5 := "SE5"
	#ENDIF
	(cAliasSE5)->(dbGoTop())
	
	Do While (mv_par01 != 1 .OR. xFilial("SE5") == (cAliasSe5)->E5_FILIAL) .AND. !Eof()
			
	       	// Ignora registros que nao sao da moeda quando escolhido nao imprimir
		SA6->(dbSeek(xFilial()+(cAliasSe5)->E5_BANCO+(cAliasSe5)->E5_AGENCIA+(cAliasSe5)->E5_CONTA))
		If mv_par10 == 2 .AND. Max(SA6->A6_MOEDA, 1) != mv_par09 
	       		dbSkip()
	           	Loop
		Endif
	     
	   	nMoedaBco := If(SA6->(Found()), Max(SA6->A6_MOEDA, 1), 1)
	
		If mv_par02 == 1
	  		dDataBaixa := (cAliasSe5)->E5_DATA
		ElseIf mv_par02 == 2
	  		dDataBaixa := (cAliasSe5)->E5_DTDIGIT
		ElseIf mv_par02 == 3
	  		dDataBaixa := (cAliasSe5)->E5_DTDISPO
		Endif				
	            
	         //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	         //ณ Valor Recebido.   ณ
	         //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Month(dDatabase)== Month(dDataBaixa) .and.;
			Year(dDataBase) ==Year(dDataBaixa)   .and.;
			(cAliasSe5)->E5_RECPAG=="P" .and. dDataBaixa <= dDatabase .AND.;
			(cAliasSe5)->E5_TIPODOC$"VL/V2/BA" ;
			.and.  (cAliasSe5)->E5_SITUACA <> "C" .and. ;
			(	MovBcoBx((cAliasSe5)->E5_MOTBX) .or. ;
			((cAliasSe5)->E5_MOTBX=="CMP" .and. (cAliasSe5)->E5_TIPO $ MVPAGANT+"#"+MV_CPNEG ) )			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se existe estorno para esta baixa                       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			#IFDEF TOP
				IF TcSrvType() != "AS/400"
					SE5->(dbGoto((cAliasSe5)->RECNO))
				Endif
			#ENDIF	
			If !TemBxCanc((cAliasSe5)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
				nRecebido += xMoeda((cAliasSe5)->E5_VALOR,nMoedaBco,mv_par09,(cAliasSe5)->E5_DATA,nDecs+1,,If(cPaisLoc=="BRA",(cAliasSe5)->E5_TXMOEDA,0))
			EndIf
		EndIf
	
		If Month(dDatabase) = Month(dDataBaixa) .and. ;
	      		Year(dDataBase)  = Year(dDataBaixa)  .and. (cAliasSe5)->E5_RECPAG=="P" .and. ;
			dDataBaixa <= dDatabase .and. (cAliasSe5)->E5_SITUACA <> "C" .and. ;
	           	MovBcoBx((cAliasSe5)->E5_MOTBX) 
	           	nValorE5 := xMoeda((cAliasSe5)->E5_VALOR,nMoedaBco,mv_par09,(cAliasSe5)->E5_DATA,nDecs+1,,If(cPaisLoc=="BRA",(cAliasSe5)->E5_TXMOEDA,0))
	    	Do Case 
				Case (cAliasSe5)->E5_TIPODOC $ "VL/BA"     //Valor recebido
			 		    aBaixados[1]+= nValorE5
	            Case (cAliasSe5)->E5_TIPODOC $ "JR/J2/TL"  //Valor juros
	            		aBaixados[2] += nValorE5
			 	Case (cAliasSe5)->E5_TIPODOC $ "CM/C2"     //Valor da correcao
	            		aBaixados[4] += nValorE5
				Case (cAliasSe5)->E5_TIPODOC $ "MT/M2"     //Valor da Multa
	            		aBaixados[3] += nValorE5
				Case (cAliasSe5)->E5_TIPODOC $ "DC/D2"     //Valor do Desconto
	            		aBaixados[5] += nValorE5
	   				Case (cAliasSe5)->E5_TIPODOC $ MVPAGANT     //Valor do Pagamento antecipado
	            		aBaixados[6] += nValorE5
			EndCase
				
		EndIf
		dbSelectArea(cAliasSe5)
		dbSkip()
	Enddo
	#IFDEF TOP
		dbSelectArea(cAliasSe5)
		dbSelectArea("SE5")
	#ENDIF
	dbSelectArea("SE5")
	DbClearFil()
	RetIndex("SE5")
	FErase(cArq+OrdBagExt())
	
	dbSelectArea("SE5")
	Set Filter to
	Ferase(cArq+OrdBagExt())
	dbSelectArea(cAliasTmp)
	
	// Pedidos de Compras
	If mv_par07 == 1
	
		dbSelectArea("SC7") 
		If mv_par01 == 1
			dbSeek(xFilial("SC7"))
		Else
			dbGotop()
		Endif
		#IFDEF TOP
			aStru  := SC7->(dbStruct())
			cCondFil := ""
			aEval(aStru,{|x| cCondFil += ","+AllTrim(x[1])})
			cCondFil := "SELECT "+SubStr(cCondFil,2)
			cCondFil +=         ",R_E_C_N_O_ RECNO "
			cCondFil += "FROM "+RetSqlName("SC7") + " SC7 "
			cCondFil += "WHERE " 
			If mv_par01 == 1
				cCondFil += "C7_FILIAL='" + xFilial("SC7") + "' AND " 
			Else 
				cQuery += "SC7.C7_FILIAL IN ( "
				For nx:= 1 to len(aAcessoFil)
					If nx == 1
						cQuery += "'" + aAcessoFil[nx][2] + "'"
					Else
						cQuery += ",'" + aAcessoFil[nx][2] + "'"
					Endif
				Next			                
				cQuery += ") AND "
			Endif	
			cCondFil += "D_E_L_E_T_ = ' ' "
		   	
			cCondFil := ChangeQuery(cCondFil)
	
			dbSelectArea("SC7")
			dbCloseArea()
			dbSelectArea("SA2")
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCondFil),"SC7",.T.,.T.)
	
			For nX :=  1 To Len(aStru)
				If aStru[nX][2] <> "C"
					TcSetField("SC7",aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
				EndIf
			Next nX
		#ELSE
			cCondFil := ""
			If mv_par01 == 1
				cCondFil += "C7_FILIAL=='" + xFilial("SC7") + "'"
			Endif
			cArq := CriaTrab(NIL,.F.)     
			IndRegua("SC7",cArq,IndexKey(),,)			
			nIndex:=RetIndex("SC7")+1
			dbSetIndex(cArq+OrdBagExt())
			dbSetOrder(nIndex)
			dbGoTop()
		#ENDIF	    
	
		While (mv_par01 != 1 .OR. xFilial("SC7") == SC7->C7_FILIAL) .AND. !Eof()
			
			If SC7->C7_QUJE >= SC7->C7_QUANT 			//	 pedido jแ atendido
				dbSkip()
				Loop
			Endif
	
			nSaldo := FC330Saldo(mv_par11)
			aAtrasados[6] += nSaldo		 	
			If SC7->C7_DATPRF < dDataBase 			   // Pedidos atrasados
				nDias := dDataBase - SC7->C7_DATPRF
				If nDias <= 15
				   aAtrasados[1] += nSaldo
				ElseIf nDias > 15 .And. nDias <= 30
				   aAtrasados[2] += nSaldo
				ElseIf nDias > 30 .And. nDias <= 60
				   aAtrasados[3] += nSaldo
				ElseIf nDias > 60 .And. nDias <= 90
				   aAtrasados[4] += nSaldo
				Else	
				   aAtrasados[5] += nSaldo
				EndIf
			Else
				nDias := SC7->C7_DATPRF - dDataBase    // Pedidos adiantados
				If nDias <= 15
				   aAdiantados[1] += nSaldo
				ElseIf nDias > 15 .And. nDias <= 30
				   aAdiantados[2] += nSaldo
				ElseIf nDias > 30 .And. nDias <= 60
				   aAdiantados[3] += nSaldo
				ElseIf nDias > 60 .And. nDias <= 90
				   aAdiantados[4] += nSaldo
				Else
				   aAdiantados[5] += nSaldo
				Endif
			Endif
		
			dbSelectArea("SC7")
			dbSkip()
	
		Enddo	
	
	Endif
	
	#IFDEF TOP
	
		If Select(cAliasTmp) <> 0
			dbSelectArea(cAliasTmp)
	 		dbCloseArea()
		EndIf			
	
		If Select(cAliasSe5) <> 0
			dbSelectArea(cAliasSe5)
			dbCloseArea()
		EndIf			
	
		dbSelectArea("SE2")
		ChKFile("SE2")
		dbSelectArea("SE2")
		dbSetOrder(1)
	
		dbSelectArea("SE5")
		dbCloseArea()
		ChKFile("SE5")
		dbSelectArea("SE5")
		dbSetOrder(1)
	
		dbSelectArea("SC7")
		dbCloseArea()
		ChKFile("SC7")
		dbSelectArea("SC7")
		dbSetOrder(1)
	                                     
	#ELSE
		dbSelectArea("SE2")
		dbSetOrder(1)
		Set Filter to
		RetIndex("SE2")	
		dbSelectArea("SE5")
		dbSetOrder(1)
		Set Filter to
		RetIndex("SE5")	
		dbSelectArea("SC7")
		dbSetOrder(1)
		Set Filter to
		RetIndex("SC7")
	#ENDIF
	
	If aReturn[5] = 1
		dbCommitAll()
	Endif
	
	AaDD(aValores, aCompras)
	AaDD(aValores, aBaixados)
	AaDD(aValores, aVencer)
	AaDD(aValores, aVencidos)
	AaDD(aValores, aTipos)
	AaDD(aValores, aAtrasados)
	AaDD(aValores, aAdiantados)
	AaDD(aValores, aMedia) 
	
Return aValores


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณFC330InSd บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAuxilia processo na rotina FC330Calc                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Static Function FC330InSd(cTp,mv_par03)
IF mv_par03 != 1
    Return .T.
Else
    Return (cTp$cTipos)
Endif
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFC330Saldo  บAutor  ณMicrosiga          บ Data ณ  30/11/10  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o saldo do item do pedido                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FC330Saldo(mv_par11)
	Local nRetSaldo := 0
	
	If (C7_QUANT-C7_QUJE) > 0
		If !Empty( SC7->C7_TES )
			dbSelectArea("SF4")
	 		dbSetOrder(1)
			dbSeek( xFilial("SF4")+SC7->C7_TES )
			If mv_par11 == 1		// Verifica se ir  considerar o TES (F4_DUPLIC)
				If SF4->F4_DUPLIC == "S"
					nRetSaldo := (SC7->C7_QUANT - SC7->C7_QUJE) * SC7->C7_PRECO
				Endif
			Else
				nRetSaldo := (SC7->C7_QUANT - SC7->C7_QUJE) * SC7->C7_PRECO
			EndIf
		EndIf
	EndIf
	dbSelectArea("SC7")
Return(nRetSaldo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FC330EXCELบ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ EXPORTACAO DOS DADOS DA CONSULTA PARA EXCEL                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION FC330EXCEL(aLbx) 

LOCAL aHeader := {}
LOCAL aItensExcel := {}

MsgRun(STR0091, STR0092, {|| FC330IXLS(aLbx,@aHeader,@aItensExcel)})
MsgRun(STR0091, STR0093, {|| DlgToExcel({{"GETDADOS",STR0089,aHeader,aItensExcel}})}) 

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FC330IXLS บ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ CONVERSAO DO LISTBOX PARA ESTRUTURA DA DLGTOEXCEL           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION FC330IXLS(aLbx,aHeader,aItensExcel)

LOCAL aItem  		:= {}
LOCAL nLbX	 		:= 0
LOCAL nX			:= 0
                     
AADD(aHeader,{STR0095	,"N",18,2}) //Nivel
AADD(aHeader,{""		,"L",02,0}) //Ok -> (+)(-)
AADD(aHeader,{STR0082	,"C",40,0}) //DESCRICAO  
AADD(aHeader,{STR0083	,"C",04,0}) //GRUPO
AADD(aHeader,{STR0084	,"C",04,0}) //EMPRESA
AADD(aHeader,{STR0085	,"C",04,0}) //UNIDADE
AADD(aHeader,{STR0086	,"C",04,0}) //FILIAL
AADD(aHeader,{STR0087	,"N",18,2}) //VALORES
AADD(aHeader,{STR0088	,"N",18,2}) //QUANTIDADE
AADD(aHeader,{STR0096	,"C",2,0}) // ORDEM
AADD(aHeader,{""		,"C",1,0}) // COLUNA DE COMPATIBILIZACAO COM A EXPORTACAO


FOR nLbX := 1 to Len(aLbx)

	aItem := Array(Len(aHeader))
	
	For nX := 1 to Len(aHeader)
		 IF nX == Len(aHeader)  // Coluna de compatibilizacao com a abertura no EXCEL
			 aItem[nX] := CHR(160)
		 ELSEIF aHeader[nX][2] == "L"
			 aItem[nX] := CHR(160)
		 ELSEIF aHeader[nX][2] == "C"
		 	aItem[nX] := CHR(160)+aLbx[nLbX][nX]
		 ELSE
		 	aItem[nX] := aLbx[nLbX][nX]
		 ENDIF
	Next nX 
	
	AADD(aItensExcel,aItem)
	aItem := {}

NEXT nLbX

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFC330DTREE บ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ EXPANDE OU RECOLHE TODOS OS ITENS DA ARVORE                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION FC330DTREE(nOpc,lAllTree)
                      
	Local nX		 := 0
	Local nY 	 	 := 0
	Local nSubTrai	 := 0
	Local nNivel     := aLbx[oLbx:nAt][1]
	Local cQuebra    := Len( AllTrim( aLbx[oLbx:nAt][3] ) )
	Local cGrupo 	 := AllTrim( SubStr( aLbx[oLbx:nAt][3], 1, cQuebra ) )
	Local clEmp		 := aLbx[oLbx:nAt][3]                               
	
	Local nlI		:= 1
	Local nlQntCol	:= Len(aGlobal[1]) - 3
	
	For nlI := 3 to nlQntCol
		&("cpGrupo"+AllTrim(Str(nlI))) := aLbx[oLbx:nAt][nlI]	
	Next nlI
		
	IF nOpc == 2 // RECOLHER
		IF lAllTree
			nNivelGlb := 1
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				If aGlobal[nX][1] == 1
					aAdd(aLbx, aGlobal[nX])
					aLbx[Len(aLbx)][2] := .F.
				EndIf
   			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[10] <  aLy[10] })	
		ELSEIF nNivelGlb > 1      
			nNivelGlb--
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				IF aGlobal[nX][1] <= nNivelGlb
					aAdd(aLbx, aGlobal[nX])
					aLbx[Len(aLbx)][2] := .F.
				ENDIF
  			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[10] <  aLy[10] })	
		ENDIF
	ELSE // EXPANDIR
		IF lAllTree 
			nNivelGlb := 5
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				aAdd(aLbx, aGlobal[nX])
				aLbx[Len(aLbx)][2] := .T.
  			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[10] <  aLy[10] })	
		ELSEIF nNivelGlb < 5
			nNivelGlb++
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				IF aGlobal[nX][1] <= nNivelGlb
					aAdd(aLbx, aGlobal[nX])
					aLbx[Len(aLbx)][2] := IIF(aGlobal[nX][1]<nNivelGlb .OR. aGlobal[nX][1]==5,.T.,.F.)
				ENDIF
  			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[10] <  aLy[10] })	
		ENDIF
	ENDIF
	oLbx:AARRAY := aLbx
	oLbx:Refresh()

RETURN .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINC330   บAutor  ณFabricio Romera     บ Data ณ  11/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta Tree para tela de consulta.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330MtaTree(oDlg, aPosObj) 
Local nX		:= 0
Local n1		:= 0
Local n2		:= 0
Local n3		:= 0
Local n4		:= 0
Local n5		:= 0
Local cCargo    := ""
Local lCont		:= .T.
	
	//Atualiza estrutura do cargo para considerar emp/fil
	For nX := 1 to Len(aGlobal) 
		cCargo := AllTrim( Left(aGlobal[nX][10], 2) + "." + AllTrim( aGlobal[nX][4] ) + "." + ;
			                AllTrim( aGlobal[nX][5] )+ "." + AllTrim( aGlobal[nX][6] ) + "." + AllTrim( aGlobal[nX][7] )	)
		
		lCont := .T.
		//Retira "." remanescentes
		While lCont
			If Right(cCargo, 1) = "."
				cCargo := AllTrim( Left(cCargo, Len(cCargo)-1) )
			Else
				lCont := .F.
			End If
		End
		
		aGlobal[nX][10] := cCargo
		
	Next        	

	//Prepara arrays de sub-niveis	
	For nX := 1 to Len(aGlobal)
	
		//Verifica nao eh primeiro nivel
		If !( Len(aGlobal[nX][10]) = 2 ) 
		
			If Len( aGlobal[nX][10] ) = 5
				aAdd( aNivel2, aGlobal[nX] )
			ElseIf Len( aGlobal[nX][10] ) = 8
				aAdd( aNivel3, aGlobal[nX] )				
			ElseIf Len( aGlobal[nX][10] ) = 11
				aAdd( aNivel4, aGlobal[nX] )
			ElseIf	 Len( aGlobal[nX][10] ) > 13
				aAdd( aNivel5, aGlobal[nX] )				
			End If

		End If

	Next                    
	
	//Monta objeto tree
	oTree := DbTree():New(13, 3,(aPosObj[1,3]-32) , 170 ,oDlg,,,.T.) // Cria a Tree
	oTree:bChange := {|| ProcTrees(oTree) }	
			
	oTree:AddTree(STR0102+space(21), .T., , , , , "00"+space(20) ) //"Pos Geral Ctas a Pagar"
			
	//Adiciona itens da Tree
	For n1 := 1 to Len(aLbx)
	
		//Adiciona Nivel 1
		oTree:AddTree(aLbx[n1][10] + " - " + aLbx[n1][3], .T.,"BMPTABLE","BMPTABLE", , , aLbx[n1][10])               
		For n2 := 1 to Len(aNivel2)
		
			//Adiciona Nivel 2		
			If Left(aNivel2[n2][10], 2 ) == aLbx[n1][10]
				oTree:AddTree(aNivel2[n2][10] + " - " + aNivel2[n2][3], .T.,"BMPTABLE","BMPTABLE", , , aNivel2[n2][10])	

				For n3 := 1 to Len(aNivel3)
				
					//Adiciona Nivel 3
					If Left(aNivel3[n3][10], 5 ) == aNivel2[n2][10]
						oTree:AddTree(aNivel3[n3][10] + " - " + aNivel3[n3][3], .T.,"BMPTABLE","BMPTABLE", , , aNivel3[n3][10])	

						For n4 := 1 to Len(aNivel4)
						
							//Adiciona Nivel 4
							If Left(aNivel4[n4][10], 8 ) == aNivel3[n3][10]
								oTree:AddTree(aNivel4[n4][10] + " - " + aNivel4[n4][3], .T.,"BMPTABLE","BMPTABLE", , , aNivel4[n4][10])	
								
								For n5 := 1 to Len(aNivel5)
								
									//Adiciona Nivel 5
									If Left(aNivel5[n5][10], 11 ) == aNivel4[n4][10]
										oTree:AddTreeItem(aNivel5[n5][10] + " - " + aNivel5[n5][3],"BMPTRG","BMPTRG",aNivel5[n5][10])	
									End If

								Next												
								
								oTree:EndTree()		
							End If
									
						Next

						oTree:EndTree()		
    				End If

				Next
						
				oTree:EndTree()		
			End If			
		Next						
		oTree:EndTree()		
		
	Next
	                                                                    		
	oTree:EndTree()							

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINC330   บAutor  ณFabricio Romera     บ Data ณ  11/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta get dados para visualizacao do item selecionado na    บฑฑ
ฑฑบ          ณtree.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330MtaGetDad(oDlg, oGetDados, aPosObj)

	//Monta aHeader                                                                      
	aAdd(aHeader, {"GRUPO"		, "C1_NUM", "", 15, 0, .T., "", "C", "", ""} )	
	aAdd(aHeader, {"EMPRESA"	, "C1_NUM", "", 15, 0, .T., "", "C", "", ""} )	
	aAdd(aHeader, {"UNIDADE"	, "C1_NUM", "", 15, 0, .T., "", "C", "", ""} )
	aAdd(aHeader, {"FILIAL"		, "C1_NUM", "", 15, 0, .T., "", "C", "", ""} )
	aAdd(aHeader, {"VALOR"		, "C1_NUM", "@E 999,999,999,999.99", 20, 2, .T., "", "N", "", ""} )
	aAdd(aHeader, {"QUANTIDADE"	, "C1_NUM", "@E 999,999,999.99", 20, 2, .T., "", "N", "", ""} )
							
	//Monta aCols     
	aCols := {}
	aAdd( aCols, {Space(30),Space(30),Space(30),Space(30),0,0,.F.})
	             
	//Monta GetDados
	oGetDados := MsGetDados():New(13, 170+2, (aPosObj[1,3]-32), (aPosObj[1,4]-10), 4, ".T.", ".T.", "", .T.,{}, , .F., 200, ".T.", ".T.", , ".T.", oDlg)
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcTrees บAutor  ณFabricio Romera     บ Data ณ  05/17/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza GetDados conforme nova posicao do objeto Tree.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcTrees(oTree)
Local nPos := 0
Local cCargo := ""

    cCargo := Trim(oTree:GetCargo())
	aCols  := {}              

	If Len(cCargo) = 2
		
		If cCargo == "00"
			aAdd( aCols, {Space(20),Space(20),Space(20),Space(20),0,0,.F.})
		Else
		
			//Busca item selecionado
			nPos := aScan( aLbx, {|x| x[10] = cCargo } )
			
			//Atualiza aCols
			aAdd(aCols, { 	aLbx[nPos][4], ;
							aLbx[nPos][5], ;
							aLbx[nPos][6], ;
							aLbx[nPos][7], ;
							aLbx[nPos][8], ;
						   	aLbx[nPos][9], ;
						   	.F.} )
	
		End	If		
		
	ElseIf Len( cCargo ) = 5
	
		//Busca item selecionado
		nPos := aScan( aNivel2, {|x| x[10] = cCargo } )
		
		//Atualiza aCols
		aAdd(aCols, { 	aNivel2[nPos][ 4], ;
						aNivel2[nPos][ 5], ;
						aNivel2[nPos][ 6], ;
						aNivel2[nPos][ 7], ;
						aNivel2[nPos][ 8], ;
						aNivel2[nPos][ 9], ;
					   	.F.} )		                

	ElseIf Len( cCargo ) = 8

		//Busca item selecionado
		nPos := aScan( aNivel3, {|x| x[10] = cCargo } )

		//Atualiza aCols
		aAdd(aCols, { 	aNivel3[nPos][ 4], ;
						aNivel3[nPos][ 5], ;
						aNivel3[nPos][ 6], ;
						aNivel3[nPos][ 7], ;
						aNivel3[nPos][ 8], ;
						aNivel3[nPos][ 9], ;
					   	.F.} )		                

	ElseIf Len( cCargo ) = 11

		//Busca item selecionado
		nPos := aScan( aNivel4, {|x| x[10] = cCargo } )

		//Atualiza aCols
		aAdd(aCols, { 	aNivel4[nPos][ 4], ;
						aNivel4[nPos][ 5], ;
						aNivel4[nPos][ 6], ;
						aNivel4[nPos][ 7], ;
						aNivel4[nPos][ 8], ;
						aNivel4[nPos][ 9], ;
					   	.F.} )
					   	
	ElseIf Len( cCargo ) > 13

		//Busca item selecionado
		nPos := aScan( aNivel5, {|x| x[10] = cCargo } )

		//Atualiza aCols
		aAdd(aCols, { 	aNivel5[nPos][ 4], ;
						aNivel5[nPos][ 5], ;
						aNivel5[nPos][ 6], ;
						aNivel5[nPos][ 7], ;
						aNivel5[nPos][ 8], ;
						aNivel5[nPos][ 9], ;
					   	.F.} )
					   	
	End If
			
	oGetDados:ForceRefresh()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFC330REL  บAutor  ณFabricio Romera     บ Data ณ  05/17/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEmite relatorio dos dados apresentados em tela              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FC330REL()
	
	Local cPerg	     := "FC330REL"
	Local cTitulo    := STR0102 //"Cons Geral Ctas Pagar"

	Local oDados1
	Local oReport
	Local aDados  	 := {aLbx, aNivel2, aNivel3, aNivel4, aNivel5}
	Local cTrb 		 := GetNextAlias()	
	Local nNivMax 	 := 0
	Local bTabulacao := {|| Space( Len(AllTrim(TRB_NIVEL)) - 2 ) + TRB_NIVEL } 
	Local bLimpaVal  := {|| If( Empty(TRB_NIVEL), NIL, TRB_VALOR ) } 	
	Local bLimpaQtd  := {|| If( Empty(TRB_NIVEL), NIL, TRB_QUANT ) } 	
	Local aOrd		 := {}
		
	CriaSX1( cPerg )
	Pergunte( cPerg, .F. )

	oReport := TReport():New("FC330REL",cTitulo,cPerg,;
	{|oReport| DefPrint( oReport, aOrd, cTitulo, aDados, mv_par01, cTrb )}, STR0103) //"Este relat๓rio irแ imprimir informa็๕es do contas a pagar conforme dados aprensentados na tela de consulta."

	DEFINE SECTION oDados1 OF oReport TABLES cTrb TITLE cTitulo ORDERS aOrd                                  
	DEFINE CELL NAME "TRB_NIVEL"	OF oDados1 ALIAS cTrb TITLE STR0104 SIZE 30 BLOCK bTabulacao  											//"NIVEL"			
	DEFINE CELL NAME "TRB_DESCR"	OF oDados1 ALIAS cTrb TITLE STR0105 SIZE 20  															//"DESCRIวรO"		 
	DEFINE CELL NAME "TRB_GRUPO"	OF oDados1 ALIAS cTrb TITLE STR0106 																	//"GRUPO"
	DEFINE CELL NAME "TRB_EMPRES"	OF oDados1 ALIAS cTrb TITLE STR0107 																	//"EMPRESA"
	DEFINE CELL NAME "TRB_UNIDAD"	OF oDados1 ALIAS cTrb TITLE STR0108 																	//"UNIDADE"
	DEFINE CELL NAME "TRB_FILIAL"	OF oDados1 ALIAS cTrb TITLE STR0109 																	//"FILIAL"
	DEFINE CELL NAME "TRB_VALOR"	OF oDados1 ALIAS cTrb TITLE STR0110 SIZE 20 BLOCK bLimpaVal PICTURE	"@E 999,999,999,999.99"	ALIGN CENTER 	//"VALOR"			
	DEFINE CELL NAME "TRB_QUANT"	OF oDados1 ALIAS cTrb TITLE STR0111 SIZE 10 BLOCK bLimpaQtd PICTURE	"@E 999,999,999,999.99"	ALIGN CENTER	//"QUANTIDADE"	
	
	oReport:PrintDialog()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDefPrint  บAutor  ณFabricio Romera     บ Data ณ  05/17/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEstrutura dados para impressao.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFC330REL                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DefPrint( oReport, aOrd, cTitulo, aDados, nNivMax, cTrb)
Local cOrder := ""	
Local oSection1 := oReport:Section(1)			
	
	//Cria arquivo de trabalho
	aStru := {}
	AADD(aStru,{"TRB_NIVEL"		, "C", 15, 0})
	AADD(aStru,{"TRB_DESCR"		, "C", 30, 0})
	AADD(aStru,{"TRB_GRUPO"		, "C",  2, 0})
	AADD(aStru,{"TRB_EMPRES"	, "C",  2, 0})
	AADD(aStru,{"TRB_UNIDAD"	, "C",  2, 0})
	AADD(aStru,{"TRB_FILIAL"	, "C",  3, 0})
	AADD(aStru,{"TRB_VALOR"		, "N", 15, 2})
	AADD(aStru,{"TRB_QUANT"		, "N", 15, 2})
	AADD(aStru,{"TRB_ORDEM"		, "C",  2, 0})
	
	cArqTrab := CriaTrab(aStru, .T.)
	USE &cArqTrab ALIAS &(cTrb) NEW
	
	//Preenche arquivo de trabalho conforme dados da tela
	PreencheTRB(aDados, cTrb, nNivMax)
	
	oReport:SetTitle(cTitulo)
	
	oSection1:Print()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPreencheTRBบAutor  ณFabricio Romera    บ Data ณ  05/19/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPreenche arquivo de trabalho utilizado para relatorio       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PreencheTRB(aDados, cAlias, nNivMax)
Local n1, n2, n3, n4, n5 := 0   
Local aLinBranco := {"", "", "", "", "", "", "", 0, 0, ""}
Default nNivMax := 0
	
	//Varre array de dados e grava informacoes na tabela temporaria
	For n1 := 1 to Len(aDados[1])
	
		//Adiciona Nivel 1
		GravaRecTRB(aLinBranco, cAlias)
		GravaRecTRB(aDados[1][n1], cAlias)

		For n2 := 1 to Len(aDados[2])
		
			//Adiciona Nivel 2
			If Left(aDados[2][n2][10], 2 ) == aDados[1][n1][10] .And. nNivMax > 1

				GravaRecTRB(aLinBranco, cAlias)			
				GravaRecTRB(aDados[2][n2], cAlias)

				For n3 := 1 to Len(aNivel3)
				
					//Adiciona Nivel 3
					If Left(aDados[3][n3][10], 5 ) == aDados[2][n2][10] .And. nNivMax > 2
					
						GravaRecTRB(aLinBranco, cAlias)
						GravaRecTRB(aDados[3][n3], cAlias)
						
						For n4 := 1 to Len(aDados[4])
						
							//Adiciona Nivel 4
							If Left(aDados[4][n4][10], 8 ) == aDados[3][n3][10] .And. nNivMax > 3
							
								GravaRecTRB(aLinBranco, cAlias)
								GravaRecTRB(aDados[4][n4], cAlias)
								GravaRecTRB(aLinBranco, cAlias)
																		
								For n5 := 1 to Len(aDados[5])
								
									//Adiciona Nivel 5
									If Left(aDados[5][n5][10], 11 ) == aDados[4][n4][10] .And. nNivMax > 4
										GravaRecTRB(aDados[5][n5], cAlias)
									End If

								Next																				

							End If									

						Next

    				End If

				Next						

			End If			

		Next								

	Next	                                                                    			
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaRecTRB บAutor  ณFabricio Romera   บ Data ณ  05/19/11   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao auxiliar para gravacao em arquivo de trabalho do relaบฑฑ
ฑฑบ          ณtorio.                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PreencheTRB                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaRecTRB(aDados, cAlias)

	DbSelectArea(cAlias)
	RecLock(cAlias,.T.)
		(cAlias)->( TRB_NIVEL  ) := aDados[10]
		(cAlias)->( TRB_DESCR  ) := aDados[3] 
		(cAlias)->( TRB_GRUPO  ) := aDados[4] 
		(cAlias)->( TRB_EMPRES ) := aDados[5] 
		(cAlias)->( TRB_UNIDAD ) := aDados[6] 
		(cAlias)->( TRB_FILIAL ) := aDados[7] 
		(cAlias)->( TRB_VALOR  ) := aDados[8] 
		(cAlias)->( TRB_QUANT  ) := aDados[9] 
		(cAlias)->( TRB_ORDEM  ) := aDados[10]
	MsUnlock()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINC330   บAutor  ณFabricio Romera     บ Data ณ  05/20/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaSx1( cPerg )
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}

aAdd(aP,{"Informe o nivel max do rel","N",2,0,"G","(mv_par01 > 0 .and. mv_par01 <6)","",""   ,""   ,"","",""})

aAdd(aHelp,{"Informe o nivel max do relatorio.",""})

For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i 

Return