#INCLUDE "JURA137.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA137
Rotina de integração SISCOSERV

@author Jorge Luis Branco Martins Junior
@since 13/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA137()
Local aSays	:= {}    
Local aButtons:= {}
Local nOpca	:= 0 
Local nRet		:= 0
Local lRet		:= .F.
Local oGrid
//--------------------------------------------------------
//@param cFunName     Nome da rotina de menu de processamento
//@param cTitle       Titulo da rotina de menu
//@param cDescription Descrição completa da rotina
//@param bProcess     Bloco de código de processamento. O bloco recebe a variavel que informa que a rotina foi cancelada
//@param cPerg        Nome do grupo de perguntas do dicionário de dados
//
//Pergunte:
// mv_par01 - Filial de ? 								(Caracter, Grupo 033)
// mv_par02 - Filial Até ? 								(Caracter, Grupo 033)
// mv_par03 - Data de Emissao/Canc De ? 	(Data)
// mv_par04 - Data de Emissao/Canc Até ?	(Data)
// mv_par05 - Cliente De ? 								(Caracter, Grupo 001)
// mv_par06 - Loja De ? 									(Caracter, Grupo 002)
// mv_par07 - Cliente Até ? 							(Caracter, Grupo 001)
// mv_par08 - Loja Até ? 									(Caracter, Grupo 002)
//--------------------------------------------------------
//oGrid:=FWGridProcess():New("JURA137",'Integração SIGAPFS/SISCOSERV','Esta funcionalidade tem como objetivo fazer a integração das faturas com o módulo de SISCOSERV, conforme parametros definidos.',{|| IIF( JSiscoServ(2), lRet := JA137Int(2), MsgAlert('Integração SISCOSERV está desabilitada'))},"JUR137"/*Pergunte*/)
oGrid:=FWGridProcess():New("JURA137",STR0001,STR0002,{|| IIF( JSiscoServ(2), lRet := JA137Int(2,,,oGrid), MsgAlert(STR0003))},"JUR137"/*Pergunte*/)
//oGrid:=FWGridProcess():New("JURA137",STR0001,STR0002,{|| lRet := JA137Int(2) },"JUR137"/*Pergunte*/)
oGrid:SetMeters(1)
oGrid:Activate()

If oGrid:IsFinished().And.lRet
	ApMsgInfo(STR0012)//"Integração Realizada com Sucesso"
//Else
//	Alert("Fim com erro")
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA137Int
Rotina de integração SISCOSERV

@Params		nTipo		1 - On Line
									2 - Off Line

					cEscr 	Codigo do escritório para integração online
          cFatur 	Codigo do escritório para integração online

@author Jorge Luis Branco Martins Junior
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA137Int(nTipo, cEscr, cFatur,oGrid)
Local aArea    	:= GetArea()
Local aAreaNXA		:= NXA->(GetArea())
Local aAreaSA1		:= SA1->(GetArea())
Local aAreaNXC		:= NXC->(GetArea())
Local cAlias 		:= NIL
Local cQuery 		:= ''
Local cCompl 		:= ''
Local cMsgErr		:= ''
Local cProd			:= ''
Local cLog				:= ''
Local cPais			:= ''
Local cModo			:= SuperGetMV( "MV_JMODO",, "" )
Local cNBS				:= SuperGetMV( "MV_JNBS",, "" )
Local cProdDes 	:= SuperGetMV( "MV_JPRODD",, "" )
Local cProdHon		:= SuperGetMV( "MV_JPRODH",, "" )
Local lIntOn 		:= SuperGetMV( 'MV_JSONOFF',, 2 ) == 1
Local nValor			:= 0
Local nOpc				:= 0
Local nVlr				:= 0
Local nI					:= 0
Local aCabP			:= {}
Local aItensP		:= {}
Local aCab				:= {}
Local aItens			:= {}
Local aValor			:= {}
Local aPerg			:= {}
Local lRet 			:= .F.
Local lJ170GRAVA    := FindFunction("J170GRAVA")

Default cEscr		:= ''
Default cFatur		:= ''
Default nTipo		:= 2

lAutoErrNoFile := .T.

aPerg	:= JA137Perg(nTipo)
/*
lRet	:= aPerg[1]
lFilial:= aPerg[2] Validação de Filial
lData	:= aPerg[3] Validação de Data
lCliLoj:= aPerg[4] Validação de Cliente e Loja
*/
lRet	:= aPerg[1]

If lRet
	cQuery := " SELECT NXA_COD COD, NXA_CESCR CESCR, NXA_CMOEDA CMOEDA, NXA_CCDPGT CCDPGT, NXA_DTEMI DTEMI, NXC_CCLIEN CCLIEN, NXC_CLOJA CLOJA, NXC_CCASO CCASO, SUM(NXC_VLHFAT) VLHON, SUM(NXC_VLDFAT) VLDES, NXA_SITUAC SITUAC, NRF_MOEDA MOEDA2, SUM(NXC_VLDESP) VLDESP, NXA.R_E_C_N_O_ RECNONXA, NVE_NBS NBS, NVE_MODO MODO, NVE_DTENTR DTENTR FROM " +RetSQLName("NXA")+ " NXA " + CRLF
	cQuery +=				" INNER JOIN " + RetSQLName("NXC") + " NXC ON ( " + CRLF
	cQuery +=					" NXC_CFATUR = NXA_COD AND " + CRLF
	cQuery +=					" NXC_CESCR = NXA_CESCR AND " + CRLF
	cQuery +=					" NXC_FILIAL = NXA_FILIAL AND " + CRLF

	If aPerg[4] .And. nTipo == 2
		cQuery +=				" NXC_CCLIEN||NXC_CLOJA BETWEEN '" + MV_PAR05+MV_PAR06 + "' AND '" + MV_PAR07+MV_PAR08 + "' AND " + CRLF // PERGUNTE CLIENTE LOJA
	EndIf

	cQuery +=					" NXC.D_E_L_E_T_ = ' ') " + CRLF
	cQuery +=				" INNER JOIN " + RetSQLName("SA1") + " A1 ON ( " + CRLF
	cQuery +=					"	A1_COD = NXC_CCLIEN AND " + CRLF
	cQuery +=					"	A1_LOJA = NXC_CLOJA AND " + CRLF
	cQuery +=					"	A1_FILIAL = NXC_FILIAL AND " + CRLF
	cQuery +=					"	A1_EST = 'EX' AND " + CRLF
	cQuery +=					"	A1.D_E_L_E_T_ = ' ') " + CRLF
	cQuery +=				" INNER JOIN " + RetSQLName("NVE") + " NVE ON ( " + CRLF
	cQuery +=					" NVE_CCLIEN = NXC_CCLIEN AND " + CRLF
	cQuery +=					" NVE_LCLIEN = NXC_CLOJA AND " + CRLF
	cQuery +=					" NVE_NUMCAS = NXC_CCASO AND " + CRLF
	cQuery +=					" NVE_FILIAL = NXC_FILIAL AND " + CRLF
	cQuery +=					" NVE.D_E_L_E_T_ = ' ') " + CRLF
	cQuery +=				" INNER JOIN " + RetSQLName("NRF") + " NRF ON ( " + CRLF
	cQuery +=					" NRF_COD = NVE_CTABH AND " + CRLF
	cQuery +=					" NRF_FILIAL = NVE_FILIAL AND " + CRLF
	cQuery +=					" NRF.D_E_L_E_T_ = ' ') " + CRLF
	cQuery +=		"	WHERE NXA.D_E_L_E_T_ = ' ' AND " + CRLF

	If nTipo == 1 .Or. (!aPerg[2] .And. nTipo == 2)
		cQuery +=		" NXA_FILIAL = '" +xFilial("NXA")+"' AND " + CRLF
	Else
		cQuery +=		" NXA_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND " + CRLF // PERGUNTE FILIAL
	EndIf

	If aPerg[3] .And. nTipo == 2
		cQuery +=		" ((NXA_DTEMI BETWEEN '"+DtoS(MV_PAR03)+"' AND '"+DtoS(MV_PAR04)+"' AND NXA_SITUAC = '1') OR "  + CRLF// PERGUNTE DTEMI
		cQuery +=		" (NXA_DTCANC BETWEEN '"+DtoS(MV_PAR03)+"' AND '"+DtoS(MV_PAR04)+"' AND NXA_SITUAC = '2')) AND " + CRLF// PERGUNTE DTCAN
	EndIf
	
	cQuery +=			" NXA.D_E_L_E_T_ = ' ' AND " + CRLF
	cQuery +=			" ((NXA_SISCOE = '' AND NXA_SITUAC = '1') OR " + CRLF
	cQuery +=			"	(NXA_SISCOE <> '' AND NXA_SISCOC = '' AND NXA_SITUAC = '2')) AND " + CRLF
	
	If nTipo == 1
		cQuery +=		"	NXA_CESCR = '" + cEscr + "' AND "	+ CRLF
		cQuery +=		"	NXA_COD = '" + cFatur + "' AND " + CRLF
	EndIf

	cQuery +=			"	NXA_TIPO = 'FT' " + CRLF
	cQuery +=		"	GROUP BY NXA_COD, NXA_CESCR, NXC_CCLIEN , NXC_CLOJA, NXC_CCASO, NXA_CMOEDA, NXA_CCDPGT, " + CRLF
	cQuery +=				    " NXA_DTEMI, NXA_SITUAC, NRF_MOEDA, NXA.R_E_C_N_O_, NVE_NBS, NXA_SISCOE, NXA_SISCOC, NXA_WO, NVE_MODO, NVE_DTENTR "


	cQuery := ChangeQuery( cQuery, .F.)
	cAlias := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAlias, .T., .F. )
 	(cAlias)->( dbGoTop() )

	If !(cAlias)->( EOF() )
		While !(cAlias)->( EOF() )
			
			If !lIntOn
				//oGrid:SetMaxMeter(2, 1, STR0013)//"Realizando integração"
				oGrid:SetMaxMeter(2, 1, STR0016 + IIf((cAlias)->SITUAC == '1',STR0017,STR0018)+ STR0019 + (cAlias)->COD + STR0020 + (cAlias)->CESCR)//"Realizando integração"
				//oGrid:SetMaxMeter(2, 1, "Realizando " + IIf((cAlias)->SITUAC == '1',"Inclusão","Exclusão")+" da Fatura: "+(cAlias)->COD+" / Escritório: "+(cAlias)->CESCR)//"Realizando integração"
			EndIf
			
  			lHon 		:= (cAlias)->VLHON > 0
  			lDes 		:= (cAlias)->VLDES > 0 .Or. (cAlias)->VLDESP > 0
				cPedido:= (cAlias)->COD+(cAlias)->CESCR+(cAlias)->CCLIEN+(cAlias)->CLOJA+(cAlias)->CCASO
      	cCompl	:= JA137Memo((cAlias)->RECNONXA)
      	cPais		:= JurGetDados('SA1',1,xFilial('SA1')+(cAlias)->CCLIEN+(cAlias)->CLOJA, 'A1_PAIS')

			If (cAlias)->SITUAC == '1'
				nOpc := 3
			Else
				nOpc := 5
			EndIf

			If lHon
				nVlr	:= (cAlias)->VLHON
				cProd	:= cProdHon
			ElseIf  (!lHon .And. lDes)
				If (cAlias)->VLDES > 0
					nVlr	:= (cAlias)->VLDES
				ElseIf (cAlias)->VLDESP > 0
					nVlr	:= (cAlias)->VLDESP				
				EndIf
				cProd	:= cProdDes
			EndIf
      
			If !Empty(Alltrim((cAlias)->NBS))
				cNBS := Alltrim((cAlias)->NBS)
			EndIf
			
			If !Empty(Alltrim((cAlias)->MODO))
				cModo := Alltrim((cAlias)->MODO)
			EndIf			

			If !Empty(Alltrim(cNBS)) .And. !Empty(Alltrim(cModo))

				EL0->(DbSetOrder(1))
				If EL0->(DbSeek(xFilial('EL0') + cNBS))
				
					aValor := JA201FConv((cAlias)->MOEDA2, (cAlias)->CMOEDA, nVlr, "9", SToD((cAlias)->DTEMI), "", "", , (cAlias)->CESCR, (cAlias)->COD )
					nValor := aValor[1]
					 			
					aCabP	 := JA137Cab(cPedido,(cAlias)->CCLIEN,(cAlias)->CLOJA,(cAlias)->MOEDA2,cCompl,SToD((cAlias)->DTEMI),(cAlias)->CCDPGT,(cAlias)->COD,aValor[2],1)
					aItensP := JA137Itens(cPedido,'0001',cProd,nValor,(cAlias)->COD,(cAlias)->CCLIEN,(cAlias)->CLOJA,1,cNBS,cPais,cModo,SToD((cAlias)->DTENTR))
					 			
					aCab 	:= JA137Cab(cPedido,(cAlias)->CCLIEN,(cAlias)->CLOJA,(cAlias)->MOEDA2,cCompl,SToD((cAlias)->DTEMI),(cAlias)->CCDPGT,(cAlias)->COD,aValor[2],2)
					aItens := JA137Itens(cPedido,'0001',cProd,nValor,(cAlias)->COD,(cAlias)->CCLIEN,(cAlias)->CLOJA,2)
		 			
					If (lHon .And. lDes)
						nVlr := 0
						If (cAlias)->VLDES > 0
							nVlr	:= (cAlias)->VLDES
						ElseIf (cAlias)->VLDESP > 0
							nVlr	:= (cAlias)->VLDESP				
						EndIf
						
						aValor := JA201FConv((cAlias)->MOEDA2, (cAlias)->CMOEDA, nVlr, "9", SToD((cAlias)->DTEMI), "", "", , (cAlias)->CESCR, (cAlias)->COD )
		        		nValor := aValor[1]


						aAdd(aItensP,{{"EJX_FILIAL"	, xFilial( "EJX" )	,NIL},;
														{"EJX_PROCES"	, cPedido						,NIL},;
														{"EJX_SEQPRC"	, '0002'							,NIL},;
														{"EJX_ITEM"		, cProdDes						,NIL},;
														{"EJX_NBS"			, cNBS								,NIL},;
														{"EJX_QTDE"		, 1 									,NIL},;
														{"EJX_PAIS"		, cPais								,NIL},;
														{"EJX_MODO"		, cModo								,NIL},;
														{"EJX_DTINI"		, SToD((cAlias)->DTENTR)	,NIL},;
														{"EJX_PRCUN"		, nValor							,NIL}})
		
						aAdd(aItens, {{"ELB_FILIAL"	, xFilial( "ELB" )	,NIL},;
														{"ELB_EXPORT"	, (cAlias)->CCLIEN	,NIL},;
														{"ELB_LOJEXP"	, (cAlias)->CLOJA		,NIL},;
														{"ELB_NRINVO"	, (cAlias)->COD			,NIL},;
														{"ELB_PROCES"	, cPedido 						,NIL},;
														{"ELB_SEQPED"	, '0002'							,NIL},;
														{"ELB_VLEXT"		, nValor							,NIL}})
					EndIf

			   		If (cAlias)->SITUAC == '1'
							lMsErroAuto := .F.
						
							If lIntOn
								MSExecAuto({|a,b,c,d| EECPS400(a,b,c,d)},aCabP,aItensP,,nOpc)
							Else
								MSExecAuto({|a,b,c,d| EECPS400(a,b,c,d)},aCabP,aItensP,,nOpc)
								oGrid:SetIncMeter(1)
							EndIf

				   		If lMsErroAuto
								MostraErro()
								//aLog := GetAutoGrLog()
								lRet := .F.
								Exit
				   		Else

								If lIntOn
									MSExecAuto({|a,b,c,d,e,f,g| ESSIS400(a,b,c,d,e,f,g)},'ELA',,,'V',aCab,aItens,nOpc)
								Else
									MSExecAuto({|a,b,c,d,e,f,g| ESSIS400(a,b,c,d,e,f,g)},'ELA',,,'V',aCab,aItens,nOpc)
									oGrid:SetIncMeter(1)
								EndIf
				 					
								If lMsErroAuto
									MostraErro()
									//aLog := GetAutoGrLog()
									lRet := .F.
									Exit
						 		EndIf

				   		EndIf
						Else
							lMsErroAuto := .F.
						
							If lIntOn
								MSExecAuto({|a,b,c,d,e,f,g| ESSIS400(a,b,c,d,e,f,g)},'ELA',,,'V',aCab,aItens,nOpc)
							Else
								MSExecAuto({|a,b,c,d,e,f,g| ESSIS400(a,b,c,d,e,f,g)},'ELA',,,'V',aCab,aItens,nOpc)
								oGrid:SetIncMeter(1)
							EndIf

				   		If lMsErroAuto
								MostraErro()
								//aLog := GetAutoGrLog()
								lRet := .F.
								Exit
				   		Else
							
							If lIntOn
								MSExecAuto({|a,b,c,d| EECPS400(a,b,c,d)},aCabP,aItensP,,nOpc)
							Else		
								MSExecAuto({|a,b,c,d| EECPS400(a,b,c,d)},aCabP,aItensP,,nOpc)
								oGrid:SetIncMeter(1)
			 				EndIf

							If lMsErroAuto
								MostraErro()
								//aLog := GetAutoGrLog()
								lRet := .F.
								Exit
					 		EndIf
		
				   		EndIf
					EndIf

				Else
					lRet := .F.
					JurMsgErro(STR0014)//'Verifique Parâmetro MV_JNBS e preencha corretamente.'
					Exit
				EndIf
			Else
				lRet := .F.
				JurMsgErro(STR0015)//'Não foi preenchido o campo que indica a NBS no caso da fatura. Não foi preenchido o parâmetro que indica NBS em situação de ausência do preenchimento no cadastro do caso. (Parâmetro MV_JNBS)'
				Exit
			EndIf
	
			If lRet
				NXA->( DBGoTo( (cAlias)->RECNONXA ) )
				RecLock('NXA',.F.)
				If (cAlias)->SITUAC == '1'
					NXA->NXA_SISCOE := Date() 
				Else
					NXA->NXA_SISCOC := Date() 
				EndIf
				//NXA->NXA_SISLOG := ''
				NXA->(MsUnLock())
				//Grava na fila de sincronização
				If lJ170GRAVA
					J170GRAVA("NXA", xFilial("NXA") + NXA->NXA_CESCR + NXA->NXA_COD, "4")
				EndIf
			/*ElseIf !lRet .And. lMsErroAuto
				NXA->( DBGoTo( (cAlias)->RECNONXA ) )
				RecLock('NXA',.F.)
				For nI := 1 to Len(aLog)
					cLog += aLog[nI] 
				Next
				NXA->NXA_SISLOG := cLog
				NXA->(MsUnLock())
				JurMsgErro('Houve erro na integração da fatura. Verifique observação inserida na Fatura ' + NXA->NXA_COD + ' / Escritório ' + NXA->NXA_CESCR)
				Exit*/
			EndIf

			(cAlias)->(DbSkip())
		EndDo
	Else
		lRet := .F.
		MsgAlert(STR0004)//"Não existem faturas a serem integradas com o módulo SISCOSERV"
	EndIf

(cAlias)->(DbCloseArea())

EndIf

RestArea( aAreaNXC )
RestArea( aAreaSA1 )
RestArea( aAreaNXA )
RestArea( aArea    )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA137Cab
Rotina que monta o array com o cabeçalho

@author Jorge Luis Branco Martins Junior
@since 18/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA137Cab(cPedido,cCli,cLoja,cMoeda,cCompl,dDtEmi,cCPgto,cFatura,nTxMoe,nTipo)
Local aCab := {}

	cMoeda := SUBSTR(cMoeda,2,1)

If nTipo == 1
	AAdd(aCab, {"EJW_FILIAL" , xFilial( "EJW" )	,NIL})
	AAdd(aCab, {"EJW_PROCES"	, cPedido				,NIL}) //NXA_COD+NXA_CESCR      +NXC_CCLIEN+NXC_CLOJA+NXC_CCASO
	AAdd(aCab, {"EJW_ORIGEM" , "SIGAPFS"			,NIL})
	AAdd(aCab, {"EJW_DTPROC"	, dDtEmi				,NIL})	
	AAdd(aCab, {"EJW_IMPORT"	, cCli					,NIL})
	AAdd(aCab, {"EJW_LOJIMP"	, cLoja					,NIL})
	AAdd(aCab, {"EJW_MOEDA"	, Val(cMoeda)			,NIL})
Else
	AAdd(aCab, {"ELA_FILIAL"	, xFilial( "ELA" )	,NIL})
	AAdd(aCab, {"ELA_IMPORT"	, cCli					,NIL})
	AAdd(aCab, {"ELA_LOJIMP"	, cLoja					,NIL})
	AAdd(aCab, {"ELA_NRINVO"	, cFatura				,NIL})
	AAdd(aCab, {"ELA_ORIGEM"	, "SIGAPFS"			,NIL})
	AAdd(aCab, {"ELA_DTEMIS"	, dDtEmi				,NIL})
	AAdd(aCab, {"ELA_CONDPG"	, cCPgto				,NIL})
	AAdd(aCab, {"ELA_MOEDA"	, Val(cMoeda)			,NIL})
	AAdd(aCab, {"ELA_TX_MOE"	, nTxMoe				,NIL})
	AAdd(aCab, {"ELA_PROCES"	, cPedido				,NIL})
EndIf

Return aCab

//-------------------------------------------------------------------
/*/{Protheus.doc} JA137Itens
Rotina que monta o array com os itens

@author Jorge Luis Branco Martins Junior
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA137Itens(cPedido,cNum,cProd,nValor,cFatura,cCli,cLoja,nTipo,cNBS,cCPais,cModo,dDtEntr)
Local aArea		:= GetArea()
Local aItens		:= {}

Default cNBS		:= SuperGetMV( "MV_JNBS",, "" )
Default cCPais	:= ''
Default cModo	:= SuperGetMV( "MV_JMODO",, "" )

If nTipo == 1

	aAdd(aItens, {{"EJX_FILIAL"	, xFilial( "EJX" )	,NIL},;
									{"EJX_PROCES"	, cPedido						,NIL},;
									{"EJX_SEQPRC"	, cNum								,NIL},;
									{"EJX_ITEM"		, cProd								,NIL},;
									{"EJX_NBS"			, cNBS								,NIL},;
									{"EJX_QTDE"		, 1 									,NIL},;
									{"EJX_PAIS"		, cCPais							,NIL},;
									{"EJX_MODO"		, cModo								,NIL},;
									{"EJX_DTINI"		, dDtEntr						,NIL},;
									{"EJX_PRCUN"		, nValor							,NIL}})

Else

	aAdd(aItens, {{"ELB_FILIAL"	, xFilial( "ELB" )	,NIL},;
									{"ELB_EXPORT"	, cCli								,NIL},;
									{"ELB_LOJEXP"	, cLoja								,NIL},;
									{"ELB_NRINVO"	, cFatura						,NIL},;
									{"ELB_PROCES"	, cPedido 						,NIL},;
									{"ELB_SEQPED"	, cNum								,NIL},;
									{"ELB_VLEXT"		, nValor							,NIL}})
EndIf

RestArea(aArea)

Return aItens

//-------------------------------------------------------------------
/*/{Protheus.doc} JA137Perg
Rotina que valida os dados registrados no pergunte

@author Jorge Luis Branco Martins Junior
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA137Perg(nTipo)
Local lFilial	:= .F.
Local lData	:= .F.
Local lCliLoj	:= .F.
Local lRet		:= .T.
Local aRet		:= {}

If nTipo == 2
	//Validação de FILIAL do pergunte
	If (!Empty(MV_PAR01) .And. !Empty(MV_PAR02) .And. MV_PAR02 >= MV_PAR01) .Or. (Empty(MV_PAR01) .And. !Empty(MV_PAR02))
		lFilial := .T.
	ElseIf !Empty(MV_PAR01) .And. Empty(MV_PAR02)
		lRet := .F.
		MsgAlert(STR0005)//'Filtro de Filial incorreto. Valor "Filial de" está preenchido e Valor "Filial até" não.'
	ElseIf MV_PAR01 > MV_PAR02 .And. !Empty(MV_PAR01) .And. !Empty(MV_PAR02)
		lRet := .F.
		MsgAlert(STR0006)//'Filtro de Filial incorreto. Valor "Filial de" é maior que Valor "Filial até".'
	EndIf
	
	//Validação de DATAS do pergunte
	If (!Empty(MV_PAR03) .And. !Empty(MV_PAR04) .And. MV_PAR04 >= MV_PAR03) .Or. (Empty(MV_PAR03) .And. !Empty(MV_PAR04))
		lData := .T.
	ElseIf !Empty(MV_PAR03) .And. Empty(MV_PAR04)
		lRet := .F.
		MsgAlert(STR0007)//'Filtro de Data incorreto. Valor "Data de" está preenchido e Valor "Data até" não.'
	ElseIf MV_PAR03 > MV_PAR04 .And. !Empty(MV_PAR03) .And. !Empty(MV_PAR04)
		lRet := .F.
		MsgAlert(STR0008)//'Filtro de Data incorreto. Valor "Data de" é maior que Valor "Data até".'
	EndIf
	
	//Validação de CLIENTE-LOJA do pergunte
	If (!Empty(MV_PAR05) .And. !Empty(MV_PAR06) .And. !Empty(MV_PAR07) .And. !Empty(MV_PAR08) .And. MV_PAR05+MV_PAR06 <= MV_PAR07+MV_PAR08) .Or. (Empty(MV_PAR05) .And. Empty(MV_PAR06) .And. !Empty(MV_PAR07) .And. !Empty(MV_PAR08))
		lCliLoj := .T.
	ElseIf !Empty(MV_PAR05) .And. !Empty(MV_PAR06) .And. Empty(MV_PAR07) .And. Empty(MV_PAR08)
		lRet := .F.
		MsgAlert(STR0009)//'Filtro de Cliente e Loja incorreto. Valores "Cliente e Loja de" estão preenchido e Valores "Cliente e Loja até" não.'
	ElseIf MV_PAR07+MV_PAR08 < MV_PAR05+MV_PAR06 .And. !Empty(MV_PAR05) .And. !Empty(MV_PAR06) .And. !Empty(MV_PAR07) .And. !Empty(MV_PAR08)
		lRet := .F.
		MsgAlert(STR0010)//'Filtro de Cliente e Loja incorreto. Valores "Cliente e Loja de" são maiores que Valores "Cliente e Loja até".'
	ElseIf (!Empty(MV_PAR05) .And. Empty(MV_PAR06)) .Or. (!Empty(MV_PAR07) .And. Empty(MV_PAR08)) .Or. (Empty(MV_PAR05) .And. !Empty(MV_PAR06)) .Or. (Empty(MV_PAR07) .And. !Empty(MV_PAR08))
		lRet := .F.
		MsgAlert(STR0011)//'Filtro de Cliente e Loja incorreto. Preencha sempre cliente e loja.'
	EndIf

	aRet := {lRet, lFilial, lData, lCliLoj}
Else
	aRet := {.T., .F., .F., .F.}	
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA137Memo
Rotina que trata campo tipo MEMO

@author Jorge Luis Branco Martins Junior
@since 15/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA137Memo(nRecno)
Local aArea			:= GetArea()
Local cVlrCampo	:= NIL

If  nRecno > 0
	NXA->( dbGoTo( nRecno ))
	cVlrCampo := NXA->NXA_TXTFAT
EndIf

RestArea(aArea)

Return cVlrCampo

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Rotina de Schedule da integração SISCOSERV X SIGAPFS

@author Jorge Luis Branco Martins Junior
@since 19/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SchedDef()
Local aOrd   := {}
Local aParam := {}

aParam := { "P"	, ;	// Tipo R para relatorio P para processo
"JUR137"		, ;	// Pergunte do relatorio, caso nao use passar ParamDef
""			, ;	// Alias
aOrd			, ;	// Array de ordens
}

Return aParam