#INCLUDE "imprbol.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRBOL  ³ Autor ³ Paulo Carnelossi      ³ Rev. ³01/10/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Boleto Bancario Generico                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function IMPRBOL(cAlias, nReg ,cLayOut)
Local lAuto    := (nReg != Nil)  // nao retirar esta linha pois server para 
                                  // imprimir BOLETO a partir do mBrowse Contas a Receber
                                  
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())

Local aPerg := {;
	{"IMPBOL","01","Numero de       ?","¨De Numero        ?","From Number       ?","mv_ch1","C",Len(SE1->E1_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","02","Ate o Numero    ?","¨A  Numero        ?","To Number         ?","mv_ch2","C",Len(SE1->E1_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SE1->E1_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","03","Parcela de      ?","¨De Cuota         ?","From Installment  ?","mv_ch3","C",Len(SE1->E1_PARCELA),0,0,"G","","mv_par03","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","04","Ate a Parcela   ?","¨A  Cuota         ?","To Installment    ?","mv_ch4","C",Len(SE1->E1_PARCELA),0,0,"G","","mv_par04","","","",Replicate("Z",Len(SE1->E1_PARCELA)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","05","Tipo de         ?","¨De Tipo          ?","From Type         ?","mv_ch5","C",Len(SE1->E1_TIPO),0,0,"G","","mv_par05","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","06","Ate o Tipo      ?","¨A  Tipoo         ?","To Type           ?","mv_ch6","C",Len(SE1->E1_TIPO),0,0,"G","","mv_par06","","","",Replicate("Z",Len(SE1->E1_TIPO)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","07","Pessoa de       ?","¨De Persona       ?","From Person       ?","mv_ch7","C",Len(SE1->E1_PESSOA),0,0,"G","","mv_par07","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","08","Ate a Pessoa    ?","¨A  Persona       ?","To Person         ?","mv_ch8","C",Len(SE1->E1_PESSOA),0,0,"G","","mv_par08","","","",Replicate("Z",Len(SE1->E1_PESSOA)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","09","Serie de        ?","¨De Serie         ?","From Series       ?","mv_ch9","C",Len(SE1->E1_SERIE),0,0,"G","","mv_par09","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","10","Ate a Serie     ?","¨A  Serie         ?","To Series         ?","mv_cha","C",Len(SE1->E1_SERIE),0,0,"G","","mv_par10","","","",Replicate("Z",Len(SE1->E1_SERIE)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","11","Qual moeda      ?","¨Cual moneda      ?","Which currency    ?","mv_chb","N",1,0,1,"C","","mv_par11","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""},;
	{"IMPBOL","12",STR0008,STR0008,STR0008,"mv_chc","C",Len(SAD->AD_COD),0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SAD"} } //"Modelo Boleto   ?"
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ATENCAO!!!!!                                                                 ³
//³ Desvia a Chamada do programa para a impressao por Lay-Out do sistema.        ³
//³ Caso o cliente deseja utilizar o programa customizado, este desvio devera    ³
//³ ser retirado do programa e o layout devera ser customizado neste fonte ADVPL ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//--> INICIO DO DESVIO
Return SMIMPBOL(cAlias, nReg , cLayOut)
//--> FIM DO DESVIO

Pergunte("IMPBOL",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao retirar este bloco pois serve para Imprimir NF Saida a partir do Mbrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAuto
	mv_par01 := SE1->E1_NUM
	mv_par02 := SE1->E1_NUM
	mv_par03 := SE1->E1_PARCELA
	mv_par04 := SE1->E1_PARCELA
	mv_par05 := SE1->E1_TIPO
	mv_par06 := SE1->E1_TIPO
	mv_par07 := SE1->E1_PESSOA
	mv_par08 := SE1->E1_PESSOA
	mv_par09 := SE1->E1_SERIE
	mv_par10 := SE1->E1_SERIE
EndIf

// nao retirar instrucao  If(lAuto, Nil, "IMPBOL")- objetiva imprimir boleto no mBrowse CR
SetPrint("IMPRBOL", STR0001,If(lAuto, Nil, "IMPBOL"),132,.F.,.T.,,.T.) //"Impressao de Boleto Bancario"

SetDefault()

RptStatus({|lEnd| BOLIMPRESS(@lEnd)}, STR0001)  //"Impressao de Boleto Bancario"

EndPrint()

RestArea(aAreaSA1)
RestArea(aAreaSE1)
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BOLIMPRESS³ Autor ³ Paulo Carnelossi     ³ Rev. ³07/10/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao dos Boletos Bancarios                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  BOLIMPRESS(lEnd)

LOCAL lContinua := .T.
LOCAL aBol      :={}
LOCAL aRet      :=array(2)
LOCAL i
LOCAL j
LOCAL cMuni
LOCAL cCgc
LOCAL nNumVias := 1
LOCAL nNumpas  := 60
LOCAL lFirst   := .T.
LOCAL lFirst1  := .T.
LOCAL lEqual   := .F.
LOCAL cSimb    := ""
LOCAL cInd     := ""
LOCAL cEnd1    := ""
LOCAL cEnd2    := ""
LOCAL cEst     := ""
LOCAL cBoleto  := ""//CriaVar("SAF->AF_BOLETO")
LOCAL cCarteira
LOCAL cDataProc
LOCAL nTamCGC := 0
LOCAL nDecs   :=MsDecimais(Str(MV_PAR11,1,0))

Private nL1
Private nC1
Private nL2
Private nC2
Private nL3
Private nC3
Private nL4
Private nC4
Private nL5
Private nC5
Private nL6
Private nC6
Private nL7
Private nC7
Private nL8
Private nC8
Private nL9
Private nC9
Private nL10
Private nC10
Private nL11
Private nC11
Private nL12
Private nC12
Private nL13
Private nC13
Private nL14
Private nC14
Private nL15
Private nC15
Private nSal
Private cSex
Private aLayout
Private cFilAlias := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li      := 00
I       := 0
J 		:= 0

dbSelectArea("SAF")
dbSetOrder(1)

dbSelectArea("SAD")
dbSetOrder(1)
IF	!dbSeek(xFilial("SAD")+mv_par12)
	Alert(STR0002 ) //"Boleto nao configurado."
	Return
Else
	nSal := SAD->AD_NROLIN
EndIf

dbSelectArea("SAE")
dbSetOrder(1)
IF	!dbSeek(xFilial("SAE")+mv_par12)
	Alert(STR0002 ) //"Boleto nao configurado."
	Return
Else
	aLayout	:=	Car_Layout(mv_par12)
	CarregaVar()
EndIf

SetPrc(000,000)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua teste do formul rio.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FA600TEST()

Set Device To Printer
dbSelectArea( "SE1" )
dbSetOrder( 1 )
dbSeek(xFilial("SE1")+ mv_par01,.T. )

SetRegua(RecCount())

cFilAlias := xFilial("SE1")
While SE1->E1_FILIAL == cFilAlias .And. SE1->(!Eof( ) .And. lContinua .and. E1_NUM <= mv_par02)
   
	If SE1->( (E1_PARCELA < mv_par03 .Or. E1_PARCELA > mv_par04) .And.;
			(E1_TIPO < mv_par05 .Or. E1_TIPO > mv_par06)  .And. ;
			(E1_PESSOA < mv_par07 .Or. E1_PESSOA > mv_par08)  .And. ;
			(E1_SERIE < mv_par09 .Or. E1_SERIE > mv_par10) )
		dbSkip()
		Loop
	EndIf	

	IF	lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0003) //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	IncRegua()
                   //boleto            //cabecalho
	If SAF->(dbSeek(xFilial("SAF")+"3"+PadR("SE1",5)+"1"+"BOL_MENSAGEM1"))
	   cResult := &(SAF->AF_EXPRES)
	   cMensagem1:= PadR( cResult,80 )
	EndIf
	If SAF->(dbSeek(xFilial("SAF")+"3"+PadR("SE1",5)+"1"+"BOL_MENSAGEM2"))
	   cResult := &(SAF->AF_EXPRES)
	   cMensagem2:= PadR( cResult,80 )
	EndIf
	If SAF->(dbSeek(xFilial("SAF")+"3"+PadR("SE1",5)+"1"+"BOL_MENSAGEM3"))
	   cResult := &(SAF->AF_EXPRES)
	   cMensagem3:= PadR( cResult,80 )
	EndIf

	cDataProc := DTOC(dDataBase())
	cCarteira := SE1->E1_SITUACA

	If lFirst
		cBoleto:= SAD->AD_BOLETO
		nNumVias  := Val ( SubStr ( SAD->AD_BOLETO,2,1 ) )
		nNumpas   := Val ( SubStr ( SAD->AD_BOLETO,3,3 ) )
		cSex      := SubStr (SAD->AD_BOLETO,1,1 )
		lEqual    := IIF( SubStr( SAD->AD_BOLETO,6,1 ) $ " N" , .F. , .T. )
		cInd      := Str( mv_par11,1,0 )
		cSimb     := Getmv( "MV_SIMB"+cInd )
		dbSelectArea( "SE1" )
		lFirst := .F.
	EndIf

	dbSelectArea( "SA1" )
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+SE1->E1_PESSOA )
	nTamCGC	:= Len(AllTrim(A1_CGC))
	cCgc  := IIF(nTamCGC == 11,"CPF - ","CGC - ")+ ;
			IIF(nTamCgc == 11 ,;
				Transform(A1_CGC,"@R 999.999.999-99"),;
				Transform(A1_CGC,"@R 99.999.999/9999-99"))
	cMuni := Trim ( A1_MUN )

	dbSelectArea( "SA2" ) //endereco alternativos
	dbSetOrder(1)
	dbSeek(xFilial("SA2")+SE1->E1_PESSOA+"1") //End. Cobranca

	If	dbSeek(xFilial("SA2")+SE1->E1_PESSOA+"1").And. ;//End. Cobranca
		!EMPTY( A2_END )
		cEnd1 := A2_END+" "+A2_BAIRRO
		cEnd2 := A2_MUN+" "+A2_EST+" "+TRANSFORM(A2_CEP,"@R 99999-999")
		cEst  := A2_EST
	Else
		cEnd1 := SA1->A1_END+" "+SA1->A1_BAIRRO
		cEnd2 := SA1->A1_MUN+" "+SA1->A1_EST+" "+TRANSFORM(SA1->A1_CEP,"@R 99999-999")
		cEst  := SA1->A1_EST
	EndIf

	dbSelectArea("SE1")

	nAbatimento := 0
                                                 
	AADD ( aBol, {	cMuni+" "+cEst,E1_VENCTO, E1_EMISSAO,E1_SERIE+E1_NUM+E1_PARCELA,;
					E1_TIPO,"X"/*mv_par08*/,;
					xMoeda(E1_VALOR-nAbatimento,Val(E1_MOEDA),mv_par11,E1_EMISSAO,nDecs+1),;
							SA1->A1_PESSOA + "  " + SA1->A1_NOME,;
							cEnd1,cEnd2+" - "+cCgc,;
					iif(!Empty(cMensagem1),cMensagem1,""),;
		      		iif(!Empty(cMensagem2),cMensagem2,""),;
					iif(!Empty(cMensagem3),cMensagem3,""),;
					cDataProc,;
					iif(!Empty(cCarteira),RetSitua(E1_SITUACA),"") } )
	J++

	If	lEqual    /* impress„o duas colunas (iguais) */
		Aadd(aBol, aBol[Len(aBol) - If(Len(aBol) = 1, 0, 1)])
		J++
	EndIf

	If J = nNumVias
		PrintBol(aBol,nNumVias,@li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)
		lFirst 	:= .F.
		lFirst1	:= .F.
		aBol    := {}
		J  		:= 0
	EndIf

	dbSkip()

End

If	!Empty( aBol )
	PrintBol(aBol,nNumVias,@li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)
	lFirst1:= .F.
	aBol := {}
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PrintBol ³ Autor ³ Wagner Xavier         ³ Data ³ 12.01.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime os Boletos de titulos previamente negociados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintBol(aBol,nNumVias,li,nNumpas,cBoleto,cMensagem1,cMensagem2,cMensagem3,cSimb,lFirst1,cCarteira,cDataProc)

If  lFirst1    
	@ PROW(), PCOL() PSAY Chr(27)+Chr(64)
	IF	cSex == "8"
		@ PROW(), PCOL() PSAY Chr(27)+Chr(48)
	EndIf
//Else
//	If	nSal > 0
//	li += nSal
//	Endif
EndIf

If	nNumVias = 1				/* Se so 1 Coluna de boleto */
   PrintField(li,nL1,nC1,aBol[1,1])  // Local de Pagamento

   PrintField( li,nL2 , nC2,  aBol[1,2] )      // Data Vencimento
   PrintField( li,nL3 , nC3,  aBol[1,3] )      // Data Emiss„o (Documento)
   PrintField( li,nL4 , nC4,  aBol[1,4] )      // No. do Documento
   PrintField( li,nL5 , nC5,  aBol[1,5] )      // Esp‚cie Documento (Tipo)
   PrintField( li,nL6 , nC6,  aBol[1,6] )      // Aceite

	If	!Empty(cDataProc)
      PrintField( li,nL14, nC14, aBol[1,14] )     // Data Processamento
	EndIf

	If !Empty(cCarteira)
      PrintField( li,nL15, nC15, aBol[1,15] )     // Carteira
	EndIf	

	PrintField( li,nL13, nC13, cSimb )          // Esp‚cie Numer rio

	If  mv_par11 == 1
		PrintField( li,nL7 , nC7, aBol[1,7] , Transform(aBol[1,7],"@E 999,999,999.99") ) // Valor Moeda Nacional
	Else
		PrintField( li,nL8 , nC8, aBol[1,7] , Transform(aBol[1,7],"@E 999,999,999.99") ) // Valor Outra Moeda
	EndIf
	
	If	!Empty ( cMensagem1 )
		PrintField( li,nL12 , nC12, subs(aBol[01,11],1,48) )
	EndIf

	If	!Empty ( cMensagem2 )
		PrintField( li,nL12+1, nC12, SubStr(aBol[01,12],1,48) )
	Endif

	If !Empty ( cMensagem3 )
		PrintField( li,nL12+2, nC12, SubStr(aBol[01,13],1,48) )
	EndIf
	PrintField( li,nL9 , nC9,  aBol[1,8] )          // Codigo e Nome do Sacado
	PrintField( li,nL10, nC10, aBol[1,9] )          // Endereco 1a. linha
	PrintField( li,nL11, nC11, lTrim(aBol[1,10]) )  // Endereco 2a. linha

	If nL11 > 0 .and. nSal > 0
		li+=nSal
	Endif

Else							/* duas colunas de boletos */
	PrintField( li,nL1 , nC1, aBol[1,1] )
	PrintField( li,nL1 , nC1+nNumpas , aBol[2,1] )

	PrintField( li,nL2 , nC2 , aBol[1,2] )
	PrintField( li,nL2 , nC2+nNumpas, aBol[2,2] )

	PrintField( li,nL3 , nC3 , aBol[1,3] )
	PrintField( li,nL3 , nC3+nNumpas, aBol[2,3] )

	PrintField( li,nL4 , nC4 , aBol[1,4] )
	PrintField( li,nL4 , nC4+nNumpas, aBol[2,4] )

	PrintField( li,nL5 , nC5 , aBol[1,5] )
	PrintField( li,nL5 , nC5+nNumpas, aBol[2,5] )

	PrintField( li,nL6 , nC6 , aBol[1,6] )
	PrintField( li,nL6 , nC6+nNumpas, aBol[2,6] )

	If ! Empty(cDataProc)
		PrintField( li,nL14, nC14, aBol[1,14] )
		PrintField( li,nL14, nC14+nNumpas, aBol[2,14] )
	EndIf	

	If ! Empty(cCarteira)
		PrintField( li,nL15, nC15, aBol[1,15] )
		PrintField( li,nL15, nC15+nNumpas , aBol[2,15] )
	EndIf

	PrintField( li,nL13, nC13, cSimb )
	PrintField( li,nL13, nC13+nNumpas , cSimb )

	If	mv_par11 == 1
    	PrintField( li,nL7 , nC7 , aBol[1,7] , Transform(aBol[1,7],"@E 999,999,999.99") )
		PrintField( li,nL7 , nC7+nNumpas , aBol[2,7] , Transform(aBol[2,7],"@E 999,999,999.99") )
	Else
		PrintField( li,nL8 , nC8 , aBol[1,7] , Transform(aBol[1,7],"@E 999,999,999.99") )
		PrintField( li+nL8 , nC8+nNumpas , aBol[2,7] , Transform(aBol[2,7],"@E 999,999,999.99") )
	EndIf
	If ! Empty ( cMensagem1 )
		PrintField( li,nL12 , nC12 , subs(aBol[01,11],1,48) )
		PrintField( li,nL12 , nC12+nNumpas , subs(aBol[02,11],1,48) )
	EndIf

	If ! Empty ( cMensagem2 )
		PrintField( li,nL12+1, nC12  , subs(aBol[01,12],1,48) )
		PrintField( li,nL12+1, nC12+nNumpas , subs(aBol[02,12],1,48) )
	EndIf

	If ! Empty ( cMensagem3 )
		PrintField( li,nL12+2, nC12  , subs(aBol[01,13],1,48) )
		PrintField( li,nL12+2, nC12+nNumpas , subs(aBol[02,13],1,48) )
	Endif

	PrintField( li,nL9 , nC9 , aBol[1,8] )
	PrintField( li,nL9 , nC9+nNumpas , aBol[2,8] )

	PrintField( li,nL10, nC10 , aBol[1,9] )
	PrintField( li,nL10, nC10+nNumpas , aBol[2,9] )

	PrintField( li,nL11, nC11 , ltrim(aBol[1,10]) )
	PrintField( li,nL11, nC11+nNumpas , ltrim(aBol[2,10]) )

	If nL11 > 0 .and. nSal > 0
    	li+=nSal
	Endif
End

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CarregaVarºAutor  ³Paulo Carnelossi    º Data ³  07/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega as variaveis Linha e Coluna que serao utilizadas na º±±
±±º          ³impressao do boleto bancario(rdmake baseado no prog FINR600)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CarregaVar()
Local nX
Local aCampos := {}

aAdd(aCampos, "BOL_LOC_PAG")
aAdd(aCampos, "BOL_VENCTO")
aAdd(aCampos, "BOL_DT_DOCTO")
aAdd(aCampos, "BOL_NRO_DOCTO")
aAdd(aCampos, "BOL_ESP_DOCTO")
aAdd(aCampos, "BOL_ACEITE")
aAdd(aCampos, "BOL_VALOR")
aAdd(aCampos, "BOL_VALOR_MOEDA")
aAdd(aCampos, "BOL_SACADO")
aAdd(aCampos, "BOL_ENDERECO")
aAdd(aCampos, "BOL_MUNICIPIO")
aAdd(aCampos, "BOL_MENSAGEM1")
aAdd(aCampos, "BOL_ESPECIE_NUMER")
aAdd(aCampos, "BOL_DT_PROCTO")
aAdd(aCampos, "BOL_CARTEIRA")

For nX := 1 TO Len(aCampos)
    nPos := Ascan(aLayout,{|aVal| Alltrim(aVal[3]) == aCampos[nX]})
    If nX < 10
       cVarLin := "nL"+Str(nX,1,0)
       cVarCol := "nC"+Str(nX,1,0)
    Else
       cVarLin := "nL"+Str(nX,2,0)
       cVarCol := "nC"+Str(nX,2,0)
    EndIf   
    
    If nPos > 0
       &cVarLin := aLayout[nPos, 4]
       &cVarCol := aLayout[nPos, 5]
    Else
       &cVarLin := -9
       &cVarCol := -9
    EndIf

Next

Return