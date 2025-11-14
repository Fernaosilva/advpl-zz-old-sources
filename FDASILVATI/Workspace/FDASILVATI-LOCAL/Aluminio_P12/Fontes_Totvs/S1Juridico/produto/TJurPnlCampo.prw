#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TJurPnlCampo
CLASS TJurPnlCampo

@author Felipe Bonvicini Conti
@since 16/09/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function __JurPnlCampo() // Function Dummy
ApMsgInfo( 'JurPnlCampo -> Utilizar Classe ao inves da funcao' )
Return NIL 

CLASS TJurPnlCampo

  DATA oPanel
  DATA oDesc
  DATA oCampo
  DATA cDescCampo
  DATA cNomeTab
  DATA cNomeCampo
  DATA cCodCampo
  DATA nRow
  DATA nCol
  DATA nWidth
  DATA nHeight
  DATA Valor
  DATA VlrDefault
  DATA lVisivel
  DATA lEnable
  DATA cTipoCampo
  DATA lAlterado
  DATA aInfoCampo
  DATA aDadosCpoNVH
  DATA ClassName
  DATA bGotFocus
  DATA bLostFocus
  DATA nAlign

  METHOD New(nRow, nCol, nWidth, nHeight, oWnd, cSay, cCodCampo, bGotFocus, bLostFocus, cSugestao, lVisivel, lEnable, cF3, nAlign) CONSTRUCTOR
	METHOD Visible()
	METHOD Destroy()
	METHOD Refresh()
	METHOD SetAlign()
	METHOD GetF3()
	METHOD Limpar()
  	
ENDCLASS

METHOD New(nRow, nCol, nWidth, nHeight, oWnd, cSay, cCodCampo, bGotFocus, bLostFocus, cSugestao, lVisivel, lEnable, cF3, nAlign) Class TJurPnlCampo

Default bGotFocus  := {|| }
Default bLostFocus := {|| }
Default cSugestao  := ""
Default lVisivel   := .T.
Default lEnable	   := .F.
Default cF3        := ""
Default nAlign     := ""
	
  ::aDadosCpoNVH := GetDadosCampo(cCodCampo)  
  ::cCodCampo   := ::aDadosCpoNVH[2]
  ::cDescCampo  := IIF(Empty(cSay), cSay := ::aDadosCpoNVH[3], cSay)
  ::cNomeTab	  := ::aDadosCpoNVH[4]
  ::cNomeCampo  := ::aDadosCpoNVH[5]
	::aInfoCampo  := AVSX3(::cNomeCampo)
  ::nRow 	      := nRow
  ::nCol 	      := nCol
  ::nWidth      := nWidth
  ::nHeight     := nHeight
	::Valor       := IIF(Empty(cSugestao), CriaVar( ::cNomeCampo, .F. ), TransCpo(cSugestao, ::aInfoCampo[2], ::aInfoCampo[3]))
	::lVisivel		:= lVisivel
  ::lEnable			:= lEnable
  ::lAlterado   := .F.
  ::bGotFocus   := IIF(Empty(bGotFocus), {|| }, bGotFocus)
  ::bLostFocus  := IIF(Empty(bLostFocus), {|| }, bLostFocus)
  IF !Empty(cF3)
	  ::aDadosCpoNVH[9] := cF3
	EndIf
	::nAlign      := nAlign

  ::oPanel := tPanel():New(::nRow,::nCol,'',oWnd,,,,,,::nWidth,::nHeight,.F.,.F.)
	IF !Empty(::nAlign)
		::oPanel:Align := ::nAlign
	EndIF

	IF !::aInfoCampo[2] == 'L'
	  ::oDesc := tSay():New(01,01,{|| cSay},::oPanel,,,,,,.T.,,,10,10)
	  ::oDesc:Align := CONTROL_ALIGN_TOP
	  ::oDesc:lTransparent := .F.
  EndIf

	Do Case
	  Case ::aInfoCampo[2] == 'M'
			::oCampo := tMultiget():New(10,10,{|| },::oPanel,10,10,,,,,,.T.,,,,,::lEnable)
			::oCampo:Align := CONTROL_ALIGN_ALLCLIENT
	
		Case ::aInfoCampo[2] == 'L'
			::oCampo := TCheckBox():New(0,0, cSay,{|| },::oPanel,0,0,,,,,,,,.T.,,,)
			::oCampo:Align := CONTROL_ALIGN_ALLCLIENT

		Otherwise
			IF !Empty(::aInfoCampo[12])
				::oCampo := tComboBox():New(9,0,{|| },GetItems(::aInfoCampo[12]),;
																	  ::nWidth-2,::nHeight-11,::oPanel,,{||/*Ação*/},,,,.T.,,,,,,,,,'::Valor')
		  Else
				::oCampo := TGet():New(9,0,{|| },::oPanel,::nWidth,::nHeight-11,PesqPict(SUBSTRING(::cNomeCampo,1,3),::cNomeCampo),;
															 ,0,,,.F.,,.T.,,.F.,,.F.,.F.,,::lEnable,.F.,::GetF3(),'::Valor',,,,.T.)
		  EndIF
			::oCampo:Align := CONTROL_ALIGN_LEFT

	EndCase

	::VlrDefault := ::Valor
	::ClassName  := ::oCampo:ClassName()
	::oCampo:bGotFocus 	:= ::bGotFocus
	::oCampo:bSetGet 		:= {|u| if(Pcount()>0,::Valor:=u,::Valor) }
	::oCampo:bChange 		:= {|| ::lAlterado := !Empty(::Valor) }
	::oCampo:bLostFocus := ::bLostFocus
  
  ::nRow := ::oPanel:nTop
  ::nCol := ::oPanel:nLeft
  ::nWidth  := ::oPanel:nWidth
	::nHeight := ::oPanel:nHeight

Return Self

METHOD Visible(lEstado) Class TJurPnlCampo
  if lEstado
    ::oPanel:Show()
  Else
    ::oPanel:Hide()
  EndIF    
Return NIL

METHOD Destroy() Class TJurPnlCampo
	::Visible(.F.)
	::oCampo:bSetGet := {|| }
	::oCampo:bChange := {|| }
  FreeObj( Self )
Return NIL

METHOD Refresh() Class TJurPnlCampo
  ::oPanel:nTop 	 := ::nRow
  ::oPanel:nLeft   := ::nCol
  ::oPanel:nWidth  := ::nWidth
  ::oPanel:nHeight := ::nHeight
  ::oPanel:Refresh()
  ::oCampo:Refresh()
Return NIL

METHOD SetAlign(nAlign) Class TJurPnlCampo
	::oPanel:Align := nAlign
Return NIL

Static Function GetDadosCampo(cCodCampo)
Local aRet := {}

Default cCodCampo := ""

	IF Type(cCodCampo) == 'N'
		NVH->(DBSetOrder(1))
		IF NVH->( DBSeek(XFILIAL('NVH') + cCodCampo) )
	
			aADD( aRet, NVH->NVH_FILIAL)
			aADD( aRet, NVH->NVH_COD)
			aADD( aRet, NVH->NVH_DESC)
			aADD( aRet, NVH->NVH_TABELA)
			aADD( aRet, NVH->NVH_CAMPO)
			aADD( aRet, NVH->NVH_WHERE)
			aADD( aRet, NVH->NVH_PROPRI)
			aADD( aRet, NVH->NVH_F3DIF)
			aADD( aRet, NVH->NVH_F3CONS)
			
		EndIf
	Else
		dbSelectArea( 'SX3' )
		SX3->( dbSetOrder(2) )
		SX3->( dbSeek(cCodCampo) )
		
		aADD( aRet, xFilial(SX3->X3_ARQUIVO) )
		aADD( aRet, "")
		aADD( aRet, AllTrim(X3Titulo()) )
		aADD( aRet, SX3->X3_ARQUIVO)
		aADD( aRet, SX3->X3_CAMPO)
		aADD( aRet, "")
		aADD( aRet, "")
		aADD( aRet, .T.)
		aADD( aRet, SX3->X3_F3)
	EndIf

Return aRet

Static Function TransCpo(cValor, cTipo, nTamanho)
Local Ret

Do case
	Case cTipo == 'D'
	  Ret := CToD(cValor)
	Case cTipo == 'N'
	  Ret := VAL(cValor)
	Case cTipo == 'C' .Or. cTipo == 'M'
	  Ret := SUBSTRING(cValor,1,nTamanho)
End Case

Return Ret

Static Function GetItems(cItems)
Local cAux := '', aRet := {}
Local nI, nTam := LEN(cItems)

	aADD(aRet, '')
  For nI = 1 to nTam
		IF !(SUBSTRING(cItems,nI,1) == ';')
		  cAux := cAux + SUBSTRING(cItems,nI,1)
		Else
		 aADD(aRet, cAux)
		 cAux := ''
		EndIF
	Next
	aADD(aRet, cAux)
	
Return aRet

METHOD GetF3() Class TJurPnlCampo
Return IIF (::aDadosCpoNVH[8], IIF(!Empty(::aDadosCpoNVH[9]),::aDadosCpoNVH[9], NIL ), IIF(!Empty(::aInfoCampo[8]),::aInfoCampo[8], NIL) )

METHOD Limpar() Class TJurPnlCampo
Local lRet := .T.

	::Valor := CriaVar( ::cNomeCampo, .F. )
	
	If !Empty(::Valor)
		lRet := .F.
	EndIF

Return lRet