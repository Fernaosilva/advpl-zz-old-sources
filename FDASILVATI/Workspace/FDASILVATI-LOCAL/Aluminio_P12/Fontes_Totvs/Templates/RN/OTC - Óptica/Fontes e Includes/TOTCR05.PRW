#INCLUDE "TOTCR05.ch"
#INCLUDE "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCR05    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Eficiencia de Cobranca (titulos com dias de atraso) 	 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCR05()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1         := STR0001 //"Este programa emite a relacao dos titulos baixados"
Local cDesc2         := STR0002 //"com atraso de acordo com parametro"
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := STR0003 //"Relacao de Baixas"
Local imprime        := .T.
Local aOrd           := {}
Local li         := 80
Private tamanho      := "M"
Private cabec1
Private cabec2
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 132
Private nomeprog     := "TOTCR05"
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbtxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "TOTCR05"
Private cString      := "SE5"
Private cNomeArq
Private aLinha       := { }
Private cPerg        := "OTCR05"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o SE5 com outro alias para ser filtrado porque a funcao³
//³ TemBxCanc() utilizara o SE5 sem filtro.					    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !( ChkFile("SE5",.F.,"NEWSE5") )
	Return(Nil)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                     ³
//³ mv_par01            // da data da baixa                  ³
//³ mv_par02            // at‚ a data da baixa               ³
//³ mv_par03            // Cons filiais abaixo               ³
//³ mv_par04            // da filial                         ³
//³ mv_par05            // ate a filial                      ³
//³ mv_par06            // da loja                           ³
//³ mv_par07            // Ate a loja                        ³
//³ mv_par08            // Imprimir tipos                    ³
//³ mv_par09            // Atraso                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a fun‡„o SETPRINT                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	dbSelectArea("NEWSE5")
	dbCloseArea()
	Return(Nil)
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	dbSelectArea("NEWSE5")
	dbCloseArea()
	Return(Nil)
EndIf

nTipo := If(aReturn[4]==1,15,18)

cFilterUser := aReturn[7]

RptStatus({|lEnd| Fa190Imp(@lEnd,wnRel,cString)},Titulo)
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FA190Imp ³ Autor ³ Wagner Xavier         ³ Data ³ 05.10.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rela‡„o das baixas                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA190Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³          ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³          ³ cString - Mensagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA190Imp(lEnd,wnRel,cString)

Local nValor:=0,nDesc:=0,nJuros:=0,nCM:=0,nMulta:=0,dData,nVlMovFin:=0
Local nMotBxCH:=0,nMotBxCHP:=0,nMotBxCC:=0,nMotBxDI:=0,nMotBxOU:=0
Local nTotValor:=0,nTotDesc:=0,nTotJuros:=0,nTotMulta:=0,nTotCm:=0,nTotOrig:=0,nTotBaixado:=0,nTotMovFin:=0,nTotComp:=0
Local nGerValor:=0,nGerDesc:=0,nGerJuros:=0,nGerMulta:=0,nGerCm:=0,nGerOrig:=0,nGerBaixado:=0,nGerMovFin:=0,nGerComp:=0
Local nFilOrig:=0,nFilJuros:=0,nFilMulta:=0,nFilCM:=0,nFilDesc:=0
Local nFilAbat:=0,nFilValor:=0,nFilBaixado:=0,nFilMovFin:=0,nFilComp:=0
Local cBanco,cNatureza,cAnterior,cCliFor,nCT:=0,dDigit,cLoja
Local lContinua:=.T.
Local lBxTit:=.F.
Local aCampos := {},cNomArq1:="",nVlr,cLinha,lOriginal:=.T.
Local nAbat := 0
Local nTotAbat := 0
Local nGerAbat := 0
Local cMotBxImp := " "
Local cHistorico
Local lManual := .f.
Local cTipodoc
Local nRecSe5 := 0
Local dDtMovFin
Local cRecPag
Local nRecEmp    := SM0->(Recno())
Local nTimes     := 0
Local aMotBx     := ReadMotBx()
Local cMotBaixa  := CRIAVAR("E5_MOTBX")
Local cFilNome   := Space(15)
Local cCliFor190 := ""
Local aTam       := TamSX3("E1_CLIENTE")
Local aColu      := {}
Local nDecs	     := GetMv("MV_CENT")
Local nMoedaBco  := 1
Local nMoeda     := 1
Local lCarteira

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 80
m_pag    := 1
cSuf	 := Str(1,1)
cMoeda   := MV_MOEDA&cSuf
cCond3	 := ".T."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := STR0006+Alltrim(str(mv_par09))+STR0007 //"Titulos Recebidos com pelo menos "###" dias de atraso"
// Analitico/Sintetico
if mv_par10 == 1
    cabec1 := STR0008  //"Pr  Numero P TP Client Nome Cliente        Vencto    Dt Baixa   Vlr.Orig Tx.Perma    Multa Descontos  Total Rec Bco Mot.Bx    Num. Os"
else
	cabec1 := "                                                                             Vlr.Orig Tx.Perma    Multa Descontos  Total Recebido"
endif
cabec2 := ""

DbSelectArea("NEWSE5")
cFilSE5 := 'E5_RECPAG=='+'"R"'+'.and.'
cFilSE5 += 'DTOS(E5_DATA)>='+'"'+dtos(mv_par01)+'"'+'.and.DTOS(E5_DATA)<='+'"'+dtos(mv_par02)+'".and.'
cFilSE5 += 'E5_LOJA>='+'"'+mv_par06+'"'+'.and.E5_LOJA<='+'"'+mv_par07+'"'
If  !Empty(mv_par08)
	cFilSE5 += '".and.'+'E5_TIPO$'+'"'+mv_par08+'"'
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array para arquivo de trabalho    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{STR0009,"C",80,0 } ) //"LINHA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de Trabalho   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNomArq1 := CriaTrab(aCampos)
dbUseArea( .T.,, cNomArq1, "Trb", if(.F. .OR. .F., !.F., NIL), .F. )
IndRegua("TRB",cNomArq1,STR0009,,,STR0010) //"LINHA"###"Selecionando Registros..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui valores as variaveis ref a filiais                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par03 == 2
	cFilDe := cFilAnt
	cFilAte:= cFilAnt
Else
	cFilDe := mv_par04	// Todas as filiais
	cFilAte:= mv_par05
EndIf

aColu := Iif(aTam[1] > 6,{023,027,040,042,000,022},{000,004,011,013,016,023})

DbSelectArea("SM0")
DbSeek(cEmpAnt+cFilDe,.T.)

While !Eof() .and. M0_CODIGO == cEmpAnt .and. M0_CODFIL <= cFilAte
	cFilAnt := SM0->M0_CODFIL
	cFilNome:= SM0->M0_FILIAL
	
	nTimes++
	
	DbSelectArea("NEWSE5")
	cCondicao := "E5_DATA >= mv_par01 .and. E5_DATA <= mv_par02"
	cCond2 := "E5_DATA"
	
	DbSelectArea("NEWSE5")
	If nTimes == 1
		titulo += STR0011 //" por data de pagamento"
		#IFDEF TOP
			MsFilter(cFilSE5)      
		#ENDIF
	EndIf
	DbSetOrder(1)
	DbSeek(xFilial("SE5")+Dtos(mv_par01),.T.)
	
	SetRegua(RecCount())
	
	While NEWSE5->(!Eof()) .And. NEWSE5->E5_FILIAL==xFilial("SE5") .And. &cCondicao .and. lContinua
		If lEnd
			@PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
			lContinua:=.F.
			Exit
		EndIf
		
		IncRegua()
		
		IF NEWSE5->E5_SITUACA == "C" .or. NEWSE5->E5_TIPODOC $ "TR#TE" .or.;
			(NEWSE5->E5_TIPODOC == "CD" .and. NEWSE5->E5_VENCTO > NEWSE5->E5_DATA)
			NEWSE5->(dbSkip())
			Loop
		Endif
		
		If (NEWSE5->E5_RECPAG == "R" .and. ! (NEWSE5->E5_TIPO $ "PA /"+MV_CPNEG )) .or. ;	//Titulo normal
			(NEWSE5->E5_RECPAG == "P" .and.   (NEWSE5->E5_TIPO $ "RA /"+MV_CRNEG )) 	//Adiantamento
			lCarteira := "R"
		Else
			lCarteira := "P"
		Endif
		
		IF lCarteira == "P" 	//Nao eh recebimento
			NEWSE5->( dbSkip())
			Loop
		Endif
		
		If NEWSE5->E5_RECPAG == "R"
			If (NEWSE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG) .and.;
				NEWSE5->E5_MOTBX == "CMP"
				NEWSE5->( dbSkip() )
				LOOP
			EndIF
		EndIF
		
		If NEWSE5->E5_RECPAG == "P"
			If (NEWSE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG) .and.;
				NEWSE5->E5_MOTBX == "CMP"
				NEWSE5->( dbSkip() )
				LOOP
			EndIF
		EndIF
		
		If cPaisLoc	# "BRA".And.!Empty(NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA)
			SA6->(DbSetOrder(1))
			SA6->(DbSeek(xFilial()+NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA))
			nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
		Else
			nMoedaBco	:=	1
		Endif
		
		cAnterior 	:= &cCond2
		nTotValor	:= 0
		nTotDesc	:= 0
		nTotJuros	:= 0
		nTotMulta	:= 0
		nTotCM		:= 0
		nCT			:= 0
		nTotOrig	:= 0
		nTotBaixado	:= 0
		nTotAbat  	:= 0
		nTotMovFin	:= 0
		nTotComp	:= 0
		
		nTotBxCH	:= 0
		nTotBxCHP	:= 0
		nTotBxCC	:= 0
		nTotBxDI	:= 0
		nTotBxOU	:= 0
		
		
		While NEWSE5->(!EOF()) .and. &cCond2=cAnterior .and. NEWSE5->E5_FILIAL=xFilial("SE5") .and. lContinua
			
			lManual := .f.
			
			IF NEWSE5->E5_SITUACA == "C" .or. NEWSE5->E5_TIPODOC $ "TR#TE" .or. ;
				( NEWSE5->E5_TIPODOC == "CD" .and. NEWSE5->E5_VENCTO > NEWSE5->E5_DATA )
				NEWSE5->(dbSkip())
				Loop
			Endif
			
			IF lEnd
				@PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
				lContinua:=.F.
				Exit
			EndIF
			
			If Empty(NEWSE5->E5_TIPODOC)
				lManual := .t.
			EndIf
			
			If Empty(NEWSE5->E5_NUMERO)
				lManual := .t.
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Na versao TOP reposiciona o SE5 porque a TemBXCanc utiliza o     ³
			//³ SE5 posicionado para a montagem da query.                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			#IFDEF TOP
				DbSelectArea("SE5")
				DbSetOrder(7)
				DbSeek(NEWSE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
				DbSelectArea("NEWSE5")
			#ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe estorno para esta baixa                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TemBxCanc(NEWSE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
				DbSelectArea("NEWSE5")
				NEWSE5->(DbSkip())
				Loop
			EndIf
			
			If cPaisLoc	# "BRA".And.!Empty(NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA)
				SA6->(DbSetOrder(1))
				SA6->(DbSeek(xFilial()+NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA))
				nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
			Else
				nMoedaBco	:=	1
			Endif
			
			dbSelectArea("NEWSE5")
			cNumero    	:= NEWSE5->E5_NUMERO
			cPrefixo   	:= NEWSE5->E5_PREFIXO
			cParcela   	:= NEWSE5->E5_PARCELA
			dBaixa     	:= NEWSE5->E5_DATA
			cBanco     	:= NEWSE5->E5_BANCO
			cNatureza  	:= NEWSE5->E5_NATUREZ
			cCliFor    	:= NEWSE5->E5_BENEF
			cLoja      	:= NEWSE5->E5_LOJA
			cSeq       	:= NEWSE5->E5_SEQ
			cNumCheq   	:= NEWSE5->E5_NUMCHEQ
			cRecPag 	:= NEWSE5->E5_RECPAG
			cMotBaixa	:= NEWSE5->E5_MOTBX
			cE5TIPO 	:= NEWSE5->E5_TIPO
			cE5MOEDA	:= NEWSE5->E5_MOEDA
			If !Empty(NEWSE5->E5_NUMERO)
				If (NEWSE5->E5_RECPAG == "R" .and. !(NEWSE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG)) .or. ;
					(NEWSE5->E5_RECPAG == "P" .and. NEWSE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG)
					dbSelectArea( "SA1")
					DbSetOrder(1)
					If dbSeek(xFilial("SA1")+NEWSE5->E5_CLIFOR+NEWSE5->E5_LOJA)
						cCliFor := SA1->A1_NREDUZ
					EndIF
				Else
					dbSelectArea( "SA2")
					DbSetOrder(1)
					If dbSeek(xFilial("SA2")+NEWSE5->E5_CLIFOR+NEWSE5->E5_LOJA)
						cCliFor := SA2->A2_NREDUZ
					EndIF
				EndIF
			EndIF
			
			dbSelectArea("NEWSE5")
			cCheque    := NEWSE5->E5_NUMCHEQ
			cTipo      := NEWSE5->E5_TIPO
			cFornece   := NEWSE5->E5_CLIFOR
			cLoja      := NEWSE5->E5_LOJA
			dDigit     := NEWSE5->E5_DTDIGIT
			lBxTit	  := .F.
			
			If (NEWSE5->E5_RECPAG == "R" .and. ! (NEWSE5->E5_TIPO $ "PA /"+MV_CPNEG )) .or. ;	//Titulo normal
				(NEWSE5->E5_RECPAG == "P" .and.   (NEWSE5->E5_TIPO $ "RA /"+MV_CRNEG )) 	//Adiantamento
				dbSelectArea("SE1")
				DbSetOrder(1)
				lBxTit := MsSeek(cFilial+cPrefixo+cNumero+cParcela+cTipo)
				lCarteira := "R"
				dDtMovFin := IIF (lManual,CTOD("//"), DataValida(SE1->E1_VENCTO,.T.))
				While SE1->(!Eof()) .and. SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO==cPrefixo+cNumero+cParcela+cTipo
					If SE1->E1_CLIENTE == cFornece .And. SE1->E1_LOJA == cLoja	// Cliente igual, Ok
						Exit
					Endif
					SE1->( dbSkip() )
				EndDo
				cCond3:="E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DtoS(E5_DATA)+E5_SEQ+E5_NUMCHEQ==cPrefixo+cNumero+cParcela+cTipo+DtoS(dBaixa)+cSeq+cNumCheq"
				Store 0 To nDesc,nJuros,nValor,nMulta,nCM,nVlMovFin,nMotBxCH,nMotBxCHP,nMotBxCC,nMotBxDI,nMotBxOU
				
			Else
				dbSelectArea("SE2")
				DbSetOrder(1)
				lCarteira := "P"
				lBxTit := dbSeek(cFilial+cPrefixo+cNumero+cParcela+cTipo+cFornece+cLoja)
				dDtMovFin := IIF(lManual,CTOD("//"),DataValida(SE2->E2_VENCTO,.T.))
				cCond3:="E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+DtoS(E5_DATA)+E5_SEQ+E5_NUMCHEQ==cPrefixo+cNumero+cParcela+cTipo+cFornece+DtoS(dBaixa)+cSeq+cNumCheq"
				Store 0 To nDesc,nJuros,nValor,nMulta,nCM,nVlMovFin,nMotBxCH,nMotBxCHP,nMotBxCC,nMotBxDI,nMotBxOU
				cCheque    := Iif(Empty(NEWSE5->E5_NUMCHEQ),SE2->E2_NUMBCO,NEWSE5->E5_NUMCHEQ)
			Endif
			dbSelectArea("NEWSE5")
			IncRegua()
			While NEWSE5->( !Eof()) .and. &cCond3 .and. lContinua
				
				cTipodoc   := NEWSE5->E5_TIPODOC
				
				cHistorico := Space(40)
				
				IF lEnd
					@PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
					lContinua:=.F.
					Exit
				EndIF
				
				IncRegua()
				
				If NEWSE5->E5_SITUACA == "C" .or. NEWSE5->E5_LOJA != cLoja
					NEWSE5->( dbSkip() )
					Loop
				EndIF
				
				
				If NEWSE5->E5_TIPODOC == "TR"
					NEWSE5->( dbSkip() )
					Loop
				Endif
				
				If !lManual .and.  ;
					(NEWSE5->E5_RECPAG == "R" .and. !(NEWSE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG))
				Endif
				
				nAtraso:=SE1->E1_BAIXA-SE1->E1_VENCTO
				IF nAtraso < mv_par09
					NEWSE5->(dbSkip())
					Loop
				ENDIF
				
				IF lCarteira == "P" 	//Nao ‚ recebimento
					NEWSE5->(dbSkip())
					Loop
				Endif
				
				If NEWSE5->E5_RECPAG == "R"
					If (NEWSE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG) .and.;
						NEWSE5->E5_MOTBX == "CMP"
						NEWSE5->( dbSkip() )
						LOOP
					EndIF
				EndIF
				
				If NEWSE5->E5_RECPAG == "P"
					If (NEWSE5->E5_TIPO $ MVPAGANT+"/"+MV_CPNEG) .and.;
						NEWSE5->E5_MOTBX == "CMP"
						NEWSE5->( dbSkip() )
						Loop
					EndIf
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Na versao TOP reposiciona o SE5 porque a TemBXCanc utiliza o     ³
				//³ SE5 posicionado para a montagem da query.                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				#IFDEF TOP
					DbSelectArea("SE5")
					DbSetOrder(7)
					DbSeek(NEWSE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
					DbSelectArea("NEWSE5")
				#ENDIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe estorno para esta baixa                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If TemBxCanc(NEWSE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
					DbSelectArea("NEWSE5")
					NEWSE5->(DbSkip())
					Loop
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Considera filtro do usuario                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("NEWSE5")
				If !Empty(cFilterUser).and.!(&cFilterUser)
					NEWSE5->(dbSkip())
					Loop
				Endif
				
				If cPaisLoc	# "BRA".And.!Empty(NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA)
					SA6->(DbSetOrder(1))
					SA6->(DbSeek(xFilial()+NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA))
					nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
				Else
					nMoedaBco	:=	1
				Endif
				
				dBaixa     	:= NEWSE5->E5_DATA
				cBanco     	:= NEWSE5->E5_BANCO
				cNatureza  	:= NEWSE5->E5_NATUREZ
				cCliFor    	:= NEWSE5->E5_BENEF
				cLoja      	:= NEWSE5->E5_LOJA
				cSeq       	:= NEWSE5->E5_SEQ
				cNumCheq   	:= NEWSE5->E5_NUMCHEQ
				cRecPag 	:= NEWSE5->E5_RECPAG
				cMotBaixa	:= NEWSE5->E5_MOTBX
				cE5TIPO  	:= NEWSE5->E5_TIPO
				cE5MOEDA 	:= NEWSE5->E5_MOEDA
				cTipo190	:= NEWSE5->E5_TIPO
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Obter moeda da conta no Banco.                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPaisLoc	# "BRA".And.!Empty(NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA)
					SA6->(DbSetOrder(1))
					SA6->(MsSeek(xFilial()+NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA))
					nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
				Else
					nMoedaBco	:=	1
				Endif
				dbSelectArea("SM2")
				dbSetOrder(1)
				dbSeek(NEWSE5->E5_DATA)
				dbSelectArea("NEWSE5")
				nRecSe5:=Recno()
				
				Do Case
					Case NEWSE5->E5_TIPODOC $ "DC/D2"
						nDesc+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
					Case NEWSE5->E5_TIPODOC $ "JR/J2/TL"
						nJuros+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
					Case NEWSE5->E5_TIPODOC $ "VL/V2/BA/RA/PA/CP"
						cHistorico := NEWSE5->E5_HISTOR
						nValor+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
					Case NEWSE5->E5_TIPODOC $ "MT/M2"
						nMulta+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
					Case NEWSE5->E5_TIPODOC $ "CM/C2"
						nCM+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
					OtherWise
						If alltrim(cMotbaixa) == "" .AND. AllTrim(cE5MOEDA) == "CH"
							nMotbxCH+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
						ElseIf alltrim(cMotbaixa) == "" .AND. AllTrim(cE5MOEDA) $ "CC|CD"
							nMotbxCC+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
						ElseIf alltrim(cMotbaixa) == "" .AND. AllTrim(cE5MOEDA) $ "M1|R$"
							nMotbxDI+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
						ElseIf alltrim(cMotbaixa) == "" .AND. !AllTrim(cE5MOEDA) $ "CH|CC|CD|M1|R$"
							nMotbxOU+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
						EndIf
						
						nVlMovFin+=Iif(nMoedaBco==1,NEWSE5->E5_VALOR,xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1))
						cHistorico := Iif(Empty(NEWSE5->E5_HISTOR),STR0013,NEWSE5->E5_HISTOR) //"MOV FIN MANUAL"
						cNatureza  	:= NEWSE5->E5_NATUREZ
				EndCase
				dbSkip()
				If lManual		// forca a saida do looping se for mov manual
					Exit
				Endif
			EndDO
			
			If (nDesc+nValor+nJuros+nCM+nMulta+nVlMovFin) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ C lculo do Abatimento        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCarteira == "R" .and. !lManual
					dbSelectArea("SE1")
					nRecno := Recno()
					nAbat := SomaAbat(cPrefixo,cNumero,cParcela,"R",1,,cFornece,cLoja)
					dbSelectArea("SE1")
					dbGoTo(nRecno)
				Elseif !lManual
					dbSelectArea("SE2")
					nRecno := Recno()
					nAbat :=	SomaAbat(cPrefixo,cNumero,cParcela,"P",1,,cFornece,cLoja)
					dbSelectArea("SE2")
					dbGoTo(nRecno)
				EndIF
				
				If li > 55
					cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
				EndIF
				IF aTam[1] > 6 .and. !lManual
					If lBxTit
						IF mv_par10 == 1
							@li, aColu[05] PSAY SE1->E1_CLIENTE
						ENDIF
					Endif
					IF mv_par10 == 1
						@li, aColu[06] PSAY SubStr(cCliFor,1,18)
						li++
					ENDIF
				Endif
				IF mv_par10 == 1
					@li, aColu[01] PSAY cPrefixo
					@li, aColu[02] PSAY cNumero
					@li, aColu[03] PSAY cParcela
					@li, aColu[04] PSAY cTipo
				ENDIF
				If !lManual
					dbSelectArea("TRB")
					lOriginal := .T.
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Baixas a Receber             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCarteira == "R"
						cCliFor190 := SE1->E1_CLIENTE+SE1->E1_LOJA
						nVlr:= SE1->E1_VLCRUZ
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Baixa de PA                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Else
						cCliFor190 := SE2->E2_FORNECE+SE2->E2_LOJA
						nVlr:= SE2->E2_VLCRUZ
					Endif
					
					IF DbSeek( cPrefixo+cNumero+cParcela+cCliFor190+cTipo)
						nVlr:=0
						nAbat:=0
						lOriginal := .F.
					Else
						nVlr:=NoRound(nVlr)
						RecLock("TRB",.T.)
						Replace linha With cPrefixo+cNumero+cParcela+cCliFor190+cTipo
						MsUnlock()
					EndIF
				Else
					dbSelectArea("NEWSE5")
					dbgoto(nRecSe5)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Obter moeda da conta no Banco.                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc	# "BRA".And.!Empty(NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA)
						SA6->(DbSetOrder(1))
						SA6->(DbSeek(xFilial()+NEWSE5->E5_BANCO+NEWSE5->E5_AGENCIA+NEWSE5->E5_CONTA))
						nMoedaBco	:=	Max(SA6->A6_MOEDA,1)
					Else
						nMoedaBco	:=	1
					Endif
					nVlr := xMoeda(NEWSE5->E5_VALOR,nMoedaBco,1,NEWSE5->E5_DATA,nDecs+1)
					nAbat:= 0
					lOriginal := .t.
					NEWSE5->( dbSkip() )
					nRecSe5:=Recno()
					dbSelectArea("TRB")
				Endif
				
				
				IF alltrim(cMotbaixa) =="CHP"
					NmotbxCHP+= nValor
				elseif alltrim(cMotbaixa) == "CH"
					NmotbxCH += nValor
				elseif alltrim(cMotbaixa) == "CC"
					NmotbxCC += nValor
				elseif alltrim(cMotbaixa) == "NOR"
					NmotbxDI += nValor
				elseif !alltrim(cMotbaixa) $ "CHP|CH|CC|NOR"
					NmotbxOU += nValor
				Endif
				
				If ( !lManual )
					cHistorico := Iif(Empty(SE1->E1_HIST), cHistorico, SE1->E1_HIST )
				EndIf
				If aTam[1] <= 6 .and. !lManual
					IF mv_par10 == 1
						If lBxTit
							@li, aColu[05] PSAY SE1->E1_CLIENTE
						Endif
						@li, aColu[06] PSAY SubStr(cCliFor,1,18)
					ENDIF
				Endif
				If Empty( dDtMovFin ) .or. dDtMovFin == Nil
					dDtMovFin := CtoD("  /  /  ")
				Endif
				IF mv_par10 == 1
					@li, 42 PSAY IIf(lManual,dDtMovFin,DataValida(SE1->E1_VENCTO,.T.))
					//@li, 53 PSAY SubStr( cHistorico ,1,12)
					@li, 53 PSAY dBaixa
					IF nVlr > 0
						@li,62 PSAY nVlr  Picture tm(nVlr,10,nDecs)
					Endif
				ENDIF
				nCT++
				IF mv_par10 == 1
					@li,073 PSAY nJuros     PicTure tm(nJuros,8,nDecs)
					@li,082 PSAY nMulta     PicTure tm(nMulta,8,nDecs)
					@li,092 PSAY nDesc      PicTure tm(nDesc,8,nDecs)
					
					If nVlMovFin > 0
						@li,101 PSAY nVlMovFin     PicTure tm(nVlMovFin,10,nDecs)
					Else
						@li,101 PSAY nValor			PicTure tm(nValor,10,nDecs)
					Endif
					@li,112 PSAY cBanco
				ENDIF
				nPos := Ascan(aMotBx, {|x| Substr(x,1,3) == Upper( cMotBaixa) })
				If nPos > 0
					cMotBxImp := Substr(aMotBx[nPos],07,09)
				ElseIf cMotBaixa == "CMP"
					cMotBxImp := STR0014 //"COMPENSAC"
				ElseIf cMotBaixa == "CEC"
					cMotBxImp := STR0015 //"COMP CART"
				ElseIf cMotBaixa == "LIQ"
					cMotBxImp := STR0016 //"LIQUIDAC."
				ElseIf cMotBaixa == "FAT"
					cMotBxImp := STR0017 //"FATURADO"
				ElseIf empty(cMotBaixa)
					cMotBxImp := STR0018 //"NORMAL"
				Endif
				IF mv_par10 == 1
					@li,116 PSAY cMotBxImp
				ENDIF
				
				@li,126 PSAY SE1->E1_LJPEDID
				li++
				
				nTotOrig    += Iif(lOriginal,nVlr,0)
				nTotBaixado += Iif(cTipodoc == "CP",0,nValor)		// n„o soma, j  somou no principal
				nTotDesc   	+= nDesc
				nTotJuros  	+= nJuros
				nTotMulta  	+= nMulta
				nTotbxCH	+= nMotbxCH
				nTotbxCHP	+= nMotbxCHP
				nTotbxCC	+= nMotbxCC
				nTotbxDI	+= nMotbxDI
				nTotbxOU	+= nMotbxOU
				nTotValor   += IIF( nVlMovFin <> 0, nVlMovFin , Iif(MovBcoBx(cMotBaixa),nValor,0))
				nTotMovFin  += nVlMovFin
				nTotComp	+= Iif(cTipodoc == "CP",nValor,0)
				Store 0 To nDesc,nJuros,nValor,nMulta,nCM,nAbat, nVlMovFin
			Endif
			dbSelectArea("NEWSE5")
		Enddo
		
		If (nTotValor+nDesc+nJuros+nCM+nTotMulta+nTotOrig+nTotMovFin+nTotComp)>0
			li++
			IF li > 55
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			Endif
			If nCT > 0
				@li, 0 PSAY STR0019 + DTOC(cAnterior) //"Sub Total : "
				@li,062 PSAY nTotOrig     PicTure tm(nTotOrig, 10,nDecs)
				@li,073 PSAY nTotJuros    PicTure tm(nTotJuros,8,nDecs)
				@li,082 PSAY nTotMulta    PicTure tm(nTotMulta,8,nDecs)
				@li,092 PSAY nTotDesc     PicTure tm(nTotDesc,8,nDecs)
				@li,101 PSAY nTotValor    PicTure tm(nTotValor,10,nDecs)
				If (nTotValor != nTotBaixado) .or. (nTotMovFin > 0)
					li++
					@li,094 PSAY STR0020 //"Baixados"
					@li,103 PSAY nTotBaixado  PicTure tm(nTotBaixado,10,nDecs)
					li++
					@li,094 PSAY STR0021 //"Mov Fin."
					@li,103 PSAY nTotMovFin   PicTure tm(nTotMovFin,10,nDecs)
				Endif
				If nTotComp > 0
					li++
					li++
					@li,094 PSAY STR0022 //"Compens."
					@li,103 PSAY nTotComp     PicTure tm(nTotComp,10,nDecs)
				Endif
				li+=2
			Endif
			dbSelectArea("NEWSE5")
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incrementa Totais Gerais ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nGerOrig	 += nTotOrig
		nGerValor	 += nTotValor
		nGerDesc	 += nTotDesc
		nGerJuros	 += nTotJuros
		nGerMulta	 += nTotMulta
		nGerBaixado  += nTotBaixado
		nGerMovFin	 += nTotMovFin
		nGerComp	 += nTotComp
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incrementa Totais Filial ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFilOrig	+= nTotOrig
		nFilValor	+= nTotValor
		nFilDesc	+= nTotDesc
		nFilJuros	+= nTotJuros
		nFilCM		+= nTotCM
		nFilMulta	+= nTotMulta
		nFilAbat	+= nTotAbat
		nFilBaixado += nTotBaixado
		nFilMovFin	+= nTotMovFin
		nFilComp	+= nTotComp
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprimir TOTAL por filial somente quan-³
	//³ do houver mais do que 1 filial.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if mv_par03 == 1 .and. SM0->(Reccount()) > 1
		@li,062 PSAY nFilOrig       PicTure tm(nFilOrig,10,nDecs)
		@li,073 PSAY nFilJuros      PicTure tm(nFilJuros,8,nDecs)
		@li,082 PSAY nFilMulta      PicTure tm(nFilMulta,8,nDecs)
		@li,092 PSAY nFilDesc       PicTure tm(nFilDesc,8,nDecs)
		@li,101 PSAY nFilValor      PicTure tm(nFilValor,10,nDecs)
		If (nFilValor != nFilBaixado) .or. (nFilMovFin != 0)
			li++
			@li,094 PSAY STR0020 // "Baixados" //"Baixados"
			@li,103 PSAY nFilBaixado    PicTure tm(nFilBaixado,10,nDecs)
			li++
			@li,094 PSAY STR0021 //"Mov Fin."
			@li,103 PSAY nFilMovFin   PicTure tm(nFilMovFin,10,nDecs)
		Endif
		If nFilComp > 0
			li++
			@li,094 PSAY STR0022 //"Compens."
			@li,103 PSAY nFilComp     PicTure tm(nFilComp,10,nDecs)
		Endif
		li+=2
		If Empty(xFilial("SE5"))
			Exit
		Endif
		
		Store 0 TO nFilOrig,nFilJuros,nFilMulta,nFilCM,nFilDesc,nFilAbat,nFilValor
		Store 0 TO nFilBaixado,nFilMovFin, nFilComp
	Endif
	dbSelectArea("SM0")
	dbSkip()
Enddo

If li != 80
	li+=2
	@li,  0 PSAY STR0023 //"Total Geral : "
	@li,062 PSAY nGerOrig       PicTure tm(nGerOrig,10,nDecs)
	@li,073 PSAY nGerJuros      PicTure tm(nGerJuros,8,nDecs)
	@li,082 PSAY nGerMulta      PicTure tm(nGerMulta,8,nDecs)
	@li,092 PSAY nGerDesc       PicTure tm(nGerDesc,8,nDecs)
	@li,101 PSAY nGerValor      PicTure tm(nGerValor,10,nDecs)
	If (nGerValor != nGerBaixado) .or. (nGerMovFin != 0)
		li++
		li++
		@li,094 PSAY STR0020 //"Baixados"
		@li,103 PSAY nGerBaixado    PicTure tm(nGerBaixado,10,nDecs)
		li++
		@li,094 PSAY STR0021 //"Mov Fin."
		@li,103 PSAY nGerMovFin   PicTure tm(nGerMovFin,10,nDecs)
	Endif
	If nGerComp > 0
		li++
		@li,094 PSAY STR0022 //"Compens."
		@li,103 PSAY nGerComp     PicTure tm(nGerComp,10,nDecs)
	Endif
	li+=2
	roda(cbcont,cbtxt,"G")
Endif

SM0->(dbgoto(nRecEmp))
cFilAnt := SM0->M0_CODFIL
dbSelectArea("TRB")
dbCloseArea()
Ferase(cNomArq1+".DBF")
dbSelectArea("NEWSE5")
dbCloseArea()

dbSelectArea("SE5")
dbSetOrder(1)

If aReturn[5] == 1
	Set Printer to
	dbCommit()
	OurSpool(wnrel)
Endif

MS_FLUSH()
