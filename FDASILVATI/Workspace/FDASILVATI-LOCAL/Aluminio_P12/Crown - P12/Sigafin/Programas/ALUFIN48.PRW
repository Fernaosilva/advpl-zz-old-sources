#INCLUDE "CRC.CH"
#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ALUFIN48 ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera arquivo de envio ao banco com instrucao p/ cancelar o ³±±
±±³          ³ agendamento de pagamento do titulo                         ³±±
±±³          ³ Esse programa foi baseado no fonte da TOTVS FINA420        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PROJETO A021/14 - INTEGRACAO FINNET - Chamado: 346263      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR ³  DATA  ³CHAMADO³ ALTERACAO OCORRIDA 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC      ³21/07/16³346263 ³ Criado parametro CE_DIRREM           ³±±
±±³               ³        ³       ³ para facilitar futuras manutencoes   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN48(_cTipo)

//VARIAVEIS LOCAIS
Local _lPergunte := .T.

//VARIAVEIS PRIVADAS
Private _lEnd 		:= .T.
Private cPerg		:= "Z_ALUFIN48"
Private nHdlBco		:= 0
Private nHdlSaida	:= 0
Private nSeq		:= 0
Private cBanco		:= 0 
Private cAgencia	:= 0 
Private nSomaValor	:= 0
Private nSomaCGC	:= 0
Private nSomaData	:= 0
Private aRotina		:= {}
Private cCadastro	:= OemToAnsi("Geração Arquivo Envio")
Private _cArqCanc	:= Alltrim( GetNewPar( "CE_ARQCANC", "BRADCANC.CPE" ) )
Private xConteudo
Private nLinha      := 0		// Contador de LINHAS, nao deletar
Private nSomaVlLote := 0
Private nQtdTotTit  := 0
Private nQtdTitLote := 0
Private nQtdLinLote := 0
Private nTotLinArq  := 0

//CRIA AS PERGUNTAS
Pergunte(cPerg,.F.)

//POSICIONA NOS TITULOS DO BORDERO A SER CANCELADO
If _cTipo == "T"
	dbSelectArea("SE2")
	dbSetOrder(15)
	dbSeek( xFilial("SE2") + SEA->EA_NUMBOR )
EndIf

//PERGUNTAS QUE NAO PODEM SER ALTERADAS
MV_PAR01 := SE2->E2_NUMBOR
MV_PAR02 := "BRADCANC.CPE"
MV_PAR08 := 1

//ABRE A JANELA DE PERGUNTAS
_lPergunte := Pergunte(cPerg,.T.)

//SE CANCELOU
If !_lPergunte
	Return .F.
Endif

If Alltrim(MV_PAR01) <> Alltrim(SE2->E2_NUMBOR) //SE ALTEROU O NUMERO DO BORDERO
	MsgInfo( "O número do bordero não pode ser alterado nos parametros!!!" , "Não Permitido" )
	Return .F.
ElseIf Alltrim(MV_PAR02) # _cArqCanc //SE ARQUIVO DE CONFIG NAO PARAMETRIZADO.
	MsgInfo( "O nome do arquivo de configuracação (Parametro 2) deve ser BRADCANC.CPE!!!" , "Não Permitido" )
	Return .F.
EndIf

If _cTipo == "U"
	Processa({|_lEnd| FIN48GE1()})  // Chamada com regua
Else
	Processa({|_lEnd| FIN48GE2()})  // Chamada com regua
EndIf

Return _lEnd

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FIN48GE1 ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivo para 1 unico titulo							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN48GE1()

Local xBuffer
Local nTamArq		:= 0
Local nLidos		:= 0
Local lResp			:= .F.
Local lHeader		:= .F.
Local lFirst		:= .F.
Local lTrailler 	:= .F.
Local lTemHeader 	:= .F.
Local nTam
Local nDec
Local nUltDisco		:= 0
Local nGrava		:= 0
Local aBordero		:= {}
Local nSavRecno 	:= recno()
Local nRecEmp 		:= SM0->(RecNo())
Local cFilDe
Local cFilAte
Local cNumBorAnt 	:= CRIAVAR("E2_NUMBOR",.F.)
Local cFiltro    	:= ""
Local lIdCnab 	 	:= .T.
Local cFilBor	 	:= xFilial("SEA")
Local lMudouBordero := .F.
Local nAbatim
Local lNewIndice 	:= FaVerInd()
Local lFimLin		:= 0
Local nRecnoSEA  	:= 0
Local nLenSelFil	:= 0
Local nX			:= 0

Private aSelFil	:= {}
Private nSomaAcres := 0
Private nSomaDecre := 0

nHdlBco    	:= 0
nHdlSaida  	:= 0
nSeq       	:= 0
nSomaValor 	:= 0
nSomaCGC   	:= 0
nSomaData  	:= 0
nSomaAbat	:= 0

nQtdLinLote	:= 0
nTotLinArq 	:= 0

ProcRegua(SE2->(RecCount()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile para  ³
//³ efeito de performance. Se o alias auxiliar para a SumAbat() n„o  ³
//³ estiver aberto antes da IndRegua, ocorre Erro de & na ChkFile,   ³
//³ pois o Filtro do SE2 uptrapassa 255 Caracteres.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SomaAbat("","","","P")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Banco indicado                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBanco  := mv_par04
cAgencia:= mv_par05
cConta  := mv_par06
cSubCta := mv_par07

dbSelectArea("SA6")
SA6->( dbSeek(xFilial("SA6")+cBanco+cAgencia+cConta) )

dbSelectArea("SEE")
SEE->( dbSeek(xFilial("SEE")+cBanco+cAgencia+cConta+cSubCta) )
If !SEE->( found() )
	_lEnd := .F.
	Help(" ",1,"PAR150")
	Return
Else
	If !Empty(SEE->EE_FAXFIM) .and. !Empty(SEE->EE_FAXATU) .and. Val(SEE->EE_FAXFIM)-Val(SEE->EE_FAXATU) < 100
		Help(" ",1,"FAIXA150")
	Endif
Endif

cFilDe := cFilAnt
cFilAte:= cFilAnt
aSelFil := {cFilAnt}
nLenSelFil := 1
nX := 0
lFimLin := .T.

lResp:=FIN48ABRE()	//Abertura Arquivo ASC II

If !lResp
	_lEnd := .F.
	Return
Endif

nSeq := 0
While nX < nLenSelFil
	
	IncProc("Aguarde...Gerando Arquivo!!!")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Fornecedor                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
	
	nX++
	cFilAnt := aSelFil[nX]
	nSeq++
	nQtdTitLote ++
	nQtdTotTit ++
	nSomaValor += SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
	nSomaVlLote += SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
	nSomaAcres += SE2->E2_SDACRES
	nSomaDecre += SE2->E2_SDDECRE
	nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,,SE2->E2_FORNECE)
	nSomaAbat  	+= nAbatim
	nSomaCGC    += Val(SA2->A2_CGC)
	nSomaData   += Val(GravaData(SE2->E2_VENCTO,.F.,1))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le Arquivo de Parametrizacao                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLidos:=0
	FSEEK(nHdlBco,0,0)
	nTamArq:=FSEEK(nHdlBco,0,2)
	FSEEK(nHdlBco,0,0)
	lIdCnab := .T.
	
	While nLidos <= nTamArq
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tipo qual registro foi lido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xBuffer:=Space(85)
		FREAD(nHdlBco,@xBuffer,85)
		
		Do Case
			case SubStr(xBuffer,1,1) == CHR(1)
				IF lHeader
					nLidos+=85
					Loop
				EndIF
				lTemHeader := .T.
			case SubStr(xBuffer,1,1) == CHR(2)
				IF !lFirst .And. lTemHeader
					lFirst := .T.
					FWRITE(nHdlSaida,CHR(13)+CHR(10))
				EndIF
			case SubStr(xBuffer,1,1) == CHR(3)
				lTrailler := .T.
				nLidos+=85
				Loop
			Otherwise
				nLidos+=85
				Loop
		EndCase
		
		nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
		nDec := Val(SubStr(xBuffer,23,1))
		cConteudo:= SubStr(xBuffer,24,60)
		nGrava := FIN48GRV(nTam,nDec,cConteudo,@aBordero,@lIdCnab,cFilBor)
		
		If nGrava != 1
			// Se ignorou o bordero, subtrai as variaveis totalizadoras que podem ser usadas no Trailler
			nSeq--
			nQtdTitLote --
			nQtdTotTit --
			nSomaValor -= SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
			nSomaVlLote -= SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
			nSomaAcres -= SE2->E2_SDACRES
			nSomaDecre -= SE2->E2_SDDECRE
			nSomaAbat  -= nAbatim
			nSomaCGC    -= Val(SA2->A2_CGC)
			nSomaData   -= Val(GravaData(SE2->E2_VENCTO,.F.,1))
			
		Endif
		
		nLidos+=85
		
	EndDO
	
	If nGrava == 3
		Exit
	Endif
	
	If nGrava == 1
		
		lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina
		fWrite(nHdlSaida,CHR(13)+CHR(10))
		IF !lHeader
			lHeader := .T.
		EndIF
		dbSelectArea("SEA")
		
	Endif
	
	dbSelectArea("SE2")
	
Enddo

// Se criou o header do arquivo, cria o trailler
If lResp
	If nHdlSaida > 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Registro Trailler                              		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSeq++
		nLidos:=0
		FSEEK(nHdlBco,0,0)
		nTamArq:=FSEEK(nHdlBco,0,2)
		FSEEK(nHdlBco,0,0)
		
		While nLidos <= nTamArq
			
			IF nGrava == 3
				Exit
			End
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tipo qual registro foi lido             		                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xBuffer:=Space(85)
			FREAD(nHdlBco,@xBuffer,85)
			
			IF SubStr(xBuffer,1,1) == CHR(3)
				lTrailler := .T.
				nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
				nDec := Val(SubStr(xBuffer,23,1))
				cConteudo:= SubStr(xBuffer,24,60)
				nGrava:=FIN48GRV( nTam,nDec,cConteudo,@aBordero,.F.,cFilBor)
				IF nGrava == 3
					Exit
				End
			EndIF
			nLidos+=85
		End
		
		If lTrailler .and. lFimLin
			FWRITE(nHdlSaida,CHR(13)+CHR(10))
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Numero do ultimo Disco                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEE")
		IF !Eof() .and. nGrava != 3
			Reclock("SEE")
			nUltDisco:=VAL(EE_ULTDSK)+1
			Replace EE_ULTDSK With StrZero(nUltDisco,TamSx3("EE_ULTDSK")[1])
			MsUnlock()
		EndIF
	Endif
	
Endif

dbSelectArea("SE2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo gerado.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nHdlSaida > 0
	FCLOSE(nHdlSaida)
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FIN48GE2 ³ Autor ³ Felipe Geraldo        ³ Data ³ 27/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivo para todos os titulos do bordero			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN48GE2()

Local xBuffer
Local nTamArq		:= 0
Local nLidos		:= 0
Local lResp			:= .F.
Local lHeader		:= .F.
Local lFirst		:= .F.
Local lTrailler 	:= .F.
Local lTemHeader 	:= .F.
Local nTam
Local nDec
Local nUltDisco		:= 0
Local nGrava		:= 0
Local aBordero		:= {}
Local nSavRecno 	:= recno()
Local nRecEmp 		:= SM0->(RecNo())
Local cFilDe
Local cFilAte
Local cNumBorAnt 	:= CRIAVAR("E2_NUMBOR",.F.)
Local cFiltro    	:= ""
Local lIdCnab 	 	:= .T.
Local cFilBor	 	:= xFilial("SEA")
Local lMudouBordero := .F.
Local nAbatim
Local lNewIndice 	:= FaVerInd()
Local lFimLin		:= 0
Local nRecnoSEA  	:= 0
Local nLenSelFil	:= 0
Local nX			:= 0
Local bWhile

Private aSelFil	:= {}
Private nSomaAcres := 0
Private nSomaDecre := 0

nHdlBco    	:= 0
nHdlSaida  	:= 0
nSeq       	:= 0
nSomaValor 	:= 0
nSomaCGC   	:= 0
nSomaData  	:= 0
nSomaAbat	:= 0

nQtdLinLote	:= 0
nTotLinArq 	:= 0

ProcRegua(SE2->(RecCount()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile para  ³
//³ efeito de performance. Se o alias auxiliar para a SumAbat() n„o  ³
//³ estiver aberto antes da IndRegua, ocorre Erro de & na ChkFile,   ³
//³ pois o Filtro do SE2 uptrapassa 255 Caracteres.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SomaAbat("","","","P")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no Banco indicado                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBanco  := mv_par04
cAgencia:= mv_par05
cConta  := mv_par06
cSubCta := mv_par07

dbSelectArea("SA6")
SA6->( dbSeek(xFilial("SA6") + cBanco + cAgencia + cConta ) )

dbSelectArea("SEE")
SEE->( dbSeek(xFilial("SEE") + cBanco + cAgencia + cConta + cSubCta ) )
If !SEE->( Found() )
	_lEnd := .F.
	Help(" ",1,"PAR150")
	Return
Else
	If !Empty(SEE->EE_FAXFIM) .and. !Empty(SEE->EE_FAXATU) .and. Val(SEE->EE_FAXFIM)-Val(SEE->EE_FAXATU) < 100
		Help(" ",1,"FAIXA150")
	Endif
Endif

cFilDe		:= cFilAnt
cFilAte		:= cFilAnt
aSelFil 	:= {cFilAnt}
nLenSelFil	:= 1
nX 			:= 0
lFimLin 	:= .T.
lResp		:= FIN48ABRE()	//Abertura Arquivo ASC II

If !lResp
	_lEnd := .F.
	Return
Endif

nSeq := 0
While nX < nLenSelFil
	
	nX++
	IncProc("Aguarde...Gerando Arquivo!!!")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a leitura do arquivo de Titulos                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	//bWhile := { || SE2->( ! Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_NUMBOR == MV_PAR01 ) }	
	bWhile := { || SE2->( ! Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_NUMBOR == MV_PAR01 .AND. Empty( E2_A_TPCAN ) ) }	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado coluna SE2->E2_A_TPCAN para controlar cancelamento total de bordero. Dessa forma não enviaremos um titulo já cancelado individualmente do bordero 
	While Eval(bWhile)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona no Fornecedor                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA)
		
		cFilAnt := aSelFil[nX]
		nSeq++
		nQtdTitLote ++
		nQtdTotTit ++
		nSomaValor += SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
		nSomaVlLote += SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
		nSomaAcres += SE2->E2_SDACRES
		nSomaDecre += SE2->E2_SDDECRE
		nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,,SE2->E2_FORNECE)
		nSomaAbat  	+= nAbatim
		nSomaCGC    += Val(SA2->A2_CGC)
		nSomaData   += Val(GravaData(SE2->E2_VENCTO,.F.,1))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Le Arquivo de Parametrizacao                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLidos:=0
		FSEEK(nHdlBco,0,0)
		nTamArq:=FSEEK(nHdlBco,0,2)
		FSEEK(nHdlBco,0,0)
		lIdCnab := .T.
		
		While nLidos <= nTamArq
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o tipo qual registro foi lido                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xBuffer:=Space(85)
			FREAD(nHdlBco,@xBuffer,85)
			
			Do Case
				case SubStr(xBuffer,1,1) == CHR(1)
					IF lHeader
						nLidos+=85
						Loop
					EndIF
					lTemHeader := .T.
				case SubStr(xBuffer,1,1) == CHR(2)
					IF !lFirst .And. lTemHeader
						lFirst := .T.
						FWRITE(nHdlSaida,CHR(13)+CHR(10))
					EndIF
				case SubStr(xBuffer,1,1) == CHR(3)
					lTrailler := .T.
					nLidos+=85
					Loop
				Otherwise
					nLidos+=85
					Loop
			EndCase
			
			nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
			nDec := Val(SubStr(xBuffer,23,1))
			cConteudo:= SubStr(xBuffer,24,60)
			nGrava := FIN48GRV(nTam,nDec,cConteudo,@aBordero,@lIdCnab,cFilBor)
			
			If nGrava != 1
				// Se ignorou o bordero, subtrai as variaveis totalizadoras que podem ser usadas no Trailler
				nSeq--
				nQtdTitLote --
				nQtdTotTit --
				nSomaValor -= SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
				nSomaVlLote -= SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE
				nSomaAcres -= SE2->E2_SDACRES
				nSomaDecre -= SE2->E2_SDDECRE
				nSomaAbat  -= nAbatim
				nSomaCGC    -= Val(SA2->A2_CGC)
				nSomaData   -= Val(GravaData(SE2->E2_VENCTO,.F.,1))
				
			Endif
			
			nLidos+=85
			
		EndDO
		
		If nGrava == 3
			Exit
		Endif
		
		If nGrava == 1
			lIdCnab := .T.	// Para obter novo identificador do registro CNAB na rotina
			fWrite(nHdlSaida,CHR(13)+CHR(10))
			If !lHeader
				lHeader := .T.
			EndIf
			dbSelectArea("SEA")
		EndIf
		
		dbSelectArea("SE2")
		SE2->(dbSkip())
		
    End
	
End

// Se criou o header do arquivo, cria o trailler
If lResp

	If nHdlSaida > 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Registro Trailler                              		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSeq++
		nLidos:=0
		FSEEK(nHdlBco,0,0)
		nTamArq:=FSEEK(nHdlBco,0,2)
		FSEEK(nHdlBco,0,0)
		
		While nLidos <= nTamArq
			
			IF nGrava == 3
				Exit
			End
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tipo qual registro foi lido             		                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			xBuffer:=Space(85)
			FREAD(nHdlBco,@xBuffer,85)
			
			IF SubStr(xBuffer,1,1) == CHR(3)
				lTrailler := .T.
				nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
				nDec := Val(SubStr(xBuffer,23,1))
				cConteudo:= SubStr(xBuffer,24,60)
				nGrava:=FIN48GRV( nTam,nDec,cConteudo,@aBordero,.F.,cFilBor)
				IF nGrava == 3
					Exit
				End
			EndIF
			nLidos+=85
		End
		
		If lTrailler .and. lFimLin
			FWRITE(nHdlSaida,CHR(13)+CHR(10))
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Numero do ultimo Disco                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEE")
		IF !Eof() .and. nGrava != 3
			Reclock("SEE")
			nUltDisco:=VAL(EE_ULTDSK)+1
			Replace EE_ULTDSK With StrZero(nUltDisco,TamSx3("EE_ULTDSK")[1])
			MsUnlock()
		EndIF
	Endif
	
Endif

dbSelectArea("SE2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o arquivo gerado.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nHdlSaida > 0
	FCLOSE(nHdlSaida)
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN48GRV ³ Autor ³ Pilar Sanchez         ³ Data ³ 26/05/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Geracao do Arquivo de Remessa de SisPag Banco de  ³±±
±±³          ³Boston                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1:=Fa420Grava(ExpN1,ExpN2,ExpC1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FinA420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN48GRV( nTam,nDec,cConteudo,aBordero,lIdCnab,cFilBor)

Local nRetorno := 1
Local cTecla   := ""
Local nX       := 1
Local oDlg, oRad, nTecla
Local cIdCnab
Local aGetArea := GetArea()
Local aAreaSE2 := {}
Local lNewIndice := FaVerInd()

DEFAULT lIdCnab := .F.
DEFAULT cFilBor := xFilial("SEA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O retorno podera' ser :                                  ³
//³ 1 - Grava Ok                                             ³
//³ 2 - Ignora bordero                                       ³
//³ 3 - Abandona rotina                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa conteudo                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF Empty(cConteudo)
		cCampo:=Space(nTam)
	Else
		lConteudo := Fa420Orig( cConteudo )
		If !lConteudo
			Exit
		Else
			If ValType(xConteudo)="D"
				cCampo := GravaData(xConteudo,.F.)
			ElseIf ValType(xConteudo)="N"
				cCampo:=Substr(Strzero(xConteudo,nTam,nDec),1,nTam)
			Else
				cCampo:=Substr(xConteudo,1,nTam)
			EndIf
		EndIf
	EndIf
	
	If Len(cCampo) < nTam  //Preenche campo a ser gravado, caso menor
		cCampo:=cCampo+Space(nTam-Len(cCampo))
	EndIf
	
	If nHdlSaida > 0
		Fwrite( nHdlSaida,cCampo,nTam )
	Endif

	If nX == 0
		Aadd(aBordero,Substr(SE2->E2_NUMBOR,1,6)+Str(nRetorno,1))
	End
	
	Exit
	
End

RestArea(aGetArea)

Return nRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FIN48ABRE ³ Autor ³ Wagner Xavier         ³ Data ³ 26/05/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Abre arquivo de Parametros                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AbrePar()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FinA420                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN48ABRE()

Local _cTpPag	:= ""
Local _cCodFil	:= ""
Local _cNomeAn	:= ""
Local cArqEnt	:= "BRADCANC.CPE"
Local MV_PAR02	:= ""
Local cArqSaida	:= ""
Local lRet 		:= .T.

If AT( ".", MV_PAR03 ) > 0
	cArqSaida := SubStr( TRIM( MV_PAR03 ), 1, AT(".", MV_PAR03 ) - 1) + "." + TRIM( SEE->EE_EXTEN )
Else
	cArqSaida := TRIM(MV_PAR03) + "." + TRIM( SEE->EE_EXTEN )
EndIf

If !File(cArqEnt)
	Help(" ", 1, "FIN48ABRE", , "Erro abertura do arquivo de configuração", 4, 0)
	lRet := .F.
Else
	If cEmpAnt = '01'
		If cfilant = '01'
			_cCodFil := "MAN"
		ElseIf cfilant = '02'
			_cCodFil := "CBV"
		ElseIf cfilant = '03'
			_cCodFil := "ARA"
		ElseIf cfilant = '04'
			_cCodFil := "PTG"
		ElseIf cfilant = '05'
			_cCodFil := "SERCEMA"
		ElseIf cfilant = '06'
			_cCodFil := "TERCEMA"
		EndIf
	ElseIf cEmpAnt = '03'
		If cfilant = '01'
			_cCodFil := "SER"
		ElseIf cfilant = '02'
			_cCodFil := "STI"
		ElseIf cfilant = '03'
			_cCodFil := "TER"
		EndIf
	EndIf
	
	_cTpPag   := SEA->EA_MODELO
	_cTpPag   := SUBSTR( ALLTRIM( Posicione("SX5", 1, xFilial("SX5") + "58" + AllTrim( _cTpPag ), "X5_DESCRI") ), 1, 3 )
	_cNomeAn  := "PAG" + MV_PAR04 + _cTpPag + _cCodFil + DTOS( DATE( ) )

	//cArqSaida := "\\192.168.10.214\dptos\o0055finnet\saida\TESTE\" + _cNomeAn + MV_PAR01 + "_C.REM"
	cArqSaida := GetMV("CE_DIRREM") + _cNomeAn + MV_PAR01 + "_C.REM"	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para controle de diretorio a ser gravado o arquivo de REMESSA	

	nHdlBco := FOPEN( cArqEnt, 0 + 64 )
	If nHdlBco <= 0
		Help(" ", 1, "F420ABRE", , "Erro abertura do arquivo de configuração", 4, 0)
		lRet := .F.
	Else
		nHdlSaida := MSFCREATE( cArqSaida, 0 )
	Endif
	
EndIf

If lRet .And. nHdlSaida <= 0
	Help(" ", 1, "F420CRIA", , "Erro na criação do arquivo de saida", 4, 0)
	lRet := .F.
Endif

Return lRet