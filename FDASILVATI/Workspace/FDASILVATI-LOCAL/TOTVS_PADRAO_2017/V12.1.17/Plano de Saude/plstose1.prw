#INCLUDE "plstose1.ch"
#include "PROTHEUS.CH"
#include "PLSMGER.CH"    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PlsToSe1 ³ Autor ³ Wagner Xavier         ³ Data ³ 25/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera titulos a partir de uma cobranca                 	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTOSE1(aCampos,aBases,cMesRef,cAnoref,cOrigem,lContabiliza,lCusOpe,aVlrCob,cPrefixo,cNumero,nPLGERREC,nPeriod,lNCC, aEventosCb,lPosSE1Ger)
// o array aCampos deve ser enviado para este funcao contendo o nome do campo e seu respectivo conteudo.
// é fundamental que seja enviado a numeracao do titulo, vencto, filial, valor e saldo, natureza, cliente, loja
// também deve ser enviado os campos referentes aos impostos (iss, inss, cofins, pis, csll) com valores iguais a zero (0),
// para que a rotina crie as variavies que a integracao com o financeiro possa efetuar os calculos
// é fundamental também que o controle de transacao esteja entre a chamada da rotina (begin, chamada, end) para que todas as gravacoes
// estejam controladas pela transacao.
// esta funcao espera o SED (natureza) e o SA1 (Clientes) já posicionado pela rotina chamadora

// o array aBases deverá conter os valores para a base dos impostos - passar na ordem cfe abaixo
// Abaixo exemplo dos campos obrigatorios a serem passados
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nJ                := 0
LOCAL nI				:= 0
LOCAL nX				:= 0
LOCAL nFor				:= 0
LOCAL _nPos				:= 0
LOCAL nPos				:= 0
LOCAL nPosAGL			:= 0
LOCAL nPTotal			:= 0
LOCAL nPBasImp1			:= 0
LOCAL nPEspecie			:= 0
LOCAL nPDesconto		:= 0
LOCAL nCalAcrs			:= 0
LOCAL nArredPrcLis		:= 0
LOCAL nDescFat			:= 0
LOCAL nValDesc			:= 0
LOCAL nIDebCred 		:= 0 
Local nRecSe1 			:= 0
LOCAL nHorBase			:= 0
LOCAL nHorIni 			:= 0
LOCAL nBasImp1 			:= 0
LOCAL nTamSerie			:= TAMSX3("F2_SERIE")[1]
LOCAL cCodDeb 			:= ""
LOCAL cTipEve			:= ""
LOCAL cNumNFS			:= ""
LOCAL cSerieNFS			:= ""
LOCAL cSerOri		    := ""
LOCAL cNumORI		    := ""
LOCAL cClieFor		    := ""
LOCAL cLoja			    := ""
LOCAL cItem			    := ""
LOCAL bFilSD2     		:= NIL
LOCAL bSD2     			:= NIL
LOCAL bSF2     			:= NIL
LOCAL bTTS     			:= NIL
LOCAL bFiscalSF2		:= NIL
LOCAL bFiscalSD2        := NIL
LOCAL bFatSE1           := NIL
LOCAL lNoFiscal         := .F.
LOCAL lMostraCtb		:= .F.
LOCAL lAglutCtb         := .F.
LOCAL lCtbOnLine        := .F.
LOCAL lCtbCusto         := .F.
LOCAL lReajusta			:= .F.
LOCAL lAtuSA7			:= .F.
LOCAL lECF				:= .F.
LOCAL lCredito			:= .F.
LOCAL lGerNFBRA			:= ( GetNewPar("MV_PLSNFBR","0") == "1" .Or. cPaisLOC <> 'BRA' )
LOCAL dDatEmis          := CToD("")
LOCAL aSF2				:= {}
LOCAL aDocOri			:= {}
LOCAL aItemOri			:= {}
LOCAL aItemOriC			:= {}
LOCAL aStruSF2			:= {}
LOCAL aStruSD2			:= {}
LOCAL aSD2_BM1 			:= {}
LOCAL aAuxAGL			:= {}
LOCAL aRetDes			:= {}
LOCAL aRetFind			:= {}
LOCAL aArea 			:= GetArea()
LOCAL cCondPag          := GetNewPar("MV_PLSCOND","001") //PLS somente suporte a vista em funcao do BM1, etc
Local cAcampos			:= ""
LOCAL lTitDesc			:= GetNewPar("MV_PLSDCOP",.F.)
LOCAL lPgtAto           := .F.

DEFAULT nPLGERREC  		:= 0
DEFAULT cPrefixo        := ""
DEFAULT cNumero         := ""
DEFAULT cOrigem    		:= "PLSTOSE1"
DEFAULT lContabiliza 	:= .F.
DEFAULT lNCC			:= .F.
DEFAULT aVlrCob 		:= {}
DEFAULT nPeriod         := 0
DEFAULT lCusOpe       	:= .T.
DEFAULT aEventosCb		:= {}
DEFAULT lPosSE1Ger   := .F.

PRIVATE nVlRetPis  		:= 0
PRIVATE nVlRetCof  		:= 0
PRIVATE nVlRetCsl  		:= 0
PRIVATE NVLORIPIS  		:= 0
PRIVATE NVLORICOF  		:= 0
PRIVATE NVLORICSL  		:= 0 
PRIVATE cModRetPIS 		:= GetNewPar( "MV_RT10925", "1" )
PRIVATE lF040Auto  		:= .F.
PRIVATE aDadosRef 		:= Array(7)
PRIVATE aDadosRet 		:= Array(7)
PRIVATE aDadosImp 		:= Array(3) 
PRIVATE nIndexSE1 		:= ""
PRIVATE cIndexSE1 		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia os arrays de  impostos do zero                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFill(aDadosRef,0)
aFill(aDadosRet,0)
aFill(aDadosImp,0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao do titulo ou notafiscal										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lGerNFBRA 

nPos	 := aScan(aCampos,{|x| x[1] == "E1_PREFIXO"}) 

    If aCampos[nPos][2] == "CPP"
		If ExistBlock('PLSALTCPP')
			aCampos:=Execblock('PLSALTCPP',.F.,.F.,{aCampos})	
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava SE1 - Contas a Receber                                               ³
	//³ Inicializa variaveis de memoria                                            ³
	//³ Cria as variaveis para posterior uso no calculo dos impostos			   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SE1")         
	RecLock("SE1",.T.)
	For nX := 1 To Len(aCampos)
		cCampo		:= aCampos[nX,1]
		M->&cCampo	:= aCampos[nX,2]
		Replace &(cCampo) With aCampos[nX,2]
	Next nX    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("DADOS DO TITULO GERADO",1,.F.)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ordena																	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB1->( DbSetOrder(1) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao da nota fiscal.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aStruSF2     := SF2->(dbStruct())
	aStruSD2     := SD2->(dbStruct())
	nPTotal      := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TOTAL"})
	nPDesconto   := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESCON"})
	nPBasImp1    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASIMP1"})

	cClieFor     := Eval({ || nPos := ascan(aCampos,{|x| x[1] == "E1_CLIENTE"}), If(nPos>0,aCampos[nPos,2],"") })
	cLoja        := Eval({ || nPos := ascan(aCampos,{|x| x[1] == "E1_LOJA"}), If(nPos>0,aCampos[nPos,2],"") })
	dDatEmis     := Eval({ || nPos := ascan(aCampos,{|x| x[1] == "E1_EMISSAO"}), If(nPos>0,aCampos[nPos,2],"") })
	
	cSerieNFS    := cPrefixo+Space(nTamSerie-Len(cPrefixo))
	cItem        := StrZero(0,Len(SD2->D2_ITEM))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos do SF2															   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 To Len(aStruSF2)
		If aStruSF2[nFor][2] $ "C/M"
			aadd(aSF2,"")
		ElseIf aStruSF2[nFor][2] == "N"
			aadd(aSF2,0)
		ElseIf aStruSF2[nFor][2] == "D"
			aadd(aSF2,CtoD("  /  /  "))
		ElseIf aStruSF2[nFor][2] == "L"
			aadd(aSF2,.F.)
		EndIf
	Next nFor
    
 // tratamento para condição de pagamento
   SE4->(DbSetOrder(1))
	If !SE4->(DbSeek(xFilial("SE4")+cCondPag))
	
		SE4->(RecLock("SE4",.T.))
	
		SE4->E4_FILIAL := xFilial("SE4")
		SE4->E4_CODIGO := cCondPag
		SE4->E4_TIPO   := "1"
		SE4->E4_COND   := "0"
		SE4->E4_DESCRI := "PLS"
	
	
		SE4->(MsUnlock())
	
   Endif   
   
	DbSelectArea("SX5")
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FILIAL"})]  	:= xFilial("SD2")
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DOC"})]     	:= Eval({ || nPos := ascan(aCampos,{|x| AllTrim(x[1]) == "E1_NUM"}), If(nPos>0,aCampos[nPos,2],"") })
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_COND"})]    := cCondpag
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EST"})]     	:= SA1->A1_EST
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPOCLI"})] 	:= SA1->A1_TIPO
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPO"})]    	:= "N"
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_HORA"})]    	:= SubStr(Time(),1,5)
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_CLIENT"})]  	:= cClieFor
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_LOJENT"})]  	:= cLoja
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPODOC"})] 	:= "01"
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_MOEDA"})]  	:= 1
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EMISSAO"})] 	:= dDatEmis
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ESPECIE"})] 	:= A460Especie(cPrefixo)
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TXMOEDA"})] 	:= 1
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FORMUL"})]  	:= "S"
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DTDIGIT"})] 	:= dDataBase
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_RECISS"})] 	:= SA1->A1_RECISS

	If SF2->(FieldPos("F2_XPERIOD")) > 0
		aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1])=="F2_XPERIOD"})]:= STRZERO(nPeriod,2)
	Endif                      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esta ordenacao se faz necessaria para lancamento de credito ao debito  ³
	//³ Somente se existir lancamento de Debito								   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aVlrCob := aSort(aVlrCob,,, { |x, y| x[1] > y[1] } )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia o processo de aglutinacao e montagem da matriz para criacao do SD2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 To Len(aVlrCob)
		lCredito := ( aVlrCob[nFor,1] == '2' )		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Esta aglutinacao se refere somente a procura de um Credito para um Debito  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCredito
			aRetFind := PLSCRTODE(aVlrCob,aVlrCob[nFor],Iif(nPeriod > 0,.T.,.F.))
			If aRetFind[1] <> 0
				AaDd( aRetDes, aRetFind  )
				Loop
			EndIf	
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for NCC ou lancamento de credito										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If lNCC
	    	aVlrCob[nFor,40] := aVlrCob[nFor,2]
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aglutina os Creditos e depois os Debitos								   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCredito        
			PLAGLUSD2(aItemOriC,aVlrCob[nFor],lNCC,aSD2_BM1,aRetDes,aDocOri,@cItem,aStruSD2,;
					  aCampos,cPrefixo,cClieFor,cLoja,dDatEmis,lGerNFBRA)
		Else 
			PLAGLUSD2(aItemOri,aVlrCob[nFor],lNCC,aSD2_BM1,aRetDes,aDocOri,@cItem,aStruSD2,;
					  aCampos,cPrefixo,cClieFor,cLoja,dDatEmis,lGerNFBRA)
		EndIf				
	Next                                        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclui os lancamentos de Creditos ja aglutinados com os lancamentos de Debito³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For	nFor:=1 To Len(aItemOriC)
		AaDd(aItemOri,aItemOriC[nFor])
	Next              
	aItemOriC := NIL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Base																	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLOC == "URU"
		aEval( aItemOri,{|x| ( x[nPBasImp1] := ( x[nPTotal] - x[nPDesconto] ) ), nBasImp1 += x[nPBasImp1] } )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ P.E criado para alteração dos campos na SE2 antes da integração com SIGAFAT																	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("PLSITEMO")
	   aItemOri := ExecBlock("PLSITEMO",.F.,.F.,{aItemOri,aBases,aStruSD2})
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera NF																	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumNFS	:= MaNfs2Nfs(cSerOri,cNumORI,cClieFor,cLoja,cSerieNFS,lMostraCtb,lAglutCtb,lCtbOnLine,lCtbCusto,lReajusta,;
						 nCalAcrs,nArredPrcLis,lAtuSA7,lECF,bFilSD2,bSD2,bSF2,bTTS,aDocOri,aItemOri,aSF2,lNoFiscal,;
						 bFiscalSF2,bFiscalSD2,bFatSE1,cNumero)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de NCC														   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNCC
		DbSelectArea("SE1")         
		RecLock("SE1",.T.)
		For nX := 1 To Len(aCampos)
			cCampo := aCampos[nX,1]
			
		    If cCampo =="E1_TIPO"
				aCampos[nX,2]:= "NCC"
			EndIf
			
			M->&cCampo	:= aCampos[nX,2]
			Replace &(cCampo) With aCampos[nX,2]
		Next nX    
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao for EOF															  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !SE1->( Eof() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva posicao SE1                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecSe1 := SE1->( Recno() )
	EndIf
	
	SE1->(dbSetorder(2))
	If SE1->(Dbseek(Xfilial("SE1")+cClieFor+cLoja+cSerieNFS+cNumero))
		
		While !SE1->( Eof() ) .and. Alltrim(SE1->(E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM)) == Alltrim((cClieFor+cLoja+cSerieNFS+cNumero))
			// Caso gere titulos de abatimento, só vai considerar o titulo pai. 
			If SE1->E1_TIPO <> 'NF'
				SE1->( dbSkip() )
				Loop
			Endif			
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campos do E1 													   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SE1")         
			Reclock("SE1",.F.)
			For nFor := 1 To Len(aCampos)
				cCampo 		:= aCampos[nFor,1]
				m->&cCampo 	:= aCampos[nFor,2]
				Replace &(cCampo) With aCampos[nFor][2]
			Next
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campos do BM1 com dados do SD2 e SF2                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF2->( DbSetOrder(1) )//F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
			If SF2->( DbSeek(xFilial("SF2")+cNumero+cSerieNFS+cClieFor+cLoja) )
				SD2->( DbSetOrder(3) )//D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
				For nFor := 1 To Len(aSD2_BM1)
					If SD2->( DbSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+aSD2_BM1[nFor,3]+aSD2_BM1[nFor,1])) )
				
						For nX := 1 To Len(aSD2_BM1[nFor,2])					
							BM1->( DbGoTo(aSD2_BM1[nFor,2,nX]) )
							If !BM1->( Eof() ) 
								BM1->(RecLock("BM1",.F.))
									BM1->BM1_DOCSF2 := SF2->F2_DOC
									BM1->BM1_SERSF2 := SF2->F2_SERIE
									BM1->BM1_ITESD2 := SD2->D2_ITEM
									BM1->BM1_SEQSD2 := SD2->D2_NUMSEQ
								BM1->(MsUnLock())                    
							Else 
								FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "BM1 - Recno nao encontrado - aSD2_BM1[nFor,2,nX] (PLSTOSE1)" , 0, 0, {})
							EndIf	
						Next                                                                                                                    
					EndIf
				Next
			Else
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "SF2 NAO ENCONTRADO" , 0, 0, {})
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "SE1       -> ["+SE1->(E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA)+"]" , 0, 0, {})
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "VARIAVEIS -> ["+cNumero+cSerieNFS+cClieFor+cLoja+"]" , 0, 0, {})
				FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "cNumNFS   -> ["+cNumNFS+"]" , 0, 0, {})
			EndIf
			
			SE1->( dbSkip() )
		Enddo	
	Else
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "SE1 EM EOF" , 0, 0, {})
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "VARIAVEIS -> ["+cNumero+"-"+cSerieNFS+"-"+cClieFor+"-"+cLoja+"]" , 0, 0, {})
	EndIf
	
	SE1->(dbgoto(nRecSe1))
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("TITULO E NOTA GRAVADA",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula impostos                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SE1->( Eof() )
	If !lGerNFBRA
		aGets   := {}
		lAltera := .F.
		lInclui := .T. 
		INCLUI 	:= .T.
		ALTERA 	:= .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ calcula os impostos nas variaveis m-> de acordo com a natureza e cliente   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		fa040natur(aBases)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza SE1 com impostos calculados                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SE1")
			If m->e1_inss >= GetNewPar("MV_VLRETIN",25)
				Replace E1_INSS   With m->e1_inss
			EndIf
			If m->e1_cofins >= GetNewPar("MV_VRETCOF",10)
				Replace E1_COFINS With m->e1_cofins
			EndIf
			If m->e1_pis >= GetNewPar("MV_VRETPIS",10)
				Replace E1_PIS    With m->e1_pis
			EndIf
			If m->e1_irrf >= GetNewPar("MV_VLRETIR",10)
				Replace E1_IRRF   With m->e1_irrf
			EndIf
			If m->e1_csll >= GetNewPar("MV_VRETCSL",10)
				Replace E1_CSLL   With m->e1_csll
			EndIf
			If m->e1_iss >= GetNewPar("MV_VRETISS",0)
				Replace E1_ISS    With m->e1_iss
			EndIf
			If SE1->(FieldPos("E1_VRETIRF")) > 0
				Replace E1_VRETIRF With m->e1_vretirf
			EndIf
		MsUnlock()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva posicao SE1                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRecSe1 := SE1->( Recno() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama ponto de entrada para usuario poder atualizar campos no SE1          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ExistBlock("PLSE1GRV") 
	    If !lGerNFBRA .Or. (lGerNFBRA .And. !SF2->( Eof() ))
		    ExecBlock("PLSE1GRV",.F.,.F.)
		    SE1->( dbgoto(nRecSe1) )
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ LOG																		   ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    PLSLOGFAT("PLSE1GRV",1,.F.)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava impostos                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lGerNFBRA
		a040duprec(cOrigem,nil,nil,nil,nil,nil,nil,nil,.T.)// gera os titulos de impostos
	EndIf
	
	SE1->( DbGoto(nRecSe1) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama ponto de entrada para usuario poder atualizar SE1 apos gravacao      ³
	//³ dos impostos                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ExistBlock("PLSE1GRI")
	    If !lGerNFBRA .Or. (lGerNFBRA .And. !SF2->( Eof() ))
		    ExecBlock("PLSE1GRI",.F.,.F.,{aBases})
		    SE1->(dbgoto(nRecSe1))
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ LOG																		   ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    PLSLOGFAT("PLSE1GRI",1,.F.)	
		EndIf   
	EndIf   
	If lTitDesc .And. Type("M->BE1_QUACOB") == "C" .And. M->BE1_QUACOB=="1"
	   lPgtAto:=.T.
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o desconto do plano deve ser feito na producao medica,         ³
	//³ para o caso dos medicos/secretarias que tem plano de saude                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BA3->(FieldPos("BA3_CODRDA")) > 0 .And. !lPgtAto .And. ! empty(BA3->BA3_CODRDA) .And.;
		( ( lCusOpe .And. '2' $ GetNewPar("MV_PLSMDCB","1,2") ) .Or.; 	// Autorizado desconto do custo.
		  ( !lCusOpe .And. '1' $ GetNewPar("MV_PLSMDCB","1,2") ) )	 	// Autorizado desconto de tudo.
		
		If BA3->( FieldPos("BA3_CODLAN") ) > 0
			cCodDeb := BA3->BA3_CODLAN
		EndIf
		If Empty(cCodDeb)
			cCodDeb := AllTrim(GetNewPar("MV_PLCDESC",""))
		EndIf
		
		BAU->(dbSetOrder(1))
		If  ! Empty(cCodDeb) .And. BAU->(dbSeek(xFilial("BAU")+BA3->BA3_CODRDA))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa variaveis                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumTit   := SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA
			dBaixa    := SE1->E1_EMISSAO
			cTipo     := SE1->E1_TIPO
			cNsNum    := " "
			dDataCred := SE1->E1_EMISSAO
			nDespes   := 0
			nDescont  := 0
			nValRec   := SE1->E1_SALDO
			nJuros    := 0
			nMulta    := 0
			nCM       := 0
			nAcresc   := 0
			nDescresc := 0
			nTotAbat  := 0
			cLoteFin  := ""
			cMarca    := ""
			cMotBx    := "DAC"
			cHist070  := ""
			cBanco    := ""
			cAgencia  := ""
			cConta    := ""
			nValEstrang := 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Baixa titulo no Contas a Receber                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			fA070Grv(.F.,.F.,lContabiliza,cNsNum,.F.,SE1->E1_EMISSAO,.F.,"","")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona BBB-Tipo Lancamento Debito/Credito                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  BBB->BBB_CODSER <> cCodDeb
				BBB->(dbSetOrder(1))
				BBB->(dbSeek(xFilial("BBB")+cCodDeb))
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava BGQ-Deb/Cred Mensal com o valor do titulo                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BGQ->(RecLock("BGQ",.T.))
				BGQ->BGQ_FILIAL := xFilial("BGQ")
				BGQ->BGQ_CODSEQ := GETSX8NUM("BGQ","BGQ_CODSEQ")
				BGQ->BGQ_CODIGO := BA3->BA3_CODRDA
				BGQ->BGQ_NOME   := BAU->BAU_NOME
				BGQ->BGQ_ANO    := cAnoref
				BGQ->BGQ_MES    := cMesRef
				BGQ->BGQ_CODLAN := BBB->BBB_CODSER
				BGQ->BGQ_VALOR  := SE1->E1_VALLIQ
				BGQ->BGQ_TIPO   := BBB->BBB_TIPSER
				BGQ->BGQ_TIPOCT := BBB->BBB_TIPOCT
				BGQ->BGQ_INCIR  := BBB->BBB_INCIR
				BGQ->BGQ_INCINS := BBB->BBB_INCINS
				BGQ->BGQ_INCPIS := BBB->BBB_INCPIS
				BGQ->BGQ_INCCOF := BBB->BBB_INCCOF
				BGQ->BGQ_INCCSL := BBB->BBB_INCCSL
				BGQ->BGQ_VERBA  := BBB->BBB_VERBA
				BGQ->BGQ_CODOPE := PlsIntPad()
				BGQ->BGQ_CONMFT := BBB->BBB_CONMFT
				BGQ->BGQ_OBS    := STR0001 //"GERADO PELA ROTINA DE LOTE DE COBRANCA"
				BGQ->BGQ_LANAUT := "1"
				BGQ->BGQ_OPELAU := SE1->E1_CODINT
				BGQ->BGQ_PREFIX := SE1->E1_PREFIXO
				BGQ->BGQ_NUMTIT := SE1->E1_NUM
				BGQ->BGQ_PARCEL := SE1->E1_PARCELA
				BGQ->BGQ_TIPTIT := SE1->E1_TIPO
				BGQ->BGQ_INTERC := "0"
			BGQ->(msUnLock())
			ConfirmSX8()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama ponto de entrada para usuario poder atualizar campos no BGQ          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  ExistBlock("PLBGQGRV")
				ExecBlock("PLBGQGRV",.F.,.F.)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ LOG																		   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PLSLOGFAT("PLSE1GRI",1,.F.)	
			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ LOG																		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSLOGFAT("COMPLEMENTOS APOS GRAVACAO DO TITULO/NF ",1,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura area                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no SE1 gerado                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPosSE1Ger	
	SE1->( dbgoto(nRecSe1) )                
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCRTODE ºAutor  ³Alexander Santos    º Data ³  01/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Procura lancamento de Credito para um Debito				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSCRTODE(aVlrCob,aDes,lPeriod)
LOCAL nY 	  := 0
LOCAL nP	  := 0
LOCAL nPos	  := 0
LOCAL nReDBM1 := 0
LOCAL bChkPos := ""
LOCAL nValor  := aDes[2]
LOCAL cCodEve := aDes[4]
LOCAL cMatric := aDes[7]
LOCAL cCodPla := aDes[34]
LOCAL cProdut := aDes[37]
LOCAL cTes 	  := aDes[38]
LOCAL nReCBM1 := aDes[39] //Recno BM1
LOCAL aAuxAGL := aDes[64] //Novos campos para checagem Deb/Cred PL627AGL
LOCAL cAno    := aDes[59]
LOCAL cMes    := aDes[60]
LOCAL lBusca  := .T.
Local lfirst 	:= .F. 
DEFAULT lPeriod := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CodeBlock de checagem Default											   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bChkPos := " {|| Ascan( aVlrCob,{ |x| x[1] == '1'     .And. "
If !Empty(cMatric)
	bChkPos += 						" x[7] == cMatric .And. "
EndIf	
If lPeriod
	bChkPos += 						" x[59] == cAno .And. "
	bChkPos += 						" x[60] == cMes .And. "
EndIf	
bChkPos += 							" x[37] == cProdut .And. "
bChkPos += 							" x[38] == cTes "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se considera ou nao o valor liquido na regra de aglutinacao				   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetNewPar("MV_PLSVLDI","0") == "1"
	bChkPos += " .And. ( abs(x[2])-abs(x[40]) ) >= abs(nValor) "
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclui os campos referente ao PL627AGL									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY := 1 to Len(aAuxAGL)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente os validos para checagem										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aAuxAGL[nY,3] 
		If ValType(aAuxAGL[nY,1]) == "C"          
			bChkPos     += " .And. x[64," + cValToChar(nY) + ",1] == '" + aAuxAGL[nY,1] +  "' "
		ElseIf ValType(aAuxAGL[nY,1]) == "N"
			bChkPos     += " .And. abs(x[64," + cValToChar(nY) + ",1]) == abs(" + cValToChar(aAuxAGL[nY,1]) +  ") "
		ElseIf ValType(aAuxAGL[nY,1]) == "D"
			bChkPos     += " .And. DTOS(x[64," + cValToChar(nY) + ",1]) == '" + DTOS(aAuxAGL[nY,1]) +  "' "
		EndIf
	EndIf
Next                                            		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fechamento do CodeBlock													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bChkPos += "}) }"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ While para procura do debito referente a um credito						   ³
//³ O nivel mais alto e o debito propriamente dito							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While .T.                                                      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa codeblock														   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos := Eval(&bChkPos)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se achou atualiza o desconto e pega o recno do bm1 correspondente		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPos > 0  
		If nValor > aVlrCob[nPos,2]
			aVlrCob[nPos,40] += aVlrCob[nPos,2]
			nValor-= aVlrCob[nPos,2]     
		    If !lfirst 
				nP := rAt('}) }',Upper(bChkPos))-1
		    	If nP > -1
					bChkPos := SubStr(bChkPos,1,nP) + " .And. ( abs(x[40])= 0) }) } "
				EndIf 
				lfirst := .T.			
			Endif
			If nValor = 0
				exit
			Else
				loop  
			Endif
					
							
		Else
			aVlrCob[nPos,40] += nValor 
			nReDBM1 := aVlrCob[nPos,39]
			Exit
		Endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao achou na primeira chave vai retirar a ultima posicao de checagem e continuar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else          
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica pais																		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "URU"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Por definicao do mit - 44 - N13 nao deve procurar ate o nivel mais baixo que e		³
			//³ o lancamento de debito propriamente dito											³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Exit
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se entrou aqui e porque nao tinha pelo menos um lancamento de debito				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nP == -1
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "Não foi possivel fazer o lancamento do desconto para nenhum debito." , 0, 0, {})
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "cMatric    - ["+cMatric+"]" , 0, 0, {})
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "cCodEveOri - ["+cCodEve+"]" , 0, 0, {})
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "cCodPla    - ["+cCodPla+"]" , 0, 0, {})
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "cProdut    - ["+cProdut+"]" , 0, 0, {})
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "cTes       - ["+cTes+"]" , 0, 0, {})
			FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "nValor     - ["+cValToChar(nValor)+"]" , 0, 0, {})
		  	Exit
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retira o ultimo .AND. do codeblock para proxima pesquisa							³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    nP := rAt('.AND.',Upper(bChkPos))-1
	    If nP > -1
			bChkPos := SubStr(bChkPos,1,nP) + "}) }"
		EndIf 
    EndIf    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente para garantir que nao vai ficar infinitamento no loop						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If Empty(bChkPos) .Or. rAt('ASCAN(',Upper(bChkPos)) == 0
    	Exit
    EndIf	
EndDo   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {nReDBM1 , nReCBM1} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLAGLUSD2 ºAutor  ³Alexander Santos    º Data ³  29/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Aglutina itens para o sd2 nf								  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                     
Function PLAGLUSD2(aMatSD2,aVlrCob,lNCC,aSD2_BM1,aRetDes,aDocOri,cItem,aStruSD2,;
					aCampos,cPrefixo,cClieFor,cLoja,dDatEmis,lGerNFBRA)
LOCAL nI		:= 0
LOCAL nX		:= 0
LOCAL _nPos 	:= 0
LOCAL nPosD		:= 0                                                                                    
LOCAL nPos		:= 0
LOCAL nValorItem:= 0
LOCAL nAnaAglu	:= 0                                                  
LOCAL nIteNota	:= 0
LOCAL bAglut	:= ""
LOCAL cCodProSB1:= ""
LOCAL cCodTES	:= ""
LOCAL lCredito	:= .F.
LOCAL lAglutina := Iif(cPaisLOC != "BRA",.T., ((BQC->(FieldPos("BQC_AGLUT")) > 0 .And. BQC->BQC_AGLUT == "1").OR.(BA3->BA3_COBNIV=='1'.And.BA3->(FieldPos("BA3_AGLUT")) > 0 .And. BA3->BA3_AGLUT == "1")))
LOCAL nPFilial  := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_FILIAL"})
LOCAL nPItem    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ITEM"})
LOCAL nPCod 	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_COD"})
LOCAL nPPrcVen	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PRCVEN"})
LOCAL nPTES		:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TES"})
LOCAL nPQuant   := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_QUANT"})
LOCAL nPTotal	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TOTAL"})
LOCAL nPUM		:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_UM"})
LOCAL nPCliente	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CLIENTE"})
LOCAL nPLoja	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOJA"})
LOCAL nPEmis	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_EMISSAO"})
LOCAL nPTipo	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TIPO"})
LOCAL nPEspecie	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ESPECIE"})
LOCAL nPTipoDOC	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TIPODOC"})
LOCAL nPDesconto:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESCON"})
LOCAL nPDesc	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESC"})
LOCAL nPLocal	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOCAL"})
LOCAL nPGrupo	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_GRUPO"})
LOCAL nPTP		:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TP"})
LOCAL nPPrUnit	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PRUNIT"})
LOCAL nPDtDigi	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DTDIGIT"})
LOCAL nPFormul	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_FORMUL"})
LOCAL nPValBrut	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALBRUT"})
LOCAL nPDescrip	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESCRIP"})
LOCAL nPBasImp1	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_BASIMP1"})
LOCAL nCodInt	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CODINT"})
LOCAL nCodEmp	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CODEMP"})
LOCAL nConEmp	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CONEMP"})
LOCAL nVerCon	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VERCON"})
LOCAL nSubCon	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_SUBCON"})
LOCAL nVerSub	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VERSUB"})
LOCAL nConta	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CONTA"})
LOCAL nLocal	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOCAL"})
LOCAL nGrupo	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_GRUPO"})
LOCAL nCodISS	:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CODISS"})
LOCAL cCodInt   := Eval({ || nPos := ascan(aCampos,{|x| x[1] == 'E1_CODINT'}), If(nPos>0,aCampos[nPos,2],"") })
LOCAL cCodEmp   := Eval({ || nPos := ascan(aCampos,{|x| x[1] == 'E1_CODEMP'}), If(nPos>0,aCampos[nPos,2],"") })
LOCAL cConEmp   := Eval({ || nPos := ascan(aCampos,{|x| x[1] == 'E1_CONEMP'}), If(nPos>0,aCampos[nPos,2],"") })
LOCAL cVerCon   := Eval({ || nPos := ascan(aCampos,{|x| x[1] == 'E1_VERCON'}), If(nPos>0,aCampos[nPos,2],"") })
LOCAL cSubCon   := Eval({ || nPos := ascan(aCampos,{|x| x[1] == 'E1_SUBCON'}), If(nPos>0,aCampos[nPos,2],"") })
LOCAL cVerSub   := Eval({ || nPos := ascan(aCampos,{|x| x[1] == 'E1_VERSUB'}), If(nPos>0,aCampos[nPos,2],"") })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for lancamento de credito e o MV_PLGENCC for 0						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCredito := ( aVlrCob[1] == '2' ) .And. ( GetNewPar("MV_PLGENCC","0") <> "1" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valores																	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValorItem 	:= aVlrCob[2]
cCodProSB1 	:= aVlrCob[37]
cCodTES    	:= aVlrCob[38]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Neste ponto esta funcao esta aglutinando os lancamentos da nota		   ³
//³ Aqui os itens da nota ja estao definidos (nao tem lancamento de debito)³
//³ exceto se o parametro MV_PLGENCC for igual a "0"					   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
bAglut := PLSRETAGL(aVlrCob,'aMatSD2','cCodProSB1','cCodTES','nValorItem',,;
					'nPPrcVen','nPTES','nPCod',,aStruSD2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o bloco de codigo para aglutinacao.								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAnaAglu := Eval(&bAglut)                                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aglutina ou gera um novo registro										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAglutina .And. nAnaAglu > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aglutina valores														   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aMatSD2[nAnaAglu][nPQuant]   	+= 1
	aMatSD2[nAnaAglu][nPTotal] 		+= Iif( aVlrCob[1] == "1" .Or. lNCC,aVlrCob[2],-aVlrCob[2] )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recalcula o Preco Unitario de acordo com Quantidade e Total.			   ³
	//³ Utiliza função de arredondamento que trata o parâmetro MV_ARREFAT para a   ³
	//³ gravacao da tabela SD2											       	   ³
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	aMatSD2[nAnaAglu][nPPrcVen] 	:= A410Arred(aMatSD2[nAnaAglu][nPTotal]/aMatSD2[nAnaAglu][nPQuant],"D2_PRCVEN")   
	aMatSD2[nAnaAglu][nPDesconto]	+= Iif( Len(aVlrCob)>39,aVlrCob[40],0 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Iniciar pesquisa de relacionamento sd2 com bm1							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_nPos := Ascan( aSD2_BM1 , {|x| x[1] == aMatSD2[nAnaAglu,nPItem]} )
	If _nPos > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Relacionamento do debito com SD2										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AaDd( aSD2_BM1[_nPos,2],aVlrCob[39] )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Relacionamento do credito com SD2										   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While ( nPosD := Ascan( aRetDes,{ |x| x[1] == aVlrCob[39] }, (nPosD+1) ) ) > 0
			AaDd( aSD2_BM1[_nPos,2],aRetDes[nPosD,2] )
			aRetDes[nPosD,1] := 0
		EndDo
	EndIf
Else
	cItem := Soma1(cItem)
	AaDd( aDocOri, 0 )
	AaDd( aMatSD2,{} )
	nIteNota := Len(aMatSD2)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campos															   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aStruSD2)
		If aStruSD2[nX][2]$"C/M"
			AaDd(aMatSD2[nIteNota],"")
		ElseIf aStruSD2[nX][2]=="D"
			AaDd(aMatSD2[nIteNota],CToD(""))
		ElseIf aStruSD2[nX][2]=="N"
			AaDd(aMatSD2[nIteNota],0)
		ElseIf aStruSD2[nX][2]=="L"
			AaDd(aMatSD2[nIteNota],.T.)
		EndIf
	Next nX
	
	If !SB1->( DbSeek(xFilial("SB1")+aVlrCob[37]) )
		FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01', "SB1 - nao encontrado plstose1" , 0, 0, {})
	EndIf
	
	aMatSD2[nIteNota][nPFilial]		:= xFilial("SD2")
	aMatSD2[nIteNota][nPItem]		:= cItem
	aMatSD2[nIteNota][nPCod]		:= aVlrCob[37]
	aMatSD2[nIteNota][nPQuant]		:= 1
	
	aMatSD2[nIteNota][nPPrcVen]		:= Iif( aVlrCob[1] == "1" .Or. lNCC,aVlrCob[2],-aVlrCob[2] )
	aMatSD2[nIteNota][nPDesconto]	:= Iif( Len(aVlrCob)>39 ,aVlrCob[40], 0)
	
	aMatSD2[nIteNota][nPTotal]		:= aMatSD2[nIteNota][nPPrcVen]
	aMatSD2[nIteNota][nPTES]		:= aVlrCob[38]
	aMatSD2[nIteNota][nPUM]			:= SB1->B1_UM
	aMatSD2[nIteNota][nConta]		:= SB1->B1_CONTA
	aMatSD2[nIteNota][nLocal]		:= SB1->B1_LOCPAD
	aMatSD2[nIteNota][nGrupo]		:= SB1->B1_GRUPO
	aMatSD2[nIteNota][nCodISS]		:= SB1->B1_CODISS
	aMatSD2[nIteNota][nPCliente]	:= cClieFor
	aMatSD2[nIteNota][nPLoja]   	:= cLoja
	aMatSD2[nIteNota][nPEmis]   	:= dDatEmis
	aMatSD2[nIteNota][nPTipo]   	:= "N"
    If nCodInt>0 .And. nCodEmp>0 .And. nConEmp>0 .And. nVerCon>0 .And.nSubCon>0 .And. nVerSub>0 
	   aMatSD2[nIteNota][nCodInt]   	:= cCodInt
	   aMatSD2[nIteNota][nCodEmp]   	:= cCodEmp
	   aMatSD2[nIteNota][nConEmp]   	:= cConEmp
	   aMatSD2[nIteNota][nVerCon]   	:= cVerCon
	   aMatSD2[nIteNota][nSubCon]   	:= cSubCon
	   aMatSD2[nIteNota][nVerSub]   	:= cVerSub
	Endif
	aMatSD2[nIteNota][nPTipoDoc]	:= "01"
	aMatSD2[nIteNota][nPDtDigi]		:= dDataBase
	aMatSD2[nIteNota][nPFormul]		:= "S"
	
	If lGerNFBRA .And. nPEspecie > 0
		aMatSD2[nIteNota][nPEspecie]	:= A460Especie(cPrefixo)
	EndIf
	If nPDescrip > 0
		aMatSD2[nIteNota][nPDescrip]	:= SB1->B1_DESC
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao de novos campos no SD2 com base no ponto de entrada PL627AGL	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ExistBlock("PL627AGL") .And. Len(aVlrCob) > 63 .And. Len(aVlrCob[64]) > 0
		aAuxAGL	:= aVlrCob[64]
		For nI:=1 To Len(aAuxAGL)
			If (nPosAGL := aScan( aStruSD2,{|x| AllTrim(x[1]) == AllTrim(aAuxAGL[nI,2]) } ) ) > 0
				aMatSD2[nIteNota,nPosAGL] := aAuxAGL[nI,1]
			Endif
		Next
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ LOG																		   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSLOGFAT("PL627AGL",1,.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Relacionamento do debito com SD2										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AaDd(aSD2_BM1,{cItem,{aVlrCob[39]},aVlrCob[37]})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Relacionamento do credito com SD2										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ( nPosD := Ascan( aRetDes,{ |x| x[1] == aVlrCob[39] }, (nPosD+1) ) ) > 0
		AaDd( aSD2_BM1[Len(aSD2_BM1),2],aRetDes[nPosD,2] )
		aRetDes[nPosD,1] := 0
	EndDo
	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao															   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
