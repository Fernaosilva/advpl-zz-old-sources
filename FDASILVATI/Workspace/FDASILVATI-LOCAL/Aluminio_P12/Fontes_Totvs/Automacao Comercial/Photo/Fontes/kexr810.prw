#INCLUDE "KEXR810.ch"
#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ"±±
±±ºPrograma  ³KEXR810   º Autor ³ Rodrigo Gomes      º Data ³  13/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de vendas diarias.		     		              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DATA     ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 11.05.05 ³081544³Machima ³Nao considerar os brindes para SAL,GUA e NIC³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function KEXR810()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1  := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2  := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3  := STR0003 //"Relatorio de Vendas Diarias"
Local cPict   := ""
Local titulo  := STR0003 //"Relatorio de Vendas Diarias"

Local Cabec1  := ""
Local Cabec2  := ""
Local imprime := .T.
Local aOrd    := {}

Private nLin         := 80
Private mObs         := "" 
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "KEXR810" // Coloque aqui o nome do programa para impressao no cabecalho
Private cPerg        := "KEXR81"
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt      	 := Space(10)
Private cbcont     	 := 00
Private CONTFL     	 := 01
Private m_pag      	 := 01
Private wnrel      	 := "KEXR810" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "SL1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso os registros contendo os parametros do relatorio nao existam no SX1, Cria-os³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| mv_par01  Data ?                         			        |
//| mv_par02  Valor Caixa ?                                     |
//| mv_par03  Bonificacao Caixa ?                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

dbSelectArea("SL1")
dbSetOrder(6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo) },Titulo)

dbSelectArea("SL1")
dbSetOrder(1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ"±±
±±ºFun‡"o    ³RUNREPORT º Autor ³ Rodrigo Gomes      º Data ³  09/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡"o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo)

Local cQuery   := ""
Local cChave   := ""
Local cSL1:=cSL2:=cSE1:=cSB1:=cPB8:= "" 
Local cSina    := AllTrim(GetMv("MV_SINAPRO"))

Private nTotCred:=nMercadoria:=nServico:=nSinal:=nTotCC:=nQtdRev:=nQtdCop:=nValTot := 0
Private cFatIni :=cFatFim:=cCreIni:=cCreFim  := ""
Private nNCC    := nTotNCC := 0

dbSelectArea("SL2")
dbSetOrder(1)

dbSelectArea("SL4")
dbSetOrder(1)

dbSelectArea("SB1")
dbSetOrder(1)

dbSelectArea("PB8")
dbSetOrder(1)

dbSelectArea("SF1")
dbSetOrder(6)

dbSelectArea("SL1")
dbSetOrder(4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a tela de digitacao das observacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !KEXMEMO()
	Return(.F.)
EndIf

#IFNDEF TOP

	SL1->(MsSeek( cChave := xFilial("SL1") + DTOS(MV_PAR01),.T. ))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetRegua(RecCount())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ--Ä¿
	//³Varre o SL1 enquanto nao for fim de arquivo, listando os desperdicios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ--ÄÙ
	While SL1->( !EOF() ) .And. SL1->L1_FILIAL + DTOS(SL1->L1_EMISSAO) = cChave
		
		If Empty(SL1->L1_DOC) .Or. Alltrim(Upper(SL1->L1_DOC)) == "BAIXA"
		    SL1->(DbSkip())
		    Loop
		EndIf
		
		cNum := SL1->L1_NUM
		
		SL2->(MsSeek( xFilial("SL2") + cNum ))
		
		cSL1 := "SL1"
		cSL2 := "SL2"
		cSB1 := "SB1"
			
#ELSE

	//Monta dados dos orcamentos	
	cQuery := " SELECT L2_FILIAL, B1_PROD, L1_NUM, L2_NUM, B1_COD, L2_VLRITEM, L2_SERIE, L2_DOC, L2_BRINDE, "
	If "ORACLE" $ Upper(TCGetDB())
		cQuery += " NVL"	
	Else
		cQuery += " ISNULL"
	EndIf
	cQuery += "(( SELECT SUM(E1_VLRREAL) "
	cQuery += "		FROM " +RetSQLName("SE1")+" SE1 "
	cQuery += "		WHERE SE1.D_E_L_E_T_ <> '*' AND "
	cQuery += "			SE1.E1_MSFIL = '" + SM0->M0_CODFIL + "' AND "
	cQuery += "			SE1.E1_NUM = SL1.L1_DOC AND "
	cQuery += "			SE1.E1_SERIE = SL1.L1_SERIE AND "	
	cQuery += "			SE1.E1_VENCTO > SE1.E1_EMISSAO),0) E1_VALOR,"
	If "ORACLE" $ Upper(TCGetDB())
		cQuery += " NVL"	
	Else
		cQuery += " ISNULL"
	EndIf	
	cQuery += "(( SELECT SUM(F1_VALMERC) "
	cQuery += "		FROM " +RetSQLName("SF1")+" SF1 "
	cQuery += "		WHERE SF1.D_E_L_E_T_ <> '*' AND "
	cQuery += "			SF1.F1_FILIAL = '" + xFilial("SF1") + "' AND "
	cQuery += "			SF1.F1_EMISSAO = '" + DTOS(MV_PAR01) + "' AND "
	cQuery += "			SF1.F1_ESPECIE = 'NCC' ),0) F1_VALOR"
 	cQuery += " FROM " +RetSQLName("SL1")+" SL1, " +RetSQLName("SB1")+" SB1, " +RetSQLName("SL2")+" SL2 "
	cQuery += " WHERE SL1.L1_FILIAL = '" + xFilial("SL1") + "' AND "
   cQuery += " SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND "
   cQuery += " SL2.L2_FILIAL = '" + xFilial("SL2") + "' AND "
   cQuery += " SL1.L1_NUM = SL2.L2_NUM AND "
   cQuery += " SL2.L2_PRODUTO = SB1.B1_COD AND "
   cQuery += " SL1.L1_EMISSAO = '" + DTOS(MV_PAR01) + "' AND "
   cQuery += " SL1.L1_DOC <> '" + Space(TAMSX3("L1_DOC")[1]) + "' AND SL1.L1_DOC <> 'BAIXA' AND "
   cQuery += " SL1.D_E_L_E_T_ <> '*' AND "
   cQuery += " SB1.D_E_L_E_T_ <> '*' AND "
   cQuery += " SL2.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY L1_FILIAL, L1_EMISSAO "

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TMP', .T., .F.)
	
	TCSetField( "TMP", "L2_VLRITEM", "N", 17, 2 )
	TCSetField( "TMP", "E1_VALOR"  , "N", 17, 2 )
	TCSetField( "TMP", "F1_VALOR"  , "N", 17, 2 )	
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total das Notas de Credito. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nNCC := TMP->F1_VALOR

	dbSelectArea("TMP")
		
	SetRegua(10)
			
	cSL1 := "TMP"
	cSL2 := "TMP"
	cSB1 := "TMP"
	cSE1 := "TMP"
	
	While (cSL1)->(!EOF())
		
		cNum := (cSL1)->L1_NUM

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o pagamento foi atraves do cartao de credito, caso o pagamento³
		//³tenha sido por cartao de credito soma variavel.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotCC += (cSE1)->E1_VALOR		
		
#ENDIF
		

		While (cSL2)->( !EOF() ) .And. (cSL2)->L2_FILIAL == xFilial("SL2") .And.;
			                             (cSL2)->L2_NUM   == cNum
		
			#IFNDEF TOP
				SB1->(MsSeek( xFilial("SB1") + (cSL2)->L2_PRODUTO ))
			#ENDIF

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao considerar os produtos brindes  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If cPaisLoc $ "SAL|GUA|NIC"
			   If !Empty((cSL2)->L2_BRINDE)
			      (cSL2)->(DbSkip())
			      Loop
			   EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Passo 1 --> Somar/Subtrair: | Total de Mercadoria.             ³
			//³                            | Total de sinal   				  ³
			//³                            | Total de Estornos				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-Ä ¿
			//³Faz a validacao do produto para verificar onde ira somar ou subtrair³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÙ
			If AllTrim((cSB1)->B1_COD) # cSina
				If !(cSB1)->B1_PROD $("SRC")		
					nMercadoria += (cSL2)->L2_VLRITEM 
				Else
					nServico += (cSL2)->L2_VLRITEM
				EndIf	
			Else
		    	If (cSL2)->L2_VLRITEM > 0
	            	nSinal += (cSL2)->L2_VLRITEM
	            Else
					nServico += (cSL2)->L2_VLRITEM //Subtrai valor
				EndIf	              	    				
			 EndIf
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Passo 2 --> Verificar qual a Fatura Inicial/Final e Credito Inicial/Final.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a validacao do L2_DOC, para saber se a Fatura inicial³
			//³Fatura final e o Credito inicial e Credito final.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SubStr((cSL2)->L2_SERIE,1,1) == SubStr(mv_par05,1,1)
				If Empty(cFatIni)
					cFatIni := (cSL2)->L2_DOC
				EndIf
				
				If cFatIni < (cSL2)->L2_DOC
					cFatFim := (cSL2)->L2_DOC
				Else
					cFatFim := cFatIni
					cFatIni := (cSL2)->L2_DOC
				EndIf
			ElseIf SubStr((cSL2)->L2_SERIE,1,1) == SubStr(mv_par06,1,1)
				If Empty(cCreIni)
					cCreIni := (cSL2)->L2_DOC
				EndIf
				If cCreIni < (cSL2)->L2_DOC
					cCreFim := (cSL2)->L2_DOC
				Else
					cCreFim := cCreIni
					cCreIni := (cSL2)->L2_DOC
				EndIf
			EndIf
			
			(cSL2)->( dbSkip() ) // Avanca o ponteiro do registro no arquivo SL2
			
		EndDo
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Passo 3 --> Somar o total de Vendas, aonde o pagamento foi,³
		//³por Cartao de Credito.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o pagamento sera considerado como credito.					 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFNDEF TOP
			DbSelectArea("SE1")
			DbOrderNickName("KEXSE12")				
			SE1->(MsSeek( xFilial("SE1") + SL1->L1_DOC ))
			While !SE1->(Eof()) .And. SE1->E1_NUM == SL1->L1_DOC
		
				// Soma o total de pagamento por cartao de credito
				If SE1->E1_EMISSAO == MV_PAR01 .And. SE1->E1_MSFIL == SM0->M0_CODFIL .And. SE1->E1_VENCTO > SE1->E1_EMISSAO .And. ;
					SE1->E1_TIPO <> "NCC" .And. SE1->E1_SERIE == SL1->L1_SERIE .And. !SE1->E1_ORIGEM $ "KEXA170|KEXA172"
					nTotCC += SE1->E1_VALOR
				EndIf
						
				SE1->( dbSkip() ) // Avanca o ponteiro do registro no arquivo SE1
				
			EndDo
		#ENDIF
		
		dbSelectArea("SL1")
		
	#IFNDEF TOP		//Somente se nao for em TOP
		(cSL1)->( dbSkip() ) // Avanca o ponteiro do registro no arquivo SL1
	#ENDIF	
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄ¿
//³Passo 4 --> Imprimir as quantidades | Revelacao³
//|                                    | Copias   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP
	PB8->(MsSeek( xFilial("PB8") + DTOS(MV_PAR01) ))
	cPB8 := "PB8"
	While (cPB8)->( !EOF() ) .And. (cPB8)->PB8_FILIAL == xFilial("PB8") .And. ;
	   							DTOS((cPB8)->PB8_DATA)  == DTOS(MV_PAR01)
		
		nQtdRev += (cPB8)->PB8_REVELA
		nQtdCop += (cPB8)->PB8_IMPRES
		
		(cPB8)->( dbSkip() ) // Avanca o ponteiro do registro no arquivo PB8
		
	EndDo
#ELSE
	//Fazer query somando quantidades de revelacao e copia

	cQuery := " SELECT SUM(PB8_REVELA) AS REVELA, SUM(PB8_IMPRES) AS IMPRES  "
	cQuery += " FROM " +RetSQLName("PB8")+" PB8 "
	cQuery += " WHERE PB8.PB8_FILIAL = '" + xFilial("PB8") + "' AND "
	cQuery += " PB8.PB8_DATA = '" + DTOS(MV_PAR01) + "' AND "
	cQuery += " PB8.D_E_L_E_T_ <> '*' "
	cQuery += " GROUP BY PB8_FILIAL, PB8_DATA "
	cQuery += " ORDER BY PB8_FILIAL, PB8_DATA "
	
	cQuery := ChangeQuery(cQuery)
		
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TMP_PB8', .T., .F.)
			
	TCSetField( "TMP_PB8", "REVELA", "N", 6, 0  )	
	TCSetField( "TMP_PB8", "IMPRES", "N", 6, 0 )	

	nQtdRev := TMP_PB8->REVELA
	nQtdCop := TMP_PB8->IMPRES
	
	dbSelectArea("TMP_PB8")
	dbCloseArea()

#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄ¿
//| Processamento das Notas de Creditos - NCC	  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP

	SF1->(dbSeek( xFilial("SF1") + DTOS(MV_PAR01) ))
	While SF1->( !EOF() ) .And. SF1->F1_FILIAL == xFilial("SF1") .And. DTOS(SF1->F1_EMISSAO) == DTOS(MV_PAR01)
		
      If SF1->F1_ESPECIE <> "NCC"
		   SF1->( dbSkip() )
         Loop
      Endif

		nNcc += SF1->F1_VALMERC
	
		SF1->( dbSkip() )
		
	EndDo

#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somar o Total dos 3 itens somados acima.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotCred += nMercadoria + nServico + nSinal

// Total de Credito Contado
nTotNCC := (nTotCred - nNCC)

// Total A+B
nValTot    := (nTotNCC + MV_PAR02) - nTotCC - MV_PAR03 - MV_PAR04 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Passo 5 --> Impressao do Relatorio com valores ja Somados,³
//³e as observacoes digitadas no inicio do relatorio.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ImpRelato(Cabec1,Cabec2,Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o Rodape do relatorio.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin != 80
	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apos a geracao do relatorio fecha a area de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	dbSelectArea("TMP")
	dbCloseArea()
#ELSE
	DbSelectArea( "SL1" )
	RetIndex("SL1")
#ENDIF

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ"±±
±±ºPrograma  ³ ImpRelatoºAutor  ³Rodrigo Gomes       º Data ³  16/02/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime os dados do Relatorio                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Kodak                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpRelato(Cabec1,Cabec2,Titulo)

Local nLinha := nA := 0
Local cLinha := Replicate("-",78)
Local nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apos ter pego todos os valores para geracao do relatorio, imprimir,³
//³os dados conforme layout.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IncRegua()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o cancelamento pelo usuario...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAbortPrint
	@nLin,00 PSAY STR0006 //"*** CANCELADO PELO OPERADOR ***"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 8
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao dos dados do relatorio.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ nLin, 000 PSAY STR0007 //"Sucursal:"
@ nLin, 010 PSAY SM0->M0_FILIAL
@ nLin, 064 PSAY STR0008 //"Data:"
@ nLin, 070 PSAY MV_PAR01
nLin += 2

@ nLin, 000 PSAY STR0009 //"Total da Mercaderia            .........................."
@ nLin, 057 PSAY Transform(nMercadoria, PesqPict("SL2", "L2_VLRITEM")) + " (+) "
nLin ++ 
@ nLin, 000 PSAY STR0010 //"Total de Abonos                .........................."
@ nLin, 057 PSAY Transform(nSinal, PesqPict("SL2", "L2_VLRITEM")) + " (+) "
nLin ++  
@ nLin, 000 PSAY STR0011 //"Total de Cancelaciones         .........................."
@ nLin, 057 PSAY Transform(nServico, PesqPict("SL2", "L2_VLRITEM")) + " (+) "
nLin ++
@ nLin, 000 PSAY cLinha //"Linha Delimitadora              .........................."
nLin ++
@ nLin, 000 PSAY STR0012 //"Total Ventas Credito y Contado .........................."
@ nLin, 057 PSAY Transform(nTotCred, PesqPict("SL2", "L2_VLRITEM")) + " (=) "
nLin += 2
@ nLin, 000 PSAY STR0031 //"Notas de Credito Contado       .........................."
@ nLin, 057 PSAY Transform(nNCC, PesqPict("SL2", "L2_VLRITEM")) + " (-) "
nLin ++
@ nLin, 000 PSAY cLinha //"Linha Delimitadora              .........................."
nLin ++
@ nLin, 000 PSAY STR0032 //"Total Ventas Credito y Contado .........................."
@ nLin, 057 PSAY Transform(nTotNCC, PesqPict("SL2", "L2_VLRITEM")) + " (=) "
nLin += 2
@ nLin, 000 PSAY STR0013 //"Total Ventas al Credito        .........................."
@ nLin, 057 PSAY Transform(nTotCC, PesqPict("SL2", "L2_VLRITEM")) + " (-) "
nLin ++  
@ nLin, 000 PSAY STR0014 //"Sobrante de Caja               .........................."
@ nLin, 057 PSAY Transform(MV_PAR02, PesqPict("SL2", "L2_VLRITEM")) + " (+) "
nLin ++
@ nLin, 000 PSAY STR0015 //"Bonificaciones                 .........................."
@ nLin, 057 PSAY Transform(MV_PAR03, PesqPict("SL2", "L2_VLRITEM")) + " (-) "
nLin ++  
@ nLin, 000 PSAY STR0016 //"Liquidacion de Caja Chica      .........................."
@ nLin, 057 PSAY Transform(MV_PAR04, PesqPict("SL2", "L2_VLRITEM")) + " (-) "
nLin ++
@ nLin, 000 PSAY cLinha //"Linha Delimitadora              .........................."
nLin ++
@ nLin, 000 PSAY STR0017 //"Valor a Remesar                .........................."
@ nLin, 057 PSAY Transform(nValTot, PesqPict("SL2", "L2_VLRITEM")) + " (=) "
nLin += 2

@ nLin, 000 PSAY STR0018 //"#Factura Inicial               .........................."
@ nLin, 061 PSAY PADL(cFatIni,17)
nLin ++
@ nLin, 000 PSAY STR0019 //"#Factura final                 .........................."
@ nLin, 061 PSAY PADL(cFatFim,17)
nLin ++  
@ nLin, 000 PSAY STR0020 //"#Credito fiscal inicial        .........................."
@ nLin, 061 PSAY PADL(cCreIni,17)
nLin ++  
@ nLin, 000 PSAY STR0021 //"#Credito fiscal final          .........................."
@ nLin, 061 PSAY PADL(cCreFim,17)
nLin += 2

If cPaisLoc <> "GUA"
   @ nLin, 000 PSAY STR0022 //"Numero de Rollos Revelados     .........................."
Else
   @ nLin, 000 PSAY STR0033 //"Numero de Bobinas Reveladas    .........................."
Endif

@ nLin, 061 PSAY PADL(Transform(nQtdRev, PesqPict("PB8", "PB8_REVELA")),17)
nLin ++  
@ nLin, 000 PSAY STR0023 //"Numero de Copias               .........................."
@ nLin, 061 PSAY PADL(Transform(nQtdCop, PesqPict("PB8", "PB8_REVELA")),17)
nLin += 2

@ nLin, 000 PSAY PADC(STR0024,78,"-")  //"OBSERVACIONES"
nLin ++

nLinha := MLCount( mObs, 78 )

If nLinha > 19
	nLinha := 19
EndIf 

For nA := 1 To nLinha
	@ nLin, 000 PSAY MemoLine( mObs, 78, nA )
	nLin+=1
Next nA

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ"±±
±±ºPrograma  ³ AjustaSX1ºAutor  ³Rodrigo Gomes       º Data ³  12/02/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria as perguntas no SX1                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Kodak                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

PutSx1( "KEXR81", "01",STR0025,STR0025,STR0025,"mv_ch1","D",8,0,0,"G","","","","",; //"Data ?"###"Data ?"###"Data ?"
"mv_par01","","","","","","","","","","","","","","","","")
PutSx1( "KEXR81", "02",STR0026,STR0026,STR0026,"mv_ch2","N",17,2,0,"G","","","","",; //"Valor Caixa"###"Valor Caixa"###"Valor Caixa"
"mv_par02","","","","","","","","","","","","","","","","")
PutSx1( "KEXR81", "03",STR0027,STR0027,STR0027,"mv_ch3","N",17,2,0,"G","","","","",; //"Bonificacao Caixa"###"Bonificacao Caixa"###"Bonificacao Caixa"
"mv_par03","","","","","","","","","","","","","","","","")
PutSx1( "KEXR81", "04",STR0028,STR0028,STR0028,"mv_ch4","N",17,2,0,"G","","","","",; //"Liqui. Caixa"###"Liqui. Caixa"###"Liqui. Caixa"
"mv_par04","","","","","","","","","","","","","","","","")
PutSx1( "KEXR81", "05",STR0029,STR0029,STR0029,"mv_ch5","C",03,0,0,"G","","","","",; //"Serie Fatura"###"Serie Fatura"###"Serie Fatura" 
"mv_par05","","","","","","","","","","","","","","","","")
PutSx1( "KEXR81", "06",STR0030,STR0030,STR0030,"mv_ch6","C",03,0,0,"G","","","","",; //"Serie Credito Fiscal"###"Serie Credito Fiscal"###"Serie Credito Fiscal"
"mv_par06","","","","","","","","","","","","","","","","")

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ"±±
±±ºPrograma  ³ KEXMEMO  ºAutor  ³Rodrigo Gomes       º Data ³  17/02/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de digitacao da observacao                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Kodak                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

Static Function KEXMEMO()

Local  aArea   := GetArea()
Local  nReg    := Recno()
Local  oCandlg
Local  lRetTela:= .F.
Local  lMotCan := .F. 
 
@ 173,111 To 340,407 Dialog oCandlg Title OemToAnsi(OemtoAnsi(STR0024)) //"Observaciones"
@ 3,4     To 51,140 Title OemToAnsi(OemtoAnsi(STR0024)) //"Observaciones"
@ 54,4    To 81,140
@ 13,9  Get mObs Size 123,32 MEMO Object oMemo
@ 61,63  BmpButton Type 1 Action  (lMotCan:=.T.,lRetTela:=.T.,Close(oCandlg))
@ 60,101 BmpButton Type 2 Action  (lMotCan:=.F.,lRetTela:=.T.,Close(oCandlg))
 
Activate Dialog oCandlg  CENTERED  Valid lRetTela
 
dbSelectArea("SL1")
dbSetOrder(1)
RestArea(aArea)
Dbgoto(nReg)
 
Return(lMotCan)