#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CRMA580.CH"

#DEFINE DINAMICO "1"
#DEFINE FIXO	 "2"
#DEFINE LOGICO	 "3"

Static cRoot	

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580

Cadastro de Agrupador de Registros.

@sample		CRMA580()

@param		Nenhum

@return		Nenhum

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580(uAOLMaster,uA08Detail,nOperation)

Local oBrowse	:= Nil
Local oModel  	:= Nil
Local aAutoRot	:= {}

Default uAOLMaster	:= {}
Default uA08Detail	:= {}
Default nOperation	:= MODEL_OPERATION_INSERT

If Empty( uAOLMaster )
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("AOL")
	oBrowse:SetDescription(STR0001) //"Agrupador de Registros"
	oBrowse:DisableReport()
	oBrowse:DisableDetails()
	oBrowse:Activate()
Else
	//---------------------------------------F
	// Rotina Automatica através do MVC  
	//---------------------------------------
	oModel := ModelDef()
	aAdd(aAutoRot,{"AOLMASTER",uAOLMaster})
	aAdd(aAutoRot,{"A08DETAIL",uA08Detail})
	
	FwMvcRotAuto(oModel,"AOL",nOperation,aAutoRot,/*lSeek*/,.T.) 
EndIf

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Monta estrutura de funções do Browse

@sample		MenuDef()

@param		Nenhum

@return		ExpA - Array de Rotinas

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.CRMA580" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.CRMA580" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.CRMA580" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.CRMA580" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0012 ACTION "CRMA580FAvl" 	  OPERATION 6 ACCESS 0 //"Avaliação do Agrupador Lógico"
ADD OPTION aRotina TITLE STR0006 ACTION "CRMA580NAgru" 	  OPERATION 4 ACCESS 0 //"Níveis do Agrupador"

Return aRotina

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Monta modelo de dados do Agrupador de Registros

@sample		ModelDef()

@param		Nenhum

@return		ExpO - Modelo de Dados

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()

Local oStructAOL	:= FWFormStruct(1,"AOL",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructA08	:= FWFormStruct(1,"A08",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel	:= Nil

//-------------------------------------------------------------------
// Define os gatilhos.  
//-------------------------------------------------------------------
oStructAOL:AddTrigger( "AOL_LOGTAM", "AOL_LOGPIC",, {| oModel, cField, cValue | CRM580Trigger( oModel, cField, cValue ) } )
oStructAOL:AddTrigger( "AOL_LOGDEC", "AOL_LOGPIC",, {| oModel, cField, cValue | CRM580Trigger( oModel, cField, cValue ) } )

oModel := MPFormModel():New("CRMA580",/*bPreValidacao*/,{|oModel| CRM580Pos( oModel )},/*bCommitMdl*/,/*bCancel*/)

oModel:AddFields("AOLMASTER",/*cOwner*/,oStructAOL,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:AddGrid("A08DETAIL","AOLMASTER",oStructA08,/*bLinPre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVldGrid*/,/*bLoad*/)

oModel:SetRelation("A08DETAIL",{{"A08_FILIAL","xFilial('AOL')"},{"A08_CODAGR","AOL_CODAGR"}},A08->(IndexKey(1)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
//³ Validação de linha duplicada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel("A08DETAIL"):SetUniqueLine({"A08_ENTDOM"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
//³ Regra para Pesquisa será Opcional. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oModel:GetModel("A08DETAIL"):SetOptional(.T.)

oModel:SetDescription(STR0001)//"Agrupador de Registros"

Return oModel

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Monta interface do Agrupador de Registros

@sample		ViewDef()

@param		Nenhum

@return		ExpO - Interface do Agrupador de Registros

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oStructAOL	:= FWFormStruct(2,"AOL",/*bAvalCampo*/,/*lViewUsado*/)
Local oStructA08	:= FWFormStruct(2,"A08",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("CRMA580")
Local oView	 		:= Nil

//----------------------------------------------
// Remove visualização de campos da tabela A08
//----------------------------------------------
oStructA08:RemoveField("A08_CODAGR")

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_AOL",oStructAOL,"AOLMASTER")
oView:AddGrid("VIEW_A08",oStructA08,"A08DETAIL")

//Painel Superior 
oView:CreateHorizontalBox("SUPERIOR",50)

//Painel Inferior
oView:CreateHorizontalBox("INFERIOR",50)

oView:EnableTitleView("VIEW_A08",STR0023) //"Regras de Pesquisa"

oView:SetOwnerView("VIEW_AOL","SUPERIOR") 
oView:SetOwnerView("VIEW_A08","INFERIOR") 

Return oView

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580NAgru

Verifica o tipo do agrupador e executa o modelo referente.

@sample		CRMA580NAgru()

@param		Nenhum

@return		Nenhum

@Obs		CRMA580A -> Aguprador Dinâmmico ; CRMA580B -> Aguprador Fixo

@author		Jonatas Martins
@since		11/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580NAgru()

Local aArea		:= GetArea()
Local cModelo	:= ""
Local aButtons	:= {}

If AOL->AOL_MSBLQL <> "1"
	
	aButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}	,;
				 {.F.,Nil},{.T.,Nil},{.T.,Nil},{.F.,Nil}			,;
				 {.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}
	
	// Abre os Alias referente aos modelos
	DbSelectArea("AOM")
	DbSelectArea("AON")
	
	AOM->(DbSetOrder(1))
	AON->(DbSetOrder(1))
	
	//Agrupador Dinamico
	If AOL->AOL_TIPO == "1"
		cModelo := "CRMA580A"
	//Agrupador Fixo
	ElseIf AOL->AOL_TIPO == "2"
		cModelo := "CRMA580B"
	//Agrupador Logico
	Else
		cModelo := "CRMA580F"
	EndIf
	
	FWExecView(Upper(STR0004),cModelo,MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOK*/,/*bOk*/,/*nPercReducao*/,aButtons,/*bCancel*/,/*cOperatId*/,/*cToolBar*/,/*oModelAct*/) //"Alterar"
	
Else
	MsgAlert(STR0007) //"Registro Bloqueado!"
EndIf

RestArea(aArea)

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580VldMdl(oModel)

Valida o Model do Agrupador de Registros.

@sample		CRMA580VldMdl(oModel)

@param		ExpO1 - MPFormModel do Agrupador de Registros
@return		ExpL - Verdadeiro / Falso

@author		Anderson Silva
@since		21/03/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580VldMdl(oModel)

Local lRetorno	:= .T.
Local aError	:= {}

If !oModel:VldData()
	lRetorno := .F.
	aError := oModel:GetErrorMessage()
	Help("",1,"CRMA580VLD",,aError[6],1)
EndIf

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580MXml

Monta o XML com os filtros relacionado ao nivel do agrupador.

@sample		CRMA580MXml(aFilters)

@param		ExpO1 - Array com filtros criado pelo FwFilterEdit
@return		ExpC  - XML com todas as expressões de filtros relacionado ao nivel do agrupador.

@author		Jonatas Martins
@since		24/04/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580MXml(aExpressions,aRelSel)

Local cXML	:= ""
Local nI	:= 0
Local nX	:= 0
 
cXml +=     '<Filters>'
For nI := 1 To Len(aExpressions)
	cXml +=           '<Condition>'
	cXml +=                 '<Name>'	 + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][1]) + ']]>' + '</Name>'
	cXml +=                 '<ExpADVPL>' + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][2]) + ']]>' + '</ExpADVPL>'
	cXml +=                 '<ExpSQL>'	 + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][3]) + ']]>' + '</ExpSQL>'
	cXml +=                 '<Parser>'
	For nX := 1 To Len(aExpressions[nI][4][4])
		cXml +=                 		'<Item>'
		cXml += 							'<Name>' 	 + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][4][nX][1]) +']]>' + '</Name>'
		cXml += 							'<Type>'	 + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][4][nX][2]) +']]>' + '</Type>'
		cXml += 							'<Literal>' + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][4][nX][3]) +']]>' + '</Literal>'
		cXml += 							'<ExpADVPL>' + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][4][nX][4]) +']]>' + '</ExpADVPL>'
		cXml += 							'<ExpSQL>'	 + '<![CDATA[' + CRM580ToChar(aExpressions[nI][4][4][nX][5]) +']]>' + '</ExpSQL>'
		cXml +=                 		'</Item>'
	Next nX
	cXml +=                 	'</Parser>'
	cXml +=                 '<NoCheck>'	+ CRM580ToChar(aExpressions[nI][4][5])	+  '</NoCheck>'
	cXml +=                 '<Select>'		+ CRM580ToChar(aExpressions[nI][4][6])	+ 	'</Select>'
	cXml +=                 '<FilterAsk>'	+ CRM580ToChar(aExpressions[nI][4][7])	+ 	'</FilterAsk>'
	cXml +=                 '<Alias>'		+ CRM580ToChar(aExpressions[nI][4][8])	+ 	'</Alias>'
	cXml +=                 '<Id>'			+ CRM580ToChar(aExpressions[nI][4][9])	+ 	'</Id>'
	cXml +=                 '<FilFunct>'	+ CRM580ToChar(aExpressions[nI][4][10]) +	'</FilFunct>'
	cXml +=                 '<RelDomain>'	+ '<![CDATA[' + CRM580ToChar(aExpressions[nI][5])+ ']]>' + '</RelDomain>'
	cXml +=                 '<RelCTDomain>'+ '<![CDATA[' + CRM580ToChar(aExpressions[nI][6])+ ']]>' + '</RelCTDomain>'	
	cXml +=           '</Condition>'
Next nI
cXml +=     '</Filters>'

Return(cXml)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580ToChar

Converte qualquer valor em string para adicionar nas TAGs XML.

@sample	CRM580ToChar(uValor)

@param		ExpU1 - Valor a ser convertido
@return		ExpC  - Valor convertido em caracter.

@author		Jonatas Martins
@since		24/04/2015
@version	12
/*/
//------------------------------------------------------------------------------

Static Function CRM580ToChar(uValor)

Local cChar := ""

If ValType(uValor) <> "C"
	cChar := cValToChar(uValor)
Else
	cChar := uValor
EndIf

cChar := AllTrim(NoAcento(AnsiToOem(cChar)))

Return(cChar)  

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580XTA

Converte o XML com os filtros em Array.

@sample	CRMA580XTA(cXml)

@param		ExpC1 - XML com os Filtros
@return		ExpA  - Filtros do nivel do agrupador

@author		Anderson Silva
@since		24/04/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580XTA(cXml)

Local oXmlFilter 	:= Nil
Local cError   		:= ""
Local cWarning 		:= ""
Local nX         	:= 0
Local nI         	:= 0
Local nY			:= 0
Local oFilters		:= Nil
Local aFilters		:= {}
Local aParser		:= {}
Local aRelation 	:= {}

//Gera o Objeto XML
oXmlFilter  	:= XmlParser(cXml, "_", @cError, @cWarning )
oFilters      	:= oXmlFilter:_FILTERS

If XmlChildEx( oFilters, "_CONDITION" ) <> Nil
	
	//Transforma em array quando um no tiver apenas um item
	If ( ValType(oFilters:_CONDITION ) <> "A" )
		XmlNode2Arr(oFilters:_CONDITION, "_CONDITION")
	EndIf
	
	For nX := 1 To Len(oFilters:_CONDITION)
		
		aParser := {}
		
		If XmlChildEx(oFilters:_CONDITION[nX], "_PARSER") <> Nil
			
			//Transforma em array quando um no tiver apenas um item
			If (ValType(oFilters:_CONDITION[nX]) <> "A")
				XmlNode2Arr(oFilters:_CONDITION[nX]:_PARSER, "_PARSER")
			EndIf
			
			For nI := 1 To Len(oFilters:_CONDITION[nX]:_PARSER)
				
				If XmlChildEx(oFilters:_CONDITION[nX]:_PARSER[nI], "_ITEM") <> Nil
					
					//Transforma em array quando um no tiver apenas um item
					If (ValType(oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM) <> "A") 
						XmlNode2Arr(oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM,"_ITEM")
					EndIf
					
					For nY := 1 To Len(oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM)
						
						aAdd(aParser,{	oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM[nY]:_NAME:TEXT		,;
										oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM[nY]:_TYPE:TEXT		,;
										oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM[nY]:_LITERAL:TEXT		,;
										oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM[nY]:_EXPADVPL:TEXT	,;
										oFilters:_CONDITION[nX]:_PARSER[nI]:_ITEM[nY]:_EXPSQL:TEXT 		})
						
					Next nY
					
				EndIf
				
			Next nI
			
			aAdd(aFilters,{ oFilters:_CONDITION[nX]:_NAME:TEXT		,;
							oFilters:_CONDITION[nX]:_EXPADVPL:TEXT		,;
							oFilters:_CONDITION[nX]:_EXPSQL:TEXT		,;
							aParser										,;
							&(oFilters:_CONDITION[nX]:_NOCHECK:TEXT)	,;
							&(oFilters:_CONDITION[nX]:_SELECT:TEXT)	,;
							&(oFilters:_CONDITION[nX]:_FILTERASK:TEXT),;
							oFilters:_CONDITION[nX]:_ALIAS:TEXT		,;
							oFilters:_CONDITION[nX]:_ID:TEXT			,;
							&(oFilters:_CONDITION[nX]:_FILFUNCT:TEXT) ,;
							oFilters:_CONDITION[nX]:_RELDOMAIN:TEXT	,;
							oFilters:_CONDITION[nX]:_RELCTDOMAIN:TEXT	})
			
		EndIf
		
	Next nX
	
EndIf

Return(aFilters)

//------------------------------------------------------------
/*/{Protheus.doc} CRMA580CpoEnt

Efetua validacao do campo AOL_ENTIDA

@sample	CRMA580CpoEnt(cAlias)

@param		cAlias - Valor de memória do campo AOL_ENTIDA
@return	lRet  	- Retona .T. se o registro existir na tabela AO2 e estiver ativo para agrupar

@author	Jonatas Martins
@since		15/04/2015
@version	12
@obs		Funcao executada no VALID do dicionario
/*/
//------------------------------------------------------------
Function CRMA580CpoEnt(cAlias)

Local aArea		:= GetArea()
Local aAreaAO3	:= AO3->(GetArea())
Local lRet 		:= .T.

Default cAlias := ""

DbSelectArea("AO2")
AO2->(DbSetOrder(1))
	
If !AO2->(DbSeek(xFilial("AO2")+cAlias)) .Or. AO2->AO2_AGRREG <> "1" 
	lRet := .F.
	Help("",1,"CRMA580VLD",,STR0008,1) // Entidade não encontrada ou inativa para agrupar 
EndIf

RestArea(aAreaAO3)
RestArea(aArea)
	
Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Consulta especifica montar a chave de pesquisa.

@sample		CRMA580X3P()

@param		Nenhum

@return		lRetorno - Verdadeiro / Falso

@author		Anderson Silva
@since		14/05/2015
@version	12
/*/
//------------------------------------------------------------------------------

Function CRMA580X3P()
   
Local aAreaSX3  := SX3->(GetArea())
Local aArea   	:= GetArea()
Local cReadVar	:= ReadVar()
Local cCpoVar	:= SubStr(cReadVar,4,Len(cReadVar))
Local cEntidad  := ""
Local lRetorno 	:= .F.
Local aCampos	:= {}
Local oDlg      := Nil
Local oColEnt   := Nil
Local oBrwMark  := Nil
Local oPanel    := Nil
Local oFwLayer	:= Nil
Local oLineOne	:= Nil
Local oLineTwo 	:= Nil
Local oTGet		:= Nil
Local cTGet		:= ""
Local cTitulo 	:= ""
	
Static _cChvPesq := ""

If Upper(cCpoVar)=="A08_CONTEU"
	cEntidad := FwFldGet("A08_ENTDOM")
	cTitulo  := STR0024 // "Campos da Entidade de Dominio"
Else
	cEntidad := FwFldGet("AOL_ENTIDA")
	cTitulo  := STR0025 // "Campos da Entidade do Agrupador"
EndIf

DbSelectArea("SX3")
SX3->(DbSetOrder(1)) 

If !Empty(cEntidad)
	If SX3->(DbSeek(cEntidad))
	   
	 	Do While SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cEntidad
	 		If	X3Usado(SX3->X3_CAMPO) .AND. SX3->X3_CONTEXT <> "V" 
				AAdd( aCampos,{.F.,SX3->X3_CAMPO,X3Titulo()} )
			EndIf	
	 		SX3->( DbSkip())
		EndDo 
       
    	oDlg := FWDialogModal():New()
		oDlg:SetBackground(.F.) // .T. -> escurece o fundo da janela 
		oDlg:SetTitle(cTitulo)//"Campo de Retorno" 
		oDlg:SetEscClose(.T.)//permite fechar a tela com o ESC
		oDlg:SetSize(200,300) //cria a tela maximizada (chamar sempre antes do CreateDialog)
		oDlg:EnableFormBar(.T.) 
	
		oDlg:CreateDialog() //cria a janela (cria os paineis)
		oPanel := oDlg:GetPanelMain()
		oDlg:CreateFormBar()//cria barra de botoes
       	oDlg:AddYesNoButton()	

  		oFwLayer := FwLayer():New()
		oFwLayer:init(oPanel,.F.) 
		oFWLayer:AddLine("LINEONE",10, .F.)
		oFWLayer:AddLine("LINETWO",90, .F.)
		oLineOne := oFwLayer:GetLinePanel("LINEONE")
		oLineTwo := oFwLayer:GetLinePanel("LINETWO")
	
		oTGet := TGet():New( 03,05,{||cTGet},oLineOne,0290,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cTGet,,,, )
			
       	DEFINE FWBROWSE oBrwMark  DATA ARRAY ARRAY aCampos LINE BEGIN 1 OF oLineTwo  
        	ADD MARKCOLUMN oColEnt DATA {|| IIF(aCampos[oBrwMark:At()][1],"LBOK","LBNO") } DOUBLECLICK {||aCampos[oBrwMark:At()][1] := !aCampos[oBrwMark:At()][1] ,CRM580MChv(oBrwMark,aCampos,oTGet,@cTGet)} OF oBrwMark 
			ADD COLUMN oColEnt DATA &("{ || aCampos[oBrwMark:At()][2] }") TITLE STR0017 TYPE "C" SIZE 11 OF oBrwMark		//"Campo"
			ADD COLUMN oColEnt DATA &("{ || aCampos[oBrwMark:At()][3] }") TITLE STR0018 TYPE "C" SIZE 30 OF oBrwMark	  	//"Descrição"
			oBrwMark:DisableReports()
		ACTIVATE FWBROWSE oBrwMark	

		oDlg:Activate() 
       
       If oDlg:GetButtonSelected() > 0
       	  _cChvPesq := cTGet
       	  lRetorno := .T.
       Else
       	  lRetorno := .F.	
       EndIf
        	
	EndIf
Else
	MsgAlert(STR0028) //"Problemas para identificar a entidade do agrupador."
	lRetorno := .F.
EndIf

RestArea(aAreaSX3)
RestArea(aArea)

Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580MChv()
                                   
Rotina para gerar o a chave de Origem para a mesclagem

@param	  	oBrwMark = objeto do Browse que será manipulado
		  	aCampos	 = Array contendo os dados dos registros que o Browse utiliza
		  	oTGet 	 = Objeto do campo Get que será manipulado
		 	cTGet 	 = Variavel onde será atribuido o Codigo Gerado

@return	Nenhum

@author		Anderson Silva
@since		14/05/2014
@version	12.0                
/*/
//-----------------------------------------------------------------------------
Static Function CRM580MChv(oBrwMark,aCampos,oTGet,cTGet)

Local   cMais    := "+"

Default aCampos  := {}
Default oTGet    := Nil
Default oBrwMark := Nil

cTGet := Upper(cTGet)

If ValType(oBrwMark) == "O" .AND. !Empty(aCampos) 
	If aCampos[oBrwMark:At()][1] == .T.
		If At(aCampos[oBrwMark:At()][2],cTGet) <= 0 
		   If !Empty(cTGet)
		   		cTGet += cMais + AllTrim(aCampos[oBrwMark:At()][2])
		   Else
		   		cTGet += AllTrim(aCampos[oBrwMark:At()][2])
		   EndIf
		EndIf
	ElseIf aCampos[oBrwMark:At()][1] == .F.	
	 	If At(cMais+aCampos[oBrwMark:At()][2],cTGet) > 0
	 		cTGet := StrTran(cTGet,cMais+Upper(aCampos[oBrwMark:At()][2]),"",,1)
	 	ElseIf  At(aCampos[oBrwMark:At()][2]+cMais,cTGet) > 0
	 		cTGet := StrTran(cTGet,Upper(aCampos[oBrwMark:At()][2]+cMais),"",,1)
	 	ElseIf At(aCampos[oBrwMark:At()][2],cTGet) > 0
	 	 	cTGet := StrTran(cTGet,Upper(aCampos[oBrwMark:At()][2]),"",,1)
	 	EndIf 	
	EndIf		
	If ValType(oTGet) == "O"
		oTGet:CtrlRefresh() 
	EndIf
EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580RetP
                                   
Retorna a chave de pesquisa montada pela consulta especifica.

@sample		CRMA580RetP()

@param	  	Nenhum

@return		lRetorno - Verdadeiro / Falso

@author		Anderson Silva
@since		14/05/2014
@version	12.0                
/*/
//-----------------------------------------------------------------------------
Function CRMA580RetP()
Return(_cChvPesq)   

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580VdPesq()
                                   
Valida a chave de pesquisa montada pela consulta especifica.

@sample		CRMA580VdPesq()

@param	  	Nenhum

@return		lRetorno - Verdadeiro / Falso

@author		Anderson Silva
@since		14/05/2014
@version	12.0                
/*/
//-----------------------------------------------------------------------------
Function CRMA580VdPesq()
Local aAreaSX3	:= SX3->(GetArea())
Local oMdl   		:= FWModelActive()
Local oMdlAOL		:= oMdl:GetModel("AOLMASTER")
Local oMdlA08 	:= oMdl:GetModel("A08DETAIL")
Local cEntAgr		:= oMdlAOL:GetValue("AOL_ENTIDA")
Local cChvPesq	:= AllTrim(oMdlA08:GetValue("A08_CHVPES"))
Local aCampos		:= StrTokArr(cChvPesq,"+",.T.)
Local nX			:= 0
Local lRetorno 	:= .T. 

DbSelectArea("SX3") 			
SX3->(DbSetOrder(2)) 

If !Empty(aCampos)
	For nX := 1 To Len(aCampos)
		If !( !Empty(aCampos[nX]) .AND. SX3->(DbSeek(aCampos[nX])) .AND. AllTrim(SX3->X3_CAMPO) == aCampos[nX] .And. SX3->(X3_ARQUIVO) == cEntAgr )  	
			lRetorno := .F.
			Exit
		EndIf  
	Next nX
EndIf 

If !lRetorno
	Help("",1,"HELP","CRMA580VLD",STR0020,1) //"Chave de pesquisa inválida"
EndIf

RestArea(aAreaSX3)

Return(lRetorno)    

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580VDom()
                                   
Valida a entidade de dominio.

@sample		CRMA580VDom()

@param	  	cAlias - Entidade de Origem

@return		lRetorno - Verdadeiro / Falso

@author		Anderson Silva
@since		14/05/2014
@version	12.0                
/*/ 
//-----------------------------------------------------------------------------
Function CRMA580VDom()
Local lRetorno 	:= .T.
Local cEntDom	:= FwFldGet("A08_ENTDOM")
Local cEntAgr	:= FwFldGet("AOL_ENTIDA")

If CRMXVldAli(cEntDom)
	If cEntDom == cEntAgr
		Help("",1,"HELP","CRMA580VLD",STR0021+Chr(10)+STR0022,1) //"Entidade de origem é a mesma do agrupador."##"Selecione um outra entidade para composição da pesquisa"
		lRetorno := .F.	
	EndIf
Else
	lRetorno := .F.
EndIf

Return(lRetorno)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM580FAOL
                                   
Função que filtra os agrupadores quando existe subterritório

@sample	CRM580FAOL()

@param	  	Nenhum

@return	lRetorno - Verdadeiro / Falso

@author	Anderson Silva
@since		25/05/2015
@version	12         
@Obs		Função utilizada na expressão da consulta padrão AOLESP
/*/ 
//-----------------------------------------------------------------------------
Function CRM580FAOL()

Local oMdlActive	:= FwModelActive()
Local cF3			:= "AOL"
Local lRetorno	:= .F.
Local aDadSX2		:= {}

Static _F3CodAOL := ""

If oMdlActive <> Nil

	If oMdlActive:GetId() == "CRMA640"
		If !Empty(FwFldGet("AOY_SUBTER"))
			cF3 := "AOZ"	
		EndIf
	EndIf

EndIf

lRetorno := Conpad1(,,,cF3)
	
If lRetorno
	_F3CodAOL	:= (cF3)->&(cF3 + "_CODAGR")
EndIf
	
Return(lRetorno)

//-----------------------------------------------------------------------------
/*/{Protheus.doc} CRM580RAOL
                                   
Função para retorno da consulta específica

@sample	CRM580RAOL()

@param	  	Nenhum

@return	_F3CodAOL - Variável com valor de retorno da consulta

@author	Anderson Silva
@since		25/05/2015
@version	12         
@Obs		Função utilizada no retorno da consulta padrão AOLESP
/*/ 
//-----------------------------------------------------------------------------
Function CRM580RAOL()
Return(_F3CodAOL)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580Trigger
Trigger dos campos AOL_LOGTAM e AOL_LOGDEC. 

@param oModel, objeto, Modelo de dados. 
@param cField, caracter, Campo a ser pesquisado. 
@param cValue, caracter, Conteúdo do campo a ser pesquisado. 
@return cReturn, caracter, Descrição do campo. 

@author     Valdiney V GOMES
@since      17/06/2015
/*/
//------------------------------------------------------------------------------
Static Function CRM580Trigger( oModel, cField, xValue )
	Local cReturn 		:= ""
	Local cType 		:= oModel:GetValue("AOL_LOGTIP")

	Default oModel		:= Nil 
	Default cField		:= ""
	Default xValue		:= ""

	If ( cField == "AOL_LOGTAM" )	
		//-------------------------------------------------------------------
		// Define a picture para campos caracter. 
		//-------------------------------------------------------------------	
		If ( cType == "1" )
			cReturn := "@!"
		//-------------------------------------------------------------------
		// Define a picture para campos numéricos sem decimal. 
		//-------------------------------------------------------------------	
		ElseIf( cType == "2" )
			cReturn := FwSuggestP( xValue, oModel:GetValue("AOL_LOGDEC") ) 
		EndIf 
	ElseIf ( cField == "AOL_LOGDEC" )
		//-------------------------------------------------------------------
		// Define a picture para campos numéricos com decimal. 
		//-------------------------------------------------------------------
		If ( cType == "2" )
			cReturn := FwSuggestP( oModel:GetValue("AOL_LOGTAM"), xValue ) 
		EndIf
	EndIf 
Return cReturn   

//--------------------------------------------------------------------
/*/{Protheus.doc} CRM580Pos                      
Função de pós validação do modelo de dados

@param	oModel, objeto, Objeto com a estrutura do modelo de dados do formulário 
@return	lRet, lógico, Retorno da validação

@author		Jonatas Martins
@since		15/06/2015 
/*/
//-------------------------------------------------------------------- 
Static Function CRM580Pos( oModel )
	Local lRetorno := CRM580ALVld( oModel )
Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580Group
Retorna Array contendo a código do nível e descrição do agrupador do qual 
a chave pesquisa pertence. Caso a chave não seja localizada, retorna INDEFINIDO.

@param aPool, array, Retorno da função CRMA580E. 
@param aKey, array, Chave que será procurada no formato {{CAMPO, VALOR}, ...}. 
@param [lParent], lógico, Retorna apenas os níveis mais altos. 
@param [lTree], lógico, Retorna toda a descrição de toda hierarquia de um nível. 
@param [oMapKey], objeto, HashMap para aceleração de busca. 
@return aGroup, array, Array no formato {AGRUPADOR, NÍVEL, ID, DESCRICÃO}.

@author  Valdiney V GOMES
@since   13/05/2015
/*/
//-------------------------------------------------------------------
Function CRMA580Group( aPool, aKey, lParent, lTree, oMapKey )
	Local bError 		:= ErrorBlock( { || lMatch := .F. } )
	Local aGroup		:= {}
	Local aLevel		:= {}
	Local aArea			:= GetArea()
	Local cGroup		:= ""
	Local cLevel		:= CRMA580Root()
	Local cID			:= CRMA580Root()
	Local cDescription	:= STR0009 //"INDEFINIDO"
	Local cQuery		:= ""
	Local cField		:= ""
	Local cKey			:= ""
	Local cResultSet 	:= ""
	Local nLevel		:= 0
	Local nKey			:= 0
	Local lMatch		:= .F. 

	Default aPool 		:= {}
	Default aKey		:= {}
	Default lParent		:= .F. 
	Default lTree		:= .F. 
		
	//-------------------------------------------------------------------
	// Monta a chave para a busca no cache.  
	//-------------------------------------------------------------------
	For nKey := 1 To Len( aKey ) 
		cField	+= aKey[nKey][1]
		cKey	+= cBIStr( aKey[nKey][2] )
	Next nKey

	If ( ! Empty( aPool ) ) 
		//-------------------------------------------------------------------
		// Verifica se a chave procurada está em cache.  
		//-------------------------------------------------------------------
		If ( Empty( oMapKey ) .Or. ( ! oMapKey:Get( xFilial( aPool[1][3] ) + aPool[1][1] + cField + cKey, @aGroup ) ) )
			//-------------------------------------------------------------------
			// Recupera os níveis do agrupador.  
			//-------------------------------------------------------------------			
			aLevel := aPool[1][4]
			
			//-------------------------------------------------------------------
			// Ordena a busca do menor para o maior nível do agrupador.  
			//-------------------------------------------------------------------	
			aSort( aLevel,,,{|x,y| x[2] > y[2] } )	
	
			//-------------------------------------------------------------------
			// Busca a chave nos níveis do agrupador. 
			//-------------------------------------------------------------------	
			For nLevel := 1 To Len( aLevel )
				If  !( lParent ) .Or. ( lParent .And. aPool[1][4][nLevel][2] == CRMA580Root() )
					If ( aPool[1][2] == LOGICO )
						//-------------------------------------------------------------------
						// Recupera a expressão AdvPL.  
						//-------------------------------------------------------------------					
						cAdvPL := CRMA580AdvPL( aPool, aLevel[nLevel][1], aKey ) 

						//-------------------------------------------------------------------
						// Avalia a expressão AdvPL.    
						//-------------------------------------------------------------------
						BEGIN SEQUENCE	
							lMatch := &( cAdvPL )	
							lMatch := If ( ValType( lMatch ) == "L", lMatch, .F. )
						END SEQUENCE
					ElseIf ( aPool[1][2] == FIXO )
						//-------------------------------------------------------------------
						// Identifica se a chave está agrupada em um nível fixo.    
						//-------------------------------------------------------------------
						AON->( DBSetOrder( 1 ) )
						
						lMatch :=  ( AON->( DBSeek( xFilial("AON") + aPool[1][1] + aLevel[nLevel][1] + aPool[1][3] + cKey ) ) )
					ElseIf ( aPool[1][2] == DINAMICO )
						//-------------------------------------------------------------------
						// Recupera a instrução SQL.  
						//-------------------------------------------------------------------
						cQuery 	:= CRMA580SQL( aPool, aLevel[nLevel][1], aPool[1][3], aKey )
		
						//-------------------------------------------------------------------
						// Executa a instrução SQL.  
						//-------------------------------------------------------------------	
						DBUseArea( .T., "TOPCONN", TCGenQry( ,, changeQuery( cQuery ) ), "TMP", .F., .T. )
		
						//-------------------------------------------------------------------
						// Identifica se a chave está agrupada no nível.    
						//-------------------------------------------------------------------
						lMatch := ! ( TMP->( Eof() ) )
						
						//-------------------------------------------------------------------
						// Fecha a área de trabalho temporária.    
						//-------------------------------------------------------------------
						TMP->( DBCloseArea() )		
					EndIf  
					
					//-------------------------------------------------------------------
					// Finaliza a busca quando agrupa.    
					//-------------------------------------------------------------------
					If ( lMatch )
						AOM->( DBSetOrder( 1 ) )
						
						//-------------------------------------------------------------------
						// Posiciona no nível.  
						//-------------------------------------------------------------------
						If ( AOM->( DBSeek( xFilial("AOM") + aPool[1][1] + aLevel[nLevel][1] ) ) )	
							cGroup			:= AOM->AOM_CODAGR
							cLevel			:= AOM->AOM_CODNIV
							cID				:= AOM->AOM_IDINT
							cDescription	:= If ( lTree, CRMA580Tree( aPool, cLevel ), AOM->AOM_DESCRI )
		
							//-------------------------------------------------------------------
							// Adiciona o resultado em cache para acelerar a busca.  
							//-------------------------------------------------------------------
							If ! ( Empty( oMapKey ) )
								oMapKey:Set( xFilial( aPool[1][3] ) + aPool[1][1] + cField + cKey, { cGroup, cLevel, cID, cDescription } ) 
							EndIf
						EndIf 
						
						//-------------------------------------------------------------------
						// Finaliza a busca.    
						//-------------------------------------------------------------------
						Exit
					EndIf	
				EndIf 
			Next nLevel 
		
			//-------------------------------------------------------------------
			// Retorna a identificação do grupo.  
			//-------------------------------------------------------------------	
			aAdd( aGroup, cGroup )
			aAdd( aGroup, cLevel )
			aAdd( aGroup, AllTrim( cID ) )
			aAdd( aGroup, AllTrim( cDescription ) )
		EndIf
	EndIf 
	
	RestArea( aArea	)
	
	ErrorBlock( bError ) 
Return aGroup

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580Tree
Retorna a descrição de um nível do agrupador considerando toda a sua 
hierarquia. 

@param aPool, array, Retorno da função CRMA580E.  
@param cLevel, caracter, Nível do agrupador que será analisado.  
@param cTree, caracter, Uso interno. 
@param aTree, array, Uso interno. 
@return cTree, caracter, Descrição do nível do agrupador.

@author  Valdiney V GOMES
@since   22/04/2015
/*/
//-------------------------------------------------------------------
Static Function CRMA580Tree( aPool, cLevel, cTree, aTree )
 	Local cDescription 	:= ""
 	Local nLevel 		:= 0

	Default cLevel 		:= ""
	Default cTree		:= ""
	Default aPool		:= {}
	Default aTree		:= {}

	For nLevel := 1 To Len( aPool[1][4] )	
		If ( aPool[1][4][nLevel][1] == cLevel )
			//-------------------------------------------------------------------
			// Monta a hierarquia dos níveis do agrupador.  
			//-------------------------------------------------------------------
			AOM->( DBSetOrder( 1 ) )
			
			If ( AOM->( DBSeek( xFilial("AOM") + aPool[1][1] + aPool[1][4][nLevel][1] ) ) )	
				aAdd( aTree, AOM->AOM_CODAGR )
				
				cDescription := AllTrim( AOM->AOM_DESCRI )
				cTree		 := If ( Empty( cTree ), cDescription, cDescription + " - " + cTree )
			EndIf 
			
			//-------------------------------------------------------------------
			// Recupera a descrição do nível superior do agrupador.  
			//-------------------------------------------------------------------			
			If ! ( aPool[1][4][nLevel][2] == CRMA580Root() )
				CRMA580Tree( aPool, aPool[1][4][nLevel][2], @cTree )
			EndIf 
		EndIf 
	Next nLevel
Return cTree

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580Condition
Retorna Array no formato {JOINS, WHERE} contendo as regras para montagem 
da filtro na entidade principal do agrupador. 

@param aPool, array, Retorno da função CRMA580E.  
@param cLevel, caracter, Nível para o qual a condição será retornada.
@param cEntity, caracter, Entidade principal do agrupador. 
@param aJoin, array, Uso interno. 
@param aWhere, array, Uso interno.
@return aCondition, array, Array no formato {JOINS, WHERE} 

@author  Valdiney V GOMES
@since   13/05/2015
/*/
//-------------------------------------------------------------------
Static Function CRMA580Condition( aPool, cLevel, cEntity, aJoin, aWhere )
	Local bError 		:= ErrorBlock( { || } )
	Local aCondition	:= {}
	Local aLevel		:= {}
	Local aToken		:= {}
	Local cExpression	:= ""
	Local nLevel 		:= 0
	Local nFilter		:= 0
	Local nTable		:= 0
	Local nToken		:= 0

	Default cLevel 		:= ""
	Default cEntity		:= ""
	Default aPool		:= {}
	Default aJoin 		:= {}
	Default aWhere		:= {}

	If ( ! Empty( aPool ) ) 
		//-------------------------------------------------------------------
		// Recupera os níveis do agrupador.  
		//-------------------------------------------------------------------			
		aLevel := aPool[1][4]
		
		//-------------------------------------------------------------------
		// Busca as condições de filtro nos níveis do agrupador. 
		//-------------------------------------------------------------------	
		For nLevel := 1 To Len( aLevel )	
			//-------------------------------------------------------------------
			// Recupera as condições do nível analisado.  
			//-------------------------------------------------------------------
			If ( aLevel[nLevel][1] == cLevel )
				For nFilter := 1 To Len( aLevel[nLevel][3] ) 
					If ( aLevel[nLevel][3][nFilter][1] == cEntity .Or. aPool[1][2] == LOGICO )
						If ( aPool[1][2] == LOGICO )
							//-------------------------------------------------------------------
							// Recupera a expressão AdvPL.  
							//-------------------------------------------------------------------	
							cExpression := StrTran( aLevel[nLevel][3][nFilter][3], '"', "'" )
						Else
							//-------------------------------------------------------------------
							// Recupera a expressão SQL.  
							//-------------------------------------------------------------------
							cExpression := aLevel[nLevel][3][nFilter][4]
						EndIf 

						//-------------------------------------------------------------------
						// Recupera os camponentes da expressão.  
						//-------------------------------------------------------------------	
						If ! ( Empty( cExpression ) )
							aToken := StrTokArr( cExpression, "#" )
						EndIf 
						
						//-------------------------------------------------------------------
						// Avalia os componentes da expressão.   
						//-------------------------------------------------------------------
						BEGIN SEQUENCE	
							For nToken := 1 To Len( aToken )	
								If ( "FWMNTFILDT" $ Upper( aToken[nToken] ) )
									aToken[nToken] := &( aToken[nToken] )
								EndIf 
							Next nToken	
						END SEQUENCE	

						//-------------------------------------------------------------------
						// Monta a expressão.  
						//-------------------------------------------------------------------
						cExpression := cBIConcatWSep( "", aToken )

						//-------------------------------------------------------------------
						// Adiciona a condição de filtro.  
						//-------------------------------------------------------------------
 						aAdd( aWhere, "(" + cExpression + ")" ) 
					Else
						//-------------------------------------------------------------------
						// Identifica se uma tabela já foi referenciada no INNER JOIN.  
						//-------------------------------------------------------------------
						nTable := aScan( aJoin, { |x|	x[1] == aLevel[nLevel][3][nFilter][1] .And.;
														x[3] == aLevel[nLevel][3][nFilter][5] .And.; 
														x[4] == aLevel[nLevel][3][nFilter][6] } )
														
						//-------------------------------------------------------------------
						// Adiciona a condição para o INNER JOIN.  
						//-------------------------------------------------------------------	
						If ! ( Empty( nTable ) )
							aJoin[nTable][2] := aJoin[nTable][2] + " AND " + "(" + aLevel[nLevel][3][nFilter][4] + ")"
						Else
							aAdd( aJoin,;
							 { 	aLevel[nLevel][3][nFilter][1],;
							 	"(" + aLevel[nLevel][3][nFilter][4] + ")",;
							 	aLevel[nLevel][3][nFilter][5],;
							 	aLevel[nLevel][3][nFilter][6] } ) 
						EndIf 
					EndIf 				
				Next nFilter
				
				//-------------------------------------------------------------------
				// Recupera as condições de filtro dos pais.  
				//-------------------------------------------------------------------			
				If ! ( aLevel[nLevel][2] == CRMA580Root() )
					CRMA580Condition( aPool, aLevel[nLevel][2], cEntity, @aJoin, @aWhere )
				EndIf 
			EndIf 
		Next nLevel
	EndIf 

	ErrorBlock( bError ) 

	//-------------------------------------------------------------------
	// Retorna as condições.  
	//-------------------------------------------------------------------	
	aAdd( aCondition, aJoin )
	aAdd( aCondition, aWhere )
Return aCondition 

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580SQL
Retorna a condição SQL que atende a um filtro para um nível do agrupador. 

@param aPool, array, Retorno da função CRMA580E.  
@param cLevel, caracter, Nível para o qual a condição será retornada.
@param cEntity, caracter, Entidade principal do agrupador. 
@param aKey, array, Array no formato {{CAMPO, VALOR}, ...}
@return cQuery, caracter, Instruçao SQL

@author  Valdiney V GOMES
@since   13/05/2015
/*/
//-------------------------------------------------------------------
Function CRMA580SQL( aPool, cLevel, cEntity, aKey ) 
	Local aCondition	:= {}
	Local cQuery		:= ""
	Local cField		:= ""
	Local cJoinAlias	:= ""
	Local cPrefix		:= ""
	Local nLevel		:= 0
	Local nJoin 		:= 0
	Local nKey 			:= 0
	
	Default aPool		:= {}
	Default aKey		:= {}
	Default cLevel		:= ""
	Default cEntity		:= ""

	//-------------------------------------------------------------------
	// Verifica se pode gerar expressão SQL.  
	//-------------------------------------------------------------------
	If ( aPool[1][2] == DINAMICO ) 
		//-------------------------------------------------------------------
		// Recupera as condições de filtro do nível analisado do agrupador.  
		//-------------------------------------------------------------------
		aCondition := CRMA580Condition( aPool, cLevel, cEntity )
	
		//-------------------------------------------------------------------
		// Monta a instrução SQL.  
		//-------------------------------------------------------------------
		cQuery := " SELECT " + cEntity + ".R_E_C_N_O_"  + " FROM " + RetSQLName( cEntity ) + " " + cEntity
	
		//-------------------------------------------------------------------
		// Verifica se deve adicionar INNER JOIN.  
		//-------------------------------------------------------------------
		For nJoin := 1 To Len( aCondition[1] )
			//-------------------------------------------------------------------
			// Determina o prefixo dos campos da tabela.  
			//-------------------------------------------------------------------				
			If ( Substr( aCondition[1][nJoin][1], 1, 1 ) == "S" )
				cPrefix := Substr( aCondition[1][nJoin][1], 2 ) 
			Else
				cPrefix := aCondition[1][nJoin][1] 
			EndIf 			
					
			//-------------------------------------------------------------------
			// Define o alias para o INNER JOIN.  
			//-------------------------------------------------------------------		
			cJoinAlias :=  aCondition[1][nJoin][1] + AllTrim( Str( nJoin ) )
	
			//-------------------------------------------------------------------
			// Adiciona o INNER JOIN.  
			//-------------------------------------------------------------------
			cJoin 	:= " INNER JOIN " + RetSQLName( aCondition[1][nJoin][1] ) + " " + cJoinAlias
			cJoin 	+= " ON " 
			
			//-------------------------------------------------------------------
			// Relaciona as entidades pela chave estrangeira.   
			//-------------------------------------------------------------------	
			cJoin 	+= aCondition[1][nJoin][3] + " = " + aCondition[1][nJoin][4]  	
			cJoin 	+= " AND "
	
			//-------------------------------------------------------------------
			// Relaciona as entidades pelo filtro do agrupador.   
			//-------------------------------------------------------------------
			cJoin 	+= aCondition[1][nJoin][2]
			cJoin 	+= " AND "
			
			//-------------------------------------------------------------------
			// Adiciona o campo FILIAL.  
			//-------------------------------------------------------------------
			cJoin += cPrefix + "_FILIAL = '" + xFilial( aCondition[1][nJoin][1] )  + "'"
			cJoin += " AND "
	
			//-------------------------------------------------------------------
			// Adiciona o alias do INNER JOIN aos campos.  
			//-------------------------------------------------------------------
			cQuery += StrTran( cJoin, cPrefix + "_", cJoinAlias + "." + cPrefix + "_" )   		
			
			//-------------------------------------------------------------------
			// Adiciona o campo D_E_L_E_T_.   
			//-------------------------------------------------------------------
			cQuery += cJoinAlias + ".D_E_L_E_T_ = ' '" 	
		Next nJoin					
	
		//-------------------------------------------------------------------
		// Adiciona o WHERE.  
		//-------------------------------------------------------------------	
		cQuery += " WHERE "
	
		//-------------------------------------------------------------------
		// Adiciona as condições do agrupador.  
		//-------------------------------------------------------------------	
		If ! ( Len( aCondition[2] ) == 0 )
			cQuery += cBIConcatWSep( " AND ", aCondition[2] )
			cQuery += " AND "
		EndIf 	
		
		//-------------------------------------------------------------------
		// Adiciona a chave de busca.  
		//-------------------------------------------------------------------			
		For nKey := 1 To Len( aKey )
			If ( ";" $ cBIStr( aKey[nKey][2] ) ) 
				cQuery += aKey[nKey][1] + " IN " + FormatIn( aKey[nKey][2], ";" ) 
			Else
				cQuery += aKey[nKey][1] + " = '" + cBIStr( aKey[nKey][2] ) + "'"	
			EndIf
	
			cQuery += " AND "
		Next nKey
	
		//-------------------------------------------------------------------
		// Adiciona o campo FILIAL.  
		//-------------------------------------------------------------------
		If ( Substr( cEntity, 1, 1 ) == "S" )
			cQuery += Substr( cEntity, 2 ) + "_FILIAL = '" + xFilial( cEntity )  + "'"
			cQuery += " AND "
		Else
			cQuery += cEntity + "_FILIAL = '" + xFilial( cEntity )  + "'"
			cQuery += " AND "
		EndIf 	
		
		//-------------------------------------------------------------------
		// Adiciona o campo D_E_L_E_T_.   
		//-------------------------------------------------------------------
		cQuery += cEntity + ".D_E_L_E_T_ = ' '" 
		
		//-------------------------------------------------------------------
		// Define os operadores de concatenação.   
		//-------------------------------------------------------------------
		If ( ! "MSSQL" $ TCGetDB() )
			cQuery := StrTran( cQuery, "+", "||" )
		EndIf 	
	EndIf 
Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580AdvPL
Retorna a expressão AdvPL que atende a um filtro para um nível do agrupador. 

@param aPool, array, Retorno da função CRMA580E.  
@param cLevel, caracter, Nível para o qual a condição será retornada.
@param aKey, array, Array no formato {{CAMPO, VALOR}, ...}
@return cQuery, caracter, Instruçao SQL

@author  Valdiney V GOMES
@since   18/06/2015
/*/
//-------------------------------------------------------------------
Function CRMA580AdvPL( aPool, cLevel, aKey ) 
	Local cAdvPL		:= ""
	Local cKey			:= ""
	Local cType			:= ""
	Local nKey			:= 0
	Local xKey 			:= Nil 
	
	Default aPool		:= {}
	Default aKey		:= {}
	Default cLevel		:= ""

	//-------------------------------------------------------------------
	// Verifica se pode gerar expressão AdvPL.  
	//-------------------------------------------------------------------
	If ( aPool[1][2] == LOGICO ) 
		//-------------------------------------------------------------------
		// Localiza o agrupador .  
		//-------------------------------------------------------------------
		AOL->( DBSetOrder( 1 ) )

		If ( AOL->( DBSeek( xFilial("AOL") + aPool[1][1] ) ) )	
			cType := AOL->AOL_LOGTIP
			
			//-------------------------------------------------------------------
			// Recupera o conteúdos dos campos.  
			//-------------------------------------------------------------------
			For nKey := 1 To Len( aKey ) 
				cKey += cBIStr( aKey[nKey][2] )
			Next nKey	
				
			//-------------------------------------------------------------------
			// Converte o conteúdo para o tipo desejado.  
			//-------------------------------------------------------------------
			If ( cType == "1" )
				xKey := xBIConvTo("C", cKey) 
			ElseIf ( cType == "2" )
				xKey := xBIConvTo("N", cKey) 
			ElseIf ( cType == "3" )
				xKey := xBIConvTo("D", cKey) 
			EndIf 		
		EndIf 	
	
		//-------------------------------------------------------------------
		// Recupera as condições do agrupador.  
		//-------------------------------------------------------------------	
		cAdvPL += cBIConcatWSep( " .AND. ", CRMA580Condition( aPool, cLevel )[2] )
	
		//-------------------------------------------------------------------
		// Substitui o wildcard #V. pela chave de busca.  
		//-------------------------------------------------------------------			
		cAdvPL := StrTran( cAdvPL, "V." , cBIStr( xKey, .T. ) )
	EndIf 
Return cAdvPL

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580IsChild
Identifica se um nível do agrupador é filho de um grupo encontrado pela
função CRMA580Group.

@param cGroup, caracter, Agrupador conhecido.  
@param cLevel, caracter, Nível conhecido. 
@param cSought, caracter, Nível filho procurado.
@param [nFidelity], numérico, Diferença entre nível procurado e o nível selecionado. 
@param [lFound], lógico, Interno. 
@return lFound, lógico, Indentifica se o nível é filho do nível do agrupador encontrado. 

@author  Valdiney V GOMES 
@version P12
@since   19/06/2015 
/*/
//-------------------------------------------------------------------
Function CRMA580IsChild( cGroup, cLevel, cSought, nFidelity, lFound )
	Default cGroup		:= ""
	Default cLevel		:= ""
	Default cSought		:= ""
	Default nFidelity	:= 0
	Default lFound 		:= .F. 

	//-------------------------------------------------------------------
	// Localiza os níveis do agrupador.  
	//-------------------------------------------------------------------
	AOM->( DBSetOrder( 1 ) )

	If ( AOM->( DBSeek( xFilial("AOM") + cGroup + cSought ) ) )	
		//-------------------------------------------------------------------
		// Verifica se o nível foi encontrado.  
		//-------------------------------------------------------------------
		lFound := ( cLevel == cSought )
	
		If ! ( lFound )
			If ! ( AOM->AOM_NIVPAI == CRMA580Root() )
				//-------------------------------------------------------------------
				// Define o nível de fidelidade do agrupadore e nível.  
				//-------------------------------------------------------------------
				nFidelity --
			
				//-------------------------------------------------------------------
				// Avalia o nível superior.  
				//-------------------------------------------------------------------
				CRMA580IsChild( cGroup, cLevel, AOM->AOM_NIVPAI, @nFidelity, @lFound )
			EndIf 
		EndIf 
	EndIf 
Return lFound

//-------------------------------------------------------------------
/*/{Protheus.doc} GetKey
Retorna a chave de busca que deve ser utilizada para avaliação do um
agrupador de acordo com a entidade principal do processo em execução.

@param aPool, array, Retorno da função CRMA580E. 
@param cEntity, caracter, Entidade principal do agrupador. 
@param cProcess, caracter, Processo que está sendo executado. 
@return aKey, array, Lista no formato {{CHAVE, VALOR}, ...}. 

@author  Valdiney V GOMES 
@version P12
@since   15/05/2015  
/*/
//-------------------------------------------------------------------
Function CRMA580Key( aPool, cEntity, cProcess )
	Local bError 	:= ErrorBlock( { || } )
	Local aKey		:= {}
	Local aField	:= {}
	Local cField	:= ""
	Local cKey		:= ""
	Local nField	:= 0
	Local lMVC		:= .F. 
	
	Default aPool		:= {}
	Default cEntity		:= ""
	Default cProcess	:= ""
	
	If ! ( Empty ( aPool ) )	
		//-------------------------------------------------------------------
		// Localiza as regras para pesquisa para o agrupador avaliado.  
		//-------------------------------------------------------------------		
		A08->( DBSetOrder( 1 ) )
		
		If ( A08->( DBSeek( xFilial("A08") + aPool[1][1] + cEntity ) ) )	
			//-------------------------------------------------------------------
			// Identifica se a rotina é MVC.  
			//-------------------------------------------------------------------	
			If ! ( cProcess == "MATA030" )
				lMVC := ! ( Empty ( FWLoadModel( cProcess ) ) ) 
			EndIf 
			
			While ( A08->( ! Eof() ) .And. A08->A08_CODAGR == aPool[1][1] .And. A08->A08_ENTDOM == cEntity )
				cKey := ""
				
				//-------------------------------------------------------------------
				// Avalia e adiciona a chave.  
				//-------------------------------------------------------------------
				BEGIN SEQUENCE
					//-------------------------------------------------------------------
					// Recupera cada campo do conteúdo.  
					//-------------------------------------------------------------------
					aField := StrToKArr( A08->A08_CONTEU, "+" )
					
					//-------------------------------------------------------------------
					// Percorre cada campo do individualmente.  
					//-------------------------------------------------------------------	
					For nField := 1 To Len( aField )
						If ( lMVC ) 
							//-------------------------------------------------------------------
							// Recupera o valor do campo do modelo MVC ou função.  
							//-------------------------------------------------------------------
							If ( FindFunction( aField[nField] ) ) 
								cKey += cBIStr( &( aField[nField] ) )	
							Else
								If ( ( cEntity )->( FieldPos( aField[nField] ) ) > 0 )
									cKey += cBIStr( FWFldGet( aField[nField] ) )
								Else
									cKey += cBIStr( &( aField[nField] ) )		
								EndIf 
							EndIf 
						Else
							//-------------------------------------------------------------------
							// Recupera o valor do campo da memória, alias ou função.  
							//-------------------------------------------------------------------
							If ( FindFunction( aField[nField] ) ) 
								cKey += cBIStr( &( aField[nField] ) )	
							Else
								If ! ( IsMemVar( "M->" + aField[nField] ) )
									If ( ( cEntity )->( FieldPos( aField[nField] ) ) > 0 )
										cKey += cBIStr( &( cEntity + "->" + aField[nField] ) )
									Else
										cKey += cBIStr( &( aField[nField] ) )
									EndIf
								Else
									cKey += cBIStr( &( "M->" + aField[nField] ) )
								EndIf
							EndIf 					
						EndIf 
					Next nField
					
					//-------------------------------------------------------------------
					// Recupera a chave de pesquisa.  
					//-------------------------------------------------------------------
					cField 	:= AllTrim( A08->A08_CHVPES )
					
					//-------------------------------------------------------------------
					// Recupera a chave de pesquisa.  
					//-------------------------------------------------------------------
					aAdd( aKey, { cField, cKey } )
				END SEQUENCE
				
				A08->( DBSkip() )
			EndDo
		EndIf
	EndIf 
	
	ErrorBlock( bError ) 
Return aKey

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA580Root
Retorna o código da raiz da árvore de níveis. 

@return cRoot, caracter, Código da raiz da árvore de níveis..

@author  Valdiney V GOMES
@since   21/07/2015
/*/
//-------------------------------------------------------------------
Function CRMA580Root()
	//-------------------------------------------------------------------
	// Verifica se o ID do root está no cache.  
	//-------------------------------------------------------------------
	If ( Empty( cRoot ) )
		//-------------------------------------------------------------------
		// Recupera o ID do root.  
		//-------------------------------------------------------------------
		cRoot := Replicate( "0", TamSX3("AOM_CODNIV")[1] ) 
	EndIf 
Return cRoot

//--------------------------------------------------------------------
/*/{Protheus.doc} CRMA580When                      
Habilita os campos da estrutura logica.

@param	cCampo, caracter, Campo que será habilitado / desabilitado
@return	lRet, lógico, Retorno da validação

@author		Anderson Silva
@version	12  
@since		18/06/2015 admin
/*/
//-------------------------------------------------------------------- 
Function CRMA580When(cCampo)
	Local lRetorno := .F.
	
	Do Case
		Case cCampo == "AOL_LOGTIP"
			lRetorno := INCLUI .And. FwFldGet("AOL_TIPO") == "3"                    
		Case cCampo == "AOL_LOGTAM" 
			lRetorno := FwFldGet("AOL_TIPO") == "3"	.AND. FwFldGet("AOL_LOGTIP") $ "1|2" 
		Case cCampo == "AOL_LOGDEC" 
	 		lRetorno := FwFldGet("AOL_TIPO") == "3" .AND. FwFldGet("AOL_LOGTIP") == "2"   
		Case cCampo == "AOL_LOGPIC" 
	 		lRetorno := FwFldGet("AOL_TIPO") == "3" .AND. FwFldGet("AOL_LOGTIP") $ "1|2"                           
	EndCase
Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA580VRPes
Valida se o usuario digitou no A08_CONTEU uma funcao ou um campo do dominio.

@return	lRetorno, caracter, Verdadeiro / Falso

@author	Anderson Silva
@since		29/06/2015
@version	12
/*/
//------------------------------------------------------------------------------
Function CRMA580VCont() 
	Local oModel	 	:= FwModelActive()
	Local oMdlAOL	 	:= oModel:GetModel( "AOLMASTER" )
	Local oMdlA08	 	:= oModel:GetModel( "A08DETAIL" )
	Local cContent	:= AllTrim( oMdlA08:GetValue( "A08_CONTEU" ) )
	Local cEntity		:= oMdlA08:GetValue( "A08_ENTDOM" )
	Local lRetorno 	:= .T.

	//Identifica que conteudo digitado é um campo valido.
	If cBIStr( At( "_" , cContent ) ) $ "3|4" 
		If ( ( cEntity )->( FieldPos( cContent ) ) == 0 )
			Help("", 1 ,"CRMA580VLD", ,STR0028 ,1) //"Informe um campo que pertence ao dominio."
			lRetorno := .F.
		EndIf
	ElseIf( "(" $ cContent .Or. ")" $ cContent )
		If !FindFunction( cContent )
			Help("",1,"HELP","CRMA580VLD",STR0027,1) //"Rotina informada não encontrada"
			lRetorno := .F.
		EndIf
	EndIf
Return(lRetorno)

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM580ALVld
Função que valida o preenchimento de campos do agrupador 

@param	oModel, objeto, modelo de dados. 
@return	lOk, lógico, Valida o preenchimento de campos do agrupador. 

@author	Jonatas Martins
@since		07/07/2015
@version	12.1.6
/*/
//------------------------------------------------------------------------------
Static Function CRM580ALVld(oModel)
	Local cType 		:= ""
	Local cLenght 	:= ""
	Local cDecimal	:= ""
	Local cPicture	:= ""
	Local lOk 			:= .T.
	
	Default oModel := Nil
	
	If ValType(oModel) == "O" .And. oModel:GetOperation() <> MODEL_OPERATION_DELETE
		//-------------------------------------------------------------------
		// Vefica se o agrupador é lógico
		//-------------------------------------------------------------------
		If ( oModel:GetValue("AOLMASTER","AOL_TIPO") == "3" )
			//-------------------------------------------------------------------
			// Recupera as propriedades do campo. 
			//-------------------------------------------------------------------		
			cType 		:= oModel:GetValue("AOLMASTER","AOL_LOGTIP")
			cLenght 	:= oModel:GetValue("AOLMASTER","AOL_LOGTAM")
			cDecimal	:= oModel:GetValue("AOLMASTER","AOL_LOGDEC")
			cPicture	:= oModel:GetValue("AOLMASTER","AOL_LOGPIC")
			
			//-------------------------------------------------------------------
			// Verifica se o tipo foi informado.
			//-------------------------------------------------------------------			
			lOk := ! ( Empty( cType ) )
			
			//-------------------------------------------------------------------
			// Verifica se as demais propriedades foram informadas. 
			//-------------------------------------------------------------------			
			If ( lOk )
				If ( cType == "1" )
					lOk := ! Empty( cLenght ) .And. ! Empty( cPicture )
				ElseIf( cType == "2" ) 
					lOk := ! Empty( cLenght ) .And. ! Empty( cPicture )	
				ElseIf( cType == "3" ) 
					lOk := ! Empty( cLenght )
				EndIf 		
			EndIf 
		
			If ! ( lOk )
				oModel:GetModel():SetErrorMessage(,, oModel:GetId(),, "FIELDSTRUCT", STR0010, STR0011,, ) //"Alguma informação da estrutura de campos não foi preenchida."###"Preencha todas as informações da estrutura de campos."
			EndIf
		Else
			//------------------------------------------------------------------
			// Valida o campo de entidade quando agrupador diferente de lógico
			//------------------------------------------------------------------	
			lOk := !Empty(oModel:GetValue("AOLMASTER","AOL_ENTIDA"))
			
			If !lOk
				oModel:GetModel():SetErrorMessage(,, oModel:GetId(),, "FIELDSTRUCT", STR0010, STR0013,, ) //"Alguma informação da estrutura de campos não foi preenchida."###"O campo de entidade deve ser preenchido para agrupador do tipo Fixo ou Dinâmico!" 
			EndIf
		EndIf
	EndIf
Return lOk
