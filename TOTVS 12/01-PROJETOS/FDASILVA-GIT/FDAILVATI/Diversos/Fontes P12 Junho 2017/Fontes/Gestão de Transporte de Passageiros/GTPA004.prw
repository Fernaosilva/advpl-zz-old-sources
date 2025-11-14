#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA004.CH'

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA004()
Cadastro de Horários/Servicos 
 
@sample		GTPA004()

@return		oBrowse  Cadastro de Horários por Seção
 
@author		Lucas.Brustolin
@since			25/03/2015
@version		P12
/*/
//------------------------------------------------------------------------------------------
Function GTPA004()

Local oBrowse

Private aRotina	:= MenuDef()
		
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GID') 
oBrowse:SetDescription(STR0003)// "Horários/Serviços"

oBrowse:AddLegend( "GID_ATUALI == '2'", "GREEN", STR0033)	//"Trecho Atualizado"
oBrowse:AddLegend( "GID_ATUALI == '1'", "RED"	 , STR0034)	//"Trecho Desatualizado"


oBrowse:Activate()

Return Nil

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do menu
 
@sample		MenuDef()
 
@return		aRotina - Array de opções do menu
 
@author		Gislaine Sabino - Consultir
@since		26/03/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
  
Local aRotina := {}

ADD OPTION aRotina TITLE STR0001  	ACTION 	'VIEWDEF.GTPA004'	OPERATION 2 ACCESS 0 //#Visualizar
ADD OPTION aRotina TITLE STR0020 	ACTION 	'VIEWDEF.GTPA004'	OPERATION 3 ACCESS 0 //#Incluir
ADD OPTION aRotina TITLE STR0021	ACTION 	'VIEWDEF.GTPA004'	OPERATION 4 ACCESS 0 //#Alterar
ADD OPTION aRotina TITLE STR0035	ACTION 	'GTP04ATU'			OPERATION 9 ACCESS 0 //#Atualizar
ADD OPTION aRotina TITLE STR0022	ACTION 	'VIEWDEF.GTPA004'	OPERATION 5 ACCESS 0 //#Excluir

Return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample		ModelDef()
 
@return		oModel - Retorna o Modelo de Dados
 
@author		Gislaine Sabino - Consultir
@since		26/03/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel		:= Nil
Local oModelItem	:= Nil
		
Local oStruCab 	:= FWFormStruct( 1,"GID" )
Local oStruItem 	:= FWFormStruct( 1,"GIE" )

Local bPosValid	:= {|oModel|GAVldMdl(oModel)}

Local aRelacao	:= {}

oStruCab:SetProperty('GID_SENTID'	, MODEL_FIELD_INIT,	{|| ''})
oStruCab:SetProperty('GID_HORCAB'	, MODEL_FIELD_VALID, { |oModel|	LoadCabec() } )
oStruCab:SetProperty('GID_SENTID'	, MODEL_FIELD_VALID, { |oModel|	LoadGrid() } )

oStruItem:SetProperty( 'GIE_HORCAB', MODEL_FIELD_OBRIGAT, .F. )
oStruItem:SetProperty( 'GIE_HORLOC', MODEL_FIELD_OBRIGAT, .F. )
oStruItem:SetProperty( 'GIE_DESCLP', MODEL_FIELD_OBRIGAT, .F. )
oStruItem:SetProperty( 'GIE_DESCLD', MODEL_FIELD_OBRIGAT, .F. )
oStruItem:SetProperty( 'GIE_HORLOC', MODEL_FIELD_VALID, {|oModel| VldEditCpo() } )

oModel := MPFormModel():New('GTPA004',/*bPreValid */,bPosValid,/*bCommit*/, /*bCancel*/)

oModel:AddFields('GIDMASTER',/*cPai*/,oStruCab)
oModel:AddGrid('GIEDETAIL','GIDMASTER', oStruItem,/*bLinePre*/,/*bPosValid*/,/*bPreVal*/,/*bPosVal*/,/*bLoad*/)


aAdd(aRelacao,{'GIE_FILIAL'	, 'xFilial( "GID" )'})
aAdd(aRelacao,{'GIE_CODGID'	, 'GID_COD'})
aAdd(aRelacao,{'GIE_LINHA'	, 'GID_LINHA'})
aAdd(aRelacao,{'GIE_SENTID'	, 'GID_SENTID'})
aAdd(aRelacao,{'GIE_HORCAB'	, 'GID_HORCAB'})

oModel:SetRelation( 'GIEDETAIL', aRelacao, GIE->(IndexKey(1))) // Adiciona Relacionamento

oModel:GetModel('GIEDETAIL'):SetNoInsertLine()// Nao Permite inclusao no grid
oModel:GetModel('GIEDETAIL'):SetNoDeleteLine()// Nao Permite exclusao no grid


oModel:SetPrimaryKey({"GID_FILIAL","GID_LINHA","GID_SENTID", "GID_HORCAB"})

oModel:GetModel( 'GIEDETAIL' ):SetMaxLine(999999)

oModel:SetDescription(STR0003) // "Horários/Serviços"
oModel:GetModel('GIDMASTER'):SetDescription(STR0006) // "Linha"

Return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface
 
@sample		ViewDef()
 
@return		oView - Objeto do interface
 
@author		Gislaine Sabino - Consultir
@since		26/03/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oView		:= FWFormView():New()
Local oModel		:= FWLoadModel('GTPA004')
Local oStruCab	:= FWFormStruct(2,'GID',{|cCampo|!AllTrim(cCampo) $ "GID_COD,GID_SEQ,GID_SERVIC,GID_ATUALI"})
Local oStruItem	:= FWFormStruct(2,'GIE',{|cCampo|!AllTrim(cCampo) $ "GIE_CODGID,GIE_LINHA,GIE_SENTID,GIE_NLINHA"})
Local nValTotal	:= 0
	

oStruItem:SetProperty( '*'			, MVC_VIEW_CANCHANGE, .F. )
oStruItem:SetProperty( 'GIE_HORLOC', MVC_VIEW_CANCHANGE, .T. )
oStruItem:SetProperty( 'GIE_HORDES', MVC_VIEW_CANCHANGE, .T. )
oStruItem:SetProperty( 'GIE_DIA'	, MVC_VIEW_CANCHANGE, .T. )


oView:SetModel(oModel) 

oView:AddField('VIEW_GID',oStruCab,'GIDMASTER') 
oView:AddGrid('VIEW_GIE',oStruItem,'GIEDETAIL')

oView:AddIncrementField("VIEW_GIE","GIE_ITEM")


oView:CreateHorizontalBox('SUPERIOR',40) 
oView:CreateHorizontalBox('INFERIOR',60)
oView:SetOwnerView('VIEW_GID','SUPERIOR')
oView:SetOwnerView('VIEW_GIE','INFERIOR')

oView:SetDescription(STR0003) 

Return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GAVldMdl(oModel)
Validação de Modelo 
 
@sample		GAVldMdl(oModel)
 
@param		oModel - Modelo de dados
 
@return		lRet - valida se ativa a validação do modelo
 
@author		Gislaine Sabino - Consultir
@since		09/07/2014
@version	P12
@history  Convertido P/ (MVC) em 23/09/2014 
/*/
//------------------------------------------------------------------------------------------
Static Function GAVldMdl(oModel)

Local oModelItem	:= oModel:GetModel("GIEDETAIL")
Local nOperation	:= oModel:GetOperation()
Local aArea		:= GetArea()
Local aAreaGID	:= GID->( GetArea() )
Local cAliasGIC 	:= ""
Local cAlisGIF  	:= ""
Local cLinha		:= ""
Local cSeqLin		:= ""
Local cSent		:= ""
Local cHorCab		:= ""
Local nX 			:= 0
Local lGIC 		:= .F.
Local lGIF 		:= .F.
Local lRet			:= .T.

If nOperation == MODEL_OPERATION_INSERT 

	DbSelectArea("GID")		// Horários / Serviços
	GID->(DbSetOrder(2))	// GID_FILIAL+GID_LINHA+GID_SENTID+GID_HORCAB	
	
	cLinha  := FwFldGet('GID_LINHA')
	cSent	 := FwFldGet('GID_SENTID')
	cHorCab := FwFldGet('GID_HORCAB') 
	
	If GID->(DbSeek(xFilial("GID")+cLinha+cSent+cHorCab))	 
		lRet := .F.
		Help(,,"Help", "GTPA004", STR0025 , 1,0  )//Já existe cadastro para esta Linha com o mesmo horário de Cabeceira
	EndIf	
	
ElseIf oModel:GetOperation() == MODEL_OPERATION_DELETE .OR. oModel:GetOperation() == MODEL_OPERATION_UPDATE 

	cAliasGIC  := GetNextAlias() //Alias query prestação de contas
	cAliasGIF  := GetNextAlias() //Alias query escalas de veículos 

	//Query que busca Prestação de Contas para a linha ativa
	If Select(cAliasGIC) <> 0
		DbSelectArea(cAliasGIC)
		DBCloseArea()
	EndIf

	BeginSql Alias cAliasGIC
					
		SELECT 	GIC_LINHA, GIC_HORA, GIC_LOCORI, GIC_SECORI
		FROM %Table:GIC% GIC
		WHERE GIC.GIC_FILIAL = %xFilial:GIC%	
			AND GIC_LINHA  = %Exp:oModel:GetValue('GIEDETAIL','GIE_LINHA')%				
			AND GIC.%NotDel% 
		ORDER BY GIC_LINHA	
		
	EndSql 

	DbSelectArea(cAliasGIC)
	(cAliasGIC)->(DbGoTop())	
	
	For nX := 1 To oModelItem:Length()
		oModelItem:GoLine(nX)
		If !oModelItem:IsDeleted()	
			//Não permite exclusão do horário caso o mesmo esteja em prestação de contas
			While (cAliasGIC)->(!EoF()) 
				If (cAliasGIC)->GIC_HORA   = oModel:GetValue('GIEDETAIL','GIE_HORCAB') .AND.;	
				   (cAliasGIC)->GIC_LOCORI = oModel:GetValue('GIEDETAIL','GIE_IDLOCP')
					lRet := .F.
					lGIC := .T.							
				EndIf
				(cAliasGIC)->(DbSkip())
			EndDo		

		EndIf
	Next nX	
	
	If lGIC == .T.
		Help( ,,"Help", "GTPA004", STR0030 , 1, 0 )//'Este horário está sendo usado em Prestação de Contas, não é permitido alterar ou excluir.'
	EndIf
	
EndIf

RestArea(aAreaGID)
RestArea(aArea)

Return (lRet)


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LoadGrid()
Faz a carga dos dados na grid de horarios/servicos com base nos trechos definidos pela linha.
@sample		LoadGrid()

@return		
 
@author		Lucas.Brustolin
@since			07/04/2015
@version		P12
/*/
//------------------------------------------------------------------------------------------
Static Function LoadGrid()

Local oModel    	:= FWModelActive()
Local oView     	:= FWViewActive()
Local oFieldGID	:= oModel:GetModel('GIDMASTER')
Local oGridGIE	:= oModel:GetModel('GIEDETAIL')
Local aSaveLines 	:= FWSaveRows()
Local cAlias		:= GetNextAlias()
Local nTamSeq		:= TamSx3("G5I_SEQ")[1]
Local cLinha		:= ""
Local cSeq			:= ""
Local cSentido	:= ""
Local cHorCab		:= ""
Local cOrdem		:= ""
Local cWhere		:= ""
Local cLocDe		:= ""
Local cLocPara	:= ""
Local aTrechos	:= {}
Local lFirst		:= .T.
Local lRet 		:= .T.
Local nX		:= 0


oModel:GetModel('GIEDETAIL'):SetNoInsertLine(.F.)// Permite inclusao no grid
oModel:GetModel('GIEDETAIL'):SetNoDeleteLine(.F.)// Permite exclusao no grid


	//-- Dados do cabeçalho 
	cLinha		:= FwFldGet('GID_LINHA')
	cSentido	:= FwFldGet('GID_SENTID')
	cHorCab	:= FwFldGet('GID_HORCAB')	
	
	If !Empty(cLinha) .And. !Empty(cSentido)
			
		IIF(cSentido == "2", cOrdem := "%G5I.G5I_SEQ DESC %", cOrdem:= "% G5I.G5I_SEQ %")
						
		//---------------------------------------------------------------------+
		// BeginSql: Executa a busca dos trechos para serem carregados na grid.|
		//---------------------------------------------------------------------+				
		BeginSql  Alias cAlias
		
			SELECT G5I_ITEM, G5I_CODIGO, G5I_SEQ, G5I_CODLIN, G5I_LOCALI,G5I_STATUS 
			 FROM	%Table:G5I% G5I
			 WHERE G5I.G5I_FILIAL = %xFilial:G5I% AND 
					G5I.G5I_CODLIN = %Exp:cLinha%  AND 
				 	G5I.G5I_STATUS = '1'   AND 
					%notDel% 
					ORDER BY %Exp:cOrdem%		
		EndSql
				
		//---------------------------------------------------------------------+
		// Grid: Limpa o Grid para ser recarregado com os trechos da linha.    |
		//---------------------------------------------------------------------+	
		For nX := oGridGIE:Length() To 1 Step -1
			//-- Exclui tudo menos a primeira que nao é permitido.
			If nX > 1
				oGridGIE:GoLine(nX)
				oGridGIE:DeleteLine(.T.,.T.)
			EndIf
		Next nX
		

		//------------------------------------------------------------------------------------+
		// Grid: Preenche o grid com o itinerario de ida/volta com base nos trechos da linha. |
		//------------------------------------------------------------------------------------+			
		(cAlias)->( DbGoTop() )
		
		While !(cAlias)->( EOF() )
			
			cLocDe := (cAlias)->G5I_LOCALI
			cSeq	:= (cAlias)->G5I_SEQ
			
			//-- Pula para proxima linha.
			(cAlias)->( DbSkip() )
		
			If !(cAlias)->( EOF() )
				cLocPara := (cAlias)->G5I_LOCALI
			
				ConOut(AllTrim("De: "+ cLocDe +" Para: "+ cLocPara))		
		
				//-- Adiciona linha a partir do preenchimento da primeira.
				If lFirst
					lFirst := .F.
				Else
					oGridGIE:AddLine()
				EndIf		
				
								
				//--Obs: Os demais campos do relacionamento serao Setados via :SetRelation |
									
				If oGridGIE:nLine == 1			
					oGridGIE:SetValue("GIE_COD"		, GetSxEnum("GIE", "GIE_COD") )
					oGridGIE:SetValue('GIE_HORLOC'	, cHorCab )
					oGridGIE:SetValue('GIE_DIA'		, oGridGIE:GetValue('GIE_DIA') )
				Else		
					oGridGIE:SetValue('GIE_HORLOC'	, '0000' )
					oGridGIE:SetValue('GIE_DIA'		, CriaVar('GIE_DIA') )
				EndIf		
		
				oGridGIE:SetValue('GIE_LINHA'	, (cAlias)->G5I_CODLIN )
				oGridGIE:SetValue('GIE_SEQ'		, cSeq )			
				oGridGIE:SetValue('GIE_SENTID'	, cSentido )
				oGridGIE:SetValue('GIE_HORCAB'	, cHorCab)		
				oGridGIE:SetValue('GIE_IDLOCP'	, cLocDe )
				oGridGIE:SetValue('GIE_DESCLP'	, Rtrim(Posicione("GI1",1, xFilial("GI1") + Rtrim( cLocDe ),"GI1_DESCRI")))			
				oGridGIE:SetValue('GIE_HORDES'	, '0000' )
				oGridGIE:SetValue('GIE_IDLOCD'	, cLocPara )
				oGridGIE:SetValue('GIE_DESCLD'	, Rtrim(Posicione("GI1",1,xFilial("GI1") + Rtrim( cLocPara ),"GI1_DESCRI")))				
												
			EndIf
		
		EndDo
		
		FWRestRows( aSaveLines )
		oView:Refresh()
	Else
		lRet := .F.
	EndIf

oModel:GetModel('GIEDETAIL'):SetNoInsertLine()// Nao Permite inclusao no grid
oModel:GetModel('GIEDETAIL'):SetNoDeleteLine()// Nao Permite exclusao no grid

	
Return (lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LoadCabec()
Validação campo GID_HORCAB 
 
@sample		LoadCabec()
 
@param		
 
@return		lRet - validação da hora cabeceira
 
@author		Gislaine Sabino -
@since		26/03/2014  
@version	P12
@history  Convertido P/ (MVC) em 23/09/2014 
/*/
//------------------------------------------------------------------------------------------
Static Function LoadCabec()
Local oModel		:= FwModelActive()
Local oView		:= FwViewActive()
Local oFieldGID	:= oModel:GetModel("GIDMASTER")
Local oGridGIE  	:= oModel:GetModel("GIEDETAIL")
Local cHorCab1	:= oFieldGID:GetValue('GID_HORCAB')
Local cHor 		:= SUBSTR (cHorCab1,1,2)
Local cMin 		:= SUBSTR (cHorCab1,3,2)
Local nX 			:= 0
Local lRet 		:= .T.

oModel:GetModel('GIEDETAIL'):SetNoInsertLine(.F.)// Permite inclusao no grid
oModel:GetModel('GIEDETAIL'):SetNoDeleteLine(.F.)// Permite exclusao no grid

If !( Val(cHor) >= 00 .And. Val(cHor) <= 23 ) .Or.  !( Val(cMin) >= 00 .And. Val(cMin) <= 59 )
	//Help(,,"Help", "GTPA004", STR0026 , 1,0  ) //#A hora digitada é inválida.	
	lRet := .F.
EndIf

If lRet .And. Len(Alltrim(cHorCab1)) <> TamSx3("GID_HORCAB")[1]
	//Help(,,"Help", "GTPA004", STR0026 , 1,0  ) //#A hora digitada é inválida.	
	lRet := .F.
EndIf

//A Picture 
If lRet .And. At( "-", cHorCab1 ) > 0
	lRet := .F.
EndIf
	
If lRet 	
	
	oGridGIE:GoLine(1)
	
	oGridGIE:SetValue('GIE_HORLOC', cHorCab1 )	//Insere no campo GIE_HORCAB o conteúdo do campo GID_HORCAB
	
	For nX := 1 To oGridGIE:Length() 		
		oGridGIE:GoLine(nX)
		oGridGIE:SetLine(nX)
		oGridGIE:SetValue('GIE_HORCAB', cHorCab1)
	Next nX
	oGridGIE:GoLine(1)	
	oView:Refresh()	
EndIf

oModel:GetModel('GIEDETAIL'):SetNoInsertLine()// Nao Permite inclusao no grid
oModel:GetModel('GIEDETAIL'):SetNoDeleteLine()// Nao Permite exclusao no grid

Return lRet

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
VldEditCpo
Description
Não permite a edição do campo na primeira linha
do componente grid. Realiza Validacao do campo
horario local.
@owner lucas.brustolin
@author lucas.brustolin
@since 23/09/2014
@param Params
@return Valor Lógico: .T. Permite Edição do campo.
@sample Samples
@project Projects
@menu Menu
@version P12
@obs Obs
@history History
/*/
//+--------------------------------------------------------------------------
Static Function VldEditCpo()

Local oModel		:= FwModelActive()
Local oGridGIE  	:= oModel:GetModel("GIEDETAIL")
Local cCampo		:= ReadVar()
Local cConteudo	:= &(ReadVar())
Local cHor 		:= ""
Local cMin 		:= ""
Local nX 		:= 0
Local lRet 		:= .T.

//-- Valida Horário Local
If "GIE_HORLOC" $ cCampo
		
	//-- Quebra de Hora / Minuto
	cHor := SUBSTR (cConteudo,1,2)
	cMin := SUBSTR (cConteudo,3,2)
	
	//A hora digitada é inválida.
	If !( Val(cHor) >= 00 .And. Val(cHor) <= 23 ) .Or.  !( Val(cMin) >= 00 .And. Val(cMin) <= 59 )
		lRet := .F.
	EndIf
	
	//A hora digitada é inválida.	
	If lRet .And. Len(Alltrim(cConteudo)) <> TamSx3("GIE_HORLOC")[1]
		lRet := .F.
	EndIf
	
	//A Picture 9 aceita o caratere "-"
	If lRet .And. At( "-", cConteudo ) > 0
		lRet := .F.
	EndIf
EndIf

Return (lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA004()
Atualiza os trechos desatualizados do cadastro de Horarios/Servicos. 
Obs: Em uma proxima atualização está rotina deverá ser atualizada, efetuar o desuso 
das funções RecLock(() e MsUnLock()
 
@sample		GTP04ATU()

@return		
 
@author		Lucas.Brustolin
@since			25/03/2015
@version		P12
/*/
//------------------------------------------------------------------------------------------
Function GTP04ATU()

Local oMdl004 	:= Nil
Local oFieldGID	:= Nil
Local oGridGIE	:= Nil
Local cAlias		:= ""
Local cOrdem		:= ""
Local lFirst		:= .T.

//-- Dados Posicionado no Browse.
Local cItem		:= PadR("0", TamSx3("GIE_ITEM")[1]  )
Local cCodGID		:= GID->GID_COD
Local cLinha		:= GID->GID_LINHA
Local cSeq			:= GID->GID_SEQ
Local cSentido	:= GID->GID_SENTID
Local cHorCab		:= GID->GID_HORCAB
Local cAtualiza	:= 	Alltrim(GID->GID_ATUALI) // 1- Sim / 2- Nao

//-- Avalia se o reg. se encontra desatualizado
If cAtualiza == '1'

	If MsgYesNo(STR0036,STR0037)//"Deseja confirmar a atualização dos trechos?"#"Atenção"
	
		cAlias := GetNextAlias()
	
	//-- Busca os trechos atualizados na GI4 
		If Select(cAlias) <> 0
			DbSelectArea(cAlias)
			DBCloseArea()
		EndIf
	
		IIF(cSentido == "2", cOrdem := "%G5I.G5I_SEQ DESC %", cOrdem:= "% G5I.G5I_SEQ %")
						
		//-------------------------------------------------------------------+
		// BeginSql: Busca os trechos [Ativos] para serem carregados na grid.|
		//-------------------------------------------------------------------+				
		BeginSql  Alias cAlias
		
			SELECT G5I_ITEM, G5I_CODIGO, G5I_SEQ, G5I_CODLIN, G5I_LOCALI,G5I_STATUS 
			 FROM	%Table:G5I% G5I
			 WHERE G5I.G5I_FILIAL = %xFilial:G5I% AND 
					G5I.G5I_CODLIN = %Exp:cLinha%  AND 
				 	G5I.G5I_STATUS = '1'   AND 
					%notDel% 
					ORDER BY %Exp:cOrdem%		
		EndSql
				
	
		(cAlias)->( DbGoTop() )
	
		If (cAlias)->( !Eof() )
			
			BeginTran()
			
						
			DbSelectArea("GIE")
			DbSetOrder(2)//GIE_FILIAL+GIE_LINHA+GIE_SENTID+GIE_HORCAB
				
			If 	GIE->( DbSeek(xFilial("GIE") + cLinha + cSentido + cHorCab ) )
				  			
				While GIE->( !Eof() ) .And. GIE->GIE_LINHA + GIE->GIE_SENTID + GIE->GIE_HORCAB == cLinha + cSentido + cHorCab
					RecLock("GIE",.F.)
					GIE->( DbDelete() )
					GIE->( MsUnLock() )
					GIE->( DbSkip() )
				EndDo
				

				While !(cAlias)->( EOF() )
					
					cLocDe := (cAlias)->G5I_LOCALI
					cSeq	:= (cAlias)->G5I_SEQ
					
					//-- Pula para proxima linha.
					(cAlias)->( DbSkip() )
				
					If !(cAlias)->( EOF() )
			
						cLocPara := (cAlias)->G5I_LOCALI
					
						ConOut(AllTrim("De: "+ cLocDe +" Para: "+ cLocPara))		
			
						cItem := Soma1(cItem)	
						
						RecLock("GIE",.T.)
						GIE->GIE_ITEM		:= cItem
						GIE->GIE_COD	:= GetSxEnum("GIE","GIE_COD") 
						GIE->GIE_CODGID 	:= cCodGID
						GIE->GIE_LINHA 	:= cLinha
						GIE->GIE_SEQ		:= cSeq
						GIE->GIE_SENTID	:= cSentido
						GIE->GIE_HORCAB	:= cHorCab
						GIE->GIE_HORLOC	:= "0000"
						GIE->GIE_HORDES	:= "0000"
						GIE->GIE_IDLOCP	:= cLocDe
						GIE->GIE_IDLOCD	:= cLocPara
						GIE->(MsUnlock())
															
					EndIf
				
				EndDo
		
				//-- Altera cabeçalho - Alterar Flag de Desatualizado -> Atualizado.
				RecLock("GID",.F.)
				GID->GID_ATUALI := '2'
				GID->( MsUnLock() )
	
				MsgInfo(STR0038,STR0039 )	//"O Trecho foi atualizado com sucesso."#"Atualização"				
					 
			EndIf
			
			EndTran()
		
		EndIf
	EndIf	
Else
	Help(,,"Help", "GTPA004", STR0040 , 1,0  )//"O registro selecionado já se encontrada atualizado."
EndIf
	

Return

	