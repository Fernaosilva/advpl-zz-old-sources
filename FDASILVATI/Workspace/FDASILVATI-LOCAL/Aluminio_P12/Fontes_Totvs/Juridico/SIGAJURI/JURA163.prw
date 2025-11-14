#INCLUDE "JURA163.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE INCLUIR    1
#DEFINE ALTERAR    2
#DEFINE EXCLUIR    3
#DEFINE SALVAR     4
#DEFINE CANCELAR   5
#DEFINE VISUALIZAR 6
#DEFINE UP	   	   1
#DEFINE DOWN       2
#DEFINE LEFT	   3
#DEFINE RIGHT      4
                          
Static lAddRef   := .F.              
//Utilização de variável static para não utilizar a função FWAliasInDic a cada validação, comprometendo a performance das rotinas
Static lNY2InDic := Nil
Static lNYKInDic := Nil
Static lNYLInDic := Nil
Static lActive   := .F.
Static oCmbConfig
Static aConfPesq	:= {}


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA163
Configuração da Pesquisa de Processos

@author Felipe Bonvicini Conti
@since 04/09/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function JURA163()
Local oDlg
Local aObj := {}
Local nSelect := 0
Local aSize
Local nI, aTables := JURRELASX9('NSZ', .F.)
Local lRet := FWAliasInDic("NYB")

Private lPesquisa := .T.

If !lRet
	JurMsgErro(STR0081) //"É necessário rodar o pacote de atualização do chamado TPCJNI, devido a nova estrutura de tipos de assuntos jurídicos. Verifique no portal do cliente."
Else

	If JurTabEmpt('NVG') .And. JurTabEmpt('NVH')
		Processa( {|| JurCpoPesq() } , STR0082, STR0083, .F. ) // 'Aguarde', 'Gerando...'
	EndIf

	If JurTabEmpt('NYB') .Or. JurTabEmpt('NYC') .Or. JurTabEmpt('NVJ') .Or. JurTabEmpt('NUZ') .OR. JurTabEmpt('NYD')
		Processa( {|| JurLoadAsJ() } , STR0082, STR0083, .F. ) // 'Aguarde', 'Gerando...'
	EndIf

	//JAjuNUQNYJ()

	JA158AjPsq()
	//JA158AjRef()
	JA158AAsj()
	JA158ANmCp()
	
	INCLUI := .F. // Serve para o REGTOMEMORY da 'NVK'
	ALTERA := .T. //   "     "         "           "
	
	aSize := FwGetDialogSize( oMainWnd )
	REGTOMEMORY('NVH', .F.)
	REGTOMEMORY('NVK', .T.,,.F.)
	
	For nI := 1 to LEN(aTables)
	  REGTOMEMORY(aTables[nI],.T.,,.F.)
	Next
	
	lActive := .T.
	
	DEFINE MSDIALOG oDlg TITLE STR0007 FROM aSize[1], aSize[2] TO aSize[3], aSize[4] OF oDlg PIXEL //"Configuração da Pesquisa"
	
	ACTIVATE MSDIALOG oDlg CENTER ON INIT ( JA163Dlg(oDlg) )
	
	lActive := .F.

Endif



Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} JA163Dlg
Redenrização da tela de configuração Pesquisas

@author Felipe Bonvicini Conti
@since 04/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static function JA163Dlg(oDlg)
Local oPnlLPesq, oPnlRPesq, oPnlRPesqC, oPnlRPesqR, oGet/*, oGetC*/
Local oPnlLPesqC, oPnlLPesqR, oPnlLPesqS
Local oPnlCpoLst, oPnlCpoSRL, oPnlCpoSRR, oSplCampo, oSplCampoL
Local oSplCampoR, oDescTable, oListTable, oDescCampo, oListCampo
Local oPnlLCampo, oPnlRCampo, nIDTable, nIDCampo, oLstNVH, aListaHC
Local oPnlCposC, oPnlCposR, oPnlLista, oEnchoice, oBar
Local oCmbLstTp, oBtnNova, oBtnCancel, oBtnSalvar, oBtnApagar, oBtnClear, oBtnSair, oBtnGrid
Local oFld, aDadosCmps, oCmbCampos, oBtnAdd, oBtnDel, oBtnDelAll
Local oBtnAddAll, oDescInfo, cDescCampo, aDesCampos
Local cDescConf := CriaVar('NVG_DESC', .F.)
//Local cCodPesq 	:= CriaVar('NVG_CPESQ', .F.)
Local oPnlRelaC, oPnlRelaR, oPnlRelLst
Local oEnchoNVK, oLstNVK, oBarRela, aBtnBarRel
Local aObj := {}
Local nSelect := 0

Local aPosTela  := {}
Local aDescConf := ""

Local nClickNVH, oDescSetas, oBtnTop, oBtnLeft, oBtnRight, oBtnDown
Local oSubCpoRRL, oSubCpoRRR, oDescDet, oDescObs
Local oBrowse
Local nWidth, nHeight
Local cTextHtml

Local lNewCfg	:= .F.


oFld := TFolder():New( 0, 0, , , oDlg,,,, .T., , 200, 200 )
oFld:Align := CONTROL_ALIGN_ALLCLIENT
oFld:AddItem(STR0076) //"&Principal"
oFld:AddItem(STR0008) //"&Configura Pesquisa"
oFld:AddItem(STR0009) //"&Configura Campo"
oFld:AddItem(STR0010) //"&Relaciona Pesquisa"
oFld:nOption := 1        
oFld:nCLRPANE:= RGB(255,255,255)
oFld:bChange := {|x| IIF(x==2 , RefCmbCampos(oCmbLstTp,@aDadosCmps, @aDesCampos, oCmbCampos, @aObj), IIF(x==3,oLstNVH:goTop(),)  )}  ////Atualiza o combo de campos

//************************************************************ Aba Principal *****************************************************************

oFld:aDialogs[1]:ReadClientCoors(.T.,.T.)
//nWidth		:= ( oFld:aDialogs[3]:nWidth  / 2 ) 
//nHeight		:= ( oFld:aDialogs[3]:nHeight / 2 )  * 95 / 100  //95% da altura
oPnlRelaP	:= tPanel():New(0,0,'',oFld:aDialogs[1],,,,,,0,0)
oPnlRelaP:Align 	:= CONTROL_ALIGN_ALLCLIENT
oBrowsePrincipal:= FWMBrowse():New()
oBrowsePrincipal:SetAlias('NYB')
oBrowsePrincipal:SetOwner(oPnlRelaP)
oBrowsePrincipal:SetMenuDef( 'JURA158' )
oBrowsePrincipal:SetLocate()
oBrowsePrincipal:SetWalkThru(.F.)
oBrowsePrincipal:SetAmbiente(.F.)	
oBrowsePrincipal:ForceQuitButton(.T.)	
oBrowsePrincipal:Activate()

//************************************************************ Fim Aba Principal ****************************************************************


//************************************************************ Configura Pesquisa *****************************************************************
oPnlLPesq := tPanel():New(0,0,'',oFld:aDialogs[2],,,,,,0,0)
oPnlLPesq:nWidth := 100
oPnlLPesq:Align := CONTROL_ALIGN_LEFT
oPnlLPesq:nCLRPANE := RGB(240,240,240)

oPnlRPesq := tPanel():New(0,0,'',oFld:aDialogs[2],,,,,,0,0)
oPnlRPesq:Align := CONTROL_ALIGN_ALLCLIENT
oPnlRPesq:nCLRPANE := RGB(255,255,255)

oPnlRPesqC := tPanel():New(0,0,'',oPnlRPesq,,,,,,0,0)
oPnlRPesqC:nHeight := 25
oPnlRPesqC:Align := CONTROL_ALIGN_TOP
oPnlRPesqC:nCLRPANE := RGB(240,240,240) 

oPnlRPesqR := TScrollArea():New(oPnlRPesq,0,0,0,0,.T.,.T.,.T.)
oPnlRPesqR:Align := CONTROL_ALIGN_ALLCLIENT
oPnlRPesqR:nCLRPANE := RGB(255,255,255)      
oPnlRPesqR:ReadClientCoors(.T.,.T.)

oPnlLPesqR := tPanel():New(0,0,'',oPnlRPesqR,,,,,,0,0)
oPnlLPesqR:nHeight := oPnlRPesqR:nHeight
oPnlLPesqR:nWidth  := oPnlRPesqR:nWidth
oPnlRPesqR:SetFrame( oPnlLPesqR )     
oPnlLPesqR:nCLRPANE := RGB(255,255,255) 

oPnlLPesqC := tPanel():New(0,0,'',oPnlLPesq,,,,,,0,0)
oPnlLPesqC:nHeight := 205
oPnlLPesqC:Align := CONTROL_ALIGN_TOP
oPnlLPesqC:nCLRPANE := RGB(240,240,240)

oPnlLPesqS := tPanel():New(0,0,'',oPnlLPesq,,,,,,0,0)
oPnlLPesqS:nHeight := 80
oPnlLPesqS:Align := CONTROL_ALIGN_TOP
oPnlLPesqS:nCLRPANE := RGB(240,240,240)  


//*************** Panel Botôes (oPnlLPesqC) *******************
//oDescSetas := tSay():New(1,1, {|| "Pesquisa" },oPnlLPesqS,,,,,,.T.,,,0,10) 
//oDescSetas:Align := CONTROL_ALIGN_TOP
//oDescSetas:lWordWrap  	:= .T.
//oDescSetas:lTransparent := .T.

//oGetC := TGet():New(10,10,{|u| if(Pcount()>0, cCodPesq := u, cCodPesq)},;
//									 oPnlLPesqC,10,10,,,,,,,,.T.,,,,,,,.T.,,,'cCodPesq')
//oGetC:Align := CONTROL_ALIGN_TOP
//oGetC:lVisible := .F.


//*************** Panel Botôes (oPnlLPesqC) *******************
oGet := TGet():New(10,10,{|u| if(Pcount()>0, cDescConf := u, cDescConf)},;
									 oPnlLPesqC,10,10,,,,,,,,.T.,,,,,,,,,,'cDescConf')
oGet:Align := CONTROL_ALIGN_TOP
oGet:lVisible := .F.

//<- Combo de lista de tipos: 1 - Processo / 2 - Follow-Up / 3 - Garantia / 4 - Andamentos
oCmbLstTp := TJurCmbBox():New(10,10,10,10,oPnlLPesqC,LstPesq("A"),{||J163LstTpChange(oCmbConfig, oCmbCampos, oCmbLstTp, @aDadosCmps, @aDesCampos)})

oCmbLstTp :SetAlign(CONTROL_ALIGN_TOP)
aDescConf := GetNomesConf(oCmbLstTp)

oCmbConfig := TJurCmbBox():New(30,10,10,10,oPnlLPesqC,GetNomesConf(oCmbLstTp),;
										{|| RefazTela(aObj, oBtnDelAll, oBtnAdd, oCmbCampos, oCmbConfig,oCmbLstTp, @lNewCfg)  })
oCmbConfig:SetAlign(CONTROL_ALIGN_TOP)


oBtnNova := tButton():New(10,10,STR0001,oPnlLPesqC,{|| RefCmbCampos(oCmbLstTp,@aDadosCmps, @aDesCampos, oCmbCampos, @aObj) ,;
												       NovaConf(oGet, oCmbConfig, oCmbLstTp), lNewCfg := .T. },10,10,,,,.T.,,,,{|| !lNewCfg } /* When  */)


oBtnNova:Align := CONTROL_ALIGN_TOP

oBtnCancel := tButton():New(10,10,STR0002,oPnlLPesqC,{|| CancelConf(oGet,oCmbConfig, oCmbLstTp, oBtnDelAll:bAction), AtuCmbConfig(oCmbConfig,oCmbLstTp), lNewCfg := .F. },10,10,,,,.T.) //"Cancelar"
oBtnCancel:Align := CONTROL_ALIGN_TOP


oBtnSalvar := tButton():New(10,10,STR0003,;
				oPnlLPesqC,;
				{|| Eval({|| Processa({|| lNewCfg := !SalvaConf(oGet, aPosTela, aObj, oCmbConfig:aItems[oCmbConfig:GetnAt()],oCmbLstTp) ,;
					AtuCmbConfig(oCmbConfig,oCmbLstTp)},STR0033)}) },;
				10,10,,,,.T.) //"Salvar"
													     

oBtnSalvar:Align := CONTROL_ALIGN_TOP

oBtnApagar := tButton():New(10,10,STR0004,oPnlLPesqC,;
													  {||ApagaConf(oCmbConfig:aItems[oCmbConfig:GetnAt()],.F.),;
													  AtuCmbConfig(oCmbConfig,oCmbLstTp)},10,10,,,,.T.) //"Apagar"
oBtnApagar:Align := CONTROL_ALIGN_TOP

oBtnGrid := tButton():New(10,10,STR0074,oPnlLPesqC,{|| JCall160(oCmbLstTp)},10,10,,,,.T.) //"Grid"
oBtnGrid:Align := CONTROL_ALIGN_TOP

oBtnClear := tButton():New(10,10,STR0005,oPnlLPesqC,{|| LimpaPesq(aObj)},10,10,,,,.T.) //"Limpar"
oBtnClear:Align := CONTROL_ALIGN_TOP

oBtnSair := tButton():New(10,10,STR0006,oPnlLPesqC,{|| oDlg:End()},10,10,,,,.T.) //"Sair"
oBtnSair:Align := CONTROL_ALIGN_TOP

RefazScroll(@oPnlLPesqR,oCmbLstTp,oCmbConfig,@aObj)

//*************** Fim Panel Botôes (oPnlLPesqC) ***************

//*************** Panel Setas (oPnlLPesqS) *******************
oDescSetas := tSay():New(1,1, {|| STR0077 },oPnlLPesqS,,,,,,.T.,,,0,10) //"Movimenta campos:"  
oDescSetas:Align := CONTROL_ALIGN_TOP
oDescSetas:lWordWrap  	:= .T.
oDescSetas:lTransparent := .T.
oBtnTop   := TBtnBmp2():New(0,0,10,20,"UP",,,,{|| MoveCampo(@aPosTela, @aObj, nSelect, UP)},oPnlLPesqS,,,.T.)
oBtnLeft  := TBtnBmp2():New(0,0,30,10,"LEFT",,,,{|| MoveCampo(@aPosTela, @aObj, nSelect, LEFT)},oPnlLPesqS,,,.T.)
oBtnRight := TBtnBmp2():New(0,0,30,10,"RIGHT",,,,{|| MoveCampo(@aPosTela, @aObj, nSelect, RIGHT)},oPnlLPesqS,,,.T.)
oBtnDown  := TBtnBmp2():New(0,0,10,20,"DOWN",,,,{|| MoveCampo(@aPosTela, @aObj, nSelect, DOWN)},oPnlLPesqS,,,.T.)
oBtnTop:Align   := CONTROL_ALIGN_TOP
oBtnDown:Align  := CONTROL_ALIGN_BOTTOM
oBtnLeft:Align  := CONTROL_ALIGN_LEFT
oBtnRight:Align := CONTROL_ALIGN_RIGHT
//*************** Fim Panel Setas (oPnlLPesqS) ***************

//*************** Panel Cabeçalho (oPnlRPesqC) ***************

AtualizaCPOS(oCmbLstTp,@aDadosCmps, @aDesCampos, aObj)

oCmbCampos := TComboBox():New(10,10,{|u|if(PCount()>0,cDescCampo:=u,cDescCampo)}, ;
									    aDesCampos,105,20,oPnlRPesqC,, ;
									    {||/*Ação*/},,,,.T.,,,, ;
									    {|| lNewCfg .And. !Empty(aDesCampos) } ,,,,,'cDescCampo')

oCmbCampos:Align := CONTROL_ALIGN_LEFT

oBtnAdd := tButton():New(10,10,STR0011,oPnlRPesqC, ; //"Adiciona Campo"
											{|| Add(oPnlLPesqR,@aObj,@nSelect,@aDesCampos,aDadosCmps,cDescCampo,@aPosTela,oCmbConfig,oCmbLstTp), oCmbCampos:SetItems(aDesCampos)},;
											 50,10,,,,.T.,,,,{|| lNewCfg } /* When  */)
oBtnAdd:Align := CONTROL_ALIGN_LEFT

oBtnDel := tButton():New(10,10,STR0012,oPnlRPesqC, ; //"Deleta Campo"
											{|| Del(aObj,@nSelect, @aDesCampos, @aPosTela,oCmbCampos,oCmbConfig), oCmbCampos:SetItems(aDesCampos)},50,10,,,,.T.,,,,{|| lNewCfg } /* When  */)
oBtnDel:Align := CONTROL_ALIGN_LEFT

oBtnAddAll := tButton():New(10,10,STR0013,oPnlRPesqC, ; //"Adiciona todos Campos"
												 {|| AddAll(oPnlLPesqR,@aObj,@nSelect,@aDesCampos,aDadosCmps,@cDescCampo,@aPosTela,oCmbCampos,oCmbConfig,oCmbLstTp)},;
												 80,10,,,,.T.,,,,{|| lNewCfg } /* When  */)
oBtnAddAll:Align := CONTROL_ALIGN_LEFT


//<-  "Deleta todos Campos"
oBtnDelAll := tButton():New(10,10,STR0014,oPnlRPesqC, ;	 
						{|| DelAll(@aObj,@nSelect,@aDesCampos,@aPosTela,oCmbCampos,oCmbConfig),;
						 oCmbCampos:SetItems(aDesCampos),;
						 RefazScroll(@oPnlLPesqR,oCmbLstTp,oCmbConfig,@aObj)},80,10,,,,.T.,,,,{|| lNewCfg } /* When  */)

oBtnDelAll:Align := CONTROL_ALIGN_LEFT


//*************** Fim Panel Cabeçalho (oPnlRPesqC) ***************

//************************************************************ Fim Configura Pesquisa *************************************************************


//*************************************************************** Configura Campo *****************************************************************
oPnlCposC  := tPanel():New(0,0,'',oFld:aDialogs[3],,,,,,0,0)
oPnlCposR  := tPanel():New(0,0,'',oFld:aDialogs[3],,,,,,0,0)
oPnlCpoLst := tPanel():New(0,0,'',oFld:aDialogs[3],,,,,,0,0)

oPnlCposC:nHeight := 50
oPnlCposR:nHeight := 320
oPnlCposC:Align  := CONTROL_ALIGN_TOP
oPnlCposR:Align  := CONTROL_ALIGN_TOP
oPnlCpoLst:Align := CONTROL_ALIGN_ALLCLIENT
oPnlCposC:nCLRPANE  := RGB(240,240,240)
oPnlCpoLst:nCLRPANE := RGB(255,255,255)

//oPnlCposC

oBar := FWButtonBar():New()
oBar:Init( oPnlCposC , 20 , 20 , CONTROL_ALIGN_TOP , .F. )

oBar:AddBtnImage( "ADICIONAR_001.PNG" ,STR0015,{|| AtuMsMGet(oEnchoice,INCLUIR,oLstNVH,@oBar:aItems) } ,, .T., CONTROL_ALIGN_LEFT )
oBar:AddBtnImage( "ALTERA.PNG"        ,STR0016,{|| AtuMsMGet(oEnchoice,ALTERAR,oLstNVH,@oBar:aItems) } ,, .T., CONTROL_ALIGN_LEFT )
oBar:AddBtnImage( "EXCLUIR.PNG"       ,STR0017,{|| AtuMsMGet(oEnchoice,EXCLUIR,oLstNVH,@oBar:aItems) } ,, .T., CONTROL_ALIGN_LEFT )
oBar:AddBtnImage( "SALVAR.PNG"        ,STR0003,{|| AtuMsMGet(oEnchoice,SALVAR,oLstNVH,@oBar:aItems) } ,{|| .F.}, .T., CONTROL_ALIGN_LEFT )
oBar:AddBtnImage( "CANCEL.PNG"        ,STR0002,{|| AtuMsMGet(oEnchoice,CANCELAR,oLstNVH,@oBar:aItems) } ,{|| .F.}, .T., CONTROL_ALIGN_LEFT )
oBar:AddBtnImage( "FINAL.PNG"         ,STR0006,{|| Eval({||oDlg:End()}) } ,, .T., CONTROL_ALIGN_LEFT )
//Fim oPnlCposC

//oPnlCpoLst
aListaHC := Array(2)
aListaHC := ListaHead()
oLstNVH  := MsNewGetDados():New(000,000,000,000,0,,,,,,,,,,oPnlCpoLst,aListaHC[1],{})
oLstNVH:nMAx  := 100000
oLstNVH:aCols := aClone(aListaHC[2])
oLstNVH:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oLstNVH:oBrowse:bChange := {|| AtuMsMGet(oEnchoice, VISUALIZAR, oLstNVH, @oBar:aItems)}
oLstNVH:oBrowse:bHeaderClick := {|| }
oLstNVH:oBrowse:oMother:oBrowse:bHeaderClick := {|oBrw,nCol,Adim| nClickNVH := ClickHead(oLstNVH, nCol, nClickNVH)}
oLstNVH:Refresh()
//Fim oPnlCpoLst

//oPnlCposR
oPnlCposRL := tPanel():New(0,0,'',oPnlCposR,,,,,,0,0)
oPnlCposRR := tPanel():New(0,0,'',oPnlCposR,,,,,,0,0)

oPnlCposRL:nWidth := 300
oPnlCposRL:Align := CONTROL_ALIGN_LEFT
oPnlCposRR:Align := CONTROL_ALIGN_ALLCLIENT

oSplCampo := tSplitter():Create(oPnlCposRL)
oSplCampo:setOrient(2)
oSplCampo:SetOpaqueResize(.T.)
oSplCampo:Align := CONTROL_ALIGN_ALLCLIENT
oSplCampoL := tPanel():New(0,0,'',oSplCampo,,,,,,64,30)
oSplCampoL:Align := CONTROL_ALIGN_LEFT
oSplCampoR := tPanel():New(0,0,'',oSplCampo,,,,,,0,0)
oSplCampoR:Align := CONTROL_ALIGN_ALLCLIENT

//*************** Panel Right (oPnlCposRR) *******************
oSubCpoRRL := tPanel():New(0,0,'',oPnlCposRR,,,,,,0,0)
oSubCpoRRR := tPanel():New(0,0,'',oPnlCposRR,,,,,,0,0)

oSubCpoRRR:nWidth := 250
oSubCpoRRL:Align  := CONTROL_ALIGN_ALLCLIENT
oSubCpoRRR:Align  := CONTROL_ALIGN_RIGHT

oDescDet := tSay():New(1,1, {|| STR0035 },oSubCpoRRL,,,,,,.T.,,,5,8) // "Detalhes do Campo:"
oDescDet:Align := CONTROL_ALIGN_TOP
oDescDet:lWordWrap    := .T.
oDescDet:lTransparent := .T.

oEnchoice := MsMGet():New('NVH',,4,,,,,{0, 0, 0, 0},,,,,,oSubCpoRRL,,,.F.)
oEnchoice:oBox:Align := CONTROL_ALIGN_ALLCLIENT
oEnchoice:lActive    := .F.

oDescObs := tSay():New(1,1, {|| STR0036 },oSubCpoRRR,,,,,,.T.,,,5,8) // "Observações:"
oDescObs:Align := CONTROL_ALIGN_TOP
oDescObs:lWordWrap    := .T.
oDescObs:lTransparent := .T.

// "Identificações no campo 'Condição':"
// "#DADO# - Serve para utilizar a entrada de dado do campo;"
// "#DADO_LIKE# - Serve para efetuar pesquisa em campos Memo onde não é acrecentado o caracter ' ao final da expressão "
// "#***_FILIAL# - Serve para identificar aonde o sistema ira trocar pelo valor da filial da tabela, sendo *** a tabela."
// "#NSZ_NUMCAS# - Se for necessário na condição é possivel utilizar o valor de outro campo da tela, apenas indicando o nome
//								 do campo(Ex: NSZ_NUMCAS) entre ##, então o sistema irá troca-lo pelo valor em memória do mesmo."
//
// "(O SQL da condição deve estar no padrão ANSI 99)"

  
oDescInfo := tSay():New(1,1, {|| } ,oSubCpoRRR,,,,,,.T.,,,5,8,,,,,.T.,.T./*lHtml*/)
oDescInfo:Align := CONTROL_ALIGN_ALLCLIENT
oDescInfo:lWordWrap    := .T.
oDescInfo:lTransparent := .T.
oDescInfo:lTransparent := .F.

cTextHtml := " <b>"+ STR0018 +"</b><br>"+;
							 " - #"+ STR0019 + "# " + STR0038 +"<br>"+ ;
							 " - "+ STR0069 +"<br>"+ ;
							 " - "+ STR0039 +"<br>"+ ;
							 " - "+ STR0040 +"<br>"+ ;
							 " - "+ STR0073 +"<br>"+ ;
							 "<br>" + STR0020 

//oDescInfo:SetText("<b>Teste</b><br><span style='color:red;'>teste</span>")
oDescInfo:SetText(cTextHtml)

//************* Fim Panel Right (oPnlCposRR) *****************

//*************** Panel Left (oPnlCposRL) *******************
oDescTable := tSay():New(01,01,{|| STR0021},oSplCampoL,,,,,,.T.,,,8,8) //"Tabelas:"
oDescTable:Align := CONTROL_ALIGN_TOP
oDescTable:lTransparent := .F.

oListTable := tListBox():New(0,0,{|u| if(Pcount()>0,nIDTable:=u,nIDTable)},JURRELASX9('NSZ'),0,0,,oSplCampoL)
oListTable:BCHANGE := {|| AtuCampos(oListTable, oListCampo)}
oListTable:Align := CONTROL_ALIGN_ALLCLIENT

oDescCampo := tSay():New(01,01,{|| STR0022},oSplCampoR,,,,,,.T.,,,8,8) //"Campos:"
oDescCampo:Align := CONTROL_ALIGN_TOP
oDescCampo:lTransparent := .F.

oListCampo := tListBox():New(0,0,{|u| if(Pcount()>0,nIDCampo:=u,nIDCampo)},,0,0,,oSplCampoR)
oListCampo:BCHANGE := {|| }
oListCampo:bLDBLClick := {|| SetCampo(oListCampo:aItems[oListCampo:nAt], oBar:aItems[SALVAR]:lActive, oEnchoice )}
oListCampo:Align := CONTROL_ALIGN_ALLCLIENT
//************* Fim Panel Left (oPnlCposRL) *****************
//Fim oPnlCposR

//TELA NOVA - USUÁRIO X PESQUISA
oFld:aDialogs[3]:ReadClientCoors(.T.,.T.)
//nWidth		:= ( oFld:aDialogs[3]:nWidth  / 2 ) 
//nHeight		:= ( oFld:aDialogs[3]:nHeight / 2 )  * 95 / 100  //95% da altura
oPnlRelaC	:= tPanel():New(0,0,'',oFld:aDialogs[4],,,,,,0,0)
oPnlRelaC:Align 	:= CONTROL_ALIGN_ALLCLIENT
oBrowse:= FWMBrowse():New()
oBrowse:SetAlias('NVK')
oBrowse:SetOwner(oPnlRelaC)
oBrowse:SetLocate()
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)	
oBrowse:ForceQuitButton(.T.)	
oBrowse:Activate()
//ACTIVATE MSDIALOG oDlg CENTER

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - 
8 - Imprimir
9 - Copiar
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Juliana Iwayama Velho
@since 21/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	aAdd( aRotina, { STR0001, "PesqBrw",         0, 1, 0, .F. } ) //"Pesquisar"
	aAdd( aRotina, { STR0043, "VIEWDEF.JURA163", 0, 2, 0, .F. } ) //"Visualizar"
	aAdd( aRotina, { STR0015, "VIEWDEF.JURA163", 0, 3, 0, .F. } ) //"Incluir"
	aAdd( aRotina, { STR0016, "VIEWDEF.JURA163", 0, 4, 0, .F. } ) //"Alterar"
	aAdd( aRotina, { STR0017, "VIEWDEF.JURA163", 0, 5, 0, .F. } ) //"Excluir"
	aAdd( aRotina, { STR0078, "VIEWDEF.JURA163", 0, 1, 0, .F. } ) //"Copiar" 

Return aRotina
           
//-------------------------------------------------------------------
/*/{Protheus.doc} Modeldef
Modelo de dados de Usuário X Pesquisa

@author Juliana Iwayama Velho
@since 21/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNVK := FWFormStruct( 1, "NVK" )
Local oStructNY2 := NIL
Local oStructNYK := NIL
Local oStructNYL := NIL
Local oStructNWO := FWFormStruct( 1, "NWO" )
Local oStructNWP := FWFormStruct( 1, "NWP" )

Default lNY2InDic:= FWAliasInDic("NY2")
Default lNYKInDic:= FWAliasInDic("NYK")
Default lNYLInDic:= FWAliasInDic("NYL")

If lNY2InDic
	oStructNY2 := FWFormStruct( 1, "NY2" )	
	oStructNY2:RemoveField( "NY2_CCONF" )// No model, remove a informação 
EndIf

If lNYKInDic
	oStructNYK := FWFormStruct( 1, "NYK" )	
	oStructNYK:RemoveField( "NYK_CCONF" )// No model, remove a informação 
EndIf

If lNYLInDic
	oStructNYL := FWFormStruct( 1, "NYL" )	
	oStructNYL:RemoveField( "NYL_CCONF" )// No model, remove a informação 
EndIf

oStructNWO:RemoveField( "NWO_CCONF" )
oStructNWP:RemoveField( "NWP_CCONF" ) 

oModel:= MPFormModel():New( "JURA163", /*Pre-Validacao*/, {|oX| JURA163TOK(oX)}, /*Commit*/,/*Cancel*/)
oModel:SetDescription( STR0012 ) //Deleta campo               

oModel:AddFields( "NVKMASTER", NIL, oStructNVK, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:GetModel( "NVKMASTER" ):SetDescription( STR0044 ) //Usuário X Pesquisa
oModel:GetModel( "NVKMASTER" ):SetFldNoCopy( { 'NVK_CUSER', 'NVK_DUSER' } )  //Na opcao de Copiar o registro, nao deverá copiar estes campos.

oModel:AddGrid( "NWODETAIL", "NVKMASTER" /*cOwner*/, oStructNWO, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:AddGrid( "NWPDETAIL", "NVKMASTER" /*cOwner*/, oStructNWP, /*bLinePre*/,  {|oX|J163VlRot(oX)} /*bLinePost*/,/*bPre*/, /*bPost*/ )

oModel:GetModel( "NWODETAIL" ):SetUniqueLine( { "NWO_CCLIEN","NWO_CLOJA" } )
oModel:GetModel( "NWPDETAIL" ):SetUniqueLine( { "NWP_CROT" } )

oModel:SetRelation( "NWODETAIL", { { "NWO_FILIAL", "XFILIAL('NWO')" }, { "NWO_CCONF", "NVK_COD" } }, NWO->( IndexKey( 1 ) ) )
oModel:SetRelation( "NWPDETAIL", { { "NWP_FILIAL", "XFILIAL('NWP')" }, { "NWP_CCONF", "NVK_COD" } }, NWP->( IndexKey( 1 ) ) )

If lNY2InDic
	oModel:AddGrid( "NY2DETAIL", "NVKMASTER" /*cOwner*/, oStructNY2, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( "NY2DETAIL" ):SetUniqueLine( { "NY2_CGRUP" } )  // Não permite duplicação de códigos do grupo
	oModel:SetRelation( "NY2DETAIL", { { "NY2_FILIAL", "XFILIAL('NY2')" }, { "NY2_CCONF", "NVK_COD" } }, NY2->( IndexKey( 1 ) ) )
	oModel:GetModel( "NY2DETAIL" ):SetDescription( STR0057 ) // "Restrição - Grupo de Clientes"
	oModel:SetOptional( "NY2DETAIL" , .T. ) 
	oModel:GetModel( "NY2DETAIL" ):SetDelAllLine( .T. )     
	JurSetRules( oModel, "NY2DETAIL",, "NY2",,  )
EndIf	

If lNYKInDic
	oModel:AddGrid( "NYKDETAIL", "NVKMASTER" /*cOwner*/, oStructNYK, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( "NYKDETAIL" ):SetUniqueLine( { "NYK_CESCR" } )  // Não permite duplicação de códigos do escritorio
	oModel:SetRelation( "NYKDETAIL", { { "NYK_FILIAL", "XFILIAL('NYK')" }, { "NYK_CCONF", "NVK_COD" } }, NYK->( IndexKey( 1 ) ) )
	oModel:GetModel( "NYKDETAIL" ):SetDescription( STR0079 ) // "Restrição - Escritótio" 
	oModel:SetOptional( "NYKDETAIL" , .T. ) 
	oModel:GetModel( "NYKDETAIL" ):SetDelAllLine( .T. )     
	JurSetRules( oModel, "NYKDETAIL",, "NYK",,  )
EndIf	

If lNYLInDic
	oModel:AddGrid( "NYLDETAIL", "NVKMASTER" /*cOwner*/, oStructNYL, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:GetModel( "NYLDETAIL" ):SetUniqueLine( { "NYL_CAREA" } )  // Não permite duplicação de códigos da area
	oModel:SetRelation( "NYLDETAIL", { { "NYL_FILIAL", "XFILIAL('NYL')" }, { "NYL_CCONF", "NVK_COD" } }, NYL->( IndexKey( 1 ) ) )
	oModel:GetModel( "NYLDETAIL" ):SetDescription( STR0080 ) // "Restrição - Área"  
	oModel:SetOptional( "NYLDETAIL" , .T. ) 
	oModel:GetModel( "NYLDETAIL" ):SetDelAllLine( .T. )     
	JurSetRules( oModel, "NYLDETAIL",, "NYL",,  )
EndIf

oModel:GetModel( "NWODETAIL" ):SetDescription( STR0046 ) // "Restrição - Clientes"
oModel:GetModel( "NWPDETAIL" ):SetDescription( STR0052 ) // "Acesso Rotinas"

oModel:SetOptional( "NWODETAIL" , .T. ) 
oModel:SetOptional( "NWPDETAIL" , .T. )     

oModel:GetModel( "NWODETAIL" ):SetDelAllLine( .T. )     
oModel:GetModel( "NWPDETAIL" ):SetDelAllLine( .T. )   

JurSetRules( oModel, "NVKMASTER",, "NVK",,  )
JurSetRules( oModel, "NWODETAIL",, "NWO",,  )
JurSetRules( oModel, "NWPDETAIL",, "NWP",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Usuário X Pesquisa

@author Juliana Iwayama Velho
@since 21/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := ModelDef()
Local oStructNVK := FWFormStruct( 2, "NVK" )
Local oStructNY2 := Nil
Local oStructNWO := FWFormStruct( 2, "NWO" )   
Local oStructNWP := FWFormStruct( 2, "NWP" )
Local oStructNYB := FWFormStruct( 2, "NYB" )    

Default lNY2InDic:= FWAliasInDic("NY2")
Default lNYKInDic:= FWAliasInDic("NYK")
Default lNYLInDic:= FWAliasInDic("NYL")

If lNY2InDic
	oStructNY2:= FWFormStruct( 2, "NY2" ) 
	oStructNY2:RemoveField( "NY2_CCONF" )
EndIf	

If lNYKInDic
	oStructNYK:= FWFormStruct( 2, "NYK" ) 
	oStructNYK:RemoveField( "NYK_CCONF" )
EndIf	

If lNYLInDic
	oStructNYL:= FWFormStruct( 2, "NYL" ) 
	oStructNYL:RemoveField( "NYL_CCONF" )
EndIf	

oStructNWO:RemoveField( "NWO_CCONF" )
oStructNWP:RemoveField( "NWP_CCONF" )

JurSetAgrp( 'NVK',, oStructNVK )

oView := FWFormView():New() 
oView:SetModel(oModel)
oView:AddField( "JURA163_NVK", oStructNVK, "NVKMASTER" )
oView:AddGrid(  "JURA163_NWO", oStructNWO, "NWODETAIL" )
oView:AddGrid(  "JURA163_NWP", oStructNWP, "NWPDETAIL" )

If lNY2InDic
	oView:AddGrid(  "JURA163_NY2", oStructNY2, "NY2DETAIL" )
EndIf  
If lNYKInDic
	oView:AddGrid(  "JURA163_NYK", oStructNYK, "NYKDETAIL" )
EndIf  
If lNYLInDic
	oView:AddGrid(  "JURA163_NYL", oStructNYL, "NYLDETAIL" )
EndIf  

//Formatos em tela.
oView:CreateHorizontalBox( "FORMFIELD" , 50 )
oView:CreateHorizontalBox( "FORMFOLDER", 50 )

oView:CreateFolder("FOLDER_01","FORMFOLDER")
oView:AddSheet("FOLDER_01", "ABA_NWO", STR0046 )
oView:AddSheet("FOLDER_01", "ABA_NWP", STR0052 )

If lNY2InDic
	oView:AddSheet("FOLDER_01", "ABA_NY2", STR0057 )
EndIf
If lNYKInDic
	oView:AddSheet("FOLDER_01", "ABA_NYK", STR0079 ) //"Restrição - Escritório" 
EndIf
If lNYLInDic
	oView:AddSheet("FOLDER_01", "ABA_NYL", STR0080 ) //"Restrição - Área" 
EndIf

oView:CreateHorizontalBox("FORMFOLDERNWO",100,,,'FOLDER_01',"ABA_NWO")
oView:CreateHorizontalBox("FORMFOLDERNWP",100,,,'FOLDER_01',"ABA_NWP")

If lNY2InDic
	oView:createHorizontalBox("FORMFOLDERNY2",100,,,"FOLDER_01","ABA_NY2")  
EndIf
If lNYKInDic
	oView:createHorizontalBox("FORMFOLDERNYK",100,,,"FOLDER_01","ABA_NYK")  
EndIf
If lNYLInDic
	oView:createHorizontalBox("FORMFOLDERNYL",100,,,"FOLDER_01","ABA_NYL")  
EndIf

oView:SetOwnerView( "JURA163_NVK" , "FORMFIELD" )

If lNY2InDic
	oView:SetOwnerView( "JURA163_NY2", "FORMFOLDERNY2" )
EndIf
If lNYKInDic
	oView:SetOwnerView( "JURA163_NYK", "FORMFOLDERNYK" )
EndIf
If lNYLInDic
	oView:SetOwnerView( "JURA163_NYL", "FORMFOLDERNYL" )
EndIf

oView:SetOwnerView( "JURA163_NWO", "FORMFOLDERNWO" )
oView:SetOwnerView( "JURA163_NWP", "FORMFOLDERNWP" )
                                               
oView:SetDescription( STR0044 ) //"Usuário X Pesquisa"
oView:SetUseCursor(.F.)             

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCmbConfig(oCmbConfig)
Função utilizada para Atualizar o combo de comfiguração.
Uso Geral.                                  

@Param	oCmbConfig	Objeto combo.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCmbConfig(oCmbConfig,oCmbLstTp)

	oCmbConfig:SetItems({""})
	oCmbConfig:SetItems(GetNomesConf(oCmbLstTp))
	oCmbConfig:Refresh()
	oCmbConfig:Enable()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AtualizaCPOS(oCmbLstTp,aDadosCmps, aDesCampos)
Função utilizada para Atualizar o combo de comfiguração.
Uso Geral.                                  
@Param	oCmbLstTp   Objeto contem  o tipo de pesquisa
@Param	aDadosCmps	Array com os dados dos campos(codigo, descrição).
@Param	aDesCampos	Array com as descrições dos campos.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtualizaCPOS(oCmbLstTp,	aDadosCmps, aDesCampos, aObj)
Local nI :=0
Default aObj := {}

	aDesCampos := {}
	aSize(aDesCampos,0)
	
	aDadosCmps := GetCposNVH(oCmbLstTp)
	//aDesCampos := Array(LEN(aDadosCmps))
	//aEval(aDesCampos,{ |x,y| aDesCampos[y] := aDadosCmps[y][2] })
	//aEval(aDesCampos,{ |x,y| IIF(,aDesCampos[y] := aDadosCmps[y][2] })
	
	//Varre os campos que estão na tela para não exibir no combo os mesmos.
	For nI := 1 to len(aDadosCmps)
		if (aScan(aObj,{|x| (x != NIL .And. x:aDadosCPONVH[2] == aDadosCmps[nI][1])}) == 0)
			aAdd(aDesCampos,aDadosCmps[nI][2])
		Endif
	Next
	 
	aSort(aDesCampos)
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Add(oPnlLPesqR,aObj,nSelect,aDesCampos,aDadosCmps,cDescCampo,aPosTela,oCmbConfig)
Função utilizada para adicionar um objeto de campo na tela.
Uso Geral.                                  

@Param	oPnlLPesqR	Objeto tela.
@Param	aObj				Array que contem todos os campo de filtro.
@Param	nSelect			Variavél que controla qual objeto esta em foco.
@Param	aDesCampos	Array com as descrições dos campos.
@Param	aDadosCmps  Array que contem todos os dados dos campos de filtro.
@Param	cDescCampo	Descrição do campo.
@Param	aPosTela		Matriz que controla a posição dos campos na tela.
@Param	oCmbConfig  Combo das configurações.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Add(oPnlLPesqR,aObj,nSelect,aDesCampos,aDadosCmps,cDescCampo,aPosTela,oCmbConfig,oCmbLstTp)
Local nI
Local cCodCampo, cDescConf, cDescCmpAdd
Local aPOS, aDadosConf := Array(3)
Local nAltNova := 0          
Local nAltura  := 0
Local nFind

	If LEN(aDesCampos) > 0 .And. !Empty(cDescCampo) .And. LEN(aDadosCmps) > 0

		If (nFind := aScan(aDadosCmps, { |aX| ALLTRIM(aX[2]) == cDescCampo})) > 0

			cCodCampo   := aDadosCmps[nFind][1]
			cDescCmpAdd := aDadosCmps[nFind][3]	
			aDel(aDesCampos, aScan(aDesCampos, cDescCampo) )
			aSize(aDesCampos, LEN(aDesCampos)-1)
		
			nI := LEN(aObj)+1
			aPOS := PosTela(@aPosTela,nI)
			aAdd(aObj, TJurPnlCampo():New(aPOS[1],aPOS[2],50,22,oPnlLPesqR,cDescCmpAdd,cCodCampo,{||nSelect := nI},;
			                              {|| SetCpoMemory(aObj)},;
			                              J163GetSug(J163GetPesq(),cCodCampo),.T.,.T.) )

			If aObj[nI]:IsF3Multi()
				aObj[nI]:EnableF3Multi()
			EndIf
			
			//Atualização da altura do scroll conforme adiciona mais campos
			If Len(aPosTela) > 0
				If lAddRef 
					lAddRef := .F.
				Else
					nAltura  := JA163CalAl(oPnlLPesqR,oCmbLstTp,oCmbConfig)	
					nAltNova := Len(aPosTela) * 25 * 2
					If nAltura > 0 .And. nAltura / 25 < Len(aPosTela)
						If nAltNova > oPnlLPesqR:oParent:nHeight
							oPnlLPesqR:nHeight := nAltNova
						Else                              
							oPnlLPesqR:nHeight := oPnlLPesqR:oParent:nHeight
						EndIf
					EndIf		
				EndIf
			EndIf

		EndIf

	Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AddAll(oPnlLPesqR, aObj, nSelect,aDesCampos,aDadosCmps,cDescCampo,aPosTela,oCmbCampos,oCmbConfig)
Função utilizada para adicionar todos os objetos de campos na tela.
Uso Geral.

@Param	oPnlLPesqR	Objeto tela.
@Param	aObj				Array que contem todos os campo de filtro.
@Param	nSelect			Variavél que controla qual objeto esta em foco.
@Param	aDesCampos	Array com as descrições dos campos.
@Param	aDadosCmps  Array que contem todos os dados dos campos de filtro.
@Param	cDescCampo	Descrição do campo.
@Param	aPosTela		Matriz que controla a posição dos campos na tela.
@Param	oCmbCampos	Combo dos campos.
@Param	oCmbConfig  Combo das configurações.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddAll(oPnlLPesqR, aObj, nSelect,aDesCampos,aDadosCmps,cDescCampo,aPosTela,oCmbCampos,oCmbConfig,oCmbLstTp)
Local nI
Local nTotal := LEN(aDesCampos)

	MsgRun(STR0033,STR0034,{|| }) //"Atualizando..." e "Configurador"
  For nI := 1 to nTotal
		Add(oPnlLPesqR,@aObj,@nSelect,@aDesCampos,aDadosCmps,@cDescCampo,@aPosTela,oCmbConfig,oCmbLstTp)
		oCmbCampos:SetItems(aDesCampos)
	Next
	SetFocusCpo(aObj)
		
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Del(aObj, nSelect, aDesCampos, aPosTela)
Função utilizada para deletar um objeto de campo da tela.
Uso Geral.

@Param	aObj				Array que contem todos os campo de filtro.
@Param	nSelect			Variavél que controla qual objeto esta em foco.
@Param	aDesCampos	Array com as descrições dos campos.
@Param	aPosTela		Matriz que controla a posição dos campos na tela.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Del(aObj, nSelect, aDesCampos, aPosTela)   
Local nCont	 :=0
Local aObjDel:={}

If !(nSelect == 0) .And. !(aObj[nSelect] == NIL)
	aAdd(aDesCampos, aObj[nSelect]:cCodCampo + ' - ' + aObj[nSelect]:cDescCampo)
	aSort(aDesCampos)
	DelPosTela(@aPosTela, nSelect)
	aObj[nSelect]:Destroy()
	
ElseIf nSelect==0 .And. LEN(aObj) > 0 .AND. !Empty(aObj)
	nSelect:= Len(aObj)
	
	aAdd(aDesCampos, aObj[nSelect]:cCodCampo + ' - ' + aObj[nSelect]:cDescCampo)
	aSort(aDesCampos)
	
	DelPosTela(@aPosTela, nSelect)
	
	If aObj[nSelect] != NIL
		aObj[nSelect]:Destroy()
	EndIf
	
Endif

Return

 
//-------------------------------------------------------------------
/*/{Protheus.doc} DelAll(aObj,nSelect, aDesCampos, aPosTela, oCmbCampos, oCmbConfig)
Função utilizada para deletar todos os objetos de campos da tela.
Uso Geral.

@Param	aObj				Array que contem todos os campo de filtro.
@Param	aDesCampos	Array com as descrições dos campos.
@Param	aPosTela		Matriz que controla a posição dos campos na tela.
@Param	oCmbCampos	Combo dos campos.
@Param	oCmbConfig  Combo das configurações.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DelAll(aObj, nSelect,aDesCampos, aPosTela, oCmbCampos, oCmbConfig)
Local nI
Local nTotal := LEN(aObj)

  	For nI := 1 to nTotal
		Del(aObj, nI, @aDesCampos, @aPosTela)
	Next 
	
	//Atualização do array de posições dos campos
	aPosTela := {}
	aSize(aPosTela,0) // Altera o tamanho de um array já existente diminuindo-o.
	
	aObj := {}
	aSize(aObj,0) // Altera o tamanho de um array já existente diminuindo-o.
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCposNVH(oCmbLstTp)
Função utilizada para retornar todos os campos da NVH
Uso Geral.
@Param  oCmbLstTp   Objeto contem o tipo de Pesquisa
@Return	aCmpDesc	Array com todos os campos da NVH(Código e Descrição)

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetCposNVH(oCmbLstTp)
Local aCmpDesc := {}

NVH->(DBSetOrder(2))
NVH->(dbGoTop())
While !NVH->(EOF())

	//<- Valida se o campo não está na tela, para não carregar no combo.
	If Alltrim(oCmbLstTp:cValor)== Alltrim(NVH->NVH_TPPESQ) 
		aADD(aCmpDesc, {NVH->NVH_COD, NVH->NVH_COD + ' - ' + NVH->NVH_DESC, NVH->NVH_DESC })
	Endif
	
	NVH->(dbSkip())
End

Return aCmpDesc

//-------------------------------------------------------------------
/*/{Protheus.doc} PosTela(aPosTela, nSelect)
Função utilizada para determinar aonde serão colocados os objetos de campos na tela.
Uso Geral.                                  

@Param		aPosTela	Matriz que controla a posição dos campos na tela.
@Param		nSelect		Variavél com a posição do objeto no array aOBJ.
@Return		aRet			Array com as posições para o objeto(Top, Left)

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
Função utilizada para deletar o objeto de campo da tela.
Uso Geral.

@Param		aPosTela	Matriz que controla a posição dos campos na tela.
@Param		nSelect		Variavél que indica qual objeto esta em foco para ser deletado.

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
/*/{Protheus.doc} GetNomesConf()
Função utilizada para pegar as configurações de layout.
Uso Geral.                                  

@Return		aRet	configurações de layout.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetNomesConf(oCmbLstTp)
Local nX, nY, aRet := {}
Local nQtdReg	:= JurQtdReg('NVG')
Local cDesc
Local cCod

	aConfPesq := {}

	If Empty(aRet) .Or. aScan(aRet,PADR('',  LEN(NVG->NVG_CPESQ)+LEN(NVG->NVG_DESC))) == 0
		aAdd(aRet, '')
		aAdd(aConfPesq, {'',''})
	EndIF

  DbSelectArea("NVG")
	NVG->(DBSetOrder(1))
	NVG->(dbGoTop())
	For nX := 1 to nQtdReg
		cDesc		:= NVG->NVG_DESC
		cCod		:= NVG->NVG_CPESQ
		lPossui := .F.
	
		For nY := 1 to LEN(aRet)
		  IF aRet[nY] == cCod+'-'+cDesc
		    lPossui := .T.
		  EndIf
		Next
		If oCmbLstTp:cValor==NVG->NVG_TPPESQ
			if !(lPossui)
			  aAdd(aRet,cCod+'-'+cDesc)
			  aAdd(aConfPesq, {cCod, cDesc})
			EndIf
		Endif	
		NVG->(dbSkip())
	Next

	/*If Empty(aRet) .Or. aScan(aRet,PADR('',  LEN(NVG->NVG_CPESQ)+LEN(NVG->NVG_DESC))) == 0
		aAdd(aRet, '')
		aAdd(aConfPesq, {'',''})
	EndIF*/
	
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NovaConf(oGet, oCmbConfig)
Função utilizada para habilitar a inclusão de uma nova configuração.
Uso Geral.                                  

@Param	oGet				Campo para informar o nome da configuração.
@Param	oCmbConfig	Combo das configurações.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function NovaConf(oGet, oCmbConfig, oCmbLstTp)

	oCmbConfig:Select(1)

 	oCmbLstTp:Disable()
 	oCmbConfig:Disable()

	//oGetC:cText := PADR(JA163NewCPq(), LEN(oGetC:cText))
	//oGetC:Refresh()
	//oGetC:lVisible   := .T.

	oGet:cText := PADR('', LEN(oGet:cText))
	oGet:Refresh()
	oGet:lVisible := .T.
	
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} CancelConf(oGet, oCmbConfig)
Função utilizada para cancelar a nova configuração.
Uso Geral.                                  

@Param	oGet				Campo para informar o nome da configuração.
@Param	oCmbConfig	Combo das configurações.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CancelConf(oGet, oCmbConfig, oCmbLstTp, bDelAll)
	//Apaga todos os campos que estão na tela.
	MsgRun(STR0033,STR0034,{|| Eval(bDelAll) }) //"Atualizando..." e "Configurador"

	oGet:lVisible := .F.
	oCmbLstTp:Enable()
	oCmbConfig:Enable()
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SalvaConf(oGet, aPosTela, aObj, cDescConf)
Função utilizada para salvar a configuração.
Uso Geral.                                  

@Param	oGet				Campo para informar o nome da configuração.
@Param	aPosTela		Array com o numero do objeto.
@Param	aObj				Array com todos os campos de filtro da tela.
@Param	oCmbConfig	Combo das configurações.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SalvaConf(oGet, aPosTela, aObj, cDescConf, oCmbLstTp)
Local nX, nY, nObjeto
Local cTpPesq 	:= oCmbLstTp:cValor
Local cNewReg 	:= ''
Local cNewCPesq	:= ''
Local cAntCPesq	:= ''
Local cPesq		:= J163GetPesq()
Local lRet		:= .T.
Local nCnt		:= 0 //contador dos campos em geral

ProcRegua(Len(aObj))

NVG->(DBSetOrder(1))
NVG->(dbGoTop())
If NVG->( dbSeek( XFILIAL('NVG') + cPesq ))
	cAntCPesq := cPesq
EndIf

If !oGet:lVisible .Or. !Empty(oGet:cText)
 		If !ExisteConfg(IIF(oGet:lVisible, oGet:cText, cDescConf))

		If Empty(Alltrim(cAntCPesq))
			NVG->(DBSetOrder(1))
			NVG->(dbGoTop())
			While .T.
				cNewCPesq	:= JA163NewCPq()
				If !NVG->( dbSeek( XFILIAL('NVG') + cNewCPesq ))
					Exit
				EndIf
			End
		Else
			cNewCPesq := cAntCPesq
		EndIf
		
		cPesq := J163GetPesq(2) //retirado do loop para diminuir as chamadas da função que preenche o campo NVG-NVG_DESC.
		
		For nX:= 1 to LEN(aPosTela)
			For nY:= 1 to LEN(aPosTela[nX])
				nObjeto := Val(aPosTela[nX][nY])
				If !Empty(nObjeto) .And. !(aObj[nObjeto] == NIL)
					cNewReg 		:= GetSXENum( 'NVG', 'NVG_COD') //JA163NewCod()
					RecLock( 'NVG', .T. )
					NVG->NVG_COD			:= cNewReg
					NVG->NVG_CPESQ	:= cNewCPesq//IIF(!(oGetC:cText == PADR('', LEN(oGetC:cText))) .And. oGetC:lVisible, oGetC:cText, cNewCPesq)
					NVG->NVG_DESC	:= IIF(!(oGet:cText == PADR('', LEN(oGet:cText))) .And. oGet:lVisible, oGet:cText, cPesq)
					NVG->NVG_CCAMPO	:= aObj[nObjeto]:cCodCampo
					NVG->NVG_SUGEST	:= TransValor(aObj[nObjeto])
					NVG->NVG_VISIVE	:= aObj[nObjeto]:lVisible
					NVG->NVG_ENABLE	:= aObj[nObjeto]:lEnable
					NVG->NVG_TPPESQ	:= cTpPesq
					NVG->(MsUnlock())
					IF __lSX8
						ConfirmSX8()
					Else
						RollBackSX8()						 
					EndIf
				EndIf
				nCnt++
				IncProc(I18N(STR0095,{AllTrim(str(nCnt)),Alltrim(str(Len(aObj)))} )) //"Processando registro #1 de #2"
			Next
		Next
		oGet:lVisible := .F.

		oCmbLstTp:Enable()	
	Else
		oGet:lVisible := .F.
		oCmbLstTp:Enable()
	EndIf
	
Else
	Alert(STR0023) //"A descrição da configuração deve ser informada!"
	lRet := .F.
EndIf

Return lRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} TransValor(oObj)
Função utilizada para transformar o valor em string para que seja 
possível montar a Query.
Uso Geral.

@Param	oObj	Variável de objeto de campo filtro.
@Return	cRet	Valor da convertida para ser rodada na Query.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TransValor(oObj)
Local cRet := ''
Local cTipo := oObj:AINFOCAMPO[2]

Do case
	Case cTipo == 'D'
	  cRet := DToC(oObj:Valor)
	Case cTipo == 'N'
	  cRet := STR(oObj:Valor)
	Case cTipo == 'C' .Or. cTipo == 'M'
	  cRet := oObj:Valor
End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExisteConfg(cDescConfi)
Função utilizada para verificar se já existe a configuração.
Uso Geral.

@Param	cDescConfi	Descrição da configuração.
@Return	lExiste			Indica se existe ou não.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExisteConfg(cDescConf)
Local lExiste	 := .F.
Local cPesq		:= J163GetPesq()
Local nCdCfg	:= 0

	NVG->(DBSetOrder(1))
	NVG->(dbGoTop())
	
	if !Empty(Alltrim(cPesq)) .And. NVG->( DBSeek(XFILIAL('NVG') + cPesq) )
		if ApmsgYesNo(STR0024, STR0025) //"Este nome de configuração já existe! Deseja sobrescrever?" e "Alerta"
			ApagaConf(cDescConf, .T.)
			lExiste := .F.
		Else
		  lExiste := .T.
		EndIF
		
	ElseIf Empty(cPesq).and.DuplPesq(cDescConf) //<-Verifica na inclusão, possivel duplicidade de acordo com o perfil de pesq ->
		JurMsgErro(STR0086)//"Configuração já existente. Verifique! "	
		lExiste := .T.		
	EndIf
			
Return lExiste

//-------------------------------------------------------------------
/*/{Protheus.doc} ApagaConf(cDescConfig, lApagarDireto)
Função utilizada para apagar configuração.
Uso Geral.

@Param	cDescConfig		Descrição da configuração.
@Param	lApagarDireto	Indica se será apagado direto.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ApagaConf(cDescConf, lApagarDireto)
Local cPesq   := J163GetPesq()
Local lExiste := .F.
  
Default lApagarDireto := .F.
 
  If !Empty(cDescConf)
	  If lApagarDireto .Or. ApmsgYesNo(STR0026, STR0025) //"Realmente deseja apagar a Configuração?" e "Alerta"

			NVK->(dbsetorder(3))
			If !lApagarDireto .And. NVK->( DBSeek(XFILIAL('NVK') + cPesq) )
				lExiste := .T.
				Alert(STR0070)//"Existe configuração de Usuários x Pesquisa vinculada a está pesquisa. Verifique! Operação cancelada!"
			EndIf

			If !lExiste
				NVJ->(dbsetorder(2))
				If !lApagarDireto .And. NVJ->( DBSeek(XFILIAL('NVJ') + cPesq) )
					lExiste := .T.
					Alert(STR0071)//"Existe configuração de Assuntos Juridicos x Pesquisa vinculada a está pesquisa. Verifique! Operação cancelada!"
				EndIf
			EndIf

			If !lExiste
				NVG->(DBSetOrder(1))
				NVG->(dbGoTop())
				While NVG->( DBSeek(XFILIAL('NVG') + cPesq ) )
				 	RecLock( 'NVG',.F. )
					DBDelete()
					MsUnlock()
					IIF(__lSX8, ConfirmSX8(), )
				End
			EndIf
		EndIf
  Else
		Alert(STR0042) //Selecione a pesquisa a ser apagada, operação abortada!
  Endif
  	
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} RefazTela(aObj, oBtnDelAll, oBtnAdd, oCmbCampos, oCmbConfig,oCmbLstTp)
Função utilizada para refazer o layout de tela.
Uso Geral.

@Param		aObj				Array que contem todos os campo de filtro.
@Param		oBtnDelAll  Botão para remover todos os objetos de campo da tela.
@Param		oBtnAdd			Botão para adicionar objetos de campo na tela.
@Param		oCmbCampos	Combo com as descrições de campos.
@Param		oCmbConfig	Combo que contém as configurações de Layout.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RefazTela(aObj, oBtnDelAll, oBtnAdd, oCmbCampos, oCmbConfig,oCmbLstTp, lNewCfg)
Local nI, nItem, cDescConf
Local aCampos := {}

	nItem := oCmbConfig:GetnAt()     
	
	if LEN(oCmbConfig:aItems) > 0 .And. nItem > 0
		cDescConf := oCmbConfig:aItems[nItem]
		
		MsgRun(STR0033,STR0034,{|| Eval(oBtnDelAll:bAction) }) //"Atualizando..." e "Configurador"
		
		If !(cDescConf == PADR('', LEN(cDescConf))) //Valida se foi selecionada alguma configuração
		
			//<- Edição ou uma nova configuração de pesquisa. ->
			lNewCfg := .T.
		
			NVG->(DBSetOrder(4))
			NVG->(dbGoTop())
			IF NVG->( DBSeek(XFILIAL('NVG') + J163GetPesq()))
				
				NVH->(DBSetOrder(1))
				While !(NVG->(Eof())) .And. (Alltrim(NVG->NVG_DESC) == Alltrim(J163GetPesq(2)))
					If Alltrim(oCmbLstTp:cValor)==Alltrim(NVG->NVG_TPPESQ)
						IF NVH->( DBSeek(XFILIAL('NVH') + NVG->NVG_CCAMPO) )
							aADD( aCampos, { NVH->NVH_COD, NVH->NVH_DESC } )
						EndIf
					Endif
					NVG->(dbSkip())
				End
				
				If LEN(aCampos) > 0
					For nI := 1 to LEN(aCampos)
				    	lAddRef := .T.
						//oCmbCampos:Select(aScan(oCmbCampos:aItems, aCampos[nI][2]))
						oCmbCampos:Select(aScan(oCmbCampos:aItems, JA163ReFormat(aCampos[nI][2],oCmbLstTp:cValor))) 
						oCmbCampos:Refresh()
						Eval(oBtnAdd:bAction)
					Next               
				EndIf
				
			EndIf
			
		EndIF
		SetFocusCpo(aObj)
	EndIF
	
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCampos(oListTable, oListCampo)
Função utilizada para atualizar os campos referente a tabela selecionada 
no oListTable.
Uso Geral.

@Param		oListTable	Lista com tabelas relacionadas a NSZ.
@Param		oListCampo	Campos relacionada na tabela selecionada. 

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCampos(oListTable, oListCampo)
Local cTabela := SUBSTRING(oListTable:aItems[oListTable:nAt],1,3)
Local bBloco  := &( '{ || '+cTabela+'->( DbStruct() ) }' )
Local nI

dbSelectArea( cTabela )
aStruct := eval( bBloco )

oListCampo:Reset()
oListCampo:aItems := {}
aSize(oListCampo:aItems, 0)
For nI := 1 to LEN(aStruct)
  oListCampo:Add( aStruct[nI][1]+' ('+AllTrim(rettitle(aStruct[nI][1]))+')', LEN(oListCampo:aItems) )
Next
oListCampo:Select(1)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ListaHead()
Função utilizada para atualizar o cabeçalho e os registros da lista(Grid)
Uso Geral.

@Return	aRet	Array com o cabeçlho e os registros das colunas.(aHeader e aCol)

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ListaHead()
Local aRet   := {,}
Local aHead  := {}
Local aCol   := {}
Local aArea  := GetArea()
Local nX     := 0
Local nUsado := 0
Local nCols  := 0

aRet := Array(2)

dbSelectArea( 'SX3' )
SX3->( dbSetOrder( 1 ) )
SX3->( dbSeek( 'NVH' ) )   

aStru := NVH->( dbStruct() )

While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == 'NVH'
	If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL
		nUsado++
		aAdd( aHead, { ;
		AllTrim( X3Titulo() ), ;  // 01 - Titulo
		SX3->X3_CAMPO      , ;    // 02 - Campo
		SX3->X3_PICTURE    , ;    // 03 - Picture
		SX3->X3_TAMANHO    , ;    // 04 - Tamanho
		SX3->X3_DECIMAL    , ;    // 05 - Decimal
		SX3->X3_VALID      , ;    // 06 - Valid
		SX3->X3_USADO      , ;    // 07 - Usado
		SX3->X3_TIPO       , ;    // 08 - Tipo
		SX3->X3_F3         , ;    // 09 - F3
		SX3->X3_CONTEXT   , ;    // 10 - Contexto
		""                  , ;    // 11 - ComboBox // SX3->X3_CBOX
		SX3->X3_RELACAO    , ;    // 12 - Relacao
		SX3->X3_WHEN       , ;    // 13 - Alterar
		SX3->X3_VISUAL     , ;    // 14 - Visual
		SX3->X3_VLDUSER      } )  // 15 - Valid Usuario
		
	EndIf
	SX3->( dbSkip() )
End

dbSelectArea('NVH')
NVH->( dbSetOrder(2) )
NVH->(dbGoTop())

While !Eof()
	aAdd(aCol,Array(nUsado+1))
	nCols ++

	For nX := 1 To nUsado
		If ( aHead[nX][10] != "V")
			aCol[nCols][nX] := NVH->(FieldGet(FieldPos(aHead[nX][2])))
		Else
			aCol[nCols][nX] := CriaVar(aHead[nX][2],.T.)
		Endif
	Next nX
	
	aCol[nCols][nUsado+1] := .F.
	NVH->(dbSkip())
End

aRet[1] := aHead
aRet[2] := aCol

RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCampo(cTexto, lAlteracao, oEnchoice)
Função utilizada para setar valorer no oEnchoice.
Uso Geral.

@Param	cTexto			Valor do campo selecionado na lista de campos.
@Param	lAlteracao	Indica se o Botão salvar esta habilitado.
@Param	oEnchoice		Objeto Enchoice.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetCampo(cTexto, lAlteracao, oEnchoice)
Local cTabela := SUBSTRING(cTexto,1,3)
Local cCampo  := SUBSTRING(cTexto,1,aT('(',cTexto)-2)

if lAlteracao
	M->NVH_TABELA := RetSqlName(cTabela)
	M->NVH_CAMPO  := PADR(cCampo, LEN(NVH->NVH_CAMPO),'')
	If Empty(M->NVH_DESC)
	  M->NVH_DESC := PADR(StrTran(SUBSTR(cTexto, aT('(',cTexto)+1 ), ')',''), LEN(NVH->NVH_DESC))
	EndIf
	If Empty(M->NVH_WHERE)
		M->NVH_WHERE := 'AND '+RetSqlName(cTabela)+'.'+cCampo+' = #'+STR0019+'#' //"DADO"
	EndIf
EndIf
oEnchoice:Refresh()
  
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BtnsAlteracao(lAlteracao, aBtnBar)
Função utilizada para controlar os botões de ação.
Uso Geral.

@Param	lAlteracao	Indica se esta em alteração.
@Param	aBtnBar			Array com todos os botões da barra de botões.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BtnsAlteracao(lAlteracao, aBtnBar)

	aBtnBar[INCLUIR]:bWhen  := {|| !(lAlteracao)}
	aBtnBar[ALTERAR]:bWhen  := {|| !(lAlteracao)}
	aBtnBar[EXCLUIR]:bWhen  := {|| !(lAlteracao)}
	aBtnBar[SALVAR]:bWhen   := {|| lAlteracao}
	aBtnBar[CANCELAR]:bWhen := {|| lAlteracao}
	aBtnBar[INCLUIR]:Refresh()
	aBtnBar[ALTERAR]:Refresh()
	aBtnBar[EXCLUIR]:Refresh()
	aBtnBar[SALVAR]:Refresh()
	aBtnBar[CANCELAR]:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuMsMGet(oEnchoice, nAcao, oLstNVH, aBtnBar)
Função utilizada para controlar as ações de INCLUIR, ALTERAR, 
EXCLUIR, SALVAR, CANCELAR e VISUALIZAR.
Uso Geral.

@Param	oEnchoice	Objeto Enchoice.
@Param	nAcao			Tipo de ação(INCLUIR=1;ALTERAR=2;EXCLUIR=3;SALVAR=4;CANCELAR=5;VISUALIZAR=6)
@Param	oLstNVH		Objeto de lista(Grid)
@Param	aBtnBar		Array com todos os botões da barra de botões.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuMsMGet(oEnchoice, nAcao, oLstNVH, aBtnBar)
Local cCod := GetVlrCol(oLstNVH, 1) //Código
Local aListaHC
Local lCancel
Local lIncluiAltera

//INCLUIR = 1; ALTERAR = 2; EXCLUIR = 3; SALVAR = 4; CANCELAR = 5; VISUALIZAR = 6
if aBtnBar[INCLUIR]:lActive .Or. nAcao == SALVAR .Or. nAcao == CANCELAR .Or. (aBtnBar[INCLUIR]:lActive .And. nAcao == VISUALIZAR)
	
	Do Case
	  Case nAcao == INCLUIR // Incluir
			M->NVH_COD    := GetSXENUM('NVH', 'NVH_COD')
			M->NVH_DESC   := CriaVAR('NVH_DESC')
			M->NVH_TABELA := CriaVAR('NVH_TABELA')
			M->NVH_CAMPO  := CriaVAR('NVH_CAMPO')
			M->NVH_WHERE  := CriaVAR('NVH_WHERE')
			M->NVH_F3DIF  := CriaVAR('NVH_F3DIF')
			M->NVH_F3CONS := CriaVAR('NVH_F3CONS')
			M->NVH_RETF3  := CriaVAR('NVH_RETF3')
			M->NVH_F3MULT := CriaVAR('NVH_F3MULT')
		  BtnsAlteracao(.T., @aBtnBar)
		  
	  Case nAcao == VISUALIZAR .Or. nAcao == ALTERAR .Or. nAcao == CANCELAR //Visualizar, Alterar e Cancelar
			If !Empty(cCod)
				NVH->(dbsetorder(1))
				NVH->( DBSeek(XFILIAL('NVH') + cCod) )
				M->NVH_COD    := NVH->NVH_COD
				M->NVH_DESC   := NVH->NVH_DESC
				M->NVH_TABELA := NVH->NVH_TABELA
				M->NVH_CAMPO  := NVH->NVH_CAMPO
				M->NVH_WHERE  := NVH->NVH_WHERE
				M->NVH_F3DIF  := NVH->NVH_F3DIF
				M->NVH_F3CONS := NVH->NVH_F3CONS
				M->NVH_RETF3  := GetRetornoF3(NVH->NVH_CAMPO, NVH->NVH_F3DIF, NVH->NVH_F3CONS)
				M->NVH_TPPESQ := NVH->NVH_TPPESQ
				M->NVH_F3MULT := NVH->NVH_F3MULT
							
			  BtnsAlteracao((nAcao == ALTERAR), @aBtnBar)
			Else
				lCancel := .T.
			EndIf

	  Case nAcao == EXCLUIR //Excluir
			if VerifNVG(cCod) 
				NVH->(dbsetorder(1))
				NVH->( DBSeek(XFILIAL('NVH') + cCod) )
				If NVH->NVH_PROPRI == .F.
					RecLock( 'NVH',.F. )
					DBDelete()
					MsUnlock()
					IIF(__lSX8, ConfirmSX8(), )
				Else
					lCancel := .T.
				  Alert(STR0027) //"Esta configuração de campo não pode ser alterada(Uso interno). Operação cancelada!"
				EndIf
			Else
				lCancel := .F.
			EndIf

	  Case nAcao == SALVAR // Salvar
	  
		If !(Empty(M->NVH_DESC) .Or. Empty(M->NVH_TABELA) .Or. Empty(M->NVH_CAMPO) )
			
			DbSelectArea("NVH")
			NVH->(dbsetorder(1))
			
			If NVH->( DBSeek(XFILIAL('NVH') + M->NVH_COD) ) .Or. !(ExisteDesc(M->NVH_DESC, M->NVH_TPPESQ))
			
				If M->NVH_F3MULT
					//<- Valida se há a existência da expressão 'IN' dentro do campo NVH_WHERE ->
					If AT(" IN", UPPER( M->NVH_WHERE ) ) < 1
						lCancel := .T.
						JurMsgErro( STR0072+CRLF+CRLF+STR0073) // "Atenção!" e " Ao utilizar o F3 com retorno multiplo, a condição do campo deverá conter os operadores IN (#DADO#) ou NOT IN (#DADO#)"
					EndIf
				EndIf
				
				//<- Valição da expressão 'LIKE' dentro do campo NVH_WHERE ->
				If AT(" LIKE", UPPER( M->NVH_WHERE ) ) > 0 
					If AT("DADO_LIKE", UPPER( M->NVH_WHERE ) ) < 1 // Não encontrado a expressão DADO_LIKE
						lCancel := .T.
						JurMsgErro( STR0072+CRLF+CRLF+ STR0089 ) //"Atenção" e " Ao utilizar a expressão 'LIKE' no campo Condição é obrigatório o uso de 'DADO_LIKE' "
					EndIf
				EndiF
				
				If !( lCancel )
					NVH->(dbsetorder(1))
					lIncluiAltera := !NVH->( DBSeek(XFILIAL('NVH') + M->NVH_COD) )
					
					If !(NVH->NVH_PROPRI == .T.)
						RecLock( 'NVH', lIncluiAltera )
						 NVH->NVH_COD    := M->NVH_COD
						 NVH->NVH_DESC   := M->NVH_DESC
						 NVH->NVH_TABELA := M->NVH_TABELA
						 NVH->NVH_CAMPO  := M->NVH_CAMPO
						 NVH->NVH_WHERE  := M->NVH_WHERE
						 NVH->NVH_F3DIF  := M->NVH_F3DIF
						 NVH->NVH_F3CONS := M->NVH_F3CONS
						 NVH->NVH_TPPESQ := M->NVH_TPPESQ
						 NVH->NVH_F3MULT := M->NVH_F3MULT
						NVH->( MsUnlock() )
						
						IIF(__lSX8, ConfirmSX8(), )
						
						BtnsAlteracao(.F., @aBtnBar)
					Else
						lCancel := .T.
						Alert(STR0027) //"Esta configuração de campo não pode ser alterada(Uso interno). Operação cancelada!"
					EndIf
				EndIF
			Else
				lCancel := .T.
				Alert(STR0028) //"A descrição informada já existe este tipo de pesquisa!"				
			Endif
		Else
			lCancel := .T.
			Alert(STR0029) //"Todos os campos devem ser preenchidos! Verifique."
		EndIf

	End Case

	If !(lCancel)

		IF nAcao == EXCLUIR .Or. nAcao == SALVAR
			aListaHC := ListaHead()
			oLstNVH:ACOLS   := aClone(aListaHC[2])
			If nAcao == SALVAR
				oLstNVH:nAt   := aScan(oLstNVH:ACOLS, { |aX| ALLTRIM(aX[1]) == NVH->NVH_COD})
			EndIf
			oLstNVH:Refresh()
		EndIf
	
		oEnchoice:lActive := !(nAcao == VISUALIZAR .Or. nAcao == SALVAR .Or. nAcao == CANCELAR .Or. nAcao == EXCLUIR)
		oEnchoice:Refresh()

		IF nAcao == EXCLUIR .Or. nAcao == SALVAR
			AtuMsMGet(oEnchoice, VISUALIZAR, oLstNVH, @aBtnBar)
		EndIf
	
	EndIf
	
Endif

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ExisteDesc(cDesc)
Função utilizada para verificar se a descrição de campo já existe.
Uso Geral.

@Param	cDesc		Descrição do campo.
@Return	Boolean	Indica se existe ou não .T./.F.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExisteDesc(cDesc, cTipo)
  NVH->(dbsetorder(2))
Return NVH->( DBSeek(XFILIAL('NVH') + cDesc + cTipo) )  

//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} VerifNVG(cCod)
Função utilizada para verificar se o campo esta sendo utilizado em alguma
configuração de layout.
Uso Geral.

@Param	cCod	código do campo.
@Return	lRet	Indica se esta sendo utilizado ou não .T./.F.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VerifNVG(cCod)
Local lRet := .T., lExiste := .F.
Local nQtdReg := JurQtdReg('NVG')
Local nI
Local cConfigs := ''
	
	If !cCod == ''
		NVG->( DBSetOrder(1) )
		NVG->(dbGoTop())
		For nI := 1 to nQtdReg
	
			if NVG->NVG_CCAMPO == cCod
				lExiste := .T.
				IF cConfigs == ''
				  cConfigs := Alltrim(NVG->NVG_DESC)
				Else
				  cConfigs += ', ' + Alltrim(NVG->NVG_DESC)
				EndIf
			endif
			NVG->(dbSkip())
	
		Next
		
		IF lExiste
			//"Este campo configurado é utilizado nas seguintes configurações de tela:"
			//"Realmente deseja excluir o campo configurado?" e "Alerta"
	    lRet := ApmsgYesNo(STR0030 +' '+ cConfigs+CRLF + STR0031, STR0025)
		Else
	    lRet := ApmsgYesNo(STR0031, STR0025) //"Realmente deseja excluir o campo configurado?" e "Alerta"
		EndIF
	Else
		lRet := .F.
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCpoMemory(aObj)
Função utilizada para setar todos as variáveis de memória referente 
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
/*/{Protheus.doc} LimpaPesq(aObj)
Função utilizada para limpar todos os campos de filtro e voltar o 
valor padrão se tiver.
Uso Geral.

@Param	aObj			Array que contem todos os campo de filtro.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LimpaPesq(aObj)
Local nI
  For nI := 1 to LEN(aObj)
    if !(aObj[nI] == NIL) .And. !(aObj[nI]:Valor == aObj[nI]:VlrDefault)
      aObj[nI]:Valor := aObj[nI]:VlrDefault
    EndIF
  Next
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} HeadNVK()
Função utilizada para configurar o cabeçalho da lista de relação entre
Participante e Configuração de layout.
Uso Geral.                                  

@Return		aHead	Array com o cabeçalho

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function HeadNVK()
Local aHead  := {}

dbSelectArea( 'SX3' )
SX3->( dbSetOrder( 1 ) )
SX3->( dbSeek( 'NVK' ) )

While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == 'NVK'
	If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL //.and. AllTrim(SX3->X3_CAMPO) == 'NVK_FILIAL'
		aAdd( aHead, { ;
		AllTrim( X3Titulo() ), ;  // 01 - Titulo
		SX3->X3_CAMPO      , ;    // 02 - Campo
		SX3->X3_PICTURE    , ;    // 03 - Picture
		SX3->X3_TAMANHO    , ;    // 04 - Tamanho
		SX3->X3_DECIMAL    , ;    // 05 - Decimal
		SX3->X3_VALID      , ;    // 06 - Valid
		SX3->X3_USADO      , ;    // 07 - Usado
		SX3->X3_TIPO       , ;    // 08 - Tipo
		SX3->X3_F3         , ;    // 09 - F3
		SX3->X3_CONTEXT    , ;    // 10 - Contexto
		SX3->X3_CBOX       , ;    // 11 - ComboBox
		SX3->X3_RELACAO    , ;    // 12 - Relacao
		SX3->X3_WHEN       , ;    // 13 - Alterar
		SX3->X3_VISUAL     , ;    // 14 - Visual
		SX3->X3_VLDUSER      } )  // 15 - Valid Usuario
		
	EndIf
	SX3->( dbSkip() )
End

Return aHead

//-------------------------------------------------------------------
/*/{Protheus.doc} ColNVK(aHead)
Função utilizada para preencher a lista de relação entre
Participante e Configuração de layout.
Uso Geral.                                  

@Param		aHead Array com o cabeçalho da lista.
@Return		aCol	Array com o registros.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ColNVK(aHead)
Local aCol   := {}
Local aArea  := GetArea()
Local nCols  := 0
Local nX     := 0

dbSelectArea('NVK')
NVK->(dbSetOrder(2))
NVK->(dbGoTop())

While NVK->(!Eof())
	aAdd(aCol,Array(LEN(aHead)+1))
	nCols++
  
	For nX := 1 To LEN(aHead)
		If ( aHead[nX][10] != "V")
			aCol[nCols][nX] := NVK->(FieldGet(FieldPos(aHead[nX][2])))
		Else
			aCol[nCols][nX] := CriaVar(aHead[nX][2],.T.)
		Endif
	Next nX
	
	aCol[nCols][LEN(aHead)+1] := .F.
	NVK->(dbSkip())
End

RestArea( aArea )

Return aCol

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuMVK(oEnchoice, nAcao, oLstNVK, aBtnBarRel)
Função utilizada para controlar as ações de INCLUIR, ALTERAR, 
EXCLUIR, SALVAR, CANCELAR e VISUALIZAR.
Uso Geral.

@Param	oEnchoice		Objeto Enchoice.
@Param	nAcao				Tipo de ação(INCLUIR=1;ALTERAR=2;EXCLUIR=3;SALVAR=4;CANCELAR=5;VISUALIZAR=6)
@Param	oLstNVK			Objeto de lista(Grid)
@Param	aBtnBarRel	Array com todos os botões da barra de botões.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuMVK(oEnchoice, nAcao, oLstNVK, aBtnBarRel)
Local cCod := GetVlrCol(oLstNVK, 1) //Código
Local lCancel := .F.

//INCLUIR = 1; ALTERAR = 2; EXCLUIR = 3; SALVAR = 4; CANCELAR = 5; VISUALIZAR = 6  

If aBtnBarRel[INCLUIR]:lActive .Or. nAcao == SALVAR .Or. nAcao == CANCELAR .Or. (aBtnBarRel[INCLUIR]:lActive .And. nAcao == VISUALIZAR)
	INCLUI := nAcao == INCLUIR
	ALTERA := (nAcao == VISUALIZAR .Or. nAcao == ALTERAR .Or. nAcao == CANCELAR)
		
	Do Case
		Case nAcao == INCLUIR // Incluir
			M->NVK_COD   := GetSXENUM('NVK', 'NVK_COD')
			M->NVK_CUSER := CriaVAR('NVK_CUSER')
			M->NVK_DUSER := CriaVAR('NVK_DUSER')
			M->NVK_DUSER := ''
			M->NVK_CPESQ := CriaVAR('NVK_CPESQ')
		  	BtnsAlteracao(.T., @aBtnBarRel)
		  
	  	Case nAcao == VISUALIZAR .Or. nAcao == ALTERAR .Or. nAcao == CANCELAR //Visualizar, Alterar e Cancelar
			NVK->(dbsetorder(1))
			If NVK->( DBSeek(XFILIAL('NVK') + cCod) )
				M->NVK_COD   := NVK->NVK_COD
				M->NVK_CUSER := NVK->NVK_CUSER
				M->NVK_DUSER := CriaVAR('NVK_DUSER')
				M->NVK_CPESQ  := NVK->NVK_CPESQ
			Endif
		    BtnsAlteracao((nAcao == ALTERAR), @aBtnBarRel)
	 	Case nAcao == EXCLUIR //Excluir
		  	If ApmsgYesNo(STR0031, STR0025) //"Realmente deseja excluir o campo configurado?" e "Alerta"
				NVK->(dbsetorder(1))
				If NVK->(DBSeek(XFILIAL('NVK') + cCod))
				 	RecLock( 'NVK',.F. )
				  	DBDelete()
					MsUnlock()
					IIF(__lSX8, ConfirmSX8(), ) 
				Endif
			EndIf
		Case nAcao == SALVAR // Salvar
			If !(Empty(M->NVK_CUSER) .Or. Empty(M->NVK_CPESQ))
				NVK->(dbsetorder(2))
				If !NVK->(DBSeek(XFILIAL('NVK') + M->NVK_CUSER + M->NVK_CPESQ))
					NVK->(dbsetorder(1))
			    	RecLock( 'NVK', !NVK->(DBSeek(XFILIAL('NVK') + M->NVK_COD)) ) // Inclui := .T. || Altera := .F.		    
					NVK->NVK_COD   := M->NVK_COD
					NVK->NVK_CUSER := M->NVK_CUSER
					NVK->NVK_CPESQ := M->NVK_CPESQ
					MsUnlock()
					IIF(__lSX8, ConfirmSX8(), )
					BtnsAlteracao(.F., @aBtnBarRel)
				Else
  			  		lCancel := .T.
			  		Alert(STR0032) //"Esta relação ja existe!"
				EndIf
			Else
				lCancel := .T.
				Alert(STR0029) //"Todos os campos devem ser preenchidos! Verifique."
			EndIf
	End Case
	If !(lCancel)
		IF nAcao == EXCLUIR .Or. nAcao == SALVAR   
			oLstNVK:ACOLS   := ColNVK(oLstNVK:aHEADER)
			oLstNVK:Refresh()  
			IF nAcao == SALVAR 
				oLstNVK:nAt := aScan(oLstNVK:ACOLS, { |aX| ALLTRIM(aX[1]) == NVK->NVK_COD})
			EndIf			
		EndIf
		oEnchoice:lActive := !(nAcao == VISUALIZAR .Or. nAcao == SALVAR .Or. nAcao == CANCELAR .Or. nAcao == EXCLUIR)
		oEnchoice:Refresh()

		IF nAcao == EXCLUIR .Or. nAcao == SALVAR 
			AtuMVK(oEnchoice, VISUALIZAR, oLstNVK, @aBtnBarRel)
		EndIf				
	EndIf
Endif
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} GetVlrCol(oLst, nCol)
Função utilizada para pegar o valor de certa coluna da lista(Grid).
Uso Geral.

@Param	oLst		Lista(Grid)
@Param	nCol		Numero da coluna.
@Return	Valor		Valor da coluna.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetVlrCol(oLst, nCol)
Return IIF(oLst:NAT == 0 .Or. oLst:NAT == NIL .Or. LEN(oLst:aCols) == 0, '', oLst:aCols[oLst:NAT][nCol])

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR163F3PESQ
Customiza a consulta padrão do 
Uso na configuração de pesquisa

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR163F3PESQ()
Local lRet := .F.
Local cQuery, cTabela := RetSqlName('NVG')
Local uRetorno

cQuery := " SELECT NVG_CPESQ, NVG_DESC, MAX( R_E_C_N_O_ ) NVGRECNO "
cQuery += "   From " + cTabela+ " NVG "
cQuery += "  Where NVG_FILIAL = '" +xFilial('NVG')+ "' "
cQuery += "    AND NVG.D_E_L_E_T_ = ' ' "
cQuery += "  GROUP BY NVG_FILIAL, NVG_CPESQ, NVG_DESC"
cQuery += "  ORDER BY NVG_FILIAL, NVG_CPESQ, NVG_DESC"

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''
NVG->(DBSetOrder(1))
If JurF3Qry( cQuery, 'JUR163F3PESQ', 'NVGRECNO', @uRetorno)
	NVG->( dbGoto( uRetorno ) )
  lRet := .T.
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR163F3CP
Customiza a consulta padrão do 
Uso na configuração de pesquisa

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR163F3CP()
Local lRet := .F.
Local cQuery, cTabela := RetSqlName('NVG')
Local uRetorno
//Local aPesq    := {"NVG_CPESQ","NVG_DESC"}

cQuery := " SELECT NVG_CPESQ, NVG_DESC, MAX( R_E_C_N_O_ ) NVGRECNO "
cQuery += "   FROM " + cTabela+ " NVG "
cQuery += "  WHERE NVG_FILIAL = '" +xFilial('NVG')+ "' "
cQuery += "    AND NVG.D_E_L_E_T_ = ' ' "
cQuery += "  GROUP BY NVG_FILIAL, NVG_CPESQ, NVG_DESC"
cQuery += "  ORDER BY NVG_FILIAL, NVG_CPESQ, NVG_DESC"

cQuery := ChangeQuery(cQuery, .F.)

//If JurF3Qry( cQuery, 'JUR94F3NSP', 'NSPRECNO', @uRetorno,,aPesq,,,,,'NSP')

uRetorno := ''
NVG->(DBSetOrder(1))
If JurF3Qry( cQuery, 'JUR163F3CP', 'NVGRECNO', @uRetorno,,,,,,,'NVG')
	NVG->( dbGoto( uRetorno ) )
  lRet := .T.
EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetXY(aPosTela, nSelect)
Função utilizada para pegar a posição do objeto no array que controla as 
posições dos objetos de campo na tela.
Uso Geral

@Param	aPosTela	Matriz que controla a posição dos campos na tela.
@Param	nSelect		Variavél que controla qual objeto esta em foco.
@Return aRet			Posição do Objeto de campo.

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetXY(aPosTela, nSelect)
Local nX, nY, aRet := {,}
Local lAchou := .F.

	For nX := 1 to LEN(aPosTela)
		For nY := 1 to LEN(aPosTela[nX])
			IF aPosTela[nX][nY] == Alltrim(nSelect)
				aRet[1] := nX
				aRet[2] := nY
				lAchou := .T.
				Exit
			EndIf
		Next

		If lAchou
		  Exit
		EndIf
	Next

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TrocaPos(aPosTela, aObj, aXY, aXYDest)
Função utilizada para trocar a posição do objeto de campo na tela.
Uso Geral

@Param	aPosTela	Matriz que controla a posição dos campos na tela.
@Param	aObj			Array que contem todos os campo de filtro.
@Param	aXY				Array com a posição do objeto a ser movido.
@Param	aXYDest		Array com a posição do objeto de destino.

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static function TrocaPos(aPosTela, aObj, aXY, aXYDest)
Local cOrigem := aPosTela[aXY[1]][aXY[2]]
Local cDest := aPosTela[aXYDest[1]][aXYDest[2]]
Local nRowAux, nColAux

  aPosTela[aXYDest[1]][aXYDest[2]] := cOrigem
  aPosTela[aXY[1]][aXY[2]] 				 := cDest
	
	nRowAux := aObj[VAL(cOrigem)]:nRow
	nColAux := aObj[VAL(cOrigem)]:nCol
  aObj[VAL(cOrigem)]:nRow := aObj[VAL(cDest)]:nRow
  aObj[VAL(cOrigem)]:nCol	:= aObj[VAL(cDest)]:nCol
  aObj[VAL(cDest)]:nRow 	:= nRowAux
  aObj[VAL(cDest)]:nCol	  := nColAux
	aObj[Val(cOrigem)]:Refresh()
	aObj[Val(cDest)]:Refresh()
 
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MoveCampo(aPosTela, aObj, nSelect, nAcao)
Função utilizada para mover o campo na tela.
Uso Geral

@Param	aPosTela	Matriz que controla a posição dos campos na tela.
@Param	aObj			Array que contem todos os campo de filtro.
@Param	nSelect		Variavél que controla qual objeto esta em foco.
@Param	nAcao			Ação da movimentação que será feita.(UP, DOWN, LEFT e RIGHT)

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MoveCampo(aPosTela, aObj, nSelect, nAcao)
Local aXY 		:= GetXY(aPosTela, STR(nSelect))
Local aXYDest := {,}
Local nSelectDest

  If !(aXY[1] == NIL .Or. aXY[1] == NIL)
	
		Do Case
			Case nAcao == UP
				aXYDest[1] := aXY[1]-1
				aXYDest[2] := aXY[2]
								
			Case nAcao == DOWN
				aXYDest[1] := aXY[1]+1
				aXYDest[2] := aXY[2]
				
			Case nAcao == LEFT
				aXYDest[1] := aXY[1]
				aXYDest[2] := aXY[2]-1
							
			Case nAcao == RIGHT
				aXYDest[1] := aXY[1]
				aXYDest[2] := aXY[2]+1
		End Case
  	
  	If !(aXYDest[1] == 0 .Or. aXYDest[2] == 0 .Or.;
  			 aXYDest[1] > LEN(aPosTela) .Or. aXYDest[2] > LEN(aPosTela[1]) ) .And.;
  			 !aPosTela[aXYDest[1]][aXYDest[2]] == ''
			nSelectDest := aPosTela[aXYDest[1]][aXYDest[2]]
			TrocaPos(@aPosTela, @aObj, aXY, aXYDest)
		EndIf
				
	EndIF
		
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RefazScroll
Função utilizada para recriar panel.
Uso Geral

@Param	oPnl		Panel que será refeito.
@Param	oCmbLstTp   Objeto contem  o tipo de pesquisa
@Param	oCmbConfig	Objeto combo.

@author Felipe Bonvicini Conti
@since 14/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function RefazScroll(oPnl,oCmbLstTp,oCmbConfig, aObj)
Local oParent  := oPnl:oParent
Local nTam     := 0
Local nItem    := 0
Local aDados   := {}
Local aPos     := {}
Local aPosTela := {}
Local nI       := 0

nItem := oCmbConfig:GetnAt()

if LEN(oCmbConfig:aItems) > 0 .And. nItem > 0
	aDados := GetCposNVH(oCmbLstTp)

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
/*/{Protheus.doc} SetFocusCpo(aObj)
Função utilizada para setar o foco no primeiro campo da tela.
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
/*/{Protheus.doc} GetRetornoF3(cCampo, lF3, cF3)
Função utilizada para informar o retorno da consulta padrão do campo selecionado.
Uso Geral

@Param	cCampo	Nome do campo.
@Param	lF3			Indica se será utilizado F3 diferenciado.
@Param	cF3			Nome da consulta padrão diferenciada.

@author Felipe Bonvicini Conti
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetRetornoF3(cCampo, lF3, cF3)
Local cConsulta := ""
Local cRet 		  := ""

	If !lF3
		 
		SX3->( dbSetOrder(2) )
		If SX3->( dbSeek(cCampo) )
			cConsulta := SX3->X3_F3
		EndIf
		
	Else
  	cConsulta	:= cF3
	EndIf
	
	If !Empty(cConsulta)

		cRet := AllTrim(cConsulta) +":"+ CRLF
		
		dbSelectArea('SXB')
		SXB->( dbSetOrder(1) )
		If SXB->( dbSeek(cConsulta) )
		
			While SXB->(!Eof()) .And. SXB->XB_ALIAS == cConsulta
	
				If SXB->XB_TIPO == '5'
					cRet += SXB->XB_CONTEM + CRLF
				EndIf
			
				SXB->(dbSkip())
			End

		EndIf

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ClickHead(oLstPesq, nCol, nClicked)
Função utilizada para ordenar o grid.
Uso Geral

@Param	oLstPesq	Objeto lista(Grid).
@Param	nCol			Numero da coluna selecionada.
@Param	nClicked	Numero da ultima coluna selecionada.

@author Felipe Bonvicini Conti
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ClickHead(oLst, nCol, nClicked)
Local nRet

  If nClicked == nCol
		aSort(oLst:aCols, , , {|x,y| x[nCol] > y[nCol]})
		nRet := 0
  Else
		aSort(oLst:aCols, , , {|x,y| x[nCol] < y[nCol]})
		nRet := nCol
	EndIf
	oLst:Refresh()

Return nRet

Function LstPesq(cRet)
Local nCont  :=0
Local aLstPesq:={}
Local cLstPesq:=""
Default cRet:="C"

aAdd(aLstPesq,STR0065) //"1=Processo"
aAdd(aLstPesq,STR0066) //"2=Follow-Up"
aAdd(aLstPesq,STR0067) //"3=Garantias"
aAdd(aLstPesq,STR0068) //"4=Andamento"

For nCont:=1 To Len(aLstPesq)
	cLstPesq+=aLstPesq[nCont]+";"
Next
cLstPesq:=Substr(cLstPesq,1,Len(cLstPesq)-1)
Return Iif(Upper(cRet)=="C",cLstPesq,aLstPesq)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA163NewCod()
Função utilizada para devolver o ultimo reigstro do banco
Uso Geral
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA163NewCod()
Local aArea     := GetArea()
Local cNextCode := '000000001'
Local cAliasQry := GetNextAlias()               

  BeginSql Alias cAliasQry    
	
    SELECT MAX(NVG_COD) NVG_MAX
      FROM %table:NVG% NVG
     WHERE NVG.NVG_FILIAL = %xFilial:NVG%
       AND NVG.%notDEL%	                           			
   		 		
  EndSql
  dbSelectArea(cAliasQry)

  if !Empty((cAliasQry)->NVG_MAX)	
    cNextCode := PadL((Val((cAliasQry)->NVG_MAX) + 1),9,'0')
  Endif            
  
  (cAliasQry)->(dbCloseArea())  
	RestArea(aArea)

Return cNextCode

//-------------------------------------------------------------------
/*/{Protheus.doc} JA163NewCPq()
Função utilizada para devolver o ultimo reigstro do banco
Uso Geral
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA163NewCPq()
Local aArea := GetArea()
Local cNextCode := '001'
Local cAliasQry := GetNextAlias()               

  BeginSql Alias cAliasQry    
	
    SELECT MAX(NVG_CPESQ) NVG_MAX
      FROM %table:NVG% NVG
     WHERE NVG.NVG_FILIAL = %xFilial:NVG%
       AND NVG.%notDEL%	                           			
   		 		
  EndSql
  dbSelectArea(cAliasQry)

  if !Empty((cAliasQry)->NVG_MAX)	
    cNextCode := PadL((Val((cAliasQry)->NVG_MAX) + 1),3,'0')
  Endif            
  
  (cAliasQry)->(dbCloseArea())  
	RestArea(aArea)

Return cNextCode

//-------------------------------------------------------------------
/*/{Protheus.doc} JA163Reformat(cDesCampo, nTpPesq)
Função utilizada para reformatar o campo com código e descrição.
Uso Geral
@author Clóvis Eduardo Teixeira
@since 07/04/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA163Reformat(cDesCampo, nTpPesq)
Local aArea      := GetArea()
Local cAlias     := GetNextAlias()
Local cDesReForm := ''
Local cSQL       := ''

cSQL  := "SELECT NVH.NVH_COD"
cSQL  += " FROM "+ RetSqlname('NVH') +" NVH "+CRLF
cSQL  += " WHERE NVH.NVH_DESC = '"+cDesCampo+"' " +CRLF
cSQL  += " AND NVH.NVH_FILIAL = '" + xFilial('NVH') + "'"+CRLF
cSQL  += " AND NVH.NVH_TPPESQ = '"+nTpPesq+"' " +CRLF
cSQL  += " AND NVH.D_E_L_E_T_ = ' ' ";
  
cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)

If !Empty((cAlias)->NVH_COD)
	cDesReForm := (cAlias)->NVH_COD + ' - ' + cDesCampo
Else
	cDesReForm := cDesCampo
Endif
(cAlias)->( dbcloseArea() )
RestArea(aArea)
         
Return cDesReForm

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA163TOK
Valida informações ao salvar.
Uso no cadastro Usuário X Pesquisa

@param 	oModel  	Model a ser verificado	
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA163TOK(oModel)
Local aArea     := GetArea()
Local lRet      := .T.
Local nOpc      := oModel:GetOperation()
Local oModelNY2 := Nil
Local oModelNWO := oModel:GetModel('NWODETAIL')
Local oModelNWP := oModel:GetModel('NWPDETAIL')
Local nCt       := 0
Local nNWO      := 0
Local nNY2      := 0
Local nNYK      := 0
Local nNYL      := 0
Local cRestUsu  := JurGrpRest(FWFLDGET('NVK_CUSER'))
Local cTipoP    := JurGetDados('NVG', 2, xFilial('NVG') + FWFLDGET('NVK_CPESQ'), 'NVG_TPPESQ')

Default lNY2InDic:= FWAliasInDic("NY2")
Default lNYKInDic:= FWAliasInDic("NYK")
Default lNYLInDic:= FWAliasInDic("NYL")

If lNY2InDic
	oModelNY2 := oModel:GetModel('NY2DETAIL')
EndIf

If lNYKInDic
	oModelNYK := oModel:GetModel('NYKDETAIL')
EndIf

If lNYLInDic
	oModelNYL := oModel:GetModel('NYLDETAIL')
EndIf

If nOpc == 3 .Or. nOpc == 4
	// Laço para restrição de cliente
	For nCt := 1 To oModelNWO:GetQtdLine()
		oModelNWO:GoLine( nCt )
		If !Empty(oModelNWO:GetValue('NWO_CCLIEN')) .And. !oModelNWO:IsDeleted(nCt)
			nNWO++
		EndIf
	Next
	oModelNWO:GoLine( 1 )
	
	// Laço para restrição de Grupo de clientes
	If lNY2InDic
		For nCt := 1 To oModelNY2:GetQtdLine()
			oModelNY2:GoLine( nCt )
			If !Empty(oModelNY2:GetValue('NY2_CGRUP')) .And. !oModelNY2:IsDeleted(nCt)
				nNY2++
			EndIf
		Next
		oModelNY2:GoLine( 1 )
	EndIf

	// Laço para restrição de Escritório
	If lNYKInDic
		For nCt := 1 To oModelNYK:GetQtdLine()
			oModelNYK:GoLine( nCt )
			If !Empty(oModelNYK:GetValue('NYK_CESCR')) .And. !oModelNYK:IsDeleted(nCt)
				nNYK++
			EndIf
		Next
		oModelNYK:GoLine( 1 )
	EndIf
			
	// Laço para restrição de Área 
	If lNYLInDic
		For nCt := 1 To oModelNYL:GetQtdLine()
			oModelNYL:GoLine( nCt )
			If !Empty(oModelNYL:GetValue('NYL_CAREA')) .And. !oModelNYL:IsDeleted(nCt)
				nNYL++
			EndIf
		Next
		oModelNYL:GoLine( 1 )
	EndIf

	Do Case

		// restrição de grupo de clientes
		Case  nNY2 > 0
			lRet := .T.
			If !Empty(FWFLDGET('NVK_CCORR')) .Or. !Empty(FWFLDGET('NVK_CLOJA'))
				JurMsgErro(STR0059)	//"O usuário não pode ter restrição de 'Correspondente' e 'Grupo de Clientes' ao mesmo tempo!"
				lRet := .F.
			EndIf
			
			//restrição de cliente
		Case nNWO > 0
			lRet := .T.
			If !Empty(FWFLDGET('NVK_CCORR')) .Or. !Empty(FWFLDGET('NVK_CLOJA'))
				JurMsgErro(STR0060)	//"O usuário não pode ter restrição de 'Correspondente' e 'Clientes' ao mesmo tempo!"
				lRet := .F.
			EndIf
			
			//restrição de correspondentes
		Otherwise
			If ( Empty(FWFLDGET('NVK_CCORR')) .And. !Empty(FWFLDGET('NVK_CLOJA')) ) .Or.( !Empty(FWFLDGET('NVK_CCORR')) .And. Empty(FWFLDGET('NVK_CLOJA')) )
				JurMsgErro(STR0048+AllTrim(RetTitle('NVK_CCORR'))+ ' / ' +AllTrim(RetTitle('NVK_CLOJA')))  //"Preencher os campos:"
				lRet := .F.
			EndIf
	EndCase
	
	//Analisa se já não há cadastro para o Usuário com a Pesquisa selecionada
	If lRet .And. nOpc == 3
		lRet:=	JA163UsrPsq()
	EndIf
	
	If lRet
		If ( ( 'CLIENTES' $ cRestUsu) .And. ( !Empty(FWFLDGET('NVK_CCORR')) .Or. !Empty(FWFLDGET('NVK_CLOJA')) ) ) .Or.;
			( ('CORRESPONDENTES' $ cRestUsu) .And. (nNWO > 0 .Or. nNY2 > 0) ) .Or. (('MATRIZ' $ cRestUsu) .And. (!Empty(FWFLDGET('NVK_CCORR')) .Or.;
			!Empty(FWFLDGET('NVK_CLOJA'))) .And. (nNWO > 0 .Or. nNY2 > 0))
			JurMsgErro(STR0049 + cRestUsu + STR0050) //"Este usuário pertence ao grupo XXXX,verifique a restrição configurada"
			lRet := .F.
		EndIf
	EndIf
	
	//Usuário sem grupo e com restrição
	If lRet .And. !('CORRESPONDENTES' $ cRestUsu .Or. 'CLIENTES' $ cRestUsu .Or. 'MATRIZ' $ cRestUsu) .And.;
		( nNWO > 0 .Or. !Empty(FWFLDGET('NVK_CCORR')) .Or. !Empty(FWFLDGET('NVK_CLOJA')) )
		JurMsgErro(STR0051) //"Para configurar uma restrição, é necessário vincular o usuário a um grupo, verifique."
		lRet := .F.
	EndIf
	
	//Verificacao da restricao efetuada pelo Grupo Matriz
	If lRet .And. ('MATRIZ' $ cRestUsu .And. ( nNWO > 0 .Or. nNY2 > 0 .Or. !Empty(FWFLDGET('NVK_CCORR')) .Or. !Empty(FWFLDGET('NVK_CLOJA')) ))
		JurMsgErro(STR0056) //"O grupo ao qual este usuario pertence so permitir manipular o cadastro de rotinas. Verifique"
		lRet := .F.
	EndIf
	
	If nNWO > 0 .Or. nNY2 > 0		
		If lRet .And. cTipoP == 'F'
			JurMsgErro(STR0061)//"Pesquisa do tipo follow-up só permite configuração de acesso as rotinas, verifique."
			lRet := .F.		
		EndIf
	Endif
	
	If nNWO > 0 .Or. nNY2 > 0		
		If lRet .And. cTipoP == 'G'
			JurMsgErro(STR0064)//"Pesquisa do tipo garantia só permite configuração de acesso as rotinas, verifique."
			lRet := .F.		
		EndIf
	Endif
	
	
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA163CalAl
Calcula o tamanho da altura da tela com os campos

@Param	oPnl		Panel que será refeito.
@Param	oCmbLstTp   Objeto contem  o tipo de pesquisa
@Param	oCmbConfig	Objeto combo.

@author Juliana Iwayama Velho
@since 20/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA163CalAl(oPnl,oCmbLstTp,oCmbConfig)
Local nTam     := 0    
Local nItem    := 0
Local aDados   := {}
Local aPos     := {}
Local nI       := 0    
Local cDescConf:= ''     
Local aPosTela := {}       

nItem := oCmbConfig:GetnAt()

If LEN(oCmbLstTp:aItems) > 0 .And. nItem > 0 .And. LEN(oCmbConfig:aItems) > 0
	
	cDescConf := oCmbConfig:cValor
	
	If !(cDescConf == PADR('', LEN(cDescConf)))
		NVG->(DBSetOrder(1))
		NVG->(dbGoTop())
		IF NVG->( DBSeek(XFILIAL('NVG') + J163GetPesq() ))
			
			NVH->(DBSetOrder(1))
			While !(NVG->(Eof())) .And. (Alltrim(NVG->NVG_DESC) == Alltrim(cDescConf))
				If Alltrim(oCmbLstTp:cValor)==Alltrim(NVG->NVG_TPPESQ)
					IF NVH->( DBSeek(XFILIAL('NVH') + NVG->NVG_CCAMPO) )
						aADD( aDados, { NVH->NVH_COD, NVH->NVH_DESC } )
					EndIf
				Endif
				NVG->(dbSkip())
			End
			
		EndIf
		
	EndIF
	
	For nI := 1 to LEN(aDados)
		aPOS := PosTela(@aPosTela,nI)
	Next
	
	If Len(aPosTela) > 0
		nTam := Len(aPosTela) * 25
	EndIf
	
	aPosTela := {}
	aPos     := {}
	
EndIf

Return nTam    

//-------------------------------------------------------------------
/*/{Protheus.doc} JA163UsrPsq()
Valida se o usuário já está cadastrado com a pesquisa

@author Tiago Martins
@since 10/01/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA163UsrPsq()           
Local aArea	:= GetArea()
Local cTmp   	:= GetNextAlias() 
Local cQuery	:= '' 
Local lRet		:= .T.

	cQuery:=	"SELECT NVK_CUSER"
	cQuery+=	"  FROM " + RetSQLName( 'NVK' )
	cQuery+=	" WHERE NVK_FILIAL 	= '" + xFilial('NVK') + "'"
	cQuery+=    "   AND	NVK_CUSER 	= '" + M->NVK_CUSER   + "'"
	cQuery+=		 "   AND NVK_CPESQ    = '" + AllTrim(M->NVK_CPESQ) + "'"
	cQuery+= 	 "   AND D_E_L_E_T_ 	= ' ' "  
		
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .T. )
	
	If !(cTmp)->( EOF() )
		lRet := .F.
		JurMsgErro(STR0055)//"Cadastro deste usuário com esta pesquisa já foi realizada"
	EndIf
	
	(cTmp)->( dbCloseArea() )
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J163GetSug()
Trás a sugestão do campo na montagem da pesquisa configurada

@author Jorge Luis Branco Martins Junior
@since 24/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J163GetSug(cPesq, cCampo)
Local cSugest	:= ""

NVG->(DBSetOrder(1))
If NVG->( dbSeek( XFILIAL('NVG') + cPesq + cCampo))
	cSugest := NVG->NVG_SUGEST
EndIf

Return cSugest

//-------------------------------------------------------------------
/*/{Protheus.doc} J163Active
Retorna se a tela está ativa

@author Jorge Luis Branco Martins Junior
@since 28/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J163Active()
Return lActive

//-------------------------------------------------------------------
/*/{Protheus.doc} J163GetPesq
Retorna se a tela está ativa

@author Jorge Luis Branco Martins Junior
@since 28/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J163GetPesq(nTipo)
Local cPesq := ""
Local nAt   := oCmbConfig:GetnAt()
Local nLen  := Len(aConfPesq)

Default nTipo := 1

	If J163Active()
		If nLen > 0 .And. (nAt > 0 .And. nAt <= nLen) .And. (nTipo == 1 .Or. nTipo == 2)
			cPesq := aConfPesq[nAt][nTipo]
		EndIf
	EndIf
	
Return cPesq
//-------------------------------------------------------------------
/*/{Protheus.doc} J163LstTpChange
Ação do 

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J163LstTpChange(oCmbConfig, oCmbCampos, oCmbLstTp, aDadosCmps, aDesCampos)
Local lRet := .T.

	AtuCmbConfig(oCmbConfig,oCmbLstTp)

	RefCmbCampos(oCmbLstTp,	aDadosCmps, aDesCampos, oCmbCampos)
	
	oCmbConfig:Select(1)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  JCall160(cPesq,nTipo)
Função chamar a rotina JURA160 sem carregar as configurações de botão do XNU.
@param nOperacao - Operação que será executada no fonte 160. 3 - Inclusao, 5 - Exclusão

@author André Spirigoni Pinto
@since 20/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall160(oCmbLstTp)
Local cAceAnt  := AcBrowse
Local cFunName := FunName()
Local cPesq := J163GetPesq()

If !Empty(cPesq)

	// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA153 inserida no XNU.
	AcBrowse := Replicate("x",10)
	SetFunName( 'JURA160' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA160

	JURA160(cPesq,oCmbLstTp:cValor)

	SetFunName( cFunName )
	AcBrowse := cAceAnt

Else
	JurMsgErro(STR0075) //"É preciso selecionar a pesquisa para configurar o grid."	
Endif	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RefCmbCampos(oCmbLstTp,aDadosCmps, aDesCampos, oCmbCampos)
Função utilizada para Atualizar o combo de campos quando a aba é mudada para que não
seja preciso reabrir a tela.
Uso Geral.                                  
@Param	oCmbLstTp   Objeto contem  o tipo de pesquisa
@Param	aDadosCmps	Array com os dados dos campos(codigo, descrição).
@Param	aDesCampos	Array com as descrições dos campos.

@author André Spirigoni Pinto
@since 16/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RefCmbCampos(oCmbLstTp,	aDadosCmps, aDesCampos, oCmbCampos, aObj)

	AtualizaCPOS(oCmbLstTp,@aDadosCmps, @aDesCampos, @aObj)
	oCmbCampos:SetItems({""})
	oCmbCampos:SetItems(aDesCampos)
	
	oCmbCampos:Refresh()
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J163VlSXB(cAlias)
Função utilizada para validar a quantidade de retornos de determinada
consulta padrão. Caso tenha mais d eum retorno, a função retorna .F.
Uso Geral.                                  
@Param	cAlias   Nome da consulta que deve ser validada

@return lRet Retorna .T. caso a consulta tenha apenas um retorno ou .F.
caso possua mais.

@author André Spirigoni Pinto
@since 23/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J163VlSXB(cAlias)
Local lRet := .T.
Local aArea  := GetArea()
Local nCt := 0

dbSelectArea('SXB')
SXB->( dbSetOrder( 1 ) )
SXB->( dbSeek( cAlias + '5' ) )   

While !SXB->( EOF() ) .AND. SXB->XB_ALIAS == cAlias .AND. SXB->XB_TIPO == '5'
	nCt++ 
	SXB->( dbSkip() )
End

If nCt>1
	lRet := .F.
Endif

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DuplPesq()

Valida se há duplicidade de perfis de pesquisa
@author Rafael Rezende Costa
@since 30/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DuplPesq(cDescr)
Local aArea	:= GetArea()
Local cTmp   	:= GetNextAlias() 
Local cQuery	:= '' 
Local aSQL		:={}
Local nI,xT	:=0

Default cDescr := ''
 
 cDescr:= ALLTRIM(UPPER(cDescr))
 
 	cQuery := " SELECT DISTINCT UPPER(NVG_DESC) NVG_DESC "+ CRLF
	cQuery += "  FROM " + RetSQLName( 'NVG' ) + " NVG " + CRLF
	cQuery += "   WHERE NVG.NVG_FILIAL = '" +xFilial('NVG')+ "' "+ CRLF
	cQuery += "   AND NVG.D_E_L_E_T_ = ' ' "+ CRLF
	
 aSQL := JurSQL(cQuery, "NVG_DESC")
	    
Return aScan( aSQL , { |aX| Alltrim(aX[1]) == cDescr } ) > 0

//-------------------------------------------------------------------
/*/{Protheus.doc} J163VlRot

Valida o grid de funcionalidades da aba de acesso a rotinas

@author Rafael Rezende Costa
@since 19/05/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J163VlRot(oModelNWP) 
Local lRet			:= .T.
Local cCodRot		:= ''		
	 
	If ( oModelNWP:GetOperation() == 3 .Or. oModelNWP:GetOperation() == 4 ) .And. !oModelNWP:IsDeleted()			 
		cCodRot := oModelNWP:GetValue("NWP_CROT")
		
		If !Empty( cCodRot ).And. ( !Empty(oModelNWP:GetValue('NWP_CINCLU')) .And. !Empty(oModelNWP:GetValue('NWP_CALTER')) .And. !Empty(oModelNWP:GetValue('NWP_CEXCLU')) )
			Do Case
				Case cCodRot == '09' .And. oModelNWP:GetValue("NWP_CEXCLU") == '1'
					lRet := .F.
					JurMsgErro(STR0054) //"A funcionalidade de Excluir não está disponível para a rotina de Contrato Correspondente. Verifique."
					
				Case cCodRot $ '03/11/13' .And. ( (oModelNWP:GetValue('NWP_CINCLU') == '1' .Or. oModelNWP:GetValue('NWP_CALTER') == '1' .Or. oModelNWP:GetValue('NWP_CEXCLU') == '1' ) )
					lRet := .F.					
					JurMsgErro( STR0087 + oModelNWP:GetValue("NWP_DROT") ) // 'As funcionalidades de Incluir, Alterar e Excluir não estão disponíveis para a rotina de ' + oModelNWP:GetValue("NWP_DROT")
			EndCase
		Endif
	EndIF
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J163Where(cCampo)
Função utilizada para indicar clausula WHERE para campos da Configuração
Uso Geral.

@Param	cCampo			Campo para montagem da clausula Where
@Param	nTipo			  Indica se será comparativo de data >= (1) ou <= (2)  

@Return cWhere    Clausula Where

@author Jorge Luis Branco Martins Junior
@since 03/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J163Where(cCampo, nTipo)
Local cTabela := SUBSTRING(cCampo,1,3)
Local cWhere  := 'AND '+RetSqlName(cTabela)+'.'+cCampo+' = #'+STR0019+'#' //"DADO"

Default nTipo := 0

Do case
	Case cCampo == 'NSZ_SIGLA1'
	  //cWhere := ' AND '+RetSqlName(cTabela)+'.NSZ_CPART1 IN (SELECT RD0_CODIGO FROM ' + RetSqlName("RD0") + ' WHERE RD0_CODIGO = NSZ_CPART1 AND RD0_SIGLA = #'+STR0019+'#)' //"DADO"
	  cWhere := ' AND EXISTS (SELECT 1 FROM ' + RetSqlName("RD0") + ' WHERE RD0_CODIGO = NSZ_CPART1 AND RD0_SIGLA = #DADO#)
	Case cCampo == 'NSZ_SIGLA2'
	  //cWhere := ' AND '+RetSqlName(cTabela)+'.NSZ_CPART2 IN (SELECT RD0_CODIGO FROM ' + RetSqlName("RD0") + ' WHERE RD0_CODIGO = NSZ_CPART2 AND RD0_SIGLA = #'+STR0019+'#)' //"DADO"
	  cWhere := ' AND EXISTS (SELECT 1 FROM ' + RetSqlName("RD0") + ' WHERE RD0_CODIGO = NSZ_CPART2 AND RD0_SIGLA = #DADO#)
End Case

If cCampo == 'NTA_DTFLWP'
	If nTipo == 1
		cWhere  := 'AND '+RetSqlName(cTabela)+'.'+cCampo+' >= #'+STR0019+'#' //"DADO"
	ElseIf nTipo == 2
		cWhere  := 'AND '+RetSqlName(cTabela)+'.'+cCampo+' <= #'+STR0019+'#' //"DADO"
	EndIf

EndIf

Return cWhere

//-------------------------------------------------------------------
/*/{Protheus.doc} JurTabEmpt
Indica se existe registros com a descrição indicada na tabela indicada

@Param	cTab			  Indica a tabela para contagem de registros 

@Return lVazio    Indica se a tabela não possui registros

@author Jorge Luis Branco Martins Junior
@since 04/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTabEmpt(cTab)
Local lVazio    := .T.
Local cQuery    := ""
Local cAliasQry 

	cQuery := " SELECT COUNT(*) CAMPOS "
	cQuery += 		" FROM " + RetSqlName(cTab) + " TAB "
	cQuery += " WHERE TAB."+cTab+"_FILIAL  = '" + xFilial(cTab) + "' " + CRLF
	cQuery +=   "	AND TAB.D_E_L_E_T_ = ' ' " + CRLF
	
	cQuery := ChangeQuery(cQuery)
	cAliasQry	:= GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	(cAliasQry)->( dbGoTop() )
	
	If !(cAliasQry)->( EOF())
		If (cAliasQry)->CAMPOS > 0
			lVazio := .F.
		EndIF
	EndIf
	
	(cAliasQry)->( dbCloseArea())
		
Return lVazio

//-------------------------------------------------------------------
/*/{Protheus.doc} J163AjuNVH
Ajusta os dados de tabela e where dos filtros dos campos com o valor
correto para consultas nas tabelas.
Ex: Caso os registros tenham sido importados e o campo de tabela tenha
vindo NSZ010, porém a empresa usada tem nomenclatura NSZ990, esta
funcionalidade realiza o ajuste nos registros da tabela NVH.

@author Jorge Luis Branco Martins Junior
@since 14/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J163AjuNVH()
Local aArea     := GetArea()
Local aAreaNVH  := NVH->( GetArea() )
Local cWhere    := ""
Local cWhereFin := ""
Local cTab      := ""
Local cTabFin   := ""

If ApMsgYesNo(STR0084, STR0025) //"Serão ajustados os dados dos campos já cadastrados, para que as tabelas tenham seus nomes conforme Empresa/Filial. Deseja continuar?" - "Aguarde"

	NVH->(DBSetOrder(2))
	NVH->(dbGoTop())
	While !NVH->(EOF())
		cTabFin := RetSqlName( SUBSTR( NVH->NVH_TABELA, 1, 3 ) )
		If cTabFin != NVH->NVH_TABELA
			cWhereFin := NVH->NVH_WHERE
			cTab := NVH->NVH_TABELA
			While RAT(NVH->NVH_TABELA, cWhereFin) > 0
				cWhere := SUBSTR( cWhereFin, 1, AT( cTab, cWhereFin) -1 )
				cWhere += cTabFin
				cWhere += SUBSTR( cWhereFin, AT( SubStr(cTab, 4, 6)+'.', cWhereFin)+3, LEN(cWhereFin))
				cWhereFin := cWhere
			End
			RecLock( 'NVH', .F. )
				NVH->NVH_TABELA := cTabFin
				NVH->NVH_WHERE  := cWhereFin
			MsUnlock()
			IIF(__lSX8, ConfirmSX8(), )
		EndIf
		NVH->(dbSkip())
	End

	ApMsgInfo(STR0088) //'Atualização de tabelas concluida. É necessário sair e entrar novamente na tela para que as atualizações sejam visualizadas corretamente'

EndIf

RestArea(aAreaNVH)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JAjuNUQNYJ
Importa dados da tabela de instancia que guardava dados de unidades
para a tabela de unidades.

@author Jorge Luis Branco Martins Junior
@since 30/09/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAjuNUQNYJ()
Local lErro     := .F.
Local cQuery    := ""
Local cTipoAj   := ""
Local cCajurAtu := ""
Local cUnid     := ""
Local nI        := 0
Local aCods     := {}
Local aArea     := GetArea()
Local aAreaNUQ  := NUQ->( GetArea() )
Local aAreaNYJ  := NYJ->( GetArea() )
Local cAliasQry

	cQuery := " SELECT NYB_COD CODIGO " + CRLF
	cQuery +=   " FROM " + RetSqlName('NYB') + " NYB " + CRLF
	cQuery +=     " WHERE " + CRLF
	cQuery +=         " ( NYB.NYB_COD = '008' OR NYB.NYB_CORIG = '008' ) " + CRLF
	cQuery +=       " AND NYB.NYB_FILIAL = '" + xFilial('NYB') + "' " + CRLF
	cQuery +=       " AND NYB.D_E_L_E_T_ = ' ' " + CRLF

	cQuery := ChangeQuery(cQuery)
	cAliasQry	:= GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	(cAliasQry)->( dbGoTop() )

	If !(cAliasQry)->( EOF())
		While !(cAliasQry)->( EOF())
			If nI == 0
				cTipoAj := "'"+(cAliasQry)->CODIGO+"'"
				nI := 1
			Else
				cTipoAj += ",'"+(cAliasQry)->CODIGO+"'"
			EndIf
			aAdd(aCods,(cAliasQry)->CODIGO)
			(cAliasQry)->( dbSkip() )
		End
	EndIf

	(cAliasQry)->( dbCloseArea())

	cQuery := " SELECT NUQ.R_E_C_N_O_ NUQRECNO " + CRLF
	cQuery +=   " FROM " + RetSqlName('NUQ') + " NUQ " + CRLF
	cQuery +=     " INNER JOIN " + RetSqlName('NSZ') + " NSZ ON " + CRLF
	cQuery +=           " (NUQ.NUQ_CAJURI = NSZ.NSZ_COD " + CRLF
	cQuery +=        " AND NSZ.D_E_L_E_T_ = ' ' " + CRLF
	cQuery +=        " AND NSZ.NSZ_TIPOAS IN (" + cTipoAj + ") " + CRLF
	cQuery +=        " AND NSZ.NSZ_FILIAL = '" + xFilial('NSZ') + "') " + CRLF
	cQuery +=    " WHERE NUQ.NUQ_FILIAL = '" + xFilial('NUQ') + "' " + CRLF
	cQuery +=      " AND NUQ.D_E_L_E_T_ = ' ' " + CRLF
	cQuery +=          " ORDER BY NUQ.NUQ_CAJURI " + CRLF

BEGIN TRANSACTION

	cQuery := ChangeQuery(cQuery)
	cAliasQry	:= GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	(cAliasQry)->( dbGoTop() )

	If !(cAliasQry)->( EOF())
		While !(cAliasQry)->( EOF())
			NUQ->(dbGoTo((cAliasQry)->NUQRECNO))
			If cCajurAtu == NUQ->NUQ_CAJURI
				cUnid := '2'
			Else
				cCajurAtu := NUQ->NUQ_CAJURI
				cUnid := '1'
			EndIf  
			
			RecLock( 'NYJ', .T. )
				NYJ->NYJ_FILIAL := xFilial('NYJ')
				NYJ->NYJ_COD    := GetSXENUM( 'NYJ', 'NYJ_COD' )
				NYJ->NYJ_UNIDAD := cUnid
				NYJ->NYJ_CAJURI := NUQ->NUQ_CAJURI
				NYJ->NYJ_ALVARA := NUQ->NUQ_ALVARA
				NYJ->NYJ_BAIRRO := NUQ->NUQ_BAIRRO
				NYJ->NYJ_CCLIEN := NUQ->NUQ_CCLIEN
				NYJ->NYJ_LCLIEN := NUQ->NUQ_LCLIEN
				NYJ->NYJ_CEP    := NUQ->NUQ_CEP
				NYJ->NYJ_CMUNIC := NUQ->NUQ_CMUNIC
				NYJ->NYJ_CNAE   := NUQ->NUQ_CNAE
				NYJ->NYJ_COMPLE := NUQ->NUQ_COMPLE
				NYJ->NYJ_CTPSOC := NUQ->NUQ_CTPSOC
				NYJ->NYJ_DENOM  := NUQ->NUQ_DENOM
				NYJ->NYJ_DTCONS := NUQ->NUQ_DTCONS
				NYJ->NYJ_ESTADO := NUQ->NUQ_ESTADO
				NYJ->NYJ_INSEST := NUQ->NUQ_INSEST 
				NYJ->NYJ_INSMUN := NUQ->NUQ_INSMUN
				NYJ->NYJ_LOGNUM := NUQ->NUQ_LOGNUM
				NYJ->NYJ_LOGRAD := NUQ->NUQ_LOGRAD
				NYJ->NYJ_NIRE   := NUQ->NUQ_NIRE
				NYJ->NYJ_NOMEFT := NUQ->NUQ_NOMEFT
			MsUnlock()
		
			If __lSX8 
				ConfirmSX8()
			Else
				RollBackSX8()
				lErro := .T.
				DisarmTransaction()
				Exit
			EndIf
	
			If !lErro
				RecLock('NUQ', .F.)
					dbDelete()
				MsUnlock()
			EndIf
			(cAliasQry)->( dbSkip() )
		End
	EndIf

	(cAliasQry)->( dbCloseArea())

	If Len(aCods) > 0 .And. !lErro

		For nI := 1 to Len(aCods)
			If NYC->(dbSeek(xFilial('NYC') + aCods[nI] + 'NUQ'))
			  RecLock('NYC', .F.)
			  	dbDelete()
			  MsUnlock()
			EndIf

			If !(NYC->(dbSeek(xFilial('NYC') + aCods[nI] + 'NYJ')))
				RecLock('NYC', .T.)
					NYC->NYC_FILIAL := xFilial('NYC')
					NYC->NYC_CTPASJ := aCods[nI]
					NYC->NYC_TABELA := 'NYJ'
					NYC->NYC_DTABEL := AllTrim( INFOSX2( 'NYJ', 'X2_NOME' ) )
				MsUnlock()
			EndIf

		Next
	EndIf

	If !lErro

		cQuery := " SELECT NUZ.R_E_C_N_O_ NUZRECNO " + CRLF
		cQuery +=   " FROM " + RetSqlName('NUZ') + " NUZ " + CRLF
		cQuery +=     " WHERE NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "' " + CRLF
		cQuery +=   " AND NUZ.D_E_L_E_T_ = '" + xFilial('NUZ') + "' " + CRLF
		cQuery +=   " AND NUZ.NUZ_CTAJUR IN (" + cTipoAj + ") " + CRLF
		cQuery +=   " AND SUBSTRING(NUZ.NUZ_CAMPO,1,3) = 'NUQ' " + CRLF
	
		cQuery := ChangeQuery(cQuery)
		cAliasQry	:= GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
		(cAliasQry)->( dbGoTop() )
	
		If !(cAliasQry)->( EOF())
			While !(cAliasQry)->( EOF())
				NUZ->(dbGoTo((cAliasQry)->NUZRECNO))
				RecLock('NUZ', .F.)
					dbDelete()
				MsUnlock()
				(cAliasQry)->( dbSkip() )
			End
		EndIf
	
		(cAliasQry)->( dbCloseArea())
	
		cQuery := " SELECT NYD.R_E_C_N_O_ NYDRECNO " + CRLF
		cQuery +=   " FROM " + RetSqlName('NYD') + " NYD " + CRLF
		cQuery +=     " WHERE NYD.NYD_FILIAL = '" + xFilial('NYD') + "' " + CRLF
		cQuery +=   " AND NYD.D_E_L_E_T_ = '" + xFilial('NYD') + "' " + CRLF
		cQuery +=   " AND NYD.NYD_CTPASJ IN (" + cTipoAj + ") " + CRLF
		cQuery +=   " AND SUBSTRING(NYD.NYD_CAMPO,1,3) = 'NUQ' " + CRLF
	
		cQuery := ChangeQuery(cQuery)
		cAliasQry	:= GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
		(cAliasQry)->( dbGoTop() )
	
		If !(cAliasQry)->( EOF())
			While !(cAliasQry)->( EOF())
				NYD->(dbGoTo((cAliasQry)->NYDRECNO))
				RecLock('NYD', .F.)
					dbDelete()
				MsUnlock()
				(cAliasQry)->( dbSkip() )
			End
		EndIf
	
		(cAliasQry)->( dbCloseArea())
	
		lErro := JurLoadAsJ()
	
	EndIf

END TRANSACTION

RestArea(aAreaNYJ)
RestArea(aAreaNUQ)
RestArea(aArea)

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} J163VldUsu()
Valida campo NVK_CUSER e gatilha campo 	NVK_CCORR

@Return lRet

@author Wellington Coelho
@since 24/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J163VldUsu()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local oModelNVK := oModel:GetModel("NVKMASTER")

If oModel <> Nil
	If !Empty(oModelNVK:GetValue("NVK_CUSER"))
		If UsrExist(oModelNVK:GetValue("NVK_CUSER"))
			lRet := .T.
		EndIf
	Else
		oModelNVK:LoadValue('NVK_CCORR', "")
		oModelNVK:LoadValue('NVK_CLOJA', "")
		oModelNVK:LoadValue('NVK_DCORR', "")
		oModelNVK:LoadValue('NVK_TIPOA', "")
		lRet := .T.
	EndIf
EndIf

Return lRet

