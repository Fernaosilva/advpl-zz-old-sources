#include "rwmake.ch" 
#include "KEXA540.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXA540	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 16.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Importacao dos arquivos das Lojas para o RESTES			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 	 					                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA540()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao das variaveis									                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aEstrut,nPos,aValCampo,lNovo
Private nPosCampo,VlrGrava,oLeTxt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de processamento.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 200,1 TO 380,380 DIALOG oLeTxt TITLE OemToAnsi(STR0009)  //"Processamento de Interface Texto"

@ 10,005 Say OemToAnsi(STR0010) //" Este programa ira efetuar a leitura de um arquivo de Texto Padrao     "
@ 18,005 Say OemToAnsi(STR0011) //" gerado a partir da base de dados das lojas para importar para a       "
@ 26,005 Say OemToAnsi(STR0012) //" base da Retes.	                                                       "
@ 34,005 Say OemToANsi(STR0013) //" Os arquivos devem estar gravados como : <alias>.TXT                   "
@ 42,005 Say OemToAnsi(STR0014) //" Exemplo : SA1.TXT  (Cadastro de Clientes)                             "                  

@ 75,098 BMPBUTTON TYPE 01 ACTION OkLeTxt()
@ 75,128 BMPBUTTON TYPE 02 ACTION Close(oLeTxt)

Activate Dialog oLeTxt Centered

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ OkLeTxt	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 16.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao chamada pelo botao OK na tela inicial de proces-    ³±±
±±³			 ³ samento.																	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OkLeTxt()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao das variaveis									                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCdxAxs,cArqSx2,cIndSx2,lRet
Local x
Local _cSX2Filtro := SX2->(DbFilter())

Private cArqTxt
Private nHdlTxt
Private cEol
Private nTmLinha,nTamTot
Private nCont,nLidos
Private xBuffer
Private cAlias,nSeq
Private aArqs   := {}, aLog := {}
Private cDir,cArquivo,cFile,cNomFile
Private lCanc   := .F.,nRegs := 0
Private oLeBrowse, nOpc := 1
Private cMensagem  := ""
Private lAbortPrint:=.F.,cChave := ""
Private cIndRET,cChavRET,nIndRET
Private oLeArq
Private nOpcoes := 1
Private aOpcoes := {OemToAnsi(STR0114),OemToAnsi(STR0115)}  //"Versao 1 - (KEXA540.DBF)"   "Versao 2 - (KEXA541.DBF)"
Private aCampoPA1:={},aCampoPA2:={},aCampoPA3:={},aCampoPA4:={},aCampoPA5:={},aCampoPA6:={},aCampoPA7:={},aCampoPA8:={},aCampoPA9:={}
Private aCampoPB1:={},aCampoPB2:={},aCampoPB3:={},aCampoPB4:={},aCampoPB5:={},aCampoPB6:={},aCampoPB8:={},aCampoPB9:={}
Private aCampoPC1:={},aCampoPC2:={},aCampoPC3:={},aCampoPC4:={},aCampoPC5:={},aCampoPC6:={},aCampoPC7:={},aCampoPC8:={},aCampoPC9:={}
Private aCampoPD1:={},aCampoPD2:={},aCampoPD3:={}
Private aCampoSA1:={},aCampoSA2:={},aCampoSA3:={},aCampoSA4:={},aCampoSA6:={},aCampoSA9:={},aCampoSAB:={},aCampoSAE:={},aCampoSAF:={}
Private aCampoSAH:={},aCampoSAI:={},aCampoSAJ:={}
Private aCampoSB0:={},aCampoSB1:={},aCampoSB2:={},aCampoSB4:={},aCampoSB5:={},aCampoSB6:={},aCampoSB9:={},aCampoSBA:={},aCampoSBE:={}
Private aCampoSBF:={},aCampoSBH:={},aCampoSBI:={}
Private aCampoSC5:={},aCampoSC6:={},aCampoSC7:={},aCampoSC8:={},aCampoSC9:={}
Private aCampoSD1:={},aCampoSD2:={},aCampoSD3:={}
Private aCampoSE1:={},aCampoSE2:={},aCampoSE3:={},aCampoSE4:={},acampoSED:={},aCampoSEF:={}
Private aCampoSF1:={},aCampoSF2:={},aCampoSF3:={},aCampoSF4:={},aCampoSF5:={}
Private aCampoSG1:={}
Private aCampoSL1:={},aCampoSL2:={},aCampoSL4:={}
Private aCampoSM2:={}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela para escolha do Browse						                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 200,1 TO 350,300 DIALOG oLeBrowse TITLE OemToAnsi(STR0009)  //"Processamento de Interface Texto"

@ 08,005 Say OemToAnsi(STR0015) //" Escolha o diretorio para onde foram copiados os "
@ 16,005 Say OemToAnsi(STR0016) //" arquivos gerados pelas Lojas.                   "
@ 35,005 Get cDir   Size 100,8 When .F.

@ 35,118 BUTTON "BROWSE"   SIZE 30,10 ACTION (cDir := BuscaDir())
@ 60,088 BMPBUTTON TYPE 01 ACTION (IIF(!Empty(cDir),Close(OleBrowse),.F.))
@ 60,118 BMPBUTTON TYPE 02 ACTION (Close(oLeBrowse),Close(oLeTxt),nOpc := 2)

Activate Dialog oLeBrowse Centered

If nOpc == 2
	Return
EndIf

If !lCanc
	If !MsgYesNo(OemToAnsi(STR0017),OemToAnsi(STR0000))  //"Confirma a importacao dos dados ?","Atencao!"
		Close(oLeTxt)
	   Return
	EndIf
Else
   Close(oLeTxt)
   Return
EndIf
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Escolha da Versao do LayOut do Texto                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
@ 200,1 TO 350,300 DIALOG oLeArq TITLE OemToAnsi(STR0009)  //"Processamento de Interface Texto"

@ 08,005 Say OemToAnsi(STR0113)  //"Escolha a versao do LayOut para a Importacao."
@ 25,005  Radio aOpcoes Var nOpcoes

@ 60,088 BMPBUTTON TYPE 01 ACTION (Close(oLeArq))
@ 60,118 BMPBUTTON TYPE 02 ACTION (Close(oLeArq),Close(oLeTxt),nOpc := 2)

Activate Dialog oLeArq Centered

If nOpc == 2
	Return
EndIf
If nOpcoes == 1
	cFile    := "KEXA540.DBF"
	cNomFile := "KEXA540"
Else
	cFile    := "KEXA541.DBF"
	cNomFile := "KEXA541"
EndIf
*/
//Foi substituida a escolha do layout pelo ultimo
cFile    := "KEXA541.DBF"
cNomFile := "KEXA541"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta indice do arquivo de Layout													   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cFile)
	DbUseArea(.T.,,cNomFile,"RET",.F.,.F.)
	cIndRET := CriaTrab(NIL,.f.)
	DbSelectArea("RET")
	cChavRET:= "X3_ARQUIVO+X3_ORDEM"
	IndRegua("RET",cIndRET,cChavRET,,, STR0018)  //"Selecionando Registros...."
Else
	MsgBox(OemToAnsi(STR0019),OemToAnsi(STR0000))
			 //"Nao Existe o Arquivo de Lay-Out := "+cNomFile+CHR(13)+;
			 //"Nao podera ser executada a importacao","Atencao!"
	Close(oLeTxt)			 
	Return		 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Arquivos das Loja a serem importados para o Retes                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aArqs, {"PA1.TXT","PA1",1,STR0036}) //"Cabecalho de Envelopes"
Aadd(aArqs, {"PA2.TXT","PA2",1,STR0037}) //"Itens do Envelope"
Aadd(aArqs, {"PA3.TXT","PA3",1,STR0038}) //"Cabecalho da Guia de Remessa"
Aadd(aArqs, {"PA4.TXT","PA4",1,STR0039}) //"Itens da Guia de Remessa"
Aadd(aArqs, {"PA5.TXT","PA5",1,STR0040}) //"Historico de Envelopes"
Aadd(aArqs, {"PA6.TXT","PA6",1,STR0041}) //"Inventario de Envelopes"
Aadd(aArqs, {"PA7.TXT","PA7",1,STR0042}) //"Codigo de Barras"
Aadd(aArqs, {"PA8.TXT","PA8",1,STR0043}) //"Arquivo de Perdas"
Aadd(aArqs, {"PA9.TXT","PA9",1,STR0044}) //"Arquivo de Promocoes"
Aadd(aArqs, {"PB1.TXT","PB1",1,STR0045}) //"Clientes da Promocao"
Aadd(aArqs, {"PB2.TXT","PB2",1,STR0046}) //"Produtos da Promocao"
Aadd(aArqs, {"PB3.TXT","PB3",1,STR0047}) //"Quantidades e Brindes da Promocao"
Aadd(aArqs, {"PB4.TXT","PB4",1,STR0048}) //"Itens do Layout da Nota Fiscal"
Aadd(aArqs, {"PB5.TXT","PB5",1,STR0049}) //"Cadastro de Kits"
Aadd(aArqs, {"PB6.TXT","PB6",1,STR0050}) //"Batimento de Caixa"
Aadd(aArqs, {"PB8.TXT","PB8",1,STR0051}) //"Contadores Minilab"
Aadd(aArqs, {"PB9.TXT","PB9",1,STR0052}) //"Cabecalho do Layout da Nota Fiscal"
Aadd(aArqs, {"PC1.TXT","PC1",1,STR0053}) //"Cabecalho de Boleto Bancario"
Aadd(aArqs, {"PC2.TXT","PC2",1,STR0054}) //"Itens de Boleto Bancario"
Aadd(aArqs, {"PC3.TXT","PC3",1,STR0055}) //"Controle de Impressao de Envelopes"
Aadd(aArqs, {"PC4.TXT","PC4",1,STR0056}) //"Conversao Unidade de Produto"
Aadd(aArqs, {"PC5.TXT","PC5",1,STR0057}) //"Cadastro de Grupo de Vendedores"
Aadd(aArqs, {"PC6.TXT","PC6",1,STR0058}) //"Cadastro de Situacoes de Envelopes"
Aadd(aArqs, {"PC7.TXT","PC7",1,STR0059}) //"Especie de Produto"
Aadd(aArqs, {"PC8.TXT","PC8",1,STR0060}) //"Cabecalho da Configuracao de Envelopes"
Aadd(aArqs, {"PC9.TXT","PC9",1,STR0061}) //"Itens da Configuracao de Envelopes"
Aadd(aArqs, {"PD1.TXT","PD1",1,STR0062}) //"Cadastro de Arquivamentos"
Aadd(aArqs, {"PD2.TXT","PD2",1,STR0063}) //"Cadastro de Rotas"
Aadd(aArqs, {"PD3.TXT","PD3",1,IIf(cPaisLoc == "SAL",STR0116,STR0064)}) //"Cadastro de Ramo de Atividade"
Aadd(aArqs, {"SA1.TXT","SA1",1,STR0065}) //"Cadastro de Clientes"
Aadd(aArqs, {"SA2.TXT","SA2",1,STR0066}) //"Cadastro de Fornecedores"
Aadd(aArqs, {"SA3.TXT","SA3",1,STR0067}) //"Cadastro de Vendedores"
Aadd(aArqs, {"SA4.TXT","SA4",1,STR0068}) //"Cadastro de Transportadoras"
Aadd(aArqs, {"SA6.TXT","SA6",1,STR0069}) //"Cadastro de Bancos"
Aadd(aArqs, {"SA9.TXT","SA9",1,STR0070}) //"Cadastro de Tecnicos"
Aadd(aArqs, {"SAB.TXT","SAB",1,STR0071}) //"Cadastro de Comissoes"
Aadd(aArqs, {"SAE.TXT","SAE",1,STR0072}) //"Cadastro de Cartoes de Credito"
Aadd(aArqs, {"SAF.TXT","SAF",1,STR0073}) //"Cadastro de Fatores para Financiamento"
Aadd(aArqs, {"SAH.TXT","SAH",1,STR0074}) //"Cadastro de Unidades de Medida"
Aadd(aArqs, {"SAI.TXT","SAI",1,STR0075}) //"Cadastro de Solicitantes"
Aadd(aArqs, {"SAJ.TXT","SAJ",1,STR0076}) //"Cadastro de Grupos de Contas"
Aadd(aArqs, {"SB0.TXT","SB0",1,STR0077}) //"Dados Adicionais da Loja"
Aadd(aArqs, {"SB1.TXT","SB1",1,STR0078}) //"Cadastro de Produtos"
Aadd(aArqs, {"SB2.TXT","SB2",1,STR0079}) //"Saldo Fisico e Financeiro"
Aadd(aArqs, {"SB4.TXT","SB4",1,STR0080}) //"Cadastro de Referencia de Produto"
Aadd(aArqs, {"SB5.TXT","SB5",1,STR0081}) //"Dados Adicionais do Produto"
Aadd(aArqs, {"SB6.TXT","SB6",1,STR0082}) //"Saldo em Poder de Terceiros"
Aadd(aArqs, {"SB9.TXT","SB9",1,STR0083}) //"Saldos Iniciais"
Aadd(aArqs, {"SBA.TXT","SBA",1,STR0084}) //"Previsao de Vendas"
Aadd(aArqs, {"SBE.TXT","SBE",1,STR0085}) //"Cadastro de Localizacao Fisica"
Aadd(aArqs, {"SBF.TXT","SBF",1,STR0086}) //"Saldos por Localizacao Fisica"
Aadd(aArqs, {"SBH.TXT","SBH",1,STR0087}) //"Itens de Sugestao de Orcamento"
Aadd(aArqs, {"SBI.TXT","SBI",1,STR0088}) //"Produtos X Precos"
Aadd(aArqs, {"SC5.TXT","SC5",1,STR0089}) //"Pedidos de Venda"
Aadd(aArqs, {"SC6.TXT","SC6",1,STR0090}) //"Itens Pedidos de Venda"
Aadd(aArqs, {"SC7.TXT","SC7",1,STR0091}) //"Pedidos de Compra"
Aadd(aArqs, {"SC8.TXT","SC8",1,STR0092}) //"Cotacoes"
Aadd(aArqs, {"SC9.TXT","SC9",1,STR0093}) //"Pedidos Liberados"
Aadd(aArqs, {"SD1.TXT","SD1",1,STR0094}) //"Itens NF de Entrada"
Aadd(aArqs, {"SD2.TXT","SD2",1,STR0095}) //"Itens NF de Saida"
Aadd(aArqs, {"SD3.TXT","SD3",1,STR0096}) //"Movimentacoes Internas"
Aadd(aArqs, {"SE1.TXT","SE1",1,STR0097}) //"Contas a Receber"
Aadd(aArqs, {"SE2.TXT","SE2",1,STR0098}) //"Contas a Pagar"
Aadd(aArqs, {"SE3.TXT","SE3",1,STR0099}) //"Comissoes s/ Vendas"
Aadd(aArqs, {"SE4.TXT","SE4",1,STR0100}) //"Condicoes de Pagamento"
Aadd(aArqs, {"SED.TXT","SED",1,STR0101}) //"Cadastro de Naturezas"
Aadd(aArqs, {"SEF.TXT","SEF",1,STR0102}) //"Cadastro de Cheques"
Aadd(aArqs, {"SF1.TXT","SF1",1,STR0103}) //"Cabecalho das NFs de Entrada"
Aadd(aArqs, {"SF2.TXT","SF2",1,STR0104}) //"Cabecalho das NFs de Saida"
Aadd(aArqs, {"SF3.TXT","SF3",1,STR0105}) //"Livros Fiscais"
Aadd(aArqs, {"SF4.TXT","SF4",1,STR0106}) //"Tipos de Entrada e Saida"
Aadd(aArqs, {"SF5.TXT","SF5",1,STR0107}) //"Tipos de Movimentacao"
Aadd(aArqs, {"SG1.TXT","SG1",1,STR0108}) //"Estrutura dos Produtos"
Aadd(aArqs, {"SL1.TXT","SL1",1,STR0109}) //"Orcamento"
Aadd(aArqs, {"SL2.TXT","SL2",1,STR0110}) //"Itens do Orcamento"
Aadd(aArqs, {"SL4.TXT","SL4",1,STR0111}) //"Condicao Negociada"
Aadd(aArqs, {"SM2.TXT","SM2",1,STR0112}) //"Moedas do Sistema"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre os arquivos em modo Exclusivo											         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

dbSelectArea("SX2")
Set Filter to

#IFNDEF TOP
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dBSelectArea("SX2")
	dBCloseArea()
	cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
	cIndSx2 := cArqSx2
	IF !lCdxAxs
		cIndSx2 += "1"
	ENDIF
	dbUseArea( .T.,,cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
	While !Used()
		dbUseArea( .T.,,cArqSx2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
		If Used()
			Exit
		Endif
		dbUseArea( .T.,,("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
		// A  T  E  N  C  A  O "
		// Para Atualizar a  Base de Dados , o
		//	sistema n„o poder  estar em uso por
		//	outras esta‡”es. Neste momento est 
		//	sendo aguardada a libera‡†o dos ar-
		//	quivos. Tecle <Enter>  qdo todas as
		//	esta‡”es j  estiverem fora do  sis-
		//	tema p/ prosseguir c/ a atualiza‡†o.
      lRet := MsgYesNo(STR0001 + STR0002 + STR0003 +	STR0004 +;
					STR0005 + STR0006 + STR0007 +	STR0008,STR0000) 
		If !lRet			
			fClose(nHdlTxt)
			Close(oLeTxt)
			
			DbSelectArea("SX2")
			Set Filter to &(_cSX2Filtro)			
			
		   Return
		EndIf
		dBSelectArea("SX2")
		dBCloseArea()
	EndDo
	dbSetIndex( cIndSx2 )
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para leitura e gravacao dos arquivos a serem importados      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For x := 1 to Len(aArqs)
	cAlias := aArqs[x,2]
	nSeq   := aArqs[x,3]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do Array com a estrutura do arquivo texto                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   &("aCampo"+cAlias) := CriaRetes(cAlias)   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo texto                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTxt := aArqs[x,1]
	nHdlTxt := fOpen(cDir+cArqTxt,0)
	
	If nHdlTxt <= 0  
	   aAdd(aLog, {cAlias,STR0020+cArqTxt} ) //"Nao Foi possivel abrir o arquivo := "
	   Loop
	Endif
	
   aAdd(aLog, {cAlias,STR0021+cArqTxt} )	 //"Inicio da Importacao do arquivo := "
   
	cEOL    := CHR(13)+CHR(10)
	If Empty(cEOL)
	    cEOL := CHR(13)+CHR(10)
	Else
	    cEOL := AllTrim(cEOL)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a regua de processamento                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| RunCont(@lEnd)},STR0022+cAlias,STR0023,.T. )   //"Importando para arquivo - "+cAlias,"Importando..."
	
   cMensagem := STR0024+Str(nRegs)+STR0025+aArqs[x,4]  //"Foram Importados :"+Str(nRegs)+" registros para "
   
   aAdd(aLog, {cAlias,cMensagem} )	   
   
   nRegs := 0
   
   &("aCampo"+cAlias) := {}
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Renomeia arquivos da importacao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArquivo := SubStr( cArqTxt,1,At(".",cArqTxt) )+"BKP"
	If File(cDir+cArqTxt)
		If File(cDir+cArquivo)
			Delete File (cDir+cArquivo)
			Rename (cDir+cArqTxt) to (cDir+cArquivo)
		Else
			Rename (cDir+cArqTxt) to (cDir+cArquivo)
		EndIf
	EndIf
Next x

GrvLog()  		//Grava arquivo de Log

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga Indice Temporario do Arquivo de Layout							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("RET")
DbCloseArea()
Ferase(cIndRET+OrdBagExt())

Close(oLeTxt)

LJAbreCom()   //Abre arquivos em modo compartilhado

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ RunCont	³ Autor ³ Ronaldo Ricardo       ³ Data ³ 16.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  ³±±
±±³			 ³ monta a janela com a regua de processamento.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RunCont()

Local nI,nY,nJ

lNovo := .F.

dbSelectArea(cAlias)
aEstrut := dbStruct()                                                                                                                                     

nTmLinha := Len(cEOL)

For nI := 1 To Len(&("aCampo"+cAlias))
   nTmLinha := nTmLinha + &("aCampo"+cAlias)[nI,2]
Next

nTamTot   := fSeek( nHdlTxt, 0, 2 )
nLidos    := 1
nCont     := 0

ProcRegua(nTamTot/nTmLinha) // Numero de registros a processar

fSeek( nHdlTxt, 0, 0 )

While nLidos < nTamTot

   If lAbortPrint
       Exit
   EndIf

   IncProc()
   
   nCont := nCont + 1

   nPos  := 1
   aValCampo := {}
   
   xBuffer:=Space(nTmLinha)
   
   fRead(nHdlTxt,@xBuffer,nTmLinha,1)
   
   For ny := 1 to Len(&("aCampo"+cAlias))
	   AAdd(aValCampo, SubStr(xBuffer, nPos, &("aCampo"+cAlias)[nY,2]) )
	   nPos := nPos + &("aCampo"+cAlias)[nY,2]
   Next
/*
  	// Localiza no sindex a chave principal dos arquivos
	dbSelectarea("SIX")
	dbSetorder(1)
	dbSeek(cAlias+"1")
	cChave:= chave 
*/	
   //Verifica chave dos arquivos SA1, SA2, PA1, PA2
   If cAlias = "SA1" 
      cChave := aValcampo[1]+aValCampo[2]+aValCampo[3]
   ElseIf cAlias = "SA2"
      cChave := aValcampo[1]+aValCampo[2]+aValCampo[3]
   ElseIf cAlias = "PA1" 
      cChave := aValCampo[1]+aValCampo[2]+aValCampo[6]+aValCampo[14]
   ElseIf cAlias = "PA2"   
      cChave := aValCampo[1]+aValCampo[2]+aValCampo[10]+aValCampo[11]+aValCampo[3]
   Else
      cChave := ""
   EndIf
   
   If !Empty(Alltrim(cChave))
	   DbSelectArea(cAlias)
	   DbSetOrder(1)
	   DbGoTop()
	   If DbSeek(cChave)
	  		lNovo := .F.
	   Else
	  		lNovo := .T.
	   EndIf
   Else
   	lNovo := .T.
   EndIf
   
 	If lNovo    //Se for um registro novo inclui
	   RecLock(cAlias,.T.)
	   For nJ:=1 to Len(&("aCampo"+cAlias))
		   nPosCampo := FieldPos(&("aCampo"+cAlias)[nJ,1])
		   If nPosCampo > 0    
	         If aEstrut[nPosCampo,2] = "N" // Converte o valor numerico para o formato q esta no BD
	            VlrGrava := Val( Str(Val(aValCampo[nJ]), aEstrut[nPosCampo,3], aEstrut[nPosCampo,4]) )
	     	   ElseIf aEstrut[nPosCampo,2] = "D" // converte data do formato aaaammdd para dd/mm/aaaa
	     	      VlrGrava := CtoD(Right(aValCampo[nJ],2) +"/"+ SubStr(aValCampo[nJ],5,2) +"/"+ Left(aValCampo[nJ],4))
	     	   ElseIf aEstrut[nPosCampo,2] = "L"
     	    		VlrGrava := If(aValCampo[nJ] == "T", .T., .F.)           
	     	   Else
     	    	   VlrGrava := aValCampo[nJ]      	    
     	  		Endif       
     	  		FieldPut(nPosCampo, VlrGrava)
     		Else
	    	aAdd(aLog, {cAlias,STR0026+&("aCampo"+cAlias)[nJ,1]+STR0027+cAlias} )  //"Nao existe o campo : "+&("aCampo"+cAlias)[nJ,2]+" no arquivo : "
	      EndIf
      Next
      MsUnLock()
   	nRegs  := nRegs + 1
   Else   //Se ja existir despreza
    	aAdd(aLog, {cAlias,STR0028+xBuffer} )  //"Ja existem dados com esta informacao : "
   EndIf
   nLidos := nLidos + nTmLinha   
   
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O arquivo texto deve ser fechado, bem como o dialogo criado na fun- ³
//³  cao anterior.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fClose(nHdlTxt)

Return
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ CriaRetes³ Autor ³ Ronaldo Ricardo       ³ Data ³ 18.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cria array com os campos a serem importados conforme o     ³±±
±±³			 ³ Alias em uso.														     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaRetes()

Local aCpos := {}

dbSelectArea("RET")
dbSetOrder(1)
dbGoTop()             
DbSeek(cAlias)
While !Eof() .And. Alltrim(RET->X3_ARQUIVO) = Alltrim(cAlias)
	Aadd(aCpos,{RET->X3_CAMPO,RET->X3_TAMANHO,RET->X3_TIPO})
	DbSkip()
End

Return(aCpos)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ BuscaDir º Autor ³Ronaldo Ricardo     º Data ³  16/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Esta rotina retorna o diretorio para importar os dados     º±±
±±º          ³ das Lojas para o Retes.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaDir()

Local cArq,cText,lVerDir := .T.

cDir := ""

While lVerDir     
   cText := STR0029  //"Arquivos TXT | TEXTOS.TXT"    
	cArq := cGetFile(cText,OemToAnsi(STR0030))  //"Escolha do diretorio" 
	cArq := SubStr(cArq,1,RAT("\",cArq))  
	If Empty(cArq)
	   lVerDir := .F.
	   lCanc   := .T.
	ElseIf Left(cArq,1) <> "\"    
		MsgAlert(OemToAnsi(STR0031),OemToAnsi(STR0000))  //"O diretorio deve estar abaixo do [SERVIDOR]","Atencao!"
   	lVerDir := .T.   
   Else
      lVerDir := .F.
	EndIf
EndDo

Return(cArq)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ GrvLog   º Autor ³Ronaldo Ricardo     º Data ³  16/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao para gravar o arquivo de log gerado pela importacao º±±
±±º          ³ dos dados das Lojas para o RETES.	                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvLog()

Local z := 0
Private xFim,nHdl,cLin,cArq,cNomArq

cNomArq := "KEXA540"
cArq 	  := "\relato\KEXA540.##R"

nHdl:=fCreate(cArq)
xFim:=CHR(13)+CHR(10)       // Caracter(es) para final de linha

If nHdl==-1
   MsgAlert(OemToAnsi(STR0032),OemToAnsi(STR0000))  //"O arquivo nao pode ser executado!","ATENCAO!"
   Return
Endif

cLin := 			 "SIGA /KEXA540/v.5.08                                                         Log das Importacoes                                                                                                "+xFim
cLin := cLin + "                                                                                                                                                                                                "+xFim
cLin := cLin + "************************************************************************************************************************************************************************************************"+xFim

If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
   If !MsgAlert(OemToAnsi(STR0033)+cArq,OemToAnsi(STR0000)) //"Ocorreu um erro na gravacao do arquivo de LOG : "+cArq,"ATENCAO!"
      Return
   Endif
Endif

For z := 1 to Len(aLog)
   cLin := aLog[z,2] + xFim
   If fWrite(nHdl,cLin,Len(cLin)) != Len(cLin)
      If !MsgAlert(OemToAnsi(STR0033)+cArq,OemToAnsi(STR0000))  ////"Ocorreu um erro na gravacao do arquivo de LOG : "+cArq,"ATENCAO!"
         Exit
      Endif
   Endif
Next

MsgAlert(OemToAnsi(STR0034)+Right(cArq,11),OemToAnsi(STR0000))  //"Foi gerado o arquivo de Log : "+Right(cArq,11),"ATENCAO!"
fClose(nHdl)

If MsgYesNo(OemToAnsi(STR0035)) //"Deseja Visualizar o Arquivo de LOG ?"
	Set Printer TO
	dbCommitAll()
	ourspool(cNomArq)
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjAbreCom ³ Autor ³ Pedro Marques         ³ Data ³10.08.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Finaliza o Programa e abre os arquivos compartilhados		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³KEXA220													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LJAbreCom()

Local cIndSx2,lCdxAxs := .F.
Local nI

#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

#IFNDEF TOP
	dbSelectArea("SX2")  // Fecha Arquivo Em Modo Exclusivo
	dbCloseArea()
	cIndSx2 := "SX2"+SM0->M0_CODIGO+"0"
	IF !lCdxAxs
		cIndSx2 := cIndSx2+"1"
	ENDIF
								// Abre Arquivo em Modo Compartilhado
	dbUseArea( .T.,,("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
	dbSetIndex( cIndSx2 + RetIndExt() )
#ENDIF

Return