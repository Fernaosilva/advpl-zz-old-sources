#include 'totvs.ch'

/*/{Protheus.doc} WizardMetaData
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Classe que contém os metadados

/*/
CLASS WizardMetaData
	
	DATA cLabel //label do metadado
	DATA aPages //Paginas que vao conter os compentes
	DATA aClasse //classes de herança
	DATA aData //valores informados nos campos
	DATA bTdOk
	DATA lForce
	
	METHOD NEW(cLabel, aPages)
	METHOD APPLY()
	METHOD GetValue(cID)
	METHOD SetValue(cID, uValue)
	METHOD AddPage(cID, cTitle)
	METHOD SetTitle()
	METHOD AddObject()
	METHOD AddPergunt()
	METHOD SetButton()
	METHOD SetTdOk()
	METHOD SetHelp()
	METHOD SetCondition()
	METHOD DoCondition()
	METHOD Dispose()

ENDCLASS

/*/{Protheus.doc} new
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo construtor da classe WizardMetaData

/*/
METHOD NEW(cLabel, aPages, lForce) CLASS WizardMetaData
	Default aPages     := {}
	Default lForce     := .F.
	
	Self:lForce := lForce
	Self:cLabel := cLabel
	Self:aPages := aPages
	Self:aClasse := { "WIZARDMETADATA" }
	If Self:aData == Nil
		Self:aData := Array(Len(aPages))
	EndIf
	Self:bTdOk := Nil

Return

/*/{Protheus.doc} GetValue
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cID, Caracter}
			-cID: ID do campo

@description
	Metodo que retorna o conteudo digitado no campo

/*/
METHOD GetValue(cID) CLASS WizardMetaData
	Local nPos       := aScan(Self:aData,{|aArray| aArray[1] == cID})
	Local uRet
	
	If nPos > 0
		uRet := Self:aData[nPos][2]
	EndIf
RETURN uRet

/*/{Protheus.doc} SetValue
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cID, Caracter}, ${uValue, Undefined}
			-cID: ID do campo
			-uValue: Valor que será incluido no campo

@description
	Metodo que altera o conteudo do array aData

/*/
METHOD SetValue(cID, uValue) CLASS WizardMetaData
	Local nPos       := aScan(Self:aData,{|aArray| aArray[1] == cID})
	
	If nPos > 0
		Self:aData[nPos][2] := uValue
	Else
		aAdd(Self:aData,{cID, uValue})
	EndIf
Return uValue

/*/{Protheus.doc} SetHelp
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cID, Caracter}, ${cHelp, Caracter}
			-cID: ID do campo
			-cHelp: Novo texto do help de campo

@description
	Método que faz a alteração do texto de help do sistema

/*/
METHOD SetHelp(cID, cHelp, cFieldName) CLASS WizardMetaData
	Local nPos       := aScan(Self:aPages[Len(Self:aPages)][3][2],{|aArray| aArray[3] == cID})
	Local nPos2      := 0
	If nPos > 0
		nPos2 := aScan(Self:aPages[Len(Self:aPages)][3][2][nPos][4],{|aArray| aArray[1] == "HELP"})
		If nPos2 > 0
			Self:aPages[Len(Self:aPages)][3][2][nPos][4][nPos2][2] := cHelp
		EndIf
		If !Empty(cFieldName)
			Self:aPages[Len(Self:aPages)][3][2][nPos][2] := cFieldName
		EndIf
	EndIf
Return

/*/{Protheus.doc} SetCondition
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cPageID, Caracter}, ${bCondition, CodeBlock}
			-cPageID: ID da página
			-bCondition: Bloco de código com a condição de exibição

@description
	Altera a condição da página

/*/
METHOD SetCondition(cPageID, bCondition) CLASS WizardMetaData
	Local nPos := aScan(Self:Pages,{|aArray| aArray[1] ==  cPageID})
	If nPos > 0
		Self:aPages[nPos][2] := bCondition
	EndIf
Return

/*/{Protheus.doc} DoCondition
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cMetaDado, Caracter}, ${cPageID, Caracter}
			-cMetaDado: Nome do metadado
			-cPageID: ID da página que deseja executar a condição

@description
	Processa a condição da página

/*/
METHOD DoCondition(cMetaDado, cPageID) CLASS WizardMetaData
	Local nPos := aScan(Self:aPages,{|aArray| aArray[1] ==  cPageID})
	Local uRet
	If nPos > 0
		If ValType(Self:aPages[nPos][2]) == "B"
			uRet := Eval(Self:aPages[nPos][2])
		EndIf
	EndIf
Return Self:GetValue(cMetaDado)

/*/{Protheus.doc} Dispose
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Fecha o metadado

/*/
METHOD Dispose() CLASS WizardMetaData

aSize(self:aData, 0)
FreeObj(self)

Return
	
/*/{Protheus.doc} AddPage
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cID, Caracter}, ${cTitle, Caracter}
			-cID: ID do campo
			-cTitle: Titulo da página

@description
	Metodo que insere uma página dentro do MetaDado

/*/
METHOD AddPage(cID, cTitle, bCondition) CLASS WizardMetaData
	Aadd(Self:aPages,{ ;
				cID;
			,	bCondition; //Condição de atualização dos campos
			,	{{{"TITLE",cTitle}},{},{}} ;
			})
	
Return

/*/{Protheus.doc} SetTitle
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${aProp, Array}
			-aProp: Array contendo as propriedades dos campos

@description
	Metodo que altera o título de uma página

/*/
METHOD SetTitle(aProp) CLASS WizardMetaData
	Local nPages     := Len(Self:aPages)
	
	aAdd(Self:aPages[nPages][3][1], aProp)

Return

/*/{Protheus.doc} AddObject
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${uField, Undefined}, ${lRequired, Lógica}, ${bValid, Bloco de Código}, ${cLookUp, Caracter}, ${cTable, Caracter},
        ${uDefault, Undefined}, ${aTam, Array}, ${cType, Caracter}, ${aCombo, Array}
			-uField: Campo que será incluido na página do metadado. Esse parâmetro pode ser o nome de um campo 
			          ou um array com a estrutura do mesmo.
			          Exemplo de inclusão manual: Self:AddObject({"CHECKBOX", "TESTE", "CHECKBOX",{{"OPTIONS",{"TESTE1","TESTE2","TESTE3","TESTE4","TESTE5","TESTE6"}},{"ID",{"TESTE1","TESTE2","TESTE3","TESTE4","TESTE5","TESTE6"}},{"FONTE",oFonte},{"SIZE",80},{"LDEFAULT",.F.}}})
			          Exemplo de inclusão atumática: Self:AddObject("XX2_GRUPO", .T.,,,,XX2_GRUPO)
			- lRequired: Define se o campo é ou não obrigatório. Isso deverá ser validade apenas no TudoOk da página.
			- bValid: Bloco de código com a validação do campo.
			- cLookUp: Consulta padrão
			- cTable: Tabela do sistema. Caso não informada pegará a tabela do campo informado no parâmetro uField
			- uDefault: Valor default do campo (caso não informado pegará do próprio campo uField)
			- aTam: Tamanho do campo (caso não informado pegará do próprio campo uField)
			- cType: Tipo de dados (caso não informado pegará do próprio campo uField)
			- aCombo: Opções do combobox (caso não informado pegará do próprio campo uField)

@description
	Metodo que adiciona objetos na página, podendo ser automático (passando o nome do campo) ou manual (passando
	um array com as propriedades do campo)

/*/
METHOD AddObject(uField, lRequired, uDefault, bValid, cID, cLookUp, cTable, aTam, cType, aCombo, bWhen) CLASS WizardMetaData
	Local nPages     := Len(Self:aPages)
	
	If ValType(uField) == "C"
		WizQuest(Self:aPages[nPages][3][2], uField, lRequired, cLookUp, cTable, uDefault, bValid, aTam, cType, aCombo, ,cID,bWhen)
	ElseIf ValType(uField) == "A"
		Aadd(Self:aPages[nPages][3][2],uField)
	EndIf
Return

/*/{Protheus.doc} AddPergunt
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cGrupo, Caracter}
			-cGrupo: Grupo de perguntas que deseja incluir no Wizard

@description
	Inclui um grupo de perguntas no wizard

/*/
METHOD AddPergunt(cGrupo) CLASS WizardMetaData
	Local aHelps     := {}
	Local aPerg      := SMPergunte(cGrupo, @aHelps)
	Local nI         := 0
	Local cTitulo    := ""
	Local cID        := ""
	Local aOptions   := {}
	Local cDefault   := ""
	Local cLookUp    := ""
	
	For nI := 1 To Len(aPerg)
		If aPerg[nI][1] == cGrupo
			aOptions := {}
			cTitulo  := Left(aPerg[nI][3],Len(aPerg[nI][3])-1)//remove o ultimo caracter de "?" que geralmente existe nos perguntes
			cID      := aPerg[nI][1]+aPerg[nI][2]
			
			If aPerg[nI][11] == "C" //combo
				Iif(!Empty(aPerg[nI][14]),Aadd(aOptions,"1="+aPerg[nI][14]),.F.)
				Iif(!Empty(aPerg[nI][19]),Aadd(aOptions,"2="+aPerg[nI][19]),.F.)
				Iif(!Empty(aPerg[nI][24]),Aadd(aOptions,"3="+aPerg[nI][24]),.F.)
				Iif(!Empty(aPerg[nI][29]),Aadd(aOptions,"4="+aPerg[nI][29]),.F.)
				Iif(!Empty(aPerg[nI][34]),Aadd(aOptions,"5="+aPerg[nI][34]),.F.)
				
				If SX1->(DbSeek(cID))
					cDefault := SX1->X1_PRESEL
				Else
					cDefault := cValToChar(aPerg[nI][10])
				EndIf
				
				Self:AddObject({"COMBOBOX",cTitulo,cID,{ {"OPTIONS",aOptions},{"SIZE",60},{"HELP",aHelps[nI]},{"DEFAULT",cDefault},{"REQUIRED",.T.} } })
			ElseIf aPerg[nI][11] == "G" //get
				If SX1->(DbSeek(cID))
					cDefault := SX1->X1_CNT01
				Else
					cDefault := Space(50)
				EndIf
				cLookUp  := aPerg[nI][38]
				Self:AddObject({"GETFIELD",cTitulo,cID,{ {"DEFAULT",cDefault},{"PICTURE","@!"},{"LOOKUP",cLookUp},{"SIZE",80},{"HELP",aHelps[nI]},{"REQUIRED",.T.} } })
			EndIf
		EndIf
	Next nI
	
Return



/*/{Protheus.doc} SetButton
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo que altera as propriedades do botão
/*/
METHOD SetButton() CLASS WizardMetaData
	Local nPages     := Len(Self:aPages)
	
	aAdd(Self:aPages[nPages][3][3], aProp)
Return

/*/{Protheus.doc} SetTdOk
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${bTdOk, Bloco de Código}
			-bTdOk: Bloco de código com a validação TudoOK da página

@description
	Metodo que altera o bloco de código para validação da página.
/*/
METHOD SetTdOk(bTdOk) CLASS WizardMetaData
	Self:bTdOk := bTdOk
Return

/*/{Protheus.doc} WIZARDINTRO
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metadado do inicio do wizard

/*/
CLASS WIZARDINTRO FROM WizardMetaData

	METHOD NEW()

ENDCLASS

/*/{Protheus.doc} new
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo construtor do Metadado do inicio do wizard

/*/
METHOD New(lForce) CLASS WIZARDINTRO
Local cTexto := ""
Local oFonte := TFont():New('Calibri',,20,,.F.,,,,,.F.,.F.)

cTexto := "<h3>Bem vindo ao Wizard de Configuração " + FWMarca() + ". </h3>"
cTexto += "<br>Nesta rotina faremos toda configuração básica do sistema como:<br>"
cTexto += "<ul><li>Cadastro de Empresa</li><li>Informações Fiscais</li><li>Configuração do Compras</li>"
cTexto += "<li>Configuração do Estoque</li><li>Configuração do Faturamento</li><li>Configuração do Financeiro</li>"
cTexto += "<li>Configuração de Bancos e CNAB</li><ul>"

_Super:New("Introdução",,lForce)
aAdd(self:aClasse, "WIZARDINTRO")

Self:AddPage("INTRO", "<h3>Wizard de Configuração - Introdução</h3>")
Self:SetTitle({"FONTE", oFonte})
Self:AddObject({"SAY", "INTRO", "INTRO",{{"TEXTO",cTexto},{"FONTE",oFonte}, {"SIZE",250},{"HEIGHT",200}}})
Self:SetValue("WIZARDINTRO",.T.)
Return


/*/{Protheus.doc} WIZARDFINAL
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metadado final do wizard

/*/
CLASS WIZARDFINAL FROM WizardMetaData

	METHOD NEW()

ENDCLASS

/*/{Protheus.doc} new
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo construtor do Metadado do inicio do wizard

/*/
METHOD New(lForce) CLASS WIZARDFINAL
Local cTexto := ""
Local oFonte := TFont():New('Calibri',,20,,.F.,,,,,.F.,.F.)

cTexto := "<h3>Configuração finalizada. </h3>"
cTexto += "<br>Selecione Concluir para gravar as parametrizações do sistema.<br>"
cTexto += "Em caso de dúvidas entre em contato com nosso suporte por um de nossos canais de atendimento:<br>"
cTexto += "<ul><li>Portal do Cliente - suporte.totvs.com.br</li><li>Suporte por telefone - (11) 3003 2111</li></ul>"

_Super:New("Introdução",,lForce)
aAdd(self:aClasse, "WIZARDFINAL")

Self:AddPage("FINAL", "<h3>Wizard de Configuração - Introdução</h3>")
Self:SetTitle({"FONTE", oFonte})
Self:AddObject({"SAY", "FINAL", "FINAL",{{"TEXTO",cTexto},{"FONTE",oFonte}, {"SIZE",250},{"HEIGHT",200}}})
Self:SetValue("WIZARDFINAL",.T.)
Return

/*/{Protheus.doc} New
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo construtor do Metadado do Wizard Inicial

/*/
CLASS WIZARDINICIAL FROM WizardMetaData

	METHOD NEW()

ENDCLASS


/*/{Protheus.doc} WIZARDINICIAL
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metadado do Wizard Inicial

/*/
METHOD New(lForce) CLASS WIZARDINICIAL
Local cTexto := ""
Local oFonte := TFont():New('Calibri',,20,,.F.,,,,,.F.,.F.)

cTexto := "Selecione quais módulos deseja configurar."

_Super:New("Introdução",,lForce)
aAdd(self:aClasse, "WIZARDINICIAL")

Self:AddPage("INICIAL", "<h3>Wizard de Configuração - Inicio</h3>")
Self:SetTitle({"FONTE", oFonte})
Self:AddObject({"SAY", "INTRO", "INTRO",{{"TEXTO",cTexto},{"FONTE",oFonte},{"SIZE",250}}})
Self:AddObject({"CHECKBOX", "Wizard", "CHECKBOX",{{"OPTIONS",{"Filial","Cadastros","Compras","Estoque","Faturamento","Financeiro"}},{"ID",{"WIZARDFILIAL","WIZARDCADASTRO","WIZARDCOMPRAS","WIZARDESTOQUE","WIZARDFATURAMENTO","WIZARDFINANCEIRO"}},{"FONTE",oFonte},{"SIZE",80},{"LDEFAULT",.T.}}})
Self:SetValue("WIZARDINICIAL",.T.)

Self:SetTdOk({||WizStartVld(Self)})

Return

/*/{Protheus.doc} WIZARDFILIAL
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Classe que representa o MetaDado de configurações iniciais.
	Nesse metadado informaremos os dados da filial do sistema. Caso a chave Grupo+Filial 
	ja exista, a filial em questão será alterada, caso não exista uma nova filial sera incluida com 
	as informações passadas no metadado.
	*Todas as classes de metadado devem extender da classe WizardMetaData.

/*/
CLASS WIZARDFILIAL FROM WizardMetaData

	METHOD NEW()
	METHOD APPLY()	

ENDCLASS

/*/{Protheus.doc} New
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Método construtor da classe WIZARDFILIAL
	*Sempre rodar o construtor da classe pai na primeira linha dos metadados.

/*/
METHOD New(lForce) CLASS WIZARDFILIAL
Local oFonte     := TFont():New('Calibri',,20,,.F.,,,,,.F.,.F.)

_Super:New("Configuração de Filial",,lForce)
aAdd(self:aClasse, "WIZARDFILIAL")

//Posiciona na XX2 para carregar os valores default dos campos
DbSelectArea("XX2")
DbSetOrder(1)
DbSeek(cFilAnt)

//Pagina 1 - Dados da Empresa
Self:AddPage("EMPRESA", "Dados da Empresa")
Self:SetTitle({"FONTE", oFonte})
//Adiciona na aData variavel de controle do MetaDado
Self:SetValue("WIZARDFILIAL", .T.)

Self:AddObject("XX2_GRUPO", .T.,XX2_GRUPO)
Self:SetHelp("XX2_GRUPO","Código do grupe de empresa.")
Self:AddObject("XX2_CODFIL", .T.,XX2_CODFIL)
Self:AddObject("XX2_DSCFIL", .T.,XX2_DSCFIL)
Self:AddObject("XX2_PAIS",,XX2_PAIS)
Self:AddObject("XX2_ENDERE", .T.,XX2_ENDERE)
Self:AddObject("XX2_CNPJ",.T., XX2_CNPJ, {|| CGC(Self:GetValue("XX2_CNPJ"))})
Self:AddObject("XX2_TEL",, XX2_TEL)
Self:AddObject("XX2_CIDADE", .T., XX2_CIDADE)
Self:AddObject("XX2_EST", .T., XX2_EST)
Self:AddObject("XX2_BAIRRO", .T., XX2_BAIRRO)
Self:AddObject("XX2_CEP", .T., XX2_CEP)
Self:AddObject("XX2_INSCR",, XX2_INSCR)
Self:AddObject("XX2_MAIL",, XX2_MAIL)
Self:AddObject("XX2_FANTAS",, XX2_FANTAS)
Self:AddObject("XX2_TPINSC",, XX2_TPINSC, {|| ValidTPInsc(Self:GetValue("XX2_TPINSC"))})
Self:AddObject("XX2_INSMUN",, XX2_INSMUN)
Self:AddObject("XX2_CODMUN",, XX2_CODMUN)
Self:AddObject("XX2_NIRE",, XX2_NIRE)
Self:AddObject("XX2_DTNIRE",, XX2_DTNIRE)
Self:AddObject("XX2_CNAE",, XX2_CNAE)

//Página 2 - Informações Gerais
Self:AddPage("EMPRESA", "Informações Gerais")
Self:SetTitle({"FONTE", oFonte})
Self:AddObject("A1_CLIENTE", .T.,"N",, "MV_INCECUL")
Self:SetHelp("MV_INCECUL",GetMVDesc("MV_INCECUL"),"Incentivador Cultural")
Self:AddObject("A1_CLIENTE", .T.,,, "MV_SIMPLES")
Self:SetHelp("MV_SIMPLES",GetMVDesc("MV_SIMPLES"),"Simples Nacional")
Self:AddObject("B1_IPI", .T.,00.00,, "MV_ALICMSN",,,,,,{||Iif(Self:getValue("MV_SIMPLES") == "S", .T., .F.)})
Self:SetHelp("MV_ALICMSN",GetMVDesc("MV_ALICMSN"),"Aliq. Simples Nac.")
Self:AddObject("A1_CLIENTE", .T.,,, "MV_INIINDC")
Self:SetHelp("MV_INIINDC",GetMVDesc("MV_INIINDC"),"Ind. de Gestão")
Self:AddObject({"DIRECTORY", "Logo da Empresa", "LOGODIR",{{"DEFAULT",Space(240)},{"PICTURE","@!"},{"WHEN",{||.T.}},{"GETFPARAM","1"},{"TPFILE","Archivo Bitmap (*.BMP) |*.BMP"},{"HELP",""} } })
Self:SetHelp("LOGODIR","Aponte o caminho do logo de sua empresa. Esse logo será impresso na DANFEe nos relatórios do sistema. O logo deverá ter, obrigatoriamente 40x100 pixels e estar na extenção .BMP. Para alterar o diretório selecione a opção Alt.Dir.","Logo")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_MOEDA1","X6_CONTEUD"),, "MV_MOEDA1")
Self:SetHelp("MV_MOEDA1",GetMVDesc("MV_MOEDA1"),"Moeda 1")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_SIMB1","X6_CONTEUD"),, "MV_SIMB1")
Self:SetHelp("MV_SIMB1",GetMVDesc("MV_SIMB1"),"Simbolo Moeda 1")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_MOEDA2","X6_CONTEUD"),, "MV_MOEDA2")
Self:SetHelp("MV_MOEDA2",GetMVDesc("MV_MOEDA2"),"Moeda 2")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_SIMB2","X6_CONTEUD"),, "MV_SIMB2")
Self:SetHelp("MV_SIMB2",GetMVDesc("MV_SIMB2"),"Simbolo Moeda 2")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_MOEDA3","X6_CONTEUD"),, "MV_MOEDA3")
Self:SetHelp("MV_MOEDA3",GetMVDesc("MV_MOEDA3"),"Moeda 3")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_SIMB3","X6_CONTEUD"),, "MV_SIMB3")
Self:SetHelp("MV_SIMB3",GetMVDesc("MV_SIMB3"),"Simbolo Moeda 3")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_MOEDA4","X6_CONTEUD"),, "MV_MOEDA4")
Self:SetHelp("MV_MOEDA4",GetMVDesc("MV_MOEDA4"),"Moeda 4")
Self:AddObject("A1_FONE", .T.,Posicione("SX6",1,"MV_SIMB4","X6_CONTEUD"),, "MV_SIMB4")
Self:SetHelp("MV_SIMB4",GetMVDesc("MV_SIMB4"),"Simbolo Moeda 4")




//Self:SetCondition({|| SmWizFilial(self) })
//Self:SetTdOk({||WizStartVld(Self)})

//Self:AddObject({"CHECKBOX", "TESTE", "CHECKBOX",{{"OPTIONS",{"TESTE1","TESTE2","TESTE3","TESTE4","TESTE5","TESTE6"}},{"ID",{"TESTE1","TESTE2","TESTE3","TESTE4","TESTE5","TESTE6"}},{"FONTE",oFonte},{"SIZE",80},{"LDEFAULT",.F.}}})
//Self:AddObject("C5_PESSOA")
//Self:AddObject("A1_CLIENTE")

Return

/*/{Protheus.doc} SmWizFilial
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${self, Object}
			- Self: Objeto com o Metadado

@description
	Condições do metadado WIZARDFILIAL

/*/
Static Function SmWizFilial(self)

If self:getValue("MV_ESTADO") == "SP"
	self:SetValue("MV_ICMS", 18)
EndIf

Return self:GetValue("WIZFILIAL")

/*/{Protheus.doc} ValidTPInsc
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cVal, Caracter}
			- cVal: Valor do campo Tipe de IE

@description
	Validação do campo Tipo de IE

/*/
Function ValidTPInsc(cVal)
	Local lRet     := .T.
	
	If !cValtoChar(cVal) $ "0123456789"
		lRet := .F.
		Help(2,"ValorErrado","Valor não aceito.","O tipo de inscrição estadual deve ser um numero de 0 a 9")
	EndIf
Return lRet


/*/{Protheus.doc} APPLY
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Método que contém todas as regras de gração dos dados do metadado.
	TODOS os metadados devem conter esse método.

/*/
METHOD APPLY() CLASS WIZARDFILIAL
	Local cVal       := ""
	
	If !Empty(Self:aData)
		DbSelectArea("XX2")
		DbSetOrder(1)
		//Se a filial ja existe atualiza, se não existe inclui uma nova
		RecLock("XX2",!DbSeek(Self:GetValue("XX2_GRUPO")+Self:GetValue("XX2_CODFIL")))
			XX2_GRUPO  := Self:GetValue("XX2_GRUPO")
			XX2_CODFIL := Self:GetValue("XX2_CODFIL")
			XX2_DSCFIL := Self:GetValue("XX2_DSCFIL")
			XX2_PAIS    := Self:GetValue("XX2_PAIS")
			XX2_ENDERE  := Self:GetValue("XX2_ENDERE")
			XX2_CNPJ    := Self:GetValue("XX2_CNPJ")
			XX2_TEL     := Self:GetValue("XX2_TEL")
			XX2_CIDADE  := Self:GetValue("XX2_CIDADE")
			XX2_EST     := Self:GetValue("XX2_EST")
			XX2_BAIRRO  := Self:GetValue("XX2_BAIRRO")
			XX2_CEP     := Self:GetValue("XX2_CEP")
			XX2_INSCR   := Self:GetValue("XX2_INSCR")
			XX2_MAIL    := Self:GetValue("XX2_MAIL")
			XX2_FANTAS  := Self:GetValue("XX2_FANTAS")
			XX2_TPINSC  := Self:GetValue("XX2_TPINSC")
			XX2_INSMUN  := Self:GetValue("XX2_INSMUN")
			XX2_CODMUN  := Self:GetValue("XX2_CODMUN")
			XX2_NIRE    := Self:GetValue("XX2_NIRE")
			XX2_DTNIRE  := Self:GetValue("XX2_DTNIRE")
			XX2_CNAE    := Self:GetValue("XX2_CNAE")
		MsUnlock()

		cVal := Self:GetValue("MV_INCECUL")
		If cVal == "S"
			cVal := "1"
		Else
			cVal := "2"
		EndIf
		PutMv("MV_INCECUL", cVal)
		PutMv("MV_SIMPLES", Self:GetValue("MV_SIMPLES"))
		PutMv("MV_ALICMSN", Self:GetValue("MV_ALICMSN"))
		cVal := Self:GetValue("MV_INIINDC")
		If cVal == "S"
			cVal := "1"
		Else
			cVal := "2"
		EndIf
		PutMv("MV_INIINDC", cVal)
		PutMv("MV_MOEDA1" , Self:GetValue("MV_MOEDA1"))
		PutMv("MV_SIMB1"  , Self:GetValue("MV_SIMB1"))
		PutMv("MV_MOEDA2" , Self:GetValue("MV_MOEDA2"))
		PutMv("MV_SIMB2"  , Self:GetValue("MV_SIMB2"))
		PutMv("MV_MOEDA3" , Self:GetValue("MV_MOEDA3"))
		PutMv("MV_SIMB3"  , Self:GetValue("MV_SIMB3"))
		PutMv("MV_MOEDA4" , Self:GetValue("MV_MOEDA4"))
		PutMv("MV_SIMB4"  , Self:GetValue("MV_SIMB4"))
		
		cVal := Self:GetValue("LOGODIR")
		If !Empty(cVal)
			__CopyFile(cVal,"LGRL"+cFilAnt+".BMP")
		EndIf
	EndIf
	
	// **********Atualizar MV_EST com Self:GetValue("XX2_EST")
Return

/*/{Protheus.doc} WizPadrao
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${oWizTela, objeto}, ${aProp, array}, ${oDlg, Objeto}, ${lCont, Logico}, ${nProxPag, Numerico},
        ${oMetaDado, Objeto}, ${nPagAtu, nNumerico}

			- oWizTela: Objeto criado pela classe SmPanelUtil
			- aProp: Array com as propriedades dos objetos
			- oDlg: Dialog principal
			- lCont: Vriavel que define se deverá continuar rodando o wizard
			- nProxPag: Número da proxima página do wizard
			- oMetaDado: Objeto que contém nosse metadado atual
			- nPagAtu: Número da página exibida nesse momento
			
@description
	Funcao que cria um padrao para as telas do wizard

/*/
Function WizPadrao(oWizTela, aProp, oDlg, lCont, nProxPag, oMetaDado, nPagAtu, aRelation, nBtnGroup, cOpc)
Local cTitulo := ""
Local cTexto  := ""
Local oFonte
Local oTitle
Local oBody
Local oButton
Local aBobySize := {}
Local nI         := 0
Local nLinha     := 0
Default nBtnGroup := 2

//Divisão da tela
oTitle  := oWizTela:AddLayerL("TITLE"         ,10)
oBody   := oWizTela:AddLayerL("BODY"          ,80)
oButton := oWizTela:AddLayerL("BUTTON"        ,10)

//Aquisição das propriedades
cTitulo := GetProp(aProp[1], "TITLE")
oFonte := GetProp(aProp[1], "FONTE")

//Dividimos o nWidth por 2 para ajuastao o tamanho da tela, nao remover.
oWizTela:AddSay("TSAY01","TITLE",5,5,oTitle:nWidth/2-40,15, {|| cTitulo},,oFonte,.T.,,,.T.)

//adiciona um grupo de campo para cada campo incluido no AddField
For nI := 1 To Len(aProp[2])
	AddFieldGrp(oWizTela, aProp[2][nI], oBody, @nLinha, @oMetaDado)
Next nI

//adiciona o grupo padrão de botões
AddBtGroup(oWizTela, aProp, oDlg, "BUTTON", oButton, nBtnGroup, @lCont, @nProxPag, oMetaDado, nPagAtu, @cOpc)

Return

/*/{Protheus.doc} WIZARDCADASTRO
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metadado do Wizard de Cadastro

/*/
CLASS WIZARDCADASTRO FROM WizardMetaData

	METHOD NEW()
	METHOD APPLY()	

ENDCLASS

/*/{Protheus.doc} WIZARDCADASTRO
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo construtor do metadado do Wizard de Cadastro

/*/
METHOD New(lForce) CLASS WIZARDCADASTRO
Local oFonte     := TFont():New('Calibri',,20,,.F.,,,,,.F.,.F.)

_Super:New("Configuração de Cadastros",,lForce)
aAdd(self:aClasse, "WIZARDCADASTRO")

Self:AddPage("CADASTROS", "Configuração de Cadastros")
Self:SetTitle({"FONTE", oFonte})
Self:AddObject("A1_CLIENTE", .T.,,, "MV_NUMAUTP")
Self:SetHelp("MV_NUMAUTP",GetMVDesc("MV_NUMAUTP"),"Num. Auto. Pessoa")
Self:AddObject("A1_CLIENTE", .T.,,, "MV_VALCNPJ")
Self:SetHelp("MV_VALCNPJ",GetMVDesc("MV_VALCNPJ"),"CNPJ Repetido")
Self:AddObject("A1_CLIENTE", .T.,,, "MV_INCREST")
Self:SetHelp("MV_INCREST",GetMVDesc("MV_INCREST"),"IE Repetida")
Self:AddObject("B1_CODPROD", .T.,,, "MV_CODPROD")
Self:SetHelp("MV_CODPROD",GetMVDesc("MV_CODPROD"),"Num. Auto. Produto")
Self:AddObject("DA0_DESCRI", .T.,{||Posicione("DA0",1,"001","DA0_DESCRI")},, "MV_PRCVEN1")
Self:SetHelp("MV_PRCVEN1",GetMVDesc("MV_PRCVEN1"),"Tab.Pre. 1")
Self:AddObject("DA0_DESCRI", .T.,{||Posicione("DA0",1,"002","DA0_DESCRI")},, "MV_PRCVEN2")
Self:SetHelp("MV_PRCVEN2",GetMVDesc("MV_PRCVEN2"),"Tab.Pre. 2")
Self:AddObject("DA0_DESCRI", .T.,{||Posicione("DA0",1,"003","DA0_DESCRI")},, "MV_PRCVEN3")
Self:SetHelp("MV_PRCVEN3",GetMVDesc("MV_PRCVEN3"),"Tab.Pre. 3")
Self:SetValue("WIZARDCADASTRO",.T.)
Return

/*/{Protheus.doc} WIZARDCADASTRO
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Metodo de gravação dos dados do Wizard de Cadastro

/*/
METHOD APPLY()	 CLASS WIZARDCADASTRO
	Local cVal        := ""
	If !Empty(Self:aData)
		PutMv("MV_NUMAUTP", Self:GetValue("MV_NUMAUTP"))
		
		//se SIM salvar 1 no parametro MV_VALCNPJ
		cVal := Self:GetValue("MV_VALCNPJ")
		If cVal == "S"
			cVal := "1"
		Else
			cVal := "2"
		EndIf
		PutMv("MV_VALCNPJ", cVal)
		
		//se SIM salvar 2 no parametro MV_INCREST
		cVal := Self:GetValue("MV_INCREST")
		If cVal == "S"
			cVal := "2"
		Else
			cVal := "1"
		EndIf
		PutMv("MV_INCREST", cVal)
		PutMv("MV_CODPROD", Self:GetValue("MV_CODPROD"))
		PutMv("MV_PRCVEN1", Self:GetValue("MV_PRCVEN1"))
		PutMv("MV_PRCVEN2", Self:GetValue("MV_PRCVEN2"))
		PutMv("MV_PRCVEN3", Self:GetValue("MV_PRCVEN3"))
	EndIf
Return

/*/{Protheus.doc} GetMVDesc
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Função que retorna a descrição do parâmetro

/*/
Function GetMVDesc(cParam)
Local aArea      := GetArea()
Local cRet       := ""

DbSelectArea("SX6")
DbSetOrder(1)
If DbSeek(xFilial("SX6")+cParam)
	cret := SX6->X6_DESCRIC
EndIf

RestArea(aArea)

Return cRet

/*/{Protheus.doc} WIZARDCOMPRAS
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Wizard de compras

/*/
CLASS WIZARDCOMPRAS FROM WizardMetaData

	METHOD NEW()
	METHOD APPLY()	

ENDCLASS

/*/{Protheus.doc} New
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Construtor do Wizard de Compras (classe: WIZARDCOMPRAS)

/*/
METHOD New(lForce) CLASS WIZARDCOMPRAS
Local oFonte     := TFont():New('Calibri',,20,,.F.,,,,,.F.,.F.)

_Super:New("Configuração de Compras",,lForce)
aAdd(self:aClasse, "WIZARDCOMPRAS")

Self:AddPage("COMPRAS", "Configuração de Compras")
Self:SetTitle({"FONTE", oFonte})
Self:AddObject({"GETDADOS", "Series de NF", "GETDADOS",{{"HEADER",{AHeadUnic("D1_SERIE"),AHeadUnic("D1_DOC")}},{"REGISTROS",WizSeries() },{"SIZE",80},{"TDOK","GDSerieOk"},{"LINEOK","GDSerieOk"}}})
Self:AddObject("A1_CLIENTE", .T.,"N",, "MV_CUSTENT")
Self:SetHelp("MV_CUSTENT","Se SIM define que o custo médio terá calculo OnLine, se não o calculo sera Offline","Cust.Médio Online")
Self:AddObject({"DIRECTORY", "Dir.Imp.NF", "MV_IMPNFE",{{"DEFAULT","C:\FIRST_IMP_NFE\"},{"PICTURE","@!"},{"WHEN",{||.T.}},{"GETFPARAM","2"},{"TPFILE","*.*"},{"HELP",""}} })
Self:SetHelp("MV_IMPNFE","Diretório onde serão colocados os XMLs das Notas de Entrada a serem importados. É recomendado manter o caminho dessa pasta como padrão, mas para melhorar a agilidade do usuário este poderá ser alterado para o caminho de preferencia.","Dir.Imp.NF")
Self:AddPergunt("M2M040")//inclui os perguntes da rotina de Documento de Entrada
Self:AddObject("A1_CLIENTE", .T.,"N",, "MV_QUEBRSC")
Self:SetHelp("MV_QUEBRSC",GetMVDesc("MV_QUEBRSC"),"Quebra SC")
Self:AddObject("A1_CLIENTE", .T.,"N",, "MV_LIMCOM")
Self:SetHelp("MV_LIMCOM",GetMVDesc("MV_LIMCOM"),"Limite Compra")
Self:AddObject("A1_CLIENTE", .T.,"N",, "MV_ULTPRST")
Self:SetHelp("MV_ULTPRST","Indica se considera a ST para o último preço de compra.","ST Ult.Preco")
Self:AddObject("F1_ESPECIE", .T.,"SPED",, "MV_ESPPADE")
Self:SetHelp("MV_ESPPADE",GetMVDesc("MV_ESPPADE"),"Especie Padrão")
Self:SetValue("WIZARDCOMPRAS",.T.)

Return

/*/{Protheus.doc} APPLY
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Aplica as configurações do Wizard de Compras (classe: WIZARDCOMPRAS)

/*/
METHOD APPLY() CLASS WIZARDCOMPRAS
	Local aVal       := {}
	Local nI         := 0
	Local cVal       := ""
	Local aPerg      := SMPergunte("M2M040")
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	CreateSX1(aPerg)
	Pergunte("M2M040",.F.)
	
	If !Empty(Self:aData)
		aVal := Self:GetValue("GETDADOS")
		For nI := 1 To Len(aVal)
			cVal += aVal[nI][1]+"="+aVal[nI][2]
			If nI < Len(aVal)
				cVal += ";"
			EndIf
		Next nI
		PutMv("MV_CODPROD", cVal)
		
		cVal := Self:GetValue("MV_CUSTENT")
		If cVal == "S"
			cVal := "2"
		Else
			cVal := "1"
		EndIf
		PutMv("MV_CUSTENT", cVal)
		PutMv("MV_IMPNFE", Self:GetValue("MV_IMPNFE"))
		//Grava os perguntes na SX1
		PutSX1("M2M04001", Self:GetValue("M2M04001"), IsX1Combo("M2M04001", Self))
		PutSX1("M2M04002", Self:GetValue("M2M04002"), IsX1Combo("M2M04002", Self))
		PutSX1("M2M04003", Self:GetValue("M2M04003"), IsX1Combo("M2M04003", Self))
		
		
		
	EndIf
Return

/*/{Protheus.doc} GDSerieOk
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Validação da GetDados que contém as séries de NF

/*/
Function GDSerieOk(oGetDad)
Local nLinha     := oGetDad:nAt
local lRet       := .T.

If !oGetDad:aCols[nLinha][3]
	If Empty(oGetDad:aCols[nLinha][1]) .Or. Empty(oGetDad:aCols[nLinha][2])
		lRet := .F.
		Help(2,"Vazio","Campo de serie ou documento em branco.","Preencha o campo série e documento para continuar.")
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} WizSeries
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Retorna array bidimensional com as séries de NF

/*/
Static Function WizSeries()
Return Split(GetMV("MV_NUMNF"),";",,{|cLinha| WizAadd(Split(cLinha,"="),.F.)})

/*/{Protheus.doc} WizaAdd
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@description
	Adiciona um elemento a um array e retorna o que foi adicionado

/*/
Static Function WizaAdd(aArray, uElemento)
aAdd(aArray, uElemento)
Return aArray

/*/{Protheus.doc} PutSX1
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cID, Caracter}, ${cValue, Caracter}, ${lIsCombo, Lógico}
			-cID: ID do campo
			-cValue: Valor que será salvo
			-lIsCombo: Se é combobox

@description
	Salva as configurações feitas no wizard na SX1

/*/
Static Function PutSX1(cID, cValue, lIsCombo)
Local aArea      := GetArea()

DbSelectArea("SX1")
DbSetOrder(1)
If DbSeek(cID)
	RecLock("SX1",.F.)
	If lIsCombo
		SX1->X1_PRESEL := Val(cValue)
	Else
		SX1->X1_CNT01 := cValue
	EndIf
	MsUnlock()
EndIf

RestArea(aArea)
Return

/*/{Protheus.doc} PutSX1
	
@author guilerme.spadaccia
@since 14/02/2014
@version 1.0

@param ${cID, Caracter}, ${cValue, Caracter}, ${lIsCombo, Lógico}
			-cID: ID do campo
			-cValue: Valor que será salvo
			-lIsCombo: Se é combobox

@description
	Salva as configurações feitas no wizard na SX1

/*/
Static Function IsX1Combo(cID, Self)
Local lRet       := .T.

If aScan(Self:aPages[1][3][2],{|aArray| aArray[1] == "COMBOBOX" .And. aArray[3] == cID}) > 0
	lRet := .T.
EndIf

Return lRet

/* 
*************************************************************
********** EXEMPLO DE USO DO WIZARD - NÃO APAGAR ************
*************************************************************
Function WizardTest()
Local lForce    := .T.

Local oIntro    := WIZARDINTRO():New(lForce)
Local oInicio   := WIZARDINICIAL():New(lForce)
Local oFilial   := WIZARDFILIAL():New(lForce)
Local oCadastro := WIZARDCADASTRO():New(lForce)
Local oCompras  := WIZARDCOMPRAS():New(lForce)

oWizard := SmWizard():New()
oWizard:AddMetaDado(oIntro)
oWizard:AddMetaDado(oInicio)
oWizard:AddMetaDado(oFilial)
oWizard:AddMetaDado(oCadastro)
oWizard:AddMetaDado(oCompras)

oWizard:SetRelation(@oInicio, @oFilial, {"WIZARDFILIAL","WIZARDFILIAL"})//faz o relacionamento para sabe qual metadado o usuário selecionou
oWizard:SetRelation(@oInicio, @oCadastro, {"WIZARDCADASTRO","WIZARDCADASTRO"})//faz o relacionamento para sabe qual metadado o usuário selecionou
oWizard:SetRelation(@oInicio, @oCompras, {"WIZARDCOMPRAS","WIZARDCOMPRAS"})//faz o relacionamento para sabe qual metadado o usuário selecionou
oWizard:SetRelation(@oFilial, @oFilial, {"XX2_EST","MV_ESTADO"})

oWizard:Execute()

Return
*/