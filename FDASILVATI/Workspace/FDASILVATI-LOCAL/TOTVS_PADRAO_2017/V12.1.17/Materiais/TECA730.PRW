#INCLUDE "Protheus.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TECA730.CH"

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECA730

Cadastro de Munições - TE2
@author Serviços
@since 28/08/13
@version P11 R9

/*/
//----------------------------------------------------------------------------------------------------------------------
Function TECA730()

Local oBrowse

Private aRotina	:= MenuDef() 
Private cCadastro	:=STR0001 // Cadastro de Munições

Aviso(STR0041,STR0035+CRLF+STR0036+CRLF+STR0037+CRLF+STR0038+CRLF+STR0039,{STR0040},2)  //Caro usuário, Informamos que a estrutura desta rotina será modificada.*/
//Para mais informações, por gentileza, entre em contato com a nossa equipe de Help Desk.*/
//Atenciosamente,Equipe de desenvolvimento Gestão de Serviços

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('TE2')
oBrowse:SetDescription(STR0001) // Cadastro de Munições
oBrowse:Activate()

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definição do MenuDef
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:aRotina
/*/
//--------------------------------------------------------------------------------------------------------------------
Static function MenuDef()
Local aRotina :={}

ADD OPTION aRotina TITLE STR0002 	ACTION 'PesqBrw' 				OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 	ACTION 'VIEWDEF.TECA730' 	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.TECA730' 	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005	ACTION 'VIEWDEF.TECA730' 	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.TECA730' 	OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0007	ACTION 'MSDOCUMENT'			OPERATION 7 ACCESS 0 //"Bco. Conhecimento"

Return(aRotina)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definição do Model 
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:oModel
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oModel
Local oStruTE2			:= FWFormStruct(1,'TE2')

Local bPosValidacao	:= {|oModel|At730Vld(oModel)}
Local bCommit			:= {|oModel|At730Commit(oModel)}

Local aAux				:= {}
Local aAux1			:= {}
Local aAux2			:= {}
Local aAux3			:= {}

aAux := FwStruTrigger("TE2_LOJA","TE2_NOME","At730DescFor(1),At730DescFor(2)",.F.,Nil,Nil,Nil)
oStruTE2:AddTrigger(aAux[1],aAux[2],aAux[3],aAux[4])

aAux1 := FwStruTrigger("TE2_CODPRO","TE2_DESPRO","At730DescPro()",.F.,Nil,Nil,Nil)
oStruTE2:AddTrigger(aAux1[1],aAux1[2],aAux1[3],aAux1[4])

aAux3 := FwStruTrigger("TE2_LOCAL","TE2_CLIDES","At730DscLoc()",.F.,Nil,Nil,Nil)
oStruTE2:AddTrigger(aAux3[1],aAux3[2],aAux3[3],aAux3[4])

oModel := MPFormModel():New('TECA730',/*bPreValidacao*/,bPosValidacao,bCommit,/*bCancel*/)
oModel:AddFields('TE2MASTER',/*cOwner*/,oStruTE2,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/,/*bFieldAbp*/)

oModel:SetPrimaryKey({"TE2_FILIAL","TE2_CODMUN"})

Return(oModel)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definição da View 
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:oView
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel   	:= FWLoadModel('TECA730')
Local oStruTE2 	:= FWFormStruct(2,'TE2')

oView:= FWFormView():New()
oView:SetModel(oModel)

oView:AddUserButton(STR0007, 'CLIPS',{|oView|MsDocument('TE2',TE2->(RECNO()),oModel:GetOperation() )}) //"Bco. Conhecimento"

oView:AddUserButton(STR0019, 'CLIPS',{|oView| At730Ocorr(FwFldGet("TE2_CODMUN"))}) //"Ocorrencias"

oView:AddUserButton(STR0020, 'CLIPS',{|oView| At730Manut(FwFldGet("TE2_CODMUN"))}) //"Manutenções"

oView:AddUserButton(STR0021, 'CLIPS',{|oView| At730Movim(FwFldGet("TE2_CODMUN"))}) //"Movimentações"

oView:AddUserButton(STR0022, 'CLIPS',{|oView| At730Aloc(FwFldGet("TE2_CODMUN"))}) //"Alocações"

oView:AddUserButton(STR0023, 'CLIPS',{|oView| At730Descarte(FwFldGet("TE2_CODMUN"))}) //"Descartes"

oView:AddUserButton(STR0030, 'CLIPS',{|oView| At730SAtual(FwFldGet("TE2_CODMUN"))}) //"Saldo"


oStruTE2:RemoveField("TE2_ORIGEM")

oView:AddField('VIEW_CAB',oStruTE2,'TE2MASTER')
oView:CreateHorizontalBox('SUPERIOR',100)
oView:SetOwnerView( 'VIEW_CAB','SUPERIOR' )

Return(oView)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Imp

Inclusão do Colete quando é adicionado uma nota Fiscal de Entrada
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Imp()
Local oModel
Local lRet 		:=.T.
Local aAreaSD1 	:= SD1->(GetArea())
Local aAreaSA2 	:= SA2->(GetArea())
Local nQuant		:= 0

DbSelectArea('SD1')
SD1->(DbSetOrder(2)) // A1_FILIAL+A1_COD+A1_LOJA
If SD1->(DbSeek(xFilial('SD1')+ SD1->D1_COD + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA)) // Filial: 01, Código: 000001, Loja: 02

	DbSelectArea('SA2')
	SA2->(DbSetOrder(1))
	SA2->(DbSeek(xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA))

	For nQuant:= 1 To SD1->D1_QUANT

		oModel:=FwloadModel('TECA730')
		oModel:SetOperation(3)
		oModel:Activate()
		
		
		oAux:= oModel:GetModel('TE2MASTER')
		lAux:= oModel:SetValue('TE2MASTER','TE2_DOC',SD1->D1_DOC)
		lAux:= oModel:SetValue('TE2MASTER','TE2_SERIE',SD1->D1_SERIE)
		
		//Atualiza campo _SDOC dos documentos fiscais, caso habilitado
		If SerieNFId("TE2", 3, "TE2_SERIE") != "TE2_SERIE"					
			lAux:= oModel:SetValue('TE2MASTER',SerieNFId("TE2", 3, "TE2_SERIE"), SerieNFId("SD1", 2, "D1_SERIE"))
		EndIf
		
		lAux:= oModel:SetValue('TE2MASTER','TE2_DTNOTA',SD1->D1_EMISSAO)
		lAux:= oModel:SetValue('TE2MASTER','TE2_COMPRA',SD1->D1_EMISSAO)
		lAux:= oModel:SetValue('TE2MASTER','TE2_CODFOR',SD1->D1_FORNECE)
		lAux:= oModel:SetValue('TE2MASTER','TE2_LOJA',SD1->D1_LOJA)
		lAux:= oModel:SetValue('TE2MASTER','TE2_CODPRO',SD1->D1_COD)
		lAux:= oModel:SetValue('TE2MASTER','TE2_ITEM',SD1->D1_ITEM)
		lAux:= oModel:SetValue('TE2MASTER','TE2_SEQ',cValtoChar(nQuant))	
		lAux:= oModel:SetValue('TE2MASTER','TE2_ORIGEM',"MATA103")
		lAux:= oModel:SetValue('TE2MASTER','TE2_NOME',SA2->A2_NOME)
		lAux:= oModel:SetValue('TE2MASTER','TE2_CNPJ',SA2->A2_CGC)

		If ( lRet := oModel:VldData() )
			// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
			oModel:CommitData()
		EndIf
			
		If !lRet
			// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou 
			//mensagem de aviso
			aErro := oModel:GetErrorMessage()
					 
			AutoGrLog( STR0008 + ' [' + AllToChar( aErro[1] ) + ']' ) //"Id do formulário de origem:"
			AutoGrLog( STR0009 + ' [' + AllToChar( aErro[2] ) + ']' ) //"Id do campo de origem: "
			AutoGrLog( STR0010 + ' [' + AllToChar( aErro[3] ) + ']' ) //"Id do formulário de erro: "
			AutoGrLog( STR0011 + ' [' + AllToChar( aErro[4] ) + ']' ) //"Id do campo de erro: "
			AutoGrLog( STR0012 + ' [' + AllToChar( aErro[5] ) + ']' ) //"Id do erro: "
			AutoGrLog( STR0013 + ' [' + AllToChar( aErro[6] ) + ']' ) //"Mensagem do erro: "
			AutoGrLog( STR0014 + ' [' + AllToChar( aErro[7] ) + ']' ) //"Mensagem da solução: "
			AutoGrLog( STR0015 + ' [' + AllToChar( aErro[8] ) + ']' ) //"Valor atribuído: "
			AutoGrLog( STR0016 + ' [' + AllToChar( aErro[9] ) + ']' )//"Valor anterior: "
		
			MostraErro()
					
			// Desativamos o Model 
			oModel:DeActivate()
		EndIf
			
	Next nQuant

EndIf

RestArea(aAreaSD1)
RestArea(aAreaSA2)

Return lRet
		
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Vld

Validação do cadastro de Munições
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:Model do Cadastro de Munições
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At730Vld(oModel)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

//Não permite a exclusão quando a Situação for diferente de 1
If nOperation == 5	
	//Não permite excluir se a munição foi movimentada ou Alocada
	If !At730Saldo() .Or. !Empty(FwFldGet("TE2_LOCAL"))
		Help( ,, "At730Vld",, STR0018, 1, 0 )//"A Munição já foi movimentada, não é possivel alterar/Excluir"
		lRet := .F.
	EndIf
	
ElseIf nOperation == 3 .OR. nOperation == 4
	If !At730Saldo()
		Help( ,, "At730Vld",, STR0018, 1, 0 )//"A Munição já foi movimentada, não é possivel alterar/Excluir"
		lRet := .F.
	EndIf
	
	If lRet .And. !At730Prod(FwfldGet("TE2_CODPRO"))
		Help("  ",1,"AT730Prod")
		lRet := .F.
	EndIf
EndIf

If (nOperation == 3 .Or. nOperation == 4) .And. (!Empty(FwFldGet("TE2_LOCAL")))
	If !At730Status()
		Help( ,, "At730UsCmp",, STR0034, 1, 0)
		lRet := .F.	
	EndIf
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730DescFor

Realiza o preenchimento da descrição do Fornecedor e do CNPJ do Fornecedor
@author Serviços
@since 20/08/13
@version P11 R9

@Param nPos,Indica qual o campo que será preenchido

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730DescFor(nPos)
Local cDesc		:= ""
Local oModel
Local aAreaSA2		:= SA2->(GetArea())

Default nPos := 0

If nPos > 0
	DbSelectArea("SA2")
	DbSetOrder(1)
	
	If DbSeek(xFilial("SA2") + FwFldGet("TE2_CODFOR") + FwFldGet("TE2_LOJA"))
		If nPos == 1
			oModel := FWModelActive()
			oModel:setValue("TE2MASTER",'TE2_CNPJ',SA2->A2_CGC)
		ElseIf nPos == 2
			cDesc := SA2->A2_NOME
		EndIf	
	EndIf
EndIf

RestArea(aAreaSA2)
					
Return(cDesc)	

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730DescPro

Realiza o preenchimento da descrição do Produto
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730DescPro()
Local cDesc		:= ""
Local aAreaSB1		:= SB1->(GetArea())

cDesc := Posicione("SB1",1,xFilial("SB1") + FwFldGet("TE2_CODPRO"),"SB1->B1_DESC")

RestArea(aAreaSB1)

Return(cDesc)	

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730DscLoc

Realiza o preenchimento da descrição do Local Interno
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpC:Retorna a Descrição do Local Interno
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730DscLoc()
Local cLocal		:= ""
Local aAreaTER	:= TER->(GetArea())

cLocal	:= Posicione("TER",1,xFilial("TER") + FwFldGet("TE2_LOCAL"),"TER->TER_DESCRI")

RestArea(aAreaTER)

Return(cLocal)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730When

Habilita os campos Forncedor e Produto quando a Origem não for MATA103
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730When()
Local lRet 		:= .T.
Local oModel		:= FWModelActive() 
Local nOperation	:= oModel:GetOperation()

//Não deixa alterar o fornecedor e o produto quando o mesmo tiver vinculo com Nota Fiscal
If nOperation == 4 .AND. Alltrim(TE2->TE2_ORIGEM) == "MATA103"
	lRet := .F.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730WLocal

Desabilita o campo de Local quando ele já está preenchido
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730WLocal()
Local lRet 		:= .T.
Local oModel		:= FWModelActive() 
Local nOperation	:= oModel:GetOperation()

//Não deixa alterar o fornecedor e o produto quando o mesmo tiver vinculo com Nota Fiscal
If nOperation == 4 .AND. !Empty(TE2->TE2_LOCAL)
	lRet := .F.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Exc

Exclui o registro da Arma, através da exclusão da NFE
Informa ao usuario e pergunta se ele deseja continuar com a Exclusão

@author Serviços
@since 20/08/13
@version P11 R9

@Param cDoc,Numero do Documento de Entrada
@Param cSerie,Numero da Serie do Documento de Entrada

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Exc(cDoc,cSerie,lExc)
Local lRet			:= .F.
Local aAreaTE2		:= TE2->(GetArea())

Default cDoc		:= ""
Default cSerie		:= ""
Default lExc		:= .F.

DbSelectArea("TE2")
TE2->(DbSetOrder(2))

If TE2->(DbSeek(xFilial("TE2") + cDoc + cSerie))
	If Alltrim(TE2->TE2_ORIGEM) == "MATA103" .And. At730Saldo()
		If !lExc
			lRet :=MsgYesNo(STR0017) //"Essa Nota está vinculada a uma munição ativa no cadastro de Munições, Deseja Continuar?"
		EndIf
		If lExc
			While !TE2->(Eof()) .And. TE2->TE2_DOC == cDoc .And. TE2->TE2_SERIE == cSerie
				RecLock("TE2",.F.)
					TE2->( dbDelete() )
					TE2->( MsUnlock() )
				TE2->(dbSkip())
			End
		EndIf	
	ElseIf Alltrim(TE2->TE2_ORIGEM) == "MATA103" .And. !At730Saldo()
		Help( "", 1, "At730Mov" )
	EndIf
EndIf

RestArea(aAreaTE2)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Mov

Verifica se a Arma está movimentada ou com o Status Frear alterado

@author Serviços
@since 20/08/13
@version P11 R9

@Param cDoc,Numero do Documento de Entrada
@Param cSerie,Numero da Serie do Documento de Entrada

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Mov(cDoc,cSerie)
Local lRet			:= .T.
Local aAreaTE2		:= TE2->(GetArea())

Default cDoc		:= ""
Default cSerie		:= ""

DbSelectArea("TE2")
TE2->(DbSetOrder(2))

If TE2->(DbSeek(xFilial("TE2") + cDoc + cSerie))
	If  Alltrim(TE2->TE2_ORIGEM) == "MATA103" .And. !At730Saldo(TE2->TE2_LOCAL,TE2->TE2_LOTE)
		lRet := .F.
	EndIf
EndIf

RestArea(aAreaTE2)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Status

Verifica campos Obrigatorios para a troca de Status da Munição

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Status()
Local lRet	:= .T.
Local oModel		:= FWModelActive() 
Local nOperation	:= oModel:GetOperation()

//Verifica se os campos estão preenchidos para alterar o Status para Implantado
If nOperation == 4 .Or. nOperation == 3
	If (Empty(FwFldGet("TE2_ORGAO")).OR. ;
	   Empty(FwfldGet("TE2_QTDMUN")) .OR. Empty(FwFldGet("TE2_LOTE")) .OR. Empty(FwFldGet("TE2_VALIDA")).OR. ;
	   Empty(FwfldGet("TE2_ESPEC")) .OR. Empty(FwFldGet("TE2_MARCA")) .OR. Empty(FwFldGet("TE2_CALIBR")).OR. ;
	   Empty(FwfldGet("TE2_MODELO")))
		
		lRet := .F.
	EndIf	
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Prod

Valida o Tipo de Produto no cadastro, para não permitir a inclusão de produtos que não
são do tipo Munição

@author Serviços
@since 20/08/13
@version P11 R9

@Param ExpC,Codigo do Produto

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Prod(cProd)
Local lRet		:= .T.
Local aAreaSB1	:= SB1->(GetArea())

Default cProd	:= ""

If !Empty(cProd)
	//Verifica se a unidade do Produto Munição é Caixa
	If SB1->(Dbseek(xFilial("SB1") + cProd))
		If SB1->B1_UM <> "CX"
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaSB1)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730VldUn

Verifica se o produto munição tem o seu tipo de unidade como CX, senão informa ao usuario.
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730VldUn()
Local lRet			:= .T.
Local aAreaSB5 	:= SB5->(GetArea())

DbSelectArea('SB5')
SB5->(DbSetOrder(1)) // acordo com o arquivo SIX -> A1_FILIAL+A1_COD+A1_LOJA

If SB5->(DbSeek(xFilial("SB5")+FwFldGet("TE2_CODPRO"))) // Filial: 01, Código: 000001, Loja: 02
			
	If SB5->B5_TPISERV=='3' 
		If !At730Prod(FwFldGet("TE2_CODPRO"))
			Help( ,, "At730VldUn",, STR0029, 1, 0 )//"Para produtos com complemento do tipo Munição o produto deve ter a sua Unidade de Medida CX"
			lRet := .F.
		EndIf
	Else
		Help("  ",1,"AT730Tipo")
		lRet := .F.		
	EndIf
EndIf

		
RestArea(aAreaSB5)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Saldo

Gatilha o valor da quantidade para o Saldo.
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Saldo(cLocal,cLote)
Local lRet	:= .T.
Local aArea := GetArea()

Default cLocal	:= ""
Default cLote		:= ""


DbSelectArea("TFP")
TFP->(DbSetOrder(2))

If IsIncallStack("MATA103")

	If !Empty(cLocal) .And. !Empty(cLote)
	
		If TFP->(DbSeek(xFilial("TFP") + "1" + cLocal + cLote))
			If TFP->TFP_SALDO <> TE2->TE2_QTDMUN
				lRet := .F.
			EndIf
		EndIf	
	EndIf

Else
	
	If Empty(cLocal) .And. Empty(cLote)

		If TFP->(DbSeek(xFilial("TFP") + "1" + FwFldGet("TE2_LOCAL") + FwFldGet("TE2_LOTE")))
			If TFP->TFP_SALDO <> TE2->TE2_QTDMUN
				lRet := .F.
			EndIf
		EndIf

	Else
		If TFP->(DbSeek(xFilial("TFP") + "1" + cLocal + cLote))
			If TFP->TFP_SALDO <> TE2->TE2_QTDMUN
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
EndIf

RestArea(aArea)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730VldProd

Valida o Tipo de Produto no cadastro, para não permitir a inclusão de produtos que não
são do tipo Colete
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730VldProd()
Local lRet			:= .T.
Local aAreaSB5 	:= SB5->(GetArea())

DbSelectArea('SB5')
SB5->(DbSetOrder(1)) // acordo com o arquivo SIX -> A1_FILIAL+A1_COD+A1_LOJA


If SB5->(DbSeek(xFilial('SB5')+FwFldGet("TE2_CODPRO"))) // Filial: 01, Código: 000001, Loja: 02
			
	If SB5->B5_TPISERV <>'3' 
		Help("  ",1,"AT730Tipo")
		lRet := .F.		
	EndIf
Else
	Help("  ",1,"AT730Tipo")
	lRet := .F.	
EndIf

		
RestArea(aAreaSB5)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Commit

Realiza o Commit do Modelo de Dados e gera a linha de Saldo da Munição na Tabela TFP

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At730Commit(oModel)
Local lRet			:= .T.
Local nOperation	:= oModel:GetOperation()

If nOperation == 3 .And. (!Empty(FwFldGet("TE2_LOCAL")))	
	Begin Transaction
		DbSelectArea("TFP")
		RecLock("TFP",.T.)
			REPLACE TFP_FILIAL 	With xFilial("TFP")
			REPLACE TFP_CODIGO 	With GetSXENum("TFP","TFP_CODIGO")
			REPLACE TFP_ENTIDA 	With "1"
			REPLACE TFP_CODINT 	With FwFldGet("TE2_LOCAL")		
			REPLACE TFP_SALDO		With FwFldGet("TE2_QTDMUN")
			REPLACE TFP_MOVIM 	With "1"
			REPLACE TFP_CODMUN	With FwFldGet("TE2_CODMUN")
			REPLACE TFP_LOTE		With FwFldGet("TE2_LOTE")
			REPLACE TFP_DTHIST	With dDataBase
			REPLACE TFP_STATUS	With "1"								//Efetivada	
		MsUnlock()
		ConfirmSX8()
	End Transaction
	oModel:setValue("TE2MASTER",'TE2_DTALOC',dDataBase)	
	
ElseIf nOperation == 4 .And. (!Empty(FwFldGet("TE2_LOCAL")))	
	//Verifica se o saldo da alocação inicial foi alterado, senão não será permitida a sua alteração
	If At730Saldo() 
		DbSelectArea("TFP")
		TFP->(DbSetOrder(2))

		If TFP->(DbSeek(xFilial("TFP") + "1" + FwFldGet("TE2_LOCAL") + FwFldGet("TE2_LOTE")))
		
			Begin Transaction
				DbSelectArea("TFP")
				RecLock("TFP",.F.)
					REPLACE TFP_SALDO		With FwFldGet("TE2_QTDMUN")
					REPLACE TFP_DTHIST	With dDataBase
					REPLACE TFP_STATUS	With "1"								//Efetivada	
				MsUnlock()
				ConfirmSX8()
			End Transaction
		Else
			Begin Transaction
				RecLock("TFP",.T.)
					REPLACE TFP_FILIAL 	With xFilial("TFP")
					REPLACE TFP_CODIGO 	With GetSXENum("TFP","TFP_CODIGO")
					REPLACE TFP_ENTIDA 	With "1"
					REPLACE TFP_CODINT 	With FwFldGet("TE2_LOCAL")		
					REPLACE TFP_SALDO		With FwFldGet("TE2_QTDMUN")
					REPLACE TFP_MOVIM 	With "1"
					REPLACE TFP_CODMUN	With FwFldGet("TE2_CODMUN")
					REPLACE TFP_LOTE		With FwFldGet("TE2_LOTE")
					REPLACE TFP_DTHIST	With dDataBase
					REPLACE TFP_STATUS	With "1"								//Efetivada	
				MsUnlock()
				ConfirmSX8()
			End Transaction
		oModel:setValue("TE2MASTER",'TE2_DTALOC',dDataBase)	
		
		EndIf	

	EndIf
		
ElseIf nOperation == 5
	DbSelectArea("TFP")
	TFP->(DbSetOrder(2))

	If TFP->(DbSeek(xFilial("TFP") + "1" + FwFldGet("TE2_LOCAL") + FwFldGet("TE2_LOTE")))
		
		Begin Transaction	
			RecLock("TFP",.F.)
				TFP->(DbDelete())
			MsUnlock()
		End Transaction
	EndIf
	
EndIf

If lRet	
	FWModelActive( oModel )
	FWFormCommit( oModel )
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Ocorr

Monta a Tela com todas as ocorrencias relacionadas ao Colete
@author Serviços
@since 20/08/13
@version P11 R9

@Param cColete,Codigo do Colete
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Ocorr(cMunicao)
Local oPanel		:= Nil
Local oBrowse		:= Nil
Local aBckp		:= aClone(aRotina)

aRotina := {}

DEFINE MSDIALOG oPanel TITLE STR0019 FROM 050,050 TO 500,800 PIXEL//"Ocorrencias"

oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )   
oBrowse:SetDescription( STR0024 ) //"Lista de Ocorrencias" 
oBrowse:SetAlias( "TET" ) 
oBrowse:DisableDetails() 
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetProfileID("12")
oBrowse:SetMenuDef( "  " )
oBrowse:SetFilterDefault( "TET_CODMUN = '" + cMunicao + "'" ) 
oBrowse:Activate() 

//bloco de codigo para duplo click - deve ficar após o activate, senao o FWMBrowse ira sobreescrever com o bloco padrao
oBrowse:BlDblClick := {||At730VisOcor()} 
oBrowse:Refresh()

ACTIVATE MSDIALOG oPanel CENTERED

aRotina := aBckp
aBckp	:= {}

Return
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730VisOcor

Ação do Duplo-click na Ocorrencias, abrindo o cadastro de ocorrencia no modo 
Visualização
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730VisOcor()
Local aArea		:= GetArea()
                 
DbSelectArea("TE4")
TE4->(DbSetOrder(1))
	
If TE4->(DbSeek(xFilial("TE4")+TET->TET_CDOCOR))
	FWExecView(Upper(STR0003),"VIEWDEF.TECA750",MODEL_OPERATION_VIEW,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)	
EndIf

RestArea(aArea)

Return (.T.)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Manut

Monta a Tela com todas as ocorrencias relacionadas a Arma
@author Serviços
@since 20/08/13
@version P11 R9

@Param cArma,Codigo da Arma 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Manut(cMunicao)
Local oPanel		:= Nil
Local oBrowse		:= Nil
Local aBckp		:= aClone(aRotina)

aRotina := {}

DEFINE MSDIALOG oPanel TITLE STR0020 FROM 050,050 TO 500,800 PIXEL//"Manutenções"

oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )   
oBrowse:SetDescription( STR0025 ) //"Lista de Manutenções"
oBrowse:SetAlias( "TEU" ) 
oBrowse:DisableDetails() 
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetProfileID("13")
oBrowse:SetMenuDef( "  " )
oBrowse:SetFilterDefault( "TEU_TPARMA = '3' .AND. TEU_CDARM = '" + cMunicao + "' " ) 
oBrowse:Activate() 

//bloco de codigo para duplo click - deve ficar após o activate, senao o FWMBrowse ira sobreescrever com o bloco padrao
oBrowse:BlDblClick := {||At730VisManut()} 
oBrowse:Refresh()

ACTIVATE MSDIALOG oPanel CENTERED

aRotina := aBckp
aBckp	:= {}

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730VisManut

Ação do Duplo-click na Ocorrencias, abrindo o cadastro de ocorrencia no modo 
Visualização
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730VisManut()
Local aArea		:= GetArea()
                 
DbSelectArea("TEU")
TEU->(DbSetOrder(1))
	
If TEU->(DbSeek(xFilial("TEU")+TEU->TEU_CODIGO))
	FWExecView(Upper(STR0003),"VIEWDEF.TECA780",MODEL_OPERATION_VIEW,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)	
EndIf

RestArea(aArea)

Return (.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Movim

Monta a Tela com todas as movimentações relacionadas a arma
@author Serviços
@since 20/08/13
@version P11 R9

@Param cMunicao,Codigo da Arma 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Movim(cMunicao)
Local oPanel		:= Nil
Local oBrowse		:= Nil
Local aBckp		:= aClone(aRotina)

aRotina := {}

DEFINE MSDIALOG oPanel TITLE STR0021 FROM 050,050 TO 500,800 PIXEL//"Movimentações"

oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )   
oBrowse:SetDescription( STR0026 ) //"Lista de Movimentações"
oBrowse:SetAlias( "TFO" ) 
oBrowse:DisableDetails() 
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetProfileID("14")
oBrowse:SetMenuDef( "  " )
oBrowse:SetFilterDefault( "TFO_ITMOV = '3' .AND. TFO_ITCOD = '" + cMunicao + "' " ) 

oBrowse:Activate() 

//bloco de codigo para duplo click - deve ficar após o activate, senao o FWMBrowse ira sobreescrever com o bloco padrao
oBrowse:BlDblClick := {||At730VisMovim()} 
oBrowse:Refresh()

ACTIVATE MSDIALOG oPanel CENTERED

aRotina := aBckp
aBckp := {}

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730VisMovim

Ação do Duplo-click na Movimentação, abrindo o cadastro de movimentaadminções no modo 
Visualização
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730VisMovim()
Local aArea		:= GetArea()
                 
DbSelectArea("TFQ")
TFQ->(DbSetOrder(1))
	
If TFQ->(DbSeek(xFilial("TFQ")+TFO->TFO_CDMOV))
	FWExecView(Upper(STR0003),"VIEWDEF.TECA880",MODEL_OPERATION_VIEW,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)	
EndIf

RestArea(aArea)

Return (.T.)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Aloc

Monta a Tela com todas as Alocações da Munição		
@author Serviços
@since 20/08/13
@version P11 R9

@Param cMunicao,Codigo da Munição
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Aloc(cMunicao)
Local oPanel		:= Nil
Local oBrowse		:= Nil
Local aBckp		:= aClone(aRotina)

aRotina := {}

DEFINE MSDIALOG oPanel TITLE STR0022 FROM 050,050 TO 500,800 PIXEL//"Alocações"

oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )   
oBrowse:SetDescription( STR0027 ) //"Lista de Alocações"
oBrowse:SetAlias( "TFP" ) 
oBrowse:DisableDetails() 
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetProfileID("16")
oBrowse:SetMenuDef( "  " )
oBrowse:SetFilterDefault( "(TFP_MOVIM = '1' .OR. TFP_MOVIM = '2') .AND. TFP_SALDO > 0 .AND. TFP_CODMUN = '" + cMunicao + "' " ) 
oBrowse:Activate() 

oBrowse:Refresh()

ACTIVATE MSDIALOG oPanel CENTERED

aRotina := aBckp
aBckp := {}

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730Descarte

Monta a Tela com todas as Alocações da Munição		
@author Serviços
@since 20/08/13
@version P11 R9

@Param cMunicao,Codigo da Munição
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730Descarte(cMunicao)
Local oPanel		:= Nil
Local oBrowse		:= Nil
Local aBckp		:= aClone(aRotina)

aRotina := {}

DEFINE MSDIALOG oPanel TITLE STR0023 FROM 050,050 TO 500,800 PIXEL//"Descartes"

oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )   
oBrowse:SetDescription( STR0028 ) //"Lista de Munições Descartadas"
oBrowse:SetAlias( "TFP" ) 
oBrowse:DisableDetails() 
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetProfileID("17")
oBrowse:SetMenuDef( "  " )
oBrowse:SetFilterDefault( "TFP_MOVIM = '8'.AND. TFP_CODMUN = '" + cMunicao + "' " ) 
oBrowse:Activate() 

oBrowse:Refresh()

ACTIVATE MSDIALOG oPanel CENTERED

aRotina := aBckp
aBckp := {}

Return


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At730SAtual

Monta a Tela com todas as Alocações da Munição		
@author Serviços
@since 20/08/13
@version P11 R9

@Param cMunicao,Codigo da Munição
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At730SAtual(cMunicao)
Local oPanel		:= Nil
Local oBrowse		:= Nil
Local aBckp		:= aClone(aRotina)

aRotina := {}

DEFINE MSDIALOG oPanel TITLE STR0031 FROM 050,050 TO 500,800 PIXEL //"Saldo Atualizado"

oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )   
oBrowse:SetDescription( STR0031 ) //"Saldo Atualizado"
oBrowse:SetAlias( "TFP" ) 
oBrowse:DisableDetails() 
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetProfileID("18")
oBrowse:SetMenuDef( "  " )
oBrowse:SetFilterDefault( "(TFP_MOVIM = '1' .Or. TFP_MOVIM = '2') .AND. TFP_CODMUN = '" + cMunicao + "' " ) 
oBrowse:Activate() 

oBrowse:Refresh()

ACTIVATE MSDIALOG oPanel CENTERED

aRotina := aBckp
aBckp := {}

Return