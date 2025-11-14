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
			SC6->(DbRecall())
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
	//-- Filtra data de entrega
	If mv_par06 = 1 //--Por pedido
		cQry += " AND SC5.C5_FECENT BETWEEN '" + DtoS(mv_par15) + "'"
		cQry += " AND '"+ DtoS(mv_par16) + "' "
	Else //--Por Item
		cQry += " AND SC6.C6_ENTREG BETWEEN '" + DtoS(mv_par15) + "'"
		cQry += " AND '"+ DtoS(mv_par16) + "' "

	EndIf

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
	EndIF
	oModel:Deactivate()

	RestArea(aArea)
Return 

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