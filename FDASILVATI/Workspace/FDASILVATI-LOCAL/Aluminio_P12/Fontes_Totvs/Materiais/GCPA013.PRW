#INCLUDE "protheus.ch"
#INCLUDE "GCPA013.ch"

//***VARIAVEIS UTILIZADAS PELA ROTINA CNTA100
//Situacoes de contrato
#DEFINE DEF_SCANC "01" //Cancelado
#DEFINE DEF_SELAB "02" //Em Elaboracao
#DEFINE DEF_SEMIT "03" //Emitido
#DEFINE DEF_SAPRO "04" //Em Aprovacao
#DEFINE DEF_SVIGE "05" //Vigente
#DEFINE DEF_SPARA "06" //Paralisado
#DEFINE DEF_SSPAR "07" //Sol Fina.
#DEFINE DEF_SFINA "08" //Finalizado
#DEFINE DEF_SREVS "09" //Revisao   
#DEFINE DEF_SREVD "10"//Revisado

//Tipos de Revisao
#DEFINE DEF_ADITI "1" //Aditivo
#DEFINE DEF_REAJU "2" //Reajuste
#DEFINE DEF_REALI "3" //Realinhamento
#DEFINE DEF_READQ "4" //Readequacao
#DEFINE DEF_PARAL "5" //Paralisacao
#DEFINE DEF_REINI "6" //Reinicio
#DEFINE DEF_CLAUS "7" //Alteracao de Clausula

#DEFINE DEF_TRANS "001"//Transacao de controle total do contrato
#DEFINE DEF_TRASIT "018"//Transacao de controle de situacoes


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA013    ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importacao dos contratos                                     º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GCPA013(cEtapa)
Local lRet     	:= .F.
Local cTit1		:= ""
Local cQuebra   	:= ""
Local cPartic   	:= ""
Local cLoja     	:= ""
Local cCodpro   	:= ""
Local cCodEdt   	:= ""
Local cNumProc  	:= ""
Local cContrato 	:= ""
Local cNumContr 	:= ""
Local cCondPgto 	:= ""
Local cItemCto	:= ""
Local cFilEnt		:= ""
Local cFilBkp		:= cFilAnt
Local cFilSC1		:= xFilial("SC1")
Local cSep      	:= STR0001 //"Contratos Gerados: "
Local cCadastro 	:= STR0002 //"Contrato"
Local cUsrCtrt	:= ""
Local cTipoCnt	:= ""
Local cTipPla		:= ""  
Local nCaucao		:= 0
Local nQuant    	:= 0
Local nVlUnit   	:= 0
Local nVlTtCNA  	:= 0
Local nVlTtCNB  	:= 0
Local nVlTtCN9  	:= 0
Local nPlanilha 	:= 1
Local nY        	:= 0
Local nX        	:= 0
Local nPosNCtr  	:= 0
Local nCampos 	:= 0
Local aParam    	:= {}
Local aRet      	:= {}
Local aDados    	:= {}
Local aLogReg   	:= {}
Local aLogNrCtr 	:= {}
Local aNumCtr		:= {}
Local aArea		:= GetArea()
Local aAreaSM0	:= SM0->(GetArea())
Local aCTBEnt   	:= If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local dDtIni		:= CtoD("")
Local dTermino	:= dDataBase  
Local lCtvenda	:= .F.
Local aArea2 		:= {}
Local lPrjCni 	:= FindFunction("ValidaCNI") .And. ValidaCNI() 
Local aRetorno 	:= {}
Local aCtrRev  	:= {}
Local cAcao    	:= "1"
Local lHlpSld  	:= .T.
Local nStack     := GetSX8Len()

Private aContrt 	:= {}
//-- variaveis utilizadas pela funcao CN140GerRev
Private lRevisad  := .F. //Verifica se esta incluindo ou alterando uma revisao
Private nRevRtp   := 0 //Tipo de Alteracao: 1-Prosseguir,2-Reiniciar,3-Excluir
//-- qd revisao de troca de fornecedor
Private aHdFor    := {}
Private aItFor    := {}
Private cContra   := ""

If	CO1->CO1_COPC == "P"
	MsgAlert(STR0011)							//"Este edital originou a geração de um Pedido de compra, e não pode ser substituido por um Contrato"     
	lRet := .F.
Else
	lRet := .T.
EndIf

//Se a modalidade for do tipo leilão o contrat a ser gerado deve ser de venda
If CO1->CO1_MODALI == "LL" 
	lCtVenda := .T.
EndIf

If	lRet
	//-- chama funcao para criar os fornecedores a partir dos participantes. Retorna array com os fornecedores
	MsgRun(STR0003,,{|| aDados := GCPA009()}) //"Verificando ganhadores..."
	If	Len(aDados) == 0
		lRet := .F.
	Endif	
EndIf

If	lRet
	//Abertura das Tabelas de Contrato
	DbSelectArea("CN9")
	DbSetOrder(1)
	
	DbSelectArea("CNA")
	DbSetOrder(1)
	                 
	DbSelectArea("CNB")
	DbSetOrder(1)
	
	DbSelectArea("CNC")
	DbSetOrder(1)
	
	DbSelectArea("CNN")
	DbSetOrder(1)

	//-- Solicita informacoes para geracao do contrato
	aContrt := {}
	For nY := 1 To Len(aDados)

		lRet := .T.
		cFilEnt := If(Empty(aDados[nY,14]),cFilAnt,aDados[nY,14])
	    nPosNCtr:= aScan(aNumCtr,{|x| Trim(x[1])==Trim(aDados[nY,1]) .And. Trim(x[2])==Trim(aDados[nY,2]) .And. Trim(x[5])==Trim(cFilEnt)})


		If	nPosNCtr > 0
			dDtIni	 := aNumCtr[nPosNCtr,3]
			cNumContr:= aNumCtr[nPosNCtr,4]
			//--		aNumCtr[nPosNCtr,5]
			cCondPgto:= aNumCtr[nPosNCtr,6]
			cUsrCtrt := aNumCtr[nPosNCtr,7]
			cTipoCnt := aNumCtr[nPosNCtr,8]
			cTipPla  := aNumCtr[nPosNCtr,9]
		Else
			aParam    := {}
			aRet      := {}
			
			//-- Se filial do contrato diferente da filial atual, muda para validar a ParamBox
			If PadR(cFilAnt,Len(AllTrim(cFilEnt))) # AllTrim(cFilEnt)
				SM0->(dbSetOrder(1))
				SM0->(dbSeek(cEmpAnt+AllTrim(cFilEnt)))
				cFilAnt := FWCodFil()
			EndIf
			
			//-- array com o retorno do parambox
			AAdd(aRet,dDtIni)   // Data do Inicio do contrato
			AAdd(aRet,CriaVar("CN9_NUMERO",.T.))   	 // Numero do Contrato
			AAdd(aRet,Space(15))   	 // Usuario
			AAdd(aRet,Space(TamSX3("CN9_TPCTO")[1]))   	 // Tipto Contrato
			AAdd(aRet,Space(TamSX3("CN9_CONDPG")[1]))   	 // Cond Pagto
			AAdd(aRet,Space(TamSX3("CNA_TIPPLA")[1]))   	 // Cond Pagto
			AAdd(aRet,Space(TamSX3("CN9_MINCAU")[1]))   	 // Cond Pagto
					
			//-- array com a configuracao do parambox
			AAdd(aParam,{1,"Data Inicio do Contrato",aRet[1],"@D","","","",50,.T.})//"Data Inicio Contrato"
			AAdd(aParam,{1,STR0005,aRet[2],X3PICTURE("CN9_NUMERO"),"GCP13FmtNCtr(@MV_PAR02)","","",60,.T.})//"Nr. Contrato"
			AAdd(aParam,{1,STR0006,aRet[3],"","","USR","",60,.T.})//"Usuario"
			AAdd(aParam,{1,STR0007,aRet[4],"","ExistCpo('CN1')","CN1","",60,.T.})//"Tipo de Contrato"
			AAdd(aParam,{1,STR0009,aRet[5],"@!","ExistCpo('SE4')","SE4","",50,.T.}) //"Cond. Pagto."
			AAdd(aParam,{1,"Tipo Planilha",aRet[6],"@!","ExistCpo('CNL')","CNL","",50,.T.}) //"Tipo Planilha"    
			AAdd(aParam,{1,"% de caução",aRet[7],"@E 99.99","","","",50,.T.}) //"% de caucao"
		
			//-- define titulo, indicando o item
			cTit1:= STR0013 +cFilAnt+" - "+ STR0008 + Alltrim(aDados[nY,1]) + " - " + AllTrim(Posicione("SA2",1,xFilial("SA2") + aDados[nY,1],"A2_NOME"))
			
			//-- chamada da funcao parambox()
			lRet := ParamBox(aParam,cTit1,@aRet,{|| GCP13VLOK(aRet) },,.T.,80,3,,,.F.) 
			
			If	!lRet
				MsgAlert(STR0012)	//"Operacao cancelada pelo usuario"			
				lHlpSld := .F.
			EndIf
			
			//-- Restaura filial caso tenha trocado
			SM0->(RestArea(aAreaSM0))
			cFilAnt := cFilBkp

			If	lRet
				aAdd(aNumCtr, {aDados[nY,1],aDados[nY,2],aRet[1],aRet[2],cFilEnt,aRet[5],aRet[3],aRet[4],aRet[6]}) 
				dDtIni   := aRet[1]
				cNumContr:= If(Empty(aRet[2]),CriaVar("CN9_NUMERO",.T.),aRet[2])
				cUsrCtrt := aRet[3]
				cTipoCnt := aRet[4]
				cCondPgto:= aRet[5]
				cTipPla  := aRet[6]
				nCaucao	 := aRet[7]
			EndIf

		EndIf

		If	lRet
			AAdd(aContrt,{	dDtIni,;				//-- 01 - Data do Inicio do Contrato
							cNumContr,;				//-- 02 - Numero do Contrato
							cUsrCtrt,;				//-- 03 - Usuario
							cTipoCnt,;				//-- 04 - Tipo de Contrato
							cCondPgto,;				//-- 05 - Condicao de Pagamento
							cTipPla,;				//-- 06 - Tipo da Planilha
							cFilEnt,;				//-- 07 - Filial
							nCaucao})				//-- 08 - Caucao
		Else
			Exit
		EndIf

	Next

EndIf


//Verifica se é processo remanescente, busca o saldo do contrato
If !lPrjCni .And. lRet .And. CO1->CO1_REMAN        
	aRetorno := LimpRes(CO1->CO1_COPC,aDados)
	lRet     := Iif(Empty(aRetorno),.F.,aRetorno[1,1])
Endif	

If	!lRet .And. CO1->CO1_COPC == "C" .And. lHlpSld          
	MsgAlert(STR0010)							//"Existe Contrato em aberto, deverá encerra-lo para gerar o remanescente"       
	lRet := .F.
EndIf

If lRet .And. (CO1->CO1_COPC == "C" .Or. CO1->CO1_COPC == " ")
	
	AADD(aLogReg, {"CNB", {}})
	AADD(aLogReg, {"CNA", {}})
	AADD(aLogReg, {"CNC", {}})
	AADD(aLogReg, {"CNN", {}})
	AADD(aLogReg, {"CN9", {}})
	

	Begin Transaction
	
	For nY := 1 To Len(aDados)
		
		cPartic 	:= aDados[nY,1]
		cLoja      	:= aDados[nY,2]
		cCodpro   	:= aDados[nY,3]
		nQuant    	:= aDados[nY,4]
		nVlUnit    := aDados[nY,5]
		cCodEdt    := aDados[nY,6]
		cNumProc   := aDados[nY,7]
		dDtIni		:= aContrt[nY,1]
		cNumContr	:= aContrt[nY,2]
		cUsrCtrt	:= aContrt[nY,3]
		cTipoCnt	:= aContrt[nY,4]
		cCondPgto	:= aContrt[nY,5]
		cTipPla	:= aContrt[nY,6]
		cFilEnt	:= aContrt[nY,7]  
		nCaucao	:= aContrt[nY,8]
	
		//Verifica se é processo remanescente, busca o saldo do contrato
		If !lPrjCni .And. CO1->CO1_REMAN
			nPosNCtr := aScan(aRetorno,{|x| x[2] == cCodPro .And. If(!Empty(aDados[nY,12]),x[4] == aDados[nY,12]+aDados[nY,13],.T.)})
			If Empty(nPosNCtr) .Or. Empty(aRetorno[nPosNCtr,3]) //-- Se nao tem saldo para remanescente, pula
				nQuant := 0
			Else
				nQuant := aRetorno[nPosNCtr,3]
			EndIf
			//-- 1. se remanescente de todos os produtos do contrato
			//-- se o contrato estiver em elaboracao - estorna o contrato atual e gera novo contrato
			//-- caso contrario                      - gera revisao de troca do fornecedor

			//-- 2. se remanescente parcial
			//-- se o contrato estiver em elaboracao - retira do contrato os produtos(CNB) marcados no remanescente e altera os valores direto no CN9 e CNA
			//-- caso contratio                      - gera revisao
			If	nQuant > 0
				CNB->(DbGoTo(aRetorno[nPosNCtr,5]))
				CN9->(DbGoTo(aRetorno[nPosNCtr,7]))
				//-- remanescente de todos os itens do contrato
				If	GCP013CTR(CNB->CNB_CONTRA,CNB->CNB_REVISA,CNB->CNB_NUMERO,aRetorno)
					If	aRetorno[nPosNCtr,6] == DEF_SELAB			//-- Contrato em elaboracao
						cAcao := "1"	//-- estorna o contrato atual e gera novo contrato
					Else
						cAcao := "4"	//-- gera revisao de troca do fornecedor
					EndIf
				//-- remanescente parcial do contrato
				Else
					If	aRetorno[nPosNCtr,6] == DEF_SELAB			//-- Contrato em elaboracao
						cAcao := "3"	//-- retira do contrato os produtos(CNB) marcados no remanescente e altera os valores direto no CN9 e CNA
					Else
						cAcao := "2"	//-- gera revisao e gera novo contrato
					EndIf
				EndIf

				//-- Estorna o contrato atual que esta em elaboracao e gera novo contrato
				If	cAcao=="1" .And. AScan(aCtrRev,{|x| x[1]+x[2]==CNB->CNB_CONTRA+CNB->CNB_REVISA})==0
					AAdd(aCtrRev,{CNB->CNB_CONTRA,CNB->CNB_REVISA})
					Private aHeader1  := {}
					Private aCols1    := {}

					M->CN9_UNVIGE:= CN9->CN9_UNVIGE
					M->CN9_DTINIC:= CN9->CN9_DTINIC
					M->CN9_VIGE  := CN9->CN9_VIGE
					M->CN9_TPCTO := CN9->CN9_TPCTO
					Private aHeader3  := {}	//-- variavel utilizada na funcao CN100Grv
					//-- Estorna o contrato atual
					CN100Grv(5)
				EndIf

				//-- gera revisao
				If	cAcao=="2" .And. AScan(aCtrRev,{|x| x[1]+x[2]==CNB->CNB_CONTRA+CNB->CNB_REVISA})==0
					AAdd(aCtrRev,{CNB->CNB_CONTRA,CNB->CNB_REVISA})
					//-- Aditivo de contrato
					CN140GerRev(CNB->CNB_CONTRA,CNB->CNB_REVISA,GetMV("MV_REMADT"),"Processo Remanescente",      ,       ,dDataBase,      ,      ,     ,         ,     ,        ,         ,         ,         ,         ,      ,.F.    ,       ,aDados)
				EndIf
					
				//-- retira do contrato os produtos marcados no remanescente
				If	cAcao=="3"
					//-- cnb e cn9 ja estao posicionados

					CNA->(DbSetOrder(1))
					If	CNA->(DbSeek(xFilial("CNA")+CNB->CNB_CONTRA+CNB->CNB_REVISA+CNB->CNB_NUMERO))

						RecLock("CNA",.F.)
						CNA->CNA_VLTOT  -= CNB->CNB_VLTOT
						CNA->CNA_SALDO  -= CNB->CNB_VLTOT
						MsUnLock()

						RecLock("CN9",.F.)
						CN9->CN9_VLINI  -= CNB->CNB_VLTOT
						CN9->CN9_VLATU  -= CNB->CNB_VLTOT
						CN9->CN9_SALDO	-= CNB->CNB_VLTOT
						CN9->CN9_RESREM := " "
						MsUnLock()

						RecLock("CNB",.F.)
						CNB->(DbDelete())
						MsUnLock()

					EndIf

				EndIf
					
				//-- gera revisao de troca do fornecedor
				If	cAcao=="4"

					cContra:=CNB->CNB_CONTRA
					CN140GerRev(CNB->CNB_CONTRA,CN9->CN9_REVISA,GetMV("MV_REMFOR"),"Processo Remanescente",      ,       ,dDataBase,      ,      ,     ,         ,     ,        ,         ,         ,         ,         ,      ,.F.    ,       ,    ,cPartic,cLoja)

					Exit
				EndIf

			EndIf
			
		EndIf	
			
		If	nQuant > 0
	
			nVlTtCNB   := nQuant * nVlUnit   
				
			If cPartic+cLoja+cFilEnt <> cQuebra
				cQuebra   := cPartic+cLoja+cFilEnt
				nVlTtCN9  := 0
				nVlTtCNA  := 0
				nItemCNB  := 0

				//-- Inicializa integracao com o PCO
				PcoIniLan("000354")
			EndIf
					
			nItemCNB += 1
			//	Tabela CNB - Itens das planilhas de contratos
			dbSelectArea("SB1")
			SB1->(dbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1")+cCodPro))
		    // Posiciona no Edital
		    dbSelectArea("CO1")
			CO1->(dbSetOrder(1)) //CO1_FILIAL+CO1_CODEDT+CO1_NUMPRO
			CO1->(MsSeek(xFilial("CO1")+cCodEdt+cNumProc))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o término do contrato³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dTermino  := CN100DtFim(CO1->CO1_TPPRAZ,dDtIni,CO1->CO1_PRAZO)    
				
			DbSelectArea("CNB")    
			aStrAux := CNB->(dbStruct())	
			RecLock("CNB", .T.)         
			For nCampos := 1 to Len(aStrAux)
				CNB->&(aStrAux[nCampos][1]) := CriaVar(aStrAux[nCampos][1])
			Next nCampos 
			CNB->CNB_FILIAL := xFilial("CNB",cFilEnt) 						//	C	2	 	Filial	Filial do sistema	@!
			If CNB->(FieldPos("CNB_FILORI")) > 0
				CNB->CNB_FILORI := xFilial("CNB")
			EndIf
			CNB->CNB_NUMERO := StrZero(nPlanilha,TamSX3("CNB_NUMERO")[1]) 	//	C	6	 	Nr Planilha	Numero da Planilha	@!
			CNB->CNB_ITEM   := StrZero(nItemCNB, TamSX3("CNB_ITEM")[1])		//	C	3	 	Nr do Item	Numero do Item	99.99.9999
			CNB->CNB_PRODUT := cCodpro										//	C	15	 	Produto	Produto	@!
			CNB->CNB_DESCRI := SB1->B1_DESC									//	C	30	 	Descrição	Descrição	@!
			CNB->CNB_UM     := SB1->B1_UM									//	C	2	 	Unidade	Unidade do Produto	@!
			CNB->CNB_QUANT  := nQuant										//	N	12	4	Quantidade	Quantidade	@E 999,999.9999
			CNB->CNB_QTDORI := nQuant
			CNB->CNB_PRCORI := nVlUnit
			CNB->CNB_VLUNIT := nVlUnit										//	N	18	2	Vl Unitário	Valor Unitário	@E 999,999,999,999.99
			CNB->CNB_VLTOT  := nVlTtCNB				 						//	N	22	2	Valor Total	Valor Total	@E 999,999,999,999,999.99
			CNB->CNB_CONTRA := cNumContr									//	C	15	 	Nr Contrato	Numero do Contrato	@!
			CNB->CNB_DTCAD  := dDataBase									//	D	8	 	Dt Cadastro	Data do Cadastro	 
			CNB->CNB_SLDMED := CNB->CNB_QUANT								//	N	12	4	Saldo	Saldo para ser Medido	@E 999,999.9999
			CNB->CNB_SLDREC := CNB->CNB_QUANT								//	N	12	4	Sld Receber	Saldo a Receber	@E 999,999.9999
			CNB->CNB_NUMSC  := aDados[nY,12]								//  C   6		Numero da solicitacao de compra origem
			CNB->CNB_ITEMSC := aDados[nY,13]								//  C	4		Item da solicitacao de compra origem
			If	CNB->(FieldPos("CNB_CC")) > 0
				CNB->CNB_CC     := aDados[nY,8]								//	C	9		Centro de Custo	@!
				CNB->CNB_CONTA  := aDados[nY,9]								//  C   9		Conta Contabil  @!
	 			CNB->CNB_ITEMCT := aDados[nY,10]							//	C	9		Item Contábil	@!	  
				CNB->CNB_CLVL   := aDados[nY,11]							//	C	9		Classe de Valor	@!
			EndIf
			For nX := 1 To Len(aCTBEnt)
				If Len(aDados[nY])>14 .And. SC1->(FieldPos("C1_EC" +aCTBEnt[nX] +"CR")) > 0 
					&("CNB_EC"+aCTBEnt[nX]+"CR") := aDados[nY,13 + (nX * 2)]
					&("CNB_EC"+aCTBEnt[nX]+"DB") := aDados[nY,14 + (nX * 2)]
				EndIf
			Next nX
		
			CNB->(MsUnlock())
				
			cFilSC1 := xFilial("SC1",If(CNB->(FieldPos("CNB_FILORI")) > 0,CNB->CNB_FILORI,NIL))
			If !Empty(CNB->CNB_NUMSC)
				SC1->(dbSetOrder(1))
				If SC1->(dbSeek(cFilSC1+CNB->(CNB_NUMSC+CNB_ITEMSC)))
					RecLock("SC1",.F.)
					SC1->C1_FLAGGCT	:= "1" //Solicitacao bloqueada para SIGAGCT
					SC1->(MsUnlock())
				EndIf
			Else
				SC1->(dbOrderNickName("GCP01"))					
			  	SC1->(dbSeek(cFilSC1+cCodEdt+cNumProc+cCodpro))
			  	While !SC1->(EOF()) .And. SC1->(C1_FILIAL+C1_CODED+C1_NUMPR+C1_PRODUTO) == cFilSC1+cCodEdt+cNumProc+cCodpro
			  		RecLock("SC1",.F.)
					SC1->C1_FLAGGCT	:= "1" //Solicitacao bloqueada para SIGAGCT
					SC1->(MsUnlock())
											
					SC1->(dbSkip())
				End
			EndIf
			
			AADD(aLogReg[1,2], CNB->(RECNO()))

			//-- Integracao com PCO: Inclusao de item de planilha
			LancaPCO("000354","02","CNTA200",.F.,CNB->CNB_FILIAL)
			
			nVlTtCNA += nVlTtCNB
			nVlTtCN9 += nVlTtCNB
				
			//Caio.Santos - 11/01/13 - Req.72
			If lPrjCni
				RSTSCLOG("CTR",3,/*cUser*/)
			EndIf				
		EndIf		
	
		nX := nY + 1                                                                       
			
		If ( nX > Len(aDados) ) .Or. ( aDados[nX,1]+aDados[nX,2]+aContrt[nX,7] <> cQuebra )
					
			//	Tabela CNA - Cabeçalho de planilhas de contratos	
			DbSelectArea("CNA")
			aStrAux := CNA->(dbStruct())
			RecLock("CNA", .T.)         
			For nCampos := 1 to Len(aStrAux)
				CNA->&(aStrAux[nCampos][1]) := CriaVar(aStrAux[nCampos][1])
			Next nCampos
			CNA->CNA_FILIAL := xFilial("CNA",cFilEnt)							//	C	2	 	Filial	Filial do sistema	@!
			CNA->CNA_CONTRA := cNumContr											//	C	15	 	Nr Contrato	Numero do Contrato	@!
			CNA->CNA_NUMERO := StrzERO(nPlanilha,TamSX3("CNA_NUMERO")[1]) 	//	C	6	 	Nr Planilha	Numero da Planilha	@!
			If lCtVenda
				CNA->CNA_CLIENT := cPartic
				CNA->CNA_LOJACL := cLoja
			Else
				CNA->CNA_FORNEC := cPartic										//	C	6	 	Fornecedor	Código do Fornecedor	@!
				CNA->CNA_LJFORN := cLoja	
			Endif					
			CNA->CNA_DTINI  := dDtIni 											//	D	8	 	Data Inicial	Data Inicial	 
			CNA->CNA_VLTOT  := nVlTtCNA											//	N	18	2	Valor Total	Valor Total	@E 999,999,999,999.99
			CNA->CNA_SALDO  := nVlTtCNA											//	N	18	2	Saldo	Saldo da Planilha	@E 999,999,999,999.99
			CNA->CNA_DTFIM  := dTermino
			CNA->CNA_FLREAJ := '2'
			CNA->CNA_TIPPLA := cTipPla
			CNA->(MsUnLock())
	    	AADD(aLogReg[2,2], CNA->(RECNO())) 								//CNA

	    	//-- Integracao com PCO: Inclusao da Planilha
	    	PcoDetLan("000354","01","CNTA200",.F.,AllTrim(CNA->CNA_FILIAL))
			
			//	Tabela CNC - Amarração fornecedores X contrato
			If !lCtVenda
				dbSelectArea("SA2")
				SA2->(dbSetOrder(1))
				SA2->(MsSeek(xFilial("SA2")+cPartic+cLoja))
		
				DbSelectArea("CNC") 
				aStrAux := CNC->(dbStruct())
				RecLock("CNC", .T.)         
				For nCampos := 1 to Len(aStrAux)
					CNC->&(aStrAux[nCampos][1]) := CriaVar(aStrAux[nCampos][1])
				Next nCampos
				CNC->CNC_FILIAL 	:= xFilial("CNC",cFilEnt)		//	C	2	 	Filial	Filial do Sistema	@!
				CNC->CNC_NUMERO 	:= cNumContr						//	C	15	 	Numero	Numero do Contrato	@!
				CNC->CNC_CODIGO 	:= cPartic							//	C	6	 	Código	Código do Fornecedor	@!
				CNC->CNC_LOJA   	:= cLoja							//	C	2	 	Loja	Loja do Fornecedor	@!
				CNC->CNC_CODED	:= cCodEdt							//	C	15		Cod. Edital	Codigo do Edital	@!
				CNC->CNC_NUMPR	:= cNumProc						//	C	15		Nr. Processo Numero Processo	@!
				CNC->(MsUnLock())
				AADD(aLogReg[3, 2], CNC->(RECNO())) 				//CNC
			EndIf
			
			//	Tabela CNN - Amarração usuario X contrato
			DbSelectArea("CNN")
			aStrAux := CNN->(dbStruct())
			RecLock("CNN", .T.)         
			For nCampos := 1 to Len(aStrAux)
				CNN->&(aStrAux[nCampos][1]) := CriaVar(aStrAux[nCampos][1])
			Next nCampos
			CNN->CNN_FILIAL := xFilial("CNN",cFilEnt)	   	//	C	2	 	Filial		Filial do Sistema	
			CNN->CNN_CONTRA := cNumContr				   		//	C	15	 	Contrato	Numero do Contrato	
			CNN->CNN_USRCOD := cUsrCtrt					   	//	C	6	 	Usuario		Codigo do Usuario
			CNN->CNN_TRACOD := "001"					   		//	C	3	 	Transacao	Codigo da Transacao
			CNN->CNN_GRPCOD := ""						   		//	C	6	 	Grupo		Codigo do Grupo
			CNN->(MsUnLock())
			AADD(aLogReg[4, 2], CNN->(RECNO())) 			//CNN
			
			//	Tabela CN9 - Contratos	    
			DbSelectArea("CN9")
			aStrAux := CN9->(dbStruct())
		    RecLock("CN9", .T.)         
   	    	For nCampos := 1 to Len(aStrAux)
				CN9->&(aStrAux[nCampos][1]) := CriaVar(aStrAux[nCampos][1],.F.)
			Next nCampos 
			CN9->CN9_FILIAL := xFilial("CN9",cFilEnt)		//	C	2	 	Filial	Filial do sistema	@!
			If CN9->(FieldPos("CN9_FILORI")) > 0
				CN9->CN9_FILORI := xFilial("CN9")			//  C	2		Filial de origem do processo de compra
			EndIf
			CN9->CN9_NUMERO 	:= cNumContr					//	C	15	 	Nr Contrato	Numero do Contrato	@!
			CN9->CN9_DTINIC 	:= dDtIni						//	D	8	 	Data Assinatura Contrato
			CN9->CN9_VIGE   	:= CO1->CO1_PRAZO
			CN9->CN9_UNVIGE 	:= CO1->CO1_TPPRAZ			//  C	1	 	Un Vigência	Unidade de Vigência	@! 
			CN9->CN9_DTFIM	:= dTermino		
			CN9->CN9_VLINI  	:= nVlTtCN9					//	N	18	2	Vl Inicial	Valor Inicial Contrato	@E 999,999,999,999.99
			CN9->CN9_VLATU  	:= nVlTtCN9					//	N	18	2	Valor Atual	Valor Atual Contrato	@E 999,999,999,999.99
			CN9->CN9_SALDO	:= nVlTtCN9					//	N	18	2	Saldo	Saldo do Contrato	@E 999,999,999,999.99
			CN9->CN9_SITUAC	:= "02"							//	C	2		Situação	Situação	@!
			CN9->CN9_CODED	:= cCodEdt						//	C	15		Cod. Edital	Codigo do Edital	@!
			CN9->CN9_NUMPR	:= cNumProc					//	C	15		Nr. Processo Numero Processo	@!
			CN9->CN9_MOEDA	:= 1         
			CN9->CN9_FLGREJ	:= '2'         			
			CN9->CN9_FLGCAU 	:= IIF(ALLTRIM(CO1->CO1_CONTRA) == 'S' ,'1','2')
			CN9->CN9_TPCTO  	:= cTipoCnt 
			CN9->CN9_CONDPG 	:= cCondPgto
			If lCtVenda
				CN9->CN9_CLIENT := cPartic
				CN9->CN9_LOJACL := cloja
			Endif	
			If !Empty(aRet[7])
				CN9->CN9_MINCAU := Val(nCaucao)
				CN9->CN9_TPCAUC := "1"
			EndIf
			CN9->(MsUnlock())
		
			AADD(aLogReg[5,2], CN9->(RECNO())) //CN9
			AADD(aLogNrCtr, cNumContr)
				
			If Empty(cContrato)
				cContrato := cSep
			Else
				cContrato += "; "
			EndIf
				
			cContrato += AllTrim(cNumContr)
				
			nReg := CN9->(RECNO())				
				
			//-- Confirma utilização do numero
			ConfirmSx8()

			//-- Finaliza lancamentos do PCO
			PcoFinLan("000354")  
			PcoFreeBlq("000354")
		EndIf
	Next nY   
	//-- Ponto de entrada apos a gravacao do contrato/planilha
	//--  Tabela CN9 - Contratos
	//--  Tabela CNN - Amarração usuario X contrato
	//--  Tabela CNC - Amarração fornecedores X contrato
	//--  Tabela CNA - Cabeçalho de planilhas de contratos
	//--  Tabela CNB - Itens das planilhas de contratos
		
	//-- Formato do Vetor aLogReg passado para o P.E GCP13GRV
	//--  aLogReg[1,1] = Alias da tabela CNB
	//--  aLogReg[1,2] = Registros gravados na tabela CNB 
	//--  aLogReg[2,1] = Alias da tabela CNA
	//--  aLogReg[2,2] = Registros gravados na tabela CNA 
	//--  aLogReg[3,1] = Alias da tabela CNC
	//--  aLogReg[3,2] = Registros gravados na tabela CNC 
	//--  aLogReg[4,1] = Alias da tabela CNN
	//--  aLogReg[4,2] = Registros gravados na tabela CNN 
	//--  aLogReg[5,1] = Alias da tabela CN9
	//--  aLogReg[5,2] = Registros gravados na tabela CN9 
	If	ExistBlock("GCP13GRV")
		ExecBlock("GCP13GRV",.F.,.F.,{aLogReg})
	EndIf
	
	End Transaction
	
EndIf

If lRet
	While GetSX8Len() > nStack
		ConfirmSX8()
	EndDo
Else
	While GetSX8Len() > nStack
		RollBackSX8()
	EndDo
EndIf

RestArea(aArea)
Return({lRet,cContrato})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPEXCLI ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclusao da importacao dos contratos caso cancele            º±±
±±º          ³                                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCP13EXCLI(aLogNrCtr)

Local nX     := 1

For nX := 1 To Len(aLogNrCtr)

	dbSelectArea("CNB")
	dbSetOrder(1)
	dbSeek(AllTrim(xFilial("CNB") + aLogNrCtr[nX]))
	While AllTrim(CNB->CNB_CONTRA) == AllTrim(aLogNrCtr[nX]) .And. CNB->(!Eof())
		RecLock("CNB",.F.)
		dbDelete()
		MsUnlock()	
		dbSkip()	
	End

	dbSelectArea("CNA")
	dbSetOrder(1)
	dbSeek(AllTrim(xFilial("CNA") + aLogNrCtr[nX]))
	While AllTrim(CNA->CNA_CONTRA) == AllTrim(aLogNrCtr[nX]) .And. CNA->(!Eof())
		RecLock("CNA",.F.)
		dbDelete()
		MsUnlock()	
		dbSkip()	
	End

	dbSelectArea("CNC")
	dbSetOrder(1)
	dbSeek(AllTrim(xFilial("CNC") + aLogNrCtr[nX]))
	While AllTrim(CNC->CNC_NUMERO) == AllTrim(aLogNrCtr[nX]) .And. CNC->(!Eof())
		RecLock("CNC",.F.)
		dbDelete()
		MsUnlock()	
		dbSkip()	
	End
	
	dbSelectArea("CNN")
	dbSetOrder(3)
	dbSeek(AllTrim(xFilial("CNN") + aLogNrCtr[nX]))
	While AllTrim(CNN->CNN_CONTRA) == AllTrim(aLogNrCtr[nX]) .And. CNN->(!Eof())
		RecLock("CNN",.F.)
		dbDelete()
		MsUnlock()	
		dbSkip()	
	End
	
	dbSelectArea("CN9")
	dbSetOrder(1)
	dbSeek(AllTrim(xFilial("CN9") + aLogNrCtr[nX]))
	While AllTrim(CN9->CN9_NUMERO) == AllTrim(aLogNrCtr[nX]) .And. CN9->(!Eof())
		RecLock("CN9",.F.)
		dbDelete()
		MsUnlock()
		dbSkip()	
	End

Next nX

CNB->(dbCloseArea())
CNA->(dbCloseArea())
CNC->(dbCloseArea())
CNN->(dbCloseArea())
CN9->(dbCloseArea())

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP13VldNCtrºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o numero do contrato passado como parametro             º±±
±±º          ³                                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCP13VldNCtr(cNumCtr)
Local aAreaAtu	:= GetArea()
Local lRet		:= .T.
Local nX			:= 0

dbSelectArea("CN9")
CN9->(dbSetOrder(1))

If CN9->(dbSeek(xFilial("CN9") + cNumCtr))
	Help(" ",1,"GCP13CON")//"O número de contrato informado já existe."
	lRet:= .F.
EndIf

If lRet
	For nX := 1 to Len(aContrt)
		If aContrt[nX][2] == cNumCtr .And. aContrt[nX][7] == xFilial("CN9")
			Help(" ",1,"GCP13CON")//"O número de contrato informado já existe."
			lRet := .F.
			Exit	
		EndIf
	Next nX
EndIf	

RestArea(aAreaAtu)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCP13FmtNCtr ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Formata o numero do contrato com zeros a esquerda              º±±
±±º          ³                                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCP13FmtNCtr(cNumCtr)
Local lRet 		:= .T.
Local aArea 	:= GetArea()
Local aAreaCN9  := CN9->(GetArea())

If !Empty(cNumCtr)
	cNumCtr:= Replicate('0',TAMSX3("CN9_NUMERO")[1]-Len(AllTrim(cNumCtr))) + cNumCtr
EndIf

lRet := GCP13VldNCtr(cNumCtr)

RestArea(aAreaCN9)
RestArea(aArea)
Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GCPA013   ºAutor  ³Microsiga           º Data ³  06/14/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GCP13VLOK(aRet)	
Local lRet := .T.
Local nX   := 0
Local aArea 	:= GetArea()
Local aAreaCN1  := CN1->(GetArea())
Local cTipoCnt	:= ""

If lRet  // Valida os campos obrigatorios
	For nX := 1 to Len(aRet)
		If Empty(aRet[nX])
			Help(" ",1,"GCPOBRCNT")//"Todos os campos são obrigatorios  para geração do Contrato"
			lRet := .F.
			Exit
		EndIf
	Next nX
EndIf

If lRet
	lRet := GCP13VldNCtr(aRet[2]) .And. UsrExist(aRet[3])
EndIf

If lRet
	lRet := ExistCpo("SE4",aRet[5],1)
EndIf 

If lRet
	lRet := ExistCpo("CNL",aRet[6],1)
EndIf
     
//Valida tipo de contrato
If lRet
	cTipoCnt := Alltrim(GetAdvFVal("CN1","CN1_ESPCTR",xFilial("CN1")+aRet[4] ,1))
	If Alltrim(CO1->CO1_MODALI) == "LL"
		If cTipoCnt != '2' // Leilao deve ser contrato de venda
			Help(" ",1,"GCPCNTVEN")//"O tipo de contrato deve ser de venda"
			lRet := .F.
		EndIf 		 
   	Else
   		If cTipoCnt != '1' // Leilao deve ser contrato de Compra 
   	   		Help(" ",1,"GCPCNTCOM")//"O tipo de contrato deve ser de compra"
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaCN1)
RestArea(aArea)
Return lRet 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LancaPCO ºAutor  ³ Andre Anjos		 º Data ³  07/01/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Encapsulamento da PCODetLan para tratar o novo parametro   º±±
±±º          ³ MV_CFILPCO.                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LancaPCO(cProcesso,cItem,cPrograma,lDeleta,cFilEnt)
Local aArea		:= GetArea()
Local aAreaSM0  := SM0->(GetArea())
Local lPCOFilen := SuperGetMV("MV_CFILPCO",.F.,.F.)
Local cFilBkp	:= cFilAnt

Default lDeleta := .F.

If lPCOFilen
	SM0->(dbSetOrder(1))
	SM0->(dbSeek(cEmpAnt+AllTrim(cFilEnt)))
	cFilAnt := FWCodFil()
EndIf

PcoDetLan(cProcesso,cItem,cPrograma,lDeleta)

SM0->(RestArea(aAreaSM0))
cFilAnt := cFilBkp
RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP013CTR 
Analisa o contrato para saber se o processo remanescente esta sendo realizado em todos os itens ou parcial

@author Alex Egydio
@since 06/05/2013
@version P11.80
/*/
//-------------------------------------------------------------------
Static Function GCP013CTR(cContrat,cRevisa,cPlanilha,aRetorno)
Local aAreaAnt := GetArea()
Local aAreaCNB := CNB->(GetArea())
Local cSeek    := ""
Local lRet := .T.

CNB->(DbSetOrder(1))
If	CNB->(DbSeek(cSeek:=xFilial("CNB")+cContrat+cRevisa+cPlanilha))
	While CNB->(CNB->CNB_FILIAL+CNB->CNB_CONTRA+CNB->CNB_REVISA+CNB->CNB_NUMERO==cSeek)
		//-- Nao achou o produto no vetor aretorno, entao esta fazendo o processo remanescente parcial do contrato
		If	AScan(aRetorno,{|x| x[2]==CNB->CNB_PRODUT})==0
			lRet := .F.
			Exit
		EndIf
		CNB->(DbSkip())
	EndDo
EndIf
RestArea(aAreaCNB)
RestArea(aAreaAnt)
Return(lRet)

