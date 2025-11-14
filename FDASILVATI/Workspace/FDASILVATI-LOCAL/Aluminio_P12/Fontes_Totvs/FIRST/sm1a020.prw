#INCLUDE "sm1a020.ch"
#INCLUDE "PROTHEUS.CH"
#Include 'FWMVCDef.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} SM1A020
Cadastro de Banco\Convênio Banco Empresa\Parâmetro Banco

@author Guilherme Spadaccia

@since 12/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM1A020()

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( "Cadastro de Bancos" )
oBrowse:SetAlias("SA6")
oBrowse:SetLocate()
oBrowse:SetMenuDef("SM1A020")
oBrowse:Activate()

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Guilherme Spadaccia

@since 12/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := ModelDef()
Local oStr1      := FWFormStruct(2, 'SA6')
Local oStr2      := FWFormStruct(2, 'SE4')
Local oStr3      := FWFormStruct(2, 'SEG')

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('FORM1' , oStr1,'SA6MASTER' )
oView:AddGrid('FORM5' , oStr2,'SE4DETAIL')
oView:AddGrid('FORM9' , oStr3,'SEGDETAIL')   

oView:CreateHorizontalBox( 'BOXFORM1', 50)
oView:CreateHorizontalBox( 'BOX3', 50)

oView:CreateFolder( 'FOLDER4', 'BOX3')
oView:AddSheet('FOLDER4','SHEET6','Convênio Banco Empresa')
oView:AddSheet('FOLDER4','SHEET5','Parâmetros Banco')

oStr2:RemoveField( 'E4_CONTA' )
oStr2:RemoveField( 'E4_AGENCIA' )
oStr2:RemoveField( 'E4_BANCO' )

oStr3:RemoveField( 'EG_CONTA' )
oStr3:RemoveField( 'EG_AGENCIA' )
oStr3:RemoveField( 'EG_CODIGO' )

oView:CreateHorizontalBox( 'BOXFORM7', 100, /*owner*/, /*lUsePixel*/, 'FOLDER4', 'SHEET5')
oView:CreateHorizontalBox( 'BOXFORM5', 100, /*owner*/, /*lUsePixel*/, 'FOLDER4', 'SHEET6')

oView:SetOwnerView('FORM9','BOXFORM7')
oView:SetOwnerView('FORM5','BOXFORM5')
oView:SetOwnerView('FORM1','BOXFORM1')

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

oView:SetCloseOnOk({|| .T.})

Return oView
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author Guilherme Spadaccia

@since 12/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SA6')
Local oStr2:= FWFormStruct(1,'SE4')
Local oStr3:= FWFormStruct(1,'SEG')

oStr2:SetProperty("E4_BANCO",MODEL_FIELD_OBRIGAT, .F.)
oStr2:SetProperty("E4_AGENCIA",MODEL_FIELD_OBRIGAT, .F.)
oStr2:SetProperty("E4_CONTA",MODEL_FIELD_OBRIGAT, .F.)

oStr3:SetProperty("EG_CODIGO",MODEL_FIELD_OBRIGAT, .F.)
oStr3:SetProperty("EG_AGENCIA",MODEL_FIELD_OBRIGAT, .F.)
oStr3:SetProperty("EG_CONTA",MODEL_FIELD_OBRIGAT, .F.)

oModel := MPFormModel():New('SM1A020',/*PRE-VALID*/,{ |oMdl| M1A020Pos(oMdl) }/*POS-VALID*/,{ |oMdl| M1A020Int(oMdl) })
oModel:SetDescription('Cadastro de Banco')
oModel:addFields('SA6MASTER',,oStr1)

oModel:addGrid('SE4DETAIL','SA6MASTER',oStr2)
oModel:SetRelation('SE4DETAIL',{{'E4_FILIAL','xFilial("SE4")'},{'E4_BANCO','A6_BANCO'},{'E4_AGENCIA','A6_AGENCIA'},{'E4_CONTA','A6_CONTA'}},SE4->(IndexKey(1)))
oModel:GetModel( 'SE4DETAIL' ):SetOptional( .T. )
oModel:GetModel( 'SE4DETAIL' ):SetUniqueLine({ "E4_CONTRA" })

oModel:addGrid('SEGDETAIL','SA6MASTER',oStr3)
oModel:SetRelation('SEGDETAIL',{{'EG_FILIAL','xFilial("SEG")'},{'EG_CODIGO','A6_BANCO'},{'EG_AGENCIA','A6_AGENCIA'},{'EG_CONTA','A6_CONTA'}},SEG->(IndexKey(1)))
oModel:GetModel( 'SEGDETAIL' ):SetOptional( .T. )
oModel:GetModel( 'SEGDETAIL' ):SetUniqueLine({ "EG_SUBCTA" })

oModel:getModel('SA6MASTER'):SetDescription('Cadastro de Banco')
oModel:getModel('SE4DETAIL'):SetDescription('Convenio Banco Empresa')
oModel:getModel('SEGDETAIL'):SetDescription('Parâmetros Banco')

// Valida a ativação do Model.
oModel:SetVldActivate({|oModel| M4M010VAct(oModel)})

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} MenulDef
Estrutura do menu

@author Guilherme Spadaccia

@since 12/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE STR0005 	ACTION 'AxPesqui'        OPERATION 1                       ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.SM1A020' OPERATION MODEL_OPERATION_VIEW    ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0007 	ACTION 'VIEWDEF.SM1A020' OPERATION MODEL_OPERATION_INSERT  ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0008 	ACTION 'VIEWDEF.SM1A020' OPERATION MODEL_OPERATION_UPDATE  ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0009 	ACTION 'VIEWDEF.SM1A020' OPERATION MODEL_OPERATION_DELETE  ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0010 	ACTION 'AxPrint'         OPERATION 7                       ACCESS 0 //"Imprimir"

Return aRotina

/*/{Protheus.doc} M1A020Pos
Valida no ValidPos

@author Bruno Akyo Kubagawa

@since 17/03/2014
@version 1.0
/*/
Static Function M1A020Pos(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local cNumBco    := ""
Local cAge       := oModel:GetValue("SA6MASTER","A6_AGENCIA")
Local cCta       := oModel:GetValue("SA6MASTER","A6_CONTA")
Local cLocImp    := ""
Local cCart      := ""
Local cEspec     := ""
Local cBaixa     := ""
Local cProst     := ""
Local cAgX
Local cCtX

If AllTrim(oModel:GetValue("SA6MASTER","A6_PADRAO")) $ "23" .And. Empty(oModel:GetValue("SA6MASTER","A6_LAYOUT"))
	Help(2,"Arquivo de Layout",STR0015,STR0016) // "Defina um layout do boleto para o banco padrão do sistema.","Preencha o campo Arquivo de Layout do boleto")
	lRet := .F.	
EndIf

If lRet .and. nOper == MODEL_OPERATION_INSERT
	cAgX := Replicate("X", TamSX3("A6_AGENCIA")[1])
	cCtX := Replicate("X", TamSX3("A6_CONTA")[1])
	If Empty(cAge)
		cAge := cAgX
		oModel:SetValue("SA6MASTER","A6_AGENCIA", cAge)
	EndIf
	If Empty(cCta)
		cCta := cCtX
		oModel:SetValue("SA6MASTER","A6_CONTA", cCta)
	EndIf
	If (cAge == cAgX .or. cCta == cCtX) .And. !SmMVCYesNo(oModel, "Contas bancárias cadastradas sem número de agência ou conta não poderão " ;
				+"ser usados para CNAB. Estes campos não podem ser alterados posteriormente!" ;
				+" Tem certeza que deseja continua?")
		Help(2,"BANCO","Agência ou conta em branco", "Informe agência e conta caso planeje usar este registro para CNAB") // "Defina um layout do boleto para o banco padrão do sistema.","Preencha o campo Arquivo de Layout do boleto")
		lRet := .F.
	EndIf
	If lRet
		lRet := ExistChav("SA6",M->A6_BANCO+M->A6_AGENCIA+M->A6_CONTA)
	EndIf
EndIf

If lRet .And. AllTrim(oModel:GetValue("SA6MASTER","A6_PADRAO")) $ "23"
	cNumBco    := oModel:GetValue("SA6MASTER","A6_PADRAO")
	cLocImp    := oModel:GetValue("SA6MASTER","A6_LOCIMP")
	cCart      := oModel:GetValue("SA6MASTER","A6_CART")
	cEspec     := oModel:GetValue("SA6MASTER","A6_ESPEC")
	cBaixa     := oModel:GetValue("SA6MASTER","A6_BAIXA")
	cProst     := oModel:GetValue("SA6MASTER","A6_PROST")
	lRet := M1M010VCNAB("SM1A020",.T.,cNumBco,cLocImp,cCart,cEspec,cBaixa,cProst)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M010VAct
Valida a ativação da Model
@author Janaina de Jesus
@since 01/09/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4M010VAct(oModel)
Local lRet := .T.
Local nOperation := oModel:GetOperation()

If lRet .And. nOperation == MODEL_OPERATION_DELETE
	lRet:= M1A020Exc()
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M1A020Exc
Valida se a exclusão pode ser efetuada

@author Guilherme Spadaccia

@since 12/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M1A020Exc()
Local nSA6Rec	:= 0
Local nRecAtu	:= 0
Local cCxCod 	:= SA6->A6_BANCO
Local cCx1		:= "" 
Local cFilCod   := ""
Local lRet      := .T.

lRet := SmCanDel(.T.,{	{"SE5",2,.T.},;
						{"SE1",1,.F.,{|| SE1->(E1_FILIAL+E1_BANCO+E1_AGENCIA+E1_CONTA) == xFilial("SE1")+SA6->(A6_BANCO+A6_AGENCIA+A6_CONTA) }},;
						{"SEP",1,.F.,{|| SEP->(EP_FILIAL+EP_BANCO+EP_AGENCIA+EP_CONTA) == xFilial("SEP")+SA6->(A6_BANCO+A6_AGENCIA+A6_CONTA) }},;
						{"SE2",1,.F.,{|| SE2->(E2_FILIAL+E2_BANCO+E2_AGENCIA+E2_CONTA) == xFilial("SE2")+SA6->(A6_BANCO+A6_AGENCIA+A6_CONTA) }}},;
						SA6->(A6_BANCO+A6_AGENCIA+A6_CONTA), "SA6")

Return lRet

/*/{Protheus.doc} A020VldCpo
	Função para validar os campos do banco

@author Bruno Akyo Kubagawa
@since 21/02/2014

/*/
Function A020VldCpo()
Local lRet      := .T.
Local cCpo      := ReadVar()
Local aBanco    := {}
Local cChave    := SA6->(IndexKey())
Local aArea     := SA6->(GetArea())
Local cArquivo  := ""
Local nX        := 0

Do Case
	Case "A6_PADRAO"$cCpo
		aBanco    := BoletoGBco(M->A6_FILORIG,.T.)
		If M->A6_PADRAO $ "23"
			For nX := 1 to Len(aBanco)
				SA6->(DbGoTo(aBanco[1,1]))
				If SA6->A6_PADRAO == "2" .And. !SA6->(&(cChave)) == M->(&(cChave))
					Help(2,"Banco Padrao","Ja existe um banco padrão para o sistema nesta filial.",)
					lRet := .F.
					Exit
				ElseIf SA6->A6_PADRAO == "3" .And. M->A6_PADRAO != "2" .And. !SA6->(&(cChave)) == M->(&(cChave))
					Help(2,"Banco Padrao","Ja existe um banco padrão para o sistema nesta empresa.",)
					lRet := .F.
					Exit
				EndIf
			Next nX
		EndIf

	Case "A6_LAYOUT"$cCpo
		If !Empty(cArquivo := BoletoXML(M->A6_LAYOUT))
			If !HtmlFile(cArquivo)
				Help(2,"Arquivo de Layout","Arquivo não encontrado.",) 
				lRet := .F.
			EndIf
		EndIf

EndCase

RestArea(aArea)

Return lRet

/*/{Protheus.doc} A020VldPad

Função para validar banco padrão no Sistema

@author Paulo Barbosa
@since 11/04/2016

/*/
Function A020VldPad()
Local lRet      := .T.
Local aBanco    := {}
Local cChave    := SA6->(IndexKey())
Local aArea     := SA6->(GetArea())
Local nX        := 0


aBanco    := BoletoGBco(M->A6_FILORIG,.T.)
If M->A6_PADRAO $ "23"
	For nX := 1 to Len(aBanco)
		SA6->(DbGoTo(aBanco[1,1]))
		If SA6->A6_PADRAO == "2" .And. !SA6->(&(cChave)) == M->(&(cChave)) .And. M->A6_PADRAO != "3"
			SmHelp(2,"Banco Padrao","Ja existe um banco padrão para o sistema nesta filial.",)
			lRet := .F.
			Exit
		ElseIf SA6->A6_PADRAO == "3" .And. M->A6_PADRAO != "2" .And. !SA6->(&(cChave)) == M->(&(cChave))
			SmHelp(2,"Banco Padrao","Ja existe um banco padrão para o sistema nesta empresa.",)
			lRet := .F.
			Exit
		EndIf
	Next nX
EndIf

RestArea(aArea)
Return lRet

/*/{Protheus.doc} A020VldLay

Função para validar se existe arquivo de layout do banco salvo no servidor.

@author Paulo Barbosa
@since 11/04/2016

/*/
Function A020VldLay()
Local lRet      := .T.
Local aBanco    := {}
Local cArquivo  := ""


If !Empty(cArquivo := BoletoXML(M->A6_LAYOUT))
	If !HtmlFile(cArquivo)
		Help(2,"Arquivo de Layout","Arquivo não encontrado.",) 
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} LayPad
	Informa se o banco é Itau

@param cBanco, character, codigo do banco

@author paulo.barbosa
@since 23/04/2015
/*/
Function LayPad(cBanco)
Local lRet      := .F.

If cBanco == "341"
	lRet := .T.
EndIf

Return lRet

/*/{Protheus.doc} BancoPad
	Verifica se o banco selecionado é Itaú, e retorna .T. caso nenhum outro banco seja padrão.

@param cBanco, character, codigo do banco

@author paulo.barbosa
@since 23/04/2015
/*/
Function BancoPad(cBanco)
Local lRet      := .F.
Local aArea     := getArea("SA6")

If cBanco == "341"
	lRet := .T.
	DbSelectArea("SA6")
	DbGoTop()
	While SA6->( !EOF() )
		If SA6->A6_PADRAO == "2"
			lRet := .F.
			Exit
		EndIf
		DbSkip()
	EndDo
EndIf
	
RestArea(aArea)
Return lRet

/*/{Protheus.doc} M1A020Int
Operação antes do commit da rotina
@author Fabiana Cristina Pereira da Silva

@since 30/03/2015
@version 1.0
/*/
Static Function M1A020Int(oModel)
Local lCpoInteg := SA6->(FieldPos("A6_IPDV")) > 0 .AND. SA6->(FieldPos("A6_IPDVATV")) > 0 
Local lRet := .T.
Local nOpc	:= oModel:GetOperation()
Local lEnvia := .F. //enviar o registro



lEnvia := lCpoInteg .AND. ( nOpc == MODEL_OPERATION_UPDATE .OR. nOpc ==  MODEL_OPERATION_INSERT .OR. nOpc ==  MODEL_OPERATION_DELETE) .AND. ;
			AllTrim(oModel:GetValue("SA6MASTER","A6_IPDV")) == "1" .AND.  AllTrim(oModel:GetValue("SA6MASTER","A6_IPDVATV"))  == "1"

FwFormCommit(oModel)

If lEnvia 
	Sm010Integra("SA6", {SA6->(Recno())}, GetMV("MV_UMOVMAN"))
EndIf

Return lRet
//-------------------------------------------------------------------