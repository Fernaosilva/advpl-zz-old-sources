#INCLUDE "rwmake.ch"
#INCLUDE "KEXA080.CH"

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณKEXA080   บAutor  ณMarcos Farineli     บ Data ณ  18/07/00   บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDesc.     ณ Calculo do ponto de pedido baseado em historico de vendas  บฑฑ
//ฑฑบ          ณ conforme regra de compra fornecida pela KODAK              บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico KODAK                                           บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบAlteracao ณ 03/07/2001 - Marcelo Luis Hruschka                         บฑฑ
//ฑฑบ          ณ GRAVA(), para o calculo dos impostos conf. MV_TESPC, somen บฑฑ
//ฑฑบ          ณ te para paises # Brasil                                    บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบAlteracao ณ 03/02/2005 - Ernani Forastieri                             บฑฑ
//ฑฑบ          ณ Alteracao feita para considerar no calculo os pedidos de   บฑฑ
//ฑฑบ          ณ compra que estao em aberto para um produto                 บฑฑ
//ฑฑบ          ณ Alteracao feita para calculo da media de consumo. O calculoบฑฑ
//ฑฑบ          ณ estava somando apenas 1 e nao a quantidade de pedidos na   บฑฑ
//ฑฑบ          ณ quebra dos dias. Criados 2 campos no arquivo temporario    บฑฑ
//ฑฑบ          ณ para fazer o acumulo e caluclo da media aritmetica         บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Function Kexa080()

Private cAlias,nIndex,nRec,aStru,aCampos
Private cArqC7,cArqtrab,nQtdpro,cNumSC7,cTitulo
Private nQtdPed,cProAnt,sAlias,cPerg,aRegs,nI
Private nJ,cDescri,dDataAnt,oDlg1,oDlg2,nValPro
Private dDtEmi,dDtEntr,cFrete,cCondP,cFornec
Private cIPI,cK80Contat,cLojaF,lCriou,lMarcado
Private oBrow1,oValor,cFilEnt,lAchou

// Parametros de TES - Marcelo Luis Hruschka 03/07/2001
If cPaisLoc <> "BRA"
	Private _cTesCompra := GetMv("MV_TESPC")
	DbSelectArea("SF4")
	DbSetOrder(1)
	If !DbSeek(xFilial("SF4") + _cTesCompra)
		MsgAlert(OemToAnsi(STR054))
		Return
	Endif
	
	Private _aImpTes    := {}
	DbSelectArea("SFC")
	DbSetOrder(1)
	If DbSeek(xFilial("SFC") + _cTesCompra)
		While !SFC->(EOF())
			If FC_TES == _cTesCompra
				AADD(_aImpTes,SFC->FC_IMPOSTO)
			Endif
			DbSkip()
		End
	Endif
Endif


// Eh possivel estabelecer uma regra de compra atraves de periodos de tempo (data de - data ate), sem grande
// dificuldade, possibilitando uma compra por media em um determinado mes ou semestre de um outro ano

// Guardando variaveis de ambiente
cAlias 	:= Alias()
nIndex 	:= IndexOrd()
nRec   	:= RecNo()
cPerg  	:= "KEXA80"

// Validando os parametros no SX1
ValidPerg()
Pergunte(cPerg,.F.)

// Chamada do processamento
@ 135,190 To 357,825 Dialog oDlg1 Title OemToAnsi(STR000)
@ 010,010 Say OemToAnsi(STR001) Size 302,10
@ 030,010 Say OemToAnsi(STR002) Size 302,10
@ 050,010 Say OemToAnsi(STR003) Size 302,10
@ 080,207 BmpButton Type 1 Action OkProc()
@ 080,237 BmpButton Type 2 Action Close(oDlg1)
@ 080,267 BmpButton Type 5 Action Pergunte(cPerg)
Activate Dialog oDlg1 Centered

// Restaurando ambiente
DbSelectArea(cAlias)
DbSetOrder(nIndex)
DbGoTo(nRec)

Return
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
//ฑฑณFun…o    ณOkProc    ณ Autor ณ  Marcos Farineli      ณ Data ณ 18/07/00 ณฑฑ
//ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
//ฑฑณDescri…o ณ Processamento dos pontos de pedido                         ณฑฑ
//ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
//ฑฑณUso       ณ Especifico - KEXA080                                       ณฑฑ
//ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function OkProc()

Local nMoedaPict  := 1
Local nDecimais   := MsDecimais(nMoedaPict)
Local nQtdAbe     := 0

Close(oDlg1)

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
		AADD(aStru,{cTitulo, X3_TIPO, X3_TAMANHO, X3_DECIMAL} )
	Endif
	DbSkip()
End

AADD(aStru,{"QTDPED","N", 4,0}) // Acumulador de Qtd Pedidos
AADD(aStru,{"QTDPRO","N",12,2}) // Acumulador de Qtd Produto

cArqC7   := CriaTrab(aStru,.T.)
DbUseArea(.T.,, cArqC7, "TRB", .F., .F.)
dDataAnt := dDataBase-mv_par07  //Periodo conforme parametro

RetIndex("SC7")

// Pedidos de Compra
DbSelectArea("SC7")
DbSetOrder(5)
DbSeek(xFilial("SC7")+DTOS(dDataAnt),.T.)

// Guardando produto inicial
cProAnt := SC7->C7_PRODUTO
cDescri := SC7->C7_DESCRI
While !Eof() .and. (DTOS(SC7->C7_EMISSAO) >= DTOS(dDataAnt) .and. DTOS(SC7->C7_EMISSAO) <= DTOS(dDataBase))
	If (SC7->C7_PRODUTO >= mv_par01 .and. SC7->C7_PRODUTO <= mv_par02) .And.;
	   (SC7->C7_FORNECE >= mv_par05 .and. SC7->C7_FORNECE <= mv_par06)
		DbSelectArea("SB1")   //Verificar Grupo
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+SC7->C7_PRODUTO)
		If ( SB1->B1_GRUPO >= mv_par03 .and. SB1->B1_GRUPO <= mv_par04 )
			DbSelectArea("SG1")
			DbSetOrder(1)
			If !DbSeek(xFilial()+SC7->C7_PRODUTO)  // Produto SEM estrutura
				SemEstru()                           // Produtos diferentes, acrescenta o produto e a quantidade a ser comprada no array
			Else                                   // Produto COM estrutura
				ComEstru()                         // Produtos diferentes, acrescenta o produto e a quantidade a ser comprada no array
				// Busca no SG1 a estrutura e acrescenta os produtos
			EndIf // SG1 - Tem estrutura ?
			// Proximo registro - SC7
			DbSelectArea("SC7")
			// Guardando o produto anterior
			cProAnt :=SC7->C7_PRODUTO
			cDescri :=SC7->C7_DESCRI
			DbSkip()
		Else  //Grupo nao valido
			DbSelectArea("SC7")
			DbSkip()
		EndIf
	Else
		DbSelectArea("SC7")
		DbSkip()
	EndIf
End // Loop _cArqTrab

// Ultima passada
DbSelectArea("SC7")
DbSelectArea("SG1")
DbSetOrder(1)
If !DbSeek(xFilial()+cProAnt) // Produto SEM estrutura
	SemEstru()
Else // Produto COM estrutura
	ComEstru()
EndIf // SG1 - Tem estrutura ?

DbSelectArea("SC7")
RetIndex("SC7") // Retorna os indices para o SC7

// Verifica saldos em estoque dos produtos e diminui a quantidade a pedir
// Reinicia o acumulador de quantidade a pedir
nQtdPed  := 0

DbSelectArea("TRB")
DbGoTop()
While !Eof()
	
	// Estoque minimo - posiciona
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial()+TRB->C7_PRODUTO)
	
	// Saldos em estoque
	DbSelectArea("SB2")
	DbSetOrder(1)
	If DbSeek(xFilial()+TRB->C7_PRODUTO)
		If SB2->B2_QATU <= TRB->C7_QUANT    // menor q o ponto de pedido
			RecLock("TRB",.F.)
			nQtdPed			:= TRB->C7_QUANT - SB2->B2_QATU
			TRB->C7_QUANT	:= IIF((SB2->B2_QATU+nQtdPed) < SB1->B1_EMIN,(SB1->B1_EMIN-SB2->B2_QATU),nQtdPed)
			MsUnlock()
		ElseIf SB2->B2_QATU > TRB->C7_QUANT
			RecLock("TRB",.F.)
			nQtdPed			:= 0
			TRB->C7_QUANT	:= IIF((SB2->B2_QATU+nQtdPed) < SB1->B1_EMIN,(SB1->B1_EMIN-SB2->B2_QATU),nQtdPed)
			MsUnlock()
		EndIf
	EndIf
	DbSelectArea("SC7")
	DbSetOrder(2)
	DbSeek(xFilial()+TRB->C7_PRODUTO)
	RecLock("TRB",.F.)
	TRB->C7_PRECO := SC7->C7_PRECO
	TRB->C7_TOTAL := SC7->C7_PRECO * TRB->C7_QUANT
	MsUnlock()
	// Proximo registro do arquivo de trabalho
	DbSelectArea("TRB")
	DbSkip()
End

nValPro := 0

// Deletando os registros com quantidade igual ou menor que zero
DbSelectArea("TRB")
DbGoTop()
While !Eof()
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se nใo ha pedidos em aberto ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SC7")
	dbSetOrder(15)
	dbSeek(xFilial("SC7")+" "+TRB->C7_PRODUTO)  // " " == Pedido em Aberto
	nQtdAbe := 0
	
	While !SC7->(Eof()) .and. SC7->C7_ENCER == " " .and. SC7->C7_PRODUTO == TRB->C7_PRODUTO
		nQtdAbe += SC7->C7_QUANT
		SC7->(dbSkip())
	End
	
	nDif := TRB->C7_QUANT - nQtdAbe
	
	//	If TRB->C7_QUANT <= 0
	If  nDif <= 0
		RecLock("TRB",.F.)
		DbDelete()
		MsUnlock()
		
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Refaz calculo do total pela diferencaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RecLock("TRB",.F.)
		TRB->C7_QUANT := nDif
		TRB->C7_TOTAL := TRB->C7_PRECO * TRB->C7_QUANT
		MsUnlock()
		
		nValPro := nValPro + TRB->C7_TOTAL
	EndIf
	DbSkip()
End

DbSelectArea("TRB")
DbGoTop()
cNumSc7 := Space(6)
cNumSC7 := GetSX8Num("SC7","C7_NUM")
dDtEmi  := Date()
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
	AADD(aCampos,{"C7_PRODUTO",STR004,,"6","0"})
	AADD(aCampos,{"C7_DESCRI",STR005,,"30","0"})
	AADD(aCampos,{"C7_QUANT",STR006,"@E 999,999.99","10","2"})
	AADD(aCampos,{"C7_PRECO",STR007,PesqPict("SC7","C7_PRECO",10,nMoedaPict),"10","2"})  //"@E 999,999.99"
	AADD(aCampos,{"C7_TOTAL",STR008,PesqPict("SC7","C7_PRECO",16,nMoedaPict),"16","2"})  //"@E 9,999,999,999.99"
	
	@ 100,185 To  517,865 Dialog oDlg2 Title OemToAnsi(STR009)
	@ 002,005 To  057,285
	
	If cPaisLoc == "BRA"
		
		@ 010,007 Say OemToAnsi(STR010) Size 17,10   // Pedido
		@ 025,007 Say OemToAnsi(STR011) Size 20,10   // Contato
		@ 010,087 Say OemToAnsi(STR012) Size 20,10   // Emissao
		@ 010,175 Say OemToAnsi(STR013) Size 27,10   // Fornecedor
		@ 010,257 Say OemToAnsi(STR014) Size 7,10    // Loja
		@ 025,115 Say OemToAnsi(STR015) Size 16,10   // Filila
		@ 025,152 Say OemToAnsi(STR016) Size 20,10   // Calc. IPI
		@ 025,205 Say OemToAnsi(STR017) Size 17,10   // Data Entrada
		@ 040,007 Say OemToAnsi(STR018) Size 12,10   // Frete
		@ 040,050 Say OemToAnsi(STR019) Size 30,10   // Cond. Pagto.
		@ 040,125 Say OemToAnsi(STR020) Size 30,10   // Data Inicial
		@ 040,205 Say OemToAnsi(STR021) Size 27,10   // Data Final
		
		@ 010,032 Get cNumSC7  Size 40,10 VALID(NaoVazio())
		@ 010,115 Get dDtEmi   Size 50,10 VALID(NaoVazio())
		@ 010,210 Get cFornec  Size 40,10 F3 "SA2" VALID(NaoVazio() .and. ExistCpo("SA2",cFornec))
		@ 010,265 Get cLojaF   Size 12,10 VALID(NaoVazio() .and. ExistCpo("SA2",cFornec+cLojaF))
		@ 025,032 Get cK80Contat Size 75,10 PICTURE "@!"
		@ 025,135 Get cFilEnt  Size 12,10 VALID(NaoVazio() .and. A120FilEnt(cFilEnt))
		@ 025,175 Get cIPI     Size 10,10 VALID(cIPI$"B,L" .and. NaoVazio())PICTURE("@!")
		@ 025,227 Get dDtEntr  Size 50,10 VALID(NaoVazio())
		@ 040,032 Get cFrete   Size 10,10 VALID(NaoVazio() .and. cFrete$"C,F") PICTURE("@!")
		@ 040,082 Get cCondP   Size 25,10 F3 "SE4" VALID(NaoVazio().AND. ExistCpo("SE4",cCondP))
		@ 040,157 Say OemToAnsi(DTOC(dDataAnt)) Size 40,10
		@ 040,235 Say OemToAnsi(DTOC(dDataBase)) Size 40,10
		
	Else
		
		@ 010,007 Say OemToAnsi(STR010) Size 17,10  // Pedido
		@ 010,087 Say OemToAnsi(STR012) Size 20,10  // Emissao
		@ 010,175 Say OemToAnsi(STR013) Size 27,10  // Fornecedor
		@ 010,251 Say OemToAnsi(STR014) Size 10,10   // Loja
		@ 025,007 Say OemToAnsi(STR011) Size 20,10  // Contato
		@ 025,115 Say OemToAnsi(STR015) Size 16,10  // Filial
		@ 025,205 Say OemToAnsi(STR017) Size 17,10  // Data Entrada
		@ 040,007 Say OemToAnsi(STR019) Size 30,10  // Cond. Pagto.
		@ 040,115 Say OemToAnsi(STR020) Size 35,10  // Data Inicial
		@ 040,205 Say OemToAnsi(STR021) Size 32,10  // Data Final
		
		@ 010,032 Get cNumSC7  Size 40,10 VALID(NaoVazio())
		@ 010,115 Get dDtEmi   Size 50,10 VALID(NaoVazio())
		@ 010,210 Get cFornec  Size 40,10 F3 "SA2" VALID(NaoVazio() .and. ExistCpo("SA2",cFornec))
		@ 010,265 Get cLojaF   Size 12,10 VALID(NaoVazio() .and. ExistCpo("SA2",cFornec+cLojaF))
		@ 025,032 Get cK80Contat Size 75,10 PICTURE "@!"
		@ 025,135 Get cFilEnt  Size 12,10 VALID(NaoVazio() .and. A120FilEnt(cFilEnt))
		@ 025,227 Get dDtEntr  Size 50,10 VALID(NaoVazio())
		@ 040,045 Get cCondP   Size 25,10 F3 "SE4" VALID(NaoVazio().AND. ExistCpo("SE4",cCondP))
		@ 040,148 Say OemToAnsi(DTOC(dDataAnt)) Size 40,10
		@ 040,235 Say OemToAnsi(DTOC(dDataBase)) Size 40,10
		
		cIPI   := "B"
		cFrete := "C"
		
	Endif
	
	@ 062,005 To  180,335  BROWSE "TRB" Fields aCampos Mark "C7_OK" Object oBrow1
	@ 190,180 Say OemToAnsi(STR048)
	@ 190,230 Say Str(nValPro,12,nDecimais) Object oValor
	@ 013,300 BMPBUTTON TYPE 1  Action Grava()
	@ 040,300 BMPBUTTON TYPE 2  Action Close(oDlg2)
	oBrow1:bMark:= {|| IIF(Marked("C7_OK"),nValPro := nValPro + C7_TOTAL,nValPro := nValPro - C7_TOTAL),ObjectMethod(oValor,"SetText(Str(nValPro,12,2))")}
	Activate Dialog oDlg2 Centered
Else
	MsgBox(STR022,STR023,"INFO")
EndIf

If lCriou
	ConfirmSX8()
	MsgBox(STR024+cNumSC7+STR025,STR026,"INFO")
Else
	MsgBox(STR027,STR028,"ALERT")
EndIf

Set Filter To

DbSelectArea("TRB")// Limpando os arquivos de trabalho
DbCloseArea()
Ferase(cArqC7)

Return
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณSemEstru  บAutor  ณMarcos Farineli     บ Data ณ  20/07/00   บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDesc.     ณ Cria registro no arq de trabalho p/ produtos sem estrutura บฑฑ
//ฑฑบ          ณ                                                            บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ AP5                                                        บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function SemEstru()

// Produtos diferentes, acrescenta o produto e a quantidade a ser comprada no array
// Zera os acumuladores / contadores
If SC7->C7_PRODUTO <> cProAnt
	DbSelectArea("TRB")
	DbGoTop()
	lAchou := .F.
	While !Eof()
		If TRB->C7_PRODUTO == cProAnt
			RecLock("TRB",.F.)
			TRB->QTDPED     := TRB->QTDPED + nQtdPed
			TRB->QTDPRO     := TRB->QTDPRO + nQtdPro
			TRB->C7_QUANT   := Round(TRB->QTDPRO / TRB->QTDPED,0)
			MsUnlock()
			lAchou := .T.
		EndIf
		DbSkip()
	End
	If !lAchou
		RecLock("TRB",.T.)
		TRB->C7_PRODUTO := cProAnt
		TRB->C7_DESCRI  := cDescri
		//TRB->C7_QUANT   := Round(nQtdPro/nQtdPed,0)
		TRB->QTDPED     := nQtdPed
		TRB->QTDPRO     := nQtdPro
		TRB->C7_QUANT   := Round(TRB->QTDPRO / TRB->QTDPED,0)
		MsUnlock()
	EndIf
	If SC7->C7_ENCER  == "E"       // Efetivados
		nQtdPro := SC7->C7_QUANT
		nQtdPed := 1
	ElseIf SC7->C7_ENCER <> "E"   // Em Aberto
		nQtdPro := 0
		nQtdPed := 0
	EndIf // C7_ENCER
	
Else // Mesmo produto, soma as quantidades e incrementa o contador de pedidos
	
	If SC7->C7_ENCER == "E"                                                           // Efetivados
		nQtdPro := nQtdPro + SC7->C7_QUANT
		//	ElseIf SC7->C7_ENCER <> "E" .and. nQtdPro >=0 .and. nQtdPro >= SC7->C7_QUANT // Em Aberto
		//		nQtdPro := nQtdPro - SC7->C7_QUANT                                            // Sdo. a pedir > qtd em aberto
		//	ElseIf SC7->C7_ENCER <> "E" .and. nQtdPro >=0 .and. nQtdPro < SC7->C7_QUANT  // Em Aberto
		//		nQtdPro := 0                                                                  // Sdo. a pedir < qtd em aberto
		nQtdPed := nQtdPed + 1
	EndIf // C7_ENCER
	
EndIf // SC7 - acumuladores

Return
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณComEstru  บAutor  ณMarcos Farineli     บ Data ณ  20/07/00   บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDesc.     ณ Cria registros no arquivo de trabalho para produtos com    บฑฑ
//ฑฑบ          ณ estrutura                                                  บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ AP5                                                        บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function ComEstru()

If SC7->C7_PRODUTO <> cProAnt
	DbSelectArea("SG1")
	DbSetOrder(1)
	If DbSeek(xFilial()+cProAnt)
		While SG1->G1_COD == cProAnt .and. !Eof()
			DbSelectArea("SB1")
			DbSetOrder(1)
			DbSeek(xFilial()+SG1->G1_COMP)
			DbSelectArea("TRB")
			DbGoTop()
			lAchou := .F.
			While !Eof()
				If TRB->C7_PRODUTO == SG1->G1_COMP
					RecLock("TRB",.F.)
					TRB->QTDPED     := TRB->QTDPED + nQtdPed
					TRB->QTDPRO     := TRB->QTDPRO + nQtdPro * SG1->G1_QUANT
					TRB->C7_QUANT   := Round(TRB->QTDPRO / TRB->QTDPED,0)
					//					TRB->C7_QUANT   := Round(TRB->C7_QUANT + (nQtdPro*SG1->G1_QUANT)/(nQtdPed+1),0)
					MsUnlock()
					lAchou := .T.
				EndIf
				DbSkip()
			End
			If !lAchou
				RecLock("TRB",.T.)
				TRB->C7_PRODUTO := SG1->G1_COMP
				TRB->C7_DESCRI  := SB1->B1_DESC
				TRB->QTDPED     := nQtdPed
				TRB->QTDPRO     := nQtdPro * SG1->G1_QUANT
				TRB->C7_QUANT   := Round(TRB->QTDPRO / TRB->QTDPED,0)
				//				TRB->C7_QUANT   := Round((nQtdPro/nQtdPed)*SG1->G1_QUANT,0)
				MsUnlock()
			EndIf
			DbSelectArea("SG1")
			DbSkip()
		End
	Else
		DbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->C7_PRODUTO := cProAnt
		TRB->C7_DESCRI  := cDescri
		TRB->C7_QUANT   := Round(nQtdPro/nQtdPed,0)
		MsUnlock()
	EndIf
	
	If SC7->C7_ENCER == "E"       // Efetivados
		nQtdPro := SC7->C7_QUANT
		nQtdPed := 1
	ElseIf SC7->C7_ENCER <> "E"   // Em Aberto
		nQtdPro := 0
		nQtdPed := 1
	EndIf // C7_ENCER
	
Else // Mesmo produto, soma as quantidades e incrementa o contador de pedidos
	If SC7->C7_ENCER == "E"                                                          // Efetivados
		nQtdPro := nQtdPro + SC7->C7_QUANT
		//	ElseIf SC7->C7_ENCER <> "E" .and. nQtdPro >=0 .and. nQtdPro >= SC7->C7_QUANT // Em Aberto
		//		nQtdPro := nQtdPro - SC7->C7_QUANT                                          // Sdo. a pedir > qtd em aberto
		//	ElseIf SC7->C7_ENCER <> "E" .and. nQtdPro >=0 .and. nQtdPro < SC7->C7_QUANT  // Em Aberto
		//		nQtdPro := 0                                                                  // Sdo. a pedir < qtd em aberto
		nQtdPed := nQtdPed + 1
	EndIf // C7_ENCER
	
EndIf // SC7 - acumuladores

Return

//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
//ฑฑณFun…o    ณVALIDPERG ณ Autor ณ  Marcos Farineli      ณ Data ณ 18/07/00 ณฑฑ
//ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
//ฑฑณDescri…o ณ Verifica as perguntas incluindo-as caso nao existam        ณฑฑ
//ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
//ฑฑณUso       ณ Especifico - KLOJ02                                        ณฑฑ
//ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function ValidPerg()
Local i , j                               
Local nTamGrupo := 0      	 	//Tamanho do campo X1_GRUPO
Local cGrupo    := ""  			//Grupo do SX1

sAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1) //X1_GRUPO + X1_ORDEM  

cPerg := PADR(cPerg,6)  

//RAFAEL
//Pega tamanho do campo X1_GRUPO
nTamGrupo := Len(SX1->X1_GRUPO)

//Carrega o grupo a ser pesquisado
cGrupo := PadR(cPerg, nTamGrupo)

//Verifica se o grupo ja existe
If SX1->(DbSeek(cGrupo))	
	Return(.T.)
EndIf
//RAFAEL

aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3
AADD(aRegs,{cPerg,"01",STR029,"","","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"02",STR030,"","","mv_ch2","C",15,0,0,"G","NaoVazio()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"03",STR049,"","","mv_ch3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"04",STR050,"","","mv_ch4","C",04,0,0,"G","NaoVazio()","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"05",STR051,"","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"06",STR052,"","","mv_ch6","C",06,0,0,"G","NaoVazio()","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AADD(aRegs,{cPerg,"07",STR053,"","","mv_ch7","N",06,0,0,"G","NaoVazio()","mv_par07","","180","","","","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			EndIf
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
DbSelectArea(sAlias)

Return
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
//ฑฑบPrograma  ณGrava     บAutor  ณMarcos Farineli     บ Data ณ  26/07/00   บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDesc.     ณ Grava os dados dos itens marcados no SC7                   บฑฑ
//ฑฑบ          ณ                                                            บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
//ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
//ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
Static Function Grava()

Local Cnt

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
			RecLock("SC7",.T.)
			SC7->C7_FILIAL := xFilial()
			SC7->C7_TIPO   := 1
			SC7->C7_NUM    := cNumSC7
			SC7->C7_ITEM   := StrZero(nCont,2)
			SC7->C7_PRODUTO:= TRB->C7_PRODUTO
			SC7->C7_UM     := SB1->B1_UM
			SC7->C7_SEGUM  := SB1->B1_SEGUM
			SC7->C7_QUANT  := TRB->C7_QUANT
			SC7->C7_EMISSAO:= dDataBase
			SC7->C7_COND   := cCondP
			SC7->C7_TPFRETE:= cFrete
			SC7->C7_LOCAL  := SB1->B1_LOCPAD
			SC7->C7_FORNECE:= cFornec
			SC7->C7_LOJA   := cLojaF
			SC7->C7_CONTATO:= Upper(cK80Contat)
			SC7->C7_FILENT := cFilent
			SC7->C7_IPIBRUT:= cIPI
			SC7->C7_DATPRF := dDtEntr
			SC7->C7_DESCRI := SB1->B1_DESC
			SC7->C7_PRECO  := TRB->C7_PRECO
			SC7->C7_TOTAL  := TRB->C7_TOTAL
			MsUnlock()
			
			// Inicio Loc - Marcelo Luis Hruschka 03/07/2001
			If cPaisLoc <> "BRA"
				If RecLock("SC7")
					SC7->C7_TES     := _cTesCompra
					SC7->C7_CONAPRO := "L"
					SC7->C7_USER    := "000000"
					SC7->C7_MOEDA   := 01
					SC7->C7_TXMOEDA := 1
					SC7->C7_PENDEN  := "N"
					MsUnlock()
				Endif
				
				// Calculo do Imposto
				For Cnt := 1 to Len(_aImpTes)
					DbSelectArea("SFB")
					If DbSeek(xFilial("SFB") + _aImpTes[cnt])
						_cCPOBAS := "C7_BASIMP" + FB_CPOLVRO
						_cCPOVAL := "C7_VALIMP" + FB_CPOLVRO
						_cAliq   := "C7_ALQIMP" + FB_CPOLVRO
						If RecLock("SC7",.F.)
							SC7->&_cCPOBAS := SC7->C7_TOTAL / ((SFB->FB_ALIQ / 100) + 1)
							SC7->&_cCPOVAL := SC7->C7_TOTAL - SC7->&_cCPOBAS
							SC7->&_cAliq   := SFB->FB_ALIQ
						Endif
						MsUnlock()
					Endif
				Next Cnt
			Endif
			// Fim Loc
			
			DbCommit()
			
			nCont := nCont + 1
			lCriou:=.T.
		EndIf
		DbSelectArea("TRB")
		DbSkip()
		lMarcado := .F.
	End
	Return(.T.)
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTelaOk    บAutor  ณMarcos Farineli     บ Data ณ  27/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida a tela de gravacao do pedido de venda                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TelaOK()

Local aAreaVal := GetArea()

If Empty(cNumSC7)
	MsgBox(STR031,STR032,"ALERT")
	Return(.F.)
EndIf
If	Empty(dDtEmi) .or. (DTOS(dDtEMi) > DTOS(dDataBase))
	MsgBox(STR033,STR034,"ALERT")
	Return(.F.)
EndIf
If Empty(cFornec)
	MsgBox(STR035,STR036,"ALERT")
	Return(.F.)
EndIf
If Empty(cLojaF)
	MsgBox(STR037,STR036,"ALERT")
	Return(.F.)
Else
	DbSelectArea("SA2")
	DbSetOrder(1)
	If !DbSeek(xFilial()+cFornec+cLojaF)
		MsgBox(STR037,STR036,"ALERT")
		Return(.F.)
	EndIf
EndIf
If Empty(cFilEnt)
	MsgBox(STR038,STR039,"ALERT")
	Return(.F.)
EndIf
If Empty(cIPI) .or. !(cIPI$"B,L")
	MsgBox(STR040,STR041,"ALERT")
	Return(.F.)
Endif
If Empty(dDtEntr) .or. (DTOS(dDtEntr) < DTOS(dDataBase) .or. DTOS(dDtEntr) < DTOS(dDtEmi))
	MsgBox(STR042,STR043,"ALERT")
	Return(.F.)
EndIf
If Empty(cFrete) .or. !(cFrete$"C,F")
	MsgBox(STR044,STR045,"ALERT")
	Return(.F.)
Endif
If Empty(cCondP)
	MsgBox(STR046,STR047,"ALERT")
	Return(.F.)
EndIf

RestArea(aAreaVal)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA120FilEntบAutor  ณMicrosiga           บ Data ณ  10/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida Filial de Entrada                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
		//ฆ Procura pelo Numero da Empresa e Filial para Entrega.        ฆ
		//+--------------------------------------------------------------+
		If !dbSeek(SUBS(cNumEmp,1,2)+cFilialEnt)
			Help(" ",1,"C7_FILENT")
			lRet := .F.
		EndIf
EndCase

RestArea(aAreaSM0)
RestArea(aArea)

Return(lRet)
