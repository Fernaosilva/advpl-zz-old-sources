#include "protheus.ch"

Static dEmissao  := CtoD(Space(8))

//-------------------------------------------------------------------
/*/{Protheus.doc} PEJUR203A
Rotina Vencimentos da Fatura

@author Antonio C Ferreira
@since 12/03/14
@version 1.0
/*/
//-------------------------------------------------------------------


//-------------------------------------------------------------------
/*/{Protheus.doc} U_JURA203
Ponto de Entrada da MVC para acrescentar o botao de Vencimentos da Fatura

@author Antonio C Ferreira
@since 12/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
USER Function JURA203

Local aParam     := PARAMIXB
Local xRet       := .T.
Local oObj       := ''
Local cIdPonto   := ''
Local cIdModel   := ''
Local nOpc       := ''

If  (aParam <> NIL)
    oObj     := aParam[1]
    nOpc     := oObj:GetOperation()
    cIdPonto := aParam[2]
    cIdModel := aParam[3]

    If  (cIdPonto == "BUTTONBAR") .And. (nOpc == 4)  //Disponivel apenas na alteração

         xRet := { {"Vencimento", "CFGPANEL", { || u_JA203F01() }, "Alterar os vencimentos das faturas!" } }
    EndIf
EndIf

Return xRet


//-------------------------------------------------------------------
/*/{Protheus.doc} U_JA203F01
Funcao do usuario para realizar a alteração dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 13/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
USER Function JA203F01

Local aArea       := GetArea()
Local nA          := 0
Local oDlg        := nil
Local oFWLayer    := nil
Local oPanelUp    := nil
Local oPanelDown  := nil

Local bCond     := {|| .T. }   //Variaveis para serem usadas com a funcao FillGetDados() para a montagem do aHeader e do aCols.
Local bAction1  := {|| .T. }
Local bAction2  := {|| .T. }
Local cSeek     := ""
Local aNoFields := {"ZXH_FILA","ZXH_CLIPG","ZXH_LOJAPG","ZXH_CCDPGT","ZXH_ALI_WT","ZXH_REC_WT"}		// Campos que nao devem entrar no aHeader e aCols
Local bWhile    := {|| }
Local xHeader   := {}                  //auxiliar para a retirada de alguns campos do aHeader

Local oModel    := FWModelActive()     //Obtem o modelo ativo para retornar os dados necessarios para processar as parcelas do vencimento.
Local oModelNXG := oModel:GetModel('NXGDETAIL') //Modelo da grid da NXG.
Local nPos      := oModelNXG:GetLine() //Linha atual da NXG
Local cFila     := oModel:GetValue("NX5MASTER","NX5_COD")        //Obtem Codigo da fila de impressao pela NX5.
Local cCondicao := oModelNXG:GetValue("NXG_CCDPGT")  //Obtem a condicao de pagamento da tela da NXG.
Local cCliPG    := oModelNXG:GetValue("NXG_CLIPG")   //Obtem Cliente pagador da NXG.
Local cLojaPG   := oModelNXG:GetValue("NXG_LOJAPG")  //Obtem Lojado cliente pagador da NXG.

Local u203G     := nil

Local xCols     := {}    //Copia do aCols original para comparar qdo o usuario clicar no botao Fechar.

Private aHeader	  := {}  //Cabecalho dos dados do aCols
Private aCols	  := {}  //Dados da grid de parcelas
Private N         := 1   //Linha atual do aCols
Private aRotina   := { { " "," ",0,1 } ,{ " "," ",0,2 },{ " "," ",0,3 },{ " "," ",0,4 } }  //Para na retornar erro na MsGetDados()
Private bLinOk   := {|| fLinOk() }  //Para executar a funcao estatica da linha Ok da MsGetDados()
Private bTudOk   := {|| fTudOk() }  //Para executar a funcao estatica do tudo Ok da MsGetDados()
Private bDelOk   := {|| fDelOk() }  //Para executar a funcao estatica do excluir Ok da MsGetDados()

//--------------------- Montagem do aHeader e do aCols ---------------------------------------------------------------

DbSelectArea("ZXH")
DbSetOrder(1)  //ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG+ZXH_PARCEL

cSeek  := xFilial("ZXH")+cFila+cCliPG+cLojaPG

bWhile := {|| ZXH->(ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG) }  //Montagem do aHeader e aCols pela chave da ZXH.

FillGetDados(4,"ZXH",1,cSeek,bWhile,{{bCond,bAction1,bAction2}},aNoFields,/*aYesFields*/,.F./*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,.F.,/*aHeaderAux*/,/*aColsAux*/,/*bafterCols*/,/*bBeforeCols*/,/*bAfterHeader*/,,,)

AEval(aHeader, {|x| If(x[2]$"ZXH_ALI_WT|ZXH_REC_WT",,aadd(xHeader, AClone(x))) })  //Retira campos extras adicionados pela FillGetDados()

aHeader := AClone(xHeader) //Repassa para o aHeader oficial

If  (Len(aCols) <= 0) .Or. Empty(aCols[1][1])

	If  (Valtype(u203G := JURA203G('FT', Date(), 'FATEMI')) == "A")
		dEmissao := If(u203G[2], u203G[1], Date())
	Else
		dEmissao := u203G
	EndIf

    aParcelas := Condicao( 1000 , cCondicao,, dEmissao/*Data Emissao*/ )

    aCols := {}

    For nA := 1 to Len(aParcelas)
        aadd(aCols, {StrZero(nA,3), aParcelas[nA][1], .F.})
    Next nA
EndIf

xCols := AClone(aCols)  //Gera a copia para comparacao no botao Fechar.

//--------------------- Apresentacao dos dados ---------------------------------------------------------------

DEFINE MSDIALOG oDlg TITLE "Vencimentos da Fatura" FROM 300,300 TO 650,620  PIXEL //????

	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlg, .F., .T.)

	// Painel Superior
	oFWLayer:AddLine('UP', 80, .F.)
	oFWLayer:AddCollumn('ALL', 100, .T., 'UP')
	oPanelUp := oFWLayer:GetColPanel( 'ALL', 'UP' )

    oGetd  := MsGetDados():New(0,0,100,100,4,"Eval(bLinOK)","Eval(bTudOK)","",,/*aCpos1*/,/*nColFreeze*/,,Len(aCols)/*nMax*/,,,,"Eval(bDelOk)"/*cDelOk*/,oPanelUp,/*lFreeze*/)
    oGetd:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	// Painel Inferior
	oFWLayer:AddLine('MIDLE', 20, .F. )
	oFWLayer:AddCollumn('ALL' , 100, .T., 'MIDLE')
	oPanelDown := oFWLayer:GetColPanel('ALL' , 'MIDLE')

	@ 012,010 Button "Original" Size 037,012 PIXEL OF oPanelDown  ;
			        Action ( lRet := fExcluir(.T., cFila, cCliPG, cLojaPG), If(lRet, oDlg:End(), ) )

	@ 012,060 Button "Gravar" Size 037,012 PIXEL OF oPanelDown  ;
			        Action ( lRet := fGravar(cFila, cCliPG, cLojaPG, cCondicao), If(lRet, oDlg:End(), ) )

	@ 012,110 Button "Fechar" Size 037,012 PIXEL OF oPanelDown  ;
	                Action ( lRet := fFechar(xCols), If(lRet, oDlg:End(), ) )

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} fLinOk
Funcao para validar as alterações dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC Function fLinOk(nLin)

Local nA   := 0
Local lOk  := .T.
Local nTam := Len(GDFieldGet("ZXH_PARCEL",1))

Default nLin := N   //Posicao a ser validada

Begin Sequence

    If  Empty(GDFieldGet("ZXH_PARCEL", nLin))
        Aviso("Ação Inválida!", "Parcela em branco! Favor verificar!",{"Voltar"})
        lOk := .F.
        Break
    EndIf

    If  Empty(GDFieldGet("ZXH_VECMTO", nLin))
        Aviso("Ação Inválida!", "Parcela em branco! Favor verificar!",{"Voltar"})
        lOk := .F.
        Break
    EndIf

    If  (GDFieldGet("ZXH_VECMTO", nLin) < dEmissao)
        Aviso("Ação Inválida!", "Vencimento menor que a data de emissão! Favor verificar!",{"Voltar"})
        lOk := .F.
        Break
    EndIf

    //Verifica se existe parcela posterior com vencimento menor ou igual que a parcela anterior
    If  (nLin > 1) .And. (Len(aCols) >= nLin)
        For nA := 1 to (nLin-1)
            If  (GDFieldGet("ZXH_VECMTO",nLin) <= GDFieldGet("ZXH_VECMTO",nA))
                Aviso("Ação Inválida!", "Parcela "+StrZero(nLin,nTam)+" com vencimento igual ou menor da parcela "+StrZero(nA,nTam)+"!",{"Voltar"})
                lOk := .F.
                Break
            EndIf
        Next nA
    EndIf

End Sequence

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} fTudOk
Funcao para validar as alterações dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC Function fTudOk()

Local nA   := 0
Local lOk  := .T.

For nA := 1 to Len(aCols)
    If  !(lOk := fLinOk(nA))
        Exit
    EndIf
Next nA

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} fDelOk
Funcao para validar a exclusão dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC Function fDelOk()

Local lOk  := .F.

Aviso("Ação Inválida!", "Não permitida a exclusão da parcela!"+CRLF+"Caso prefira, favor mudar a condição de pagamento na fila de impressão!",{"Voltar"})

Return lOk



//-------------------------------------------------------------------
/*/{Protheus.doc} U_JA203VL1
Validacao do campo NXG_CCDPGT para validar a mudanca da condicao de pagamento.

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
USER Function JA203VL1
Local aArea     := GetArea()
Local oModel    := FWModelActive()     //Obtem o modelo ativo para retornar os dados necessarios para processar as parcelas do vencimento.
Local oModelNXG := Nil //Modelo da grid da NXG.
Local cFila     := ''  //Obtem Codigo da fila de impressao pela NX5.
Local cCondicao := ''  //Obtem a condicao de pagamento da tela da NXG.
Local cCliPG    := ''  //Obtem Cliente pagador da NXG.
Local cLojaPG   := ''  //Obtem Lojado cliente pagador da NXG.
Local lOk       := .T.

If oModel:GetID() == 'JURA203'

	oModelNXG := oModel:GetModel('NXGDETAIL')
	cFila     := oModel:GetValue("NX5MASTER","NX5_COD")
	cCondicao := oModelNXG:GetValue("NXG_CCDPGT")
	cCliPG    := oModelNXG:GetValue("NXG_CLIPG")
	cLojaPG   := oModelNXG:GetValue("NXG_LOJAPG")

	DbSelectArea("ZXH")
	ZXH->(DbSetOrder(1)) //ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG+ZXH_PARCEL

	Begin Sequence

		If ZXH->(DbSeek(xFilial("ZXH")+cFila+cCliPG+cLojaPG))
			If  (cCondicao != ZXH->ZXH_CCDPGT)
				If  (Aviso("Alerta!","Ao alterar a condição de pagamento deste pagador, irá excluir os registros dos vencimentos alterados anteriormente!"+CRLF+"Deseja prosseguir com a alteração?",{"Sim","Não"})==2/*Nao*/)
					lOk := .F.
					Break
				EndIf

				If  !( fExcluir(.F., cFila, cCliPG, cLojaPG, "Registros dos vencimentos alterados anteriormente excluídos!"+CRLF+"Segue os vencimentos desta nova condição de pagamento!") )
					lOk := .F.
					Break
				EndIf

				u_JA203F01()
			EndIf
		EndIf

	End Sequence

EndIf

RestArea(aArea)

Return lOk



//-------------------------------------------------------------------
/*/{Protheus.doc} fExcluir
Funcao para validar as alterações dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC Function fExcluir(lConfirmar, cFila, cCliPG, cLojaPG, cMens)

Local lOk       := .T.
Local lAchou    := .F.
Local aArea     := GetArea()

Default cMens := "Vencimentos na situação original!"

Begin Sequence

    If  Empty(cFila) .Or. Empty(cCliPG) .Or. Empty(cLojaPG)
        Aviso("Fila ou Cliente e Loja pagadora em branco! Favor verificar!")
        lOk   := .F.
        Break
    EndIf

    DbSelectArea("ZXH")
    DbSetOrder(1) //ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG+ZXH_PARCEL
    lAchou := DbSeek(xFilial("ZXH")+cFila+cCliPG+cLojaPG)

    If  lConfirmar .And. lAchou .And. (Aviso("Mensagem do Usuário!", "Confirma voltar a situação original dos vencimentos?",{"Sim", "Não"}) == 2)
        lOk   := .F.
        Break
    EndIf

    Do  While !(Eof()) .And. (ZXH->(ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG) == xFilial("ZXH")+cFila+cCliPG+cLojaPG)
        RecLock("ZXH", .F.)
        ZXH->(DbDelete())
        ZXH->(MsUnLock())

        ZXH->(DbSkip())
    EndDo

    Aviso("Mensagem do Usuário!", cMens,{"Ok"})

End Sequence

RestArea(aArea)

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} fGravar
Funcao para validar as alterações dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC Function fGravar(cFila, cCliPG, cLojaPG, cCondicao)

Local nA    := 0
Local lOk   := .T.
Local aArea := GetArea()

DbSelectArea("ZXH")
DbSetOrder(1) //ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG+ZXH_PARCEL

Begin Sequence

    If  Empty(cFila) .Or. Empty(cCliPG) .Or. Empty(cLojaPG)
        Aviso("Fila ou Cliente e Loja pagadora em branco! Favor verificar!")
        lOk   := .F.
        Break
    EndIf

    If  !(lOk := fTudOk())
        lOk   := .F.
        Break
    EndIf

	For nA := 1 to Len(aCols)

	    lAchou := DbSeek(xFilial("ZXH")+cFila+cCliPG+cLojaPG+GDFieldGet("ZXH_PARCEL",nA))

	    RecLock("ZXH", !lAchou)

	    If  !( lAchou )
	        ZXH->ZXH_FILIAL := xFilial("ZXH")
	        ZXH->ZXH_FILA   := cFila
	        ZXH->ZXH_CLIPG  := cCliPG
	        ZXH->ZXH_LOJAPG := cLojaPG
	    EndIf

        ZXH->ZXH_PARCEL := GDFieldGet("ZXH_PARCEL",nA)
        ZXH->ZXH_VECMTO := GDFieldGet("ZXH_VECMTO",nA)
        ZXH->ZXH_CCDPGT := cCondicao

        ZXH->(MsUnLock())



	Next nA

	Aviso("Mensagem do Usuário!", "Gravação das parcelas realizada!",{"Ok"})

End Sequence

RestArea(aArea)

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} fFechar
Funcao para validar o fechamento da tela dos Vencimentos da Fatura

@author Antonio C Ferreira
@since 18/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC Function fFechar(xCols)

Local nA   := 0
Local lOk  := .T.

For nA := 1 to Len(aCols)
    If  (aCols[nA][2] != xCols[nA][2])
        lOk := (Aviso("Mensagem do Usuário","Houve alteração nos vencimentos!"+CRLF+"Deseja realmente sair sem gravar?",{"Sim","Não"}) == 1/*Sim*/)

        Exit
    EndIf
Next nA

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} U_JA203CN1
Ponto de Entrada para alterar os vencimentos das parcelas conforme gravado na ZXH.

@author Antonio C Ferreira
@since 14/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
USER Function JA203CN1
Local nA         := 0
Local aArea      := GetArea()
Local aParcelas  := ParamIXB[2]
Local cFila      := NXA->NXA_CFILA   //Tabela NXA ja posicionada
Local cCliPG     := NXA->NXA_CLIPG
Local cLojaPG    := NXA->NXA_LOJPG

DbSelectArea("ZXH")
ZXH->(DbSetOrder(1)) //ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG+ZXH_PARCEL

Begin Sequence

	If  Empty(cFila) .Or. Empty(cCliPG) .Or. Empty(cLojaPG)
		Aviso("Fila ou Cliente e Loja pagadora em branco! Favor verificar!")
		Break
	EndIf

	If  Empty(aParcelas) .Or. (ValType(aParcelas) != "A")
		Break
	EndIf

	For nA := 1 to Len(aParcelas)
		If  DbSeek(xFilial("ZXH")+cFila+cCliPG+cLojaPG+StrZero(nA,Len(ZXH->ZXH_PARCEL)))
			If (nA == 1) .And. NXA->(DbRLock(Recno()))     //Atualiza o NXA com o primeiro vencimento das parcelas.
				NXA->NXA_DTVENC := ZXH->ZXH_VECMTO
				NXA->(MsUnLock())
			EndIf
			aParcelas[nA][1] := ZXH->ZXH_VECMTO  //Atualiza com o vencimento alterado anteriormente pelo usuario na fila de impressao.
		EndIf
	Next nA

End Sequence

RestArea(aArea)

Return aParcelas
