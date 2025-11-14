#INCLUDE "PROTHEUS.CH"
#INCLUDE "CTK811.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ CTK811   ³ Autor ³ Simone Mie Sato       ³ Data ³ 23.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Atualizacao do CTK.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTK811                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTK811(lForaUpd)

Local aSaveArea	:= GetArea()
Local cAlias	:= "CTK"
Local cFilCTK	:= ""
Local cFilCV3	:= ""
Local cModoCTK  := ""
Local nRecSX2
Local nPosCV3
Local _aCampos	:={}
Local cChaveCTk := ' '
Local lContinua	:= .T.
#IFDEF TOP
	Local aStru		:= {}
	Local cQuery	:= ""
	Local cUpdCV3	:= ""
	Local nI		:= 0
	Local cProc     := "CTK811"
	Local aResult   := {}
	Local iRet      := 0
	Local lTop4AS400:= ('ISERIES'$Upper(TcSrvType()))
	Local cDataBase :=""
	Local lRet      := .T.
#ENDIF

//-------------------------------------------------------
// Tratamento para executar somente se a versao base é 7
//-------------------------------------------------------
If _UPD811 .Or. _UPD101
	lContinua := .F.	
EndIf

If lContinua

	If ValType(lForaUpd) == "U"
		lForaUpd := .F.
	EndIf

	// Garantir que as tabelas CTK e CV3 estejam no mesmo modo de acesso, ou seja, as duas em modo COMPARTILHADO ou 
	// as duas em modo EXCLUSIVO. O default sera baseado na CTK.
	DbSelectArea("SX2")
	nRecSX2 := Recno()
	DbSetOrder(1)

	If DbSeek("CTK")
		cModoCTK := SX2->X2_MODO
		If DbSeek("CV3")
			If SX2->X2_MODO <> cModoCTK
				RecLock("SX2",.F.)
				SX2->X2_MODO := cModoCTK
				MsUnlock()

				// Atualizar o conteudo de CV3 em cArqTab que é utilizada em xFilial(), pois nesse momento cArqTab ja 
				// está com o MODO de CV3
				nPosCV3 := AT("CV3",cArqTab)
				If nPosCV3 > 0
					cArqTab := SubStr(cArqTab,1,nPosCV3-1) + "CV3" + Upper(cModoCTK) + SubStr(cArqTab,nPosCV3+4)
				EndIf
			EndIf
		EndIf
	EndIf

	DbGoTo(nRecSX2)

	dbSelectArea("CV3")
	cFilCV3 := xFilial("CV3")

	dbSelectArea("CTK")
	cFilCTK	:= xFilial("CTK")

	#IFDEF TOP
	
		cDataBase := IIf(lTop4AS400,"MSSQL#MSSQL7#ORACLE#DB2#SYBASE#INFORMIX#AS400#DB2/400","MSSQL#MSSQL7#ORACLE#DB2#SYBASE#INFORMIX")	
		If ( TcSrvType() != "AS/400" .or. lTop4AS400) .and. AllTrim(Upper(TcGetDB())) $ cDataBase
			cQuery := ProcCTK811()
		
			If TCSPExist( cProc+"_"+cEmpAnt )
				iRet := TcSqlExec("DROP PROCEDURE "+cProc+"_"+cEmpAnt)
				If iRet <> 0
					MsgAlert(STR0002+cProc+"_"+cEmpAnt)  //"Erro na exclusão da procedure: "
				EndIf
			EndIf
			iRet := TcSqlExec(cQuery)
			If iRet < 0
				MsgAlert(STR0003+cProc+"_"+cEmpAnt)  //"Erro na criação da procedure: "
				lRet := .F.
			else
				MsgRun(STR0001, STR0004,;     //"Processando ... Aguarde."
						{||  aResult := TCSPExec( xProcedures(cProc),xFilial("CTK"),xFilial("CV3")) } )     	////Convertendo registros de rastreamento do CTK para o CV3
				if Empty(aResult) .or. aResult[1] = "0"
					MsgAlert( STR0005 )//'Erro na chamada do processo'
					lRet := .F.
				Endif
				iRet := TcSqlExec("DROP PROCEDURE "+cProc+"_"+cEmpAnt)
				If iRet <> 0
					MsgAlert(STR0002+cProc+"_"+cEmpAnt)  //"Erro na exclusão da procedure: "
				EndIf
			EndIf
		Endif
		If lRet
			RestArea(aSaveArea)
			Return
		Else

			cUpdCV3	:= "cUpdCV3"
		
			cQuery := "SELECT "
			cQuery += "CTK_FILIAL, CTK_DATA, CTK_SEQUEN, CTK_LP, CTK_LPSEQ, CTK_KEY, CTK_DEBITO, CTK_CREDIT, "
			cQuery += "CTK_VLR01, CTK_VLR02, CTK_VLR03, CTK_VLR04, CTK_VLR05, CTK_HIST, CTK_CCC, CTK_CCD, "
			cQuery += "CTK_ITEMC, CTK_ITEMD, CTK_CLVLDB, CTK_CLVLCR, CTK_MOEDLC, CTK_DC "
			cQuery += "FROM "+ RetSqlName("CTK") + " "
			cQuery += "WHERE CTK_FILIAL = '"+cFilCTK+"' AND "
			cQuery += "CTK_DC <> '4' AND "
			cQuery += "CTK_KEY <> ' ' AND "
			cQuery += "(CTK_VLR01 <>0 OR "
			cQuery += "CTK_VLR02 <>0 OR "
			cQuery += "CTK_VLR03 <>0 OR "
			cQuery += "CTK_VLR04 <>0 OR "
			cQuery += "CTK_VLR05 <> 0) AND "
			cQuery += "D_E_L_E_T_<>'*' "
			cQuery += "ORDER BY CTK_FILIAL, CTK_SEQUEN, CTK_LP"
			cQuery := ChangeQuery(cQuery)
		
			dbSelectArea("CTK")
			dbCloseArea()

			If ( Select ( "cUpdCV3" ) <> 0 )
				dbSelectArea ( "cUpdCV3" )
				dbCloseArea ()
			Endif
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cUpdCV3,.T.,.F.)
		
			aStru := CTK->(dbStruct())
			
			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C'
					TCSetField(cUpdCV3, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])				
				Endif
			Next ni
			
			cAlias	:= cUpdCV3
		EndIf
	#ELSE
		DbSelectArea("CTK")
		DbSetOrder(1)
		DbSeek(xFilial()) 
	#ENDIF

	If !lForaUpd
		UpdSet01(CTK->(LastRec()))
	EndIf

	Aadd(_aCampos,{"CTK_FILIAL"        	,"C",002,0})
	Aadd(_aCampos,{"CTK_DATA"        	,"D",008,0})
	Aadd(_aCampos,{"CTK_SEQUEN"        	,"C",010,0})
	Aadd(_aCampos,{"CTK_LP"	        	,"C",003,0})
	Aadd(_aCampos,{"CTK_LPSEQ"        	,"C",003,0})
	Aadd(_aCampos,{"CTK_KEY"        	,"C",200,0})
	Aadd(_aCampos,{"CTK_DEBITO"        	,"C",020,0})
	Aadd(_aCampos,{"CTK_CREDIT"        	,"C",020,0})
	Aadd(_aCampos,{"CTK_VLR01"        	,"N",017,2})
	Aadd(_aCampos,{"CTK_VLR02"        	,"N",017,2})
	Aadd(_aCampos,{"CTK_VLR03"        	,"N",017,2})
	Aadd(_aCampos,{"CTK_VLR04"        	,"N",017,2})
	Aadd(_aCampos,{"CTK_VLR05"        	,"N",017,2})
	Aadd(_aCampos,{"CTK_HIST"        	,"C",040,0})
	Aadd(_aCampos,{"CTK_CCC"        	,"C",009,0})
	Aadd(_aCampos,{"CTK_CCD"        	,"C",009,0})
	Aadd(_aCampos,{"CTK_ITEMC"        	,"C",009,0})
	Aadd(_aCampos,{"CTK_ITEMD"        	,"C",009,0})
	Aadd(_aCampos,{"CTK_CLVLDB"        	,"C",009,0})
	Aadd(_aCampos,{"CTK_CLVLCR"        	,"C",009,0})
	Aadd(_aCampos,{"CTK_MOEDLC"        	,"C",002,0})
	Aadd(_aCampos,{"CTK_DC"	        	,"C",001,0})

	cArqTmp := CriaTrab(_aCampos,.T.)
	dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )

	cChaveCTk := "CTK_FILIAL + DTOS(CTK_DATA) + CTK_SEQUEN"

	IndRegua ( "TRB",cArqTmp,cChaveCTk,,,"Selecionando Registros TRB... ")

	dbSelectArea(cAlias)
	cFilCTK	:= xFilial("CTK")

	cAlias2:="TRB"
	DbSelectArea("TRB")

	Do While (cAlias)->CTK_FILIAL = cFilCTK .And. (cAlias)->(!Eof())

		#IFNDEF TOP 
			If Empty((cAlias)->CTK_KEY)
				(cAlias)->(dbSkip())
				Loop
			EndIf
	
			If (cAlias)->CTK_DC 	== '4'
				(cAlias)->(dbSkip())
				Loop
			EndIf	
		
	 		If ( (cAlias)->CTK_VLR01 + (cAlias)->CTK_VLR02 + (cAlias)->CTK_VLR03 + (cAlias)->CTK_VLR04 + (cAlias)->CTK_VLR05 ) == 0		
				(cAlias)->(dbSkip())
				Loop
	 		EndIf 	
		#ENDIF

		If !lForaUpd
			UpdInc01(STR0001,.T.)//Convertendo registros de rastreamento do CTK para o CV3
		EndIf
	
		lAchou := .F.

		If !MsSeek(cFilCV3+(cAlias2)->(DTOS(CTK_DATA)+CTK_SEQUEN),.F.)
			lAchou := .F.
		Else
			If !MsSeek(cFilCV3+(cAlias)->(DTOS(CTK_DATA)+CTK_SEQUEN+CTK_LP+CTK_LPSEQ),.F.)
				If AllTrim(TRB->CTK_KEY) == AllTrim((cAlias)->CTK_KEY)
					lAchou := .T.
				EndIf
			EndIf
		EndIf

		If !lAchou
			RecLock("TRB",.T.)
			TRB->CTK_FILIAL		:=	cFilCV3
			TRB->CTK_DATA		:=	(cAlias)->CTK_DATA
			TRB->CTK_SEQUEN		:=	(cAlias)->CTK_SEQUEN
			TRB->CTK_LP			:= 	(cAlias)->CTK_LP
			TRB->CTK_LPSEQ		:=	(cAlias)->CTK_LPSEQ
			TRB->CTK_KEY		:=	(cAlias)->CTK_KEY	
			TRB->CTK_DEBITO		:=	(cAlias)->CTK_DEBITO
			TRB->CTK_CREDIT		:= 	(cAlias)->CTK_CREDIT
			TRB->CTK_VLR01		:=	(cAlias)->CTK_VLR01
			TRB->CTK_VLR02		:=	(cAlias)->CTK_VLR02
			TRB->CTK_VLR03		:=	(cAlias)->CTK_VLR03
			TRB->CTK_VLR04		:= 	(cAlias)->CTK_VLR04
			TRB->CTK_VLR05		:=	(cAlias)->CTK_VLR05
			TRB->CTK_HIST		:=	(cAlias)->CTK_HIST
			TRB->CTK_CCC		:=	(cAlias)->CTK_CCC
			TRB->CTK_CCD		:=	(cAlias)->CTK_CCD
			TRB->CTK_ITEMC		:= 	(cAlias)->CTK_ITEMC
			TRB->CTK_ITEMD		:=	(cAlias)->CTK_ITEMD
			TRB->CTK_CLVLDB		:=	(cAlias)->CTK_CLVLDB
			TRB->CTK_CLVLCR		:= 	(cAlias)->CTK_CLVLCR
			TRB->CTK_MOEDLC		:=	(cAlias)->CTK_MOEDLC
			TRB->CTK_DC			:=	(cAlias)->CTK_DC
			MsUnlock()                         
		EndIf
		(cAlias)->(dbskip())
	End

	If !lForaUpd
		UpdSet01(TRB->(LastRec()))
	EndIf

	DbSelectArea("TRB")
	TRB->(DBGoTop())

	Do While TRB->(!Eof())
		If !lForaUpd
			UpdInc01(STR0001,.T.)//Convertendo registros de rastreamento do CTK para o CV3
		EndIf
		RecLock("CV3",.T.)
		CV3->CV3_FILIAL		:=	cFilCV3
		CV3->CV3_DTSEQ		:=	TRB->CTK_DATA
		CV3->CV3_SEQUEN		:=	TRB->CTK_SEQUEN
		CV3->CV3_LP			:= 	TRB->CTK_LP
		CV3->CV3_LPSEQ		:=	TRB->CTK_LPSEQ
		CV3->CV3_KEY		:=	TRB->CTK_KEY	
		CV3->CV3_DEBITO		:=	TRB->CTK_DEBITO
		CV3->CV3_CREDIT		:= 	TRB->CTK_CREDIT
		CV3->CV3_VLR01		:=	TRB->CTK_VLR01
		CV3->CV3_VLR02		:=	TRB->CTK_VLR02
		CV3->CV3_VLR03		:=	TRB->CTK_VLR03
		CV3->CV3_VLR04		:= 	TRB->CTK_VLR04
		CV3->CV3_VLR05		:=	TRB->CTK_VLR05
		CV3->CV3_HIST		:=	TRB->CTK_HIST
		CV3->CV3_CCC		:=	TRB->CTK_CCC
		CV3->CV3_CCD		:=	TRB->CTK_CCD
		CV3->CV3_ITEMC		:= 	TRB->CTK_ITEMC
		CV3->CV3_ITEMD		:=	TRB->CTK_ITEMD
		CV3->CV3_CLVLDB		:=	TRB->CTK_CLVLDB
		CV3->CV3_CLVLCR		:= 	TRB->CTK_CLVLCR
		CV3->CV3_MOEDLC		:=	TRB->CTK_MOEDLC
		CV3->CV3_DC			:=	TRB->CTK_DC
		MsUnlock()                         
		TRB->(dbSkip())
	EndDo

	DbSelectarea("TRB")
	DbCloseArea()

	Ferase(cArqTmp+GetDbExtension())
	Ferase(cArqTmp+OrdBagExt())

EndIf

RestArea(aSaveArea)
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ProcCTK811³ Autor ³ Alice Yaeko Yamamoto  ³ Data ³ 14.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Atualizacao do CTK.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ProcCTK811                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ProcCTK811()
Local cQuery  := ""
Local nTam    := 0

cQuery := "Create Procedure CTK811_"+cEmpAnt+CRLF
cQuery += "("+CRLF
nTam := TamSX3("CTK_FILIAL")[1]
cQuery += "   @IN_FILIALCTK    Char( "+StrZero(nTam,2)+" ),"+CRLF
cQuery += "   @IN_FILIALCV3    Char( "+StrZero(nTam,2)+ " ),"+CRLF
cQuery += "   @OUT_RESULTADO   Char(01) Output"+CRLF
cQuery += ")"+CRLF

cQuery += "AS"+CRLF

cQuery += "Declare @iRecno           Integer "+CRLF
nTam := TamSX3("CTK_FILIAL")[1]
cQuery += "Declare @cCTK_FILIAL      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_SEQUEN")[1]
cQuery += "Declare @cCTK_SEQUEN      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_DC")[1]
cQuery += "Declare @cCTK_DC          Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_DEBITO")[1]
cQuery += "Declare @cCTK_DEBITO      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_CREDIT")[1]
cQuery += "Declare @cCTK_CREDIT      Char( "+StrZero(nTam,2)+" )"+CRLF
cQuery += "Declare @nCTK_VLR01       Float"+CRLF
cQuery += "Declare @nCTK_VLR02       Float"+CRLF
cQuery += "Declare @nCTK_VLR03       Float"+CRLF
cQuery += "Declare @nCTK_VLR04       Float"+CRLF
cQuery += "Declare @nCTK_VLR05       Float"+CRLF
nTam := TamSX3("CTK_MOEDAS")[1]
cQuery += "Declare @cCTK_MOEDAS      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_HIST")[1]
cQuery += "Declare @cCTK_HIST        Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_CCD")[1]
cQuery += "Declare @cCTK_CCD         Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_CCC")[1]
cQuery += "Declare @cCTK_CCC         Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_ITEMD")[1]
cQuery += "Declare @cCTK_ITEMD       Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_ITEMC")[1]
cQuery += "Declare @cCTK_ITEMC       Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_INTERC")[1]
cQuery += "Declare @cCTK_INTERC      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_LP")[1]
cQuery += "Declare @cCTK_LP          Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_LPSEQ")[1]
cQuery += "Declare @cCTK_LPSEQ       Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_CLVLDB")[1]
cQuery += "Declare @cCTK_CLVLDB      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_CLVLCR")[1]
cQuery += "Declare @cCTK_CLVLCR      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_ORIGEM")[1]
cQuery += "Declare @cCTK_ORIGEM      Char( "+StrZero(nTam,3)+" )"+CRLF
nTam := TamSX3("CTK_CONTAB")[1]
cQuery += "Declare @cCTK_CONTAB      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_KEY")[1]
cQuery += "Declare @cCTK_KEY         Char( "+StrZero(nTam,3)+" )"+CRLF
nTam := TamSX3("CTK_ATIVDE")[1]
cQuery += "Declare @cCTK_ATIVDE      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_ATIVCR")[1]
cQuery += "Declare @cCTK_ATIVCR      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_ROTINA")[1]
cQuery += "Declare @cCTK_ROTINA      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_TPSALD")[1]
cQuery += "Declare @cCTK_TPSALD      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_MOEDLC")[1]
cQuery += "Declare @cCTK_MOEDLC      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_SBLOTE")[1]
cQuery += "Declare @cCTK_SBLOTE      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_DATA")[1]
cQuery += "Declare @cCTK_DATA        Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_DTVENC")[1]
cQuery += "Declare @cCTK_DTVENC      Char( "+StrZero(nTam,2)+" )"+CRLF
nTam := TamSX3("CTK_LOTE")[1]
cQuery += "Declare @cCTK_LOTE        Char( "+StrZero(nTam,2)+" )"+CRLF
cQuery += "Declare @iNroRegs         integer"+CRLF
cQuery += "Declare @iNumber          integer"+CRLF
cQuery += "Declare @iTranCount       Integer"+CRLF
cQuery += "BEGIN"+CRLF
   
cQuery += "   select @OUT_RESULTADO = '0'"+CRLF
cQuery += "   select @iNroRegs  = 0"+CRLF
If( Trim(TcGetDb()) = 'INFORMIX')
	cQuery += "   select @iNumber = 1024"+CRLF
Else
	cQuery += "   select @iNumber = 4096"+CRLF
EndIf   
cQuery += "   declare CUR_CTK insensitive cursor for"+CRLF
cQuery += "    select CTK_FILIAL, CTK_SEQUEN, CTK_DC,     CTK_DEBITO, CTK_CREDIT, CTK_VLR01,  CTK_VLR02, CTK_VLR03,"+CRLF
cQuery += "           CTK_VLR04,  CTK_VLR05,  CTK_MOEDAS, CTK_HIST,   CTK_CCD,    CTK_CCC,    CTK_ITEMD, CTK_ITEMC,"+CRLF
cQuery += "           CTK_INTERC, CTK_LP,     CTK_LPSEQ,  CTK_CLVLDB, CTK_CLVLCR, CTK_ORIGEM, CTK_CONTAB,"+CRLF
cQuery += "           CTK_KEY,    CTK_ATIVDE, CTK_ATIVCR, CTK_ROTINA, CTK_TPSALD, CTK_MOEDLC, CTK_SBLOTE,"+CRLF
cQuery += "           CTK_DATA,   CTK_DTVENC, CTK_LOTE"+CRLF
cQuery += "   	from CTK"+cEmpAnt+"0"+CRLF
cQuery += "     where CTK_FILIAL  = @IN_FILIALCTK"+CRLF
cQuery += "       and CTK_DC     != '4'"+CRLF
cQuery += "       and CTK_KEY    != ' '"+CRLF
cQuery += "       and (    CTK_VLR01 != 0"+CRLF
cQuery += "             or CTK_VLR02 != 0"+CRLF
cQuery += "             or CTK_VLR03 != 0"+CRLF
cQuery += "             or CTK_VLR04 != 0"+CRLF
cQuery += "             or CTK_VLR05 != 0 )"+CRLF
cQuery += "       and D_E_L_E_T_ = ' '"+CRLF
cQuery += "	order by CTK_FILIAL, CTK_SEQUEN, CTK_LP"+CRLF
cQuery += "   for read only"+CRLF
   
cQuery += "   open CUR_CTK"+CRLF
   
cQuery += "   fetch CUR_CTK into @cCTK_FILIAL, @cCTK_SEQUEN, @cCTK_DC,     @cCTK_DEBITO, @cCTK_CREDIT, @nCTK_VLR01,"+CRLF
cQuery += "                      @nCTK_VLR02,  @nCTK_VLR03,  @nCTK_VLR04,  @nCTK_VLR05,  @cCTK_MOEDAS, @cCTK_HIST, "+CRLF
cQuery += "                      @cCTK_CCD,    @cCTK_CCC,    @cCTK_ITEMD,  @cCTK_ITEMC,  @cCTK_INTERC, @cCTK_LP,   "+CRLF
cQuery += "                      @cCTK_LPSEQ,  @cCTK_CLVLDB, @cCTK_CLVLCR, @cCTK_ORIGEM, @cCTK_CONTAB, @cCTK_KEY,  "+CRLF
cQuery += "                      @cCTK_ATIVDE, @cCTK_ATIVCR, @cCTK_ROTINA, @cCTK_TPSALD, @cCTK_MOEDLC, @cCTK_SBLOTE,"+CRLF
cQuery += "                      @cCTK_DATA,   @cCTK_DTVENC, @cCTK_LOTE"+CRLF
   
cQuery += "   while @@Fetch_status = 0 begin"+CRLF
cQuery += "      select @iNroRegs = @iNroRegs + 1"+CRLF
cQuery += "      select @iRecno = IsNull( max(R_E_C_N_O_), 0 )"+CRLF
cQuery += "        from CV3"+cEmpAnt+"0"+CRLF
cQuery += "      select @iRecno = @iRecno + 1"+CRLF
      
cQuery += "      If @iNroRegs = 1 begin"+CRLF
cQuery += "         Begin transaction"+CRLF
cQuery += "         select @iNroRegs  = @iNroRegs "+CRLF
cQuery += "      end"+CRLF
cQuery += "      INSERT INTO CV3"+cEmpAnt+"0"+" (CV3_FILIAL, CV3_DTSEQ, CV3_SEQUEN, CV3_LP,    CV3_LPSEQ,  CV3_KEY,    CV3_DEBITO, "+CRLF
cQuery += "                          CV3_CREDIT, CV3_VLR01, CV3_VLR02,  CV3_VLR03, CV3_VLR04,  CV3_VLR05,  CV3_HIST, "+CRLF
cQuery += "                          CV3_CCC,    CV3_CCD,   CV3_ITEMC,  CV3_ITEMD, CV3_CLVLDB, CV3_CLVLCR, CV3_MOEDLC, "+CRLF
cQuery += "                          CV3_DC,     R_E_C_N_O_)"+CRLF
cQuery += "               VALUES    (@IN_FILIALCV3, @cCTK_DATA,  @cCTK_SEQUEN, @cCTK_LP,    @cCTK_LPSEQ,  @cCTK_KEY	,   @cCTK_DEBITO,"+CRLF
cQuery += "                          @cCTK_CREDIT,  @nCTK_VLR01, @nCTK_VLR02,  @nCTK_VLR03, @nCTK_VLR04,  @nCTK_VLR05,  @cCTK_HIST,"+CRLF
cQuery += "                          @cCTK_CCC,     @cCTK_CCD,   @cCTK_ITEMC,  @cCTK_ITEMD, @cCTK_CLVLDB, @cCTK_CLVLCR, @cCTK_MOEDLC,"+CRLF
cQuery += "                          @cCTK_DC,      @iRecno)"+CRLF
      
cQuery += "      If @iNroRegs >= @iNumber begin"+CRLF
cQuery += "         commit Tran"+CRLF
cQuery += "         Select @iNroRegs = 0"+CRLF
cQuery += "      End"+CRLF
If Trim(TcGetDb()) = 'DB2'
	cQuery += "      SELECT @fim_CUR = 0"+CRLF
EndIf
cQuery += "      fetch CUR_CTK into @cCTK_FILIAL, @cCTK_SEQUEN, @cCTK_DC,     @cCTK_DEBITO, @cCTK_CREDIT, @nCTK_VLR01, "+CRLF
cQuery += "                         @nCTK_VLR02,  @nCTK_VLR03,  @nCTK_VLR04,  @nCTK_VLR05,  @cCTK_MOEDAS, @cCTK_HIST, "+CRLF
cQuery += "                         @cCTK_CCD,    @cCTK_CCC,    @cCTK_ITEMD,  @cCTK_ITEMC,  @cCTK_INTERC, @cCTK_LP,   "+CRLF
cQuery += "                         @cCTK_LPSEQ,  @cCTK_CLVLDB, @cCTK_CLVLCR, @cCTK_ORIGEM, @cCTK_CONTAB, @cCTK_KEY, "+CRLF
cQuery += "                         @cCTK_ATIVDE, @cCTK_ATIVCR, @cCTK_ROTINA, @cCTK_TPSALD, @cCTK_MOEDLC, @cCTK_SBLOTE,"+CRLF
cQuery += "                         @cCTK_DATA,   @cCTK_DTVENC, @cCTK_LOTE"+CRLF
cQuery += "   end"+CRLF
cQuery += "   close CUR_CTK"+CRLF
cQuery += "   deallocate CUR_CTK"+CRLF
   
cQuery += "   if @iNroRegs  > 0 begin "+CRLF
cQuery += "      Commit Transaction  "+CRLF
cQuery += "      select @iTranCount = 0"+CRLF
cQuery += "   end"+CRLF
   
cQuery += "   select @OUT_RESULTADO = '1'"+CRLF
   
cQuery += "end"+CRLF

cQuery := MsParse(cQuery, IIf( Trim( Upper( TcSrvType( ))) ="ISERIES", "DB2", Alltrim( TcGetDB( ))))
cQuery := CtbAjustaP(.F., cQuery, 0)

Return(cQuery)