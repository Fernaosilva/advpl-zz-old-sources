#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA038.CH'
#INCLUDE 'FILEIO.CH'
#DEFINE GRIDMAXLIN 99999

Static oTur038Mdl   := Nil
Static oTur038oView := Nil
Static oBrowse		:= Nil
Static _cT38Msg     := ""


/*/{Protheus.doc} AtuT38Msg
Retona mensagem de erro para gravação do log
@author    Philip Pellegrini
@version   1.00
@since     19/05/2017
/*/
Function AtuT38Msg(cMsg)

 	_cT38Msg += cMsg + Chr(13) + Chr(10)
 	
Return

/*/{Protheus.doc} Tur038Modelo
Retona o model e view estaticos
@author    Enaldo Cardoso Junior
@version   1.00
@since     11/03/2016
/*/
Function Tur038Modelo()
Return ({oTur038Mdl,oTur038oView})

/*/{Protheus.doc} TURA038
Importacao de Faturas Aereas
@author    Marcelo Cardoso Barbosa
@version   1.00
@since     13/07/2015
/*/
Function TURA038()
	
	Local	cAlias	:=	'G6H'
	
	SetKey (VK_F12,{|a,b| AcessaPerg("TURA038",.T.)})
	SetKey (VK_F11,{|a,b| AcessaPerg("TURA041",.T.)})	
	If TURExistX1('TA038BRW')
		SetKey (VK_F10,{|a,b| AcessaPerg("TA038BRW",.T.),TA038BRW(oBrowse)})	
	Endif
	oBrowse	:=	FwMBrowse():New()
	
	ChkFile("G6K")
	
	DBSelectArea(cAlias)
	
	oBrowse:SetAlias( cAlias )
	//Adiciona legendas no browse
	T038ADDLEG(oBrowse)
	
	If SX2->( DbSeek( cAlias ) )
		
		oBrowse:SetDescription( cDescr := Capital( X2Nome() ) )
		
	End If
	
	oBrowse:AddButton(STR0023, {|| TURA038IMP()}   ) // Importação da Fatura
	oBrowse:AddButton(STR0071, {|| CFGA650()}   ) 	// Log da Importação da Fatura
	
	oBrowse:Activate()
	
	Set Key VK_F12 To
	Set Key VK_F10 To
Return

/*/{Protheus.doc} MenuDef
Função que monta o menu do programa.
@author Marcelo Cardoso Barbosa
@since 20/07/2015
@version 1.0
/*/
Static Function MenuDef()
	
	Local aRotina := {}
	
	ADD OPTION aRotina Title STR0004	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisa
	ADD OPTION aRotina Title STR0005	ACTION 'TA038MnuOpc(1)'	OPERATION 2 ACCESS 0 		// Visualizar
	ADD OPTION aRotina Title STR0006	ACTION 'TA038MnuOpc(3)'	OPERATION 3 ACCESS 0		// Incluir
	ADD OPTION aRotina Title STR0007	ACTION 'TA038MnuOpc(4)'	OPERATION 4 ACCESS 0		// Alterar
	ADD OPTION aRotina Title STR0008	ACTION 'TA038MnuOpc(5)'	OPERATION 5 ACCESS 0 		// Excluir
	ADD OPTION aRotina Title STR0029	ACTION 'Tu038Asso()'	    OPERATION 6 ACCESS 0	//"Associação Automatica"
	ADD OPTION aRotina Title STR0031	ACTION 'TA038AsMan()'	    OPERATION 2 ACCESS 0 // Visualizar	//"Associação Manual"
	ADD OPTION aRotina Title STR0032	ACTION 'TURA058'	        OPERATION 4 ACCESS 0	//"Antecipação"
	ADD OPTION aRotina Title STR0033	ACTION 'FwMsgRun(,{|| Tura038Efe()},,"'+STR0034+'")'	OPERATION 6 ACCESS 0	//"Efetivação"	//"Aguarde, realizando efetivação..."
	ADD OPTION aRotina Title STR0053	ACTION 'FwMsgRun(,{|| Tura038DEf()},,"'+STR0052+'")'	OPERATION 6 ACCESS 0	//"Desfaz Efetivação"	//"Aguarde, realizando o estorno da efetivação..."	
	ADD OPTION aRotina Title STR0132	ACTION 'FwMsgRun(,{|oSelf| TA038DeCon(oSelf)},,"'+STR0133+'")'	OPERATION 4 ACCESS 0	//"Excluir conciliações"###"Excluindo conciliações..."	
	
Return aRotina

/*{Protheus.doc} TA038MnuOpc
Função Auxiliar para chamar a execução da View. Esta função é executada pelo menu da rotina 

@type Function
@author Fernando Radu Muscalu
@since 28/07/2016
@version 12.1.7
*/
Function TA038MnuOpc(nOpc)

Local cOperacao	:= ""
	
Do Case
Case ( nOpc == 1 )
	cOperacao := STR0005	//"Visualizar"
Case ( nOpc == 3 )
	cOperacao := STR0006	//"Incluir"
Case ( nOpc == 4 )
	cOperacao := STR0007	//"Alterar"
Case ( nOpc == 5 )
	cOperacao := STR0008	//"Excluir"			
End Case

FWExecView(cOperacao,"TURA038",nOpc,,{|| .T.})

Return()

/*/{Protheus.doc} TA038AsMan
Chama a associação manual apenas pela execview de visualização.
@author Enaldo Cardoso
@since 13/04/2015
@version 1.0
/*/
Function TA038AsMan()
Local oModel := FwModelActive()

Local aButtons := {{.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.T.,"Fechar"},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil},;
       {.F.,Nil}}

	If G6H->G6H_EFETIV == '2'
	
		If SoftLock("G6H")
	  		FWExecView(STR0005,"TURA038",MODEL_OPERATION_UPDATE,,{|| .T.},,,aButtons)	//"VISUALIZAR"
	  		G6H->(MsUnlockAll())
  		EndIf
  		
  	Else
  		 Help(" ",1,"TA038AsMan",,STR0056 ,1,0)//"Fatura já efetivada, não será permitido realizar essa operação"
	Endif
Return

/*/{Protheus.doc} ModelDef
Função que monta o menu do programa.
@author Marcelo Cardoso Barbosa
@since 13/07/2015
@version 1.0
@return Objeto Retorno do modelo de dados
/*/
Static Function ModelDef()
	
	Local	oModel		:=	MpFormModel():New( 'TURA038')
	Local	oStruG6H	:=	FWFormStruct( 1, 'G6H' )
	Local	oStruG6I	:=	FWFormStruct( 1, 'G6I', /*bAvalCampo*/,.F. )
	Local 	oStruG8Y	:= FwFormStruct( 1, 'G8Y' ) //Títulos x Faturas

	
	Local	aAux		:= {}
	Local 	bPreG6I 	:= 	{|oModel,nLinha,cAcao,cCampo| TURA38PreVl(oModel, nLinha, cAcao, cCampo) }
	
	oStruG6H:SetProperty("G6H_FORNEC"	,MODEL_FIELD_NOUPD, .T. )
	oStruG6H:SetProperty("G6H_LOJA"		,MODEL_FIELD_NOUPD, .T. )
	oStruG6I:SetProperty("G6I_TPFOP"	,MODEL_FIELD_INIT, {|| '0' } )
	oStruG6I:SetProperty('G6I_TPFOP'	,MODEL_FIELD_WHEN, {|| (Empty(FwFldGet("G6I_CONCIL")) .AND. Empty(FwFldGet("G6I_VLRLIQ" ))) .OR.;
																		FWISINCALLSTACK('RUNTRIGGER') .Or. FWISINCALLSTACK('TA038PSLN') .or. ;
																		FWISINCALLSTACK('TURA038IMP')})
	
	Ta38Struct("G6I",oStruG6I,"M")
	
	oModel := MPFormModel():New( "TURA038",/*bPreValid*/,{|oMdl|TA038TdOk(oMdl)},{|oMdl|TA038PSMD(oMdl)},/*bCancel*/)
	
	oModel:AddFields( 'G6HMASTER', , oStruG6H )
	
	oStruG6I:AddField("","","G6I_LEGCON","BT",1,0,/*bValid*/,/*bWhen*/, /*aValues*/,.F.,{|oMdl|Tur038Leg(oMdl)}/*bInit*/,/*lKey*/,/*lNoUpd*/,.T./*lVirtual*/,/*cValid*/) //"Status"

	oModel:AddGrid( 'G6IDETAIL', 'G6HMASTER', oStruG6I, bPreG6I,/*bLinePost*/,/*bPre*/,/*bPost */)
	
	oModel:SetRelation( 'G6IDETAIL' , { { 'G6I_FILIAL', "xFilial( 'G6H' )" }, { 'G6I_FATURA', 'G6H_FATURA' } }, G6I->(IndexKey(1) ) )
	
	oModel:GetModel( 'G6IDETAIL' ):SetUniqueLine( { 'G6I_FATURA', 'G6I_ITEM' } )
	
	oModel:AddGrid( 'G8Y_ITENS', 'G6HMASTER', oStruG8Y )
	oModel:SetRelation( 'G8Y_ITENS', { { 'G8Y_FILIAL', 'xFilial( "G8Y" )' }, { 'G8Y_FATURA', 'G6H_FATURA' } }, G8Y->( IndexKey( 1 ) ) )
	oModel:GetModel( 'G8Y_ITENS' ):SetDescription( STR0094 ) //"Titulos"
	oModel:GetModel( 'G8Y_ITENS' ):SetNoInsertLine( .F. )
	oModel:GetModel( 'G8Y_ITENS' ):SetNoUpdateLine( .F. )
	oModel:GetModel( 'G8Y_ITENS' ):SetNoDeleteLine( .F. )
	oModel:GetModel( 'G8Y_ITENS' ):SetOptional( .T. )
	If !FwIsInCallStack('Tura038Imp') 
		oModel:AddCalc( 'TOTAL', 'G6HMASTER', 'G6IDETAIL', 'G6I_VLRLIQ', 'LIQUIDO', 'FORMULA', {|| oModel:GetModel('G6IDETAIL'):GetValue('G6I_STATUS') <> '2' }/*bCondition*/, /*bInitValue*/,"Valor Total Liquido", {|oModel,nTotalAtual,xValor,lSomando| TA038CALC(oModel,nTotalAtual,xValor,lSomando)}  /*bFormula*/)
		oModel:GetModel( 'TOTAL' ):SetDescription( STR0119 ) //'Valor Total Liquido'
	Endif
	aAux := FwStruTrigger( 'G6I_BILHET', 'G6I_LOCALI','',.F.,Nil,Nil,Nil,'!Empty(FwFldGet("G6I_BILHET"))')
	oStruG6I:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'G6I_LOCALI', 'G6I_BILHET','',.F.,Nil,Nil,Nil,'!Empty(FwFldGet("G6I_LOCALI"))')
	oStruG6I:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])


	//Gatilhos Tipo do Item da Fatura
	aAux := FwStruTrigger( "G6I_TIPOIT",;
								"G6I_TIPOIT",;
								"TA038ClearCpo()",,,,,,"01")
	oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
	
	If !FwIsInCallStack("IMPORTGOL") .AND. !FwIsInCallStack("tura038imp")
		//Gatilhos Tipo do Item da Fatura
		aAux := FwStruTrigger( "G6I_TIPOIT",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"02")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
		
		//Gatilhos Tipo de Operação
		aAux := FwStruTrigger( "G6I_TARIFA",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
	
		aAux := FwStruTrigger( "G6I_TAXAS",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
		
		aAux := FwStruTrigger( "G6I_TAXADU",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
	
		aAux := FwStruTrigger( "G6I_VLRCOM",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
		
		aAux := FwStruTrigger( "G6I_VLRINC",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])

	EndIf
	
	If !FwIsInCallStack("tura038imp") 
		aAux := FwStruTrigger( "G6I_TXCCDU",;
									"G6I_TPFOP",;
									"TA038TpFOP()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
	
		aAux := FwStruTrigger( "G6I_VLRLIQ",;
									"G6I_TPFOP",;
									"TA038TpFOP()",,,,,,"01")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])	
		
		aAux := FwStruTrigger( "G6I_VLRLIQ",;
									"G6I_TPOPER",;
									"TA038TpOper()",,,,,,"02")
		oStruG6I:AddTrigger(aAux[1], aAux[2], aAux[3], aAux[4])
		
	EndIF
	
	
	oModel:SetDescription( STR0003 ) //Fatura Aérea
	oModel:GetModel( 'G6HMASTER' ):SetDescription( STR0001 ) // Cabeçalho da Fatura Aérea
	oModel:GetModel( 'G6IDETAIL' ):SetDescription( STR0002 ) // Itens da Fatura Aérea
	
	// Define o número máximo de linhas que o model poderá receber, de acordo com a define GRIDMAXLIN.
	oModel:GetModel( 'G6IDETAIL' ):SetMaxLine(GRIDMAXLIN)
		
	oModel:SetVldActivate( {|oModel| TURA038VLE(oModel) } )   
	

Return oModel

/*/{Protheus.doc} ViewDef
Função que monta a View do Programa
@author Marcelo Cardoso Barbosa
@since 20/07/2015
@version 1.0
/*/
Static Function ViewDef()
	
	Local	oModel		:=	FWLoadModel( 'TURA038' )
	Local	oStruG6H	:=	FWFormStruct( 2, 'G6H')
	Local	oStruG6I	:=	FWFormStruct( 2, 'G6I')
	Local	oStruG8Y	:=	FwFormStruct( 2, 'G8Y' ) //Títulos x Fatura
	Local	oStruCalc	:=	FWCalcStruct( oModel:GetModel('TOTAL') )
	Local	oView		:=	FWFormView():New()
	
	oStruG6I:RemoveField('G6I_FATURA')
	oStruG6I:RemoveField('G6I_NUMID')
	oStruG6I:RemoveField('G6I_IDITEM')
	oStruG6I:RemoveField('G6I_NUMSEQ')
	oStruG6I:SetProperty('G6I_TPFOP', MVC_VIEW_CANCHANGE, .T.)
	oStruG6I:AddField("G6I_LEGCON","01","","",{},"BT","",Nil,Nil,.F.,"",Nil,Nil,Nil,Nil,.T.,Nil)
	Ta38Struct("G6I",oStruG6I,"V")
	
	TA41ViewOrder(oStruG6I,"TURA038","G6IDETAIL")
	
	If FwIsInCallStack("TA038AsMan")
		
		oView:AddUserButton( STR0059,STR0058, {|oView| Ta38aExe()},,,{ MODEL_OPERATION_UPDATE } )	//"Pesquisar Doc.Reserva"
		oView:AddUserButton( STR0109,STR0110, {|oView| Ta38aExe("M")},,,{ MODEL_OPERATION_UPDATE } )//"Pesq. Metas"#"Pesquisa de Metas"
		
		oModel:GetModel("G6HMASTER"):SetOnlyView(.T.)
		oModel:GetModel("G6IDETAIL"):SetNoInsertLine(.T.)
		oModel:GetModel("G6IDETAIL"):SetNoUpdateLine(.T.)
		oModel:GetModel("G6IDETAIL"):SetNoDeleteLine(.T.)
		
		oView:ShowUpdateMsg(.F.)
		
		oModel:SetActivate({|oModel| oModel:lModify := .T. })
		oModel:SetCommit({|| .T.})
		
	Else
		
		oView:AddUserButton( STR0057,STR0058, {|oView| Ta38GIt(oView)},,,{ MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE } )	//"Gerar Item Fatura"
		oView:AddUserButton( STR0098,STR0058, {|oView| Ta38CancIt(oView,oModel)},,,{ MODEL_OPERATION_UPDATE } )	//"Ativa/Cancela ACM"
		oView:AddUserButton(STR0111,STR0111, {|oView| TA38SetMeta(oView)},,,{ MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE } )//"Definir como Meta"#"Definir como Meta"
		oView:AddUserButton(STR0112,STR0112, {|oView| TA38SetMeta(oView,.t.)},,,{ MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE } )//"Desfazer Meta"#"Desfazer Meta"
		oView:AddUserButton(STR0144,STR0144, {|| TURA038N()},,,{ MODEL_OPERATION_UPDATE,MODEL_OPERATION_VIEW }  )//Total por Iata
		
	Endif
	oView:AddUserButton(STR0122,STR0122,{|oView|Tur038Leg(oView,.T.)})//"Legendas"
	oStruG6H:SetProperty('G6H_LAYOUT', MVC_VIEW_CANCHANGE, .F.)
	oStruG6H:SetProperty('G6H_TIPO',   MVC_VIEW_CANCHANGE, .F.)

	oTur038Mdl := oModel
		
	oView:SetModel( oModel )
	oView:AddField( 'VIEWG6H', oStruG6H, 'G6HMASTER' )
	oView:AddGrid( 'VIEWG6I', oStruG6I, 'G6IDETAIL' )
	oView:AddField( 'VIEWCALC', oStruCalc, 'TOTAL' )
	//Títulos
	oView:AddGrid( 'VIEW_G8Y'	, oStruG8Y		, 'G8Y_ITENS' )	
	oView:EnableTitleView( 'VIEW_G8Y' )
		
	oView:AddIncrementField( 'VIEWG6I', 'G6I_ITEM' )
	
	oView:EnableTitleView( 'VIEWG6I', STR0002 ) //'Itens da Fatura Aérea'
	
	// Divisão Horizontal
	oView:CreateHorizontalBox( "ALL",100 )
	oView:CreateFolder("FOLDER_ALL"	,"ALL")

	// Pastas
	oView:AddSheet("FOLDER_ALL","ABA_ALL_FAT"		,	STR0095	) //"Fatura"
	oView:AddSheet("FOLDER_ALL","ABA_ALL_TIT"		,	STR0094	) //"Títulos"

	oView:CreateHorizontalBox( "SUPERIOR"			, 030, , , "FOLDER_ALL","ABA_ALL_FAT"		)
	oView:CreateHorizontalBox( "INTERMEDIARIA"	, 012, , , "FOLDER_ALL","ABA_ALL_FAT"		)
 	oView:CreateHorizontalBox( "INFERIOR"			, 058, , , "FOLDER_ALL","ABA_ALL_FAT"		)
 	oView:CreateHorizontalBox( "TITULOS"			, 100, , , "FOLDER_ALL","ABA_ALL_TIT"		)
	
	oView:SetOwnerView( 'VIEWG6H'	, 'SUPERIOR' )
	oView:SetOwnerView( 'VIEWCALC'	, 'INTERMEDIARIA' )
	oView:SetOwnerView( 'VIEWG6I'	, 'INFERIOR' )
	oView:SetOwnerView( 'VIEW_G8Y' 	, 'TITULOS' )
	
	oView:SetViewProperty("VIEWG6I", "GRIDFILTER", {.T.})
	

	oTur038oView := oView
	oView:SetViewProperty("VIEWG6I", "GRIDDOUBLECLICK", {{|oGrid,cField,nLineGrid,nLineModel| Ta038DbClk(oGrid,cField,nLineGrid,nLineModel)}})
	 
	
Return oView

/*/{Protheus.doc} Tur038Leg
Define as cores da legenda quando selecionada
a opção associação manual.
@author    Enaldo Cardoso Junior
@version   1.00
@since     11/03/2016
/*/
Function Tur038Leg(oModel,lTela)

Local oLegenda	:= FwLegend():New()
Local bGray		:= {||G6I->G6I_STATUS == '2'} //Cancelado
Local bOrange		:= {||G6I->G6I_META == '1' .AND. !Empty(G6I->G6I_CONCIL)} //Item de Meta Associado
Local bBlue		:= {||G6I->G6I_META == '1' .AND. Empty(G6I->G6I_CONCIL)} //Item de Meta não Associado
Local bGreen		:= {||G6I->G6I_META <> '1' .AND. Empty(G6I->G6I_CONCIL)} //Não Associado/Conciliado
Local bRed			:= {||G6I->G6I_META <> '1' .AND. !Empty(G6I->G6I_CONCIL)} //Associado/Conciliado

Default lTela		:= .F.
If !lTela .and. oModel:GetLine() > 0
	bGray		:= {||oModel:GetValue('G6I_STATUS') == '2'} //Cancelado
	bOrange	:= {||oModel:GetValue('G6I_META') == '1' .AND. !Empty(oModel:GetValue('G6I_CONCIL'))} //Item de Meta Associado
	bBlue		:= {||oModel:GetValue('G6I_META') == '1' .AND. Empty(oModel:GetValue('G6I_CONCIL'))} //Item de Meta não Associado
	bGreen		:= {||oModel:GetValue('G6I_META') <> '1' .AND. Empty(oModel:GetValue('G6I_CONCIL'))} //Não Associado/Conciliado
	bRed		:= {||oModel:GetValue('G6I_META') <> '1' .AND. !Empty(oModel:GetValue('G6I_CONCIL'))} //Associado/Conciliado
Endif

oLegenda:Add( bGray		, "GRAY"	,STR0100 	)//"Cancelado"
oLegenda:Add( bOrange	, "ORANGE"	,STR0123 	)//"Item de Meta Associado"
oLegenda:Add( bBlue	 	, "BLUE"	,STR0124 	)//"Item de Meta não Associado"
oLegenda:Add( bGreen		, "GREEN"	,STR0125 	)//"Não Associado/Conciliado"
oLegenda:Add( bRed		, "RED"	,STR0126 	)//"Associoado/Conciliado"
oLegenda:Activate()

If lTela
	oLegenda:View()
Else
	cRet := oLegenda:Execute()
Endif
oLegenda:DeActivate()
FreeObj(oLegenda)
oLegenda := Nil  
DelClassIntf()
                                                                                                                        
Return cRet

/*/{Protheus.doc} Ta38GIt
Chama a rotina de busca de documento de reserva para realizar associação manual e geraçção de item da fatura.
@author    Enaldo Cardoso Junior
@version   1.00
@since     11/03/2016
/*/
Function Ta38GIt(oView)
oView:GetModel("G6HMASTER"):GetStruct():SetProperty('G6H_FORNEC', MODEL_FIELD_OBRIGAT, .F.)
oView:GetModel("G6HMASTER"):GetStruct():SetProperty('G6H_LOJA'	, MODEL_FIELD_OBRIGAT, .F.)
If ( oView:GetModel("G6HMASTER"):VldData() )
	
	If oView:GetModel("G6HMASTER"):GetValue("G6H_LAYOUT") == "3" //Aereo Manual
		FwMsgRun(,{|| FWExecView(STR0037,"VIEWDEF.TURA038A",MODEL_OPERATION_UPDATE,,{|| .T.}) },,STR0038 )	//"Geração de item da fatura"	//"Aguarde..."
		//Apaga as tabelas temporárias
		TA038ADestroy()
	Else
		MsgInfo(STR0039)	//"É permitido a geração de item da fatura apenas para fatura layout tipo igual à 3-Aéreo Manual."
	EndIf

Else
	FwAlertError(STR0078,STR0054)	//"Operação não premitida enquanto existirem campos não preenchidos (Cabeçalho - G6HMASTER)."//"Atenção"
Endif
oView:GetModel("G6HMASTER"):GetStruct():SetProperty('G6H_FORNEC', MODEL_FIELD_OBRIGAT, .T.)
oView:GetModel("G6HMASTER"):GetStruct():SetProperty('G6H_LOJA'	, MODEL_FIELD_OBRIGAT, .T.)

Return


/*/{Protheus.doc} Ta38aExe
Chamada da função de pesquisa de documento de reserva.
@author    Enaldo Cardoso Junior
@version   1.00
@since     11/03/2016
/*/
Static Function Ta38aExe(cTipo)

Local aMdlTUR038 := Tur038Modelo()
Local oModel	 := aMdlTUR038[1]
Local oModelG6I  := oModel:GetModel("G6IDETAIL")
Local cConcil	 := oModelG6I:GetValue("G6I_CONCIL")
Local lRet 		 := .T.

Default cTipo	:= "D"

	If Empty(cConcil)
	
		If oModelG6I:GetValue("G6I_STATUS") <> '2'
		
			oModel:GetModel("G6IDETAIL"):SetNoInsertLine(.F.)
			oModel:GetModel("G6IDETAIL"):SetNoUpdateLine(.F.)
			oModel:GetModel("G6IDETAIL"):SetNoDeleteLine(.F.)
			
			If ( cTipo == "D" .And. oModelG6I:GetValue("G6I_META") <> "1" ) 	//Pesquisa de Documento de Reserva
				If oModelG6I:GetValue( 'G6I_TPFOP' ) == '0' //Tipo de FOP desconhecida
					FwAlertHelp(STR0130,STR0131,STR0076)//"Item selecionado marcado como Tipo Pagamento 'Desconhecido'"###"Revise os valores informados no item da fatura antes de realizar a associação."###Atenção"
				Else
					FwMsgRun(,{|| FWExecView(STR0040,"VIEWDEF.TURA038A",MODEL_OPERATION_UPDATE,,{|| .T.}) },,STR0041 )	//"Pesquisa de Documentos de Reserva"	//"Pesquisando documentos..."
				EndIf
				
			ElseIf ( cTipo == "M" .And. oModelG6I:GetValue("G6I_META") == "1" ) //Pesquisa de Metas	
				FwMsgRun(,{|| FWExecView(STR0110,"VIEWDEF.TURA038M",MODEL_OPERATION_UPDATE,,{|| .T.}) },,STR0041 )	//"Pesquisa de Metas"	//"Pesquisando documentos..."
				
			EndIf
			
			oModel:GetModel("G6IDETAIL"):SetNoInsertLine(.T.)
			oModel:GetModel("G6IDETAIL"):SetNoUpdateLine(.T.)
			oModel:GetModel("G6IDETAIL"):SetNoDeleteLine(.T.)
				
			oModel:DeActivate()
	  		oModel:Activate()
  		
  		Else
	
  			If !FwIsInCallStack("Ta38GIt")
				Help(,,STR0042,,STR0101,1,0)	//"Tura38Item"	//"Não pode ser associado item cancelado."
				lRet := .F.
			EndIf	
			
  		EndIf
  	
	Else
		
		If !FwIsInCallStack("Ta38GIt")
			Help(,,STR0042,,STR0043,1,0)	//"Tura38Item"	//"O item da fatura selecionado já está associado."
			lRet := .F.
		EndIf	
	
	EndIf

Return lRet


/*/{Protheus.doc} TURA038Per
Função que valida o campo Periodo (G6H_PERIOD) em funcao do campo Periodiciade (G6H_PERCID)
@author Marcelo Cardoso Barbosa
@since 22/07/2015
@version 1.0
@param oModel, objeto, Modelo de dados
@return Lógico Retorna se o conteudo do campo é válido ou não
/*/
Function TURA038PER()

	Local lRetPer  := .T.
	Local cPeriodi := FWFldGet("G6H_PERCID")
	Local cPeriodo := FWFldGet("G6H_PERIOD")

	Do Case

	Case cPeriodi == "1"
		
		If cPeriodo < "1" .or. cPeriodo > "4"
		
			Help( ,, 'Help',, STR0009, 1, 0 ) // Para Periodicidade Semanal (1), informe um Periodo entre 1 e 4
		
			lRetPer := .F.

		EndIf
		   
	Case cPeriodi == "2"

		If cPeriodo < "1" .or. cPeriodo > "3"

			Help( ,, 'Help',, STR0010, 1, 0 ) // Para Periodicidade Decendial (2), informe um Periodo entre 1 e 3

			lRetPer := .F.

		EndIf
	
	Case cPeriodi == "3"
	
		If cPeriodo < "1" .or. cPeriodo > "2"

			Help( ,, 'Help',, STR0011, 1, 0 ) // Para Periodicidade Quinzenal (3), informe um Periodo entre 1 e 2
		
			lRetPer := .F.
		
		EndIf
	
	Case cPeriodi == "4"
	
		If cPeriodo < "1" .or. cPeriodo > "1"

			Help( ,, 'Help',, STR0012, 1, 0 ) // Para Periodicidade Mensal (4), informe um Periodo entre 1 e 1

			lRetPer := .F.

		EndIf

	Case cPeriodi == "5"
	
		If cPeriodo < "1" .or. cPeriodo > "2"

			Help( ,, 'Help',, STR0013, 1, 0 ) // Para Periodicidade Duo Decendial (5), informe um Periodo entre 1 e 2
		
			lRetPer := .F.
		
		EndIf
	
	EndCase
 
Return(lRetPer)

/*/{Protheus.doc} TURA038GPR
Função chamada na Pré-Execução do Layout Mile de IMPORTACAO DE FATURA AEREA PADRAO GOL (TURA038G)  
@author Marcelo Cardoso Barbosa
@since 22/07/2015
@version 1.0
@param Interface, VetorAdicional, Informações Layout, Modelo
@return Objeto Retorna o Model
/*/
Function TURA038GPR(lInterface, aVetor, xAdic, oModelPre)

	Local nStopHere := 0

	nStopHere := 1

Return(oModelPre)

/*/{Protheus.doc} TURA038POS
Função chamada na Pós-Execução do Layout Mile de IMPORTACAO DE FATURA AEREA PADRAO 
@author Marcelo Cardoso Barbosa
@since 07/08/2015
@version 1.0
@param Interface, VetorAdicional, Informações Layout, Modelo
@return Sem retorno
/*/
Function TURA038POS(lInterface, aVetor, xAdic, oModel)

	Local oModelG6H  := oModel:GetModel( 'G6HMASTER' )
	Local oModelG6I  := oModel:GetModel( 'G6IDETAIL' )
	Local nValTot    := oModelG6H:GetValue( 'G6H_VALOR' )
	Local nI         := 0
	Local nValItem   := 0
	Local aSaveLines := FWSaveRows() 
	Local cOldArea   := Alias()
	Local aOldArea   := GetArea()
	Local aG4SArea   := G4S->(GetArea())
	Local cG6HForn   := oModelG6H:GetValue('G6H_FORNEC')
	Local cG6HLoja   := oModelG6H:GetValue('G6H_LOJA')
	Local cReport    := " "
	Local lErroMile  := .F.
	Local nCred		 :=0
	Local nDeb		 :=0
			
	lErroMile := oMileImport:Error()
	
	If !lErroMile
		
		For nI := 1 To oModelG6I:Length()
			
			oModelG6I:GoLine( nI )
			
			TURA038CC(oModelG6I)			
			
			If oModelG6I:GetValue('G6I_TIPOIT') $ '3|5' //REEMBOLSO/ACM
												
				If oModelG6I:GetValue('G6I_TPOPER') == '2'  //1-DEB/2-CRED
					nValItem -= oModelG6I:GetValue('G6I_VLRLIQ')
					nCred+=(oModelG6I:GetValue('G6I_VLRLIQ')*-1)
				Else
					nValItem += oModelG6I:GetValue('G6I_VLRLIQ')
					nDeb+=oModelG6I:GetValue('G6I_VLRLIQ')					
				EndIf
								
			Else 
				
				If oModelG6I:GetValue('G6I_TPOPER') == '2'  //1-DEB/2-CRED
					nValItem += oModelG6I:GetValue('G6I_VLRLIQ')
					nCred+=(oModelG6I:GetValue('G6I_VLRLIQ')*-1)
				Else
					nValItem -= oModelG6I:GetValue('G6I_VLRLIQ')
					nDeb+=oModelG6I:GetValue('G6I_VLRLIQ')
				EndIf
			EndIf
			
			If MV_PAR09 == 2
				Tura038Ex(oModelG6I)
			EndIf
			
			If MV_PAR10 == 2				
				Tur38ExIAT( oModelG6I, STRTOKARR(MV_PAR11,'|') )
			EndIf
			
		Next
		
		nValItem := nCred + nDeb
		
		DBSelectArea("G4S")
		DBSetOrder(1)
		If DBSeek(xFilial("G4S") + cG6HForn +	cG6HLoja)
		
			cReport := G4S->G4S_REPORT 
		
		EndIf 
		
		If !IsInCallStack("FWMILEIMPORT")
		
			Help( ,, 'Help',, STR0025, 1, 0 ) // A soma dos valores líquidos da fatura, subtraindo-se os reembolsos, não é igual ao Valor Total informado no cabeçalho da Fatura.
		
		Else
			
			RecLock("G6H", .F.)
			
			G6H->G6H_VALOR  := nValItem
			G6H->G6H_ARQUIV := cTURA038Fl 
			G6H->G6H_REPORT := IIf(cReport $ " 2", "2", "1") 
			
			MSUnLock() 	
		
		EndIf
	
		FWRestRows( aSaveLines )

	EndIf

	DBSelectArea("G4S")
	RestArea(aG4SArea)

	DBSelectArea(cOldArea)
	RestArea(aOldArea)
	
Return


/*/{Protheus.doc} TURA038GTR
Função chamada na Pré-Execução do Layout Mile de IMPORTACAO DE FATURA AEREA PADRAO GOL (TURA038G)  
@author Marcelo Cardoso Barbosa
@since 22/07/2015
@version 1.0
@param Interface, VetorAdicional, Informações Layout, Modelo
@return Objeto Retorna o Model
/*/
Function TURA038GTR(lInterface, aVetor, xAdic, oModelTra)

	Local nStopHere := 0

	nStopHere := 1

Return(oModelTra)


/*/{Protheus.doc} TURA038GVL
Função chamada na Pré-Execução do Layout Mile de IMPORTACAO DE FATURA AEREA PADRAO GOL (TURA038G)  
@author Marcelo Cardoso Barbosa
@since 22/07/2015
@version 1.0
@param Interface, VetorAdicional, Informações Layout, Modelo
@return Lógico Retorna se a Unidade de Informacao é válida ou não.
/*/
Function TURA038GVL(lInterface, aVetor, xAdic, oModelVal)

	Local nStopHere := 0

	nStopHere := 1

Return(oModelVal)


/*/{Protheus.doc} TURA038NUM
Função chamada pela interface Mile para obtenção do número da Fatura  
@author Marcelo Cardoso Barbosa
@since 04/08/2015
@version 1.0
@param Interface, VetorAdicional, Informações Layout, Modelo
@return Lógico Retorna se a Unidade de Informacao é válida ou não.
/*/
Function TURA038NUM()

	Local cNumFat := GetSXENum("G6H", "G6H_FATURA")
	
	ConfirmSX8()
	

Return(cNumFat)


/*/{Protheus.doc} TURA038EMI
Função chamada para ler informação de Emissão do Item da Fatura e lança-la no Cabeçalho  
@author Marcelo Cardoso Barbosa
@since 03/08/2015
@version 1.0
/*/
Function TURA038EMI(xDtEmis)

	Local dDtEmis   := dDataBase 
	Local dDtVencto := dDataBase
	Local nStopHere := 0
	Local lRetEmi   := .F.
	Local lRetVnc   := .F.
	Local oModel    := FwModelActive()
	Local oModelG6H := oModel:GetModel( 'G6HMASTER' )
	
	If !Empty(xDtEmis)
	
		dDtEmis := CtoD(SubStr(xDtEmis, 01, 02) + '/' + SubStr(xDtEmis, 03, 02) + '/20' + SubStr(xDtEmis, 05, 02))

	EndIf
	
	dDtVencto := dDtEmis + 13
	
	If dDtVencto <= dDataBase
		
		dDtVencto := dDataBase + 1
	
	EndIf
	
	lRetEmi   := oModelG6H:SetValue( 'G6H_EMISSA', dDtEmis )
	lRetVnc   := oModelG6H:SetValue( 'G6H_VENCTO', dDtVencto )
		
Return dDtEmis


/*/{Protheus.doc} TURA038IMP
Função chamada para preparar a a Importacao de faturas pelo Layout Mile de IMPORTACAO DE FATURA AEREA  
@author Marcelo Cardoso Barbosa
@since 24/07/2015
@version 1.0
/*/

Function TURA038IMP(lAutom,aConfig)

	Local   lProsseg    := .T.
	Local   aDirect     := {}
	Local   cDrive      := ""
	Local   cDir        := ""
	Local   cNome       := ""
	Local   cExt        := ""
	Local   nOk         := 0
	Local   nErro       := 0
	Local   cPath       := ""
	Local   nArq        := 0
	Local   cOldArea    := Alias()
	Local   aOldArea    := GetArea()	
	Local 	aG6HArea 	:= G6H->(GetArea())

	Private oMileImport := FWMile():New(.T.)
	Private cTURA038Fl  := ""
	Private lTURA038OK  := .T.
	Private nTipoImp    := 0 
	Private cFornec     := ""
	Private cLoja       := ""
	Default lAutom		:= .F.
	Default aConfig		:= {} 	
	CONOUT("TURA038IMP THREAD " + AllTrim(Str(ThreadID())))

	RestArea(aOldArea)

	If Iif( !lAutom, Pergunte("TURA038IMP", .T.), .T.) 
		
		If lAutom
			MV_PAR01 := aConfig[1]
			MV_PAR02 := 1 
			MV_PAR03 := aConfig[2]+aConfig[3]
			//MV_PAR04 := 
			//MV_PAR05 := 
		EndIf

		nTipoImp   := MV_PAR02
		cFornec    := MV_PAR04
		cLoja      := MV_PAR05
		
		DBSelectArea("SA2")
		DBSetOrder(1)
		If !DBSeek(xFilial("SA2") + cFornec + cLoja)
		
			Help( ,, 'Help',, STR0028, 1, 0 ) // Codigo + Loja de Fornecedor inexistente. 
			lProsseg  := .F.
		
		EndIf
		
		If MV_PAR02 == 1 // Arquivo

			SplitPath( MV_PAR03, @cDrive, @cDir, @cNome, @cExt )
		
			If File(AllTrim(MV_PAR03))
	
				AAdd(aDirect, {cNome + cExt, 100, dDataBase, Time(), Space(1)})
            	    		
				cPath := cDrive + cDir
	
			Else
	
				Help( ,, 'Help',, STR0017, 1, 0 ) // Arquivo inexistente
		
				lProsseg  := .F.
	
			EndIf
	
		Else
	
			If !ExistDir(AllTrim(MV_PAR03))
		
				Help( ,, 'Help',, STR0018, 1, 0 ) // Diretório de importação inexistente
		
				lProsseg  := .F.
		
			Else
	
				cPath   := Upper(AllTrim(MV_PAR03))
		
				aDirect := Directory(cPath + "*.")
		
				If Len(aDirect) < 1
		
					Help( ,, 'Help',, STR0019, 1, 0 ) // Nenhum arquivo disponível no diretório selecionado
		
					lProsseg  := .F.
		
				EndIf
	
			EndIf

		EndIf
		
		If MV_PAR01 == 2 // Aéreo Localizador (Gol)
		
			If !ExistBlock("TURA038G")
			
				Help( ,, 'Help',, STR0027, 1, 0 ) // "O fonte TURA038G deve estar compilado no ambiente corrente de modo a permitir a importação de Layouts padrão Aéreo Localizador." 
			
				lProsseg  := .F.
			
			EndIf
		
		EndIf
		If MV_PAR10 == 2 .And. EMPTY(MV_PAR11)
			FwAlertHelp(STR0117,STR0118,'MV_PAR11')//'Não foi informado nenhum código IATA'##'Favor informar algum código no campo "Quais IATAS?" ou altere a opção do campo "Filtrar IATA?"'
			lProsseg  := .F.
		Endif
		
		If lProsseg

			For nArq := 1 To Len(aDirect)

				lProsseg := .T.
				If !Empty(aDirect[nArq][1]) .And. aDirect[nArq][1] <> NIL
					DBSelectArea("G6H")
					DBSetOrder(5) // G6H_FILIAL + G6H_ARQUIV
					If !Empty(AllTrim(aDirect[nArq][1])) .And. DBSeek(xFilial("G6H") + aDirect[nArq][1])
						Help( , , 'TURA038IMP', , I18N(STR0026, {G6H->G6H_FATURA}) + UPPER(aDirect[nArq][1]), 1, 0) // Não é possível importar o arquivo, pois já existe uma fatura gravada a partir de um arquivo com este nome: 
						lProsseg := .F.
					EndIf
					
					DBSelectArea("G6H")
					RestArea(aG6HArea) 
				EndIf

				If lProsseg

					If MV_PAR01 == 1 // 1-BSP		
					
						cTURA038Fl := aDirect[nArq][1]
			
						oMileImport := FWMILE():New()
				
						oMileImport:SetOperation("1")
				
						oMileImport:SetLayout("TURA038B")
				
						oMileImport:SetTXTFile(cPath + aDirect[nArq][1])
				
						If oMileImport:Activate()
				
							//oMileImport:Import()
							FwMsgRun(,{|| oMileImport:Import()},,STR0113)//"Aguarde... Realizando importação."
					
							If oMileImport:Error()
			
								nErro += 1
								
						
							Else
						
								nOk += 1
						
							EndIf
					
							oMileImport:Deactivate()
							Ta038Refsh()
		
						Else
				
							Help( ,, 'Help',, STR0020, 1, 0 ) // Falha ao importar o arquivo
				
						EndIf
			
					ElseIf MV_PAR01 == 2 // Aero Localizador
					
						U_TURA038G(aDirect[nArq][1], cPath)
						
					ElseIf MV_PAR01 == 3 // BSP - Avianca	
					
						cTURA038Fl := aDirect[nArq][1]
			
						oMileImport := FWMILE():New()
				
						oMileImport:SetOperation("1")
				
						oMileImport:SetLayout("TURA038H")
				
						oMileImport:SetTXTFile(cPath + aDirect[nArq][1])
				
						If oMileImport:Activate()
				
							//oMileImport:Import()
							FwMsgRun(,{|| oMileImport:Import()},,STR0113)//"Aguarde... Realizando importação."
					
							If oMileImport:Error()		
								nErro += 1					
							Else					
								nOk += 1
							EndIf
					
							oMileImport:Deactivate()
							Ta038Refsh()
		
						Else
				
							Help( ,, 'Help',, STR0020, 1, 0 ) // Falha ao importar o arquivo
				
						EndIf
						
					ElseIf MV_PAR01 == 4 // BSP - TAM	
					
						cTURA038Fl := aDirect[nArq][1]
			
						oMileImport := FWMILE():New()
				
						oMileImport:SetOperation("1")
				
						oMileImport:SetLayout("TURA038I")
				
						oMileImport:SetTXTFile(cPath + aDirect[nArq][1])
				
						If oMileImport:Activate()
				
							//oMileImport:Import()
							FwMsgRun(,{|| oMileImport:Import()},,STR0113)//"Aguarde... Realizando importação."
					
							If oMileImport:Error()		
								nErro += 1					
							Else					
								nOk += 1
							EndIf
					
							oMileImport:Deactivate()
							Ta038Refsh()
		
		
						Else
				
							Help( ,, 'Help',, STR0020, 1, 0 ) // Falha ao importar o arquivo
				
						EndIf	
						
					EndIf
				EndIf
			Next
			
			If nErro > 0
			 	If !lAutom
					Help( ,, 'Help',, STR0021 + AllTrim(Str(nErro)), 1, 0 ) // Número de arquivos nao importados:
				EndIf
			EndIf

			If nOk > 0 .and. lTURA038OK
				If !lAutom
					Help( ,, 'Help',, STR0022 + AllTrim(Str(nOk)), 1, 0 ) // Número de arquivos nao importados:
				EndIf
			EndIf

		EndIf

	EndIf

	DBSelectArea(cOldArea)
	RestArea(aOldArea)

Return(nErro==0)

/*/{Protheus.doc} Tura038DR
Realiza a busca dos documentos de reserva.
@author Enaldo Cardoso Junior
@since 08/02/2015
@version 1.0
/*/
Function Tura038DR()

Local lRet := .T.

Return

/*/{Protheus.doc} Tura038Efe
Realiza a efetivação.
@author Enaldo Cardoso Junior
@since 15/03/2016
@version 1.0
/*/
Function Tura038Efe()

Local cFatura 	:= G6H->G6H_FATURA
Local cAliasG6I := GetNextAlias()
Local cMsg		:= ""
Local cMsg2		:= ""

Local lRet	 	:= .T.

If SoftLock("G6H")

	BeginSql Alias cAliasG6I

		SELECT 
			G6I_FILIAL,
			G6I_CONCIL,
			G6I_SITUAC,
			G6I_NUMCIA,
			G6I_FATURA,
			G6I_ITEM,
			G6I_META
		FROM 
			%Table:G6H% G6H
		INNER JOIN 
			%Table:G6I% G6I
		ON 
			G6I.G6I_FILIAL = G6H.G6H_FILIAL
			AND G6I.G6I_FATURA = G6H.G6H_FATURA
			AND G6I.G6I_STATUS <>  '2' 
			AND G6I.%NotDel%
		WHERE 
			G6H_FATURA = %Exp:cFatura% 
			AND G6H.%NotDel%
	
	EndSql
		
	While (cAliasG6I)->(!Eof()) .And. lRet
	
		If (cAliasG6I)->G6I_SITUAC <> '3'
			Help(,,'TA038EFET',,I18N( STR0061, { (cAliasG6I)->G6I_CONCIL } ), 1, 0 ) //"Não será possível efetivar a fatura, a conciliação #1[Num Conciliacao]# possui itens pendentes de aprovação."
			lRet := .F.
		EndIf
		
		If lRet .And. Empty((cAliasG6I)->G6I_NUMCIA)
			Help(,,STR0054,,STR0070,1,0)	//"Associações não realizadas,"Por favor preencha o campo num cia (G6I_NUMCIA) dos itens da fatura"
			lRet := .F.
		EndIf
						
		//Verifica se é item de conciliação de meta. 
		If ( lRet .And. (cAliasG6I)->G6I_META == "1" )	
		
			G6M->(DbSetOrder(2)) //G6M_FILCON+G6M_FATMET+G6M_ITFAT+G6M_CONCIL
			
			If ( !G6M->(DbSeek( (cAliasG6I)->(G6I_FILIAL+G6I_FATURA+G6I_ITEM+G6I_CONCIL)) ) )
				
				lRet := .f.
				
				cMsg := STR0114 + Alltrim( (cAliasG6I)->G6I_FATURA + "/" + (cAliasG6I)->G6I_ITEM )//"O item da fatura " 
				cMsg += STR0115	//" está designado como meta, mas não está conciliado."
				
				cMsg2 := STR0116	//"Verifique este item na opção de Associação Manual da rotina de Fatura Aérea." 
				
				FwAlertHelp(cMsg,cMsg2)
				
			EndIf
					
		EndIf
				
		(cAliasG6I)->(DbSkip())
		
	EndDo
		
	(cAliasG6I)->(DbCloseArea())
		
	If lRet
	
		If Empty(G6H->G6H_SERIE) .Or. Empty(G6H->G6H_CONDPG)
			MsgInfo(STR0068)	//"Efetivação não permitida, por favor preencher os campos serie (G6H_SERIE) e condição de pagamento (G6H_CONDPG) da fatura."
			lRet := .F.
		EndIf
	
	EndIf

	If lRet == .F.
		MsgInfo( STR0062 ) //"Efetivação não permitida. Por favor verifica item pendente da fatura."
	Else
		TuraEfetiv( "1", "2" )	//"Gerar","Aéreo"
	EndIf
	
	G6H->(MsUnlockAll())
	
EndIf	

Return lRet

/*/{Protheus.doc} Tura038DEf()
Desfaz a efetivação.
@author Enaldo Cardoso Junior
@since 04/04/2016
@version 1.0
/*/
Function Tura038DEf()

Local lRet := .F.

	If G6H->G6H_EFETIV == "2"	//Não Conciliada
		MsgInfo( STR0063 ) //"Não permitido desfazer a efetivação de faturas que não foram efetivadas."
		lRet := .F.
	Else
		If SoftLock("G6H")
			TuraEfetiv( "2", "2" )	//"Estornar","Aéreo"
			lRet := .T.
			G6H->(MsUnlockAll())
		EndIf
	EndIf

Return lRet

/*/{Protheus.doc} Tura038Asso
Confirma a geração da associação automatica.
@author Enaldo Cardoso Junior
@since 08/02/2015
@version 1.0
/*/

Function Tu038Asso( lAuto, aItemG6I )
	
	Local lRet     := .T.
	Local cFatura  := ""
	Local nTotConc := 0
	Local cDirFile := GetMv('MV_DIRFTF', , 'C:\TOTVS\') + 'Log\'
	Local cArqLog  := "Associacao" + FwTimeStamp() + '.log'
	Local nLogId   := 0
	
	DEFAULT aItemG6I	:= {}
	DEFAULT lAuto	:= .F.
	
	_cT38Msg := ""
	
	If SoftLock("G6H")

		DbSelectArea("G6H")
		DbSetOrder(1)	//G6H_FILIAL+G6H_FATURA
		
		If G6H->(DbSeek(xFilial("G6H")+G6H->G6H_FATURA))
			cFatura := G6H->G6H_FATURA	
		Endif
	
		DbSelectArea("G6I")
		DbSetOrder(1)	//G6I_FILIAL+G6I_FATURA+G6I_ITEM
		
		If G6I->(DbSeek(xFilial("G6I")+cFatura))
	
			While G6I->(!Eof()) .And. G6I->G6I_FATURA == cFatura
			
				If Empty(G6I->G6I_NUMCIA)
					Help(,,STR0054,,STR0070,1,0)	//"Associações não realizadas,"Por favor preencha o campo num cia (G6I_NUMCIA) dos itens da fatura"
					lRet := .F.
					Exit
				EndIf
						
			G6I->(DbSkip())
			EndDo
		
		EndIf
		
		lRet := T38VlParAc()		
		
		If lRet
	
			If lAuto .Or. ApMsgYesNo( STR0064 + G6H->G6H_FATURA+" ?"  ) //"Confirma a geração da associação automatica da fatura "
	
				FwMakeDir( cDirFile )
				nLogId   := FCreate( cDirFile + cArqLog)
	
				FwMsgRun(,{|oSelf| lRet := T38AutAss( @nTotConc, aItemG6I, oSelf )},,STR0030)	//"Aguarde, gerando associações..."
	
				If lRet .And. nTotConc > 0
	
					FwMsgRun(,{|oSelf| lRet := T38AutAcr( G6H->G6H_FATURA, aItemG6I, oSelf ) },,STR0080) //"Aguarde, gerando acertos automáticos..."
					If lRet
						FwMsgRun(,{|| lRet := T38AtuSt(cFatura) },,STR0128)	//"Atualizando status"
					Endif
	
				EndIf				
	
				MsUnlockAll()
				
				If lRet
					If !IsBlind()
						If nTotConc == 0
							FwAlertWarning( STR0096 ,STR0029) //"Não foram encontrados registros de venda. Verifique o fornecedor de reporte e o código dos bilhetes/localizadores."###"Associação Automática"
						Else
							FwAlertSuccess( i18N( STR0092,{ nTotConc } ),STR0029)//"Processo finalizado com sucesso, foram incluida(s)/alterada(s) #1[ num. conciliações ]# conciliação(ões)."###"Associação Automática"
						EndIf
					EndIf
				EndIf
	
				//Log de Erros 
				FWrite(nLogId, _cT38Msg, Len(_cT38Msg)) 
				FClose(nLogId)
				
				If !Empty(_cT38Msg) .And. FwAlertYesNo(STR0143, STR0054) 			// "Processo finalizado, mas ocorreram falhas. Deseja ver o LOG de envio de associação automática?" 		"Atenção"			
					ShellExecute('Open', cDirFile + cArqLog, '', GetTempPath(), 1)
				EndIf  
	
			EndIf		
		
		EndIf
		
		G6H->(MsUnlockAll())
		
	EndIf
	
Return lRet


/*/{Protheus.doc} TURA038VLE
Inicializador do Model validando a operação de exclusão
@author Marcelo Cardoso Barbosa
@since 06/08/2015
@version 1.0
/*/
Function TURA038VLE(oModel)
Local nOperation := oModel:GetOperation()
Local lRet       := .T.
Local cOldArea   := Alias()
Local aOldArea   := GetArea()
Local aG6IArea   := G6I->(GetArea())
Local lConcil    := .F.
Local cAlias     := ""
Local cFatura    := ""
Local cFornece   := ""
Local cLoja      := ""

	//Exclusão
	If  lRet .and. (nOperation == MODEL_OPERATION_DELETE ) 
	
		DBSelectArea("G6I")
		DBSetOrder(1)
		If DBSeek(xFilial("G6I") + G6H->G6H_FATURA)
			
			While !EOF() .and. G6I->G6I_FILIAL + G6I->G6I_FATURA == G6H->G6H_FILIAL + G6H->G6H_FATURA 
		
				If G6I->G6I_SITUAC == "3"
				
					lRet := .F.
					Help( ,, 'Help',, STR0024, 1, 0 )		//Esta fatura não pode ser excluida, pois já está aprovada. Efetue a rotina de desaprovação antes de excluir a fatura.
					
					Exit
								
				EndIf

				If !lConcil
					If !Empty(G6I->G6I_CONCIL)
						lConcil := .T.
					EndIf
				EndIf
				
				If lConcil
					lRet := .F.
					Help( ,,STR0054,,STR0067, 1, 0 )  //"Atenção"###
					Exit			
				EndIf
				
				DBSelectArea("G6I")
				DBSkip() 
			
			End
		
		EndIf
		
		//Não permitir deleção caso tenha pagamento antecipado gravado
		If lRet
			cFatura    := G6H->G6H_FATURA
			cFornece   := G6H->G6H_FORNEC
			cLoja      := G6H->G6H_LOJA
		
			cAlias := GetNextAlias()

			BeginSql Alias cAlias
				SELECT Count(*) NREGS
					FROM %Table:G8X% G8X
					WHERE G8X_FILIAL    = %xFilial:G8X%
						AND G8X_FATURA  = %Exp:cFatura%
						AND G8X_FORNEC  = %Exp:cFornece%
						AND G8X_LOJA    = %Exp:cLoja%
						AND G8X_TIPOFA  = '1'
						AND %notDel%
			EndSql
			
			If (cAlias)->NREGS  > 0
				TurHelp(STR0145, STR0146, "TURA038VLE") //"Não é possível excluir fatura com Antecipação gerada."###"Exclua a Antecipação antes de excluir a fatura."
				lRet := .F.
			EndIf
			(cAlias)->( dbCloseArea() )
		
		EndIf
	EndIf

	If lRet .And. nOperation == MODEL_OPERATION_UPDATE
		If G6H->G6H_EFETIV = "1" .And. !FwIsInCallStack("TA039DEfe")
			Help(,,STR0054,,STR0066,1,0)  //"Atenção"###"Fatura já efetivada, alteração não permitida."
			lRet := .F.
		EndIf	
	EndIf
	
	If lRet .And. nOperation == MODEL_OPERATION_DELETE
		If G6H->G6H_EFETIV = "1" .And. !FwIsInCallStack("TA039DEfe")
			Help(,,STR0054,,STR0066,1,0) //"Atenção"###"Fatura já efetivada, alteração não permitida."
			lRet := .F.
		EndIf		
	EndIf

DBSelectArea("G6I")
RestArea(aG6IArea) 

If !Empty(cOldArea)
	DBSelectArea(cOldArea)
	RestARea(aOldArea)
EndIf

Return lRet


/*/{Protheus.doc} TURA038VLV
Inicializador do Model validando o valor total da Fatura
@author Marcelo Cardoso Barbosa
@since 06/08/2015
@version 1.0
/*/
Function TURA038VLV(oModel)

Local nOperation := oModel:GetOperation()
Local lRet		 := .T.
Local cOldArea := Alias()
Local aOldArea := GetArea()
Local aG6IArea := G6I->(GetArea()) 

//Exclusão
If  lRet .and. (nOperation == MODEL_OPERATION_DELETE ) .AND. __nOper == 0

	DBSelectArea("G6I")
	DBSetOrder(1)
	If DBSeek(xFilial("G6I") + G6H->G6H_FATURA)
		
		While !EOF() .and. G6I->G6I_FILIAL + G6I->G6I_FATURA == G6H->G6H_FILIAL + G6H->G6H_FATURA
	
			If G6I->G6I_SITUAC == "3"
			
				lRet := .F.
				Help( ,, 'Help',, STR0024, 1, 0 )	//Esta fatura não pode ser excluida, pois já está aprovada. Efetue a rotina de desaprovação antes de excluir a fatura.
				
				Exit
							
			EndIf
			
			DBSelectArea("G6I")
			DBSkip() 
		
		End
		
	EndIf
 
EndIf

DBSelectArea("G6I")
RestArea(aG6IArea) 

DBSelectArea(cOldArea)
RestArea(aOldArea)

Return lRet

/*/{Protheus.doc} TURA038VLA
Executa a validações na importação da Fatura Aérea
@author Marcelo Cardoso Barbosa
@since 10/08/2015
@version 1.0
/*/
Function TURA038VLA(lInterface, aVetor, xAdic, oModel)

Local lRet		 := .T.
Local cOldArea := Alias()
Local aOldArea := GetArea()
Local aG6HArea := G6H->(GetArea())

If ctura038Fl <> NIL
 
	DBSelectArea("G6H")
	DBSetOrder(5) // G6H_FILIAL + G6H_ARQUIV
	If DBSeek(xFilial("G6H") + ctura038Fl ) .and. !Empty(AllTrim(ctura038Fl))
	
		Help( ,, 'Help',, STR0026 + UPPER(ctura038Fl) , 1, 0 ) // Não é possível importar o arquivo, pois já existe uma fatura gravada a partir de um arquivo com este nome: 
	
		lRet       := .F.
		lTURA038OK := .F.
		RollBackSX8()
		
	EndIf
	
	DBSelectArea("G6H")
	RestArea(aG6HArea) 

	DBSelectArea(cOldArea)
	RestArea(aOldArea)

EndIf

Return lRet

/*/{Protheus.doc} Ta038Refsh
Atualiza o Browse.
@author Enaldo Cardoso Junior
@since 11/04/2015
@version 1.0
/*/
Function Ta038Refsh()
	If ValType(oBrowse) == "O"
		oBrowse:Refresh()
	EndIf
Return

/*/{Protheus.doc} Tr38VldSerie
Validação do campo G6H_SERIE.
@author Enaldo Cardoso Junior
@since 25/04/2016
@version 1.0
/*/
Function Tr38VldSerie()

Local lRet := .T.

DbSelectArea("SX5")
DbSetOrder(1)	//X5_FILIAL+X5_TABELA+X5_CHAVE

If SX5->(!DbSeek(xFilial("SX5")+"01"+M->G6H_SERIE))
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} TURA038MOE
Função que retorna o código correto da moeda para arquivo BSP
@author Enaldo Cardoso Junior
@since 05/05/2016
@version 1.0
/*/
Function TURA038MOE(xA)

Local cMoeda 	:= ""
Local aArea 	:= GetArea()
Local aAreaG5T	:= G5T->( GetArea() )

	DbSelectArea("G5T")
	DbSetOrder(4)
	
	If G5T->(DbSeek(xFilial("G5T")+xA))
		cMoeda := G5T->G5T_CODIGO
	EndIf
	
RestArea(aAreaG5T)
RestArea(aArea)
	
Return cMoeda

/*/{Protheus.doc} TA038ClearCpo()
Função limpa os campos na troca do tipo do item.
@type function
@author Inovação;
@since 21/06/2016
@version 1.0
/*/
Function TA038ClearCpo()

	Local oModel		:= FwModelActive()
	Local oItensGI6	:= oModel:GetModel("G6IDETAIL")
	Local cTipoIt		:= oItensGI6:GetValue('G6I_TIPOIT')

	oItensGI6:ClearField("G6I_TARIFA")
	oItensGI6:ClearField("G6I_CODTAX")
	oItensGI6:ClearField("G6I_TAXAS")
	oItensGI6:ClearField("G6I_TAXADU")
	oItensGI6:ClearField("G6I_PERCOM")
	oItensGI6:ClearField("G6I_VLRCOM")
	oItensGI6:ClearField("G6I_VLRINC")
	oItensGI6:ClearField("G6I_VLRLIQ")
	
Return(cTipoIt)



/*/{Protheus.doc} TA038TpOper()
Função para obter o tipo de operação.
@type function
@author Enaldo Cardoso Junior
@since 27/05/2016
@version 1.0
/*/
Function TA038TpOper()

	Local nVlrLiq 	:= 0
	Local cTipo	  	:= ""
	Local oModel		:= FwModelActive()
	Local oItensGI6	:= oModel:GetModel("G6IDETAIL")
	Local cTipoIt		:= oItensGI6:GetValue('G6I_TIPOIT')
	Local cTpFOP		:= FwFldGet("G6I_TPFOP")

	If cTpFOP == '1'	
		nVlrLiq := + FwFldGet("G6I_TARIFA") + FwFldGet("G6I_TAXAS") - FwFldGet("G6I_TXREE") - FwFldGet("G6I_VLRCOM") - FwFldGet("G6I_VLRINC")	
	Else
		nVlrLiq := - FwFldGet("G6I_TAXADU") - FwFldGet("G6I_VLRCOM") - FwFldGet("G6I_VLRINC") + FwFldGet("G6I_TXCCDU")
	EndIf
		
	If nVlrLiq >= 0
		If cTipoIt	$ "3|5" //REEMBOLSO/ACM	
			cTipo := "2" //Crédito
		Else 
			cTipo := "1" //Débito
		EndIf	
	Else
		If cTipoIt	$ "3|5" //REEMBOLSO/ACM	
			cTipo := "1" //Débito
		Else 			
			cTipo := "2" //Crédito
		EndIf	
		
	EndIf

Return cTipo

//------------------------------------------------------------------------------
/*/{Protheus.doc} TURA38PreVl
Realiza pré validações na linha do Grid. 

@sample     TURA38PreVl(oMdl, nLine, cAcao, cCampo)
@param      [oMdl],objeto,Modelo de Dados a ser utilizado para a gravação dos dados.
@param      [nLine],numerico,Linha que está sendo editada.
@param      [cAcao],caractere,Eventos executados: DELETE;UNDELETE;CANSETVALUE,SETVALUE,ETC.
@param      [cCampo],caractere,Nome do campo sendo editado.
@Return     logico    Resultado da Valição 
@version    P12

/*/
//------------------------------------------------------------------------------
Static Function TURA38PreVl(oModel, nLinha, cAcao, cCampo)

Local lRet := .T.

	If cAcao == "CANSETVALUE" .AND. !Empty(oModel:GetValue("G6I_CONCIL"))
		lRet := .F.
	ElseIf cAcao == "DELETE" .AND. !Empty(oModel:GetValue("G6I_CONCIL"))
		lRet := .F.
		Help(,,STR0076,,STR0077,1,0)	//"Atenção","Item associado, deleção não permitida."
	EndIf

Return( lRet )




/*/{Protheus.doc} TA038TpFOP()
Função para obter o tipo de FOP.
@type function
@author Osmar Cioni
@since 27/07/2016
@version 1.0
/*/
Function TA038TpFOP()

	Local cTipoFop 	:= "0"
	Local oModel		:= FwModelActive()
	Local oItensGI6	:= oModel:GetModel("G6IDETAIL")

	If ( - FwFldGet("G6I_TAXADU") - FwFldGet("G6I_VLRCOM") - FwFldGet("G6I_VLRINC") + FwFldGet("G6I_TXCCDU")) == FwFldGet("G6I_VLRLIQ") .Or.;
		( - FwFldGet("G6I_TAXADU") - FwFldGet("G6I_VLRCOM") - FwFldGet("G6I_VLRINC") + FwFldGet("G6I_TXCCDU")) == FwFldGet("G6I_VLRLIQ") *-1
		
		cTipoFop := "2" //Cartão
		
	ElseIf ( + FwFldGet("G6I_TARIFA") + FwFldGet("G6I_TAXAS") - FwFldGet("G6I_TXREE") - FwFldGet("G6I_VLRCOM") - FwFldGet("G6I_VLRINC") ) == FwFldGet("G6I_VLRLIQ") .Or.;
			( + FwFldGet("G6I_TARIFA") + FwFldGet("G6I_TAXAS") - FwFldGet("G6I_TXREE") - FwFldGet("G6I_VLRCOM") - FwFldGet("G6I_VLRINC") ) == FwFldGet("G6I_VLRLIQ") *-1
		
		cTipoFop := "1" //Intermediação
	
	Else		
		
		cTipoFop := "0" //Desconhecida
	
	EndIf		
	
Return cTipoFop


/*/{Protheus.doc} T38VlParAc()
Função para validar os parâmetros utilizados na geração de acertos.
@type function
@author Anderson Toledo
@since 13/08/2016
@version 1.0
/*/
Static Function T38VlParAc()
	Local lRet 	:= .T.
	Local cError	:= STR0081 + CRLF //"Solicite ao administrador do sistema o verificar os itens abaixo: " 

	lRet := T38VldPrm( 'MV_TURACDU', 'C11', @cError )
	
	lRet := T38VldPrm( 'MV_TURACCM', 'F01', @cError ) .And. lRet
	
	lRet := T38VldPrm( 'MV_TURACIN', 'F02', @cError ) .And. lRet
	
	lRet := T38VldPrm( 'MV_TURACTF', 'F03', @cError ) .And. lRet

	If Empty( SuperGetMV( 'MV_TURACTX' ) )
		cError += i18N( STR0082, { 'MV_TURACTX' } )  + CRLF //"Parâmetro '#1[ Parametro ]#': O parâmetro não está configurado."
		lRet := .F.
	Else
		G3A->( dbSetOrder(1) )
		If !G3A->( dbSeek( xFilial('G3A') + SuperGetMV( 'MV_TURACTX' ) ) )
			cError += i18N( STR0083, { 'MV_TURACTX', SuperGetMV( 'MV_TURACTX' ) } )  + CRLF //"Parâmetro '#1[ Parametro ]#': O código de taxa '#2[ código taxa ]#' não existe."	
			lRet := .F.
		EndIf	
	EndIf
	
	If !lRet
		Help(,,STR0076,,cError,1,0)	
	EndIf
	
Return lRet


/*/{Protheus.doc} T38VldPrm()
Função para validar os campos do acordo utilizado na geração de acertos.
@type function
@author Anderson Toledo
@since 13/08/2016
@version 1.0
/*/
Function T38VldPrm( cParam, cClass, cError )
	Local cQuery 	:= ''
	Local cRev		:= ''
	Local lRet		:= .T.
	Local cVlrParam := ''
	Local cTable	:= ''
	Local cBlql		:= ''
	Local cAcordo	:= ''
	Local cRevisao	:= ''
	Local cTpFee	:= ''
	Local cForApl	:= ''
	Local cTpVal	:= ''
	Local cDtIni 	:= ''
	Local cDtFim 	:= ''
	Local cTpRegApl := ''

	
	If SubStr(cClass,1,1) == 'F' //Acordos de fornecedor
		cTable	:= 'G4W'
		cAcordo	:= 'G4W_CODACO'
		cRevisao:= 'G4W_CODREV'
		cBlql	:= 'G4W_MSBLQL'
		cTpFee	:= 'G4W_CLASSI'
		cForApl := 'G4W_FORAPL'
		cTpVal	:= 'G4W_TPVAL'
		cTpCob	:= 'G4W_DESCFT'
		cDtIni 	:= 'G4W_VIGINI'
		cDtFim 	:= 'G4W_VIGFIM'
		cTpRegApl := '2'
	Else //Acordor de cliente
		cTable	:= 'G5V'
		cAcordo	:= 'G5V_CODACO'
		cRevisao:= 'G5V_CODREV'
		cBlql	:= 'G5V_MSBLQL'
		cTpFee	:= 'G5V_TPFEE'
		cForApl	:= 'G5V_FORAPL'
		cTpVal	:= 'G5V_TPVAL'
		cTpCob	:= 'G5V_FTSERV'
		cDtIni 	:= 'G5V_VIGINI'
		cDtFim 	:= 'G5V_VIGFIM'
		cTpRegApl := '1'
	EndIf
	
	
	If Empty( SuperGetMV(cParam) ) 
		cError += i18N( STR0084, { cParam } )  + CRLF  //"Parâmetro '#1[ Parametro ]#': O parâmetro não está configurado."
		lRet 	:= .F.
	Else
		cVlrParam := PadR( SuperGetMV(cParam), TamSX3('G4W_CODACO')[1]   )
		cRev := T38RevAco( SubStr(cClass,1,1), cVlrParam )
	
		If Empty( cRev )
			cError += i18N( STR0085, { cParam, cVlrParam } )  + CRLF //"Parâmetro '#1[ Parametro ]#': Não foi encontrado revisão para o acordo '#2[ Valor parâmetro ]#' ."
			lRet 	:= .F.
		
		Else
			(cTable)->( dbSetOrder(1) ) 
			If (cTable)->( dbSeek( xFilial(cTable) + cVlrParam + cRev  ) )
				If (cTable)->&( cBlql ) == '1' //Registro bloqueado
					cError += i18N( STR0105, { cParam, cVlrParam } )  + CRLF //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' está bloqueado para uso.'"
					lRet := .F.
				EndIf

				If (cTable)->&( cTpFee ) <> cClass //Classificação do acordo
					cError += i18N( STR0093, { cParam, cVlrParam, cClass } )  + CRLF //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' não está configurado com a classificação '#3[ classificação ]#.'"
					lRet := .F.
				EndIf

				If (cTable)->&( cForApl ) <> '1' //Forma de aplicação
					cError += i18N( STR0086, { cParam, cVlrParam } )  + CRLF //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' não está configurado para aplicação manual."			
					lRet := .F.
				EndIf
		
				If (cTable)->&( cTpVal ) <> '2' //Tipo de valor
					cError += i18N( STR0087, { cParam, cVlrParam } )  + CRLF //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' não está configurado para valor fixo."		
					lRet := .F.
				EndIf
		
				If (cTable)->&( cTpCob ) <> '1' //Verifica se a cobrança é na fatura
					cError += i18N( STR0088, { cParam, cVlrParam } )  + CRLF //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' não está configurado para aplicação na fatura."
					lRet := .F.
				EndIf

				If (cTable)->&( cDtIni ) > dDataBase //Inicio data vigência
					cError += i18N( STR0089, { cParam, cVlrParam } )  + CRLF	//"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' data inicial da vigência do acordo maior que data base."	
					lRet := .F.
				EndIf

				If (cTable)->&( cDtFim ) < dDataBase //Final data vigência
					cError += i18N( STR0090, { cParam, cVlrParam } )  + CRLF	 //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' data final da vigência do acordo menor que data base."		
					lRet := .F.
				EndIf

				G4X->( dbSetOrder(4) )
				If G4X->( dbSeek( xFilial( 'G4X' ) + cTpRegApl + (cTable)->&( cAcordo + cRevisao )  ) )
				cError += i18N( STR0097, { cParam, cVlrParam } )  + CRLF	 //"Parâmetro '#1[ Parametro ]#': Acordo '#2[ Valor parâmetro ]#' possui regra de aplicação, retire as regras de aplicação deste acordo."
					lRet	:= .F.
				EndIf
				
			Else
				cError += i18N( STR0091, { cParam, cVlrParam } )  + CRLF //"Não foi encontrado o acordo do parâmetro '#1[ Parametro ]#' com código '#2[ Valor parâmetro ]#'."
				lRet 	:= .F.
				
			EndIf
	
		EndIf
	
	EndIf
	
Return lRet


/*/{Protheus.doc} T38RevAco()
Função para obter a última versão de um acordo
@type function
@author Anderson Toledo
@since 13/08/2016
@version 1.0
/*/
Static Function T38RevAco( cTpAco, cCodAco )
	Local cAlias 	:= GetNextAlias()
	Local cRet		:= ''
	
	If cTpAco == 'F'
	BeginSql Alias cAlias
	
		SELECT Max( G4W_CODREV ) G4W_CODREV
			FROM %Table:G4W%
			WHERE G4W_CODACO = %Exp:cCodAco%
				AND G4W_FILIAL = %xFilial:G4W%
				AND %notDel%
	EndSql	   
	
	If (cAlias)->( !EOF() )
		cRet := (cAlias)->G4W_CODREV
	EndIf

	Else
		BeginSql Alias cAlias
				
			SELECT Max( G5V_CODREV ) G5V_CODREV
				FROM %Table:G5V%
				WHERE G5V_CODACO = %Exp:cCodAco%
					AND G5V_FILIAL = %xFilial:G5V%
					AND %notDel%
		EndSql
		
		If (cAlias)->( !EOF() )
			cRet := (cAlias)->G5V_CODREV
		EndIf
		
		
	EndIf
	(cAlias)->( dbCloseArea() )

Return cRet 


/*/{Protheus.doc} Tur038Ls
(long_description)
@type function
@author osmar.junior
@since 10/10/2016
@version 1.0
@param oModel, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function Tur038Ls(oModel)
Local oMdl	:= oModel
Local cStatus := ""
Local cRet
Local oMdlG6I
	
If oMdl:GetId()== "TURA038"
	
	oMdlG6I := oMdl:GetModel("G6IDETAIL")

	If oMdlG6I:GetLine() == 0
		cStatus := G6I->G6I_STATUS
	Else
		cStatus := oMdlG6I:GetValue("G6I_STATUS")
	EndIf
	
	If FwIsInCallStack("AddLine") .OR. Empty(cStatus)
		cRet := "BR_VERDE"
	Else
		cRet := "BR_VERMELHO"
	EndIf
	
EndIf
	
REturn(cRet)



/*/{Protheus.doc} Ta38CancIt
(long_description)
@type function
@author osmar.junior
@since 10/10/2016
@version 1.0
@param oView, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references) 
/*/
Function Ta38CancIt(oView, oModel)
Local nLinhaG6I := oView:GetModel("G6IDETAIL"):GetLine()
Local nI := 0
	
For nI := 1 to oView:GetModel("G6IDETAIL"):Length()

	If ( oView:GetModel("G6IDETAIL"):GetValue("G6I_MARK",nI) )
	
		oView:GetModel("G6IDETAIL"):GoLine(nI)											
		
		If Empty(oModel:GetValue("G6IDETAIL","G6I_CONCIL"))
		
			If oModel:GetValue("G6IDETAIL","G6I_STATUS") $ " |1" //Ativo		
				oModel:GetModel("G6IDETAIL"):LoadValue("G6I_STATUS"	,"2")
				oModel:GetModel("G6IDETAIL"):LoadValue("G6I_LEGCON",Tur038Leg(oModel:GetModel("G6IDETAIL")))
				If oModel:GetValue("G6IDETAIL","G6I_TPOPER") == '1' //1=DEBITO |2=CREDITO
					oModel:GetModel("G6HMASTER"):LoadValue("G6H_VALOR"	,oModel:GetModel("G6HMASTER"):GetValue("G6H_VALOR") - oModel:GetModel("G6IDETAIL"):GetValue("G6I_VLRLIQ"))
				Else
					oModel:GetModel("G6HMASTER"):LoadValue("G6H_VALOR"	,oModel:GetModel("G6HMASTER"):GetValue("G6H_VALOR") + oModel:GetModel("G6IDETAIL"):GetValue("G6I_VLRLIQ"))
				EndIf	
						
			Else	//Cancelado		
						
				oModel:GetModel("G6IDETAIL"):LoadValue("G6I_STATUS"	,"1")	
				oModel:GetModel("G6IDETAIL"):LoadValue("G6I_LEGCON",Tur038Leg(oModel:GetModel("G6IDETAIL")))
				If oModel:GetValue("G6IDETAIL","G6I_TPOPER") == '1' //1=DEBITO |2=CREDITO
					oModel:GetModel("G6HMASTER"):LoadValue("G6H_VALOR"	,oModel:GetModel("G6HMASTER"):GetValue("G6H_VALOR") + oModel:GetModel("G6IDETAIL"):GetValue("G6I_VLRLIQ"))
				Else
					oModel:GetModel("G6HMASTER"):LoadValue("G6H_VALOR"	,oModel:GetModel("G6HMASTER"):GetValue("G6H_VALOR") - oModel:GetModel("G6IDETAIL"):GetValue("G6I_VLRLIQ"))
				EndIf		
				
			EndIf		
			
			oView:GetModel("G6IDETAIL"):LoadValue("G6I_MARK",.F.)
			
		Else
			FwAlertError(STR0102,STR0054)	//"Não permitido, pois o item esta em conciliação." //"Atenção"
		EndIf				
		 
		
	EndIf
		
Next nI
	
	oView:GetModel("G6IDETAIL"):GoLine(nLinhaG6I)
	
Return




/*/{Protheus.doc} TUR38ABIAT
(long_description)
@type function
@author osmar.junior
@since 19/10/2016
@version 1.0
@param cCia, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Function TUR38ABIAT(cCia)
Local cAbIata := '99'
Local cAliasG4S := GetNextAlias()


BeginSql Alias cAliasG4S

	SELECT G4S_ABIATA
	FROM %Table:G4S% G4S
	WHERE 
		G4S.G4S_FILIAL = %xFilial:G4S%	
		AND G4S.G4S_IATA =  %Exp:ALLTRIM(cCia)%
		AND G4S.%NotDel%
		
EndSql

If (cAliasG4S)->( !EOF() )
	cAbIata := (cAliasG4S)->G4S_ABIATA
EndIf

(cAliasG4S)->( dbCloseArea() )


Return(cAbIata)


/*/{Protheus.doc} Tura038Ex
(long_description)
@type function
@author osmar.junior
@since 01/11/2016
@version 1.0
@param oModelG6I, objeto, (Descrição do parâmetro)
@example
(examples)
@see (links_or_references)
/*/
Static Function Tura038Ex(oModelG6I)
Local nTarifa := oModelG6I:GetValue('G6I_TARIFA')
Local nTaxas	:= oModelG6I:GetValue('G6I_TAXAS')
Local nTaxaDu	:=	oModelG6I:GetValue('G6I_TAXADU')
Local nCCDU	:= oModelG6I:GetValue('G6I_TXCCDU')
Local nComis	:= oModelG6I:GetValue('G6I_VLRCOM')
Local nIncent	:= oModelG6I:GetValue('G6I_VLRINC')
Local nReemb	:= oModelG6I:GetValue('G6I_VLRREE')
Local nTxREE	:= oModelG6I:GetValue('G6I_TXREE')
Local nVlrLiq	:= oModelG6I:GetValue('G6I_VLRLIQ')
Local cTipoItem	:= oModelG6I:GetValue('G6I_TIPOIT')

If 	Empty(nTarifa) .AND. Empty(nTaxas) .AND. Empty(nTaxaDu) .AND. Empty(nCCDU) .AND. ;
	Empty(nComis) .AND. Empty(nIncent) .AND. Empty(nReemb) .AND. Empty(nTxREE) .AND. Empty(nVlrLiq) .AND. ;
	cTipoItem $ '1|2'
	
	G6I->(dbSetOrder(1))
	IF G6I->(DbSeek( xFilial('G6I') + oModelG6I:GetValue('G6I_FATURA') + oModelG6I:GetValue('G6I_ITEM')) )
	
		RecLock("G6I", .F.)			
		G6I->(dbDelete())
		G6I->(MSUnLock())
	EndIF	

EndIf

Return 

/*/{Protheus.doc} Tur38ExIAT
(long_description)
@type function
@author osmar.junior
@since 21/12/2016
@version 1.0
@param oModelG6I, objeto, (Descrição do parâmetro)
@example
(examples)
@see (links_or_references)
/*/
Static Function Tur38ExIAT(oModelG6I,aIATA)
Local nIndice := 0

	nIndice := ASCAN(aIATA, {|X| X == oModelG6I:GetValue('G6I_IATA') })
	
	If nIndice == 0
	
		G6I->(dbSetOrder(1))
		IF G6I->(DbSeek( xFilial('G6I') + oModelG6I:GetValue('G6I_FATURA') + oModelG6I:GetValue('G6I_ITEM')) )		
			RecLock("G6I", .F.)			
			G6I->(dbDelete())
			G6I->(MSUnLock())
		EndIF
	
	EndIf	

Return 


/*/{Protheus.doc} TLBoxIATA
(long_description)
@type function
@author osmar.junior
@since 22/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Function TLBoxIATA()

Local cVar     := Nil
Local oDlg     := Nil
Local lMark    := .F.
Local cTitulo  := STR0108 //"Seleção de Moedas"
Local oOk      := LoadBitmap( GetResources(), "LBOK" ) //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "LBNO" ) //UNCHECKED  //LBNO
Local oChk     := Nil
Local lChk		 := .F.
Local oLbx 	 := Nil
Local aVetor	 := {}
Local cReturn	 := ''


IF MV_PAR10 == 2
	//+-------------------------------------+
	//| Carrega o vetor conforme a condicao |
	//+-------------------------------------+
	DbSelectarea("G3M")
	G3M->(DbSetOrder(1))
	G3M->(DbGoTop())
	While G3M->(!Eof())
		If G3M->(FieldPos("G3M_MSBLQL")) > 0 .and. G3M->G3M_MSBLQL == '2'
			aAdd( aVetor, { lMark, G3M->G3M_CODIGO, G3M->G3M_DESCR, G3M->G3M_NIATA, G3M->G3M_PCC })
		Endif
		G3M->(DbSkip())
	EndDo
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 270,700 PIXEL
	   
	@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER " ", TURX3Title("G3M_CODIGO"), TURX3Title("G3M_DESCR"), TURX3Title("G3M_NIATA"), TURX3Title("G3M_PCC") ;
	   SIZE 330,095 OF oDlg PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],oLbx:Refresh())
	
	oLbx:SetArray( aVetor )
	oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),;
	                       aVetor[oLbx:nAt,2],;
	                       aVetor[oLbx:nAt,3],;
	                       aVetor[oLbx:nAt,4],;
	                       aVetor[oLbx:nAt,5]}}
		 
	//+----------------------------------------------------------------
	//| Para marcar e desmarcar todos existem duas opçoes, acompanhe...
	//+----------------------------------------------------------------
	//| Chamando uma funcao própria
	//+----------------------------------------------------------------
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT STR0106+"/"+STR0107 SIZE 60,007 PIXEL OF oDlg; //Marca/Desmarca
	          ON CLICK(Iif(lChk,TLbxMarca(@oLbx, @aVetor, lChk),TLbxMarca(@oLbx, @aVetor, lChk)))
	
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
	AEVAL(aVetor, {|X| IIF(X[1]==.T., cReturn += SUBSTR(X[4],1,8)+'|',)})
	MV_PAR11 := cReturn
EndIF

Return .T.

/*/{Protheus.doc} TLbxMarca
(long_description)
@type function
@author osmar.junior
@since 22/12/2016
@version 1.0
@param oLbx, objeto, (Descrição do parâmetro)
@param aVetor, array, (Descrição do parâmetro)
@param lMarca, ${param_type}, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function TLbxMarca(oLbx, aVetor, lMarca)
Local nX := 0

For nX := 1 To Len(aVetor)
   aVetor[nX][1] := lMarca
Next nX

oLbx:Refresh()

Return()

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA38SetMeta
Configura os itens da fatura selecionados para fazer parte do processo de Conciliação Meta

@type function

@author Fernando Radu Muscalu
@since 12/12/2016
@version 1.0

@param	oView: objeto, Objeto FWFormGrid
@return ${nil}, ${Sem retorno}

@example
{|oView| TA38SetMeta(oView)}

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA38SetMeta(oView,lDesfaz)

Local nI	:= 0

Default lDesfaz	:= .f.

For nI := 1 to oView:GetModel("G6IDETAIL"):Length()

	If ( !oView:GetModel("G6IDETAIL"):IsDeleted() .And. oView:GetModel("G6IDETAIL"):GetValue("G6I_MARK",nI) .And. Empty(oView:GetModel("G6IDETAIL"):GetValue("G6I_CONCIL",nI)) )
		
		oView:GetModel("G6IDETAIL"):GoLine(nI)
		
		If ( !lDesfaz )	
			oView:GetModel("G6IDETAIL"):LoadValue("G6I_META", "1")
			oView:GetModel("G6IDETAIL"):LoadValue("G6I_LEGCON", Tur038Leg(oView:GetModel("G6IDETAIL")))
		Else
			oView:GetModel("G6IDETAIL"):LoadValue("G6I_META", "2")
			oView:GetModel("G6IDETAIL"):LoadValue("G6I_LEGCON", Tur038Leg(oView:GetModel("G6IDETAIL")))
		EndIf
		
	EndIf

Next nI

Return()

/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} Ta38Struct
Adiciona campos para as estruturas que são passadas via parâmetro.

@type function

@author Fernando Radu Muscalu
@since 12/12/2016
@version 1.0

@param	cTable: caractere, Nome da Tabela
		oStruct: objeto, objeto da classe FwFormModelStruct ou FwFormViewStruct (dependendo do conteúdo do
				parâmetro cModelOrView
		cModelOrView: caractere, "M" - Model; "V" - View		
@return ${nil}, ${Sem retorno}

@example
Ta38Struct("G6I",oStruG6I,"M")
Ta38Struct("G6I",oStruG6I,"V")

@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function Ta38Struct(cTable,oStruct,cModelOrView)

If ( cModelOrViews == "M" )

	If ( cTable == "G6I" )	
		//oStruG9J:AddField("","","G9J_MARK","L",1,0,{|oMdlG9J| TURA65Mark(oMdlG9J)},Nil,Nil,Nil,{|| TURA65Init()},Nil,Nil,.T.)
		oStruct:AddField("",;		//Descrição (Label) do campo
						 "",;			//Descrição Tooltip do campo//"Acima"
						 "G6I_MARK",;			//Identificador do campo
						 "L",;				//Tipo de dado
						 01,;				//Tamanho
						 00,;				//Decimal
						 nil,;				//Valid do campo
						 nil,;				//When do campo
						 {},;				//Lista de Opções (Combo)
						 .f.,;				//Indica se campo é obrigatório
						 NIL,;				//inicializador Padrão
						 .f.,;				//Indica se o campo é chave
						 .f.,;				//Indica se o campo pode receber um valor em uma operação update
						 .T.)				//Indica se o campo é virtual	
		
	EndIf

Else
	
	If ( cTable == "G6I" )
		
		oStruct:AddField(	"G6I_MARK",;
							"01",;
							"",;
							"",;
							{},;
							"L",;
							"@BMP",;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							Nil,;
							.T.)
		
	EndIf

EndIf

Return()
/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA038CALC
Funcão que calcula o valor liquido e atribui em um campo virtual

@type function

@author Jacomo Lisa
@since 20/01/2017
@version 1.0

@param	oModel: Modelo de dados
		nTotalAtual: Valor atual atribuido no campo LIQUIDO
		xValor: Valor a ser considerado no calculo G6I_VLRLIQ
		lSomando: se irá somar ou subtrair (Inclusão ou deleção de linha)
@return ${nil}, ${Sem retorno}

@example
@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA038CALC(oModel,nTotalAtual,xValor,lSomando)
Local nRet 	:= 0  
Local nValor	:= xValor
Local cTpOper	:= oModel:GetModel('G6IDETAIL'):GetValue('G6I_TPOPER')
If (lSomando .and. cTpOper == '2') .or. (!lSomando .and. cTpOper <> '2')  
	nValor := xValor * -1
Endif
nRet := nTotalAtual + nValor
Return nRet
/*------------------------------------------------------------------------------------------------------------
{Protheus.doc} TA038PSLN
Funcão que calcula o valor liquido e atribui em um campo virtual

@type function

@author Jacomo Lisa
@since 20/01/2017
@version 1.0

@param	oModel: Modelo de dados
		nTotalAtual: Valor atual atribuido no campo LIQUIDO
		xValor: Valor a ser considerado no calculo G6I_VLRLIQ
		lSomando: se irá somar ou subtrair (Inclusão ou deleção de linha)
@return ${nil}, ${Sem retorno}

@example
@see (links_or_references) 
------------------------------------------------------------------------------------------------------------*/
Static Function TA038PSLN(oMdl,nLine)
Local lRet := .T.

	lRet := oMdl:SetValue('G6I_TPFOP',TA038TpFOP())

Return lRet


/*/{Protheus.doc} Ta038DbClk
Função utilizada para duplo clique e mostrar a legenda do campo 
@type Static Function
@author Jacomo Lisa
@since 23/01/2017
@version 1.0
@return $.T.
@example
(examples)
@see (links_or_references)
/*/
Static Function Ta038DbClk(oGrid,cField,nLineGrid,nLineModel)
If cField == "G6I_LEGCON"
	Tur038Leg(oGrid,.T.)
Endif
Return .T. 
/*/{Protheus.doc} T038LEGBRW
Função utilizada para verificar se a fatura possui conciliação
@type Static Function
@author Jacomo Lisa
@since 23/01/2017
@version 1.0
@return ${lRet} ,${lRet = retorna se encontrou conciliação para a fatura posicionada}
@example
(examples)
@see (links_or_references)
/*/
Function T038LEGBRW(nOpc)
Local lRet			:= .F.
Local cAliasG6I	:= GetNextAlias()
Local cFatura		:= G6H->G6H_FATURA
Local cFilG6H		:= G6H->G6H_FILIAL
Local lNoAss	:= .F.
Local lAprov	:= .F.
Local lNoAprov	:= .F.
Default nOpc		:= 0

BeginSql Alias cAliasG6I
	Select Distinct 
		(CASE 
			WHEN G6J.G6J_APROVA IS NULL THEN '1' //Não associado
			WHEN G6J.G6J_APROVA = '3'	THEN '2' //Totalmente Aprovado
			ELSE '3' //Parcialmente ou não aprovado
		END) G6J_APROVA
	From %Table:G6H% G6H
		Inner Join %Table:G6I% G6I ON
			G6I.G6I_FILIAL = G6H.G6H_FILIAL	AND
			G6I.G6I_FATURA = G6H.G6H_FATURA	AND
			G6I.G6I_STATUS <> '2' AND
			G6I.%NotDel%
		Left Join %Table:G6J% G6J ON
			G6J.G6J_FILIAL = G6H.G6H_FILIAL	AND
			G6J.G6J_FATURA = G6H.G6H_FATURA	AND
			G6J.G6J_CONCIL = G6I.G6I_CONCIL AND
			G6J.%NotDel%
	where 
		G6H.G6H_FATURA = %Exp:cFatura% AND
		G6H.G6H_FILIAL = %Exp:cFilG6H% AND
		G6H.D_E_L_E_T_ = ''
EndSql

Do While (cAliasG6I)->(!Eof())
	If (cAliasG6I)->G6J_APROVA == '1'
		lNoAss	:= .T.
	Elseif (cAliasG6I)->G6J_APROVA == '2'
		lAprov	:= .T.
	Else
		lNoAprov:= .T.
	Endif
	(cAliasG6I)->(DbSkip())
EndDo

(cAliasG6I)->( dbCloseArea() )

IF nOpc == 1 //Não Efetivada
	lRet :=  lAprov .and. !lNoAprov .and. !lNoAss
Elseif nOpc == 2 //"Não Associado" 
	lRet := !lAprov .and. !lNoAprov .and. lNoAss
ElseIf nOpc == 3 //Em Conciliacao
	lRet := .T.
Else 
	lRet := .F.
Endif

Return lRet
//------------------------------------------------------------
/*/{Protheus.doc} TA038BRW
Função utilizada para verificar se irá ou não utilizar a legenda no browse
@type Static Function
@author Jacomo Lisa
@since 23/01/2017
@version 1.0
@return 
@example TA038BRW(oBrowse)
@see (links_or_references)
/*///---------------------------------------------------------
Static Function TA038BRW(oBrowse)
Local lRet		:= .T.
Local aArea	:= GetArea()
Local oLegend	:= oBrowse:aLegends[1,2]
Local nPos		:= aScan(oLegend:aLegend,{|x| x[1] == "T038LEGBRW(1)" })
Pergunte('TA038BRW',.F.)
If MV_PAR01 == 1
	If nPos == 0
		aSize(oLegend:aLegend,0)
		T038ADDLEG(oBrowse)
	Endif
Else
	If nPos > 0
		aSize(oLegend:aLegend,0)
		T038ADDLEG(oBrowse)
	Endif
EndIF
oBrowse:Refresh()
RestArea(aArea)
Return lRet
//------------------------------------------------------------
/*/{Protheus.doc} T038ADDLEG
Função que cria as legendas no browse
@type Static Function
@author Jacomo Lisa
@since 23/01/2017
@version 1.0
@return 
@example TA038BRW(oBrowse)
@see (links_or_references)
/*///---------------------------------------------------------
Static Function T038ADDLEG(oBrowse)

oBrowse:AddLegend( "G6H->G6H_EFETIV=='1'"	, "GREEN" , STR0120 ) // "Efetivada"
If TURExistX1('TA038BRW') 
	Pergunte('TA038BRW',.F.)
	If MV_PAR01 == 1
		oBrowse:AddLegend( "T038LEGBRW(1)"	, "RED"   	, STR0121 ) // "Nao Efetivada"
		oBrowse:AddLegend( "T038LEGBRW(2)"	, "BLUE"	, STR0129 ) // "Não Associado"
		oBrowse:AddLegend( "T038LEGBRW(3)"	, "YELLOW"	, STR0127 ) // "Em Conciliação"
		
	Else
		oBrowse:AddLegend( "G6H->G6H_EFETIV=='2'"	, "RED"   , STR0121 ) // "Nao Efetivada"
	Endif
Endif
Return



/*/{Protheus.doc} TA038DeCon()
Função para exclusão das conciliações de uma fatura
@type function
@author Anderson Toledo
@since 11/04/2017
@version 1.0
/*/
Function TA038DeCon( oMessage )
	Local aConcil	:= nil
	Local nX		:= 0
	Local lMessage	:= ValType( oMessage ) == 'O'
	Local oMdlConc 	:= nil 
	
	If G6H->G6H_EFETIV == '1'
		FwAlertHelp(STR0134,STR0135,'T38JAEFET')//"Fatura já efetivada."###"Estorne a efetivação para excluir as conciliações."
		Return
	EndIf
	
	If SoftLock("G6H")
		If !ApMsgYesNo( STR0136 ) //"Deseja excluir as conciliações geradas?"
			Return
		EndIf
		
		aConcil		:= T38GetConc( G6H->G6H_FATURA )
		oMdlConc 	:= FwLoadModel( 'TURA039MDL' )
		
		G6J->( dbSetOrder(1) )
	
		For nX := 1 to len( aConcil )
	
			If lMessage
				oMessage:SetText(  i18n( STR0137, { cValToChar(nX), cValToChar( len( aConcil ) ) } ) ) //"Excluindo conciliações #1[conc. atual]# de #2[total conc.]#"
				ProcessMessages()
			EndIf
	
			If G6J->( dbSeek( xFilial('G6J') + aConcil[nX] ) )
				oMdlConc:SetOperation( MODEL_OPERATION_DELETE )
	
				oMdlConc:Activate()
				
				If oMdlConc:VldData()
					oMdlConc:CommitData()
				Else
					FwAlertHelp(i18n( STR0138, { G6J->G6J_CONCIL } ), TurGetErrorMsg(oMdlConc), 'T38EXCLUICONC')//"Não foi possível excluir a conciliação #1 [Conciliação]"### 	
				EndIf
					
				oMdlConc:DeActivate()
			
			EndIf
					
		Next
			
		oMdlConc:Destroy()
		
		G6H->(MsUnlockAll())
		
	EndIf
	
Return


Function TURA038CC( oModel )
Local nTarifa 	:= oModel:GetValue('G6I_TARIFA')
Local nTaxas	:= oModel:GetValue('G6I_TAXAS')
Local nTaxaDu	:=	oModel:GetValue('G6I_TAXADU')
Local nCCDU		:= oModel:GetValue('G6I_TXCCDU')
Local nComis	:= oModel:GetValue('G6I_VLRCOM')
Local nIncent	:= oModel:GetValue('G6I_VLRINC')
Local nReemb	:= oModel:GetValue('G6I_VLRREE')
Local nTxREE	:= oModel:GetValue('G6I_TXREE')
Local nVlrLiq	:= oModel:GetValue('G6I_VLRLIQ')
Local cTipoItem	:= oModel:GetValue('G6I_TIPOIT')
Local nTarifaAV	:= oModel:GetValue('G6I_TARAVI')
Local nTarifaCC	:= oModel:GetValue('G6I_TARCRE')
Local nVlrCalc	:= 0


If MV_PAR01 == 3 //AVIANCA

	G6I->(dbSetOrder(1))
	IF G6I->(DbSeek( xFilial('G6I') + oModel:GetValue('G6I_FATURA') + oModel:GetValue('G6I_ITEM')) )		
		RecLock("G6I", .F.)	
		
		If oModel:GetValue('G6I_TIPOIT')=='3'
		
			If !Empty(oModel:GetValue('G6I_PAGCC'))	//CARTAO
				If oModel:GetValue('G6I_TARAVI') > 0 .AND. oModel:GetValue('G6I_TARCRE') > 0
					nVlrCalc := nTarifaAV + nTaxas - nTxREE - nComis - nIncent 	//Comissão+Incentivo
				 	G6I->G6I_VLRLIQ := nVlrCalc	
					oModel:SetValue('G6I_VLRLIQ',nVlrCalc	)
					G6I->G6I_TPFOP := '2'				
				Else
					nVlrCalc := oModel:GetValue('G6I_VLRCOM') + oModel:GetValue('G6I_VLRINC') //Comissão+Incentivo
					G6I->G6I_VLRLIQ := 	nVlrCalc
					oModel:SetValue('G6I_VLRLIQ',nVlrCalc	)
					G6I->G6I_TPFOP := '2'
				EndIF
			Else				//FATURADO
				nVlrCalc := nTarifa + nTaxas - nTxREE - nComis - nIncent		//Tarifa Avista + Taxa - Multa - comissão - Incentivo	
				G6I->G6I_VLRLIQ := nVlrCalc
				oModel:SetValue('G6I_VLRLIQ',nVlrCalc)	
				G6I->G6I_TPFOP := '1'
			EndIf
			
		ElseIf oModel:GetValue('G6I_TIPOIT') $ '1|2'
		
			If !Empty(oModel:GetValue('G6I_PAGCC'))	//CARTAO
				nVlrCalc := (nTaxaDu - nCCDU) + nComis + nIncent			//Comissão+Incentivo
				G6I->G6I_VLRLIQ := nVlrCalc			 	
				oModel:SetValue('G6I_VLRLIQ',nVlrCalc	)
				G6I->G6I_TPFOP := '2'
			Else									//FATURADO
				If( nTarifaAV <> 0 .OR. nTarifaCC <> 0 )
					nVlrCalc := nTarifa + nTaxas - nTxREE - nComis - nIncent	//Tarifa Avista + Taxa - Multa - comissão - Incentivo
					G6I->G6I_VLRLIQ := 	nVlrCalc		 	
					oModel:SetValue('G6I_VLRLIQ',nVlrCalc)	
					G6I->G6I_TPFOP := '1'
				EndIf
			EndIf
		
		ElseIf oModel:GetValue('G6I_TIPOIT') == '5' .AND. Empty(oModel:GetValue('G6I_TARIFA')) .AND. Empty(oModel:GetValue('G6I_TAXAS')) .AND. Empty(oModel:GetValue('G6I_TAXADU')) 
			
			nVlrCalc := oModel:GetValue('G6I_VLRCOM') + oModel:GetValue('G6I_VLRINC') //Comissão+Incentivo
			G6I->G6I_VLRLIQ := 	nVlrCalc
			oModel:LoadValue('G6I_VLRLIQ',nVlrCalc	)
			G6I->G6I_TPFOP := '1'
			
		EndIf	
						
		G6I->(MSUnLock())

	EndIF

EndIF

Return

/*/{Protheus.doc} TA038PSMD
Função utilizada para após a importação da fatura atribuir a FOP
@type function
@author osmar.junior
@since 12/06/2017
@version 1.0
@param oMdl, objeto, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
Function TA038PSMD(oMdl)
Local nI       := 0
	
	If FwIsInCallStack('TURA038IMP')
		For nI := 1 To oMdl:GetModel( 'G6IDETAIL' ):Length()
			oMdl:GetModel( 'G6IDETAIL' ):GoLine( nI )
			TA038PSLN(oMdl:GetModel( 'G6IDETAIL' ),nI)
		Next
	EndIf
	
	FWFormCommit( oMdl )
	
Return .T.

/*/{Protheus.doc} TA038TdOk
Pós validação do modelo.

@author paulo.barbosa
@since 19/04/2018
@version 1.0

@param oModel, object, Modelo da fatura aérea
@type function
/*/
Function TA038TdOk(oModel)
Local lRet       := .T.
Local oModelG6H  := oModel:GetModel( 'G6HMASTER' )

//Não permitir alterar valor caso ja exista pagamento/recebimento antecipado gerado.
DbSelectArea("G8X")
DbSetOrder(1)
If DbSeek(xFilial("G8X") + "1" + oModelG6H:GetValue("G6H_FATURA") + oModelG6H:GetValue("G6H_FORNEC") + oModelG6H:GetValue("G6H_LOJA"))
	If (oModelG6H:GetValue("G6H_VALOR") <> G8X->G8X_VALOR .And. G8X->G8X_TIPO == "PA") .Or. (oModelG6H:GetValue("G6H_VALOR") * -1 <> G8X->G8X_VALOR .And. G8X->G8X_TIPO == "RA")
		lRet := .F.
		TurHelp(STR0147, STR0148, "TA038TdOk") //"Não é possível alterar o valor da fatura com Antecipação gerada."###"Exclua a Antecipação antes de alterar o valor."
	EndIf
EndIf

Return lRet