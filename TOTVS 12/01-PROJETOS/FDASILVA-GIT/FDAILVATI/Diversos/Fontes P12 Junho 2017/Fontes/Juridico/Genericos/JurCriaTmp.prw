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
@param  aCmpAcBrw   Array simples com os campos que devem aparecer no Browser independentemente
                    se no SX3 está para aparecer no browse ou em uso.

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
Function JurCriaTmp (cTmpTable, cQryNCnt, cNomeTab, aIdxAdic, aStruAdic, aCmpAcBrw)
Local aRet       := {}
Local aArea      := GetArea()
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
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
Local cQryRes    := GetNextAlias()
Local aStruQry   := {}
Local cQryNull   := ''
Local aCamposQry := {}
Local aStruVirt  := {}
Local aOrder     := {}

Default cTmpTable   := GetNextAlias()
Default cNomeTab    := ''
Default aIdxAdic    := {}
Default aStruAdic   := {}
Default aCmpAcBrw   := {}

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

cQryNCnt := StrTran (cQryNCnt, '*', cCamposQry)

//-------------------------------------------------------------------
// Criando Índices
//-------------------------------------------------------------------

If ( !Empty(cNomeTab) )
	nI := 1
	While (!Empty(cIndExpr := &(cNomeTab)->( IndexKey( nI ) )) .AND. nI <= 35 ) //35 Quantidade máxima de caracteres (cCarcInd) para index
		cIndice := cNomeTab+ SubStr( cCarcInd, nI , 1 )

		If(JA070VEIDX(cIndExpr,aCamposQry) .Or. (Len(aCamposQry) == 0) )//Verifica se todos os campos do índice estão na query.
			If SIX->(dbSeek( cIndice ) )
				If __Language == 'PORTUGUESE'
					cNomInd := allTrim(SIX->DESCRICAO)
				ElseIf __Language == 'ENGLISH'
					cNomInd := allTrim(SIX->DESCENG)
				ElseIf __Language == 'SPANISH'
					cNomInd := allTrim(SIX->DESCSPA)
				EndIf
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
SX3->( DbSetOrder( 2 ) ) //X3_CAMPO
For nI := 1 To Len(aCamposQry)
	If ( SX3 ->(dbSeek( aCamposQry[nI])))

		nTamanho := 1
		cOpcoes  := Alltrim(X3CBOX())
		aOpcoes  := {}
		cTitulo  := Alltrim(X3TITULO())

		If !Empty(cOpcoes) // Tratar campos X3_CBOX
			aOpcoes := StrToArray(cOpcoes, ";")
			For nZ := 1 To Len(aOpcoes)
				If Len(aOpcoes[nZ] ) > nTamanho
					nTamanho := Len(aOpcoes[nZ])
				EndIf
			Next nZ
		Else
			nTamanho := SX3->X3_TAMANHO
		EndIf

		Aadd( aStruDest,  { SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL } )

		If ((SX3->X3_BROWSE == 'S' .AND. X3USO( SX3->X3_USADO)) .OR. (!Empty(aCmpAcBrw) .AND. AScan( aCmpAcBrw, SX3->X3_CAMPO) > 0));
		.AND. cNivel >= SX3->X3_NIVEL
			aAdd( aFieldsO  , { SX3->X3_CAMPO , cTitulo, SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE, SX3->X3_ORDEM } )
			If SX3->X3_CONTEXTO == 'V' .OR. !Empty(SX3->X3_CBOX)
				aAdd( aStruVirt, { SX3->X3_TITULO , SX3->X3_CAMPO , SX3->X3_TIPO , nTamanho , SX3->X3_DECIMAL , SX3->X3_PICTURE, SX3->X3_INIBRW, SX3->X3_CBOX }   )
			EndIf
		EndIf
	EndIf
Next nI
ASORT(aFieldsO, , , { | x,y | x[7] < y[7] } ) //Organizar campos conforme SX3->X3_ORDEM

If !Empty(aStruAdic)
	For nI := 1 To Len(aStruAdic)
		If aScan( aStruDest, { | aX | aX[1] == aStruAdic[nI][1] } ) == 0
			aAdd( aStruDest, { aStruAdic[nI][1], aStruAdic[nI][3], aStruAdic[nI][4], aStruAdic[nI][5] } )
			aAdd(aFieldsO , {aStruAdic[nI][1],aStruAdic[nI][2],aStruAdic[nI][3],aStruAdic[nI][4],aStruAdic[nI][5], aStruAdic[nI][6]})
			If(aStruAdic[nI][3] = "M")
				cCamposQry += ", "+aStruAdic[nI][1]
			EndIf
		EndIf
	Next nI
EndIf

//aFieldsM - Array destinado para o FwMarkBrowse
//aFields  - Remover X3_Ordem para não ocorrer erro no FwMarkBrowse
For nI := 1 To Len(aFieldsO) 
	Aadd(aFields,  {aFieldsO[nI][1],aFieldsO[nI][2],aFieldsO[nI][3],aFieldsO[nI][4],aFieldsO[nI][5],aFieldsO[nI][6]}) 
	Aadd(aFieldsM, {aFieldsO[nI][2],aFieldsO[nI][1],aFieldsO[nI][3],aFieldsO[nI][4],aFieldsO[nI][5],aFieldsO[nI][6]}) 
Next nI

//-------------------------------------------------------------------
// Criar tabela temporária.
//-------------------------------------------------------------------

oTmpTable := FWTemporaryTable():New( cTmpTable, aStruDest )

For nI := 1 To Len(aIndexDb)
	oTmpTable:AddIndex(aIndexDb[nI][1], aIndexDb[nI][2] )
Next nI

oTmpTable:Create()


//-------------------------------------------------------------------
//--- Carrega tabela Temporária
//-------------------------------------------------------------------

cInsert := "INSERT INTO "+ oTmpTable:GetRealName() +" ("
cInsert += cCamposQry + " ) "
cQryNCnt := ChangeQuery(cQryNCnt, .F.)
cInsert += cQryNCnt

If (TCSQLExec(cInsert) < 0) //Usar TCSQLExec apenas na tabela temporária criada pelo FWTemporaryTable()
	ConOut( TCSQLError() )
	JurMsgErro(STR0001,"JurCriaTmp()",STR0002) //#"Erro ao abrir a janela." ##"Para mais detalhes verificar o log do console."
EndIf
(cTmpTable)->(dbGotop())

aRet := {oTmpTable , aFields, aOrder, aFieldsM, aStruDest, aStruVirt}

RestArea(aAreaSIX)
RestArea(aAreaSX3)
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
Local aAreaSX3   := SX3->(GetArea())
Local aOpcoes    := {}
Local cOpcoes    := ''
Local nZ         := 1
Local nI         := 1
Local nPos       := 1
Local cWhen      := ''
Local cThen      := ''

SX3->( DbSetOrder( 2 ) ) //X3_CAMPO
For nI := 1 To Len(aCamposQry)
	If ( SX3 ->(dbSeek( aCamposQry[nI])))
	
		cOpcoes  := Alltrim(X3CBOX())
		aOpcoes  := {}

		If !Empty(cOpcoes)
			aOpcoes := StrToArray(cOpcoes, ";")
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
	EndIf
Next nI

RestArea(aAreaSX3)
RestArea(aArea)
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JurCmpSelc()
Auxiliar para criar os campos de um select apartir de uma tabela.

@param   cNomeTab  Nome da tabela para ser copiado os campos
		Exemplo:"NVE"
		Obs. Não returna campos Memo e Virtuais

@return  cRet  String com CASE para a query
/*/
//-------------------------------------------------------------------
Function JurCmpSelc (cNomeTab)
Local cRet       := ''
Local aArea      := GetArea()
Local aAreaSX3   := SX3->(GetArea())
Local aOpcoes    := {}
Local cOpcoes    := ''
Local nI         := 1
Local nPos       := 1
Local cWhen      := ''
Local cThen      := ''
Local cCampo     := ''
Local cVirtual   := 'X3_CAMPO;X3_INIBRW'+CRLF

// Cria a estrutura da tabela temporária com os campos informados na variável aCamposQry
SX3->( DbSetOrder( 1 ) ) //X3_ARQUIVO
If SX3->( DbSeek( cNomeTab ) )
	Do While SX3->( SX3->X3_ARQUIVO == cNomeTab )
		If SX3->X3_CONTEXTO != 'V' .AND. SX3->X3_TIPO != 'M'
			cOpcoes  := Alltrim(X3CBOX())
			aOpcoes  := {}
			cCampo := SX3->X3_CAMPO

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
		ElseIf(SX3->X3_CONTEXTO == 'V' .AND. SX3->X3_TIPO != 'M' .AND. SX3->X3_BROWSE == 'S' .AND. X3USO( SX3->X3_USADO))
		
			cVirtual   += SX3->X3_CAMPO+";"+SX3->X3_INIBRW+CRLF
		EndIf
	SX3->(DbSkip())
	EndDo
EndIf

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

