#INCLUDE "ACDI010.ch" 
#include "PROTHEUS.ch"
#include "apvt100.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDI010  ³ Autor ³ Sandro                ³ Data ³ 05/02/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao de etiquetas de produto                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDI010
Local nOpcao
Local cPerg := If(IsTelNet(),'VTPERGUNTE','PERGUNTE')

IF ! &(cPerg)("AII010",.T.)
	Return
EndIF
nOpcao := MV_PAR01
If nOpcao == 1    // por produto
	If IsTelNet()
		ACDI10PR()
	Else
		Processa({||ACDI10PR()})
	EndIf
ElseIf nOpcao == 2 //pelo recebimento
	If IsTelNet()
		ACDI10NF()
	Else
		Processa({||ACDI10NF()})
	EndIf
ElseIf nOpcao == 3 //pelo pedido de compra
	If IsTelNet()
		ACDI10PD()
	Else
		Processa({||ACDI10PD()})
	EndIf
ElseIf nOpcao == 4  //Unidade de despacho
	If IsTelNet()
		ACDI10DE()
	Else
		Processa({||ACDI10DE()})
	EndIf
ElseIf nOpcao == 5 // caixa
	If IsTelNet()
		ACDI10CX()
	Else
		Processa({||ACDI10CX()})
	EndIf
Endif
Return

Function ACDI10PR(nID,cImp)
Local cIndexSB1,cCondicao
Local nSerie,nCopias,nQtde
Local cCodPro,aRet
Local cPerg := If(IsTelNet(),'VTPERGUNTE','PERGUNTE')
Local cReimp:=""
Local cCodSep
Local cCodID
Local cNFEnt
Local cSeriee
Local cFornec
Local cLojafo
Local cArmazem
Local cOP
Local cNumSeq
Local cLote
Local cSLote
Local dValid
Local cCC
Local cLocOri
Local lAjustaQE := SuperGetMv("MV_CBAJUQE",.F.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

CBChkTemplate()
If nID#NIL
	aRet:= CBRetEti(nID,'01',NIL,.T.)
	If Len(aRet) == 0
		return .f.
	EndIf
	cCodPro  := aRet[1]
	cReimp   :='R'
	nQtde    := CB0->CB0_QTDE
	cCodSep  := CB0->CB0_USUARIO
	cCodID   := CB0->CB0_CODETI
	cNFEnt   := CB0->CB0_NFENT
	cSeriee  := CB0->CB0_SERIEE
	cFornec  := CB0->CB0_FORNEC
	cLojafo  := CB0->CB0_LOJAFO
	cArmazem := CB0->CB0_LOCAL
	cOP      := CB0->CB0_OP
	cNumSeq  := CB0->CB0_NUMSEQ
	cLote    := CB0->CB0_LOTE
	cSLote   := CB0->CB0_SLOTE
	dValid   := CB0->CB0_DTVLD
	cCC      := CB0->CB0_CC
	cLocOri  := CB0->CB0_LOCORI
Else
	IF ! &(cPerg)("AII011",.T.)
		Return
	EndIF
	If IsTelNet()
		VtMsg(STR0001) //'Imprimindo'
	EndIF
	cCodID   := nID
	cArmazem := MV_PAR03
	cLocOri  := MV_PAR05
EndIf

If ! CB5SetImp(If(cCodPro==NIL,MV_PAR08,cImp),IsTelNet())
	CBAlert(STR0002)   //'Codigo do tipo de impressao invalido'
	Return .f.
EndIF
cIndexSB1 := CriaTrab(nil,.f.)
DbSelectArea("SB1")
cCondicao :=""
cCondicao := cCondicao + "B1_FILIAL  == '"+ xFilial()+"' .And. "
cCondicao := cCondicao + "B1_COD     >= '"+If(cCodPro==NIL,mv_par01,cCodPro) +"' .And. "
cCondicao := cCondicao + "B1_COD     <= '"+If(cCodPro==NIL,mv_par02,cCodPro) +"'"
IndRegua("SB1",cIndexSB1,"B1_COD",,cCondicao,,.f. )
DBGoTop()
While ! SB1->(Eof())
	If CBProdUnit(SB1->B1_COD)  // nao verificar se controla quantidade variavel, porque esta rotina deverá ser utilizada
		// geralmente quando for produto no padrao EAN
		nCopias := IF(cCodPro==NIL,If(Empty(MV_PAR07),1,MV_PAR07),1)
		If CBQtdVar(SB1->B1_COD)
			nQtde   := If(Empty(MV_PAR06),1,MV_PAR06)
		Else
		   If lAjustaQE
				AjustaAux({SB1->B1_COD,str(0,10,2),str(CBQEmbI(),10,2),str(0,10,2),str(0,10)})		   
		   EndIf
			nQtde   := CBQEmbI()
		EndIf
	Else
		SB1->(DbSkip())
		Loop
	EndIf
	If ! CBImpEti(SB1->B1_COD)
		SB1->(DbSkip())
		Loop
	EndIf
	If ExistBlock('IMG01')
		//ExecBlock('IMG01',,,{nQE,,nID,nQtde,,,,,If(Empty(MV_PAR03)," ",MV_PAR03),,,,,,,If(Empty(MV_PAR05)," ",MV_PAR05)})
		ExecBlock('IMG01',,,{nQtde,cCodSep,cCodID,nCopias,cNFEnt,cSeriee,cFornec,cLojafo,cArmazem,cOP,cNumSeq,cLote,cSLote,dValid,cCC,cLocOri})
	EndIf
	Sb1->(DbSkip())
End
RetIndex("SB1")
Ferase(cIndexSB1+OrdBagExt())
If ExistBlock('IMG00')
	ExecBlock('IMG00',,,{cReimp+PROCNAME(),})
EndIf
MSCBCLOSEPRINTER()
Return .t.


Function ACDI10NF(cNotade,lOrigNota,lAuto)
Local nQtde,nQe                             
Local nTamNota	:= TamSx3("F1_DOC")[1]
Local nTamSerie	:= TamSx3("F1_SERIE")[1]
Local cNotaate
Local cPerg := If(IsTelNet(),'VTPERGUNTE','PERGUNTE')
Local nResto:=0
Local lImpNova:= .t.
Local aArea:= GetArea()
Local aAreaCB0:= CB0->(GetArea())
Local aAreaSF1:= SF1->(GetArea())
Local aAreaSD1:= SD1->(GetArea())
Local aAreaSB1:= SB1->(GetArea())
Local aAreaSB5:= SB5->(GetArea())
Local cNumSeq:=""  
Local aItens:={}
Local lAjustaQE := SuperGetMv("MV_CBAJUQE",.F.,.F.)

CBChkTemplate()
DEFAULT lAuto := .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

IF lOrigNota==nil .or. ! lOrigNota
	IF ! &(cPerg)("AII012",.T.)
		RestArea(aArea)
		RestArea(aAreaCB0)
		RestArea(aAreaSF1)
		RestArea(aAreaSD1)
		RestArea(aAreaSB1)
		RestArea(aAreaSB5)
		Return
	EndIF
	If IsTelNet()
		VtMsg(STR0001) //'Imprimindo'
	EndIf
EndIf

If cNotade==NIL
	cNotade  := MV_PAR05+MV_PAR07+MV_PAR01+MV_PAR02
	cNotaate := MV_PAR06+MV_PAR08+MV_PAR03+MV_PAR04
	IF ! CB5SetImp(MV_PAR09,IsTelNet())
		If lAuto
			conout(STR0002)
		Else         
			CBAlert(STR0002) //'Codigo do tipo de impressao invalido'
		EndIf
		Return
	EndIF
Else
	If ! lAuto .and. ! CBYesNo(STR0009,STR0010) //"Confirma a Impressao de Etiquetas"###"Aviso"
		Return
	EndIf
	cNotaate := cNotade
	IF ! CB5SetImp(CBRLocImp("MV_IACD02"),IsTelNet())
		If lAuto
			conout(STR0002)
		Else
			CBAlert(STR0002) //'Codigo do tipo de impressao invalido'
		EndIf
		RestArea(aArea)
		RestArea(aAreaCB0)
		RestArea(aAreaSF1)
		RestArea(aAreaSD1)
		RestArea(aAreaSB1)
		RestArea(aAreaSB5)
		Return
	EndIF
EndIf

CB0->(DbSetOrder(1))
dbSelectArea('SF1')
SF1->(dbsetOrder(1))
SD1->(dbsetOrder(1))
SB1->(dbsetOrder(1))
SB5->(dbsetOrder(1))

SF1->(dbSeek(xFilial()+Left(cNotade,nTamNota+nTamSerie),.t. ))
While SF1->(!EOF()) .and. ;
	xFilial("SF1") == SF1->F1_FILIAL .and.  ;
	SF1->(F1_DOC+F1_SERIE) >= Left(cNotade,nTamNota+nTamSerie) .and.;
	SF1->(F1_DOC+F1_SERIE) <= Left(cNotaate,nTamNota+nTamSerie)
	IF ! (SF1->(F1_FORNECE+F1_LOJA) >= Right(cNotade,8) .and.;
		SF1->(F1_FORNECE+F1_LOJA) <= Right(cNotaate,8))
		SF1->(dbSkip())
		LOOP
	EndIf
	lImpNova := .T.
	// analise se tem etiqueta com movimento
	CB0->(DbSetOrder(6))
	If CB0->(DbSeek(xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	   lImpNova := .T.
		While CB0->(! Eof() .and. xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA ==;
			CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO)
			If !Empty(CB0->CB0_NUMSEQ)
				lImpNova := .f.            
				exit
			EndIf 
			CB0->(DbSkip())
		Enddo  
	Else             
	   lImpNova := .t.
	EndIf
	
	If lImpNova
	   // Exclusao da etiquetas antigas
		CB0->(DbSetOrder(6))
		CB0->(DbSeek(xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		While CB0->(! Eof() .and. xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA ==;
			CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO)
			RecLock("CB0")
			CB0->(DbDelete())
			CB0->(MsUnlock())
			CB0->(DbSkip())
		Enddo
		                     
		//AJusta Qtde por embalagem do produto      
		If lAjustaQE
		   aItens:={}
			SD1->(dbSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)	)
			While SD1->(!EOF()) .and.;
				xFilial('SD1')  == SD1->D1_FILIAL .and. ;
				SD1->D1_DOC     == SF1->F1_DOC    .and. ;
				SD1->D1_SERIE   == SF1->F1_SERIE  .and. ;
				SD1->D1_FORNECE == SF1->F1_FORNECE .and.;
				SD1->D1_LOJA    == SF1->F1_LOJA               
				SB1->(dbSeek(xFilial()+SD1->D1_COD))
				nQE   := CBQEmbI()
				nQtde := Int(SD1->D1_QUANT/nQE)
				nResto  :=SD1->D1_QUANT%nQE                                               
				If nResto >0
				   nQtde++
				EndIf
				SD1->(aadd(aItens,{D1_COD,Str(SD1->D1_QUANT,10,2),Str(nQe,10,2),Str(nResto,10,2),Str(nQtde,10)}))
				SD1->(dbSkip()	)
			End
			AjustaQE(aItens,STR0011+SF1->F1_DOC+" "+SF1->F1_SERIE+STR0012+SF1->F1_FORNECE+" "+SF1->F1_LOJA) //"Nota: "###" Forn: "
		EndIf	 
      //******************************************		
		SD1->(dbSeek(xFilial()+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)	)
		While SD1->(!EOF()) .and.;
			xFilial('SD1')  == SD1->D1_FILIAL .and. ;
			SD1->D1_DOC     == SF1->F1_DOC    .and. ;
			SD1->D1_SERIE   == SF1->F1_SERIE  .and. ;
			SD1->D1_FORNECE == SF1->F1_FORNECE .and.;
			SD1->D1_LOJA    == SF1->F1_LOJA
			If ! Empty(SD1->D1_TES)
				SF4->(DbSeek(xFilial()+SD1->D1_TES))
				If SF4->F4_ESTOQUE <> 'S'
					SD1->(dbSkip()	)
					Loop
				EndIf
			EndIf	
			SB1->(dbSeek(xFilial()+SD1->D1_COD))
			nresto:= 0
			If CBProdUnit(SD1->D1_COD) //.and. ! CBQtdVar(SD1->D1_COD)
				// quantidade de embalagem fixa no B1_QE
				nQE   := CBQEmbI()
				nQtde := Int(SD1->D1_QUANT/nQE)
				nResto  :=SD1->D1_QUANT%nQE
				
			Else
				//granel ou //quantidade de embalagem variada conforme item de nota
				nQE   := SD1->D1_QUANT
				nQtde := 1
			EndIf
			If ! CBImpEti(SB1->B1_COD)
				SD1->(dbSkip()	)
				Loop
			EndIf 
         If SB1->B1_LOCALIZ=="S"
            cNumSeq := ""
         Else            
            cNumSeq := SD1->D1_NUMSEQ
         EndIf
			ExecBlock("IMG01",,,{nQE,,,nQtde,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_LOCAL,,cNumSeq,SD1->D1_LOTECTL,SD1->D1_NUMLOTE,SD1->D1_DTVALID,,,,,,,,0,SD1->D1_ITEM})
			If nResto > 0
				ExecBlock("IMG01",,,{nResto,,,1,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_LOCAL,,cNumSeq,SD1->D1_LOTECTL,SD1->D1_NUMLOTE,SD1->D1_DTVALID,,,,,,,,0,SD1->D1_ITEM})
			EndIf
			SD1->(dbSkip()	)
		End
		If ExistBlock('IMG00')
			ExecBlock("IMG00",,,{ProcName()})
		EndIf
	Else
	   If IsTelNet()                          
	      VTAlert("As etiquetas da Nota:"+SF1->F1_DOC+'-'+SF1->F1_SERIE+' '+;
	                                      SF1->F1_FORNECE+'-'+SF1->F1_LOJA+" com registro de movimento interno.","Atencao",.t.,5000,3)
	      If ! VtYesNo("Deseja reimprimi-las?","Atencao",.t.)
	         SF1->(DBSkip())
	         Loop
	      EndIf
	   Else
	      If ! MSGYESNO("As etiquetas da Nota:"+SF1->F1_DOC+'-'+SF1->F1_SERIE+' '+;
	                    SF1->F1_FORNECE+'-'+SF1->F1_LOJA+" com registro de movimento interno."+chr(13)+CHR(10)+;
	                    "Deseja reimprimi-las?")   
	         SF1->(DBSkip())
	         Loop
	      EndIf              
	   EndIf
	 
		CB0->(DbSetOrder(6))
		CB0->(DbSeek(xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		While CB0->(! Eof() .and. xFilial("CB0")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA ==;
			CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO)
			SB1->(dbSeek(xFilial()+CB0->CB0_CODPRO))
			ExecBlock("IMG01",,,{,,CB0->CB0_CODETI})
			CB0->(DbSetOrder(6))
			CB0->(DbSkip())
		Enddo
		If ExistBlock('IMG00')
			ExecBlock("IMG00",,,{"R"+ProcName()})
		EndIf
	EndIf
	SF1->(dbSkip())
End
MSCBCLOSEPRINTER()
RestArea(aArea)
RestArea(aAreaCB0)
RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaSB1)
RestArea(aAreaSB5)
Return

Function ACDI10PD(cCodPed,lOrigPed)
Local cIndexC7,cCondicao,nIndexSC7
Local nSerie,nQtde,nQE,nX,nSaldo
Local cPedAnt:='',cForn,cLoja
Local cPerg := If(IsTelNet(),'VTPERGUNTE','PERGUNTE')
Local cAreaSC7 := SC7->(GetArea())
Local cAreaSB1 := SB1->(GetArea())
Local cAreaSB5 := SB5->(GetArea())
Local cAreaCB5 := CB5->(GetArea())
Local nResto


CBChkTemplate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif
IF lOrigPed==nil .or. ! lOrigPed
	IF ! &(cPerg)("AII013",.T.)
		Return
	EndIF
	If IsTelNet()
		VtMsg(STR0001) //'Imprimindo'
	EndIf
EndIf

If cCodPed #NIL
	If ! CBYesNo(STR0004,STR0003) //'Aviso'###'Imprime etiqueta de identificacao do produto'###'Sim'###'Nao'
		Return
	EndIf
EndIf
If ! CB5SetImp(If(cCodPed ==NIL,MV_PAR03,CBRLocImp("MV_IACD02")),IsTelNet())
	CBAlert(STR0002) //'Codigo do tipo de impressao invalido'
	Return
EndIF

cIndexC7 := CriaTrab(nil,.f.)
nIndexSC7:= SC7->(IndexOrd())
DbSelectArea("SC7")
cCondicao :=""
cCondicao := cCondicao + "C7_FILIAL  == '"+ xFilial()+"' .And. "
cCondicao := cCondicao + "C7_NUM     >= '"+ If(cCodPed=NIL,mv_par01,cCodPed) +"' .And. "
cCondicao := cCondicao + "C7_NUM     <= '"+ If(cCodPed=NIL,mv_par02,cCodPed) +"'"
IndRegua("SC7",cIndexC7,"C7_NUM",,cCondicao,STR0007 ) //"Selecionando Pedido..."
DBGoTop()


While ! SC7->(Eof())
	cPedAnt := SC7->C7_NUM
	cForn   := SC7->C7_FORNECE
	cLoja   := SC7->C7_LOJA
	nResto := 0
	SB1->(DBSeek(xFilial()+SC7->C7_PRODUTO))
	If CBProdUnit(SC7->C7_PRODUTO) .and. ! CBQtdVar(SC7->C7_PRODUTO)
		nQE   := CBQEmbI()
		nQtde := Int((SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA)/nQE)
		nResto  :=SC7->C7_QUANT%nQE		
		
	Else                     //produtos com a necessidade de ser embalado
		nQtde := 1
		nQE   := SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA
	EndIf
	If ! CBImpEti(SB1->B1_COD)
		SC7->(DbSkip())
		Loop
	EndIf
	
	nSaldo   := SC7->C7_QUANT-SC7->C7_QUJE-SC7->C7_QTDACLA
	If Int(nSaldo) == 0 .or. Int(nQE) == 0
		SC7->(DbSkip())
		Loop
	EndIF
	ExecBlock("IMG01",,,{nQE,NIL,NIL,nQtde,NIL,NIL,cForn,cLoja,NIL,NIL,NIL,"","",NIL,NIL,NIL,NIL,NIL,NIL,NIL,SC7->C7_NUM+SC7->C7_ITEM})
	If nResto > 0
		ExecBlock("IMG01",,,{nResto,NIL,NIL,1,NIL,NIL,cForn,cLoja,NIL,NIL,NIL,"","",NIL,NIL,NIL,NIL,NIL,NIL,NIL,SC7->C7_NUM+SC7->C7_ITEM})
	EndIf
	
	SC7->(DbSkip())
	If cPedAnt <> SC7->C7_NUM .or. SC7->(Eof())
		If ExistBlock('IMG00')
			ExecBlock("IMG00",,,{ProcName(),cPedAnt,cForn,cLoja})
		EndIf
	EndIf
End
RestArea(cAreaCB5)
RestArea(cAreaSB5)
RestArea(cAreaSB1)
RestArea(cAreaSC7)

RetIndex('SC7')
SC7->(DbSetOrder(nIndexSC7))
SC7->(DbClearFilter())
Ferase(cIndexC7+OrdBagExt())
MSCBCLOSEPRINTER()
Return

Function ACDI10OP(lImpAuto)
Local nCopias   :=0
Local nQE	    :=0
Local nResto    :=0
Local cArea     := GetArea()
Local cAreaSD3  := SD3->(GetArea())
Local cAreaSB1  := SB1->(GetArea())
Local lAI10OPIMP:= ExistBlock('AI10OPIMP')
Local lOK		 := .T.
Local lAjustaQE := SuperGetMv("MV_CBAJUQE",.F.,.F.)
CBChkTemplate()
DEFAULT lImpAuto := .F.

If lAI10OPIMP
	lOk:=ExecbLock("AI10OPIMP",.F.,.F.)
	If ValType(lOk) # "L"
		lOk:=.T.
	EndIf
EndIf
If !lOk
	Return
Endif
SB1->(DbSetOrder(1))
SB1->(DbSeek(xFilial()+SD3->D3_COD))
If ExistBlock("IMG01")
	If  !lImpAuto
		If ! CBYesNo(STR0004,STR0003,.t.) //'Imprime etiqueta de identificacao do produto'###'Aviso'
			RestArea(cArea)
			Return
		EndIf
		If ! CB5SetImp(CBRLocImp("MV_IACD04"),IsTelNet())   // colocar aqui o codigo do local de impressao que indica onde sera impressa a etiqueta de imagem do produdo (tabela CB5)
			CBAlert(STR0008,STR0003) //'Local de impressao invalido'###'Aviso'
			RestArea(cArea)
			Return
		EndIf
	Else
		If ! CB5SetImp(CBRLocImp("MV_IACD04"))
			conout(STR0008)
			RestArea(cArea)
			Return
		EndIf
	EndIf
   If lAjustaQE
   	nQE     := CBQEmbI()
   	nResto  := SD3->D3_QUANT%nQE
   	nCopias := Int(SD3->D3_QUANT/nQE)
		If nResto > 0
		   nCopias++
		EndIf
		AjustaAux({SB1->B1_COD,str(SD3->D3_QUANT,10,2),str(nQE,10,2),str(nResto,10,2),str(nCopias,10)})
	EndIf
	nResto:= 0
	If CBProdUnit(SB1->B1_COD) .and. ! CBQtdVar(SB1->B1_COD)
		// quantidade de embalagem fixa no B1_QE
		nQE	  :=CBQEmbI()
		nCopias :=Int(SD3->D3_QUANT/nQE)
		nResto  :=SD3->D3_QUANT%nQE
	Else
		//granel ou //quantidade de embalagem variada conforme item de nota
		nCopias :=1
		nQE	  :=SD3->D3_QUANT
	EndIf
	If ! CBImpEti(SB1->B1_COD)
		RestArea(cArea)
		Return
	EndIf
	lRet  := ExecBlock("IMG01",.F.,.F.,{nQE,NIL,NIL,nCopias,NIL,NIL,NIL,NIL,SD3->D3_LOCAL,SD3->D3_OP,SD3->D3_NUMSEQ,SD3->D3_LOTECTL,SD3->D3_NUMLOTE,SD3->D3_DTVALID,NIL,NIL,NIL,SD3->D3_NUMSERI,"SD3",NIL,NIL,nResto})
	If ExistBlock('IMG00')
		ExecBlock("IMG00",,,{PROCNAME(),})
	EndIf
	MSCBCLOSEPRINTER()
EndIf
RestArea(cArea)
RestArea(cAreaSD3)
RestArea(cAreaSB1)


Return


Function ACDI10DE()          // UNIDADE DE DESPACHO SOMENTE SEM EAN 14
Local cIndexSB1,cCondicao
Local cCodPro

CBChkTemplate()
IF ! Pergunte("AII014",.T.)
	Return
EndIF
If IsTelNet()
	VtMsg(STR0001) //'Imprimindo'
EndIF

If ! CB5SetImp(If(cCodPro==NIL,MV_PAR05,CBRLocImp("MV_IACD02")),IsTelNet())
	CBAlert(STR0002)   //'Codigo do tipo de impressao invalido'
	Return .f.
EndIF
cIndexSB1 := CriaTrab(nil,.f.)
DbSelectArea("SB1")
cCondicao :=""
cCondicao := cCondicao + "B1_FILIAL  == '"+ xFilial()+"' .And. "
cCondicao := cCondicao + "B1_COD     >= '"+If(cCodPro==NIL,mv_par01,cCodPro) +"' .And. "
cCondicao := cCondicao + "B1_COD     <= '"+If(cCodPro==NIL,mv_par02,cCodPro) +"'"
IndRegua("SB1",cIndexSB1,"B1_COD",,cCondicao,,.f. )
DBGoTop()
While ! SB1->(Eof())
	cDespacho:= MV_PAR04
	nCopias  := MV_PAR03
	cCodBarras:= Alltrim(SB1->B1_CODBAR)
	If Len(cCodBarras) == 13 .or. Len(cCodBarras) == 12
		cCodBarras := cDespacho+Left(cCodBarras,12)
	ElseIf Len(cCodBarras) == 08
		cCodBarras := cDespacho+"00000"+Left(cCodBarras,7)
	Else
		Sb1->(DbSkip())
		Loop
	EndIf
	cCodBarras := cCodBarras+CBDigVer(cCodBarras)
	ExecBlock("IMG01DE",,,{nCopias,cCodBarras})
	Sb1->(DbSkip())
End
RetIndex("SB1")
Ferase(cIndexSB1+OrdBagExt())
If ExistBlock('IMG00')
	ExecBlock("IMG00",,,{PROCNAME(),})
EndIf
MSCBCLOSEPRINTER()
Return .t.



Function ACDI10CX(nID,cImp)
Local cIndexSB1,cCondicao
Local nQtde,nQE
Local cCodPro,aRet
Local cReimp:=""

CBChkTemplate()
If nID#NIL
	aRet:= CBRetEti(nID,'01',NIL,.T.)
	If Len(aRet) == 0
		return .f.
	EndIf
	cCodPro := aRet[1]
	cReimp:='R'
Else
	IF ! Pergunte("AII015",.T.)
		Return
	EndIF
	If IsTelNet()
		VtMsg(STR0001) //'Imprimindo'
	EndIF
EndIf

If ! CB5SetImp(If(cCodPro==NIL,MV_PAR06,cImp),IsTelNet())
	CBAlert(STR0002)   //'Codigo do tipo de impressao invalido'
	Return .f.
EndIF
cIndexSB1 := CriaTrab(nil,.f.)
DbSelectArea("SB1")
cCondicao :=""
cCondicao := cCondicao + "B1_FILIAL  == '"+ xFilial()+"' .And. "
cCondicao := cCondicao + "B1_COD     >= '"+If(cCodPro==NIL,mv_par01,cCodPro) +"' .And. "
cCondicao := cCondicao + "B1_COD     <= '"+If(cCodPro==NIL,mv_par02,cCodPro) +"'"
IndRegua("SB1",cIndexSB1,"B1_COD",,cCondicao,,.f. )
DBGoTop()
While ! SB1->(Eof())
	If ! CBProdUnit(SB1->B1_COD)
		nQtde := IF(cCodPro==NIL,MV_PAR05,1)
		nQE   := 0
	Else
		SB1->(DbSkip())
		Loop
	EndIf
	ExecBlock("IMG01CX",,,{nQE,,nId,nQtde,MV_PAR03,MV_PAR04})
	SB1->(DbSkip())
End
RetIndex("SB1")
Ferase(cIndexSB1+OrdBagExt())
If ExistBlock('IMG00')
	ExecBlock("IMG00",,,{cReimp+PROCNAME(),})
EndIf
MSCBCLOSEPRINTER()
Return .t.


Static Function AjustaQE(aTabelas,cTitulo)                        
Local oDlg                                       
Local oTabelas                                                                                                         
Local aTela                
Local nPos

If IsTelNet()
   nPos:= 1
   aTela :=VtSave() 
   VTClear
   While .t. 
		@ 0,0 VtSay Left(cTitulo,16)
		@ 1,0 VtSay Subs(cTitulo,18)
		nPos := VTaBrowse(2,0,7,19,{"Produto", "Qtde do Item","Qtde Emb.","Resto","Qtde Volumes"},aTabelas,{15,15,15,10,10},,nPos) 
      If VtLastkey() == 13
         AjustaAux(aTabelas[nPos])
      Else      
         If VtYesNo("Confirma a Saida","Atencao",.t.)
            Exit
         EndIf                    
         nPos:= 1
      EndIf
   End             
   VtRestore(,,,,aTela)

Else

	DEFINE MSDIALOG oDlg TITLE "Quantidade por Embagem "+cTitulo FROM  6.5,0 To 26.5,80 OF oMainWnd
	@ 012,001 LISTBOX oTabelas	FIELDS HEADER "Produto", "Qtde do Item","Qtde Emb.","Resto","Qtde Volumes"  SIZE 316, 140 PIXEL OF oDLG  ;
	ON DBLCLICK(AjustaAux(aTabelas[oTabelas:nAt]),oTabelas:Refresh() ,.t. )      
	oTabelas:SetArray(aTabelas)  
	oTabelas:bLine 	:= {|| {aTabelas[oTabelas:nAt,1],aTabelas[oTabelas:nAt,2],aTabelas[oTabelas:nAt,3],aTabelas[oTabelas:nAt,4],aTabelas[oTabelas:nAt,5]} }
	ACTIVATE DIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg, {|| oDlg:End()},{|| oDlg:End()}),oTabelas:Refresh(),.t. )
EndIf	
Return     

Static Function AjustaAux(aLinha)
Local aTela
Local oDlgPar
Local oSBr
Local cqtde 
Local oQtde 

Local nQtde  

Local nVolume
Local nResto        
Local aSB1:=SB1->(GetArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

If ! xFilial("SB1")+aLinha[1] == SB1->(B1_FILIAL+B1_COD)
	SB1->(dbsetOrder(1))
	SB1->(dbSeek(xFilial('SB1')+aLinha[1]))
EndIf	
If IsTelNet()
	aTela:= VtSave()                       
   nQtde := val(aLinha[3])
	While .t.
		VtClear()
		@ 0,0 VtSay "Informe a Qtde por"    
		@ 1,0 VtSay "Caixa do produto:"
		@ 2,0 VtSay SB1->B1_COD	
		@ 3,0 VtSay Left(SB1->B1_DESC,20)
		@ 5,0 VtGet nQtde pict "99999" 
		VtRead()
		If VtLastkey() == 27
		   Loop
		EndIf   
		Exit
	Enddo	
	VTRestore(,,,,aTela)
   aLinha[3] := Str(nQtde,10,2)
Else              
	oDlgPar = MsDialog():New( 26, 43, 273, 482, "Quantidade Por Caixa ",,, .F.,,,,,, .T.,, , .F. ) 
	oSbr := TScrollBox():New(oDlgPar, 6, 7, 94, 206, .T.,.F.,.T. )
	oDlgPar:SetWallPaper("FUNDOBARRA")
   cqtde := Padr(str(val(aLinha[3]),5),5)

	TSay():New( 06, 10, {|| "Produto: "+SB1->B1_COD},oSbr,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. ) 
	TSay():New( 21, 10, {|| "Descricao: "+SB1->B1_DESC },oSbr,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. ) 
	TSay():New( 36, 10, {|| "Quantidade Caixa"},oSbr,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. ) 
	oQtde := TGet():New( 35, 70, { | u | If( PCount() == 0, cqtde, cqtde := u ) },oSbr, 50, 09, "99999",,,,, .F.,, .T.,, .F.,, .F., .F.,, .F., .F. ,,"cqtde",,,, ) 
	SButton():New( 105, 180,1, {|| oDlgPar:End()}, oDlgPar, .T.,,)
	oDlgPar:Activate( oDlgPar:bLClicked, oDlgPar:bMoved, oDlgPar:bPainted, .T.,,,, oDlgPar:bRClicked, )
   aLinha[3] := Str(Val(cqtde),10,2)
EndIf
nVolume := Int(val(aLinha[2])/val(aLinha[3]))
nResto  :=val(aLinha[2])%val(aLinha[3])                                               
If nResto >0
   nVolume++
EndIf
aLinha[4] := Str(nResto,10,2)
aLinha[5] := Str(nVolume,10)

CBGrvQEmbI(val(aLinha[3]))

RestArea(aSB1)
Return
