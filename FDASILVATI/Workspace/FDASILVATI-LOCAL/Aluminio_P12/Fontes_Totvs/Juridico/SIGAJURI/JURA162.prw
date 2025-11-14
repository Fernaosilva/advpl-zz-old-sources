#INCLUDE "JURA162.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'MSOLE.CH'

//UtilizaÁ„o de vari·vel static para n„o utilizar a funÁ„o FWAliasInDic a cada validaÁ„o, comprometendo a performance das rotinas
Static lNY2InDic := Nil
Static lNYKInDic := Nil
Static lNYLInDic := Nil
Static lActive   := .F.
Static aConfPesq := {}
Static xVarTAJ   := '' // Variavel Static do CÛdigo do Tipo de assunto juridico para passagem de valores entre funÁıes

Static __nCntNQ3	  := 0	// Variavel para quantidade de registros na fila de impress„o - ListaColImp 

Static __cTipoPesq := "1"

//<- Encapsulamento: TPPesq  ->
Static Function SetTPPesq(xVal)
Return __cTipoPesq := xVal

Static Function GetTPPesq()
Return __cTipoPesq

//<- Encapsulamento: nCntNQ3  ->
Static Function SetNCntNQ3(nQdade)
Return __nCntNQ3 := nQdade

Static Function GetNCntNQ3()
Return __nCntNQ3

Static _aCampGrid := {}


//---------------------------------------------------------------------
/*/{Protheus.doc} JURA162
Pesquisa de Processos 

@author Felipe Bonvicini Conti
@since 28/09/2009
@version 1.0
/*/
//---------------------------------------------------------------------
Function JURA162(cTpPesq)
Local aSize162		:= FWGetDialogSize( oMainWnd )
Local oPnlRPesq, oPnlRPesqC, oSplPesq
Local oSplPesqC, oSplPesqL, oPnlScrA, oPnlLista
Local oBtnPesq, oBtnClear, oBtnSair
Local oDescConf, oBtnFilaImp, oLstFila, oBtnCorrec
Local oBtnVis, oBtnInc, oBtnAlt
Local oBtnExc, oBtnLevan, oBtnRelat
Local cCfgFila
Local aPosTela   := {}
Local nSelect    := 0
Local nClicked   := 0
Local cUser      := __CUSERID
Local lClicado   := .F.
Local lDesAtivo  := .F.
Local lVincAtivo := .F.
Local cThread	 := SubStr(AllTrim(Str(ThreadId())),1,4)
Local aItems	 := {'',STR0038, STR0039, STR0040}
Local nI, aTables
Local lRet 		 := FWAliasInDic("NYB")
Local nCntFila	 := 0
Local lAnoMes	 := (SuperGetMV('MV_JVLHIST',, '2') == '1')
Local oDlg162
Local aCampFila := {}

Private lPesquisa	:= .T.
Private cSQLFeito	:= ''
Private lPesquisou	:= .F.
Private oCmbConfig	:= Nil
Private aHead		:= {}
Private aNTE		:= {}
Private aObj		:= {}
Private oDescCount
Private oCountFila
Private oPnlLPesq
Private oLstPesq

Public cGrpRest		:= JurGrpRest()
Public c162TipoAs	:= ''
 

Default cTpPesq		:= "1" //Processo

If !lRet
	JurMsgErro(STR0141)//"… necess·rio rodar o pacote de atualizaÁ„o do chamado TPCJNI, devido a nova estrutura de tipos de assuntos jurÌdicos. Verifique no portal do cliente."
Else
		
	INCLUI := .F.
	ALTERA := .T.
	
	SetTPPesq(cTpPesq)
	
	aTables := JURRELASX9('NSZ', .F.)
	For nI := 1 to LEN(aTables)
	  REGTOMEMORY(aTables[nI],.T.,,.F.)
	  M->&(aTables[nI]+'_FILIAL') := xFILIAL(aTables[nI])
	Next
	
	lActive := .T.
	
	DEFINE MSDIALOG oDlg162 TITLE STR0007 FROM aSize162[1], aSize162[2] TO aSize162[3], aSize162[4] Style DS_MODALFRAME OF oDlg162 PIXEL //"Pesquisa de Processos"
	
	//*********************************************************** Configura Pesquisa ****************************************************************
	oPnlLPesq := tPanel():New(0,0,'',oDlg162,,,,,,0,0)
	oPnlRPesq := tPanel():New(0,0,'',oDlg162,,,,,,0,0)
	
	oPnlLPesq:nWidth := 100
	oPnlLPesq:Align := CONTROL_ALIGN_LEFT
	oPnlRPesq:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlLPesq:nCLRPANE := RGB(240,240,240)
	oPnlRPesq:nCLRPANE := RGB(255,255,255)
	
	oPnlRPesqC := tPanel():New(0,0,'',oPnlRPesq,,,,,,0,0)
	oPnlRPesqC:nHeight := 25
	oPnlRPesqC:Align := CONTROL_ALIGN_TOP
	oPnlRPesqC:nCLRPANE := RGB(240,240,240)
	
	oSplPesq := tSplitter():Create(oPnlRPesq)
	oSplPesq:setOrient(1)
	oSplPesq:SetOpaqueResize(.T.)
	oSplPesq:Align := CONTROL_ALIGN_ALLCLIENT
	
	oSplPesqS := tPanel():New(0,0,'',oSplPesq,,,,,,0,180)
	oSplPesqL := tPanel():New(0,0,'',oSplPesq,,,,,,0,0)
	oSplPesqS:Align := CONTROL_ALIGN_TOP
	oSplPesqL:Align := CONTROL_ALIGN_ALLCLIENT
	oSplPesqS:nCLRPANE := RGB(240,240,240)
	oSplPesqL:nCLRPANE := RGB(240,240,240)
	
	oSplPesqC := TScrollArea():New(oSplPesqS,0,0,0,0,.T.,.T.,.T.)
	oSplPesqC:Align := CONTROL_ALIGN_ALLCLIENT
	oSplPesqC:nCLRPANE := RGB(255,255,255)
	oSplPesqC:ReadClientCoors(.T.,.T.)
	
	oPnlScrA := tPanel():New(0,0,'',oSplPesqC,,,,,,0,0)
	oSplPesqC:SetFrame( oPnlScrA )
	oPnlScrA:nHeight := oSplPesqC:nHeight
	oPnlScrA:nWidth  := oSplPesqC:nWidth
	oPnlScrA:nCLRPANE := RGB(255,255,255)
	
	//*************** Panel Fila Impress„o ***********************
	oPnlCfgFila := tPanel():New(0,0,'',oSplPesqL,,,,,,60,15)
	oPnlCfgFila:Align := CONTROL_ALIGN_TOP
	oPnlCfgFila:nCLRPANE := RGB(240,240,240)
	
	//*************** Panel BotÙes (oPnlLPesq) *******************
	
	//Alteracao na ordem de ciracao dos componentes para que o combo de pesquisa seja criado primeiro
	//para que possa ser verificado a restricao de acesso a cadastro nas linhas abaixo
	//Eng. Clovis Eduardo
	//Analisar perfomance retirar refaz na primeira chamada!
	
	oCmbConfig := TJurCmbBox():New(10,10,80,10,oPnlRPesqC,GetNomesConf(),{|| DelAll(@aObj, @aPosTela), JA162ScrAr(@oPnlScrA,oCmbConfig,@aPosTela),;
	  																			RefazTela(oPnlScrA, @aObj, oCmbConfig, @aPosTela, @nSelect),;
																				ZeraLista(oLstPesq,aObj), SetCpoMemory(aObj),;
																				DelAllReg(cUser, cThread, oLstFila, oSplPesqL, oPnlFila),;
																				ListaHead(oLstPesq)})
	
	oCmbConfig:oCombo:bLostFocus := {|| oBtnPesq:SetFocus()}
	oCmbConfig:SetAlign(CONTROL_ALIGN_LEFT)
	
	oBtnPesq := tButton():New(10,10,STR0001,oPnlLPesq,{|| Pesquisar(aObj, oLstPesq, ,oCmbConfig )},10,20,,,,.T.) //"Pesquisar"
	oBtnPesq:Align := CONTROL_ALIGN_TOP
	
	If GetTPPesq() == "1"
		oBtnVis := tButton():New(10,10,STR0002,oPnlLPesq,{|| IIF (((('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest .Or. 'MATRIZ' $ cGrpRest) .And. JA162AcRst('14', 2)) .Or. Empty(cGrpRest)),JA162Menu(1,oLstPesq,,oCmbConfig),JurMsgErro(STR0066,'JURA162')) },10,10,,,,.T.) //"Visualizar"
		oBtnVis:Align := CONTROL_ALIGN_TOP
		oBtnInc := tButton():New(10,10,STR0003,oPnlLPesq,{|| IIF (((('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest .Or. 'MATRIZ' $ cGrpRest) .And. JA162AcRst('14', 3)) .Or. Empty(cGrpRest)),JA162Menu(3,oLstPesq,aObj,oCmbConfig),JurMsgErro(STR0066,'JURA162')) },10,10,,,,.T.) //"Incluir"
		oBtnInc:Align := CONTROL_ALIGN_TOP
		oBtnAlt := tButton():New(10,10,STR0004,oPnlLPesq,{|| IIF (((('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest .Or. 'MATRIZ' $ cGrpRest) .And. JA162AcRst('14', 4)) .Or. Empty(cGrpRest)),JA162Menu(4,oLstPesq,aObj,oCmbConfig),JurMsgErro(STR0066,'JURA162')) },10,10,,,,.T.) //"Alterar"
		oBtnAlt:Align := CONTROL_ALIGN_TOP
		oBtnExc := tButton():New(10,10,STR0005,oPnlLPesq,{|| IIF (((('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest .Or. 'MATRIZ' $ cGrpRest) .And. JA162AcRst('14', 5)) .Or. Empty(cGrpRest)),JA162Menu(5,oLstPesq,aObj,oCmbConfig),JurMsgErro(STR0066,'JURA162')) },10,10,,,,.T.) //"Excluir"
		oBtnExc:Align := CONTROL_ALIGN_TOP
	Else
		oBtnVis := tButton():New(10,10,'&'+STR0002,oPnlLPesq,{|| JA162Menu(1,oLstPesq,,oCmbConfig)},10,10,,,,.T.) //"Visualizar"
		oBtnVis:Align := CONTROL_ALIGN_TOP
		oBtnInc := tButton():New(10,10,'&'+STR0003,oPnlLPesq,{|| JA162Menu(3,oLstPesq,aObj,oCmbConfig)},10,10,,,,.T.) //"Incluir"
		oBtnInc:Align := CONTROL_ALIGN_TOP
		oBtnAlt := tButton():New(10,10,'&'+STR0004,oPnlLPesq,{|| JA162Menu(4,oLstPesq,aObj,oCmbConfig)},10,10,,,,.T.) //"Alterar"
		oBtnAlt:Align := CONTROL_ALIGN_TOP
		oBtnExc := tButton():New(10,10,'&'+STR0005,oPnlLPesq,{|| JA162Menu(5,oLstPesq,aObj,oCmbConfig)},10,10,,,,.T.) //"Excluir"
		oBtnExc:Align := CONTROL_ALIGN_TOP
	EndIf
	
	oBtnClear := tButton():New(10,10,STR0006,oPnlLPesq,{|| LimpaPesq(aObj)},10,10,,,,.T.) //"Limpar"
	oBtnClear:Align := CONTROL_ALIGN_TOP
	
	If GetTPPesq() == "1"
		oBtnFilaImp := tButton():New(10,10,STR0034,oPnlLPesq,{||PnlFila(oSplPesqL, oPnlFila)},10,10,,,,.T.) //"Fila de Impress„o"
		oBtnFilaImp:Align := CONTROL_ALIGN_TOP
	EndIf
	
	If GetTPPesq() $ "1/3"
		If lAnoMes .And. JurExTabH()
			oBtnCorrec := tButton():New(10,10,STR0036 + "  >",oPnlLPesq,{| oObj | IIf(Empty(oLstPesq:aCols),Alert(STR0014),MenuCorr(oLstPesq,oObj,aTables))},10,10,,,,.T.) //CorreÁ„o Monet·ria
		Else
			oBtnCorrec := tButton():New(10,10,STR0036,oPnlLPesq,{|| JA162BCorr(oLstPesq,aTables,val(GetTPPesq()),.F.) },10,10,,,,.T.) //CorreÁ„o Monet·ria
		EndIf
		oBtnCorrec:Align := CONTROL_ALIGN_TOP
	EndIf
	
	If GetTPPesq() == "3"
	
		oBtnLevan := tButton():New(10,10,STR0082 + "  >",oPnlLPesq,{| oObj | IIf(Empty(oLstPesq:aCols),Alert(STR0014),MenuLev(oLstPesq,oObj))},10,10,,,,.T.) //"Levantamento"
		oBtnLevan:Align := CONTROL_ALIGN_TOP
	EndIf
	
	If GetTPPesq() <> "1"
		oBtnRelat := tButton():New(10,10,STR0081 + "  >",oPnlLPesq,{| oObj | IIf(Empty(oLstPesq:aCols),Alert(STR0014),MenuRelat(oLstPesq,oObj))},10,10,,,,.T.) //"RelatÛrios"
		oBtnRelat:Align := CONTROL_ALIGN_TOP
	EndIf
	
	If GetTPPesq() == "3"
		If (SuperGetMV('MV_JINTVAL',, '2') == '1')
			oBtnTit			 := tButton():New(10,10,STR0148,oPnlLPesq,{|| IIf(Empty(oLstPesq:aCols),Alert(STR0014), JurTitPag('NT2',JA162Assjur(oLstPesq,"NT2_CAJURI"),JA162Assjur(oLstPesq,"NT2_COD")))},10,10,,,,.T.) //"TÌtulos"
			oBtnTit:Align 	 := CONTROL_ALIGN_TOP
			If (SuperGetMV('MV_JALCADA',, '2') == '1')
				oBtnLibDoc		 := tButton():New(10,10,STR0149,oPnlLPesq,{|| IIf(Empty(oLstPesq:aCols),Alert(STR0014), JurLibDoc('NT2','2',JA162Assjur(oLstPesq,"NT2_CAJURI"),JA162Assjur(oLstPesq,"NT2_COD")))},10,10,,,,.T.) //"LiberaÁ„o de Dctos"
				oBtnLibDoc:Align := CONTROL_ALIGN_TOP
			EndIf
		EndIf
	EndIf
	
   If ExistBlock("JA162BTN") 
      ExecBlock('JA162BTN',.F.,.F.,{oLstPesq,aObj,oCmbConfig})
   EndIf
	
	oBtnSair := tButton():New(10,10,STR0008,oPnlLPesq,{||DelAllReg(cUser, cThread, oLstFila, oSplPesqL, oPnlFila, oCmbConfig), oDlg162:End()},10,10,,,,.T.) //"Sair"
	oBtnSair:Align := CONTROL_ALIGN_TOP
	//*************** Fim Panel BotÙes (oPnlLPesq) ***************
	
	//*************** Panel CabeÁalho (oPnlRPesqC) ***************
	oDescConf := tSay():New(01,01,{|| ' '+STR0009+' '},oPnlRPesqC,,,,,,.T.,,,38,10) //"ConfiguraÁıes:"
	oDescConf:Align := CONTROL_ALIGN_LEFT
	If GetTPPesq() <> "2" 
		oDescConf:BLDBLCLICK := {|| IIF(lClicado, MostraSQL(aObj, oLstPesq, oCmbConfig), ), lClicado := .T.}
	Else
		oDescConf:BLDBLCLICK := {|| IIF(lClicado, MostraSQL(aObj, oLstPesq, Nselect), ), lClicado := .T.}
	EndIf
	oDescConf:lWordWrap  := .T.
	oDescConf:lTransparent := .T.
	
	oDescCount := tSay():New(01,01,{||''},oPnlRPesqC,,,,,,.T.,,,100,10)
	oDescCount:Align := CONTROL_ALIGN_LEFT
	oDescCount:lWordWrap    := .T.
	oDescCount:lTransparent := .T.
	
	oCountFila := tSay():New(01,01,{||'  '},oPnlRPesqC,,,,,,.T.,,,100,10)
	oCountFila:Align := CONTROL_ALIGN_RIGHT
	oCountFila:lWordWrap    := .T.
	oCountFila:lTransparent := .T.
	
	//*************** Fim Panel CabeÁalho (oPnlRPesqC) ***************
	
	//************** Botıes Fila Impress„o *****************
	If GetTPPesq() == "1"
			
		oCmbCfgFila := TComboBox():New(02,05,{|u|if(pCount()>0,cCfgFila:= u,cCfgFila)},aItems,110,70,oPnlCfgFila,,{||},,,,.T.,,,,,,,,,'cCfgRelat')
		oCmbCfgFila:bLostFocus := {|| AtuBtnsFila(cCfgFila, oChkDes, oChkVinc)}
		
		oChkDes     := TCheckBox():Create(oPnlCfgFila,{|u|if( pCount()>0,lDesAtivo  := u, lDesAtivo)},02,120,STR0041,100,10,,,,,,,,.T.,,,) //"Incidentes Ativos?"
		oChkVinc    := TCheckBox():Create(oPnlCfgFila,{|u|if( pCount()>0,lVincAtivo := u,lVincAtivo)},02,200,STR0042,100,10,,,,,,,,.T.,,,) //"Vinculados Ativos?"
		
		oChkDes:Disable()
		oChkVinc:Disable()
	EndIf
	//************** Fim Botoıes Fila de Impress„o *********
	
	//*************** Panel Lista (oSplPesqL) ***************
	
	oPnlLista := tPanel():New(0,0,'',oSplPesqL,,,,,,0,0)
	oPnlLista:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlLista:nCLRPANE := RGB(240,240,240)
	
	oLstPesq := TJurBrowse():New(oPnlLista)
	oLstPesq:SetDataArray()
	oLstPesq:Activate()
	
	If GetTPPesq() == "1"
		oLstPesq:SetDoubleClick({|| IIF(!LEN(oLstPesq:aCols) == NIL, IIF(oLstPesq:oBrowse:ColPos() == 1, MostraLegenda(oLstPesq), ;
	                              IIF (((('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest .Or. 'MATRIZ' $ cGrpRest) .And. JA162AcRst('14', 2)) .Or. Empty(cGrpRest)),JA162Menu(1,oLstPesq,,oCmbConfig),JurMsgErro(STR0066,'JURA162'))), ) }) //"OperaÁ„o n„o permitida."
	ElseIf GetTPPesq() == "2"
		oLstPesq:SetDoubleClick({|| Iif(oLstPesq:oBrowse:ColPos()==1,LegFollUp(),JA162Menu(1,oLstPesq,,oCmbConfig))})
	Else
		oLstPesq:SetDoubleClick({|| IIF(oLstPesq:oBrowse:ColPos()==1,MostraLegGar(oLstPesq),JA162Menu(1,oLstPesq))})	
	EndIf
	
	If GetTPPesq() == "1" 
		oLstPesq:SetRightClick({ | oObj, nRow, nCol | MenuPopPesq(oObj, nRow, nCol, oLstPesq, oLstFila, oSplPesqL,;
	                                                            oPnlFila, cUser, cThread, cCfgFila, lDesAtivo, lVincAtivo, oCmbConfig)})
	ElseIf GetTPPesq() == "2"
		oLstPesq:SetRightClick({ | oObj, nRow, nCol | MenJur162(oObj, oLstPesq, nRow, nCol)})
	EndIf
	
	oLstPesq:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	//***************  Fim Lista (oSplPesqL) ****************
	
	//***************  Panel Fila Impress„o ****************
		oPnlFila := tPanel():New(0,0,'',oSplPesqL,,,,,,0,0)
		oPnlFila:Align    := CONTROL_ALIGN_RIGHT
		oPnlFila:nCLRPANE := RGB(240,240,240)
		oPnlFila:Hide()
		
		oLstFila := TJurBrowse():New(oPnlFila)
		oLstFila:SetDataArray()
		
		aCampFila := LstHeadFila()
		
		oLstFila:setHeaderSX3(aCampFila)
		oLstFila:Activate()
		oLstFila:SetArray(ListaColImp(oLstFila:getHeader()))
		oLstFila:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oLstFila:SetRightClick({ | oObj, nRow, nCol | MenuPopImp(oObj, nRow, nCol, oLstPesq, oLstFila, oSplPesqL, oPnlFila, ;
		                                                                cUser, cThread, GetListaImp(oLstFila), oCmbConfig)})
		oLstFila:Refresh()
		oLstFila:Disable()
	//*************/  Fim Panel Fila Impress„o /**************/
	
	//**********************************************************/ Fim Configura Pesquisa /***********************************************************/
	IIF(LEN(oCmbConfig:aItems) == 2, oCmbConfig:Select(1), )
	
	//*************** Panel Campos (oSplPesqC) ***************/
	//***************  Fim Campos (oSplPesqC) ****************/
	
	oBtnPesq:SetFocus()
	ACTIVATE MSDIALOG oDlg162 CENTER
	
	lActive := .F.

Endif //Fim valida NYB

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GetNomesConf()
FunÁ„o utilizada para pegar as pesquisas relacionadas ao usu·rio logado.
Uso Geral.

@Return		aRet	configuraÁıes relacionadas

@author AndrÈ Spirigoni Pinto
@since 30/05/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetNomesConf()
Local aArea := GetArea()
Local cConfigs := GetNextAlias()
Local aRet := {}
Local cCodPart := __CUSERID
Local cQuery := ""

aConfPesq := {}

cQuery := "SELECT DISTINCT NVK.NVK_CPESQ,NVG.NVG_DESC " + CRLF
cQuery += "FROM " + RetSqlName("NVK") + " NVK JOIN " + RetSqlName("NVG") + " NVG "
cQuery += "ON (NVK.NVK_CPESQ = NVG.NVG_CPESQ) " + CRLF
cQuery += "WHERE NVG.NVG_FILIAL = '" + xFilial("NVG") + "' " + CRLF
cQuery += "AND NVK.NVK_FILIAL = '" + xFilial("NVK") + "' " +CRLF
cQuery += "AND NVG.NVG_TPPESQ = '" + GetTPPesq() + "' " +CRLF
cQuery += "AND NVK.NVK_CUSER = '" + cCodPart + "' " +CRLF
cQuery += "AND NVG.D_E_L_E_T_='' AND NVK.D_E_L_E_T_=''"
	
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cConfigs, .T., .F.)

While (cConfigs)->(!Eof())
	aAdd(aRet,(cConfigs)->NVK_CPESQ+'-'+(cConfigs)->NVG_DESC)
	aAdd(aConfPesq, {(cConfigs)->NVK_CPESQ, (cConfigs)->NVG_DESC})
	
	(cConfigs)->(dbSkip())
End

If Empty(aRet) .Or. aScan(aRet,PADR('', LEN(NVK->NVK_CPESQ))) == 0
	aAdd(aRet, '')
	aAdd(aConfPesq, {'',''})
EndIF

(cConfigs)->( dbcloseArea() )
RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaHead()
FunÁ„o utilizada para configurar o cabeÁalho da lista
Uso Geral.
 
@Return            aHead Array com o cabeÁalho
 
@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaHead(oLstPesq)
Local aArea      := GetArea()
Local cAliasQry := GetNextAlias()
Local aHead      := {{" ","cMostra","@BMP",2,0,".F.","","C","","V","","","","V"}}
Local nI
Local aCampos    := {}
Local aCposAdd    := {}
Local aVirtual   := {}
Local cCamposAdd := ''
Local cPesq := J162GetPesq()
 
BeginSql Alias cAliasQry
            SELECT NYG.NYG_CAMPO,NYG.NYG_DCAMPO, NYH.NYH_ORDEM, NYF.NYF_TABELA, NYF.NYF_APELID, NYF.NYF_FILTRO, NYE.NYE_TABELA, NYE.NYE_APELID
            FROM %table:NYE% NYE
            JOIN %table:NYF% NYF ON (NYF.NYF_CTABPR = NYE.NYE_COD)
            JOIN %table:NYG% NYG ON (NYG.NYG_CTABRE = NYF.NYF_COD AND NYG.NYG_CTABPR = NYE.NYE_COD)
            LEFT JOIN %table:NYH% NYH
                  ON (NYH.NYH_CPESQ = NYE.NYE_CPESQ AND NYH.NYH_CAMPO = NYG.NYG_CAMPO
                  AND NYH.NYH_APELID = NYF.NYF_APELID
                  AND NYH.NYH_FILIAL = %xFilial:NYH% AND NYH.%notDel%)
            WHERE
            NYE.NYE_FILIAL = %xFilial:NYE% AND NYF.NYF_FILIAL = %xFilial:NYF%
            AND NYG.NYG_FILIAL = %xFilial:NYG%
            AND NYE.%notDel% AND NYF.%notDel% AND NYG.%notDel%
            AND NYE.NYE_CPESQ = %Exp:cPesq%
            ORDER BY NYH.NYH_ORDEM
EndSql
 
If !Empty(cPesq)
 
      dbSelectArea(cAliasQry)
      (cAliasQry)->(DbgoTop())
     
      While !(cAliasQry)->( EOF())
            aAdd(aCampos, {(cAliasQry)->NYG_CAMPO,(cAliasQry)->NYG_DCAMPO, (cAliasQry)->NYF_TABELA, (cAliasQry)->NYF_APELID, (cAliasQry)->NYF_FILTRO, (cAliasQry)->NYE_TABELA, (cAliasQry)->NYE_APELID,AllTrim((cAliasQry)->NYF_APELID)+AllTrim((cAliasQry)->NYG_CAMPO)} )
            (cAliasQry)->(DbSkip())
      End
     
      (cAliasQry)->(dbCloseArea())
 
      If GetTPPesq() == "1"
           
            oLstPesq:setHeaderSX3(aCampos,aHead)
           
            //Campos padr„o
            aAdd(aCampos, {"NSZ_COD",JA160X3Des("NSZ_COD"),"2"})
            aAdd(aCampos, {"NSZ_FILIAL",JA160X3Des("NSZ_FILIAL"), "2"})
            aAdd(aCampos, {"NSZ_TIPOAS",JA160X3Des("NSZ_TIPOAS"), "2"})
           
                                        
      ElseIf GetTPPesq() == "2"
     
            oLstPesq:setHeaderSX3(aCampos,aHead)
           
            //Campos padr„o
            aAdd(aCampos, {"NTA_COD",JA160X3Des("NTA_COD"),"2"})
            aAdd(aCampos, {"NTA_CAJURI",JA160X3Des("NTA_CAJURI"), "2"})
            aAdd(aCampos, {"NTA_FILIAL",JA160X3Des("NTA_FILIAL"), "2"})
            aAdd(aCampos, {"NTA_CRESUL",JA160X3Des("NTA_CRESUL"), "2"})
           
     
      ElseIf      GetTPPesq() == "3"
     
            oLstPesq:setHeaderSX3(aCampos,aHead)
           
            //Campos padr„o
            aAdd(aCampos, {"NT2_COD",JA160X3Des("NT2_COD"),"2"})
            aAdd(aCampos, {"NT2_CAJURI",JA160X3Des("NT2_CAJURI"), "2"})
            aAdd(aCampos, {"NT2_FILIAL",JA160X3Des("NT2_FILIAL"), "2"})
            aAdd(aCampos, {"NT2_MOVFIN",JA160X3Des("NT2_MOVFIN"), "2"})
                 
           
      ElseIf      GetTPPesq() == "4"
     
            oLstPesq:setHeaderSX3(aCampos,aHead)
           
            //Campos padr„o
            aAdd(aCampos, {"NT4_COD",JA160X3Des("NT4_COD"),"2"})
            aAdd(aCampos, {"NT4_CAJURI",JA160X3Des("NT4_CAJURI"), "2"})
            aAdd(aCampos, {"NT4_FILIAL",JA160X3Des("NT4_FILIAL"), "2"})           
     
      EndIf
     
      RestArea(aArea)
     
      setCmpFull(aCampos)
     
      oLstPesq:Activate()
 
Endif //fim valida cpesq preenchido
     
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} ListaCol(aHead, cSQL)
FunÁ„o utilizada para preencher a lista.
Uso Geral.

@Param		aHead Array com o cabeÁalho da lista.
@Param		cSQL	SQL para do filtro da pesquisa.
@Return		aCol	Array com o registros.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaCol(aHead, cSQL, oCmbConfig)
Local aCol     := {}
Local aArea    := GetArea()
Local nCols    := 0
Local cLista   := GetNextAlias()
Local nX        := 0
Local nQtd      := 0
Local nI        := 0
Local lShowPes := .F.
Local nLinha   := 0
Local cCdTpo   := ""
Local cCdRes   := ""
Local nPos	     := 0
Local nNTE      := 0
Local cNTA	     := Alltrim(RetSqlName("NTA"))
Local cNSZ	     := Alltrim(RetSqlName("NSZ"))
Local cNUQ	     := Alltrim(RetSqlName("NUQ"))
Local cNTE	     := Alltrim(RetSqlName("NTE"))
Local lContResp:=.F.
Local oVerde    :="BR_VERDE"//LoadBitmap( GetResources(),"BR_VERDE")
Local oVermelho:="BR_VERMELHO"//LoadBitmap( GetResources(),"BR_VERMELHO")
Local oCinza   :="BR_CINZA"//LoadBitmap( GetResources(),"BR_CINZA")
Local oAmarelo :="BR_AMARELO"//LoadBitmap( GetResources(),"BR_AMARELO")
Local oAzul     :="BR_AZUL"//LoadBitmap( GetResources(),"BR_AZUL")
Local cCampos	 := ""
Local nCt
Local aManual := {}
Local cTabPadrao := ''
Local aAllCampos := getAllCampos()
Local aFinan := {}
Local aTemp := {}
Local nCti

If GetTPPesq() == "1"
	cTabPadrao := "NSZ"
ElseIf GetTPPesq() == "2"
	cTabPadrao := "NTA"
ElseIf GetTPPesq() == "3"
	cTabPadrao := "NT2"
Else
	cTabPadrao := "NT4"
Endif

Default oCmbConfig := NIL

//Carrega a vari·vel cCampos
For nCt := 1 to Len(aAllCampos)
		If Len(aAllCampos[nCt])>3 //valida se n„o È o campo NSZ_COD que È padr„o
			cTmp := IIF(aAllCampos[nCt][3]==cTabPadrao,AllTrim(aAllCampos[nCt][1]),AllTrim(aAllCampos[nCt][4])+"."+AllTrim(aAllCampos[nCt][1])) 
		Else
			cTmp :=  AllTrim(aAllCampos[nCt][1])
		Endif
		
		cCampos += cTmp + ','
	
Next

If cCampos != "" //valida se existem campos.

	//Retira a vÌrgula
	cCampos := Left(cCampos,Len(cCampos)-1)

	If GetTPPesq() == "1"
				
		If ValType(cSql) == "U" .Or. Empty(cSQL)
			If ValType(cSql) == "U"
				lShowPes:= .T.
			EndIf
			
			cSQL := cSQL := "SELECT "+cCampos+ ", " + "NSZ001.R_E_C_N_O_ RECNSZ " + CRLF 
			cSQL += "  FROM "+RetSQlName('NSZ')+" NSZ001 "+ CRLF		
			cSQL := J162QryPesq(cSQL, cTabPadrao)		
			cSQL += " Where 1=2 "
		
		EndIf
			
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)
		
		TcSetField(cLista,'RECNSZ','N',12,0)
		
		dbSelectArea(cLista)
		(cLista)->(dbGoTop())
		
		While (cLista)->(!Eof())
		
			NSZ->(DbGoTo((cLista)->RECNSZ))
		
			aAdd(aCol,Array(LEN(aHead)+4))
			nCols++
			nQtd++
		
			For nX := 1 To LEN(aHead)
		
			  If nX == 1
					aCol[nCols][nX] := GetLegenda((cLista)->NSZ_TIPOAS)
			  Else
					aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))
				EndIf
		
			Next nX
		
			aCol[nCols][LEN(aHead)+1] := (cLista)->NSZ_COD
			aCol[nCols][LEN(aHead)+2] := (cLista)->NSZ_FILIAL
			aCol[nCols][LEN(aHead)+3] := (cLista)->NSZ_TIPOAS
			aCol[nCols][LEN(aHead)+4] := .F.
			
			dbSelectArea(cLista)
			(cLista)->(dbSkip())
		End
		
		(cLista)->( dbcloseArea() )
		
		RestArea( aArea )
		AtuCount(nQtd)
		cSQLFeito := cSQL
	
	ElseIf GetTPPesq() == "2"
	
		If ValType(cSql) == "U" .Or. Empty(cSQL)
			If ValType(cSql) == "U"
				lShowPes:= .T.
			EndIf
		
			cSQL := "SELECT "+cCampos+" "+;
						"FROM "+RetSqlName("NTA")+" NTA001 "
			cSQL := J162QryPesq(cSQL, cTabPadrao)						
			cSQL += " WHERE 1=2 "
			
		EndIf
		
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)
		
		nQtd:=0
				
		dbSelectArea(cLista)
		(cLista)->(dbGoTop())
		
		While (cLista)->(!Eof())
			DbSelectArea("NTA")
			NTA->(DbSetOrder(1))
			NTA->(DbGoTop())
			If DbSeek((cLista)->NTA_FILIAL+AVKEY((cLista)->NTA_COD,"NTA_COD"))
				aAdd(aCol,Array(LEN(aHead)+4))
				nQtd++
				nLinha++
				nCols:=0
				For nX := 1 To LEN(aHead)
					If nX == 1
						nCols++
						DbSelectArea("NTA")
						NTA->(DbSetOrder(1))
						NTA->(DbGoTop())
						If DbSeek((cLista)->NTA_FILIAL+AVKEY((cLista)->NTA_COD,"NTA_COD"))
							If Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='2'   //==>GREEN - EFETUADO
								aCol[nLinha][nCols] :=oVerde
							ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='1' .And. NTA->NTA_DTFLWP<DATE()// ==>RED - PENDENTE EM ATRASO
								aCol[nLinha][nCols] :=oVermelho
							ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='3'//==>GRAY-CANCELADO
								aCol[nLinha][nCols] :=oCinza
							ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO') == '1' .AND. NTA->NTA_DTFLWP >= DATE() .AND. NTA->NTA_REAGEN == '2'//==>YELLOW-PENDENTE EM ANDAMENTO
								aCol[nLinha][nCols] :=oAmarelo
							ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO') == '1' .AND. NTA->NTA_DTFLWP >= DATE() .AND. NTA->NTA_REAGEN == '1'//==>BLUE-REAGENDADO
								aCol[nLinha][nCols] :=oAzul
							Endif
						Endif
		  		Else
						nCols++
						aCol[nLinha][nCols] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))
				Endif

				Next nX
				
				aCol[nLinha][LEN(aHead)+1] := NTA->NTA_COD
				aCol[nLinha][LEN(aHead)+2] := NTA->NTA_CAJURI
				aCol[nLinha][LEN(aHead)+3] := NTA->NTA_FILIAL					
				aCol[nLinha][LEN(aHead)+4] := .F.
		Endif
			dbSelectArea(cLista)
			(cLista)->(dbSkip())
		End
		
		RestArea( aArea )
		AtuCount(nQtd)
		cSQLFeito := cSQL
	
	ElseIf GetTPPesq() == "3"
	
		If ValType(cSql) == "U" .Or. Empty(cSQL)
			If ValType(cSql) == "U"
				lShowPes:= .T.
			EndIf
			
			cSQL := "SELECT "+cCampos+" FROM " +RetSqlname('NT2') + " NT2001"
			
			aManual := {}
			AAdd(aManual,{"NT2", "NT2001", "NQW", "NQW001", ""})
			
			cSQL := J162QryPesq(cSQL, cTabPadrao, aManual)
			cSQL += " Where 1=2 "				
		
		EndIf
		
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)
		
		dbSelectArea(cLista)
		(cLista)->(dbGoTop())
		
		While (cLista)->(!Eof())
			aAdd(aCol,Array(LEN(aHead)+4))
			nCols++
			nQtd++
		  
			For nX := 1 To LEN(aHead)
				
			  If nX == 1
					aCol[nCols][nX] := GetLegGaran((cLista)->NT2_COD, (cLista)->NT2_CAJURI)
			  Else
			  	aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))				
				EndIf
				
			Next nX
			
			aCol[nCols][LEN(aHead)+1] := (cLista)->NT2_COD
			aCol[nCols][LEN(aHead)+2] := (cLista)->NT2_CAJURI
			aCol[nCols][LEN(aHead)+3] := (cLista)->NT2_FILIAL			
			aCol[nCols][LEN(aHead)+4] := .F.
			dbSelectArea(cLista)
			(cLista)->(dbSkip())
		End
		
		RestArea( aArea )
		AtuCount(nQtd)
		cSQLFeito := cSQL
	
	ElseIf GetTPPesq() == "4"
	
		If ValType(cSql) == "U" .Or. Empty(cSQL)
			If ValType(cSql) == "U"
				lShowPes:= .T.
			EndIf
	
			aManual := {}
			AAdd(aManual,{"NT4", "NT4001", "NSZ", "NSZ001", ""})
	
			cSQL := "SELECT "+cCampos+" FROM " +RetSqlname('NT4') + " NT4001 "
			cSQL := J162QryPesq(cSQL, cTabPadrao, aManual)
			cSQL += " Where 1=2 "
	
		EndIf	
	
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)
		
		dbSelectArea(cLista)
		(cLista)->(dbGoTop())
		
		While (cLista)->(!Eof())
			aAdd(aCol,Array(LEN(aHead)+4))
			nCols++
			nQtd++
		  
			For nX := 1 To LEN(aHead)
				
			  If nX == 1
					aCol[nCols][nX] := GetLegGaran((cLista)->NT4_COD, (cLista)->NT4_CAJURI)
			  Else
					aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))				
				EndIf
				
			Next nX
			
			aCol[nCols][LEN(aHead)+1] := (cLista)->NT4_COD
			aCol[nCols][LEN(aHead)+2] := (cLista)->NT4_CAJURI
			aCol[nCols][LEN(aHead)+3] := (cLista)->NT4_FILIAL			
			aCol[nCols][LEN(aHead)+4] := .F.
			dbSelectArea(cLista)
			(cLista)->(dbSkip())
		End
		
		RestArea( aArea )
		AtuCount(nQtd)
		cSQLFeito := cSQL
	
	EndIf

Endif //valida de existem campos
	
Return aCol

//-------------------------------------------------------------------
/*/{Protheus.doc} AddAll(oWnd,aObj,aDadosCmps,nSelect,aPosTela, cDescConf)
FunÁ„o utilizada para adicionar os campos na tela.
Uso Geral.

@Param		oWnd				Objeto tela.
@Param		aObj				Array que contem todos os campo de filtro.
@Param		aDadosCmps  Array que contem todos os dados dos campos de filtro.
@Param		nSelect			VariavÈl que controla qual objeto esta em foco.
@Param		aPosTela		Matriz que controla a posiÁ„o dos campos na tela.
@Param		cDescConf		Nome da configuraÁ„o de Layout.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddAll(oWnd,aObj,aDadosCmps,nSelect,aPosTela, cDescConf)
Local nI, nPos, aPOS, cNomeCampo

  If Len(aDadosCmps)>0

    For nI := 1 to LEN(aDadosCmps)
			NVG->(DBSetOrder(1))
			NVG->(dbGoTop())
			NVG->( DBSeek(XFILIAL('NVG') + J162GetPesq() + aDadosCmps[nI][1]) )

			nPos := LEN(aObj)+1
			aPOS := PosTela(@aPosTela,nPos)

			aAdd(aObj, TJurPnlCampo():New(aPOS[1],aPOS[2],52,22,oWnd,aDadosCmps[nI][2],aDadosCmps[nI][1],;
			                              {|| nSelect := nPos },;
			                              {|| SetCpoMemory(aObj)},;
			                              NVG->NVG_SUGEST,NVG->NVG_VISIVE,NVG->NVG_ENABLE) )
			If aObj[nPos]:IsF3Multi()
				aObj[nPos]:EnableF3Multi()
			EndIf
			
			aObj[nPos]:SetbF3()			

		Next

	EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} DelAll(aObj, aPosTela)
FunÁ„o utilizada para remover todos os campos da tela.
Uso Geral.

@Param		aObj			Array que contem todos os campo de filtro.
@Param		aPosTela	Matriz que controla a posiÁ„o dos campos na tela.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DelAll(aObj, aPosTela)
Local nI

  For nI := 1 to LEN(aObj)
	  If !(aObj[nI] == NIL)
			DelPosTela(@aPosTela, nI)
			aObj[nI]:Destroy()
	  EndIf
	Next

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} PosTela(aPosTela, nSelect)
FunÁ„o utilizada para determinar aonde ser„o colocados os objetos de campos na tela.
Uso Geral.

@Param		aPosTela	Matriz que controla a posiÁ„o dos campos na tela.
@Param		nSelect		VariavÈl com a posiÁ„o do objeto no array aOBJ.
@Return		aRet			Array com as posiÁıes para o objeto(Top, Left)

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PosTela(aPosTela, nSelect)
Local nX,nY
Local lLivre := .F.
Local aRet := {,}

  For nX:=1 to LEN(aPosTela)
	  For nY := 1 to 6
      if aPosTela[nX][nY] == ''
        lLivre := .T.
        aRet[1] := (nX*25)-25
        aRet[2] := (nY*60)-59
	      aPosTela[nX][ny] := AllTrim(STR(nSelect))
	      Exit
      EndIf
    Next
    IF lLivre
      Exit
    EndIf
  Next

  IF !(lLivre)
    aAdd( aPosTela, {AllTrim(STR(nSelect)),'','','','',''} )
    aRet[1] := (LEN(aPosTela)*25)-25
    aRet[2] := 1
  EndIF

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DelPosTela(aPosTela, nSelect)
FunÁ„o utilizada para deletar o objeto de campo da tela.
Uso Geral.

@Param		aPosTela	Matriz que controla a posiÁ„o dos campos na tela.
@Param		nSelect		VariavÈl que indica qual objeto esta em foco para ser deletado.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DelPosTela(aPosTela, nSelect)
Local nX,nY

  For nX:=1 to LEN(aPosTela)
	  For nY := 1 to 6
      if aPosTela[nX][nY] == AllTrim(STR(nSelect))
	      aPosTela[nX][ny] := ''
	      EXIT
      EndIf
    Next
  Next

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCposNVH()
FunÁ„o utilizada para pegar todos os campos da tabela NVH refrente a
configuraÁ„o de layout.
Uso Geral.

@Param		cDescConf	Nome da configuraÁ„o de layout.
@Return		aCampos		Array com os campos ca configuraÁ„o de layout(Codigo e DescriÁ„o).

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetCposNVH()
Local aArea := GetArea()
Local cCampos := GetNextAlias()
Local aCampos := {}
Local cPesq := J162GetPesq()
Local cQuery := ""

cQuery := "SELECT NVH.NVH_COD,NVH.NVH_DESC " + CRLF
cQuery += "FROM " + RetSqlName("NVH") + " NVH JOIN " + RetSqlName("NVG") + " NVG "
cQuery += "ON (NVG.NVG_CCAMPO = NVH.NVH_COD) " + CRLF
cQuery += "WHERE NVG.NVG_FILIAL = '" + xFilial("NVG") + "' " + CRLF
cQuery += "AND NVH.NVH_FILIAL = '" + xFilial("NVH") + "' " + CRLF
cQuery += "AND NVG.NVG_CPESQ = '" + cPesq + "' " + CRLF
cQuery += "AND NVG.NVG_TPPESQ = '" + GetTPPesq() + "' " + CRLF
cQuery += "AND NVG.D_E_L_E_T_='' AND NVH.D_E_L_E_T_=''" + CRLF
cQuery += "ORDER BY NVG.NVG_COD"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cCampos, .T., .F.)

While (cCampos)->(!Eof())
      aADD( aCampos, { (cCampos)->NVH_COD, (cCampos)->NVH_DESC } )
      (cCampos)->(dbSkip())
End

(cCampos)->( dbcloseArea() )
RestArea(aArea)

Return aCampos



//-------------------------------------------------------------------
/*/{Protheus.doc} RefazTela(oWnd, aObj, oCmbConfig, aPosTela, nSelect)
FunÁ„o utilizada para refazer o layout de tela.
Uso Geral.

@Param		oWnd				Objeto tela.
@Param		aObj				Array que contem todos os campo de filtro.
@Param		oCmbConfig	Combo que contÈm as configuraÁıes de Layout.
@Param		aPosTela		Matriz que controla a posiÁ„o dos campos na tela.
@Param		nSelect			VariavÈl que controla qual objeto esta em foco.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RefazTela(oWnd, aObj, oCmbConfig, aPosTela, nSelect)
Local nItem, aDadosCmps

	DelAll(@aObj, @aPosTela)

	nItem := oCmbConfig:GetnAt()
	If LEN(oCmbConfig:aItems) > 0 .And. nItem > 0
		
		If GetTPPesq() == "1"
			MsgRun(STR0015,STR0016,{|| }) //"Carregando..." e "Assunto JurÌdico"
		ElseIf GetTPPesq() == "3"
			MsgRun(STR0015,STR0085,{|| }) //"Carregando..." e "Garantias"
		ElseIf GetTPPesq() == "2"
			MsgRun(STR0015,STR0086,{|| }) //"Carregando..." e "Follow-Ups"
		ElseIf GetTPPesq() == "4" 
			MsgRun(STR0015,STR0080,{|| }) //"Carregando..." e "Andamentos"
		EndIf

		aDadosCmps := GetCposNVH()
		AddAll(oWnd, aObj, aDadosCmps, @nSelect, @aPosTela, oCmbConfig:cValor)

		If (SuperGetMV('MV_JRSTCAD',, '2') == '1')
			FwSetFilterLookup( { |cAlias| JurFiltRst(cAlias) } )
		EndIf
		
		If GetTPPesq() == "1"
			c162TipoAs := JurSetTAS(.F.)
		EndIf

		SetFocusCpo(aObj)
	EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} TransValor(Valor, cTipo)
FunÁ„o utilizada para transformar o valor em string para que seja
possÌvel montar a Query.
Uso Geral.

@Param	Valor	Valor.
@Param	cTipo	Tipo do do valor.
@Return	cRet	Valor da convertida para ser rodada na Query.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TransValor(Valor, cTipo, cAspas)
Local cRet := ''

Default cAspas := .F.

Do case
	Case cTipo == 'D'
	  cRet := CHR(39)+AllTrim(DToS(Valor))+CHR(39)
	Case cTipo == 'N'
	  cRet := AllTrim(STR(Valor))
	Case cTipo == 'C' .Or. cTipo == 'M'
	   if cAspas
		IIF(!Empty(Valor), cRet := AllTrim(Valor), cRet := Valor )	     
	   Else
		IIF(!Empty(Valor), cRet := CHR(39)+AllTrim(Valor)+CHR(39), cRet := CHR(39)+Valor+CHR(39) )
	   Endif	
End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MontaSQL
FunÁ„o utilizada para montar o SQL da pesquisa.
Uso Geral.

@Param	aObj	    Array com todos os campos de filtro da tela.
@Param  oCmbConfig	Combo que contÈm as configuraÁıes de Layout.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MontaSQL(aObj,oCmbConfig)
Local aArea      := GetArea()
Local nI, cSQL   := ''
Local NSZName    := AllTrim(RetSqlname('NSZ'))
Local NT2Name    := AllTrim(RetSqlname('NT2'))
Local NTAName    := Alltrim(RetSqlName("NTA"))
Local NT4Name    := Alltrim(RetSqlName("NT4"))
Local aSQL       := {}
Local aSQLRest   := {}
Local nCt        := 1
Local cTmp
Local aManual    := {}
Local cTabPadrao := ''
Local aAllCampos := getAllCampos()
Local cTpAJ      := ""
Local cCampos    := ""
Local aFilUsr    := {}
Local aTroca     := {}
Local tmpCods    := ''
Local cTpPesq		:= GetTPPesq()
Local cPesqAtv	:= oCmbConfig:cValor

If GetTPPesq() == "1"
	cTabPadrao := "NSZ"
ElseIf GetTPPesq() == "2"
	cTabPadrao := "NTA"
ElseIf GetTPPesq() == "3"
	cTabPadrao := "NT2"
Else
	cTabPadrao := "NT4"
Endif

aManual := {}
aFilUsr := JURFILUSR( __CUSERID, cTabPadrao )

For nCt := 1 to Len(aAllCampos)
		If Len(aAllCampos[nCt])>3 //valida se n„o n„o s„o campos padrıes
			cTmp := IIF(aAllCampos[nCt][3]==cTabPadrao,AllTrim(aAllCampos[nCt][1]),AllTrim(aAllCampos[nCt][4])+"."+AllTrim(aAllCampos[nCt][1])) + ;
							 IIF(!Empty(aAllCampos[nCt][8])," "+AllTrim(aAllCampos[nCt][8]),"") 
		Else
			cTmp :=  AllTrim(aAllCampos[nCt][1])
		Endif
		
		cCampos += cTmp + ',' 
		
		If  (Len(aAllCampos[nCt]) >= 4) .And. (Ascan(aTroca, {|x| x[1] == aAllCampos[nCt][3]}) <= 0)
			aadd(aTroca, {aAllCampos[nCt][3], aAllCampos[nCt][4]})
		EndIf       
Next

//Valida se j· existe a tabela NSZ para fazer a troca de alias.	
If (Ascan(aTroca, {|x| x[1] == "NSZ"}) <= 0)
    aadd(aTroca, {"NSZ", "NSZ001"})
EndIf  

//retira a vÌrgula do final
cCampos := Left(cCampos,Len(cCampos)-1)

If GetTPPesq() == "1"

	aSQLRest := JA162RstUs() 
	
	cSQL := "SELECT "+cCampos+ ", NSZ001.R_E_C_N_O_ RECNSZ " + CRLF 
	cSQL += "  FROM "+NSZName+" NSZ001"+ CRLF
	
	If SuperGetMV("MV_JORDENA",, "1") == "2"
		AAdd(aManual,{"NSZ", "NSZ001", "NT9", "NT9A", "NT9A.NT9_TIPOEN = '1' AND NT9A.NT9_PRINCI = '1'"})
		AAdd(aManual,{"NSZ", "NSZ001", "NT9", "NT9R", "NT9R.NT9_TIPOEN = '2' AND NT9R.NT9_PRINCI = '1'"})
	Endif
	
	For nI := 1 to LEN(aObj)
		If !(aObj[nI] == NIL) .And. !(Empty(aObj[nI]:Valor))
			If aObj[nI]:GetNameField() $ 'NUQ_CCOMAR/NUQ_CLOC2/NUQ_CLOC3/NUQ_NUMPRO/NSZ_CCLIEN/NUQ_CCORRE'
		  		AAdd(aManual,{"NSZ", "NSZ001", "NUQ", "NUQ001", "NUQ001.NUQ_INSATU = '1'"})
			Endif
			aAdd(aSQL, {aObj[nI]:GetTable(),TrocaWhere(aObj[nI],aTroca)})// Tabela  Where
	  EndIf
	Next
	
	cSQL := J162QryPesq(cSQL,cTabPadrao, aManual)
	
	cTpAJ := AllTrim( JurSetTAS(.F.) )

	//Tratamento de aspas simples para a query
	cTpAJ := IIf(  Left(cTpAJ,1) == "'", "", "'" ) + cTpAJ
	cTpAJ += IIf( Right(cTpAJ,1) == "'", "", "'" )
	
	If ( VerSenha(114) .or. VerSenha(115) ) 
		cSQL += " WHERE NSZ_FILIAL IN " + FORMATIN(aFilUsr[1],aFilUsr[2]) +  CRLF
	Else
		cSQL += " WHERE NSZ_FILIAL = '" + xFilial("NSZ")+"'" +  CRLF
	Endif
	
	//Ponto de Entrada de Cl·usula para Query - JA162QRY
	If ExistBlock("JA162QRY") 
				cSQL += ExecBlock("JA162QRY",.F.,.F.,{cTpAJ,cTpPesq,cPesqAtv})
	EndIf
	
	cSQL += "   AND NSZ001.D_E_L_E_T_ = ' ' "+ CRLF
	cSQL += "   AND NSZ_TIPOAS IN (" + cTpAJ + ")" + CRLF
 
	cSQL += VerRestricao()  //Restricao de Escritorio e Area

	cSQL += GetCondicao(aSQL, NSZName) //+ CRLF
		
	If !Empty(aSQLRest)
		cSQL += " AND ("+JA162SQLRt(aSQLRest)+")" + CRLF
	EndIf

	If "SELECT NUQ_" $ cSql
		cSQL += " AND NSZ_TIPOAS <> '006' "
	EndIf
	
	if SuperGetMV("MV_JORDENA",, "1") == "1"
		cSQL += " ORDER BY NSZ_FILIAL,NSZ_CCLIEN, NSZ_LCLIEN, NSZ_NUMCAS "
	else
		cSQL += " ORDER BY NT9A.NT9_NOME, NT9R.NT9_NOME	"
	endif
	
ElseIf GetTPPesq() == "2"
	
	AAdd(aManual,{"NTA", "NTA001", "NSZ", "NSZ001", ""})
	
	For nI := 1 to LEN(aObj)
		If !(aObj[nI] == NIL) .And. !(Empty(aObj[nI]:Valor))
			If aObj[nI]:GetNameField() $ 'NUQ_CCOMAR/NUQ_CLOC2/NUQ_CLOC3/NUQ_NUMPRO/NSZ_CCLIEN/NUQ_CCORRE'
				AAdd(aManual,{"NSZ", "NSZ001", "NUQ", "NUQ001", "NUQ001.NUQ_INSATU = '1'"})	  			
			EndIf
			aAdd(aSQL, {aObj[nI]:GetTable(),TrocaWhere(aObj[nI],aTroca)})// Tabela  Where
	  EndIf
	Next

	cTpAJ := AllTrim( JurSetTAS(.F.) )

	//Tratamento de aspas simples para a query
	cTpAJ := IIf(  Left(cTpAJ,1) == "'", "", "'" ) + cTpAJ
	cTpAJ += IIf( Right(cTpAJ,1) == "'", "", "'" )

	cSQL := "SELECT "+cCampos+" "
	cSQL += "FROM "+NTAName+" NTA001 "
	
	cSQL := J162QryPesq(cSQL,cTabPadrao, aManual)
	
	//<- RestriÁ„o de cliente->
	aSQLRest := JA162RstUs()
	
	If ( VerSenha(114) .or. VerSenha(115) ) 
		cSQL += " WHERE NTA_FILIAL IN " + FORMATIN(aFilUsr[1],aFilUsr[2]) +  CRLF
	Else
		cSQL += " WHERE NTA_FILIAL = '" + xFilial("NTA")+"'" +  CRLF
	Endif
	
	//Ponto de Entrada de Cl·usula para Query - JA162QRY
	If ExistBlock("JA162QRY") 
				cSQL += ExecBlock("JA162QRY",.F.,.F.,{cTpAJ,cTpPesq,cPesqAtv})
	EndIf
	
	cSQL += "AND NTA001.D_E_L_E_T_ = ' ' "
	cSQL += "AND NTA_DTFLWP <>' ' "
	
	//<- Adiciona a restriÁ„o de Acesso ->
	If !Empty(aSQLRest)
  		cSQL += " AND ("+JA162SQLRt(aSQLRest)+")"
	EndIf
	
	cSQL += " AND NSZ001.NSZ_TIPOAS IN (" + cTpAJ + ")"

	cSQL += VerRestricao()  //Restricao de Escritorio e Area

	If Len(aSql)>0
		cSQL += GetCondicao(aSQL, NTAName)
	Endif
	
ElseIf GetTPPesq() == "3"

	AAdd(aManual,{"NT2", "NT2001", "NQW", "NQW001", ""})
	AAdd(aManual,{"NT2", "NT2001", "NSZ", "NSZ001", ""})
	
	For nI := 1 to LEN(aObj)
		If !(aObj[nI] == NIL) .And. !(Empty(aObj[nI]:Valor))
			If aObj[nI]:GetNameField() $ 'NUQ_CCOMAR/NUQ_CLOC2/NUQ_CLOC3/NUQ_NUMPRO/NSZ_CCLIEN/NUQ_CCORRE'
		  		AAdd(aManual,{"NSZ", "NSZ001", "NUQ", "NUQ001", "NUQ001.NUQ_INSATU = '1'"})
			Endif
			aAdd(aSQL, {aObj[nI]:GetTable(),TrocaWhere(aObj[nI],aTroca)})// Tabela  Where
	  EndIf
	Next

	cTpAJ := AllTrim( JurSetTAS(.F.) )

	//Tratamento de aspas simples para a query
	cTpAJ := IIf(  Left(cTpAJ,1) == "'", "", "'" ) + cTpAJ
	cTpAJ += IIf( Right(cTpAJ,1) == "'", "", "'" )
	
	cSQL := "SELECT "+cCampos+ CRLF
	cSQL += " 	FROM "+NT2Name+" NT2001 "+ CRLF
	cSQL := J162QryPesq(cSQL,cTabPadrao, aManual)
	
	If ( VerSenha(114) .or. VerSenha(115) ) 
		cSQL += " WHERE NT2_FILIAL IN " + FORMATIN(aFilUsr[1],aFilUsr[2]) +  CRLF
	Else
		cSQL += " WHERE NT2_FILIAL = '" + xFilial("NT2")+"'" +  CRLF
	Endif
	//Ponto de Entrada de Cl·usula para Query - JA162QRY
	If ExistBlock("JA162QRY") 
				cSQL += ExecBlock("JA162QRY",.F.,.F.,{cTpAJ,cTpPesq,cPesqAtv})
	EndIf
	cSQL += "			AND NT2_DATA IS NOT NULL "
	cSQL += "   	AND NT2001.D_E_L_E_T_ = ' ' "+ CRLF
	cSQL += "   	AND NSZ_TIPOAS IN (" + cTpAJ + ")" + CRLF

	cSQL += VerRestricao()  //Restricao de Escritorio e Area

	cSQL += GetCondicao(aSQL, NT2Name) + CRLF

	If "SELECT NUQ_" $ cSql
		cSQL += " AND NSZ_TIPOAS <> '006' "
	EndIf
	
ElseIf GetTPPesq() == "4"

	AAdd(aManual,{"NT4", "NT4001", "NSZ", "NSZ001", ""})
	
	For nI := 1 to LEN(aObj)
		If !(aObj[nI] == NIL) .And. !(Empty(aObj[nI]:Valor))
			If aObj[nI]:GetNameField() $ 'NUQ_CCOMAR/NUQ_CLOC2/NUQ_CLOC3/NUQ_NUMPRO/NSZ_CCLIEN/NUQ_CCORRE'
		  		AAdd(aManual,{"NSZ", "NSZ001", "NUQ", "NUQ001", "NUQ001.NUQ_INSATU = '1'"})
			Endif
			aAdd(aSQL, {aObj[nI]:GetTable(),TrocaWhere(aObj[nI],aTroca)})// Tabela  Where
	  EndIf
	Next

	cTpAJ := AllTrim( JurSetTAS(.F.) )

	//Tratamento de aspas simples para a query
	cTpAJ := IIf(  Left(cTpAJ,1) == "'", "", "'" ) + cTpAJ
	cTpAJ += IIf( Right(cTpAJ,1) == "'", "", "'" )
	
	cSQL := "SELECT "+cCampos+ CRLF
	cSQL += " 	FROM "+NT4Name+" NT4001 " + CRLF
	cSQL := J162QryPesq(cSQL,cTabPadrao, aManual)
	
	If ( VerSenha(114) .or. VerSenha(115) ) 
		cSQL += " WHERE NT4_FILIAL IN " + FORMATIN(aFilUsr[1],aFilUsr[2]) +  CRLF
	Else
		cSQL += " WHERE NT4_FILIAL = '" + xFilial("NT4")+"'" +  CRLF
	Endif
	
	cSQL += "   	AND NT4001.D_E_L_E_T_ = ' ' "+ CRLF
	cSQL += "   	AND NSZ_TIPOAS IN (" + cTpAJ + ")" + CRLF
	//Ponto de Entrada de Cl·usula para Query - JA162QRY
	If ExistBlock("JA162QRY") 
				cSQL += ExecBlock("JA162QRY",.F.,.F.,{cTpAJ,cTpPesq,cPesqAtv})
	EndIf
	cSQL += VerRestricao()  //Restricao de Escritorio e Area

	cSQL += GetCondicao(aSQL, NT4Name) + CRLF
	
	If "SELECT NUQ_" $ cSql
		cSQL += " AND NSZ_TIPOAS <> '006' "
	EndIf
		
EndIf



RestArea(aArea)

Return cSQL

//-------------------------------------------------------------------
/*/{Protheus.doc} VerRestricao(cSQL)
FunÁ„o utilizada paraobter as restriÁıes de escritÛrio e ·rea.
Uso Geral.

@Return	cSQL   Query com as restriÁıes, caso haja, adicionadas.

@author Antonio Carlos Ferreira
@since 30/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VerRestricao()
Local cSQL       := ''
Local cRestEscr  := ''
Local cRestArea  := ''

Default lNYKInDic := FWAliasInDic("NYK")
Default lNYLInDic := FWAliasInDic("NYL")

If lNYKInDic
	//Restricao de escritorio
	cRestEscr := JurSetESC()
	If !( Empty(cRestEscr) )
		cSQL += " AND NSZ_CESCRI IN (" + cRestEscr + ")" + CRLF
	EndIf
EndIf    

If  lNYLInDic
	//Restricao de area
	cRestArea := JurSetAREA()
	If !( Empty(cRestArea) )
		cSQL += " AND NSZ_CAREAJ IN (" + cRestArea + ")" + CRLF
	EndIf
EndIf

Return cSQL

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCondicao(aSQL, cNSZName)
FunÁ„o utilizada para pegar todas as condiÁıes refernte a tabela a
ser utilizada para a montagem do SQL da pesquisa.
Uso Geral.

@Param	aSQL				Array com todas as condiÁıes dos campso a serem
										utilizados no filtro.
@Param	cNSZName		Nome da tabela NSZ.
@Return	cCondicao	todas as condiÁıes referente a tabela.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetCondicao(aSQL, cNSZName, xFiltro)
Local nI, cCondicao := " "
Local nQtd, aAux := {}
Local nFound := 0

Default aNTE	:={}
Default xFiltro	:={}

If GetTPPesq() == "2"

	aNTE:={}
	nQtd := LEN(aSQL)
	For nI := 1 to nQtd
		If !Empty(aSQL[nI][2])
			IF nI == 1
				If aSQL[nI][1]<>"NTE990"
					aAdd(aAux, {aSQL[nI][1], aSQL[nI][2]} )
				Else
					aAdd(aNTE,{Substr(aSql[nI][2],At("NTE_",aSql[nI][2]),Len(aSql[nI][2])-At("=",aSql[nI][2])),Substr(aSql[nI][2],At("'",aSql[nI][2])+1,Len(aSql[1][2])-At("'",aSql[nI][2])-1)})
				Endif
			Else
				nFound := aScan(aAux, { |aX| ALLTRIM(aX[1]) == ALLTRIM(aSQL[nI][1]) })
				If nFound > 0
					aAux[nFound][2] += " " + aSQL[nI][2] + " "
				Else
					aAdd(aAux, {aSQL[nI][1], aSQL[nI][2]})
				EndIF
			EndiF
		Endif
	Next
	nQtd := LEN(aAux)
	For nI := 1 to nQtd
		IF aAux[nI][1] == cNSZName
			cCondicao += aAux[nI][2] +" "
		Else
			cCondicao += GetEXISTS(aAux[nI][1], aAux[nI][2])
		EndIf
	Next

Else

	nQtd := LEN(aSQL)
	For nI := 1 to nQtd

		IF nI == 1
			aAdd(aAux, {aSQL[nI][1], aSQL[nI][2]} )
		Else

			nFound := aScan(aAux, { |aX| ALLTRIM(aX[1]) == ALLTRIM(aSQL[nI][1]) })
			If nFound > 0
		    aAux[nFound][2] += " " + aSQL[nI][2] + " "
		  Else
				aAdd(aAux, {aSQL[nI][1], aSQL[nI][2]})
		  EndIF

		EndIF

	Next

	nQtd := LEN(aAux)
	For nI := 1 to nQtd
 		IF aAux[nI][1] == cNSZName
 			cCondicao += aAux[nI][2] +" "
		Else
			cCondicao += GetEXISTS(aAux[nI][1], aAux[nI][2])
		EndIf
	Next
EndIf

Return cCondicao

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEXISTS(cTabela, cWhere)
FunÁ„o utilizada para montar a condiÁ„o de EXISTS.
Uso Geral.

@Param	cTabela	Nome da tabela.
@Param	cWhere	CondiÁ„o referente a tabela.
@Return	cExists	CondiÁ„o de EXISTS.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetEXISTS(cTabela, cWhere)
Local cExists := '', cCondicao := '', cCampo := '*'
Local aEXPDOM, aEXPCDOM
Local nI
Local cTabelaPai := "NSZ"
Local lFilial := FWModeAccess(SUBSTRING(cTabela,1,3),1) == "E" .And. FWModeAccess(SUBSTRING(cTabela,1,3),2) == "E" .And. FWModeAccess(SUBSTRING(cTabela,1,3),3) == "E"

If !Empty(cWhere)
	SX9->(dbsetorder(2))
	SX9->(dbGoTop())
	IF SX9->(DBSeek(SUBSTRING(cTabela,1,3)+cTabelaPai))

		aEXPDOM  := STRToArray(SX9->X9_EXPDOM, '+')
		aEXPCDOM := STRToArray(SX9->X9_EXPCDOM, '+')
		IF LEN(aEXPDOM) == LEN(aEXPCDOM)
			For nI := 1 to LEN(aEXPDOM)
				cCondicao += " AND "+aEXPDOM[nI] +" = "+ aEXPCDOM[nI]+" "
				cCampo := aEXPCDOM[nI]
			NEXT
		EndIF

		cExists := " AND EXISTS( SELECT "+cCampo+" FROM "+cTabela+" WHERE 1=1 " + CRLF
		cExists += cCondicao + CRLF
		
		If lFilial
			cExists += " AND "+SUBSTRING(cTabela,1,3)+"_FILIAL = "+cTabelaPai + "_FILIAL"+ CRLF
		Else
			cExists += " AND "+SUBSTRING(cTabela,1,3)+"_FILIAL = '"+xFilial(SUBSTRING(cTabela,1,3))+"'"+ CRLF
		Endif
		
		cExists += " AND "+cTabela+".D_E_L_E_T_ = ' ' " + CRLF
		cExists += cWhere + ' ) '
	Else
		cExists += cWhere
	EndIf

EndIf

Return cExists


//-------------------------------------------------------------------
/*/{Protheus.doc} Pesquisar
FunÁ„o utilizada para efetuar a pesquisa.
Uso Geral.

@Param	aObj		Array que contem todos os campo de filtro.
@Param	oLstPesq	Lista dos registros(Grid).
@Param  cSQL		SQL
@Param  oCmbConfig	Combo que contÈm as configuraÁıes de Layout.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Pesquisar(aObj, oLstPesq, cSQL, oCmbConfig )
Local aArea     := GetArea()
Local lOk       := .T.

If oCmbConfig:GetnAt() >= 0 .And. Empty(oCmbConfig:cValor)
	lOk := .F.
	Alert(STR0017) //"… necess·rio selecionar uma configuraÁ„o de pesquisa"
Endif

If Len(oLstPesq:aHeader) <= 1 .And. lOk
	lOk	:= .F.
	Alert(STR0128)//"… necess·rio configurar o grid de pesquisa.")
Endif	

If GetTPPesq() == "1" .And. lOK
		
	aObj := J162RemCas(aObj) //Verifica o remanejamento do caso
		
	Default cSQL := MontaSQL(aObj,oCmbConfig)

	MsgRun(STR0011,STR0007,{|| }) //"Pesquisando..." e "Pesquisa de Processos"
	//Faz a atribuiÁ„o do array de dados ao browse
	oLstPesq:SetArray(ListaCol(oLstPesq:getHeader(),cSQL,oCmbConfig:cValor))
	
	if LEN(oLstPesq:aCols) == 0
		oLstPesq:Disable()
		Alert(STR0012) //"Nenhum registro encontrado."
	Else
		oLstPesq:Enable()
		lPesquisou := .T.
	EndIf
	
	
	RestArea(aArea)
	
ElseIf GetTPPesq() == "3" .And. lOK

	aObj := J162RemCas(aObj)	//Verifica o remanejamento do caso
	
	Default cSQL := MontaSQL(aObj,oCmbConfig)
	
	MsgRun(STR0011,STR0087,{|| }) //"Pesquisando..." e "Pesquisa de Garantias"
	//Faz a atribuiÁ„o do array de dados ao browse
	oLstPesq:SetArray(ListaCol(oLstPesq:getHeader(),cSQL,oCmbConfig:cValor))
	
	if LEN(oLstPesq:aCols) == 0
		oLstPesq:Disable()
		Alert(STR0012) //"Nenhum registro encontrado."
	Else
		oLstPesq:Enable()
		lPesquisou := .T.
	EndIf

ElseIf GetTPPesq() == "2" .And. lOK
	
	cSQL := MontaSQL(aObj,oCmbConfig)
	
	MsgRun(STR0011,STR0088,{|| }) //"Pesquisando..." e "Pesquisa de Follow-Ups"
	//Faz a atribuiÁ„o do array de dados ao browse
	oLstPesq:SetArray(ListaCol(oLstPesq:getHeader(),cSQL,oCmbConfig:cValor))
	
	if LEN(oLstPesq:aCols) == 0
		oLstPesq:Disable()
		Alert(STR0012) //"Nenhum registro encontrado."
	Else
		oLstPesq:Enable()
		lPesquisou := .T.
	EndIf

ElseIf GetTPPesq() == "4" .And. lOK
		
	cSQL := MontaSQL(aObj,oCmbConfig)
	
	MsgRun(STR0011,STR0124,{|| }) //"Pesquisando..." e "Pesquisa de Andamentos"
	//Faz a atribuiÁ„o do array de dados ao browse
	oLstPesq:SetArray(ListaCol(oLstPesq:getHeader(),cSQL,oCmbConfig:cValor))
	
	if LEN(oLstPesq:aCols) == 0
		oLstPesq:Disable()
		Alert(STR0012) //"Nenhum registro encontrado."
	Else
		oLstPesq:Enable()
		lPesquisou := .T.
	EndIf

EndIf	

oLstPesq:Refresh()
	
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} J162RemCas()
FunÁ„o utilizada para trazer o ultimo cliente/loja/caso do remanejamento.

@Param	aObj	Array que contem todos os objetos com os campo do filtro.

@Return aObj	Array que contem todos os objetos com os campo do filtro com
				a atualizaÁ„o do cliente/loja/caso remanejado

@author Luciano Pereira dos Santos
@since 01/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162RemCas(aObj)
Local nPosCli    := 0
Local nPosLoj    := 0
Local nPosCas    := 0
Local cClient    := ''
Local cLoja      := ''
Local cCaso      := ''
Local cMvJcas1   := SuperGetMV('MV_JCASO1',, '1') //Seq¸Íncia da numeraÁ„o do caso (1 - Por cliente / 2 - Independente)
Local aCaso      := {}

Default aObj := {}

If !Empty(aObj)
	
	nPosCli := aScan(aObj, { |aX| !Empty(aX) .AND. aX:CNOMECAMPO == 'NSZ_CCLIEN' .AND. !Empty(aX:VALOR) })
	If nPosCli > 0
		cClient := aObj[nPosCli]:VALOR
	EndIf
	
	nPosLoj:= aScan(aObj, { |aX| !Empty(aX) .AND. aX:CNOMECAMPO == 'NSZ_LCLIEN' .AND. !Empty(aX:VALOR) })
	If nPosLoj > 0
		cLoja   := aObj[nPosLoj]:VALOR
	EndIf
	
	nPosCas:= aScan(aObj, { |aX| !Empty(aX) .AND. aX:CNOMECAMPO == 'NSZ_NUMCAS' .AND. !Empty(aX:VALOR) })
	If nPosCas > 0
		cCaso   := aObj[nPosCas]:VALOR
	EndIf
	
	aCaso := J162CasNew(cClient, cLoja, cCaso)
		
	If !Empty(aCaso)
		Iif(nPosCli > 0, aObj[nPosCli]:VALOR := aCaso[1], )
		Iif(nPosLoj > 0, aObj[nPosLoj]:VALOR := aCaso[2], )
		Iif(nPosCas > 0, aObj[nPosCas]:VALOR := aCaso[3], )
	EndIf
	
EndIf

Return aObj



//-------------------------------------------------------------------
/*/{Protheus.doc} J162CasNew()
FunÁ„o recursiva para localizar o ultimo caso remanejado.

@Param	cClient	CÛdigo do cliente do caso remanejado.
@Param	cLoja	CÛdigo da loja do caso remanejado.
@Param	cCaso	CÛdigo do caso remanejado.

@Return aCaso	Array com ultimo cliente/loja/caso remanejado

@author Luciano Pereira dos Santos
@since 01/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J162CasNew(cClient, cLoja, cCaso)
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNVE := NVE->(GetArea())
Local cMvJcas1 := SuperGetMV('MV_JCASO1',, '1') //Seq¸Íncia da numeraÁ„o do caso (1 - Por cliente / 2 - Independente)
Local cClientN := ''
Local cLojaN   := ''
Local cCasoN   := ''
Local aCliLoja := {}
Local aCaso    := {}

If cMvJcas1 == '1'
	If !Empty(cClient) .And. !Empty(cLoja) .And. !Empty(cCaso)
		lRet := .T.
	EndIf	
ElseIf cMvJcas1 == '2' .And. !Empty(cCaso)
	If Empty(cLoja) .Or. Empty(cCaso)
		If !Empty(aCliLoja := JCasoAtual(cCaso))
			cClient := aCliLoja[1,1]
			cLoja   := aCliLoja[1,2]
			lRet := .T.
		EndIf
	Else
		lRet := .T.
	EndIf
EndIf

If lRet
	
	NVE->(DbSetOrder(1)) //NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_SITUAC
	
	If NVE->(Dbseek(xFilial('NVE') + cClient + cLoja + cCaso ) )
		cClientN := NVE->NVE_CCLINV
		cLojaN   := NVE->NVE_CLJNV
		cCasoN   := NVE->NVE_CCASNV
		
		If NVE->(Dbseek(xFilial('NVE') + cClientN + cLojaN + cCasoN ) )
			If !Empty(NVE->NVE_CCLINV) .and. !Empty(NVE->NVE_CLJNV) .and. !Empty(NVE->NVE_CCASNV)
				aCaso := J162CasNew(cClientN, cLojaN, cCasoN)
			Else
				aCaso := {cClientN, cLojaN, cCasoN}
			Endif
			
		EndIf
		
	EndIf
EndIf

RestArea(aAreaNVE)
RestArea(aArea)

Return aCaso



//-------------------------------------------------------------------
/*/{Protheus.doc} ZeraLista(oLstPesq)
FunÁ„o utilizada para zerar a lista(Grid).
Uso Geral.

@Param	oLstPesq	Lista dos registros(Grid).

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ZeraLista(oLstPesq)
oLstPesq:clearData()
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} LimpaPesq(aObj)
FunÁ„o utilizada para limpar todos os campos de filtro e voltar o
valor padr„o se tiver.
Uso Geral.

@Param	aObj Array que contem todos os campo de filtro.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LimpaPesq(aObj)
Local nI

  For nI := 1 to LEN(aObj)
    If !(aObj[nI] == NIL) .And. !(aObj[nI]:Valor == aObj[nI]:VlrDefault)
      aObj[nI]:Valor := aObj[nI]:VlrDefault
    EndIF
  Next

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCount(nQtd)
FunÁ„o utilizada para informar a quantidade de registros a pesquisa
retornou.
Uso Geral.

@Param	nQtd	Quantidade de resistros.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCount(nQtd)
  oDescCount:cCaption := ' '+STR0013+' '+Alltrim(Str(nQtd)) //"Quantidade de Registros:"
  oDescCount:Refresh()
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MostraSQL
FunÁ„o utilizada para mostrar o SQL que ser· utilizado na pesquisa.
Uso Geral.

@Param	aObj 		Array com os Objetos de campos de filtro.
@Param	oLstPesq	Grid.
@Param  oCmbConfig	Combo que contÈm as configuraÁıes de Layout.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MostraSQL(aObj, oLstPesq,oCmbConfig)
Local oGet, oDlg
Local oPnlSQL, oPnlBtn, oBtnPesq
Local cSQLFeito := MontaSQL(aOBJ,oCmbConfig)

Define MsDialog oDlg Title 'SQL' From 0, 0 To 320, 840 Pixel
oPnlSQL := tPanel():New(0,0,'',oDlg,,,,,,097,70)
oPnlBtn := tPanel():New(0,0,'',oDlg,,,,,,10,20)
oPnlSQL:Align := CONTROL_ALIGN_ALLCLIENT
oPnlBtn:Align := CONTROL_ALIGN_BOTTOM

@ 001, 001 Get oGet Var cSQLFeito Memo Size 097, 070 Pixel Of oPnlSQL
oGet:Align := CONTROL_ALIGN_ALLCLIENT

If JurIsAdmin(__CUSERID)
	oBtnPesq := tButton():New(005,160,STR0001,oPnlBtn, {|| Pesquisar(aObj, oLstPesq, cSQLFeito, oCmbConfig), oDlg:End()},30,10,,,,.T.) //"Pesquisar"
EndIf
Define SButton From 005, 200 Type 1 Enable Of oPnlBtn Action oDlg:End()

Activate MsDialog oDlg Center

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SelTipoAj
FunÁ„o utilizada para o usu·rio selecionar o tipo de assunto jurÌdico
Uso Geral.
@param  cUser CÛdigo do Usu·rio
@author ClÛvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SelTipoAj(cPesq)
Local aArea 		 := GetArea()
Local cIdBrowse  := ''
Local cIdRodape  := ''
Local cQuery     := ''
Local nI         := 0
Local nAt        := 0
Local cTrab      := GetNextAlias()
Local aCampos    := {}
Local aStru      := {}
Local aAux       := {}
Local aTipoAj    := {}
Local cRotina    := 'JA095Tela'
Local cTipoAj    := ''
Local oBrowse, oColumn, oDlg, oTela, oPnlBrw, oPnlRoda
Local oBtnOk, oBtnCancel

cQuery += " SELECT NVJ.NVJ_CASJUR, NYB.NYB_DESC "
cQuery += "   FROM "+RetSqlName("NVJ")+" NVJ,"+RetSqlName("NYB")+" NYB"
cQuery += "  WHERE NVJ.NVJ_CPESQ = '"+cPesq+"'"
cQuery += "    AND NVJ.NVJ_FILIAL = '"+xFilial("NVJ")+"'"
cQuery += "    AND NYB.NYB_FILIAL = '"+xFilial("NYB")+"'"
cQuery += "    AND NVJ.NVJ_CASJUR = NYB.NYB_COD "
cQuery += "    AND NVJ.D_E_L_E_T_ = ' '"
cQuery += "    AND NYB.D_E_L_E_T_ = ' '"

Define MsDialog oDlg FROM 0, 0 To 400, 600 Title STR0024 Pixel style DS_MODALFRAME //"Selecione o Tipo de Assunto JurÌdico"

nAt := aScan(aTipoAj, {|aX|  aX[1] == PadR( cRotina, 10 ) } )

oTela     := FWFormContainer():New( oDlg )
cIdBrowse := oTela:CreateHorizontalBox( 84 )
cIdRodape := oTela:CreateHorizontalBox( 16 )
oTela:Activate( oDlg, .F. )
oPnlBrw   := oTela:GeTPanel( cIdBrowse )
oPnlRoda  := oTela:GeTPanel( cIdRodape )

If !Empty( cRotina )
	If nAt == 0
		aAdd( aTipoAj, { PadR( cRotina, 10 ) , cQuery, {} } )
	Else
		cQuery := aTipoAj[nAt][2]
	EndIf
EndIf

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK {||cTipoAj := AllTrim((cTrab)->(FieldGet(1))),oDlg:End()} NO LOCATE Of oPnlBrw

	If !Empty( cRotina )

		If nAt == 0

			aStru := ( cTrab )->( dbStruct() )

			For nI := 1 To Len( aStru )
				aAux    := {}
				aAdd( aAux, aStru[nI][1] )

				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf

				aAdd( aCampos, aAux )
			Next

			If !Empty( cRotina )
				aTipoAj[Len( aTipoAj ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aTipoAj[nAt][3] )
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
	Next

	//-------------------------------------------------------------------
	// AtivaÁ„o do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse

	//Bot„o Ok
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnOk  Prompt 'Ok' ;
	  Size 25 , 12 Of oPnlRoda Pixel Action ( cTipoAj := AllTrim( (cTrab)->(FieldGet(1)) ), oDlg:End())

	//Bot„o Cancelar
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnCancel Prompt 'Cancelar';
	  Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() )

	//-------------------------------------------------------------------
	// AtivaÁ„o do janela
	//-------------------------------------------------------------------

	Activate MsDialog oDlg Centered

//(cTrab)->( dbcloseArea() )

RestArea(aArea)

Return cTipoAj

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetTAS
FunÁ„o que verifica os tipo de assuntos jurÌdicos que o usu·rio esta
habilitado a incluir processo e para qual tipo de assunto jurÌdico
ser· incluÌdo o novo processo.
Uso Geral.

@Param  oCmbConfig	Combo que contÈm as configuraÁıes de Layout.
@param  lTela 		Boleano para mostrar tela (.T./.F.)
@param  lSepara 	Boleano para concatenar os tipos para consulta padr„o (.T./.F.)

@author ClÛvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetTAS(lTela, lSepara)
Local aArea 		:= GetArea()
//Local cAliasQry	:= GetNextAlias()
Local aVetor		:= {}
Local cTipoAj		:= '000'
Local nI
Local cCod			:= J162GetPesq()
Local cQuery		:= ''

Default lTela   := .T.
Default lSepara := .T.

If !Empty(cCod)
	
//	BeginSql Alias cAliasQry
/*
		SELECT NVJ.NVJ_CASJUR, X5.X5_DESCRI
		FROM %table:NVJ% NVJ, %table:SX5% X5
		WHERE NVJ.NVJ_PESQUI  = %Exp:cPesq%
		AND NVJ.NVJ_FILIAL = %xFilial:NVJ%
		AND X5.X5_TABELA   = 'JW'
		AND NVJ.NVJ_CASJUR = X5.X5_CHAVE
		//AND NVJ.NVJ_FILIAL = X5.X5_FILIAL
		AND X5.X5_FILIAL = %xFilial:SX5%
		AND NVJ.%notDel%
		AND X5.%notDel%
*/

/*
		SELECT NVJ.NVJ_CASJUR, NYB.NYB_DESC
		FROM %table:NVJ% NVJ, %table:NYB% NYB
		WHERE NVJ.NVJ_CPESQ  = %Exp:cCod%
		AND NVJ.NVJ_CASJUR = NYB.NYB_COD
		AND NVJ.NVJ_FILIAL = %xFilial:NVJ%
		AND NYB.NYB_FILIAL = %xFilial:NYB%
		AND NVJ.%notDel%
		AND NYB.%notDel%


	EndSql

	dbSelectArea(cAliasQry)
	(cAliasQry)->(DbgoTop())

	While !(cAliasQry)->( EOF())

		aAdd(aVetor, {(cAliasQry)->NVJ_CASJUR , (cAliasQry)->NYB_DESC })
		(cAliasQry)->(DbSkip())

	EndDo
	*/
	
	cQuery += " SELECT NVJ.NVJ_CASJUR, NYB.NYB_DESC " +CRLF
	cQuery += " FROM "+RetSqlName("NVJ")+" NVJ,"+RetSqlName("NYB")+" NYB" +CRLF
	cQuery += " WHERE NVJ.NVJ_CPESQ = '"+cCod+"'"	+CRLF
	cQuery += " AND NVJ.NVJ_CASJUR = NYB.NYB_COD " +CRLF
	cQuery += " AND ( NYB.NYB_DESC IS NOT NULL AND NVJ.NVJ_CASJUR IS NOT NULL ) " +CRLF	
	cQuery += " AND NVJ.NVJ_FILIAL = '"+xFilial("NVJ")+"'" +CRLF
	cQuery += " AND NYB.NYB_FILIAL = '"+xFilial("NYB")+"'" +CRLF	
	cQuery += " AND NVJ.D_E_L_E_T_ = ' '" +CRLF
	cQuery += " AND NYB.D_E_L_E_T_ = ' '" +CRLF
	
	aVetor := JurSQL(cQuery, {"NVJ_CASJUR","NYB_DESC"} )
	
EndIf

If Len(aVetor) == 0
	Return cTipoAj
ElseIf Len(aVetor) == 1
	If lTela
		cTipoAj := aVetor[1][1]
	Else
		cTipoAj := "'"+aVetor[1][1]+"'"
	EndIf
Else

	If lTela
		cTipoAj := SelTipoAj(cCod)
	Else
		If lSepara
			cTipoAj := ''
			For nI := 1 to LEN(aVetor)
				cTipoAj += "'"+aVetor[nI][1]+"'"
				If nI < LEN(aVetor)
					cTipoAj += ","
				Endif
			Next
		Else
			cTipoAj := "'"
			For nI := 1 to LEN(aVetor)
				cTipoAj += aVetor[nI][1]
				If nI < LEN(aVetor)
				cTipoAj += "/"
			Endif
			Next
			cTipoAj += "'"
		EndIf

	EndIF

Endif


//(cAliasQry)->( dbcloseArea() )

// dbCloseArea()

RestArea(aArea)

Return cTipoAj

//-------------------------------------------------------------------
/*/{Protheus.doc} J162XBEscri
FunÁ„o que verifica os escritÛrios jurÌdicos que o usu·rio esta
habilitado a incluir processo para o filtro do F3.
Uso Geral.

@Param cCodigo  Valor que ser· retornado caso n„o exista restriÁ„o.
@Return cEscritorio  Lista de Escritorios permitidos separados por vÌrgula (,).
 
@author Antonio Carlos Ferreira
@since 28/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J162XBEscri(cCodigo, cRestEscri)

cRestEscri := JurSetESC()

Return (Empty(cRestEscri) .Or. (cCodigo $ cRestEscri))



//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetAREA
FunÁ„o que verifica as areas jurÌdicas que o usu·rio esta
habilitado a incluir processo.
Uso Geral.

@Return cArea  Lista de Areas permitidas separadas por vÌrgula (,).

@author Antonio Carlos Ferreira
@since 28/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurSetAREA()
Local aArea 		:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local cArea		:= ''
Local cCodPart 	:= __CUSERID
Local cPesq    	:= J162GetPesq()

BeginSql Alias cAliasQry

	SELECT NYL.NYL_CAREA
	FROM %table:NYL% NYL, %table:NVK% NVK, %table:NRB% NRB
	WHERE NVK.NVK_CPESQ  = %Exp:cPesq%
	AND NVK.NVK_CUSER  = %Exp:cCodPart%
	AND NYL.NYL_CCONF = NVK.NVK_COD
	AND NYL.NYL_CAREA = NRB.NRB_COD
	AND NRB.NRB_ATIVO  = '1'
	AND NYL.NYL_FILIAL = %xFilial:NYL%
	AND NVK.NVK_FILIAL = %xFilial:NVK%
	AND NRB.NRB_FILIAL = %xFilial:NRB%
	AND NYL.%notDel%
	AND NRB.%notDel%
	AND NVK.%notDel%

EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())

	cArea += If(Empty(cArea),"'",",'") + (cAliasQry)->NYL_CAREA + "'"
	(cAliasQry)->(DbSkip())

EndDo

(cAliasQry)->( dbcloseArea() )

RestArea(aArea)

Return cArea


//-------------------------------------------------------------------
/*/{Protheus.doc} J162XBArea
FunÁ„o que verifica as areas jurÌdicas que o usu·rio esta
habilitado a incluir processo para o filtro do F3.
Uso Geral.

@Param cCodigo  Valor que ser· retornado caso n„o exista restriÁ„o.
@Param lAtivo  Se for ativo processa caso contrario retorna falso.
@Return cArea  Lista de Areas permitidas separadas por vÌrgula (,).
 
@author Antonio Carlos Ferreira
@since 28/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J162XBArea(cCodigo, lAtivo, cRestArea)

cRestArea := ""

If  lAtivo
	cRestArea := JurSetAREA()
EndIf

Return lAtivo .And. (Empty(cRestArea) .Or. (cCodigo $ cRestArea))


//-------------------------------------------------------------------
/*/{Protheus.doc} GetLegenda(cTipoAS)
FunÁ„o utilizada para retornar a cor referente ao tipo de assunto jurÌdico.
Uso Geral.

@Param	cTipoAS		CÛdigo do tipo de assunto jurÌdico.
@Return	cImagem		Nome do BMP da cor.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetLegenda(cTipoAS)
Local cImagem

If cTipoAS > '050'
	cTipoAS := J162PaiAJur(cTipoAS)
EndIf

Do Case
	Case cTipoAS == '001'; cImagem := 'BR_AZUL.PNG'
	Case cTipoAS == '002'; cImagem := 'BR_BRANCO.PNG'
	Case cTipoAS == '003'; cImagem := 'BR_VERDE.PNG'
	Case cTipoAS == '004'; cImagem := 'BR_AMARELO.PNG'
	Case cTipoAS == '005'; cImagem := 'BR_MARROM.PNG'
	Case cTipoAS == '006'; cImagem := 'BR_LARANJA.PNG'
	Case cTipoAS == '007'; cImagem := 'BR_PRETO.PNG'
	Case cTipoAS == '008'; cImagem := 'BR_VERMELHO.PNG'
	Case cTipoAS == '009'; cImagem := 'BR_CINZA.PNG'
	Case cTipoAS == '010'; cImagem := 'BR_PINK.PNG'
	Case cTipoAS == '011'; cImagem := 'BR_VIOLETA.PNG'
End Case

Return cImagem

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLegGaran(cGaran, cCajuri)
FunÁ„o utilizada para retornar a cor se tiver anexo ou n„o.
Uso Geral.

@Param	cGaran		CÛdigo da Garantia.
@Return	cImagem		Nome do BMP da cor.

@author Jorge Luis Branco Martins Junior
@since 24/01/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetLegGaran(cGaran, cCajuri)
Local cImagem
Local cAnexo := ''
Local cParam := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))  

If GetTPPesq() == "3"
	If cParam == '1'
	  If !EMPTY(POSICIONE( 'NUM', 3, XFILIAL('NUM') + 'NT2' + cCajuri+cGaran, 'NUM_DOC'))                    
	  	cAnexo := '01'
	  Else	
			cAnexo := '02'
		Endif	
	Else
		If !EMPTY(POSICIONE( 'AC9', 2, XFILIAL('AC9') + 'NT2' + XFILIAL('NT2') + XFILIAL('NT2') + cCajuri+cGaran, 'AC9_CODENT'))
			cAnexo := '01'
		Else	
			cAnexo := '02'
		Endif
	EndIf
	
	Do Case
		Case cAnexo == '01'; cImagem := 'BR_VERDE.PNG'
		Case cAnexo == '02'; cImagem := 'BR_VERMELHO.PNG'
	End Case
Else
	If cParam == '1'
	  If !EMPTY(POSICIONE( 'NUM', 3, XFILIAL('NUM') + 'NT4' + cCajuri+cGaran, 'NUM_DOC'))                    
	  	cAnexo := '01'
	  Else	
			cAnexo := '02'
		Endif	
	Else
		If !EMPTY(POSICIONE( 'AC9', 2, XFILIAL('AC9') + 'NT4' + XFILIAL('NT2') + XFILIAL('NT2') + cCajuri+cGaran, 'AC9_CODENT'))
			cAnexo := '01'
		Else	
			cAnexo := '02'
		Endif
	EndIf
	
	Do Case
		Case cAnexo == '01'; cImagem := 'BR_VERDE.PNG'
		Case cAnexo == '02'; cImagem := 'BR_VERMELHO.PNG'
	End Case
EndIf

Return cImagem

//-------------------------------------------------------------------
/*/{Protheus.doc} MostraLegenda(oLstPesq)
FunÁ„o utilizada para mostrar uma tela com a legenda das cores dos
tipos de Assunto JurÌdico.
Uso Geral.

@Param	oLstPesq		Lista de registros(Grid).

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MostraLegenda(oLstPesq)
Local oDlg, nI, aBmp := {}, aSay := {}
Local oPnlOK, oPnlImg, oPnlDesc, oBtnOK
Local cCor
Local nEscolhida

	If !LEN(oLstPesq:aCols) == NIL

		cCor := oLstPesq:aCols[oLstPesq:NAT][1]
	  oDlg := MSDialog():New(0,0,300,350,STR0020,,,,,CLR_BLACK,CLR_WHITE,,,.T.) //"Legenda do Tipo de Assunto"

		oPnlOK   := tPanel():New(0,0,'',oDlg,,,,,,10,10)
		oPnlImg  := tPanel():New(0,0,'',oDlg,,,,,,10,10)
		oPnlDesc := tPanel():New(0,0,'',oDlg,,,,,,90,10)
		oPnlOK:Align   := CONTROL_ALIGN_BOTTOM
		oPnlImg:Align  := CONTROL_ALIGN_LEFT
		oPnlDesc:Align := CONTROL_ALIGN_ALLCLIENT

	 	For nI := 1 to 11
		 	aAdd(aBmp, TBitmap():New(0,0,10,10,,GetLegenda(PADL(nI,3,'0')),.T.,oPnlImg,{|| },,.F.,.F.,,,.F.,,.T.,,.F.) )
		 	aBmp[nI]:Align := CONTROL_ALIGN_TOP
		 	If aBmp[nI]:CBMPFILE == cCor
		 	  nEscolhida := nI
		 	EndIf
	  Next

		NYB->(DBSetOrder(1))
		NYB->(dbGoTop())
		IF NYB->( DBSeek(XFILIAL('NYB')+'001') )
			nI := 1
			While !NYB->(Eof()) .AND. NYB->NYB_COD < '051'
			  aAdd(aSay, tSay():New(01,01,{|| ''},oPnlDesc,,,,,,.T.,,,10,10))
				aSay[LEN(aSay)]:Align := CONTROL_ALIGN_TOP
				aSay[LEN(aSay)]:SetText(AllTrim(NYB->NYB_DESC)+IIF(nEscolhida == nI, '	* ', ''))
				aSay[LEN(aSay)]:lWordWrap  := .T.
				aSay[LEN(aSay)]:lTransparent := .T.
				NYB->(dbSkip())
				nI += 1
			End

		EndIf

		oBtnOK := SButton():New( 01,01,1,{|| oDlg:End()},oPnlOK,.T.,,)
	  oBtnOK:Align := CONTROL_ALIGN_LEFT

	  oDlg:Activate(,,,.T.,,,)

	EndIF

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MostraLegGar(oLstPesq)
FunÁ„o utilizada para mostrar uma tela com a legenda das cores dos 
tipos de Garantia.
Uso Geral.

@Param	oLstPesq		Lista de registros(Grid).

@author Jorge Luis Branco Martins Junior
@since 23/01/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MostraLegGar(oLstPesq)
Local oDlg, nI, aBmp := {}, aSay := {}
Local oPnlOK, oPnlImg, oPnlDesc, oBtnOK
Local cCor
Local nEscolhida

	If !LEN(oLstPesq:aCols) == NIL

		cCor := oLstPesq:aCols[oLstPesq:NAT][1]
		
		If GetTPPesq() == "3"
	  	oDlg := MSDialog():New(0,0,100,250,STR0120,,,,,CLR_BLACK,CLR_WHITE,,,.T.) //"Legenda da Garantia"
	  Else
	  	oDlg := MSDialog():New(0,0,100,250,STR0125,,,,,CLR_BLACK,CLR_WHITE,,,.T.) //"Legenda do Andamento"
	  EndIf
	
		oPnlOK   := tPanel():New(0,0,'',oDlg,,,,,,10,10)
		oPnlImg  := tPanel():New(20,20,'',oDlg,,,,,,10,10)
		oPnlDesc := tPanel():New(20,30,'',oDlg,,,,,,90,10)
		oPnlOK:Align   := CONTROL_ALIGN_BOTTOM
		oPnlImg:Align  := CONTROL_ALIGN_LEFT
		oPnlDesc:Align := CONTROL_ALIGN_ALLCLIENT
		
	 	For nI := 1 to 2
		 	aAdd(aBmp, TBitmap():New(0,0,10,10,,Legenda(PADL(nI,2,'0')),.T.,oPnlImg,{|| },,.F.,.F.,,,.F.,,.T.,,.F.) )
		 	aBmp[nI]:Align := CONTROL_ALIGN_TOP
		 	If aBmp[nI]:CBMPFILE == cCor
		 	  nEscolhida := nI
		 	EndIf
	  Next
	  
		NTY->(DBSetOrder(1))
		NTY->(dbGoTop())
		IF NTY->( DBSeek(XFILIAL('NTY')+'NT2'+'          '+'001') )
			nI := 001
			While !NTY->(Eof()) .And. NTY->NTY_TABELA = 'NT2'
			  aAdd(aSay, tSay():New(01,01,{|| ''},oPnlDesc,,,,,,.T.,,,10,10))
				aSay[LEN(aSay)]:Align := CONTROL_ALIGN_TOP
				aSay[LEN(aSay)]:SetText(AllTrim(NTY->NTY_LEGEND)+IIF(nEscolhida == nI, '	* ', ''))
				aSay[LEN(aSay)]:lWordWrap  := .T.
				aSay[LEN(aSay)]:lTransparent := .T.
				NTY->(dbSkip())
				nI += 001
			End
	
		EndIf
		
		oBtnOK := SButton():New( 01,01,1,{|| oDlg:End()},oPnlOK,.T.,,)	
	  oBtnOK:Align := CONTROL_ALIGN_LEFT
	  
	  oDlg:Activate(,,,.T.,,,)

	EndIF
	
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Legenda(cNum)
FunÁ„o utilizada para retornar a legenda.
Uso Geral.

@Param	cNum		  Lista.
@Return	cImagem		Nome do BMP da cor.

@author Jorge Luis Branco Martins Junior
@since 24/01/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Legenda(cNum)
Local cImagem

Do Case
	Case cNum == '01'; cImagem := 'BR_VERDE.PNG'
	Case cNum == '02'; cImagem := 'BR_VERMELHO.PNG'
End Case      

Return cImagem

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCpoMemory(aObj)
FunÁ„o utilizada para setar todos as vari·veis de memÛria referente
aos campos de filtro da tela.
Uso Geral.

@Param	aObj	Array que contem todos os campo de filtro.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetCpoMemory(aObj)
Local nI

For nI := 1 to LEN(aObj)
  If !(aObj[nI] == NIL)
		M->&(aObj[nI]:cNomeCampo) := aObj[nI]:Valor
  EndIf
Next

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFocusCpo(aObj)
FunÁ„o utilizada para setar o foco no primeiro campo da tela.
Uso Geral

@Param	aObj	Array com os objetos de campos da tela.

@author Felipe Bonvicini Conti
@since 24/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetFocusCpo(aObj)
Local nI
	For nI:=1 to LEN(aObj)
 	 	If !aObj[nI] == NIL
		 	aObj[nI]:oCampo:SetFocus()
		 	Exit
		EndIf
	Next
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} TrocaWhere(oObj,aCampos)
FunÁ„o utilizada para trocar os nomes reservado (entre ##) pelos dados.
Uso Geral

@Param	oObj	Objeto campo de filtro.
@Param aCampos Array que contÈm campos, tabelas e o apelido que deve
ser usado para cada tabela.
@Return cRet	CondiÁ„o do campo.

@author Felipe Bonvicini Conti
@since 03/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TrocaWhere(oObj,aCampos)
Local cRet      := oObj:GetWhere()
Local cType     := oObj:GetTypeField()
Local xVal      := oObj:Valor
Local cVariavel := ""
Local aPos      := {}
Local cTabela  := Substring(cRet,At(".",cRet)-6,6)
Local nTab

Default aCampos := {}

nTab := aScan(aCampos,{ |aX| RetSqlName(aX[1]) == cTabela}) 

	//substitui a tabela pelo apelido
	If (nTab>0)
		cRet := StrTran(cRet,cTabela+'.',aCampos[nTab][2]+'.')
	Endif	

	//CH5817 - Em caso de aspas simples no campo de pesquisa, retornar registro n„o encontrado
	If cType == 'C'
		aPos := JurAtAll("'", xVal)
	
		If LEN(aPos) > 0 .And. LEN(aPos)%2 >= 0
			cRet:= "AND 1=2"
			Return cRet
		EndIf
	EndIf

	// "DADO"
	If oObj:IsF3Multi()
		cRet := StrTran(cRet, '#'+STR0010+'#', "'"+AtoC( strtokarr(xVal, ";") , "','" )+"'")
	Else
		cRet := StrTran(cRet, '#'+STR0010+'#', TransValor(xVal, cType))
	EndIf

	// "DADO_LIKE"
	cRet := StrTran(cRet, '#'+STR0127+'#', TransValor(xVal, cType, .T.))

	// "DADO_GRUPO"		
	cRet := StrTran(cRet, '#'+STR0023+'#', GetGrupos(xVal))

	// "DADO_GRUPOEMP"
	cRet := StrTran(cRet, '#'+STR0060+'#', JA162GEmpr(xVal))
	
	aPos := JurAtAll("#", cRet)
	If LEN(aPos)%2 = 0
	
		While Len(aPos) > 0
	
			If SubString(cRet, aPos[1], 1) == '#' .And. SubString(cRet, aPos[2], 1) == '#'
				cVariavel := SubString(cRet, aPos[1]+1, aPos[2]-aPos[1]-1)
				If cVariavel == SubString(cVariavel, 1, At('_', cVariavel))+'FILIAL'
					cRet := StrTran(cRet, '#'+cVariavel+'#', TransValor(xFILIAL(cVariavel), 'C') )
				Else
					cRet := StrTran(cRet, '#'+cVariavel+'#', TransValor( M->&(cVariavel), ValType(M->&(cVariavel)) ))
				EndIf
			EndIf
			aPos := JurAtAll("#", cRet)
	
		End
	
	Else
		Alert(STR0021+oObj:GetNameField()+STR0022) // "Montagem da clausula do campo " e " esta incorreta!(Falta #)"
	EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetGrupos(cCodPai)
FunÁ„o utilizada para retornar os grupos relacionado ao grupo informado.
Uso Geral

@Param	cCodPai	Codigo do grupo pai.
@Return String	Contem todos os codigos de grupos relacionado.

@author Felipe Bonvicini Conti
@since 03/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetGrupos(cCodPai)
Local aCods := {}

ACY->(DBSetOrder(2))
ACY->(dbGoTop())

While !ACY->(EOF())
  aAdd(aCods, {ACY->ACY_GRPVEN, ACY->ACY_GRPSUP})
  ACY->(dbSkip())
End

ACY->(dbCloseArea())

aSort(aCods, , , {|x,y| x[2] < y[2]})

Return "("+GetRelaGrupos(aCods, cCodPai)+")"

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRelaGrupos(aTDCods, cCod)
FunÁ„o recursiva utilizada para buscar todos os grupos relacionados ao grupo pai.
Uso Geral

@Param	aTDCods		Todos os grupos da tabela ACY.
@Param	cCod			Codigo do grupo q ser· buscado o relacionamento.
@Return cRet			Codigos dos grupos relacionados.

@author Felipe Bonvicini Conti
@since 03/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetRelaGrupos(aTDCods, cCod)
Local cRet := "'"+cValToChar(cCod)+"'"
Local nTd

	For nTd := 1 to LEN(aTDCods)

	  If cValToChar(aTDCods[nTd][2]) == cValToChar(cCod)
			cRet += ", "+GetRelaGrupos(aTDCods, aTDCods[nTd][1])
		EndIf

	Next

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuPopPesq(oObj, nRow, nCol, oLstPesq, oLstFila,
                              oSplPesqL, oPnlFila, cUser, cThread, lDes, lVinc)
FunÁ„o utilizada para o menu pop up
Uso Geral
@Param	oObj	Objeto de criaÁ„o do menu
@Param	nRow  PosiÁ„o da linha do Grid
@Return nCol	PosiÁ„o da coluna do Grid
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuPopPesq(oObj, nRow, nCol, oLstPesq, oLstFila, oSplPesqL,;
oPnlFila, cUser, cThread, cOpcFila, lDes, lVinc, oCmbConfig)
Local aArea  := GetArea()
Local oMenu
Local oMenuItem := {}

MENU oMenu POPUP of oObj
	aAdd(oMenuItem, MenuAddItem(STR0029,,, .T.,,,'PGNEXT_MDI.PNG',oMenu,{||OpcAddFila(JA162Assjur(oLstPesq), cUser, cThread, oLstFila, oPnlFila,; //"Inserir o processo na fila de impress„o"
								oSplPesqL, cOpcFila, lDes, lVinc, JA162Assjur(oLstPesq,"NSZ_FILIAL"), JA162Assjur(oLstPesq,"NSZ_TIPOAS"))},,,,,{||.T.} ))
	
	//"Inserir todos os processos na fila de impress„o "
	aAdd(oMenuItem, MenuAddItem(STR0030,,, .T.,,,'BOTTOM_MDI.PNG',oMenu,{|| Processa({|| AddAllReg(cUser, cThread, oLstPesq, oLstFila, oPnlFila,oSplPesqL, lDes, lVinc, cOpcFila)},STR0159)},,,,,{||.T.} ))
ENDMENU

If (GetRemoteType() == 5) // Se for smartClient HTML
	ACTIVATE POPUP oMenu AT nRow+100, nCol+480
Elseif !Empty(oCmbConfig:cValor)
	ACTIVATE POPUP oMenu AT nRow, nCol+10
EndIF

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaFila(cCajur, cUser, cThread, oLstFila, oPnlFila, oSplPesqL, cOpcFila)
FunÁ„o para informar os parametros do relatÛrio de processo
Uso Geral
@ParamcCajur     CÛdigo do Assunto JurÌdico
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPnlFila  Objeto contendo o panel da fila de impress„o
@Param oSplPesqL Objeto da pesquisa SQL
@Param cOpcFila  OpÁ„o selecionado pelo usu·rio no
@Return Nil
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function OpcAddFila(cCajur, cUser, cThread, oLstFila, oPanel, ;
                           oPanelPai, cOpcFila, lDes, lVinc, cFili, cTipoAs)
Local aArea := GetArea()
Local cOpc  := IIF(!Empty(cOpcFila), SubStr(cOpcFila,1,1) , '')
Local cCajurPai := ''

If cOpc == '1'
  cCajurPai := JurCodPai(cCajur)
  AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai,cFili, cTipoAs)
  AddRegDes(cCajurPai, cUser, cThread, oLstFila, oPanel, oPanelPai, lDes, cFili, cTipoAs)

Elseif cOpc == '2'
  AddRegVinc(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, lVinc, cFili, cTipoAs)

Elseif cOpc == '3'
  cCajurPai := JurCodPai(cCajur)
  AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai,cFili, cTipoAs)
  AddRegDes(cCajurPai, cUser, cThread, oLstFila, oPanel, oPanelPai, lDes, cFili, cTipoAs)
  AddRegVinc(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, lVinc, cFili, cTipoAs)

Else
  AddReg(cCajur,cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs )  
Endif

/* Atualiza tela */
AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)

RestArea(aArea)
Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} AddRegDes(cCajur, cUser, cThread, oLstFila, oPanel,
                            oPanelPai, lDes)
FunÁ„o para adicionar os registros na fila de impress„o de processos
Uso Geral
@ParamcCajur     CÛdigo do Assunto JurÌdico
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Param lDesAtivoCampo lÛgico para considerar apenas desdobramentos ativos
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 30/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddRegDes(cCajur, cUser, cThread, oLstFila, oPanel,;
                          oPanelPai, lDesAtivo, cFili, cTipoAs)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local lRet		  := .T.

	BeginSql Alias cAliasQry
  		SELECT NSZ.NSZ_COD, NSZ.NSZ_SITUAC
  	 	  FROM %Table:NSZ% NSZ
     	 WHERE NSZ.NSZ_CPRORI = %Exp:cCajur%
		   AND NSZ.NSZ_FILIAL = %xFilial:NSZ%
   		   AND NSZ.%notDEL%
	EndSql
	dbSelectArea(cAliasQry)

	If (cAliasQry)->(EOF())
   		If !lDesAtivo	//Flag - Incluir apenas desdobramento ativos?
      		AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)
    	Elseif (cAliasQry)->NSZ_SITUAC = '1'
      		AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)
    	Endif
  	Else
		While !(cAliasQry)->( EOF())
	    	if !lDesAtivo //Flag - Incluir apenas desdobramento ativos?
  	    		lRet:=	AddReg((cAliasQry)->NSZ_COD, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)
			Elseif (cAliasQry)->NSZ_SITUAC = '1'
  	    		lRet:=	AddReg((cAliasQry)->NSZ_COD, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)
  			Endif

  			If !lRet
  				Exit
	        EndIf
	    	AddRegDes((cAliasQry)->NSZ_COD, cUser, cThread, oLstFila, oPanel, oPanelPai, lDesAtivo, cFili, cTipoAs)
			(cAliasQry)->( dbSkip())
	  	End //End While
   	End

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AddRegVinc(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai)
FunÁ„o para adicionar os registros na fila de impress„o de processos
Uso Geral
@ParamcCajur     CÛdigo do Assunto JurÌdico
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Param lVinc     Campo lÛgico para considerar processso vinculados ativos
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 30/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddRegVinc(cCajur, cUser, cThread, oLstFila, oPanel, ;
                           oPanelPai, lVinc, cFili, cTipoAs)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
lRet:=	.T.

  BeginSql Alias cAliasQry
  	SELECT NVO.NVO_CAJUR2, NSZ.NSZ_SITUAC
  	  FROM %Table:NVO% NVO,
           %Table:NSZ% NSZ
     WHERE NVO.NVO_CAJUR1 = %Exp:cCajur%
       AND NSZ.NSZ_COD    = NVO.NVO_CAJUR2
	     AND NVO.NVO_FILIAL = %xFilial:NVO%
	     AND NSZ.NSZ_FILIAL = %xFilial:NSZ%
   		 AND NVO.%notDEL%
	     AND NSZ.%notDEL%
	EndSql
	dbSelectArea(cAliasQry)

  While !(cAliasQry)->( EOF())

    if !lVinc
    	lRet:=	AddReg((cAliasQry)->NVO_CAJUR2, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)
    		
		Elseif (cAliasQry)->NSZ_SITUAC = '1'
     		lRet:=	AddReg((cAliasQry)->NVO_CAJUR2, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)
		Endif

		If  !lRet
			Exit
		EndIf

		(cAliasQry)->( dbSkip())
	End

	AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, cFili, cTipoAs)

(cAliasQry)->(dbCloseArea())



RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, cFilBrw, cTipoAs)
FunÁ„o para adicionar os registros na fila de impress„o de processos
Uso Geral
@ParamcCajur     CÛdigo do Assunto JurÌdico
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Param cFilBrw   Filial do assunto jurÌdico que ser· incluÌdo na fila
@Param cTipoAs	 Tipo do assunto jurÌdico que ser· incluÌdo na fila
, nLinha
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 30/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, cFilBrw, cTipoAs )
Local aArea   := GetArea()
Local lRet    := .T.
Local cCajFil := GetListaImp(oLstFila,"NQ3_CAJURI")
Local cFilOri := GetListaImp(oLstFila,"NQ3_FILORI")
Local cTipoFi := ''

NQ3->(DBSetOrder(1))
NQ3->(dbGoTop())

If !NQ3->(dbSeek(xFilial('NQ3') + cFilBrw + cCajur +cUser +cThread ))

	cTipoFi := JurGetDados('NSZ',1, cFilOri + cCajFil,'NSZ_TIPOAS')//Busca o NSZ_TIPOAS na fila de impress„o
	if JU162VldFila(cTipoAs, cTipoFi)//ValidaÁ„o para fila sÛ conter um tipo de assunto juridico compara NSZ com NQ3 

		Begin TransAction

			if RecLock('NQ3', .T.)
				NQ3->NQ3_CAJURI := cCajur
				NQ3->NQ3_CUSER  := cUser
				NQ3->NQ3_SECAO  := cThread
				NQ3->NQ3_FILORI := cFilBrw
				MsUnlock()

				If ExistBlock("J162LstG") // novo PE Flavio.
					ExecBlock('J162LstG',.F.,.F.,{cCajur,cUser,cThread,NQ3->(Recno())})
				EndIf

			Else
				lRet := .F.
				JurMsgErro(STR0027)
			Endif

		End TransAction
	Else
		lRet:=	.F.
	Endif

Endif
/*
If lAtFil
	AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)
EndIF
*/
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AddAllReg(cUser, cThread, oLstPesq, oLstFila, oPanel, oPanelPai)
FunÁ„o para adicionar os registros na fila de impress„o de processos
Uso Geral
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@ParamoLstPesq   ListBox da pesquisa de processo
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 30/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddAllReg(cUser, cThread, oLstPesq, oLstFila, oPanel,;
                          oPanelPai, lDes, lVinc, cOpcFila)
Local aArea     := GetArea()
Local cOpc      := IIF(!Empty(cOpcFila), SubStr(cOpcFila,1,1) , '')
Local cCajurPai := ''
Local lRet 		:= .T.
Local aTmp		:= {}
Local nI

/*Barra de Progresso */
ProcRegua(Len(oLstPesq:aCols))


If cOpc == '1'

  For nI := 1 To Len(oLstPesq:aCols)
    cCajurPai := JurCodPai(JA162Assjur(oLstPesq,,nI))
    
    If !AddReg(JA162Assjur(oLstPesq,,nI), cUser, cThread, oLstFila, oPanel, oPanelPai, JA162Assjur(oLstPesq, "NSZ_FILIAL",nI),JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI))
    	Exit
    EndIf
    
    AddRegDes(cCajurPai, cUser, cThread, oLstFila, oPanel, oPanelPai, lDes,JA162Assjur(oLstPesq, "NSZ_FILIAL",nI),JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI) )
    
    IncProc(I18N(STR0158,{AllTrim(str(nI)),Alltrim(str(Len(oLstPesq:aCols)))} )) // "Aguarde..."
    
  Next nI

Elseif cOpc == '2'

  For nI := 1 To Len(oLstPesq:aCols)
    AddRegVinc(JA162Assjur(oLstPesq,,nI), cUser, cThread, oLstFila, oPanel, oPanelPai, lVinc, JA162Assjur(oLstPesq, "NSZ_FILIAL",nI),JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI))
    
    /* Barra de progresso    */
    IncProc(I18N(STR0158,{AllTrim(str(nI)),Alltrim(str(Len(oLstPesq:aCols)))} )) // "Aguarde..." 
  Next nI

Elseif cOpc == '3'

	For nI := 1 To Len(oLstPesq:aCols)
		cCajurPai := JurCodPai(JA162Assjur(oLstPesq,,nI))
		
		If !AddReg(JA162Assjur(oLstPesq,,nI), cUser, cThread, oLstFila, oPanel, oPanelPai, JA162Assjur(oLstPesq, "NSZ_FILIAL",nI),JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI))
			Exit
		EndIf
		
		AddRegDes(cCajurPai, cUser, cThread, oLstFila, oPanel, oPanelPai, lDes, JA162Assjur(oLstPesq, "NSZ_FILIAL",nI),JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI))
		AddRegVinc(JA162Assjur(oLstPesq,,nI), cUser, cThread, oLstFila, oPanel, oPanelPai, lVinc, JA162Assjur(oLstPesq, "NSZ_FILIAL",nI),JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI))
		
		/*Barra de Progresso */
		IncProc(I18N(STR0158,{AllTrim(str(nI)),Alltrim(str(Len(oLstPesq:aCols)))} )) // "Aguarde..." 		
	Next nI

Else

  NQ3->(DBSetOrder(1))
  NQ3->(dbGoTop())
	
	If J162VlTsFila(oLstPesq) // Validacao para os tipos de Assuntos JurÌdicos
		For nI := 1 To Len(oLstPesq:aCols)
	  
	  	If !AddReg( JA162Assjur(oLstPesq,,nI), cUser, cThread, oLstFila, oPanel, oPanelPai, JA162Assjur(oLstPesq, "NSZ_FILIAL",nI) , JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI) )
	    	Exit
	    EndIf
	    
	    /*Barra de Progresso*/
	    IncProc(I18N(STR0158,{AllTrim(str(nI)),Alltrim(str(Len(oLstPesq:aCols)))} )) // "Aguarde..."    
	  Next nI
	Endif  
  
Endif

AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)

RestArea(aArea)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} ParamRelat(oLstPesq)
FunÁ„o para informar os parametros do relatÛrio de processo
Uso Geral
@Param	oLstPesq	Objeto com o grid da pesquisa
@Param	oLstFila  Objeto da Fila de Impress„o
@Param	cUser     CÛdigo do usu·rio
@Param	cThread   CÛdigo da Thread
@Param	oPanel    Panel de Fila de Impress„o
@Param	oPanelPai Panel Principal da tela de pesquisa
@Return Nil
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ParamRelat( oLstPesq, oLstFila, cUser, cThread, oPanel, oPanelPai, oCmbConfig)             
Local oAndCli, oQtdAnd, oAndUlt, oIntDat, oQtd, oData1, oData2, oCombo1, oCfgRelat, oChkPag, oChkGar, oChkDoc
Local nI       := 1
Local bAction  := {||}
Local aAreaNSZ := NSZ->( GetArea() )
Local aArea    := GetArea()
//È preciso trabalhar com o assunto jurÌdico pai e n„o o filho.
Local cTaJuri  := J162PaiAJur(JurGetDados('NSZ', 1, GetListaImp(oLstFila,"NQ3_FILORI") + GetListaImp(oLstFila),"NSZ_TIPOAS"))
Local lAnoMes  := (SuperGetMV('MV_JVLHIST',, '2') == '1')
Local cValAnoMes := ""

	DEFINE DIALOG oDlg TITLE STR0043 FROM 180,180 TO 410,675 PIXEL //"Par‚metros do RelatÛrios"

		aItemsCb  := aLstCbox(cUser, cThread, GetListaImp(oLstFila),oLstFila)
		lCheck    := .T.
		lChkDesd  := .F.
		lChkVinc  := .F.
		lChkPag   := .T.
		lChkGar   := .T.
		lChkDoc   := .F.
		aItems    := {STR0136, STR0137}          //{'N„o', 'Sim'}
		aItemsCl  := {STR0135, STR0136, STR0137} //{'Todos', 'N„o', 'Sim'}

		If Existblock("JA162AndCli")
			nI := ExecBlock("JA162AndCli",.F.,.F.)
		EndIf

		cCbAndCli  := aItemsCl[nI]
		cCbAndUlt  := aItemsCl[1]
		cCbVlrHist := aItems[1]
		cCBIntDat  := aItems[1]     
		cCfgRelat  := aItemsCb[1]
		cTGetQtd   := "   "                                  

		//Estes Campos serao padrao para todos os relatorios

		If cTaJuri $ "011/008" //Marcas e Patentes //Societario
			oCfgRelat := TSay():New(03,010,{||STR0044},oDlg,,,,,,.T.,,,100,10) // "Config. RelatÛrio"  		
			oCombo1   := TJurCmbBox():New(10,10,145,20,oDlg,aItemsCb,{||})
    	oChkPag   := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lChkPag := u, lChkPag)},22,10,STR0046,100,10,,,,,,,,.T.,,,)   //"Imprimir n∫ de P·gina" 

			bAction := {|| oDlg:SetFocus(), ;
											Iif( ConcValida( oCombo1, cTaJuri, .F. ),;
												CallRelGen(oCombo1:cValor, lChkPag, cUser, cThread, oLstFila, oPanel, oPanelPai, cTaJuri, .F. ),),;
												oDlg:End()}
		Else
			oCfgRelat := TSay():New(03,010,{||STR0044},oDlg,,,,,,.T.,,,100,10)   //"Config. RelatÛrio" 		
			oCombo1   := TJurCmbBox():New(010,010,100,10,oDlg,aItemsCb,{|| J162WhenCp(oCombo1:cValor, @oChkPag, @oChkAnd, @oChkGar, @oCbAndCli, @oCbAndUlt, @oCBIntDat, @lChkPag, @lCheck, @lChkGar, @cCbAndCli, @cCbAndUlt, @oTGetQtd, @cCBIntDat, @oTGetDt1, @oTGetDt2, @oChkDoc, @lChkDoc)})    	      

			oChkPag   := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lChkPag := u, lChkPag)},22,10,STR0046,100,10,,,,,,,,.T.,,,) // "Imprimir n∫ de P·gina"
			oChkAnd   := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lCheck := u, lCheck)},22,90,STR0045,100,10,,,,,,,,.T.,,,)   // "Imprimir Andamentos"
			oChkGar   := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lChkGar := u, lChkGar)},22,170,STR0064,100,10,,,,,,,,.T.,,,)// "Imprime Garantias?"
			oChkDoc   := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lChkDoc := u, lChkDoc)},10,170,STR0140,100,10,,,,,,,,.T.,,,)// "Imprimir Documentos"

			oAndCli   := TSay():New(033,010,{||STR0048},oDlg,,,,,,.T.,,,100,10) //"Apenas Andamento p/ Cliente"
			oCbAndCli := TComboBox():New(42,10,{|u|if(PCount()>0,cCbAndCli:=u,cCbAndCli)},aItemsCl,70,20,oDlg,,{||},,,,.T.,,,,,,,,,'cCbAndCli')
			
			SX2->( dbSetOrder( 1 ) ) //X2_CHAVE
			If SX2->( dbSeek( 'NYZ' ) )
				oVlrHist   := TSay():New(033,090,{||STR0151},oDlg,,,,,,.T.,,,100,10) //"Valores HistÛricos"
				oCbVlrHist := TComboBox():New(42,090,{|u|if(PCount()>0,cCbVlrHist:=u,cCbVlrHist)},aItems,70,20,oDlg,,{||},,,,.T.,,,,{||lAnoMes},,,,,'cCbVlrHist')

				oTGetAnomes := TJurPnlCampo():New(033,170,70,20,oDlg,STR0150,"NYZ_ANOMES",{|| },{|| },) //"Ano-MÍs AtualizaÁ„o:"
				oTGetAnomes:oCampo:bWhen := {|| lAnoMes .And. cCbVlrHist == STR0137 }//'Sim'
				oTGetAnomes:SetChange( {|| cValAnoMes := oTGetAnomes:Valor, .T. } )

			Else
				cCbVlrHist := STR0136
				cValAnoMes := ""
			EndIf

			oAndUlt   := TSay():New(55,010,{||STR0049},oDlg,,,,,,.T.,,,100,10) //"Os ˙ltimos x Andamentos"   
			oCbAndUlt := TComboBox():New(64,010,{|u|if(PCount()>0,cCbAndUlt:=u,cCbAndUlt)},aItems,70,20,oDlg,,{||},,,,.T.,,,,,,,,,'cCbAndUlt')

			oTGetQtd := TJurPnlCampo():New(55,90,70,20,oDlg,STR0050,"NQY_COD",{|| },{|| },) //"Quantidade"
			oTGetQtd:oCampo:bWhen := {|| cCbAndUlt == STR0137 } //'Sim'

			oIntDat   := TSay():New(77,010,{||STR0051},oDlg,,,,,,.T.,,,100,10)    //"Intervalo entre Datas"
			oCBIntDat := TComboBox():New(86,010,{|u|if(PCount()>0,cCBIntDat:=u,cCBIntDat)},aItems,70,20,oDlg,,{||},,,,.T.,,,,,,,,,'cCBIntDat')  

			oTGetDt1 := TJurPnlCampo():New(77,90,70,20,oDlg,STR0052,"NSZ_DTENTR",{|| },{|| },) //"Data Inicial"
			oTGetDt1:oCampo:bWhen := {|| cCBIntDat == STR0137 } //'Sim'

			oTGetDt2 := TJurPnlCampo():New(77,170,70,20,oDlg,STR0053,"NSZ_DTENTR",{|| },{|| },)		//"Data Final"
			oTGetDt2:oCampo:bWhen := {|| cCBIntDat == STR0137 } //'Sim'
		

			bAction   := {||oDlg:SetFocus(),IIF (vldRelat(cCbAndUlt, oTGetQtd:Valor, cCBIntDat, oTGetDt1:Valor, ;
		                                              oTGetDt2:Valor, oCombo1:cValor),(SetDftValue(lCheck, cCbAndCli, cCbAndUlt,  ; 
		                                              oTGetQtd:Valor, cCBIntDat,     ;
		                                              oTGetDt1:Valor, oTGetDt2:Valor,;    
		                                              oLstFila, cUser, cThread, oPanel,; 
		                                              oPanelPai, oCombo1:cValor, oDlg,;
		                                              lChkPag, lChkGar, lChkDoc, cCbVlrHist, cValAnoMes), oDlg:End()),) }
	EndIf

	Define SButton From 102, 215 Type 2 Enable Of oDlg Action oDlg:End()
	Define SButton From 102, 170 Type 1 Enable Of oDlg Action (Eval(bAction))

	ACTIVATE DIALOG oDlg CENTERED 

	RestArea( aArea )
	NSZ->( RestArea( aAreaNSZ ) )

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} VldRelat(cCbAndUlt, cTGetQtd, cCBIntDat, dTGetDt1,
                           dTGetDt2, cCfgRelat)
FunÁ„o utilizada para validar a rotina de geraÁ„o do relatÛrio
Uso Geral.
@Param	cCbAndUlt Imprimir 'N' ultimos andamentos? S/N
@Param	cTGetQtd  Quantidade de andamentos
@Param	cCBIntDat Intervalo de datas
@Param	dTGetDt1  Data Inicial
@Param	dTGetDt2  Data Final
@Param	cCfgRelat ConfiguraÁ„o do RelatÛrio
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 22/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldRelat(cCbAndUlt, cTGetQtd, cCBIntDat, dTGetDt1,;
                         dTGetDt2, oCombo1)
Local lRet := .T.

If Empty(oCombo1)
  JurMsgErro(STR0054) //… necess·rio selecionar uma configuraÁ„o para geraÁ„o do relatÛrio
  lRet := .F.

ElseIf (cCbAndUlt == STR0137) .And. (AllTrim(cTGetQtd) == "") //'Sim'
  JurMsgErro(STR0055) //… necess·rio preencher a quantidade de andamentos
  lRet := .F.

ElseIf (cCBIntDat == STR0137) .And. (dToC(dTGetDt1) == '  /  /  ' .Or. dToC(dTGetDt2) == '  /  /  ') //'Sim'
  JurMsgErro(STR0056) //… necess·rio preenhcer os dois campos do intervalos entre datas
  lRet := .F.
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDftValue(lImpAnd, cCbAndCli, cCbAndUlt, cTGetQtd,
                              cCBIntDat, dTGetDt1, dTGetDt2, cUser,
                              cThread, oPanel, oPanelPai, cCfgRelat, oDlg, lChkPag, lChkDoc)
FunÁ„o para informar os parametros do relatÛrio de processo
Uso Geral
@Param	lImpAnd   Imprimir Andamentos? S/N
@Param	cCbAndCli Apenas andamentos para cliente? S/N
@Param	cCbAndUlt Apenas os "x" ultimos andamentos S/N
@Param	cTGetQtd  Quantidade dos "x" ultimos andamentos
@Param	cCBIntDat Intervalo de Datas? S/N
@Param	dTGetDt1  Data Inicial
@Param	dTGetDt2  Data Final
@Param  cUser     CÛdigo Usu·rio
@Param  cThread   Codigo Sess„o
@Param  oPanel    Objeto contendo o panel da fila de impress„o
@Param  oPanelPai Objeto contendo o panel da pesquisa de processo
@Param  cCfgRelat ConfiguraÁ„o do RelatÛrio
@Param  oDlg      Caixa de Dialogo de Parametros
@Param  lChkPag   Imprimir N˙mero de P·gina S/N
@Param  cCbVlrHist Imprimir Sub Valores histÛricos S/N
@Param  cAnomes   Ano-Mes referÍncia informado

@Return Nil
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetDftValue(lImpAnd, cCbAndCli, cCbAndUlt, cTGetQtd,;
                            cCBIntDat, dTGetDt1, dTGetDt2, oLstFila, cUser,;
                            cThread, oPanel, oPanelPai, cCfgRelat, oDlg, lChkPag, lChkGar, lChkDoc,;
                            cCbVlrHist, cAnoMes)

Local cImpAnd  := 'N'
Local cAndCli  := 'T'
Local cAndUlt  := 'N'
Local cQtdAnd  := '0'
Local cIntDat  := 'N'
Local cDtIni   := ''
Local cDtFim   := ''
Local lRet     := .T.
Local cImpPag  := 'N'
Local cImpGar  := 'N'
Local cRelat   := Alltrim(JurGetDados("NQY", 1, xFilial("NQY")+ SubStr(cCfgRelat,1,TAMSX3('NQY_COD')[1]), "NQY_CRPT"))
Local lDoc     := .F.
Local cImphist := 'N'

If NQR->(FieldPos('NQR_EXTENS')) > 0
	lDoc := Alltrim(JurGetDados("NQR", 1, xFilial("NQR")+ SubStr(cRelat,1,TAMSX3('NQY_CRPT')[1]), "NQR_EXTENS")) == "2"
EndIf

If lImpAnd
  cImpAnd := 'S'
Endif

If cCbAndCli == STR0137 //'Sim'
  cAndCli := 'S'
Elseif cCbAndCli == STR0136 //'N„o'
  cAndCli := 'N'
Endif

if cCbAndUlt == STR0137 //'Sim'
  cAndUlt := 'S'
Endif

if AllTrim(cTGetQtd) == ""
  cQtdAnd := '0'
else
  cQtdAnd := AllTrim(cTGetQtd)
Endif

if cCBIntDat = STR0137 //'Sim'
  cIntDat := 'S'
Endif

if cCbVlrHist = STR0137 //'Sim'
  cImphist := 'S'
Endif

if Empty(dTGetDt1)
  cDtIni := '01/01/1900'
else
  cDtIni := DtoS(dTGetDt1)
  cDtIni := SubStr(cDtIni,7,2)+'/'+SubStr(cDtIni,5,2)+'/'+SubStr(cDtIni,1,4)
Endif

if Empty(dTGetDt2) 
  cDtFim := '31/12/2050'
else
  cDtFim := DtoS(dTGetDt2)
  cDtFim := SubStr(cDtFim,7,2)+'/'+SubStr(cDtFim,5,2)+'/'+SubStr(cDtFim,1,4)
Endif

if lChkPag
  cImpPag := 'S'
endif

if lChkGar
  cImpGar := 'S'
Endif

If lRet
	If lDoc //RelatÛrio de arquivo tipo DOT
		ImpRelDot(cUser, cThread, oLstFila, oPanel, oPanelPai, cCfgRelat, cRelat, lChkDoc)
	Else
		ImpRep01(cUser, cThread, cImpAnd, cAndCli, cAndUlt, cQtdAnd, cIntDat,;
		         cDtIni, cDtFim, oLstFila, oPanel, oPanelPai, cCfgRelat, oDlg, cImpPag, cImpGar, cImphist, cAnoMes)
	EndIf           
Else
  JurMsgErro(STR0026) //"Erro ao gerar o relatÛrio"
Endif

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpRep01(cUser, cThread, cImpAnd, cAndCli, cAndUlt,
                           cAndQtd, cIntDat, cDtIni, cDtFim, oLstFila,
                           oPanel, oPanelPai, cCfgRelat, oDlg, cImpPag, cImpGar)
FunÁ„o para impress„o do relatÛrio de processo
Uso Geral
@Param cUser     CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param cImpAnd   Imprimir Andamentos S/N
@Param cAndCli   Apenas andamento para clientes S/N
@Param cAndUlt   Os ultimos N andamentos S/N
@Param cAndQtd   Qtd de andamentos
@Param cIntDat   Intervalo de Datas S/N
@Param cDtIni    Data Inicial
@Param cDtFim    Data Final
@Param oLstFila  Listbox da Fila de Impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Param cCfgRelat CÛdigo do RelatÛrio
@Param oDlg      Caixa de Dialogo
@Param cImpPag   Imprimir N˙mero de P·gina S/N
@Param cImpHist   Imprimir histÛrico de Valores S/N
@Param cAnoMes   Ano-MÍs ReferÍncia informado pelo usu·rio

@Return lRet	   Boolean
@author ClÛvis Eduardo Teixeira
@since 30/12/09
@version 1.0
/*/
//------------------------------------------------------------------
Static Function ImpRep01(cUser, cThread, cImpAnd, cAndCli, cAndUlt,;
                         cAndQtd, cIntDat, cDtIni, cDtFim, oLstFila,;
                         oPanel, oPanelPai, cCfgRelat, oDlg, cImpPag, cImpGar, cImphist, cAnoMes)
Local aArea     := GetArea()
Local cParams
Local cOptions  := "1;0;1;RelatÛrio de Processo"
Local lRet      := .T.
Local cAliasNQ9 := GetNextAlias()
Local cAliasNQK := GetNextAlias()
Local cAliasNQR := GetNextAlias()
Local cParam
Local cCfgRel   := SubStr(cCfgRelat,1,3)
Local cRelat    := ''
Local cParPE    := '' //Ponto de entrada
Local aTables   := {"SA1","NSZ","NU4","NTA","NSY","NT2","NT3","NUN","NUM","NUQ","NT9","NT4","NSU","NWB","RD0","RDO","CTO","ACY","NRL","NQO","NQ4","NQ7","NQI"}
Local cCfgJur   := ''
Local cAssJur   := JurGetDados("NSZ", 1, NQ3->NQ3_FILORI + NQ3->NQ3_CAJURI , "NSZ_TIPOAS")
Local cExtens   := ""
Local bRelat

If NQY->(FieldPos('NQY_CFGJUR')) > 0
	cCfgJur := JurGetDados("NQY", 1, xFilial("NQY") + cCfgRel, 'NQY_CFGJUR')
EndIf

cParams := cUser
cParams += ';' +cThread
cParams += ';' +cImpAnd
cParams += ';' +cAndCli
cParams += ';' +cAndUlt
cParams += ';' +cAndQtd
cParams += ';' +cIntDat
cParams += ';' +cDtIni
cParams += ';' +cDtFim
cParams += ';' +cImpPag
cParams += ';' +cImpGar

If ExistBlock('J162PAR')
	cParPE := ExecBlock('J162PAR',.F.,.F.,{cRelat,cParams,cOptions})
	If ValType(cParPE) == 'C'
		cParams += AllTrim(cParPE)
	EndIf
	If Right(cParams,1) != ';'
		cParams += ';'
	EndIf
EndIf

BeginSQL Alias cAliasNQR

  SELECT NQR_NOMRPT, NQR_EXTENS
    FROM %Table:NQR% NQR
   WHERE NQR_COD = (SELECT NQY_CRPT
                      FROM %Table:NQY% NQY
                     WHERE NQY_COD = %Exp:cCfgRel%
                       AND NQY.%notDel%)
     AND NQR.%notDel%

EndSQL
dbSelectArea(cAliasNQR)

cRelat := AllTrim((cAliasNQR)->NQR_NOMRPT)

cExtens := AllTrim((cAliasNQR)->NQR_EXTENS)

If cRelat == "JUR095" .OR. cRelat == "JURR095"
	cParams += ';' +cFilAnt
	cParams += ';' +cImphist
	cParams += ';' +cAnoMes
Endif

BeginSQL Alias cAliasNQ9

	SELECT *
  	FROM %Table:NQ9% NQ9
	 WHERE NQ9_CODRPT = (SELECT NQY_CRPT
  	                     FROM %Table:NQY% NQY
    	                  WHERE NQY_COD = %Exp:cCfgRel%
    	                    AND NQY.%notDel%
    	                    AND NQY.NQY_FILIAL = %xFilial:NQY%)
     AND NQ9.%notDel%
     AND NQ9.NQ9_FILIAL = %xFilial:NQ9%
	ORDER BY NQ9_PARAM

EndSQL
dbSelectArea(cAliasNQ9)
(cAliasNQ9)->(DbgoTop())

BeginSQL Alias cAliasNQK

  SELECT *
    FROM %Table:NQK% NQK
   WHERE NQK_CCONF = %Exp:cCfgRel%
     AND NQK.NQK_FILIAL = %xFilial:NQK%
     AND NQK.%notDel%

EndSQL
dbSelectArea(cAliasNQK)

While !(cAliasNQ9)->(EOF())

	(cAliasNQK)->(DbgoTop())
	cParam := ''

	If NQ9->(FieldPos('NQ9_CCAMPO')) > 0 .and. cCfgJur = '1'
		cParam := J162ObPar((cAliasNQ9)->NQ9_CCAMPO, cAssJur)
	EndIf

	If !(cAliasNQK)->(EOF())
		While !(cAliasNQK)->(EOF())

			If (cAliasNQ9)->NQ9_COD == (cAliasNQK)->NQK_CCAMPO

				If NQK_IMPRIM == '2'
					cParam := 'N'

				Else
					cParam := RTrim((cAliasNQK)->NQK_DISPLY)
				EndIf

			EndIf

			(cAliasNQK)->(dbSkip())
		End
	EndIf

	cParams += ';' + AllTrim(cParam)
	(cAliasNQ9)->(dbSkip())

End

cParams += ';'

(cAliasNQR)->(DbCloseArea())
(cAliasNQK)->(DbCloseArea())
(cAliasNQ9)->(DbCloseArea())

If cExtens == "3" //Verifica se o relatÛrio tem extens„o .PRW
	bRelat := &("{|cAssJur,cUser, cThread,cParams,cCfgRel| " + (cRelat) + "(cAssJur,cUser, cThread,cParams,cCfgRel)}")
	Eval(bRelat,cAssJur,cUser,cThread,cParams,cCfgRel) //Chamada do relatÛrio PRW
Else
	JCallCrys(cRelat,cParams,cOptions,.T.,.F.,,aTables)//Chamada da funÁ„o de impress„o do relatÛrio
EndIf

DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai) //Limpa Fila de Impress„o

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DelReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai)
FunÁ„o para exclus„o de um ˙nico registro da fila de impress„o
Uso Geral
@Param cCajur    CÛdigo do assunto jurÌdico
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Obejto contendo o panel da fila de impress„o
@Param oPanelPai Obejto contendo o panel da pesquisa de processo
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DelReg(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai, oCmbConfig)
Local lRet := .T.
Local cFilOri := GetListaImp(oLstFila,"NQ3_FILORI")

NQ3->(dbSetOrder(1))

	If NQ3->( dbSeek(xFilial('NQ3') + cFilOri +cCajur +cUser +cThread ))
		Reclock( 'NQ3', .F. )
		dbDelete()
		MsUnlock()

		If Deleted()
			// Excluir do Vetor
		EndIf
	EndIf

AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai)
FunÁ„o para exclus„o de todos os registros da fila de impress„o
Uso Geral
@Param cUser	   CÛdigo do usu·rio do sistema
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Obejto contendo o panel da fila de impress„o
@Param oPanelPai Obejto contendo o panel da pesquisa de processo
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai)
Local lRet := .T.

NQ3->(dbSetOrder(3))
NQ3->(dbSeek( xFilial( 'NQ3' ) + cUser + cThread ))

While !NQ3->( EOF() ) .AND. NQ3->(NQ3_FILIAL + NQ3_CUSER + AllTrim(NQ3_SECAO)) == xFilial('NQ3') + cUser + cThread
	Reclock( 'NQ3', .F. )
	dbDelete()
	MsUnlock()

	lRet := DELETED()
	If !lRet
		JurMsgErro(STR0028) //"Erro ao limpar a fila de impress„o"
		Exit
	EndIf

	NQ3->(dbSkip())
End

AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PnlFila(oPanelPai, oPanel)
FunÁ„o para controle da visualizaÁ„o do grid de fila de impress„o
Uso Geral
@Param oPanelPai Obejto contendo o panel da pesquisa de processo
@Param oPanel    Obejto contendo o panel da fila de impress„o
@author ClÛvis Eduardo Teixeira
@since 14/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PnlFila(oPanelPai, oPanel)

If ! oPanel:lVisible
  oPanel:NHEIGHT := oPanelPai:NHEIGHT-50
  oPanel:NTOP    := 0
  oPanel:NLEFT   := 0
  oPanel:NWIDTH  := 252
  oPanel:Show()
Else
  oPanel:Hide()
Endif

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaColImp(aHead, cUser, cThread)
FunÁ„o utilizada para preencher a lista.
Uso Geral.
@Param		aHead   Array com o cabeÁalho da lista.
@Param		cUser   CÛdigo do usu·rio do sistema
@Param    cThread CÛdigo da Thread
@Return		aCol	Array com o registros.
@author ClÛvis Eduardo Teixeira
@since 05/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaColImp(aHead, cUser, cThread)
Local aCol   := {}
Local aArea  := GetArea()
Local nCols  := 0
Local cLista := GetNextAlias()
Local nX     := 0
Local nQtd   := 0
//Local atmp   := {}
//Local nLenAhead
Default cUser   := '0'
Default cThread := '0'

cSQL := " SELECT NQ3_CAJURI, NQ3_CUSER, NQ3_SECAO, NQ3_FILORI " +;
        "   FROM " + RetSqlName('NQ3') + ' NQ3 '    +;
   		"  WHERE NQ3_CUSER  = "+ "'"+cUser+"'"      +;
	  	"    AND NQ3_FILIAL = '"+xFilial("NQ3")+"'" +;
	  	"    AND NQ3_SECAO  = "+ "'"+cThread+"'"    +;
		"	 AND D_E_L_E_T_ = ' ' "

	If ExistBlock("J162LstQ")   //Incluir campos na fila de impress„o - Alterar a Query.
		cSQL := ExecBlock("J162LstQ",.F.,.F.,{cSQL,cUser,cThread})
	EndIf

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

dbSelectArea(cLista)
(cLista)->(dbGoTop())

While (cLista)->(!Eof())
	aAdd(aCol,Array(LEN(aHead)+1))
	nCols++
	nQtd++

	For nX := 1 To LEN(aHead)
    aCol[nCols][nX] := (cLista)->(FieldGet(FieldPos(aHead[nX][2])))

	Next nX

	aCol[nCols][LEN(aHead)+1] := .F.
	//dbSelectArea(cLista)
	(cLista)->(dbSkip())
End

(cLista)->( dbcloseArea() )

RestArea( aArea )
//AtuCountFila(Len(aCol))
AtuCountFila(nQtd)

/*
	//<- Chama a funÁ„o static para inserir a quantidade de registros para ->
	//<- da fila de impress„o. 													 ->
	//<- ATEN«√O: Usado para o ponto de entrada da funÁ„o MENUPOPIMP 		 ->	
*/
SetNCntNQ3(nQtd)

Return aCol

//-------------------------------------------------------------------
/*/{Protheus.doc} LstHeadFila()
FunÁ„o utilizada para configurar o cabeÁalho da lista
Uso Geral.
@Return	aHead	Array com o cabeÁalho
@author ClÛvis Eduardo Teixeira
@since 05/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LstHeadFila()
Local aArea   := GetArea()
Local aHead   := {}
Local nI
Local aCampos := {"NQ3_FILORI","NQ3_CAJURI","NQ3_CUSER","NQ3_SECAO"}

dbSelectArea('SX3')
SX3->( dbSetOrder(2) )

If  ExistBlock("J162LstF")   //Incluir campos na fila de impress„o.
    aCampos := ExecBlock("J162LstF",.F.,.F.,{aCampos})
EndIf
  
For nI := 1 To Len(aCampos)
    SX3->( DbSeek(aCampos[nI]) )
	
    If  X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL
        aAdd(aHead, {aCampos[nI], JA160X3Des(aCampos[nI]), "NQ3","NQ3001", Nil, "NQ3", "NQ3001", aCampos[nI], .T.} )
    EndIf
Next nI

RestArea(aArea)

Return aHead

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuPopImp(oObj, nRow, nCol, oLstPesq, oLstFila,
                             oPanel, oPanelPai, cUser, cThread, cCajur)
FunÁ„o utilizada para configurar o cabeÁalho da lista
Uso Geral.
@Param oObj      Nome do Objeto
@Param nRow      Numero da linha
@Param nCol      Numero da coluna
@Param oLstPesq  ListBox da pesquisa de Processo
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Param cUser     CÛdigo do Usu·rio
@Param cThread   CÛdigo da Thread
@Param cCajur    CÛdigo do assunto jurÌdico
@Return	Nil
@author ClÛvis Eduardo Teixeira
@since 05/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuPopImp(oObj, nRow, nCol, oLstPesq, oLstFila, oPanel,;
oPanelPai, cUser, cThread, cCajur, oCmbConfig)
Local oMenu
Local oMenuItem	:= {}
Local nCountFila	:= 0 


MENU oMenu POPUP of oObj

	aAdd(oMenuItem, MenuAddItem(STR0031,,,.T.,,,'PGPREV_MDI.PNG',oMenu,{||DelReg(cCajur, cUser, cThread,oLstFila, oPanel, oPanelPai, oCmbConfig)},,,,, {||.T.} )) //"Excluir o processo da fila de impress„o"
	aAdd(oMenuItem, MenuAddItem(STR0032,,,.T.,,,'TOP_MDI.PNG',oMenu,{||DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai, oCmbConfig)},,,,, {||.T.} )) //"Excluir todos os processos da fila de impress„o"
	If JA162AcRst('13')
		aAdd(oMenuItem, MenuAddItem(STR0033,,,.T.,,,'IMPRESSAO.PNG', oMenu,{|| IIf(ApMsgYesNo(STR0065), (ParamRelat(oLstPesq, oLstFila, cUser, cThread, oPanel, oPanelPai, oCmbConfig)), )},,,,, {||.T.} )) //"Imprimir processos da fila de impress„o"
	EndIf

	If JA162AcRst('15') .and. "MATRIZ" $ cGrpRest
		aAdd(oMenuItem, MenuAddItem(STR0075,,,.T.,,,'IMPRESSAO.PNG', oMenu,{||(J162PConc(oLstPesq, oLstFila, cUser, cThread, oPanel, oPanelPai, oCmbConfig))},,,,, {||.T.} )) //"Imprimir Concessıes da Fila de Impress„o"
	EndIf

	If JA162AcRst('12')
		aAdd(oMenuItem, MenuAddItem(STR0025,,,.T.,,,'SDUFIELDS.PNG', oMenu,{|| IIf(ApMsgYesNo(STR0065), (JURA108(oLstFila),DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai, oCmbConfig)), )},,,,, {||.T.} )) //"ExportaÁ„o Personalizada"
	EndIf
	
	nCountFila	:= GetNCntNQ3()	// FunÁ„o static 
	
   //alterado PE - adicionou parametros no PE : oLstFila, cThread, oPanel, oPanelPai
	If (Existblock( 'JA162MENUP' ))
		ExecBlock( 'JA162MENUP', .F., .F., {oMenu, oMenuItem, nCountFila, cUser, oLstFila, cThread, oPanel, oPanelPai} )
	EndIf 

ENDMENU

If (GetRemoteType() == 5)//SmartClient HTML
	Activate POPUP oMenu AT nRow+1000, nCol+300
Else
	Activate POPUP oMenu AT nRow, nCol+10
EndIf

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} GetListaImp(oLstPesq, cCampo)
FunÁ„o utilizada para pegar o cÛdigo(NQ3_CAJURI_COD) do registro.
Uso Geral.
@param		oLstFila	Lista de registros na fila de impress„o
@param		cCampo		Nome do campo a ser pesquisado
@param		nLinha		N˙mero da linha
@Return 	CÛdigo do registro
@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetListaImp(oLstFila, cCampo, nLinha)
Local nPosCol 	:= 0
Local cRetorno	:= ""
Default cCampo 	:= "NQ3_CAJURI"
Default nLinha	:= oLstFila:NAT

If Len(oLstFila:aCols) > 0 

	nPosCol := aScan(oLstFila:aHeader,{ |z| Alltrim(z[2]) == cCampo })
	
	If nPosCol > 0                                                                                                                      
	
		cRetorno := oLstFila:aCols[nLinha][nPosCol]
	
	Endif 	

Endif
Return IIF( LEN(oLstFila:aCols)>0, cRetorno, "")

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)
FunÁ„o utilizada para atualizar a fila de impress„o
Uso Geral.
@param oLstFila	Lista da fila de impress„o
@Param cUser	   Objeto de criaÁ„o do menu
@Param cThread   PosiÁ„o da linha do Grid
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Return Nil
@author ClÛvis Eduardo Teixeira
@since 06/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuFilaImp(oLstFila, cUser, cThread, oPanel, oPanelPai)

oLstFila:SetArray(ListaColImp(oLstFila:aHeader, cUser, cThread))
oLstFila:Refresh()

if LEN(oLstFila:ACOLS) == 0
 	oLstFila:Disable()
Else
 	oLstFila:Enable()
Endif

If !oPanel:lVisible
  oPanel:NHEIGHT := oPanelPai:NHEIGHT-50
  oPanel:NTOP    := 0
  oPanel:NLEFT   := 0
  oPanel:NWIDTH  := 252
  oPanel:Show()
Endif

oLstFila:goTop()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCountFila(nQtd)
FunÁ„o utilizada para informar a quantidade de registros a pesquisa
retornou.
Uso Geral.

@Param	nQtd	Quantidade de resistros.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCountFila(nQtdFila)
  oCountFila:cCaption := ' '+STR0035+' '+Alltrim(Str(nQtdFila)) //"Quantidade de Registros na Fila:"
  oCountFila:Refresh()
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} aLstCbox(cUser, cThread, cCajur, oLstFila )
FunÁ„o utilizada para criar a lista de configuraÁıes do relatÛrio
Uso Geral.
@Return 	Array com a lista de configuraÁıes
@author ClÛvis Eduardo Teixeira
@since 18/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function aLstCbox(cUser, cThread, cCajur, oLstFila)
Local aRet      := {""}
Local aArea     := GetArea()
Local cTipoAs   := JurGetDados('NSZ',1,GetListaImp(oLstFila,"NQ3_FILORI") + cCajur,'NSZ_TIPOAS')
Local cSQL  	  := ''
Local cAliasQry := GetNextAlias()


	cSQL:= "SELECT NQY_COD ||' = '|| NQY_DESC NQY_DESC "
	cSQL+= " FROM " + RetSqlName('NVL')+" NVL, " + RetSqlName('NQY')+ " NQY"
	cSQL+=	" WHERE NQY_COD = NVL_CODCON AND "
	cSQL+=	" NVL_CTIPOA = '" + cTipoAs +"' AND "
	cSQL+=	" NVL.NVL_FILIAL = '" + xFilial('NVL')+"' AND"
	cSQL+=	" NQY.NQY_FILIAL = '" + xFilial('NQY')+"' AND"
	cSQL+=	" NVL.D_E_L_E_T_ = ' ' AND NQY.D_E_L_E_T_ = ' '"

	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasQry, .T., .F.)

	dbSelectArea(cAliasQry)
	(cAliasQry)->(DbgoTop())

	While !(cAliasQry)->(EOF())
  	aAdd(aRet, (cAliasQry)->NQY_DESC)
	  (cAliasQry)->(dbSkip())
  End

(cAliasQry)->(DbCloseArea())

RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuBtnsFila(cCfgFila, oChkDes, oChkVinc)
FunÁ„o utilizada para controlar os botıes checks da fila de impress„o
Uso Geral.
@Return NIL
@Param cCfgFila Campo de caracater com a opÁ„o selecionado no combo
@Param oChkDes  Objeto de controle para validaÁ„o de desdobramento ativos
@Param oChkVinc Objeto de controle para validaÁ„o de vinculados ativos
@author ClÛvis Eduardo Teixeira
@since 04/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuBtnsFila(cCfgFila, oChkDes, oChkVinc)
Local cOpc := IIF(!Empty(cCfgFila), SubStr(cCfgFila,1,1),)

If Empty(cOpc)
	oChkVinc:lActive := .F.
	oChkDes:lActive := .F.
	
	oChkDes:Disable()
	oChkVinc:Disable()
	
	oChkVinc:CtrlRefresh ()
	oChkDes:CtrlRefresh ()
	
Elseif cOpc == '1'
  oChkDes:Enable()
  oChkVinc:lActive := .F.
  oChkVinc:Disable()
  
  oChkVinc:CtrlRefresh ()

Elseif cOpc == '2'
	oChkDes:Disable()
	oChkDes:lActive := .F.
	oChkVinc:Enable()
	
	oChkDes:CtrlRefresh ()

Elseif cOpc == '3'
	oChkDes:Enable()
	oChkVinc:Enable()
Endif

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162Cod(oLstPesq, cCmpCajuri, cCmpFilial)
FunÁ„o para retornar array com cÛdigos dos processos retornados na
pesquisa

@Return aCodigos   Array com cÛdigos e filiais
@Param  oLstPesq   Grid de Pesquisa

@author AndrÈ Spirigoni Pinto
@since 05/09/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA162Cod(oLstPesq, cCmpCajuri, cCmpFilial)
Local nI
Local aCodigos := {}

Default cCmpCajuri := "NSZ_COD"
Default cCmpFilial := "NSZ_FILIAL"

If oLstPesq <> NIL
	For nI:= 1 to Len(oLstPesq:aCols)
		aAdd(aCodigos,{JA162Assjur(oLstPesq,cCmpCajuri,nI),JA162Assjur(oLstPesq,cCmpFilial,nI)})		
	Next
EndIf

Return aCodigos

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162GEmpr(cCodPai)
FunÁ„o utilizada para retornar os grupos de empresa relacionados ao grupo
informado.
Uso Geral

@Param	cCodPai	Codigo do grupo pai.
@Return String	Contem todos os codigos de grupos relacionado.

@author Juliana Iwayama Velho
@since 17/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA162GEmpr(cCodPai)
Local aArea := GetArea()
Local aCods := {}

NST->(DBSetOrder(3))
NST->(dbGoTop())

While !NST->(EOF())
  aAdd(aCods, {NST->NST_COD, NST->NST_CEMPM})
  NST->(dbSkip())
End

NST->(dbCloseArea())

aSort(aCods, , , {|x,y| x[2] < y[2]})

RestArea(aArea)

Return "("+GetRelaGrupos(aCods, cCodPai)+")"

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162Menu
Menu de operaÁıes
Uso Geral.
@param      nOper   	CÛdigo da operaÁ„o do Protheus
@param		oLstPesq	Lista de registros
@Param		aObj		Array que contem todos os campo de filtro.
@Param  	oCmbConfig	Combo que contÈm as configuraÁıes de Layout.
@author Juliana Iwayama Velho
@since 29/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA162Menu(nOpc,oLstPesq,aObj,oCmbConfig)
Local lRet      := .T.
Local lAcessa   := .F. 
Local aEnvBkp   := {} 
Local cRotina   := ""
Local lMenuBrow := ExistBlock("J162MEN")
Local cCod
Local lFilial   := FWModeAccess("NSZ",1) == "E" .And. FWModeAccess("NSZ",2) == "E" .And. FWModeAccess("NSZ",3) == "E"

Default nOpc    := 3
Default aObj    := {}

// Na inclusao apresenta a tela para selecao de filial (apenas se as tabelas estiverem no modo exclusivo). 	
If lFilial
	If nOpc == 3  
		aEnvBkp := JURSM0FIL("NSZ",Nil,.T.)
	Else 
		If GetTPPesq() == "2"
			aEnvBkp := JURSM0FIL("NTA",Nil,.F.,JA162Assjur(oLstPesq,"NTA_FILIAL"))
		ElseIf GetTPPesq() == "4"
			aEnvBkp := JURSM0FIL("NT4",Nil,.F.,JA162Assjur(oLstPesq,"NT4_FILIAL"))			
		ElseIf GetTPPesq() == "3"
			aEnvBkp := JURSM0FIL("NT2",Nil,.F.,JA162Assjur(oLstPesq,"NT2_FILIAL"))		
		Else
			aEnvBkp := JURSM0FIL("NSZ",Nil,.F.,JA162Assjur(oLstPesq,"NSZ_FILIAL"))		
		EndIf	
	Endif
	
	lAcessa := JURVLDEDIT ( nOpc, IIf (nOpc == 3,aEnvBkp[1],JA162Assjur(oLstPesq,"NSZ_FILIAL") ),aEnvBkp )
	
	If !lAcessa 
		// N„o permite o acesso 
		JurMsgErro(STR0142 ,'JURA162')//"Usu·rio n„o possui acesso para editar M˙ltiplas Filiais"                                                                                                                                                                                                                                                                                                                                                                                                                                                           
		
		//Restaura a Filial Corrente
		If Len(aEnvBkp) > 0   
			JURRESTFIL( aEnvBkp )
		Endif 	
		
		Return .T. 
	Endif

Endif //Fim valida NSZ Exclusiva. 		

If GetTPPesq() == "1"
	cRotina := "JURA095"
	cCod := JA162Assjur(oLstPesq)
ElseIf GetTPPesq() == "2"
	cRotina := "JURA106"
	cCod := JA162Assjur(oLstPesq,"NTA_COD")	
ElseIf GetTPPesq() == "4"
	cRotina := "JURA100"
	cCod := JA162Assjur(oLstPesq,"NT4_COD")
ElseIf GetTPPesq() == "3"
	cRotina := "JURA098"			
	cCod := JA162Assjur(oLstPesq,"NT2_COD")
EndIf

If nOpc <> 3 .And. lPesquisou 
	Do While lRet
		lRet:= JurProc(cCod,nOpc,aObj,oLstPesq,oCmbConfig,cRotina)
		If lRet .And. lMenuBrow .And. GetTPPesq() == "2"
			lRet:=ExecBlock("J162MEN", .F., .F. )
		ElseIf lRet .And. nOpc==3 .And. oCmbConfig <> Nil
			lRet:=JurProc(cCod,nOpc,aObj,oLstPesq,oCmbConfig,cRotina)
		Else
			lRet:=.F.
		Endif
	End
Else
	Do While lRet
		lRet:= JurProc(,nOpc,aObj,oLstPesq,oCmbConfig,cRotina)
		If lRet .And. lMenuBrow .And. GetTPPesq() == "2"
			lRet:=ExecBlock("J162MEN", .F., .F. )
		Else
			lRet:=.F.
		Endif
	End
EndIf

If Len(aEnvBkp) > 0   
	JURRESTFIL( aEnvBkp )
Endif 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162RstUs
Verifica as restriÁıes do usu·rio e pesquisa utilizada
@Return aRest	 	Array com as restriÁıes

@Param	oCmbConfig	Combo que contÈm as configuraÁıes de Layout.

@author Juliana Iwayama Velho
@since 22/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162RstUs()
Local aRest    := {}
Local aArea    := GetArea()
Local aAreaNWO := NWO->( GetArea() )
Local aAreaNY2 := Nil
Local aAreaNVK := NVK->( GetArea() )
Local aAreaSA1 := SA1->( GetArea() )
Local cCodPart := __CUSERID
Local cGrpRest := JurGrpRest()
Local cPesq    := JGetCPesq()//J162GetPesq()

Default lNY2InDic:= FWAliasInDic("NY2")

If lNY2InDic
	aAreaNY2 := NY2->( GetArea() )
EndIf

If !Empty(cGrpRest) .And. !Empty(cPesq)
	If 'CLIENTES' $ cGrpRest

		NVK->(DBSetOrder(2))
		NVK->(dbGoTop())
		If NVK->(DBSeek(xFILIAL('NVK') + cCodPart))
			Do While !NVK->(EOF()) .And. NVK->NVK_CUSER == cCodPart
				If AllTrim(NVK->NVK_CPESQ) == cPesq
					// Verifica Clientes
					NWO->(DBSetOrder(1))
					NWO->(dbGoTop())
					If NWO->(DBSeek(xFILIAL('NVK') + NVK->NVK_COD))
						Do While !NWO->(EOF()) .And. NWO->NWO_CCONF == NVK->NVK_COD
							aAdd(aRest, {NVK->NVK_COD,NWO->NWO_CCLIEN,NWO->NWO_CLOJA} )
							NWO->(dbSkip())
						EndDo
					Endif
						If lNY2InDic
							// Verifica Grupo de Clientes
							NY2->(DBSetOrder(1))
							NY2->(dbGoTop())
							If NY2->(DBSeek(xFILIAL('NY2') + NVK->NVK_COD))
								While !NY2->(EOF()) .And. NY2->NY2_CCONF == NVK->NVK_COD
									SA1->(DBSetOrder(6))
									If SA1->(DBSeek(xFILIAL('SA1') + NY2->NY2_CGRUP))
										Do While !SA1->(EOF()) .And. SA1->A1_GRPVEN == NY2->NY2_CGRUP
											aAdd(aRest, {NVK->NVK_COD, SA1->A1_COD,SA1->A1_LOJA} )
											SA1->(dbSkip())
										EndDo
									EndIf
									NY2->(dbSkip())
								EndDo
							EndIf
						EndIf
				EndIf
				NVK->(dbSkip())
			EndDo
		EndIf
	ElseIf 'CORRESPONDENTES' $ cGrpRest
		NVK->(DBSetOrder(2))
		NVK->(dbGoTop())
		If NVK->(DBSeek(xFILIAL('NVK') + cCodPart))
			Do While !NVK->(EOF()) .And. NVK->NVK_CUSER == cCodPart
				If AllTrim(NVK->NVK_CPESQ) == cPesq
					If !Empty(NVK->NVK_CCORR) .AND. !Empty(NVK->NVK_CLOJA)
						aAdd(aRest, {NVK->NVK_COD,NVK->NVK_CCORR,NVK->NVK_CLOJA} )
					EndIf
				EndIf
				NVK->(dbSkip())
			EndDo
		EndIf
	EndIf
EndIf

RestArea(aAreaNWO)
RestArea(aAreaNVK)
RestArea(aAreaSA1)
If lNY2InDic
	RestArea(aAreaNY2)
EndIf
RestArea(aArea)

Return aRest



//-------------------------------------------------------------------
/*/{Protheus.doc} JA162SQLRt
Verifica as restriÁıes do usu·rio e retorna o comando em SQL
@Return cSQLFim	 	Comando SQL com as restriÁıes

@Param	aRestricao	Array de restriÁıes
@Param	cCliente	Campo de cliente para restringir
@Param	cLoja  		Campo de loja do cliente para restringir
@Param	cCorresp	Campo de correspondente para restringir
@Param	cLojaCor  	Campo de loja do correspondente para restringir

@author Juliana Iwayama Velho
@since 26/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162SQLRt(aRestricao,cCliente,cLoja,cCorresp,cLojaCor, cpCorresp, cpLojaCor)
Local cSQL    := ""
Local cSQLFim := ""
Local nPos    := 0
Local nI      := 0
Local cExists := ''
Local cWhere  := ''

Default cCliente := 'NSZ_CCLIEN'
Default cLoja    := 'NSZ_LCLIEN'
Default cCorresp := 'NUQ_CCORRE'
Default cLojaCor := 'NUQ_LCORRE'
Default cpCorresp := 'NSZ_CCORRE'
Default cpLojaCor := 'NSZ_LCORRE'


If !Empty(aRestricao)
	cSQL :=""
	For nI := 1 to LEN(aRestricao)
		If 'CLIENTES' $ cGrpRest
			cSQL += " ( "+cCliente+" = '"+aRestricao[nI][2]+"' AND "+cLoja+" = '"+aRestricao[nI][3]+"' ) OR "
		ElseIf 'CORRESPONDENTES' $ cGrpRest
			If (SuperGetMV('MV_JINSATU',, '2') == '1')
				cWhere  := " AND " +cCorresp+" = '"+aRestricao[nI][2]+"' AND "+cLojaCor+" = '"+aRestricao[nI][3]+"' "
				cExists := GetEXISTS(RetSqlName("NUQ"),cWhere)
				cSQL	 += SubStr(cExists,5)+" OR "
			Else
				cSQL += " ("+cCorresp+" = '"+aRestricao[nI][2]+"' AND "+cLojaCor+" = '"+aRestricao[nI][3]+"' ) OR "
			Endif		
			cSQL	 += " ("+cpCorresp+" = '"+aRestricao[nI][2]+"' AND "+cpLojaCor+" = '"+aRestricao[nI][3]+"' ) OR " //n„o retirar a instruÁ„o OR para que o conteudo da cSQLFim fique correta
		EndIf
	Next

EndIf

nPos   := Len(AllTrim(cSQL))
cSQLFim:= SUBSTRING(cSQL,1,nPos-1)
/*nPos   := Len(cSQL)
cSQLFim:= SUBSTRING(cSQL,1,nPos-4)*/

Return cSQLFim

//-------------------------------------------------------------------
/*/{Protheus.doc} JU162VldFila(cCajur, cUser, cThread, oLstFila, oPanel, oPanelPai)
FunÁ„o para adicionar os registros na fila de impress„o de processos
Uso Geral
@ParamcCajur     CÛdigo do Assunto JurÌdico
@Param cUser	   CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  ListBox da fila de impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Return lRet
@author ClÛvis Eduardo Teixeira
@since 30/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JU162VldFila(cTipoAs, cTipoFi)
Local lRet := .T.

if !Empty(cTipoFi)
	if cTipoAs <> cTipoFi
		JurMsgErro(STR0063) //'N„o È possivel incluir processos de assunto juridicos diferentes na fila de impress„o.'
		lRet := .F.
	Endif
Endif
  
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162AcRst
Indica se a rotina ficar· disponÌvel ou n„o a partir de configuraÁ„o
na restriÁ„o

@Return lRet	 	.T./.F. As informaÁıes s„o v·lidas ou n„o

@param  cRotina		CÛdigo da rotina
					01 - Incidentes
					02 - Vinculados
					03 - Anexos
					04 - Andamentos
					05 - Follow-ups
					06 - Valores
					07 - Garantias
					08 - Despesas
					09 - Contrato Correspondente
					10 - Contrato Faturamento
					11 - HistÛrico
					12 - ExportaÁ„o Personalizada
					13 - RelatÛrio
@param  nOpc		N˙mero da operaÁ„o
					2 - Visualizar
					3 - Incluir
					4 - Alterar
					5 - Excluir

@author Juliana Iwayama Velho
@since 02/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162AcRst(cRotina, nOpc)
Local lRet     := .T.
Local cGrpRest
Local cCodPart
Local cPesq    := ""
Local cParam 	 := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))
Local aArea
Local aAreaNVK
Local aAreaNWP

Default nOpc := 2

If IsPlugin()
	If cRotina == '03'
		If cParam == '1'
			Return .F.
		EndIf
	EndIf
EndIf

If oApp:lMdi .And. IsInCallStack("GETMENUDEF")
	Return .F.
Else
	If IsInCallStack("JURA162")
	  //If Len(oCmbConfig:aItems) > 1
	   // cPesq := oCmbConfig:aItems[1]
	  //Else
			cPesq := IIF(oCmbConfig <> NIL,oCmbConfig:cValor,"")
		//Endif
	Else
		Return lRet
	EndIf
EndIf

aArea 	 := GetArea()
aAreaNVK := NVK->( GetArea() )
aAreaNWP := NWP->( GetArea() )

cGrpRest := JurGrpRest()
cCodPart := __CUSERID

If !Empty(cGrpRest) .And. !Empty(cPesq)
	NVK->(DBSetOrder(2))
	NVK->(dbGoTop())
	NVK->(DBSeek(xFILIAL("NVK") + cCodPart))
	While !NVK->(EOF()) .And. NVK->NVK_CUSER == cCodPart
		If AllTrim(NVK->NVK_CPESQ) == J162GetPesq()
			NWP->(DBSetOrder(1))
			NWP->(dbGoTop())
			If NWP->(DBSeek(xFILIAL("NVK") + NVK->NVK_COD))
				While !NWP->(EOF()) .And. NWP->NWP_CCONF == NVK->NVK_COD
					If NWP->NWP_CROT == cRotina
						Do case
							Case nOpc == 2
								lRet := NWP->NWP_CVISU  == '1'
								Exit
							Case nOpc == 3
								lRet := NWP->NWP_CINCLU == '1'
								Exit
							Case nOpc == 4
								lRet := NWP->NWP_CALTER == '1'
								Exit
							Case nOpc == 5
								lRet := NWP->NWP_CEXCLU == '1'
								Exit
						End Case
					Else
						lRet := .F.
					EndIf
				NWP->(dbSkip())
				EndDo
			Else
				lRet := .F.
			EndIf
		EndIf
		NVK->(dbSkip())
	EndDo
EndIf

RestArea(aAreaNVK)
RestArea(aAreaNWP)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162ScrAr
Verifica a quantidade de campos e linhas para montagem do tamanho da
barra de rolagem

@Param		oPnl		Objeto tela.
@Param		oCmbConfig	Combo que contÈm as configuraÁıes de Layout.

@author Juliana Iwayama Velho
@since 12/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162ScrAr(oPnl,oCmbConfig)
Local oParent  := oPnl:oParent
Local nTam     := 0
Local nItem    := 0
Local aDados   := {}
Local aPos     := {}
Local aPosTela := {}
Local nI       := 0

nItem := oCmbConfig:GetnAt()

if LEN(oCmbConfig:aItems) > 0 .And. nItem > 0
	aDados := GetCposNVH()

	For nI := 1 to LEN(aDados)
		aPOS := PosTela(@aPosTela,nI)
	Next

	If Len(aPosTela) > 0
		nTam := Len(aPosTela) * 25
	EndIf

	aPosTela := {}
	aPos     := {}

EndIf

oParent:ReadClientCoors(.T.,.T.)
oPnl:FreeChildren()
If nTam * 2 < oParent:nHeight
	oPnl:nHeight := oParent:nHeight
Else
	oPnl:nHeight := nTam * 2
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162BCorr
Verifica se a opÁ„o correÁ„o de valores pode ser executada. Verifica
restriÁıes de acessos.

@author Jorge Luis Branco Martins Junior
@since 06/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162BCorr(oLstPesq,aTables, nOp, lRecalculo)
Local aAux	:= {}
Default aTables := JURRELASX9('NSZ', .F.)
Default lRecalculo := .F.

If Len(aTables) == 0
	aTables := JURRELASX9('NSZ', .F.)
EndIf

If nOp == 1 // Processos
	If Empty(oLstPesq:aCols)
		JurMsgErro(STR0037,'JURA162') //"… necess·rio realizar a pesquisa dos registros a serem corrigidos"
	Else
		If ('MATRIZ' $ cGrpRest .And. JA162AcRst('16', 2)) .Or. Empty(cGrpRest)
			aAux := JA162Cod(oLstPesq)
			JURA002( aAux,aTables,.T.,,,,lRecalculo)
	  Else
	  	JurMsgErro(STR0066,'JURA162')//'OperaÁ„o n„o permitida.'
	  EndIf
	EndIf
ElseIf nOp == 3 // Garantias
	If !Empty(oLstPesq:aCols)
		If !('CORRESPONDENTES' $ cGrpRest .Or. 'CLIENTES' $ cGrpRest)
			If ('MATRIZ' $ cGrpRest .And. JA162AcRst('16', 2)) .Or. Empty(cGrpRest)
		  		JURCORVLRS('NT2', JA162Assjur(oLstPesq,'NT2_CAJURI'),lRecalculo, JA162Assjur(oLstPesq,'NT2_FILIAL'))		  	
			Else
				JurMsgErro(STR0066,'JURA162')//'OperaÁ„o n„o permitida.'
			Endif
		Endif
	Else
		Alert(STR0067)//'ConfiguraÁ„o inv·lida ou perfil de pesquisa n„o est· vinculado a nenhum tipo de assunto jurÌdico. OperaÁ„o cancelada!'
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162VerAssunto
FunÁ„o verifica qual È o tipo de assunto juridico

@author Rafael Rezende Costa
@since 04/04/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162Assun()
Local aArea        := GetArea()
local aTipoAssunto := {}
local cResult      := ''

	cTipo := alltrim(J162GetVCom())
	DbSelectArea("NVJ")

	NVJ-> (DbSetOrder(2))
	If NVJ->(DbSeek(xFilial("NVJ")+cTipo))

	  While !NVJ->(Eof()) .And. ((NVJ->NVJ_CPESQ) == cTipo)
			aAdd(aTipoAssunto, NVJ->NVJ_CASJUR )
			NVJ->(dbSkip())
		End

		cResult := AtoC(aTipoAssunto,',')

	EndIf

	RestArea(aArea)

Return cResult


//-------------------------------------------------------------------
/*/{Protheus.doc} J162GetVCom
FunÁ„o verifica qual È o tipo de assunto juridico

@author Rafael Rezende Costa
@since 24/04/13
@version 1.0

/*/
//-------------------------------------------------------------------
Function J162GetVCom()
Return J162GetPesq()

//-------------------------------------------------------------------
/*/{Protheus.doc} J162PConc
Parametros do relatÛrio de concessıes

@owner      rodrigo.guerato
@author     rodrigo.guerato
@since      25/07/2013
@param      uParam
@return     uReturn
@sample     Exemplo de como deve ser executada a funcao

@project    project
@menu       PosiÁ„o no menu
@version    1.0
@obs        Observacoes
/*/
//--------------------------------------------------------------------------
Static Function J162PConc(oLstPesq, oLstFila, cUser, cThread, oPanel, oPanelPai, oCmbConfig)
Local oCombo1, oCfgRelat, oChkPag
Local lOK := .F.
Local aAreaNSZ := NSZ->( GetArea() )
Local aArea 	 := GetArea()
Local oDlg
//È preciso trabalhar com o assunto jurÌdico pai e n„o o filho.
Local cAJuri  := J162PaiAJur(JurGetDados('NSZ', 1, GetListaImp(oLstFila,"NQ3_FILORI") + GetListaImp(oLstFila),"NSZ_TIPOAS"))

  DEFINE DIALOG oDlg TITLE STR0043 FROM 180,180 TO 410,670 PIXEL //"Par‚metros do RelatÛrios"

    aItemsCb  := aLstCbox(cUser, cThread, GetListaImp(oLstFila),oLstFila)
    lChkPag   := .T.

    oCfgRelat := TSay():New(03,010,{||STR0044},oDlg,,,,,,.T.,,,100,10) //"Config. RelatÛrio"
    oCombo1   := TJurCmbBox():New(10,10,145,20,oDlg,aItemsCb,{||})
    oChkPag   := TCheckBox():Create( oDlg,{|u|if( pcount()>0,lChkPag := u, lChkPag)},22,10,STR0046,100,10,,,,,,,,.T.,,,) //"Imprimir n∫ de P·gina"

    Define SButton From 100, 215 Type 2 Enable Of oDlg Action oDlg:End()
    Define SButton From 100, 170 Type 1 Enable Of oDlg Action {||oDlg:SetFocus(), Iif( ConcValida(oCombo1,cAJuri,.T.), ;
    																							(CallRelGen(oCombo1:cValor, lChkPag, cUser, cThread, oLstFila, oPanel, oPanelPai, cAJuri, .T. ),oDlg:End()), ;
    																							) }
    ACTIVATE DIALOG oDlg CENTERED

    RestArea( aArea )
    NSZ->( RestArea( aAreaNSZ ) )
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ConcValida
Valida os Parametros do Relatorio

@owner      rodrigo.guerato
@author     rodrigo.guerato
@since      25/07/2013
/*/
//--------------------------------------------------------------------------
Static Function ConcValida( oCombo, cAssunto, lConcessao )
	Local lRet		:= .T.
	Local cTipos 	:= SuperGetMv("MV_JRELCON",,"")
	LOcal cSitua	:= SuperGetMv("MV_JSOCAND",,"") 

	If Empty(oCombo:cValor)
		JurMsgErro(STR0054) //"… necess·rio selecionar uma configuraÁ„o para geraÁ„o do relatÛrio"
		lRet := .F.
	Endif

	If cAssunto == "008" .and. lConcessao
		If lRet .and. Empty( cTipos )
			JurMsgErro(STR0074) //"… necess·rio preencher o par‚metro MV_JRELCON para emiss„o do relatÛrio. Verifique !"
			lRet := .F.
		Endif
		
		If lRet .and. Empty( cSitua )
			JurMsgErro(STR0076) //"… necess·rio preencher o par‚metro MV_JSOCAND para emiss„o do relatÛrio. Verifique !"
			lRet := .F.
		Endif
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CallRelGen
Rotina que gera os relatorios Crystal

@owner      rodrigo.guerato
@author     rodrigo.guerato
@since      25/07/2013
@version    1.0
/*/
//+--------------------------------------------------------------------------
Static Function CallRelGen(cCfgRel, lIndPag, cUser, cThread, oLstFila, oPanel, oPanelPai, cAssunto, lConcessao )
Local cRelat	  	:= ""
Local cParams	  	:= ""	
Local cOptions		:= "1;0;1;"
Local cAliasNQ9 	:= GetNextAlias()
Local cAliasNQK 	:= GetNextAlias() 
Local cAliasNQR 	:= GetNextAlias()
Local aArea	  		:= GetArea()	
Local aAreaNSZ  	:= NSZ->( GetArea() )
Local cTipos	  	:= SuperGetMv("MV_JRELCON",,"")
Local cSituacao 	:= SuperGetMv("MV_JSOCAND",,"") 
Local cDTipos	  	:= ""
Local aTipos	  	:= {} 
Local nX		  	:= 0
Local aTabelas	:= {}
Local xResult		:= {}	// Utilizado para geracao de relatorio de marcas e paten.
Local cExtens		:= ""

	//Padrao	
	cParams := cUser
	cParams += ';' + cThread	
	cParams += ';' + Iif(lIndPag,"S","N")
	
	//Societario
	If cAssunto == '008'
		If !lConcessao //Concessoes
			cTipos := SuperGetMV("MV_JTER95B",,"")
			aTipos := StrTokArr( cTipos, "/" )
			
			For nX := 1 to Len( aTipos )
				If Empty( cDTipos )
					cDTipos := AllTrim( JurGetDados('NQA', 1, xFilial('NQA') + aTipos[nX], 'NQA_DESC') )
				Else
					cDTipos += "/" + AllTrim( JurGetDados('NQA', 1, xFilial('NQA') + aTipos[nX], 'NQA_DESC') )
				Endif
			Next nX
		Endif
	
		cParams := cUser
		cParams += ';' + cThread	
		cParams += ';' + cTipos

		If lConcessao
			cParams += ';' + cSituacao		
		Else		
			cParams += ';' + cDTipos		
		EndIf
		  
		cParams += ';' + Iif(lIndPag,"S","N")
		//<- Parametro para ignorar os registros deletados->
		aTabelas :={'NQ3','NSZ', 'CTO'}
	Endif 

	BeginSQL Alias cAliasNQR   
	                        
	  SELECT NQR_NOMRPT, NQR_EXTENS
	    FROM %Table:NQR% NQR
	   WHERE NQR_COD = (SELECT NQY_CRPT
	                      FROM %Table:NQY% NQY
	                     WHERE NQY_COD = %Exp:cCfgRel%
	                       AND NQY.%notDel%)   
	     AND NQR.%notDel%                  
	                                             
	EndSQL   
	dbSelectArea(cAliasNQR)
	
	cRelat := AllTrim((cAliasNQR)->NQR_NOMRPT)
	
	cExtens := AllTrim((cAliasNQR)->NQR_EXTENS)
	
	BeginSQL Alias cAliasNQ9     
	
		SELECT * 
	  	FROM %Table:NQ9% NQ9
		 WHERE NQ9_CODRPT = (SELECT NQY_CRPT 
	  	                     FROM %Table:NQY% NQY
	    	                  WHERE NQY_COD = %Exp:cCfgRel%
	    	                    AND NQY.%notDel%
	    	                    AND NQY.NQY_FILIAL = %xFilial:NQY%) 
	     AND NQ9.%notDel%                                                  
	     AND NQ9.NQ9_FILIAL = %xFilial:NQ9%
		ORDER BY NQ9_PARAM  	
	
	EndSQL   
	dbSelectArea(cAliasNQ9)                                              
	(cAliasNQ9)->(DbgoTop()) 
	 
	BeginSQL Alias cAliasNQK
	  
	  SELECT * 
	    FROM %Table:NQK% NQK
	   WHERE NQK_CCONF = %Exp:cCfgRel%
	     AND NQK.NQK_FILIAL = %xFilial:NQK%
	     AND NQK.%notDel%
	
	EndSQL
	dbSelectArea(cAliasNQK)                                                                                                      
	
	While !(cAliasNQ9)->(EOF())   
	
	  (cAliasNQK)->(DbgoTop()) 
	  cParam := ''   
	  
	  While !(cAliasNQK)->(EOF())
	  
	    If (cAliasNQ9)->NQ9_COD == (cAliasNQK)->NQK_CCAMPO 
	    
	      If NQK_IMPRIM == '2'
	        cParam := 'N' 
	       
	      Else
	        cParam := RTrim((cAliasNQK)->NQK_DISPLY)          
	       
	      Endif 
	       
	    Endif      
	    
	    (cAliasNQK)->(dbSkip())              
	  End 
	  
	  cParams += ';' +cParam    
	  (cAliasNQ9)->(dbSkip())  
	  
	End     	
	
	cParams += ';'   
	(cAliasNQR)->(DbCloseArea())
	(cAliasNQK)->(DbCloseArea())
	(cAliasNQ9)->(DbCloseArea())
	
	If cAssunto == "011" //Marcas e Patentes
		xResult:= TmpPicture( cUser, cThread, 1 )	// Cria a pasta temporaria para a imagem no relatÛrio
		/* 
			xResult[1] => .T. ou .F.
			xResult[2] => Diretorio temporario para geraÁ„o da imagem p/ relatorio
		*/
		
		IF xResult[1]
			cParams := cUser
			cParams += ';' + cThread
			cParams += ';' + Iif(lIndPag,"S","N")
			cParams += ';' + xResult[2]	// Adiciona o diretorio temporario para o parametro do relatorio
			
			cDir := xResult[2] + cUser + cThread + "\"
			If cExtens == "3" //Verifica se o relatÛrio tem extens„o .PRW
				bRelat := &("{|cUser, cThread, cDir| " + (cRelat) + "(cUser, cThread, cDir)}")
				Eval(bRelat, cUser, cThread, cDir) //Chamada do relatÛrio PRW
			Else
				JCallCrys(cRelat,cParams,cOptions,.T.,.F.,,aTabelas)	//Chamada da funÁ„o de impress„o do relatÛrio
			EndIf
			
			TmpPicture( cUser, cThread, 2 )	// Deleta a pasta temporaria
		EndIf
	Else
		If cExtens == "3" //Verifica se o relatÛrio tem extens„o .PRW
			bRelat := &("{|cUser, cThread| " + (cRelat) + "(cUser, cThread)}")
			Eval(bRelat, cUser, cThread) //Chamada do relatÛrio PRW
		Else
			JCallCrys(cRelat,cParams,cOptions,.T.,.F.,,aTabelas)//Chamada da funÁ„o de impress„o do relatÛrio
		EndIf

	EndIf

	DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai) //Limpa Fila de Impress„o
	
	RestArea( aArea )
	NSZ->( RestArea( aAreaNSZ ) )      
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} TmpPicture
Manutencao das Imagens para geracao do relatorio de marcas e patentes

@param		cUser: Usuario da Fila
@param	 	cThread: Thread da Fila
@Param		nOperation: Operacao
@author	rodrigo.guerato
@since    	25/07/2013
@version  	1.0
/*/
//+--------------------------------------------------------------------------
Static Function TmpPicture( cUser, cThread, nOperation )
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNSZ  := NSZ->( GetArea() )
Local aAreaNQ3  := NQ3->( GetArea() )
Local cTmpAlias := GetNextAlias()
Local cDir      := GetTempPath() +cUser + cThread
Local aFiles    := {}
Local nI        := 0
Local cSQL      := ""

Default nOperation := 1 //1=cria Imagens - 2=Apaga Imagens

	If nOperation == 1 //Cria dados
		//* Cria o Diretorio
		If !ExistDir( cDir )						// Diretorio n„o existe
			MakeDir( cDir )							// Cria um novo diretorio
		ElseIF !ExistDir( cDir + cUser + cThread )
			lRet := ( MakeDir( cDir + cUser + cThread ) == 0 )
		Endif
		
		If lRet
			cSQL := "SELECT DISTINCT NSZ_COD, NSZ_BITMAP"+CRLF
			cSQL+= " FROM " + RetSqlName('NSZ')+" NSZ " + CRLF
			cSQL+= " JOIN " + RetSqlName('NQ3')+" NQ3 " + CRLF
			cSQL+= " ON (NSZ.NSZ_COD = NQ3.NQ3_CAJURI AND NSZ.NSZ_FILIAL = NQ3.NQ3_FILORI)" + CRLF
			cSQL+= " WHERE  NSZ.NSZ_BITMAP != '  ' AND  NQ3.D_E_L_E_T_ = ' ' AND NSZ.D_E_L_E_T_ = ' ' "
			
			cSQL := ChangeQuery(cSQL)
			dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cTmpAlias, .T., .F.)
			
			(cTmpAlias)->( dbGoTop() )
			
			While (cTmpAlias)->( !Eof() )
				   lRet := RepExtract( (cTmpAlias)->NSZ_BITMAP, cDir + "\" + (cTmpAlias)->NSZ_COD  )
				(cTmpAlias)->( dbSkip() )
			EndDo
	
			(cTmpAlias)->( dbCloseArea() )
		Else
			// "N„o foi possivel criar o diretÛrio tempor·rio em: " 
			JurMsgErro( STR0153 + cDir + cUser + cThread )
		EndIf
	Endif

	If nOperation == 2 //Apaga
		aFiles := Directory( cDir + cUser + cThread  + "\*.*")

		For nI := 1 To Len( aFiles )
			lRet := ( FErase( cDir + cUser + cThread  + "\" + aFiles[nI][1] ) )
		Next nI
		If lRet
			DirRemove( cDir + cUser + cThread )
		EndIf
	Endif

	RestArea( aArea )
	NSZ->( RestArea( aAreaNSZ ) )
	NQ3->( RestArea( aAreaNQ3 ) )
	
Return { lRet , GetTempPath() }

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162Assjur
Retorna o CAJURI da garantia posicionada no grid

@Param		oLstPesq		Objeto com o grid da pesquisa	 

@author Jorge Luis Branco Martins Junior
@since 26/01/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA162Assjur(oLstPesq, cCampo, nLinha)
Local nColuna	:= 0
Local cRet		:= ""

Default cCampo 	:= "NSZ_COD"

Default nLinha := oLstPesq:nAt
      
nColuna := getPosCmp(cCampo)
      
If nColuna > 0 .And. !Empty(oLstPesq:aCols)

	cRet := oLstPesq:aCols[nLinha][nColuna]
	
Else 
	If cCampo = "NSZ_FILIAL"  
		cRet := FWxFilial( "NSZ",cFilAnt)
	Endif 
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuLev
Monta o menu de opÁıes de levantamentos (AÁıes em lote)
Uso no cadastro de Assunto JurÌdico.

@author AndrÈ Spirigoni Pinto
@since 22/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuLev(oLstPesq, oObj)
Local oMenu
Local oMenuItem	 := {}

MENU oMenu POPUP of oObj
	aAdd(oMenuItem, MenuAddItem(STR0077,,, .T.,,,,oMenu,{||	JA098LEV(1, JA162Assjur(oLstPesq,'NT2_CAJURI'), JA162Assjur(oLstPesq,"NT2_FILIAL"))},,,,,{||.T.} )) //"Inclus„o"
	aAdd(oMenuItem, MenuAddItem(STR0078,,, .T.,,,,oMenu,{||	J098EXLEV(JA162Assjur(oLstPesq,'NT2_CAJURI'), JA162Assjur(oLstPesq,"NT2_FILIAL"))},,,,,{||.T.} )) //"Exclus„o"
										
ENDMENU
	
Activate POPUP oMenu AT 0, 20 of oObj

Return NIL       

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuRelat
Monta o menu de opÁıes de RelatÛrios.

@author Cristina Cintra Santos 
@since 22/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function MenuRelat(oLstPesq, oObj)
Local oMenu
Local oMenuItem	 := {}

MENU oMenu POPUP of oObj

If GetTPPesq() == "3"       
	aAdd(oMenuItem, MenuAddItem(STR0079,,, .T.,,,,oMenu,{||	IIf(Empty(oLstPesq:aCols),Alert(STR0014),JA098RelG(JA162Assjur(oLstPesq,'NT2_CAJURI') , JA162Assjur(oLstPesq,'NT2_FILIAL')))},,,,,{||.T.} )) //"Extrato de Garantias"
	
ElseIf GetTPPesq() == "4"
	
	aAdd(oMenuItem, MenuAddItem(STR0080,,, .T.,,,,oMenu,{||	IIf(Empty(oLstPesq:aCols),Alert(STR0014),RelatAnd( JA162Assjur(oLstPesq,'NT4_CAJURI') , JA162Assjur(oLstPesq,'NT4_FILIAL') ))},,,,,{||.T.} )) //"Andamentos"
	
ElseIf GetTPPesq() == "2"
	aAdd(oMenuItem, MenuAddItem(STR0083,,, .T.,,,,oMenu,{||RelCrys("F",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Follow-Up"
	aAdd(oMenuItem, MenuAddItem(STR0084,,, .T.,,,,oMenu,{||RelCrys("P",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Pauta Compromisso"
EndIf
										
ENDMENU
	
Activate POPUP oMenu AT 0, 20 of oObj

Return NIL  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162GetTAJ
Retorna o valor guardado na vari·vel
Uso Geral.

@Return xVarTAJ	 	Codigo do tipo de assunto

@author Jorge Luis Branco Martins Junior
@since 30/01/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162GetTAJ()
Return xVarTAJ

//-------------------------------------------------------------------
/*/{Protheus.doc} J162VTPAS
Validacao do assunto Juridico
Uso Geral.

@Param cTipoPesq  Tipo da pesquisa do campo de validaÁ„o onde '2' Follow-Up, '3' Garantias e '4' Andamentos. 

@author Jorge Luis Branco Martins Junior
@since 29/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function J162VTPAS(cTipoPesq)
Local lRet := .T.

If IsInCallStack('JURA162') .And. cTipoPesq == '3'  
	If INCLUI .AND. !IsInCallStack('JA098LEV') .AND. !IsInCallStack('JURCORVLRS')
	
		//lRet := Posicione('NSZ',1,xFilial('NT2')+FwFldGet('NT2_CAJURI'),'NSZ_TIPOAS') $ (JA162GetTAJ())
		lRet := Posicione('NSZ',1,xFilial('NT2')+FwFldGet('NT2_CAJURI'),'NSZ_TIPOAS') $ ( J162PaiAJur(cTipoAJ) )
		
	ElseIf Type("oCmbConfig") <> "U"
		lRet := Posicione('NSZ',1,xFilial('NT2')+FwFldGet('NT2_CAJURI'),'NSZ_TIPOAS') $(JurTpAsJr(__CUSERID,,oCmbConfig:cValor))
	EndIf
ElseIf IsInCallStack('JURA162') .And. cTipoPesq == '2' 
	If INCLUI
		lRet := Posicione('NSZ',1,xFilial('NTA')+FwFldGet('NTA_CAJURI'),'NSZ_TIPOAS') $ (JA162GetTAJ())
	ElseIf Type("oCmbConfig") <> "U"
		lRet := Posicione('NSZ',1,xFilial('NTA')+FwFldGet('NTA_CAJURI'),'NSZ_TIPOAS') $(JurTpAsJr(__CUSERID,,oCmbConfig:cValor))
	EndIf
ElseIf IsInCallStack('JURA162') .And. cTipoPesq == '4' 
	If INCLUI
		lRet := Posicione('NSZ',1,xFilial('NT4')+FwFldGet('NT4_CAJURI'),'NSZ_TIPOAS') $ (JA162GetTAJ())
	ElseIf Type("oCmbConfig") <> "U"
		lRet := Posicione('NSZ',1,xFilial('NT4')+FwFldGet('NT4_CAJURI'),'NSZ_TIPOAS') $(JurTpAsJr(__CUSERID,,oCmbConfig:cValor))
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162SetTAJ
Guarda o valor do Codigo do tipo de assunto selecionado na inclus„o
de Garantia.

@Param xConteudo	 	Codigo do tipo de assunto

@author Jorge Luis Branco Martins Junior
@since 30/01/12
@version 1.0
/*/
//-------------------------------------------------------------------                                                                                                                                                                                                  
Function JA162SetTAJ(xConteudo)
xVarTAJ := ''
xVarTAJ := xConteudo
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162Cas(cCliente, cLoja, cCaso)
Valida as informaÁıes de cliente loja e n˙mero do caso
Uso no cadastro de Envolvidos.
@author ClÛvis Eduardo Teixeira
@param cCliente - CÛdigo do Cliente
@param cLoja - CÛdigo da Loja
@param cCaso - N˙mero do Caso
@return lRet
@since 07/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162Cas(cCliente, cLoja, cNumCaso)
Local lRet := .T.

if SuperGetMV("MV_JCASO1",, "1") == "1"
  if Empty(cCliente) .Or. Empty(cLoja)
    JurMsgErro(STR0079)//"… necess·rio preencher os campos de Cliente e Loja para determinar se o n˙mero do caso È v·lido"
    lRet := .F.
  Else
    lRet := ExistCpo('NVE',cCliente + cLoja + cNumCaso,1)
  Endif
Else
  lRet := ExistCpo('NVE',cNumCaso,3)
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162F3NSZ
Customiza a consulta padr„o JURNSZ para filtrar os casos vinculados ao assunto e ao perfil selecionado
Uso na pesquisa de Follow-ups.
@Return cfilz  - filtro para tipo de assunto
@author Paulo Borges
@since 02/02/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA162F3NSZ()
Local lRet		 := .T.
Local lFilial	 := FWModeAccess("NSZ",1) == "E" 
Local cPesqPai := J162PaiAJur(xVarTAJ)


If Type('cTipoAJ') != 'U' .And. !Empty(cTipoAJ)
	
	If lFilial //valida se a tabela est· exclusiva
		//lRet :=  NSZ->NSZ_TIPOAS == cTipoAJ .AND. NSZ->NSZ_FILIAL == cFilAnt		
		lRet :=  NSZ->NSZ_TIPOAS == cPesqPai .AND. NSZ->NSZ_FILIAL == cFilAnt
	Else
		//lRet :=  NSZ->NSZ_TIPOAS == cTipoAJ
		lRet :=  NSZ->NSZ_TIPOAS == cPesqPai
	Endif
		
ElseIf Type('oCmbConfig') != 'U'
	If lFilial //valida se a tabela est· exclusiva
		lRet :=  NSZ->NSZ_TIPOAS $(JurTpAsJr(__CUSERID,,oCmbConfig:cValor)) .AND. NSZ->NSZ_FILIAL == cFilAnt
	Else
		lRet :=  NSZ->NSZ_TIPOAS $(JurTpAsJr(__CUSERID,,oCmbConfig:cValor))
	Endif
Else
	If lFilial //valida se a tabela est· exclusiva 
		lRet :=  NSZ->NSZ_TIPOAS $(JurTpAsJr(__CUSERID,,)) .AND. NSZ->NSZ_FILIAL == cFilAnt
	Else	
		lRet :=  NSZ->NSZ_TIPOAS $(JurTpAsJr(__CUSERID,,))
	Endif
EndIf


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RelCrys
FunÁ„o que gera o relatorio crystal para Follow-Ups


@author Marcos Kato
@since 08/03/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RelCrys(cTpRel,oLstPesq)
Local cCaminho  := Space(100)
Local cNomArq   := Space(20)
Local nQtdAnd   := 0
Local lCaminho  := .F.
Local lQuebra   := .F. 
Local lLog      := .F.
Local lProces   := .F.
Local lAndam    := .F.
Local lAtvQuebra:= .F.
Local lAtvLog   := .F.
Local lAtvProc  := .F.
Local lAtvAnd   := .F.
Local lImpCrys	  := .F.
Local cParams2	  := ""
Local aTabs     := {}
Local lTipRela  := (SuperGetMV('MV_JTIPREL',, '1') == '2') // Permite habilitar qual tipo de relatÛrio ser· usado 1 = FWMSPrinter ou 2 = Crystal Padr„o
Local cUser     := __CUSERID
Local cThread	  := SubStr(AllTrim(Str(ThreadId())),1,4)
Local oGroup
Local oDiretorio
Local oCaminho
Local oQuebra
Local oLog
Local oProces
Local oAndam
Local oQuantidade
Local oQtdAnd
Local oArquivo
Local oNomArq
lOCAL cCajur := ''

Default cTpRel :="F"

If cTpRel=="F"
	lAtvQuebra := .T.
	lAtvLog    := .T.
	lAtvProc   := .T.
	lAtvAnd    := .T.
	
ElseIf cTpRel=="P"
	lAtvQuebra:= .T.
	
ElseIf cTpRel=="E"
	lCaminho  := .T.
Endif

DEFINE MSDIALOG oCrystal TITLE STR0108 FROM 000, 000  TO 150, 500  				                    PIXEL STYLE DS_MODALFRAME//"Follow Ups"
@ 005, 005 GROUP oGroup TO 070, 250 PROMPT "" 				       						OF oCrystal  PIXEL
@ 010, 010 SAY oDiretorio 			 PROMPT  STR0109			   				SIZE 060, 010 OF oGroup    PIXEL//"Informe o caminho"
@ 010, 070 MSGET oCaminho VAR cCaminho 	PICTURE "@!"	When lCaminho    	SIZE 100, 010 OF oGroup    PIXEL
@ 025, 010 SAY oArquivo 				 PROMPT  STR0110			   				SIZE 060, 010 OF oGroup    PIXEL//"Nome do Arquivo"
@ 025, 070 MSGET oNomArq  VAR cNomArq 	    PICTURE "@!"	When lCaminho    	SIZE 060, 010 OF oGroup    PIXEL

If lCaminho
	oBtDir	:=	TButton():New( 010,180,"...",oGroup,{||cCaminho:=AllTrim(cGetFile("*.*",STR0111,0,,.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE))},10,10,,,,.T.)//"Selecione o Diretorio p/ gerar o Arquivo"
Endif

@ 040, 010 CHECKBOX oQuebra VAR lQuebra PROMPT STR0112  When lAtvQuebra 	SIZE 055, 010 OF oGroup    PIXEL//"Quebra   "
@ 040, 100 CHECKBOX oLog    VAR lLog    PROMPT STR0113  When lAtvLog    	SIZE 055, 010 OF oGroup    PIXEL//"Log      "
@ 050, 010 CHECKBOX oProces VAR lProces PROMPT STR0114  When lAtvProc   	SIZE 055, 010 OF oGroup    PIXEL//"Processo "
@ 050, 100 CHECKBOX oAndam  VAR lAndam  PROMPT STR0115  When lAtvAnd    	SIZE 055, 010 OF oGroup    PIXEL//"Andamento"
@ 050, 140 MSGET oQtdAnd VAR nQtdAnd PICTURE "@E 999"	When lAtvAnd    	SIZE 010, 008 OF oGroup    PIXEL
@ 052, 160 SAY oQuantidade PROMPT  STR0116				   					SIZE 055, 008 OF oGroup    PIXEL//"Qtd.Andam."
Define SButton From 010, 210 Type 1 Enable OF oCrystal Action (lImpCrys:=.T.,oCrystal:End())
Define SButton From 025, 210 Type 2 Enable OF oCrystal Action oCrystal:End()
oCrystal:lEscClose:=.F.
ACTIVATE MSDIALOG oCrystal CENTERED

If lImpCrys

	MsgRun(STR0117,STR0070, {||ProcNWG(oLstPesq)})//"Processando Follow-Ups"#"Aguarde...",

	If cTpRel=="E"
		MsgRun(STR0118,STR0070, {||PlnExcel(,,"NWG",cCaminho,cNomArq)})//"Gerando Arquivo Excel"#"Aguarde...",
	Else
		/*
			//  CALLCRYS(rpt , params, options), onde
			//     rpt = Nome do relatÛrio, sem o caminho.
			//     params = Par‚metros do relatÛrio, separados por vÌrgula ou ponto e vÌrgula. Caso seja setado este par‚metro, ser„o desconsiderados os par‚metros setados no SX1.
			//     options = OpÁıes para n„o se mostrar a tela de configuraÁ„o de impress„o , no formato x;y;z;w ,onde:
			//     x = Impress„o em VÌdeo(1) ou Impressora(2)
			//     y = Atualiza Dados(0) ou n„o(1)
			//     z = N˙mero de CÛpias
			//     w =TÌtulo do Report
		*/
		
		cOptions := "1;0;1;"+STR0108+" "

		If lTipRela // Habilita o tipo do relatÛrio em Crystal
			If cTpRel=="F"//Follow Up
		
				cParams := Iif( lQuebra ,"S","N") +";" + ;		//PlcQuebra
							 Iif( lLog    ,"S","N") +";" + ;		//PlcLog
							 Iif( lProces ,"S","N") +";" + ;		//PlcProces
							 Iif( lAndam  ,"S","N") +";" + ;		//PlcAndam
							 Alltrim(Str(nQtdAnd)) + ';"' + ;	//PlcQtdAnd					
							 FWxFilial( "NTA",cFilAnt ) +";"+ ;	//PlcFilial
					    	 xFilial('SA1') + '"'   //PlcSA1Filial
				aTabs	:= {"NWG","SA1"}
				JCallCrys("JUR076A",cParams,cOptions,.T.,.T.,,aTabs)

			ElseIf cTpRel=="P"//Pauta de Compromisso
		
				cParams2 := Iif(lQuebra,"S","N")+';"' + xFilial('SA1') + '"'
			
				aTabs	:= {"NWG","SA1", "NQS", "NQN", "NS7", "NRB", "SA2", "NQU", "NQ6", "NQE", "NQC", "NQ1"} 
			 	JCallCrys("JUR076B",cParams2,cOptions,.T.,.F.,,aTabs) 
			Endif
		Else 			// Habilita o tipo do relatÛrio em FWMSPrinter 
			If cTpRel=="F"//Follow Up
				cCajur := JA162Assjur(oLstPesq, 'NTA_CAJURI')//Pega o assunto juridico no qual foi posicionado para a impress„o do relatorio
				If Existblock( 'JURR106' )
					U_JURR106(lAndam,cCajur,lProces)
				Else
					JURR106(lAndam,cCajur,lProces)
				EndIf
			ElseIf cTpRel=="P"//Pauta de Compromisso
				If Existblock( 'JURR106P' )
					U_JURR106P()
				Else
					JURR106P()
				EndIf
			Endif
		Endif
	Endif
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcNWG

FunÁ„o processa informacao que alimenta a tabela da lista
de impressao follow-up

@author Marcos Kato
@since 10/03/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcNWG(oLstPesq)
Local nCont		:= 0
Local nPosNat	:= 0
Local nPosCaj 	:= 0
Local nPosDt	:= 0
Local nPosHr	:= 0
Local nPosTp	:= 0
Local nPosRes	:= 0
Local cNumcas	:= ""
Local cClient	:= ""
Local cLoja		:= ""
Local cDescr	:= ""
Local cNReduz	:= ""
Local cTitulo	:= ""
Local cTPFoll	:= ""
Local cStatus	:= ""
Local cResult 	:= ""
Local cRito 	:= ""
Local cNomres	:= ""
Local cNumPro	:= ""
Local cUsrInc	:= ""
Local cUsrAlt	:= ""
Local cTpComp	:= ""
Local dDtInc	:= Ctod("//")
Local dDtAlt	:= Ctod("//")
Local dDTFLWP 	:= CToD("//")
Local aTabExclus := {"NSU","NSY","NSZ","NT2","NT3","NT4","NT9","NTA","NU4","NUM","NUN","NUQ","NVO","NWB"} // RelaÁ„o das tabelas excluivas utilizadas no SIGAJURI. 

DbSelectArea("NWG")
NWG->(DbGoTop())
Do While NWG->(!Eof())
	RecLock("NWG",.F.)
	 NWG->(DbDelete())
	 NWG->(MsUnlock())
	NWG->(DbSkip())
End


If Valtype(oLstPesq)=="O" .And. Len(oLstPesq:aCols)>0
	nPosNta := getPosCmp("NTA_COD")
	nPosCaj := getPosCmp("NTA_CAJURI")
	nPosDt  := getPosCmp("NTA_DTFLWP")
	nPosHr  := getPosCmp("NTA_HORA")
	nPosTp  := getPosCmp("NTA_DTIPO")
	nPosRes := getPosCmp("NTA_DRESUL")
	
	
	For nCont := 1 To Len(oLstPesq:aCols)
		cClient := ""
		cLoja   := ""
		cNReduz	:= ""
		cNumCas := ""
		cRito	:= ""
		cTitulo := ""
		cTpComp	:= ""
		cResult := ""
		
		If !Empty(oLstPesq:aCols[nCont][nPosDt])
		
			DbSelectArea("NSZ")
			NSZ->(DbSetOrder(1))//NSZ_FILIAL+NSZ_COD
			NSZ->(DbGoTop())
						
			If NSZ->(DbSeek(JA162Assjur(oLstPesq,'NTA_FILIAL', nCont)+AvKey(oLstPesq:aCols[nCont][nPosCaj],"NTA_COD")))
			
				cClient := NSZ->NSZ_CCLIEN
				cLoja   := NSZ->NSZ_LCLIEN
				cNReduz	:= JurGetDados("SA1",1,xFilial("SA1")+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,"A1_NREDUZ")
				
				cNumCas := NSZ->NSZ_NUMCAS
				cTitulo := JurGetDados("NVE",1, xFilial("NVE")+ cClient + cLoja + cNumCas ,"NVE_TITULO")
				cTitulo := Iif( cTitulo == NIl , '', Alltrim(cTitulo) )
				
				//<- resgata o codigo para posteriormente resgatar a descricao da NQS ->
				cTpComp := JurGetDados("NTA",1,JA162Assjur(oLstPesq,'NTA_FILIAL', nCont)+JA162Assjur(oLstPesq,'NTA_COD', nCont),"NTA_CTIPO")
				cTpComp := Iif( cTpComp == Nil , '' , JurGetDados("NQS",1, xFilial('NQS')+cTpComp, "NQS_DESC"))
				cTpComp := Iif( cTpComp == Nil , '' , Alltrim(cTpComp) )
				
				//<- resgata o codigo para posteriormente resgatar a descricao da NQN ->
				cResult := JurGetDados("NTA",1,JA162Assjur(oLstPesq,'NTA_FILIAL', nCont)+JA162Assjur(oLstPesq,'NTA_COD', nCont),"NTA_CRESUL")
				cResult := Iif( cResult == Nil , '' , JurGetDados("NQN",1, xFilial('NQN')+cResult, "NQN_DESC"))
				cResult := Iif( cResult == Nil , '' , Alltrim(cResult) )
				
				cRito := NSZ->NSZ_CRITO
				cRito := JurGetDados("NQO",1, xFilial("NQO")+ cRito ,"NQO_DESC")
				cRito := Iif( cRito == Nil, '' , Alltrim(cRito) )

				DbSelectArea("NVE")
				NVE->(DbSetOrder(1))//NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
				NVE->(DbGoTop())
				
				If NVE->(DbSeek(xFilial("NVE")+AvKey(cClient,"NVE_CCLIEN")+AvKey(cLoja,"NVE_LCLIEN")+AvKey(cNumcas,"NVE_NUMCAS")))
					cTitulo:=Alltrim(NVE->NVE_TITULO)
				Endif
			Endif
			
			cNumPro:=""
			
			DbSelectArea("NUQ")
			NUQ->(DbSetOrder(1))//NUQ_FILIAL+NUQ_CAJURI
			NUQ->(DbGoTop())
			If NUQ->(DbSeek(xFilial("NUQ")+AvKey(oLstPesq:aCols[nCont][nPosCaj],"NUQ_CAJURI")))
				Do While NUQ->(!Eof()) .And. Alltrim(NUQ->NUQ_CAJURI)==Alltrim(oLstPesq:aCols[nCont][nPosCaj])
					If NUQ->NUQ_INSATU=="1"
						cNumPro:=Alltrim(NUQ->NUQ_NUMPRO)
					Endif
					NUQ->(DbSkip())
				End
			Endif
			
			cDescr  := ""
			cNomRes := ""
			cTpFoll := ""
			cStatus := ""
			cUsrInc := ""
			cUsrAlt := ""
			dDtInc  := ctod("//")
			dDtAlt  := ctod("//")
			
			DbSelectArea("NTA")
			NTA->(DbSetOrder(1))//NTA_FILIAL+NTA_COD
			NTA->(DbGoTop())
			
			If NTA->(DbSeek(JA162Assjur(oLstPesq,'NTA_FILIAL', nCont)+AvKey(oLstPesq:aCols[nCont][nPosNta],"NTA_COD")))
			
				cDescr := NTA->NTA_DESC
				cUsrInc:= NTA->NTA_USUINC
				cUsrAlt:= NTA->NTA_USUALT
				dDtInc := NTA->NTA_DTINC
				dDtAlt := NTA->NTA_DTALT
				
				Do While NTA->(!Eof()) .And. Alltrim(NTA->NTA_COD)==Alltrim(oLstPesq:aCols[nCont][nPosNta])
					DbSelectArea("NTE")
					NTE->(DbSetOrder(2))//NTE_FILIAL, NTE_CFOLWP
					NTE->(DbGoTop())
					
					If NTE->(DbSeek(JA162Assjur(oLstPesq,'NTA_FILIAL', nCont)+AvKey(NTA->NTA_COD,"NTE_CFLWP")))
										
						Do While NTE->(!Eof()) .And. Alltrim(NTE->NTE_CFLWP)==Alltrim(NTA->NTA_COD)
						
							DbSelectArea("RD0")
							RD0->(DbSetOrder(1))//RD0_FILIAL, RD0_COD
							RD0->(DbGoTop())
							
							If RD0->(DbSeek(xFilial("RD0")+AvKey(NTE->NTE_CPART,"RD0_COD")))
								If !(Alltrim(RD0->RD0_NOME)$cNomRes)
									cNomRes+=Alltrim(RD0->RD0_NOME)+","
								Endif
							Endif
							
							NTE->(DbSkip())
						End
					Endif
					NTA->(DbSkip())
				End
				
			Endif
			
			If ValType(oLstPesq:aCols[nCont][nPosDt]) == 'D'
				dDTFLWP := oLstPesq:aCols[nCont][nPosDt]
			ElseIf ValType(oLstPesq:aCols[nCont][nPosDt]) == 'C'
				dDTFLWP := stod(oLstPesq:aCols[nCont][nPosDt])
			EndIf
			
			DbSelectArea("NWG")
			
			Begin Transaction
				RecLock("NWG",.T.)
				
				  NWG->NWG_FILIAL := FWxFilial( "NWG",cFilAnt)
				  NWG->NWG_CAJURI := oLstPesq:aCols[nCont][nPosCaj]
				  NWG->NWG_CODFOL := oLstPesq:aCols[nCont][nPosNta]
				  NWG->NWG_DTFLWP := dDTFLWP 
				  NWG->NWG_HORA   := oLstPesq:aCols[nCont][nPosHr]
				  NWG->NWG_NUMCAS := cNumcas
				  NWG->NWG_CCLIEN := cClient
				  NWG->NWG_LCLIEN := cLoja
				  NWG->NWG_NREDUZ := cNReduz
				  NWG->NWG_DESC   := cDescr
				  NWG->NWG_TITULO := cTitulo
				  NWG->NWG_NUMPRO := cNumPro
				  NWG->NWG_DRITO  := cRito
				  NWG->NWG_NOMRES := cNomRes
				  NWG->NWG_DTINC  := dDtInc
				  NWG->NWG_USRINC := cUsrInc
				  NWG->NWG_DTALT  := dDtAlt
				  NWG->NWG_USRALT := cUsrAlt
				  NWG->NWG_TPCOMP := cTpComp
				  NWG->NWG_STATUS := cResult
				  If J162TabExc(aTabExclus) 
				     NWG->NWG_FILORI := JA162Assjur(oLstPesq,'NTA_FILIAL', nCont)  // Filial de Origem da tabela de Follow-Ups
				  EndIf
				NWG->( MsUnlock() )
			End Transaction
		Endif
	Next nCont
	
Endif


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162F3SU5
Customiza a consulta padr„o de advogado credenciado para verificar o
escritÛrio credenciado do assunto jurÌdico
Uso no cadastro de Follow-ups.

@param 	cClient - CÛd. Cliente
@Return cLoja	- CÛd. Loja
@Return lRet	- .T./.F. As informaÁıes s„o v·lidas ou n„o
@author ClÛvis Eduardo Teixeira


@since 22/07/09
@version 1.0
/*/
//--------------------------------------------------------------------
Function JA162F3SU5()
Local lRet     := .F.
Local cQuery   := ''
Local aPesq    := {"U5_CODCONT","U5_CONTAT"}

cQuery   := JA162SU5(cCodCorr, cLojCorr)

cQuery   := ChangeQuery(cQuery, .F.)
uRetorno := ''

If JurF3Qry( cQuery, 'JURA106F3', 'SU5RECNO', @uRetorno, , aPesq )
  SU5->( dbGoto( uRetorno ) )
  lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162SU5
Monta a query de advogado a partir de par‚metro para filtro de
Uso no cadastro de Follow-up.

@param cAssJur	    Campo de cÛdigo de Assunto JurÌdico
@Return cQuery	 	Query montada
@author ClÛvis Eduardo Teixeira
@since 29/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA162SU5(cCorresp, cLoja)
Local cQuery   := ""

cQuery += "SELECT DISTINCT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
cQuery += " FROM "+RetSqlName("SU5")+" SU5,"+RetSqlName("SA2")+" SA2,"+RetSqlName("AC8")+" AC8"
cQuery += " WHERE U5_FILIAL = '"+xFilial("SU5")+"'"
cQuery += " AND A2_FILIAL = '"+xFilial("SA2")+"'"
cQuery += " AND AC8_FILIAL = '"+xFilial("AC8")+"'"
cQuery += " AND AC8_CODCON = U5_CODCONT"
cQuery += " AND AC8_ENTIDA = 'SA2'"
cQuery += " AND A2_COD     = SUBSTRING( AC8_CODENT, 1," + AllTrim( Str( TamSX3('A2_COD')[1] ) ) + ")"
cQuery += " AND A2_LOJA    = SUBSTRING( AC8_CODENT, 7," + AllTrim( Str( TamSX3('A2_LOJA')[1] ) ) + ")"
cQuery += " AND SU5.D_E_L_E_T_ = ' '"
cQuery += " AND SA2.D_E_L_E_T_ = ' '"
cQuery += " AND AC8.D_E_L_E_T_ = ' '"

If !Empty(cCorresp) .And. !Empty(cLoja)
  cQuery += " AND AC8.AC8_CODENT = '"+cCorresp+"'+'"+cLoja+"'"
EndIf

Return cQuery

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥Jura162NQC ≥ Autor ≥ Marcos Kato          ≥ Data ≥01/03/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Locacao   ≥ Juridico                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Consultachamada no SXB para filtrar localizacao 2 nivel    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function JURA162NQC()
Local lRet := .F.
Default cComarc:=""
If !Empty(cComarc)
	lRet := ( NQC->NQC_CCOMAR == cComarc )
Endif
Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥Jura162NQE  ≥ Autor ≥ Marcos Kato         ≥ Data ≥01/03/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Locacao   ≥ Juridico                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Consulta chamada no SXB para filtrar localizacao 3 nivel   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function JURA162NQE(cForo)
Local lRet := .F.
Default cForo:=""

If !Empty(cForo)
	lRet := ( NQE->NQE_CLOC2N == cForo )
Endif
Return lRet

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥Jura162NVE  ≥ Autor ≥ Marcos Kato         ≥ Data ≥01/03/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Locacao   ≥ Juridico                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Consulta chamada no SXB para filtrar numero de caso por    ≥±±
±±≥          ≥ Cliente                                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Function JURA162NVE()
Local cRet     := "@#@#"
Local aArea    := GetArea()
Default cClient:=""
Default cLoja  :=""
If !Empty(cClient) .And. !Empty(cLoja)
	cRet := "@#NVE->NVE_CCLIEN == '"+cClient+"' .AND. NVE->NVE_LCLIEN == '"+cLoja+"'@#"
ElseIf !Empty(cClient) .And. Empty(cLoja)
	cRet := "@#NVE->NVE_CCLIEN == '"+cClient+"'@#"
Endif

RestArea(aArea)

Return cRet

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥VldMarc   ∫Autor  ≥marcos Kato         ∫ Data ≥10/02/2010   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Forca a selecao de apenas um  arquivo importado             ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥JURIDICO                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function VldMarc(nMarcados,oLbx,aVetor)
Local nAt := oLbx:nAt //Linha Atual
Local i:=1
// Verifica se o registro foi marcado
Do Case
	Case aVetor[oLbx:nAt,1] .And. nMarcados < 1
		nMarcados += 1
	Case aVetor[oLbx:nAt,1] .And. nMarcados >=1
		For i:=1 to Len(aVetor)
			aVetor[i,1]:=.F.
		Next i
		aVetor[nAt,1]:=.T.
	Case !aVetor[oLbx:nAt,1]
		nMarcados -= 1
EndCase
// Refresh do objeto
oLbx:Refresh()
Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥SA1NUQ      ≥ Autor ≥ Marcos Kato         ≥ Data ≥01/03/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Locacao   ≥ Juridico                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Consulta Cliente que possui Instancia                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Function SA1NUQ()
Local oDlg, oLbx ,oPesq
Local oOk := LoadBitmap( GetResources(),"LBOK")
Local oNo := LoadBitmap( GetResources(),"LBNO")
Local cSa1Nuq:="",cPesq:=Space(8)
Local nCont  :=1
Local nMarcados := 0
Local aVetor :={}
Local aSa1Nuq:={}
Local lConf:=.F.
Local lMark:=.F.

cSA1NUQ := "SELECT DISTINCT NSZ_CCLIEN,NSZ_LCLIEN, A1_NREDUZ "
cSA1NUQ += "FROM "+RetSqlName("NSZ")+" NSZ "
cSA1NUQ += "INNER JOIN "+RetSqlName("NTA")+" NTA ON "
cSA1NUQ += "NSZ_COD = NTA_CAJURI "
cSA1NUQ += "AND NTA_DTFLWP<>'' "
cSA1NUQ += "AND NTA.D_E_L_E_T_=' ' "
cSA1NUQ += "AND NTA.D_E_L_E_T_ = ' ' "
If !Empty(dDtIni) .And. !Empty(dDtFim)
	cSA1NUQ += "AND NTA_DTFLWP BETWEEN '"+DTos(dDtIni)+"'  AND '"+DTos(dDtFim)+"' "
ElseIf	!Empty(dDtIni) .And. Empty(dDtFim)
	cSA1NUQ += "AND NTA_DTFLWP >= '"+DTos(dDtIni)+"' "
ElseIf	Empty(dDtIni) .And. !Empty(dDtFim)
	cSA1NUQ += "AND NTA_DTFLWP <= '"+DTos(dDtFim)+"' "
Endif
If !Empty(dDtOriI) .And. !Empty(dDtOriF)
	cSA1NUQ += "AND NTA_DTORIG BETWEEN '"+DTos(dDtOriI)+"'  AND '"+DTos(dDtOriF)+"' "
ElseIf	!Empty(dDtOriI) .And. Empty(dDtOriF)
	cSA1NUQ += "AND NTA_DTORIG >= '"+DTos(dDtOriI)+"' "
ElseIf	Empty(dDtOriI) .And. !Empty(dDtOriF)
	cSA1NUQ += "AND NTA_DTORIG <= '"+DTos(dDtOriF)+"' "
Endif
If !Empty(cCajuri)
	cSA1NUQ += "AND NTA_CAJURI  = '"+cCajuri+"' "
Endif
If !Empty(cTpNQS)
	cSA1NUQ += "AND NTA_CTIPO  = '"+cTpNQS+"' "
Endif
If !Empty(cPrep)
	cSA1NUQ += "AND NTA_CPREPO = '"+cPrep+"' "
Endif
If !Empty(cAdvog)
	cSA1NUQ += "AND NTA_CADVCR = '"+cAdvog+"' "
Endif
If !Empty(cResult)
	cSA1NUQ += "AND NTA_CRESUL = '"+cResult+"' "
Endif
If !Empty(cDescr)
	cSA1NUQ += "AND UPPER(COALESCE(CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), NTA_DESC)),''))  LIKE UPPER('%"+Alltrim(cDescr)+"%') "
Endif
cSA1NUQ += "INNER JOIN "+RetSqlName("SA1")+" SA1 ON "
cSA1NUQ += "NSZ_CCLIEN = A1_COD "
cSA1NUQ += "AND NSZ_LCLIEN = A1_LOJA "
cSA1NUQ += "AND SA1.D_E_L_E_T_ = ' ' "
cSA1NUQ += "WHERE  NSZ.D_E_L_E_T_ = ' ' "
If !Empty(cCaso)
	cSA1NUQ += "AND NSZ_NUMCAS = '"+StrZero(Val(cCaso),6)+"' "
Endif
If !Empty(cSituac) .And. cSituac<>"3"
	cSA1NUQ += "AND NSZ_SITUAC = '"+cSituac+"' "
Endif
If !Empty(cPart)
	cSA1NUQ += "AND (NSZ_CPART1 = '"+cPart+"' OR NSZ_CPART2='"+cPart+"' OR NSZ_CPART3='"+cPart+"') "
Endif


If Select("TRB")>0
	DbSelectArea("TRB")
	TRB->(DbCloseArea())
Endif

cSA1NUQ := ChangeQuery(cSA1NUQ)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSA1NUQ ) ,"TRB", .T., .F.)
aSa1Nuq:={}

aAdd( aSa1Nuq, { lMark, "","",""})

DbSelectArea("TRB")
TRB->(dbGoTop())
If TRB->(!Eof())
	aSa1Nuq:={}
	Do While TRB->(!Eof())
		aAdd( aSa1Nuq, { lMark, TRB->NSZ_CCLIEN,TRB->NSZ_LCLIEN,Substr(Alltrim(TRB->A1_NREDUZ),1,30),TRB->NSZ_CCLIEN+TRB->NSZ_LCLIEN})
		TRB->(DbSkip())
	End
Endif

If Len( aSa1Nuq )> 0
	aVetor:={}
	aVetor:=aSa1Nuq
Endif

DEFINE MSDIALOG oDlg TITLE STR0107 FROM 0,0 TO 300,500 PIXEL STYLE DS_MODALFRAME//"Clientes "
@ 10,010 Say STR0106    											Size 050,010 	PIXEL OF oDlg//"Codigo+Loja"
@ 10,060 MsGet oPesq   		Var cPesq   Picture "@!"				Size 090,010 	PIXEL OF oDlg
@ 10,160 BUTTON oBtPesq PROMPT STR0001   					OF oDlg 				PIXEL ACTION (Iif(Ascan(aVetor,{|x|AllTrim(x[5])==Alltrim(cPesq)})>0,;
oLbx:nAt:=Ascan(aVetor,{|x| AllTrim(x[5])==Alltrim(cPesq)}),;
Iif(Empty(SubStr(cPesq,7,2)),oLbx:nAt:=Ascan(aVetor,{|x|AllTrim(x[2])==Alltrim(cPesq)}),oLbx:nAt:=1)),oLbx:Refresh())//"Pesquisar"
@ 30,010 LISTBOX oLbx VAR cVar FIELDS HEADER ;
" ", STR0103,STR0104,STR0105,;//"Codigo"#"Loja"#"Razao Social"
SIZE 230,095 OF oDlg PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],VldMarc(@nMarcados,oLbx,aVetor))
oLbx:bChange := {||}
oLbx:SetArray( aVetor )
oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),;
aVetor[oLbx:nAt,2],;
aVetor[oLbx:nAt,3],;
aVetor[oLbx:nAt,4]}}


TButton():New(135,010,'<<' ,oDlg,{|| oLbx:GoTop()}   ,20,10,,,,.T.)
TButton():New(135,030,'<'  ,oDlg,{|| oLbx:GoUp()}    ,20,10,,,,.T.)
TButton():New(135,050,'>'  ,oDlg,{|| oLbx:GoDown()}  ,20,10,,,,.T.)
TButton():New(135,070,'>>' ,oDlg,{|| (oLbx:nAt:=Len(aVetor),oLbx:Refresh())},20,10,,,,.T.)


DEFINE SBUTTON FROM 135,213 TYPE 1 ACTION (lConf:=.T.,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 135,180 TYPE 2 ACTION (oDlg:End()) 			  ENABLE OF oDlg

oDlg:lEscClose:=.F.
ACTIVATE MSDIALOG oDlg CENTER

If lConf
	For nCont:=1 To Len(aVetor)
		If aVetor[nCont][1]
			cClient:=aVetor[nCont][2]
			cLoja:=aVetor[nCont][3]
			Exit
		Endif
	Next
Endif
oClient:Refresh()
oLoja:Refresh()
Return cClient+cLoja

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ PlnExcel       ≥  Autor ≥Marcos Kato     ≥ Data ≥10/03/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Locacao   ≥ Juridico                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ FunÁ„o que gera Arquivo excel                              ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥@Param	aHeadCsv		Cabecalho contendo os campos                  ≥±±
±±≥@Param	aCpodCSV		Colunas contendo o conteudo dos campos.       ≥±±
±±≥@Param	cAlias		    Tabela da Montahgem do aHeader caso o aheader ≥±±
±±≥							nao seja indormado.							  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function PlnExcel(aHeadCsv,aCposCsv,cAlias,cCaminho,cNomArq)
Local cDirDocs  := ""
Local nCont		:= 0
Local nX        := 0
Local ny        := 0
Local cBuffer   := ""
Local oExcelApp := Nil
Local nHandle   := 0
Local cArquivo  := ""
Local aBuffer	:= {}
Local cPath   := ""

Default aHeadCSV:= {}
Default aCposCsv:= {}
Default cNomArq := ""

If Len(aHeadCSV)==0 .And. Len(aCposCSV)==0 .And. !Empty(cAlias)
	//Montando dados para a geracao do arquivo em excel(Somente se for para pegar os dados de uma so tabela)
	DbSelectArea( "SX3" )
	SX3->(DbSetOrder(1))
	SX3->(dbSeek (cAlias))
	Do While SX3->(!Eof()) .And. (X3_ARQUIVO == cAlias)
		If UPPER(Alltrim(SX3->X3_TITULO))<>"FILIAL"
			aAdd(aHeadCSV,{ALLTRIM(SX3->X3_TITULO),ALLTRIM(SX3->X3_CAMPO),SX3->X3_TIPO})
		Endif
		SX3->(DbSkip())
	End

	DbSelectArea(cAlias)
	(cAlias)->(DbGoTop())
	Do While (cAlias)->(!Eof())
		aBuffer:={}
		For nCont:=1 To Len(aHeadCSV)
	 		If aHeadCSV[nCont][3]=="D"
		 		Aadd(aBuffer,Dtos((cAlias)->&(aHeadCSV[nCont][2])))
	 		Else
				Aadd(aBuffer,(cAlias)->&(aHeadCSV[nCont][2]))
			Endif
		Next
		aAdd(aCposCSV,aBuffer)
		(cAlias)->(DbSkip())
	End
Endif
//Cria pasta no server para downloads do FTP
If !ExistDir("\EXCEL\")
	Makedir("\EXCEL\")
EndIf
cDirDocs:= "\EXCEL\"
cPath	:= GetSrvProfString("RootPath","")
If Empty(cNomArq)
	cArquivo:=cEmpAnt+cFilAnt+__cUserId+Dtos(dDataBase)+Substr(Time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2)+".csv"
Else
	cArquivo:=Alltrim(cNomArq)+".csv"
Endif
If !VerSenha(168)
   	Help(" ",1,"SEMPERM")
	Return
Endif

If !ApOleClient("MsExcel")
	MsgStop(STR0102)  //"Microsoft Excel nao instalado."
	Return
EndIf

nHandle := FCreate(cCaminho+cArquivo)
If nHandle == -1
	MsgStop(STR0101) //"A planilha n„o pode ser exportada."
	Return
EndIf

cBuffer:=""
For nx := 1 To Len(aHeadCsv)
 	If nx < Len(aHeadCsv)
		cBuffer += ToXlsFormat(aHeadCsv[nX][1]) + ";"
	Else
		cBuffer += ToXlsFormat(aHeadCsv[nX][1])
	EndIf
Next
FWrite(nHandle, cBuffer)
FWrite(nHandle, CRLF)
For nx := 1 To Len(aCposCsv)
	cBuffer:=""
	For ny := 1 To Len(aCposCsv[nX])
		If nY < Len(aCposCsv[nX])
			cBuffer += ToXlsFormat(aCposCsv[nX][nY]) + ";"
		Else
			cBuffer += ToXlsFormat(aCposCsv[nX][nY])
		EndIf
	Next
	FWrite(nHandle, cBuffer)
	FWrite(nHandle, CRLF)
Next
FClose(nHandle)
// copia o arquivo do servidor para o remote
CpyS2T(SubStr(cCaminho,AT(":\",cCaminho)+2,Len(cCaminho)-AT(":\",cCaminho))+Alltrim(cArquivo), cCaminho,.T.)
oExcelApp := MsExcel():New()
oExcelApp:WorkBooks:Open(cCaminho+cArquivo)
oExcelApp:SetVisible(.T.)
oExcelApp:Destroy()
Return

Static Function LegFollUp()
Local aCor := {}
Local cCadastro:=STR0089//"Status Follow Up"

aAdd(aCor,{STR0090,STR0095})//"BR_VERDE"#"Efetuado"
aAdd(aCor,{STR0091,STR0096})//"BR_VERMELHO"#"Pendente - Em Atraso"
aAdd(aCor,{STR0092,STR0097})//"BR_CINZA"#"Cancelado"
aAdd(aCor,{STR0093,STR0098})//"BR_AMARELO"#"Pendente - Em Andamento"
aAdd(aCor,{STR0094,STR0099})//"BR_AZUL"#"Reagendado"

BrwLegenda(cCadastro,OemToAnsi(STR0100),aCor)//"Status"

Return

Static Function MenJur162(oObj, oLstPesq, nRow, nCol)
Local oMenu
Local oMenuItem := {}
Local cParams,cOptions
MENU oMenu POPUP OF oObj
aAdd( oMenuItem, MenuAddItem( STR0083,,, .T.,,,, oMenu, { ||RelCrys("F",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Follow-Up"
aAdd( oMenuItem, MenuAddItem( STR0084,,, .T.,,,, oMenu, { ||RelCrys("P",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Pauta Compromisso"
ENDMENU
ACTIVATE POPUP oMenu AT nRow, nCol
Return

/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa   ≥CoordX() ≥ Autor ≥ Marcos Kato                  ≥ Data ≥08/02/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao  ≥ Posiciona horizontal do Menu Popup                               ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function CoordX()
Local nRet := 130
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 320
EndIf
Return nRet


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa   ≥CoordY() ≥ Autor ≥ Marcos Kato                  ≥ Data ≥08/02/2010≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao  ≥ Posiciona vertical do Menu Popup                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/

Static Function CoordY()
Local nRet := 160
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 620
EndIf
Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurProc
FunÁ„o genÈrica para criaÁ„o do oModel com os campos correpondentes
ao tipo de assunto jurÌdico, follow up ou garantia.
Uso Geral.
@param  cCod           CÛdigo do assunto jurÌdico / follow up /garantia
@param  nOper          CÛdigo da operaÁ„o do Protheus
@Param       aObj                   Array com os Objetos de campos de filtro.
@Param       oLstPesq     Grid.
@Param  oCmbConfig       Combo que contÈm as configuraÁıes de Layout.
@Param  cRotina          Nome da Rotina que ser· aberta
 
@author ClÛvis Teixeira
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurProc(cCod,nOper,aObj,oLstPesq,oCmbConfig,cRotina)
Local lRet		:= .F.
Local lOK		:= .T.
Local nRet		:= 1
Local aShow		:= {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"},{.T.,Nil},{.T.,Nil}}
Local oM95
Local cNszCod 	:= ""
Local bOk 		:= {|| IIF(nOper == 3,cNszCod := oM95:GetValue("NSZMASTER","NSZ_COD"),), .T.}
Local bClose	:= .F.

Private cTipoAJ := IIF(nOper == 3 .And. oCmbConfig <> NIL, JurSetTAS(.T.), '')
Private cMsg    := STR0002 //"Visualizar"
Private cTipoAsJ:= ""

lPesquisa		:= .F.
bCadClose		:= Iif( nOper == 3 , cTipoAJ == '' , .F.) // Se estiver como true n„o podera cotinuar com o processamento de carregamento da tela
 
Default aObj	:= {}
Default oLstPesq:= NIL
 
If !bCadClose .And. !Empty(nOper)
	
	Do case
		Case nOper == 3
			cMsg := STR0003 //Incluir
		Case nOper == 4
			cMsg := STR0004 //Alterar
		Case nOper == 5
			cMsg := STR0005 //Excluir
	End Case
	
	If cRotina == "JURA095" //Caso abertura da tela de Processo
		
		If nOper == 3 .And. (cTipoAJ == '000' .Or. cTipoAJ == '')
			If cTipoAJ == '000'
				Alert(STR0014) //"ConfiguraÁ„o inv·lida ou perfil de pesquisa n„o est· vinculado a nenhum tipo de assunto jurÌdico. OperaÁ„o cancelada!"
			EndIf
			lOK := .F.
		Else
			If !cCod == NIL
				NSZ->(DBSetOrder(1))
				NSZ->(dbSeek( xFilial('NSZ') + cCod))
				If Empty(cTipoAJ)
					c162TipoAs := JurGetDados('NSZ', 1, xFilial('NSZ') + cCod, 'NSZ_TIPOAS')
				Else
					c162TipoAs := cTipoAJ
				Endif
			Else
				lOK := (nOper == 3)
				c162TipoAs := cTipoAJ
			EndIf
		EndIf
		
		cTipoAsJ := c162TipoAs
		
		If lOK
			INCLUI := (nOper==3)
			ALTERA := (nOper==4)
			If INCLUI
				oM95 := FWLoadModel( 'JURA095' )
				oM95:SetOperation( nOper )
				oM95:Activate()
			Else
				oM95 := Nil
			Endif
			//MsgRun(STR0015,STR0126,{|| nRet:=FWExecView(cMsg,cRotina, nOper,,{|| IIF(nOper == 4, , lRet:= .T.), lRet},,,aShow )}) //"Carregando..." e "Pesquisa de Processos"
			MsgRun(STR0015,STR0126,{|| nRet:=FWExecView(cMsg,cRotina, nOper,,{|| IIF(nOper == 4, , lRet:= .T.), lRet}, bOk ,,aShow,,,,oM95 )}) //"Carregando..." e "Pesquisa de Processos"
			
			If INCLUI .AND. nRet == 0
				If !Empty(cNszCod)
					//Se incluiu e foi criado um assunto jurÌdico, abrir o mesmo.
					JurProc(cNszCod,4,aObj,oLstPesq,oCmbConfig,cRotina)
				Endif
			Endif
		Endif
		
	ElseIf cRotina == "JURA106" //Caso abertura da tela de Follow Up
		
		JA162SetTAJ(cTipoAJ)
		
		If nOper == 3 .And. (cTipoAJ == '000' .Or. cTipoAJ == '')
			If cTipoAJ == '000'
				Alert(STR0014) //"ConfiguraÁ„o inv·lida ou perfil de pesquisa n„o est· vinculado a nenhum tipo de assunto jurÌdico. OperaÁ„o cancelada!"
			EndIf
			
		ElseIf nOper <> 3
			If cCod <> NIL .And. !Empty(cCod)
				DbSelectArea("NTA")
				NTA->(DBSetOrder(1))
				NTA->(dbSeek(JA162Assjur(oLstPesq,"NTA_FILIAL") +AVKEY(cCod,"NTA_COD")))
			Else
				lOk:= .F.
			EndIf
		EndIf
		
		cTipoAsJ := c162TipoAs
		
		If lOK
			INCLUI := (nOper==3)
			ALTERA := (nOper==4)
			MsgRun(STR0015,STR0088,{|| nRet:=FWExecView(cMsg,cRotina, nOper,,{|| IIF(nOper == 4, ,lOK := .T.), lOK })}) //"Carregando..." e "Pesquisa de Follow-Ups"
		EndIf
		
	ElseIf cRotina == "JURA098" //Caso abertura da tela de Garantia
		
		JA162SetTAJ(cTipoAJ)
		
		If nOper == 3 .And. (cTipoAJ == '000' .Or. cTipoAJ == '')
			If cTipoAJ == '000'
				Alert(STR0014) //"ConfiguraÁ„o inv·lida ou perfil de pesquisa n„o est· vinculado a nenhum tipo de assunto jurÌdico. OperaÁ„o cancelada!"
			EndIf
			lOK := .F.
		Else
			If !cCod == NIL .And. !Empty(cCod)
				NT2->(DBSetOrder(5))
				NT2->(dbSeek(JA162Assjur(oLstPesq,"NT2_FILIAL") + AVKEY(cCod, "NT2_COD") + AVKEY(oLstPesq:aCols[oLstPesq:NAT][getPosCmp("NT2_CAJURI")], "NT2_CAJURI")))
			Else
				lOK := (nOper == 3)
			EndIf
		EndIf
		
		cTipoAsJ := c162TipoAs
		
		If lOK
			
			INCLUI := (nOper==3)
			ALTERA := (nOper==4)
			
			MsgRun(STR0015,STR0087,{|| nRet:=FWExecView(cMsg,cRotina, nOper,,{|| IIF(nOper == 4,  , lRet:= .T.), lRet},,,aShow )}) //"Carregando..." e "Pesquisa de Garantias"
		Endif
		
		
	ElseIf cRotina == "JURA100" //Caso abertura da tela de Andamentos
		
		JA162SetTAJ(cTipoAJ)
		
		If nOper == 3 .And. (cTipoAJ == '000' .Or. cTipoAJ == '')
			If cTipoAJ == '000'
				Alert(STR0014) //"ConfiguraÁ„o inv·lida ou perfil de pesquisa n„o est· vinculado a nenhum tipo de assunto jurÌdico. OperaÁ„o cancelada!"
			EndIf
			lOK := .F.
		Else
			If !cCod == NIL .And. !Empty(cCod)
				NT4->(DBSetOrder(1))
				NT4->(dbSeek(JA162Assjur(oLstPesq,"NT4_FILIAL") +AVKEY(cCod,"NT4_COD")))
			Else
				lOK := (nOper == 3)
			EndIf
		EndIf
		
		cTipoAsJ := c162TipoAs
		
		If lOK
			
			INCLUI := (nOper==3)
			ALTERA := (nOper==4)
			
			MsgRun(STR0015,STR0124,{|| nRet:=FWExecView(cMsg,cRotina, nOper,,{|| IIF(nOper == 4,  , lRet:= .T.), lRet},,,aShow )}) //"Carregando..." e "Pesquisa de Andamentos"
		Endif
	EndIf
Endif

If !bCadClose
	lPesquisa := .T.
	
	If (lRet .Or. nOper == 4) .And. oLstPesq <> NIL .And. !IsIncallStack("JURA162")
		If !Empty(oLstPesq:aCols)
			Pesquisar(aObj, oLstPesq, ,oCmbConfig)
		EndIf
	EndIf
	
	If nRet==0
		lRet:=.T.
	Else
		lRet:=.F.
	Endif
EndIf


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J162Active
Retorna se a tela est· ativa

@author Jorge Luis Branco Martins Junior
@since 28/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J162Active()
Return lActive

//-------------------------------------------------------------------
/*/{Protheus.doc} J162GetPesq
Retorna se a tela est· ativa

@author Jorge Luis Branco Martins Junior
@since 28/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J162GetPesq(nTipo)
Local cPesq := ""
Local nAt   := 0
Local nLen  := Len(aConfPesq)

Default nTipo := 1

	If (Type("oCmbConfig") != "U")
		nAt := oCmbConfig:GetnAt()
	EndIf

	If J162Active()
		If nLen > 0 .And. (nAt > 0 .And. nAt <= nLen) .And. (nTipo == 1 .Or. nTipo == 2)
			cPesq := aConfPesq[nAt][nTipo]
		EndIf
	EndIf

Return cPesq

//-------------------------------------------------------------------
/*/{Protheus.doc} J162QryPesq(cSql, cTabPadrao, aManual)
FunÁ„o utilizada para montar a parte do FROM da consulta SQL de acordo 
com os campos escolhidos e a tabela padr„o informada.
Uso Geral.

@Param		cSQL Parte SELECT da query com o FROM da tabela padr„o
@Param		cTabPadrao	Tabela padr„o, Ex. NSZ, NT4, NTA e NT2
@Param		aManual	Tabelas obrigatÛrias que devem ser incluÌdas.
@Return	cRet	Consulta SQL completa.

@author AndrÈ Spirigoni Pinto
@since 10/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162QryPesq(cSql, cTabPadrao, aManual)
//METHOD JQryPesq(cSql, cTabPadrao, aManual) CLASS TJurPesquisa
Local cRet	:= ''
Local aTmp	:= {}
Local cTmp	:= ''
Local nCt
Local nPos := 1
Local nI
Local cTmpTabela
Local cTmpApelido
Local aSX9		:= {}
Local aTmpTab1	:= {}
Local aTmpTab2	:= {}
Local nCtr
Local cApTab1
Local cApTab2
Local aAllCampos := getAllCampos()
Local nTemp
Local aHeader := oLstPesq:getHeader()

Default aManual := {} //caso necess·rio incluir alguma tabela manualmente. pos1 - tabelapai, pos2 - tabelafilha, pos3 - apelido.

/*
	pos1 -> Tabela Pai
	pos2 -> Apelido Pai
	pos3 -> Tabela Filha
	pos4 -> Apelido
	pos5 -> Filtro
*/

//<- Valida tabelas manuais ->
For nCt := 1 to Len(aManual) 

	//valida tabela
	cTmpTabela  := Alltrim( RetSqlName(aManual[nCt][3]) )
	cTmpApelido := AllTrim( aManual[nCt][4] ) 
	
	If (At(cTmpTabela + " " + cTmpApelido,cRet) == 0 .And. cTmpTabela != cTabPadrao)//valida a tabela
			
		aSx9 := JURSX9(aManual[nCt][1],aManual[nCt][3])
		
		If  (Len(aSx9) <= 0)  //Tratamento de Erro por nao ter encontrado o relacionamento 

			//n„o È a primeira ocorrÍncia, assim, ser· preciso adicionar a tabela no sql
			cTmp += "         INNER JOIN "+cTmpTabela+" "+cTmpApelido+" ON " + CRLF
			cTmp += "                ( 1 = 2 ) " + CRLF 
				
		    Aviso(STR0038,STR0039 + CRLF + ; //"Mensagem de Erro"##"Tabela SX9 desatualizada! "
		          STR0040 + aAllCampos[nCt][6] + "," + aAllCampos[nCt][3] + ")." + CRLF + ; //"N„o encontrado o relacionamento dos alias ("
		          STR0041, {STR0042}) //"Nenhuma informaÁ„o ser· retornada!"##"Voltar"
		Else	

			aTmpTab1 := STRToArray(aSX9[1][1], '+')
			aTmpTab2 := STRToArray(aSX9[1][2], '+')
			
			//n„o È a primeira ocorrÍncia, assim, ser· preciso adicionar a tabela no sql
			cRet += "         LEFT JOIN "+cTmpTabela+" "+cTmpApelido+" ON " + CRLF
			cRet += "                ("
			
			For nCtr := 1 to Len(aTmpTab1)
				//Determina o apelido que deve ser usado. A funÁ„o IIF valida se a tabela È do tipo SA1, onde o nome do campo È A1_ por exemplo
				If IIf(At('_',Left(aTmpTab1[nCtr],3))>0,'S'+Left(aTmpTab1[nCtr],2),Left(aTmpTab1[nCtr],3)) == aManual[nCt][3]
					cApTab1 := aManual[nCt][4]
					cApTab2 := aManual[nCt][2]
				Else
					cApTab1 := aManual[nCt][2]
					cApTab2 := aManual[nCt][4]
				Endif
			
				cRet += IIF(Left(AllTrim(aTmpTab1[nCtr]),3)==cTabPadrao,AllTrim(aTmpTab1[nCtr]),cApTab1 + "." + AllTrim(aTmpTab1[nCtr])) + ;
				" = " + IIF(Left(AllTrim(aTmpTab2[nCtr]),3)==cTabPadrao,AllTrim(aTmpTab2[nCtr]),cApTab2 + "." + AllTrim(aTmpTab2[nCtr])) + " AND "
			Next nCtr
			
			cRet := Left(cRet,Len(cRet)-5) + CRLF
			cRet += "               AND "+ cTmpApelido +".D_E_L_E_T_ = ' ' " + CRLF
			
			//valida se existe filtro
			If !Empty(aManual[nCt][5])
				cRet += "               AND " + STRTRAN(AllTrim(aManual[nCt][5]),cTabPadrao+"001.","")
			Endif
			
			/*
			//filiais		
			cRet += "               AND "+ cApTab1 +"." + IIF(Left(cApTab1,1)=='S',SubStr(cApTab1,2,2),Left(cApTab1,3)) + "_FILIAL "
			
			cRet += "= '" + xFilial(Left(cApTab1,3))+"'" +  CRLF
			
			cRet += ")" + CRLF
			*/
			
			//<- Filiais ->
			If FWModeAccess(Left(cTmpTabela,3),1) == "C" .Or. FWModeAccess(Left(cTmpTabela,3),2) == "C" .Or. FWModeAccess(Left(cTmpTabela,3),3) == "C"
			
				cTmp += "               AND "+ cApTab1 +"." + IIF( Left(cApTab1,1)== 'S' , SubStr(cApTab1,2,2) , Left(cApTab1,3) ) + "_FILIAL "					
				cTmp += "='"+ FwxFilial(Left(cApTab1,3)) + "'"
				cTmp += " )" + CRLF
			Else
				cTmp += "               AND "+ cApTab1 +"." + IIF(Left(cApTab1,1)=='S',SubStr(cApTab1,2,2),Left(cApTab1,3)) + "_FILIAL "
				cTmp += " = "+ cApTab2 +"." + IIF(Left(cApTab2,1)=='S',SubStr(cApTab2,2,2),Left(cApTab2,3)) + "_FILIAL "
				cTmp += " )" + CRLF
			Endif
			
          cRet += cTmp  
          cTmp := '' 
       EndIf
       		
		aSX9 := {}
	Endif //valida tabela

Next

//Campos selecionados

For nCt := 1 to Len(aAllCampos)
	//valida tabela
	//valida se s„o os campos padrıes
	nTemp := aScan(aHeader,{|x| x[16] == aAllCampos[nCt][1]},2)
	
	If ( len(aAllCampos[nCt]) > 3 ) .And. (nTemp == 0 .Or. aHeader[nTemp][10] <> "V") //valida se o campo È virtual. 
	
		cTmpTabela := Alltrim(RetSqlName(aAllCampos[nCt][3]))
		cTmpApelido := AllTrim(aAllCampos[nCt][4])
		 
		If (At(cTmpTabela + " " + cTmpApelido,cRet) == 0 .And. cTmpTabela != cTabPadrao)//valida a tabela
				
			aSx9 := JURSX9( aAllCampos[nCt][6] , aAllCampos[nCt][3] )

			If  (Len(aSx9) <= 0)  //Tratamento de Erro por nao ter encontrado o relacionamento 
				//n„o È a primeira ocorrÍncia, assim, ser· preciso adicionar a tabela no sql
				cTmp += "         INNER JOIN "+cTmpTabela+" "+cTmpApelido+" ON " + CRLF
				cTmp += "                ( 1 = 2 ) " + CRLF
				
			    Aviso(STR0038,STR0039 + CRLF + ;  //"Mensagem de Erro"##"Tabela SX9 desatualizada! "
			          STR0040 + aAllCampos[nCt][6] + "," + aAllCampos[nCt][3] + ")." + CRLF + ; //"N„o encontrado o relacionamento dos alias ("
			          STR0041, {STR0042}) //"Nenhuma informaÁ„o ser· retornada!"##"Voltar"
			Else	
				aTmpTab1 := STRToArray(aSX9[1][1], '+')
				
				nPos := 1
				
				For nI := 1 to Len(aSx9)
					If Alltrim(aSX9[nI][2]) $ AllTrim(aAllCampos[nCt][5])
						nPos := nI
					EndIf
				Next
					
				aTmpTab2 := STRToArray(aSX9[nPos][2], '+')
				
				//n„o È a primeira ocorrÍncia, assim, ser· preciso adicionar a tabela no sql
				cTmp += "         LEFT JOIN "+cTmpTabela+" "+cTmpApelido+" ON " + CRLF
				cTmp += "                ("
				
				For nCtr := 1 to Len(aTmpTab1)
					//Determina o apelido que deve ser usado. A funÁ„o IIF valida se a tabela È do tipo SA1, onde o nome do campo È A1_ por exemplo
					If IIf(At('_',Left(aTmpTab1[nCtr],3))>0,'S'+Left(aTmpTab1[nCtr],2),Left(aTmpTab1[nCtr],3)) == aAllCampos[nCt][3]
						cApTab1 := aAllCampos[nCt][4]
						cApTab2 := aAllCampos[nCt][7]
					Else
						cApTab1 := aAllCampos[nCt][7]
						cApTab2 := aAllCampos[nCt][4]
					Endif
				
					cTmp += IIF(Left(AllTrim(aTmpTab1[nCtr]),3)==cTabPadrao,AllTrim(aTmpTab1[nCtr]),cApTab1 + "." + AllTrim(aTmpTab1[nCtr])) + ;
							" = " + IIF(Left(AllTrim(aTmpTab2[nCtr]),3)==cTabPadrao,AllTrim(aTmpTab2[nCtr]),cApTab2 + "." + AllTrim(aTmpTab2[nCtr])) + " AND "
				Next nCtr
				
				cTmp := Left(cTmp,Len(cTmp)-5) + CRLF
				
				cTmp += "               AND "+ cTmpApelido +".D_E_L_E_T_ = ' ' " + CRLF
				//valida se existe filtro
				If !Empty(aAllCampos[nCt][5])
					cTmp += "               AND " + STRTRAN(AllTrim(aAllCampos[nCt][5]),cTabPadrao+"001.","")
				Endif
				
				//<- Filiais ->
				If FWModeAccess(Left(cTmpTabela,3),1) == "C" .Or. FWModeAccess(Left(cTmpTabela,3),2) == "C" .Or. FWModeAccess(Left(cTmpTabela,3),3) == "C"
				
					cTmp += "               AND "+ cApTab1 +"." + IIF( Left(cApTab1,1)== 'S' , SubStr(cApTab1,2,2) , Left(cApTab1,3) ) + "_FILIAL "					
					cTmp += "='"+ FwxFilial(Left(cApTab1,3)) + "'"
					cTmp += " )" + CRLF
				Else
					cTmp += "               AND "+ cApTab1 +"." + IIF(Left(cApTab1,1)=='S',SubStr(cApTab1,2,2),Left(cApTab1,3)) + "_FILIAL "
					cTmp += " = "+ cApTab2 +"." + IIF(Left(cApTab2,1)=='S',SubStr(cApTab2,2,2),Left(cApTab2,3)) + "_FILIAL "
					cTmp += " )" + CRLF
				Endif
				
			EndIf
			
			aSX9 := {}
			
			If At(cApTab2+" ",cRet) == 0 .And. cApTab2 != cTabPadrao .And. cApTab1 != cTabPadrao //valida se a tabela do join ja existe.
				aAdd(aTmp,cTmp)
			Else
				cRet += cTmp
			Endif
			
			cTmp := ''
		Endif //valida tabela
	Endif //valida se È um campo padr„o
Next nCt

//<- Inclui os relacionamentos que devem ficar por ˙ltimo ->
For nCt := 1 to Len(aTmp)
	If At(aTmp[nCt],cRet) == 0
		cRet += aTmp[nCt]
	Endif
Next nCt


Return cSql + CRLF + cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} getPosCmp(cCampo)
FunÁ„o utilizada para retornar a posiÁ„o do campo do array de campos
montado com todos os campos do grid
Uso Geral.

@Param		cCampo Nome do campo
@Return	nRet	PosiÁ„o do mesmo no Array

@author AndrÈ Spirigoni Pinto
@since 10/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function getPosCmp(cCampo)
Local nRet := 0
Local aTemp := getAllCampos()

nRet := aScan(aTemp,{|aX| AllTrim(aX[1]) == AllTrim(cCampo)}) + 1 //Desconsidera a legenda

If cCampo == "NSZ_FILIAL" .And. aScan(aTemp,{|aX| AllTrim(aX[1]) == AllTrim(cCampo)}) == 0 
	nRet := 0 
Endif 

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} setCmpFull(aCampos)
FunÁ„o utilizada para armazenar a vari·vel aCampos de forma que ela
seja usada em outros lugares do fonte
Uso Geral.

@Param		cCampo Nome do campo
@Return	nRet	PosiÁ„o do mesmo no Array

@author AndrÈ Spirigoni Pinto
@since 10/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function setCmpFull(aCampos)
Local lRet := .T.
 
If Len(aCampos)>0
		_aCampGrid := aCampos
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} getAllCampos()
FunÁ„o utilizada para retornar a posiÁ„o do campo do array de campos
montado com todos os campos do grid
Uso Geral.

@Return	_aCampGrid Retorna o array

@author AndrÈ Spirigoni Pinto
@since 10/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function getAllCampos()
Return _aCampGrid

//-------------------------------------------------------------------
/*/{Protheus.doc} J162PaiAJur
FunÁ„o que retorna o tipo de assunto jurÌdico vinculado a pesquisa atual.

@Return CÛdigo do assunto jurÌdico vinculado a pesquisa.

@author AndrÈ Spirigoni Pinto
@since 21/02/14
@version 1.0
/*/
//-------------------------------------------------------------------

Function J162PaiAJur(cAssJur)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local cRet := "0"


BeginSql Alias cAliasQry
		SELECT NYB.NYB_COD, NYB.NYB_CORIG
		FROM %table:NYB% NYB 
		WHERE
		NYB.NYB_FILIAL = %xFilial:NYB% 
		AND NYB.%notDel%
		AND NYB.NYB_COD = %Exp:cAssJur%
EndSql

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())

	cRet := IIF(Empty((cAliasQry)->NYB_CORIG),(cAliasQry)->NYB_COD,(cAliasQry)->NYB_CORIG)
	(cAliasQry)->(DbSkip())

End

(cAliasQry)->(dbCloseArea())
RestArea(aArea)

Return cRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} J162WhenCp()
FunÁ„o utilizada para habilitar e desabilitar opÁıes da fila de 
impress„o quando o tipo de relatÛrio for DOT
Uso Geral.

@author Jorge Luis Branco Martins Junior
@since 29/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162WhenCp(cConf, oChkPag, oChkAnd, oChkGar, oCbAndCli, oCbAndUlt, oCBIntDat, lChkPag, lCheck, lChkGar, cCbAndCli, cCbAndUlt, oTGetQtd, cCBIntDat, oTGetDt1, oTGetDt2, oChkDoc, lChkDoc)
Local cRelat := Alltrim(JurGetDados("NQY", 1, xFilial("NQY")+ SubStr(cConf,1,TAMSX3('NQY_COD')[1]), "NQY_CRPT"))
Local lExt   := .F.

If NQR->(FieldPos('NQR_EXTENS')) > 0
	lExt := Alltrim(JurGetDados("NQR", 1, xFilial("NQR")+ SubStr(cRelat,1,TAMSX3('NQY_CRPT')[1]), "NQR_EXTENS")) == "2"
Endif	

oChkPag:lReadOnly   := lExt
oChkAnd:lReadOnly   := lExt
oChkGar:lReadOnly   := lExt
oCbAndCli:lReadOnly := lExt
oCbAndUlt:lReadOnly := lExt
oCBIntDat:lReadOnly := lExt
oCBIntDat:lReadOnly := lExt
oChkDoc:lReadOnly   := !lExt

If lExt
	lChkPag        := .T.
	lCheck         := .T.
	lChkGar        := .T.
	cCbAndCli      := STR0135 //"Todos"
	cCbAndUlt      := STR0136 //"N„o"
	oTGetQtd:Valor := AvKey("","NQY_COD")
	cCBIntDat      := STR0136 //"N„o"
	oTGetDt1:Valor := CToD("")
	oTGetDt2:Valor := CToD("")
Else
	lChkDoc        := .F.
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpRelDot(cUser, cThread, oLstFila, oPanel, oPanelPai, 
                              cCfgRelat, cRelDot, lChkDoc)

FunÁ„o para impress„o dos modelos de petiÁ„o em arquivo DOT

Uso Geral

@Param cUser     CÛdigo do usu·rio
@Param cThread   CÛdigo da Thread
@Param oLstFila  Listbox da Fila de Impress„o
@Param oPanel    Objeto contendo o panel da fila de impress„o
@Param oPanelPai Objeto contendo o panel da pesquisa de processo
@Param cCfgRelat CÛdigo do RelatÛrio
@Param cRelDot   RelatÛrio .DOT
@Param lChkDoc   Indica se haver· impress„o

@Return lRet	   Boolean

@author Jorge Luis Branco Martins Junior
@since 30/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ImpRelDot(cUser, cThread, oLstFila, oPanel, oPanelPai, cCfgRelat, cRelDot, lChkDoc)
Local aArea     := GetArea()
Local aAreaNSZ  := NSZ->( GetArea() )
Local lRet      := .T.
Local cAliasNYO := GetNextAlias()
Local cRelat    := ''
Local cTxt      := '' 
Local cQuery    := ''
Local cArq      := ''
Local nI        := 0
Local nCont     := 0
Local aVar      := {}
Local aTxt      := {}

	cRelat := Alltrim(JurGetDados("NQR", 1, xFilial("NQR")+ SubStr(cRelDot,1,TAMSX3('NQY_CRPT')[1]), "NQR_NOMRPT"))

	cQuery := " SELECT NYO_NOMVAR NOMVAR, NYO_FLAG FLAG"+ CRLF
	cQuery +=     " FROM "+RetSqlName("NYO")+" NYO "+ CRLF
	cQuery +=   " WHERE NYO_FILIAL = '"+xFilial("NYO")+"' " + CRLF 
	cQuery +=     " AND NYO.D_E_L_E_T_ = ' ' " + CRLF
	cQuery +=     " AND NYO.NYO_CODCON = '" + cCfgRelat + "' " + CRLF

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNYO,.T.,.T.)
	
	(cAliasNYO)->( dbGoTop() )
	
	If Len(oLstFila:aCols) > 0
			 
		While !(cAliasNYO)->( EOF() )
			For nI := 1 to Len(oLstFila:aCols)
				If (cAliasNYO)->FLAG == "1"
					aadd(aVar, {(Alltrim((cAliasNYO)->NOMVAR)), "", GetListaImp(oLstFila,"NQ3_CAJURI",nI)})
				ElseIf (cAliasNYO)->FLAG == "2"
					aadd(aTxt, {(Alltrim((cAliasNYO)->NOMVAR)), "", GetListaImp(oLstFila,"NQ3_CAJURI",nI)})
				EndIf
			Next				
			(cAliasNYO)->(DbSkip())
		End

		If Len(aTxt) > 0
			For nI := 1 to Len(aTxt)
				cTxt := J162Memo(2, "NYM", aTxt[nI][1])
				DbSelectArea("NSZ")
				NSZ->(DBSetOrder(1))
				NSZ->(dbGoTop())
				NSZ->(DBSeek(xFILIAL('NSZ') + aTxt[nI][3]))				
				aTxt[nI][2] := JA162TrTxt(cTxt)
			Next
		EndIf
	
		If Len(aVar) > 0
			For nI := 1 to Len(aVar)
				NSZ->(DBSetOrder(1))
				NSZ->(dbGoTop())
				NSZ->(DBSeek(xFILIAL('NSZ') + aVar[nI][3]))
				aVar[nI][2] := JA162TrTxt(aVar[nI][1], 1)
			Next
		EndIf

	EndIf

	(cAliasNYO)->( dbcloseArea() )

If Len(oLstFila:aCols) > 0
	For nI := 1 to Len(oLstFila:aCols)
		cArq := J162RelDot(cRelat, aTxt, aVar, oLstFila, nI, cArq, lChkDoc) //Chamada da funÁ„o de impress„o do relatÛrio
	Next
EndIf

If !Empty(AllTrim(cArq))
	If Len(oLstFila:aCols) == 1
		ApMsgInfo( 'Foi emitido 1 documento.' )
	ElseIf Len(oLstFila:aCols) > 1
		ApMsgInfo( 'Foram emitidos ' + AllTrim(Str(Len(oLstFila:aCols))) + ' documentos.' )
	EndIf

	DelAllReg(cUser, cThread, oLstFila, oPanel, oPanelPai) //Limpa Fila de Impress„o
EndIf

RestArea(aAreaNSZ)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J162Memo
Rotina que trata campo tipo MEMO

@author Jorge Luis Branco Martins Junior
@since 30/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162Memo(nTipo, cTabela, cNome)
Local aArea     := GetArea()
Local cVlrCampo := NIL
Local cQuery    := ""
Local nRecno    := 0
Local cAlias    := GetNextAlias()

	cQuery += "SELECT R_E_C_N_O_ TABRECNO "
	cQuery += "  FROM "+ RetSqlName( cTabela ) + " " + cTabela
	cQuery += " WHERE "+cTabela+"_FILIAL = '" + xFilial( cTabela ) + "' "
	cQuery += "   AND "+cTabela+"_NOME = '" + cNome + "' "
	cQuery += "   AND "+cTabela+".D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	(cAlias)->( dbGoTop() )
	
	While !(cAlias)->( EOF() )
		nRecno := (cAlias)->TABRECNO
		(cAlias)->(DbSkip())
	End

	(cAlias)->( dbcloseArea() )
	
	If nTipo == 2
		If  nRecno > 0
			NYM->( dbGoTo( nRecno ))
			cVlrCampo := NYM->NYM_TEXTO
		EndIf
	ElseIf nTipo == 1
		If  nRecno > 0
			NYN->( dbGoTo( nRecno ))
			cVlrCampo := NYN->NYN_FORM
		EndIf
	EndIf
	
	RestArea(aArea)

Return cVlrCampo

//-------------------------------------------------------------------
/*/{Protheus.doc} JA162TrTxt
Rotina que trata texto e suas variaveis para montagem do relatorio DOT

@author Jorge Luis Branco Martins Junior
@since 30/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA162TrTxt(cTxt, nTipo)
Local cTexto  := ""
Local cTexto2 := ""
Local cVar    := "" // VARIAVEL
Local cStrVar := "" // @#VARIAVEL#@
Local cForm   := "" // FORMULA DA VARIAVEL
Local cCont   := "" // CONTEUDO DE RETORNO APOS EXECUCAO DA FORMULA
Local nIni    := 1
Local xRetForm

Default nTipo := 0 // 0 -> Indica que se trata de tratamento de texto que contÈm variaveis.
                   // 1 -> Indica tratamento de uma vari·vel
If nTipo == 0
	While RAT("#@", cTxt) > 0
		cVar     := SUBSTR(cTxt,AT("@#", cTxt) + 2,AT("#@", cTxt) - (AT("@#", cTxt) + 2))
		cStrVar  := SUBSTR(cTxt,AT("@#", cTxt), (AT("#@", cTxt)+ 2)-AT("@#", cTxt) )
		cForm    := ALLTRIM(JURGETDADOS("NYN", 1, xFilial("NYN")+AllTrim(cVar), "NYN_FORM"))
		xRetForm := EVAL( &( '{|| '+cForm+ " }" ) ) 
		cTxt     := SUBSTR(cTxt, 1,AT("@#", cTxt)-1) + ALLTRIM(xRetForm) + SUBSTR(cTxt, AT("#@", cTxt)+2)
	End
Else
		cForm    := ALLTRIM(JURGETDADOS("NYN", 1, xFilial("NYN")+AllTrim(cTxt), "NYN_FORM"))
		cTxt     := ALLTRIM(EVAL( &( '{|| '+cForm+ " }" ) )) 
EndIf

Return cTxt

//-------------------------------------------------------------------
/*/{Protheus.doc} J162RelDot
Rotina que emite relatÛrio .DOT

@author Jorge Luis Branco Martins Junior
@since 03/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162RelDot(cRelat, aTxt, aVar, oLstFila, nCont, cPath, lChkDoc)
Local oWord
Local nI := 0
Local cExtens  := "Arquivo DOC | *.doc"
//Local cPathDot := SuperGetMV('MV_JPATHDO',, 'C:\')
Local cfCajur	 := GetListaImp(oLstFila,"NQ3_CAJURI",nCont)
Local cCliente := JurGetDados("NSZ",1,XFILIAL("NSZ")+cfCajur, "NSZ_CCLIEN")
Local cLoja    := JurGetDados("NSZ",1,XFILIAL("NSZ")+cfCajur, "NSZ_LCLIEN")
Local cCaso    := JurGetDados("NSZ",1,XFILIAL("NSZ")+cfCajur, "NSZ_NUMCAS")
Local cArq     := ""//cGetFile(cExtens,"Salvar como",,'C:\',.F., GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)

Default cPath := ""

If Empty(AllTrim(cPath))
	cArq := cGetFile(cExtens,STR0129,,'C:\',.F., GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE) //"Salvar como"
Else
	cArq := cPath
EndIf

If !Empty(AllTrim(cArq))
	
	cFileDot := GetSrvProfString("StartPath", "\undefined") + ALLTRIM(cRelat) +'.dot'
	
	If !File( cFileDot )
		ApMsgAlert( STR0130, 'xxx' ) //'Modelo de integraÁ„o com MS-Word (.DOT) n„o encontrado.'
		Return NIL
	EndIf
	
	// Joga o .DOT para o diretorio TEMP da maquina do usuario para executar
	cTempPath := GetTempPath()
	cTempPath += IIf( Right( AllTrim( cTempPath ) , 1 ) <> '\' , '\', '' )
	
	cFileDotTmp := cTempPath + ExtractFile( cFileDot )
	
	If File( cFileDotTmp )
		If FErase( cFileDotTmp ) < 0
			ApMsgAlert( STR0131, 'xxx' ) //'N„o foi possÌvel deletar o arquivo de modelo do MS-Word (.DOT) da pasta tempor·ria '
			Return NIL
		EndIf
	EndIf
	
	If !CpyS2T( cFileDot, cTempPath )
		ApMsgAlert( STR0132, 'xxx' ) //'N„o foi possÌvel transferir para pasta tempor·ria o arquivo de modelo do MS-Word (.DOT)'
		Return NIL
	EndIf
	
	If oWord <> NIL
		If SubStr( Trim( oApp:cVersion ) , 1, 3 ) == 'MP8'
			OLE_CloseLink( oWord , .F. )
		Else
			OLE_CloseLink( oWord )
		EndIf
	EndIf
	
	oWord := OLE_CreateLink( 'TMsOleWord97' )
	
	//Abre o arquivo e ajusta as suas propriedades
	//OLE_OpenFile( oWord, cFileDot, .T. )
	OLE_NewFile( oWord, cFileDotTmp )
	OLE_SetProperty( oWord, oleWdVisible,   .F. )
	OLE_SetProperty( oWord, oleWdPrintBack, .T. )
	//OLE_SetProperty( oWord, oleWdWindowState, 'MAX' )
	
	For nI := 1 to Len(aTxt)
		If cfCajur == aTxt[nI][3]
			OLE_SetDocumentVar( oWord, aTxt[nI][1], aTxt[nI][2] )
		EndIf
	Next
	For nI := 1 to Len(aVar)
		//If ocfCajur == aVar[nI][3]
		If cfCajur == aVar[nI][3]
			OLE_SetDocumentVar( oWord, aVar[nI][1], aVar[nI][2] )
		EndIf
	Next
	OLE_UpdateFields(oWord)
	
	If lChkDoc
		OLE_PrintFile( oWord, "ALL",,, 1 )
	EndIf
	
	//OLE_SaveFile ( oWord ) 
	OLE_SaveAsFile ( oWord, cArq+cRelat+"_"+cCliente+"_"+cLoja+"_"+cCaso+"_"+cfCajur+".doc" )
	
	OLE_CloseFile( oWord )
	OLE_CloseLink( oWord )

EndIf

Return cArq

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetESC
FunÁ„o que verifica os escritÛrios jurÌdicos que o usu·rio esta
habilitado a incluir processo.
Uso Geral.

@Return cEscritorio  Lista de Escritorios permitidos separados por vÌrgula (,).
 
@author Antonio Carlos Ferreira
@since 27/01/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurSetESC()
Local aArea 		:= GetArea()
Local cAliasQry	:= GetNextAlias()
Local cEscritorio	:= ''
Local cCodPart 	:= __CUSERID
Local cPesq    	:= J162GetPesq() 

If !Empty(cCodPart) .And. !Empty(cPesq)

	BeginSql Alias cAliasQry

		SELECT NYK.NYK_CESCR
		FROM %table:NYK% NYK, %table:NVK% NVK
		WHERE NVK.NVK_CPESQ  = %Exp:cPesq%
		AND NVK.NVK_CUSER  = %Exp:cCodPart%
		AND NYK.NYK_CCONF = NVK.NVK_COD
		AND NYK.NYK_FILIAL = %xFilial:NYK%
		AND NVK.NVK_FILIAL = %xFilial:NVK%
		AND NYK.%notDel%
		AND NVK.%notDel%

	EndSql

	dbSelectArea(cAliasQry)
	(cAliasQry)->(DbgoTop())

	While !(cAliasQry)->( EOF())

		cEscritorio += If(Empty(cEscritorio),"'",",'") + (cAliasQry)->NYK_CESCR + "'"
		(cAliasQry)->(DbSkip())

	EndDo
	
	(cAliasQry)->( dbcloseArea() )

EndIf

RestArea(aArea)

Return cEscritorio

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuCorr
Monta o menu de opÁıes de correÁ„o monet·ria


@author AndrÈ Spirigoni Pinto
@since 09/06/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuCorr(oLstPesq, oObj, aTables)
Local oMenu
Local oMenuItem	 := {}

MENU oMenu POPUP of oObj
	aAdd(oMenuItem, MenuAddItem(STR0036,,, .T.,,,,oMenu,{||	JA162BCorr(oLstPesq,aTables,val(GetTPPesq()),.F.)},,,,,{||.T.} )) //"CorreÁ„o Monet·ria"
	aAdd(oMenuItem, MenuAddItem(STR0152,,, .T.,,,,oMenu,{||	JA162BCorr(oLstPesq,aTables,val(GetTPPesq()),.T.)},,,,,{||.T.} )) //"Rec·lculo"
										
ENDMENU
	
Activate POPUP oMenu AT 0, 20 of oObj

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J162ObPar()
FunÁ„o para obter par‚metro quando o controle dos campos a serem 
exibidos no relatÛrio depende da configuraÁ„o de campos do assunto
jurÌdico

Uso Geral
@Param cCampo    Campo ser verificado
@Param cAssJur   Tipo de Assunto JurÌdico

@Return cParam	

@author Jorge Luis Branco Martins Junior
@since 10/12/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162ObPar(cCampo, cAssJur)
Local aArea      := GetArea()
Local aAreaNUZ   := NUZ->( GetArea() )
Local cAssJurOri := ''
Local cParam     := ''
Local cTabCpo    := ''
Local cTabelas   := 'NSZ|NTA|NT4'
Local cTabSec    := 'NUQ|NT9|NYP|NXY|NYJ'

Default cCampo  := ''
Default cAssJur := ''

	If !Empty(cCampo) .And. !Empty(cAssJur) 

		cTabCpo := SubStr(cCampo,1,3)
		
		If cTabCpo $ cTabelas .Or. cTabCpo $ cTabSec

			NYC->( dbSetOrder( 1 ) )
	
			If cTabCpo $ cTabelas .Or. ( cTabCpo $ cTabSec .And. (NYC->( dbSeek( xFilial( 'NYC' ) + cAssJur + PadR( cTabCpo, 10 ) ) ) ) )

				If cAssJur > '050'
					cAssJurOri := JurGetDados("NYB",1,XFILIAL("NYB")+cAssJur, "NYB_CORIG")
				EndIf

				NYD->( dbSetOrder( 1 ) )

				If (cAssJur > '050' .AND. (NYD->( dbSeek( xFilial( 'NYD' ) + cAssJur + PadR( cCampo, 10 ) ) ) ) )
					cParam := 'N'
				Else
					NUZ->( dbSetOrder( 1 ) )
					If ( !(X3Obrigat( PadR( cCampo, 10 ) ) ) )
						If !( cAssJur > '050' .AND. NUZ->( dbSeek( xFilial( 'NUZ' ) + cAssJurOri + PadR( cCampo, 10 ) ) ) ) 
							If !( NUZ->( dbSeek( xFilial( 'NUZ' ) + cAssJur + PadR( cCampo, 10 ) ) ) )
								cParam := 'N'
							Else
								cParam := NUZ->NUZ_DESCPO
							EndIf
						Else
							cParam := NUZ->NUZ_DESCPO
						EndIf
					EndIf
				EndIf

			Else
				cParam := 'N'
			EndIf

		EndIf

	EndIf	

RestArea( aAreaNUZ )
RestArea( aArea )

Return cParam

//-------------------------------------------------------------------
/*/{Protheus.doc} J162TabExc
Verifica se h· alguma tabela passada por par‚metros Exclusiva.

@param  aTabExclus   Array com relaÁ„o de tabelas a serem verificadas.
@return .T. Se alguma tabela informada como par‚metro for excluiva /  .F. se nenhuma tabela passada como par‚metro for excluiva.
@author Julio de Paula Paz
@since 15/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162TabExc(aTabExclus)
Local lRet := .F.
Local nI

Begin Sequence
   For nI := 1 To Len(aTabExclus)
       If FWModeAccess(aTabExclus[nI],1) == "E" .Or. FWModeAccess(aTabExclus[nI],2) == "E" .Or. FWModeAccess(aTabExclus[nI],3) == "E" 
          lRet := .T.
          Break
       EndIf
   Next
End Sequence

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J162VlTsFila

Verifica se ao incluir TODOS os processos
na fila de impress„o, se h· algum tipo de assunto diferente do 1∫ tipo encontrado
no grid. 

@param  oLstPesq   Objeto do grid de processos
@return 	.T. N„o h· tipo de assuntos juridicos diferentes 
			.F. Existe tipo de assuntos j˙rÌdicos diferentes
@author Rafael Rezende Costa
@since 14/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J162VlTsFila(oLstPesq)
Local lRet := .T.
Local cAssJur := ''
Local cTmpAssJur := ''
Local nI

If oLstPesq:aCols != Nil .And. Len(oLstPesq:aCols) > 1
	For nI := 1 To Len(oLstPesq:aCols)
		// primeiro tipo de assunto jurÌdico localizado no grid
		cAssJur := JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI)
		
		If nI > 1
			cTmpAssJur := JA162Assjur(oLstPesq, "NSZ_TIPOAS",nI -1)
			
			If cTmpAssJur != cAssJur	// Compara os tipos de assuntos jur. no grid
				lRet := .F.
				JurMsgErro(STR0063) //'N„o È possivel incluir processos de assunto juridicos diferentes na fila de impress„o.'
				EXIT
			EndIf
		EndIf
		
	Next nI
EndIf
	
Return lRet