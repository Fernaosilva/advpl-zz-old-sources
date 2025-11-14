/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³IMG01     ³AUTOR: ³Sandro                 ³DATA: ³ 11/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada referente a imagem de identificacao do    ³±±
±±³          ³ Produto. Padrao Microsiga. Programacao ZEBRA.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padrao para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ ACD - Crown Tampas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³10062008³Ajuste no Cabecalho                           ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function Img01 //dispositivo de identificacao de produto

Local cCodigo
Local nQtde,cCodSep,cCodID,nCopias:= 1
Local cNFEnt,cSeriee,cFornec,cLojafo,cArmazem,cOp,cNumSeq,cLote,cSLote,dValid
Local sConteudo,cTipoBar

If len(paramixb) >= 1
	nqtde := paramixb[1]
EndIf
If len(paramixb) >= 2
	cCodSep := paramixb[2]
EndIf
If len(paramixb) >= 3
	cCodID := paramixb[3]
EndIf
If len(paramixb) >= 4
	nCopias := paramixb[4]
EndIf
If len(paramixb) >= 5
	cNFEnt  := paramixb[5]
EndIf
If len(paramixb) >= 6
	cSeriee  := paramixb[6]
EndIf
If len(paramixb) >= 7
	cFornec  := paramixb[7]
EndIf
If len(paramixb) >= 8
	cLojafo  := paramixb[8]
EndIf
If len(paramixb) >= 9
	cArmazem  := paramixb[9]
EndIf
If len(paramixb) >= 10
	cOP      := paramixb[10]
EndIf
If len(paramixb) >= 11
	cNumSeq  := paramixb[11]
EndIf
If len(paramixb) >= 12
	cLote  := paramixb[12]
EndIf
If len(paramixb) >= 13
	cSLote  := paramixb[13]
EndIf
If len(paramixb) >= 14
	dValid  := paramixb[14]
EndIf

nQtde   := If(nQtde==NIL,SB1->B1_QE,nQtde)
cCodSep := If(cCodSep==NIL,'',cCodSep)

For nX := 1 to nCopias
	If cCodID#NIL
		CBRetEti(cCodID)
		nqtde 	:= CB0->CB0_QTDE
		cCodSep	:= CB0->CB0_USUARIO
		cNFEnt 	:= CB0->CB0_NFENT
		cSeriee  := CB0->CB0_SERIEE
		cFornec  := CB0->CB0_FORNEC
		cLojafo  := CB0->CB0_LOJAFO
		cArmazem := CB0->CB0_LOCAL
		cOP      := CB0->CB0_OP
		cNumSeq  := CB0->CB0_NUMSEQ
		cLote    := CB0->CB0_LOTE
		cSLote   := CB0->CB0_SLOTE
	EndIf
	cCodigo := If(cCodID ==NIL,CBGrvEti('01',{SB1->B1_COD,nQtde,cCodSep,cNFEnt,cSeriee,cFornec,cLojafo,NIL,NIL,cArmazem,cOp,cNumSeq,,,,cLote,cSLote,dValid}),cCodID)
	cTipoBar := 'C'
	MSCBBEGIN(1,6)
	//MSCBBOX(02,02,80,25)                                             
	// neste ponto o produto esta posicionado conforme o programa que acionou este ponto de entrada ACDI010
	MSCBSAY(05,04,'CODIGO: '+AllTrim(SB1->B1_COD)+' ALMOX.:'+cArmazem+' QT./EMB.:'+Alltrim(Str(nQtde)),"N","0","018,030")
	MSCBSAY(05,06,SUBSTR(SB1->B1_DESC,1,41),"N","0","018,030") 
	MSCBSAY(05,08,SUBSTR(SB1->B1_DESC,42,41),"N","0","018,030")
	//MSCBSAY(05,08,"LOCALIZACAO:"+SB1->B1_PRATEL,"N","0","018,030") 
	MSCBSAY(05,12,SB1->B1_PRATEL,"N","0","018,030")
	//MSCBSAYBAR(27,11,cCodigo,"N",'C',8,.F.,.T.,.F.,,2,1,.F.,.F.,"1",.T.) 
	//MSCBSAYBAR(35,11,cCodigo,"N",'C',8,.F.,.T.,.F.,,2,1,.F.,.F.,"1",.T.)
	MSCBSAYBAR(35,10,cCodigo,"N",'C',9,.F.,.T.,.F.,,2,2,.F.,.F.,"1",.T.)
	MSCBInfoEti("Produto","22X80")
	sConteudo:=MSCBEND()
Next

Return sConteudo