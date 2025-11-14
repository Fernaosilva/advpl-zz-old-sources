#Include "Protheus.Ch"
//-------------------------------------------------------------------
/*/{Protheus.doc} JA203ARat
Função para controlar a tela de Rateio do Desconto / Acréscimo da Fatura

@Param  cEscrit   Código do Escritório da Fatura
@Param  cNumFat   Número da Fatura
@Param  cTipo     Tipo do Rateio: 1 - Desconto / 2 - Acréscimo
		
@Return -

@author David G. Fernandes
@since 01/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203ARat(cEscrit, cNumFat, cTipo, cPreFt, lExibe, lInsSld)  
Local lRet := .F.
Local aRet := {.F., "JA203ARat"} 
Private oRateio 

	oRateio := TJRATCASO():New(cEscrit,cNumFat, cTipo, cPreFt)          
	If lExibe
		oRateio:DrawScreen()
	EndIf

	If lInsSld
		lRet := oRateio:InsereSaldo(lExibe)
	EndIf
	
	If lExibe
		lRet := oRateio:ActiveScreen()	
	EndIF
	
	//Se rateio de Acrescimo ou do pagador, executa a confirmacao dos valores (nao existe tela)
	If cTipo $ "2|3"
		lRet := oRateio:Confirma()
	EndIf
	
	If lRet 
		aRet := {.T., "JA203ARat"} 
	Endif

Return aRet
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3RATEI
Monta a consulta padrão para as guias de rateio do desconto da fatura

@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample
Consulta padrão específica NXB001

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3RATEI(cAlias)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local cQuery   := ""
	Local nI := 0
	Local oModel	:= Nil
	Local oModelNX8	:= Nil
	Local oModelNX1	:= Nil      
	Local aSearch 	:= {{'NX1_CCLIEN',1},{'NX1_CLOJA',2},{'NX1_CCASO',3},{'NX1_CCONTR',3}}
	Local aCampos 	:= {'NX1_CCONTR','NX1_CCLIEN','NX1_CLOJA','NX1_CCASO','NX1_DCASO','NX1_VTS','NX1_VTAB'}
	Local TABLANC 	:= ""
	Local aFields	:= {}
	Local aOrder  	:= {}
	Local nINX8		:= 0
	Local nINX1		:= 0
	Local lAchou	:= .F.
		
	If cAlias == 'NXC' .AND. oRateio:GetQtdCaso() > 0
		cQuery   := J203QRYRAT(oRateio:GetEscrit(), oRateio:GetFatura(), cAlias, '2' )
  
		cQuery += "   AND NXC.NXC_CCLIEN||NXC.NXC_CLOJA||NXC.NXC_CCONTR||NXC.NXC_CCASO NOT IN ( "
		For ni := 1 to oRateio:GetQtdCaso()
			cQuery += " '" + oRateio:GetGrdCaso(ni)[1]+'||'+oRateio:GetGrdCaso(ni)[2]+'||'+oRateio:GetGrdCaso(ni)[3]+'||'+oRateio:GetGrdCaso(ni)[4]+"',"
		Next
		cQuery += " '' )" 

		cQuery := ChangeQuery(cQuery, .F.)
		
		uRetorno := ''
	
		RestArea( aArea )
	    
		DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
		If JurF3Qry( cQuery, 'JURRAT', cAlias+'RECNO', @uRetorno  )
			(cAlias)->( dbGoto( uRetorno ) )
			lRet := .T.
		EndIf
   
	ElseIf cAlias == 'NX1' 
		oModel		:= FwModelActive()
		oModelNX8	:= oModel:GetModel("NX8DETAIL")
		oModelNX1	:= oModel:GetModel("NX1DETAIL")
		
		aTemp 		:= JACriaTMP(cAlias)

		TABLANC   := aTemp[1]
		aFields		:= aTemp[2]
		aOrder		:= aTemp[3]
		aStruDest	:= aTemp[5]
		
		For nINX8 := 1 to oModelNX8:Length()
			oModelNX8:GoLine(nINX8)
			For nINX1 := 1 to oModelNX1:Length()
				lAchou := .F.
				For nI := 1 to oRateio:GetQtdCaso()
					
					IF	oRateio:GetGrdCaso(nI)[1] == oModelNX1:GetValue("NX1_CCLIEN", nINX1) .AND.;
							oRateio:GetGrdCaso(nI)[2] == oModelNX1:GetValue("NX1_CLOJA", nINX1) .AND.;
							oRateio:GetGrdCaso(nI)[3] == oModelNX1:GetValue("NX1_CCONTR", nINX1) .AND.;
							oRateio:GetGrdCaso(nI)[4] == oModelNX1:GetValue("NX1_CCASO", nINX1)
						
						lAchou := .T.
						Exit
					EndIf
					
				Next nI

				If !lAchou
					RecLock( TABLANC, .T. )
	             	For nI := 1 to len(aStruDest)
						( TABLANC )->( FieldPut( FieldPos( aStruDest[ni][1] ),  oModelNX1:GetValue(aStruDest[ni][1])  )  )
					Next nI
					( TABLANC )->(MsUnLock())
				EndIf

			Next nINX1
		Next nINX8
		
       /***************************/
		dbSelectArea(TABLANC)
		If JurF3Tab( aSearch, TABLANC, {}, aCampos, 'JURA202')
		dbSelectArea("NX1")
			NX1->( dbSetOrder(1) )  //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
			NX1->( dbSeek( xFilial( 'NX1' ) + (TABLANC)->(NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO) ) )
			lRet := .T.
		EndIf
         //Retorno: NX1_CCLIEN + NX1_CLOJA + NX1_CCONTR + NX1_CCASO + 

		//Apaga a Tabela temporária
		( TABLANC )->( dbCloseArea() )
		FErase( TABLANC + IndexExt() )
		FErase( TABLANC + GetDBExtension() )

	EndIf	
	
Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J203QRYRAT
Retorna as querys utilizadas na consulta dos contratos / casos / participantes
na inclusão par ao rateio e para a rotina de inclusão do saldo.

@author David Gonçalves Fernandes
@since 24/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J203QRYRAT(cEscrit, cNumFat, cAlias, cTipo, cPreFt )
Local cQuery := ""

Do Case
	Case cAlias == 'NXB'
		If cTipo == '1' //Count
			cQuery := " SELECT COUNT(NXB.NXB_CESCR) COUNTNXB " + CRLF
		ElseIf cTipo == '2' //F3
			cQuery := " SELECT NXB.NXB_CESCR, NXB.NXB_CFATUR, NXB.NXB_CCONTR, NT0.NT0_NOME, NXB.NXB_VLFATH, " + CRLF
			cQuery += "        NXB.R_E_C_N_O_ NXBRECNO  " + CRLF
		ElseIf cTipo == '3'//Saldos
			cQuery := " SELECT NXB.NXB_CCONTR, NT0.NT0_NOME, NXB.NXB_VLFATH,  " + CRLF
			cQuery += "        NXB.R_E_C_N_O_ NXBRECNO  " + CRLF
		EndIf
		cQuery += "   FROM " + RetSQLName("NXB") + " NXB, " + RetSQLName("NT0") + " NT0 " + CRLF
		cQuery += "  WHERE NXB.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NT0.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NXB.NXB_FILIAL = '" + xFilial('NXB') + "' " + CRLF
		cQuery += "    AND NT0.NT0_FILIAL = '" + xFilial('NT0') + "' " + CRLF
		cQuery += "    AND NXB.NXB_CCONTR = NT0.NT0_COD " + CRLF
		cQuery += "    AND NXB.NXB_VLFATH > 0 " + CRLF
		cQuery += "    AND NXB.NXB_CESCR  = '" + cEscrit + "' " + CRLF
		cQuery += "    AND NXB.NXB_CFATUR = '" + cNumFat + "' " + CRLF
		
	Case cAlias == 'NXC'
		If cTipo == '1' //Count
			cQuery := " SELECT COUNT(NXC.NXC_CESCR) COUNTNXC " + CRLF
		ElseIf cTipo == '2' //F3
			cQuery := " SELECT NXC.NXC_CCONTR, NXC.NXC_CCLIEN, NXC.NXC_CLOJA, NXC.NXC_CCASO, " + CRLF
			cQuery += " 	      NVE.NVE_TITULO,  NXC.NXC_VLTS, NXC.NXC_VLTAB, " + CRLF
			cQuery += "        NXC.R_E_C_N_O_ NXCRECNO " + CRLF
		ElseIf cTipo == '3'//Saldos
			cQuery := " SELECT NXC.NXC_CCONTR, NXC.NXC_CCLIEN, NXC.NXC_CLOJA, NXC.NXC_CCASO, " + CRLF
			cQuery += "        NVE.NVE_TITULO, NXC.NXC_VLTS, NXC.NXC_VLTAB, NXC.NXC_VLHFAT, NXC.NXC_DRATL," + CRLF
			cQuery += "        NXC.NXC_DRATL, NXC_DRATE, " + CRLF
			cQuery += "        NXC.R_E_C_N_O_ NXCRECNO  " + CRLF
		EndIf
		cQuery += "   FROM " + RetSQLName("NXC") + " NXC, " + RetSQLName("NVE") + " NVE " + CRLF
		cQuery += "  WHERE NXC.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NVE.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NXC.NXC_FILIAL = '" + xFilial('NXC') + "' " + CRLF
		cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial('NVE') + "' " + CRLF
		cQuery += "    AND NXC.NXC_CCLIEN = NVE.NVE_CCLIEN " + CRLF
		cQuery += "    AND NXC.NXC_CLOJA  = NVE.NVE_LCLIEN " + CRLF
		cQuery += "    AND NXC.NXC_CCASO  = NVE.NVE_NUMCAS " + CRLF
		cQuery += "    AND NXC.NXC_CESCR  = '" + cEscrit + "' " + CRLF
		cQuery += "    AND NXC.NXC_CFATUR = '" + cNumFat + "' " + CRLF
		
	Case cAlias == 'NXD'
		If cTipo == '1' //Count
			cQuery := " SELECT COUNT(NXD.NXD_CESCR) COUNTNXD  " + CRLF
		ElseIf cTipo == '2' //F3
			cQuery := " SELECT NXD.NXD_CCLIEN, NXD.NXD_CLOJA, NXD.NXD_CCASO, NXD.NXD_CPART, NXD.NXD_CSEQ,  " + CRLF
			cQuery += "        RD0.RD0_NOME,  NXD.NXD_VLADVG, " + CRLF
			cQuery += "        NXD.R_E_C_N_O_ NXDRECNO  " + CRLF
		ElseIf cTipo == '3'//Saldos
			cQuery := " SELECT NXD.NXD_CCLIEN, NXD.NXD_CLOJA, NXD.NXD_CCASO, NXD.NXD_CPART, NXD.NXD_CSEQ,   " + CRLF
			cQuery += "        RD0.RD0_NOME, NXD.NXD_VLADVG,  " + CRLF
			cQuery += "        NXD.R_E_C_N_O_ NXDRECNO  " + CRLF
		EndIf
		cQuery += "   FROM " + RetSQLName("NXD") + " NXD, " + RetSQLName("RD0") + " RD0                " + CRLF
		cQuery += "  WHERE NXD.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND RD0.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NXD.NXD_FILIAL = '" + xFilial('NXD') + "' " + CRLF
		cQuery += "    AND RD0.RD0_FILIAL = '" + xFilial('RD0') + "' " + CRLF
		cQuery += "    AND NXD.NXD_CPART  = RD0_CODIGO " + CRLF
		cQuery += "    AND NXD.NXD_VLADVG     > 0 " + CRLF
		cQuery += "    AND NXD.NXD_CESCR  = '" + cEscrit + "' " + CRLF
		cQuery += "    AND NXD.NXD_CFATUR = '" + cNumFat + "' " + CRLF


	Case cAlias == 'NX1'
		If cTipo == '1' //Count
			cQuery := " SELECT COUNT(NX1.NX1_CPREFT) COUNTNX1 " + CRLF
		ElseIf cTipo == '2' //F3
			cQuery := " SELECT NX1.NX1_CCONTR, NX1.NX1_CCLIEN, NX1.NX1_CLOJA, NX1.NX1_CCASO, " + CRLF
			cQuery += " 	      NVE.NVE_TITULO,  NX1.NX1_VTS, NX1.NX1_VTAB," + CRLF
			cQuery += "        NX1.R_E_C_N_O_ NX1RECNO  " + CRLF
		ElseIf cTipo == '3'//Saldos
			cQuery := " SELECT NX1.NX1_CCONTR, NX1.NX1_CCLIEN, NX1.NX1_CLOJA, NX1.NX1_CCASO, " + CRLF
			cQuery += " 	      NVE.NVE_TITULO,  NX1.NX1_VTS, NX1.NX1_VTAB, NX0.NX0_VLFATH, NX1.NX1_VDESCO," + CRLF
			cQuery += "        NX1.R_E_C_N_O_ NX1RECNO  " + CRLF
		EndIf
		cQuery += "   FROM " + RetSQLName("NX1") + " NX1, " + RetSQLName("NVE") + " NVE, " + RetSQLName("NX0") + " NX0 " + CRLF
		cQuery += "  WHERE NX1.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NVE.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NX0.D_E_L_E_T_ = ' ' " + CRLF
		cQuery += "    AND NX1.NX1_FILIAL = '" + xFilial('NX1') + "' " + CRLF
		cQuery += "    AND NVE.NVE_FILIAL = '" + xFilial('NVE') + "' " + CRLF
		cQuery += "    AND NX0.NX0_FILIAL = '" + xFilial('NX0') + "' " + CRLF
		cQuery += "    AND NX1.NX1_CCLIEN = NVE.NVE_CCLIEN " + CRLF
		cQuery += "    AND NX1.NX1_CLOJA  = NVE.NVE_LCLIEN " + CRLF
		cQuery += "    AND NX1.NX1_CCASO  = NVE.NVE_NUMCAS " + CRLF
		cQuery += "    AND NX1.NX1_CPREFT = '" + cPreFt + "' " + CRLF
		cQuery += "    AND NX0.NX0_COD    = NX1.NX1_CPREFT " + CRLF
		
	OtherWise
		cQuery := " "
EndCase

Return cQuery


//-------------------------------------------------------------------
/*/{Protheus.doc} J203QTDRAT
Verifica se é necessário fazer o rateio do desconto para a fatura
- Conta se há vários contratos, vários casos ou vários participantes

@author David Gonçalves Fernandes
@since 32/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203QTDRAT(cEscrit, cNumFat)
	Local lRet := .F.
	Local aArea := GetArea()
	Local cQuery := ""
	Local cQryRes := GetNextAlias()
	Local nCountNXB := 0
	Local nCountNXD := 0
	Local nCountNXE := 0            
    
	DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
		
	cQuery := J203QRYRAT(cEscrit, cNumFat,'NXB', '1' )

 	cQuery := ChangeQuery(cQuery, .F.)	
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	nCountNXB := (cQryRes)->COUNTNXB
  	(cQryRes)->(dbCloseArea())

	cQuery := J203QRYRAT(cEscrit, cNumFat,'NXC', '1' )
	cQuery := ChangeQuery(cQuery, .F.)	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	nCountNXC := (cQryRes)->COUNTNXC
  	(cQryRes)->(dbCloseArea())
  
	cQuery := J203QRYRAT(cEscrit, cNumFat,'NXD', '1' )
	cQuery := ChangeQuery(cQuery, .F.)	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	nCountNXD := (cQryRes)->COUNTNXD
  	(cQryRes)->(dbCloseArea())

	RestArea(aArea)
	
	lRet := ( nCountNXB > 1 ) .OR. ( nCountNXD > 1 ) .OR. (nCountNXE > 1)

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JaRemPos
Remove itens do array (cria um novo array sem o item excluído)
Pois a Função ADEL() exclui o item mas mantém a posição vazia.

@Params aArray, nPos

@author David G. Fernandes
@since 18/03/10
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JaRemPos(aArray, nPos)
Local ni
Local aRet := {}

	if !Empty(aArray)
		For ni := 1 to len(aArray)
			If !Empty(aArray[ni]) .AND. ni <> nPos
				aAdd(aRet, aArray[ni] )
			EndIf
		Next
	EndIf
	
Return aRet
