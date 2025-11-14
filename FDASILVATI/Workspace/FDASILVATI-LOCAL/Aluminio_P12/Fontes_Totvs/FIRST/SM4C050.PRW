#INCLUDE "SM4C050.ch"
#INCLUDE "SDIC.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM4C050  ³ Autor ³ Julio Cesar           ³ Data ³ 09/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Remitos de Saida                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM4C050()

Local cNomeDoc:= FieldDic("D2_REMITO",SD_FTITLE,"SD2")                                      
Local cTitulo := OemToAnsi(STR0001+cNomeDoc+STR0013)  //"Relacao de "+cNomeDoc+" de Saida"
Local cPerg   := "M4C050"
Local Tamanho := "M"
Local aPerg   := {}
Local nTamDoc := FieldDic("F2_DOC",SD_FSIZE,"SF2")
Local cNumDoc := ""

cNumDoc  := Padl(cNumDoc,nTamDoc,"Z")

Aadd(aPerg,{"M4C050","01","Produto de         ?","¨De Producto       ?","From Product       ?","mv_ch1","C",15,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M4C050","02","Produto ate        ?","¨A  Producto       ?","To Product         ?","mv_ch2","C",15,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M4C050","03","Data de            ?","¨De Fecha          ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","04","Data ate           ?","¨A  Fecha          ?","To Date            ?","mv_ch4","D",8,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","05","Lista os Itens     ?","¨Listar los Items  ?","List the items     ?","mv_ch5","N",1,0,1,"C"," ","mv_par05","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","06","Cliente de         ?","¨De Cliente        ?","From Customer      ?","mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M4C050","07","Cliente ate        ?","¨A  Cliente        ?","To Customer        ?","mv_ch7","C",6,0,0,"G"," ","mv_par07"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SA1"})
Aadd(aPerg,{"M4C050","08","De "+cNomeDoc+   " ?","De "+cNomeDoc+   " ?","From "+cNomeDoc+" ?","mv_ch8","C",nTamDoc,0,0,"G"," ","mv_par08"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","09","Ate "+cNomeDoc+  " ?","¨A "+cNomeDoc+   " ?","To  "+cNomeDoc+ " ?","mv_ch9","C",nTamDoc,0,0,"G"," ","mv_par09"," "," "," ",cNumDoc," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","10","De  Serie          ?","¨De Serie          ?","From Series        ?","mv_chA","C",3,0,0,"G"," ","mv_par10"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","11","Ate Serie          ?","¨A  Serie          ?","To Series          ?","mv_chB","C",3,0,0,"G"," ","mv_par11"," "," "," ","ZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C050","12","Do  TES            ?","¨De TES            ?","From TIO           ?","mv_chC","C",3,0,0,"G"," ","mv_par12"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SF4"})
Aadd(aPerg,{"M4C050","13","Ate TES            ?","¨A  TES            ?","To TIO             ?","mv_chD","C",3,0,0,"G"," ","mv_par13"," "," "," ","999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SF4"})
Aadd(aPerg,{"M4C050","14","Imprime Devolucoes ?","¨Impr. Devoluciones?","Print Returns      ?","mv_chE","N",1,0,2,"C"," ","mv_par14","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M4C050","15","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_chF","N",1,0,1,"C"," ","mv_par15","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
Aadd(aPerg,{"M4C050","16","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_chG","N",1,0,1,"C"," ","mv_par16","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Produto de                                       ³
//³ mv_par02 // Produto ate                                      ³
//³ mv_par03 // Data de                                          ³
//³ mv_par04 // Data ate                                         ³
//³ mv_par05 // Lista os itens da nota                           ³
//³ mv_par06 // Cliente de                                       ³
//³ mv_par07 // Cliente ate                             ³
//³ mv_par08 // Do  Remito                                       ³
//³ mv_par09 // Ate Remito                                       ³
//³ mv_par10 // De  Serie                                        ³
//³ mv_par11 // Ate Serie                                        ³
//³ mv_par12 // Do  Tes                                          ³
//³ mv_par13 // Ate Tes                                          ³
//³ mv_par14 // Imprime devolucoes                               ³
//³ mv_par15 // Qual moeda                                       ³
//³ mv_par16 // Outras moedas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
wnRel:= SetPrint("SM4C050",cTitulo,cPerg,Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| SM4C050Imp(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)

EndPrint()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM4C050Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM4C050Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM4C050Imp(lEnd,cTitulo,wnRel,Tamanho)

If mv_par05 == 2
	ImpSintet(@lEnd,cTitulo,wnRel,Tamanho)
Else
	ImpAnalit(@lEnd,cTitulo,wnRel,Tamanho)
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpSintet³ Autor ³ Julio Cesar           ³ Data ³ 09/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os Remitos sem os Itens 	                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprSintet(Void)                               	   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C050.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImpSintet(lEnd,cTitulo,wnRel,Tamanho)

Local cCabec1    := " "
Local cCabec2    := " "
Local nLin       := 080
Local cNomeprog  := "SM4C050"
Local nTotGeral  := 0
Local nValMerc   := 0
Local lOper      := .T.  
Local nMoeda     := 1
Local cNumDoc    := ""
Local cSerDoc    := ""
Local nDecs      := MsDecimais(Str(mv_par15,1))
Local nTotRemNor := 0
Local nTotRemDev := 0
Local cNomeDoc   := FieldDic("D2_REMITO",SD_FTITLE,"SD2")                                      
Private cFilSF2  := ""
Private cFilSD2  := ""
Private cFilSF1  := ""
Private cFilSD1  := ""

cCabec1:= OemToAnsi(STR0002) //"NUMERO         SER  DATA      CLIENTE                                           TOTAL MERCADORIA   DOCUMENTO      SERIE  TIPO"
cCabec2:= " "

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUMERO         SER  DATA      CLIENTE                                           TOTAL MERCADORIA   DOCUMENTO      SERIE  TIPO
//XXXXXXXXXXXXX  XXX  99/99/99  XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99,999,999,999.99  XXXXXXXXXXXXX  XXX    XXXXXXXXXX

DbSelectArea("SA1")
DbSetOrder(1)
		
DbselectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD2")
DbSetOrder(1)

DbselectArea("SF2")
DbSetOrder(1)
SF2->(DbSeek(xFilial("SF2")+mv_par08,.T.)) // Nota + Serie

SetRegua(RecCount()) // Total de Elementos da regua

cFilSF2 := xFilial("SF2")
While SF2->F2_FILIAL == cFilSF2 .And. SF2->(!Eof()) .And. SF2->F2_DOC <= mv_par09
	IncRegua()				// Incrementa a regua
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0003) //"CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif

	If SF2->F2_SERIE < mv_par10 .Or. SF2->F2_SERIE > mv_par11
		SF2->(DbSkip())
		Loop
	Endif

	If SF2->F2_EMISSAO < mv_par03 .Or. SF2->F2_EMISSAO > mv_par04
		SF2->(DbSkip())
		Loop
	EndIf

	If SF2->F2_PESSOA < mv_par06 .Or. SF2->F2_PESSOA > mv_par07
		SF2->(DbSkip())
		Loop
	EndIf

  	If SF2->F2_TIPO != "4"
    	SF2->(dbSkip())
		Loop
  	EndIf       
    
   	nMoeda := Max(Val(SF2->F2_MOEDA),1)
	If mv_par16 == 2
    	If nMoeda != mv_par15
        	SF2->(dbSkip())
            Loop
		EndIf
  	EndIf              

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 56
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)
		nLin++
	Endif

	nValMerc := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incluido para acumular valores considerando parametros  	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD2")
	dbSetOrder(1)
	If DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO)
		cNotAnt := SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO
		cFilSD2 := xFilial("SD2")
		While SD2->D2_FILIAL == cFilSD2 .And. !Eof() .And. ;
		      cNotAnt == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO
			If lEnd
				@PROW()+1,001 PSAY OemToAnsi(STR0003) //"CANCELADO PELO OPERADOR"
				loper:= .F.
				Exit
			Endif

			IF SD2->D2_PESSOA < mv_par06 .Or. SD2->D2_PESSOA > mv_par07
				SD2->(DbSkip())
				Loop
			Endif

			If SD2->D2_CODPROD < mv_par01 .Or. SD2->D2_CODPROD > mv_par02
				SD2->(DbSkip())
				Loop
			Endif

			If SD2->D2_DTDIGIT < mv_par03 .Or. SD2->D2_DTDIGIT > mv_par04
				SD2->(DbSkip())
				Loop
			Endif

			If SD2->D2_TES < mv_par12 .Or. SD2->D2_TES > mv_par13
				SD2->(DbSkip())
				Loop
			EndIf	
		    
			nValMerc := nValMerc + Round(xMoeda(SD2->D2_TOTAL,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs);
	                    - Round(xMoeda(SD2->D2_VALDESC,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)	           	         	           
		
			cNumDoc := D2_REMITO
			cSerDoc := D2_SERIREM
			
			dbSelectArea("SD2")
			DbSkip()
		End
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a linha do remito                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@nLin,000 PSAY SF2->F2_DOC
	@nLin,015 PSAY SF2->F2_SERIE
	@nLin,020 PSAY SF2->F2_EMISSAO
	@nLin,030 PSAY SF2->F2_PESSOA
		
	SA1->(DbSeek(xFilial("SA1")+SF2->F2_PESSOA))
	@nLin,037 PSAY SA1->A1_NOME

	@nLin,080 PSAY nValMerc Picture PesqPict("SD2","D2_TOTAL")
    
	//Funcao que pesquisa se foi gerada alguma factura para o remito...
	PesqFact(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,@cNumDoc,@cSerDoc)	

	If Empty(cNumDoc)
		cNumDoc := Replicate("-",FieldDic("D2_DOC",SD_FSIZE,"SD2"))
		cSerDoc := Replicate("-",FieldDic("D2_SERIE",SD_FSIZE,"SD2"))
	EndIf

	@nLin,099 PSAY cNumDoc
	@nLin,114 PSAY cSerDoc
	@nLin,121 PSAY STR0014 //"Normal"

	nLin++
  	nTotGeral := nTotGeral + nValMerc 
  	nTotRemNor+= nValMerc 	  	

	dbSelectArea("SF2")
	DbSkip()
EndDo

If lOper .And. mv_par14 == 1
	nLin++	
	@nLin,000 PSAY STR0017+cNomeDoc+STR0018  //"Sub-Total "###" Normal : "
	@nLin,080 PSAY nTotRemNor Picture PesqPict("SF2","F2_VALMERC")
	nLin++
Endif

If mv_par14 == 1  //Imprime Devolucoes
	nLin++
	@nLin,000 PSAY STR0021 //"DEVOLUCOES"
	nLin++
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	DbselectArea("SF4")
	DbSetOrder(1)
	
	DbSelectArea("SD1")
	DbSetOrder(1)
	
	DbselectArea("SF1")
	DbSetOrder(1)
	SF1->(DbSeek(xFilial("SF1")+mv_par08,.T.)) // Nota + Serie
	
	SetRegua(RecCount()) // Total de Elementos da regua
	
	cFilSF1 := xFilial("SF1")
	While SF1->F1_FILIAL == cFilSF1 .And. SF1->(!Eof()) .And. SF1->F1_DOC <= mv_par09
		IncRegua()				// Incrementa a regua
		If lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0003) //"CANCELADO PELO OPERADOR"
			loper:= .F.
			Exit
		Endif
		
		If SF1->F1_SERIE < mv_par10 .Or. SF1->F1_SERIE > mv_par11
			SF1->(DbSkip())
			Loop
		Endif
		
		If SF1->F1_EMISSAO < mv_par03 .Or. SF1->F1_EMISSAO > mv_par04
			SF1->(DbSkip())
			Loop
		EndIf
		
		If SF1->F1_PESSOA < mv_par06 .Or. SF1->F1_PESSOA > mv_par07
			SF1->(DbSkip())
			Loop
		EndIf
		
		If SF1->F1_TIPO != "5"
			SF1->(dbSkip())
			Loop
		EndIf
		
		nMoeda := Max(Val(SF1->F1_MOEDA),1)
		If mv_par16 == 2
			If nMoeda != mv_par15
				SF1->(dbSkip())
				Loop
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e nova pagina           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 56
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)
			nLin++
		Endif
		
		nValMerc := 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incluido para acumular valores considerando parametros  	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SD1")
		dbSetOrder(1)
		If DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)
			cNotAnt := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO
			cFilSD1 := xFilial("SD1")
			While SD1->D1_FILIAL == cFilSD1 .And. !Eof() .And. ;
				  cNotAnt == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO
				If lEnd
					@PROW()+1,001 PSAY OemToAnsi(STR0003) //"CANCELADO PELO OPERADOR"
					loper:= .F.
					Exit
				Endif
				
				IF SD1->D1_PESSOA < mv_par06 .Or. SD1->D1_PESSOA > mv_par07
					SD1->(DbSkip())
					Loop
				Endif
				
				If SD1->D1_CODPROD < mv_par01 .Or. SD1->D1_CODPROD > mv_par02
					SD1->(DbSkip())
					Loop
				Endif
				
				If SD1->D1_DTDIGIT < mv_par03 .Or. SD1->D1_DTDIGIT > mv_par04
					SD1->(DbSkip())
					Loop
				Endif
				
				If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
					SD1->(DbSkip())
					Loop
				EndIf
				
				nValMerc := nValMerc + Round(xMoeda(SD1->D1_TOTAL,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs);
				- Round(xMoeda(SD1->D1_VALDESC,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
				
				cNumDoc := D1_REMITO
				cSerDoc := D1_SERIREM
				
				dbSelectArea("SD1")
				DbSkip()
			End
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime a linha do remito                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@nLin,000 PSAY SF1->F1_DOC
		@nLin,015 PSAY SF1->F1_SERIE
		@nLin,020 PSAY SF1->F1_EMISSAO
		@nLin,030 PSAY SF1->F1_PESSOA
		
		SA1->(DbSeek(xFilial("SA1")+SF1->F1_PESSOA))
		@nLin,037 PSAY SA1->A1_NOME
		
		@nLin,080 PSAY nValMerc Picture PesqPict("SD1","D1_TOTAL")
				
		If Empty(cNumDoc)
			cNumDoc := Replicate("-",FieldDic("D1_DOC",SD_FSIZE,"SD1"))
			cSerDoc := Replicate("-",FieldDic("D1_SERIE",SD_FSIZE,"SD1"))
		EndIf
		
		@nLin,099 PSAY cNumDoc
		@nLin,114 PSAY cSerDoc
		@nLin,121 PSAY STR0015 //"Devolucao"
		
		nLin++
		nTotGeral := nTotGeral + nValMerc
		nTotRemDev+= nValMerc
		
		dbSelectArea("SF1")
		DbSkip()
	EndDo
	
	If lOper 
		nLin++
		@nLin,000 PSAY STR0017+cNomeDoc+STR0019 //"Sub-Total "###" Devolucao : "
		@nLin,080 PSAY nTotRemDev Picture PesqPict("SF1","F1_VALMERC")
		nLin++
	Endif	
EndIf

If lOper
	nLin++
	@nLin,000 PSAY __PrtThinLine()
	nLin++
	@nLin,000 PSAY STR0004 //"T O T A L  G E R A L : "
	@nLin,080 PSAY nTotGeral Picture PesqPict("SD2","D2_TOTAL")
	nLin++
	@nLin,000 PSAY __PrtThinLine()
Endif

If nLin <> 80
	Roda()
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpAnalit³ Autor ³ Julio Cesar           ³ Data ³ 09/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os remitos com os itens				  	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpAnalit( Void )                              		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpAnalit(lEnd,cTitulo,wnRel,Tamanho)
          
Local cNomeDoc    := FieldDic("D2_REMITO",SD_FTITLE,"SD2")                                      
Local nFirst      := 0
Local nTotGeral   := 0
Local cCabec1     := OemToAnsi(STR0005) //"CODIGO DO MATERIAL  DESCRICAO                        CFO    TES  LOCAL  QUANTIDADE    VALOR UNITARIO  VALOR TOTAL        QTDE. CLAS."
Local cCabec2     := " "
Local cNomeProg   := "SM4C050"
Local loper		  := .T.
Local nValDesc    := 0
Local nTotDesco   := 0
Local cQuery	  := " "
Local cIndex 	  := CriaTrab("",.F.)
Local nIndex	  := 0
Local nLin        := 80
Local nMoeda      := 1
Local nValUnit    := 0
Local nValMerc    := 0
Local nTotal      := 0
Local cDocAnt     := ""
Local nDecs       := MsDecimais(Str(mv_par15,1))
Local nTotRemNor  := 0
Local nTotRemDev  := 0
Local nTotLiq     := 0

Private dDtDig    := CTOD("  /  /  ")
Private cFilSD2   := ""
Private cFilSD1   := ""
          
// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//CODIGO DO MATERIAL  DESCRICAO                        CFO    TES  LOCAL  QUANTIDADE    VALOR UNITARIO  VALOR TOTAL        QTDE. CLAS.
//XXXXXXXXXXXXXXXX    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXX  XXX  XX     999999999.99  999,999,999.99  99,999,999,999.99  999999999.99
DbSelectArea("SB1")
DbSetOrder(1)

Dbselectarea("SF2")
Dbsetorder(1)
                   
DbSelectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD2")
DbSetOrder(1)

cQuery 	+= "D2_DOC >= '"+mv_par08+"'.And.D2_DOC <= '"+mv_par09+"'"
cQuery	+= " .And. D2_SERIE>='"+mv_par10+"'.And.D2_SERIE<='"+mv_par11+"'.And."
cQuery 	+= "D2_CODPROD >= '"+mv_par01+"' .And. D2_CODPROD <= '"+mv_par02+"'.And."
cQuery 	+= "DTOS(D2_DTDIGIT)>='"+DTOS(mv_par03)+"'.And.DTOS(D2_DTDIGIT)<='"+DTOS(mv_par04)+"'.And."
cQuery 	+= "D2_FILIAL == '"+xFilial("SD2")+"'"

IndRegua("SD2",cIndex,IndexKey(),,cQuery)
nIndex := RetIndex("SD2")
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
xFilial("SD2")

SetRegua(RecCount())		// Total de Elementos da regua

cFilSD2 := xFilial("SD2")
While SD2->D2_FILIAL == cFilSD2 .And. SD2->(!Eof())
	IncRegua()			// Incrementa a Regua de processamento
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0003) //CANCELADO PELO OPERADOR
		loper:= .F.
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Cliente                                   	         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD2->D2_PESSOA < mv_par06 .Or. SD2->D2_PESSOA > mv_par07
		SD2->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Tes                  				 				 		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD2->D2_TES < mv_par12 .Or. SD2->D2_TES > mv_par13
		SD2->(DbSkip())
		Loop
	EndIf

	SF2->(DbSetOrder(3))
    If SF2->(DbSeek(xFilial("SF2")+SD2->D2_TIPO+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA))
    
	  	If SF2->F2_TIPO != "4" 
    		SD2->(dbSkip())
			Loop
	  	EndIf       
    
        nMoeda := Max(Val(SF2->F2_MOEDA),1)
        If mv_par16 == 2
        	If nMoeda != mv_par15
            	SD2->(dbSkip())
                Loop
            EndIf   
        EndIf
    EndIf              
	
	dDtDig   := SD2->D2_DTDIGIT
	nValDesc := 0
	cDocAnt  := SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_PESSOA + SD2->D2_TIPO
	nValMerc := 0
	
	cFilSD2 := xFilial("SD2")
	While SD2->D2_FILIAL == cFilSD2 .And. SD2->(!Eof()) .And. ;
		  SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO == cDocAnt
		If lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0003) //CANCELADO PELO OPERADOR
			loper:= .F.
			Exit
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a Faixa Do Codigo do Produto               		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_CODPROD < mv_par01 .Or. SD2->D2_CODPROD > mv_par02
			SD2->(DbSkip())
			Loop
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a Faixa De Data de Digitacao               	     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_DTDIGIT < mv_par03 .Or. SD2->D2_DTDIGIT > mv_par04
			SD2->(DbSkip())
			Loop
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Tes                  				 				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_TES < mv_par12 .Or. SD2->D2_TES > mv_par13
			SD2->(DbSkip())
			Loop
		EndIf		          
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e nova pagina                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 56
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,Tamanho)
			If nFirst != 0
				nLin++
			EndIf
		Endif
		
		If nFirst == 0
			nFirst := 1
			ImprRem(@nLin)
			nLin++
		Endif

		@nLin,000 PSay SD2->D2_CODPROD
		
		If SB1->(DbSeek(xFilial("SB1")+SD2->D2_CODPROD))
			@nLin,020 PSAY SubStr(SB1->B1_DESCRI,1,29)
		Endif
		
	   	nValUnit  := Round(xMoeda(SD2->D2_PRCUNI,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)
	   	nTotal    := Round(xMoeda(SD2->D2_TOTAL,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)
	    nValDesc  += Round(xMoeda(SD2->D2_VALDESC,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)
		nTotDesco += Round(xMoeda(SD2->D2_VALDESC,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)
		
		@nLin,053 PSAY SD2->D2_CFOP
		@nLin,060 PSAY SD2->D2_TES
		@nLin,066 PSAY SD2->D2_LOCAL
		@nLin,069 PSAY SD2->D2_QUANT   Picture PesqPict("SD2","D2_QUANT")
		@nLin,086 PSAY nValUnit        Picture Pesqpict("SD2","D2_PRCUNI")
		@nLin,101 PSAY nTotal          Picture Pesqpict("SD2","D2_TOTAL") 
		@nLin,117 PSAY SD2->D2_QTDCLAS Picture Pesqpict("SD2","D2_QTDCLAS")
		nLin++
		
	   	nValMerc   += Round(xMoeda(SD2->D2_TOTAL,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)
	   	nTotLiq    := Round(xMoeda(SD2->D2_TOTAL,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs);
		             - Round(xMoeda(SD2->D2_VALDESC,nMoeda,mv_par15,SF2->F2_EMISSAO,nDecs+1),nDecs)
	   	nTotGeral  += nTotLiq
        nTotRemNor += nTotLiq	   	
				
		SD2->(DbSkip())
	EndDo
	nFirst   := 0

    nLin++
	SF2->(DbSeek(xFilial("SF2")+cDocAnt))	
	@nLin,058 PSAY OemToAnsi(STR0006) //"DESC.:"
	@nLin,067 PSAY nValDesc Picture PesqPict("SF2","F2_VALDESC")
	@nLin,096 PSAY OemToAnsi(STR0007+Upper(cNomeDoc)+":") //"TOTAL "
	@nLin,115 PSAY nValMerc Picture PesqPict("SF2","F2_VALMERC")
	nLin++
	@nLin,000 PSAY __PrtThinLine()
EndDo
    
If lOper .And. mv_par14 == 1
	nLin  := nLin+2
	@nLin,000 PSAY STR0017+cNomeDoc+STR0018  //"Sub-Total "###" Normal : "
	@nLin,115 PSAY nTotRemNor Picture PesqPict("SF2","F2_VALMERC")
	nLin  := nLin+3
Endif

dbSelectArea("SD2")
RetIndex("SD2")

If File(cIndex+OrdBagExt())
	Ferase(cIndex+OrdBagExt())
Endif

If mv_par14 == 1  //Imprime Devolucoes
	cIndex 	   := CriaTrab("",.F.)
	cQuery	   := " "
	nValMerc   := 0
	nValDesc   := 0
	nTotDesc   := 0
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	
	Dbselectarea("SF1")
	Dbsetorder(1)
	
	DbSelectArea("SF4")
	DbSetOrder(1)
	
	DbSelectArea("SD1")
	DbSetOrder(1)
	
	cQuery 	+= "D1_DOC >= '"+mv_par08+"'.And.D1_DOC <= '"+mv_par09+"'"
	cQuery	+= " .And. D1_SERIE>='"+mv_par10+"'.And.D1_SERIE<='"+mv_par11+"'.And."
	cQuery 	+= "D1_CODPROD >= '"+mv_par01+"' .And. D1_CODPROD <= '"+mv_par02+"'.And."
	cQuery 	+= "DTOS(D1_DTDIGIT)>='"+DTOS(mv_par03)+"'.And.DTOS(D1_DTDIGIT)<='"+DTOS(mv_par04)+"'"
	cQuery 	+= "D1_FILIAL == '"+xFilial("SD1")+"'"
	
	IndRegua("SD1",cIndex,IndexKey(),,cQuery)
	nIndex := RetIndex("SD1")
	#IFNDEF TOP
		DbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	DbSetOrder(nIndex+1)
	xFilial("SD2")
	
	SetRegua(RecCount())		// Total de Elementos da regua

	cFilSD1 := xFilial("SD1")	
	While SD1->D1_FILIAL == cFilSD1 .And. SD1->(!Eof())
		IncRegua()			// Incrementa a Regua de processamento
		If lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0003) //CANCELADO PELO OPERADOR
			loper:= .F.
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Cliente                                   	         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_PESSOA < mv_par06 .Or. SD1->D1_PESSOA > mv_par07
			SD1->(DbSkip())
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Tes                  				 				 		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
			SD1->(DbSkip())
			Loop
		EndIf
		
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			
			If SF1->F1_TIPO != "5"
				SD1->(dbSkip())
				Loop
			EndIf
			
			nMoeda := Max(Val(SF1->F1_MOEDA),1)
			If mv_par16 == 2
				If nMoeda != mv_par15
					SD1->(dbSkip())
					Loop
				EndIf
			EndIf
		EndIf
		
		dDtDig   := SD1->D1_DTDIGIT
		nValDesc := 0
		cDocAnt  := SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO
		nValMerc := 0
		
		cFilSD1 := xFilial("SD1")
		While SD1->D1_FILIAL == xFilial("SD1") .And. SD1->(!Eof()) .And. ;
			  SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO == cDocAnt
			If lEnd
				@PROW()+1,001 PSAY OemToAnsi(STR0003) //CANCELADO PELO OPERADOR
				loper:= .F.
				Exit
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a Faixa Do Codigo do Produto               		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD1->D1_CODPROD < mv_par01 .Or. SD1->D1_CODPROD > mv_par02
				SD1->(DbSkip())
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a Faixa De Data de Digitacao               	     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD1->D1_DTDIGIT < mv_par03 .Or. SD1->D1_DTDIGIT > mv_par04
				SD1->(DbSkip())
				Loop
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Tes                  				 				 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
				SD1->(DbSkip())
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se e nova pagina                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 56
				nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,Tamanho)
				If nFirst != 0
					nLin++
				EndIf
			Endif
			
			If nFirst == 0
				nFirst := 1
				ImprRemDev(@nLin)
				nLin++
			Endif
			
			@nLin,000 PSay SD1->D1_CODPROD
			
			If SB1->(DbSeek(xFilial("SB1")+SD1->D1_CODPROD))
				@nLin,020 PSAY SubStr(SB1->B1_DESCRI,1,29)
			Endif
			
			nValUnit  := Round(xMoeda(SD1->D1_PRCUNI,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
			nTotal    := Round(xMoeda(SD1->D1_TOTAL,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
			nValDesc  += Round(xMoeda(SD1->D1_VALDESC,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
			nTotDesco += Round(xMoeda(SD1->D1_VALDESC,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
			
			@nLin,053 PSAY SD1->D1_CFOP
			@nLin,060 PSAY SD1->D1_TES
			@nLin,066 PSAY SD1->D1_LOCAL
			@nLin,069 PSAY SD1->D1_QUANT   Picture PesqPict("SD1","D1_QUANT")
			@nLin,086 PSAY nValUnit        Picture Pesqpict("SD1","D1_PRCUNI")
			@nLin,101 PSAY nTotal          Picture Pesqpict("SD1","D1_TOTAL")
			@nLin,117 PSAY SD1->D1_QTDCLAS Picture Pesqpict("SD1","D1_QTDCLAS")
			nLin++
			
			nValMerc   += Round(xMoeda(SD1->D1_TOTAL,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
			nTotLiq    := Round(xMoeda(SD1->D1_TOTAL,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs);
			- Round(xMoeda(SD1->D1_VALDESC,nMoeda,mv_par15,SF1->F1_EMISSAO,nDecs+1),nDecs)
			nTotGeral  += nTotLiq
			nTotRemDev += nTotLiq
			
			SD1->(DbSkip())
		EndDo
		nFirst   := 0
		
		If nValMerc > 0
			nLin++
			SF1->(DbSeek(xFilial("SF1")+cDocAnt))
			@nLin,058 PSAY OemToAnsi(STR0006) //"DESC.:"
			@nLin,067 PSAY nValDesc Picture PesqPict("SF1","F1_VALDESC")
			@nLin,096 PSAY OemToAnsi(STR0007+Upper(cNomeDoc)+":") //"TOTAL "
			@nLin,115 PSAY nValMerc Picture PesqPict("SF1","F1_VALMERC")
			nLin++
			@nLin,000 PSAY __PrtThinLine()
		Endif
	EndDo
	
	If lOper 
		nLin  := nLin+2
		@nLin,000 PSAY STR0017+cNomeDoc+STR0019 //"Sub-Total "###" Devolucao : "
		@nLin,115 PSAY nTotRemDev Picture PesqPict("SF1","F1_VALMERC")
		nLin++
	Endif
	
	dbSelectArea("SD1")
	RetIndex("SD1")
	
	If File(cIndex+OrdBagExt())
		Ferase(cIndex+OrdBagExt())
	Endif	
EndIf

If (nTotGeral > 0) .and. lOper
	nLin+=2
	If nLin > 58
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)
		nLin++
	Endif	
	nLin++
	@nLin,000 PSAY __PrtThinLine()
	nLin++		
	@nLin,000 PSAY OemToAnsi(STR0008) //"T O T A L  G E R A L --> "
	@nLin,115 PSAY nTotGeral Picture PesqPict("SF2","F2_VALMERC")
	nLin++
	@nLin,000 PSAY __PrtThinLine()		
Endif

If nLin <> 80
	Roda()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImprRem  ³ Autor ³ Julio Cesar           ³ Data ³ 09/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Corpo do Remito Normal		  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprRem(ExpN1)                  		             	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Posicao da Linha         		             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function ImprRem(nLin)

Local cNumDoc := ""
Local cSerDoc := ""

DbSelectArea("SA1")
DbSetOrder(1)

//Funcao que pesquisa se foi gerada alguma facura para o remito...
PesqFact(SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_PESSOA,@cNumDoc,@cSerDoc)	

If Empty(cNumDoc)
	cNumDoc := Replicate("-",FieldDic("D2_DOC",SD_FSIZE,"SD2"))
	cSerDoc := Replicate("-",FieldDic("D2_SERIE",SD_FSIZE,"SD2"))
EndIf
          
// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUMERO: XXXXXXXXXXXXX XXX  EMISSAO: 99/99/99  CLIENTE   : XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  DOCTO: XXXXXXXXXXXXX XXX     
//TIPO  : XXXXXXXXXX
nLin++
@nLin,000 PSAY OemToAnsi(STR0009)+SD2->D2_DOC+" "+SD2->D2_SERIE //"NUMERO: "
@nLin,027 PSAY OemToAnsi(STR0010)+Dtoc(SD2->D2_EMISSAO) //"EMISSAO: "
SA1->(DbSeek(xFilial("SA1")+SD2->D2_PESSOA))
@nLin,046 PSAY OemToAnsi(STR0011)+SD2->D2_PESSOA+" "+SA1->A1_NOME //"CLIENTE   : "
@nLin,111 PSAY OemToAnsi(STR0012)+cNumDoc+" "+cSerDoc //"DOCTO: "
nLin++
@nLin,000 PSAY STR0016+STR0014 //"TIPO  : "###"Normal"

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PesqFact ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Corpo da Nota 				  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PesqFact(ExpC1,ExpC2,ExpC3,ExpC4,ExpC4)              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Numero do Remito         		             	  ³±± 
±±³          ³ ExpC2 - Serie do Remito         		             	      ³±± 
±±³          ³ ExpC3 - Codigo do Cliente       		             	      ³±±
±±³          ³ ExpC4 - Numero da Nota         		             	      ³±± 
±±³          ³ ExpC5 - Serie da Nota         		             	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PesqFact(cNumRem,cSerRem,cPessoa,cNumDoc,cSerDoc)

Local aDadosFact := {}
Local aAreaSD2   := SD2->(GetArea())
Local cDocAnt    := ""
Local nPos       := 0
Private cFilSD2  := ""
                 
dbSelectArea("SD2")
dbSetOrder(5)
If dbSeek(xFilial("SD2")+"1"+cPessoa)
	cFilSD2 := xFilial("SD2")
	While SD2->D2_FILIAL == cFilSD2 .And. !Eof() .and. "1"+cPessoa == D2_TIPO+D2_PESSOA
		If ((D2_DOC+D2_SERIE <> cDocAnt) .and. !Empty(D2_REMITO))
			AAdd(aDadosFact,{D2_REMITO+D2_SERIREM,D2_DOC,D2_SERIE})
		EndIf
		cDocAnt := D2_DOC+D2_SERIE					
		dbSkip()
	End
EndIf

//Ordena o array pelo numero e serie do remito...
aSort(aDadosFact,,,{|x,y| x[1] < y[1]})          

//Pesquisa se existe alguma factura para o remito...
If (nPos:=aScan(aDadosFact,{|x| Upper(x[1])==Upper(cNumRem+cSerRem)})) > 0
	cNumDoc := aDadosFact[nPos][02]
	cSerDoc := aDadosFact[nPos][03]
Else
	cNumDoc := ""
	cSerDoc := ""
EndIf

RestArea(aAreaSD2)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ImprRemDev³ Autor ³ Fernando Machima      ³ Data ³ 07/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Corpo do Remito Devolucao  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprRemDev(ExpN1)               		             	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Posicao da Linha         		             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function ImprRemDev(nLin)

Local cNumDoc := ""
Local cSerDoc := ""
Local cNomeDoc:= FieldDic("D1_REMITO",SD_FTITLE,"SD1")                                      

DbSelectArea("SA1")
DbSetOrder(1)

cNumDoc := SD1->D1_REMITO
cSerDoc := SD1->D1_SERIREM

If Empty(cNumDoc)
	cNumDoc := Replicate("-",FieldDic("D1_DOC",SD_FSIZE,"SD1"))
	cSerDoc := Replicate("-",FieldDic("D1_SERIE",SD_FSIZE,"SD1"))
EndIf
          
// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUMERO: XXXXXXXXXXXXX XXX  EMISSAO: 99/99/99  CLIENTE   : XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  DOCTO: XXXXXXXXXXXXX XXX     
//TIPO  : XXXXXXXXXX
nLin++
@nLin,000 PSAY OemToAnsi(STR0009)+SD1->D1_DOC+" "+SD1->D1_SERIE //"NUMERO: "
@nLin,027 PSAY OemToAnsi(STR0010)+Dtoc(SD1->D1_EMISSAO) //"EMISSAO: "
SA1->(DbSeek(xFilial("SA1")+SD1->D1_PESSOA))
@nLin,046 PSAY OemToAnsi(STR0011)+SD1->D1_PESSOA+" "+SA1->A1_NOME //"CLIENTE   : "
@nLin,104 PSAY cNomeDoc+STR0020+cNumDoc+" "+cSerDoc  //" Orig:"
nLin++
@nLin,000 PSAY STR0016+STR0015 //"TIPO  : " //"Devolucao"

Return .T.
