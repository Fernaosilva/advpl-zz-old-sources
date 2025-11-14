#INCLUDE "MATR325.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MATR325  º Autor ³ 	Vendas Clientes  º Data ³  19/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Historico de alteracoes de preco.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Totvs - Protheus                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MATR325()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPerg			:= "MATR325"    // Variavel utilizada para a exibicao das perguntas.
Local cDesc1        := STR0001      // Variavel para primeira linha de descriçao  //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := STR0002      // Variavel para segunda linha de descriçao   //"de histórico de alterações de preços."
Local cDesc3        := ""           // Variavel para terceira linha de descriçao
Local cPict         := ""
Local cTitulo      	:= STR0003      // Titulo do relatorio   //"Relatório de Histórico de Alterações de Preço"

Local nLin         	:= 80           // Tamanho maximo de linhas em um relatorio

Local cCabec1      	:= STR0004      // Cabecalho 1   //"  Grupo/Filiais   Data Alteracao     Hora Alteracao      Pre-Tabela       Grupo         Descricao 		Cod.Produto      Descricao             	Preço Vigente(alteração)        Preço Estabelecido      "
Local cCabec2      	:= ""           // Cabecalho 2
Local aOrd 			:= {}           // Variavel utilizada pela funcao setprint
Local nCount1 		:= 0			// Variavel utilizada para laco no For
Local nCount2 		:= 0			// Variavel utilizada para laco no For
Local nCount3 		:= 0            // Variavel utilizada para laco no For
Local nLen    		:= 0            // Variavel utilizada para armazenar quantidade de itens de uma query
Local cAliasQry						// Variavel utilizada para guardar o nome da area que ira armazenar resultado de query
Local cAliasQry1					// Variavel utilizada para guardar o nome da area que ira armazenar resultado de query
      
Local cString   	:= ""           // Variavel utilizada pela funcao setprint
Local aAcvItens     := {}           // Array que contera itens filtrados na tabela ACV
Local aAcuCateg     := {}			// Array que contera itens filtrados na tabela ACU

Local cSAXQry                       // Variavel utilizada para guardar o nome da area que ira armazenar resultado de query
Local lEnd          := .F.			// Variavel utilizada pela funcao setprint
Local lAbortPrint 	:= .F.			// Variavel utilizada pela funcao setprint
Local limite      	:= 130			// Variavel utilizada pela funcao setprint
Local tamanho     	:= "G"          // Tamanho definido pela folha de impressao
Local nomeprog    	:= "MATR325"    // Nome do programa para impressao no cabecalho
Local nTipo       	:= 18			// Variavel utilizada pela funcao setprint

Private nLastKey    := 0			// Variavel utilizada pela funcao setprint
Private wnrel      	:= "MATR325"    // Nome do arquivo usado para impressao em disco
Private cbtxt       := Space(10)    // Variavel utilizada pela funcao cabec
Private cbcont      := 00		    // Variavel utilizada pela funcao cabec
Private CONTFL      := 01           // Variavel utilizada pela funcao cabec
Private m_pag       := 01           // Variavel utilizada pela funcao cabec

Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}  // Variavel utilizada pela funcao setprint

AjustaSx1()

While .T.
	If !PERGUNTE("MATR325",.T.)
		msginfo(STR0005) 				//"Impressão abortada."
		Return .F.
	Endif
	
	If !empty(MV_PAR02) .and. !empty(MV_PAR03)
		msginfo(STR0010,STR0011) //"Informe apenas Categoria ou Produto nos filtros."###"Efetue novo acesso"
	Else
		Exit
	Endif
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

If !empty(MV_PAR02) .and. empty(MV_PAR03)
	cAliasQry:= GetNextAlias()
	// informou categoria e nao o produto
	cQry := " 	SELECT ACU.ACU_FILIAL, ACU.ACU_COD, ACU.ACU_DESC, ACU.ACU_CODPAI
	cQry += " 	FROM "+RetSqlName("ACU")+" ACU WHERE ACU.D_E_L_E_T_ = ' '
	cQry += " 	AND (ACU.ACU_COD = '"+alltrim(MV_PAR02)+"' OR ACU.ACU_CODPAI = '"+alltrim(MV_PAR02)+"')
	
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), cAliasQry, .F., .T.)
	
	(cAliasQry)->(dbgotop())
	
	While (cAliasQry)->(!eof())
		Aadd(aAcuCateg,{(cAliasQry)->ACU_COD,(cAliasQry)->ACU_DESC})
		(cAliasQry)->(dbskip())
	EndDo
	
	If select((cAliasQry)) > 0
		(cAliasQry)->(DbCloseArea())
	Endif
	
	While nLen <> Len(aAcuCateg)
		
		nLen := Len(aAcuCateg)
		
		For nCount1 := 1 To nLen
			
			If Select((cAliasQry)) > 0
				(cAliasQry)->(dbclosearea())
			Endif
			
			cAliasQry:= GetNextAlias()
			
			cQry := " 	SELECT ACU.ACU_FILIAL, ACU.ACU_COD, ACU.ACU_DESC, ACU.ACU_CODPAI
			cQry += " 	FROM "+RetSqlName("ACU")+" ACU WHERE ACU.D_E_L_E_T_ = ' '
			cQry += " 	AND ACU.ACU_CODPAI = '"+alltrim(aAcuCateg[nCount1][1])+"'
			
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), cAliasQry, .F., .T.)
			
			While (cAliasQry)->(!eof())
				If !(nT := ascan(aAcuCateg,{|x| x[1]=(cAliasQry)->ACU_COD})) > 0
					Aadd(aAcuCateg,{(cAliasQry)->ACU_COD,(cAliasQry)->ACU_DESC})
				Endif
				(cAliasQry)->(dbskip())
			Enddo
			
		Next nCount1
	Enddo
	
	For nCount2 := 1 To Len(aAcuCateg)
		
		cAliasQry1:= GetNextAlias()
		
		cQry := " 	SELECT ACV.ACV_FILIAL, ACV.ACV_CATEGO, "
		cQry += " 	ACV.ACV_GRUPO, ACV.ACV_CODPRO, ACV.ACV_REFGRD FROM "+RetSqlName("ACV")+" ACV "
		cQry += " 	WHERE ACV.D_E_L_E_T_ = ' ' AND ACV.ACV_CATEGO = '"+alltrim(aAcuCateg[nCount2][1])+"'"
		
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), cAliasQry1, .F., .T.)
		
		(cAliasQry1)->(dbgotop())
		While (cAliasQry1)->(!eof())
			If !(nT := ascan(aAcuCateg,{|x| x[1]=(cAliasQry1)->ACV_CODPRO})) > 0
				Aadd(aAcvItens,{(cAliasQry1)->ACV_CODPRO,(cAliasQry1)->ACV_CATEGO})
			Endif
			(cAliasQry1)->(dbskip())
		Enddo
		
		If Select((cAliasQry1)) > 0
			(cAliasQry1)->(DbCloseArea())
		Endif
		
	Next nCount2

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cSAXQry := GetNextAlias()

cQry := " SELECT SAX.AX_FILIAL AXFILIAL , SAX.AX_CODIGO AXCODIGO, SAX.AX_DESCRI AXDESCRICAO, SAX.AX_DATAINI AXDATAINI, "
cQry += " AX_HORAINI AXHORAINI, AX_GRUPFIL AXGRUPFIL, SAX.AX_ATIVO AXATIVO, "
cQry += " SAY.AY_FILIAL AYFILIAL, SAY.AY_CODIGO AYCODIGO, SAY.AY_ITEM AYITEM, SAY.AY_PRODUTO AYPRODUTO, SAY.AY_PRCATU AYPRCATU, "
cQry += " SAY.AY_PRCSUG AYPRCSUG "
cQry += " FROM "+RetSqlName("SAX")+" SAX, "+RetSqlName("SAY")+" SAY "
cQry += " WHERE SAX.AX_FILIAL = SAY.AY_FILIAL AND SAX.AX_CODIGO = SAY.AY_CODIGO AND "

If !empty(MV_PAR01)
	cQry += " SAX.AX_GRUPFIL = '" + alltrim(MV_PAR01) + "' AND "
Endif

If !empty(MV_PAR03)
	cQry += " SAY.AY_PRODUTO = '" + alltrim(MV_PAR03) + "' AND "
ElseIf Len(aAcvItens) > 0
	cQry += " ( "
	For nCount3:=1 To Len(aAcvItens)
		cQry += " SAY.AY_PRODUTO = '" + alltrim(aAcvItens[nCount3][1]) + "'"
		If nCount3 < Len(aAcvItens)
			cQry += " OR "
		Endif
	Next nCount3
	cQry += " ) AND "
Endif

If !empty(MV_PAR04)
	cQry += " SAX.AX_DATAINI = "+DTOS(MV_PAR04)+" AND "
Endif

cQry += " SAX.D_E_L_E_T_ <> '*' AND  SAY.D_E_L_E_T_ <> '*'"

cQry += " ORDER BY SAX.AX_GRUPFIL, SAX.AX_FILIAL, SAX.AX_DATAINI, SAX.AX_HORAINI, SAX.AX_CODIGO "

dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), cSAXQry, .F., .T.) 

RptStatus({|| RunReport(cCabec1,cCabec2,cTitulo,nLin,cSAXQry,NomeProg,Tamanho,nTipo,aAcvItens,aAcuCateg) })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³  	Vendas Clientes  º Data ³  22/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus - Totvs                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(cCabec1,cCabec2,cTitulo,nLin,cSAXQry,NomeProg,Tamanho,nTipo,aAcvItens,aAcuCateg)

Local nCount := 0         // Variavel utilizada no contador For
Local lRetCat := .F.      // Variavel que verifica se foi encontrada Categoria do Produto

SetRegua(RecCount())

(cSAXQry)->(dbGoTop())

If (cSAXQry)->(eof())
	msginfo(STR0006) //"Filtro não realizado, verifique parâmetros."
	
	If select((cSAXQry)) > 0
		(cSAXQry)->(DbCloseArea())
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza a execucao do relatorio...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SET DEVICE TO SCREEN
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se impressao em disco, chama o gerenciador de impressao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
	
	Return .F.
Endif

While !(cSAXQry)->(eof())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@nLin,00 PSAY STR0007 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		nLin:= Cabec(cTitulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)
		nLin+=2
	Endif
	
	
	@nLin,04 PSAY (cSAXQry)->AXGRUPFIL
	
	@nLin,22 PSAY substr((cSAXQry)->AXDATAINI,7,2)+"/"+substr((cSAXQry)->AXDATAINI,5,2)+"/"+substr((cSAXQry)->AXDATAINI,1,4)
	
	@nLin,40 PSAY (cSAXQry)->AXHORAINI
	
	@nLin,60 PSAY (cSAXQry)->AXCODIGO
	
	If !empty(MV_PAR02)
		For nCount:= 1 To Len(aAcvItens)
			if (cSAXQry)->AYPRODUTO == aAcvItens[nCount][1]
				dbselectarea("ACU")
				dbsetorder(1)
				If dbseek(xFilial("ACU")+aAcvItens[nCount][2])
					@nLin,74 PSAY alltrim(ACU->ACU_COD)
					@nLin,88 PSAY substr(alltrim(ACU->ACU_DESC),1,20)
					lRetCat := .F.
					Exit
				Endif
			Endif
		Next i
	Else
		dbselectarea("ACV")
		dbsetorder(5)
		If dbseek(xFilial("ACV")+(cSAXQry)->AYPRODUTO)
			dbselectarea("ACU")
			dbsetorder(1)
			If dbseek(xFilial("ACU")+ACV->ACV_CATEGO)
				@nLin,74 PSAY alltrim(ACU->ACU_COD)
				@nLin,88 PSAY substr(alltrim(ACU->ACU_DESC),1,20)
				lRetCat := .F.
			Endif
		Endif
	Endif
	
	If lRetCat
		@nLin,88 PSAY STR0008 //"Não localizado."
		lRetCat := .T.
	Endif
	
	@nLin,115 PSAY (cSAXQry)->AYPRODUTO
	
	@nLin,132 PSAY POSICIONE("SB1", 1,XFILIAL("SB1") + (cSAXQry)->AYPRODUTO,"B1_DESC")
	
	@nLin,166 PSAY STR0009+alltrim(TransForm((cSAXQry)->AYPRCATU,PesqPict("SAY","AY_PRCATU")) ) //"R$ "
	
	@nLin,196 PSAY STR0009+alltrim(TransForm((cSAXQry)->AYPRCSUG,PesqPict("SAY","AY_PRCSUG")) ) //"R$ "
	
	nLin++
	
	(cSAXQry)->(dbSkip())
Enddo

If select((cSAXQry)) > 0
	(cSAXQry)->(DbCloseArea())
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³AJUSTASX1 º Autor ³  	Vendas Clientes  º Data ³  18/04/13 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao de ajuste de parâmetros					              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Protheus - Totvs                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1()
Local aHelpPor	:={}
Local aHelpEng	:={}
Local aHelpSpa	:={}

dbSelectArea("SX1")
SX1->(dbSetOrder(1))		//X1_GRUPO+X1_ORDEM
If SX1->(dbSeek(Padr("MATR325",Len(SX1->X1_GRUPO))+"03")) .And. SX1->X1_TAMANHO <> TamSX3("B1_COD")[1]
	RecLock("SX1", .F.)
	SX1->X1_TAMANHO := TamSX3("B1_COD")[1]
	SX1->(MsUnlock())
EndIf	

If SX1->(dbSeek(Padr("MATR325",Len(SX1->X1_GRUPO))+"04")) .And. AllTrim(SX1->X1_HELP) <> ".MATR325004"
	Aadd(aHelpPor,"Data de vigência." )
	Aadd(aHelpEng,"Validity date." )
	Aadd(aHelpSpa,"Fecha de Vigencia." )
		
	PutHelp("P.MATR325"+"004",aHelpPor,aHelpEng,aHelpSpa,.T.)
	RecLock("SX1", .F.)
		SX1->X1_HELP := ".MATR325004"
	SX1->(MsUnlock())
EndIf	

Return