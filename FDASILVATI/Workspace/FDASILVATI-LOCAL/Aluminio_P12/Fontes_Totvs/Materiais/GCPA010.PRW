#INCLUDE "Protheus.ch"
#INCLUDE "GCPA010.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GCPA010 ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Programa para gerar os pedidos de venda do Edital          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCP - Gestão de Compras Publicas                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GCPA010()

Local aAliasAnt := GetArea()
Local cFileLog  := ""
Local cPath     := ""
Local cCondPag  := ""
Local cTes      := ""
Local cCliente  := ""
Local cLoja     := ""
Local cCodpro   := ""
Local cCodEdt   := ""
Local cNumProc  := ""
Local cObs      := STR0001+Alltrim(CO1->CO1_CODEDT) //"Ref. Edital "
Local nQuant    := 0
Local nVlUnit   := 0
Local cQuebra   := ""
Local cItem     := ""
Local aParam    := {}
Local aRet      := {}
Local lRet      := .F.
Local cCadastro := STR0002 //"Pedido de Venda"
Local cPedidos  := ""
Local cSep      := STR0003//"Pedidos de Venda Gerados: "
Local aDados    := {}
Local aRetorno  := {}
Local nX
Local cQuery	:= ""      
Local lPrjCni	:= FindFunction("ValidaCNI") .And. ValidaCNI() 

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.

cCondPag := Space(3)
cTes     := Space(3)

//-- array com o retorno do parambox
AAdd(aRet,cCondPag)  // condicao de pagamento
AAdd(aRet,cTes)      // Tes

//-- array com a configuracao do parambox
AAdd(aParam,{1,STR0004,aRet[1],"@!","ExistCpo('SE4')","SE4","",50,.T.}) //"Cond.Pagto."
AAdd(aParam,{1,STR0009,aRet[2],"@9","ExistCpo('SF4') .And. mv_par02>'500'","SF4","",50,.T.})//"TES"

//-- chamada da funcao parambox()
lRet := ParamBox(aParam,cCadastro,@aRet,,,.T.,80,3)

If ! lRet
	Help(" ",1,"GCP10CAN")//"A operação foi cancelada."
	Return({lRet,cPedidos})
Endif

cCondPag := aRet[1]
cTes     := aRet[2]

//-- chama funcao para criar os clientes a partir dos pre-clientes. Retorna array com os clientes
//-- aDados := { 1-CODIGO, 2-LOJA, 3-ITEM, 4-CODPRO, 5-QUANT, 6-VLUNIT}
MsgRun(STR0005,,{|| aDados := GCPA009()})//"Verificando ganhadores..."

If Len(aDados) == 0
	lRet := .F.
Endif	

Begin Transaction

//Verifica se é processo remanescente, busca o numero para limpar resíduo
If !lPrjCni .And. CO1->CO1_REMAN .And. lRet
	aRetorno := LimpRes(CO1->CO1_COPC)
	lRet 	 := aRetorno[1,1]
EndIf

If lRet
	//-- gera pedido para os primeiros colocados de cada produto
	For nX:=1 To Len(aDados)
		
		cCliente := aDados[nX,1]
		cLoja    := aDados[nX,2]
		cCodpro  := aDados[nX,3]
		nQuant   := aDados[nX,4]
		nVlUnit  := aDados[nX,5]
		cCodEdt  := aDados[nX,6]
		cNumProc := aDados[nX,7]
	
		
		If cCliente+cLoja <> cQuebra
		
			cQuebra := cCliente+cLoja
		
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+cCliente+cLoja)
			
			cTipoCli := SA1->A1_TIPO
			
			//-- Preenche cabecalho
			aCab := {}
		
			AAdd(aCab,{"C5_TIPO"   	, "N"			,NIL})
			AAdd(aCab,{"C5_CLIENTE"	, cCliente		,NIL})
			AAdd(aCab,{"C5_CLIENT" 	, cCliente		,NIL})
			AAdd(aCab,{"C5_LOJACLI"	, cLoja			,NIL})
			AAdd(aCab,{"C5_LOJAENT"	, cLoja			,NIL})
			AAdd(aCab,{"C5_TIPOCLI"	, cTipoCli		,NIL})
			AAdd(aCab,{"C5_EMISSAO"	, dDataBase 	,NIL})
			AAdd(aCab,{"C5_CONDPAG"	, cCondPag	  	,NIL})
			AAdd(aCab,{"C5_MENNOTA"	, cObs		  	,NIL})
			AAdd(aCab,{"C5_CODED"	, cCodEdt	  	,NIL})
			AAdd(aCab,{"C5_NUMPR"	, cNumProc	  	,NIL})
		
			aItens := {}
			cItem  := StrZero(1,Len(SC6->C6_ITEM))
			
		Endif
			
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+cCodPro)
		
		//Verifica se é processo remanescente, busca o saldo do pedido de venda
		IF CO1->CO1_REMAN
			nPos := Ascan(aRetorno,{|x| x[2] == cCodPro})
			If Empty(nPos)
				nQuant := 0
			Else
				nQuant := aRetorno[nPos,3]
			EndIf
		EndIf
		
		If nQuant > 0
			//-- Preenche itens
			AAdd(aItens,{   {"C6_ITEM"	    , cItem							,NIL},;
							{"C6_PRODUTO"	, cCodPro						,NIL},;
							{"C6_DESCRI"  	, SB1->B1_DESC			        ,NIL},;
							{"C6_UM"		, SB1->B1_UM					,NIL},;
							{"C6_QTDVEN"	, nQuant	 					,NIL},;
							{"C6_PRCVEN"	, nVlUnit						,NIL},;
							{"C6_PRUNIT"	, nVlUnit						,NIL},;
							{"C6_VALOR"	, nQuant * nVlUnit				,NIL},;
							{"C6_TES"		, cTES 							,NIL},;
							{"C6_LOCAL"	, SB1->B1_LOCPAD				,NIL},;
							{"C6_ENTREG" 	, dDataBase       				,NIL}})
							
			cItem  := Soma1(cItem,Len(SC6->C6_ITEM))
		EndIf
	
		nY := nX + 1
		
		If ( nY > Len(aDados) ) .Or. ( aDados[nY,1]+aDados[nY,2] <> cQuebra )
	   		lMsErroAuto := .F.
			lMsHelpAuto := .T.
			MsExecAuto({|x,y,z| Mata410(x,y,z)},aCab,aItens,3)
			
			If lMsErroAuto
				DisarmTransaction()
				lMsErroAuto := .F.
				AutoGrLog(STR0006+RTrim(CO1->CO1_CODEDT)+STR0007+RTrim(CO1->CO1_NUMPRO)+STR0008+RTrim(cCliente)) //"Não foi possível gerar o pedido para o Edital "##" Nr.Processo "##" Cliente "
			Else
				cPedidos += cSep + SC5->C5_NUM
				cSep := ","	
			Endif
		
		Endif	
	Next nX
EndIf

End Transaction

cFileLog := NomeAutoLog()

If !Empty(cFileLog)
	MostraErro(cPath,cFileLog)
Endif

RestArea(aAliasAnt)

Return({lRet,cPedidos})

