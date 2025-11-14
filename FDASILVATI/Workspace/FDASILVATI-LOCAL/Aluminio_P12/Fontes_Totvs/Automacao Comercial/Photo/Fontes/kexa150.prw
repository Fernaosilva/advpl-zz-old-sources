#INCLUDE "Rwmake.ch" 
#INCLUDE "Kexa150.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kexa150  º Autor ³ Kelly Christine    º Data ³  13/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          | Manutencao de Precos.                                      º±±
±±º          |                                                            º±±
±±º Rotinas  | Kexa150	- Tela Principal                                  º±±
±±º          | Kex1501  - Validacao da Parametrizacao da Tela Principal   º±±
±±º          |                                                            º±±
±±º          | Kex151	- Tela de Manutencao de Precos por Porcentagem    º±±
±±º          | Kex1511  - Validacao Paramentros por Porcentagem           º±±
±±º          | Kex1512  - Efetua Alteracao Precos nas Tabelas             º±±
±±º          |                                                            º±±
±±º          | Kex152   - Tela de Manutencao de Precos por Valor          º±±
±±º          | Kex1521  - Validacao Paramentros por Valor                 º±±
±±º          | Kex1522  - Efetua Alteracao Precos nas Tabelas             º±±
±±º          |                                                            º±±
±±º          | Kex153   - Tela de Manutencao de Precos por Markup         º±±
±±º          | Kex1531  - Validacao Paramentros por Markup                º±±
±±º          | Kex1532  - Efetua Alteracao Precos nas Tabelas e, se opta- º±±
±±º          |            do, no Cadastro de Produtos                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa150()

Private cLojIni, cLojFim, cGrpIni, cGrpFim, cProdIni, cProdFim, cFornIni, cFornFim
Private cDtEfet, dlgtel1, dlgtel2, dlgtel3, dlgtel4, cCombo1, cCombo2, cCombo3
Private oMultiline, nMax
Private nTabelas:=0, nAumento:=0, nMarkup := 0, nLin :=0
Private aCombo1 := {}, aCombo2 := {}, aCombo3 := {}
Private aHeader := {}, aCols := {}

cLojIni   := Space(2);		cLojFim   := Space(2);	cGrpIni   := Space(4)
cGrpFim   := Space(4);		cFornIni  := Space(6);	cFornFim  := Space(6)
cProdIni  := Space(15);	cProdFim  := Space(15);dDtEfet   := CTOD("")

cCombo1 := OemToAnsi(STR0001) 			// Aumentar
aAdd(aCombo1,OemToAnsi(STR0001))      // Aumentar
aAdd(aCombo1,OemToAnsi(STR0002))      // Diminuir

cCombo2 := OemToAnsi(STR0003)			// Arredondar
aAdd(aCombo2,OemToAnsi(STR0003))   	// Arredondar
aAdd(aCombo2,OemToAnsi(STR0004))      // Truncar

cCombo3 := OemToAnsi(STR0063) 			// Sim
aAdd(aCombo3,OemToAnsi(STR0063))    	// Sim
aAdd(aCombo3,OemToAnsi(STR0064))    	// Nao

@ 92,105  	To 389,694 Dialog dlgtel1 Title OemToAnsi(STR0005) // Manutencao de precos
@ 08,7     	To 114,291

@ 15,10   	Say OemToAnsi(STR0058)  // Loja 
@ 15,62   	Say OemToAnsi(STR0010)  // De:
@ 15,85   	Get cLojIni   Picture "@!"            
@ 15,168  	Say OemToAnsi(STR0011)  // Ate:
@ 15,214  	Get cLojFim   Picture "@!"            Valid Kex1501(1)

@ 35,10   	Say OemToAnsi(STR0009)  // Grupo
@ 35,62   	Say OemToAnsi(STR0010)  // De:
@ 35,85   	Get cGrpIni   Picture "@!"            Valid Kex1501(2)     		F3 "SBM"
@ 35,168  	Say OemToAnsi(STR0011)  // Ate:
@ 35,214  	Get cGrpFim   Picture "@!"            Valid Kex1501(3)    		F3 "SBM"

@ 55,10   	Say OemToAnsi(STR0012)  // Fornecedor
@ 55,62   	Say OemToAnsi(STR0010)  // De:
@ 55,85   	Get cFornIni  Picture "@!"            Valid Vazio().or.ExistCpo("SA2") 	F3 "SA2"
@ 55,168  	Say OemToAnsi(STR0011)  // Ate:
@ 55,214  	Get cFornFim  Picture "@!"            Valid Kex1501(4)       	F3 "SA2"

@ 75,10  	Say OemToAnsi(STR0013)  // Produto/Servico
@ 75,62    	Say OemToAnsi(STR0010)  // De:
@ 75,85    	Get cProdIni  Picture "@!"            Valid Vazio().or.ExistCpo("SB1")  SIZE 70,8  F3 "SB1" 
@ 75,168   	Say OemToAnsi(STR0011)  // Ate:
@ 75,214 	Get cProdFim  Picture "@!"            Valid Kex1501(5)       SIZE 70,8  F3 "SB1" 

@ 95,169  	Say OemToAnsi(STR0016)  // Data de Efetivacao
@ 95,214 	Get dDtEfet   Valid (Kex1501(6) .AND. NaoVazio()) SIZE 40,8  

@ 125,10  	Button OemToAnsi(STR0055) Size 30,16 Action Kex1501(71) 		// "Porcent. % "
@ 125,74  	Button OemToAnsi(STR0056) Size 30,16 Action Kex1501(72) 		// "Valor"
@ 125,138 	Button OemToAnsi(STR0057) Size 30,16 Action Kex1501(73) 		// "Markup"
@ 128,265 	BmpButton Type 2 Action close(dlgtel1)

Activate Dialog dlgtel1 Centered

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1501  º Autor ³ Kelly Christine    º Data ³  13/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao da Parametrizacao da Tela Principal              º±±
±±º          |                                                            º±±
±±º          | Parametros: 1  - Validacao Filial Final                    º±±
±±º          |             2  - Validacao Grupo Inicial                   º±±
±±º          |             3  - Validacao Grupo Final                     º±±
±±º          |             4  - Validacao Fornecedor Final                º±±
±±º          |             5  - Validacao Produto Final                   º±±
±±º          |             6  - Validacao Data Efetivacao                 º±±
±±º          |             71 - Validacao Geral - Executa Tela Porcent.   º±±
±±º          |             72 - Validacao Geral - Executa Tela Valor      º±±
±±º          |             73 - Validacao Geral - Executa Tela Markup     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kex1501(nVar)                 

Local nParam 	:= nVar
Local lRet 		:= .T.
Local i,j

Do Case
	Case 	nParam == 1 	// Filial Final
			If vazio()
   			M->cLojFim = "99"
			Endif
			If M->cLojFim < M->cLojIni
   			MsgInfo(OemToAnsi(STR0066),OemToAnsi(STR0008)) // Loja final deve ser igual ou maior que a inicial
   			lRet := .F.
			Endif

	Case 	nParam == 2 	// Grupo Inicial
			If vazio()
   			Return(lRet)
			Else
				lRet := A010Grupo()
			Endif

	Case 	nParam == 3 	// Grupo Final
			If vazio()
   			M->cGrpFim = "ZZZZ"
			Else
			   If M->cGrpFim == "ZZZZ"
   	  			Return(lRet)
   			Endif
   			lRet := A010Grupo()
   			If lRet == .F.
      			Return(lRet)
			   Endif
			Endif
			If M->cGrpFim < M->cGrpIni
				MsgInfo(OemToAnsi(STR0027),OemToAnsi(STR0008)) // "Grupo final deve ser igual ou maior ao grupo inicial"
				lRet := .F.
			Endif

	Case 	nParam == 4 	// Fornecedor Final
			If vazio() .OR. (M->cFornFim = "zzzzzz")
   			M->cFornFim = "ZZZZZZ"
			Endif
			If M->cFornFim < M->cFornIni
   			MsgInfo(OemToAnsi(STR0028),OemToAnsi(STR0008)) // Fornecedor final deve ser igual ou maior ao inicial
   			lRet := .F.
			Endif

	Case 	nParam == 5 	// Produto Final
			If Vazio() .OR. (M->cProdFim == "zzzzzzzzzzzzzzz")
   			M->cProdFim := "ZZZZZZZZZZZZZZZ"
			Endif
			If M->cProdFim < M->cProdIni
			   MsgInfo(OemToAnsi(STR0028),OemToAnsi(STR0008)) // Fornecedor final deve ser igual ou maior ao inicial
   			lRet := .F.
			Endif

	Case 	nParam == 6 	// Data de Efetivacao
			If M->dDtEfet < dDataBase 
   			MsgInfo(OemToAnsi(STR0026),OemToAnsi(STR0008)) // Data informada nao deve ser anterior a data do sistema
   			lRet := .F.
			Endif

	Case 	nParam > 70 	// Validacao Geral
			If Empty(cLojFim)  .or. Empty(cGrpFim) .or. Empty(cFornFim) .or.;
				Empty(cProdFim) 
				MsgInfo(OemToAnsi(STR0067),OemToAnsi(STR0008)) // "Atencao. Os Paramentos estao incompletos.			   
   			lRet := .F.
			ElseIf M->dDtEfet < dDataBase
				MsgInfo(OemToAnsi(STR0026),OemToAnsi(STR0008)) // Data de Efetivacao nao pode ser anterior a Data do Sistema
   			lRet := .F.
			Endif

         If lRet
         	If nParam == 71
         	   Kex151()  // Porcentagem
         	ElseIf nParam == 72
         		Kex152()  // Valor
         	ElseIf nParam == 73
					Kex153()  // Markup
				Endif
			Endif         	 
EndCase			
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex151   º Autor ³ Kelly Christine    º Data ³  13/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Tela / Funcao exibida ao escolher o Botao "Porcent. %"     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kex151()

@ 92,105 To 345,420 Dialog dlgtel2 Title OemToAnsi(STR0059) // Manutencao de precos - Porcentagem %
@ 08,7   To 94,149

@ 15,10  Say OemToAnsi(STR0006)   	// Tipo de Manutencao
@ 15,85  ComboBox cCombo1 Items aCombo1  Size 36,21

@ 35,10  Say OemToAnsi(STR0007)   	// Arredondamento
@ 35,85  ComboBox cCombo2 Items aCombo2  Size 41,21

@ 55,10  Say OemToAnsi(STR0062) 	// Tabelas
@ 55,85  Get nTabelas Picture "@E 999999999"  Valid Kex1511(1)

@ 75,10  Say OemToAnsi(STR0015)  	// Aumento/Diminuicao(%)
@ 75,85  Get nAumento  Picture "@E 9999.99"   Valid Kex1511(2)

@ 105,079 BmpButton Type 1 Action Kex1511(3) 
@ 105,123 BmpButton Type 2 Action close(dlgtel2)

Activate Dialog dlgtel2 Centered

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1511  º Autor ³ Kelly Christine    º Data ³  14/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para validar os Parametros (Campos) da Tela de Manu-º±±
±±º          ³ tencao de Precos por Porcentagem, utilizando passagem  por º±±
±±º          ³ parametros.                                                º±±
±±º          ³                                                            º±±
±±º          ³ Parametros: 1 - Validacao Tabelas                          º±±
±±º          ³             2 - Validacao Porcentual                       º±±
±±º          ³             3 - Validacao Geral                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex1511(nVar)

Local nOpcAumenta, nOpcArred, n, nTemp
Local nParam   := nVar
Local lRet     := .T.
Local cTabelas := Str(nTabelas)
Local i ,j

Do Case
   Case 	nParam == 1 // Consistencia de Tabelas
		   cTabelas := AllTrim(Str(nTabelas))
			For i = 1 To Len(cTabelas)
   			If Substr(cTabelas,i,1) == "0"
       			MsgInfo(OemToAnsi(STR0054),OemToAnsi(STR0008)) // Tabelas informadas devem ser de 1 ate 9
       			lRet := .F.
    			Endif
			Next i
			If lRet
			   For i = 1 to Len(cTabelas)
			       For j = 1 to Len(cTabelas)
			           If Substr(cTabelas,j,1) == Substr(cTabelas,i,1) .and. (i <> j)
			              lRet := .F.
         			  Endif
			       Next j
			   Next i
   			If !lRet
      			MsgInfo(OemToAnsi(STR0053),OemToAnsi(STR0008)) // Tabela informada em duplicidade
			   Endif
			Endif

   Case 	nParam == 2 // Consistencia do percentual de aumento informado em tela
			If nAumento <= 0
				lRet := .F.
				MsgInfo(OemtoAnsi(STR0068),OemToAnsi(STR0008)) // A Porcentagem de Aumento/Diminuicao esta Incorreta.
			Endif
			
	Case	nParam == 3 // Consistencia Geral
			cTabelas := alltrim(cTabelas)

			If nTabelas <= 0
				MsgInfo(OemToAnsi(STR0034),OemToAnsi(STR0008)) // Nao foi selecionada nenhuma Tabela
			   lRet := .F.
			Else
				If nAumento <=0
			   	MsgInfo(OemToAnsi(STR0068),OemToAnsi(STR0008)) // A Porcentagem de Aumento/Diminuicao esta Incorreta. 
			   	lRet := .F.              
				Endif
			Endif
		
		If lRet == .T.
			Processa( {|| Kex1512()},OemToAnsi(STR0049),OemToAnsi(STR0050))
			MsgInfo(OemToAnsi(STR0036),OemToAnsi(STR0008)) // Rotina finalizada
			Close(dlgtel2)
		Endif
EndCase
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1512  º Autor ³ Kelly Christine    º Data ³  14/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao que Efetua a Alteracao de Precos  nas  Tabelas, por º±±
±±º          ³ Porcentagem.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex1512()

Local cCodProd, nNumTab, I
Local cTabelas 	:= ALLTRIM(Str(nTabelas))
Local nPerc			:= (nAumento/100) // Percentual de Aumento/Diminuicao
Local aPrecoAtu 	:= {}, 	aPrecoEfe 	:= {}
Local lAumentar   := .T.,	lArredondar	:= .T.,_cFilSB1

If Alltrim(cCombo1) == Alltrim(OemToAnsi(STR0002)) // Diminuir
	lAumentar := .F.
Endif
If Alltrim(cCombo2) == Alltrim(OemToAnsi(STR0004)) // Truncar 
	lArredondar := .F.
Endif

dbSelectArea("SB0")
dbSetOrder(1)
dbGoTop()
Set SoftSeek On
dbSeek(cLojIni)
Set SoftSeek Off

ProcRegua(RecCount()-Recno())

While !SB0->(Eof()) .and. SB0->B0_FILIAL <= cLojFim
	IncProc()
	
	//Filtra Produtos
	If SB0->B0_COD < cProdIni .OR. SB0->B0_COD > cProdFim // Codigo do Produto
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	
	//Posiciona no Cadastro de Produtos
	dbSelectArea("SB1")
	dbSetOrder(1)
	_cFilSB1 := xFilial("SB1")
	If Empty(_cFilSB1)
		DbSeek(xFilial("SB1")+SB0->B0_COD)
	Else
		DbSeek(SB0->B0_FILIAL+SB0->B0_COD)
	EndIf
	
	If	Alltrim(SB1->B1_GRUPO) < ALLTRIM(cGrpIni) .OR. Alltrim(SB1->B1_GRUPO) > ALLTRIM(cGrpFim) // Grupo de Produtos
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	If Alltrim(SB1->B1_PROC) < ALLTRIM(cFornIni) .OR. Alltrim(SB1->B1_PROC) > ALLTRIM(cFornFim) // Fornecedor Padrao
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	
	cCodProd := SB1->B1_COD // Codigo do Produto
	
	
	aPrecoAtu 	:= {}	// Reinicializa o Array
	aPrecoEfe 	:= {}
	
	AADD(aPrecoAtu,SB0->B0_PRV1) // Armazena os Precos de Vendas Atuais
	AADD(aPrecoAtu,SB0->B0_PRV2)
	AADD(aPrecoAtu,SB0->B0_PRV3)
	AADD(aPrecoAtu,SB0->B0_PRV4)
	AADD(aPrecoAtu,SB0->B0_PRV5)
	AADD(aPrecoAtu,SB0->B0_PRV6)
	AADD(aPrecoAtu,SB0->B0_PRV7)
	AADD(aPrecoAtu,SB0->B0_PRV8)
	AADD(aPrecoAtu,SB0->B0_PRV9)
	
	For nNumTab:= 1 To 9
		If	lAumentar
			If lArredondar
				AADD(aPrecoEfe,Round((aPrecoAtu[nNumTab]+(aPrecoAtu[nNumTab]*nPerc)),2))
			Else
				AADD(aPrecoEfe,NoRound((aPrecoAtu[nNumTab]+(aPrecoAtu[nNumTab]*nPerc)),2))
			Endif
		Else
			If lArredondar
				AADD(aPrecoEfe,Round((aPrecoAtu[nNumTab]-(aPrecoAtu[nNumTab]*nPerc)),2))
			Else
				AADD(aPrecoEfe,NoRound((aPrecoAtu[nNumTab]-(aPrecoAtu[nNumTab]*nPerc)),2))
			Endif
		Endif
	Next
	
	While !RecLock("SB0");END
	RecLock("SB0",.F.)
	
	For I:= 1 To Len(cTabelas)
		If Subst(cTabelas,I,1) == "1"
			SB0->B0_PRTMP1 := aPrecoEfe[1]
			SB0->B0_DATMP1 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "2"
			SB0->B0_PRTMP2 := aPrecoEfe[2]
			SB0->B0_DATMP2 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "3"
			SB0->B0_PRTMP3 := aPrecoEfe[3]
			SB0->B0_DATMP3 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "4"
			SB0->B0_PRTMP4 := aPrecoEfe[4]
			SB0->B0_DATMP4 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "5"
			SB0->B0_PRTMP5 := aPrecoEfe[5]
			SB0->B0_DATMP5 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "6"
			SB0->B0_PRTMP6 := aPrecoEfe[6]
			SB0->B0_DATMP6 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "7"
			SB0->B0_PRTMP7 := aPrecoEfe[7]
			SB0->B0_DATMP7 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "8"
			SB0->B0_PRTMP8 := aPrecoEfe[8]
			SB0->B0_DATMP8 := dDtEfet
		ElseIf Subst(cTabelas,I,1) == "9"
			SB0->B0_PRTMP9 := aPrecoEfe[9]
			SB0->B0_DATMP9 := dDtEfet
		Endif                        
	Next
	SB0->B0_ATUPRC := dDtEfet
	MsUnlock()
	
	
	dbSelectArea("SB0")
	dbSkip()
End


Return
/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex152   º Autor ³ Kelly Christine    º Data ³  13/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Tela / Funcao exibida ao escolher o Botao "Valor"          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex152()

Local cTab1 := "", cTab2 := "", nValor := 0
LOCAL nMoedaPict  := 1

aHeader := {}
aCols   := {}

AADD(aHeader,{OemToAnsi(STR0069),"cTabela","@!"             ,08,0,".F.","","C",}) // Tabela
AADD(aHeader,{OemToAnsi(STR0070),"nValor",PesqPict("SB1","B1_PRV1",13,nMoedaPict),14,2,"","","N",}) // Valor a Acrescentar  //"@E 99,999,999.99"
AADD(aHeader,{" ","cTab1","@!",2,0,"","","C",}) 
AADD(aHeader,{" ","cTab2","@!",1,0,"","","C",}) 

AADD(aCols,{OemToAnsi(STR0017),nValor,cTab1,cTab2})	// Tabela 1
AADD(aCols,{OemToAnsi(STR0018),nValor,cTab1,cTab2})	// Tabela 2
AADD(aCols,{OemToAnsi(STR0019),nValor,cTab1,cTab2})	// Tabela 3
AADD(aCols,{OemToAnsi(STR0020),nValor,cTab1,cTab2})	// Tabela 4
AADD(aCols,{OemToAnsi(STR0021),nValor,cTab1,cTab2})	// Tabela 5
AADD(aCols,{OemToAnsi(STR0022),nValor,cTab1,cTab2})	// Tabela 6
AADD(aCols,{OemToAnsi(STR0023),nValor,cTab1,cTab2})	// Tabela 7
AADD(aCols,{OemToAnsi(STR0024),nValor,cTab1,cTab2})	// Tabela 8
AADD(aCols,{OemToAnsi(STR0025),nValor,cTab1,cTab2})	// Tabela 9
 
@ 92,105 To 405,393 Dialog dlgtel3 Title OemToAnsi(STR0060) // "Manutencao de precos - Valor"
@ 08,7   To 124,133

@ 15,10 To 115,130 Multiline MODIFY VALID .T. Object oMultiline

@ 135,070 BmpButton Type 1 Action Kex1521(1)
@ 135,106 BmpButton Type 2 Action close(dlgtel3)

oMultiLine:nMax:=9 // Numero maximo de Linhas Permitidas
Activate Dialog dlgtel3 Centered

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1521  º Autor ³ Kelly Christine    º Data ³  18/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para validar os Parametros (Campos) da Tela de Manu-º±±
±±º          ³ tencao de Precos por Valor, utilizando passagem por  para- º±±
±±º          ³ tros.                                                      º±±
±±º          ³                                                            º±±
±±º          ³ Parametros: 1 - Validacao Geral                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex1521(nVar)

Local nParam   := nVar
Local lRet     := .T.

Do Case
   Case 	nParam == 1 // Validacao Geral 
		If aCols[1,2] == 0 .and. aCols[2,2] == 0 .and. aCols[3,2] == 0 .and.;
			aCols[4,2] == 0 .and. aCols[5,2] == 0 .and. aCols[6,2] == 0 .and.;
			aCols[7,2] == 0 .and. aCols[8,2] == 0 .and. aCols[9,2] == 0

         MsgInfo(OemToAnsi(STR0034),OemToAnsi(STR0008)) // Nao foi selecionada nenhuma tabela
         lRet := .F.
		Endif
EndCase    

If lRet == .T.
	Processa( {|| Kex1522()},OemToAnsi(STR0049),OemToAnsi(STR0050))
	MsgInfo(OemToAnsi(STR0036),OemToAnsi(STR0008)) // Rotina finalizada
	Close(dlgtel3)
Endif

Return(lRet)                                        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1522  º Autor ³ Kelly Christine    º Data ³  18/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao que Efetua a Alteracao de Precos  nas  Tabelas, por º±±
±±º          ³ Valor.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex1522()

Local cCodProd,_cFilSB1                               

dbSelectArea("SB0")
dbSetOrder(1)
dbGoTop()

Set Softseek On
dbSeeK(cLojIni)
Set Softseek Off
ProcRegua(RecCount()-Recno())

While !SB0->(Eof()) .and. SB0->B0_FILIAL <= cLojFim
	IncProc()
	
	//Filtra Produtos
	If SB0->B0_COD < cProdIni .OR. SB0->B0_COD > cProdFim // Codigo do Produto
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	
	//Posiciona no Cadastro de Produtos
	dbSelectArea("SB1")
	dbSetOrder(1)
	_cFilSB1 := xFilial("SB1")
	If Empty(_cFilSB1)
		DbSeek(xFilial("SB1")+SB0->B0_COD)
	Else
		DbSeek(SB0->B0_FILIAL+SB0->B0_COD)
	EndIf
	If	Alltrim(SB1->B1_GRUPO) < ALLTRIM(cGrpIni) .OR. Alltrim(SB1->B1_GRUPO) > ALLTRIM(cGrpFim) // Grupo de Produtos
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	If Alltrim(SB1->B1_PROC) < ALLTRIM(cFornIni) .OR. Alltrim(SB1->B1_PROC) > ALLTRIM(cFornFim) // Fornecedor Padrao
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	
	cCodProd := SB1->B1_COD // Codigo do Produto

	While !RecLock("SB0");END
	RecLock("SB0",.F.)
	
	If Acols[1,2] <> 0
		SB0->B0_PRTMP1 := SB0->B0_PRV1 + Acols[1,2]
		SB0->B0_DATMP1 := dDtEfet
	Endif
	If Acols[2,2] <> 0
		SB0->B0_PRTMP2 := SB0->B0_PRV2 + Acols[2,2]
		SB0->B0_DATMP2 := dDtEfet
	Endif
	If Acols[3,2] <> 0
		SB0->B0_PRTMP3 := SB0->B0_PRV3 + Acols[3,2]
		SB0->B0_DATMP3 := dDtEfet
	Endif
	If Acols[4,2] <> 0
		SB0->B0_PRTMP4 := SB0->B0_PRV4 + Acols[4,2]
		SB0->B0_DATMP4 := dDtEfet
	Endif
	If Acols[5,2] <> 0
		SB0->B0_PRTMP5 := SB0->B0_PRV5 + Acols[5,2]
		SB0->B0_DATMP5 := dDtEfet
	Endif
	If Acols[6,2] <> 0
		SB0->B0_PRTMP6 := SB0->B0_PRV6 + Acols[6,2]
		SB0->B0_DATMP6 := dDtEfet
	Endif
	If Acols[7,2] <> 0
		SB0->B0_PRTMP7 := SB0->B0_PRV7 + Acols[7,2]
		SB0->B0_DATMP7 := dDtEfet
	Endif
	If Acols[8,2] <> 0
		SB0->B0_PRTMP8 := SB0->B0_PRV8 + Acols[8,2]
		SB0->B0_DATMP8 := dDtEfet
	Endif
	If Acols[9,2] <> 0
		SB0->B0_PRTMP9 := SB0->B0_PRV9 + Acols[9,2]
		SB0->B0_DATMP9 := dDtEfet
	Endif
	SB0->B0_ATUPRC := dDtEfet
	MsUnlock()
	
	
	dbSelectArea("SB0")
	dbSkip()
End


Return
/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex153   º Autor ³ Kelly Christine    º Data ³  13/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Tela / Funcao exibida ao escolher o Botao "MarKup"         º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex153()

@ 92,105 To 345,420 Dialog dlgtel4 Title OemToAnsi(STR0061) // "Manutencao de precos - Markup"
@ 08,7   To 94,149

@ 15,10  Say OemToAnsi(STR0014)  // Markup (%)
@ 15,85  Get nMarkup   Picture "@E 9999.99"  Valid kex1531(1)

@ 35,10  Say OemToAnsi(STR0065)   	// Altera Markup no Cadastro?
@ 35,85  ComboBox cCombo3 Items aCombo3  Size 36,21

@ 105,079 BmpButton Type 1 Action Kex1531(2) 
@ 105,123 BmpButton Type 2 Action close(dlgtel4)

Activate Dialog dlgtel4 Centered

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1531  º Autor ³ Kelly Christine    º Data ³  18/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para validar os Parametros (Campos) da Tela de Manu-º±±
±±º          ³ tencao de Precos por Markup, utilizando passagem por para- º±±
±±º          ³ metros.                                                    º±±
±±º          ³                                                            º±±
±±º          ³ Parametros: 1 - Validacao Markup                           º±±
±±º          ³             2 - Validacao Geral                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex1531(nVar)

Local nParam   := nVar
Local lRet     := .T.

Do Case
   Case 	nParam == 1 // Consistencia do percentual de Markup 
			If nMarkup == 0
				lRet := .F.
				MsgInfo(OemtoAnsi(STR0035),OemToAnsi(STR0008)) // Informe a Porcentagem de Markup
			Endif

   Case 	nParam == 2 // Consistencia Geral da Tela
			If nMarkup == 0
				lRet := .F.
				MsgInfo(OemtoAnsi(STR0035),OemToAnsi(STR0008)) // Informe a Porcentagem de Markup
			Endif
		
  			If lRet == .T.
				Processa( {|| Kex1532()},OemToAnsi(STR0049),OemToAnsi(STR0050))
				MsgInfo(OemToAnsi(STR0036),OemToAnsi(STR0008)) // Rotina finalizada
				Close(dlgtel4)
			Endif
EndCase
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | Kex1532  º Autor ³ Kelly Christine    º Data ³  18/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao que Efetua a Alteracao de Precos na Tabela 01,  e,  º±±
±±º          ³ se Optado, tambem no Cadastro de Produtos. Markup.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Kex1532()

Local lAltSB1  := .F.
Local cCodProd, cLocPad
Local nCusto   := 0                     
Local nPerc    := Round(((nMarkup / 100) + 1),2)

If Alltrim(cCombo3) == Alltrim(OemToAnsi(STR0063)) // Sim     
	lAltSB1 := .T.
Endif

dbSelectArea("SB0")
dbSetOrder(1)
dbGoTop()

Set Softseek On
dbSeeK(cLojIni)
Set Softseek Off
ProcRegua(RecCount()-Recno())

While !SB0->(Eof()) .and. SB0->B0_FILIAL <= cLojFim
	IncProc()
	
	//Filtra Produtos
	If SB0->B0_COD < cProdIni .OR. SB0->B0_COD > cProdFim // Codigo do Produto
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	
	//Posiciona no Cadastro de Produtos
	dbSelectArea("SB1")
	dbSetOrder(1)
	_cFilSB1 := xFilial("SB1")
	If Empty(_cFilSB1)
		DbSeek(xFilial("SB1")+SB0->B0_COD)
	Else
		DbSeek(SB0->B0_FILIAL+SB0->B0_COD)
	EndIf
	If	Alltrim(SB1->B1_GRUPO) < ALLTRIM(cGrpIni) .OR. Alltrim(SB1->B1_GRUPO) > ALLTRIM(cGrpFim) // Grupo de Produtos
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	If Alltrim(SB1->B1_PROC) < ALLTRIM(cFornIni) .OR. Alltrim(SB1->B1_PROC) > ALLTRIM(cFornFim) // Fornecedor Padrao
		dbSelectArea("SB0")	
		dbSkip()
		Loop
	Endif
	
	cCodProd := SB1->B1_COD // Codigo do Produto
	cLocPad  := SB1->B1_LOCPAD // Local Padrao
	nCusto 	:= 0
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	If dbSeek(xFilial("SB2")+cCodProd+cLocPad)
		nCusto := SB2->B2_CM1 	// Preco de Custo Unitario do Produto
	Endif
	
	// Atualiza na Tabela 01 o Novo Preco de Venda do Produto (Preco Custo + Markup)
	If nCusto > 0
	
		While !RecLock("SB0");END
		RecLock("SB0",.F.)
		SB0->B0_PRTMP1 := Round((nCusto * nPerc),2)
		SB0->B0_DATMP1 := dDtEfet
		MsUnlock()
	
	
		If lAltSB1 .And. !SB1->(Eof())      // Atualiza Markup no Cadastro de Produtos
			While !RecLock("SB1");END
			RecLock("SB1",.F.)
			SB1->B1_MARKUP   	:= nMarkup
			MsUnlock()
		Endif
		
	EndIf
	
	dbSelectArea("SB0")
	dbSkip()
End


Return
