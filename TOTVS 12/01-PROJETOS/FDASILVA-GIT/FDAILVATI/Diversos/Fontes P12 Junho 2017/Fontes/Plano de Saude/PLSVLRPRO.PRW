#include "PROTHEUS.CH"
#include "TOPCONN.CH"       	
#include "PLSMGER.CH"
#include "PLSMCCR.CH"
#include "PLSVLRPRO.CH"
STATIC __aCompo := {}
STATIC __XbRetTabPre := {| cCampo,cCodInt,cCodPad,cCodPro,;
							dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,cAlias,cCodEsp,cCodUnd | PlVlrTabPre(cCampo,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,cAlias,cCodEsp,cCodUnd)}
STATIC __aHorEsp	:= {}
STATIC __cCodAti	:= ""
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ Ü
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 	
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCALCEVE ³ Autor ³ Tulio Cesar          ³ Data ³ 02.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Calcula o valor do evento                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 
Function PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,cCodInt,cCodRDA,cCodEsp,cSubEsp,cCodLoc,nQtd,dDatPro,cModPag,;
                    cPadInt,cRegAte,nVlrApr,aDadUsr,cPadCon,aQtdPer,cCodTabHon,cAliasTabH,nUS,cAlUS,cHorPro,aRdas,lCobCoPart,;
                    cProRel,nPrPrRl,aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,lCompra,nVlrAprPag,;
                    aVlBloq,cTipPre,lCirurgico,nPerVia,cRegPag,cRegCob,nQtdReal,nQtdApr,aPacote,cChaveGui,cSequen,;
                    lCompara,cUnCompara,cRegInt,cFinAte,cChaveLib,cUFAte,cMunAte,lCalcTX,aRdaAux,cTipAdm,aComEve,lAneste,cRdaEdi)
//cPadInt - Apto ou enfermaria, conforme tabela de cadastro e atributo do produto
//cPadCon - Padrao de conforto, conforme tabela de cadastro e atributo do produto
//cRegAte - 1=Internacao   2=Ambulatorial                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao                                                     ³
//³ 1 - Conteudo do vetor aRet:                                           ³
//³     1  => Unidade de Medida que foi calculada                         ³
//³     2  => Unidade de Valor em que a Unidade de Medida foi calculada   ³
//³     3  => .T. ou .F. se foi calculado corretamente                    ³
//³     4  => Mensagem caso nao tenha sido calculado corretamente         ³
//³     5  => Valor calculado                                             ³
//³     6  => Codigo da Mensagem(Glosa)                                   ³
//³ 2  => Valor total do evento                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOrdBAU    		:= BAU->(IndexOrd())
LOCAL nRecBAU    		:= BAU->(Recno())
LOCAL bRest      		:= {|| BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRecBAU)) }
LOCAL nInd       		:= 1
LOCAL nFor       		:= 1
LOCAL nI         		:= 1
LOCAL nY         		:= 1
LOCAL nFatMul    		:= 1
LOCAL nPos       		:= 0
LOCAL nValor     		:= 0
LOCAL nVlrTot    		:= 0
LOCAL nAux       		:= 0
LOCAL nVlrPacote 		:= 0
LOCAL nAcuPac    		:= 0
LOCAL nVlrQtd1   		:= 0
LOCAL nQtdPer    		:= 0
LOCAL nVlrAcu    		:= 0
LOCAL nVlrAcuTot 		:= 0
LOCAL nPerHorEsp 		:= 0
LOCAL nBckHorEsp 		:= 0
LOCAL nUSREA	 		:= 0
LOCAL nPosRDA 	 		:= 0
LOCAL cRdmake    		:= ""
LOCAL cCodTab    		:= ""
LOCAL cAliasTab  		:= "" 
LOCAL cCodRDAREA 		:= ""
LOCAL cCodLocREA 		:= ""
LOCAL cCodEspREA 		:= ""
LOCAL cAlRea     		:= ""   
LOCAL cPLSREGANVE		:= GetNewPar("MV_PLSRADP","1")
LOCAL cCdProduto 		:= IIf(Len(aDadUsr)>=11,aDadUsr[11],"")
LOCAL cVrProduto 		:= IIf(Len(aDadUsr)>=12,aDadUsr[12],"")
LOCAL nFatSlv   		:= 0
LOCAL nCatHos      		:= 0
LOCAL nPrTxPag     		:= 0
LOCAL nQtdAux  	 		:= 0	
LOCAL nForUnd			:= 0
LOCAL nNiveis			:= 0
LOCAL cTrbTpPre         := ""
LOCAL cConsFt      		:= "0"
LOCAL cConsTx 			:= "0"
LOCAL nFatTxC 			:= 1
LOCAL cConsBd      		:= ""
LOCAL cPorteMed    		:= ""
LOCAL cREGGOP			:= ""
LOCAL cGRUOPE  			:= ""
LOCAL cUndsNegC			:= ""
LOCAL cConsViA		 	:= ""
LOCAL cCodUnd           := ""
LOCAL cRefTDE			:= ""
LOCAL cPreHEsp     		:= GetNewPar("MV_PLSPHES","MED,ANE")
LOCAL cUnPrPrRl    		:= GetNewPar("MV_PLSUNPR","")   
LOCAL lHorEspec    		:= GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia 
LOCAL cUrgEmer     		:= GetNewPar("MV_PLSCDIU ","4,5")  
LOCAL lNaoPagar  		:= .F.
LOCAL lOk		   		:= .F.
LOCAL lCobQtdPer   		:= .T.
LOCAL lSaida			:= .F.
LOCAL lDoppler     		:= .F.
LOCAL lInd				:= .T.
LOCAL lFlag 			:= .T.
LOCAL dDatAnalise  		:= CtoD("")
LOCAL aRet       		:= {}
LOCAL aRetExp    		:= {}
LOCAL aNiveis           := {}
LOCAL aRetPtEn     		:= {}
LOCAL aRetFatM          := {}
LOCAL aRetUnd        	:= {}
LOCAL aVetAux      		:= {} 
LOCAL nPosRAux 			:= 0
LOCAL nUnMdRS 			:= 0
LOCAL lBMD_FATMUL       := BMD->(FieldPos("BMD_FATMUL")) > 0
LOCAL lBME_FATMUL       := BME->(FieldPos("BME_FATMUL")) > 0
LOCAL lBMD_VIGDE        := BMD->(FieldPos("BMD_VIGDE")) > 0 
LOCAL lBMD_VIGATE       := BMD->(FieldPos("BMD_VIGATE")) > 0
LOCAL lBMD_CONFMT       := BMD->(FieldPos("BMD_CONFMT")) == 0
LOCAL lBME_CONFMT       := BME->(FieldPos("BME_CONFMT")) == 0
LOCAL lBME_VIGDE        := BME->(FieldPos("BME_VIGDE")) > 0
LOCAL lBM3_VIGATE       := BME->(FieldPos("BME_VIGATE")) > 0
LOCAL lBAG_CONSFT       := BAG->(FieldPos("BAG_CONSFT")) > 0
LOCAL lBD7_PERVIA       := BD7->(FieldPos("BD7_PERVIA")) > 0
LOCAL lBD3_CONSVIA      := BD3->(FieldPos("BD3_CONSVA")) > 0
LOCAL lBY5_VIGINI       := BY5->( FieldPos("BY5_VIGINI") ) > 0
LOCAL lBY5_VIGFIN       := BY5->( FieldPos("BY5_VIGFIN") ) > 0
LOCAL lBME_VIGATE       := BME->(FieldPos("BME_VIGATE")) > 0
LOCAL nUNRS
LOCAL cCodEmp           := Subs(IIf(Len(aDadUsr)>=02,aDadUsr[02],""),5,4) 
DEFAULT nVlrApr    		:= 0
DEFAULT nUS        		:= 0
DEFAULT nPrPrRl    		:= 0             
DEFAULT nVlrAprPag 		:= 0
DEFAULT nPerVia    		:= 100
DEFAULT nQtdReal 		:= nQtd
DEFAULT nQtdApr  		:= nQtd
DEFAULT cPadInt    		:= ""
DEFAULT cPadCon    		:= ""
DEFAULT cRegAte    		:= "1"
DEFAULT cCodTabHon 		:= ""
DEFAULT cAliasTabH 		:= ""
DEFAULT cAlUS      		:= ""
DEFAULT cHorPro    		:= ""
DEFAULT cProRel    		:= ""
DEFAULT cTipoGuia  		:= ""
DEFAULT cTipPre	 		:= ""
DEFAULT cRegPag	 		:= ""
DEFAULT cRegCob	 		:= ""
DEFAULT cChaveGui		:= ""
DEFAULT cSequen  		:= ""
DEFAULT cUnCompara 		:= ""                
DEFAULT cRegInt			:= ""
DEFAULT cFinAte			:= ""
DEFAULT cChaveLib  		:= ""
DEFAULT cUFAte			:= ""
DEFAULT cMunAte			:= ""
DEFAULT cHorCir    		:= cHorPro
DEFAULT dDatCir    		:= dDatPro
DEFAULT aDadUsr    		:= {}
DEFAULT aQtdPer    		:= {}
DEFAULT aRdas      		:= {}                              
DEFAULT aValAcu    		:= {}
DEFAULT aUnidsBlo  		:= {}
DEFAULT aVlBloq    		:= {}
DEFAULT aPacote	 		:= {0,0,{},""}
DEFAULT lCobCoPart 		:= .F.
DEFAULT lReembolso 		:= .F.
DEFAULT lCompra    		:= .F.
DEFAULT lCirurgico 		:= .F.
DEFAULT lCompara 		:= .F.
DEFAULT lCalcTX			:= .T.
DEFAULT aRdaAux		    := {}
DEFAULT cTipAdm		 	:= ""
DEFAULT aComEve		    := {}// Caso esse array venha preenchi é devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos
DEFAULT lAneste         := .F.
DEFAULT cRdaEdi         := ""

If nQtdApr > 0 .And. nQtdApr < nQtd
   nQtd     := nQtdApr
   nQtdReal := nQtdApr
EndIf   

If ExistBlock("PLSDATAN")
   cPLSREGANVE := ExecBlock("PLSDATAN",.F.,.F.,{cTipoGuia,cPLSREGANVE})
EndIf 

If ExistBlock("PLSFIATE")
   cFinAte := ExecBlock("PLSFIATE",.F.,.F.,{cFinAte})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ data do evento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If cPLSREGANVE == "1"
   dDatAnalise := dDatPro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ data da mudanca de fase/valorizacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Else
   dDatAnalise := dDataBase
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona na RDA...                                    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BAU->(DbSetOrder(1))
BAU->(MsSeek(xFilial("BAU")+cCodRda))

cTipPre := BAU->BAU_TIPPRE
nCatHos := BAU->BAU_CATHOS

If Empty(cCodTabHon)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Busca a tabela de pagamento para este prestador...                   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aVetTab := PLSRETTAB(cCodPad,cCodPro,dDatAnalise,cCodInt,cCodRDA,cCodEsp,cSubEsp,;
   						cCodLoc,dDatPro,IIf(lCobCoPart,"2","1"),IIF(Len(aDadUsr)>=45, aDadUsr[45],""),cCdProduto,;
   						nil,"2",aDadUsr,cTipPre,cRegPag,cRegCob,lReembolso,nil,nil,cRegAte,cFinAte,nil,nil,nil,cCodEmp,cAno,cMes)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se houve algum erro na pesquisa de Tabela de Honorario      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If ! aVetTab[1]
      AaDd(aRet,{"","",aVetTab[1],aVetTab[2],{},aVetTab[5],cCodPad,cCodPro})
      Return({aRet,nVlrTot,"","",0,0,"",0})
   Endif
   
   cCodTab   := aVetTab[3]
   cAliasTab := aVetTab[4]
Else
   cCodTab   := cCodTabHon
   cAliasTab := cAliasTabH
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca a composicao de pagamento para este procedimento...            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aComEve) = 0 // Caso esse array venha preenchi é devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos
	aComEve  := PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,nil,lCobCoPart,cCodRDA,cCodEsp,cSubEsp,cCodLoc,'1',,lAneste)
	//O bloco referente ao reembolso que tinha aqui foi excluído pois interferia no cálculo incorretamente
Endif	

If lCompara
	aComEveRel  := PLSCOMEVE(cCodTab,cCodPad,cProRel,cCodInt,dDatPro,cTipoGuia,nil,lCobCoPart,cCodRDA,cCodEsp,cSubEsp,cCodLoc,'1',,lAneste)
 	
 	For nInd := 1 to Len(aComEveRel) 
		nPos := Ascan(aComEve,{|x| x[1]+StrZero(x[3],2) == aComEveRel[nInd,1]+StrZero(aComEveRel[nInd,3],2)})
		
		If aComEveRel[nInd,1] $  cUnCompara .and. nPos == 0
			AaDd(aComEve, aComEveRel[nInd])
			AaDd(aRdas,{aComEveRel[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,cTipPre,0,0,IF(alltrim(aComEveRel[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aComEveRel[nInd,3],2),"")})
		EndIf	
 	Next

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe composicao para o procedimento      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aComEve) == 0
   PLSPOSGLO(PLSINTPAD(),__aCdCri028[1],__aCdCri028[2])
   cMsg    := __aCdCri028[1]+" - "+PLSBCTDESC()
   lRet    := .F.
   
   AaDd(aRet,{"","",lRet,cMsg,{},__aCdCri028[1],cCodPad,cCodPro})
   Return({aRet,nVlrTot,"","",0,0,"",0})
Endif               

nFatMul := PLRetFatM(cPadInt,cPadCon,cCodInt)

nFatSlv := nFatMul
                          
For nInd := 1 To Len(aComEve)
	
	cConsFt := aComEve[nInd,9]
	nFatMul := nFatSlv
	lSaida  := .F.
	cCodUnd := AllTrim(aComEve[nInd,1])
	aRetUnd := PLSA720UND(cCodUnd)
	aadd(aRetUnd,cCodUnd)
	
	If !lSaida
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Trabalhando com unidades bloqueadas
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If  Ascan(aUnidsBlo,{ |x| Eval( {|x| aVetAux := x, .T.},x) .And. aScan(aRetUnd, {|y| Iif(alltrim(y) <> "AUX", AllTrim(y) == AllTrim(aVetAux[1]) , AllTrim(y) == AllTrim(aVetAux[1]) .And. Val(aVetAux[2]) == aComEve[nInd,3] ) } ) > 0  }) > 0
			lSaida := .T.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Descarta unidade  
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lSaida
		Loop
	EndIf
	
	nFatMul  := nFatSlv
	cRdmake  := AllTrim(aComEve[nInd,6])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a funcao de cada unidade de medida para calcular o valor do procedimento ³
	//³ Essa funcao vai sempre retornar:                                                 ³
	//³ 1- Verificacao se a unidade de medida foi calculada corretamente.                ³
	//³    Conteudo: .T. ou .F.                                                          ³
	//³ 2- Mensagem que deveria emitir caso o calculo nao for feito corretamente.        ³
	//³    Conteudo: Mensagem(string) a ser exibida.                                     ³
	//³ 3- Um vetor contendo as seguintes informacoes:                                   ³
	//³    Valor calculado da unidade de medida. Conteudo: Valor(numerico)               ³
	//³    Alias em que a informacao foi encontrada. Conteudo: Alias do arquivo(string)  ³
	//³    Numero do Auxiliar, caso a unidade seja AUX. Conteudo: Num. Auxiliar(numerico)³
	//³ 4- Codigo da mensagem(Glosa).                                                    ³
	//³    Conteudo: 01,02,03 (string)                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cRdmake)
		
		nPosRDA := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(aComEve[nInd,1]) })
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| aqui eh o tratamento para valorar os auxiliares agora no novo conceito da 		 |
		//| Guia de Honorario Individual, aqui o sistema esta buscando o Honorario com base  |
		//| em outra guia que ele encontrou o valor de referencia - variavel nPosRAux		 |			
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		nPosRAux := 0
		If Len(aRdaAux) > 0
			nPosRAux := Ascan(aRdaAux,{ |x| AllTrim(x[1]) == AllTrim(aComEve[nInd,1]) })
		Endif
		
		If nPosRDA == 0
			nPosRDA := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(PLSA720VND(aComEve[nInd,1])) })
		Endif
		
		If nPosRAux > 0
			cCodRDAREA := aRdaAux[nPosRAux,2]
			cCodLocREA := aRdaAux[nPosRAux,3]
			cCodEspREA := aRdaAux[nPosRAux,4]
			If nUS > 0 .And. aRdaAux[nPosRAux,5] == 0 
				//na cobranca pode haver na ardas u.s especificas por unidade
				//que tem maior prioridade que a u.s do nivel da co-part que foi
				//encontrado.exemplo: no bhj tem 100% a 0,3 so que p CLI e mais
				//forte a 0,4
				//lembrete-A nUS quando e pagamento sempre vem zerado... so
				//existe esse conceito de vir pro plsvlrpro a u.s sugerido
				//sem ser aRdas para COBRAR...
				nUSREA := nUS
				cAlRea := cAlUs
			Else
				nUSREA  := aRdaAux[nPosRAux,5]
				cAlRea	:= cAlUs
			Endif	
		Else
			If nPosRDA == 0
				cCodRDAREA := cCodRDA
				cCodLocREA := cCodLoc
				cCodEspREA := cCodEsp
				nUSREA     := nUS
				cAlRea     := cAlUS
			Else
				cCodRDAREA := aRdas[nPosRDA,2]
				cCodLocREA := aRdas[nPosRDA,3]
				cCodEspREA := aRdas[nPosRDA,4]
				If nUS > 0 
					nUSREA  := aRdas[nPosRDA,5]
					cAlRea	:= cAlUs
				Endif
			Endif
		Endif
		BAU->(DbSetOrder(1))
		BAU->(MsSeek(xFilial("BAU")+cCodRDAREA))
		cTipPre := BAU->BAU_TIPPRE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nova implementacao... verificar se no produto x tipo   ³
		//³ de prestador tem fator diferente...                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBMD_FATMUL
			BMD->(DbSetOrder(1))
			If BMD->(MsSeek(xFilial("BMD")+cCodInt+cCdProduto+cVrProduto+cTipPre))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nova implementacao... vou verificar se existe vigencia para o regst. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  lBMD_VIGDE .and. lBMD_VIGATE
					lOk := .F.
					While !BMD->(Eof()) .and. !lOk .and. BMD->(BMD_CODIGO+BMD_VERSAO+BMD_TIPPRE) == cCodInt+cCdProduto+cVrProduto+cTipPre
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Vou pegar a data de vigencia q se encaixa no intervalo definido      |
						//| Se ele entrar eh porque achou o intrevalo, e acaba o loop			 |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (empty(BMD->BMD_VIGDE) .or. BMD->BMD_VIGDE <= dDatAnalise) .and. (empty(BMD->BMD_VIGATE) .or. BMD->BMD_VIGATE >= dDatAnalise)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Somente entro aqui uma vez											 |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If ( lBMD_CONFMT ) .Or. ( BMD->BMD_CONFMT $ "3, " .Or. AllTrim(BMD->BMD_CONFMT) == AllTrim(cRegAte) )
								If  Empty(BMD->BMD_DATDE) .And. BMD->BMD_FATMUL > 0
									nFatMul := BMD->BMD_FATMUL
								Else
									If dtos(dDatAnalise) >= dtos(BMD->BMD_DATDE) .And. BMD->BMD_FATMUL > 0
										nFatMul := BMD->BMD_FATMUL
									ElseIf BMD->BMD_FATMUL > 0
										nFatMul := BMD->BMD_FATMUL
									Endif
								Endif
							Endif
							lOk := .T.
						Endif
						BMD->(DbSkip())
					Enddo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se nao encontrou a vigencia faço o processo normal, no futuro esse   |
					//| else tem q sair daqui								  				 |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Else
					If ( lBMD_CONFMT ) .Or. ( BMD->BMD_CONFMT $ "3, " .Or. AllTrim(BMD->BMD_CONFMT) == AllTrim(cRegAte) )
						
						If  Empty(BMD->BMD_DATDE) .And. BMD->BMD_FATMUL > 0
							nFatMul := BMD->BMD_FATMUL
						Else
							If dtos(dDatAnalise) >= dtos(BMD->BMD_DATDE) .And. BMD->BMD_FATMUL > 0
								nFatMul := BMD->BMD_FATMUL
							ElseIf BMD->BMD_FATMUL > 0
								nFatMul := BMD->BMD_FATMUL
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nova implementacao... verificar se no produto x tipo x procedimento  ³
		//³ de prestador tem fator diferente...                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBME_FATMUL
			BME->(DbSetOrder(1))
			If BME->(MsSeek(xFilial("BME")+cCodInt+cCdProduto+cVrProduto+cTipPre+cCodPad+cCodPro))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nova implementacao... vou verificar se existe vigencia para o regst. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If  lBME_VIGDE .and. lBME_VIGATE
					lOk := .F.
					While !BME->(Eof()) .and. !lOk .and. BME->(BME_CODIGO+BME_VERSAO+BME_TIPPRE+BME_CODPAD+BME_CODPSA) == cCodInt+cCdProduto+cVrProduto+cTipPre+cCodPad+cCodPro
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Vou pegar a data de vigencia q se encaixa no intervalo definido      |
						//| Se ele entrar eh porque achou o intrevalo, e acaba o loop			 |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (empty(BME->BME_VIGDE)  .or. BME->BME_VIGDE  <= dDatAnalise) .and. (empty(BME->BME_VIGATE) .or. BME->BME_VIGATE >= dDatAnalise)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Somente entro aqui uma vez											 |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If ( lBME_CONFMT ) .Or. ( BME->BME_CONFMT $ "3, " .Or. AllTrim(BME->BME_CONFMT) == AllTrim(cRegAte) )
								
								If  Empty(BME->BME_DATDE) .And. BME->BME_FATMUL > 0
									nFatMul := BME->BME_FATMUL
								Else
									If dtos(dDatAnalise) >= dtos(BME->BME_DATDE) .And. BME->BME_FATMUL > 0
										nFatMul := BME->BME_FATMUL
									ElseIf BME->BME_FATMUL > 0
										nFatMul := BME->BME_FATMUL
									Endif
								Endif
							Endif
							lOk := .T.
						Endif
						BME->(DbSkip())
					Enddo
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se nao encontrou a vigencia faço o processo normal, no futuro esse   |
					//| else tem q sair daqui								  				 |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Else
					If ( lBME_CONFMT ) .Or. ( BME->BME_CONFMT $ "3, " .Or. AllTrim(BME->BME_CONFMT) == AllTrim(cRegAte) )
						
						If  Empty(BME->BME_DATDE) .And. BME->BME_FATMUL > 0
							nFatMul := BME->BME_FATMUL
						Else
							If     dtos(dDatAnalise) >= dtos(BME->BME_DATDE) .And. BME->BME_FATMUL > 0
								nFatMul := BME->BME_FATMUL
							ElseIf BME->BME_FATMUL > 0
								nFatMul := BME->BME_FATMUL
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif
		
		cConsFt   := aComEve[nInd,9]
		cConsBd   := aComEve[nInd,11]
		cPorteMed := aComEve[nInd,12]
		
		If Len(aComEve[nInd]) >= 14
			cConsViA   := aComEve[nInd,14]
		Endif
		
		If cConsFt == "1" .And. lBAG_CONSFT
			BAG->(DbSetOrder(1))
			If BAG->(MsSeek(xFilial("BAG")+cTipPre)) .And. BAG->BAG_CONSFT == "0"
				cConsFt := "0" //nao
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o campo considera fator multipliplador estiver com ³ 
		//³ Nao eu vou colocar 1 na variavel nFatMul Nelson       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                
		If cConsFt == "0" .And. !( cRegInt $ GetNewPar("MV_FTREGI","@") )
			nFatMul := 1                                              
			
		Elseif cConsFt == "1" .and. nFatMul > 1 .And. cRegInt $ GetNewPar("MV_FTREGI","@")
			nFatMul := 1
			
		EndIf
		
		aRetFatM := PLSFATM(cCodPad,cCodPro,cCodInt,cCodRDA,cCodEsp,cCodLoc,;
					nQtd,cPadInt,cRegAte,aDadUsr,cPadCon,;
                    lCobCoPart,dDatCir,cHorCir,cTipoGuia,;
                    lCompra,cConsFt,cCdProduto,cVrProduto,nFatMul,cCodTab)
        
        If ValType(aRetFatM) == "A" .And. Len(aRetFatM)> 0  
			nFatMul := aRetFatM[1]
			cConsFt := aRetFatM[2]
		Endif	
				
		If ExistBlock("PLSFATMP")
			aRetFatM := ExecBlock("PLSFATMP",.F.,.F.,{cCodPad,cCodPro,cCodInt,cCodRDA,cCodEsp,cCodLoc,;
														nQtd,cPadInt,cRegAte,aDadUsr,cPadCon,;
														lCobCoPart,dDatCir,cHorCir,cTipoGuia,;
														lCompra,cConsFt,cCdProduto,cVrProduto,nFatMul,cCodTab})
			
			If ValType(aRetFatM) == "N"
				nFatMul := aRetFatM
			Else
				nFatMul := aRetFatM[1]
				cConsFt := aRetFatM[2]
			Endif
		Endif
		
		If ExistBlock("PLMUDQTD")
			nQtdAux := ExecBlock("PLMUDQTD",.F.,.F.,{nQtd,aComEve[nInd,1],lCirurgico,aRdas,nPosRDA,cConsViA})
		Else
			
			If lCirurgico .and. (Empty(cConsViA) .or. cConsViA == "1") .and. lBD7_PERVIA .and. lBD3_CONSVA
				If nPosRDA != 0 .and. Len(aRdas[nPosRDA]) >= 8 .and. aRdas[nPosRDA,8] > 0      //percentual da via de acesso no BD7
					nQtdAux := (aRdas[nPosRDA,8]/100)*nQtd
				Else
					If nPerVia > 0
						nQtdAux := (nPerVia/100)*nQtd //percentual da via de acesso no BD6
					Else
						nQtdAux := nQtd
					Endif
				Endif
			Else
				nQtdAux := nQtd
			Endif
			
		Endif
		
		If !lDoppler
			lDoppler := aComEve[nInd,1] == "DOP"
		Endif
		
		aRetExp   := {}
		aRetExp   := ExecBlock(cRdmake,.F.,.F.,{nQtdAux,aComEve[nInd,3],aRet,dDatAnalise,cCodRDARea,cCodInt,cCodLocRea,cCodTab,;
												cCodPad,cCodPro,cMes,cAno,cCodEspRea,cSubEsp,cModPag,aComEve,nVlrApr,;
												cTipPre,aDadUsr,nFatMul,cConsFt,nUSREA,cAlRea,cCodRda,lCobCoPart,;
												cProRel,nPrPrRl,aValAcu,cPadInt,cRegAte,cPadCon,aQtdPer,cHorPro,aRdas,;
												aComEve[nInd,1],lReembolso,nCatHos,cConsBd,cPorteMed,dDatPro,nVlrAprPag,;
												aVlBloq,aComEve,cRegPag,cRegCob,aPacote,cFinAte,cUFAte,cMunAte,cRdaEdi})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Valor de referencia original da TDE.
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cRefTDE := aComEve[nInd,3]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Se o valor de referencia foi diferenciado na tabela de preço, utiliza ela.
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If Len(aRetExp[3]) > 0 .and. Len(aRetExp[3][1]) > 11
			If aRetExp[3][1][12] > 0
				cRefTDE := aRetExp[3][1][12]
			Endif
		Endif
		
		aadd(aRet,{	aComEve[nInd,1],aComEve[nInd,7],aRetExp[1],aRetExp[2],aRetExp[3],aRetExp[4],cCodPad,cCodPro,cRefTDE,;
			 			aComEve[nInd,10],aComEve[nInd,11],aComEve[nInd,12],aComEve[nInd,13],cConsFt,aComEve[nInd,16],;
						Iif(Len(aComEve[nInd])>=18,aComEve[nInd,18],.F.),0,aComEve[nInd,8]})

		For nFor := 1 To Len(aRetExp[3])
			If aRetExp[1]
				nVlrTot += aRetExp[3,nFor,4]
				
				// Aplica percentual de aumento ou redução em função da Tecnica Utilizada.
				If aComEve[nInd,1] $ cUnPrPrRl .And. nPrPrRl <> 0
					If nPrPrRl > 0
						nVlrTot += ((nVlrTot*nPrPrRl)/100)
						
					ElseIf nPrPrRl < 0
						nPrPrRl := (nPrPrRl*-1)
						nVlrTot -= ((nVlrTot*nPrPrRl)/100)
						
					Endif
				Endif
			Endif
		Next
	Else
		PLSPOSGLO(PLSINTPAD(),__aCdCri046[1],__aCdCri046[2])
		cMsg    := PLSBCTDESC()
		cCodCri := __aCdCri046[1]
		aadd(aRet,{aComEve[nInd,1],aComEve[nInd,7],.F.,cCodCri+" - "+cMsg,{},cCodCri,cCodPad,cCodPro})
	Endif
Next

nOrdUnMd 	:= 0//Variavel ira receber o indice do aRet que possui composicao valorizada em reais
nContDel 	:= 0//Quantidade de registros deletados
nUNRS 	 	:= 0
If cAliasTab == "BC0"//Valorizacao parametrizada no BC0
	//Percorro o aRet para procurar unidades de medidas em reais (R$)
	For nUnMdRS := 1 To Len(aRet)		
		aUNRS := StrTokArr(GetNewPar("MV_PLSUNRS","HMR") , ',')
		For nUNRS := 1 To Len(aUNRS)
			//Verifico se eh a unidade de medida em reais e se esta no nivel BC0		
			//If aRet[nUnMdRS,1] $ GetNewPar("MV_PLSUNRS","HMR") .And. ValType(aRet[nUnMdRS,5,1]) == "A" .And. AllTrim(aRet[nUnMdRS,5,1,2]) == cAliasTab
			If aRet[nUnMdRS,1] == aUNRS[nUNRS] .And. ValType(aRet[nUnMdRS,5,1]) == "A" .And. AllTrim(aRet[nUnMdRS,5,1,2]) == cAliasTab .and. aRet[nUnMdRS,5,1,3] == 0
				nOrdUnMd := nUnMdRS//Guardo o indice do aRet que tem o HMR a ser preservado
				Exit
			EndIf
		Next 
	Next nUnMdRS

	//Percorro mais uma vez para deletar 
	For nUnMdRS := 1 To Len(aRet)
		If nUnMdRS == nOrdUnMd .Or. nOrdUnMd == 0//Se estou no HMR ou ele nao existe
			Loop
		Else
			aDel(aRet,nUnMdRS)//Se tem HMR mas nao estou nele deleto
			nContDel++
		EndIf
	Next nUnMdRS
	aSize(aRet,Len(aRet)-nContDel)//ajusto o tamanho do aRet

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Buscar taxa de administracao para pagamento                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lCobCoPart .And. cTipPre == GetNewPar("MV_PLSTPIN","OPE") .and. !lDoppler .And. lCalcTX

   aNiveis := PLSESPNIV(cCodPad)
   nNiveis := (aNiveis[1]+1)     
   cREGGOP := aDadUsr[63]
   cGRUOPE := aDadUsr[64]

   aRetFun := PLSGRUOPE("2",BAU->BAU_CODOPE,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cCodEsp,"",cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSREA,NIL,cFinate,cCodRda,cRdaEdi)
   
   nPrTxPag := aRetFun[4]
   nAcuPac  := 0
      
   If nPrTxPag > 0     
      For nInd := 1 To Len(aRet)
          For nPos := 1 To Len(aRet[nInd,5])
              If Len(aRet[nInd,5,nPos]) >= 8
                 aRet[nInd,5,nPos,8] := aRet[nInd,5,nPos,4]
              Endif   
              aRet[nInd,5,nPos,4] := round((aRet[nInd,5,nPos,4]+(aRet[nInd,5,nPos,4]*nPrTxPag)/100),2)
              nAcuPac += aRet[nInd,5,nPos,4]                   
          Next    
      Next                 
      nVlrTot := nAcuPac
   Endif
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aqui valorizo o caso de quando e lancado por pacote (valores fechados p/ o procedimento inteiro)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(aRet)
    For nPos := 1 To Len(aRet[nInd,5])
        If aRet[nInd,5,nPos,5] > 0 .And. nVlrPacote == 0
           If nPrTxPag == 0
              nVlrPacote 	:= aRet[nInd,5,nPos,5]
           Else
              nVlrPacote  	:= aRet[nInd,5,nPos,5] + round(((aRet[nInd,5,nPos,5]*nPrTxPag)/100),2)           
           Endif   
           Exit
        Endif
    Next       
    If nVlrPacote > 0
       Exit
    Endif   
Next        

If nVlrPacote > 0
   nAcuPac := 0
   For nInd := 1 To Len(aRet)
       For nPos := 1 To Len(aRet[nInd,5])
           aRet[nInd,5,nPos,4] := aRet[nInd,5,nPos,4]
           nAcuPac += aRet[nInd,5,nPos,4]
       Next    
   Next                 
   nVlrTot := nAcuPac
Endif                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aqui e calculado o valor do conceito qtd x percentual...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCobCoPart
   lCobQtdPer := GetNewPar("MV_PLSARQC","1") == "1" //Cobranca 
Else
   lCobQtdPer := .T. //Pagamento 
Endif   
                               
If ExistBLock("PLSQTPER")
	lCobQtdPer := ExecBlock("PLSQTPER",.F.,.F.,{cCodPad,cCodPro,aQtdPer,nQtdReal,cCodRDA,cCodLoc,cCodEsp,lCobCoPart,xFilial("BD6")+cChaveGui,lCobQtdPer})
Endif                                                            

If lCobQtdPer .And. Len(aQtdPer) == 0 .And. !Empty(cChaveGui) .and. !Empty(cSequen)
   aQtdPer := PlMonQtPer(cSequen,cCodPad,cCodPro,nQtdReal,.F.,xFilial("BD6")+cChaveGui,dDatPro)
Endif

If lCobQtdPer .And. Len(aQtdPer) > 0                                    
   aEval(aQtdPer,{|x| nQtdPer := nQtdPer + IF(x[3] > 0,1,0) })
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Aqui e calculado o valor do conceito qtd x percentual...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nQtdPer > 0
      cUndsNegC := GetNewPar("MV_PLSUDCQ","")
      For nInd := 1 To Len(aRet)
          For nPos := 1 To Len(aRet[nInd,5])
              
              //Se o subitem for um da lista e for um pagamento vou pagar o valor integral ou seja
              //o valor unitario do item x a quantidade (ex: R$ 100,00 * qtd 3)
              If AllTrim(aRet[nInd,1]) $ cUndsNegC 
                 nVlrAcuTot += aRet[nInd,5,nPos,4]
              Else   
                 //aqui mesmo o procedimento esta calculado com qtd 5, eu volto p/ o valor unitario
                 //ex. valor do evento 10,00
                 //    qtd             5
                 //    aqui vai estar  50,00
                 //    meu objetivo abaixo e chegar de novo aos 10,00
                 nVlrQtd1 := aRet[nInd,5,nPos,4]/nQtdReal
                 nVlrAcu  := 0
           
                 For nAux := 1 To Len(aQtdPer)
                     If aQtdPer[nAux,3] > 0 
                        If aQtdPer[nAux,1] == "1" //credito
                           nVlrAcu += nVlrQtd1 + (nVlrQtd1 - ((nVlrQtd1*aQtdPer[nAux,3])/100))
                        Else //debito
                           nVlrAcu += (nVlrQtd1*aQtdPer[nAux,3])/100
                        Endif   
                     Endif   
                 Next
                 aRet[nInd,5,nPos,4] := round(nVlrAcu,2)
                 nVlrAcuTot += nVlrAcu
              Endif   
          Next    
      Next                         
      nVlrTot := nVlrAcuTot
   Endif   
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula o conceito de horario especial...                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If !Empty(cHorCir)
	
	lFlag := .T.
	//conceito para pagar horario especial so para urgencia e emergencia
	If lHorEspec
		lFlag := .F.
	 	If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
	 		lFlag := .T.
	 	Endif	
	Endif
	BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
	BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
	cCodAti := GetNewPar("MV_PLSGHEP","001")
	BAS->(DbSetOrder(2))
	If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))
		
		If lBY5_VIGINI .And. lBY5_VIGFIN
			While !BY5->(Eof()) .and. BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. BY5->BY5_CODHON == cCodTab
				If  ( (Dtos(dDatAnalise) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
					( (Dtos(dDatAnalise) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN )) 
						cCodAti		:= BY5->BY5_CODATI
						nPerHorEsp	:= PLCALCHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)
				EndIf
			 	BY5->(dbSkip())
			EndDo
		Else
			cCodAti		:= BY5->BY5_CODATI
			nPerHorEsp	:= PLCALCHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)
		EndIf
		
	ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .and. !Empty(BF8->BF8_CODATI)
		cCodAti		:= BF8->BF8_CODATI
		nPerHorEsp	:= PLCALCHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)
	ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
		nPerHorEsp	:= PLCALCHE(cCodAti,dDatCir,cHorCir,cCodRDA,cCodLoc)
	Else
		nPerHorEsp	:= 0
	EndIf
	
	If ExistBLock("PLSHRESP")
		nPerHorEsp := ExecBlock("PLSHRESP",.F.,.F.,{nPerHorEsp,dDatCir,cHorCir,cCodTab,lCobCoPart,lCompra,cCodPad,cCodPro,lReembolso})
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso haja horario especial atualiza os valores...                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPerHorEsp > 0
		nVlrAcuTot := 0
		nVlrAcu    := 0
		cTrbTpPre  := ""
		nBckHorEsp := nPerHorEsp
		For nInd := 1 To Len(aRet)
			nPos := AsCan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(aRet[nInd,1])})
			
			If nPos == 0
				nPos := AsCan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(PLSA720VND(aRet[nInd,1]))})
			Endif
			If nPos > 0
				cTrbTpPre := aRdas[nPos,6]
			Else
				cTrbTpPre := cTipPre
				//isso nao e o ideal, o que acontece e que pode haver tabelas (bf8) diferente p pagar e receber
				//so que elas podem ter unidades diferentes para o mesmo procedimento
				//exemplo eu pago pela 001 que e HM e cobro pela 018 que e HMR
				//ai se falhar o ascan acima que e o caso eu nao consigo apurar o horario especial p cobrar
				//o else implementado resolve mais nao e o ideal, o ideal e o sistema sempre entender a estrutura
				//da TDE com base na sua real unidade. No protheus 9 vamos ter o BD7_CODUNM para PAGAR e um
				//outro campo p receber.
			Endif
			
			If ( aRet[nInd,10] == "1" ) .And. ( cTrbTpPre $ cPreHEsp .Or. PLSAHESP(cTrbTpPre,cCodPad,cCodPro) ).And. (aRet[nInd,16]) //Somente se considerar horario especial...
				For nPos := 1 To Len(aRet[nInd,5])
					nVlrAcu := aRet[nInd,5,nPos,4] + round(((aRet[nInd,5,nPos,4] * nBckHorEsp)/100),2)
					aRet[nInd,5,nPos,4] := nVlrAcu
					If  Len(aRet[nInd,5,nPos]) >= 11 .and. ValType(aRet[nInd,5,nPos,11]) == 'C'
						aRet[nInd,5,nPos,11] := '1'
						aRet[nInd,17] := nBckHorEsp
					Endif
					nVlrAcuTot += nVlrAcu
				Next
			Else
				For nPos := 1 To Len(aRet[nInd,5])
					nVlrAcuTot += aRet[nInd,5,nPos,4]
				Next
				nPerHorEsp := 0 //se caiu nesse else, quer dizer que não tem horário especial e por isso a porcentagem de hora especial deve ser zero
			Endif
		Next
		nPerHorEsp := round( ((nVlrAcuTot/nVlrTot)-1)*100, 2 )
		nVlrTot := nVlrAcuTot
	Endif
//Endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para manipular o aRet...                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLCALCEV")
    aRetPtEn 	:= ExecBlock("PLCALCEV",.F.,.F.,{ lCobCoPart,lCompra,nVlrTot,aRet,cCodInt,aRdas,cCodPad,cCodPro,cCdProduto,nQtd,dDatPro,aDadUsr,nVlrApr,cChaveLib })
	nVlrTot  	:= Round(aRetPtEn[1],2)                                   
	aRet	 	:= aRetPtEn[2]
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se o Regime de Internacao tiver contido no parametro fator deve ser 1
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nFatMul > 1 .And. cRegInt $ GetNewPar("MV_FTREGI","@")
	nFatMul := 1  
	For nI := 1 To Len(aRet)
		For nY := 1 To Len(aRet[nI,5])
			aRet[nI,5,nY,6] := nFatMul	
		Next
	Next
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas...                                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {aRet,nVlrTot,cCodTab,cAliasTab,nPerHorEsp,nPrTxPag,cConsFt,nFatMul} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETTAB  ³ Autor ³ Tulio Cesar          ³ Data ³ 02.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Busca a tabela de pagamento de uma rda                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 7.10                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cCodPad    -> Codigo do Tipo de Tabela                        ³±±
±±³            ³ cCodPro    -> Codigo do Procedimento                          ³±±
±±³            ³ dDatAnalise -> Data base para checagem...                     ³±±
±±³            ³ cCodInt    -> Codigo da Operadora                             ³±±
±±³            ³ cRDA       -> Codigo da Rede de Atendimento                   ³±±
±±³            ³ cEspec     -> Codigo da especialidade que a RDA executou      ³±±
±±³            ³ cSubEsp    -> Codigo da sub-especialidade que a RDA executou  ³±±
±±³            ³ cCodLoc    -> Codigo do Local de Atendimento da RDA           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETTAB(cCodPad,cCodPro,dDatAnalise,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,;
				   dDatPro,cTipo,cOpeOri,cCodProduto,cModExec,cAcao,aDadUsr,cTipPre,;
				   cRegPag,cRegCob,lReembolso,cUFAte,cMunAte,cRegAte,cFinAte,lObsoleto,lweb, cTipAte,cCodEmp,cAno,cMes)
LOCAL cCodTab 	 	:= ""
LOCAL lOk     	 	:= .T.
LOCAL cMsg    	 	:= ""
LOCAL cAlias  	 	:= ""
LOCAL cCodCri 	 	:= ""
LOCAL aRetFun			:= {}
LOCAL nOrdBA0 	 	:= BA0->(IndexOrd())
LOCAL nRecBA0 	 	:= BA0->(Recno())
LOCAL lInterc    	:= .F.
LOCAL cCodOpeInt 	:= ""
LOCAL aRetInt    	:= {}
LOCAL cREGGOP    	:= ""
LOCAL cGRUOPE    	:= ""
LOCAL aNiveis    	:= PLSESPNIV(cCodPad)
LOCAL nNiveis    	:= (aNiveis[1]+1)     
LOCAL nForBE9    	:= 1
LOCAL nForBC0	 		:= 1
LOCAL cCodAux    	:= ""
LOCAL cChaveBE9  	:= ""
LOCAL cChaveBC0  	:= ""                       
LOCAL aPesqui	 		:= {} 
LOCAL nFor		 	:= 0
LOCAL __XaRetTabPre	:= {.F.,{}}
LOCAL cTabPre 	 	:= ""
LOCAL cSlvTab 	 	:= ""
LOCAL cSlvAli	 		:= ""
LOCAL lTabEsp 	 	:= .F.
LOCAL nTab		 	:= 0
LOCAL aTabs		 	:= {}
LOCAL nBmb		 	:= 0
LOCAL aCodTab    	:= {}
LOCAL lB13_TABPRE 	:= PLSALIASEX("B13") .and. B13->(FieldPos("B13_TABPRE")) > 0 
LOCAL lB12_TABPRE 	:= PLSALIASEX("B12") .and. B12->(FieldPos("B12_TABPRE")) > 0 
LOCAL lBBI_CODTAB 	:= BBI->(FieldPos("BBI_CODTAB")) > 0
LOCAL lBBI_TABPRE 	:= BBI->(FieldPos("BBI_TABPRE")) > 0
LOCAL lBC0_DATBLO 	:= BC0->(FieldPos("BC0_DATBLO")) > 0 
LOCAL lBMB_TABPRE 	:= BMB->(FieldPos("BMB_TABPRE")) > 0
LOCAL lB30_CODTAB 	:= PLSALIASEX("B30") .and. B30->(FieldPos("B30_CODTAB")) > 0
LOCAL lBC5_TABPRE 	:= BC5->(FieldPos("BC5_TABPRE")) > 0
LOCAL lPgtIcl     	:= GetNewPar("MV_PLSPCRL",.F.)
LOCAL cChvHsh			:= ""
LOCAL aRtTab			:= {}
LOCAL lGetHsh			:= .F.
LOCAL lHabThasMap		:=  GetNewPar("MV_PLTHMP",.F.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
LOCAL aListRetTab		:= {}
LOCAL aVigAtu			:= {}	
LOCAL lReaprov          := GetNewPar("MV_PLSREAP",.F.) == .T.    
LOCAL aRetReaprov              
LOCAL cCodPla    	    := ""

DEFAULT cOpeOri    	:= PLSINTPAD()
DEFAULT cTipo      	:= "1" //1 Pagar 2 Receber
DEFAULT cCodProduto	:= ""
DEFAULT dDatPro    	:= dDatAnalise
DEFAULT cModExec   	:= "1"
DEFAULT cAcao      	:= "1"
DEFAULT aDadUsr    	:= {}                    
DEFAULT cTipPre    	:= ""                    
DEFAULT cRegPag		:= ""
DEFAULT cRegCob		:= ""
DEFAULT lReembolso 	:= .F.
DEFAULT cUFAte     	:= ""
DEFAULT cMunAte    	:= ""
DEFAULT cRegAte		:= ""
DEFAULT cFinAte		:= ""
DEFAULT lObsoleto	:= .F.
DEFAULT lweb		:= .F.
Default ctipAte   := ""
DEFAULT cCodEmp     := ""  
DEFAULT cAno        := ""
DEFAULT cMes        := ""

If Len(aDadUsr) == 0
   aDadUsr := PlsGetUsr()
Endif    

cCodPla := IIF(Len(aDadUsr)>=11,aDadUsr[11], "")


//cModExec       "1" - Inclusao Nota via atendimento ou dig conta  "2" - PTU        
//cAcao   "1" Inclusao de evento      "2" Valorizacao
If lHabThasMap
	//Aproveita o processamento feito anteriormente para a mesma chave
	__oRetTab := PRetoRetTab()
	cChvHsh := cTipo + cCodPad + cCodPro + cCodInt + cCodRDA + cEspec + cSubEsp + cCodLoc + cCodProduto + cUFAte + cMunAte + cRegAte + cFinAte + Iif(lReembolso,"1","0")
	
	 //Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no Get
	cChvHsh := MD5( cChvHsh, 2 ) 
	lGetHsh := __oRetTab:Get(cChvHsh,aRtTab)
	
	
	IF lGetHsh
		iF Len(aRtTab) >= 7 //vetor com a data que achou antes
			/*
			aRtTab[7] - Retorna a vigencia utilziada anteriormente, sendo
			aRtTab[7][1]- Alias da tabela
			aRtTab[7][2]- Vigencia Inicial
			aRtTab[7][3]- Vigencia Final  
			*/
			If Len(aRtTab[7]) > 0 .AND. ! ( ( Empty(aRtTab[7][2]) .Or.  aRtTab[7][2] <= dDatAnalise) .And.;  //dataDe
				   ( Empty(aRtTab[7][3]) .Or.  aRtTab[7][3] >= dDatAnalise) )		  //dataAte
				 //Se a data da analise nao estiver dentro da vigencia encontrada enteriormente, preciso calcular de novo
				 lGetHsh:= .F.	  
				 aRtTab := {}
			EndIf
		Else
			lGetHsh:= .F.
			aRtTab := {}
		EndIf 
	EndIf
Endif

If !lGetHsh

	If ExistBlock("PLSFIATE")
	   cFinAte := ExecBlock("PLSFIATE",.F.,.F.,{cFinAte})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for reembolso busco as tabelas para reembolso	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lReembolso
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Ordem de pesquisa:
		//³Municipio         
		//³Estado     
		//³Tabela de vinculo TDES (B7T) x Operadora        
		//³Operadora
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		AaDd(aPesqui,"B13")
		AaDd(aPesqui,"B12")
		AaDd(aPesqui,"B7T")
		AaDd(aPesqui,"BA0")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Este P.E. permite alterar a ordem de pesquisa.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLSTABPA")
		   aPesqui := ExecBlock("PLSTABPA",.F.,.F.,{aPesqui,lReembolso})                                         
		Endif
		// Realiza a busca
		For nFor:=1 To Len(aPesqui)
			
			If aPesqui[nFor] == "B13" .and. Empty(cCodTab) .And. PLSALIASEX("B13") .And. SIX->( MsSeek("B131") )
			
				if empty(cUFAte) .or. empty(cMunAte)
					DbSelectArea("BB8")
					BB8->(DBSetOrder(1))
					If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
						cUFAte	:= iif(empty(cUFAte),BB8->BB8_EST,cUFAte)
						cMunAte:= iif(empty(cMunAte),BB8->BB8_CODMUN,cMunAte)
					endIf
				endIf	
			
				// Verifico pelo campo de Estado e Municipio de Atendimento	    
		   		If !empty(cUFAte) .and. !empty(cMunAte)
		   		
					// Depois localiza o municipio com vigencia ativa.
		   			DbSelectArea("B13")
					B13->(DbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
					If B13->(DbSeek(xFilial("B13")+cCodInt+cUFAte+cMunAte))
					
						While !B13->( Eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+cUFAte+cMunAte
														
							If PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)
												
								If !empty(B13->B13_CODTAB)
								
									If PLCHREMTB(cCodPro,B13->B13_CODTAB)
										
										cCodTab := SubStr(B13->B13_CODTAB,5,3)
										
										If Empty(cSlvTab)
											cSlvTab := cCodTab
										Endif
										
										cAlias  := "B13"
									Endif
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .and. lB13_TABPRE .and. !Empty(B13->B13_TABPRE)
									
										__XaRetTabPre := Eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B13',cEspec,NIL)
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
										
											If PLCHREMTB(cCodPro,__XaRetTabPre[2][7])
											
												cCodTab := __XaRetTabPre[2][7]
												
												If Empty(cSlvTab)
													cSlvTab := cCodTab
												Endif
												cAlias  := "B13"
													
												// Encerra o processamento quando encontrar uma tabela valida.	
												Exit
											Endif
										Endif
									Endif
								Endif
							Endif
						B13->( dbSkip() )
						Enddo
					Endif
					// Encerra o processamento quando encontrar uma tabela valida.	
					If !Empty(cCodTab)
						Exit
					Endif						
				Endif
			ElseIf aPesqui[nFor] == "B12" .and. Empty(cCodTab) .And. PLSALIASEX("B12")
			
				if empty(cUFAte)
					DbSelectArea("BB8")
					BB8->(DBSetOrder(1))
					If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
						cUFAte := BB8->BB8_EST
					endIf
				endIf	
				
				// Verifico pelo campo de Estado de Atendimento
				If !empty(cUFAte)
				
					DbSelectArea("B12")
					B12->(DbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
					If B12->(DbSeek(xFilial("B12")+cCodInt+cUFAte)) //cTabPes
				
						While !B12->( Eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+cUFAte
				
							If PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)					
				
								If !Empty(B12->B12_CODTAB)
				
									If PLCHREMTB(cCodPro,B12->B12_CODTAB)
										cCodTab := SubStr(B12->B12_CODTAB,5,3)
										cAlias  := "B12"
										If Empty(cSlvTab)
											cSlvTab := cCodTab
											cSlvAli := cAlias
										Endif
									Endif
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .and. lB12_TABPRE .and. !Empty(B12->B12_TABPRE)
									
										__XaRetTabPre := Eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B12',cEspec,NIL)
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
											
											If PLCHREMTB(cCodPro,__XaRetTabPre[2][7])
												cCodTab := __XaRetTabPre[2][7]
												cAlias  := "B12"              
												If Empty(cSlvTab)
													cSlvTab := cCodTab
													cSlvAli := cAlias
												Endif
											Endif
										Endif
									Endif
								Endif
							Endif
							// Encerra o processamento quando encontrar uma tabela valida.
							If !Empty(cCodTab)
								Exit
							Endif
							B12->( dbSkip() )
						Enddo
					Endif
				Endif
			ElseIf aPesqui[nFor] == "BA0" .and. Empty(cCodTab)
				BA0->(DbSetOrder(1))
				If BA0->(DbSeek(xFilial("BA0")+cCodInt)) .And. !Empty(BA0->BA0_TBRFRE)
					If PLCHREMTB(cCodPro,cCodInt+BA0->BA0_TBRFRE)
						cCodTab := BA0->BA0_TBRFRE
						cAlias  := "BA0"
						If Empty(cSlvTab)
							cSlvTab := cCodTab
							cSlvAli := cAlias
						Endif
					Endif
				Endif
			ElseIf PlsAliasExi("B7T") .and. aPesqui[nFor] == "B7T" .and. Empty(cCodTab)
				B7T->(DbSetOrder(1))
				If B7T->(MsSeek(xFilial("B7T") + cCodInt + cCodPad))
					While B7T->(!EOF()) .AND. xFilial("B7T")+cCodInt+cCodPad == B7T->(B7T_FILIAL+B7T_CODINT+B7T_CODPAD)
						//Verifica se o calculo será feito com base na tabela de reembolso ou tabela de preços
						If !empty(B7T->B7T_TABREE)
							//Calculo utilizando a tabela de reembolso
							If PLCHREMTB(cCodPro, cCodInt + B7T->B7T_TABREE)
								cCodTab := B7T->B7T_TABREE
								cAlias  := "B7T"
								
								If Empty(cSlvTab)
									cSlvTab := B7T->B7T_TABREE
									cSlvAli := cAlias
								EndIf
								
								//Encontrou o procedimento em pelo menos uma tabela, sai do while.
								Exit
							EndIf				
						EndIf
						
						B7T->(Dbskip())
					Enddo
				EndIf
			EndIf 
			
			// Caso encontrou o codigo eu saio do laco
			If !Empty(cCodTab)
				Exit
			EndIf
		Next
	Else
	          
		If lReaprov
		   aRetReaprov := PLSReaVal("RETTAB",cCodRda,subs(cCodLoc,1,3),cEspec,cCodPad,Alltrim(cCodPro),nil,cTipo=="1",cAno,cMes,nil,dDatPro,cCodPla)   
		   cCodTab     := aRetReaprov[2]
		   cAlias      := aRetReaprov[3]  
		   aVigAtu     := {cAlias,cTod("  /  /  "),cTod("  /  /  ")}       
	    Endif             
	
   	    If Empty(cCodTab)
	
		// Quando este parametro esta vazio a ordem segue busca dinamica
		If Empty(AllTrim(GetNewPar("MV_PLSTBPD",""))) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ordem de pesquisa:                            ³
			//³Vigencias do Grupo Operadora                  ³
			//³Local de Atendimento X Especialidade X Produto³
			//³Local de Atendimento                          ³
			//³Estado                                        ³
			//³Municipio                                     ³
			//³Operad x Tp Prest x Pagto                     ³
			//³Operadora x Tdes Pagto e Recto                ³
			//³Operadora                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		AaDd(aPesqui,"BGH")
			AaDd(aPesqui,"BBI")
			AaDd(aPesqui,"BB8")
			AaDd(aPesqui,"B12")
			AaDd(aPesqui,"B13")
			AaDd(aPesqui,"BMB")
			AaDd(aPesqui,"BH0")
			AaDd(aPesqui,"B24")
			AaDd(aPesqui,"B30")
			AaDd(aPesqui,"B85")             
			AaDd(aPesqui,"B29")             
			AaDd(aPesqui,"BA0")
		// padrao	
		Else         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ordem de pesquisa:                            ³
			//³Vigencias do Grupo Operadora                  ³
			//³Loc. de Atend. X Espec. X Produto X Proced.   ³
			//³Local de Atendimento X Especialidade X Produto³
			//³Loc. de Atend. X Espec. X Proc. Aut.          ³
			//³Local de Atendimento                          ³
			//³Operad x Tp Prest x Pagto                     ³
			//³Operadora x Tdes Pagto e Recto                ³
			//³Operadora                                     ³
			//³Municipio                                     ³
			//³Estado	                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AaDd(aPesqui,"BGH")
			AaDd(aPesqui,"BE9")
			AaDd(aPesqui,"BBI") 
			AaDd(aPesqui,"BC0")
			AaDd(aPesqui,"BB8")
			AaDd(aPesqui,"BMB")
			AaDd(aPesqui,"BC5")
			AaDd(aPesqui,"BH0")
			AaDd(aPesqui,"B24")
			AaDd(aPesqui,"B30")
			AaDd(aPesqui,"B13")
			AaDd(aPesqui,"B12")
			AaDd(aPesqui,"B85")             
			AaDd(aPesqui,"B29")             
			AaDd(aPesqui,"BA0")
		Endif
			
		// * = Permite Parametrização de tabela de valorização
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Este P.E. permite alterar a ordem de pesquisa.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLSTABPA")
			aPesqui := ExecBlock("PLSTABPA",.F.,.F.,{aPesqui,lReembolso,lObsoleto})
		Endif
	   aDadUsr := PlsGetUsr() 
	   If Len(aDadUsr) >= 45
	   		cOpeOri := aDadUsr[45]     
	   Endif
	   If Len(aDadUsr) < 10 .And. lPgtIcl 
	   		//esse PlsDadUsr aqui pode dar problema pois nem sempre o BD6 esta posicinado quando entra nesta funcao,
	   		//inclusive pode ser que nem exista BD6 ainda, por isso eu inclui ali acima o PLSGETUSER()
	     	aDadUsr := PLSDADUSR(BD6->BD6_CODOPE+BD6->BD6_CODEMP+BD6->BD6_MATRIC+BD6->BD6_TIPREG+BD6->BD6_DIGITO,"1",NIL,dDatPro,NIL,NIL,NIL,NIL,.T.,NIL)
	     	If Len(aDadUsr) >= 45
	      		cOpeOri := aDadUsr[45]     
	     	Endif
	   EndIf
	    
		aRetInt    := PLSINTERC(cTipo,cCodRda,cOpeOri,cRegPag,cRegCob)
		lInterc    := aRetInt[1]
		cCodOpeInt := aRetInt[2]
		
		// Realiza a busca
		For nFor:=1 To Len(aPesqui)    
			aCodTab:={}			
			If aPesqui[nFor] == "BGH" .and. Empty(cCodTab)	
				If Len(aDadUsr) >= 63
				   cREGGOP    := aDadUsr[63]
				   cGRUOPE    := aDadUsr[64]
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se e intercambio atraves de rotina generica ³
				//³ Se for intercambio pega do grupo de operadora...     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lInterc .Or. cREGGOP == "1"
				   If BA0->(BA0_CODIDE+BA0_CODINT) <> cCodOpeInt
				      BA0->(DbSetOrder(1))
				      BA0->(MsSeek(xFilial("BA0")+cCodOpeInt))
				   Endif
		   
				   If cREGGOP <> "1"
				      cGRUOPE := BA0->BA0_GRUOPE
				   Endif   
		      
				   BGH->(DbSetOrder(1))
				   BGH->(MsSeek(xFilial("BGH")+cGRUOPE))
				   While ! BGH->(Eof()) .and. BGH->(BGH_FILIAL+BGH_GRUOPE) == xFilial("BGH")+cGRUOPE
				
				         If ( dtos(dDatAnalise) >= dtos(BGH->BGH_DATINI) ) .and. ( dtos(dDatAnalise) <= dtos(BGH->BGH_DATFIN) .or. Empty(BGH->BGH_DATFIN) )
				                        
				            If cTipo == "1" .And.  ( ( !Empty(BGH->BGH_TABPAG) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE") ) .Or. ( cREGGOP == "1" ) )
			                   cCodTab := BGH->BGH_TABPAG
			                   cAlias  := "BGH"
			                   If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
			                   Endif
								  aVigAtu := {cAlias,BGH->BGH_DATINI, BGH->BGH_DATFIN}
			                   Exit
				            ElseIf cTipo == "2" .And. ( ( ! Empty(BGH->BGH_TABREC) .And. cOpeOri <> PLSINTPAD() ) .Or. ( cREGGOP == "1" ) )
								 aVigAtu := {cAlias,BGH->BGH_DATINI, BGH->BGH_DATFIN}
			                   cCodTab := BGH->BGH_TABREC
			                   cAlias  := "BGH"
			                   If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
							   		Endif
									aVigAtu := {cAlias,B85->B85_VIGINI, B85->B85_VIGFIN}
				               	Exit
				            Endif   
				         Endif
				
				   BGH->(DbSkip())
				   enddo
		
				   BA0->(DbGoTo(nRecBA0))
				   BA0->(DbSetOrder(nOrdBA0))
				Endif              
			ElseIf aPesqui[nFor] == "BE9" .and. Empty(cCodTab)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico no nivel de Loc. de Atend. X Espec. X Produto X Proced.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	 						    
				For nForBE9 := 1 To nNiveis
				    If nForBE9 == 1
					       cChaveBE9  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodProduto+cCodPad+cCodPro
				    Else
					       cCodAux    := Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])
					       cCodAux    := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBE9-1),3]
					       cChaveBE9  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodProduto+cCodPad+cCodAux
				    Endif
								
				    BE9->(DbSetOrder(nForBE9))
				    If BE9->(MsSeek(cChaveBE9)) .And. ! Empty(BE9->BE9_CODTAB)
			     		cCodTab:= BE9->BE9_CODTAB  
			         cAlias	:= "BE9"
			         
			         If Empty(cSlvTab)
							cSlvTab := cCodTab
							cSlvAli := cAlias
						Endif
						aVigAtu := {cAlias,BE9->BE9_VIGDE, BE9->BE9_VIGATE}
			         	exit
					Endif                     
				Next
			ElseIf aPesqui[nFor] == "BBI" .And. Empty(cCodTab) // testado - ok.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico no nivel de Local de Atendimento X Especialidade X Produto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lBBI_CODTAB
					BBI->(DbSetOrder(1))
					If BBI->(MsSeek(xFilial("BBI")+cCodRDA+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodProduto))
		
						While !BBI->( Eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO ==;
													cCodRDA+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodProduto
						
							// Faz a analize da vigencia.
							If BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
								If ! Empty(BBI->BBI_CODTAB)
									cCodTab := Subs(BBI->BBI_CODTAB,5,3)
									cAlias  := "BBI"
									If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
									Endif
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .And. lBBI_TABPRE .And. !Empty(BBI->BBI_TABPRE)
	
										__XaRetTabPre := Eval(__XbRetTabPre, BBI->BBI_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BBI',cEspec,NIL)
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
											cCodTab := __XaRetTabPre[2][7]
											cAlias  := "BBI"
											If Empty(cSlvTab)
												cSlvTab := cCodTab
												cSlvAli := cAlias
											Endif    
											aVigAtu := {cAlias,BBI->BBI_VIGDE, BBI->BBI_VIGATE}
											// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
											Exit
										Endif
									Endif
								Endif
							Endif
							BBI->( dbSkip() )
						Enddo
					Endif
				Endif
			ElseIf aPesqui[nFor] == "BC0" .and. Empty(cCodTab)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico no nivel de Loc. de Atend. X Espec. X Proc. Aut.     		 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nForBC0 := 1 To nNiveis
					If nForBC0 == 1
						cChaveBC0  := xFilial("BC0")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPad+cCodPro
					Else
						cCodAux    := Subs(cCodPro,aNiveis[2,(nForBC0-1),1],aNiveis[2,(nForBC0-1),2])
						cCodAux    := cCodAux+Space(Len(BC0->BC0_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBC0-1),3]
						cChaveBC0  := xFilial("BC0")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPad+cCodAux
					Endif
					
					BC0->(DbSetOrder(nForBC0+1))
					If BC0->(MsSeek(cChaveBC0)) .and. ! Empty(BC0->BC0_CODTAB) 
						
						If lBC0_DATBLO .And. !Empty(BC0->BC0_DATBLO) .And. BC0->BC0_DATBLO <= dDatAnalise
	               		Loop
		            	Endif
		       		If PLSINTVAL("BC0","BC0_VIGDE","BC0_VIGATE",dDatAnalise)         
				    		cCodTab:= BC0->BC0_CODTAB
				      		cAlias	:= "BC0"
			      		
			      			If Empty(cSlvTab)
								cSlvTab := cCodTab
								cSlvAli := cAlias
							Endif	
		      				If BC0->(FieldPos("BC0_BANDA")) > 0 
				      			nBanda := BC0->BC0_BANDA
			      			EndIf
		      			ENDIF		
						aVigAtu := {cAlias,BC0->BC0_VIGDE, BC0->BC0_VIGATE}
	      				Exit
					Endif                     
				Next
			ElseIf aPesqui[nFor] == "BB8" .and. Empty(cCodTab)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico no nivel de Local de Atendimento            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BB8->(DBSetOrder(1))
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .And. ! Empty(BB8->BB8_CODTAB)
					cCodTab := BB8->BB8_CODTAB
					cAlias  := "BB8"
					If Empty(cSlvTab)
						cSlvTab := cCodTab
						cSlvAli := cAlias
					Endif
					aVigAtu := {cAlias,cTod("  /  /  "),cTod("  /  /  ")}
				Endif
			ElseIf aPesqui[nFor] == "BMB" .and. Empty(cCodTab)
	
				For nBmb := 1 To 2  
					// Primeiro tenta achar parametrização para o tipo de prestador corrente.
					// Se não achar, tenta achar parametrização generica.
	   				If nBmb == 1
						cAuxTipPre := cTipPre
					Else
						cAuxTipPre := Space(TamSX3("BMB_TIPPRE")[1])
					Endif
					
					If BMB->(MsSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
						While !BMB->( Eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
							
					   			// Faz a analize da vigencia.					
							If PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise) .And. PLVLDBA8(cCodInt,cCodPad,cCodPro,BMB->BMB_CODTAB,"BMB",aCodTab,dDatAnalise)
								If !Empty(BMB->BMB_CODTAB)
									cCodTab := BMB->BMB_CODTAB
									cAlias  := "BMB"
									If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
									Endif
									aVigAtu := {cAlias,BMB->BMB_VIGDE, BMB->BMB_VIGATE}
									// Ja encontrei uma tabela valida
									Exit
	
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .and. lBMB_TABPRE .and. !Empty(BMB->BMB_TABPRE)
										__XaRetTabPre := Eval(__XbRetTabPre, BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMB',cEspec,NIL)
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
										
											cCodTab:= __XaRetTabPre[2][7]
											cAlias	:= "BMB"
											
											If Empty(cSlvTab)
												cSlvTab := cCodTab
												cSlvAli := cAlias
											Endif
											aVigAtu := {cAlias,BMB->BMB_VIGDE, BMB->BMB_VIGATE}
											// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
											Exit
										Endif
									Endif
								Endif
							Endif
							BMB->( dbSkip() )
						Enddo
					Endif
					
					// Se ja encontrou a tabela, abandona o processamento.
					If !Empty(cCodTab) 
						Exit
					Endif
				Next
			ElseIf aPesqui[nFor] == "BH0" .and. Empty(cCodTab) .And. PLSALIASEX("BH0")
				BH0->(DbSetOrder(1))
				If BH0->(MsSeek(xFilial("BH0")+cCodInt+cCodPad))
					cAlias  := "BH0"
					While BH0->(!EOF()) .AND. xFilial("BH0")+cCodInt+cCodPad == BH0->(BH0_FILIAL+BH0_CODINT+BH0_CODPAD) 				
						If cTipo == "1"
							aaDD(aCodTab,BH0->BH0_TABPAG)
							If Empty(cSlvTab)
								cSlvTab := BH0->BH0_TABPAG
								cSlvAli := cAlias
								aVigAtu := {cAlias,cTod("  /  /  "),cTod("  /  /  ")}
							Endif
						Else
							AAdd(aCodTab,BH0->BH0_TABREC)
							If Empty(cSlvTab)
								cSlvTab := BH0->BH0_TABREC
								cSlvAli := cAlias
								aVigAtu := {cAlias,cTod("  /  /  "),cTod("  /  /  ")}
							Endif
						Endif
						
					BH0->(Dbskip())
					Enddo
				EndIf
			ElseIf aPesqui[nFor] == "BA0" .and. Empty(cCodTab)
				BA0->(DBSetOrder(1))
				If BA0->(MsSeek(xFilial("BA0")+cCodInt)) .And. ! Empty(BA0->BA0_CODTAB)
					cCodTab := BA0->BA0_CODTAB
					cAlias  := "BA0"       
					If Empty(cSlvTab)
						cSlvTab := cCodTab
						cSlvAli := cAlias
						aVigAtu := {cAlias,cTod("  /  /  "),cTod("  /  /  ")}
					Endif
				Endif
			ElseIf aPesqui[nFor] == "B12" .And. Empty(cCodTab) .And. PLSALIASEX("B12")
				
				if empty(cUFAte)
					DbSelectArea("BB8")
					BB8->(DBSetOrder(1))
					If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
						cUFAte := BB8->BB8_EST
					endIf
				endIf	
			
			
				// Verifico pelo campo de Estado de Atendimento
				If !empty(cUFAte)
				
					DbSelectArea("B12")
					B12->(DbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
					If B12->(DbSeek(xFilial("B12")+cCodInt+cUFAte))
						
						While !B12->( Eof() ) .And. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+cUFAte
						
							If PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)									
								
								If !Empty(B12->B12_CODTAB)
									cCodTab := SubStr(B12->B12_CODTAB,5,3)
									cAlias  := "B12"
									If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
									Endif
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .and. lB12_TABPRE .and. !Empty(B12->B12_TABPRE)
										__XaRetTabPre := Eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B12',cEspec,NIL)                  
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
											cCodTab := __XaRetTabPre[2][7]
											cAlias  := "B12"
											If Empty(cSlvTab)
												cSlvTab := cCodTab
												cSlvAli := cAlias
											Endif
										Endif
									Endif
								Endif
							Endif   
							If !Empty(cCodTab)
								aVigAtu := {cAlias,B12->B12_VIGDE, B12->B12_VIGATE}
								// Encerra o processamento quando encontrar uma tabela valida.
								Exit
							Endif						
							B12->( dbSkip() )
						Enddo
					Endif
				Endif
			ElseIf aPesqui[nFor] == "B13" .and. Empty(cCodTab) .And. PLSALIASEX("B13")
				
				if empty(cUFAte) .or. empty(cMunAte)
					DbSelectArea("BB8")
					BB8->(DBSetOrder(1))
					If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
						cUFAte	:= iif(empty(cUFAte),BB8->BB8_EST,cUFAte)
						cMunAte:= iif(empty(cMunAte),BB8->BB8_CODMUN,cMunAte)
					endIf
				endIf
							
				// Verifico pelo campo de Estado e Municipio de Atendimento	    
		   		If !empty(cUFAte) .and. !empty(cMunAte)
		   		
					// Depois localiza o municipio com vigencia ativa.
		   			DbSelectArea("B13")
					B13->(DbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
					If B13->(DbSeek(xFilial("B13")+cCodInt+cUFAte+cMunAte))
					
						While !B13->( Eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+cUFAte+cMunAte
														
							If PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)								
								
								If !Empty(B13->B13_CODTAB)
									cCodTab := SubStr(B13->B13_CODTAB,5,3)
									cAlias  := "B13"
									If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
									Endif
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .and. lB13_TABPRE .and. !Empty(B13->B13_TABPRE)
										
										__XaRetTabPre := Eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B13',cEspec,NIL)
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
											cCodTab := __XaRetTabPre[2][7]
											cAlias  := "B13"
											If Empty(cSlvTab)
												cSlvTab := cCodTab
												cSlvAli := cAlias
											Endif		
											aVigAtu := {cAlias,B13->B13_VIGDE, B13->B13_VIGATE}
											// Encerra o processamento quando encontrar uma tabela valida.	
											Exit
										Endif
									Endif
								Endif
							Endif
							B13->( dbSkip() )
						Enddo
					Endif
					If !Empty(cCodTab)
						Exit
					Endif
				Endif					
			ElseIf aPesqui[nFor] == "B30" .and. Empty(cCodTab) .And. PLSALIASEX("B30")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico no nivel de Local de Atendimento X Especialidade X Produto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lB30_CODTAB
					B30->(DbSetOrder(1))
					If B30->(MsSeek(xFilial("B30")+cCodRDA+cCodInt+cCodProduto))
					
						While !B30->( Eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO == cCodRDA+cCodInt+cCodProduto
						
							// Faz a analize da vigencia.					
							If PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
								If ! Empty(B30->B30_CODTAB)
									cCodTab := Subs(B30->B30_CODTAB,5,3)
									cAlias  := "B30"
									If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
									Endif
								Else
									// Trata amarração com a nova tabela de preço.
									If Empty(cCodTab) .and. !Empty(B30->B30_TABPRE)
										
										__XaRetTabPre := Eval(__XbRetTabPre, B30->B30_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B30',cEspec,NIL)
										
										If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
											cCodTab := __XaRetTabPre[2][7]
											cAlias  := "B30"
											If Empty(cSlvTab)
												cSlvTab := cCodTab
												cSlvAli := cAlias
											Endif
											aVigAtu := {cAlias,B30->B30_VIGDE, B30->B30_VIGATE}
											// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
											Exit
										Endif
									Endif
								Endif
							Endif
							B30->( dbSKip() )
						Enddo	
					Endif
				Endif
				
			ElseIf aPesqui[nFor] == "BC5" .and. Empty(cCodTab) .and. lBC5_TABPRE
				// Redefine as variaveis de controle
				cTabPre := ""
				lTabEsp := .F.
				
				// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
				BB8->(DBSetOrder(1))
				If  SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .And. ! Empty(BB8->BB8_TABPRE)
					cTabPre := BB8->BB8_TABPRE
					lTabEsp := .T.
				Endif
				
				// Verifica se existe tabela de preço especifica para esta RDA.
				BC5->(DbSetOrder(1))
				If BC5->( MsSeek(xFilial("BC5")+cCodInt+cCodRda+cTabPre) )
					
					// Processa as vigencias.
					While ! BC5->(Eof()) .And. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
						// TODO: tratar a vigencia.
						
						// Testa regra de tabela especifica.
						If ( lTabEsp .And. cTabPre == BC5->BC5_CODTAB ) .Or. ( ! lTabEsp )
						
							// Faz a analize da vigencia.					
							If PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
							
								// Trata amarração com a nova tabela de preço.
								If !Empty(BC5->BC5_TABPRE)
									
									__XaRetTabPre := Eval(__XbRetTabPre,BC5->BC5_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BC5',cEspec,NIL)
									
									If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
										cCodTab	:= __XaRetTabPre[2][7]
										cAlias  	:= "BC5"
										
										If Empty(cSlvTab)
											cSlvTab := cCodTab
											cSlvAli := cAlias
										Endif
										aVigAtu := {cAlias,BC5->BC5_DATINI, BC5->BC5_DATFIM}
										// Abandona o processamento se encontrar uma parametrização que atenda ao contexto.
										Exit
									Endif
								Endif
							Endif
						Endif
						BC5->( dbSkip() )
					Enddo
				Endif
			ElseIf aPesqui[nFor] == "B24" .and. Empty(cCodTab) .and. PLSALIASEX("B24")
				// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
				aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
				
				// Processa todas as tabelas de preço do prestador.
				For nTab := 1 To Len(aTabs)
					// Trata amarração com a nova tabela de preço/valorização.
					If !Empty(aTabs[nTab])
						
						__XaRetTabPre := Eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B24',cEspec,NIL)
						
						If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
							cCodTab := __XaRetTabPre[2][7]
							cAlias  := "B24"
							If Empty(cSlvTab)
								cSlvTab := cCodTab
								cSlvAli := cAlias
							Endif
							aVigAtu := {cAlias,B24->B24_VIGINI, B24->B24_VIGFIN}
							// Abandona o processamento se encontrar uma parametrização que atenda ao contexto.
							Exit
						Endif
					Endif
				Next
				    
			ElseIf aPesqui[nFor] == "B29" .and. Empty(cCodTab) .and. PLSALIASEX("B29")
				// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
				B29->(DbSetOrder(1))
				If B29->(MsSeek(xFilial("B29")+cCodRDA+cCodInt))
				
					While !B29->( Eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
					
						// Faz a analize da vigencia.
						If PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
	
							// Trata amarração com a nova tabela de preço/valorização.
							If !Empty(B29->B29_TABPRE)
								
								__XaRetTabPre := Eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B29',cEspec,NIL)
								
								If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
									cCodTab := __XaRetTabPre[2][7]
									cAlias  := "B29"
									If Empty(cSlvTab)
										cSlvTab := cCodTab
										cSlvAli := cAlias
									Endif
									aVigAtu := {cAlias,B29->B29_VIGINI, B29->B29_VIGFIN}
								// Abandona o processamento se encontrar uma parametrização que atenda ao contexto.
								Exit
								Endif
							Endif
						Endif
						B29->( dbSkip() )
					Enddo
				Endif
							
			ElseIf aPesqui[nFor] == "B85" .and. Empty(cCodTab) .and. PLSALIASEX("B62") .AND. PLSALIASEX("B85")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifico no nivel de Local de RDA x Associacao.						³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				B62->(DbSetOrder(1))
				If B62->(MsSeek(xFilial("B62")+cCodRDA+cCodInt))
				
					While !B62->( Eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					
						// Faz a analize da vigencia.
						If PLSINTVAL("B62","B62_DTVGIN","B62_DTVGFI",dDatAnalise)
					
							B85->( dbSetOrder(01) )
							If B85->( dbSeek(xFilial("B85")+B62->B62_ASSCLA) )
					
								While !B85->( Eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
									// Faz a analize da vigencia.
									If PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
										
										// Trata amarração com a nova tabela de preço.
										If !Empty(B85->B85_TABPRE)
											
											__XaRetTabPre := Eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B85',cEspec,NIL)
											
											If __XaRetTabPre[1] .AND. !Empty(__XaRetTabPre[2][7])
												cCodTab := __XaRetTabPre[2][7]
												cAlias  := "B85"
										  		If Empty(cSlvTab)
													cSlvTab := cCodTab
													cSlvAli := cAlias
													aVigAtu := {cAlias,B85->B85_VIGINI, B85->B85_VIGFIN}
												Endif
												// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
												Exit
											Endif
										Endif
									Endif
									B85->( dbSkip() )
								Enddo
								
								If !Empty(cCodTab)
									Exit
								Endif
							Endif
						Endif
						B62->( dbSkip() )
					Enddo
				Endif
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Verifica se encontrou a Tabela e se o procedimento existe para a tabela encontrada.
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If PLVLDBA8(cCodInt,cCodPad,cCodPro,@cCodTab,@cAlias,aCodTab,dDatAnalise)
				Exit
			EndIf
		Next
	Endif
		
	If !Empty(cSlvTab) .and. Empty(cCodTab) .And. cTipo == "1"
 
		If ! BD4->(MsSeek(xFilial("BD4")+cCodInt+cSlvTab+cCodPad+AllTrim(cCodPro)))
			BD4->(DbSetOrder(2))
			BD4->(MsSeek(xFilial("BD4")+AllTrim(cCodPro)))	
		   
			While ! BD4->(Eof()) .And. BD4->(BD4_FILIAL+AllTrim(BD4_CODPRO)) == xFilial("BD4")+AllTrim(cCodPro)
				If BD4->BD4_CDPADP == cCodPad .And. PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise)
						                                   
					cCodTab := Subs(BD4->BD4_CODTAB,5,3)
					cAlias  := "BD4"
													
					Exit
				Endif
				BD4->(DbSkip())
			Enddo		   
			If !Empty(cCodTab)
				BD4->(DBSetOrder(1))
				BD4->(MsSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad+AllTrim(cCodPro)))
			EndIf
		Endif	
	EndIf		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Favor nao mexer aqui, consultar o daher antes 22/04/2012
	//| O sistema sempre tem q considerar alguma tabela valida se ela existir, tem q manter o legado da 10
	//| Pois a funcao que pega a composicao d evento busca outra TDE se o evento nao estiver nela
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ		
	If !Empty(cSlvTab) .and. Empty(cCodTab)
		cCodTab := cSlvTab
		cAlias  := cSlvAli
	Endif
	
	If ExistBlock("PLSRTTAB")
		aRetFun := ExecBlock("PLSRTTAB",.F.,.F.,{cCodTab,cAlias,cCodPad,cCodPro,dDatAnalise,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,;
	                                              dDatPro,cTipo,cOpeOri,cCodProduto,cModExec,cAcao,lReembolso, ctipAte})
		cCodTab := aRetFun[1]
		cAlias  := aRetFun[2]
	Endif
	
	If empty(cCodTab) .and. !lweb  
	   PLSPOSGLO(PLSINTPAD(),__aCdCri059[1],__aCdCri059[2])
	   cCodCri	:= __aCdCri059[1]
	   cMsg	:= cCodCri+" - "+PLSBCTDESC()
	   lOk		:= .F.
	   
	   CoNout(cMsg)
	Endif
	aRtTab := {lOk,cMsg,cCodTab,cAlias,cCodCri,__XaRetTabPre,aVigAtu}
	
	If lHabThasMap			
		__oRetTab:Set(cChvHsh,aRtTab)
	Endif	
Endif

Return aRtTab

//Return({lOk,cMsg,cCodTab,cAlias,cCodCri,__XaRetTabPre})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCOMEVE  ³ Autor ³ Tulio Cesar          ³ Data ³ 02.09.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Busca a composicao do evento da TDE                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 7.10                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cCodPad    -> Codigo do Tipo de Tabela                        ³±±
±±³            ³ cCodPro    -> Codigo do Procedimento                          ³±±
±±³            ³ dDatAnalise -> Data base para checagem...                     ³±±
±±³            ³ cCodInt    -> Codigo da Operadora                             ³±±
±±³            ³ cRDA       -> Codigo da Rede de Atendimento                   ³±±
±±³            ³ cEspec     -> Codigo da especialidade que a RDA executou      ³±±
±±³            ³ cSubEsp    -> Codigo da sub-especialidade que a RDA executou  ³±±
±±³            ³ cCodLoc    -> Codigo do Local de Atendimento da RDA           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                  
//lRetCoC (retorna composicao convertida) - indica se a composicao a ser retornada deve ser a da tabela de conversao
Function PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,lRetCoC,lCobCoPart,;
				   cCodRDA,cCodEsp,cSubEsp,cCodLoc,cOrigem,aPartic,lAneste)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao                                                    ³
//³ 1 => Codigo da unidade de medida de saude                            ³
//³ 2 => Ordem de prioridade da unidade de medida                        ³
//³ 3 => Valor da unidade                                                ³
//³ 4 => Valor medio                                                     ³
//³ 5 => Percentual acima                                                ³
//³ 6 => Expressao ADVPL para calcular o procedimento                    ³
//³ 7 => Unidade de Medida(CH, M2, PA, ...)                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
LOCAL aRet        	:= {}
LOCAL nFor        	:= 0
LOCAL cConsFat    	:= ""
LOCAL cConsBd     	:= ""  
LOCAL cBloqPag	  	:= ""
LOCAL nOrdBR8     	:= BR8->(IndexOrd())
LOCAL nRecBR8 	  	:= BR8->(Recno()) 
LOCAL nOrdBC0     	:= BC0->(IndexOrd())
LOCAL nRecBC0 	  	:= BC0->(Recno())
LOCAL nOrdBDN     	:= BDN->(IndexOrd())
LOCAL nRecBDN 	  	:= BDN->(Recno())
LOCAL bRest       	:= { || BR8->(DbSetOrder(nOrdBR8)), BR8->(DbGoTo(nRecBR8)), ;
						  BC0->(DbSetOrder(nOrdBC0)), BC0->(DbGoTo(nRecBC0)), ;
						  BDN->(DbSetOrder(nOrdBDN)), BDN->(DbGoTo(nRecBDN))}
LOCAL dDatAnalise                                         
LOCAL cConsHES      := ""
LOCAL cCodUnmNeg  	:= GetNewPar("MV_PLSUNDS","INC")         
LOCAL cPLSREGANVE 	:= GetNewPar("MV_PLSRADP","1")
LOCAL cPorteMed   	:= ""
LOCAL nRec		  	:= 1
LOCAL aParPtoEnt  	:= {}    
LOCAL nValRef	  	:= 0
LOCAL aNiveis     	:= PLSESPNIV(cCodPad)
LOCAL nNiveis     	:= (aNiveis[1]+1)     
LOCAL nForBDN	  	:= 1
LOCAL cCodAux 	  	:= ""
LOCAL cChave      	:= ""
LOCAL nForBC0       := 0
LOCAL cConsViA    	:= ""            
LOCAL nPos          := 0
LOCAL nValRefBDN	:=	0
LOCAL nPerPro 		:= 0
LOCAL cChavePar     := ""
LOCAL lFoundBDN		:= .F.
Local lConsHE		:= .T.
LOCAL cCodTpa		:= ""
LOCAL cCodTiss		:= ""
LOCAL lBD4_CODTPA   := BD4->(FieldPos("BD4_CODTPA")) > 0
LOCAL lBD4_CONSFT   := BD4->(FieldPos("BD4_CONSFT")) > 0
LOCAL lBD3_CONSFT   := BD3->(FieldPos("BD3_CONSFT")) > 0
LOCAL lBD3_CONSBD   := BD3->(FieldPos("BD3_CONSBD")) > 0
LOCAL lBD3_CONSHE   := BD3->(FieldPos("BD3_CONSHE")) > 0
LOCAL lBD4_PORMED   := BD4->(FieldPos("BD4_PORMED")) > 0
LOCAL lBD3_CONSVA   := BD3->(FieldPos("BD3_CONSVA")) > 0
LOCAL lBR8_CONSFT   := BR8->(FieldPos("BR8_CONSFT")) > 0
LOCAL lBD4_PERPRO   := BD4->(FieldPos("BD4_PERPRO")) > 0
LOCAL lBD3_PAGBLO   := BD3->(FieldPos("BD3_PAGBLO")) > 0 
LOCAL cComReAnes    := GetNewPar("MV_PLSREAN","PA")
LOCAL nRet				:=0
LOCAL lGet				:=.F.						  					
LOCAL lHabThasMap	:=  GetNewPar("MV_PLTHMP",.F.) .AND. IsInCallStack('PLSA720MF')//Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
LOCAL aRetTab                                   
LOCAL cAliasTB      := ""
DEFAULT dDatPro    	:= dDataBase
DEFAULT cTipoGuia  	:= ""
DEFAULT lRetCoC    	:= .F.
DEFAULT lAneste     := .F.
DEFAULT lCobCoPart 	:= .T.
DEFAULT cCodRDA	   	:= ""
DEFAULT cCodEsp	   	:= ""
DEFAULT cSubEsp	   	:= ""
DEFAULT cCodLoc    	:= ""
DEFAULT cOrigem    	:= '0'
DEFAULT aPartic     := {}

If Empty(cCodTab)
	//Chamado TROL99: antes estava passando o BAU_TIPPRE como parâmetro, mas não tava posicionado        
	BAU->(DbSetOrder(1))
	BAU->(MsSeek(xFilial("BAU")+BD6->BD6_CODRDA))
	If !BD6->(Eof())
		aRetTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
 						 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
     					 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI=='04'),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)
     	cCodTab := aRetTab[3]
     	cAliasTB:= aRetTab[4]				 
    Else//Execucao SADT pelo portal
		aRetTab := PLSRETTAB(cCodPad,cCodPro,dDatPro,;
 						 cCodInt,cCodRda,cCodEsp,"",""/*BD6->(BD6_CODLOC+BD6_LOCAL)*/,;
     					 dtos(dDatPro),"1",cCodInt,""/*BD6->BD6_CODPLA*/,"1","1",nil,nil,nil,nil,.F.)
     	cCodTab := aRetTab[3]
     	cAliasTB:= aRetTab[4]				 
    EndIf
Endif

If lHabThasMap
	//Recupera conteudo da static definida no plsa498
	__oCompo := PRetoCompo()
	//Alimenta chave para verificar se a composicao do evento ja foi calculada anteriormente
	cChavePar	:= cCodTab + cCodPad + cCodPro + cCodInt + cTipoGuia + cOrigem + Iif(lAneste,'1','0') + IF(lRetCoC,"1","0") + IF(lCobCoPart,"1","0") + cCodRDA + cCodEsp + cSubEsp + cCodLoc
	//Busca no HashMap de composicoes ja carregadas
	lGet := __oCompo:Get(cChavePar,aRet)
	iF lGet
		For nRet:= 1 to Len(aRet)  //vetor com a data que achou antes
			If ! ( ( Empty(aRet[nRet][20]) .Or.  aRet[nRet][20] <= dDatPro) .And.;  //dataDe
				   ( Empty(aRet[nRet][21]) .Or.  aRet[nRet][21] >= dDatPro) )		  //dataAte
				 //Se a data da analise nao estiver dentro da vigencia encontrada enteriormente, preciso calcular de novo
				 lGet:= .F.	  
				 aRet := {}
				 exit
			EndIf
		Next nRet
	EndIf
Endif
//Se nao achou calcula novamente
If (!lGet .Or. lAneste) 
	aRet := {}
	If ExistBlock("PLSDATAN")
	   cPLSREGANVE := ExecBlock("PLSDATAN",.F.,.F.,{cTipoGuia,cPLSREGANVE})
	Endif
	
	If cPLSREGANVE == "1" //data do evento
	   dDatAnalise := dDatPro
	   If Empty(dDatPro)
	      dDatAnalise := dDataBase
	   Endif   
	Else //data da mudanca de fase/valorizacao
	   dDatAnalise := dDataBase
	Endif   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Composicao da TDE                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BD4->(DBSetOrder(1))
	If ! BD4->(MsSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad+AllTrim(cCodPro)))
	   BD4->(DbSetOrder(2))           
	   BD4->(MsSeek(xFilial("BD4")+AllTrim(cCodPro)))
	   
	   While ! BD4->(Eof()) .And. BD4->(BD4_FILIAL+AllTrim(BD4_CODPRO)) == xFilial("BD4")+AllTrim(cCodPro)
			If BD4->BD4_CDPADP == cCodPad .And. PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise)
	        	Exit
	     	Endif
	   		BD4->(DbSkip())
	   Enddo         
	   
	   cCodTab := Subs(BD4->BD4_CODTAB,5,3)
	   BD4->(DBSetOrder(1))
	   BD4->(MsSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad+AllTrim(cCodPro)))
	Endif   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna os dados da tabela de conversao	                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BD4->(Found()) 
		If lRetCoC .and. BF8->(FieldPos("BF8_TABCON")) > 0
			BF8->(DbSetOrder(1))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se existir tabela de conversao pego a composicao da tabela de conversao,	 |
			//| na verdade eu somente posiciono no procedimento referente na nova tabela     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .and. !Empty(BF8->BF8_TABCON)
				BD4->(DBSetOrder(1))                               
				If ! BD4->(MsSeek(xFilial("BD4")+cCodInt+BF8->BF8_TABCON+cCodPad+cCodPro))
					If ! BD4->(MsSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad+cCodPro))
					   BD4->(DbSetOrder(2))           
					   BD4->(MsSeek(xFilial("BD4")+cCodPro))
					   cCodTab := Subs(BD4->BD4_CODTAB,5,3)
					   BD4->(DBSetOrder(1))
					   BD4->(MsSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad+cCodPro))
					Endif
				Else
					cCodTab := subs(BD4->BD4_CODTAB,5,3)
				Endif
	 		Endif
	 	Endif
	Endif                                 
	
	If BD4->(Found())
	   While !BD4->(EOF()) .And. xFilial("BD4")+cCodInt+cCodTab+cCodPad+AllTrim(cCodPro) == BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+AllTrim(BD4_CODPRO))
	   
/*			If NaoEsta(BD4->BD4_CODIGO, aPartic)
	   			BD4->(DbSkip())
	   			Loop
	   		EndIf*/
	   
	         If (BD4->BD4_CODIGO $ cCodUnmNeg) .Or. (lAneste .And. !(Alltrim(BD4->BD4_CODIGO) $ cComReAnes))
	            BD4->(DbSkip())
	            Loop
	         Endif 
	         
	         If lBD4_CODTPA
			 	cCodTpa  := BD4->BD4_CODTPA
			 EndIf
	   
			 If lBD4_CONSFT
			 	cConsFat:= BD4->BD4_CONSFT
			 EndIf
	   	     
	         //A TDE agora e por vigencia...
	         If ( ( dtos(dDatAnalise) >= dtos(BD4->BD4_VIGINI) ) .And. ;
	              ( dtos(dDatAnalise) <= dtos(BD4->BD4_VIGFIM) .Or. Empty(BD4->BD4_VIGFIM) ) ) .Or. ;
	              ( Empty(BD4->BD4_VIGINI) .And. Empty(BD4->BD4_VIGFIM) )
	   
	            BD3->(DBSetOrder(1))
	            If BD3->(MsSeek(xFilial("BD3")+BD4->BD4_CODIGO))
	         
				   If Empty(cConsFat)
		              If lBD3_CONSFT
		                 cConsFat := BD3->BD3_CONSFT
		              Endif
		           EndIf   
	               
	               If lBD3_CONSBD
	                  cConsBd := BD3->BD3_CONSBD
	               Else
	                  cConsBd := "0" //Nao
	               Endif
	               
	               If lBD3_PAGBLO
	                  cBloqPag := BD3->BD3_PAGBLO
	               Else
	                  cBloqPag := "0" //Nao
	               Endif
	
					//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
					//º	Verifica se a Unidade de Medida Considera Calculo de Horario Especial	º
					//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
					If lBD3_CONSHE .And. !( BD3->BD3_CONSHE == "1" )
						lConsHE := .F.
					Else
						lConsHE := .T.
					EndIf
				
	               If lBD4_PORMED
	                  cPorteMed := BD4->BD4_PORMED
	               Else
	                  cPorteMed := ""                   
	               Endif
	            	
	            	If lBD3_CONSVA
	                  cConsViA := BD3->BD3_CONSVA
	               Else
	                  cConsViA := ""                   
	               Endif
	               
	               BR8->(DbSetOrder(1))
	               If BR8->(MsSeek(xFilial("BR8")+BD4->(BD4_CDPADP+BD4_CODPRO)))
	                  cConsHES := BR8->BR8_ADCNOT
	                  
	                  If lBR8_CONSFT .And. BR8->BR8_CONSFT == "0" //Nao e para considerar fat.multiplicacao..
	                     cConsFat := "0"
	                  Endif   
	               Else
	                  cConsHES := "0" 
	               Endif
	               
	               If cOrigem == '1'
					   	cChaveBDN  := xFilial("BDN")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodEsp+cCodTab+cCodPad+cCodPro+BD4->BD4_CODIGO
	
						BDN->(DbSetOrder(1))
	 	                If BDN->(MsSeek(cChaveBDN))
					      	nValRef := BDN->BDN_REF
							//MV_PLSCZDP = Considera Zero na Diferenciacao do Valor do Procedimento.
							If GetNewPar("MV_PLSCZDP",.F.)
								lFoundBDN := .T. 
							EndIf
					   	Endif
			       Endif       
			       
			       Eval(bRest) 
			       
			       If nValRef == 0  .And. ! lFoundBDN 
						nValRef := BD4->BD4_VALREF
						lFoundBDN := .F.
			       Endif
	         		
	         		nPerPro 		:= 0      
	            	If lBD4_PERPRO
	                     nPerPro := BD4->BD4_PERPRO
	            	Endif   
	                  
	               If !(AllTrim(BD4->BD4_CODIGO) $ GetNewPar("MV_PLSCAUX","AUX"))
						AaDd( aRet , {BD4->BD4_CODIGO,;
										PLSBD3ORDEM(BD3->BD3_ORDEM)		,;
										nValRef							,;
										BD4->BD4_VLMED					,;
										BD4->BD4_PERACI					,;
										BD3->BD3_RDMAKE					,;
										AllTrim(BD3->BD3_UNIDAD)		,;
										BD3->BD3_TIPVAL					,;
										cConsFat						,;
										cConsHES						,;
										cConsBd							,;
										cPorteMed						,;
										cBloqPag						,;
										cConsViA						,;
										cCodTab							,;
										cCodTpa							,;
										cCodTiss						,;
										lConsHE							,;//Validacao da Aplicacao do HE na Unidade de Medida
										nPerPro						,;
										BD4->BD4_VIGINI					,;
										BD4->BD4_VIGFIM,;
										cAliasTB } ) // Especificacao dos elementos do array no cabecalho da funcao
	               Else
	                   nValRefBDN := BD4->BD4_VALREF
	                   
	                   If lFoundBDN
							nValRefBDN := NoRound(nValRef)
	                   EndIf

	                   // Se a regra para anestesista for para apenas 1 profissional, altera nValRefBDN						
	                   IF AllTrim(BD4->BD4_CODIGO) == "AUA" .AND. !GetNewPar("MV_PLINAUA",.F.)
							nValRefBDN := 1
	                   EndIf

	                   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	                   //³ Se for auxiliar faz 1 lancto de acordo com a qtd...                          ³
	                   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	                   For nFor := 1 To nValRefBDN      
		                    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		                    //³ Ajuste para colocar a participacao correta
		                    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

                             If BD4->BD4_CODIGO = "AUX"  
		                        cCodTpa := AllTrim( StrZero(nFor, 2) )
		                    Endif   
	                       
							AaDd( aRet , {	AllTrim(BD4->BD4_CODIGO)		,;
											PLSBD3ORDEM(BD3->BD3_ORDEM)		,;
											nFor							,;
											BD4->BD4_VLMED					,;
											BD4->BD4_PERACI					,;
											BD3->BD3_RDMAKE					,;
											AllTrim(BD3->BD3_UNIDAD)		,;
											BD3->BD3_TIPVAL					,;
											cConsFat						,;
											cConsHES						,;
											cConsBd							,;
											cPorteMed						,;
											cBloqPag						,;
											cConsViA						,;
											cCodTab							,;
											cCodTpa							,;
											cCodTiss						,;
											lConsHE							,;//Validacao da Aplicacao do HE na Unidade de Medida
											nPerPro						,;
											BD4->BD4_VIGINI					,;
											BD4->BD4_VIGFIM,;
											cAliasTB } ) // Especificacao dos elementos do array no cabecalho da funcao
		               Next
					   nValRefBDN := 0 
			 		   lFoundBDN  := .F.
	               Endif                      
					 aVigAtu := {"BD4",BD4->BD4_VIGINI, BD4->BD4_VIGFIM }
	            Endif
	         Endif   
	   nValRef := 0     
	   BD4->(DBSkip())
	   Enddo
	Endif
	/*regra 4 cbhpm*/
	If GetNewPar("MV_PLPGPAN",.F.) .And. Len(aPartic) > 0
		lUnm := .F.
		For nFor := 1 TO Len(aRet)
			If valtype(aPartic[1,Len(aPartic[1])]) == "A" .and. aScan(aPartic[1,Len(aPartic[1])],{|x| x == aRet[nFor,1] .And. x == GetNewPar("MV_PLUNMAN","PAP")}) > 0
				lUnm := .T.
			EndIf
		Next nFor
		
		If !lUnm			
			aUnmAUA := PLSUNMAUA(cCodInt,cCodTab,GetNewPar("MV_PLUNMAN","PAP"),GetNewPar("MV_PLSQPOR","3"),dDatPro,Len(aRet[1]))
			If Len(aUnmAUA) > 0
				aAdd(aRet,aUnmAUA)
			EndIf
		EndIf	
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coloca os componentes do Evento em ordem de prioridade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRet := aSort(aRet,,,{|x,y| x[2] < y[2]})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para manipular regras da composicao do evento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("PLSCOMEV")
	   aParPtoEnt 	:= {aRet,cCodTab,cCodPad,cCodPro,dDatPro,cCodRDA,cTipoGuia,aPartic}
	   aRet       	:= ExecBlock("PLSCOMEV",.F.,.F.,aParPtoEnt)
	Endif
	If lHabThasMap
		//Alimenta o HashMap com a composicao ja calculada para buscas posteriores do mesmo procedimento.
		__oCompo:Set(cChavePar,aRet)
	Endif
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSVLREVE  ³ Autor ³ Tulio Cesar          ³ Data ³ 19.10.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Valoriza a unidade de medida                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus 7.10                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                  	
Function PLSVLREVE(cCodDoc,aParam)

LOCAL aRetExp := {}
LOCAL cMsg    := ""
LOCAL cCodCri := ""

BD3->(DBSetOrder(1))
If BD3->(MsSeek(xFilial("BD3")+cCodDoc))
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Calculo o valor do porte baseado na unidade de medida  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aRetExp  := ExecBlock(BD3->BD3_RDMAKE,.F.,.F.,aParam)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao ocorreu nenhum erro no calculo, verifico a porcentagem do valor  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Endif

If Len(aRetExp) == 0
   PLSPOSGLO(PLSINTPAD(),__aCdCri046[1],__aCdCri046[2])
   cCodCri := __aCdCri046[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   aRetExp := {.F.,cMsg,{0,"",0},cCodCri}
Endif

Return(aRetExp)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETTAUX ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a tabela de auxiliarea para uma TDE.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alexandre   ³14/09/12³ 		³ Ajuste na Rotina para Considerar mais de um  ³±±
±±³ Villar      ³        ³ 		³ tipo de Auxiliar na Valorizacao.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETTAUX(paramixb)
LOCAL cCodInt		:= paramixb[6]
LOCAL cCodTab		:= paramixb[8]
LOCAL nRef		:= paramixb[2]
LOCAL aRet		:= paramixb[3] 
LOCAL nFatMul		:= paramixb[20]
LOCAL cCodFun		:= paramixb[35]
LOCAL aVlBloq		:= paramixb[42]
LOCAL aRetAux		:= {}
LOCAL nValorHM	:= 0
LOCAL nVlrAux		:= 0
LOCAL nVlrAuxCal	:= 0
LOCAL nInd		:= 0
LOCAL nFor		:= 0
LOCAL lOK			:= .F.
LOCAL cAlias		:= ""
LOCAL cMsg		:= ""
LOCAL cCodCri		:= ""
LOCAL cDataCom			:= ""
LOCAL cMvPlCAAua	:= GetNewPar("MV_PLCAAUA","1") //Determina o tipo de calculo para os auxiliares anestesistas. 	1-por unidade de saúde configurado. 2-pelo total de procedimentos executados.
LOCAL cMvPlCAAux	:= GetNewPar("MV_PLCAAUX","1") //Determina o tipo de calculo para os auxiliares médicos. 		1-por unidade de saúde configurado. 2-pelo total de procedimentos executados.
LOCAL lMvPlInAUA	:= GetNewPar("MV_PLINAUA",.F.) //Determina a regra que permite a inclusão e configuração de mais de um Auxiliar Anestesista.

DBSelectArea("BP1")
BP1->(DbSetOrder(1))
If BP1->( DBSeek( xFilial("BP1") + cCodInt + cCodTab + cCodFun ) ) .AND. !( cCodFun == "AUA" .AND. !lMvPlInAUA .AND. nRef > 1 )

   While BP1->(!Eof()) .And. BP1->( BP1_FILIAL + BP1_CODINT + BP1_CODTAB + BP1_CODFUN ) == xFilial("BP1") + cCodInt + cCodTab + cCodFun

         If nRef == BP1->BP1_NUMAUX
         
            nVlrAux	:= BP1->BP1_PERCAX
            lOK		:= .T.
            cAlias	:= "BP1"
            Exit
            
         Endif
   
   BP1->(DbSkip())
   Enddo
   
Endif

If lOK
        
	For nInd := 1 To Len(aRet)
      
		If cCodFun == "AUA" .AND. cMvPlCAAua == "2"  // Se for Aux Anestesista e configurado "2" via parametro, calculo pelo total de procedimentos executados.
			
			For nFor := 1 To Len(aRet[nInd,5])
				If !( AllTrim(aRet[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX") )
					nValorHM += aRet[nInd,5,nFor,4]
				EndIf
			Next nFor
			
		ElseIf cCodFun == "AUX" .AND. cMvPlCAAux $ "2,3"  // Se for Aux Medico e configurado "2" via parametro, calculo pelo total de procedimentos executados.
			    
			    
			For nFor := 1 To Len(aRet[nInd,5])
				If AllTrim(aRet[nInd,1]) $ AllTrim( PLSCHMP( cCodFun ) ) 
			  			nValorHM += aRet[nInd,5,nFor,4] 
	            EndIf
			Next nFor
			
		ElseIf AllTrim(aRet[nInd,1]) $ AllTrim( PLSCHMP( cCodFun ) )
       
			For nFor := 1 To Len(aRet[nInd,5])
				nValorHM += aRet[nInd,5,nFor,4]
			Next nFor			
			Exit
			
		Endif
       
	Next nInd

	If nValorHM == 0 .And. Len(aVlBloq) >= 1
   
		aVlBloq := aClone(aVlBloq)[1]
      
		For nInd := 1 To Len(aVlBloq)
      
	   		If AllTrim(aVlBloq[nInd,1]) $ AllTrim( PLSCHMP( cCodFun ) )
          
				For nFor := 1 To Len(aVlBloq[nInd,5])
					If Len(aVlBloq[nInd]) >= 17 .and. aVlBloq[nInd,5,nFor,11] == '1' .and. aVlBloq[nInd,17] > 0
				   		nValorHM += aVlBloq[nInd,5,nFor,4]/(1+(aVlBloq[nInd,17]/100))
					Else
						nValorHM += aVlBloq[nInd,5,nFor,4]
					Endif
				Next nFor
				
        	  	Exit
		
			Endif
			
		Next nInd
		
	Endif   
   
 	nVlrAuxCal := ( ( nValorHM * nVlrAux ) / 100 )

	aAdd( aRetAux , { Round( nVlrAux , 2 ) , cAlias , Round( nRef , 2 ) , Round( nVlrAuxCal , 2 ) , 0 , nFatMul , "% PM" , 0 , 0 , "0" , '0' } )
   
Else

	PLSPOSGLO( PLSINTPAD() , __aCdCri037[1] , __aCdCri037[2] )
	cCodCri := __aCdCri037[1]
	cMsg    := cCodCri +" - "+ PLSBCTDESC()
   
Endif

Return( { lOK , cMsg , cCodCri , aRetAux } )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETUSNV ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a a U.S de um prestador e o nivel em que ela se encont³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daher		³		 |      | Novos niveis pagamento/cobranca			   |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETUSNV(paramixb,lPorteAnestesico,lObsoleto,nPorteOri,lUCONiv)
LOCAL nQtd       := paramixb[1]
LOCAL nRef       := paramixb[2]
LOCAL aRetExp    := paramixb[3]
LOCAL dDatAnalise:= paramixb[4]
LOCAL cCodRDA    := paramixb[5]
LOCAL cCodInt    := paramixb[6]         
LOCAL cCodEmp    := IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
LOCAL cCodTab    := paramixb[8]
LOCAL cCodLoc    := paramixb[7]
LOCAL cCodPad    := paramixb[9]
LOCAL cCodPro    := paramixb[10]
LOCAL cMes       := paramixb[11]
LOCAL cAno       := paramixb[12]
LOCAL cEspec     := paramixb[13]
LOCAL cSubEsp    := paramixb[14]
LOCAL cModPag    := paramixb[15]
LOCAL aCompo     := paramixb[16]  
LOCAL cTipPre    := paramixb[18]  
LOCAL cCdProduto := IIF(Len(paramixb[19])>0,paramixb[19,11],"")
LOCAL cVrProduto := IIF(Len(paramixb[19])>0,paramixb[19,12],"")
LOCAL cTipoUsr   := IIF(Len(paramixb[19])>0,paramixb[19,8],"")
LOCAL cConEmp    := IIF(Len(paramixb[19])>0,paramixb[19,9],"")
LOCAL cVerCon    := IIF(Len(paramixb[19])>0,paramixb[19,39],"")
LOCAL cSubCon    := IIF(Len(paramixb[19])>0,paramixb[19,41],"")
LOCAL cVerSub    := IIF(Len(paramixb[19])>0,paramixb[19,42],"")
LOCAL cOpeOri    := IIF(Len(paramixb[19])>0,paramixb[19,45],"")
LOCAL cOpeUsr    := IIF(Len(paramixb[19])>0,Subs(paramixb[19,2],atCodOpe[1],atCodOpe[2]),"")
LOCAL lInterc    := .F.
LOCAL nFatMul    := paramixb[20]
LOCAL cConsFt    := paramixb[21]
LOCAL aNiveis    := PLSESPNIV(cCodPad)
LOCAL nNiveis    := (aNiveis[1]+1)     
LOCAL nUSEspec   := paramixb[22]
LOCAL cAlEspec   := paramixb[23]
LOCAL cCodRDAReal:= paramixb[24]
LOCAL aRdas		 := paramixb[34]
LOCAL cCodUnd    := paramixb[35]
LOCAL lReembolso := paramixb[36]
LOCAL cConsBd    := paramixb[38]
LOCAL cPorteMed  := paramixb[39]
LOCAL cPadInt    := paramixb[29]                                     
LOCAL cUFAte	 := paramixb[48]                                     
local cMunAte	 := paramixb[49]

LOCAL lPorteMed  := ! Empty(cPorteMed)
LOCAL cNameBC0   := BC0->(RetSqlName("BC0"))
LOCAL cNameBBM   := BBM->(RetSqlName("BBM"))
LOCAL cNameBME   := BME->(RetSqlName("BME"))
LOCAL cNameBMG   := BMG->(RetSqlName("BMG"))
LOCAL cNameBE9	 := BE9->(RetSqlName("BE9"))
LOCAL cTabPre
LOCAL aRetTabPre := {}
LOCAL nFor       := 1
LOCAL nR		 :=1
LOCAL aRegs		 := {} 
LOCAL nVlr       := 0
LOCAL dVigIni	 := CtoD("")
LOCAL dVigFim	 := CtoD("")
LOCAL nVlrRea    := 0
LOCAL cAlias     := ""
LOCAL lOK        := .F.
LOCAL nAux       := 0
LOCAL nUs    
LOCAL nBanda     := 0
LOCAL nBandaRec  := 0
LOCAL nValorPMed := 0
LOCAL aRetUS     := {}                                                                    
LOCAL cMsg                                                                             
LOCAL cCodCri  
LOCAL nDesconto  := 0
LOCAL nAcrescimo := 0
LOCAL nTotCH     := 0                                                                  
LOCAL nVlrTotEve := 0
LOCAL aRetFun                            
LOCAL nOrdBAU    := BAU->(IndexOrd())
LOCAL nRecBAU    := BAU->(Recno())
LOCAL lChkNvLoc  := (GetNewPar("MV_PLSCRLI","0") == "1")
LOCAL lCobCoPart := paramixb[25]      
LOCAL cOpeInt
LOCAL aOrdensNiv
LOCAL nForNiv
LOCAL cChave
LOCAL nForBE9    := 1      
LOCAL cCodAux    := ""
LOCAL nVlrApr    := paramixb[17]     
LOCAL cREGGOP    := IIF(Len(paramixb[19])>0,paramixb[19,63],"")
LOCAL cGRUOPE    := IIF(Len(paramixb[19])>0,paramixb[19,64],"")
LOCAL aRetAux	 := {}           
LOCAL cContInd
LOCAL aRetPtoEnt
LOCAL cRegAte  := paramixb[30]                                     
LOCAL aRetInt
LOCAL lCoUSEs    := .T.        
LOCAL lFoundBE9  := .F.                                         
LOCAL cRegPag	 := paramixb[44]                                         
LOCAL cRegCob	 := paramixb[45]                                         
LOCAL aPacote	 := paramixb[46]
LOCAL aDadUsr    := aClone(paramixb[19])
Local lVig       := .T.    
Local cTipo		 := If(!lCobCoPart,"1","2")
LOCAL dDatPro	 := paramixb[40]
Local nBmb 		 := 0
Local cAuxTipPre := ""
Local lContinua  := .T.      
Local nTab		 := 0
Local cTabVlr	 := ""
LOCAL __XaRetTabPre	:= {.F.,{}}
LOCAL nValDef	 := 0
LOCAL lUndCop	 := .F.
LOCAL cFinAte	 := paramixb[47]
LOCAL lZeraTudo  := (GetNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.
LOCAL cCodEstAux := ""
LOCAL cCodMunAux := ""
LOCAL aCmpTmp	  := {}
LOCAL lFoundWay	  := .F.
LOCAL aRETUSNV	 := {}
LOCAL aVigAtu    := {} //Array que vai guardar a dataDe e dataAte referemte a vigencia do nivel que achar o valor
LOCAL lGet:= .F.
LOCAL lHabThasMap		:=  GetNewPar("MV_PLTHMP",.F.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
// Quando este parametro for enviado por parametro como .T., é porque a rotina foi chamada para calcular o porte anestesico
// de dentro da função PLSRETVPA.
DEFAULT	lPorteAnestesico := .F.                           
DEFAULT nPorteOri		 := 0

// Chamada recursiva da rotina para analisar a finalidade em branco.
DEFAULT lObsoleto:= .F.
DEFAULT lUCONiv   := .F.
If lHabThasMap .AND. ValType(cCodPro) == "C" .AND. ValType(cModPag) == "C" //Esse valtype é por causa de quando ele cair na regra do MV_PLCAAUX == '3'
	//Recupera conteudo da static definida no plsa498
	__oRETUSNV := PRetoRetUsNv()
	//Alimenta chave para verificar se a composicao do evento ja foi calculada anteriormente
	cChavePar	:= AllTrim(Str(nQtd))       
	cChavePar	+= AllTrim(Str(nRef))
	PlArrToS(aRetExp,@cChavePar)
	//nao considero a data, tem um tratamento abaixo para ver se mesmo mudando a data o valor ainda eh o mesmo
	//cChavePar	+= DtoS(dDatAnalise)
	cChavePar	+= cCodRDA    
	cChavePar	+= cCodInt    
	cChavePar	+= cCodEmp    
	cChavePar	+= cCodTab    
	cChavePar	+= cCodLoc    
	cChavePar	+= cCodPad    
	cChavePar	+= cCodPro
	cChavePar	+= cMes       
	cChavePar	+= cAno       
	cChavePar	+= cEspec     
	cChavePar	+= cSubEsp    
	cChavePar	+= cModPag
	PlArrToS(aCompo,@cChavePar)    
	cChavePar	+= cTipPre    
	cChavePar	+= cCdProduto 
	cChavePar	+= cVrProduto 
	cChavePar	+= cTipoUsr   
	cChavePar	+= cConEmp    
	cChavePar	+= cVerCon    
	cChavePar	+= cSubCon    
	cChavePar	+= cVerSub    
	cChavePar	+= cOpeOri    
	cChavePar	+= cOpeUsr    
	cChavePar	+=  Iif(lInterc,'1','0')
	cChavePar	+= AllTrim(Str(nFatMul))    
	cChavePar	+= cConsFt
	//cChavePar	+= aNiveis    
	//cChavePar	+= nNiveis    
	//cChavePar	+= nUSEspec   
	//cChavePar	+= cAlEspec   
	//cChavePar	+= cCodRDAReal
	PlArrToS(aRdas,@cChavePar)
	cChavePar	+= cCodUnd    
	cChavePar	+= Iif(lReembolso,'1','0') 
	cChavePar	+= cConsBd    
	cChavePar	+= cPorteMed  
	cChavePar	+= cPadInt    
	cChavePar	+= cUFAte
	cChavePar	+= cMunAte
	
	//Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no Get
	cChavePar := MD5( cChavePar, 2 ) 
	
	//Busca no HashMap de composicoes ja carregadas
	lGet := __oRETUSNV:Get(cChavePar,aRETUSNV)
	
	//Se lGet for .T. significa que já encontrou valor anteriormente, agora preciso ver se com a data a atual a vigencia eh a mesma
	If lGet 
		iF Len(aRETUSNV) >= 6 .And. Len(aRETUSNV[6]) > 0
			/*
			aRETUSNV[6] - Retorna a vigencia utilziada anteriormente, sendo
			aRETUSNV[6][1]- Alias da tabela
			aRETUSNV[6][2]- Vigencia Inicial
			aRETUSNV[6][3]- Vigencia Final  
			*/
			If ! ( ( Empty(aRETUSNV[6][2]) .Or.  aRETUSNV[6][2] <= dDatAnalise) .And.;  //dataDe
				   ( Empty(aRETUSNV[6][3]) .Or.  aRETUSNV[6][3] >= dDatAnalise) )		  //dataAte
				 //Se a data da analise nao estiver dentro da vigencia encontrada enteriormente, preciso calcular de novo
				 lGet:= .F.	  
				 aRETUSNV := {}
			EndIf
		Else
			lGet:= .F.
			aRETUSNV := {}
		EndIf 
	
	EndIf
Endif

If !lGet

	If ExistBlock("PLSFIATE")
	   cFinAte := ExecBlock("PLSFIATE",.F.,.F.,{cFinAte})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Melhoria: calcular fator de banda utilizando o mesmo alias do Porte ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUCONiv
		lPorteMed := .T.
	EndIf
	// Tratamento diferenciado para a unidade COP quando for valorizado pela tabela de preço.
	// A valorização desta unidade da AMB deve considerar as referencias da UCO.
	lUndCop := (Alltrim(cCodUnd)=="COP") 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e intercambio atraves de rotina generica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetInt    := PLSINTERC(If(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
	lInterc    := aRetInt[1]
	cOpeInt    := aRetInt[2]
	cTipPre    := aRetInt[3]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ [GRUPO DE OPERADORA]                                                 ³
	//³ BGI - Grupo de Operadora X Itens                                     ³
	//³ BGH - Grupo de Operadora                                             ³
	//³                                                                      ³
	//³ [OPERADORA DE SAUDE]                                                 ³
	//³ BMC - Operadora X Tipo de Prestador X Procedimento X U.S             ³
	//³ BMB - Operadora X Tipo de Prestador X U.S                            ³
	//³ BFM - Operadora X Valores mensais de U.s                             ³
	//³                                                                      ³
	//³ [SUBCONTRATO]                                                        ³
	//³ BS9 - Subcontrato X Produto X Tipo de Prestador X Proc. X Und X U.S  ³
	//³ BMG - Subcontrato X Produto X Tipo de Prestador X Procedimento X U.S ³
	//³ BMF - Subcontrato X Produto X Tipo de Prestador X U.S                ³
	//| BMH - Subcontrato X Param. Pag. Prestador                            |
	//³ BMI - Subcontrato X Param. Pag. Prestador X Procedimento             |
	//| BMM - Subcontrato X Param. Pag. Especialidade                        |
	//| BML - Subcontrato X Param. Pag. Especialidade X Procedimento         |
	//|                                                                      ³
	//³ [PRODUTO]                                                            ³
	//³ BME - Produto X Tipo de Prestador X Procedimento X U.S               ³
	//³ BMD - Produto X Tipo de Prestador X U.S                              ³
	//³ BS0 - Produto X X Und X U.S                                          ³
	//³                                                                      ³
	//³ [REDE DE ATENDIMENTO]                                                ³
	//³ BE9 - RDA X Local Atend X Especialidade X Planos X Procedimentos...  ³
	//³ BBI - RDA X Local Atend X Especialidade X Planos...                  ³
	//³ BC0 - RDA X Local Atend X Especialidade X Procedimentos              ³
	//³ BCK - RDA X Local Atend X U.S por Unidade                            ³
	//³ BC6 - RDA X Tab Precos (Itens)                                       ³
	//³ BC5 - RDA X Tab Precos (Cabecalho)                                   ³
	//³ BAX - RDA X Local Atend X Especialidade                              ³
	//³ BB8 - RDA X Local Atend                                              ³
	//³                                                                      ³
	//³ [ESPECIALIDADE]                                                      ³
	//³ BBM - Especialidade X Procedimentos                                  ³
	//³ BAQ - Especialidade                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	/* 
	
	===> Niveis que permitem parametrização da tabela de valorização.
	
	BS0 - Produto X Und X U.S                        		
	BBI - RDA X Local Atend X Especialidade X Planos...		
	BMB - Operadora X Tipo de Prestador X U.S				
	
	B24 - RDA X Tab Preços Generica							
	B29 - Tabela de preço
	
	B12 - Estados X Municipios (Estado)		
	B13 - Estados X Municipios (Minicipio)	
	B30 - RDA X Planos						
	B85 - Associacao X Classe X Tabela de Preco
	*/
	
	If   ! lCobCoPart //Pagamento
	     If cTipPre <> GetNewPar("MV_PLSTPIN","OPE")
	        aOrdensNiv := { "BGI,BGH","BMI","BMH","BE9","BBI","BC0","BCK","BC6","BC5","BS9","BAX","BB8","BMG",;
	        				 	 "BMF","BMM","BML","BBM","BAQ","BME","BMD","BS0","BMC","BMB","BHF","B24","B30","B13","B12","B85","B29","BFM"}
	     Else
	        aOrdensNiv := { "BC0","BGI,BGH","BMI","BMH","BE9","BBI","BCK","BC6","BC5","BS9","BAX","BB8","BMG",;
	        				 	 "BMF","BMM","BML","BBM","BAQ","BME","BMD","BS0","BMC","BMB","BHF","B24","B30","B13","B12","B85","B29","BFM"}
	     Endif   				 
	     //Grupo de Operadora
	     //Rede de Atendimento
	     //SubContrato
	     //Especialidade Medica
	     //Produto
	     //Operadora
	Else              //Recebimento
	     aOrdensNiv := { "BGI,BGH","BE9","BBI","BC6","BC5","BS9","BS0","BHF","B30","BFM"}
	     //Grupo de Operadora
	     //SubContrato
	     //Rede de Atendimento
	     //Especialidade Medica
	     //Produto
	     //Operadora
	Endif
	
	If ExistBlock("PLSONVPC")
		aOrdensNiv := ExecBlock("PLSONVPC",.F.,.F.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"1"})
		
		// Garante que o BFM sempre vai estar presente no array.
		If !lZeraTudo
			If ValType(aOrdensNiv) == "A"
				If (nPosNiv := Ascan(aOrdensNiv, "BFM")) == 0
					Aadd(aOrdensNiv, "BFM")
				Endif
			
			Else
				aOrdensNiv := {"BFM"}
			
			Endif
		Endif
	EndIf
	
	
	If Ascan(aOrdensNiv, "BE9") > 0
		lBE9_VIGDE  := BE9->(FieldPos("BE9_VIGDE")) > 0 
		lBE9_VIGATE := BE9->(FieldPos("BE9_VIGATE")) > 0
		lBE9_VALREA := BE9->(FieldPos("BE9_VALREA")) > 0
		lBE9_BANDA  := BE9->(FieldPos("BE9_BANDA")) > 0
		lBE9_PERACR := BE9->(FieldPos("BE9_PERACR")) > 0
		lBE9_USRECT := BE9->(FieldPos("BE9_USRECT")) > 0
		lBE9_VLRECT := BE9->(FieldPos("BE9_VLRECT")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BBI") > 0
		lBBI_ATIVO	:= BBI->(FieldPos("BBI_ATIVO")) > 0
		lBBI_TABPRE := BBI->(FieldPos("BBI_TABPRE")) > 0
		lBBI_TABREC := BBI->(FieldPos("BBI_TABREC")) > 0
		lBBI_BANDA	:= BBI->(FieldPos("BBI_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BC0") > 0
		lBC0_BANDA  := BC0->(FieldPos("BC0_BANDA")) > 0
		lBC0_PERACR := BC0->(FieldPos("BC0_PERACR")) == 0
		lBC0_VIGDE  := BC0->(FieldPos("BC0_VIGDE")) > 0 
		lBC0_VIGATE := BC0->(FieldPos("BC0_VIGATE")) > 0
		lBC0_DATBLO := BC0->(FieldPos("BC0_DATBLO")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BCK") > 0
		lBCK_VIGINI := BCK->(FieldPos("BCK_VIGINI")) == 0
		lBCK_DESCON := BCK->(FieldPos("BCK_DESCON")) == 0
	EndIf
	
	If Ascan(aOrdensNiv, "BAX") > 0
		lBAX_BANDA := BAX->(FieldPos("BAX_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BBM") > 0
		lBBM_VALREA := BBM->(FieldPos("BBM_VALREA")) > 0
		lBBM_PERDES := BBM->(FieldPos("BBM_PERDES")) > 0
		lBBM_PERACR := BBM->(FieldPos("BBM_PERACR")) > 0
		lBBM_BANDA  := BBM->(FieldPos("BBM_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BAQ") > 0
		lBAQ_BANDA := BAQ->(FieldPos("BAQ_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMG") > 0
		lBMG_BANDA := BMG->(FieldPos("BMG_BANDA")) > 0
		lBMG_VLRPGA := BMG->(FieldPos("BMG_VLRPGA")) == 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMF") > 0
		lBMF_BANDA := BMF->(FieldPos("BMF_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMI") > 0
		lBMI_BANDA := BMI->(FieldPos("BMI_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMH") > 0
		lBMH_BANDA := BMH->(FieldPos("BMH_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMM") > 0
		lBMM_BANDA := BMM->(FieldPos("BMM_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BML") > 0
		lBML_BANDA := BML->(FieldPos("BML_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BS9") > 0
		lBS9_TABPRE := BS9->( FieldPos("BS9_TABPRE") ) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BME") > 0
		lBME_VLRPGA := BME->(FieldPos("BME_VLRPGA")) > 0
		lBME_BANDA  := BME->(FieldPos("BME_BANDA")) > 0
		lBME_VIGDE  := BME->(FieldPos("BME_VIGDE")) > 0
		lBME_VIGATE := BME->(FieldPos("BME_VIGATE")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMD") > 0
		lBMD_VIGDE  := BMD->(FieldPos("BMD_VIGDE")) > 0
		lBMD_VIGATE := BMD->(FieldPos("BMD_VIGATE")) > 0
		lBMD_BANDA  := BMD->(FieldPos("BMD_BANDA")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BS0") > 0
		lBS0_CODPSA := BS0->(FieldPos("BS0_CODPSA")) > 0
		lBS0_CODPAD := BS0->(FieldPos("BS0_CODPAD")) > 0
		lBS0_NIVEL  := BS0->(FieldPos("BS0_NIVEL")) > 0
		lBS0_VIGDE  := BS0->(FieldPos("BS0_VIGDE")) > 0
		lBS0_VIGATE := BS0->(FieldPos("BS0_VIGATE")) > 0
		lBS0_TABPRE := BS0->(FieldPos("BS0_TABPRE")) > 0
		lBS0_TABREC := BS0->(FieldPos("BS0_TABREC")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "BMB") > 0
		lBMB_TABPRE := BMB->(FieldPos("BMB_TABPRE")) > 0
		lBMB_VLUSCO := BMB->(FieldPos("BMB_VLUSCO")) == 0
		lBMB_BANDA  := BMB->(FieldPos("BMB_BANDA")) > 0
		lBMB_VLUACO := BMB->(FieldPos("BMB_VLUACO")) == 0
	Endif
	
	If Ascan(aOrdensNiv, "BMC") > 0
		lBMC_VIGDE  := BMC->(FieldPos("BMC_VIGDE")) > 0
		lBMC_VIGATE := BMC->(FieldPos("BMC_VIGATE")) > 0
		lBMC_VLUSRE := BMC->(FieldPos("BMC_VLUSRE")) > 0
		lBMC_VLRPGA := BMC->(FieldPos("BMC_VLRPGA")) > 0
		lBMC_BANDA  := BMC->(FieldPos("BMC_BANDA")) > 0
		lBMC_TABPRE := BMC->(FieldPos("BMC_TABPRE")) > 0
		lBMC_VLRPAG := BMC->(FieldPos("BMC_VLRPAG")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "B30") > 0
		lB30_TABPRE := PLSALIASEX("B30") .and. B30->(FieldPos("B30_TABPRE")) > 0
		lB30_TABREC := PLSALIASEX("B30") .and. B30->(FieldPos("B30_TABREC")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "B12") > 0
		lB12_TABPRE := PLSALIASEX("B12") .and. B12->(FieldPos("B12_TABPRE")) > 0
	EndIf
	
	If Ascan(aOrdensNiv, "B13") > 0
		lB13_TABPRE := PLSALIASEX("B13") .and. B13->(FieldPos("B13_TABPRE")) > 0
	EndIf
	
	
	If ExistBlock("PLRDAPGT")
		cCodRda := ExecBlock("PLRDAPGT",.F.,.F.,{cCodInt,cCodRDAReal,cCodLoc,cEspec,cCodRDA,cSubEsp,cCodTab,cCodPad,lReembolso})
	EndIf
		   
	For nForNiv := 1 To Len(aOrdensNiv)
		
		If     aOrdensNiv[nForNiv] $ "BGI,BGH"
			//a regra de permitir um subcontrato ler dados de cobranca tb tem que ser valida p pagamento (bops tubarao)
			If lInterc .Or. cREGGOP == "1"
				If !lOK
					aRetFun := PLSGRUOPE(IIF(lCobCoPart,"1","2"),cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),NIL,NIL,cFinate)
					
					If aRetFun[7]
						If aRetFun[5] > 0 .Or. aRetFun[3] > 0
							nVlr    := aRetFun[5]
							nVlrRea := aRetFun[3]
							cAlias  := aRetFun[6]
							lOK     := .T.
						Endif
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BE9"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				SIX->(DbSetOrder(1))
				If ! SIX->(MsSeek("BE92"))
					BE9->(DbSetOrder(1))
					BE9->(MsSeek(xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodPro))
				Else
					If  BE9->(FieldPos("BE9_VIGDE")) > 0 .and. BE9->(FieldPos("BE9_VIGATE")) > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Coloca o arquivo em Eof()								  |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						BE9->(DbGoBottom())
						BE9->(dbSkip())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ ATENCAO !! QUALQUER CRIACAO DE CAMPO NOVO OU NOVA IMPLE-|
						//| MENTACAO NESTA TABELA DEVE SER FEITO DAQUI PARA BAIXO   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						While ! lFoundBE9 .And. nForBE9 <= nNiveis
							cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBE9+" WHERE "
							cSQL += "BE9_FILIAL = '"+xFilial("BE9")+"' AND "
							cSQL += "BE9_CODIGO = '"+cCodRDA+"' AND "
							cSQL += "BE9_CODINT = '"+cCodInt+"' AND "
							cSQL += "BE9_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
							cSQL += "BE9_CODESP = '"+cEspec+"' AND "
							cSQL += "BE9_CODPLA = '"+cCdProduto+"' AND "
							cSQL += "BE9_CODPAD = '"+cCodPad+"' AND "
							
							If nForBE9 == 1
								cSQL += "BE9_CODPRO = '"+AllTrim(cCodPro)+"' AND "
							Else
								cSQL += "BE9_CDNV0"+StrZero(nForBE9-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])+"' AND "
								cSQL += "BE9_NIVEL = '"+aNiveis[2,(nForBE9-1),3]+"' AND "
							Endif
							
							cSQL += "( '"+dtos(dDatAnalise)+"' >= BE9_VIGDE  OR BE9_VIGDE = '' ) AND "
							cSQL += "( '"+dtos(dDatAnalise)+"' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
							
							cSQL +=  cNameBE9+".D_E_L_E_T_ = ''"
							
							PLSQuery(cSQL,"PLSAUTPDIR")
							
							If ! PLSAUTPDIR->(Eof())
								BE9->(DbGoTo(PLSAUTPDIR->(REC)))
								lFoundBE9 := .T.
							Else
								If ExistBlock("PLSBE9SK")
									If ExecBlock("PLSBE9SK",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCdProduto,cCodPad,cCodAux,nForBE9})
										Exit
									Endif
								Endif
							Endif
							PLSAUTPDIR->(DbCloseArea())
							nForBE9 ++
						Enddo
					Else
						For nForBE9 := 1 To nNiveis
							If nForBE9 == 1
								cCodAux := cCodPro
								cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodPro
							Else
								cCodAux := Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])
								cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBE9-1),3]
								cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodAux
							Endif
							
							BE9->(DbSetOrder(nForBE9))
							BE9->(MsSeek(cChave))
							
							If BE9->(Found())
								Exit
							Else
								If ExistBlock("PLSBE9SK")
									If ExecBlock("PLSBE9SK",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCdProduto,cCodPad,cCodAux,nForBE9})
										Exit
									Endif
								Endif
							Endif
						Next
					Endif
				Endif
				
				If ! lCobCoPart
					If (BE9->(Found()) .or. lFoundBE9) .And. BE9->BE9_ATIVO <> "0" .And. ;
						( BE9->BE9_VALCH > 0 .Or. ( BE9->(FieldPos("BE9_VALREA")) > 0 .And. BE9->BE9_VALREA > 0 ) .Or. BE9->BE9_PERDES > 0 )
						
						If BE9->(FieldPos("BE9_BANDA")) > 0
							nBanda := BE9->BE9_BANDA
							nBandaRec := 0
						Endif
						
						nVlr    := BE9->BE9_VALCH
						nVlrRea := BE9->BE9_VALREA
						If (nVlr > 0 .Or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
							cAlias  := "BE9"
							lOK     := .T.
						Endif
						
						If nDesconto == 0 .And. BE9->BE9_PERDES > 0
							nDesconto := BE9->BE9_PERDES
						Endif
						If BE9->(FieldPos("BE9_PERACR")) > 0
							If nAcrescimo == 0 .And. BE9->BE9_PERACR > 0
								nAcrescimo := BE9->BE9_PERACR
							Endif
						Endif
					Endif
				Else
					If (BE9->(Found()) .or. lFoundBE9) .And. BE9->BE9_ATIVO <> "0" .And. lBE9_USRECT .And. lBE9_VLRECT .And. ;
						(BE9->BE9_USRECT > 0 .Or. BE9->BE9_VLRECT > 0 .Or. BE9->BE9_PERDES > 0)
						
						If lBE9_BANDA
							nBanda := BE9->BE9_BANDA
							nBandaRec := 0
						Endif
						
						nVlr    := BE9->BE9_USRECT
						nVlrRea := BE9->BE9_VLRECT
						If (nVlr > 0 .Or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
							cAlias  := "BE9"
							lOK     := .T.
						Endif
						
						If nDesconto == 0 .And. BE9->BE9_PERDES > 0
							nDesconto := BE9->BE9_PERDES
						Endif
						If lBE9_PERACR
							If nAcrescimo == 0 .And. BE9->BE9_PERACR > 0
								nAcrescimo := BE9->BE9_PERACR
							Endif
						Endif
					Endif
				Endif
				
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BBI"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
	
				BBI->(DbSetOrder(1))
				If lBBI_ATIVO .And. BBI->(MsSeek(xFilial("BBI")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto))
					
					While !BBI->( Eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO ==;
												cCodRDA+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto
	
						// Verifica se a parametrização esta ativa e se esta vigente.
						If BBI->BBI_ATIVO <> "0" .AND. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If lBBI_TABPRE .and. lBBI_TABREC
								cTabVlr := Iif(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
							Endif
									
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BBI',cEspec,cCodUnd)
								
								If __XaRetTabPre[1]
									// Valor da US.
									If lUndCop    
										// Usa o valor da tabela de UCO quando a unidade for COP.S
										If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
											nVlr := __XaRetTabPre[2][14][3]
										Endif								
									Else
										If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nVlr := __XaRetTabPre[2][8][3]
										Endif
									Endif
							
									// Valor da banda da US.
									If __XaRetTabPre[2][10] > 0
										nBanda := __XaRetTabPre[2][iif(lUCONiv,16,10)]
										nBandaRec := 0
									Endif
									
									// Altera o valor da referencia do procedimento.
									If !lPorteAnestesico
										If lUndCop
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][15] > 0
												nRef := __XaRetTabPre[2][15]
											Endif									
										Else
											If __XaRetTabPre[2][9] > 0
												nRef := __XaRetTabPre[2][9]
											Endif
										Endif
									Else
										If __XaRetTabPre[2][18] > 0
											nRef := __XaRetTabPre[2][18]
										Endif
									Endif
								Endif
							Else
								If nVlr == 0 .and. BBI->BBI_VALCH > 0
									If !lCobCoPart
										nVlr := BBI->BBI_VALCH
									Else
										nVlr := BBI->BBI_USRECT
									Endif
								Endif
						
								If lBBI_BANDA .and. nBanda == 0
									nBanda := BBI->BBI_BANDA
									nBandaRec := 0
								Endif   
							Endif
						Endif                      
						
						If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
							lOK    := .T.
							cAlias := "BBI"
							    
							// Encontrou, finaliza!
							Exit
						Endif
						
						BBI->( dbSkip() )
					Enddo
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BC0"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ BC0 - RDA X Local Atend X Especialidade X Procedimentos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! lReembolso
				If ! lOK
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de Entrada para alterar o codigo da especialidade no nivel BC0³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("PLESPBC0")
					   cEspec := ExecBlock("PLESPBC0",.F.,.F.,{cCodPad,cCodPro,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,;
																	  dDatPro,lCobCoPart,lReembolso,cTipPre})
					EndIf			
					While ! lOk .And. nFor <= nNiveis
						
						If lBC0_BANDA
							If lBC0_PERACR
									cSQL := "SELECT BC0_BANDA,BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE,BC0_VIGATE FROM "+cNameBC0+" WHERE "
							Else
								cSQL := "SELECT BC0_BANDA,BC0_PERACR, BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE,BC0_VIGATE FROM "+cNameBC0+" WHERE "
							Endif
						Else
							If lBC0_PERACR
								cSQL := "SELECT BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE,BC0_VIGATE FROM "+cNameBC0+" WHERE "
							Else
								cSQL := "SELECT BC0_PERACR, BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE,BC0_VIGATE FROM "+cNameBC0+" WHERE "
							Endif
						Endif
						
						cSQL += "BC0_FILIAL = '"+xFilial("BC0")+"' AND "
						cSQL += "BC0_CODIGO = '"+cCodRDA+"' AND "
						cSQL += "BC0_CODINT = '"+cCodInt+"' AND "
						cSQL += "BC0_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
						cSQL += "BC0_CODESP = '"+cEspec+"' AND "
						cSubEsp := IIF(!Empty(cSubEsp), cSubEsp, "")
						cSQL += "BC0_CODSUB = '"+cSubEsp+"' AND "    
						cSQL += "BC0_CODPAD = '"+cCodPad+"' AND "
						
						If nFor == 1
							cSQL += "BC0_CODOPC = '"+AllTrim(cCodPro)+"' AND "
						Else
							cSQL += "BC0_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
							cSQL += "BC0_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Tratamento do novo campo vigencia criado, no futuro o else fieldpos  |
						//| tem q ser apagado.													 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if lBC0_VIGDE .and. lBC0_VIGATEl
							cSQL += "( '"+dtos(dDatAnalise)+"' >= BC0_VIGDE  OR BC0_VIGDE = '' ) AND "
							cSQL += "( '"+dtos(dDatAnalise)+"' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
						Endif
						
	                       If lBC0_DATBLO
		                       cSQL += "(BC0_DATBLO = ''  OR BC0_DATBLO > '"+dtos(dDatAnalise)+"' ) AND "
			               Endif
						cSQL +=  cNameBC0+".D_E_L_E_T_ = ''"
						
						If ExistBlock("PLBC0SQL")
							cSQL := ExecBlock("PLBC0SQL",.F.,.F.,{cSQL,cCodRda,cCodInt,Subs(cCodLoc,1,3),cEspec,cSubEsp,cCodPro,cCodPad})
						Endif
						
						PLSQuery(cSQL,"PLSAUTPDIR")
						
						If ! PLSAUTPDIR->(Eof())
							
							If PLSAUTPDIR->BC0_FORMUL == "1"
								
								If PLSAUTPDIR->(FieldPos("BC0_BANDA")) > 0
									nBanda := PLSAUTPDIR->BC0_BANDA
									nBandaRec := 0
								Endif
								
								nVlr      := PLSAUTPDIR->BC0_VALCH
								nVlrRea   := PLSAUTPDIR->BC0_VALREA
								
								If nDesconto == 0 //porque pode ter desconto num nivel anterior
									nDesconto := PLSAUTPDIR->BC0_PERDES
								Endif
								
								If !lBC0_PERACR .And. nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
									nAcrescimo := PLSAUTPDIR->BC0_PERACR
								Endif
								
								If (nVlrRea>0 .or. nVlr>0) .or. (lPorteMed .and. nBanda>0)
									cAlias    := "BC0"
									lOk       := .T.
									If lBC0_VIGATE
										aVigAtu	  := {cAlias,PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE}
									Else
										aVigAtu	  := {cAlias,ctod(""), ctod("")}
									Endif	
								Endif
								
							ElseIf PLSAUTPDIR->BC0_FORMUL == "2"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Verifico a consistencia da expressao                 ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								aCop := PLSParAna(PLSAUTPDIR->BC0_EXPRES)
								lOk  := .T.
								aVigAtu	  := {"BC0",PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE}
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Se nao tiver nenhum problema com a expressao, calculo o valor da US  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If Empty(aCop[1])
									
									If PLSAUTPDIR->(FieldPos("BC0_BANDA")) > 0
										nBanda := PLSAUTPDIR->BC0_BANDA
										nBandaRec := 0
									Endif
									
									nVlr      := &(PLSAUTPDIR->BC0_EXPRES)
									cAlias    := "XXX"
									If nDesconto == 0 //porque pode ter desconto num nivel anterior
										nDesconto := PLSAUTPDIR->BC0_PERDES
									Endif
									
									If !lBC0_PERACR .And. nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
										nAcrescimo := PLSAUTPDIR->BC0_PERACR
									Endif
									
									If ValType(nVlr) <> "N"
										nVlr := 0
										lOK  := .F.
									Endif
								Else
									lOK     := .F.
									lRet    := .F.
									PLSPOSGLO(PLSINTPAD(),__aCdCri037[1],__aCdCri037[2])
									cMsg    := PLSBCTDESC()
									cCodCri := __aCdCri029[1]
								Endif
							Endif
						Endif
						PLSAUTPDIR->(DbCloseArea())
						nFor ++
					Enddo
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BCK"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If ! lOk
					BCK->(DbSetOrder(1))
					If BCK->(MsSeek(xFilial("BCK")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodUnd))
						While ! BCK->(Eof()) .And. BCK->(BCK_FILIAL+BCK_CODIGO+BCK_CODINT+BCK_CODLOC+ALLTRIM(BCK_CODUNI)) == ;
							xFilial("BCK")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodUnd
							If lBCK_VIGINI .Or. ;
								( ( dtos(dDatAnalise) >= dtos(BCK->BCK_VIGINI) ) .And. ( Empty(BCK->BCK_VIGFIN) .Or. dtos(dDatAnalise) <= dtos(BCK->BCK_VIGFIN)  ) )
								If lBCK_DESCON
									nVlr      := BCK->BCK_US
									cAlias    := "BCK"
									lOk       := .T.
								Else
									If     BCK->BCK_US > 0
										nVlr      := BCK->BCK_US
										cAlias    := "BCK"
										lOk       := .T.
										
										If BCK->BCK_DESCON > 0 .And. nDesconto == 0
											nDesconto := BCK->BCK_DESCON
										Endif
									ElseIf BCK->BCK_DESCON > 0 .And. nDesconto == 0
										nDesconto := BCK->BCK_DESCON
									Endif
								Endif
							Endif
							
							BCK->(DbSkip())
						Enddo
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] == "BC6"
				
			If ( !lInterc .Or. lChkNvLoc )
			
				BB8->(DBSetOrder(1))
				If !lOk .and. SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .and. !empty(BB8->BB8_TABPRE)
					cTabPre 	:= BB8->BB8_TABPRE
					aRetTabPre	:= PLSTABPRE(cCodInt,cCodRda,cTabPre,cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,"",cCodTab,lReembolso,.f.)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ RDA X Tabela de Precos ...                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf ! lOK
					aRetTabPre := PLSTABPRE(cCodInt,cCodRda,"",cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,"",cCodTab,lReembolso,.f.)
				Endif
				
				If Len(aRetTabPre) > 0
					If aRetTabPre[1]
						//Pre-Pagamento
						If AllTrim(cModPag) == "1"
							//pagamento 
							If ! lCobCoPart
								nVlr     	:= aRetTabPre[2,5]
								nVlrRea   := aRetTabPre[2,6]
								nBanda	  	:= aRetTabPre[2,10]
								nBandaRec 	:= aRetTabPre[2,9]
							Else
								nVlr     	:= aRetTabPre[2,7]
								nVlrRea   := aRetTabPre[2,8]
								nBanda		:= aRetTabPre[2,9]
								nBandaRec 	:= aRetTabPre[2,9]
							Endif
						Else
							If ! lCobCoPart
								nVlr     	:= aRetTabPre[2,1]
								nVlrRea  	:= aRetTabPre[2,2]
								nBanda		:= aRetTabPre[2,10]
								nBandaRec	:= aRetTabPre[2,9]
							Else
								nVlr     	:= aRetTabPre[2,3]
								nVlrRea   	:= aRetTabPre[2,4]
								nBanda		:= aRetTabPre[2,9]
								nBandaRec	:= aRetTabPre[2,9]
							Endif
						Endif
						                  
						// Houve alteracao na referencia do procedimento. Atualiza a referencia.
						If Len(aRetTabPre[2]) >= 13
							If aRetTabPre[2][13] > 0
								nRef := aRetTabPre[2][13]
							Endif
						Endif
						
						If (nVlr > 0 .or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
							cAlias	:= aRetTabPre[3]
							lOk		:= .T.
				            If Len(aRetTabPre)>= 4 
				            	aVigAtu	  := {cAlias,aRetTabPre[4][2] ,aRetTabPre[4][3]}
				            EndIf
						Endif
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] == "BC5"
		
			If ( !lInterc .Or. lChkNvLoc )
				
				// Redefine as variaveis de controle
				cTabPre := ""
				lTabEsp := .F.
				
				// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
				BB8->(DBSetOrder(1))
				If  SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .And. ! Empty(BB8->BB8_TABPRE)
					cTabPre := BB8->BB8_TABPRE
					lTabEsp := .T.
				Endif
		
				// Verifica se existe tabela de preço especifica para esta RDA.
				BC5->(DbSetOrder(1))
				If BC5->( MsSeek(xFilial("BC5")+cCodInt+cCodRda+cTabPre) )
		
					// Processa as vigencias.
					While ! BC5->(Eof()) .And. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
		
						// Testa regra de tabela especifica.
						If ( lTabEsp .And. cTabPre == BC5->BC5_CODTAB ) .Or. ( ! lTabEsp )
							
							// Faz a analize da vigencia.
							If PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
		
								// Trata amarração com a nova tabela de preço/valorizacao.
								cTabVlr := ""
								If BC5->(FieldPos("BC5_TABPRE")) > 0 .and. BC5->(FieldPos("BC5_TABREC")) > 0
									cTabVlr := Iif(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
								Endif
								
								If !Empty(cTabVlr)
									__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BC5',cEspec,cCodUnd)
									
									If __XaRetTabPre[1]
										// Altera o valor da referencia do procedimento.
										// So considera o porte neste nivel se existir valor de US aqui tmb.
										
										If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											// Se obtar em usar a tabela de valorização, nao terá diferenciação de valor entre 
											// pre-pagamento e custo operaciona.
											// Desta forma, o unico valor retornado sera a referencia para pré-pagamento e para
											// custo operacional.
											
											//pagamento
											if !lCobCoPart
												nVlr	:= __XaRetTabPre[2][8][3]	// Us Pagar custo
												nVlrRea:= 0							// Valor Pagar Pre-Pag.
											else
												nVlr  	:= __XaRetTabPre[2][8][3]	// Us Receber Pre-Pag
												nVlrRea:= 0							// Valor Receber Pre-Pag.
											endif
											
											// Valor da banda da US.
											If __XaRetTabPre[2][10] > 0
											
												//pagamento
												If !lCobCoPart
													nBandaRec	:= 0
													nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
												Else
													nBandaRec	:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
													nBanda		:= 0
												Endif
											Endif
											
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][9] > 0
												nRef := __XaRetTabPre[2][9]
											Endif										
										Endif
									Endif
								else
									//pre-pagamento
									If AllTrim(cModPag) == "1"
										//pagamento
										If !lCobCoPart								
											nVlr	:= BC5->BC5_VPPP	// Us Pagar Pre-Pag
											nVlrRea:= 0				// Valor Pagar Pre-Pag.
										else
											nVlr	:= BC5->BC5_VRPP	// Us Receber Pre-Pag
											nVlrRea:= 0				// Valor Receber Pre-Pag.
										endIf
									else
										If !lCobCoPart								
											nVlr  	:= BC5->BC5_VPCO	// Us Pagar custo
											nVlrRea:= 0				// Valor Pagar custo
										else
											nVlr	:= BC5->BC5_VRCO	// Us Receber custo
											nVlrRea:= 0				// Valor Receber Pre-Pag.
										endIf									
									endIf
											
									nBandaRec 	:= Iif(BC5->(FieldPos("BC5_BANDAR")) > 0,BC5->BC5_BANDAR,0)
									nBanda  	:= Iif(BC5->(FieldPos("BC5_BANDAP")) > 0,BC5->BC5_BANDAP,0)
									nDesconto 	:= 0
									nAcrescimo	:= 0
								endIf
							endIf
						endIf
						
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						if nVlr+nVlrRea+nBandaRec+nBanda > 0
							cAlias := "BC5"
							lOk := .T.
							aVigAtu	  := {cAlias,BC5->BC5_DATINI, BC5->BC5_DATFIM}
							Exit
						endIf
					BC5->( dbSkip() )
					endDo
				endIf
			endIf
		ElseIf aOrdensNiv[nForNiv] $ "BAX"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				BAX->(DBSetOrder(1))
				cSubEsp := IIF(!Empty(cSubEsp), cSubEsp, "")
				If !lOk .And. BAX->(MsSeek(xFilial("BAX")+cCodRDA+cCodInt+cCodLoc+cEspec+cSubEsp))
					
					If lBAX_BANDA
						nBanda := BAX->BAX_BANDA
						nBandaRec := 0
					Endif
					
					If BAX->BAX_FORMUL == "1" .And. BAX->BAX_VALCH > 0
						nVlr  := BAX->BAX_VALCH
						lOK   := .T.
					ElseIf BAX->BAX_FORMUL == "2"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifico a consistencia da expressao                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCop := {}
						aCop := PLSParAna(BAX->BAX_EXPRES)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se nao tiver nenhum problema com a expressao, calculo o valor da US  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty(aCop[1])
							nVlr   := &(BAX->BAX_EXPRES)
							If ValType(nVlr) <> "N"
								nVlr := 0
								lOk  := .F.
							Endif
						Else
							lRet := .F.
							PLSPOSGLO(PLSINTPAD(),__aCdCri030[1],__aCdCri030[2])
							cMsg    := PLSBCTDESC()
							cCodCri := __aCdCri030[1]
						Endif
					Endif
					
					// Alimenta o alias caso encontre parametrizacao no BAX.
					If nVlr>0 .or. (lPorteMed .and. nBanda>0)
						cAlias := "BAX"
						lOk    := .T.
					Endif
					
				Endif                                                   
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BB8"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				BB8->(DBSetOrder(1))
				If !lOk .And. SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
					If     BB8->BB8_FORMUL == "1"
						nVlr   := BB8->BB8_VALCH
						
						If BB8->(FieldPos("BB8_BANDA")) > 0
							nBanda := BB8->BB8_BANDA
							nBandaRec := 0
						Endif
						
						If nVlr>0 .or. (lPorteMed .and. nBanda>0)
							cAlias := "BB8"
							lOk    := .T.
						Endif
						
					ElseiF BB8->BB8_FORMUL == "2"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifico a consistencia da expressao                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCop := {}
						aCop := PLSParAna(BB8->BB8_EXPRES)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se nao tiver nenhum problema com a expressao, calculo o valor da US  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Empty(aCop[1])
							nVlr   := &(BB8->BB8_EXPRES)
							If BB8->(FieldPos("BB8_BANDA")) > 0
								nBanda := BB8->BB8_BANDA
								nBandaRec := 0
							Endif
							If nVlr > 0 .or. (lPorteMed .and. nBanda>0)
								cAlias := "XXX"
								lOk    := .T.
							Endif
							If ValType(nVlr) <> "N"
								nVlr := 0
								lOK  := .F.
							Endif
						Else
							lRet := .F.
							PLSPOSGLO(PLSINTPAD(),__aCdCri031[1],__aCdCri031[2])
							cMsg    := PLSBCTDESC()
							cCodCri := __aCdCri031[1]
						Endif
						
						
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BBM"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				nFor := 1
				While ! lOk .And. nFor <= nNiveis
					
					If lBBM_VALREA .And. lBBM_PERDES .And. lBBM_PERACR
						cSQL := "SELECT BBM_NIVEL,BBM_VALCH,BBM_VALREA,BBM_PERDES,BBM_PERACR "
					Else
						cSQL := "SELECT BBM_NIVEL,BBM_VALCH "
					Endif
					
					If lBBM_BANDA
						cSQL += ", BBM_BANDA "
					Endif
					
					cSQL += "FROM "+cNameBBM+" WHERE "
					
					cSQL += "BBM_FILIAL = '"+xFilial("BBM")+"' AND "
					cSQL += "BBM_CODINT = '"+cCodInt+"' AND "
					cSQL += "BBM_CODESP = '"+cEspec+"' AND "
					cSQL += "BBM_CODPAD = '"+cCodPad+"' AND "
					If nFor == 1
						cSQL += "BBM_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BBM_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BBM_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
	
	                cSQL += "BBM_ATIVO = '1' AND "
	                cSQL += "(BBM_DATVAL = '' OR '" + DToS(dDatAnalise) + "' <= BBM_DATVAL) AND "
					
					cSQL +=  cNameBBM+".D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If lBBM_VALREA .And. lBBM_PERDES .And. lBBM_PERACR
						
						If ! PLSAUTPDIR->(Eof())
							If PLSAUTPDIR->BBM_VALCH > 0
								nVlr      := PLSAUTPDIR->BBM_VALCH
								If nDesconto == 0 //porque pode ter desconto num nivel anterior
									nDesconto := PLSAUTPDIR->BBM_PERDES
								Endif
								If nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
									nAcrescimo := PLSAUTPDIR->BBM_PERACR
								Endif
								
								cAlias    := "BBM"
								lOk       := .T.
								
								If lBBM_BANDA
									nBanda := PLSAUTPDIR->BBM_BANDA
									nBandaRec := 0
								Endif
								
							ElseIf PLSAUTPDIR->BBM_VALREA > 0
								nVlrRea   := PLSAUTPDIR->BBM_VALREA
								If nDesconto == 0 //porque pode ter desconto num nivel anterior
									nDesconto := PLSAUTPDIR->BBM_PERDES
								Endif
								If nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
									nAcrescimo := PLSAUTPDIR->BBM_PERACR
								Endif
								
								cAlias    := "BBM"
								lOk       := .T.
								
								If lBBM_BANDA
									nBanda := PLSAUTPDIR->BBM_BANDA
									nBandaRec := 0
								Endif
							ElseIf lBBM_BANDA .And. PLSAUTPDIR->BBM_BANDA > 0 
								nBanda := PLSAUTPDIR->BBM_BANDA
								nBandaRec := 0
									
								If nDesconto == 0 //porque pode ter desconto num nivel anterior
									nDesconto := PLSAUTPDIR->BBM_PERDES
								Endif
								If nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
									nAcrescimo := PLSAUTPDIR->BBM_PERACR
								Endif
								
								cAlias    := "BBM"
								lOk       := .T.
							Endif
						Endif
					Else
						If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BBM_VALCH > 0
							nVlr   := PLSAUTPDIR->BBM_VALCH
							cAlias := "BBM"
							lOK    := .T.
							
							If lBBM_BANDA
								nBanda := PLSAUTPDIR->BBM_BANDA
								nBandaRec := 0
							Endif
						ElseIf ! PLSAUTPDIR->(Eof()) .And. lBBM_BANDA .And. PLSAUTPDIR->BBM_BANDA > 0 
							cAlias := "BBM"
							lOK    := .T.	
						Endif
					Endif
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BAQ"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				BAQ->(DBSetOrder(1))
				If !lOk .And. BAQ->(MsSeek(xFilial("BAQ")+cCodInt+cEspec)) .And. (BAQ->BAQ_VALCH > 0 .Or. (lPorteMed .and. BAQ->BAQ_BANDA>0) )
					
					If lBAQ_BANDA
						nBanda :=  BAQ->BAQ_BANDA
						nBandaRec := 0
					EndIf
					
					nVlr   := BAQ->BAQ_VALCH
					cAlias := "BAQ"
					lOk    := .T.
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMG"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
					nFor := 1
					While ! lOk .And. nFor <= nNiveis
						
						
						If lBMG_BANDA
							If lBMG_VLRPGA
								cSQL := "SELECT BMG_BANDA,BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "
							Else
								cSQL := "SELECT BMG_BANDA,BMG_VLRPGA, BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "
							Endif
						Else
							If lBMG_VLRPGA
		                          cSQL := "SELECT BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "
							Else
		                          cSQL := "SELECT BMG_VLRPGA, BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "                       
							Endif
						Endif
						
						cSQL += "BMG_FILIAL = '"+xFilial("BMG")+"' AND "
						cSQL += "BMG_CODINT = '"+cCodInt+"' AND "
						cSQL += "BMG_CODEMP = '"+cCodEmp+"' AND "
						cSQL += "BMG_NUMCON = '"+cConEmp+"' AND "
						cSQL += "BMG_VERCON = '"+cVerCon+"' AND "
						cSQL += "BMG_SUBCON = '"+cSubCon+"' AND "
						cSQL += "BMG_VERSUB = '"+cVerSub+"' AND "
						cSQL += "BMG_TIPPRE = '"+cTipPre+"' AND "
						cSQL += "BMG_CODPAD = '"+cCodPad+"' AND "
						
						If nFor == 1
							cSQL += "BMG_CODPSA = '"+AllTrim(cCodPro)+"' AND "
						Else
							cSQL += "BMG_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
							cSQL += "BMG_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
						Endif
						
						cSQL +=  cNameBMG+".D_E_L_E_T_ = ''"
						//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
						cSQL +=  " ORDER BY BMG_DATDE DESC"
						
						PLSQuery(cSQL,"PLSAUTPDIR")
						
						If ! PLSAUTPDIR->(Eof())
							While !PLSAUTPDIR->(Eof())
								If     Empty(PLSAUTPDIR->BMG_DATDE) .And. PLSAUTPDIR->BMG_VALUS > 0
									nAux := PLSAUTPDIR->BMG_VALUS
								Else
									If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
										nAux := PLSAUTPDIR->BMG_VALUS
									Endif
								Endif
								
								
								If     Empty(PLSAUTPDIR->BMG_DATDE) .And. PLSAUTPDIR->BMG_VLRPAG > 0
									nVlrRea := PLSAUTPDIR->BMG_VLRPAG
								Else
									If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
										nVlrRea := PLSAUTPDIR->BMG_VLRPAG
									Endif
								Endif
								
								
								If lBMG_BANDA
									nBanda := PLSAUTPDIR->BMG_BANDA
									nBandaRec := 0
								Endif
								
								If     nAux > 0 .or. (lPorteMed .and. nBanda>0)
									nVlr      := nAux
									cAlias    := "BMG"
									lOk       := .T.
									aVigAtu	  := {cAlias,PLSAUTPDIR->BMG_DATDE, CtoD("")}
									exit
								ElseIf nVlrRea > 0 .or. (lPorteMed .and. nBanda>0)
									cAlias    := "BMG"
									lOk       := .T.
									aVigAtu	  := {cAlias,PLSAUTPDIR->BMG_DATDE, CtoD("")}
									exit
								Endif
								PLSAUTPDIR->(DbsKip())
							Enddo
							
						Endif
						
						PLSAUTPDIR->(DbCloseArea())
						nFor ++
					Enddo
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMF"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
					BMF->(DbSetOrder(1))
					If !lOK .And. BMF->(MsSeek(xFilial("BMF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cTipPre))
						
						aRegs := {}
						While !BMF->(Eof()) .and. !lOK .and. xFilial("BMF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cTipPre == BMF->(BMF_FILIAL+BMF_CODINT + BMF_CODEMP + BMF_NUMCON + BMF_VERCON + BMF_SUBCON + BMF_VERSUB + BMF_TIPPRE)
						    aadd(aRegs,{BMF->(Recno()),BMF->(BMF_DATDE)})
							BMF->(DbSkip())
						Enddo                                     
						//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
						aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
						
						For nR:=1 To Len(aRegs)	 
						
							BMF->(DbGoTo(aRegs[nR][1]))
							If  Empty(BMF->BMF_DATDE)
								nAux := BMF->BMF_VALUS
							Else
								If dtos(dDatAnalise) >= dtos(BMF->BMF_DATDE)
									nAux := BMF->BMF_VALUS
								Else
									nAux := BMF->BMF_VALUSA
								Endif
							Endif
							
							If lBMF_BANDA
								nBanda := BMF->BMF_BANDA
								nBandaRec := 0
							Endif
							
							If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
								nVlr      := nAux
								cAlias    := "BMF"
								lOk       := .T.
								aVigAtu	  := {cAlias,BMF->BMF_DATDE, CtoD("")}
								exit
							Endif
							
						NExt
					Endif
				Endif
			Endif
			
		ElseIf aOrdensNiv[nForNiv] $ "BMI"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
					BMI->(DbSetOrder(1))
					If !lOK .And. BMI->(MsSeek(xFilial("BMI")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA+cCodPad+cCodPro))
					                  
						aRegs := {}
						While !BMI->(Eof()) .and. !lOK .and. xFilial("BMI")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA+cCodPad+cCodPro ==  BMI->(BMI_FILIAL+BMI_CODINT+BMI_CODEMP+BMI_NUMCON+BMI_VERCON+BMI_SUBCON+BMI_VERSUB+BMI_CODRDA+BMI_CODPAD+BMI_CODPSA)
							aadd(aRegs,{BMI->(Recno()),BMI->(BMI_DATDE)})
							BMI->(DbSkip())
						Enddo
						//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
						aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
						
						For nR:=1 To Len(aRegs)	 
							BMI->(DbGoTo(aRegs[nR][1]))
							If  Empty(BMI->BMI_DATDE)
								nVlr := BMI->BMI_VALUS
							Else
								If dtos(dDatAnalise) >= dtos(BMI->BMI_DATDE)
									nVlr := BMI->BMI_VALUS
								Else
									nVlr := BMI->BMI_VALUSA
								Endif
							Endif
							
							If lBMI_BANDA
								nBanda := BMI->BMI_BANDA
								nBandaRec := 0
							Endif
							
							nVlrRea := BMI->BMI_VLRPAG
							
							If (nVlr > 0 .Or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
								cAlias    := "BMI"
								lOk       := .T.
								aVigAtu	  := {cAlias,BMI->BMI_DATDE, CtoD("")}
								exit
							Endif
						Next
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMH"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
				
					BMH->(DbSetOrder(1)) //BMH_FILIAL + BMH_CODINT + BMH_CODEMP + BMH_NUMCON + BMH_VERCON + BMH_SUBCON + BMH_VERSUB + BMH_CODRDA
					If !lOK .And. BMH->(MsSeek(xFilial("BMH")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA))
						
						aRegs := {}
						While !BMH->(Eof()) .and. !lOK .and. xFilial("BMH")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA == BMH->(BMH_FILIAL+BMH_CODINT+BMH_CODEMP+BMH_NUMCON+BMH_VERCON+BMH_SUBCON+BMH_VERSUB+BMH_CODRDA)
							 aadd(aRegs,{BMH->(Recno()),BMH->(BMH_DATDE)})                                          
							 BMH->(DbSkip())  
						Enddo               
						//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
						aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
						
						For nR:=1 To Len(aRegs)	 
							BMH->(DbGoto(aRegs[nR][1]))  
							
							If  Empty(BMH->BMH_DATDE)
								nAux := BMH->BMH_VALUS
							Else
								If dtos(dDatAnalise) >= dtos(BMH->BMH_DATDE)
									nAux := BMH->BMH_VALUS
								Else
									nAux := BMH->BMH_VALUSA
								Endif
							Endif
							
							If lBMH_BANDA
								nBanda := BMH->BMH_BANDA
								nBandaRec := 0
							Endif
							
							If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
								nVlr      := nAux
								cAlias    := "BMH"
								lOk       := .T.
								aVigAtu	  := {cAlias,BMH->BMH_DATDE, CtoD("")}
								exit
							Endif
							
						NExt
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMM"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
				
					BMM->(DbSetOrder(1)) //BMM_FILIAL+BMM_CODINT+BMM_CODEMP+BMM_NUMCON+BMM_VERCON+BMM_SUBCON+BMM_VERSUB+BMM_CODESP+BMM_CODPAD+BMM_CODPSA+BMM_NIVEL
					
					If !lOK .And. BMM->(MsSeek(xFilial("BMM")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec+cCodPad+cCodPro))
						
						aRegs := {}
						While !BMM->(Eof()) .and. !lOK .and. xFilial("BMM")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec+cCodPad+cCodPro == BMM->(BMM_FILIAL+BMM_CODINT+BMM_CODEMP+BMM_NUMCON+BMM_VERCON+BMM_SUBCON+BMM_VERSUB+BMM_CODESP+BMM_CODPAD+BMM_CODPSA)
						 	aadd(aRegs,{BMM->(Recno()),BMM->(BMM_DATDE)})                                          
							BMM->(DbSkip())
						Enddo	                                
						//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
						aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
						
						For nR:=1 To Len(aRegs)	 
							BMM->(DbGoto(aRegs[nR][1]))  
						
							
							If  Empty(BMM->BMM_DATDE)
								nAux := BMM->BMM_VALUS
							Else
								If dtos(dDatAnalise) >= dtos(BMM->BMM_DATDE)
									nAux := BMM->BMM_VALUS
								Else
									nAux := BMM->BMM_VALUSA
								Endif
							Endif
							
							
							If lBMM_BANDA
								nBanda := BMM->BMM_BANDA
								nBandaRec := 0
							Endif
							
							If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
								nVlr      := nAux
								cAlias    := "BMM"
								lOk       := .T.
								aVigAtu	  := {cAlias,BMM->BMM_DATDE, CtoD("")}
								Exit
							Endif
							
						Next
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BML"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
	
					BML->(DbSetOrder(1)) //BML_FILIAL + BML_CODINT + BML_CODEMP + BML_NUMCON + BML_VERCON + BML_SUBCON + BML_VERSUB + BML_CODESP
					If !lOK .And. BML->(MsSeek(xFilial("BML")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec))
	           			aRegs := {}
						While !BML->(Eof()) .and. !lOK .and.  xFilial("BML")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec == BML->(BML_FILIAL+BML_CODINT+BML_CODEMP+BML_NUMCON+BML_VERCON+BML_SUBCON+BML_VERSUB+BML_CODESP)
							aadd(aRegs,{BML->(Recno()),BML->(BML_DATDE)})                                          
							BML->(DbSkip())
						Enddo	
						//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
						aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
							
						For nR:=1 To Len(aRegs)	 
							BML->(DbGoTo(aRegs[nR][1]))
							If  Empty(BML->BML_DATDE)
								nAux := BML->BML_VALUS
							Else
								If dtos(dDatAnalise) >= dtos(BML->BML_DATDE)
									nAux := BML->BML_VALUS
								Else
									nAux := BML->BML_VALUSA
								Endif
							Endif
							
							
							If lBML_BANDA
								nBanda := BML->BML_BANDA
								nBandaRec := 0
							Endif
							
							If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
								nVlr      := nAux
								cAlias    := "BML"
								lOk       := .T.
								aVigAtu	  := {cAlias,BML->BML_DATDE, CtoD("")}
								exit
							Endif
						Next
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BS9"
	
			If ( PLSALIASEX("BS9") ) .And. ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
				
					cSql := "SELECT * FROM "+RetSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
					cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
					cSql += "AND BS9_CODUNI = '"+cCodUnd+"' "
					cSql += "AND D_E_L_E_T_ = ' '"
					PlsQuery(cSql, "TRBBS9")				
					
					While !TRBBS9->( Eof() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)				
							If lBS9_TABPRE .and. !lCobCoPart .and. !Empty(BS9->BS9_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre, BS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS9',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Valor da US.
									If lUndCop    
										// Usa o valor da tabela de UCO quando a unidade for COP.S
										If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
											nAux := __XaRetTabPre[2][14][3]
										Endif								
									Else
										If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nAux := __XaRetTabPre[2][8][3]
										Endif
									Endif
									
									// Valor da banda da US.
									If __XaRetTabPre[2][10] > 0
										nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
										nBandaRec := 0
									Endif
									
									// Altera o valor da referencia do procedimento.
									If !lPorteAnestesico
										If lUndCop
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][15] > 0
												nRef := __XaRetTabPre[2][15]
											Endif									
										Else
											If __XaRetTabPre[2][9] > 0
												nRef := __XaRetTabPre[2][9]
											Endif
										Endif
									Else
										If __XaRetTabPre[2][18] > 0
											nRef := __XaRetTabPre[2][18]
										Endif
									Endif
								Endif
							Else
								If ! lCobCoPart
									nAux := BS9->BS9_USPAG
								Else
									If nUSEspec == 0
										nAux := BS9->BS9_USREC
									Endif
								Endif
							Endif
						Endif
							
						If  nAux > 0  .or. (lPorteMed .and. nBanda>0) 
							nVlr      := nAux
							cAlias    := "BS9"
							lOk       := .T.    
							aVigAtu	  := {cAlias,TRBBS9->BS9_VIGDE, TRBBS9->BS9_VIGATE}
							// Encontrou, finaliza!
							Exit
						Endif						
						TRBBS9->( dbSkip() )
					Enddo
					TRBBS9->( dbCloseArea() )
				Endif
			Endif
	
		ElseIf aOrdensNiv[nForNiv] $ "BME"      
			If ( ! lInterc .Or. lChkNvLoc )
				nFor := 1
				While ! lOk .And. nFor <= nNiveis
					
					cSQL := "SELECT BME_NIVEL,BME_VALUS, BME_VALUSA, BME_DATDE, BME_VLRPAG "
					
					If lBME_VLRPGA
						cSQL += " , BME_VLRPGA "
					Endif
					
					If lBME_BANDA
						cSQL += " , BME_BANDA "
					Endif
					
					cSQL += " FROM "+cNameBME+" WHERE "
					
					cSQL += "BME_FILIAL = '"+xFilial("BME")+"' AND "
					cSQL += "BME_CODIGO = '"+cCodInt+cCdProduto+"' AND "
					cSQL += "BME_VERSAO = '"+cVrProduto+"' AND "
					cSQL += "BME_TIPPRE = '"+cTipPre+"' AND "
					
					If nFor == 1
						cSQL += "BME_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BME_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BME_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento do novo campo vigencia criado, no futuro o else fieldpos  |
					//| tem q ser apagado.													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if lBME_VIGDE .and. lBME_VIGATE
						cSQL += "( '"+dtos(dDatAnalise)+"' >= BME_VIGDE  OR BME_VIGDE = '' ) AND "
						cSQL += "( '"+dtos(dDatAnalise)+"' <= BME_VIGATE OR BME_VIGATE = '' ) AND "
					Endif
					
					cSQL +=  cNameBME+".D_E_L_E_T_ = ''"
					cSql += " ORDER BY BME_DATDE DESC"
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If ! PLSAUTPDIR->(Eof())
						
						If     Empty(PLSAUTPDIR->BME_DATDE)
							nAux := PLSAUTPDIR->BME_VALUS
							nVlrRea := PLSAUTPDIR->BME_VLRPAG
							
							If lBME_BANDA
								nBanda := PLSAUTPDIR->BME_BANDA
								nBandaRec := 0
							Endif
						Else
							If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BME_DATDE)
								nAux := PLSAUTPDIR->BME_VALUS
								nVlrRea := PLSAUTPDIR->BME_VLRPAG
							Else
								nAux :=PLSAUTPDIR->BME_VALUSA
								If lBME_VLRPGA
									nVlrRea := PLSAUTPDIR->BME_VLRPGA
								Endif
							Endif
							If lBME_BANDA
								nBanda := PLSAUTPDIR->BME_BANDA
								nBandaRec := 0
							Endif
						Endif
						
						If     nAux > 0 .or. (lPorteMed .and. nBanda>0)
							nVlr      := nAux
							cAlias    := "BME"
							lOk       := .T.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BME_DATDE, CtoD("")}
						ElseIf nVlrRea > 0  .or. (lPorteMed .and. nBanda>0)
							cAlias    := "BME"
							lOk       := .T.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BME_DATDE, CtoD("")}
						Endif
						
					Endif
					
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMD"
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				BMD->(DbSetOrder(1))
				If ! lOK .And. BMD->(MsSeek(xFilial("BMD")+cCodInt+cCdProduto+cVrProduto+cTipPre))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento do novo campo vigencia criado, no futuro o else desse if  |
					//| tem q ser apagado.													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If  lBMD_VIGDEl .and. lBMD_VIGATE
						While !BMD->(Eof()) .and. ;
							!lOk .and.;
							BMD->(BMD_CODIGO+BMD_VERSAO+BMD_TIPPRE) == cCodInt+cCdProduto+cVrProduto+cTipPre
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Vou pegar a data de vigencia q se encaixa no intervalo definido      |
							//| Se ele entrar eh porque achou o intrevalo, e acaba o loop			 |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If (empty(BMD->BMD_VIGDE)  .or. BMD->BMD_VIGDE  <= dDatAnalise) .and. ;
								(empty(BMD->BMD_VIGATE) .or. BMD->BMD_VIGATE >= dDatAnalise)
								If  Empty(BMD->BMD_DATDE)
									nAux := BMD->BMD_VALUS
									
									If lBMD_BANDA
										nBanda := BMD->BMD_BANDA
										nBandaRec := 0
									Endif
								Else
									If dtos(dDatAnalise) >= dtos(BMD->BMD_DATDE)
										nAux := BMD->BMD_VALUS
									Else
										nAux := BMD->BMD_VALUSA
									Endif
									
									If lBMD_BANDA
										nBanda := BMD->BMD_BANDA
										nBandaRec := 0
									Endif
								Endif
								If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
									nVlr      := nAux
									cAlias    := "BMD"
									lOk       := .T.
									aVigAtu	  := {cAlias,BMD->BMD_DATDE, BMD->BMD_VIGATE}
								Endif
							Endif
							BMD->(DbSkip())
						Enddo
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Tratamento antigo de antes da criacao do campo						 |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se o campo apos data estiver vazio pego a data de valor de us padrao |
						//| ao contrario verifico qual us pegar, se apos data < que database pego|
						//| o valor antigo														 |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If  Empty(BMD->BMD_DATDE)
							nAux := BMD->BMD_VALUS
							
							If lBMD_BANDA
								nBanda := BMD->BMD_BANDA
								nBandaRec := 0
							Endif
						Else
							If dtos(dDatAnalise) >= dtos(BMD->BMD_DATDE)
								nAux := BMD->BMD_VALUS
							Else
								nAux := BMD->BMD_VALUSA
							Endif
							
							If lBMD_BANDA
								nBanda := BMD->BMD_BANDA
								nBandaRec := 0
							Endif
						Endif
						If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
							nVlr      := nAux
							cAlias    := "BMD"
							lOk       := .T.
							aVigAtu	  := {cAlias,BMD->BMD_DATDE, CtoD("31/12/2050")}
						Endif
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BS0"
			If ( PLSALIASEX("BS0") ) .And. ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamento da diferenciacao da us p/ produto X procedimento X unidade|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SIX->(DbSetOrder(1))
				If lBS0_CODPSA0 .and. lBS0_CODPAD  .and. SIX->( MsSeek("BS06") )
					
					For nFor := 1 To nNiveis
						If nFor == 1
							cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodPro+cCodUnd
						Else
							cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
							cCodAux := cCodAux+Space(Len(BS0->BS0_CDNV01)-Len(cCodAux))
							cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodAux+cCodUnd
						Endif
						
						BS0->(DbSetOrder(nFor+1))
						If !lOK .And. BS0->(MsSeek(cChave))
							If lBS0_NIVEL
								If nFor <> 1 .And. aNiveis[2,(nFor-1),3] <> BS0->BS0_NIVEL
									Loop
								Endif
							Endif
							
							lFlag := .F.
							If lBS0_VIGDE .And. lBS0_VIGATE
								If nFor == 1
									While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL+BS0_CODPRO+BS0_CODPAD+BS0_CODPSA+AllTrim(BS0_CODUNI)) == ;
										cChave
										
										If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. ;
											(empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
											lFlag := .T.
											Exit
										Endif
										
										BS0->(DbSkip())
									Enddo
								Else
									cContInd := "BS0->("+BS0->(IndexKey())+")"
									While ! BS0->(Eof()) .And. RTrim((&cContInd)) == ;
										cChave
										
										If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. ;
											(empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
											lFlag := .T.
											Exit
										Endif
										
										BS0->(DbSkip())
									Enddo
								Endif
							Else
								lFlag := .T.
							Endif
							
							If lFlag
								// Trata amarração com a nova tabela de preço/valorizacao.
								cTabVlr := ""
								If lBS0_TABPRE .and. lBS0_TABREC
									cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
								Endif
								
								If !Empty(cTabVlr)
									__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS0',cEspec,cCodUnd)
									If __XaRetTabPre[1]
										// Valor da US.
										If ! lCobCoPart .or. (lCobCoPart .and. nUSEspec == 0)	// Utiliza o mesmo critério.
										
											If lUndCop    
												// Usa o valor da tabela de UCO quando a unidade for COP.S
												If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
													nAux := __XaRetTabPre[2][14][3]
												Endif								
											Else
												If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
													nAux := __XaRetTabPre[2][8][3]
												Endif
											Endif
								
											// Valor da banda da US.
											If __XaRetTabPre[2][10] > 0
												nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
												nBandaRec := 0
											Endif
											
											If !lPorteAnestesico
												If lUndCop
													// Altera o valor da referencia do procedimento.
													If __XaRetTabPre[2][15] > 0
														nRef := __XaRetTabPre[2][15]
													Endif									
												Else
													If __XaRetTabPre[2][9] > 0
														nRef := __XaRetTabPre[2][9]
													Endif
												Endif
											Else
												If __XaRetTabPre[2][18] > 0
													nRef := __XaRetTabPre[2][18]
												Endif
											Endif
										Endif
									Endif
								Else
									If ! lCobCoPart
										nAux := BS0->BS0_USPAG
									Else
										If nUSEspec == 0
											nAux := BS0->BS0_USREC
										Endif
									Endif
								Endif
								
								If     nAux > 0 .or. (lPorteMed .and. nBanda>0) 
									nVlr      := nAux
									nUSEspec  := nAux //quando so parametriza us ela fica mais forte que todas...
									cAlias    := "BS0"
									lOk       := .T.
									aVigAtu	  := {cAlias,BS0->BS0_VIGDE, BS0->BS0_VIGATE }
									Exit
								Endif
							Endif
						Endif
					Next
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamento da diferenciacao da us por produto X unidade			     |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lFlag := .F.
				BS0->(DbSetOrder(1))
				If !lOK .And. GetNewPar("MV_PLBS0UM","1") == "1" .And. BS0->(MsSeek(xFilial("BS0")+cCodInt+cCdProduto+cCodUnd))
					
					If lBS0_VIGDE .And. lBS0_VIGATE
						While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL + BS0_CODPRO + allTrim(BS0_CODUNI) ) == xFilial("BS0")+cCodInt+cCdProduto+allTrim(cCodUnd)
							If Empty(BS0->BS0_CODPSA)
								If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. ;
									(empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
									lFlag := .T.
									Exit
								Endif
							Endif
							BS0->(DbSkip())
						Enddo
					Else
						lFlag := .T.
					Endif
					
					If lFlag
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := ""
						If lBS0_TABPRE .and. lBS0_TABREC
							cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
						Endif
	
						If !Empty(cTabVlr)
							__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS0',cEspec,cCodUnd)
							If __XaRetTabPre[1]
								// Valor da US.
								If ! lCobCoPart .or. (lCobCoPart .and. nUSEspec == 0)	// Utiliza o mesmo critério.
									If lUndCop    
										// Usa o valor da tabela de UCO quando a unidade for COP.S
										If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
											nAux := __XaRetTabPre[2][14][3]
										Endif								
									Else
										If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nAux := __XaRetTabPre[2][8][3]
										Endif
									Endif
								
									// Valor da banda da US.
									If __XaRetTabPre[2][10] > 0
										nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
										nBandaRec := 0
									Endif
									
									// Valor de referencia.
									If !lPorteAnestesico
										If lUndCop
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][15] > 0
												nRef := __XaRetTabPre[2][15]
											Endif									
										Else
											If __XaRetTabPre[2][9] > 0
												nRef := __XaRetTabPre[2][9]
											Endif
										Endif
									Else
										If __XaRetTabPre[2][18] > 0
											nRef := __XaRetTabPre[2][18]
										Endif
									Endif		
								Endif
							Endif
						Else
							If ! lCobCoPart
								nAux := BS0->BS0_USPAG
							Else
								If nUSEspec == 0
									nAux := BS0->BS0_USREC
								Endif
							Endif
						Endif
						
						If     nAux > 0 .or. (lPorteMed .and. nBanda>0) 
							nVlr      := nAux
							nUSEspec  := nAux //quando so parametriza us ela fica mais forte que todas...
							cAlias    := "BS0"
							aVigAtu	  := {cAlias,BS0->BS0_VIGDE, BS0->BS0_VIGATE }
							lOk       := .T.
						Endif
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMB"
			If ( ! lInterc .Or. lChkNvLoc ) .or. (nUSEspec == 0 .and. lReembolso)
				BMB->(DbSetOrder(1))
				For nBmb := 1 To 2  
					
					// Primeiro tenta achar parametrização para o tipo de prestador corrente.
					// Se não achar, tenta achar parametrização generica.
	   				If nBmb == 1
						cAuxTipPre := cTipPre
					Else
						cAuxTipPre := Space(TamSX3("BMB_TIPPRE")[1])
					Endif
					
					If !lOK .And. BMB->(MsSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
						// Se encontrar na primeira passada, nao permite a segunda passada.
						lContinua := .F.
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Vou varrer o BMB ate encontrar uma vigencia que me atenda 			 |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						while BMB->(!Eof()) .and. !lOk .and. BMB->(BMB_CODINT+BMB_TIPPRE) == cCodInt+cAuxTipPre
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se a vigencia estiver dentro do limite parametrizado...			   |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  |
								//| padroes, ao contrario verifico a data do campo com a data base da    |
								//| analise                                                              |
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								// Tratamento da nova amarração com a tabela de preço/valorização.
								If lBMB_TABPRE .and. !Empty(BMB->BMB_TABPRE)
									__XaRetTabPre := Eval(__XbRetTabPre, BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMB',cEspec,cCodUnd)
									If __XaRetTabPre[1]
										// Valor da US.
										If lUndCop    
											// Usa o valor da tabela de UCO quando a unidade for COP.S
											If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
												nAux := __XaRetTabPre[2][14][3]
											Endif								
										Else
											If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
												nAux := __XaRetTabPre[2][8][3]
											Endif
										Endif
										
										// Valor da banda da US.
										If __XaRetTabPre[2][10] > 0
											nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
											nBandaRec := 0
										Endif
										
										// Altera o valor da referencia do procedimento.
										If !lPorteAnestesico
											If lUndCop
												// Altera o valor da referencia do procedimento.
												If __XaRetTabPre[2][15] > 0
													nRef := __XaRetTabPre[2][15]
												Endif									
											Else
												If __XaRetTabPre[2][9] > 0
													nRef := __XaRetTabPre[2][9]
												Endif
											Endif
										Else
											If __XaRetTabPre[2][18] > 0
												nRef := __XaRetTabPre[2][18]
											Endif
										Endif
									Endif
								Else
									// So vai tratar o nivel se nao for informado a tabela de preço.
									If lReembolso
										nAux := BMB->BMB_VLUSRE
									Else
										If  Empty(BMB->BMB_DATDE) .or. (!Empty(BMB->BMB_DATDE) .and. dtos(dDatAnalise) >= dtos(BMB->BMB_DATDE))
											If     lBMB_VLUSCO .Or. AllTrim(cModPag) == "1" //Pre-Pagto
												If nAux == 0
													nAux := BMB->BMB_VALUS
												Endif
											
												If lBMB_BANDA .and. nBanda == 0
													nBanda := BMB->BMB_BANDA
													nBandaRec := 0
												Endif
											ElseIf lBMB_VLUSCO .Or. AllTrim(cModPag) <> "1" //Custo Operacional
												If nAux == 0
													nAux := BMB->BMB_VLUSCO
												Endif
										
												If lBMB_BANDA .and. nBanda == 0
													nBanda := BMB->BMB_BANDA
													nBandaRec := 0
												Endif
											Endif
										Else
											If lReembolso
												nAux := BMB->BMB_VLUSRE
											Else
												If lBMB_VLUACO .Or. ;
													AllTrim(cModPag) == "1" //Pre-Pagto
													nAux := BMB->BMB_VALUSA
													If lBMB_BANDA
														nBanda := BMB->BMB_BANDA
														nBandaRec := 0
													Endif
												ElseIf lBMB_VLUACO .And. AllTrim(cModPag) <> "1" //Custo Operacional
													nAux := BMB->BMB_VLUACO
													If lBMB_BANDA
														nBanda := BMB->BMB_BANDA
														nBandaRec := 0
													Endif
												Endif
											Endif
										Endif
									Endif
								Endif
							Endif
	
							If  nAux > 0  .or. (lPorteMed .and. nBanda>0) 
								nVlr      := nAux
								cAlias    := "BMB"
								lOk       := .T.    
								aVigAtu	  := {cAlias, BMB->BMB_VIGDE, BMB->BMB_VIGATE }    
								// Encontrou, finaliza!
								Exit
							Endif
							BMB->(DbSkip())
						Enddo    
					Endif
				Next
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BMC"
			If ( ! lInterc .Or. lChkNvLoc ) .or. (nUSEspec == 0 .and. lReembolso)
				nFor := 1
				While ! lOk .And. nFor <= nNiveis
					
					cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE "
					
					If lBMC_VIGDE .And. lBMC_VIGATE
						cSQL += " , BMC_VIGDE, BMC_VIGATE "
					Endif
					
					If lBMC_VLUSRE
						cSQL += " , BMC_VLUSRE   "
					Endif
					
					If lBMC_VLRPGA
						cSQL += " , BMC_VLRPGA "
					Endif
					
					If lBMC_BANDA
						cSQL += " , BMC_BANDA "
					Endif
					
					cSQL += " FROM "+RetSqlName("BMC")+" WHERE "
					
					cSQL += "BMC_FILIAL = '"+xFilial("BMC")+"' AND "
					cSQL += "BMC_CODINT = '"+cCodInt+"' AND "
					cSQL += "BMC_TIPPRE = '"+cTipPre+"' AND "
					
					If nFor == 1
						cSQL += "BMC_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BMC_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BMC_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					cSQL +=  RetSqlName("BMC")+".D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					While ! PLSAUTPDIR->(Eof())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL(IIF(lBMC_VIGDE .And. lBMC_VIGATE,"PLSAUTPDIR","BMC"),"BMC_VIGDE","BMC_VIGATE",dDatAnalise)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  |
							//| padroes, ao contrario verifico a data do campo com a data base da    |
							//| analise                                                              |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							// Tratamento da nova amarração com a tabela de preço/valorização.
							If lBMC_TABPRE .and. !Empty(PLSAUTPDIR->BMC_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre, BMC->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMC',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Valor da US.
									If lUndCop    
										// Usa o valor da tabela de UCO quando a unidade for COP.S
										If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
											nAux := __XaRetTabPre[2][14][3]
										Endif								
									Else
										If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nAux := __XaRetTabPre[2][8][3]
										Endif
									Endif
									
									// Valor da banda da US.
									If __XaRetTabPre[2][10] > 0
										nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
										nBandaRec := 0
									Endif
									
									// Altera o valor da referencia do procedimento.
									If !lPorteAnestesico
										If lUndCop
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][15] > 0
												nRef := __XaRetTabPre[2][15]
											Endif									
										Else
											If __XaRetTabPre[2][9] > 0
												nRef := __XaRetTabPre[2][9]
											Endif
										Endif
									Else
										If __XaRetTabPre[2][18] > 0
											nRef := __XaRetTabPre[2][18]
										Endif
									Endif
								Endif
							Else				
								If !lReembolso
									If Empty(PLSAUTPDIR->BMC_DATDE)
										nAux    := PLSAUTPDIR->BMC_VALUS
										nVlrRea := PLSAUTPDIR->BMC_VLRPAG
									   	If lBMC_VLRPAG
											nVlrRea := PLSAUTPDIR->BMC_VLRPAG
										Endif
										If lBMC_BANDA
											nBanda := PLSAUTPDIR->BMC_BANDA
											nBandaRec := 0
										Endif
									Else
										If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_DATDE)
											nAux := PLSAUTPDIR->BMC_VALUS
											If lBMC_VLRPAG
												nVlrRea := PLSAUTPDIR->BMC_VLRPAG
											Endif
											If lBMC_BANDA
												nBanda := PLSAUTPDIR->BMC_BANDA
												nBandaRec := 0
											Endif
										Else
											nAux :=PLSAUTPDIR->BMC_VALUSA
											If lBMC_VLRPGA
												nVlrRea := PLSAUTPDIR->BMC_VLRPGA
											Endif
											If lBMC_BANDA
												nBanda := PLSAUTPDIR->BMC_BANDA
												nBandaRec := 0
											Endif
										Endif
			                       Endif          
		                       	Else
		                        	If (empty(PLSAUTPDIR->BMC_VIGDE)  .or. PLSAUTPDIR->BMC_VIGDE  <= dDatAnalise) .and. ;
				                    	(empty(PLSAUTPDIR->BMC_VIGATE) .or. PLSAUTPDIR->BMC_VIGATE >= dDatAnalise) 
			                    		If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_VIGDE) .or. Empty(PLSAUTPDIR->BMC_VIGDE)            
				                    		If PLSAUTPDIR->BMC_VLUSRE > 0
				     							nAux := PLSAUTPDIR->BMC_VLUSRE             
				        				   	Else                              
				        				      	nVlrRea := PLSAUTPDIR->BMC_VLRPAG
											Endif
										Endif			
									Endif
								Endif
							Endif	
						Endif
						
						If     nAux > 0  .or. (lPorteMed .and. nBanda>0)
							nVlr      := nAux
							cAlias    := "BMC"
							lOk       := .T.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE }
							// Encontrou, finaliza!
							Exit
						ElseIf nVlrRea > 0 .or. (lPorteMed .and. nBanda>0)
							cAlias    := "BMC"
							lOk       := .T.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE }
							// Encontrou, finaliza!
							Exit
						Endif               
						
						PLSAUTPDIR->( dbSkip())
					Enddo
					
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			Else
				If Existblock("PLVLBMC")
					aRetBMC := Execblock("PLVLBMC",.f.,.f.,{lInterc,lChkNvLoc,lReembolso,nNiveis,cCodInt,cTipPre,cCodPro,;
					aNiveis,dDatAnalise,RetSqlName("BMC"),lOk})
					
					nVlr      := aRetBMC[1]
					cAlias    := aRetBMC[2]
					lOk       := aRetBMC[3]
					nVlrRea   := aRetBMC[4]
					
				Endif
			Endif
	    ElseIf aOrdensNiv[nForNiv] $ "BHF"
	           If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso )
	               DbSelectArea("BHF")
	               BHF->(DbSetOrder(1))
	               If !lOK .And. DbSeek(xFilial("BHF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCdProduto+cVrProduto+BT7->BT7_CODGRU)
					   While !BHF->(Eof()) .and. !lOK .and. xFilial("BHF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCdProduto+cVrProduto+BT7->BT7_CODGRU == ;
						    BHF->(BHF_FILIAL+BHF_CODINT+BHF_CODIGO+BHF_NUMCON+BHF_VERCON+BHF_SUBCON+BHF_VERSUB+BHF_CODPRO+BHF_VERPRO+BHF_CODGRU)                     
						    If !lCobCoPart
						    
								If BHF->BHF_VALUS > 0 
									nVlr   := BHF->BHF_VALUS
									cAlias := "BHF"
									lOk    := .T.
								Endif
							Else       
								If BHF->BHF_VALCOP > 0
		                        nVlr   := BHF->BHF_VALUS
		                        cAlias := "BHF"
		                        lOk    := .T.
		                     Else
									nVlr   := BHF->BHF_PERCOP
		                        cAlias := "BHF"
		                        lOk    := .T.	                    
		                		EndIf	                		
							 Endif           
	                        
	                    	BHF->(DbSkip())
	                    Enddo
	                 Endif
	           Endif    
		ElseIf aOrdensNiv[nForNiv] $ "BFM"
			If ( ! lReembolso ) .Or. ( lReembolso .And. nUSEspec == 0 )
	         BFM->(DBSetOrder(1))      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Parametro criado para cachoeiro la eles usam o parametro == "1" 	   |
				//| Ele pega a competencia da data de analise							   |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If GetNewPar("MV_PLRDBFM","0") == "1"
					aRetAux  := PLSXVLDCAL(dDatAnalise,PLSINTPAD(),.T.,"","")
					If Len(aRetAux) >= 4
						cDataCom := aRetAux[4]+aRetAux[5]
					Endif
				Else
					cDataCom := cAno+cMes
				Endif               
				
	            If !lOk .And. BFM->(MsSeek(xFilial("BFM")+cCodInt+cDataCom)) 
	            	If ! lPorteMed 
		            	If !lReembolso
		                	If BFM->( FieldPos("BFM_VALCOP") ) > 0 .And. BFM->BFM_VALCOP > 0 .And. AllTrim(cCodUnd) == "COP" 
								nVlr   := BFM->BFM_VALCOP
								cAlias := "BFM"
								lOk    := .T.            
							ElseIf BFM->BFM_VALRDA > 0
		                        nVlr   := BFM->BFM_VALRDA
		                        cAlias := "BFM"
		                        lOk    := .T.
		                	EndIf           
	                 	Else
	                 		If BFM->(FieldPos("BFM_VALREM")) > 0 .And. BFM->BFM_VALREM > 0
		                          nVlr   := BFM->BFM_VALREM
		                          cAlias := "BFM"
		                          lOk    := .T.
		                    Endif   
	                 	Endif
	                Else
		            	if  nBanda == 0
		                	nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,;
		                                         cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSEspec,NIL,cFinAte)
		                	If nBanda > 0
		                 		cAlias := "BFM"
		                       	lOk    := .T.
		                       	nBandaRec := 0
	                    	Endif
		                Endif   
	              	Endif   
	      		Endif
				If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
					lOK    := .T.
					cAlias := "BFM"
					Exit
				Endif					
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B29" .And. PLSALIASEX("B29") // OK
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
			B29->(DbSetOrder(1))
			If B29->(MsSeek(xFilial("B29")+cCodRDA+cCodInt))
			
				While !B29->( Eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
					// Faz a analize da vigencia.
					If PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
						// Trata amarração com a nova tabela de preço/valorização.
						If !Empty(B29->B29_TABPRE)
							__XaRetTabPre := Eval(__XbRetTabPre, B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B29',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								// Valor da US.
								If lUndCop
									// Usa o valor da tabela de UCO quando a unidade for COP.S
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nVlr := __XaRetTabPre[2][14][3]
									Endif								
								Else
									If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
										nVlr := __XaRetTabPre[2][8][3]
									Endif
								Endif
						
								// Valor da banda da US para pagar e para receber
								If len(__XaRetTabPre[2])>=27
									if __XaRetTabPre[2][27] > 0 .and. lCobCoPart
										nBanda := __XaRetTabPre[2][27]
									Endif
									if __XaRetTabPre[2][28] > 0 .and. !lCobCoPart
										nBanda := __XaRetTabPre[2][28]
									Endif
									If nBanda == 0 .and. __XaRetTabPre[2][10] > 0
										nBanda := __XaRetTabPre[2][10]
										nBandaRec := 0
									Endif
								else
									If __XaRetTabPre[2][10] > 0
										nBanda := __XaRetTabPre[2][10]
										nBandaRec := 0
									Endif
						       endif      
								
								If !lPorteAnestesico
									If Len(__XaRetTabPre[2]) >= 26// Altera o valor da referencia do procedimento, com base na nova regra
										If Len(__XaRetTabPre[2][26]) >= 1
											aCmpTmp := aClone(__XaRetTabPre[2][26])
											If (nI := aScan(aCmpTmp,{|x| alltrim(x[1]) == alltrim(cCodUnd)})) > 0
												If !Empty(aCmpTmp[nI][12])
													cCodTab   := aCmpTmp[nI][15]
													cPorteMed := aCmpTmp[nI][12]
												Endif
												nRef := aCmpTmp[nI][3]
												lFoundWay := .T. //se ele entrou aqui eh pq ele ja achou uma regra de valoracao
											Endif
										Endif
									Endif
									If lUndCop
										// Altera o valor da referencia do procedimento.
										If __XaRetTabPre[2][15] > 0
											nRef := __XaRetTabPre[2][15]
										Endif									
									Else
										If __XaRetTabPre[2][9] > 0
											nRef := __XaRetTabPre[2][9]
										Endif
									Endif
								Else
									If __XaRetTabPre[2][25] > 0
										nVlr := __XaRetTabPre[2][25]
										
									ElseIf __XaRetTabPre[2][18] > 0
										nRef := __XaRetTabPre[2][18]
									Endif
								Endif
							Endif
						Endif
					Endif
					If nVlr > 0 .or. (lPorteMed .and. nBanda>0) .or. lFoundWay  
						lOK    := .T.
						cAlias := "B29"
						aVigAtu	  := {cAlias,B29->B29_VIGINI, B29->B29_VIGFIN}
						nAcrescimo := __XaRetTabPre[2][33]
						nDesconto  := __XaRetTabPre[2][34]
						Exit
					Endif					
					B29->( dbSkip() )
				Enddo
			Endif   
			
		ElseIf aOrdensNiv[nForNiv] $ "B24" .And. PLSALIASEX("B24")
			If ( ! lInterc .Or. lChkNvLoc ) .And. ( ! lReembolso ) .AND. !lOk
				//Obtem todas as tabelas de preço do prestador.
				aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
				
				// Processa todas as tabelas de preço do prestador.
				For nTab := 1 To Len(aTabs)                        
					// Trata amarração com a nova tabela de preço/valorizacao.
					If !Empty(aTabs[nTab])
						__XaRetTabPre := Eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B24',cEspec,cCodUnd)
						If __XaRetTabPre[1]
							// Valor da US.
							If lUndCop    
								// Usa o valor da tabela de UCO quando a unidade for COP.S
								If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
									nVlr := __XaRetTabPre[2][14][3]
								Endif								
							Else
								If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
									nVlr := __XaRetTabPre[2][8][3]
								Endif
							Endif
							
							// Valor da banda da US.
							If __XaRetTabPre[2][10] > 0
								nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
								nBandaRec := 0
							Endif
							             
							// Altera o valor da referencia do procedimento.
							If !lPorteAnestesico
								If lUndCop
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][15] > 0
										nRef := __XaRetTabPre[2][15]
									Endif									
								Else
									If __XaRetTabPre[2][9] > 0
										nRef := __XaRetTabPre[2][9]
									Endif
								Endif
							Else
								If __XaRetTabPre[2][18] > 0
									nRef := __XaRetTabPre[2][18]
								Endif
							Endif
						Endif
					Endif   
					
					If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
						lOK    := .T.
						cAlias := "B24"
						aVigAtu	  := {cAlias, dVigIni, dVigFim }
						Exit
					Endif				
				Next
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B85" .and. PLSALIASEX("B62") .AND. PLSALIASEX("B85")		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico no nivel de Local de RDA x Associacao.						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			B62->(DbSetOrder(1))
			If B62->(MsSeek(xFilial("B62")+cCodRDA+cCodInt))
				
				While !B62->( Eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					// Faz a analize da vigencia.
					If PLSINTVAL("B62","B62_DTVGIN","B62_DTVGFI",dDatAnalise)
						B85->( dbSetOrder(01) )
						If B85->( dbSeek(xFilial("B85")+B62->B62_ASSCLA) )
							While !B85->( Eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
								// Faz a analize da vigencia.
								If PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
									// Tratamento da nova amarração com a tabela de preço/valorização.
									If !Empty(B85->B85_TABPRE)
										__XaRetTabPre := Eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B85',cEspec,cCodUnd)
										If __XaRetTabPre[1]
											// Valor da US.
											If lUndCop    
												// Usa o valor da tabela de UCO quando a unidade for COP.S
												If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
													nVlr := __XaRetTabPre[2][14][3]
													dVigIni := __XaRetTabPre[2][14][4]
													dVigFim := __XaRetTabPre[2][14][5]
												Endif								
											Else
												If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
													nVlr := __XaRetTabPre[2][8][3]
													dVigIni := __XaRetTabPre[2][8][4]
													dVigFim := __XaRetTabPre[2][8][5]
												Endif
											Endif
													
											// Valor da banda da US.
											If __XaRetTabPre[2][10] > 0
												nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
												nBandaRec := 0
											Endif
													
											// Altera o valor da referencia do procedimento.
											If !lPorteAnestesico
												If lUndCop
													// Altera o valor da referencia do procedimento.
													If __XaRetTabPre[2][15] > 0
														nRef := __XaRetTabPre[2][15]
													Endif									
												Else
													If __XaRetTabPre[2][9] > 0
														nRef := __XaRetTabPre[2][9]
													Endif
												Endif
											Else
												If __XaRetTabPre[2][18] > 0
													nRef := __XaRetTabPre[2][18]
												Endif
											Endif
										Endif
	                                Endif
	         					Endif
								// Abandona o processamento porque encontrou a parametrização esperada. 						
								If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
									lOK    := .T.
									cAlias := "B85"
									aVigAtu	  := {cAlias, dVigIni, dVigFim }
									Exit
								Endif			            
		                   B85->( dbSkip() )
		             	Enddo
		             Endif
		         Endif        
					If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
						// Abandona o processamento porque encontrou a parametrização esperada. 						
						Exit
					Endif			            
		         B62->( dbSkip() )
				Enddo
			Endif 
		ElseIf aOrdensNiv[nForNiv] $ "B30" .And. PLSALIASEX("B30") .and. !lOk
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico no nivel de Local de Atendimento X Especialidade X Produto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			B30->(DbSetOrder(1))
			If B30->(MsSeek(xFilial("B30")+cCodRDA+cCodInt+cCdProduto+cVrProduto))
				// Trata amarração com a nova tabela de preço.
				While !B30->( Eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRDA+cCodInt+cCdProduto+cVrProduto
				
					// Faz a analize da vigencia.					
					If PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)			
	
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := ""
						If lB30_TABPRE .and. lB30_TABREC
							// Verifica se ira tratar tabela de cobrança ou de pagamento.			
							cTabVlr := Iif(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
						Endif
					
						If !Empty(cTabVlr)
							__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B30',cEspec,cCodUnd)
							If __XaRetTabPre[1]
								// Valor da US.
								If lUndCop    
									// Usa o valor da tabela de UCO quando a unidade for COP.S
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nVlr := __XaRetTabPre[2][14][3]
									Endif								
								Else
									If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
										nVlr := __XaRetTabPre[2][8][3]
									Endif
								Endif
							
								// Valor da banda da US.
								If __XaRetTabPre[2][10] > 0
									nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
									nBandaRec := 0
								Endif
	
								// Altera o valor da referencia do procedimento.
								If !lPorteAnestesico
									If lUndCop
										// Altera o valor da referencia do procedimento.
										If __XaRetTabPre[2][15] > 0
											nRef := __XaRetTabPre[2][15]
										Endif									
									Else
										If __XaRetTabPre[2][9] > 0
											nRef := __XaRetTabPre[2][9]
										Endif
									Endif
								Else
									If __XaRetTabPre[2][18] > 0
										nRef := __XaRetTabPre[2][18]
									Endif
								Endif
							Endif
						Else
							If nVlr == 0 .and. B30->B30_VALCH > 0
								If !lCobCoPart
									nVlr := B30->B30_VALCH
								Else
									nVlr := B30->B30_USRECT
								Endif
							Endif
					
							If nBanda == 0
								nBanda := B30->B30_BANDA
								nBandaRec := 0
							Endif   
							
						Endif
				  	Endif
					// Encontrou, finaliza!
					If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
						lOK    := .T.
						cAlias := "B30"
						Exit
					Endif		
				  	
					B30->( dbSkip() )
				Enddo
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B12" .And. PLSALIASEX("B12") .and. !lOk
			If !lCobCoPart		// Apenas para pagamento.
				
				DbSelectArea("BB8")
				BB8->(DBSetOrder(1))
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
	
					// Se for reembolso, utiliza o estado/municipio informado na guia.
					If lReembolso
						cCodEstAux := iIf(empty(cUFAte),BB8->BB8_EST,cUFAte)
					// Se não for reembolso, utiliza o esta/municipio do local de atendimento da RDA.
					Else
						cCodEstAux := BB8->BB8_EST
					Endif
						
					DbSelectArea("B12")
					B12->(DbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
					If B12->(DbSeek(xFilial("B12")+cCodInt+cCodEstAux))
						While !B12->( Eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+cCodEstAux
						
							If PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)									
								
								// Trata amarração com a nova tabela de preço.
								If lB12_TABPRE .And. !Empty(B12->B12_TABPRE)
								
									__XaRetTabPre := Eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B12',cEspec,cCodUnd)
	                    		
									If __XaRetTabPre[1]
										// Valor da US.
										If lUndCop    
											// Usa o valor da tabela de UCO quando a unidade for COP.S
											If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
												nVlr := __XaRetTabPre[2][14][3]
											Endif								
										Else
											If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
												nVlr := __XaRetTabPre[2][8][3]
											Endif
										Endif
									
										// Valor da banda da US.
										If __XaRetTabPre[2][10] > 0
											nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
											nBandaRec := 0
										Endif
								
										// Altera o valor da referencia do procedimento.
										If !lPorteAnestesico
											If lUndCop
												// Altera o valor da referencia do procedimento.
												If __XaRetTabPre[2][15] > 0
													nRef := __XaRetTabPre[2][15]
												Endif									
											Else
												If __XaRetTabPre[2][9] > 0
													nRef := __XaRetTabPre[2][9]
												Endif
											Endif
										Else
											If __XaRetTabPre[2][18] > 0
												nRef := __XaRetTabPre[2][18]
											Endif
										Endif
									Endif
								Endif
							Endif
							// Encontrou, finaliza!
							If nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
								lOK    := .T.
								cAlias := "B12"        
								Exit
							Endif
							
							B12->( dbSkip() )
						Enddo
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B13" .And. PLSALIASEX("B13") .And. !lOk 
			// Apenas para pagamento.
			If !lCobCoPart
					
				DbSelectArea("BB8")
				BB8->(DBSetOrder(1))
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
				
					// Se for reembolso, utiliza o estado/municipio informado na guia.
					If lReembolso
						cCodEstAux := iif(empty(cUFAte),BB8->BB8_EST,cUFAte)
						cCodMunAux := iif(empty(cMunAte),BB8->BB8_CODMUN,cMunAte)
					// Se não for reembolso, utiliza o esta/municipio do local de atendimento da RDA.
					Else
						cCodEstAux := BB8->BB8_EST
						cCodMunAux := BB8->BB8_CODMUN
					Endif
					
					DbSelectArea("B13")
					B13->(DbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
					If B13->(DbSeek(xFilial("B13")+cCodInt+cCodEstAux+cCodMunAux))
					
						While !B13->( Eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+cCodEstAux+cCodMunAux
				    	
							If PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)
								// Trata amarração com a nova tabela de preço.
								If lB13_TABPRE .And. !Empty(B13->B13_TABPRE)
									__XaRetTabPre := Eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B13',cEspec,cCodUnd)
						
									If __XaRetTabPre[1]
										// Valor da US.
										If lUndCop
											// Usa o valor da tabela de UCO quando a unidade for COP.S
											If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
												nVlr := __XaRetTabPre[2][14][3]
											Endif
										Else
											If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
												nVlr := __XaRetTabPre[2][8][3]
											Endif
										Endif
								
										// Valor da banda da US.
										If __XaRetTabPre[2][10] > 0
											nBanda 		:= __XaRetTabPre[2][iif(lUCONiv,16,10)]
											nBandaRec := 0
										Endif
								
										// Altera o valor da referencia do procedimento.
										If !lPorteAnestesico
											If lUndCop
												// Altera o valor da referencia do procedimento.
												If __XaRetTabPre[2][15] > 0
													nRef := __XaRetTabPre[2][15]
												Endif
											Else
												If __XaRetTabPre[2][9] > 0
													nRef := __XaRetTabPre[2][9]
												Endif
											Endif
										Else
											If __XaRetTabPre[2][18] > 0
												nRef := __XaRetTabPre[2][18]
											Endif
										Endif
									Endif
								Endif
							Endif
							// Encontrou, Finaliza!
							If nVlr > 0 .or. (lPorteMed .and. nBanda>0)
								lOK    := .T.
								cAlias := "B13"
								Exit
							Endif
					
							B13->( dbSkip() )
						Enddo
					Endif
				Endif
			Endif
	    Endif 
	    
		// Encerra o processamento caso encontre uma parametrização que atenda ao contexto.
		If lOK
			Exit
		Endif	
	Next
		          

	If ExistBlock("PLSALTUV")
		aRetPtoEnt := ExecBlock("PLSALTUV",.F.,.F.,{nVlr,cAlias,lOK,nVlrRea,cCodRda,cCodInt,cCodLoc,cEspec,cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad,nBanda})
		
		nVlr    := aRetPtoEnt[1]
		nVlrRea := aRetPtoEnt[2]
		cAlias  := aRetPtoEnt[3]
		If Len(aRetPtoEnt) >= 4
			lCoUSEs := aRetPtoEnt[4]
		Else
			lCoUSEs := .T.
		Endif
		If Len(aRetPtoEnt) >= 5
			nBanda := aRetPtoEnt[5]
		Endif
		If Len(aRetPtoEnt) >= 6
			nBandaRec := aRetPtoEnt[6]
		Endif				
						
		If ! lOK .And. (nVlr > 0 .Or. nVlrRea > 0)
			lOK := .T.
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para manipular o valor do Porte     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("PLSVLRPM")
		aRetPtoEnt := ExecBlock("PLSVLRPM",.F.,.F.,{aDadUsr,cPorteMed,nVlr,cAlias,lOK,nVlrRea,cCodRda,cCodInt,cCodLoc,cEspec,cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad})
		cPorteMed  := aRetPtoEnt[1]
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca o porte medico se for o caso...                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BW4->(DbSetOrder(1))
	If lPorteMed .And. BW4->(MsSeek(xFilial("BW4")+cCodInt+cCodTab+cPorteMed))
		 
		// Definição da regra:                            
			// 1 - Se for PPM  
			// 2 - Se foi valorizado pela tabela de precos
			// 3 - Se o valor de referencia foi preenchido
			// 4 - E a TDE foi deixada em branco
			// 5 = Valor de referencia s`e torna o valor em real.
		If __XaRetTabPre[1]
			If Len(__XaRetTabPre[2]) > 0			
				If __XaRetTabPre[2][9] > 0 .and. Empty(__XaRetTabPre[2][7])  
					If nVlrRea == 0
						nVlrRea := __XaRetTabPre[2][9]
						lOk := .T.
					Endif			
				Endif
				
				If lPorteAnestesico // Estou valorizando porte anestesico pela tabela de preços.
					If Len(__XaRetTabPre[2]) > 0
						If __XaRetTabPre[2][25] > 0				
							nVlrRea := __XaRetTabPre[2][25]
							lOk := .T.
						Endif
					Endif
				Endif				
			Endif
		Endif
			
		If (BW4->( FieldPos("BW4_VIGINI") ) > 0 .And. BW4->( FieldPos("BW4_VIGFIN") ) > 0)		
			
			While BW4->BW4_CODOPE == cCodInt .And. BW4->BW4_CODTAB == cCodTab .And. BW4->BW4_PORTE == cPorteMed
				
				If ( ( dtos(dDatAnalise) >= dtos(BW4->BW4_VIGINI) ) .And. ;
					( dtos(dDatAnalise) <= dtos(BW4->BW4_VIGFIN) .Or. Empty(BW4->BW4_VIGFIN) ) ) 
					
					If PLSINTVAL("BW4",'BW4_VIGINI','BW4_VIGFIN',dDatAnalise)
						
						If lPorteMed .And. PLSALIASEX("BW4")
							If nVlrRea == 0
								nValorPMed := BW4->BW4_VLRREA
								lOK := .T.
							Else
								nValorPMed := nVlrRea
							Endif
							
							If nValorPMED > 0 .And. nBanda == 0
								nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,;
													 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSEspec,NIL,cFinAte)
							Endif
						Endif
						If Len(aVigAtu) == 0 //So uso a vigencia do cadastro do porte se nao foi encontrado variacao de banda em nenhum nivel, do contrario uso do nivel encontrado 
							aVigAtu	  := {"BW4",BW4->BW4_VIGINI, BW4->BW4_VIGFIN}
						EndIf
					Endif
				Endif
				BW4->(dbSkip())
			EndDo
		Else
			lVig := .F.
		EndIf
		
		If !lVig
			If lPorteMed .And. PLSALIASEX("BW4")
				If nVlrRea == 0
					BW4->(DbSetOrder(1))
					If BW4->(MsSeek(xFilial("BW4")+cCodInt+cCodTab+cPorteMed))
						nValorPMed := BW4->BW4_VLRREA
						lOK := .T.
					Endif
				Else
					nValorPMed := nVlrRea
				Endif
				
				If nValorPMED > 0 .And. nBanda == 0
					nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,;
					  					 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSEspec,NIL,cFinAte)
					nBandaRec := 0
				Endif
			Endif
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for reembolso.....                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! lPorteMed
		If ! lOK .And. lReembolso .And. nUSEspec > 0 .And. lCoUSEs
			nVlr   := nUSEspec
			cAlias := "REM"
			lOk    := .T.
		Endif
		
		If nUSEspec > 0 .And. lCoUSEs
			nVlr   := nUSEspec
			If ! Empty(cAlEspec)
				cAlias := cAlEspec
			Endif
			lOK := .T.
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Antes de tudo eu valorizo o pacote									 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aPacote) >= 4 .and. aPacote[2] > 0
			nRef := aPacote[2]
			cAlias := "B43"
			lOK := .T.
		Endif
		
		If lOk .And. ( nVlr > 0 .Or. nVlrRea > 0 )
			
			nUS := nVlr
			
			If nVlr > 0
				nVlr := nVlr * nQtd * nRef  
 				nVlrTotEve := nVlr
			ElseIf nVlrRea > 0
				nVlr       := nVlrRea * nQtd
				nVlrTotEve := nVlr
			Endif
			
			nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })
			If nPos > 0
				nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
			Endif
			If nDesconto > 0
				If cConsFt == "1"
					nVlr := (nVlr-(nVlr*nDesconto)/100)*nFatMul
				Else
					nVlr := (nVlr-(nVlr*nDesconto)/100)
				Endif
			ElseIf nAcrescimo > 0
				If cConsFt == "1"
					nVlr := (nVlr+(nVlr*nAcrescimo)/100)*nFatMul
				Else
					nVlr := (nVlr+(nVlr*nAcrescimo)/100)
				Endif
			Else
				If cConsFt == "1"
					nVlr       := nVlr*nFatMul
					nVlrTotEve := nVlrTotEve*nFatMul
				Else
					nVlr       := nVlr
					nVlrTotEve := nVlrTotEve
				Endif
			Endif
			
			// Quando a valorização for feita por meio da tabela de preço, será permitido aplicar a bando sob o argumento de ser um redutor.
			If __XaRetTabPre[1] .and. nVlr > 0
				If cConsBd == "1" .And. nBanda > 0
					nVlr := (nVlr*nBanda)/100
				Endif
			Endif
			
			//[11] - utilizou horario especial ?
		aadd(aRetUS,{round(nRef,2),cAlias,nUs,round(nVlr,2),round(nVlrTotEve,2),nFatMul,"U.S",0,nBanda,cConsBd,'0',nRef,nBandaRec})
		Endif
	Else
		If lOk
			If     nVlrRea == 0
				
				nValDef := nValorPMed
				
				// Multiplica o valor pela referencia. A referencia pode ter vindo da TDE ou da Tabela de Preco.
				//DESCOMENTADO PELO DAHER - A VALORIZACAO TEM QUE MULTIPLICAR PELA REFERENCIA....
				If cCodUnd <> "PAP"
					If nVlr	== 0   //ESSE TRATAMENTO É NECESSARIO QUANDO É INFORMADO SOMENTE BANDA
						nVlr := nValDef * nQtd * nRef
					ELse
					nVlr := nValDef * nQtd * nRef * nVlr
					Endif	
				Else
					nVlr := nValDef * nQtd
				Endif
				
				If cConsBd == "1" .And. nBanda > 0
					nVlr := (nVlr*nBanda)/100
				Endif
				
				nVlrTotEve := nVlr
				
			ElseIf nVlrRea > 0
				nVlr       := nVlrRea * nQtd
				
				If cConsBd == "1" .And. nBanda > 0
					nVlr := (nVlr*nBanda)/100
				Endif
				
				nVlrTotEve := nVlr
			Endif
			
			nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })
			If nPos > 0
				nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
			Endif
			
			If     nDesconto > 0
				If cConsFt == "1"
					nVlr := (nVlr-(nVlr*nDesconto)/100)*nFatMul
				Else
					nVlr := (nVlr-(nVlr*nDesconto)/100)
				Endif
			ElseIf nAcrescimo > 0
				If cConsFt == "1"
					nVlr := (nVlr+(nVlr*nAcrescimo)/100)*nFatMul
				Else
					nVlr := (nVlr+(nVlr*nAcrescimo)/100)
				Endif
			Else
				If cConsFt == "1"
					nVlr       := nVlr*nFatMul
					nVlrTotEve := nVlrTotEve*nFatMul
				Else
					nVlr       := nVlr
					nVlrTotEve := nVlrTotEve
				Endif
			Endif
			
			// Se nao tiver o alias, indica o BD4.
			If nVlr > 0 .and. Empty(cAlias)
				cAlias := "BD4"
			Endif
			
			//[11] - utilizou horario especial ?
			aadd(aRetUS,{round(nRef,2),cAlias,round(nValDef,2),round(nVlr,2),round(nVlrTotEve,2),nFatMul,"P.Med",0,nBanda,cConsBd,'0',nRef,nBandaRec})
		Endif
	Endif

	If ! lOk
		PLSPOSGLO(PLSINTPAD(),__aCdCri034[1],__aCdCri034[2])
		cCodCri := __aCdCri034[1]
		cMsg    := cCodCri+" - "+PLSBCTDESC()
		//[11] - utilizou horario especial ?
		aadd(aRetUS,{0,"",0,0,0,0,"",0,0,"0",'0',0,0})
	Endif
	
	aRETUSNV := {lOK,cMsg,cCodCri,aRetUS,nVlrTotEve,aVigAtu}
	If lHabThasMap .AND. ValType(cCodPro) == "C" .AND. ValType(cModPag) == "C" //Esse valtype é por causa de quando ele cair na regra do MV_PLCAAUX == '3'
		__oRETUSNV:Set(cChavePar,aClone(aRETUSNV))
	Endif
Endif	

Return(aClone(aRETUSNV))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETVPA  ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o porte anestesico.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETVPA(paramixb, lObsoleto)
LOCAL nQtd       := paramixb[1]
LOCAL nRef       := paramixb[2]
LOCAL cCodInt    := paramixb[6]
LOCAL cCodTab    := paramixb[8]
LOCAL cMes       := paramixb[11]
LOCAL cAno       := paramixb[12]
LOCAL nFatMul    := paramixb[20]
LOCAL cConsFt    := paramixb[21]
LOCAL cCodUnd    := paramixb[35]
LOCAL cCodRDA    := paramixb[5]
LOCAL cCodLoc    := paramixb[7]
LOCAL aRet       := paramixb[3] 
LOCAL cOpeOri    := IIF(Len(paramixb[19])>0, paramixb[19,45], "")
LOCAL cAlias     := ""
LOCAL cSQL
LOCAL nVlrPA     := 0
LOCAL nVlrPARea  := 0
LOCAL nVlrPAAcu  := 0
LOCAL lOK        := .F.     
LOCAL cMsg
LOCAL cCodCri
LOCAL aRetPA     := {}
LOCAL cCodEmp    := IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
LOCAL aDadUsr    := IIF(Len(paramixb[19])>0, paramixb[19], "")
LOCAL cCdProduto := IF(Len(aDadUsr)>=11,aDadUsr[11],"")
LOCAL cVrProduto := IF(Len(aDadUsr)>=12,aDadUsr[12],"")
LOCAL cEspec     := paramixb[13]
LOCAL nUSPA      := 0     
LOCAL aVlBloq    := paramixb[42]
LOCAL cConsBd    := paramixb[38]
LOCAL nBanda     := 0
LOCAL lInterc    := .F.
LOCAL cOpeInt                    
LOCAL lCobCoPart := paramixb[25]                                                 
LOCAL cPadInt    := paramixb[29]                                     
LOCAL cCodPro    := paramixb[10]
LOCAL cCodPad    := paramixb[9]
LOCAL dDatAnalise:= paramixb[4]                                                        
LOCAL aNiveis    := PLSESPNIV(cCodPad)
LOCAL nNiveis    := (aNiveis[1]+1)     
LOCAL cModPag    := paramixb[15]
LOCAL nVlrApr    := paramixb[17]                                                 
LOCAL cREGGOP    := IIF(Len(paramixb[19])>0, paramixb[19,63], "")
LOCAL cGRUOPE    := IIF(Len(paramixb[19])>0, paramixb[19,64], "")
LOCAL nUSEspec   := paramixb[22]
LOCAL aRetInt    := {}
LOCAL aRetPto
LOCAL cRegPag 	 := paramixb[44]                                                
LOCAL cRegCob	 := paramixb[45]
LOCAL cPorteMed  := paramixb[39]
LOCAL aRetFunc
LOCAL nBmb		 := 0
LOCAL nFor		 := 0
LOCAL nTab		 := 0
LOCAL nForNiv 	 := 0                   
LOCAL nPorte	 := 0
LOCAL cTipPre    := paramixb[18]  
LOCAL cCodPla    	:= IIF(Len(paramixb[19])>0,paramixb[19][11], "")
LOCAL cVersao    	:= IIF(Len(paramixb[19])>0,paramixb[19][12], "")
LOCAL cRegAte  	 := paramixb[30]
LOCAL __XaRetTabPre	:= {.F.,{}}
LOCAL cFinAte  	 := paramixb[47]
LOCAL lReembolso := paramixb[36]
LOCAL nPos		 := 0
LOCAL aRdas 	 := paramixb[34]
LOCAL cTipoUsr   	:= IIF(Len(paramixb[19])>0,paramixb[19,8], "")
LOCAL cConEmp    	:= IIF(Len(paramixb[19])>0,paramixb[19,9], "")
LOCAL cVerCon    	:= IIF(Len(paramixb[19])>0,paramixb[19,39], "")
LOCAL cSubCon    	:= IIF(Len(paramixb[19])>0,paramixb[19,41], "")
LOCAL cVerSub    	:= IIF(Len(paramixb[19])>0,paramixb[19,42], "")   
LOCAL aRetAux	 := {}
LOCAL lZeraTudo  := (GetNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.
LOCAL nPorteOri	 := nRef
DEFAULT lObsoleto := .F.
                   
nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) }) 

If (nPos > 0) .and. (nPos <= Len(aRdas))
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf	

If ExistBlock("PLSFIATE")
   cFinAte := ExecBlock("PLSFIATE",.F.,.F.,{cFinAte})
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for porte anestesico com porte de procedimento medico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(cPorteMed)
	aRetFunc := PLSRETUSNV(paramixb, .T.,nil,nPorteOri)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e intercambio atraves de rotina generica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetInt := PLSINTERC(If(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
	lInterc := aRetInt[1]
	cOpeInt := aRetInt[2]
	
	If cConsBd <> "0"
		nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,;
							 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSEspec,NIL,cFinAte)
	Endif
	
	
	/*
	tratamento do porte anestesico nos niveis que tratam tabela de preço / valorizacao.
	===> Niveis que permitem parametrização da tabela de valorização.
	
	BS0 - Produto X Und X U.S
	BBI - RDA X Local Atend X Especialidade X Planos...
	BMB - Operadora X Tipo de Prestador X U.S
	
	B24 - RDA X Tab Preços Generica
	BC5 - RDA X Tab Precos (Cabecalho)
	B29 - Tabela de preços
	
	B85 - Associacao X Classe X Tabela de Preco
	B12 - Estados X Municipios (Estado)
	B13 - Estados X Municipios (Minicipio)
	B30 - RDA X Planos
	*/
	
	aOrdensNiv := { "BBI","BC5","BS9","BS0","BMC","BMB","B24","B30","B13","B12","B85","BCK","B29"}
	
	If ExistBlock("PLSONVPC")
		aOrdensNiv := ExecBlock("PLSONVPC",.F.,.F.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"2"})
	EndIf
	
	For nForNiv := 1 To Len(aOrdensNiv)
		If aOrdensNiv[nForNiv] $ "BBI"
			If !lInterc
				
				BBI->(DbSetOrder(1))
				If BBI->(FieldPos("BBI_ATIVO")) > 0 .And. ;
					BBI->(MsSeek(xFilial("BBI")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto))
					
					While !BBI->( Eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO ==;
						cCodRDA+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto
						
						// Verifica se a parametrização esta ativa e se esta vigente.
						If BBI->BBI_ATIVO <> "0" .AND. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BBI->(FieldPos("BBI_TABPRE")) > 0 .and. BBI->(FieldPos("BBI_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
							Endif
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BBI',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Altera o valor da referencia do procedimento.
									// So considera o porte neste nivel se existir valor de US aqui tmb.
									If __XaRetTabPre[2][18] > 0
										
										//Porte B23_PORTAN
										nPorte := __XaRetTabPre[2][18]
										
										//valor B28_VALOR
										nVlrPARea := __XaRetTabPre[2][25]  
										
										If Len(__XaRetTabPre[2]) > 23
											nBanda	:= __XaRetTabPre[2][24]
										Endif
									Endif
								Endif
							Endif
						Endif
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
							cAlias 	:= "BBI"
							lOk 	:= .T.
							Exit
						endIf
						BBI->( dbSkip() )
					Enddo
				Endif
			Endif
						
		ElseIf aOrdensNiv[nForNiv] $ "BC5"
			// Redefine as variaveis de controle
			cTabPre := ""
			lTabEsp := .F.
			
			// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
			BB8->(DBSetOrder(1))
			If  SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .And. ! Empty(BB8->BB8_TABPRE)
				cTabPre := BB8->BB8_TABPRE
				lTabEsp := .T.
			Endif
			
			// Verifica se existe tabela de preço especifica para esta RDA.
			BC5->(DbSetOrder(1))
			If BC5->( MsSeek(xFilial("BC5")+cCodInt+cCodRda+cTabPre) )
				
				// Processa as vigencias.
				While ! BC5->(Eof()) .And. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					// Testa regra de tabela especifica.
					If ( lTabEsp .And. cTabPre == BC5->BC5_CODTAB ) .Or. ( ! lTabEsp )
						
						// Faz a analize da vigencia.
						If PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
				
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BC5->(FieldPos("BC5_TABPRE")) > 0 .and. BC5->(FieldPos("BC5_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BC5',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Altera o valor da referencia do procedimento.
									// So considera o porte neste nivel se existir valor de US aqui tmb.
									If __XaRetTabPre[2][18] > 0
										//Porte B23_PORTAN
										nPorte := __XaRetTabPre[2][18]
										
										//valor B28_VALOR
										nVlrPARea := __XaRetTabPre[2][25]  
										
										If Len(__XaRetTabPre[2]) > 23
											nBanda	:= __XaRetTabPre[2][24]
										Endif										
									Endif
								Endif
							Endif
						Endif
					Endif
					
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
						cAlias 	:= "BC5"
						lOk 	:= .T.
						Exit
					Endif
					BC5->( dbSkip() )
				Enddo
			Endif
			
		ElseIf aOrdensNiv[nForNiv] $ "BMC" .and. !lCobCoPart
			nFor := 1
			While ! lOk .And. nFor <= nNiveis
				
				cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE "
				
				If BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0
					cSQL += " , BMC_VIGDE, BMC_VIGATE "
				Endif
				
				If BMC->(FieldPos("BMC_VLUSRE")) > 0
					cSQL += " , BMC_VLUSRE   "
				Endif
				
				If BMC->(FieldPos("BMC_VLRPGA")) > 0
					cSQL += " , BMC_VLRPGA "
				Endif
				
				If BMC->(FieldPos("BMC_BANDA")) > 0
					cSQL += " , BMC_BANDA "
				Endif
				
				cSQL += " FROM "+RetSqlName("BMC")+" WHERE "
				
				cSQL += "BMC_FILIAL = '"+xFilial("BMC")+"' AND "
				cSQL += "BMC_CODINT = '"+cCodInt+"' AND "
				cSQL += "BMC_TIPPRE = '"+cTipPre+"' AND "
				
				If nFor == 1
					cSQL += "BMC_CODPSA = '"+AllTrim(cCodPro)+"' AND "
				Else
					cSQL += "BMC_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BMC_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
				Endif
				cSQL +=  RetSqlName("BMC")+".D_E_L_E_T_ = ''"
				PLSQuery(cSQL,"PLSAUTPDIR")
				
				While ! PLSAUTPDIR->(Eof())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se a vigencia estiver dentro do limite parametrizado...			   |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PLSINTVAL(IIF(BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0,"PLSAUTPDIR","BMC"),"BMC_VIGDE","BMC_VIGATE",dDatAnalise)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  |
						//| padroes, ao contrario verifico a data do campo com a data base da    |
						//| analise                                                              |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						// Tratamento da nova amarração com a tabela de preço/valorização.
						If BMC->(FieldPos("BMC_TABPRE")) > 0 .and. !Empty(PLSAUTPDIR->BMC_TABPRE)
							__XaRetTabPre := Eval(__XbRetTabPre, BMC->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BMC',cEspec,cCodUnd)
							If __XaRetTabPre[1]
								// Altera o valor da referencia do procedimento.
								// So considera o porte neste nivel se existir valor de US aqui tmb.
								If __XaRetTabPre[2][18] > 0

									//porte B23_PORTAN
									nPorte := __XaRetTabPre[2][18]
									
									//valor B28_VALOR
									nVlrPARea := __XaRetTabPre[2][25]  
									
									If Len(__XaRetTabPre[2]) > 23
										nBanda	:= __XaRetTabPre[2][24]
									Endif									
								Endif
							Endif
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.					
					if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
						cAlias 	:= "BMC"
						lOk 	:= .T.
						Exit
					Endif											
					
					PLSAUTPDIR->( dbSkip())
				Enddo
				
				PLSAUTPDIR->(DbCloseArea())
				nFor ++
			Enddo

		ElseIf aOrdensNiv[nForNiv] $ "BMB" .and. !lCobCoPart
			For nBmb := 1 To 2
				// Primeiro tenta achar parametrização para o tipo de prestador corrente.
				// Se não achar, tenta achar parametrização generica.
				If nBmb == 1
					cAuxTipPre := cTipPre
				Else
					cAuxTipPre := Space(TamSX3("BMB_TIPPRE")[1])
				Endif
				
				If BMB->(MsSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
					While !BMB->( Eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
						
						// Faz a analize da vigencia.
						If PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
							If BMB->(FieldPos("BMB_TABPRE")) > 0 .and. !Empty(BMB->BMB_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre,BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BMB',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Altera o valor da referencia do procedimento.
									// So considera o porte neste nivel se existir valor de US aqui tmb.
									If __XaRetTabPre[2][18] > 0
										//porte B23_PORTAN
										nPorte := __XaRetTabPre[2][18]
										
										//valor B28_VALOR
										nVlrPARea := __XaRetTabPre[2][25]  
										
										If Len(__XaRetTabPre[2]) > 23
											nBanda	:= __XaRetTabPre[2][24]
										Endif
									Endif
								Endif
							Endif
						EndIf
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
							cAlias 	:= "BMB"
							lOk 	:= .T.
							Exit
						Endif											
						BMB->( dbSkip() )
					Enddo
				Endif
				// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
				If lOk
					Exit
				Endif															
			Next
		ElseIf aOrdensNiv[nForNiv] $ "BS0" .and. PLSALIASEX("BS0")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento da diferenciacao da UCO p/ produto X procedimento X unidade|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SIX->(DbSetOrder(1))
			If BS0->(FieldPos("BS0_CODPSA")) > 0 .and. BS0->(FieldPos("BS0_CODPAD")) > 0 .and. SIX->(MsSeek("BS06"))
				
				For nFor := 1 To nNiveis
					If nFor == 1
						cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodPro+cCodUnd
					Else
						cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
						cCodAux := cCodAux+Space(Len(BS0->BS0_CDNV01)-Len(cCodAux))
						cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodAux+cCodUnd
					Endif
					
					BS0->(DbSetOrder(nFor+1))
					If BS0->(MsSeek(cChave))
						If BS0->(FieldPos("BS0_NIVEL")) > 0
							If nFor <> 1 .And. aNiveis[2,(nFor-1),3] <> BS0->BS0_NIVEL
								Loop
							Endif
						Endif
						
						lFlag := .F.
						If BS0->(FieldPos("BS0_VIGDE")) > 0 .And. BS0->(FieldPos("BS0_VIGATE")) > 0
							If nFor == 1
								While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL+BS0_CODPRO+BS0_CODPAD+BS0_CODPSA+AllTrim(BS0_CODUNI)) == ;
									cChave
									
									If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. ;
										(empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
										lFlag := .T.
										Exit
									Endif
									
									BS0->(DbSkip())
								Enddo
							Else
								cContInd := "BS0->("+BS0->(IndexKey())+")"
								While ! BS0->(Eof()) .And. RTrim((&cContInd)) == ;
									cChave
									
									If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. ;
										(empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
										lFlag := .T.
										Exit
									Endif
									
									BS0->(DbSkip())
								Enddo
							Endif
						Else
							lFlag := .T.
						Endif
						
						If lFlag
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BS0->(FieldPos("BS0_TABPRE")) > 0 .and. BS0->(FieldPos("BS0_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BS0',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Altera o valor da referencia do procedimento.
									// So considera o porte neste nivel se existir valor de US aqui tmb.
									If __XaRetTabPre[2][18] > 0
										//porte B23_PORTAN
										nPorte := __XaRetTabPre[2][18]
										
										//valor B28_VALOR
										nVlrPARea := __XaRetTabPre[2][25]  
										
										If Len(__XaRetTabPre[2]) > 23
											nBanda	:= __XaRetTabPre[2][24]
										Endif										
									Endif
								Endif
							Endif
							
							// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
							if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
								cAlias  := "BS0"
								lOk 	:= .T.
								Exit
							Endif
						Endif
					Endif
				Next
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento da diferenciacao da us por produto X unidade			     |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lFlag := .F.
			BS0->(DbSetOrder(1))
			If GetNewPar("MV_PLBS0UM","1") == "1" .And. BS0->(MsSeek(xFilial("BS0")+cCodInt+cCdProduto+cCodUnd))
				If BS0->(FieldPos("BS0_VIGDE")) > 0 .And. BS0->(FieldPos("BS0_VIGATE")) > 0
					While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL+BS0_CODPRO+AllTrim(BS0_CODUNI)) == xFilial("BS0")+cCodInt+cCdProduto+cCodUnd
						If Empty(BS0->BS0_CODPSA)
							If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. ;
								(empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
								lFlag := .T.
								Exit
							Endif
						Endif
						BS0->(DbSkip())
					Enddo
				Else
					lFlag := .T.
				Endif
				
				If lFlag
					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := ""
					If BS0->(FieldPos("BS0_TABPRE")) > 0 .and. BS0->(FieldPos("BS0_TABREC")) > 0
						cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
					Endif
					
					If !Empty(cTabVlr)
						__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BS0',cEspec,cCodUnd)
						If __XaRetTabPre[1]
							// Altera o valor da referencia do procedimento.
							// So considera o porte neste nivel se existir valor de US aqui tmb.
							If __XaRetTabPre[2][18] > 0
								//porte B23_PORTAN
								nPorte := __XaRetTabPre[2][18]
								
								//valor B28_VALOR
								nVlrPARea := __XaRetTabPre[2][25]  
								
								If Len(__XaRetTabPre[2]) > 23
									nBanda	:= __XaRetTabPre[2][24]
								Endif								
							Endif
						Endif
					Endif
					
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
						cAlias  := "BS0"
						lOk 	:= .T.
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B12" .And. PLSALIASEX("B12") .and. !lCobCoPart
			// Apenas para pagamento.
			If !lCobCoPart		
				DbSelectArea("BB8")
				BB8->(DBSetOrder(1))
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)

					DbSelectArea("B12")
					B12->(DbSetOrder(1))
					If B12->(DbSeek(xFilial("B12")+cCodInt+BB8->BB8_EST))
			
						While !B12->( Eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+BB8->BB8_EST
							
							If PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)														
								// Trata amarração com a nova tabela de preço.
								If B12->(FieldPos("B12_TABPRE")) > 0 .and. !Empty(B12->B12_TABPRE)
							
									__XaRetTabPre := Eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B12',cEspec,cCodUnd)
										
									If __XaRetTabPre[1]
										// Altera o valor da referencia do procedimento.
										// So considera o porte neste nivel se existir valor de US aqui tmb.
										If __XaRetTabPre[2][18] > 0
											//porte B23_PORTAN
											nPorte := __XaRetTabPre[2][18]
											
											//valor B28_VALOR
											nVlrPARea := __XaRetTabPre[2][25]  
											
											If Len(__XaRetTabPre[2]) > 23
												nBanda	:= __XaRetTabPre[2][24]
											Endif											
										Endif
									Endif
								Endif
							Endif
							// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
							if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
								cAlias  := "B12"
								lOk 	:= .T.
								Exit
							Endif							
							B12->( dbSkip() )
						Enddo
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B13" .And. PLSALIASEX("B13") .And. !lCobCoPart
			If !lCobCoPart		// Apenas para pagamento.
				DbSelectArea("BB8")
				BB8->(DBSetOrder(1))
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
						
					// Depois localiza o municipio com vigencia ativa.
	   				DbSelectArea("B13")
					B13->(DbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
					If B13->(DbSeek(xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)))
					
						While !B13->( Eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)
													
							If PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)																
								// Trata amarração com a nova tabela de preço.
								If B13->(FieldPos("B13_TABPRE")) > 0 .and. !Empty(B13->B13_TABPRE)
									__XaRetTabPre := Eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B13',cEspec,cCodUnd)
									
									If __XaRetTabPre[1]
										// Altera o valor da referencia do procedimento.
										// So considera o porte neste nivel se existir valor de US aqui tmb.
										If __XaRetTabPre[2][18] > 0
											//porte B23_PORTAN
											nPorte := __XaRetTabPre[2][18]
											
											//valor B28_VALOR
											nVlrPARea := __XaRetTabPre[2][25]  
											
											If Len(__XaRetTabPre[2]) > 23
												nBanda	:= __XaRetTabPre[2][24]
											Endif												
										Endif
									Endif
								Endif
							EndIf
							// Encontrou, finaliza!							
							if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
								cAlias := "B13"        								
								lOk := .T.
								Exit
							Endif					     	
		                    B13->( dbSkip() )
		     			Enddo
		     		Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B30" .And. PLSALIASEX("B30") .and. !lCobCoPart
			If B30->(MsSeek(xFilial("B30")+cCodRda+cCodInt+cCodPla+cVersao))
				While !B30->( Eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO ==;
					cCodRda+cCodInt+cCodPla+cVersao
					
					// Verifica se a parametrização esta ativa e se esta vigente.
					If B30->B30_ATIVO <> "0" .AND. PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
						
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := ""
						If B30->(FieldPos("B30_TABPRE")) > 0 .and. B30->(FieldPos("B30_TABREC")) > 0
							cTabVlr := Iif(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
						Endif
						
						If !Empty(cTabVlr)
							__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B30',cEspec,cCodUnd)
							If __XaRetTabPre[1]
								// Altera o valor da referencia do procedimento.
								// So considera o porte neste nivel se existir valor de US aqui tmb.
								If __XaRetTabPre[2][18] > 0
									//Porte B23_PORTAN
									nPorte := __XaRetTabPre[2][18]
									
									//valor B28_VALOR
									nVlrPARea := __XaRetTabPre[2][25]  
									
									If Len(__XaRetTabPre[2]) > 23
										nBanda	:= __XaRetTabPre[2][24]
									Endif									
								Endif
							Endif
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
						cAlias 	:= "B30"
						lOk 	:= .T.
						Exit
					Endif
					B30->( dbSkip() )
				Enddo
			Endif
			     
		ElseIf aOrdensNiv[nForNiv] $ "B29" .And. PLSALIASEX("B29") .and. !lCobCoPart
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
			B29->(DbSetOrder(1))
			If B29->(MsSeek(xFilial("B29")+cCodRDA+cCodInt))
				While !B29->( Eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
					// Faz a analize da vigencia.
					If PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
						// Trata amarração com a nova tabela de preço/valorização.
						If !Empty(B29->B29_TABPRE)
							__XaRetTabPre := Eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B29',cEspec,cCodUnd)
							If __XaRetTabPre[1]
								// Altera o valor da referencia do procedimento.
								// So considera o porte neste nivel se existir valor de US aqui tmb.
								If __XaRetTabPre[2][18] > 0
									//Porte B23_PORTAN
									nPorte := __XaRetTabPre[2][18]
									
									//valor B28_VALOR
									nVlrPARea := __XaRetTabPre[2][25]  
									
									If Len(__XaRetTabPre[2]) > 23
										nBanda	:= __XaRetTabPre[2][24]
									Endif									
								Endif
							Endif
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
						cAlias 	:= "B29"
						lOk 	:= .T.
						Exit
					Endif
					B29->( dbSkip() )
				Enddo
			Endif			                             
			
		ElseIf aOrdensNiv[nForNiv] $ "B24" .and. PLSALIASEX("B24") .and. !lCobCoPart  //Apenas para pagamento.
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
			aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
			
			// Processa todas as tabelas de preço do prestador.
			For nTab := 1 To Len(aTabs)
				// Trata amarração com a nova tabela de preço/valorização.
				If !Empty(aTabs[nTab])
					__XaRetTabPre := Eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B24',cEspec,cCodUnd)
					If __XaRetTabPre[1]
						// Altera o valor da referencia do procedimento.
						// So considera o porte neste nivel se existir valor de US aqui tmb.
						If __XaRetTabPre[2][18] > 0
							//Porte B23_PORTAN
							nPorte := __XaRetTabPre[2][18]
							
							//valor B28_VALOR
							nVlrPARea := __XaRetTabPre[2][25]  
							
							If Len(__XaRetTabPre[2]) > 23
								nBanda	:= __XaRetTabPre[2][24]
							Endif							
						Endif
					Endif
				Endif
				// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.				
				if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
					cAlias 	:= "B24"
					lOk 	:= .T.
					Exit
				Endif
			Next
			
		ElseIf aOrdensNiv[nForNiv] $ "B85" .and. PLSALIASEX("B62") .AND. PLSALIASEX("B85") .and. !lCobCoPart
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico no nivel de Local de RDA x Associacao.						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			B62->(DbSetOrder(1))
			If B62->(MsSeek(xFilial("B62")+cCodRDA+cCodInt))
				
				While !B62->( Eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					
					// Faz a analize da vigencia.
					If PLSINTVAL("B62","B62_DTVGIN","B62_DTVGFI",dDatAnalise)
						B85->( dbSetOrder(01) )
						If B85->( dbSeek(xFilial("B85")+B62->B62_ASSCLA) )
							
							While !B85->( Eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
								// Faz a analize da vigencia.
								If PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
									// Tratamento da nova amarração com a tabela de preço/valorização.
									If !Empty(B85->B85_TABPRE)
										__XaRetTabPre := Eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B85',cEspec,cCodUnd)
										If __XaRetTabPre[1]
											// Altera o valor da referencia do procedimento.
											// So considera o porte neste nivel se existir valor de US aqui tmb.
											If __XaRetTabPre[2][18] > 0

												//Porte B23_PORTAN
												nPorte := __XaRetTabPre[2][18]
												
												//valor B28_VALOR
												nVlrPARea := __XaRetTabPre[2][25]  
												
												If Len(__XaRetTabPre[2]) > 23
													nBanda	:= __XaRetTabPre[2][24]
												Endif												
											Endif
										Endif
									Endif
								Endif
								// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
								if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
									cAlias 	:= "B85"
									lOk		:= .T.
									Exit
								endIf
								B85->( dbSkip() )
							Enddo
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					If lOk
						Exit
					Endif
					B62->( dbSkip() )
				Enddo
			Endif                                                                         
			
		ElseIf aOrdensNiv[nForNiv] $ "BCK"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ BCK - RDA X Local Atend X U.S por Unidade            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BCK->(DbSetOrder(1))                               `
			If BCK->(MsSeek(xFilial("BCK")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodUnd))
			 	While !BCK->(Eof())
	      	   		IF EMPTY(BCK->BCK_VIGFIN) .Or. BCK->BCK_VIGFIN >= dDataBase
						lOk       := .T.
						nVlrPA    := BCK->BCK_US
						cAlias    := "BCK" 
						EXIT
					Endif	
      				BCK->(DbSkip())                                   	 
  		 		Enddo    
			Endif
			
		ElseIf aOrdensNiv[nForNiv] $ "BS9"

			If ( PLSALIASEX("BS9") ) .And. ( ! lReembolso )
				If cTipoUsr == "2"
			
					cSql := "SELECT * FROM "+RetSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
					cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
					cSql += "AND BS9_CODUNI = '"+cCodUnd+"' "
					cSql += "AND D_E_L_E_T_ = ' '"
					PlsQuery(cSql, "TRBBS9")				
				
					While !TRBBS9->( Eof() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)				
							If BS9->( FieldPos("BS9_TABPRE") ) > 0 .and. !lCobCoPart .and. !Empty(BS9->BS9_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre, BS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BS9',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Altera o valor da referencia do procedimento.
									// So considera o porte neste nivel se existir valor de US aqui tmb.
									If __XaRetTabPre[2][18] > 0
										//Porte B23_PORTAN
										nPorte := __XaRetTabPre[2][18]
										
										//valor B28_VALOR
										nVlrPARea := __XaRetTabPre[2][25]  
										
										If Len(__XaRetTabPre[2]) > 23
											nBanda	:= __XaRetTabPre[2][24]
										Endif										
									Endif
								Endif
							Endif
						Endif
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						if (nPorte > 0 .and. nPorte <> nPorteOri) .or. nVlrPARea > 0
							cAlias 	:= "BS9"
							lOk 	:= .T.
							Exit
						Endif
						
						TRBBS9->( dbSkip() )
					Enddo
					TRBBS9->( dbCloseArea() )
				Endif
			Endif			
		Endif
		// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.		
		If lOk
			Exit
		Endif
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BKF - Porte Anestesico...                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! lOK
		// Se estiver tudo certo e o porte tenha sido diferenciado na tabela de preço, o sistema ira considera-lo.
		If nPorte > 0
			nRef := nPorte
		
		Elseif nPorte == 0	.and. !lCobCoPart	// Nao encontrou o porte nos niveis de tabela de preço.
			If lZeraTudo						// Nao eh pra valorizar nada.
				nRef := 0
			Endif
		Endif
		
		cSQL := "SELECT BKF_COEFIC, BKF_VLRREA "
		
		If  BKF->( FieldPos("BKF_VIGINI") ) > 0 .And. BKF->( FieldPos("BKF_VIGFIN") ) > 0
			cSQL += ", BKF_VIGINI, BKF_VIGFIN "
		Endif		
		
		cSQL += " FROM " + RetSQLName("BKF")+" WHERE "
		cSQL += "BKF_FILIAL = '"+xFilial("BKF")+"' AND "
		cSQL += "BKF_CODINT = '"+cCodInt+"' AND "
		cSQL += "BKF_CODTAB = '"+cCodTab+"' AND "
		
		If ValType(BKF->BKF_SEQPOR) == "C"
			cSQL += "BKF_SEQPOR = '"+StrZero(nRef,1)+"' AND "
		Else
			cSQL += "BKF_SEQPOR = "+Str(nRef,13,4)+" AND "
		Endif
		cSQL += "D_E_L_E_T_ = ''"
		
		PLSQuery(cSQL,"PLSTrbPA")
		
		If PLSTrbPA->(Eof())
			lOK := .F.
		Else
			// Novo Tratamento de vigencia.
			If  BKF->( FieldPos("BKF_VIGINI") ) > 0 .And. BKF->( FieldPos("BKF_VIGFIN") ) > 0
						
				While !PLSTrbPA->(Eof())
					If PLSINTVAL("PLSTrbPA",'BKF_VIGINI','BKF_VIGFIN',dDatAnalise)
						lOk       := .T.
						nVlrPA    := PLSTrbPA->BKF_COEFIC
						nVlrPARea := PLSTrbPA->BKF_VLRREA  
					Endif
			
					PLSTrbPA->( dbSkip() )
				Enddo
			Else			
				lOk       := .T.
				nVlrPA    := PLSTrbPA->BKF_COEFIC
				nVlrPARea := PLSTrbPA->BKF_VLRREA  
			Endif
		Endif
		
		PLSTrbPA->(DbCloseArea())
	Else
		If lZeraTudo 
			lOk       := .F.
			nVlrPA    := 0
			nVlrPARea := 0
		Endif		
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Testa se achou valores parametrizados...             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! lOK
		PLSPOSGLO(PLSINTPAD(),__aCdCri036[1],__aCdCri036[2])
		cCodCri := __aCdCri036[1]
		cMsg    := cCodCri+" - "+PLSBCTDESC()
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`ÄÄ¿
		//³ Realiza o calculo...                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lOk       := .T.
		If nVlrPARea == 0
			If cConsFt == "1"
				nUSPA 		:= PLSRETPA(cCodInt,cAno,cMes,aRet,cCodEmp,cCodRDA,cCodLoc,cCdProduto,cVrProduto,cEspec,aVlBloq,paramixb)
				nVlrPAAcu 	:= ((nVlrPA*nUSPA)*nFatMul)*nQtd
			Else
				nUSPA 		:= PLSRETPA(cCodInt,cAno,cMes,aRet,cCodEmp,cCodRDA,cCodLoc,cCdProduto,cVrProduto,cEspec,aVlBloq,paramixb)
				nVlrPAAcu 	:= (nVlrPA*nUSPA)*nQtd
			Endif
			
			If cConsBd == "1" .And. nBanda > 0 .and. !Empty(cPorteMed)
				nVlrPAAcu := (nVlrPAAcu*nBanda)/100
			Endif
			
			If Empty(cAlias) .and. nVlrPAAcu > 0
				cAlias := "BKF"   
			Elseif !Empty(cAlias) .and. nVlrPAAcu == 0
				cAlias := "" // Ocorreu problemas na apuração.
			Endif
			aadd(aRetPA,{round(nVlrPA,2),cAlias,nUSPA,round(nVlrPAAcu,2),0,nFatMul,"Vlr.PA",0,nBanda,cConsBd,'0'})
		Else
			If cConsFt == "1"
				nVlrPAAcu := (nVlrPARea*nFatMul)*nQtd
			Else
				nVlrPAAcu := nVlrPARea*nQtd
			Endif
			
			If cConsBd == "1" .And. nBanda > 0
				nVlrPAAcu := (nVlrPAAcu*nBanda)/100
			Endif

			If Empty(cAlias) .and. nVlrPAAcu > 0
				cAlias    := "BKF"
			Endif			
			aadd(aRetPA,{round(nVlrPARea,2),cAlias,round(nRef,2),round(nVlrPAAcu,2),0,nFatMul,"Vlr.PA",0,nBanda,cConsBd,'0'})
		Endif
	Endif
	
	If lOK .And. Len(aRetPA) > 0 .And. ExistBlock("PLSVLRPA")
		aRetPto := ExecBlock("PLSVLRPA",.F.,.F.,{aRetPA[1,4],nBanda,cConsBd,cAno,cMes,lCobCoPart,dDatAnalise,cCodPro,cCodPad,cEspec,;
		cCodUnd,cCdProduto,cCodRDA,cCodLoc,cCodTab,cCodInt,nRef,aRetPA,cOpeOri,cConsFt,cCodInt,;
		aRet,cCodEmp,cVrProduto,aVlBloq,nFatMul,nQtd,lOK,cAlias,cMsg})
		
		If aRetPto[1]
			//aqui eu soh mudo o valor base
			aRetPA[1,4] := aRetPto[2]
			If Len(aRetPto) >= 3 .and. valtype(aRetPto[3]) == 'A'
				lOK	   := aRetPto[3][1]
				cAlias := aRetPto[3][2]
				cMsg   := aRetPto[3][3]
				aRetPA := aClone(aRetPto[3,4])
			Endif
		Endif
	Endif
	
	If ExistBlock("PLCVLRPA") 
		
		if Len(aRetPA) == 0
			pParam1 := 0
			pParam2 := {}			
		else
			pParam1 := aRetPA[1,4]
			pParam2 := aRetPA		
		endif
		
		aRetPto := ExecBlock("PLCVLRPA",.F.,.F.,{	pParam1,nBanda,cConsBd,cAno,cMes,lCobCoPart,dDatAnalise,cCodPro,cCodPad,cEspec,;
													cCodUnd,cCdProduto,cCodRDA,cCodLoc,cCodTab,cCodInt,nRef,pParam2,cOpeOri,cConsFt,cCodInt,;
													aRet,cCodEmp,cVrProduto,aVlBloq,nFatMul,nQtd,lOK,cAlias,cMsg})
		
		If aRetPto[1]
			//aqui eu soh mudo o valor base
						
			If Len(aRetPto) >= 3 .and. valtype(aRetPto[3]) == 'A'
				lOK	   := aRetPto[3][1]
				If lOK
					cCodCri := ""
				EndIf
				cAlias := aRetPto[3][2]
				cMsg   := aRetPto[3][3]
				aRetPA := aClone(aRetPto[3,4])
			Endif			
		Endif		
	Endif
	
	
	
	
	aRetFunc := {lOK,cMsg,cCodCri,aRetPA}
Endif   



Return(aRetFunc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETVFIL ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o valor do filme                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Daher		³08/12/05|	    | Tratamento do filme no BGH				   |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETVFIL(paramixb,lObsoleto)
LOCAL nQtd       := paramixb[1]
LOCAL cCodInt    := paramixb[6]
LOCAL dDatAnalise:= paramixb[4]   
LOCAL nRef       := paramixb[2]
LOCAL cCodEmp    := IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
LOCAL cConEmp    := IIF(Len(paramixb[19])>0, paramixb[19,9], "")
LOCAL cVerCon    := IIF(Len(paramixb[19])>0, paramixb[19,39], "")
LOCAL cSubCon    := IIF(Len(paramixb[19])>0, paramixb[19,41], "")
LOCAL cVerSub    := IIF(Len(paramixb[19])>0, paramixb[19,42], "")
LOCAL nFatMul    := paramixb[20]
LOCAL cConsFt    := paramixb[21]
LOCAL cTipoUsr   := IIF(Len(paramixb[19])>0, paramixb[19,8], "")
LOCAL lCobCoPart := paramixb[25]   
LOCAL cCodRDA    := paramixb[5]
LOCAL cCodLoc    := paramixb[7]                  
LOCAL cCodPla    := IIF(Len(paramixb[19])>0, paramixb[19,11], "")
LOCAL cCodUnd    := paramixb[35]
LOCAL cCodPad    := paramixb[9]
LOCAL cCodPro    := paramixb[10]
LOCAL cEspec     := paramixb[13]
LOCAL cVersao     := IIF(Len(paramixb[19])>0, paramixb[19][12], "")
LOCAL cSQL 
LOCAL lOK        := .F.
LOCAL nVlrFil    := 0
LOCAL cCodCri
LOCAL cMsg                                     
LOCAL cAlias
LOCAL aRetFil    := {}
LOCAL nDesconto  := 0
LOCAL nAcrescimo := 0
LOCAL nForBE9    := 1
LOCAL nForBC0
LOCAL cChave                                      
LOCAL cCodAux    := ""
LOCAL aNiveis    := PLSESPNIV(cCodPad)
LOCAL nNiveis    := (aNiveis[1]+1)                                        
LOCAL lFound 	 := .F.
LOCAL nVlrFilCalc:= 0
LOCAL aRetInt    := {}
LOCAL lInterc    := .F.
LOCAL cOpeInt    := ""
LOCAL cREGGOP    := IIF(Len(paramixb[19])>0, paramixb[19,63], "")
LOCAL cGRUOPE    := IIF(Len(paramixb[19])>0, paramixb[19,64], "")
LOCAL cOpeOri	 := IIF(Len(paramixb[19])>0, paramixb[19,45], "")
LOCAL cModPag	 := paramixb[15]
LOCAL cCdProduto := IIF(Len(paramixb[19])>0, paramixb[19,11], "")
LOCAL nVlrApr	 := paramixb[17]
LOCAL nUSEspec	 := paramixb[22]
LOCAL cRegPag	 := paramixb[44]                                             
LOCAL cRegCob	 := paramixb[45]                                             
LOCAL cRegAte	 := paramixb[30]                                             
LOCAL cSeqRel	 := ""
LOCAL cTabVlr 	 := ""
LOCAL cCodTab    := paramixb[8]
LOCAL cConsBd    := paramixb[38]  
LOCAL cTipPre    := paramixb[18]  
LOCAL cTabPre 	 := ""
LOCAL lTabEsp 	 := .F.
LOCAL nBmb 		 := 0
LOCAL cAuxTipPre := ""
LOCAL nFor 		 := 0
LOCAL nForNiv 	 := 0
LOCAL aOrdensNiv := {}
LOCAL nBanda	 := 0
LOCAL nTab		 := 0
LOCAL __XaRetTabPre	:= {.F.,{}}
Local lFoundTab := .F.         
LOCAL cFinAte  	 := paramixb[47]
LOCAL lReembolso := paramixb[36]
LOCAL cMes       := paramixb[11]
LOCAL cAno       := paramixb[12]
LOCAL lZeraTudo := (GetNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.

DEFAULT lObsoleto := .F.

If ExistBlock("PLSFIATE")
   cFinAte := ExecBlock("PLSFIATE",.F.,.F.,{cFinAte})
EndIf

//procura por desconto na rda x local x especialidade x plano x procedimento
SIX->(DbSetOrder(1))
If ! SIX->(MsSeek("BE92"))
   BE9->(DbSetOrder(1))
   BE9->(MsSeek(xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPla+cCodPad+cCodPro)) 
Else    
	For nForBE9 := 1 To nNiveis
		If nForBE9 == 1                         
			cCodAux := cCodPro
		 	cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPla+cCodPad+cCodPro
		Else
			cCodAux := Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])
		 	cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBE9-1),3]
		  	cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPla+cCodPad+cCodAux
		Endif
		
		BE9->(DbSetOrder(nForBE9))
		BE9->(MsSeek(cChave))
		
		If BE9->(Found())
			lFound := .T.
		 	Exit
		Else
			If ExistBlock("PLSBE9SK")
		 		If ExecBlock("PLSBE9SK",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCodPla,cCodPad,cCodAux,nForBE9})
		   			lFound := .T.
		      		Exit
		        Endif
		   	Endif      
		Endif   
	Next
Endif   
              
If lFound .And. BE9->BE9_PERDES > 0
   nDesconto := BE9->BE9_PERDES            
Endif                               
          
If ExistBlock("PLBE9FIL")
	aBE9Fil    := ExecBlock("PLBE9FIL",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCodPla,cCodPad,cCodPro,nDesconto,nAcrescimo})
	nDesconto  := aBE9Fil[1]
	nAcrescimo := aBE9Fil[2]
Endif                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ procura por desconto/acrescimo na rda x local x especialidade 		 |
//| x procedimento...													 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFound := .F.
For nForBC0 := 1 To nNiveis
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento Grupo,Subitem,Item...									 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	 	
    If nForBC0 == 1
       cChave  := xFilial("BC0")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPad+cCodPro
    Else
       cCodAux := Subs(cCodPro,aNiveis[2,(nForBC0-1),1],aNiveis[2,(nForBC0-1),2])
       cCodAux := cCodAux+Space(Len(BC0->BC0_CDNV01)-Len(cCodAux))
       cChave  := xFilial("BC0")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPad+cCodAux
    Endif

    BC0->(DbSetOrder(nForBC0+1))
    If BC0->(MsSeek(cChave))
    
    	If BC0->(FieldPos("BC0_DATBLO")) > 0 .And. !Empty(BC0->BC0_DATBLO) .And. BC0->BC0_DATBLO <= dDatAnalise
      		Loop
        Endif
    
		If nForBC0 <> 1 .And. aNiveis[2,(nForBC0-1),3] <> BC0->BC0_NIVEL
			Loop
		Endif              
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento das vigencias criadas									 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	 
    	If  BC0->(FieldPos("BC0_VIGDE")) > 0 .and. BC0->(FieldPos("BC0_VIGATE")) > 0
    	     
	    	While !BC0->( Eof() ) .And. !lFound .and. BC0->(BC0_FILIAL+BC0_CODIGO+BC0_CODINT+BC0_CODLOC+BC0_CODESP+BC0_CODPAD+BC0_CODOPC) == xFilial("BC0")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCodPad+cCodPro 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Somente seto o flag se a data estiver na vigencia definida			 |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	 	             
				If (empty(BC0->BC0_VIGDE)  .or. BC0->BC0_VIGDE  <= dDatAnalise) .and. (empty(BC0->BC0_VIGATE) .or. BC0->BC0_VIGATE >= dDatAnalise)
					lFound := .t.
					exit
				Endif
				
			BC0->(DbSkip())
       		Enddo
       		
    	Else
    	 	lFound := .T.
    	Endif
    Endif
    //para quando sair do while.   
	If lFound
		Exit
	Endif
Next
              
If lFound .And. BC0->BC0_PERDES > 0 .And. nDesconto == 0
   nDesconto := BC0->BC0_PERDES            
Endif

If lFound .And. BC0->BC0_PERACR > 0 .And. nAcrescimo == 0
   nAcrescimo := BC0->BC0_PERACR
Endif

If ExistBlock("PLBC0FIL")
	aBC0Fil    := ExecBlock("PLBC0FIL",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCodPla,cCodPad,cCodPro,nDesconto,nAcrescimo})
	nDesconto  := aBC0Fil[1]
	nAcrescimo := aBC0Fil[2]
Endif                

/* 
01 - Grupo de Operadora  (BGH)
02 - Subcontrato x filme (BG6)
03 - RDA X Local X Filme (BPI)
04 - Produto X Filme (BF5)
05 - Filme (BP8)

tratamento do filme nos niveis que tratam tabela de preço / valorizacao.
===> Niveis que permitem parametrização da tabela de valorização.

BS0 - Produto X Und X U.S                        
BBI - RDA X Local Atend X Especialidade X Planos...
BMB - Operadora X Tipo de Prestador X U.S

B24 - RDA X Tab Preços Generica			
BC5 - RDA X Tab Precos (Cabecalho)      

B85 - Associacao X Classe X Tabela de Preco
B12 - Estados X Municipios (Estado)		
B13 - Estados X Municipios (Minicipio)	
B30 - RDA X Planos						
*/

If !lOk .and. nVlrFil == 0 .and. nVlrFilCalc == 0  
	aRetInt := PLSINTERC(If(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
	lInterc := aRetInt[1]
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para intercambio adiciona o Alias BGH 		        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInterc			
	aOrdensNiv := {"BGH","BHG","BG6","BPI","BF5","BBI","BC5","BS9","BS0","BMC","BMB","B24","B30","B13","B12","B85","B29"}
Else	
	aOrdensNiv := {"BHG","BG6","BPI","BF5","BBI","BC5","BS9","BS0","BMC","BMB","B24","B30","B13","B12","B85","B29"}
Endif	
If ExistBlock("PLSONVPC")
	aOrdensNiv := ExecBlock("PLSONVPC",.F.,.F.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"2"})
EndIf

lFoundTab := .F.
If !lOk .and. nVlrFil == 0 .and. nVlrFilCalc == 0 // Tripla proteção.
	For nForNiv := 1 To Len(aOrdensNiv)
                                         
		If aOrdensNiv[nForNiv] $ "BGH"
			aRetInt := PLSINTERC(If(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
			lInterc := aRetInt[1]
			cOpeInt := aRetInt[2]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ [00] Grupo de Operadora  (BGH)				         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lInterc .Or. cRegGop == "1"		
				aRetFun := PLSGRUOPE("2",cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSEspec,NIL,cFinate)
	
				cSeqRel := Iif( Len(aRetFun)>13 , aRetFun[14] , "" )
	
				If Len(aRetFun) >= 13 .And. aRetFun[13] > 0
		
					cAlias  := "BGH"
					lOk 	:= .T.
					nVlrFil := aRetFun[13]
				
					If nDesconto > 0
						nVlrFil := nVlrFil - ((nVlrFil*nDesconto)/100)
					Endif
		
					If nAcrescimo > 0
						nVlrFil := nVlrFil + ((nVlrFil*nAcrescimo)/100)
					Endif
					nVlrFilCalc := IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)
				EndIf
			EndIf

		ElseIf aOrdensNiv[nForNiv] $ "BG6" .and. cTipoUsr == "2" .And. PLSALIASEX("BG6")

			BG6->(DbSetOrder(1))
			If BG6->(MsSeek(xFilial("BG6")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub))
		
				While ! BG6->( Eof() ) .And. BG6->(BG6_FILIAL+BG6_CODINT+BG6_CODEMP+BG6_NUMCON+BG6_VERCON+BG6_SUBCON+BG6_VERSUB) == ;
		 									  xFilial("BG6")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub
			
		            If PLSINTVAL("BG6","BG6_DATINI","BG6_DATFIN",dDatAnalise)
				
						If BG6->( FieldPos("BG6_SEQREL") ) > 0
							cSeqRel := BG6->BG6_SEQREL
						EndIf
				
						If !lCobCoPart
							nVlrFil := BG6->BG6_VALFIL
						Else
							If BG6->( FieldPos("BG6_VLRREC") ) > 0
								nVlrFil := BG6->BG6_VLRREC
							Else
								nVlrFil := BG6->BG6_VALFIL
							EndIf
						EndIf
				
						If nDesconto > 0
							nVlrFil := nVlrFil- ((nVlrFil*nDesconto)/100)
						EndIf
				
						If nAcrescimo > 0
							nVlrFil := nVlrFil + ((nVlrFil*nAcrescimo)/100)
						EndIf
				
				If nVlrFil <> 0
					lOK 		:= .T.
					cAlias      := "BG6"
					nVlrFilCalc := IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)
					Exit
				EndIf
			EndIf
			
					BG6->( DbSkip() )
				EndDo
			EndIf
	
		ElseIf aOrdensNiv[nForNiv] $ "BPI"
			BPI->(DbSetOrder(1))
		   	If BPI->(MsSeek(xFilial("BPI")+cCodRda+cCodInt+cCodLoc))
   
	      		While ! BPI->( Eof() ) .And. BPI->(BPI_FILIAL+BPI_CODIGO+BPI_CODINT+BPI_CODLOC) == xFilial("BPI")+cCodRda+cCodInt+cCodLoc
    	  
        		    If PLSINTVAL("BPI","BPI_VIGDE","BPI_VIGATE",dDatAnalise)
               
						If BPI->(FieldPos("BPI_SEQREL")) > 0
					 		cSeqRel := BPI->BPI_SEQREL
					   	EndIf
	               
    		       	nVlrFil := BPI->BPI_VLRFIL

	               	If nDesconto > 0
    		          	nVlrFil := nVlrFil - ((nVlrFil*nDesconto)/100)
	               	EndIf   

    		       	If nAcrescimo > 0
            		  	nVlrFil := nVlrFil + ((nVlrFil*nAcrescimo)/100)
	               	EndIf   

						If nVlrFil <> 0
							lOK 		:= .T.
			   				cAlias  	:= "BPI"
			            	nVlrFilCalc := IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)  
			            Exit
						EndIf
            		EndIf   

				BPI->( DbSkip() )
     			EndDo
   			EndIf

		ElseIf aOrdensNiv[nForNiv] $ "BCK"
			BCK->(DbSetOrder(1))
			If BCK->(MsSeek(xFilial("BCK")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodUnd))
				While ! BPI->( Eof() ) .And. ;
						BCK->(BCK_FILIAL+BCK_CODIGO+BCK_CODINT+BCK_CODLOC+BCK_CODUNI) == xFilial("BCK")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodUnd
		
					If PLSINTVAL("BCK","BCK_VIGINI","BCK_VIGFIN",dDatAnalise)
						nVlrFil := BCK->BCK_US
			
						If nDesconto > 0
							nVlrFil := nVlrFil - ((nVlrFil*nDesconto)/100)
						Endif
			
						If nAcrescimo > 0
							nVlrFil := nVlrFil + ((nVlrFil*nAcrescimo)/100)
						Endif
			
					   If nVlrFil <> 0
							cAlias  := "BCK"
							nVlrFilCalc := IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)
							lOk     := .T.
							Exit
						Endif
					Endif
					BCK->( dbSkip() )
				Enddo
			Endif

		ElseIf aOrdensNiv[nForNiv] $ "BF5"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ [04] - Produto X Filme (BF5)                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If PLSALIASEX("BF5")
				BF5->(DbSetOrder(1))
				If BF5->(MsSeek(xFilial("BF5")+cCodInt+cCodPla))
					While ! BF5->( Eof() ) .And. BF5->(BF5_FILIAL+BF5_CODINT+BF5_CODPRO) == xFilial("BF5")+cCodInt+cCodPla
			
						If PLSINTVAL("BF5","BF5_VIGDE","BF5_VIGATE",dDatAnalise)
				
							If BF5->(FieldPos("BF5_SEQREL")) > 0
								cSeqRel := BF5->BF5_SEQREL
							EndIf
				
							If !lCobCoPart
								nVlrFil := BF5->BF5_VLRFIL
							Else
								nVlrFil := BF5->BF5_VLRFRC
							EndIf
				
							If nDesconto > 0
								nVlrFil := nVlrFil - ((nVlrFil*nDesconto)/100)
							EndIf
				
							If nAcrescimo > 0
								nVlrFil := nVlrFil + ((nVlrFil*nAcrescimo)/100)
							EndIf
				
						   If nVlrFil <> 0
						   		lOK   	:= .T.
				            	cAlias  := "BF5"
				            	nVlrFilCalc := IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)                                                                          
				            	Exit
			            EndIf	
						EndIf
						BF5->( DbSkip() )
					EndDo
				EndIf
			EndIf   

		ElseIf aOrdensNiv[nForNiv] $ "BBI"
			If !lInterc
				BBI->(DbSetOrder(1))
				If BBI->(FieldPos("BBI_ATIVO")) > 0 .and. BBI->(MsSeek(xFilial("BBI")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto))
				
					While !BBI->( Eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO == cCodRDA+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto
						
						// Verifica se a parametrização esta ativa e se esta vigente.
						If BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BBI->(FieldPos("BBI_TABPRE")) > 0 .and. BBI->(FieldPos("BBI_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
							Endif
							
							If !Empty(cTabVlr)
							
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BBI',cEspec,cCodUnd)
								
								If __XaRetTabPre[1]
									// Valor do Filme.
									If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
										nVlrFil := __XaRetTabPre[2][11][3]
									Endif
									
									// Valor da banda da Banda.
									If __XaRetTabPre[2][13] > 0
										nBanda := __XaRetTabPre[2][13]
									Endif
									
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][12] > 0
										nRef := __XaRetTabPre[2][12]
									Endif
								Endif
							Endif
						Endif                      
						
						// Encontrou, finaliza!
						If nVlrFil > 0 .or. nBanda>0
							lOK    := .T.
							cAlias := "BBI"
							Exit
						Endif
						BBI->( dbSkip() )
					Enddo
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BC5"
			
			// Redefine as variaveis de controle
			cTabPre := ""
			lTabEsp := .F.
			
			// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
			BB8->(DBSetOrder(1))
			If  SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .And. ! Empty(BB8->BB8_TABPRE)
				cTabPre := BB8->BB8_TABPRE
				lTabEsp := .T.
			Endif
			
			// Verifica se existe tabela de preço especifica para esta RDA.
			BC5->(DbSetOrder(1))
			If BC5->( MsSeek(xFilial("BC5")+cCodInt+cCodRda+cTabPre) )
				
				// Processa as vigencias.
				While ! BC5->(Eof()) .And. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					// Testa regra de tabela especifica.
					If ( lTabEsp .And. cTabPre == BC5->BC5_CODTAB ) .Or. ( ! lTabEsp )
						
						// Faz a analize da vigencia.
						If PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BC5->(FieldPos("BC5_TABPRE")) > 0 .and. BC5->(FieldPos("BC5_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BC5',cEspec,cCodUnd)
								
								If __XaRetTabPre[1]
									// Valor do Filme.
									If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
										nVlrFil := __XaRetTabPre[2][11][3]
									Endif
									
									// Valor da banda da Banda.
									If __XaRetTabPre[2][13] > 0
										nBanda := __XaRetTabPre[2][13]
									Endif
									
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][12] > 0
										nRef := __XaRetTabPre[2][12]
									Endif
								Endif
							Endif
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.					
					If nVlrFil > 0 .or. nBanda>0
						lOK    := .T.
						cAlias := "BC5"
						Exit
					Endif
					BC5->( dbSkip() )
				Enddo
			Endif                                           
			
		ElseIf aOrdensNiv[nForNiv] $ "BMC" .and. !lCobCoPart			
			nFor := 1
			While ! lOk .And. nFor <= nNiveis
				
				cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE "
				
				If BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0
					cSQL += " , BMC_VIGDE, BMC_VIGATE "
				Endif
				
				If BMC->(FieldPos("BMC_VLUSRE")) > 0
					cSQL += " , BMC_VLUSRE   "
				Endif
				
				If BMC->(FieldPos("BMC_VLRPGA")) > 0
					cSQL += " , BMC_VLRPGA "
				Endif
				
				If BMC->(FieldPos("BMC_BANDA")) > 0
					cSQL += " , BMC_BANDA "
				Endif
				
				cSQL += " FROM "+RetSqlName("BMC")+" WHERE "
				
				cSQL += "BMC_FILIAL = '"+xFilial("BMC")+"' AND "
				cSQL += "BMC_CODINT = '"+cCodInt+"' AND "
				cSQL += "BMC_TIPPRE = '"+cTipPre+"' AND "
				
				If nFor == 1
					cSQL += "BMC_CODPSA = '"+AllTrim(cCodPro)+"' AND "
				Else
					cSQL += "BMC_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BMC_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
				Endif
				cSQL +=  RetSqlName("BMC")+".D_E_L_E_T_ = ''"
				PLSQuery(cSQL,"PLSAUTPDIR")
				
				While ! PLSAUTPDIR->(Eof())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se a vigencia estiver dentro do limite parametrizado...			   |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PLSINTVAL(IIF(BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0,"PLSAUTPDIR","BMC"),"BMC_VIGDE","BMC_VIGATE",dDatAnalise)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  |
						//| padroes, ao contrario verifico a data do campo com a data base da    |
						//| analise                                                              |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						// Tratamento da nova amarração com a tabela de preço/valorização.
						If BMC->(FieldPos("BMC_TABPRE")) > 0 .and. !Empty(PLSAUTPDIR->BMC_TABPRE)
							
							__XaRetTabPre := Eval(__XbRetTabPre, PLSAUTPDIR->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMC',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								// Valor do Filme.
								If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
									nVlrFil := __XaRetTabPre[2][11][3]
								Endif
								
								// Valor da banda da Banda.
								If __XaRetTabPre[2][13] > 0
									nBanda := __XaRetTabPre[2][13]
								Endif
								
								// Altera o valor da referencia do procedimento.
								If __XaRetTabPre[2][12] > 0
									nRef := __XaRetTabPre[2][12]
								Endif
							Endif
						Endif
					Endif   
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					If nVlrFil > 0 .or. nBanda>0
						lOK    := .T.
						cAlias := "BMC"
						Exit
					Endif
					
					PLSAUTPDIR->( dbSkip())
				Enddo
				
				PLSAUTPDIR->(DbCloseArea())
				nFor ++
			Enddo
						
		ElseIf aOrdensNiv[nForNiv] $ "BMB" .and. !lCobCoPart
			For nBmb := 1 To 2
				// Primeiro tenta achar parametrização para o tipo de prestador corrente.
				// Se não achar, tenta achar parametrização generica.
				If nBmb == 1
					cAuxTipPre := cTipPre
				Else
					cAuxTipPre := Space(TamSX3("BMB_TIPPRE")[1])
				Endif
				
				If BMB->(MsSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
					While !BMB->( Eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
						
						// Faz a analize da vigencia.
						If PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
							If BMB->(FieldPos("BMB_TABPRE")) > 0 .and. !Empty(BMB->BMB_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre,BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMB',cEspec,cCodUnd)
								
								If __XaRetTabPre[1]
									// Valor do Filme.
									If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
										nVlrFil := __XaRetTabPre[2][11][3]
									Endif
									
									// Valor da banda da Banda.
									If __XaRetTabPre[2][13] > 0
										nBanda := __XaRetTabPre[2][13]
									Endif
									
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][12] > 0
										nRef := __XaRetTabPre[2][12]
									Endif
								Endif
							Endif
						EndIf
						
						If nVlrFil > 0 .or. nBanda>0
							lOK    := .T.
							cAlias := "BMB"
							// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
							Exit
						Endif
						BMB->( dbSkip() )
					Enddo
				Endif                                                                                  
				
				// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
				If nVlrFil > 0 .or. nBanda>0
					Exit
				Endif
			Next
			
		ElseIf aOrdensNiv[nForNiv] $ "BS0" .and. PLSALIASEX("BS0")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento da diferenciacao da UCO p/ produto X procedimento X unidade|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SIX->(DbSetOrder(1))
			If BS0->(FieldPos("BS0_CODPSA")) > 0 .and. BS0->(FieldPos("BS0_CODPAD")) > 0 .and. SIX->(MsSeek("BS06"))
				
				For nFor := 1 To nNiveis
					If nFor == 1
						cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodPro+cCodUnd
					Else
						cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
						cCodAux := cCodAux+Space(Len(BS0->BS0_CDNV01)-Len(cCodAux))
						cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodAux+cCodUnd
					Endif
					
					BS0->(DbSetOrder(nFor+1))
					If BS0->(MsSeek(cChave))
						If BS0->(FieldPos("BS0_NIVEL")) > 0
							If nFor <> 1 .And. aNiveis[2,(nFor-1),3] <> BS0->BS0_NIVEL
								Loop
							Endif
						Endif
						
						lFlag := .F.
						If BS0->(FieldPos("BS0_VIGDE")) > 0 .And. BS0->(FieldPos("BS0_VIGATE")) > 0
							If nFor == 1
								While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL+BS0_CODPRO+BS0_CODPAD+BS0_CODPSA+AllTrim(BS0_CODUNI)) == cChave
									
									If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. (empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
										lFlag := .T.
										Exit
									Endif
									
									BS0->(DbSkip())
								Enddo
							Else
								cContInd := "BS0->("+BS0->(IndexKey())+")"
								While ! BS0->(Eof()) .And. RTrim((&cContInd)) == cChave
									
									If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. (empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
										lFlag := .T.
										Exit
									Endif
									
									BS0->(DbSkip())
								Enddo
							Endif
						Else
							lFlag := .T.
						Endif
						
						If lFlag
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BS0->(FieldPos("BS0_TABPRE")) > 0 .and. BS0->(FieldPos("BS0_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS0',cEspec,cCodUnd)
								If __XaRetTabPre[1]
									// Valor do Filme.
									If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
										nVlrFil := __XaRetTabPre[2][11][3]
									Endif
									
									// Valor da banda da Banda.
									If __XaRetTabPre[2][13] > 0
										nBanda := __XaRetTabPre[2][13]
									Endif
									
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][12] > 0
										nRef := __XaRetTabPre[2][12]
									Endif
								Endif
							Endif
							
							If nVlrFil > 0 .or. nBanda > 0
								lOk 	:= .T.
								cAlias  := "BS0"
								Exit
							Endif
						Endif
					Endif
				Next
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento da diferenciacao da us por produto X unidade			     |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lFlag := .F.
			BS0->(DbSetOrder(1))
			If GetNewPar("MV_PLBS0UM","1") == "1" .And. BS0->(MsSeek(xFilial("BS0")+cCodInt+cCdProduto+cCodUnd))
				If BS0->(FieldPos("BS0_VIGDE")) > 0 .And. BS0->(FieldPos("BS0_VIGATE")) > 0
				
					While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL + BS0_CODPRO + allTrim(BS0_CODUNI)) == xFilial("BS0")+cCodInt+cCdProduto+allTrim(cCodUnd)
					
						If Empty(BS0->BS0_CODPSA)
						
							If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. (empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
								lFlag := .T.
								Exit
							Endif
						Endif
						BS0->(DbSkip())
					Enddo
				Else
					lFlag := .T.
				Endif
				
				If lFlag
					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := ""
					If BS0->(FieldPos("BS0_TABPRE")) > 0 .and. BS0->(FieldPos("BS0_TABREC")) > 0
						cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
					Endif
					
					If !Empty(cTabVlr)
						__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS0',cEspec,cCodUnd)
						If __XaRetTabPre[1]
							
							// Valor do Filme.
							If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
								nVlrFil := __XaRetTabPre[2][11][3]
							Endif
							
							// Valor da banda da Banda.
							If __XaRetTabPre[2][13] > 0
								nBanda := __XaRetTabPre[2][13]
							Endif
							
							// Altera o valor da referencia do procedimento.
							If __XaRetTabPre[2][12] > 0
								nRef := __XaRetTabPre[2][12]
							Endif
						Endif
					Endif
					
					If nVlrFil > 0 .or. nBanda > 0
						lOk 	:= .T.
						cAlias  := "BS0"
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B12" .And. PLSALIASEX("B12") .and. !lCobCoPart
			If !lCobCoPart		// Apenas para pagamento.
				DbSelectArea("BB8")
				BB8->(DBSetOrder(1))
				
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
				
					DbSelectArea("B12")
					B12->(DbSetOrder(1))
					
					If B12->(DbSeek(xFilial("B12")+cCodInt+BB8->BB8_EST))
						
						While !B12->( Eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+BB8->BB8_EST
						
							If PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)														
						
								// Trata amarração com a nova tabela de preço.
								If B12->(FieldPos("B12_TABPRE")) > 0 .and. !Empty(B12->B12_TABPRE)

									__XaRetTabPre := Eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B12',cEspec,cCodUnd)
										
									If __XaRetTabPre[1]
										// Valor do Filme.
										If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
											nVlrFil := __XaRetTabPre[2][11][3]
										Endif
									
										// Valor da banda da Banda.
										If __XaRetTabPre[2][13] > 0
											nBanda := __XaRetTabPre[2][13]
										Endif
										
										// Altera o valor da referencia do procedimento.
										If __XaRetTabPre[2][12] > 0
											nRef := __XaRetTabPre[2][12]
										Endif
									Endif
								Endif
							Endif   
							If nVlrFil > 0 .or. nBanda > 0
								lOk 	:= .T.
								cAlias  := "B12"
								// Encontrou, finaliza!
								Exit
							Endif												
							
							B12->( dbSkip() )
						Enddo
					Endif
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B13" .And. PLSALIASEX("B13") .And. !lCobCoPart
			If !lCobCoPart		// Apenas para pagamento.
				DbSelectArea("BB8")
				BB8->(DBSetOrder(1))
				If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
				
					// Depois localiza o municipio com vigencia ativa.
	   				DbSelectArea("B13")
					B13->(DbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
					If B13->(DbSeek(xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)) )
					
						While !B13->( Eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)
												
							If PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)	
																										
								// Trata amarração com a nova tabela de preço.
								If B13->(FieldPos("B13_TABPRE")) > 0 .and. !Empty(B13->B13_TABPRE)
								
									__XaRetTabPre := Eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B13',cEspec,cCodUnd)
									If __XaRetTabPre[1]
										// Valor do Filme.
										If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
												nVlrFil := __XaRetTabPre[2][11][3]
										Endif
									
										// Valor da banda da Banda.
										If __XaRetTabPre[2][13] > 0
											nBanda := __XaRetTabPre[2][13]
										Endif
					
										// Altera o valor da referencia do procedimento.
										If __XaRetTabPre[2][12] > 0
											nRef := __XaRetTabPre[2][12]
										Endif
									Endif
								Endif
							Endif
							If nVlrFil > 0 .or. nBanda > 0
								lOK    := .T.
								cAlias := "B13"
					
								// Encontrou, finaliza!
								Exit        
							Endif																		
							B13->( dbSkip() )
						Enddo
					Endif
				Endif
			Endif
			
		ElseIf aOrdensNiv[nForNiv] $ "B30" .And. PLSALIASEX("B30") .and. !lCobCoPart
			If B30->(MsSeek(xFilial("B30")+cCodRda+cCodInt+cCodPla+cVersao))
			
				While !B30->( Eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRda+cCodInt+cCodPla+cVersao
					
					// Verifica se a parametrização esta ativa e se esta vigente.
					If B30->B30_ATIVO <> "0" .AND. PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
						
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := ""
						If B30->(FieldPos("B30_TABPRE")) > 0 .and. B30->(FieldPos("B30_TABREC")) > 0
							cTabVlr := Iif(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
						Endif
						
						If !Empty(cTabVlr)
							__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B30',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								// Valor do Filme.
								If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
									nVlrFil := __XaRetTabPre[2][11][3]
								Endif
								
								// Valor da banda da Banda.
								If __XaRetTabPre[2][13] > 0
									nBanda := __XaRetTabPre[2][13]
								Endif
								
								// Altera o valor da referencia do procedimento.
								If __XaRetTabPre[2][12] > 0
									nRef := __XaRetTabPre[2][12]
								Endif
							Endif
						Endif
					Endif
					If nVlrFil > 0 .or. nBanda > 0
						lOK    := .T.
						cAlias := "B30"
						
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						Exit
					Endif
					B30->( dbSkip() )
				Enddo
			Endif

		ElseIf aOrdensNiv[nForNiv] $ "B29" .And. PLSALIASEX("B29") .and. !lCobCoPart
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
			B29->(DbSetOrder(1))
			If B29->(MsSeek(xFilial("B29")+cCodRDA+cCodInt))
			
				While !B29->( Eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
					// Faz a analize da vigencia.
					If PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)

						// Trata amarração com a nova tabela de preço/valorização.
						If !Empty(B29->B29_TABPRE)
							__XaRetTabPre := Eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B29',cEspec,cCodUnd)

							If __XaRetTabPre[1]
								// Valor do Filme.
								If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
									nVlrFil := __XaRetTabPre[2][11][3]
								Endif
								
								// Valor da banda da Banda.
								If __XaRetTabPre[2][13] > 0
									nBanda := __XaRetTabPre[2][13]
								Endif
								
								// Altera o valor da referencia do procedimento.
								If __XaRetTabPre[2][12] > 0
									nRef := __XaRetTabPre[2][12]
								Endif
							Endif							

						Endif
					Endif

					If nVlrFil > 0 .or. nBanda > 0
						lOK    := .T.
						cAlias := "B29"
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						Exit
					Endif
					B29->( dbSkip() )
				Enddo
			Endif
						
		ElseIf aOrdensNiv[nForNiv] $ "B24" .and. PLSALIASEX("B24") .and. !lCobCoPart  //Apenas para pagamento.
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
			aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
			
			// Processa todas as tabelas de preço do prestador.
			For nTab := 1 To Len(aTabs)
				// Trata amarração com a nova tabela de preço/valorização.
				If !Empty(aTabs[nTab])
					__XaRetTabPre := Eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B24',cEspec,cCodUnd)
					
					If __XaRetTabPre[1]
						// Valor do Filme.
						If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
							nVlrFil := __XaRetTabPre[2][11][3]
						Endif
						
						// Valor da banda da Banda.
						If __XaRetTabPre[2][13] > 0
							nBanda := __XaRetTabPre[2][13]
						Endif
						
						// Altera o valor da referencia do procedimento.
						If __XaRetTabPre[2][12] > 0
							nRef := __XaRetTabPre[2][12]
						Endif
					Endif
				Endif
				
				If nVlrFil > 0 .or. nBanda > 0
					lOK    := .T.
					cAlias := "B24"
					
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					Exit
				Endif
			Next
			
		ElseIf aOrdensNiv[nForNiv] $ "B85" .and. PLSALIASEX("B62") .AND. PLSALIASEX("B85") .and. !lCobCoPart
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico no nivel de Local de RDA x Associacao.						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			B62->(DbSetOrder(1))
			If B62->(MsSeek(xFilial("B62")+cCodRDA+cCodInt))
				
				While !B62->( Eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					
					// Faz a analize da vigencia.
					If PLSINTVAL("B62","B62_DTVGIN","B62_DTVGFI",dDatAnalise)
						B85->( dbSetOrder(01) )
						If B85->( dbSeek(xFilial("B85")+B62->B62_ASSCLA) )
							
							While !B85->( Eof() ) .And. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
								// Faz a analize da vigencia.
								If PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
									// Tratamento da nova amarração com a tabela de preço/valorização.
									If !Empty(B85->B85_TABPRE)
										__XaRetTabPre := Eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B85',cEspec,cCodUnd)

										If __XaRetTabPre[1]
											// Valor do Filme.
											If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
												nVlrFil := __XaRetTabPre[2][11][3]
											Endif
								
											// Valor da banda da Banda.
											If __XaRetTabPre[2][13] > 0
												nBanda := __XaRetTabPre[2][13]
											Endif
								
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][12] > 0
												nRef := __XaRetTabPre[2][12]
											Endif
										Endif
									Endif
								Endif        
								
								If nVlrFil > 0 .or. nBanda > 0
									lOK    := .T.
									cAlias := "B85"
									// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
									Exit
								Endif								
								B85->( dbSkip() )
							Enddo
						Endif
					Endif
					
					If nVlrFil > 0 .or. nBanda > 0
						lOK    := .T.
						cAlias := "B85"
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						Exit
					Endif
					B62->( dbSkip() )
				Enddo
			Endif
		
		ElseIf aOrdensNiv[nForNiv] $ "BS9"

			If ( PLSALIASEX("BS9") ) .And. ( ! lReembolso )
				If cTipoUsr == "2"

					cSql := "SELECT * FROM "+RetSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
					cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
					cSql += "AND BS9_CODUNI = '"+cCodUnd+"' "
					cSql += "AND D_E_L_E_T_ = ' '"
					PlsQuery(cSql, "TRBBS9")				
				
					While !TRBBS9->( Eof() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)	
									
							If BS9->( FieldPos("BS9_TABPRE") ) > 0 .and. !lCobCoPart .and. !Empty(TRBBS9->BS9_TABPRE)
							
								__XaRetTabPre := Eval(__XbRetTabPre,TRBBS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS9',cEspec,cCodUnd)
							
								If __XaRetTabPre[1]
								
									// Valor do Filme.
									If Len(__XaRetTabPre[2][11]) > 0 .and. __XaRetTabPre[2][11][3] > 0
										nVlrFil := __XaRetTabPre[2][11][3]
									Endif
								
									// Valor da banda da Banda.
									If __XaRetTabPre[2][13] > 0
										nBanda := __XaRetTabPre[2][13]
									Endif
								
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][12] > 0
										nRef := __XaRetTabPre[2][12]
									Endif
								Endif
							Endif
						Endif
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						If nVlrFil > 0 .or. nBanda > 0
							lOK    := .T.
							cAlias := "BS9"
							Exit
						Endif
						TRBBS9->( dbSkip() )
					Enddo
					TRBBS9->( dbCloseArea() )
				Endif
			Endif		
		Endif
		
		If nVlrFil > 0 .or. nBanda > 0
			// Calcula o filme utilizando a formula padrao da funcao PLSRETVFIL().
			nVlrFilCalc 	:= IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)
			
			// Aplica a banda.
			// cConsBd = Considera Banda ? - Este parametro vem do cadastro de unidades de medida de saude (BD3).
			If cConsBd == "1" .And. nBanda > 0
				nVlrFilCalc := (nVlrFilCalc * nBanda)/100
			Endif
			
			// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
			Exit
		Endif
	Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao encontrar tabela de preço e valor de filme em lugar nenhum, busca na tabela de filme. 
//  Este é o nivel mais generico para filme (BP8)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lOK
	If (!lCobCoPart .and. !lZeraTudo) .or. lCobCoPart
		cSQL := "SELECT BP8_VLRFIL,BP8_VLRREC FROM "+RetSQLName("BP8")+" WHERE "
		cSQL += "BP8_FILIAL = '"+xFilial("BP8")+"' AND "
		cSQL += "BP8_CODINT = '"+cCodInt+"' AND "
		
		If !Empty(cSeqRel) .And. BP8->( FieldPos("BP8_SEQFIL") ) > 0
			cSQL += " BP8_SEQFIL = '"+cSeqRel+"' AND "
		Else
			cSQL += " ( ('"+Dtos( dDatAnalise ) +"' BETWEEN BP8_VIGDE AND BP8_VIGATE) OR BP8_VIGATE = '')  AND "
		EndIf
		cSQL += " D_E_L_E_T_ = '' "
		
		PLSQuery(cSQL,"PLSTrbM2")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ While												³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !PLSTrbM2->( Eof() )
			
			If !lCobCoPart
				nVlrFil := PLSTrbM2->BP8_VLRFIL
			Else
				If BP8->(FieldPos("BP8_VLRREC")) > 0
					nVlrFil := PLSTrbM2->BP8_VLRREC
				Else
					nVlrFil := PLSTrbM2->BP8_VLRFIL
				EndIf
			EndIf
			
			If nDesconto > 0
				nVlrFil := nVlrFil - ((nVlrFil*nDesconto)/100)
			EndIf
			
			If nAcrescimo > 0
				nVlrFil := nVlrFil + ((nVlrFil*nAcrescimo)/100)
			EndIf
			
			If nVlrFil <> 0
				lOK     		:= .T.
				cAlias  		:= "BP8"
				nVlrFilCalc 	:= IF(cConsFt=="1",((nVlrFil*nRef)*nFatMul)*nQtd,(nVlrFil*nRef)*nQtd)
			EndIf
		EndIf
		
		PLSTrbM2->( DbCloseArea() )
	EndIf
Endif

If ExistBlock("PLSALTM2")
   aRetPtoEnt := ExecBlock("PLSALTM2",.F.,.F.,{nRef,cAlias,lOK,nVlrFil,nVlrFilCalc,cCodRda,cCodInt,cCodLoc,cEspec,;
   cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad,nQtd,lReembolso,nFatMul,cConsFt})

   nVlrFilCalc	:= aRetPtoEnt[1]
   nVlrFil		:= aRetPtoEnt[2]   
   cAlias  		:= aRetPtoEnt[3]
   
   If !lOK .And. (nVlrFil > 0 .or. nVlrFilCalc > 0)
   	lOK := .T.
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ [Nao achou em nivel nenhum...                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lOK
   PLSPOSGLO(PLSINTPAD(),__aCdCri030[1],__aCdCri030[2])
   cCodCri := __aCdCri030[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   lOK := .F.
EndIf   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ [11] - utilizou horario especial ?									 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AaDd(aRetFil,{round(nRef,2),cAlias,round(nVlrFil,2),round(nVlrFilCalc,2),0,nFatMul,"Vr.Fil",0,0,"0",'0',nRef})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao														 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {lOK,cMsg,cCodCri,aRetFil} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETVREA ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o valor em real                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETVREA(paramixb,lObsoleto)
LOCAL aRetGruOpe 	:= {}
local nI				:= 0
LOCAL nQtd       	:= paramixb[1]
LOCAL nRef       	:= paramixb[2]
LOCAL dDatAnalise	:= paramixb[4]
LOCAL nVlrApr    	:= paramixb[17]
LOCAL nFatMul    	:= paramixb[20]   
LOCAL cConsFt    	:= paramixb[21]
LOCAL aRetRea    	:= {}
LOCAL cAlias     	:= "BD4"
LOCAL cMsg       	:= ""
LOCAL cCodCri    	:= ""
LOCAL lOk        	:= .F.         
LOCAL nRefOri    	:= nRef
LOCAL aRetTabPre
LOCAL aRdas      	:= paramixb[34]                                     
LOCAL cCodInt    	:= paramixb[6]         
LOCAL cCodRDA    	:= paramixb[5]
LOCAL cCodPad    	:= paramixb[9]
LOCAL cCodPro    	:= paramixb[10]
LOCAL cModPag    	:= paramixb[15]
LOCAL cPadInt    	:= paramixb[29]                                     
LOCAL cCdProduto 	:= IIF(Len(paramixb[19])>0, paramixb[19,11], "")
LOCAL cCodEsp	 		:= paramixb[13]
LOCAL cOpeOri    	:= IIF(Len(paramixb[19])>0, paramixb[19,45], "")
LOCAL cTipPre    	:= paramixb[18]  
LOCAL lInterc    
LOCAL cOpeInt                                                
LOCAL cREGGOP    	:= IIF(Len(paramixb[19])>0, paramixb[19,63], "")
LOCAL cGRUOPE    	:= IIF(Len(paramixb[19])>0, paramixb[19,64], "")
LOCAL aNiveis    	:= PLSESPNIV(cCodPad)
LOCAL nNiveis    	:= (aNiveis[1]+1)     
LOCAL cEspec     	:= paramixb[13]
LOCAL cCodUnd    	:= paramixb[35]
LOCAL lCobCoPart 	:= paramixb[25]           
LOCAL cCodLoc    	:= paramixb[7]
LOCAL cTipo      	:= If(!lCobCoPart,"2","1")
LOCAL nOrdBAU    	:= BAU->(IndexOrd())
LOCAL nRecBAU    	:= BAU->(Recno())
LOCAL nVlrAprPag 	:= paramixb[41]
LOCAL cSubEsp    	:= paramixb[14] 
LOCAL cCodTab    	:= paramixb[8]
LOCAL aRetPtoEnt 	:= {}
LOCAL cRegAte    	:= paramixb[30]
LOCAL lInformada
LOCAL nPos                      
LOCAL lFlag			:= .F.
LOCAL aRetInt      
LOCAL nPrTxPag                         
LOCAL nForBE9   		:= 1
LOCAL nForBC0   		:= 1
LOCAL nForBMC 		:= 1       
LOCAL nForBMG   		:= 1
LOCAL cNameBE9  		:= BE9->(RetSqlName("BE9"))
LOCAL cNameBC0  		:= BC0->(RetSqlName("BC0"))
LOCAL cNameBMG		:= BMG->(RetSqlName("BMG"))
LOCAL nDesconto 		:= 0     
LOCAL nAcrescimo		:= 0
LOCAL aComEve   		:= paramixb[43]
LOCAL cRegPag			:= paramixb[44]
LOCAL cRegCob			:= paramixb[45]
LOCAL aPacote	  		:= paramixb[46]
LOCAL lReembolso  	:= paramixb[36]  
LOCAL cFinAte	  		:= Iif(Len(paramixb)>= 47,paramixb[47],"")
LOCAL lBE9_VIGDE  	:= BE9->(FieldPos("BE9_VIGDE")) > 0 
LOCAL lBE9_VIGATE 	:= BE9->(FieldPos("BE9_VIGATE")) > 0
LOCAL lBE9_PERACR 	:= BE9->(FieldPos("BE9_PERACR")) > 0
LOCAL lBE9_VLRECT 	:= BE9->(FieldPos("BE9_VLRECT")) > 0
LOCAL lBC0_VIGDE  	:= BC0->(FieldPos("BC0_VIGDE")) > 0
LOCAL lBC0_VIGATE 	:= BC0->(FieldPos("BC0_VIGATE")) > 0
LOCAL lBC0_DATBLO 	:= BC0->(FieldPos("BC0_DATBLO")) > 0
LOCAL lBC0_PERACR 	:= BC0->(FieldPos("BC0_PERACR")) > 0
LOCAL cTipoUsr   	:= IIF(Len(paramixb[19])>0, paramixb[19,8], "")
LOCAL cConEmp    	:= IIF(Len(paramixb[19])>0, paramixb[19,9], "")
LOCAL cVerCon    	:= IIF(Len(paramixb[19])>0, paramixb[19,39], "")
LOCAL cSubCon    	:= IIF(Len(paramixb[19])>0,paramixb[19,41], "")
LOCAL cVerSub    	:= IIF(Len(paramixb[19])>0, paramixb[19,42], "")
LOCAL cCodEmp    	:= IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],5,4), "")
LOCAL cPorteMed  	:= paramixb[39]
LOCAL lPorteMed  	:= ! Empty(cPorteMed)
LOCAL cRdaEdi       := IIF(len(paramixb)>49,paramixb[50],"") 
LOCAL nAux		    := 0
Local nBanda 		:= 0
Local lVlrapr		:= .F.
LOCAL aVigAtu		:= {}
LOCAL dVigIniOri	:= CtoD("")
LOCAL dVigFimOri	:= CtoD("")
LOCAL aReturn		:= {}
LOCAL aVigAtu    := {} //Array que vai guardar a dataDe e dataAte referemte a vigencia do nivel que achar o valor
LOCAL lGet:= .F.
LOCAL lHabThasMap		:=  GetNewPar("MV_PLTHMP",.F.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
LOCAL lReaprov      := GetNewPar("MV_PLSREAP",.F.) == .T.    
LOCAL aRetReaprov
LOCAL cMes          := paramixb[11]
LOCAL cAno          := paramixb[12]
LOCAL dDatPro	    := IIF(len(paramixb)>=40,paramixb[40],"") 
LOCAL cCodPla    	:= IIF(Len(paramixb[19])>0,paramixb[19,11],"")


DEFAULT lObsoleto	:= .f.

If lHabThasMap
	//Recupera a variavel que esta definida no plsa498
	__oRETRea := PRetoRetRea()
	cChavePar := AllTrim(Str(nQtd))	
	cChavePar += AllTrim(Str(nRef))	
	//cChavePar += dDatAnalise	
	cChavePar += AllTrim(Str(nVlrApr))	
	cChavePar += AllTrim(Str(nFatMul))	
	cChavePar += cConsFt	
	PlArrToS(aRdas,@cChavePar)
	cChavePar += cCodInt	
	cChavePar += cCodRDA	
	cChavePar += cCodPad	
	cChavePar += cCodPro	
	cChavePar += cModPag	
	cChavePar += cPadInt	
	cChavePar += cCdProduto	
	cChavePar += cCodEsp		
	cChavePar += cOpeOri	
	cChavePar += cTipPre	
	cChavePar += cREGGOP	
	cChavePar += cGRUOPE	
	cChavePar += cEspec	
	cChavePar += cCodUnd	
	cChavePar += Iif(lCobCoPart,'1','0')	
	cChavePar += cCodLoc	
	cChavePar += AllTrim(Str(nVlrAprPag))	
	cChavePar += cSubEsp	
	cChavePar += cCodTab	
	cChavePar += cRegAte	
	cChavePar += cRegPag		
	cChavePar += cRegCob		
	PlArrToS(aPacote,@cChavePar)		
	cChavePar += Iif(lReembolso,'1','0')
	cChavePar += cFinAte		
	cChavePar += cTipoUsr	
	cChavePar += cConEmp	
	cChavePar += cVerCon	
	cChavePar += cSubCon	
	cChavePar += cVerSub	
	cChavePar += cCodEmp	
	cChavePar += cPorteMed	
	cChavePar += cRdaEdi
	
	//Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no Get
	cChavePar := MD5( cChavePar, 2 )
	
	lGet := __oRETRea:Get(cChavePar,aReturn)
Endif
//Se lGet for .T. significa que já encontrou valor anteriormente, agora preciso ver se com a data a atual a vigencia eh a mesma
If lGet 

	iF Len(aReturn) >= 5 .And. Len(aReturn[5]) > 0
		/*
		aReturn[5] - Retorna a vigencia utilziada anteriormente, sendo:
		aReturn[5][1]- Alias da tabela
		aReturn[5][2]- Vigencia Inicial
		aReturn[5][3]- Vigencia Final  
		*/
		If ! ( ( Empty(aReturn[5][2]) .Or.  aReturn[5][2] <= dDatAnalise) .And.;  //dataDe
			   ( Empty(aReturn[5][3]) .Or.  aReturn[5][3] >= dDatAnalise) )		  //dataAte
			 //Se a data da analise nao estiver dentro da vigencia encontrada enteriormente, preciso calcular de novo
			 lGet:= .F.	
			 aReturn := {}  
		EndIf
	Else
		lGet:= .F.
		aReturn	:= {}
	EndIf 

EndIf


If !lGet
	//Vou precisar da vigencia da composicao caso o nivel seja o BD4
	If (nPcCodUnd :=  aScan(aComEve,{|x| x[1] == cCodUnd }) ) > 0 
		dVigIniOri := aComEve[nPcCodUnd][20]
		dVigFimOri := aComEve[nPcCodUnd][21]
	EndIf
	nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })
	If nPos > 0
		nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
	ElseIf nFatMul == 0 	
		nFatMul := 1
	EndIf
	
	aRetInt := PLSINTERC(If(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
	lInterc := aRetInt[1]
	cOpeInt := aRetInt[2]  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Se for pagamento e o valor apresentado padrao do bd6 for zero,       |
	//| procurar tambem no aRdas que agora tambem tem o valor apresentado do |
	//| BD7                                                                  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If nVlrApr == 0
	   nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })
	       
	   If nPos == 0
	      nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(PLSA720VND(cCodUnd)) })
	   Endif
	       
	   If nPos > 0 
	      If Len(aRdas[nPos]) >= 7
	         If ! lCobCoPart
	            If aRdas[nPos,7] > 0
	               nVlrApr    := aRdas[nPos,7] //Valor apresentado do BD7 (BD7_VLRAPR)
	            Endif   
	         Else
	            If aRdas[nPos,7] > 0
	               nVlrAprPag := aRdas[nPos,7] //Valor apresentado do BD7 (BD7_VLRAPR)
	            Endif   
	         Endif   
	      Endif
	   Endif       
	Endif
	                 
	
	lInformada := PlMudForCa(cCodUnd,nVlrApr,lInterc,cTipPre,nVlrAprPag,lCobCoPart,cOpeOri,cCodPad,cCodPro,cCodEmp,cCodLoc,cAno,cMes) // Diz se eh informada ou calculada.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Se for uma unidade informada, for uma cobranca de CO e o valor       |
	//| apresentado para cobranca for zero porem existe valor apr            |
	//| de pagamento este sera o valor base de cobranca...                   |         
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If lInformada .And. lCobCoPart .And. nVlrApr == 0 .And. nVlrAprPag > 0
	   nVlrApr    := nVlrAprPag
	Endif
	
	If lInformada
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Antes de tudo eu valorizo o pacote									 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aPacote) >= 4 .and. aPacote[1] > 0
			nRef 	:= aPacote[1]*nQtd
			cAlias	:= "B43"
			lOK		:= .T.
		Else
			If cConsFt == "1"
				If nVlrApr > 0
					nRef := (nVlrApr*nFatMul)*nQtd
				Endif
			Else
				if lInterc .And. nVlrApr > 0 .And. ! lCobCoPart .And. cTipPre == GetNewPar("MV_PLSTPIN","OPE")
				
					aRetFun := PLSGRUOPE("2",BAU->BAU_CODOPE,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cCodEsp,"",cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),NIL,NIL,cFinAte)
					nPrTxPag := aRetFun[4]
				
					If nPrTxPag > 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//| aqui eu aplico a taxa para pegar o valor liquido depois aplico a taxa novamente para     |
					//| pegar o valor da taxa em real depois retiro isso do va'lor bruto (apr+taxa apr) para     |
					//| chegar ao valor apresentado de fato sem a taxa - daher                                   |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nRef := ( nVlrApr - ( ( (nVlrApr-(nVlrApr*nPrTxPag/100) ) )  * (nPrTxPag/100) )  ) * nQtd
					Else
						nRef := (nVlrApr)*nQtd
					Endif
				
				elseIf nVlrApr > 0
					nRef := (nVlrApr)*nQtd
				Endif
			Endif
			lOK := .T.
		Endif	
	Else
	
	    If lReaprov 
	       aRetReaprov := PLSReaVal("RETREA",cCodRda,Subs(cCodLoc,1,3),cCodEsp,cCodPad,AllTrim(cCodPro),cCodUnd,nil,cAno,cMes,nFatMul,dDatPro,cCodPla)
           nRef        := aRetReaprov[1]  
           cAlias      := aRetReaprov[3] 
         
           If nRef == 0
	 	     lReaprov := .F.
 		   Else 
             lReaprov := .T.
		     lOK      := .T.
		     nRef     := nRef*nQtd
 		   Endif		 
        Endif	

	    If ! lReaprov 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Antes de tudo eu valorizo o pacote									 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aPacote) >= 4 .and. aPacote[1] > 0
			nRef := aPacote[1]*nQtd
			cAlias := "B43"
			lOK := .T.
		Endif
		
		If lInterc .and. !lOK
			aRetGruOpe := PLSGRUOPE(cTipo,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,;
									cCodUnd,cCdProduto,nVlrApr,NIL,NIL,NIL,cFinAte,cCodRda,cRdaEdi) 
			
			If aRetGruOpe[7]
				If     aRetGruOpe[3] > 0
					nRef := aRetGruOpe[3]*nQtd
					cAlias := aRetGruOpe[6]
					lOK := .T.
				Endif
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//| (BE9) RDA X Local X Espec X Plano X Procedimento		                
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		While ! lOK .And. nForBE9 <= nNiveis
			cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBE9+" WHERE "
			cSQL += "BE9_FILIAL = '"+xFilial("BE9")+"' AND "
			cSQL += "BE9_CODIGO = '"+cCodRdA+"' AND "
			cSQL += "BE9_CODINT = '"+cCodInt+"' AND "
			cSQL += "BE9_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
			cSQL += "BE9_CODESP = '"+cEspec+"' AND "
			cSQL += "BE9_CODPLA = '"+cCdProduto+"' AND "
			cSQL += "BE9_CODPAD = '"+cCodPad+"' AND "
			
			If nForBE9 == 1
				cSQL += "BE9_CODPRO = '"+AllTrim(cCodPro)+"' AND "
			Else
				cSQL += "BE9_CDNV0"+StrZero(nForBE9-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])+"' AND "
				cSQL += "BE9_NIVEL = '"+aNiveis[2,(nForBE9-1),3]+"' AND "
			Endif
			If lBE9_VIGDE .and. lBE9_VIGATE
				cSQL += "( '"+dtos(dDatAnalise)+"' >= BE9_VIGDE  OR BE9_VIGDE = '' ) AND "
				cSQL += "( '"+dtos(dDatAnalise)+"' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
			Endif
			cSQL +=  cNameBE9+".D_E_L_E_T_ = ''"
			
			PLSQuery(cSQL,"PLSAUTPDIR")
			
			If ! PLSAUTPDIR->(Eof())
				BE9->(DbGoTo(PLSAUTPDIR->(REC)))
				If !lCobCoPart
					If BE9->BE9_VALREA > 0
						nRef 	:= BE9->BE9_VALREA*nQtd
						cAlias	:= "BE9"
						lOK 	:= .T.
					Endif
					
					If nDesconto == 0 .And. BE9->BE9_PERDES > 0
						nDesconto := BE9->BE9_PERDES
					Endif
					
					If lBE9_PERACR
						If nAcrescimo == 0 .And. BE9->BE9_PERACR > 0
							nAcrescimo := BE9->BE9_PERACR
						Endif
					Endif
					
				Else
					If lBE9_VLRECT .and. BE9->BE9_VLRECT > 0
						nRef := BE9->BE9_VLRECT*nQtd
						cAlias := "BE9"
						lOK := .T.
					Endif
					
					If nDesconto == 0 .And. BE9->BE9_PERDES > 0
						nDesconto := BE9->BE9_PERDES
					Endif
					
					If lBE9_PERACR
						If nAcrescimo == 0 .And. BE9->BE9_PERACR > 0
							nAcrescimo := BE9->BE9_PERACR
						Endif
					Endif
				Endif
				If Existblock("PLSREA01")
					aRetREA01 := Execblock("PLSREA01",.f.,.f.,{aComEve,nRef,cCodUnd})
					nRef      := aRetREA01[1]
				Endif
			Endif
			PLSAUTPDIR->(DbCloseArea())
			nForBE9 ++
		Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ BC0 - RDA X Local Atend X Especialidade X Procedimentos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While ! lOk .And. nForBC0 <= nNiveis
			
			cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBC0+" WHERE "
			cSQL += "BC0_FILIAL = '"+xFilial("BC0")+"' AND "
			cSQL += "BC0_CODIGO = '"+cCodRdA+"' AND "
			cSQL += "BC0_CODINT = '"+cCodInt+"' AND "
			cSQL += "BC0_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
			cSQL += "BC0_CODESP = '"+cEspec+"' AND "
			cSQL += "BC0_CODTAB = '"+cCodTab+"' AND "
			cSQL += "BC0_CODPAD = '"+cCodPad+"' AND "
			
			If nForBC0 == 1
				cSQL += "BC0_CODOPC = '"+AllTrim(cCodPro)+"' AND "
			Else
				cSQL += "BC0_CDNV0"+StrZero(nForBC0-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBC0-1),1],aNiveis[2,(nForBC0-1),2])+"' AND "
				cSQL += "BC0_NIVEL = '"+aNiveis[2,(nForBC0-1),3]+"' AND "
			Endif
			
			If lBC0_VIGDE .and. lBC0_VIGATE
				cSQL += "( '"+dtos(dDatAnalise)+"' >= BC0_VIGDE  OR BC0_VIGDE = '' ) AND "
				cSQL += "( '"+dtos(dDatAnalise)+"' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
			Endif  
			
			If lBC0_DATBLO
		       cSQL += "(BC0_DATBLO = ''  OR BC0_DATBLO > '"+dtos(dDatAnalise)+"' ) AND "
			Endif
			               
			cSQL +=  cNameBC0+".D_E_L_E_T_ = ''"
			
			PLSQuery(cSQL,"PLSAUTPDIR")
			
			
			If ! PLSAUTPDIR->(Eof())
				BC0->(DbGoTo(PLSAUTPDIR->(REC)))
				If !lCobCoPart
					If BC0->BC0_VALREA > 0
						nRef := BC0->BC0_VALREA*nQtd
						cAlias := "BC0"
						aVigAtu	  := {cAlias, BC0->BC0_VIGATE, BC0->BC0_VIGATE }
						lOK := .T.
					Endif
					
					If nDesconto == 0 .And. BC0->BC0_PERDES > 0
						nDesconto := BC0->BC0_PERDES
					Endif
					
					If lBC0_PERACR
						If nAcrescimo == 0 .And. BC0->BC0_PERACR > 0
							nAcrescimo := BC0->BC0_PERACR
						Endif
					Endif
				Endif
			Endif
			PLSAUTPDIR->(DbCloseArea())
			nForBC0 ++
		Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//| Nova implementacao... antes de retornar o valor que esta definido na 
		//| referencia da TDE eu vou buscar na RDA X Tabela de Precos            
		//| BC6 e BC5
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If ! lOK
			//Nova implementacao... antes de retornar o valor que esta definido na referencia da TDE eu vou buscar na RDA X Tabela de Precos
			aRetTabPre := PLSTABPRE(cCodInt,cCodRda,"",cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,"",cCodTab,lReembolso) 
			
			If aRetTabPre[1]
				lFlag := .F.
				
				//Pagamento
				If ! lCobCoPart  
					//Pre-Pagamento
					If AllTrim(cModPag) == "1" 
						If aRetTabPre[2,6] > 0
							nRef := aRetTabPre[2,6]*nQtd
							lFlag:= .T.
						Endif
					Else
						If aRetTabPre[2,2] > 0
							nRef := aRetTabPre[2,2]*nQtd
							lFlag:= .T.
						Endif
					Endif
				//Cobranca				
				Else 
					// Pre-Pagamento    '
					If AllTrim(cModPag) == "1" 
						If aRetTabPre[2,8] > 0
							nRef := aRetTabPre[2,8]*nQtd
							lFlag:= .T.
						Endif
					Else
						If aRetTabPre[2,4] > 0
							nRef := aRetTabPre[2,4]*nQtd
							lFlag:= .T.
						Endif
					Endif
				Endif
				
				// Desconto ou Acrescimo
				If Len(aRetTabPre[2]) > 10 .and. nDesconto == 0 .and. aRetTabPre[2,11] > 0
					nDesconto 	:= aRetTabPre[2,11]
				Endif
				
				If Len(aRetTabPre[2]) > 11 .and. nAcrescimo == 0 .and. aRetTabPre[2,12] > 0
					nAcrescimo	:= aRetTabPre[2,12]
				Endif
				
				If lFlag
					cAlias := aRetTabPre[3]
					lOK    := .T.
			            If Len(aRetTabPre)>= 4
			            	aVigAtu	  := {cAlias,aRetTabPre[4][2] ,aRetTabPre[4][3]}
			            EndIf
				Endif
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| nao existia na tabela de precos p essa rda entao o valor e a ref x o |
		//| fator multiplicador..                                                |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! lCobCoPart
			
				nForBMC := 1
				
				While ! lOk .And. nForBMC <= nNiveis
					lFlag := .F.
					cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE "
					
					If BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0
						cSQL += " , BMC_VIGDE, BMC_VIGATE "
					Endif
						
					If BMC->(FieldPos("BMC_VLRPGA")) > 0
						cSQL += " , BMC_VLRPGA "
					Endif
					
					If BMC->(FieldPos("BMC_BANDA")) > 0
						cSQL += " , BMC_BANDA "
					Endif
					
					cSQL += " FROM "+RetSqlName("BMC")+" WHERE "
					cSQL += "BMC_FILIAL = '"+xFilial("BMC")+"' AND "
					cSQL += "BMC_CODINT = '"+cCodInt+"' AND "
					cSQL += "BMC_TIPPRE = '"+cTipPre+"' AND "
					
					If nForBMC == 1
						cSQL += "BMC_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BMC_CDNV0"+StrZero(nForBMC-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBMC-1),1],aNiveis[2,(nForBMC-1),2])+"' AND "
						cSQL += "BMC_NIVEL = '"+aNiveis[2,(nForBMC-1),3]+"' AND "
					Endif
					cSQL +=  RetSqlName("BMC")+".D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					While !PLSAUTPDIR->(Eof())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL( iIf(BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0,"PLSAUTPDIR","BMC"),"BMC_VIGDE","BMC_VIGATE",dDatAnalise)
							
							// Tratamento da nova amarração com a tabela de preço/valorização.
							If Empty(PLSAUTPDIR->BMC_DATDE) .or. (BMC->(FieldPos("BMC_TABPRE")) > 0 .and. !Empty(BMC->BMC_TABPRE))
								
								If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_DATDE)
								
									__XaRetTabPre := Eval(__XbRetTabPre, BMC->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMC',cEspec,cCodUnd)
									
									If __XaRetTabPre[1]
										
										// Valor da US.
										If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nRef	:= __XaRetTabPre[2][8][3]*nQtd
												dVigIni := __XaRetTabPre[2][8][4]
												dVigFim := __XaRetTabPre[2][8][5]
											lFlag	:= .T.
										Endif
									Endif
								Endif
							Else	 
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  |
								//| padroes, ao contrario verifico a data do campo com a data base da    |
								//| analise                                                              |
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If  Empty(PLSAUTPDIR->BMC_DATDE)
									If BMC->(FieldPos("BMC_VLRPAG")) > 0  .and. PLSAUTPDIR->BMC_VLRPAG > 0
										nRef := PLSAUTPDIR->BMC_VLRPAG*nQtd
										lFlag:= .T.
									Endif
								Else
									If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_DATDE)
										If BMC->(FieldPos("BMC_VLRPAG")) > 0 .and. PLSAUTPDIR->BMC_VLRPAG > 0
											nRef := PLSAUTPDIR->BMC_VLRPAG*nQtd
											lFlag:= .T.
										Endif
									Else
										If BMC->(FieldPos("BMC_VLRPGA")) > 0 .and. PLSAUTPDIR->BMC_VLRPGA > 0
											nRef := PLSAUTPDIR->BMC_VLRPGA*nQtd
											lFlag:= .T.
										Endif
									Endif
								Endif
		
								// Desconto - Acrescimo
								If BMC->(FieldPos("BMC_PERDES")) > 0
									If nDesconto == 0 .And. BMC->BMC_PERDES > 0
										nDesconto := BMC->BMC_PERDES
									Endif
								Endif
								If BMC->(FieldPos("BMC_PERACR")) > 0
									If nAcrescimo == 0 .And. BMC->BMC_PERACR > 0
										nAcrescimo := BMC->BMC_PERACR
									Endif
								Endif   	
									dVigIni := PLSAUTPDIR->BMC_DATDE
									dVigFim := CtoD("")
							Endif
						Endif	
						// Encontrou, finaliza!
						If lFlag
							cAlias    := "BMC"
							lOk       := .T.
							aVigAtu	  := {cAlias, dVigIni, dVigFim }
							Exit
						Endif
						
					PLSAUTPDIR->( dbSkip() )
					Enddo    
			
					PLSAUTPDIR->(DbCloseArea())
					// Encontrou, finaliza!
					If lOk
						Exit
					Endif
					
					nForBMC ++
				Enddo
									
		Endif     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ BMG - Emp x Tp Prest x Proc x Pagto
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		While ! lOk .And. nForBMG <= nNiveis
	
			If BMG->(FieldPos("BMG_BANDA")) > 0
				If BMG->(FieldPos("BMG_VLRPGA")) == 0
					cSQL := "SELECT BMG_BANDA,BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "
				Else
					cSQL := "SELECT BMG_BANDA,BMG_VLRPGA, BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "
				Endif
			Else
				If BMG->(FieldPos("BMG_VLRPGA")) == 0
		           cSQL := "SELECT BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "
				Else
		           cSQL := "SELECT BMG_VLRPGA, BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG FROM "+cNameBMG+" WHERE "                       
				Endif
			Endif
						
			cSQL += "BMG_FILIAL = '"+xFilial("BMG")+"' AND "
			cSQL += "BMG_CODINT = '"+cCodInt+"' AND "
			cSQL += "BMG_CODEMP = '"+cCodEmp+"' AND "
			cSQL += "BMG_NUMCON = '"+cConEmp+"' AND "
			cSQL += "BMG_VERCON = '"+cVerCon+"' AND "
			cSQL += "BMG_SUBCON = '"+cSubCon+"' AND "
			cSQL += "BMG_VERSUB = '"+cVerSub+"' AND "
			cSQL += "BMG_TIPPRE = '"+cTipPre+"' AND "
			cSQL += "BMG_CODPAD = '"+cCodPad+"' AND "
						
			If nForBMG == 1
				cSQL += "BMG_CODPSA = '"+AllTrim(cCodPro)+"' AND "
			Else
				cSQL += "BMG_CDNV0"+StrZero(nForBMG-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBMG-1),1],aNiveis[2,(nForBMG-1),2])+"' AND "
				cSQL += "BMG_NIVEL = '"+aNiveis[2,(nForBMG-1),3]+"' AND "
			Endif
						
			cSQL +=  cNameBMG+".D_E_L_E_T_ = ''"
			PLSQuery(cSQL,"PLSAUTPDIR")
						
			If ! PLSAUTPDIR->(Eof())
							
				If Empty(PLSAUTPDIR->BMG_DATDE) .And. PLSAUTPDIR->BMG_VALUS > 0
					nAux := PLSAUTPDIR->BMG_VALUS
				Else
					If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
						nAux := PLSAUTPDIR->BMG_VALUS
					Else
						nAux :=PLSAUTPDIR->BMG_VALUSA
					Endif
				Endif
							
							
				If Empty(PLSAUTPDIR->BMG_DATDE) .And. PLSAUTPDIR->BMG_VLRPAG > 0
						nRef := PLSAUTPDIR->BMG_VLRPAG
				Else
					If dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
						nRef := PLSAUTPDIR->BMG_VLRPAG
					Else
						If BMG->(FieldPos("BMG_VLRPGA")) > 0
							nRef := PLSAUTPDIR->BMG_VLRPGA
						Endif
					Endif
				Endif
							
							
				If PLSAUTPDIR->(FieldPos("BMG_BANDA")) > 0
					nBanda := PLSAUTPDIR->BMG_BANDA
					nBandaRec := 0
				Endif
							
				If nAux > 0 .or. (lPorteMed .and. nBanda>0)
					nVlr      := nAux
					cAlias    := "BMG"
					lOk       := .T.
					aVigAtu	  := {cAlias, PLSAUTPDIR->BMG_DATDE, CtoD("") }
				ElseIf nRef > 0 .or. (lPorteMed .and. nBanda>0)
					cAlias    := "BMG"
					lOk       := .T.
					aVigAtu	  := {cAlias, PLSAUTPDIR->BMG_DATDE, CtoD("") }
				Endif
							
			Endif
						
			PLSAUTPDIR->(DbCloseArea())
			nForBMG ++
		Enddo
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ B29 - Busco na nova tabela de precos
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		 B29->(DbSetOrder(1))
			If !lOk .and. B29->(MsSeek(xFilial("B29")+cCodRda+cCodInt))
			
				While !B29->( Eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRda+cCodInt
				
					// Faz a analize da vigencia.
					If PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
							// Trata amarração com a nova tabela de preço/valorização.
						If !Empty(B29->B29_TABPRE)
							__XaRetTabPre := Eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B29',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								
								// Valor em real para pagamento                       
								If __XaRetTabPre[2][29] > 0  .and. ! lCobCoPart
									nAux := __XaRetTabPre[2][29] * nQtd
								Endif
										
								// Valor em real para recebimento                       
								If __XaRetTabPre[2][30] > 0 .and. lCobCoPart
									nAux := __XaRetTabPre[2][30] * nQtd
								Endif
								
							Endif
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					If nAux > 0 .or. (lPorteMed .and. nBanda>0)
						cAlias :=  "B29"
						nRef 	:= nAux
						lOk       := .T.
						Exit
					Endif
					B29->( dbSkip() )
				Enddo
			Endif	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Busco o valor de referencia da BD4									|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lOk .and. nRefOri > 0
			nRef	:= nRefOri*nQtd
			cAlias	:= "BD4"
			lOK		:= .T.
			aVigAtu	  := {cAlias, dVigIniOri, dVigFimOri }
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Esta definido como calculado, mais nao achou valor em nenhum nivel,  |
		//| entao se tiver apresentado vou considerar ele                        |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BD3->(DbSetOrder(1))
		If !(EmpTy(cCodUnd)) .AND. BD3->(MsSeek(xFilial("BD3")+cCodUnd))
			lVlrapr := IIF(BD3->BD3_TIPVAL == "2", .T., .F.)
		EndIf
		
		If ! lOK .And. nVlrApr > 0 .AND. lVlrapr//para entrar aqui a referencia na TDE tem que estar igual a 0 e Ser unidade do tipo Informada
			nRef   := nVlrApr * nQtd
			lOK    := .T.
			cAlias := "VAP"
		Endif
	
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| procura por descontos no nivel da rda (BCK)							 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BCK->(DbSetOrder(1))
	If nDesconto == 0
		If BCK->(MsSeek(xFilial("BCK")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cCodUnd)) .And. BCK->BCK_DESCON > 0
	   		nDesconto := BCK->BCK_DESCON
		Endif
	Endif
	If ExistBlock("PLSALTRE")
	   aRetPtoEnt := ExecBlock("PLSALTRE",.F.,.F.,{nRef,cAlias,lOK,lInformada,cCodRda,cCodInt,cCodLoc,cEspec,cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad})
	
	   nRef    := aRetPtoEnt[1]
	   cAlias  := aRetPtoEnt[2]
	   
	   If !lOK .And. nRef > 0 
	   	lOK := .T.
	   Endif   
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Aplica o desconto se ele existir									 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nDesconto > 0
		nRef := (nRef-(nRef*nDesconto)/100)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Aplica o acrescimo se ele existir									 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nAcrescimo > 0
		nRef := (nRef+(nRef*nAcrescimo)/100)
	Endif
	
    Endif 
	
	//[11] - utilizou horario especial ?
	aadd(aRetRea,{round(nRef,2),cAlias,round(nRef,2),IF(cConsFt=="1" .and. !lInformada ,round(nRef*nFatMul,2),round(nRef,2)),0,nFatMul,GetNewPar("MV_SIMB1","R$"),0,0,"0",'0'})

	aReturn := {lOK,cMsg,cCodCri,aRetRea,aVigAtu}
	If lHabThasMap	
		__oRETRea:Set(cChavePar,aClone(aReturn))
	Endif	
EndIf

Return(aClone(aReturn))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCALRCC  ³ Autor ³ Tulio Cesar          ³ Data ³ 30.08.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o valor em real convertido em CH                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCALRCC(paramixb)
LOCAL nRef         := paramixb[2]
LOCAL cCodInt      := paramixb[6]
LOCAL cMes         := paramixb[11]
LOCAL cAno         := paramixb[12]
LOCAL lOK          := .T.
LOCAL cMsg         := ""
LOCAL cCodCri      := ""
LOCAL aRet         := {lOK,cMsg,cCodCri,{}}
LOCAL nQtdCHConver := 0

BFM->(DBSetOrder(1))
If BFM->(MsSeek(xFilial("BFM")+cCodInt+cAno+cMes)) .And. BFM->BFM_VALRDA > 0
   nQtdCHConver := nRef/BFM->BFM_VALRDA
   paramixb[2]  := nQtdCHConvernRef
   aRet := PLSRETUSNV(paramixb)
Endif


Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETVIN  ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o valor da incidencia                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETVIN(paramixb)
LOCAL nFatMul := paramixb[20]
LOCAL aRetRea := {}
LOCAL cAlias  := "BD4"
LOCAL cMsg    := ""
LOCAL cCodCri := ""
LOCAL lOk     := .T.
//[11] - utilizou horario especial ?
aadd(aRetRea,{0,cAlias,0,0,0,nFatMul,"",0,0,"0",'0'})

Return({lOK,cMsg,cCodCri,aRetRea})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETCRR  ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o valor do CRR                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETCRR(paramixb)
LOCAL nFatMul := paramixb[20]
LOCAL aRetRea := {}
LOCAL cAlias  := "BD4"
LOCAL cMsg    := ""
LOCAL cCodCri := ""
LOCAL lOk     := .T.
LOCAL aRdas	  := paramixb[34]
LOCAL cCodUnd := paramixb[35]

nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })		
If nPos>0
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf	

//[11] - utilizou horario especial ?
aadd(aRetRea,{0,cAlias,0,0,0,nFatMul,"",0,0,"0",'0'})

Return({lOK,cMsg,cCodCri,aRetRea})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETVCR  ³ Autor ³ Tulio Cesar          ³ Data ³ 11.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o valor da CRR                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETVCRN(paramixb)
LOCAL nFatMul 	:= paramixb[20]
LOCAL aRetRea 	:= {}
LOCAL cAlias  	:= "BD4"
LOCAL cMsg    	:= ""
LOCAL cCodCri 	:= ""
LOCAL lOk     	:= .T.
LOCAL aRdas	  	:= paramixb[34]
LOCAL cCodUnd 	:= paramixb[35]

nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })
If nPos>0
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf	

//[11] - utilizou horario especial ?
aadd(aRetRea,{0,cAlias,0,0,0,nFatMul,"",0,0,"0",'0'})

Return({lOK,cMsg,cCodCri,aRetRea})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRETTCR  ³ Autor ³ Tulio Cesar          ³ Data ³ 16.02.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o tempo cirurgico                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±              
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETTCR(paramixb)
LOCAL nQtd       	:= paramixb[1]
LOCAL dDatAnalise 	:= paramixb[4]
LOCAL cCodPad			:= paramixb[9]
LOCAL cCodInt    	:= paramixb[6]
LOCAL cCodTab    	:= paramixb[8]
LOCAL nFatMul    	:= paramixb[20]
LOCAL cConsFt    	:= paramixb[21]
LOCAL nCatHos    	:= paramixb[37]
LOCAL cCodRDA    	:= paramixb[5]
LOCAL cCodLoc    	:= paramixb[7]
LOCAL cEspec     	:= paramixb[13]
LOCAL cCodPro    	:= paramixb[10]
LOCAL cHorPro    	:= paramixb[33]                                     
LOCAL dDatPro    	:= paramixb[40] //mudar aqui
      //data real do evento...
LOCAL cSQL
LOCAL nVlrTCRea  	:= 0
LOCAL nVlrTCAcu  	:= 0
LOCAL lOK                
LOCAL cMsg
LOCAL cCodCri
LOCAL aRetTC     	:= {}
LOCAL nPorteCir  	:= 0
LOCAL cCodProPrin	:= ""
LOCAL cCodPadPrin	:= ""
LOCAL aCodProAcu 	:= paramixb[28]
LOCAL nFor
LOCAL nOrdBR8    	:= BR8->(IndexOrd())
LOCAL nRecBR8    	:= BR8->(Recno())
LOCAL cAlias     	:= ""
LOCAL aRetTabPre
LOCAL cPadInt    	:= paramixb[29]                                     
LOCAL cCdProduto 	:= IIF(Len(paramixb[19])>0, paramixb[19,11], "")
LOCAL cOpeOri    	:= IIF(Len(paramixb[19])>0, paramixb[19,45], "")
LOCAL cModPag    	:= paramixb[15]
LOCAL cCodEmp    	:= IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
LOCAL cEmpNaoCons	:= GetNewPar("MV_PLSENCT","")
LOCAL nForBE9    	:= 1
LOCAL aNiveis    	:= PLSESPNIV(cCodPad)
LOCAL nNiveis    	:= (aNiveis[1]+1)     
LOCAL cChave
LOCAL cCodAux    	:= ""
LOCAL lCobCoPart 	:= paramixb[25]      
LOCAL lFoundBE9  	:= .F.    
LOCAL cNameBE9   	:= BE9->(RetSqlName("BE9"))
LOCAL aRdas	  	 	:= paramixb[34]
LOCAL cCodUnd 	 	:= paramixb[35]
LOCAL lReembolso 	:= paramixb[36]

nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })		
If nPos>0
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf	

If ( Len(aCodProAcu) > 0 ) .And. ( BR8->(FieldPos("BR8_TMPCIR")) > 0 ) .And. ( ! cCodEmp $ cEmpNaoCons ) 
   BR8->(DbSetOrder(1))
   For nFor := 1 To Len(aCodProAcu)
       cCodProPrin := aCodProAcu[nFor,2]
       cCodPadPrin := aCodProAcu[nFor,1]
       
       If dtos(aCodProAcu[nFor,4])+aCodProAcu[nFor,5] == dtos(dDatpro)+cHorPro
          If BR8->(MsSeek(xFilial("BR8")+cCodPadPrin+cCodProPrin)) .And. BR8->BR8_TMPCIR > nPorteCir
             nPorteCir := BR8->BR8_TMPCIR
          Endif   
       Endif   
   Next
   BR8->(DbSetOrder(nOrdBR8))
   BR8->(DbGoTo(nRecBR8))
Endif   

If nCatHos > 0 .And. nPorteCir > 0
   cSQL := "SELECT BTM_COEFIC, BTM_VLRREA FROM "+RetSQLName("BTM")+" WHERE "
   cSQL += "BTM_FILIAL = '"+xFilial("BTM")+"' AND "
   cSQL += "BTM_CODINT = '"+cCodInt+"' AND "
   cSQL += "BTM_CODTAB = '"+cCodTab+"' AND "
   cSQL += "BTM_CATHOS = '"+AllTrim(Str(nCatHos))+"' AND "
   cSQL += "BTM_SEQPOR = "+Alltrim(Str(nPorteCir))+" AND "
   cSQL += "D_E_L_E_T_ = ''"

   PLSQuery(cSQL,"PLSTrbTC")

   If PLSTrbTC->(Eof())
      lOK    := .F.
   Else
      lOk       := .T.
      nVlrTCRea := PLSTrbTC->BTM_VLRREA
      cAlias    := "BTM"
   Endif

   PLSTrbTC->(DbCloseArea())
Endif       

/************************************************************************************************/
//RDA X Local X Especialidade X Produto X Procedimento
If ! lOK
   SIX->(DbSetOrder(1))
   If ! SIX->(MsSeek("BE92"))
      BE9->(DbSetOrder(1))
      BE9->(MsSeek(xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodPro)) 
   Else
   		If  BE9->(FieldPos("BE9_VIGDE")) > 0 .and. BE9->(FieldPos("BE9_VIGATE")) > 0   
	    	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³ Coloca o arquivo em Eof()								  |
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	  	BE9->(DbGoBottom())
	         	BE9->(dbSkip())
	    	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		      //³ ATENCAO !! QUALQUER CRIACAO DE CAMPO NOVO OU NOVA IMPLE-|
		      //| MENTACAO NESTA TABELA DEVE SER FEITO DAQUI PARA BAIXO   ³
		      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	          While ! lFoundBE9 .And. nForBE9 <= nNiveis
	          		cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBE9+" WHERE "
	            		cSQL += "BE9_FILIAL = '"+xFilial("BE9")+"' AND "
	             	cSQL += "BE9_CODIGO = '"+cCodRDA+"' AND "
	              	cSQL += "BE9_CODINT = '"+cCodInt+"' AND "
	               	cSQL += "BE9_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
	               	cSQL += "BE9_CODESP = '"+cEspec+"' AND "
	               	cSQL += "BE9_CODPLA = '"+cCdProduto+"' AND "
	               	cSQL += "BE9_CODPAD = '"+cCodPad+"' AND "
	                       
	                If nForBE9 == 1
	                	cSQL += "BE9_CODPRO = '"+AllTrim(cCodPro)+"' AND "
	                Else
	                	cSQL += "BE9_CDNV0"+StrZero(nForBE9-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])+"' AND "
	                 	cSQL += "BE9_NIVEL = '"+aNiveis[2,(nForBE9-1),3]+"' AND "
	                Endif                                                
	            		   
	                cSQL += "( '"+dtos(dDatAnalise)+"' >= BE9_VIGDE  OR BE9_VIGDE = '' ) AND "
	                cSQL += "( '"+dtos(dDatAnalise)+"' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
	                       
	                cSQL +=  cNameBE9+".D_E_L_E_T_ = ''"
	                       
	                PLSQuery(cSQL,"PLSAUTPDIR")           
	                       
	                If ! PLSAUTPDIR->(Eof())                           
	                	BE9->(DbGoTo(PLSAUTPDIR->(REC)))
	                 	lFoundBE9 := .T.
	                Else
		               	If ExistBlock("PLSBE9SK")
		                	If ExecBlock("PLSBE9SK",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCdProduto,cCodPad,cCodAux,nForBE9})
		                 		Exit
		                   	Endif
		                Endif      
		            Endif
	             	PLSAUTPDIR->(DbCloseArea())
	              	nForBE9 ++
	          Enddo
        Else
		      For nForBE9 := 1 To nNiveis
		          If nForBE9 == 1        
		             cCodAux := cCodPro
		             cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodPro
		          Else
		             cCodAux := Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])
		             cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBE9-1),3]
		             cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodAux
		          Endif
		
		          BE9->(DbSetOrder(nForBE9))
		          BE9->(MsSeek(cChave))
		                     
		          If BE9->(Found())
		             Exit
		          Else
		             If ExistBlock("PLSBE9SK")
		                If ExecBlock("PLSBE9SK",.F.,.F.,{cCodRda,cCodInt,cCodLoc,cEspec,cCdProduto,cCodPad,cCodAux,nForBE9})
		                   Exit
		                Endif
		             Endif      
		          Endif   
		      Next
   		Endif
   Endif   
              
   If ! lCobCoPart 
      If (BE9->(Found()) .or. lFoundBE9) .And. BE9->BE9_ATIVO <> "0" .And. BE9->(FieldPos("BE9_VALREA")) > 0 .And. BE9->BE9_VALREA > 0
         	lOK			:= .T.
     	 	cAlias		:= "BE9"
		 	nVlrTCRea	:= BE9->BE9_VALREA
      Endif
   Else
      If (BE9->(Found()) .or. lFoundBE9) .And. BE9->BE9_ATIVO <> "0" .And. BE9->(FieldPos("BE9_VLRECT")) > 0 .And. BE9->BE9_VLRECT > 0
         lOK			:= .T.
  	     	cAlias		:= "BE9"
		 	nVlrTCRea	:= BE9->BE9_VLRECT
      Endif
   Endif
Endif   
/************************************************************************************************/

//procurar na rda x procedimentos autorizados...
If ! lOK
   BC0->(DbSetOrder(2))
   If BC0->(MsSeek(xFilial("BC0")+cCodRda+cCodInt+cCodLoc+cEspec+cCodPad+cCodPro))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Novo tratamento da vigencia para este nivel							 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
       	If  BC0->(FieldPos("BC0_VIGDE")) > 0 .and. BC0->(FieldPos("BC0_VIGATE")) > 0     
	    	While !BC0->(Eof()) .and. ;
	    		  !lOK .and. ;
	    	      BC0->(BC0_FILIAL+BC0_CODIGO+BC0_CODINT+BC0_CODLOC+BC0_CODESP+BC0_CODPAD+BC0_CODOPC) == xFilial("BC0")+cCodRda+cCodInt+cCodLoc+cEspec+cCodPad+cCodPro 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Somente seto o flag se a data estiver na vigencia definida			 |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ           	 	             
			     If (empty(BC0->BC0_VIGDE)  .or. BC0->BC0_VIGDE  <= dDatAnalise) .and. ;
			         (empty(BC0->BC0_VIGATE) .or. BC0->BC0_VIGATE >= dDatAnalise) 
			         
			        If BC0->(FieldPos("BC0_DATBLO")) > 0 
				         If Empty(BC0->BC0_DATBLO) .Or. BC0->BC0_DATBLO > dDatAnalise
				              lOK       := .T.
						      cAlias    := "BC0"
						      nVlrTCRea := BC0->BC0_VALREA						
	              		Endif
	              	Else
						lOK       := .T.
				        cAlias    := "BC0"
				        nVlrTCRea := BC0->BC0_VALREA	 
				    EndIf
				 EndIf   
				        	
	         	BC0->(DbSkip())
	       	Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ No futuro esse else tem q sair daqui								 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
    	Else
    		If BC0->(FieldPos("BC0_DATBLO")) > 0 
				If Empty(BC0->BC0_DATBLO) .Or. BC0->BC0_DATBLO > dDatAnalise
					lOK       := .T.
					cAlias    := "BC0"
					nVlrTCRea := BC0->BC0_VALREA
		        Endif
	        Else
			  lOK       := .T.
			  cAlias    := "BC0"
			  nVlrTCRea := BC0->BC0_VALREA
			Endif
    	Endif 	
   Endif   
Endif

//procurar na rda x tabela de precos...            
If ! lOK
   aRetTabPre := PLSTABPRE(cCodInt,cCodRda,"",cCodPad,cCodPro,dDatPro,cPadInt,cCdProduto,cOpeOri,cCodLoc,lReembolso)

   If Len(aRetTabPre) > 0
      If aRetTabPre[1] 

         If AllTrim(cModPag) == "1" // Pre-Pagamento
            nVlrTCRea := aRetTabPre[2,6] 
         Else                                
            nVlrTCRea := aRetTabPre[2,2] 
         Endif   

         If nVlrTCRea > 0
            cAlias    := aRetTabPre[3] 
            lOk       := .T.
            If Len(aRetTabPre)>= 4
            	aVigAtu	  := {cAlias,aRetTabPre[4][2] ,aRetTabPre[4][3]}
            EndIf
         Endif   
      Endif   
   Endif
Endif

If ! lOK
   PLSPOSGLO(PLSINTPAD(),__aCdCri063[1],__aCdCri063[2])
   cCodCri := __aCdCri063[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
Else
   lOk	:= .T.
   If cConsFt == "1"
      nVlrTCAcu := (nVlrTCRea*nFatMul)*nQtd
   Else
      nVlrTCAcu := nVlrTCRea*nQtd
   Endif   
   //[11] - utilizou horario especial ?
   aadd(aRetTC,{round(nVlrTCAcu,2),cAlias,round(nVlrTCAcu,2),round(nVlrTCAcu,2),0,nFatMul,"Tmp Cirurgico",0,0,"0",'0'})
Endif          

Return({lOK,cMsg,cCodCri,aRetTC})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCALDP   ³ Autor ³ Tulio Cesar          ³ Data ³ 12.04.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Calcula o Doppler                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRETCDP
LOCAL cCodInt  := paramixb[6]
LOCAL nQtd     := paramixb[1]
LOCAL nRef     := paramixb[2]
LOCAL cProRel  := paramixb[26] 
LOCAL nPrPrRl  := paramixb[27] 
LOCAL nFatMul  := paramixb[20]
LOCAL cConsFt  := paramixb[21]
LOCAL aValAcu  := paramixb[28]                                     
LOCAL cPadInt  := paramixb[29]                                     
LOCAL cRegAte  := paramixb[30]                                     
LOCAL cPadCon  := paramixb[31]                                     
LOCAL cCodPad  := paramixb[9]
LOCAL cCodPro  := paramixb[10]
LOCAL cMes     := paramixb[11]
LOCAL cAno     := paramixb[12]
LOCAL cCodRDA  := paramixb[5]
LOCAL cEspec   := paramixb[13]
LOCAL cSubEsp  := paramixb[14]
LOCAL cCodLoc  := paramixb[7]
LOCAL dDatAnalise  := paramixb[4]
LOCAL aDadUsr  := paramixb[19]
LOCAL nVlrApr  := paramixb[17]
LOCAL aQtdPer  := paramixb[32]                                     
LOCAL cHorPro  := paramixb[33]                                     
LOCAL aRdas    := paramixb[34]                                     
LOCAL cCodUnd  := paramixb[35]
LOCAL aRetDOP  := {}
LOCAL cAlias   := "BD4"
LOCAL cMsg     := ""
LOCAL cCodCri  := ""
LOCAL lOk      := .T.
LOCAL nPos      
LOCAL aVetVal      
LOCAL nValInt  := 0         
LOCAL nValCalc := 0
LOCAL aValorEvR
LOCAL aAux
LOCAL nAux
LOCAL nFor
LOCAL cMVPLSUNCD := GetNewPar("MV_PLSUNCD","FIL")

nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })		
If nPos>0
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf
nPos := Ascan(aValAcu,{ |x| x[1]+x[2] == cCodPad+cProRel })

If nPos > 0 //veio o valor acumulado... e achei ele p o procedimento atual...
	aVetVal  := aValAcu[nPos,3]
   
	aAux := aClone(aVetVal[1])
	For nAux := 1 To Len(aAux) 
		If ! (AllTrim(aAux[nAux,1]) $ cMVPLSUNCD)
			For nFor := 1 To Len(aAux[nAux,5])
				nValInt += aAux[nAux,5,nFor,4]
			Next    
		Endif   
	Next
Endif

nValCalc := (nValInt*nPrPrRl)/100
//[11] - utilizou horario especial ?
aadd(aRetDOP,{round(nValCalc,2),cAlias,round(nPrPrRl,2),round(nValCalc,2),round(nValCalc,2),nFatMul,"%",0,0,"0",'0'})

Return({lOK,cMsg,cCodCri,aRetDOP})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCRIAUND ³ Autor ³ Tulio Cesar          ³ Data ³ 12.04.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Cria unidades de medida p/ pagto...                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCriaUnd()

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"TCR"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "TCR"
   BD3->BD3_DESCRI := "TEMPO CIRURGICO"
   BD3->BD3_UNIDAD := GetNewPar("MV_SIMB1","R$")
   BD3->BD3_RDMAKE := "PLSRETTCR"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 15)
   BD3->(MsUnLock())
Endif               

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"DOP"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "DOP"
   BD3->BD3_DESCRI := "CALCULO DO DOPPLER"
   BD3->BD3_UNIDAD := GetNewPar("MV_SIMB1","R$")
   BD3->BD3_RDMAKE := "PLSCALDP"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 20)
   BD3->(MsUnLock())
Endif               

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"RCC"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "RCC"
   BD3->BD3_DESCRI := GETMV("MV_MOEDA1")+" CONVERTIDO EM CH"
   BD3->BD3_UNIDAD := "CH"
   BD3->BD3_RDMAKE := "PLSCALRCC"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 21)
   BD3->(MsUnLock())
Endif               

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"PPM"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "PPM"
   BD3->BD3_DESCRI := "PORTE PROCEDIMENTOS MEDICOS"
   BD3->BD3_UNIDAD := "HM"
   BD3->BD3_RDMAKE := "PLSRETCH"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 22)
   BD3->(MsUnLock())
ElseIf AllTrim(BD3->BD3_RDMAKE) <>"PLSRETCH"  //Existia casos antigos que estava com PLSRETPPM que foi descontinuado
   BD3->(RecLock("BD3",.F.))   
   BD3->BD3_RDMAKE := "PLSRETCH"
   BD3->(MsUnLock())
Endif               

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"UCO"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "UCO"
   BD3->BD3_DESCRI := "UNIDADE DE CUSTO OPERACIONAL"
   BD3->BD3_UNIDAD := "HM"
   BD3->BD3_RDMAKE := "PLSRETUCO"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 22)
   BD3->(MsUnLock())
Endif               

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"PAP"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "PAP"
   BD3->BD3_DESCRI := "PORTE ANEST. EM PORTE MEDICO"
   BD3->BD3_UNIDAD := "HM"
   BD3->BD3_RDMAKE := "PLSRETPA"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 23)
   BD3->(MsUnLock())
Endif               

BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"INS"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "INS"
   BD3->BD3_DESCRI := "INSTRUMENTADOR"
   BD3->BD3_UNIDAD := "HM"
   BD3->BD3_RDMAKE := "PLCAINSTR"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 31)
   BD3->(MsUnLock())
Endif               
If cPaisLoc == "URU"
	BD3->(DbSetOrder(1))
	If ! BD3->(MsSeek(xFilial("BD3")+"TIM"))
	   BD3->(RecLock("BD3",.T.))
	   BD3->BD3_FILIAL := xFilial("BD3")
	   BD3->BD3_PROPRI := "1"
	   BD3->BD3_CODIGO := "TIM"
	   BD3->BD3_DESCRI := "TIMBRE"
	   BD3->BD3_UNIDAD := "$"
	   BD3->BD3_RDMAKE := "PLSRETCH"
	   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 32)
	   BD3->(MsUnLock())
	Endif               

	BD3->(DbSetOrder(1))
	If ! BD3->(MsSeek(xFilial("BD3")+"PES"))
	   BD3->(RecLock("BD3",.T.))
	   BD3->BD3_FILIAL := xFilial("BD3")
	   BD3->BD3_PROPRI := "1"
	   BD3->BD3_CODIGO := "PES"
	   BD3->BD3_DESCRI := "PESO"
	   BD3->BD3_UNIDAD := "$"
	   BD3->BD3_RDMAKE := "PLSRETCH"
	   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 33)
	   BD3->(MsUnLock())
	Endif
EndIf
BD3->(DbSetOrder(1))
If ! BD3->(MsSeek(xFilial("BD3")+"UNL"))
   BD3->(RecLock("BD3",.T.))
   BD3->BD3_FILIAL := xFilial("BD3")
   BD3->BD3_PROPRI := "1"
   BD3->BD3_CODIGO := "UNL"
   BD3->BD3_DESCRI := "UNIDADE NAO LOCALIZADA"
   BD3->BD3_UNIDAD := "HM"
   BD3->BD3_RDMAKE := "PLSRETPA"
   BD3->BD3_ORDEM  := PLSBD3ORDEM(,, "2", 34)
   BD3->(MsUnLock())
Endif               

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSTABPRE  ³ Autor ³ Tulio Cesar       ³ Data ³ 20.10.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o valor de um evento baseado na tab de preco BC6   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTABPRE(	cCodInt,cCodRda,cTabPre,cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,cFinAte,cCodTab,lReembolso,lBC5)
LOCAL aRetFun := {.F.,{}}
LOCAL cSQL                                                                                                
LOCAL nFor    := 1                     
LOCAL lTabEsp := !Empty(cTabPre)
LOCAL aNiveis := PLSESPNIV(cCodPad)
LOCAL nNiveis := (aNiveis[1]+1)
LOCAL nUSPCO  := 0
LOCAL nVRPCO  := 0
LOCAL nUSRCO  := 0
LOCAL nVRRCO  := 0
LOCAL nUSPPP  := 0
LOCAL nVRPPP  := 0
LOCAL nUSRPP  := 0
LOCAL nVRRPP  := 0
LOCAL aDados  := {}
LOCAL nPos	 := 0
LOCAL nRecno  := 0
LOCAL nBanRe  := 0
LOCAL nBanPa  := 0
LOCAL nUCO	 := 0
LOCAL lContinua	:= .T.
LOCAL nDesconto	:= 0
LOCAL nAcrescimo	:= 0
LOCAL aTabs		:= {}
LOCAL nCnt		:= 1
LOCAL cTabVlr		:= ""
LOCAL nRef		:= 0
LOCAL __XaRetTabPre	:= {.F.,{}}
LOCAL cAlias			:= ""

DEFAULT cPadInt    	:= ""
DEFAULT dDatAnalise	:= dDataBase
DEFAULT cCdProduto 	:= ""
DEFAULT cOpeOri	   	:= ""
DEFAULT cCodLoc		:= ""
DEFAULT cRegAte		:= ""
DEFAULT cFinAte		:= ""
DEFAULT cCodTab		:= ""
DEFAULT lReembolso	:= .F.
default lBC5			:= .t.

If ExistBlock("PLSFIATE")
   cFinAte := ExecBlock("PLSFIATE",.F.,.F.,{cFinAte})
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura no item da tabela...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua
	aDados := {} 
	nFor := 1
	While nFor <= nNiveis .And. lContinua
		
	  If !ExistBlock('PLSSELBC6')
			cSQL := "SELECT BC6_CODACO,BC6_CODPLA,BC6_CODOPE, R_E_C_N_O_ REG "
      Else 
         cSQL := Execblock('PLSSELBC6',.F.,.F.,{cSql})
      Endif      
		
		cSQL += "FROM "+RetSQLName("BC6")+" WHERE "
		cSQL += "BC6_FILIAL = '"+xFilial("BC6")+"' AND "
		cSQL += "BC6_CODINT = '"+cCodInt+"' AND "
		cSQL += "BC6_CODRDA = '"+cCodRDA+"' AND "
		If lTabEsp
			cSQL += "BC6_CODTAB = '"+cTabPre+"' AND "
		Endif
		cSQL += "BC6_CODPAD = '"+cCodPad+"' AND "
		
		If nFor == 1
			cSQL += "BC6_CODPRO = '"+AllTrim(cCodPro)+"' AND "
		Else
			cSQL += "BC6_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
			cSQL += "BC6_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
		Endif
		
		cSQL += " ( "
		cSQL += " ( '"+dtos(dDatAnalise)+"' >= BC6_VIGINI ) AND "
		cSQL += " ( ( '"+dtos(dDatAnalise)+"' <= BC6_VIGFIM OR BC6_VIGFIM = '' ) OR ( BC6_VIGINI = '' AND BC6_VIGFIM = '' ) ) "
		cSQL += " ) AND " 
		
		If ExistBlock('PLSQRYBC6')
			cSQL += Execblock('PLSQRYBC6',.F.,.F.)			
		EndIf 
		
		cSQL += "D_E_L_E_T_ = ''"		
		cSQL += "ORDER BY BC6_FILIAL,BC6_CODACO,BC6_CODPLA"
		
		PLSQuery(cSQL,"PLSTABPRE")
		
		If ! PLSTABPRE->(Eof())
			While ! PLSTABPRE->(Eof())
				aadd(aDados,{AllTrim(PLSTABPRE->BC6_CODACO),PLSTABPRE->BC6_CODPLA,PLSTABPRE->REG,AllTrim(PLSTABPRE->BC6_CODOPE)})
				PLSTABPRE->(DbSkip())
			Enddo
		Endif
		PLSTABPRE->(DbCloseArea())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Plano (preenchido) e Acomodacao (preenchido) e Cod Operadora (preenchido)|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos := Ascan(aDados,{|x| AllTrim(x[1]) == AllTrim(cPadInt) .And. AllTrim(x[2]) == AllTrim(cCdProduto) .And. AllTrim(x[4]) == AllTrim(cOpeOri)})
		If nPos > 0
			nRecno := aDados[nPos,3]
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Plano (preenchido) e Acomodacao (branco) e Cod Operadora (preenchido)	   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nRecno == 0
			nPos := Ascan(aDados,{|x| empty(x[1]) .And. AllTrim(x[2]) == AllTrim(cCdProduto) .And. AllTrim(x[4]) == AllTrim(cOpeOri)})
			If nPos > 0
				nRecno := aDados[nPos,3]
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Plano (branco) e Acomodacao (preenchido) e Cod Operadora (preenchido)    |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nRecno == 0
				nPos := Ascan(aDados,{|x| AllTrim(x[1]) == AllTrim(cPadInt) .And. empty(x[2]) .And. AllTrim(x[4]) == AllTrim(cOpeOri)})
				If nPos > 0
					nRecno := aDados[nPos,3]
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//| Plano (preenchido) e Acomodacao (preenchido) Cod Operadora (branco)      |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nRecno == 0
					nPos := Ascan(aDados,{|x| AllTrim(x[1]) == AllTrim(cPadInt) .And. AllTrim(x[2]) == AllTrim(cCdProduto) .And. empty(x[4]) })
					If nPos > 0
						nRecno := aDados[nPos,3]
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//| Plano (preenchido) e Acomodacao (branco) Cod Operadora (branco)          |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nRecno == 0
						nPos := Ascan(aDados,{|x| empty(x[1]) .And. AllTrim(x[2]) == AllTrim(cCdProduto) .And. empty(x[4]) })
						If nPos > 0
							nRecno := aDados[nPos,3]
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//| Plano (branco) e Acomodacao (preenchido) Cod Operadora (branco)          |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nRecno == 0
							nPos := Ascan(aDados,{|x| AllTrim(x[1]) == AllTrim(cPadInt) .And. empty(x[2]) .And. empty(x[4]) })
							If nPos > 0
								nRecno := aDados[nPos,3]
							Endif
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//| Plano (branco) e Acomodacao (branco) Cod Operadora (preenchido)          |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If nRecno == 0
								nPos := Ascan(aDados,{|x| empty(x[2]) .And. empty(x[1]) .and. AllTrim(x[4]) == AllTrim(cOpeOri)  })
								If nPos > 0
									nRecno := aDados[nPos,3]
								Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//| Plano (branco) e Acomodacao (branco) Cod Operadora (branco)              |
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If nRecno == 0
									nPos := Ascan(aDados,{|x| empty(x[1]) .And. empty(x[2]) .And. empty(x[4]) })
									If nPos > 0
										nRecno := aDados[nPos,3]
									Endif
								Endif
							Endif
						Endif
					Endif
				Endif
			Endif
		Endif
		
		If nRecno > 0
			BC6->(DbGoTo(nRecno))
			nUSPCO  := BC6->BC6_USPCO
			nVRPCO  := BC6->BC6_VRPCO
			nUSRCO  := BC6->BC6_USRCO
			nVRRCO  := BC6->BC6_VRRCO
			nUSPPP  := BC6->BC6_USPPP
			nVRPPP  := BC6->BC6_VRPPP
			nUSRPP  := BC6->BC6_USRPP
			nVRRPP  := BC6->BC6_VRRPP
			nBanRe  := Iif(BC6->(FieldPos("BC6_BANDAR")) > 0,BC6->BC6_BANDAR,0)
			nBanPa  := Iif(BC6->(FieldPos("BC6_BANDAP")) > 0,BC6->BC6_BANDAP,0)
			nUCO	 := Iif(BC6->(FieldPos("BC6_UCO"))	 > 0,BC6->BC6_UCO   ,0)

         If BC6->(FieldPos("BC6_PERDES")) > 0
   				If BC6->BC6_PERDES > 0
	      			nDesconto := BC6->BC6_PERDES
    	     	Endif
    	  	Endif
                    
         If BC6->(FieldPos("BC6_PERACR")) > 0
	        	If BC6->BC6_PERACR > 0
	            	nAcrescimo := BC6->BC6_PERACR
				Endif      
			Endif
			
			cAlias := "BC6"
			aVigAtu	  := {cAlias,BC6->BC6_VIGINI,BC6->BC6_VIGFIM}
			
			aRetFun := {.T.,{nUSPCO,nVRPCO,nUSRCO,nVRRCO,nUSPPP,nVRPPP,nUSRPP,nVRRPP,nBanRe,nBanPa,nDesconto,nAcrescimo,nRef,nUCO,0},cAlias,aVigAtu}
			
			If (nUSPCO+nVRPCO+nUSRCO+nVRRCO+nUSPPP+nVRPPP+nUSRPP+nVRRPP+nBanRe+nBanPa+nUCO) > 0
				lContinua := .f.
			Endif
		Endif
		
		nFor ++
	Enddo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se olha a bc5 tb
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if lBC5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao achou no item procura no cabecalho...                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lContinua          
			// Redefine as variaveis para que sejam atualizadas apenas aquelas que serão necessárias.
			nUSPCO  := 0; nVRPCO  := 0; nUSRCO  := 0
			nVRRCO  := 0; nUSPPP  := 0; nVRPPP  := 0       
			nUSRPP  := 0; nVRRPP  := 0; nBanRe  := 0
			nBanPa  := 0; nUCO	  := 0
			
			BC5->(DbSetOrder(1))
			If BC5->(MsSeek(xFilial("BC5")+cCodInt+cCodRda+IF(lTabEsp,cTabPre,"")))
				While ! BC5->(Eof()) .And. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					If ( lTabEsp .And. cTabPre == BC5->BC5_CODTAB ) .Or. ( ! lTabEsp )
					
						If ( Empty(BC5->BC5_DATINI) .And. Empty(BC5->BC5_DATFIM) ) .Or. ;
							( dtos(dDatAnalise) >= dtos(BC5->BC5_DATINI) .And.;
							( dtos(dDatAnalise) <= dtos(BC5->BC5_DATFIM) .Or. Empty(BC5->BC5_DATFIM) ) )
							                
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							// Determina qual a tabela de preço de acordo com o tipo de calculo (Cobrança/Pagamento)
							If BC5->(FieldPos("BC5_TABPRE")) > 0 .and. BC5->(FieldPos("BC5_TABREC")) > 0 .and. ValType(lCobCoPart) == "L"
								cTabVlr := Iif(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre, cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab) // TODO: Deve tratar tabala de cobranca.
								
								If __XaRetTabPre[1]
								
										// Se obtar em usar a tabela de valorização, nao terá diferenciação de valor entre 
										// pre-pagamento e custo operaciona.
										// Desta forma, o unico valor retornado sera a referencia para pré-pagamento e para
										// custo operacional.
										If lCobCoPart
											If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
												nUSRCO  := __XaRetTabPre[2][8][3]	// Us Receber custod
												nUSRPP  := __XaRetTabPre[2][8][3]	// Us Receber Pre-Pag
											Endif
											If Len(__XaRetTabPre[2]) >= 29
												nVRRCO  := __XaRetTabPre[2][32]							// Valor Receber custo.
												nVRRPP  := __XaRetTabPre[2][30]								// Valor Receber Pre-Pag.
											Endif
											If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0			
												nUCO 	:= __XaRetTabPre[2][14][3]
											Endif	
										Else
											If Len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
												nUSPCO  := __XaRetTabPre[2][8][3]	// Us Pagar custo
											Endif
											If Len(__XaRetTabPre[2]) >= 29
												nVRPCO  := __XaRetTabPre[2][31]							// Valor Pagar custo
												nVRPPP  := __XaRetTabPre[2][29]								// Valor Pagar Pre-Pag.
											Endif
											If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
												nUCO	 := __XaRetTabPre[2][14][3]
											Endif
										Endif
									
									
									// Valor da banda da US.
									If __XaRetTabPre[2][10] > 0
										If lCobCoPart
											nBanRe  := __XaRetTabPre[2][10]
											nBanPa  := 0
										Else
											nBanRe  := 0
											nBanPa  := __XaRetTabPre[2][10]
										Endif
									Endif
		                            
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][9] > 0
										nRef := __XaRetTabPre[2][9]
									Endif
											
									// A tabela de valorização não trata descontos ou acrescimos. Por isso as variaveis são zeradas aqui!							
									nDesconto := 0
									nAcrescimo := 0
								Endif
							Else
								nUSPCO  := BC5->BC5_VPCO	// Us Pagar custo
								nUSRCO  := BC5->BC5_VRCO	// Us Receber custo
								nVRPCO  := 0				// Valor Pagar custo
								nVRRCO  := 0				// Valor Receber custo.
										
								nUSPPP  := BC5->BC5_VPPP// Us Pagar Pre-Pag
								nUSRPP  := BC5->BC5_VRPP	// Us Receber Pre-Pag
								nVRPPP  := 0				// Valor Receber Pre-Pag.
								nVRRPP  := 0				// Valor Receber Pre-Pag.
										
								nBanRe  := Iif(BC5->(FieldPos("BC5_BANDAR")) > 0,BC5->BC5_BANDAR,0)
								nBanPa  := Iif(BC5->(FieldPos("BC5_BANDAP")) > 0,BC5->BC5_BANDAP,0)
								nDesconto := 0
								nAcrescimo := 0
								
								nUCO  := Iif(BC5->(FieldPos("BC5_UCO")) > 0,BC5->BC5_UCO,0)
							Endif
							                                                                                                            
							cAlias := "BC5"
							aVigAtu	  := {cAlias,BC5->BC5_DATINI,BC5->BC5_DATFIM}
							
							aRetFun := {.T.,{nUSPCO,nVRPCO,nUSRCO,nVRRCO,nUSPPP,nVRPPP,nUSRPP,nVRRPP,nBanRe,nBanPa,nDesconto,nAcrescimo,nRef,nUCO,0},cAlias,aVigAtu}
							lContinua := .F.
						Endif
					Endif
					BC5->(DbSkip())
				Enddo
			Endif
		Endif	
	endIf
Endif
                  
// Tratamento personalizado para a tabela de preço.
If ExistBlock("PLSTBRDA")     
	aRetFun := ExecBlock("PLSTBRDA",.F.,.F.,{cCodInt,cCodRda,cTabPre,cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,nUSPCO,nVRPCO,nUSRCO,nVRRCO,nUSPPP,nVRPPP,nUSRPP,nVRRPP,nBanRe,nBanPa,nDesconto,nAcrescimo,cAlias,lReembolso,nRef,cRegAte})		      
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRetFun)     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCALUCO  ³ Autor ³ Tulio Cesar          ³ Data ³ 15.12.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Calcula Unidade de Custo Operacional UCO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCALUCO(paramixb)
LOCAL lOK        := .F.
LOCAL nBanda     := 0
LOCAL nUCO       := 0
LOCAL aRet		 := {}
LOCAL cCodInt    := paramixb[6]         
LOCAL nQtd       := paramixb[1]
LOCAL nRef       := paramixb[2]
LOCAL cMes       := paramixb[11]
LOCAL cOpeOri    := IIF(Len(paramixb[19])>0, paramixb[19,45], "")
LOCAL cAno       := paramixb[12]
LOCAL cConsBd    := paramixb[38]                 
LOCAL lCobCoPart := paramixb[25]      
LOCAL cCodRDA    := paramixb[5]
LOCAL aRetUS     := {}
LOCAL cMsg
LOCAL cCodCri   
LOCAL nVlr       := 0
LOCAL cAlias     := ""
LOCAL nFatMul    := 1
LOCAL nVlrRea    := 0 //sempre zero                      
LOCAL lInterc
LOCAL cOpeInt                                                                 
LOCAL dDatAnalise:= paramixb[4]                                                      
LOCAL cCodPad    := paramixb[9]
LOCAL aNiveis    := PLSESPNIV(cCodPad)
LOCAL nNiveis    := (aNiveis[1]+1)     
LOCAL cCodPro    := paramixb[10]
LOCAL cModPag    := paramixb[15]
LOCAL cEspec     := paramixb[13]                  
LOCAL cCodUnd    := paramixb[35]                              
LOCAL cCdProduto := IIF(Len(paramixb[19])>0, paramixb[19,11], "")
LOCAL nVlrApr    := paramixb[17]                                                 
LOCAL cREGGOP    := IIF(Len(paramixb[19])>0, paramixb[19,63], "")
LOCAL cGRUOPE    := IIF(Len(paramixb[19])>0, paramixb[19,64], "")
LOCAL nUSEspec   := paramixb[22]
LOCAL aRetInt   
LOCAL cRegPag	 := paramixb[44]
LOCAL cRegCob	 := paramixb[45]
LOCAL nValDef	 := 0
LOCAL aRdas		 := paramixb[34]  
LOCAL cFinAte    := Iif(Len(paramixb)>= 47,paramixb[47],"")
LOCAL lReaprov   := GetNewPar("MV_PLSREAP",.F.) == .T.    
LOCAL aRetReaprov               
LOCAL cCodLoc    := paramixb[7]
LOCAL cCodEsp    := paramixb[13]
LOCAL cCodEmp    := IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],atCodEmp[1],atCodEmp[2]),"")
LOCAL dDatPro	 := paramixb[40]
LOCAL cCodPla    	:= IIF(Len(paramixb[19])>0,paramixb[19,11],"")

nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })
If nPos>0
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf	

If lReaprov
   aRetReaprov := PLSReaVal("RETUCO",cCodRda,Subs(cCodLoc,1,3),cCodEsp,cCodPad,AllTrim(cCodPro),cCodUnd,lCobCoPart,cAno,cMes,nFatMul,dDatPro,cCodPla)         
   
   If aRetReaprov[5] > 0
      nRef    := aRetReaprov[4]
      nValDef := nRef
      nVlr    := aRetReaprov[5]
      cAlias  := aRetReaprov[3]
      nVlrRea := nVlr
      If nVlrRea > 0
         lOk     := .T.
      Endif
   Endif                     
Endif
                 
If ! lReaprov .Or. nVlrRea == 0

aRetInt := PLSINTERC(If(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
lInterc := aRetInt[1]
cOpeInt := aRetInt[2]  

If cConsBd <> "0"
	nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,;
                     	 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nUSEspec,paramixb,cFinAte)
Endif                     

aRet := PLSRTUCO(cCodInt,cAno,cMes,cCodRDA,cCodPad,cCodPro,cEspec,cCdProduto,lCobCoPart)

If aRet[1][2] > 0
	// Trata Referencia e Banda vindas da nova tabela de valorizacao.
	If Len(aRet[1]) > 2    
		 // Trata Banda da tabela de preço/valorizacao
		If aRet[1][3] > 0
			nBanda  := aRet[1][3]
		Endif
		
		 // Trata Referencia da tabela de preço/valorizacao
		If aRet[1][4] > 0
			nRef	:= aRet[1][4]
		Endif
	Endif
	nValDef := aRet[1][2]
	lOK     := .T.
	nVlr    := nValDef * nRef * nQtd
	cAlias  := aRet[1][1]
Endif
     
// cConsBd = Considera Banda ? - Este parametro vem do cadastro de unidades de medida de saude (BD3).
If cConsBd == "1" .And. nBanda > 0
   nVlr := (nVlr*nBanda)/100
Endif   
Endif 

If lOK
	//[11] - utilizou horario especial ?
   aadd(aRetUS,{round(nRef,2),cAlias,round(nValDef,2),round(nVlr,2),round(nVlrRea,2),nFatMul,"UCO",0,nBanda,cConsBd,'0',nRef})
Else
   PLSPOSGLO(PLSINTPAD(),__aCdCri034[1],__aCdCri034[2])
   cCodCri := __aCdCri034[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   //[11] - utilizou horario especial ?
   aadd(aRetUS,{0,"",0,0,0,0,"",0,0,"0",'0',0})
Endif

Return({lOK,cMsg,cCodCri,aRetUS,nVlrRea})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSCHMP  º Autor ³ Alexandre Villar   º Data ³ 14/09/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que Retorna o Porte Principal para Valorizacao dos  º±±
±±º          ³ auxiliares.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSCHMP( cCodFun )

Local cRet		:= ""

Default cCodFun	:= "AUX"

If cCodFun == "AUX" //Portes Medicos

	cRet := GetNewPar("MV_PLSCHMP","HM,PPM,HMR")
	
ElseIf cCodFun == "AUA" //Portes Anestesicos

	cRet := GetNewPar("MV_PLSCHMA","PA,PAP,PAR")
	
EndIf

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSVLRPRO ºAutor  ³Microsiga           º Data ³  09/14/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSAHESP(cTrbTpPre,cCodPad,cCodPro)
LOCAL nFor
LOCAL lRet    := .F.
LOCAL aNiveis := PLSESPNIV(cCodPad)
LOCAL nNiveis := (aNiveis[1]+1)     
LOCAL cChave
LOCAL cCodAux  := ""

If PLSALIASEX("BE0")
   For nFor := 1 To nNiveis
       If nFor == 1
          cChave  := xFilial("BE0")+cTrbTpPre+cCodPad+cCodPro
       Else
          cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
          cCodAux := cCodAux+Space(Len(BE0->BE0_CDNV01)-Len(cCodAux))+aNiveis[2,(nFor-1),3]
          cChave  := xFilial("BE0")+cTrbTpPre+cCodPad+cCodAux
       Endif

       BE0->(DbSetOrder(nFor))
       BE0->(MsSeek(cChave))
       
       If BE0->(Found())
          lRet := .T.
          Exit
       Endif   
   Next
Endif       

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PlMudForCa ³ Autor ³ Daher                ³ Data ³ 12.08.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Tranformar uma unidade CALCULADA em INFORMADA				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                            
// a ideia desta funcao eh a seguinte, caso a unidade seja INFORMADA eu pego o apresentado, isso eh o padraozao
// entretanto se a unidade for CALCULADA eu transformo ela em INFORMADA caso seja usuario de intercambio,
// seja um pagamento, o valor apresentado esteja maior q zero e o parametro esteja ativo
Function PlMudForCa(cCodUnd,nVlrApr,lInterc,cTipPre,nVlrAprPag,lCobCoPart,cOpeOri,cCodPad,cCodPro,cCodEmp,cCodLoc,cAno,cMes)
LOCAL nOrdBD3     := BD3->(IndexOrd())
LOCAL nRecBD3 	  := BD3->(Recno())
LOCAL bRest       := { || BD3->(DbSetOrder(nOrdBD3)), BD3->(DbGoTo(nRecBD3)) }
LOCAL lRet 		  := .F.                                      
LOCAL lPtoEntr	  := .F.
Local aCompara	:= {}
DEFAULT nVlrAprPag := 0                                                          
DEFAULT lCobCoPart := .F.
DEFAULT cOpeOri    := PLSINTPAD()
DEFAULT cCodEmp    := ""
       
BD3->(DBSetOrder(1))						
If BD3->(MsSeek(xFilial("BD3")+cCodUnd))
    If BD3->BD3_TIPVAL == "1" //calculada                       
     	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿      
		//|exemplo de uso                                                            |
		//|user function PLSVLPR01()                                                 |
		//|LOCAL cTipPre := paramixb[1]                                              |
		//|                                                                          |
		//|return cTipPre == GetNewPar("MV_PLSTPIN","OPE")                           |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("PLSVLPR01")
			lPtoEntr := ExecBlock("PLSVLPR01",.F.,.F.,{cTipPre,lInterc,nVlrApr,nVlrAprPag,lCobCoPart,cOpeOri,cCodPad,cCodPro,cCodUnd})
		Endif	
		
		If  lPtoEntr
	 		lRet := .T.
	 	Endif
	 	
	 Elseif  BD3->BD3_TIPVAL == "2" //informada 
	 	lRet := .T.
	 Endif
Endif
    
Eval(bRest)

//A Ideia desse IF é fazer o o lRet (que é o lInformada da função PLSRETVREA) passar como falso e ele
//Entrar nas regras das tabelas de pagamento dos prestadores para a Unidade REA, caso ele passe como
//.T., as regras são desprezadas e a valoração irá ser feita de acordo com a TDE vinculada.
//Caso não tenha sido informado valor que deve sobrepor, o sistema continua pegando o valor da TDE
//Referenciada. Como essa parametrização é mais específica, mesmo que o Cliente utilize o ponto de entrada,
//Deve prevalecer esta configuração.
If lRet .And. cCodUnd == "REA" //Se abaixo ja tem uma condição para REA nao faz sentido rodar o codigo abaixo para outras unidades
	aCompara := PLSRETTAB(Paramixb[9],Paramixb[10],Paramixb[4],;
				Paramixb[6],Paramixb[5],Paramixb[7],"",cCodLoc,;
				DtoS(Paramixb[4]),"1",Paramixb[6],"","1","1",Nil,Nil,Nil,NIL,.F.,nil,nil,nil,nil,nil,nil, nil,cCodEmp,cAno,cMes)      
			
				
	If aCompara[6][1]
		IF cCodUnd == "REA" .AND. (aCompara[6][2][30] > 0 .OR. aCompara[6][2][29] > 0)
			lRet := .F.
		EndIF
	EndIf
EndIf

return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ PLSRTBANDA ³ Autor ³ Tulio Cesar          ³ Data ³ 12.10.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna a banda de calculo para a CBHPM         			   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                            
Function PLSRTBANDA(cCodOpe,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,;
                    cCodUnd,cCdProduto,nVlrApr,cGRUOPE,nUSEspec,aParam,cFinAte)
LOCAL nBanda   	:= 0
LOCAL nOrdBFM  	:= BFM->(IndexOrd())
LOCAL nRecBFM  	:= BFM->(Recno())
LOCAL nOrdBC5  	:= BC5->(IndexOrd())
LOCAL nRecBC5  	:= BC5->(Recno())
LOCAL aRetFun		:= {}           
LOCAL cTipo    	:= If(lCobCoPart,"1","2")
LOCAL cAlias		:= ""
LOCAL aBanda   	:= {}

DEFAULT aParam 	:= {}
DEFAULT cFinAte	:= ""

If GetNewPar("MV_PLBAUCO","0") == "1" .And. len(aParam) > 0

	aBanda := PLSRETUSNV(aParam,nil,.F.,nil,.T.)
	 
	If aBanda[1] .And. len(aBanda[4]) > 0 .And. aBanda[4][1][9] > 0  
		nBanda := aBanda[4][1][9] 
	    cAlias := aBanda[4][1][2]
	Endif
EndIf

If lInterc .Or. ! Empty(cGRUOPE)
   
   aRetFun := PLSGRUOPE(cTipo,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,cGRUOPE,nUSEspec,NIL,cFinAte)
   
   If Len(aRetFun) >= 12
      nBanda := aRetFun[12]
      cAlias := "BGH"
   Endif   
Endif

If nBanda == 0 .And. BFM->(FieldPos("BFM_BANDA")) > 0 .And. BFM->(MsSeek(xFilial("BFM")+cCodOpe+cAno+cMes)) .And. BFM->BFM_BANDA > 0
   nBanda	:= BFM->BFM_BANDA
   cAlias	:= "BFM"
Endif   

BFM->(DbSetOrder(nOrdBFM))
BFM->(DbGoTo(nRecBFM))

BC5->(DbSetOrder(nOrdBC5))
BC5->(DbGoTo(nRecBC5))


If ExistBlock("PLSRTBND")
   nBanda := ExecBlock("PLSRTBND",.F.,.F.,{nBanda,cAlias,cCodOpe,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,;
                                            cCodUnd,cCdProduto,nVlrApr,cGRUOPE,nUSEspec})
Endif

Return(nBanda)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ PLSRTUCO   ³ Autor ³ Tulio Cesar          ³ Data ³ 12.10.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o UCO para a CBHPM                     			   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                            
Function PLSRTUCO(cCodInt,cAno,cMes,cCodRDA,cCodPad,cCodPro,cEspec,cCdProduto,lCobCoPart,lObsoleto)
LOCAL cAlias      := ""
LOCAL nUCO        := 0
LOCAL aRet        := {}
LOCAL aRetUco	  := {}
LOCAL cCodLoc     := paramixb[7]
LOCAL cCodTab     := paramixb[8] 
LOCAL cSubEsp     := paramixb[14]
LOCAL cTipPre     := paramixb[18]
LOCAL cCodPla     := IIF(Len(paramixb[19])>0, paramixb[19][11], "")
LOCAL cVersao     := IIF(Len(paramixb[19])>0, paramixb[19][12], "")
LOCAL cCodEmp     := IIF(Len(paramixb[19])>0, Subs(paramixb[19,2],atCodEmp[1],atCodEmp[2]),"")
LOCAL cConEmp     := IIF(Len(paramixb[19])>0,paramixb[19,9], "")
LOCAL cVerCon     := IIF(Len(paramixb[19])>0, paramixb[19,39], "")
LOCAL cSubCon     := IIF(Len(paramixb[19])>0, paramixb[19,41], "")
LOCAL cVerSub     := IIF(Len(paramixb[19])>0, paramixb[19,42], "")
LOCAL cOpeOri     := IIF(Len(paramixb[19])>0, paramixb[19,45], "")
LOCAL dDatAnalise := paramixb[4]
LOCAL cTipoUsr    := IIF(Len(paramixb[19])>0, paramixb[19,8], "")
LOCAL cPadInt     := paramixb[29]
LOCAL cModPag     := paramixb[15]
LOCAL nOrdBFM     := BFM->(IndexOrd())
LOCAL nRecBFM     := BFM->(Recno())

LOCAL nOrdBC5     := BC5->(IndexOrd())
LOCAL nRecBC5     := BC5->(Recno())

LOCAL aAreaBBI    := BBI->(GetArea())
LOCAL aAreaBC6    := BC6->(GetArea())
LOCAL aAreaBC5    := BC5->(GetArea())
LOCAL aAreaBAX    := BAX->(GetArea())
LOCAL aAreaBB8    := BB8->(GetArea())
LOCAL aAreaBAQ    := BAQ->(GetArea())
LOCAL aAreaBMF    := BMF->(GetArea())
LOCAL aAreaBMI    := BMI->(GetArea())
LOCAL aAreaBMH    := BMH->(GetArea())
LOCAL aAreaBMM    := BMM->(GetArea())
LOCAL aAreaBML    := BML->(GetArea())
LOCAL aAreaBMD    := BMD->(GetArea())
LOCAL aAreaBMB    := BMB->(GetArea())
LOCAL aAreaBFM    := BFM->(GetArea())
LOCAL aAreaBS0    := BS0->(GetArea())
LOCAL lFoundBE9   := .F.
LOCAL nForBE9     := 1
LOCAL nFor        := 0 
LOCAL nForNiv	  := 0
LOCAL aNiveis     := PLSESPNIV(cCodPad)
LOCAL nNiveis     := (aNiveis[1]+1)  
LOCAL aOrdensNiv  := {}
LOCAL cTabVlr	  := ""
LOCAL cRegAte  	  := paramixb[30]                                     
LOCAL nBanda	  := 0
LOCAL nRef		  := 0
LOCAL cTabPre 	  := ""
LOCAL lTabEsp 	  := .F.
LOCAL nBmb		  := 0
LOCAL nTab		  := 0
LOCAL cCodUnd     := paramixb[35]
LOCAL cEspec     := paramixb[13]
LOCAL cFinAte     := paramixb[47]
LOCAL __XaRetTabPre	:= {.F.,{}}
LOCAL lReembolso := paramixb[36]
LOCAL nUSEspec   := paramixb[22]
LOCAL lZeraTudo := (GetNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.
LOCAL aVigAtu			:= {}
LOCAL dVigIni	 		:= CtoD("")
LOCAL dVigFim	 		:= CtoD("")
LOCAL lGet				:= .F.
LOCAL lHabThasMap		:=  GetNewPar("MV_PLTHMP",.F.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
Default lObsoleto := .F.
If lHabThasMap
	//Recupera a variavel que esta definida no plsa498
	__oRETUco := PRetoRetUco()
	
	cChavePar := cCodLoc
	cChavePar += cCodRDA
	cChavePar += cCodPro
	cChavePar += cCodPad
	cChavePar += cCodTab
	cChavePar += cEspec
	cChavePar += cSubEsp
	cChavePar += cTipPre
	cChavePar += cCodPla
	cChavePar += cVersao
	cChavePar += cCodEmp
	cChavePar += cConEmp
	cChavePar += cVerCon
	cChavePar += cSubCon
	cChavePar += cVerSub
	cChavePar += cOpeOri
	//cChavePar += dDatAnalise
	cChavePar += cTipoUsr
	cChavePar += cPadInt
	cChavePar += cModPag
	cChavePar += cRegAte
	cChavePar += cCodUnd
	cChavePar += cFinAte
	cChavePar += Iif(lReembolso,'1','0')
	cChavePar += AllTrim(Str(nUSEspec))
	
	//Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no Get
	cChavePar := MD5( cChavePar, 2 )
	
	lGet := __oRETUco:Get(cChavePar,aRetUco)
	//Se lGet for .T. significa que já encontrou valor anteriormente, agora preciso ver se com a data a atual a vigencia eh a mesma
	If lGet 
	 
		nLenaRet := Len(aRetUco)
		iF Len(aRetUco[nLenaRet]) >= 5 .And. Len(aRetUco[nLenaRet][5]) > 0
			/*
			aRet[5] - Retorna a vigencia utilziada anteriormente, sendo:
			aRet[5][1]- Alias da tabela
			aRet[5][2]- Vigencia Inicial
			aRet[5][3]- Vigencia Final  
			*/
			If ! ( ( Empty(aRetUco[nLenaRet][5][2]) .Or.  aRetUco[nLenaRet][5][2] <= dDatAnalise) .And.;  //dataDe
				   ( Empty(aRetUco[nLenaRet][5][3]) .Or.  aRetUco[nLenaRet][5][3] >= dDatAnalise) )		  //dataAte
				 //Se a data da analise nao estiver dentro da vigencia encontrada enteriormente, preciso calcular de novo
				 lGet:= .F.	
				 aRetUco := {}  
			EndIf
		Else
			lGet:= .F.
			aRetUco := {}
		EndIf
	Endif	 
Endif

If !lGet
	
	dbSelectArea("BBI")
	BBI->(dbSetOrder(1))
	
	dbSelectArea("BC6")
	BC6->(dbSetOrder(1))
	
	dbSelectArea("BC5")
	BC5->(dbSetOrder(1))
	
	dbSelectArea("BAX")
	BAX->(dbSetOrder(1))
	
	dbSelectArea("BB8")
	BB8->(dbSetOrder(1))  
	
	dbSelectArea("BAQ")
	BAQ->(dbSetOrder(1))
	
	dbSelectArea("BMF")
	BMF->(dbSetOrder(1))
	
	dbSelectArea("BMI")
	BMI->(dbSetOrder(1))
	
	dbSelectArea("BMH")
	BMH->(dbSetOrder(1))
	
	dbSelectArea("BMM")
	BMM->(dbSetOrder(1))
	
	dbSelectArea("BML")
	BML->(dbSetOrder(1))
	
	dbSelectArea("BMD")
	BMD->(dbSetOrder(1))
	
	dbSelectArea("BMB")
	BMB->(dbSetOrder(1))
	
	/*                                                               
	===> Niveis que permitem parametrização da tabela de valorização.
	
	BS0 - Produto X Und X U.S                        	
	BBI - RDA X Local Atend X Especialidade X Planos...	
	BMB - Operadora X Tipo de Prestador X U.S			
	
	B24 - RDA X Tab Preços Generica						
	BC5 - RDA X Tab Precos (Cabecalho)                  
	
	B85 - Associacao X Classe X Tabela de Preco
	B12 - Estados X Municipios (Estado)		
	B13 - Estados X Municipios (Minicipio)	
	B30 - RDA X Planos						
	*/
	
	aOrdensNiv := { "BC0","BMI","BMH","BE9","BBI","BC6","BC5","BS9","BAX","BB8","BMG","BMF",;
	        		  "BMM","BML","BBM","BAQ","BME","BMD","BS0","BMC","BMB","B24","B30","B13","B12","B85","B29","BFM" }    
	        		  
	If ExistBlock("PLSONVPC")
		aOrdensNiv := ExecBlock("PLSONVPC",.F.,.F.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"3"})
		
		If !lZeraTudo
			If ValType(aOrdensNiv) == "A"
				If (nPosNiv := Ascan(aOrdensNiv, "BFM")) == 0
					Aadd(aOrdensNiv, "BFM")
				Endif
			Else
				aOrdensNiv := {"BFM"}
			Endif	
		Endif
	EndIf
	        		
	For nForNiv := 1 To Len(aOrdensNiv)
		
		If aOrdensNiv[nForNiv] $ "BE9"
			
			If  BE9->(FieldPos("BE9_VIGDE")) > 0 .And. BE9->(FieldPos("BE9_VIGATE")) > 0 .And. BE9->(FieldPos("BE9_UCO")) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Coloca o arquivo em Eof()								  |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BE9->(DbGoBottom())
				BE9->(dbSkip())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ ATENCAO !! QUALQUER CRIACAO DE CAMPO NOVO OU NOVA IMPLE-|
				//| MENTACAO NESTA TABELA DEVE SER FEITO DAQUI PARA BAIXO   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While ! lFoundBE9 .And. nForBE9 <= nNiveis
					cSQL := "SELECT R_E_C_N_O_ REC, BE9_UCO, BE9_VIGATE, BE9_VIGATE "
					cSQL += "FROM "+RetSQLName("BE9")+" WHERE "
					cSQL += "BE9_FILIAL = '"+xFilial("BE9")+"' AND "
					cSQL += "BE9_CODIGO = '"+cCodRDA+"' AND "
					cSQL += "BE9_CODINT = '"+cCodInt+"' AND "
					cSQL += "BE9_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
					cSQL += "BE9_CODESP = '"+cEspec+"' AND "
					cSQL += "BE9_CODPLA = '"+cCodPla+"' AND "
					cSQL += "BE9_CODPAD = '"+cCodPad+"' AND "
					cSQL += "BE9_UCO > 0 AND "
					
					If nForBE9 == 1
						cSQL += "BE9_CODPRO = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BE9_CDNV0"+StrZero(nForBE9-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])+"' AND "
						cSQL += "BE9_NIVEL = '"+aNiveis[2,(nForBE9-1),3]+"' AND "
					Endif
					
					cSQL += "( '"+dtos(dDatAnalise)+"' >= BE9_VIGDE  OR BE9_VIGDE = '' ) AND "
					cSQL += "( '"+dtos(dDatAnalise)+"' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
					
					cSQL +=  " D_E_L_E_T_ = ' '"
					
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BE9_UCO > 0
						BE9->(DbGoTo(PLSAUTPDIR->(REC)))
						lFoundBE9 := .T.
						
						nUCO := PLSAUTPDIR->BE9_UCO
						cAlias :=  "BE9"
						aVigAtu	  := {cAlias,PLSAUTPDIR->BE9_VIGATE, PLSAUTPDIR->BE9_VIGATE }
					Endif
					PLSAUTPDIR->(DbCloseArea())
					nForBE9 ++
				Enddo
				
			ElseIf BE9->(FieldPos("BE9_UCO")) > 0
				For nForBE9 := 1 To nNiveis
					If nForBE9 == 1
						cCodAux := cCodPro
						cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodPro
						
						If BE9->(MsSeek(cChave)) .And. BE9->BE9_UCO > 0
							nUCO := BE9->BE9_UCO
							cAlias :=  "BE9"
						EndIf
					Else
						cCodAux := Subs(cCodPro,aNiveis[2,(nForBE9-1),1],aNiveis[2,(nForBE9-1),2])
						cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBE9-1),3]
						cChave  := xFilial("BE9")+cCodRda+cCodInt+Subs(cCodLoc,1,3)+cEspec+cCdProduto+cCodPad+cCodAux
						
						If BE9->(MsSeek(cChave)) .And. BE9->BE9_UCO > 0
							nUCO := BE9->BE9_UCO
							cAlias :=  "BE9"
						EndIf
					Endif
					
					BE9->(DbSetOrder(nForBE9))
					BE9->(MsSeek(cChave))
					
					If BE9->(Found())
						Exit
					Endif
				Next
			EndIf
			                             
		ElseIf aOrdensNiv[nForNiv] $ "BS9"
	
			If ( PLSALIASEX("BS9") ) .And. ( ! lReembolso )
				
				If cTipoUsr == "2"
				
					cSql := "SELECT * FROM "+RetSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
					cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
					cSql += "AND BS9_CODUNI = '"+cCodUnd+"' "
					cSql += "AND D_E_L_E_T_ = ' '"
					PlsQuery(cSql, "TRBBS9")				
				
					While !TRBBS9->( Eof() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)	
									
							If BS9->( FieldPos("BS9_TABPRE") ) > 0 .and. !lCobCoPart .and. !Empty(TRBBS9->BS9_TABPRE)
							
								__XaRetTabPre := Eval(__XbRetTabPre,TRBBS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS9',cEspec,cCodUnd)
							
								If __XaRetTabPre[1]
								
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nUCO := __XaRetTabPre[2][14][3]
										dVigIni := __XaRetTabPre[2][14][4]
										dVigFim := __XaRetTabPre[2][14][5]
									Endif
							
									// Valor da banda da UCO.                       
									If __XaRetTabPre[2][16] > 0
										nBanda := __XaRetTabPre[2][16]
									Endif
									
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][15] > 0
										nRef := __XaRetTabPre[2][15]
									Endif
									
								Endif
								
							Endif
							
						Endif
						
						// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
						If nUco > 0 .or. nBanda > 0
							cAlias :=  "BS9"
							aVigAtu	  := {cAlias, dVigIni, dVigFim }
							Exit
						Endif
						TRBBS9->( dbSkip() )
					Enddo
					TRBBS9->( dbCloseArea() )
				Endif
			Endif
	
		ElseIf aOrdensNiv[nForNiv] $ "BBI"      // UCO
			//BBI_FILIAL, BBI_CODIGO, BBI_CODINT, BBI_CODLOC, BBI_CODESP, BBI_CODPRO, BBI_VERSAO
			If BBI->(MsSeek(xFilial("BBI")+cCodRda+cCodInt+cCodLoc+cEspec+cCodPla+cVersao)) 
				While !BBI->( Eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO+BBI->BBI_VERSAO ==;
					cCodRda+cCodInt+cCodLoc+cEspec+cCodPla+cVersao
	                                          
					// Verifica se a parametrização esta ativa e se esta vigente.
					If BBI->BBI_ATIVO <> "0" .AND. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := ""
						If BBI->(FieldPos("BBI_TABPRE")) > 0 .and. BBI->(FieldPos("BBI_TABREC")) > 0
							cTabVlr := Iif(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
						Endif
									
						If !Empty(cTabVlr)
							__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BBI',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
									nUCO := __XaRetTabPre[2][14][3]
									dVigIni := __XaRetTabPre[2][14][4]
									dVigFim := __XaRetTabPre[2][14][5]
								Endif
								
								// Valor da banda da UCO.                       
								If __XaRetTabPre[2][16] > 0
									nBanda := __XaRetTabPre[2][16]
								Endif
										
								// Altera o valor da referencia do procedimento.
								If __XaRetTabPre[2][15] > 0
									nRef := __XaRetTabPre[2][15]
								Endif
							Endif
						Else				
							// Executa regra do modo antigo.
							nUCO := Iif(BBI->(FieldPos("BBI_UCO")) > 0,BBI->BBI_UCO,0)
							dVigIni := BBI->BBI_VIGDE
							dVigFim := BBI->BBI_VIGATE							
						Endif
					Endif
					
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					If nUco > 0 .or. nBanda > 0
						cAlias :=  "BBI"
						RestArea(aAreaBBI)
						aVigAtu	  := {cAlias, dVigIni, dVigFim }
						Exit
					Endif
					BBI->( dbSkip() )
				Enddo
		  	Endif
		ElseIf aOrdensNiv[nForNiv] $ "B30" .And. PLSALIASEX("B30") .and. !lCobCoPart
			
			If B30->(MsSeek(xFilial("B30")+cCodRda+cCodInt+cCodPla+cVersao)) 
			
				While !B30->( Eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRda+cCodInt+cCodPla+cVersao
	                                          
					// Verifica se a parametrização esta ativa e se esta vigente.
					If B30->B30_ATIVO <> "0" .AND. PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
							
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := ""
						If B30->(FieldPos("B30_TABPRE")) > 0 .and. B30->(FieldPos("B30_TABREC")) > 0
							cTabVlr := Iif(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
						Endif
									
						If !Empty(cTabVlr)
							__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B30',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
									nUCO := __XaRetTabPre[2][14][3]
									dVigIni := __XaRetTabPre[2][14][4]
									dVigFim := __XaRetTabPre[2][14][5]
								Endif
								
								// Valor da banda da UCO.                       
								If __XaRetTabPre[2][16] > 0
									nBanda := __XaRetTabPre[2][16]
								Endif
										
								// Altera o valor da referencia do procedimento.
								If __XaRetTabPre[2][15] > 0
									nRef := __XaRetTabPre[2][15]
								Endif
	
							Endif
						Else				
							// Executa regra do modo antigo.
							nUCO := Iif(B30->(FieldPos("B30_UCO")) > 0,B30->B30_UCO,0)
							dVigIni := BBI->BBI_VIGDE
							dVigFim := BBI->BBI_VIGATE							
						Endif
					Endif
					
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					If nUco > 0 .or. nBanda > 0
						cAlias :=  "B30"
						aVigAtu	  := {cAlias, dVigIni, dVigFim }
						Exit
					Endif
	
					B30->( dbSkip() )
				Enddo
		  	Endif
		  	
		ElseIf aOrdensNiv[nForNiv] $ "BC0"
			If BC0->(FieldPos("BC0_UCO")) > 0
				
				nFor := 1
				While nFor <= nNiveis
					If BC0->(FieldPos("BC0_PERACR")) == 0
						cSQL := "SELECT BC0_UCO,BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE, BC0_VIGATE "
						cSQL += "FROM "+RetSQLName("BC0")
						cSQL += " WHERE "
					Else
						cSQL := "SELECT BC0_UCO,BC0_PERACR, BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES, BC0_VIGDE, BC0_VIGATE "
						cSQL += "FROM "+RetSQLName("BC0")
						cSQL += " WHERE "
					Endif
					
					cSQL += "BC0_FILIAL = '"+xFilial("BC0")+"' AND "
					cSQL += "BC0_CODIGO = '"+cCodRDA+"' AND "
					cSQL += "BC0_CODINT = '"+cCodInt+"' AND "
					cSQL += "BC0_CODLOC = '"+Subs(cCodLoc,1,3)+"' AND "
					cSQL += "BC0_CODESP = '"+cEspec+"' AND "
					cSubEsp := IIF(!Empty(cSubEsp), cSubEsp, "")
					cSQL += "BC0_CODSUB = '"+cSubEsp+"' AND "
					
					If nFor == 1
						cSQL += "BC0_CODOPC = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BC0_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BC0_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento do novo campo vigencia criado, no futuro o else fieldpos  |
					//| tem q ser apagado.													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BC0->(FieldPos("BC0_VIGDE")) > 0 .and. BC0->(FieldPos("BC0_VIGATE")) > 0
						cSQL += "( '"+dtos(dDatAnalise)+"' >= BC0_VIGDE  OR BC0_VIGDE = '' ) AND "
						cSQL += "( '"+dtos(dDatAnalise)+"' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
					Endif 
					
					If BC0->(FieldPos("BC0_DATBLO")) > 0
		       			cSQL += "(BC0_DATBLO = ''  OR BC0_DATBLO > '"+dtos(dDatAnalise)+"' ) AND "
					Endif
					
					cSQL +=  " D_E_L_E_T_ = ''"
					
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BC0_UCO > 0
						nUCO := PLSAUTPDIR->BC0_UCO
						cAlias    := "BC0"   
						aVigAtu	  := {cAlias, PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE }
						PLSAUTPDIR->(DbCloseArea())      
						exit
					Endif
					
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			EndIf
			
		
		ElseIf aOrdensNiv[nForNiv] $ "BC6"
	
			If BC6->(FieldPos("BC6_UCO")) > 0
				
				nFor := 1
				While nFor <= nNiveis
					cSQL := "SELECT BC6_UCO,BC6_PERDES,BC6_NIVEL,BC6_BANDAP,BC6_BANDAR,BC6_VIGINI, BC6_VIGFIM "
					cSQL += "FROM "+RetSQLName("BC6")
					cSQL += " WHERE "
					cSQL += "BC6_FILIAL = '"+xFilial("BC6")+"' AND "
					cSQL += "BC6_CODRDA = '"+cCodRDA+"' AND "
					cSQL += "BC6_CODINT = '"+cCodInt+"' AND "
					
					If nFor == 1
						cSQL += "BC6_CODPRO = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BC6_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BC6_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento do novo campo vigencia criado, no futuro o else fieldpos  |
					//| tem q ser apagado.													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BC6->(FieldPos("BC6_VIGINI")) > 0 .and. BC6->(FieldPos("BC6_VIGFIM")) > 0
						cSQL += "( '"+dtos(dDatAnalise)+"' >= BC6_VIGINI  OR BC6_VIGINI = '' ) AND "
						cSQL += "( '"+dtos(dDatAnalise)+"' <= BC6_VIGFIM OR BC6_VIGFIM = '' ) AND "
					Endif 
					
					cSQL +=  " D_E_L_E_T_ = ''"
					
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BC6_UCO > 0
						nUCO 		:= PLSAUTPDIR->BC6_UCO
						nBanda		:= PLSAUTPDIR->BC6_BANDAP
						nBandaRec	:= PLSAUTPDIR->BC6_BANDAR
						cAlias   	:= "BC6"      
						aVigAtu	  := {cAlias, PLSAUTPDIR->BC6_VIGINI, PLSAUTPDIR->BC6_VIGFIM }      
						PLSAUTPDIR->(DbCloseArea())
						Exit
					Endif
					
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BC5"
		
			// Redefine as variaveis de controle
			cTabPre := ""
			lTabEsp := .F.
			
			// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
			BB8->(DBSetOrder(1))
			If  SeekBB8Esp(cCodRDA,cCodInt,cCodLoc) .And. ! Empty(BB8->BB8_TABPRE)
				cTabPre := BB8->BB8_TABPRE
				lTabEsp := .T.
			Endif
	
			// Verifica se existe tabela de preço especifica para esta RDA.
			BC5->(DbSetOrder(1))
			If BC5->( MsSeek(xFilial("BC5")+cCodInt+cCodRda+cTabPre) )
				
				// Processa as vigencias.
				While ! BC5->(Eof()) .And. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					// Testa regra de tabela especifica.
					If ( lTabEsp .And. cTabPre == BC5->BC5_CODTAB ) .Or. ( ! lTabEsp )
						
						// Faz a analize da vigencia.
						If PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							
							If BC5->(FieldPos("BC5_TABPRE")) > 0 .and. BC5->(FieldPos("BC5_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BC5',cEspec,cCodUnd)
								
								If __XaRetTabPre[1]
									
									nUCO := 0
									If AllTrim(cModPag) == "1"		
									
										nUCO := __XaRetTabPre[2][14][3]
										dVigIni := __XaRetTabPre[2][14][4]
										dVigFim := __XaRetTabPre[2][14][5]										
										// Valor da banda.
										if __XaRetTabPre[2][10] > 0
											nBanda := __XaRetTabPre[2][10]
										endif
									endIf	
									
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][9] > 0
										nRef := __XaRetTabPre[2][9]
									Endif										
								Endif
							else
								nUCO	:= Iif(BC5->(FieldPos("BC5_UCO")) > 0,BC5->BC5_UCO,0)
								dVigIni := BC5->BC5_DATINI
								dVigFim := BC5->BC5_DATFIM
								nBanda	:= Iif(BC5->(FieldPos("BC5_BANDAP")) > 0,BC5->BC5_BANDAP,0)
							endIf
						endIf
					endIf
					
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					if nUCO>0
						cAlias := "BC5"
						aVigAtu	  := {cAlias, dVigIni, dVigFim }          
						lOk := .T.
						Exit
					endIf
				BC5->( dbSkip() )
				endDo
			endif
			
		ElseIf aOrdensNiv[nForNiv] $ "BAX"
			//BAX_FILIAL, BAX_CODIGO, BAX_CODINT, BAX_CODLOC, BAX_CODESP, BAX_CODSUB
			cSubEsp := IIF(!Empty(cSubEsp), cSubEsp, "")
			If BAX->(FieldPos("BAX_UCO")) > 0 .And. BAX->(MsSeek(xFilial("BAX")+cCodRda+cCodInt+cCodLoc+cEspec+cSubEsp)) .And. BAX->BAX_UCO > 0
				nUCO := BAX->BAX_UCO
				cAlias :=  "BAX"
				RestArea(aAreaBAX)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BB8"
			//BB8_FILIAL, BB8_CODIGO, BB8_CODINT, BB8_CODLOC, BB8_LOCAL
			If BB8->(FieldPos("BB8_UCO")) > 0 .And. BB8->(MsSeek(xFilial("BB8")+cCodRda+cCodInt+cCodLoc)) .And. BB8->BB8_UCO > 0
				nUCO := BB8->BB8_UCO
				cAlias :=  "BB8"
				RestArea(aAreaBB8)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BBM"
			If BBM->(FieldPos("BBM_UCO")) > 0
				
				nFor := 1
				While nFor <= nNiveis
					
					If BBM->(FieldPos("BBM_VALREA")) > 0 .And. ;
						BBM->(FieldPos("BBM_PERDES")) > 0 .And. ;
						BBM->(FieldPos("BBM_PERACR")) > 0
						cSQL := "SELECT BBM_NIVEL,BBM_VALCH,BBM_VALREA,BBM_PERDES,BBM_PERACR, BBM_UCO, BBM_DATVAL "
					Else
						cSQL := "SELECT BBM_NIVEL,BBM_VALCH, BBM_UCO, BBM_DATVAL "
					Endif
					
					cSQL += " FROM "+RetSQLName("BBM")
					cSQL += " WHERE "
					
					cSQL += "BBM_FILIAL = '"+xFilial("BBM")+"' AND "
					cSQL += "BBM_CODINT = '"+cCodInt+"' AND "
					cSQL += "BBM_CODESP = '"+cEspec+"' AND "
					cSQL += "BBM_CODPAD = '"+cCodPad+"' AND "
					
					If nFor == 1
						cSQL += "BBM_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BBM_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BBM_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
	
	                cSQL += "BBM_ATIVO = '1' AND "
	                cSQL += "(BBM_DATVAL = '' OR '" + DToS(dDataBase) + "' <= BBM_DATVAL) AND "
					
					cSQL += " D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If BBM->(FieldPos("BBM_VALREA")) > 0 .And. ;
						BBM->(FieldPos("BBM_PERDES")) > 0 .And. ;
						BBM->(FieldPos("BBM_PERACR")) > 0
						
						If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BBM_UCO > 0
							nUCO   := PLSAUTPDIR->BBM_UCO
							cAlias := "BBM"
						Endif
					ElseIf ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BBM_UCO > 0
						nUCO   := PLSAUTPDIR->BBM_UCO
						cAlias := "BBM"
					Endif
					aVigAtu	  := {cAlias, Ctod(""), PLSAUTPDIR->BBM_DATVAL }
					
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BAQ"
			//BAQ_FILIAL, BAQ_CODINT, BAQ_CODESP
			If BAQ->(FieldPos("BAQ_UCO")) > 0 .And. BAQ->(MsSeek(xFilial("BAQ")+cCodInt+cEspec)) .And. BAQ->BAQ_UCO > 0
				nUCO := BAQ->BAQ_UCO
				cAlias :=  "BAQ"
				RestArea(aAreaBAQ)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMG"
			If BMG->(FieldPos("BMG_UCO")) > 0
				
				If cTipoUsr == "2"
					nFor := 1
					While nFor <= nNiveis
						If BMG->(FieldPos("BMG_VLRPGA")) == 0
							cSQL := "SELECT BMG_UCO,BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG "
							cSQL += " FROM "+RetSQLName("BMG")
							cSQL += " WHERE "
						Else
							cSQL := "SELECT BMG_UCO,BMG_VLRPGA, BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG "
							cSQL += " FROM "+RetSQLName("BMG")
							cSQL += " WHERE "
						Endif
						
						cSQL += "BMG_FILIAL = '"+xFilial("BMG")+"' AND "
						cSQL += "BMG_CODINT = '"+cCodInt+"' AND "
						cSQL += "BMG_CODEMP = '"+cCodEmp+"' AND "
						cSQL += "BMG_NUMCON = '"+cConEmp+"' AND "
						cSQL += "BMG_VERCON = '"+cVerCon+"' AND "
						cSQL += "BMG_SUBCON = '"+cSubCon+"' AND "
						cSQL += "BMG_VERSUB = '"+cVerSub+"' AND "
						cSQL += "BMG_TIPPRE = '"+cTipPre+"' AND "
						cSQL += "BMG_CODPAD = '"+cCodPad+"' AND "
						
						If nFor == 1
							cSQL += "BMG_CODPSA = '"+AllTrim(cCodPro)+"' AND "
						Else
							cSQL += "BMG_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
							cSQL += "BMG_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
						Endif
						
						cSQL += " D_E_L_E_T_ = ''"
						
						PLSQuery(cSQL,"PLSAUTPDIR")
						
						If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BMG_UCO > 0
							nUCO := PLSAUTPDIR->BMG_UCO
							cAlias    := "BMG"
							aVigAtu	  := {cAlias, PLSAUTPDIR->BMG_DATDE, CtoD("") }
						Endif
						
						PLSAUTPDIR->(DbCloseArea())
						nFor ++
					Enddo
				Endif
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMF"
			//BMF_FILIAL, BMF_CODINT, BMF_CODEMP, BMF_NUMCON, BMF_VERCON, BMF_SUBCON, BMF_VERSUB, BMF_TIPPRE
			If BMF->(FieldPos("BMF_UCO")) > 0 .And. BMF->(MsSeek(xFilial("BMF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cTipPre)) .And. BMF->BMF_UCO > 0
				nUCO := BMF->BMF_UCO
				cAlias :=  "BMF"
				RestArea(aAreaBMF)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMI"
			//BMI_FILIAL, BMI_CODINT, BMI_CODEMP, BMI_NUMCON, BMI_VERCON, BMI_SUBCON, BMI_VERSUB, BMI_CODRDA, BMI_CODPAD, BMI_CODPSA, BMI_NIVEL
			If BMI->(FieldPos("BMI_UCO")) > 0 .And. BMI->(MsSeek(xFilial("BMI")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRda+cCodPad+cCodPro)) .And. BMI->BMI_UCO > 0
				nUCO := BMI->BMI_UCO
				cAlias :=  "BMI"
				RestArea(aAreaBMI)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMH"
			//BMH_FILIAL, BMH_CODINT, BMH_CODEMP, BMH_NUMCON, BMH_VERCON, BMH_SUBCON, BMH_VERSUB, BMH_CODRDA
			If BMH->(FieldPos("BMH_UCO")) > 0 .And. BMH->(MsSeek(xFilial("BMH")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRda)) .And. BMH->BMH_UCO > 0
				nUCO := BMH->BMH_UCO
				cAlias :=  "BMH"
				RestArea(aAreaBMH)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMM"
			//BMM_FILIAL, BMM_CODINT, BMM_CODEMP, BMM_NUMCON, BMM_VERCON, BMM_SUBCON, BMM_VERSUB, BMM_CODESP, BMM_CODPAD, BMM_CODPSA, BMM_NIVEL
			If BMM->(FieldPos("BMM_UCO")) > 0 .And. BMM->(MsSeek(xFilial("BMM")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec+cCodPad+cCodPro)) .And. BMM->BMM_UCO > 0
				nUCO := BMM->BMM_UCO
				cAlias :=  "BMM"
				RestArea(aAreaBMM)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BML"
			//BML_FILIAL, BML_CODINT, BML_CODEMP, BML_NUMCON, BML_VERCON, BML_SUBCON, BML_VERSUB, BML_CODESP
			If BML->(FieldPos("BML_UCO")) > 0 .And. BML->(MsSeek(xFilial("BML")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec)) .And. BML->BML_UCO > 0
				nUCO := BML->BML_UCO
				cAlias :=  "BML"
				RestArea(aAreaBML)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BME"
			If BME->(FieldPos("BME_UCO")) > 0
				
				nFor := 1
				While nFor <= nNiveis
					
					cSQL := "SELECT BME_NIVEL,BME_VALUS, BME_VALUSA, BME_DATDE, BME_VLRPAG, BME_UCO,BME_VIGDE, BME_VIGATE "
					
					If BME->(FieldPos("BME_VLRPGA")) > 0
						cSQL += " , BME_VLRPGA "
					Endif
					
					cSQL += " FROM "+RetSQLName("BME")
					cSQL += " WHERE "
					
					cSQL += "BME_FILIAL = '"+xFilial("BME")+"' AND "
					cSQL += "BME_CODIGO = '"+cCodInt+cCodPla+"' AND "
					cSQL += "BME_VERSAO = '"+cVersao+"' AND "
					cSQL += "BME_TIPPRE = '"+cTipPre+"' AND "
					
					If nFor == 1
						cSQL += "BME_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BME_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BME_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tratamento do novo campo vigencia criado, no futuro o else fieldpos  |
					//| tem q ser apagado.													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if BME->(FieldPos("BME_VIGDE")) > 0 .and. BME->(FieldPos("BME_VIGATE")) > 0
						cSQL += "( '"+dtos(dDatAnalise)+"' >= BME_VIGDE  OR BME_VIGDE = '' ) AND "
						cSQL += "( '"+dtos(dDatAnalise)+"' <= BME_VIGATE OR BME_VIGATE = '' ) AND "
					Endif
					
					cSQL += " D_E_L_E_T_ = ''"
					
					PLSQuery(cSQL,"PLSAUTPDIR")
					
					If ! PLSAUTPDIR->(Eof()) .And. PLSAUTPDIR->BME_UCO > 0
						nUCO   := PLSAUTPDIR->BME_UCO
						cAlias := "BME"
						aVigAtu	  := {cAlias, PLSAUTPDIR->BME_VIGDE, PLSAUTPDIR->BME_VIGATE }
					Endif
					
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMD"
			//BMD_FILIAL, BMD_CODIGO, BMD_VERSAO, BMD_TIPPRE
			If BMD->(FieldPos("BMD_UCO")) > 0 .And. BMD->(MsSeek(xFilial("BMD")+cCodInt+cCodPla+cVersao+cTipPre)) .And. BMD->BMD_UCO > 0
				nUCO := BMD->BMD_UCO
				cAlias :=  "BMD"
				RestArea(aAreaBMD)
			EndIf
			
		ElseIf aOrdensNiv[nForNiv] $ "BMB" .and. !lCobCoPart
			//BMB_FILIAL, BMB_CODINT, BMB_TIPPRE
			For nBmb := 1 To 2  
				// Primeiro tenta achar parametrização para o tipo de prestador corrente.
				// Se não achar, tenta achar parametrização generica.
				If nBmb == 1
					cAuxTipPre := cTipPre
				Else
					cAuxTipPre := Space(TamSX3("BMB_TIPPRE")[1])
				Endif
					
				If BMB->(MsSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
					While !BMB->( Eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
						
						// Faz a analize da vigencia.					
						If PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
	
							If BMB->(FieldPos("BMB_TABPRE")) > 0 .and. !Empty(BMB->BMB_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre,BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMB',cEspec,cCodUnd)
								
								If __XaRetTabPre[1]
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nUCO := __XaRetTabPre[2][14][3]
										dVigIni := __XaRetTabPre[2][14][4]
										dVigFim := __XaRetTabPre[2][14][5]	
									Endif
									
									// Valor da banda da UCO.                       
									If __XaRetTabPre[2][16] > 0
										nBanda := __XaRetTabPre[2][16]
									Endif
											
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][15] > 0
										nRef := __XaRetTabPre[2][15]
									Endif
								Endif
							Else				
								If BMB->(FieldPos("BMB_UCO")) > 0 .and. BMB->BMB_UCO > 0
									nUCO := BMB->BMB_UCO
									dVigIni := BMB->BMB_VIGDE
									dVigFim := BMB->BMB_VIGATE
								Endif
							Endif
						EndIf
	    				// finaliza o processamento quando encontrar uma parametrizacao que atenda ao contexto.
						If nUCO > 0 .or. nBanda > 0
							cAlias :=  "BMB"
							aVigAtu	  := {cAlias, dVigIni, dVigFim }
							RestArea(aAreaBMB)
	    					Exit
	    				Endif
	    				
						BMB->( dbSkip() )    				
					Enddo
				Endif
				
				// finaliza o processamento quando encontrar uma parametrizacao que atenda ao contexto.
				If nUCO > 0 .or. nBanda > 0
					Exit
				Endif
			Next		
		ElseIf aOrdensNiv[nForNiv] $ "BMC" 
			
			//BMC_FILIAL, BMC_CODINT, BMC_TIPPRE, BMC_CODPAD, BMC_CODPSA, BMC_NIVEL
			If BMC->(FieldPos("BMC_UCO")) > 0
				
				nFor := 1
				While nFor <= nNiveis
					
					cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_UCO, BMC_TABPRE "
					
					If BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0
						cSQL += " , BMC_VIGDE, BMC_VIGATE "
					Endif
					
					If BMC->(FieldPos("BMC_VLUSRE")) > 0
						cSQL += " , BMC_VLUSRE   "
					Endif
					
					If BMC->(FieldPos("BMC_VLRPGA")) > 0
						cSQL += " , BMC_VLRPGA "
					Endif
					
					If BMC->(FieldPos("BMC_BANDA")) > 0
						cSQL += " , BMC_BANDA "
					Endif
					
					cSQL += " FROM "+RetSQLName("BMC")
					cSQL += " WHERE "
					
					cSQL += "BMC_FILIAL = '"+xFilial("BMC")+"' AND "
					cSQL += "BMC_CODINT = '"+cCodInt+"' AND "
					cSQL += "BMC_TIPPRE = '"+cTipPre+"' AND "
					
					If nFor == 1
						cSQL += "BMC_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BMC_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPad,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BMC_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					cSQL += " D_E_L_E_T_ = ''"
					
					PLSQuery(cSQL,"PLSAUTPDIR")
	                                           
					While !PLSAUTPDIR->( Eof() )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a vigencia estiver dentro do limite parametrizado...			   |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If PLSINTVAL(IIF(BMC->(FieldPos("BMC_VIGDE")) > 0 .And. BMC->(FieldPos("BMC_VIGATE")) > 0,"PLSAUTPDIR","BMC"),"BMC_VIGDE","BMC_VIGATE",dDatAnalise)
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  |
							//| padroes, ao contrario verifico a data do campo com a data base da    |
							//| analise                                                              |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							// Tratamento da nova amarração com a tabela de preço/valorização.
							If BMC->(FieldPos("BMC_TABPRE")) > 0 .and. !Empty(PLSAUTPDIR->BMC_TABPRE)
							
								__XaRetTabPre := Eval(__XbRetTabPre, PLSAUTPDIR->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BMC',cEspec,cCodUnd)
					 
								If __XaRetTabPre[1]
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nUCO := __XaRetTabPre[2][14][3]
										dVigIni := __XaRetTabPre[2][14][4]
										dVigFim := __XaRetTabPre[2][14][5]	
									Endif
									
									// Valor da banda da UCO.                       
									If __XaRetTabPre[2][16] > 0
										nBanda := __XaRetTabPre[2][16]
									Endif
											
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][15] > 0
										nRef := __XaRetTabPre[2][15]
									Endif
					            Endif
					    	Else
					     		If PLSAUTPDIR->BMC_UCO > 0
									nUCO := BMC->BMC_UCO
									dVigIni := BMC->BMC_VIGDE
									dVigFim := BMC->BMC_VIGATE							
								Endif
					   		Endif
	                Endif
	    				// finaliza o processamento quando encontrar uma parametrizacao que atenda ao contexto.
						If nUCO > 0 .or. nBanda > 0
							cAlias :=  "BMC"
							aVigAtu	:= {cAlias, dVigIni, dVigFim }
	    					 Exit
	    				Endif
						PLSAUTPDIR->(dbSkip())    				                	
					Enddo
					PLSAUTPDIR->(DbCloseArea())
					nFor ++
				Enddo
			EndIf
		ElseIf aOrdensNiv[nForNiv] $ "B29" .And. PLSALIASEX("B29") .and. !lCobCoPart
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
			B29->(DbSetOrder(1))
			If B29->(MsSeek(xFilial("B29")+cCodRDA+cCodInt))
			
				While !B29->( Eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
				
					// Faz a analize da vigencia.
					If PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
							// Trata amarração com a nova tabela de preço/valorização.
						If !Empty(B29->B29_TABPRE)
							__XaRetTabPre := Eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B29',cEspec,cCodUnd)
							
							If __XaRetTabPre[1]
								If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
									nUCO := __XaRetTabPre[2][14][3]
									dVigIni := __XaRetTabPre[2][14][4]
									dVigFim := __XaRetTabPre[2][14][5]
								Endif
								
								// Valor da banda da UCO.                       
								If __XaRetTabPre[2][16] > 0
									nBanda := __XaRetTabPre[2][16]
								Endif
										
								// Altera o valor da referencia do procedimento.
								If __XaRetTabPre[2][15] > 0
									nRef := __XaRetTabPre[2][15]
								Endif
							Endif
						Endif
					Endif
					// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.
					If nUco > 0 .or. nBanda > 0
						cAlias :=  "B29"
						aVigAtu	  := {cAlias, dVigIni, dVigFim }
						Exit
					Endif
					B29->( dbSkip() )
				Enddo
			Endif
							
		ElseIf aOrdensNiv[nForNiv] $ "B24" .and. PLSALIASEX("B24") .and. !lCobCoPart  //Apenas para pagamento.
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
			aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
			
			// Processa todas as tabelas de preço do prestador.
			For nTab := 1 To Len(aTabs)
				// Trata amarração com a nova tabela de preço/valorização.
				If !Empty(aTabs[nTab])
					__XaRetTabPre := Eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B24',cEspec,cCodUnd)
		
					If __XaRetTabPre[1]
						If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
							nUCO := __XaRetTabPre[2][14][3]
							dVigIni := __XaRetTabPre[2][14][4]
							dVigFim := __XaRetTabPre[2][14][5]
						Endif
									
						// Valor da banda da UCO.                       
						If __XaRetTabPre[2][16] > 0
							nBanda := __XaRetTabPre[2][16]
						Endif
											
						// Altera o valor da referencia do procedimento.
						If __XaRetTabPre[2][15] > 0
							nRef := __XaRetTabPre[2][15]
						Endif
					Endif
				Endif
				// finaliza o processamento quando encontrar uma parametrizacao que atenda ao contexto
				If nUCO > 0 .or. nBanda > 0
					cAlias :=  "B24"
					aVigAtu	  := {cAlias, dVigIni, dVigFim }
	    			Exit
	    		Endif
			Next
	        
		ElseIf aOrdensNiv[nForNiv] $ "B85" .and. PLSALIASEX("B62") .AND. PLSALIASEX("B85") .and. !lCobCoPart
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico no nivel de Local de RDA x Associacao.						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			B62->(DbSetOrder(1))
			If B62->(MsSeek(xFilial("B62")+cCodRDA+cCodInt))
				
				While !B62->( Eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					
					// Faz a analize da vigencia.
					If PLSINTVAL("B62","B62_DTVGIN","B62_DTVGFI",dDatAnalise)
						B85->( dbSetOrder(01) )
						If B85->( dbSeek(xFilial("B85")+B62->B62_ASSCLA) )
				
							While !B85->( Eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
								// Faz a analize da vigencia.
								If PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
									// Tratamento da nova amarração com a tabela de preço/valorização.
									If !Empty(B85->B85_TABPRE)
										__XaRetTabPre := Eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B85',cEspec,cCodUnd)
						
										If __XaRetTabPre[1]
											If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
												nUCO := __XaRetTabPre[2][14][3]
												dVigIni := __XaRetTabPre[2][14][4]
												dVigFim := __XaRetTabPre[2][14][5]
											Endif
									
											// Valor da banda da UCO.                       
											If __XaRetTabPre[2][16] > 0
												nBanda := __XaRetTabPre[2][16]
											Endif
											
											// Altera o valor da referencia do procedimento.
											If __XaRetTabPre[2][15] > 0
												nRef := __XaRetTabPre[2][15]
											Endif
										Endif
						    		Endif
	         					Endif
								// Finaliza o processamento quando encontrar uma parametrizacao que atenda ao contexto.
								If nUCO > 0 .or. nBanda > 0
									cAlias :=  "B85"
									aVigAtu	  := {cAlias, dVigIni, dVigFim }
	    							Exit
					    		Endif         					
		                   B85->( dbSkip() )
		             	Enddo
		             Endif
		         Endif        
					// Finaliza o processamento quando encontrar uma parametrizacao que atenda ao contexto.
					If nUCO > 0 .or. nBanda > 0
						cAlias :=  "B85"
	    				 Exit
		    		Endif
	            B62->( dbSkip() )
				Enddo
			Endif    
		ElseIf aOrdensNiv[nForNiv] $ "BS0" .and. PLSALIASEX("BS0") .and. !lCobCoPart
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento da diferenciacao da UCO p/ produto X procedimento X unidade|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SIX->(DbSetOrder(1))
			If BS0->(FieldPos("BS0_CODPSA")) > 0 .and. BS0->(FieldPos("BS0_CODPAD")) > 0 .and. SIX->(MsSeek("BS06"))
				
				For nFor := 1 To nNiveis
					If nFor == 1
						cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodPro+cCodUnd
					Else
						cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
						cCodAux := cCodAux+Space(Len(BS0->BS0_CDNV01)-Len(cCodAux))
						cChave  := xFilial("BS0")+cCodInt+cCdProduto+cCodPad+cCodAux+cCodUnd
					Endif
					
					BS0->(DbSetOrder(nFor+1))
					If BS0->(MsSeek(cChave))
						If BS0->(FieldPos("BS0_NIVEL")) > 0
							If nFor <> 1 .And. aNiveis[2,(nFor-1),3] <> BS0->BS0_NIVEL
								Loop
							Endif
						Endif
						
						lFlag := .F.
						If BS0->(FieldPos("BS0_VIGDE")) > 0 .And. BS0->(FieldPos("BS0_VIGATE")) > 0
							If nFor == 1
								While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL+BS0_CODPRO+BS0_CODPAD+BS0_CODPSA+AllTrim(BS0_CODUNI)) == cChave
									
									If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. (empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
										lFlag := .T.
										Exit
									Endif
									
									BS0->(DbSkip())
								Enddo
							Else
								cContInd := "BS0->("+BS0->(IndexKey())+")"
								While ! BS0->(Eof()) .And. RTrim((&cContInd)) == cChave
									
									If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. (empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
										lFlag := .T.
										Exit
									Endif
									
									BS0->(DbSkip())
								Enddo
							Endif
						Else
							lFlag := .T.
						Endif
						
						If lFlag
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := ""
							If BS0->(FieldPos("BS0_TABPRE")) > 0 .and. BS0->(FieldPos("BS0_TABREC")) > 0
								cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
							Endif
							
							If !Empty(cTabVlr)
								__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS0',cEspec,cCodUnd)
								If __XaRetTabPre[1]
		
									If __XaRetTabPre[1]
										If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
											nUCO := __XaRetTabPre[2][14][3]
											dVigIni := __XaRetTabPre[2][14][4]
											dVigFim := __XaRetTabPre[2][14][5]
										Endif
								
										// Valor da banda da UCO.                       
										If __XaRetTabPre[2][16] > 0
											nBanda := __XaRetTabPre[2][16]
										Endif
										
										// Altera o valor da referencia do procedimento.
										If __XaRetTabPre[2][15] > 0
											nRef := __XaRetTabPre[2][15]
										Endif
									Endif
								Endif
				    		Endif									
				
							If nUCO > 0 .or. nBanda>0
								cAlias    := "BS0"
								aVigAtu	  := {cAlias, dVigIni, dVigFim }
								RestArea(aAreaBS0)
								Exit
							Endif
						Endif
					Endif
				Next
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratamento da diferenciacao da us por produto X unidade			     |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lFlag := .F.
			BS0->(DbSetOrder(1))
			If GetNewPar("MV_PLBS0UM","1") == "1" .And. BS0->(MsSeek(xFilial("BS0")+cCodInt+cCdProduto+cCodUnd))
				
				If BS0->(FieldPos("BS0_VIGDE")) > 0 .And. BS0->(FieldPos("BS0_VIGATE")) > 0
				
					While ! BS0->(Eof()) .And. BS0->(BS0_FILIAL + BS0_CODPRO + allTrim(BS0_CODUNI)) == xFilial("BS0")+cCodInt+cCdProduto+allTrim(cCodUnd)
					
						If Empty(BS0->BS0_CODPSA)
						
							If (empty(BS0->BS0_VIGDE)  .or. BS0->BS0_VIGDE  <= dDatAnalise) .and. (empty(BS0->BS0_VIGATE) .or. BS0->BS0_VIGATE >= dDatAnalise)
								lFlag := .T.
								Exit
							Endif
							
						Endif
						
						BS0->(DbSkip())
					Enddo
				Else
					lFlag := .T.
				Endif
				
				If lFlag
					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := ""
					If BS0->(FieldPos("BS0_TABPRE")) > 0 .and. BS0->(FieldPos("BS0_TABREC")) > 0
						cTabVlr := Iif(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
					Endif
	
					If !Empty(cTabVlr)
						__XaRetTabPre := Eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'BS0',cEspec,cCodUnd)
						If __XaRetTabPre[1]
							If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
								nUCO := __XaRetTabPre[2][14][3]
								dVigIni := __XaRetTabPre[2][14][4]
								dVigFim := __XaRetTabPre[2][14][5]		
							Endif
				
							// Valor da banda da UCO.                       
							If __XaRetTabPre[2][16] > 0
								nBanda := __XaRetTabPre[2][16]
							Endif
						
							// Altera o valor da referencia do procedimento.
							If __XaRetTabPre[2][15] > 0
								nRef := __XaRetTabPre[2][15]
							Endif
						Endif
						If nUCO > 0 .or. nBanda > 0
							cAlias := "BS0"  
							aVigAtu	  := {cAlias, dVigIni, dVigFim }
							RestArea(aAreaBS0)
						Endif
		    		Endif									
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B12" .And. PLSALIASEX("B12") .and. !lCobCoPart  //Apenas para pagamento.
			DbSelectArea("BB8")
			BB8->(DBSetOrder(1))
			If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
	
				DbSelectArea("B12")
				B12->(DbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
				If B12->(DbSeek(xFilial("B12")+cCodInt+BB8->BB8_EST))
					
					While !B12->( Eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+BB8->BB8_EST
						
						If PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)
							// Trata amarração com a nova tabela de preço.
							If B12->(FieldPos("B12_TABPRE")) > 0 .and. !Empty(B12->B12_TABPRE)
							 	
							 	__XaRetTabPre := Eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B12',cEspec,cCodUnd)
								If __XaRetTabPre[1]                   
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nUCO := __XaRetTabPre[2][14][3]
										dVigIni := __XaRetTabPre[2][14][4]
										dVigFim := __XaRetTabPre[2][14][5]
									Endif
						
									// Valor da banda da UCO.                       
									If __XaRetTabPre[2][16] > 0
										nBanda := __XaRetTabPre[2][16]
									Endif
								
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][15] > 0
										nRef := __XaRetTabPre[2][15]
									Endif
								Endif
							Endif
						Endif
						// Novo - Se encontrou a tabela neste nivel mas nao tem valor, nao vai para o proximo. Simplesmente nao valoriza o filme!
						If nUCO > 0 .or. nBanda>0
							cAlias := "B12"           
							aVigAtu	  := {cAlias, dVigIni, dVigFim }   
							Exit
						Endif					
						B12->( dbSkip() )
					Enddo
				Endif    
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "B13" .And. PLSALIASEX("B13") .And. !lCobCoPart  //Apenas para pagamento.
	
			DbSelectArea("BB8")
			BB8->(DBSetOrder(1))
			If SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
			
				DbSelectArea("B13")
				B13->(DbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
				If B13->(DbSeek(xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)) )
				
					While !B13->( Eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)
															
						If PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)		
							// Trata amarração com a nova tabela de preço.
							If B13->(FieldPos("B13_TABPRE")) > 0 .and. !Empty(B13->B13_TABPRE)
								__XaRetTabPre := Eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,NIL,'B13',cEspec,cCodUnd)
								If __XaRetTabPre[1]                   
									If Len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
										nUCO := __XaRetTabPre[2][14][3]
										dVigIni := __XaRetTabPre[2][14][4]
										dVigFim := __XaRetTabPre[2][14][5]
									Endif
			
									// Valor da banda da UCO.                       
									If __XaRetTabPre[2][16] > 0
										nBanda := __XaRetTabPre[2][16]
									Endif
							
									// Altera o valor da referencia do procedimento.
									If __XaRetTabPre[2][15] > 0
										nRef := __XaRetTabPre[2][15]
									Endif
								Endif
							Endif
						EndIf	 
						// Encontrou, finaliza!
						If nUCO > 0 .or. nBanda>0
							cAlias := "B13"
							aVigAtu	  := {cAlias, dVigIni, dVigFim }
							Exit
						Endif
	            	B13->( dbSkip() )
	     			Enddo
		     	Endif
				// Encontrou, finaliza!     	
				If nUCO > 0 .or. nBanda>0
					Exit
				Endif
			Endif
		ElseIf aOrdensNiv[nForNiv] $ "BFM"
		
			BFM->(dbSetOrder(1)) //BFM_FILIAL+BFM_CODINT+BFM_ANO+BFM_MES
			If BFM->(FieldPos("BFM_UCO")) > 0 .and. BFM->(MsSeek(xFilial("BFM")+cCodInt+cAno+cMes)) .and. BFM->BFM_UCO > 0
	
			   nUCO 	:= BFM->BFM_UCO
			   nBanda := BFM->BFM_BANDA
			   
			   cAlias	:= "BFM"
			   aVigAtu	  := {cAlias,StoD(cAno+cMes+"01"),LastDate(StoD(cAno+cMes+"01"))}
			
			   BFM->(DbSetOrder(nOrdBFM))
			   BFM->(DbGoTo(nRecBFM))
			
			   RestArea(aAreaBFM)
			Endif
	   Endif
	    
		// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.	
		If nUCO > 0 .or. nBanda > 0
			Exit
		Endif
		
	Next nForNiv
	                  
	
	aadd(aRetUco,{cAlias,nUCO,nBanda,nRef,aVigAtu})
	If lHabThasMap
		__oRETUco:Set(cChavePar,aClone(aRetUco))
	Endif	
EndiF
Return(aClone(aRetUco))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ PLSINTERC  ³ Autor ³ Tulio Cesar          ³ Data ³ 20.10.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna se um pagto ou cobr. dever obedecer regras de interc. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                            
Function PLSINTERC(cTipo,cCodRda,cOpeOri,cRegPag,cRegCob)
LOCAL cCodOpeInt := ""
LOCAL lInterc    := .F.     
LOCAL cTipPre    := ""      
LOCAL nRecBAU    := BAU->(Recno())
LOCAL nOrdBAU    := BAU->(IndexOrd())   
DEFAULT cRegPag	 := ""
DEFAULT cRegCob	 := ""

If BAU->BAU_CODIGO <> cCodRda
   BAU->(DbSetOrder(1))
   BAU->(MsSeek(xFilial("BAU")+cCodRda))
Endif        

cTipPre := BAU->BAU_TIPPRE

If cTipo == "1" //Pagamento

   If     cTipPre == GetNewPar("MV_PLSTPIN","OPE") .or. cRegPag == '2' //Estou pagando um usuario meu indo a outra operadora
          lInterc    := .T.
          cCodOpeInt := BAU->BAU_CODOPE      
   ElseIf cOpeOri <> PLSINTPAD() //Estou pagando uma RDA minha atendendo um usuario de outra operadora
          If GetNewPar("MV_PLDEGRP",'0') == "1" .or. cRegPag == '1'
             lInterc    := .F.
          Else
             lInterc    := .T.
             cCodOpeInt := cOpeOri
          Endif   
   Else   //nao e intercambio, e um usuario meu rda minha
          lInterc    := .F.
          cCodOpeInt := ""
   Endif       

Else //Cobranca

   If     cOpeOri <> PLSINTPAD() .or. cRegCob == '2'
          lInterc    := .T.
          cCodOpeInt := cOpeOri
   ElseIf cTipPre == GetNewPar("MV_PLSTPIN","OPE") .or. cRegCob == '1'
          lInterc    := .F. //cobro sempre a regra contratado com meu usuario, mesmo ele sendo atendido em outra
   Else
          lInterc    := .F.
   Endif   

Endif   

BAU->(DbGoTo(nRecBAU))
BAU->(DbSetOrder(nOrdBAU))

Return({lInterc,cCodOpeInt,cTipPre})


Static Function SeekBB8Esp(cCodRDA,cCodInt,cCodLoc)
LOCAL lRet := .F.

lRet := BB8->(MsSeek(xFilial("BB8")+cCodRDA+cCodInt+Subs(cCodLoc,1,3)))

If ExistBlock("PLSBB8SK")
   lRet := ExecBlock("PLSBB8SK",.F.,.F.,{lRet,cCodRda,cCodInt,Subs(cCodLoc,1,3)})
Endif


Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSCALINS  ³ Autor ³ Daher			       ³ Data ³ 15.12.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o total do instrumentador	                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCALINS(paramixb)
LOCAL lOK      	:= .F.
LOCAL cCodInt   	:= paramixb[6]         
LOCAL cMes      := paramixb[11]
LOCAL cAno      := paramixb[12]
LOCAL aRetUS    	:= {}
LOCAL cMsg
LOCAL cCodCri   
LOCAL nVlr      := 0
LOCAL cAlias   	:= ""
LOCAL nFatMul   	:= paramixb[20]
LOCAL nVlrRea  	:= 0 //sempre zero                      
LOCAL nValorHM	:= 0
LOCAL nInd		:= 1
LOCAL nFor      := 1
LOCAL aRet      := paramixb[3] 
LOCAL aRdas		:= paramixb[34]
LOCAL cCodUnd	 	:= paramixb[35]
LOCAL aPerIns	 	:= {}

nPos := Ascan(aRdas,{ |x| AllTrim(x[1]) == AllTrim(cCodUnd) })

If nPos>0
	nFatMul := Iif( Len(aRdas[nPos])>= 10,Iif(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
EndIf

aPerIns   := PLSRTINS(cCodInt,cAno,cMes)

For nInd := 1 To Len(aRet)

	If AllTrim(aRet[nInd,1]) $ AllTrim( PLSCHMP() )
	
 		For nFor := 1 To Len(aRet[nInd,5])
   			nValorHM += aRet[nInd,5,nFor,4]
 		Next    
 		Exit
 		
	Endif
	
Next      
   
If aPerIns[1] > 0
   lOK    := .T.    
   nVlr   := (aPerIns[1]/100) * nValorHM
   cAlias := aPerIns[2]
Endif   

If lOK
	//[11] - utilizou horario especial ?
   aadd(aRetUS,{aPerIns[1],cAlias,aPerIns[1],nVlr,nVlrRea,nFatMul,"INS",0,0,'0','0'})
Else
   PLSPOSGLO(PLSINTPAD(),__aCdCri034[1],__aCdCri034[2])
   cCodCri := __aCdCri034[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   //[11] - utilizou horario especial ?
   aadd(aRetUS,{0,"",0,0,0,0,"",0,0,"0",'0'})
Endif

Return({lOK,cMsg,cCodCri,aRetUS,nVlrRea})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSRTINS   ³ Autor ³ Daher			       ³ Data ³ 15.12.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Retorna o percentual do instrumentador	                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Advanced Protheus                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSRTINS(cCodOpe,cAno,cMes)
LOCAL nPerIns    := 0
LOCAL nOrdBFM := BFM->(IndexOrd())
LOCAL nRecBFM := BFM->(Recno())

LOCAL nOrdBC5 := BC5->(IndexOrd())
LOCAL nRecBC5 := BC5->(Recno())

LOCAL cAlias  := ""

If BFM->(FieldPos("BFM_PERINS")) > 0 .And. BFM->(MsSeek(xFilial("BFM")+cCodOpe+cAno+cMes)) .And. BFM->BFM_PERINS > 0
   nPerIns := BFM->BFM_PERINS
   cAlias  := "BFM"
Endif   

BFM->(DbSetOrder(nOrdBFM))
BFM->(DbGoTo(nRecBFM))

BC5->(DbSetOrder(nOrdBC5))
BC5->(DbGoTo(nRecBC5))


Return({nPerIns,cAlias})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Objeto     ³ PLSBD3ORDEM³ Autor ³ Sandro Hoffman Lopes ³ Data ³ 18.07.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o  ³ Funcao para tratar o campo "BD3_ORDEM" de acordo com o tipo   ³±±
±±³            ³ definido no dicionario de dados. Esta funcao foi criada para  ³±±
±±³            ³ que fosse possivel manter o funcionamento do sistema nos      ³±±
±±³            ³ clientes que possuem o sistema em producao, pois o tipo deste ³±±
±±³            ³ campo foi alterado de "numerico" para "caracter".             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cCampo    -> E' o campo "BD3->BD3_ORDEM"                      ³±±
±±³            ³ nTam      -> Tamanho do campo                                 ³±±
±±³            ³ cOper     -> Qual operacao executar:                          ³±±
±±³            ³              1 - retornar o conteudo do campo. Sempre ira re- ³±±
±±³            ³                  tornar o conteudo como caracter.             ³±±
±±³            ³              2 - retornar o conteudo a gravar no campo de a-  ³±±
±±³            ³                  cordo com o tipo definido no SX3.            ³±±
±±³            ³ __ContCpo -> Conteudo que devera ser gravado no campo         ³±±
±±³            ³              Requerido quando o 3o. parametro for igual a "2" ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSBD3ORDEM(cCampo, nTam, cOper, __ContCpo)

	Local __Ret
	Default cCampo    := BD3->BD3_ORDEM
	Default nTam      := TamSX3("BD3_ORDEM")[1]
	Default cOper     := "1"
	Default __ContCpo := 0
                   
	If cOper == "1"
		If ValType(cCampo) == "N"
			__Ret := StrZero(cCampo, nTam, 0)
		ElseIf ValType(cCampo) == "C"
			__Ret := cCampo
		EndIf
	Else
		If ValType(cCampo) == "N"    
			If ValType(__ContCpo) == "N"
				__Ret := __ContCpo
			Else
				__Ret := Val(__ContCpo)
			EndIf
		ElseIf ValType(cCampo) == "C"
			If ValType(__ContCpo) == "N"
				__Ret := StrZero(__ContCpo, nTam, 0)
			Else
				__Ret := __ContCpo
			EndIf
		EndIf
	EndIf

Return __Ret
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLCALCHE  ºAutor  ³Darcio R. Sporl     º Data ³  10/20/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao criada para otimizar a busca do percentual de        º±±
±±º          ³horario especial                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLCALCHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)

Local nPerHorEsp := 0
Local aHorarios  := {}
Local cChave		:= cCodRda+cCodLoc+cCodAti+alltrim(str(Dow(dDatCir)))+cHorCir //cCodRda+cCodLoc+cCodAti+alltrim(str(Dow(dDatCir)))+cHorCir
Local cDiaSem		:= IIF(PLSFeriado(dDatCir,.T.,cCodRda,cCodLoc), "8", alltrim(str(Dow(dDatCir))))
//Local cDatPro		:= DtoS(dDatCir)
Local nPos			:= 0

//Se mudou o código do horário especial, temos que recarregar o array
If cCodAti <> __cCodAti
	__aHorEsp := {}
EndIF

If empTy(__aHorEsp) ///nPos == 0

	//criei um select para melhorar a performance
	cSql := "select distinct BAS_DIASEM, BAR_HORINI,BAR_HORFIN,BAR_VIGINI,BAR_VIGFIN,BAR_PERC from "+RetSqlName("BAS")+" BAS,"+RetSqlName("BAR")+" BAR"
	cSql += " where BAS_FILIAL = '"+xFilial('BAS')+"' "
	cSql += " and BAS_CODATI = '"+cCodAti+"'"
	cSql += " and BAS.D_E_L_E_T_ = ' ' "
	cSql += " and BAR_FILIAL = BAS_FILIAL "
	cSql += " and BAR_CODIGO = BAS_CODIGO "
	cSql += " and BAR.D_E_L_E_T_ = ' ' "
	PlsQuery(cSql,'TrbHesp')
	
	BAS->(DbSetOrder(2))
	If !TrbHesp->(Eof())
		While !TrbHesp->(Eof())
		
			AAdd(__aHorEsp, {TrbHesp->BAS_DIASEM, TrbHesp->BAR_HORINI, TrbHesp->BAR_HORFIN, TrbHesp->BAR_VIGINI, TrbHesp->BAR_VIGFIN, TrbHesp->BAR_PERC})

			TrbHesp->(DbSkip())
		Enddo
	EndIf
	TrbHesp->(DbCloseArea())
	
	__cCodAti := cCodAti

EndIf

nPos	:= aScan(__aHorEsp,{|x| x[1] == cDiaSem .AND. ;
					((x[2] <= cHorCir .AND. x[3] >= cHorCir) .OR. (EmpTy(cHorCir) .AND. x[2] == "0000" .AND. x[3] == "2359")) .AND.;
					x[4] <= dDatCir .AND. ;
					(empTy(x[5]) .OR. x[5] >= dDatCir) })

	
if nPos > 0
	nPerHorEsp := __aHorEsp[nPos][6]
EndIf

Return(nPerHorEsp)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³xBsHor    ºAutor  ³Daher			     º Data ³  13/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
//o objetivo desta funcao eh montar um array com todos horarios e minutos que estao dentro de um determinado intervalo
//por exemplo, se eu tenho o itervalo 23:33 (onze e trinta e trez da noite) e 02:22 (duas e vinte e dois da manha)
//no meu array eu vou ter:
//[1][1] = {11}
//[1][2] = {33,34,...60}
//[2][1] = {12}
//[2][2] = {1,...,60}
//[3][1] = {01}
//[3][2] = {1,...,60}
//[4][1] = {02}
//[4][2] = {1,...,22}
function plBsHor(cHorIni,cHorFin)
LOCAL aret     := {}
LOCAL nHorIni  := Val(Substr(cHorIni,1,2))
LOCAL nMinIni  := Val(Substr(cHorIni,3,2))
LOCAL nHorFin  := Val(Substr(cHorFin,1,2)) 
LOCAL nMinFin  := Val(Substr(cHorFin,3,2))
LOCAL aMinCh   := {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60}
LOCAL aMinIni  := {}
LOCAL aMinFin  := {}
LOCAL lFlag    := .T.
LOCAL lFirst   := .T.
LOCAL nI	   := 0
LOCAL nTo	   := 60
//estou preparando os arrays com os minutos pois o cliente pode parametrizar asim:
//00:30 as 00:50
If nHorIni == nHorFin
	nTo:=nHorFin
Endif 
For nI:=nMinIni to nTo
	aadd(aMinIni,nI)
Next
If nHorIni == nHorFin
	nI:=nHorIni
Else
	nI:=0
Endif 
For nI:=0 to nMinFin
	aadd(aMinFin,nI)
Next
//alimento um array com todas as horas que estao dentro do intervalo entre a hora inicial e a hora final
//por exemplo.: se a hora inicial for 10:00 (da manha) e a hora final dor 02:00 (da madrugada)
//no array vai ter: aret:= {10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,00,01,02}
//por exemplo.: se a hora inicial for 10:00 (da manha) e a hora final dor 13:00 (da tarde)
//no array vai ter: aret:= {10,11,12,13}
while lFlag	
	If nHorIni == nHorFin
		aadd(aRet,{nHorFin,aMinFin}) 
		lFlag := .F.
	Else
		If lFirst
			aadd(aRet,{nHorIni,aMinIni})
			lFirst := .f. 
		Else
			aadd(aRet,{nHorIni,aMinCh}) 
		Endif
	Endif
	nHorIni++
	If nHorIni >= 25
		nHorIni := 0
	Endif
Enddo

return aret
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSFATM   ºAutor  ³Darcio R. Sporl     º Data ³  12/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao desenvolvida para alterar a taxa de comercializacao  º±±
±±º          ³de material e medicamento por prestador.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSFATM(cCodPad,cCodPro,cCodInt,cCodRDA,cCodEsp,cCodLoc,;
					nQtd,cPadInt,cRegAte,aDadUsr,cPadCon,;
                    lCobCoPart,dDatCir,cHorCir,cTipoGuia,;
                    lCompra,cConsFt,cCdProduto,cVrProduto,nFatMul,cCodTab)
LOCAL I
LOCAL aNiveis	:= PLSESPNIV(cCodPad)
LOCAL nNiveis	:= (aNiveis[1]+1)    
LOCAL cCodAux	:= ""
LOCAL cChaveBYZ	:= ""
LOCAL nForBYZ	:= 1
Local lRet      := .F.
Local aRetFTM   := {}

//O Fator Multiplicador sera considerado somente se o cConsFt for "1"
if cConsFt == "1"


	cSql := "SELECT * FROM "+RetSqlName("BYZ")+" WHERE BYZ_FILIAL = '"+xFilial("BYZ")+"' AND BYZ_CODINT = '"+PlsIntPad()+"' AND (BYZ_CODIGO = '"+cCodRda+"'"
	cSql += " OR BYZ_CODPRO = '"+cCodPro+"' OR BYZ_CODPAD = '"+cCodPad+"') AND "+ RetSQLName("BYZ") + ".D_E_L_E_T_ = ' ' "
	cSql += " ORDER BY BYZ_CODIGO,BYZ_CODPAD,BYZ_CODTDE,BYZ_CODPRO DESC"		
	
	PLSQuery(cSql,"BYZA")
	While ! BYZA->(EOF())
		
		aFtCmp := {}		
		cIfCmp := ""

		aadd(aFtCmp,{BYZA->BYZ_CODIGO,cCodRda,!Empty(BYZA->BYZ_CODIGO)})
		aadd(aFtCmp,{BYZA->BYZ_CODPAD,cCodPad,!Empty(BYZA->BYZ_CODPAD)})
		aadd(aFtCmp,{BYZA->BYZ_CODPRO,cCodPro,!Empty(BYZA->BYZ_CODPRO)})
		
		For I:= 1 to Len(aFtCmp)
			if aFtCmp[I,3]
				if cIFCmp > ""
					cIfCmp += " .AND. '"+aFtCmp[I,1]+"' == '"+aFtCmp[I,2]+ "' "
				Else
					cIfCmp := "'"+aFtCmp[I,1]+"' == '"+aFtCmp[I,2]+"'"
				Endif
			Endif
		Next I
		if &cIfCmp
			nFatMul := BYZA->BYZ_FATORM
			lRet := .T.					
			Exit
		Else
			For nForBYZ := 1 To nNiveis
				If nForBYZ == 1
					cCodAux		:= cCodPro
					cChaveBYZ	:= xFilial("BYZ")+cCodRda+cCodInt+cCodPad+cCodPro
				Else
					cCodAux		:= Subs(cCodPro,aNiveis[2,(nForBYZ-1),1],aNiveis[2,(nForBYZ-1),2])
					cCodAux		:= cCodAux+Space(Len(BYZ->BYZ_CDNV01)-Len(cCodAux))+aNiveis[2,(nForBYZ-1),3]
					cChaveBYZ	:= xFilial("BYZ")+cCodRda+cCodInt+cCodPad+cCodAux
				Endif
		
				BYZ->(DbSetOrder(nForBYZ))
				BYZ->(MsSeek(cChaveBYZ))
		                     
				If BYZ->(Found())
					nFatMul := BYZ->BYZ_FATORM
					lRet := .T.
					Exit
				Endif
			Next nForBYZ
		Endif
		BYZA->(dbSkip())
	Enddo
	BYZA->(DbCloseArea())

	If lRet
		aRetFTM := {nFatMul,cConsFt}
	Endif
Endif

Return (aRetFTM)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLRetFatM ºAutor  ³Microsiga		     º Data ³  10/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao desenvolvida para alterar a taxa de comercializacao  º±±
±±º          ³de material e medicamento por prestador.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLRetFatM(cPadInt,cPadCon,cCodInt)
LOCAL nFatMul	:= 1
LOCAL lFator    := .F.
DEFAULT cPadInt := ""
DEFAULT cPadCon := ""    
DEFAULT cCodInt := PLSINTPAD()             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza o fator de multiplicacao para o padrao de     ³
//³ conforto...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cPadCon)
   BN5->( DbSetOrder(1) )
   If BN5->(MsSeek(xFilial("BN5")+cCodInt+cPadCon)) .And. BN5->(FieldPos("BN5_FATMUL")) > 0 .And. BN5->BN5_FATMUL > 0
      nFatMul := BN5->BN5_FATMUL
      lFator:=.T.
   Endif   
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza o fator de multiplicacao para a acomodacao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lFator 
	If ! Empty(cPadInt)
	   BI4->(DbSetOrder(1))
	   If BI4->(MsSeek(xFilial("BI4")+cPadInt)) .And. BI4->(FieldPos("BI4_FATMUL")) > 0 .And. BI4->BI4_FATMUL > 0
	      nFatMul := BI4->BI4_FATMUL
	      lFator:=.T.
	   Endif   
	Endif                                    
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nova implementacao... verificar se no produto tem um   ³
//³ fator diferente e valido...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lFator
	If ! Empty(cPadInt) .And. BI3->(FieldPos("BI3_FATMUL")) > 0 .And. BI3->BI3_FATMUL > 0
    	nFatMul := BI3->BI3_FATMUL 
    	lFator:=.T.
	Endif    
EndIf         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return nFatMul
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlVlrTabPre ºAutor  ³Microsiga         º Data ³  04/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a estrutura da nova tabela de preços, com no novo   º±±
±±º          ³sistema de valorizacao de pagamento.                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlVlrTabPre(cTabPre,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,cAlias,cCodEsp,cCodUnd)
LOCAL aRet    := {.F.,{}}
LOCAL cSql    := ""
LOCAL aAux    := {}
LOCAL nPos    := 0
LOCAL cTabAux := cTabPre
LOCAL cSqlGen := ""
LOCAL nI	   :=1

Default cFinAte 	:= ""
Default cCodTab	:= ""
Default lObsoleto := .F.
DEFAULT nPorteOri	:= 0
DEFAULT cAlias		:= ""
DEFAULT cCodEsp	:= ""
DEFAULT cCodUnd    := ""

// Ponto de entrada que permite alterar o codigo da tabela de preço na ultima hora.
If ExistBlock("PLSTABESP")
	If !Empty(cAlias)
		cTabAux := ExecBlock("PLSTABESP",.F.,.F.,{cAlias,&(cAlias)->(Recno()),cTabPre,cCodInt,cCodPad,cCodPro,dDatAnalise,;
													cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri})
		If !Empty(cTabAux)
			cTabPre := cTabAux
		Endif
	Endif		
Endif
	
If PLSALIASEX("B22") .and. PLSALIASEX("B23")

	cSqlGen := " SELECT * FROM "+ RetSqlName("B23") +" B23,"+ RetSqlName("B22") +" B22 WHERE "
	cSqlGen += " B23_FILIAL = '"+xFilial("B23")+"' "
	cSqlGen += " AND B23_CODINT = '"+cCodInt+"' "
	cSqlGen += " AND B23_CODTAB = '"+cTabPre+"' "
	cSqlGen += " AND B22_FILIAL = B23_FILIAL "
	cSqlGen += " AND B22_CODINT = B23_CODINT "
	cSqlGen += " AND B22_CODTAB = B23_CODTAB "

	cSqlGen += " AND ( "
	cSqlGen += " ( '"+dtos(dDatAnalise)+"' >= B22_DATINI ) AND "
	cSqlGen += " ( ( '"+dtos(dDatAnalise)+"' <= B22_DATFIM OR B22_DATFIM = '' ) OR ( B22_DATINI = '' AND B22_DATFIM = '' ) ) "
	cSqlGen += " ) " 
	
	cSqlGen += " AND ( "
	cSqlGen += " ( '" + dtos(dDatAnalise) + "' >= B23_VIGINI ) AND "
	cSqlGen += " ( ( '" + dtos(dDatAnalise) + "' <= B23_VIGFIM OR B23_VIGFIM = '' ) OR ( B23_VIGINI = '' AND B23_VIGFIM = '' ) ) "
	cSqlGen += " ) " 	
	
	If B22->(FieldPos("B22_TIPO")) > 0 
		If alltrim(cCodUnd) $ "HM,HMR,PPM,RCC,CIR"
			cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '1') "
		Endif
		If alltrim(cCodUnd) $ "FIL"
			cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '2') "
		Endif
		If alltrim(cCodUnd) $ "COP,COR,UCO"
			cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '3') "
		Endif
		If alltrim(cCodUnd) $ "PA,PAP,PAR"
			cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '4') "
		Endif
		If alltrim(cCodUnd) $ "TCR,VDI,VMD,VMT,VTX,REA"
			cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '5') "
		Endif
		If alltrim(cCodUnd) $ "AUX,AUR"
			cSqlGen += " AND (B22_TIPO = '' OR B22_TIPO = '6') "
		Endif	
	Endif 
	cSqlGen += " AND B23.D_E_L_E_T_ = ' ' "
	cSqlGen += " AND B22.D_E_L_E_T_ = ' ' "                  
		
	For nI:=1 to 3	
		cSql := cSqlGen
		If nI==1
			If B23->(FieldPos("B23_CDPAD1")) > 0
				cSql += " AND B23_CDPAD1 = '"+cCodPad+"' "
				cSql += " AND B23_CDPRO1 = '"+cCodPro+"' "
				cSql += " AND B23_CDPAD2 = '"+cCodPad+"' "
				cSql += " AND B23_CDPRO2 = '"+cCodPro+"' "
			EndIf
			 
		ElseIF nI ==2
			If B23->(FieldPos("B23_CDPAD1")) > 0
				cSql += " AND B23_CDPAD1 = '"+cCodPad+"' "
				cSql += " AND B23_CDPAD2 = '"+cCodPad+"' "
				cSql += " AND '"+cCodPro+"' BETWEEN B23_CDPRO1 AND B23_CDPRO2 "
			EndIf
		Elseif nI==3
			If B23->(FieldPos("B23_CDPAD1")) > 0
				cSql += " AND '"+cCodPro+"' BETWEEN B23_CDPRO1 AND B23_CDPRO2 "
			EndIf
		Endif	
		If B22->(FieldPos("B22_TIPO")) > 0 
			cSql += " ORDER BY B22_TIPO DESC "
		Endif
		//Ponto de entrada para manipular a Query que busca o evento dentro da nova rotina de tabela de preço
		If ExistBlock("PLVLRQRY")
			cSql :=	ExecBlock("PLVLRQRY",.F.,.F.,{cSql}) 
		EndIf
		PlsQuery(cSql, "TRB1")
	
		// Armazena registros encontrados.
		aAux := {}
		If !TRB1->(Eof())
			TRB1->( dbEval({ || Aadd(aAux, {TRB1->B23_REGATE, TRB1->B23_FINATE, TRB1->R_E_C_N_O_}) }) )
		Endif
		TRB1->( dbCloseArea() )
	
		If Len(aAux) > 0
			aRet := PlVlrRetTab(aAux,cRegAte,cFinAte,dDatAnalise,cCodInt,lObsoleto,nPorteOri,cCodPad,cCodPro,cCodTab)
		Endif
		If aRet[1]
			exit
		Endif
	Next
	
Endif

//Ponto de entrada para manipular a aRet com os dados da tabele de preço
if ExistBlock("PLVLRET")
	
	if empty(cAlias)
	    cAlias := "BFM"
	endif
	   
	aRet := execBlock("PLVLRET",.F.,.F.,{cAlias,&(cAlias)->(Recno()),aRet,cTabPre,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri}) 
endIf

Return(aRet)
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSVLRPRO ºAutor  ³Microsiga           º Data ³  04/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlVlrRetTab(aAux,cRegAte,cFinAte,dDatAnalise,cCodInt,lObsoleto,nPorte,cCodPad,cCodPro,cCodTab)
LOCAL aRet := {.F.,{}}
LOCAL _aTabVlrUS	:= {}
LOCAL _aTabVlrFM	:= {}
LOCAL _aTabVlrUC	:= {}
LOCAL _aTabVlrPA	:= {}
LOCAL nBandaPorte 	:= 0
LOCAL nVlrPorte		:= 0
LOCAL _aCompTmp		:= {}

DEFAULT lObsoleto	:= .F.
DEFAULT nPorte		:= 0
DEFAULT cCodTab     := ""

// Alinha variaveis.                                         
cFinAte := Alltrim(cFinAte)
cRegAte := Alltrim(cRegAte)

// pesquisa Regime de Atedimento Especifico + Finalidade de Atendimento.
nPos := Ascan(aAux,{|x| Alltrim(x[2]) == cFinAte .and. Alltrim(x[1]) == cRegAte}) // ok

// pesquisa Regime de Atedimento Geral + Finalidade de Atendimento.
If nPos == 0
	nPos := Ascan(aAux,{|x| Alltrim(x[2]) == cFinAte .and. Alltrim(x[1]) == "3"}) // Ok
Endif

// Pesquisa apenas a finalidade de atendimento.
If nPos == 0
	nPos := Ascan(aAux,{|x| Alltrim(x[2]) == cFinAte .and. Alltrim(x[1]) == ""})   // ok
Endif

If GetNewPar("MV_PLSCPRC","0") == "1"//nao precisa mais da chamada recursiva

	If nPos == 0	// Pesquisa apenas o regime de atendimento especifico.
		nPos := Ascan(aAux,{|x| Alltrim(x[2]) == "" .and. Alltrim(x[1]) == cRegAte }) // ok
	Endif 
	
	// Pesquisa apenas o regime de atendimento Geral (Ambas).
	If nPos == 0
		nPos := Ascan(aAux,{|x| Alltrim(x[2]) == "" .and. Alltrim(x[1]) == "3"}) // ok
	Endif
	
	// Caso nao encontre ocorrencias especificas, pesquisa por ocorrencias genericas.
	If nPos == 0
		nPos := Ascan(aAux,{|x| Alltrim(x[2]) == "" .and. Alltrim(x[1]) == ""}) // ok
	Endif
Endif
// Encontrou uma ocorrencia.
If nPos > 0
	// Posiciona o item da tabela de preço.
	B23->( dbGoto(aAux[nPos][3]) )
	
	If !B23->( Eof() )
		// Informacoes da tabela de US, caso ela tenha sido preenchida.
		If !Empty(B23->B23_CDTBUS)
			_aTabVlrUS := PlTabVlr(B23->B23_CDTBUS,dDatAnalise,cCodInt,nPorte,.F.)
		Endif
	
		// Informacoes da tabela de Filme, caso ela tenha sido preenchida.
		If !Empty(B23->B23_CDTBFM)
			_aTabVlrFM := PlTabVlr(B23->B23_CDTBFM, dDatAnalise,cCodInt,nPorte,.F.)
		Endif
	
		// Informacoes da tabela de UCO, caso ela tenha sido preenchida.
		If !Empty(B23->B23_CDTBUC)
			_aTabVlrUC := PlTabVlr(B23->B23_CDTBUC, dDatAnalise,cCodInt,nPorte,.F.)
		Endif
	         
		// Porte anestesico.
		if B23->(FieldPos("B23_CDPTAN")) > 0 .and. !empty(B23->B23_CDPTAN)
			
			if !empty(B23->B23_PORTAN) .and. B23->B23_PORTAN <> nPorte
				nPorte := B23->B23_PORTAN
			endIf
			
			_aTabVlrPA := PlTabVlr(B23->B23_CDPTAN, dDatAnalise,cCodInt,nPorte,.t.)
			
			//valor do porte B28_VALOR o porte nPorteOri tem que ser igual ao B28_PTANES
			if len(_aTabVlrPA) > 0 
				nVlrPorte := _aTabVlrPA[3]				
			endif
		endIf
		
		//Se todas as tabelas de referencia de valor estiverem vazias e so o cod da tde estiver preenchido o sistema
		//vai buscar a referencia daquela TDE.. 
       if Empty(B23->B23_CDTBUC) .and.   Empty(B23->B23_CDPTAN) .and. Empty(B23->B23_CDTBFM) .and. Empty(B23->B23_CDTBUS) .and. !Empty(B23->B23_CODTDE) 
		  	_aCompTmp := PLSCOMEVE(B23->B23_CODTDE,cCodPad,cCodPro,cCodInt,dDatAnalise)
		endif
		
		// Banda para porte anestesico.
		If B23->(FieldPos("B23_BANPTA")) > 0 
			nBandaPorte := B23->B23_BANPTA
		Else
			nBandaPorte := 0
		Endif
	
		aRet := {.T., {B23->( Recno() ),;	// 01 - Nr Registro B23
			B23->B23_CODTAB,;				// 02 - Codigo da tabela de preco
			B23->B23_CDPAD1,;				// 03 - Codigo da tabela de procedimento De
			B23->B23_CDPRO1,;				// 04 - Codigo do procedimento De
			B23->B23_CDPAD2,;				// 05 - Codigo da tabela de procedimento Ate
			B23->B23_CDPRO2,;				// 06 - Codigo do procedimento Ate
			B23->B23_CODTDE,;				// 07 - Codigo da TDE
			_aTabVlrUS,;					// 08
			B23->B23_QTDUS,;				// 09
			B23->B23_BANDUS,;				// 10
			_aTabVlrFM,;					// 11
			B23->B23_QTDFM,;				// 12
			B23->B23_BANDFM,;				// 13
			_aTabVlrUC,;					// 14
			B23->B23_QTDUC,;				// 15
			B23->B23_BANDUC,;				// 16
			"",;							// 17
			nPorte,;						// 18
			B23->B23_REGATE,;				// 19
			B23->B23_FINATE,;				// 20
			B22->B22_DESCRI,;				// 21
			IIf (B22->(FieldPos("B22_OBSERV")) > 0, B22->B22_OBSERV, ""),; //22  B22->B22_OBSERV,;				// 22			
			Iif(Len(_aTabVlrUS)>0,.T.,.F.),;// 23 Se nao tiver tabela de US, nao poderá considerar o Porte Anestesico.
			nBandaPorte,;					// 24 Banda para o porte anestesico.
			nVlrPorte,;                     // 25 Valor do porte em reais
			_aCompTmp,;						//26 composicao alternativa da tde
			B23->B23_BANDAR,;				//27 - banda p rece
			B23->B23_BANDAP,;				//28 - banda para pagar
			B23->B23_VRPPP,; 				//29- valor em real para pgamento PRE PAGAMENTO
			B23->B23_VRRPP,;				//30- valor em real para recebimento PRE PAGAMENTO
			B23->B23_VRPCO,;				//31 - valor em real para pagameto CUSTO
			B23->B23_VRRCO,;				// 32 - valor em real para recebimento CUSTO
			B23->B23_PERACR,;				// 33 - Percentual de Acrescimo
			B23->B23_PERDES}}				// 34 - Percentual de Desconto

	Endif
Endif

Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlTabVlr  ºAutor  ³Microsiga           º Data ³  04/03/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a referencia de acordo com a tabela e com a        º±±
±±º          ³ vigencia ativa na data do procedimento.                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlTabVlr(cCodTab,dDatAnalise,cCodInt,nPorteOri,lPorte)
Local aRet 			:= {}
LOCAL nValor		:= 0
local lOk			:= .f.
DEFAULT lPorte 		:= .f.
DEFAULT nPorteOri 	:= ""

if B28->( MsSeek(xFilial("B28")+cCodInt+cCodTab) )

	while !B28->( Eof() ) .and. B28->B28_CODINT == cCodInt .and. B28->B28_CODTAB == cCodTab
	
		if PLSINTVAL("B28","B28_VIGINI","B28_VIGFIM",dDatAnalise)  		
			
			nValor  := B28->B28_VALOR
			lOk		:= .t.
			
			if lPorte .and. B28->(FieldPos("B28_PTANES")) > 0
			 
				if B28->B28_PTANES != nPorteOri
					nValor 	:= 0
					lOk		:= .f.
				endIf  					
			endIf
			
			aRet := {B28->( Recno() ), B28->B28_SEQUEN, nValor, B28->B28_VIGINI, B28->B28_VIGFIM }
			
			if lOk
				exit
			endIf	
			
		endIf
		
		B28->( dbSkip() )
	endDo
	
endIf

return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLVLDBA8  ºAutor  ³Totvs           	 º Data ³  12/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Valida a tabela                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLVLDBA8(cCodInt,cCodPad,cCodPro,cCodTab,cAlias,aCodTab,dDatAnalise)
LOCAL lRet 	:= .F.   
LOCAL j		:= 0       
LOCAL cSql  := '' 
DEFAULT dDatAnalise := dDataBase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se a tabela ainda nao existe
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cCodTab)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Varifica se existe
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BA8->( DbSetOrder(1) )//BA8_FILIAL, BA8_CODTAB, BA8_CDPADP, BA8_CODPRO
	If !BA8->( MsSeek(xFilial("BA8")+ cCodInt + cCodTab + cCodPad + cCodPro) )
		cCodTab := ""
		cAlias  := ""
	Else
		//nao basta eu procurar o procedimento eu tb tenho que procurar se a vigencia dele esta valida
		cSql := 'SELECT R_E_C_N_O_ REC from '+RetSqlName('BD4')
		cSql += " where BD4_FILIAL = '"+xFilial('BD4')+"'  "
		cSql += " and   BD4_CODTAB = '"+BA8->BA8_CODTAB+"' "
		cSql += " and   BD4_CDPADP = '"+BA8->BA8_CODPAD+"' "
		cSql += " and   BD4_CODPRO = '"+BA8->BA8_CODPRO+"' "
		If !Empty(dDatAnalise)
			cSql += " and   ( '"+dtos(dDatAnalise)+"' >= BD4_VIGINI  OR BD4_VIGINI = '' )  "
			cSql += " and   ( '"+dtos(dDatAnalise)+"' <= BD4_VIGFIM OR BD4_VIGFIM = '' )  "
		Endif
		cSql += " and   D_E_L_E_T_ = ' ' "
		PlsQuery(cSql,'TrbBD4')
			
		If !TrbBD4->(Eof()) .and. TrbBD4->rec > 0
			lRet := .T.
		Endif
		TrbBD4->(DbCloseArea())
	EndIf
ElseIf Len(aCodTab) > 0
	
	BA8->(DbSetOrder(1))//BA8_FILIAL, BA8_CODTAB, BA8_CDPADP, BA8_CODPRO
	For j:=1 to len(aCodTab)
		If !BA8->( MsSeek(xFilial("BA8")+ cCodInt+ aCodTab[j] + cCodPad + cCodPro) )
			cCodTab := "" 
			cAlias  := ""
		Else
			//nao basta eu procurar o procedimento eu tb tenho que procurar se a vigencia dele esta valida
			cSql := 'SELECT R_E_C_N_O_ REC from '+RetSqlName('BD4')
			cSql += " where BD4_FILIAL = '"+xFilial('BD4')+"'  "
			cSql += " and   BD4_CODTAB = '"+BA8->BA8_CODTAB+"' "
			cSql += " and   BD4_CDPADP = '"+BA8->BA8_CODPAD+"' "
			cSql += " and   BD4_CODPRO = '"+BA8->BA8_CODPRO+"' "
			If !Empty(dDatAnalise)
				cSql += " and   ( '"+dtos(dDatAnalise)+"' >= BD4_VIGINI  OR BD4_VIGINI = '' )  "
				cSql += " and   ( '"+dtos(dDatAnalise)+"' <= BD4_VIGFIM OR BD4_VIGFIM = '' )   "
			Endif
			cSql += " and   D_E_L_E_T_  = ' ' "
			PlsQuery(cSql,'TrbBD4')
			
			If !TrbBD4->(Eof()) .and. TrbBD4->rec > 0					
				cCodTab := aCodTab[j] 
				cAlias  := "BH0"
				lRet 	:= .T. 
			Endif
			TrbBD4->(DbCloseArea())
		Endif		
		     
		// Sai ao encontrar.
		If lRet
			Exit
		Endif
    Next
EndIf         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLCHREMTB ºAutor  ³Totvs           	 º Data ³  17/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Checa se o procedimento existe na TDE amarrada ao estado   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Valoracao de Procedimentos do Protocolo de Reembolso       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLCHREMTB(cCodPro,cCodTab)
Local aAreaBA8	:= BA8->(GetArea())
Local lRet		:= .F.

if len(allTrim(cCodTab))==3
	cCodTab := plsIntPad()+cCodTab
endIf

DbSelectArea("BA8")
BA8->(DbSetOrder(4)) //BA8_FILIAL+BA8_CODPRO+BA8_CODTAB

lRet := BA8->(DbSeek(xFilial("BA8")+cCodPro+cCodTab))

RestArea(aAreaBA8)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSDISTAUX   ºAutor  ³Microsiga        º Data ³  06/09/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tratamento para os casos em que há dois ou mais procedimentos º±±
±±º          ³cirurgicos na mesma Guia Devemos pegar o procedimento de maiorº±±
±±º          ³valor e verificar a quantidade de AUX  e aplicar aos outros   º±±   
±±º          ³procedimentos	que tenham menos AUX, para atender as regras da º±±
±±º          ³ CBHPM item 5.2.(CAPESSESP)								    º±±   
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                   	    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDISTAUX(cChvBD6,aCompTmp,aDadUsr,aAuxCBHPM)
Local aAreaBD6 := BD6->(GetArea())
Local aAreaBD7 := BD7->(GetArea())
Local aPrcsCir := {.F.,{}} //Procedimentos cirurgicos encontrados
Local nCompTmp := 0 //Indice para percorrer o array da composicao
Local aVetAux  := {} //Quantidade de auxiliares no evento
Local cPortEve := "" //Porte do evento
Local nRecBD6  := 0 //Primeiro registro do BD6 encontrado
Local nTamFld  := TamSX3("BD4_PORMED")[1]
Local nPosEve  := 0 //Posicao do evento
Local i		   :=0
Local nPosBD7  :=0
Local nVlrAux  :=0 
Local aAreaUNL	:= {}
Local cUniAux		:= GetNewPar("MV_PLSCAUX","AUX")
Local nPosCBHPM	:= 0
Local nNumGuiZ	:= 0
Local nSequenZ	:= 0
Local aMaiorPorte	:= {} //O procedimento de maior porte pode estar esparramado em guias pelo PEG... cada uma com uma composição..
Local nI			:= 1
Local aColsPEG	:= {}
Private aTrbBD7 := {}
Private aCols   := {}
Private aHeader := {}
Default aCompTmp := {} //Composicao do procedimento
Default aDadUsr	:= {}
Default aAuxCBHPM	:= {}


dbSelectArea("BR8")
BR8->(dbSetOrder(1))
dbSelectArea("BD6")
BD6->(dbSetOrder(1))
BD6->(msSeek(cChvBD6))
nRecBD6 := BD6->(Recno())

If (empTy(aAuxCBHPM))
	//Procuro nos itens gravados da guia
	While !BD6->(Eof()) .And. cChvBD6 == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
		
		If BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO))) .And. BR8->BR8_TIPEVE == "2" //Evento cirurgico
			
			aVetAux  := {}
			cPortEve := ""
			aCompTmp := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)//Carrego a composicao do evento
			
			For nCompTmp := 1 TO Len(aCompTmp)
				
				If aCompTmp[nCompTmp,1] == cUniAux//Guardo os auxilizares encontrados na composicao
					aAdd(aVetAux,{aCompTmp[nCompTmp,1],aCompTmp[nCompTmp,2],aCompTmp[nCompTmp,3],aCompTmp[nCompTmp,15]})//{AUX,Ordem,Referencia(1o,2o,...),CodTab}
				EndIf
				If aCompTmp[nCompTmp,1] == "PPM"
					cPortEve := aCompTmp[nCompTmp,12]//Porte do evento (1A,1B,...)
				EndIf
				
			Next nCompTmp
			
			If Len(aVetAux) > 0//Monto a matriz de procedimentos cirurgicos com auxiliares
				aAdd(aPrcsCir[2],{BR8->BR8_CODPAD,BR8->BR8_CODPSA,BD6->BD6_CODOPE,BD6->BD6_DATPRO,AllTrim(Replicate("0",nTamFld-Len(AllTrim(cPortEve))) + cPortEve),aVetAux,BD6->(RECNO())})//{CodPad,CodPro,CodOpe,DatPro,Porte,aVetAux}
			EndIf
			
		EndIf
		
		BD6->(dbSkip())
		
	EndDo

	aAuxCBHPM := aClone(aPrcsCir)
Else	
	nPosCBHPM := aScan(aAuxCBHPM, {|x| x[1] == BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO) .AND. x[2] == BD6->BD6_DATPRO})
	
	If nPosCBHPM > 0
	
		For nI := 1 To Len(aAuxCBHPM)
			If aAuxCBHPM[nI][1] == aAuxCBHPM[nPosCBHPM][1] .AND. aAuxCBHPM[nI][2] == aAuxCBHPM[nPosCBHPM][2] .AND. aAuxCBHPM[nI][5] == aAuxCBHPM[nPosCBHPM][5]
				Aadd(aMaiorPorte, nI)
			EndIf
		Next
		aPrcsCir := aClone(aAuxCBHPM[nPosCBHPM][3])
		aCompTmp := aClone(aAuxCBHPM[nPosCBHPM][4])
	
	EndIf
EndIf

//BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
BP1->(DbSetOrder(1))
If Len(aPrcsCir[2]) > 0
	
	aPrcsCir[1] := .T. //Indicao de que a guia possui eventos cirurgico com AUX
 	aSort(aPrcsCir[2],,,{|x,y| AllTrim(Str(Len(x[6])))+AllTrim(x[5]) < AllTrim(Str(Len(y[6])))+AllTrim(y[5])})//Ordeno os eventos pelo porte e qtde de auxiliares
	nPosEve := Len(aPrcsCir[2]) //Posicao do evento com maior porte e qtde de auxiliares
	If EmpTy(aCompTmp)
		aCompTmp := PLSCOMEVE(aPrcsCir[2,nPosEve,6,1,4],aPrcsCir[2,nPosEve,1],aPrcsCir[2,nPosEve,2],aPrcsCir[2,nPosEve,3],aPrcsCir[2,nPosEve,4])//Carrego a composicao do evento
	EndIf	
	
	If !(Empty(aMaiorPorte))

		BD7->(dbSetOrder(2))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO+BD7_CODUNM+BD7_NLANC
		Store Header "BD7" TO aHeader For .T.

		For nI := 1 To Len(aMaiorPorte)
		
			//BD6->(dbGoTo(aPrcsCir[2,nPosEve,7]))  // posiciono no evento que tem o maior numero de auxiliares
			BD6->(DbGoTo(aAuxCBHPM[aMaiorPorte[nI]][3][2,1,7]))
			BD7->( msSeek( BD6->( BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+aPrcsCir[2,nPosEve,1]+aPrcsCir[2,nPosEve,2]+cUniAux)))//Posiciona no evento de maior porte e qtde de auxiliares
			cChvBD7 := BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO)
			
			Store COLS "BD7" TO aCols FROM aHeader VETTRAB aTrbBD7 While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) == cChvBD7 ;
			for BD7->BD7_CODUNM == cUniAux
			If Len(aCols) > 0
				AAdd(aColsPEG, aCols)
			EndIf
	
		Next
	
	EndIf	

	for nI := 1 To Len(aColsPEG)
		aCols	  := aClone(aColsPEG[nI])
		aColsBkp := aClone(aCols)
		nCodPro  := aScan(aHeader,{|x| x[2] == "BD7_CODPRO"})
		nNlanc   := aScan(aHeader,{|x| x[2] == "BD7_NLANC "})
		nSequen  := aScan(aHeader,{|x| x[2] == "BD7_SEQUEN"})
		nAnoPag  := aScan(aHeader,{|x| x[2] == "BD7_ANOPAG"})
		nMesPag  := aScan(aHeader,{|x| x[2] == "BD7_MESPAG"})
		nNumGuiZ := aScan(aHeader,{|x| x[2] == "BD7_NUMERO"})
		nSequenZ := aScan(aHeader,{|x| x[2] == "BD7_SEQUEN"})
		nCoefUti := aScan(aHeader,{|x| x[2] == "BD7_COEFUT"})
		nVlrMan  := aScan(aHeader,{|x| x[2] == "BD7_VLRMAN"})   
		nVlrPag  := aScan(aHeader,{|x| x[2] == "BD7_VLRPAG"})   
		nVlrBpr  := aScan(aHeader,{|x| x[2] == "BD7_VLRBPR"})   
		nAliasUs := aScan(aHeader,{|x| x[2] == "BD7_ALIAUS"})   
		nCodTpa  := aScan(aHeader,{|x| x[2] == "BD7_CODTPA"})   
		nVlrApr  := aScan(aHeader,{|x| x[2] == "BD7_VLRAPR"})   
		
		BD6->(dbSeek(cChvBD6))//vou para o primeiro procedimento da guia
		While !BD6->(Eof()) .And. cChvBD6 == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
			
			If BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO))) .And. BR8->BR8_TIPEVE == "2" //Evento cirurgico
				
				aCols := aClone(aColsBkp)
				
				For nCompTmp := 1 TO Len(aCompTmp)//Vou percorrer a composicao do procedimento de maior porte
					
					If aCompTmp[nCompTmp,1] != cUniAux//Se nao for auxiliar ja descarto
						Loop
					EndIf
					
					cSqlBD7 := "SELECT R_E_C_N_O_ FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
					cSqlBD7 += "BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' AND "
					cSqlBD7 += "BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND " //BD7_NUMERO = '" + BD6->BD6_NUMERO + "' AND "
					cSqlBD7 += "BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_CODPAD = '" + BD6->BD6_CODPAD + "' AND "
					cSqlBD7 += "BD7_CODPRO = '" + BD6->BD6_CODPRO + "' AND BD7_CODUNM = '" + aCompTmp[nCompTmp,1] + "' AND "
					cSqlBD7 += "BD7_NLANC  = '" + StrZero(aCompTmp[nCompTmp,3],2) + "' AND "
					cSqlBD7 += "D_E_L_E_T_ = ' '"
					cSqlBD7 := ChangeQuery(cSqlBD7)
					dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlBD7),"TRBBD7",.F.,.T.)
					nPosBD7 := aScan(aCols,{|x| x[nNlanc] == StrZero(aCompTmp[nCompTmp,3],2)})//Encontro posicao do auxiliar no acols
					
					If TRBBD7->(Eof()) .And. nPosBD7 > 0//Se nao encontrou BD7 para esse auxiliar, vou gravar BD7
					    //Buscar os Valores da Guia para o no calculo dos auxiliares, como ainda não tenho o valor do BD6 tenho que buscar o valor via função.
						If !(empTy(aDadUsr))
							If EmpTy(aDadUsr) .AND. !(empTy(PLSGETUSR()))
								aDadUsr := PLSGETUSR()
							elseIf EmpTy(aDadUsr) .AND. empTy(PLSGETUSR())
								aDadUsr := PLSDADUSR(BD6->BD6_CODOPE+BD6->BD6_CODEMP+BD6->BD6_MATRIC+BD6->BD6_TIPREG+BD6->BD6_DIGITO,"1",NIL,BD6->BD6_DATPRO,NIL,NIL,NIL,NIL,.T.,NIL)
							EndIf					
						EndIf
						
	//					aValor := PLSCALCEVE(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_MESPAG,BD6->BD6_ANOPAG,;
	//							BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,;
	//							BD6->BD6_CODLOC,BD6->BD6_QTDPRO,BD6->BD6_DATPRO,aDadUsr[48],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT"),nil,BD6->BD6_VLRAPR,aDadUsr,NIL,;
	//							nil,nil,nil,nil,nil,nil,nil,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
	//							nil,nil,nil,nil,nil,BD6->BD6_TIPGUI,.F.,BD6->BD6_VLRAPR,nil,nil,;
	//							nil,BD6->BD6_CODLOC,nil,nil,BD6->BD6_QTDPRO,BD6->BD6_QTDPRO,nil,nil,BD6->BD6_SEQUEN,;
	//							,,nil,nil,nil,nil,nil,nil,nil,nil,nil) 
								
						// Verifico a porentagem do auxiliar					 
						If BP1->( DBSeek( xFilial("BP1") + BD6->BD6_CODOPE + BD6->BD6_CODTAB + aCompTmp[nCompTmp,1] ) ) .AND. !( aCompTmp[nCompTmp,1] == "AUA" )
	  						 While BP1->(!Eof()) .And. BP1->( BP1_FILIAL + BP1_CODINT + BP1_CODTAB + BP1_CODFUN ) == xFilial("BP1") + BD6->BD6_CODOPE + BD6->BD6_CODTAB + aCompTmp[nCompTmp,1] 
						     	If 	Val(aCols[nPosBD7,nCodTpa])  == BP1->BP1_NUMAUX
	            					nVlrAux	:= BP1->BP1_PERCAX
						            Exit
	            				Endif
							 	BP1->(DbSkip())
							 Enddo
						Endif
						
						If BD7->( msSeek( BD6->( BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6->BD6_CODPAD+BD6->BD6_CODPRO)))//Posiciona no evento de maior porte e qtde de auxiliares
							cChvBD7 := BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) 
	
							aCols[nPosBD7,nCodPro] := BD6->BD6_CODPRO
							aCols[nPosBD7,nSequen] := BD6->BD6_SEQUEN
							aCols[nPosBD7,nAnoPag] := BD6->BD6_ANOPAG
							aCols[nPosBD7,nMesPag] := BD6->BD6_MESPAG  
							aCols[nPosBD7,nSequenZ] := BD6->BD6_SEQUEN
							aCols[nPosBD7,nNumGuiZ] := BD6->BD6_NUMERO
							aCols[nPosBD7,Len(aCols[nPosBD7])] := .F.
							aCols[nPosBD7,nAliasUs] := "BP1"   
							
						Endif
						
					ElseIf nPosBD7 > 0//Mas se ja tenho BD7 para esse auxiliar, tiro ele do aCols
						aDel(aCols,nPosBD7)
						aSize(aCols,Len(aCols)-1)
					EndIf
					
					TRBBD7->(dbCloseArea())
					
				Next nCompTmp
	
			Else
				aCols := {}
			EndIf
			
			If Len(aCols) > 0//Acrescento os auxiliares na guia
				PLUPTCOLS("BD7",aCols,aHeader,{},3,{},.F.)
				//Deleto as composições UNL, caso haja, para os que adicionamos o AUX, pra isso vou guardar as chaves aqui pro seek lá no final
				aadd(aAreaUNL, BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))
				aCols := {}
			EndIf
			BD6->(dbSkip())		
		EndDo
	Next
EndIf

//Aqui deletamos a composição UNL, que se a guia foi importada por XML vai ter gerado pra esse AUX
BD7->(DbsetOrder(1))
For nCompTmp := 1 To Len(aAreaUNL)
	If BD7->(MsSeek(xFilial("BD7") + aAreaUNL[nCompTmp] + "UNL"))                                                           
		BD7->(RecLock("BD7", .F.))
			BD7->(DbDelete())
		BD7->(MsUnLock())
	EndIf
Next
RestArea(aAreaBD6)
RestArea(aAreaBD7)

Return({aCompTmp,Iif(nPosEve > 0,aPrcsCir[2,nPosEve,1],""),Iif(nPosEve > 0,aPrcsCir[2,nPosEve,2],"")})
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLEQUAAUX ºAutor  ³Totvs           	 º Data ³  15/01/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Esta funcao equaliza a composicao do evento a ser valoriza º±±
±±º          ³ do com o evento de referencia                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLEQUAAUX(aCompRef,cCodPadRef,cCodProRef,aComEve,cCodPad,cCodPro)
Local nEveRef := 0 //Indice do evento referencia
Local nEveVlr := 0 //Indice do evento que esta sendo valorizado

For nEveRef := 1 To Len(aCompRef)

	If aCompRef[nEveRef,1] != "AUX" //So me interessa os auxiliares
		Loop
	EndIf
	If aScan(aComEve,{|x| x[1] == aCompRef[nEveRef,1] .And. x[3] == aCompRef[nEveRef,3]}) == 0
		aAdd(aComEve,aCompRef[nEveRef])
	EndIf

Next nEveRef

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSUNMAUA ºAutor  ³ TOTVS S/A          º Data ³  05/02/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao criada para criar a composicao nao prevista de anes  º±±
±±º          ³tesista num evento                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSUNMAUA(pCodInt,pCodTab,pUnMed,pSeqPor,pDatPro,pTamAre)
Local aRetUnm := Array(pTamAre)
Local cQryTrb := ""
Local lFieldPos := BKF->(FieldPos("BKF_VIGINI")) > 0 .And. BKF->(FieldPos("BKF_VIGFIN")) > 0

dbSelectArea("BD3")
BD3->(dbSetOrder(1))
BD3->(msSeek(xFilial("BD3")+pUnMed))

/*vou pegar o valor do pSeqPor referente a tabela */
cQryTrb := "SELECT BKF_COEFIC, BKF_VLRREA, BKF_VIGINI, BKF_VIGFIN FROM " + RetSqlName("BKF")
cQryTrb += " WHERE BKF_FILIAL = '"+ xFilial("BKF") +"' AND BKF_CODINT = '"+ pCodInt +"' AND BKF_CODTAB = '"+ pCodTab +"' AND "
If lFieldPos
	cQryTrb += "( (BKF_VIGINI <= '"+ DTOS(pDatPro) +"' AND BKF_VIGFIN >= '"+ DTOS(pDatPro) +"') OR (BKF_VIGINI <= '"+ DTOS(pDatPro) +"' AND BKF_VIGFIN = '        ') OR (BKF_VIGINI = '        ' AND BKF_VIGFIN <= '        ') ) "
EndIf
cQryTrb += "AND BKF_SEQPOR = '"+ pSeqPor +"' AND D_E_L_E_T_=' '"
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQryTrb),"TRBKF",.F.,.T.)

If !TRBKF->(Eof())
	aRetUnm[01] := pUnMed
	aRetUnm[02] := BD3->BD3_ORDEM
	aRetUnm[03] := Val(pSeqPor)
	aRetUnm[04] := 0
	aRetUnm[05] := 0
	aRetUnm[06] := BD3->BD3_RDMAKE
	aRetUnm[07] := BD3->BD3_UNIDAD
	aRetUnm[08] := BD3->BD3_TIPVAL
	aRetUnm[09] := "0"
	aRetUnm[10] := ""
	aRetUnm[11] := ""
	aRetUnm[12] := ""
	aRetUnm[13] := ""
	aRetUnm[14] := ""
	aRetUnm[15] := pCodTab
	aRetUnm[16] := ""
	aRetUnm[17] := ""
	aRetUnm[18] := .F.
	aRetUnm[19] := 0
Else
	aRetUnm := {}
EndIf

TRBKF->(dbCloseArea())

Return aRetUnm

/* Verificando a viabilidade de implementação dessa alteração
Static function NaoEsta(cCodUnm, aPartic)

Local lRet := .F.
Local aArea	:= BKC->(getArea())
Local cCodInt	:= PLSINTPAD()
Local nI		:= 0

BKC->(DbsetOrder(1))
If !EmpTy(aPartic)
	For nI := 1 To Len(aPartic)
		If !( BKC->(MsSeek(xFilial("BKC") + cCodUnm + cCodInt + aPartic[nI][1])) )
			lRet := .T.
			exit
		EndIf
	Next
EndIf

restArea(aArea)

Return lret
*/                         

/*/{Protheus.doc} PLSReaVal
Utiliza o primeiro calculo dentro de uma mesma combinação e janela de periodo como base para todos os outros que venham a ser calculados.

@type 		function
@author  	tuliocesar
@param		cTipo, caracter, tipo de analise a ser feita (UCO, RETREA, RETTAB)
@param		cCodRda, caracter, Código da Rda
@param		cCodLoc, caracter, Codigo do Local de Atendimento da RDA
@param		cCodEsp, caracter, Codigo da Especialidade
@param		cCodPad, caracter, Codigo do Tipo de Evento
@param		cCodPro, caracter, Codigo do Evento
@param		cCodUnd, caracter, Codigo da Unidade de Medida
@param		lCobCoPart, logico, .T. para uma demanda de calculo de co-participação e .F. para calculo de pagamento a RDA
@param		cAno, caracter, Ano da Competencia da Guia
@param		cMes, caracter, Mes da Competencia da Guia                                                               
@param      nFatMul, numerico, Fator multiplicador do movimento
@param      dDatPro, data, data do evento
@param      cCodPla, caracter, codigo do plano do beneficiário
@version 	P12
@since		23.02.17
/*/
Function PLSReaVal(cTipo,cCodRda,cCodLoc,cCodEsp,cCodPad,cCodPro,cCodUnd,lCobCoPart,cAno,cMes,nFatMul,dDatPro,cCodPla)
LOCAL cSQL
LOCAL nRef        := 0
LOCAL cAlias      := ""                       
LOCAL cCodTab     := ""                                                                     
LOCAL lCobCoPart  := .F.
LOCAL nRefTDE     := 0
LOCAL nValor      := 0          
LOCAL cTipAna     := GetNewPar("MV_PLSRADP","1")
LOCAL cAnoMov     := subs(dtos(dDatPro),1,4)
LOCAL cMesMov     := subs(dtos(dDatPro),5,2)
LOCAL cDatIni
LOCAL cDatFim
LOCAL cAnoBusca   
LOCAL cMesBusca

If cTipAna == "1" //Data que ocorreu o evento
   cDatIni   := cAnoMov+cMesMov+"01"
   cDatFim   := cAnoMov+cMesMov+"31"
   cAnoBusca := cAnoMov
   cMesBusca := cMesMov
Else
   cAnoBusca := cAno
   cMesBusca := cMes
Endif

If     cTipo == "RETREA"   
       B5M->(DbSetOrder(1))
       If B5M->(DbSeek(xFilial("B5M")+cCodRda+cCodLoc+cCodEsp+cCodPad+Subs(Alltrim(cCodPro)+Space(16),1,16)+cCodUnd+cCodPla+cAnoBusca+cMesBusca+"1"))
          nRef   := B5M->B5M_COEFUT
          cAlias := B5M->B5M_ALIAUS
       Else   
          cSQL := "SELECT TOP 1 BD7_COEFUT, BD7_ALIAUS, BD7_TIPGUI, BD7_CODPLA, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_SEQUEN FROM "+RetSqlName("BD7")+" WHERE "
          cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
          cSQL += "BD7_CODRDA = '"+cCodRda+"' AND "
          cSQL += "BD7_CODLOC = '"+cCodLoc+"' AND "
          cSQL += "BD7_CODESP = '"+cCodEsp+"' AND "
          cSQL += "BD7_CODPAD = '"+cCodPad+"' AND "
          cSQL += "BD7_CODPRO = '"+cCodPro+"' AND "
          cSQL += "BD7_CODUNM = '"+cCodUnd+"' AND "
          cSQL += "BD7_CODPLA = '"+cCodPla+"' AND " 
          cSQL += "BD7_FASE   = '3' AND "
          cSQL += "BD7_SITUAC = '1' AND "
          cSQL += "BD7_BLOPAG <> '1' AND "
           If cTipAna == "1"
             cSQL += "( BD7_DATPRO >= '"+cDatIni+"' AND BD7_DATPRO <= '"+cDatFim+"' ) AND "
          Else
             cSQL += "BD7_ANOPAG = '"+cAnoBusca+"' AND "
             cSQL += "BD7_MESPAG = '"+cMesBusca+"' AND "
          Endif
          cSQL += "BD7_FATMUL = "+Str(nFatMul,14,2)+" AND "
          cSQL += "BD7_VLRPAG > 0 AND "
          cSQL += "BD7_VLRPAG = BD7_VLRBPR AND "
          cSQL += "BD7_COEFUT > 0 AND "
          cSQL += "BD7_VLRGLO = 0 AND "        
          cSQL += "BD7_PERHES = 0 AND " //não se pode considerar atendimentos fora do horario especial como referencia
          cSQL += "D_E_L_E_T_ = ' '"
          dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBD7AuxMF",.F.,.T.)          

          nRef   := TrbBD7AuxMF->BD7_COEFUT
          cAlias := TrbBD7AuxMF->BD7_ALIAUS 
          
          If nRef > 0
             B5M->(RecLock("B5M",.T.))
             B5M->B5M_FILIAL := xFilial("B5M")
             B5M->B5M_CODRDA := cCodRda
             B5M->B5M_CODLOC := cCodLoc
             B5M->B5M_CODESP := cCodEsp
             B5M->B5M_CODPAD := cCodPad
             B5M->B5M_CODPRO := cCodPro
             B5M->B5M_CODUNM := cCodUnd
             B5M->B5M_ANO    := cAnoBusca
             B5M->B5M_MES    := cMesBusca
             B5M->B5M_COEFUT := TrbBD7AuxMF->BD7_COEFUT
             B5M->B5M_ALIAUS := TrbBD7AuxMF->BD7_ALIAUS
             B5M->B5M_CODPLA := TrbBD7AuxMF->BD7_CODPLA
             B5M->B5M_CHAVE  :=  TrbBD7AuxMF->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)
             B5M->B5M_STATUS := "1"
             B5M->(MsUnLock())
          Endif
          
          TrbBD7AuxMF->(DbCloseArea()) 
          DbSelectArea("BA1")
       Endif   
       
ElseIf cTipo == "RETTAB"
       B5M->(DbSetOrder(1))
       If B5M->(DbSeek(xFilial("B5M")+cCodRda+cCodLoc+cCodEsp+cCodPad+Subs(Alltrim(cCodPro)+Space(16),1,16)+Space(03)+cCodPla+cAnoBusca+cMesBusca+"1")) 
          If ! lCobCoPart
             cCodTab := B5M->B5M_CODTAB  
             cAlias  := B5M->B5M_ALIATB 
          Else
             cCodTab := B5M->B5M_CDTBRC
             cAlias  := B5M->B5M_ALIAPF 
          Endif   
       Else
          cSQL := "SELECT TOP 1 BD6_CODTAB, BD6_ALIATB, BD6_CDTBRC, BD6_ALIAPF, BD6_TIPGUI, BD6_CODPLA, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_SEQUEN FROM "+RetSqlName("BD6")+" WHERE "
          cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
          cSQL += "BD6_CODRDA = '"+cCodRda+"' AND "
          cSQL += "BD6_CODLOC = '"+cCodLoc+"' AND "
          cSQL += "BD6_CODESP = '"+cCodEsp+"' AND "
          cSQL += "BD6_CODPAD = '"+cCodPad+"' AND "
          cSQL += "BD6_CODPRO = '"+cCodPro+"' AND "
          cSQL += "BD6_CODPLA = '"+cCodPla+"' AND "
          cSQL += "BD6_FASE   = '3' AND "
          cSQL += "BD6_SITUAC = '1' AND "
          If cTipAna == "1"
             cSQL += "( BD6_DATPRO >= '"+cDatIni+"' AND BD6_DATPRO <= '"+cDatFim+"' ) AND "
          Else
             cSQL += "BD6_ANOPAG = '"+cAno+"' AND "
             cSQL += "BD6_MESPAG = '"+cMes+"' AND "
          Endif        
          cSQL += "D_E_L_E_T_ = ' '"
          dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBD6AuxMF",.F.,.T.)

          If ! lCobCoPart
             cCodTab := TrbBD6AuxMF->BD6_CODTAB  
             cAlias  := TrbBD6AuxMF->BD6_ALIATB 
          Else
             cCodTab := TrbBD6AuxMF->BD6_CDTBRC
             cAlias  := TrbBD6AuxMF->BD6_ALIAPF 
          Endif                                       
          
          If ! Empty(cCodTab)
             B5M->(RecLock("B5M",.T.))
             B5M->B5M_FILIAL := xFilial("B5M")
             B5M->B5M_CODRDA := cCodRda
             B5M->B5M_CODLOC := cCodLoc
             B5M->B5M_CODESP := cCodEsp
             B5M->B5M_CODPAD := cCodPad
             B5M->B5M_CODPRO := cCodPro
             B5M->B5M_ANO    := cAnoBusca
             B5M->B5M_MES    := cMesBusca
             B5M->B5M_CODTAB := TrbBD6AuxMF->BD6_CODTAB  
             B5M->B5M_ALIATB := TrbBD6AuxMF->BD6_ALIATB 
             B5M->B5M_CDTBRC := TrbBD6AuxMF->BD6_CDTBRC
             B5M->B5M_ALIAPF := TrbBD6AuxMF->BD6_ALIAPF
             B5M->B5M_CODPLA := TrbBD6AuxMF->BD6_CODPLA
             B5M->B5M_CHAVE  := TrbBD6AuxMF->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SEQUEN)
             B5M->B5M_STATUS := "1"
             B5M->(MsUnLock())
          Endif
          
          TrbBD6AuxMF->(DbCloseArea()) 
          DbSelectArea("BA1")
       Endif   
ElseIf cTipo == "RETUCO"               
       B5M->(DbSetOrder(1))
       If B5M->(DbSeek(xFilial("B5M")+cCodRda+cCodLoc+cCodEsp+cCodPad+Subs(Alltrim(cCodPro)+Space(16),1,16)+cCodUnd+cCodPla+cAnoBusca+cMesBusca+"1"))
          nRef   := B5M->B5M_COEFUT
          cAlias := B5M->B5M_ALIAUS                                   
          nRefTDE:= B5M->B5M_REFTDE
          nValor := B5M->B5M_VLRPAG
       Else
          cSQL := "SELECT TOP 1 BD7_COEFUT, BD7_VLRPAG, BD7_REFTDE, BD7_ALIAUS, BD7_TIPGUI, BD7_CODPLA, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_SEQUEN FROM "+RetSqlName("BD7")+" WHERE "
          cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
          cSQL += "BD7_CODRDA = '"+cCodRda+"' AND "
          cSQL += "BD7_CODLOC = '"+cCodLoc+"' AND "
          cSQL += "BD7_CODESP = '"+cCodEsp+"' AND "
          cSQL += "BD7_CODPAD = '"+cCodPad+"' AND "
          cSQL += "BD7_CODPRO = '"+cCodPro+"' AND "
          cSQL += "BD7_CODUNM = '"+cCodUnd+"' AND "
          cSQL += "BD7_CODPLA = '"+cCodPla+"' AND " 
          cSQL += "BD7_FASE   = '3' AND "
          cSQL += "BD7_SITUAC = '1' AND "
          cSQL += "BD7_BLOPAG <> '1' AND "
           If cTipAna == "1"
             cSQL += "( BD7_DATPRO >= '"+cDatIni+"' AND BD7_DATPRO <= '"+cDatFim+"' ) AND "
          Else
             cSQL += "BD7_ANOPAG = '"+cAnoBusca+"' AND "
             cSQL += "BD7_MESPAG = '"+cMesBusca+"' AND "
          Endif
          cSQL += "BD7_FATMUL = "+Str(nFatMul,14,2)+" AND "
          cSQL += "BD7_VLRPAG > 0 AND "
          cSQL += "BD7_VLRPAG = BD7_VLRBPR AND "
          cSQL += "BD7_COEFUT > 0 AND "
          cSQL += "BD7_VLRGLO = 0 AND "        
          cSQL += "BD7_PERHES = 0 AND " //não se pode considerar atendimentos fora do horario especial como referencia
          cSQL += "BD7_REDCUS = ' ' AND "
          cSQL += "D_E_L_E_T_ = ' '"
          dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBD7AuxMF",.F.,.T.)

          nRef   := TrbBD7AuxMF->BD7_COEFUT
          cAlias := TrbBD7AuxMF->BD7_ALIAUS                                   
          nRefTDE:= TrbBD7AuxMF->BD7_REFTDE
          nValor := TrbBD7AuxMF->BD7_VLRPAG 
          
          If nValor > 0
             B5M->(RecLock("B5M",.T.))
             B5M->B5M_FILIAL := xFilial("B5M")
             B5M->B5M_CODRDA := cCodRda
             B5M->B5M_CODLOC := cCodLoc
             B5M->B5M_CODESP := cCodEsp
             B5M->B5M_CODPAD := cCodPad
             B5M->B5M_CODPRO := cCodPro
             B5M->B5M_CODUNM := cCodUnd
             B5M->B5M_ANO    := cAnoBusca
             B5M->B5M_MES    := cMesBusca
             B5M->B5M_COEFUT := TrbBD7AuxMF->BD7_COEFUT
             B5M->B5M_ALIAUS := TrbBD7AuxMF->BD7_ALIAUS
             B5M->B5M_REFTDE := TrbBD7AuxMF->BD7_REFTDE
             B5M->B5M_VLRPAG := TrbBD7AuxMF->BD7_VLRPAG
             B5M->B5M_CODPLA := TrbBD7AuxMF->BD7_CODPLA
             B5M->B5M_CHAVE  :=  TrbBD7AuxMF->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN)
             B5M->B5M_STATUS := "1"
             B5M->(MsUnLock())            
          Endif
          TrbBD7AuxMF->(DbCloseArea()) 
          DbSelectArea("BA1")
       Endif   
Endif

Return({nRef,cCodTab,cAlias,nRefTDE,nValor})
