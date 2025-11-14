#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'WMSA530.CH'
#INCLUDE "FWEDITPANEL.CH"

#DEFINE WMSA53001 "WMSA53001"
#DEFINE WMSA53002 "WMSA53002"
#DEFINE WMSA53003 "WMSA53003"
#DEFINE WMSA53004 "WMSA53004"
#DEFINE WMSA53005 "WMSA53005"
//--------------------------------------------------
/*/{Protheus.doc} WMSA530
(long_description)
@author felipe.m
@since 26/03/2015
@version 1.0
/*/
//--------------------------------------------------
Function WMSA530()
Local oBrw

Private lOperInsert := .F.
Private lOperDelete := .F.

	oBrw := FWMBrowse():New()
	oBrw:SetAlias("D0A")
	oBrw:SetDescription(STR0001) // Troca de Lotes
	oBrw:SetFilterDefault("@ D0A_PROCES = '3'")
	oBrw:Activate()
Return Nil

//--------------------------------------
/*/{Protheus.doc} MenuDef
(long_description)
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//--------------------------------------
Static Function MenuDef()
Private aRotina := {}
	ADD OPTION aRotina TITLE STR0002 ACTION "PesqBrw"       OPERATION MODEL_OPERATION_VIEW   ACCESS 0 // Pesquisar
	ADD OPTION aRotina TITLE STR0003 ACTION "WMSA530MEN(2)" OPERATION MODEL_OPERATION_VIEW   ACCESS 0 // Visualizar
	ADD OPTION aRotina TITLE STR0004 ACTION "WMSA530MEN(3)" OPERATION MODEL_OPERATION_INSERT ACCESS 0 // Incluir
	ADD OPTION aRotina TITLE STR0005 ACTION "WMSA530MEN(4)" OPERATION MODEL_OPERATION_DELETE ACCESS 0 // Excluir
Return aRotina
//---------------------------------------------------------
Function WMSA530MEN(nPos)
Local lRet       := .T.
Local aRotina    := MenuDef()
Local nOperation := 0
	nOperation  := aRotina[nPos][4]
	lOperInsert := .F.
	lOperDelete := .F.
	
	If nOperation == MODEL_OPERATION_INSERT
		lRet := Pergunte("WMSA530",.T.)
	    If lRet
	    	lRet := A530VldPrd() .And. A510VldPrd(.F.)
	    EndIf
		lOperInsert := .T.
		
	ElseIf nOperation == MODEL_OPERATION_DELETE
		lRet := A510VldOS()
		lOperDelete := .T.
	EndIf
Return Iif(lRet,FWExecView(aRotina[nPos][1],"WMSA530",nOperation,,{ || .T. },{ || .T. },0,,{ || .T. },,, ),.F.)
//--------------------------------------
/*/{Protheus.doc} ModelDef
(long_description)
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//--------------------------------------
Static Function ModelDef()
Local oModel
Local oStrD0A  := FWFormStruct(1,"D0A")
Local oStrD0B  := FWFormStruct(1,"D0B")
Local oStrTmp  := FWFormModelStruct():New()
Local bValid   := { |oModel,cField,xVal,nLine,xValAnt| ValidField(oModel,cField,xVal,nLine,xValAnt) }
Local aColsSx3 := {}

	oStrD0A:SetProperty("D0A_DOC"   ,MODEL_FIELD_INIT,{|| GetSX8Num("DCF","DCF_DOCTO") })
	oStrD0A:SetProperty('D0A_DTMOV' ,MODEL_FIELD_INIT,{|| dDataBase })
	oStrD0A:SetProperty('D0A_ENDER' ,MODEL_FIELD_VALID,bValid)
	oStrD0A:AddField(STR0006,STR0007,"D0A_UTMEND","C",1,0,{|| SetEnder() },{||.T.}/*bWhen*/,{"1","2"},.F.,{|| "2" },.F.,.F./*lNoUpd*/,.F.) // Mesmo Endereço // Utiliza mesmo endereço destino"
	
	oModel := MPFormModel():New("WMSA530",,{|oModel| ValidModel(oModel) },{|oModel| CommitMdl(oModel) })
	oModel:AddFields("A530D0A",,oStrD0A)
	oModel:SetDescription(STR0001) // Troca de Lotes
	oModel:GetModel("A530D0A"):SetDescription(STR0001) // Troca de Lotes
	
	oModel:AddGrid("A530D0B","A530D0A",oStrD0B)
	oModel:SetRelation("A530D0B", {{"D0B_FILIAL","xFilial('D0B')"},{"D0B_DOC","D0A_DOC"}} )
	oModel:GetModel("A530D0B"):SetOptional(.T.)
	
	// Criação do modelo temporário
	oStrTmp:AddTable("D14", {"LOCAL","PRODUT","LOTECT","NUMLOT","ENDER"},"Modelo temporário")
	
	// cTitulo,cTooltip,cIdField,cTipo,nTamanho,nDecimal,bValid,bWhen,aValues,lObrigat,bInit,lKey,lNoUpd,lVirtual,cValid
	oStrTmp:AddField(buscarSX3("D14_LOCAL",,aColsSX3) ,aColsSX3[1],"LOCAL" ,"C",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_PRODUT",,aColsSX3),aColsSX3[1],"PRODUT","C",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("B1_DESC",,aColsSX3)   ,aColsSX3[1],"DESC"  ,"C",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_LOTECT",,aColsSX3),aColsSX3[1],"LOTECT","C",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_NUMLOT",,aColsSX3),aColsSX3[1],"NUMLOT","C",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_ENDER",,aColsSX3) ,aColsSX3[1],"ENDER" ,"C",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_QTDEST",,aColsSX3),aColsSX3[1],"QTDEST","N",aColsSX3[3],aColsSX3[4],Nil   ,{||.F.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_QTDEST",,aColsSX3),aColsSX3[1],"QTDMOV","N",aColsSX3[3],aColsSX3[4],bValid,{||.T.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_ENDER",,aColsSX3) ,aColsSX3[1],"ENDDES","C",aColsSX3[3],aColsSX3[4],bValid,{||.T.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	oStrTmp:AddField(buscarSX3("D14_LOTECT",,aColsSX3),aColsSX3[1],"NEWLOT","C",aColsSX3[3],aColsSX3[4],bValid,{||.T.}/*bWhen*/,Nil,.F.,,.F.,.F./*lNoUpd*/,.F.)
	
	oModel:AddGrid("A530TMP","A530D0A",oStrTmp,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bLinePost*/,{|| LoadGrdTmp(oModel) })
	oModel:GetModel("A530TMP"):SetDescription(STR0008) // Produtos Selecionados
	oModel:GetModel("A530TMP"):SetOptional(.T.)
	oModel:GetMOdel("A530TMP"):SetOnlyQuery(.T.)
	oModel:GetModel('A530TMP'):SetNoInsertLine(.T.)
	oModel:GetModel('A530TMP'):SetNoDeleteLine(.T.)
	
	oModel:SetActivate({|oModel| Active(oModel) })
Return oModel

//--------------------------------------
/*/{Protheus.doc} ViewDef
(long_description)
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//--------------------------------------
Static Function ViewDef()
Local oModel  :=  ModelDef()
Local oStrD0A := FWFormStruct(2,"D0A")
Local oStrTmp := FWFormViewStruct():New()
Local oView
Local aColsSX3 := {}
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	If lOperInsert
		oStrD0A:AddField('D0A_UTMEND','10',STR0006,STR0007,Nil,'GET',"",Nil,Nil/*cLookUp*/,.T./*lCanChange*/,Nil,Nil,{"1="+STR0016,"2="+STR0017},Nil,Nil,.F.) // Mesmo Endereço // Utiliza mesmo endereço destino // Sim // Não
	EndIf
	
	oStrD0A:RemoveField('D0A_PROCES')
	oStrD0A:RemoveField('D0A_OPERAC')
	oStrD0A:SetProperty('D0A_DOC'   ,MVC_VIEW_ORDEM,'01')
	oStrD0A:SetProperty('D0A_LOCAL' ,MVC_VIEW_ORDEM,'02')
	oStrD0A:SetProperty('D0A_PRODUT',MVC_VIEW_ORDEM,'03')
	oStrD0A:SetProperty('D0A_DESC'  ,MVC_VIEW_ORDEM,'04')
	oStrD0A:SetProperty('D0A_LOTECT',MVC_VIEW_ORDEM,'05')
	oStrD0A:SetProperty('D0A_NUMLOT',MVC_VIEW_ORDEM,'06')
	oStrD0A:SetProperty('D0A_QTDMOV',MVC_VIEW_ORDEM,'08')
	oStrD0A:SetProperty('D0A_ENDER' ,MVC_VIEW_ORDEM,'09')
	oStrD0A:SetProperty('D0A_QTDMOV',MVC_VIEW_CANCHANGE,.F.)
	
	oView:AddField("VA530D0A",oStrD0A,"A530D0A")
	If lOperInsert
		oView:AddOtherObject("VD14",{|oPainel| MarkProds(oPainel,oModel,oView) })
	EndIf
	
	oView:SetViewProperty('VA530D0A','SETLAYOUT',{FF_LAYOUT_VERT_DESCR_TOP,5})
	
	// cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted
	oStrTmp:AddField("LOCAL" ,"01",buscarSX3("D14_LOCAL",,aColsSX3)        ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrTmp:AddField("PRODUT","02",buscarSX3("D14_PRODUT",,aColsSX3)       ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrTmp:AddField("DESC"  ,"03",buscarSX3("B1_DESC",,aColsSX3)          ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrTmp:AddField("LOTECT","04",buscarSX3("D14_LOTECT",,aColsSX3)       ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrTmp:AddField("NUMLOT","05",buscarSX3("D14_NUMLOT",,aColsSX3)       ,aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.)
	oStrTmp:AddField("ENDER" ,"06",buscarSX3("D14_ENDER" ,STR0009,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // End. Origem"
	oStrTmp:AddField("QTDEST","07",buscarSX3("D14_QTDEST",STR0010,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.F./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Saldo"
	oStrTmp:AddField("QTDMOV","08",buscarSX3("D14_QTDEST",STR0011,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil/*cLookUp*/,.T./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Qtd. Movimento"
	oStrTmp:AddField("ENDDES","09",buscarSX3("D14_ENDER" ,STR0012,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,"SBE"/*cLookUp*/,.T./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // End. Destino"
	oStrTmp:AddField("NEWLOT","10",buscarSX3("D14_LOTECT",STR0013,aColsSX3),aColsSX3[1],Nil,'GET',"@!",Nil,Nil/*cLookUp*/,.T./*lCanChange*/,Nil,Nil,Nil,Nil,Nil,.F.) // Novo Lote"
	
	oView:AddGrid("VA530TMP",oStrTmp,"A530TMP")
	oView:EnableTitleView("VA530TMP", STR0008) // Produtos Selecionados
	
	oView:CreateHorizontalBox('D0A',20)
	If lOperInsert
		oView:CreateHorizontalBox('D14',40)
	EndIf
	oView:CreateHorizontalBox('TMP',Iif(lOperInsert,40,75))
	
	oView:SetOwnerView("VA530D0A","D0A")
	If lOperInsert
		oView:SetOwnerView("VD14","D14")
	EndIf
	oView:SetOwnerView("VA530TMP","TMP")
	
	oView:SetCloseOnOk({|| .T. })
Return oView

Static Function Active(oModel)
Local oModelD0A := oModel:GetModel("A530D0A")
	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		oModelD0A:SetValue("D0A_LOCAL" , MV_PAR01)
		oModelD0A:SetValue("D0A_PRODUT", MV_PAR02)
		oModelD0A:SetValue("D0A_LOTECT", MV_PAR03)
		oModelD0A:SetValue("D0A_NUMLOT", MV_PAR04)
		oModelD0A:SetValue("D0A_PROCES", "3")
		oModelD0A:SetValue("D0A_OPERAC", "2")
	EndIf
Return .T.

Static Function RetFiltro()
Local cFiltro := ""
	cFiltro := " D14_LOCAL = '"+MV_PAR01+"' "
	cFiltro += " AND D14_PRODUT = '"+MV_PAR02+"' "
	If !Empty(MV_PAR03)
		cFiltro += " AND D14_LOTECT = '"+MV_PAR03+"' "
		cFiltro += " AND D14_NUMLOT = '"+MV_PAR04+"' "
	EndIf
	cFiltro += " AND D14_ENDER >= '"+MV_PAR05+"' AND D14_ENDER <= '"+MV_PAR06+"'"
	cFiltro += " AND D14_PRODUT = D14_PRDORI "
	cFiltro += " AND (D14_QTDEST - (D14_QTDSPR + D14_QTDEMP + D14_QTDBLQ)) > 0"
Return cFiltro

Static Function ValidModel(oModel)
Local oModelTmp := oModel:GetModel("A530TMP")
Local oModelD0A := oModel:GetModel("A530D0A")
Local oModelD0B := oModel:GetModel("A530D0B")
Local oEndereco := WMSDTCEndereco():New() 
Local oSeqAbast := WMSDTCSequenciaAbastecimento():New()
Local cCtrl := "01"
Local cLote := ""
Local aLotes := {}
Local lRet := .T.
Local nPos := 0
Local nI := 0

	If !lOperDelete
		For nI := 1 to oModelTmp:Length()
			oModelTmp:GoLine(nI)
			
			If !Empty(oModelTmp:GetValue("ENDDES")) .And. oModelTmp:GetValue("ENDDES") != oModelD0A:GetValue('D0A_ENDER') 
				//Carrega informações do endereço destino 
				oEndereco:SetArmazem(oModelTmp:GetValue("LOCAL"))
				oEndereco:SetEnder(oModelTmp:GetValue("ENDDES"))
				oEndereco:LoadData()
				oSeqAbast:SetArmazem(oModelTmp:GetValue("LOCAL"))
				oSeqAbast:SetProduto(oModelTmp:GetValue('PRODUT'))
				oSeqAbast:SetEstFis(oEndereco:GetEstFis())
				If !oSeqAbast:FindSeqAbt() 
					oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '',WMSA53004,WmsFmtMsg(STR0019,{{"[VAR01]",oModelTmp:GetValue('PRODUT')}}),STR0020, '', '')//O produto [VAR01] não possui a estrutura cadastrada do endereço destino informado. //Informe outro endereço ou cadastre a estrutura para o produto.
					lRet := .F.
					Exit
				EndIf
			EndIf
				
			If oModelTmp:GetValue("QTDMOV") == 0
				Loop
			EndIf
			
			If Empty(oModelTmp:GetValue("NEWLOT"))
				nPos := aScan(aLotes, {|x| x[1] == oModelTmp:GetValue("PRODUT")+oModelTmp:GetValue("LOTECT")+oModelTmp:GetValue("NUMLOT") })
				
				If nPos == 0
					cLote := NextLote( oModelTmp:GetValue("PRODUT"),"L" )
					aAdd(aLotes, {oModelTmp:GetValue("PRODUT")+oModelTmp:GetValue("LOTECT")+oModelTmp:GetValue("NUMLOT"), cLote} )
				Else
					cLote := aLotes[nPos][2]
				EndIf
				
				oModelTmp:LoadValue("NEWLOT", cLote )
			EndIf
		Next nI
		
		If lRet 
			oEndereco:SetArmazem(oModelD0A:GetValue('D0A_LOCAL'))
			oEndereco:SetEnder(oModelD0A:GetValue('D0A_ENDER'))
			oEndereco:LoadData()
			oSeqAbast:SetArmazem(oModelD0A:GetValue('D0A_LOCAL'))
			oSeqAbast:SetProduto(oModelD0A:GetValue('D0A_PRODUT'))
			oSeqAbast:SetEstFis(oEndereco:GetEstFis())
			If !oSeqAbast:FindSeqAbt()
				oModel:GetModel():SetErrorMessage( , , oModel:GetId() , '', WMSA53005, WmsFmtMsg(STR0019,{{"[VAR01]",oModelD0A:GetValue('D0A_PRODUT')}}),STR0020, '', '')//O produto [VAR01] não possui a estrutura cadastrada do endereço destino informado. //Informe outro endereço ou cadastre a estrutura para o produto.  
				lRet := .F.
			EndIf
		EndIf
		
		If lRet
			For nI := 1 to oModelTmp:Length()
				oModelTmp:GoLine(nI)
				
				If oModelTmp:GetValue("QTDMOV") == 0
					Loop
				EndIf
				
				// Construção da tabela D0B (Transferência)
				If !Empty(oModelD0B:GetValue("D0B_DOC", oModelD0B:Length()) )
					oModelD0B:AddLine()
					oModelD0B:GoLine(oModelD0B:Length())
				EndIf
				
				oModelD0B:SetValue("D0B_DOC",    oModelD0A:GetValue("D0A_DOC") )
				oModelD0B:SetValue("D0B_LOCAL",  oModelTmp:GetValue("LOCAL") )
				oModelD0B:SetValue("D0B_PRODUT", oModelTmp:GetValue("PRODUT") )
				oModelD0B:SetValue("D0B_PRDORI", oModelTmp:GetValue("PRODUT") )
				oModelD0B:SetValue("D0B_LOTECT", oModelTmp:GetValue("LOTECT") )
				oModelD0B:SetValue("D0B_NUMLOT", oModelTmp:GetValue("NUMLOT") )
				oModelD0B:SetValue("D0B_QUANT",  oModelTmp:GetValue("QTDMOV") )
				oModelD0B:SetValue("D0B_ENDORI", oModelTmp:GetValue("ENDER") )
				oModelD0B:SetValue("D0B_ENDDES", oModelD0A:GetValue("D0A_ENDER") )
				oModelD0B:SetValue("D0B_TIPMOV", "1")
				oModelD0B:SetValue("D0B_CTRL"  , cCtrl)
				
				// Construção da tabela D0B (Endereçamento)
				oModelD0B:AddLine()
				oModelD0B:GoLine(oModelD0B:Length())
				
				oModelD0B:SetValue("D0B_DOC",    oModelD0A:GetValue("D0A_DOC") )
				oModelD0B:SetValue("D0B_LOCAL",  oModelTmp:GetValue("LOCAL") )
				oModelD0B:SetValue("D0B_PRODUT", oModelTmp:GetValue("PRODUT") )
				oModelD0B:SetValue("D0B_PRDORI", oModelTmp:GetValue("PRODUT") )
				oModelD0B:SetValue("D0B_LOTECT", oModelTmp:GetValue("NEWLOT") )
				oModelD0B:SetValue("D0B_NUMLOT", oModelTmp:GetValue("NUMLOT") )
				oModelD0B:SetValue("D0B_QUANT",  oModelTmp:GetValue("QTDMOV") )
				oModelD0B:SetValue("D0B_ENDORI", oModelD0A:GetValue("D0A_ENDER") )
				oModelD0B:SetValue("D0B_ENDDES", oModelTmp:GetValue("ENDDES") )
				oModelD0B:SetValue("D0B_TIPMOV", "2")
				oModelD0B:SetValue("D0B_CTRL"  , cCtrl)
				
				cCtrl := Soma1(cCtrl)
			Next nI
		EndIf
	EndIf
	oEndereco:Destroy()
	oSeqAbast:Destroy()
Return lRet

Static Function CommitMdl(oModel)
Local lRet       := .T.
Local oModelD0A  := oModel:GetModel("A530D0A")
Local oModelTmp  := oModel:GetModel("A530TMP")
Local oRegraConv := Nil
Local oOrdServ   := WMSDTCOrdemServicoDelete():New()
Local oOrdSerExe := Nil
Local nI         := 0
Local cQuery     := ""
Local cAliasDCF  := ""
	
	Begin Transaction
		If oModel:GetOperation() == MODEL_OPERATION_DELETE
			// Caso seja um Delete, apenas deleta as integrações.
			cQuery := " SELECT DCF.DCF_ID"
			cQuery +=   " FROM "+RetSqlName("DCF")+" DCF"  
			cQuery +=  " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
			cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
			cQuery +=    " AND DCF.DCF_ORIGEM = 'D0A'"
			cQuery +=    " AND DCF.DCF_DOCTO = '"+oModelD0A:GetValue('D0A_DOC')+"' "
			cQuery +=    " AND DCF.DCF_STSERV <> 0"			
			cQuery := ChangeQuery(cQuery)
			cAliasDCF := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)
			While (cAliasDCF)->(!Eof())
				oOrdServ:SetIdDCF((cAliasDCF)->DCF_ID)
				If oOrdServ:LoadData()
					If !oOrdServ:DeleteDCF()
						lRet := .F.
					EndIf
				EndIf				
				If !lRet
					WmsMessage(oOrdServ:GetErro(),WMSA53002,5/*MSG_HELP*/)
					Exit
				EndIf				
				(cAliasDCF)->(dbSkip())
			EndDo
			// Aviso
			oOrdServ:ShowWarnig()
		EndIf		
		If lRet
			If oModel:GetOperation() == MODEL_OPERATION_INSERT
				// Limpa a grid de Saldos, para considerar os endereços com quantidade preenchida maior que 0 (zero).
				oModelTmp:SetNoDeleteLine(.F.)
				For nI := 1 To oModelTmp:Length()
					oModelTmp:GoLine(nI)
				
					If oModelTmp:GetValue("QTDMOV") == 0
						oModelTmp:DeleteLine()
						Loop
					EndIf
				Next nI
				oModelTmp:SetNoDeleteLine(.T.)
			EndIf		
		
			// Realiza o Commit dos dados D0A e D0B para serem utilizadas em metodos posteriores.
			FwFormCommit(oModel)
			
			If oModel:GetOperation() == MODEL_OPERATION_INSERT
				oRegraConv := WMSBCCRegraConvocacao():New()
				oOrdServ   := WMSDTCOrdemServicoCreate():New()
				oOrdSerExe := WMSDTCOrdemServicoExecute():New()	
				// 
				oOrdServ:SetArrLib(oRegraConv:GetArrLib())
				oOrdServ:SetDocto(oModelD0A:GetValue('D0A_DOC'))
				oOrdServ:SetOrigem("D0A")
				oOrdServ:SetTipMov("1")
				If !oOrdServ:CreateDCF()	
					Disarmtransaction()
					lRet := .F.
				EndIf
			EndIf
		EndIf	
	End Transaction
	
	// Confirmação do número sequencial do documento DCF (GetSX8Num('DCF','DCF_DOCTO')).
	If lRet .And. __lSX8
		ConfirmSX8()
	EndIf
	
	If lRet .And. oModel:GetOperation() == MODEL_OPERATION_INSERT
		// Verifica as Ordens de serviço geradas para execução automática
		If Len( oOrdServ:aLibDCF ) > 0
			For nI := 1 To Len( oOrdServ:aLibDCF )
				oOrdSerExe:SetIdDCF( oOrdServ:aLibDCF[nI] )
				If oOrdSerExe:LoadData()
					oOrdSerExe:SetArrLib( oRegraConv:GetArrLib() )
					oOrdSerExe:ExecuteDCF()
				EndIf
			Next nI
		EndIf
		
		If !Empty(oRegraConv:GetArrLib())
			oRegraConv:LawExecute()
		EndIf	
	EndIf
	// Aviso
	oOrdServ:ShowWarnig()
Return lRet

Static Function MarkProds(oPainel,oModel,oView)
Local aAreaAnt := GetArea()
Local oMarkBrw := Nil
Local lMarcar  := .F.
Local aColsSX3 := {}
	D14->(dbSetOrder(3))
	oMarkBrw := FWMarkBrowse():New()
	oMarkBrw:SetDescription(STR0014) // Itens Documentos de Entrada
	oMarkBrw:SetOwner(oPainel)
	oMarkBrw:SetAlias("D14")
	oMarkBrw:oBrowse:SetDBFFilter(.T.) 
	oMarkBrw:oBrowse:SetUseFilter(.T.)
	oMarkBrw:oBrowse:SetFixedBrowse(.T.)
	oMarkBrw:oBrowse:SetFilterDefault("@ "+RetFiltro())
	oMarkBrw:SetFieldMark('D14_OK')
	oMarkBrw:bAllMark := { || SetMarkAll(oMarkBrw:Mark(),lMarcar := !lMarcar,oMarkBrw,oModel ), oMarkBrw:Refresh(.T.),oView:Refresh()  }
	oMarkBrw:SetAfterMark({|| SetAfter(oMarkBrw,oModel), oView:Refresh() })
	oMarkBrw:SetMenuDef('')
	oMarkBrw:Activate()
	
	RestArea(aAreaAnt)
Return 

Static Function SetMarkAll(cMarca,lMarcar,oMarkBrw,oModel)
Local aAreaTable := D14->(GetArea())
	D14->(dbSetOrder(3))
	D14->(dbGoTop() )
	While !D14->(Eof())
		
		RecLock( "D14", .F. )
		D14->D14_OK := IIf( lMarcar, cMarca, '  ' )
		SetAfter(oMarkBrw,oModel)
		MsUnLock()
		
		D14->(dbSkip())
	EndDo
	RestArea( aAreaTable )
Return .T.

Static Function SetAfter(oMarkBrw,oModel)
Local aAreaAnt  := GetArea()
Local nI        := 0
Local aItensSel := {}
Local nQuant    := 0
	oModel:GetModel("A530TMP"):SetNoInsertLine(.F.)
	oModel:GetModel("A530TMP"):SetNoDeleteLine(.F.)
	
	nQuant := Iif(D14->D14_QTDEST > 0,D14->D14_QTDEST - ( D14->D14_QTDSPR + D14->D14_QTDEMP ),0)
	
	If oMarkBrw:IsMark()
		If !oModel:GetModel("A530TMP"):SeekLine( { {"LOCAL",D14->D14_LOCAL},{"ENDER",D14->D14_ENDER},{"PRODUT",D14->D14_PRODUT},{"LOTECT",D14->D14_LOTECT},{"NUMLOT",D14->D14_NUMLOT} } )
	
			If !Empty(oModel:GetModel("A530TMP"):GetValue("PRODUT"))
				oModel:GetModel("A530TMP"):AddLine()
			EndIf
			
			oModel:GetModel("A530TMP"):LoadValue("LOCAL" ,D14->D14_LOCAL)
			oModel:GetModel("A530TMP"):LoadValue("PRODUT",D14->D14_PRODUT)
			oModel:GetModel("A530TMP"):LoadValue("DESC"  ,Posicione("SB1",1,xFilial("SB1")+D14->D14_PRODUT,"B1_DESC"))
			oModel:GetModel("A530TMP"):LoadValue("LOTECT",D14->D14_LOTECT)
			oModel:GetModel("A530TMP"):LoadValue("NUMLOT",D14->D14_NUMLOT)
			oModel:GetModel("A530TMP"):LoadValue("ENDER" ,D14->D14_ENDER)
			oModel:GetModel("A530TMP"):LoadValue("QTDEST",nQuant )
			oModel:GetModel("A530TMP"):LoadValue("QTDMOV",nQuant )
			If oModel:GetModel("A530D0A"):GetValue("D0A_UTMEND") == "1"
				oModel:GetModel("A530TMP"):LoadValue("ENDDES",D14->D14_ENDER)
			EndIf
			
			oModel:GetModel("A530D0A"):LoadValue("D0A_QTDMOV", oModel:GetModel("A530D0A"):GetValue("D0A_QTDMOV") + nQuant )
		EndIf
	Else
		If oModel:GetModel("A530TMP"):SeekLine( { {"LOCAL",D14->D14_LOCAL},{"ENDER",D14->D14_ENDER},{"PRODUT",D14->D14_PRODUT},{"LOTECT",D14->D14_LOTECT},{"NUMLOT",D14->D14_NUMLOT} } )
			oModel:GetModel("A530D0A"):LoadValue("D0A_QTDMOV", oModel:GetModel("A530D0A"):GetValue("D0A_QTDMOV") - oModel:GetModel("A530TMP"):GetValue("QTDMOV") )
			oModel:GetModel("A530TMP"):DeleteLine()
		EndIf
		
		For nI := 1 To oModel:GetModel("A530TMP"):Length()
			oModel:GetModel("A530TMP"):GoLine(nI)
			If !oModel:GetModel("A530TMP"):IsDeleted()
				aAdd(aItensSel,{ oModel:GetModel("A530TMP"):GetValue("LOCAL" ,nI),;
								 oModel:GetModel("A530TMP"):GetValue("PRODUT",nI),;
								 oModel:GetModel("A530TMP"):GetValue("DESC"  ,nI),;
								 oModel:GetModel("A530TMP"):GetValue("LOTECT",nI),;
								 oModel:GetModel("A530TMP"):GetValue("NUMLOT",nI),;
								 oModel:GetModel("A530TMP"):GetValue("ENDER" ,nI),;
								 oModel:GetModel("A530TMP"):GetValue("QTDEST",nI),;
								 oModel:GetModel("A530TMP"):GetValue("QTDMOV",nI),;
								 oModel:GetModel("A530TMP"):GetValue("ENDDES",nI),;
								 oModel:GetModel("A530TMP"):GetValue("NEWLOT",nI)})
			EndIf
		Next nI
		
		oModel:GetModel("A530TMP"):ClearData()
		oModel:GetModel("A530TMP"):InitLine()
		oModel:GetModel("A530TMP"):GoLine(1)
		
		For nI := 1 To Len(aItensSel)
			If !Empty(oModel:GetModel("A530TMP"):GetValue("PRODUT"))
				oModel:GetModel("A530TMP"):AddLine()
				oModel:GetModel("A530TMP"):GoLine(nI)
			EndIf
			
			oModel:GetModel("A530TMP"):LoadValue("LOCAL" ,aItensSel[nI][1])
			oModel:GetModel("A530TMP"):LoadValue("PRODUT",aItensSel[nI][2])
			oModel:GetModel("A530TMP"):LoadValue("DESC"  ,aItensSel[nI][3])
			oModel:GetModel("A530TMP"):LoadValue("LOTECT",aItensSel[nI][4])
			oModel:GetModel("A530TMP"):LoadValue("NUMLOT",aItensSel[nI][5])
			oModel:GetModel("A530TMP"):LoadValue("ENDER" ,aItensSel[nI][6])
			oModel:GetModel("A530TMP"):LoadValue("QTDEST",aItensSel[nI][7])
			oModel:GetModel("A530TMP"):LoadValue("QTDMOV",aItensSel[nI][8])
			oModel:GetModel("A530TMP"):LoadValue("ENDDES",aItensSel[nI][9])
			oModel:GetModel("A530TMP"):LoadValue("NEWLOT",aItensSel[nI][10])
		Next nI
	EndIf
	
	oModel:GetModel("A530TMP"):SetNoInsertLine(.T.)
	oModel:GetModel("A530TMP"):SetNoDeleteLine(.T.)
	oModel:GetModel("A530TMP"):GoLine(1)
	
	RestArea(aAreaAnt)
Return 

Static Function ValidField(oModel,cField,xVal,nLine,xValAnt)
Local oView := FWViewActive()
Local lRet := .T.
Local cLocal

	If cField == "NEWLOT"
		LoteAssist(oModel,xValAnt)
	ElseIf cField == "QTDMOV"
		lRet := SetQtd(xVal,nLine,xValAnt)
	ElseIf cField == "ENDDES" .Or. cField == "D0A_ENDER"
		If cField == "ENDDES"
			cLocal := oModel:GetValue("LOCAL")
		ElseIf cField == "D0A_ENDER"
			cLocal := oModel:GetValue("D0A_LOCAL")
		EndIf
		Return Empty(oModel:GetValue(cField)) .Or. !Empty(Posicione("SBE",1,xFilial("SBE")+cLocal+oModel:GetValue(cField),"BE_LOCALIZ"))
	EndIf

	oView:Refresh()
Return lRet

Static Function LoteAssist(oModelTmp,xValAnt)
Local nLine   := oModelTmp:GetLine()
Local lAssist := .T.
Local nCount  := 0
Local nI      := 0

	For nI := 1 To oModelTmp:Length()
		oModelTmp:GoLine(nI)
		
		If oModelTmp:GetValue("PRODUT",nI)+oModelTmp:GetValue("LOTECT",nI)+oModelTmp:GetValue("NUMLOT",nI) == oModelTmp:GetValue("PRODUT",nLine)+oModelTmp:GetValue("LOTECT",nLine)+oModelTmp:GetValue("NUMLOT",nLine)
			nCount++
			
			If nI == nLine
				Loop
			EndIf
			
			If oModelTmp:GetValue("NEWLOT",nI) != xValAnt .And. !Empty(oModelTmp:GetValue("NEWLOT"))
				lAssist := .F.
				Exit
			EndIf
		EndIf
	Next nI
	
	If lAssist .And. nCount > 1
		If WmsQuestion(STR0015,WMSA53001) // Atribuir este Lote a semelhantes?
			For nI := 1 To oModelTmp:Length()
				oModelTmp:GoLine(nI)
				
				If nI == nLine .Or. oModelTmp:GetValue("PRODUT",nI)+oModelTmp:GetValue("LOTECT",nI)+oModelTmp:GetValue("NUMLOT",nI) != oModelTmp:GetValue("PRODUT",nLine)+oModelTmp:GetValue("LOTECT",nLine)+oModelTmp:GetValue("NUMLOT",nLine)
					Loop
				EndIf
				
				oModelTmp:LoadValue("NEWLOT", oModelTmp:GetValue("NEWLOT",nLine) )
				
			Next nI
		EndIf
	EndIf
	
	oModelTmp:GoLine(nLine)
Return Nil

Static Function SetEnder()
Local oModel := FWModelActive()
Local oView  := FWViewActive()
Local nI     := 0

	For nI := 1 To oModel:GetModel("A530TMP"):Length()
		oModel:GetModel("A530TMP"):GoLine(nI)
		
		If !Empty(oModel:GetModel("A530TMP"):GetValue("PRODUT"))
			If oModel:GetModel("A530D0A"):GetValue("D0A_UTMEND") == "1"
				oModel:GetModel("A530TMP"):LoadValue("ENDDES", oModel:GetModel("A530TMP"):GetValue("ENDER") )
			Else
				oModel:GetModel("A530TMP"):LoadValue("ENDDES", "" )
			EndIf
		EndIf
	Next nI

	oModel:GetModel("A530TMP"):GoLine(1)
	oView:Refresh()
Return .T.

Static Function SetQtd(xVal,nLine,xValAnt)
Local oModel := FWModelActive()
Local lRet := .T.
	lRet := oModel:GetModel("A530TMP"):GetValue("QTDEST",nLine) >= oModel:GetModel("A530TMP"):GetValue("QTDMOV",nLine)
	
	If lRet
		If xValAnt < xVal
			oModel:GetModel("A530D0A"):LoadValue( 'D0A_QTDMOV', oModel:GetModel("A530D0A"):GetValue('D0A_QTDMOV') + (xVal - xValAnt) )
		ElseIf xValAnt > xVal
			oModel:GetModel("A530D0A"):LoadValue( 'D0A_QTDMOV', oModel:GetModel("A530D0A"):GetValue('D0A_QTDMOV') - (xValAnt - xVal) )
		EndIf
	EndIf
Return lRet

Static Function LoadGrdTmp(oModel)
Local aLoad     := {}
Local cQuery    := ""
Local cAliasTmp := ""
Local aAreaAnt  := GetArea()

	cQuery := " SELECT D0B.D0B_LOCAL,"
	cQuery +=        " D0B.D0B_PRODUT,"
	cQuery +=        " D0B.D0B_LOTECT D0B1_LOTE,"
	cQuery +=        " D0B.D0B_NUMLOT,"
	cQuery +=        " D0B.D0B_ENDORI,"
	cQuery +=        " D0B.D0B_QUANT,"
	cQuery +=        " D0B2.D0B_ENDDES,"
	cQuery +=        " D0B2.D0B_LOTECT D0B2_LOTE"
	cQuery +=   " FROM "+RetSqlName("D0B")+" D0B"
	cQuery +=  " INNER JOIN (SELECT D0B_CTRL, D0B_ENDDES, D0B_LOTECT"
	cQuery +=                " FROM "+RetSqlName("D0B")+" D0B"
	cQuery +=               " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
	cQuery +=                 " AND D0B.D_E_L_E_T_ = ' '"
	cQuery +=                 " AND D0B.D0B_TIPMOV = '2'"
	cQuery +=                 " AND D0B.D0B_PRODUT = '"+oModel:GetModel("A530D0A"):GetValue("D0A_PRODUT")+"'"
	cQuery +=                 " AND D0B.D0B_DOC = '"+oModel:GetModel("A530D0A"):GetValue("D0A_DOC")+"' ) D0B2"
	cQuery +=     " ON D0B2.D0B_CTRL = D0B.D0B_CTRL"
	cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
	cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D0B.D0B_TIPMOV = '1'"
	cQuery +=    " AND D0B.D0B_PRODUT = '"+oModel:GetModel("A530D0A"):GetValue("D0A_PRODUT")+"'"
	cQuery +=    " AND D0B.D0B_DOC = '"+oModel:GetModel("A530D0A"):GetValue("D0A_DOC")+"'"
	cQuery := ChangeQuery(cQuery)
	cAliasTmp := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTmp,.F.,.T.)
	While (cAliasTmp)->(!Eof())
		aAdd(aLoad,{0, {(cAliasTmp)->D0B_LOCAL,;
						(cAliasTmp)->D0B_PRODUT,;
						Posicione("SB1",1,xFilial("SB1")+(cAliasTmp)->D0B_PRODUT,"B1_DESC"),;
						(cAliasTmp)->D0B1_LOTE,;
						(cAliasTmp)->D0B_NUMLOT,;
						(cAliasTmp)->D0B_ENDORI,;
						0,;
						(cAliasTmp)->D0B_QUANT,;
						(cAliasTmp)->D0B_ENDDES,;
						(cAliasTmp)->D0B2_LOTE}})
		
		(cAliasTmp)->(dbSkip())
	EndDo
	(cAliasTmp)->(dbCloseArea())
	
	RestArea(aAreaAnt)
Return aLoad

Static Function A530VldPrd()
Local lRet := .T.

	If !Rastro(MV_PAR02)
		WmsMessage(STR0018,WMSA53003,5/*MSG_HELP*/) //"Produto não controla Rastro (B1_RASTRO)."
		lRet := .F.
	EndIf
Return lRet