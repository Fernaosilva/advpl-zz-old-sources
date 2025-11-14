#INCLUDE 'PROTHEUS.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TMSA153.ch'

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153 
Estrutura da tela gestão de demandas
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMSA153()
Private oBrwDeman  := nil
Private oBrwPlan   := nil
Private oBrwCrtDmd := nil
Private cTM154Ret := ''

	//Abertura da rotina se inicia por meio de um pergunte para filtro inicial
	If !TMA153Par(.T.)
		Return
	EndIf
	
Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruT01 := FWFormModelStruct():New()
Local oModel   := MPFormModel():New('TMSA153', /*bPre*/, /* bPost*/, /*bACommit*/, /*bCancel*/) 
	
	//Campo necessarios para criacao do model
	oStruT01:AddField('T01', 'T01','T01_DEMAN' , 'L',1 ,0 ,{||.T.},Nil,Nil,Nil,Nil,Nil,Nil,.T.) //Gestao de demandas
	
	//Descricao
	oModel:SetDescription(STR0002)
	
	//Field master
	oModel:addFields('MASTER',nil,oStruT01 , , ,{||{{0} , 0}} )
	oModel:GetModel('MASTER'):SetDescription(STR0001)
	
	oModel:SetPrimaryKey( {} ) 

Return oModel

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Estrutura de dados 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function ViewDef()
Local oView   := FWFormView():New()
Local oModel  := ModelDef()
	
	//Seta o model para a view
	oView:SetModel(oModel)
	
	//Criacao do folder principal
	oView:CreateFolder('MAIN')
	
	//Criacao das abas
	oView:AddSheet('MAIN','SHTDEMAN' ,STR0003) //Demandas
	oView:AddSheet('MAIN','SHTCRTDMD',STR0004,{||T153ABACRT()}) //Contrato de demanda
		
	//Divide a aba Demandas em dois box, BOX_ESQ para os botoes laterais e BOX_DIR para os browse
	oView:CreateVerticalBox('BOX_ESQ', 3 ,,/*lPixel*/, 'MAIN', 'SHTDEMAN')
	oView:CreateVerticalBox('BOX_DIR', 97,,/*lPixel*/, 'MAIN', 'SHTDEMAN')
	
	//Divide o BOX_DIR em dois para serem ocupados pelos browse
	oView:CreateHorizontalBox('BOX_DEMAN', 50,'BOX_DIR',/*lPixel*/, 'MAIN', 'SHTDEMAN')
	oView:CreateHorizontalBox('BOX_PLAN' , 50,'BOX_DIR',/*lPixel*/, 'MAIN', 'SHTDEMAN')
	
	//Divide o BOX_ESQ em tres para serem ocupados pelas barras e botoes laterais
	oView:CreateHorizontalBox('BOX_UP', 40,'BOX_ESQ',/*lPixel*/, 'MAIN', 'SHTDEMAN')
	oView:CreateHorizontalBox('BOX_MD', 20,'BOX_ESQ',/*lPixel*/, 'MAIN', 'SHTDEMAN')
	oView:CreateHorizontalBox('BOX_DW', 40,'BOX_ESQ',/*lPixel*/, 'MAIN', 'SHTDEMAN')
	
	//Cria o box BOX_CRTDMD para ser ocupado pelo browse de contrato de demanda
	oView:CreateHorizontalBox('BOX_CRTDMD', 100,,/*lPixel*/, 'MAIN', 'SHTCRTDMD')
			
	//Criacao dos browses como OtherObject 
	oView:AddOtherObject('BRW_DEMAN'  ,{|oBrwDeman  |t153CriBrw(oBrwDeman ,1,oModel)})
	oView:AddOtherObject('BRW_PLAN'   ,{|oBrwPlan   |t153CriBrw(oBrwPlan  ,2,oModel)})
	oView:AddOtherObject('BRW_CRTDMD' ,{|oBrwCrtDmd |t153CriBrw(oBrwCrtDmd,3,oModel)})
	
	//Criacao das barras e botoes laterais 
	oView:AddOtherObject('BOX_UP_TB',{|oTBar|t153CrTBar(oTBar,1)})
	oView:AddOtherObject('BOX_MD_TB',{|oTBar|t153CrTBar(oTBar,2)})
	oView:AddOtherObject('BOX_DW_TB',{|oTBar|t153CrTBar(oTBar,3)})
	
	//Vincula as barras e botoes laterias aos box
	oView:SetOwnerView( 'BOX_UP_TB', 'BOX_UP')
	oView:SetOwnerView( 'BOX_MD_TB', 'BOX_MD')
	oView:SetOwnerView( 'BOX_DW_TB', 'BOX_DW')
	
	//Adiciona botoes em 'Outras acoes' da rotina
	oView:AddUserButton(STR0021,STR0021,{|oView| TMA153Par(.F.)},STR0021) //Parametros
	oView:AddUserButton(STR0066,STR0066,{||Pergunte('TMSA1531', .T.), Pergunte('TMSA153', .F.)},STR0066) //
	
	SetKey(VK_F12,{ ||Pergunte('TMSA1531', .T.), Pergunte('TMSA153', .F.)} )

	//Vincula os browses aos box			
	oView:SetOwnerView( 'BRW_DEMAN' , 'BOX_DEMAN'  )	
	oView:SetOwnerView( 'BRW_PLAN'  , 'BOX_PLAN'   )
	oView:SetOwnerView( 'BRW_CRTDMD', 'BOX_CRTDMD' )
	
Return oView


//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} t153CriBrw()
Criação dos browse Demanda, Planejamento de demanda, Contrato de demanda 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function t153CriBrw(oDlg, nOpc, oModel)

  	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlg, .F., .T. )
	
	oFWLayer:AddLine( 'UP', 100, .F. )             // Cria uma "linha" com 100% do box
	oFWLayer:AddCollumn( 'ALL', 100, .T., 'UP' )   // Na "linha" criada cria uma coluna com 100% da tamanho dela
	oPanel := oFWLayer:GetColPanel( 'ALL', 'UP' )  // Pego o objeto desse pedaco do container
  
  	If nOpc == 1
	  	oBrwDeman:= FWMarkBrowse():New()
		oBrwDeman:SetOwner( oPanel )                // Associa o browse ao componente de tela
		oBrwDeman:SetDescription(STR0003)           // Demandas	
		oBrwDeman:SetAlias( 'DL8' )
		oBrwDeman:SetMenuDef( 'TMSA153A' )         // Define de onde virao os botoes deste browse
		oBrwDeman:SetFieldMark('DL8_MARK')          // Campo que sera utilizado para marcar/desmarcar 
		oBrwDeman:DisableDetails()  
		oBrwDeman:SetFilterDefault(TMA153Filt("DL8"))
		oBrwDeman:SetCustomMarkRec({||TMA153MkUn()}) //marcar o regisro selecionado
		oBrwDeman:bAllMark:={|oBrwDeman| TMS3MRKALL(1), oBrwDeman:Refresh(.T.)}  
		oBrwDeman:Activate()
	ElseIf nOpc == 2
		oBrwPlan:= FWMarkBrowse():New()
		oBrwPlan:SetOwner( oPanel )               // Aqui se associa o browse ao componente de tela
		oBrwPlan:SetDescription(STR0006)          // Planejamento de demanda
		oBrwPlan:SetAlias( 'DL9' )
		oBrwPlan:SetMenuDef( 'TMSA153B' )          // Define de onde virao os botoes deste browse
		oBrwPlan:SetFieldMark('DL9_MARK')         // Campo que sera utilizado para marcar/desmarcar
		oBrwPlan:bAllMark:={|oBrwPlan| TMS3MRKALL(2), oBrwPlan:Refresh(.T.)}
		oBrwPlan:DisableDetails()
		oBrwPlan:SetFilterDefault(TMA153Filt("DL9"))
		oBrwPlan:AddLegend('DL9_STATUS == "1"',"GREEN" 	,STR0016)   //Legenda do browse Planejamento Aberto
		oBrwPlan:AddLegend('DL9_STATUS == "2"',"YELLOW" ,STR0017)	//Legenda do browse Planejamento Aberto com Demanda
		oBrwPlan:AddLegend('DL9_STATUS == "3"',"BLUE"	,STR0018)	//Legenda do browse Planejamento Em Viagem
		oBrwPlan:AddLegend('DL9_STATUS == "4"',"RED"	,STR0019)	//Legenda do browse Planejamento Encerrado
		oBrwPlan:AddLegend('DL9_STATUS == "5"',"BLACK"	,STR0020)	//Legenda do browse Planejamento Recusado
		oBrwPlan:AddLegend('DL9_STATUS == "6"',"ORANGE"	,STR0064)	//Legenda do browse Em Programação
		

		oBrwPlan:Activate()
	ElseIf nOpc == 3
		oBrwCrtDmd := FWMBrowse():New()
		oBrwCrtDmd:SetOwner( oPanel )               // Aqui se associa o browse ao componente de tela
		oBrwCrtDmd:SetDescription(STR0004)          // Contrato de demanda
		oBrwCrtDmd:SetAlias( 'DL7' )
		oBrwCrtDmd:SetMenuDef( 'TMSA153C' )         // Define de onde virao os botoes deste browse
		oBrwCrtDmd:DisableDetails()
		oBrwCrtDmd:SetFilterDefault(TMA153Filt("DL7"))
		oBrwCrtDmd:AddStatusColumns({||T153StatC(DL7->DL7_STATUS)}, {||T153LEGC()})
		oBrwCrtDmd:Activate()	
	EndIf
	
	
Return 

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} t153CrTBar()
Criação das barras laterais e botões da tela
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static function t153CrTBar(oDlg, nOpc)

	If nOpc == 1
		oPnlBtn1 := TPanel():New(00,00,,oDlg,,,,,RGB(67,70,87),15,300,.F.,.F.)
		TBtnBmp2():New( 75,02,26,26,'PRODUTO',,,,{||T153AFrDMD()},oPnlBtn1,STR0007,,.T. )  //Fracionar
		TBtnBmp2():New( 105,02,26,26,'cancel',,,,{||T153RecDmd()},oPnlBtn1,STR0008,,.T. ) //Recusar Demanda
	ElseIf nOpc == 2
		oPnlBtn1 := TPanel():New(00,00,,oDlg,,,,,RGB(67,70,87),15,300,.F.,.F.)
		TBtnBmp2():New( 10,02,26,26,'mdirun',,,,{|| TMS153ADD()},oPnlBtn1,STR0009,,.T. ) //Adicionar
		TBtnBmp2():New( 40,02,26,26,'PMSSETADOWN',,,,{||T153BNovo()},oPnlBtn1,STR0010,,.T. ) //Novo
	ElseIf nOpc == 3
		oPnlBtn1 := TPanel():New(00,00,,oDlg,,,,,RGB(67,70,87),15,300,.F.,.F.) 
		//TBtnBmp2():New( 04,02,26,26,'AVGARMAZEM',,,,{||},oPnlBtn1,STR0011,,.T. ) //Gerar programacao
		//TBtnBmp2():New( 34,02,26,26,'AVGBOX1',,,,{||},oPnlBtn1,STR0012,,.T. ) //Programcao
		//TBtnBmp2():New( 64,02,26,26,'carga',,,,{||)},oPnlBtn1,STR0013,,.T. ) //Viagem
		//TBtnBmp2():New( 94,02,26,26,'mdirun',,,,{||)},oPnlBtn1,STR0014,,.T. ) //Alocar
		TBtnBmp2():New( 124,02,26,26,'cancel',,,,{||T153RECPL()},oPnlBtn1,STR0015,,.T. ) //Recusar Planejamento
	EndIf
	
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} TMA153Filt
Função de filtro conforme pergunte Tela Gestão Demanda (Grid Contratos de Demandas, Demandas e Planejamento de Demandas)
@author  Marlon Augusto Heiber	
@since   13/04/2018
@version 12.1.21
/*/
Function TMA153Filt(cAlias)
	Local cRet  	:= " "
	Local cQuery 	:= " "
	
	cRet := "@"+cAlias+"_FILIAL = '" + xFilial(cAlias) + "' "
	
	If cAlias == "DL8"
		cRet += "AND "+cAlias+"_PLNDMD = ' ' AND "+cAlias+"_STATUS = '1' "
	Endif
	
	If !Empty(MV_PAR01) .AND. !Empty(MV_PAR02) .OR. Empty(MV_PAR01) .AND. !Empty(MV_PAR02) .OR. !Empty(MV_PAR01) .AND. Empty(MV_PAR02)
		IF cAlias == "DL7"
			cRet += " AND DL7_COD >= '" + MV_PAR01 + "' "
			cRet += " AND DL7_COD <= '" + MV_PAR02 + "' "
		ElseIf cAlias == "DL8" .OR.   cAlias == "DL9"
			cRet += " AND DL8_CRTDMD >= '" + MV_PAR01 + "' "
			cRet += " AND DL8_CRTDMD <= '" + MV_PAR02 + "' "
		Endif
	EndIf

	If !Empty(MV_PAR03) .AND. !Empty(MV_PAR05) .OR. Empty(MV_PAR03) .AND. !Empty(MV_PAR05) .OR. !Empty(MV_PAR03) .AND. Empty(MV_PAR05)
		cRet += " AND "+cAlias+"_CLIDEV >= '" + MV_PAR03 + "' "
		cRet += " AND "+cAlias+"_CLIDEV <= '" + MV_PAR05 + "' "
	EndIf
	If !Empty(MV_PAR04) .AND. !Empty(MV_PAR06) .OR. Empty(MV_PAR04) .AND. !Empty(MV_PAR06) .OR. !Empty(MV_PAR04) .AND. Empty(MV_PAR06)
		cRet += " AND "+cAlias+"_LOJDEV >= '" + MV_PAR04 + "' "
		cRet += " AND "+cAlias+"_LOJDEV <= '" + MV_PAR06 + "' "
	EndIf
	
	If cAlias == "DL9"
		cQuery := "@DL9_FILIAL = '" + xFilial("DL9") + "' "
		cQuery += " AND (Exists(SELECT 1 FROM " + RetSqlName("DL8") + " WHERE DL8_PLNDMD = DL9_COD "
		cQuery += " AND "
		cRet   := Strtran(cRet,"@","")
		cRet   := Strtran(cRet,"DL9","DL8")
		cQuery += cRet + " ) "
		cQuery += " OR (DL9_STATUS = '1')) "
		cRet   := cQuery
	EndIf 	
		
Return cRet

/*/{Protheus.doc} TMA153Par
//Executa o pergunte, chama o filtro e Executa a View em modo de visualizacao
@author  Marlon Augusto Heiber	
@since   13/04/2018
@version 12.1.21
/*/
Function TMA153Par(lView)
	Local lRet
	Local aButtons
	Default lView := .F. //Quando .T. inicial da rotina. Quando .F. chamado do botão parametro ou F12
	
	lRet := Pergunte('TMSA153', .T.)
	
	If lRet 
		If lView
			SetKey(VK_F5,{ ||TMA153Par(.F.)} )
			// Executa a View em modo de visualizacao no início da rotina 	 
			aButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0065/*Fechar*/},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}  	 
			FWExecView(STR0001,'TMSA153',MODEL_OPERATION_VIEW,, { || .T. },{ || .T.  },,aButtons,{ || .T. })  
		Else
			oBrwDeman:SetFilterDefault(TMA153Filt("DL8"))
			oBrwPlan:SetFilterDefault(TMA153Filt("DL9"))
			oBrwCrtDmd:SetFilterDefault(TMA153Filt("DL7"))
		EndIf
	Endif
   	
   	
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMA153Stat()
Função retorna as cores conforme o status do planejamento de demanda
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function TMA153Stat(cStatus)
	Do Case
	Case cStatus=="1"; cStatus := 'BR_AMARELO'
	Case cStatus=="2"; cStatus := 'BR_VERDE'
	Case cStatus=="3"; cStatus := 'BR_LARANJA'
	Case cStatus=="4"; cStatus := 'BR_AZUL'
	Case cStatus=="5"; cStatus := 'BR_CANCEL'
	EndCase
Return cStatus

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMS3MRKALL
Marca e desmarca todos os registros 
@type function
@author Gustavo Henrique Baptista
@version 12.1.17
@since 25/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMS3MRKALL(nOpc)
	Local lMarkDMD:= oBrwDeman:mark()
	Local lMarkPLN:= oBrwPlan:mark()
	Local nOpc
   
   If nOpc == 1 
		aAreaDL8:= DL8->(GetArea())
		DL8->(dbGoTop())
		While DL8->(!EOF())
			reclock("DL8",.F.)
	 		if !Empty(DL8->DL8_MARK) .AND. lMarkDMD == DL8->DL8_MARK
				DL8->DL8_MARK:= ''
			Else
				DL8->DL8_MARK:=lMarkDMD
			EndIf
			msunlock()
			DL8->(dbSkip())
		EndDo
		RestArea( aAreaDL8 )
	ElseIf nOpc == 2
		aAreaDL9:= DL9->(GetArea())
		DL9->(dbGoTop())		
		While DL9->(!EOF())
			reclock("DL9",.F.)
	 		if !Empty(DL9->DL9_MARK) .AND. lMarkPLN == DL9->DL9_MARK
				DL9->DL9_MARK:= ''
			Else
				DL9->DL9_MARK:=lMarkPLN
			EndIf
			msunlock()
			DL9->(dbSkip())
		EndDo	
		RestArea( aAreaDL9 )
	EndIf	
Return .T.

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T153LEGC
Exibe a legenda conforme status do contrato de demanda
@type function
@author Gustavo Henrique Baptista
@version 12.1.17
@since 20/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function T153LEGC()

	Local   oLegend  :=  FWLegend():New()

	oLegend:Add("","BR_VERDE", STR0016) 	 //Aberto
	oLegend:Add("","BR_AMARELO", STR0058) //"Suspenso"
	oLegend:Add("","BR_VERMELHO", STR0019)    //Encerrado 
	oLegend:Add("","BR_LARANJA", STR0059)    //Inativo 

	oLegend:Activate()
	oLegend:View()
	oLegend:DeActivate()

Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T153StatC()
Função retorna as cores conforme o status do contrato de demanda
@type function
@author Gustavo Henrique Baptista
@version 12.1.17
@since 20/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function T153StatC(cStatus)
	Do Case
	Case cStatus=="1"; cStatus := 'BR_VERDE'
	Case cStatus=="2"; cStatus := 'BR_AMARELO'
	Case cStatus=="3"; cStatus := 'BR_VERMELHO'
	Case cStatus=="4"; cStatus := 'BR_LARANJA'
	
	EndCase
Return cStatus

//-------------------------------------------------------------------
/*/{Protheus.doc} TMA153MkUn()
description Função para marcar/desmarcar um único registro
@author  Gustavo Krug
@since   01/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function TMA153MkUn()
Local aArea := GetArea()
    
	DL8->(DbSetOrder(1))
	If DL8->(MsSeek(xFilial("DL8") + DL8->DL8_COD + DL8->DL8_SEQ ))
		RecLock("DL8",.F.)
		If DL8->DL8_STATUS != "1" .And. Vazio(DL8->DL8_MARK)
			DL8->DL8_MARK := ''
		Else
			DL8->DL8_MARK := IIF(Vazio(DL8->DL8_MARK), oBrwDeman:Mark(), '')
		EndIf
		MsUnlock()
	EndIf
	RestArea(aArea)		
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} T153ABACRT()
@description Trativa ao trocar de aba Demandas / Contrato de demanda 
@author  Ruan Ricardo Salvador
@since   18/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function T153ABACRT()
	DL7->(dbSetOrder(1))
	DL7->(dbGoTop())
	oBrwCrtDmd:Refresh(.T.) 
Return