#Include "Conr031.Ch"
#Include "PROTHEUS.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Conr031  ³ Autor ³ Jose Aurelio          ³ Data ³ 14/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao dos lancamentos digitados por Numero Correlativo   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Conr031( )	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ConR031()

Local WnRel
LOCAL cString:="SI2"
LOCAL cDesc1 := OemToAnsi(STR0001)  //"Este programa imprime a rela‡„o dos lan‡amentos cont beis"
LOCAL cDesc2 := OemToAnsi(STR0002)  //"entre o per¡odo solicitado pelo usu rio."
LOCAL cDesc3 := ""
Local lUsaCC, lUsaItem

PRIVATE aReturn := { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   :="COR031"
PRIVATE cCr31Tit := OemToAnsi(STR0005)  //"Relacao dos Lancamentos Contabeis " //titulo
PRIVATE cCr31Cb1 := "" //cabec1
PRIVATE cCr31Cb2 := "" //cabec2
PRIVATE cCr31Nom:="CONR031" //nomeprog
Private cCr31Tam := "M" //tamanho
PRIVATE cCancel:=OemToAnsi(STR0007)  //"***** CANCELADO PELO OPERADOR *****"
PRIVATE cDebitDia:=OemToAnsi(STR0008)  //"Total Debito no dia     : "
PRIVATE cCrediDia:=OemToAnsi(STR0009)  //"Total Credito no dia    : "
PRIVATE cTotDebit:=OemToAnsi(STR0010)  //"Total Debito  no periodo: "
PRIVATE cTotCredi:=OemToAnsi(STR0011)  //"Total Credito no periodo: "
PRIVATE cRoda:=OemToAnsi(STR0012) 		//"Lctos"
PRIVATE cEm:=OemToAnsi(STR0013)  		//"em "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("COR031",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01      // De Correlativo							  ³
//³ mv_par02      // Ate Correlativo						  ³
//³ mv_par03      // De Data      								 ³
//³ mv_par04      // Ate Data       							 ³
//³ mv_par05      // Moeda          							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->( dbSetOrder(2) )

cString := "SI2"
SX3->( dbseek("I2_CCD") )
lUsaCC := X3USO(SX3->X3_USADO)

SX3->( dbseek("I2_ITEMD") )
lUsaItem := X3USO(SX3->X3_USADO)

SX3->( dbSetOrder(1) )

if lUsaItem .and. lUsaCC 
	cCr31Tam := "G"
endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="CONR031"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@cCr31Tit,cDesc1,cDesc2,cDesc3,.F.,"",,cCr31Tam,"")
If nLastKey = 27
	DbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey = 27
	DbClearFilter()
	Return
EndIf

RptStatus({|lEnd| Cr031Imp(@lEnd,wnRel,cString,lUsaItem,lUsaCC)},cCr31Tit)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cr031Imp ³ Autor ³ Jose Aurelio          ³ Data ³ 14/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao da Relacao dos lancamentos digitados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Conr031(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³          ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³          ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cr031Imp(lEnd,WnRel,cString,lUsaItem,lUsaCC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL CbTxt     := " "
LOCAL CbCont	:= " "
LOCAL nQuebra   := 0
LOCAL nTotDiaD  := 0,nTotDiaC:=0,nTotGerD:=0,nTotGerC:=0,nValor
Local nDecimais := 0
Local cSI2EmpFil:= ""
Local dSI2Data  := Ctod("")
Local cSI2Num   := ""
Local nSI2Reg   := 0
Local lComplHist:= .T.
Local cDigVer	 := GetMv("MV_DIGVER")
Local cRestoHist:= ""

Private cMesAtu17 := " "
Private cCorrelAtu := " "
//Variaveis que vao ser utilizadas na geracao do arquivo temporario
Private cArqTrab := " "
Private cIndArqTmp := " "

If lUsaItem .and. lUsaCC //Imprime item e Centro de custo
	cCr31Cb1 := OemToAnsi(STR0016)+RetTitle("I2_ITEMD",9)+" "+RetTitle("I2_ITEMC",9)+" "+RetTitle("I2_CCD",9)+ " " +RetTitle("I2_CCC",9)+OemToAnsi(STR0017)  
	cCr31Tam := "G"
elseif lUsaItem .and. !lUsaCC  //Imprime Item
	cCr31Cb1 := OemToAnsi(STR0016)+RetTitle("I2_ITEMD",9)+" "+RetTitle("I2_ITEMC",9)+OemToAnsi(STR0017)
elseif !lUsaItem .and. lUsaCC // Imprime Centro de Custo
	cCr31Cb1 := OemtoAnsi(STR0016)+RetTitle("I2_CCD",9)+ " " +RetTitle("I2_CCC",9)+OemToAnsi(STR0017)
elseif !lUsaItem .and. !lUsaCC // nao Imprime item nem Centro de Custo
	cCr31Cb1 := OemToAnsi(STR0006)
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao para criacao do arquivo temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cr031Temp()

cSuf:=Str(mv_par05,1)
cCr31Tit+=" "+cEm+GetMV("MV_MOEDA"+cSuf)
nDecimais:=IIf(cSuf=="1",2,GetMV("MV_CENT"+cSuf))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza lancamento a ser impresso                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI2")
dbSetOrder( 7 )
dbSeek( xFilial("SI2")+mv_par01,.T. )
SetRegua(Reccount())
cCorrelAtu := I2_SEGOFIC
While !Eof() .and. I2_FILIAL == xFilial("SI2") .and. I2_SEGOFIC <= mv_par02 
	
	If I2_DATA < mv_par03 .Or. I2_DATA > mv_par04
		dbSkip()
		cCorrelAtu := I2_SEGOFIC
		Loop
	Endif				
	
	If lEnd
		@PROW()+1,0 PSAY cCancel
		Exit
	EndIF
	 
	IncRegua()

	IF li >= 58
		cabec(cCr31Tit,cCr31Cb1,cCr31Cb2,cCr31Nom,cCr31Tam,;
		Iif(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
		li++
	EndIF
	
	IF nQuebra == 0
		nQuebra := 1
		dData   := I2_DATA
		@li,  0 PSAY I2_DATA
	EndIF	
	    
	If I2_LINHA == "01"
	    If nTotDiaD <> 0 .or. nTotDiaC <> 0 //Se as variaveis estiverem zeradas, e porque esta no comeco
	        //Imprimir movimentos que estao no TRB
 	        Cr031Tit()
	        cCorrelAtu := I2_SEGOFIC
	    Endif
	    If dData == I2_DATA	 //Coloquei esse teste porque imprimia duas vezes o numero
	    					 //quando trocava de data
 			li+=2
 			@ li,00 PSAY OemToAnsi(STR0024) + I2_SEGOFIC //Correlativo
			li+=2	
		Endif	
	Endif	
	
	IF I2_DATA != dData
		li+=2
		@li, 0 PSAY cDebitDia  + Transf(nTotDiaD,"@E 99999,999,999.99")
		@li,45 PSAY cCrediDia  + Transf(nTotDiaC,"@E 99999,999,999.99")
		nTotGerD+=nTotDiaD
		nTotGerC+=nTotDiaC
		Store 0 To nTotDiaD,nTotDiaC
		nQuebra := 0
		li+=3		
		Loop
	EndIF                            
	
    //Conversao dos valores
	If mv_par05 == 1
		IF I2_DC != "-"
			nValor:=I2_VALOR
		EndIF
	Else				
		If I2_VLMOED&cSuf <> 0
			IF I2_DC != "-"
				nValor:= I2_VLMOED&cSuf
			EndIF
		Else
			IF I2_DC != "-"
				nValor:= xMoeda(I2_VALOR,1,mv_par05,I2_DATA,MsDecimais(mv_par05))
			EndIF			
		Endif	
	Endif	
	
	@li, 11 PSAY Substr(I2_NUM,1,4)+"-"+Substr(I2_NUM,5,6)+"-"+I2_LINHA

	@li, 26 PSAY SI2->I2_DC
	@li, 28 PSAY cr031Cta(SI2->I2_DEBITO,cDigVer)   // AllTrim(I2_DEBITO) + I2_DCD
	@li, 50 PSAY cr031Cta(SI2->I2_CREDITO,cDigVer)  // AllTrim(I2_CREDITO) + I2_DCC

	if lUsaItem .and. lUsaCC
		@li,070 PSAY SI2->I2_ITEMD
		@li,080 PSAY SI2->I2_ITEMC
		@li,090 PSAY SI2->I2_CCD
		@li,100 PSAY SI2->I2_CCC
		@li,110 PSAY nValor	Picture tm(nValor,14,nDecimais) //"@E 999,999,999.99"
		@li,125 PSAY SI2->I2_HIST
	elseif lUsaItem .and. !lUsaCC 
		@li,070 PSAY SI2->I2_ITEMD
		@li,080 PSAY SI2->I2_ITEMC
		@li,090 PSAY nValor	Picture tm(nValor,14,nDecimais) //"@E 999,999,999.99"
		@li,105 PSAY Substr(SI2->I2_HIST,1,27)
		cRestoHist:= Substr(SI2->I2_HIST,28)
		If !empty(cRestoHist)
			li++
			@li,105 PSAY Subst(cRestoHist,1,27)
		Endif
	elseif !lUsaItem .and. lUsaCC	
		@li,070 PSAY SI2->I2_CCD
		@li,080 PSAY SI2->I2_CCC
		@li,090 PSAY nValor	Picture tm(nValor,14,nDecimais) //"@E 999,999,999.99"
		@li,105 PSAY Substr(SI2->I2_HIST,1,27)
		cRestoHist:= Substr(SI2->I2_HIST,28)
		If !empty(cRestoHist)
			li++
			@li,105 PSAY Subst(cRestoHist,1,27)
		Endif
	elseif !lUsaItem .and. !lUsaCC	
		@li,070 PSAY nValor	Picture tm(nValor,14,nDecimais) //"@E 999,999,999.99"
		@li,085 PSAY SI2->I2_HIST
	endif

	IF I2_DC $ "DX"
		nTotDiaD+=nValor
	EndIF

	IF I2_DC $ "CX"
		nTotDiaC+=nValor
	EndIF

	li++
	Reclock("SI2")
	Replace I2_LISTADO With "S"
	MsUnlock( )	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Complemento de Historico - Tratamento                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lComplHist := .T.
	dSI2Data   := SI2->I2_DATA
	cSI2Num    := SI2->I2_NUM
	cSI2EmpFil := SI2->I2_EMPORIG+SI2->I2_FILORIG
	nSI2Reg    := RecNo()
	dbSkip()
	While ( !Eof()						.And.;
			SI2->I2_DATA == dSI2Data	.And.;
			SI2->I2_NUM  == cSI2Num		.And.;
			lComplHist )
		If ( SI2->I2_EMPORIG+SI2->I2_FILORIG  == cSI2EmpFil )
			If ( SI2->I2_DC == "-" )
				@li, 11 PSAY Substr(SI2->I2_NUM,1,4)+"-"+Substr(SI2->I2_NUM,5,6)+"-"+SI2->I2_LINHA				
				if lUsaItem .and. lUsaCC
					@li,125 PSAY SI2->I2_HIST
				elseif (lUsaItem .and. !lUsaCC) .or. (!lUsaItem .and. lUsaCC)
					@li,105 PSAY SUBSTR(SI2->I2_HIST,1,27)
					cRestoHist:= Substr(SI2->I2_HIST,28)
					If !empty(cRestoHist)
						li++
						@li,105 PSAY Subs(cRestoHist,1,27)
					Endif
				elseif !lUsaItem .and. !lUsaCC	
					@li,085 PSAY SI2->I2_HIST
				endif
				li++
				Reclock("SI2",.F.)
				Replace I2_LISTADO With "S"
				MsUnlock()	
			Else				
				Exit
			EndIf
		EndIf
		dbSelectArea("SI2")
		dbSkip()
	End	
End

If li != 80 .And. !lEnd	
		
	//Impressao dos movimentos que geraram os lancamentos contabeis
	Cr031Tit()
	li+=2              
	
	IF li > 56	
 		cabec(cCr31Tit,cCr31Cb1,cCr31Cb2,cCr31Nom,cCr31Tam,;
		Iif(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
	EndIF	    	    		
	
	@li, 0 PSAY cDebitDia  
	@li,27 PSAY nTotDiaD Picture TM(nTotDiaD,16,nDecimais)
	@li,45 PSAY cCrediDia
	@li,72 PSAY nTotDiaC Picture TM(nTotDiaC,16,nDecimais)
	nTotGerD+=nTotDiaD
	nTotGerC+=nTotDiaC
	li+=2
	@li, 0 PSAY cTotDebit
	@li,30 PSAY nTotGerD Picture TM(nTotGerD,16,nDecimais)
	@li,50 PSAY cTotCredi
	@li,80 PSAY nTotGerC Picture TM(nTotGerC,16,nDecimais)
	roda(cbcont,cRoda,cCr31Tam)
	
EndIF

dbSelectarea( "SI2" )
dbSetOrder(1)
DbClearFilter()

If aReturn[5] = 1
	Set Printer To
	Commit
	ourspool(wnrel)
End

MS_FLUSH()

//Apagando Arquivo Temporario
dbSelectArea("TRB")
DbCloseArea()
Ferase(cArqTrab+GetDBExtension())  
Ferase(cIndArqTmp+OrdBagExt())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CR031Cta ³ Autor ³ Jose Aurelio          ³ Data ³ 14/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o codigo da conta                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CR031Cta(ExpC1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Codigo da Conta                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function cr031Cta( cConta, cDigVer )

Local cAlias := Alias( )

If !Empty( cConta )
	dbSelectArea( "SI1" )
	dbSeek( cFilial + cConta )
	IF cDigVer == "S"
		cConta := Alltrim(cConta) + SI1->I1_DC
	EndIF
EndIf	

dbSelectArea( cAlias )
Return cConta

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GravaTRB     ³ Autor ³ Jose Aurelio       ³ Data ³ 17/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava movimentos no arquivo temporario                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONR031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaTRB()

Local cTipoOri := " "
Local cPrefOri := " "
Local cDocOri  := " "
Local cSeriOri := " "
Local cParcOri := " "
Local cFilArq  := " "   
Local cCorrel  := " "
Local cAlias   := " "
Local cCliFor  := " "
Local cLoja    := " " 
Local nValMerc := 0
Local nValBrut := 0
Local nTotImps := 0
Local nSaldo   := 0    
Local nValor   := 0
Local nMoeda   := 0

dbSelectArea("SI2")
dbSetOrder( 7 )
dbSeek( xFilial("SI2")+mv_par01,.T. )

While !Eof() .and. I2_FILIAL==xFilial("SI2") .and. I2_SEGOFIC <= mv_par02										

		If I2_DATA < mv_par03 .or. I2_DATA > mv_par04
		   dbSkip()
		   Loop
		Endif   
		
		cTipoOri := AllTrim(I2_TIPORIG)
		cPrefOri := AllTrim(I2_PREFORI)
		cDocOri  := AllTrim(I2_DOCORIG)
		cSeriOri := AllTrim(I2_SERIORI)
		cParcOri := AllTrim(I2_PARCORI)
		cCorrel := I2_SEGOFIC
		cAlias  := I2_ARQORIG
		If !TRB->(dbSeek(xFilial("SI2")+cCorrel+cAlias+cDocOri))
			If SI2->I2_ARQORIG == "SF1"
				dbSelectArea("SF1")
				dbSetOrder(1)		
				dbSeek(xFilial("SF1")+cDocOri+cSeriOri)									
				cCliFor  := F1_FORNECE 			
				cLoja    := F1_LOJA 					
				nMoeda   := F1_MOEDA
				nValMerc := xMoeda(F1_VALMERC,nMoeda,mv_par05,F1_EMISSAO,MsDecimais(mv_par05)) //Valor Mercadori
				nValBrut := xMoeda(F1_VALBRUT,nMoeda,mv_par05,F1_EMISSAO,MsDecimais(mv_par05)) //Valor Bruto
				nTotImps := xMoeda((F1_VALIMP1+F1_VALIMP2+F1_VALIMP3+; //Valor Total Impostos
							 F1_VALIMP4+F1_VALIMP5+F1_VALIMP6),;
							 nMoeda,mv_par05,F1_EMISSAO,MsDecimais(mv_par05))       
			ElseIf SI2->I2_ARQORIG == "SF2"                 
					dbSelectArea("SF2")
					dbSetOrder(1)		
					dbSeek(xFilial("SF2")+cDocOri+cSeriOri)							
					cCliFor  := F2_CLIENTE // Fornecedor
					cLoja    := F2_LOJA  //Loja
					nMoeda   := F2_MOEDA
					nValMerc := xMoeda(F2_VALMERC,nMoeda,mv_par05,F2_EMISSAO,MsDecimais(mv_par05)) //Valor Mercadori
					nValBrut := xMoeda(F2_VALBRUT,nMoeda,mv_par05,F2_EMISSAO,MsDecimais(mv_par05)) //Valor Bruto
					nTotImps := xMoeda((F2_VALIMP1+F2_VALIMP2+F2_VALIMP3+; //Valor Total Impostos
								 F2_VALIMP4+F2_VALIMP5+F2_VALIMP6),;
								 nMoeda,mv_par05,F2_EMISSAO,MsDecimais(mv_par05))       		 
	   		ElseIf SI2->I2_ARQORIG == "SEK"
					dbSelectArea("SEK")
					dbSetOrder(1)
				    dbSeek(xFilial("SEK")+cDocOri)	        		    
				    cCliFor  := EK_FORNECE
				    cLoja    := EK_LOJA       
				    nMoeda   := Val(EK_MOEDA)     
				    nValor   := xMoeda(EK_VALOR,nMoeda,mv_par05,EK_EMISSAO,MsDecimais(mv_par05)) 				    
					nSaldo   := xMoeda(EK_SALDO,nMoeda,mv_par05,EK_EMISSAO,MsDecimais(mv_par05)) 					
	    	ElseIf SI2->I2_ARQORIG == "SEL"
			    	dbSelectArea("SEL")
	    			dbSetOrder(8)
				    dbSeek(xFilial("SEL")+cSeriOri+cDocOri)	    		    	
			    	cFilArq  := EL_FILIAL
					cCliFor  := EL_CLIENTE
			    	cLoja    := EL_LOJA       
			    	nMoeda   := Val(EL_MOEDA)     
					nValor   := xMoeda(EL_VALOR,nMoeda,mv_par05,EL_EMISSAO,MsDecimais(mv_par05)) 										
    		ElseIf SI2->I2_ARQORIG == "SE1"
		    		dbSelectArea("SE1")
	    			dbSetOrder(1)
				    dbSeek(xFilial("SE1")+cPrefOri+cDocOri+cParcOri+cTipoOri)
					cCliFor  := E1_CLIENTE
		    		cLoja    := E1_LOJA                                                               
		    		nMoeda   := E1_MOEDA     
					nValor   := xMoeda(E1_VALOR,nMoeda,mv_par05,E1_EMISSAO,MsDecimais(mv_par05)) 			    	
					nSaldo   := xMoeda(E1_SALDO,nMoeda,mv_par05,E1_EMISSAO,MsDecimais(mv_par05)) 
	    	ElseIf SI2->I2_ARQORIG == "SE2"
			    	dbSelectArea("SE2")
	    			dbSetOrder(1)
				    dbSeek(xFilial("SE2")+cPrefOri+cDocOri+cParcOri+cTipoOri)
					cCliFor  := E2_FORNECE
			    	cLoja    := E2_LOJA                                                               
			    	nMoeda   := E2_MOEDA     
					nValor   := xMoeda(E2_VALOR,nMoeda,mv_par05,E2_EMISSAO,MsDecimais(mv_par05)) 		    		
					nSaldo   := xMoeda(E2_SALDO,nMoeda,mv_par05,E2_EMISSAO,MsDecimais(mv_par05)) 
    		Endif				
    		dbSelectArea("TRB")
    		RecLock("TRB",.T.)
			REPLACE TRB->FILIAL     WITH xFilial("SI2")
			REPLACE TRB->CORRELAT   WITH cCorrel         
			REPLACE TRB->ALIAS      WITH cAlias          		
			REPLACE TRB->TIPO       WITH cTipoOri
			REPLACE TRB->PREFIXO    WITH cPrefOri
			REPLACE TRB->SERIE      WITH cSeriOri
			REPLACE TRB->NUMERO     WITH cDocOri
			REPLACE TRB->VALOR      WITH nValor
			REPLACE TRB->MOEDA      WITH nMoeda
			REPLACE TRB->SALDO      WITH nSaldo
			REPLACE TRB->VALBRUTO   WITH nValBrut
			REPLACE TRB->VALMERC    WITH nValMerc
			REPLACE TRB->IMPUESTOS  WITH nTotImps
			REPLACE TRB->CLIFOR     WITH cCliFor 			
			REPLACE TRB->LOJA       WITH cLoja  						
			TRB->(MsUnLock())
        Endif
    	dbSelectArea("SI2")
    	dbSkip()
EndDo
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Cr031Tit     ³ Autor ³ Jose Aurelio       ³ Data ³ 14/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta descricao que vai aparecer na relacao de titulos	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONR031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Cr031Tit()

Local aArea := GetArea()
Private cArquivo := " "

dbSelectArea("TRB")
dbSeek(xFilial("SI2")+cCorrelAtu)

Do While TRB->FILIAL == xFilial("SI2") .and. TRB->CORRELAT == cCorrelAtu

	If cArquivo <> TRB->ALIAS //Se trocar de alias, imprime cabecalho
		li+=2
		@ li,05 PSAY OemToAnsi(STR0025) //Movimentos que geraram os titulos
		IF li >= 58
			cabec(cCr31Tit,cCr31Cb1,cCr31Cb2,cCr31Nom,cCr31Tam,;
			Iif(aReturn[4]==1,GetMv("MV_COMP"),GetMv("MV_NORM")))
			li++
		EndIF			
		Cr31CabTit()       		
		cArquivo := TRB->ALIAS
	Endif
	
	li++
		
	Do Case			

		Case cArquivo $ "SF1.SF2"						
				@ li,05 PSAY TRB->CLIFOR    Picture PesqPict("SF1","F1_FORNECE")								
				@ li,16 PSAY TRB->LOJA      Picture PesqPict("SF1","F1_LOJA")	 
				@ li,22 PSAY TRB->SERIE     Picture PesqPict("SF1","F1_SERIE")
				@ li,28 PSAY TRB->NUMERO    Picture PesqPict("SF1","F1_DOC")
				@ li,38 PSAY TRB->TIPO      Picture PesqPict("SF1","F1_TIPO")								
				@ li,45 PSAY TRB->VALMERC   Picture PesqPict("SF1","F1_VALMERC")
				@ li,61 PSAY TRB->VALBRUTO  Picture PesqPict("SF1","F1_VALBRUT")
				@ li,77 PSAY TRB->IMPUESTOS Picture PesqPict("SF1","F1_VALIMP1")
			    		
	    Case cArquivo $ "SEK.SEL.SE1.SE2"    		                      
    			@ li,05 PSAY TRB->CLIFOR  Picture PesqPict("SE1","E1_CLIENTE")                        	    		
	   			@ li,16 PSAY TRB->LOJA    Picture PesqPict("SE1","E1_LOJA")      
    			@ li,22 PSAY TRB->PREFIXO Picture PesqPict("SE1","E1_PREFIXO")
	    		@ li,30 PSAY TRB->NUMERO  Picture PesqPict("SE1","E1_NUM")  
				@ li,41 PSAY TRB->TIPO    Picture PesqPict("SE1","E1_TIPO")
    			@ li,48 PSAY TRB->VALOR   Picture PesqPict("SE1","E1_VALOR")    		
    			@ li,70 PSAY TRB->MOEDA   Picture PesqPict("SE1","E1_MOEDA")
				@ li,78 PSAY TRB->SALDO   Picture PesqPict("SE1","E1_SALDO")    		    		
	EndCase
	dbSkip()
Enddo	
RestArea(aArea)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Cr31CabTit   ³ Autor ³ Jose Aurelio       ³ Data ³ 17/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta cabecalho para os movimentos que geraram os lancamentos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONR031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Cr31CabTit()         

li+=2
SX2->(MsSeek(TRB->ALIAS,.F.)) 					
@ li,05 PSAY AllTrim(X2Nome()) //Imprime descricao do Alias
li++

Do Case
	Case TRB->ALIAS $ "SF1.SF2"	
			If TRB->ALIAS == "SF1"
				@ li,05 PSAY OemToAnsi(STR0020) //Fornecedor
			ElseIf TRB->ALIAS == "SF2"
				@ li,05 PSAY OemToAnsi(STR0021) //Cliente
			Endif							
    Case TRB->ALIAS $ "SEK.SEL.SE1.SE2"                      
    		If TRB->ALIAS $ "SEK.SE2"
	    		@ li,05 PSAY OemToAnsi(STR0023) //Fornecedor
	    	ElseIf TRB->ALIAS $ "SEL.SE1"
	    			@ li,05 PSAY OemToAnsi(STR0022) //Cliente
	    	Endif		
Endcase			
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Cr031Temp    ³ Autor ³ Jose Aurelio       ³ Data ³ 18/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta estrutura e chama funcao para gravacoa do temporario   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CONR031                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Cr031Temp()

Local aCampos := {}

//Estrutura de campos dos arquivo temporario
AADD(aCampos,{ "FILIAL"  	  , "C",  TamSX3("I2_FILIAL")[1]	, 0 })
AADD(aCampos,{ "CORRELAT"    , "C",  TamSX3("I2_SEGOFIC")[1]	, 0 })
AADD(aCampos,{ "ALIAS"       , "C",   3						, 0 })
AADD(aCampos,{ "TIPO"  		  , "C",  TamSX3("EK_TIPO")[1]		, 0 })
AADD(aCampos,{ "PREFIXO"     , "C",  TamSX3("EK_PREFIXO")[1]	, 0 })
AADD(aCampos,{ "SERIE"   	  , "C",  TamSX3("F1_SERIE")[1]	, 0 })
AADD(aCampos,{ "NUMERO"  	  , "C",  TamSX3("EK_NUM")[1]		, 0 })
AADD(aCampos,{ "VALOR"		  , "N",  TamSX3("EK_VALOR")[1]	, MsDecimais(mv_par05)})
AADD(aCampos,{ "MOEDA" 		  , "N",  TamSX3("EK_MOEDA")[1] 	, 0 })
AADD(aCampos,{ "SALDO"   	  , "N",  TamSX3("EK_SALDO")[1]	, MsDecimais(mv_par05)})
AADD(aCampos,{ "VALBRUTO"    , "N",  TamSX3("F1_VALBRUT")[1]	, MsDecimais(mv_par05)})
AADD(aCampos,{ "VALMERC"  	  , "N",  TamSX3("F1_VALMERC")[1]	, MsDecimais(mv_par05)})
AADD(aCampos,{ "IMPUESTOS"   , "N",  TamSX3("F1_VALIMP1")[1]	, MsDecimais(mv_par05)})
AADD(aCampos,{ "CLIFOR"      , "C",  TamSX3("F1_FORNECE")[1]	, 0 })
AADD(aCampos,{ "LOJA"        , "C",  TamSX3("F1_LOJA")[1]		, 0 })
cArqTrab  := CriaTrab(aCampos,.T.)
cIndArqTmp:= CriaTrab(Nil,.F.)

dbUseArea(.T.,, cArqTrab,"TRB",.F.,.F.)

IndRegua("TRB",cIndArqTmp,"FILIAL+CORRELAT+ALIAS+NUMERO",,,OemToAnsi(STR0026))  // "Seleccionando Registros..."
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Processa({|| Execute(GeraTRB)})
Processa({|| GravaTRB()})

Return
