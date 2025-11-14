#include "PROTHEUS.CH"
#include "KEXR840.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ KEXR840  ³ Autor ³ Cristiane Moreto      ³ Data ³ 20.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio de Desempenho Diario dos Vendedores              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KODAK                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR840()

Local cQuery := " "
Local Limite   := 132
Local cDesc1   := STR0001 //"Relatório de Desempenho Diário dos Vendedores"
Local cDesc2   := ""
Local cDesc3   := ""

Private Titulo   := STR0001 //"Relatório de Desempenho Diário dos Vendedores"
Private Tamanho  := "M"
Private wnRel    := "KEXR840"
Private aReturn  := {"Normal", 1,"", 1, 2, 1, "",1}
Private NomeProg := "KEXR840"
Private cString  := "SD2"
Private Li := 80
Private m_pag := 1
Private aOrd := {}
Private nLastKey := 0
Private cPerg := "KEX840"
Private aLinha := {}

// Parametros utilizados na rotina
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01         Filial De             		      ³
//³ mv_par02         Filial Ate                       ³
//³ mv_par03         Periodo De                       ³
//³ mv_par04         Periodo Ate                      ³
//³ mv_par05         Grupo de Produtos De             ³
//³ mv_par06         Grupo de Produtos Ate            ³
//³ mv_par07         Grupos Referentes a Filmes       ³
//³ mv_par08         Grupos Referentes a Filmes Ultra ³
//³ mv_par09         Grupos Referentes a Revelacoes   ³
//³ mv_par10         Vendedor De                      ³
//³ mv_par11         Vendedor Ate                     ³
//³ mv_par12         Tipo (Sintetico/Analitico)       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1(cPerg)

wnRel := SetPrint(cString,wnRel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,Tamanho)
Pergunte(cPerg,.F.)

If ( LastKey() == 27 ) .Or. ( nLastKey == 27 )
	Return(nil)
Endif

SetDefault(aReturn,cString)

If ( LastKey() == 27 ) .Or. ( nLastKey == 27 )
	Return(nil)
Endif

RptStatus({|| R840Imp() })


Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R840IMP  ³ Autor ³ Cristiane Moreto      ³ Data ³ 20.10.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chamada de impressao do Relatorio                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ KEXR840	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R840Imp()

Local aAreaSM0 := SM0->(GetArea())
Local cCabec1, cCabec2 := ""
Local cString1 := "'"
Local cString2 := ""
Local cChaveFil := " "
Local cChaveVend := " "
Local cChaveTRQ := " "
Local cChaveSD2 := " "
Local cFilPB5 := " "
Local aStru  := {}
Local aStruSD2  := {}
Local aTotais := {}

Local nTVVendido := 0, nTFVendido := 0, nTGVendido := 0
Local nTVVendas  := 0, nTFVendas  := 0, nTGVendas  := 0
Local nTVItens   := 0, nTFItens   := 0, nTGItens   := 0
Local nTVUltra   := 0, nTFUltra   := 0, nTGUltra   := 0
Local nTVFilmes  := 0, nTFFilmes  := 0, nTGFilmes  := 0
Local nTVRevel   := 0, nTFRevel   := 0, nTGRevel   := 0
Local nTVMedia   := 0, nTFMedia   := 0, nTGMedia   := 0
Local nTVItVen   := 0, nTFItVen   := 0, nTGItVen   := 0
Local nTVTxFil   := 0, nTFTxFil   := 0, nTGTxFil   := 0
Local nTVTxUlt   := 0, nTFTxUlt   := 0, nTGTxUlt   := 0
Local nTTDevolv  := 0
Local nTotais

Private cTpDB  := " "

AADD(aStru,{"TR_FILIAL"   , "C",02,0}) // Filial
AADD(aStru,{"TR_CODVEND"  , "C",06,0}) // Codigo do Vendedor
AADD(aStru,{"TR_NOMVEND"  , "C",15,0}) // Nome do Vendedor
AADD(aStru,{"TR_DATVEND"  , "D",08,0}) // dd/mm/aa - Data de Venda
AADD(aStru,{"TR_TOTVEND"  , "N",10,2}) // 999,999.99 - Venda Total no dia indicado
AADD(aStru,{"TR_NUMVEND"  , "N",05,0}) // 9.999 - Numero de vendas realizadas
AADD(aStru,{"TR_TTITEM"   , "N",06,0}) // 99.999 - Total de itens vendidos (cada linha do SD2 e um item)
AADD(aStru,{"TR_ULTRA"    , "N",06,0}) // 99.999 - Qtde de filmes ultra vendidos
AADD(aStru,{"TR_FILMES"   , "N",06,0}) // 99.999 - Qtde total de filmes vendidos
AADD(aStru,{"TR_REVEL"    , "N",06,0}) // 99.999 - Total de revelacoes realizadas
AADD(aStru,{"TR_MEDIA"    , "N",09,2}) // 99,999.99 - Venda media (venda total / num. de transacoes)
AADD(aStru,{"TR_IT_VEND"  , "N",06,0}) // 99.999 - Itens por venda (venda total / itens)
AADD(aStru,{"TR_TXFILME"  , "N",06,2}) // 99.999 - % Filmes p/ Revelacao (filme total / revelacoes)
AADD(aStru,{"TR_TXULTRA"  , "N",06,2}) // 999.99 - Taxa Filmes Ultra (filme ultra / filme total)

//Cria Estrutura do TRQSD2
AADD(aStruSD2,{"FILIAL"   , "C",02,0})
AADD(aStruSD2,{"VENDEDOR" , "C",06,0})
AADD(aStruSD2,{"EMISSAO"  , "D",08,0})
AADD(aStruSD2,{"PRODUTO"  , "C",15,0})
AADD(aStruSD2,{"DOC"	  , "C",06,0})
AADD(aStruSD2,{"SERIE"	  , "C",03,0})
AADD(aStruSD2,{"ITEM"     , "C",02,0})
AADD(aStruSD2,{"GRUPO"    , "C",04,0})
AADD(aStruSD2,{"QUANT"    , "N",11,2})
AADD(aStruSD2,{"TOTAL"    , "N",14,2})

// CRIA ARQUIVO DE TRABALHO TRQSD2
cFileSD2 := CriaTrab(aStruSD2,.T.)
dbUseArea(.T.,,cFileSD2,"TRQSD2",.F.,.F.)

cIndex	:= CriaTrab(NIL,.F.)
IndRegua("TRQSD2",cFileSD2,"TRQSD2->FILIAL+TRQSD2->VENDEDOR+DTOS(TRQSD2->EMISSAO)+TRQSD2->DOC+TRQSD2->SERIE+TRQSD2->ITEM",,,STR0002) //"Criando indice temporario"

#IFDEF TOP
	cQuery := "SELECT D2_FILIAL, D2_EMISSAO, D2_VEND1, D2_GRUPO, D2_COD, D2_DOC, D2_SERIE, D2_ITEM,"
	cQuery += " D2_QUANT, D2_TOTAL, D2_TES "
	cQuery += " FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SF4")+" SF4"
	cQuery += " WHERE D2_FILIAL BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	cQuery += " AND D2_EMISSAO BETWEEN '"+DTOS(mv_par03)+"' AND '"+DTOS(mv_par04)+"'"
	cQuery += " AND D2_VEND1 BETWEEN '"+mv_par10+"' AND '"+mv_par11+"'"
	cQuery += " AND D2_GRUPO BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
	cQuery += " AND SD2.D_E_L_E_T_ = ' ' AND SF4.D_E_L_E_T_ = ''"
	
	If Empty(xFilial("SF4")) // compartilhado
		cQuery += " AND SF4.F4_FILIAL = '"+xFilial("SF4")+"'"
	Else  // Exclusivo
		cQuery += " AND SF4.F4_FILIAL = SD2.D2_FILIAL "
	Endif
	
	cQuery += " AND D2_TES = F4_CODIGO AND F4_DUPLIC = 'S'"
	cQuery += " ORDER BY D2_FILIAL,D2_EMISSAO,D2_NUMSEQ"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRQ",.T.,.T.)
	
	TCSetField("TRQ", "D2_EMISSAO" , "D"     )
	TCSetField("TRQ", "D2_QUANT"   , "N", 11, 2 )
	TCSetField("TRQ", "D2_TOTAL"   , "N", 14, 2 )
	
	TRQ->(DbGoTop())
	While !TRQ->(Eof())
		RecLock("TRQSD2",.T.)
		TRQSD2->FILIAL   := TRQ->D2_FILIAL
		TRQSD2->VENDEDOR := TRQ->D2_VEND1
		TRQSD2->EMISSAO  := TRQ->D2_EMISSAO
		TRQSD2->PRODUTO  := TRQ->D2_COD
		TRQSD2->GRUPO    := TRQ->D2_GRUPO
		TRQSD2->DOC		 := TRQ->D2_DOC
		TRQSD2->SERIE	 := TRQ->D2_SERIE
		TRQSD2->ITEM     := TRQ->D2_ITEM
		TRQSD2->QUANT    := TRQ->D2_QUANT
		TRQSD2->TOTAL    := TRQ->D2_TOTAL
		TRQSD2->(MsUnlock())
		
		TRQ->(DbSkip())
	End
#ELSE
	// Le SD2, filtrando por FILIAL, EMISSAO, VENDEDOR e GRUPO DE PRODUTOS e grava Arquivo de Trabalho TRQSD2
	DbSelectArea("SD2")
	DbSetOrder(5) // D2_FILIAL + D2_EMISSAO + D2_NUMSEQ
	Set SoftSeek on
	dbSeek(mv_par01+DTOS(mv_par03))
	Set SoftSeek off
	While !Eof("SD2") .And. SD2->D2_FILIAL <= mv_par02
		
		If SD2->D2_FILIAL >= mv_par01 .And. SD2->D2_FILIAL <= mv_par02;
			.And. SD2->D2_EMISSAO >= mv_par03 .And. SD2->D2_EMISSAO <= mv_par04;
			.And. SD2->D2_VEND1 >= mv_par10 .And. SD2->D2_VEND1 <= mv_par11;
			.And. SD2->D2_GRUPO >= mv_par05 .And. SD2->D2_GRUPO <= mv_par06
			DbSelectArea("SF4") //TES
			DbSetOrder(1) // F4_FILIAL + F4_CODIGO
			DbGoTop()
			If MsSeek(xFilial("SF4") + SD2->D2_TES)
				If SF4->F4_DUPLIC == 'S' // Verifica se gera duplicata
					//Grava TRQSD2
					DbSelectArea("TRQSD2")
					RecLock("TRQSD2",.T.)
					TRQSD2->FILIAL   := SD2->D2_FILIAL
					TRQSD2->VENDEDOR := SD2->D2_VEND1
					TRQSD2->EMISSAO  := SD2->D2_EMISSAO
					TRQSD2->PRODUTO  := SD2->D2_COD
					TRQSD2->GRUPO    := SD2->D2_GRUPO
					TRQSD2->DOC		 := SD2->D2_DOC
					TRQSD2->SERIE	 := SD2->D2_SERIE
					TRQSD2->ITEM     := SD2->D2_ITEM
					TRQSD2->QUANT    := SD2->D2_QUANT
					TRQSD2->TOTAL    := SD2->D2_TOTAL
					DbSelectArea("TRQSD2")
					MsUnlock()
				Endif
			Endif
			DbSelectArea("SD2")
			DbSkip()
		Else
			DbSelectArea("SD2")
			DbSkip()
		Endif
	End
#ENDIF

// Le arquivo de Trabalho TRQSD2 para calcular Total Vendido, Total de Vendas e Itens Vendidos
// Por FILIAL + VENDEDOR, totalizando por EMISSAO

DbSelectArea("TRQSD2")
DbGoTop()

cChaveTRQ := TRQSD2->FILIAL + TRQSD2->VENDEDOR + DTOS(TRQSD2->EMISSAO)
cChaveDoc := TRQSD2->FILIAL + TRQSD2->VENDEDOR + DTOS(TRQSD2->EMISSAO) + TRQSD2->DOC + TRQSD2->SERIE

While !Eof("TRQSD2")
	nTTVendido := 0
	nTTItens := 0
	nTTVendas := 0
	nTTDevolv := 0
	While !Eof("TRQSD2") .And. TRQSD2->FILIAL + TRQSD2->VENDEDOR + DtoS(TRQSD2->EMISSAO) == cChaveTRQ
		
		nTTVendido += TRQSD2->TOTAL
		
		//Verifica se D2_COD é um Produto-KIT e expande
		DbSelectArea("PB5")
		DbSetOrder(1)
		DbGoTop()
		If xFilial("PB5") = "  "
			cFilPB5 := xFilial("PB5")
		Else
			cFilPB5 := TRQSD2->FILIAL
		Endif
		If MsSeek( cFilPB5 +TRQSD2->PRODUTO) // Se o Produto for Kit
			//Expande o kit para calcular o numero de itens
			While !Eof("PB5") .And. PB5->PB5_CODKIT == TRQSD2->PRODUTO
				nTTItens += 1
				DbSkip()
			End
		Else
			nTTItens += 1
		Endif
		
		//Verifica se houve devoluções e abate as devolucoes do TTVendido
		// Nao abate as devolucoes de Vendas Realizadas e Itens Vendidos
		DbSelectArea("SD1")
		DbOrderNickName("KEXSD13") // FILIAL + NFORI + SERIORI + ITEMORI
		DbGoTop()
		If MsSeek(TRQSD2->FILIAL+TRQSD2->DOC+TRQSD2->SERIE+TRQSD2->ITEM)
			DbSelectArea("SF1")
			DbSetOrder(1)
			If MsSeek(SD1->D1_FILIAL+SD1->D1_DOC)
				If SF1->F1_TIPO == 'D'
					nTTDevolV += SD1->D1_TOTAL
				Endif
			Endif
		Endif
		
		DbSelectArea("TRQSD2")
		DbSkip()
	End
	
	TRQSD2->(DbSkip(-1))
	
	// Calcula Número de Vendas Realizadas
	DbSelectArea("SF2")
	DbOrderNickName("KEXSF24") // FILIAL + VENDEDOR + DTOS(EMISSAO) + DOC + SERIE
	DbGoTop()
	If MsSeek(cChaveDoc)
		While !Eof("SF2") .And. SF2->F2_FILIAL + SF2->F2_VEND1 + DtoS(SF2->F2_EMISSAO) == Left(cChaveDoc,16)
			nTTVendas += 1
			DbSelectArea("SF2")
			DbSkip()
		End
	Endif
	DbSelectArea("TRQSD2")
	
	Aadd(aTotais, {TRQSD2->FILIAL + TRQSD2->VENDEDOR + DtoS(TRQSD2->EMISSAO),(nTTVendido-nTTDevolv),nTTVendas,nTTItens})
	nTTVendido := 0
	nTTDevolv := 0
	nTTVendas := 0
	nTTItens := 0
	DbSkip()
	cChaveTRQ := TRQSD2->FILIAL + TRQSD2->VENDEDOR + DtoS(TRQSD2->EMISSAO)
	cChaveDoc := TRQSD2->FILIAL + TRQSD2->VENDEDOR + DTOS(TRQSD2->EMISSAO) + TRQSD2->DOC + TRQSD2->SERIE
End

// CRIA ARQUIVO DE TRABALHO
cFileTRB := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRb,"TRB",.F.,.F.)

DbSelectArea("TRB")

//GRAVA ARQUIVO DE TRABALHO

For nTotais := 1 To Len(aTotais)
	
	DbSelectArea("TRB")
	RecLock("TRB",.T.)
	
	TRB->TR_FILIAL   := Left(aTotais[nTotais][1],2)
	TRB->TR_CODVEND  := Substr(aTotais[nTotais][1],3,6)
	TRB->TR_NOMVEND  := If (xFilial("SA3") = '  ', Posicione("SA3", 1, xFilial("SA3") + Substr(aTotais[nTotais][1],3,6), "A3_NREDUZ"), Posicione("SA3",1,Left(aTotais[nTotais][1],2) + Substr(aTotais[nTotais][1],3,6),"A3_NREDUZ"))
	TRB->TR_DATVEND  := StoD(Right(aTotais[nTotais][1],8))
	TRB->TR_TOTVEND  := aTotais[nTotais][2]
	TRB->TR_NUMVEND  := aTotais[nTotais][3]
	TRB->TR_TTITEM   := aTotais[nTotais][4]
	TRB->TR_ULTRA    := Totaliza("U",Left(aTotais[nTotais][1],2),Substr(aTotais[nTotais][1],3,6),Substr(aTotais[nTotais][1],9,8))
	TRB->TR_FILMES   := Totaliza("F",Left(aTotais[nTotais][1],2),Substr(aTotais[nTotais][1],3,6),Substr(aTotais[nTotais][1],9,8))
	TRB->TR_REVEL    := Totaliza("R",Left(aTotais[nTotais][1],2),Substr(aTotais[nTotais][1],3,6),Substr(aTotais[nTotais][1],9,8))
	TRB->TR_MEDIA    := If(aTotais[nTotais][3] = 0, 0, aTotais[nTotais][2] / aTotais[nTotais][3])
	TRB->TR_IT_VEND  := If(aTotais[nTotais][4] = 0, 0, aTotais[nTotais][2] / aTotais[nTotais][4])
	TRB->TR_TXFILME :=  If(TRB->TR_REVEL = 0, 0, TRB->TR_FILMES/TRB->TR_REVEL)
	TRB->TR_TXULTRA  := If (TRB->TR_FILMES = 0, 0, TRB->TR_ULTRA/TRB->TR_FILMES)
	
	MsUnlock()
	
Next




Titulo  := STR0003 + If (mv_par12 = 1, STR0004, STR0005) //"Relatório de Desempenho Diário dos Vendedores - "###"Analitico"###"Sintetico"

cCabec1 := Space(50) + STR0006 + Space(42) + STR0007 //"Vendas     Itens"###"Itens  %Filmes"
cCabec2 := STR0008 + Space(20) + STR0009 //"Vendedor"###"Data     TT.Vendido Realizadas Vendidos Qt.Ultra TT.Filmes TT.Rev. Venda/Media p/Venda p/Revel. Tx Ultra"

DbSelectArea("TRB")
DbGoTop()

DbSelectArea("SM0")
DbSetOrder(1)
MsSeek(cEmpAnt+TRB->TR_FILIAL)
RestArea(aAreaSM0)

DbSelectArea("TRB")

//Implementado por Luiz Enrique  - 25/11/2004	- 14:00 hs
If	RecCount()	==	0
	DbCloseArea()
	MsgInfo(OemToAnsi(STR0027))	//	"Nao existem Dados para os Parametros Selecionados. Verifique."
	// Fecha Arquivo de Trabalho
	#IFDEF TOP
		DbSelectArea("TRQ")
		DbCloseArea()
	#ENDIF
	
	DbSelectArea("TRQSD2")
	DbCloseArea()
	
	Return
Endif
//****************************************************************************************************

cChaveVend := TRB->TR_CODVEND + TRB->TR_NOMVEND

While !Eof()
	
	If Li > 55
		Cabec(Titulo,cCabec1,cCabec2,Nomeprog,Tamanho,15)
	Endif
	
	nTVVendido += TRB->TR_TOTVEND
	nTVVendas  += TRB->TR_NUMVEND
	nTVItens   += TRB->TR_TTITEM
	nTVUltra   += TRB->TR_ULTRA
	nTVFilmes  += TRB->TR_FILMES
	nTVRevel   += TRB->TR_REVEL
	nTVMedia   += TRB->TR_MEDIA
	nTVItVen   += TRB->TR_IT_VENDA
	nTVTxFil   += TRB->TR_TXFILME
	nTVTxUlt   += TRB->TR_TXULTRA
	
	If TRB->TR_FILIAL <> Left(cChaveFil,2) // Quebra de Filial
		Li := Li + 2
		DbSelectArea("SM0")
		DbSetOrder(1)
		MsSeek(cEmpAnt+TRB->TR_FILIAL)
		If TRB->TR_FILIAL <> Left(cChaveFil,2)
			@ Li,01 PSAY "FILIAL: " + TRB->TR_FILIAL + SM0->M0_NOME
		Endif
		If mv_par12 = 1
			Li := Li +2
		Else
			Li := Li +3
		Endif
	Endif
	cChaveFil := TRB->TR_FILIAL + SM0->M0_NOME
	RestArea(aAreaSM0)
	
	DbSelectArea("TRB")
	
	If mv_par12 = 1 // Analitico
		@Li,01 PSAY TRB->TR_CODVEND + "-" + TRB->TR_NOMVEND
		@Li,26 PSAY TRB->TR_DATVEND
		@Li,39 PSAY TRB->TR_TOTVEND   Picture "@E 999,999.99"
		@Li,51 PSAY TRB->TR_NUMVEND   Picture "@E 9,999"
		@Li,59 PSAY TRB->TR_TTITEM    Picture "@E 99,999"
		@Li,69 PSAY TRB->TR_ULTRA     Picture "@E 9,999"
		@Li,79 PSAY TRB->TR_FILMES    Picture "@E 9,999"
		@Li,88 PSAY TRB->TR_REVEL     Picture "@E 9,999"
		@Li,94 PSAY TRB->TR_MEDIA    Picture "@E 99,999.99"
		@Li,106 PSAY TRB->TR_IT_VENDA Picture "@E 99,999"
		@Li,115 PSAY TRB->TR_TXFILME  Picture "@E 999.99"
		@Li,124 PSAY TRB->TR_TXULTRA  Picture "@E 999.99"
		
		Li := Li + 1
		
	Else  // Sintetico
		
	Endif
	cChaveVend := TRB->TR_CODVEND + TRB->TR_NOMVEND
	cChaveFil  := TRB->TR_FILIAL + SM0->M0_NOME
	DbSkip()
	If TRB->TR_CODVEND <> Left(cChaveVend,6) // Quebra de Vendedor
		
		nTFVendido += nTVVendido
		nTFVendas  += nTVVendas
		nTFItens   += nTVItens
		nTFUltra   += nTVUltra
		nTFFilmes  += nTVFilmes
		nTFRevel   += nTVRevel
		nTFMedia   += nTVMedia
		nTFItVen   += nTVItVen
		nTFTxFil   += nTVTxFil
		nTFTxUlt   += nTVTxUlt
		
		Li := Li + 1
		
		// Imprime o TOTAL POR VENDEDOR
		
		If mv_par12 = 2
			Li := Li - 2
		Endif
		@Li,01 PSAY STR0010 + Right(cChaveVend,Len(cChaveVend)-6)   //"TOTAL VENDEDOR: "
		@Li,33 PSAY "-->"
		
		@Li,36 PSAY nTVVendido Picture "@E 99,999,999.99"
		@Li,50 PSAY nTVVendas  Picture "@E 99,999"
		@Li,58 PSAY nTVItens   Picture "@E 999,999"
		@Li,68 PSAY nTVUltra   Picture "@E 99,999"
		@Li,78 PSAY nTVFilmes  Picture "@E 99,999"
		@Li,87 PSAY nTVRevel   Picture "@E 99,999"
		@Li,93 PSAY nTVMedia   Picture "@E 999,999.99"
		@Li,105 PSAY nTVItVen  Picture "@E 999,999"
		@Li,115 PSAY nTVTxFil  Picture "@E 999.99"
		@Li,124 PSAY nTVTxUlt  Picture "@E 999.99"
		
		nTVVendido := 0
		nTVVendas  := 0
		nTVItens   := 0
		nTVUltra   := 0
		nTVFilmes  := 0
		nTVRevel   := 0
		nTVMedia   := 0
		nTVItVen   := 0
		nTVTxFil   := 0
		nTVTxUlt   := 0
		
		Li := Li + 2
		
	Endif
	If TRB->TR_FILIAL <> Left(cChaveFil,2) // Quebra de Filial
		
		nTGVendido += nTFVendido
		nTGVendas  += nTFVendas
		nTGItens   += nTFItens
		nTGUltra   += nTFUltra
		nTGFilmes  += nTFFilmes
		nTGRevel   += nTFRevel
		nTGMedia   += nTFMedia
		nTGItVen   += nTFItVen
		nTGTxFil   += nTFTxFil
		nTGTxUlt   += nTFTxUlt
		
		// Imprime o TOTAL POR FILIAL
		If mv_par12 = 1
			Li := Li - 1
		Endif
		@Li,01 PSAY STR0011 + Left(cChaveFil,2) + "-" + Right(cChaveFil,Len(cChaveFil)-2)  //"TOTAL FILIAL: "
		@Li,33 PSAY "-->"
		
		@Li,36 PSAY nTFVendido Picture "@E 99,999,999.99"
		@Li,50 PSAY nTFVendas  Picture "@E 99,999"
		@Li,58 PSAY nTFItens   Picture "@E 999,999"
		@Li,68 PSAY nTFUltra   Picture "@E 99,999"
		@Li,78 PSAY nTFFilmes  Picture "@E 99,999"
		@Li,87 PSAY nTFRevel   Picture "@E 99,999"
		@Li,93 PSAY nTFMedia   Picture "@E 999,999.99"
		@Li,105 PSAY nTFItVen  Picture "@E 999,999"
		@Li,115 PSAY nTFTxFil  Picture "@E 999.99"
		@Li,124 PSAY nTFTxUlt  Picture "@E 999.99"
		
		nTFVendido := 0
		nTFVendas  := 0
		nTFItens   := 0
		nTFUltra   := 0
		nTFFilmes  := 0
		nTFRevel   := 0
		nTFMedia   := 0
		nTFItVen   := 0
		nTFTxFil   := 0
		nTFTxUlt   := 0
		
	Endif
End

// Imprime o TOTAL GERAL
Li := Li + 1
@Li,01 PSAY STR0012  //"TOTAL GERAL: "
@Li,33 PSAY "-->"

@Li,36 PSAY nTGVendido Picture "@E 99,999,999.99"
@Li,50 PSAY nTGVendas  Picture "@E 99,999"
@Li,58 PSAY nTGItens   Picture "@E 999,999"
@Li,68 PSAY nTGUltra   Picture "@E 99,999"
@Li,78 PSAY nTGFilmes  Picture "@E 99,999"
@Li,87 PSAY nTGRevel   Picture "@E 99,999"
@Li,93 PSAY nTGMedia   Picture "@E 999,999.99"
@Li,105 PSAY nTGItVen  Picture "@E 999,999"
@Li,115 PSAY nTGTxFil  Picture "@E 999.99"
@Li,124 PSAY nTGTxUlt  Picture "@E 999.99"

Set Device To Screen

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos de trabalho                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea('TRB')
DbCloseArea()
#IFNDEF TOP
   Ferase( cFileTRB+GetDBExtension() )
   Ferase( cFileTRB+OrdBagExt() )
#ENDIF
If ( aReturn[5] == 1 )
	Set Printer TO
	DbCommitAll()
	OurSpool(wnRel)
EndIf

MS_FLUSH()

#IFDEF TOP
	DbSelectArea("TRQ")
	DbCloseArea()
#ENDIF
DbSelectArea("TRQSD2")
DbCloseArea()

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Cristiane Moreto       ³ Data ³20.10.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSX1(cPerg)

PutSx1 (cPerg,"01","Filial De ?"                       ,"De sucursal ?"                     ,"From branch ?"                    ,"mv_ch1","C",02,0,0,"G",,"SM0",,,"mv_par01")
PutSx1 (cPerg,"02","Filial Ate ?"                      ,"A sucursal ?"                      ,"To branch ?"                      ,"mv_ch2","C",02,0,0,"G",,"SM0",,,"mv_par02")
PutSx1 (cPerg,"03","Periodo De ?"                      ,"De periodo ?"                      ,"From period ?"                    ,"mv_ch3","D",08,0,0,"G",,     ,,,"mv_par03")
PutSx1 (cPerg,"04","Periodo Ate ?"                     ,"A periodo ?"                       ,"To period ?"                      ,"mv_ch4","D",08,0,0,"G",,     ,,,"mv_par04")
PutSx1 (cPerg,"05","Grupos de Produtos De ?"           ,"De grupos de productos ?"          ,"From product group ?"             ,"mv_ch5","C",04,0,0,"G",,"SBM",,,"mv_par05")
PutSx1 (cPerg,"06","Grupos de Produtos Ate ?"          ,"A grupos de productos ?"           ,"To product group ?"               ,"mv_ch6","C",04,0,0,"G",,"SBM",,,"mv_par06")
PutSx1 (cPerg,"07","Grupos Referentes a Filmes ?"      ,"Grupos referentes a peliculas ?"   ,"Groups referring to films ?"      ,"mv_ch7","C",60,0,0,"G",,     ,,,"mv_par07")
PutSx1 (cPerg,"08","Grupos Referentes Filmes Ultra?"   ,"Grupos referentes pelic. Ultra?"   ,"Groups referring to Ultra films ?","mv_ch8","C",60,0,0,"G",,     ,,,"mv_par08")
PutSx1 (cPerg,"09","Grupos Referentes a Revelacoes ?"  ,"Grupos referentes a revelaciones ?","Groups referring to developings ?","mv_ch9","C",60,0,0,"G",,     ,,,"mv_par09")
PutSx1 (cPerg,"10","Vendedor De ?"                     ,"De vendedor ?"                     ,"From sales representative ?"      ,"mv_cha","C",06,0,0,"G",,"SA3",,,"mv_par10")
PutSx1 (cPerg,"11","Vendedor Ate ?"                    ,"A vendedor ?"                      ,"To sales representative ?"        ,"mv_chb","C",06,0,0,"G",,"SA3",,,"mv_par11")
PutSx1 (cPerg,"12","Tipo ?"                            ,"Tipo ?"                            ,"Type ?"                           ,"mv_chc","N",01,0,0,"C",,     ,,,"mv_par12","Analitico","Analitico","Detailed",,"Sintetico","Sintetico","Summarized")

Return(Nil)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TotFilmes ³ Autor ³Cristiane Moreto       ³ Data ³31.10.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula qtde de filmes e filmes ultra vendidos, e revelacoes³±±
±±³          ³realizadas.                                                 ³±±
±±³          ³Se existirem kits nao expandidos no SD2, ele sera expandido ³±±
±±³          ³para considerar o grupo do produto que forma o kit e nao o  ³±±
±±³          ³grupo relacionado ao codigo do kit.                         ³±±
±±³          ³Se mv_par07 (Grupos Referentes a Filmes) nao for preenchido ³±±
±±³          ³as colunas TT.Filmes, %Filmes p/Revel. e Tx.Ultra do        ³±±
±±³          ³Relatorio serao zeradas.                                    ³±±
±±³          ³Se mv_par08 (Grupos Referentes a Filmes Ultra )nao for      ³±±
±±³          ³preenchido, as coluna QT.Ultra e Tx.Ultra do Relatorio      ³±±
±±³          ³serao zeradas.                                              ³±±
±±³          ³Se mv_par09 (Grupos Referentes a Revelacoes )nao for        ³±±
±±³          ³preenchido, as colunas TT.Rev e %Filmes p/Revel. do         ³±±
±±³          ³Relatorio serao zeradas.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//

Function Totaliza(cTipo,cTRQFil,cTRQVend,dTRQEmis)


Local nTotSD2 := 0
Local nTotSD1 := 0
Local nTotKSD2 := 0
Local nTotKSD1 := 0
Local nTotGrp := 0
Local nTot := 0
Local nTotDev := 0
Local cGrupo1  := "'"
Local cGrupo2  := ""
Local cQuery := ""
Local aAREATRQ := GetArea("TRQSD2")

If cTipo = "F" // Filme
	If !Empty(mv_par07)
		cGrupo1 += Alltrim(mv_par07)
	Endif
Endif

If cTipo = "U" // Ultra
	If !Empty(mv_par08)
		cGrupo1 += Alltrim(mv_par08)
	Endif
Endif

If cTipo = "R" // Revelacao
	If !Empty(mv_par09)
		cGrupo1 += Alltrim(mv_par09)
	Endif
Endif

cGrupo2 := cGrupo1

While Rat('/',cGrupo2) <> 0
	cGrupo2 := Left( cGrupo1, Rat('/',cGrupo1)-1 ) + "','" + Right( cGrupo1, Len(cGrupo1)-Rat('/',cGrupo1) )
	cGrupo1 := cGrupo2
End
cGrupo1 += "'"

DbSelectArea("TRQSD2")
DbGoTop()
If MsSeek(cTRQFil+cTRQVend+dTRQEmis)
	While !Eof("TRQSD2") .And. TRQSD2->FILIAL+TRQSD2->VENDEDOR+Dtos(TRQSD2->EMISSAO) == cTRQFil+cTRQVend+dTRQEmis
		DbSelectArea("PB5")
		DbSetOrder(1)
		DbGoTop()
		If xFilial("PB5") = "  "
			cFilPB5 := xFilial("PB5")
		Else
			cFilPB5 := TRQSD2->FILIAL
		Endif
		If MsSeek(cFilPB5+TRQSD2->PRODUTO) // Se o Produto for kit
			// Expande o kit para calcular a quantidade
			While !Eof("PB5") .And. PB5->PB5_CODKIT == TRQSD2->PRODUTO
				DbSelectArea("SB1")
				DbSetOrder(1)
				If MsSeek(xFilial("SB1")+PB5->PB5_CODPRO)
					If "'" +SB1->B1_GRUPO + "'" $(cGrupo1)
						nTotKSD2 += If(PB5->PB5_FIXVAR = 'F', PB5->PB5_QUANT, PB5->PB5_QUANT * TRQSD2->QUANT )
					Endif
				Endif
				DbSelectArea("PB5")
				DbSkip()
			End
			// Verifica se houve devolucoes de produtos que sejam kits
			DbSelectArea("SD1")
			DbOrderNickName("KEXSD13") // FILIAL + NFORI + SERIORI + ITEMORI
			DbGoTop()
			If MsSeek(TRQSD2->FILIAL+TRQSD2->DOC+TRQSD2->SERIE+TRQSD2->ITEM)
				//					If  "'" +SD1->D1_GRUPO + "'" $(cGrupo1)
				DbSelectArea("SF1")
				DbSetOrder(1)
				If MsSeek(SD1->D1_FILIAL+SD1->D1_DOC)
					If SF1->F1_TIPO == 'D'
						//Expandir kits para calcular quantidade devolvida
						DbSelectArea("PB5")
						DbSetOrder(1)
						If MsSeek(cFilPB5+SD1->D1_COD)
							While !Eof("PB5") .And. PB5->PB5_FILIAL+PB5->PB5_CODKIT == cFilPB5+SD1->D1_COD
								DbSelectArea("SB1")
								DbSetOrder(1)
								If MsSeek(xFilial("SB1")+PB5->PB5_CODPRO)
									If "'" +SB1->B1_GRUPO + "'" $(cGrupo1)
										nTotKSD1 += If(PB5->PB5_FIXVAR = 'F',PB5->PB5_QUANT,PB5->PB5_QUANT*SD1->D1_QUANT)
									Endif
								Endif
								DbSelectArea("PB5")
								DbSkip()
							End
						Endif
					Endif
				Endif
				//					Endif
			Endif
		Else
			// Se o produto não for kit
			If "'" +TRQSD2->GRUPO + "'" $(cGrupo1)
				nTotSD2 += TRQSD2->QUANT
			Endif
			
			//Verifica se houve devolucoes de produtos que nào sejam kits
			DbSelectArea("SD1")
			DbOrderNickName("KEXSD13")
			DbGoTop()
			If MsSeek(TRQSD2->FILIAL+TRQSD2->DOC+TRQSD2->SERIE+TRQSD2->ITEM)
				If "'"+SD1->D1_GRUPO + "'" $(cGrupo1)
					DbSelectArea("SF1")
					DbSetOrder(1)
					If MsSeek(SD1->D1_FILIAL+SD1->D1_DOC)
						If SF1->F1_TIPO == 'D'
							nTotSD1 += SD1->D1_TOTAL
						Endif
					Endif
				Endif
			Endif
			
		Endif
		DbSelectArea("TRQSD2")
		DbSkip()
	End
Endif
nTotGrp := (nTotSD2-nTotSD1)+(nTotKSD2-nTotKSD1)



RestArea(aAreaTRQ)
Return(nTotGrp)

/*
L A Y O U T   A N A L I T I C O

012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
____________________________________________________________________________________________________________________________________
Vendas    Itens                                           Itens  %Filmes
Vendedor                   Data      TT.Vendido Realizadas Vendidos Qt.Ultra TT.Filmes TT.Rev. Venda/Media p/Venda p/Revel. Tx.Ultra
____________________________________________________________________________________________________________________________________

FILIAL: 01-AAAAAAAAAA

000001-AAAAAAAAAAAAAAA 01/09/04      999.999,99    9.999    99.999    9.999     9.999   9.999   99.999,99  99.999   999.99    99.999
000001-AAAAAAAAAAAAAAA 02/09/04      999.999,99    9.999    99.999    9.999     9.999   9.999   99.999,99  99.999   999.99    99.999

TOTAL VENDEDOR: AAAAAAAAAAAAAAA   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999

000002-BBBBBBBBBBBBBBB 02/09/04      999.999,99    9.999    99.999    9.999     9.999   9.999   99.999,99  99.999   999.99    99.999
000002-BBBBBBBBBBBBBBB 03/09/04      999.999,99    9.999    99.999    9.999     9.999   9.999   99.999,99  99.999   999.99    99.999

TOTAL VENDEDOR: BBBBBBBBBBBBBBB   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999
TOTAL FILIAL: 01 - AAAAAAAAAA     99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999

FILIAL: 02-BBBBBBBBBB

111111-CCCCCCCCCCCCCCC 01/09/04      999.999,99    9.999    99.999    9.999     9.999   9.999   99.999,99  99.999   999.99    99.999
111111-CCCCCCCCCCCCCCC 02/09/04      999.999,99    9.999    99.999    9.999     9.999   9.999   99.999,99  99.999   999.99    99.999

TOTAL VENDEDOR: CCCCCCCCCCCCCCC   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999
TOTAL FILIAL: 02 - BBBBBBBBBB     99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999

TOTAL GERAL:                      99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999




L A Y O U T   S I N T E T I C O

012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
____________________________________________________________________________________________________________________________________
Vendas    Itens                                           Itens  %Filmes
Vendedor                   Data      TT.Vendido Realizadas Vendidos Qt.Ultra TT.Filmes TT.Rev. Venda/Media p/Venda p/Revel. Tx.Ultra
____________________________________________________________________________________________________________________________________

FILIAL: 01-AAAAAAAAAA

TOTAL VENDEDOR: AAAAAAAAAAAAAAA   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999
TOTAL VENDEDOR: BBBBBBBBBBBBBBB   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999

TOTAL FILIAL: 01 - AAAAAAAAAA     99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999

FILIAL: 02-BBBBBBBBBB

TOTAL VENDEDOR: AAAAAAAAAAAAAAA   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999
TOTAL VENDEDOR: BBBBBBBBBBBBBBB   99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999

TOTAL FILIAL: 02 - BBBBBBBBBB     99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999
TOTAL GERAL:                      99.999.999,99   99.999   999.999   99.999    99.999  99.999  999.999,99 999.999   999.99    99.999
*/
