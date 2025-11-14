#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE FONTE "TMSXCPL4"
#DEFINE IDMODELO "TMSXCPL4_DJU"
#DEFINE DESCRICAO "Rota para viagem CPL"
/*/{Protheus.doc} TMSXCPL4
	Responsável por configurar um de-para facilitado de localização de rota a partir de dados da viagem intermediária, Modelo 2
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL4()
	Local oBrowse
	
	If !OMSXCPL1AT(.T.)
		Return
	EndIf

	NEW MODEL ;
	TYPE        	2    ;
	DESCRIPTION 	DESCRICAO ;
	BROWSE      	oBrowse          ;
	SOURCE      	FONTE    ;
	MENUDEF 		FONTE ;
	MODELID     	IDMODELO      ;
	MASTER      	"DJU"            ;
	HEADER      	{ 'DJU_PRIOR' } ;
	Relation      	{ { 'DJU_FILIAL', 'xFilial( "DJU" )' }, { 'DJU_PRIOR', 'DJU_PRIOR' } } ;  
	UniqueLine		{ 'DJU_CPLREG', 'DJU_CPLTS', 'DJU_CPLREG', 'DJU_CPLTP', 'DJU_CPLZT', 'DJU_CPLCLA', 'DJU_CPLORI', 'DJU_TMSTPS', 'DJU_TMSFO', 'DJU_TMSFD', 'DJU_ROTA'  } ;
	OrderKey		DJU->( IndexKey( 1 ) ) ;
	PRIMARY KEY     {'DJU_PRIOR','DJU_SEQ'};
	COMMIT			{|oModel| TMSXCPL4CMT(oModel)}
	
Return

Static Function Menudef()

	Private aRotina := {}
	
	ADD OPTION aRotina TITLE "Pesquisar"		ACTION "AxPesqui"        	OPERATION 1 ACCESS 0
	ADD OPTION aRotina TITLE "Visualizar"		ACTION "VIEWDEF.TMSXCPL4"	OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"			ACTION "VIEWDEF.TMSXCPL4"	OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"			ACTION "VIEWDEF.TMSXCPL4"	OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluír"			ACTION "VIEWDEF.TMSXCPL4"	OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE "Testar"			ACTION "TMSXCPL4TST()"		OPERATION 4 ACCESS 0 DISABLE MENU
	
Return aRotina
/*/{Protheus.doc} TMSXCPL4TST
	Realiza o teste de um conjunto de dados.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param _oRota,TMSXCPL4_ROTAS , Uma instancia da classe TMSXCPL4_ROTAS, utilizado para pré-carregar dados, normalmente vindo da viagem intermediária.
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL4TST(_oRota)
	Local oButton1
	Local oButton2
	Local oButton3
	Local oButton4
	Local oGet1
	Local oGet2
	Local oGet3
	Local oGet4
	Local oGet5
	Local oGet6
	Local oGet7
	Local oGet8
	Local oGet9
	Local oPanel1
	Local oPanel10
	Local oPanel11
	Local oPanel12
	Local oPanel13
	Local oPanel14
	Local oPanel15
	Local oPanel16
	Local oPanel17
	Local oPanel18
	Local oPanel19
	Local oPanel2
	Local oPanel20
	Local oPanel21
	Local oPanel22
	Local oPanel23
	Local oPanel24
	Local oPanel3
	Local oPanel4
	Local oPanel5
	Local oPanel6
	Local oPanel7
	Local oPanel8
	Local oPanel9
	Private oRota
	Private oWBrowse1
	Private oPanel25
	Private aWBrowse1 := {{"","","","",0}}
	Static oDlgCPL4

	If !Empty(_oRota)
		oRota := _oRota
	Else
		oRota := TMSXCPL4_ROTAS():New()
		oRota:CPLREG := DJU->DJU_CPLREG
		oRota:CPLTS  := DJU->DJU_CPLTS 
		oRota:CPLTP  := DJU->DJU_CPLTP 
		oRota:CPLZT  := DJU->DJU_CPLZT 
		oRota:CPLCLA := DJU->DJU_CPLCLA
		oRota:CPLORI := DJU->DJU_CPLORI
		oRota:TMSTPS := DJU->DJU_TMSTPS
		oRota:TMSFO  := DJU->DJU_TMSFO 
		oRota:TMSFD  := DJU->DJU_TMSFD
	EndIf
	
	 
 DEFINE MSDIALOG oDlgCPL4 TITLE "Rotas para viagem" FROM 000, 000  TO 600, 423 COLORS 0, 16777215 PIXEL

    @ 000, 000 MSPANEL oPanel1 SIZE 211, 097 OF oDlgCPL4 COLORS 0, 16777215 
    @ 005, 000 MSPANEL oPanel2 SIZE 005, 092 OF oPanel1 COLORS 0, 16777215 
    @ 000, 000 MSPANEL oPanel3 SIZE 211, 005 OF oPanel1 COLORS 0, 16777215 
    @ 005, 206 MSPANEL oPanel4 SIZE 005, 092 OF oPanel1 COLORS 0, 16777215 
    @ 005, 005 MSPANEL oPanel5 SIZE 075, 092 OF oPanel1 COLORS 0, 16777215 RAISED
    @ 000, 000 MSPANEL oPanel6 PROMPT "Regional CPL" SIZE 074, 007 OF oPanel5 COLORS 0, 16777215 
    @ 008, 000 MSPANEL oPanel7 SIZE 074, 010 OF oPanel5 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet1 VAR oRota:CPLREG SIZE 074, 010 OF oPanel7 COLORS 0, 16777215 PIXEL
    @ 018, 000 MSPANEL oPanel8 PROMPT "Tipo Serviço CPL" SIZE 074, 007 OF oPanel5 COLORS 0, 16777215 
    @ 026, 000 MSPANEL oPanel9 SIZE 074, 010 OF oPanel5 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet2 VAR oRota:CPLTS SIZE 074, 010 OF oPanel9 COLORS 0, 16777215 PIXEL
    @ 036, 000 MSPANEL oPanel10 PROMPT "Tipo de Pedido CPL" SIZE 074, 007 OF oPanel5 COLORS 0, 16777215 
    @ 044, 000 MSPANEL oPanel11 SIZE 074, 010 OF oPanel5 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet3 VAR oRota:CPLTP SIZE 074, 010 OF oPanel11 COLORS 0, 16777215 PIXEL
    @ 054, 000 MSPANEL oPanel12 PROMPT "Zona Transporte CPL" SIZE 074, 007 OF oPanel5 COLORS 0, 16777215 
    @ 062, 000 MSPANEL oPanel13 SIZE 074, 010 OF oPanel5 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet4 VAR oRota:CPLZT SIZE 074, 010 OF oPanel13 COLORS 0, 16777215 PIXEL
    @ 072, 000 MSPANEL oPanel14 PROMPT "Classificação Viagem CPL" SIZE 074, 007 OF oPanel5 COLORS 0, 16777215 
    @ 080, 000 MSPANEL oPanel15 SIZE 074, 010 OF oPanel5 COLORS 0, 16777215
    @ 000, 000 MSGET oGet5 VAR oRota:CPLCLA SIZE 074, 010 OF oPanel15 COLORS 0, 16777215 PIXEL
    @ 005, 080 MSPANEL oPanel16 SIZE 075, 092 OF oPanel1 COLORS 0, 16777215 RAISED
    @ 000, 000 MSPANEL oPanel17 PROMPT "Fonte Dados CPL" SIZE 074, 007 OF oPanel16 COLORS 0, 16777215 
    @ 008, 000 MSPANEL oPanel18 SIZE 074, 010 OF oPanel16 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet6 VAR oRota:CPLORI SIZE 074, 010 OF oPanel18 COLORS 0, 16777215 PIXEL
    @ 018, 000 MSPANEL oPanel19 PROMPT "Tipo Serviço TMS" SIZE 074, 007 OF oPanel16 COLORS 0, 16777215 
    @ 026, 000 MSPANEL oPanel20 SIZE 074, 010 OF oPanel16 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet7 VAR oRota:TMSTPS SIZE 074, 010 OF oPanel20 COLORS 0, 16777215 PIXEL
    @ 036, 000 MSPANEL oPanel21 PROMPT "Filial Origem TMS" SIZE 074, 007 OF oPanel16 COLORS 0, 16777215 
    @ 044, 000 MSPANEL oPanel22 SIZE 074, 010 OF oPanel16 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet8 VAR oRota:TMSFO SIZE 074, 010 OF oPanel22 COLORS 0, 16777215 PIXEL
    @ 054, 000 MSPANEL oPanel23 PROMPT "Filial Destino TMS" SIZE 074, 007 OF oPanel16 COLORS 0, 16777215 
    @ 062, 000 MSPANEL oPanel24 SIZE 074, 010 OF oPanel16 COLORS 0, 16777215 
    @ 000, 000 MSGET oGet9 VAR oRota:TMSFD SIZE 074, 010 OF oPanel24 COLORS 0, 16777215 PIXEL
    @ 010, 160 BUTTON oButton1 PROMPT "Testar" SIZE 046, 015 OF oPanel1 ACTION Tmsxcpl4Act() PIXEL
    @ 030, 160 BUTTON oButton2 PROMPT "Incluir" SIZE 046, 015 OF oPanel1 ACTION Tmsxcpl4Inc() PIXEL 
    @ 050, 160 BUTTON oButton3 PROMPT "Alterar" SIZE 046, 015 OF oPanel1 ACTION Tmsxcpl4Alt() PIXEL
    @ 070, 160 BUTTON oButton4 PROMPT "Fechar" SIZE 046, 015 OF oPanel1 ACTION oDlgCPL4:End() PIXEL
    @ 097, 000 MSPANEL oPanel25 SIZE 211, 202 OF oDlgCPL4 COLORS 0, 16777215 
    MostraBrwTst()

    // Don't change the Align Order 
    oPanel2:Align := CONTROL_ALIGN_LEFT
    oPanel3:Align := CONTROL_ALIGN_TOP
    oPanel4:Align := CONTROL_ALIGN_RIGHT
    
    oPanel6:Align := CONTROL_ALIGN_TOP
    oPanel7:Align := CONTROL_ALIGN_TOP
    oPanel8:Align := CONTROL_ALIGN_TOP
    oPanel9:Align := CONTROL_ALIGN_TOP
    oPanel10:Align := CONTROL_ALIGN_TOP
    oPanel11:Align := CONTROL_ALIGN_TOP
    oPanel12:Align := CONTROL_ALIGN_TOP
    oPanel13:Align := CONTROL_ALIGN_TOP
    
   
    oPanel17:Align := CONTROL_ALIGN_TOP
    oPanel18:Align := CONTROL_ALIGN_TOP
    oPanel19:Align := CONTROL_ALIGN_TOP
    oPanel20:Align := CONTROL_ALIGN_TOP
    oPanel21:Align := CONTROL_ALIGN_TOP
    oPanel22:Align := CONTROL_ALIGN_TOP
    oPanel23:Align := CONTROL_ALIGN_TOP
    oPanel24:Align := CONTROL_ALIGN_TOP
    
    oPanel5:Align := CONTROL_ALIGN_LEFT
    oPanel16:Align := CONTROL_ALIGN_LEFT
    oPanel1:Align := CONTROL_ALIGN_TOP
    oPanel25:Align := CONTROL_ALIGN_ALLCLIENT
    oWBrowse1:Align := CONTROL_ALIGN_ALLCLIENT
    oGet9:Align := CONTROL_ALIGN_ALLCLIENT
    oGet8:Align := CONTROL_ALIGN_ALLCLIENT
    oGet7:Align := CONTROL_ALIGN_ALLCLIENT
    oGet6:Align := CONTROL_ALIGN_ALLCLIENT
    oGet5:Align := CONTROL_ALIGN_ALLCLIENT
    oGet4:Align := CONTROL_ALIGN_ALLCLIENT
    oGet3:Align := CONTROL_ALIGN_ALLCLIENT
    oGet2:Align := CONTROL_ALIGN_ALLCLIENT
    oGet1:Align := CONTROL_ALIGN_ALLCLIENT

  ACTIVATE MSDIALOG oDlgCPL4 CENTERED
  
  oRota:Destroy()
Return
/*/{Protheus.doc} Tmsxcpl4Act
	Testa os dados digitados, listando as rotas compatíveis
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function Tmsxcpl4Act()
	Local aRotas := oRota:Listar()
	Local nX
	aSize(aWBrowse1,0)
	
	If Len(aRotas) == 0
		aWBrowse1 := {{"","","","",0}}
	Else
		For nX := 1 To Len(aRotas)
			aAdd(aWBrowse1,{aRotas[nX][5],aRotas[nX][2],aRotas[nX][1],aRotas[nX][3],aRotas[nX][4]})
		Next nX
	EndIf
	
	oWBrowse1:SetArray(aWBrowse1)
	oWBrowse1:bLine := {||{;
      aWBrowse1[oWBrowse1:nAt,1],;
      aWBrowse1[oWBrowse1:nAt,2],;
      aWBrowse1[oWBrowse1:nAt,3],;
      aWBrowse1[oWBrowse1:nAt,4];
    }}
    oWBrowse1:Refresh()
	
Return .T.
/*/{Protheus.doc} Tmsxcpl4Inc
	Função responsável por utilizar os dados presente no objeto para abrir inserção facilitada de um unico item.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param _oRota,TMSXCPL4_ROTAS , Instancia da classe
@example
(examples)
@see (links_or_references)
/*/
Function Tmsxcpl4Inc(_oRota)
	Local oModel := FwLoadModel("TMSXCPL5")
	Local nOk := 1
	Local oModelBkp := FwModelActive()
	Local oViewBkp := FwViewActive()
	Static aCoors := FWGetDialogSize(oMainWnd)
	Private aData
	Default _oRota := oRota
	aData := {{"DJU_CPLREG",_oRota:CPLREG},;
				{"DJU_CPLTS",_oRota:CPLTS},; 
				{"DJU_CPLTP",_oRota:CPLTP},; 
				{"DJU_CPLZT",_oRota:CPLZT},; 
				{"DJU_CPLCLA",_oRota:CPLCLA},;
				{"DJU_CPLORI",_oRota:CPLORI},;
				{"DJU_TMSTPS",_oRota:TMSTPS},;
				{"DJU_TMSFO",_oRota:TMSFO},; 
				{"DJU_TMSFD",_oRota:TMSFD}}
	
	oModel:SetActivate({|oMdl|XCPL4Load(oMdl:GetModel("TMSXCPL5_DJU"),aData)})
	oModel:SetOperation(3)
	If oModel:Activate()
		nOk := FWExecView("Rota para viagem CPL", "TMSXCPL5", 3, ,{||.T.} , , , , , , , oModel)
	EndIf
Return nOk != 1 //Clicou em cancelar
/*/{Protheus.doc} Tmsxcpl4Inc
	Função responsável por alterar os dados presente no item apresentado da lista
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function Tmsxcpl4Alt()
	Local aAreaDJU := DJU->(GetArea())
	If aWBrowse1[oWBrowse1:nAt,5] != 0
		DJU->(dbGoTo(aWBrowse1[oWBrowse1:nAt,5]))
		FwExecView("Rota para viagem CPL", "TMSXCPL4", 4)
	EndIf
	RestArea(aAreaDJU)
Return 

/*/{Protheus.doc} MostraBrwTst
	Responsável por desenhar a listagem dos itens.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//------------------------------------------------ 
Static Function MostraBrwTst()
//------------------------------------------------ 

    @ 000, 000 LISTBOX oWBrowse1 Fields HEADER "Coincidências","Prioridade","Sequência","Rota" SIZE 210, 201 OF oPanel25 PIXEL ColSizes 50,50
    oWBrowse1:lDisablePaint := .F.
    
    oWBrowse1:SetArray(aWBrowse1)
    oWBrowse1:bLine := {||{;
      aWBrowse1[oWBrowse1:nAt,1],;
      aWBrowse1[oWBrowse1:nAt,2],;
      aWBrowse1[oWBrowse1:nAt,3],;
      aWBrowse1[oWBrowse1:nAt,4];
    }}
    
    
    oWBrowse1:bLDblClick := {||oWBrowse1:DrawSelect()}

Return
/*/{Protheus.doc} XCPL4Load
	Facilita o carregamento de dados de um array para um FwFormGridModel
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param oModel, object, Instancia de um objeto FwFormGridModel
@param aTab, array, Array com dados para adicionar na FwFormGridModel.
@example
(examples)
@see (links_or_references)
/*/
Function XCPL4Load(oModel,aTab)
	Local nX
	Local nY
	
	If Len(aTab) > 0
		If ValType(aTab[1][1]) == "A"
			For nX := 1 To Len(aTab)
				If nX > 1
					oModel:AddLine()
				EndIf
				For nY := 1 To Len(aTab[nX])
					If !oModel:SetValue(aTab[nX][nY][1],aTab[nX][nY][2])
						Return .F.
					EndIf
				Next nY
			Next nX
		Else
			For nX := 1 To Len(aTab)
				If !oModel:SetValue(aTab[nX][1],aTab[nX][2])
					Return .F.
				EndIf
			Next nX	
		EndIf
	EndIf
Return
/*/{Protheus.doc} TMSXCPL4CMT
	Responsável por gravar e confirmar a reserva de numeração.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@param oModel, object, oModel
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCPL4CMT(oModel)
	Local lRet := FwFormCommit(oModel)
	
	If lRet
		While ( GetSx8Len() > 0 )
			ConfirmSX8()
		Enddo
	Else
		While ( GetSx8Len() > 0 )
			RollBackSX8()
		Enddo
	EndIf
Return lRet
/*/{Protheus.doc} TMSXCPL4_ROTAS
	Responsável por listar as rotas compatíveis com os atributos passados e retorna a rota recomendada, conforme cadastrado pelo usuário.
@author siegklenes.beulke
@since 30/08/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
CLASS TMSXCPL4_ROTAS
	DATA CPLREG //Regional CPL
	DATA CPLTS  //Tp Serv CPL
	DATA CPLTP  //Tp Ped CPL
	DATA CPLZT  //Zona Transp
	DATA CPLCLA //Classif CPL
	DATA CPLORI //Fonte Dados
	DATA TMSTPS //Tp Serv TMS
	DATA TMSFO  //Fil Ori TMS
	DATA TMSFD  //Fil Des TMS
	DATA _lOpened
	DATA _cAlias
	DATA aRotas
	METHOD NEW()
	METHOD LISTAR()
	METHOD GETROTA()
	METHOD DESTROY()
	METHOD Limpar()
ENDCLASS

METHOD DESTROY() CLASS TMSXCPL4_ROTAS
	::Limpar()
	If ::_lOpened
		(::_cAlias)->(dbCloseArea())
		::_lOpened := .F.
	EndIf
Return

METHOD Limpar() CLASS TMSXCPL4_ROTAS
	::CPLREG := ""
	::CPLTS  := ""
	::CPLTP  := ""
	::CPLZT  := ""
	::CPLCLA := ""
	::CPLORI := ""
	::TMSTPS := ""
	::TMSFO  := ""
	::TMSFD  := ""
	aSize(::aRotas,0)
Return

METHOD NEW() CLASS TMSXCPL4_ROTAS
	::aRotas := {}
	::_cAlias := GetNextAlias()
	::_lOpened := .F.
	::Limpar() 
Return Self

METHOD LISTAR() CLASS TMSXCPL4_ROTAS
	Local cQuery := ""
	Local nHits := 0
	Local nX
	aSize(::aRotas,0) 
	// Na query, colocar os novos campos de pesquisa entre DJU_CPLREG e DJU_TMSFD
	cQuery += "SELECT DJU_SEQ, DJU_PRIOR, DJU_CPLREG, DJU_CPLTS, DJU_CPLTP, DJU_CPLZT, DJU_CPLCLA, DJU_CPLORI, DJU_TMSTPS, DJU_TMSFO, DJU_TMSFD, DJU_ROTA, R_E_C_N_O_ DJURECNO"
	cQuery += " FROM " + RetSqlName("DJU")
	cQuery += " WHERE D_E_L_E_T_ = ''"
	cQuery += " AND DJU_FILIAL = '" + xFilial("DJU") + "'"
	cQuery += " AND DJU_ROTA <> ''"
	cQuery += " AND (DJU_CPLREG = '*' OR DJU_CPLREG = '" + ::CPLREG  + "')"
	cQuery += " AND (DJU_CPLTS  = '*' OR DJU_CPLTS  = '" + ::CPLTS   + "')"
	cQuery += " AND (DJU_CPLTP  = '*' OR DJU_CPLTP  = '" + ::CPLTP   + "')"
	cQuery += " AND (DJU_CPLZT  = '*' OR DJU_CPLZT  = '" + ::CPLZT   + "')"
	cQuery += " AND (DJU_CPLCLA = '*' OR DJU_CPLCLA = '" + ::CPLCLA  + "')"
	cQuery += " AND (DJU_CPLORI = '*' OR DJU_CPLORI = '" + ::CPLORI  + "')"
	cQuery += " AND (DJU_TMSTPS = '*' OR DJU_TMSTPS = '" + ::TMSTPS  + "')"
	cQuery += " AND (DJU_TMSFO  = '*' OR DJU_TMSFO  = '" + ::TMSFO   + "')"
	cQuery += " AND (DJU_TMSFD  = '*' OR DJU_TMSFD  = '" + ::TMSFD   + "')" 
	cQuery += " ORDER BY DJU_PRIOR"
	MpSysOpenQuery(cQuery,::_cAlias)
	::_lOpened := .T.
	While !(::_cAlias)->(Eof())
		nHits := 0
		For nX := (::_cAlias)->(FieldPos("DJU_CPLREG")) To (::_cAlias)->(FieldPos("DJU_TMSFD"))
			If AllTrim((::_cAlias)->(FieldGet(nX))) != '*'
				nHits++
			EndIf
		Next nX
		aAdd(::aRotas,{(::_cAlias)->DJU_SEQ,(::_cAlias)->DJU_PRIOR,(::_cAlias)->DJU_ROTA,(::_cAlias)->DJURECNO,nHits})
		(::_cAlias)->(dbSkip())
	EndDo
	ASORT(::aRotas, , , { | x,y | x[5] > y[5] .Or. ( x[5] == y[5] .And. x[2] < y[2] ) } )
Return ::aRotas

METHOD GETROTA() CLASS TMSXCPL4_ROTAS
	Local aRet := {"","",0}
	If Empty(::aRotas)
		::LISTAR()
	EndIf
	If !Empty(::aRotas)
		aRet := {::aRotas[1][1],::aRotas[1][3],::aRotas[1][4]}
	EndIf
Return aRet

Function TMSXCPL4VLD(xValue)
	Local cVar := ReadVar()
	Local oModel := FwModelActive()
	Local oModelData
	Local lRet := .F.
	
	If oModel != Nil
		If oModel:cID == "TMSXCPL4_DJU"
			oModelData := oModel:GetModel("TMSXCPL4_GRID")
		EndIf
		If oModel:cID == "TMSXCPL5_DJU"
			oModelData := oModel:GetModel("TMSXCPL5_DJU")
		EndIf
	EndIf
	
	If cVar == "M->DJU_ROTA"
		If oModelData != Nil
			lRet := (oModelData:GetValue("DJU_TMSTPS") == '*' .Or. Empty(xValue) .Or. OMSXCPL1VR(oModelData:GetValue("DJU_TMSTPS"),xValue))
		Else
			lRet := (M->DJU_TMSTPS == '*' .Or. Empty(xValue) .Or. OMSXCPL1VR(M->DJU_TMSTPS,xValue))
		EndIf
	ElseIf cVar == "M->DJU_TMSTPS"
		If oModelData != Nil
			lRet := (xValue == '*' .Or. Empty(oModelData:GetValue("DJU_ROTA")) .Or. OMSXCPL1VR(xValue,oModelData:GetValue("DJU_ROTA")))
		Else
			lRet := (xValue == "*" .Or. Empty(M->DJU_ROTA) .Or. OMSXCPL1VR(xValue,M->DJU_ROTA))
		EndIf
	EndIf
	
	If !lRet
		Help(,,'HELP',,'A rota não é compatível com o tipo de serviço informado',1,0)
	EndIf
	
Return lRet

/*/{Protheus.doc} TMSXCP4VFL
	Verifica se o usuário tem acesso à filial
@author siegklenes.beulke
@since 08/11/2016
@version undefined
@param cFil, characters, Filial a ser testada
@example
(examples)
@see (links_or_references)
/*/
Function TMSXCP4VFL(cFil)
Local aFil := GetBrwFils()
Local lRet := AllTrim(cFil) == '*' .Or. aScan(aFil, {|x| x == cFil}) > 0
If !lRet
	Help(,,'HELP',,'Filial informada não encontrada ou usuário não possui acesso',1,0)
EndIf
Return lRet 