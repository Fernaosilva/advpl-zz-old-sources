#Include "Ctba998.Ch"
#Include "PROTHEUS.Ch"
#Define CRLF CHR(13)+CHR(10)

// 17/08/2009 -- Filial com mais de 2 caracteres

// TRADUÇÃO RELEASE P10 1.2 - 21/07/08
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Ctba998  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 09.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Integracao SIGACTB x LALUR                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctba998(void)                                              ³±±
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
Function Ctba998()
Local aSays		:={}
Local aButtons	:={}
Local nOpca 	:= 0

Private cCadastro := STR0010 //"Integração com LALUR"

If CT1->(FieldPos("CT1_LALUR")) == 0
   	Help(" ",1,"CT1_LALUR")
	Return
Endif

If CT1->(FieldPos("CT1_LALHIR")) == 0
   	MsgInfo(STR0023+CRLF+STR0024,STR0025) //"Embora o funcionamento seja normal, sem a classificação, todas as "#"contas terao historico detalhado (arquivo de historicos do LALUR)."#"Campo CT1_LALHIR nao esta criado."
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros             ³
//³ mv_par01 // Processamento ? Mensal / Trimestral  ³
//³ mv_par02 // Data de Referencia                   ³
//³ mv_par03 // Moeda ? CTO                          ³
//³ mv_par04 // Tipo Lucro ? Real / Estimado         ³
//³ mv_par05 // Arq. Gerado                          ³
//³ mv_par06 // Aglutina contas Lalur                ³
//³ mv_par07 // Gera Plano de Contas ?               ³
//³ mv_par08 // Nome Arquivo Plano de Contas         ³
//³ mv_par09 // Gera Saldo / Movimento ?             ³ 
//³ mv_par10 // Arquivo Historico (Lucro Real)       ³ 
//³ mv_par11 // Historico com Data/Valor ?           ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CT998x5LL()									/// Cria a tabela LL no SX5 caso não exista

pergunte("CTB998",.F.)

AADD(aSays,STR0011 ) //"Este programa gerará o arquivo para integracao com"
AADD(aSays,STR0012 ) //"o sistema LALUR da empresa LALUR Informática      "

AADD(aButtons, { 5,.T.,{|| Pergunte("CTB998",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa({|lEnd| Ctb998Proc()})
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Ctb998Proc³ Autor ³ Claudio D. de Souza   ³ Data ³ 09.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Integracao SIGACTB x LALUR                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb998Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA998                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctb998Proc()
Local cArquivo
Local nHdl
Local cFiltro := ""
Local cAliasTmp
Local cIndTmp
Local nIndex
Local aSaldo
Local nTri
Local cOrder

#IFDEF TOP
	Local aStru
	Local nX
#ENDIF	
Local nArqs 		:= 1
Local cArq2 		:= ""
Local nArq2Ger 		:= 1
Local cCTLALU		:= ""
Local cLALUR		:= ""
Local cNORMAL		:= ""
Local nPosSld 		:= 0
Local aSldAnt		:= {}
Local aSaldoAnt 	:= {}
Local dDataAnt		:= mv_par02
Local nSaldo
Local lTEMCTLALU := .F.
Local lTEMTPLALU := .F.
Local lTEMLALHIR := .F.
Local lGerHist	 := .F.
Local lGerHDt	 := .T.
Local lGerHVlr	 := .T.
Local nHdlHist	 := -1
Local cPeriod	 := ""
Local nTxt		 := 0
If Empty(mv_par01)
	mv_par02 := dDataBase
	dDataAnt := dDataBase
Endif

If mv_par01 == 1
	dDataAnt := FirstDay(mv_par02)-1
Else
	nMesAnt := Month(mv_par02)-2
	nAnoAnt := Year(mv_par02)
	If nMesAnt <= 0
		nMesAnt := 12 - nMesAnt
		nAnoAnt--
	Endif
		
	//dDataAnt := CTOD( "01/"+STRZERO(nMesAnt,2)+"/"+ALLTRIM(STR(nAnoAnt)) ) - 1
	dDataAnt := STOD( ALLTRIM(STR(nAnoAnt))+STRZERO(nMesAnt,2)+"01" ) - 1
Endif

If substr(mv_par11,1,1) == "2"
	lGerHDt	 := .F.
EndIf
If substr(mv_par11,2,1) == "2"
	lGerHVlr	 := .F.
EndIf
DbSelectArea("CT7")
DbSetOrder(2) // Filial+Conta+...
DbSelectArea("CT1")
lTEMCTLALU := CT1->(FieldPos("CT1_CTLALU")) > 0
lTEMTPLALU := CT1->(FieldPos("CT1_TPLALU")) > 0
lTEMLALHIR := CT1->(FieldPos("CT1_LALHIR")) > 0

cFiltro += "CT1_FILIAL='"+xFilial("CT1")+"'"
cFiltro += " .And. !(CT1_LALUR$'0 ')"
cFiltro += " .And. CT1_CLASSE='2'"
dbSelectArea("CT1")
dbSetOrder(1)
cIndTmp := CriaTrab(,.F.)
cOrder  := If( mv_par06 == 1 .And. lTEMCTLALU , "CT1_FILIAL+CT1_CTLALU+CT1_CONTA", IndexKey()) // Aglutina contas Lalur
IndRegua("CT1",cIndTmp,cOrder,,cFiltro)
nIndex := RetIndex("CT1")
#IFNDEF TOP
	dbSetIndex(cIndTmp+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)
dbGotop()
cAliasTmp := "CT1"


cArquivo    := cGetFile(If(mv_par04==1,"Lalur | ",STR0031+" | ")+mv_par05, STR0032)//"Estimado"#"Informe o diretorio/pasta para gerar o arquivo de Movimentos do Lalur"

For nTxt:= Len(cArquivo) to 0 step -1
	cChar := Substr(cArquivo,nTxt,1)
	If cChar $ "/\"
		Exit
	Endif
Next

cPath1		:= Left(cArquivo,nTxt)

lOutroDir := .T.
If mv_par07 == 1 .or. !Empty(mv_par10)
	If MsgYesNo(STR0026)//"Utilizar mesmo diretorio/pasta para os demais arquivos ?"
		lOutroDir := .F.
	EndIf
EndIf

If mv_par07 == 1
	nArqs := 2
	If lOutroDir
		cArq2 := cGetFile(STR0027+" | " + mv_par08, STR0028)//"Contas"#"Informe o arquivo para o Plano de Contas"
	Else
		cArq2 := cPath1 + mv_par08
	EndIf
Endif

If !Empty(mv_par10)
	If lOutroDir
		cArq3 := cGetFile(STR0029+" | " + mv_par10, STR0030)//"Historicos"#"Informe o arquivo para Historicos"
	Else
		cArq3 := cPath1 + mv_par10
	EndIf

	nHdlHist := Ct998CFile(cArq3)
	If nHdlHist < 0
		lGerHist := .F.
	Else
		lGerHist := .T.
	EndIf
EndIf

For nArq2Ger := 1 to nArqs
	ProcRegua(LastRec())
	If nArq2Ger == 2				/// SE FOR O ARQUIVO DO PLANO DE CONTAS
		cArquivo := cArq2
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Verifica se o arquivo j  existe e pergunta se   ³
	//³	quer sobrepor. 										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdl := Ct998CFile(cArquivo)
	
	If nHdl > 0
		// Comeca gravacao...
			DbSelectArea(cAliasTmp)
			dbGoTop()
			Do While !Eof()
				IncProc()
				If nArq2Ger == 1
					aSaldo  := SaldoCT7((cAliasTmp)->CT1_CONTA,mv_par02,mv_par03,"1")
					cLALUR	:= (cAliasTmp)->CT1_LALUR
					If mv_par09 == 1				/// CALCULA PELO MOVIMENTO DO PERIODO
						aSldAnt := SaldoCT7((cAliasTmp)->CT1_CONTA,dDataAnt,mv_par03,"1")
						// Aglutina as contas do Lalur
						If mv_par06 == 1 .And. lTEMCTLALU .And. !Empty((cAliasTmp)->CT1_CTLALU)
							cCTLALU := ALLTRIM((cAliasTMP)->CT1_CTLALU)
							Aglutina(@aSaldo,(cAliasTmp)->CT1_CTLALU,cAliasTmp,mv_par02,@aSldAnt,dDataAnt)
						Else
							cCTLALU := ALLTRIM((cAliasTMP)->CT1_CONTA)
						Endif
						nSaldo := aSaldo[1] - aSldAnt[1]
					Else							/// CALCULA PELO SALDO ACUMULADO
						// Aglutina as contas do Lalur
						If mv_par06 == 1 .And. lTEMCTLALU .And. !Empty((cAliasTmp)->CT1_CTLALU)
							cCTLALU := ALLTRIM((cAliasTMP)->CT1_CTLALU)
							Aglutina(@aSaldo,(cAliasTmp)->CT1_CTLALU,cAliasTmp,mv_par02,,)
						Else
							cCTLALU := ALLTRIM((cAliasTMP)->CT1_CONTA)
						Endif
						nSaldo := aSaldo[1]
					Endif
					DbSelectArea(cAliasTmp)
					cCampo := SM0->M0_CGC
					cCampo += "#"
					If mv_par01 == 1 // Mensal
					cPeriod := StrZero(Month(mv_par02),2)
					cCampo += cPeriod
					Else
						nTri := Month(mv_par02)/3 // Calcula o numero do trimestre
						nTri :=If(Month(mv_par02)%3==0,nTri,Int(nTri+1))
					cPeriod := Str(nTri,2)
					cCampo += cPeriod
					Endif	
					cCampo += "#"
					cCampo += cCTLALU
					cCampo += "#"
					If mv_par04 == 1 // Lucro Real - LALUR
						Do Case
						Case cLALUR $ "12" // Adicao
							cCampo += Transform(Abs(nSaldo), "@E 999999999999999.99")
							//If cLALUR $ "2" // Adicao indedutivel
								// preencher o valor da exclusao com 0
								cCampo += "#"
								cCampo += "0,00"
							//Endif
						Case cLALUR $ "34" // Exclusao
							//If cLALUR $ "4" // Exclusao indedutivel
								// preencher o valor da adicao com 0
								cCampo += "0,00"
								cCampo += "#"
							//Endif
							cCampo += Transform(Abs(nSaldo), "@E 999999999999999.99")
						Case cLALUR == "5" // Lucro liquido antes da contribuicao social
							cCampo += Transform(nSaldo, "@E 999999999999999.99")
							cCampo += "#"
							cCampo += "0,00"
						EndCase
					Else // Lucro Estimado 
						cCampo += Transform(Abs(nSaldo), "@E 999999999999999.99")
						cCampo += "#"
						cCampo += "0,00"
					Endif	
				If lGerHist			// SE ESTA CONFIGURADO PARA GERAR OS HISTORICOS
					If lTEMLALHIR		// E O CAMPO DO HISTORICO REAL NO CT1 ESTA EM USO
						If (cAliasTmp)->CT1_LALHIR == "1"	// GERA HISTORICO APENAS CONTAS SELECIONADAS
							CT998GHist(nHdlHist,cPeriod,(cAliasTMP)->CT1_CONTA,If(mv_par09==1,dDataAnt+1,),mv_par02,mv_par03,cCTLALU,lGerHDt,lGerHVlr)
						EndIf															
					Else				// SE O CAMPO DO HISTORICO REAL NAO ESTIVER EM USO - GERA HISTORICO
						CT998GHist(nHdlHist,cPeriod,(cAliasTMP)->CT1_CONTA,If(mv_par09==1,dDataAnt+1,),mv_par02,mv_par03,cCTLALU,lGerHDt,lGerHVlr)
					EndIf
				EndIf
				ElseIf nArq2Ger == 2
					cCampo := SM0->M0_CGC
					cCampo += "#"
					cCampo += &(cAliasTmp+"->CT1_DESC"+mv_par03)
					cCampo += "#"
					If lTEMTPLALU
						cCampo += (cAliasTmp)->CT1_TPLALU
					Else
						cCampo += (cAliasTmp)->CT1_LALUR					
					Endif
					cCampo += "#"
					If mv_par06 == 1  .And. lTEMCTLALU .And. !Empty((cAliasTmp)->CT1_CTLALU)
						cCTLALU := ALLTRIM((cAliasTMP)->CT1_CTLALU)
					Else
						cCTLALU := ALLTRIM((cAliasTMP)->CT1_CONTA)
					Endif
					cCampo += cCTLALU
					cCampo += "#"

					aSaldo := SaldoCT7((cAliasTmp)->CT1_CONTA,dDataAnt,mv_par03,"1")
					// Aglutina as contas do Lalur
					cNORMAL	:= (cAliasTmp)->CT1_NORMAL
					If mv_par06 == 1 .And. lTEMCTLALU .And. !Empty((cAliasTmp)->CT1_CTLALU)
						Aglutina(@aSaldo,(cAliasTmp)->CT1_CTLALU,cAliasTmp,dDataAnt)
					Endif
					    
					cCampo += Transform(ABS(aSaldo[1]), "@E 999999999999999.99")
					cCampo += "#"
					If aSaldo[1] > 0						/// SE O VALOR FOR MAIOR QUE ZERO
						cCampo += "C"						/// O SALDO É CREDOR
					ElseIf aSaldo[1] < 0                    /// SE O VALOR FOR MENOR QUE ZERO
						cCampo += "D"						/// O SALDO É DEVEDOR
					Endif
				Endif		
				
				fWrite(nHdl,cCampo+CRLF)
				    
			(cAliasTMP)->(DbSkip())
			EndDo
			fClose(nHdl)
		Endif
Next
If nHdlHist > 0
	FClose(nHdlHist)
EndIf
#IFDEF TOP
	IF TcSrvType() != "AS/400"
		dbSelectArea(cAliasTmp)
		dbCloseArea()
		dbSelectArea("CT1")
	Else
#ENDIF
		dbSelectArea("CT1")
		DbClearFil()
		RetIndex("CT1")
		FErase(cIndTmp+OrdBagExt())
#IFDEF TOP
	Endif
#ENDIF

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Aglutina  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 04.11.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Aglutina saldos das conta do Lalur                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aglutina(aSaldo,cCtaLalur,cAliasTmp)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum, atualiza a variavel aSaldo como referencia         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA998                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Aglutina(aSaldo,cCtaLalur,cAliasTmp,dDataSld,aSldAnt,dDtSldAnt)

Local lSldAnt := (ValType(dDtSldAnt) == "D" .and. !Empty(dDtSldAnt))
DEFAULT dDataSld := mv_par02
          
DbSkip() // Posiciona na proxima conta e soma os saldos de mesma conta de Lalur
While (cAliasTmp)->CT1_CTLALU	== cCtaLalur .And.;
		(cAliasTmp)->CT1_CONTA	!= cCtaLalur .And.;
		(cAliasTmp)->(!Eof())
		aSaldo[1] += SaldoCT7((cAliasTmp)->CT1_CONTA,dDataSld,mv_par03)[1]
		If lSldAnt
			aSldAnt[1] += SaldoCT7((cAliasTmp)->CT1_CONTA,dDtSldAnt,mv_par03)[1]
		Endif
	DbSkip()
EndDo
DbSkip(-1) // Volta para ultima conta para grava-la
   
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CT998x5LL ºAutor  ³Marcos S. Lobo      º Data ³  04/15/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a tabela SX5 (LL) para a classficação de contas LALUR  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP - SIGACTB                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT998x5LL()

Local cTABSX5 	:= "LL"                            
Local cFilSX5 	:= "  "
Local aSX5Itens := {}
Local nItem		:= 1

dbSelectArea("SX5")
cFilSX5 := xFilial("SX5")
dbSetOrder(1)
If !MsSeek(cFilSX5+"00"+cTABSX5,.F.)
	RecLock("SX5",.T.)
	Field->X5_FILIAL  := cFilSX5
	Field->X5_TABELA  := "00"
	Field->X5_CHAVE   := cTABSX5
	Field->X5_DESCRI  := "CLASSIFICACAO DE CONTA NO LALUR"
	SX5->(MsUnlock())
	
	aAdd(aSX5Itens,{"1" ,"Adicao da Contribuicao Social"})
	aAdd(aSX5Itens,{"2" ,"Adicao do Lucro Real"})
	aAdd(aSX5Itens,{"3" ,"Adicao da C.Social e do Lucro Real"})
	aAdd(aSX5Itens,{"4" ,"Exclusao da Contribuicao Social"})
	aAdd(aSX5Itens,{"5" ,"Exclusao do Lucro Real"})
	aAdd(aSX5Itens,{"6" ,"Exclusao da C.Social e do Lucro Real"})
	aAdd(aSX5Itens,{"7" ,"Adicao e Exclusao da C. Social"})
	aAdd(aSX5Itens,{"8" ,"Adicao e Exclusao do Lucro Real"})
	aAdd(aSX5Itens,{"9" ,"Adicao e Exclusao da C.Social e do L.Real"})
	aAdd(aSX5Itens,{"10","Receita para o Lucro da Exploracao"})
	aAdd(aSX5Itens,{"11","Adicao do Lucro da Exploracao"})
	aAdd(aSX5Itens,{"12","Exclusao do Lucro da Exploracao"})
	aAdd(aSX5Itens,{"13","Prejuizo Fiscal"})
	
	For nItem := 1 to Len(aSX5Itens)
		If !MsSeek(cFilSX5+cTABSX5+aSX5Itens[nItem,1],.F.)
			RecLock("SX5",.T.)
			Field->X5_FILIAL  := cFilSX5
			Field->X5_TABELA  := cTABSX5
			Field->X5_CHAVE   := aSX5Itens[nItem,1]
			Field->X5_DESCRI  := aSX5Itens[nItem,2]
			Field->X5_DESCSPA := aSX5Itens[nItem,2]
			Field->X5_DESCENG := aSX5Itens[nItem,2]
			SX5->(MsUnlock())
		EndIF
	Next
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA998   ºAutor  ³Microsiga           º Data ³  12/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ct998CFile(cArquivo)

Local nHdl := -1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Verifica se o arquivo j  existe e pergunta se   ³
//³	quer sobrepor. 										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cArquivo ) .and. Left( Alltrim( cArquivo ) ,1) # "*"

	cArquivo := Alltrim( cArquivo )
	
	If Right( cArquivo,4 ) # ".TXT"
		cArquivo += ".TXT"
	Endif

	IF File(cArquivo)
		IF !MsgYesNo( STR0013 + cArquivo + "?" , STR0014 ) //"Sobregravar "###"Arquivo já existe!"
			Return Nil
		Endif
	Endif
	
	nHdl:=fCreate(cArquivo)
	
	If nHdl == -1
		ApMsgAlert(STR0015 + Str(fError(),2)) //"Erro na criação do arquivo - ERRO DOS Nº "
	EndIf
	
EndIf

Return nHdl


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA998   ºAutor  ³Microsiga           º Data ³  12/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CT998GHist(nHdlHist,cPeriod,cCodConta,dDataIni,dDataFim,cMoeda,cCTLALU,lGerHDt,lGerHVlr)

Local aAreaOri  := GetArea()
Local cFilCt2	:= ""
Local cLineTXT	:= ""
Local aAreaCT1  := {}

DEFAULT dDataIni := CTOD("  /  /  ")
DEFAULT lGerHDt	 := .T.
DEFAULT lGerHVlr := .T.

/// GERA OS DÉBITOS
dbSelectArea("CT2")
cFilCT2 := xFilial("CT2")
dbSetOrder(2)	/// Localiza debitos da conta no periodo
If !Empty(dDataIni)
	dbSeek(cFilCt2+cCodConta+DTOS(dDataIni),.T.)
Else
	dbSeek(cFilCt2+cCodConta,.T.)
EndIf

While CT2->(!Eof()) .and. CT2->CT2_FILIAL == cFilCT2 .and. CT2->CT2_DEBITO == cCodConta  ;
	.and. CT2->CT2_DATA <= dDataFim
	
	If CT2->CT2_MOEDLC == cMoeda
	
		cLineTXT := ""
		cLineTXT += SM0->M0_CGC+"#"

		cLineTXT += cCTLALU+"#"

		cLineTXT += cPeriod+"#"
		
		If CT1->CT1_LALUR $ "125"	/// LANÇAMENTOS NA COLUNA DE ADICAO
			If CT1->CT1_NORMAL == "1"	/// Conta DEVEDORA, DEBITO = "SOMA"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR, "@E 999999999999999.99")+"#"
				Else
					cLineTXT += "0,00"+"#"
				EndIf
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
			Else						/// Conta CREDORA, DEBITO = "SUBTRACAO"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR*-1, "@E 999999999999999.99")+"#"	// SINAL NEGATIVO
				Else
					cLineTXT += "0,00"+"#"
				EndIf
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
			EndIf
		Else						/// LANÇAMENTOS NA COLUNA DE EXCLUSAO
			If CT1->CT1_NORMAL == "1"	/// Conta DEVEDORA, DEBITO = "SOMA"
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR, "@E 999999999999999.99")+"#"
				Else
					cLineTXT += "0,00"+"#"
				EndIf
			Else						/// Conta CREDORA, DEBITO = "SUBTRACAO"
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR*-1, "@E 999999999999999.99")+"#"	// SINAL NEGATIVO
				Else
					cLineTXT += "0,00"+"#"
				EndIf
			EndIf		
		EndIf
	
		cLineTXT += "S"+"#" //cParteA+"#"		///ParteA "S" ou "N" indica se o histórico vai ser impresso na Parte A do Livro Lalur caracter 1 
		cLineTXT += ""//cParteB			///ParteB "S" ou "N" indica se o histórico vai ser impresso na Parte B do Livro Lalur caracter 1 	
	
		fWrite(nHdlHist,cLineTXT+CRLF)
	
	EndIf

	CT2->(dbSkip())
EndDo

/// GERA OS CREDITOS
dbSelectArea("CT2")
dbSetOrder(3) /// Localiza creditos da conta no periodo
If !Empty(dDataIni)
	dbSeek(cFilCt2+cCodConta+DTOS(dDataIni),.T.)
Else
	dbSeek(cFilCt2+cCodConta,.T.)
EndIf

While CT2->(!Eof()) .and. CT2->CT2_FILIAL == cFilCT2 .and. CT2->CT2_CREDIT == cCodConta  ;
	.and. CT2->CT2_DATA <= dDataFim
	
	If CT2->CT2_MOEDLC == cMoeda
	
		cLineTXT := ""
		cLineTXT += SM0->M0_CGC+"#"

		cLineTXT += cCTLALU+"#"

		cLineTXT += cPeriod+"#"
		
		If CT1->CT1_LALUR $ "125"	/// LANÇAMENTOS NA COLUNA DE ADICAO
			If CT1->CT1_NORMAL == "2"	/// Conta CREDORA, CREDITO = "SOMA"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR, "@E 999999999999999.99")+"#"
				Else
					cLineTXT += "0,00"+"#"
				EndIf
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
			Else						/// Conta DEVEDORA, CREDITO = "SUBTRACAO"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR*-1, "@E 999999999999999.99")+"#"	// SINAL NEGATIVO
				Else
					cLineTXT += "0,00"+"#"
				EndIf
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
			EndIf
		Else						/// LANÇAMENTOS NA COLUNA DE EXCLUSAO
			If CT1->CT1_NORMAL == "2"	/// Conta CREDORA, CREDITO = "SOMA"
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR, "@E 999999999999999.99")+"#"
				Else
					cLineTXT += "0,00"+"#"
				EndIf
			Else						/// Conta DEVEDORA, CREDITO = "SUBTRACAO"
				cLineTXT += "#" ///formato dd/mm/aaaa
				cLineTXT += "#"
				cLineTXT += "0,00"+"#"
				If lGerHDt
					cLineTXT += DTOCY(CT2->CT2_DATA)+"#" ///formato dd/mm/aaaa
				Else
				 	cLineTXT += "0#" // data em branco
				EndIf
				cLineTXT += "Lote: "+CT2->(CT2_LOTE+"/"+CT2_SBLOTE+"/"+CT2_DOC)+" "+CT2->CT2_HIST+"#"
				If lGerHVlr
					cLineTXT += Transform(CT2->CT2_VALOR*-1, "@E 999999999999999.99")+"#"	// SINAL NEGATIVO
				Else
					cLineTXT += "0,00"+"#"
				EndIf
			EndIf		
		EndIf
	
		cLineTXT += "S"+"#" //cParteA+"#"		///ParteA "S" ou "N" indica se o histórico vai ser impresso na Parte A do Livro Lalur caracter 1 
		cLineTXT += ""//cParteB			///ParteB "S" ou "N" indica se o histórico vai ser impresso na Parte B do Livro Lalur caracter 1 	
	
		fWrite(nHdlHist,cLineTXT+CRLF)
	
	EndIf

	CT2->(dbSkip())
EndDo

IF Len(aAreaCT1) > 0
	RestArea(aAreaCT1)
EndIf

RestArea(aAreaOri)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA998   ºAutor  ³Microsiga           º Data ³  12/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DTOCY(dData,nTamAno)

Local 	cData := ""
DEFAULT nTamAno := 4

nDia := Day(dData)
nMes := Month(dData)
nAno := Year(dData)

cData := STRZERO(nDia,2)+"/"+STRZERO(nMes,2)+"/"+STRZERO(nAno,nTamAno)

Return cData
