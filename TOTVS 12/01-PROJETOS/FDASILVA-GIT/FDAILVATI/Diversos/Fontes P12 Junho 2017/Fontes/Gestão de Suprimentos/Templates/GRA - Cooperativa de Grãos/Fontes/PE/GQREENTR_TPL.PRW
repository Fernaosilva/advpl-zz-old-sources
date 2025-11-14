#Include "Protheus.ch"

/*

IMPLEMENTACAO PARA TRATAMENTO DE NOTAS A FIXAR

PONTOS DE ENTRADA:
GQREENTR: apos a gravacao da Nota de Entrada
MT100GE2: apos a gravacao do titulo gerado pela Nota de entrada

PARAMETROS:
MV_FIXSER	CARACTER	Series de Notas Fiscais de Entrada a Fixar
MV_FIXTES	CARACTER	TES dos itens de Notas Fiscais a Fixar
MV_FIXNAT	CARACTER	Natureza do Titulo Provisorios a Fixar
MV_COMTES	CARACTER	TES dos itens de Notas Fiscais complementar
MV_DEVTES	CARACTER	TES dos itens de Notas Fiscais de devolucao

CAMPOS:
B1_MOEDA	N 2  0	99				Moeda		Moeda do Produto
F4_FIXAR   	C 1  0	!				Fixar		TES a Fixar	(S/N)   S=Sim;N=Nao
D1_QTDCOMP	N 11 2 @E 99999999.99   Qtde Comp   Quantidade complementar (para achar o valor do item) Visualizar
D1_VALSACA  N 09 2 @E 999,999.99    Vlr.Saca    Valor na moeda 2 (saca)									Visualizar
'

GATILHOS:
dominio		contra-d	seq		regra
D1_QTDCOMP	D1_VALSACA	001		U_VALSACA()   	"TIRAR DE USO"
D1_QTDCOMP	D1_TOTAL	002		U_CalcComp()	"TIRAR DE USO"
D1_VALSACA	D1_TOTAL	001		U_CalcComp()	"TIRAR DE USO"


*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GQREENTR ºAutor  ³ Choite             º Data ³ 26/02/04    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ APOS A GRAVACAO DO SF1                           (MATA100A)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gera nota A FIXAR e titulo provisorio                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Template Function GQREENTR()

LOCAL aArea 	:= GetArea()
LOCAL aAreaSF1  := SF1->(GetArea())
LOCAL aAreaSD1  := SD1->(GetArea())
LOCAL aAreaSB1  := SB1->(GetArea())
LOCAL aAreaSE2  := SE2->(GetArea())
LOCAL aAreaSF4  := SF4->(GetArea())
LOCAL aCabNFE 	:= {}
LOCAL aIteTempNFE:= {}
LOCAL aItens := {}
local aTitPag
local cSerie:= Substr(SuperGETMV("MV_FIXSER",.F.,'AFX'),1,3)          // SERIE DA NOTA A FIXAR
local cTES 	:= Substr(SuperGETMV("MV_FIXTES",.F.,'   '),1,3)          // TES DA NOTA A FIXAR
local cNatu	:= Substr(SuperGETMV("MV_FIXNAT",.F.,Space(10)),1,10)     // NATUREZA DO TITULO A FIXAR PROVISARIO
Local nSavNF		:= MaFisSave()
LOCAL nQtdSegun := 0
LOCAL nVUnit 	:= 0
LOCAL cMoedaProd
LOCAL nValMoeda                               
Local nArred := TamSx3("D1_VUNIT")[2]

IF HasTemplate("COL") .And. !l103Auto  // se não for execauto, para nao ficar em LOOP
	// Posiciona tabela de TES para verifica se o TES e´ a fixar
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial("SF4")+SD1->D1_TES)
	
	IF SF4->F4_FIXAR=="S"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ GERAÇÃO DA NOTA A FIXAR     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF SF1->F1_SERIE<>cSerie .AND. SF1->F1_TIPO=="N"
			// Grava nota fiscal
			aadd(aCabNFE,{"F1_TIPO"  	,SF1->F1_TIPO		,Nil})
			aadd(aCabNFE,{"F1_ESPECIE"	,SF1->F1_ESPECIE	,Nil})
			aadd(aCabNFE,{"F1_FORMUL"	,"S"				,Nil})
			aadd(aCabNFE,{"F1_DOC"  	,SF1->F1_DOC		,Nil})
			aadd(aCabNFE,{"F1_SERIE"	,cSerie				,Nil})
			aadd(aCabNFE,{"F1_COND"		,""					,Nil})
			aadd(aCabNFE,{"F1_EMISSAO"	,SF1->F1_EMISSAO	,Nil})
			aadd(aCabNFE,{"F1_FORNECE"	,SF1->F1_FORNECE	,Nil})
			aadd(aCabNFE,{"F1_LOJA"  	,SF1->F1_LOJA		,Nil})
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			
			DbSelectArea("SM2") // MOEDAS
			DbSetOrder(1) //M2_DATA
			
			nQtdSegun := 0  // qtde na segunda unidade - saca (moeda)
			DbSelectArea("SD1")
			DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			While !EOF() .and. xFilial("SD1")==SD1->D1_FILIAL .AND.;
				  (SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)==(SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA)
				
				// Posiciona Produto
				SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
				
				// Posiciona moeda do produto
				nVUnit := 0  // Valor unitario
				IF SM2->(DbSeek(dDatabase))
					cMoedaProd	:= Alltrim(str(SB1->B1_MOEDA))
					
					IF cMoedaProd=="0"
						MsgAlert("Nao existe moeda definida para o produto","Verifique produto")
					ELSE
						cMoeda 		:= "SM2->M2_MOEDA" + cMoedaProd
						nValMoeda 	:= &cMoeda
						
						IF nValMoeda==0
							MsgAlert("Nao existe valor para a moeda " + cMoedaProd + " em " + dtoc(dDatabase),"Verifique moedas")
						ENDIF
						
						// converte para primeira unidade, POIS A MOEDA ESTÁ NA SEGUNDA UNIDADE (SACA)
						IF SB1->B1_CONV<>0
							IF SB1->B1_TIPCONV=="M"
								nVUnit := Round(nValMoeda * SB1->B1_CONV,nArred)
							ELSE
								nVUnit := Round(nValMoeda / SB1->B1_CONV,nArred)
							ENDIF
						ELSE
							MsgAlert("Nao foi definido fator de conversao de unidade de medida para o produto","Verifique produto")
						ENDIF
					ENDIF
				ENDIF
				
				// Totaliza a qte na 2.UM (saca) para gerar o titulo
				nQtdSegun += SD1->D1_QTSEGUM
				
				aIteTempNFE := {}
				aadd(aIteTempNFE,{"D1_ITEM"		,SD1->D1_ITEM		,Nil})
				aadd(aIteTempNFE,{"D1_COD"		,SD1->D1_COD		,Nil})
				aadd(aIteTempNFE,{"D1_UM"		,SD1->D1_UM			,Nil})
				aadd(aIteTempNFE,{"D1_FORMUL"	,"S"				,Nil})
				If !Empty(SD1->D1_SEGUM)
					aadd(aIteTempNFE,{"D1_SEGUM"	,SD1->D1_SEGUM	,Nil})
				EndIf
				aadd(aIteTempNFE,{"D1_QUANT"	,SD1->D1_QUANT			,Nil})
				aadd(aIteTempNFE,{"D1_VUNIT"	,nVUnit     			,Nil})
				aadd(aIteTempNFE,{"D1_TOTAL"	,(SD1->D1_QUANT*nVUnit)	,Nil})
				aadd(aIteTempNFE,{"D1_EMISSAO"	,SD1->D1_EMISSAO		,Nil})
				aadd(aIteTempNFE,{"D1_IPI"		,SD1->D1_IPI			,Nil})
				aadd(aIteTempNFE,{"D1_PICM"		,SD1->D1_PICM			,Nil})
				aadd(aIteTempNFE,{"D1_TES"		,cTes					,Nil})
				If !Empty(SD1->D1_CC)				// ADICIONADO EM 14/05/04
					aadd(aIteTempNFE,{"D1_CC"	,SD1->D1_CC	,Nil})
				EndIf
				If !Empty(SD1->D1_RATEIO)				// ADICIONADO EM 14/05/04
				aadd(aIteTempNFE,{"D1_RATEIO"	,SD1->D1_RATEIO			,Nil})
				EndIf
				aadd(aIteTempNFE,{"D1_LOCAL"	,SD1->D1_LOCAL			,Nil})
				If !Empty(SD1->D1_LOCPAD)
					aadd(aIteTempNFE,{"D1_LOCPAD",SD1->D1_LOCPAD		,Nil})
				EndIf                 
				
				// Inicio do tratamento do Lote                            
				If !Empty(SD1->D1_LOTEFOR)
					aadd(aIteTempNFE,{"D1_LOTEFOR",SD1->D1_LOTEFOR		,Nil})				
				EndIf
				If !Empty(SD1->D1_LOTECTL)
					aadd(aIteTempNFE,{"D1_LOTECTL",SD1->D1_LOTECTL		,Nil})				
				EndIf
				If !Empty(SD1->D1_NUMLOTE)
					aadd(aIteTempNFE,{"D1_NUMLOTE",SD1->D1_NUMLOTE		,Nil})				
				EndIf
				If !Empty(SD1->D1_DTVALID)
					aadd(aIteTempNFE,{"D1_DTVALID",SD1->D1_DTVALID		,Nil})				
				EndIf                              
				// Termino do tratamento do Lote

				// Inicio do Tratamento do Endereco Fisico
				If !Empty(SD1->D1_ENDER)                                                   
					aadd(aIteTempNFE,{"D1_ENDER",SD1->D1_ENDER		    ,Nil})				
				EndIf
				// Termino do tratamento do Endereco Fisico
				
				aadd(aIteTempNFE,{"D1_BRICMS"	,SD1->D1_BRICMS			,Nil})
				aadd(aIteTempNFE,{"D1_ICMSRET"	,SD1->D1_ICMSRET		,Nil})
				aadd(aIteTempNFE,{"D1_VALFRE"	,SD1->D1_VALFRE			,Nil})
				aadd(aItens,aIteTempNFE)
				DbSkip()
			END         
			                  
    		// ADICIONADO EM 14/05/04
		  	FG_X3Ord("C",, aCabNFE)
		  	FG_X3Ord("I",, aItens) 			
			
			BEGIN TRANSACTION    
			
			//Chamada do MATA103 (Nota Fiscal de Entrada)
			lMsHelpAuto := .t.
			lMsErroAuto := .f.
			
			nSavNF		:= MaFisSave()
			MaFisEnd()
			MSExecAuto({|x,y| MATA103(x,y)},aCabNFE,aItens,3)
			MaFisRestore(nSavNF)
			
			If lMsErroAuto
				MostraErro()
				DisarmTransaction()
				Break
			Endif

			RecLock("SF1",.F.)
			SF1->F1_PREFIXO	:= cSerie	// SF1->F1_SERIE MAD 09/08/04
			SF1->F1_DUPL	:= SF1->F1_DOC
			MsUnlock()

			// gera titulo A PAGAR PROVISORIO NA MOEDA DO PRODUTO
			aTitPag := {{"E2_PREFIXO"	,SF1->F1_PREFIXO	,Nil},;
						{"E2_FILIAL"	,xFilial("SE2")		,Nil},;
						{"E2_NUM"		,SF1->F1_DOC		,Nil},;
						{"E2_PARCELA"	,' '				,Nil},;
						{"E2_TIPO"		,'PR '				,Nil},;
						{"E2_NATUREZ"	,cNatu				,Nil},;
						{"E2_FORNECE"	,SF1->F1_FORNECE	,Nil},;
						{"E2_LOJA"		,SF1->F1_LOJA		,Nil},;
						{"E2_EMISSAO"	,SF1->F1_EMISSAO	,NIL},;
						{"E2_VENCTO"	,ctod('31/12/'+str(year(SF1->F1_EMISSAO),4)),NIL},;
						{"E2_VENCREA"	,ctod('31/12/'+str(year(SF1->F1_EMISSAO),4)),NIL},;
						{"E2_MOEDA"		,VAL(cMoedaProd)	,NIL},;
						{"E2_VALOR"		,nQtdSegun			,Nil}}

			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| FINA050(x,y,z)},aTitPag,,3)
			If lMsErroAuto
				mostraerro()
				DisarmTransaction()
				break
			EndIf
			
			END TRANSACTION
		ENDIF
	ENDIF
	// Restaura areas originais
	RestArea(aAreaSF1)
	RestArea(aAreaSD1)
	RestArea(aAreaSB1)
	RestArea(aAreaSE2)
	RestArea(aAreaSF4)
	RestArea(aArea)
ENDIF
     
// Determina que os romaneios ja foram selecionados
// Variavel utilizada no rdmake CACMIA12.
If Type("__lSelRom") <> "U"
	__lSelRom := .F.
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CALCCOMP ºAutor  ³ Choite             º Data ³ 05/03/04    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua calculo do valor complementar (D1_TOTAL)            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
FORA DE USO, AGORA É USADA A ROTINA GERACOMP.PRE
*/
USER FUNCTION CALCCOMP()
LOCAL aArea 	:= GetArea()
LOCAL aAreaSD1  := SD1->(GetArea())
LOCAL aAreaSB1  := SB1->(GetArea())
LOCAL nPQtdComp := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_QTDCOMP"})
LOCAL nPValSaca := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_VALSACA"})
LOCAL nPTotal   := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_TOTAL"})
LOCAL nD1_TOTAL := 0
LOCAL cChaveSD1
LOCAL nVal1UM
LOCAL cCampo
LOCAL nNFORI     := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_NFORI"})
LOCAL nSERIORI   := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_SERIORI"})
LOCAL cFornece   := CA100FOR+CLOJA
Local nArred     := TamSx3("D1_VUNIT")[2]

IF cTipo=="C"
	IF empty(acols[1,nNFORI])
		Alert("Informar Nota Fiscal Origem")
		RETURN(acols[n,nPTotal])
	ENDIF
	
	IF READVAR()=="M->D1_QTDCOMP"
		nQtdComp := M->D1_QTDCOMP
		nValSaca := acols[1,nPValSaca]
	ELSEIF READVAR()=="M->D1_VALSACA"
		nQtdComp := acols[1,nPQtdComp]
		nValSaca := M->D1_VALSACA
	ENDIF
	
	
	// Posiciona no item da NF Original
	cChaveSD1	:= acols[1,nNFORI]+acols[1,nSERIORI]+cFornece
	DbSelectArea("SD1")
	DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	DbSeek(xFilial("SD1")+cChaveSD1)
	
	// Posiciona Produto
	DbSelectArea("SB1")
	DbSeek(xFilial("SB1")+SD1->D1_COD)
	// converte para primeira unidade, POIS A MOEDA ESTÁ NA SEGUNDA UNIDADE (SACA)
	IF SB1->B1_CONV<>0
		IF SB1->B1_TIPCONV=="M"
			nVal1UM := Round(nValSaca * SB1->B1_CONV,nArred)
		ELSE
			nVal1UM := Round(nValSaca / SB1->B1_CONV,nArred)
		ENDIF
	ENDIF
	
	// Calculo do total do item da nota
	//           vl.saca  - pr.unit. nf original
	nD1_TOTAL := (nVal1UM - SD1->D1_VUNIT) * nQtdComp
	
	MaFisRef("IT_VALMERC","MT100",nD1_TOTAL)
ENDIF

RestArea(aAreaSD1)
RestArea(aAreaSB1)
RestArea(aArea)

Return(nD1_TOTAL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VALSACA  ºAutor  ³ Choite             º Data ³ 08/03/04    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Traz valor do dia referente a saca no campo D1_VALSACA     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Dispara gatilho ao digitar o D1_QTDCOMP, a fim de prencher º±±
±±º          ³ o valor da saca do dia                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
FORA DE USO, AGORA É USADA A ROTINA GERACOMP.PRE
*/
USER FUNCTION VALSACA()

LOCAL aArea 	:= GetArea()
LOCAL aAreaSD1  := SD1->(GetArea())
LOCAL aAreaSB1  := SB1->(GetArea())
LOCAL aAreaSF4  := SF4->(GetArea())
LOCAL nNFORI    := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_NFORI"})
LOCAL nSERIORI  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_SERIORI"})
LOCAL nPValSaca := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_VALSACA"})
LOCAL cFornece  := CA100FOR+CLOJA
LOCAL nRet := acols[1,nPValSaca]

IF cTipo=="C"
	IF !Empty(acols[1,nNFORI]) .and.  nRet=0 // SE A NOTA ORIGEM ESTIVER PREENCHIDA
		// Posiciona no item da NF Original
		cChaveSD1	:= acols[1,nNFORI]+acols[1,nSERIORI]+cFornece
		DbSelectArea("SD1")
		DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		DbSeek(xFilial("SD1")+cChaveSD1)
		
		// Posiciona tabela de TES para verifica se o TES e´ a fixar
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial("SF4")+SD1->D1_TES)
		
		IF SF4->F4_FIXAR=="S"  // TEM ORIGEM É A FIXAR
			
			// Posiciona Produto
			DbSelectArea("SB1")
			DbSeek(xFilial("SB1")+SD1->D1_COD)
			
			// Posiciona moeda
			IF SM2->(DbSeek(dDatabase))
				cMoedaProd	:= alltrim(str(SB1->B1_MOEDA))
				cMoeda 		:= "SM2->M2_MOEDA" + cMoedaProd
				nRet 		:= &cMoeda
			ENDIF
		ENDIF
	ENDIF
	
ENDIF

// Restaura areas originais.
RestArea(aAreaSD1)
RestArea(aAreaSF4)
RestArea(aAreaSB1)
RestArea(aArea)

Return(nRet)
