#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'TECA801.CH'

Static lGravou := .F.

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA801
	Browse para Visualizar os registros substituídos
		Executa o browse do Teca800 configurando o filtro da rotina
@sample 	TECA801() 
@since		04/11/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Function TECA801()

TECA800( 'TEW->TEW_DTRINI <> CTOD("") .And. TEW->TEW_DTRFIM == CTOD("")' )

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At801Subs
	Chama a view do processo de substituição
		
@sample 	At801Subs() 
@since		04/11/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Function At801Subs( cTab, nOpc, nRecno )

Local lConfirm := .F.

If TEW->TEW_DTRINI <> CTOD("") .And. TEW->TEW_DTRFIM == CTOD("") .And. TEW->TEW_DTAMNT == CTOD('')
	lGravou := .F.
	lConfirm := ( FWExecView( STR0001,'VIEWDEF.TECA801', MODEL_OPERATION_UPDATE,/*oDlg*/,; // 'Substituição de Eq. Locado'
		{||.T.}/*bCloseOk*/,/*bOk*/,/*nPercRed*/,/*aButtons*/,/*bCancel*/ ) == 0 )
	
Else
	Help(,,'AT801NOITEM',, STR0002,1,0) // 'Item não pode sofrer a substituição' 
EndIf

Return lConfirm

//------------------------------------------------------------------------------
/*/{Protheus.doc} Modeldef
	Faz a criaçaõ do modelo de dados para o processo de substituição
		
@sample 	At801Subs() 
@since		04/11/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Static Function Modeldef()

Local oObjMdl   := Nil
Local oStrSub   := FWFormStruct(1,'TEW')
Local oStrNew   := FWFormStruct(1,'TEW')

oObjMdl := MPFormModel():New('TECA801', , , {|oModel| At801Grv(oModel) } )

oStrNew:SetProperty('TEW_BAATD', MODEL_FIELD_OBRIGAT, .T.)

// ----------------------------------------------
//   Campo para receber qual status será inserido para o equipamento
//  que teve o movimento cancelado
oStrSub:AddField( STR0003, ; // cTitle  // 'Status Equipamento'
				 STR0003, ; // cToolTip  // 'Status Equipamento'
				'TEW_STATUS', ; // cIdField
				'C', ; // cTipo
				2, ; // nTamanho
				0, ; // nDecimal
				{|oMdl, cCampo, xValueNew, nLine, xValueOld| ( xValueNew $ '03+05+06' ) }, ; // bValid
				{||.T.}, ; // bWhen
				{ 	'03='+ STR0004 , ; // 'Manutenção'
					'05='+ STR0005 , ; // 'Extraviado'
					'06='+ STR0006  ;  // 'Deteriorado'
				}, ; // aValues
				.T., ; // lObrigat
				{||'03'}, ; // bInit - inicia conteúdo como manutenção
				Nil, ; // lKey
				.F., ; // lNoUpd
				.T. ) // lVirtual

oObjMdl:AddFields('SUB_TEW',/*Id Superior*/,oStrSub)
oObjMdl:AddFields('NEW_TEW','SUB_TEW',oStrNew)

oObjMdl:SetRelation('NEW_TEW',{{'TEW_FILIAL','xFilial("TEW")'},{'TEW_CODMV','TEW_SUBSTI'}},TEW->(IndexKey(1)))

oObjMdl:SetDescription(STR0007)
oObjMdl:GetModel('SUB_TEW'):SetDescription(STR0008) // 'Item Substituído'
oObjMdl:GetModel('NEW_TEW'):SetDescription(STR0009) // 'Item Substituto'

oObjMdl:SetActivate( {|oMdlGeral| At801Init( oMdlGeral ) } )

Return oObjMdl

//------------------------------------------------------------------------------
/*/{Protheus.doc} At801Init
	Inicia as informações no segundo modelo
		
@sample 	At801Init() 
@since		05/11/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Static Function At801Init( oMdl )

Local nX       := 0
Local aFields   := {'TEW_CODEQU','TEW_ORCSER','TEW_PRODUT','TEW_CODKIT','TEW_KITSEQ'}
Local cCodMv    := ''

If !lGravou
	oMdl:GetModel('SUB_TEW'):SetValue('TEW_DTAMNT', dDataBase )  // insere a data de hj na atualização do registro
	oMdl:GetModel('SUB_TEW'):SetValue('TEW_MOTIVO', '1' )  // intervenção igual a '1 - Substituição'
	
	//-------------------------------------------------------------
	//  Caso não recupere registro válido
	If !Empty( oMdl:GetModel('NEW_TEW'):SetValue( 'TEW_CODMV' ) )
		cCodMv    := GetSxeNum('TEW','TEW_CODMV')
	
		For nX := 1 To Len( aFields )
			oMdl:GetModel('NEW_TEW'):SetValue( aFields[nX], oMdl:GetModel('SUB_TEW'):GetValue(aFields[nX]) )
		Next nX
		
		oMdl:GetModel('NEW_TEW'):SetValue( 'TEW_CODMV' , cCodMv )
		oMdl:GetModel('SUB_TEW'):SetValue( 'TEW_SUBSTI', cCodMv )
		
	EndIf
EndIf

Return


//------------------------------------------------------------------------------
/*/{Protheus.doc} Viewdef
	Interface para substituição de equipamento
@sample 	Viewdef() 
@since		04/11/2013       
@version	P11.90
@return  	oRet, objeto, objeto da view
/*/
//------------------------------------------------------------------------------
Static Function Viewdef()

Local oObjView   := Nil
Local oObjMdl    := FwLoadModel('TECA801')

Local oStrSup  := FWFormStruct(2, 'TEW',{|cCpo| SelecCpos( cCpo ) } )
Local oStrInf  := FWFormStruct(2, 'TEW',{|cCpo| Selec2Cpos( cCpo ) } )

oStrSup:SetProperty( '*', MVC_VIEW_CANCHANGE, .F. )
oStrSup:SetProperty( 'TEW_OBSMNT', MVC_VIEW_CANCHANGE, .T. )

oStrInf:SetProperty( '*', MVC_VIEW_CANCHANGE, .F. )
oStrInf:SetProperty( 'TEW_BAATD', MVC_VIEW_CANCHANGE, .T. )
oStrInf:SetProperty( 'TEW_BAATD', MVC_VIEW_LOOKUP, 'AA3LOC' )

// ----------------------------------------------
//   Campo para receber qual status será inserido para o equipamento
//  que teve o movimento cancelado
oStrSup:AddField( 'TEW_STATUS', ; // cIdField
				'zz', ; // cOrdem
				STR0003, ; // cTitulo // 'Status Equipamento'
				STR0003, ; // cDescric // 'Status Equipamento'
				{ STR0010, STR0011 }, ; // aHelp
				'C', ; // cType  // COMBO
				'', ; // cPicture
				Nil, ; // nPictVar
				Nil, ; // Consulta F3
				.T., ; // lCanChange
				'01', ; // cFolder
				Nil, ; // cGroup
				{ 	'03='+ STR0004 , ; // 'Manutenção'
					'05='+ STR0005 , ; // 'Extraviado'
					'06='+ STR0006  ;  // 'Deteriorado'
				}, ; // aComboValues
				15, ; // nMaxLenCombo
				Nil, ; // cIniBrow
				.T., ; // lVirtual
				Nil ) // cPictVar

oObjView := FWFormView():New()
oObjView:SetModel(oObjMdl)

oObjView:AddField('VIEW_SUBS' , oStrSup,'SUB_TEW' )
oObjView:AddField('VIEW_NEW' , oStrInf,'NEW_TEW' )

oObjView:CreateHorizontalBox( 'VIEW_SUP', 50)
oObjView:CreateHorizontalBox( 'VIEW_INF', 50)

oObjView:SetOwnerView('VIEW_SUBS','VIEW_SUP')
oObjView:SetOwnerView('VIEW_NEW','VIEW_INF')

oObjView:EnableTitleView('VIEW_SUBS', STR0008 ) // 'Movimento Substituído'
oObjView:EnableTitleView('VIEW_NEW', STR0009 ) // 'Movimento Substituto'

Return oObjView

//------------------------------------------------------------------------------
/*/{Protheus.doc} SelecCpos
	Interface para substituição de equipamento
@sample 	Viewdef() 
@since		04/11/2013       
@version	P11.90
@return  	oRet, objeto, objeto da view
/*/
//------------------------------------------------------------------------------
Static Function SelecCpos( cCpo )

Local lRet := ( Alltrim(cCpo) $ 'TEW_CODMV+TEW_CODEQU+TEW_PRODUT+TEW_BAATD+TEW_DTSEPA+TEW_DTRINI' )

lRet := lRet .Or. ( Alltrim( cCpo ) $ 'TEW_OBSMNT+TEW_DTAMNT+TEW_ORCSER+TEW_NFSAI+TEW_SERSAI+TEW_ITSAI' )

Return lRet
//====================================
Static Function Selec2Cpos( cCpo )

Local lRet := ( Alltrim(cCpo) $ 'TEW_CODMV+TEW_CODEQU+TEW_PRODUT+TEW_BAATD+TEW_ORCSER' )

Return lRet
//------------------------------------------------------------------------------
/*/{Protheus.doc} At801Grv
	Interface para substituição de equipamento
@sample 	At801Grv() 
@since		04/11/2013       
@version	P11.90
@param  	oExp, Objeto, objeto do modelo de dados a ser gravado
@return  	lRet, Logico, status da gravação
/*/
//------------------------------------------------------------------------------
Function At801Grv( oMdlGeral )

Local lRet      := .T.
Local cCliPed   := ''
Local cLojPed   := ''
Local cItem     := StrZero( 1, TamSx3('C6_ITEM')[1] )
Local aPedCabec := {}
Local aPedItens := {}
Local xAux     := {}
Local cDescErro := ''
Local oMdlNew  := oMdlGeral:GetModel('NEW_TEW')
Local oMdlSub  := oMdlGeral:GetModel('SUB_TEW')

Private lMsErroAuto    := .F.
Private lMsHelpAuto    := .T.
Private lAutoErrNoFile := .T.

//--------------------------------------------------------------------
//  só executa a gravação dos dados 1 vez
// necessário pelo MVC não fechar a janela quando é alteração
If !lGravou  
	Begin Transaction
	
	DbSelectArea('SB1')
	SB1->( DbSetOrder( 1 ) )  // B1_FILIAL+B1_COD
	
	DbSelectArea('AA3')
	AA3->( DbSetOrder( 6 ) ) // AA3_FILIAL+AA3_NUMSER
	
	//-------------------------------------------------
	//  Gera o Pedido de Remessa para o equipamento substituto
	If lRet .And. At820CliLoj( @cCliPed, @cLojPed, oMdlNew:GetValue('TEW_CODEQU') ) .And. ;
		SB1->( DbSeek( xFilial('SB1')+oMdlNew:GetValue('TEW_PRODUT') ) )
	
		aAdd( aPedCabec, {'C5_TIPO'   , 'N', Nil } )
		aAdd( aPedCabec, {'C5_CLIENTE', cCliPed, Nil } )
		aAdd( aPedCabec, {'C5_LOJACLI', cLojPed , Nil } )
		aAdd( aPedCabec, {'C5_CONDPAG', TFJ->TFJ_CONDPG, Nil } )
		
		aAdd( xAux, {'C6_ITEM'   , cItem, Nil } )
		aAdd( xAux, {'C6_PRODUTO', oMdlNew:GetValue('TEW_PRODUT'), Nil } )
		aAdd( xAux, {'C6_QTDVEN' , 1, Nil } )
		aAdd( xAux, {'C6_PRCVEN' , SB1->B1_PRV1, Nil } )
		aAdd( xAux, {'C6_PRUNIT' , SB1->B1_PRV1, Nil } )
		aAdd( xAux, {'C6_VALOR'  , SB1->B1_PRV1, Nil } )
		aAdd( xAux, {'C6_TES'    , TFI->TFI_TES, Nil } )
		
		aAdd( aPedItens, aClone( xAux ) )
		
		lMsErroAuto := .F.
		MsExecAuto( { |x,y,z| MATA410( x, y, z ) }, aPedCabec, aPedItens, 3 )
		
		If lMsErroAuto
			lRet := .F.
			xAux := GetAutoGrLog()
			MostraErro()
		Else
			aSize( xAux, 0 )
			xAux := {}
			
			//--------------------------------------
			//  Atualiza o status do equipamento sendo substituído
			AA3->( DbSeek( xFilial('AA3')+oMdlSub:GetValue('TEW_BAATD') ) )
			
			aAdd( xAux, { 'AA3_STATUS', oMdlSub:GetValue('TEW_STATUS') } )
			
			If ( lRet := At800Status( @cDescErro, xAux, xFilial('AA3')+AA3->AA3_NUMSER ) )
				
				aSize( xAux, 0 )
				xAux := {}
				
				AA3->( DbSetOrder( 6 ) ) //AA3_FILIAL+AA3_NUMSER
				//--------------------------------------
				//  Atualiza o status do equipamento substituto
				AA3->( DbSeek( xFilial('AA3')+oMdlNew:GetValue('TEW_BAATD') ) )
				
				aAdd( xAux, { 'AA3_CODCLI', cCliPed } )
				aAdd( xAux, { 'AA3_LOJA'  , cLojPed } )
				aAdd( xAux, { 'AA3_INALOC', dDataBase } )
				aAdd( xAux, { 'AA3_FIALOC', TFI->TFI_PERFIM } )
				aAdd( xAux, { 'AA3_STATUS', '07' } ) // Status = 07 - Equipamento Separado
				
				If ( lRet := At800Status( @cDescErro, xAux, xFilial('AA3')+AA3->AA3_NUMSER ) )
				
					oMdlNew:SetValue('TEW_NUMPED', SC5->C5_NUM)
					oMdlNew:SetValue('TEW_ITEMPV', cItem)
					oMdlNew:SetValue('TEW_DTSEPA', dDatabase)
				
				EndIf
			
			EndIf
			
		EndIf
		
	EndIf
	
	lRet := lRet .And. FwFormCommit( oMdlGeral )
	
	If !lRet
		DisarmTransaction()
	EndIf
	
	End Transaction
	
	If lRet .And. !IsBlind()
		lGravou := .T.
		MsgInfo(STR0012)
	EndIf

EndIf

Return lRet
