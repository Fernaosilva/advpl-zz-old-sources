#INCLUDE "rwmake.ch"  
#INCLUDE "KEXA770.CH"

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³KEXA770   ºAutor  ³Sergio Morilo       º Data ³  27/06/01   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³ Cria pedidos de compra para itens que estao com estoque    º±±
//±±º          ³ minimo atingido, efetuando a compra ate o estoque maximo.  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ KRMS                                                       º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Function Kexa770()

Private cAlias,nIndex,nRec,aStru,aCampos
Private cArqC7,cArqtrab,nQtdpro,cNumSC7,cTitulo
Private nQtdPed,cProAnt,sAlias,cPerg,aRegs,nI
Private nJ,cDescri,oDlg1,oDlg2,nValPro
Private dDtEmi,dDtEntr,cFrete,cCondP,cFornec
Private cIPI,cK80Contat,cLojaF,lCriou,lMarcado
Private oBrow1,oValor,cFilEnt,lAchou
Private nQtdProd,nOpcA

Private aSays    := {}
Private aButtons := {}
Private aImpPC   := {}

// Guardando variaveis de ambiente
cAlias 	:= Alias()
nIndex 	:= IndexOrd()
nRec   	:= RecNo()
cPerg  	:= "KXA770"
nOpcA    := 0

Pergunte(cPerg,.F.)

// Chamada do processamento

AAdd(aSays,STR0001) // "Esta rotina ira gerar pedidos de compra para os produtos"
AAdd(aSays,STR0002) // "que estiverem com o estoque inferior ao estoque minimo"
AAdd(aSays,STR0003) // "informado. Sera usado o estoque maximo para reposicao."

AAdd(aButtons,{ 5,.T.,{|o| Pergunte(cPerg,.T.) }} )
AAdd(aButtons,{ 1,.T.,{|o| nOpca:= 1, o:oWnd:End() }} )
AAdd(aButtons,{ 2,.T.,{|o| o:oWnd:End() }} )

FormBatch(STR0000,aSays,aButtons,,190,395 )  // "Reposicao de estoques"
   
If nOpcA == 1
   Processa({|| OkProc()}, STR0004) // "Verificando os produtos a repor..."
Endif

// Restaurando ambiente
DbSelectArea(cAlias)
DbSetOrder(nIndex)
DbGoTo(nRec)

Return

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Fun‡…o    ³OkProc    ³ Autor ³ Sergio Morilo         ³ Data ³ 27/06/01 ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡…o ³ Reposicao - leitura dos dados do SB2 e geracao de TRB      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ KRMS                                                       ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function OkProc()

Local nMoedaPict  := 1
Local nDecimais   := MsDecimais(nMoedaPict)

// Montagem de arquivo de trabalho para armazenamento dos saldos
aStru    := {}
aCampos  := {}
// Contadores / Armazenadores
nQtdPro  := 0
nQtdPed  := 0
cProAnt  := CriaVar("C7_PRODUTO",.F.)
cDescri  := CriaVar("C7_DESCRI",.F.)

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SC7")
aStru  :={}
cTitulo:= ""
While !Eof() .And. (X3_ARQUIVO == "SC7")
	If  cNivel >= X3_NIVEL
		If Len(TRIM(X3_CAMPO))>10
			cTitulo := Substr(TRIM(X3_CAMPO),1,10)
		Else
			cTitulo := TRIM(X3_CAMPO)
		EndIf
		AAdd(aStru,{cTitulo, X3_TIPO, X3_TAMANHO, X3_DECIMAL} )
	Endif
	DbSkip()
End

cArqC7 := CriaTrab(aStru,.T.)            
cArqInd := CriaTrab(Nil, .F.)
DbUseArea(.T.,, cArqC7, "TRB", .F., .F.)
IndRegua("TRB", cArqInd, "C7_PRODUTO",,"",STR0006)  // "Ordenando registros..."

// processa o B2, para buscar filiais usadas
dbSelectArea("SB2")
dbSetOrder(1)
dbSeek(MV_PAR01,.T.)              // posiciona no primeiro registro da filial
ProcRegua(Reccount())

While !EOF()
   IncProc()
   
   If SB2->B2_FILIAL > MV_PAR02    // filial ate
      Exit
   EndIf
   
   If SB2->B2_COD < MV_PAR03 .Or. SB2->B2_COD > MV_PAR04
      dbSkip()
      Loop
   EndIf
   
   cChavePesq := KxRetFil("SB1","SB2->B2_FILIAL") + "+SB2->B2_COD"
   
   dbSelectArea("SB1")
   dbSetOrder(1)
   If !dbSeek(&cChavePesq)
      dbSelectArea("SB2")
      dbSkip()
      Loop
   EndIf
   
   dbSelectArea("SB2")
   If SB1->B1_GRUPO < MV_PAR05 .Or. SB1->B1_GRUPO > MV_PAR06
      dbSkip()
      Loop
   EndIf
   
   If SB1->B1_PROC < MV_PAR07 .Or. SB1->B1_PROC > MV_PAR08
      dbSkip()
      Loop
   EndIf
   
   If SB2->B2_ESTMIN == 0 .And. MV_PAR09 == 2
      // o estoque minimo eh zero e o parametro pede para nao considerar esses itens
      //
      dbSkip()
      Loop
   EndIf
                 
   nQtdProd := 0
   If SB2->B2_ESTMIN >= SB2->B2_QATU
      //
      // item deve ser comprado
      //
      nQtdProd := SB2->B2_ESTMAX - IIf(SB2->B2_QATU < 0, 0, SB2->B2_QATU)
      nQtdProd -= PedPend(KxRetFil("SC7","SB2->B2_FILIAL")+"+SB2->B2_COD")   // verifica ped. pendente do item
   Else
      dbSelectArea("SB2")
      dbSkip()
      Loop
   EndIf
   
   If nQtdProd <= 0       // nao tem pendencia a comprar
      dbSelectArea("SB2")
      dbSkip()
      Loop
   EndIf
   
   cChavePesq := KxRetFil("SG1", "SB2->B2_FILIAL") + "+SB2->B2_COD"
   
	DbSelectArea("SG1")
	DbSetOrder(1)
	If !DbSeek(&cChavePesq)  // Produto SEM estrutura
		SemEstru(nQtdProd)   // Produtos diferentes, acrescenta o produto e a quantidade a ser comprada no array
	Else                     // Produto COM estrutura
		ComEstru(nQtdProd)   // Produtos diferentes, acrescenta o produto e a quantidade a ser comprada no array
	EndIf
   
   dbSelectArea("SB2")
   dbSkip()
End

nValPro := 0

// Deletando os registros com quantidade igual ou menor que zero
DbSelectArea("TRB")
DbGoTop()
While !Eof()
	If TRB->C7_QUANT <= 0
		RecLock("TRB",.F.)
		DbDelete()
		MsUnlock()
	Else
		nValPro := nValPro + TRB->C7_TOTAL
	EndIf
	DbSkip()
End

DbSelectArea("TRB")
DbGoTop()
cNumSC7 := CriaVar("C7_NUM",.F.)
dDtEmi  := dDataBase
dDtEntr := dDataBase
cFornec := CriaVar("C7_FORNECE",.T.)
cFrete  := CriaVar("C7_TPFRETE",.F.)
cLojaF  := CriaVar("C7_LOJA",.T.)
cCondP  := Space(3)
cK80Contat:= Space(15)
cFilEnt := CriaVar("C7_FILENT",.T.)
cIPI    := Space(1)
lCriou  := .F.
If !Eof()
	// Montando o browse
	AADD(aCampos,{"C7_OK","  ",,"2","0"})
	AADD(aCampos,{"C7_PRODUTO",STR0010,,"6","0"})   // "Cod.Prod."
	AADD(aCampos,{"C7_DESCRI",STR0011,,"30","0"})   // "Descricao"
	AADD(aCampos,{"C7_QUANT",STR0012,"@E 999,999.99","10","2"})  // "Quant."
	AADD(aCampos,{"C7_PRECO",STR0013,PesqPict("SC7","C7_PRECO",10,nMoedaPict),"10","2"})  // "Pr.Unit."  //"@E 999,999.99"
	AADD(aCampos,{"C7_TOTAL",STR0014,PesqPict("SC7","C7_TOTAL",16,nMoedaPict),"16","2"}) // "Total"  //"@E 9,999,999,999.99"

	@ 100,185 To  517,865 Dialog oDlg2 Title OemToAnsi(STR0015)  // "Pedidos de Compra por Est. Minimo"
	@ 002,005 To  057,285
	@ 025,007 Say OemToAnsi(STR0017) Size 20,10  // "Contato"
	@ 010,007 Say OemToAnsi(STR0018) Size 20,10  // "Emissao"
	@ 010,095 Say OemToAnsi(STR0019) Size 27,10  // "Fornecedor"
	@ 010,177 Say OemToAnsi(STR0020) Size  7,10  // "Lj"
	@ 025,115 Say OemToAnsi(STR0021) Size 16,15  // "Fil.Entr."
	If cPaisLoc == "BRA"
	   @ 025,152 Say OemToAnsi(STR0022) Size 20,10  // "Calc.IPI"
	EndIf   
	@ 025,205 Say OemToAnsi(STR0023) Size 17,15  // "Dt.Entr."
	@ 040,007 Say OemToAnsi(STR0024) Size 12,10  // "Frete"
	@ 040,050 Say OemToAnsi(STR0025) Size 30,10  // "Cond.Pagto."
	@ 010,032 Get dDtEmi   Size 50,10 VALID(NaoVazio())
	@ 010,130 Get cFornec  Size 40,10 F3 "FOR" VALID(NaoVazio() .and. ExistCpo("SA2",cFornec)) Object oFornec
	@ 010,185 Get cLojaF   Size 12,10 VALID(NaoVazio() .and. ExistCpo("SA2",cFornec+cLojaF)) Object oLojaF
	@ 025,032 Get cK80Contat Size 75,10 PICTURE "@!"
	@ 025,135 Get cFilEnt  Size 12,10 VALID(NaoVazio() .and. A120FilEnt(cFilEnt))
	If cPaisLoc == "BRA"
	   @ 025,175 Get cIPI     Size 10,10 VALID(cIPI$"BL" .and. NaoVazio())PICTURE("@!")
	EndIf   
	@ 025,227 Get dDtEntr  Size 50,10 VALID(NaoVazio())
	@ 040,032 Get cFrete   Size 10,10 VALID(NaoVazio() .and. cFrete$"CF") PICTURE("@!")
	@ 040,082 Get cCondP   Size 25,10 F3 "SE4" VALID(NaoVazio().AND. ExistCpo("SE4",cCondP)) Object oCondP
	@ 062,005 To  180,335  BROWSE "TRB" Fields aCampos Mark "C7_OK" Object oBrow1
	@ 190,180 Say OemToAnsi(STR0050)   // "Total do Pedido"
	@ 190,230 Say Str(nValPro,12,nDecimais) Object oValor
	@ 013,300 BMPBUTTON TYPE 1  Action If(VldItens(),Grava(),)
	@ 040,300 BMPBUTTON TYPE 2  Action Close(oDlg2)
	oBrow1:bMark:= {|| IIF(Marked("C7_OK"),nValPro := nValPro + C7_TOTAL,nValPro := nValPro - C7_TOTAL),ObjectMethod(oValor,"SetText(Str(nValPro,12,2))")}
	Activate Dialog oDlg2 Centered
Else
	MsgBox(STR0051,STR0052,"INFO") // "Nao ha itens a serem comprados no momento." "Sem Itens"
EndIf

If lCriou    
	cNumSC7 := SC7->C7_NUM
	MsgBox(STR0053+cNumSC7+STR0054,STR0055,"INFO")  // "Criado o pedido de compras n. " ". Verifique o mesmo nas rotinas apropriadas..." "Pedido de Compras"
Else      
	MsgBox(STR0056,STR0055,"ALERT")  // "Nenhum produto foi selecionado. O pedido nao foi criado." "Pedido de Compras"
EndIf  

DbSelectArea("TRB")// Limpando os arquivos de trabalho
DbCloseArea()
Ferase(cArqC7)
Ferase(cArqInd)

Return
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³SemEstru  ºAutor  ³Sergio Morilo       º Data ³  27/06/01   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³ Cria registro no arq de trabalho p/ produtos sem estrutura º±±
//±±º          ³                                                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ KRMS                                                       º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function SemEstru(nQtdProd)

	DbSelectArea("TRB")
	If dbSeek(SB2->B2_COD)
		RecLock("TRB",.F.)
		TRB->C7_QUANT += nQtdProd
		TRB->C7_TOTAL := TRB->C7_QUANT * TRB->C7_PRECO
		MsUnlock()
	Else
		RecLock("TRB",.T.)
		TRB->C7_PRODUTO := SB2->B2_COD
		TRB->C7_DESCRI  := SB1->B1_DESC
		TRB->C7_QUANT   := nQtdProd
		TRB->C7_PRECO   := IIf(SB1->B1_UPRC==0,SB2->B2_CM1,SB1->B1_UPRC)
		TRB->C7_TOTAL   := TRB->C7_QUANT * TRB->C7_PRECO
		MsUnlock()
	EndIf
Return
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³ComEstru  ºAutor  ³Sergio Morilo       º Data ³  27/06/01   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³ Cria registros no arquivo de trabalho para produtos com    º±±
//±±º          ³ estrutura                                                  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ KRMS                                                       º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function ComEstru(nQtdProd)
   Local nRecSB2 := 0
   
   dbSelectArea("SB2")
   nRecSB2 := Recno()
                      
   dbSelectArea("SG1")
	While SG1->G1_COD == SB2->B2_COD .and. !Eof()
	   cChavePesq := KxRetFil("SB1","SB2->B2_FILIAL") + "+SG1->G1_COMP"
	   
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(&cChavePesq)
		
		dbSelectArea("SB2")
		dbSeek(xFilial("SB2") + SG1->G1_COMP)
		
		DbSelectArea("TRB")
		If dbSeek(SG1->G1_COMP)
			RecLock("TRB",.F.)
			TRB->C7_QUANT += nQtdProd * SG1->G1_QUANT
  			TRB->C7_TOTAL := TRB->C7_QUANT * TRB->C7_PRECO
			MsUnlock()
		Else
			RecLock("TRB",.T.)
			TRB->C7_PRODUTO := SG1->G1_COMP
			TRB->C7_DESCRI  := SB1->B1_DESC
			TRB->C7_QUANT   := nQtdProd * SG1->G1_QUANT
			TRB->C7_PRECO   := IIf(SB1->B1_UPRC==0,SB2->B2_CM1,SB1->B1_UPRC)
  			TRB->C7_TOTAL   := TRB->C7_QUANT * TRB->C7_PRECO
			MsUnlock()
		EndIf
		DbSelectArea("SG1")
		DbSkip()
	End
	
	dbSelectArea("SB2")
	dbGoTo(nRecSB2)
Return

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºFuncao    ³VldItens  ºAutor  ³ Cesar Valadao      º Data ³ 07/09/2005  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³ Valida os itens a serem gravados no SC7                    º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ KRMS                                                       º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function VldItens(aCab)
Local lRet		:= .F.									// Retorno da funcao
Local cCampos	:= ""									// Variavel com o nome dos campos que nao foram preenchidos
Local aAreaVld	:= GetArea()							// Salva a area corrente

dbSelectArea("TRB")
dbGoTop()
While !EOF()
	If Marked("C7_OK")
		If TRB->C7_PRECO == 0
			cCampos	+= Chr(10)+AllTrim(TRB->C7_PRODUTO)+" - "+AllTrim(TRB->C7_DESCRI)
		EndIf
	EndIf
	dbSkip()
End
If Empty(cCampos)
	lRet := .T.
Else
	//"Atenção", "Os seguintes produtos não possuem preço unitário cadastrado:" ### "Verifique os campos B1_UPRC e B2_CM1." ### "Campos obrigatórios não informados"
	Aviso(STR0078, STR0079+cCampos+Chr(10)+STR0080, {"Ok"},, STR0081)
EndIf
RestArea(aAreaVld)
Return(lRet)

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Grava     ºAutor  ³Sergio Morilo       º Data ³  27/06/00   º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ³ Grava os dados dos itens marcados no SC7                   º±±
//±±º          ³                                                            º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³ KRMS                                                       º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function Grava()

Local aCab   :={}
Local aItem  :={} 
Local aAuxIt :={}    
Local nY 

If TelaOk()
	Close(oDlg2)
	
	DbSelectArea("TRB")
	DbGoTop()
	
	nCont	:= 1
	lMarcado:= .F.
	
	While !Eof()
		If Marked("C7_OK")
			lMarcado := .T.
		EndIf
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial()+TRB->C7_PRODUTO)
		
		DbSelectArea("SC7")
		DbSetOrder(1)
		If lMarcado                                   
		   // Modificado para utilização do MSexecAuto - Mauricio 30/11/04
		   If Empty(aCab)
				Aadd(aCab, {"C7_NUM"     ,cNumSC7      	    ,Nil} ) // Numero			
				Aadd(aCab, {"C7_TIPO"    ,1         	    ,Nil} )  // Tipo PC ou Aut. de entrega
				Aadd(aCab, {"C7_EMISSAO" ,dDataBase  	    ,Nil} ) // Emissao
				Aadd(aCab, {"C7_FORNECE" ,cFornec     	    ,Nil} )	// Cod. Fornecedor
				Aadd(aCab, {"C7_LOJA"    ,cLojaF      	    ,Nil} ) // Loja Fornecedor
				Aadd(aCab, {"C7_COND"    ,cCondP      	    ,Nil} )	// Cond. pagamento
				Aadd(aCab, {"C7_CONTATO" ,Upper(cK80Contat) ,Nil} ) // Contato
				Aadd(aCab, {"C7_IPIBRUT" ,cIPI       	    ,Nil} )	// Tipo de calculo do IPI
				Aadd(aCab, {"C7_TPFRETE" ,cFrete     	    ,Nil} )	// Tipo de frete
				Aadd(aCab, {"C7_FILENT"  ,cFilEnt    	    ,Nil} )  // Filial de entrega      				
            Endif
            
			Aadd(aAuxIt, {"C7_ITEM"    ,StrZero (nCont,Len(SC7->C7_ITEM))  	,Nil} )  // Item
			Aadd(aAuxIt, {"C7_PRODUTO" ,TRB->C7_PRODUTO 	,Nil} ) // Produto
			Aadd(aAuxIt, {"C7_UM"      ,SB1->B1_UM     	    ,Nil} )	// Unidade  de medida 
			
			If !Empty(SB1->B1_SEGUM)
				Aadd(aAuxIt, {"C7_SEGUM"   ,SB1->B1_SEGUM   ,Nil} ) // Segunda unid. de medida
			Endif
				
			Aadd(aAuxIt, {"C7_QUANT"   ,TRB->C7_QUANT   	,Nil} )	// Quantidade     
			Aadd(aAuxIt, {"C7_PRECO"   ,TRB->C7_PRECO       ,Nil} ) // Vlr. Unitario
			Aadd(aAuxIt, {"C7_TOTAL"   ,TRB->C7_TOTAL   	,Nil} )	// Vlr. Total              
			Aadd(aAuxIt, {"C7_LOCAL"   ,SB1->B1_LOCPAD  	,Nil} )	// Armazem       
			Aadd(aAuxIt, {"C7_DATPRF"  ,dDtEntr      	    ,Nil} )	// Data de entrega
		    Aadd(aAuxIt, {"C7_DESCRI"  ,SB1->B1_DESC  	    ,Nil} )	// Descricao do produto

		   If cPaisLoc != "BRA"
		      //
		      // nesse ponto, os impostos sao calculados e gravados no SC7.
		      //
		      aImpPC := TesImpInf(GetMV("MV_TESPC"))
		      
		      If Len(aImpPC) > 0
		         For nY := 1 To Len(aImpPC)                      
		            cIndImposto := Substr(aImpPC[nY,2],10,1)		       
		              
		            Aadd(aAuxIt, {&("SC7->C7_ALQIMP" + cIndImposto)  , aImpPC[nY,9] 	    ,Nil} )                                                   
		            
		            If aImpPC[nY,3] == "1"     // trata o imposto                       
		               Aadd(aAuxIt, { &("SC7->C7_BASIMP" + cIndImposto) , Round(SC7->C7_TOTAL * (1 - aImpPC[nY,9] / 100),2) 	    ,Nil} )                                                   		            
   		               Aadd(aAuxIt, { &("SC7->C7_VALIMP" + cIndImposto) , SC7->C7_TOTAL - &("SC7->C7_BASIMP" + cIndImposto) 	    ,Nil} )                                                   		            
		            ElseIf aImpPC[nY,3] == "3"   
		               Aadd(aAuxIt, { &("SC7->C7_BASIMP" + cIndImposto) , Round(SC7->C7_TOTAL / (1 + (aImpPC[nY,9] / 100)),2) 	    ,Nil} )                                                   		            
   		               Aadd(aAuxIt, { &("SC7->C7_VALIMP" + cIndImposto) , SC7->C7_TOTAL - &("SC7->C7_BASIMP" + cIndImposto) 	    ,Nil} )                                                   		            
		            EndIf
		         Next
		      EndIf

	          Aadd(aAuxIt, {"C7_TES"  ,GetMV("MV_TESPC")  	    ,Nil} )	// TES
		   EndIf	   
           
           Aadd( aItem, aAuxIt )
           aAuxIt := {}

		   nCont++
		EndIf
		
		DbSelectArea("TRB")
		DbSkip()
		lMarcado := .F.
	End
	
	If !Empty(aCab) .and. !Empty(aItem)  // vetores com o cabecalho/itens nao estao vazios
		lMsErroAuto := .F.
		MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)}, 1, aCab, aItem, 3)

		If lMsErroAuto
			MostraErro() // tela com o erro na execução do MSExecAuto
		Else
			lCriou:=.T.   
		EndIf 
	Endif
	
	Return(.T.)
EndIf

Return                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TelaOk    ºAutor  ³Marcos Farineli     º Data ³  27/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a tela de gravacao do pedido de venda                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TelaOK()

Local aAreaVal := GetArea()

If	Empty(dDtEmi) .or. (DTOS(dDtEMi) > DTOS(dDataBase))
   MsgBox(STR0062,STR0063,"ALERT")  // "Data de emissao invalida." "Emissao"
   Return(.F.)
EndIf
If Empty(cFornec)
	MsgBox(STR0064,STR0065,"ALERT")  // "Fornecedor invalido." "Fornecedor"
	Return(.F.)
EndIf
If Empty(cLojaF)
	MsgBox(STR0066,STR0067,"ALERT")  // "Loja do fornecedor invalida." "Loja Fornecedor"
	Return(.F.)
Else
	DbSelectArea("SA2")
	DbSetOrder(1)
	If !DbSeek(xFilial()+cFornec+cLojaF)
		MsgBox(STR0064,STR0065,"ALERT")
		Return(.F.)	
	EndIf
EndIf
If Empty(cFilEnt)
	MsgBox(STR0068,STR0069,"ALERT") // "Filial de entrada invalida." "Filial de Entrada"
	Return(.F.)
EndIf
If	cPaisLoc == "BRA" .And. (Empty(cIPI) .or. !(cIPI$"BL"))
	MsgBox(STR0070,STR0071,"ALERT")  // "Tipo de IPI incorreto (deve ser Bruto ou Liquido)." "IPI"
	Return(.F.)
EndIf	
If Empty(dDtEntr) .or. (DTOS(dDtEntr) < DTOS(dDataBase) .or. DTOS(dDtEntr) < DTOS(dDtEmi))
	MsgBox(STR0072,STR0073,"ALERT")  // "Data de entrega invalida." "Data de Entrega"
	Return(.F.)
EndIf
If Empty(cFrete) .or. !(cFrete$"CF")
	MsgBox(STR0074,STR0075,"ALERT")  // "Tipo do frete invalido (deve ser CIF ou FOB)." "Tipo de Frete"
	Return(.F.)
EndIf
If Empty(cCondP)
   MsgBox(STR0076,STR0077,"ALERT")  // "Condicao de pagamento incorreta." "Cond. de Pagamento"
	Return(.F.)
EndIf

RestArea(aAreaVal)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A120FilEntºAutor  ³Microsiga           º Data ³  10/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida Filial de Entrada                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A120FilEnt(cFilialEnt)

Local aArea    := GetArea()
Local lRet     := .T.
Local aAreaSM0  := SM0->(GetArea())

Do Case
   Case !Empty(cFilialEnt).And.Empty(xFilial("SC7"))
      Help(" ",1,"FILENTC")
      lRet := .T.
   Case Empty(cFilialEnt).And.!Empty(xFilial("SC7"))
      Help(" ",1,"FILENTE")
      lRet := .F.
   OtherWise
      dbSelectArea("SM0")
      dbSetOrder(1)
      //+--------------------------------------------------------------+
      //¦ Procura pelo Numero da Empresa e Filial para Entrega.        ¦
      //+--------------------------------------------------------------+
      If !dbSeek(SUBS(cNumEmp,1,2)+cFilialEnt)
         Help(" ",1,"C7_FILENT")
         lRet := .F.
      EndIf
EndCase

RestArea(aAreaSM0)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PedPend   ºAutor  ³Sergio Morilo       º Data ³  27/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a existencia de pedidos de compra para o item e    º±±
±±º          ³filial recebidos como parametros.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PedPend(cChavePesq)
   Local nRet := 0
   
   dbSelectArea("SC7")
   dbSetOrder(2)
   dbSeek(&cChavePesq)
   While !EOF() .And. SC7->C7_FILIAL + SC7->C7_PRODUTO == &cChavePesq
      If SC7->C7_ENCER == "E" .Or. SC7->C7_QUANT - SC7->C7_QUJE <= 0
         dbSkip()
         Loop
      EndIf
      
      nRet += (SC7->C7_QUANT - SC7->C7_QUJE)
      dbSkip()
   End
Return(nRet)
