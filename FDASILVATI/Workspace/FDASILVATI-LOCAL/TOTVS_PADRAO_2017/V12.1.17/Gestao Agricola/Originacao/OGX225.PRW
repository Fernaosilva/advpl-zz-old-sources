#include "protheus.ch"
#include "ogx225.ch"

#DEFINE _CRLF CHR(13)+CHR(10)
#DEFINE _NMODAGRO 67

/*** {Protheus.doc} OGX225A
Rotina chamada através do Pedido de Venda
MATA410/FATXFUN->A460Estorna()
Esta função irá validar se existe registro na tabela SC9 - Liberação de itens do pedido
relacionado com a NJ5 - Agendamento de carga. Caso existir retorna .F. e impede que a
função A460Estorna exclua o registro na SC9.
@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola ***/
Function OGX225A()
	Local lRet := .T.
	Local cAliasQry := GetNextAlias()
	Local cQuery   := ""
	Local lInverte   := .F.
	Local cMarca     := ""
	Local nTpEstorno

	//Se for liberacao automatica, permite atualizar SC9, pois e necessario alterar C9_BLCRED
	If IsInCallStack("A456LIBAUT")
		Return(lRet)
	EndIf

	//Verifica se o item já possui um agendamento - NJ5 relacionado
	cQuery := "SELECT distinct '1' Existe "
	cQuery += " FROM " + RetSqlName("SC9") + " SC9 "
	cQuery += " INNER JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL  = NJ5.NJ5_FILIAL AND "
	cQuery += " SC9.C9_PEDIDO  = NJ5.NJ5_NUMPV  AND
	cQuery += " SC9.C9_ITEM    = NJ5.NJ5_ITEM   AND
	cQuery += " SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND
	cQuery += " SC9.C9_SEQUEN  = NJ5.NJ5_SEQUEN
	cQuery += " WHERE SC9.C9_FILIAL = '" + fwxFilial("SC9") + " '"
	cQuery += " AND SC9.C9_PEDIDO   = '" + SC9->C9_PEDIDO + "' "
	cQuery += " AND SC9.C9_ITEM     = '" + SC9->C9_ITEM + "' "
	cQuery += " AND SC9.C9_PRODUTO  = '" + SC9->C9_PRODUTO + "' "

	//Se estiver sendo executado a função de estorno de liberação
	If IsInCallStack("Ma461Est2") .OR. IsInCallStack("Ma461Estor")
		cQuery += " AND SC9.C9_SEQUEN   = '" + SC9->C9_SEQUEN + "' "  //SEQUENCIA DO REGISTRO DA SC9

		Pergunte("MT461A",.F.)
		nTpEstorno := MV_PAR02
		If nTpEstorno = 2
			lInverte   := ThisInv()
			cMarca     := ThisMark()
			If ( lInverte )
				cQuery += "AND SC9.C9_OK<>'"+cMarca+"' "
			Else
				cQuery += "AND SC9.C9_OK='"+cMarca+"' "
			EndIf
		EndIf

		cQuery += " AND SC9.D_E_L_E_T_ <> '*' "
		cQuery += " AND NJ5.D_E_L_E_T_ <> '*' "

		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

		(cAliasQry)->(dbGoTop())
		IF (cAliasQry)->Existe = "1"
			lRet := .F.
			If IsInCallStack("MATA460A")
				Help(,, STR0009 /*"Atenção"*/,, STR0011 + SC9->C9_PEDIDO , 1, 0 )
				/*"Não é possível realizar o estorno. Existe Programação de Entrega relacionada ao pedido "*/
			EndIf
		EndIf
	EndIf

Return lRet

/** {Protheus.doc} OGX225B
Rotina chamada através do Pedido de Venda
MATA410->A410LinOk()
MATA410->A410ValDel
Esta função tem a finalidade de impedir a deleção da linha no GRID
no programa MATA410
@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola
**/
Function OGX225B(pRet)
	Local lRet := pRet
	Local cAliasQry := GetNextAlias()
	Local cQuery   := ""

	Default pRet := .T.

	If !( (IsInCallStack("A410LinOk")) .OR. (IsInCallStack("A410ValDel")) )
		Return pRet
	EndIf

	//Verifica se o item já possui uma liberação na SC9
	//com agendamento na NJ5
	cQuery := "SELECT distinct '1' Existe "
	cQuery += " FROM " + RetSqlName("SC9") + " SC9 "
	cQuery += " INNER JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL  = NJ5.NJ5_FILIAL AND "
	cQuery += " SC9.C9_PEDIDO  = NJ5.NJ5_NUMPV  AND
	cQuery += " SC9.C9_ITEM    = NJ5.NJ5_ITEM   AND
	cQuery += " SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND
	cQuery += " SC9.C9_SEQUEN  = NJ5.NJ5_SEQUEN
	cQuery += " WHERE SC9.C9_FILIAL = '" + fwxFilial("SC9") + " '"
	cQuery += " AND SC9.C9_PEDIDO   = '" + SC6->C6_NUM + "' "
	cQuery += " AND SC9.C9_ITEM     = '" + SC6->C6_ITEM + "' "
	cQuery += " AND SC9.C9_PRODUTO  = '" + SC6->C6_PRODUTO + "' "

	cQuery += " AND SC9.D_E_L_E_T_ <> '*' "
	cQuery += " AND NJ5.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

	(cAliasQry)->(dbGoTop())
	IF (cAliasQry)->Existe = "1"
		If (IsInCallStack("A410ValDel"))
			lRet := .F.
			//If IsBlind()
			// #O item não pode ser excluído pois possui registro de Liberação/Agendamento
			Alert(STR0001)
			//EndIf
		EndIf
	EndIf
Return lRet

/** {Protheus.doc} OGX225C
Rotina chamada através do Pedido de Venda
MATA410/FATXFUN->A440Qtdl()
Função para validar o saldo do item do pedido, verificando
a quantidade que está sendo liberada -  a quantidade que
já está na tabela SC9, MESMO que ainda não tenha sido
feito o agendamento na NJ5
@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola
**/
Function OGX225C(nQtdVen, nQtdLib)
	Local aArea := GetArea()
	Local lRet := .T.
	//Soma a quantidade de itens liberados com agendamento
	Local cAliasQry := GetNextAlias()
	Local cQuery    := ""
	Local nQtdLibC9 := 0
	Local nQtdSaldo := 0

	Default nQtdVen := 0
	Default nQtdLib := 0

	dbselectarea('SB5')
	dbSetOrder(1)
	if MsSeek(fwXfilial('SB5')+SC6->C6_PRODUTO) .and. (SB5->B5_SEMENTE=='1')
		//Na primeira etapa verifica se existe registro na SC9/NJ5
		//Se encontrar e a chamada da tela vier do MATA410, então não permite editar o campo
		//pois a liberação deve ser feita pela tela de liberação
		If IsInCallStack("MATA410")
			cQuery := "SELECT distinct '1' Existe "
			cQuery += " FROM " + RetSqlName("SC9") + " SC9 "
			cQuery += " INNER JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL  = NJ5.NJ5_FILIAL AND "
			cQuery += " SC9.C9_PEDIDO  = NJ5.NJ5_NUMPV  AND
			cQuery += " SC9.C9_ITEM    = NJ5.NJ5_ITEM   AND
			cQuery += " SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND
			cQuery += " SC9.C9_SEQUEN  = NJ5.NJ5_SEQUEN
			cQuery += " WHERE SC9.C9_FILIAL = '" + fwxFilial("SC6") + " '"
			cQuery += " AND SC9.C9_PEDIDO   = '" + SC6->C6_NUM + "' "
			cQuery += " AND SC9.C9_ITEM     = '" + SC6->C6_ITEM + "' "
			cQuery += " AND SC9.C9_PRODUTO  = '" + SC6->C6_PRODUTO + "' "
			cQuery += " AND SC9.D_E_L_E_T_ <> '*' "

			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
			(cAliasQry)->(dbGoTop())
			While !(Eof())
				If ((cAliasQry)->EXISTE) = "1"
					lRet := .F.
					//#"Já existe liberação de pedido com agendamento."
					//# "Utiliza a tela de Liberação de pedidos para liberar"
					//#"Efetuar novas liberações"
					MsgAlert( STR0002 + _CRLF + STR0003+ _CRLF + STR0004 )
					Return .F.
				EndIf
				Exit
			End
			dbclosearea(cAliasQry)
			cQuery := ""
		EndIf


		//Faz a validação do valor digitado com o saldo.
		cQuery := "SELECT (SUM(C9_QTDLIB)) QTD_LIBC9 "
		cQuery += "  FROM " +RetSqlName("SC9") +" SC9 "
		cQuery += " WHERE SC9.C9_FILIAL = '" + fwxFilial("SC6") + "' "
		cQuery += " AND SC9.C9_PEDIDO = '" + SC6->C6_NUM + "' "
		cQuery += " AND SC9.C9_ITEM = '" + SC6->C6_ITEM + "' "
		cQuery += " AND SC9.C9_BLCRED NOT IN ('03') "  //Registro estornado. (To-do: Verificar se este registro pode ser recuperado)
		cQuery += " AND SC9.D_E_L_E_T_ <> '*' "

		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

		(cAliasQry)->(dbGoTop())
		While !(Eof())
			If !Empty((cAliasQry)->QTD_LIBC9)
				nQtdLibC9 := (cAliasQry)->QTD_LIBC9
			EndIf
			Exit
		End

		IF nQtdLib > ( nQtdVen - nQtdLibC9 )
			nQtdSaldo := ( nQtdVen - nQtdLibC9 )
			//"A quantidade de liberação informada é superior ao saldo disponível: "
			MsgAlert(STR0005 + cValToChar(nQtdSaldo) )
			lRet := .F.
		EndIf
	Endif
	RestArea(aArea)
Return lRet


/** {Protheus.doc} OGX225D
Rotina chamada através do Pedido de Venda
MATA410/FATXFUN->A460Estorna()
Impede a deleção do registro na SC9 a partir do programa
Fatxfun->A460Estorna quando é feita a digitação do campo
quantidade liberada no programa mata410
@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola
**/
Function OGX225D(cAlias)
	Local lRet := .T.

	If IsInCallStack("MATA410")
		If .NOT.(OGX225A())
			(cAlias)->(DbRecall())
		EndIf
	EndIf
Return lRet


/** {Protheus.doc} OGX225e
Rotina chamada através do Pedido de Venda
MATA410/MATA410A->A410MULTT()
Impede a deleção do registro na SC9 a partir do programa
Fatxfun->A460Estorna quando é feita a digitação do campo
quantidade liberada no programa mata410
@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola
**/
Function OGX225E()
	Local lRet := .T.
	Local cAliasQry := GetNextAlias()
	Local nQtdVenSC6 := SC6->C6_QTDVEN
	Local nQtdVenMem := 0//M->C6_QTDVEN
	Local nQtdLibSum := 0
	Local nQtdLibC9  := 0
	Local nQtdLibMem := 0

	// Verificar todas as liberacoes validas para o pedido na digitacao da quantidade liberada
	cQuery := "SELECT (SUM(C9_QTDLIB)) QTD_LIBC9 "
	cQuery += "  FROM " +RetSqlName("SC9") +" SC9 "
	cQuery += " WHERE SC9.C9_FILIAL = '" + fwxFilial("SC6") + "' "
	cQuery += " AND SC9.C9_PEDIDO = '" + SC6->C6_NUM + "' "
	cQuery += " AND SC9.C9_ITEM = '" + SC6->C6_ITEM + "' "
	cQuery += " AND SC9.C9_BLCRED NOT IN ('03') "  //Registro estornado. (To-do: Verificar se este registro pode ser recuperado)
	cQuery += " AND SC9.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	(cAliasQry)->(dbGoTop())
	While !(Eof())
		If !Empty((cAliasQry)->QTD_LIBC9)
			nQtdLibC9 := (cAliasQry)->QTD_LIBC9
		EndIf
		Exit
	End

	RegToMemory("SC6", .F., .F.)
	nQtdVenMem := M->C6_QTDVEN
	If !Empty(M->C6_QTDLIB)
		nQtdLibMem := M->C6_QTDLIB
	EndIf

	//Total liberado na SC9 + Qtde sendo liberada no pedido
	nQtdLibSum := nQtdLibMem + nQtdLibC9
	IF ( nQtdVenMem < nQtdLibSum )
		// #"O campo Quantidade Vendida não pode ser inferior ao total já liberado." #"Total Liberado: "
		MsgAlert(STR0006+ _CRLF + ;
		STR0007+ cValToChar(nQtdLibSum) )
		lRet := .F.
	EndIf

	If IsInCallStack("MATA410")
		If .NOT.(OGX225G())
			DbSelectArea("SC6")
			SC6->( RecLock("SC6",.F.) )
			SC6->(DbRecall())
			SC6->(MsUnlock())
		EndIf
	EndIf
Return lRet

/** {Protheus.doc} OGX225f
Rotina chamada através do Pedido de Venda - MATA410
Ponto de entrada para criar criar no menu na acao relacionada
a opcao para Agendamento de carga
@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola
**/
Function OGX225F(paRotina)
	Local aRotina := paRotina
	//Agendamento de Carga
	aAdd(aRotina, {OemToAnsi(STR0008),"AGRA870"	,0, 3, 0 ,NIL} )

Return aRotina


/*** {Protheus.doc} OGX225G
Rotina chamada através do Pedido de Venda
MATA410/FATXFUN->A460Estorna()
Esta função irá validar se existe registro na tabela SC9 - Liberação de itens do pedido
relacionado com a NJ5 - Agendamento de carga. Caso existir retorna .F. e impede que a
função A460Estorna exclua o registro na SC9.

@author: 	Marcelo R. Ferrari
@since: 	08/11/2016
@Uso: 		SIGAAGR - Gestão Agrícola ***/
Function OGX225G()
	Local lRet := .T.
	Local cAliasQry := GetNextAlias()
	Local cQuery   := ""
	Local lInverte   := .F.
	Local cMarca     := ""

	//Verifica se o item já possui um agendamento - NJ5 relacionado
	cQuery := "SELECT distinct '1' Existe "
	cQuery += " FROM " + RetSqlName("SC9") + " SC9 "
	cQuery += " INNER JOIN " + RetSqlName("NJ5") + " NJ5 ON SC9.C9_FILIAL  = NJ5.NJ5_FILIAL AND "
	cQuery += " SC9.C9_PEDIDO  = NJ5.NJ5_NUMPV  AND
	cQuery += " SC9.C9_ITEM    = NJ5.NJ5_ITEM   AND
	cQuery += " SC9.C9_PRODUTO = NJ5.NJ5_PRODUT AND
	cQuery += " SC9.C9_SEQUEN  = NJ5.NJ5_SEQUEN
	cQuery += " WHERE SC9.C9_FILIAL = '" + fwxFilial("SC9") + " '"
	cQuery += " AND SC9.C9_PEDIDO   = '" + SC6->C6_NUM + "' "
	cQuery += " AND SC9.C9_ITEM     = '" + SC6->C6_ITEM + "' "
	cQuery += " AND SC9.C9_PRODUTO  = '" + SC6->C6_PRODUTO + "' "
	cQuery += " AND SC9.D_E_L_E_T_ <> '*' "
	cQuery += " AND NJ5.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

	(cAliasQry)->(dbGoTop())
	IF (cAliasQry)->Existe = "1"
		lRet := .F.
	EndIf

Return lRet

/*/{Protheus.doc} OGX225H
Função de chamada SQL com novo select para selecionar programações de entrega aprovadas na montagem de carga(OMSA200)
@author joaquim.burjack
@since 01/02/2017
@type function
/*/
Function OGX225H(lLocalEnt,lFreteEmb,nTipoOper,l200Auto,lTransp,cPaisLoc)
	Local cQry

	cQry := "SELECT C9_FILIAL,C9_PRODUTO,C9_CLIENTE,C9_LOJA,C9_QTDLIB,C9_PRCVEN,"
	cQry += "C9_PEDIDO,C9_ITEM,C9_SEQUEN,C9_ENDPAD,SC9.R_E_C_N_O_ RECNO,"
	cQry += "B1_TIPCAR,SB1.R_E_C_N_O_ RECSB1,"
	cQry += "SC5.C5_LOJAENT,SC5.C5_TIPO,SC5.R_E_C_N_O_ RECSC5 "
	If	lLocalEnt
		cQry += ",SC5.C5_CLIENT"
	EndIf
	If	lFreteEmb
		cQry += ",SC5.C5_TPFRETE"
	EndIf
	cQry += " FROM "+RetSqlName('SC9')+" SC9, "
	cQry += RetSqlName('NJ5')+" NJ5, "
	cQry += RetSqlName('SC5')+" SC5, "
	cQry += RetSqlName('SC6')+" SC6, "
	cQry += RetSqlName('SB1')+" SB1 "
	cQry += " WHERE "
	If	nTipoOper == 1
		cQry += "C9_FILIAL ='"+xFilial("SC9")+"'"
	Else
		cQry += "C9_FILIAL >= '"+ Padr(mv_par09, Len(SC9->C9_FILIAL)) +"' AND C9_FILIAL <= '"+Padr(mv_par10, Len(SC9->C9_FILIAL))+"'"
	EndIf
	cQry += " AND C9_CARGA    = '"+Space(Len(SC9->C9_CARGA)) +"'"
	cQry += " AND C9_SEQCAR   = '"+Space(Len(SC9->C9_SEQCAR))+"'"
	cQry += " AND C9_PEDIDO  >= '"+mv_par01+"' AND C9_PEDIDO  <='"+mv_par02+"'"
	cQry += " AND C9_CLIENTE >= '"+mv_par03+"' AND C9_CLIENTE <='"+mv_par04+"'"
	cQry += " AND C9_LOJA    >= '"+mv_par13+"' AND C9_LOJA    <='"+mv_par14+"'"
	cQry += " AND C9_ENDPAD  >= '"+mv_par07+"' AND C9_ENDPAD  <='"+mv_par08+"'"
	cQry += " AND C9_DATALIB >= '"+Dtos(mv_par11)+"'"
	cQry += " AND C9_DATALIB <= '"+Dtos(mv_par12)+"'"
	cQry += " AND C9_LOCAL BETWEEN '"+mv_par17+ "' AND '"+mv_par18+"'"
	cQry += " AND C9_BLCRED   = '"+Space(Len(SC9->C9_BLCRED))+"'"
	//cQry += " AND C9_BLEST    = '"+Space(Len(SC9->C9_BLEST)) +"'"
	cQry += " AND C9_TPCARGA  = '1'"
	If SC6->(FieldPos("C6_INTROT")) > 0 .And. !l200Auto
		cQry += " AND C6_INTROT	 <> '2'"
	EndIf
	cQry += " AND SC9.D_E_L_E_T_ <> '*'"
	If	nTipoOper == 1
		cQry += " AND SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
	Else
		cQry += " AND SB1.B1_FILIAL = " +OsFilQry("SB1","SC9.C9_FILIAL")
	EndIf
	cQry += " AND SB1.B1_COD = C9_PRODUTO"
	cQry += " AND SB1.D_E_L_E_T_ <> '*'"
	cQry += " AND SC5.C5_FILIAL = SC9.C9_FILIAL"
	cQry += " AND SC5.C5_NUM = SC9.C9_PEDIDO"
	If !lTransp
		cQry += " AND SC5.C5_TRANSP = '"+Space(Len(SC5->C5_TRANSP))+"'"
	EndIf
	cQry += " AND SC6.D_E_L_E_T_ <> '*'"
	cQry += " AND SC6.C6_FILIAL = SC9.C9_FILIAL"
	cQry += " AND SC6.C6_NUM = SC9.C9_PEDIDO"
	cQry += " AND SC6.C6_ITEM = SC9.C9_ITEM"
	cQry += " AND SC6.C6_PRODUTO = SC9.C9_PRODUTO"
	//Independente do tipo de aglutinação, sempre busco o intervalo na liberação
	//Isso me garante tbm que a liberação sempre vai existir nesse momento.
	cQry += " AND SC9.C9_DATENT BETWEEN '" + DtoS(mv_par15) + "'"
	cQry += " AND '"+ DtoS(mv_par16) + "' "

	cQry += " AND NJ5.D_E_L_E_T_ <> '*' "
	cQry += " AND SC9.C9_FILIAL = NJ5.NJ5_FILIAL "
	cQry += " AND SC9.C9_PEDIDO = NJ5.NJ5_NUMPV    "
	cQry += " AND SC9.C9_ITEM   = NJ5.NJ5_ITEM     "
	cQry += " AND SC9.C9_SEQUEN = NJ5.NJ5_SEQUEN   "
	cQry += " AND SC9.C9_PRODUTO = NJ5.NJ5_PRODUT  "
	cQry += ""
	cQry += " AND (NJ5.NJ5_STATUS = 2 OR NJ5.NJ5_STATUS = 3) "

	cQry += " AND SC5.D_E_L_E_T_ = ' '"

	If	cPaisLoc <> "BRA"
		cQry += " AND C9_REMITO ='"+Space(Len(SC9->C9_REMITO))+"'"
		cQry += " AND SC5.C5_NUM    = SC9.C9_PEDIDO"
		cQry += " AND SC5.C5_DOCGER <> '3'"
	EndIf

Return cQry


/*/{Protheus.doc} OGX225I
// Responsável pela geração automática de agendamento(GFE) a partir da montagem de carga(OMS).
@author brunosilva
@since 10/02/2017
@version undefined
@param nOperation, numeric, descricao
@param cVeiculo, characters, descricao
@param cMotorista, characters, descricao
@param nRoman, numeric, descricao
@param cDakTransp, characters, descricao
@type function
/*/
Function OGX225I(nOperation,cVeiculo,cMotorista,cDakTransp,nRoman,cCarga,cSequen,cOper,cSeqOp)
	Local aArea := GetArea()
	Local oModel := FWLoadModel("GFEA517")
	Local cSql := {}

	Default cDakTransp := Criavar("A4_COD",.F.)

	dbSelectArea("GWV")
	dbSetOrder(7)
	If !(dbSeek(FWxFilial("GWV")+nRoman))
		oModel:SetOperation( 3 )
		nNrAgen := GETSXENUM("GWV","GWV_NRAGEN")		
	Else
		oModel:SetOperation( 4 )
		nNrAgen := GWV->GWV_NRAGEN

	EndIf

	oModel:Activate()

	If !oModel:IsActive()
		cMsg := oModel:GetErrorMessage()[6]
		lRet := .F.
		RollBackSX8()
	Else
		cSql := " FROM  " + RetSqlName("NJ5") + " NJ5,  " + RetSqlName("SC9") + " SC9 "
		cSql += " WHERE SC9.C9_FILIAL = NJ5.NJ5_FILIAL "
		cSql += "  AND SC9.C9_PEDIDO = NJ5.NJ5_NUMPV    "
		cSql += "  AND SC9.C9_ITEM   = NJ5.NJ5_ITEM     "
		cSql += "  AND SC9.C9_SEQUEN = NJ5.NJ5_SEQUEN   "
		cSql += "  AND SC9.C9_PRODUTO = NJ5.NJ5_PRODUT  "
		cSql += "  AND SC9.C9_CARGA  = '"+ cCarga +"'   "
		cSql += "  AND SC9.C9_SEQCAR = '"+ cSequen +"'  "
		cSql += "  AND SC9.D_E_L_E_T_ <> '*'            "
		cSql += "  AND NJ5.D_E_L_E_T_ <> '*'            "

		oModel:SetValue('GFEA517_GWV', 'GWV_NRAGEN', nNrAgen )
		oModel:SetValue('GFEA517_GWV', 'GWV_SEQ', cSeqOp )
		oModel:SetValue('GFEA517_GWV', 'GWV_CDEMIT', cDakTransp )	
		oModel:SetValue('GFEA517_GWV', 'GWV_CDOPER', cOper)
		oModel:SetValue('GFEA517_GWV', 'GWV_DTAGEN', STOD(GetDataSql( "SELECT NJ5.NJ5_DTPROG" + cSql ) ))
		oModel:SetValue('GFEA517_GWV', 'GWV_HRAGEN', GetDataSql( "SELECT NJ5.NJ5_HRPROG" + cSql ) )
		oModel:SetValue('GFEA517_GWV', 'GWV_NRROM' , nRoman )

		//Inserção ddas tabela de Veiculo e Motorista!
		If !(Empty(M->GWN_CDTPVC))
			oModel:SetValue('GFEA517_GWY', 'GWY_NRAGEN', nNrAgen)
			oModel:SetValue('GFEA517_GWY', 'GWY_CDTPVC', M->GWN_CDTPVC)
		EndIf

		If !(Empty(M->GWN_CDMTR))
			oModel:SetValue('GFEA517_GX1', 'GX1_NRAGEN', nNrAgen)
			oModel:SetValue('GFEA517_GX1', 'GX1_CDMTR', M->GWN_CDMTR)
		EndIf

		FWFORMCOMMIT(oModel)
		ConfirmSX8()	
	EndIF
	oModel:Deactivate()

	RestArea(aArea)
Return 


/*/{Protheus.doc} OGX225K
//TODO Descrição auto-gerada.
@author silvana.torres
@since 11/09/2017
@version undefined

@type function
/*/
Function OGX225K(cFil, cCod, cSeqCar)
	Local aArea 	:= GetArea()
	Local lRet  	:= .T.
	Local cNrRom 	:= cCod + cSeqCar

	dbSelectArea("GWV")
	dbSetOrder(7)

	If (MsSeek(cFil+cNrRom) .and. (GWV->GWV_SIT <> '3')) 
		Help(,, STR0009 /*"Atenção"*/,, STR0010 /*"Não é possível estornar uma montagem de carga quando houver agendamento. Exclua o agendamento e depois realize o estorno da montagem de carga."*/, 1, 0 )
		lRet = .F.
	endIf

	RestArea(aArea)

Return lRet


/*{Protheus.doc} OGX225L
Valida a Eliminação de um resíduo
@author jean.schulze
@since 27/09/2017
@version undefined

@type function
*/
Function OGX225L()
	Local lRet := OGX225G()
	if !lRet //temos NJ5 Vinculada
		Help(,, STR0009 /*"Atenção"*/,, "Não é possível eliminar resíduos de um pedido quando houver programação de entrega para o mesmo.", 1, 0 )		
	endif
return lRet

Static Function GetDataSql(cSql)
	Local uRet := NIL
	Local cAliasTmp := GetNextAlias()
	Local aStrut := {}

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), cAliasTmp, .F., .T.)    

	dbSelectArea(cAliasTmp)
	(cAliasTmp)->(dbGoTOp()) 

	aStrut:= (cAliasTmp)->(DBStruct())

	uRet := (cAliasTmp)->&(aStrut[1][1])
	(cAliasTmp)->(DbcloseArea())

Return uRet

/*/{Protheus.doc} AGRMVCDel
// Função genérica p/ exclusão em telas MVC sem a explosão da tela.
@author brunosilva
@since 08/05/2017
@version undefined
@param cModel = Fonte que contem o Model onde será feita a exclusão.
@type function
/*/
Function AGRMVCDel(cModel)

	Local aErro := {}
	Local oModel := FwLoadModel(cModel)

	If MSGYESNO( "Atenção", "Confirmar a exclusão?" )
		oModel:SetOperation(MODEL_OPERATION_DELETE)
		//Executa a validação real de exclusão
		If !oModel:Activate() .Or. !oModel:VldData()
			aErro := oModel:GetErrorMessage()
			Help(,, "Atenção",,( AllToChar(aErro[6]) + CRLF +;
			AllToChar(aErro[7]) + CRLF + CRLF +;
			"Campo: " + AllToChar(aErro[2]) + CRLF +;
			"Valor: " + AllToChar(aErro[9])) , 1, 0 )
			oModel:DeActivate()
			FreeObj(oModel)
		Else
			oModel:CommitData()
			oModel:DeActivate()
			FreeObj(oModel)
		End
	End
Return 

/*/{Protheus.doc} OGX225NF
// Responsável pelo tratamento da moeda que vai pra nota fiscal se o PV for gerado 
// por um Acordo de troca. (Moeda  = NKT_VRPAUT) e não a moeda do dia.
@author brunosilva
@since 24/05/2017
@version undefined
@type function
/*/
Function OGX225MOE()
	Local aArea    := GetArea()
	Local nRet     := nOgTxTroca
	Local lTroca   := .F.
	Local cTrc     := Nil

	cTrc := Posicione("SC5",1,FWxFilial("SC5")+SC5->C5_NUM,"C5_TRCNUM")
	If !Empty(cTrc)
		nRet := Posicione("NKT",1,FWxFilial("NKT")+cTrc,"NKT_VRPAUT")
	EndIf

	RestArea(aArea)
Return nRet

/*/{Protheus.doc} OGX225J
//TODO Descrição auto-gerada.
@author bruna.rocio
@since 15/08/2017
@version undefined
@param aParam, array, descricao
@type function
/*/
Function OGX225J(aParam)
	Local nPrcVen	:= aParam[1]
	Local nPrUnit	:= aParam[2]
	Local aVar	 	:= {}
	Local x1        := 0
	Local aLPvlNfs  := aParam[3]
	Local lUltimo   := .F.
	Local lAdd      := .T.
	Local Dolly     := {}

	Private nTam       := len(aLPvlNfs)
	Private nTamI1     := len(aLPvlNfs[1])    
	Private nOgTxTroca := 0
	Private nTotDocOM  := 0
	If Empty(SC9->C9_CARGA)
		Return aParam
	Else
		If !(IsInCallStack("AGRA900"))
			Private lOGNFTRC := (SuperGetMV("MV_AGRUBS"))
		EndIf 

		nTotDocOM += a410Arred( SC9->C9_PRCVEN   *  SC9->C9_QTDLIB    ,"C6_VALOR")

		For x1 := 1 to nTamI1
			If ValType(aLPvlNfs[1, x1]) = 'A' .AND. Len(aLPvlNfs[1, x1]) = 3 
				lAdd := !(aLPvlNfs[1, x1, 1] == "nTRCTotMER")
			EndIf
		Next x1 

		If lAdd  
			//Adiciono um novo elemento no ponteiro do Array que deve guardar
			//a somatória do valor das mercadorias como a variável nTRCTotMER (agra900)
			aAdd( aLPvlNfs[1], {"nTRCTotMER", 0, 0} )
			nTamI1 := nTamI1 + 1
		EndIF

		//---- Agroindustria
		// Para Levar para o padrão devo  Copiar o IF Inteiro e ajustar na altura o m460prc, para averiguar se é do trocas
		If FindFunction("OGXUtlOrig") 		//Encontra a função
			If OGXUtlOrig()					// Retorna se tem integração com Agro/originação modulo 67
				If (FindFunction("fOGTxBart1"))	//Encontra a função
					aVar 	 := fOGTxBart1(aParam[1], aParam[2], aLPvlNfs )   // preço de venda e  preço unitario
					nPrcVen  := aVar[1]
					nPrUnit  := aVar[2]
					aLPvlNfs := aVar[3]
					lUltimo  := aVar[4]
				EndIf
			EndIf
		EndIf
		//------

		If lUltimo
			//Como o Array aLPvlNfs[]1] foi descaracterizado para guardar o total das mercadorias,
			//este elemento é eliminado voltando ao tamanho original
			Dolly := aClone(aLPvlNfs[1])
			aLPvlNfs[1] := {}
			x1 := 0
			For x1 := 1 to nTamI1 - 1
				aAdd(aLPvlNfs[1], Dolly[x1])
			Next x1
		EndIf
	Endif
Return aVar

/** {Protheus.doc} OGX
Rotina para Calculo da Conversão utilizando a
Taxa de moeda especifica do Acordo de Trocas

@param:		-   Preço de Venda
-	Preço Unitario
@Retorno: 	-	Array com 2 posicoes
-	Array[1]	-> Preço de    Venda Convertido pela Txa do Acordo Trocas
-	Array[2]	-> Preço 	Unitario Convertido pela Txa do Acordo Trocas
@author: 	-	Equipe AgroIndustria
@since: 	-	10/08/2016
@Uso: 		-	SIGAARM - Originação de Grãos
*/
Function fOGTxBart1(pPrcVenda, pPrcUnit, pPvlNfs)

	Local nMenorVrUn	:= 0
	Local nPrcVenda	 := pPrcVenda
	Local nPrcUnit	 := pPrcUnit

	Local nC6Qtdven	 := SC6->C6_QTDVEN
	Local nC6VALOR	 := SC6->C6_VALOR
	Local nTotItem   := A410ARRED(xMoeda(nC6VALOR,SC5->C5_MOEDA,1,ddatabase,8) ,'D2_TOTAL')
	Local cDocUltIt	 :=  pPvlNfs[nTam, 1 ] + pPvlNfs[nTam, 2 ]  //Identifica o ultimo item que compoe a NF ( SC9->C9_PEDIDO,SC9->C9_ITEM )
	Local lUltimo    := .F.
	Local nTRCTotMER := pPvlNfs[1, nTamI1, 2 ]	
	Local nTRCTotDoc := pPvlNfs[1, nTamI1, 3 ]
	Local lTemTrc 	 := .F.

	If FindFunction("OGX225MOE") .AND. (SuperGetMV("MV_AGRUBS"))
		nOgTxTroca := OGX225MOE()

		if nOgTxTroca > 0
			lTemTrc := .T.
			nTotItem   := A410ARRED(nC6Valor * nOgTxTroca, 'D2_TOTAL')
		endIf
	EndIf

	if lTemTrc 
		nTRCTotDoc +=  A410ARRED( nTotDocOM * nOgTxTroca, 'D2_TOTAL' )
		pPvlNfs[1, nTamI1, 3 ]	:= nTRCTotDoc

		//----Variavel Private Agra900 -----

		If Type("lOGNFTRC") == "L" .and.  lOGNFTRC == .t. // Indica que é um processo do Trocas

			/*	IF ! Type("nTRCTotMER") == "N"    // tem q vir do AGRA900
			_SetNamedPrvt( "nTRCTotMER" 	, 0 										, "MAPVLNFS" )   	// Total das Mercadorias Pela NF
			_SetNamedPrvt( "nOgTxTroca" 	, 61									, "MAPVLNFS" )   		// Txa Utilizada no Acordo de Trocas
			_SetNamedPrvt( "nTrcTotDoc"		, A410ARRED( 1834.25 * nOgTxTroca, 'D2_TOTAL' )	, "MAPVLNFS" )	// total das Mercadorias Pelo PV
			_SetNamedPrvt(  "cDocUltIt"		, '01488105' 								, "MAPVLNFS" )   	// identifica o Ultimo item Do Docto SC6->(C6_PEDIDO + C6_ITEM)
			EndIF
			*/		

			nPrcVenda	:=  a410arred(nTotItem / nC6Qtdven, 'D2_PRCVEN')

			nPrcVenda 	:=  fOGChkBar1(nPrcVenda , nOgTxTroca,.F. )

			nTotItem   	:= A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	//Total Calc. do Item

			nTotDocOM += a410Arred( SC9->C9_PRCVEN   *  SC9->C9_QTDLIB    ,"C6_VALOR")

			IF SC6->(C6_NUM + C6_ITEM ) == cDocUltIt // É o Ultimo item do Faturamento da Troca					
				lUltimo    := .T.
				IF ! ( nTRCTotMER +  nTotItem ) = nTrcTotDoc	// Indica que o Total da NF. em Moeda 1, NAO Bate com o 
					// Total de Moeda 1 encontrado pelo total dos itens que compoe a NF x pela taxa do trocas
					// Ex total Doc (Baseando em um PV) = 256,24 * Taxa Troca = 66,436 = (256,24 * 66,436 = 17023,56)
					// Tenho que ter o total da NF. exatamente Igual para garantir a Taxa do Trocas 
					//Ajustando o Arredondamento
					nMenorVrUn := 1/VAL('1'+STRZERO(0,TamSx3('C6_PRCVEN')[2]))	// Menor unidade a Adicionar no Vr. Unitario
					IF ( nTRCTotMER +  nTotItem ) > nTrcTotDoc    				// Indica que o Total Calc. na NF. está maior entao tenho q diminuir o Vr. unitario
						nMenorVrUN *= (-1 ) 	//Tenho q Subtrair
					EndIF
					nCalc := ( nTRCTotMER +  nTotItem ) - nTrcTotDoc

					While (nCalc  != 0)//( nTRCTotMER +  nTotItem ) = nTrcTotDoc	
						/*If ABS(nCalc) > 0.1
						nMenorVrUN := 0.1

						ElseIf ABS(nCalc) > 0.01
						nMenorVrUN := 0.01

						ElseIf ABS(nCalc) > 0.001
						nMenorVrUN := 0.001

						ElseIf ABS(nCalc) > 0.0001
						nMenorVrUN := 0.0001

						Else*/
						If ABS(nCalc) > 0.00001
							nMenorVrUN := 0.00001

						ElseIf ABS(nCalc) > 0.000001
							nMenorVrUN := 0.000001
						EndIf

						IF nCalc > 0
							nMenorVrUN *= (-1 )
						Else
							nMenorVrUN *= ( 1 )
						EndIF			

						nPrcVenda += nMenorVrUN
						nTotItem  := A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	

						nCalc := ( nTRCTotMER +  nTotItem ) - nTrcTotDoc
					EndDO

					nPrcVenda 	:=  fOGChkBar1(nPrcVenda , nOgTxTroca,.T. )

				EndIF

			ELSE
				nTRCTotMER   += nTotItem
				pPvlNfs[1, nTamI1, 2] := nTRCTotMER 
			EndIF
			nPrcUnit := nPrcVenda
		Else // Mesmo não sendo de troca tenho q converter pois estou utilizando o PE, para o padrao devo tirar fora
			nPrcVen	:= xMoeda(nPrcVen,SC5->C5_MOEDA,1,dDataBase,8)
			nPrUnit	:= xMoeda(nPrUnit,SC5->C5_MOEDA,1,dDataBase,8)
		EndIF
	endIf

return ( {nPrcvenda, nPrcunit, pPvlNfs, lUltimo  } )


/** {Protheus.doc} OGX
Função Auxiliar para Averiguar que o vr. de venda/unitario
encontrado na conversão; Se dividido pela taxa de conversão 
resulte no valor unitario do PV;

@param:		-   nPrcVenda	-	Preço de Venda
-	nOgTxTroca	-	Txa de Conversão
-   lUltimItem	-	Indica se é o ultimo Item do docto fiscal
@Retorno: 	-	Preço de Venda
@author: 	-	Equipe AgroIndustria
@since: 	-	10/08/2016
@Uso: 		-	SIGAARM - Originação de Grãos
*/
Function fOGChkBar1(nPrcVenda , nOgTxTroca, lUltimItem )
	Local nMenorVrUn	:= 0
	Local nTotitem		:= 0
	Local nPrcVndAux	:= 0
	Local nValor        := 0

	nMenorVrUn := 1/VAL('1'+STRZERO(0,TamSx3('C6_PRCVEN')[2]))			// Menor unidade a Adicionar no Vr. Unitario

	IF ! a410arred(nPrcVenda / nOgTxTroca, 'C6_PRCVEN') = SC9->C9_PRCVEN .and. ! lUltimItem 	// Indica que o Vr. Unitario encontrado convertido para
		// a Moeda do PV não está correspondente ao do PV
		//Garanto q o Vr. unitario encontrato , qdo convertido para MOEDA do PV
		// Fique igual ao do PV
		IF a410arred(nPrcVenda / nOgTxTroca, 'C6_PRCVEN') > SC9->C9_PRCVEN  // Indica que o Vr. Unitario na Moeda do PV esta <  que o Vr. que está no PV
			nMenorVrUN *= (-1 ) 	//Tenho q Subtrair
		EndIF

		nValor := A410ARRED( nPrcVenda / nOgTxTroca, 'C6_PRCVEN') 
		While ! nValor  = SC9->C9_PRCVEN
			/*If (SC9->C9_PRCVEN - nValor ) > 0.001
			nMenorVrUN := 0.001
			ElseIf (SC9->C9_PRCVEN - nValor) > 0.0001
			nMenorVrUN := 0.0001
			Else*/If (SC9->C9_PRCVEN - nValor) > 0.00001
			nMenorVrUN := 0.00001
		ElseIf (SC9->C9_PRCVEN - nValor) > 0.000001
			nMenorVrUN := 0.000001
		EndIf

		nPrcVenda += nMenorVrUN
		nValor := A410ARRED( nPrcVenda / nOgTxTroca, 'C6_PRCVEN')
	EndDO

	IF nMenorVrUn > 0
		nMenorVrUN *= (-1 )
	Else
		nMenorVrUN *= ( 1 )
	EndIF

	nTotItem   	:= A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	//Total Calc. do Item

	nPrcVndAux := nPrcVenda
	While (.t.)
		IF A410ARRED( nPrcVndAux * SC9->C9_QTDLIB, 'D2_TOTAL') == nTotItem .and.;
		A410ARRED( nPrcVndAux / nOgTxTroca, 'C6_PRCVEN') == SC9->C9_PRCVEN
			nPrcVenda := nPrcVndAux
			nPrcVndAux += nMenorVrUN
		Else
			Exit
		EndIF
	EndDO
	ElseIF lUltimItem // Quando é o Ultimo 
		nTotItem   	:= A410ARRED( nPrcVenda * SC9->C9_QTDLIB, 'D2_TOTAL') 	//Total Calc. do Item

		nPrcVndAux := nPrcVenda
		While (.t.)
			nPrcVndAux += nMenorVrUN
			IF A410ARRED( nPrcVndAux * SC9->C9_QTDLIB, 'D2_TOTAL') == nTotItem
				Exit
			Else
				nPrcVenda := nPrcVndAux
			EndIF
		EndDO
	EndIF

Return( nPrcVenda )		
