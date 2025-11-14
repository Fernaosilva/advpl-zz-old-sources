#INCLUDE "CTBXMIX.ch"
#Include "PROTHEUS.CH"

#DEFINE D_PRELAN		"9"

Static lAprova
Static lX3Aprova := If(GetNewPar("MV_ORCAPRV","S") == "S",.T.,.F.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CtUltDtLP ³ Autor ³ Simone Mie Sato       ³ Data ³ 10.02.02 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a data de apuracao anterior a data solicitada        			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtUltDtLP(cAlias,cConta,,dData,cMoeda,cTpsald)                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³{nSaldoAtu,nDebito,nCredito,nAtuDeb,nAtuCrd,nSaldoAnt,nAntDeb,nAntCrd}³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                  			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Entidade Principal                      		    ³±±
±±³          ³ ExpC2 = Codigo da Entidade que sera impressa no corpo do relatorio   ³±±
±±³          ³ ExpD1 = Data                                              		    ³±±
±±³          ³ ExpC3 = Moeda                                             		    ³±±
±±³          ³ ExpC4 = Tipo de Saldo                                     		    ³±±
±±³          ³ ExpN1 = Ordem                                             		    ³±±
±±³          ³ ExpC4 = Identifica qual sera a Entidade Principal         		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtUltDtLP(cAlias,cConta,cCusto,cItem,cClVl,dData,cMoeda,cTpSald,dDataLP)

Local aSaveArea		:= (cAlias)->(GetArea())

#IFDEF TOP
	Local cCond			:= ""
	Local cCtUltDtLP	:= "" 
	Local cQuery		:= ""
	Local ni
#ENDIF	

#IFDEF TOP
	If ( TcSrvType()!="AS/400" )

		If cAlias == 'CTI'   
			cCond 	:=	" ARQ.CTI_CLVL = '"+cClVl+"' AND "
			cCond 	+=	" ARQ.CTI_ITEM = '"+cItem+"' AND "
			cCond 	+=	" ARQ.CTI_CUSTO = '"+cCusto+"' AND "
		ElseIf cAlias == 'CT4'
			cCond 	:=	" ARQ.CT4_ITEM = '"+cItem+"' AND "
			cCond 	+=	" ARQ.CT4_CUSTO = '"+cCusto+"' AND "
		ElseIf cAlias == 'CT3'                               
			cCond 	:=	" ARQ.CT3_CUSTO = '"+cCusto+"' AND "
		Endif

		cCtUltDtLP	:= "cCtUltDtLP"
		cQuery		:= "SELECT MAX("+cAlias+"_DATA) MAXDATA "
		cQuery		+= "FROM "+RetSqlName(cAlias)+ " ARQ "
		cQuery		+= "WHERE ARQ.D_E_L_E_T_ = ' ' AND "   
		cQuery		+= cCond           
		cQuery		+= " ARQ."+cAlias+"_CONTA = '"+ cConta + "' AND "
		cQuery		+= " ARQ."+cAlias+"_TPSALD = '"+ cTpSald + "' AND "
		cQuery		+= " ARQ."+cAlias+"_MOEDA = '"+ cMoeda + "' AND "
		cQuery		+= " ARQ."+cAlias+"_LP = 'Z' AND "
		cQuery		+= " ARQ."+cAlias+"_DATA < '"+DTOS(dData)+"'"
		cQuery 		:= ChangeQuery(cQuery)
	
		If ( Select ( "cCtUltDtLP" ) <> 0 )
			dbSelectArea ( "cCtUltDtLP" )
			dbCloseArea ()
		Endif

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCtUltDtLP,.T.,.F.)

		aStru := (cAlias)->(dbStruct())
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				If Subs(aStru[ni,1],1,8) == cAlias+"_DATA"
					TCSetField(cCtUltDtLP,"MAXDATA", aStru[ni,2],aStru[ni,3],aStru[ni,4])
				EndIf
			Endif
		Next ni

		dDataLP	:= cCtUltDtLP->MAXDATA

	EndIf
#ENDIF

RestArea(aSaveArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CtbLegenda ³ Autor ³ Wagner Mobile Costa ³ Data ³ 13.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para criacao de Legenda SigaCtb           ³±±
±±³          ³ Retorna a legenda para o Browse/Cria caixa da legenda      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbLegenda(cAlias, nReg)
                        
Local aLegenda 	:= {}
Local uRetorno 	:= .T.
Local lX3STATSL	:= CV2->(FieldPos("CV2_STATSL") > 0)

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	If cAlias = "CT2"
		If FindFunction("CTBLCUSO") .And. CTBLCUso()
			Aadd(uRetorno, { "Substr(CT2->CT2_ROTINA,1,9) = '__CTBLC__'","f7_amar"} ) 
		Endif
		SX5->(DbSeek(xFilial("SX5") + "SL"))
		While SX5->X5_TABELA = "SL" .And. ! SX5->(Eof())
			Aadd(uRetorno, { 'CT2_TPSALD = "' + Left(SX5->X5_CHAVE, 1) + '"',;
							  CtbLegRes(Left(SX5->X5_CHAVE, 1)) } ) 
			SX5->(DbSkip())
		EndDo
	ElseIf cAlias = "CV1"
		Aadd(uRetorno, { 'CV1_STATUS = "3"', "f5_cinz" })
		If lAprova = Nil						
			lAprova := 		(SX3->(DbSetOrder(2)), SX3->(DbSeek("CV1_APROVA")),;
		 					 SX3->(DbSetOrder(1)), X3Uso(SX3->X3_USADO))
		Endif
		If lAprova
			Aadd(uRetorno, { 'CV1_APROVA = " "', "f5_verm" })
			Aadd(uRetorno, { 'Ctb390Leg("1")', "f5_amar" })
		Else
			Aadd(uRetorno, { 'Ctb390Leg("2")', "f5_verm" })
		Endif
		Aadd(uRetorno, { 'Ctb390Leg("3")', "f5_azul" })
		Aadd(uRetorno, { 'Ctb390Leg("4")', "f5_verd" })
	ElseIf cAlias == "CV2"
		If lX3Aprova
			If lX3STATSL
				Aadd(uRetorno, { 'CV2->CV2_APROVA = " " .AND. CV2->CV2_STATUS = "1" .AND. CV2->CV2_STATSL <> "1"' 	, "f5_verm" })	/// NÃO APROVADO E S/ SALDO
				Aadd(uRetorno, { 'CV2->CV2_APROVA <> " " .AND. CV2->CV2_STATUS = "1" .AND. CV2->CV2_STATSL <> "1"'	, "f5_amar" })	/// APROVA  E S/ SALDO
			Else
				Aadd(uRetorno, { 'CV2->CV2_APROVA = " " .AND. CV2->CV2_STATUS = "1"'	, "f5_verm" })	/// NÃO APROVADO E S/ SALDO
				Aadd(uRetorno, { 'CV2->CV2_APROVA <> " " .AND. CV2->CV2_STATUS = "1"'	, "f5_amar" })	/// APROVA  E S/ SALDO
			EndIf
		Else
			If lX3STATSL
				Aadd(uRetorno, { 'CV2->CV2_STATUS = "1" .AND. CV2->CV2_STATSL <> "1"'	, "f5_verm" })	/// S/ SALDO (não há aprovação)
			Else
				Aadd(uRetorno, { 'CV2->CV2_STATUS = "1" ', "f5_verm" })	/// S/ SALDO (não há aprovação)			
			EndIf
		Endif
		Aadd(uRetorno, { 'CV2->CV2_STATUS = "3"'								, "f5_cinz" })		/// ORCAMENTO REVISADO
		Aadd(uRetorno, { 'CV2->CV2_STATUS = "2"'								, "f5_verd" })		/// APROVADO GER.SALDO TOTAL
		If lX3STATSL
			Aadd(uRetorno, { 'CV2->CV2_STATUS = "1" .AND. CV2->CV2_STATSL = "1"', "f5_azul" })		/// APROVADO GER.SALDO PARCIAL			
		Else
			Aadd(uRetorno, { 'Ctb390Lg2("2")'									, "f5_azul" })		/// APROVADO GER.SALDO PARCIAL
		EndIf
	ElseIf cAlias = "CTC"
		SX5->(DbSeek(xFilial("SX5") + "SL"))
		While SX5->X5_TABELA = "SL" .And. ! SX5->(Eof())
			Aadd(uRetorno, { 'CTC_TPSALD = "' + Left(SX5->X5_CHAVE, 1) + '"',;
							  CtbLegRes(Left(SX5->X5_CHAVE, 1)) } ) 
			SX5->(DbSkip())
		EndDo
	Endif				           			// Inclui outros tratamento aqui
Else
	If cAlias = "CT2"
		SX5->(DbSeek(xFilial("SX5") + "SL"))
		While SX5->X5_TABELA = "SL" .And. ! SX5->(Eof())
			If Left(SX5->X5_CHAVE, 1) = D_PRELAN
				Aadd(aLegenda, { CtbLegRes(Left(SX5->X5_CHAVE, 1)), X5Descri() })
			Else
				Aadd(aLegenda, { CtbLegRes(Left(SX5->X5_CHAVE, 1)), STR0001 +  X5Descri() }) //"Lancamento "
			Endif
			SX5->(DbSkip())
		EndDo
		If FindFunction("CTBLCUSO") .And. CTBLCUso()
			Aadd(aLegenda, {"f7_amar",STR0010} ) 
		Endif
	ElseIf cAlias = "CV1"
		If lAprova
			aLegenda := { 	{ "f5_verm", "Orcamento nao aprovado" },;
							{ "f5_amar", "Orcamento aprovado sem saldo contabil" } }
		Else
			aLegenda := { 	{ "f5_verm", "Orcamento em aberto" } }
		Endif
		Aadd(aLegenda, { "f5_azul", "Saldo Contabil gerado parcialmente" })
		Aadd(aLegenda, { "f5_verd", "Saldo Contabil gerado total" })
		Aadd(aLegenda, { "f5_cinz", "Orcamento revisado" })
	ElseIf cAlias = "CV2"
		aLegenda := {}
		If lX3Aprova
			Aadd(aLegenda, { "f5_verm", "Orcamento nao aprovado" })
			Aadd(aLegenda, { "f5_amar" , "Orcamento aprovado sem saldo contabil" })
		Else
			Aadd(aLegenda, { "f5_verm", "Orcamento sem saldo gerado" })
		Endif
		Aadd(aLegenda, { "f5_azul"	  , "Saldo Contabil gerado parcialmente" })
		Aadd(aLegenda, { "f5_verd"   , "Saldo Contabil gerado total" })
		Aadd(aLegenda, { "f5_cinz"   , "Orcamento revisado" })
		///Aadd(aLegenda, { "BR_PRETO"   , " " })
	ElseIf cAlias = "CTC"
		SX5->(DbSeek(xFilial("SX5") + "SL"))
		While SX5->X5_TABELA = "SL" .And. ! SX5->(Eof())
			If Left(SX5->X5_CHAVE, 1) = D_PRELAN
				Aadd(aLegenda, { CtbLegRes(Left(SX5->X5_CHAVE, 1)), X5Descri() })
			Else
				Aadd(aLegenda, { CtbLegRes(Left(SX5->X5_CHAVE, 1)), STR0001 +  X5Descri() }) //"Lancamento "
			Endif
			SX5->(DbSkip())
		EndDo
	Endif				           			// Inclui outros tratamento aqui
	
	BrwLegenda(cCadastro, STR0002, aLegenda) //"Legenda"
Endif

Return uRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CtbLegRes  ³ Autor ³ Wagner Mobile Costa ³ Data ³ 13.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o resource a ser utilizado na legenda              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbLegRes()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lPar1 = Indica se eh ou nao um saldo interno               ³±±
±±³          ³ lPar2 = Indica se apresenta ou nao mensagem                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SigaCtb                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do saldo sendo verificado                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbLegRes(cSaldo)

Local cResource := ""
Local aArea 	:= GetArea()
Local aAreaSx5 	:= SX5->(GetArea())
Local aLegenda 	:= { "f5_null", "f5_verd", "f5_amar", "f5_azul", "f5_marr", "f5_verm", "f7_null" }

If SX5->(DbSeek(xFilial() + "SM" + cSaldo))
	cResource := AllTrim(SX5->X5_DESCRI)
Endif

If Empty(cResource) .And. Ctb130SldInt(cSaldo, .F.)
	If cSaldo < "5"
		cResource := aLegenda[Val(cSaldo) + 1]
	ElseIf cSaldo = D_PRELAN
		cResource := aLegenda[Len(aLegenda)]
	Endif
Endif

SX5->(RestArea(aAreaSx5))
RestArea(aArea)

Return cResource

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb390Leg ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 06.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de retorno para amentaria                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctba390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb390Leg(cTpLegenda)

Local nRecno, nIndex := CV1->(IndexOrd())
Local nAprvSSld := nAberto := nTotal := nLidos := 0, lRet := .F.

Static cSeqMostra

If cSeqMostra = Nil
	cSeqMostra := StrZero(1,TamSx3("CV1_SEQUEN")[1])
Endif

M->CV1_ORCMTO	:= CV1->CV1_ORCMTO
M->CV1_CALEND	:= CV1->CV1_CALEND
M->CV1_MOEDA	:= CV1->CV1_MOEDA
M->CV1_REVISA	:= CV1->CV1_REVISA
nRecno := CV1->(Recno())
CV1->(DbSetOrder(1))
CV1->(DbGoto(nRecno))

While CV1->CV1_FILIAL+CV1->CV1_ORCMTO+CV1->CV1_CALEND+CV1->CV1_MOEDA+CV1->CV1_REVISA=;
	  xFilial("CV1")+M->CV1_ORCMTO+M->CV1_CALEND+M->CV1_MOEDA+M->CV1_REVISA .And.;
	  ! CV1->(Eof())
	If lAprova .And. ! Empty(CV1->CV1_APROVA) .And. CV1->CV1_STATUS = "1"
		nAprvSSld ++
	ElseIf CV1->CV1_STATUS = "1"
		nAberto ++
	ElseIf CV1->CV1_STATUS = "2"
		nTotal ++
	Endif
	nLidos ++
	CV1->(DbSkip())
EndDo

CV1->(DbSetOrder(nIndex))
CV1->(DbGoto(nRecno))

If cTpLegenda = "1" .And. nAprvSSld = nLidos
	lRet := .T.
ElseIf cTpLegenda = "2" .And. nAberto = nLidos
	lRet := .T.
ElseIf cTpLegenda = "3" .And. nAberto > 0 .And. nTotal > 0
	lRet := .T.
ElseIf cTpLegenda = "4" .And. nTotal = nLidos
	lRet := .T.
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb390Lg2 ³ Autor ³ Marcos S. Lobo        ³ Data ³ 16.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de retorno para legenda da rotina de orçamentos CTB ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctba390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb390Lg2(cTpLegenda)
       
Local lRet	  := .F.
Local nIndCV1 := CV1->(IndexOrd())
Local nRecCV1 := CV1->(Recno())
Local nLidos  := nGerados := 0
Local cFilCV2 := xFilial("CV2")

DEFAULT cTPLegenda	:= "1" ///Testar Condição 1= Saldo Totalmente Gerado / 2= Saldo Parcialmente Gerado

Public M->CV2_FILIAL	:= CV2->CV2_FILIAL
Public M->CV2_ORCMTO	:= CV2->CV2_ORCMTO
Public M->CV2_CALEND	:= CV2->CV2_CALEND
Public M->CV2_MOEDA		:= CV2->CV2_MOEDA
Public M->CV2_REVISA	:= CV2->CV2_REVISA
 
dbSelectArea("CV1")
dbSetOrder(1)
If MsSeek(cFilCV2+CV2->(CV2_ORCMTO+CV2_CALEND+CV2_MOEDA+CV2_REVISA))
	While !CV1->(Eof()) .and. cFilCV2+CV2->(CV2_ORCMTO+CV2_CALEND+CV2_MOEDA+CV2_REVISA) == CV1->(CV1_FILIAL+CV1_ORCMTO+CV1_CALEND+CV1_MOEDA+CV1_REVISA)
		nLidos += 1
		If CV1->CV1_STATUS == "2"
			nGerados += 1
		Endif
		CV1->(dbSkip())
	Enddo
Endif

CV1->(dbSetOrder(nIndCV1))
CV1->(dbGoTo(nRecCV1))

DO CASE
CASE cTpLegenda = "1"	/// CONDIÇÃO PARA SALDO CONTABIL GERADO TOTAL
	If Iif(lX3Aprova,!Empty(CV2->CV2_APROVA),.T.) .and. nLidos == nGerados 
		lRet := .T.		/// SE ESTIVER APROVADO E A QUANTIDADE DE REGISTROS (DETALHE) LIDOS = A QUANTIDADE DE GERADOS
	Endif
CASE cTpLegenda = "2" /// CONDIÇÃO PARA SALDO CONTABIL GERADO PARCIALMENTE
	If Iif(lX3Aprova,!Empty(CV2->CV2_APROVA),.T.) .and. nLidos <> nGerados 
		lRet := .T.	/// SE ESTIVER APROVADO E A QUANTIDADE DE REGISTROS (DETALHE) LIDOS <> A QUANTIDADE DE GERADOS
	Endif
OTHERWISE
	lRet := .T.
ENDCASE
      
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBINTRAN ³ Autor ³ Totvs                 ³ Data ³ 23.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Indica se a contabilizacao pode ser executada dentro de    ³±±
±±³          ³ uma transacao                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctbxmix                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = 0 para testar se pode ou nao executar em uma       ³±±
±±³          ³         transacao sem mensagens;                           ³±±
±±³          ³       = 1 para verificar retornando as razoes pelas quais a³±±
±±³          ³         contabilizacao nao pode ser executada na transacao ³±±
±±³          ³ ExpL1 = se ira ira mostrar o lancamento                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbInTran( nModo, lMostraLCTO )
	Local lRet		:= .T.
	Local cMensagem	:= ""
	
	DEFAULT lMostraLCTO := .T.
	
	If lMostraLCTO
	      lRet		:= .F.
	      cMensagem += IIf( nModo == 1, STR0003, "" ) + CRLF
	EndIf
	
	If GetMV( "MV_ALTLCTO" ) == "S"
	      lRet 		:= .F.     
	      cMensagem += IIf(nModo == 1, STR0004, "" ) + CRLF
	EndIf
	
	If SuperGetMV( "MV_PRELAN", .F., "N" ) == "N"
	      lRet 		:= .F.                                                                                        
	      cMensagem += IIf(nModo == 1, STR0005, "" ) + CRLF
	EndIf
	
	If SuperGetMV( "MV_CT105MS", .F., "S" ) == "S"
	      lRet 		:= .F.
	      cMensagem += IIf(nModo == 1, STR0006, "" ) + CRLF
	EndIf
	
	If !lRet .AND. nModo == 1
	      Help( " ", 1, "HELP",, STR0007 + CRLF + cMensagem, 1, 0 )
	EndIf
Return lRet
