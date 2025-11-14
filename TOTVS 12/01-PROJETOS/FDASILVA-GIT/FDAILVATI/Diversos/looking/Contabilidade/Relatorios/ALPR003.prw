#INCLUDE "FINR550.CH"                          
#INCLUDE "PROTHEUS.CH"

#TRANSLATE INSIDE(<cTp>)  ;
	=> If(mv_par11 != 1, .T.,<cTp> $ cTipos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALPR003  ³ Autor ³ Natanael Delatorre    ³ Data ³ 03/01/08 ³±±
±±³Programa  ³ ALPR003  ³ Alterado por Donizete/Marcondes        19/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Razonete de Cliente/Fornecedores que tenham saldo financei-³±±
±±             ro ou contábil diferentes de zero                          ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Personalizado para o cliente Looking                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALPR003()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cDesc1 := STR0001  //"Este relatorio ir  imprimir o razonete de Clientes ou"
LOCAL cDesc2 := STR0002  //"Fornecedores. Poder  ser emitida toda a movimenta‡„o "
LOCAL cDesc3 := STR0003  //"dos mesmos, ou somente os valores originais."
LOCAL wnrel
LOCAL cString:="SE1"
LOCAL Tamanho := "M"

PRIVATE titulo :=OemToAnsi(STR0004)  //"Razonete de Contas Correntes"
PRIVATE cabec1
PRIVATE cabec2
PRIVATE aReturn := { OemToAnsi(STR0005), 1, OemToAnsi(STR0006) , 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeprog:= "ALPR003"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   := "FIN550"
cTipos           := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSX1()

pergunte("FIN550",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01            // A partir de                          ³
//³ mv_par02            // Ate a data                           ³
//³ mv_par03            // Carteira (Receber ou Pagar)          ³
//³ mv_par04            // Do Codigo                            ³
//³ mv_par05            // Ate o Codigo                         ³
//³ mv_par06            // Imprime Valores Financeiros (Sim/Nao)³
//³ mv_par07            // Impime (Todos,Normais,Adiantamentos) ³
//³ mv_par08            // Do Prefixo                           ³
//³ mv_par09            // Ate o Prefixo                        ³
//³ mv_par10            // Lista Por 1 - Filial     2 -Empresa  ³
//³ mv_par11            // Seleciona Tipos                      ³
//³ mv_par12            // Natureza de  ?                       ³
//³ mv_par13            // Natureza ate ?                       ³
//³ mv_par14            // Anal¡tico/Sint‚tico                  ³
//³ mv_par15            // Filtra Prefixo para Saldo Anterior   ³
//³ mv_par16            // Folha De ?                           ³
//³ mv_par17            // Folha Ate ?                          ³
//³ mv_par18            // Filtra Contas Contabeis              ³
//³ mv_par19            // Conta Inicial                        ³
//³ mv_par20            // Conta Final                          ³
//³ mv_par21            // Impr. Saldo Contabil                 ³
//³ mv_par22            // Impr. Cli/Forn s/ Movim.?            ³
//³ mv_par23  			   // Linhas por Página ?                  ³
//| mv_par24            // Historico                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "ALPR003"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,Tamanho,"",.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| ALPR3a(@lEnd,wnRel,cString)},titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FA550Imp ³ Autor ³ Wagner Xavier         ³ Data ³ 25.02.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Razonete de Cliente/Fornecedores                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA550Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³          ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³          ³ cString - Mensagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ALPR3a(lEnd,wnRel,cString)

LOCAL CbCont,CbTxt
LOCAL tamanho:="M"
LOCAL nQuebra:=0,lImprAnt := .F.
LOCAL cNome,nTotDeb:=0,nTotCrd:=0,nSaldoAtu:=0,nTotDebG:=0,nTotCrdG:=0,nSalAtuG:=0,nSalAntG:=0
LOCAL dEmissao:=CTOD(""),dVencto:=CTOD("")
LOCAL nRec,nPrim,cPrefixo,cNumero,cParcela,cTipo,cNaturez,nValliq
LOCAL nAnterior:=0,cAnterior,cFornece,dDtDigit,cRecPag,cSeq
LOCAL cCodigo, cLoja
LOCAL lNoSkip := .T.
LOCAL lFlag := .F.
LOCAL nSaldoFinal:=0
LOCAL aCampos:={},aTam:={}
LOCAL aInd:={}
LOCAL cCondE1:=cCondE2:=cCondE5:=" "
LOCAL cIndE1 :=cIndE2 :=cIndE5 :=cIndA1 :=cIndA2 :=" "
LOCAL nRegAtu,lImprime
Local bBlockDC := {| nNum | if(int(nNum*100)=0," ",if(nNum>0,"C","D")) }
Local nX := 0
Local nTamSalto := 0
Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ; 
				 !Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
				 !Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
				 !Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )
#IFDEF TOP
	Local aStru 	:= {}
#ELSE
	Local nRec1
#ENDIF	
Local aSdoContabil
Local nTamNro	:= TamSx3("E1_NUM")[1]
Local nTamParc := TamSx3("E1_PARCELA")[1]
Local nTamTitulo := TamSx3("E1_PREFIXO")[1]+nTamNro+nTamParc
Local nI
Local aDados := Array(If(lPccBaixa,17,11))
Local aImp10925:= {}
Local aDadosAbat:= {}

//Looking
Local lALPImpr		:= .F.		// Flag que indica se imprime
Private cAlpTipos	:= ''		// Tipos de títulos personalizados
//Looking
                                                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salto da pagina -> mv_par20=Param.Relatorio / 1=Retrato / 2=Paisagem   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(mv_par23)
	nTamSalto := mv_par23	
ElseIf aReturn[4]==1   
	nTamSalto := 65
Else
	nTamSalto := 58
EndIf		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta vetor com os impostos que devem gerar movimentos de historico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aImp10925,{"SE2->E2_VRETPIS","Pis"})
aadd(aImp10925,{"SE2->E2_VRETCOF","Cofins"})
aadd(aImp10925,{"SE2->E2_VRETCSL","Csll"})

                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Referencia para imprimir descricao dos tipos de cliente A1_TIPO ³
//ÀÄLocalizacoesÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc != "BRA"
	SX3->(dbSetOrder(2))
	SX3->(dbSeek("A1_TIPO"))
	If SX3->(Found())
		cTipoCli := AllTrim(SX3->(X3CBox()) )
		cTipoCli := '{"'+StrTran(cTipoCli,';','","')+'"}'
		aTipoCli := &(cTipoCli)
	Else            
		cTipoCli := ""
		aTipoCli := {}
	EndIf
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se seleciona tipos                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par11 == 1
	//Looking
	// Criado rotina personalizada para escolha dos tipos já com a pré-escolha
	// pelo parâmetro MV_PAR25
	//finRTipos()
	cAlpTipos	:= AllTrim( GetMV("MV_ZZTIPO" + Str( MV_PAR25, 1)))
	u_AlpFinTp()
	//Looking
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ For‡a ser por filial quando exista somente 1 filial,indepen- ³
//³ dente da resposta                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mv_par10 := Iif(SM0->(Reccount())==1,1,mv_par10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := OemToAnsi(STR0007)+IIF(mv_par03==1,OemToAnsi(STR0008), OemToAnsi(STR0009))  //"RAZONETE DE CONTAS CORRENTES DE "###"CLIENTES"###"FORNECEDORES"
If mv_par14 == 1
	//cabec1 := OemToAnsi(STR0010)  //"DATA     HISTORICO             PRF NUMERO       PC  EMISSAO   VENCTO    BAIXA             DEBITO          CREDITO     SALDO ATUAL"
	cabec1 := "DATA       HISTORICO             PRF NUMERO        PC  DT.CONT.   VENCTO     BAIXA             DEBITO        CREDITO     SALDO ATUAL"
Else
	If mv_par03 == 1	// Sintetico a Receber
		cabec1 := OEMTOANSI(STR0044)  //"CLIENTE                                                           SALDO ANTERIOR              DEBITO        CREDITO    SALDO ATUAL"
	Else					// Sintetico a Pagar
		cabec1 := OEMTOANSI(STR0045)  //"FORNECEDOR                                                        SALDO ANTERIOR              DEBITO        CREDITO    SALDO ATUAL"	
	Endif
Endif
cabec2 :=""
m_pag := Iif(mv_par16==0,1,mv_par16)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de Trabalho                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("E1_CLIENTE")
AADD(aCampos,{"CODIGO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_LOJA")
AADD(aCampos,{"LOJA"   ,"C",aTam[1],aTam[2]})
//aTam:=TamSX3("E1_EMISSAO")
aTam:=TamSX3("E1_EMIS1")
AADD(aCampos,{"DATAEM"   ,"D",aTam[1],aTam[2]})
AADD(aCampos,{"NUMERO" ,"C",nTamTitulo,0})
aTam:=TamSX3("E1_TIPO")
AADD(aCampos,{"TIPO"   ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("E1_PORTADO")
AADD(aCampos,{"BANCO"  ,"C",aTam[1],aTam[2]})
//aTam:=TamSX3("E1_EMISSAO")
aTam:=TamSX3("E1_EMIS1")
AADD(aCampos,{"EMISSAO","D",aTam[1],aTam[2]})
AADD(aCampos,{"BAIXA"  ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("E1_VENCREA")
AADD(aCampos,{"VENCTO" ,"D",aTam[1],aTam[2]})
AADD(aCampos,{"VALOR"  ,"N",18,2})
AADD(aCampos,{"HISTOR" ,"C",40,0})
AADD(aCampos,{"DC"     ,"C", 1,0})
AADD(aCampos,{"MOEDA"  ,"N", TamSX3("E1_MOEDA")[1],0}) // Utilizada para saldo contabil
cNomeArq:=CriaTrab(aCampos)
dbUseArea( .T., __cRDDNTTS, cNomeArq, "cNomeArq", if(.F. .Or. .F., !.F., NIL), .F. )

IF mv_par03 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza e grava titulos a receber dentro dos parametros     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	dbSetOrder(2)
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			aStru:= SE1->(dbStruct())
			cCondE1:=".T."
			cQuery := "SELECT * FROM " + RetSqlName("SE1") + " WHERE"
			cIndE1	:=IndexKey()
			If mv_par10 = 1
				cQuery += " E1_FILIAL = '" + xFilial("SE1") + "' AND "
			else
				cQuery += " E1_FILIAL BETWEEN '  ' AND 'ZZ' AND"	  
				cIndE1 :=Right(cIndE1,Len(cIndE1)-10)
			endif
			cIndE1 := SqlOrder(cIndE1)
			
			dbSelectArea("SE1")
			dbCloseArea()
			dbSelectArea("SA1")
			
			cQuery += " E1_CLIENTE BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
			//cQuery += " AND E1_EMISSAO <= '" + DTOS(dDataBase) + "'"
			cQuery += " AND E1_EMIS1 <= '" + DTOS(dDataBase) + "'"
			//cQuery += " AND E1_EMISSAO <= '" + DTOS(mv_par02) + "'"
			cQuery += " AND E1_EMIS1 <= '" + DTOS(mv_par02) + "'"
			cQuery += " AND E1_TIPO NOT LIKE 'PR%'"
			If mv_par15 == 1
				cQuery += " AND E1_PREFIXO BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "'"
			Endif
			cQuery += " AND E1_NATUREZ BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
			If mv_par11 == 1
				cQuery += " AND E1_TIPO IN " + FORMATIN(cTipos,"/")
			Endif
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY " + cIndE1
			
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE1', .F., .T.)
			
			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C'
					TCSetField('SE1', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next
		else
	#ENDIF
		If mv_par10 = 1
			dbSeek(xFilial()+mv_par04,.T.)
			cCondE1:="xFilial()==SE1->E1_FILIAL .and. SE1->E1_CLIENTE >= mv_par04 .And. SE1->E1_CLIENTE <= mv_par05"
		Else
			cArqTrab :=CriaTrab(NIL,.F.)
			AADD(aInd,cArqTrab)
			cIndE1   :=IndexKey()
			cIndE1   :=Right(cIndE1,Len(cIndE1)-10)
			IndRegua("SE1",cArqTrab,cIndE1,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
			cCondE1:="SE1->E1_CLIENTE >= mv_par04 .And. SE1->E1_CLIENTE <= mv_par05"
			dbCommit()
			nIndex:=RetIndex("SE1")
			dbSelectArea("SE1")
			#IFNDEF TOP
				dbSetIndex(cArqTrab+OrdBagExt())
			#ENDIF
			dbSetOrder(nIndex+1)
			dbSeek(mv_par04,.T.)
		EndIf
	#IFDEF TOP
		EndIf
	#ENDIF
	
	While !SE1->(Eof()) .and. &(cCondE1)
		
		If SE1->E1_NATUREZ < mv_par12 .Or. SE1->E1_NATUREZ > mv_par13
			SE1->(dbSkip())
			Loop
		EndIf
		If mv_par18 == 1		// Seleciona clientes por conta contabil
			dbSelectArea("SA1")
			MsSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
			If SA1->A1_CONTA < mv_par19 .or. SA1->A1_CONTA > mv_par20
				dbSelectArea("SE1")
				dbSkip()
				Loop
			Endif
		Endif
		dbSelectArea("SE1")

		IF SE1->E1_TIPO $ MVPROVIS
			SE1->(dbSkip())
			Loop
		Endif
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 == 2 .and. E1_TIPO $ MVRECANT  // So'Normais
			dbSkip( )
			Loop
		Endif
		
		If mv_par07 == 3 .and. !E1_TIPO $ MVRECANT // So'Adiantamentos
			dbSkip( )
			Loop
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Le registros com data anterior a data inicial (para compor   ³
		//³ os saldos anteriores) ate a data final.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//If SE1->E1_EMISSAO > mv_par02
		If SE1->E1_EMIS1 > mv_par02
			SE1->(dbSkip( ) )
			Loop
		End
		
		IF ! Inside(SE1->E1_TIPO)
			dbSkip()
			Loop
		End
		
		//IF SE1->E1_EMISSAO >= mv_par01 .or. mv_par15 == 1
		IF SE1->E1_EMIS1 >= mv_par01 .or. mv_par15 == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica prefixo caso a movimenta‡„o n„o seja interpretada   ³
			//³ para calculo do saldo anterior ou quando solicitado.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SE1->E1_PREFIXO < mv_par08 .Or. SE1->E1_PREFIXO > mv_par09
				SE1->(dbSkip())
				Loop
			Endif
		Endif
		
		If SE1->E1_TIPO $ MVABATIM
			//AAdd( aDadosAbat, {SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_EMISSAO,SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA,;
			//						 SE1->E1_PORTADO,SE1->E1_EMISSAO,SE1->E1_VENCREA,SE1->E1_VLCRUZ,SE1->E1_BAIXA} )
			AAdd( aDadosAbat, {SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_EMIS1,SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA,;
									 SE1->E1_PORTADO,SE1->E1_EMIS1,SE1->E1_VENCREA,SE1->E1_VLCRUZ,SE1->E1_BAIXA} )

		EndIf			
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava debito no arquivo de trabalho                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("cNomeArq")
		Reclock("cNomeArq",.t.)
		Replace CODIGO  With SE1->E1_CLIENTE
		Replace LOJA    With SE1->E1_LOJA
		//Replace DATAEM  With SE1->E1_EMISSAO
		Replace DATAEM  With SE1->E1_EMIS1
		Replace NUMERO  With SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
		Replace TIPO    With SE1->E1_TIPO
		Replace BANCO   With SE1->E1_PORTADO
		//Replace EMISSAO With SE1->E1_EMISSAO
		Replace EMISSAO With SE1->E1_EMIS1
		Replace VENCTO  With SE1->E1_VENCREA
		Replace VALOR   With SE1->E1_VLCRUZ
		Replace MOEDA   With SE1->E1_MOEDA
		If cPaisLoc <> "BRA"
			If SE1->E1_TIPO $ MV_CRNEG
				cHistor := OemToAnsi(STR0030)  //"NOTA DE CREDITO No. "
			ElseIf SE1->E1_TIPO $ MV_CPNEG
				cHistor := OemToAnsi(STR0031)  //"NOTA DE DEBITO No. "
			ElseIf ALLTRIM(SE1->E1_TIPO) $ "NF|FT"
				cHistor := OemToAnsi(STR0032)  //"FACTURA No. "
			ElseIf SE1->E1_TIPO == "RA "
				cHistor := OemToAnsi(STR0033)  //"ANTICIPO"
			ElseIf SE1->E1_TIPO == "NCI"
				cHistor := OemToAnsi(STR0034)  //"NOTA DE CRED. INTERNA"
			ElseIf SE1->E1_TIPO == "NDI"
				cHistor := OemToAnsi(STR0035)  //"NOTA DE DEB. INTERNA"
			Else
			    cHistor := SE1->E1_HIST	
			EndIf
			Replace HISTOR  With cHistor
		ElseIf SE1->E1_FATURA=="NOTFAT".and. cPaisLoc == "BRA"
			Replace HISTOR  With IIF(Empty(SE1->E1_HIST),OemToAnsi(STR0029),SE1->E1_HIST)  //"Pela Emissao da Fatura"
		Else
			Replace HISTOR  With IIF(Empty(SE1->E1_HIST),OemToAnsi(STR0012),SE1->E1_HIST)  //"Pela Emissao do Titulo"
		Endif
		If SE1->E1_TIPO $ MVRECANT+"/"+MVABATIM+"/"+MV_CRNEG
			Replace DC   With "C"
		Else
			Replace DC   With "D"
		Endif
		MsUnlock()
	
		dbSelectArea("SE1")
		dbSkip()
	Enddo
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			DBSelectArea("SE1")
			DbCloseArea()
			ChkFile("SE1")
		Endif
	#ENDIF
Endif

IF mv_par03 == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza e grava titulos a pagar dentro dos parametros       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	dbSetOrder (6)
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			aStru:= SE2->(dbStruct())
			cCondE2:=".T."
			cQuery := "SELECT * FROM " + RetSqlName("SE2") + " WHERE"
			cIndE2	:=IndexKey()
			If mv_par10 = 1
				cQuery += " E2_FILIAL = '" + xFilial("SE2") + "' AND "
			else
				cQuery += " E2_FILIAL BETWEEN '  ' AND 'ZZ' AND"
				cIndE2 :=Right(cIndE2,Len(cIndE2)-10)
			endif
			cIndE2 := SqlOrder(cIndE2)
			
			dbSelectArea("SE2")
			dbCloseArea()
			dbSelectArea("SA1")
			cQuery += " E2_FORNECE BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
			cQuery += " AND E2_EMIS1 <= '" + DTOS(mv_par02)  + "'"
			cQuery += " AND E2_EMIS1 <= '" + DTOS(dDataBase) + "'"
			If mv_par15 == 1
				cQuery += " AND E2_PREFIXO BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "'"
			Endif
			cQuery += " AND E2_TIPO NOT LIKE '"+MVPROVIS+"'"
			cQuery += " AND E2_NATUREZ BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
			If mv_par11 == 1
				cQuery += " AND E2_TIPO IN " + FORMATIN(cTipos,"/")
			Endif
			cQuery += " AND D_E_L_E_T_ <> '*'"
			cQuery += " ORDER BY " + cIndE2
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE2', .F., .T.)
			
			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C'
					TCSetField('SE2', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next
		Else
	#ENDIF
		dbSetOrder (6)
		If mv_par10 = 1
			dbSeek(xFilial()+mv_par04,.T.)
			cCondE2:="SE2->E2_FILIAL==xFilial() .and. SE2->E2_FORNECE >= mv_par04 .And. SE2->E2_FORNECE <= mv_par05"
		Else
			cArqTrab :=CriaTrab(NIL,.F.)
			AADD(aInd,cArqTrab)
			cIndE2   :=IndexKey()
			cIndE2   :=Right(cIndE2,Len(cIndE2)-10)
			IndRegua("SE2",cArqTrab,cIndE2,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
			cCondE2:="SE2->E2_FORNECE >= mv_par04 .And. SE2->E2_FORNECE <= mv_par05"
			dbCommit()
			nIndex:=RetIndex("SE2")
			dbSelectArea("SE2")
			#IFNDEF TOP
				dbSetIndex(cArqTrab+OrdBagExt())
			#ENDIF
			dbSetOrder(nIndex+1)
			dbSeek(mv_par04,.T.)
		EndIf
		#IFDEF TOP
		EndIf
		#ENDIF
	
	While !SE2->(Eof()) .and. &(cCondE2)
		
		If ( SE2->E2_NATUREZ < mv_par12 .Or. SE2->E2_NATUREZ > mv_par13 )
			SE2->(dbSkip())
			Loop
		EndIf
		
		IF SE2->E2_TIPO $ MVPROVIS
			SE2->(dbSkip())
			Loop
		End
		If mv_par18 == 1		// Seleciona fornecedores por conta contabil
			dbSelectArea("SA2")
			MsSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA)
			If SA2->A2_CONTA < mv_par19 .or. SA2->A2_CONTA > mv_par20
				dbSelectArea("SE2")
				dbSkip()
				Loop
			Endif
		Endif
      dbSelectArea("SE2")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 == 2 .and. SE2->E2_TIPO $ MVPAGANT // So'Normais
			dbSkip()
			Loop
		Endif
		
		If mv_par07 == 3 .and. !SE2->E2_TIPO $ MVPAGANT //So'Adiantamentos
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Le registros com data anterior a data inicial (para compor   ³
		//³ os saldos anteriores) ate a data final.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE2->E2_EMIS1 > mv_par02
			SE2->(dbSkip())
			Loop
		End
		
		if ! Inside(SE2->E2_TIPO)
			dbSkip()
			Loop
		End
		
		IF SE2->E2_EMIS1 >= mv_par01 .or. mv_par15 == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica prefixo caso a movimenta‡„o n„o seja interpretada   ³
			//³ para calculo do saldo anterior ou quando solicitado.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SE2->E2_PREFIXO < mv_par08 .Or. SE2->E2_PREFIXO > mv_par09
				SE2->(dbSkip())
				Loop
			EndIf
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava debito no arquivo de trabalho                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock("cNomeArq",.t.)
		Replace CODIGO  With SE2->E2_FORNECE
		Replace LOJA    With SE2->E2_LOJA
		Replace DATAEM   With SE2->E2_EMIS1
		Replace NUMERO  With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
		Replace TIPO    With SE2->E2_TIPO
		Replace BANCO   With SE2->E2_PORTADO
		//Replace EMISSAO With SE2->E2_EMISSAO
		Replace EMISSAO With SE2->E2_EMIS1
		Replace VENCTO  With SE2->E2_VENCREA
		Replace VALOR   With SE2->E2_VLCRUZ
		Replace MOEDA   With SE2->E2_MOEDA
		If cPaisLoc <> "BRA"
			cHistor := ""
			If SE2->E2_TIPO == "NCP"
				cHistor := OemToAnsi(STR0030)  //"NOTA DE CREDITO No. "
			ElseIf SE2->E2_TIPO == "NDP"
				cHistor := OemToAnsi(STR0031)  //"NOTA DE DEBITO No. "
			ElseIf ALLTRIM(SE2->E2_TIPO) $ "NF|FT"
				cHistor := OemToAnsi(STR0032)  //"FACTURA No. "
			ElseIf SE2->E2_TIPO == "NCE"
				cHistor := OemToAnsi(STR0036)  //"NOTA DE CRED. EXTERNA"
			ElseIf SE2->E2_TIPO == "NDE"
				cHistor := OemToAnsi(STR0037)  //"NOTA DE DEB. EXTERNA"
			EndIf
			Replace HISTOR  With IIF(Empty(SE2->E2_HIST),cHistor,SE2->E2_HIST)
		ElseIf SE2->E2_FATURA=="NOTFAT" .and. cPaisLoc == 'BRA'
			Replace HISTOR  With IIF(Empty(SE2->E2_HIST),OemToAnsi(STR0029),SE2->E2_HIST)  //"Pela Emissao da Fatura"
		Else
			Replace HISTOR  With IIF(Empty(SE2->E2_HIST),OemToAnsi(STR0012),SE2->E2_HIST)  //"Pela Emissao do Titulo"
		Endif
		IF SE2->E2_TIPO$ MVPAGANT+"/"+MVABATIM+"/"+MV_CPNEG
			Replace DC     With "D"
		Else
			Replace DC     With "C"     //Abatimentos
		Endif
		MsUnlock()

		//Abatimentos que fizeram parte da fatura
		IF SE2->E2_TIPO $ MVABATIM .and. !Empty(SE2->E2_FATURA) .and. ;
				SE2->E2_FATURA != "NOTFAT" .and. SE2->E2_DTFATUR <= mv_par02

			Reclock("cNomeArq",.t.)
			Replace CODIGO  With SE2->E2_FORNECE
			Replace LOJA    With SE2->E2_LOJA
			Replace DATAEM  With SE2->E2_EMIS1
			Replace NUMERO  With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
			Replace TIPO    With SE2->E2_TIPO
			Replace BANCO   With SE2->E2_PORTADO
			//Replace EMISSAO With SE2->E2_EMISSAO
			Replace EMISSAO With SE2->E2_EMIS1
			Replace VENCTO  With SE2->E2_VENCREA
			Replace VALOR   With SE2->E2_VLCRUZ
			Replace BAIXA   With SE2->E2_DTFATUR
			Replace HISTOR  With OemToAnsi(STR0013)+SE2->E2_FATURA  //"BX EMIS FAT "
			Replace DC      With "C"     //Baixa de Abatimento por emissao de fatura
			MsUnlock()
                                                
		Endif	
		
		//Gera movimentos de histórico em casos de retenção de pis, cofins e csll
		If lPCCBaixa .And. SE2->E2_TIPO $ MVPAGANT  //Verifico se eh PA para exibir tx's na emissao
			For nX:= 1 To Len(aImp10925)
				If &(aImp10925[nX][1]) > 0
					Reclock("cNomeArq",.T.)
					Replace CODIGO 	With SE2->E2_FORNECE
					Replace LOJA		With SE2->E2_LOJA
					Replace DATAEM		With SE2->E2_EMIS1
					Replace NUMERO 	With SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
					//Replace EMISSAO	With SE2->E2_EMISSAO
					Replace EMISSAO	With SE2->E2_EMIS1
					Replace VALOR		With &(aImp10925[nX][1])
					Replace HISTOR 	With STR0047 + " - " + aImp10925[nX][2]  //Desc.Imposto
					Replace VENCTO		With SE2->E2_VENCREA
					Replace DC	  		With "D"
					MsUnlock()
				Endif
			Next
		Endif
			
		dbSelectArea("SE2")
		dbSkip()
	Enddo
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			DBSelectArea("SE2")
			DbCloseArea()
			ChkFile("SE2")
		Endif
	#ENDIF
Endif

//Ordeno Array de abatimentos de C.Receber
If Len(aDadosAbat) > 0
	aSort(aDadosAbat,,,{|x,y| x[1]+x[2]+x[4] > y[1]+y[2]+y[4]})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza na movimentacao bancaria, os titulos do periodo     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")               
ChkFile("SE5",.F.,"NEWSE5")
dbSelectArea("SE5")
dbSetOrder(7)
#IFDEF TOP
	If TcSrvType() != "AS/400"
		// Alterado por Alex Sandro Valario  em desenvolvimento 1Inicio
		aStru := SE5->(dbStruct())
		
		cCondE5:=".T."
		cQuery := "SELECT * FROM " + RetSqlName("SE5") + " WHERE"
		cIndE5	:=IndexKey()
		If mv_par10 = 1
			cQuery += " E5_FILIAL = '" + xFilial("SE5") + "' AND "
		else
			cQuery += " E5_FILIAL BETWEEN '  ' AND 'ZZ' AND"
			cIndE5 :=Right(cIndE5,Len(cIndE5)-10)
		endif
		cIndE5 := SqlOrder(cIndE5)
		
		dbSelectArea("SE5")
		dbCloseArea()
		dbSelectArea("SA1")
		
		cQuery += " E5_DTDIGIT <= '" + DTOS(mv_par02) + "'"
		cQuery += " AND E5_NUMERO <> '" +space(6)+"'"
		cQuery += " AND E5_SITUACA    <> 'C'"
		cQuery += " AND E5_SITUACA    <> 'X'"
		cQuery += " AND E5_DTDIGIT    <= '"+DTOS(dDataBase)+ "'"
		If mv_par15 == 1
			cQuery += " AND E5_PREFIXO BETWEEN '" + mv_par08 + "' AND '" + mv_par09 + "'"
		Endif
		cQuery += " AND E5_CLIFOR BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "'"
		cQuery += " AND E5_NATUREZ BETWEEN '" + mv_par12 + "' AND '" + mv_par13 + "'"
		If mv_par11 == 1
			cQuery += " AND E5_TIPO IN " + FORMATIN(cTipos,"/")
		Endif
		cQuery += " AND E5_TIPODOC IN ('VL','VM','BA','CP','LJ','V2','ES')" 
		cQuery += " AND D_E_L_E_T_ <> '*'"
		If mv_par03 == 1
			cQuery += " AND ((E5_RECPAG = 'R' AND E5_TIPODOC <> 'ES')"
			cQuery += " OR (E5_TIPODOC = 'ES' AND E5_RECPAG = 'P')"
			cQuery += " OR (E5_TIPO IN ('"+MV_CRNEG+"','"+MVRECANT+"')))"
		Endif
		If mv_par03 == 2
			cQuery += " AND ((E5_RECPAG = 'P' AND E5_TIPODOC <> 'ES')"
			cQuery += " OR  (E5_TIPODOC = 'ES' AND E5_RECPAG = 'R')"
			cQuery += " OR (E5_TIPO IN ('"+MV_CPNEG+"','"+MVPAGANT+"')))"
		Endif
		
		// Tratamento para restringir os registros da query do SE5 aos que possuam seus respectivos SE1 ou SE2
		If TcGetDb() $ "MSSQL/MSSQL7"
		
			cQuery += "AND EXISTS ("		
			
			cQuery += " SELECT SE1.E1_FILIAL, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO, SE1.E1_CLIENTE, SE1.E1_LOJA FROM "+RetSqlName("SE1")+" SE1, "+RetSqlName("SE5")+" SE5 WHERE "
			cQuery += " SE1.E1_FILIAL = SE5.E5_FILIAL AND "
			cQuery += " SE1.E1_PREFIXO = SE5.E5_PREFIXO AND "
			cQuery += " SE1.E1_NUM = SE5.E5_NUMERO AND "
			cQuery += " SE1.E1_PARCELA = SE5.E5_PARCELA AND "
			cQuery += " SE1.E1_TIPO	= SE5.E5_TIPO AND "
			cQuery += " SE1.E1_CLIENTE = SE5.E5_CLIFOR AND "
			cQuery += " SE1.E1_LOJA = SE5.E5_LOJA "
			cQuery += " UNION "
			cQuery += " SELECT SE2.E2_FILIAL, SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_TIPO, SE2.E2_FORNECE, SE2.E2_LOJA FROM "+RetSqlName("SE2")+" SE2, "+RetSqlName("SE5")+" SE5 WHERE "
			cQuery += " SE2.E2_FILIAL = SE5.E5_FILIAL AND "
			cQuery += " SE2.E2_PREFIXO = SE5.E5_PREFIXO AND "
			cQuery += " SE2.E2_NUM = SE5.E5_NUMERO AND "
			cQuery += " SE2.E2_PARCELA = SE5.E5_PARCELA AND "
			cQuery += " SE2.E2_TIPO	= SE5.E5_TIPO AND "
			cQuery += " SE2.E2_FORNECE = SE5.E5_CLIFOR AND "
			cQuery += " SE2.E2_LOJA	= SE5.E5_LOJA"
			
			cQuery += ") "
			
		Endif

		cQuery += " ORDER BY " + cIndE5
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'SE5', .F., .T.)
		
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				TCSetField('SE5', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
			Endif
		Next
	Else
#ENDIF
	If mv_par10 = 1
		dbSeek(xFilial(),.T.) // Com SoftSeek ON
		cCondE5:="xFilial('SE5') == SE5->E5_FILIAL"
	Else
		cArqTrab :=CriaTrab(NIL,.F.)
		AADD(aInd,cArqTrab)
		cIndE5   :=IndexKey()
		cIndE5   :=Right(cIndE5,Len(cIndE5)-10)
		IndRegua("SE5",cArqTrab,cIndE5,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
		cCondE5:=".T."
		dbCommit()
		nIndex:=RetIndex("SE5")
		dbSelectArea("SE5")
		#IFNDEF TOP
			dbSetIndex(cArqTrab+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
	EndIf
#IFDEF TOP
	EndIf
#ENDIF
If mv_par03 == 1 //Carteira a Receber
	dbSelectArea("SE1")
	dbSetOrder(1)
	cArqTrab :=CriaTrab(NIL,.F.)
	AADD(aInd,cArqTrab)
	cIndE1   :=IndexKey()
	cIndE1   :=Right(cIndE1,Len(cIndE1)-10)
	IndRegua("SE1",cArqTrab,cIndE1,,,OemToAnsi(STR0011)) //"Selecionando Registros..."
	dbCommit()
	nIndexSE1:=RetIndex("SE1")
	dbSelectArea("SE1")
	#IFNDEF TOP
		dbSetIndex(cArqTrab+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSE1+1)
	dbGoTop()
Endif

If mv_par03 == 2 //Carteira a Receber	
	dbSelectArea("SE2")
	dbSetOrder(1)
	cArqTrab :=CriaTrab(NIL,.F.)
	AADD(aInd,cArqTrab)
	cIndE2   :=IndexKey()
	cIndE2   :=Right(cIndE2,Len(cIndE2)-10)
	IndRegua("SE2",cArqTrab,cIndE2,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
	dbCommit()
	nIndexSE2:=RetIndex("SE2")
	dbSelectArea("SE2")
	#IFNDEF TOP
		dbSetIndex(cArqTrab+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndexSE2+1)
	dbGotop()
Endif	

dbSelectArea("SE5")

While !SE5->(Eof()) .and. &(cCondE5)

	#IFNDEF TOP
		
		// Tratamento das consistencias dos registros do SE5 quando o mesmo
		// não for tratado por Query
		
		If !ValidSE5()
			SE5->(dbSkip())
			Loop
		Endif
	
	#ELSE
		If TcSrvType() == "AS/400"
	
			If !ValidSE5()
				SE5->(dbSkip())
				Loop
			Endif
	
		Endif
	#ENDIF
	
	dbSelectArea("SE5")
	
	If SE5->E5_RECPAG == "R" .and. mv_par03 == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 == 2 .and. E5_TIPO $ MVRECANT   // So'Normais
			dbSkip()
			Loop
		Endif
		
		If mv_par07 == 3 .and. !E5_TIPO $ MVRECANT  // So'Adiantamentos
			dbSkip()
			Loop
		Endif
	ElseIf SE5->E5_RECPAG == "P" .and. mv_par03 == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica quais serao impressos                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 == 2 .and. E5_TIPO $ MVPAGANT  // So'Normais
			dbSkip( )
			Loop
		Endif
		
		If mv_par07 == 3 .and. !E5_TIPO $ MVPAGANT // So'Adiantamentos
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ignora PA's pagos com Junta de Cheque                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If E5_TIPO $ MVPAGANT .and. E5_TIPODOC == "BA" .And. !E5_MOTBX $ "CMP"
			DbSkip()
			Loop
		Endif
	Endif

	IF mv_par03 == 1 .and. SE5->E5_RECPAG != "R"
		If (!(SE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG ) .AND. SE5->E5_TIPODOC !="ES") .or. ; //Baixa de RA
			(SE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .AND. SE5->E5_TIPODOC =="ES") .or. ; //Estorno da Baixa de PA
			((SE5->E5_TIPO $ MVRECANT) .AND. MV_PAR07 == 2).or. ;
			(!(SE5->E5_TIPO $ MVRECANT) .AND. MV_PAR07 == 3)
			SE5->(dbSkip())
			Loop
		Endif
	EndIF
	IF mv_par03 == 2 .and. SE5->E5_RECPAG != "P"
		If (!( SE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG ) .AND. SE5->E5_TIPODOC !="ES") .or.;   //Baixa de PA
			(SE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG .AND. SE5->E5_TIPODOC =="ES") .or. ; //Estorno da Baixa de RA
			(( SE5->E5_TIPO $ MVPAGANT) .AND. mv_par07 == 2).or. ;
			(!(SE5->E5_TIPO $ MVPAGANT) .AND. mv_par07 == 3)
			SE5->(dbSkip())
			Loop
		Endif
	Endif

	If mv_par03 == 1        // Se for baixa de adiantamentos
		If SE5->E5_RECPAG == "R" .and. E5_TIPO $ MVPAGANT+"/"+MV_CPNEG .AND. SE5->E5_TIPODOC $ "VL/BA/DC/D2/MT/JR/J2/M2/CM/C2/CX"
			dbSkip()
			LOOP
		EndIf
	EndIf
	
	If mv_par03 == 2        // Se for baixa de adiantamentos
		If SE5->E5_RECPAG == "P" .and. E5_TIPO $ MVRECANT+"/"+MV_CRNEG .AND. SE5->E5_TIPODOC $ "VL/BA/DC/D2/MT/JR/J2/M2/CM/C2/CX"
			dbSkip()
			LOOP
		End
	End          

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿	
	//³ Não considera registro de estorno de compensação de cheques³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
	If SE5->E5_TIPODOC = "ES" .And. SE5->E5_RECPAG = "P"
		aAreaSE5 := SE5->(GetArea())	
		dbSelectArea("NEWSE5")
		dbSetOrder(2)
		If MsSeek(xFilial("SE5")+"CH"+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO))
			SE5->(dbSkip())
			Loop
		EndIf
		RestArea(aAreaSE5)
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza o cliente ou fornecedor                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCarteira := SE5->E5_RECPAG
	If SE5->E5_RECPAG == "R"
		If ((SE5->E5_TIPO$MVPAGANT+"/"+MV_CPNEG));
			.OR. ((!SE5->E5_TIPO$MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG) .And. SE5->E5_TIPODOC =="ES")
			cCarteira := "P"        //Baixa de adiantamento (inverte)
		Endif 
	Endif
	
	If SE5->E5_RECPAG == "P"
		If ((SE5->E5_TIPO$MVRECANT+"/"+MV_CRNEG));
			.OR. ((!SE5->E5_TIPO$MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG) .And. SE5->E5_TIPODOC =="ES")
			cCarteira := "R"        //Baixa de adiantamento (inverte)
		Endif 
	Endif

	IF cCarteira == "R"   
		dbSelectArea("SE1")
		If mv_par10 = 1
			dbSetOrder(1)
			dbSeek(xFilial()+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO)
		Else
			dbSetOrder(nIndexSE1+1)
			dbSeek(SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO)
		EndIf
		//Caso nÆo ache o registro no SE1, nÆo considero os movimentos
		If !Found()
			dbSelectArea("SE5")
			DbSkip()
			Loop
		Else
			If mv_par18 == 1		// Seleciona clientes por conta contabil
				dbSelectArea("SA1")
				MsSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
				If SA1->A1_CONTA < mv_par19 .or. SA1->A1_CONTA > mv_par20
					dbSelectArea("SE5")
					dbSkip()
					Loop
				Endif
			Endif	
		Endif				
	Else
		dbSelectArea("SE2")
		If mv_par10 = 1
			dbSetOrder(1)
			dbSeek(xFilial()+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA)
		Else
			dbSetOrder(nIndexSE2+1)
			dbSeek(SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA)
		Endif
		//Caso nÆo ache o registro no SE2, nÆo considero os movimentos
		If !Found()
			dbSelectArea("SE5")
			DbSkip()
			Loop
		Else
			If mv_par18 == 1		// Seleciona fornecedores por conta contabil
				dbSelectArea("SA2")
				MsSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA)
				If SA2->A2_CONTA < mv_par19 .or. SA2->A2_CONTA > mv_par20
					dbSelectArea("SE5")
					dbSkip()
					Loop
				Endif
			Endif	
		Endif
	Endif		
	dbSelectArea("SE5")
	IF cCarteira == "R"
		//dEmissao := SE1->E1_EMISSAO
		dEmissao := SE1->E1_EMIS1
		dVencto  := SE1->E1_VENCREA
	Else
		//dEmissao := SE2->E2_EMISSAO
		dEmissao := SE2->E2_EMIS1
		dVencto  := SE2->E2_VENCREA
	Endif  

	aDados[1] := E5_CLIFOR
	aDados[2] := E5_LOJA
	aDados[3] := E5_DTDIGIT
	aDados[4] := E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA
	aDados[5] := E5_BANCO
	aDados[6] := E5_DATA
	aDados[7] := E5_HISTOR
	aDados[8] := E5_RECPAG
	aDados[9] := E5_TIPO
	aDados[10]:= E5_TIPODOC
	aDados[11]:= E5_VALOR
	//
	If lPccBaixa
		aDados[12]:= E5_PRETPIS
		aDados[13]:= E5_PRETCOF
		aDados[14]:= E5_PRETCSL
		
		aDados[15]:= E5_VRETPIS
		aDados[16]:= E5_VRETCOF
		aDados[17]:= E5_VRETCSL
	Endif	

	nValliq := E5_VALOR
	If mv_par06 == 2  //  Nao Imprime valor Financeiro
		nValliq -=	(E5_VLJUROS + E5_VLMULTA + E5_VLCORRE - E5_VLDESCO)
	Endif
	If E5_TIPODOC == "VM" // Correcao Monetaria

		If E5_VALOR > 0
			cTipo  := "C"
		Else
			If E5_TIPO $ MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG
				cTipo  := "D"			
			Else
				cTipo  := "C"			
			Endif			
		Endif

		GravaTrab(cTipo,dEmissao,dVencto,nValliq,aDados,aDadosAbat,,.T.)  // Registro principal
	Else
		GravaTrab("B",dEmissao,dVencto,nValliq,aDados,aDadosAbat,.T.)  // Registro principal
	Endif
	If mv_par06 == 1  // Imprime valor financeiro
		For nX := 1 to 4
			DO CASE
				CASE nX == 1		
					cCampo := "E5_VLJUROS"
					cTipo  := "J"
					aDados[7] := STR0050 //"Juros s/ Baixa"
				CASE nX == 2		
					cCampo := "E5_VLMULTA"
					cTipo  := "M"
					aDados[7] := STR0051 //"Multa s/ Baixa"
				CASE nX == 3		
					cCampo := "E5_VLDESCO"
					cTipo  := "D"
					aDados[7] := STR0052 //"Desconto s/ Baixa"
				CASE nX == 4		
					cCampo := "E5_VLCORRE"
					If &(cCampo) > 0
						cTipo  := "C" //IIF(E5_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVRECANT+"/"+MV_CRNEG,"D","C")
					Else
						cTipo  := "D" //IIF(E5_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVRECANT+"/"+MV_CRNEG,"D","C")
					Endif
					aDados[7] := STR0053 //"C.Monetaria s/ Baixa"
			ENDCASE
			If &(cCampo) > 0 .or. (cCampo == "E5_VLCORRE" .and. &(cCampo) != 0)  //Correcao pode ter valor negativo
				GravaTrab(cTipo,dEmissao,dVencto,&(cCampo),aDados,aDadosAbat,,(cCampo == "E5_VLCORRE"))  // Registro principal	
			Endif
		Next				
	Endif
	dbSelectArea("SE5")
	dbSkip()
End
#IFDEF TOP
	If TcSrvType() != "AS/400"
		DBSelectArea("SE5")
		DbCloseArea()
		ChkFile("SE5")
	Endif
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia rotina de impressao                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cNomeArq")
IndRegua("cNomeArq",cNomeArq,"CODIGO+LOJA+Dtos(DATAEM)+Numero",,,OemToAnsi(STR0011))  //"Selecionando Registros..."
dbGoTop()
nTotDebG := 0
nTotCrdG := 0
nSalAtuG := 0

SetRegua(RecCount())

While !Eof()
	
	IF lEnd
		@Prow()+1,0 PSAY OemToAnsi(STR0014) //"***** Cancelado pelo Operador *****"
		Exit
	End
	
	cCodigo  := CODIGO
	cLoja    := LOJA
	nSaldoAtu:= 0
	nTotDeb     := 0
	nTotCrd  := 0
	
	If li>nTamSalto
		IF m_pag > mv_par17
			m_pag := 2
		Endif
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
		li := 8
	Endif

	nRegAtu := RecNo()
	lImprime := .F.
	
	While cNomeArq->CODIGO == cCodigo .And. cNomeArq->LOJA == cLoja .And. ! Eof()
		
		If DATAEM >= mv_par01     // Procura titulos no intervalo e
			lImprime := .T.     // se houver, dever  imprimir
			//Exit   && Retirado para Looking
		Endif

		//Looking
		If DC == "C"
			nSaldoAtu += ABS(cNomeArq->VALOR)
		Else
			nSaldoAtu -= ABS(cNomeArq->VALOR)
		EndIf
		//Looking

		dbSkip()

	Enddo

	//Looking
	If mv_par03==1
		dbSelectArea("SA1")
		If mv_par10 = 1
			dbSeek(xFilial()+cCodigo+cLoja)
		Else
			If cIndA1 == " "
				cArqTrab :=CriaTrab(NIL,.F.)
				AADD(aInd,cArqTrab)
				cIndA1   :=IndexKey()
				cIndA1   :=Right(cIndA1,Len(cIndA1)-10)
				IndRegua("SA1",cArqTrab,cIndA1,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
				dbCommit()
				nIndex:=RetIndex("SA1")
				dbSelectArea("SA1")
				#IFNDEF TOP
					dbSetIndex(cArqTrab+OrdBagExt())
				#ENDIF
				dbSetOrder(nIndex+1)
			EndIf
			dbSeek(cCodigo+cLoja)
		EndIf
		// Obtem o saldo da conta do fornecedor
		aSdoContabil := SdoContabil(SA1->A1_CONTA,MV_PAR02,"01","1")	
	Else
		dbSelectArea("SA2")
		If mv_par10 = 1
			dbSeek(xFilial()+cCodigo+cLoja)
		Else
			If cIndA2 == " "
				cArqTrab :=CriaTrab(NIL,.F.)
				AADD(aInd,cArqTrab)
				cIndA2   :=IndexKey()
				cIndA2   :=Right(cIndA2,Len(cIndA2)-10)
				IndRegua("SA2",cArqTrab,cIndA2,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
				dbCommit()
				nIndex:=RetIndex("SA2")
				dbSelectArea("SA2")
				#IFNDEF TOP
					dbSetIndex(cArqTrab+ordBagExt())
				#ENDIF
				dbSetOrder(nIndex+1)
			EndIf
			dbSeek(cCodigo+cLoja)
		EndIf
		// Obtem o saldo da conta do fornecedor
		aSdoContabil := SdoContabil(SA2->A2_CONTA,MV_PAR02,"01","1")
	EndIf

	dbSelectArea("cNomeArq")

	If nSaldoAtu = 0 .And. aSdoContabil[1] = 0
		nSaldoAtu		:= 0
		aSdoContabil	:= {} // Saldo da conta contabil do fornecedor
		cConta			:= ""
		Loop
	EndIf

	nSaldoAtu	:= 0
	//Looking

	dbGoto(nRegAtu)
	aSdoContabil := {} // Saldo da conta contabil do fornecedor
	cConta := ""
	While cNomeArq->CODIGO == cCodigo .And. cNomeArq->LOJA == cLoja .And. ! Eof()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Loop para calculo do saldo anterior                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While cNomeArq->CODIGO == cCodigo .And. cNomeArq->LOJA == cLoja .And.;
			cNomeArq->DATAEM < mv_par01 .And. ! Eof() .And. (mv_par22 == 1 .or. lImprime)
			If DC == "C"
				nSaldoAtu += ABS(cNomeArq->VALOR)
			Else
				nSaldoAtu -= ABS(cNomeArq->VALOR)
			EndIf
			
			IncRegua()
			
			dbSkip()
			If cNomearq->CODIGO != ccodigo .Or. cNomeArq->LOJA != cLoja
				lNoSkip := .T.
			Endif
		Enddo

		If lImprime .Or. nSaldoAtu != 0
			If li > nTamSalto
				IF m_pag>1
					li++
					@ li,092 PSAY OemToAnsi(STR0015)  //"A TRANSPORTAR : "
					@ li,116 PSAY Abs(nSaldoAtu)    Picture tm(Abs(nSaldoAtu),14)
					@ li,131 PSAY Eval(bBlockDC,nSaldoAtu)
				Endif
				
				IF m_pag > mv_par17
					m_pag := 2
				Endif
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
				li:=8
				
				If nQuebra == 1
					If mv_par03==1
						dbSelectArea("SA1")
						If mv_par10 = 1
							dbSeek(xFilial()+cCodigo+cLoja)
						Else
							If cIndA1 == " "
								cArqTrab :=CriaTrab(NIL,.F.)
								AADD(aInd,cArqTrab)
								cIndA1   :=IndexKey()
								cIndA1   :=Right(cIndA1,Len(cIndA1)-10)
								IndRegua("SA1",cArqTrab,cIndA1,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
								dbCommit()
								nIndex:=RetIndex("SA1")
								dbSelectArea("SA1")
								#IFNDEF TOP
									dbSetIndex(cArqTrab+OrdBagExt())
								#ENDIF
								dbSetOrder(nIndex+1)
							EndIf
							dbSeek(cCodigo+cLoja)
						EndIf
						If mv_par14 == 1  // Analitico
							cNome := SA1->A1_NOME+" "+SA1->A1_CGC+" "+SA1->A1_CONTA
						Else
							cNome := Substr(SA1->A1_NOME,1,33)+" "+IIF(mv_par18 == 1,SA1->A1_CONTA,SA1->A1_CGC)
						Endif
						cConta := SA1->A1_CONTA
						If mv_par21 ==1 .And. Empty(aSdoContabil) .And. !Empty(SA1->A1_CONTA)
							// Obtem o saldo da conta do fornecedor
							aSdoContabil := SdoContabil(SA1->A1_CONTA,MV_PAR02,"01","1")	
						Endif	
					Else
						dbSelectArea("SA2")
						If mv_par10 = 1
							dbSeek(xFilial()+cCodigo+cLoja)
						Else
							If cIndA2 == " "
								cArqTrab :=CriaTrab(NIL,.F.)
								AADD(aInd,cArqTrab)
								cIndA2   :=IndexKey()
								cIndA2   :=Right(cIndA2,Len(cIndA2)-10)
								IndRegua("SA2",cArqTrab,cIndA2,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
								dbCommit()
								nIndex:=RetIndex("SA2")
								dbSelectArea("SA2")
								#IFNDEF TOP
									dbSetIndex(cArqTrab+ordBagExt())
								#ENDIF
								dbSetOrder(nIndex+1)
							EndIf
							dbSeek(cCodigo+cLoja)
						EndIf
						If mv_par14 == 1  // Analitico
							cNome := SA2->A2_NOME+" "+SA2->A2_CGC+" "+SA2->A2_CONTA
						Else
							cNome := Substr(SA2->A2_NOME,1,33)+" "+IIF(mv_par18 == 1,SA2->A2_CONTA,SA2->A2_CGC)
						Endif
						cConta := SA2->A2_CONTA
						If mv_par21 == 1 .And. Empty(aSdoContabil) .And. !Empty(SA2->A2_CONTA)
							// Obtem o saldo da conta do fornecedor
							aSdoContabil := SdoContabil(SA2->A2_CONTA,MV_PAR02,"01","1")	
						Endif	
					EndIF
					
					//If cPaisLoc == 'BRA'
						If mv_par14 == 1   // Analitico
							@li,000 PSAY cCodigo + "-" + cLoja + " " + cNome
							li++
							@li,092 PSAY OemToAnsi(STR0028)  //"DE TRANSPORTE : "
							@li,116 PSAY Abs(nSaldoAtu) Picture tm(Abs(nSaldoAtu),14)
							@li,131 PSAY Eval(bBlockDC,nSaldoAtu)
							li++
						Endif
/*					Else  //If cPaisLoc == "ARG"
						If mv_par03 == 1
							SA1->( dbSetOrder(1) )
							SA1->( dbSeek(xFilial("SA1")+cCodigo+cLoja) )
						Else
							SA2->( dbSetOrder(1) )
							SA2->( dbSeek(xFilial("SA2")+cCodigo+cLoja) )
						Endif
						
						@li,000 PSAY If(mv_par03==1,Subs(SA1->A1_NOME,1,40),Subs(SA2->A2_NOME,1,40) )
						@li,050 PSAY cCodigo + "-" + cLoja
						@li,092 PSAY OemToAnsi(STR0028)  //"TRANSPORTAR : "
						@li,116 PSAY Abs(nSaldoAtu) Picture tm(Abs(nSaldoAtu),14)
						@li,131 PSAY Eval(bBlockDC,nSaldoAtu)
						li+=1
						
						
						//cTipoCli := TABELA("SF",SA1->A1_TIPO,.T.)                                     
						cPosTp := aScan( aTipoCli, {|x| Subs(x,1,1) == If(mv_par03==1,SA1->A1_TIPO,SA2->A2_TIPO)  } )
						cTipoCli := Iif( cPosTp>0 , aTipoCli[cPosTp] , "" )
						
						SX5->( dbSetOrder(1) )
						SX5->( dbSeek(xFilial("SX5")+"12"+If(mv_par03==1,SA1->A1_EST,SA2->A2_EST)) )
						
						If mv_par03 == 1
							@li,000 PSAY SA1->A1_END
							@li,050 PSAY "Te: "+Subs(Alltrim(SA1->A1_TEL),1,36)
							@li,092 PSAY OemToAnsi(STR0038)+SA1->A1_VEND   //"VENDEDOR: "
							li+=1
							@li,000 PSAY SA1->A1_CEP+" - " + SA1->A1_MUN
							If SX5->( Found() ) .or. !Empty(X5Descri())
								@li,092 PSAY AllTrim(X5Descri())     // Diego
							EndIf
							li+=1
							@li,000 PSAY cTipoCli
							@li,050 PSAY Trans(SA1->A1_CGC,PesqPict("SA1","A1_CGC"))
							li+=2
						Else
							@li,000 PSAY SA2->A2_END
							@li,050 PSAY "Te: "+ Subs(Alltrim(SA2->A2_TEL),1,36)
							@li,092 PSAY OemToAnsi(STR0039)  //"COMPRADOR: "
							li+=1
							@li,000 PSAY SA2->A2_CEP+" - " +SA2->A2_MUN
							If SX5->( Found() ) .or. !Empty(X5Descri())
								@li,092 PSAY AllTrim(X5Descri())    // Diego
							Endif
							li+=1
							@li,000 PSAY cTipoCli
							@li,050 PSAY Trans(SA2->A2_CGC,PesqPict("SA2","A2_CGC"))
							li+=2
						EndIf
					EndIf
*/				EndIf
			Endif
		EndIf
		
		If nQuebra == 0 .and. (lImprime .Or. nSaldoAtu != 0 )
			nQuebra  := 1
			lImprAnt := .F.
			IF mv_par03 == 1
				dbSelectArea("SA1")
				If mv_par10 = 1
					dbSeek(xFilial()+cCodigo+cLoja)
				Else
					If cIndA1 == " "
						cArqTrab :=CriaTrab(NIL,.F.)
						AADD(aInd,cArqTrab)
						cIndA1   :=IndexKey()
						cIndA1   :=Right(cIndA1,Len(cIndA1)-10)
						IndRegua("SA1",cArqTrab,cIndA1,,,STR0011 )  //"Selecionando Registros..."
						dbCommit()
						nIndex:=RetIndex("SA1")
						dbSelectArea("SA1")
						#IFNDEF TOP
							dbSetIndex(cArqTrab+OrdBagEXt())
						#ENDIF
						dbSetOrder(nIndex+1)
					EndIf
					dbSeek(cCodigo+cLoja)
				EndIf
				If mv_par14 == 1  // Analitico
					cNome := SA1->A1_NOME+" "+SA1->A1_CGC+" "+SA1->A1_CONTA
				Else
					cNome := Substr(SA1->A1_NOME,1,33)+" "+IIF(mv_par18 == 1,SA1->A1_CONTA,SA1->A1_CGC)
				Endif
				cConta := SA1->A1_CONTA
				If mv_par21 == 1 .And. Empty(aSdoContabil) .And. !Empty(SA1->A1_CONTA)
					// Obtem o saldo da conta do fornecedor
					aSdoContabil := SdoContabil(SA1->A1_CONTA,MV_PAR02,"01","1")	
				Endif	
			Else
				dbSelectArea("SA2")
				If mv_par10 = 1
					dbSeek(xFilial()+cCodigo+cLoja)
				Else
					If cIndA2 == " "
						cArqTrab :=CriaTrab(NIL,.F.)
						AADD(aInd,cArqTrab)
						cIndA2   :=IndexKey()
						cIndA2   :=Right(cIndA2,Len(cIndA2)-10)
						IndRegua("SA2",cArqTrab,cIndA2,,,OemToAnsi(STR0011))  //"Selecionando Registros..."
						dbCommit()
						nIndex:=RetIndex("SA2")
						dbSelectArea("SA2")
						#IFNDEF TOP
							dbSetIndex(cArqTrab+OrdBagExt())
						#ENDIF
						dbSetOrder(nIndex+1)
					EndIf
					dbSeek(cCodigo+cLoja)
				EndIf
				If mv_par14 == 1  // Analitico
					cNome := SA2->A2_NOME+" "+SA2->A2_CGC+" "+SA2->A2_CONTA
				Else
					cNome := Substr(SA2->A2_NOME,1,33)+" "+IIF(mv_par18 == 1,SA2->A2_CONTA,SA2->A2_CGC)
				Endif
				cConta := SA2->A2_CONTA
				If mv_par21 == 1 .And. Empty(aSdoContabil) .And. !Empty(SA2->A2_CONTA)
					// Obtem o saldo da conta do fornecedor
					aSdoContabil := SdoContabil(SA2->A2_CONTA,MV_PAR02,"01","1")	
				Endif	
			EndIF
			
			//If cPaisLoc == "BRA"
				If mv_par14 == 1  // Analitico
					@li,000 PSAY cCodigo + "-" + cLoja + " " + cNome
					dbSelectArea("cNomeArq")
					li++
					@li, 92 PSAY OemToAnsi(STR0016)  //"SALDO ANTERIOR : "
					@li,116 PSAY Abs(nSaldoAtu)     Picture tm(Abs(nSaldoAtu),14)
					@li,131 PSAY Eval(bBlockDC,nSaldoAtu)
					nSalAntG += nSaldoAtu
					li++
				Else
					@li,000 PSAY Substr(cCodigo + "-" + cLoja + " " + cNome,1,64)
					@li,066 PSAY Abs(nSaldoAtu)     Picture tm(Abs(nSaldoAtu),14)
					@li,081 PSAY Eval(bBlockDC,nSaldoAtu)
					nSalAntG += nSaldoAtu
				Endif	
/*			Else  //If cPaisLoc == "ARG" // MariSol Argentina Jose Lucas 17/04/99
				
				If mv_par03 == 1
					SA1->( dbSetOrder(1) )
					SA1->( dbSeek(xFilial("SA1")+cCodigo+cLoja) )
				Else
					SA2->( dbSetOrder(1) )
					SA2->( dbSeek(xFilial("SA2")+cCodigo+cLoja) )
				Endif
				
				@li,000 PSAY If(mv_par03==1,Subs(SA1->A1_NOME,1,40),Subs(SA2->A2_NOME,1,40) )
				@li,050 PSAY cCodigo + "-" + cLoja
				@li,092 PSAY OemToAnsi(STR0016)  //"SALDO ANTERIOR : "
				@li,116 PSAY Abs(nSaldoAtu) Picture tm(Abs(nSaldoAtu),14)
				@li,131 PSAY Eval(bBlockDC,nSaldoAtu)
				nSalAntG += nSaldoAtu
				li+=2
				
				//cTipoCli := TABELA("SF",SA1->A1_TIPO,.T.)
				cPosTp := aScan( aTipoCli, {|x| Subs(x,1,1) == Iif(mv_par03==1,SA1->A1_TIPO,SA2->A2_TIPO)  } )
				cTipoCli := Iif( cPosTp>0 , aTipoCli[cPosTp] , "" )
				
				SX5->( dbSetOrder(1) )
				SX5->( dbSeek(xFilial("SX5")+"12"+If(mv_par03==1,SA1->A1_EST,SA2->A2_EST)) )
				
				If mv_par03 == 1
					@li,000 PSAY SA1->A1_END
					@li,050 PSAY "Te: "+Subs(Alltrim(SA1->A1_TEL),1,36)
					@li,092 PSAY OemToAnsi(STR0038)+SA1->A1_VEND  // "VENDEDOR : "
					li+=1
					@li,000 PSAY SA1->A1_CEP+" - " +SA1->A1_MUN
					If SX5->( Found() ) .or. !Empty(X5Descri())
						@li,092 PSAY AllTrim(X5Descri())   // Diego
					EndIf
					li+=1
					@li,000 PSAY cTipoCli
					@li,050 PSAY Trans(SA1->A1_CGC,PesqPict("SA1","A1_CGC"))
					li+=2
				Else
					@li,000 PSAY SA2->A2_END
					@li,050 PSAY "Te: "+Subs(Alltrim(SA2->A2_TEL),1,36)
					@li,092 PSAY OemToAnsi(STR0039) // "COMPRADOR: "
					li+=1
					@li,000 PSAY SA2->A2_CEP+" - " +SA2->A2_MUN
					If SX5->( Found() ) .or. !Empty(X5Descri())
						@li,092 PSAY AllTrim(X5Descri())  // Diego
					EndIf
					li+=1
					@li,000 PSAY cTipoCli
					@li,050 PSAY Trans(SA2->A2_CGC,PesqPict("SA2","A2_CGC"))
					li+=2
				EndIf
			EndIf
*/		End
		dbSelectArea("cNomeArq")
		
		If cNomeArq->DATAEM >= mv_par01 .And. !lNoSkip
			If DC == "D"
				nSaldoAtu -= ABS(cNomeArq->VALOR)
				nTotDeb   += ABS(cNomeArq->VALOR)
				nTotDebG  += ABS(cNomeArq->VALOR)
				nSalAtuG  -= ABS(cNomeArq->VALOR)
			Else
				nSaldoAtu += ABS(cNomeArq->VALOR)
				nTotCrd   += ABS(cNomeArq->VALOR)
				nTotCrdG  += ABS(cNomeArq->VALOR)
				nSalAtuG  += ABS(cNomeArq->VALOR)
			End
			If mv_par14 == 1  // Analitico
				li++
				@li,000 PSAY DATAEM
				If mv_par24 = 1 .Or. Len(Trim(HISTOR)) <= 20
					If OemToAnsi(STR0040)$ HISTOR  //"Recibo"/"Receipt"
						@li,011 PSAY Substr(HISTOR, At(OemToAnsi(STR0040),HISTOR),20)
					Else
						@li,011 PSAY SubStr(HISTOR,1,20)
					EndIf
				EndIf
				@li,033 PSAY SubStr(NUMERO, 1,3)
				@li,037 PSAY SubStr(NUMERO, 4,nTamNro)
				@li,051 PSAY SubStr(NUMERO,nTamNro+4,nTamParc)
				@li,055 PSAY EMISSAO
				@li,066 PSAY VENCTO
				IF !Empty(BAIXA)
					@li,077 PSAY BAIXA
				End
				@li,IIF(DC=="D",88,102) PSAY ABS(cNomeArq->VALOR) PicTure tm(cNomeArq->VALOR,13)
				@li,116 PSAY Abs(nSaldoAtu)      Picture tm(Abs(nSaldoAtu),14)
				@li,131 PSAY Eval(bBlockDC,nSaldoAtu)
				If mv_par24 = 2 .And. Len(Trim(HISTOR)) > 20
					li++
					@li,011 PSAY HISTOR
				EndIf
			Endif
		End
		lFlag := .T.
		If ! lNoSkip
			IncRegua()
			dbSkip( )
		End
		lNoSkip := .F.
	End
	If lImprime .Or. nSaldoAtu != 0
		If mv_par14 == 1		// Analitico		
			li+= 2
			@li,  0 PSAY OemToAnsi(STR0017)+IIF(mv_par03==1,OemToAnsi(STR0018),OemToAnsi(STR0019))  //"T o t a i s  d o  "###"C l i e n t e"###"F o r n e c e d o r"
		Endif
		@li, 88 PSAY nTotDeb                Picture tm(nTotDeb,13)
		@li,102 PSAY nTotCrd                Picture tm(nTotCrd,13)
		@li,116 PSAY Abs(nSaldoAtu)     Picture tm(Abs(nSaldoAtu),14)
		@li,131 PSAY Eval(bBlockDC,nSaldoAtu)
		If mv_par21 == 1 .And. !Empty(aSdoContabil)
			li+=2
			@li,0 PSAY STR0046+IIF(mv_par03==1,OemToAnsi(STR0018),OemToAnsi(STR0019)) + If(!Empty(cConta)," ("+cConta+")","") // //"T o t a i s  d o  c o n t a"###"C l i e n t e"###"F o r n e c e d o r"
			@li, 88 PSAY Abs(aSdoContabil[4])			Picture tm(aSdoContabil[4],13)
			@li,102 PSAY Abs(aSdoContabil[5])			Picture tm(aSdoContabil[5],13)
			@li,116 PSAY Abs(aSdoContabil[1]) 			Picture tm(aSdoContabil[1],14)
			@li,131 PSAY Eval(bBlockDC,aSdoContabil[1])
		Endif	
		li++
		If mv_par14 == 1
			@li,  0  PSAY Repl("-",132)
			li++
		Endif
	Endif
	nQuebra:=0
End

If nQuebra # 0 .and.(lImprime .Or. nSaldoAtu != 0)
	If mv_par14 == 1		// Analitico		
		li+= 2
		@li,  0 PSAY OemToAnsi(STR0017)+IIF(mv_par03==1,OemToAnsi(STR0018),OemToAnsi(STR0019))  //"T o t a i s  d o  "###"C l i e n t e"###"F o r n e c e d o r"
	Endif
	@li, 88  PSAY nTotDeb                    Picture tm(nTotDeb,13)
	@li,102  PSAY nTotCrd                    Picture tm(nTotCrd,13)
	@li,116  PSAY Abs(nSaldoAtu)     Picture tm(Abs(nSaldoAtu),14)
	@li,131  PSAY Eval(bBlockDC,nSaldoAtu)
End
If lFlag
	li++
	IF li>nTamSalto
		IF m_pag > mv_par17
			m_pag := 2
		Endif
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,IIF(aReturn[4]==1,15,18))
		li:=8
	End
	@li, 000 PSAY Repl("-",132)
	li++
	@li, 000 PSAY OemToAnsi(STR0020)+IIF(mv_par03==1,OemToAnsi(STR0021),OemToAnsi(STR0022))  //"T o t a l   G e r a l  d o s  "###"C l i e n t e s"###"F o r n e c e d o r e s"
	@li, 066 PSAY nSalAntG 	 		Picture tm(nSalAntG,14)
	@li, 081 PSAY Eval(bBlockDC,nSalAntG)
	@li, 088 PSAY nTotDebG			Picture tm(nTotDebG,13)
	@li, 102 PSAY nTotCrdG			Picture tm(nTotCrdG,13)
	nSaldoFinal := (nSalAntG-nTotDebG+nTotCrdG)
	@li, 116 PSAY Abs(nSaldoFinal)  Picture tm(Abs(nSaldoFinal),14)
	@li ,131 PSAY Eval(bBlockDC,nSaldoFinal)

	li+=2
	@li, 000 PSAY Repl("-",132)
	li++
	@li, 000 PSAY OemToAnsi(STR0023)  //"S a l d o   F i n a l   d o   R e l a t o r i o : "
	nSaldoFinal := (nSalAntG-nTotDebG+nTotCrdG)
	@li, 116 PSAY Abs(nSaldoFinal)  Picture tm(Abs(nSaldoFinal),14)
	@li ,131 PSAY Eval(bBlockDC,nSaldoFinal)
	li++
	@li, 000 PSAY Repl("-",132)
End
dbSelectArea("cNomeArq")
Use
Ferase(cNomeArq+GetDBExtension())         // Elimina arquivos de Trabalho
Ferase(cNomeArq+OrdBagExt())    // Elimina arquivos de Trabalho

dbSelectArea("SA1")
RetIndex("SA1")
dbSetOrder(1)
Set Filter To

dbSelectArea("SA2")
RetIndex("SA2")
dbSetOrder(1)
Set Filter To

#IFDEF TOP
	If TcSrvType() != "AS/400"
		dbSelectArea("SE1")
		dbCloseArea()
		ChKFile("SE1")
		dbSelectArea("SE1")
		dbSetOrder(1)
		
		dbSelectArea("SE2")
		dbCloseArea()
		ChKFile("SE2")
		dbSelectArea("SE2")
		dbSetOrder(1)
		
		dbSelectArea("SE5")
		dbCloseArea()
		ChKFile("SE5")
		dbSelectArea("SE5")
		dbSetOrder(1)
	Else
#ENDIF
	dbSelectArea("SE1")
	RetIndex("SE1")
	dbSetOrder(1)
	Set Filter To
	
	dbSelectArea("SE2")
	RetIndex("SE2")
	dbSetOrder(1)
	Set Filter To
	
	dbSelectArea("SE5")
	RetIndex("SE5")
	dbSetOrder(1)
	Set Filter To
#IFDEF TOP
	EndIF
#ENDIF                   

NEWSE5->(dbCloseArea())

For nI:=1 to Len(aInd)
	if File(aInd[nI]+OrdBagExt())
		Ferase(aInd[nI]+OrdBagExt())
	Endif
Next

Set Device To Screen
If aReturn[5] = 1
	Set Printer To
	dbCommitall()
	Ourspool(wnrel)
Endif
MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaTrab ³ Autor ³ Wagner Xavier         ³ Data ³ 25.02.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava um registro no arquivo de trabalho para impressao     ³±±
±±³          ³do Razonete.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GravaTrab( ExpC1, ExpD1, ExpD2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaTrab( cTipo,dEmissao,dVencto,nValor,aDados,aDadosAbat,lPrincipal,lCm)
Local cDCR,cDCP,cAlias:=Alias()
Local nX := 0
Local nY := {}
Local nPos := 0               

//Controla o Pis Cofins e Csll na baixa
Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ; 
				 !Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
				 !Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
				 !Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )
DEFAULT aDadosAbat := {}
DEFAULT lPrincipal := .F.
DEFAULT lCm 		 := .F.

				 
If aDados[3] >= mv_par01 .or. mv_par15 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica prefixo caso a movimenta‡„o n„o seja interpretada   ³
	//³ para calculo do saldo anterior ou quando solicitado.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Substr(aDados[4],1,3) < mv_par08 .Or. Substr(aDados[4],1,3) > mv_par09
		Return NIL
	EndIf
Endif

nValor := Iif( nValor=Nil,aDados[11],nValor )

If cTipo $ "B#D" .And.  (lCm .Or. nValor >= 0)
	cDCR="C"
	cDCP="D"
Else
	cDCR="D"
	cDCP="C"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registro no arquivo de trabalho                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reclock("cNomeArq",.t.)
Replace CODIGO  With aDados[1]	//CLIFOR
Replace LOJA    With aDados[2]	//LOJA
Replace DATAEM  With aDados[3]	//DTDIGIT
Replace NUMERO  With aDados[4]	//PREFIXO+NUMERO+PARCELA
Replace BANCO   With aDados[5]	//BANCO
Replace BAIXA   With aDados[6]	//DATA
Replace VALOR   With nValor
Replace EMISSAO With dEmissao
Replace VENCTO  With dVencto
Replace HISTOR  With Iif(Empty(aDados[7]) .Or.;
                         Upper(aDados[7]) = Upper(OemToAnsi(STR0047)),;  // "Valor recebido s/ Titulo"
                         OemtoAnsi(STR0048), aDados[7]) // "Baixa de Titulo"
If cPaisLoc == "BRA"
	If aDados[8] == "R"				// SE5->E5_RECPAG
		Replace DC With Iif((!(aDados[9] $ MVRECANT+"/"+MV_CRNEG) .or.;      //TIPO
		aDados[10]=="ES" ) .and. (!(aDados[9] $ MVPAGANT+"/"+MV_CPNEG .and. SE5->E5_MOTBX = "CMP" .and. aDados[10]=="ES")) ;  //Estorno de compensacao do adiantamento
		.and. aDados[11] >= 0 ,cDCR,cDCP)      //TIPODOC  VALOR
	Else
		Replace DC With Iif((!( aDados[9] $ MVPAGANT+"/"+MV_CPNEG) .or. ;
		aDados[10]=="ES" ) .and. (!( aDados[9] $ MVRECANT+"/"+MV_CRNEG .and. SE5->E5_MOTBX = "CMP" .and. aDados[10]=="ES")) ;   //Estorno de compensacao do adiantamento
		.and. aDados[11] >= 0 ,cDCP,cDCR) 
	EndIf
	MsUnlock()
Else  //If cPaisLoc == "ARG" // Microsiga Argentina 20/03/99 JLUCAS
	If aDados[8] == "R"
		Replace DC With Iif( !(aDados[9] $ "RA /"+MV_CRNEG),cDCR,cDCP)
		//Replace BAIXA   With SE1->E1_EMISSAO
		Replace BAIXA   With SE1->E1_EMIS1
	Else
		Replace DC With Iif( !(aDados[9] $"PA /"+MV_CPNEG),cDCP,cDCR)
		Replace BAIXA   With aDados[6]     //SE5->E5_DATA
	EndIf
	MsUnlock()
EndIf           

If (SE5->E5_MOTBX == "CMP")
	//Verificar se eh a baixa principal do titulo
	If mv_par03 == 1 .And. lPrincipal .and. !(SE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVRECANT+"/"+MV_CRNEG) .And. SE5->E5_TIPODOC == "CP"
		//Verificar se o valor da baixa eh igual ao valor do titulo.
		IF STR(SE5->E5_VALOR,17,2) == STR(SE1->E1_VALOR,17,2)
			nPos := Ascan(aDadosAbat, { |x| x[1] + x[2] + x[4] == SE1->E1_CLIENTE + SE1->E1_LOJA + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA })
			If nPos > 0                                         
				For nY:=nPos to Len(aDadosAbat) 
					If aDadosAbat[nY][1]+aDadosAbat[nY][2]+aDadosAbat[nY][4] == SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
						Reclock("cNomeArq",.t.)
						Replace CODIGO  With aDadosAbat[nY][1]
						Replace LOJA    With aDadosAbat[nY][2]
						Replace DATAEM  With aDadosAbat[nY][3]
						Replace NUMERO  With aDadosAbat[nY][4]
						Replace BANCO   With aDadosAbat[nY][5]
						Replace EMISSAO With aDadosAbat[nY][6]
						Replace VENCTO  With aDadosAbat[nY][7]
						Replace VALOR   With aDadosAbat[nY][8]
						Replace BAIXA   With aDadosAbat[nY][9]
						Replace HISTOR  With STR0054  //"Baixa por Compensaca"
						Replace DC      With "D"
						MsUnlock()                      
					Else
						Exit					
					Endif
				Next
			Endif
		Endif
	Endif
Endif

If lPCCBaixa .and. !(cTipo $ 'M|J|D')
	//Gera movimentos de histórico em casos de retenção de pis, cofins e csll
	For nX := 1 To 3
		If Empty(aDados[11+nX]) 
			If aDados[14+nX] > 0
				Reclock("cNomeArq",.t.)
				Replace CODIGO  With aDados[1]
				Replace LOJA    With aDados[2]
				Replace DATAEM  With aDados[3]
				Replace NUMERO  With aDados[4]
				Replace BANCO   With aDados[5]
				Replace EMISSAO With dEmissao
				Replace VENCTO  With dVencto
				Replace VALOR   With aDados[14+nX]
				Replace BAIXA   With aDados[6]
				Replace HISTOR  With STR0047 + " - " + If(nX=1,"Pis",If(nX=2,"Cofins","Csll")) //Desc.Imposto
				Replace DC      With IIf(aDados[8]=="R","C","D") //Verifico se o titulo eh a pagar ou a receber
				MsUnlock()
			Endif
		Endif
	Next
Endif

dbSelectArea(cAlias)
Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidSE5 ³ Autor ³ ********************* ³ Data ³ 25.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validar o conteudo do SE5 nao tratados pela Query     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ValidSE5() - Retorno .F. / .T.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico FINR550					  					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidSE5()

Local lRet := .T.

If 	Empty(SE5->E5_NUMERO) .Or. SE5->E5_SITUACA $ "CX"
	Return .F.
EndIf

IF 	SE5->E5_DTDIGIT > mv_par02
	Return .F.
Endif
	
IF 	SE5->E5_CLIFOR < mv_par04 .Or. SE5->E5_CLIFOR > mv_par05
	Return .F.
EndIF

If	!SE5->E5_TIPODOC $ "VLüBAüCPüV2üLJüESüVMüCX"
	Return .F.
EndIf

If	( SE5->E5_NATUREZ < mv_par12 .Or. SE5->E5_NATUREZ > mv_par13 )
	Return .F.
EndIf

If	mv_par03 == 1 .and. SE5->E5_RECPAG == "R" .and. SE5->E5_TIPODOC =="ES" .and. !(SE5->E5_TIPO $ MVRECANT)
	Return .F.
Elseif	mv_par03 == 2 .and. SE5->E5_RECPAG == "P" .and. SE5->E5_TIPODOC =="ES" .and. !(SE5->E5_TIPO $ MVPAGANT)
	Return .F.
Endif

If	!Inside(SE5->E5_TIPO)
	Return .F.
Endif

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AlpFinTp  ³ Autor ³ Natanael Delatorre    ³ Data ³ 08/01/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre tela com tipos de titulos.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Sigafin, baseado na rotina padrão finrtipos                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AlpFinTp()
LOCAL cCapital
LOCAL nX
LOCAL cCad  := OemToAnsi(STR0012)
LOCAL cAlias:= Alias()
LOCAL oOk := LoadBitmap( GetResources(), "LBOK" )
LOCAL oNo := LoadBitmap( GetResources(), "LBNO" )
LOCAL oQual
LOCAL cVar := "  "
LOCAL nOpca
LOCAL oDlg
LOCAL aTipoBack:={}
LOCAL aTipos:={}
Local lRunDblClick := .T.

//Looking
Local lOk
//Looking

dbSelectArea("SX5")
dbSeek(cFilial+"05")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a tabela de tipos de T¡tulos                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While X5_FILIAL+X5_tabela == cFilial+"05"
	cCapital := Capital(X5_DESCRI)
	If SubStr(X5_CHAVE,1,3) == "PR "
		dbSkip( )
		Loop
	End

	// Verifica se o tipo da X5 está no Grupo de Tipos do parâmetro Personalizado MV_ZZTIPO?
	lOk	:= Iif( SubStr(X5_CHAVE,1,3) $ cAlpTipos, .T., .F.)

//Looking
//	Aadd(aTipos,{.T.,SubStr(X5_CHAVE,1,4)+Iif(Len(cCapital)>15,;
//		SubStr(cCapital,1,15),;
//		cCapital+Space(15-Len(cCapital)))})

	Aadd(aTipos,{ lOk,SubStr(X5_CHAVE,1,4)+Iif(Len(cCapital)>15,;
		SubStr(cCapital,1,15),;
		cCapital+Space(15-Len(cCapital)))})
//Looking
	dbSkip( )
End
aTipoBack := aClone(aTipos)
nOpca := 0
DEFINE MSDIALOG oDlg TITLE cCad From 9,0 To 35,50 OF oMainWnd

@0.5, 0.3 TO 13.6, 20.0 LABEL cCad OF oDlg
@2.3,3 Say OemToAnsi("  ")
@1.0,.7 LISTBOX oQual VAR cVar Fields HEADER "",OemToAnsi( STR0012 )  SIZE 150,170 ON DBLCLICK (aTipoBack:=FA060Troca(oQual:nAt,aTipoBack),oQual:Refresh()) NOSCROLL // "Tipos de T¡tulos"
oQual:SetArray(aTipoBack)
oQual:bLine := { || {if(aTipoBack[oQual:nAt,1],oOk,oNo),aTipoBack[oQual:nAt,2]}}
oQual:bHeaderClick := {|oObj,nCol| If(lRunDblClick .And. nCol==1, aEval(aTipoBack, {|e| e[1] := !e[1]}),Nil), lRunDblClick := !lRunDblClick, oQual:Refresh()}

DEFINE SBUTTON FROM 10  ,166  TYPE 1 ACTION (nOpca := 1,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 22.5,166  TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg

IF nOpca == 1
	aTipos := Aclone(aTipoBack)
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a string de tipos para filtrar o arquivo               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipos :=""
For nX := 1 To Len(aTipos)
	If aTipos[nX,1]
		cTipos += SubStr(aTipos[nX,2],1,3)+"/"
	End
Next nX
DeleteObject(oOk)
DeleteObject(oNo)

dbSelectArea(cAlias)
Return



Static Function AjustaSX1()
Local a
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}

For a=1 to 5

	Aadd( aHelpPor, "Grupo " + Str(a,1) + ": " + AllTrim( GetMV("MV_ZZTIPO"+Str(a,1)) + Chr(10) + Chr(13) + Chr(10) + Chr(13)))

Next

aHelpEng := aHelpPor
aHelpSpa := aHelpPor

PutSx1( "FIN550", "25","Grupo de Tipos de Titulos","Grupo de Tipos de Titulos","Grupo de Tipos de Titulos","mv_chq","N",1,0,1,"C","","","","","mv_par25","1-Grupo 1","1-Grupo 1","1-Grupo 1","","2-Grupo 2","2-Grupo 2","2-Grupo 2","3-Grupo 3","3-Grupo 3","3-Grupo 3","4-Grupo 4","4-Grupo 4","4-Grupo 4","5-Grupo 5","5-Grupo 5","5-Grupo 5",aHelpPor,aHelpEng,aHelpSpa,".FIN55025.")

Return