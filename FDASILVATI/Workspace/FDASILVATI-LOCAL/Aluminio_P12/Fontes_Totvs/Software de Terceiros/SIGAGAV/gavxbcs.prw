#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#DEFINE   USERCODE "MSALPHA"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Modelo   ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 27/04/09 ³±±
±±³Fun‡„o    ³ F250BCS  ³ Copia ³ Pequim/Adilson Soeiro ³ Data ³ 27/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Consulta a Rastreamentos Financeiros             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ F250Cons(ExpC1,ExpN1,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA070                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
// Funcoes GENERICAS
// F250BCS() - consulta
// F0SE1BCS  - gravacao do registro referente aos titulos (Pai/Filho) de uma FATURA (documento financeiro)
// F9SE1BCS  - gravacao de baixas parciais ouintegral de um titulo (Pai/Filho) 

Function F250BCS(cAlias, nRec, nOpc, cRotina)
Local cArqTRB	:= CriaTrab(,.F.)
Local cProc		:= CriaTrab(,.F.)		
Local lProc		:= .F.

Local cArea		:= If(cAlias == "SE1","E1","E2")
Local cAliasRST:=  If(cAlias == "SE1","FI7","FI8")
Local cAliasTRB:= "RSTTMP"
Local aArea		:= GetArea()
Local nNivel	:= 3
Local aSays		:= {}
Local aButtons	:= {}
Local lEnd		:= .F.
Local nX		:= 0
Local oDlg
Local cFiltSE_
Local bFiltSE_
Local aAreaSE_
Local lRepete	:= .T.
Local lCritico	:= .F.
Local aGeradores:= {}
Local nPai		:= 0
Local cFilPai
Local cKeyFU0
Local aAreaFU0
Local nRecPai
Local nVlrPai
Local nFatorPai
Local nVlrNEGOC:=0

Local cFilAtivo
Local cPreAtivo
Local cTitAtivo
Local cParAtivo
Local cTipAtivo
Local nVlrAtivo
Local ckeyTIT
Local cKeyPai
Local cCliAtivo
Local cLojAtivo

Local cPrfPai
Local cNumPai
Local cParPai
Local cTipPai
Local cForPai
Local cLojPai
Local nRecFat

// Variaveis usadas na funcao SEL070 para busca de baixas ocorridas
Local x			:= 0
Local lBaixaAbat:= .F.
Local lBxCec	:= .F.
Local lBxLiq	:= .F.
Local nVlrBaixa	:= 0
Local nTotAdto	:= 0
Local aBaixa	:= {}
Local nParciais := 0

Local cIdent	:= GetNewPar("MV_GAVBCSI","000000")

PRIVATE aBaixaSE5 := {}

// primeiramente passarah no nRadio=2, para achar o Titulo Fatura e continarah no nRadio=1
// nRadio = 1 -> titulos gerados
// nRadio = 2 -> titulos geradores
// nRadio = 3 -> titulos gerados + gerados
PUTMV("MV_GAVBCSI", SOMA1(cIdent))

DbSelectArea(cAlias)
	
// retirar o filtro da tabela de Titulo (SE1/SE2) e retornar no final do processamento
aAreaSE_:= GetArea()
cFiltSE_:= dbFilter()
bFiltSE_:= IIf( !Empty( cFiltSE_ ), &( '{ || ' + AllTrim( cFiltSE_ ) + ' }' ), '' )
dbClearFilter()
DbGoto(nRec)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ EXEMPLO PARA DESATIVAR/ATIVAR o Filtro em uso              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// dbSelectArea( 'SX2' )
		// cFiltSX2 := dbFilter()
		// bFiltSX2 := IIf( !Empty( cFiltSX2 ), &( '{ || ' + AllTrim( cFiltSX2 ) + ' }' ), '' )
		// dbClearFilter()
		//		SEU FONTE ...
		// dbSelectArea( 'SX2' )
		// If !Empty( cFiltSX2 )
		// 		dbSetFilter( bFiltSX2, cFiltSX2 )
		// EndIf

//Dados do titulo de partida
cPrfPai := &cArea._PREFIXO
cNumPai := &cArea._NUM
cParPai := &cArea._PARCELA	
cTipPai := &cArea._TIPO
cForPai := If(cAlias == "SE1",&cArea._CLIENTE,&cArea._FORNECE)
cLojPai := &cArea._LOJA
cFilPai := xFilial(cAlias)
cKeyPai := xFilial(cAlias)+cPrfPai+cNumPai+cParPai+cTipPai+cForPai+cLojPai


//	Se busco os titulos gerados - nRadio = 1
//	Se busco os titulos geradores - nRadio = 2
//	Se busco os titulos gerados e geradores - nRadio = 3

//	1o processo - busca os gerador(es)
//	Busca de titulos geradores - nRadio = 2

// **********************
// ********@@@***********
// *******@@@@***********
// ******@**@@***********
// *********@@***********
// *********@@***********
// *********@@***********
// **********************

// O ultimo parametro "2" exibe "QUEM Eh O PAI?" ou "QUEM SAO OS PAIS"
lProc := CriaSP250F(cAliasRst,cPrfPai,cNumPai,cParPai,cTipPai,cForPai,cLojPai,cKeyPai,cArqTrb,cProc,cAliasTRB,2)

dbselectArea(cAliasTRB)
lAllRight	:= .T.
aGeradores	:= {}

If  Eof()
    // Condicoes de "nOPC" quando a tabela esta sem rastro

    dbselectArea("SE1")
	    
	Do  case
 		case nOpc = 3  // <<<Titulo FATURA sem filho - Alteracao,Baixa,Cancelamento de baixa>>>

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Procura pelas baixas deste titulo Pai ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If SE1->E1_VALOR > SE1->E1_SALDO

				aBaixa := Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, cPrfPai, cNumPai, cParPai, cTipPai,;
					@nTotAdto, @lBaixaAbat, cForPai, cLojPai, @nVlrBaixa, , @lBxCec, @lBxLiq )

				f9SE1BCS( cFilPai, cPrfPai, cNumPai, cParPai, cTipPai,;
						  cFilPai, cPrfPai, cNumPai, cParPai, cTipPai, cRotina, 0.00, .T. )
			Endif
			
			f0SE1BCS( cFilPai, cPrfPai, cNumPai, cParPai, cTipPai,;
					  cFilPai, cPrfPai, cNumPai, cParPai, cTipPai, cRotina+"/Manut.Tit", SE1->E1_VALOR )


 		case nOpc = 2  // <<<Cancelamento da liquidacao - pode ter mais de uma Fatura>>>

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Procura pelas baixas deste titulo Pai ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If SE1->E1_VALOR > SE1->E1_SALDO

				aBaixa := Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, cPrfPai, cNumPai, cParPai, cTipPai,;
					@nTotAdto, @lBaixaAbat, cForPai, cLojPai, @nVlrBaixa, , @lBxCec, @lBxLiq )

				f9SE1BCS( cFilPai, cPrfPai, cNumPai, cParPai, cTipPai,;
						  cFilPai, cPrfPai, cNumPai, cParPai, cTipPai, cRotina, 0.00, .T. )
			Endif

			f0SE1BCS( cFilPai, cPrfPai, cNumPai, cParPai, cTipPai,;
					  cFilPai, cPrfPai, cNumPai, cParPai, cTipPai, cRotina+"/Cancel", SE1->E1_VALOR )


        case nOpc = 1 // Nova liquidacao
			 // forcar para o fim de arquivo	
			 SE1->(Dbseek( "end-of-file"))
			 conout( "Verifique! Nao encontrado nenhum titulo pai rastreado" )
			 F0SE1BCS( "", "",  "SEM IDENT",  "",  "",;
					  cFilPai,  cPrfPai, cNumPai, cParPai, cTipPai, cRotina, nVlrAtivo )
	Endcase	
	dbselectArea(cAliasTRB)
	lAllRight	:= .F.

Else
	Do while !eof()
		cFatFilial	:= (cAliasTRB)->TMP_FILDES
		cFatPref	:= (cAliasTRB)->TMP_PRFDES
		cFatNum		:= (cAliasTRB)->TMP_NUMDES
		cFatParc	:= (cAliasTRB)->TMP_PARDES
		cFatTipo	:= (cAliasTRB)->TMP_TIPDES 
		cFatClie    := (cAliasTRB)->TMP_CLIDES
		cFatLoja	:= (cAliasTRB)->TMP_LOJDES
	 	cKeyFAT		:= cFatFilial + cFatPref + cFatNum + cFatParc + cFatTipo
	
	    // outros campos do arquivo temporario
		// RSTTMP->TMP_VALOR =  62567 (numerico)
	    // RSTTMP->TMP_DATA  =  "25/05/09" (data)
	    // RSTTMP->TMP_STATUS = "0"
	    // RSTTMP->TMP_FLAG =   1 (numerico)
	    // RSTTMP->TMP_NIVEL =  2 (numerico)
	    // RSTTMP->TMP_LEGE  =  "DISABLE"
		// RSTTMP->TMP_ID    =  "01FAT001122    FT 00000402"
	
	    dbselectArea(cAlias)
		If dbseek(cKeyFAT)

            If empty(cFatParc)
				// ATUALIZAR VARIAVEIS DO PAI INICIAL
				cPrfPai := &cArea._PREFIXO
				cNumPai := &cArea._NUM
				cParPai := &cArea._PARCELA	
				cTipPai := &cArea._TIPO
				cForPai := If(cAlias == "SE1",&cArea._CLIENTE,&cArea._FORNECE)
				cLojPai := &cArea._LOJA
				cKeyPai := xFilial(cAlias)+cPrfPai+cNumPai+cParPai+cTipPai+cForPai+cLojPai
				nRecFat := recno()
		        aadd(aGeradores, {cPrfPai,cNumPai,cParPai,cTipPai,cForPai,cLojPai,cKeyPai,cFatFilial,nRecFat,SE1->E1_Valor})
			Endif	                    
		Else

			conout( "Nao encontrado o Titulo Fatura no Cadastro de Contas a receber" )
			lAllRight := .F.
		Endif 
	
		dbselectArea(cAliasTRB)
		dbskip()
	Enddo

Endif
	
if lProc
	// Fechar o arquivo temporario
	DbSelectArea(cAliasTrb)
	dbCloseArea()
	TCSqlExec("DROP PROCEDURE "  + cProc )
	TCSqlExec("DROP TABLE "  + cArqTrb )		
endif


// 2o processo - busca dos filhos de cada Pai

// ***********************
// *******@@@@@***********
// ******@@**@@@**********
// **********@@***********
// *********@@@***********
// ********@@@************
// *******@@@@@@**********
// ***********************

If lAllRight

    dbselectArea(cAlias)

	For nPai := 1 TO len(aGeradores)

		// cAliasRst  
		cPrfPai	:=aGeradores[nPai][1]
		cNumPai	:=aGeradores[nPai][2]
		cParPai	:=aGeradores[nPai][3]
		cTipPai	:=aGeradores[nPai][4]
		cForPai	:=aGeradores[nPai][5]
		cLojPai	:=aGeradores[nPai][6]
		cKeyPai	:=aGeradores[nPai][7]
		cFilPai :=aGeradores[nPai][8]
		nRecPai :=aGeradores[nPai][9]
		nVlrPai :=aGeradores[nPai][10]

		// cArqTrb
		// cProc
		// cAliasTRB
		// 1
	
		// Condicao: Apenas Titulo Pai para a "Fatura BCS" (Titulo Finaceiro)
		//           que possue a parcela vazia - Titulo unico (sem parcelas)
        //
        If empty(cParPai) 
	
			ckeyTIT := cFilPai + cPrfPai + cNumPai + cParPai + cTipPai
		    dbSelectArea(cAlias)
			dbSeek(cKeyTIT)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Procura pelas baixas deste titulo Pai ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			lBaixaAbat	:= .F.
			lBxCec		:= .F.
			lBxLiq		:= .F.
			nTotAdto	:= 0
			nVlrBaixa	:= 0
			aBaixa		:= {}
			aBaixaSE5	:= {}

			If SE1->E1_VALOR > SE1->E1_SALDO
	
				aBaixa := Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, cPrfPai, cNumPai, cParPai, cTipPai,;
					@nTotAdto, @lBaixaAbat, cForPai, cLojPai, @nVlrBaixa, , @lBxCec, @lBxLiq )
	
				f9SE1BCS( cFilPai, cPrfPai, cNumPai, cParPai, cTipPai,;
				          cFilPai, cPrfPai, cNumPai, cParPai, cTipPai, cRotina, SE1->E1_VALOR, .T.)
			Endif

			// O ultimo parametro "1" exibe "QUEM SAO OS FILHOS?"
			lProc := CriaSP250F(cAliasRst,cPrfPai,cNumPai,cParPai,cTipPai,cForPai,cLojPai,cKeyPai,cArqTrb,cProc,cAliasTRB,1)
			dbselectArea(cAliasTRB)
			
			//Busco os titulos gerados deste pai - nRadio = 1
	
			Do while !eof()
				cFilAtivo	:= (cAliasTRB)->TMP_FILDES
				cPreAtivo	:= (cAliasTRB)->TMP_PRFDES
				cTitAtivo	:= (cAliasTRB)->TMP_NUMDES
				cParAtivo	:= (cAliasTRB)->TMP_PARDES
				cTipAtivo	:= (cAliasTRB)->TMP_TIPDES 
			    ckeyTIT		:= cFilAtivo + cPreAtivo + cTitAtivo + cParAtivo + cTipAtivo
				cCliAtivo	:= (cAliasTRB)->TMP_CLIDES
				cLojAtivo	:= (cAliasTRB)->TMP_LOJDES
				nVlrAtivo	:= (cAliasTRB)->TMP_VALOR

				// Buscar o titilo ativo em Contas a receber/Contas a pagar
			    dbselectArea(cAlias)
	
				If dbseek(ckeyTIT)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Procura pelas baixas deste titulo Filho ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lBaixaAbat	:= .F.
					lBxCec		:= .F.
					lBxLiq		:= .F.
					nTotAdto	:= 0
					nVlrBaixa	:= 0
					aBaixa		:= {}
					aBaixaSE5	:= {}

					If SE1->E1_VALOR > SE1->E1_SALDO
		
						aBaixa := Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /" + MV_CRNEG, cPreAtivo, cTitAtivo, cParAtivo, cTipAtivo,;
						@nTotAdto, @lBaixaAbat, cCliAtivo, cLojAtivo, @nVlrBaixa, , @lBxCec, @lBxLiq )
	
						f9SE1BCS( cFilPai,	cPrfPai,	cNumPai,	cParPai,	cTipPai,;
								  cFilAtivo,cPreAtivo,	cTitAtivo,	cParAtivo,	cTipAtivo, cRotina+"/Baixas", nVlrAtivo )
					Endif

					// A funcao tem sempre a chave do Titulo fatura inicial
					F0SE1BCS( cFilPai,   cPrfPai,   cNumPai,   cParPai,   cTipPai,;
			   				  cFilAtivo, cPreAtivo, cTitAtivo, cParAtivo, cTipAtivo, cRotina, nVlrAtivo )

				Else
					msgAlert("Verifique! Nao encontrado o Titulo filho rastreado")
					F0SE1BCS( cFilPai,   cPrfPai,   cNumPai,   cParPai,   cTipPai,;
							  cFilAtivo, cPreAtivo, cTitAtivo, cParAtivo, cTipAtivo, cRotina, nVlrAtivo )
			 		lCritico := .T.
				Endif 
			
				dbselectArea(cAliasTRB)
				dbskip()
			Enddo

			If lCritico
                // Na identificacao de algum erro, todos os componentes recebem o status "3"/Codigo de erro
				dbselectArea("FU0")
				aAreaFU0 := GetArea()
				dbsetOrder(0)
				dbGoBottom()
				FU0->(Reclock("FU0",.F.))
				
				ckeyFU0 :=  FU0->FU0_FATPRF+FU0->FU0_FATNUM+FU0->FU0_FATPAR+FU0->FU0_FATTIP
				Do while FU0->FU0_FATPRF+FU0->FU0_FATNUM+FU0->FU0_FATPAR+FU0->FU0_FATTIP = cKEYFU0 .and. !bof()
				   FU0->FU0_OK := "3"
				   dbskip(-1)
				Enddo
				
				FU0->(MsUnlock())
				RestArea(aAreaFU0)
			Endif

			// FECHAMENTO DO ARQUIVO TEMPORARIO
			DbSelectArea(cAliasTrb)
			dbCloseArea()
			TCSqlExec("DROP PROCEDURE "  + cProc )
			TCSqlExec("DROP TABLE "  + cArqTrb )		
	    Endif
	Next nPai

Endif

// RETORNO DO 1-FILTRO e 2-GETAREA (Recno, Indice, Select)
If !Empty( cFiltSE_ )
	RestArea(aAreaSE_)
	dbSetFilter( bFiltSE_, cFiltSE_ )
EndIf

RestArea(aArea)
GAVWEBTBCS()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFonte     ³GAVGRATBCSºAutor  ³Adilson Soeiro      º Data ³  06/05/09   º±±
±±ºFuncao    ³F0SE1BCS  ºAutor  ³Adilson Soeiro      º Data ³  06/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravar posicao de um Titulo de Contas a Receber            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao BCS / PROTHEUS-GAV                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F0SE1BCS( cFatFil, cFatPre, cFatNum, cFatPar, cFatTip,;
                   cTitFil, cTitPre, cTitNum, cTitPar, cTitTip, cRotina, nValor )
Local aArea := GetArea()
Local cKeyATIVO
Local cKeyCOMPARE
Local cIDENT := GetNewPar("MV_GAVBCSI","000000")
Local nFator 

// Dados do titulo financeiro (ou fatura) eh obrigatorio a passagem dos dados
// Dados de titulos gerados referente ao Documento financeiro
// Condicao: cTitNum = "PaiC/Baixas" sera adicionado o valor baixado

Default cTitFil := space(2)
Default cTitPre := space(3)
Default cTitNum := space(9)
Default cTitPar := space(3)
Default cTitTip := space(3)
Default cRotina := space(10)
Default nValor	:= 0	// Percentual distribuido em cada FATURA negociado (Liquidacao/Fatura)

dbselectArea("FU0")

dbSetOrder(1) // FU0_FILIAL + FU0_OK + SEQ + DT VENCIMENTO
              // FU0->(dbOrderNickName("TITWEBBCS"))

FU0->(Reclock("FU0",.T.))

//Ú Atencao! ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao ha necessidade de posicionamento do arquivo SE1 ³
//³ja esta posicionado                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If  SE1->E1_VALOR >= nValor
	nFator := ( nValor / SE1->E1_VALOR )
Else
	nFator := 0
Endif

FU0->FU0_FILIAL	:= xFilial("FU0")
FU0->FU0_FATFIL	:= cFatFil
FU0->FU0_FATPRF	:= cFatPre
FU0->FU0_FATNUM	:= cFatNum
FU0->FU0_FATPAR	:= cFatPar
FU0->FU0_FATTIP	:= cFatTip
ckeyCOMPARE		:= cFatFil + cFatPre + cFatNum + cFatPar + cFatTip

FU0->FU0_TITFIL	:= cTitFil
FU0->FU0_TITPRF	:= cTitPre
FU0->FU0_TITNUM	:= cTitNum
FU0->FU0_TITPAR	:= cTitPar
FU0->FU0_TITTIP	:= cTitTip
ckeyATIVO		:= cTitFil + cTitPre + cTitNum + cTitPar + cTitTip // chave na busca do valor do Titulo Ativo

FU0->FU0_VENCTO	:= SE1->E1_VENCTO
//FU0->FU0_BAIXA:= SE1->E1_BAIXA  // sera considerado somente a data da baixa pelo movimento SE5
FU0->FU0_CLIENT	:= SE1->E1_CLIENTE
FU0->FU0_LOJA	:= SE1->E1_LOJA
FU0->FU0_MOEDA  := SE1->E1_MOEDA

FU0->FU0_DTSIST	:= dDATABASE
FU0->FU0_HRSIST	:= TIME()
FU0->FU0_PROCED	:= PROCNAME()
FU0->FU0_OPERAC	:= cROTINA
FU0->FU0_SEQ	:= cIDENT

//  Codigo "3" - Erro Critico
If 	SE1->(eof())

    If Empty(cKeyCOMPARE)	// sem pai
	    FU0->FU0_MSGERR := "Nao encontrado o titulo pai rastreado"
    Else					// sem filho 
	    FU0->FU0_MSGERR := "Nao encontrado o titulo filho rastreado"
	Endif
	FU0->FU0_OK	:= "3"  // "3" componente falta de identidade - registro nao encontrado 

Else
	FU0->FU0_OK	:= "1"  // "1" enviar o registro via WEB e "2" Titulo transferido 
Endif

FU0->FU0_OPERAC	:= cROTINA
// FU0_SITUAC   := E1_SITUAC // sem uso ... não será necessário passar a situacao do titulo (0-6)


If  cKeyCOMPARE == cKeyATIVO           // PAI E FILHO SAO OS MESMOS
    FU0->FU0_MSGERR	:= "Cancelamento LIQ/FAT- ESTORNA o TIT.FATURA (inicial)"
	FU0->FU0_OK		:= "1" 
    nFATOR			:=  1   // Em caso de retorno do titulo FATURA sera considerado o mesmo valor do proprio SE1
    nValor			:= SE1->E1_VALOR
Endif

// Foi alterado o calculado do valor rastreado - A referencia esta no SE1
// busca do valor do SE1 e o gera calculo necessario
// "valor proporcional" ao valor da fatura pertencente a cada PAI

FU0->FU0_VALLIQ	:= 0 // Este informacao e usada para somente para baixas no SE5 

FU0->FU0_VALOR	:= nValor
FU0->FU0_SALDO	:= SE1->E1_SALDO	* nFator

// outros
FU0->FU0_MULTA	:= SE1->E1_MULTA	* nFator
FU0->FU0_JUROS	:= SE1->E1_JUROS	* nFator
FU0->FU0_DESC	:= SE1->E1_DESCONT	* nFator
FU0->FU0_CORREC	:= SE1->E1_CORREC	* nFator

// Impostos
FU0->FU0_PIS	:= SE1->E1_PIS		* nFator
FU0->FU0_COFINS	:= SE1->E1_COFINS	* nFator
FU0->FU0_CSLL	:= SE1->E1_CSLL		* nFator
FU0->FU0_ISS	:= SE1->E1_ISS		* nFator
FU0->FU0_INSS	:= SE1->E1_INSS		* nFator
FU0->FU0_IRRF	:= SE1->E1_IRRF		* nFator

dbselectArea("FU0")
FU0->(MsUnlock())

RestArea(aArea)
return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFonte     ³GAVGRATBCSºAutor  ³Adilson Soeiro      º Data ³  06/05/09   º±±
±±ºFuncao    ³F9SE1BCS  ºAutor  ³Adilson Soeiro      º Data ³  06/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gravar baixas parcial/integral do Titulo Contas a Receber  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao BCS / PROTHEUS-GAV somente para baixas          º±±
±±º          ³ excluivas ou baixas compartilhas de uma negocicao          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F9SE1BCS( cFatFil, cFatPre, cFatNum, cFatPar, cFatTip,;
                   cTitFil, cTitPre, cTitNum, cTitPar, cTitTip, cRotina, nValor,lBaixaExcl )
Local aArea := GetArea()
Local cKeyATIVO
Local cKeyCOMPARE
Local cIDENT := GetNewPar("MV_GAVBCSI","000000")
Local x

// A variavel nValor tem o valor da prestacao FI7. O valor de baixa esta no array aBaixaSE5[x][8]
// A variavel lBaixaExc-lusiva e quando a baixa nao esta compartilhado com outros titulos.
//
// Dados do titulo financeiro (ou fatura) eh obrigatorio a passagem dos dados
// Dados de titulos gerados referente ao Documento financeiro

Default cTitFil := space(2)
Default cTitPre := space(3)
Default cTitNum := space(9)
Default cTitPar := space(3)
Default cTitTip	:= space(3)
Default cRotina	:= space(10)
Default nValor	:= 0
Default lBaixaExcl:= .F.


dbselectArea("FU0")

dbSetOrder(1) // FU0_FILIAL + FU0_OK + SEQ + DT VENCIMENTO
              // FU0->(dbOrderNickName("TITWEBBCS"))

//Ú Atencao! ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao ha necessidade de posicionamento do arquivo SE1 ³
//³ja esta posicionado                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


// Variavel "aBaixaSE5" definida como private pelo modulo Financeiro
// Aadd(aBaixaSE5, { 
// SE5->E5_PREFIXO	[1][1],
// cNumero			[1][2],
// SE5->E5_PARCELA	[1][3],
// SE5->E5_TIPO		[1][4],
// SE5->E5_CLIFOR	[1][5],
// SE5->E5_LOJA		[1][6],
// SE5->E5_DATA		[1][7],
// SE5->E5_VALOR	[1][8],
// SE5->E5_SEQ		[1][9],
// SE5->E5_DTDISPO	[1][10],
// SE5->E5_BANCO	[1][11],
// SE5->E5_AGENCIA	[1][12],
// SE5->E5_CONTA	[1][13],
// SE5->E5_VLJUROS	[1][14],
// SE5->E5_VLMULTA	[1][15],
// SE5->E5_VLDESCO	[1][16],
// SE5->E5_VLCORRE	[1][17] } )


For x := 1 To Len(aBaixaSE5)

	If SE1->E1_VALOR >= nVALOR .and. !lBaixaExcl
		nFator := ( nValor / SE1->E1_VALOR )
	Else
		nFator := 1
	Endif

	FU0->(Reclock("FU0",.T.))

	FU0->FU0_FILIAL	:= xFilial("FU0")
	FU0->FU0_FATFIL	:= cFatFil
	FU0->FU0_FATPRF	:= cFatPre
	FU0->FU0_FATNUM	:= cFatNum
	FU0->FU0_FATPAR	:= cFatPar
	FU0->FU0_FATTIP	:= cFatTip
	ckeyCOMPARE		:= cFatFil + cFatPre + cFatNum + cFatPar + cFatTip
	
	FU0->FU0_TITFIL	:= cTitFil
	FU0->FU0_TITPRF	:= aBaixaSE5[x][1]
	FU0->FU0_TITNUM	:= aBaixaSE5[x][2]
	FU0->FU0_TITPAR	:= aBaixaSE5[x][3]
	FU0->FU0_TITTIP	:= "BX"
	ckeyATIVO		:= cTitFil + cTitPre + cTitNum + cTitPar + cTitTip // chave na busca do valor do Titulo Ativo
	
	FU0->FU0_VENCTO	:= SE1->E1_VENCTO
	FU0->FU0_BAIXA	:= aBaixaSE5[x][7]
	FU0->FU0_CLIENT	:= aBaixaSE5[x][5]
	FU0->FU0_LOJA	:= aBaixaSE5[x][6]
	FU0->FU0_MOEDA  := SE1->E1_MOEDA
	
	FU0->FU0_DTSIST	:= dDATABASE
	FU0->FU0_HRSIST	:= TIME()
	FU0->FU0_PROCED	:= PROCNAME()
	FU0->FU0_OPERAC	:= cROTINA+ "/baixas parciais"
	FU0->FU0_SEQ	:= cIDENT
	
	//  Codigo "3" - Erro Critico
	If 	SE1->(eof())
	
	    If Empty(cKeyCOMPARE)	// sem pai
		    FU0->FU0_MSGERR := "Nao encontrado o titulo pai rastreado"
	    Else					// sem filho 
		    FU0->FU0_MSGERR := "Nao encontrado o titulo filho rastreado"
		Endif
		FU0->FU0_OK	:= "3"  // "3" componente falta de identidade - registro nao encontrado 
	Else
		FU0->FU0_OK	:= "1"  // "1" enviar o registro via WEB e "2" Titulo transferido 
	Endif
	
	// FU0_SITUAC   := E1_SITUAC // sem uso ... não será necessário passar a situacao do titulo (0-6)
	FU0->FU0_MSGERR	:= "BAIXAS PARCIAIS ANTES DA NEGOCICAO (SE5)"
	
	FU0->FU0_VALLIQ	:= aBaixaSE5[x][8]	* nFator
	FU0->FU0_VALOR	:= 0
	FU0->FU0_SALDO	:= 0
	
	// outros
	// FU0->FU0_MULTA	:= aBaixaSE5[x][15]	* nFator
	// FU0->FU0_JUROS	:= aBaixaSE5[x][14]	* nFator
	// FU0->FU0_DESC	:= aBaixaSE5[x][16]	* nFator
	// FU0->FU0_CORREC	:= aBaixaSE5[x][17]	* nFator
	
	// Impostos
	// FU0->FU0_PIS	:= SE1->E1_PIS		
	// FU0->FU0_COFINS	:= SE1->E1_COFINS	
	// FU0->FU0_CSLL	:= SE1->E1_CSLL
	// FU0->FU0_ISS	:= SE1->E1_ISS
	// FU0->FU0_INSS	:= SE1->E1_INSS
	// FU0->FU0_IRRF	:= SE1->E1_IRRF
	
Next x

dbselectArea("FU0")
FU0->(MsUnlock())

RestArea(aArea)
return .T.

// definido anteriormente como "USER FUNCTION"
// User Function F250BCS(cAlias,nReg,nOpc)
// Local aParam	:= ParamIXB
// Local cAlias	:= aParam[1]
// Local nRec	:= aParam[2]
// Local nOpc	:= aParam[3]
// Local cRotina := aParam[4]

