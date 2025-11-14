#include 'totvs.ch'
#include 'ISAMQry.ch'
#include "shell.ch"

/*/{Protheus.doc} SMWizard
	
@author Guilherme Spadaccia
@since 14/02/2014
@version 1.0

@description
	Classe responsavel por executar o Wizard ou o componente gráfico criado pela 
	classe SMWIZARDCOMPONENT

/*/
CLASS SMWizard
	
	DATA aMetaDados
	DATA lCont
	DATA aRelation
	
	METHOD New() CONSTRUCTOR
	METHOD AddMetaDado(oMetaDado)
	METHOD NumPages()
	METHOD SetRelation()
	METHOD DoRelation()
	METHOD Execute()
	METHOD Dispose()

ENDCLASS

/*/{Protheus.doc} New
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oMetaData, Objeto}

@description
	Construtor da classe SMWizard
/*/
METHOD New() CLASS SMWizard
	Self:aMetaDados := {}
	Self:aRelation  := {}
Return

/*/{Protheus.doc} AddMetaDado
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${uMetaDado, Undefined}
			- uMetaDado: Objeto da classe do metadado

@description
	Adiciona o metadado a lista dos metadados que serão executados.
	
/*/
METHOD AddMetaDado(uMetaDado) CLASS SMWizard
	If !uMetaDado:lForce
		If RodaWiz(uMetaDado:aClasse[2])
			GrvWiz(uMetaDado:aClasse[2])
			Aadd(Self:aMetaDados,uMetaDado)
		EndIf
	Else
		Aadd(Self:aMetaDados,uMetaDado)
	EndIf
Return

/*/{Protheus.doc} NumPages
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${aMetadados, Array}
			- aMetadados: Array contendo os metadados que serão executados

@description
	Retorna as páginas do metadado
	
/*/
METHOD NumPages(aMetadados) CLASS SMWizard
	Local nI          := 0
	Local nX          := 0
	Local nNumPags   := 0
	Local aNumPags   := {}
	For nI := 1 To Len(aMetaDados)
		For nX := 1 To Len(aMetaDados[nI]:aPages)
			nNumPags++
			aAdd(aNumPags,{Self:aMetaDados[nI]:aPages[nX][1], nI, nX})
		Next nX
	Next nI
Return aNumPags

/*/{Protheus.doc} SetRelation
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${aMetadado1, Array}, ${aMetadado2, Array}, ${aRelation, Array}
			- aMetadado1: Metadado de origem
			- aMetadado2: Metadado de destino
			- aRelation: Array com as relações dos campos

@description
	Faz a relação de dois campos.
	Exemplos:
		- Relacionamento dos campos do WIZARDINICIAL para saber qual wizard o usuário vai querer configurar
		- Relacionamento do campo Estado com ICMS (Se Estado:SP, ICMS:18)
	
/*/
METHOD SetRelation(oMetaDado1, oMetaDado2, aRelation) CLASS SMWizard
	Aadd(Self:aRelation,{oMetaDado1,oMetaDado2,aRelation})
Return

/*/{Protheus.doc} DoRelation
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oMetadado, Objeto}, ${cOrder, Caracter}
			- oMetadado: Metadado que vai rodar a relação
			- cOrder: se está avançando ou retrocedendo nas páginas

@description
	Processa a relação de dois campos.
	
/*/
METHOD DoRelation(oMetaDado, cOrder) CLASS SMWizard
	Local cCampo1     := ""
	Local cCampo2     := ""
	Local oMDOrigem
	Local oMDDestino
	local nI
	Local nPesq := 0
	
	If cOrder == "FORWARD"
		nPesq := 1
	ElseIf cOrder == "BACKWARD"
		nPesq := 2
	EndIf
	
	For nI := 1 To Len(Self:aRelation)
		If Self:aRelation[nI][1] == oMetaDado
			If cOrder == "FORWARD"
				oMDOrigem  := Self:aRelation[nI][1]
				oMDDestino := Self:aRelation[nI][2]
				cCampo2 := Self:aRelation[nI][3][1]
				cCampo1 := Self:aRelation[nI][3][2]
			ElseIf cOrder == "BACKWARD"
				oMDOrigem  := Self:aRelation[nI][2]
				oMDDestino := Self:aRelation[nI][1]
				cCampo2 := Self:aRelation[nI][3][2]
				cCampo1 := Self:aRelation[nI][3][1]
			EndIf
			
			oMDDestino:SetValue(cCampo2, oMDOrigem:GetValue(cCampo1))
		EndIf
	Next nI
Return

/*/{Protheus.doc} Execute
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Executa o Meta Dado

/*/
METHOD Execute() CLASS SMWizard
	Local oDlg
	Local oMDComit
	Local nMetaDado := 1
	Local nNumPag   := 1
	Local nPagAtu   := 1
	Local nProxPag  := 1
	Local aNumPags  := {}
	Local aMetodos  := {}
	Local cOrder    := ""
	Local lExibe    := .T.
	Local oFinal    := WIZARDFINAL():New()
	Local cOpc      := ""
	
	Self:AddMetaDado(oFinal)
	
	aNumPags := Self:NumPages(Self:aMetaDados)
	
	Self:lCont := .T.
	
	While Self:lCont
		
		If nPagAtu != nProxPag
			
			//Retorna se a orientação é FORWARD ou BACKWARD
			cOrder := GetFwBw(nProxPag, nPagAtu)
			
			nPagAtu := nProxPag
			nMetaDado := aNumPags[nPagAtu][2]
			nNumPag   := aNumPags[nPagAtu][3]
			
			lExibe := Self:aMetaDados[nMetaDado]:DoCondition(Self:aMetaDados[nMetaDado]:aClasse[2], Self:aMetaDados[nMetaDado]:aPages[nNumPag][1])
		EndIf
		
		If lExibe
			//Cria a tela baseado na classe SmPanelUtil
			oWizTela := SmPanelUtil():New(Self:aMetaDados[nMetaDado]:cLabel,,, 60)
			
			//Inclui os campos na tela
			WizPadrao(@oWizTela, Self:aMetaDados[nMetaDado]:aPages[nNumPag][3], oDlg, @Self:lCont, @nProxPag, @Self:aMetadados[nMetaDado], nNumPag, Self:aRelation, Iif(nPagAtu == 1,1,Iif(GetClassName(Self:aMetadados[nMetaDado]) == "WIZARDFINAL",3,2)), @cOpc)
			
			oWizTela:Activate() //Abre a tela
			
			//Retorna se a orientação é FORWARD ou BACKWARD
			cOrder := GetFwBw(nProxPag, nPagAtu)
			Self:DoRelation(Self:aMetaDados[nMetaDado], cOrder)
			
			oWizTela:Destroy() //destroi o objeto
		Else
			If cOrder == "FORWARD"
				nProxPag++
			ElseIf cOrder == "BACKWARD"
				nProxPag--
			EndIf
		EndIf
		
		cOrder := ""
	EndDo
	
	nMetaDado := 1
	nNumPag   := 1
	
	//Percorre os metadados e aplica as configurações
	If cOpc == "CONCLUIR"
		For nMetaDado := 1 To Len(Self:aMetaDados)
			oMDComit := Self:aMetaDados[nMetaDado]
			If !Empty(oMDComit:aData)
				aMetodos := classmetharr(oMDComit)
				If aScan(aMetodos,{|aArray| aArray[1] == "APPLY" }) > 0
					oMDComit:Apply()
				EndIf
			EndIf
		Next nMetaDado
	EndIf
	self:Dispose()
Return

/*/{Protheus.doc} Dispose
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Fecha a tela do wizard

/*/
METHOD Dispose() CLASS SmWizard
Local nI

For nI := 1 To Len(self:aMetadados)
	self:aMetadados[nI]:Dispose()
Next nI
aSize(self:aMetadados, 0)
FreeObj(self)

Return
 
/*/{Protheus.doc} GetFwBw
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${nProxPag, Numeric}, ${nPagAtu, Numeric}
			- nProxPag: Número da próxima página
			- nPagAtu: Página atual

@description
	Verifica se está avançando ou retornando

/*/
Static Function GetFwBw(nProxPag, nPagAtu)
Local cRet       := ""

If nProxPag > nPagAtu
	cRet := "FORWARD"
ElseIf nProxPag < nPagAtu
	cRet := "BACKWARD"
EndIf

Return cRet

/*/{Protheus.doc} AddFieldGrp
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oWizTela, objeto}, ${aProp, array}, ${oBody, Objeto}, ${nLinha, Numerico}, ${oMetaDado, Objeto}

			- oWizTela: Objeto criado pela classe SmPanelUtil
			- aProp: Array com as propriedades dos objetos
			- oBody: Objeto que contém as definiçõs do Body da página
			- nLinha: Número da página exibida nesse momento
			- oMetaDado: Objeto que contém nosse metadado atual
			
@description
	Função responsável por incluir o grupo de campos na página do wizard.
	O grupo de campos é composto por
		- Um label (Say)
		- Um campo (Get, Combo ou Check)
		- Um help (Balloon)
	Toda a regra dos campos deve estar contida no array aProp. 

/*/
Function AddFieldGrp(oWizTela, aProp, oBody, nLinha, oMetaDado)
Local cPicture   := ""
Local xDefault
Local uDefault
Local cLookUp    := ""
Local nSize      := 0
Local nI          := 0
Local nChkLine   := 0
Local lRequired  := .F.
Local cHelp       := ""
Local cBtnCss    := "QPushButton{ background-image: url(rpo:icone-interrogacao.gif); background-repeat: none; border-style:none ;background-color : transparent;}"
Local oFonte     := TFont():New('Calibri',,18,,.F.,,,,,.F.,.F.)
Local oIterBtn
Local aOptions   := {}
Local lDefault   := .F.
Local cCampoID   := ""
Local bRequired  := {||}
Local bValid     := {||}
Local aID         := {}//Usado apenas para o checkbox, deve ser informado 1 ID para cada campo.
Local cCss        := ""
Local cTexto      := ""
Local nHeight     := 0
Local nWidth      := 0
Local bWhen       := {||.T.}
Local aCab        := {}
Local aReg        := {}
Local cGDTdOK     := ""
Local cGDLnOK     := ""
Local cGFParam    := ""
Local cTpFile     := ""

//Lista de propriedades pré definidas, caso precise de uma nova propriedade a inclua aqui
uDefault   := GetProp(aProp[4], "DEFAULT")
cPicture   := GetProp(aProp[4], "PICTURE")
cLookUp    := GetProp(aProp[4], "LOOKUP")
nSize      := GetProp(aProp[4], "SIZE")
lRequired  := GetProp(aProp[4], "REQUIRED")
cHelp      := GetProp(aProp[4], "HELP")
aOptions   := GetProp(aProp[4], "OPTIONS")
lDefault   := GetProp(aProp[4], "LDEFAULT")
bValid     := GetProp(aProp[4], "VALID")
aID        := GetProp(aProp[4], "ID")
cTexto     := GetProp(aProp[4], "TEXTO")
nHeight    := GetProp(aProp[4], "HEIGHT")
nWidth     := GetProp(aProp[4], "WIDTH")
bWhen      := GetProp(aProp[4], "WHEN")
aCab       := GetProp(aProp[4], "HEADER")
aReg       := GetProp(aProp[4], "REGISTROS")
cGDTdOK    := GetProp(aProp[4], "TDOK")
cGDLnOK    := GetProp(aProp[4], "LINEOK")
cGFParam   := GetProp(aProp[4], "GETFPARAM")
cTpFile    := GetProp(aProp[4], "TPFILE")
bSetGet    := {||lDefault}

If ValType(cHelp) == "U"
	cHelp := ""
EndIf

//verifica se o valor default é um campo ou um bloco de código
If ValType(uDefault) == "C"
	xDefault := uDefault
ElseIf ValType(uDefault) == "B"
	xDefault := Eval(uDefault)
ElseIf ValType(uDefault) == "D"
	xDefault := uDefault
ElseIf ValType(uDefault) == "N"
	xDefault := uDefault
EndIf

If aProp[1] != "SAY" //Quando inserir um SAY não passar por essa verificação
	If nSize == Nil
		nSize := 0
	ElseIf	nSize > 0
		nSize := nSize-nSize/3 //diminui o tamanho dos campos para se adequar a tela
		If nSize > 290
			nSize := 290 //limita o tamanho do get para não estourar a tela. Não da erro, mas fica visualmente mais bonito.
		EndIf
	EndIf
EndIf

//Adiciona o título do campo
If lRequired
	cCss := "QLabel{color:#000099;}"
EndIf
oWizTela:AddSay(aProp[3]+"SAY"    , "BODY", 4+nLinha, 5 , Iif(nSize > 59,nSize,60), Iif(nHeight != Nil .And. nHeight > 0, nHeight, 20), {||Iif( Empty(cTexto),aProp[2],cTexto)}, , oFonte, .T.,,,.T.,cCss)

If aProp[1] != "SAY"
	If aProp[1] == "GETFIELD"
		cCampoID := aProp[3]
		If oMetaDado:GetValue(cCampoID) != Nil
			xDefault := oMetaDado:GetValue(cCampoID)
		Else
			//Cria um campo no vetor aData para armazenar a informação do campo
			oMetaDado:SetValue(cCampoID, xDefault)
		EndIf
		//Adiciona um objeto do tipo Get
		oWizTela:AddGet(cCampoID ,"BODY" ,5+nLinha, 70, nSize, 10, ChkGetSet(oMetaDado, cCampoID),cPicture ,bValid,/*nClrFore*/,/*nClrBack*/,/*oFont*/,.T.,bWhen,/*bChange*/,/*lReadOnly*/,/*lPassword*/,/*cReadVar*/,/*lHasButton*/,/*lNoButton*/,/*cLabelText*/,/*nLabelPos*/,/*oLabelFont*/,/*nLabelColor*/,/*cPlaceHold*/,/*cSetCSS*/,/*lMemo*/,cLookUp)
		//Adiciona o objeto Balloon que conterá o help do campo.
		oBalloon := oWizTela:AddBalloon(oWizTela:aObject[Len(oWizTela:aObject)][2], 10, 500, 250, 100, "Ajuda", cHelp, oFonte)
		
	ElseIF aProp[1] == "COMBOBOX"
		cCampoID := aProp[3]
		If oMetaDado:GetValue(cCampoID) != Nil
			xDefault := oMetaDado:GetValue(cCampoID)
		Else
			//Cria um campo no vetor aData para armazenar a informação do campo
			oMetaDado:SetValue(cCampoID, xDefault)
		EndIf
		//Adiciona um objeto do tipo Combo
		oWizTela:AddCombo(cCampoID, "BODY", /*css*/ , 5+nLinha, 70, nSize, 10,  ChkGetSet(oMetaDado, cCampoID), aOptions, /*bChange*/, /*bValid*/, /*nClrBack*/, /*nClrText*/, .T., oFonte, {||.T.}, /*cReadVar*/, /*cLabelText*/, /*nLabelPos*/, /*oLabelFont*/, /*nLabelColor*/)
		//Adiciona o objeto Balloon que conterá o help do campo.
		oBalloon := oWizTela:AddBalloon(oWizTela:aObject[Len(oWizTela:aObject)][2], 10, 500, 250, 100, "Ajuda", cHelp, oFonte)
		
	ElseIf aProp[1] == "CHECKBOX"
		For nI := 1 To Len(aOptions)
			cCampoID := aID[nI]
			If oMetaDado:GetValue(cCampoID) != Nil
				lDefault := oMetaDado:GetValue(cCampoID)
			Else
				//Cria um campo no vetor aData para armazenar a informação do campo
				oMetaDado:SetValue(cCampoID, lDefault)
			EndIf
			//Adiciona um objeto do tipo CheckBox
			oWizTela:AddChkBox(cCampoID, "BODY", 5+nLinha+nChkLine, 60, aOptions[nI], ChkGetSet(oMetaDado, cCampoID), oBody, nSize, 21/*nHeight*/, /*bLClicked*/, oFonte, /*bValid*/, /*nClrText*/, /*nClrPane*/, .T., /*cMsg*/, {||.T.})
			nChkLine += 13
			//Adiciona o objeto Balloon que conterá o help do campo.
			//oBalloon := oWizTela:AddBalloon(oWizTela:aObject[Len(oWizTela:aObject)][2], 10, 500, 250, 100, "Campo: "+cCampoID, cHelp, oFonte)
		Next nI
	
	ElseIf aProp[1] == "GETDADOS"
		cCampoID := aProp[3]
		oMetaDado:SetValue(cCampoID, aReg)
		//Adiciona um objeto do tipo MsGetDados
		oWizTela:AddMsGetDados(cCampoID,"BODY",oMetaDado:GetValue(cCampoID),aCab,{},/*"SF1"*/,5+nLinha,70,/*nBottom*/70,/*nRight*/300,3,cGDLnOK/*cLinhaOk*/,cGDTdOK/*cTudoOk*/,/*cIniCpos*/,.T./*lDeleta*/,/*aAlter********* */,/*nFreeze*/,/*lEmpty*/,/*nMax*/,/*cFieldOk*/,/*cSuperDel*/,/*cDelOk*/,/*lUseFreeze*/,/*cSetCSS*/)
		nChkLine += 60	
		
	ElseIf aProp[1] == "DIRECTORY"
		cCampoID := aProp[3]
		If oMetaDado:GetValue(cCampoID) != Nil
			lDefault := oMetaDado:GetValue(cCampoID)
		Else
			oMetaDado:SetValue(cCampoID, xDefault)
		EndIf
		oWizTela:AddGet(cCampoID ,"BODY" ,5+nLinha, 70, 230, 10, ChkGetSet(oMetaDado, cCampoID),cPicture ,bValid,/*nClrFore*/,/*nClrBack*/,/*oFont*/,.T.,bWhen,/*bChange*/,/*lReadOnly*/,/*lPassword*/,/*cReadVar*/,/*lHasButton*/,/*lNoButton*/,/*cLabelText*/,/*nLabelPos*/,/*oLabelFont*/,/*nLabelColor*/,/*cPlaceHold*/,/*cSetCSS*/,/*lMemo*/,cLookUp)
		//Adiciona o objeto Balloon que conterá o help do campo.
		oBalloon := oWizTela:AddBalloon(oWizTela:aObject[Len(oWizTela:aObject)][2], 10, 500, 250, 100, "Ajuda", cHelp, oFonte)
		//Adiciona botão para mudar o diretório
		oWizTela:AddButton(cCampoID+"BTN","BODY", 5+nLinha, 300, "Alt.Dir.", oBody,{|| WizDir(@oMetaDado, cCampoID, cTpFile, cGFParam) },40, 012,,.T.)
	EndIf
EndIf

//Inclui o botão de HELP - Substituido pelo objeto balloon
/*If !Empty(cLookUp) .Or. ValType(xDefault) == "D" 
	nSize := nSize+10
EndIf
oIterBtn := oWizTela:AddButton(aProp[3]+"HELP",  "BODY", 6+nLinha, 60+nSize, "", oBody,{||   },15, 13,,.T.)
oIterBtn:SetCss(cBtnCss)*/

//Recalcula linha onde os campos serão incluidos.
If nChkLine > 0
	nLinha += nChkLine+15
Else
	nLinha += 22
EndIf

Return

/*/{Protheus.doc} WizDir
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oMetaDado, objeto}, ${cCampoID, Caracter}, ${cTpFile, Caracter}, ${cGFParam, Caracter}

			- oMetaDado: Objeto com o metadado
			- cCampoID: ID do campo
			- cTpFile: Tipo de arquivo a ser filtrado
			- cGFParam: Funcionalidades do cGetFile
			
@description
	Abre a tela para selecionaro arquivo ou diretório

/*/
Function WizDir(oMetaDado, cCampoID, cTpFile, cGFParam)
Local cDirLoc := ""

If cGFParam == "1"
	cDirLoc := cGetFile( cTpFile, "Imp.NF", 1, oMetaDado:GetValue(cCampoID), .T., GETF_LOCALHARD,.T., .T. )
ElseIf cGFParam == "2"
	cDirLoc := cGetFile( cTpFile, "Imp.NF", 1, oMetaDado:GetValue(cCampoID), .T., GETF_RETDIRECTORY+GETF_LOCALHARD,.T., .T. )
EndIf

If Empty(cDirLoc)
	cDirLoc := oMetaDado:GetValue(cCampoID)
	oMetaDado:SetValue(cCampoID, cDirLoc)
Else
	If Chk130Size( cDirLoc ) < 100000
		oMetaDado:SetValue(cCampoID, cDirLoc)
	Else
		Help(2,"Tamanho","A imagem selecionada possui mais de 100kb.","Selecione uma imagem com menos de 100kb")
		cDirLoc := Space(240)
	EndIf
EndIf

Return

/*/{Protheus.doc} ChkGetSet
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oMetaDado, objeto}, ${cCampoID, Caracter}

			- oMetaDado: Objeto com o metadado
			- cCampoID: ID do campo
			
@description
	Função de GetSet do wizard

/*/
Static Function ChkGetSet(oMetaDado, cCampoID)
Return {| uValue | IiF(PCount() == 0, oMetaDado:GetValue(cCampoID), oMetaDado:SetValue(cCampoID, uValue)) }

/*/{Protheus.doc} AddBtGroup
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oWizard, objeto}, ${aProp, array}, ${oDlg, Objeto}, ${cLayer, caracter}, ${oButton, objeto},
        ${lFirst, logico}, ${lLast, logico}
	
	oWizard - Objeto da classe SmPanelUtil
	aProp - Array bidimensional com as propriedades do componente
	oDlg - Objeto do tipo MSDialog
	cLayer - Layer do objeto oWizard onde os botões serão incluidos
	oButton - Objeto criado pela AddLayer da classe SmPanelUtil
	lFirst - Se é tela inicial mostra os botões Fechar e Avançar
	lLast  - Se é tela final mostra os botões Voltar e Concluir
			  Se lFirst e lLast forem falsos mostra os botões Voltar e Avançar

@description
	Função que cria o grupo de botões padrões para o Wizard

/*/
Function AddBtGroup(oWizard, aProp, oDlg, cLayer, oButton, nPosicao, lCont, nProxPag, oMetaDado, nPagAtu, cOpc)
Local nCorPos    := 0

If nPosicao == 1
	oWizard:AddButton("BUTTON01",cLayer, 10, 330, "Avançar >>", oButton,{||  cOpc := "AVANCAR", Iif(ValidaTdOk(oMetaDado, @nProxPag,  cOpc, @lCont, nPagAtu),oWizard:Close(),.T.) },40, 010,,.T.)
	nCorPos += 50
	oWizard:AddButton("BUTTON02",cLayer, 10, 330-nCorPos, "Fechar", oButton,{|| cOpc := "FECHAR", lCont := .F., oWizard:Close() },40, 010,,.T.)
ElseIf nPosicao == 2
	oWizard:AddButton("BUTTON01",cLayer, 10, 330, "Avançar >>", oButton,{|| cOpc := "AVANCAR", Iif(ValidaTdOk(oMetaDado, @nProxPag,  cOpc, @lCont, nPagAtu),oWizard:Close(),.T.) },40, 010,,.T.)            
	nCorPos += 50
	oWizard:AddButton("BUTTON02",cLayer, 10, 330-nCorPos, "<< Voltar", oButton,{|| cOpc := "VOLTAR", nProxPag--, oWizard:Close() },40, 010,,.T.)
	nCorPos += 50
	oWizard:AddButton("BUTTON03",cLayer, 10, 330-nCorPos, "Cancelar", oButton,{|| cOpc := "CANCELAR", lCont := .F., oWizard:Close() },40, 010,,.T.)
ElseIf nPosicao == 3
	oWizard:AddButton("BUTTON01",cLayer, 10, 330-nCorPos, "Concluir", oButton,{|| cOpc := "CONCLUIR", Iif(ValidaTdOk(oMetaDado, @nProxPag, cOpc, @lCont, nPagAtu),oWizard:Close(),.T.) },40, 010,,.T.)            
	nCorPos += 50
	oWizard:AddButton("BUTTON02",cLayer, 10, 330-nCorPos, "<< Voltar", oButton,{|| cOpc := "VOLTAR", nProxPag--, oWizard:Close() },40, 010,,.T.)
	nCorPos += 50
	oWizard:AddButton("BUTTON03",cLayer, 10, 330-nCorPos, "Cancelar", oButton,{|| cOpc := "CANCELAR", lCont := .F., oWizard:Close() },40, 010,,.T.)
EndIf
Return

/*/{Protheus.doc} ValidaTdOk
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oMetaDado, objeto}, ${nProxPag, numerico}, ${cOpc, Caracter}, ${lCont, Logico}, ${nPagAtu, Caracter}

			- oMetaDado: Objeto que contém nosse metadado atual
			- nProxPag: Número da próxima página
			- cOpc: Qual botão foi selecionado (Fechar, Voltar, Avançar, Concluir)
			- lCont: Se deve continuar a exibir o wizard
			- nPagAtu: Página atual
			
@description
	Função responsável por incluir a validação de TudoOk na tela

/*/
Function ValidaTdOk(oMetaDado, nProxPag, cOpc, lCont, nPagAtu)
Local lOk       := .T.
Local aCampos   := aClone(oMetaDado:aPages[nPagAtu][3][2])
Local nI         := 0

If oMetaDado:bTdOk != Nil
	For nI := 1 To Len(aCampos)
		If GetProp(aCampos[nI][4], "REQUIRED")
			If Empty(oMetaDado:GetValue(aCampos[nI][3]))
				Help(2,"Obrigatório","O campo "+aCampos[nI][2]+" é obrigatório.","Preencha todos os campos obrigatórios.")
				lOk := .F.
				Exit
			EndIf
		EndIf
	Next nI
EndIf

If lOk
	nProxPag++
	If cOpc == "CONCLUIR"
		lCont := .F.
	EndIf
EndIf

Return lOk

/*/{Protheus.doc} Mussum
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${nVezes, Numerico}

			- nVezes: Número de vezes que o texto deve ser exibido
			
@description
	Função responsável por incluir texto longo para teste de estouro de campos, de configuração de
	layout de imrpessão e etc.
	O texto retornado por essa função foi baseado no texto Lorem Ipsun 

/*/
Function Mussum(nVezes)
Local cRet := "Mussum ipsum cacilds, vidis litro abertis. Consetis adipiscings elitis. Pra lá , depois divoltis porris, paradis. Paisis, filhis, espiritis santis. Mé faiz elementum girarzis, nisi eros vermeio," 
	   cRet += "in elementis mé pra quem é amistosis quis leo. Manduma pindureta quium dia nois paga. Sapien in monti palavris qui num significa nadis i pareci latim. Interessantiss quisso pudia ce receita de bolis, mais bolis eu num gostis."
	   cRet += "Suco de cevadiss, é um leite divinis, qui tem lupuliz, matis, aguis e fermentis. Interagi no mé, cursus quis, vehicula ac nisi. Aenean vel dui dui. Nullam leo erat, aliquet quis tempus a, posuere ut mi. Ut scelerisque neque et" 
	   cRet += "turpis posuere pulvinar pellentesque nibh ullamcorper. Pharetra in mattis molestie, volutpat elementum justo. Aenean ut ante turpis. Pellentesque laoreet mé vel lectus scelerisque interdum cursus velit auctor. Lorem ipsum dolor sit amet,"
	   cRet += " consectetur adipiscing elit. Etiam ac mauris lectus, non scelerisque augue. Aenean justo massa."
	   cRet += "Casamentiss faiz malandris se pirulitá, Nam liber tempor cum soluta nobis eleifend option congue nihil imperdiet doming id quod mazim placerat facer possim assum. Lorem ipsum dolor sit amet, consectetuer Ispecialista im mé "
	   cRet += "intende tudis nuam golada, vinho, uiski, carirí, rum da jamaikis, só num pode ser mijis. Adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet dolore magna aliquam erat volutpat. Ut wisi enim ad minim veniam, quis nostrud exerci "
	   cRet += "tation ullamcorper suscipit lobortis nisl ut aliquip ex ea commodo consequat."
	   cRet += "Cevadis im ampola pa arma uma pindureta. Nam varius eleifend orci, sed viverra nisl condimentum ut. Donec eget justis enim. Atirei o pau no gatis. Viva Forevis aptent taciti sociosqu ad litora torquent per conubia nostra, per" 
	   cRet += "inceptos himenaeos. Copo furadis é disculpa de babadis, arcu quam euismod magna, bibendum egestas augue arcu ut est. Delegadis gente finis. In sit amet mattis porris, paradis. Paisis, filhis, espiritis santis. Mé faiz elementum girarzis." 
	   cRet += "Pellentesque viverra accumsan ipsum elementum gravidis."
	   cRet += "Forevis aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Copo furadis é disculpa de babadis, arcu quam euismod magna, bibendum egestas augue arcu ut est. Etiam ultricies tincidunt ligula," 
	   cRet += "sed accumsan sapien mollis et. Delegadis gente finis. In sit amet mattis porris, paradis. Paisis, filhis, espiritis santis. Mé faiz elementum girarzis. Pellentesque viverra accumsan ipsum elementum gravida. Quisque vitae metus id massa" 
	   cRet += "tincidunt iaculis sed sed purus. Vestibulum viverra lobortis faucibus. Vestibulum et turpis."
	   cRet += "Vitis e adipiscing enim. Nam varius eleifend orci, sed viverra nisl condimentum ut. Donec eget justo enim. Atirei o pau no gatis. Quisque dignissim felis quis sapien ullamcorper varius tempor sem varius. Vivamus lobortis posuere facilisis." 
	   cRet += "Sed auctor eros ac sapien sagittis accumsan. Integer semper accumsan arcu, at aliquam nisl sollicitudin non. Nullam pellentesque metus nec libero laoreet vitae vestibulum ante ultricies. Phasellus non mollis purus. Integer vel lacus dolor. Proin eget mi" 
	   cRet += "nec mauris convallis ullamcorper vel ac nulla. Nulla et semper metus."
Default nVezes := 1
Return Replicate(cRet,nVezes)

/*/{Protheus.doc} RodaWiz
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cClasName, caracter}, ${aProp, array}
	cClasName - Descrição da classe
	aProp - Array com as propriedades da classe

@description
	Determina se deve ou não rodar o Metadado do Wizard

/*/
Static Function RodaWiz(cClasName,aProp)
Local lRet       := .T.
Local cFile      := "\Profile\UsrWiz"
Local cUser      := UserID(cUsuario())
Local aArea      := GetArea()
Local lForce     := .F.
Local cMetaDado  := ""

If cClasName == "SMWIZARDCOMPONENT"
	lForce := GetProp(aProp, "FORCE")
	cMetaDado := GetProp(aProp, "URL")
ElseIf cClasName != "WIZARDFINAL"
	cMetaDado := cClasName
EndIf

If !Empty(cMetaDado) .And. !lForce
	If File(cFile+".DTC")
		DbUseArea(.T.,,cFile,cFile,.F.,.F.)
		IndRegua(cFile,cFile,"FILIAL+USUARIO+METADADO")
		DbSelectArea(cFile)
		If (cFile)->(SMSeek(cFilAnt+cUser+cMetaDado))
			lRet := .F.
		EndIf
		DbCloseArea()
	EndIf
EndIf

RestArea(aArea)

Return lRet .AND. GetMV("MV_VIDEOS")

/*/{Protheus.doc} GrvWiz
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cClasName, caracter}, ${aProp, array}
	cClasName - Descrição da classe
	aProp - Array com as propriedades da classe

@description
	Grava o metadado na tabela USRWIZ.

/*/
Static Function GrvWiz(cClasName,aProp)
Local lRet       := .T.
Local cUser      := UserID(cUsuario())
Local cMetaDado := ""
Local cFile      := "\Profile\UsrWiz"
Local aStru      := {}
Local aArea      := GetArea()

aAdd(aStru,{"FILIAL"     ,"C",4,0 })
aAdd(aStru,{"USUARIO"    ,"C",6,0 })
aAdd(aStru,{"METADADO"   ,"C",100,0})

If cClasName == "SMWIZARDCOMPONENT"
	cMetaDado := GetProp(aProp, "URL")
ElseIf cClasName != "WIZARDFINAL"
	cMetaDado := cClasName
EndIf

If !Empty(cMetaDado)
	If File(cFile+".DTC")
		DbUseArea(.T.,,cFile,cFile,.F.,.F.)
		IndRegua(cFile,cFile,"FILIAL+USUARIO+METADADO")
		DbSelectArea(cFile)
		If (cFile)->(SMSeek(cFilAnt+cUser+cMetaDado))
			lRet := .F.
		EndIf
				
		If lRet
			RecLock(cFile,.T.)
			(cFile)->FILIAL   := cFilAnt
			(cFile)->USUARIO  := cUser
			(cFile)->METADADO := cMetaDado
			MsUnlock()
		EndIf
		
		DbCloseArea()
	Else
		DbCreate(cFile,aStru)
		DbUseArea(.T.,,cFile,cFile,.F.,.F.)
		IndRegua(cFile,cFile,"FILIAL+USUARIO+METADADO")
		DbSelectArea(cFile)
		
		RecLock(cFile,.T.)
		(cFile)->FILIAL   := cFilAnt
		(cFile)->USUARIO  := cUser
		(cFile)->METADADO := cMetaDado
		MsUnlock()
		
		lRet := .T.
		
		DbCloseArea()
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*/{Protheus.doc} WizVideo
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oDlg, objeto}, ${aProp, array}
	oDlg - Objeto do tipo MSDialog
	aProp - Array bidimensional com as propriedades do componente HTML, 
	        as propriedades pre definidas são:
				-URL: URL que será aberta no TIBrowse (Obrigatório)
				-GUIA: Link do guia rápido (Opicional)
				-SHARE: Link para compartilhamento em redes sociais
				-FORCE: Força a abertura, usado para nao verificar a tabela /PROFILE/USRWIZ.DTC

@description
	Função que cria o componente HTML para o Wizard

/*/
Function WizVideo(aPag)
Local nPos 	  := 0
Local cURL       := ""
Local cGuia      := ""
Local cShareLink    := ""
Local lForce     := .F.
Local nCorPos    := 0
Local aProp      := aPag[4]
Local oTIBrowser
Local cIDVideo
Local oDlg

If RodaWiz(aPag[2],aProp)

	cURL := AddProtocol(GetProp(aProp, "URL"))
	If at("YOUTUBE", Upper(cURL)) > 0
		cIDVideo := SubStr(cURl, rat("/", cURL) + 1)
		If !Empty(cIdVideo)
			cURL := "http://www.youtube.com/watch?v=" + cIDVideo
		EndIf
	EndIf
	
	cGuia := GetProp(aProp, "GUIA")
	cShareLink := AddProtocol(GetProp(aProp, "SHARE"))
	lForce := GetProp(aProp, "FORCE")
	
	If !SmIsHtml()
		DEFINE DIALOG oDlg TITLE aPag[1] FROM 100,100 TO 600,750 PIXEL
		
			oTIBrowser := TIBrowser():New(0,0,330,230, cURL,oDlg )
			TButton():New( 235, 275, "Fechar", oDlg,{|| oDlg:End() },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
			nCorPos += 80
			TButton():New( 235, 275-nCorPos, "Não Mostrar Novamente", oDlg,{|| Iif(!lForce,GrvWiz("SMWIZARDCOMPONENT",aProp),.T.), oDlg:End() },70,010,,,.F.,.T.,.F.,,.F.,,,.F. )
			nCorPos += 50
			If !Empty(cGuia)
				TButton():New( 235, 275-nCorPos, "Guia Rápido", oDlg,{|| ShellExecute("Open",cGuia,"","",SW_SHOW ) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
				nCorPos += 50
			EndIf
			If !Empty(cShareLink)
				TButton():New( 235, 275-nCorPos, "Compartilhar", oDlg,{|| FBShare(cShareLink) },40,010,,,.F.,.T.,.F.,,.F.,,,.F. )
				nCorPos += 50
			EndIf
		
		ACTIVATE DIALOG oDlg CENTERED
	ElseIf lForce
		ShellExecute("Open",cShareLink,"","",SW_SHOW )
	EndIf
EndIf

Return

/*/{Protheus.doc} AddProtocol
	Garante que a url discriminará o protocolo (assumindo http como padrão quando não houver)
@author thiago.santos
@since 13/03/2014
@version 1.0

@param cUrl, character, Url a tratar
/*/
Static Function AddProtocol(cUrl)
Local cRet := ""

If at(":", cUrl) == 0
	cRet := "http:"
	If Left(cUrl, 2) != "//"
		If Left(cUrl, 1) != "/"
			cRet += "//"
		Else
			cRet += "/"
		EndIf
	EndIf
EndIf

cRet += cUrl

Return cRet

/*/{Protheus.doc} ExistProp
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${aProp, array}, ${cParam, caracter}
	aProp - Array bidimensional com as propriedades do componente  
	cParam - Parametro que deseja buscar no array
	        
@description
	Função que verifica se determinado parâmetro esta contido no array
/*/
Function ExistProp(aProp, cParam)
Local lRet       := .F.

If aScan(aProp,{|aArray| aArray[1] == cParam}) > 0
	lRet := .T.
EndIf

Return lRet

/*/{Protheus.doc} GetProp
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${aProp, array}, ${cParam, caracter}
	aProp - Array bidimensional com as propriedades do componente  
	cParam - Parametro que deseja buscar no array
	        
@description
	Função que retorna determinado parâmetro contido no array
/*/
Function GetProp(aProp, cParam)
Local nPos       := 0
Local xRet

If ExistProp(aProp, cParam)
	nPos := aScan(aProp,{|aArray| aArray[1] == cParam})
	If nPos > 0
		xRet := aProp[nPos][2]
	EndIf
EndIf

Return xRet

/*/{Protheus.doc} FBShare
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cLink, caracter}, ${lBrowse, booleana}
	cLink - Link a ser compartilhado no Facebook
	lBrowse - Se TRUE compartilhamento será pelo browser se FALSE compartilhamento sera
	          pelo TIBrowse
	        
@description
	Função para compartilhamento com o Facebook
/*/
Function FBShare(cLink,lBrowser)
Local cFBShare := "https://www.facebook.com/sharer/sharer.php?u="
Local oDlg
Local oTIBrowser
Default lBrowser := .T.

If lBrowser
	ShellExecute("Open",cFBShare+cLink,"","",SW_SHOW )
Else
	DEFINE DIALOG oDlg TITLE "Facebook" FROM 300,300 TO 750,850 PIXEL
	oTIBrowser := TIBrowser():New(0,0,280,215, cFBShare+cLink,oDlg )
	ACTIVATE DIALOG oDlg CENTERED 
EndIf
Return

/*/{Protheus.doc} Acelerador

@author Guilherme Spadaccia
@since 14/02/2014
@version 1.0
	
	Roda os aceleradores sem mostrar nenhuma interação gráfica com ousuário a não ser um log final
	
	SF4 - TES
	SE6 - Condição de Pagamento
	CTT - Centro de Custo
	SED - Categoria Financeira
	SA7 - Feriado
	CC2 - Cadastro de Município
	CT1 - Plano Contábil
	CT5 - Lançamento Padrão
	CVA - Tipos de Lançamento Padrão
	SEI - Rejeição CNAB
	SEJ - Cadastro de Tipo de Título
	SEO - Cadastro de Situação de Cobrança
	ST3 - Cadastro de Ramo de Atividade
	SXV - Configuração de Mashup
	SZ6 - Campos de Configuração do CNAB
	SZ7 - Campos de Configuração do Boleto
	SZN – Configuração das tabelas de exportação.
	SZO  – De/Para dos dados do First com as Tags do XML.
	SZS – Configuração das tabelas de importação.
	SZT  – De/Para dos dados do First com as Tags do XML.
	
	

@example

	A chamada pode com o parâmetro aAlias definido ou não
	Acelerador({"SF4","SE6"}) roda apenas 2 tabelas
	Acelerador() roda todos os aceleradores

/*/
Function Acelerador(aAlias)
Local nI         := 0
#IFDEF TOP
Local cPathArqu  := "\Samples\Templates\TOPCONNECT\"
#ELSE
Local cPathArqu  := "\Samples\Templates\CTree\"
#ENDIF
Local cAlias     := ""
Local cNomeArqu  := ""
Local cIndAlias  := ""
Local lContinua  := .T.
Local aStruTRB   := {}
Local aHeader    := {}
Local aCols      := {}
Local oLogger    := Logger():New()
Local aArrAux

Default aAlias     := {	"SF4", "SE6", "CTT", "SED", "SA7", "CC2", "CT1", "CT5", "CVA" ;
					,	"SEI", "SEJ", "SEO", "ST3", "SXV", "SZ6", "SZ7", "SZD", "SZE" ;
					,	"SZF", "SZG", "SZL", "SZN", "SZO", "SZS", "SZT" }

DbSelectArea("SX6")
DbSetOrder(1)
If !SmSysFind("\System\"+cEmpAnt+"acelerador.log")
	For nI := 1 To Len(aAlias)
		lContinua := .T.
		If GetRemoteType() == -1
			ConOut("Processando acelerador para " + aAlias[nI])
		EndIf
		SmExTemplate(aAlias[nI], .F., oLogger)
	Next nI
	
	oLogger:SaveDB("\System\"+cEmpAnt+"acelerador.log")
EndIf

Return

Static Function DelIndex()
#IFDEF TOP
Local cPathArqu  := "\Samples\Templates\TOPCONNECT\ctreeint\"
#ELSE
Local cPathArqu  := "\Samples\Templates\CTree\ctreeint\"
#ENDIF
Local aFiles := Directory(cPathArqu + "*.*")
Local nI

For nI := 1 To Len(aFiles)
	FErase(cPathArqu + aFiles[nI, 1])
Next

If FindFunction("FWFreeObj")
	FWFreeObj(aFiles)
EndIf

Return

Function SmExTemplate(cAlias, lRefil, oLogger)
Local lContinua := .T.
#IFDEF TOP
Local cPathArqu  := "\Samples\Templates\TOPCONNECT\"
#ELSE
Local cPathArqu  := "\Samples\Templates\CTree\"
#ENDIF
Local cNomeArqu := cAlias+"_TPT"
Local cIndAlias  := ""
Local aHeader := {}
Local aCols := {}
Local cLock := cNomeArqu + ".dtc"
Local cTemp

SmBeginCritical(cLock)
cTemp := CriaTrab(,.F.)

//Verifica se o arquivo de template existe
If !File(cPathArqu+cNomeArqu+".DBF") .And. !File(cPathArqu+cNomeArqu+".DTC")
	lContinua := .F.
	If !Empty(oLogger)
		oLogger:Put("Tabelas não atualizadas","Arquivo: "+cNomeArqu+".DTC"+" não encontrado")
	EndIf
EndIf

DbSelectArea(cAlias)
cIndAlias := IndexKey()
//Refil só para entidades com filial
If lRefil .And. (Empty(xFilial(cAlias)) .or. FindFunction("Sm" + cAlias + "Template"))
	lRefil := .F.
EndIf
If lRefil
	//Como está marcado pra repreencher, apagar todos os registros da filial
	While (cAlias)->(SMSeek(xFilial(cAlias)))
		RecLock(cAlias, .F.)
		(cAlias)->(dbDelete())
		(cAlias)->(MSUnlock())
	End
Else
	//Verifica se existe alguma informação na tabela onde queremos rodar o acelerador 
	dbSeek(xFilial(cAlias))
	If !EOF()
		lContinua := .F.
		If !Empty(oLogger)
			oLogger:Put("Tabelas não atualizadas","Tabela: "+cAlias+" já contém informações.")
		EndIf
	EndIf
Endif

If lContinua
	If Select("TRBTPT") > 0
		TRBTPT->(dbCloseArea())
	EndIf
	DelIndex()
	__CopyFile(cPathArqu+cNomeArqu + ".dtc", cPathArqu + cTemp + ".DTC")
	Try
		DbUseArea(.T.,,cPathArqu + cTemp,"TRBTPT",.F.,.F.)
	Catch
		DbUseArea(.T.,,cPathArqu + cTemp,"TRBTPT",.F.,.F.)
	Endtry
	Try
		DbCreateIndex(cTemp, cIndAlias, , .T.)
	Catch
		DbCreateIndex(cTemp, cIndAlias, , .T.)
	Endtry
	//carrega a estrutura da tabela existente na temporária
	aStruTRB := TRBTPT->(dbStruct())
	
	//Verifica se a estrutura da tabela bate com a estrutura do template
	aArrAux := (cAlias)->(dbStruct())
	SmArrRem(aArrAux, {|aLine| TRBTPT->(FieldPos(aLine[1]) == 0) })
	If lContinua .And. X31CompStru(aArrAux, aStruTRB,.T.,.F.,cAlias,.T.)
		lContinua := .F.
		If !Empty(oLogger)
			oLogger:Put("Tabelas não atualizadas","Estrutura da tabela: "+cAlias+" difere do arquivo: "+cNomeArqu+".DTC")
		EndIf
	EndIf
	
	//Se todas as validações estiverem OK carrega o acelerador para o sistema
	If lContinua
		//Carrega as informaçoes do dicionario
		aHeader := CriaAhead(cAlias,,,"T")
		SmArrRem(aHeader, {|aLine| TRBTPT->(FieldPos(aLine[2]) == 0) })
		//carrega os dados do template
		aCols := CriaACols("TRBTPT", aHeader, .F., "    ", TRBTPT->(IndexOrd()))
		//grava os dados na tabela especificada
		FGrvAcel(cAlias,aHeader,aCols,.F.)
		If !Empty(oLogger)
			oLogger:Put("Tabelas atualizadas","Tabela "+cAlias+" atualizada com sucesso.")
		EndIf
	EndIf
	
	DbSelectArea("TRBTPT")
	DbCloseArea()
	FErase(cPathArqu + cTemp + ".DTC")
	DelIndex()
EndIf

SmEndCritical(cLock)

Return lContinua

Function SmBeginCritical(cLock)
Local lRet  := .T.
If FindFunction("FWBeginCritical")
	lRet := FWBeginCritical(cLock)
EndIf

Return lRet

Function SmEndCritical(cLock)
Local lRet  := .T.
If FindFunction("FWBeginCritical")
	lRet := FWEndCritical(cLock)
EndIf

Return lRet