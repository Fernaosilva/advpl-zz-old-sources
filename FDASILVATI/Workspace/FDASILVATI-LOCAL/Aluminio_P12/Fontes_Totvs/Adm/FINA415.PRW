#INCLUDE "FINA415.CH"
#INCLUDE "PROTHEUS.CH
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FINA415   ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 10.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Eliminacao de Residuos dos Saldos a Receber e a Pagar,      ³±±
±±³          ³atraves de Baixas por Dacao.                                ³±±                    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Fina415()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAFIN                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fina415()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                    P A R A M E T R O S                       ³
//³--------------------------------------------------------------³
//³                     Perguntas  FIN415                        ³
//³                                                              ³
//³MV_PAR01: Tipo do Titulo ( Receber ou Pagar )                 ³
//³MV_PAR02: Tipo da baixa  (Ver sigaadv.mot   )                 ³
//³MV_PAR03: Historico para o lancamento da baixa                ³
//³--------------------------------------------------------------³
//³              Perguntas  FI415A e FI415B                      ³
//³                                                              ³
//³MV_PAR01: De Codigo  ( Cliente ou Fornecedor )                ³
//³MV_PAR02: Ate Codigo ( Cliente ou Fornecedor )                ³
//³MV_PAR03: De Loja                                             ³
//³MV_PAR04: Ate Loja                                            ³
//³MV_PAR05: De Prefixo                                          ³
//³MV_PAR06: Ate Prefixo                                         ³
//³MV_PAR07: De Titulo                                           ³
//³MV_PAR08: Ate Titulo                                          ³
//³MV_PAR09: De Tipo                                             ³
//³MV_PAR10: Ate Tipo                                            ³
//³MV_PAR11: De Natureza                                         ³
//³MV_PAR12: Ate Natureza                                        ³
//³MV_PAR13: De Emissao                                          ³
//³MV_PAR14: Ate Emissao                                         ³
//³MV_PAR15: De Vencimento                                       ³
//³MV_PAR16: Ate Vencimento                                      ³
//³MV_PAR17: Valor Maximo                                        ³
//³MV_PAR18: Qual Moeda                                          ³
//³MV_PAR19: Selecionar Titulo ( Sim ou Nao )                    ³
//³--------------------------------------------------------------³
//³                     Perguntas  FI415C                        ³
//³                                                              ³
//³MV_PAR01: Mostrar lancamentos contabeis.                      ³
//³MV_PAR02: Aglomerar lancamentos                               ³
//³MV_PAR03: Contabilizar on-Line                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lProc    := .F.
Local nOp      := 0
Local aSays    := {}
Local aButtons := {}
Local lPergunte := .F.
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)

Private nTipoTit    , ;		// Tipo do Titulo ( Receber / Pagar )
		cCodDe      , ;		// De Codigo ( Cliente / Fornecedor )
		cCodFim		, ;		// Ate Codigo ( Cliente / Fornecedor )
		cLojaDe     , ;		// De Loja
		cLojaAte    , ;		// Ate Loja
		cPrefixoDe  , ;		// De Prefixo
		cPrefixoAte , ;		// Ate Prefixo
		cTituloDe   , ;		// De Titulo
		cTituloAte  , ;		// Ate Titulo
		cTipoDe		, ;		// De Tipo
		cTipoAte	, ;		// Ate Tipo
		cNatDe      , ;		// De Natureza
		cNatAte     , ;		// Ate Natureza
		dEmisDe     , ;		// De Emissao
		dEmisAte    , ;		// Ate Emissao
		dVencDe     , ;		// De Vencimento
		dVencAte    , ;		// Ate Vencimento
		nValor      , ;		// Valor Limite para Baixa
		nMoeda      , ;		// Moeda do Valor
		nSelTit     , ;   	// Seleciona Titulo ( Sim / Nao )
		cMotBaixa   ,;      //Motivo da Baixa
		cHistorico          //Historico padrao

Private aMotBx   	:= ReadMotBx()
Private lF415Auto := .T.
Private cCadastro := OemToAnsi(STR0001)  //"Eliminacao de Residuos"

AADD (aSays, OemToAnsi(STR0002))  //"Este programa tem o objetivo de eliminar os residuos dos saldos a Receber e Pagar,"
AADD (aSays, OemToAnsi(STR0003))  //"atraves de baixas por Dacao"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o log de processamento                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcLogIni( aButtons )

If lPanelFin  //Chamado pelo Painel Financeiro			
	aButtonTxt := {}			
	If Len(aButtons) > 0
		AADD(aButtonTxt,{STR0025,STR0025,aButtons[1][3]}) // Visualizar			
	Endif	
	FaMyFormBatch(aSays,aButtonTxt,{||nOp:=1},{||nOp:=0})	
Else                  			
	AADD(aButtons, { 1,.T.,{|o| nOp:=1,o:oWnd:End()}} )
	AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
	FormBatch( cCadastro, aSays, aButtons )
Endif	

If nOp == 1
	If lPanelFin
		lPergunte := PergInPanel("FIN415",.T.)
	Else
	   lPergunte := pergunte("FIN415",.T.)
	Endif		
	
	If lPergunte
		nTipoTit 	:= Mv_Par01
		cMotBaixa   := Mv_Par02
		cHistorico	:= Mv_Par03
		If Empty(cMotBaixa)
			cMotBaixa := "DAC"
		EndIf
		If Empty(cHistorico)
			cHistorico	:= OemToAnsi(STR0005)
		EndIf
		If aScan(aMotBx,cMotBaixa) == 0
			MsgAlert(STR0009)
			Return .T.
		EndIf			
		If nTipoTit == 1	// Contas a Receber
			If lPanelFin
				lPergunte := PergInPanel("FI415A",.T.)
			Else
			   lPergunte := pergunte("FI415A",.T.)
			Endif
			If lPergunte
				lProc := .T.
			Endif
		Else         		// Contas a Pagar
			If lPanelFin
				lPergunte := PergInPanel("FI415B",.T.)
			Else
			   lPergunte := pergunte("FI415B",.T.)
			Endif
			If lPergunte
				lProc := .T.
			Endif
		Endif
		If lProc
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o log de processamento   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcLogAtu("INICIO")
				
			cCodDe      := Mv_Par01
			cCodAte     := Mv_Par02
			cLojaDe		:= Mv_Par03
			cLojaAte		:= Mv_Par04
			cPrefixoDe	:= Mv_Par05
			cPrefixoAte	:= Mv_Par06
			cTitDe	   := Mv_Par07
			cTitAte	   := Mv_Par08
			cTipoDe		:= Mv_Par09
			cTipoAte		:= Mv_Par10
			cNatDe		:= Mv_Par11
			cNatAte		:= Mv_Par12
			dEmisDe		:= Mv_Par13
			dEmisAte		:= Mv_Par14
			dVencDe		:= Mv_Par15
			dVencAte		:= Mv_Par16
			nValor		:= Mv_Par17
			nMoeda		:= Mv_Par18
			nSelTit		:= Mv_Par19
			Processa( {|| F415Proc()} )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o log de processamento   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcLogAtu("FIM")
					
		Endif
	Endif
Endif

If lPanelFin  //Chamado pelo Painel Financeiro			
	dbSelectArea(FinWindow:cAliasFile)			
	ReCreateBrow(FinWindow:cAliasFile,FinWindow)      	
	
Endif
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³F415Proc  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 13.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Tratamento dos Titulos a Receber / Pagar                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FINA415                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F415Proc()

Local cKey     := ""
Local cAlias   := IIf(nTipoTit == 1, "SE1", "SE2")
Local aGrid    := {}
Local aFields  := {}
Local lBaixou  := .F.
Local aArea    := {}
Local nI       := 0
Local cQuery   := ""
Local lQuery   := .F.
Local bWhile   := {|| !Eof()}
Local aCampos  := {}
Local nTotAbat := 0
Local nOrder, lBaixa            
Local lBxRec	:= ExistBlock("F415BxRec")
Local lBxPag	:= ExistBlock("F415BxPag")    
Local nMulta := 0 								//Valor da Multa
Local cMVJurTipo := SuperGetMV("MV_JURTIPO",,"") //Tipo de Calculo dos Juros
Local lLojxRMul     := FindFunction("LojxRMul")  //Valor que calcula os juros e multas do SigaLoja 
Local lMvLjIntFs	:= SuperGetMv("MV_LJINTFS", , .F.) //Habilita integração com o Financial Services?   



Private aHead   := {}
Private aCols   := {}
Private aCpos   := {}
Private cMotivo := ""
Private dBaixa  := IIf(nTipoTit == 1, CriaVar("E1_BAIXA"), CriaVar("E2_BAIXA"))
Private lF415SumCpo	:= ExistBlock("F415SumCpo")    
Private cText415 :=""
Private aCpospc := {} 

#IFDEF TOP
	If TcSrvType() != "AS/400" 
		lQuery := .T.
	Endif
#ENDIF

For nI := 1 To Len(aMotBx)
	If Substr(aMotBx[nI],1,03) == cMotBaixa
		cMotivo := Substr(aMotBx[nI],07,10)
	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento das variaveis para serem utilizadas na Baixa Manual ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cAlias,.F.)
While !Eof() .And. X3_ARQUIVO == Alltrim(cAlias)
	If X3Uso(X3_USADO) .And. cNivel >= X3_NIVEL .And. AScan(aCpos,Alltrim(X3_CAMPO)) == 0
		AADD(aCpos  , X3_CAMPO)
		AADD(aCampos, {X3_CAMPO, X3_TIPO, X3_TAMANHO, X3_DECIMAL})		
	Endif
	dbSkip()
Enddo

If lQuery
	If nTipoTit == 1	// Receber
	    cQuery := "SELECT * "
	    cQuery += "FROM "+RetSqlName("SE1")
	    cQuery += " WHERE E1_FILIAL='"+xFilial("SE1")+"'"
	    cQuery += " AND E1_CLIENTE BETWEEN '"+cCodDe+"' AND '"+cCodAte+"'" 
		 cQuery += " AND E1_LOJA BETWEEN '"+cLojaDe+"' AND '"+cLojaAte+"'" 
	    cQuery += " AND E1_PREFIXO BETWEEN '"+cPrefixoDe+"' AND '"+cPrefixoAte+"'"
	    cQuery += " AND E1_NUM BETWEEN '"+cTitDe+"' AND '"+cTitAte+"'"
	    cQuery += " AND E1_TIPO BETWEEN '"+cTipoDe+"' AND '"+cTipoAte+"'"
	    cQuery += " AND E1_NATUREZ BETWEEN '"+cNatDe+"' AND '"+cNatAte+"'"	    
	    cQuery += " AND E1_EMISSAO BETWEEN '"+Dtos(dEmisDe)+"' AND '"+Dtos(dEmisAte)+"'"	    
	    cQuery += " AND E1_VENCREA BETWEEN '"+Dtos(dVencDe)+"' AND '"+Dtos(dVencAte)+"'"	    
	    cQuery += " AND E1_SALDO <= "+Str(nValor,TamSX3("E1_SALDO")[1],TamSX3("E1_SALDO")[2])+""
	    cQuery += " AND E1_MOEDA =" + STR(MV_PAR18) 
    	cQuery += " AND D_E_L_E_T_<>'*'"
	    cQuery += " ORDER BY E1_CLIENTE, E1_LOJA"
	Else	// Pagar
	    cQuery := "SELECT * "
	    cQuery += "FROM "+RetSqlName("SE2")
	    cQuery += " WHERE E2_FILIAL='"+xFilial("SE2")+"'"
	    cQuery += " AND E2_FORNECE BETWEEN '"+cCodDe+"' AND '"+cCodAte+"'" 
  		 cQuery += " AND E2_LOJA BETWEEN '"+cLojaDe+"' AND '"+cLojaAte+"'" 
	    cQuery += " AND E2_PREFIXO BETWEEN '"+cPrefixoDe+"' AND '"+cPrefixoAte+"'"
	    cQuery += " AND E2_NUM BETWEEN '"+cTitDe+"' AND '"+cTitAte+"'"
	    cQuery += " AND E2_TIPO BETWEEN '"+cTipoDe+"' AND '"+cTipoAte+"'"
	    cQuery += " AND E2_NATUREZ BETWEEN '"+cNatDe+"' AND '"+cNatAte+"'"	    
	    cQuery += " AND E2_EMISSAO BETWEEN '"+Dtos(dEmisDe)+"' AND '"+Dtos(dEmisAte)+"'"	    
	    cQuery += " AND E2_VENCREA BETWEEN '"+Dtos(dVencDe)+"' AND '"+Dtos(dVencAte)+"'"	    
	    cQuery += " AND E2_SALDO <= "+Str(nValor,TamSX3("E2_SALDO")[1],TamSX3("E2_SALDO")[2])+""
	    cQuery += " AND E2_MOEDA =" + STR(MV_PAR18)
	 	cQuery += " AND D_E_L_E_T_<>'*'"
	    cQuery += " ORDER BY E2_FORNECE, E2_LOJA"
	Endif
	
	cAlias := "TRB"
   	cQuery := ChangeQuery(cQuery)
   	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
  	aEval(aCampos, {|e| If(e[2]!= "C", TCSetField(cAlias, e[1],e[2],e[3],e[4]),Nil)})
Endif

aGrid := FA087aHead(cAlias,aCpos,.T.)	// Monta Grid 
aCpos := aClone(aGrid[2])				// Campos
aHead := aClone(aGrid[3])  				// Cabecalho
If lF415SumCpo	
	For nI := 1 To Len(aGrid[1])
		If aGrid[1][nI][8]=="N"
			AADD(aCpospc,aGrid[1][nI])	
		Endif 
	Next

	aCpospc := ExecBlock("F415SumCpo",.F.,.F.,{aCpospc})
	For nI := 1 To Len(aCpospc)
		cText415+= aCpospc[nI][3] + Space(aCpospc[nI][4])
	Next
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contas a Receber ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipoTit == 1
	If !lQuery
		If !Empty(cCodDe)		// Cliente
			nOrder := 2
			cKey   := xFilial(cAlias)+cCodDe+cLojaDe+cPrefixoDe
			bWhile := {|| !Eof() .And. E1_FILIAL == xFilial(cAlias) ;
						.And. E1_CLIENTE >= cCodDe      ;
						.And. E1_CLIENTE <= cCodAte     ;
						.And. E1_LOJA    >= cLojaDe     ;
						.And. E1_LOJA    <= cLojaAte    ;
						.And. E1_PREFIXO >= cPrefixoDe  ;
						.And. E1_PREFIXO <= cPrefixoAte }
		Else
			If Empty(Dtos(dVencDe))
				nOrder := 6
				cKey   := xFilial(cAlias)+Dtos(dEmisDe)
				bWhile := {|| !Eof() .And. E1_FILIAL == xFilial(cAlias) ;
							.And. E1_EMISSAO >= dEmisDe  ;
							.And. E1_EMISSAO <= dEmisAte }
			Else
				nOrder := 7
				cKey   := xFilial(cAlias)+Dtos(dVencDe)
				bWhile := {|| !Eof() .And. E1_FILIAL == xFilial(cAlias) ;
							.And. E1_VENCREA >= dVencDe  ;
							.And. E1_VENCREA <= dVencAte }
			Endif		
		Endif
	Endif
	
	dbSelectArea(cAlias)
	If !lQuery
		dbSetOrder(nOrder)
		dbSeek(cKey,.T.)
	Endif
	While Eval(bWhile)
		
		lBaixa := .T.
		
		If !lQuery
			If !Empty(cCodDe)		// Cliente
				If	( E1_EMISSAO < dEmisDe  .Or. E1_EMISSAO > dEmisAte ) .And. ;
					( E1_VENCREA < dVencAte .Or. E1_VENCREA > dVencAte )
					lBaixa := .F.
				Endif
			Else
				If	( E1_CLIENTE < cCodDe     .Or. E1_CLIENTE > cCodAte     ) .Or. ;
					( E1_LOJA    < cLojaDe    .Or. E1_LOJA    > cLojaAte    ) .Or. ;
					( E1_PREFIXO < cPrefixoDe .Or. E1_PREFIXO > cPrefixoAte )
					lBaixa := .F.
				Endif
			Endif
			
			If	lBaixa .And. ;
				( E1_NUM     < cTitDe  .Or. E1_NUM     > cTitAte  ) .Or.  ;
				( E1_TIPO    < cTipoDe .Or. E1_TIPO    > cTipoAte ) .Or.  ;			
				( E1_NATUREZ < cNatDe  .Or. E1_NATUREZ > cNatAte  )
				lBaixa := .F.
			Endif
		Endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Titulo ja foi Baixado Totalmente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E1_SALDO = 0
			lBaixa := .F.
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e um registro Principal ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E1_TIPO $ MVABATIM+"/"+MVIRABT+"/"+MVINABT
			lBaixa := .F.
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e um titulo provisorio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF lBaixa .And. E1_TIPO $ MVPROVIS
			lBaixa := .F.		
		EndIF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste o motivo de baixa em relacao a situacao do titulo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E1_SITUACA != "0" .And. !MovBcoBx(cMotivo, .T.)
			lBaixa := .F.				
		Endif		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma abatimentos relacionado ao titulo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotAbat := SumAbatRec(E1_PREFIXO, E1_NUM, E1_PARCELA, E1_MOEDA, "S", dBaixa)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e a mesma moeda, caso contrario converte o valor ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E1_MOEDA == nMoeda
			If (E1_SALDO - nTotAbat) > nValor
				lBaixa := .F.
			Endif
		Else
			If  lBaixa .And. ;
				Round((xMoeda(E1_SALDO,E1_MOEDA,nMoeda,E1_EMISSAO) - nTotAbat), MsDecimais(nMoeda)) > nValor
				lBaixa := .F.			
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o título tem juros ou taxas de permanencia sob o residuo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	    //Calculo de Juros e Multas: SIGALOJA x SIGAFIN
	    //Incluído o valor da multa, caso esteja habilidado o cálculo de juros e multas do controle de Lojas
		nMulta := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ--------ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o tipo de calculo de juros é igual (L)loja, calcula a multa      ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ--------ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cMvJurTipo == "L" .OR. lMvLjIntFs) .and. lLojxRMul
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula o valor da Multa  :funcao LojxRMul :fonte Lojxrec          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  nMulta := LojxRMul( , , ,(cAlias)->E1_SALDO, (cAlias)->E1_ACRESC, (cAlias)->E1_VENCREA, dDataBase, , (cAlias)->E1_MULTA, ,;
			  					 (cAlias)->E1_PREFIXO, (cAlias)->E1_NUM, (cAlias)->E1_PARCELA, (cAlias)->E1_TIPO, (cAlias)->E1_CLIENTE, (cAlias)->E1_LOJA, cAlias )   	
		Endif
			
		//Calculo de Juros e Multas: SIGALOJA x SIGAFIN
		If lBaixa .And. E1_SALDO + faJuros((cAlias)->E1_VALOR,(cAlias)->E1_SALDO,(cAlias)->E1_VENCTO,(cAlias)->E1_VALJUR,(cAlias)->E1_PORCJUR,(cAlias)->E1_MOEDA,(cAlias)->E1_EMISSAO,dDataBase,If(cPaisLoc=="BRA",(cAlias)->E1_TXMOEDA,0),iif( ValType((cAlias)->E1_BAIXA)=='D', (cAlias)->E1_BAIXA, Stod((cAlias)->E1_BAIXA)),(cAlias)->E1_VENCREA, cAlias) + nMulta > nValor
			lBaixa := .F.
		Endif		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para filtragem dos titulos	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. lBxRec
			lBaixa := ExecBlock("F415BxRec",.F.,.F.)
		EndIf
		
		If lBaixa
			If nSelTit == 2		// Baixa Automatica
				lBaixou := .T.
				aArea   := GetArea()
				F415BaixA("1", cAlias)
				RestArea(aArea)
			Else
				aFields		:= AClone(aCpos)
				aFields[1]	:= .F.
				For nI:=2 To Len(aCpos)
				    aFields[nI] := &(aCpos[nI])
				Next
				AADD(aCols, aFields)	
			Endif
		Endif

		dbSelectArea(cAlias)
		dbSkip()
    Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contas a Pagar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else

	If !lQuery
		If !Empty(cCodDe)		// Fornecedor
			nOrder := 6
			cKey   := xFilial(cAlias)+cCodDe+cLojaDe+cPrefixoDe
			bWhile := {|| !Eof() .And. E2_FILIAL == xFilial(cAlias) ;
						.And. E2_FORNECE >= cCodDe      ;
						.And. E2_FORNECE <= cCodAte     ;
						.And. E2_LOJA    >= cLojaDe     ;
						.And. E2_LOJA    <= cLojaAte    ;
						.And. E2_PREFIXO >= cPrefixoDe  ;
						.And. E2_PREFIXO <= cPrefixoAte }
		Else
			If Empty(Dtos(dVencDe))
				nOrder := 5
				cKey   := xFilial(cAlias)+Dtos(dEmisDe)
				bWhile := {|| !Eof() .And. E2_FILIAL == xFilial(cAlias) ;
							.And. E2_EMISSAO >= dEmisDe  ;
							.And. E2_EMISSAO <= dEmisAte }
			Else
				nOrder := 3
				cKey   := xFilial(cAlias)+Dtos(dVencDe)
				bWhile := {|| !Eof() .And. E2_FILIAL == xFilial(cAlias) ;
							.And. E2_VENCREA >= dVencDe  ;
							.And. E2_VENCREA <= dVencAte }
			Endif		
		Endif	
	Endif
		
	dbSelectArea(cAlias)
	If !lQuery
		dbSetOrder(nOrder)
		dbSeek(cKey,.T.)
	Endif
	While Eval(bWhile)

		lBaixa := .T.
		
		If !lQuery
			If !Empty(cCodDe)		// Cliente
				If	( E2_EMISSAO < dEmisDe  .Or. E2_EMISSAO > dEmisAte ) .And. ;
					( E2_VENCREA < dVencAte .Or. E2_VENCREA > dVencAte )
					lBaixa := .F.
				Endif
			Else
				If	( E2_FORNECE < cCodDe     .Or. E2_FORNECE > cCodAte     ) .Or. ;
					( E2_LOJA    < cLojaDe    .Or. E2_LOJA    > cLojaAte    ) .Or. ;
					( E2_PREFIXO < cPrefixoDe .Or. E2_PREFIXO > cPrefixoAte )
					lBaixa := .F.
				Endif
			Endif
			
			If	lBaixa .And. ;
				( E2_NUM     < cTitDe  .Or. E2_NUM     > cTitAte  ) .Or.  ;
				( E2_TIPO    < cTipoDe .Or. E2_TIPO    > cTipoAte ) .Or.  ;			
				( E2_NATUREZ < cNatDe  .Or. E2_NATUREZ > cNatAte  )
				lBaixa := .F.
			Endif
		Endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Titulo ja foi Baixado Totalmente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E2_SALDO == 0
			lBaixa := .F.
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e um registro Principal	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E2_TIPO $ MVABATIM
			lBaixa := .F.
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se e um titulo provisorio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E2_TIPO $ MVPROVIS
			lBaixa := .F.
		Endif
	                                      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma abatimentos relacionado ao titulo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotAbat := SumAbatPag(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_MOEDA, "S", dBaixa, E2_LOJA)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se e a mesma moeda, caso contrario converte o valor ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. E2_MOEDA == nMoeda
			If (E2_SALDO - nTotAbat) > nValor
				lBaixa := .F.
			Endif
		Else        
			If lBaixa .And. ;
				Round((xMoeda(E2_SALDO,E2_MOEDA,nMoeda,E2_EMISSAO) - nTotAbat), MsDecimais(nMoeda)) > nValor
				lBaixa := .F.			
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para filtragem dos titulos	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lBaixa .And. lBxPag
			lBaixa := ExecBlock("F415BxPag",.F.,.F.)
		EndIf

		If lBaixa
			If nSelTit == 2		// Baixa Automatica
				lBaixou := .T.
				aArea   := GetArea()		
				F415BaixA("2")
				RestArea(aArea)
			Else
				aFields    	:= AClone(aCpos)
				aFields[1]	:= .F.
				For nI:=2 To Len(aCpos)
				    aFields[nI] := &(aCpos[nI])
				Next
				AADD(aCols, aFields)	
			Endif
		Endif

        dbSelectArea(cAlias)
		dbSkip()
    Enddo

Endif

If nSelTit == 1		// Baixa Manual
	If !Empty(aCols)
		F415BaixM()	
	Else
		Help(" ",1,"RECNO")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("ERRO","RECNO",Ap5GetHelp("RECNO"))
	Endif
Else				// Baixa Automatica
	If !lBaixou	
		Help(" ",1,"RECNO")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o log de processamento com o erro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ProcLogAtu("ERRO","RECNO",Ap5GetHelp("RECNO"))
	Else
		MsgAlert(STR0010)//"Eliminacao de residuos completa."	
	Endif	
Endif

If lQuery
	dbSelectArea(cAlias)
	dbCloseArea()
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³F415BaixM ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 16.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Baixa Manual dos Titulos a Receber / Pagar                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FINA415                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F415BaixM()

Local nOp      := 0
Local nPos     := 0
Local cLine    := "{IIf(aCols[oListBox:nAt,1],oOk,oNo)"
Local oOk      := LoadBitMap(GetResources(), "LBOK")
Local oNo      := LoadBitMap(GetResources(), "LBNO")
Local cPrefixo := ""
Local cNum     := ""
Local cParcela := ""
Local cTipo    := ""
Local cCodigo  := ""
Local cLoja    := ""
Local oDlg, oListBox, bLine
Local nI := 0
Local aBut415  := {{"PESQUISA",{||Fa415Pesq(oListBox,aCols)},STR0016,STR0017}} //"Pesquisar..(CTRL-P)"###"Pesquisar"
Local bKeyF5	:= SetKey( VK_F5 )

Private nValor  := 0
Private nQtdTit := 0     
Private cTexto := Space(30)                         

SetKey (VK_F12,{|a,b| AcessaPerg("FI415C",.T.)})
SetKey (VK_F5,{||Fa415Pesq(oListBox,aCols,.T.)}) 

For nI:=2 To Len(aHead)
	cLine += ",aCols[oListBox:nAt][" + AllTrim(Str(nI)) + "]"
Next
cLine += "}"
bLine := &( "{|| " + cLine + "}" )                                                                             

Aadd( aBut415, {"CHECKED" ,{ || AEval(aCols,{|x,y| aCols[y][1]:=.T.,FA415Disp(oListBox,aCols)})	},STR0018, "Marcar"} ) //"Marcar todos"
Aadd( aBut415, {"UNCHECKED" ,{ || AEval(aCols,{|x,y| aCols[y][1]:=.F.,FA415Disp(oListBox,aCols)}) },STR0019, "Desmarcar"} ) //"Desmarcar todos"

DEFINE MSDIALOG oDlg FROM 50,40 To 370,600 TITLE OemToAnsi(STR0006)+" - "+IIf(nTipoTit==1,OemToAnsi(STR0007),OemToAnsi(STR0008)) Of oMainWnd PIXEL // Baixa Manual por Dacao

	//Panel
	oPanel := TPanel():New(0,0,'',oDlg,, .T., .T.,, ,315,05,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_TOP // Somente Interface MDI
	
	If lF415SumCpo	
		@1.0,.8 Say oSunCpo VAR cText415 Picture "@!"  SIZE 500,8
	Endif 
		
	@1.9,.8 Say STR0020 // "Valor Total:"
	@1.9, 7 Say oValor VAR nValor Picture "@E 999,999,999,999.99" SIZE 50,8
		
	@1.9,20 Say STR0021 //"Quantidade:"
	@1.9,28 Say oQtda VAR nQtdTit Picture "@E 99999" SIZE 50,8    

	oListBox := TWBrowse():New( 38,2,278,94,,aHead,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oListBox:SetArray(aCols)
	oListBox:bLDblClick := {|| aCols[oListBox:nAt,1] := !aCols[oListBox:nAt,1],FA415Disp(oListBox,aCols)}
	oListBox:bLine      := bLine

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||(nOp := 1,oDlg:End())},{||(nOp := 0,oDlg:End())},,aBut415) CENTERED

If nOp == 1		// Efetua Baixa
	For nI:=1 To Len(aCols)
		If aCols[nI,1]	// Registro Marcado
			nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1","E2")+"_PREFIXO")
			cPrefixo := aCols[nI,nPos]
			nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1","E2")+"_NUM")
			cNum     := aCols[nI,nPos]
			nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1","E2")+"_PARCELA")
			cParcela := aCols[nI,nPos]
			nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1","E2")+"_TIPO")
			cTipo    := aCols[nI,nPos]
			nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1_CLIENTE","E2_FORNECE"))
			cCodigo  := aCols[nI,nPos]
			nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1","E2")+"_LOJA")
			cLoja    := aCols[nI,nPos]                          

			If nTipoTit == 1	// Receber
				dbSelectArea("SE1")
				dbSetOrder(2)
				dbSeek(xFilial("SE1")+cCodigo+cLoja+cPrefixo+cNum+cParcela+cTipo)
				F415BaixA("1", "SE1")
			Else				// Pagar
				dbSelectArea("SE2")
				dbSetOrder(1)
				dbSeek(xFilial("SE2")+cPrefixo+cNum+cParcela+cTipo+cCodigo+cLoja)
				F415BaixA("2")
			Endif
		Endif
	Next 
	MsgAlert(STR0010)//"Eliminacao de residuos completa."
Endif

SetKey (VK_F5,bKeyF5) 

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³F415BaixA ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 13.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Baixa Automatica a Receber / Pagar                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cPar   : '1' - Receber / '2' - Pagar                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FINA415                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function F415BaixA(cPar, cAlias)

Local aBaixa := {}
Local lRet	 := .T.  
Local nMulta	:= 0        	//Valor da Multa
Local cMVJurTipo := SuperGetMV("MV_JURTIPO",,"") //Tipo de Calculo dos Juros
Local lLojxRMul  := FindFunction("LojxRMul")     //Funcao que calcula os Juros do Loja 
Local lMvLjIntFS := SuperGetMV("MV_LJINTFS", , .F.) //Habilita integracao com o financial services?

	  
If cPar == "1"	// Contas a Receber

	AADD( aBaixa, { "E1_PREFIXO" 	, E1_PREFIXO			, Nil } )	// 01
	AADD( aBaixa, { "E1_NUM"     	, E1_NUM				, Nil } )	// 02
	AADD( aBaixa, { "E1_PARCELA" 	, E1_PARCELA			, Nil } )	// 03
	AADD( aBaixa, { "E1_TIPO"    	, E1_TIPO				, Nil } )	// 04
	AADD( aBaixa, { "AUTMOTBX"  	, cMotivo				, Nil } )	// 05
	AADD( aBaixa, { "AUTDTBAIXA"	, dDataBase				, Nil } )	// 06
	AADD( aBaixa, { "AUTDTCREDITO"	, dDataBase				, Nil } )	// 07
	AADD( aBaixa, { "AUTHIST"   	, cHistorico			, Nil } )	// 08
	If cPaisLoc != "BRA"
		AADD( aBaixa, { "AUTVALREC"  	, E1_SALDO				, Nil } )	// 09
	Else
		AADD( aBaixa, { "AUTVALREC"  	, 0						, Nil } )	// 09
	EndIf
	
	//Calculo de Juros e Multas: SIGALOJA x SIGAFIN - Inicio
	nMulta := 0
	If (cMvJurTipo == "L" .OR. lMvLjIntFs) .and. lLojxRMul 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula o valor da Multa  :funcao LojxRMul :fonte Lojxrec          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		  nMulta := LojxRMul( , , ,(cAlias)->E1_SALDO, (cAlias)->E1_ACRESC, (cAlias)->E1_VENCREA, dDataBase, , SE1->E1_MULTA, ,;
		  					 (cAlias)->E1_PREFIXO, (cAlias)->E1_NUM, (cAlias)->E1_PARCELA, (cAlias)->E1_TIPO, (cAlias)->E1_CLIENTE, (cAlias)->E1_LOJA, cAlias )   	

	
		AADD( aBaixa, { "AUTMULTA"  	, nMulta						, Nil } )	// 09
	Endif
    //Calculo de Juros e Multas: SIGALOJA x SIGAFIN - Fim
	Pergunte("FIN070",.F.)
	Pergunte("FI415C",.F.)
	mv_par04 := mv_par03 //Compatibilizacao com os parametros da Fina070.
		
	lRet := MSExecAuto({|x,y| Fina070(x,y)},aBaixa,3)
	
Else	// Contas a Pagar

	AADD( aBaixa, { "E2_PREFIXO" 	, E2_PREFIXO			, Nil } )	// 01
	AADD( aBaixa, { "E2_NUM"     	, E2_NUM		 		, Nil } )	// 02
	AADD( aBaixa, { "E2_PARCELA" 	, E2_PARCELA			, Nil } )	// 03
	AADD( aBaixa, { "E2_TIPO"    	, E2_TIPO				, Nil } )	// 04
	AADD( aBaixa, { "E2_FORNECE"	, E2_FORNECE			, Nil } )	// 05
	AADD( aBaixa, { "E2_LOJA"    	, E2_LOJA				, Nil } )	// 06
	AADD( aBaixa, { "AUTMOTBX"  	, cMotivo				, Nil } )	// 07
	AADD( aBaixa, { "AUTBANCO"  	, ""					, Nil } )	// 08
	AADD( aBaixa, { "AUTAGENCIA"  	, ""					, Nil } )	// 09
	AADD( aBaixa, { "AUTCONTA"  	, ""					, Nil } )	// 10
	AADD( aBaixa, { "AUTDTBAIXA"	, dDataBase				, Nil } )	// 11
	AADD( aBaixa, { "AUTHIST"   	, cHistorico			, Nil } )	// 12
	AADD( aBaixa, { "AUTDESCONT" 	, 0						, Nil } )	// 13
	AADD( aBaixa, { "AUTMULTA"	 	, 0						, Nil } )	// 14
	AADD( aBaixa, { "AUTJUROS" 		, 0						, Nil } )	// 15
	AADD( aBaixa, { "AUTOUTGAS" 	, 0						, Nil } )	// 16
	AADD( aBaixa, { "AUTVLRPG"  	, 0        				, Nil } )	// 17
	AADD( aBaixa, { "AUTVLRME"  	, 0						, Nil } )	// 18
	AADD( aBaixa, { "AUTCHEQUE"  	, ""					, Nil } )	// 19
	Pergunte("FIN080",.F.)
	Pergunte("FI415C",.F.)

	lRet :=	MSExecAuto({|x,y| Fina080(x,y)},aBaixa,3)
	
Endif

If !lRet 
	MsgAlert(STR0011+chr(13)+chr(10)+STR0012+aBaixa[1][2]+chr(13)+chr(10)+;
	         STR0013+aBaixa[2][2]+chr(13)+chr(10)+STR0014+aBaixa[3][2]+chr(13)+chr(10)+;
            STR0015+aBaixa[4][2])//"Ocorreu um erro na rotina de eliminacao de residuos."###"Prefixo"###"Numero"###"Parcela"###"Tipo"
EndIf

Set Key VK_F12 to

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa415Pesq ³ Autor ³ Ricardo A. Canteras   ³ Data ³20.01.06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela de pesquisa - WINDOWS 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fa415Pesq(oListBox,aCols,lF5)
Local nAscan := 0
Local oDlg
Local nOpca := 0  
Local nPosAux	:= 0
Local nA			:= 0
Local nB			:= 0
Local nList		:= 1
Local lFind := .F.
Local cFil  := Space(TamSx3(IIf(nTipoTit==1,"E1","E2")+"_FILIAL")[1])
Local cPref	:= Space(TamSx3(IIf(nTipoTit==1,"E1","E2")+"_PREFIXO")[1])
Local cNum  := Space(TamSx3(IIf(nTipoTit==1,"E1","E2")+"_NUM")[1])
Local cParc := Space(TamSx3(IIf(nTipoTit==1,"E1","E2")+"_PARCELA")[1])
Local cTipo := Space(TamSx3(IIf(nTipoTit==1,"E1","E2")+"_TIPO")[1]) 
Local bKeyF5	:=  SetKey( VK_F5 )

SetKey(VK_F5,Nil)

Default lF5 := .F.    

If !lF5 .Or. Empty(cTexto)   
	DEFINE MSDIALOG oDlg TITLE STR0023 From 9,2 To 15,70 OF oMainWnd  //"Pesquisa de Titulo"
		@  19, 5  Say STR0024   OF oDlg PIXEL SIZE 50,9  
		@  19, 55 MSGET cTexto  OF oDlg PIXEL PICTURE "@!" 
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,oDlg:End()},{||nOpca := 0,oDlg:End()}) CENTER
Endif

If nOpca == 1 .Or. lF5 

	If !lF5
		oListBox:nAt := 1
	Else
		oListBox:nAt++ 	           
	EndIf
 	
	For nA:=oListBox:nAt To Len(aCols) // Elemento por Elemendo do aCols
 		For nB:=1 To Len(aCols[nA]) // Cpo por Cpo da linha atual nA do aCols
			If ValType( aCols[nA,nB] ) == 'C'
				lFind  := UPPER(ALLTRIM(cTexto)) $ UPPER(ALLTRIM(aCols[nA,nB]))
 	 			If lFind
 					nAscan := nA 
					Exit
 				EndIf
   		Endif
     	Next nB               
		If lFind
			Exit
		EndIf
   Next nA
   
   // Se encontrou, atualiza a linha do objeto
	If nAscan > 0
		oListBox:nAt := nAscan
		oListBox:Refresh(.T.)
	Else       
		oListBox:nAt--
		Alert(STR0022) 	
	Endif	  

Endif 

SetKey(VK_F5,bKeyF5)

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FA415Disp ³ Autor ³ Ricardo A. Canteras   ³ Data ³ 20/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe Valores na tela        									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA415																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa415Disp(oListBox,aCols)

Local nPos := 0                         
Local nI                                
Local nJ      
Local aCpo415:={}

nValor  := 0    // valor total dos titulos,mostrado no cabeçalho do browse
nQtdTit := 0    // quantidade de titulos,mostrado no cabeçalho do browse
cText415 :=""
For nI:=1 To Len(aCols)
	If aCols[nI,1]	// Registro Marcado
		nPos     := Ascan(aCpos, IIf(nTipoTit==1,"E1","E2")+"_VALOR")
		nValor 	+= aCols[nI,nPos]			      
		If lF415SumCpo 
			For nJ:=1 To Len(aCpospc)	   
				nPos     := Ascan(aCpos, aCpospc[nJ][1])
				If Ascan(aCpo415,{|x| AllTrim(x[1])==alltrim(aCpospc[nJ][1])}) >0
					aCpo415[Ascan(aCpo415,{|x| AllTrim(x[1])==alltrim(aCpospc[nJ][1])})][2]+= aCols[nI,nPos]
				Else
					AADD(aCpo415,{aCpospc[nJ][1],aCols[nI,nPos]})		
				Endif 				
			Next      			
		Endif 
		nQtdTit++
	EndIf
Next  
If lF415SumCpo	
	For nJ:=1 To Len(aCpo415)	   	
		nPos:=Ascan(aCpospc,{|x| AllTrim(x[1])==alltrim(aCpo415[nJ][1])})		
		cText415+= aCpospc[nPos][3] + TRANSFORM(aCpo415[nJ,2], aCpospc[nPos][2]) +SPACE(aCpospc[nPos][4]-LEN(TRANSFORM(aCpo415[nJ,2], aCpospc[nPos][2]))) +" "
	Next      			
	oSunCpo:Refresh()
Endif 
	
oValor:Refresh()
oQtda:Refresh()
oListBox:Refresh(.t.)             

Return
