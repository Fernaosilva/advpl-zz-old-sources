#INCLUDE "Rwmake.ch"
#INCLUDE "DIRECTRY.ch"
#INCLUDE "KEXR620.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ Kexr620    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Cupom nao Fiscal nas Vendas Rapida/Balcao e     ³ ±±
±±³          ³ Sinal da Captacao.														 ³ ±±
±±³          ³ Esta rotina de Impressao Funciona com base no Arquivo SL1    ³ ±±
±±³          ³ e o Arquivo configurador de Nota Fiscal.                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR620()

Private cPerg     := "KEX620"
Private aDadosCli := {}
Private cstring   := "SL2"
Private CbTxt     := ""
Private CbCont    := ""
Private nOrdem    := 0
Private tamanho   := "G"
Private limite    := 220
Private titulo    := PadC(OemToAnsi(IIF(cPaisLoc=="SAL",STR044,STR029)),74)		//"Nota Fiscal"
Private cDesc1    := PadC(OemToAnsi(IIF(cPaisLoc=="SAL",STR045,STR030)),74)		//"Este programa ira emitir a Nota Fiscal de Entrada/Saida"
Private cDesc2    := ""
Private cDesc3    := ""
Private aReturn   := {}
Private nomeprog  := "KEXR620"
Private wnrel     := "KEXR620"
Private nLastKey  := 0
Private aConfImp  := {}
Private cTipoNF   := ""
Private cSerie    := GetMv("MV_LOJANF")
If cPaisLoc != "BRA"
   Private lNFManual    := .F.  //Determina se a NF e manual ou normal   
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario montar um parametro o qual seja executada  ³
//³uma condicional.                                                  ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//³Solicitado por: Projeto Kodak                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSerie := IIf(Substr(cSerie,1,1)=="&",&(Substr(cSerie,2,Len(cSerie))),cSerie)

ValidPerg()
Pergunte(cPerg,.T.)               // Pergunta no SX1

cSerie  := PadR(cSerie,3)
DbSelectArea("SL1")                // * Cabecalho do Orcamento
DbSetOrder(2)			//Serie + Doc
DbSeek(xFilial()+cSerie+mv_par01,.t.)
If mv_par03 == 1 
	aDadosCli := TelaDados()
EndIf

cString := "SL1"	

cTipoNF:="S"	// Define Entrada/Saida

// Solicita dados para ativacao da Impressora
aConfImp:= ConfImpres(cTipoNF)     //aConfImp[1,1] - Drive da Impressora
                                      //aConfImp[1,2] - Porta da Impressora
                                      //aConfImp[1,3] - Arquivo configurador de Nota Fiscal

If Len(aConfImp)=0                    //Ocorreu erro 
   Return
Endif

IF !FILE(aConfImp[1,3])
	Help(" ",1,"NOARQPAR")
	Return .F.
endIf

aReturn := { "", 1, "" , 2, 2, aConfImp[1,2] , "",IndexOrd() }

WNRel := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

// Verifica posicionamento da impressora
// VerImp()

// Inicia Impressao da Nota Fiscal
RptStatus({|| RptDetail()})

Set Device To Screen

//Comando para nao pular linhas apos impressao da ultima pagina 
SetPgEject(.F.)    

If aReturn[5] == 1
   Set Printer TO
   dbcommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ RptDetail  ³ Autor ³                       ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Funcao responsavel pela Execucao do Filtro dos Orcamentos	 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RptDetail()
Local nRegistro := 0 
Local cTipo := IIf(Right(Alltrim(aConfImp[1,3]),3)=="NFS","S","E")    // Define Nota de Saida e Nota de Entrada

// Ativa SetRegua
SetRegua(Val(mv_par02)-Val(mv_par01))

If cTipo = "S"   // Nota Fiscal de Saida
   While !SL1->(Eof()) .AND. SL1->L1_DOC >= mv_par01 .AND. SL1->L1_DOC <= mv_par02 .AND. SL1->L1_SERIE == cSerie

			If nLastKey == 27
				Return
			Endif  	   	
		
  	   	NFCupom(SL1->L1_DOC,aDadosCli,aConfImp[1,3])  // Numero da nota
		                                                      // Dados do Cliente
                                                            // Nome do Arquivo de Configuracao

    	   DbSelectArea("SL1")
	      DbSkip()
         IncRegua()
    End
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ NFCupom    ³ Autor ³ Almeida               ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Impressao de Cupom Nao Fiscal de Saida                       ³ ±±
±±³          ³ Esta rotina de Impressao Funciona com base no Arquivo SL1    ³ ±±
±±³          ³ e o Arquivo configurador de Nota Fiscal.                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              									          ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function NFCupom(cNumNota,aDados,cArqEnt)

//Local  cNumNota,aDados,cArqEnt
Local  li          := 0
//Local  nPos        := 0
Local  lRet        := .t.
Local  nUltLin     := 0
Local  nLinBase    := 0
Local  nLinFinal   := 0
Local  nY					//Controle de For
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
Private cNumNotaT  := SL1->L1_NUM
Private cCliNota   := SL1->L1_CLIENTE
Private cLojNota   := SL1->L1_LOJA
Private nCountSrv  := 0          //Contador de servicos
Private nCountPrd  := 0          //Contador de Produtos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³variaveis private que podem ser utilizadas pelo configurador de Notas Fiscais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDUPLICATAS :={}      
Private cNOTAFISCAL :=cNumNota       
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
dbSeek(xFilial("SA1") + cCliNota+cLojNota )

// Cadastro de Itens
dbSelectArea("SL2")
dbSetOrder(1)
dbSeek(xFilial("SL2") + cNumNotaT )

// Cadastro de Tes
dbSelectArea("SF4")
dbSetOrder(1)
dbSeek(xFilial("SF4") + SL2->L2_TES )

// Condicoes de Pagamento
dbSelectArea("SE4")
dbSetOrder(1)
dbSeek( xFilial("SE4") + SL1->L1_CONDPG )

// Cadastro de Vendedores
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek( xFilial("SA3") + SL1->L1_VEND )

// Cadastro de Duplicatas
dbSelectArea("SE1")
dbSetOrder(1)
DbSeek(xFilial("SE1")+SL1->L1_SERIE+SL1->L1_DOC )
While !SE1->(Eof()) .AND. SE1->E1_FILIAL == xFilial("SE1")  .AND. SE1->E1_PREFIXO == SL1->L1_SERIE .AND. SE1->E1_NUM == SL1->L1_DOC
	If SE1->E1_EMISSAO == SL1->L1_EMISSAO
		AADD(aDUPLICATAS,{E1_NUM,E1_PARCELA,E1_TIPO,DTOC(E1_VENCREA),E1_VALOR,DTOC(E1_VENCTO),E1_MOEDA,E1_VLRREAL})
   Endif   
   SE1->(DBSKIP())
Enddo
For nY := 1 to 20
    AADD(aDUPLICATAS,{SPACE(6),SPACE(1),SPACE(2),SPACE(10),0,SPACE(10),1,0})
Next nY
dbSelectArea("SE1")
dbSetOrder(1)
DbSeek(xFilial("SE1")+SL1->L1_SERIE+SL1->L1_DOC )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ativa rotina de Impressao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SetPrint(Alias(),"","","",,,,.F.,,,,,,,cDriver,.T.,,cImpressora)
If nLastKey == 27
   Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Cabecalho                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL1")

//SetDefault(aReturn,Alias())
SetPrc(0,0)
//@ 00,00 pSay chr(15)    	//Retirado pois em algumas impressoras de tickets este caractere inverte o texto impresso
									//sera necessario colocar o CHR na configuracao do ticket.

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
		
		// Verifica se os dados estao corretos		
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
				nUltLin := ImprSaida("Produto",ItensProd)  // Imprime Produtos da Nota Fiscal
				nLinBase := ItensProd[Len(ItensProd),1] 
			Endif
			ItensProd:={}
			
			if len(ItensServ)#0 .AND. len(ItensProd)=0
				nUltLin := ImprSaida("Servico",ItensServ)  // Imprime Servicos da Nota Fiscal
				nLinBase := ItensServ[Len(ItensServ),1] 
			Endif
			ItensServ:={}
			
			If len(ItensProd) == 0 .AND. len(ItensServ) == 0
				// Avalia a linha para Impressao dos parametros
				ImprParam(nLinha,.F.,.f.)					
			EndIf
			
			nLinha := nUltLin + nLinha - nLinBase - 1
			
			@ nLinha,nCol pSay cConteImp         //Imprime o Rodape da Nota
			
			nLinFinal := nLinha
			
	EndCase
	
	If SubStr(xBuffer,1,1) # CHR(5) .AND. Len(ItensServ) == 0 .AND. Len(Itensprod) == 0	
		// Avalia a linha para Impressao dos parametros
		ImprParam(nLinha,.F.,.f.)		
   EndIf
   
	nLidos+=117
	Loop
	
Enddo

If nLinha <> 0
	ImprParam(nLinha,.T.,.f.)
Else
//	@ nLinFinal+10,001 PSAY "    "
Endif	
SetPrc(0,0)
//@ 00,00 pSay chr(18)		//Retirado pois em algumas impressoras de tickets este caractere nao funciona,
									//sera necessario colocar o CHR na configuracao do ticket.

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
Local nOldLin
Local aColGrupo:=IF(cProSer="Produto",aClone(aColProd),aClone(aColServ))
Local ny     :=0
Local nz     :=0
Local lVoltaFor := .F.            

Private CtImp                      

If Len(aColGrupo) = 0
	aadd(aColGrupo,1)
Endif

DbSelectArea("SL2")
DbSetOrder(1)
If DbSeek(xFilial("SL2")+cNumNotaT)
	Do While !SL2->(Eof()) .AND. SL2->L2_FILIAL == SL1->L1_FILIAL  .AND. ;
		(alltrim(SL2->L2_NUM) == alltrim(cNumNotaT))
		
		If cPaisLoc <> "BRA"		//CHILE - MEXICO - VENEZUELA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o produto e referente a sinal abatido na venda   ³
			//³ e nao emite na Nota Fiscal.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Alltrim(SL2->L2_PRODUTO) == Alltrim(cCodSin) .AND. SL2->L2_VLRITEM < 0
				DbSelectArea("SL2")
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
			
			// Cadastro de Produtos
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial("SB1") + SL2->L2_PRODUTO)
			
			// Cadastro de Precos de Produtos
			dbSelectArea("SB0")
			dbSetOrder(1)
			dbSeek(xFilial("SB0") + SL2->L2_PRODUTO)
			
			// Cadastro de Tes
			dbSelectArea("SF4")
			dbSetOrder(1)
			dbSeek( xFilial("SF4") + SL2->L2_TES )

            If SB1->B1_PROD $ "P|I"
			      nCountPrd++         
            ElseIf SB1->B1_PROD $ "S|C|R"
			      nCountSrv++                     
            EndIf
			
				If !Empty(SL2->L2_ENVELO)
	
					 // Cadastro do Cabecalho do Envelope
					dbSelectArea("PA1")
					dbSetOrder(1)
					dbSeek(xFilial("PA1")+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV)
		
				Endif
			
			if (cProSer = "Produto" .AND. SF4->F4_ISS#"S") .OR.;
				(cProSer = "Servico" .AND. SF4->F4_ISS="S")
				
				// Avalia a Linha para Impressao
				ImprParam(nLinha,.F.,.t.)
				
				nOldLin := aMatriz[1,1]
				
				For ny:= 1 to Len(aMatriz)
					
					If fa150Orig(aMatriz[ny,4] )             // Verifica se conteudo esta correto
						cCtImp := &(aMatriz[ny,4])        // Se Caracter ajusta o Tamanho
						If  ValType(xConteudo)="C"
							cCtImp:=Substr(cCtImp,1,aMatriz[ny,3])
						Endif
					EndIf
					
					//Se desejar imprimir o numero do Envelope na descricao
					If mv_par04 == 2 .AND. cProSer = "Servico"
						If Alltrim(aMatriz[ny,4]) == "SB1->B1_DESC"
							cCtImp := SL2->L2_ENVELO
							cCtImp := Substr(cCtImp,1,aMatriz[ny,3])
						EndIf
					EndIf
					
					If noldLin <> aMatriz[nY,1]
						nLinha += aMatriz[nY,1] - nOldLin
						nOldLin := aMatriz[nY,1]
					Endif
					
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
			
			DbSelectArea("SL2")
			DbSkip()
			
			//Apenas para garantir a saida do 'for' quando algumas das condicoes abaixo nao for satisfeita
			If  SL2->(Eof()) .OR. SL2->L2_FILIAL # SL1->L1_FILIAL  .OR. ;
				(alltrim(SL2->L2_NUM) # alltrim(cNumNotaT))
				Exit
			EndIf
			
		Next nz
	Enddo
Endif

Return(nLinha)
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
Local nX			//Controle de For
Local nY           	//Controle de For

DbSelectArea("SX1")
DbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}
// Ticket de Ate
AADD(aRegs,{cPerg,"01",STR001,STR001,STR001,"mv_ch1","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR002,STR002,STR002,"mv_ch2","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""})	
// Digita os Dados do Cliente
AADD(aRegs,{cPerg,"03",STR005,STR005,STR005,"mv_ch3","N",1,0,0,"C","","mv_par03",STR007,STR007,STR007,"","",STR008,STR008,STR008,"","","","","","","","","","","","","","","","","","",""})
// Imprime Servico ou Envelope
AADD(aRegs,{cPerg,"04",STR021,STR021,STR021,"mv_ch4","N",1,0,0,"C","","mv_par04",STR022,STR022,STR022,"","",STR023,STR023,STR023,"","","","","","","","","","","","","","","","","","",""})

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
Local   nY		   :=0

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

Local aAlias := GetArea()
Local __n        := 0
Local aTesImpInf := {}
Local _cCpoValImp:= ""

dbSelectArea("SL2")
dbSetOrder(1)
If dbSeek(xFilial("SL2") + cNumNotaT)
	While !SL2->(Eof()) .AND. SL2->L2_FILIAL == SL1->L1_FILIAL  .AND. ;
		(alltrim(SL2->L2_NUM) == alltrim(cNumNotaT)) 

      dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4") + SL2->L2_TES )
		
		If SF4->F4_ISS="S"
			nBruServ    := nBruServ + SL2->L2_VLRITEM + SL2->L2_VALDESC
			nLiqServ    := nLiqServ + SL2->L2_VLRITEM			
//			If Empty(nAliqISS)
//				nAliqIss := SL2->L2_PICM
//			EndIf
		Else
			nBruProd    := nBruProd + SL2->L2_VLRITEM + SL2->L2_VALDESC
			nLiqProd    := nLiqProd + SL2->L2_VLRITEM
		Endif
		
		//	Verifica se o sinal ja foi incluido na variavel
		If ASCAN(aSinal,SL2->L2_NUM+SL2->L2_ITEM+SL2->L2_PRODUTO) == 0 .AND. ;
					Alltrim(cCodSin) == Alltrim(SL2->L2_PRODUTOD)
			AADD(aSinal,SL2->L2_NUM+SL2->L2_ITEM+SL2->L2_PRODUTO)
			nSinalEnv := nSinalEnv - SL2->L2_VLRITEM - SL2->L2_DESCPRO

			If cPaisLoc # "BRA"
				aTesImpInf := TesImpInf(SL2->L2_TES)
				For __n := 1 To Len(aTesImpInf)
				    _cCpoValImp  := "L2_"+Substr(aTesImpInf[__n][02],4,7)
					If AllTrim(aTesImpInf[__n][01]) == "IVA"
						nSinalIVA := nSinalIVA - SL2->(FieldGet(FieldPos(_cCpoValImp)))
					EndIf
				Next __n
			EndIf
			
		EndIf

		DbSelectArea("SL2")
		DbSkip()
	End
EndIf


RestArea(aAlias)

Return