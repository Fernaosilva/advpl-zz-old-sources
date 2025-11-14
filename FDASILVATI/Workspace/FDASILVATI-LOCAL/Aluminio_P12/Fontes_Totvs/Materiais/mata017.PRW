#Include "Mata017.ch"
#Include "Protheus.ch"
#Include "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MATA017()
Cadastro das informacoes adicionais da Apuracao
@author Flavio Luiz Vicco
@since 29/01/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function Mata017()
Local oBrowse := Nil

Private aRotina   := MenuDef()
Private cCadastro := OemToAnsi(STR0001) //"Inf. Adic.da Apuracao"
Private cKeyCDV   := ""

AjustaHlp()

dbSelectArea("CDV")
CDV->(dbSetOrder(1)) //CDV_FILIAL+CDV_PERIOD+CDV_CODAJU+CDV_LIVRO+CDV_DOC+CDV_SERIE+CDV_CLIFOR+CDV_LOJA

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("CDV")
oBrowse:SetMenuDef("MATA017")
oBrowse:SetDescription(cCadastro) //"Inf. Adic.da Apuracao"
oBrowse:Activate()

Return()

//-------------------------------------
/*/{Protheus.doc} MenuDef do Browser
@author  	Flavio Luiz Vicco
@version 	P11
@build		7.00.121227P
@since		29/01/2015
@return 	aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE STR0002 ACTION "PesqBrw"         OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.MATA017" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.MATA017" OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.MATA017" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.MATA017" OPERATION 5 ACCESS 0 //"Excluir"
Return (aRotina)

//-------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo de Dados
@author  	Flavio Luiz Vicco
@version 	P11
@build		7.00.121227P
@since		29/01/2015
@return 	oModel Objeto do Modelo
/*/
//-------------------------------------
Static Function ModelDef()
Local oModel   := Nil
Local oStruCDV := FWFormStruct( 1, "CDV" )

cKeyCDV := AllTrim(oStruCDV:aIndex[1][3]) //Retorna indice prim.

oModel:= MpFormModel():New("MATA017", /*Pre-Validacao*/, {|oModel|A017TudOk(oModel)}/*Pos-Validacao*/, /*Commit*/, /*Cancel*/)
oModel:SetDescription(STR0001) //"Inf. Adic.da Apuracao"

oModel:AddFields("CDVMASTER",/*cOwner*/,oStruCDV, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:SetPrimaryKey( { "CDV_FILIAL", "CDV_PERIOD", "CDV_CODAJU", "CDV_LIVRO", "CDV_DOC", "CDV_SERIE", "CDV_CLIFOR", "CDV_LOJA" } )

Return(oModel)

//-------------------------------------
/*/{Protheus.doc}  ViewDef()
Definicao da View
@author  	Flavio Luiz Vicco
@version 	P11
@build		7.00.121227P
@since		29/01/2015
@return 	oView Objeto do View
/*/
//-------------------------------------
Static Function ViewDef()
Local oView    := Nil
Local oModel   := FwLoadModel("MATA017")
Local oStruCDV := FWFormStruct( 2, "CDV" )

oView:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField( "VIEW_CDV", oStruCDV, "CDVMASTER")

Return(oView)

//-------------------------------------
/*/{Protheus.doc}  A017TudOk(oModel)
Validacao se ja existe Ajuste Informado para esse periodo
@author  	Flavio Luiz Vicco
@version 	P11
@build		7.00.121227P
@since		29/01/2015
@return 	lRet 
/*/
//-------------------------------------
Function A017TudOk(oModel)
Local lRet      := .T.
Local lNewKey   := .F.
Local cMvEstado := SuperGetMV("MV_ESTADO")
Local cPeriod   := oModel:GetValue("CDVMASTER","CDV_PERIOD")
Local cCodAju   := oModel:GetValue("CDVMASTER","CDV_CODAJU")
Local cDoc      := oModel:GetValue("CDVMASTER","CDV_DOC"   )
Local cSerie    := oModel:GetValue("CDVMASTER","CDV_SERIE" )
Local cCliFor   := oModel:GetValue("CDVMASTER","CDV_CLIFOR")
Local cLoja     := oModel:GetValue("CDVMASTER","CDV_LOJA"  )
Local cLivro    := oModel:GetValue("CDVMASTER","CDV_LIVRO" )

If Inclui
	lNewKey := (cKeyCDV=="CDV_FILIAL+CDV_PERIOD+CDV_CODAJU+CDV_LIVRO+CDV_DOC+CDV_SERIE+CDV_CLIFOR+CDV_LOJA")
	If	CDV->(dbSeek(xFilial("CDV")+cPeriod+cCodAju+IIf(lNewKey,cLivro,"")) .And. !cMvEstado$"MT") .Or. ;
		(cMvEstado$"MT" .And. CDV->(dbSeek(xFilial("CDV")+cPeriod+cCodAju+IIf(lNewKey,cLivro,"")+cDoc+cSerie+cCliFor+cLoja)))
		Help(" ", 1, "JAGRAVADO") //Registro ja gravado.
		lRet := .F.
	EndIf
	If	lRet .And. Substr(cCodAju,1,2) <> Alltrim(cMvEstado)
		lRet := .F.
		Help(" ", 1, "A017ESTAD") //O codigo de apuracao selecionado nao refera a UF informada.
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaHlp บAutor  ณLuana Ferrari       บ Data ณ 07/10/10    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ajusta help da rotina                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaHlp()
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//ฺฤฤฤฤฤฤฤฤฟ
//ณProblemaณ
//ภฤฤฤฤฤฤฤฤู
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

Aadd(aHelpPor,"O c๓digo de apura็ใo selecionado nใo " )
Aadd(aHelpPor,"refere a UF informada")
aHelpSpa:= aHelpEng:= aHelpPor
PutHelp("PA017ESTAD",aHelpPor,aHelpEng,aHelpSpa,.T.)

//ฺฤฤฤฤฤฤฤฟ
//ณSolucaoณ
//ภฤฤฤฤฤฤฤู
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd(aHelpPor,"Verifique a UF" )
aHelpSpa:= aHelpEng:= aHelpPor
PutHelp("SA017ESTAD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ PerValido  ณ Autor ณ Henrique Fabiano  ณ Data ณ 29.10.2014 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri??o ณ Valida o perํodo no formato AAAAMM                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function PerValido(cAnoMes)
Local cAno := ""
Local cMes := ""
Local lRet := .T.

Default cAnoMes := ""

If !Empty(cAnoMes)
	cAno := Subs(cAnoMes,1,4)
	cMes := Subs(cAnoMes,5,2)
	If	(Len(AllTrim(cMes)) < 2 .Or. !(cMes >= "01"   .And. cMes <= "12"  )) .Or. ;
		(Len(AllTrim(cAno)) < 4 .Or. !(cAno >= "1900" .And. cAno <= "3000"))
		Help(,,"PERIODO",,"Por favor, informe um perํodo valido!",1,0)
		lRet := .F.
	EndIf
EndIf

Return(lRet)
