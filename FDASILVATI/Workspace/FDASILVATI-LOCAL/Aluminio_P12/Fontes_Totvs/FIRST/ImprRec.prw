#INCLUDE "PROTHEUS.CH" 
#INCLUDE "SDIC.CH"
#INCLUDE "IMPRREC.CH"

//Campos do array aCHQs
#DEFINE _CHTIPODOC     01
#DEFINE _CHNUMERO      02
#DEFINE _CHVALOR       03
#DEFINE _CHSIMB        04
#DEFINE _CHVLMOED1     05
#DEFINE _CHBCOCHQ      06
#DEFINE _CHAGECHQ      07
#DEFINE _CHCTACHQ      08
#DEFINE _CHVENCTO      09
#DEFINE _CHMOEDA       10
#DEFINE _CHTIPO        11

//Campos do array aNFs
#DEFINE _NFSERIE     01
#DEFINE _NFNUMERO    02
#DEFINE _NFVALOR     03
#DEFINE _NFSIMB      04
#DEFINE _NFVENCTO    05
#DEFINE _NFVLMOED1   06
#DEFINE _NFMOEDA     07

//Campos do array aNCC
#DEFINE _NCSERIE     01
#DEFINE _NCNUMERO    02
#DEFINE _NCVALOR     03
#DEFINE _NCMOEDA     04

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPRREC   ºAutor  ³Fernando Machima    ºData  ³  13/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Rotina de impressao do Recibo de Cobranca                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º              ³        ³      ³                                        º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ImprRec()        

LOCAL cString   := "SEL"
LOCAL cPerg     := "FIR087"
LOCAL aPerg     := {}
LOCAL cTitulo   := OemToAnsi(STR0001)  //"Impresion del Recibo de Cobro."
LOCAL nTamanho  := "M"

PRIVATE nLin      := 80

Aadd(aPerg,{cPerg,"01","De Recibo          ?","Desde Recibo       ?","From Receipt       ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02","Ate Recibo         ?","Hasta Recibo       ?","To Receipt         ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                        ³
//³ mv_par01			// De Recibo                            ³
//³ mv_par02			// Ate Recibo                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnRel:= SetPrint("IMPRREC",cTitulo,cPerg,nTamanho,.F.,.T.,,,,,nTamanho)

SetDefault()

RptStatus({|lEnd| RptDetail(@lEnd)})

EndPrint()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RptDetail ³ Autor ³ Fernando Machima      ³ Data ³ 13-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao dos Recibos de Cobranca                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RptDetail(lEnd)

LOCAL cMoeda
LOCAL cDescMoed  := GetMv("MV_MOEDA1")
LOCAL cExtenso   := ""
LOCAL cNomeMoeda := ""
LOCAL cTipoDoc   := ""
LOCAL cCliente   := ""
LOCAL cRecibo    := ""
LOCAL cNome      := ""
LOCAL cEndereco  := ""
LOCAL cMun       := ""
LOCAL cCUIT      := ""
LOCAL cDescTipo  := ""
LOCAL lDifMoeds
LOCAL lContinua  := .T.
LOCAL nTotal   
LOCAL nTotMoed1
LOCAL nP, nA, nX
LOCAL nCntRcbo  := 0
LOCAL dDtEmis
LOCAL aChqs     := {}
LOCAL aNFs      := {}
LOCAL aNCC      := {}
LOCAL aExt      := {}
LOCAL i 		:= 0
Local oSetPrint := GetObjPrinter()

DbSelectArea("SEL")
DbSetOrder(1)
DbSeek(mv_par01,.T.)

SetRegua(Int(RECCOUNT()/2))

oSetPrint:SendPrtInfo()

While !Eof() .and. SEL->EL_RECIBO <= mv_par02 .and. lContinua
	IncRegua()
	cCliente  := EL_PESSOA
	IF lEnd
		@ 00,01 PSAY OemToAnsi(STR0005)  // "** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	Endif
	cRecibo  := SEL->EL_RECIBO
	aCHQs    :=	{}
	aNFs 	 :=	{}
	aNCC     := {}
	dDtEmis  := SEL->EL_EMISSAO
	lDifMoeds:=	.F.
	cMoedAnt :=	SEL->EL_MOEDA
	Do while cRecibo == SEL->EL_RECIBO .And. !SEL->(EOF())
		IncRegua()
		IF lEnd
			@ 00,01 PSAY OemToAnsi(STR0005)  // "** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		If EL_TIPO == "5" 
		   If Empty(EL_TIPODOC)   //NCC usada para baixa no recibo
			  Aadd(aNFs,{EL_SERIE,EL_NUMERO,EL_VALOR,GetMV("MV_SIMB"+EL_MOEDA),EL_VENCTO,EL_VLMOED1,EL_MOEDA})		   
		   Else    //NCC gerada pelo recibo	           
		      Aadd(aNCC,{EL_SERIE,EL_NUMERO,EL_VALOR,EL_MOEDA})        		
		   EndIf
		ElseIf !Empty(SEL->EL_TIPODOC)  //Documentos usados na baixa
		    If EL_TIPODOC == "1"
		       cTipoDoc := "EF"
		    ElseIf EL_TIPODOC == "2"
		       cTipoDoc := "TF"
		    ElseIf EL_TIPODOC == "3"
		       cTipoDoc := "CH"
		    ElseIf EL_TIPODOC == "4"
		       cTipoDoc := "LT"
		    ElseIf EL_TIPODOC == "6"
		       cTipoDoc := "SU"
		    ElseIf EL_TIPODOC == "7"
		       cTipoDoc := "RI"
		    ElseIf EL_TIPODOC == "8"
		       cTipoDoc := "RB"
		    ElseIf EL_TIPODOC == "9"
		       cTipoDoc := "RG"
		    EndIf   
			Aadd(aCHQs, {EL_TIPODOC,EL_NUMERO,EL_VALOR,GetMV("MV_SIMB"+EL_MOEDA),EL_VLMOED1,;
			EL_BCOCHQ,EL_AGECHQ,EL_CTACHQ,EL_VENCTO,EL_MOEDA,cTipoDoc})
			
			If EL_MOEDA#cMoedAnt .And. !lDifMoeds
				lDifMoeds:=	.T.
			Endif
		Else  //Titulos baixados
			Aadd(aNFs,{EL_SERIE,EL_NUMERO,EL_VALOR,GetMV("MV_SIMB"+EL_MOEDA),EL_VENCTO,EL_VLMOED1,EL_MOEDA})
		ENDIF

		SEL->(DbSkip())
	EndDo
	If Len(aChqs) > 0
		dbSelectArea("SA1")
		dbSeek(cCliente)
		cNome		:=	SA1->A1_NOME            // Nome
		cEndereco 	:=	SA1->A1_END             // Endereco
		cMun 		:=  SA1->A1_MUN
		cCUIT		:=  SA1->A1_CGC
		cDescTipo   :=  RetTipo(SA1->A1_TIPO)
		SetRegua(Int(RECCOUNT()/2))
		nTotal := 0
		If lDifMoeds
			cMoeda	:= OemToAnsi(STR0017) + cDescMoed + OemToAnsi(STR0018) //"  La Suma de ","  (Convertidos) : "
		Else
			cMoeda	:=	OemToAnsi(STR0017) + aChqs[1][_CHSIMB]	+ " : "  //"  La Suma de "
		Endif
		For i:= 1 to Len(aChqs)
			If lDifMoeds
				nTotal	:=	nTotal + aChqs[i][_CHVLMOED1]
			ELse
				nTotal	:= nTotal + aChqs[i][_CHVALOR]
			EndIf
		Next

        aExt := {}
	    If lDifMoeds
	       cExtenso := Extenso(nTotal,.F.,1)+" "
	    Else
	       cExtenso := Extenso(nTotal,.F.,Val(aChqs[1][_CHMOEDA]))+" "
        Endif	      
        nPosAnt  := 1
        nPosTot  := 0
        nCnt     := 0 

        While .T.
           nTamLin :=72
           cExt  := SubStr(cExtenso,nPosAnt,nTamLin)
           IF SubStr(cExtenso,(nPosAnt+nTamLin)-1,1)==" " .OR. SubStr(cExtenso,(nPosAnt+nTamLin),1)==" "
              nPosTot += Len(cExt)
              nPosAnt+=Len(cExt)
           Else
              nTamAnt := Len(cExt)
              nPosTot += Len(cExt)+1
              cExt:=SubStr(cExt,1,RAT(" ",cExt)-1)
              nPosAnt+=Len(cExt)+1
              nDif:=nTamAnt-Len(cExt)
              FOR i:= 1 TO LEN(cExt)
                 IF nCnt >= nDif;Exit;End
                 IF SubStr(cExt,i,1) == " "
                    cExt:=SubStr(cExt,1,i)+" "+SubStr(cExt,i+1,Len(cExt))
                    i++
                    nCnt++
                 EndIF
              Next i
           ENDIF
           AADD(aExt,cExt)
           IF nPosTot >= Len(cExtenso)
              Exit
           Endif
        EndDO
        While Len(aExt) < 3
           AADD(aExt,Space(72))
        EndDo
        CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
		nTotMoed1	:=	0
		@ 17,000 PSAY "|"
		@ 17,082 PSAY "|"
		@ 18,000 PSAY "| 	"+OemToAnsi(STR0019)  // "En el siguiente detalle "
		@ 18,082 PSAY "|"
		@ 19,000 PSAY OemToAnsi(STR0020)  // "|-VL-Numero-----------------Valor-Moneda---Bco--Suc.--Cuenta-------Fecha Dep-|"
		nLin	:=19
		nP		:=	1
		For nA := 1  to Len(aCHQs)		//Impressao dos documentos usados na baixa
			IncRegua()             
			cNomeMoeda := GetMV("MV_MOEDA"+aChqs[nA][_CHMOEDA])
			@nLin+nP,000 PSAY "|"
			@nLin+nP,002 PSAY aCHQS[nA][_CHTIPO]
			@nLin+nP,007 PSAY aCHQS[nA][_CHNUMERO] PICTURE PesqPict("SEL","EL_NUMERO") //Numero
			@nLin+nP,018 PSAY aCHQS[nA][_CHVALOR] PICTURE PesqPict("SEL","EL_VALOR")  //Valor
			@nLin+nP,038 PSAY cNomeMoeda                                    
			@nLin+nP,047 PSAY aCHQS[nA][_CHBCOCHQ]                                     //Banco do cheque
			@nLin+nP,053 PSAY aCHQS[nA][_CHAGECHQ]                                     //Agencia do cheque
			@nLin+nP,060 PSAY aCHQS[nA][_CHCTACHQ]                                     //Conta do cheque
			@nLin+nP,072 PSAY aCHQS[nA][_CHVENCTO]                                     //Vencimento
			@nLin+nP,081 PSAY "|"
			nTotMoed1       :=nTotMoed1+aCHQS[nA][_CHVLMOED1]
			If nLin +nP > 50
				nLin	:=	nLin	+ nP
				RodaRec()
				CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
				@ 17,000 PSAY "|"
				@ 17,082 PSAY "|"
				@ 18,000 PSAY "| "+OemToAnsi(STR0019)  //"No seguinte detalhe "
				@ 18,082 PSAY "|"
				@ 19,000 PSAY OemToAnsi(STR0020)  // "|-VL-Numero-----------------Valor--Moneda---Bco--Suc.--Cuenta-------Fecha Dep-|"
				nP	:=	0
			EndIf
			nP	:=	nP+1
		Next
		nLin:=nLin+nP
		@ nLin,000 PSAY "|"
		@ nLin,082 PSAY "|"
		If nLin  > 46
			RodaRec()
			CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
		EndIf
		nLin	:=	nLin + 1
		@ nLin,000 PSAY "|"
		@ nLin,082 PSAY "|"		
		
		If Len(aNCC) > 0   //Impressao das NCCs geradas pelo recibo
			nLin := nLin + 1
			If nLin > 47
				RodaRec()
				CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
			EndIf
			@ nLin,000 PSAY "| "+OemToAnsi(STR0021)  //"Por verba de Recebimento Antecipado de Titulos "
			@ nLin,082 PSAY "|"
			nLin++
			@ nLin,000 PSAY STR0075   //"|Serie/Numero------------Valor----Moeda--------------------------------------------"         
			@ nLin,082 PSAY "|"
			nP	:=	1
			For nA := 1  to Len(aNCC)
			    cNomeMoeda := GetMV("MV_MOEDA"+aNCC[nA][_NCMOEDA])			
				@nLin+nP,000 PSAY "| "+ aNCC[nA][_NCSERIE]				                             //Serie
				@nLin+nP,008 PSAY TransForm(aNCC[nA][_NCNUMERO],PesqPict("SEL","EL_NUMERO"))	     //Numero							
				@nLin+nP,019 PSAY aNCC[nA][_NCVALOR]            PICTURE PesqPict("SEL","EL_VALOR") //Valor
				@nLin+nP,041 PSAY AllTrim(cNomeMoeda)				
				@nLin+nP,081 PSAY "|"                                                    
				If nLin + nP > 50
					nLin	:=	nLin + nP + 1
					RodaRec()
					CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
					@ nLin,000 PSAY "| "+OemToAnsi(STR0021)  //"Por verba de Recebimento Antecipado de Titulos "
					@ nLin,082 PSAY "|"
					nLin	:=	nLin	+	1
					@ nLin,000 PSAY STR0075
					@ nLin,082 PSAY "|"
					nP	:=	0
				Endif
				nP	:=	nP	+ 1				
			Next nA
		    nLin := nLin + nP
		    @ nLin,000 PSAY "|"
		    @ nLin,082 PSAY "|"
		    If nLin  > 46
			   RodaRec()
			   CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
		    EndIf
		    nLin++		    
		EndIf
		If Len(aNfs) > 0    //Impressao dos titulos baixados
			@ nLin,000 PSAY "|"
			@ nLin,082 PSAY "|"
			nLin := nLin + 1
			If nLin > 47
				RodaRec()
				CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
			EndIf
			@ nLin,000 PSAY "| "+OemToAnsi(STR0023) //"En concepto de Pago de los siguientes Titulos : "
			@ nLin,082 PSAY "|"
			nLin	:=	nLin	+	1
			//					  0			1			 2	   	  3			4			 5			  6   	   7			8
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789
			@ nLin,000 PSAY OemToAnsi(STR0024)+GetMv("MV_MOEDA1")  // "|-Serie-Numero-----------Valor Cobrado--Moneda---Vencto------Valor en " 
			@ nLin,082 PSAY "|"
			nP	:=	1
			For nA := 1  to Len(aNfs)
			    cNomeMoeda := GetMV("MV_MOEDA"+aNfs[nA][_NFMOEDA])			
				@nLin+nP,000 PSAY "| "+ aNfs[nA][_NFSERIE]				                     //Serie
				@nLin+nP,008 PSAY TransForm(aNfs[nA][_NFNUMERO],PesqPict("SEL","EL_NUMERO"))	 //Numero							
				@nLin+nP,022 PSAY aNfs[nA][_NFVALOR] PICTURE PesqPict("SEL","EL_VALOR")        //Valor
				@nLin+nP,043 PSAY cNomeMoeda
				@nLin+nP,053 PSAY aNfs[nA][_NFVENCTO]                                           //Vencto
				@nLin+nP,062 PSAY aNfs[nA][_NFVLMOED1] PICTURE PesqPict("SEL","EL_VLMOED1")      //VlMoed1
				@nLin+nP,082 PSAY "|"                                                    
				If nLin + nP > 50
					nLin	:=	nLin	+ nP + 1
					RodaRec()
					CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,@nCntRcbo,aExt)
					@ nLin,000 PSAY "| "+OemToAnsi(STR0023)  // "En concepto de Pago de los siguientes Titulos : "
					@ nLin,082 PSAY "|"
					nLin	:=	nLin	+	1
					@ nLin,000 PSAY OemToAnsi(STR0024)+ GetMv("MV_SIMB1")  // "|-Serie-Numero-----------Valor Cobrado--Moneda---Vencto------Valor en "
					@ nLin,082 PSAY "|"
					nP	:=	0
				Endif
				nP	:=	nP	+ 1
			Next
			nLin:=nLin+nP
		Endif
		For nX := nLin To 51
			IncRegua()
			@ nX, 000 PSAY "|"
			@ nX, 082 PSAY "|"
		Next nX
		@ 52,000 PSAY "|                                                     ----------------------------|"
		If lDifMoeds
			@ 53,000 PSAY OemToAnsi(STR0025)+ GetMv("MV_SIMB1")
			@ 53,054 PSAY "|"+Transform(nTotMoed1,PesqPict("SEL","EL_VALOR"))		// "Total en "
		Else
			@ 53,000 PSAY OemToAnsi(STR0025)+ aChqs[1][_CHSIMB]
			@ 53,054 PSAY "|"+Transform(nTotal,PesqPict("SEL","EL_VALOR"))		// "Total en "
		Endif
		@ 53,082 PSAY "|"
		@ 54,000 PSAY "|                                                     ----------------------------|"
		@ 55,000 PSAY "|---------------------------------------------------------------------------------|"
		ImprTaxas(dDtEmis)
		nCntRcbo	:=	0
		Roda()		
        nLin := 80   //Como ja imprimiu um Recibo nessa pagina, forcar para mudar de pagina                   		
	Endif
	DbSelectArea("SEL")
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³CabecRec  ºAutor  ³Fernando Machima    ºFecha ³  13/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Encabezado del Recibo.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CabecRec(cCliente,cRecibo,cNome,cEndereco,cMun,cCUIT,cDescTipo,dDtEmis,nCntRcbo,aExt)

LOCAL cRetCGC    := FieldDic("A1_CGC",SD_FTITLE,"SA1")
LOCAL cPictCGC   := FieldDic("A1_CGC",SD_FPICTURE,"SA1")
LOCAL cNomeComp  := CompanyInfo("Company")
LOCAL cEndEnt    := CompanyInfo("M0_LE_END")
LOCAL cEstEnt    := CompanyInfo("M0_LE_EST")
LOCAL cCEPEnt    := CompanyInfo("M0_LE_CEP")
LOCAL cTelEnt    := CompanyInfo("M0_LE_TEL")
LOCAL cFaxEnt    := CompanyInfo("M0_LE_FAX")
LOCAL cCNPJ      := CompanyInfo("M0_CNPJ")

nCntRcbo	:=	nCntRcbo	+ 1
@ 01,000 PSAY "==================================================================================="
@ 02,000 PSAY "| "+cNomeComp
@ 02,048 PSAY OemToAnsi(STR0030)+cRecibo + "/" + Str(nCntRcbo,2)  //"Recibo Nro: "
@ 02,082 PSAY "|"
@ 03,000 PSAY "| "+ cEndEnt
@ 03,048 PSAY cRetCGC + " " + TransForm(cCNPJ,cPictCGC)  //"CGC,RUT,RUC,CUIT..."
@ 03,082 PSAY "|"
@ 04,000 PSAY "| "+ cCEPEnt +" - "+cEstEnt
@ 04,048 PSAY OemToAnsi(STR0035) + DTOC(dDtEmis) //"Fecha: "
@ 04,082 PSAY "|"
@ 05,000 PSAY OemToAnsi(STR0036) + cTelEnt + OemToAnsi(STR0037)+ cFaxEnt  //"| Telefono : ","     FAX : "
@ 05,082 PSAY "|"
@ 06,000 PSAY "|"
@ 06,082 PSAY "|"
@ 07,000 PSAY "|---------------------------------------------------------------------------------|"
@ 08,000 PSAY "|"
@ 08,082 PSAY "|"
@ 09,000 PSAY OemToAnsi(STR0038)+Subs(cNome,1,30)  //"| Recibimos de los Senores: "
@ 09,058 PSAY OemToAnsi(STR0039) + cCliente        //"Cliente : "
@ 09,082 PSAY "|"
@ 10,000 PSAY OemToAnsi(STR0040)+ cEndereco        //"| Direccion: "
@ 10,082 PSAY "|"
@ 11,000 PSAY OemToAnsi(STR0041)+ cMun             //"| Localidad: "
@ 11,082 PSAY "|"
@ 12,000 PSAY OemToAnsi(STR0042)+ cDescTipo   //"| Tipo   : "
@ 12,045 PSAY cRetCGC + " " + Transform(cCUIT,PesqPict("SA1","A1_CGC"))  //"CGC,RUT,CUIT,RUC..."

@ 12,082 PSAY "|"
@ 13,000 PSAY "| " + aExt[1]
@ 13,082 PSAY "|"
@ 14,000 PSAY "| " + aExt[2]
@ 14,082 PSAY "|"
@ 15,000 PSAY "| " + aExt[3]
@ 15,082 PSAY "|"
@ 16,000 PSAY "|---------------------------------------------------------------------------------|"
nLin := 17
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RodaRec   ºAutor  ³Fernando Machima    ºFecha ³  13/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pie de Pagina del Recibo                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR087                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RodaRec()

LOCAL nX

For nX := nLin To 53
	@ nX, 000 PSAY "|"
	@ nX, 082 PSAY "|"
Next nX
@ 54,000 PSAY OemToAnsi(STR0043)  // "|                                                Continua....................|"
@ 55,000 PSAY "|---------------------------------------------------------------------------------|"
ImprTaxas(dDtEmis)

Roda()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ImprTaxas ºAutor  ³Fernando Machima    ºFecha ³  13/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime la tasa de las Monedas en uso en el pie de pagina   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprTaxas(dDtEmis)

LOCAL aTaxas := {}
LOCAL dDataMoedas
LOCAL nK
LOCAL cMoeda

For nK := 1  To 5
	Aadd(aTaxas,If(RecMoeda(dDtEmis,StrZero(nK,1))==0,1,RecMoeda(dDtEmis,StrZero(nK,1))))
Next
dDataMoedas := Dtoc(SM2->M2_DATA)

@ 56,000 PSAY OemToAnsi(STR0044)+ dDataMoedas + " : "  // "|Tasas al "
For nK := 2  to Len(aTaxas)
    cMoeda := Str(nK,1)
	If nK < 4
		If nK == 2
			@ 56,022 PSAY GetMv("MV_SIMB"+STR(nK,1)) +": " + Transform(aTaxas[nK],PesqPict("SM2","M2_MOEDA2"))
		ElseIf nK == 3
			@ 56,050 PSAY GetMv("MV_SIMB"+STR(nK,1)) +": " + Transform(aTaxas[nK],PesqPict("SM2","M2_MOEDA3"))			
		Endif
	Else
		If nK == 4
			@ 56,082 PSAY "|"
			@ 57,000 PSAY "|"
			@ 57,022 PSAY  Alltrim(GetMv("MV_SIMB"+STR(nK,1)) )+": " + Transform(aTaxas[nK],PesqPict("SM2","M2_MOEDA4"))
		Elseif nK == 5
			@ 57,050 PSAY  GetMv("MV_SIMB"+STR(nK,1)) +": " + Transform(aTaxas[nK],PesqPict("SM2","M2_MOEDA5"))
		Endif
	Endif
Next
@ PRow()  ,082 PSAY "|"
@ PRow()+1,000 PSAY Replicate("=",83)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³RetTipo   ºAutor  ³Fernando Machima    ºFecha ³  13/05/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a descricao do tipo da pessoa.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SmallERP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetTipo(cTipo)

LOCAL cDescTipo  := ""

Do Case 
   Case cPaisLoc == "ARG"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0010)  //"Responsable Inscripto"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0011)  //"Responsable No Inscripto"
	  ElseIf cTipo == "3"
		cDescTipo := OemToAnsi(STR0012)  //"Exento"
	  ElseIf cTipo == "4"
		cDescTipo := OemToAnsi(STR0014)  //"Exportacion"		
	  ElseIf cTipo == "5"
	    cDescTipo := OemToAnsi(STR0013)  //"Consumidor Final"
	  ElseIf cTipo == "6"
		cDescTipo := OemToAnsi(STR0050)  //"Nao Sujeito"	    
      ElseIf cTipo == "7"
	    cDescTipo := OemToAnsi(STR0015)  //"Monotributista"
	  EndIf
   Case cPaisLoc == "CHI"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0051)  //"Afeto"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0052)  //"Nao Afeto"
	  ElseIf cTipo == "3"
		cDescTipo := OemToAnsi(STR0053)  //"Afeto com Retencao"
      EndIf
   Case cPaisLoc == "PAR"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0051)  //"Afeto"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0052)  //"Nao Afeto"
	  EndIf	 
   Case cPaisLoc == "MEX"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0054)  //"Cons.Final"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0055)  //"Revendedor"
      ElseIf cTipo == "3"
		 cDescTipo := OemToAnsi(STR0056)  //"Exportacao"
      ElseIf cTipo == "4"
		 cDescTipo := OemToAnsi(STR0057)  //"Pessoa Fisica"
      ElseIf cTipo == "5"
		 cDescTipo := OemToAnsi(STR0058)  //"Pessoa Juridica"
      ElseIf cTipo == "6"
		 cDescTipo := OemToAnsi(STR0059)  //"Peq. Contribuinte"
      ElseIf cTipo == "7"
		 cDescTipo := OemToAnsi(STR0060)  //"Isento IVA"         
      EndIf
   Case cPaisLoc == "POR"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0054)  //"Cons.Final"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0055)  //"Revendedor"
      ElseIf cTipo == "3"
		 cDescTipo := OemToAnsi(STR0056)  //"Exportacao"
      ElseIf cTipo == "4"
		 cDescTipo := OemToAnsi(STR0058)  //"Pessoa Juridica"
      ElseIf cTipo == "5"
		 cDescTipo := OemToAnsi(STR0057)  //"Pessoa Fisica"
      ElseIf cTipo == "6"
		 cDescTipo := OemToAnsi(STR0061)  //"Importacao"
      EndIf   
   Case cPaisLoc == "DOM"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0057)  //"Pessoa Fisica"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0058)  //"Pessoa Juridica"
      ElseIf cTipo == "3"
		 cDescTipo := OemToAnsi(STR0062)  //"Entidade Filantropica"
      EndIf
   Case cPaisLoc == "COL"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0063)  //"Regime Comum"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0064)  //"Simplificado"
      ElseIf cTipo == "3"
		 cDescTipo := OemToAnsi(STR0065)  //"Natural"
      EndIf
   Case cPaisLoc == "URU"
      If cTipo == "1"
	     cDescTipo := OemToAnsi(STR0066)  //"Grande Contribuinte"         
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0054)  //"Cons.Final"
      ElseIf cTipo == "3"
		 cDescTipo := OemToAnsi(STR0067)  //"Exterior"
      ElseIf cTipo == "4"
		 cDescTipo := OemToAnsi(STR0068)  //"Taxa Zero Z.Franca"
      ElseIf cTipo == "5"
		 cDescTipo := OemToAnsi(STR0069)  //"Taxa Zero Exterior"
      ElseIf cTipo == "6"
		 cDescTipo := OemToAnsi(STR0012)  //"Isento"
      EndIf   
   Case cPaisLoc == "EUA"
      If cTipo == "1"
		 cDescTipo := OemToAnsi(STR0054)  //"Cons.Final"
      ElseIf cTipo == "2"
		 cDescTipo := OemToAnsi(STR0055)  //"Revendedor"
      ElseIf cTipo == "3"
		 cDescTipo := OemToAnsi(STR0056)  //"Exportacao"
      ElseIf cTipo == "4"
		 cDescTipo := OemToAnsi(STR0070)  //"Contractor"         
      EndIf
End Case

Return (cDescTipo)