#INCLUDE "JURA063.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWMBROWSE.CH"

Static cNumCaso     := SuperGetMV('MV_JCASO1',,'1') // 1 = Depende do Cliente; 2 = Independente de Cliente
Static lPreservCaso := (cNumCaso == "2") .And. SuperGetMV('MV_JCASO3',,.F.) // .T./.F. = Preserva ou não o número do Caso de Origem quando for Independente de Cliente.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA063()
Tela de remanejamento de casos. 

@author Jacques Alves Xavier
@since 24/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA063()
Local oCliOri, oLojOri, oCaso, oCliDes, oLojDes
Local cCaso      := Criavar('NVE_NUMCAS', .F.)
Local aCopia     := { STR0029, STR0030 } // Sim - Não
Local cGrpCli    := ""
Local nI         := 0
Local lOk        := .F.
Local cCasNovo   := ""
Local oModelNVE  := Nil
Local cPart      := JurUsuario(__CUSERID)
Local oDlg       := Nil
Local oLkUpSA1A  := __FWLookUp('SA1NUH')
Local oLkUpSA1B  := __FWLookUp('SA1NUH')
Local oPanel     := nil
Local oPanelA    := nil 
Local oPanelB    := nil
Local oGroupA    := NIL
Local oGroupB    := NIL
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local nLocCas    := 0
Local oLayer     := FWLayer():new()
Local oMainColl  := Nil

Private cGetClie := Criavar('NVE_CCLIEN', .F.)
Private cGetLoja := Criavar('NVE_LCLIEN', .F.)
Private cCliDes  := Criavar('NVE_CCLIEN', .F.)
Private cLojDes  := Criavar('NVE_LCLIEN', .F.)

	oLkUpSA1A:SetRetFunc( { |x,y| LKRetSA1(x, y, @oCliOri:Valor, @oLojOri:Valor ) } )
	oLkUpSA1B:SetRetFunc( { |x,y| LKRetSA1(x, y, @oCliDes:Valor, @oLojDes:Valor ) } )
	
	If !Empty(cPart)
		
		Define MsDialog oDlg Title STR0023 FROM 176, 188  To 500, 500 Pixel // Remanejamento de Casos
		
		oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
		oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
		oMainColl := oLayer:GetColPanel( 'MainColl' )

		oPanel := tPanel():New(0,0,'',oMainColl,,,,,,0,0,.F.,.F.)
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT	
		
		//@ 002, 002 To 045, 157 Label STR0024 Pixel Of oPanel // Origem
		oGroupA := TGroup():New( 008, 005, 058, 153, STR0024, oPanel, , , .T. )  //Origem
		oPanelA := tPanel():New(008+8, 005+3,'',oGroupA,,,,,/*CLR_YELLOW*/,143,40,.F.,.F.)
		//oPanelA:Align := CONTROL_ALIGN_ALLCLIENT
		
		oCliOri := TJurPnlCampo():Initialize(010,005,050,022,oPanelA,STR0017,'NVE_CCLIEN') //"Cliente"
		oCliOri:SetLostFocus( {|| cGetClie := oCliOri:GetValue()} )
		If(cLojaAuto == "1")
			oCliOri:SetValid( {|| Empty(oCliOri:GetValue()) .OR. J063ValPag("O", cGetClie, JurGetLjAt()) } )
			oCliOri:SetChange( {|| cGetClie := oCliOri:GetValue(), oLojOri:SetValue(JurGetLjAt()), cGetLoja := JurGetLjAt(), .T. } )
		Else
			oCliOri:SetChange( {|| cGetClie := oCliOri:GetValue(), .T. } )
		EndIf
		oCliOri:SetF3("SA1NUH")
		oCliOri:SetbF3( {|a,b,c| Iif(oLkUpSA1A:Activate(cGetClie+oLojOri:Valor),;
		(oLkUpSA1A:ExecuteReturn(oCliOri:oCampo), oLojOri:Refresh(), cGetLoja := oLojOri:GetValue());
		,Nil),;
		oLkUpSA1A:DeActivate()} )
		oCliOri:Activate()
		
		oLojOri := TJurPnlCampo():Initialize(010,060,025,022,oPanelA,STR0018,'NVE_LCLIEN') //"Loja"
		oLojOri:SetLostFocus({|| cGetLoja := oLojOri:GetValue()})
		oLojOri:SetValid( {|| J063ValPag("O", cGetClie, cGetLoja) } )
		oLojOri:SetChange( {|| cGetLoja := oLojOri:GetValue(), .T. } )
		oLojOri:Activate()
		oLojOri:Visible(cLojaAuto == "2")
		
		Iif(cLojaAuto == "2", nLocCas := 90, nLocCas := 60)
		oCaso := TJurPnlCampo():Initialize(010,nLocCas,050,022,oPanelA,STR0019,'NVE_NUMCAS') //"Caso"
		oCaso:SetF3("NVENX0")
		oCaso:SetbF3( {|| JbF3LookUp('NVENX0', oCaso:oCampo, @oCaso:Valor)} )
		oCaso:SetValid( {|| ( Empty(oCaso:GetValue()) .Or. ExistCaso(oCliOri:GetValue(), oLojOri:GetValue(), oCaso:GetValue(), .T.) ) } )
		oCaso:SetChange( {|| cCaso := oCaso:GetValue(), .T. } )
		oCaso:Activate()
		oCaso:SetWhen( {|| J063Prenche(oCaso:GetValue(), oCliOri, oLojOri) } )

		//@ 052, 002 To 095, 157 Label STR0025 Pixel Of oPanel // Destino
		oGroupB := TGroup():New( 068, 005, 118, 153, STR0025, oPanel, , , .T. )  //Origem
		oPanelB := tPanel():New( 068+8, 005+3,'',oGroupB,,,,,/*CLR_YELLOW*/,143,40,.F.,.F.)
		//oPanelB:Align := CONTROL_ALIGN_ALLCLIENT
		
		oCliDes := TJurPnlCampo():Initialize(010,005,050,022,oPanelB,STR0017,'NVE_CCLIEN') //"Cliente"
		oCliDes:SetLostFocus( {|| cCliDes := oCliDes:GetValue() } )
		If(cLojaAuto == "1")
			oCliDes:SetValid( {|| Empty(oCliDes:GetValue()) .OR. J063ValPag("D", cCliDes, JurGetLjAt() ) } )
			oCliDes:SetChange( {|| cCliDes := oCliDes:GetValue(), oLojDes:SetValue(JurGetLjAt()), cLojDes := JurGetLjAt(), .T. } )
		Else
			oCliDes:SetChange( {|| cCliDes := oCliDes:GetValue(), .T. } )
		EndIf
		oCliDes:SetF3("SA1NUH")
		oCliDes:SetbF3( {|a,b,c| Iif(oLkUpSA1B:Activate(oCliDes:Valor+oLojDes:Valor),;
		                             (oLkUpSA1B:ExecuteReturn(oCliDes:oCampo), oLojDes:Refresh(), cLojDes := oLojDes:GetValue());
		                             ,Nil), ;
		                         oLkUpSA1B:DeActivate()} )
		oCliDes:Activate()

		oLojDes := TJurPnlCampo():Initialize(010,060,025,022,oPanelB,STR0018,'NVE_LCLIEN') //"Loja"
		oLojDes:SetLostFocus({|| cLojDes := oLojDes:GetValue()})
		oLojDes:SetValid( {|| J063ValPag("D", cCliDes, cLojDes) } )
		oLojDes:SetChange( {|| cLojDes := oLojDes:GetValue(), .T. } )
		oLojDes:Activate()
		oLojDes:Visible(cLojaAuto == "2")

		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar;
			(oDlg,;
			{||Processa( {|| J063Remanj(cGetClie, cGetLoja, cCaso, cCliDes, cLojDes) } , STR0088, STR0111, .F. )},;// 'Aguarde...' e 'Gerando...
			{|| (oDlg:End())},;
			, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )
		
	Else
		ApMsgInfo(STR0022) // "O usuário atual não está vinculado a nenhum participante, verifique!"
	EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J063Remanj()
Rotina que valida e efetua o remanejameno de casos

@Param    cCliOri  - Cliente origem
@Param    cLojOri  - Loja Origem
@Param    cCaso    - Caso origem (opcional)
@Param    cCliDes  - Cliente destino
@Param    cLojDes  - Loja destino

@author Jacques Alves Xavier
@since 25/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function J063Remanj(cCliOri, cLojOri, cCaso, cCliDes, cLojDes, cCasoDest)
Local lRet      := .T.
Local cQuery	  := ""
Local cCasVazio := Criavar('NVE_CCLINV', .F.)
Local cGrpDes   := Posicione('SA1',1,xFilial('SA1')+cCliDes+cLojDes,'A1_GRPVEN')
Local aCasos	  := {}
Local nI        := 0
Local cMsg      := ""
Local cRet      := ""

Private oModelNVE := Nil //
Private oModelNUE := Nil //
Private oModelNV4 := Nil // *** Infelizmente isto é necessário para melhora de performance! Felipe Conti ***
Private oModelNVY := Nil //
Private oModelNSZ := Nil //
Private oModelNUV := Nil //
Private oModelNWM := Nil //

Private c162TipoAS := JurGetDados('NSZ',2,xFilial('NSZ')+Avkey(cCliOri,"NSZ_CCLIEN")+Avkey(cLojOri,"NSZ_LCLIEN")+AvKey(cCaso,"NSZ_NUMCAS"),'NSZ_TIPOAS')
Private cTipoAsJ   := c162TipoAs  

Default cCasoDest := Criavar('NVE_NUMCAS', .F.)

	If !Empty(cCliOri) .And. !Empty(cLojOri) .And. !Empty(cCliDes) .And. !Empty(cLojDes)
		cQuery := " SELECT NVE_NUMCAS "
		cQuery +=   " FROM " + RetSqlName( "NVE" ) +" NVE "
		cQuery +=  " WHERE NVE.D_E_L_E_T_ = ' ' "
		cQuery +=    " AND NVE.NVE_FILIAL = '" + xFilial("NVE")+ "' "
		cQuery +=    " AND NVE.NVE_CCLINV = '" + cCasVazio +"' " // Não houve remanejamento
		cQuery +=    " AND NVE.NVE_FILIAL = '" + xFilial("NVE") +"' "
		cQuery +=    " AND NVE.NVE_CCLIEN = '" + cCliOri +"' "
		cQuery +=    " AND NVE.NVE_LCLIEN = '" + cLojOri +"' "
		If !Empty(cCaso)
			cQuery +=  " AND NVE.NVE_NUMCAS = '" + cCaso +"' "
		EndIf
		cQuery +=  " ORDER BY NVE.NVE_CCLIEN, NVE.NVE_LCLIEN, NVE.NVE_NUMCAS "
		
		aCasos := JurSQL(cQuery, {"NVE_NUMCAS"})
	Else
		lRet := .F.
		cRet :=  STR0016 //"Verificar preenchimento dos campos de cliente"
		ApMsgInfo(cRet)
	EndIf

	If lRet .AND. ExistBlock( 'JA063CAN' )	
		/*
		PARAMIXB
		Variavel
		cCliOri      [01] C Cód. Cliente Origem
		cLojOri      [02] C Cód. Loja Origem
		cCaso        [03] C Cód. Caso  Origem
		cCliDes      [01] C Cód. Cliente Destino
		cLojDes      [02] C Cód. Loja Destino
		*/

		lRet := ExecBlock( 'JA063CAN', .F., .F. , {cCliOri, cLojOri, cCaso, cCliDes, cLojDes } )
	EndIf
	
	If lRet .And. !(SuperGetMV('MV_JCASO1',,'1') == '1' .And. SuperGetMV('MV_JCASO3',,.F.)) .And. (cCliOri == cCliDes .And. cLojOri == cLojDes)
		lRet := .F.
		cRet :=  STR0108 //"Não é possível remanejar caso para mesmo cliente e loja"
		ApMsgInfo(cRet)
	EndIf

	If lRet

		If !Empty(aCasos)
			
			ProcRegua(6) // Quantidade de models a serem carregados
			IncProc(STR0102) // "Carregando Caso..."
			oModelNVE := FWLoadModel("JURA070")
			IncProc(STR0103) // "Carregando TS..."
			oModelNUE := FWLoadModel("JURA144")
			IncProc(STR0104) // "Carregando Despesa..."
			oModelNVY := FWLoadModel("JURA049")
			IncProc(STR0105) // "Carregando Tabelado..."
			oModelNV4 := FWLoadModel("JURA027")
			IncProc(STR0106) // "Carregando Processo..."
			oModelNSZ := FWLoadModel("JURA095")
			IncProc(STR0106) // "Carregando Processo..."
			oModelNUV := FWLoadModel("JURA166")
			IncProc(STR0107) // "Carregando Tabelado em Lote..."
			oModelNWM := FWLoadModel("JURA109")
			ProcRegua(0)
			IncProc(STR0088) // "Aguarde..."

			For nI := 1 To len(aCasos)

				If lPreservCaso // Independente de Cliente/Loja e Preserva o numero do caso origem.
					cCasoDest := aCasos[nI][1]
				EndIf

				cMsg += JRemCas(cCliOri, cLojOri, aCasos[nI][1], cGrpDes, cCliDes, cLojDes, cCasoDest)

			Next
	
			If Empty(cMsg)
				cRet := STR0006	//"Remanejamento realizado com sucesso"
			Else
				cRet := STR0007 + CRLF + CRLF + cMsg  //"Erro no remanejamento dos casos"
				lRet := .F.
			EndIf
			AutoGrLog(cRet)
			MostraErro()
	
		Else
			lRet := .F.
			cRet := STR0072+CRLF+STR0073
			Alert(cRet) //"Nenhum caso remanejado!" "Causa: Caso(s) encerrado ou já remanejado."
		EndIf

	EndIf
	
Return {lRet, cRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} JRemCas
Rotina para Remanejar o caso
                                                       	
@author Jacques Alves Xavier
@since 25/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JRemCas(cCliOri, cLojOri, cCasoOri, cGrpDes, cCliDes, cLojDes, cCasoDest)
Local aDados    := {}
Local nI        := 0
Local cCasNovo  := ""
Local aArea     := GetArea()
Local cRet      := CRLF + STR0036 + cCasoOri+": " + CRLF // "Remanejando caso "
Local cAux      := ""
Local aCasNovo  := {}
Local lExistia  := .F.
Local lEncerrei := .F.
Local nRecnoOri := 0

Default cCasoDest := ""

	Begin Transaction
	
	NVE->(dbSetOrder(1))
	NVE->(dbSeek(xFilial('NVE') + cCliOri + cLojOri + cCasoOri))
	nRecnoOri := NVE->(Recno())

	For nI:= 1 to NVE->(Fcount())
		aADD(aDados, { NVE->(FieldName(nI)), NVE->(FieldGet(nI)) })
	Next

	If NVE->NVE_SITUAC == "1" // Se estiver aberto
		lEncerrei := .T.
		RecLock("NVE",.F.)
		NVE->NVE_SITUAC := "2" // Encerro para passar nas validações da tela de caso... Mais abaixo na JA063ENCER o caso é encerrado corretamente!
		NVE->(MsUnlock())
		//Grava na fila de sincronização
		J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
	EndIf

	lExistia := !Empty(cCasoDest) .And. ExistCaso(cCliDes, cLojDes, cCasoDest, .F., 1)
	If Empty(cCasoDest) .Or. !lExistia .Or. lPreservCaso

		If lPreservCaso // Independente de Cliente/Loja e Preserva o numero do caso origem.
			cAux := J063Reabre(cCliDes, cLojDes, cCasoDest) // Reabre o caso se estiver encerrado
		EndIf

		If Empty(cAux)
			aCasNovo := J063NovCas(aDados, cGrpDes, cCliDes, cLojDes, cCasoDest, lExistia) // Cria novo caso
			cCasNovo := aCasNovo[1]
			cAux     += aCasNovo[2]
		EndIf

	Else
		cCasNovo := cCasoDest
	EndIf
	
	If !Empty(cCasNovo) .And. Empty(cAux)
		
		cRet += STR0037 + cCasNovo + CRLF // "Caso novo: "
			
		IIF(Empty(cAux), cAux += JA063NUE(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo), ) // Time Sheet
		IIF(Empty(cAux), cAux += JA063NV4(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo), ) // Lançamento Tabelado
		IIF(Empty(cAux), cAux += JA063NVY(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo), ) // Despesas
		IIF(Empty(cAux), cAux += JA063NSZ(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo), ) // Processos 

		IIF(Empty(cAux), cAux += JA063TBLote(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo), )  // "Lançamento tabelado em lote"
		
		// Contratos
		If Empty(cAux) .And. !lExistia //Se o caso já exisitia não deve fazer.
			cAux += JA063NT0(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo) // Vincula o caso novo ao Contrato
		EndIf

		If Empty(cAux) .And. lPreservCaso
			cAux += JA063Hist(nRecnoOri,cCasNovo) // Histórico do remanejamento
		EndIf

		If Empty(cAux)
			cAux += JA063ENCER(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo) // Encerrar Caso Origem
		Else
			If lEncerrei // Se deu algum erro e EU encerrei o caso então reabro.
				NVE->(dbGoTo(nRecnoOri))
				RecLock("NVE",.F.)
				NVE->NVE_SITUAC := '1' // Reabro o caso.
				NVE->(MsUnlock())
				//Grava na fila de sincronização
				J170GRAVA("NVE", xFilial("NVE") + NVE->NVE_CCLIEN + NVE->NVE_LCLIEN + NVE->NVE_NUMCAS, "4")
			EndIf
		Endif
		
	Else
		cAux += STR0038 // "Erro ao incluir Caso novo."
	EndIf
	
	If Empty(cAux)
		cRet := ""
	Else
		cRet += cAux + CRLF + STR0035 + CRLF
		DisarmTransaction()

		While __lSX8  //Libera os registros usados na transação
			RollBackSX8()
		EndDo

	EndIF
	
	End Transaction
	RestArea(aArea)
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J063NovCas
Rotina para criar novo caso

@author Jacques Alves Xavier
@since 25/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J063NovCas(aDados, cGrpDest, cCliDes, cLojDes, cCasoDest, lExistia)
Local aArea     := GetArea()
Local lOk       := .T.
Local cRet      := ""
Local cCodNovo  := ""
Local cCliOld   := JA063GETCP(aDados, 'NVE_CCLIEN')
Local cLojOld   := JA063GETCP(aDados, 'NVE_LCLIEN')
Local cCasOld   := JA063GETCP(aDados, 'NVE_NUMCAS')
Local nI        := 0
Local aCampos   := {}

Default cCasoDest := ""
Default lExistia  := .F.

	DbSelectArea("NVE")

	If lExistia .And. !Empty(cCasoDest) // Por garantia verifico se esta preenchido!
		NVE->(dbSetOrder(1))
		NVE->(dbSeek(xFilial("NVE")+cCliDes+cLojDes+cCasoDest))
		oModelNVE:SetOperation(MODEL_OPERATION_UPDATE)
	Else
		oModelNVE:SetOperation(MODEL_OPERATION_INSERT)
	EndIf
	oModelNVE:Activate()
	
	If Empty(cCasoDest)
		oModelNVE:SetValue('NVEMASTER', 'NVE_CGRPCL', cGrpDest)
		oModelNVE:SetValue('NVEMASTER', 'NVE_CCLIEN', cCliDes)
		oModelNVE:SetValue('NVEMASTER', 'NVE_LCLIEN', cLojDes)
	Else
		oModelNVE:LoadValue('NVEMASTER', 'NVE_CGRPCL', cGrpDest)
		oModelNVE:LoadValue('NVEMASTER', 'NVE_CCLIEN', cCliDes)
		oModelNVE:LoadValue('NVEMASTER', 'NVE_LCLIEN', cLojDes)
		oModelNVE:LoadValue('NVEMASTER', 'NVE_NUMCAS', cCasoDest)
	EndIf
  If JA063GETCP(aDados, 'NVE_SITUAC') == '2' // Se o caso de origem estava encerrado, o novo caso tb ficará encerrado
		oModelNVE:SetValue('NVEMASTER', 'NVE_SITUAC', JA063GETCP(aDados, 'NVE_SITUAC') ) 
		oModelNVE:SetValue('NVEMASTER', 'NVE_DTENCE', JA063GETCP(aDados, 'NVE_DTENCE') ) 
		oModelNVE:SetValue('NVEMASTER', 'NVE_DETENC', JA063GETCP(aDados, 'NVE_DETENC') ) 
		oModelNVE:SetValue('NVEMASTER', 'NVE_CPART3', JA063GETCP(aDados, 'NVE_CPART3') ) 
  Else
		oModelNVE:SetValue('NVEMASTER', 'NVE_SITUAC', "1" ) // Seto para em andamento.
  EndIf
	
	oModelNVE:SetValue('NVEMASTER', 'NVE_DTENTR', JA063GETCP(aDados, 'NVE_DTENTR') )

	oModelNVE:SetValue('NVEMASTER', 'NVE_REVISA', "2" ) // Seto como não revisado.

	oModelNVE:LoadValue('NVEMASTER', 'NVE_CCLIAN', JA063GETCP(aDados, 'NVE_CCLIEN') )
	oModelNVE:LoadValue('NVEMASTER', 'NVE_CLOJAN', JA063GETCP(aDados, 'NVE_LCLIEN') )
	oModelNVE:LoadValue('NVEMASTER', 'NVE_CCASAN', JA063GETCP(aDados, 'NVE_NUMCAS') )
	                                                                                 
	oModelNVE:LoadValue('NVEMASTER', 'NVE_SIGLA1', POSICIONE("RD0", 1, xFilial("RD0")+JA063GETCP(aDados, 'NVE_CPART1'), "RD0_SIGLA") )
	oModelNVE:LoadValue('NVEMASTER', 'NVE_SIGLA2', POSICIONE("RD0", 1, xFilial("RD0")+JA063GETCP(aDados, 'NVE_CPART2'), "RD0_SIGLA") )
	If NVE->( FieldPos( "NVE_CPART5" )) > 0
		oModelNVE:LoadValue('NVEMASTER', 'NVE_SIGLA5', POSICIONE("RD0", 1, xFilial("RD0")+JA063GETCP(aDados, 'NVE_CPART5'), "RD0_SIGLA") )
	EndIf

	aCampos := {'NVE_FILIAL', 'NVE_CGRPCL', 'NVE_CCLIEN', 'NVE_LCLIEN', 'NVE_NUMCAS', 'NVE_DTENTR', ;
	            'NVE_SITUAC', 'NVE_DETENC', 'NVE_SIGLA3', 'NVE_CPART3', 'NVE_DTREAB', 'NVE_DETREA', 'NVE_CPART4', ;
	            'NVE_CCLIAN', 'NVE_CLOJAN', 'NVE_CCASAN', 'NVE_SIGLA1', 'NVE_SIGLA2', 'NVE_REVISA' }
	For nI := 1 to NVE->(Fcount())

		If !JurIN(NVE->(FieldName(nI)), aCampos)
			oModelNVE:LoadValue( "NVEMASTER", NVE->(FieldName(nI)), JA063GETCP(aDados, NVE->(FieldName(nI))) )
		EndIf

	Next

	If Empty(cCasoDest)
		cCodNovo := oModelNVE:GetValue('NVEMASTER', 'NVE_NUMCAS')
	Else
		cCodNovo := cCasoDest
	EndIf

	/*
	NUI = Êxito
	NV1 = Excessao Da Tab Honor - Cat
	NV2 = Excessao Da Tab Honor - Part
	NUK = Participação
	NT7 = Título do Caso por Idioma
	NUU = Histórico Caso
	NWL = Condição de Exito
	*/

	Processa( {|| cRet += JA63NVEX(oModelNVE, "NUW", "NUW_CCASO" , cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0040, "NUW_COD")  } , STR0036 + cCasOld, STR0085 + STR0040, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Excessao Da Tab Honor - Cat"
	
	Processa( {|| cRet += JA63NVEX(oModelNVE, "NV0", "NV0_CCASO" , cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0040, "NV0_COD")  } , STR0036 + cCasOld, STR0085 + STR0040, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Excessao Da Tab Honor - Part"
	
	Processa( {|| cRet += JA63NVEX(oModelNVE, "NUK", "NUK_NUMCAS", cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0041, "NUK_COD")  } , STR0036 + cCasOld, STR0085 + STR0041, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Participação"
	Processa( {|| cRet += JA63NVEX(oModelNVE, "NVF", "NVF_NUMCAS", cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0041, "NVF_COD")  } , STR0036 + cCasOld, STR0085 + STR0041, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Participação"
	
	Processa( {|| cRet += JA63NVEX(oModelNVE, "NT7", "NT7_CCASO" , cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0042, "NT7_COD")  } , STR0036 + cCasOld, STR0085 + STR0042, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Título do Caso por Idioma"
	Processa( {|| cRet += JA63NVEX(oModelNVE, "NUU", "NUU_CCASO" , cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0074, "(RECNO())")} , STR0036 + cCasOld, STR0085 + STR0074, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Histórico Caso"
	Processa( {|| cRet += JA63NVEX(oModelNVE, "NWL", "NWL_NUMCAS", cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, STR0086, "NWL_COD")  } , STR0036 + cCasOld, STR0085 + STR0086, .F. ) // #"Remanejando caso " ##"Remanejando " ### "Condição de Exito"    
	
	If Empty(cRet) 
		lOk := (oModelNVE:VldData() .And. oModelNVE:CommitData())
		
		If !lOk
			cRet += JA063GetErr(oModelNVE, {{'NVE_NUMCAS',cCodNovo}}, STR0015)  //"Erro ao criar o novo caso para o remanejamento"
		EndIF
	EndIf
	oModelNVE:DeActivate()
	
	RestArea(aArea)
	
Return {cCodNovo, cRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063NUE
Rotina para remanejar TS

@author Felipe Bonvicini Conti
@since 28/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063NUE(cCliOri,cLojOri,cCaso,cGrpCli,cCliDes,cLojDes,cCasNovo)
Local lOk       := .T.
Local cCodCat   := ""
Local aArea     := GetArea()
Local cNUECod   := ""
Local cRet      := CRLF + STR0043 + CRLF // "Time Sheet: "
Local aCodErro  := {""}
Local cQuery    := ""
Local nCtTS	    := 0
Local nI        := 0
Local nRemanj   := 0
Local aEbil	    := {.F.,,,,,,,.F.}
Local aSQL      := {}
Local cCodDoc   := ""
Local cCodFase  := ""
Local cCodTaref := ""
Local cCodAtiv  := ""
Local lEbilOk   := .F.

cQuery := "SELECT NUE.R_E_C_N_O_ NRECNO "+CRLF
cQuery +=   "FROM " + RetSqlName("NUE") + " NUE (NOLOCK) "+CRLF
cQuery += " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
cQuery +=   " AND NUE.NUE_CCLIEN = '"+cCliOri+"' "+CRLF
cQuery +=   " AND NUE.NUE_CLOJA  = '"+cLojOri+"' "+CRLF
cQuery +=   " AND NUE.NUE_CCASO  = '"+cCaso+"' "+CRLF
cQuery +=   " AND NUE.NUE_SITUAC = '1' "+CRLF
cQuery +=   " AND NUE.NUE_CPREFT = '' "+CRLF
cQuery +=   " AND NUE.D_E_L_E_T_ = ' ' "+CRLF

aSQL := JurSQL(cQuery, {"NRECNO"})

nCtTS := Len(aSQL)
If nCtTS > 0

	ProcRegua(nCtTS)
	DbSelectArea("NUE")

	For nI := 1 to nCtTS

		IncProc(STR0080 + AllTrim(Str(nI)) + STR0084 + AllTrim(Str(nCtTS)))//"Remanejando TS: " e " de "
		
		NUE->(dbGoto(aSQL[nI][1]))
		
		If lOk .And. !JurIN(NUE->NUE_COD, aCodErro)
			
			oModelNUE:SetOperation(MODEL_OPERATION_UPDATE)
			oModelNUE:Activate()
			
			cNUECod := NUE->NUE_COD
			cCodCat := NUE->NUE_CATIVI
			cCodDoc   := NUE->NUE_CDOC
			If !Empty(cCodDoc)
				cCodFase  := NUE->NUE_CFASE
				cCodTaref := NUE->NUE_CTAREF
				cCodAtiv  := NUE->NUE_CTAREB
			EndIf
			
			IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CGRPCL', cGrpCli), )
			IIF(lOk, lOk := oModelNUE:LoadValue('NUEMASTER', 'NUE_CCLIEN', cCliDes), ) //LoadValue para nao executar validacao, apenas na loja
			IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CLOJA' , cLojDes), )
			IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CCASO' , cCasNovo), )
			IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CATIVI', cCodCat), )
			
			// Preenche as informações e-billing com o conteúdo original quando o Doc do Cli Origem for igual ao Cli Destino
			If lOk .And. !Empty(cCodDoc) .And. cCodDoc == oModelNUE:GetValue('NUEMASTER', 'NUE_CDOC')
				IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CFASE', cCodFase), )
				IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CTAREF', cCodTaref), )
				IIF(lOk, lOk := oModelNUE:SetValue('NUEMASTER', 'NUE_CTAREB', cCodAtiv), )
				lEbilOk := .T.
			EndIf
			
			If lOk .And. !lEbilOk
				If JA144Ebil(cCliOri,cLojOri,cCliDes,cLojDes,cNUECod)
					If nRemanj < 1
						aEbil := JA148AEBIL(cCliDes,cLojDes,, .T.,, cCasNovo)
						nRemanj += 1
					EndIf
					
					If lOk := aEbil[1]
						lOk := JA063REbil(aEbil[2],aEbil[5],aEbil[6],aEbil[7])
					EndIf
				EndIf
			EndIf
			
			If lOk 
				lOk := oModelNUE:VldData() .And. oModelNUE:CommitData()
			EndIf
			
			If !lOk
				aAdd(aCodErro, cNUECod)
				cRet += JA063GetErr(oModelNUE, {{'NUE_COD',cNUECod}}, STR0001) //"Erro no remanejamento dos time-sheets"
				Exit
			EndIf
			oModelNUE:DeActivate()

		EndIf

	Next

EndIf

If lOk
	cRet := ""
	ProcRegua(0)
	IncProc(STR0088) // "Aguarde..."
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063NV4
Rotina para remanejar Lançamento Tabelado

@author Felipe Bonvicini Conti
@since 28/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063NV4(cCliOri,cLojOri,cCaso,cGrpCli,cCliDes,cLojDes,cCasNovo)
Local lOk        := .T.
Local aArea      := GetArea()
Local cNV4Cod    := ""
Local cRet       := CRLF + STR0044 + CRLF // "Lançamento Tabelado: "
Local aCodErro   := {""}
Local cQuery     := ""
Local nCtLT      := 0
Local nI         := 0
Local aSQL       := {}

	cQuery := " SELECT NV4.R_E_C_N_O_ NRECNO "+CRLF
	cQuery +=   " FROM " + RetSqlName("NV4") + " NV4 (NOLOCK) "+CRLF
	cQuery +=  " WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") +"' "+CRLF
	cQuery +=    " AND NV4.NV4_CCLIEN = '"+cCliOri+"' "+CRLF
	cQuery +=    " AND NV4.NV4_CLOJA  = '"+cLojOri+"' "+CRLF
	cQuery +=    " AND NV4.NV4_CCASO  = '"+cCaso+"' "+CRLF
	cQuery +=    " AND NV4.NV4_SITUAC = '1' "+CRLF
	cQuery +=    " AND NV4.NV4_CPREFT = '' "+CRLF
	cQuery +=	   " AND NV4.D_E_L_E_T_ = ' ' "+CRLF
	
	aSQL := JurSQL(cQuery, {"NRECNO"})
	
	nCtLT := Len(aSQL)
	If nCtLT > 0
		
		ProcRegua(nCtLT)
		dbSelectArea("NV4")	
		For nI := 1 to nCtLT
			
			IncProc(STR0081 + AllTrim(Str(nI)) + STR0084 + AllTrim(Str(nCtLT)))//"Remanejando Tabelados: " e " de "
			
			NV4->(dbGoto(aSQL[nI][1]))
			
			If lOk .And. !JurIN(NV4->NV4_COD, aCodErro)
				
				oModelNV4:SetOperation(MODEL_OPERATION_UPDATE)
				oModelNV4:Activate()
				IIF(lOk, lOk:= oModelNV4:SetValue('NV4MASTER', 'NV4_CGRUPO', cGrpCli) , )
				IIF(lOk, lOk:= oModelNV4:LoadValue('NV4MASTER', 'NV4_CCLIEN', cCliDes) , ) //LoadValue para nao executar validacao, apenas na loja
				IIF(lOk, lOk:= oModelNV4:SetValue('NV4MASTER', 'NV4_CLOJA' , cLojDes) , )
				IIF(lOk, lOk:= oModelNV4:SetValue('NV4MASTER', 'NV4_CCASO' , cCasNovo), )
				
				lOk := lOk .and. oModelNV4:VldData() .And. oModelNV4:CommitData()
				If !lOk
					aAdd(aCodErro, cNV4Cod)
					cRet += JA063GetErr(oModelNV4, {{'NV4_COD', cNV4Cod}}, STR0002) //"Erro no remanejamento dos lançamentos tabelados"
					Exit
				EndIf
				oModelNV4:DeActivate()
	
			EndIf
	
		Next
	
	EndIf
	
	If lOk
		cRet := ""
		ProcRegua(0)
		IncProc(STR0088) // "Aguarde..."
	EndIf
	
	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063NVY
Rotina para remanejar Despesas

@author Felipe Bonvicini Conti
@since 28/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063NVY(cCliOri,cLojOri,cCaso,cGrpCli,cCliDes,cLojDes,cCasNovo)
Local aArea     := GetArea()
Local cRet      := CRLF + STR0045 + CRLF // "Despeas: "
Local lOk       := .T.
Local aCodErro  := {""}
Local cQuery    := ""
Local nCtDP     := 0
Local nI        := 0
Local aSQL      := {}
Local lJA063DES := ExistBlock( 'JA063DES' )

cQuery += " SELECT NVY.R_E_C_N_O_ NRECNO "+CRLF
cQuery +=   " FROM " + RetSqlName("NVY") + " NVY (NOLOCK) "+CRLF
cQuery +=  " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
cQuery +=    " AND NVY.NVY_CCLIEN = '"+cCliOri+"' "+CRLF
cQuery +=    " AND NVY.NVY_CLOJA  = '"+cLojOri+"' "+CRLF
cQuery +=    " AND NVY.NVY_CCASO  = '"+cCaso+"' "+CRLF
cQuery +=    " AND NVY.NVY_SITUAC = '1' "+CRLF
cQuery +=    " AND NVY.NVY_CPREFT = '' "+CRLF
cQuery +=    " AND NVY.D_E_L_E_T_ = ' ' "+CRLF

aSQL := JurSQL(cQuery, {"NRECNO"})

nCtDP := Len(aSQL)
If nCtDP > 0
	
	ProcRegua(nCtDP)
	dbSelectArea("NVY")

	For nI := 1 to nCtDP
		
		IncProc(STR0082 + AllTrim(Str(nI)) + STR0084 + AllTrim(Str(nCtDP)))//"Remanejando Despesas: " e " de "
		
		NVY->(dbGoto(aSQL[nI][1]))
		
		If lOk .And. !JurIN(NVY->NVY_COD, aCodErro)
			
			oModelNVY:SetOperation(MODEL_OPERATION_UPDATE)
			oModelNVY:Activate()
			cNVYCod := NVY->NVY_COD
			IIF(lOk, lOk := oModelNVY:SetValue('NVYMASTER', 'NVY_CGRUPO', cGrpCli), )
			IIF(lOk, lOk := oModelNVY:LoadValue('NVYMASTER', 'NVY_CCLIEN', cCliDes), ) //LoadValue para nao executar validacao, apenas na loja
			IIF(lOk, lOk := oModelNVY:SetValue('NVYMASTER', 'NVY_CLOJA', cLojDes), )
			IIF(lOk, lOk := oModelNVY:SetValue('NVYMASTER', 'NVY_CCASO', cCasNovo), )
			
			If lOk 
				lOk := oModelNVY:VldData() .And. oModelNVY:CommitData()
			EndIf
			
			If !lOk
				aAdd(aCodErro, cNVYCod)
				cRet += JA063GetErr(oModelNVY, {{'NVY_COD',cNVYCod}}, STR0003) //"Erro no remanejamento das despesas"  
				Exit
			EndIf
			oModelNVY:DeActivate()
			
		EndIf
		
		If lJA063DES
			ExecBlock( 'JA063DES', .F., .F., {cCliOri,cLojOri,cCaso,cCliDes,cLojDes} ) 
		EndIf
		
	Next
	
EndIf	
	
If lOk
	cRet := ""
	ProcRegua(0)
	IncProc(STR0088) // "Aguarde..."
EndIf

RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA063NSZ
Rotina para remanejamento do caso do processo

@Return oModelNSZ	 	Model

@param 	cCliOri      	Código do cliente origem
@param 	cLojOri     	Código da loja origem
@param 	cCaso       	Código do número do caso origem
@param 	cGrpCli  		Código do grupo de cliente origem
@param 	cCliDes  		Código do cliente destino
@param 	cLojDes  		Código da loja destino
@param 	cCasNovo  		Código do número do caso destino

@author Juliana Iwayama Velho
@since 09/16/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063NSZ(cCliOri,cLojOri,cCaso,cGrpCli,cCliDes,cLojDes,cCasNovo)
Local cQuery    := ""
Local aArea     := GetArea()
Local aAreaNSZ  := NSZ->(GetArea())
Local cRet      := CRLF + STR0051 + CRLF // "Processos: "
Local lOk       := .T.
Local cNSZCod   := ""
Local aCodErro  := {""}
Local nCtPR     := 0
Local nI        := 0
Local nY        := 0
Local aSQL      := {}
Local aPos      := {}
Local oModelNT9
Local lRemProc  := SuperGetMV('MV_JREMPRO',,.T.) // A rotina de remanejamento ira transferir somente os processos em andamento? (.T. -> Sim / .F. -> Nao)
Local cMotProc  := SuperGetMV('MV_JMOTREM',,'') //  Motivo padrão utilizado no remanejamento de Processos encerrados.
Local cPerJus  := SuperGetMV('MV_JTVENJF',,'1') //  Permitir alterar com justificativa as telas bloqueadas no encerramento do processo? (1=Sim;2=Não)   .

cQuery += "SELECT NSZ.R_E_C_N_O_ NSZRECNO " + CRLF
cQuery +=  " FROM "+RetSqlName("NSZ")+" NSZ " + CRLF
cQuery += " WHERE NSZ_FILIAL     = '"+xFilial("NSZ")+"'" + CRLF
cQuery +=   " AND NSZ.NSZ_CCLIEN = '" + cCliOri + "' " + CRLF
cQuery +=   " AND NSZ.NSZ_LCLIEN = '" + cLojOri + "' " + CRLF
cQuery +=   " AND NSZ.NSZ_NUMCAS = '" + cCaso   + "' " + CRLF
If lRemProc
	cQuery +=   " AND NSZ.NSZ_SITUAC = '1' " + CRLF
EndIf
cQuery +=   " AND NSZ.D_E_L_E_T_ = ' ' " + CRLF

aSQL := JurSQL(cQuery, {"NSZRECNO"})

nCtPR := Len(aSQL)
If nCtPR > 0
	
	ProcRegua(nCtPR)
	dbSelectArea("NSZ")
	For nI := 1 to nCtPR
		
		IncProc(STR0083 + AllTrim(Str(nI)) + STR0084 + AllTrim(Str(nCtPR)))//"Remanejando Processos: " e " de "
		
		NSZ->(dbGoTo(aSQL[nI][1]))
		
		If !JurIN(NSZ->NSZ_COD, aCodErro)
			
			oModelNSZ:SetOperation(MODEL_OPERATION_UPDATE)
			oModelNSZ:Activate()
			cNSZCod := NSZ->NSZ_COD
			IIF(lOk, lOk := oModelNSZ:SetValue( 'NSZMASTER', 'NSZ_CGRCLI', cGrpCli ), )
			IIF(lOk, lOk := oModelNSZ:LoadValue( 'NSZMASTER', 'NSZ_CCLIEN', cCliDes ), ) //LoadValue para nao executar validacao, apenas na loja
			IIF(lOk, lOk := oModelNSZ:SetValue( 'NSZMASTER', 'NSZ_LCLIEN', cLojDes ), )
			IIF(lOk, lOk := oModelNSZ:SetValue( 'NSZMASTER', 'NSZ_NUMCAS', cCasNovo), )
			
			oModelNT9 := oModelNSZ:GetModel("NT9DETAIL") 
			aPos := JFindMdlM(oModelNT9, "FwFldGet('NT9_CEMPCL') == '"+cCliOri+"' .And. FwFldGet('NT9_LOJACL') = '"+cLojOri+"' ", {"POSICAO"})
			If !Empty(aPos)
				For nY := 1 to Len(aPos)
					oModelNT9:GoLine(aPos[nY])
					IIF(lOk, lOk := oModelNT9:SetValue('NT9_CEMPCL', cCliDes), )
					IIF(lOk, lOk := oModelNT9:SetValue('NT9_LOJACL', cLojDes), )
				Next
			EndIf
      
			If NSZ->NSZ_SITUAC == "2" .And. cPerJus == '1'
				oModelNUV:SetOperation(MODEL_OPERATION_INSERT)
				oModelNUV:Activate() 
				IIF(lOk, lOk := oModelNUV:SetValue( 'NUVMASTER', 'NUV_CAJURI', cNSZCod ), )  
				IIF(lOk, lOk := oModelNUV:SetValue( 'NUVMASTER', 'NUV_USUALT', AllTrim(PswChave(__CUSERID)) ), )  
				IIF(lOk, lOk := oModelNUV:SetValue( 'NUVMASTER', 'NUV_DTALT' , Date() ), )  
				IIF(lOk, lOk := oModelNUV:SetValue( 'NUVMASTER', 'NUV_CMOTIV', cMotProc ), )
				IIF(lOk, lOk := oModelNUV:SetValue( 'NUVMASTER', 'NUV_JUSTIF', JurGetDados('NQX',1,xFilial('NQX') + cMotProc, 'NQX_DESC') ), )
				
				If lOk 
					lOk := oModelNUV:VldData() .And. oModelNUV:CommitData()
				EndIf
				
				If !lOk
					cRet += JA063GetErr(oModelNUV, {{'NUV_CAJURI',cNSZCod}}, STR0005) //"Erro no remanejamento dos processos"
					Exit
				EndIf
				
				oModelNUV:DeActivate()
			EndIf

			oModelNSZ:Activate()
			
			If lOk 
				lOk := oModelNSZ:VldData() .And. oModelNSZ:CommitData()
			EndIf
			
			If !lOk
				aAdd(aCodErro, cNSZCod)
				cRet += JA063GetErr(oModelNSZ, {{'NSZ_COD',cNSZCod}}, STR0005) //"Erro no remanejamento dos processos"
				Exit
			Endif
			oModelNSZ:DeActivate()
			
		EndIf
		
	Next
	
EndIf

If lOk
	cRet := ""
	ProcRegua(0)
	IncProc(STR0088) // "Aguarde..."
EndIf

RestArea(aAreaNSZ)
RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA063NVE
Filtra a consulta padrão de caso conforme o cliente

@Return cRet	Comando
@author Juliana Iwayama Velho
@since 14/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA063NVE()
Local cRet := "@#@#"

	If !Empty(MV_PAR01)
		cRet := "@#NVE->NVE_CCLIEN == '"+PadR(MV_PAR01,6)+"' .AND. NVE->NVE_LCLIEN == '"+PadR(MV_PAR02,2)+"'@#"
	EndIF
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063VNVE
Valida o caso

@Return lRet	.T./.F. As informações são válidas ou não
@author Juliana Iwayama Velho
@since 14/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA063VNVE()
Return IF(!EMPTY(mv_par01),ExistCpo("NVE",mv_par01+mv_par02+mv_par03),.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063NT0
Vincula o novo caso ao contrato do caso remanejado.

@author Felipe Bonvicini Conti
@since 06/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063NT0(cCliOri,cLojOri,cCaso,cGrpCli,cCliDes,cLojDes,cCasNovo)
Local lOk    := .T.
Local aArea  := GetArea()
Local cQuery := ""
Local aSQL   := {}
Local cRet   := STR0087 + CRLF + STR0052 + CRLF // "Vincula o caso novo ao Contrato" e "Contrato: "
Local nI, nQtd

	cQuery += " SELECT NT0.NT0_COD "+CRLF
	cQuery +=   " FROM " + RetSqlName("NT0") + " NT0 (NOLOCK) "+CRLF
	cQuery +=          " INNER JOIN " + RetSqlName("NUT") + " NUT (NOLOCK) ON ( NUT.NUT_FILIAL = '" + xFilial("NUT") +"' AND "+CRLF
	cQuery +=                                                                 " NUT.NUT_CCONTR = NT0.NT0_COD AND "+CRLF
	cQuery +=                                                                 " NUT.NUT_CCLIEN = '"+ cCliOri +"' AND "+CRLF
	cQuery +=                                                                 " NUT.NUT_CLOJA	 = '"+ cLojOri +"' AND "+CRLF
	cQuery +=                                                                 " NUT.NUT_CCASO  = '"+ cCaso   +"' AND "+CRLF
	cQuery +=                                                                 " NUT.D_E_L_E_T_ = ' ' )" + CRLF
	cQuery +=  " WHERE NT0.NT0_FILIAL = '" + xFilial("NT0") +"' "+CRLF
	cQuery +=    " AND NT0.D_E_L_E_T_ = ' ' " + CRLF

 	aSQL := JurSQL(cQuery, {"NT0_COD"})

	If !Empty(aSQL)
		nQtd := Len(aSQL)
		ProcRegua(nQtd)
		For nI := 1 To nQtd
			IncProc(STR0027 +" "+ AllTrim(Str(nI)) + STR0084 + AllTrim(Str(nQtd)))//"Contrato" ## " de "
			lOk := JurOperacao(MODEL_OPERATION_INSERT, "NUT", 1, /*Chave*/, {"NUT_CCONTR", "NUT_CCLIEN", "NUT_CLOJA", "NUT_CCASO"}, ;
			                                                                 {aSQL[nI][1] , cCliDes     , cLojDes    , cCasNovo   })
			If !lOk
				cRet += STR0047 + aSQL[nI][1] + STR0048 + CRLF // "Cód: " e " - Erro"
				Exit
			EndIf
		Next
	EndIf

	If lOk
		cRet := ""
		ProcRegua(0)
		IncProc(STR0088) // "Aguarde..."
	EndIf

	RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J063DelCas
Função utilizada para deletar o caso

@author Felipe Bonvicini Conti
@since 30/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J063DelCas(cCli, cLoj, cCaso)
Local aArea := GetArea()

	NVE->(dbSetOrder(1))
	NVE->(dbSeek(xFilial('NVE') + cCli + cLoj + cCaso))
	
	oModelNVE:SetOperation(MODEL_OPERATION_DELETE)
	oModelNVE:Activate()
	oModelNVE:CommitData()
	oModelNVE:DeActivate()
	
	RestArea(aArea)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063GetErr
Função utilizada para retornar o erro do Model

@author Felipe Bonvicini Conti
@since 01/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063GetErr(oModel, aDados, cRotina)
Local cRet := ""

Default cRotina := ""
Default aDados  := Nil

aErro := oModel:GetErrorMessage()
cRet += cRotina + CRLF  
cRet += JurShowErro( aErro, aDados, Nil, .F., .F.)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063ENCER
Função utilizada para encerrar o caso

@author Felipe Bonvicini Conti
@since 02/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063ENCER(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo)
Local lOk   := .T.
Local cRet  := ""
Local aArea := GetArea()
Local cPart   := JurUsuario(__CUSERID)
Local aMaster := {}

	NVE->(dbSetOrder(1))
	If NVE->(dbSeek(xFilial('NVE') + cCliOri + cLojOri + cCasoOri))
	
		oModelNVE:SetOperation(MODEL_OPERATION_UPDATE)
		oModelNVE:Activate()
    
		If Empty(oModelNVE:GetValue('NVEMASTER', 'NVE_DTENCE'))
			IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_SITUAC', '2'), )
			IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_DTENCE', dDataBase), )
			IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_DETENC', STR0004), )
			IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_CPART3', cPart ), ) 
		EndIf
		IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_CCLINV', cCliDes), )
		IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_CLJNV', cLojDes), )
		IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_CCASNV', cCasNovo), )
		IIF(lOk, lOk := oModelNVE:SetValue('NVEMASTER', 'NVE_REVISA', '2'), ) // Seto como não revisado.
		IIF(lOk, lOk := oModelNVE:LoadValue('NVEMASTER', 'NVE_DTREAB', CtoD('')), )
		IIF(lOk, lOk := oModelNVE:LoadValue('NVEMASTER', 'NVE_DETREA', ''), )
		IIF(lOk, lOk := oModelNVE:LoadValue('NVEMASTER', 'NVE_CPART4', ''), )

		If lOk
			lOk := oModelNVE:VldData() .And. oModelNVE:CommitData()
		EndIf
		
		If !lOk
			AAdd( aMaster, {'NVE_CCLIEN', cCliOri } )
			AAdd( aMaster, {'NVE_LCLIEN', cLojOri } )
			AAdd( aMaster, {'NVE_NUMCAS', cCasoOri} )
			AAdd( aMaster, {'NVE_CPART3', cPart   } )

			cRet += JA063GetErr(oModelNVE, aMaster, STR0069) //"Erro ao encerrar o caso origem"
			
		EndIf
		oModelNVE:DeActivate()

	EndIf

	If lOk
		cRet := ""
		ProcRegua(0)
		IncProc(STR0088) // "Aguarde..."
	EndIf

	RestArea(aArea)
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063GETCP
Função utilizada para retornar o valor encontrado no Array

@author Felipe Bonvicini Conti
@since 02/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063GETCP(aDados, cCampo)
Local nQtd := LEN(aDados)
Local xValor
Local nI

	For nI := 1 to nQtd
		
		If aDados[nI][1] == cCampo
			
			Do Case
				Case aDados[nI][2] == NIL
					xValor := CriaVar(aDados[nI][1], .F.)
					
				Case ValType(aDados[nI][2]) == "C"
					xValor := AllTrim(aDados[nI][2])
					
				OtherWise
					xValor := aDados[nI][2]
					
			EndCase
			Exit
			
		EndIf
		
	Next
	
Return xValor

//-------------------------------------------------------------------
/*/{Protheus.doc} JA63NVEX
Função utilizada para incluir nas tabelas relacionadas a NVE

@author Felipe Bonvicini Conti
@since 05/10/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA63NVEX(oModelNVE, cTabela, cCpoCaso, cCliOld, cLojOld, cCasOld, cCliDes, cLojDes, cCodNovo, cTitulo, cCpoCOD)
Local oModelX := oModelNVE:GetModel(cTabela+'DETAIL')
Local cRet    := ""
Local cAux    := ""
Local aErroX  := {""}
Local nCt     := 0
Local nI      := 0
Local lOK_X   := .T.
Local aArea   := GetArea()
Local cCodigo := ""
Local cSigla  := ""
Local nOrder  := 2

cAux := CRLF + cTitulo + CRLF

If cTabela == "NT7"
	nOrder := 1
EndIf

//Limpa os registros existentes no grid do caso destino
For nCt := 1 To oModelX:GetQtdLines()
	oModelX:GoLine(nCt)
	oModelX:DeleteLine()
Next nCt

&(cTabela)->( dbGoTop() )
ProcRegua( &(cTabela)->( RecCount() ) )

DbSelectArea(cTabela)
&(cTabela)->(DbSetOrder(nOrder))

If &(cTabela)->(dbSeek(xFilial(cTabela)+cCliOld+cLojOld+cCasOld))
	
	While !&(cTabela)->(Eof()) .and.;
		&(cTabela+"->"+"("+cTabela+"_FILIAL+"+cTabela+"_CCLIEN+"+cTabela+"_CLOJA+"+cCpoCaso+")") == xFilial(cTabela)+cCliOld+cLojOld+cCasOld
		
		cCodigo := IIF( ValType(&(cTabela+'->'+cCpoCOD)) == "C", &(cTabela+'->'+cCpoCOD), Alltrim(STR( &(cTabela+'->'+cCpoCOD) )) )
		
		If !JurIN( cCodigo, aErroX )
			
			If !(oModelX:AddLine() > 0)
				lOK_X := .F.
				cAux += "	" + JA063GetErr(oModelNVE, {{cCpoCOD, cCodigo}}, STR0057) //"Erro no remanejamento das tabelas relacionas ao caso"
				Exit
			EndIf
			
			For nI := 1 to &(cTabela)->(Fcount())

				If cTabela == 'NUU' .and. JurIN(NUU->(FieldName(nI)), {'NUU_TPHORA', 'NUU_VLHORA', 'NUU_CTABH'})
					oModelX:LoadValue( &(cTabela)->(FieldName(nI)), &(cTabela)->(FieldGet(nI)) )
				ElseIf !JurIN(&(cTabela)->(FieldName(nI)), {cTabela+"_FILIAL", cCpoCOD, cTabela+"_CCLIEN", cTabela+"_CLOJA", cCpoCaso})

					If &(cTabela)->(FieldName(nI)) == cTabela+"_CPART"
						cSiga := JurGetDados('RD0',1,xFilial('RD0')+ &(cTabela+"->"+cTabela+"_CPART"),'RD0_SIGLA')
						oModelX:SetValue(cTabela+"_SIGLA", cSiga )
					Else
						IF !Empty(&(cTabela)->(FieldGet(nI)))  
							oModelX:SetValue( &(cTabela)->(FieldName(nI)), &(cTabela)->(FieldGet(nI)) )
						EndIf
					EndIf
				EndIf
				
			Next
			
			If !oModelX:VldData()
				lOK_X := .F.
				aAdd(aErroX, cCodigo)
				cAux += "	" + JA063GetErr(oModelNVE, {{cCpoCOD, cCodigo}}, STR0057) //"Erro no remanejamento das tabelas relacionas ao caso"
				Exit
			Endif
			
		EndIf
		IncProc()
		&(cTabela)->(dbSkip())
		
	EndDo
	
Endif
If !lOK_X
	cRet += cAux
EndIF

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J063ValPag()
Rotina que valida se o cliente é Cliente/Pagador ou Somente Pagador

@Param    cCliOri  - Cliente origem
@Param    cLojOri  - Loja Origem
@Param    cCliDes  - Cliente destino
@Param    cLojDes  - Loja destino

@author Jorge Luis Branco Martins Junior
@since 04/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J063ValPag(cTipo, cCliente, cLoja)
Local lRet := .T.
Local aArea := GetArea()
Local aAreaSA1 := SA1->(GetArea())


If !Empty(cLoja)
	SA1->(DbSetOrder(1))
	If lRet := SA1->(dbSeek(xFilial("SA1") + cCliente + cLoja ))
		If JurGetDados('NUH',1,xFilial('NUH') + cCliente + cLoja, 'NUH_PERFIL') == '2'
			Do Case
			Case UPPER(cTipo) == "O"
				JurMsgErro(STR0078)//"Esse cliente não pode ter caso pois é somente pagador (Cliente origem)"
				lRet := .F.
			Case UPPER(cTipo) == "D"
				JurMsgErro(STR0079)//"Esse cliente não pode ter caso pois é somente pagador (Cliente destino)"
				lRet := .F.
			End Case
		EndIf
	Else 
		JurMsgErro(STR0109) //"Cliente/Loja não cadastrado."
	EndIf	
Endif

RestArea(aAreaSA1)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J063ValPag()
Rotina para preenchimento automatico de Cliente e Loja
@Param    cCaso    - Caso do Cliente
@Param    cCliOri  - Cliente origem
@Param    cLojOri  - Loja Origem

@author Clovis Eduardo Teixeira
@since 04/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J063Prenche(cCaso, oCliOri, oLojOri)
Local lRet := .T.

	If !Empty(oLojOri:GetValue()) .And. !Empty(oCliOri:GetValue())
		If cNumCaso == '2' .And. !Empty(cCaso)
			oCliOri:SetValue(Posicione('NVE',3,xFilial('NVE') + cCaso, 'NVE_CCLIEN'))
			Eval(oCliOri:oCampo:bChange)
			cGetClie := JurGetDados('NVE',3,xFilial('NVE') + cCaso, 'NVE_CCLIEN')
			oLojOri:SetValue(Posicione('NVE',3,xFilial('NVE') + cCaso, 'NVE_LCLIEN'))
			Eval(oLojOri:oCampo:bChange)
			cGetLoja := JurGetDados('NVE',3,xFilial('NVE') + cCaso, 'NVE_LCLIEN')
		EndIf
	Else
		lRet := .F.
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExistCaso()
Rotina para validar se existe o caso informado

@author Felipe Bonvicini Conti
@since 29/05/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExistCaso(cCliente, cLoja, cCasoDest, lMsg, nIndice)
Local lRet  := .F.
Local aArea := GetArea()

Default lMsg := .F.
Default nIndice := IIF(cNumCaso == '1', 1, 3)

	Do Case
		Case nIndice == 1
			If lMsg
				lRet := ExistCpo("NVE", cCliente + cLoja + cCasoDest, 1)
			Else
				NVE->(dbSetOrder(1))
				lRet := NVE->(dbSeek(xFilial("NVE") + cCliente + cLoja + cCasoDest)) // .And. NVE->NVE_SITUAC = "1"
			EndIf
			
		Case nIndice == 3
			If lMsg
				lRet := ExistCpo("NVE", cCasoDest, 3)
			Else
				NVE->(dbSetOrder(3))
				lRet := NVE->(dbSeek(xFilial("NVE") + cCasoDest))
			EndIf
			
	End Case
	
	RestArea(aArea)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA063REbil()
Verificação para Clientes Ebilling

@author Jorge Luis Branco Martins Junior
@since 01/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA063REbil(cTSCod,cFase,cTarefa,cAtivi)
Local aArea  := GetArea()
Local oModel := FWModelActive()
Local lRet	 := .F. 

	If oModel:LoadValue('NUEMASTER', 'NUE_CFASE' , cFase	 )
		If oModel:LoadValue('NUEMASTER', 'NUE_CTAREF', cTarefa)
			If oModel:LoadValue('NUEMASTER', 'NUE_CTAREB', cAtivi )
		 		lRet := .T.
		  EndIf
		EndIf 	
	EndIf

RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J063Reabre()
Rotina para reabrir o caso

@author Felipe Bonvicini Conti
@since 06/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J063Reabre(cCliDes, cLojDes, cCasoDest)
Local lOk      := .T.
Local cRet     := ""
Local aArea    := GetArea()
Local cPart    := JurUsuario(__CUSERID)
Local cSigla   := JurGetDados("RD0", 1, xFilial("RD0")+cPart, "RD0_SIGLA")
Local aCampos  := {}
Local avalores := {} 

	NVE->(dbSetOrder(1))
	If NVE->(dbSeek(xFilial("NVE")+cCliDes+cLojDes+cCasoDest)) .And. NVE->NVE_SITUAC == "2" // Se o caso estiver encerrado, reabro!
		
		aCampos  := {"NVE_SITUAC", "NVE_DTREAB", "NVE_DETREA", "NVE_CPART4", "NVE_DTENCE", "NVE_DETENC", "NVE_CPART3"}
		aAdd(aValores, "1")
		aAdd(aValores, dDataBase)
		aAdd(aValores, STR0091+cSigla+STR0092)  // "Reaberto por " e " na rotina de remanejamento de casos."
		aAdd(aValores, cPart)
		aAdd(aValores, CTOD(""))
		aAdd(aValores, "")
		aAdd(aValores, "")

		lOk := JurOperacao(MODEL_OPERATION_UPDATE, "NVE", 1, xFilial("NVE")+cCliDes+cLojDes+cCasoDest, aCampos, aValores)
    
		If lOk
			cRet := ""
			ProcRegua(0)
			IncProc(STR0088) // "Aguarde..."
		Else
			cRet += CRLF + STR0093 + cCasoDest + CRLF // "Erro ao reabrir o caso: "
		EndIf
	

	EndIf

	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063TBLote
Remaneja o Lançamento tabelado em lote, removendo o caso antigo do lote e 
criando novo lote para o caso novo, se no lote antigo houver apenas o caso antigo, 
então este é finalizando colocando como Ano-Mês final o da data do remanejamento.

@author Felipe Bonvicini Conti
@since 06/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA063TBLote(cCliOri,cLojOri,cCasoOri,cGrpDes,cCliDes,cLojDes,cCasNovo) // Lançamento tabelado em lote
Local lOk       := .T.
Local cRet      := ""
Local aArea     := GetArea()
Local cQuery    := ""
Local aSQL      := {}
Local aDados    := {}
Local nQtd, nI, nY

	cQuery := " SELECT NWN.NWN_CLOTE, NWN.NWN_CPART "+CRLF
	cQuery +=   " FROM " + RetSqlName("NWN") + " NWN (NOLOCK) "+CRLF
	cQuery +=  " WHERE NWN.NWN_FILIAL = '" + xFilial("NWN") +"' "+CRLF
	cQuery +=    " AND NWN.NWN_CCASO  = '"+cCasoOri+"' "+CRLF
	cQuery +=    " AND NWN.D_E_L_E_T_ = ' ' "+CRLF
	
	aSQL := JurSQL(cQuery, {"NWN_CLOTE", "NWN_CPART"})

	nQtd := Len(aSQL)
	For nI := 1 to nQtd
		ProcRegua(nQtd)
		NWM->(dbSetOrder(1))
		If lOk .and. NWM->(dbSeek(xFilial("NWM") + aSQL[nI][1]))

			IncProc(STR0095 + AllTrim(Str(nI)) + STR0084 + AllTrim(Str(nQtd))) // "Lançamento tabelado em lote: " e " de "

			aDados := {}
			For nY:= 1 to NWM->(Fcount())
				aADD(aDados, { NWM->(FieldName(nY)), NWM->(FieldGet(nY)) })
			Next

			// Copio o cabeçalho
			oModelNWM:SetOperation(MODEL_OPERATION_INSERT)
			oModelNWM:Activate()
			IIF(lOk, lOk := oModelNWM:SetValue("NWMMASTER", "NWM_CGRUPO", cGrpDes), )
			IIF(lOk, lOk := oModelNWM:LoadValue("NWMMASTER", "NWM_CCLIEN", cCliDes), ) //LoadValue para nao executar validacao, apenas na loja
			IIF(lOk, lOk := oModelNWM:SetValue("NWMMASTER", "NWM_CLOJA", cLojDes), )

			For nY := 1 to NWM->(Fcount())
				If !JurIN(NWM->(FieldName(nY)), {"NWM_FILIAL", "NWM_COD", "NWM_CGRUPO", "NWM_CCLIEN", "NWM_CLOJA"})
					oModelNWM:LoadValue( "NWMMASTER", NWM->(FieldName(nY)), JA063GETCP(aDados, NWM->(FieldName(nY))) )
				EndIf
			Next
            
			IIF(lOk, lOk := oModelNWM:SetValue("NWNDETAIL", "NWN_CCASO", cCasNovo), )
			IIF(lOk, lOk := oModelNWM:SetValue("NWNDETAIL", "NWN_CPART", aSQL[nI][2]), ) // Participante
			IIF(lOk, lOk := oModelNWM:SetValue("NWNDETAIL", "NWN_SIGLA", POSICIONE("RD0", 1, xFilial("RD0")+aSQL[nI][2], "RD0_SIGLA")), ) // Sigla
			IIF(lOk, lOk := oModelNWM:SetValue("NWMMASTER", "NWM_SIGLA", POSICIONE("RD0", 1, xFilial("RD0")+aSQL[nI][2], "RD0_SIGLA")), ) // Sigla
            
			If lOk 
				lOk := oModelNWM:VldData() .And. oModelNWM:CommitData()
			EndIf
			
			If !lOk
				cRet += JA063GetErr(oModelNWM, {{'NWN_CLOTE', aSQL[nI][1]}}, STR0095 ) //"Erro ao remanejar lançamento tabelado em lote"
				Exit
			EndIf
			oModelNWM:DeActivate()

			If lOk // Se inseriu corretamente, então verifico se o lote apenas tinha o caso origem vinculado, se sim, então removo-o e finalizo o lote, caso contrario apenas removo o caso.

				If lOk := JurOperacao(MODEL_OPERATION_DELETE, "NWN", 1, xFilial("NWM")+aSQL[nI][1]+cCasoOri) // Removo o Caso do Lote antigo

					If J063ZeroCasoLote(aSQL[nI][1]) // Se não tiver mais nenhum caso no lote, então encerro o lote
						NWM->(dbSetOrder(1))
						If NWM->(dbSeek(xFilial("NWM") + aSQL[nI][1]))
							RecLock("NWM",.F.)
							NWM->NWM_AMFIM := StrZero(Year(Date()), 4) + StrZero(Month(Date()),2)
							NWM->(MsUnlock())
						EndIf
					EndIf

				EndIf
			EndIf

		Else
			cRet += CRLF + STR0096 + cCasNovo + STR0097 + aSQL[nI][1] + CRLF // "Erro ao remanejar lançamento tabelado em lote: Caso - " e " Lote - "
			Exit
		EndIf
	Next

	If lOk
		cRet := ""
		ProcRegua(0)
		IncProc(STR0088) // "Aguarde..."
	EndIf

	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J063ZeroCasoLote(cLote)
Função utilizada para verificar se o lote não está mais vinculado a nenhum caso

@author Felipe Bonvicini Conti
@since 08/11/2012
/*/
//-------------------------------------------------------------------*/
Static Function J063ZeroCasoLote(cLote)
Local cQry := ""

Default cLote := ""

	cQry := " SELECT COUNT(NWN.R_E_C_N_O_) QTD "+CRLF
	cQry +=   " FROM " + RetSqlName("NWN") + " NWN (NOLOCK) "+CRLF
	cQry +=  " WHERE NWN.NWN_FILIAL = '" + xFilial("NWN") +"' "+CRLF
	cQry +=    " AND NWN.NWN_CLOTE  = '"+cLote+"' "+CRLF
	cQry +=    " AND NWN.D_E_L_E_T_ = ' ' "+CRLF

Return JurSQL(cQry, "QTD")[1][1] == 0

//-------------------------------------------------------------------
/*/{Protheus.doc} JA063Hist(nRecnoOri,cCasNovo)
Função utilizada para inserir novo histórico do remanejamento do caso.

@author Felipe Bonvicini Conti
@since 09/11/2012
/*/
//-------------------------------------------------------------------*/
Static Function JA063Hist(nRecnoOri,cCasNovo)
Local cRet     := STR0098 + STR0099 // "Gravando" e "Histórico do Remanejamento."
Local lOk      := .T.
Local aArea    := GetArea()
Local aCampos  := {"NY1_CCLIEN","NY1_CLOJA","NY1_CCASO","NY1_DTREM","NY1_CPART","NY1_PERINI","NY1_PERFIM","NY1_REVISA","NY1_DTREVI","NY1_CPARTR","NY1_OBS","NY1_SEQ"}
Local aValores := {}

	ProcRegua(1)
	IncProc(STR0099 + STR0100 + cCasNovo) // "Histórico do Remanejamento" e "Caso: "

	NVE->(dbGoTo(nRecnoOri))

	aAdd(aValores, NVE->NVE_CCLIEN) // "NY1_CCLIEN"
	aAdd(aValores, NVE->NVE_LCLIEN) // "NY1_CLOJA"
	aAdd(aValores, cCasNovo) // "NY1_CCASO"
	aAdd(aValores, DToS(dDataBase)) // "NY1_DTREM"
	aAdd(aValores, JurUsuario(__CUSERID)) // "NY1_CPART"
	aAdd(aValores, J063HistDtIni(cCasNovo, NVE->NVE_DTENTR)) // "NY1_PERINI"
	aAdd(aValores, DToS(dDataBase)) // "NY1_PERFIM"
	aAdd(aValores, NVE->NVE_REVISA) // "NY1_REVISA"
	aAdd(aValores, NVE->NVE_DTREVI) // "NY1_DTREVI"
	aAdd(aValores, NVE->NVE_CPARTR) // "NY1_CPARTR"
	aAdd(aValores, NVE->NVE_OBSREV) // "NY1_OBS" 
	aAdd(aValores, J063HistSeq(cCasNovo)) // "NY1_SEQ" 

	lOk := JurOperacao(MODEL_OPERATION_INSERT, "NY1", /*Indice*/, /*Chave*/, aCampos, aValores)

	If lOk
		cRet := ""
		ProcRegua(0)
		IncProc(STR0088) // "Aguarde..."
	Else
		cRet += CRLF + STR0101 + STR0099 + STR0100 +cCasNovo+ CRLF // "Erro ao gravar o " e "Histórico do Remanejamento" e "Caso: "
	EndIf

	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J063HistDtIni(cCaso)
Função utilizada para buscar a data final do histórico do caso.

@author Felipe Bonvicini Conti
@since 10/11/2012
/*/
//-------------------------------------------------------------------*/
Static Function J063HistDtIni(cCaso, cData)
Local cRet := ""
Local cQry := ""

	cQry := " SELECT ISNULL(MAX(NY1_PERFIM), 'ZERO') DATAFIM "+CRLF
	cQry +=   " FROM " + RetSqlName("NY1") + " (NOLOCK) "+CRLF
	cQry +=  " WHERE NY1_FILIAL = '" + xFilial("NY1") +"' "+CRLF
	cQry +=    " AND NY1_CCASO  = '"+cCaso+"' "+CRLF
	cQry +=    " AND D_E_L_E_T_ = ' ' "+CRLF

	If AllTrim(cRet := JurSQL(cQry, "DATAFIM")[1][1]) == "ZERO"
		cRet := cData
	EndIF

Return cRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} J063HistSeq(cCaso)
Função utilizada para buscar a numeração sequencial para o Caso.

@author Jacques Alves Xavier
@since 17/12/2012
/*/
//-------------------------------------------------------------------*/
Static Function J063HistSeq(cCaso)
Local nRet := 0  
Local cQry := ""

	cQry := " SELECT ISNULL(MAX(NY1_SEQ), 0) + 1 NY1_SEQ "+CRLF
	cQry +=   " FROM " + RetSqlName("NY1") + " (NOLOCK) "+CRLF
	cQry +=  " WHERE NY1_FILIAL = '" + xFilial("NY1") +"' "+CRLF
	cQry +=    " AND NY1_CCASO  = '"+cCaso+"' "+CRLF
	cQry +=    " AND D_E_L_E_T_ = ' ' "+CRLF

	nRet := JurSQL(cQry, "NY1_SEQ")[1][1] 

Return nRet

/*/{Protheus.doc} J063VldNT9
Validar os campos da tabela NT9 passados como parâmetros para a função.

@author Julio de Paula Paz
@since 18/08/2014
@version 1.0
/*/
Function J063VldNT9(cCampo)
Local lRet := .T.

Begin Sequence
   Do Case
      Case cCampo == "NT9_CEMPCL"
           lRet := JVldClRst(FwFldGet("NT9_CEMPCL"),FwFldGet("NT9_LOJACL")) 
      Case cCampo == "NT9_LOJACL"
           lRet := ExistCpo('SA1',FWFldGet('NT9_CEMPCL')+FWFldGet('NT9_LOJACL'))                                                        
      Case cCampo == "NT9_CMUNIC"
           lRet := ExistCpo('CC2',FWFldGet('NT9_ESTADO')+FWFldGet('NT9_CMUNIC'))                                                        
   EndCase
End Sequence

Return lRet
