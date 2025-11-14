#Include "Conr422.ch"
#Include "FiveWin.ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Conr422  ³ Autor ³ Jose Aurelio          ³ Data ³ 30.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Livro de inventario e balanco (Especifico p/ o chile)      ³±±
±±³          ³ Este relatorio e baseado no Conr421                        ³±±				
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Conr422(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paulo Augusto ³19/06/02³16465 ³Acerto para verificar a existencia do   ³±±
±±³              ³        ³      ³campo I1_DETLANC                        ³±±
±±³              ³        ³      ³Acerto na impressao dos totais ( Estouro³±±
±±³              ³        ³      ³da picture)                             ³±±  
±±³              ³        ³      ³Acerto no calculo do saldo anterior     ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Conr422()

Local cString   := "SI1"
Local cDesc1    := OemToAnsi(STR0001)  //"Este programa ir  imprimir o Mapa de Resultados,"
Local cDesc2    := OemToAnsi(STR0002)  //"de acordo com os parƒmetros solicitados pelo usu rio."
Local tamanho   := "P"
Local WnRel     := ""
Local titulo    := OemToAnsi(STR0009)  //"Libro de Iventario e Balance al 99/99/99

Private aReturn := { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private nomeprog:= "Conr422"
Private aLinha  := { },nLastKey := 0
Private cPerg   := "COR422"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	      	// Data de referencia do periodo         ³
//³ mv_par02            // Ate que nivel                         ³
//³ mv_par03            // Do Grupo                              ³
//³ mv_par04            // Ate' o Grupo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("COR422",.F.)

wnrel := "Conr422"
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,"",.F.,"",.F.,Tamanho)

If nLastKey == 27
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| Cr422Imp(@lEnd,wnRel,cString,Tamanho,Titulo)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Cr422Imp ³ Autor ³ Jose Aurelio          ³ Data ³ 30/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Invetario e balanco			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ Cr422Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACON                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - A‡ao do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cr422Imp(lEnd,WnRel,cString,Tamanho,Titulo)

Local cGrupant  := ""
Local cNivant   := ""
Local nCol      := 0, nQuebra  := 0
Local nTotDeb   := 0, nVlrDeb  := 0
Local nTotCrd   := 0, nVlrCrd  := 0
Local nSaldoAtu := 0 
Local nDecimais := 2
Local aDetLanc  := {}
Local lCont     := .T.
Local lSldAnt   := Iif(MV_PAR05==1,.T.,.F.)
Local nSalAnt   := 0
Local nSalAcum  := 0	
Local nTotSalAnt:= 0
Local nA		:= 0
Private m_Pag   := 0
Private Li      := 80
Private aCabec  := {}
Private cPerCtb

aDataAtu := CalcData(mv_par01,1)

If ! DataMoeda(1, @cPerCtb, aDataAtu[1])
	Help(" ",1,"MESINVALID")
	lCont := .F.
ElseIf CheckSint(Val(cPerCtb),Month(aDataAtu[1])) 
	lCont := .F.
ElseIf mv_par01 < dDataBase
	Help(" ",1,"DATAINVAL")
	lCont := .F.
EndIf

nDecimais := TamSX3("I1_SALANT")[2]

dbSetOrder(1)
DbSelectArea("SI1")
SetRegua(Reccount())

titulo	:=	OemToAnsi(STR0009) + Dtoc(aDataAtu[2])

dbSeek(cFilial+mv_par03,.T.)
cNivant :=I1_NIVEL
cGrupant:=Substr(I1_CODIGO,1,1)

While !Eof() .and. lCont .and. I1_FILIAL==cFilial .and. SubStr(I1_CODIGO,1,1) <= mv_par04
	
	If I1_CODIGO < mv_par06 .Or. I1_CODIGO > mv_par07
		dbSkip()		
		Loop
	Endif				
	If lEnd
		@Prow()+1,0 pSay OemToAnsi(STR0007)  //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIf
	
	IncRegua()
	
	If I1_NIVEL > mv_par02
		dbSkip()
		Loop
	EndIf

	nVlrDeb	 := (Cr22DCSal(Val(cPerCtb),1,lSldAnt,"DEB"))
	nVlrCrd	 := (Cr22DCSal(Val(cPerCtb),1,lSldAnt,"CRE"))
	nSaldoAtu :=  Cr22DCSal(Val(cPerCtb),1,lSldAnt) 

	If nVlrDeb  == 0 .AND. nVlrCrd == 0
		dbSkip()
		Loop                  
	EndIf

	If I1_NIVEL == "1"
		nTotDeb += nVlrDeb
		nTotCrd += nVlrCrd
		nTotSalAnt += CalcSaldo(Val(cPerCtb)-1,1)
	EndIf

	If li > 55
		m_Pag++
		CabCr422()
		li ++
	End
	
	If nQuebra == 0
		cGrupant:=Substr(I1_CODIGO,1,1)
		nQuebra :=1
	EndIf
	
	If Substr(I1_CODIGO,1,1) != cGrupant
		li:= 60
		nQuebra:=0
		Loop
	EndIf
	
	If I1_NIVEL < cNivant
		li++
	EndIf
	
	cNivant:=I1_NIVEL
	
	If (Int(nSaldoAtu*100)/100) != 0 .OR. nVlrDeb  != 0 .OR. nVlrCrd != 0
		
		If GetMv("MV_DIGVER") == "N"
			If Len(Trim(I1_CODIGO)) > 15
				@Li,01 pSay I1_CODIGO
			Else
				@Li,01 pSay Rtrim(Mascara(I1_CODIGO))
			Endif
		ElseIf Len(Trim(I1_CODIGO)) > 15
			@Li,01 pSay I1_CODIGO + " " + I1_DC
		Else
			@Li,01 pSay Mascara(Alltrim(I1_CODIGO)+SI1->I1_DC)
		EndIf                             
		
		nSalAnt := CalcSaldo(Val(cPerCtb)-1,1)
		
		nCol:=Val(I1_NIVEL)+23		
		
		@Li,nCol pSay I1_DESC	
		li++	
		//Saldo Anterior     Debe Mes      Haber Mes      Saldo Mes    Saldo Acum				  
		ValorContab(nSalAnt  ,Li,001,14,nDecimais,.T.,.T.,,I1_CODIGO)//Saldo Anterior		
		ValorContab(nVlrDeb  ,Li,016,14,nDecimais,.T.,.T.,,I1_CODIGO)
		ValorContab(nVlrCrd  ,Li,032,14,nDecimais,.T.,.T.,,I1_CODIGO)
		ValorContab(nSaldoAtu,Li,047,14,nDecimais,.T.,.T.,,I1_CODIGO)
		nSalAcum := (nSalAnt + nSaldoAtu)
		ValorContab(nSalAcum ,Li,064,14,nDecimais,.T.,.T.,,I1_CODIGO)//Saldo Acum
		
		
		If I1_DETLANC == "1" .AND. I1_CLASSE == "A"
			aDetLanc := Cr22DetLanc(I1_CODIGO)
			If Len(aDetLanc) > 0
				For nA = 1 To Len(aDetLanc)
					@ ++Li,nCol+1 pSay "RUT " + aDetlanc[nA][1] + " " + Substr(aDetlanc[nA][2],1,25)
					ValorContab(aDetlanc[nA][3],Li,022,17,nDecimais,.T.,.T.,,I1_CODIGO)
					ValorContab(aDetlanc[nA][4],Li,040,17,nDecimais,.T.,.T.,,I1_CODIGO)
					ValorContab(aDetlanc[nA][3]+aDetlanc[nA][4],Li,059,16,nDecimais,.T.,.T.,,I1_CODIGO)
				End For 
			EndIf
		EndIf
				
		Li+=2
		
	EndIf
	
	SI1->(dbSkip())

EndDo

dbSetOrder(1)
DbClearFilter()

If aReturn[5] = 1 .and. lCont
	Set Printer To
	Commit
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Cr22DetLanc ³ Autor ³ Jose Aurelio          ³ Data ³ 23.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Detalha o lancamento contabil.                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DetLanc(cCodigoLancamento)                                	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   	³±±
±±³ Retorno  ³ Retona uma matriz contendo o numero do CGC, NOME,TOTAL DE  	³±±
±±³          ³ DEBITO E TOTAL DE CREDITO.                                 	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Cr22DetLanc(cCodLanc)

Local aAreaSalva := GetArea()
Local aDetLanc   := {}
Local aDetCGC    := {}
Local nDebito    := 0
Local nCredito   := 0
Local nPosLoc    := 0
Local cColPesq   := "I2_DEBITO"
Local lPesqDeb   := .T.

Do While cColPesq == "I2_DEBITO"

	If lPesqDeb
		dbSelectArea('SI2')
		dbSetOrder(4)      //I2_FILIAL+I2_DEBITO+ DTOS(I2_DATA)+I2_NUM+I2_LINHA
	Else
		cColPesq := "I2_CREDITO"
		dbSelectArea('SI2')
		dbSetOrder(5)      //I2_FILIAL+I2_CREDITO+ DTOS(I2_DATA)+I2_NUM+I2_LINHA
	EndIf		

	dbSeek(xFilial()+cCodLanc+DTOS(DataInicio()[1]),.T.)

	Do While !Eof() .AND. &cColPesq == cCodLanc .AND. I2_DATA >= DataInicio()[1] .AND. I2_DATA <= mv_par01
		If cColPesq == "I2_DEBITO"
			nCredito := 0	
			nDebito  := (-I2_VALOR)
		Else
			nDebito  := 0
			nCredito := I2_VALOR
		EndIf

	   aDetCGC  :=	 Cr22OLanPad() 	// Verifica a origem do Lancamento

		If ! Empty(aDetCGC)
			nPosLoc := 	Ascan(aDetLanc,{|x| x[1] == aDetCGC[1]})
			If  nPosLoc == 0
				AADD(aDetLanc,{aDetCGC[1],aDetCGC[2],nDebito,nCredito})	
			Else		
				aDetLanc[nPosLoc][3] += nDebito
				aDetLanc[nPosLoc][4] += nCredito	
			EndIf
      EndIf
		DbSelectArea('SI2')
		dbSkip()
	EndDo
	lPesqDeb := .F.
EndDo

RestArea(aAreaSalva)

Return aDetLanc
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cr22OLanPad³ Autor ³ Jose Aurelio          ³ Data ³ 23.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica qual foi a origem do lancamento contabil            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OriLanPad(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cr22OLanPad()

Local aAreaSalva := GetArea()
Local aOriLanc   := {}
Local cTipOri  := AllTrim(SI2->I2_TIPORIG)
Local cPrefOri := AllTrim(SI2->I2_PREFORIG)
Local cSeriOri := AllTrim(SI2->I2_SERIORI)
Local cDocOri  := AllTrim(SI2->I2_DOCORIG)
Local cParcOri := AllTrim(SI2->I2_PARCORI)

If Substr(I2_ORIGEM,1,3) $ "500|501|502|505"		//"500|501|502"
	dbSelectArea('SE1')
	dbSetOrder(1)
	If dbSeek(xFilial()+cPrefOri+cDocOri+cParcOri+cTipOri)
		dbSelectArea('SA1')
		DbSetOrder(1)
		If dbSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
			AADD(aOriLanc,A1_CGC)
			AADD(aOriLanc,A1_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "510|511|512|513|514|515|577|597|589|594" .or. (Substr(I2_ORIGEM,1,3) $ "516|517" .and. Trim(I2_ROTINA) == "FINA050") //"510|513|514|515|597"
	dbSelectArea('SE2')
	dbSetOrder(1)
	If dbSeek(xFilial()+cPrefOri+cDocOri+cParcOri+cTipori)//dbSeek(xFilial()+SI2->I2_SERIORI+SI2->I2_DOCORIG+SI2->I2_PARCORI+SI2->I2_TIPORIG)
		dbSelectArea('SA2')
		dbSetOrder(1)
		If dbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA)
			AADD(aOriLanc,A2_CGC)
			AADD(aOriLanc,A2_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "560|561|562|563|564|565" .or. (Substr(I2_ORIGEM,1,3) $ "516|517" .and. Trim(I2_ROTINA) == "FINA100") //"560|561|562|563|564|565"
	dbSelectArea('SE5')
	dbSetOrder(2)
	If dbSeek(xFilial()+cTipOri+cPrefOri+cDocOri+cParcOri) //(xFilial()+SI2->I2_TIPORIG+SI2->I2_SERIORI+SI2->I2_DOCORIG+SI2->I2_PARCORI)
		If E5_RECPAG == "R"
			dbSelectArea('SA1')
			DbSetOrder(1)
			If dbSeek(xFilial()+SE1->E1_CLIENTE+SE1->E1_LOJA)
				AADD(aOriLanc,A1_CGC)
				AADD(aOriLanc,A1_NOME)	
			EndIf
		Else
			dbSelectArea('SA2')
			dbSetOrder(1)
			If dbSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA)
				AADD(aOriLanc,A2_CGC)
				AADD(aOriLanc,A2_NOME)	
			EndIf
		EndIf			
	EndIf	
ElseIf Substr(I2_ORIGEM,1,3) $ "575|576" //"570|571|575|576"
	dbSelectArea('SEL')
	dbSetOrder(1) //2
	If dbSeek(xFilial()+cDocOri+cTipOri+cPrefOri) //(xFilial()+SI2->I2_SERIORI+SI2->I2_DOCORIG+SI2->I2_PARCORI+SI2->I2_TIPORIG)
		dbSelectArea('SA1')
		DbSetOrder(1)
		If dbSeek(xFilial()+SEL->EL_CLIENTE+SEL->EL_LOJA)
			AADD(aOriLanc,A1_CGC)
			AADD(aOriLanc,A1_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "570|571" 
	dbSelectArea('SEK')
	dbSetOrder(1)
	If dbSeek(xFilial()+cDocOri+cTipOri+cPrefOri)
		dbSelectArea('SA2')
		DbSetOrder(1)
		If dbSeek(xFilial()+SEK->EK_FORNECE+SEK->EK_LOJA)
			AADD(aOriLanc,A2_CGC)
			AADD(aOriLanc,A2_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "580|581"
	dbSelectArea('SEH')
	dbSetOrder(1)
	If dbSeek(xFilial()+cDocOri)
		dbSelectArea('SA6')
		dbSetOrder(1)
		If dbSeek(xFilial()+SEH->EH_BANCO+SEH->EH_AGENCIA+SEH->EH_CONTA)
			AADD(aOriLanc,A6_CGC)
			AADD(aOriLanc,A6_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "590|591"
	dbSelectArea('SEF')
	dbSetorder(3)
	If Trim(dbSeek(xFilial()+cSeriOri+cDocOri+cParcOri))
		dbSelectArea('SA6')
		dbSetOrder(1)
		If dbSeek(xFilial()+SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA)
			AADD(aOriLanc,A6_CGC)
			AADD(aOriLanc,A6_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "610|620|630|635|640"
	dbSelectArea('SF2')
	dbSetOrder(1)
	If dbSeek(xFilial()+cDocOri+cSeriOri).AND. Trim(cTipOri) == Trim(F2_ESPECIE)
		dbSelectArea('SA1')
		DbSetOrder(1)
		If dbSeek(xFilial()+SF2->F2_CLIENTE+SF2->F2_LOJA)
			AADD(aOriLanc,A1_CGC)
			AADD(aOriLanc,A1_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "650|655|660|665|950|955"
	dbSelectArea('SF1')
	dbSetOrder(1)
	If dbSeek(xFilial()+cDocOri+cSeriOri)
		dbSelectArea('SA2')
		DbSetOrder(1)
		If dbSeek(xFilial()+SF1->F1_FORNECE+SF1->F1_LOJA)
			AADD(aOriLanc,A2_CGC)
			AADD(aOriLanc,A2_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "990|991|992|993|996|997|999" //"900|901|902|903|904|905|906|907|908|999"
	dbSelectArea('SW6')
	dbSetOrder(1)
	If dbSeek(xFilial()+cDocOri)
		dbSelectArea('SY4')
		dbSetOrder(1)
		If dbSeek(xFilial()+cDocOri)
			AADD(aOriLanc,Y4_CGC)
			AADD(aOriLanc,Y4_NOME)	
		EndIf
	EndIf
ElseIf Substr(I2_ORIGEM,1,3) $ "994|998"
	dbSelectArea('SWD')
	dbSetOrder(1)
	If dbSeek(xFilial()+cDocOri)
		dbSelectArea('SY4')
		dbSetOrder(1)
		If dbSeek(xFilial()+cDocOri)
			AADD(aOriLanc,Y4_CGC)
			AADD(aOriLanc,Y4_NOME)	
		EndIf
	EndIf    	
EndIf

RestArea(aAreaSalva)

Return aOriLanc



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Cr22DCSal³ Autor ³ Jose Aurelio          ³ Data ³ 30.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorno o valor de debito credito ou resultado para uma    ³±±
±±             determinada conta contabil.                                 ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Cr22DCSal(nPer,nMoeda,lSaldant,cLanCta)                    ³±±
±±³Paramentr ³ nPer     - Periodo contabil                                ³±±
±±³          ³ nMoeda   - Moeda para retorno                              ³±±
±±³          ³ lSaldAnt - Considera saldo anterior                        ³±±
±±³          ³ cLanCta  - Tipo do lancamento DEB - CRE - ou Nil Para Saldo³±±
±±³          ³ da conta.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Cr22DCSal(nPer,nMoeda,lSaldant,cLanCta)

Local nSaldo     := 0
Local nDecimais  := 0
Local nC         := 0
Local lSoma      := .T.
Local aAreaSalva := GetArea()

lSaldant := Iif(lSaldant==Nil,.T.,lSaldant)
nMoeda   := Iif(nMoeda==Nil  ,1,nMoeda)

If nMoeda == 1
	nDecimais := TamSX3("I1_SALANT")[2]
	DbSelectArea("SI1")
Else
	nDecimais := TamSX3("I7_SALANT")[2]
	DbSelectArea("SI7")
EndIf

If lSaldAnt
	nSaldo:=Iif(nMoeda==1,Round(I1_SALANT,nDecimais),Round(I7_SALANT,nDecimais))
	For nC:=1 To nPer
		If lSaldAnt
			lSoma := .T.
		ElseIf nPer == 12 .and. !lSaldant             // saldo anterior do Mes 01
			lSoma := .F.
		ElseIf nPer <= 12                              // ‚ do pr¢prio ano, sempre soma
			lSoma := .T.
		ElseIf nPer > 12 .and. nC <= 12 .and. !lSaldant  // ‚ do prox exerc, s¢ soma neste ano
			lSoma := .F.
		EndIf
		
		If cLanCta == "DEB"	 .AND. lsoma
			cSuf:=Strzero(nC,2)
			nSaldo+=Iif(nMoeda == 1,Round(-I1_DEBM&cSuf,nDecimais),;
			Round(-I7_DEBM&cSuf,nDecimais))
		ElseIf cLanCta == "CRE".AND. lsoma
			cSuf:=Strzero(nC,2)
			nSaldo+=Iif(nMoeda==1,	Round(I1_CRDM&cSuf,nDecimais),;
			Round(I7_CRDM&cSuf,nDecimais))
		Else
			If lSoma
				cSuf:=Strzero(nC,2)
				nSaldo:=Iif(nMoeda==1, Round(nSaldo-Round(I1_DEBM&cSuf,nDecimais)+;
				Round(I1_CRDM&cSuf,nDecimais),nDecimais),;
				Round(nSaldo-Round(I7_DEBM&cSuf,nDecimais)+;
				Round(I7_CRDM&cSuf,nDecimais),nDecimais))
			EndIf
		EndIf
	Next nC
Else
	cSuf:=Strzero(nPer,2)
	If cLanCta == "DEB"	 .AND. lsoma
		nSaldo:=Iif(nMoeda == 1,Round(-I1_DEBM&cSuf,nDecimais),;
		Round(-I7_DEBM&cSuf,nDecimais))
	ElseIf cLanCta == "CRE".AND. lsoma
		nSaldo := Iif(nMoeda==1,	Round(I1_CRDM&cSuf,nDecimais),;
		Round(I7_CRDM&cSuf,nDecimais))
	Else
		nSaldo:=Iif(nMoeda==1, Round(nSaldo-Round(I1_DEBM&cSuf,nDecimais)+;
		Round(I1_CRDM&cSuf,nDecimais),nDecimais),;
		Round(nSaldo-Round(I7_DEBM&cSuf,nDecimais)+;
		Round(I7_CRDM&cSuf,nDecimais),nDecimais))
	EndIf
EndIf

RestArea(aAreaSalva)

Return Round(nSaldo,nDecimais)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CabCr422 ³ Autor ³ Jose Aurelio          ³ Data ³ 04/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CabCr422                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Conr422                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CabCr422()

Local nTamanho	:= "P"
Local aDriver	:= ReadDriver()
Local aMeses := {"ENERO","FEBRERO","MARZO","ABRIL","MAYO","JUNIO","JULIO","AGOSTO",;
				,"SEPTIEMBRE","OCTUBRE","NOVIEMBRE","DICIEMBRE"}
Local cMes := " "
Local cData := " "

cMes := aMeses[Month(aDataAtu[2])]
cMes += " " + Str(Year(aDataAtu[2]),4)
cData := StrZero(Day(dDataBase),2) + "-" 
cData += aMeses[Month(dDataBase)]+"-"+Str(Year(dDataBase),4)//Data

@ 0,0 PSAY &(if(nTamanho=="P",aDriver[1],if(nTamanho=="G",aDriver[5],aDriver[3])))		

li := 01
li++
@ li,068 PSAY STR0014+STRZERO(m_pag,3,0) //Pagina
li++
@ li,025 PSAY OemToAnsi(STR0005) //Libro de Inventario y Balance
li++                                                               
@ li,001 PSAY OemToAnsi(STR0022) + cMes
@ li,059 PSAY OemToAnsi(STR0016) + cData
li++
@ li,001 PSAY Replicate("-",80)
li++
@ li,001 PSAY OemToAnsi(STR0006) //" Codigo                 Descricao"
li++
@ li,003 PSAY OemToAnsi(STR0021) //"Saldo Anterior       Debe Mes          Haber Mes       Saldo Mes        Saldo Acum"
li++
@ li,001 PSAY Replicate("-",80)
li++
Return
