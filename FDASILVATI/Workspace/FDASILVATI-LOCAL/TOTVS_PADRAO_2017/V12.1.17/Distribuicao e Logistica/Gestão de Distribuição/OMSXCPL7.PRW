#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "OMSXCPL7.CH"

Static aMarcados := {}
Static cViagens  := ""
Static cMSGLib   := STR0001 + chr(13) // "Não foi possível liberar a(s) seguinte(s) viagen(s)! "
Static cMSGGera  := STR0002 + chr(13) // "Não foi possível gerar a(s) seguinte(s) carga(s)! "
Static lMarcar   := .T.
Static oBrowse

Function OMSXCPL7()
	Local aAreaAnt := GetArea()
	
	oBrowse := FWMarkBrowse():New()
	oBrowse:SetAlias("DK0")
	oBrowse:SetMenuDef("OMSXCPL7")
	
	oBrowse:SetDescription(STR0003) // "Monitor de Cargas"
	oBrowse:AddStatusColumns({||OMS7Status(DK0->DK0_CARGER,"CARGA")}, {||OMS7Legend("CARGA")})	
	oBrowse:AddStatusColumns({||OMS7Status(DK0->DK0_SITINT,"VIAGEM")}, {||OMS7Legend("VIAGEM")})	 
 	oBrowse:SetFieldMark("DK0_MARK")
 	
 	oBrowse:SetCustomMarkRec({||OMSXSELECT()})
	oBrowse:SetAllMark({||OMSXMARK()})
	
	oBrowse:SetOnlyFields({;
	        'DK0_VIAGID',;
	        'DK0_VIAGID',;
	        'DK0_TRANSP',;
	        'DK0_IDCEST',;
	        'DK0_TIPVEI',;
	        'DK0_DESTIP',;
	        'DK0_PLACA',;
	        'DK0_ESTPLA',;
	        'DK0_DATINT',;
	        'DK0_HORINT',;
	        'DK0_CPLMSG',;
	        'DK0_CARGA';
    })
	
	oBrowse:Activate()
	
	RESTAREA(aAreaAnt)                                       
	oBrowse		:= Nil 
	
Return(Nil)

Static Function Menudef()
	Local aRotina := {}
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.OMSXCPL7" OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE STR0005 ACTION "OMSXCPL7L"        OPERATION 2 ACCESS 0 // "Liberar Viagem"  
	ADD OPTION aRotina TITLE STR0007 ACTION "OMSXCPL7G"        OPERATION 2 ACCESS 0 // "Gera Carga"
	ADD OPTION aRotina TITLE STR0008 ACTION "OMSXMARK"         OPERATION 2 ACCESS 0 // "Marcar/Desmarcar Todos"
	ADD OPTION aRotina TITLE STR0010 ACTION "OMSVIATOD"        OPERATION 2 ACCESS 0 // "Exibe todas"
	ADD OPTION aRotina TITLE STR0015 ACTION "OMSAtualiza"      OPERATION 2 ACCESS 0 // "Atualiza Dados"
Return aRotina

Static Function ModelDef()
Local oModel
Local oStDK0  := FWFormStruct(1, 'DK0')
Local oStDK1  := FWFormStruct(1, 'DK1')

oModel := MPFormModel():New("OMSXCPL7", /*bPre*/, /* bPost*/, /*bACommit*/, /*bCancel*/)

oModel:AddFields("FIELDS_DK0", Nil, oStDK0,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:AddGrid( "GRID_DK1"	, "FIELDS_DK0"	, oStDK1, /*bLinePre*/, /*bLinePos*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetRelation( 'GRID_DK1', ;
					{{'DK1_FILIAL', 'xFilial("DK0")'},;
					{'DK1_REGID',   'DK0_REGID'},;
 					{'DK1_VIAGID',  'DK0_VIAGID'}},;
 					DK1->(IndexKey(1))  )
 						
oModel:SetPrimaryKey({"DK0_FILIAL","DK0_REGID", "DK0_VIAGID"})

Return oModel

Static Function ViewDef()
Local oModel    := FWLoadModel("OMSXCPL7")
Local oStDK0    := FWFormStruct(2, 'DK0')
Local oStDK1    := FWFormStruct(2, 'DK1')
Local oView     := FWFormView():New()

oStDK0:RemoveField("DK0_MARK")
oStDK1:RemoveField("DK1_VIAGID")
oView:SetModel(oModel)

oView:AddField('VIEW_DK0',oStDK0,'FIELDS_DK0')
oView:AddGrid('VIEW_DK1',oStDK1,'GRID_DK1')

oView:CreateHorizontalBox( "MASTER", 45)
oView:SetOwnerView("VIEW_DK0", "MASTER")

oView:CreateHorizontalBox( "DETAIL", 55)
oView:SetOwnerView("VIEW_DK1", "DETAIL")

oView:EnableTitleView( "VIEW_DK0", STR0016 ) //"Viagem CockPit Logístico"
oView:EnableTitleView( "VIEW_DK1", STR0017 ) //"Itens da Viagem"

Return oView 

/*/{Protheus.doc} OMSXCPL7G
Essa rotina tem como objetivo chamar a geração da carga
@author amanda.vieira
@since 06/04/2018
@version version 2.0
@obs Quando a função for chamada por meio do JOB, é cessário que a tabela DK0 esteja posicionada
/*/
Function OMSXCPL7G()
Local cQuery    := ""
Local cAliasDK0 := ""

	If !(IsBlind()) //Geração via tela
		cQuery := "SELECT R_E_C_N_O_ RECNODK0"
		cQuery +=  " FROM "+RetSqlName('DK0')
		cQuery += " WHERE DK0_FILIAL = '"+xFilial('DK0')+"'
		cQuery +=   " AND DK0_MARK   = '"+oBrowse:Mark()+"'"
		cQuery +=   " AND DK0_CARGER <> '1'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cAliasDK0 := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAliasDK0, .F., .T.)
		If (cAliasDK0)->(EoF())
			MSGAlert(STR0011) // "Nenhum registro selecionado para a geração de carga!"
			lRet := .F.
		Else
			While (cAliasDK0)->(!EoF())
				DK0->(DbGoTo((cAliasDK0)->RECNODK0))
				GeraCarga()
				(cAliasDK0)->(DbSkip())
			EndDo
		EndIf
		(cAliasDK0)->(DbCloseArea())
	Else //Geração via job
		GeraCarga()
	EndIf
	
Return lRet

/*/{Protheus.doc} OMSXCPL7L
Esta rotina executa algumas validaçoes tais como OMSXDOCS que verifica se existe documento de saída
e se tudo tiver OK a função OMSXCPLENVIA é chamada para efetuar a liberação da viagem
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cRegId, cViagId
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPL7L(RegID, ViagID)
	Local aArea    := GetArea()
	Local lRet     := .T. 
	
	Local cMarca
	Local lMarca := .F.
	
	Default RegID  := ""
	Default ViagID := ""
	
	If IsBlind()
		dbSelectArea("DK0")
		If OMSXCPLENVIA("DK0",4,.F.,.F.)
			Reclock("DK0",.F.)
			DK0->DK0_SITINT  := "2"
			MsUnLock("DK0")
		Else 
			RecLock("DK0",.F.)
			DK0->DK0_SITINT := "3"
			MsUnLock()
		EndIf
		DK0->( dbCloseArea() )
	Else
		cMarca := oBrowse:Mark()
		lMarca := OMSSelec()
	
		If !(lMarca)
			MSGAlert(STR0011) // "Nenhum registro selecionado para a geração de carga!"
			Return .F.
		Else
			dbSelectArea("DK0")
		
			DK0->( dbGoTop())
		    
			while !(DK0->(Eof()))
				If ! Empty(DK0->DK0_MARK) .And. (DK0->DK0_SITINT != "2") .And. oBrowse:IsMark(cMarca)						
					If OMSXCPLENVIA("DK0",4,.F.,.F.)
						Reclock("DK0",.F.)
						DK0->DK0_SITINT  := "2"
						DK0->DK0_MARK    := ""
						MsUnLock("DK0")
					Else
						cViagens += RTRIM(DK0->DK0_VIAGID) + " " + Chr(13)
					EndIf
				Else
					If ! Empty(DK0->DK0_MARK) .And. oBrowse:IsMark(cMarca) 
						cViagens += RTRIM(DK0->DK0_VIAGID) + " " + Chr(13)
					EndIf		
				EndIf
				
				DK0->( dbSkip() )
			EndDo
			
			DK0->( dbCloseArea() )
			
			If ! Empty(cViagens)
				MSGAlert(cMSGLib + cViagens)
				cViagens := ""
			EndIf
			
		EndIf
	EndIf
	
	RESTAREA(aArea)
	
Return lRet

/*/{Protheus.doc} OMS200Ped
Faz a consulta e retorna o numero de pedido 
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cRegId, cViagId
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMS200Ped(cRegId, cViagId)
	Local aArea    := GetArea()
	Local cQuery  := ""
	Local cAlsDK1 := ""
	Local cPedido := ""
     
	cQuery := " SELECT DK1_PEDIDO "
	cQuery += "   FROM " + RetSqlName( "DK1" )
	cQuery += "  WHERE DK1_FILIAL='" + xFilial( "DK1" ) + "'"
	cQuery += "    AND DK1_REGID = '" + cRegId + "'"
	cQuery += "    AND DK1_VIAGID = '" + cViagId + "'"
	cQuery += "    AND D_E_L_E_T_ = ' '"
     
	cAlsDK1 := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAlsDK1, .F., .T.)
    
	cPedido := TRIM((cAlsDK1)->DK1_PEDIDO)
     
	(cAlsDK1)->(dbCloseArea())
    
	RESTAREA(aArea)
Return cPedido

/*/{Protheus.doc} OMSXMARK
Esta rotina permite marcar e desmarcar todos os registros não liberados na tela 
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param param
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXMARK()
	Local cMark := oBrowse:Mark()
	Local aAreaDK0 := GetArea()
	
	DK0->(DbSetOrder(1))
	DK0->(DbGoTop())
	
	While !DK0->(Eof())
		If DK0->(MSseek(xFilial("DK0") + DK0->DK0_REGID + DK0->DK0_VIAGID))
		     If (DK0->DK0_SITINT != "5") .And. (DK0->DK0_SITINT != "6") 
			     If (DK0->DK0_SITINT != "2") .Or. (DK0->DK0_CARGER != "1")
			         RecLock("DK0",.F.)
					 DK0->DK0_MARK := If(lMarcar,cMark,"")
					 MsUnlock()
				 EndIf
			 EndIf
		EndIf
		DK0->(dbSkip())
	EndDo
	
	DK0->(dbCloseArea())
	RestArea(aAreaDK0)
	lMarcar := !lMarcar
Return(Nil)

/*/{Protheus.doc} OMSXSELECT
Esta rotina permite marcar e desmarcar todos os registros não liberados na tela 
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param param
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/
Function OMSXSELECT()
	Local aAreaAnt := GetArea()
	Local cMark := oBrowse:Mark()
    
	DK0->(DbSetOrder(1))
	If DK0->(MSseek(xFilial("DK0") + DK0->DK0_REGID + DK0->DK0_VIAGID))
	     If (DK0->DK0_SITINT != "5") .And. (DK0->DK0_SITINT != "6") 
		     If (DK0->DK0_SITINT != "2") .Or. (DK0->DK0_CARGER != "1")
		         RecLock("DK0",.F.)
				 DK0->DK0_MARK := If(lMarcar,cMark,"")
				 MsUnlock()
			 EndIf
		 EndIf
	EndIf
	RESTAREA(aAreaAnt)
	lMarcar := !lMarcar

Return(Nil)
/*/{Protheus.doc} OMSXDOCS
Esta função verifica se ja foi gerado documento para a viagem passando como paramento a viagem e o pedido
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cViagID, cPedido
@return T - Existe Doc Saída ou F - Não Existe Doc Saída
@example
(examples)
@see (links_or_references)
/*/
Function OMSXDOCS(cViagID, cPedido)
	Local aArea  := GetArea()
	Local lRet   := .F.
	Local cQuery := "" 
	Local cAls   := ""
    
	cQuery := " SELECT DISTINCT DAI_NFISCA FROM " + RetSqlName("DAI")
	cQuery += " INNER JOIN " + RetSqlName("DK1")
	cQuery += " ON DAI_PEDIDO    =  DK1_PEDIDO " 
	cQuery += " WHERE DK1_FILIAL =  '" + xFilial("DK1") + "' "
	cQuery += " AND  DK1_VIAGID  =  '" + cViagID + "' "
	cQuery += " AND  DK1_PEDIDO  =  '" + cPedido + "' "
	cQuery += " AND  DAI_NFISCA  <> ' ' "
	cQuery := ChangeQuery( cQuery ) 

	cAls := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAls, .F., .T.)
    
	If !(Empty( (cAls)->DAI_NFISCA ))
		lRet := .T.
	EndIf
    
	(cAls)->(dbCloseArea()) 
	RESTAREA(aArea)
Return lRet

/*/{Protheus.doc} OMSCARGER
Esta função verifica se ja foi gerada a carga
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param cViagID
@return T - Carga Gerada ou F - Carga não gerada
@example
(examples)
@see (links_or_references)
/*/
Function OMSCARGER(cViagID)
	Local aArea  := GetArea()
	Local lRet   := .F.
	Local cQuery := "" 
	Local cAls   := ""
    
	cQuery := " SELECT DISTINCT DK0_CARGER FROM " + RetSqlName("DK0")
	cQuery += " WHERE DK0_FILIAL =  '" + xFilial("DK0") + "' "
	cQuery += " AND  DK0_VIAGID  =  '" + cViagID + "' "
	cQuery += " AND  D_E_L_E_T_  = ' ' "
	cQuery := ChangeQuery( cQuery ) 

	cAls := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)), cAls, .F., .T.)
    
	If((cAls)->(DK0_CARGER) == "1")
		lRet := .T.
	EndIf
    
	(cAls)->(dbCloseArea()) 
	RESTAREA(aArea)
Return lRet
/*/{Protheus.doc} OMSVIATOD
Esta função exibe todos os registros na tela  
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param lRetorno
@return 
@example
(examples)
@see (links_or_references)
/*/
Function OMSVIATOD()
	oBrowse:SetFilterDefault( "DK0_CARGER=='1' .Or. DK0_CARGER=='2' .Or. DK0_CARGER=='3' " )
Return(Nil)

/*/{Protheus.doc} OMSSelec
Esta função verifica se pelo menos um registro esta selecionado  
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param lRetorno
@return T - Existe registro selecionado ou F - Nenhum registro selecionado
@example
(examples)
@see (links_or_references)
/*/
Function OMSSelec()
	Local aArea       := GetArea() 
	Local lRetorno    := .F.
	Local cMarca      := oBrowse:Mark()
   
	dbSelectArea("DK0")
	DK0->( dbGoTop() )

	While !(DK0->( EOF() ))
           
		If (oBrowse:IsMark(cMarca))
			lRetorno := .T.
		EndIf
		
		DK0->( dbSkip() ) 	
	EndDo
		
	DK0->(dbCloseArea())
	RESTAREA(aArea)
Return lRetorno

/*/{Protheus.doc} OMSAtualiza
Esta função atualiza os dados da grid
@author Mohamed S B Djalo
@since 22/11/2016
@version version
@param 
@return 
@example
(examples)
@see (links_or_references)
/*/
Function OMSAtualiza()
    oBrowse:Refresh(.T.)
    oBrowse:GoBottom(.T.)
Return(Nil)

/*/{Protheus.doc} OMS7Legend
Esta função tem como objetivo, construir a legenda para os campos carga e a viagem.
@author Mohamed S B Djalo
@since 02/01/2017
@version version
@param  cTipo
@return 
@example
(examples)
@see (links_or_references)
/*/
Static Function OMS7Legend(cTipo)

Local oLegend  :=  FWLegend():New()

	If cTipo == "CARGA"
		oLegend:Add("","BR_VERMELHO",  STR0012 ) // "Carga Gerada"
		oLegend:Add("","BR_AMARELO",   STR0013 ) // "Carga não gerada"
	ElseIf cTipo == "VIAGEM"
		oLegend:Add("","BR_BRANCO",    STR0018 ) // "Recebida"
		oLegend:Add("","BR_CINZA",     STR0019 ) // "Aguardando liberação"
		oLegend:Add("","BR_VERDE",     STR0014 ) // "Viagem Liberada"
		oLegend:Add("","BR_VERMELHO",  STR0020 ) // "Falha liberação"
		oLegend:Add("","BR_MARROM",    STR0021 ) // "Reprogramada"
		oLegend:Add("","BR_PRETO",     STR0022 ) // "Cancelada"
		oLegend:Add("","BR_AMARELO",   STR0023 ) // "Rejeitada"
	EndIf
	
	oLegend:Activate()
	oLegend:View()
	oLegend:DeActivate()
	
Return

/*/{Protheus.doc} OMS7Status
Função retorna as cores conforme o status do registro para tanto para carga e tanto para a viagem
@author Mohamed S B Djalo
@since 02/01/2017
@version version
@param cStatus, cTipo
@return cStatus
@example
(examples)
@see (links_or_references)
/*/
Static Function OMS7Status(cStatus, cTipo)
	If cTipo == "CARGA"
		If (cStatus=="1")
			cStatus := 'BR_VERMELHO'
		ElseIf (cStatus=="2")
			cStatus := 'BR_AMARELO' 
		EndIf
	ElseIf cTipo == "VIAGEM" 
		If (cStatus=="0")
			cStatus := 'BR_BRANCO'
		ElseIf (cStatus=="1")
			cStatus := 'BR_CINZA' 
		ElseIf (cStatus=="2")
			cStatus := 'BR_VERDE' 
		ElseIf (cStatus=="3")
			cStatus := 'BR_VERMELHO' 
		ElseIf (cStatus=="4")
			cStatus := 'BR_MARROM' 
		ElseIf (cStatus=="5")
			cStatus := 'BR_PRETO' 
		ElseIf (cStatus=="6")
			cStatus := 'BR_AMARELO' 
		End
	EndIf  
	
Return cStatus 

/*/{Protheus.doc} GeraCarga
Essa rotina tem como objetivo gerar a carga via execução automática da rotina OMSA200
@author amanda.vieira
@since 06/04/2018
@version version 1.0
@obs Necessário que a tabela DK0 e DAI esteja posicionada
/*/

Static Function GeraCarga()
Local lRet      := .T.
Local lTransp   := DAK->( FieldPos( "DAK_TRANSP" ) ) > 0
Local lCdTpOp   := DAK->( FieldPos( "DAK_CDTPOP" ) ) > 0
Local lCdClFr   := DAK->( FieldPos( "DAK_CDCLFR" ) ) > 0
Local cQuery    := ""
Local cAliasQry := ""
Local cAliasPed := ""
Local cAliasVeic:= ""
Local cCliAnt   := ""
Local cLojaAnt  := ""
Local cFilCarga := ""
Local cCodCarga := ""
Local cTipOper  := ""
Local cClasFrete:= ""
Local cCaminhao := ""
Local cMotorist := ""
Local cAjuda1   := ""
Local cAjuda2   := ""
Local cAjuda3   := ""
Local nSeqInc   := SuperGetMV("MV_OMSENTR" ,.F.,5)
Local nSequen   := 0
Local nDAIpeso  := 0
Local nDAIvolume:= 0
Local nDAKpeso  := 0
Local nDAKvolume:= 0
Local nDAKvalor := 0
Local nPtEntrega:= 0
Local cRegId    := DK0->DK0_REGID
Local cViagId   := DK0->DK0_VIAGID
Local cTransp   := DK0->DK0_TRANSP
Local cPlaca    := DK0->DK0_PLACA
	
	Begin Transaction
		//Carrega informações da placa
		If !Empty(cPlaca)
			cQuery := " SELECT DA3.DA3_COD,"
			cQuery +=        " DA3.DA3_MOTORI,"
			cQuery +=        " DA4.DA4_AJUDA1,"
			cQuery +=        " DA4.DA4_AJUDA2,"
			cQuery +=        " DA4.DA4_AJUDA3"
			cQuery +=   " FROM "+RetSqlName('DA3')+" DA3"
			cQuery +=  " INNER JOIN "+RetSqlName('DA4')+" DA4"
			cQuery +=     " ON DA4.DA4_FILIAL = '"+xFilial('DA4')+"'"
			cQuery +=    " AND DA4.DA4_COD = DA3.DA3_MOTORI"
			cQuery +=    " AND DA4.D_E_L_E_T_ = ' '"
			cQuery +=  " WHERE DA3.DA3_FILIAL = '"+xFilial('DA3')+"'"
			cQuery +=    " AND DA3.DA3_PLACA  = '"+PadR(cPlaca, TamSx3("DA3_PLACA")[1])+"'"
			cQuery +=    " AND DA3.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasVeic := GetNextAlias()
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasVeic, .F., .T.)
			If (cAliasVeic)->(!EoF())
				cCaminhao := (cAliasVeic)->DA3_COD
				cMotorist := (cAliasVeic)->DA3_MOTORI
				cAjuda1   := (cAliasVeic)->DA4_AJUDA1
				cAjuda2   := (cAliasVeic)->DA4_AJUDA2
				cAjuda3   := (cAliasVeic)->DA4_AJUDA3
			EndIf
			(cAliasVeic)->(DbCloseArea())
		EndIf
		//Carrega informações fora do reclock
		cFilCarga := xFilial('DAK')
		cCodCarga := GetSx8Num("DAK","DAK_COD")
		cTipOper  := SuperGetMv("MV_CDTPOP",.F.,"")
		cClasFrete:= SuperGetMv("MV_CDCLFR",.F.,"")
		//Grava carga
		RecLock("DAK",.T.)
		DAK->DAK_FILIAL := cFilCarga
		DAK->DAK_COD    := cCodCarga
		DAK->DAK_SEQCAR := "01"
		DAK->DAK_ROTEIR := "999999"
		DAK->DAK_DATA   := dDataBase
		If lTransp
			DAK->DAK_TRANSP := cTransp
		EndIf
		DAK->DAK_VIAROT := cViagId
		If lCdTpOp
			DAK->DAK_CDTPOP := cTipOper
		EndIf
		If lCdClFr
			DAK->DAK_CDCLFR := cClasFrete
		EndIf
		DAK->DAK_HORA   := Time()
		DAK->DAK_HRSTAR := Time()
		DAK->DAK_FEZNF  := "2"
		DAK->DAK_ACECAR := "2"
		DAK->DAK_ACEVAS := "2"
		DAK->DAK_ACEFIN := "2"
		DAK->DAK_FLGUNI := "2"
		DAK->DAK_JUNTOU := "MANUAL"
		If !Empty(cPlaca)
			DAK->DAK_CAMINH := cCaminhao
			DAK->DAK_MOTORI := cMotorist
			DAK->DAK_AJUDA1 := cAjuda1
			DAK->DAK_AJUDA2 := cAjuda2
			DAK->DAK_AJUDA3 := cAjuda3
		EndIf
		DAK->(MsUnlock())
		If __lSX8
			ConfirmSX8()
		EndIf
		//Realiza graavação dos itens da carga
		cQuery := " SELECT DK1.DK1_PEDIDO,"
		cQuery +=        " SC5.C5_CLIENTE,"
		cQuery +=        " SC5.C5_LOJACLI,"
		cQuery +=        " SC5.C5_CLIENT,"
		cQuery +=        " SC5.C5_FILIAL,"
		cQuery +=        " SA1.A1_FILIAL,"
		cQuery +=        " SA1.A1_NOME,"
		cQuery +=        " SA1.A1_BAIRRO,"
		cQuery +=        " SA1.A1_MUN,"
		cQuery +=        " SA1.A1_EST"
		cQuery += "   FROM "+RetSqlName("DK1")+" DK1"
		cQuery +=  " INNER JOIN "+RetSqlName("SC5")+" SC5"
		cQuery +=     " ON SC5.C5_FILIAL ='"+xFilial( "SC5" ) +"'"
		cQuery +=    " AND SC5.C5_NUM    = DK1.DK1_PEDIDO"
		cQuery +=    " AND SC5.D_E_L_E_T_= ' '"
		cQuery +=  " INNER JOIN "+RetSqlName("SA1")+" SA1"
		cQuery +=     " ON SA1.A1_FILIAL  = '"+xFilial('SA1')+"'"
		cQuery +=    " AND SA1.A1_COD     = SC5.C5_CLIENT"
		cQuery +=    " AND SA1.A1_LOJA    = SC5.C5_LOJACLI"
		cQuery +=    " AND SA1.D_E_L_E_T_ = ' '"
		cQuery +=  " INNER JOIN "+RetSqlName('DK0')+" DK0"
		cQuery +=     " ON DK0.DK0_FILIAL = '"+xFilial('DK0')+"'"
		cQuery +=    " AND DK0.DK0_REGID  = DK1.DK1_REGID"
		cQuery +=    " AND DK0.DK0_VIAGID = DK1.DK1_VIAGID"
		cQuery +=    " AND DK0.DK0_SITINT IN ('0','1','2','3')" 
		cQuery +=    " AND DK0.D_E_L_E_T_ = ' '"
		cQuery += "  WHERE DK1.DK1_FILIAL ='" +xFilial( "DK1" )+"'"
		cQuery +=    " AND DK1.DK1_REGID  = '"+cRegId+"'"
		cQuery +=    " AND DK1.DK1_VIAGID = '"+cViagId+"'"
		cQuery += "    AND DK1.D_E_L_E_T_ = ' '"
		cQuery += " GROUP BY DK1.DK1_PEDIDO,"
		cQuery +=       " SC5.C5_CLIENTE,"
		cQuery +=       " SC5.C5_LOJACLI,"
		cQuery +=       " SC5.C5_CLIENT,"
		cQuery +=       " SC5.C5_FILIAL,"
		cQuery +=       " SA1.A1_FILIAL,"
		cQuery +=       " SA1.A1_NOME,"
		cQuery +=       " SA1.A1_BAIRRO,"
		cQuery +=       " SA1.A1_MUN,"
		cQuery +=       " SA1.A1_EST"
		cQuery += " ORDER BY SC5.C5_CLIENTE,"
		cQuery +=          " SC5.C5_LOJACLI"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasQry, .F., .T.)
		While (cAliasQry)->(!EoF())	
			//Zera variáveis para contagem de um novo item DAI
			nDAIpeso   := 0
			nDAIvolume := 0
			//Sequência de entrega
			nSequen +=  nSeqInc
			//Busca itens do pedido
			cQuery := " SELECT SC9.R_E_C_N_O_ RECNOSC9,"
			cQuery +=        " SC9.C9_PRODUTO,"
			cQuery +=        " SC9.C9_PRCVEN,"
			cQuery +=        " SC9.C9_SERVIC,"
			cQuery +=        " SC9.C9_FILIAL,"
			cQuery +=        " SF4.F4_ESTOQUE,"
			cQuery +=        " SC5.R_E_C_N_O_ RECNOSC5,"
			cQuery +=        " SC5.C5_GERAWMS,"
			cQuery +=        " SB1.R_E_C_N_O_ RECNOSB1,"
			cQuery +=        " DK1.DK1_QTD"
			cQuery +=   " FROM "+RetSqlName('SC9')+ " SC9"
			cQuery +=  " INNER JOIN "+RetSqlName('SB1')+" SB1"
			cQuery +=     " ON SB1.B1_FILIAL = '"+xFilial('SB1')+"'"
			cQuery +=    " AND SB1.B1_COD    = SC9.C9_PRODUTO"
			cQuery +=    " AND SB1.D_E_L_E_T_= ' '"
			cQuery +=  " INNER JOIN "+RetSqlName('DK1')+" DK1"
			cQuery +=     " ON DK1.DK1_FILIAL = '"+xFilial('DK1')+"'"
			cQuery +=    " AND DK1.DK1_FILPED = SC9.C9_FILIAL"
			cQuery +=    " AND DK1.DK1_PEDIDO = SC9.C9_PEDIDO"
			cQuery +=    " AND DK1.DK1_ITEMPE = SC9.C9_ITEM"
			cQuery +=    " AND DK1.DK1_REGID  = '"+cRegId+"'"
			cQuery +=    " AND DK1.DK1_VIAGID = '"+cViagId+"'"
			cQuery +=    " AND DK1.D_E_L_E_T_ = ' '"
			cQuery +=  " INNER JOIN "+RetSqlName('DK0')+" DK0"
			cQuery +=     " ON DK0.DK0_FILIAL = '"+xFilial('DK0')+"'"
			cQuery +=    " AND DK0.DK0_REGID  = DK1.DK1_REGID"
			cQuery +=    " AND DK0.DK0_VIAGID = DK1.DK1_VIAGID"
			cQuery +=    " AND DK0.DK0_SITINT IN ('0','1','2','3')" 
			cQuery +=    " AND DK0.D_E_L_E_T_ = ' '"
			cQuery +=  " INNER JOIN "+RetSqlName('SC6')+" SC6"
			cQuery +=     " ON SC6.C6_FILIAL  = '"+xFilial('SC6')+"'"
			cQuery +=    " AND SC6.C6_NUM     = SC9.C9_PEDIDO"
			cQuery +=    " AND SC6.C6_ITEM    = SC9.C9_ITEM"
			cQuery +=    " AND SC6.C6_PRODUTO = SC9.C9_PRODUTO"
			cQuery +=    " AND SC6.D_E_L_E_T_ = ' '"
			cQuery +=  " INNER JOIN "+RetSqlName('SF4')+" SF4"
			cQuery +=     " ON SF4.F4_FILIAL  = '"+xFilial('SF4')+"'"
			cQuery +=    " AND SF4.F4_CODIGO  = SC6.C6_TES"
			cQuery +=    " AND SF4.D_E_L_E_T_ = ' '"
			cQuery +=  " INNER JOIN "+RetSqlName('SC5')+" SC5"
			cQuery +=     " ON SC5.C5_FILIAL  = '"+xFilial('SC5')+"'"
			cQuery +=    " AND SC5.C5_NUM     = SC9.C9_PEDIDO"
			cQuery +=    " AND SC5.D_E_L_E_T_ = ' '"
			cQuery +=  " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
			cQuery +=    " AND SC9.C9_CLIENTE = '"+(cAliasQry)->C5_CLIENT+"'"
			cQuery +=    " AND SC9.C9_LOJA    = '"+(cAliasQry)->C5_LOJACLI+"'"
			cQuery +=    " AND SC9.C9_PEDIDO  = '"+(cAliasQry)->DK1_PEDIDO+"'"
			cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasPed := GetNextAlias()
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasPed, .F., .T.)
			While (cAliasPed)->(!EoF())
				//Totalizadores DAI/DAK
				SB1->(DbGoto((cAliasPed)->RECNOSB1))
				nDAIpeso   += (OsPesoProd((cAliasPed)->C9_PRODUTO)) * (cAliasPed)->DK1_QTD
				nDAIvolume += OsPrCapArm((cAliasPed)->C9_PRODUTO,(cAliasPed)->C9_FILIAL) * (cAliasPed)->DK1_QTD
				nDAKvalor  += (cAliasPed)->DK1_QTD * (cAliasPed)->C9_PRCVEN
				//Grava informações da carga no pedido
				SC9->(DbGoto((cAliasPed)->RECNOSC9))
				RecLock("SC9",.F.)
				SC9->C9_CARGA  := cCodCarga
				SC9->C9_SEQENT := StrZero(nSequen,6)
				SC9->C9_SEQCAR := "01"
				SC9->(MsUnLock())
				//Verifica se gera o Servico de WMS na montagem da Carga
				If IntWms((cAliasPed)->C9_PRODUTO) .And. !Empty((cAliasPed)->C9_SERVIC) .And. (cAliasPed)->F4_ESTOQUE == "S" .And. (cAliasPed)->C5_GERAWMS == "2"
					WmsIntPed((cAliasPed)->RECNOSC9)
				EndIf
				If lTransp .And. !Empty(cTransp)
					SC5->(DbGoto((cAliasPed)->RECNOSC5))
					RecLock('SC5',.F.)
					SC5->C5_TRANSP := cTransp
					MsUnlock()
				EndIf
				(cAliasPed)->(DbSkip())
			EndDo
			(cAliasPed)->(DbCloseArea())
			//Grava itens da carga DAI
			RecLock("DAI",.T.)
			DAI->DAI_FILIAL := cFilCarga
			DAI->DAI_COD    := cCodCarga
			DAI->DAI_PEDIDO := (cAliasQry)->DK1_PEDIDO
			DAI->DAI_CLIENT := (cAliasQry)->C5_CLIENTE
			DAI->DAI_LOJA   := (cAliasQry)->C5_LOJACLI
			If DAI->(FieldPos("DAI_FILPV")) > 0
				DAI->DAI_FILPV  := (cAliasQry)->C5_FILIAL
			EndIf
			DAI->DAI_SEQUEN := StrZero(nSequen,6)
			DAI->DAI_PESO   := nDAIpeso
			DAI->DAI_CAPVOL := nDAIvolume
			DAI->DAI_PERCUR := "999999"
			DAI->DAI_ROTA   := "999999"
			DAI->DAI_ROTEIR := "999999"
			DAI->DAI_DATA   := dDataBase
			DAI->DAI_HORA   := Time()
			DAI->DAI_CARORI := "CARGA"
			DAI->DAI_DTCHEG := dDataBase
			DAI->DAI_CHEGAD := Time()
			DAI->DAI_DTSAID := dDataBase
			DAI->DAI_TMSERV := "0000000"
			DAI->DAI_SEQCAR := "01"
			// DAI->DAI_VALFRE := "" Rever por conta do GFE
			// DAI->DAI_FREAUT := "" Rever por conta do GFE
			DAK->(MsUnlock())
			//Totalizadores da carga
			nDAKpeso  += nDAIpeso
			nDAKvolume+= nDAIvolume
			//Cada novo cliente/loja conta como um novo ponto de entrega
			If !(cCliAnt == (cAliasQry)->C5_CLIENTE) .Or. (cCliAnt == (cAliasQry)->C5_CLIENTE .And. !(cLojaAnt == (cAliasQry)->C5_LOJACLI))
				nPtEntrega += 1
			EndIf 
			(cAliasQry)->(DbSkip())
		EndDo
		(cAliasQry)->(DbCloseArea())
		//Grava informação da carga na viagem
		RecLock("DK0",.F.)
		DK0->DK0_MARK   := ""
		DK0->DK0_CARGA  := cCodCarga
		DK0->DK0_CARGER := "1"
		DK0->(MsUnLock())	
		//Grava totais
		RecLock("DAK",.F.)
		DAK->DAK_PESO   := nDAKpeso
		DAK->DAK_CAPVOL := nDAKvolume
		DAK->DAK_PTOENT := nPtEntrega
		DAK->DAK_VALOR  := A410Arred(nDAKvalor, "DAK_VALOR")
		DAK->(MsUnLock())
	End Transaction
	//-- Executa as ordens de serviços geradas no WMS
	If lRet .And. IntWms()
		WmsAvalExe()
	EndIf
Return lRet