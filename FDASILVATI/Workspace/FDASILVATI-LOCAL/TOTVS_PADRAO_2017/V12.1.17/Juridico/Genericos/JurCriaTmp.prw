#include 'protheus.ch'
#include 'jurcriatmp.ch'


//-------------------------------------------------------------------
/*/{Protheus.doc} JurCriaTmp()
Cria uma tabela temporária e Array essa tabela ser exibida em um Browser a partir de uma query
Retornar objeto da tabela tabela temporária e Arrays para montar um FWFormBrowse.

@param  cTmpTable  Alias da tabela temporária
@param  cQryNCnt   Query contendo o select para carregar a tabela temporária
                   Obs: Se no WHERE da query houver um "OR" , colocar o WHERE da query entre Parênteses
                   Exemplo: "WHERE (... AND ... AND ... OR ... AND ...)"
@param  cNomeTab   Nome da tabela para criar os índices conforme os campos da query - Opcional
@param  aIdxAdic   Array com os índices que devem ser criados no Browser/tabela temporária - Opcional
                   Exemplo: aIdxAdic[nI][1] Nome do índice.
                            aIdxAdic[nI][2] Expressão ("NVE_FILIAL+NVE_TITULO")
                            aIdxAdic[nI][3] Tamanho do índice (202)
@param  aStruAdic  Estrutura adicional para incluir na tabela temporária caso exista na query. - Opcional
        Ex: aStruAdic[n][1] "NVE_SITUAC"     //Nome do campo
            aStruAdic[n][2] "Situação"       //Descrição do campo
            aStruAdic[n][3] "C"              //Tipo
            aStruAdic[n][4] 1                //Tamanho
            aStruAdic[n][5] 0                //Decimal
            aStruAdic[n][6] "@X"             //Picture

@param  aCmpAcBrw   Array simples com os campos onde o X3_BROWSE está como NÃO
                    mas que devem aparecer no Browse (independentemente do seu uso)

@param  aCmpNotBrw  Array simples com os campos onde o X3_BROWSE está como SIM
                    mas que NÃO devem aparecer no Browse (independentemente do seu uso)

@param lOrdemQry

@Param lInsert      .T. habilita a insersão na tabela temporaria. Padarão = .T.

@param aTitCpoBrw    Array composto com o nome do campo e o título que será utilizado no browse (Ignora Título do X3_TITULO) 
		Ex: aStruAdic[n][1] "A1_COD"     		//Nome do campo
            aStruAdic[n][2] "Código do Cliente" //Título do campo
			aStruAdic[n][1] "A1_CGC"          	//Nome do campo
            aStruAdic[n][2] "CPF do Cliente"   //Título do campo

@return aRet Array contendo:
                      [n][1] FWTemporaryTable
                      [n][2] Campos da tabela para o FWFormBrowse e FwMarkBrowse
                      [n][3] Index para o Browse
                      [n][4] Campos da tabela para o FwMarkBrowse

@obs Index são criados conforme cNomeTab e aIdxAdic
           Será criado no máximo 35 index

@author Bruno Ritter
@since 30/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurCriaTmp(cTmpTable, cQryNCnt, cNomeTab, aIdxAdic, aStruAdic, aCmpAcBrw, aCmpNotBrw, lOrdemQry, lInsert, aTitCpoBrw)
Local aRet       := {}
Local aArea      := GetArea()
Local aAreaSIX   := SIX->(GetArea())
Local nTamanho   := 0
Local aOpcoes    := {}
Local cOpcoes    := ''
Local aStruDest  := {}
Local aFieldsO    := {}
Local aFields    := {}
Local aFieldsM   := {} //Campos destinados para o FwMarkBrowse
Local cIndExpr   := ""
Local cIndice    := ''
Local cNomInd    := ''
Local cCarcInd   := "123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aIndexDb   :={}
Local oTmpTable  := Nil
Local nI         := 1
Local nZ         := 1
Local nIdx       := 1
Local cInsert    := ''
Local cCamposQry := ''
Local cTitulo    := ''
Local cQryRes    := GetNextAlias()
Local aStruQry   := {}
Local cQryNull   := ''
Local aCamposQry := {}
Local aStruVirt  := {}
Local aOrder     := {}
Local lLimExc    := SuperGetMv( "MV_JLIMEXC", .F. , "2" ) == "1" //Indica se emite pré-fatura para Contratos com o limite geral excedido? (1-Sim; 2-Não)
Local lIs202Fil  := FwIsInCallStack("J202Filtro")
Local cRealName  := ''
Local cContrAux  := ""
Local cContrRet  := "" //Contratos que estão com limite excedido e devem ser retirados
Local nSaldo     := 0
Local nPos       := 0
Local aLimite    := {}
Local aTmpFld    := {}
Local aTmpFldM   := {}
Local lRetira    := .F.
Local aCampo     := {}
Local nDecimal   := 0
Local cTipo      := ''
Local nOrdem     := 0
Local nPosTitulo := 0
Local cIntBrw    := ''
Local lNivBrw    := .F.
Local lBrowse    := .F.
Local lUsado     := .F.
Local lVirtual   := .F.
Local lCmpAdic   := !Empty(aStruAdic)  //Tem campos adicionais
Local lTitCpoBrw := !Empty(aTitCpoBrw) //Tem títulos específicos
Local lCmpNotBrw := !Empty(lCmpNotBrw) //Campos removidos do browse

Default cTmpTable   := GetNextAlias()
Default cNomeTab    := ''
Default aIdxAdic    := {}
Default aStruAdic   := {}
Default aCmpAcBrw   := {}
Default aCmpNotBrw  := {}
Default lOrdemQry   := .F.
Default lInsert     := .T.
Default aTitCpoBrw  := {}

//-------------------------------------------------------------------
//Processando a query para receber os campos utilizados
//-------------------------------------------------------------------
cQryNull := StrTran (cQryNCnt, 'WHERE', 'WHERE 1 = 2 AND ') //Alterando a query para não retorna nenhum valor.
cQryNull := ChangeQuery(cQryNull, .F.)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQryNull ), cQryRes, .T., .F. )

aStruQry := DBStruct()
(cQryRes)->(DbCloseArea())

For nZ := 1 To Len(aStruQry) 
	Aadd(aCamposQry, aStruQry[nZ][1])
	
	Iif (Empty(cCamposQry), , cCamposQry += " ," )
	cCamposQry += aStruQry[nZ][1]
Next nZ

//-------------------------------------------------------------------
// Criando Índices
//-------------------------------------------------------------------

If ( !Empty(cNomeTab) )
	nI := 1
	While (!Empty(cIndExpr := &(cNomeTab)->( IndexKey( nI ) )) .AND. nI <= 35 ) //35 Quantidade máxima de caracteres (cCarcInd) para index
		cIndice := cNomeTab+ SubStr( cCarcInd, nI , 1 )

		If(JA070VEIDX(cIndExpr,aCamposQry) .Or. (Len(aCamposQry) == 0) )//Verifica se todos os campos do índice estão na query.
			If SIX->(dbSeek( cIndice ) )
				cNomInd := allTrim(SIX->(SixDescricao()))
			Else
				cNomInd := cIndExpr
			EndIF

			If (aScan(aOrder, { |aX| cIndExpr $ aX[2][1][5]})) == 0 //Verifica duplicidade nos índices
				Aadd(aOrder, {cNomInd,{{"","C",JurIndxTam(cIndExpr),0,cIndExpr,}},nIdx,.T.})
				Aadd(aIndexDb, {cNomeTab+cValtoChar(nIdx), JurIndTraA(cIndExpr)})
				nIdx++
			EndIf

		EndIf
		nI++
	EndDo
EndIf

For nI := 1 To Len(aIdxAdic)
	If (aScan(aOrder, { |aX| aIdxAdic[nI][2] $ aX[2][1][5]})) == 0 //Verifica duplicidade nos índices
		Aadd(aOrder, {aIdxAdic[nI][1],{{"","C",aIdxAdic[nI][3],0,aIdxAdic[nI][2],}},nIdx,.T.})
		Aadd(aIndexDb, {cValtoChar(nIdx), JurIndTraA(aIdxAdic[nI][2])})
		nIdx++
	EndIf
Next nI

//Se não foi informado nenhum índice, o primeiro campo será considerado o índice.
IF ( Empty(cNomeTab) .AND. Empty(aOrder) )
	Aadd(aOrder, {"IDX",{{aStruQry[1][1],aStruQry[1][2],aStruQry[1][3],aStruQry[1][4],aStruQry[1][1],}},nIdx,.T.})
	Aadd(aIndexDb, {cValtoChar(nIdx), {aStruQry[1][1]}})
EndIf
//-------------------------------------------------------------------
// Cria a estrutura da tabela temporária e Browse
//-------------------------------------------------------------------
For nI := 1 To Len(aCamposQry)
	cCampo := AllTrim(aCamposQry[nI])
	aCampo := TamSx3(cCampo)

	If !Empty(aCampo) //Se existe o campo no meta dados a funçao retorna o array com as informaçoes do dicionário
		cOpcoes  := JurX3cBox(cCampo)
		aOpcoes  := {}
		
		//Busca títulos diferentes do SX3
		If lTitCpoBrw .And. (nPosTitulo := aScan(aTitCpoBrw, {|x|Upper(AllTrim(x[1])) == cCampo})) > 0
			cTitulo  := Alltrim(aTitCpoBrw[nPosTitulo][2])
		Else
			cTitulo  := Alltrim(RetTitle(cCampo))
		EndIf

		nTamanho := aCampo[1]
		nDecimal := aCampo[2]
		cTipo    := aCampo[3]

		If !Empty(cOpcoes) // Retorna a maior informação da lista de opções
			aOpcoes := STRTOKARR(cOpcoes, ";")
			For nZ := 1 To Len(aOpcoes)
				If Len(aOpcoes[nZ] ) > nTamanho
					nTamanho := Len(aOpcoes[nZ])
				EndIf
			Next nZ
		EndIf

		aAdd( aStruDest,  { cCampo , cTipo , nTamanho , nDecimal } )

		If lCmpNotBrw .Or. AScan(aCmpNotBrw, cCampo) == 0
			cPicture := X3Picture(cCampo)
			nOrdem   := GetSx3Cache(cCampo, 'X3_ORDEM')
			cIntBrw  := GetSx3Cache(cCampo, 'X3_INIBRW')
			lNivBrw  := GetSx3Cache(cCampo, 'X3_NIVEL') <= cNivel
			lBrowse  := GetSx3Cache(cCampo, 'X3_BROWSE') == 'S'
			lUsado   := X3USO(GetSx3Cache(cCampo, 'X3_USADO'))
			lVirtual := GetSx3Cache(cCampo, 'X3_CONTEXT') == 'V'

			If ((lBrowse .And. lUsado) .OR. (lNivBrw .And. (!Empty(aCmpAcBrw) .And. AScan(aCmpAcBrw, cCampo) > 0)))
				aAdd( aFieldsO, {cCampo, cTitulo, cTipo, nTamanho, nDecimal, cPicture, nOrdem} )

				If lVirtual .OR. !Empty(cOpcoes)
					aAdd( aStruVirt, {cTitulo, cCampo, cTipo, nTamanho, nDecimal, cPicture, cIntBrw, cOpcoes} )
				EndIf
			EndIf
		EndIf

	ElseIf lOrdemQry .And. lCmpAdic
		nPosQuery := aScan(aStruAdic,{|aCampo| aCampo[1] == cCampo})
		If nPosQuery > 0
			aAdd( aStruDest, { aStruAdic[nPosQuery][1], aStruAdic[nPosQuery][3], aStruAdic[nPosQuery][4], aStruAdic[nPosQuery][5] } )
			If lCmpNotBrw .Or. aScan(aCmpNotBrw, aStruAdic[nPosQuery][1]) == 0
				aAdd(aFieldsO  , {aStruAdic[nPosQuery][1],aStruAdic[nPosQuery][2],aStruAdic[nPosQuery][3],aStruAdic[nPosQuery][4],aStruAdic[nPosQuery][5], aStruAdic[nPosQuery][6]})
			EndIf
		EndIf
	EndIf
Next nI

If !lOrdemQry
	ASORT(aFieldsO, , , { |x,y| x[7] < y[7] } ) //Organizar campos conforme X3_ORDEM
EndIf

If !Empty(aStruAdic)
	For nI := 1 To Len(aStruAdic)
		If aScan( aStruDest, { | aX | aX[1] == aStruAdic[nI][1] } ) == 0
			aAdd( aStruDest, { aStruAdic[nI][1], aStruAdic[nI][3], aStruAdic[nI][4], aStruAdic[nI][5] } )

			If (lCmpNotBrw .Or. aScan(aCmpNotBrw, aStruAdic[nI][1]) == 0) //Verifica se deve mostrar no browse
				aAdd(aFieldsO , {aStruAdic[nI][1],aStruAdic[nI][2],aStruAdic[nI][3],aStruAdic[nI][4],aStruAdic[nI][5], aStruAdic[nI][6]})
			EndIf

			If(aStruAdic[nI][3] == "M")
				cCamposQry += ", "+aStruAdic[nI][1]
			EndIf
		EndIf
	Next nI
EndIf

//aFieldsM - Array destinado para o FwMarkBrowse
//aFields  - Remover X3_Ordem para não ocorrer erro no FwMarkBrowse
For nI := 1 To Len(aFieldsO) 
	Aadd(aTmpFld,  {aFieldsO[nI][1],aFieldsO[nI][2],aFieldsO[nI][3],aFieldsO[nI][4],aFieldsO[nI][5],aFieldsO[nI][6]})
	Aadd(aTmpFldM, {aFieldsO[nI][2],aFieldsO[nI][1],aFieldsO[nI][3],aFieldsO[nI][4],aFieldsO[nI][5],aFieldsO[nI][6]})
Next nI

//-------------------------------------------------------------------
// Cria tabela temporária.
//-------------------------------------------------------------------

oTmpTable := FWTemporaryTable():New( cTmpTable, aStruDest )

For nI := 1 To Len(aIndexDb)
	oTmpTable:AddIndex(aIndexDb[nI][1], aIndexDb[nI][2] )
Next nI

oTmpTable:Create()


//-------------------------------------------------------------------
// Carrega tabela Temporária
//-------------------------------------------------------------------
If lInsert
	cQryNCnt := StrTran (cQryNCnt, '* FROM', cCamposQry + " FROM")

	cInsert := "INSERT INTO "+ oTmpTable:GetRealName() +" ("
	cInsert += cCamposQry + " ) "
	cQryNCnt := ChangeQuery(cQryNCnt, .F.)
	cInsert += cQryNCnt

	If (TCSQLExec(cInsert) < 0) //Usar TCSQLExec apenas na tabela temporária criada pelo FWTemporaryTable()
		ConOut( TCSQLError() )
		JurMsgErro(STR0001,"JurCriaTmp()",STR0002) //#"Erro ao abrir a janela." ##"Para mais detalhes verificar o log do console."
	EndIf
	(cTmpTable)->(dbGotop())
EndIf

//-------------------------------------------------------------------
// Retirada dos TSs e TBs que fazem parte de contratos que excederam o limite geral
//-------------------------------------------------------------------
If lIs202Fil .And. !lLimExc .And. (cNomeTab == "NUE" .Or. cNomeTab == "NV4")
	cRealName := oTmpTable:GetAlias()
	(cRealName)->( dbgotop() )
	While !((cRealName)->(EOF()))
		lRetira := .F.
		If !((cRealName)->NUT_CCONTR $ cContrAux)
			aLimite := JurGetDados("NT0", 1, xFilial("NT0") + (cRealName)->NUT_CCONTR, {"NT0_CMOELI", "NT0_VLRLI", "NT0_CTBCVL"})
			//Verifica se valida limite para tabelado
			If !Empty(aLimite[1]) .And. !Empty(aLimite[2]) .And. (cNomeTab == "NUE" .Or. aLimite[3] == "1")
				nSaldo := J201GSldLm((cRealName)->NUT_CCONTR, '2') //retorna o Valor Disponível
				If nSaldo <= 0
					cContrRet += (cRealName)->NUT_CCONTR + "|"
					lRetira := .T.
				EndIf
			EndIf
			cContrAux += (cRealName)->NUT_CCONTR
		ElseIf (cRealName)->NUT_CCONTR $ cContrRet
			lRetira := .T.
		EndIf

		If lRetira
			RecLock( cRealName, .F. )
			(cRealName)->( dbDelete() )
			(cRealName)->( MsUnLock() )
			(cRealName)->( DbCommit() )
		EndIf
		(cRealName)->(dbSkip())
	EndDo
	AEVAL(aTmpFld  , {|aX| Iif ("NUT_CCONTR" != aX[1], Aadd(aFields ,aX),)})
	AEVAL(aTmpFldM , {|aX| Iif ("NUT_CCONTR" != aX[2], Aadd(aFieldsM,aX),)})
Else
	aFields   := aTmpFld
	aFieldsM  := aTmpFldM
EndIf

aRet := {oTmpTable , aFields, aOrder, aFieldsM, aStruDest, aStruVirt}

RestArea(aAreaSIX)
RestArea(aArea)

Return aRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JurCaseCB()
Criar CASE para query com os campos cBox.

@param   aCamposQry  Array simples com o nome dos campos da query.
		Exemplo: aCamposQry[nI] "NVE_SITUAC"

@return  cRet  String com CASE para a query
/*/
//-------------------------------------------------------------------
Function JurCaseCB (aCamposQry)
Local cRet       := ''
Local aArea      := GetArea()
Local aOpcoes    := {}
Local cOpcoes    := ''
Local nZ         := 1
Local nI         := 1
Local nPos       := 1
Local cWhen      := ''
Local cThen      := ''

For nI := 1 To Len(aCamposQry)
	cOpcoes  := JurX3cBox(aCamposQry[nI])

	If ('#'$ cOpcoes)
		cOpcoes := StrTran(cOpcoes,'#','')
		cOpcoes := &(cOpcoes)
	EndIf
	
		aOpcoes  := {}

		If !Empty(cOpcoes)
		aOpcoes := STRTOKARR(cOpcoes, ";")
			cRet += " CASE"+CRLF

			//When - opções
			For nZ := 1 To Len(aOpcoes)
				nPos  := At('=',aOpcoes[nZ])
				cWhen := LEFT(aOpcoes[nZ], nPos-1)
				cThen := RIGHT(aOpcoes[nZ], Len(aOpcoes[nZ])-nPos)
				
				cRet  +=     " WHEN "+aCamposQry[nI]+" = '"+cWhen+"' THEN '"+cThen+"' "+CRLF
			Next nZ

			cRet +=     " ELSE ' ' "+CRLF
			cRet += " END "+aCamposQry[nI]+", "+CRLF
		Else
			cRet += aCamposQry[nI] + ", "+CRLF
		EndIf

Next nI

RestArea(aArea)
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JurCmpSelc()
Auxiliar para criar os campos de um select apartir de uma tabela.

@param  cNomeTab  Nome da tabela para ser copiado os campos
		Exemplo:"NVE"
		Obs. Não returna campos Memo e Virtuais
@param  aCpoRemove, array, Array simples com campos a ser ignorados
		Exemplo: {"A1_NOME"}

@return  cRet  String com CASE para a query
/*/
//-------------------------------------------------------------------
Function JurCmpSelc (cNomeTab, aCpoRemove)
Local cRet       := ''
Local aArea      := GetArea()
Local cSX3Tmp    := GetNextAlias()
Local aOpcoes    := {}
Local cOpcoes    := ''
Local nI         := 1
Local nPos       := 1
Local cWhen      := ''
Local cThen      := ''
Local cCampo     := ''
Local cVirtual   := 'X3_CAMPO;X3_INIBRW'+CRLF

Default cNomeTab := ""
Default aCpoRemove := {}

// Cria temporário do SX3
OpenSxs(,,,, cEmpAnt, cSX3Tmp, "SX3", , .F.)

// Cria a estrutura da tabela temporária com os campos informados na variável aCamposQry
If Select(cSX3Tmp) > 0 
	(cSX3Tmp)->( DbSetOrder(1) )
	If (cSX3Tmp)->( DbSeek( cNomeTab ) )
		Do While (cSX3Tmp)->( (cSX3Tmp)->X3_ARQUIVO == cNomeTab )
			cCampo   := (cSX3Tmp)->X3_CAMPO

			If aScan(aCpoRemove, cCampo) == 0
				If (cSX3Tmp)->X3_CONTEXTO != 'V' .AND. (cSX3Tmp)->X3_TIPO != 'M'
					cOpcoes  := AllTrim((cSX3Tmp)->X3_CBOX) 
					aOpcoes  := {}
	
					If !Empty(cOpcoes)
						aOpcoes := StrToArray(cOpcoes, ";")
						cRet += " CASE"+CRLF
		
						//When - opções
						For nI := 1 To Len(aOpcoes)
							nPos  := At('=',aOpcoes[nI])
							cWhen := LEFT(aOpcoes[nI], nPos-1)
							cThen := RIGHT(aOpcoes[nI], Len(aOpcoes[nI])-nPos)
						
							cRet  +=     " WHEN "+ cCampo +" = '"+cWhen+"' THEN '"+cThen+"' "+CRLF
						Next nI
		
						cRet +=     " ELSE ' ' "+CRLF
						cRet += " END "+ cCampo +", "+CRLF
					Else
						cRet += cCampo + ", "+CRLF
					EndIf
				ElseIf((cSX3Tmp)->X3_CONTEXTO == 'V' .AND. (cSX3Tmp)->X3_TIPO != 'M' .AND. (cSX3Tmp)->X3_BROWSE == 'S' .AND. X3USO( (cSX3Tmp)->X3_USADO))
			
					cVirtual   += (cSX3Tmp)->X3_CAMPO+";"+(cSX3Tmp)->X3_INIBRW+CRLF
				EndIf
			EndIf
			(cSX3Tmp)->(DbSkip())
		EndDo
	EndIf
	(cSX3Tmp)->(DbCloseArea())
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCaseJL()
Criar CASE para query para alterar o valor NULL para ''
Intenção é facilitar a criação de query com LEFT JOIN.

@param   aCampos  Array com o nome do campo real e virtual.
		Exemplo: aCampos[nI][1] "A1_NOME"
		          aCampos[nI][2] "NX0_DCLIEN"

@return  cRet  String com CASE para a query
/*/
//-------------------------------------------------------------------
Function JurCaseJL(aCampos)
Local cRet := ''
Local nI   := 1

For nI:= 1 To Len(aCampos)
	If(!Empty(aCampos[nI][1]) .AND. !Empty(aCampos[nI][2]))
		cRet += " CASE" +CRLF
		cRet +=     " WHEN "+aCampos[nI][1]+" IS NULL THEN ' ' "+CRLF
		cRet +=     " ELSE "+aCampos[nI][1]+" "+CRLF
		cRet += " END "+aCampos[nI][2]+", "+CRLF
	EndIf
Next nI

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurIndTraA(cIndExpr)
Função utilizada para transforma a expreção de index em uma array para
       a tabela temporária, removendos as funções nos campos do índice

@Param cIndExpr     Expressão do índice

@author Bruno Ritter
@since 20/09/16
/*/
//-------------------------------------------------------------------
Function JurIndTraA(cIndExpr)
Local aRet := STRTOKARR(cIndExpr , '+' )
Local nI     := 0

For nI :=1 to Len(aRet)
	If AT('(',aRet[nI]) > 0
		aRet[nI] := SUBSTR(aRet[nI], AT('(',aRet[nI]) + 1)
		aRet[nI] := SUBSTR(aRet[nI], 1, AT(')',aRet[nI]) - 1)
	EndIf
Next nI

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA070VEIDX()
Verificar se todos os campos do index (cIndExpr) existem no array (aCamposQry).

@param  cIndExpr    Expressão contendo os índices
@param  aCamposQry  Array conténdo os campos

@author Bruno Ritter
@since 19/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA070VEIDX(cIndExpr, aCamposQry)
Local lRet	:= .T.
Local nI	:= 1
Local aIndExp := STRTOKARR(cIndExpr , '+' )

For nI := 1 to len(aIndExp)
	If  (AScan(aCamposQry, aIndExp[nI]) == 0) 
		lRet := .F.
		Exit
	EndIf
Next
Return lRet	


//-------------------------------------------------------------------
/*/{Protheus.doc} JurX3cBox(cCampo)
Devolve o conteudo do campo de lista de opções  de acordo com o idioma corrente.

@param  cCampo   Nome do campo da tabela
@param  aCamposQry  Array conténdo os campos

@Obs  A função X3cBox() não foi utilizada pois precisa de posicionamento no metadados

@Return  String com a lista de opções

@author Luciano Pereira dos Santos
@since 19/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurX3cBox(cCampo)
Local cRet    := ''
Local cX3CBox := ''

If __Language == 'PORTUGUESE'
	cX3CBox := GetSx3Cache(cCampo, 'X3_CBOX')
ElseIf __Language == 'ENGLISH'
	cX3CBox := GetSx3Cache(cCampo, 'X3_CBOXENG')
ElseIf __Language == 'SPANISH'
	cX3CBox := GetSx3Cache(cCampo, 'X3_CBOXSPA')
EndIf

cRet :=  Alltrim(cX3CBox)

Return cRet
