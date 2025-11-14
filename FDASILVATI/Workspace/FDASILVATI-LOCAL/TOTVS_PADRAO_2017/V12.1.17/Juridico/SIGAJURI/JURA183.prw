#INCLUDE "JURA183.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA183
  Instancias de processos 

@author Wellington Coelho
@since 24//11/14
@version 1.0
/*/
//-------------------------------------------------------------------

Function JURA183()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef Instancias de processos


@author Wellington Coelho
@since 24//11/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Instancias de processos

@author Wellington Coelho
@since 24//11/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Assuntos Juridicos

@author Wellington Coelho
@since 24//11/14
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
	Local oModel     := NIL
Return oModel

//-------------------------------------------------------------------

/*/{Protheus.doc} J183VNivel

Verifica se o codigo passado como parametro esta
contem algum registro para o proximo nível.

@Return lRet	.T./.F. As informações são válidas ou não

@author Rafael Rezende Costa
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183VNivel(cOrigem)
	Local lRet     := .T.
	Local aArea    := GetArea()
	Local oModel   := FWModelActive()
	Local aCodsN   := {}
	Local cSQL     := ''
	Local cInstan  := ''
	Local c1Loc    := ''
	Local c2Loc    := ''
	Local c3Loc    := ''

	Default cOrigem := ''

	IF (oModel:cId == 'JURA095').And.!Empty(cOrigem)
		cInstan := oModel:GetValue("NUQDETAIL", "NUQ_INSTAN")

		Do Case
		Case cOrigem == 'CLOC2N'
			c1Loc	 := oModel:GetValue("NUQDETAIL", "NUQ_CCOMAR")

			If !EMPTY(c1Loc)
				cSQL  	:= "SELECT NQC.NQC_COD FROM " + RetSqlName("NQC") + " NQC"
				cSQL    += " WHERE NQC_FILIAL = '" + xFilial( "NQC" ) + "'"
				cSQL    += " AND NQC.D_E_L_E_T_ = ' ' AND NQC.NQC_CCOMAR = '" + c1Loc + "'"

				aCodsN := JurSQL(cSQL, "NQC_COD")

				If Len(aCodsN) < 1
					lRet := .F.
				EndIf
			Else
				lRet := .F.
			EndIf

		Case cOrigem == 'CLOC3N'
			c2Loc	 := oModel:GetValue("NUQDETAIL", "NUQ_CLOC2N")

			If !EMPTY(c2Loc)
				cSQL  	:= "SELECT NQE.NQE_COD FROM " + RetSqlName("NQE") + " NQE"
				cSQL    += " WHERE NQE_FILIAL = '" + xFilial( "NQE" ) + "'"
				cSQL    += " AND NQE.D_E_L_E_T_ = ' ' AND NQE_CLOC2N = '" + c2Loc + "'"

				aCodsN := JurSQL(cSQL, "NQE_COD")

				If Len(aCodsN) < 1
					lRet := .F.
				EndIF
			Else
				lRet := .F.
			EndIf

		Case cOrigem == 'CLOC4N'
			c3Loc	 := oModel:GetValue("NUQDETAIL", "NUQ_CLOC3N")

			If !EMPTY(c3Loc)
				cSQL  	:= "SELECT NY3.NY3_COD FROM " + RetSqlName("NY3") + " NY3"
				cSQL    += " WHERE NY3_FILIAL = '" + xFilial( "NY3" ) + "'"
				cSQL    += " AND NY3.D_E_L_E_T_ = ' ' AND NY3_CLOC3N = '" + c3Loc + "'"

				aCodsN := JurSQL(cSQL, "NY3_COD")

				If Len(aCodsN) < 1
					lRet := .F.
				EndIf
			Else
				lRet := .F.
			EndIf

		EndCase

	EndIf

	RestArea( aArea )
Return lRet

//-------------------------------------------------------------------

/*/{Protheus.doc} JUR183L4OK
Valida se o campo de Localização de 4. Nivel está vinculado ao de
Localização de 3. Nivel
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Rafael Rezende Costa
@since 08/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183L4OK()
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local aAreaNY3 := NY3->( GetArea() )
	Local oModel   := FWModelActive() 			//Retorna o modelo de dados que esteja ativa no momento
	Local cLoc3N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC3N")
	Local cLoc4N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC4N")

	If !Empty(cLoc4N)

		NY3->( dbSetOrder( 1 ) )	// Chave Indice: NY3_FILIAL + NY3_COD

		If NY3->( dbSeek( xFilial( 'NY3' ) + cLoc4N ) ) = .t.

			While !NY3->( EOF() ) .AND. ( NY3->NY3_FILIAL + NY3->NY3_COD ) == ( xFilial( 'NY3' ) + cLoc4N )
				If cLoc3N == NY3->NY3_CLOC3N
					lRet := .T.
				Endif

				NY3->( dbSkip() )
			End
		Else
			lRet := .F.
		EndIf

		If !lRet
			JurMsgErro(STR0008 + RetTitle("NUQ_CLOC4N")) //"Campo invalido "
			lRet := .F.
		EndIf

	EndIf


	RestArea( aAreaNY3 )
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------

/*/{Protheus.doc} JU183CORR()
Verifica se há Contrato de Correspondente Ativo

@Return lRet
@author Tiago Martins
@since 20/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JU183CORR()
	Local aArea   := GetArea()
	Local lRet    := .T.
	Local cQuery  := ''
	Local cAlias  := GetNextAlias()

	cQuery	:= "SELECT NSU.NSU_FIMVGN DtFimVig, NSU.NSU_DCAREN DtCaren"
	cQuery	+= "  FROM "+RetSqlName("NSU")+" NSU"
	cQuery	+= " WHERE NSU.NSU_FILIAL = '"+ FwxFilial("NSU",cFilAnt) +"'"
	cQuery	+= "   AND NSU.NSU_CFORNE = '"+ FwFldGet('NUQ_CCORRE') +"'"
	cQuery	+= "   AND NSU.NSU_INSTAN = '"+ FwFldGet('NUQ_INSTAN') +"'"
	cQuery	+= "   AND NSU.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If Empty((cAlias)->DtFimVig) .Or. dTos(Date()) < (cAlias)->DtFimVig .Or. dTos(Date()) < (cAlias)->DtCaren
			lRet := .F.
			JurMsgErro(STR0009)//"Há Contrato de Correspondente em vigência para a instância deletada."

			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End

	(cAlias)->(dbCloseArea())
	RestArea (aArea)

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183CORRES
Função que valida a data de distribuição do prcesso para que não
seja futura.
@return lRet
@author Clóvis Eduardo Teixeira
@since 06/08/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J183CORRES(oModelGrid, nIndex)
	Local cAlias       := GetNextAlias()
	Local oModel       := FWModelActive()
	Local lRet         := .T.
	Local cNUQCod      := oModelGrid:GetValue('NUQ_COD', nIndex)
	Local nRet         := 1
	Local aArea        := GetArea()
	Local aShow  := {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"},{.T.,Nil},{.T.,Nil}}

	Private c095Cajuri := oModel:GetValue('NSZMASTER','NSZ_COD')
	Private c095NumPro := oModelGrid:GetValue('NUQ_NUMPRO', nIndex)
	Private c095Instan := oModelGrid:GetValue('NUQ_INSTAN', nIndex)
	Private c095cCor   := oModelGrid:GetValue('NUQ_CCORRE', nIndex)
	Private c095lCor   := oModelGrid:GetValue('NUQ_LCORRE', nIndex)
	Private c095dCor   := ''
	Private d095Data   := Date()

	BeginSql Alias cAlias

		SELECT NUQ_CCORRE, NUQ_LCORRE
		FROM %Table:NUQ% NUQ
		WHERE NUQ.NUQ_CAJURI  = %Exp:c095Cajuri%
		AND NUQ.NUQ_COD     = %Exp:cNUQCod%
		AND NUQ.NUQ_FILIAL  = %xFilial:NUQ%
		AND NUQ.NUQ_CCORRE <> ' '
		AND NUQ.NUQ_LCORRE <> ' '
		AND NUQ.%notDEL%

	EndSql
	dbSelectArea(cAlias)

	If !(cAlias)->(EOF()) .And. ( ( (cAlias)->NUQ_CCORRE <> c095cCor ) .Or. ( (cAlias)->NUQ_LCORRE <> c095lCor ) )

		If ApMsgYesNo(STR0031) //O(s) correspondente(s) do processo foi alterado, é necessário preencher as informações de histórico. Confirma Operação?

			c095cCor := (cAlias)->NUQ_CCORRE
			c095lCor := (cAlias)->NUQ_LCORRE
			c095dCor := JurGetDados('SA2',1,xFilial('SA2') + c095cCor + c095lCor,'A2_NOME')

			MsgRun(STR0032,STR0033,{|| nRet:= FWExecView(STR0034, 'JURA093', 3,,{||lRet := .T., lRet},,,aShow)}) //"Carregando..." e "Pesquisa de Processos"

			If nRet == 0
				lRet := .T.
			Else
				lRet := .F.
				JurMsgErro(STR0035) //Operação Cancelada
			Endif

			If lRet
				lRet := J183EnCnt(oModel, 2, nIndex)
			Endif

		Else
			lRet := .F.
			JurMsgErro(STR0035) //Operação Cancelada
		Endif

	Endif

	(cAlias)->(dbCloseArea())
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA183Enc(cCajuri, cCForne, cLForne, cInstan, cCodCont, , cSequen, cSeqOri)
Função para encerrar os contratos do processo.
@Return cQtde		Quantidade de processo

@param cCajuri 		- Código do Assunto Jurídico
@param cCForne 		- Código do Forncedor
@param cLForne 		- Código da Loja do Fornecedor
@param cInstan 		- Código da Instancia
@param cCodCont		- Código do Contrato
@return lRet
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA183Enc(cCajuri, cCForne, cLForne, cInstan, cSequen, cSeqOri, cCod)
	Local lRet := .T.

	If NSU->(dbSeek(xFilial('NSU') + cCajuri + cCForne + cLForne + cInstan + cSequen + cSeqOri + cCod))	 //Exclusão de Incidente
		RecLock('NSU', .F.)
		NSU->NSU_FIMVGN := Date()
		NSU->NSU_NCAREN := 0
		NSU->NSU_DCAREN := Date()
		MsUnlock()
	Else
		JurMsgErro(STR0010) //"Não foi possível encerrar os contratos destes processos"
		lRet := .F.
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183EnCnt(oModel)
Função para verificar a necessidade de encerramento dos contratos da
instancia anterior.
@Return cQtde		Quantidade de processo

@param  oModel 	- Modelo de Dados
@return lRet
@author Clóvis Eduardo Teixeira
@since 01/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183EnCnt(oModel, nTipo, nIndex)
	Local aArea     := GetArea()
	Local cCajuri   := oModel:GetValue('NSZMASTER','NSZ_COD')
	Local oModelNUQ := oModel:GetModel('NUQDETAIL')
	Local nUltLin   := oModelNUQ:GetQtdLine()
	Local cAlias    := Nil
	Local cAlsNUQ   := Nil
	Local nQtdeInst := 0
	Local cFimVgn   := ''
	Local cInstAtu  := ''
	Local lRet      := .T.
	Local cHoje     := dToS(Date())
	Local nI        := 0
	Local lResp     := .F.

	Default nTipo   := 1
	Default nIndex  := 1

	If nUltLin > 0

		cAlias    := GetNextAlias()
		cAlsNUQ   := GetNextAlias()

		If nTipo == 1

			BeginSql Alias cAlsNUQ
				SELECT COUNT(*) QTDE
				FROM %Table:NUQ% NUQ
				WHERE NUQ.NUQ_CAJURI = %Exp:cCajuri%
				AND NUQ.NUQ_FILIAL = %xFilial:NUQ%
				AND NUQ.%notDEL%
			EndSql
			dbSelectArea(cAlsNUQ)

			nQtdeInst := (cAlsNUQ)->QTDE

			If nUltLin > nQtdeInst .Or. oModel:IsFieldUpdated('NUQDETAIL','NUQ_INSATU')

				For nI := 1 To oModelNUQ:GetQtdLine()

					If (!oModelNUQ:IsDeleted( nI ) .And. !oModelNUQ:IsEmpty( nI )) .And. (oModelNUQ:GetValue('NUQ_INSATU', nI) == '1')
						cInstAtu := (oModelNUQ:GetValue('NUQ_INSTAN', nI ))
						Exit
					EndIf
				Next

				BeginSql Alias cAlias
					column NSU_FIMVGN as date
					SELECT NSU_CAJURI, NSU_CFORNE, NSU_LFORNE, NSU_INSTAN, NSU_FLGREJ
					NSU_CPADRA, NSU_CTCONT, NSU_SEQUEN, NSU_SEQORI, NSU_COD,NSU_NCAREN, NSU_FIMVGN
					FROM %Table:NSU% NSU
					WHERE (NSU.NSU_FIMVGN = %Exp:cFimVgn% OR NSU.NSU_FIMVGN >= %Exp:cHoje% OR NSU.NSU_DCAREN >= %Exp:cHoje%)
					AND NSU.NSU_CAJURI  = %Exp:cCajuri%
					AND NSU.NSU_INSTAN <> %Exp:cInstAtu%
					AND NSU.NSU_FILIAL  = %xFilial:NSU%
					AND NSU.%notDEL%
				EndSql
				dbSelectArea(cAlias)

				If !(cAlias)->(Eof())
				//Valida se o contrato está ativo em função da daa de vigência ou em função da carência para exibir a mensagem correta.
					If (cAlias)->NSU_NCAREN>0 .And. (cAlias)->NSU_FIMVGN < DATE()
						lResp := ApMsgYesNo(STR0011) // "Existe(m) contrato(s) ativo(s) da instância anterior devido a carência. Deseja encerrar este(s) contrato(s)?"
					Else
						lresp := ApMsgYesNo(STR0012) // "Existe(m) contrato(s) ativo(s) da instância anterior. Deseja encerrar este(s) contrato(s)?"
					Endif
				Endif

				If !(cAlias)->(Eof()) .And. lResp
					While !(cAlias)->(EOF())
						lRet := JA183Enc((cAlias)->NSU_CAJURI,(cAlias)->NSU_CFORNE,(cAlias)->NSU_LFORNE,;
							(cAlias)->NSU_INSTAN,(cAlias)->NSU_SEQUEN, (cAlias)->NSU_SEQORI, (cAlias)->NSU_COD)
						(cAlias)->(dbSkip())
					End
				Endif

				(cAlias)->(dbCloseArea())

			Endif

			(cAlsNUQ)->(dbCloseArea())

		Else
			cInstAtu := (oModelNUQ:GetValue('NUQ_INSTAN', nIndex))

			BeginSql Alias cAlias
				column NSU_FIMVGN as date
				SELECT NSU_CAJURI, NSU_CFORNE, NSU_LFORNE, NSU_INSTAN, NSU_FLGREJ
				NSU_CPADRA, NSU_CTCONT, NSU_SEQUEN, NSU_SEQORI, NSU_COD, NSU_NCAREN, NSU_FIMVGN
				FROM %Table:NSU% NSU
				WHERE (NSU.NSU_FIMVGN = %Exp:cFimVgn% OR NSU.NSU_FIMVGN >= %Exp:cHoje% OR NSU.NSU_DCAREN >= %Exp:cHoje%)
				AND NSU.NSU_CAJURI  = %Exp:cCajuri%
				AND NSU.NSU_INSTAN  = %Exp:cInstAtu%
				AND NSU.NSU_FILIAL  = %xFilial:NSU%
				AND NSU.%notDEL%
			EndSql
			dbSelectArea(cAlias)

			If !(cAlias)->(Eof())
				//Valida se o contrato está ativo em função da daa de vigência ou em função da carência para exibir a mensagem correta.
				If (cAlias)->NSU_NCAREN>0 .And. (cAlias)->NSU_FIMVGN < DATE()
					lResp := ApMsgYesNo(STR0011) // "Existe(m) contrato(s) ativo(s) da instância anterior devido a carência. Deseja encerrar este(s) contrato(s)?"
				Else
					lresp := ApMsgYesNo(STR0012) // "Existe(m) contrato(s) ativo(s) da instância anterior. Deseja encerrar este(s) contrato(s)?"
				Endif
			Endif

			If !(cAlias)->(Eof()) .And. lResp
				While !(cAlias)->(EOF())
					lRet := JA183Enc((cAlias)->NSU_CAJURI,(cAlias)->NSU_CFORNE,(cAlias)->NSU_LFORNE,;
						(cAlias)->NSU_INSTAN,(cAlias)->NSU_SEQUEN, (cAlias)->NSU_SEQORI, (cAlias)->NSU_COD)
					(cAlias)->(dbSkip())
				End
			Endif

			(cAlias)->(dbCloseArea())

		Endif

	Endif

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA183Cont(cCajuri, cCodInstan, cCodCorresp)
Verifica se instancia e correspondente estão preenchidos corretamente.

@param  cCajuri
@param  cCodInstan
@param  cCodCorresp
@author Clóvis Teixeira
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA183Cont(cCajuri, cCodInstan, cCodCorresp)
	Local lRet := .F.

	If !Empty(cCodCorresp) .And. !Empty(cCodInstan)
		NUQ->( dbSetOrder( 5 ))
		If NUQ->(dbSeek(xFilial('NUQ') + cCajuri + cCodInstan))
			lRet := .T.
		Else
			JurMsgErro(STR0013)  //"Não foi possível localizar os dados de instância deste processo. Operação cancelada!"
		Endif
	Else
		JurMsgErro(STR0014) //"Os campos: Instância e Cód. Correspondente do cadastro de instância devem estar preenchidos para acessar este cadastro. Operação cancelada!"
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183AssOrg(cFilOri, cCajur)
Função utilizada para não permitir que processo seja origem e incidentes
dentro da mesma familia de incidentes.
Uso Geral.
@author Clóvis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183AssOrg(cFilOri, cCajur)
	Local cRotina := 'JURA095'
	Local aArea   := GetArea()
	Local cTipoAS := JurGetDados("NSZ",1,XFILIAL("NSZ")+cCajur, "NSZ_TIPOAS")
	Local aShow   := {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,"Confirmar"},{.T.,"Fechar"},{.T.,Nil},{.T.,Nil}}

	If !Empty(cCajur)
		NSZ->(DBSetOrder(1))

		If NSZ->(dbSeek(xFilial('NSZ') + cCajur))
			MsgRun(STR0015, STR0016,{|| FWExecView( STR0016, cRotina, 4,, { || lOk := .T., lOk },,,aShow) }) //Carregando... Processo Origem
		Endif

	Else
		JurMsgErro( STR0017 )
	EndIf

	RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA183PRO(nOpc)
Verificação de Numero de Duplicado por tipo de assunto jurídico
@Return lRet	.T./.F. As informações são válidas ou não
@param  nOpc    Número da operação
@author Clóvis Eduardo Teixeira
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA183PRO(nOpc)
	Local lRet      := .T.
	Local oM        := FWModelActive()
	Local oMNUQ     := oM:GetModel('NUQDETAIL')
	Local cAlias    := Nil
	Local cQuery    := ''
	Local aArea     := GetArea()
	Local cProcDpl  := SuperGetMV('MV_JNUMPRO',.F.,'2')
	Local lAterado  := .F.
	Local nLine     := oMNUQ:GetLine()
	Local nCt       := 0

	If nOpc == 4

		For nCt := 1 To oMNUQ:GetQtdLine()

			oMNUQ:GoLine( nCt )

			If oMNUQ:IsFieldUpdated('NUQ_NUMPRO') .And. !oMNUQ:IsDeleted()
				lAterado := .T.
				Exit
			EndIf

		Next
	
		oMNUQ:GoLine( nLine )

	EndIf

	If nOpc == 3 .Or. lAterado

		If Existblock("JA183QRY") // PE substitui o filtro de duplicidade de numero de processo.
	
			lRet := ExecBlock("JA183QRY",.F.,.F.,{oM})
			If ValType(lRet) <> "L"
				lRet := .T.
			EndIf
	
		Else
		
			cQuery += "SELECT COUNT(*) QTDE "
			cQuery += "  FROM "+RetSqlName("NUQ")+" NUQ,"+RetSqlName("NSZ")+" NSZ"
			cQuery += " WHERE NUQ_FILIAL = '"+xFilial("NUQ")+"' AND NSZ_FILIAL = '"+xFilial("NSZ")+"'"
			cQuery += "   AND NUQ.D_E_L_E_T_ = ' ' AND NSZ.D_E_L_E_T_ = ' '"
			cQuery += "   AND NSZ_COD = NUQ_CAJURI"
			cQuery += "   AND NUQ_NUMPRO =  '"+AllTrim(oM:GetValue('NUQDETAIL','NUQ_NUMPRO'))+"'"
			cQuery += "   AND NUQ_COD   <>  '"+oM:GetValue('NUQDETAIL','NUQ_COD')+"'"
			cQuery += "   AND NSZ_TIPOAS =  '"+oM:GetValue('NSZMASTER','NSZ_TIPOAS')+"'"
			cQuery += "   AND NUQ_CAJURI <> '"+oM:GetValue('NSZMASTER','NSZ_COD')+"'"		

			cQuery := ChangeQuery(cQuery)

			cAlias := GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

			If !(cAlias)->( EOF() )
				If (cAlias)->QTDE > 0
					If cProcDpl == '2'
						If !(IsInCallStack("MILESCHIMP") .OR. IsInCallStack("FWMILEMVC")  .OR. IsInCallStack("CFGA600"))
							If  FWViewActive() == NIL // Webservice de integração
								lRet := .T.
							ElseIf !(lRet := ApMsgYesNo(STR0019) )
								JurMsgErro(STR0020)
							EndIf
						Else
							lRet := .t.
						EndIf
					ElseIf cProcDpl == '1'
						JurMsgErro(STR0021)
						lRet := .F.
					EndIf
				EndIf
			End

			(cAlias)->( dbcloseArea() )

		Endif

	EndIf

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183VINS
Validação dos campos de instância
Uso no cadastro de instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 01/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183VINS()
	Local lRet       := .T.
	Local aArea      := GetArea()
	Local aAreaNUQ   := NUQ->( GetArea() )
	Local oModel     := FWModelActive()
	Local oModelNUQ  := oModel:GetModel('NUQDETAIL')
	Local aSaveLines := FWSaveRows()		// salva o contexto da linha em que esta posicionado.
	Local nLineAtual := oModelNUQ:GetLine()
	Local nCt        := 0
	Local lInstAtual := .F.
	Local lDupInstAt := .F.

	For nCt := 1 To oModelNUQ:GetQtdLine()
	
		oModelNUQ:GoLine( nCt )
	
		If oModelNUQ:IsDeleted(nCt)
			If lRet .And. !Empty( oModelNUQ:GetValue('NUQ_INSTAN',nCt) )	// Se o registro estiver deletado e
				lRet:= JU183CORR() //verificar se há Contrato Correspondente Vigente, caso esteja deletando a linha!!!
			EndIf
		Else
			IF  oModelNUQ:GetValue('NUQ_INSATU',nCt) == '1'
			//<- Verifica se já há alguma Inst Atual ->
				IF lInstAtual
					lDupInstAt := .T.  	// Duplicidade de Instância Atual
				Else
					lInstAtual := .T.
				EndIF
					
				If lRet .And. oModelNUQ:GetValue('NUQ_EXECUC',nCt) == '1' .And. Empty(oModelNUQ:GetValue('NUQ_DTEXEC',nCt))
					JurMsgErro(STR0022) // "Preencher os dados da execução "
					lRet:= .F.
					Exit
				EndIf
			EndIf
			
			If lRet
				If (!Empty(oModelNUQ:GetValue('NUQ_CCORRE',nCt)) .Or. !Empty(oModelNUQ:GetValue('NUQ_LCORRE',nCt))) .And.;
						!(!Empty(oModelNUQ:GetValue('NUQ_CCORRE',nCt)) .And. !Empty(oModelNUQ:GetValue('NUQ_LCORRE',nCt)))
					JurMsgErro(STR0023)  // "É necessário preencher os campos de correspondente"
					lRet:= .F.
					Exit
				EndIf
			EndIf
		
			If lRet .AND. Empty(oModelNUQ:GetValue('NUQ_CLOC3N',nCt)) .And. oModelNUQ:HasField('NUQ_TLOC3N') .And. Empty(oModelNUQ:GetValue('NUQ_TLOC3N',nCt))
				If !Empty( JurGetDados('NQE', 3 , xFilial('NQE') + oModelNUQ:GetValue('NUQ_CLOC2N') , 'NQE_COD') )
					JurMsgErro(STR0018 + RetTitle('NUQ_CLOC3N') ) //"É necessário preencher o(s) campo(s) de "
					lRet := .F.
					Exit
				EndIf
			EndIf
		
			If lRet .And. oModelNUQ:GetValue('NUQ_EXECUC') = '1' .And. Empty(oModelNUQ:GetValue('NUQ_DTEXEC'))
				JurMsgErro(STR0024)   //"O campo de data de execução precisa ser preenchido."
				lRet := .F.
				Exit
			Endif
		
			If lRet .AND. ( oModelNUQ:IsFieldUpdated('NUQ_CCORRE',nCt) .Or. oModelNUQ:IsFieldUpdated('NUQ_LCORRE', nCt) )
				lRet := J183CORRES(oModelNUQ, nCt) //Verificação do preenchimento do histórico do Correspondente
			Endif
			
			//Valida os campos de Decisão
			If lRet  
				If (!Empty(FwFldGet('NUQ_OBSERV')) .And. Empty(FwFldGet('NUQ_DTDECI')) .And. Empty(FwFldGet('NUQ_CDECIS')) )    //permitir utilizar apenas o campo de observação
					lRet := .T.	
				Else 
					If (!Empty(FwFldGet('NUQ_DTDECI')) .Or. !Empty(FwFldGet('NUQ_CDECIS')) .Or. !Empty(FwFldGet('NUQ_OBSERV'))) ;          //Se um destes campos estiver preenchido...
						.AND. !(!Empty(FwFldGet('NUQ_DTDECI')) .And. !Empty(FwFldGet('NUQ_CDECIS')) .And. !Empty(FwFldGet('NUQ_OBSERV'))) //... mas um deles estiver em branco, deve ser preenchido!
				
					    JurMsgErro(STR0025+RetTitle('NUQ_DTDECI')+', '+RetTitle('NUQ_CDECIS')+', '+RetTitle('NUQ_OBSERV'))  // "Preencher os dados da decisão. "
					    lRet:= .F.
					    Exit
					EndIf    
				EndIf
			EndIf
		
		EndIF
	Next

//<- Verifica Duplicidade de 'Instância Atual' e se há pelo menos um 'Instância Atual'->
	If lRet
		If lDupInstAt
			JurMsgErro(STR0026) //'Não é permitido ter mais de uma instância atual. Verificar.'
			lRet:= .F.
		ElseIf !lInstAtual
			JurMsgErro(STR0027) //"É necessário ter uma instância atual, verificar"
			lRet:= .F.
		EndIf
	EndIf

// Retorna a linha qdo ocorreu a chamada
	oModelNUQ:GoLine( nLineAtual )

	RestArea( aAreaNUQ )
	RestArea( aArea )

	FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183NQU(cNatureza)
Monta a query de tipo de ação partir de parâmetro de natureza
Uso no cadastro de Instância.

@Return cNatureza   Campo de código de Natureza
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR183NQU(cNatureza)
	Local aArea    := GetArea()
	Local cQuery   := ""

	cQuery += "SELECT NQU_COD, NQU_DESC, NQU.R_E_C_N_O_ NQURECNO "
	cQuery += " FROM "+RetSqlName("NQU")+" NQU "
	cQuery += " WHERE NQU_FILIAL = '"+xFilial("NQU")+"'"
	cQuery += " AND NQU.D_E_L_E_T_ = ' '"

	If !Empty(cNatureza)
		cQuery += " AND NQU_ORIGEM IN ( "
		cQuery += "  SELECT DISTINCT NQ1_TIPO FROM "+RetSqlName("NQ1")+" NQ1 "
		cQuery += " 	WHERE NQ1_FILIAL = '"+xFilial("NQ1")+"'"
		cQuery += "     AND NQ1_COD = '"+cNatureza+"'"
		cQuery += "     AND NQ1.D_E_L_E_T_ = ' ')"
	EndIf

	RestArea( aArea )

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J183RetRec
Retorna o Recno para que seja feita a rotina de anexos

@param cCod
@param cCajuri 		- Código do Assunto Jurídico
@author Jorge Luis Branco Martins Junior
@since 23/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183RetRec(cCod, cCajuri)
	JurGetDados('NUQ',5,XFILIAL('NUQ')+FwfldGet(cCajuri)+FwfldGet(cCod),'NUQ_CAJURI+NUQ_COD')
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA183NPro(oModel)
Informa o número do processo da instância atual
Uso no cadastro de Processos.
@param  oModel Modelo de dados do cadastro de processo
@return cNumPro
@author Clóvis Eduardo Teixeira
@since 24/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA183NPro(oModel)
	Local cNumPro := ''
	Local nI
	Local oModelGrid := oModel:GetModel("NUQDETAIL")

	If oModelGrid <> Nil
		For nI := 1 To oModelGrid:GetQtdLine()
			If !oModelGrid:IsDeleted( nI ) .And. !oModelGrid:IsEmpty( nI ) .And. oModelGrid:GetValue('NUQ_INSATU', nI) == '1'
				cNumPro := (oModelGrid:GetValue( 'NUQ_NUMPRO', nI ))
				Exit
			EndIf
		Next
	EndIf

Return cNumPro

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183L3OK
Valida se o campo de Localização de 3. Nivel está vinculado ao de
Localização de 2. Nivel
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183L3OK()
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local aAreaNQE := NQE->( GetArea() )
	Local oModel   := FWModelActive()
	Local cLoc2N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC2N")
	Local cLoc3N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC3N")

	If !Empty(cLoc3N)

		NQE->( dbSetOrder( 1 ) )
		NQE->( dbSeek( xFilial( 'NQE' ) + cLoc3N ) )

		While !NQE->( EOF() ) .AND. xFilial( 'NQE' ) + cLoc3N == NQE->NQE_FILIAL + NQE->NQE_COD
			If cLoc2N == NQE->NQE_CLOC2N
				lRet := .T.
			Endif
			NQE->( dbSkip() )
		End

		If !lRet
			JurMsgErro(STR0005) // "Vara ou Camara não compatíveis com o Foro e/ou Tribunal"
			lRet := .F.
		EndIf

	EndIf

	RestArea( aAreaNQE )
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183L2OK
Valida se o campo de Localização de 2. Nivel está vinculado ao de
Comarca e se o digitado é da instância
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183L2OK()
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local aAreaNQC := NQC->( GetArea() )
	Local oModel   := FWModelActive()
	Local cComarca := oModel:GetValue("NUQDETAIL","NUQ_CCOMAR")
	Local cLoc2N   := oModel:GetValue("NUQDETAIL","NUQ_CLOC2N")

	NQC->( dbSetOrder( 3 ) )
	NQC->( dbSeek( xFilial( 'NQC' ) + cLoc2N ) )

	While !NQC->( EOF() ) .AND. xFilial( 'NQC' ) + cLoc2N == NQC->NQC_FILIAL + NQC->NQC_COD
		If cComarca == NQC->NQC_CCOMAR
			lRet := .T.
		Endif
		NQC->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0004) //"Foro ou Tribunal não compatíveis com a Comarca e/ou Instancia informadas"
		lRet := .F.
	EndIf

	RestArea( aAreaNQC )
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183UF
Funcao para validar os codigos de municipios em relação ao estado
nas abas de Detalhe e Instâncias do Processo.

@Param cOrimge:Indica o nome da origem da chamada.
				Exemplo:
				 'NSZMASTER' -> validar a aba de Detalhes
				 'NUQDETAIL' -> Validar a aba de Instancias / Unidades 
@author Rafael Rezende Costa
@since 05/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183UF( cOrigem )
	Local lRet   := .T.
	Local cMun   := ""
	Local cEst   := ""
	Local oModel := FWModelActive()

	Default cOrigem = ''

	If oModel <> NIL .AND. cOrigem <> ''
		Do Case
	
	//<- Detalhes do Processo ->
		Case cOrigem == 'NSZMASTER'
		
			IF oModel:GetModel('NSZMASTER'):HasField('NSZ_ESTADO') .And. oModel:GetModel('NSZMASTER'):HasField('NSZ_CMUNIC')
				cMun := oModel:GetModel('NSZMASTER'):GetValue('NSZ_CMUNIC')
				cEst := oModel:GetModel('NSZMASTER'):GetValue('NSZ_ESTADO')
				
				If EMPTY(cEst) .AND. !EMPTY(cMun)
					JurMsgErro(STR0028) // "Atenção: Para escolher/digitar o código do município é necessário que haja uma UF preenchida !"
					lRet := .F.
				Else
					If __ReadVar $ 'M->NSZ_ESTADO'
						lRet := ExistCpo("SX5","12"+cEst)
					ElseIf __ReadVar $ 'M->NSZ_CMUNIC'
						lRet := ExistCpo("CC2",cEst + ALLTRIM(cMun))
					EndIf
					
					If !Empty(cMun)
						DBSelectArea('CC2')
						(DbSetOrder(1)) 			//CC2_FILIAL+CC2_EST+CC2_CODMUN
								
						If !CC2->(DbSeek(xFilial("CC2")+cEst+cMun))
							JurMsgErro(STR0029) 	//"Atenção: O Código de municipio não é válido para esta UF !"
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIF
		
	//<- Aba de Instância / Unidades ->		
		Case cOrigem == 'NUQDETAIL'
	
			IF oModel:GetModel('NUQDETAIL'):HasField('NUQ_ESTADO') .And. oModel:GetModel('NUQDETAIL'):HasField('NUQ_CMUNIC')
				cMun := oModel:GetModel('NUQDETAIL'):GetValue('NUQ_CMUNIC')
				cEst := oModel:GetModel('NUQDETAIL'):GetValue('NUQ_ESTADO')
			
				If EMPTY(cEst) .AND. !EMPTY(cMun)
					JurMsgErro(STR0028)  // "Atenção: Para escolher/digitar o código do município é necessário que haja uma UF preenchida !"
					lRet := .F.
				Else
					If __ReadVar $ 'M->NUQ_ESTADO'
						lRet := ExistCpo("SX5","12"+cEst)
					ElseIf __ReadVar $ 'M->NUQ_CMUNIC'
						lRet := ExistCpo("CC2",cEst + cMun)
					EndIf
		
					If !Empty(cMun)
						DBSelectArea('CC2')
						(DbSetOrder(1)) 			//CC2_FILIAL+CC2_EST+CC2_CODMUN
						If !CC2->(DbSeek(xFilial("CC2")+cEst+cMun))
							JurMsgErro(STR0029) 						//JurMsgErro("Atenção: O Código de municipio não é válido para esta UF !")
							lRet := .F.
						EndIf
					EndIf
								
				EndIf
			EndIf
		EndCase
	EndIF
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA183VSU5
Verifica se o valor do campo de advogado é válido
Uso no cadastro de Instância

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA183VSU5()
	Local lRet      := .F.
	Local aArea     := GetArea()
	Local oModel    := FWModelActive()
	Local oModelNUQ := oModel:GetModel('NUQDETAIL')
	Local cQuery    := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') )
	Local cAlias    := GetNextAlias()

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If (cAlias)->U5_CODCONT == oModel:GetValue('NUQDETAIL','NUQ_CADVOG')
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0008) //"Campo inválido "
	EndIf

	(cAlias)->( dbcloseArea() )
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183VNQ1
Verifica se o valor do campo de natureza é válido
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183VNQ1()
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local aAreaNQ1 := NQ1->( GetArea() )

	NQ1->( dbSetOrder( 1 ) )
	NQ1->( dbSeek( xFilial( 'NQ1' ) + FwFldGet('NUQ_CNATUR') ) )

	If !NQ1->( EOF() ) .AND. xFilial( 'NQ1' ) + FwFldGet('NUQ_CNATUR') == NQ1->NQ1_FILIAL + NQ1->NQ1_COD
   
		lRet:= IIF(EMPTY(FwFldGet('NSZ_CPRORI')), NQ1->NQ1_ORIGEM == '1', NQ1->NQ1_ORIGEM == '2')

	EndIf

	If !lRet
		JurMsgErro(STR0030)  //"O código não é válido para a origem do processo!"
	EndIf

	RestArea( aAreaNQ1 )
	RestArea( aArea )

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183VLNQU
Verifica se o valor do campo de tipo de ação é válido
Uso no cadastro de Instância.

@param 	cMaster  	NUQDETAIL - Dados da Instância
@Return cCampo	    NUQ_CNATUR - Campo de código da natureza
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183VLNQU(cMaster, cCampo)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local oModel   := FWModelActive()
	Local cQuery   := JUR183NQU(oModel:GetValue(cMaster,cCampo))
	Local cAlias   := GetNextAlias()

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If (cAlias)->NQU_COD == oModel:GetValue(cMaster,'NUQ_CTIPAC')
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End

	If !lRet
		JurMsgErro(STR0030) //"O código não é válido para a origem do processo!"
	EndIf

	(cAlias)->( dbcloseArea() )
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183CliNUQ

Consulta padrao para cliente da unidade respeitando a restricao

@author Rodrigo Guerato
@since 31/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183CliNUQ()
	Local aArea     := GetArea()
	Local aAreaSA1  := SA1->(GetArea())
	Local lRet      := .F.
	Local aCampos   := {'A1_COD','A1_LOJA','A1_NOME'}
	Local aRestr    := {}
	Local cRetFim   := ""
	Local cRet      := ""
	Local nPos      := 0
	Local cSQL      := ""
	Local aTemp     := {}
	Local TABLANC   := ""
	Local aFields   := {}
	Local aOrder    := {}
	Local aFldsFilt := {}
	Local aCodsUser := {}
	Local nI        := 0
	Local nY        := 0
	Local lNY2InDic := FWAliasInDic("NY2")
	Local oTabTmp   := Nil
	Local aStruAdic := {}

	If IsPesquisa() .OR. IsInCallStack("JURA162")

		aRestr := JA162RstUs()

		If !Empty(aRestr)

			cSQL := "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
			cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

			If 'CLIENTES' $ cGrpRest

				cSQL += "	INNER JOIN " + RetSqlName("NWO") + " NWO ON (NWO.NWO_FILIAL = '"+xFilial("NWO")+"' AND "+ CRLF
				cSQL +=                                              " NWO.NWO_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
				cSQL +=                                              " NWO.NWO_CCLIEN = SA1.A1_COD AND "+ CRLF
				cSQL +=                                              " NWO.NWO_CLOJA = SA1.A1_LOJA AND "+ CRLF
				cSQL +=                                              " NWO.D_E_L_E_T_ = ' ') "+ CRLF

				cSQL += " WHERE SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
				cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

				If lNY2InDic

					cSQL += " UNION " + CRLF

					cSQL += "	SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME,  SA1.R_E_C_N_O_ RECNOLAN " + CRLF
					cSQL += 	" FROM " + RetSqlName("SA1") + " SA1 " + CRLF

					cSQL +=        " INNER JOIN " + RetSqlName("NSZ") + " NSZ ON (NSZ.NSZ_FILIAL = '"+xFilial("NSZ")+"' AND "+ CRLF
					cSQL +=                                                     " NSZ.NSZ_CCLIEN = SA1.A1_COD AND " + CRLF
					cSQL +=                                                     " NSZ.NSZ_LCLIEN = SA1.A1_LOJA AND " + CRLF
					cSQL +=                                                     " NSZ.D_E_L_E_T_ = ' ') " + CRLF
					cSQL +=         " LEFT JOIN " + RetSqlName("NUQ") + " NUQ ON (NUQ.NUQ_FILIAL = '"+xFilial("NUQ")+"' AND "+ CRLF
					cSQL +=                                                     " NUQ.NUQ_CAJURI = NSZ.NSZ_COD AND " + CRLF
					cSQL +=                                                     " NUQ.NUQ_INSATU = '1' AND " + CRLF
					cSQL +=                                                     " NUQ.D_E_L_E_T_ = ' ') " + CRLF

					cSQL += "	INNER JOIN " + RetSqlName("NY2") + " NY2 ON (NY2.NY2_FILIAL = '"+xFilial("NY2")+"' AND "+ CRLF
					cSQL +=                                              " NY2.NY2_CCONF = '" + aRestr[1][1] + "' AND " + CRLF
					cSQL +=                                              " NY2.NY2_CGRUP = SA1.A1_GRPVEN AND "+ CRLF
					cSQL +=                                              " NY2.D_E_L_E_T_ = ' ') "+ CRLF

					cSQL += " WHERE SA1.A1_FILIAL = '"+xFilial("SA1")+"'"+ CRLF
					cSQL +=   " AND SA1.D_E_L_E_T_ = ' ' "+ CRLF

				Endif
			EndIf

			cSQL += " GROUP BY SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.R_E_C_N_O_  " + CRLF

			cSQL := ChangeQuery(cSQL, .F.)

			nPos   := Len(AllTrim(cRet))
			cRetFim:= SUBSTRING(cRet,1,nPos-4)

			Aadd(aStruAdic, { "RECNOLAN", "RECNOLAN", "N", 100, 0, ""})	
			
			aTemp     := JurCriaTMP(GetNextAlias(), cSQL, 'SA1', , aStruAdic)
			oTabTmp   := aTemp[1]
			aFields   := aTemp[2]
			aOrder    := aTemp[3]
			aFldsFilt := aTemp[4]
			TABLANC   := oTabTmp:GetAlias()

			RestArea( aArea )
			RestArea(aAreaSA1)

			dbSelectArea(TABLANC)
			nResult := JurF3SXB('SA1', aCampos, "", .T., .F.,, cSQL)
			lRet := nResult > 0
			
			If lRet
				dbSelectArea("SA1")
				SA1->( dbGoto( nResult ) )
			EndIf

			//Apaga a Tabela temporária
			oTabTmp:Delete()

		Else
			nResult := JurF3SXB('SA1', aCampos, cRetFim, .T., .F.)
			lRet := nResult > 0
			
			If lRet
				dbSelectArea("SA1")
				SA1->( dbGoto( nResult ) )
			EndIf
		EndIf

	Else
		oModel := FWModelActive()
		
		if !Empty(oModel:GetValue('NSZMASTER','NSZ_CGRCLI'))
			cRetFim := "A1_GRPVEN == '"+oModel:GetValue('NSZMASTER','NSZ_CGRCLI')+"'"
		endif
		
		// Se o usuario conter o grupo de Cliente, deverá carregar os codigos de clientes já configurados.
		IF 'CLIENTES' $ cGrpRest
			aCodsUser := JurCodRst()
			
			cRetFim := ''
			For nI := 1 TO LEN(aCodsUser)
				aCods:= JurCdCliRst(aCodsUser[nI][1])
				
				For nY:= 1 to LEN(aCods)
					cRetFim += "A1_COD == '"+aCods[nY][1]+"'.AND.A1_LOJA=='"+aCods[nY][2]+"'"
					cRetFim += " .OR. "
				Next nY
			Next nI
			cRetFim:= LEFT(cRetFim , RAT(' .OR. ',cRetFim)-1 )
		EndIF

		nResult := JurF3SXB('SA1', aCampos, cRetFim, .T., .F.)
		lRet := nResult > 0
		
		If lRet
			dbSelectArea("SA1")
			SA1->( dbGoto( nResult ) )
		EndIf
		
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183NY3()
Filtra consulta padrão de localização de 4. nivel conforme localização de 3. nivel
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@#JUR183NY3()

@author Rafael Rezende Costa
@since 04/01/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183NY3()
	Local aArea       := GetArea()
	Local aSaveLines  := {}
	Local oModel      := Nil
	Local oModelNUQ   := Nil
	Local c3Loc       := ''
	Local cRet        := "@#@#"

	If !IsPesquisa()
		oModel			:= FwModelActive()

		If !(oModel:cId $ 'JURA095|JURA219')	// Se o Model que vier carregado for diferente do JURA095, carrega o Modelo correspondente do JURA095
			oModel		:= FWLoadModel( 'JURA095' )
			oModel:Activate()	// Ativa o model.

			oModelNUQ	:= oModel:GetModel( 'NUQDETAIL' )
			c3Loc 		:= oModel:GetValue('NUQDETAIL', 'NUQ_CLOC3N') // parametro para pesquisa
		EndIF

		aSaveLines	:= FWSaveRows()		// salva o contexto da linha em que esta posicionado.
	EndIf

	/*
	If Empty(Alltrim(c3Loc))
		c3Loc := M->NUQ_CLOC3N
	EndIf
	*/

	If !IsPesquisa() //.and. !IsInCallStack('JA095INC')
		If FwFldGet('NUQ_CLOC4N') == Nil .Or. Empty(FwFldGet('NUQ_CLOC3N'))
			cRet := "@#NY3->NY3_CLOC3N == '"+c3Loc+"'@#"
		Else
			cRet := "@#NY3->NY3_CLOC3N == '"+FwFldGet('NUQ_CLOC3N')+"'@#"
		EndIf
	Else

	EndIf

	RestArea( aArea )
	FWRestRows( aSaveLines )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183F3SU5
Customiza a consulta padrão de advogado para verificar o correspondente
da instância
Uso no cadastro de Instância

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183F3SU5()
	Local lRet      := .F.
	Local aArea     := GetArea()
	Local aPesq     := {"U5_CODCONT","U5_CONTAT"}
	Local oModel    := Nil
	Local oModelNUQ := Nil
	Local cQuery    := ''
	Local uRetorno  := 0

	If IsPesquisa()
		cQuery   := JA95SU5(M->NUQ_CCORRE)
	Else
		oModel    := FWModelActive()
		oModelNUQ := oModel:GetModel('NUQDETAIL')
		
		//<-- Verifica se o campo esta no model  ->
		IF oModelNUQ:HasField('NUQ_LCORRE')
			cQuery := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') , oModelNUQ:GetValue('NUQ_LCORRE') )
		Else
			cQuery := JA95SU5( oModelNUQ:GetValue('NUQ_CCORRE') )
		EndIf
	EndIf

	cQuery := ChangeQuery(cQuery, .F.)
	RestArea( aArea )

	uRetorno := JurF3SXB("SU5", aPesq, "", .F., .F.,, cQuery)
	lRet := uRetorno > 0
	
	If lRet
		DbSelectArea("SU5")
		SU5->( dbGoto( uRetorno ) )
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183NQE
Filtra consulta padrão de localização de 3. nivel conforme localização de 2. nivel
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@#JUR183NQE()

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183NQE()
	Local aArea       := GetArea()
	Local aSaveLines  := {}
	Local oModel      := Nil
	Local oModelNUQ   := Nil
	Local c2Loc       := ''
	Local cRet        := "@#@#"
	local cVara       := ''
	Local oCmpPesq2   := Nil
	Local nCt         := 0

	If IsPesquisa()
		oCmpPesq2 := J162CmpPes()                       //Função para retornar os campos da pesquisa. 
			For nCt := 1 To Len(oCmpPesq2)
				If 	oCmpPesq2[nCt]:CNomeCampo == 'NUQ_CLOC2N'
					cVara := oCmpPesq2[nCt]:Valor
					Exit
				Endif
			Next
			
				If Len(cVara) > 5
					cVara := StrTran(cVara, ";", "','")
					cVara :=  LEFT(cVara, RAT(",", cVara) - 2) 
				Endif
			
	Endif
	
	If IsPesquisa() .and. !IsInCallStack('JA095INC')
		cRet := "@#NQE->NQE_CLOC2N IN ('"+cVara+"')@#"
			Else
				If Empty(cVara)
					cRet := "@#NQE->NQE_CLOC2N IN ('"+FwFldGet('NUQ_CLOC2N')+"')@#"
				Else	
					If FwFldGet('NUQ_CLOC2N') == Nil .Or. Empty(FwFLdGet('NUQ_CLOC2N'))
						cRet := "@#NQE->NQE_CLOC2N IN ('"+cVara+"')@#"
					EndIf
				Endif
	EndIf
	
	If !IsPesquisa()
		oModel:= FwModelActive()

		If !(AllTrim(oModel:cId) $ 'JURA095|JURA219')			// Se o Model que vier carregado for diferente do JURA095, carrega o Modelo correspondente do JURA095
			oModel		:= FWLoadModel( 'JURA095' )
			oModel:Activate()	// Ativa o model.
			aSaveLines	:= FWSaveRows()
		Else
			aSaveLines	:= FWSaveRows()		// salva o contexto da linha em que esta posicionado.
		EndIf

		oModelNUQ	:= oModel:GetModel( 'NUQDETAIL' ) 
		cVara 		:= oModelNUQ:GetValue('NUQ_CLOC2N')
	EndIf

	RestArea( aArea )
	FWRestRows( aSaveLines )
	
	If Empty (cVara)
		cRet := ''
	EndIf 

return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183NQC
Filtra consulta padrão de localização de 2. nivel conforme instância e comarca
Uso no cadastro de Instância.

@Return cRet	 	Comando para filtro
@sample
@#JUR183NQC()

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183NQC()
	Local aArea     := GetArea()
	Local oModel    := FWModelActive()
	Local cComar    := ''
	Local cRet      := "@#@#"
	Local oCmpPesq  := Nil
	Local nCt       := 0

	If IsPesquisa()
		oCmpPesq := J162CmpPes()                      //Função para retornar os campos da pesquisa. 
		For nCt := 1 To Len(oCmpPesq)
			If 	oCmpPesq[nCt]:CNomeCampo == 'NUQ_CCOMAR'
				cComar := oCmpPesq[nCt]:Valor				
				Exit
			Endif
		Next
			
		If Len(cComar) > 4
			cComar := StrTran(cComar, ";", "','")
			cComar :=  LEFT(cComar, RAT(",", cComar) - 2) 
		Endif
			
	Endif

	If IsPesquisa() .and. !IsInCallStack('JA095INC')
	
		cRet := "@#NQC->NQC_CCOMAR IN ('"+cComar+"')@#"
	Else
		If Empty(cComar)
			cRet := "@#NQC->NQC_CCOMAR IN ('"+FwFldGet('NUQ_CCOMAR')+"')@#"
			cRet += " .AND. @#NQC->NQC_INSTAN IN ('"+FwFldGet('NUQ_INSTAN')+"', ' ')@#"
		Else
			cRet := "@#NQC->NQC_CCOMAR IN ('"+cComar+"')@#"
		Endif
	EndIf
	
	If !IsPesquisa()
		cComar  := oModel:GetValue('NUQDETAIL', 'NUQ_CCOMAR')
	EndIf

	If Empty(Alltrim(cComar))
		cComar  := Alltrim(M->NUQ_CCOMAR)
	EndIf

	RestArea( aArea )
	
	If Empty (cComar)
		cRet := ''
	EndIf 
	
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183F3NQU
Customiza a consulta padrão de tipo de ação conforme a natureza
Uso no cadastro de Instância.

@param 	cMaster  	NUQDETAIL - Dados da Instância
@param cCampo	    NUQ_CNATUR - Campo de código da natureza
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 28/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183F3NQU(cMaster, cCampo)
	Local lRet   := .F.
	Local aArea  := GetArea()
	Local oModel := Nil
	Local cQuery := ''
	Local aPesq  := {"NQU_COD","NQU_DESC"}

	Default cMaster := ''
	Default cCampo  := ''

	If IsPesquisa()
		cQuery   := JUR183NQU(M->NUQ_CNATUR)
	Else
		oModel   := FWModelActive()
		cQuery   := JUR183NQU(oModel:GetValue(cMaster,cCampo))
	EndIF

	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURA95F3', 'NQURECNO', @uRetorno, , aPesq,,,,,'NQU' )
		NQU->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183MES
Quando o processo está encerrado, verifica a quantidade de meses entre
a data de encerramento e a de distribuição do processo. Quando o processo
está em andamento, verifica a data atual e a data de distribuição.
@Return nRet	 	Quantidade de meses
@author Juliana Iwayama Velho
@since 03/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183MES()
	Local nRet       := 0
	Local cSituacao  := FwFldGet('NSZ_SITUAC')
	Local cDtDistrib := JurGetDados('NUQ',2,XFILIAL('NUQ')+FwFldGet('NSZ_COD')+'1','NUQ_DTDIST')
	Local cDtEncerra := FwFldGet('NSZ_DTENCE')

	If !Empty(cSituacao) .And. !Empty(cDtDistrib)
		If cSituacao == '1'
			nRet := DateDiffMonth(Date(),cDtDistrib)
		Elseif cSituacao == '2'
			If !Empty(cDtEncerra)
				nRet := DateDiffMonth(cDtEncerra, cDtDistrib)
			Endif
		EndIf
	Endif

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183CTPA
Preenchimento automatico da descricao do tipo de ação do processo,
conforme a instância atual

@param 	cTipoAcao  	Código do tipo de ação
@Return cRet	 	Descrição do tipo de ação do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183CTPA(cTipoAcao)
	Local cRet := JurGetDados('NQU',1,xFilial('NQU')+cTipoAcao,'NQU_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183CNAT
Preenchimento automatico da descricao da natureza do processo,
conforme a instância atual

@param 	cNatureza  	Código da natureza
@Return cRet	 	Descrição da natureza do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183CNAT(cNatureza)
	Local cRet := JurGetDados('NQ1',1,xFilial('NQ1')+cNatureza,'NQ1_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183CL3N
Preenchimento automatico da descricao da localização de 3º nível do processo,
conforme a instância atual

@param 	cLoc3n  	Código da localização de 3º nivel
@Return cRet	 	Descrição da localização de 3º nivel do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183CL3N(cLoc3n)
	Local cRet := JurGetDados('NQE',1,xFilial('NQE')+cLoc3n,'NQE_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183CL2N
Preenchimento automatico da descricao da localização de 2º nível do processo,
conforme a instância atual

@param 	cLoc2n  	Código da localização de 2º nivel
@Return cRet	 	Descrição da localização de 2º nivel do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183CL2N(cLoc2n)
	Local cRet := JurGetDados('NQC',1,xFilial('NQC')+cLoc2n,'NQC_DESC')
Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR183CCOM
Preenchimento automatico da descricao da comarca do processo, conforme
a instância atual

@param 	cComarca  	Código da comarca
@Return cRet	 	Descrição da comarca do processo

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR183CCOM(cComarca)
	Local cRet := JurGetDados('NQ6',1,XFILIAL('NQ6')+cComarca,'NQ6_DESC')
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU183VNPRO()
Valida o preenchimento do campo NUQ_NUMPRO e determina a comarca,
foro e vara nos campos da NUQ

Uso no cadastro de instancias do processo
@return lValido	- Informa se o valor do campo foi aceito 
@author Rafael Tenorio da Costa
@since 06/04/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU183VNPRO()

	Local oModel    := FWModelActive()
	Local oModelNUQ := oModel:GetModel('NUQDETAIL')
	Local cCajuri   := oModel:GetValue('NSZMASTER','NSZ_COD')
	Local cNumPro   := AllTrim( FwFldGet("NUQ_NUMPRO") )
	Local lValido   := .T.
	Local cDigito   := ""
	Local cTipoAS   := FwFldGet('NSZ_TIPOAS')
	Local cNatureza := FwFldGet("NUQ_CNATUR")
	Local cValCnj   := ""
	Local cProcesso := ""
	Local cAno      := ""
	Local cJtr      := ""
	Local cOrigem   := ""
	Local nResto    := 0
	Local lO00InDic := FWAliasInDic("O00")
	Local cComarca  := ""
	Local cForo     := ""
	Local cVara     := ""
	
	//Verifica se deve fazer a validacao do numero do processo CNJ
	If JGetParTpa(cTipoAS, "MV_JNUMCNJ", "2") == "1"
	
		If Empty( cNatureza ) .And. !IsInCallStack("SugInfoProc")	//Se não for Importação Manual de Distribuição
		
			lValido := .F.
			JurMsgErro(STR0038)		//"A Natureza deve ser informada."
		
		Else

			cValCnj	:= JurGetDados("NQ1", 1, xFilial("NQ1") + cNatureza, "NQ1_VALCNJ")
			
			//Verifica se a natureza valida CNJ			
			If Empty(cValCnj) .Or. cValCnj == "1" .Or. IsInCallStack("SugInfoProc")	//Importação Manual de Distribuição
		
				//Validação CNJ
				If Len(cNumPro) == 20
				
					//Pega Número seqüencial do Processo, por Unidade de Origem, a ser reiniciado a cada ano
					cProcesso	:= PadL( SubStr(cNumPro, 1	, 7), 7)
					
					//Pega digito verificador
					cDigito		:= PadL( SubStr(cNumPro, 8	, 2), 2)
					
					//Pega Ano do ajuizamento do Processo
					cAno		:= PadL( SubStr(cNumPro, 10	, 4), 4)
					
					//Pega	J	- Órgão ou Segmento do Poder Judiciário
					//		TR 	- Tribunal do respectivo Segmento do Poder Judiciário
					cJtr		:= PadL( SubStr(cNumPro, 14	, 3), 3)
					
					//Pega unidade de origem do Processo
					cOrigem		:= PadL( SubStr(cNumPro, 17	, 4), 4)
		
					//-------------------------------------------------------------------
					//Efetua a validação do processo com o digito verficador
					//-------------------------------------------------------------------						
					nResto := Mod( Val( cProcesso ), 97)
					
					nResto := Mod( Val( StrZero(nResto, 2) + cAno + cJtr), 97)
					
					nResto := Mod( Val( StrZero(nResto, 2) + cOrigem + cDigito), 97)
					
					//Valida numero de processo com digito verificador
					If nResto <> 1
					 
						lValido := .F.
						JurMsgErro(STR0036)		//"Número do processo incorreto, fora do padrão CNJ."
					Else
						If lO00InDic
							dbSelectArea("O00")
							O00->(dbSetOrder(1))

							If O00->(dbSeek(xFilial("O00") + SubStr(AllTrim(cJtr), 1, 1) + '.' + SubStr(AllTrim(cJtr), 2, 3) + '.' + AllTrim(cOrigem) ))
								cComarca := O00->O00_CCOMAR
								cForo    := O00->O00_CLOC2N
								cVara    := O00->O00_CLOC3N
							Endif	
							
							If !Empty(cComarca) .And. ( oModelNUQ:SetValue("NUQ_CCOMAR", cComarca) )
								If !Empty(cForo) .And. ( oModelNUQ:SetValue("NUQ_CLOC2N", cForo) )
									If !Empty(cVara) .And. ( oModelNUQ:SetValue("NUQ_CLOC3N", cVara) )
										lValido  := .T.
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				Else
				
					lValido := .F.
					JurMsgErro(STR0037)	//"Número CNJ inválido, verifique"
				EndIf
			EndIf
		EndIf
	EndIf

Return lValido

//-------------------------------------------------------------------
/*/{Protheus.doc} JU183MNPRO()
Retorna a mascara do campo NUQ_NUMPRO
Uso no cadastro de instancias do processo campo X3_PICTVAR
@return lValido	- Informa se o valor do campo foi aceito 
@author Rafael Tenorio da Costa
@since 06/04/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU183MNPRO()

	Local aArea    := GetArea()
	Local aAreaNUQ := NUQ->( GetArea() )
	Local cMascara := ""
	Local cTipoAS  := ""
	Local cValCnj  := ""
	Local oModel   := FWModelActive()
	Local cNatureza:= ""

	If oModel <> Nil .And. oModel:GetId() == "JURA095"
	
		//Se for chamado da NSZ posiciona na instância principal
		If ReadVar() == "M->NSZ_NUMPRO"
			oModel:GetModel("NUQDETAIL"):SeekLine( { {"NUQ_INSATU", "1"} } )
		EndIf
		
		cTipoAS	  := FwFldGet("NSZ_TIPOAS")
		cNatureza := FwFldGet("NUQ_CNATUR")
	Else
	
		If IsPesquisa()
 
			cTipoAS := StrTran( c162TipoAs, "'", "")
			
			DbSelectArea("NUQ")
			NUQ->( DbSetOrder(2) )	//NUQ_FILIAL+NUQ_CAJURI+NUQ_INSATU
			If NUQ->( DbSeek(xFilial("NUQ") + NSZ->NSZ_COD + "1") )
				cNatureza := NUQ->NUQ_CNATUR
			EndIf
		EndIf
	EndIf
	
	//Carrega tipo de formatação do CNJ
	cValCnj	:= JurGetDados("NQ1", 1, xFilial("NQ1") + cNatureza, "NQ1_VALCNJ")
	
	//Verifica se deve fazer a validacao do numero do processo CNJ
	If JGetParTpa(cTipoAS, "MV_JNUMCNJ", "2") == "1" .And. ( Empty(cValCnj) .Or. cValCnj == "1" )
		cMascara := "@R XXXXXXX-XX.XXXX.X.XX.XXXX"
	EndIf
	
	If oModel <> Nil .And. oModel:GetId() == "JURA095"
		cMascara += "%C"
	EndIf
	
	RestArea( aAreaNUQ )
	RestArea( aArea )
	
Return cMascara

//-------------------------------------------------------------------
/*/{Protheus.doc} JU183F3NQ6()
Filtro de comarca por UF.
Uso na consulta padrão de instancias do processo

@return lRet - Informa se a comarca pode ser exibida no F3
@author Jorge Luis Branco Martins Junior
@since 29/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU183F3NQ6()
	Local aArea := GetArea()
	Local cRet  := "@#@#"
	Local cUF   := ""
	Local nLine := 0
	Local oModel, oModelO00
	
	If !IsPesquisa() .And. IsInCallStack('JURA162')
		cUF := FwFldGet('NUQ_ESTADO')
	ElseIf IsInCallStack('JURA226') //De/Para Comarca CNJ
		oModel    := FwModelActive()
		oModelO00 := oModel:GetModel("O00DETAIL")
		nLine     := oModelO00:GetLine()
		cUF := oModelO00:GetValue('O00_UF', nLine)
	EndIf

	If !Empty(Alltrim(cUF))
		cRet := "@#NQ6->NQ6_UF == '" + cUF + "'@#"
	EndIf

	RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU183VlNQ6()
Validação de comarca por UF.
Uso na consulta padrão de instancias do processo

@return lRet	- Informa se o valor do campo é válido 
@author Jorge Luis Branco Martins Junior
@since 29/06/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU183VlNQ6()
	Local aArea := GetArea()
	Local lRet  := .T.
	Local cUF   := ""
	
	If !IsPesquisa() .And. IsInCallStack('JURA162')
		cUF := FwFldGet('NUQ_ESTADO')
	EndIf

	If !Empty(Alltrim(cUF))
		lRet := JurGetDados("NQ6",1,XFILIAL("NQ6") + FwFldGet('NUQ_CCOMAR'), "NQ6_UF") == cUF
	EndIf

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FEXP_MES(aParam)
Quantidade de meses do processo

@param Processo, Situação, Data Encerramento
@return nMeses 
@since 06/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function FEXP_MES(aParam)
Local nMeses     := 0
Local cCajuri    := aParam[1]
Local cSituacao  := JurGetDados('NSZ', 1, XFILIAL('NSZ') + cCajuri, 'NSZ_SITUAC')
Local cDtEncerra := JurGetDados('NSZ', 1, XFILIAL('NSZ') + cCajuri, 'NSZ_DTENCE')
Local cDtDistrib := JurGetDados('NUQ', 2, XFILIAL('NUQ') + cCajuri + '1', 'NUQ_DTDIST')

If !Empty(cSituacao) .And. !Empty(cDtDistrib)
	If cSituacao == '1'
		nMeses := DateDiffMonth(Date(),cDtDistrib)
	Elseif cSituacao == '2'
		If !Empty(cDtEncerra)
			nMeses := DateDiffMonth(cDtEncerra, cDtDistrib)
		Endif
	EndIf
Endif

Return Str(nMeses)

//-------------------------------------------------------------------
/*/{Protheus.doc} FEXP_AND(aParam)
Busca por processo o último andamento concatenando data + texto
@param Processo
@return nMeses 
@since 06/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function FEXP_AND(aParam)
Local aArea   := GetArea()
Local lFound  := .T.
Local cResult := "" 
Local cCajuri := aParam[1]

If Type("oMainWnd") == "U"
  RPCSetType(3)
  RPCSetEnv("01","01")
EndIf
	
dbSelectArea("NT4")
NT4->(dbSetOrder(2))

if NT4->(dbSeek(xFilial("NT4") + cCAJURI))

	While !NT4->(Eof()) .and. lFound
		lFound := NT4->NT4_CAJURI == cCAJURI
		if lFound
			cResult := ""
			cResult := I18N("#1 - #2", {NT4->NT4_DTANDA,NT4->NT4_DESC})														
		endif
		
		NT4->(DbSkip())
	EndDo		
endif		

NT4->(dbcloseArea())							
RestArea(aArea)
	
return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} FEXP_OBJ(aParam)
Concatena objetos por processo
@param Processo
@return nMeses 
@since 06/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function FEXP_OBJ(aParam)
Local aArea   := GetArea()
Local cResult := ""
Local cQry    := ""
Local aSQL    := {}
Local nI      := 0

cQry += " SELECT NSP_DESC " + CRLF
cQry += "   FROM " + RetSqlName("NSY") + " NSY " + CRLF
cQry += "  INNER JOIN " + RetSqlName("NSP") + " NSP " + CRLF
cQry += "     ON NSP.D_E_L_E_T_ = NSY.D_E_L_E_T_ " + CRLF
cQry += "    AND NSP.NSP_FILIAL = NSY.NSY_FILIAL " + CRLF
cQry += "    AND NSP.NSP_COD = NSY.NSY_CPEVLR " + CRLF
cQry += "  WHERE NSY.D_E_L_E_T_ = ' ' " + CRLF
cQry += "    AND NSY.NSY_FILIAL = '" + xFilial("NSY") + "' " + CRLF
cQry += "    AND NSY.NSY_CAJURI = '" + aParam[1] + "'" + CRLF

aSQL := JURSQL(cQry, {"NSP_DESC"})

If !Empty(aSQL)

	for nI := 1 to Len(aSQL)
		if (nI = 1)
			cResult += alltrim(aSQL[nI][1])
		else
			cResult += ',' + alltrim(aSQL[nI][1])
		endif 
	next
	
EndIf							

RestArea(aArea)	

return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} J183VldCnj()
Verifica se a validação CNJ esta ativa

@return lRetorno
@author Rafael Tenorio da Costa 
@since 	08/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183VldCnj(cTipoAS, cNatureza)

	Local aArea    := GetArea()
	Local aAreaNQ1 := NQ1->( GetArea() )
	Local cValCnj  := ""
	Local lRetorno := .F.
	
	Default cTipoAS   := FwFldGet("NSZ_TIPOAS")
	Default cNatureza := FwFldGet("NUQ_CNATUR")
	
	If Empty(cNatureza)
		lRetorno := .F.
	Else
		//Verifica se o CNJ esta ativo	
		cValCnj  := JurGetDados("NQ1", 1, xFilial("NQ1") + cNatureza, "NQ1_VALCNJ")
		lRetorno := JGetParTpa(cTipoAS, "MV_JNUMCNJ", "2") == "1" .And. (Empty(cValCnj) .Or. cValCnj == "1")
	EndIf
	
	RestArea( aAreaNQ1 )
	RestArea( aArea )

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J183VlAnAu()
Valida preenchimento do campo de andamento automatico. NUQ_ANDAUT

@return lRetorno
@author Rafael Tenorio da Costa 
@since 	08/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183VlAnAu()

	Local lRetorno	:= .T.
	
	//Verifica se a validacao CNJ esta desabilitada
	If !J183VldCnj() 
		lRetorno := .F.
		JurMsgErro(STR0039)	//"Este campo só pode ser alterado quando o número do processo está no padrão CNJ."
	EndIf
	
Return lRetorno	

//-------------------------------------------------------------------
/*/{Protheus.doc} J183InAnAu()
X3_RELACAO\X3_WHEN do campo de andamento automatico. NUQ_ANDAUT

@return cRetorno
@author Rafael Tenorio da Costa 
@since 	11/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183InAnAu() 
Local cRetorno := "1"

If !JurAuto()
	//Verifica se o andamento automatico esta ativo 2=Por instância 
	If JGetParTpa(cTipoAsJ, "MV_JANDAUT", "2") == "1" .And. JGetParTpa(cTipoAsJ, "MV_JTPANAU", "1") == "2"
		cRetorno := "2" //2=Por Instância
	EndIf
EndIf

Return cRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} JA183F3CNJ( )
Rotina que faz a chamada do processamento da carga inicial

@author Wellington Coelho
@since 08/08/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA183F3CNJ(lVisualiza,lInclui)
local lResult   := .F.
local nResult   := 0
local cFilter   := ""
Local cNatureza := ""

Default lVisualiza := .T.
Default lInclui    := .T.

If IsPesquisa()
	cNatureza   := M->NUQ_CNATUR
Else
	oModel    := FWModelActive()
	cNatureza := oModel:GetValue('NUQDETAIL','NUQ_CNATUR')
EndIF

If !Empty(cNatureza) // valida tipo da natureza
	cFilter += " NQU_ORIGEM IN ( "
	cFilter += "  SELECT DISTINCT NQ1_TIPO FROM "+RetSqlName("NQ1")+" NQ1 "
	cFilter += "   WHERE NQ1_FILIAL = '"+xFilial("NQ1")+"'"
	cFilter += "    AND NQ1_COD = '"+cNatureza+"'"
	cFilter += "    AND NQ1.D_E_L_E_T_ = ' ')"
EndIf

nResult := JurF3SXB("NQU",{"NQU_DESC","NQU_HRQCNJ"},cFilter, lVisualiza, lInclui)
lResult := nResult > 0

if lResult
  DbSelectArea("NQU")
  NQU->(dbgoTo(nResult))
endif

Return lResult

//-------------------------------------------------------------------
/*/{Protheus.doc} J183ADD3N()
Faz o cadastro da vara quando a vara não for identificada e o usuário 
tenha preenchido o campo NUQ_TLOC3N

@param 
@return lRet .T./.F. As informações são válidas ou não
@author Jorge Luis Branco Martins Junior
@since 28/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU183ADD3N(oModelNUQ, cComar, cForo)
Local aArea      := GetArea()
Local lRet       := .T.
Local cCodVara   := ""
Local cVara      := AllTrim(oModelNUQ:GetValue("NUQ_TLOC3N"))

If !Empty(cVara)
	cCodVara := J219IncNQE( cComar, cForo, SubStr( cVara, 1, TamSx3("NQE_DESC")[1] ), @lRet)
EndIf

If !Empty(cCodVara)
	cCodVara := AllTrim( cCodVara )

	If !( oModelNUQ:SetValue("NUQ_CLOC3N", cCodVara) )
		lRet := .F.
	EndIf	

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183COMEST()
Condição dos Gatilhos 003 ao 008 do campo NUQ_ESTADO para limpar os campos da comarca.

@param 
@return lRet .T./.F. Se a comarca é do estado ou não.
@author Leandro Armellini
@since 08/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183COMEST()
Local lRet   := .F.
Local oModel := FWModelActive()

	If oModel:GetValue("NUQDETAIL", "NUQ_ESTADO") = Posicione( 'NQ6', 1, xFilial( 'NQ6') + oModel:GetValue("NUQDETAIL", "NUQ_CCOMAR"), 'NQ6_UF') 
		lRet := .F.
	Else
		lRet := .T.	
	Endif
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183StaIns()
Função para pegar o Status da Instância.
Uso no X3_RELAÇÃO e gatilho do campo NUQ_STATUS.

@author  Rafael Tenorio da Costa
@since   26/09/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Function J183StaIns()

	Local cRet := "1"	//Ativo
	
	If !INCLUI .And. !Empty(NUQ->NUQ_DTENC)
		cRet := "2"		//Encerrado
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J183RetCor()
Retorna os correspondentes de um determinado processo.

@return  aCorres - Codigo, Loja
@author  Rafael Tenorio da Costa
@since   07/08/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J183RetCor(cFilPro, cCodPro)

	Local aArea   := GetArea()
	Local aCorres := {}
	Local cQuery  := ""
	
	cQuery  := " SELECT NUQ_CCORRE, NUQ_LCORRE"
	cQuery  += " FROM " + RetSqlName("NUQ")
	cQuery  += " WHERE NUQ_FILIAL = '" + cFilPro + "'"
	cQuery  += 	 " AND NUQ_CAJURI = '" + cCodPro + "'"
	cQuery	+=	 " AND NUQ_CCORRE > ' '"	
	cQuery  += 	 " AND D_E_L_E_T_ = ' '" 
	cQuery  += " GROUP BY NUQ_CCORRE, NUQ_LCORRE"

	aCorres := JurSql(cQuery, {"NUQ_CCORRE", "NUQ_LCORRE"})

	RestArea( aArea )
	
Return aCorres