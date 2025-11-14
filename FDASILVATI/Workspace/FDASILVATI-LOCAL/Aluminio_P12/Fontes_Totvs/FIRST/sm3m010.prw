#INCLUDE "sm3m010.ch"
#INCLUDE "PROTHEUS.CH"
#Include "FWMVCDEF.CH"
#Include "ISAMQry.ch"

/*/{Protheus.doc} SM3M010
Função para a chamada da rotina Tipo de movimentações
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
Function SM3M010()
Local aRotina    := MenuDef()
PRIVATE oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SF5")
oBrowse:SetaRotina(aRotina)
oBrowse:SetDescription(STR0001) // "Tipo de Movimentação" 
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()
					
Return

/*/{Protheus.doc} MenuDef
Definição da Manutenção da Tipo de Movimentações
@return Retorna o vetor da manutenção da Rotina
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
Static Function MenuDef()
Local aRet       := {}

ADD OPTION aRet TITLE STR0010	ACTION "AxPesqui"		 OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0005	ACTION 'VIEWDEF.SM3M010' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0006  	ACTION 'VIEWDEF.SM3M010' OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0007  	ACTION 'VIEWDEF.SM3M010' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0008  	ACTION 'M3M010Exc' 		 OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0011  	ACTION 'AxPrint' 		 OPERATION 5  ACCESS 0 //"Imprimir"

Return aRet

/*/{Protheus.doc} ModelDef
Definição do modelo MVC da Tipo de Movimentações
@return Retorna o objeto modelo do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
Static Function ModelDef()
Local oStruSF5  := FWFormStruct( 1, "SF5", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM3M010", /*{ |oMdl| M4M010Pre( oMdl ) }*/, /*{ |oMdl| M2A280Pos( oMdl ) }*/, /*{ |oMdl| M4M010Grv( oMdl ) }*/, /*{ |oMdl| M4M010Canc( oMdl ) } */)
// Campos do cabeçalho
oModel:AddFields( "SF5MASTER", /*cOwner*/, oStruSF5, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0001) // "Tipo de Movimentação"

oModel:SetVldActivate({|| preactivate(oModel) } ) 

Return oModel

/*/{Protheus.doc} ViewDef
Definição da view MVC da Tipo de Movimentações
@return Retorna o objeto view do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
Static Function ViewDef()
Local oModel     := FWLoadModel( "SM3M010" )
Local oStruSF5   := FWFormStruct( 2, "SF5" )
Local oView  

// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAPA", oStruSF5, "SF5MASTER" )
// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

/*/{Protheus.doc} M3M010Exc
Exclusão de Tipo de Movimentações

@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
Function M3M010Exc()
Local oModel     := FwLoadModel("SM3M010")
Local lOk        := .T.
Local aReg       := GetReg()

oModel:SetOperation(5)
oModel:Activate()

If !Empty(aReg)
	lOk := .F.
	Help(2,"EXCLUSÃO",STR0009,"") //  "A exclusão não será possível, pois existem registros de Movimentos Internos relacionado a este Tipo de Movimentação."
EndIf

If lOk
	FWExecView("EXCLUIR","SM3M010", MODEL_OPERATION_DELETE, , , , , , , , , oModel)
EndIf

Return


/*/{Protheus.doc} GetReg
Retorna todos os registros de acordo com o Tipo de Movimentação
@return aRet - Retorna os registros
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
Static Function GetReg()
Local nCount     := 0
Local cWhere     := "D3_FILIAL == ?xFilial('SD3')?"
Local aRet

cWhere += " .And. D3_CODTM == '" + SF5->F5_CODTM + "'"

aRet := XSELECT #(Recno()) ;
		FROM (TAB SD3 WHERE &cWhere) ;
		COUNT TO nCount

If nCount == 0
	aRet := {}
EndIf

Return aRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M3M010Cod ³ Autor ³ Marcelo Pimentel      ³ Data ³05/02/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o tipo esta' condizente com o codigo :         ³±±
±±³          ³ <= 500 deve ser entrada    > 500 deve ser saida            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3M010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3M010Cod(cVar)
Local lRet	:=.T.

If cVar$"499/999"
	Help(2,"MA230RESER",STR0004) //"O código 499 e o 999 são de uso exclusivo interno do sistema. Eles representam respectivamente uma Entrada e uma Saída Padrão."
	lRet:=.F.
EndIf
If lRet
	If (cVar <= "500" .And. M->F5_TIPO=="2") .Or. (cVar > "500" .And. M->F5_TIPO$"31")
		Help(2,"F5_TIPO",STR0003,"") //"Tipo de Movimentacao, este tipo podera  ser : 1-Producao - Codigos < ou = 500           2-Requisicao - Codigos > que 500        3-Devolucao - Codigos < ou = 500"
		lRet:=.F.
	EndIf
EndIf
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkSF5    ³ Autor ³ Reynaldo Miyashita    ³ Data ³05/07/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega os tipos de movimentacao padrao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkSF5() //Substituido pelo SmSF5Template
/*
Local lHasProd := SmHasModule("PRODUCTION")
Local nX := 0
Local aTM := {}
Local aArea := GetArea()
Local aProduc := { "010", "030", "520" }

aAdd( aTM ,{"010" ,"1" ,"APONTAMENTO PRODUCAO" ,"1"} )
aAdd( aTM ,{"020" ,"3" ,"DEVOLUCAO CONSUMO" ,"2"} )
aAdd( aTM ,{"030" ,"3" ,"DEVOLUCAO PRODUCAO" ,"1"} )
aAdd( aTM ,{"510" ,"2" ,"CONSUMO PROPRIO" ,"2"} )
aAdd( aTM ,{"520" ,"2" ,"CONSUMO PRODUCAO" ,"1"} )

dbselectarea("SF5")
For nX := 1 to len(aTM)
	If !dbSeek(xFilial("SF5")+aTM[nX][1])
		//Se tiver o módulo de produção ou os tipos não forem produção
		If lHasProd .Or. aScan(aProduc, aTM[nX, 1]) == 0
			RecLock("SF5",.T.)
			SF5->F5_FILIAL := xFilial("SF5")
			SF5->F5_CODTM 	:= aTM[nX][1]
			SF5->F5_TIPO	:= aTM[nX][2]
			SF5->F5_DESCRI 	:= aTM[nX][3]
			SF5->F5_ATUEMP	:= aTM[nX][4]
			MsUnlock()
		Endif
	ElseIf !lHasProd .And. aScan(aProduc, aTM[nX, 1]) > 0
		//Se não tiver o módulo de produção mas encontrou tipos de produção, é preciso excluir para o usuário não poder escolher mais
		RecLock("SF5",.T.)
		SF5->(dbDelete())
		MsUnlock()
	EndIf
Next nX

FWFreeObj(aProduc)
FWFreeObj(aTM)

restarea(aArea)
*/
Return( .T. )

Static Function preactivate(oModel)
Local lOk        := .T.
Local aReg


If oModel:GetOperation() == MODEL_OPERATION_DELETE
	aReg := GetReg()
	
	If !Empty(aReg)
		lOk := .F.
		Help(2,"EXCLUSÃO",STR0009,"") //  "A exclusão não será possível, pois existem registros de Movimentos Internos relacionado a este Tipo de Movimentação."
	EndIf
	
	FWFreeObj(aReg)
EndIf

Return lOk

/*/{Protheus.doc} SmVldSF5
Validação da SF5

@return boolean, se o campo é válido

@author thiago.santos
@since 19/10/2016
@version 1.0 
/*/
Function SmVldSF5()
Local lRet := .T.
Local oModel := FWModelActive()
Local nOper
Local oSF5
Local cValor
Local cField := ReadVar()

//As validações abaixo só valem para o MVC
If ValType(oModel) == "O" .and. oModel:GetId() == "SM3M010"
	oSF5   := oModel:GetModel("SF5MASTER")
	nOper  := oModel:GetOperation()
	If cField == "M->F5_TIPO"
		If nOper == MODEL_OPERATION_INSERT
			If Empty(M->F5_CODTM) .Or. ((M->F5_TIPO == "2") == (M->F5_CODTM <= "500"))
				cValor := SmNextF4Cod(IIF(M->F5_TIPO == "2", "2", "1"), "SF5", "F5_CODTM")
				If lRet := !Empty(cValor)
					oSF5:LoadValue("F5_CODTM", cValor)
				EndIf
			EndIf
		EndIf
	EndIf
ElseIf ValType(oModel) == "O" .And. oModel:GetId() == "MVCVisual"
	lRet := M3M010Cod(M->F5_CODTM)
EndIf

Return lRet