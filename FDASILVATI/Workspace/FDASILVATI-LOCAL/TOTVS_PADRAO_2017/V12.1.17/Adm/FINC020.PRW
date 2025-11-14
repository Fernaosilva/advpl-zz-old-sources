#INCLUDE "FINC020.CH"
#INCLUDE "PROTHEUS.CH"

// 17/08/2009 - Compilacao para o campo filial de 4 posicoes
// 18/08/2009 - Compilacao para o campo filial de 4 posicoes
           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FINC020	³ Autor ³ Wagner Xavier 		  ³ Data ³ 06/07/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fluxo de Caixa 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FINC020()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gen‚rico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINC020()
LOCAL oVbx
LOCAL oFluxo
LOCAL oSimul

PRIVATE aSimul 	:= {	{ Ctod("") , 0 , space(6) , space(20) }    }
PRIVATE aContas	:= {}
PRIVATE aReturn	:= { "", 1,"", 0 ,0 ,0 ,"",1 }
PRIVATE aVendas	:= {}
PRIVATE adVendas		:= {}
PRIVATE adCompras 	:= {}
PRIVATE aCompras		:= {}
PRIVATE aAvFluxo		:= {}
PRIVATE nDisponivel  := 0
PRIVATE nBancos	   := 0
PRIVATE aBancos	   := {}
PRIVATE nCaixas    	:= 0
PRIVATE nAtrPagar  	:= 0
PRIVATE nAtrReceber  := 0
PRIVATE nComissoes	:= 0
PRIVATE dDataAte
PRIVATE nRegs	   	:= SM0->(Reccount())
PRIVATE cErros 	   := ""
PRIVATE aRotina := MenuDef()
PRIVATE cCadastro 	:= ""
PRIVATE lInverte		:= .F.
PRIVATE cArqSE1      := ""
PRIVATE cArqSE2		:= ""
PRIVATE cArqSEH      := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para parametros								  ³
//³ mv_par01			// Numero de dias 								  ³
//³ mv_par02			// Moeda 											  ³
//³ mv_par03			// Filial ou Empresa 							  ³
//³ mv_par04			// Considera Pedido de Vendas 				  ³
//³ mv_par05			// Considera Pedido de Compras				  ³
//³ mv_par06			// Considera Titulos em Atraso				  ³
//³ mv_par07			// Considera Comissoes							  ³
//³ mv_par08			// Considera Saldos Banc rios 				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! (Pergunte("FIC020",.T.))
	Return
Endif

If mv_par01 == 0
	mv_par01 := 1
EndIf

fc020Inds()
fc020Vencidos()
fc020Comis()

If fc020Disp() != 1
	dbSelectArea("SE1")
	RetIndex("SE1")
	dbSeek(xFilial())

	dbSelectArea("SE2")
	RetIndex( "SE2" )
	dbSeek(xFilial())

	dbSelectArea("SA6")
	RetIndex( "SA6" )
	dbSeek(xFilial())

	dbSelectArea("SEH")
	RetIndex( "SEH" )
	dbSeek(xFilial())

	#IFNDEF PROTHEUS
		InterruptUnRegister()
	#ENDIF

	Return

Endif

Processa({|lEnd| fc020array()})  // Chamada com regua

#IFNDEF PROTHEUS
	InterruptRegister({|| GpfControl() })
#ENDIF

oMainWnd:CoorsUpdate()	// Atualiza as corrdenadas da Janela MAIN

#IFDEF PROTHEUS
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fluxo de Caixa no Protheus tem tamanho		³
	//³ proporcional … Resolu‡„o de V¡deo utilizada.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nMyWidth  := oMainWnd:nClientWidth
	nMyHeight := oMainWnd:nClientHeight
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0092) ;
		FROM 20,0 TO nMyHeight,nMyWidth ;
		PIXEL OF oMainWnd //"Fluxo de Caixa"

	oVbx:= GRF_CreateNew( oDlg )

#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fluxo de Caixa no Advanced tem tamanho		³
	//³ fixo, pois recursos est„o em uma DLL...     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0092) ;
		RESOURCE "FINC020" VBX  //"Fluxo de Caixa"

	REDEFINE VBX oVbx ID 101 OF oDlg

#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  List Box do Fluxo 				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 20,5 LISTBOX oFluxo FIELDS ;
	HEADER	OemToAnsi(STR0007) ,; //"Data"
	OemToAnsi(STR0008) ,; //"a Pagar"
	OemToAnsi(STR0009) ,; //"a Receber"
	OemToAnsi(STR0010) ;  //"Dispon¡vel"
	COLSIZES 30,;
		      GetTextWidth(0,"BBBBBBB"),;
				GetTextWidth(0,"BBBBBBBBB"),;
				GetTextWidth(0,"BBBBBBBBB");// estava 30,38,38,38
	SIZE ((oDlg:nWidth)/4),((oDlg:nHeight-40)/2)-15 ;
	OF oDlg ON DBLCLICK FC020Ana(oFLuxo) PIXEL

oFluxo:SetArray(aContas)
oFluxo:bLine	:= { || {DtoC(aContas[oFluxo:nAt,1]),;
	AjustRIGHT(aContas[oFluxo:nAt,2]),;
	AjustRIGHT(aContas[oFluxo:nAt,3]),;
	AjustRIGHT(aContas[oFluxo:nAt,4]) } }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  List Box das Simula‡oes		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 	((oDlg:nHeight-40)/4)+10,;
	((oDlg:nWidth)/4)+10 LISTBOX oSimul 	FIELDS ;
	HEADER 	OemToAnsi(STR0011) ,; //"Data"
	OemToAnsi(STR0012) ,;// "Valor"
	OemToAnsi(STR0013) ,;// "Tipo"
	OemToAnsi(STR0014) ;// "Hist¢rico"
	COLSIZES 30,38,20,60 ;
	SIZE ((oDlg:nWidth)/4)-20,(oDlg:nHeight/4)-15 ;
	OF oDlg PIXEL ;
	ON DBLCLICK FC020EDITA(oSimul,oFluxo,oVbx,"A" )

oSimul:SetArray(aSimul)
oSimul:bLine	:= { || {DtoC(aSimul[oSimul:nAt,1]) ,;
	AjustRIGHT(aSimul[oSimul:nAt,2] ) ,;
	aSimul[oSimul:nAt,3] ,;
	aSimul[oSimul:nAt,4] } }

ACTIVATE MSDIALOG oDlg	CENTERED ;
	ON INIT (InitGraph(oVbx,oDlg),oFluxo:refresh(),SetGraph(oVbx),FC020Tools(oDlg,oVbx,oSimul,oFluxo))

dbSelectArea("SE1")
RetIndex( "SE1" )
Set Filter To
Ferase(cArqSE1+OrdBagExt())
dbSelectArea("SE2")
RetIndex( "SE2" )
Set Filter To
Ferase(cArqSE2+OrdBagExt())
dbSelectArea("SA6")
RetIndex( "SA6" )
Set Filter To
dbSelectArea("SEH")
RetIndex( "SEH" )
Set Filter To
Ferase(cArqSEH+OrdBagExt())

#IFNDEF PROTHEUS
	InterruptUnRegister()
#ENDIF

#IFDEF PROTHEUS
	GRF_Destroy(oVbx)
#ENDIF


Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fc020Inds ³ Autor ³ Wagner Xavier 		  ³ Data ³ 02/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta os indices condicionais										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fc020Inds()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FC020INDS()

LOCAL nIndSE1, nIndSE2, nIndSEH

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica n£mero de filiais do sistema 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SM0")
dDataAte := dDataBase + mv_par01
If mv_par03 == 2 .and. nRegs > 1
	//
	// Contas a Receber
	//
	dbSelectArea("SE1")
	cArqSE1 := CriaTrab("",.f.)
	IndRegua("SE1",cArqSE1,"DTOS(E1_VENCREA)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA",,,)
	dbCommit()
	nIndSE1 := RetIndex("SE1") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE1+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndSE1)
	//
	// Contas a Pagar
	//
	dbSelectArea("SE2")
	cArqSE2 := criatrab("",.f.)
	IndRegua("SE2",cArqSE2,"DTOS(E2_VENCREA)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO",,,)
	dbCommit()
	nIndSE2 := RetIndex("SE2") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSE2+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndSE2)
	//
	// Aplica‡”es e Emprestimos
	//

	dbSelectArea("SEH")
	cArqSEH := criatrab("",.f.)
	IndRegua("SEH",cArqSEH,"EH_STATUS+EH_BANCO+EH_AGENCIA+EH_CONTA",,,)
	dbCommit()
	nIndSEH := RetIndex("SEH") + 1
	#IFNDEF TOP
		dbSetIndex(cArqSEH+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndSEH)

EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fc020venc ³ Autor ³ Wagner Xavier 		  ³ Data ³ 02/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra os titulos Vencidos at‚ dDataBase-1 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fc020Venc()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FC020VENCIDOS(cFiltro, lMostra, cCarteira)

LOCAL dDataVenc

nAtrPagar	:= 0
nAtrReceber	:= 0
lMostra 		:= IIF(lMostra == NIL , .T., lMostra)
cFiltro		:= IIF(cFiltro == NIL , "" , cFiltro)
cCarteira	:= IIF(cCarteira == NIL,"",cCarteira)

If ! (mv_par03 == 2 .and. nRegs > 1 )
	SE1->(dbSetOrder(7))
	SE2->(dbSetOrder(3))
Endif

dbSelectArea("SE2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma Titulos vencidos - a receber e a pagar						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par06 == 1	 // Considera titulos em atraso
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a pagar vencida pela data de Vencimento			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataVenc := dDataBase-1
	dbSelectArea("SE2")
	If mv_par03 == 1 .or. nRegs == 1
		SE2->(dbSeek(xFilial("SE2")+DtoS(CtoD("01/01/60","ddmmyy")),.T.))
	Else
		SE2->(dbSeek(DtoS(CtoD("01/01/60","ddmmyy")),.t.))
	EndIF
	While ! SE2->(EOF()) .And. SE2->E2_VENCREA <= dDataVenc
		IF mv_par03 == 1 .and. SE2->E2_FILIAL != xFilial("SE2")
			Exit
		EndIF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCarteira == "P" .and. !Empty(cFiltro).and.!(&cFiltro)
			dbSkip()
			Loop
		Endif
		If SE2->E2_TIPO $ MVPAGANT
			SE2->(dbSkip())
			Loop
		EndIF
		If SE2->E2_SALDO == 0
			SE2->(dbSkip())
			Loop
		EndIF
		If SE2->E2_FLUXO == "N"
			dbSkip()
			Loop
		EndiF
		nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,SE2->E2_VENCREA)
		If SE2->E2_TIPO $ MVABATIM .or. SE2->E2_TIPO $ MV_CPNEG
			nAtrPagar -= nSaldo
		Else
			nAtrPagar += nSaldo
		Endif
		SE2->(dbSkip())
	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber vencida pela data de Vencimento		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("SE1")
	If mv_par03 == 1 .or. nRegs == 1
		SE1->(dbseek(xFilial("SE1")+Dtos(CtoD("01/01/60","ddmmyy")) ,.t.))
	Else
		SE1->(dbSeek(DtoS(CtoD("01/01/60","ddmmyy")),.t.))
	Endif
	While ! SE1->(EOF()) .and. SE1->E1_VENCREA <= dDataVenc
		If mv_par03 == 1 .and. xFilial("SE1") != SE1->E1_FILIAL
			Exit
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCarteira == "R" .and. !Empty(cFiltro).and.!(&cFiltro)
			dbSkip()
			Loop
		Endif
		If SE1->E1_TIPO $ MVRECANT .or. SE1->E1_TIPO $ MVIRF
			SE1->(dbSkip())
			Loop
		Endif
		If SE1->E1_SALDO == 0
			dbSkip()
			Loop
		Endif
		If SE1->E1_FLUXO == "N"
			dbSkip()
			Loop
		EndIF
		IF SE1->E1_SITUACA != "2" .And. SE1->E1_SITUACA != "7"
			If SE1->E1_TIPO $ MVABATIM .or. SE1->E1_TIPO $ MV_CRNEG
				nAtrReceber -= (xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.)))
			Else
				nAtrReceber += (xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.)))
			Endif
		Endif
		SE1->(dbSkip())
	Enddo
	If (nAtrReceber # 0 .or. nAtrPagar # 0) .and. lMostra
		MsgAlert(OemToAnsi(STR0015) + Transform(nAtrPagar,"@E 99999,999,999.99")+Chr(13)+OemToAnsi(STR0016) + Transform(nAtrReceber,"@E 99999,999,999.99"),OemToAnsi(STR0017) ) //"Total de Atrasados a Pagar   : "###"Total de Atrasados a Receber : "###"Titulos Atrasados"
	Endif
Endif

nDisponivel:=nAtrReceber-nAtrPagar
Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fc020Comis³ Autor ³ Wagner Xavier			  ³ Data ³ 02/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra as comiss”es a serem pagas 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fc020Comis() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fc020Comis()

If mv_par07 == 1
	dbSelectArea("SE3")
	If mv_par03 == 2 .and. nRegs > 1
		dbGoTop()
	Else
		dbSeek(xFilial())
	End
	While !Eof()
		If mv_par03 == 1 .and. E3_FILIAL != xFilial()
			Exit
		End

		If Empty(SE3->E3_DATA)
			nComissoes += xMoeda(SE3->E3_COMIS,1,mv_par02)
		End
		dbSkip()
	End
	If nComissoes # 0
		MsgAlert(OemToAnsi(STR0018) + Transform(nComissoes,"@E 99999,999,999.99"),OemToAnsi(STR0019) ) //"Comiss”es a Pagar : "###"Comiss”es"
	End
	nDisponivel-=nComissoes
End
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fc020Disp ³ Autor ³ Wagner Xavier 		  ³ Data ³ 02/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a disponibilidade imediata								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fc020Disp()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FC020DISP(oFluxo,oVbx)
LOCAL cMarca	 := GetMark()
LOCAL aCampos	:= {	 {"OK"        ,"C",02,0 },;
	{"BANCO"     ,"C",03,0 },;
	{"AGENCIA"   ,"C",06,0 },;
	{"CONTA"     ,"C",06,0 },;
	{"NREDUZ"    ,"C",15,0 },;
	{"SALATUA"   ,"N",17,2 } }

LOCAL aCampos2 := {	 {"OK"        ,,OemToAnsi(STR0020),"  "},; // "OK"
	{"BANCO"  ,,OemToAnsi(STR0021),"@X"},; // "Banco"
	{"AGENCIA",,OemToAnsi(STR0022),"@X"},; // "Agencia"
	{"CONTA"  ,,OemToAnsi(STR0023),"@X"},; // "Conta"
	{"NREDUZ" ,,OemToAnsi(STR0024),"@X"},; // "Nome"
	{"SALATUA",,OemToAnsi(STR0025),"@E 9,999,999,999.99"} } // "Saldo"

LOCAL cArqTrab := CriaTrab( aCampos )
Local oDlg,oSalBancos,oSalCaixas
Local nOpca 	 := 1
LOCAL cTrbBanco, cTrbAgencia, cTrbConta, cTrbNome, nTrbSaldo := 0
Local dTrbData
Local nIndSE8 := 0
Local cIndSE8 := ""
Local lSldBco := .F.
Local cBancoCx

cBancoCx := GetMV("MV_CARTEIR")

dbUseArea( .T.,, cArqTrab, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
//Index on Banco To &cArqTrab
IndRegua("TRB",cArqTrab,"BANCO",,,)
dbSetIndex( cArqTrab +OrdBagExt())
dbSelectArea( "TRB" )

nCaixas	:= 0
nBancos	:= 0
aBancos  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Considera ou n„o saldos banc rios. 							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par08 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra o arquivo de bancos											  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( MV_PAR03 == 2 ) // Por Empresa
		dbSelectArea("SE8")
		cIndSE8 := CriaTrab(,.F.)
		IndRegua("SE8",cIndSE8,"E8_BANCO+E8_AGENCIA+E8_CONTA+Dtos(E8_DTSALAT)",,,)
		nIndSE8 := RetIndex("SE8")	
		nIndSE8++
		#IFNDEF TOP
			dbSetIndex(cIndSE8+ordBagExt())
		#ENDIF
	Else
		nIndSE8 := 1	
	EndIf
	dbSelectarea("SA6")
	dbSetOrder(1)
	If ( MV_PAR03 == 1 )
		dbSeek( xFilial() )
	Else
		dbGotop()
	EndIf
	While !Eof() .and. If( MV_PAR03==1,A6_FILIAL == xFilial("SA6"),.T.)
		If ( SA6->A6_FLUXCAI $ "S " )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica banco a banco a disponibilidade imediata				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SE8")
			dbSetOrder( nIndSE8 )

			cTrbBanco  := SA6->A6_COD
			cTrbAgencia:= SA6->A6_AGENCIA
			cTrbConta  := SA6->A6_NUMCON
			cTrbNome   := SA6->A6_NREDUZ
			lSldBco    := .F.
			If ! dbSeek(If(MV_PAR03==1,xFilial(),"")+SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON+DtoS(dDataBase),.T.)
				dbSkip(-1)
				dTrbData := SE8->E8_DTSALAT
				While ( !Bof() .And. If(MV_PAR03 == 1,xFilial()==SE8->E8_FILIAL,.T.) .And.;
						SA6->a6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON ==;
						SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
						SE8->E8_DTSALAT == dTrbData )
					dbSkip( -1 )
					lSldBco := .T.
				End				
				If ( lSldBco )
					dbSkip(1)
				EndIf		
			EndIf

			If ( !Eof() .And. SA6->A6_COD+SA6->A6_AGENCIA+SA6->A6_NUMCON == ;
					SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA .And.;
					If(mv_par03==1,xFilial("SE8") == SE8->E8_FILIAL,.T.) .And. ;
					SE8->E8_DTSALAT <= dDataBase )

				nTrbSaldo := SE8->E8_SALATUA

				If SubStr(cTrbBanco,1,2) == "CX" .or. cTrbBanco$cBancoCx
					nCaixas += xMoeda( nTrbSaldo, 1 , mv_par02 )
				Else
					nBancos += xMoeda( nTrbSaldo, 1 , mv_par02 )
				EndIf
				aadd(aBancos,{cTrbBanco+cTrbAgencia+cTrbConta,cTrbNome,nTrbSaldo})

				RecLock( "TRB", .T. )
				TRB -> OK	:= cMarca
				TRB -> BANCO	:= cTrbBanco
				TRB -> AGENCIA := cTrbAgencia
				TRB -> CONTA	:= cTrbConta
				TRB -> NREDUZ  := cTrbNome
				TRB -> SALATUA := nTrbSaldo
				MsUnlock()
			EndIf	
		EndIf	
		dbSelectArea("SA6")
		dbSkip()
	EndDo
	If ( !Empty(cIndSE8) )
		dbSelectArea("SE8")
		RetIndex("SE8")
		dbClearFilter()	
		Ferase(cIndSE8+OrdBagExt())
	EndIf

	TRB ->( dbGotop() )
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0026) From 9,0 To 30,56 OF oMainWnd //"Disponibilidades"
	@2,.8 Say OemToAnsi(STR0027) //"Bancos : "
	@2, 7 Say oSalBancos VAR nBancos Picture "@E 99,999,999,999.99" SIZE 50,10
	@2,18 Say OemToAnsi(STR0028) //"Caixas : "
	@2,22 Say oSalCaixas VAR nCaixas Picture "@E 999,999,999.99" SIZE 50,10
	oMark 		:= MsSelect():New("TRB","OK","",aCampos2,@lInverte,@cMarca,{40,2,140,220})
	oMark:bMark := {| | BancDisplay(cMarca,lInverte,oSalBancos,oSalCaixas,oDlg)}
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End()},{|| nOpca := 2,oDlg:End()})	CENTERED

Endif
TRB->(dbCloseArea())
fErase( cArqTrab + GetDBExtension() )
fErase( cArqTrab + OrdBagExt() )

dbSelectArea("SA6")

Return nOpca

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fc020Array³ Autor ³ Valter G. Nogueira Jr ³ Data ³ 16/03/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o array principal para montagem do Browse. 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³Finc020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FC020ARRAY(oFluxo,oVbx,cFilTro,cCarteira)
LOCAL j
LOCAL nDias 	:=dDataAte - dDataBase
LOCAL dDataVenc
LOCAL nEl
Local cNomeArq

cSuf := Str(mv_par02,1)

dDataAte:=dDataBase + mv_par01				//Data Final do Fluxo

cFiltro := IIF(cFiltro == NIL,"",cFiltro)
cCarteira := IIF(cCarteira == NIL,"",cCarteira)

ProcRegua(SE1->(RecCount())+SE2->(RecCount())+SEH->(RecCount())+SC6->(RecCount())+SC7->(RecCount()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso exista filtro, ser  necess rio recalcular os valores em atraso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cFiltro)
	fc020Vencidos(cFiltro,.F.,cCarteira)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ler carteira de Pedidos de Venda e Compra 						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF Len(aVendas) == 0 //so a primeira vez
	If mv_par04 == 1
		fc020Venda()
		IncProc()
	End
End
IF Len(aCompras) == 0
	If mv_par05 == 1
		fc020Compra(,,,mv_par02)
		IncProc()
	End
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe programa externo - importacoes					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File("AVFLUXO.EXE")
	cNomeArq:=CriaTrab(Nil,.F.)
	WaitRun("AVFLUXO.EXE " + cNomeArq, 1)
	FC020AVFluxo(cNomeArq)					// Cria array para exibir no fluxo
Endif

aContas := {}

For j:=1 To nDias
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a pagar pela data de Vencimento 						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dDataVenc := dDataBase+j-1
	Aadd(aContas,{dDataVenc,0,0,0 })
	dbSelectArea("SE2")
	If mv_par03 == 2 .and. nRegs > 1
		SE2->(dbSeek(DtoS(dDataVenc),.T.))
	Else
		SE2->(dbSetOrder(3))
		SE2->(dbSeek(cFilial+DtoS(dDataVenc),.T.))
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma todos titulos a pagar com o mesmo vencimento 				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ! SE2->(EOF()) .And. SE2->E2_VENCREA == dDataVenc

		If mv_par03 == 1 .and. SE2->E2_FILIAL != cFilial
			Exit
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCarteira == "P" .and. !Empty(cFiltro).and.!(&cFiltro)
			dbSkip()
			Loop
		Endif
		If SE2->E2_TIPO $ MVPAGANT
			SE2->(dbSkip())
			Loop
		End

		IF SE2->E2_SALDO == 0
			SE2->(dbSkip())
			Loop
		End

		If SE2->E2_FLUXO == "N"
			dbSkip()
			Loop
		End

		nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,SE2->E2_VENCREA)

		If SE2->E2_TIPO $ MVABATIM .or. SE2->E2_TIPO $ MV_CPNEG
			aContas[j][2] -= nSaldo
		Else
			aContas[j][2] += nSaldo
		End
		SE2->(dbSkip())
	End
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe emprestimo a pagar no dia						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEH")
	If mv_par03 == 2 .and. nRegs > 1
		SEH->(dbSeek("A"))
	Else
		SEH->(dbSetOrder(2))
		SEH->(dbSeek(xFilial("SEH")+"A"))
	EndIf

	While ( !SEH->(Eof()) .And.;
			If(MV_PAR03==1,xFilial("SEH")==SEH->EH_FILIAL,.T.) .And.;
			SEH->EH_STATUS == "A" )
		If ( SEH->EH_APLEMP == "EMP" )
			If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
				nValJuros := xMoeda(SEH->EH_SALDO,SEH->EH_MOEDA,1)
			Else
				nValjuros := 0
			EndIf
			If ( (Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc) )
				aValAplic := Fa171Calc(dDataVenc,,,,,,,,MV_PAR03==1)
				If Len(aValAplic) > 0	
					nValJuros += aValAplic[2,2]
				Endif	
			EndIf
			IF mv_par02 == 1
				aContas[j][2] += nValJuros
			Else
				dbSelectArea("SM2")
				HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
				aContas[j][2] += nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIf
		EndIf
		dbSelectArea("SEH")
		SEH->(dbSkip( ) )
	EndDo
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma Contas a receber pela data de Vencimento				  	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")	
	If mv_par03 == 2 .and. nRegs > 1
		SE1->(dbSeek(DTOS(dDataVenc) ,.T.))
	Else
		SE1->(dbSetOrder( 7 ))
		SE1->(dbSeek(cFilial+DtoS(dDataVenc),.T.))
	Endif

	While ! SE1->(EOF()) .and. SE1->E1_VENCREA == dDataVenc
		If mv_par03 == 1 .and. cFilial != SE1->E1_FILIAL
			Exit
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCarteira == "R" .and. !Empty(cFiltro).and.!(&cFiltro)
			dbSkip()
			Loop
		Endif
		If SE1->E1_TIPO $ MVRECANT .OR. SE1->E1_TIPO $ MVIRF
			SE1->(dbSkip())
			Loop
		EndIf

		If SE1->E1_SALDO == 0
			dbSkip()
			Loop
		End

		IF SE1->E1_FLUXO == "N"
			dbSkip()
			Loop
		End

		IF SE1->E1_SITUACA != "2" .And. SE1->E1_SITUACA != "7"
			IF SE1->E1_TIPO $ MVABATIM .or. SE1->E1_TIPO $ MV_CRNEG
				aContas[j][3] -= xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.))
			Else
				aContas[j][3] += xMoeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),SE1->E1_MOEDA,mv_par02,DataValida(SE1->E1_VENCTO,.T.))
			EndIF
		End
		SE1->(dbSkip())
	End
	IncProc()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe emprestimo a pagar no dia						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SEH")
	If ( MV_PAR03 == 2 .and. nRegs > 1 )
		SEH->(dbSeek("A"))
	Else
		SEH->(dbSetOrder(2))
		SEH->(dbSeek(xFilial("SEH")+"A"))
	EndIf
	While (!SEH->(Eof()) .And.;
			If(MV_PAR03==1,xFilial("SEH")==SEH->EH_FILIAL,.T.) .And.;
			SEH->EH_STATUS=="A" )
		IF ( SEH->EH_APLEMP != "EMP" )
			If ( Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc )
				nValJuros := SEH->EH_SALDO
			Else
				nValjuros := 0
			EndIf
			If ( (Empty(SEH->EH_DATARES) .And. J==1 ) .Or.;
					( SEH->EH_DATARES == dDataVenc) )
				aValAplic := Fa171Calc(dDataVenc,,,,,,,,MV_PAR03==1)
				If Len(aValAplic) > 0
					nValJuros += aValAplic[5]-aValAplic[2]-aValAplic[3]-aValAplic[4]
				Endif	
			EndIf
			If ( MV_PAR02 == 1 )
				aContas[j][3] += nValJuros
			Else
				dbSelectArea("SM2")
				HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
				aContas[j][3] += nValJuros/&('SM2->M2_MOEDA'+cSuf)
			EndIf
		EndIf
		dbSelectArea("SEH")
		dbSkip()
	EndDo
	INCPROC()

	nEl := 0
	IF Len(aVendas)>0
		nEl := Ascan(adVendas,dDataVenc)
	End
	IF nEl != 0 .and. mv_par04 == 1
		aContas[j][3]+= aVendas[nEl][2]
	Endif

	nEl := 0
	IF Len(aCompras) > 0
		nEl := Ascan(adCompras,dDataVenc)
	End

	IF nEl != 0 .and. mv_par05 == 1
		aContas[j][2] += aCompras[nEl][2]
	Endif

	nEl := 0
	IF Len(aAvfluxo) > 0
		nEl := Ascan(aAvFluxo,{|x| x[1] == dDataVenc})
	End
	IF nEl != 0 .and. mv_par05 == 1
		IF mv_par02 == 1
			aContas[j][2] += aAvFluxo[nEl][2]
		Else
			dbSelectArea("SM2")
			HelpMoeda(mv_par02,dDataVenc,"NOTAXAS")
			aContas[j][2] += aAvFluxo[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
		End
	End

Next j

if oFluxo != nil
	SetGraph(oVbx)
	oFluxo:SetArray(aContas)
	If (Len(aContas) < 1)
		Help(" ", 1, "FC020DIAS")
		Return(.F.)
	EndIf
	oFluxo:bLine	:= { || {DtoC(aContas[oFluxo:nAt,1]),;
		AjustRIGHT(aContas[oFluxo:nAt,2]),;
		AjustRIGHT(aContas[oFluxo:nAt,3]),;
		AjustRIGHT(aContas[oFluxo:nAt,4]) } }
	#IFNDEF PROTHEUS
		InValidateRect(oFluxo:hWnd,.t.)
		oFluxo:BeginPaint()
		oFluxo:Paint()
		oFluxo:EndPaint()
	#ENDIF
	oFluxo:Refresh()
End
fc020Saldo()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fc020Saldo³ Autor ³ Wagner Xavier			  ³ Data ³ 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta colunas de Disponibilidades								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fc020Saldo()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FC020SALDO()
Local j
nDisponivel := (nBancos + nCaixas + nAtrReceber - nAtrPagar - nComissoes) // Saldo Inicial
For j := 1 To Len(aContas)
	nDisponivel := nDisponivel-aContas[j][2]+aContas[j][3]
	aContas[j][4] := nDisponivel
Next j
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fc020Tools³ Autor ³ Ary Medeiros 			  ³ Data ³ 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o ToolBar na Tela 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020TOOLS(oDlg,oVbx,oSimul,oFluxo)
Local oBar

DEFINE BUTTONBAR oBar SIZE 25,25 3D OF oDlg

DEFINE BUTTON RESOURCE "FINAL"       OF oBar GROUP ACTION oDlg:End() TOOLTIP OemToAnsi(STR0040)                               //"Sair"
DEFINE BUTTON RESOURCE "PARAMETROS"  OF oBar GROUP ACTION oFluxo:SetFocus(),FC020Pergunte(oSimul,oFluxo,oVbx) TOOLTIP OemToAnsi(STR0041)        //"Parƒmetros..."
DEFINE BUTTON RESOURCE "FILTRO"      OF oBar ACTION oFluxo:SetFocus(),FC020FILTRO(oSimul,oFluxo,oVbx) TOOLTIP OemToAnsi(STR0042)                //"Filtro..."
DEFINE BUTTON RESOURCE "SIMULACAO"   OF oBar ACTION oFluxo:SetFocus(),FC020SIMUL(oSimul,oFluxo,oVbx) TOOLTIP OemToAnsi(STR0043)                 //"Simula‡„o..."
DEFINE BUTTON RESOURCE "ANALITICO"   OF oBar ACTION oFluxo:SetFocus(),FC020ANA( oFluxo ) TOOLTIP OemToAnsi(STR0044)                             //"Anal¡tico..."
DEFINE BUTTON RESOURCE "IMPRESSAO"   OF oBar GROUP ACTION oFluxo:SetFocus(),FC020PFLUX() TOOLTIP OemToAnsi(STR0045)                             //"Impress„o..."

DEFINE BUTTON RESOURCE "LINE"  OF oBar GROUP ;
	ACTION 	GRF_ChartType(oVbx,1),;
	GRF_FixedGap(oVbx,36) ;
	TOOLTIP OemToAnsi(STR0046)			//"Gr fico de Linha"
DEFINE BUTTON RESOURCE "BAR" OF oBar ;
	ACTION 	GRF_ChartType(oVbx,2),;
	GRF_FixedGap(oVbx,20) ;
	TOOLTIP OemToAnsi(STR0047)			//"Gr fico de Barras"
DEFINE BUTTON RESOURCE "AREA"        OF oBar ;
	ACTION 	GRF_ChartType(oVbx,6),;
	GRF_FixedGap(oVbx,36) ;
	TOOLTIP OemToAnsi(STR0048)			//"Gr fico de Area"
DEFINE BUTTON RESOURCE "GRAF2D"      OF oBar GROUP ;
	ACTION 	GRF_Chart3D(oVbx,.f.) ;
	TOOLTIP OemToAnsi(STR0049)			//"Gr ficos Bidimensionais"
DEFINE BUTTON RESOURCE "GRAF3D"      OF oBar ;
	ACTION 	GRF_Chart3D(oVbx,.t.) ;
	TOOLTIP OemToAnsi(STR0050)			//"Gr ficos Tridimensionais"

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ SetGraph ³ Autor ³ Ary Medeiros			  ³ Data ³			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa dados do Gr fico										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SETGRAPH(oVbx)
Local i, nMaxValor := 0, nEscala

*** Recurso n„o utilizado...?!
*** VBXArrayAT(oVbx:hCtl,15,1,nMakeLong(1,Len(aContas)))

/*
------------ Chamadas condensadas na GRF_InitData() ------------
VBXArrayAT(oVbx:hCtl,15,1,1)
VBXArrayAT(oVbx:hCtl,15,3,2)
VBXArrayAT(oVbx:hCtl,15,5,1)
oVbx:Style 		:= nDbl2Flt(2013262335)
oVbx:Decimals	:= 2
oVbx:ThisSerie := 0 // *** DESNECESSARIO ***
-------------------------------------------------------------------
*/

GRF_InitData(oVbx,1,2,1,nDbl2Flt(2013262335),2)

CursorWait()

For i:= 0 to Len(aContas)-1
	If ABS(aContas[i+1,4]) > nMaxValor
		nMaxValor=ABS(aContas[i+1,4])
	EndIf
Next i

nEscala := if(nMaxValor >= 1000000000000, 1000000000,;
           if(nMaxValor >= 1000000000, 1000000,;
           if(nMaxValor >= 1000000, 1000, 1)))

For i:= 0 to Len(aContas)-1
	GRF_SetData(oVbx,;					            // Objeto
		0,;											// Serie
		i,;											// Ponto (Coluna)
		nDbl2Flt(aContas[i+1,4]/nEscala),;	    // Altura da Coluna
		Substr(DTOC(aContas[i+1,1]),1,5))	        // Caption da Coluna
Next i

Cursorarrow()

/*
---------------- Chamadas condensadas na GRF_EndData() ------------
VBXArrayAT(nHandle,26,3,nDbl2Flt(nEscala))
VBXArrayAT(nHandle,16,1,0)
VBXArrayAT(nHandle,16,3,0)
VBXArrayAT(nHandle,16,5,0)
-------------------------------------------------------------------
*/

GRF_EndData(oVbx,nDbl2Flt(nEscala),0,0,0)

Return nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FC020SIMUL³ Autor ³ Vinicius Barreira 	  ³ Data ³ 15/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ BottomMenu de ferramentas para simula‡ao. 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FC020SIMUL(oSimul,oFluxo,oVbx)
Local oDlg

DEFINE MSDIALOG oDlg FROM 42,1 TO 316,154 TITLE OemToAnsi(STR0051) PIXEL //"Simula‡”es"

@ 003, 04 TO 085, 72 LABEL OemToAnsi(STR0052) OF oDlg PIXEL //"Fluxo"
@ 093, 04 TO 135, 73 LABEL OemToAnsi(STR0053) OF oDlg PIXEL //"Disco"
@ 013, 17 BUTTON OemToAnsi(STR0054) SIZE 44, 11 OF oDlg PIXEL Action ( FC020EDITA(oSimul,oFluxo,oVbx,"I" ) ,oDlg:End() ) Font oDlg:oFont // "&Inclui"
@ 027, 17 BUTTON OemToAnsi(STR0055) SIZE 44, 11 OF oDlg PIXEL Action ( FC020EDITA(oSimul,oFluxo,oVbx,"A" ) ,oDlg:End() ) Font oDlg:oFont // "&Altera"
@ 041, 17 BUTTON OemToAnsi(STR0056) SIZE 44, 11 OF oDlg PIXEL Action ( FC020EDITA(oSimul,oFluxo,oVbx,"E" ) ,oDlg:End() ) Font oDlg:oFont // "&Exclui"
@ 055, 17 BUTTON OemToAnsi(STR0057) SIZE 44, 11 OF oDlg PIXEL Action ( FC020PSIMU(oSimul,oFluxo,oVbx	  ) ,oDlg:End() ) Font oDlg:oFont // "Im&Prime"
@ 069, 17 BUTTON OemToAnsi(STR0058) SIZE 44, 11 OF oDlg PIXEL Action ( FC020NOVA( oSimul,oFluxo,oVbx	  ) ,oDlg:End() ) Font oDlg:oFont // "&Nova"
@ 102, 17 BUTTON OemToAnsi(STR0059) SIZE 44, 11 OF oDlg PIXEL Action ( FC020SALVA(oSimul,oFluxo,oVbx	  ) ,oDlg:End() ) Font oDlg:oFont // "&Grava"
@ 117, 17 BUTTON OemToAnsi(STR0060) SIZE 44, 11 OF oDlg PIXEL Action ( FC020REST( oSimul,oFluxo,oVbx	  ) ,oDlg:End() ) Font oDlg:oFont // "&Restaura"

ACTIVATE MSDIALOG oDlg Centered
Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020INCLUI³ Autor ³ Vinicius Barreira 	  ³ Data ³ 16/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ InclusÆo de simula‡äes												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020EDITA(oSimul,oFluxo,oVbx,cParametro)
Local oDlg
Local nValue	 := 1
Local nOpc		 := 0
Local dDtOrig   := Ctod("")
Local dData 	 := dDataBase
Local nValor	 := 0
Local cHistorico:= space( 20 )
Local oRad
Local nElem 	 := 0
Local cTitulo	:= OemToAnsi(STR0061) //"Inclus„o"
Local lEdita	 := .T.
Local nValOrig := 0
Local nTipoOrig := 0
Local aTemp 	 := {}
Local nLaco 	 := 0
Local nFocus	 := GetFocus()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ NÆo inclui ou altera quando o array de simula‡Æo estiver vazio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( aSimul[1,1] ) .and. cParametro $ "AE"
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for altera‡Æo ou exclusÆo, lˆ do array.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( cParametro $ "AE" )
	dData		:= aSimul[ oSimul:nAt , 1 ]
	dDtOrig    := aSimul[ oSimul:nAt , 1 ]			
	nValor	:= aSimul[ oSimul:nAt , 2 ]
	nValOrig := nValor := aSimul[ oSimul:nAt , 2 ]
	nValue	:= IIf( aSimul[ oSimul:nAt , 3 ] == "Receit" , 1 , 2 )
	nTipoOrig	:= IIf( aSimul[ oSimul:nAt , 3 ] == "Receit" , 1 , 2 )
	cHistorico := aSimul[ oSimul:nAt , 4 ]
	cTitulo := IIf( cParametro == "A",OemToAnsi(STR0062) , OemToAnsi(STR0063) ) //"Altera‡„o"###"Exclus„o"
	lEdita	:= Iif( cParametro == "A", .T. , .F. )
Endif

cTitulo += OemToansi(STR0064) //" de Simula‡”es "

DEFINE MSDIALOG oDlg FROM 67,1 TO 271,314 TITLE cTitulo PIXEL
@ 03, 04 TO 55, 150 LABEL OemToAnsi(STR0065) OF oDlg PIXEL //"Dados"
@ 62, 04 TO 98, 071 LABEL OemToAnsi(STR0066) OF oDlg PIXEL //"Tipo"
@ 16, 11 SAY OemToAnsi(STR0067)	SIZE 53, 07 OF oDlg PIXEL //"Data"
@ 29, 11 SAY OemToAnsi(STR0068)	SIZE 53, 07 OF oDlg PIXEL //"Valor"
@ 42, 11 SAY OemToAnsi(STR0069)	SIZE 53, 07 OF oDlg PIXEL //"Hist¢rico"
@ 13, 73 MSGET dData 			 SIZE 39, 10 OF oDlg PIXEL ;
	Valid dData >= dDataBase .And. dData <= dDataAte - 1 When lEdita
@ 26, 73 MSGET nValor			 SIZE 55, 10 OF oDlg PIXEL Pict "@E 99999,999,999.99" When lEdita
@ 40, 73 MSGET cHistorico		 SIZE 61, 10 OF oDlg PIXEL When lEdita
@ 71, 11 RADIO oRad VAR nValue 3D SIZE 35, 10 PROMPT OemToAnsi(STR0070) ,OemToAnsi(STR0071) OF oDlg PIXEL When lEdita //"Receitas"###"Despesas"

DEFINE SBUTTON FROM 73, 086 TYPE 1 ENABLE OF oDlg Action (nOpc:=1,oDlg:End())
DEFINE SBUTTON FROM 73, 118 TYPE 2 ENABLE OF oDlg Action (nopc:=0,oDlg:End())

ACTIVATE MSDIALOG oDlg Centered

If nOpc == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for inclusÆo, procura um espa‡o ou		³
	//³ abre uma linha nova no array.					³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cParametro == "I"
		If Len( aSimul ) == 1
			If Empty( aSimul[1,1] )
				nPointer := 1
			Else
				Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
				nPointer := 2
			Endif
		Else
			Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
			nPointer := Len( aSimul )
		Endif
		oSimul:SetArray(aSimul)
		oSimul:bLine	 := { || {DtoC(aSimul[oSimul:nAt,1]), ;
			xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
			aSimul[oSimul:nAt,3] ,;
			aSimul[oSimul:nAt,4] } }
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se for altera‡Æo ou exclusÆo, subtrai o valor do fluxo 	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf cParametro $ "AE"
		nPointer := oSimul:nAt
		nElem := dDtOrig-dDataBase+1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Vˆ pelo tipo original para gravar depois com a altera‡Æo de tipo	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF nTipoOrig == 1
			aContas[nElem][3] -= nValorig
		Else
			aContas[nElem][2] -= nValorig
		End
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Se for inclusÆo ou altera‡Æo lan‡a o valor no fluxo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cParametro $ "IA"
		aSimul[ nPointer,1 ] := dData
		aSimul[ nPointer,2 ] := nValor
		aSimul[ nPointer,3 ] := Iif( nValue == 1, "Receit" , "Despes" )
		aSimul[ nPointer,4 ] := cHistorico

		nElem := dData-dDataBase+1
		IF nValue == 1
			aContas[nElem][3] += nValor
		Else
			aContas[nElem][2] += nValor
		End
		aSort( aSimul,,, {|a,b| a[1] < b[1] })
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se for exclusÆo, remove fisicamente a linha	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIF cParametro == "E"
		nPointer := oSimul:nAt
		aTemp := aClone( aSimul )
		aSimul := {}
		For nlaco := 1 to Len( aTemp )
			If nlaco # nPointer .And. !Empty(aTemp[nLaco,1])
				aadd( aSimul,{ aTemp[nLaco,1] , aTemp[nLaco,2] , aTemp[nlaco,3] , aTemp[nlaco,4] } )
			Endif
		EndFor
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se o array da simula‡Æo estiver zerado, cria uma linha em branco para ³
		//³  que o listbox possa funcionar. 														³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len( aSimul ) == 0
			Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
		Endif			
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os list-boxes e o	³
	//³ grafico.						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSimul:SetArray( aSimul )
	oSimul:bLine	:= { || {DtoC(aSimul[oSimul:nAt,1]), ;
		xPadR(Transform(aSimul[oSimul:nAt,2],"@E 999999,999,999.99"),70), ;
		aSimul[oSimul:nAt,3] ,;
		aSimul[oSimul:nAt,4]  } }
	fc020Saldo()
	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
Endif
SetFocus(nFocus)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020REST  ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 16/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Restaura 	simula‡äes do disco. 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020REST( oSimul,oFluxo,oVbx )
Local cFile 	:= ""
Local xBuffer := ""
Local nLaco 	:= 0
Local nLaco2	:= 0
Local dData 	:= Ctod("")
Local nValor	:= 0
Local cTipo 	:= ""
Local cHistor := ""

cFile := cGetFile(OemToAnsi(STR0072) , OemToAnsi(STR0073)) //"Simula‡„o | *.sim"###"SELECIONE SIMULA€O"
If !Empty( cFile )
	If File( cFile )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Se j  houver uma simula‡…o em mem¢ria, pergunta se ³
		//³  haver  sobreposi‡Æo.										³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF !Empty( aSimul[1,1] )
			IF MsgYesNo( OemToAnsi(STR0074) , OemToAnsi(STR0075)) //"Salva Simula‡„o Anterior ?"###"Existe Simula‡„o !"
				FC020SALVA( oSimul,oFluxo,oVbx )
			Endif
			For nLaco := 1 to Len( aSimul )
				For nlaco2 := 1 to Len( aContas )
					If aContas[nLaco2,1] == aSimul[nLaco,1]
						IF Left( aSimul[nLaco,3], 1 ) == "D"
							aContas[nLaco2][2] -= aSimul[nlaco,2]
						Else
							aContas[nLaco2][3] -= aSimul[nLaco,2]
						EndIf
					Endif
				EndFor
			EndFor
		Endif

		aSimul := {  { Ctod("") , 0 , space(6) , space(20) }    }
		oSimul:SetArray(aSimul)
		oSimul:bLine	 := { || {DtoC(aSimul[oSimul:nAt,1]), ;
			xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
			aSimul[oSimul:nAt,3] ,;
			aSimul[oSimul:nAt,4] } }


		nHdl:=FOPEN(cFile,0+64)
		nLidos:=0
		FSEEK(nHdl,0,0)
		nTamArq:=FSEEK(nHdl,0,2)
		FSEEK(nHdl,0,0)
		While nLidos < nTamArq
			xBuffer:=Space(45)
			FREAD(nHdl,@xBuffer,45)
			dData 	:= ctod( Subst( xBuffer,01,08),"ddmmyy" )
			nValor	:= val( Subst( xBuffer,09,09) )
			cTipo 	:= Subst( xBuffer,19,06 )
			cHistor := Subst( xBuffer,25,20 )
			cSimMoeda:= Subst( xBuffer,45,01 )

			If ( dData >= dDataBase .And. dData <= dDataBase+MV_PAR01 )
				If Len( aSimul ) == 1
					If Empty( aSimul[1,1] )
						nPointer := 1
					Else
						Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
						nPointer := 2
					Endif
				Else
					Aadd( aSimul, { Ctod("") , 0 , space(6) , space(20) } )
					nPointer := Len( aSimul )
				Endif
				oSimul:SetArray( aSimul )
				aSimul[nPointer,1] := dData
				aSimul[nPointer,2] := xMoeda( nValor , Int(Val(cSimMoeda)) , mv_par02 )
				aSimul[nPointer,3] := cTipo
				aSimul[nPointer,4] := cHistor
			EndIf	

			nLidos += 45
		EndDo
		FCLOSE(nHdl)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se Houver conte£do, atualiza os saldos	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len( aSimul ) == 0
			aSimul := { 	{ Ctod("") , 0 , space(6) , space(20) }    }
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Procura coincidencias de datas entre os arrays do 			³
			//³ fluxo e da simula‡Æo. Em ambas a data est  na primeira		³
			//³ coluna. 																	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nLaco := 1 to Len( aSimul )
				For nlaco2 := 1 to Len( aContas )
					If aContas[nLaco2,1] == aSimul[nLaco,1]
						IF Left( aSimul[nLaco,3], 1 ) == "D"
							aContas[nLaco2][2] += aSimul[nlaco,2]
						Else
							aContas[nLaco2][3] += aSimul[nLaco,2]
						EndIf
					Endif
				EndFor
			EndFor
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os list-boxes e o	 ³
		//³ grafico.							³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSimul:SetArray( aSimul )
		oSimul:bLine	 := { || {DtoC(aSimul[oSimul:nAt,1]), ;
			xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
			aSimul[oSimul:nAt,3] ,;
			aSimul[oSimul:nAt,4] } }
		fc020Saldo()
		oSimul:Refresh(.f.)
		oFluxo:Refresh(.f.)
		SetGraph(oVbx)
	Endif
Endif

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020SALVA ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 16/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Salva 	simula‡äes do disco. 				       		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020SALVA( oSimul,oFluxo,oVbx )
LOCAL cArquivo := space(8)
LOCAL nLaco := 0
LOCAL nHdl	:= 0

If Empty( aSimul[1,1] )
	Return Nil
Endif

cArquivo := cGetFile(OemToAnsi(STR0072) , OemToAnsi(STR0077)) //"Simula‡„o | *.sim"###"INFORME SIMULA€O"

If !Empty( cArquivo ) .and. Left( Alltrim( cArquivo ) ,1) # "*"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Verifica se o arquivo j  existe e pergunta se   ³
	//³	quer sobrepor. 										   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArquivo := Alltrim( cArquivo )

	If Upper(Right(cArquivo,4)) # ".SIM"
		cArquivo += ".SIM"
	Endif

	IF File(cArquivo)
		IF !MsgYesNo( OemToAnsi(STR0078) + cArquivo + "?" , OemToAnsi(STR0079) ) //"Sobregrava "###"Arquivo J  Existe !"
			Return Nil
		Endif
	Endif

	nHdl:=MSFCREATE(cArquivo,0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ao se gravar o arquivo de simula‡Æo, desligo a op‡Æo de ano³
	//³	com 4 digitos para que uma simula‡Æo possa ser restaurada³
	//³	por qualquer usu rio, utilizando ele 2 ou 4 digitos/ano  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF Len(DTOC(dDataBase)) > 8
		SET CENTURY OFF
	Endif
	For nLaco := 1 to Len( aSimul )
		cCampo := dtoc(aSimul[nLaco,1]) + Str(aSimul[nLaco,2],10,2) + ;
			aSimul[nLaco,3] + aSimul[nLaco,4] + Str(mv_par02,1,0)
		Fwrite( nHdl,cCampo,Len(cCampo) )
	Next
	FCLOSE(nHdl)
	IF Len(DTOC(dDataBase)) > 8
		SET CENTURY ON
	Endif

Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020NOVA  ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 16/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reseta simula‡äes da mem¢ria. 				   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020NOVA( oSimul,oFluxo,oVbx )
Local nLaco := 0
Local nElem := 0
If Empty( aSimul[1,1] )
	Return Nil
Endif

IF MsgYesNo( OemToAnsi(STR0080)	,	OemToAnsi(STR0081) ) //"Confirma ?"###"Nova Simula‡„o"
	For nLaco := 1 to Len( aSimul )
		nElem := aSimul[nLaco,1]-dDataBase+1
		IF Left( aSimul[nLaco,3],1) == "D"
			aContas[nElem][2] -= aSimul[nLaco,2]
		Else
			aContas[nElem][3] -= aSimul[nLaco,2]
		End
	EndFor
	aSimul := {	{ Ctod("") , 0 , space(6) , space(20) }    }
	oSimul:SetArray(aSimul)
	oSimul:bLine	:= { || {DtoC(aSimul[oSimul:nAt,1]), ;
		xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
		aSimul[oSimul:nAt,3] ,;
		aSimul[oSimul:nAt,4]  } }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os list-boxes e o	³
	//³ grafico.						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	fc020Saldo()
	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
Endif

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020PSIMU ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 18/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Simula‡ao da mem¢ria.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020PSIMU()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1 := OemToAnsi(STR0082) //"Este programa ir  imprimir a simula‡„o atualmente em"
Local cDesc2 := OemToAnsi(STR0083) //"uso."
Local cDesc3 := ""
Local cString:= "SE1"

Private aLinha :={}
Private aReturn:={OemToAnsi(STR0084),1,OemToAnsi(STR0085) ,1,2,1,"",1}//"Zebrado"###"Administracao"
//Private cPerg  :=""
Private cabec1,cabec2,nLastKey:=0,titulo,wnrel,tamanho:="P"
Private nomeprog :="FINC020"

If Empty( aSimul[1,1] )
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo:= OemToAnsi(STR0086) //"Simulacao do Fluxo de Caixa"
cabec1:= OemToAnsi(STR0087) //"Data               Valor  Tipo   Observacao"
cabec2:= ""

wnrel:="FINC020"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| FC020PSIOK(@lEnd,wnRel,cString)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020PSIOK ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 18/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a Simula‡ao da mem¢ria.								     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FC020PSIOK(lEnd,wnRel,cString )
Local nLaco := 0
Local nTotReceitas := 0
Local nTotDespesas := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt  := Space(10)
cbcont := 00
li  := 80
m_pag  := 01


SetRegua( Len( aSimul ) )

For nLaco := 1 to Len( aSimul )

	IF lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0088) //"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	EndIF

	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIF

	IncRegua()

	@li,00 PSay aSimul[ nLaco,1 ]
	@Prow(),Pcol() + 2 PSay aSimul[ nLaco,2 ] Picture TM(aSimul[ nLaco,2 ],18)
	@Prow(),Pcol() + 2 PSay aSimul[ nLaco,3 ]
	@Prow(),Pcol() + 2 PSay aSimul[ nLaco,4 ]
	li ++

	If Left( aSimul[nLaco,3] , 1 ) == "R"
		nTotReceitas += aSimul[ nLaco,2 ]
	Else
		nTotDespesas += aSimul[ nLaco,2 ]
	Endif
EndFor

@li++,00 PSay Repl("-",80)
@li++,00 PSay OemToAnsi(STR0089) 
@Prow(),PCol()+2 PSay nTotReceitas Picture TM(nTotReceitas,18) //"Total de Receitas : "
@li++,00 PSay OemToAnsi(STR0090) 
@prow(),PCol()+2 PSay nTotDespesas Picture TM(nTotDespesas,18) //"Total de Despesas : "
@li++,00 PSay Repl("-",80)

roda(cbcont,cbtxt)

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020PFLUX ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 18/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o Fluxo de Caixa											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020PFLUX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1 :=OemToAnsi(STR0091) //"Este programa ir  imprimir o Fluxo de Caixa."
Local cDesc2 :=""
Local cDesc3 :=""
Local cString:="SE1"

Private aLinha :={}
Private aReturn:={OemToAnsi(STR0084),1,OemToAnsi(STR0085),1,2,1,"",1} //"Zebrado"###"Administracao"
//Private cPerg  :=""
Private cabec1,cabec2,nLastKey:=0,titulo,wnrel,tamanho:="P"
Private nomeprog :="FINC020"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo:= OemToAnsi(STR0092)// "Fluxo de Caixa"
cabec1:= OemToAnsi(STR0093)// "Data             A Pagar       A Receber      Disponivel"
cabec2:= ""

wnrel:="FINC020"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| FC020PFLOK(@lEnd,wnRel,cString)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020PFLOK ³ Autor ³ Vinicius Barreira 	  ³ Data ³ 18/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o Fluxo de Caixa.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FC020PFLOK(lEnd,wnRel,cString )
Local nLaco := 0
Local nTotReceitas := 0
Local nTotDespesas := 0
Local nDisponivel  := 0
Local cBancoCx		 := GetMV("MV_CARTEIR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt  := Space(10)
cbcont := 00
li  := 80
m_pag  := 01

SetRegua( Len( aContas ) )

If mv_par08 == 1
	For nLaco := 1 To Len(aBancos)
		If ( aBancos[nLaco,3] != 0 )
			If ( li > 58 )
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
			EndIf
			If ( Left( aBancos[nLaco,1] ,2 ) # "CX" .and. !(aBancos[nLaco,1]$cBancoCx))
				li++
				@li, 0 PSAY Substr(aBancos[nLaco,2],1,30)
				@li,62 PSAY aBancos[nLaco,3] Picture TM(aBancos[nLaco,3],18)
			Else
				li++
				@li, 0 PSAY Substr(aBancos[nLaco,2],1,30)
				@li,62 PSAY aBancos[nLaco,3] Picture TM(aBancos[nLaco,3],18)
			Endif	
		EndIf
	Next nLaco
	If ( li > 55 )
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	EndIf
	If ( nBAncos != 0)
		li++
		@li, 0 PSAY OemToAnsi(STR0094) //"Total em Bancos : "
		@li,62 PSAY nBancos	 Picture tm(nBancos,18)
	EndIf
	If ( nCaixas != 0 )
		li++
		@li, 0 PSAY OemToAnsi(STR0095) //"Total em Caixa : "
		@li,62 PSAY nCaixas	 Picture tm(nCaixas,18)
	EndIf
	If ( nBancos != 0 .and. nCaixas != 0 )
		li++
		@li, 0 PSAY OemToAnsi(STR0096) //"Total Disponivel : "
		@li,62 PSAY nBancos+nCaixas	Picture tm(nBancos+nCaixas,18)
		li++
	EndIf
EndIf

nDisponivel := (nBancos+nCaixas)
nDisponivel += (nAtrReceber - nAtrPagar - nComissoes)

li++
For nLaco := 1 to Len( aContas )

	IF lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0088)	//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	EndIF

	IncRegua()

	If li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
	End

	nDisponivel -= aContas[nlaco,2]
	nDisponivel += aContas[nLaco,3]

	If .NOT. Empty( aContas[nLaco,2] ) .OR. .NOT. Empty( aContas[nLaco,3] )
		@li,00 PSay aContas[ nLaco,1 ]
		@Prow(),19 PSay aContas[ nLaco,2 ] picture TM(aContas[ nLaco,2 ],18)
		@Prow(),40 PSay aContas[ nLaco,3 ] picture TM(aContas[ nLaco,3 ],18)
		@Prow(),62 PSay nDisponivel         picture TM(nDisponivel,18)
		li ++
	Endif

	nTotDespesas += aContas[ nLaco,2 ]
	nTotReceitas += aContas[ nLaco,3 ]

EndFor

If li > 55
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,18)
End

@li++,00 PSay Repl("-",80)
@li++,00 PSay OemToAnsi(STR0016) + Transform(nAtrReceber,"@E 999,999,999,999.99") //"Total de Atrasados a Receber : "
@li++,00 PSay OemToAnsi(STR0015) + Transform(nAtrPagar+nComissoes,"@E 999,999,999,999.99")    //"Total de Atrasados a Pagar   : "
@li++,00 PSay OemToAnsi(STR0097) + Transform(nBancos+nCaixas+nAtrReceber-nAtrPagar-nComissoes,"@E 999,999,999,999.99")	//"Disponibilidade   : "
@li++,00 PSay OemToAnsi(STR0098) + Transform(nTotReceitas,"@E 999,999,999,999.99") //"Total A Receber   : "
@li++,00 PSay OemToAnsi(STR0099) + Transform(nTotDespesas,"@E 999,999,999,999.99") //"Total A Pagar     : "
@li++,00 PSay OemToAnsi(STR0100) + Transform(nDisponivel,"@E 999,999,999,999.99")  //"Saldo             : "
@li++,00 PSay Repl("-",80)

roda(cbcont,cbtxt)

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020FILTRO³ Autor ³ Vinicius Barreira 	  ³ Data ³ 18/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a fltragem dos dados do SE1 e do SE2.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020FILTRO(oSimul,oFluxo,oVbx)
Local nOpc := 1
Local oDLg, lOk := .f., cAlias, cFiltra, cCarteira
Local nLaco
Local nlaco2

dDataAte := dDataBase + mv_par01

DEFINE MSDIALOG oDlg FROM 90,11 TO 260,321 TITLE OemToAnsi(STR0101) PIXEL //"Filtro de T¡tulos"

@ 10, 13 TO 53, 142 LABEL OemToAnsi(STR0102) OF oDlg	PIXEL //"Carteira"
@ 24,27 RADIO nOpc PROMPT OemToAnsi(STR0103) ,OemToAnsi(STR0104)SIZE  60,9 OF oDlg PIXEL //"Contas a &Receber"###"Contas a &Pagar"

DEFINE SBUTTON FROM 60,88 TYPE 1 ENABLE OF oDlg ACTION (lOk := .t.,cAlias := if(nOpc=1,"SE1","SE2"), dbSelectArea(cAlias), cFiltra := BuildExpr(cAlias,oDlg ),oDlg:End())
DEFINE SBUTTON FROM 60,115 TYPE 2 ENABLE OF oDlg ACTION ( oDlg:End())

ACTIVATE MSDIALOG oDlg

cCarteira := IIF(cAlias == "SE1","R","P")

if lOk .And. .Not.Empty( cFiltra )
	CursorWait()
	dbSelectArea(cAlias)
	#IFDEF TOP
		IF mv_par03 == 1  // FILIAL
			Set Filter To &cFiltra
		Else
			cKey := IndexKey()
			dbSelectArea(cAlias)
			If cAlias == "SE1"
				Set Filter to
				cArqSE1 := CriaTrab("",.f.)
				IndRegua("SE1",cArqSE1,cKey,cFiltra)
				dbCommit()
				nIndSE1 := RetIndex("SE1") + 1
				dbSetOrder(nIndSE1)
			Endif
			If cAlias == "SE2"
				Set Filter to
				cArqSE2 := CriaTrab("",.f.)
				IndRegua("SE2",cArqSE2,cKey,cFiltra)
				dbCommit()
				nIndSE2 := RetIndex("SE2") + 1
				dbSetOrder(nIndSE2)
			Endif
		Endif	
	#ELSE
		Set Filter To &cFiltra
	#ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criar array para Browse dos totais Diarios						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aContas := {}
	Processa({|lEnd| fc020array(oFluxo,oVbx,cFiltra,cCarteira)})  // Chamada com regua

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procura coincidencias de datas entre os arrays do			³
	//³ fluxo e da simula‡Æo. Em ambas a data est  na primeira 	³
	//³ coluna.																	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLaco := 1 to Len( aSimul )
		For nlaco2 := 1 to Len( aContas )
			If aContas[nLaco2,1] == aSimul[nLaco,1]
				IF Left( aSimul[nLaco,3], 1 ) == "D"
					aContas[nLaco2][2] += aSimul[nlaco,2]
				Else
					aContas[nLaco2][3] += aSimul[nLaco,2]
				EndIf
			Endif
		EndFor
	EndFor

	oFluxo:SetArray(aContas)
	oFluxo:bLine	:= { || {DtoC(aContas[oFluxo:nAt,1]),;
		Transform(aContas[oFluxo:nAt,2],"@E 99999,999,999.99") ,;
		Transform(aContas[oFluxo:nAt,3],"@E 99999,999,999.99") ,;
		Transform(aContas[oFluxo:nAt,4],"@E 99999,999,999.99") } }

	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
	CursorArrow()
Endif

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FC020ANA ³ Autor ³ Vinicius Barreira	  ³ Data ³ 18/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra Tela Analitica do Dia										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FC020ANA()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ Gen‚rico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fc020Ana( oFluxo )
LOCAL dData 	:= ctod("")
LOCAL aReceber := {} , aPagar := {},nReceber := 0,nPagar := 0,nEl  := 0
LOCAL nFocus := GetFocus()
LOCAL oDlg,oLbx1,oLbx2,oCursor, oFont := TFont():New( "Courier New", 6, 0 )
Local nTamCpo := 0

CursorWait()
nPosicao := oFluxo:nAt
dData := aContas[ nPosicao , 1 ]

cSuf := Str(mv_par02,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ler Contas a Receber 													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
If mv_par03 == 2 .and. nRegs > 1
	dbSeek(DTOS(dData))
Else
	dbSetOrder( 7 )
	dbseek(cFilial+DTOS(dData))
Endif

While ! SE1->(Eof()) .and. SE1->E1_VENCREA == dData

	IF mv_par03 == 1 .and. SE1->E1_FILIAL != cFilial
		Exit
	Endif

	If SE1->E1_TIPO $ MVRECANT .OR. SE1->E1_TIPO $ MVIRABT .OR. ;
		SE1->E1_TIPO $ MVCSABT 	.OR. SE1->E1_TIPO $ MVCFABT .OR. ;
		SE1->E1_TIPO $ MVPIABT 

		SE1->(dbSkip())
		Loop
	End

	If SE1->E1_SALDO == 0
		dbSkip()
		Loop
	Endif

	IF SE1->E1_FLUXO == "N"
		dbSkip()
		Loop
	EndIf


	IF SE1->E1_SITUACA != "2" .and. SE1->E1_SITUACA != "7"
		If Len( aReceber ) == 0
			aadd(aReceber, OemToAnsi(STR0105) )//"Prf Tp  Numero PC Emissao  Codigo Cliente            Saldo Receber    "
		Endif
		IF mv_par02 == 1
			AADD(aReceber,SE1->E1_PREFIXO+" "+SE1->E1_TIPO+" "+PADR(SE1->E1_NUM,12)+"  "+;
				SE1->E1_PARCELA+" "+ PADC(DTOC(SE1->E1_EMISSAO),12)+" "+;
				PADL(SE1->E1_CLIENTE,20)+" "+	Subs(SE1->E1_NOMCLI,1,15)+" "+;
				PADR(Transf(Moeda((SE1->E1_SALDO-SE1->E1_IRRF+SE1->E1_SDACRES-SE1->E1_SDDECRE),1,"R",DataValida(SE1->E1_VENCTO,.T.)),"@E 9,999,999,999.99"),17))
		Else
			AADD(aReceber,SE1->E1_PREFIXO+" "+SE1->E1_TIPO+" "+PADL((SE1->E1_NUM+"  "+;
				SE1->E1_PARCELA),14)+"  "+ PADC(DTOC(SE1->E1_EMISSAO),12)+" "+PADL(SE1->E1_CLIENTE,20)+" "+;
				Subs(SE1->E1_NOMCLI,1,15)+" "+;
				PADR(Transf(Moeda((SE1->E1_SALDO-SE1->E1_IRRF+SE1->E1_SDACRES-SE1->E1_SDDECRE),mv_par02,"R",DataValida(SE1->E1_VENCTO,.T.)),"9,999,999,999.99"),17))
		End
		IF SE1->E1_TIPO $ MVABATIM .Or. SE1->E1_TIPO $ MV_CRNEG
			IF mv_par02 == 1
				nReceber -= Moeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),1,"R",DataValida(SE1->E1_VENCTO,.T.))
			Else
				nReceber -= Moeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),mv_par02,"R",DataValida(SE1->E1_VENCTO,.T.))
			End
		Else
			IF mv_par02 == 1
				nReceber += Moeda((SE1->E1_SALDO+SE1->E1_SDACRES-SE1->E1_SDDECRE),1,"R",DataValida(SE1->E1_VENCTO,.T.))
			Else
				nReceber += Moeda((SE1->E1_SALDO-SE1->E1_IRRF+SE1->E1_SDACRES-SE1->E1_SDDECRE),mv_par02,"R",DataValida(SE1->E1_VENCTO,.T.))
			End
		End
	End
	dbSkip()
End

IF Len(aVendas)>0
	nEl := Ascan(adVendas,dData)
End
IF nEl != 0
	AADD(aReceber,OemToAnsi(STR0106) +Space(29)+Transf(aVendas[nEl][2],"@E 9999,999,999.99"))//"Pedidos de Vendas "
	nReceber += aVendas[nEl][2]
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ler Contas a Pagar													  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE2")
SE2->( Dbgotop())
If mv_par03 == 2 .and. nRegs > 1
	SE2->(dbSeek(DTOS(dData)))
Else
	SE2->(dbSetOrder(3))
	SE2->(dbSeek(cFilial+DTOS(dData)))
End

While ! SE2->(Eof()) .And. SE2->E2_VENCREA == dData

	IF mv_par03 == 1 .and. SE2->E2_FILIAL != cFilial
		Exit
	End

	If SE2->E2_TIPO $ MVPAGANT
		SE2->(dbSkip())
		Loop
	EndIf

	IF SE2->E2_SALDO == 0
		SE2->(dbSkip())
		Loop
	End

	If SE2->E2_FLUXO == "N"
		dbSkip()
		Loop
	EndiF

	nSaldo:=xMoeda((SE2->E2_SALDO+SE2->E2_SDACRES-SE2->E2_SDDECRE),SE2->E2_MOEDA,mv_par02,dData)
             

	If Len( aPagar ) == 0
		Aadd( aPagar, OemToAnsi(STR0110) )//"Prf Tp  Numero PC Emissao  Codigo Fornecedor           Saldo Pagar      "
	Endif

  	nTamCpo := TamSx3("E2_NUM")[1]
  	AADD(aPagar,E2_PREFIXO+" "+E2_TIPO+" "+E2_NUM+IIF(Len(E2_NUM)> nTamCpo ," ",Space(nTamCpo))+;
		E2_PARCELA+"  "+DTOC(E2_EMISSAO)+" "+E2_FORNECE+" "+Subs(E2_NOMFOR,1,15)+" "+;
		Transf(nSaldo,"@E 9,999,999,999.99"))
	IF Substr(SE2->E2_TIPO,3,1) = "-" .or. SE2->E2_TIPO $ MV_CPNEG
		nPagar -= nSaldo
	Else
		nPagar += nSaldo
	End
	dbSkip()
End

nEl:=0
IF Len(aCompras)>0
	nEl:=Ascan(adCompras,dData)
End
IF nEl != 0
	IF mv_par02==1
		AADD(aPagar,OemToAnsi(STR0112) +Space(29)+Transf(aCompras[nEl][2],"@E 9999,999,999.99"))//"Pedidos de Compras"
		nPagar+=aCompras[nEl][2]
	Else
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,aCompras[nEl][1],"NOTAXAS")
		AADD(aPagar,OemToAnsi(STR0112) +Space(29)+Transf(aCompras[nEl][2]/&('SM2->M2_MOEDA'+cSuf),"9999,999,999.99")) //"Pedidos de Compras"
		nPagar+=aCompras[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
	End
End

nEl:=0
IF Len(aAvFluxo)>0
	nEl:=Ascan(aAvFluxo,{|x|x[1] == dData})
End
IF nEl != 0
	IF mv_par02==1
		AADD(aPagar,OemToAnsi(STR0114) +Space(29)+Transf(aAvFluxo[nEl][2],"@E 9999,999,999.99")) //"Importacoes"
		nPagar+=aAvFluxo[nEl][2]
	Else
		dbSelectArea("SM2")
		HelpMoeda(mv_par02,aAvFluxo[nEl][1],"NOTAXAS")
		AADD(aAvFluxo,OemToAnsi(STR0114) +Space(29)+Transf(aAvFluxo[nEl][2]/&('SM2->M2_MOEDA'+cSuf),"9999,999,999.99")) //"Importacoes"
		nPagar+=aAvFluxo[nEl][2]/&('SM2->M2_MOEDA'+cSuf)
	End
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche o array com uma linha para que o listbox possa funcionar.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len( aReceber ) == 0
	aReceber := { OemToAnsi(STR0116) } //"Nada a Receber no Dia ! "
Endif
If Len( aPagar ) == 0
	aPagar := { OemToAnsi(STR0117) }//"Nada a Pagar no Dia ! "
Endif
cReceb := aReceber[1]
cPagar := aPagar[1]

DEFINE CURSOR oCursor RESOURCE "LUPA"

DEFINE MSDIALOG oDlg FROM 21,1 TO 350,600 TITLE OemToAnsi(STR0118) + dtoc( dData ) PIXEL of oMainWnd //"Detalhes do Dia"

@ 003, 004 TO 067, 300 LABEL OemToAnsi(STR0119) + Transform( nReceber,"@E 999,999,999.99" ) OF oDlg  PIXEL //"Total A Receber: "
@ 077, 003 TO 141, 300 LABEL OemToAnsi(STR0120) + Transform( nPagar	,"@E 999,999,999.99" ) OF oDlg  PIXEL //"Total A Pagar  : "

@ 014, 008 LISTBOX oLbx1 VAR cReceb ITEMS aReceber SIZE 290, 52 OF oDlg PIXEL ;
	ON DBLCLICK FC020ZOREC(oLbx1,@aReceber) Font oFont
@ 086, 007 LISTBOX oLbx2 VAR cPagar ITEMS aPagar	 SIZE 290, 52 OF oDlg PIXEL ;
	ON DBLCLICK FC020ZOPAG(oLbx2,@aPagar) Font oFont

oLbx1:oCursor := oCursor
oLbx2:oCursor := oCursor

DEFINE SBUTTON FROM 145, 250 TYPE 1 ENABLE OF oDlg Action (oDlg:End())

ACTIVATE MSDIALOG oDlg Centered

oFont:End()
CursorArrow()
SetFocus(nFocus)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020ZOREC³ Autor ³ Vinicius Barreira	  ³ Data ³ 19/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra Detalhe do t¡tulo da tela anal¡tica - A receber.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³FC020ZOREC() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ Gen‚rico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020ZOREC(oLbx2,aReceber)
Local cChave	 := ""
Local nPonteiro := ""

nPonteiro := oLbx2:GetPos()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao d  acesso a visualiza‡Æo, pois o primeiro registro do array ³
//³ apenas ‚ o cabe‡alho.														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPonteiro == 1
	Return Nil
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice do SE1: Filial + Prefixo + Num + Parcela + Tipo	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChave := aReceber[ nPonteiro ]
cChave := Subst( cChave, 1,TamSx3("E1_PREFIXO")[1]) + ;
			 Subst( cChave, 9,TamSx3("E1_NUM")[1])     + ;
			 Subst( cChave,23,TamSx3("E1_PARCELA")[1]) + ;
			 Subst( cChave, 5,TamSx3("E1_TIPO")[1])
	
dbSelectArea("SE1")
If mv_par03 == 2 .and. nRegs > 1
	dbSeek( cChave )
Else
	dbSetOrder( 1 )
	dbseek( cFilial+cChave )
End
If ! SE1->( Eof() )
	cCadastro := OemToAnsi(STR0121) //"Contas a Receber"
	AxVisual("SE1",Recno(),1)
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FC020ZOPAG³ Autor ³ Vinicius Barreira	  ³ Data ³ 19/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra Detalhe do t¡tulo da tela anal¡tica - A Pagar .	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³FC020ZOPAG() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	 ³ Gen‚rico 																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020ZOPAG(oLbx1,aPagar)
Local cChave	 := ""
Local nPonteiro := ""

nPonteiro := oLbx1:GetPos()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao d  acesso a visualiza‡Æo, pois o primeiro registro do array ³
//³ apenas ‚ o cabe‡alho.														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPonteiro == 1
	Return Nil
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indice do SE1: Filial + Prefixo + Num + Parcela + Tipo	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChave := aPagar[ nPonteiro ]
cChave := Subst( cChave, 1, TamSx3("E2_PREFIXO")[1])  +;
			 Subst( cChave, 9, TamSx3("E2_NUM")[1])      +;
			 Subst( cChave,19, TamSx3("E2_PARCELA")[1] ) +;
			 Subst( cChave, 5, TamSx3("E2_TIPO")[1] )
			 			 
dbSelectArea("SE2")
If mv_par03 == 2 .and. nRegs > 1
	dbSeek( cChave )
Else
	dbSetOrder( 1 )
	dbseek( cFilial+cChave )
Endif
If ! SE2->( Eof() )
	cCadastro := OemToAnsi(STR0122) //"Contas a Pagar"
	AxVisual("SE2",Recno(),1)
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustRIGHT³ Autor ³ Vinicius Barreira	  ³ Data ³ 23/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Alinha valores numericos em um list-box.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³BancDisplay																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustRIGHT(nValor)
cReturn := Transform(nValor,"@E 9999,999,999.99")
Return cReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³BancDispla³ Autor ³ Vinicius Barreira	  ³ Data ³ 23/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra a disponibilidade imediata 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³BancDisplay																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BancDisplay( cMarca,lInverte,oSalBancos,oSalCaixas,oDlg )
Local cBancoCx
cBancoCx := GEtMv("MV_CARTEIR")

If ( IsMark("OK",cMarca,lInverte) )
	If ( Left( TRB->BANCO ,2 ) # "CX" .and. !(TRB->BANCO$cBancoCx))
		nBancos += xMoeda( TRB->SALATUA , 1 , mv_par02 )
	Else
		nCaixas += xMoeda( TRB->SALATUA , 1 , mv_par02 )
	Endif
	// O Recno do Arquivo Deve coincidir com o numero da Matriz
	aBancos[TRB->(Recno()),3] += xMoeda( TRB->SALATUA , 1 , mv_par02 )
Else
	If ( Left( TRB->BANCO ,2 ) # "CX" .and. !(TRB->BANCO$cBancoCx))
		nBancos -= xMoeda( TRB->SALATUA , 1 , mv_par02 )
	Else
		nCaixas -= xMoeda( TRB->SALATUA , 1 , mv_par02 )
	EndIf
	// O Recno do Arquivo Deve coincidir com o numero da Matriz
	aBancos[TRB->(Recno()),3] -= xMoeda( TRB->SALATUA , 1 , mv_par02 )
EndIf

oSalBancos:Refresh()
oSalCaixas:Refresh()
oDlg:Refresh()
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³BancDispla³ Autor ³ Vinicius Barreira	  ³ Data ³ 23/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra a disponibilidade imediata 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³BancDisplay																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020Pergunte(oSimul,oFluxo,oVbx)

If Pergunte ( "FIC020",.t. )
	CursorWait()
	/* 	aContas	:= {} */
	aVendas  := {}
	adVendas  := {}
	adCompras	 := {}
	aCompras  := {}
	nDisponivel := 0
	nBancos  := 0
	nCaixas  := 0
	nAtrPagar	 := 0
	nAtrReceber := 0
	nComissoes  := 0

	fc020Inds()
	fc020Vencidos()
	fc020Comis()
	fc020Disp()
	Processa({|lEnd| fc020array(oFluxo,oVbx)})  // Chamada com regua

	aSimul	 := { { Ctod("") , 0 , space(6) , space(20) } }
	oSimul:SetArray( aSimul )
	oSimul:bLine	:= { || {DtoC(aSimul[oSimul:nAt,1]), ;
		xPadR(Transform(aSimul[oSimul:nAt,2],"@E 99999,999,999.99"),70), ;
		aSimul[oSimul:nAt,3] ,;
		aSimul[oSimul:nAt,4]  } }
	oSimul:Refresh(.f.)
	oFluxo:Refresh(.f.)
	SetGraph(oVbx)
End

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FC020AVFLU³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/03/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta array a partir de executavel gerado fora do sistema   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FC020AvFluxo(cNomeArq)

Local cAlias := Alias(), nElem
Local dData, nValTot

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivo gerado pela rotina externa (avfluxo.exe) 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea (.T.,,cNomeArq,"cNomeArq", NIL, .F.)
dbSelectArea("cNomeArq")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³gera matriz  para exibir no fluxo de caixa							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! Eof()
	dData 	:= WKVENCTO
	nValTot := WKVALOR
	nElem := Ascan(aAvFluxo,{|x| x[1] == DataValida(WKVENCTO)})
	If nElem != 0
		aAvFluxo[nElem][2]+=WKVALOR
	Else
		AADD(aAvFluxo,{DataValida(WKVENCTO),WKVALOR})
	EndIf
	dbSkip()
End

dbSelectArea("cNomeArq")
dbCloseArea()
Ferase(cNomeArq+GetDBExtension())          // Elimina arquivos de Trabalho
Ferase(cNomeArq+OrdBagExt())		// Elimina arquivos de Trabalho

dbSelectArea(cAlias)
Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ InitGraph ³ Autor ³ Ary Medeiros			  ³ Data ³ 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o ToolBar na Tela 											  ³±±
±±³          ³                                                            ³±±
±±³Revis„o   ³ Revis„o em 27.05.99 por J£lio Wittwer para chamar fun‡”es  ³±±
±±³          ³ gr ficas gerericas criadas para compatibilizar Advanced    ³±±
±±³          ³ com Protheus.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ FINC020																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function INITGRAPH(oVbx,oDlg)

GRF_ChartType(oVbx,2)
GRF_Chart3D(oVbx,.t.)
GRF_FixedGap(oVbx,36)

/*
----------------------- Chamadas condensadas na GRF_WinSet() ------------
oVbx:TopGap := 20
oVbx:LeftGap := 60
oVbx:BottomGap := 30
oVbx:RightGap := 15
oVbx:Grid := 1
oVbx:WallWidth := 4
oVbx:Style := nDbl2Flt(2013262335)
--------------------------------------------------------------------------
*/

**********************************************************************
* AQUI! Funcao Winset no Protheus seta coordenadas da Janela do gr fico,
* mas no advanced seta propriedades internas do gr fico.
*

#IFNDEF PROTHEUS

	GRF_WinSet(oVbx,20,60,30,15,1,4,nDbl2Flt(2013262335))

#ELSE

	GRF_WinSet(	oVbx,;
		40,;							// nTop
		int(((oDlg:nWidth)/2)+20),;  // nLeft
		int(((oDlg:nHeight)/2)-15),; // nBottom
		int(oDlg:nWidth-20),0,0,0)   // nRight

#ENDIF

Return NIL


#IFNDEF PROTHEUS

	* ----------------------------------------------------------------------------
	* Funcoes Gr ficas compatibilizadas no ADVANCED
	* Uso exclusivo do FINC020.PRW
	*
	* Recebem como primeiro parƒmetro o Objeto oVBX gerado.
	* Apenas compiladas na Vers„o WINDOWS!
	* Para a Vers„o PROTHEUS, as funcoes foram colocadas na MatxFunc.PRX
	* Para uso gen‚rico.
	* ----------------------------------------------------------------------------

	Static Function GRF_ChartType(oHandle,nTipo)
	oHandle:ChartType := nTipo
	Return NIL

	Static Function GRF_FixedGAP(oHandle,nParam)
	oHandle:FixedGAP := nParam
	Return NIL

	Static Function GRF_Chart3D(oHandle,lSeta3D)
	oHandle:Chart3D := lSeta3D
	Return NIL

	Static Function GRF_InitData( oHandle, P1, P2, P3, P4, P5 )
	VBXArrayAT(oHandle:hCtl,15,1,P1)
	VBXArrayAT(oHandle:hCtl,15,3,P2)
	VBXArrayAT(oHandle:hCtl,15,5,P3)
	oHandle:Style 		:= P4
	oHandle:Decimals	:= P5
	Return NIL

	Static Function GRF_SetData(oHandle,nSerie,nColuna,nValor,cCaption)
	oHandle:ThisSerie  := nSerie
	oHandle:ThisPoint  := nColuna
	VBXArrayAT(oHandle:hCtl,17,nColuna,nValor)
	VBXArrayAT(oHandle:hCtl,70,nColuna,cCaption)
	Return NIL

	Static Function GRF_EndData(oHandle,nScale,P1,P2,P3)
	VBXArrayAT(oHandle:hCtl,26,3,nScale)
	VBXArrayAT(oHandle:hCtl,16,1,P1)
	VBXArrayAT(oHandle:hCtl,16,3,P2)
	VBXArrayAT(oHandle:hCtl,16,5,P3)
	Return NIL

	Static Function GRF_WinSet(oHandle,nTop,nLeft,nBottom,nRight,nGrid,nWall,nStyle)
	oHandle:TopGap 	:= nTop
	oHandle:LeftGap 	:= nLeft
	oHandle:BottomGap := nBottom
	oHandle:RightGap 	:= nRight
	oHandle:Grid 		:= nGrid
	oHandle:WallWidth := nWall
	oHandle:Style 		:= nStyle
	Return NIL

#ENDIF

#IFDEF PROTHEUS

	Static Function nDbl2Flt(nNumero)	
	* ----------------------------------------------------------------------
	*	N„o implementada no protheus, e desnecess ria para parametriza‡„o
	*	Gr fica no PRotheus.
	* ----------------------------------------------------------------------
	Return nNumero

#ENDIF
     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³28/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina:={ { OemToAnsi(STR0001) ,"AxPesqui" , 0 , 5},; // "Localizar"
	{ OemToAnsi(STR0002),"fA100Pag" , 0 , 5},; // "Pagar"
	{ OemToAnsi(STR0003),"fA100Rec" , 0 , 5},; // "Receber"
	{ OemToAnsi(STR0004),"fA100Can" , 0 , 5},; // "Excluir"
	{ OemToAnsi(STR0005),"fA100Tran", 0 , 5},; // "Transferir"
	{ OemToAnsi(STR0006),"fA100Clas", 0 , 5} } // "Classificar"
Return(aRotina)