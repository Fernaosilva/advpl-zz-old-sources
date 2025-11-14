#include "SM4M120.ch"
#include "SDIC.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
/*/
Autor Bruno
Programa de manutenção de tabela de preço
*/
Function SM4M120MVC()
Local oBrowse
Local aLegenda   := {}
Local i

oBrowse=FWMBrowse():New()
oBrowse:setAlias('DA0')
oBrowse:setDescription("Cadastro de tabela de preço")
aLegenda := M4M120Lege()


For i := 1 To Len(aLegenda)
	oBrowse:AddLegend( aLegenda[i][1], aLegenda[i][2]	, aLegenda[i][3]  )
Next

oBrowse:Activate()
Return

Static Function ModelDef()
Local oStruDA0 := FWFormStruct(1,'DA0')
Local oStruDA1 := FWFormStruct(1,'DA1')
Local oModel
oModel := MPFormModel():New('SM4M120MVC',/*prevalid*/, {|x| posvalid(x) }, { |oMdl| commit( oMdl ) })
oModel:AddFields('DA0MASTER',/*cOwner*/,oStruDA0)
oModel:AddGrid('DA1DETAIL', 'DA0MASTER', oStruDA1, /*pré*/, {|x| lok(x)})

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "DA1DETAIL", { { "DA1_FILIAL", "xFilial( 'DA1' )" }, { "DA1_CODTAB", "DA0_CODTAB" } }, DA1->( IndexKey( 1 ) ) )

// Liga o controle de nao repeticao de linha
oModel:GetModel( "DA1DETAIL" ):SetUniqueLine( {"DA1_ITEM"} )

oModel:SetDescription('Tabela de preço')
Return oModel


Static Function ViewDef()
Local oModel := FWLoadModel("SM4M120MVC")
Local oStruDA0 := FWFormStruct(2,"DA0")
Local oStruDA1 := FWFormStruct(2,"DA1")
Local oView
oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_DA0',oStruDA0,'DA0MASTER')
oView:AddGrid('VIEW_DA1',oStruDA1,'DA1DETAIL')
oView:AddIncrementField("VIEW_DA1","DA1_ITEM")

oView:CreateHorizontalBox('ESQUERDA',50)
oView:CreateHorizontalBox('DIREITA',50)
oView:SetOwnerView( 'VIEW_DA0', 'ESQUERDA' )
oView:SetOwnerView( 'VIEW_DA1', 'DIREITA' )
oView:SetCloseOnOk({|| .T.})
Return oView 

Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.SM4M120MVC' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.SM4M120MVC' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.SM4M120MVC' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.SM4M120MVC' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir'   ACTION 'VIEWDEF.SM4M120MVC' OPERATION 8 ACCESS 0
Return aRotina

Static Function posvalid(oMdl)

Local nOpcx      := oMdl:GetOperation()
Local lRet       := .T.

If nOpcx == MODEL_OPERATION_DELETE
	lRet := M4M120Del(oMdl:GetValue("DA0MASTER", "DA0_CODTAB"))
EndIf
	
Return lRet 

Static Function commit(oMdl)
Local nOpcx    := oMdl:GetOperation()
Local lRet := .T.

If lRet := FWFormCommit(oMdl)
	Sm010Integra("DA0", {DA0->(RecNo())}, .T.)

	If nOpcx == MODEL_OPERATION_INSERT
		If __lSX8
			ConfirmSx8()
		Else
			RollBackSx8()
		EndIf
	EndIf
ElseIf nOpcx == MODEL_OPERATION_INSERT
	RollBackSx8()
EndIf

Return lRet


/*/{Protheus.doc} M4M120Lege
	Função utilizada para legenda da FWmBrowse


@since 05/02/2014
@version 1.0
/*/
Function M4M120Lege(cAlias, nReg, nOpc, nTipo)
Local aRet       := {}

aAdd(aRet,{"(Dtos(DA0_DATATE) >= Dtos(dDataBase) .Or. Empty(Dtos(DA0_DATATE))) .And. DA0_ATIVO =='1'", "BR_VERDE"   , STR0017})//"ativo"
aAdd(aRet,{"(Dtos(DA0_DATATE) < Dtos(dDataBase) .And. !Empty(Dtos(DA0_DATATE))) .Or. DA0_ATIVO =='2'", "BR_VERMELHO", STR0016})//"inativo"

aRet := smsubtitle(aRet,aRet,nTipo)

Return aRet

Static Function LOk(oDA1)

Local aArea     := GetArea()
Local lRetorno  := .T.
Local aHeader   := oDA1:aHeader
Local aCols     := oDA1:aCols
Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_CODPRO"})
Local nPosGrupo := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_GRUPO"})
Local nPosFaixa := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_QTDLOT"})
Local nPosPrcVen:= aScan(aHeader,{|x| AllTrim(x[2])=="DA1_PRCVEN"})
Local nPosTab   := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_CODTAB"})
Local nPosUF    := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_ESTADO"})
Local nPosTpOpe := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_TPOPER"})
Local nPosDtVig := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_DATVIG"})
Local nPosRefGr := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_REFGRD"})
Local nPosReg   := aScan(aHeader,{|x| AllTrim(x[2])=="DA1_REGIAO"})
Local nUsado    := Len(aHeader)
Local nX        := 0
Local n         := oDA1:GetLine()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os campos obrigatorios                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !aCols[n][nUsado+1]
	Do Case
	Case nPosFaixa == 0 .Or. nPosPrcVen == 0
		lRetorno := .F.
		Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO")+","+RetTitle("DA1_QTDLOT")+","+RetTitle("DA1_PRCVEN"),4)
	Case nPosUF > 0 .And. nPosReg > 0
		If !Empty(aCols[n][nPosUF]) .And. !Empty(aCols[n][nPosReg])
			lRetorno := .F.
			Help(" ",1,"VALID","Deve ser informado Estado ou Região!",RetTitle("DA1_CODPRO")+","+RetTitle("DA1_QTDLOT")+","+RetTitle("DA1_PRCVEN"),4)		
		EndIf
	Case (nPosProd > 0 .And. Empty(aCols[n][nPosProd]))
		If nPosRefGr >0 
			If Empty(aCols[n][nPosRefGr]) 
				If nPosGrupo == 0
					lRetorno := .F.
					Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO"),4)
				ElseIf Empty(aCols[n][nPosGrupo])
					lRetorno := .F.
					Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO")+","+RetTitle("DA1_GRUPO"),4)
				EndIf
			Endif
		Else
			If nPosGrupo == 0
				lRetorno := .F.
				Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO"),4)
			ElseIf Empty(aCols[n][nPosGrupo])
				lRetorno := .F.
				Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODPRO")+","+RetTitle("DA1_GRUPO"),4)
			EndIf
	Endif
	Case Empty(aCols[n][nPosFaixa])
		lRetorno := .F.
		Help(" ",1,"OBRIGAT",,RetTitle("DA1_QTDLOT"),4)
	Case nPosTab > 0
		If Empty(aCols[n][nPosTab])
			lRetorno := .F.
			Help(" ",1,"OBRIGAT",,RetTitle("DA1_CODTAB"),4)
		Endif
	EndCase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se nao ha valores duplicados                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		For nX := 1 To Len(aCols)
			If nX <> N .And. !aCols[nX][nUsado+1]		
				If (nPosProd == 0 .Or. (aCols[nX][nPosProd] == aCols[N][nPosProd] .And. !Empty(aCols[N][nPosProd]))) .And.;
						aCols[nX][nPosFaixa] == aCols[N][nPosFaixa] .And.;
						IIf(nPosUf<>0,aCols[nX][nPosUf] == aCols[N][nPosUf],.F.)
					//
					lRetorno := .F.
					Help(2, "JAGRAVADO", "Já existe um registro que atende o critério especificado", "É preciso que o código de produto, estado ou faixa de preço difira dos registros já existentes")
				EndIf
			EndIf
		Next nX
	EndIf
EndIf

RestArea(aArea)
Return(lRetorno)