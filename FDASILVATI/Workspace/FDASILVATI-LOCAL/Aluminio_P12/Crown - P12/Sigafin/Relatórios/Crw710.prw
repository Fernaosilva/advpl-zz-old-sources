#include "rwmake.ch"

User Function CRW710()

SetPrvt("CDESC1,CDESC2,CDESC3,LIMITE,TAMANHO,CSTRING")
SetPrvt("TITULO,ARETURN,NOMEPROG,ALINHA,NLASTKEY,CPERG")
SetPrvt("WNREL,NTOTVALOR,LCHEQUE,LBAIXA,CNUMCONTA,LNEW")
SetPrvt("LABATIMENTO,NABAT,CBTXT,CBCONT,LI,M_PAG")
SetPrvt("CFILIAL,NTIPO,NCONTADOR,CNUMBOR,CMODELO,CLOJA")
SetPrvt("CCRWUSULIB,CCRWUSUSOL,CCRWUSUFIN,NCOLUNATOTAL,CEXTENSO,CTEXTO")
SetPrvt("CCABECALHO,LRET,cRodaTxt,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FinR710  ³ Autor ³ Wagner Xavier         ³ Data ³ 05.10.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bordero de Pagamento.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FinR710(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³06122005³      ³linhas 252 Alterei o indice de 2 para 3   ³±±
±±³            ³        ³      ³e coloquei parcela                        ³±±
±±³            ³        ³      ³                                          ³±± 
±±³Marcos      ³24012006³      ³Data de Pagamento na autorizacao do debito³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
- Alterado em 09/02/00 Adriano Marion (Paiom)
Convertido para RDMAKE para imprimir o nome de quem liberou (ZD_USULIB).
- Alterado em 15/03/00 Luis Ignacio
Imprimir agencia+digito+conta+digito dos campos customizados
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cDesc1  := "Este programa tem a fun‡„o de emitir os borderos de pagamen-"
cDesc2  := "tos."
cDesc3  :=""
limite  := 132
Tamanho :="G"
cString :="SEA"
cRodaTxt:= Space(10)

titulo := "Emiss„o de Borderos de Pagamentos"
aReturn := { "Zebrado", 1,"Administracao",1, 2, 1, "",1 }
nomeprog:="CRW710"
aLinha  := { }
nLastKey := 0
cPerg    :="FIN710"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 						    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("FIN710",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para parametros						³
//³ mv_par01				// Do Bordero						³
//³ mv_par02				// At‚ o Bordero					³
//³ mv_par03				// Data para d‚bito					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a data para debito com a data base do sistema	    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX1")
If dbSeek ("FIN710"+"03")  // Busca a pergunta para mv_par03
	Reclock("SX1",.F.)
	Replace X1_CNT01 With "'"+dtoc(dDataBase)+"'"
	MsUnlock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "CRW710"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| Fa710Imp()},titulo)

//fa710Imp()

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ fa710Imp ³ Autor ³ Wagner Xavier 	    ³ Data ³ 05.10.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bordero de Pagamento.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ fa710imp 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	    ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Motivo da Alteracao				  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Cristiane   ³06122005³      ³linhas 38 Alterei o indice de 2 para 3 e  ³±±
±±³            ³06122005³      ³coloquei E2_parcela 					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA710Imp()

tamanho           :="G"
nTotValor := 0
lCheque           := .f.
lBaixa            := .f.
cNumConta := CriaVar("EA_NUMCON")
lNew                      := .F.
lAbatimento := .F.
nAbat             := 0
dPgto := CTOD("")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cbtxt 	:= SPACE(10)
cbcont	:= 0
li := 80
m_pag 	:= 1

dbSelectArea("SEA")
dbSetOrder( 1 )
dbSeek(xFILIAL() + mv_par01,.T.)

nTipo := aReturn[4]
nContador := 0

lNew := .T.

While !Eof() .And. xFILIAL("SEA") == EA_FILIAL .And. EA_NUMBOR <= mv_par02
	
	cNumBor := SEA->EA_NUMBOR
	
	IF Empty(EA_NUMBOR)
		dbSkip()
		Loop
	End
	
	IF SEA->EA_CART != "P"
		dbSkip()
		Loop
	End
	
	lCheque := .f.
	lBaixa  := .f.
	cModelo := SEA->EA_MODELO
	dbSelectArea("SE2")
	cLoja := Iif (Empty(SEA->EA_LOJA) , "" , SEA->EA_LOJA)
	dbsetOrder(12)
	dbSeek(xFILIAL()+SEA->EA_PREFIXO+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_TIPO+SEA->EA_FORNECE+cLoja+SEA->EA_NUMBOR)
	dbSelectArea( "SE5" )
	dbSetOrder(2)
	dbSeek(xFILIAL()+"VL"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE)
	
	While !Eof() .and. ;
		E5_FILIAL	== xFILIAL("SE5")  .and. ;
		E5_TIPODOC	== "VL"            .and. ;
		E5_PREFIXO	== SE2->E2_PREFIXO .and. ;
		E5_NUMERO	== SE2->E2_NUM 	 .and. ;
		E5_PARCELA	== SE2->E2_PARCELA .and. ;
		E5_TIPO		== SE2->E2_TIPO	 .and. ;
		E5_DATA		== SE2->E2_BAIXA	 .and. ;
		E5_CLIFOR	== SE2->E2_FORNECE .and. ;
		E5_LOJA		== cLoja
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ S¢ considera baixas que nao possuem estorno   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If SubStr(E5_DOCUMEN,1,6) == cNumBor
			lBaixa := .t.
			Exit
		End
		dbSkip()
	End
	If !lBaixa
		If (dbSeek(xFILIAL()+"BA"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+DtoS(SE2->E2_BAIXA)+SE2->E2_FORNECE))
			While !Eof() .and. ;
				E5_FILIAL	== xFILIAL("SE5")  .and. ;
				E5_TIPODOC	== "BA"            .and. ;
				E5_PREFIXO	== SE2->E2_PREFIXO .and. ;
				E5_NUMERO	== SE2->E2_NUM 	   .and. ;
				E5_PARCELA	== SE2->E2_PARCELA .and. ;
				E5_TIPO		== SE2->E2_TIPO	   .and. ;
				E5_DATA		== SE2->E2_BAIXA   .and. ;
				E5_CLIFOR	== SE2->E2_FORNECE .and. ;
				E5_LOJA		== SE2->E2_LOJA
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ S¢ considera baixas que nao possuem estorno   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

				If SubStr(E5_DOCUMEN,1,6) == cNumBor
					lBaixa := .t.
					Exit
				Endif
				dbSkip()
			End
		End
	End
	dbSelectArea("SEF")
	DbSetOrder(3)
	If (dbSeek(xFILIAL()+SE5->E5_PREFIXO+SE5->E5_DOCUMEN+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CONTA+SE5->E5_SEQ))
		lCheque := .t.
	End
	dbSelectArea("SA2")
	dbSeek( xFILIAL()+SE2->E2_FORNECE+SE2->E2_LOJA )
	dbSelectArea("SEA")
	
	IF li > 55 .Or. lNew
		fr710Cabec()
		m_pag := m_pag + 1
		lNew := .F.
	End
	
	lAbatimento := SubStr(SEA->EA_TIPO,3,1) == "-"
	If lAbatimento
		nAbat 	:= SE2->E2_SALDO
	EndIf
	
	If !lAbatimento
		li := li + 1
		@li, 0 PSAY SEA->EA_PREFIXO
		@li, 4 PSAY SEA->EA_NUM
		@li,17 PSAY SEA->EA_PARCELA
		
		DbSelectArea("SZ1")
		DbSetOrder(3) // Cristiane 06/12/05 mudei do indice 2 para 3 e incluir os campos no dbseek.
		If DbSeek(xFilial("SZ1")+SEA->EA_NUM+SEA->EA_PARCELA+SEA->EA_PREFIXO+SEA->EA_FORNECE+SEA->EA_LOJA)
			cCRWUsulib  := SZ1->Z1_USULIB
			cCRWUsusol  := SZ1->Z1_USUAR
		Else
			cCRWUsulib  := "Sem divergencia"
			cCRWUsusol  := ""
		Endif
		
	EndIf
	cNumConta := SEA->EA_NUMCON
	
	If SEA->EA_MODELO $ "CH/02"
		dbSelectArea("SEA")
		If ! lAbatimento
			If lCheque
				@li,20 PSAY SubStr(SEF->EF_BENEF,1, 33)
			Elseif lBaixa
				@li,20 PSAY SubStr(SE5->E5_BENEF,1, 33)
			Else
				@li,20 PSAY SubStr(SA2->A2_NOME,1, 33)
			End
		EndIf
		
		dbSelectArea("SA6")
		If lBaixa
			dbSeek(xFILIAL("SA6")+SE5->E5_BANCO)
		Else
			dbSeek(xFILIAL("SA6")+SE2->E2_PORTADO)
		End
		dbSelectArea("SEA")
		If ! lAbatimento
			@li,55 PSAY SA6->A6_NREDUZ
			@li,71 PSAY SE2->E2_VENCREA
			dPgto := SE2->E2_VENCREA
			If lCheque
				@li,82 PSAY "CH. " + SEF->EF_NUM
			End
		EndIf
		If lBaixa
			If ! lAbatimento
				@li,102 PSAY SE5->E5_VALOR - nAbat	Picture "@E 99999,999,999.99"
				nAbat := 0
				@li,120 PSAY cCRWUsusol
				@li,136 PSAY cCRWUsulib
			EndIf
			nTotValor := nTotValor + SE5->E5_VALOR
			nColunaTotal := 102
		Else
			If ! lAbatimento
				@li,100 PSAY SE2->E2_SALDO - nAbat Picture "@E 99999,999,999.99"
				@li,120 PSAY cCRWUsusol
				@li,130 PSAY cCRWUsulib
				nAbat := 0
				nTotValor := nTotValor + SE2->E2_SALDO
			Else
				nTotValor := nTotValor - SE2->E2_SALDO
			End
			nColunaTotal := 102
		End
		
	Elseif SEA->EA_MODELO $ "CT/30"
		If !lAbatimento
			@li,20 PSAY SubStr(SA2->A2_NOME,1, 33)
			@li,55 PSAY SE2->E2_VENCREA
			dPgto := SE2->E2_VENCREA
			If lCheque
				@li,78 PSAY SEF->EF_NUM
			End
		EndIf
		If lBaixa
			If ! lAbatimento
				@li,94 PSAY SE5->E5_VALOR - nAbat Picture "@E 99999,999,999.99"
				@li,112 PSAY cCRWUsusol
				@li,128 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			nTotValor := nTotValor + SE5->E5_VALOR
		Else
			If ! lAbatimento
				@li,094 PSAY SE2->E2_SALDO - nAbat Picture "@E 99999,999,999.99"
				@li,112 PSAY cCRWUsusol
				@li,128 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			if lAbatimento
				nTotValor := nTotValor - SE2->E2_SALDO
			Else
				nTotValor := nTotValor + SE2->E2_SALDO
			End
		End
		nColunaTotal := 94
		
	Elseif SEA->EA_MODELO $ "CP/31"
		If ! lAbatimento
			@li,20 PSAY SubStr(SA2->A2_NOME,1, 33)
		EndIf
		dbSelectArea("SA6")
		dbSeek( xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea("SEA")
		If ! lAbatimento
			@li,55 PSAY SA6->A6_NREDUZ
			@li,71 PSAY SE2->E2_VENCREA
			@li,83 PSAY SE2->E2_NUMBCO
			dPgto := SE2->E2_VENCREA
		EndIf
		If lBaixa
			If ! lAbatimento
				@li,99 PSAY SE5->E5_VALOR - nAbat Picture "@E 99999,999,999.99"
				@li,117 PSAY cCRWUsusol
				@li,133 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			nTotValor := nTotValor + SE5->E5_VALOR
		Else
			If !lAbatimento
				@li,099 PSAY SE2->E2_SALDO - nAbat Picture "@E 99999,999,999.99"
				@li,117 PSAY cCRWUsusol
				@li,133 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			If lAbatimento
				nTotValor := nTotValor - SE2->E2_SALDO
			Else
				nTotValor := nTotValor + SE2->E2_SALDO
			End
		End
		nColunaTotal := 99
		
	Elseif SEA->EA_MODELO $ "CC/01/03/04/05/10"
		dbSelectArea( "SA6" )
		dbSeek( xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea( "SEA" )
		If ! lAbatimento
			@li,20  PSAY SA6->A6_NREDUZ
			@li,36  PSAY SA2->A2_BANCO + " " + SA2->A2_AGENCIA + " " + SA2->A2_NUMCON
			@li,60  PSAY SubStr(SA2->A2_NOME, 1, 40 )
			@li,101 PSAY SE2->E2_VENCREA
			dPgto := SE2->E2_VENCREA
		EndIf
		If lBaixa
			If ! lAbatimento
				@li,112 PSAY SE5->E5_VALOR - nAbat Picture "@E 99999,999,999.99"
				@li,129 PSAY cCRWUsusol
				@li,145 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			nTotValor := nTotValor + SE5->E5_VALOR
		Else
			If ! lAbatimento
				@li,112 PSAY SE2->E2_SALDO - nAbat Picture "@E 99999,999,999.99"
				@li,129 PSAY cCRWUsusol
				@li,145 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			If lAbatimento
				nTotValor := nTotValor - SE2->E2_SALDO
			Else
				nTotValor := nTotValor + SE2->E2_SALDO
			End
		End
		nColunaTotal := 112
	Else
		If ! lAbatimento
			@li,20 PSAY SubStr(SA2->A2_NOME,1, 33)
		EndIf
		dbSelectArea("SA6")
		dbSeek(xFILIAL()+SE2->E2_PORTADO)
		dbSelectArea("SEA")
		If !lAbatimento
			@li,55 PSAY SA6->A6_NREDUZ
			@li,71 PSAY SE2->E2_VENCREA
			@li,84 PSAY SE2->E2_NUMBCO
			dPgto := SE2->E2_VENCREA
		EndIf
		
		If lBaixa
			If ! lAbatimento
				@li,100 PSAY SE5->E5_VALOR - nAbat Picture "@E 99999,999,999.99"
				@li,118 PSAY cCRWUsusol
				@li,134 PSAY cCRWUsulib
				nAbat := 0
			EndIf
			nTotValor := nTotValor + SE5->E5_VALOR
		Else
			If ! lAbatimento
				@li,100 PSAY SE2->E2_SALDO - nAbat Picture "@E 99999,999,999.99"
				@li,118 PSAY cCRWUsusol
				@li,134 PSAY cCRWUsulib
				nAbat := 0
			Endif
			
			If lAbatimento
				nTotValor := nTotValor - SE2->E2_SALDO
			Else
				nTotValor := nTotValor + SE2->E2_SALDO
			End
		End
		nColunaTotal := 100
	End
	dbSelectArea("SEA")
	dbSkip()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se n„o h  mais registros v lidos a analisar.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DO WHILE !Eof() .And. xFILIAL("SEA") == EA_FILIAL .And. EA_NUMBOR <= mv_par02 ;
		.and. (Empty(EA_NUMBOR) .or. SEA->EA_CART != "P")
		dbSkip( )
	ENDDO
	
	If cNumBor != SEA->EA_NUMBOR
		lNew := .T. 							// Novo bordero a ser impresso
		If li != 80
			li := li + 2
			@li,    0 PSAY Replicate("-",162)
			li := li + 1
			@li, 75 PSAY "TOTAL GERAL ..... "
			@li,nColunaTotal PSAY nTotValor picture "@E 99999,999,999.99"
			cExtenso := Extenso( nTotValor, .F., 1 )
			li := li + 2
			@li,	1 PSAY Trim(SubStr(cExtenso,1,100))
			If Len(Trim(cExtenso)) > 100
				li := li + 1
				@li, 0 PSAY SubStr(cExtenso,101,Len(Trim(cExtenso))-100)
			End
			li := li + 2
			If cModelo $ "CH/02"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A EMITIR OS CHEQUES NOMINATIVOS AOS BENEFICIARIOS EM REFERENCIA,"
				li := li + 1
				@li, 0 PSAY "DEBITANDO EM NOSSA CONTA CORRENTE NO DIA " + DtoC(dPgto)
				li := li + 1
				@li, 0 PSAY "PELO VALOR ACIMA TOTALIZADO."
			Elseif cModelo $ "CT/30"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS ACIMA RELACIONADOS EM NOSSA"
				li := li + 1
				@li, 0 PSAY "CONTA MOVIMENTO NO DIA " + DtoC(dPgto) + ", PELO VALOR ACIMA TOTALIZADO."
			Elseif cModelo $ "CP/31"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA"
				li := li + 1
				@li, 0 PSAY "CONTA CORRENTE NUM. " + cNumConta + " NO DIA " + DtoC(dPgto) + " PELO VALOR ACIMA TOTALIZADO."
			Elseif cModelo $ "CC/01/03/04/05/10"
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A EMITIREM ORDEM DE PAGAMENTO, OU DOC PARA OS BANCOS/CONTAS ACIMA."
				li := li + 1
				@li, 0 PSAY "DOS TITULOS RESPECTIVOS DEBITANDO EM NOSSA C/CORRENTE NUM " + cNumConta
				li := li + 1
				@li, 0 PSAY "NO DIA " + dToC(dPgto) + " PELO VALOR ACIMA TOTALIZADO."
			Else
				@li, 0 PSAY "AUTORIZAMOS V.SAS. A PAGAR OS TITULOS EM REFERENCIA, LEVANDO A DEBITO DE NOSSA"
				li := li + 1
				@li, 0 PSAY "CONTA CORRENTE NUM. " + cNumConta + " NO DIA " + DtoC(dPgto) + " PELO VALOR ACIMA TOTALIZADO."
			End
			li := li + 3
			@li,60 PSAY "----------------------------"
			li := li + 1
			@li,60 PSAY SM0->M0_NOMECOM
			li := li + 1
			@li, 0 PSAY " "
			nTotValor := 0
		End
	EndIf
End

//Roda(0,Space(10),Tamanho)  //Incluido por Felipe 24/05/04 conforme chamado 784
//Roda(,,Tamanho)

Set Device To Screen
dbSelectArea("SE5")
dbSetOrder(1)
dbSelectArea("SE2")
dbSetOrder(1)
Set Filter To
If aReturn[5] == 1
	Set Printer To
	dbCommit()
	Ourspool(wnrel)
End

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fr710cabec³ Autor ³ Wagner Xavier 	    ³ Data ³ 24.05.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cabe‡alho do Bordero 					    			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³fr710cabec() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fr710cabec()  

Set Device to Printer

@00,00 PSAY chr(15)  //AvalImp(132)

If cModelo $ "CH/02" // Tabela("58",cModelo)
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO PC B E N E F I C I A R I O                  BANCO           DT.VENC  HISTORICO               VALOR A PAGAR USU.SOLUC.  USU.LIB.FINAL"
Elseif cModelo $ "CT/30"
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO PC B E N E F I C I A R I O                   DT.VENC BCO AGENCIA NUM CHEQUE         VALOR A PAGAR  USU.SOLUC.     USU.LIB.FINAL"
Elseif cModelo $ "CP/31"
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO PC B E N E F I C I A R I O                  BANCO           DT.VENC  NUM.CHEQUE        VALOR  A PAGAR  USU.SOLUC.     USU.LIB.FINAL"
ElseIf cModelo $ "CC/01/03/04/05/10"
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO PC B A N C O       BCO AGENC NUMERO CONTA  B E N E F I C I A R I O                  DT.VENC            VALOR A PAGAR  USU.SOLUC.      USU.LIB.FINAL"
Else
	cTexto := Tabela("58",@cModelo)
	cCabecalho := "PRF NUMERO PC B E N E F I C I A R I O                  BANCO           DT.VENC  NUM.CHEQUE        VALOR  A PAGAR  USU.SOLUC.      USU.LIB.FINAL"
End

dbSelectArea("SA6")
dbSeek(xFILIAL()+SEA->EA_PORTADO+SEA->EA_AGEDEP+SEA->EA_NUMCON)
@0 ,	0 PSAY  Sm0-> m0_nome
@0 , 45 PSAY "AUTORIZACAO PARA PAGAMENTO DE COMPROMISSOS"
@0 ,114 PSAY "EMISSAO : " + DtoC(dDataBase)
@1,  50 PSAY cTexto
@1, 114 PSAY "RELACAO : " + SEA -> EA_NUMBOR
@4,     0 PSAY "AO " + SA6 -> A6_NOME
@5,     0 PSAY "AGENCIA : " + SA6->A6_AGENCIA
@6,	0 PSAY SA6->A6_END + " " + SA6->A6_MUN + " " + SA6->A6_EST
@8,	0 PSAY cCabecalho
@9,     0 PSAY Replicate("-",162)
li := 09
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fa710DtDeb³ Autor ³ Mauricio Pequim Jr.	³ Data ³ 12.01.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da data de d‚bito para o bordero				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³fa710DtDeb() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fa710DtDeb()

lRet := .T.
lRet := IIf (mv_par03 < dDataBase, .F. , .T. )
Return lRet
