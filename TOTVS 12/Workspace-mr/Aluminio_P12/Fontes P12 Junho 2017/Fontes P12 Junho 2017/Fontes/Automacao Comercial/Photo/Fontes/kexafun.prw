#INCLUDE	"RwMake.ch"
#INCLUDE   "DIRECTRY.ch"
#INCLUDE	"KexaFun.ch"
#INCLUDE 	"VKEY.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KexaFun  บ Autor ณ Kelly Christine    บ Data ณ  07/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Programa que contera somente User Functions utilizadas no  บฑฑ
ฑฑบ          ณ Sistema KRMS.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerTab   บ Autor ณ Kelly Christine    บ Data ณ  07/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o Codigo da Tabela ou o Preco da Tabela, de Acordo บฑฑ
ฑฑบ          ณ com a chamada da Funcao VerTab. Os parametros sao:         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ 0 - Retornara o Preco da Tabela Padrao, baseando-se somen- บฑฑ
ฑฑบ          ณ te no Parametro MV_TABPAD;                                 บฑฑ
ฑฑบ          ณ 1 - Retornara o Numero da Tabela de Preco baseando-se  nos บฑฑ
ฑฑบ          ณ parametros MV_TABPAD e MV_CONFCLI;                         บฑฑ
ฑฑบ          ณ 2 - Retornara o Preco do Produto, baseando-se nos  parame- บฑฑ
ฑฑบ          ณ tros MV_TABPAD e MV_CONFCLI.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VerTab(cParam)

//ATENCAO
//Para utilizar esta Funcao com os Paramentros 1 e 2, obrigatoriamento o SA1 deve estar posicionado!
Local	cRet		:=		cParam	
Local	cConfCli	:= 	GetMv("MV_CONFCLI")	
							// Indica se e' para utilizar a configuracao do cliente padrao na Venda.
							// S = Utiliza / N = Nao Utiliza
Local	cTabPad  := 	Iif(GetMv("MV_TABPAD")$"1|2|3|4|5|6|7|8|9",GetMv("MV_TABPAD"),"1")
							//	Tabela de Preco Padrao para digitacao das Vendas

Local	cTabPrc 	:=	cTabPad	// Tabela de Precos que sera utilizada
Local nVlrTab	:=	0			// Preco da Tabela a ser utilizada

If	cRet	<>	0
	If (cConfCli == "S")	//	Utiliza a Configuracao do Cliente na Venda
		cTabPrc:= 	If(!Empty(SA1->A1_TABELA),SA1->A1_TABELA,cTabPad)
	Else
		cTabPrc:=	cTabPad
	EndIf
Endif

nVlrTab	:=	&("SB0->B0_PRV" + cTabPrc)

If	cRet	==	1	// Retorna Numero Tabela
	Return(cTabPrc)
Else		     // Retorna Preco 
	Return(nVlrTab)                
Endif
	
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValPerda บ Autor ณ Kelly Christine    บ Data ณ  10/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao e executada no Cadastro de Perdas, para validarบฑฑ
ฑฑบ          ณ a Tela antes de Efetuar uma Inclusao ou uma Alteracao.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ValPerda()

Local	lRet	:=	.T.
Local	cArea	:=	Alias()
Local	cIndx	:=	IndexOrd()
Local	nRecno:=	Recno()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณA Rotina de Cadastro de Perdas serve somente para cadastrar Perdas de Servicos, portanto,    ณ
//ณobrigatoriamente deve conter Copia OU Revelacao.                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("PB5")
dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
If MsSeek(xFilial("PB5")+M->PA8_PRODUT) 		// Se localizer, e' Kit.
  	While !Eof() .AND. PB5->PB5_CODKIT == M->PA8_PRODUT .AND. xFilial("PB5") == PB5->PB5_FILIAL
      dbSelectArea("SB1")
      dbSetOrder(1)
      MsSeek(xFilial("SB1")+PB5->PB5_CODPRO)
      If	SB1->B1_PROD <> "C" .AND.		SB1->B1_PROD <> "R"
         lRet := .F.
  	      MsgInfo(OemToAnsi(STR0007))
   		// "Este Kit contem algum Componente que nao e Servico (Copia ou Revelacao). Verifique!"
         Exit
	   Endif
  	   dbSelectArea("PB5")
		dbSkip()
  	End
Else
   dbSelectArea("SB1")
   dbSetOrder(1)
   MsSeek(xFilial("SB1")+M->PA8_PRODUT)
      If	SB1->B1_PROD <> "C" .AND.		SB1->B1_PROD <> "R"
         lRet := .F.
  	      MsgInfo(OemToAnsi(STR0008))
 	      //	"Este Item nao e um Servico (Copia ou Revelacao). Verifique!"	
	   Endif  
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO campo "Envelope" e' meramente informativo e nao e de preenchimento obrigatorio.  Entretanto,ณ
//ณse for Informado o Envelope, esta informacao e' validada. Sera verificado se o Envelope per-  ณ
//ณtence ao cliente e loja informados, e se o produto tambem pertence ao envelope informado.     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If	lRet .AND. !Empty(M->PA8_ENVELO)
	dbSelectArea("PA2")
	dbSetOrder(4)	// FILIAL+ENVELO+CLIENT+LOJA+PRODUT
	If	!MsSeek(xFilial("PA2")+M->PA8_ENVELO+M->PA8_CODCLI+M->PA8_LOJA+M->PA8_PRODUT)
		MsgInfo(OemToAnsi(STR0001))		
		//	"Nao foi Encontrado o Produto acima neste Envelope. Verifique!"
		lRet := .F.
	Endif
Endif

If	lRet .AND. !Empty(M->PA8_ENVELO)
	dbSelectArea("PA1")
	dbSetOrder(1) // FILIAL+ENVELO+CODCLI+LOJA
	If	!MsSeek(xFilial("PA1")+M->PA8_ENVELO+M->PA8_CODCLI+M->PA8_LOJA)
		MsgInfo(OemToAnsi(STR0002))		
		// "O Envelope selecionado Nao pertence a este Cliente. Verifique!"
		lRet := .F.
	Endif
Endif
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o Envelope existeณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If	lRet .AND. !Empty(M->PA8_ENVELO)
	dbSelectArea("PA1")
	dbSetOrder(1) // FILIAL+ENVELO+CODCLI+LOJA
	If	!MsSeek(xFilial("PA1")+M->PA8_ENVELO)
		MsgInfo(OemToAnsi(STR0003))
		//	"Este Envelope nao foi Encontrado. Verifique!"
		lRet := .F.
	Endif
Endif
	
If	lRet .AND. 	SB1->B1_PROD $ "C|R" .AND. Empty(M->PA8_NUMMAQ)		// O SB1 ja esta posicionado
	MsgInfo(OemToAnsi(STR0004))
	// "Informe o Numero da Maquina Minilab para Atualizar os Contadores"
	lRet := .F.
ElseIf lRet .AND. Empty(M->PA8_NUMMAQ)
	DbSelectArea("PB5")
	dbSetOrder(1) 		// FILIAL+CODKIT+CODPRO
	If MsSeek(xFilial("PB5")+M->PA8_PRODUT) 		// Se localizer, e' Kit.
	  	While !Eof() .AND. PB5->PB5_CODKIT == M->PA8_PRODUT .AND. xFilial("PB5") == PB5->PB5_FILIAL
  	      dbSelectArea("SB1")
  	      dbSetOrder(1)
  	      MsSeek(xFilial("SB1")+PB5->PB5_CODPRO)
  	      If	SB1->B1_PROD $ "C|R"
  	         lRet := .F.
  	         MsgInfo(OemToAnsi(STR0005))
  	         //	"Algum componente deste Kit possui Copia ou Revelacao. Sendo assim, informe o Codigo da Maquina MiniLab!"
  	         Exit
  	      Endif
  	      dbSelectArea("PB5")
			dbSkip()
	  	End
	Endif
ElseIf lRet .AND. !Empty(M->PA8_NUMMAQ)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica a existencia do Contador Minilab para a Data Selecionadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("PB8")
	dbSetOrder(1)
	If	!MsSeek(xFilial("PB8")+DTOS(M->PA8_DATA)+M->PA8_NUMMAQ)
		MsgInfo(OemToAnsi(STR0006))
		//	"Nao foi Encontrado nenhum movimento para esta Maquina MiniLab nesta Data. Verifique!"
		lRet := .F.
	Endif
Endif

// Verifica se eh obrigatorio preencher a informacao do rolo
IF lRet .AND. Len(TamSX3("PA2_ROLO")) # 0 .AND. GetNewPar("MV_KUSAROL",.F.)
   IF !ORL(M->PA8_ROLO)                          
      lRet := .F.
   ENDIF
ENDIF

dbSelectArea(cArea)
dbSetOrder(cIndx)
dbGoTo(nRecno)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BEstru   บ Autor ณ Marcos Farineli    บ Data ณ  24/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua Baixa de produtos com estrutura ou Sem Estrutura.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak.                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบAlteracao ณ Kelly Christine Lopes - 26/12/00                           บฑฑ
ฑฑบ          ณ Reformulacao desta Rotina, incluindo novos conceitos Kodak.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function BEstru(cProduto,nQuant,lPerda)    

Local lOk 		:= 	.F.   
Local aArea 	:= 	GetArea()
Local lBaixa	:=		.T.
Local	cFatKits	:=		GetMv("MV_FATKITS")
Local cLocal, i, j, aStru, K

Private nEstru := 0

DbselectArea("SB1")
DbSetOrder(1)
If MsSeek(xFilial("SB1")+cProduto)                  
   cLocal := SB1->B1_LOCPAD
   IF B1_PROD $ "S/R/C/I" // Servicos / Revelacoes / Copias / Insumos
      lOK := .T.
   Endif
Endif        

DbSelectArea("SG1")
DbSetOrder(1)
If MsSeek(xFilial("SG1")+cProduto) .AND. lOk
	nEstru	:=	0
	aStru := Estrut(cProduto)
	For i := 1 to Len(aStru)
		For j := 1 to Len(aStru)
			If aStru[i,3] == aStru[j,2]
				lBaixa := .F.
			EndIf				
		Next j

		//Busca local do item
		DbselectArea("SB1")
		DbSetOrder(1)
		If MsSeek(xFilial("SB1")+aStru[i,3])                  
		   cLocal := SB1->B1_LOCPAD
		Endif        		

		// Busca saldo do componente
		DbSelectArea("SB2")
		DbSetOrder(1)
		If  MsSeek(xFilial("SB2")+aStru[i,3]+cLocal) 	//incluida chave do Local do insumo
			If lBaixa
				RecLock("SB2",.f.)
				SB2->B2_QATU 	:= SB2->B2_QATU + (nQuant*aStru[i,4])   
				SB2->B2_VATU1 	:= (SB2->B2_CM1 * (nQuant*aStru[i,4]))+ SB2->B2_VATU1
				MsUnlock()
			EndIf
		Else
			CriaSB2(aStru[i,3],cLocal)
			If lBaixa
				RecLock("SB2",.f.)
				SB2->B2_QATU := SB2->B2_QATU + (nQuant*aStru[i,4]) 
				SB2->B2_VATU1 := (SB2->B2_CM1 * (nQuant*aStru[i,4]))+ SB2->B2_VATU1 
				MsUnlock()
			EndIf
		EndIf 
		SD3Estoq(aStru[i,3],nQuant*aStru[i,4],lPerda) 	// Gera SD3 para recomposicao de entradas/saidas
		
		lBaixa := .T.
	Next i
EndIf

RestArea(aArea)

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BxKit    บ Autor ณ Ronaldo Ricardo    บ Data ณ  17/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Efetua baixa de Kits que nao tenham sido baixados na		  บฑฑ
ฑฑบ          ณ precificacao ou que contenham produtos.			   		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak.                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function BxKit(cProduto,nQuant)    

Local aArea 	:= 	GetArea()
Local cLocal
Private nEstru := 0

DbselectArea("SB1")
DbSetOrder(1)
If MsSeek(xFilial("SB1")+cProduto)                  
   cLocal := SB1->B1_LOCPAD
Endif        

// Busca saldo do componente
DbSelectArea("SB2")
DbSetOrder(1)
If MsSeek(xFilial("SB2")+cProduto) 
	RecLock("SB2",.f.)
	SB2->B2_QATU 	:= SB2->B2_QATU + nQuant
	SB2->B2_VATU1 	:= (SB2->B2_CM1 * nQuant)+ SB2->B2_VATU1
	MsUnlock()
Else
	CriaSB2(cProduto,cLocal)
	RecLock("SB2",.f.)
	SB2->B2_QATU  := SB2->B2_QATU + nQuant
	SB2->B2_VATU1 := (SB2->B2_CM1 * nQuant)+ SB2->B2_VATU1 
	MsUnlock()
EndIf 

RestArea(aArea)

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SD3Estoq บ Autor ณ Marcos Farineli    บ Data ณ  24/10/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera baixa do SD3 para recomposicao de entradas / saidas,  บฑฑ
ฑฑบ          ณ quando for feita a movimentacao extra-rotina de materiais  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Fabio Fongaro - 25/10/2002                                 บฑฑ
ฑฑบ          ณ - Foram criados os campos D3_ENVELO,D3_CLIENTE e D3_LOJA   บฑฑ
ฑฑบ          ณ para poder identificar os movimentos de estoque gerados    บฑฑ
ฑฑบ          ณ pela precificacao de acordo com a producao do envelope.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณRodrigo Gomes - 11/02/2004                                  บฑฑ
ฑฑบ          ณ - Foi criado o campo D3_PA8PERD, indicando se foi perda.   บฑฑ
ฑฑบ          ณ - Para fazer a verificacao foi criado o parametro lPerda   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SD3Estoq(cProd,nQuant,lPerda,lEnvelope)

Local aAreaD3 := GetArea()
Local cD3Doc  := Alltrim(GetNewPar("MV_MOVAUT","MOVAUT"))

IIf(lPerda == Nil,lPerda := .F.,)
IIF(lEnvelope == Nil,lEnvelope := .T.,)

DbSelectArea("SB1")
DbSetOrder(1)
MsSeek(xFilial("SB1")+cProd)

DbSelectArea("SD3")
RecLock("SD3",.T.)

If nQuant < 0  //Grava Saida
	SD3->D3_FILIAL  := xFilial("SD3")
	SD3->D3_TM      := "999"
	SD3->D3_COD     := SB1->B1_COD
	SD3->D3_UM      := SB1->B1_UM
	SD3->D3_QUANT   := Abs(nQuant)
	SD3->D3_CF      := "RE4"
	SD3->D3_LOCAL   := SB1->B1_LOCPAD
	SD3->D3_EMISSAO := dDataBase
	SD3->D3_NUMSEQ  := ProxNum()
	SD3->D3_CHAVE   := "E0"
	SD3->D3_USUARIO := "AUTOMATICA"
	SD3->D3_CUSTO1  := SB2->B2_CM1 * SD3->D3_QUANT
	SD3->D3_DOC     := cD3Doc		//"MOVAUT"
Else   //Grava Entrada
	SD3->D3_FILIAL  := xFilial("SD3")
	SD3->D3_TM      := "499"
	SD3->D3_COD     := SB1->B1_COD
	SD3->D3_UM      := SB1->B1_UM
	SD3->D3_QUANT   := nQuant
	SD3->D3_CF      := "DE4"
	SD3->D3_LOCAL   := SB1->B1_LOCPAD
	SD3->D3_EMISSAO := dDataBase
	SD3->D3_NUMSEQ  := ProxNum()
	SD3->D3_CHAVE   := "E9"
	SD3->D3_USUARIO := "AUTOMATICA"
	SD3->D3_CUSTO1  := SB2->B2_CM1 * SD3->D3_QUANT
	SD3->D3_DOC     := cD3Doc		//"MOVAUT"
EndIf

// Modificacao feita se os campos existirem
IF lEnvelope .AND. Len(TamSX3("D3_ENVELO")) # 0
   SD3->D3_ENVELO  := PA1->PA1_ENVELO
ENDIF
IF lEnvelope .AND. Len(TamSX3("D3_CLIENTE")) # 0   
   SD3->D3_CLIENTE := PA1->PA1_CODCLI
ENDIF
IF lEnvelope .AND. Len(TamSX3("D3_LOJA")) # 0
   SD3->D3_LOJA    := PA1->PA1_LOJA
ENDIF

If lPerda .AND. Len(TamSX3("D3_PA8PERD")) # 0
	SD3->D3_PA8PERD := "1"
EndIf

MsUnLock()

RestArea(aAreaD3)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KxRetFil บ Autor ณ Kelly Christine    บ Data ณ  22/01/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Esta funcao verifica se o Alias esta "Exclusivo" ou "Com-  บฑฑ
ฑฑบ          ณ partilhado, retornando a chave para ser utilizada na Pes-  บฑฑ
ฑฑบ          ณ quisa.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK - Relatorios                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KxRetFil(cParam1,cParam2)

Local	cAliasPesq	:=	cParam1	//	Passar o Alias a ser Verificado qual e' o seu Modo 
                              // (Compartilhado ou Exclusivo)
Local	cCampoPesq	:=	cParam2	//	Passar o Campo a ser utilizado na Chave de Pesquisa, caso o
                              // Alias seje Exclusivo
Local	lRet							// Variavel de Retorno                              

If	Empty(xFilial(cAliasPesq))	//	Este Alias esta Compartilhado
	lRet	:= 	'xFilial("'+cAliasPesq+'")'
Else										//	Este Alias esta Exclusivo
	lRet	:=		cCampoPesq
Endif

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaoGetบ Autor ณ ALMEIDA            บ Data ณ  16/11/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Estabilizar a tela de Browse pois foi efetuado add's    	  บฑฑ
ฑฑบ          ณ Esta funcao esta sendo utilizado pelo kexa020,kexg040 e 	  บฑฑ
ฑฑบ          ณ kexg050.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AjustaoGet()

N := Len(aCols)
If nNinicial#N             // Foi feito um add no oGet
   oGet:ForceRefresh()
Endif
oGet:oBrowse:Refresh()

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ Define a Sequencia de Gravacao de Baixa  ณ Data ณ 01/08/00 ณฑฑ
ฑฑณ      	 ณ no arquivo E5 para utilizar a mesma E1   ณ      ณ          ณฑฑ
ฑฑณ      	 ณ deve estar posicionado.                  ณ      ณ          ณฑฑ
ฑฑณ      	 ณ cTipoDoc - Indica o tipo de Documento    ณ      ณ          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SeqE5(cTipoDoc)

Local nSequencia:=0
Local aArea := GetArea()

SE5->(dbSetOrder(2))
SE5->(MsSeek(cFilial + cTipoDoc + SE1->E1_PREFIXO + SE1->E1_NUM + ;
SE1->E1_PARCELA + SE1->E1_TIPO) )
While !SE5->(Eof())								.AND. ;
		SE5->E5_FILIAL  == cFilial			.AND. ;
		SE5->E5_TIPODOC == cTipoDoc            .AND. ;
		SE5->E5_PREFIXO == SE1->E1_PREFIXO .AND. ;
		SE5->E5_NUMERO  == SE1->E1_NUM		.AND. ;
		SE5->E5_PARCELA == SE1->E1_PARCELA .AND. ;
		SE5->E5_TIPO	  == SE1->E1_TIPO
     
   	nSequencia := MAX(VAL(SE5->E5_SEQ),nSequencia)
   
      SE5->(dbSkip())
End
nSequencia ++

RestArea(aArea)

Return(strzero(nSequencia,2))
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KGeraNcc บAutor  ณKelly Christine     บ Data ณ  01/02/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera NCC (Nota de Credito ao Consumidor) para o Cliente    บฑฑ
ฑฑบ          ณ que efetuou um Pagamento Antecipado na Solicitacao de um   บฑฑ
ฑฑบ          ณ Servico (Copia ou Revelacao).                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak - Venda Rapida                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KGeraNcc(cParam1, cParam2, cParam3, cParam4, cParam5, cParam6, cParam7 ,cParam8)
         
Local  nRecno     := 0 
Local cParcela    := ""                  
Local	cTipoNcc		:=	cParam1	//	Tipo da Ncc. Informe 1 para NCC Aberta e 2 para NCC Baixada.
Local	cNatureza   :=	cParam2	//	Informe a Natureza
Local	cHistorico	:=	cParam3	//	Informe o Historico
Local	cOrigem		:=	cParam4	//	Informe o Programa Origem
Local	cEnvelo		:=	cParam5	//	Informe o Envelope (se houver)
Local nValor		:=	cParam6	//	Valor do Sinal
Local nDecs       := 0
Local	cProxNum		:=	IIF(cParam7==NIL,"",cParam7)     // Possibilita estar usando o numero do orcamento ativo.
Local cSerieNF    :=	IIF(cParam8==NIL,"",cParam8)
Local	nI				:=	0
Local	lGeraSE5	:=	.F.	//	Se o Troco for em Dinheiro, a Nota de Credito fica Baixada e,
								// consequentemente, e gerado um lancamento no SE5.
								// Se o Troco for em Vale Compra, a Nota de Credito fica em Aberto
								// e o SE5 sera' gerado no momento da Baixa Manual da NCC.
//	Gera NCC - Nota Credito ao Consumidor
// cTipoNcc = 1	-> O Consumidor optou por um Vale Compra, a Nota de Credito fica em Aberto.
// cTipoNcc = 2	-> O Consumidor optou por Troco em Dinheiro, a Nota de Credito ja fica Baixada.

If cProxNum == "" 
   nDecs    := MsDecimais(1)	 // Moeda 1
   cProxNum :=	 GetSx8Num("SE1","E1_NUM")	
   ConfirmSx8()
   cParcela:="A"
Else   
   nRecno:=SE1->(RECNO())
	cParcela := GetMV("MV_1DUP")
	While SE1->(MsSeek(xFilial("SE1")+cParam8+cParam7+cParcela))
			cParcela := CHR(ASC(cParcela)+1)
	End
   SE1->(dbgoto(nRecno))
Endif

Reclock("SE1",.T.)
SE1->E1_FILIAL  	:=	xFilial("SE1")
SE1->E1_NUM	    	:=	cProxNum
SE1->E1_PARCELA 	:=	cParcela
SE1->E1_NATUREZ 	:=	cNatureza
SE1->E1_PORTADO 	:=	xNumCaixa()
SE1->E1_AGEDEP  	:=	"."
SE1->E1_CONTA   	:=	"."
SE1->E1_TIPO	 	:=	"NCC"
SE1->E1_EMISSAO 	:=	dDataBase
SE1->E1_VENCREA 	:=	dDataBase
SE1->E1_NUMNOTA  := cProxNum
SE1->E1_SERIE    := cSerieNF
SE1->E1_PREFIXO  :=	cSerieNF

If cPaisLoc == "BRA"
   SE1->E1_VALOR   := nValor
   SE1->E1_VLRREAL := nValor
   SE1->E1_VLCRUZ  := xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
Else		//Chile e Mexico
	SE1->E1_VALOR   := Round(nValor,nDecs) 
   SE1->E1_VLRREAL := Round(nValor,nDecs) 
   SE1->E1_VLCRUZ  := Round(xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO),nDecs)
Endif

If	cTipoNcc	==	"1"			//	Gera Nota de Credito
	If cPaisLoc == "BRA"
   	SE1->E1_SALDO  :=	nValor
   Else		//Chile e Mexico
		SE1->E1_SALDO  :=   Round(nValor,nDecs)
	EndIf
ElseIf cTipoNcc == "2"		//	Troco em Dinheiro
	SE1->E1_SALDO   	:=	0     
	SE1->E1_BAIXA		:=	dDataBase               
	lGeraSE5				:=	.T.
Endif

SE1->E1_HIST	   :=	cHistorico
SE1->E1_VENCTO  	:=	dDataBase
SE1->E1_VENCORI 	:=	ddataBase
SE1->E1_EMIS1   	:=	dDataBase
SE1->E1_CLIENTE 	:=	SA1->A1_COD
SE1->E1_LOJA	  	:=	SA1->A1_LOJA
SE1->E1_NOMCLI  	:=	SA1->A1_NREDUZ
SE1->E1_STATUS  	:= Iif(SE1->E1_SALDO>0.01,"A","B")
SE1->E1_SITUACA 	:= "0"
SE1->E1_ORIGEM  	:= cOrigem
SE1->E1_VEND1		:=	SA3->A3_COD	
SE1->E1_ENVELO		:=	cEnvelo
SE1->E1_MOEDA   	:= 1
MsUnlock()

//	Gera Movimentacao Bancaria para Troco em Dinheiro
If	lGeraSE5
	RecLock("SE5",.T.)                
	SE5->E5_FILIAL		:=	xFilial("SE5")
	SE5->E5_DATA		:=	dDataBase
	SE5->E5_TIPO		:=	"NCC"
	SE5->E5_MOEDA		:=	GetMv("MV_MOEDA1")    
   If cPaisLoc == "BRA"
   	SE5->E5_VALOR		:=	nValor
   Else		//Chile e Mexico
  	   SE5->E5_VALOR		:=	Round(nValor,nDecs)
   Endif 
	SE5->E5_NATUREZ	:=	OemToAnsi(STR0009)	//	"NOTA DE CREDITO"
	SE5->E5_BANCO		:=	xNumCaixa()
	SE5->E5_AGENCIA	:=	"."
	SE5->E5_CONTA		:=	"."
	SE5->E5_RECPAG		:=	"P"
	SE5->E5_BENEF		:=	SA1->A1_NREDUZ
	SE5->E5_HISTOR   	:=	OemToAnsi(STR0010)		//	"BAIXA DE ADIANTAMENTO"	
	SE5->E5_TIPODOC	:=	"BA"
	SE5->E5_LA			:=	"N"
	SE5->E5_NUMERO		:=	SE1->E1_NUM
	SE5->E5_PARCELA	:=	SE1->E1_PARCELA
	SE5->E5_CLIFOR		:=	SA1->A1_COD
	SE5->E5_LOJA		:=	SA1->A1_LOJA
	SE5->E5_DTDIGIT	:=	dDataBase
	SE5->E5_MOTBX		:=	"NOR" 
	SE5->E5_SEQ     := SeqE5("BA")
	SE5->E5_DTDISPO	:=	dDataBase
   SE5->E5_PREFIXO  := SE1->E1_PREFIXO
	MsUnlock()
Endif

Return(.T.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuSldCli บAutor  ณKelly Christine     บ Data ณ  15/02/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza do Saldo no Cadastro do Cliente.                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AtuSldCli(cParam1,cParam2,cParam3)

Local cCodCli	:=	cParam1	//	Codigo do Cliente
Local cLojCli	:=	cParam2	//	Loja do Cliente	
Local nValor	:=	cParam3	//	Valor a Atualizar - Informe Valores Negativos para Debitos
Local aAreaSA1 
Local cAlias	:=	Alias()
Local nIndex	:=	IndexOrd()
Local nRecno	:=	Recno()

dbSelectArea("SA1")
aAreaSA1 := GetArea()
dbSetOrder(1)
If MsSeek(xFilial("SA1")+cParam1+cParam2)	//	Filial + Cod. Cliente + Loja Cliente
	RecLock("SA1",.F.)                         	
	SA1->A1_SALDUP	:=	SA1->A1_SALDUP + nValor   	
	MsUnlock()
Endif

RestArea(aAreaSA1)

dbSelectArea(cAlias)
dbSetOrder(nIndex)
dbGoTo(nRecno)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuSldFor บAutor  ณKelly Christine     บ Data ณ  02/03/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza do Saldo no Cadastro do Fornecedor.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Kodak                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AtuSldFor(cParam1,cParam2,cParam3)

Local cCodFor	:=	cParam1	//	Codigo do Fornecedor
Local cLojFor	:=	cParam2	//	Loja do Fornecedor
Local nValor	:=	cParam3	//	Valor a Atualizar - Informe Valores Negativos para Debitos
Local aAreaSA2 
Local cAlias	:=	Alias()
Local nIndex	:=	IndexOrd()
Local nRecno	:=	Recno()

dbSelectArea("SA2")
aAreaSA2 := GetArea()
dbSetOrder(1)
If MsSeek(xFilial("SA2")+cCodFor+cLojFor)	//	Filial + Cod. Fornec. + Loja Fornec.
	RecLock("SA2",.F.)                         	
	SA2->A2_SALDUP	:=	SA2->A2_SALDUP + nValor   	
	MsUnlock()
Endif

RestArea(aAreaSA2)

dbSelectArea(cAlias)
dbSetOrder(nIndex)
dbGoTo(nRecno)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ kTabIVA  บ Autor ณ Ronaldo            บ Data ณ  11/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o Preco da Tabela do IVA, de Acordo                บฑฑ
ฑฑบ          ณ com a chamada da Funcao TabIVC. Os parametros sao:         บฑฑ
ฑฑบ          ณ cParam  -  	Indica se o cliente e faturamento em batch    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function kTabIVA(cParam)

Local nVlrIVA  :=	0			// Preco da Tabela a ser utilizada
Local cTes

cTes := SB1->B1_TS

//Se a operacao for faturamento em batch usa o TES com IVA
If cParam =="S"
	//Verifica se o TES esta com IVC caso afirmativo muda para TES com IVA (para Servicos)
	 cTes := IIf(cTes=="504","503",cTes)
	//Verifica se o TES esta com IVC caso afirmativo muda para TES com IVA (para Produtos)
	 cTes := IIf(cTes=="502","501",cTes)	
Endif

nVlrIVA	:=	&("SB0->B0_PRV" + Str(Val(Tabela("Z1",cTes)),1) )

Return(nVlrIVA)                
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ FechaVendณ Autor ณ Almeida               ณ Data ณ 10/04/00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Valida o Fechamento da Venda Tanto na Venda Rapida quanto  ณฑฑ
ฑฑณ          ณ na Venda Balcao utilizado para tratar o caso Multi-Moedas  ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณParametrosณ => aMatriz                                                 ณฑฑ
ฑฑณ          ณ    Na Venda Rapida e Venda Balcao e aPgtos                 ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ => nValorAc                                                ณฑฑ
ฑฑณ          ณ    Contem o Valor total da Venda                           ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ => nTaxa                                                   ณฑฑ
ฑฑณ          ณ    E a Taxa digitada em tela logo descosidera a taxa       ณฑฑ
ฑฑณ          ณ    gravada no SM0 na entrada do Sistema.                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ kodak    										          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FechaVend(aMatriz,nValorAc,nTaxa)

Local nDecs    := 0 
Local nTotAcum := 0
Local lRetorno := .T.
Local nFaixaJ  := GETMV("MV_FAIXAJ")
Local nMax     := Round(nValorAc+nFaixaJ,MsDecimais(1)) 
Local nMin     := Round(IIF((nValorAc-nFaixaJ) < 0,0,nValorAc-nFaixaJ),MsDecimais(1)) 
Local nPosMoeda
Local ny

If Alltrim(FunName()) $ ("LOJA010|LOJA020|LOJA021")
   nPosMoeda := 4
Else 
   nPosMoeda := 11
EndIf   

For ny := 1 to len(aMatriz)     

	 //Se o valor for negativo e existir apenas uma parcela, significa que foi utilizada uma NCC maior que a venda e sera
	 //gerada uma nova NCC com a diferenca.
	 If Len(aMatriz) == 1 .AND. aMatriz[ny][2] < 0
		 Return(.T.)
	 Endif

	 //Se nao for um credito de NCC nao permite finalizar a venda com valor negativo
    If aMatriz[ny][2] < 0
       //   #DEFINE STR0011 "O valor da Parcela esta Incorreto...Valor Negativo..."
       MsgInfo(STR0011)
       Return(.F.)
    Endif   

    nDecs    := MsDecimais(aMatriz[ny][nPosMoeda])
    nTotAcum := nTotAcum +;
                 xMoeda(aMatriz[ny][2],;   //  Valor
                       aMatriz[ny][nPosMoeda],;  //  Moeda  
                       1              ,;  //  Moeda Padrao
                       dDataBase      ,;  //  Taxa definida na Entrada com base sm0
                       nDecs+1        ,;                
                       nTaxa          )
Next ny

nDecs    := MsDecimais(1)
nTotAcum  := Round(nTotAcum,nDecs)
                           
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso valor pago seja maior que o valor limite.ณ
//ณMostra uma mensagem indentificado o ocorrido  ณ
//ณe continua a Venda se assim desejar.          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
IF nTotAcum > nMax
   // #DEFINE STR0012 "Valor pago pelo Cliente em Moeda Corrente : "
   // #DEFINE STR0013 "O Cliente pagou a Mais, valor excede      : "
   // #DEFINE STR0014 "Deseja Continuar a Venda ???"
	If MsgYesNo(STR0012+TRANSFORM(nTotAcum,PesqPict("SL1","L1_VLRTOT",,nMoedaCor))+CHR(13)+;
		         STR0013+TRANSFORM(nTotAcum-nValorAc,PesqPict("SL1","L1_VLRTOT",,nMoedaCor)) +CHR(13)+;
		         ""+CHR(13)+;
		         STR0014)
		lRetorno:=.t.
	Else
		lRetorno:=.f.
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso valor pago seja menor que o valor limite.ณ
//ณMostra uma mensagem indentificado o ocorrido  ณ
//ณe nao prossegue a Venda.                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If Alltrim(FunName()) $ "LOJA220/KEXA010" 
   If nTotAcum < Round((nMin - nDescTotal),MsDecimais(1))
      // #DEFINE STR0015 "Operacao nao sera realizada... "
      // #DEFINE STR0016 "Valor a ser pago pelo Cliente             : "
      // #DEFINE STR0017 "Valor pago pelo cliente em Moeda Corrente : "
      // #DEFINE STR0018 "Diferenca encontrada                      : "
   	  MsgInfo(STR0015+chr(13)+chr(13)+;
	          STR0016+TRANSFORM(nValorAc,PesqPict("SL1","L1_VLRTOT",,nMoedaCor))+CHR(13)+;
   	          STR0017+TRANSFORM(nTotAcum,PesqPict("SL1","L1_VLRTOT",,nMoedaCor))+CHR(13)+;
              STR0018+TRANSFORM(nValorAc-nTotAcum,PesqPict("SL1","L1_VLRTOT",,nMoedaCor)))
	  lRetorno:=.F.
   Endif
Else
   If nTotAcum < nMin
      // #DEFINE STR0015 "Operacao nao sera realizada... "
      // #DEFINE STR0016 "Valor a ser pago pelo Cliente             : "
      // #DEFINE STR0017 "Valor pago pelo cliente em Moeda Corrente : "
      // #DEFINE STR0018 "Diferenca encontrada                      : "
   	  MsgInfo(STR0015+chr(13)+chr(13)+;
	          STR0016+TRANSFORM(nValorAc,PesqPict("SL1","L1_VLRTOT",,nMoedaCor))+CHR(13)+;
   	          STR0017+TRANSFORM(nTotAcum,PesqPict("SL1","L1_VLRTOT",,nMoedaCor))+CHR(13)+;
              STR0018+TRANSFORM(nValorAc-nTotAcum,PesqPict("SL1","L1_VLRTOT",,nMoedaCor)))
	  lRetorno:=.F.
   Endif
Endif   


Return(lRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CancVuel บ Autor ณ ALMEIDA            บ Data ณ  11/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Utilizado para apagar os troco em outros paises            บฑฑ
ฑฑบ          ณ kexa020 e kexa170. Este mesmo tratamento e efetuado        บฑฑ
ฑฑบ          ณ no PONTO de Entrada KEXF670.PRW.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function CancVuel(cPrefixo,cNumero,cCliente,cLoja)

Local aArea    := GetArea()
Local aAreaSE5 := SE5->(GetArea())

If cPaisLoc == "BRA"
   RETURN(.T.)
Endif   

DbSelectArea("SE5")
//DbSetOrder(9)  // filial + prefixo + numero
DbOrderNickName("KEXSE51")
If MsSeek(xFilial("SE5")+cPrefixo+cNumero)
	While !SE5->(Eof()) .AND. (xFilial("SE5")+cPrefixo+cNumero) == (SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO)

         IF AllTrim(SE5->E5_NATUREZ) == "VUELTO" .AND. SE5->E5_RECPAG  == "P"	.AND. ;
            SE5->E5_CLIFOR  == cCliente .AND. SE5->E5_LOJA == cLoja
            
			   AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,"+")
			   
			   RecLock("SE5",.F.)
			   dbDelete()
			   MsUnLock()
			Endif
			
			SE5->(DbSkip())
	End
EndIf

RestArea(aAreaSE5)
RestArea(aArea)

RETURN (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTelaDados บAutor  ณMarcos Farineli     บ Data ณ  09/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Get de Dados do Cliente                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ - Marcelo Luis Hruschka - 20/07/2001                       บฑฑ
ฑฑบ          ณ   Retirado a validacao do CGC, quando pais for MEXICO      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function TelaDados()

Local aDados := {}
Local lRet   := .T.
Private cNomeCli := CriaVar("A1_NOME")
Private cCGCCli  := CriaVar("A1_CGC")
Private cEndCli  := CriaVar("A1_END")
Private cBaiCli  := CriaVar("A1_BAIRRO")
Private cCEPCli  := CriaVar("A1_CEP")
Private cMunCli  := CriaVar("A1_MUN")
Private cTelCli  := CriaVar("A1_TEL")
Private cEstCli  := CriaVar("A1_EST")
Private cInscEst := CriaVar("A1_INSCR") 
Private cInscMun := CriaVar("A1_INSCRM")
If cPaisLoc == "SAL"
   Private cAtividade := CriaVar("LU_ATIVIDA")
EndIf


If Substr(SD2->D2_CF,1,1) == "5"
	cEstCli := GetMv("MV_ESTADO")
EndIf

@ 091,144 To 450,680 Dialog oDlg1 Title OemToAnsi(STR0028)
@ 002,002 To 161,262 Title OemToAnsi(SF2->F2_DOC+" "+SF2->F2_SERIE)

@ 010,010 Say OemToAnsi(STR0019) Size 70,10
If cPaisLoc <> "BRA"
	@ 025,010 Say OemToAnsi(RetTitle("A1_CGC")) Size 70,10
Else		//Chile, Mexico e Venezuela
	@ 025,010 Say OemToAnsi(STR0020) Size 70,10
EndIf
@ 040,010 Say OemToAnsi(STR0021) Size 70,10
If cPaisLoc <> "SAL"
   @ 055,010 Say OemToAnsi(STR0022) Size 70,10
Else 
   @ 055,010 Say OemToAnsi(STR0075) Size 70,10  //"Colonia"				
EndIf   
@ 070,010 Say OemToAnsi(STR0023) Size 70,10
@ 085,010 Say OemToAnsi(STR0024) Size 70,10
@ 100,010 Say OemToAnsi(STR0025) Size 70,10
@ 115,010 Say OemToAnsi(STR0026) Size 70,10
If cPaisLoc <> "SAL"
   @ 130,010 Say OemToAnsi(STR0027) Size 70,10
   @ 145,010 Say OemToAnsi(STR0029) Size 70,10
Else 
   @ 130,010 Say OemToAnsi(STR0076) Size 70,10  //"N.I.T"				
   @ 145,010 Say OemToAnsi(STR0077) Size 70,10  //"Atividade"
EndIf   

@ 010,080 Get cNomeCli Picture "@!" Size 175,10
If cPaisLoc == "BRA"
   @ 025,080 Get cCGCCli  Size 175,10 Valid (Cliente() .AND. Cgc(cCGCCli))
ElseIf cPaisLoc == "ARG"
   @ 025,080 Get cCGCCli  Size 175,10 Valid (Cliente() .AND. Cuit(cCGCCli))
ElseIf cPaisLoc == "CHI"
   @ 025,080 Get cCGCCli  Size 175,10 Valid (Cliente() .AND. CH_VdRUT(cCGCCli,xFilial("SA1"),"SA1",3,.F.));
   PICTURE PesqPict("SA1","A1_CGC")
ElseIf cPaisLoc == "COL"
   @ 025,080 Get cCGCCli  Size 175,10 Valid (Cliente() .AND. Co_NIT(cCGCCli))
Else
   @ 025,080 Get cCGCCli  Size 175,10 Valid Cliente()       
Endif   
@ 040,080 Get cEndCli  Picture "@!" Size 175,10
@ 055,080 Get cBaiCli  Picture "@!" Size 175,10
@ 070,080 Get cCEPCli  Size 87,10
@ 085,080 Get cMunCli  Picture "@!" Size 175,10
@ 100,080 Get cTelCli  Size 87,10
@ 115,080 Get cEstCli  Picture "@!" Size 25,10
@ 130,080 Get cInscEst Size 87,10
If cPaisLoc <> "SAL"
   @ 145,080 Get cInscMun Size 87,10
Else
   @ 145,080 Get cAtividade Size 87,10
EndIf   

@ 165,131 BmpButton Type 1 Action (lRet:=.T.,Close(oDlg1))
@ 165,189 BmpButton Type 2 Action (lRet:=.F.,Close(oDlg1))

Activate Dialog oDlg1 centered

If lRet
   Aadd(aDados,{"'"+cNomeCli+"'","SA1->A1_NOME"})
   Aadd(aDados,{"'"+cCGCCli+"'","SA1->A1_CGC"})
   Aadd(aDados,{"'"+cEndCli+"'","SA1->A1_END"})
   Aadd(aDados,{"'"+cBaiCli+"'","SA1->A1_BAIRRO"})
   Aadd(aDados,{"'"+cCEPCli+"'","SA1->A1_CEP"})
   Aadd(aDados,{"'"+cMunCli+"'","SA1->A1_MUN"})
   Aadd(aDados,{"'"+cTelCli+"'","SA1->A1_TEL"})
   Aadd(aDados,{"'"+cEstCli+"'","SA1->A1_EST"})
   Aadd(aDados,{"'"+cInscEst+"'","SA1->A1_INSCR"})   
   Aadd(aDados,{"'"+cInscMun+"'","SA1->A1_INSCRM"})
   If cPaisLoc == "SAL"
      Aadd(aDados,{"'"+cAtividade+"'","SLU->LU_ATIVIDA"})   
   EndIf
Else
   aDados:={}
Endif

Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCliente   บAutor  ณMarcos Farineli     บ Data ณ  09/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o cliente                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Cliente()

Local aArea := GetArea()
Local aAreaSA1 := SA1->(GetArea())

DbSelectArea("SA1")
DbSetOrder(3)
MsSeek(xFilial("SA1")+(cCGCCli))
If Found() .AND. !Empty(cCGCCli)
	cNomeCli := SA1->A1_NOME
	cEndCli  := SA1->A1_END
	cBaiCli  := SA1->A1_BAIRRO
	cTelCli  := SA1->A1_TEL
	cMunCli  := SA1->A1_MUN
	cEstCli  := SA1->A1_EST
   cCGCCli  := SA1->A1_CGC
   cCEPCli  := SA1->A1_CEP
   cInscEst := SA1->A1_INSCR
   cInscMun := SA1->A1_INSCRM
Else
//	cNomeCli := CriaVar("A1_NOME")
	cEndCli  := CriaVar("A1_END")
	cBaiCli  := CriaVar("A1_BAIRRO")
	cTelCli  := CriaVar("A1_TEL")	
	cMunCli  := CriaVar("A1_MUN")	
	cEstCli  := CriaVar("A1_EST")	
	cCEPCli  := CriaVar("A1_CEP")
	cInscEst := CriaVar("A1_INSCR")
	cInscMun := CriaVar("A1_INSCRM")   
EndIf

RestArea(aAreaSA1)

RestArea(aArea)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValModNF  บAutor  ณMarcelo L. Hruschka บ Data ณ  10/07/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o modelo de nota fiscal                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ValModNf()

Local _aModeloNF := {}
Local ny

If Empty(M->A1_MODENOT)
   Return(.T.)
Endif   
_aDirectory := Directory("*.NFS") 
//AEVAL( _aDirectory, {|aFile| QOUT(aFile[F_NAME])} )
For ny:= 1 to len(_aDirectory)
    AADD(_aModeloNF,SubStr(_aDirectory[ny,1],1,At(".",_aDirectory[ny,1])-1))
Next
If len(_aModeloNF) == 0
   MsgInfo(OemToAnsi(IIF(cPaisLoc=="SAL",STR0073,STR0030)))
   Return(.F.)
Endif
If aScan(_aModeloNF, { |x| Upper(Alltrim(x)) == AllTrim(M->A1_MODENOT)}) == 0
   MsgInfo(OemToAnsi(IIF(cPaisLoc=="SAL",STR0074,STR0031)))
   Return(.F.)
Endif

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBoleto    บAutor  ณMauricio Canalle    บ Data ณ  01/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada no fim da venda qdo. escolhido a impressao   บฑฑ
ฑฑบ          ณde cupom de venda                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Boleto()

MsgInfo(OemToAnsi(STR0034)) // Impressao do cupom de venda nao disponivel no sistema

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpFator  บAutor  ณMauricio Canalle    บ Data ณ  02/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada no fim da venda qdo. a condicao de pagto.    บฑฑ
ฑฑบ          ณeh financiamento                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ImpFator()

MsgInfo(OemToAnsi(STR0035)) // Impressao do comprovante de financiamento nao disponivel no sistema

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Almeida  บAutor  ณ WHENSL2            บ Data ณ  01/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada no fim da venda qdo. escolhido a impressao   บฑฑ
ฑฑบ          ณde cupom de venda                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function WHENSL2() 

Local lRet      := .T.
Local _nPosEnv  := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_ENVELO"}) //rafael
Local cIMFISC   := GETMV("MV_IMFISC")
Local _cProduto := GetMv("MV_SINAPRO")
Local _nPosProd := Ascan(aHeader   , { |x| Upper (Alltrim (x[2])) == "LR_PRODUTO"})  //rafael
Local _nPosBrin := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BRINDE"})   //rafael

If !Empty(Alltrim(aColsDet[N,_nPosBrin]))  // nao permitir edicao quando o produto for brinde.   //rafael
	lRet := .F.                         // colocar no X3_WHEN  do campo a chamada WHENSL2()
Endif

If ALLTRIM(cIMFISC) $ "D|E" 
   If !Empty( Trim(aColsDet[N,_nPosEnv]) ) .OR. ALLTRIM(_cProduto) == Alltrim(aCols[N,_nPosProd])   //rafael
      aCols[N,Len(aHeader)+1]:= .F.                   // Todos os campos seram travados
      lRet := .F.                                       // Contra delecao ou auteracao
   Endif                                                 // mas em funcao de se tratar de um tramento
Endif                                                    // do objeto nao consegui empedir a delecao.

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ RECLOCKX2|Autor  ณ Almeida               ณ Data ณ 22/10/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Executa o travamento do arquivo SX2 utilizado para         ณฑฑ
ฑฑณ          ณ manutencao do sistema.                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ RECLOCKX2 (RETORNA .T. OU .F.)                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObservacaoณ Para abrir chame a funcao LjAbreCom() nao coloquei aqui    ณฑฑ 
ฑฑณ    		 ณ pois ja existia no Padrao.                                 ณฑฑ
ฑฑณ    		 ณ                             					    		  ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ReclockX2

Local lCdxAxs := .F.
Local _cSX2Filtro := SX2->(DbFilter())

dbSelectArea("SX2")
Set Filter to

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTenta Travar o SX2 Para a Manutencao       |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

#IFNDEF TOP
	*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	*ณ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ณ
	*ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dBSelectArea("SX2")
	SX2->(dBCloseArea())
	
	cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
	cIndSx2 := cArqSx2
	IF !lCdxAxs
		cIndSx2 += "1"
	ENDIF

   // Tenta Abrir Exclusivo
   // Se conseguir retorna caso contrario fica dentro do loop    
   // aguardando usuario.
	dbUseArea( .T.,,cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )

	While !Used()
      // Tenta abrir exclusivo
		dbUseArea( .T.,,cArqSx2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )

		If Used()
			Exit
		Endif
		 
		// Abre Novamente Compartilhado.
		dbUseArea( .T.,,("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )

		
		// A  T  E  N  C  A  O "
		//  Para Atualizar a  Base de Dados , o
		//	sistema no poder  estar em uso por
		//	outras esta”es. Neste momento est 
		//	sendo aguardada a liberao dos ar-
		//	quivos. Tecle <Enter>  qdo todas as
		//	esta”es j  estiverem fora do  sis-
		//	tema p/ prosseguir c/ a atualizao.
		//  "Atencao"
		
		//		MsgInfo( STR0041 + STR0042 + STR0043 +	STR0044 +;
		//					STR0045 + STR0046 + STR0047 +	STR0048 )
	
		lRet := MsgYesNo( STR0041+" "+STR0042+" " + STR0043+" "+STR0044+;
	   			STR0045+" "+STR0046 +" " + STR0047 +" "+	STR0048,STR0049 )
		
		If !lRet
		
			DbSelectArea("SX2")
			Set Filter to &(_cSX2Filtro)		
			
			Return (.F.)
		EndIf
		 
		dBSelectArea("SX2")
		SX2->(DBCloseArea())
	End
	dbSetIndex( cIndSx2 )
#ENDIF

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return(.T.)
                  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ MvRotina	ณ Autor ณ Almeida               ณ Data ณ 22/10/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Executa uma parametro como comando nao executa um retorno  ณฑฑ
ฑฑณ          ณ pois nao a como avaliar o retorno deste comando.           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ MvRotina(cParametro,cMensagem)							  ณฑฑ
ฑฑณ       	 ณ          cParametro - Parametro do X6 a ser executado	  ณฑฑ
ฑฑณ       	 ณ          cMensagem  - Mensagem enquanto executa o Parametroณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ    		 ณ                             					    		  ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MvRotina(cParametro,cMensagem)

Local   cConteudo:= Alltrim(GetMv(cParametro))

Private cComando
Private cMensa   := cMensagem +CHR(13)+STR0050

If cConteudo = ""
	return (.t.)
Endif

//   Estou adicionando a funcao GETCLIENTDIR() antes do GETMV() pois
//   o diretorio padrao do AP5 pode ser mudado na instalacao. Desta
//   forma, sempre executara os arquivos .BAT criados da pasta
//   \BIN.  (Fabio Fongaro - 25/04/2001)

//  cComando := GETCLIENTDIR() + cConteudo
cComando := cConteudo

LjMsgRun(OemToAnsi(cMensa),,{ || lRet := ExRotina()})

RETURN (.T.)


Function ExRotina()
// Tentamos utilizar WinExec mas o mesmo abandona a operacao sem
// sem terminar o backup , os batchs devem estar no patch definido
// no autoexec para serem executados.

// Colocar na Proxima Rotina nova funcao que esta sendo desenvolvida
// por Tecnologia para tratar Backup.   26/12/00

WAITRUN(cComando)
RETURN (.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณKxCabecalh| Autor ณ Almeida               ณ Data ณ 22/10/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Monta uma matriz com o cabecalho do Relatorio              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ Kexr221(void)											              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ    		 ณ                             					    		        ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KxCabecalho(cArquivo) 

Local aHeader  :={}
Local	cx3Valid :=""
Local aCampos  :={}
Local _cSX2Filtro := SX2->(DbFilter())

dbSelectArea("Sx2")
Set Filter to
MsSeek( cArquivo )
dbSelectArea("Sx3")
If MsSeek( cArquivo )     
   While !Eof() .AND. (x3_arquivo == cArquivo )

			cx3Valid:=X3_Valid
			Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
							x3_tamanho, x3_decimal, cx3valid,;
							x3_usado, x3_tipo, x3_arquivo , x3_browse } )
			Aadd( aCampos, x3_campo )

			sx3->(dbSkip())
	End
Endif

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return(aHeader) 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ Corpo    | Autor ณ Almeida               ณ Data ณ 22/10/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Monta uma matriz com o nome dos campos do corpo do Rel.    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ Kexr221(void)											              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ    		 ณ                             					    		        ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function CorpoArq(cArquivo)

Local  aNomeCamp := {}
Local  cCampo    := ""
Local  cnt       := 0

DbSelectArea( cArquivo )
For cnt:= 1 to fcount()
    cCampo:= Fieldname(cnt)
    AADD(aNomeCamp,cCampo)
Next cnt

Return(aNomeCamp)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValFidB1 บAutor  ณ Ronaldo            บ Data ณ  23/10/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada no When do B1_PONTOFI e B1_PERCEFI para veri-บฑฑ
ฑฑบ          ณficar se a fidelidade e por item e se bloqueia um dos camposบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ValFidB1(nTipo)

Local _cTipoFid := Upper(Alltrim(GetNewPar("MV_TIPOFID","I")))

If !(_cTipoFid == "I")
	Return(.F.)
ElseIf nTipo == 1 .AND. Empty(M->B1_PERCEFI)
	Return(.T.)	
ElseIf nTipo == 2 .AND. Empty(M->B1_PONTOFI)
	Return(.T.)	
EndIf

Return(.F.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuFide  บAutor  ณ Ronaldo            บ Data ณ  24/10/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada no KEXFA30 para atualizar os dados da Fideli-บฑฑ
ฑฑบ          ณdade no cadastro do Cliente.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cSer   - serie da Nota Fiscal										  บฑฑ
ฑฑบ          ณ cNumNf - numero da Nota Fiscal		 							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AtuFide(cSer,cNumNf)

Local aArea := GetArea()

If !(SA1->A1_COD == SUBSTR(AllTrim(GetMv("MV_ORCLIPD")),1,6)) .AND. SA1->A1_PARTIFI == "1"
	DbSelectArea("SA1")
	RecLock("SA1",.F.)
	SA1->A1_PTATUFI	:= SA1->A1_PTATUFI + _nSomaPto - _nPtoUtil
	SA1->A1_DTVALFI	:= dDataBase + GetNewPar("MV_DIASFID",0)
	SA1->A1_PTUTIFI	:= IIF(_lApliFid,SA1->A1_PTUTIFI + _nPtoUtil,SA1->A1_PTUTIFI)
	SA1->A1_DTULTFI	:= IIF(_lApliFid,dDataBase,SA1->A1_DTULTFI)
	SA1->A1_DOCTOFI	:= IIF(_lApliFid,cSer + "-" + cNumNf,SA1->A1_DOCTOFI)
	MsUnlock()
EndIf 

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KSenhaU  บ Autor ณ Ronaldo Ricardo    บ Data ณ  14/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validar senha do Usuario                                   บฑฑ
ฑฑบ			 ณ Verifica controle de Alcadas - O Superior pode ser Superiorบฑฑ
ฑฑบ          ณ do Caixa e assim sucessivamente.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cMens   - Mensagem ao usuario se a senha nao for valida.	  บฑฑ
ฑฑบ			 ณ lVer    - variavel que indica se ira pedir a senha mesmo   บฑฑ
ฑฑบ			 ณ           quando o usuario for o Administrador (.T.)		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function KSenhaU(cMens,lVer)

Local aArea			:= GetArea()
Local _lRet			:= .F.
Local _aUsuario  	:= {}
Local _aSuper		:= {}  
Local _cSuperior 	:= ""  
Local _aOperador  := {}
Local _cNome
Local cSenhaLoja  := ""
Local _lAbanSen   := .F.

//If Len(cMestra) == 0
//   cMestra := aConfig()[1]
//EndIf

//If cSenha == cMestra .AND. !lVer
If PswAdmin(,,__cUserId) == 0 .AND. !lVer		//Se for o Administrador e nao necessitar pedir senha libera                   

	_lRet := .T.
	
Else	//Se nao for o Administrador ou for obrigatorio a solicitacao da senha

	_aOperador := PswRet()        // Dados do cadastro de usuario - Caixa

	//Algumas vezes nao estava posicionado no usuario, por isso se nao tiver os dados do operador
	//posiciono novamente no usuario pelo ID
	If Len(_aOperador) == 0
		PswOrder(1) // Pesquisa por ID do usuario
		PswSeek(__cUserId)	
		_aOperador := PswRet()        // Dados do cadastro de usuario - Caixa
	EndIf		
	
	_cSuperior := _aOperador[1,11] // Superior do caixa corrente	
	_lAbanSen  := ljGetsenha("", @cSenhaLoja )  // Tela de digitacao da senha
	PswOrder(3) // Pesquisa por Senha
	
	// Verifica se Existe este Usuario ou e' Administrador
//	If (cMestra == cSenhaLoja .OR. PswSeek(cSenhaLoja)) .AND. _lAbanSen
	If (PswSeek(cSenhaLoja) .OR. PswAdmin("Administrador",cSenhaLoja) == 0) .AND. _lAbanSen
		
		//Verifica se nao e' o Administrador
//		If !cMestra == cSenhaLoja
		If PswAdmin("Administrador",cSenhaLoja) <> 0
		    PswOrder(3) // Pesquisa por Senha
			_cNome := Iif(PswSeek(cSenhaLoja),PswRet(1)[1,2],"")
			
			//Nao utiliza esta funcao porque muda todo o ambiente do usuario 
//			SenhaOk(cSenhaLoja,@_aUsuario,_cNome)  // Funcao que valida a senha
			
			_aSuper := PswRet()  // Dados do cadastro de usuario - Supervisor

            PswOrder(1)
            PswSeek(__cUserId)   //Volta a posicionar no usuario corrente
			
			If _aSuper[1,1] == _cSuperior		// Usuario eh superior do caixa?
				_lRet := .T.
			Else	//	Verifica Superiores da senha digitada(Alcadas)
				While !_lRet .AND. !Empty(_cSuperior)
					
					PsWOrder(1)	//	Busca por Id
					PsWSeek(_cSuperior,.T.)
					_cSuperior := PswRet(1)[1,11]
					
					If _aSuper[1,1] == _cSuperior		// Usuario eh superior do caixa
						_lRet := .T.
						Exit
					Endif
				End
			Endif
		Else		//Se for o Administrador Valida
			_lRet := .T.
		EndIf
		
		If	!_lRet
			MsgStop(cMens,STR0049)    //Mensagem passada como parametro da funcao ### Atencao
		Endif
		
	Else
		If _lAbanSen 
			MsgStop(STR0051,STR0049)  //Senha Invalida / Atencao
		Endif	
		_lRet := .F.
	EndIF
	
	PswOrder(1) 			//Pesquisa pelo ID do usuario
	PswSeek(__cUserId)		//Posiciona no usuario corrente
	
EndIf

RestArea(aArea)

Return _lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ ฑฑ
ฑฑณFuno	 ณ DirectArq  ณ Autor ณ Almeida               ณ Data ณ 01/08/00 ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณDescrio ณ Atraves da extensao do arquivo retorna todos arquivos        ณ ฑฑ
ฑฑณ          ณ do diretorio com a mesma extensao.                           ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑณ          ณ	_cExtensao - Define a Extensao do Arquivo a Procurar  "*.ENV"ณ ฑฑ
ฑฑณ          ณ	_lTela     - Abre tela para escolher o arquivo               ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณRetorna   ณ	Trez tipos diferentes de Matrizes.                           ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑณ          ณ	1) Matriz com o nome do arquivo escolhido conf. abaixo       ณ ฑฑ
ฑฑณ	       ณ    aConfImp:= ConfImpres(Extensao)                         ณ ฑฑ
ฑฑณ	       ณ    //aConfImp[1,1] - Drive da Impressora                     ณ ฑฑ
ฑฑณ          ณ    //aConfImp[1,2] - Porta da Impressora                     ณ ฑฑ
ฑฑณ          ณ	   //aConfImp[1,3] - Arquivo configurador de Nota Fiscal     ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑณ          ณ	2) Matriz vazia nao encontrou nenhum arquivo                 ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑณ          ณ	3) Matriz com todos arquivos do diretorio                    ณ ฑฑ
ฑฑณ          ณ	                                                             ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณ Uso		 ณ Kodak      			 	                                        ณ ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/              
Function DirectArq(_cExtensao,_lTela)
                             
Local _aDrive      := {}         
Local _aPorta      := {}
Local _aDirectory  := {}
Local _aModeloNF   := {}
Local NY           := 0
Local _aRetorno    := {}
Local _cDrive      := ""         
Local _cPorta      := ""
Local _cModeloNF   := ""
Local lRet         := .F.
Local _oDlgImp,_oDrive,_oPorta,_oModeloNF


// Define Modelos de Notas fiscais
_aDirectory        := Directory(_cExtensao) 
AEVAL( _aDirectory, {|aFile| QOUT(aFile[F_NAME])} )
For ny:= 1 to len(_aDirectory)
    AADD(_aModeloNF,_aDirectory[ny,1])
Next


If len(_aModeloNF)=0
	//	#define STR0052 "Nao foi Encontrado nenhum modelo de Nota fiscal pelo Sistema"
   MsgInfo(OemToAnsi(STR0052))
   Return(_aModeloNF)
Endif


IF !_lTela 
   Return(_aModeloNF)
Endif   


// Define os drives utilizados pelo sistema
_aDirectory        := Directory("*.DRV")    
AEVAL( _aDirectory, {|aFile| QOUT(aFile[F_NAME])} )

For ny:= 1 to len(_aDirectory)
    AADD(_aDrive,_aDirectory[ny,1])
Next

If len(_aDrive)=0
	//	#define STR0053 "Nao foi Encontrado nenhum driver pelo Sistema"
   MsgInfo(OemToAnsi(STR0053))
   Return(_aRetorno)
Endif

// Define Portas de Impressora    
AADD(_aPorta,"LPT1")
AADD(_aPorta,"LPT2")
AADD(_aPorta,"LPT3")
AADD(_aPorta,"LPT4")

// Define conteudo inicial de Tela.
_cDrive      := _aDrive[1]         
_cPorta      := _aPorta[1]
_cModeloNF   := _aModeloNF[1]

//		#define STR0054 "Indique os Parametros abaixo para Impressao"
@ 187,143 TO 361+50,523  DIALOG _oDlgImp  TITLE OemToAnsi(STR0054)

@ 02, 003 TO  59+15,190 


// Define o Drive Utilizado
@ 11, 011 Say  OemToAnsi(STR0055) Size 47,8 		//"Drive"
@ 11, 070 COMBOBOX _cDrive ITEMS _aDrive SIZE 61,44 Object _oDrive

// Define a Porta Utilizada
@ 25, 011 Say OemToAnsi(STR0056) Size 47,8 		//"Porta"
@ 25, 070 COMBOBOX _cPorta ITEMS _aPorta SIZE 61,44 Object _oPorta

// Define a Arquivo de Configuracao de Nota Fiscal Utilizado
@ 40, 011 Say OemToAnsi(STR0057) Size 47,8 		//"Modelo"
@ 40, 070 COMBOBOX _cModeloNF ITEMS _aModeloNF SIZE 61,44 Object _oModeloNF

@  65+20,115 BMPBUTTON TYPE 1  ACTION (lRet:=.T.,CLOSE(_oDlgImp)) 
@  65+20,150 BMPBUTTON TYPE 2  ACTION (lRet:=.F.,CLOSE(_oDlgImp)) 
                       
ACTIVATE DIALOG _oDlgImp CENTER

If lRet 
   aadd(_aRetorno,{_cDrive,_cPorta,_cModeloNF})
Endif

Return(_aRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetTecla  บ Autor ณ Ronaldo Ricardo    บ Data ณ  04/12/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Limpa ou restaura teclas <F2..ate...F12>						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ			 ณ _aMatriz - Matriz com as teclas para restaurar.				  บฑฑ
ฑฑบ			 ณ            Caso o parametro seja passado esta retornando	  บฑฑ
ฑฑบ			 ณ            a funcionalidade das teclas, caso contrario 	  บฑฑ
ฑฑบ			 ณ            limpa as teclas e retorna uma matriz.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GetTecla(_aMatriz)

Local aTeclas     := Array(11)

If _aMatriz == NIL		   //Desabilita teclas <F2..ate...F12>
	
	aTeclas[1] := SetKey(VK_F2)
	aTeclas[2] := SetKey(VK_F3)
	aTeclas[3] := SetKey(VK_F4)
	aTeclas[4] := SetKey(VK_F5)
	aTeclas[5] := SetKey(VK_F6)
	aTeclas[6] := SetKey(VK_F7)
	aTeclas[7] := SetKey(VK_F8)
	aTeclas[8] := SetKey(VK_F9)
	aTeclas[9] := SetKey(VK_F10)
	aTeclas[10]:= SetKey(VK_F11)
	aTeclas[11]:= SetKey(VK_F12)
	
	SetKey(VK_F2,Nil)
	SetKey(VK_F3,Nil)
	SetKey(VK_F4,Nil)
	SetKey(VK_F5,Nil)
	SetKey(VK_F6,Nil)
	SetKey(VK_F7,Nil)
	SetKey(VK_F8,Nil)
	SetKey(VK_F9,Nil)
	SetKey(VK_F10,Nil)
	SetKey(VK_F11,Nil)
	SetKey(VK_F12,Nil)
	
	Return(aTeclas)
	
Else
	
	SetKey(VK_F2,_aMatriz[1])
	SetKey(VK_F3,_aMatriz[2])
	SetKey(VK_F4,_aMatriz[3])
	SetKey(VK_F5,_aMatriz[4])
	SetKey(VK_F6,_aMatriz[5])
	SetKey(VK_F7,_aMatriz[6])
	SetKey(VK_F8,_aMatriz[7])
	SetKey(VK_F9,_aMatriz[8])
	SetKey(VK_F10,_aMatriz[9])
	SetKey(VK_F11,_aMatriz[10])
	SetKey(VK_F12,_aMatriz[11])
	
	Return
	
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetAllAreaบ Autor ณ Ronaldo Ricardo    บ Data ณ  07/12/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava ou restaura as areas dos arquivos abertos				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ			 ณ _aMatriz - Matriz com as areas para restaurar.				  บฑฑ
ฑฑบ			 ณ            Caso o parametro seja passado estara guardando  บฑฑ
ฑฑบ			 ณ            as areas dos arquivos abertos, caso contrario   บฑฑ
ฑฑบ			 ณ            restaura as areas.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GetAllArea(_aMatriz)

Local _aAreas    := {}
Local _aMtz      := {}
Local _nA := 0, _cAlias, _nB

If _aMatriz == NIL		   //Guarda as areas dos arquivos

	While .T.
	
		_nA ++
			
		_cAlias := Alias(_nA)	
		
		If Empty(_cAlias)
			Exit
		Else
			DbSelectArea(_cAlias)
			AADD(_aAreas,{GetArea()})
		EndIf	
		
	End
	
	Return(_aAreas)
	
Else

	For _nB := Len(_aMatriz) to 1  Step -1 
	
		_aMtz := {_aMatriz[_nB,1,1],_aMatriz[_nB,1,2],_aMatriz[_nB,1,3]}
		
		RestArea(_aMtz)
		
	Next _nB
  
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KMatriz  บ Autor ณ Ronaldo	Ricardo    บ Data ณ  17/01/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se e Matriz ou Loja.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ 																			  บฑฑ
ฑฑฬฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤนฑฑ
ฑฑบRetorna   ณ	0 - se for matriz						                          บฑฑ
ฑฑบ		    ณ	1 - se for filial						                          บฑฑ
ฑฑบ		    ณ	2 - se nao existir o parametro ou estiver em branco.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KMatriz()

Local cRet := "0"
Local _cCodMatriz := GetMV("MV_KODAMTZ",,"")	//Parametro que identifica qual a matriz

If Empty(_cCodMatriz)
	MsgInfo(STR0058+CHR(13)+STR0059+CHR(13)+STR0060)		
			//"E necessario informar no parametro MV_KODAMTZ qual e "
			//"a loja matriz. Se nao possuir a configuracao matriz+lojas,"
			//"informe a filial em uso !"
	cRet := "2"
ElseIf !(Alltrim(_cCodMatriz) == SM0->M0_CODFIL)
	cRet := "1"
EndIf

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalcDiaFixบ Autor ณ Ronaldo Ricardo    บ Data ณ  04/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para calculo dos vencto dos dias fixos dos clientes บฑฑ
ฑฑบ          ณ utilizada nos programas KEXF420, KEXF460 e KEXF990.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ	nCarencia -- Dias de carencia conforme E4_COND            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function CalcDiaFix(nCarencia)

Local aArea := GetArea()
Local dDataDef := dDataBase
Local dDia

If nCarencia == NIL
	nCarencia := 0
EndIf

dDia := Day(dDataBase)

If (Val(SA1->A1_DIAFIXO) - dDia) >= nCarencia
	dDataDef := CtoD(StrZero(VAL(SA1->A1_DIAFIXO),2)+SubStr(DtoC(dDataBase),3,8))
	If Val(SA1->A1_DIAFIXO) > Day(LastDay(dDataBase))
		dDataDef := LastDay(dDataBase) + 1
	EndIf
ElseIf (Val(SA1->A1_DIAFIX2) - dDia) >= nCarencia
	dDataDef := CtoD(StrZero(VAL(SA1->A1_DIAFIX2),2)+SubStr(DtoC(dDataBase),3,8))
	If Val(SA1->A1_DIAFIX2) > Day(LastDay(dDataBase))
		dDataDef := LastDay(dDataBase) + 1
	EndIf
Else
	dDataDef := CtoD(StrZero(VAL(SA1->A1_DIAFIXO),2)+SubStr(DtoC(LastDay(dDataBase)+1),3,8))
	If Val(SA1->A1_DIAFIXO) > Day(Lastday((LastDay(dDataBase) + 1)))
		dDataDef := LastDay((LastDay(dDataBase) + 1)) + 1
	EndIf
EndIf

RestArea(aArea)

Return(dDataDef)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKChecaMes บAutor  ณFabio 			     บ Data ณ  29/01/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a digitacao do MM/AAAA no cadastro de Metas.		  บฑฑ
ฑฑบ          ณ															  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function KCHECAMES()

LOCAL cVar := ReadVar() 
LOCAL nMes := VAL(SUBS(&cVar,1,2))
LOCAL nAno := VAL(SUBS(&cVar,4,4))

If nAno >= 0 .AND. nAno <= 99
	nAno := nAno + 2000
EndIf	
 
IF nMes < 1 .OR. nMes > 12
    RETURN(.F.)
ELSEIF nAno < 1980 .OR. nAno > 2199
    RETURN(.F.)
ENDIF
 
&cVar := STRZERO(nMes,2)+"/"+STRZERO(nAno,4)
 
RETURN(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKPerMeta  บAutor  ณRonaldo Ricardo     บ Data ณ  01/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta array com os dias de cada semana com base na tabela   บฑฑ
ฑฑบ          ณK3 do SX5, Sendo :													     บฑฑ
ฑฑบ          ณaPeriodo[n,1] := Semana											     บฑฑ
ฑฑบ          ณaPeriodo[n,2] := Dias da Semana								     บฑฑ
ฑฑบ          ณaPeriodo[n,1] := Utilizado para guardar as vendas da Semana บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function KPerMeta()

Local aPeriodo := {}
Local aArea		:= GetArea()
Local aAreaSX5 := SX5->(GetArea())

DbSelectArea("SX5")
If MsSeek( xFilial("SX5")+"K3" )
	While !SX5->(Eof()) .AND. SX5->X5_FILIAL == xFilial("SX5") ;
			.AND. Upper(SX5->X5_TABELA) == "K3"
			
		Aadd(aPeriodo,{SX5->X5_CHAVE,X5Descri(),0})
		SX5->(DbSkip())
	End
EndIf

RestArea(aAreaSX5)
RestArea(aArea)

Return(aPeriodo)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKodaMin   บAutor  ณFabio 			     บ Data ณ  01/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para transformar a string "999:99" (horas e minutos) บฑฑ
ฑฑบ          ณem um valor numero de minutos.									     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function KodaMin(cTexto)

Local nResp := (Val(Subs(cTexto,1,At(":",cTexto)))*60) + Val(Subs(cTexto,At(":",cTexto)+1,Len(cTexto)))

Return(nResp)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKodaHora  บAutor  ณFabio 			     บ Data ณ  01/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para transformar o valor numerico na string "999:99" บฑฑ
ฑฑบ          ณ(horas e minutos).													     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  
Function KodaHora(nValor)

Local nHora,nMinuto,cResp

nHora   := INT(nValor/60)
nMinuto := nValor-nHora
cResp   := STRZERO(nHora,3)+":"+STRZERO(nMinuto,2)

Return(cResp)
/*                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ ฑฑ
ฑฑณFuno    ณ KMensFid   ณ Autor ณ Ronaldo               ณ Data ณ 15/03/02 ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณDescrio ณ Monta mensagem com os pontos da Fidelidade.					    ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณ Uso		 ณ Kodak    					                                     ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณParametrosณ	cMens - Mensagem que sera exibida na impressora fiscal.		 ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณAlteracoesณ 		   					                                     ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณ          ณ                                                              ณ ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/              
Function KMensFid(cMens)

Local cRet := ""
Local cClie := IIF(Alltrim(FunName())=="LOJA220",cCliente,SL1->L1_CLIENTE)
cMens := IIF( cMens == NIL , "" , cMens )

If cClie # GetMV("MV_CLIPAD") .AND. SA1->A1_PARTIFI == "1"
	cRet := STR0061 + Alltrim(Str(SA1->A1_PTATUFI+_nSomaPto-_nPtoUtil,9,2))		//"Total de pontos do cliente : "
EndIf

cRet := cRet + " " + cMens

Return(cRet)
/*                    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ ฑฑ
ฑฑณFuno    ณ NFModelo   ณ Autor ณ Ronaldo               ณ Data ณ 18/03/02 ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณDescrio ณ Monta matriz com o modelo definido no PE8 para cada programa.ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณ Uso		 ณ Kodak    					                                     ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณParametrosณ	_cEntSai - define se o modelo e de "S"aida ou de "E"ntrada	 ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณAlteracoesณ 		   					                                     ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด ฑฑ
ฑฑณ          ณ                                                              ณ ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/              
Function NFModelo(_cEntSai)

Local aRet 		:= {}
Local aArea 	:= GetArea()
Local cRotina 	:= Space(10)	//Define qual a rotina no PE8

If Alltrim(FunName()) == "LOJA010"
	cRotina := "LJ010"
ElseIf Alltrim(FunName()) == "LOJA220"
	cRotina := "LJ220"
ElseIf Alltrim(FunName()) $ "LOJA020|LOJA021" .AND. _cEntSai == "S"
	cRotina := "LJ010"	
ElseIf Alltrim(FunName()) $ "LOJA020|LOJA021"
	cRotina := "LJ020"
ElseIf Alltrim(FunName()) == "KEXA010"
	cRotina := "KXA010"
ElseIf Alltrim(FunName()) == "LOJR130"
	cRotina := "KEXF560"
ElseIf Alltrim(FunName()) == "KEXR130"
	cRotina := "KXR130"
ElseIf Alltrim(FunName()) == "KEXR620"
	cRotina := "KXR620"		
EndIf

DbSelectArea("PE8")
DbSetorder(1)
If cPaisLoc == "BRA" .OR. IIf(cPaisLoc <> "BRA",Type("_cSeriePE8")#"C",.F.)
   If MsSeek(xFilial("PE8")+cRotina)
	  //Adiciona modelo para retorno
	  AADD(aRet,{PE8->PE8_MODELO,PE8->PE8_DRIVER,"LPT"+PE8->PE8_PORTA})
   EndIf	  
Else
   If MsSeek(xFilial("PE8")+Padr(cRotina,TamSX3("PE8_PROGRA")[1])+_cSeriePE8)
	  //Adiciona modelo para retorno
	  AADD(aRet,{PE8->PE8_MODELO,PE8->PE8_DRIVER,"LPT"+PE8->PE8_PORTA})
   EndIf	     
EndIf

RestArea(aArea)

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerDig   บ Autor ณ Ronaldo            บ Data ณ  02/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica o digito verificador do envelope, caso o cliente  บฑฑ
ฑฑบ          ณ utilize DV (A1_KUSADV).                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cEnv - Numero do envelope, com os zeros a esquerda.		  บฑฑ
ฑฑบ			 ณ cCli - Codigo do cliente.										     บฑฑ
ฑฑบ			 ณ cLoj - Loja do cliente.											     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracoesณ Marcelo L. Hruschka em 11/12/02                            บฑฑ
ฑฑบ          ณ Criado verificacao do paramentro MV_KUSADV, para caso      บฑฑ
ฑฑบ          ณ tenha alguma filial que nao vai utilizar o digito verifi-  บฑฑ
ฑฑบ          ณ cador de um cliente que consista o mesmo.                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function VerDig(cEnv,cCli,cLoj)

Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaSA1 := SA1->(GetArea())
Local cDig     := ""
Local cNumEnv  := ""
Local cCodCli  := Right(cCli,4)
Local cEnvInv  := KInverte(Right(Left(cEnv,9),5))
Local _lUsaDV  := GetNewPar("MV_KUSADV",.T.)

DbSelectArea("SA1")
DbSetOrder(1)
MsSeek(xFilial("SA1") + cCli + cLoj)
If Len(TamSX3("A1_KUSADV")) # 0 .AND. _lUsaDV
   If A1_KUSADV == "1"
      cNumEnv := Left(cEnv,9)
//      cDig := Modulo11(cCli+cNumEnv)
      cDig := KMod11(cCodCli+cEnvInv,2,6)
      If cDig # Right(cEnv,1)
      	lRet := .F.
      EndIf
   EndIf
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GerEnv   บ Autor ณ Ronaldo            บ Data ณ  02/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se existe envelope gerado no PC3, se o campo      บฑฑ
ฑฑบ          ณ A1_ENVGER = Sim.		                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cEnv - Numero do envelope, com os zeros a esquerda.		  บฑฑ
ฑฑบ			 ณ cCli - Codigo do cliente.								  บฑฑ
ฑฑบ			 ณ cLoj - Loja do cliente.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracoesณ Marcelo L. Hruschka em 11/12/02                            บฑฑ
ฑฑบ          ณ Criado verificacao do paramentro MV_KENVGER, para caso     บฑฑ
ฑฑบ          ณ tenha alguma filial que nao vai verificar a utilizar se o  บฑฑ
ฑฑบ          ณ envelope foi gerado ou nao.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracoesณ Danilo Calil - Bops 92518								  บฑฑ
ฑฑบ			 ณ Realiza a busca no PC3 apenas pelo envelope, desde que os  บฑฑ
ฑฑบ			 ณ os parametros MV_KENVGER esteja ".T." e o MV_KDUPENV ".F." บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function EnvGer(cEnv,cCli,cLoj)

Local lRet     := .T.							//Retorno do EnvGer
Local aArea    := GetArea()						//GetArea no aArea
Local aAreaSA1 := SA1->(GetArea())				//GetArea do SA1
Local aAreaPC3 := PC3->(GetArea())				//GetArea do PC3
Local _lEnvGer := GetNewPar("MV_KENVGER",.T.)	//Retorna se verifica o PC3
Local lMv_KDEnv:= SuperGetMV("MV_KDUPENV")		//Retorna se permite duplicar envelope

If !lMv_KDEnv .AND. _lEnvGer
	DbSelectArea("SA1")
	DbSetOrder(1)
	MsSeek(xFilial("SA1") + cCli + cLoj)
	If A1_ENVGER == "1"
		DbSelectArea("PC3")
		DbSetOrder(1)
		If MsSeek(xFilial("PC3") + cEnv)
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaPC3)
RestArea(aAreaSA1)
RestArea(aArea)

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUsaDv     บAutor  ณ Ronaldo				  บ Data ณ  03/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o cliente utiliza DV no Envelope.              บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cCli - Codigo do cliente.										     บฑฑ
ฑฑบ			 ณ cLoj - Loja do cliente.											     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracoesณ Marcelo L. Hruschka em 11/12/02                            บฑฑ
ฑฑบ          ณ Criado verificacao do paramentro MV_KUSADV, para caso      บฑฑ
ฑฑบ          ณ tenha alguma filial que nao vai utilizar o digito verifi-  บฑฑ
ฑฑบ          ณ cador de um cliente que consista o mesmo.                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                      
Function UsaDv(cCli,cLoj)

Local lRet := .F.
Local aArea := GetArea()
Local aAreaSA1 := SA1->(GetArea())
Local _lUsaDV  := GetNewPar("MV_KUSADV",.T.)

DBSelectArea("SA1")
DbSetOrder(1)
MsSeek(xFilial("SA1") + cCli + cLoj) 	
If Len(TamSX3("A1_KUSADV")) # 0 .AND. _lUsaDv
   If A1_KUSADV == "1"
      	lRet := .T.
   EndIf
EndIf

RestArea(aAreaSA1)
RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaDig  บAutor  ณ Ronaldo				  บ Data ณ  06/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta o digito verificador do proximo numero.				  บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ nEnv - Numero do envelope sem os zeros a esquerda.		  	  บฑฑ
ฑฑบ			 ณ cCli - Codigo do cliente.										     บฑฑ
ฑฑบ			 ณ cLoj - Loja do cliente.											     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                      
Function MontaDig(nEnv,cCli,cLoj)

Local cEnv
Local cDig
Local aArea := GetArea()
Local cCodCli  := Right(cCli,4)
Local cEnvInv

cEnv := StrZero(Val(SubStr(StrZero(nEnv,10),1,9)) + 1,9)
cEnvInv  := KInverte(Right(cEnv,5))

//cDig := Modulo11(cCli+cEnv)
cDig := KMod11(cCodCli+cEnvInv,2,6)

nEnv := Val(cEnv + cDig)

RestArea(aArea)

Return(nEnv)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณExcPedEnv บAutor  ณ Ronaldo				  บ Data ณ  07/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para excluir os pedidos que tenham envelopes que ja บฑฑ  
ฑฑบ		    ณ foram faturados pelas vendas rapida e balcao.				  บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aItensEnv - Matriz com os envelopes da VR e VB.				  บฑฑ
ฑฑบ			 ณ Substr(aItensEnv[nI],2,10) - numero do envelope		        บฑฑ
ฑฑบ			 ณ Substr(aItensEnv[nI],15,6) - codigo do cliente do envelope บฑฑ
ฑฑบ			 ณ Substr(aItensEnv[nI],21,2) - loja do cliente do envelope   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                      
Function ExcPedEnv(aItensEnv)

Local _nI,cEnv,cCli,cLoja,cNum
Local aArea    := GetArea()
Local aAreaSC5 := SC5->(GetArea())
Local aAreaSC6 := SC6->(GetArea())
Local aAreaSC9 := SC9->(GetArea())

For _nI := 1 to Len(aItensEnv)
	
	cEnv := Substr(aItensEnv[_nI],2,10)
	cCli := Substr(aItensEnv[_nI],15,6)
	cLoja:= Substr(aItensEnv[_nI],21,2)
	
	//Verifica se existe pedido e ainda nao foi faturado
	DbSelectArea("SC6")
	DbOrderNickName("KEXSC61")
//	DbSetOrder(6)
	If MsSeek(xFilial("SC6")+cEnv+cCli+cLoja) .AND. Empty(SC6->C6_NOTA)

		cNum := SC6->C6_NUM
				
		//Apaga dados do cabecalho do pedido
		DbSelectArea("SC5")
		DbSetOrder(1)
		If MsSeek(xFilial("SC5")+cNum)
			RecLock("SC5",.F.)
			DbDelete()
			MsUnlock()
		EndIf

		//Apaga dados da liberacao do pedido
		DbSelectArea("SC9")
		DbSetOrder(2)
		If MsSeek(xFilial("SC9")+cCli+cLoja+cNum)
			While !SC9->(Eof()) .AND. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_CLIENTE == cCli .AND. ;
			SC9->C9_LOJA == cLoja .AND. SC9->C9_PEDIDO == cNum
		
         RecLock("SC9",.F.)
         DbDelete()
         MsUnlock()
         
			SC9->(DbSkip())
		
			End
		EndIf

		//Apaga itens do pedido				
		DbSelectArea("SC6")
		//Apaga dados dos itens do pedido
		While !SC6->(Eof()) .AND. SC6->C6_FILIAL == xFilial("SC6") .AND. SC6->C6_NUM == cNum .AND. ;
				SC6->C6_ENVELO == cEnv .AND. SC6->C6_CLI == cCli .AND. SC6->C6_LOJA == cLoja
			
			RecLock("SC6",.F.)
			DbDelete()
			MsUnlock()
			
			SC6->(DbSkip())
		End
		
	EndIf
	
Next _nI

RestArea(aAreaSC6)
RestArea(aAreaSC5)
RestArea(aAreaSC9)
RestArea(aArea)
		
Return
/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณ KMod11   ณ Autor ณ Erick Nori Barbosa	  ณ Data ณ	30/05/94ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Calculo do modulo 11 												  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ ExpL1 := KMod11(ExpC1,ExpN1,ExpN2)							     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = String para calcular o digito							  ณฑฑ
ฑฑณ			 ณ ExpN1 = Primeiro numero de multiplicacao do modulo 11 	  ณฑฑ
ฑฑณ			 ณ ExpN2 = Ultimo numero de multiplicacao do modulo 11)		  ณฑฑ
ฑฑณ			 ณ ExpC2 = Digito de verificacao (Retornado pela funcao) 	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Adaptacaoณ 26/06/02 - Ronaldo - Adaptado para calculo do digito da    ณฑฑ
ฑฑณ			 ณ utilizado na BelColor onde resto = 0 digito = 1 e se resto ณฑฑ
ฑฑณ			 ณ = 1 digito = 0.														  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Generico 																  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
/*/
Function KMod11(cStr,nMultIni,nMultFim)

Local i, nModulo := 0, cChar, nMult

nMultIni := Iif( nMultIni==Nil,2,nMultIni )
nMultFim := Iif( nMultFim==Nil,9,nMultFim )
nMult := nMultIni
cStr := AllTrim(cStr)

For i := Len(cStr) to 1 Step -1
	cChar := Substr(cStr,i,1)
	If isAlpha( cChar )
		Help(" ", 1, "ONLYNUM")
		Return .f.
	End
	nModulo += Val(cChar)*nMult
	nMult:= IIf(nMult==nMultfim,2,nMult+1)
Next

nRest := nModulo % 11

//nRest := IIf(nRest==0 .OR. nRest==1,0,11-nRest)

//No caso do DV da Belcolor se o resto for ZERO sera retornado 1 para o DV
//Caso o resto seja UM sera retornado 0 para o DV
nRest := IIf(nRest==0,1,IIf(nRest==1,0,11-nRest))

Return(Str(nRest,1))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKInverte  บAutor  ณ Ronaldo				  บ Data ณ  26/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para inverter o texto passado como parametro. Ex.:  บฑฑ  
ฑฑบ		    ณ texto enviado 'ABCDE' e retornado 'EDCBA'.					  บฑฑ  
ฑฑบ		    ณ Utilizado para inverter o envelope para calculo do DV.     บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cTexto - Texto que sera invertido.							     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                      
Function KInverte(cTexto)

Local cInv := ""
Local nI

For nI := Len(cTexto) to 1 Step - 1
	cInv := cInv + SubStr(cTexto,nI,1)
Next nI

Return(cInv)
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณUltStatus ณ Autor ณ Ronaldo					  ณ Data ณ 02/07/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณFuncao para verificar o ultimo status do envelope quando eleณฑฑ
ฑฑณ			 ณfor excluido da guia de remessa.									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณLOJA010													              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Function UltStatus(cChave)

Local cStatus := "R"
Local aArea   := GetArea()
Local aAreaPA5:= PA5->(GetArea())

DbSelectArea("PA5")
DbSetOrder(1)
If MsSeek(xFilial("PA5")+cChave)

	While !PA5->(Eof()) .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. ;
	PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cChave //.AND. !BOF()

		If PA5->PA5_STATUS == "E"
			DbSkip(-1)
			cStatus := PA5->PA5_STATUS
			Exit
		EndIf
      
		DbSelectArea("PA5")
		DbSkip()
						
	End

	//Retirado para buscar somente o primeiro status antes do envelope ter sido incluido
	//na guia de remessa

/*
	//Volta para buscar ultimo status antes da inclusao na guia de remessa
	DbSelectArea("PA5")
	DbSkip(-2)	

	//Se ja cancelou a baixa da guia volta mais um status
	If PA5->PA5_STATUS == "N" .AND. PA5->PA5_FILIAL == xFilial("PA5") .AND. PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cChave
		DbSkip(-2)		
	EndIf
	
	//Verifica no envelope o ultimo status	
	If PA5->PA5_FILIAL == xFilial("PA5") .AND. PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cChave
		cStatus := PA5->PA5_STATUS
	EndIf
*/
	
EndIf

RestArea(aAreaPA5)
RestArea(aArea)

Return(cStatus)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GravaPA5 บ Autor ณ Ronaldo Ricardo    บ Data ณ  12/07/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava alteracao da Situacao do Envelope no arquivo do 	  บฑฑ
ฑฑบ          ณ Historico do Envelope (PA5).                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GravaPA5(dDatPA5,cEnvPA5,cStPA5,cRespPA5,cCliPA5,cLojPA5,cFilPA5,cTimePA5)

Local aArea := GetArea()

cTimePA5 := IIF(cTimePA5 == Nil,Time(),cTimePA5)
 
dbSelectArea("PA5")
RecLock("PA5",.T.)
Replace PA5_FILIAL  With  cFilPA5
Replace PA5_DATA    With  dDatPA5
Replace PA5_ENVELO  With  cEnvPa5
Replace PA5_STATUS  With  cStPA5
Replace PA5_RESPON  With  cRespPA5
Replace PA5_CLIENT  With  cCliPA5
Replace PA5_LOJA    With  cLojPA5
If Len(TamSX3("PA5_HORA")) # 0
	Replace PA5->PA5_HORA With SubStr(cTimePA5,1,TamSX3("PA5_HORA")[1])
EndIf
MsUnlock()

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ KGATSLK  ณ Autor ณ Fabio Fongaro         ณ Data ณ 16/09/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Busca o codigo de barra para o produto                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Sigaloja 										   		           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KGATSLK()
     LOCAL _nSLKOrd   := SLK->(INDEXORD())
     LOCAL _nSLKRec   := SLK->(RECNO())
     LOCAL _cVarAtiva := READVAR()
     LOCAL _cBusca    := ""                            
     
     // Campos que necessitam verificar a quantidade informada no SLK
     LOCAL _nPosHead  := 0
     LOCAL _nQtde     := 0
     LOCAL _cQtde     := ""
     LOCAL _aQtde     := {{"PA2_PRODUT"  ,"PA2_QUANT","A" },;
                           {"PA8_PRODUT" ,"PA8_QTD"   ,"M" },;
                           {"PB5_CODPRO" ,"PB5_QUANT" ,"A" },;
                           {"C6_PRODUTO" ,"C6_QTDVEN" ,"A" },;
                           {"C7_PRODUTO" ,"C7_QUANT"  ,"A" },;
                           {"C1_PRODUTO" ,"C1_QUANT"  ,"A" },;
                           {"D3_COD"     ,"D3_QUANT"  ,"M" },;
                           {"D1_COD"     ,"D1_QUANT"  ,"A" },;
                           {"D2_COD"     ,"D2_QUANT"  ,"A" },;
                           {"C0_PRODUTO" ,"C0_QUANT"  ,"A" },;
                           {"CM_PRODUTO" ,"CM_QUANT"  ,"A" },;
                           {"CN_PRODUTO" ,"CN_QUANT"  ,"A" },;
                           {"LN_COD"     ,"LN_QUANT"  ,"M" },;
                           {"PE1_BRINDE" ,"PE1_QTBRIN","M" }}
                           
        
     //  Campos que terao os valids verificando esta funcao:
     //     PA2_PRODUT , PA8_PRODUT , PC4_PRODUT , B0_COD
     //     G1_COMP    , PB5_CODPRO , A5_PRODUTO , C6_PRODUTO
     //     C7_PRODUTO , C1_PRODUTO , D3_COD     , B7_COD
     //     B9_COD     , B2_COD     , D1_COD     , D2_COD 
     //     C0_PRODUTO , LN_COD     , PE1_BRINDE , BE_CODPRO
     
     _cBusca := &(_cVarAtiva)

     IF !SB1->(MsSeek(xFilial("SB1")+_cBusca))                     
     
        SLK->(DBSETORDER(1))
        IF SLK->(MsSeek(xFilial("SLK")+_cBusca))
           SB1->(MsSeek(xFilial("SB1")+SLK->LK_CODIGO))
           &_cVarAtiva := SLK->LK_CODIGO
           
           //Se o campo tiver relacao com qtde, ajustar a qtde
           _nQtde := ASCAN(_aQtde,{|x| AT(x[1],_cVarAtiva)<>0})
           IF _nQtde > 0
              _cQtde := _aQtde[_nQtde,2]
              
              IF     _aQtde[_nQtde,3] == "A" // Busca no ACOLS
                     _nPosHead  := aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == _cQtde})
                     aCols[n,_nPosHead] := SLK->LK_QUANT
                     
              ELSEIF _aQtde[_nQtde,3] == "M" // Busca na variavel de memoria
                     M->&_cQtde := SLK->LK_QUANT
                     
              ENDIF       
              
           ENDIF   
           
        ENDIF
     ENDIF
           
     SLK->(DBSETORDER(_nSLKOrd))
     SLK->(DBGOTO(_nSLKRec))
RETURN .T.                                            
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno	 ณ KEstNeg  ณ Autor ณ Ronaldo               ณ Data ณ 14/10/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Verifica o prametro MV_ESTNEG na venda rapida				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe	 ณ ExpL1 := KEstNeg(ExpC1,ExpC2,ExpC3,ExpC4,ExpN1)	   	     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Tes para pesquisar se atualiza estoque				  ณฑฑ
ฑฑณ			 ณ ExpC2 = Codigo do produto											  ณฑฑ
ฑฑณ			 ณ ExpC3 = Local - almoxarifado do produto						  ณฑฑ
ฑฑณ			 ณ ExpC4 = Descricao do produto										  ณฑฑ
ฑฑณ			 ณ ExpN1 = Quantidade do produto										  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Sigaloja 										   		           ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEstNeg(_cKTes,_cKTmpProd,_cKLocal,_cKDescrProd,_nKTQuant)

Local lRet := .T.
Local aArea := GetArea()
Local aAreaSF4 := SF4->(GetArea())
Local aAreaSB2 := SB2->(GetArea())
Local _nItVen  

If (GetMv("MV_ESTNEG") == "N")

	//Soma todos os itens iguais ja incluidos na venda
	For _nItVen := 1 To Len(aItensVenda)
		If Alltrim(aItensVenda[_nItVen,3]) == Alltrim(_cKTmpProd)
			_nKTQuant := _nKTQuant + aItensVenda[_nItVen,2]
		EndIf
	Next _nItVen
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+_cKTes)
	
	dbSelectArea("SB2")
	dbSetOrder(1)	
	MsSeek( xFilial("SB2") + _cKTmpProd + _cKLocal)
	
	If (Eof() .OR. SB2->B2_QATU < _nKTQuant) .AND. SF4->F4_ESTOQUE == "S"
	
	//Nao precisa da mensagem porque ja da a mensagem que esta no fonte do padrao.
//		Help(" ",1,"SEMSALDO")
//		MsgInfo( AllTrim(_cKTmpProd) + " - " + AllTrim(_cKDescrProd ),STR0063)

		lRet := .F.
		
	EndIf
EndIf

RestArea(aAreaSB2)
RestArea(aAreaSF4)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKNUMREG   บAutor  ณ Fabio Fongaro      บ Data ณ  10-22-02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Conta quantos registros existem em uma tabela, de acordo   บฑฑ
ฑฑบ          ณ com a condicao estabelecida. Se nao encontra a situacao    บฑฑ
ฑฑบ          ณ estabelecida, devolve o valor zero.                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ _cAlias => Alias da tabela                                 บฑฑ
ฑฑบ          ณ _nOrd   => Ordem de pesquisa                               บฑฑ
ฑฑบ          ณ _cPesq  => Chave de pesquisa                               บฑฑ
ฑฑบ          ณ _cCond  => Condicao de pesquisa                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function KNUMREG(_cAlias,_nOrd,_cPesq,_cCond)
     LOCAL _cAlias    := IIF(_cAlias==NIL,ALIAS(),_cAlias)
     LOCAL _nOrd      := IIF(_nOrd==NIL,(_cAlias)->(INDEXORD()),_nOrd)
     LOCAL _cPesq     := IIF(_cPesq==NIL,"",_cPesq)
     LOCAL _cCond     := IIF(_cCond==NIL,".T.",_cCond)
     LOCAL _aArea     := GETAREA()
     LOCAL _nCont     := 0
                                 
     DBSELECTAREA(_cAlias)
     DBSETORDER(_nOrd)
    
     IF EMPTY(_cPesq) // Nao tem pesquisa
        DBGOTOP()
     ELSE
        MsSeek(_cPesq,.T.) // Procura Chave
     ENDIF          
       
     WHILE !EOF() .AND. (&_cCond) // Efetua o While enquanto condicao verdadeira
           _nCont ++   
           DBSKIP()
     End
   
     RESTAREA(_aArea)
RETURN _nCont    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValRolo  บ Autor ณ Ronaldo            บ Data ณ  02/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida se o produto pode informa numero de Rolo, ou se o   บฑฑ
ฑฑบ			 ณ rolo nao esta fechado.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cTipo - "P"-valida produto,"R"-valida rolo, "A" - ambos    บฑฑ
ฑฑบ			 ณ cProd - Codigo do produto											  บฑฑ
ฑฑบ			 ณ cRolo - Numero do rolo												  บฑฑ
ฑฑบ			 ณ lMens - Exibe mensagem												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ValRolo(cTipo,cProd,cRolo,lMens)

Local lRet     := .F.

Local aArea    := GetArea()
Local aAreaSB1 := SB1->(GetArea())
Local aAreaPD7 := PD7->(GetArea())
Local nPosProd

If cTipo == "P" .OR. cTipo == "A"
	DbSelectArea("SB1")
	DbSetOrder(1)
	If MsSeek(xFilial("SB1")+cProd)
		If SB1->B1_PROD $ "SC"
			lRet := .T.
		ElseIf lMens
			MsgBox(STR0063+Alltrim(cProd)+STR0064,STR0049) 
					//"O produto " ### 	" nao permite informar numero do rolo." ### "Atencao"
			RestArea(aAreaSB1)
			RestArea(aArea)			
			Return(.F.)
		EndIf
	EndIf
EndIf
	
If cTipo == "R" .OR. cTipo == "A"
	DbSelectArea("PD7")
	DbSetOrder(1)
	If MsSeek(xFilial("PD7")+cRolo)
		If Empty(PD7->PD7_DTFECH)
			lRet := .T.
		ElseIf lMens
			MsgBox(STR0065+Alltrim(cRolo)+STR0066+CHR(13)+STR0067,STR0049)	 
					//"O rolo numero " ### " ja esta fechado" ### "Verifique!" ### "Atencao"
			RestArea(aAreaPD7)
			RestArea(aArea)			
			Return(.F.)
		EndIf
	Else
		MsgBox(STR0070+CHR(13)+STR0071,STR0049)
				//"Este rolo nao existe." ### "Informe um rolo valido!" ### "Atencao"
		RestArea(aAreaPD7)
		RestArea(aArea)							
		Return(.F.)	
	EndIf
EndIf

RestArea(aAreaPD7)
RestArea(aAreaSB1)
RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ InfRolo  บ Autor ณ Ronaldo            บ Data ณ  02/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tela para informar o numero do rolo						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ 															  บฑฑ
ฑฑบ			 ณ 															  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function InfRolo()
     LOCAL nOp      := 0								
     LOCAL lUsaRolo := GetNewPar("MV_KUSAROL",.F.)

     PRIVATE _cRolo := Space(10)

     IF lUsaRolo
        //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
        //ณ Criacao da Interface                                                ณ
        //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        @ 211,222 To 325,468 Dialog oRolo Title OemToAnsi(STR0068)	//"Dados do Rolo"
        @ 6,15 To 32,103

        @ 18,24 Say OemToAnsi(STR0069) Size 25,8		//"Numero :"
        @ 17,53 Get _cRolo F3 "K19" Size 39,10 Valid(Vazio() .OR. ValRolo("R",,_cRolo,.T.)) 

        @ 39,38 BmpButton Type 1 Action IF(ORL(_cRolo),(nOp := 1, oRolo:End()),)
        @ 39,68 BmpButton Type 2 Action IF(ORL(_cRolo),(nOp := 0, oRolo:End()),)

        Activate Dialog oRolo centered VALID ORL(_cRolo)
   
        If nOp == 0
           _cRolo := Space(10)
        EndIf
     EndIf
Return(_cRolo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณORL       บAutor  ณFabio Fongaro       บ Data ณ  02/28/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se eh obrigatorio o preenchimento do rolo         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ ORL(ExpN1)    							                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpN1 = Numero do Rolo                                     บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ                         ATUALIZACOES SOFRIDAS              			  บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ  Analista   ณ Data   ณ BOPS ณ          Motivo da Alteracao            บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบ Danilo Calilณ10.04.06ณ096354ณUtiliza rolo somente com especia "C"     บฑฑ
ฑฑฬอออออออออออออุออออออออฯออออออฯอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso          ณ AP5                                                     บฑฑ
ฑฑศอออออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ORL(_cRolo)

Local lObrRolo	:= SuperGetMV("MV_KOBROLO",,.F.) //Parametro para trabalhar com o conceito de Rolo.
Local _lRet		:= .T.							  //Retorno da funcao	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณUtiliza rolo com o produto esp้cie "C"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If	SB1->B1_PROD == "C"
	If lObrRolo .AND. (EMPTY(_cRolo) .OR. _cRolo==NIL .OR. !ValRolo("R",NIL,_cRolo,.T.))
		MsgBox(STR0072,STR0049) //"E obrigatorio o preenchimento do rolo utilizado"+"Atencao"
		_lRet := .F.
	Endif
Endif		
Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXAFUN   บAutor  ณMicrosiga           บ Data ณ  07/14/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KTRANSPRC(_nPrc,_cNatureza)
     Local _aArea   := GetArea()
     Local _cCus    := GetNewPar("MV_CUSTRAN","U") // Verifica se o custo e pelo SB2->B2_CM1 ("M") ou SB1->B1_UPRC ("U")
     Local _nSb0Rec := SB0->(RECNO())
     Local _nSb0Ord := SB0->(INDEXORD())
     
     If cPaisLoc == "BRA"
			If "TRANS" $ _cNatureza
				_nPrc := SB1->B1_UPRC
			EndIf        
     Else
     		If "TRANS" $ _cNatureza
     			If _cCus == "M"
     				_nPrc := SB2->B2_CM1
     			Elseif _cCus == "U"
     				_nPrc := SB1->B1_UPRC
     			EndIf
     		Else
     		   DbSelectArea("SB0")
     		   DbSetOrder(1)
     		   MsSeek(xFilial("SB0")+SB1->B1_COD)
     		   _nPrc := VerTab(2)
     		   If _nPrc > 0 .AND. Trim(FunName()) $ "MATA467N|MATA462N|MATA465N"
     		      MaFisAlt("IT_PRCUNI",_nPrc,Len(aCols))   
     		   ElseIf Trim(FunName()) == "MATA466N"   //Para NCP, naum deve buscar o preco de saida
     		      _nPrc  := 0
     		   EndIf
     		EndIf     		
     EndIf
     
     DBSELECTAREA("SB0")
     DBSETORDER(_nSb0Ord)
     DBGOTO(_nSb0Rec)
     RESTAREA(_aArea)
RETURN _nPrc     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	 ณ QuebraTxt   ณ Autor ณ Paulo Emidio de Barros ณ Data ณ06/11/2003ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Justifica um texto, devolvendo o mesmo em (n) linhas 		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPC1 = Texto 												  ณฑฑ
ฑฑณ			 ณ EXPN2 = Tamanho de cada linha a ser formatada				  ณฑฑ
ฑฑณ			 ณ EXPL3 = Se pula linha quando encontra ENTER no texto.		  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno	 ณ EXPA1 = Vetor com o Texto formatado por linhas				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Generico														  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/        
Function QuebraTXT(cString,nTamanho,lQuebra)
Local lContinua := .T.
Local aTexto    := {}
Local cTexto    := AllTrim(cString)
Local nBranco   := " "
Local cLinha    := ""
Local nLinha    := 0
Local nLetra    := 0
Local xQuebra   := CHR(13)+CHR(10)
Local nQuebra   := 0
Local lQuebra := .F.

While lContinua      
	If lQuebra
		While .T.
			nQuebra := At(xQuebra,cTexto)
			If nQuebra+Len(cLinha) < nTamanho .AND. nQuebra > 0
				cLinha += SubStr(cTexto,1,nQuebra-1)
			    cTexto := Stuff(cTexto,1,nQuebra+1,"")
		    	Aadd(aTexto,cLinha)
		   		cLinha := ""

	   	Else
		   		Exit	
			EndIf
		End
	EndIf 
	nBranco := At(" ",cTexto)
	If nBranco <= nTamanho
		If (Len(cLinha)+nBranco) <= nTamanho
			If nBranco > 0             
				cLinha += SubStr(cTexto,1,nBranco)
   			    cTexto := Stuff(cTexto,1,nBranco,"")
  			Else    
  				If Len(cLinha) > 0   
  					If Len(cLinha+cTexto) >= nTamanho
		   	       		Aadd(aTexto,cLinha)
				   		cLinha := ""
				   	EndIf	
  				EndIf
				cLinha += SubStr(cTexto,1,nTamanho)  
			    cTexto := Stuff(cTexto,1,nTamanho,"")
   	       		Aadd(aTexto,cLinha)
		   		cLinha := ""
			EndIf
   		Else     
   			Aadd(aTexto,cLinha)
   			cLinha := ""
   		EndIf    
   	Else     
   		cLinha += SubStr(cTexto,1,nBranco)    
   		//Descarrega a linha pendente, pois a string ultrapassa o tamanho maximo
   		If Len(cLinha) > 0
			Aadd(aTexto,cLinha)
			cLinha := ""
		EndIf	
		cLinha += SubStr(cTexto,1,nTamanho)
	    cTexto := Stuff(cTexto,1,nTamanho,"")
		Aadd(aTexto,cLinha)
		cLinha := ""
   	EndIf               

	If Len(cTexto) == 0
		lContinua := .F.	
	EndIf
End                     

For nLinha := 1 to Len(aTexto)-1     
	aTexto[nLinha] := AllTrim(aTexto[nLinha])
	
	If Len(aTexto[nLinha]) < nTamanho
		If At(" ",aTexto[nLinha]) == 0
			aTexto[nLinha] += Space(nTamanho-Len(aTexto[nLinha]))
		Else 
			nLetra := 0	
			While Len(aTexto[nLinha]) <= nTamanho 
				nLetra++
				If SubStr(aTexto[nLinha],nLetra,1) == " "
				   aTexto[nLinha] := Stuff(aTexto[nLinha],nLetra,0," ")
				   nLetra++
				EndIf		
	            If nLetra > nTamanho
	            	nLetra := 0
	            EndIf	            
			End
		EndIf
	EndIf
Next nLinha

If Len(aTexto) == 0
    aTexto := {" "}
EndIf

Return(aTexto)          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidHelp บAutor  ณMauricio Canalle    บ Data ณ  26/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o help dos parametros conforme a linguagem correnteฑฑ
ฑฑ             e o vetor enviado. Trata o texto para que seja justificado  ฑฑ
ฑฑ             com 39 posicoes.                                            ฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ValidHelp( aHelpPerg )
Local nI := 0
Local aHelp := {}              
   
For nI := 1 to Len(aHelpPerg)
    aHelp := QuebraTXT(aHelpPerg[nI,2], 39)  // justifica a string
                                                                     
    // atualiza conforme a linguagem corrente
	If Upper(Alltrim(__Language)) == "PORTUGUESE"
	   PutSX1Help(aHelpPerg[nI, 1], aHelp, "", "")
	   
	ElseIf Upper(Alltrim(__Language)) == "ENGLISH"
	   PutSX1Help(aHelpPerg[nI, 1], "", aHelp, "")
   
	ElseIf Upper(Alltrim(__Language)) == "SPANISH"
	   PutSX1Help(aHelpPerg[nI, 1], "", "", aHelp)
	Endif
	
	aHelp := {}      
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	 ณ ChkPswSup   ณ Autor ณFernando Machima        ณ Data ณ15/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Verifica se foi digitada a senha do Supervisor                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Senha digitada do Supervisor para verificacao    	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno	 ณ ExpL1 = Senha eh do Supervidor ou nao                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso		 ณ Generico														  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/        
Static Function ChkPswSup(cSenha)
Local cIDSup     //ID do supervidor do usuario corrente
Local cIDUsrDig  //ID do usuario da senha digitada

//Busca o ID do Supervisor do usuario corrente
PswOrder(1)
PswSeek(__cUserId)
cIDSup := PswRet()[1][11]

If !Empty(cIDSup)    
    //Busca o ID do usuario pela senha digitada
	PswOrder(3)
	If PswSeek(cSenha)
		cIDUsrDig := PswRet()[1][1]
		//Compara se o ID do supervisor do usuario corrente corresponde ao ID da senha digitada
		Return ( cIDUsrDig == cIDSup )
	EndIf
EndIf

Return .F.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBRWCNDPGp บAutor  ณMauricio Canalle    บ Data ณ  21/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca a descricao da condicao de pagamento NO SE4. Caso    eฑฑ
ฑฑ             retorne branco assume a string CN                           ฑฑ
ฑฑ             Funcao chamada no inicializador do browse na venda balcao   ฑฑ 
ฑฑ             campo L1_X_PAG                                              ฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BrwCndPg()
Local cRet := ""
Local aArea := GetArea()

cRet := E_Field("L1_CONDPG","E4_DESCRI",,.F.)

If Empty(cRet)
   cRet := "CN"
Endif

RestArea(aArea)
Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKAjustaDirบAutor  ณFabio Fongaro       บ Data ณ  01/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta o diretorio                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑณParametrosณ ExpC1 = Diretorio do Arquivo                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KAjustaDir(cDir)
Local cResp := "" 	//Armazena o diretorio

cDir  := AllTrim(cDir)

If !Empty(cDir)
	cResp := If(Left(cDir,1)<>"\",cDir+"\",cDir)
Else
	cResp := cDir
EndIf

Return cResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556Dir   บAutor  ณ Fabio Fongaro      บ Data ณ  06/27/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Traz os arquivos da pasta MV_KDIR556                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                
Function K556Dir()
Local aKDir556 := {}                                           	//Array que contem os arquivos definidos na pasta conforme MV_KDIR556
Local cKDir556 := KAjustaDir(SuperGetMV("MV_KDIR556",,""))  	//Pasta definida no parametro MV_KDIR556
Local cRecArq  := ""                                          	//Contem o endereco + nome do arquivo
Local cDirArq  := ""                                           	//Diretorio do Arquivo
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica existencia de arquivos na pasta definidaณ
//ณno parametro MV_KDIR556 e traz para a pasta       ณ
//ณ\RECEBER\                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(cKDir556)
	aKDir556 := Array(aDir(cKDir556+"*.*"))
	ADIR(cKDir556+"*.*",aKDir556)
			
	AEVAL(aKDir556,{|cArq| 	cDirArq := cKDir556+cArq 						,;
							cRecArq := "\RECEBER\"+cArq						,;
							 KConOut(STR0012 + cDirArq + STR0013 + cRecArq),;
							MontaDir("\RECEBER\")							,;
							__CopyFile(cDirArq,cRecArq) 					,;
							IIF(File(cRecArq),FErase(cDirArq),"")			})
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKSldCaixa บAutor  ณKelly Christine     บ Data ณ  20/04/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Especifico para Localizacao Chile. Retorno o Saldo atual doบฑฑ
ฑฑบ          ณ Caixa (Caixa + Agencia).                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS.                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ  
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMagh Moura  ณ14/09/05ณ085221ณMudan็a de Static Function para User Func-ณฑฑ
ฑฑณ            ณ        ณ      ณtion para aproveitar a mesma fun็ใo no ponณฑฑ
ฑฑณ            ณ        ณ      ณto de Entrada KEXF480.                   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KSldCaixa(cCodCaixa, cCodAgencia, dDataMov, cNumerario)

Local nCredito 	:=	0
Local nDebito		:=	0
Local nValorCaixa	:=	0 
Local cCaixa1
Local cAgencia1
   
If TYPE("cCaixa") <> "U"
   cCaixa1:= cCaixa
Else
   cCaixa1:= cCodCaixa
Endif
   
If TYPE("cAgencia") <> "U"
   cAgencia1:= cAgencia
Else
   cAgencia1:= cCodAgencia
Endif

   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Leitura do SE5 para considerar: Sangria, Troco e Movimenta”es banc rias.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SE5") 
dbSetOrder(1) // FILIAL+DATA+BANCO+AGENCIA+CONTA+NUMCHEQ 
dbGoTop()

MsSeek(xFilial("SE5")+DTOS(dDataMov)+cCodCaixa+cCodAgencia,.T.)

While !Eof() 	.AND. 	SE5->E5_FILIAL == xFilial("SE5") 	.AND. SE5->E5_DATA == dDataMov .AND.	;
								SE5->E5_BANCO  == cCaixa1 	.AND. SE5->E5_AGENCIA == cAgencia1
	

	If	AllTrim(E5_TIPO) <> AllTrim(cNumerario)
      IF Empty(SE5->E5_TIPODOC) .AND. E5_RECPAG=="R"  .AND. AllTrim(cNumerario) == GETMV("MV_SIMB1")
         // Deixa continuar pois se trata de recebimentos ou seja troco que entrou no 
         // caixa atraves da Movimentacao Bancaria desta forma sera considerado como dinheiro
      ELSE
		   dbSkip()
		   Loop
		Endif   
	Endif
	
	IF E5_SITUACA == "C" .OR. E5_TIPO == "ES"	//	Cancelado ou Estorno
		dbSkip()
		Loop
	Endif
	                     
	//Verifica se tem cancelamento para este titulo.
	If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
		dbSkip()
		Loop
	EndIf  
	
	If E5_TIPO $ MV_CRNEG .OR. SE5->E5_VENCTO > SE5->E5_DATA
		dbSkip()
		Loop
	Endif	
	
	IF E5_TIPODOC $ "DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL"  //Valores de Baixas
		dbSkip()
		Loop
	Endif                       
	
	
   
	// Entrada de Troco no Caixa
	If E5_TIPODOC == "TR" .AND. SE5->E5_TIPO == "TC" .AND. SE5->E5_RECPAG == "R"	// => Saldo inicial
		nCredito := nCredito + SE5->E5_VALOR
		
	ElseIf E5_TIPODOC == "VL" .OR. Empty(SE5->E5_TIPODOC)
		If E5_RECPAG 	== "P"
			nDebito := nDebito + SE5->E5_VALOR
		ElseIf E5_RECPAG	=="R"
			nCredito := nCredito + SE5->E5_VALOR
		Endif
		
	ElseIf E5_TIPODOC $ "SG/TR/TE" .AND. SE5->E5_RECPAG == "P"
		nDebito := nDebito + SE5->E5_VALOR

	ElseIf E5_TIPODOC $ "TR/TE"
		// O troco entrou como saldo inicial
		If E5_RECPAG == "R" .AND. SE5->E5_TIPO <> "TC"	
			nCredito := nCredito + SE5->E5_VALOR
		Endif

	ElseIf E5_TIPODOC $ "LJ"	//	Lancamentos referente a Vendas (SL1)
		If	E5_RECPAG == "R"
			nCredito := nCredito + SE5->E5_VALOR		
		ElseIf E5_RECPAG == "P"		
			nDebito := nDebito + SE5->E5_VALOR		
		Endif
		
	ElseIf E5_TIPODOC $ "CS"		//Considerar tipo CS (Sinal)
		If	E5_RECPAG == "R"
			nCredito := nCredito + SE5->E5_VALOR		
		ElseIf E5_RECPAG == "P"		
			nDebito := nDebito + SE5->E5_VALOR		
		Endif	
	EndIf

	dbSkip()

End

DbSelectArea("SE1") 
//dbSetOrder(20) // FILIAL+DATA+PORTADO+AGEDEP
DbOrderNickName("KEXSE16")			
dbGoTop()

MsSeek(xFilial("SE1")+DTOS(dDataMov)+cCodCaixa+cCodAgencia,.T.)

While !Eof() 	.AND. 	SE1->E1_FILIAL == xFilial("SE1") 	.AND. SE1->E1_EMISSAO == dDataMov .AND.	;
								SE1->E1_PORTADO == cCaixa1 .AND. SE1->E1_AGEDEP == cAgencia1

	If	AllTrim(E1_TIPO) <> AllTrim(cNumerario)	//	Filtra Numerario
		dbSkip()
		Loop
	Endif

	//	O Titulo ja foi Baixado, gerou SE5, ja visto anteriormente
	If	SE1->E1_SALDO == 0	
		dbSkip()
		Loop
	Endif

	If cPaisLoc == "BRA"
   	nCredito	:=	nCredito	+	SE1->E1_VLRREAL
   Else
	   //Parโmetros da Funcao xMoeda(nVMo  - Valor na moeda origem.  ,
      //                            nMo   - N๚mero da moeda origem. ,
      //                            nMd   - N๚mero da moeda destino.,
      //                            dData - Data para conversใo.    ,
      //                            nDec  - N๚mero de decimais.     )
      //Se nใo informado, assume-se 2 casas deci-mais.
    	nCredito	:=	nCredito	+	xMoeda( SE1->E1_VLRREAL  , 1 ,  SE1->E1_MOEDA ,dDataBase,2)
   Endif 
   
	dbSkip()

End
      
nValorCaixa	:=	nCredito - nDebito

Return(nValorCaixa)

