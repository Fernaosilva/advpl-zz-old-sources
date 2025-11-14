#INCLUDE "Rwmake.ch"
#INCLUDE "DIRECTRY.ch"
#INCLUDE "KEXR670.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ KEXR670    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Nota Fiscal Aglutina ou NF de uma venda no      ³ ±±
±±³          ³ Mexico.																		 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso      ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ NFMexico   ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Nota Fiscal de Saida                            ³ ±±
±±³          ³ Esta rotina de Impressao Funciona com base no Arquivo SF2    ³ ±±
±±³          ³ e o Arquivo configurador de Nota Fiscal.                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso      ³ Kodak                                                        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Observac ³ Criar as variaveis cAliasF2 e cAliasD2 para possibilitar     ³ ±±
±±³          ³ utilizar arquivos de trabalho no lugar do SF2 e SD2          ³ ±±
±±³          ³ Fabio - 18/05/2001                                           ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFMexico(cNumNota,aDados,cArqEnt,cF2Alias,cD2Alias)

Local  li          := 0
Local  lRet        := .t.
Local  nY					//Controle de For
Private cAliasF2	
Private cAliasD2  
Private ItensProd  := {}
Private ItensServ  := {}
Private xBuffer    := ""
Private nHdlBco    := 0
Private nLinha     := 0
Private nCol       := 0 
Private nTam       := 0
Private nDec       := 0  
Private cDesc      := ""
Private cConteudo  := "" 
Private nLidos     := 0
Private nTamArq    := 0
Private xConteudo  
Private cConteImp  := ""
Private aSinal     := {}
Private cCodSin    := GetMv("MV_SINAPRO")
Private cNumNotaT 
Private cSerieT   
Private cCliNota  
Private cLojNota  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³variaveis private que podem ser utilizadas pelo configurador de Notas Fiscais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDUPLICATAS :={}      
Private cNOTAFISCAL 
Private nBruProd    := 0
Private nBruServ    := 0
Private nLiqProd    := 0
Private nLiqServ    := 0
Private nAliqISS
Private nSinalEnv   := 0
Private nSinalIVA   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColProd    := {}                       // Numero de Colunas Impressao do Produto
Private aColServ    := {}                       // Numero de Colunas Impressao do Servico 
Private aColInsc    := {}                       // Inscricao Estadual
Private aColVIss    := {}                       // Valor de Iss
Private aColTServ   := {}                       // Total de Servicos.
Private aTamNF      := {}								 // Tamanho da Nota Fiscal em Linhas

Private lColInsc    :=.T.
Private lColVIss    :=.T.
Private lColTServ   :=.T.
Private lTamNF      :=.T.

cF2Alias    := IIF( cF2Alias == NIL , "SF2" , cF2Alias )
cD2Alias    := IIF( cD2Alias == NIL , "SD2" , cD2Alias )
cAliasF2	   := cF2Alias
cAliasD2    := cD2Alias
cNumNotaT   := (cAliasF2)->F2_DOC
cSerieT     := (cAliasF2)->F2_SERIE
cCliNota    := (cAliasF2)->F2_CLIENTE
cLojNota    := (cAliasF2)->F2_LOJA
cNOTAFISCAL :=cNumNota       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma os produtos e servicos para guardar nas variaveis : nBruProd, nLiqProd, nBruServ, nLiqServ,nAliqISS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SF2ProSer()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivo com as configuracoes da Nota Fiscal                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdlBco:=FOPEN(cArqEnt,0+64)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona os Arquivos                                                    ³
//³e Interessante posiconar o maximo possivel de arquivos.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Cadastro de CLientes
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1") + cCliNota+cLojNota)


// Cadastro de Itens da Nota Fiscal
dbSelectArea(cAliasD2)
dbSetOrder(3)
//No xFilial() e necessario utilizar o arquivo "SD2"
dbSeek(xFilial("SD2") + cNumNotaT+cSerieT+cCliNota+cLojNota)

// Cadastro de Tes
dbSelectArea("SF4")
dbSetOrder(1)
dbSeek(xFilial("SF4") + (cAliasD2)->D2_TES )

// Condicoes de Pagamento
dbSelectArea("SE4")
dbSetOrder(1)
dbSeek( xFilial("SE4") + (cAliasF2)->F2_COND )

// Cadastro de Transportadora
dbSelectArea("SA4")
dbSetOrder(1)
dbSeek( xFilial("SA4") + (cAliasF2)->F2_TRANSP)

// Cadastro de Vendedores
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek( xFilial("SA3") + (cAliasF2)->F2_VEND1 )

// Cadastro de Duplicatas
dbSelectArea("SE1")
dbSetOrder(1)
DbSeek(xFilial("SE1")+cSerieT+cNumNotaT)
While !SE1->(Eof()) .AND. SE1->E1_FILIAL == xFilial("SE1")  .AND. SE1->E1_PREFIXO == cSerieT .AND. SE1->E1_NUM == cNumNotaT
	If SE1->E1_EMISSAO == SL1->L1_EMISSAO
		AADD(aDUPLICATAS,{E1_NUM,E1_PARCELA,E1_TIPO,DTOC(E1_VENCREA),E1_VALOR,DTOC(E1_VENCTO),E1_MOEDA,E1_VLRREAL})
	EndIf      
      SE1->(DBSKIP())
Enddo
For nY := 1 to 20
    AADD(aDUPLICATAS,{SPACE(6),SPACE(1),SPACE(2),SPACE(10),0,SPACE(10),1,0})
Next nY
dbSelectArea("SE1")
dbSetOrder(1)
DbSeek(xFilial("SE1")+cSerieT+cNumNotaT)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa rotina de Impressao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nLastKey == 27
   Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAliasF2 )

SetPrc(0,0)
@ 00,00 pSay chr(15)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le Arquivo de Parametrizacao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O arquivo esta gravado na seguinte ordem      ³
//³Define CHR[5] Paramtetros                     ³
//³       CHR[1] Cabecalhoos                     ³
//³       CHR[2] Produtos                        ³
//³       CHR[4] Servicos                        ³
//³       CHR[3] Rodape                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nLidos:=0
FSEEK(nHdlBco,0,0)
nTamArq:=FSEEK(nHdlBco,0,2)
FSEEK(nHdlBco,0,0)
	
While nLidos <= nTamArq
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tipo qual registro foi lido                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xBuffer:=Space(117)
	FREAD(nHdlBco,@xBuffer,117)
	
	cDesc     := SubStr(xBuffer,02,25)
	nLinha    := Val(SubStr(xBuffer,27,3))
	nCol      := Val(SubStr(xBuffer,30,3))
	nTam      := Val(SubStr(xBuffer,33,3))
	cConteudo := SubStr(xBuffer,36,80)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa Validados                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SubStr(xBuffer,1,1) # CHR(5)
		
		If len(aDados)#0                       // Verifica se houve sustituicao
			For  NY:= 1 TO len(Adados) 
              // Kexr600 e Kexr620 e Kexr670
    	        lRet:=.t. // E para subistituir sempre.
		  	     If "INSCR" $ aDados[NY][2] .AND. "INSCR" $ cConteudo 
		  	        // Testo a Ocorrencia de Inscrm
			  	     If ("INSCRM" $ aDados[NY][2] .AND. "INSCRM" $ cConteudo)
			  	        lRet:=.t.                
			  	        // Neste if ja sei que inscrm nao pode ocorrer pois somente
			  	        // resta a opcao de inscr   
			  	     ElseIF  ("INSCRM" $ aDados[NY][2] .OR. "INSCRM"  $ cConteudo)
			  	        lRet:=.f.
			  	     Endif 
	       	  Endif      

				  cConteudo:= IIf(lRET,StrTran(cConteudo,aDados[NY][2],aDados[NY][1]),cConteudo)
			
			Next NY
		Endif
		
		If !fa150Orig( cConteudo )           // Verifica se conteudo esta correto
			nLidos+=117
			Loop
		Endif
		
		cConteImp := &cConteudo                // Se Caracter ajusta o Tamanho
		If  ValType(xConteudo)="C"
			cConteImp:=Substr(cConteImp,1,nTam)
		Endif
		
		If nLinha == 0 .AND. nCol == 0 .AND. nTam == 0
			nLidos+=117
			Loop
		Endif
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia Processo de Impressao                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case SubStr(xBuffer,1,1) == CHR(5)  // Parametros
			
			Do case
				Case nTam  = 1
					aColServ := RetAsCol(cConteudo)      // Numero de Colunas Impressao do Servico
				Case  nTam  = 2
					aColProd := RetAsCol(cConteudo)      // Numero de Colunas Impressao do Produto				
				Case nTam  = 3
					aColInsc := RetAsCol(cConteudo)      // Inscricao Estadual
				Case nTam  = 4
					aColVIss := RetAsCol(cConteudo)      // Valor de Iss
				Case nTam  = 5
					aColTServ:= RetAsCol(cConteudo)      // Total de Servicos.
				Case nTam =  6
					aTamNF   := RetAsCol(cConteudo)		  // Tamanho da Nota Fiscal em Linhas	
			Endcase
			
		Case SubStr(xBuffer,1,1) == CHR(1)  // Imprime o Cabecalho
			
			@ nLinha,nCol pSay cConteImp
			
		Case SubStr(xBuffer,1,1) == CHR(2)  // Produtos
			
			aadd(ItensProd,{nLinha,nCol,nTam,cConteudo})
			
		Case SubStr(xBuffer,1,1) == CHR(4)  // Servicos
			
			aadd(ItensServ,{nLinha,nCol,nTam,cConteudo})
			
		Case SubStr(xBuffer,1,1) == CHR(3)
		
			If len(ItensProd)#0
				ImprSaida("Produto",ItensProd)  // Imprime Produtos da Nota Fiscal
			Endif
			ItensProd:={}
			
			if len(ItensServ)#0 .AND. len(ItensProd)=0
				ImprSaida("Servico",ItensServ)  // Imprime Servicos da Nota Fiscal
			Endif
			ItensServ:={}
         
			If len(ItensProd) == 0 .AND. len(ItensServ) == 0
				// Avalia a linha para Impressao dos parametros
				ImprParam(nLinha,.F.,.f.)					
			EndIf
			
			@ nLinha,nCol pSay cConteImp         //Imprime o Rodape da Nota
			
	EndCase
	
	If SubStr(xBuffer,1,1) # CHR(5) .AND. Len(ItensServ) == 0 .AND. Len(Itensprod) == 0	
		// Avalia a linha para Impressao dos parametros
		ImprParam(nLinha,.F.,.f.)		
   EndIf
   
	nLidos+=117
	Loop
	
Enddo

ImprParam(nLinha,.T.,.f.)
SetPrc(0,0)
@ 00,00 pSay chr(18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os Arquivos ASC II                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FCLOSE(nHdlBco)

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ ImprSaida  ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime os itens da nota fiscal de Saida                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function   ImprSaida(cProSer,aMatriz) 

//Local cProSer
//Local aMatriz 
Local nLinha := aMatriz[1,1]
Local aColGrupo:=IF(cProSer="Produto",aClone(aColProd),aClone(aColServ))
Local ny     :=0
Local nz     :=0
Local lVoltaFor := .F.            
Private CtImp                      

If Len(aColGrupo) = 0
   aadd(aColGrupo,1)
Endif   

If cPaisLoc == "MEX" 		//Mexico
	DbSelectArea(cAliasD2)
	DbSetOrder(3)
	
	If DbSeek(xFilial("SD2")+cNumNotaT+cSerieT+cCliNota+cLojNota)
                Do While !(cAliasD2)->(Eof()) .AND. (cAliasD2)->D2_FILIAL == xFilial("SD2")  .AND. ;
                        (alltrim((cAliasD2)->D2_DOC) == alltrim(cNumNotaT) .AND. alltrim((cAliasD2)->D2_SERIE) == alltrim(cSerieT))
			
       If cPaisLoc <> "BRA"	//Chile - Mexico - Venezuela
	     	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³ Verifica se o produto e referente a sinal abatido na venda   ³
	       //³ e nao emite na Nota Fiscal.                                  ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
               If Alltrim((cAliasD2)->D2_COD) == Alltrim(cCodSin) .AND. (cAliasD2)->D2_TOTAL < 0
	       	 DbSelectArea(cAliasD2)
	       	 DbSkip()
	       	 Loop
	       Endif
       EndIf

			
			For nz:= 1 to len(aColGrupo)
	        
				If lVoltaFor
					If nZ # 1
						nZ := nZ - 1
					Endif
					lVoltaFor := .F.
				EndIf
				
	/*  Nao e possivel posicionar o SL2, somente se o item do SL2 for gravado no SD2
				// Itens da Nota Fiscal
				// Nao foi posicionado SL1 e SL2 em funcao de quebra de notas
				dbSelectArea("SL2")
				dbSetOrder(3)
                                dbSeek(xFilial("SL2") + (cAliasD2)->D2_SERIE + (cAliasD2)->D2_DOC + (cAliasD2)->D2_COD)
	*/			
	
				// Cadastro de Produtos
				dbSelectArea("SB1")
				dbSetOrder(1)
                                dbSeek(xFilial("SB1") + (cAliasD2)->D2_COD)
				
				// Cadastro de Precos de Produtos
				dbSelectArea("SB0")
				dbSetOrder(1)
                                dbSeek(xFilial("SB0") + (cAliasD2)->D2_COD)
				
				// Cadastro de Tes
				dbSelectArea("SF4")
				dbSetOrder(1)
                                dbSeek( xFilial("SF4") + (cAliasD2)->D2_TES )
			
				// Cadastro de Pedido de Venda
				dbSelectArea("SC5")
				dbSetOrder(1)
                                dbSeek(xFilial("SC5") + (cAliasD2)->D2_PEDIDO)
				
				// Cadastro de Itens do Pedido de Venda
				dbSelectArea("SC6")
				dbSetOrder(1)
                                dbSeek(xFilial("SC6") + (cAliasD2)->D2_PEDIDO + (cAliasD2)->D2_ITEMPV)
				
                                If  !Empty((cAliasD2)->D2_ENVELO)
				
	/*		Nao e possivel posicionar o PA2 pelo SD2 somente pelo SL2		
					// Cadastro de itens do Envelope
					dbSelectArea("PA2")
					dbSetOrder(1)
					dbSeek(xFilial("PA2")+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV+SL2->L2_PA2ITEM)
	*/
					
					// Cadastro do Cabecalho do Envelope
					dbSelectArea("PA1")
					dbSetOrder(1)
                                        dbSeek(xFilial("PA1")+(cAliasD2)->D2_ENVELO+(cAliasD2)->D2_CLIENV+(cAliasD2)->D2_LOJENV)
					
				Endif
				
				if (cProSer = "Produto" .AND. SF4->F4_ISS#"S") .OR.;
					(cProSer = "Servico" .AND. SF4->F4_ISS="S")
	
					// Avalia a Linha para Impressao				
		         ImprParam(nLinha,.F.,.t.)
	      
					For ny:= 1 to Len(aMatriz)
			         
						If fa150Orig(aMatriz[ny,4] )             // Verifica se conteudo esta correto
						   cCtImp := &(aMatriz[ny,4])        // Se Caracter ajusta o Tamanho 
						   If  ValType(xConteudo)="C"
						       cCtImp:=Substr(cCtImp,1,aMatriz[ny,3])
						   Endif
						 EndIf
						 
						//Se desejar imprimir o numero do Envelope na descricao 
					   If mv_par06 == 2 .AND. cProSer = "Servico"
						   	If Alltrim(aMatriz[ny,4]) == "SB1->B1_DESC"
                                                           cCtImp := (cAliasD2)->D2_ENVELO
						   		cCtImp := Substr(cCtImp,1,aMatriz[ny,3])
						   	EndIf
					   EndIf
					   
						If Len(aColGrupo) == 1
							@ nLinha,aMatriz[ny,2] pSay cCtImp
						Else
							@ nLinha,aMatriz[ny,2]+Val(aColGrupo[nz])-1 pSay cCtImp
						EndIf
					
					Next
				
	            IF nz = len(aColGrupo)   //Verifica se imprimiu a ultima coluna
	            // Avalia a Linha para Impressao
		            ImprParam(nLinha,.F.,.f.)
               // Muda de linha
					   nLinha:= nLinha + 1
					Endif
				
			   else 
			   
			      //Caso o produto nao esteja no If acima e necessario voltar o valor da
			      //variavel nZ do 'for' para que o primeiro produto que atenda os parametros acima
			      //seja impresso na coluna correta.
			      lVoltaFor := .T.
			
				Endif
				
				DbSelectArea(cAliasD2)
				DbSkip()
	         
	         //Apenas para garantir a saida do 'for' quando algumas das condicoes abaixo nao for satisfeita
                                If  (cAliasD2)->(Eof()) .OR. (cAliasD2)->D2_FILIAL # xFilial("SD2")  .OR. ;
				(alltrim(D2_DOC) # alltrim(cNumNotaT) .OR. alltrim(D2_SERIE) # alltrim(cSerieT))
					Exit
	         EndIf
	
			Next nz
		
		Enddo
	Endif
Endif

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpParam  ºAutor  ³Almeida             º Data ³  09/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime os parametros no momento correto                    º±±
±±º          ³ _nlin := linha atual                                       º±±
±±º          ³ _lfim := imprime linha final da Nota Fiscal					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprParam(_nLin,_lFim,_lInicio)

//Local _nLin,_lFim,_lInicio

If lColInsc .AND. Len(aColInsc)#0
	If ( !_lInicio .AND.  _nLin >= val(aColInsc[1]) ) .OR. ( _lInicio .AND. val(aColInsc[1])<_nLin )
	//If len(aColInsc)#0  .AND. _nLin >= val(aColInsc[1]) .AND. lColInsc
		@ Val(aColInsc[1]),Val(aColInsc[2]) pSay  aColInsc[4]
	   lColInsc:=.f.
   EndIf
Endif
If lColVIss .AND. len(aColVIss)#0
	If ( !_lInicio  .AND. _nLin >= val(aColVIss[1]) ) .OR. ( _lInicio .AND. val(aColVIss[1])<_nLin )
	//If len(aColVIss)#0  .AND. _nLin >= val(aColVIss[1])  .AND. lColVIss
		@ Val(aColVIss[1]),Val(aColVIss[2]) pSay  aColVIss[4]
	   lColVIss:=.f.
	EndIf	   
Endif
If lColTServ .AND. len(aColTServ)#0
	If ( !_lInicio .AND. _nLin >= val(aColTServ[1]) ) .OR. ( _lInicio .AND. val(aColTServ[1])<_nLin )
	//if len(aColTServ)#0 .AND. _nLin >= val(aColTServ[1]) .AND. lColTServ
		@ Val(aColTServ[1]),Val(aColTServ[2]) pSay aColTServ[4]
		lColTServ:=.f.
	EndIf		
Endif
If Len(aTamNF)#0 .AND. _lFim .AND. lTamNF
	@ Val(aTamNF[1]),000 pSay ""
	lTamNF := .F.
EndIf
	
Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPerg ºAutor  ³Marcos Farineli     º Data ³  09/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Perguntas no SX1                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg()

Local sAlias := GetArea()
Local nX	//Controle de For
Local nY	//Controle de For

DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}
// Nota fiscal de Ate
AADD(aRegs,{cPerg,"01",STR001,STR001,STR001,"mv_ch1","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR002,STR002,STR002,"mv_ch2","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
// Serie 
AADD(aRegs,{cPerg,"03",STR003,STR003,STR003,"mv_ch3","C",3,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
// Tipo 
AADD(aRegs,{cPerg,"04",STR004,STR004,STR004,"mv_ch4","N",1,0,0,"C","","mv_par04",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","","","","","","","",""})
// Digita os Dados do Cliente
AADD(aRegs,{cPerg,"05",STR005,STR005,STR005,"mv_ch5","N",1,0,0,"C","","mv_par05",STR007,STR007,STR007,"","",STR008,STR008,STR008,"","","","","","","","","","","","","","","","","","",""})
// Imprime Servico ou Envelope
AADD(aRegs,{cPerg,"06",STR021,STR021,STR021,"mv_ch6","N",1,0,0,"C","","mv_par06",STR022,STR022,STR022,"","",STR023,STR023,STR023,"","","","","","","","","","","","","","","","","","",""})
     
// Tipo de Nota 1-Fatura/2-Agrupada/3-Guia de despacho
If cPaisLoc == "CHI"		//Chile
   AADD(aRegs,{cPerg,"07",STR040,STR040,STR040,"mv_ch7","N",1,0,0,"C","","mv_par07",STR041,STR041,STR041,"","",STR042,STR042,STR042,"","",STR043,STR043,STR043,"","","","","","","","","","","","","",""})
Endif

For nX:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[nX,2])
		RecLock("SX1",.T.)
		For nY:=1 to FCount()
         If nY <= Len(aRegs[nX])		
				FieldPut(nY,aRegs[nX,nY])
			EndIf
		Next nY
		MsUnlock()
		dbCommit()
	Endif
Next nX

RestArea(sAlias)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ RetAsCol   ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Retorna o Valor encontrado para cada Coluna                  ³ ±±
±±³          ³ dentro de uma matriz                                         ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function RetAsCol(cColunas)

//Local   cColunas
Local   aElementos := {}
Local   cContem    := "" 
Local   nY

cColunas:=alltrim(cColunas)

If len(cColunas)#0 
   For  nY:= 1 TO LEN(cColunas) 
        cString := Substr(cColunas,nY,1)
        if  cString == ";" .OR. len(cColunas) == nY  
        
            If nTam = 1 .OR. nTam = 2 .OR. nTam = 6
               If cString # ";"
			        cContem := cContem + cString
		        EndIf               
            EndIf
            
            if len(aElementos)=3  .AND. (nTam  = 3 .OR.;
               nTam  = 4 .OR. nTam  = 5)           // Vai adicononar o 3 Elemento
               
		        If cString # ";"
			        cContem := cContem + cString
		        EndIf               
		        
               If !fa150Orig( cContem )                        // em um dos parametros 3,4 ou 5.
                  aElementos[1]:= "000"                        // devo verificar o conteudo.
                  aElementos[2]:= "000"
                  aElementos[3]:= "000"                  
                  Exit
               else
                  cContem:=&cContem
               endif
            endif       

            AADD(aElementos,cContem)
            cContem:="" 

        Endif 
        
        If cString # ";"
	        cContem := cContem + cString
        EndIf
        
   Next
Else
   aElementos:={}
Endif

if len(aElementos)#0
   If aElementos[1] == "000"  .AND. aElementos[2] == "000" .AND. aElementos[3] == "000"
      aElementos:={}
   Endif
Endif
     
Return(aElementos)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2ProSer ºAutor  ³Ronaldo             º Data ³  21/03/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma o total de servicos e o total de produtos da nota      º±±
±±º          ³fiscal de Saida.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SF2ProSer()

Local aAlias   		:= GetArea()
Local _n       		:= 0         
Local __n      		:=0
Local aTesImpInf 	:= {}

dbSelectArea(cAliasD2)
dbSetOrder(3)
If dbSeek(xFilial("SD2") + cNumNotaT+cSerieT+cCliNota+cLojNota)
        While !(cAliasD2)->(Eof()) .AND. (cAliasD2)->D2_FILIAL == xFilial("SD2")  .AND. ;
                (alltrim((cAliasD2)->D2_DOC) == alltrim(cNumNotaT) .AND. alltrim((cAliasD2)->D2_SERIE) == alltrim(cSerieT))

      dbSelectArea("SF4")
		dbSetOrder(1)
                dbSeek(xFilial("SF4") + (cAliasD2)->D2_TES )
		
		If SF4->F4_ISS="S"
                        nBruServ    := nBruServ + (cAliasD2)->D2_TOTAL + (cAliasD2)->D2_DESCON
                        nLiqServ    := nLiqServ + (cAliasD2)->D2_TOTAL          
			If Empty(nAliqISS)
                                nAliqIss := (cAliasD2)->D2_PICM
			EndIf
		Else
                        nBruProd    := nBruProd + (cAliasD2)->D2_TOTAL + (cAliasD2)->D2_DESCON
                        nLiqProd    := nLiqProd + (cAliasD2)->D2_TOTAL          
		Endif
		
		//	Verifica se o sinal ja foi incluido na variavel
                If ASCAN(aSinal,(cAliasD2)->D2_DOC+(cAliasD2)->D2_SERIE+(cAliasD2)->D2_ITEMPV+(cAliasD2)->D2_COD) == 0 .AND. ;
                                        Alltrim(cCodSin) == Alltrim((cAliasD2)->D2_COD)
                        AADD(aSinal,(cAliasD2)->D2_DOC+(cAliasD2)->D2_SERIE+(cAliasD2)->D2_ITEMPV+(cAliasD2)->D2_COD)
                        nSinalEnv := nSinalEnv - (cAliasD2)->D2_TOTAL

   			If cPaisLoc # "BRA"
				aTesImpInf := TesImpInf((cAliasD2)->D2_TES)
				For __n := 1 To Len(aTesImpInf)
					If AllTrim(aTesImpInf[__n][01]) == "IVA"
						nSinalIVA := nSinalIVA - (cAliasD2)->(FieldGet(FieldPos(aTesImpInf[__n][02])))
					EndIf
				Next __n
			EndIf
                        
		EndIf

		DbSelectArea(cAliasD2)
		DbSkip()
	End
EndIf


RestArea(aAlias)

Return