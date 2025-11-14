#INCLUDE 'TMSAE55.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FWADAPTEREAI.CH'


//-----------------------------------------------------------------------------------------------------------
/* EDI - Notas Fiscais Importadas
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	*/
//-----------------------------------------------------------------------------------------------------------
Function TMSAE55( xRotAuto, nOpcAuto, xItem1, xItem2 )

Local cCadastro		:= STR0001 // 'EDI - Notas Fiscais'
Local lTME55Auto		:= ( ValType( xRotAuto ) == "A" )
Local aAutoCab		:= {}
Local aItemDE5		:= {}
Local aItemDEU		:= {}
Local nOpcView		:= 0
Local lPanel		:= .F.           
Local oModel		:= Nil         

If Type("aPanAgeTMS") == "U"
	aPanAgeTMS := Array(7)
EndIf

lPainel := IsInCallStack("TMSAF76") .And. !Empty(aPanAgeTMS)


Private aRotina		:= MenuDef()

Default xRotAuto 		:= Nil
Default nOpcAuto 		:= 3
Default xItem1 		:= Nil
Default xItem2 		:= Nil
	
//-- Ajusta SX3
If cPaisLoc == "BRA"
	AjustaSX3()
EndIf

//-- Ajusta SX7
AjustaSX7()

//-- Ajusta Help
AjustaHelp()

	If !lPainel
		If !lTME55Auto
			oMBrowse:= FWMBrowse():New()	
			oMBrowse:SetAlias( "DE5" )
			oMBrowse:SetDescription( cCadastro )
			oMBrowse:Activate()
		Else
			aAutoCab := xRotAuto
			aItemDE5   := xItem1
			aItemDEU   := xItem2
			oModel	  	:= ModelDef()
			FwMvcRotAuto( oModel, "DE5", nOpcAuto, { { "TMSE55CDE5", aAutoCab }, { "TMSE55IDE5", aItemDE5 }, { "TMSE55_DEU", aItemDEU } } )  //Chamada da rotina automatica através do MVC
			oModel:Destroy()
		EndIf		
	Else                                       
		If aPanAgeTMS[3] == 3
			FWExecView(, "TMSAE55" , MODEL_OPERATION_INSERT , ,{|| .T. })                               
		Else
			nOpcView:= IIf(aPanAgeTMS[3] == 5,MODEL_OPERATION_DELETE,IIf(aPanAgeTMS[3] == 4,MODEL_OPERATION_UPDATE, MODEL_OPERATION_VIEW))
			FWExecView(, "TMSAE55" , nOpcView , ,{|| .T. })	
		EndIf
	EndIf    


Return

//-----------------------------------------------------------------------------------------------------------
/* Modelo de Dados 
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	*/
//-----------------------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel 		:= Nil
Local oStruCDE5 	:= FwFormStruct( 1, "DE5", { |cCampo| !AllTrim( cCampo ) + "|" $ "DE5_CODPRO|DE5_DESPRO|DE5_CODEMB|DE5_QTDVOL|DE5_VALOR|DE5_PESO|DE5_PESOM3|DE5_VALSEG|DE5_METRO3|DE5_BASEIC|DE5_VALICM|DE5_BASIST|DE5_VALIST|DE5_FILIAL|DE5_TIPAGD|DE5_DATAGD|DE5_PRDAGD|DE5_INIAGD|DE5_FIMAGD|DE5_MOTAGD|" } )
Local oStruIDE5 	:= FwFormStruct( 1, "DE5", { |cCampo|  AllTrim( cCampo ) + "|" $ "DE5_CODPRO|DE5_DESPRO|DE5_CODEMB|DE5_QTDVOL|DE5_VALOR|DE5_PESO|DE5_PESOM3|DE5_VALSEG|DE5_METRO3|DE5_BASEIC|DE5_VALICM|DE5_BASIST|DE5_VALIST|DE5_TIPAGD|DE5_DATAGD|DE5_PRDAGD|DE5_INIAGD|DE5_FIMAGD|DE5_MOTAGD|" } )
Local oStruDEU 	:= FwFormStruct( 1, "DEU" )

oModel := MpFormModel():New( "TMSAE55", /*bPre*/, /*bPost*/, { |oModel| CommitMdl( oModel ) }, /*bCancel*/ )

oModel:SetDescription( OemToAnsi( STR0001 ) ) // 'EDI - Notas Fiscais'

oModel:AddFields( "TMSE55CDE5", Nil, oStruCDE5, /*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/ )

oModel:SetPrimaryKey( { "DE5_FILIAL","DE5_CGCREM","DE5_DOC","DE5_SERIE" } )

oModel:AddGrid( "TMSE55IDE5", "TMSE55CDE5", oStruIDE5 )
oModel:AddGrid( "TMSE55_DEU", "TMSE55CDE5", oStruDEU, { |oModel| DEULinePre( oModel ) }, ,/*bPre*/,/*bPost*/,/*bLoad*/ )

oModel:SetRelation( "TMSE55IDE5", { { "DE5_FILIAL", "xFilial('DE5')" }, { "DE5_CGCREM", "DE5_CGCREM" }, { "DE5_DOC", "DE5_DOC" }, { "DE5_SERIE", "DE5_SERIE" } }, DE5->( IndexKey( 1 ) ) )
oModel:SetRelation( "TMSE55_DEU", { { "DEU_FILIAL", "xFilial('DEU')" }, { "DEU_CGCREM", "DE5_CGCREM" }, { "DEU_DOC", "DE5_DOC" }, { "DEU_SERIE", "DE5_SERIE" } }, DEU->( IndexKey( 1 ) ) )
  
oModel:GetModel( "TMSE55IDE5" ):SetUniqueLine( { "DE5_CODPRO" } )
oModel:GetModel( "TMSE55_DEU" ):SetUniqueLine( { "DEU_TIPVEI" } )									     

oModel:GetModel( "TMSE55IDE5" ):SetDelAllLine( .T. )
oModel:GetModel( "TMSE55_DEU" ):SetDelAllLine( .T. )

oModel:GetModel( "TMSE55_DEU" ):SetOptional( .T. )

oModel:AddCalc( "TMSE55TOT", "TMSE55CDE5", "TMSE55IDE5", "DE5_QTDVOL"   , "Volume" 			, "SUM" ) 
oModel:AddCalc( "TMSE55TOT", "TMSE55CDE5", "TMSE55IDE5", "DE5_VALOR"    , "Valor"  			, "SUM" ) 
oModel:AddCalc( "TMSE55TOT", "TMSE55CDE5", "TMSE55IDE5", "DE5_PESO"     , "Peso"				, "SUM" ) 
oModel:AddCalc( "TMSE55TOT", "TMSE55CDE5", "TMSE55IDE5", "DE5_PESOM3"   , "Peso Cubado"		, "SUM" ) 
oModel:AddCalc( "TMSE55TOT", "TMSE55CDE5", "TMSE55IDE5", "DE5_METRO3"   , "M3"				, "SUM" )
oModel:AddCalc( "TMSE55TOT", "TMSE55CDE5", "TMSE55IDE5", "DE5_VALSEG"   , "Valor Seguro"	, "SUM" )  

oModel:SetVldActivate( { |oModel| VldActdMdl( oModel ) } )

Return( oModel )

//-----------------------------------------------------------------------------------------------------------
/* Retorna a View (tela) da rotina Cadastro de Endereço 
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	*/
//-----------------------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oModel		:= FwLoadModel( "TMSAE55" )
Local oView	  		:= Nil
Local oStruCDE5	:= FwFormStruct( 2,"DE5", {|cCampo| !AllTrim( cCampo ) + "|" $ "DE5_CODPRO|DE5_DESPRO|DE5_CODEMB|DE5_QTDVOL|DE5_VALOR|DE5_PESO|DE5_PESOM3|DE5_VALSEG|DE5_METRO3|DE5_BASEIC|DE5_VALICM|DE5_BASIST|DE5_VALIST|DE5_TIPAGD|DE5_DATAGD|DE5_PRDAGD|DE5_INIAGD|DE5_FIMAGD|DE5_MOTAGD|" } )
Local oStruIDE5	:= FwFormStruct( 2,"DE5", {|cCampo|  AllTrim( cCampo ) + "|" $ "DE5_CODPRO|DE5_DESPRO|DE5_CODEMB|DE5_QTDVOL|DE5_VALOR|DE5_PESO|DE5_PESOM3|DE5_VALSEG|DE5_METRO3|DE5_BASEIC|DE5_VALICM|DE5_BASIST|DE5_VALIST|DE5_TIPAGD|DE5_DATAGD|DE5_PRDAGD|DE5_INIAGD|DE5_FIMAGD|DE5_MOTAGD|" } )
Local oStruDEU		:= FwFormStruct( 2,"DEU" )
Local oCalc1		:= Nil

Local cCodProF3 := Posicione('SX3', 2, 'DE5_CODPRO', 'X3_F3' )

If !Empty(cCodProF3)
 oStruIDE5:SetProperty( 'DE5_CODPRO' , MVC_VIEW_LOOKUP    , cCodProF3 )
EndIf

oCalc1 := FWCalcStruct( oModel:GetModel( "TMSE55TOT" ) )

oStruDEU:RemoveField( "DEU_CGCREM"	)
oStruDEU:RemoveField( "DEU_DOC"		)
oStruDEU:RemoveField( "DEU_SERIE"	)

oView := FwFormView():New()
oView:SetModel( oModel )

oView:AddField( "VIEWCDE5", oStruCDE5, "TMSE55CDE5" )
oView:AddGrid(  "VIEWIDE5", oStruIDE5, "TMSE55IDE5" )
oView:AddGrid(  "VIEW_DEU", oStruDEU , "TMSE55_DEU" )
oView:AddField( "VIEWCALC", oCalc1   , "TMSE55TOT"  )

oView:AddIncrementField( 'VIEW_DEU', 'DEU_ITEM' )

oView:CreateHorizontalBox( 'TOPO'     , 40 )
oView:CreateHorizontalBox( 'FOLDER'   , 60 )

oView:CreateFolder( "PASTA", "FOLDER" )

oView:AddSheet( "PASTA", "ABA01", STR0001 ) //"Tipos de Veículo EDI"
oView:AddSheet( "PASTA", "ABA02", STR0013 ) //"Tipos de Veículo EDI"

oView:CreateHorizontalBox( "TAB_DE5"  , 070,,,"PASTA","ABA01" )
oView:CreateHorizontalBox( "TOTALDE5" , 030,,,"PASTA","ABA01" )
oView:CreateHorizontalBox( "TAB_DEU"  , 100,,,"PASTA","ABA02" )

oView:SetOwnerView( "VIEWCDE5"  , "TOPO"     )
oView:SetOwnerView( "VIEWIDE5"  , "TAB_DE5"  )
oView:SetOwnerView( "VIEW_DEU"  , "TAB_DEU"  )
oView:SetOwnerView( "VIEW_DEU"  , "TAB_DEU"  )
oView:SetOwnerView( "VIEWCALC"  , "TOTALDE5" )

Return( oView )

//===========================================================================================================
/* Retorna as operações disponiveis para o Cadastro de Nota Fiscal EDI.
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	aRotina - Array com as opçoes de Menu */                                                                                                         
//===========================================================================================================
Static Function MenuDef()

Local aArea		:= GetArea()
Local aRotina 	:= {}
Local aRet 		:= {}
Local nX			:= 0
aAdd( aRotina, { STR0002, "PesqBrw"          , 0, 1, 0, .T. } ) // Pesquisar
aAdd( aRotina, { STR0003, "VIEWDEF.TMSAE55"  , 0, 2, 0, .F. } ) // Visualizar
If !IsInCallStack("TMSAF76")
	aAdd( aRotina, { STR0004, "VIEWDEF.TMSAE55"  , 0, 3, 0, Nil } ) // Incluir
	aAdd( aRotina, { STR0005, "VIEWDEF.TMSAE55"  , 0, 4, 0, Nil } ) // Alterar
	aAdd( aRotina, { STR0006, "VIEWDEF.TMSAE55"  , 0, 5, 3, Nil } ) // Excluir
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("TME55MNU")
	aRet := ExecBlock("TME55MNU",.F.,.F.)
EndIf

If ValType(aRet) == "A" .And. Len(aRet) > 0
		For nX := 1 To Len( aRet )
			aAdd( aRotina, aRet[ nX ] )
		Next
EndIf

RestArea( aArea )

Return aRotina

//===========================================================================================================
/* Pré validacao do Model
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	lRet */                                                                                                         
//===========================================================================================================

Static Function VldActdMdl( oMdl )

Local aArea		:= GetArea()
Local lRet		:= .T.
Local nOpcx		:= oMdl:GetOperation()

If nOpcx == MODEL_OPERATION_UPDATE .Or. nOpcx == MODEL_OPERATION_DELETE 
	If DE5->DE5_STATUS == "2" // Registro encerrado
		Help(" ",1,"TMSAE5504")
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )

Return( lRet )

//===========================================================================================================
/* Efetua a gravaçãodo do Model
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	lRet */                                                                                                         
//===========================================================================================================

Static Function CommitMdl( oMdl )

Local aArea			:= GetArea()
Local lRet			:= .T.
Local lTME55GRV	:= ExistBlock("TME55GRV")
Local nOpcx	  		:= oMdl:GetOperation()

FWFormCommit( oMdl )

If nOpcx == MODEL_OPERATION_INSERT .Or. nOpcx == MODEL_OPERATION_UPDATE 
	If lTME55GRV
		ExecBlock("TME55GRV",.F.,.F.)
	EndIf
EndIf

RestArea( aArea )

Return( lRet )

//===========================================================================================================
/* Pre-Validação do Grid DET
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	lRet */                                                                                                         
//===========================================================================================================

Static Function DETLinePre( oMdl )

Local aArea			:= GetArea()
Local lRet 			:= .T.
Local cHelpCamps	:= ""

If Empty(M->DE5_CGCREM) .Or. Empty(M->DE5_CGCDES) .Or. Empty(M->DE5_CGCDEV) .Or. Empty(M->DE5_TIPTRA) .Or. ;
		Empty(M->DE5_SERTMS) .Or. Empty(M->DE5_TIPFRE) .Or. Empty(M->DE5_SERVIC) .Or. Empty(M->DE5_CODPRO)

	cHelpCamps := RetTitle('DE5_CGCREM')+" / "+RetTitle('DE5_CGCDES')+" / "+RetTitle('DE5_CGCDEV')+Chr(13)+Chr(10)
	cHelpCamps += RetTitle('DE5_TIPTRA')+" / "+RetTitle('DE5_SERTMS')+" / "+RetTitle('DE5_TIPFRE')+" / "+RetTitle('DE5_SERVIC')+" / "+RetTitle('DE5_CODPRO')

	Help(" ",1,"TMSAE5503",,Chr(13)+Chr(10)+"- "+cHelpCamps,1,0) // "É obrigatório o preenchimento dos campos:"

	lRet := .F.

EndIf

RestArea( aArea )

Return( lRet )

//===========================================================================================================
/* Pre-Validação do Grid DEU
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		7.00.111010P
@since 	17/08/2012
@return 	lRet */                                                                                                         
//===========================================================================================================
Static Function DEULinePre( oMdl )

Local aArea	:= GetArea()
Local lRet 	:= .T.

Default oMdl := Nil

If Empty(M->DE5_CGCREM) .Or. Empty(M->DE5_DOC)

	Help(" ",1,"TMSAE5502") //"Infome o CNPJ do Cliente e Numero/Serie do Documento"
   
	lRet := .F.	
EndIf

RestArea( aArea )

Return( lRet )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAE55Vld³ Autor ³ Gilson da Silva       ³ Data ³ 25/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes do EDI                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAE55Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE55                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAE55Vld()
Local cCampo 	:= ReadVar()
Local lRet  	:= .T.
Local cTipo  	:= ""
Local cCgc   	:= ""  
Local cNumCot	:= ""        
Local lSixAtu	:= .T.
Local aAreaSIX := GetArea() 
Local aAreaDT4	:= {}
Local oStruIDE5 := FwFormStruct( 2,"DE5", {|cCampo|  AllTrim( cCampo ) + "|" $ "DE5_CODPRO|DE5_DESPRO|DE5_CODEMB|DE5_QTDVOL|DE5_VALOR|DE5_PESO|DE5_PESOM3|DE5_VALSEG|DE5_METRO3|DE5_BASEIC|DE5_VALICM|DE5_BASIST|DE5_VALIST|DE5_TIPAGD|DE5_DATAGD|DE5_PRDAGD|DE5_INIAGD|DE5_FIMAGD|DE5_MOTAGD|" } )
Local cCodProF3 := Posicione('SX3', 2, 'DE5_CODPRO', 'X3_F3' )

If cCampo $ 'M->DE5_CGCREM;M->DE5_CGCDES;M->DE5_CGCCON;M->DE5_CGCDPC;M->DE5_CGCDEV'
	cCgc := &(cCampo)
//-- Posiciona no cadastro de Clientes para verificar se o A1_TIPO == "X" (Exportacao)
	If !Empty(cCgc)
		cTipo := Posicione("SA1",3,xFilial("SA1")+cCgc,"A1_TIPO")
	EndIf

	If cPaisLoc == "BRA" .And. cTipo == "X"
		lRet := .T.
	Else
		lRet := CGC(cCgc)
	EndIf

	If lRet .And. cCampo == 'M->DE5_CGCDES'
		TMSA050InscCli(SA1->A1_COD, SA1->A1_LOJA, cCampo)
	EndIf
	
	If lRet .And. cCampo == 'M->DE5_CGCREM' .And. !Empty(M->DE5_DOC) .And. !Empty(M->DE5_SERIE) //.And. !Empty(M->DE5_EMINFC)
		lRet := ExistChav('DE5',M->DE5_CGCREM+M->DE5_DOC+M->DE5_SERIE,1)
	EndIf
ElseIf cCampo $ 'M->DE5_DOC' .And. lSixAtu
	If !Empty(M->DE5_CGCREM) .And. !Empty(M->DE5_SERIE) //.And. !Empty(M->DE5_EMINFC)
		lRet := ExistChav('DE5',M->DE5_CGCREM+M->DE5_DOC+M->DE5_SERIE,1)
	EndIf		
ElseIf cCampo $ 'M->DE5_SERIE' .And. lSixAtu
	If !Empty(M->DE5_CGCREM) .And. !Empty(M->DE5_DOC) //.And. !Empty(M->DE5_EMINFC)
		lRet := ExistChav('DE5',M->DE5_CGCREM+M->DE5_DOC+M->DE5_SERIE,1)
	EndIf
ElseIf cCampo $ 'M->DE5_CODPRO'	
	If !Empty(cCodProF3)
		oStruIDE5:SetProperty( 'DE5_CODPRO' , MVC_VIEW_LOOKUP    , cCodProF3 )
	Else
		lRet := ExistCpo("SB1",M->DE5_CODPRO)	 
	EndIf	                                                                                              
ElseIf cCampo $ 'M->DE5_LOTEDI'
	If !Vazio()
		lRet := ExistCpo("DET",M->DE5_LOTEDI,1)  
		If lRet 
			cNumCot := Posicione("DET",1,xFilial("DET")+M->DE5_LOTEDI,"DET_NUMCOT")	
			If !Empty(cNumCot)		
				aAreaDT4 := DT4->( GetArea() )
				//-- DT4_FILIAL+DT4_NUMCOT
				DT4->( dbSetOrder(4) ) 
				If DT4->( dbSeek( xFilial("DT4") + cNumCot ) )
					//-- 1=Pendente;2=Bloqueada;3=Aprovada;4=Encerrada;9=Cancelada 
					If DT4->DT4_STATUS == "4"
					   Help(" ",1 ,"TMSAE5505") //-- Já foi encontrada cotação parae ste lote, e a mesma encontra-se encerrada.
				  		lRet := .F.
					EndIf
				EndIf	
				RestArea(aAreaDT4)
			EndIf	 
		EndIf	  
	EndIf
ElseIf cCampo $ 'M->DE5_DATAGD.M->DE5_INIAGD.M->DE5_FIMAGD.M->DE5_TIPAGD.M->DE5_PRDAGD.M->DE5_MOTAGD'
//-- Agendamento de Entrega
	If cCampo == "M->DE5_DATAGD" .And. &cCampo < dDataBase
		lRet := .F.
	ElseIf cCampo == "M->DE5_INIAGD"
		If GdFieldGet('DE5_PRDAGD',n) <> '2' .And. !AtVldHora(M->DE5_INIAGD)
			lRet := .F.
		EndIf
	ElseIf cCampo == "M->DE5_FIMAGD"
	   If !(GdFieldGet('DE5_PRDAGD',n) $ '1,4') .And. (!AtVldHora(M->DE5_FIMAGD) .Or. &cCampo < GdFieldGet('DE5_INIAGD',n))
			lRet := .F.
		EndIf
	ElseIf cCampo == "M->DE5_FIMAGD" .And. Empty(&cCampo)
		lRet := .F.
	ElseIf cCampo == "M->DE5_PRDAGD" .And. !Pertence("1234")
		lRet := .F.
 	EndIf
EndIf

RestArea(aAreaSIX)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX3     ³ Autor ³Gilson da Silva       ³ Data ³25.07.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta o X3_Valid dos campos de cgc da tabela "DE5".           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX3()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function AjustaSX3()

Local aArea := GetArea()

DbSelectArea("SX3")
dbSetOrder(2)
If MsSeek("DE5_CGCREM")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" # UPPER(X3_VALID)
		Replace X3_VALID With 'Vazio() .Or. TMSAE55VLD()'
	EndIf
	If "CNPJ REMET." # UPPER(X3_TITULO)
		Replace X3_TITULO  With 'CNPJ Remet.'
		Replace X3_TITSPA  With 'CNPJ RemIt.'
		Replace X3_TITENG  With 'Sender CNPJ'

		Replace X3_DESCRIC With 'CNPJ do Remetente'
		Replace X3_DESCSPA With 'CNPJ do Remitente'
		Replace X3_DESCENG With "Sender's CNPJ"
	EndIf
	MsUnlock()
EndIf

If MsSeek("DE5_CGCDES")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" $ UPPER(X3_VALID)
		Replace X3_VALID With 'Vazio() .Or. TMSAE55VLD()'
	EndIf
	If "CNPJ DEST." # UPPER(X3_TITULO)
		Replace X3_TITULO With 'CNPJ Dest.'
		Replace X3_TITSPA With 'CNPJ Dest.'
		Replace X3_TITENG With 'Addr. CNPJ'

		Replace X3_DESCRIC With 'CNPJ do Destinatario'
		Replace X3_DESCSPA With 'CNPJ de Destinatario'
		Replace X3_DESCENG With "Addressee's CNPJ"
	EndIf
	MsUnlock()
EndIf

If MsSeek("DE5_CGCCON")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" $ UPPER(X3_VALID)
		Replace X3_VALID With 'Vazio() .Or. TMSAE55VLD()'
	EndIf
	If "CNPJ CONSIG." # UPPER(X3_TITULO)
		Replace X3_TITULO With 'CNPJ Consig.'
		Replace X3_TITSPA With 'CNPJ Consig.'
		Replace X3_TITENG With 'Consig. CNPJ'

		Replace X3_DESCRIC With 'CNPJ do Consignatario'
		Replace X3_DESCSPA With 'CNPJ del Consignatario'
		Replace X3_DESCENG With "Consignee's CNPJ"
	EndIf
	MsUnlock()
EndIf

If MsSeek("DE5_CGCDPC")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" $ UPPER(X3_VALID)
		Replace X3_VALID With 'Vazio() .Or. TMSAE55VLD()'
	EndIf
	If "CNPJ DESPACH." # UPPER(X3_TITULO)
		Replace X3_TITULO With 'CNPJ Despach.'
		Replace X3_TITSPA With 'CNPJ Despach.'
		Replace X3_TITENG With 'Broker CNPJ'

		Replace X3_DESCRIC With 'CNPJ do Despachante'
		Replace X3_DESCSPA With 'CNPJ de Agente'
		Replace X3_DESCENG With "Broker's CNPJ"
	EndIf
	MsUnlock()
EndIf

If MsSeek("DE5_CGCDEV")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" $ UPPER(X3_VALID)
		Replace X3_VALID With 'Vazio() .Or. TMSAE55VLD()'
	EndIf
	If "CNPJ DEVEDOR" # UPPER(X3_TITULO)
		Replace X3_TITULO With 'CNPJ Devedor'
		Replace X3_TITSPA With 'CNPJ Deudor.'
		Replace X3_TITENG With 'Debtor. CNPJ'

		Replace X3_DESCRIC With 'CNPJ do Devedor'
		Replace X3_DESCSPA With 'CNPJ del Deudor'
		Replace X3_DESCENG With "Debtor's CNPJ"
	EndIf
	MsUnlock()
EndIf

If MsSeek("DE5_DOC")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" # UPPER(X3_VALID)
		Replace X3_VALID With 'TMSAE55VLD()'
	EndIf
	MsUnlock()
EndIf

If MsSeek("DE5_SERIE")
	RecLock('SX3',.F.)
	If "TMSAE55VLD" # UPPER(X3_VALID)
		Replace X3_VALID With 'TMSAE55VLD()'
	EndIf
	MsUnlock()
EndIf

RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAE55Whe  ³ Autor ³ Gustavo Almeida     ³ Data ³04.07.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de Campos (X3_WHEN)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAE55Whe()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function TMSAE55Whe(cCampo)

Local   lRet   := .T.
Local lAgdEntr := Iif(FindFunction("TMSA018Agd"),TMSA018Agd(),.F.) .AND. DYD->(FieldPos("DYD_DIAATR")) > 0   //-- Agendamento de Entrega.
Default cCampo := AllTrim(ReadVar())

If cCampo $ 'M->DE5_SERTMS/M->DE5_SERVIC/'
	If Empty(M->DE5_CGCREM) .Or. Empty(M->DE5_CGCDES) .Or. Empty(M->DE5_CGCDEV) .Or. Empty(M->DE5_TIPTRA) .Or. ;
			Empty(M->DE5_TIPFRE) 
		lRet := .F.
	EndIf

EndIf

//-- Agendamento de Entrega
If lAgdEntr
	If lRet
		If cCampo == 'M->DE5_INIAGD'
			lRet := (FwFldGet('DE5_PRDAGD')<>'2')
		ElseIf cCampo == 'M->DE5_FIMAGD'
			lRet := (FwFldGet('DE5_PRDAGD')$'2.3')
		ElseIf cCampo == 'M->DE5_PRDAGD'
			If FwFldGet('DE5_PRDAGD') $ '1.4'
				FwFldPut('DE5_FIMAGD',Space(TamSX3('DE5_FIMAGD')[1]),n,,,.T.)
			ElseIf GdFieldGet('DE5_PRDAGD',n) == '2'
				FwFldPut('DE5_INIAGD',Space(TamSX3('DE5_INIAGD')[1]),n,,,.T.)
			EndIf
		EndIf
	EndIf
EndIf 
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IntegDef  ºAutor  ³ Leandro Paulino  º Data ³  09/12/11		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Mensagem Única									           	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Mensagem Única                                            	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
Local aRet := {}                          

aRet := TMSIE55( cXML, nTypeTrans, cTypeMessage )

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX7  ³ Autor ³ Marcelo Correa C.    ³ Data ³ 14.Jun.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta Gatilhos                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX7()
Local aArea    := GetArea()
Local aAreaSX7 := SX7->(GetArea())

SX7->(DbSetOrder(1)) //--X7_CAMPO+X7_SEQUENC
If SX7->(DbSeek('DET_CODPAS' + StrZero(1, Len(X7_SEQUENC)))) .And. SX7->X7_CDOMIN = 'DET_CODPAS'
	RecLock('SX7', .F.)
	SX7->X7_CDOMIN := 'DET_DESPAS'
	SX7->(MsUnLock())
EndIf

RestArea(aArea)
RestArea(aAreaSX7)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma: ³AjustaHelpºAutor: ³Allan Nogueira      º Data:³ 15/01/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao:³ Ajusta os Help's.                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()
Local aHlpPor  := {}
Local aHlpIng  := {}
Local aHlpEsp  := {}

aHlpPor := {"Infome o CNPJ do Cliente "    , "e Numero/Serie do Documento."}
aHlpIng := {"Enter Customer CNPJ and the " , "Number/Series of Document."}
aHlpEsp := {"Infome el CNPJ del Cliente y ", "Numero/Serie del Documento."}
PutHelp("PTMSAE5502" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)
                                                         
aHlpPor := {"Operação não permitida! "," O registro encontra-se encerrado."}
aHlpEsp := {"!Operacion no permitida¡"," El registro se encuentra finalizado"}
aHlpIng := {"Operation not allowed!"," The register is closed."}
PutHelp("PTMSAE5504" ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := {"Já foi encontrada cotação para este","lote, e a mesma encontra-se encerrada."}
aHlpEsp := {"Ya se encontro cotizacion para este","lote y la misma se encuentra finalizada."}
aHlpIng := {"A quotation was already found for","this lot and it is closed."}
PutHelp("PTMSAE5505" ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

Return
