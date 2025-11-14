#include "rwmake.ch"
#include "kexa200.ch"

#DEFINE _PICTURE 	19

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³KEXA201   ³ Autor ³ Paulo Felix-TI1469 ³ Data ³  07/AGO/00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicia o processo de batimento de caixa                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOper pode ser:                                            ³±±
±±³          ³       A - ALTERAR A PARTIR DO MENU                         ³±±
±±³          ³       I - INCLUIR A PARTIR DO MENU                         ³±±
±±³          ³       V - VISUALIZAR                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³TI1469 - PAULO FELIX           Data Solicit: 20/09/2000     ³±±
±±³          ³ANDERSON GUSMON                                             ³±±
±±³          ³ADAPTACOES PARA USO NA VERSAO 5.08                          ³±±
±±³          ³                                                            ³±±
±±³Alteracoes³TI0920 - Luiz E. Fael          Data Solicit: 20/07/2001     ³±±
±±³          ³Inclusao do campo PB6_AGENCI para controlar caixas em outras³±±
±±³          ³moedas para outros paises.                                  ³±±
±±³          ³                                                            ³±±
±±³          ³Ronaldo Ricardo - 22/01/2003                                ³±±
±±³          ³Criacao do parametro MV_KALTBAT para informar se ira solici-³±±
±±³          ³tar senha para alterar o batimento. Ex: "S"- solicita, "N" -³±±
±±³          ³nao solicita e "B" - bloqueia e so permite alteracao pelo   ³±±
±±³          ³Administrador.                                              ³±±
±±³          ³                                                            ³±±
±±³          ³Priscila Prado  - 01/12/2004                                ³±±
±±³          ³Ajustes para recebimento em outras moedas. Contempla Nica-  ³±±
±±³          ³ragua.                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION KEXA201(cOper)
LOCAL   nFor

PRIVATE aDataDia
PRIVATE aCols, aHeader
PRIVATE nOp, nTot, nVlTotal
PRIVATE oDlg, oVltotal
Private aDevolucoes :={}
Private aCreditoV   :={}
Private aDuplicata  :={}
Private aOutros     :={}
Private cMoeda,cAgCx
Private cNomMoeda
Private nDevolucao :=0
Private nValor     :=0
Private cKAltBat   := GetNewPar("MV_KALTBAT","N")

nOp         := 2
nVlTotal    := 0
aDataDia    := {}
aCols       := { }
aHeader     := { }

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³Atencao o Menu e montado pelo SX3 ³
// ³Operacao de ALTERACAO VIA MENU    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF cOper == "A"

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³Verifica a liberacao da alteracao ³
	// ³do batimento,atraves do conteudo  ³
	// ³do parametro MV_KALTBAT, sendo :  ³
	// ³	 "B" - bloqueia alteracao  	  ³
	// ³	 "S" - solicita senha		     ³
	// ³	 "N" - nao solicita senha       ³		
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    /*If Len(cMestra) == 0
   	cMestra := aConfig()[1]
	EndIf*/
 
	If PswAdmin(,,__cUserId) != 0  //cSenha # cMestra
	   If cKAltBat == "B"
			MsgBox(STR044,STR045)	//"A opcao de alteracao so e permitida para o Administrador!" ### "Atencao!"
			Return   
	   ElseIf cKAltBat == "S"
			If !KSenhaU(STR046,.F.)	//"Para alterar o batimento e necessario a senha do Superior ou Administrador!"
				Return
			EndIf	   
		EndIf   
   EndIf

	// Inicializa variaveis
	cCaixa   := PB6->PB6_COD
	dDtFecha := PB6->PB6_DTFECH
	dDtAtual := dDataBase
	cMoeda   := PB6->PB6_MOEDA
	
	if cPaisLoc <> "BRA"
		cAgCx    := PB6->PB6_AGENCI //Alltrim(GetMV("MV_SIMB"+Str(Val(cMoeda),1)))
	Else
		cAgCx    := Alltrim(GetMV("MV_SIMB"+Str(Val(cMoeda),1)))
	EndIf
	
	If cPaisLoc == "BRA"
		IF !NomeCaixa(cCaixa, cOper)
			RETURN
		ENDIF
	Else    //Chile - Mexico - Venezuela
		IF !NomeCxa(cCaixa,cAgCx, cOper)
			RETURN
		ENDIF
	EndIf
	
	// Recupera dados de movimentacao no dia
	//
	IF !Kx200aCH(cOper)
		RETURN
	ENDIF
	
	// Chama funcao de exibicao de tela
	//
	Kx200Tela(cOper)
	
	// Operacao de INCLUSAO VIA MENU
	//
ELSEIF cOper == "I"
	// Inicializa variaveis
	//
	cCaixa    := CriaVar("A6_COD")
	cAgCx     := CriaVar("A6_AGENCIA")
	cNomeCx   := CriaVar("A6_NOME")
	//cMoeda    := CriaVar("PB6_MOEDA")
	dDtFecha  := dDataBase
	dDtAtual  := dDataBase
	// Recupera dados de movimentacao no dia
	//
	IF !Kx200aCH(cOper)
		RETURN
	ENDIF
	
	// Chama funcao de exibicao de tela
	//
	Kx200Tela(cOper)
	
	// Operacao de VISUALIZACAO
	//
ELSEIF cOper == "V"
	//
	// Inicializa variaveis
	//
	cCaixa   := PB6->PB6_COD
	If cPaisLoc == "BRA"
		NomeCaixa(cCaixa, cOper)
	Else 	//Chile - Mexico - Venezuela
		cAgCx    := PB6->PB6_AGENCI // INCLUSAO PARA TRATAMENTO FAEL
		NomeCxa(cCaixa,cAgCx, cOper)
	EndIf
	dDtFecha := PB6->PB6_DTFECH
	dDtAtual := dDataBase
	
	// Recupera dados de movimentacao no dia
	//
	IF !Kx200aCH(cOper)
		RETURN
	ENDIF
	
	// Chama funcao de exibicao de tela
	//
	Kx200Tela(cOper)
ENDIF

IF nOp == 1
	IF     cOper == "A"
		Kx200Grava("A")
		
	ELSEIF cOper == "I"
		Kx200Grava("I")
		
	ENDIF
ENDIF

RETURN


/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx200Tela|Autor  TI1469 - Paulo Felix | Data    07/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Exibicao de tela com dados de batimento                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Parametros| lWhen - define se os campos de valor sao editaveis         |
|          | lWhenCx - define se os dados do caixa sao editaveis        |
+----------+------------------------------------------------------------+
*/
STATIC FUNCTION Kx200Tela(cOp)
                
Local nTot
nOp := 2



WHILE .T.
	@ 173,312 TO 517,722 DIALOG oDlg TITLE STR001
	@ 006,006 SAY STR002  // OemToAnsi("Informe o valor correspondente a cada uma das formas de pagamento abaixo:")
	
	@ 022,005 SAY   STR003 // OemToAnsi("CAIXA")
	@ 021,025 GET cCaixa                      WHEN .F. SIZE 20,21
	@ 021,060 GET cNomeCx                     WHEN .F. SIZE 140,21
	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		@ 033,005 SAY STR038
		@ 032,060 GET cAgCx                       WHEN .F. SIZE 20,21
	EndIf
	
	@ 044,005 SAY   STR004 // OemToAnsi("Fechamento")
	@ 043,040 GET dDtFecha PICTURE "99/99/99" VALID(NaoVazio()) WHEN .F. SIZE 30,21
	
	@ 044,122 SAY   STR005 // OemToAnsi("Data Base")
	@ 043,160 GET dDtAtual PICTURE "99/99/99" VALID(NaoVazio()) WHEN .F. SIZE 30,21
	
	IF cOp == "I" .OR. cOp == "A"
		@ 066,006 TO 141,200 MULTILINE MODIFY VALID Kx200Vld() OBJECT oMultiline
	ELSEIF cOp == "V"
		@ 066,006 TO 141,200 MULTILINE OBJECT oMultiline
	ENDIF
	
	@ 145,006 SAY   STR035 // OemToAnsi("Valor Total")
	@ 145,050 SAY nVltotal PICTURE  PesqPict("PB6","PB6_VAPURA",_PICTURE)  SIZE 50,21  Object oVltotal
	If cOp == "V" .OR. cOp == "A"
		nVltotal  := 0
		For nTot := 1  to Len(aCols)
			nVltotal  := nVltotal + aCols[nTot,3]
		Next
		
		ObjectMethod(oVltotal,"SetText(nVltotal)")
		oDlg:Refresh()
	EndIf
	
	@ 150,130 BmpButton Type 1 Action (oDlg:End(), nOp := 1)
	@ 150,170 BmpButton Type 2 Action (oDlg:End(), lRet:=.F., nOp := 2)
	oMultiline:nmax:= LEN(aCols)
	
	Activate Dialog oDlg Centered
	
	IF nOp == 2
		EXIT
	ELSE
		IF Kx200Cols()
			EXIT
		ENDIF
	ENDIF
END

RETURN                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Kx200aCH  ºAutor  ³TI1469 - Paulo Felixº Data ³  11/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o aCols e o aHeader para uso no multiline             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico projeto Kodak                                   º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabio Fonga-³17.06.05³083485³Tem por finalidade, nao considerar os     ³±±
±±³ro          ³        ³      ³movimentos tipo "VL" que representam as   ³±±
±±³            ³        ³      ³vendas realizadas com CH/CC/CD e que na   ³±±
±±³            ³        ³      ³condição de pagamento estava configurado  ³±± 
±±³            ³        ³      ³para baixar automaticamente o titulo.     ³±±                       
±±³            ³        ³      ³                                          ³±±                       
±±³Magh Moura  ³14.07.05³084014³Criado filtro + Indice Virtual para SL1   ³±±                       
±±³            ³        ³      ³pois qdo o param. MV_LJDTORC = N, no campo³±±                       
±±³            ³        ³      ³L1_Emissao fica gravado a data do orçamen-³±±                       
±±³            ³        ³      ³to e se a venda se dá em data diferente o ³±±                       
±±³            ³        ³      ³campo L2_Emissao fica gravado a data da   ³±±                       
±±³            ³        ³      ³venda, Logo L1_emissao # L2_emissao.      ³±±                       
±±³            ³        ³      ³O sistema estava buscando o L1_emissao p/ ³±±                       
±±³            ³        ³      ³gerar o batimento do caixa. Gerando assim ³±±                       
±±³            ³        ³      ³diferença no mesmo. Mudamos para buscar do³±±                       
±±³            ³        ³      ³L1_EMISNF e nao mais o L1_Emissao.        ³±±                       
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Kx200aCH(cOper,_aDataDia,_aDuplicata,_aCreditoV,_aDevolucoes,_aOutros)
LOCAL lRet, lInclui
LOCAL aArea, aTempDia, aTitReceb
LOCAL nScan, nFor, nOp2
LOCAL oDlg2
Local nScanTipo, nD, nScanMoeda
Local aItens,nItens
Local cValidacao:=""
Local aAreaSL1 :={}

Local nI			:=0
Local cNumero 	:= ""
Local lOk
//Local cVuelto   := IIF(cPaisLoc # "BRA","L1_VUELTO"+Alltrim(Str(Val(cMoeda))),"")

Local nCreditoVend := 0
Local lCreditoVend := .T.
Local cFiltro
Local lTrocoIni := .F. //Identifica se e o Troco Inicial do Assistente de Abertura de Caixa

Local cIndexSL1   := ""
Local cTrabSL1    := ""
Local nIndSL1     := 0
Local cFiltro1    := ""
Local lQuery      := .F.
Local cAliasSL1   := "SL1"
Local cQuery      := ""
 
  
aArea     := GetArea()
aTitReceb := { }
lRet      := .T.

// Desenha tela para solicitar o caixa, se estiver em branco
If Alltrim(FunName()) # "KEXAA30"
	IF cOper == "I"
		nOp2 := 3
		If cPaisLoc == "BRA"
			@ 173,312 TO 290,688 DIALOG oDlg2 TITLE STR001
			@ 006,006 SAY STR025  // OemToAnsi("Informe o valor correspondente a cada uma das formas de pagamento abaixo:")
			
			@ 022,005 SAY   STR003 // OemToAnsi("CAIXA")
			@ 022,025 GET cCaixa    F3 "K20" VALID NomeCaixa(cCaixa, cOper) WHEN .T. SIZE 20,21
			
			@ 022,060 GET cNomeCx            VALID .T.               WHEN .F. SIZE 120,21
			
			@ 040,112 BMPBUTTON TYPE 1 ACTION (oDlg2:End(), nOp2 := 1)
			@ 040,153 BMPBUTTON TYPE 2 ACTION (oDlg2:End(), lRet:=.F., nOp2 := 2)
			
		Else		//Chile - Mexico - Venezuela
			
			@ 173,312 TO 310,688 DIALOG oDlg2 TITLE STR001  // @ 173,312 TO 290,688 DIALOG oDlg2 TITLE STR001
			@ 006,006 SAY STR025  // OemToAnsi("Informe o valor correspondente a cada uma das formas de pagamento abaixo:")
			
			@ 022,005 SAY   STR003 // OemToAnsi("CAIXA")
			@ 022,025 GET cCaixa    F3 "K21" VALID (IIF(Empty(cAgCx),ExistCpo("SA6",cCaixa),ExistCpo("SA6",cCaixa+cAgCx)) .and. NaoVazio()) WHEN .T. SIZE 20,21
			@ 036,025 Get cAgCx Valid (NomeCxa(cCaixa,cAgCx,cOper) .and. NaoVazio()) When (!Empty(cCaixa)) SIZE 15,21
			@ 022,060 GET cNomeCx            VALID .T.               WHEN .F. SIZE 100,21
			@ 036,005 SAY STR038  //OemToAnsi("Moeda")
			@ 048,112 BMPBUTTON TYPE 1 ACTION (oDlg2:End(), nOp2 := 1)
			@ 048,153 BMPBUTTON TYPE 2 ACTION (oDlg2:End(), lRet:=.F., nOp2 := 2)
		EndIf
		ACTIVATE DIALOG oDlg2 CENTERED
		
		IF nOp2 == 2
			RETURN(lRet)
		ElseIf nOp2 == 3
			Return(.F.)
		ENDIF
	ENDIF
EndIf

If cPaisLoc <> "BRA"
	If Empty(cAgCx) .or. ValType(cAgCx) == "U" .or. ValType(cMoeda) == "U"
		If !Empty(PB6->PB6_MOEDA)
			cMoeda := PB6->PB6_MOEDA
			cAgCx  := IIF(cMoeda=="01",".",GetMv("MV_SIMB"+SubStr(PB6->PB6_MOEDA,2,1)))
		Else
			cMoeda := "01"
			cAgCx  := "."
		EndIf
	EndIf
EndIf

If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
	cFiltro := "PB6_FORMA|PB6_NFORMA|PB6_VDIGIT|PB6_MOEDA"
Else
	cFiltro := "PB6_FORMA|PB6_NFORMA|PB6_VDIGIT"
EndIf

// Monta aHeader
//
dbSelectArea("SX3")
dbSeek("PB6")
WHILE !EOF() .and. X3_ARQUIVO == "PB6"
	
	IF ALLTRIM(X3_CAMPO) $ cFiltro
		if ALLTRIM(X3_CAMPO) == "PB6_VDIGIT"
			cValidacao:="Kx200Vld()"
		Else
			cValidacao:=X3_VALID
		Endif
		
		AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE ,;
		X3_TAMANHO, X3_DECIMAL, cValidacao ,;
		X3_USADO, X3_TIPO, X3_ARQUIVO } )
	ENDIF
	
	IF cOper == "V"
		// Caso seja uma operacao de visualizacao, inclui o campo de valor apurado
		//
		IF ALLTRIM(X3_CAMPO) == "PB6_VAPURA"
			
			AADD(aHeader,{ TRIM(X3TITULO()), X3_CAMPO, X3_PICTURE ,;
			X3_TAMANHO, X3_DECIMAL, X3_VALID,;
			X3_USADO, X3_TIPO, X3_ARQUIVO } )
		ENDIF
		
	ENDIF
	SX3->(DBSkip())
END

If cPaisLoc == "BRA"
	AADD(aHeader,{"","cTeste1","",1 ,0,"","","C",})  // fael
	AADD(aHeader,{"","cTeste2","",1 ,0,"","","C",})  // fael
EndIf

// Caso seja alteracao ou inclusao de dados, varre os arquivos de transacao
// L1 e L4 para verificar os numerarios utilizados no dia.

IF cOper == "I" .OR. cOper == "A"
	
	
	////////////////////////////////////////////////////////////////////////////////////////////////////
	// SE1  - Retiro valores pagos com sinal
	////////////////////////////////////////////////////////////////////////////////////////////////////
	
	//
	// Leitura do SE1 para rastrear sinal
	//
	
	DbSelectArea("SE1")
//	DbSetOrder(20)
	DbOrderNickName("KEXSE16")			
	dbSeek(xFilial("SE1") + DTOS( dDtFecha ) + cCaixa )
	While !Eof() .and. ;
		E1_FILIAL  ==  xFilial("SE1") .and. ;
		E1_PORTADO ==  cCaixa .and. ;
		E1_EMISSAO ==  dDtFecha
		
		If cPaisLoc <> "BRA"
			// Checa se a moeda do movimento eh a do caixa qm questao
			//
			If StrZero(SE1->E1_MOEDA,2) # StrZero(Val(cMoeda),2)
				DbSkip()
				Loop
			EndIf
		EndIf
		
		
		if cPaisLoc <> "BRA"
			nValor :=xMoeda( SE1->E1_VLRREAL  , SE1->E1_MOEDA , Val(cMoeda) ,dDataBase,2) 
		else
			nValor := SE1->E1_VLRREAL
		endif
		
		
		IF ALLTRIM(SE1->E1_ORIGEM) $ "LOJA020|LOJA021" .and. SE1->E1_TIPO = "NCC"
			
			// Contra Partida para as devolucoes
			// Existem Tres casos para as devolucoes.
			// - ( 1 )Devolucao de R$ ocorre Sangria logo devo fazer a contrapartida.
			// - ( 2 )Devolucao de CH no dia o sistema apaga o financeiro E1 ccom "DEL"
			//        o saldo nao diminui devido estarmos olhando o E5. para diminuir
			//        nao fazemos o lancamento do credito.
			// - ( 3 )Caso devolucao em que o sistema gera uma Ncc. Neste caso o saldo
			//        deve se manter.
			
			nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) == "CS" })
			IF nScan <> 0
				aCreditoV[nScan][2] += (SE1->E1_VALOR )
			ELSE
				AADD(aCreditoV, {"CS", SE1->E1_VALOR })
			Endif
			
		Endif
		
		
		
		//
		// Verifica se a origem do registro refere-se ao kexa020 para indentificar se e um sinal
		//
		IF ALLTRIM(SE1->E1_ORIGEM) $ "KEXA020|KEXA170|KEXA172"
			
			// Duplicatas  (Deverao ser Abatidos do Caixa)
			If ALLTRIM(SE1->E1_TIPO) == "DP" 
				nScan := aScan(aDuplicata ,{ |x| AllTrim(x[1]) == "DP" })
				IF nScan <> 0
					aDuplicata[nScan][2] += nValor
				ELSE
					AADD(aDuplicata, {"DP", nValor })
				Endif
				
				nScan := aScan(aOutros ,{ |x| AllTrim(x[1]) == "OUT" })
				IF nScan <> 0
					aOutros[nScan][2] += nValor
				ELSE
					AADD(aOutros , {"OUT", nValor })
				Endif
			Endif
			
			
			// Sinal (Deverao ser Abatidos do Caixa)
			If ALLTRIM(SE1->E1_TIPO) $ "CS|CR"
				
				nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) $ "CS|CR" })
				IF nScan <> 0
					aCreditoV[nScan][2] += nValor
				ELSE
					AADD(aCreditoV, {"CR", nValor })
				Endif
				
				nScan := aScan(aOutros ,{ |x| AllTrim(x[1]) == "OUT" })
				IF nScan <> 0
					aOutros[nScan][2] += nValor
				ELSE
					AADD(aOutros , {"OUT", nValor })
				Endif
				
			Endif
			
			
			If alltrim(SE1->E1_TIPO) <> "NCC"  .AND.  !(ALLTRIM(SE1->E1_TIPO) $ "CR|CS|DP|CR")
				nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == ALLTRIM(SE1->E1_TIPO)})
				If nScan = 0
					If  cPaisLoc <> "BRA"
						AADD(aDataDia, {SE1->E1_TIPO, nValor ,StrZero(SE1->E1_MOEDA,2)})
					Else
						AADD(aDataDia, {SE1->E1_TIPO, nValor })
					EndIf
				Else
					aDataDia[nScan][2] := aDataDia[nScan][2] + nValor
				EndIf
			ENDIF
			
		Endif
		
		DbSelectArea("SE1")
		SE1->(dbSkip())
		
	Enddo
	
	
	////////////////////////////////////////////////////////////////////////////////////////////////////
	// SE5
	////////////////////////////////////////////////////////////////////////////////////////////////////
	
	
	dbSelectArea("SE5")
	dbSEtOrder(1)
	
	If cPaisLoc == "BRA"
		
		DbSeek(xFilial("SE5")+DTOS(dDtFecha)+cCaixa,.T.)
		
	Else		//Chile e Mexico
		
		DbSeek(xFilial("SE5")+DTOS(dDtFecha)+cCaixa+cAgCx,.T.)
		
	EndIf
	While !Eof() .and. 	E5_FILIAL == xFilial("SE5") .and. ;
		E5_BANCO ==  cCaixa .and. E5_DATA  ==  dDtFecha
		
		
		IF E5_SITUACA == "C" .or. Iif(cPaisLoc == "BRA",E5_MOEDA,alltrim(E5_TIPO)) == "ES"
			// Estorno ou cancelado
			dbSkip()
			Loop
		Endif
		
		// Avalia a moeda da movimentacao
		
		If cPaisLoc <> "BRA"			//Chile e Mexico
			if (AllTrim(SE5->E5_MOEDA) <> "TC" .And. StrZero(Val(E5_MOEDA),2) # cMoeda) .or. Alltrim(E5_AGENCIA) # Alltrim(cAgCx)
				dbSkip()
				Loop    
			Endif
		EndIf
		
		IF SE5->E5_TIPODOC $ "CS|CR"  //Sinal esta sendo visto pelo SE1.
			dbSkip()
			Loop
		Endif
		
		
		IF E5_TIPO $ "CS|CR" .AND. E5_TIPODOC == "FS"
			//	Se o Lancamento foi gerado atraves de um Sinal utilizado no Cupom.
			// O Sinal e incorporado ao Caixa atraves do Lancamento gerado pela Captacao / Precificacao.
			// Entretanto, como o Sinal tambem e utilizado como forma de Pagamento na Vendas Rapida e
			// Balcao, o Padrao gera outro lancamento de Sinal, duplicando a entrada de dinheiro.
			// Neste filtro, esta duplicidade e desconsiderada. - Kelly Christine.
			dbSkip()
			Loop
		Endif

		If E5_TIPODOC == "LJ" 		// Vendas a Vista, est  contido em L1_DINHEIRO
			// Trata Devolucoes nao utiliza o campo E5_MOEDA.
			If  SE5->E5_RECPAG == "P"  .and.  Empty(SE5->E5_PREFIXO) .and.  SE5->E5_TIPODOC == "LJ"		//.and. Empty(SE5->E5_NUMERO) 
			Else
				dbSkip()
				Loop
			Endif
		Endif
		
		IF E5_TIPODOC == "VL" // Quando o titulo for pago automaticamente pelo sistema 
			If SE5->E5_RECPAG == "R" .AND. !Empty(SE5->E5_PREFIXO)
				DbSkip()
				Loop
			EndIf
		EndIf
  			
		IF E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL"  //Valores de Baixas
			dbSkip()
			Loop
		Endif
		
		//Verifica se tem cancelamento para este titulo. 
		If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
			dbSkip()
			Loop
		EndIf
		
		nValor := SE5->E5_VALOR		
		
		IF Empty(SE5->E5_TIPODOC) .AND. SE5->E5_RECPAG=="R"
			
			//
			// Troco  entra no resumo como recebimentos mas para o batimento trato como batimento.
			//
			
			
			nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == ALLTRIM(GetMv("MV_SIMB1"))})
			IF nScan <> 0         // Se o numerario ja tiver sido utilizado em outra ocasiao, soma o valor. Caso contrario, cria nova entrada no aDataDia
				aDataDia[nScan][2] += SE5->E5_VALOR
			ELSE
				If	alltrim(SE5->E5_TIPO)#"NCC" .and. !(alltrim(SE5->E5_TIPO) $ ("CR|CS|DP|CR")) 		//	NCC -  Sinal  - Duplicata
					If cPaisLoc <> "BRA"
						AADD(aDataDia, {GetMv("MV_SIMB1"), SE5->E5_VALOR,StrZero(Val(SE5->E5_MOEDA),2)})
					Else
						AADD(aDataDia, {GetMv("MV_SIMB1"), SE5->E5_VALOR})
					Endif
				Endif
			Endif
			
		Else
			
			If cPaisLoc <> "BRA"
				
				IF AllTrim(SE5->E5_TIPODOC) == "VL" .And. SE5->E5_RECPAG == "P" .And. GetMV("MV_LJTRLOC") 
				
					nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == ALLTRIM(GetMv("MV_SIMB1"))})
					IF nScan <> 0         // Se o numerario ja tiver sido utilizado em outra ocasiao, soma o valor. Caso contrario, cria nova entrada no aDataDia
						aDataDia[nScan][2] -= SE5->E5_VALOR
					ELSE
						If	alltrim(SE5->E5_TIPO)#"NCC" .and. !(alltrim(SE5->E5_TIPO) $ ("CR|CS|DP|CR")) 		//	NCC -  Sinal  - Duplicata
							If cPaisLoc <> "BRA"
								AADD(aDataDia, {GetMv("MV_SIMB1"), SE5->E5_VALOR * (-1),StrZero(Val(SE5->E5_MOEDA),2)})
							Else
								AADD(aDataDia, {GetMv("MV_SIMB1"), SE5->E5_VALOR * (-1)})
							Endif
						Endif
					Endif
					
					DbselectArea("SE5")
					SE5->(dbSkip())
					Loop

						
				Endif
				
				// Duplicatas  (Deverao ser Abatidos do Caixa)
				If ALLTRIM(SE5->E5_TIPO) == "DP"
					
					nScan := aScan(aDuplicata ,{ |x| AllTrim(x[1]) == "DP" })
					IF nScan <> 0
						aDuplicata[nScan][2] += (SE5->E5_VALOR)
					ELSE
						AADD(aDuplicata, {"DP", SE5->E5_VALOR })
					Endif
					
					nScan := aScan(aOutros ,{ |x| AllTrim(x[1]) == "OUT" })
					IF nScan <> 0
						aOutros[nScan][2] += (SE5->E5_VALOR )
					ELSE
						AADD(aOutros, {"OUT", SE5->E5_VALOR })
					Endif
					
				Endif
				
				
				// Sinal (Deverao ser Abatidos do Caixa)
				If ALLTRIM(SE5->E5_TIPO) == "CS"
					
					nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) == "CS" })
					IF nScan <> 0
						aCreditoV[nScan][2] += (SE5->E5_VALOR )
					ELSE
						AADD(aCreditoV, {"CR", SE5->E5_VALOR })
					Endif
					
					nScan := aScan(aOutros ,{ |x| AllTrim(x[1]) == "OUT" })
					IF nScan <> 0
						aOutros[nScan][2] += (SE5->E5_VALOR )
					ELSE
						AADD(aOutros, {"OUT", SE5->E5_VALOR })
					Endif
					
				Endif
				
			Endif
			
			
			If alltrim(SE5->E5_TIPO) <> "NCC"  .AND.  !(ALLTRIM(SE5->E5_TIPO) $ "CR|CS|DP|CR")
			    
				If (SE5->E5_TIPODOC) == "TR" .AND. (SE5->E5_RECPAG) == "R" .AND. Empty(SE5->E5_TIPO)
				   //Troco Inicial do Assistente de Abertura do Caixa
				   nValor   := SE5->E5_VALOR  
				   lTrocoIni:= .T.
				Else					
   				   nValor:= SE5->E5_VALOR * -1
   				EndIf   
				
				nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == ALLTRIM(SE5->E5_TIPO)})
				IF nScan <> 0         // Se o numerario ja tiver sido utilizado em outra ocasiao, soma o valor.  Caso contrario, cria nova entrada no aDataDia
					aDataDia[nScan][2] := aDataDia[nScan][2] + nValor
				ELSE
					If cPaisLoc <> "BRA"
					    If lTrocoIni //Magh
                            AADD(aDataDia, {"TC", nValor ,StrZero(Val(SE5->E5_MOEDA),2)})					   
                            lTrocoIni:= .F.
                        Else    
						    AADD(aDataDia, {SE5->E5_TIPO, nValor ,StrZero(Val(SE5->E5_MOEDA),2)})
					    EndIf
					Else
    			        If lTrocoIni //Magh
                            AADD(aDataDia, {"TC", nValor })
                            lTrocoIni:= .F.
                        Else    
							AADD(aDataDia, {SE5->E5_TIPO, nValor })
						EndIf	
					EndIf
				ENDIF

				
				
				// Trata Devolucoes nao utiliza o campo E5_MOEDA.
				If  SE5->E5_RECPAG == "P"  .and.  Empty(SE5->E5_PREFIXO) .and.  SE5->E5_TIPODOC == "LJ"		//.and. Empty(SE5->E5_NUMERO) 
					
					nValor:= SE5->E5_VALOR
					
					//          Contra Partida (Venda c/Sinal, Troca ,  Devolucao)
					//
					// E importante lembrar que aCaixa[P_VEND_CREDITO] e utilizado pela
					//   Venda com Sinal
					//   Troca
					//   Devolucao
					//
					// Sendo que no caso devolucao Existem Tres casos distintos.
					// - ( 1 )Devolucao de R$ ocorre Sangria logo devo fazer a contrapartida.
					// - ( 2 )Devolucao de CH no dia o sistema apaga o financeiro E1 ccom "DEL"
					//        o saldo nao diminui devido estarmos olhando o E5. para diminuir
					//        nao fazemos o lancamento do credito.(NAO HA LANCAMENTO DO aCaixa(P_VEND_CREDITO))
					// - ( 3 )Caso devolucao em que o sistema gera uma Ncc. Neste caso o saldo
					//        deve se manter.
					
					nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) == "CS" })
					IF nScan <> 0
						aCreditoV[nScan][2] += nValor
					ELSE
						AADD(aCreditoV, {"CS", nValor})
					Endif
					
				Endif
				
			Endif
			
		Endif
		
		DbselectArea("SE5")
		SE5->(dbSkip())
		
	END
	
	
	
	////////////////////////////////////////////////////////////////////////////////////////////////////
	// SL1 - Vendas do dia
	////////////////////////////////////////////////////////////////////////////////////////////////////
	// Vendas no dia, registra
	// Leitura dos arquivos L1 e L4 para considerar as vendas no dia do fechamento
	// Recupera as vendas com base no SL4
	
    #IFDEF TOP

   	   lQuery    := .T.                                  
	   cAliasSL1 := "QRYSL1"
	   
	   cQuery    := "SELECT SL1.*, SL1.R_E_C_N_O_ RECNO"
       cQuery += " FROM "
       cQuery += RetSqlName("SL1") + " SL1 "
       cQuery += " WHERE "
       cQuery += "L1_FILIAL = '"  + xFilial( "SL1" ) + "' AND "
       cQuery += "L1_OPERADO = '" + cCaixa           + "' AND "    
       cQuery += "L1_EMISNF = '"  + DTOS(dDtFecha)   + "' AND "    
       cQuery += "L1_DOC <> '"    + Space(Len(SL1->L1_DOC)) + "' AND " //L1_DOC not Empty
       

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Em outros paises nao pode entrar no resumo de caixa    ³
 	   //³ devido se tratar de vendas de valor a menor ou seja a  ³
	   //³ ncc esta maior que o valor da venda. Neste caso        ³
	   //³ nao ha entrada de dinheiro no caixa do cliente         ³
	   //³ sera gerada um sangria do troco ou uma ncc da diferenca³
	   //³		                                                  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If cPaisLoc <> "BRA"
          cQuery += " L1_VLRTOT > 0 AND "
       Endif
        
       cQuery += "SL1.D_E_L_E_T_ = ' '"
        
       cQuery    := ChangeQuery(cQuery)
       dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSL1,.F.,.T.)

    #ELSE              

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Criado filtro uma vez que não tem indice para campo ³
      //³L1_EMISNF. Se o parametro MV_LJDTORC = N, não devera³
      //|olhar o campo L1_EMISSAO pois nesse campo eh gravada|
      //|a data do orcamento e nao da venda.                 |
      //|MV_LJDTORC esta definido na LJ010NUM do LOJA010B    |              
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     
	   dbSelectArea(cAliasSL1)
       cFiltro1  := "L1_FILIAL == '" + xFilial("SL1") + "' .AND. L1_OPERADO == '" + cCaixa + "' .AND. DTOS(L1_EMISNF) == '" + DTOS(dDtFecha)+"' "
       cFiltro1  += " .AND. !Empty(L1_DOC)" 

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Em outros paises nao pode entrar no resumo de caixa    ³
 	   //³ devido se tratar de vendas de valor a menor ou seja a  ³
	   //³ ncc esta maior que o valor da venda. Neste caso        ³
	   //³ nao ha entrada de dinheiro no caixa do cliente         ³
	   //³ sera gerada um sangria do troco ou uma ncc da diferenca³
	   //³		                                                  ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

       If cPaisLoc <> "BRA"
          cFiltro1 += " .AND. L1_VLRTOT > 0 "
       Endif       
       
       cIndexSL1:= "L1_FILIAL+L1_OPERADO+DTOS(L1_EMISNF)"
       cTrabSL1 := CriaTrab(nil,.f.)
   
       IndRegua(cAliasSL1,cTrabSL1,cIndexSL1,,cFiltro1,,.F.)
       nIndSL1:= RetIndex(cAliasSL1)+1
       dbSetIndex(cTrabSL1+OrdBagExt())
       dbSetOrder(nIndSL1)
       dbgotop()	
    #ENDIF
		
	WHILE !EOF()
		
	
		// Checa se o orcamento pode ser utilizado (se foi faturado e gerou financeiro)
		//
		IF !Kx200CkOrc(If(lQuery,(cAliasSL1)->RECNO,(cAliasSL1)->(RECNO())))
			dbSelectArea(cAliasSL1)
			dbSkip()
			LOOP
		ENDIF
		
		
		dbSelectArea( "SL2" )
		dbSetOrder(1)
		dbSeek( xFilial("SL2") + (cAliasSL1)->L1_NUM )
		
		dbSelectArea( "SF4" )
		dbSetOrder(1)
		dbSeek( xFilial("SF4") + SL2->L2_TES )
		
		dbSelectArea( "SL4" )
		dbSetOrder(1)
		dbSeek( xFilial("SL4") + (cAliasSL1)->L1_NUM )
				
		dbSelectArea( cAliasSL1 )
		If SF4->F4_DUPLIC != "S"
			dbSkip()
			Loop
		Endif
		
		dbSelectArea( "SL4" )
		DbSetOrder(1)
		dbSeek( xFilial("SL4") + (cAliasSL1)->L1_NUM )
		
		While !Eof() .and. SL4->L4_NUM == (cAliasSL1)->L1_NUM  .and. SL4->L4_FILIAL == (cAliasSL1)->L1_FILIAL
			
			if cPaisLoc <> "BRA"
				If SL4->L4_MOEDA <> Val(cMoeda)
					SL4->(DBSKIP())
					LOOP
				Endif
			Endif
			
			
			// Duplicatas  (Deverao ser Abatidos do Caixa)
			If ALLTRIM(SL4->L4_FORMA) = "DP"
				nScan := aScan(aDuplicata ,{ |x| AllTrim(x[1]) == "DP" })
				IF nScan <> 0
					aDuplicata[nScan][2] +=  SL4->L4_VALOR
				ELSE
					AADD(aDuplicata, {"DP", SL4->L4_VALOR })
				Endif
				
				nScan := aScan(aOutros ,{ |x| AllTrim(x[1]) == "OUT" })
				IF nScan <> 0
					aOutros[nScan][2] += SL4->L4_VALOR
				ELSE
					AADD(aOutros, {"OUT", SL4->L4_VALOR })
				Endif
				
			Endif
			
			
			// Sinal (Deverao ser Abatidos do Caixa)
			If ALLTRIM(SL4->L4_FORMA) $ "CS|CR"
				nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) $ "CS|CR" })
				IF nScan <> 0
					aCreditoV[nScan][2] += SL4->L4_VALOR
				ELSE
					AADD(aCreditoV, {"CR", SL4->L4_VALOR })
				Endif
				
				nScan := aScan(aOutros ,{ |x| AllTrim(x[1]) == "OUT" })
				IF nScan <> 0
					aOutros[nScan][2] += SL4->L4_VALOR
				ELSE
					AADD(aOutros, {"OUT", SL4->L4_VALOR })
				Endif
				
			Endif
			
			
			If alltrim(SL4->L4_FORMA) <> "NCC"  .AND. !(ALLTRIM(SL4->L4_FORMA) $ "CR|CS|DP|CR")
				
				If cPaisLoc <> "BRA"
					//Verifica o simbolo da moeda pois no SL4 e gravado o conteudo do MV_SIMB1...5
					If Alltrim(cAgCx) == GetMv("MV_SIMB"+Str(Val(cMoeda),1))
						nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == "$" })
					Else
						nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == ALLTRIM(SL4->L4_FORMA) })
					EndIf
				Else
					nScan := aScan(aDataDia ,{ |x| AllTrim(x[1]) == ALLTRIM(SL4->L4_FORMA) })
				Endif
				
				IF nScan <> 0
					aDataDia[nScan][2] += SL4->L4_VALOR
				Else
					If cPaisLoc <> "BRA"
						//Verifica o simbolo da moeda pois no SL4 e gravado o conteudo do MV_SIMB1...5
						If Alltrim(cAgCx) == GetMv("MV_SIMB"+Str(Val(cMoeda),1))
							AADD(aDataDia, {"$", SL4->L4_VALOR ,StrZero(SL4->L4_MOEDA,2)})
						Else
							AADD(aDataDia, {SL4->L4_FORMA, SL4->L4_VALOR ,StrZero(SL4->L4_MOEDA,2)})
						EndIf
					Else
						AADD(aDataDia, {SL4->L4_FORMA, SL4->L4_VALOR})
					Endif
				Endif
			Endif
			
			DbSelectArea("SL4")
			SL4->(DBSKIP())
			
		Enddo
		
		dbSelectArea(cAliasSL1)
		(cAliasSL1)->(dbSkip())
		
	Enddo
	

	
	////////////////////////////////////////////////////////////////////////////////////////////////////
	// SD1 - Devolucoes do dia
	////////////////////////////////////////////////////////////////////////////////////////////////////
	
	dbSelectArea("SD1")
	dbSetOrder(3)
	If dbSeek(xFilial("SD1")+Dtos(dDtFecha))
		While SD1->(!Eof( )) .and. D1_FILIAL == xFilial("SD1") .and. Dtos(dDtFecha) == Dtos(SD1->D1_EMISSAO)
			If SD1->D1_TIPO == "D" .And. SD1->D1_ORIGLAN == "LO" .AND. Subst(SD1->D1_NUMCQ,1,3) == cCaixa //.AND. ! Empty(SD1->D1_NFORI)
				
				nDevolucao:=0
				
				if cPaisLoc # "BRA"
					If Alltrim(cAgCx) # "."
						dbSkip()
						Loop
					Endif
				Endif
				
				nDevolucao:=((SD1->D1_TOTAL + SD1->D1_VALIPI) - SD1->D1_VALDESC)
				
				
				nScan := aScan(aDevolucoes ,{ |x| AllTrim(x[1]) == "DEV"})
				IF nScan <> 0         // Se o numerario ja tiver sido utilizado em outra ocasiao, soma o valor.  Caso contrario, cria nova entrada no aDataDia
					aDevolucoes[nScan][2] := aDevolucoes[nScan][2] +  nDevolucao
				ELSE
					AADD(aDevolucoes, {"DEV", nDevolucao })
				ENDIF
				
				
				IF ALLTRIM(SD1->D1_TIPO_NF) = "T" .And. cPaisLoc == "BRA"
					// Quando o parametro MV_DEVNCC estiver como "1" ou estiver como "3" e o usuario decidiu fazer
					// a devolucao em dinheiro, nao eh gerado um lancamento de credito no SE1, portanto o valor
					// do credito deve ser considerado neste momento.
					// Caso exista o titulo no SE1, o valor do credito ja foi considerado anteriormente.
					SE1->(dbSetOrder(1))
					If ! SE1->(dbSeek(xFilial("SE1")+SD1->D1_SERIE+SD1->D1_DOC))
						nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) == "CS" })
						IF nScan <> 0
							aCreditoV[nScan][2] += nDevolucao
						ELSE
							AADD(aCreditoV, {"CS", nDevolucao})
						Endif
					EndIf
				Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando ocorria a Devolucao de uma Venda para Cliente Conta Corrente, e o titulo ainda estava aberto no ³
				//³financeiro, este titulo era excluido pelo sistema e, sendo assim, o Resumo de Caixa ficava errado por- ³
				//³que registrava a devolucao de uma Venda para Cliente Conta Corrente, mas nao registrava a contra parti-³
				//³da deste lancamento. Sendo assim, nesses casos sera realizada a contra partida incluindo o mesmo valor ³
				//³no credito de venda. - Kelly, 04/07/03.                                                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  	dbSelectArea("SE1")
			  	dbSetOrder(2)
			  	If	!dbSeek(xFilial("SE1")+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_SERIORI+SD1->D1_NFORI)
					// Se o titulo nao foi localizado no Contas a Receber, indica que o titulo foi excluido quando da
					// devolucao da Venda, ja que o titulo ainda estava em aberto. Msg exibida pelo sistema na devolucao:				  		
					// "Em virtude de nao haverem titulos baixados, todos os titulos dessa venda foram cancelados!"
										
					// Posiciona o SF2 para descobrir qual foi a Forma de Pagto na Venda da Mercadoria
					dbSelectArea("SF2")
					DbSetOrder(1)
					dbSeek(xFilial("SF2")+SD1->D1_NFORI+SD1->D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA)
						
					// Verifica se a Forma de Pagto e CONTA CORRENTE.
					dbSelectArea("SE4")
					DbSetOrder(1)					
					dbSeek(xFilial("SE4")+SF2->F2_COND)
						
					If SE4->E4_CORRENT == "S"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Incluida a verificacao da matriz "aCreditoV" para evitar³
						//³que a variavel nScan estivesse <> 0 por outra consulta  ³
						//³anterior.                                               ³                              
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nScan := aScan(aCreditoV ,{ |x| AllTrim(x[1]) == "CS"})
						If nScan <> 0
							aCreditoV[nScan][2] += nDevolucao
						Else
							AADD(aCreditoV, {"CS", nDevolucao})
						Endif
					Endif
				Endif								
			Endif
						
			dbSelectArea("SD1")
			dbSkip()
			While !Empty(cNumero) .and. cNumero == SD1->D1_SERIORI+SD1->D1_NFORI
				dbSkip()
			EndDo
		EndDo
	Endif
	
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Limpa o filtro e apaga os indices da memoria³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	If !lQuery
		dbSelectArea("SL1")
		dbClearFilter()
		RetIndex("SL1")
		Ferase(cTrabSL1+OrdBagExt())
	Else
		dbSelectArea(cAliasSL1)
		dbCloseArea()
	Endif	
ELSE
	
	// Caso a operacao seja de visualizacao, recupera os dados do proprio PB6
	//
	
	dbSelectArea("PB6")
	DbSetOrder(2)
	
	If cPaisLoc <> "BRA"
		cCaixa := PB6->PB6_COD
		cMoeda := PB6->PB6_MOEDA
		cAgCx  := PB6->PB6_AGENCI // cAgCx  := Alltrim(GetMv("MV_SIMB"+Substr(cMoeda,2,1)))
		dbSeek(xFilial("PB6") + cCaixa + DTOS(dDtFecha) + cMoeda)
	Else		//Brasil
		dbSeek(xFilial("PB6") + cCaixa + DTOS(dDtFecha))
	EndIf
	
	WHILE !EOF() .AND. PB6_FILIAL == xFilial("PB6") .AND. PB6_COD == cCaixa .AND.;
		DTOS(PB6_DTFECH) == DTOS(dDtFecha)
		
		If cPaisLoc <> "BRA"
			// Checa se a moeda do movimento eh a do caixa qm questao
			//
			If Alltrim(PB6->PB6_MOEDA) # StrZero(Val(cMoeda),2)
				DbSkip()
				Loop
			EndIf
		EndIf
		
		IF ALLTRIM(PB6->PB6_FORMA) $ "DEV|CRD|DP|OUT"
			DBSKIP()
			Loop
		Endif
		
		If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
			AADD(aDataDia, {PB6->PB6_FORMA, PB6->PB6_VDIGIT, PB6->PB6_VAPURA,StrZero(Val(PB6->PB6_MOEDA),2) })
		Else		//Brasil
			AADD(aDataDia, {PB6->PB6_FORMA, PB6->PB6_VDIGIT, PB6->PB6_VAPURA })
		EndIf
		
		dbSkip()
	END
	
	
ENDIF

// Se for uma operacao de atualizacao, inicializa o aCols para comparar com o aDataDia
//
IF cOper == "A"
	dbSelectArea("PB6")
	DbSetOrder(2)
	If cPaisLoc <> "BRA"
		dbSeek(xFilial("PB6")+cCaixa+DTOS(dDtFecha)+cMoeda)
	Else
		dbSeek(xFilial("PB6")+cCaixa+DTOS(dDtFecha))
	EndIf
	
	WHILE !EOF() .AND. PB6_FILIAL == xFilial("PB6") .AND. PB6_COD == cCaixa .AND.;
		DTOS(PB6_DTFECH) == DTOS(dDtFecha)
		
		If cPaisLoc <> "BRA"
			// Checa se a moeda do movimento eh a do caixa qm questao
			//
			If Alltrim(PB6->PB6_MOEDA) # StrZero(Val(cMoeda),2)
				DbSkip()
				Loop
			EndIf
		EndIf
		
		IF ALLTRIM(PB6->PB6_FORMA) $ "DEV|CRD|DP|OUT"
			DBSKIP()
			LOOP
		ENDIF
		
		If cPaisLoc <> "BRA"
			AADD(aCols, {PB6->PB6_FORMA, Kx200NFor(PB6->PB6_FORMA), PB6->PB6_VDIGIT,StrZero(Val(PB6->PB6_MOEDA),2)})
		Else			//Brasil
			AADD(aCols, {PB6->PB6_FORMA, Kx200NFor(PB6->PB6_FORMA), PB6->PB6_VDIGIT,"",""})
		EndIf
		PB6->(dbSkip())
	END
ENDIF

// Efetua comparacao do aDataDia com o aCols para definir a exibicao dos dados em tela
//
IF LEN(aDataDia) == 0
	
	If  LEN(aDevolucoes) ==0  .and. LEN(aCreditoV) == 0 .and.  LEN(aDuplicata) ==0
		// Se nao houver sido recuperado nenhum dado pelo aDataDia, cancela a operacao.
		//
		If Alltrim(FunName()) # "KEXAA30"
			MSGBOX(STR023, STR001, "INFO")
		EndIf
	Else
		// Consideras Devolucoes, Creditos de Venda e Duplicatas
		IF    cOper == "A"
			Kx200Grava("A")
		ELSEIF cOper == "I"
			Kx200Grava("I")
		ENDIF
		//#DEFINE STR042 "Nao houve movimentacao de numerarios apenas Devolucoes/Creditos de Venda ou Duplicatas"
		MsgInfo(STR042)
	Endif
	
	lRet := .F.
	Return(lRet)
	
ELSE
	IF cOper == "I"
		// Preenche os dados do aCols com os numerarios detectados no aDataDia
		// para a operacao de inclusao de dados
		//
		FOR nFor := 1 TO LEN(aDataDia)
			If	!(aDataDia[nFor][1] $ "CS|CR") 		//	Nao considerar Vendas Efetuadas atraves do Sinal - Kelly.
				if cPaisLoc # "BRA"
					AADD(aCols, {aDataDia[nFor][1], Kx200NFor(aDataDia[nFor][1]), 0,aDataDia[nFor][3]})
				Else
					AADD(aCols, {aDataDia[nFor][1], Kx200NFor(aDataDia[nFor][1]), 0,"",""})
				Endif
			Endif
		NEXT
	ELSEIF cOper == "A"
		nScan    := 0
		aTempDia := { }
		// Compara os dados do aCols com os dados do aDataDia para exibir as formas
		// de pagamento adequadas.
		FOR nFor := 1 TO LEN(aDataDia)
			nScan := aScan(aCols ,{ |x| ALLTRIM(x[1]) == ALLTRIM(aDataDia[nFor][1]) })
			
			IF nScan == 0
				If cPaisLoc # "BRA"
					AADD(aCols, {aDataDia[nFor][1], Kx200NFor(aDataDia[nFor][1]), 0,aDataDia[nFor][3]})
				Else
					AADD(aCols, {aDataDia[nFor][1], Kx200NFor(aDataDia[nFor][1]), 0,"",""})
				Endif
			ENDIF
		NEXT
		
		// Cria uma variavel temporaria para indexar o aDataDia igual ao aCols, para
		// nao perder a integridade de dados na gravacao.
		//
		FOR nFor := 1 TO LEN(aCols)
			// Procura o item do aCols no aDataDia
			//
			nScan := aScan(aDataDia ,{ |x| ALLTRIM(x[1]) == ALLTRIM(aCols[nFor][1]) })
			
			// Atualiza a variavel temporaria
			//
			If cPaisLoc <> "BRA"
				AADD(aTempDia, {aCols[nFor][1], IIF(nScan == 0, 0, aDataDia[nScan][2]),aDataDia[nFor][3] })
			Else
				AADD(aTempDia, {aCols[nFor][1], IIF(nScan == 0, 0, aDataDia[nScan][2]) })
			Endif
			
		NEXT
		
		// Copia a variável temporaria na aDataDia
		//
		aDataDia := ACLONE(aTempDia)
		
	ELSEIF cOper == "V"
		// Atualiza o aCols com os dados recuperados pelo aDataDia
		//
		FOR nFor := 1 TO LEN(aDataDia)
			If cPaisLoc <> "BRA"
				AADD(aCols, {aDataDia[nFor][1], Kx200NFor(aDataDia[nFor][1]), aDataDia[nFor][2],aDataDia[nFor][3] ,aDataDia[nFor][4]})
			Else
				AADD(aCols, {aDataDia[nFor][1], Kx200NFor(aDataDia[nFor][1]), aDataDia[nFor][2], aDataDia[nFor][3],"",""})
			Endif
		NEXT
	ENDIF
ENDIF

If Alltrim(FunName()) == "KEXAA30"
	_aDataDia   := aDataDia
	_aDuplicata := aDuplicata
	_aCreditoV	:= aCreditoV
	_aDevolucoes:= aDevolucoes
	_aOutros		:= aOutros
EndIf

RestArea(aArea)

RETURN(lRet)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | NomeCaixa|Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Recuperar nome do caixa                                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function NomeCaixa(cCaixa, cOpera)
LOCAL lRet

aSvArea := GetArea()

dbSelectArea("SA6")
dbSetOrder(1)
IF dbSeek(xFilial()+cCaixa)
	cNomeCx   := SA6->A6_NOME
	lRet      := .T.
	//
	// Verifica se o item selecionado e caixa
	//
	IF ALLTRIM(A6_AGENCIA) # "." .AND. ALLTRIM(A6_NUMCON) # "."
		MSGBOX(STR018, STR004, "ALERT")
		lRet := .F.
		RETURN(lRet)
	ENDIF
	
	//
	// Verifica se o caixa permite alteracoes nos dados (caixa fechado)
	//
	
	IF cOpera # "V"
		IF !EMPTY(A6_DATAFCH)
			MSGBOX(STR015, STR004, "ALERT")
			lRet := .F.
			RETURN(lRet)
		ENDIF
		
		IF DTOS(A6_DATAABR) # DTOS(dDtFecha)
			MSGBOX(STR017, STR004, "ALERT")
			lRet := .F.
			RETURN(lRet)
		ENDIF
	ENDIF
	
	//
	// Verifica se o usuario ja digitou dados para este caixa
	//
	
	IF cOpera $ "I"
		dbSelectArea("PB6")
		dbSetOrder(1)
		IF dbSeek(xFilial("PB6")+cCaixa+DTOS(dDtFecha))
			MSGBOX(STR019, STR004, "ALERT")
			lRet := .F.
			RETURN(lRet)
		ENDIF
	ENDIF
	
ELSE
	cNomeCx   := STR011
	lRet      := .F.
ENDIF

RestArea(aSvArea)

RETURN(lRet)

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx200Grava|Autor TI1469 - Paulo Felix  | Data    08/ago/00  |
+----------+----------+----------------------------+--------------------+
|Descricao | Atualizar arquivo PB6 com dados de batimento de caixa      |
+----------+------------------------------------------------------------+
|Uso       | Especifico projeto Kodak                                   |
+----------+------------------------------------------------------------+
|Parametros|       A - ALTERAR A PARTIR DO MENU                         |
|          |       I - INCLUIR A PARTIR DO MENU                         |
+----------+------------------------------------------------------------+
*/
Function Kx200Grava(cOperacao)
LOCAL nFor
Local nValorT:=0

// Estou acrescentando no final para nao ser visto pelo usuario este campo
If len(aDuplicata)#0
	//	#DEFINE STR041 "DUPLICATA"
	If cPaisLoc <> "BRA"
		AADD(aDataDia, {"DP", aDuplicata[1][2],StrZero(SA6->A6_MOEDA,2)})
		AADD(aCols, {"DP", STR041 , 0 , StrZero(SA6->A6_MOEDA,2)})
	Else
		AADD(aDataDia, {"DP", aDuplicata[1][2]})
		AADD(aCols, {"DP", STR041 , 0 , "",""})
	EndIf
Endif


If len(aCreditoV)#0
	//	#DEFINE STR040 "CREDITO DE VENDAS"
	If cPaisLoc <> "BRA"
		AADD(aDataDia, {"CRD", aCreditoV[1][2],StrZero(SA6->A6_MOEDA,2)})
		AADD(aCols, {"CRD", STR040 , 0 , StrZero(SA6->A6_MOEDA,2)})
	Else
		AADD(aDataDia, {"CRD", aCreditoV[1][2]})
		AADD(aCols, {"CRD", STR040 , 0 , "",""})
	EndIf
Endif


// Estou acrescentando no final para nao ser visto pelo usuario este campo
If len(aDevolucoes)#0
	//	#DEFINE STR039 "DEVOLUCAO"
	If cPaisLoc <> "BRA"
		AADD(aDataDia, {"DEV", aDevolucoes[1][2]*-1,StrZero(SA6->A6_MOEDA,2)})
		AADD(aCols, {"DEV", STR039 , 0 , StrZero(SA6->A6_MOEDA,2)})
	Else
		AADD(aDataDia, {"DEV", aDevolucoes[1][2]*-1})
		AADD(aCols, {"DEV", STR039 , 0 , "",""})
	EndIf
Endif



// Contra partida Outros/Conta Corrente
If len(aOutros)#0
	//	#DEFINE STR043 "OUTROS/CONTA CORRENTE"
	If cPaisLoc <> "BRA"
		AADD(aDataDia, {"OUT", aOutros[1][2]*-1, StrZero(SA6->A6_MOEDA,2)})
		AADD(aCols, {"OUT", STR043 , 0 , StrZero(SA6->A6_MOEDA,2)})
	Else
		AADD(aDataDia, {"OUT", aOutros[1][2]*-1})
		AADD(aCols, {"OUT", STR043 , 0 , "",""})
	EndIf
Endif



// // Verifica se o usuario confirmou a alteracao
//
dbSelectArea("PB6")
IF cOperacao == "I"
	// Adiciona os registros a base de dados
	FOR nFor := 1 TO LEN(aCols)
		RecLock("PB6",.T.)
		FIELD->PB6_FILIAL := xFilial("PB6")
		FIELD->PB6_COD    := cCaixa
		FIELD->PB6_DTFECH := dDtFecha
		FIELD->PB6_FORMA  := aCols[nFor][1]
		FIELD->PB6_NFORMA := aCols[nFor][2]
		FIELD->PB6_VDIGIT := aCols[nFor][3]
		If cPaisLoc <> "BRA"
			FIELD->PB6_MOEDA  := aCols[nFor][4]
		Else		//Brasil
			FIELD->PB6_MOEDA  := "01"  //Somente gravado no Brasil para utilizacao no relatorio KEXR150
		EndIf
		FIELD->PB6_VAPURA := aDataDia[nFor][2]
		If cPaisLoc # "BRA"
			FIELD->PB6_AGENCI := cAgCx
		EndIf
		MsUnlock()
	NEXT
ELSEIF cOperacao == "A"
	// Adiciona os registros a base de dados
	FOR nFor := 1 TO LEN(aCols)
		If cPaisLoc <> "BRA"
			DbSelectArea("PB6")
			DbSetOrder(2)
			IF dbSeek(xFilial("PB6") + cCaixa + DTOS(dDtFecha) + cMoeda + aCols[nFor][1])
				RecLock("PB6",.F.)
			ELSE
				RecLock("PB6",.T.)
			ENDIF
		Else
			DbSelectArea("PB6")
			DbSetOrder(1)
			IF dbSeek(xFilial("PB6") + cCaixa + DTOS(dDtFecha) + aCols[nFor][1])
				RecLock("PB6",.F.)
			ELSE
				RecLock("PB6",.T.)
			ENDIF
		Endif
		FIELD->PB6_FILIAL := xFilial("PB6")
		FIELD->PB6_COD    := cCaixa
		FIELD->PB6_DTFECH := dDtFecha
		FIELD->PB6_FORMA  := aCols[nFor][1]
		FIELD->PB6_NFORMA := aCols[nFor][2]
		FIELD->PB6_VDIGIT := aCols[nFor][3]
		If cPaisLoc <> "BRA"
			FIELD->PB6_MOEDA  := aCols[nFor][4]
		Else
			FIELD->PB6_MOEDA  := "01"  //Somente gravado no Brasil para utilizacao no relatorio KEXR150
		Endif
		FIELD->PB6_VAPURA := aDataDia[nFor][2]
		If cPaisLoc # "BRA"
			FIELD->PB6_AGENCI := cAgCx
		EndIf
		MsUnlock()
	NEXT
ENDIF

RETURN


/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx200NFor|Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Recuperar nome da forma de pagamento                       |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx200NFor(cForma)

//LOCAL cForma
LOCAL cNomeForma := ""
LOCAL aArea      := GetArea()

dbSelectArea("SX5")
dbSeek(xFilial("SX5") + "24" + cForma)

IF FOUND()
	#IFDEF SPANISH
		cNomeForma := SUBSTR(SX5->X5_DESCSPA, 1, 20)
	#ELSE
		#IFDEF ENGLISH
			cNomeForma := SUBSTR(SX5->X5_DESCENG, 1, 20)
		#ELSE
			cNomeForma := SUBSTR(SX5->X5_DESCRI, 1, 20)
		#ENDIF
	#ENDIF
ELSE
	cForma  := Alltrim(cForma)
	IF cForma = "DEV"		
		cNomeForma := STR039     //"DEVOLUCAO"
	ELSEIF cForma = "CRD"		
		cNomeForma := STR040     //"CREDITO DE VENDAS"
	ELSEIF cForma = "DP"		
		cNomeForma := STR041     //"DUPLICATAS"
	ELSEIF cForma = "OUT"
		cNomeForma := STR043	 //"OUTROS/CONTA CORRENTE"
	ELSEIF cForma = "TC"
 	    cNomeForma := STR047	//"TROCO INICIAL"
	ELSE
		cNomeForma := STR024    //"FORMA NAO CADASTRADA"
	Endif
ENDIF

RestArea(aArea)

RETURN(cNomeForma)

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx200CkOrc|Autor  TI1469 - Paulo Felix | Data   12/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Retorna .t. se o orcamento foi faturado e gerou financeiro |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx200CkOrc(nRecno)
LOCAL aSvArea
LOCAL lRet

aSvArea := GetArea()
lRet    := .T.

// Vai para o registro indicado no SL1
//
dbSelectArea("SL1")
dbGoTo(nRecno)

// Verifica se e um orcamento de sinal na captacao de envelopes
//
IF !EMPTY(SL1->L1_SINAL)
	lRet := .F.
	RETURN(lRet)
ENDIF

// Se nao estiver classificado, retorna falso
//
IF EMPTY(SL1->L1_EMISNF)
	lRet := .F.
	RETURN(lRet)
ENDIF

dbSelectArea( "SL2" )
DbSetOrder(1)
dbSeek(xFilial("SL2") + SL1->L1_NUM)

dbSelectArea( "SF4" )
DbSetOrder(1)
dbSeek(xFilial("SF4") + SL2->L2_TES)

// Se o TES nao gerar financeiro, retorna falso
//
IF SF4->F4_DUPLIC != "S"
	lRet := .F.
	RETURN(lRet)
ENDIF

RestArea(aSvArea)

RETURN(lRet)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx200Vld |Autor  TI1469 - Paulo Felix | Data   12/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Retorna .t. se o valor do acols for maior que zero.        |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/

Function Kx200Vld()

Local nTot

nVltotal  := 0
For nTot := 1  to Len(aCols)
	If aCols[nTot,1] $ "DEV|CRD"
		aCols[nTot,3]:=0
	Endif
	If Alltrim(FunName()) == "KEXAA30"
		nVlTotal := nVlTotal + IIF(N==nTot,M->PB6_VDIGIT,aCols[nTot,3])
	Else
		nVltotal  := nVltotal + aCols[nTot,3]
	EndIf
Next

If ValType(oVlTotal) == "O"
	ObjectMethod(oVltotal,"SetText(nVltotal)")
EndIf

If Alltrim(FunName()) == "KEXAA30"
	If M->PB6_VDIGIT < 0 
		MSGBOX(STR006, STR001, "ALERT")
		Return(.F.)	
	EndIf
Else
	IF aCols[n][3] < 0
		MSGBOX(STR006, STR001, "ALERT")
		RETURN(.F.)
	ENDIF
EndIf

RETURN(.T.)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx200Cols |Autor  TI1469 - Paulo Felix | Data   12/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Valida toda a informacao de valores do aCols               |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Function Kx200Cols()
LOCAL nFor

FOR nFor:= 1 TO LEN(aCols)
	If aCols[nFor,1]="DEV|CRD"
		aCols[nFor,3]:=0
	Endif
	
	IF aCols[nFor][3] < 0
		MSGBOX(STR006, STR001, "ALERT")
		RETURN(.F.)
	ENDIF
NEXT

RETURN(.T.)
/*
+----------+----------+----------------------------+--------------------+
|Programa  | NomeCxa  |Autor  TI1469 - Paulo Felix | Data    01/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Recuperar nome do caixa                                    |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function NomeCxa(cCaixa,cSimbAg,cOpera)
LOCAL lRet,lOkAg := .F.
Local nFor

aSvArea := GetArea()

If Empty(cCaixa) .or. Empty(cSimbAg) .or. Valtype(cCaixa) == "U" .or. Valtype(cSimbAg) == "U"
	lRet := .F.
	RestArea(aSvArea)
	Return(lRet)
EndIf

// Ajustando a Moeda para o Seek correto da movimentacao
//
If cSimbAg # "."
	For nFor := 1 to MoedFin()
		cSimbMV  := Alltrim(GetMv("MV_SIMB"+Str(nFor,1)))
		If Alltrim(cSimbMV) == Alltrim(cSimbAg)
			cMoeda := StrZero(nFor,2)
			cNomMoeda:= Alltrim(GetMV("MV_MOEDA"+Alltrim(Str(nFor))))
			lOkAg := .T.
		EndIf
	Next nFor
Else
	cMoeda := "01"
EndIf

If cMoeda == "01"
	cSimbAg := "."
EndIf

dbSelectArea("SA6")
dbSetOrder(1)
IF dbSeek(xFilial()+cCaixa+Alltrim(cSimbAg)) // Busca Caixa E Agencia
	cNomeCx   := SA6->A6_NOME
	lRet      := .T.
	//
	// Verifica se o item selecionado e caixa
	//
	IF  ALLTRIM(A6_NUMCON) # "."   // ALLTRIM(A6_AGENCIA) # "." .AND. - Alterada validacao por conta do novo Seek
		MSGBOX(STR018, STR004, "ALERT")
		lRet := .F.
		RETURN(lRet)
	ENDIF
	
	//
	// Verifica se o caixa permite alteracoes nos dados (caixa fechado)
	//
	
	IF cOpera # "V"
		IF !EMPTY(A6_DATAFCH)
			MSGBOX(STR015, STR004, "ALERT")
			lRet := .F.
			RETURN(lRet)
		ENDIF
		
		IF DTOS(A6_DATAABR) # DTOS(dDtFecha)
			MSGBOX(STR017, STR004, "ALERT")
			lRet := .F.
			RETURN(lRet)
		ENDIF
	ENDIF
	
	//
	// Verifica se o usuario ja digitou dados para este caixa
	//
	
	IF cOpera $ "I"
		dbSelectArea("PB6")
		dbSetOrder(2)
		IF dbSeek(xFilial("PB6")+cCaixa+DTOS(dDtFecha)+cMoeda)
			MSGBOX(STR019, STR004, "ALERT")
			lRet := .F.
			RETURN(lRet)
		ENDIF
	ENDIF
	
ELSE
	cNomeCx   := STR011
	lRet      := .F.
ENDIF

RestArea(aSvArea)

RETURN(lRet)
