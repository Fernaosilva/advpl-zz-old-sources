#INCLUDE "smimprnf.ch"
#Include "Protheus.ch"
#include "sm_relat.ch"   //nao retirar

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMIMPRNF ³ Autor ³ Paulo Carnelossi      ³ Data ³10/05/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Notas Fiscais                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMIMPRNF(cAlias, nReg ,cLayOut)
Local lAuto    := (nReg != Nil)  // nao retirar esta linha pois server para 
                                  // imprimir NF a partir do mBrowse Doc.Saida
Local lContinua := .T.                                  
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaSE2	:= SE2->(GetArea())
Local aAreaSE6	:= SE6->(GetArea())
Local aAreaSC5	:= SC5->(GetArea())
Local aAreaSC6	:= SC6->(GetArea())
Local aAreaSC9	:= SC9->(GetArea())

Local aPerg := {;
		{"IMPR_NF","01","Documento de       ?","¨De Factura        ?","From Document      ?","mv_ch1","C",Len(SF1->F1_DOC),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
		{"IMPR_NF","02","Ate o Documento    ?","¨A  Factura        ?","To Document        ?","mv_ch2","C",Len(SF1->F1_DOC),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SF1->F1_DOC)),"","","","","","","","","","","","","","","","","","","","",""},;
		{"IMPR_NF","03","Serie              ?","¨Serie             ?","Series             ?","mv_ch3","C",Len(SF1->F1_SERIE),0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
		{"IMPR_NF","04","Tipo de NF         ?","Tipo               ?","Invoice Type       ?","mv_ch4","N",1,0,1,"C","","mv_par04","Entrada","Entrada","Inflow","","","Saida","Salida","Outflow","","","","","","","","","","","","","","","","",""},;
		{"IMPR_NF","05","Modelo NF          ?","Modelo NF          ?","Modelo NF          ?","mv_ch5","C",Len(SAD->AD_COD),0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SAD"},;
		{"IMPR_NF","06","Ordem de Impr. Dupl.","Ordem de Impr. Dupl.","Ordem de Impr. Dupl.","mv_ch6","N",1,0,1,"C","","mv_par06","Numero/Data/Valor","Numero/Data/Valor","Numero/Data/Valor","","","Numero/Valor/Data","Numero/Valor/Data","Numero/Valor/Data","","","","","","","","","","","","","","","","",""}}
		
DEFAULT cLayOut := ""

CreateSX1(aPerg)

Pergunte("IMPR_NF",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao retirar este bloco pois serve para Imprimir NF Saida a partir do Mbrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAuto
	
	If empty(cLayOut)
		Alert( STR0004 )
		lContinua := .F.
	Else
		mv_par01 := SF2->F2_DOC
		mv_par02 := SF2->F2_DOC
		mv_par03 := SF2->F2_SERIE
		mv_par04 := 2 //Saida
		mv_par05 := cLayOut //acertar o programa chamador
		lContinua := .T.
	EndIf
	
EndIf                 

If lContinua 
	// nao retirar instrucao  If(lAuto, Nil, "IMPRNF")- objetiva imprimir NF no mBrowse
	SetPrint("SMIMPRNF",STR0001,If(lAuto, Nil, "IMP_NF"),132,.F.,.T.,,.T.) //"Impressao da Nota Fiscal"
	
	SetDefault()
	
	RptStatus({|lEnd| NFIMPRESS(@lEnd)},STR0001) //"Impressao da Nota Fiscal"
	
	EndPrint()
	
Endif	

RestArea(aAreaSC9)
RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSA1)
RestArea(aAreaSB1)
RestArea(aAreaSE1)
RestArea(aAreaSE2)
RestArea(aAreaSE6)
RestArea(aAreaSC5)
RestArea(aAreaSC6)
RestArea(aArea)

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFIMPRESS ³ Autor ³ Paulo Carnelossi     ³ Data ³10/05/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das Notas Fiscais                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  NFIMPRESS(lEnd)
Local oSetPrint	:= GetObjPrinter()
Local lContinua := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

If mv_par04 == 2  // nota fiscal de Saida
	dbSelectArea("SF2")
	dbSetOrder(1)
	dbSeek(xFilial("SF2")+mv_par01,.T.)

	While SF2->(!Eof() .And. lContinua .And. F2_DOC <= mv_par02 .And. SF2->F2_FILIAL == xFilial("SF2"))

		IncRegua()
		If SF2->F2_SERIE != mv_par03
			dbSkip()
			Loop
		EndIf
	
		If cPaisLoc != "BRA"
	   	If SF2->F2_TIPO != "1" //Imprimir somente NFs normais
	      	dbSkip()
		  		Loop	
	   	EndIf	  
		EndIf
		
		If lEnd
			@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif

		Impr_NotaFiscal("SF2", SF2->F2_DOC+SF2->F2_SERIE, mv_par05)
		
		dbSkip()

	End

Else

	dbSelectArea("SF1")
	dbSetOrder(1)
	dbSeek(xFilial("SF1")+mv_par01,.T.)

	While SF1->(!Eof() .And. lContinua .And. F1_DOC <= mv_par02 .And. SF1->F1_FILIAL == xFilial("SF1") )

		IncRegua()
		If SF1->F1_SERIE != mv_par03
			dbSkip()
			Loop
		EndIf
	
		If cPaisLoc != "BRA"
	   	If SF1->F1_TIPO != "1" //Imprimir somente NFs normais
	      	dbSkip()
		  		Loop	
	   	EndIf	  
		EndIf
		
		If lEnd
			@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif

		Impr_NotaFiscal("SF1", SF1->F1_DOC+SF1->F1_SERIE, mv_par05)
		
		dbSkip()
		
	End
	
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Impr_NotaFiscalºAutor ³Paulo Carnelossi º Data ³ 10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao de Nota Fiscal Entrada ou Saida                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Impr_NotaFiscal(cAlias, cChave, cCodLayout)
            
Local aPrint := {{},{},{}}
Local nLinPag, nLinDet, nMaxPag
Local aDupl     
Local aCFOP

Local cAliasDet := If(cAlias=="SF2", "SD2","SD1")

Local bChave := If(cAlias=="SF2",;
									{||SF2->F2_DOC+SF2->F2_SERIE},;
									 {||SF1->F1_DOC+SF1->F1_SERIE})
									 
Local bCondic := If(cAlias=="SF2",;
					{||SD2->(!Eof() .And. D2_DOC+D2_SERIE == SF2->F2_DOC+SF2->F2_SERIE)},;
					{||SD1->(!Eof() .And. D1_DOC+D1_SERIE == SF1->F1_DOC+SF1->F1_SERIE)} )

Local bAvancReg := If(cAlias=="SF2",;
									{||SD2->(dbSkip())},;
									{||SD1->(dbSkip())})

Local bPos_SF4 :=  {||	dbSelectArea(cAliasDet),;
								dbSeek(xFilial(cAliasDet)+Eval(bChave)),;
								SF4->(dbSeek(xFilial(cAliasDet)+If(cAlias=="SF2",SD2->D2_TES, SD1->D1_TES))),;
								dbSelectArea(cAlias) }

Local bProcCab		:= {||aDupl := LerDupl(), If(Empty(aDupl),.T.,CargaDup(aPrint, aDupl, aLayout))} //por Daniel Matos 12/09/08 - Alteração para imprimir os campos de duplicatas separadamente!
Local bProcDet		:= {||LerNCM(SD2->D2_CODPROD, aNCM)}
Local bProcRoda	:= {||If(!Empty(aNcm),CargaNCM(aPrint, aNCM, aLayout),.T.)}

Private aNCM := {}
Private cCFOPNF := ""  // Codigo da CFOP
Private cCFOPNFd := "" // Descricao da CFOP
Private bCFOPItm := {||Alltrim(&((cAliasDet)+"->"+(SubStr(cAliasDet,2,2)+"_CFOP")))}
Private aValTotProd := {} //Valor Total de produtos
Private aValTotServ := {} //Valor Total de serviços
Private cCLFISCAL := ""  // Codigo da Classificação Fiscal do Produto

If SAD->(dbSeek(xFilial("SAD")+cCodLayout))
	nLinPag := SAD->AD_NROLIN
	nMaxPag := SAD->AD_LINPAG
	nLinDet := SAD->AD_LINDET

	aLayout	:=	Car_Layout(cCodLayout)

	ImprCabItem(aPrint, cChave, cAlias, cAliasDet, bChave, bCondic, bAvancReg, aLayout, bPos_SF4, bProcCab, bProcDet, bProcRoda, nLinDet, nMaxPag)
   
	//Imprime_Rel(aPrint, nLinPag)
	Imp_Rel_Pag(aPrint, nLinPag)
Else
	MsgStop(STR0003)	 //"Layout de impressao nao localizado."
EndIf	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LerNCM    ºAutor  ³Paulo Carnelossi    º Data ³  10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ler ou criar codigo NCM que vai ser impresso no rodape da NFº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LerNCM(cCodProd, aNCM)   //DEIXAR SEMPRE FUNCTION POIS SERA UTILIZADO 
Local cCodNCM := ""               //NO PROC LAYOUT COM MACRO (&)   
Local aRefNCM	:= {"A","B","C","D","E","F","G","H","I","J","L","M","N","O","P","Q","R","S","T","U","V","X","W","Z"}
If SB1->(dbSeek(xFilial("SB1")+cCodProd))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o codigo da NCM para impressao              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SB1->B1_NCM)
			If (nz := aScan(aNCM,{|x|x[2]==SB1->B1_NCM})) > 0
				cCodNCM := aNCM[nz][1]
			Else
				cCodNCM := aRefNCM[Len(aNCM)+1]
				aAdd(aNCM,{cCodNCM,SB1->B1_NCM})
			EndIf
		Else
			cCodNCM	:= ""
		EndIf
EndIf

Return(cCodNCM)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CargaNCM  ºAutor  ³Paulo Carnelossi    º Data ³  10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega para o array aPrint o conteudo de ANCM              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CargaNCM(aPrint, aNCM, aLayout)
Local nCont, nPos
Local nLin, nCol, nMaxElem
Local nColsNCM := GetMV("MV_NCOLNCM")

nPos := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "_NCM_"})

If nPos > 0
		nLin := aLayout[nPos][LAYOUT_LINHA_INICIAL]+1
		nCol := aLayout[nPos][LAYOUT_COLUNA_INICIAL]
      nMaxElem := aLayout[nPos][LAYOUT_LINHA_FINAL]-aLayout[nPos][LAYOUT_LINHA_INICIAL]
      nMaxElem := (nMaxElem*nColsNCM) //pois na mesma linha imprime 2 elementos

		For nCont := 1 to Min(Len(aNCM),nMaxElem)
		
		   If nColsNCM == 1 
			   nColAux := nCol
		   Else
			   nColAux := If(Mod(nCont,nColsNCM) != 0, nCol, nCol+15)
		   EndIf
		   
		   aAdd( aPrint[Val(aLayout[nPos][LAYOUT_TIPO])],;
		   			 						{nLin, nColAux, aNCM[nCont][1] +;
							   			  "-" + Transform(aNCM[nCont][2],"@R 9999.99.99")} )
		   nLin := nLin + If(Mod(nCont,nColsNCM) != 0, 0, 1)
		Next
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LerDupl   ºAutor  ³Paulo Carnelossi    º Data ³  10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Leitura das Duplicatas a ser impresso no layout de NF       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LerDupl()
Local aDupl := {}, cAlias := ALIAS()

If mv_par04 == 2 // Se NF de Saida
	dbSelectArea("SE1")
	dbSetOrder(2)
	dbSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC)
	
	While ( !Eof() .And. SF2->F2_PESSOA == SE1->E1_PESSOA .And.;
									SF2->F2_DOC == SE1->E1_NUM .And. ;
									SF2->F2_FILIAL == xFilial("SE1") )
									
		If SE1->E1_TIPO == '2' .And. SE1->E1_SERIE == SF2->F2_SERIE
			aAdd(aDupl, { SE1->E1_NUM + "/" + SE1->E1_PARCELA, ;
								SE1->E1_VENCREA,;
								SE1->E1_VALOR} )
		EndIf
		
		dbSelectArea("SE1")
		dbSkip()
	End
Else //Se NF de Entrada
	dbSelectArea("SE2")
	dbSetOrder(2)
	dbSeek(xFilial("SE2")+SF1->F1_PESSOA+SF1->F1_DOC)
	
	While ( !Eof() .And. SF1->F1_PESSOA == SE2->E2_PESSOA .And.;
									SF1->F1_DOC == SE2->E2_NUM .And. ;
									SF1->F1_FILIAL == xFilial("SE2") )
									
		If SE2->E2_TIPO == '1' .And. SE2->E2_SERIE == SF1->F1_SERIE
			aAdd(aDupl, { SE2->E2_NUM + "/" + SE2->E2_PARCELA, ;
								SE2->E2_VENCREA,;
								SE2->E2_VALOR} )
		EndIf
		
		dbSelectArea("SE2")
		dbSkip()
	End
EndIf
dbSelectArea("SE1")
dbSetOrder(1)

dbSelectArea(cAlias)

Return(aDupl)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CargaSE1  ºAutor  ³Paulo Carnelossi    º Data ³  10/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega o array aDupl contendo as duplicatas no array aPrintº±±
±±º          ³de acordo com Layout escolhido (aLayout)                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CargaSE1(aPrint, aDupl, aLayout)
Local nCont, nPos
Local nLin, nCol, nMaxElem
Local nColAux, nColMax, nQtdLin, nQualCol

nPos := ASCAN(aLayout, {|aVal| Alltrim(aVal[LAYOUT_CAMPO]) == "FATURAS"})

If nPos > 0
		nLin := aLayout[nPos][LAYOUT_LINHA_INICIAL]+1
		nCol := aLayout[nPos][LAYOUT_COLUNA_INICIAL]
      nMaxElem := aLayout[nPos][LAYOUT_LINHA_FINAL]-aLayout[nPos][LAYOUT_LINHA_INICIAL]
      
      nColMax := aLayout[nPos][LAYOUT_COLUNA_FINAL]
      nColMax := Max(nColMax,40)  // 40 = tamanho da string a ser impresso
      
      nQtdLin := INT(nColMax/40)  // 40 = tamanho da string a ser impresso
      nQtdLin := Max(nQtdLin, 1)
      
      nMaxElem := Min(nMaxElem * nQtdLin, Len(aDupl))
      nQualCol  := 1
      
		For nCont := 1 to nMaxElem
		
		   nColAux := nCol+((nQualCol*40)-40)  // 40 = tamanho da string a ser impresso
		   nQualCol++
		   
		   If nColAux + 40 >= nColMax  // 40 = tamanho da string a ser impresso
				nQualCol := 1    // torna voltar para 1a.coluna
				nColAux := nCol+((nQualCol*40)-40)  // 40 = tamanho da string a ser impresso
				nQualCol++
		   	nLin++
		   EndIf	
		   
		   If Mv_Par06 == 1
			   aAdd( aPrint[Val(aLayout[nPos][LAYOUT_TIPO])],;
			   								{ nLin, nColAux,;
			   			 					  Padr(aDupl[nCont][1] +;
								   				Space(5)+DTOC(aDupl[nCont][2]) +;
								   				Space(5)+;// 40 = tamanho da string a ser impresso
								   				Transform(aDupl[nCont][3],"@E 9,999,999.99")+Space(5),40)} )
			Else
			   aAdd( aPrint[Val(aLayout[nPos][LAYOUT_TIPO])],;
			   								{ nLin, nColAux,;
			   			 					  Padr(aDupl[nCont][1] +;
								   				Space(5)+Transform(aDupl[nCont][3],"@E 9,999,999.99") +;
								   				Space(5)+;// 40 = tamanho da string a ser impresso
								   				DTOC(aDupl[nCont][2])+Space(5),40)} )
			EndIf				   			  		
							   			  		
		Next
EndIf

Return