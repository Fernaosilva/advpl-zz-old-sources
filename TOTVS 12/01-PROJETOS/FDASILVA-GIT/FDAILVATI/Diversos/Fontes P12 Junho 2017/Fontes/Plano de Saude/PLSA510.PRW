#INCLUDE "PLSA510.CH"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"

#DEFINE TIPOS_COPARTICIPACAO BM1->BM1_CODTIP == "104" .Or. BM1->BM1_CODTIP == "116" .Or.;
BM1->BM1_CODTIP == "117" .Or. BM1->BM1_CODTIP == "123" .Or.;
BM1->BM1_CODTIP == "124" .Or. BM1->BM1_CODTIP == "125" .Or.;
BM1->BM1_CODTIP == "127" .Or. BM1->BM1_CODTIP == "137" .or.;
BM1->BM1_CODTIP == "138" .or. BM1->BM1_CODTIP == "139" .or.;
BM1->BM1_CODTIP == "140" .or. BM1->BM1_CODTIP == "141" .or.;
BM1->BM1_CODTIP == "142" .or. BM1->BM1_CODTIP == "143" .or.;
BM1->BM1_CODTIP == "144" .or. BM1->BM1_CODTIP == "145" .or.;
BM1->BM1_CODTIP == "147" .or. BM1->BM1_CODTIP == "148" .or.;
BM1->BM1_CODTIP == "149" .or. BM1->BM1_CODTIP == "150" .or.;
BM1->BM1_CODTIP == "151" .or. BM1->BM1_CODTIP == "152" .or.;
BM1->BM1_CODTIP == "153" .or. BM1->BM1_CODTIP == "154" .or.;
BM1->BM1_CODTIP == "155" .or. BM1->BM1_CODTIP == "156" .or.;
BM1->BM1_CODTIP == "157" .or. BM1->BM1_CODTIP == "158" .or.;
BM1->BM1_CODTIP == "159" .or. BM1->BM1_CODTIP == "160" .or.;
BM1->BM1_CODTIP == "161" .or. BM1->BM1_CODTIP == "162" .or.;
BM1->BM1_CODTIP == "163" .or. BM1->BM1_CODTIP == "164" .or.;
BM1->BM1_CODTIP == "165" .or. BM1->BM1_CODTIP == "166" .or.;
BM1->BM1_CODTIP == "167" .or. BM1->BM1_CODTIP == "168" .or.;
BM1->BM1_CODTIP == "169" .or. BM1->BM1_CODTIP == "170" .or.;
BM1->BM1_CODTIP == "171" .or. BM1->BM1_CODTIP == "172" .or.;
BM1->BM1_CODTIP == "173" .or. BM1->BM1_CODTIP == "174" .or.;
BM1->BM1_CODTIP == "175" .or. BM1->BM1_CODTIP == "176" .or.;
BM1->BM1_CODTIP == "177" .or. BM1->BM1_CODTIP == "182" .or.;
BM1->BM1_CODTIP == "183"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLGERREC ³ Autor ³ Tulio Cesar           ³ Data ³ 14.06.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Gerar titulo para um contrato do plano de saude.           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLGERREC(  cPrefixo,; 		// 1
					cNumero,;		// 2
					_cChave,;		// 3
					cMes,;			// 4
					cAno,;			// 5
					dVencto,;		// 6
					cNumCob,;		// 7
					nValor,;		// 8
					cNossoN,;		// 9
					cCodCli,;		// 10
					cLoja,;			// 11
					cTipo,;			// 12
					aVlrCob,;		// 13
					_cNivel,;		// 14
					aMatBa3,;		// 15
					cGratuito,;		// 16
					lAberto,;		// 17
					nCobComple,;	// 18
					lInterC,;		// 19
					lConsiste,;		// 20
					cBanco,;		// 21
					cSitE1,;		// 22
					cNaturez,;		// 23
					cCusOpe,;		// 24
					cOrig,;  		// 25
					cTipoPag,; 		// 26 - Tipo de pagamento
					cPortado,;		// 27 - Portador
					cAgePor,;		// 28 - Agencia portador
					cCCPor,;		// 29 - Conta corrente portador
					cBcoCli,;		// 30 - Banco cliente
					cAgeCli,;		// 31 - Agencia cliente
					cCCCli,;		// 32 - Conta cliente
					dEmissao,;		// 33 - Data de Emissao.
					lCritica,;		// 34 - Critica, SIM ou NAO
					lContabiliza,;	// 35 - Liga ou desliga a contabilizacao on-line
					aRecnos,;		// 36 - Recnos 
					aRetAcu,; 		// 37 - Acumulado p proxima competencia
					nValAcu,;		// 38 - Valor acumulado.
					cCodInt,;		// 39 - Codigo da operadora.
					aEventosCb,;	// 40 - Eventos da cobranca
					aAcertos,;		// 41 - Eventos da cobranca por valores acumulado.
					aLanUsu,;		// 42 - Eventos da cobranca do usuario.
					nPLGERREC,;		// 43 - 
					aMatFree,;		// 44 -
					lNCC,;			// 45 - Define se e NCC
					lCritCred,;		// 46 - Define se ira criticar por Credito >= Debito
					lGerNumT,;		// 47 - Gera o proximo numero do titulo apos checagem de criticas
					cTTit,;			// 48 - Tipo usada na funcao plsa625MDA 
					cOTit,;			// 49 - Origem usada na funcao plsa625MDA 
					lPeriod,;       // 50 - Verifica se é Periodicidade
					nPeriod,;        // 51 - Numero de meses da Periodicidade      
					cTipCob,;       // 52 - Tipo de cobranca Ptu A500 / 1-NDC 2-Fatura 3-Ambos
					nPosIntTit)     // 53 - Posicao titulo intercambio
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados para salvar as areas...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOrdSE1 		:= SE1->(IndexOrd())
LOCAL nRecSE1 		:= SE1->(Recno())
LOCAL nOrdBA3 		:= BA3->(IndexOrd())
LOCAL nRecBA3 		:= BA3->(Recno())
LOCAL bRest   		:= { || SE1->(DbSetOrder(nOrdSE1)), SE1->(DbGoTo(nRecSE1)) }
LOCAL bRestBA3 		:= { || BA3->(DbSetOrder(nOrdBA3)), BA3->(DbGoTo(nRecBA3)) }
LOCAL nBDH   		:= 0
LOCAL nHorBase		:= 0
LOCAL nHorBM1		:= 0
LOCAL nI			:= 1
LOCAL nJ        	:= 0
LOCAL nT			:= 0
LOCAL nInd			:= 0
LOCAL nPosMat  		:= 0
LOCAL nPosLanc		:= 0
Local nCnt			:= 0
Local nOldMod		:= 0
Local nItens		:= 0
Local nTotUsr 		:= 0
LOCAL nJurDir		:= 0
LOCAL nTaxDia		:= 0
Local nRegBBT		:= 0
Local nPos			:= 0
LOCAL nPosNpr		:= 0
Local nDecresc 		:= 0
LOCAL nNumIteAnt	:= 0
LOCAL nSeq			:= 0 
LOCAL nVlrBDF		:= 0
Local nDias			:= SuperGetMv("MV_PLSDVEN", .F., 0)
LOCAL cTipoCE 		:= "2"
LOCAL cSQL          :=""
LOCAL cNewSeq		:= ""
Local cSeq			:= "000"
Local _cMatric 		:= ""
LOCAL cInterc		:= "0"
LOCAL cNumPar		:= "001"
LOCAL cTipInt 		:= ""
Local cOpeDes		:= ""
Local cRisco		:= ""
LOCAL cModPag   	:= ""
Local cMatUsu 		:= ""
LOCAL cAnoMesAnt	:= ""
LOCAL cAnoMesPos	:= ""
LOCAL cAnoMesA2 	:= ""
LOCAL cAnoMesA3 	:= ""
LOCAL cAnoMesA4 	:= ""
LOCAL cAnoMesA5 	:= ""
LOCAL cAnoMesA6 	:= ""
LOCAL cIncPIS   	:= ""
LOCAL cBasPIS   	:= ""
LOCAL cIncIRRF  	:= ""
LOCAL cBasIRRF  	:= ""
LOCAL cIncCOFI  	:= ""
LOCAL cBasCOFI  	:= ""
LOCAL cIncISS   	:= ""
LOCAL cBasISS   	:= ""
LOCAL cIncCSLL  	:= ""
LOCAL cBasCSLL  	:= ""
LOCAL cIncINSS  	:= ""
LOCAL cBasINSSN 	:= ""
LOCAL cBasINSS1 	:= ""
LOCAL cAnoRef		:= ""
LOCAL cMesRef		:= ""
LOCAL cTipoSer		:= ""
LOCAL cCodLan		:= ""
LOCAL _cCodPro 		:= ""
LOCAL _cVerPro 		:= "" 
LOCAL cCodDB    	:= PLSRETLADC()
LOCAL cChvSRC		:= ""
Local cPlsNat		:= SuperGetMv("MV_PLSNAT", .F., "PLS")
Local cPlsTip		:= SuperGetMv("MV_PLSTIP", .F., "DP ")
Local lMudFai 		:= .F.
LOCAL lFlag     	:= .F.
LOCAL lFlagTit  	:= .F.
LOCAL lGerSE1		:= .T.
LOCAL lDetBM1 		:= .F.  
LOCAL lVldFIELD		:= BA1->( FieldPos("BA1_TXADOP") ) > 0 .And. BA1->( FieldPos("BA1_VLTXOP") ) > 0
LOCAL lGerNFBRA 	:= ( GetNewPar("MV_PLSNFBR","0") == "1" .Or. cPaisLOC <> 'BRA' )
LOCAL dData  		:= cTod("")
LOCAL aMatBA1		:= {}
LOCAL aNumTit		:= {}
LOCAL aRetPto		:= {}
Local aCdNCrit		:= {}
LOCAL aMatNmPr		:= {}
Local aVetor		:= {}
Local aJuros		:= {}
LOCAL aVetAux		:= {}
LOCAL aAcuFun 		:= {}
LOCAL aFoCoPF		:= {}
LOCAL aVlrDebCre	:= {}
LOCAL aRetDebCre	:= {}
LOCAL aPL510BM1		:= {}
LOCAL aCritica 		:= {}
LOCAL aCpoSE1		:= {}
LOCAL aVlrLanc		:= {}
LOCAL aAuxMat  		:= {}                                      
LOCAL aBases		:= {0,0,0,0,0,0}
LOCAL aBasAx		:= {0,0,0,0,0,0}
LOCAL lDatPagto     := GetNewPar("MV_PLSDTPG",.F.)
LOCAL aBanco        := {}
LOCAL lCusOpe		:= Iif(cCusOpe=='1',.T.,.F.)
LOCAL cOrigem
LOCAL cNatRet		:= ""
LOCAL lBaixaCan		:= .F.
Local lDirf11 	    := (PLSALIASEX("RHK") .and. RHK->(FieldPos("RHK_PD"))>0 .and. RHK->(FieldPos("RHK_PDDAGR"))>0 .and. BA1->(FieldPos("BA1_CODDEP"))>0 )    
Local lGrvBM1     := .F. 
Local j

DEFAULT nPLGERREC	:= 0
DEFAULT nValAcu		:= 0
DEFAULT  _cNivel 	:= "1"
DEFAULT cGratuito 	:= ""
DEFAULT cBanco		:= ''
DEFAULT cSitE1		:= '0'
DEFAULT cOrig 		:= ""
DEFAULT cTipoPag	:= ''
DEFAULT cPortado	:= ''
DEFAULT cAgePor		:= ''
DEFAULT cCCPor		:= ''
DEFAULT cBcoCli		:= ''
DEFAULT cAgeCli		:= ''
DEFAULT cCCCli		:= ''
DEFAULT cTTit		:= ""
DEFAULT cOTit		:= ""
DEFAULT cCodInt		:= PlsIntPad()
DEFAULT lAberto 	:= .T.
DEFAULT lConsiste 	:= .T.
DEFAULT	lInterC		:= .F.
DEFAULT lCritica	:= .T.
DEFAULT lContabiliza:= .F.
DEFAULT lNCC        := .F.
DEFAULT lCritCred   := .F.
DEFAULT lGerNumT	:= .F.
DEFAULT aRetAcu		:= {}
DEFAULT aRecnos		:= {}
DEFAULT aEventosCb	:= {}
DEFAULT aAcertos	:= {}
DEFAULT aLanUsu		:= {}
DEFAULT aMatFree	:= {}
DEFAULT dEmissao	:= Ctod("")
DEFAULT lPeriod		:= .F.
DEFAULT nPeriod		:= 0
DEFAULT cTipCob     := ''
DEFAULT nPosIntTit  := 0  

PRIVATE nIdaFai   	:= 0
PRIVATE lIntPos   	:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono na familia correta...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aMatBa3 <> Nil .And. Len(aMatBa3) > 0
	BA3->( DbGoto( aMatBa3[ Len(aMatBa3) ] ) )
EndIf
_cMatric := BA3->(BA3_CODINT + BA3_CODEMP + BA3_MATRIC)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento da forma de leitura da Participacao Financeira           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFoCoPF := PLSRETFCPF(BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_CONEMP,BA3->BA3_VERCON,BA3->BA3_SUBCON,;
					  BA3->BA3_VERSUB,BA3->BA3_CODPLA,BA3->BA3_VERSAO,cTipo)
					  
If 	aFoCoPF[1] == "1"
	cAnoMesAnt := cAno+cMes
Else
	cAnoMesAnt := PLSDIMAM(cAno,cMes,"0")
EndIf                 
              
If aFoCoPF[2] == "3"
	lGerSE1 := .F.
EndIf           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no funcionario                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGerSE1 .And. BA3->(FieldPos("BA3_AGFTFU")) > 0 .And. BA3->(FieldPos("BA3_AGMTFU")) > 0
	SRA->( DbSetOrder(1) )
	If ( Empty(BA3->BA3_AGFTFU) .Or. Empty(BA3->BA3_AGMTFU) .Or. !SRA->( MsSeek(BA3->BA3_AGFTFU+BA3->BA3_AGMTFU) ) )
		A627RetCri(@aCritica, '21', nValor)
	EndIf       
	if  (Ascan(aVlrCob,{|x| AllTrim(x[71]) == ""}) > 0 .or. Ascan(aVlrCob,{|x| AllTrim(x[22]) == ""})>0) .And. aFoCoPF[2] == "3"  //cod. plano 
		A627RetCri(@aCritica, '28', 0)	
	Endif 	
	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Credito e menor ou igual ao debito e critica... 							    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCritCred .and. lGerSE1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se por algum motivo veio "0" critico...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nValor+nValAcu == 0
		BBT->(DbSetOrder(Val(_cNivel)))
		If BBT->(MsSeek(xFilial("BBT")+_cNivel+_cChave+cAno+cMes))	 .And. lCritica
			A627RetCri(@aCritica, '09', nValor)
		ElseIf lCritica .And. !lCritCred
			A627RetCri(@aCritica, '02', nValor)
		ElseIf lCritCred
			A627RetCri(@aCritica, '26', nValor)
			lgrvBM1:=.T.
		EndIf
	Else
		A627RetCri(@aCritica, '26', nValor) 
		lgrvBM1:=.T.
	EndIf  
	If lGrvBM1		                                   
	  			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava composicao da cobranca...                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For j:=1 to len(aVlrCob)
			cMatUsu := aVlrCob[j,7]
			cSeq := Soma1(cSeq)
			PLSGRVBM1(cMatUsu,_cChave,aVlrCob[j],cSeq,_cNivel,lPeriod,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,cCodInt,cNumCob,;
	            	  cPrefixo,cNumero,"","",0,aMatNmPr,"",cInterc,cTipInt)                              
		Next
	
		nRegBBT := PLSGRVBBT(_cChave,_cNivel,cCodCli,cLoja,0,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,;
				 cPrefixo,cNumero,"",Subs(_cChave,1,4)+cNumCob,cInterc,cModPag,cTipInt,;
                     cOpeDes,dEmissao)

	
	Endif		     
	
	
EndIf  

// novo ponto de entrada para retornar natureza. Neste ponto é possivel enviar mais informações do que no PL627NAT, como
// por exemplo, se o titulo que esta sendo gerado é de custou ou pre-pagamento.
cNatRet := ""
If ExistBlock("PL510NAT")
	cNatRet := ExecBlock("PL510NAT",.F.,.F.,{cTipo,cNaturez,(cCodCli+cLoja),(BA3->BA3_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO), _cNivel, cCusOpe})
	
	// Natureza customizada.
	If !Empty(cNatRet)
		cNaturez := cNatRet
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao houver natureza cadastrada no nivel de cobranca, pega padrao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cNaturez) .Or. Valtype(cNaturez) == "U"
	cNaturez := SuperGetMv("MV_PLSNAT", .F., "PLS")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono a natureza do titulo...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGerNFBRA
	SED->( dbSetorder(01) )                    
	If !SED->( MsSeek(xFilial("SED")+cNaturez) )
		A627RetCri(@aCritica, '14', nValor)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata data de vencimento...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(dVencto)
	A627RetCri(@aCritica, '05', nValor)    
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no produto...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lInterC
	BI3->(DbSetOrder(1))
	If ! BI3->(MsSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
		A627RetCri(@aCritica, '11', nValor)
	Else
		cTipTit := If(Empty(BI3->BI3_TIPTIT), cPlsTip, BI3->BI3_TIPTIT)
	Endif
Else
	cTipTit := cPlsTip
EndIf         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conforme o tipo do ERP												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGerNFBRA
	cTipTit := MVNOTAFIS
EndIf          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tipo do Titulo NCC													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNCC
	cTipTit := 'NCC'
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamentos PESSOA JURIDICA...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "2"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o grupo empresa...                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BG9->(DbSetOrder(1))
	If !BG9->(MsSeek(xFilial("BG9")+BA3->BA3_CODINT+BA3->BA3_CODEMP)) .And. lCritica
		A627RetCri(@aCritica, '13', nValor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Contrato...                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BT5->(DbSetOrder(1))
	If ! BT5->(MsSeek(xFilial("BT5")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP)) .And. lCritica
		A627RetCri(@aCritica, '08', nValor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamentos para intercambio...                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cInterc := Iif(Empty(BT5->BT5_INTERC),"0",BT5->BT5_INTERC)
	cTipInt := BT5->BT5_TIPOIN
	cOpeDes := BT5->BT5_OPEINT
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Subcontrato...                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BQC->(DbSetOrder(1))
	If !BQC->( MsSeek(xFilial("BQC") + BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)) ) .And. lCritica
		A627RetCri(@aCritica, '06', nValor)
	Else
		nDecresc := 0
		If BQC->BQC_PERCON > 0
			nDecresc := (nValor * BQC->BQC_PERCON) / 100
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona produto da familia no subcontrato...  								  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BT6->(DbSetOrder(1))
	If BT6->(MsSeek( xFilial("BT6")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+BA3->BA3_VERCON+BA3->BA3_SUBCON+BA3->BA3_VERSUB+BA3->BA3_CODPLA+BA3->BA3_VERSAO))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se eh intercambio e nao eh pre-pagamento                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  lInterc .and. BT6->BT6_MODPAG > "1"
			lIntPos := .T.
		Else
			lIntPos := .F.
		Endif
		cModPag := BT6->BT6_MODPAG
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trato gratuidade...                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cGratuito = "1" .and. lCritica
		A627RetCri(@aCritica, '04', nValor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamentos para PESSOA FISICA...                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Elseif cTipo == "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trato gratuidade...                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BH5->(DbSetOrder(1))
	If BH5->(MsSeek(xFilial("BH5")+_cChave)) .and. lCritica
		If cAno+cMes >= BH5->(BH5_ANOINI+BH5_MESINI) .And. cAno+cMes <= BH5->(BH5_ANOFIM+BH5_MESFIM)
			A627RetCri(@aCritica, '04', nValor)
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata cobranca de juros no mes seguinte...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BI3->BI3_COBJUR <> "1"
		nJurDir  := BI3->BI3_TAXDIA
		nTaxDia  := BI3->BI3_JURDIA
	Endif
	cModPag := BI3->BI3_MODPAG
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para intercambio eventual...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInterc
	cInterc := '1'
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cliente...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->( DbSetOrder(1) )
If ! SA1->(MsSeek(xFilial("SA1")+cCodCli+cLoja))
	A627RetCri(@aCritica, '10', nValor)
Endif                                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente pega o prefixo para poder checar a critica abaixo			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGerNumT
	cPrefixo := PLSA625MDa(cAno,cMes,cTTit,cOTit,aMatBa3,_cNivel,_cChave,.T.,cCusOpe)[1]	
	cPrefixo := Eval({|| &cPrefixo })
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consiste a data de emissao informada no lote de cobranca...	        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE1->( dbSetorder(01) )
SE1->( dbSeek(xFilial("SE1")+cPrefixo+Replicate("9",TamSX3("E1_NUM")[1]),.T.) )
SE1->( dbSkip(-1) )
If AllTrim(SE1->E1_PREFIXO) == AllTrim(cPrefixo) .And.	dEmissao < SE1->E1_EMISSAO .And.  GetNewPar('MV_PLSEMIS','1') =='1'
	A627RetCri(@aCritica, '22', nValor)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houve critica ate aqui, retorna imediatamente...                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS510AC")
	aRetPto := ExecBlock("PLS510AC",.F.,.F.,{_cNivel,_cChave,nValor,aCritica,cMes,cAno,cNumCob,aVlrCob})
	
	nValor   := aRetPto[1]
	aCritica := aRetPto[2]
	aVlrCob  := aRetPto[3]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("PLS510AC",1,.F.)
EndIf                                                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se tem critica retorna												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCritica) > 0 .And. !aCritica[1][1]
	Eval(bRest)
	Eval(bRestBA3)
	Return(aCritica)
EndIf            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o numero e o tipo do titulo...                      					³
//³ Foi feito desta forma para que gere o numero do titulo apos tenha checado 	³
//³ Todas as criticas - Evita de fazer lock no sx5 e sx6 para retornar o numero	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGerNumT
	aNumTit  := PLSA625MDa(cAno,cMes,cTTit,cOTit,aMatBa3,_cNivel,_cChave,,cCusOpe)
	cPrefixo := aNumTit[1]
	cNumero  := aNumTit[2]
	cNossoN  := aNumTit[3]
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada p/ retornar o Tipo do Título                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS510TT")
	cTipTit := ExecBlock("PLS510TT",.F.,.F.,{cPrefixo,cNumero,cTipTit})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("PLS510TT",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se os eventos de cobranca estiver em branco eu releio...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(aEventosCb) == "U" 
	aEventosCb := aClone(SetEventos())
Endif
                     
If ValType(aAcertos) == "U" 
	aAcertos := aClone(SetEveAcu())
Endif

If ValType(aLanUsu) == "U" 
	aLanUsu := aClone(SetEveUsr())
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza arquivo de vias de boletos... Digo que foi emitida 1o. via.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSUPT2BOL(_cMatric,dEmissao,1, .T.)

If !Empty(cBanco)
	SA6->(dbSetorder(01))
	SA6->( MsSeek(xFilial("SA6")+cBanco) )
ElseIf !Empty(cPortado+cAgePor+cCCPor)
	SA6->(dbSetorder(01))
	SA6->( MsSeek(xFilial("SA6")+cPortado+cAgePor+cCCPor) )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Begin Tran															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BBT																	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRegBBT := PLSGRVBBT(_cChave,_cNivel,cCodCli,cLoja,nValor,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,;
					  cPrefixo,cNumero,cTipTit,Subs(_cChave,1,4)+cNumCob,cInterc,cModPag,cTipInt,;
					  cOpeDes,dEmissao)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava historico do titulo...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _cNivel <= "5"
	If ExistBlock("PL510BM1")
		aPL510BM1 := Execblock("PL510BM1", .F., .F., aVlrCob)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ LOG																		   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSLOGFAT("PL510BM1",1,.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava acumulados para proxima competencia                           ³
	//| O BK2 eh o espelho do BM1, mas soh que indica o acumulado		    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSGRVBK2(aRetAcu,cAno,cMes,Subs(_cChave,1,4)+cNumCob,cPrefixo,cNumero,cTipTit)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ For na matriz com valores											³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To Len(aVlrCob)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Regra de tipo de servico a ser gravado no BM1...                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTipoSer := ''
		If Len(aPL510BM1) > 0
			If (nPos := Ascan(aPL510BM1, { |x| x[1] == aVlrCob[nInd][3] .And. x[2] == aVlrCob[nInd][4]} )) <> 0
				cTipoSer := aPL510BM1[nPos][3]
			EndIf
		EndIf
		
		If Empty(cTipoSer)
			If (nPos := Ascan(aEventosCB, { |x| x[1] == aVlrCob[nInd][3] } )) <> 0
				cTipoSer := aEventosCB[nPos][19]
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando muda o usuario eh necessario reposicionar o arquivo...       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aVlrCob[nInd,7])
			If cMatUsu <> aVlrCob[nInd,7]
				cMatUsu := aVlrCob[nInd,7]
				nBa1Rec := BA1->( Recno() )
				
				BA1->( DbSetOrder(2) )//BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
				If !BA1->( MsSeek(xFilial("BA1")+cMatUsu) )
					BA1->( DbGoto(nBa1Rec) )
				EndIf
			EndIf
		Else 
			cMatUsu := _cMatric
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem o risco do produto, para fins de calculo do INSS              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipo == '2'  // Pessoa juridica...
			BA3->( dbSetorder(01) )
			BQC->( dbSetorder(01) )
			BT6->( dbSetorder(01) )
			BI3->( dbSetorder(01) )
			
			If !Empty(BA1->BA1_CODPLA)
				If BQC->( dbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMPN+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)) )
					If BT6->( dbSeek(xFilial("BT6")+BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB+BA1->BA1_CODPLA+BA1->BA1_VERSAO)) )
						cRisco := BT6->BT6_RISCO
					EndIf
				EndIf
				_cCodPro := BA1->BA1_CODPLA
				_cVerPro := BA1->BA1_VERSAO
			Else
				If BA3->( dbSeek(xFilial("BA3")+BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC)) )
					If BQC->( dbSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)) )
						If BT6->( dbSeek(xFilial("BT6")+BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB+BA3->BA3_CODPLA+BA3->BA3_VERSAO)) )
							cRisco := BT6->BT6_RISCO
						EndIf
					EndIf
				EndIf
				_cCodPro := BA3->BA3_CODPLA
				_cVerPro := BA3->BA3_VERSAO
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao encontrar no produto do sub, vai ate o cadastro de produto saude...  |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(cRisco)
				If BI3->( dbSeek(xFilial("BI3")+cCodInt+_cCodPro+_cVerPro) )
					cRisco := BI3->BI3_RISCO
				EndIf
			EndIf
			
			If Empty(cRisco)
				cRisco := "0" // Pequeno risco onde nao for informado.
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Array com os totais de cada tipo de lancamento de faturamento...    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRetDebCre := PLSDCTIP(aVlrCob[nInd],cCodDB,cRisco)
		If Len(aRetDebCre) > 0
		             
			aadd(aVlrDebCre,aRetDebCre[1])		
		
		
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Array com os totais de cada tipo de lancamento de faturamento...    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                         
		If (nPosLanc := Ascan(aVlrLanc, {|x| x[1] == aVlrCob[nInd,3] .and.;
											  x[3] == aVlrCob[nInd,4] .and.;
											  x[4] == cRisco })) == 0
			AaDd( aVlrLanc, {aVlrCob[nInd,3],;
							 aVlrCob[nInd,2],;
							 aVlrCob[nInd,4],;
							 cRisco} ) 
		Else
			aVlrLanc[nPosLanc][2] += aVlrCob[nInd,2]
		EndIf
		
		nPosMat := Ascan(aAuxMat, {|x| x[1] == Subs(cMatUsu,1,4)+Subs(cMatUsu,5,4)+Subs(cMatUsu,9,6)+Subs(cMatUsu,15,2) } )
		If nPosMat == 0
			AaDd(aAuxMat,{Subs(cMatUsu,1,4)+Subs(cMatUsu,5,4)+Subs(cMatUsu,9,6)+Subs(cMatUsu,15,2),"001"})
			nPosMat := Len(aAuxMat)
		Else
			aAuxMat[nPosMat,2] := StrZero(Val(aAuxMat[nPosMat,2])+1,3)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem o numero da parcela do usuario...                             ³
		//³ Nao entra caso seja outros debitos/decritos para a empresa.			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BM1->(FieldPos("BM1_NUMPAR")) > 0 .And. !Empty(cMatUsu) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Para opcionais, deve-se considerar o codigo do produto.				³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aVlrCob[nInd,3] == '102'
				nPosNpr := Ascan(aMatNmPr,{|x| 	x[1] == cMatUsu .and.;
												x[3] == aVlrCob[nInd,3] .and.;
												x[4] == aVlrCob[nInd,4] })
			Else
				nPosNpr := Ascan(aMatNmPr,{|x| 	x[1] == cMatUsu .and. x[3] == aVlrCob[nInd,3]})
				
			EndIf
			If nPosNpr == 0
				BM1->( dbSetorder(05) )
				If BM1->( MsSeek(xFilial("BM1")+cMatUsu) )
					cSql := " SELECT MAX(BM1_NUMPAR) MAXIMO FROM "+RetSqlName("BM1")+" "
					cSql += "  WHERE BM1_FILIAL = '"+xFilial("BM1")+"' "
					cSql += "    AND BM1_MATUSU = '"+cMatUsu+"' "
					cSql += "    AND BM1_CODTIP = '"+aVlrCob[nInd,3]+"' "
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Para opcionais, deve-se considerar o codigo do produto.				³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aVlrCob[nInd,3] == '102'
						cSql += "AND BM1_CODEVE = '"+aVlrCob[nInd,4]+"' "
					Endif
					cSql += "AND D_E_L_E_T_ = ' '"
					PlsQuery(cSql,"MAX")
					
					If !MAX->( Eof() )
						cNumPar := StrZero((Val(MAX->MAXIMO)+1),3)
					Else
						cNumPar := '001'
					Endif
					MAX->( dbCloseArea() )
				Else
					cNumPar := '001'
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se houve cobranca de mensalidade retroativa, caso haja, a parcela da ³
				//³ mensalidade atual sera a 002, pois a mensalidade retroativa foi a 001.        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cNumPar == '001' .and. aVlrCob[nInd,3] == '101'
					If (nPosRet := Ascan(aVlrCob,{|x| 	x[7] == cMatUsu .and.;
														x[3] == '118' })) > 0
						cNumPar := '002'
					Endif
				Endif
				
				Aadd(aMatNmPr, {cMatUsu,;
								cNumPar,;
								aVlrCob[nInd,3],;
								Iif(aVlrCob[nInd,3] == '102', aVlrCob[nInd,3],'') })
				
				nPosNpr := Len(aMatNmPr)
			Endif
		Else
			cNumPar := '001'
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava composicao da cobranca...                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSeq := Soma1(cSeq)
		PLSGRVBM1(cMatUsu,_cChave,aVlrCob[nInd],cSeq,_cNivel,lPeriod,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,cCodInt,cNumCob,;
				  cPrefixo,cNumero,cTipTit,cTipoSer,nPosNpr,aMatNmPr,cNumPar,cInterc,cTipInt,cNaturez)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Guardo a composicao da cobranca pois vou precisar dela la embaixo   |
		//| no momento de tratar os acumulados...                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSBM1COM(aAcertos,aVetAux,lGerSE1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Usuario																³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSMATBA1(cMatUsu,Subs(_cChave,1,4)+cNumCob,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,;
				  aVlrCob[nInd],lVldFIELD,aMatBA1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravo como faturado as taxas de identificacao de usuario...         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BM1->BM1_CODTIP == "107" .And. !Empty(cMatUsu)
			cSQL := "UPDATE "+BED->(RetSQLName("BED"))+" SET "
			cSQL += "BED_ANMSFT = '"+cAno+cMes+"', BED_PREFIX = '" + cPrefixo + "', "
			cSQL += "BED_NUMTIT = '" + cNumero + "', BED_TIPTIT = '" + cTipTit + "', "
			cSQL += "BED_INTERC = '" + If(lInterC, "1", "0") + "', "
			cSQL += "BED_NUMCOB = '" + Subs(cMatUsu,1,4) + cNumCob + "' "
			cSQL += "WHERE BED_FILIAL = '"+xFilial("BED")+"' AND "
			cSQL += "BED_CODINT = '"+BM1->BM1_CODINT+"' AND "
			cSQL += "BED_CODEMP = '"+BM1->BM1_CODEMP+"' AND "
			cSQL += "BED_MATRIC = '"+BM1->BM1_MATRIC+"' AND "
			cSQL += "BED_TIPREG = '"+BM1->BM1_TIPREG+"' AND "
			cSQL += "BED_DIGITO = '"+BM1->BM1_DIGITO+"' AND "
			cSQL += "BED_NUMTIT = '      ' AND "
			cSQL += "(BED_FATUR = '1' or BED_FATUR  = '0') AND "
			cSQL += "BED_COBRAR = '1' AND D_E_L_E_T_ = ' '"
			TCSQLExec(cSQL)                            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico reembolso...  rotina antiga        						³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf BM1->BM1_CODTIP == "108"
			SIX->( DbSetOrder(1) )
			If SIX->(MsSeek("BKD4")) .And.PLSALIASEX("BDK") .And. BKD->(FieldPos("BKD_VLRREM")) > 0 .And. BKD->(FieldPos("BKD_FORPAG")) > 0
	
				cChave := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)+cAno+cMes
				BKD->(DbSetOrder(4))
				If BKD->(MsSeek(xFilial("BKD")+cChave))
					While !BKD->(Eof()) .and. BKD->(BKD_FILIAL+BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG+BKD_ANOBAS+BKD_MESBAS) == xFilial("BM1")+cChave
						If BKD->BKD_FORPAG == '0' .and. BKD->BKD_VLRREM > 0 .and. Empty(BKD->BKD_CHVSE1)
							BKD->(Reclock("BKD",.F.))
								BKD->BKD_CHVSE1 := BBT->(BBT_PREFIX+BBT_NUMTIT+BBT->BBT_PARCEL+BBT_TIPTIT)
								BKD->BKD_PLNUCO := BBT->BBT_NUMCOB
							BKD->(Msunlock())
						Endif
						BKD->(DbSkip())
					EndDo
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico reembolso...  rotina nova                          		³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If PLsAliasExi("B44")
				cChave := BM1->(BM1_FILIAL+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)+cAno+cMes
				B44->(DbSetOrder(2))
				If B44->(MsSeek(cChave))
					While !B44->(Eof()) .and. B44->(B44_FILIAL+B44_OPEUSR+B44_CODEMP+B44_MATRIC+B44_TIPREG+B44_ANOPAG+B44_MESPAG) == cChave
						If B44->B44_FORPAG == '0' .and. Empty(B44->(B44_PREFIX+B44_NUM+B44_PARCEL+B44_TIPO))
							// Verificar Reembolso CAMED
							If lDatPagto
								//Verifico se foi informado o banco								
								If B44->(FieldPos("B44_NROBCO")) > 0 
									aAdd(aBanco,B44->B44_NROBCO) //Numero Banco
									aAdd(aBanco,B44->B44_NROAGE) //Numero Agencia
									aAdd(aBanco,B44->B44_NROCTA) //Numero Conta
								Endif								
								BCI->(DbSetOrder(5))//BCI_FILIAL, BCI_OPERDA, BCI_CODRDA, BCI_CODOPE, BCI_CODLDP, BCI_CODPEG, BCI_FASE, BCI_SITUAC    BCI_DATPAG
			   					If BCI->(MsSeek(xFilial("BCI")+B44->(B44_OPERDA+B44_CODRDA+B44_CODEMP+B44_CODLDP+B44_CODPEG))) .And. BCI->BCI_FASE <> "4"
			   						BD5->(DbSetOrder(1))//BD5_FILIAL, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_SITUAC, BD5_FASE, BD5_DATPRO, BD5_OPERDA, BD5_CODRDA
			   						If BD5->(MsSeek(xFilial("BD5")+BCI->(BCI_OPERDA+BCI_CODLDP+BCI_CODPEG) +B44->B44_NUMGUI+ BCI->(BCI_SITUAC+BCI_FASE))) 
			   						  				
			   							BD5->(Reclock("BD5",.F.))
			   								BD5->BD5_FASE := "4" // Faturado
			   							BD5->(MsUnlock())
			   							
			   							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza status	PEG	 											    ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										PLSM190Pro( ,,,,,,,,,,,,.T.,BCI->(Recno()) )
										
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza data de Processamento									    ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										BXU->(dbsetOrder(3))//BXU_FILIAL+BXU_CODINT+DTOS(BXU_DATPAG)+BXU_REEMB
								    	If BXU->(MsSeek(xFilial("BXU")+BD5->BD5_CODOPE+dtos(BCI->BCI_DATPAG)+"1"))
								    	 	If Empty(BXU->BXU_DATPRO)
									    	 	BXU->(RecLock("BXU", .F.))
									              	BXU->BXU_DATPRO := dDataBase
									        	BXU->(MsUnlock())
								        	Endif
								        Endif 
			   						Endif
			   					Endif
		   					Endif
							B44->(Reclock("B44",.F.))
								B44->B44_PREFIX := BBT->BBT_PREFIX
								B44->B44_NUM    := BBT->BBT_NUMTIT
								B44->B44_PARCEL := BBT->BBT_PARCEL
								B44->B44_TIPO   := BBT->BBT_TIPTIT
							B44->(Msunlock())
						EndIf
						B44->(DbSkip())
					EndDo
				EndIf
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravo como faturado as vias de boleto...                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf BM1->BM1_CODTIP == "109"
			BEE->(DbSetOrder(1))
			If BEE->(MsSeek(xFilial("BEE")+Subs(cMatUsu,1,14)+"0"))
				While ! BEE->(Eof()) .And. BEE->(BEE_FILIAL+BEE_CODINT+BEE_CODEMP+BEE_MATRIC+BEE_FATUR) == ;
					xFilial("BEE")+Subs(cMatUsu,1,14)+"0"
					
					BEE->( RecLock("BEE", .F.) )
						BEE->BEE_FATUR 	:= '1'
						BEE->BEE_NUMCOB	:= BM1->BM1_PLNUCO
						BEE->BEE_INTERC := BM1->BM1_INTERC
						BEE->BEE_ANMSFT := Iif(!lCusOpe .And. !lIntPos,(cAno+cMes), cAnoMesAnt)
					BEE->( MsUnlock() )
					
					BEE->( DbSkip() )
				EndDo
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Outros Debitos/Creditos							                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf BM1->BM1_CODTIP $ cCodDB
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se tem a posicao 26													³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aVlrCob[nInd]) > 26
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se tem a posicao 27													³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aVlrCob[nInd,27] > 0  
				
				   BSQ->( DbGoto(aVlrCob[nInd,27]) )
				   
				   PLSATUBSQ(cCodInt+cNumCob,cPrefixo,cNumero,cTipTit)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inclui um lancamendo de deb/cre										³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Elseif aVlrcob[nInd,17] <> "BK2"
				 
					PLSGRVBSQ(cMatUsu,BM1->BM1_CONEMP,BM1->BM1_VERCON,BM1->BM1_SUBCON,;
					   			  BM1->BM1_VERSUB,BM1->BM1_ANO,BM1->BM1_MES,aVlrCob[nInd,3],aVlrCob[nInd,2],;
					   			  Subs(_cChave,1,4)+cNumCob,cPrefixo,cNumero,cTipTit,BG9->BG9_TIPO,_cNivel,BM1->BM1_CODEVE,;
					   			  aVlrCob[nInd,1])
				EndIf   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se a posicao 26 nao existir											³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				If !Empty(cMatUsu)
					BSQ->(	dbSetorder(01) )
					If BSQ->( MsSeek(xFilial("BSQ")+aVlrCob[nInd,17]+cMatUsu+cAno+cMes) )
						PLSATUBSQ(cCodInt+cNumCob,cPrefixo,cNumero,cTipTit)
					EndIf
					
					If BA1->BA1_OUTLAN = "1"
						BA1->( RecLock("BA1", .F.) )
							BA1->BA1_OUTLAN := "0"
						BA1->(MsUnLock())
					EndIf
					
					BA3->(DbSetOrder(1))
					If 	BA3->(MsSeek(	xFilial("BA3") + BM1->BM1_CODINT + BM1->BM1_CODEMP + BM1->BM1_MATRIC + BM1->BM1_CONEMP +;
										BM1->BM1_VERCON + BM1->BM1_SUBCON+BM1->BM1_VERSUB)) .And. BA3->BA3_OUTLAN = "1"
										
						BA3->( RecLock("BA3", .F.) )
							BA3->BA3_OUTLAN := "0"
						BA3->( MsUnLock() ) 
						
					EndIf
				Else
					If lInterc
						_cChave := AllTrim(BM1->BM1_CARGO)+BM1->(BM1_CODEMP+BM1_CONEMP+BM1_VERCON+BM1_SUBCON+BM1_VERSUB)
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ nivel de subcontrato												³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BSQ->(	dbSetorder(04) )
					If BSQ->( MsSeek(xFilial("BSQ")+_cChave+cAno+cMes) )
						While !BSQ->( Eof() ) .And. BSQ->( BSQ_CODINT+BSQ_CODEMP+BSQ_CONEMP+BSQ_VERCON+BSQ_SUBCON+BSQ_VERSUB+BSQ_ANO+BSQ_MES ) == _cChave+cAno+cMes     
							PLSATUBSQ(cCodInt+cNumCob,cPrefixo,cNumero,cTipTit)
							BSQ->( dbSkip() )
						EndDo
					Else
						If  SIX->(MsSeek("BSQ5"))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ nivel de contrato													³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							BSQ->(	dbSetorder(05) )
							If BSQ->( MsSeek(xFilial("BSQ")+_cChave+cAno+cMes) )
								While !BSQ->( Eof() ) .And. BSQ->( BSQ_CODINT+BSQ_CODEMP+BSQ_CONEMP+BSQ_VERCON+BSQ_ANO+BSQ_MES ) == _cChave+cAno+cMes
									PLSATUBSQ(cCodInt+cNumCob,cPrefixo,cNumero,cTipTit)
									BSQ->( DbSkip() )
								EndDo
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			BA3->( DbSetOrder(1) )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pego o lancamento de usuario...                                     ³
		//| Este ponto de entrada tem 2 momentos, o primeiro eh quando eu estou |
		//| apurando os valores o segundo eh qando eu estou gravando o BM1		|
		//| o que diferencia estes momentos eh o parametro de numero 10			|
		//| '1' - ESTOU APURANDO                                                |
		//| '2' - ESTOU GRAVANDO O BM1											|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nI := aScan(aLanUsu,{|x| x[1] == BM1->BM1_CODTIP })) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ garanto o BA3 posicionado											³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BA3->(DbSetOrder(1))
			If 	BA3->(MsSeek(xFilial("BA3") + BM1->BM1_CODINT + BM1->BM1_CODEMP + BM1->BM1_MATRIC + BM1->BM1_CONEMP + BM1->BM1_VERCON + BM1->BM1_SUBCON + BM1->BM1_VERSUB))

				If ExistBlock(aLanUsu[nI,21])
					Execblock(aLanUsu[nI,21],.F.,.F.,{cMatUsu,cAno,cMes,BA3->BA3_FORPAG,{},nil,_cNivel,_cChave,aLanUsu,'2'})
				EndIf

			EndIf
			
			BA3->(DbSetOrder(1))
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Marcando o custo operacional como faturado... BDH	                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TIPOS_COPARTICIPACAO

			If Len(aVlrCob[nInd]) > 26 .And. aVlrCob[nInd][27] > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ nova funcao que alem de atualizar o bdh atualiza as notas e eventos. plsmctmd.prw  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BDH->( DbGoto(aVlrCob[nInd][27]) )
				
				If !FindFunction("PLSNOTXBDH")                                                         
				
					BDH->( RecLock("BDH",.F.) )
						BDH->BDH_STATUS := "0"
						BDH->BDH_OPEFAT := Substr(_cChave,1,4)
						BDH->BDH_NUMFAT := Subs(_cChave,1,4)+cNumCob
						BDH->BDH_PREFIX := cPrefixo
						BDH->BDH_NUMTIT := cNumero
						BDH->BDH_PARCEL := Space(TamSx3("E1_PARCELA")[1])
						BDH->BDH_TIPTIT := cTipTit
					BDH->( MsUnLock() )
					
				Else    	
				    PLSNOTXBDH("0",Substr(_cChave,1,4),Subs(_cChave,1,4)+cNumCob,{cPrefixo,cNumero,Space(TamSx3("E1_PARCELA")[1]),cTipTit},lInterC,,cTipCob,nPosIntTit)
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento do parcelamento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		DbSelectArea("BK2")
		If PLSALIASEX("BK2") .And. BK2->(FieldPos("BK2_PARCEL")) > 0 .And. BK2->(FieldPos("BK2_LOTPAR")) > 0
			cSQL := "UPDATE "+BK2->(RetSQLName("BK2"))+" SET BK2_LOTPAR = 'S', BK2_PLNUCO = '"+Subs(_cChave,1,4)+cNumCob+"' "
			cSQL += " WHERE "
			cSQL += "BK2_FILIAL = '"+xFilial("BK2")+"' AND "
			cSQL += "BK2_CODINT = '"+BM1->BM1_CODINT+"' AND "
			cSQL += "BK2_CODEMP = '"+BM1->BM1_CODEMP+"' AND "
			cSQL += "BK2_MATRIC = '"+BM1->BM1_MATRIC+"' AND "
			cSQL += "BK2_ANO 	<= '"+cAno+"' AND "
			cSQL += "BK2_MES	<= '"+cMes+"' AND "
			cSQL += "(BK2_SALDO	> 0 OR BK2_SALDO2	> 0) AND "
			cSQL += "BK2_PARCEL IN ('S','N') AND " // Indica que utiliza a rotina de parcelamento
			cSQL += "BK2_LOTPAR <> 'S' AND " // Indica se ja foi faturado
			cSQL += "D_E_L_E_T_ = ' '"
			TCSQLExec(cSQL)
		EndIf		
	
	Next
	BA1->( DbSetOrder(1) )
EndIf                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ LOG																				|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSLOGFAT("COMPLEMENTO DA GRAVACAO",1,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ INICIO NOVO MODELO DE GRAVACAO DO SE1, CHAMANDO FUNCAO GENERICA DO WAGNER XAVIER|
//³ Se lNCC estiver ligado vai entrar mesmo assim pq o ERP nao vai gerar titulo     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGerNFBRA .Or. lNCC
	Aadd(aCpoSE1, {"E1_FILIAL"	, xFilial("SE1")} )
	Aadd(aCpoSE1, {'E1_PREFIXO'	, cPrefixo	} )
	Aadd(aCpoSE1, {'E1_SERIE'	, cPrefixo	} )
	Aadd(aCpoSE1, {'E1_NUM'		, cNumero	} )
	Aadd(aCpoSE1, {'E1_PARCELA'	, ''   	} )
	Aadd(aCpoSE1, {'E1_NOMCLI'	, SA1->A1_NREDUZ	} )
	Aadd(aCpoSE1, {'E1_VALLIQ'	, 0			} )
	Aadd(aCpoSE1, {'E1_INSS'	, 0			} )
	Aadd(aCpoSE1, {'E1_COFINS'	, 0			} )
	Aadd(aCpoSE1, {'E1_PIS'		, 0			} )
	Aadd(aCpoSE1, {'E1_CSLL'	, 0 } )
	Aadd(aCpoSE1, {'E1_ISS'     , 0 } )
	Aadd(aCpoSE1, {'E1_VLCRUZ'	, nValor	} )                             
	Aadd(aCpoSE1, {'E1_VALOR'	, nValor	} )
	Aadd(aCpoSE1, {'E1_SALDO'	, nValor	} )
	Aadd(aCpoSE1, {'E1_IRRF'	, 0	} )
	Aadd(aCpoSE1, {"E1_TIPO"	, cTipTit	} )
EndIf

If ( !Empty(cBanco) .Or. !Empty(cPortado+cAgePor+cCCPor) ) .AND. SA6->( Found() )
	Aadd(aCpoSE1, {"E1_PORTADO"	, SA6->A6_COD} )
	Aadd(aCpoSE1, {"E1_AGEDEP"	, SA6->A6_AGENCIA} )
	Aadd(aCpoSE1, {"E1_CONTA"	, SA6->A6_NUMCON} )
Endif

If Len(aBanco) > 0
	Aadd(aCpoSE1, {'E1_BCOCLI'	, aBanco[1]	} )
	Aadd(aCpoSE1, {'E1_AGECLI'	, aBanco[2]	} )
	Aadd(aCpoSE1, {'E1_CTACLI'	, aBanco[3]	} )
Endif

aadd(aCpoSE1, {'E1_TXMOEDA'  , 0  		} )
Aadd(aCpoSE1, {"E1_CLIENTE"	, cCodCli	} )
Aadd(aCpoSE1, {"E1_LOJA"	, cLoja		} )
Aadd(aCpoSE1, {"E1_NATUREZ"	, cNaturez	} )
Aadd(aCpoSE1, {"E1_EMISSAO"	, dEmissao	} )
Aadd(aCpoSE1, {"E1_EMIS1"	, dDataBase	} )
Aadd(aCpoSE1, {"E1_MOEDA"	, 1			} )
Aadd(aCpoSE1, {"E1_OCORREN"	, "01"		} )
Aadd(aCpoSE1, {"E1_FLUXO"	, "S"		} )
Aadd(aCpoSE1, {"E1_STATUS"	, "A"		} )
Aadd(aCpoSE1, {"E1_PROJPMS"	, "2"		} )
Aadd(aCpoSE1, {"E1_VENCORI" , dVencto	} )
Aadd(aCpoSE1, {'E1_DECRESC'	, nDecresc	} )
Aadd(aCpoSE1, {'E1_SDDECRE'	, nDecresc	} )
Aadd(aCpoSE1, {'E1_ACRESC'	, nCobComple	} )
Aadd(aCpoSE1, {'E1_SDACRES'	, nCobComple	} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ calcula novamente o vencimento										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dVencto < dDataBase .And. !lCusOpe
	dVencto := dDataBase + nDias
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava campos padroes do contas a receber...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCpoSE1, {'E1_VENCTO'	, dVencto	} )
Aadd(aCpoSE1, {'E1_VENCREA'	, DataValida(dVencto)	} )
Aadd(aCpoSE1, {'E1_ANOBASE'	, Iif(!lCusOpe .And. !lIntPos,cAno, Subs(cAnoMesAnt,1,4))	} )
Aadd(aCpoSE1, {'E1_MESBASE'	, Iif(!lCusOpe .And. !lIntPos,cMes, Subs(cAnoMesAnt,5,2))	} )
Aadd(aCpoSE1, {'E1_NUMBCO'	, cNossoN	} )
Aadd(aCpoSE1, {'E1_PLNUCOB'	, Subs(_cChave,1,4)+cNumCob	} )
If FunName() $ "PLSA094A,PLSA094B,PLSA094C,PLSA094D"
	cOrigem:= "PLSA090"	
Else
	cOrigem:= "PLSA510"
EndIf
Aadd(aCpoSE1, {'E1_ORIGEM' 	, cOrigem	} )
Aadd(aCpoSE1, {'E1_LA' 	, ""	} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o juros... Geraldo Felix dia 25/03/04                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aJuros := PLSVJURFAM(Subs(_cMatric,9,6), _cNivel, cTipo)
If aJuros[1]
	Aadd(aCpoSE1, {"E1_VALJUR"	, aJuros[2] } )
	Aadd(aCpoSE1, {"E1_PORCJUR" , aJuros[3] } )
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava campos de indentificacao contratual...                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCpoSE1, {'E1_CODINT'	, Subs(_cChave,1,4)	} )
Aadd(aCpoSE1, {'E1_CODEMP'	, Subs(_cChave,5,4)	} )
Aadd(aCpoSE1, {'E1_CODCOR'	, BA3->BA3_CODVEN	} )

If _cNivel == '2'
	Aadd(aCpoSE1, {'E1_CONEMP'	, Substr(_cChave,9,12)	} )
	Aadd(aCpoSE1, {'E1_VERCON'	, Substr(_cChave,21,3)	} )
ElseIf _cNivel == '3'
	Aadd(aCpoSE1, {'E1_CONEMP'	, Substr(_cChave,9,12)	} )
	Aadd(aCpoSE1, {'E1_VERCON'	, Substr(_cChave,21,3)	} )
	Aadd(aCpoSE1, {'E1_SUBCON'	, Substr(_cChave,24,9)	} )
	Aadd(aCpoSE1, {'E1_VERSUB'	, Substr(_cChave,33,3)	} )
	Aadd(aCpoSE1, {'E1_NUMCON'	, BQC->BQC_ANTCON		} )
ElseIf _cNivel $ '4,5'
	Aadd(aCpoSE1, {'E1_MATRIC'	, Substr(_cChave,9,6)	} )
EndIf

If SE1->(FieldPos("E1_BCOCLI")) > 0
	Aadd(aCpoSE1, {'E1_BCOCLI'	, cBcoCli			} )
	Aadd(aCpoSE1, {'E1_AGECLI'	, cAgeCli			} )
	Aadd(aCpoSE1, {'E1_CTACLI'	, cCCCli			} )
Endif
If SE1->(FieldPos('E1_FORMREC')) > 0
	Aadd(aCpoSE1, {'E1_FORMREC'	, cTipoPag			} )
Endif

Aadd(aCpoSE1, {'E1_MULTNAT'	, "2"					} )
Aadd(aCpoSE1, {'E1_VRETIRF'	, 0					} )

If  SE1->(FieldPos("E1_PLORIG")) > 0
	Aadd(aCpoSE1, {'E1_PLORIG'	, cOrig    			} )
Endif 
If  SE1->(FieldPos("E1_CODISS")) > 0
	Aadd(aCpoSE1, {'E1_CODISS'	,""    			} )
Endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apura todos os impostos da fatura... Usa funcao generica do ERP.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGerNFBRA
	If BFQ->(FieldPos("BFQ_INCISS")) > 0 .And. BFQ->(FieldPos("BFQ_INCCON")) > 0
		For nCnt := 1 To Len(aEventosCB)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nova apuracao de impostos com base no BSQ							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aEventosCB[nCnt][1] $ cCodDB .And. Len(aVlrDebCre) > 0
				For nI := 1 to Len(aVlrDebCre)
					If aEventosCB[nCnt][1] == aVlrDebCre[nI][1]
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura base para o IRRF                                              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aVlrDebCre[nI][3])
							cIncIRRF := aVlrDebCre[nI][3]
							cBasIRRF := aVlrDebCre[nI][4]
						Else
							cIncIRRF := aEventosCB[nCnt][4]
							cBasIRRF := aEventosCB[nCnt][6]
						Endif
						If cIncIRRF == '1'
							If PL510AIPT(aVlrDebCre[nI][1],aVlrDebCre[nI][2],aPL510BM1,'1')
								If aEventosCB[nCnt][3] == '1'
									aBases[1] += (aVlrDebCre[nI][16] * Iif(Empty(cBasIRRF), 1, Val(cBasIRRF)))
								Else
									aBases[1] -= (aVlrDebCre[nI][16] * Iif(Empty(cBasIRRF), 1, Val(cBasIRRF)))
								Endif
							Endif
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura base para o COFINS...                                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aVlrDebCre[nI][7])
							cIncCOFI := aVlrDebCre[nI][7]
							cBasCOFI := aVlrDebCre[nI][8]
						Else
							cIncCOFI := aEventosCB[nCnt][9]
							cBasCOFI := aEventosCB[nCnt][10]
						Endif
						If cIncCOFI == '1'
							If PL510AIPT(aVlrDebCre[nI][1],aVlrDebCre[nI][2],aPL510BM1)
								If aEventosCB[nCnt][3] == '1'
									aBases[2] += (aVlrDebCre[nI][16] * Iif(Empty(cBasCOFI),1, Val(cBasCOFI)))
								Else
									aBases[2] -= (aVlrDebCre[nI][16] * Iif(Empty(cBasCOFI),1, Val(cBasCOFI)))
								Endif
							Endif
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura base para o ISS...                                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aVlrDebCre[nI][5])
							cIncISS := aVlrDebCre[nI][5]
							cBasISS := aVlrDebCre[nI][6]
						Else
							cIncISS := aEventosCB[nCnt][7]
							cBasISS := aEventosCB[nCnt][8]
						Endif
						If cIncISS == "1"
							If PL510AIPT(aVlrDebCre[nI][1],aVlrDebCre[nI][2],aPL510BM1,'2')
								If aEventosCB[nCnt][3] == '1'
									aBases[3] += (aVlrDebCre[nI][16] * Iif(Empty(cBasISS),1, Val(cBasISS)))
								Else
									aBases[3] -= (aVlrDebCre[nI][16] * Iif(Empty(cBasISS),1, Val(cBasISS)))
								Endif
							Endif
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura base para o CSLL...                                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aVlrDebCre[nI][10])
							cIncCSLL := aVlrDebCre[nI][10]
							cBasCSLL := aVlrDebCre[nI][11]
						Else
							cIncCSLL := aEventosCB[nCnt][13]
							cBasCSLL := aEventosCB[nCnt][14]
						Endif
						If cIncCSLL == '1'
							If  PL510AIPT(aVlrDebCre[nI][1],aVlrDebCre[nI][2],aPL510BM1)
								If aEventosCB[nCnt][3] == '1'
									aBases[4] += (aVlrDebCre[nI][16] * Iif(Empty(cBasCSLL), 1, Val(cBasCSLL)))
								Else
									aBases[4] -= (aVlrDebCre[nI][16] * Iif(Empty(cBasCSLL), 1, Val(cBasCSLL)))
								Endif
							Endif
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura base para o PIS...                                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aVlrDebCre[nI][15])
							cIncPIS := aVlrDebCre[nI][15]
							cBasPIS := aVlrDebCre[nI][9]
						Else
							cIncPIS := aEventosCB[nCnt][11]
							cBasPIS := aEventosCB[nCnt][12]
						Endif
						If cIncPIS == '1'
							If PL510AIPT(aVlrDebCre[nI][1],aVlrDebCre[nI][2],aPL510BM1)
								If aEventosCB[nCnt][3] == '1'
									aBases[5] += (aVlrDebCre[nI][16] * Iif(Empty(cBasPIS),1, Val(cBasPIS)))
								Else
									aBases[5] -= (aVlrDebCre[nI][16] * Iif(Empty(cBasPIS),1, Val(cBasPIS)))
								Endif
							Endif
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Apura base para o Inss...                                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aVlrDebCre[nI][12])
							cIncINSS  := aVlrDebCre[nI][12]
							cBasINSSN := aVlrDebCre[nI][13]
							cBasINSS1 := aVlrDebCre[nI][14]
						Else
							cIncINSS  := aEventosCB[nCnt][15]
							cBasINSSN := aEventosCB[nCnt][16]
							cBasINSS1 := aEventosCB[nCnt][17]
						Endif
						If cIncINSS == '1'
							If PL510AIPT(aVlrDebCre[nI][1],aVlrDebCre[nI][2],aPL510BM1,'3')
								If aEventosCB[nCnt][3] == '1'
									aBases[6] += (aVlrDebCre[nI][16] * Iif(Empty(cBasINSSN),1, Iif(aVlrDebCre[nI][17] $ '0, ',Val(cBasINSS1),Val(cBasINSSN)) ))
								Else
									aBases[6] -= (aVlrDebCre[nI][16] * Iif(Empty(cBasINSSN),1, Iif(aVlrDebCre[nI][17] $ '0, ',Val(cBasINSS1),Val(cBasINSSN)) ))
								Endif
							Endif
						Endif
					Endif
				Next
			Else              
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apura base para o IRRF                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEventosCB[nCnt][4] == '1'
					aEval(aVlrLanc, { |x| Iif( (AllTrim(x[1]) == AllTrim(aEventosCB[nCnt][1]) .And. PL510AIPT(x[1],x[3],aPL510BM1,'1') ), aBasAx[1] += x[2], NIL)} )
					
					If aEventosCB[nCnt][3] == '1'
						aBases[1] += (aBasAx[1] * Iif( Empty(aEventosCB[nCnt][06]), 1, Val(aEventosCB[nCnt][06])))
					Else
						aBases[1] -= (aBasAx[1] * Iif(Empty(aEventosCB[nCnt][06]), 1, Val(aEventosCB[nCnt][06])))
					Endif             
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apura base para o COFINS...                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEventosCB[nCnt][9] == '1'
					aEval(aVlrLanc, { |x|Iif((x[1] == aEventosCB[nCnt][1] .and. PL510AIPT(x[1],x[3],aPL510BM1)), aBasAx[2] += x[2], NIL)} )
					If aEventosCB[nCnt][3] == '1'
						aBases[2] += (aBasAx[2] * Iif(Empty(aEventosCB[nCnt][10]),1, Val(aEventosCB[nCnt][10])))
					Else
						aBases[2] -= (aBasAx[2] * Iif(Empty(aEventosCB[nCnt][10]),1, Val(aEventosCB[nCnt][10])))
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apura base para o ISS...                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEventosCB[nCnt][7] == '1'
					aEval(aVlrLanc, { |x|Iif((x[1] == aEventosCB[nCnt][1] .and. PL510AIPT(x[1],x[3],aPL510BM1,'2')), aBasAx[3] += x[2], NIL)} )
					If aEventosCB[nCnt][3] == '1'
						aBases[3] += (aBasAx[3] * Iif(Empty(aEventosCB[nCnt][08]),1, Val(aEventosCB[nCnt][08])))
					Else
						aBases[3] -= (aBasAx[3] * Iif(Empty(aEventosCB[nCnt][08]),1, Val(aEventosCB[nCnt][08])))
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apura base para o CSLL...                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEventosCB[nCnt][13] == '1'
					aEval(aVlrLanc, { |x|Iif((x[1] == aEventosCB[nCnt][1] .and. PL510AIPT(x[1],x[3],aPL510BM1)), aBasAx[4] += x[2], NIL)} )
					If aEventosCB[nCnt][3] == '1'
						aBases[4] += (aBasAx[4] * Iif(Empty(aEventosCB[nCnt][14]), 1, Val(aEventosCB[nCnt][14])))
					Else
						aBases[4] -= (aBasAx[4] * Iif(Empty(aEventosCB[nCnt][14]), 1, Val(aEventosCB[nCnt][14])))
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apura base para o PIS...                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEventosCB[nCnt][11] == '1'
					aEval(aVlrLanc, { |x|Iif((x[1] == aEventosCB[nCnt][1] .and. PL510AIPT(x[1],x[3],aPL510BM1)), aBasAx[5] += x[2], NIL)} )
					If aEventosCB[nCnt][3] == '1'
						aBases[5] += (aBasAx[5] * Iif(Empty(aEventosCB[nCnt][12]),1, Val(aEventosCB[nCnt][12])))
					Else
						aBases[5] -= (aBasAx[5] * Iif(Empty(aEventosCB[nCnt][12]),1, Val(aEventosCB[nCnt][12])))
					Endif
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apura base para o Inss...                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aEventosCB[nCnt][15] == '1'
					PL510INSS(aBasAx[6], aBases, aEventosCB[nCnt], aVlrLanc, cTipo, aPL510BM1)
				Endif
			Endif
			aBasAx := {0,0,0,0,0,0}
		Next
	EndIf
EndIf                         
aBases[1]:=Iif(aBases[1]<0,0,aBases[1])
aBases[2]:=Iif(aBases[2]<0,0,aBases[2]) 
aBases[3]:=Iif(aBases[3]<0,0,aBases[3])  
aBases[4]:=Iif(aBases[4]<0,0,aBases[4])
aBases[5]:=Iif(aBases[5]<0,0,aBases[5])
aBases[6]:=Iif(aBases[6]<0,0,aBases[6])
	 
If  SE1->(FieldPos("E1_BASEIRF")) > 0
	Aadd(aCpoSE1, {'E1_BASEIRF'	, aBases[1]} )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Novo modelo de gravacao do SE1, desenvolvida pelo Wagner Xavier...  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAnoRef := cAno
cMesRef := strzero(val(cMes) - 1,2)
If Val(cMesRef) <= 0
	cMesRef := "12"
	cAnoRef := strzero(val(cAno) - 1,4)
EndIf   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do E1																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGerSE1             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera nota/titulo																	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSTOSE1(aCpoSE1,aBases,cMesRef,cAnoRef,cOrigem,lContabiliza,lCusOpe,aVlrCob,cPrefixo,cNumero,nPLGERREC,nPeriod,lNCC,aEventosCb)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta nesta posicao porque o A040DUPREC grava o campo E1_SITUACA como '0' chumbado!! ³
	//³ Nao pode ser  removido																³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrBDF := nValor
	If !SE1->( Eof() )
		SE1->( RecLock("SE1", .F.) )
			SE1->E1_SITUACA  := cSitE1
		SE1->(MsUnLock())    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pega o valor apos a geracao do titulo para que o total no cabecalho fique correto	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlrBDF := SE1->E1_VALOR
	EndIf
	
	If nValor <= 0.03 // Titulo de valor irrisório. Providenia a baixa por cancelamento.
		PL627BXCAN(.F.)
				
		lBaixaCan := .T.		                                               
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("GRAVACAO FINALIZADA DO TITULO",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a posicao do BBT na hora de sua gravacao...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBT->( dbGoto(nRegBBT) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono a natureza do titulo...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SED->( dbSetorder(01) )
SED->( MsSeek(xFilial("SED")+cNaturez) ) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o arquivo BBT com informacoes sobre os impostostos apurados...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BBT->( FieldPos("BBT_BASIRR") ) > 0
	BBT->( RecLock("BBT", .F.) )  
		If GetNewPar('MV_PLSNFBR','0')=='0'
			BBT->BBT_BASIRR := aBases[1]
			BBT->BBT_BASISS := aBases[3]
			BBT->BBT_BASINS := aBases[6]
			BBT->BBT_BASCOF := aBases[2]
			BBT->BBT_BASCSL := aBases[4]
			BBT->BBT_BASPIS := aBases[5]
		Else	
			BBT->BBT_BASIRR := If(SE1->E1_IRRF > 0 ,SE1->E1_VLCRUZ,0)
			BBT->BBT_BASISS := If(SE1->E1_ISS > 0 ,SE1->E1_VLCRUZ,0)
			BBT->BBT_BASINS := SE1->E1_BASEINS
			BBT->BBT_BASCOF := SE1->E1_BASECOF
			BBT->BBT_BASCSL := SE1->E1_BASECSL
			BBT->BBT_BASPIS := SE1->E1_BASEPIS
		Endif    
		BBT->BBT_PERIRF	:= SED->ED_PERCIRF
		BBT->BBT_PERINS := SED->ED_PERCINS
		BBT->BBT_PERCSL := SED->ED_PERCCSL
		BBT->BBT_PERCOF := SED->ED_PERCCOF
		BBT->BBT_PERPIS := SED->ED_PERCPIS
		BBT->BBT_PERISS := GetMV("MV_ALIQISS")
	BBT->( MsUnlock() )
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ APLICA TODAS AS REGRAS DE MUDANCAS DE FAIXA...						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA" .And. !IsInCallStack("PLSA090GRV")
	PLSREGRAMF(cAno,cMes,aVlrCob)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada apos a geracao de um titulo a receber pelo faturamento ³
//³ Exemplos de Uso:                                                        ³
//³ Alterar prefixo, conta contabil, natureza, etc...                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLSGERTF")
	Execblock("PLSGERTF",.F.,.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("PLSGERTF",1,.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento da geracao do lancamento na folha de pagamnto            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGerSE1 .And. SRC->(FieldPos("RC_PLNUCO"))  > 0 .And. PLSALIASEXI("B1T")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vou acumular o total por funcionario + verba           				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 to Len(aVetAux)                                                                                       
		if !lDirf11
			j := aScan(aAcuFun, {|x| x[3]+x[4] == aVetAux[nInd][6]+aVetAux[nInd][7] .And. x[5] == aVetAux[nInd][8] })
		Else
			j := aScan(aAcuFun, {|x| x[3]+x[4] == aVetAux[nInd][6]+aVetAux[nInd][7] .And. x[5] == aVetAux[nInd][8] .And. x[13] == aVetAux[nInd][13] .And. x[14] == aVetAux[nInd][14] .And. x[18] == aVlrCob[nInd][70] })			
		Endif
		If j  == 0
			
			AaDd(aAcuFun,{	aVetAux[nInd][4],;  //[1] VALOR
							aVetAux[nInd][5],;  //[2] TP LANC
							aVetAux[nInd][6],;  //[3] FILIAL FUN
							aVetAux[nInd][7],;  //[4] MATRIC FUN
							aVetAux[nInd][8],;  //[5] VERBA FOLHA
							aVetAux[nInd][1],;  //[6] CODINT
							aVetAux[nInd][2],;  //[7] CODEMP
							aVetAux[nInd][3],;  //[8] MATRIC
							aVetAux[nInd][9],;  //[9] ANO
							aVetAux[nInd][10],; //[10]MES
							aVetAux[nInd][12],; //[11]TIPREG
							aVetAux[nInd][11],; //[12]NUM COB
							aVetAux[nInd][13],; //[13]Tipo de usuário
							aVetAux[nInd][14],;//[14]Tipo de lançamentoo GPE
							aVlrCob[nInd][67],; //[15] tipo do plano                   }) 
							aVlrCob[nInd][68],; //[16] tipo do fornecedor              }) 
							aVlrCob[nInd][69],; //[17]cod fornecedor                  }) 
							aVlrCob[nInd][70],; //[18] cod dependente                   }) 
							aVlrCob[nInd][71]}) //[19] cod do plano                   }) 
						
		Else
			aAcuFun[j][1] += aVetAux[nInd][4]
		Endif
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vou gravar la na folha							           			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 to Len(aAcuFun)
		If aAcuFun[nInd][1] > 0
			cCodB1T := GetSx8Num("B1T","B1T_CODSEQ")
			B1T->(RecLock("B1T",.T.))
				B1T->B1T_FILIAL := xFilial("B1T")
				B1T->B1T_CODSEQ := cCodB1T
				B1T->B1T_CODINT := aAcuFun[nInd][6]
				B1T->B1T_CODEMP := aAcuFun[nInd][7]
				B1T->B1T_MATRIC := aAcuFun[nInd][8]
				B1T->B1T_MES    := aAcuFun[nInd][10]
				B1T->B1T_ANO    := aAcuFun[nInd][9]
				B1T->B1T_VALOR  := aAcuFun[nInd][1]
				B1T->B1T_PLNUCO := aAcuFun[nInd][12]
				B1T->B1T_AGFTFU := aAcuFun[nInd][3]
				B1T->B1T_AGMTFU := aAcuFun[nInd][4]
			   	B1T->B1T_VERSIG := aAcuFun[nInd][5]
				B1T->B1T_CODBBT := BBT->BBT_CODIGO
				B1T->B1T_RGIMP  := '0'
			 
			B1T->(MsUnLock())                    
			
			If !ldirf11
				SRC->(dbSetOrder(1))//RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ  			 
				
				If Empty(aAcuFun[nInd][5])
					CoNout("O lançamento ("+AllTrim(aAcuFun[nInd][2])+") está sem verba cadastrada.")
				EndIf
				
				cChvSRC := aAcuFun[nInd][3]+;
							AllTrim(aAcuFun[nInd][4])+;
							PadR(aAcuFun[nInd][5],Len(SRC->RC_PD))+;
							AllTrim(Posicione("SRA",1,aAcuFun[nInd][3]+aAcuFun[nInd][4],"RA_CC"))			
	
				nSeq := 0			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Procuro o registro na folha usando a filial do funcionário aAcuFun[nInd][3	³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
													
				If SRC->(MsSeek(cChvSRC))
					While !SRC->(Eof()) .And. AllTrim(cChvSRC) == AllTrim(SRC->(RC_FILIAL+RC_MAT+RC_PD+RC_CC))
						nSeq ++
						SRC->(DbSkip())
					EndDo
				EndIf	
				
				SRC->(RecLock("SRC",.T.))
					SRC->RC_FILIAL := aAcuFun[nInd][3]
					SRC->RC_MAT    := aAcuFun[nInd][4]
					SRC->RC_PD     := aAcuFun[nInd][5]
					SRC->RC_TIPO1  := "V"
					SRC->RC_VALOR  := aAcuFun[nInd][1]
					SRC->RC_CC     := Posicione("SRA",1,aAcuFun[nInd][3]+aAcuFun[nInd][4],"RA_CC")
					SRC->RC_TIPO2  := "I"
					SRC->RC_PLNUCO := aAcuFun[nInd][12]
					If SRC->(FieldPos("RC_CODB1T")) > 0
						SRC->RC_CODB1T := cCodB1T
					Endif
					SRC->RC_SEQ    := Soma1(StrZero(nSeq,1))
				SRC->(MsUnLock())
			Else
			    
			                  //RHR_FILIAL+   RHR_MAT+            RHR_COMPPG+RHR_ORIGEM+       RHR_CODIGO+         RHR_TPLAN     
				              //+RHR_TPFORN+RHR_CODFOR+RHR_TPPLAN+RHR_PLANO+RHR_PD
				If !(RHR->(DbSeek(aAcuFun[nInd][3]+aAcuFun[nInd][4]+(cAno+cMes)+aAcuFun[nInd][13]+aAcuFun[nInd][18]+aAcuFun[nInd][14]+;
				aAcuFun[nInd][16]+aAcuFun[nInd][17]+aAcuFun[nInd][15] +aAcuFun[nInd][19]+aAcuFun[nInd][5])))
					RHR->(RecLock("RHR",.T.))
					
					RHR->RHR_FILIAL:= aAcuFun[nInd][3]
					RHR->RHR_MAT   := aAcuFun[nInd][4]
					RHR->RHR_COMPPG:= cAno+cMes
					RHR->RHR_ORIGEM:= aAcuFun[nInd][13]
					RHR->RHR_CODIGO:= aAcuFun[nInd][18]
					RHR->RHR_TPLAN:=  aAcuFun[nInd][14]
					RHR->RHR_TPFORN:= aAcuFun[nInd][16]
					RHR->RHR_CODFOR:= aAcuFun[nInd][17]
					RHR->RHR_TPPLAN:= aAcuFun[nInd][15]
					RHR->RHR_PLANO := aAcuFun[nInd][19]
					RHR->RHR_PD    := aAcuFun[nInd][5]  
					RHR->RHR_VLRFUN:= aAcuFun[nInd][1]
					RHR->RHR_DATA  := ddatabase
					RHR->RHR_PLNUCO:= aAcuFun[nInd][12]
					RHR->(MsUnlock())			
			
			    Else
					RHR->(RecLock("RHR",.F.))
								    
					RHR->RHR_VLRFUN+= aAcuFun[nInd][1]
					
					RHR->(MsUnlock())			
			    
			    
			    
			    Endif
			                       
				//devo gerar RHO qdo se tratar de co-participaçao e reembolso
				If aAcuFun[nInd][14] <> "1"
					RHO->(RecLock("RHO",.T.))
					
					RHO->RHO_FILIAL:= aAcuFun[nInd][3]
					RHO->RHO_MAT   := aAcuFun[nInd][4]
					RHO->RHO_COMPPG:= cAno+cMes
					RHO->RHO_ORIGEM:= aAcuFun[nInd][13]
					RHO->RHO_CODIGO:= aAcuFun[nInd][18]
					RHO->RHO_TPLAN:=  Iif(aAcuFun[nInd][14]=='2','1','2')
					RHO->RHO_TPFORN:= aAcuFun[nInd][16]
					RHO->RHO_CODFOR:= aAcuFun[nInd][17]
					RHO->RHO_PD    := aAcuFun[nInd][5]  
					RHO->RHO_VLRFUN:= aAcuFun[nInd][1]
					RHO->RHO_DTOCOR:= ddatabase
					RHO->RHO_PLNUCO:= aAcuFun[nInd][12]
					RHO->(MsUnlock())			
							
				
			
				Endif			
			Endif
			B1T->(ConfirmSX8())
		Endif
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("LANCAMENTOS NA FOLHA",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados da area no arquivo de contratos...                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
Eval(bRestBA3)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Geracao do titulo OK. Retorno positivo da funcao...                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lBaixaCan
	// Anota a critica de contrato gratuito no mes.
	A627RetCri(@aCritica, '04', nValor)
	
Else
	If Len(aCritica) == 0
		A627RetCri(@aCritica, '01', nVlrBDF, .T.,aMatBA1)
	EndIf
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ End Transaction														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina																	|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( aCritica )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³A510JUROS³ Autor ³Geraldo Felix Junior    ³ Data ³ 26.01.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ cobranca de juros no mes seguinte...                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Uso       ³ Chamar essa funcao de dentro do ponto de entrada SACI008   ³±±±
±±³          ³ que eh executado apos a baixa do titulo...            08   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS510JR()
LOCAL nJuros  := 0
LOCAL cCodLan := ''
LOCAL __cNivel:= ''
LOCAL cSql    := ''
LOCAL lCobJur := .F.
LOCAL nCount  := 0
LOCAL lRet	  := .T.
LOCAL nRegSE5 := SE5->( Recno() ) // Salva recno do SE5.
LOCAL cChvNiv := ''
LOCAL aLastFat:= {}
Local cTipReg	:= GetNewPar("MV_PLTRTIT","00")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for baixa por cancelamento nao calcula juros para o mes seguinte... |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE5->E5_MOTBX == GetNewPar("MV_PLMOTBC","CAN")
	Return(.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de faturamento de juros no mes seguinte..
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := "SELECT BSP_CODSER FROM "+RetSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSP")+"' "
cSql += "AND BSP_CODLAN = '111' "
cSql += "AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql, "TRB510Jr")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conta os registros obtidos... permitido no maximo 1 registro...     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB510Jr->( dbEval({|| nCount ++ }) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o retorno eh valido...                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCount == 0
	TRB510Jr->(dbClosearea())
	Return()
	
Elseif nCount > 1
	MsgAlert(STR0025+; //"Existe mais de um TIPO DE LANC. DE DEBITO/CREDITO relacionado ao codigo '111', "
	STR0026) //"referente a juros no mes seguinte, cadastrado no sistema! Nao foi gerado lancamento de debito referente a juros no mes seguinte."
	lRet := .F.
	
Else
	TRB510Jr->( dbGotop() )
	cCodLan	 := TRB510Jr->BSP_CODSER
	
Endif

If !( BSQ->( FieldPos("BSQ_PREORI") ) > 0 .and.;
	BSQ->( FieldPos("BSQ_NUMORI") ) > 0 .and.;
	BSQ->( FieldPos("BSQ_PARORI") ) > 0 .and.;
	BSQ->( FieldPos("BSQ_TIPORI") ) > 0 )
	
	MsgAlert(STR0014) //"Os campos nescessarios para o calculo dos juros devidos para o mes seguinte nao existem na base de dados! "
	//"Providenciar a criacao dos campos BSQ_PREFJR, BSQ_NUMTJR, BSQ_PARCJR, BSQ_TIPTJR."
	//"Nao foi gerado lancamento de debito referente a juros no mes seguinte."
	
	lRet := .F.
Endif

dbSelectarea("SIX")
If !SIX->( dbSeek("BSQ5") )
	
	MsgAlert(STR0015) //"O indice numero 5 do arquivo BSQ nao existe na base de dados. Providenciar indice de ordem 5 com a seguinte "
	//"chave: BSQ_FILIAL + BSQ_PREORI + BSQ_NUMORI + BSQ_PARORI + BSQ_TIPORI."
	//"Nao foi gerado lancamento de debito referente a juros no mes seguinte.
	
	lRet := .F.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area de trabalho temporaria...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB510Jr->(dbClosearea())

If !lRet
	Return(lRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula juros devidos e nao pagos...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nJuros := CalcJrDev(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento caso o CalcJrDev retorne o nJuros nulo					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nJuros == NIL
  nJuros := 0
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada que permite definir se deve, ou nao, gravar um debito para o mes seguinte referente |
//| aos juros que nao foram pagos na baixa do titulo. Retornar .T. ou .F. - Sandro 15/02/2006            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS510GRJR") .And. nJuros > 0
	lCobJur := ExecBlock("PLS510GRJR",.F.,.F.,{ SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->(RecNo()),nJuros })
	
	If ValType(lCobJur) <> "L"
		lCobJur := .T.
	EndIf
	If ! lCobJur
		nJuros := 0 // Zero "nJuros" para que nao grave o Debito para o mes seguinte
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("PLS510GRJR",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao original do SE5...                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE5->( dbGoto(nRegSE5) )

If nJuros > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona empresa...                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BG9->( dbSetorder(01) )
	BG9->( dbSeek(xFilial("BG9")+SE1->E1_CODINT+SE1->E1_CODEMP) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa pessoa fisica...                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BG9->BG9_TIPO == '1'
		BA3->( dbSetorder(01) )
		BA3->( dbSeek(xFilial("BA3")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_MATRIC) )
		
		BA1->( dbSetorder(02) )
		BA1->( dbSeek(xFilial("BA1")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_MATRIC+cTipReg) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona Produto...                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BI3->( dbSetorder(01) )
		BI3->( dbSeek(xFilial("BI3")+BA3->BA3_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e permitido cobrar juros deste produto...               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lCobJur := BI3->BI3_COBJUR == '1'
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a chave de pesquisa para o nivel de cobranca...               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChvNiv := BA3->( BA3_CODINT + BA3_CODEMP + BA3_MATRIC )
		
		__cNivel := '4'
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pessoa juridica, analisa o nivel de cobranca...                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona a familia... caso o nivel esteja nela, ja deixa posicionado |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA3->( dbSetorder(01) )
		BA3->( dbSeek(xFilial("BA3")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_MATRIC) )
		
		BBT->( dbSetorder(07) )
		BBT->( msSeek(xFilial("BBT")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO) )
		
		__cNivel := BBT->BBT_NIVEL // Nivel de cobranca...
		lCobJur:= .F.
		
		If __cNivel == '1' // Empresa
			If BG9->( FieldPos("BG9_COBJUR") ) > 0
				BG9->( dbSetorder(01) )
				If BG9->( dbSeek(xFilial("BG9")+SE1->E1_CODINT+SE1->E1_CODEMP) )
					lCobJur := BG9->BG9_COBJUR == '1'
				Endif
			Endif
			cChvNiv := SE1->E1_CODINT+SE1->E1_CODEMP
			
		Elseif __cNivel == '2' // Contrato
			If BT5->( FieldPos("BT5_COBJUR") ) > 0
				BT5->( dbSetorder(01) )
				If BT5->( dbSeek(xFilial("BT5")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_CONEMP+SE1->E1_VERCON) )
					lCobJur := BT5->BT5_COBJUR == '1'
				Endif
			Endif
			cChvNiv := SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_CONEMP+SE1->E1_VERCON
			
		Elseif __cNivel == '3'  // Sub contrato
			If BQC->( FieldPos("BQC_COBJUR") ) > 0
				BQC->( dbSetorder(01) )
				If BQC->( dbSeek(xFilial("BQC")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_CONEMP+;
					SE1->E1_VERCON+SE1->E1_SUBCON+SE1->E1_VERSUB) )
					lCobJur := BQC->BQC_COBJUR == '1'
				Endif
			Endif
			cChvNiv := SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_CONEMP+SE1->E1_VERCON+SE1->E1_SUBCON+SE1->E1_VERSUB
			
		Elseif __cNivel == '4'  // Familia
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for pessoa juridica e o nivel de cob. estiver na familia, pega do prod. do sub. |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !BA3->( Eof() )
				BT6->( dbSetorder(01) )
				If BT6->( dbSeek(xFilial("BT6")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+;
												 BA3->BA3_VERCON+BA3->BA3_SUBCON+BA3->BA3_VERSUB+;
												 BA3->BA3_CODPLA+BA3->BA3_VERSAO) )
												 
					lCobJur := BT6->BT6_COBJUR == '1'
					
					BA1->( dbSetorder(02) )
					BA1->( dbSeek(xFilial("BA1")+SE1->E1_CODINT+SE1->E1_CODEMP+SE1->E1_MATRIC+cTipReg) )
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta a chave de pesquisa para o nivel de cobranca...               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChvNiv := BA3->( BA3_CODINT + BA3_CODEMP + BA3_MATRIC )
			
		Endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso nao esteja parametrizado para cobrar, retorna...               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lCobJur
		Return(.F.)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica qual o ultimo faturamento do nivel de cobranca...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLastFat := PLLastFat(__cNivel,cChvNiv)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cacula data para cobranca do juros devido...                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cProxMes := StrZero((Val(aLastFat[2])+1),2)
	cAno	 := aLastFat[1]
	
	If cProxMes > '12'
		cProxMes := '01'
		cAno	 := StrZero((Val(cAno)+1),4)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Lanca um debito para o titular da familia...                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	
	BSQ->( Reclock("BSQ",.T.) )
	BSQ->BSQ_FILIAL := xFilial("BSQ")
	BSQ->BSQ_CODSEQ := GETSX8NUM("BSQ","BSQ_CODSEQ")
	If BG9->BG9_TIPO == '1' .OR. __cNivel == '4'
		BSQ->BSQ_USUARI := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
	Endif
	BSQ->BSQ_CODINT := SE1->E1_CODINT
	BSQ->BSQ_CODEMP := SE1->E1_CODEMP
	BSQ->BSQ_MATRIC := SE1->E1_MATRIC
	BSQ->BSQ_CONEMP := SE1->E1_CONEMP
	BSQ->BSQ_VERCON := SE1->E1_VERCON
	BSQ->BSQ_SUBCON := SE1->E1_SUBCON
	BSQ->BSQ_VERSUB := SE1->E1_VERSUB
	BSQ->BSQ_ANO	:= cAno
	BSQ->BSQ_MES	:= cProxMes
	BSQ->BSQ_CODLAN	:= cCodLan
	BSQ->BSQ_TIPO	:= '1'
	BSQ->BSQ_VALOR	:= nJuros
	
	BSQ->BSQ_PREORI := SE1->E1_PREFIXO
	BSQ->BSQ_NUMORI := SE1->E1_NUM
	BSQ->BSQ_PARORI := SE1->E1_PARCELA
	BSQ->BSQ_TIPORI := SE1->E1_TIPO
	BSQ->BSQ_SEQ	:= SE5->E5_SEQ
	
	BSQ->BSQ_TIPEMP := BG9->BG9_TIPO // Pessoa Fisica/Juridica
	BSQ->BSQ_AUTOMA := '1'
	BSQ->BSQ_COBNIV := __cNivel
	BSQ->( MsUnlock() )
	
	End Transaction
	ConfirmSx8()
	If ExistBlock("PLS510BS")
		ExecBlock("PLS510BS",.F.,.F.,{ SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->(RecNo()),BSQ->(RecNo())})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ LOG																		   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSLOGFAT("PLS510BS",1,.F.)
	EndIf
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSAJUROS ºAutor  ³Geraldo Felix Juniorº Data ³  05/27/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cancela o debito gerado contra o nivel de cobranca, caso o  º±±
±±º          ³o movimento de origem seja cancelado no financeiro.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLS510CJR() // FA070CAN()
LOCAL lRet := .T.

If !( BSQ->( FieldPos("BSQ_PREORI") ) > 0 .and.;
	BSQ->( FieldPos("BSQ_NUMORI") ) > 0 .and.;
	BSQ->( FieldPos("BSQ_PARORI") ) > 0 .and.;
	BSQ->( FieldPos("BSQ_TIPORI") ) > 0 )
	
	MsgAlert(STR0016) //"Os campos nescessarios para o estorno dos juros devidos para o mes seguinte nao existem na base de dados!
	//"Providenciar a criacao dos campos BSQ_PREORI, BSQ_NUMORI, BSQ_PARORI, BSQ_TIPORI."
	//"O lancamento de debito referente a juros no mes seguinte nao foi estornada."
	
	lRet := .F.
Endif

dbSelectarea("SIX")
If !SIX->( dbSeek("BSQ5") )
	
	MsgAlert(STR0017) //"O indice numero 5 do arquivo BSQ nao existe na base de dados. Providenciar indice de ordem 5 com a seguinte "+;
	//"chave: BSQ_FILIAL + BSQ_PREORI + BSQ_NUMORI + BSQ_PARORI + BSQ_TIPORI."
	//"O lancamento de debito referente a juros no mes seguinte nao foi estornada.
	
	lRet := .F.
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estorna lancamento de debito da familia, preciso do SE5 posicionado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BSQ->( dbSetorder(05) )
	If BSQ->( dbSeek(xFilial("BSQ")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE5->E5_SEQ) )
		If !Empty(BSQ->BSQ_NUMTIT)
			MsgAlert(STR0018) //"Este titulo gerou um debito referente a JUROS quando foi baixado e este debito ja foi faturado! O movimento de debito nao sera excluido."
		Else
			If ExistBlock("PLS510CN")
				ExecBlock("PLS510CN",.F.,.F.,{BSQ->(Recno()),SE1->(Recno())})
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ LOG																		   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PLSLOGFAT("PLS510CN",1,.F.)
			EndIf
			BSQ->( RecLock("BSQ", .F.) )
			BSQ->( DbDelete() )
			BSQ->( msUnlock() )
		Endif
	Endif
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA510CD  ³ Autor ³ Antonio de Padua     ³ Data ³ 27.02.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna proximo codigo da sequencia de ttitulos               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA510Cd()
LOCAL nRet    := 0
LOCAL nOrdBBT := BBT->(IndexOrd())

BBT->(DbSetOrder(nOrdBBT))

nRet := GetSx8Num("BBT","BBT_CODIGO")

BBT->( ConfirmSx8() )

Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL510AIPT ºAutor  ³Geraldo Felix Juniorº Data ³  08/15/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Analiza se devera gerar impostos para a combinacao de       º±±
±±º          ³lancamento de faturamento x produto.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PL510AIPT(cLanc, cProd, aPL510BM1,cImp)
LOCAL lRet := .T.
LOCAL nPos := 0

If Len(aPL510BM1) > 0 .And. (nPos := Ascan( aPL510BM1, {|x| x[1]== cLanc .and. x[2] == cProd} )) <> 0
	If cImp == '1'
		lRet := aPL510BM1[nPos][4][1]
	Elseif cImp == '2'
		lRet := aPL510BM1[nPos][5][1]
	Elseif cImp == '3'
		lRet := aPL510BM1[nPos][6][1]
	Else
		lRet := aPL510BM1[nPos][7][1]
	Endif
Endif

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLA510INSSºAutor  ³Geraldo Felix Jr.   º Data ³  01/17/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apura base do INSS de acordo com o risco.                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PL510INSS(aBasAx, aBases, aEventosCB, aVlrLanc, cTipo, aPL510BM1)
LOCAL i

For i := 1 To Len(aVlrLanc)
	If aVlrLanc[i][1] == aEventosCB[1] .and. PL510AIPT(aVlrLanc[i][1],aVlrLanc[i][3],aPL510BM1,'3')
		If aEventosCB[3] == '1'
			aBases[6] += (aVlrLanc[i][2] * Iif(Empty(aEventosCB[16]),1, Iif(aVlrLanc[i][4] $ '0, ',Val(aEventosCB[17]),Val(aEventosCB[16])) ))
		Else
			aBases[6] -= (aVlrLanc[i][2] * Iif(Empty(aEventosCB[16]),1, Iif(aVlrLanc[i][4] $ '0, ',Val(aEventosCB[17]),Val(aEventosCB[16])) ))
		Endif
	Endif
Next

Return(NIL)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSGRVBSQ ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava BSQ												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGRVBSQ(cMatUsu,cConEmp,cVerCon,cSubCon,cVerSub,cAno,cMes,cCodLan,nValor,;
					cNumCob,cPrefixo,cNumero,cTipTit,cTpEmp,cNivel,cCodPro,cTipo)
					
LOCAL nNumBSQ 	:= GETSX8NUM("BSQ","BSQ_CODSEQ")
DEFAULT cTipo 	:= BSP->( Posicione("BSP",1,xFilial("BSP")+cCodLan,"BSP_TIPSER") )
DEFAULT cCodPro	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conforma a gravacao													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSQ->( ConfirmSx8() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSQ->( RecLock("BSQ",.T.) )
	BSQ->BSQ_FILIAL := xFilial("BSQ")
	BSQ->BSQ_CODSEQ := nNumBSQ
	BSQ->BSQ_USUARI := cMatUsu
	BSQ->BSQ_CODINT := Subs( cMatUsu,atCodOpe[1],atCodOpe[2] )
	BSQ->BSQ_CODEMP := Subs( cMatUsu,atCodEmp[1],atCodEmp[2] )
	BSQ->BSQ_CONEMP := cConEmp
	BSQ->BSQ_VERCON := cVerCon
	BSQ->BSQ_SUBCON := cSubCon
	BSQ->BSQ_VERSUB := cVerSub
	BSQ->BSQ_MATRIC := Subs( cMatUsu,atMatric[1],atMatric[2] )
	BSQ->BSQ_ANO    := cAno
	BSQ->BSQ_MES    := cMes
	BSQ->BSQ_CODLAN := cCodLan
	BSQ->BSQ_VALOR  := nValor
	BSQ->BSQ_TIPO   := cTipo
	BSQ->BSQ_NUMCOB := cNumCob
	BSQ->BSQ_PREFIX := cPrefixo
	BSQ->BSQ_NUMTIT := cNumero
	BSQ->BSQ_TIPTIT := cTipTit
	BSQ->BSQ_TIPEMP := cTpEmp
	BSQ->BSQ_AUTOMA := "X"
	BSQ->BSQ_COBNIV := cNivel
	If BSQ->( FieldPos("BSQ_CODPRO") ) > 0
		BSQ->BSQ_CODPRO := cCodPro
	EndIf	
BSQ->( MsUnLock() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSGRVBSQ ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava BK2												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGRVBK2(aRetAux,cAno,cMes,cNumCob,cPrefixo,cNumero,cTipTit)
LOCAL nInd		:= 0
LOCAL nIndI		:= 0
LOCAL aRetAcu	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	PLSALIASEX("BK2") .And. BK2->(FieldPos("BK2_SALDO"))  > 0 .And.;
	BK2->(FieldPos("BK2_DIGITO")) > 0 .And. BK2->(FieldPos("BK2_PLNUCO")) > 0 .And.;
	BK2->(FieldPos("BK2_PREFIX")) > 0 .And. BK2->(FieldPos("BK2_NUMTIT")) > 0 .And.;
	BK2->(FieldPos("BK2_TIPTIT")) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao															³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nIndI := 1 To Len(aRetAux)
	
		aRetAcu := aClone(aRetAux[nIndI])
		
		If Len(aRetAcu) > 0
		
			For nInd := 1 To Len(aRetAcu)
			    If Iif( Len(aRetAcu[nInd]) >= 44, !aRetAcu[nInd][44], .T. ) // Verifica o parcelamento
					BK2->(RecLock("BK2",.T.))
						BK2->BK2_FILIAL := xFilial("BK2")
						BK2->BK2_CODINT := subs(aRetAcu[nInd][07],1,4)
						BK2->BK2_CODEMP := subs(aRetAcu[nInd][07],5,4)
						BK2->BK2_MATRIC := subs(aRetAcu[nInd][07],9,6)
						BK2->BK2_TIPREG := subs(aRetAcu[nInd][07],15,2)
						BK2->BK2_DIGITO := subs(aRetAcu[nInd][07],17,1)
						BK2->BK2_ANO    := cAno
						BK2->BK2_MES    := cMes
						BK2->BK2_SALDO  := aRetAcu[nInd][24]
						BK2->BK2_SALDO2 := aRetAcu[nInd][25]
						BK2->BK2_PROPRI := subs(aRetAcu[nInd][3],1,1)
						BK2->BK2_CODLAN := subs(aRetAcu[nInd][3],2,2)
						BK2->BK2_PLNUCO := cNumCob
						BK2->BK2_PREFIX := cPrefixo
						BK2->BK2_NUMTIT := cNumero
						BK2->BK2_TIPTIT := cTipTit
					BK2->(MsUnLock())
				 EndIf
			Next
			
		EndIf	
	Next
EndIf              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa da Memoria													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetAux := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSDCTIP  ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ totais de cada tipo de lancamento de faturamento			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDCTIP(aVlrCob,cCodDB,cRisco)
LOCAL aVlrDebCre := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  BSQ->(FieldPos("BSQ_INCIR"))  > 0 .and. BSQ->(FieldPos("BSQ_REGCIR")) > 0 .and. BSQ->(FieldPos("BSQ_INCISS")) > 0 .and.;
	BSQ->(FieldPos("BSQ_REGCIS")) > 0 .and. BSQ->(FieldPos("BSQ_INCCON")) > 0 .and. BSQ->(FieldPos("BSQ_REGCCO")) > 0 .and.;
	BSQ->(FieldPos("BSQ_INCPIS")) > 0 .and. BSQ->(FieldPos("BSQ_REGCPI")) > 0 .and. BSQ->(FieldPos("BSQ_INCCSL")) > 0 .and.;
	BSQ->(FieldPos("BSQ_REGCCS")) > 0 .and. BSQ->(FieldPos("BSQ_INCINS")) > 0 .and. BSQ->(FieldPos("BSQ_REGCIN")) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura Lancamento													³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aVlrCob[3] $ cCodDB
		
		If Len(aVlrCob) > 26 .And. aVlrCob[27] > 0
		
			BSQ->( DbGoto(aVlrCob[27]) )

			AaDd( aVlrDebCre, {	aVlrCob[3],; 	 	//[1]
								aVlrCob[4],; 		//[2]
								BSQ->BSQ_INCIR ,;  	//[3]
								BSQ->BSQ_REGCIR,;  	//[4]
								BSQ->BSQ_INCISS,;  	//[5]
								BSQ->BSQ_REGCIS,;  	//[6]
								BSQ->BSQ_INCCON,;  	//[7]
								BSQ->BSQ_REGCCO,;  	//[8]
								BSQ->BSQ_REGCPI,;  	//[9]
								BSQ->BSQ_INCCSL,;  	//[10]
								BSQ->BSQ_REGCCS,;  	//[11]
								BSQ->BSQ_INCINS,;  	//[12]
								BSQ->BSQ_REGCIN,;  	//[13]
								BSQ->BSQ_REGCI1,;  	//[14]
								BSQ->BSQ_INCPIS,;  	//[15]
								BSQ->BSQ_VALOR ,;  	//[16]
								cRisco})           	//[17]
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aVlrDebCre)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSGRVBM1 ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava BM1												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGRVBM1(cMatUsu,_cChave,aVlrCob,cSeq,_cNivel,lPeriod,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,;
					cCodInt,cNumCob,cPrefixo,cNumero,cTipTit,cTipoSer,nPosNpr,aMatNmPr,cNumPar,cInterc,cTipInt,cNaturez)       
Default cNaturez := " "					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BM1->( RecLock("BM1",.T.) )
	BM1->BM1_FILIAL := xFilial("BM1")
	BM1->BM1_CODINT := Iif(!Empty(cMatUsu),Subs(cMatUsu,1,4) , Subs(_cChave,atCodOpe[1],atCodOpe[2]))
	BM1->BM1_CODEMP := Iif(!Empty(cMatUsu),Subs(cMatUsu,5,4) , Subs(_cChave,atCodEmp[1],atCodEmp[2]))
	
	If Len(aVlrCob) > 15 .And. ValType(aVlrCob[16]) = "C"
		BM1->BM1_ALIAS := aVlrCob[16]
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o registro estiver vindo da BSQ ( Debitos / Creditos ), grava    ³
	//| para o nivel de cobranca                                            |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cMatUsu)
		If _cNivel == '2'
			BM1->BM1_CONEMP := SubStr(_cChave,09, 12)
			BM1->BM1_VERCON := SubStr(_cChave,21, 03)
		ElseIf _cNivel == '3'
			BM1->BM1_CONEMP := SubStr(_cChave,09, 12)
			BM1->BM1_VERCON := SubStr(_cChave,21, 03)
			BM1->BM1_SUBCON := SubStr(_cChave,24, 09)
			BM1->BM1_VERSUB := SubStr(_cChave,33, 03)
		EndIf
	Else
		BM1->BM1_CONEMP := BA1->BA1_CONEMP
		BM1->BM1_VERCON := BA1->BA1_VERCON
		If BM1->BM1_ALIAS == "BSQ" .and. cPaisLoc == "BRA"
			If _cNivel > '2'
				BM1->BM1_SUBCON := BA1->BA1_SUBCON
				BM1->BM1_VERSUB := BA1->BA1_VERSUB
			EndIf
			If _cNivel > '3' .Or. !Empty(BSQ->BSQ_USUARI)
				BM1->BM1_MATRIC := Subs(cMatUsu,9,6)
				BM1->BM1_TIPREG := Subs(cMatUsu,15,2)
				BM1->BM1_DIGITO := IIf(Len(cMatUsu) >16, Right(cMatUsu,1), '')
				BM1->BM1_MATUSU := cMatUsu
				BM1->BM1_NOMUSR := PLNOMUSR(cMatUsu)
				BM1->BM1_SEXO   := BA1->BA1_SEXO
				BM1->BM1_GRAUPA := BA1->BA1_GRAUPA
				BM1->BM1_TIPUSU := BA1->BA1_TIPUSU
			EndIf
		Else
			BM1->BM1_SUBCON := BA1->BA1_SUBCON
			BM1->BM1_VERSUB := BA1->BA1_VERSUB
			BM1->BM1_MATRIC := Iif(!Empty(cMatUsu),Subs(cMatUsu,9,6) , '')
			BM1->BM1_TIPREG := Iif(!Empty(cMatUsu),Subs(cMatUsu,15,2), '')
			BM1->BM1_DIGITO := IIf(Len(cMatUsu) >16, Right(cMatUsu,1), '')
			BM1->BM1_MATUSU := cMatUsu
			BM1->BM1_NOMUSR := PLNOMUSR(cMatUsu)
			BM1->BM1_SEXO   := aVlrCob[10]
			BM1->BM1_GRAUPA := aVlrCob[11]
			BM1->BM1_TIPUSU := aVlrCob[15]
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos Autogestao...                                     			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BM1->(FieldPos("BM1_VERSIG")) > 0 .And. Len(aVlrCob) >= 22 
		BM1->BM1_VERSIG := Iif( ValType(BM1->BM1_VERSIG) == ValType(aVlrCob[22]), aVlrCob[22], "" )
	EndIf
	
	If BM1->(FieldPos("BM1_AGMTFU")) > 0 .And. BM1->(FieldPos("BM1_AGFTFU")) > 0
		BA3->(DbSetOrder(1))
		If BA3->(MsSeek(xFilial("BA3")+BM1->BM1_CODINT+BM1->BM1_CODEMP+BM1->BM1_MATRIC))
			BM1->BM1_AGFTFU := BA3->BA3_AGFTFU
			BM1->BM1_AGMTFU := BA3->BA3_AGMTFU
		Endif
	Endif
	
	If BM1->( FieldPos("BM1_VALMES") ) > 0 .And. Len(aVlrCob) >= 23
		BM1->BM1_VALMES := aVlrCob[23]
	Endif
	
	BM1->BM1_SEQ    := cSeq
	BM1->BM1_NIVCOB := _cNivel
	BM1->BM1_ANO    := Iif(lPeriod,aVlrCob[59],Iif(!lCusOpe .And. !lIntPos,cAno, Subs(cAnoMesAnt,1,4)))
	BM1->BM1_MES    := Iif(lPeriod,aVlrCob[60],Iif(!lCusOpe .And. !lIntPos,cMes, Subs(cAnoMesAnt,5,2)))
	BM1->BM1_TIPO   := aVlrCob[1]
	BM1->BM1_VALOR  := aVlrCob[2]
	BM1->BM1_CODTIP := aVlrCob[3]
	BM1->BM1_DESTIP := BFQ->(Posicione("BFQ",1,xFilial("BFQ")+BM1->BM1_CODINT+BM1->BM1_CODTIP,"BFQ_DESCRI"))
	BM1->BM1_CODEVE := aVlrCob[4]
	BM1->BM1_DESEVE := aVlrCob[5]
	
	If Len(aVlrCob) > 16 .And. ValType(aVlrCob[17]) = "C"
		BM1->BM1_ORIGEM := aVlrCob[17]
	EndIf
	If 	Len(aVlrCob) > 17 .And. ValType(aVlrCob[18]) = "N" .And. aVlrCob[3] <> "199"
		BM1->BM1_BASEIR := aVlrCob[18]
	EndIf
	
	BM1->BM1_PLNUCO := cCodInt+cNumCob
	BM1->BM1_LTOTAL := If(aVlrCob[9],"1","0")
	BM1->BM1_CODFAI := aVlrCob[13]
	BM1->BM1_NIVFAI := aVlrCob[14]
	BM1->BM1_CARGO  := aVlrCob[6]
	
		
	BM1->BM1_PREFIX := cPrefixo
	BM1->BM1_NUMTIT := cNumero
	BM1->BM1_TIPTIT := cTipTit
	
	If BM1->(FieldPos("BM1_ATOCOO")) > 0
		BM1->BM1_ATOCOO := cTipoSer
	Endif
	If BM1->(FieldPos("BM1_NUMPAR")) > 0
		If nPosNpr > 0
			If !Empty(cMatUsu)
				BM1->BM1_NUMPAR := aMatNmPr[nPosNpr][2]
			Else
				BM1->BM1_NUMPAR := cNumPar
			Endif
		Else
			BM1->BM1_NUMPAR := cNumPar
		Endif
	Endif
	If BM1->(FieldPos("BM1_IDAINI")) > 0
		BM1->BM1_IDAINI := aVlrCob[20]
	Endif
	If BM1->(FieldPos("BM1_IDAFIN")) > 0
		BM1->BM1_IDAFIN := aVlrCob[21]
	Endif
	BM1->BM1_INTERC := cInterc
	If BM1->( FieldPos("BM1_TIPINT") ) > 0
		BM1->BM1_TIPINT := cTipInt
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o valor do desconto ou acrescimo consedido.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVlrCob) > 28
		If BM1->( FieldPos("BM1_VALDES") ) > 0
			BM1->BM1_VALDES := aVlrCob[28]
		Endif
		If BM1->( FieldPos("BM1_VALACR") ) > 0
			BM1->BM1_VALACRE := aVlrCob[29]
		Endif
	Endif
	If Len(aVlrCob) >= 30
		If BM1->( FieldPos("BM1_CODSEQ") ) > 0
			BM1->BM1_CODSEQ :=  aVlrCob[30]
		Endif
	Endif
	If BM1->(FieldPos("BM1_CODPLA")) > 0 .And. BM1->(FieldPos("BM1_VERPLA")) > 0 .And. BM1->(FieldPos("BM1_DESPLA")) > 0
		If Len(aVlrCob) > 33
			BM1->BM1_CODPLA := aVlrCob[34]
			BM1->BM1_VERPLA := aVlrCob[35]
			BM1->BM1_DESPLA := aVlrCob[36]
		Endif
	Endif
	If Len(aVlrCob) >= 38 .and. BM1->(FieldPos("BM1_CODTES")) > 0
		BM1->BM1_CODTES := aVlrCob[38]        
		If BM1->(FieldPos("BM1_CSTCOF")) > 0  .and. BM1->(FieldPos("BM1_CSTPIS")) > 0 
			SF4->(DbSeek(xFilial('SF4')+ aVlrCob[38]))   
			BM1->BM1_CSTCOF	:= SF4->F4_CSTCOF
			BM1->BM1_CSTPIS := 	SF4->F4_CSTPIS
		
		Endif
		
	Endif
	
	If  BM1->(FieldPos("BM1_NATURE")) > 0
		BM1->BM1_NATURE := cNaturez        
		If BM1->(FieldPos("BM1_CSTCOF")) > 0  .and. BM1->(FieldPos("BM1_CSTPIS")) > 0 
			SED->(DbSeek(xFilial('SED')+ cNaturez))   
			BM1->BM1_CSTCOF	:= SF4->F4_CSTCOF
			BM1->BM1_CSTPIS := 	SF4->F4_CSTPIS
		
		Endif
		
	Endif
	
	
	If Len(aVlrCob) >= 37 .and. BM1->(FieldPos("BM1_CODSB1")) > 0
		BM1->BM1_CODSB1 := aVlrCob[37]
	Endif
	
BM1->( MsUnLock() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recno																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aVlrCob) >= 38 //Recno
	aVlrCob[39] := BM1->( Recno() )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada executado apos a gravacao do BM1.                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLGRVBM1")
	ExecBlock("PLGRVBM1", .F., .F., {})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("PLGRVBM1",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSBM1COM ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratar os acumulados										  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSBM1COM(aAcertos,aVetAux,lGerSE1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  BM1->(FieldPos("BM1_AGMTFU")) > 0  .And. BM1->(FieldPos("BM1_VERSIG")) > 0 .And.;
	BM1->(FieldPos("BM1_AGFTFU")) > 0  .And. BFQ->(FieldPos("BFQ_LANACE")) > 0 .And.  !lGerSE1
			

	
		BM1->(AaDd(aVetAux, {  BM1_CODINT,;  //01
								BM1_CODEMP,;  //02
								BM1_MATRIC,;  //03
								BM1_VALOR,;   //04
								BM1_CODTIP,;  //05
								BM1_AGFTFU,;  //06
								BM1_AGMTFU,;  //07
								BM1_VERSIG,;  //08
								BM1_ANO,;     //09
								BM1_MES,;     //10
								BM1_PLNUCO,;  //11
								BM1_TIPREG,;  //12
								Iif(BM1_TIPUSU == GetNewPar("MV_PLCDTIT","T"),"1","2"),; //13
								 BFQ->BFQ_TPLAN}) ) //14 

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSBM1COM ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ tratar os acumulados										  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSMATBA1(cMatUsu,cNumCob,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,;
					aVlrCob,lVldFIELD,aMatBA1)
LOCAL nPos	:= 0		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa																³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cMatUsu) .And. !BA1->( Eof() )
	
	If (nPos := Ascan(aMatBA1, { |x| x[1] == BA1->( Recno() ) } ) ) == 0
		AaDd(aMatBA1,{	BA1->( Recno() ),;
						cNumCob,;
						Iif(!lCusOpe .And. !lIntPos,(cAno+cMes), cAnoMesAnt),;
						Iif( BM1->BM1_CODTIP == "103" ,aVlrCob[2],0),;
						Iif( BM1->BM1_CODTIP == "133" .And. lVldFIELD,aVlrCob[2],0) } )
	Else
		aMatBA1[nPos,4] := Iif(aMatBA1[nPos,4]==0 .And. BM1->BM1_CODTIP == "103" , aVlrCob[2] , aMatBA1[nPos,4] )
		aMatBA1[nPos,5] := Iif(aMatBA1[nPos,5]==0 .And. BM1->BM1_CODTIP == "133" .And. lVldFIELD , aVlrCob[2] , aMatBA1[nPos,5] )
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSATUBSQ ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza BSQ												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSATUBSQ(cNumCob,cPrefixo,cNumero,cTipTit)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSQ->( RecLock("BSQ",.F.) )
	BSQ->BSQ_NUMCOB := cNumCob
	BSQ->BSQ_PREFIX := cPrefixo
	BSQ->BSQ_NUMTIT := cNumero
	BSQ->BSQ_TIPTIT := cTipTit
BSQ->( MsUnLock() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSGRVBBT ºAutor  ³Alexander Santos    º Data ³  23/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava BBT												  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGRVBBT(_cChave,_cNivel,cCodCli,cLoja,nValor,lCusOpe,lIntPos,cAno,cMes,cAnoMesAnt,;
				   cPrefixo,cNumero,cTipTit,cNumCob,cInterc,cModPag,cTipInt,;
				   cOpeDes,dEmissao)

LOCAL __cCodigo := GetSx8Num("BBT","BBT_CODIGO")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBT->( ConfirmSx8() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava Cabecalho do Historico...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBT->( RecLock("BBT",.T.) )
	BBT->BBT_FILIAL := xFilial("BBT")
	BBT->BBT_CODIGO := __cCodigo
	BBT->BBT_CODOPE := Substr(_cChave,1,4)
	BBT->BBT_CODEMP := Substr(_cChave,5,4)
	
	If _cNivel == "2" //Nivel contrato
		BBT->BBT_CONEMP := Substr(_cChave,9,12)
		BBT->BBT_VERCON := Substr(_cChave,21,3)
	
	ElseIf _cNivel == "3"  //Nivel subcontrato
		BBT->BBT_CONEMP := Substr(_cChave,9,12)
		BBT->BBT_VERCON := Substr(_cChave,21,3)
		BBT->BBT_SUBCON := Substr(_cChave,24,9)
		BBT->BBT_VERSUB := Substr(_cChave,33,3)
	
	ElseIf _cNivel == "4" //nivel familia
		BBT->BBT_MATRIC := Substr(_cChave,9,6)
	
	ElseIf _cNivel == "5" //nivel usuario
		BBT->BBT_MATRIC := Substr(_cChave,9,6)
		BBT->BBT_TIPREG := Substr(_cChave,15,2)
	
	ElseIf _cNivel == "6" //nivel opcional
		BBT->BBT_MATRIC := Substr(_cChave,9,6)
		BBT->BBT_TIPREG := Substr(_cChave,15,2)
		BBT->BBT_CODPRO := Substr(_cChave,17,4)
	EndIf
	
	BBT->BBT_CLIFOR := cCodCli
	BBT->BBT_LOJA   := cLoja
	BBT->BBT_VALOR  := nValor
	BBT->BBT_NIVEL  := _cNivel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for custo, o ano / mes base e o mes anterior.					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BBT->BBT_ANOTIT := Iif(!lCusOpe .And. !lIntPos,cAno, Subs(cAnoMesAnt,1,4))
	BBT->BBT_MESTIT := Iif(!lCusOpe .And. !lIntPos,cMes, Subs(cAnoMesAnt,5,2))
	
	BBT->BBT_PREFIX := cPrefixo
	BBT->BBT_NUMTIT := cNumero
	BBT->BBT_TIPTIT := cTipTit
	
	BBT->BBT_NUMCOB := cNumCob
	BBT->BBT_RECPAG := "0"
	BBT->BBT_CODPLA := BA3->BA3_CODPLA
	BBT->BBT_VERSAO := BA3->BA3_VERSAO
	BBT->BBT_INTERC := cInterc
	If BBT->( FieldPos("BBT_TPFTIN") ) > 0
		BBT->BBT_TPFTIN := Iif(lCusOpe,'1','0')
	Endif
	If BBT->( FieldPos("BBT_MODPAG") ) > 0
		BBT->BBT_MODPAG := cModPag
	Endif
	If BBT->( FieldPos("BBT_TIPINT") ) > 0
		BBT->BBT_TIPINT := cTipInt
	Endif
	If cInterc == '1'
		BBT->BBT_OPEDES := cOpeDes
	Endif
	If BBT->(FieldPos("BBT_AGMTFU")) > 0 .And. BBT->(FieldPos("BBT_AGFTFU")) > 0
		BBT->BBT_AGFTFU := BA3->BA3_AGFTFU
		BBT->BBT_AGMTFU := BA3->BA3_AGMTFU
	Endif
	If BBT->( FieldPos("BBT_DATEMI") ) > 0
		BBT->BBT_DATEMI := dEmissao
	Endif
BBT->(MsUnlock())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( BBT->( RecNo() ) )
