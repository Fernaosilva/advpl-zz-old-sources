#include "rwmake.ch"
#include "KEXR660.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KEXR660  ³ Autor ³ Sergio Morilo         ³ Data ³ 21.05.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Sintetico de Producao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR660(void)					                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso	     ³ Especifico KODAK - Retes                                   ³±±
±±³Alteracao | Mauricio Canalle  -  20/06/01                              ³±±
±±³          | Inclusao de acumulado para segundo periodo                 ³±±
±±³Alteracao ³ - Luiz Eduardo Fael                              20/06/01  ³±±
±±³          ³   Alteracao da chave do indice com a inclusao do TRB_TIPO  ³±±
±±³          ³   Alteracao da chave de procura para producao/perda com a  ³±±
±±³          ³   inclusao do tipo                                         ³±±
±±³          ³   Alteracao da reinicializacao da matriz de totais         ³±±
±±³          ³                                                            ³±±
±±³Alteracao ³ Marcelo Luis Hruschka - 23/08/01                           ³±±
±±³          ³ Alteracao, para sempre buscar a ultima precificacao; nao a ³±±
±±³          ³ precificacao apos um cancelamento duplo de orcamento.      ³±±
±±³    		 ³             									              ³±±
±±³Alteracao ³ Marcelo L. Hruschka - 18/09/2002  	                      ³±±
±±³    		 ³ Inclusao filtro de envelope para verificacao de envelopes  ³±±
±±³    		 ³ faturados, somente enviado a terceiros ou todos.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR660()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1      := OemToAnsi(STR0012)	// "Imprime Diario Sintetico de Producao, de acordo com"
Local cDesc2      := OemToAnsi(STR0013)	// "os parametros solicitados."
Local cDesc3      := ""
Local cQuery      := ""
Local aRegs       := {}

Private aOrd,cNomCli
Private li			:= 80
Private M_PAG     := 1
Private cTamanho  := "M"
Private cString   := "PA1"
Private cTitulo   := OemToAnsi(STR0014)	// "Diario Sintetico de Producao"
Private cPerg     := "KEX660"
Private Wnrel     := "KEXR660"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }  // "Zebrado" "Administracao"
Private dDataEnvel,dDtEnv		//Data da ultima precificacao
Private aTotais   := {}
Private aTot2P    := {}
Private VendCort  := {}
Private nTipo     := 15
Private dDataMin  := ctod("")
Private dDataMax  := ctod("")

// Inicializa Matriz
AADD(aTotais,{0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0})
AADD(aTot2p,{0,0,0,0,0,0,0,0})
AADD(aTot2p,{0,0,0,0,0,0,0,0})


VendCort := {{0,0,0,0,0,0},{0,0,0,0,0,0}}

//Posicoes na Matriz
//Colunas:		Producao: 1-Qtd Parcial / 2-Qtd Total / 3-Valor Parcial / 4-Valor Total
//					Perdas  : 5-Qtd Parcial / 6-Qtd Total / 7-Valor Parcial / 8-Valor Total
//Linhas:		1-Data / 2-Filial / 3-Quebra(Ou Grupo, ou Produto, ou Cliente / 4-Total Geral

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

*   1    2            3                4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
*ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
*³G    ³ O  ³ PERGUNT              ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
*³ R   ³ R  ³                      ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
*³  U  ³ D  ³                      ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
*³   P ³ E  ³                      ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
*³    O³ M  ³                      ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³

AADD(aRegs,{cPerg,"01",OemToAnsi(STR0015),OemToAnsi(STR0015),OemToAnsi(STR0015),"mv_ch1","C",02,0,0,"G","","mv_par01",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Da Filial         ?"
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0016),OemToAnsi(STR0016),OemToAnsi(STR0016),"mv_ch2","C",02,0,0,"G","","mv_par02",""         ,""         ,""      ,"ZZ"             ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Ate a Filial      ?"
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0008),OemToAnsi(STR0008),OemToAnsi(STR0008),"mv_ch3","C",10,0,0,"G","","mv_par03",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","K55",""}) // "Do Envelope       ?"
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0009),OemToAnsi(STR0009),OemToAnsi(STR0009),"mv_ch4","C",10,0,0,"G","","mv_par04",""         ,""         ,""      ,"ZZZZZZZZZZ"     ,"",""         ,"","","","","","","","","","","","","","","","","","","K55",""}) // "Ate o Envelope    ?"
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0041),OemToAnsi(STR0041),OemToAnsi(STR0041),"mv_ch5","C",04,0,0,"G","","mv_par05",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SBM",""}) // "Do Grupo Produto  ?"
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0042),OemToAnsi(STR0042),OemToAnsi(STR0042),"mv_ch6","C",04,0,0,"G","","mv_par06",""         ,""         ,""      ,"ZZZZ"           ,"",""         ,"","","","","","","","","","","","","","","","","","","SBM",""}) // "Ate Grupo Produto ?"
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"mv_ch7","C",15,0,0,"G","","mv_par07",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SB1",""}) // "Do Produto        ?"
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"mv_ch8","C",15,0,0,"G","","mv_par08",""         ,""         ,""      ,"ZZZZZZZZZZZZZZ" ,"",""         ,"","","","","","","","","","","","","","","","","","","SB1",""}) // "Ate o Produto     ?"
AADD(aRegs,{cPerg,"09",OemToAnsi(STR0019),OemToAnsi(STR0019),OemToAnsi(STR0019),"mv_ch9","C",06,0,0,"G","","mv_par09",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","CLI",""}) // "Do Cliente        ?"
AADD(aRegs,{cPerg,"10",OemToAnsi(STR0020),OemToAnsi(STR0020),OemToAnsi(STR0020),"mv_chA","C",06,0,0,"G","","mv_par10",""         ,""         ,""      ,"ZZZZZZ"         ,"",""         ,"","","","","","","","","","","","","","","","","","","CLI",""}) // "Ate o Cliente     ?"
AADD(aRegs,{cPerg,"11",OemToAnsi(STR0010),OemToAnsi(STR0010),OemToAnsi(STR0010),"mv_chB","D",08,0,0,"G","","mv_par11",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Da Captacao       ?"
AADD(aRegs,{cPerg,"12",OemToAnsi(STR0011),OemToAnsi(STR0011),OemToAnsi(STR0011),"mv_chC","D",08,0,0,"G","","mv_par12",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Ate Captacao      ?"
AADD(aRegs,{cPerg,"13",OemToAnsi(STR0050),OemToAnsi(STR0050),OemToAnsi(STR0050),"mv_chD","D",08,0,0,"G","","mv_par13",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Producao de       ?"
AADD(aRegs,{cPerg,"14",OemToAnsi(STR0051),OemToAnsi(STR0051),OemToAnsi(STR0051),"mv_chE","D",08,0,0,"G","","mv_par14",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Producao ate      ?"
AADD(aRegs,{cPerg,"15",OemToAnsi(STR0052),OemToAnsi(STR0052),OemToAnsi(STR0052),"mv_chF","C",06,0,0,"G","","mv_par15",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","PB7",""}) // "Da Maquina        ?"
AADD(aRegs,{cPerg,"16",OemToAnsi(STR0053),OemToAnsi(STR0053),OemToAnsi(STR0053),"mv_chG","C",06,0,0,"G","","mv_par16",""         ,""         ,""      ,"ZZZZ"           ,"",""         ,"","","","","","","","","","","","","","","","","","","PB7",""}) // "Ate a Maquina     ?"
AADD(aRegs,{cPerg,"17",OemToAnsi(STR0054),OemToAnsi(STR0054),OemToAnsi(STR0054),"mv_chH","D",08,0,0,"G","","mv_par17",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "2o. periodo de    ?"
AADD(aRegs,{cPerg,"18",OemToAnsi(STR0055),OemToAnsi(STR0055),OemToAnsi(STR0055),"mv_chI","D",08,0,0,"G","","mv_par18",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "2o. periodo ate   ?"
AADD(aRegs,{cPerg,"19",OemToAnsi(STR0058),OemToAnsi(STR0058),OemToAnsi(STR0058),"mv_chJ","N",01,0,0,"C","","mv_par19",OemToAnsi(STR0059),OemToAnsi(STR0059),OemToAnsi(STR0059),"","",OemToAnsi(STR0060),OemToAnsi(STR0060),OemToAnsi(STR0060),"","",OemToAnsi(STR0061),OemToAnsi(STR0061),OemToAnsi(STR0061),"","","","","","","","","","","",""   ,""}) // "Filtro Envelopes  ?"
AADD(aRegs,{cPerg,"20",OemToAnsi(STR0062),OemToAnsi(STR0062),OemToAnsi(STR0062),"mv_chK","N",01,0,0,"C","","mv_par20",OemToAnsi(STR0063),OemToAnsi(STR0063),OemToAnsi(STR0063),"","",OemToAnsi(STR0064),OemToAnsi(STR0064),OemToAnsi(STR0064),"","","","","","","","","","","","","","","","",""   ,""}) // "Busca Preco por  ?"
AADD(aRegs,{cPerg,"21",OemToAnsi(STR0065),OemToAnsi(STR0065),OemToAnsi(STR0065),"mv_chL","N",01,0,0,"C","","mv_par21","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""   ,""}) // "Processa Vendas  ?"

ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aOrd	:= {OemToAnsi(STR0024),OemToAnsi(STR0025)} // "Grupo de Produtos" "Produto"
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,cTamanho,,)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

// Monta arquivo temporario
LJK660Proc()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjK660Proc³ Autor ³ Sergio Morilo         ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo Temporario com os Dados a Serem Impressos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja 		          		                             ³±±
±±³    	    ³                                           					  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 03/10/2000			                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK660Proc()

Local nRegua:=	0
Local	nReg1	:=	0
Local	nReg2	:=	0
Local	cChavPesq
Local lProduz
Local dDatPrec
Local dDatProd
Local nRegAnt
Private aCampos:=	{}
Private cNomArq
Private lFaturado
Private lEntregue
Private dFaturado
Private dEntregue
Private aEnv1 := {}
Private aEnv2 := {}
Private aEnvG1:= {}
Private aEnvG2:= {}
Private dDataMin := Min(mv_par13,mv_par17)  // Menor Data
Private dDataMax := Max(mv_par14,mv_par18)  // Maior Data

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um arquivo temporario com os dados a Imprimir³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("PA1_FILIAL");	AADD(aCampos,{"TRB_FILIAL"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_PRODUT");	AADD(aCampos,{"TRB_PRODUT"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT");	AADD(aCampos,{"TRB_QUANT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT");	AADD(aCampos,{"TRB_QTD2P"	,"N",aTam[1],aTam[2]})
AADD(aCampos,{"TRB_QENV"	,"N",aTam[1],aTam[2]})
AADD(aCampos,{"TRB_QENV2P","N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT");	AADD(aCampos,{"TRB_VRTOT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT");	AADD(aCampos,{"TRB_VRT2P"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("B1_GRUPO");	AADD(aCampos,{"TRB_GRUPO"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_DESC");	AADD(aCampos,{"TRB_DESC"	,"C",aTam[1],aTam[2]})
AADD(aCampos,{"TRB_TIPO"	,"C",8,0})	// "P" = Perdas

// Cria Arquivo
cNomeArq  := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",.F.,.F.)

cArqIndex := CriaTrab(nil,.f.)
DbSelectArea("TRB")
IndRegua("TRB",cArqIndex,"TRB_PRODUT+TRB_TIPO",,,OemToAnsi(STR0033)) // "Aguarde... Gerando Arquivo para Impressao..."


aCampos := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um arquivo temporario com os dados a de vendas e cortesias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("PA2_QUANT");	AADD(aCampos,{"TRB_QUANT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT");	AADD(aCampos,{"TRB_QTD2P"	,"N",aTam[1],aTam[2]})
AADD(aCampos,{"TRB_QENV"	,"N",aTam[1],aTam[2]})
AADD(aCampos,{"TRB_QENV2P","N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT");	AADD(aCampos,{"TRB_VRTOT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT");	AADD(aCampos,{"TRB_VRT2P"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("B1_GRUPO");	AADD(aCampos,{"TRB_GRUPO"	,"C",aTam[1],aTam[2]})
AADD(aCampos,{"TRB_TIPO"	,"C",1,0})

// Cria Arquivo
cNomeArq2  := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq2,"TRB2",.F.,.F.)

cArqIndex2 := CriaTrab(nil,.f.)
DbSelectArea("TRB2")
IndRegua("TRB2",cArqIndex2,"TRB_GRUPO+TRB_TIPO",,,OemToAnsi(STR0033)) // "Aguarde... Gerando Arquivo para Impressao..."
                           
_cEtapa := IIF(MV_PAR21==1,"3","2")

// Buscando dados da producao
LjMsgRun("Buscando dados da producao/cortesias...","Aguarde, etapa 1 de " + _cEtapa,{||_Producao()})

// Buscando dados de perdas
LjMsgRun("Buscando dados de perdas...","Aguarde, etapa 2 de " + _cEtapa,{||_Perdas()})

// Buscando dados de vendas
If MV_PAR21 == 1  // Parametro que verifica se quer que processe as vendas
	LjMsgRun("Buscando dados de vendas de envelope...","Aguarde, etapa 3 de " + _cEtapa,{||_Vendas()})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbCommitAll()
RptStatus({|lEnd| LJK660Imp()},OemToAnsi(STR0028)) // "Impressao do relatorio..."

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ * * * PRODUCAO * * *                              ³
//³ Transfere os Dados para o Arquivo Temporario      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _Producao()             
Local _cTabela := SuperGetMv("MV_TABPAD")
#IFDEF TOP   // Busca dados quando for SQL
	_cQuery := "SELECT PA1.PA1_ENVELO, PA1.PA1_CODCLI, PA1.PA1_LOJA, PA1.PA1_DTPREC, PA1.PA1_DTPROD, PA1.PA1_FILIAL"
	_cQuery += "   FROM " + RetSqlName("PA1") + " PA1 "
	_cQuery += "  WHERE PA1.D_E_L_E_T_ <> '*' AND"
	_cQuery += "        PA1.PA1_FILIAL BETWEEN '" + MV_PAR01 			+ "' AND '" + MV_PAR02 			+ "' AND"
	_cQuery += "        PA1.PA1_DTAINC BETWEEN '" + DTOS(MV_PAR11) 	+ "' AND '" + DTOS(MV_PAR12)	+ "' AND"
	_cQuery += "        PA1.PA1_ENVELO BETWEEN '" + MV_PAR03    		+ "' AND '" + MV_PAR04			+ "' AND"
	_cQuery += "        PA1.PA1_CODCLI BETWEEN '" + MV_PAR09				+ "' AND '" + MV_PAR10			+ "' AND"
	_cQuery += "        PA1.PA1_MAQUIN BETWEEN '" + MV_PAR15				+ "' AND '" + MV_PAR16			+ "' "
	If MV_PAR19 == 2  //Filtro Envelope (implementado em 03/09/02), SOMENTE ENVIADO A TERCEIROS
		_cQuery += " AND PA1.PA1_FLGSTA = 'E'"
	Endif
	_cQuery += "   ORDER BY PA1.PA1_FILIAL, PA1.PA1_ENVELO, PA1.PA1_CODCLI, PA1.PA1_LOJA"
	TCQUERY _cQuery NEW ALIAS "TMP"
	While !TMP->(Eof())
		
		dDataEnvel := CTOD("  /  /  ")
		dDatPrec   := CTOD("  /  /  ")
		dDatProd   := CTOD("  /  /  ")
		lProduz    := .F.
		lFaturado  := .F.
		lEntregue  := .F.
		dFaturado  := CTOD("  /  /  ")
		dEntregue  := CTOD("  /  /  ")
		
		//Verifica data de precificacao
		If !Empty(TMP->PA1_DTPREC)
			dDataEnvel := STOD(TMP->PA1_DTPREC)
			dDatPrec   := STOD(TMP->PA1_DTPREC)
		EndIf
		//Verifica data de producao da reutilizacao
		If !Empty(STOD(TMP->PA1_DTPROD)) .And. !(STOD(TMP->PA1_DTPROD) < MV_PAR13 .Or. STOD(TMP->PA1_DTPROD) > MV_PAR14)
			dDatProd   := STOD(TMP->PA1_DTPROD)
			lProduz    := .T.
		Endif
		
		//Filtra os registros pela data de precificacao / producao
		If Empty(dDatPrec) .And. Empty(dDatProd)
			TMP->(DbSkip())
			Loop
		ElseIf (DTOS(dDatPrec) < DTOS(dDataMin) .Or. DTOS(dDatPrec) > DTOS(dDataMax)) .And. ;
			(DTOS(dDatProd) < DTOS(dDataMin) .Or. DTOS(dDatProd) > DTOS(dDataMax))
			TMP->(DbSkip())
			Loop
		EndIf
		
		// Posiciona na data de precificacao que sera considerada com data de producao
		DbSelectArea("PA5")
		DbSetOrder(1)
		If DbSeek(TMP->PA1_FILIAL+TMP->PA1_ENVELO+TMP->PA1_CODCLI+TMP->PA1_LOJA)
			While !PA5->(Eof()) .And. 	PA5->PA5_FILIAL == TMP->PA1_FILIAL .And. ;
				PA5->PA5_ENVELO == TMP->PA1_ENVELO .And. ;
				PA5->PA5_CLIENT == TMP->PA1_CODCLI .And. ;
				PA5->PA5_LOJA   == TMP->PA1_LOJA
				// Envelope faturado no periodo
				If PA5->PA5_STATUS == "F" .And. (PA5->PA5_DATA >= dDataMin .Or. PA5->PA5_DATA <= dDataMax)
					lFaturado := .T.
					dFaturado := PA5->PA5_DATA
				Endif
				// Entrega de cortesia no periodo
				If PA5->PA5_STATUS == "T" .And. (PA5->PA5_DATA >= dDataMin .Or. PA5->PA5_DATA <= dDataMax)
					lEntregue := .T.
					dEntregue := PA5->PA5_DATA
				Endif
				// Proximo registro
				DbSelectArea("PA5")
				PA5->(DbSkip())
			End
		EndIf
		
		If MV_PAR19 == 3 // Somente faturado
			If !lFaturado
				TMP->(DbSkip())
				Loop
			Endif
		Endif
		
		dbSelectArea("PA2")
		dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE+ITEM
		dbSeek(TMP->PA1_FILIAL+TMP->PA1_ENVELO+TMP->PA1_CODCLI+TMP->PA1_LOJA)
		
		While !PA2->(Eof()) .And. 	PA2->PA2_FILIAL == TMP->PA1_FILIAL .And. ;
			PA2->PA2_ENVELO == TMP->PA1_ENVELO .And. ;
			PA2->PA2_CLIENT == TMP->PA1_CODCLI .And. ;
			PA2->PA2_LOJA   == TMP->PA1_LOJA
			//Se nao for a mesma data de producao e o item for de reutilizacao desconsidera
			If !lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL" .And. ;
				(dDatProd < dDataMin .Or. dDatProd > dDataMax)
				dbSelectArea("PA2")
				dbSkip()
				Loop
			EndIf
			
			//VALIDAR SE O ENVELOPE FOI PRODUZIDO PELA REUTILIZACAO E DEIXAR SOMENTE O ULTIMO ITEM	NO RELATORIO
			If lProduz .And. (dDatPrec < dDataMin .Or. dDatPrec > dDataMax)
				//pesquiso ate o ultimo item
				While !PA2->(Eof()) .And. 	PA2->PA2_FILIAL == TMP->PA1_FILIAL .And. ;
					PA2->PA2_ENVELO == TMP->PA1_ENVELO .And. ;
					PA2->PA2_CLIENT == TMP->PA1_CODCLI .And. ;
					PA2->PA2_LOJA   == PA1->PA1_LOJA
					DbSelectArea("PA2")
					DbSkip()
				End
				//volto a posicao para o ultimo item do Envelope
				DbSelectArea("PA2")
				DbSkip(-1)
			EndIf
			
			// Filtra por produto
			If PA2->PA2_PRODUT >= MV_PAR07 .and. PA2->PA2_PRODUT <= MV_PAR08
				dbSelectArea("SB1")
				dbSetOrder(1)
				cChavPesq	:=	KxRetFil("SB1","PA2->PA2_FILIAL")
				dbSeek(&(cChavPesq)+PA2->PA2_PRODUT)
				
				// Filtra por Grupo
				IF	SB1->B1_GRUPO >= MV_PAR05 .AND. SB1->B1_GRUPO <= MV_PAR06 .AND.;
					SB1->B1_PROD <> "P" // Somente sao considerados os Servicos
					
					If lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL"
						dDtEnv := dDatProd
					Else
						dDtEnv := dDatPrec
					EndIf
					
					// Verifica a tabela de preco
					_cTabela := TabPreco(PA2->PA2_CLIENT,PA2->PA2_LOJA)
					
					_nPreco := 0
					If MV_PAR20 == 1
						dbSelectArea("SB0")
						dbSetOrder(1)
						If dbSeek(PA2->PA2_FILIAL+PA2->PA2_PRODUT)
							_nPreco := SB0->&("B0_PRV"+_cTabela)
						Endif
					Endif
					// Se o preco no SB0 estiver zerado, ou MV_PAR20 for diferente de 1
					// pega o preco do PA2
					If _nPreco <= 0
						_nPreco := PA2->PA2_VRUNIT
					Endif
					
					dbSelectArea("TRB")
					If !dbSeek(PA2->PA2_PRODUT + "PRODUCAO")
						// Grava o Arquivo
						Reclock("TRB",.T.)
						TRB->TRB_FILIAL 	:= TMP->PA1_FILIAL
						TRB->TRB_PRODUT 	:= PA2->PA2_PRODUT
						
						// periodo de producao
						If dDtEnv >= MV_PAR13 .and. dDtEnv <= MV_PAR14
							AADD(aEnv1,{PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT})
							TRB->TRB_QENV		:= 1
							TRB->TRB_QUANT  	:= PA2->PA2_QUANT
							TRB->TRB_VRTOT		:= _nPreco * PA2->PA2_QUANT
						Endif
						
						// 2o. periodo
						If dDtEnv >= MV_PAR17 .and. dDtEnv <= MV_PAR18
							AADD(aEnv2,{PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT})
							TRB->TRB_QENV2P	:= 1
							TRB->TRB_QTD2P  	:= PA2->PA2_QUANT
							TRB->TRB_VRT2P	   := _nPreco * PA2->PA2_QUANT
						Endif
						
						TRB->TRB_TIPO   	:= "PRODUCAO"
						TRB->TRB_GRUPO  	:= SB1->B1_GRUPO
						TRB->TRB_DESC	 	:= SB1->B1_DESC
						MsUnlock()
					Else
						Reclock("TRB",.F.)
						
						// periodo de producao
						If dDtEnv >= MV_PAR13 .and. dDtEnv <= MV_PAR14
							If ASCAN(aEnv1,{ |x| x[1] == PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT }) == 0 .And.;
								PA2->PA2_QUANT > 0
								TRB->TRB_QENV	+= 1
							EndIf
							TRB->TRB_QUANT  	+= PA2->PA2_QUANT
							TRB->TRB_VRTOT		+= _nPreco * PA2->PA2_QUANT
						Endif
						
						// 2o. periodo
						If dDtEnv >= MV_PAR17 .and. dDtEnv <= MV_PAR18
							If ASCAN(aEnv2,{ |x| x[1] == PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT }) == 0 .And.;
								PA2->PA2_QUANT > 0
								TRB->TRB_QENV2P	+= 1
							EndIf
							TRB->TRB_QTD2P	+= PA2->PA2_QUANT
							TRB->TRB_VRT2P	+= _nPreco * PA2->PA2_QUANT
						Endif
						
						MsUnlock()
					EndIf
					
					Cortesia()
				Endif
			Endif
			
			dbSelectArea("PA2")
			dbSkip()
		End
		
		// Proximo Registro
		dbSelectArea("TMP")
		dbSkip()
		
	End
	
	// Fecha arquivo temporario do SQL
	TMP->(DbCloseArea())
	
#ELSE  // Busca dados via DBF
	
	dbSelectArea("PA1")
	dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	dbSeek(mv_par01,.T.) // Localiza Filial
	
	While PA1->(!Eof()) .AND. PA1_FILIAL <= mv_par02
		// Verifica Data
		If PA1->PA1_DTAINC < MV_PAR11 .OR.	PA1->PA1_DTAINC > MV_PAR12
			PA1->(DbSkip())
			Loop
		Endif
		
		// Verifica Envelope Envelope
		If PA1->PA1_ENVELO 	< MV_PAR03 .OR. PA1->PA1_ENVELO > MV_PAR04
			PA1->(DbSkip())
			Loop
		Endif
		
		// Verifica Cliente
		If PA1->PA1_CODCLI < MV_PAR09 .OR. PA1->PA1_CODCLI > MV_PAR10
			PA1->(DbSkip())
			Loop
		Endif
		
		// Filtra Maquina
		If PA1->PA1_MAQUIN < MV_PAR15 .Or. PA1->PA1_MAQUIN > MV_PAR16
			dbSkip()
			Loop
		EndIf
		
		// Filtro Envelope (implementado em 03/09/02)
		If MV_PAR19 == 2  // Somente enviado a terceiros
			If PA1->PA1_FLGSTA <> "E"
				PA1->(DbSkip())
				Loop
			EndIf
		Endif
		
		dDataEnvel := CTOD("  /  /  ")
		dDatPrec   := CTOD("  /  /  ")
		dDatProd   := CTOD("  /  /  ")
		lProduz    := .F.
		lFaturado  := .F.
		lEntregue  := .F.
		dFaturado  := CTOD("  /  /  ")
		dEntregue  := CTOD("  /  /  ")
		
		//Verifica data de precificacao
		If !Empty(PA1->PA1_DTPREC)
			dDataEnvel := PA1->PA1_DTPREC
			dDatPrec   := PA1->PA1_DTPREC
		EndIf
		//Verifica data de producao da reutilizacao
		If !Empty(PA1->PA1_DTPROD) .And. !(PA1->PA1_DTPROD < mv_par13 .Or. PA1->PA1_DTPROD > mv_par14)
			dDatProd   := PA1->PA1_DTPROD
			lProduz    := .T.
		Endif
		
		DbSelectArea("PA1")
		//Filtra os registros pela data de precificacao / producao
		If Empty(dDatPrec) .And. Empty(dDatProd)
			DbSkip()
			LOOP
		ElseIf (DTOS(dDatPrec)   < DTOS(dDataMin) .OR. DTOS(dDatPrec)   > DTOS(dDataMax)) .And. ;
			(DTOS(dDatProd)   < DTOS(dDataMin) .OR. DTOS(dDatProd)   > DTOS(dDataMax))
			DbSkip()
			LOOP
		EndIf
		
		// Posiciona na data de precificacao que sera considerada com data de producao
		//
		DbSelectArea("PA5")
		DbSetOrder(1)
		If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			While !PA5->(Eof()) .And. PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
				PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .And. !BOF()
				
				// Envelope faturado no periodo
				If PA5->PA5_STATUS == "F" .And. (PA5->PA5_DATA >= dDataMin .Or. PA5->PA5_DATA <= dDataMax)
					lFaturado := .T.
					dFaturado := PA5->PA5_DATA
				Endif
				
				// Entrega de cortesia no periodo
				If PA5->PA5_STATUS == "T" .And. (PA5->PA5_DATA >= dDataMin .Or. PA5->PA5_DATA <= dDataMax)
					lEntregue := .T.
					dEntregue := PA5->PA5_DATA
				Endif
				
				DbSelectArea("PA5")
				PA5->(DbSkip())
			End
		EndIf
		
		If MV_PAR19 == 3 // Somente faturado
			If !lFaturado
				PA1->(DbSkip())
				Loop
			Endif
		Endif
		
		dbSelectArea("PA2")
		dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE+ITEM
		dbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		
		While !PA2->(Eof()) .AND. PA2->PA2_FILIAL = PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO = PA1->PA1_ENVELO .AND.;
			PA2->PA2_CLIENT = PA1->PA1_CODCLI .AND. PA2->PA2_LOJA   = PA1->PA1_LOJA
			//Se nao for a mesma data de producao e o item for de reutilizacao desconsidera
			If !lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL" .And. (dDatProd < dDataMin .Or. dDatProd > dDataMax)
				dbSelectArea("PA2")
				dbSkip()
				LOOP
			EndIf
			
			//VALIDAR SE O ENVELOPE FOI PRODUZIDO PELA REUTILIZACAO E DEIXAR SOMENTE O ULTIMO ITEM	NO RELATORIO
			If lProduz .And. (dDatPrec < dDataMin .Or. dDatPrec > dDataMax)
				//pesquiso ate o ultimo item
				While !PA2->(Eof()) .AND. PA2->PA2_FILIAL = PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO = PA1->PA1_ENVELO .AND.;
					PA2->PA2_CLIENT = PA1->PA1_CODCLI .AND. PA2->PA2_LOJA   = PA1->PA1_LOJA
					DbSelectArea("PA2")
					DbSkip()
				End
				//volto a posicao para o ultimo item do Envelope
				DbSelectArea("PA2")
				DbSkip(-1)
			EndIf
			
			// Filtra por produto
			IF PA2->PA2_PRODUT >= mv_par07 .and. PA2->PA2_PRODUT <= mv_par08
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				cChavPesq	:=	KxRetFil("SB1","PA2->PA2_FILIAL")
				dbSeek(&(cChavPesq)+PA2->PA2_PRODUT)
				
				// Filtra por Grupo
				IF	SB1->B1_GRUPO >= mv_par05 .AND. SB1->B1_GRUPO <= mv_par06 .AND.;
					SB1->B1_PROD <> "P" // Somente sao considerados os Servicos
					
					If lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL"
						dDtEnv := dDatProd
					Else
						dDtEnv := dDatPrec
					EndIf
					
					// Procura a tabela de preco correta
					_cTabela := TabPreco(PA2->PA2_CLIENT,PA2->PA2_LOJA)
					
					_nPreco := 0
					If MV_PAR20 == 1
						dbSelectArea("SB0")
						dbSetOrder(1)
						If dbSeek(PA2->PA2_FILIAL+PA2->PA2_PRODUT)
							_nPreco := SB0->&("B0_PRV"+_cTabela)
						Endif
					Endif
					// Se o preco no SB0 estiver zerado, ou MV_PAR20 for diferente de 1
					// pega o preco do PA2
					If _nPreco <= 0
						_nPreco := PA2->PA2_VRUNIT
					Endif
					
					dbSelectArea("TRB")
					If !dbSeek(PA2->PA2_PRODUT + "PRODUCAO")
						// Grava o Arquivo
						Reclock("TRB",.T.)
						TRB->TRB_FILIAL 	:= PA1->PA1_FILIAL
						TRB->TRB_PRODUT 	:= PA2->PA2_PRODUT
						
						// periodo de producao
						If dDtEnv >= mv_par13 .and. dDtEnv <= mv_par14
							AADD(aEnv1,{PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT})
							TRB->TRB_QENV		:= 1
							TRB->TRB_QUANT  	:= PA2->PA2_QUANT
							TRB->TRB_VRTOT		:= _nPreco * PA2->PA2_QUANT
						Endif
						
						// 2o. periodo
						If dDtEnv >= mv_par17 .and. dDtEnv <= mv_par18
							AADD(aEnv2,{PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT})
							TRB->TRB_QENV2P	:= 1
							TRB->TRB_QTD2P  	:= PA2->PA2_QUANT
							TRB->TRB_VRT2P		:= _nPreco * PA2->PA2_QUANT
						Endif
						
						TRB->TRB_TIPO   	:= "PRODUCAO"
						TRB->TRB_GRUPO  	:= SB1->B1_GRUPO
						TRB->TRB_DESC	 	:= SB1->B1_DESC
						MsUnlock()
					Else
						Reclock("TRB",.F.)
						
						// periodo de producao
						If dDtEnv >= mv_par13 .and. dDtEnv <= mv_par14
							If ASCAN(aEnv1,{ |x| x[1] == PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT }) == 0 .And.;
								PA2->PA2_QUANT > 0
								TRB->TRB_QENV		+= 1
							EndIf
							TRB->TRB_QUANT  	+= PA2->PA2_QUANT
							TRB->TRB_VRTOT		+= _nPreco * PA2->PA2_QUANT
						Endif
						
						// 2o. periodo
						If dDtEnv >= mv_par17 .and. dDtEnv <= mv_par18
							If ASCAN(aEnv2,{ |x| x[1] == PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+PA2->PA2_PRODUT }) == 0 .And.;
								PA2->PA2_QUANT > 0
								TRB->TRB_QENV2P	+= 1
							EndIf
							TRB->TRB_QTD2P  	+= PA2->PA2_QUANT
							TRB->TRB_VRT2P		+= _nPreco * PA2->PA2_QUANT
						Endif
						
						
						MsUnlock()
					EndIf
					
					Cortesia()
				Endif
			Endif
			
			dbSelectArea("PA2")
			dbSkip()
		End
		
		dbSelectArea("PA1")
		dbSkip()
	End
#ENDIF
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³_Perdas   ³ Autor ³                    ³ Data ³             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Transfere os Dados para o Arquivo Temporario               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³18.07.05³084088³Nao estava sendo respeitado o filtro para ³±±
±±³            ³        ³      ³minilabs  na rotina de perdas             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
  */
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ * * * PERDAS * * *                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _Perdas()
Local _cTabela := SuperGetMv("MV_TABPAD")

#IFDEF TOP   // Busca dados quando for SQL
	_cQuery := "SELECT PA8.PA8_PRODUT as T_PRODUT, PA8.PA8_ENVELO as T_ENVELO, PA8.PA8_CODCLI as T_CODCLI, "
	_cQuery += "       PA8.PA8_LOJA   as T_LOJA  , SB1.B1_GRUPO   as T_GRUPO , PA8.PA8_FILIAL as T_FILIAL, "
	_cQuery += "       PA8.PA8_QTD    as T_QTD   , PA8.PA8_DATA   as T_DATA  , SB1.B1_DESC    as T_DESC  , "
	_cQuery += "       SB0.B0_PRV1    as T_PRV1  , SB0.B0_PRV2    as T_PRV2  , SB0.B0_PRV3    as T_PRV3  , "
	_cQuery += "       SB0.B0_PRV4    as T_PRV4  , SB0.B0_PRV5    as T_PRV5  , SB0.B0_PRV6    as T_PRV6  , "
	_cQuery += "       SB0.B0_PRV7    as T_PRV7  , SB0.B0_PRV8    as T_PRV8  , SB0.B0_PRV9    as T_PRV9    "
	_cQuery += "   FROM " + RetSqlName("PA8") + " PA8, "
	_cQuery += "        " + RetSqlName("SB1") + " SB1, "
	_cQuery += "        " + RetSqlName("SB0") + " SB0  "
	_cQuery += "   WHERE PA8.D_E_L_E_T_ <> '*' AND "
	_cQuery += "         SB1.D_E_L_E_T_ <> '*' AND "
	_cQuery += "         SB0.D_E_L_E_T_ <> '*' AND "
	_cQuery += "         SB1.B1_COD    = PA8.PA8_PRODUT AND "
	_cQuery += "         SB0.B0_COD    = PA8.PA8_PRODUT AND "
	_cQuery += "         SB0.B0_FILIAL = PA8.PA8_FILIAL AND "
	_cQuery += "         SB1.B1_GRUPO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND"
	_cQuery += "        (PA8.PA8_DATA BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "' OR"
	_cQuery += "         PA8.PA8_DATA BETWEEN '" + DTOS(MV_PAR17) + "' AND '" + DTOS(MV_PAR18) + "') AND"
	_cQuery += "         PA8.PA8_FILIAL BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND"
	_cQuery += "         PA8.PA8_PRODUT BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND"
	_cQuery += "         PA8.PA8_ENVELO BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND"
	_cQuery += "         PA8.PA8_CODCLI BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' AND"
	_cQuery += "         PA8.PA8_NUMMAQ BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "'"
	_cQuery += "   ORDER BY PA8.PA8_DATA"
	TCQUERY _cQuery NEW ALIAS "PER"
	DbSelectArea("PER")
	PER->(DbGoTop())
	_nQtdEnv := (MV_PAR18-MV_PAR17)+(MV_PAR14-MV_PAR13)
	_dDatCor := CTOD("")
	While !PER->(Eof())
		If _dDatCor <> STOD(PER->T_DATA)
			_dDatCor := STOD(PER->T_DATA)
		Endif
		
		// Verifica qual a tabela de preco
		_cTabela := TabPreco(PER->T_CODCLI,PER->T_LOJA)

		// Grava o Arquivo
		dbSelectArea("TRB")
		If !dbSeek(PER->T_PRODUT + "PERDAS")
			Reclock("TRB",.T.)
			TRB->TRB_FILIAL 	:= PER->T_FILIAL
			TRB->TRB_PRODUT 	:= PER->T_PRODUT
			
			If STOD(PER->T_DATA) >= MV_PAR13 .and. STOD(PER->T_DATA) <= MV_PAR14
				TRB->TRB_QUANT  	:= PER->T_QTD
				TRB->TRB_VRTOT		:= PER->T_QTD * PER->&("T_PRV"+_cTabela)  // Preco do Produto
			Endif
			If STOD(PER->T_DATA) >= MV_PAR17 .and. STOD(PER->T_DATA) <= MV_PAR18
				TRB->TRB_QTD2P  	:= PER->T_QTD
				TRB->TRB_VRT2P	   := PER->T_QTD * PER->&("T_PRV"+_cTabela) // Preco do Produto
			Endif
			TRB->TRB_TIPO   	:= "PERDAS  "
			TRB->TRB_GRUPO  	:= PER->T_GRUPO
			TRB->TRB_DESC	 	:= PER->T_DESC
			MsUnlock()
		Else
			Reclock("TRB",.F.)
			If STOD(PER->T_DATA) >= MV_PAR13 .and. STOD(PER->T_DATA) <= MV_PAR14
				TRB->TRB_QUANT  += PER->T_QTD
				TRB->TRB_VRTOT  += PER->T_QTD * PER->&("T_PRV"+_cTabela)  // Preco do Produto
			Endif
			If STOD(PER->T_DATA) >= MV_PAR17 .and. STOD(PER->T_DATA) <= MV_PAR18
				TRB->TRB_QTD2P  	+= PER->T_QTD
				TRB->TRB_VRT2P		+= PER->T_QTD * PER->&("T_PRV"+_cTabela)  // Preco do Produto
			Endif
			MsUnlock()
		EndIf
		DbSelectArea("PER")
		PER->(DbSkip())
	End
	PER->(DbCloseArea())
#ELSE  // Busca dados quando for DBF
	dbSelectArea("PA8")
	dbSetOrder(1)	// FILIAL+DATA+PRODUTO
	
	dbSeek(mv_par01,.T.) // Localiza Filial
	While PA8->(!Eof()) .AND. PA8_FILIAL <= mv_par02
		
		//	Filtra Data, Produto, Envelope e Cliente
		If	PA8->PA8_DATA 		< 	mv_par11	.OR.	PA8->PA8_DATA 		> 	mv_par12		.OR.	;
			PA8->PA8_PRODUT 	< 	mv_par07	.OR.	PA8->PA8_PRODUT 	> 	mv_par08		.OR.	;
			PA8->PA8_ENVELO	<	mv_par03	.OR.	PA8->PA8_ENVELO	>	mv_par04		.OR.	;
			PA8->PA8_CODCLI	<	mv_par09	.OR.	PA8->PA8_CODCLI	>	mv_par10
			dbSkip()
			Loop
		Endif
		
		If PA8->PA8_DATA < mv_par13 .or. PA8->PA8_DATA > mv_par14
			If PA8->PA8_DATA < mv_par17 .or. PA8->PA8_DATA > mv_par18
				DbSkip()
				LOOP
			Endif
		Endif

		// Filtra Maquina
		If PA8->PA8_NUMMAQ < MV_PAR15 .Or. PA8->PA8_NUMMAQ > MV_PAR16
			dbSkip()
			Loop
		EndIf
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		cChavPesq	:=	KxRetFil("SB1","PA8->PA8_FILIAL")
		dbSeek(&(cChavPesq)+PA8->PA8_PRODUT)
		
		// Filtra por Grupo
		IF	SB1->B1_GRUPO >= mv_par05 .AND. SB1->B1_GRUPO <= mv_par06
			// Fornece o Preco de Custo
			dbSelectArea("SB0")
			dbSetOrder(1)
			cChavPesq	:=	KxRetFil("SB0","PA8->PA8_FILIAL")
			dbSeek(&(cChavPesq)+PA8->PA8_PRODUT)
			// Verifica nome do Cliente
			dbSelectArea("SA1")
			dbSetOrder(1)
			cChavPesq	:=	KxRetFil("SA1","PA8->PA8_FILIAL")
			dbSeek(&(cChavPesq)+PA8->PA8_CODCLI+PA8->PA8_LOJA)
			// Verifica Status do Envelope, caso o Envelope tenha sido informado nas Perdas
			If	!Empty(PA8->PA8_ENVELO)
				dbSelectArea("PA1")
				dbSetOrder(1)
				dbSeek(PA8->PA8_FILIAL+PA8->PA8_ENVELO+PA8->PA8_CODCLI+PA8->PA8_LOJA)
			Endif
			
			// Verifica qual a tabela de preço correta
			_cTabela := TabPreco(PA8->PA8_CODCLI,PA8->PA8_LOJA)
		
			// Grava o Arquivo
			dbSelectArea("TRB")
			If !dbSeek(PA8->PA8_PRODUT + "PERDAS")
				Reclock("TRB",.T.)
				TRB->TRB_FILIAL 	:= PA8->PA8_FILIAL
				TRB->TRB_PRODUT 	:= PA8->PA8_PRODUT
				
				If PA8->PA8_DATA >= mv_par13 .and. PA8->PA8_DATA <= mv_par14
					TRB->TRB_QUANT  	:= PA8->PA8_QTD
					TRB->TRB_VRTOT		:= PA8->PA8_QTD * SB0->&("B0_PRV"+_cTabela)  // Preco do Produto
				Endif
				
				If PA8->PA8_DATA >= mv_par17 .and. PA8->PA8_DATA <= mv_par18
					TRB->TRB_QTD2P  	:= PA8->PA8_QTD
					TRB->TRB_VRT2P	:= PA8->PA8_QTD  * SB0->&("B0_PRV"+_cTabela)  // Preco do Produto
				Endif
				
				TRB->TRB_TIPO   	:= "PERDAS  "
				TRB->TRB_GRUPO  	:= SB1->B1_GRUPO
				TRB->TRB_DESC	 	:= SB1->B1_DESC
				MsUnlock()
			Else
				Reclock("TRB",.F.)
				
				If PA8->PA8_DATA >= mv_par13 .and. PA8->PA8_DATA <= mv_par14
					TRB->TRB_QUANT  += PA8->PA8_QTD
					TRB->TRB_VRTOT  += PA8->PA8_QTD * SB0->&("B0_PRV"+_cTabela)  // Preco do Produto
				Endif
				
				If PA8->PA8_DATA >= mv_par17 .and. PA8->PA8_DATA <= mv_par18
					TRB->TRB_QTD2P  	+= PA8->PA8_QTD
					TRB->TRB_VRT2P	+= PA8->PA8_QTD * SB0->&("B0_PRV"+_cTabela)  // Preco do Produto
				Endif
				
				MsUnlock()
			EndIf
		Endif
		dbSelectArea("PA8")
		dbSkip()
	End
#ENDIF
Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ * * * VENDAS * * *                                ³
//³ Transfere os Dados para o Arquivo Temporario      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _Vendas()
_dDataMin := IIF(MV_PAR13<MV_PAR14,MV_PAR13,MV_PAR14)
cTipo     := "V"
#IFDEF TOP   // Busca dados quando for SQL
	// Vendas no 1o. Periodo
	_cQuery := "SELECT SB1.B1_GRUPO as T_GRUPO, SUM(SD2.D2_QUANT) as T_QUANT, SUM(SD2.D2_TOTAL) as T_TOTAL, "
	_cQuery += "   COUNT(*) as T_QTDENV"
	_cQuery += "   FROM " + RetSqlName("SD2") + " SD2, "
	_cQuery += "        " + RetSqlName("SB1") + " SB1  "
	_cQuery += "   WHERE SD2.D_E_L_E_T_ <> '*'        AND "
	_cQuery += "         SB1.D_E_L_E_T_ <> '*'        AND "
	_cQuery += "         SD2.D2_COD     =  SB1.B1_COD AND "
	_cQuery += "         SB1.B1_GRUPO   BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND"
	_cQuery += "         SB1.B1_PROD    <> 'P'        AND "
	_cQuery += "         SD2.D2_ENVELO  <> ''         AND "
	_cQuery += "         SD2.D2_ENVELO  BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND"
	_cQuery += "         SD2.D2_CLIENTE BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' AND"
	_cQuery += "         SD2.D2_COD     BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND"
	_cQuery += "         SD2.D2_FILIAL  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND"
	_cQuery += "         SD2.D2_EMISSAO BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "'"
	_cQuery += "   GROUP BY SB1.B1_GRUPO "
	TCQUERY _cQuery NEW ALIAS "VEN1"
	dbSelectArea("VEN1")
	VEN1->(DbGoTop())
	While !VEN1->(Eof())
		dbSelectArea("TRB2")
		If !dbSeek(VEN1->T_GRUPO + cTipo)
			If Reclock("TRB2",.T.)
				Replace TRB2->TRB_GRUPO with VEN1->T_GRUPO 	,;
				TRB2->TRB_TIPO  with cTipo 				,;
				TRB2->TRB_QENV  with VEN1->T_QTDENV	,;
				TRB2->TRB_QUANT with VEN1->T_QUANT	,;
				TRB2->TRB_VRTOT with VEN1->T_TOTAL
			Endif
		Else
			If Reclock("TRB2",.F.)
				Replace TRB2->TRB_QENV  with TRB2->TRB_QENV+VEN1->T_QTDENV ,;
				TRB2->TRB_QUANT with TRB2->TRB_QUANT+VEN1->T_QUANT ,;
				TRB2->TRB_VRTOT with TRB2->TRB_VRTOT+VEN1->T_TOTAL
			Endif
		Endif
		TRB2->(MsUnlock())
		DbSelectArea("VEN1")
		VEN1->(DbSkip())
	End
	DbSelectArea("VEN1")
	VEN1->(DbCloseArea())
	// Vendas no 2o. Periodo
	_cQuery := "SELECT SB1.B1_GRUPO as T_GRUPO, SUM(SD2.D2_QUANT) as T_QUANT, SUM(SD2.D2_TOTAL) as T_TOTAL, "
	_cQuery += "   COUNT(*) as T_QTDENV"
	_cQuery += "   FROM " + RetSqlName("SD2") + " SD2, "
	_cQuery += "        " + RetSqlName("SB1") + " SB1  "
	_cQuery += "   WHERE SD2.D_E_L_E_T_ <> '*'        AND "
	_cQuery += "         SB1.D_E_L_E_T_ <> '*'        AND "
	_cQuery += "         SD2.D2_COD     =  SB1.B1_COD AND "
	_cQuery += "         SB1.B1_GRUPO   BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND"
	_cQuery += "         SB1.B1_PROD    <> 'P'        AND "
	_cQuery += "         SD2.D2_ENVELO  <> ''         AND "
	_cQuery += "         SD2.D2_ENVELO  BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND"
	_cQuery += "         SD2.D2_CLIENTE BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "' AND"
	_cQuery += "         SD2.D2_COD     BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND"
	_cQuery += "         SD2.D2_FILIAL  BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND"
	_cQuery += "         SD2.D2_EMISSAO BETWEEN '" + DTOS(MV_PAR17) + "' AND '" + DTOS(MV_PAR18) + "'"
	_cQuery += "   GROUP BY SB1.B1_GRUPO "
	TCQUERY _cQuery NEW ALIAS "VEN2"
	dbSelectArea("VEN2")
	VEN2->(DbGoTop())
	While !VEN2->(Eof())
		dbSelectArea("TRB2")
		If !dbSeek(VEN2->T_GRUPO + cTipo)
			If Reclock("TRB2",.T.)
				Replace TRB2->TRB_GRUPO  with VEN2->T_GRUPO 	,;
				TRB2->TRB_TIPO   with cTipo 			,;
				TRB2->TRB_QENV2P with VEN2->T_QTDENV	,;
				TRB2->TRB_QTD2P  with VEN2->T_QUANT	,;
				TRB2->TRB_VRT2P  with VEN2->T_TOTAL
			Endif
		Else
			If Reclock("TRB2",.F.)
				Replace TRB2->TRB_QENV2P with TRB2->TRB_QENV2P+VEN2->T_QTDENV ,;
				TRB2->TRB_QTD2P  with TRB2->TRB_QTD2P+VEN2->T_QUANT   ,;
				TRB2->TRB_VRT2P  with TRB2->TRB_VRT2P+VEN2->T_TOTAL
			Endif
		Endif
		TRB2->(MsUnlock())
		DbSelectArea("VEN2")
		VEN2->(DbSkip())
	End
	DbSelectArea("VEN2")
	VEN2->(DbCloseArea())
#ELSE  // Busca dados quando for DBF
	DbSelectArea("SD2")
	DbSetOrder(5) // FILIAL + EMISSAO + NUMSEQ
	DbSeek(MV_PAR01+DTOS(_dDataMin),.T.)
	While !SD2->(Eof()) .AND. SD2->D2_FILIAL <= MV_PAR02
		
		// Verifica Periodo de Producao
		If SD2->D2_EMISSAO < MV_PAR13 .Or.	SD2->D2_EMISSAO > MV_PAR14
			If SD2->D2_EMISSAO < MV_PAR17 .OR.	SD2->D2_EMISSAO > MV_PAR18
				SD2->(DbSkip())
				Loop
			Endif
		Endif
		// Verifica Envelope Envelope
		If Empty(SD2->D2_ENVELO)
			SD2->(DbSkip())
			Loop
		Endif
		If SD2->D2_ENVELO < MV_PAR03 .Or. SD2->D2_ENVELO > MV_PAR04
			SD2->(DbSkip())
			Loop
		Endif
		// Verifica Cliente
		If SD2->D2_CLIENTE < MV_PAR09 .Or. SD2->D2_CLIENTE > MV_PAR10
			SD2->(DbSkip())
			Loop
		Endif
		// Verifica Produto
		If SD2->D2_COD >= MV_PAR07 .and. SD2->D2_COD <= MV_PAR08
			DbSelectArea("SB1")
			DbSetOrder(1)
			cChavPesq := KxRetFil("SB1","SD2->D2_FILIAL")
			DbSeek(&(cChavPesq)+SD2->D2_COD)
			// Verifica Grupo
			If SB1->B1_GRUPO >= MV_PAR05 .AND. SB1->B1_GRUPO <= MV_PAR06 .AND.;
				SB1->B1_PROD <> "P" // Somente sao considerados os Servicos
				DbSelectArea("TRB2")
				If !dbSeek(SB1->B1_GRUPO + cTipo)
					If Reclock("TRB2",.T.)
						TRB2->TRB_GRUPO  	:= SB1->B1_GRUPO
						TRB2->TRB_TIPO   	:= cTipo
						// periodo de producao
						If SD2->D2_EMISSAO >= MV_PAR13 .And. SD2->D2_EMISSAO <= MV_PAR14
							TRB2->TRB_QENV		:= 1
							TRB2->TRB_QUANT	:= SD2->D2_QUANT
							TRB2->TRB_VRTOT 	:= SD2->D2_TOTAL
						Endif
						// 2o. periodo
						If SD2->D2_EMISSAO >= MV_PAR17 .And. SD2->D2_EMISSAO <= MV_PAR18
							TRB2->TRB_QENV2P	:= 1
							TRB2->TRB_QTD2P	:= SD2->D2_QUANT
							TRB2->TRB_VRT2P	:= SD2->D2_TOTAL
						Endif
					Endif
				Else
					If Reclock("TRB2",.F.)
						// periodo de producao
						If SD2->D2_EMISSAO >= MV_PAR13 .And. SD2->D2_EMISSAO <= MV_PAR14
							TRB2->TRB_QENV  	+= 1
							TRB2->TRB_QUANT  	+= SD2->D2_QUANT
							TRB2->TRB_VRTOT	+= SD2->D2_TOTAL
						Endif
						// 2o. periodo
						If SD2->D2_EMISSAO >= MV_PAR17 .And. SD2->D2_EMISSAO <= MV_PAR18
							TRB2->TRB_QENV2P	+= 1
							TRB2->TRB_QTD2P  	+= SD2->D2_QUANT
							TRB2->TRB_VRT2P	+= SD2->D2_TOTAL
						Endif
					Endif
				Endif
				MsUnlock()
			Endif
		Endif
		SD2->(DbSkip())
	Enddo
#ENDIF
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LjK660Imp³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Auditoria de Envelopes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	   ³ Sigaloja 	               						    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK660Imp()

Local cCabec1     := Space(55) + "--------- " + dtoc(mv_par13)+ " - " + dtoc(mv_par14) +" ---------   ------- " + dtoc(mv_par17) + " - " + dtoc(mv_par18) + " -------"
Local cCabec2     := OemToAnsi(STR0029) //"Produto                                                   Grupo  Qt.Envelopes  Quantidade    Valor Total"
Local cCabec3     := ""
Local cnomeprog   := "KEXR660"
Local cArqIndex, cIndex, I

Private aCampos	:={}
Private cGrpAtu, cCliAtu, cProdAtu
Private nOrdem 	:= 0

nOrdem            := aReturn[8]
li                := 80

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Indice de acordo com Ordem Escolhida       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem == 1
	cIndex:= "TRB_GRUPO+TRB_PRODUT+TRB_TIPO"
	ctitulo+= OemToAnsi(STR0030)  // " - Por Grupo de Produtos"
Else
	cIndex:= "TRB_PRODUT+TRB_TIPO"
	ctitulo+= OemToAnsi(STR0031)  // " - Por Produtos"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para TRB - Arquivo de Trabalho     ³
//³ que contem os dados a serem Impressos             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqIndex 	:= CriaTrab(nil,.f.)
DbSelectArea("TRB")
IndRegua("TRB",cArqIndex,cIndex,,,OemToAnsi(STR0033)) // "Aguarde... Gerando Arquivo para Impressao..."
SetRegua(RecCount())

dbGoTop()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFlag:=.f.

cGrpAtu	:=	TRB->TRB_GRUPO
cProdAtu	:=	TRB->TRB_PRODUT

While !Eof()
	
	IncRegua()
	nLastKey := Inkey()
	
	IF lEnd
		// CANCELADO PELO OPERADOR
		@PROW()+1,001 PSAY OemToAnsi(STR0007)// "Operacao Cancelada pelo Operador"
		Exit
	EndIf
	
	If li >= 58
		Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Detalha Relatorio Analitico                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	li := li + 1
	Detalha(li)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores do Relatorio                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For I := 1 To 2
		IF TRB->TRB_TIPO $ "PRODUCAO"
			aTotais[I,1]	:=	aTotais[I,1]	+ 	TRB->TRB_QENV
			aTotais[I,2]	:=	aTotais[I,2]	+ 	TRB->TRB_QUANT
			aTotais[I,3] 	:=	aTotais[I,3] 	+	TRB->TRB_VRTOT
			aTotais[I,4] 	:=	aTotais[I,4] 	+	TRB->TRB_VRTOT
			
			aTot2p[I,1]	:=	aTot2p[I,1]	+ 	TRB->TRB_QENV2P
			aTot2p[I,2]	:=	aTot2p[I,2]	+ 	TRB->TRB_QTD2P
			aTot2p[I,3] 	:=	aTot2p[I,3] 	+	TRB->TRB_VRT2P
			aTot2p[I,4] 	:=	aTot2p[I,4] 	+	TRB->TRB_VRT2P
			
		Else 	// Perdas
			aTotais[I,5]	:=	aTotais[I,5]	+ 	TRB->TRB_QENV
			aTotais[I,6]	:=	aTotais[I,6]	+ 	TRB->TRB_QUANT
			aTotais[I,7] 	:=	aTotais[I,7] 	+	TRB->TRB_VRTOT
			aTotais[I,8] 	:=	aTotais[I,8] 	+	TRB->TRB_VRTOT
			
			aTot2p[I,5]	:=	aTot2p[I,5]	+ 	TRB->TRB_QENV2P
			aTot2p[I,6]	:=	aTot2p[I,6]	+ 	TRB->TRB_QTD2P
			aTot2p[I,7] 	:=	aTot2p[I,7] 	+	TRB->TRB_VRT2P
			aTot2p[I,8] 	:=	aTot2p[I,8] 	+	TRB->TRB_VRT2P
		Endif
	Next
	
	dbSkip()
	
	// Verifica Quebras
	If nOrdem == 1 .And. cGrpAtu <> TRB->TRB_GRUPO // Quebra por Grupo de Produto
		SubTot("GRUPO")
		aTotais[2,1]    :=  0
		aTotais[2,2]    :=  0
		aTotais[2,3]    :=  0
		aTotais[2,5]    :=  0
		aTotais[2,6]    :=  0
		aTotais[2,7]    :=  0
		
		aTot2p[2,1]	   := 0
		aTot2p[2,2]	   := 0
		aTot2p[2,3]	   := 0
		aTot2p[2,5]	   := 0
		aTot2p[2,6]	   := 0
		aTot2p[2,7]	   := 0
		
		cGrpAtu         :=  TRB->TRB_GRUPO
		cProdAtu        :=  TRB->TRB_PRODUT
	Endif
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li	:= li + 1
Imptot()

Roda(0,"",cTamanho)

dbSelectArea("TRB")
dbCloseArea()
Ferase(cNomeArq + ".DBF" )
Ferase(cArqIndex+ OrdBagExt( ))

dbSelectArea("TRB2")
dbCloseArea()
Ferase(cNomeArq2 + ".DBF" )
Ferase(cArqIndex2+ OrdBagExt( ))

Set Device To Screen
Set Filter To

If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Detalha  ³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Analitico                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja 	            							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Detalha()

//"Produto                                                   Grupo  Qt.Envelopes  Quantidade    Valor Total"
//"123456789012345 1234567890123456789012345678901234567890  xxxx     999,999.99  999,999.99 999.999.999,99
//"
//"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         9         0         1
@ li,000 pSay	TRB->TRB_PRODUT
@ li,016 pSay	Iif(TRB->TRB_TIPO=="PRODUCAO",SUBSTR(TRB->TRB_DESC,1,30),SUBSTR(TRB->TRB_DESC,1,30-(Len(STR0045)+1))+"-"+OemToAnsi(STR0045)) // PERDAS
@ li,048 pSay	TRB->TRB_GRUPO
@ li,057 pSay	Transform(TRB->TRB_QENV,"@E 999,999.99")
@ li,069 pSay	Transform(TRB->TRB_QUANT,"@E 999,999.99")
@ li,080 pSay	Transform(TRB->TRB_VRTOT,"@E 999,999,999.99")

@ li,095 pSay	Transform(TRB->TRB_QENV2P,"@E 999,999.99")
@ li,107 pSay	Transform(TRB->TRB_QTD2P,"@E 999,999.99")
@ li,118 pSay	Transform(TRB->TRB_VRT2P,"@E 999,999,999.99")

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SubTotal ³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Sub-Total                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Subtot(cParam)

Local cTipoQuebra := cParam
Local cAlias := Alias()

If cTipoQuebra $ "GRUPO"
	DbSelectArea("SBM")
	DbSetOrder(1)
	DbSeek( xFilial("SBM") + cGrpAtu )
	DbSelectArea(cAlias)
	
	li++
	li++
	@ li,00 			pSay  OemToAnsi(STR0035)	// "Total Grupo "
	@ li,pCol()		pSay  cGrpAtu + " " + Left(SBM->BM_DESC,25)
Endif

If cTipoQuebra $ "GRUPO"		// Quebras Disponiveis
	@ li,045		   	pSay	OemToAnsi(STR0044)	//  "Producao"
	@ li,057 			pSay	Transform(aTotais[2,1],"@E 999,999.99")
	@ li,069 			pSay	Transform(aTotais[2,2],"@E 999,999.99")
	@ li,080 			pSay	Transform(aTotais[2,3],"@E 999,999,999.99")
	@ li,095 			pSay	Transform(aTot2p[2,1],"@E 999,999.99")
	@ li,107 			pSay	Transform(aTot2p[2,2],"@E 999,999.99")
	@ li,118 			pSay	Transform(aTot2p[2,3],"@E 999,999,999.99")
	
	li++
	
	@ li,045		   	pSay	OemToAnsi(STR0045)	//  "Perdas"
	@ li,057 			pSay	Transform(aTotais[2,5],"@E 999,999.99")
	@ li,069 			pSay	Transform(aTotais[2,6],"@E 999,999.99")
	@ li,080 			pSay	Transform(aTotais[2,7],"@E 999,999,999.99")
	@ li,095 			pSay	Transform(aTot2p[2,5],"@E 999,999.99")
	@ li,107 			pSay	Transform(aTot2p[2,6],"@E 999,999.99")
	@ li,118 			pSay	Transform(aTot2p[2,7],"@E 999,999,999.99")
	
	Imp_Vendas()
	
	/*
	aTotais[2,1]	:=	0
	aTotais[2,2]	:=	0
	aTotais[2,3]	:=	0
	aTotais[2,5]	:=	0
	aTotais[2,6]	:=	0
	aTotais[2,7]	:=	0
	
	aTot2p[2,1]	 :=	0
	aTot2p[2,2]	 :=	0
	aTot2p[2,3]	 :=	0
	aTot2p[2,5]	 :=	0
	aTot2p[2,6]	 :=	0
	aTot2p[2,7]	 :=	0
	
	cGrpAtu			:=	TRB->TRB_GRUPO
	cProdAtu			:=	TRB->TRB_PRODUT
	*/
Endif

li++

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	   ³ ImpTot   ³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Total Geral                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaloja                							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imptot()

Local  i  :=0 

@ li,000  		pSay  OemToAnsi(STR0038)	// "Total da Producao   "
@ li,057 		pSay	Transform(aTotais[1,1],"@E 999,999.99")
@ li,069 		pSay	Transform(aTotais[1,2],"@E 999,999.99")
@ li,080 		pSay	Transform(aTotais[1,3],"@E 999,999,999.99")
@ li,095 		pSay	Transform(aTot2p[1,1],"@E 999,999.99")
@ li,107 		pSay	Transform(aTot2p[1,2],"@E 999,999.99")
@ li,118 		pSay	Transform(aTot2p[1,3],"@E 999,999,999.99")

li++
@ li,000   		pSay  OemToAnsi(STR0039)	// "Total de Perdas   "
@ li,057 		pSay	Transform(aTotais[1,5],"@E 999,999.99")
@ li,069 		pSay	Transform(aTotais[1,6],"@E 999,999.99")
@ li,080 		pSay	Transform(aTotais[1,7],"@E 999,999,999.99")
@ li,095 		pSay	Transform(aTot2p[1,5],"@E 999,999.99")
@ li,107 		pSay	Transform(aTot2p[1,6],"@E 999,999.99")
@ li,118 		pSay	Transform(aTot2p[1,7],"@E 999,999,999.99")

li++

If nOrdem == 1
	For i = 1 to 2
		@ li,000	pSay	"Total "+Iif(i == 1,OemToAnsi(STR0056),OemToAnsi(STR0057))	//  "Vendas / Cortesia"
		@ li,057	pSay	Transform(VendCort[i,1],"@E 999,999.99")
		@ li,069	pSay	Transform(VendCort[i,2],"@E 999,999.99")
		@ li,080	pSay	Transform(VendCort[i,3],"@E 999,999,999.99")
		@ li,095	pSay	Transform(VendCort[i,4],"@E 999,999.99")
		@ li,107	pSay	Transform(VendCort[i,5],"@E 999,999.99")
		@ li,118	pSay	Transform(VendCort[i,6],"@E 999,999,999.99")
		
		li++
	Next
Endif


li++

@ li,000   		pSay  OemToAnsi(STR0049)	//	"Total Geral "
@ li,057 		pSay	Transform(aTotais[1,1]+aTotais[1,5],"@E 999,999.99")
@ li,069 		pSay	Transform(aTotais[1,2]+aTotais[1,6],"@E 999,999.99")
@ li,080 		pSay	Transform(aTotais[1,3]+aTotais[1,7],"@E 999,999,999.99")
@ li,095 		pSay	Transform(aTot2p[1,1]+aTot2p[1,5],"@E 999,999.99")
@ li,107 		pSay	Transform(aTot2p[1,2]+aTot2p[1,6],"@E 999,999.99")
@ li,118 		pSay	Transform(aTot2p[1,3]+aTot2p[1,7],"@E 999,999,999.99")

li++


Return


Static Function Cortesia()
Local aArea := GetArea()
Local cTipo := "C"
Local dDataOpera := dEntregue
Local _cTabela := SuperGetMv("MV_TABPAD")

If lEntregue .and. (Empty(PA2->PA2_NOTA) .Or. PA2->PA2_NOTA == "REUTIL")
	DbSelectArea("TRB2")
	_nPreco := 0
	If MV_PAR20 == 1
		dbSelectArea("SB0")
		dbSetOrder(1)               
		
		// Verifica a tabela de preco correta
		_cTabela := TabPreco(PA2->PA2_CLIENT,PA2->PA2_LOJA)
		
		If dbSeek(PA2->PA2_FILIAL+PA2->PA2_PRODUT)
			_nPreco := SB0->&("B0_PRV"+_cTabela)
		Endif
	Endif
	// Se o preco no SB0 estiver zerado, ou MV_PAR20 for diferente de 1
	// pega o preco do PA2
	If _nPreco <= 0
		_nPreco := PA2->PA2_VRUNIT
	Endif
	
	If !dbSeek(SB1->B1_GRUPO + cTipo)
		Reclock("TRB2",.T.)
		TRB2->TRB_GRUPO  	:= SB1->B1_GRUPO
		TRB2->TRB_TIPO   	:= cTipo
		
		// periodo de producao
		If dDataOpera >= MV_PAR13 .and. dDataOpera <= MV_PAR14
			AADD(aEnvG1,{PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+SB1->B1_GRUPO})
			TRB2->TRB_QENV    := 1
			TRB2->TRB_QUANT   := PA2->PA2_QUANT
			TRB2->TRB_VRTOT   := _nPreco * PA2->PA2_QUANT
		Endif
		
		// 2o. periodo
		If dDataOpera >= MV_PAR17 .and. dDataOpera <= MV_PAR18
			AADD(aEnvG2,{PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+SB1->B1_GRUPO})
			TRB2->TRB_QENV2P	:= 1
			TRB2->TRB_QTD2P  	:= PA2->PA2_QUANT
			TRB2->TRB_VRT2P  	:= _nPreco * PA2->PA2_QUANT
		Endif
	Else
		Reclock("TRB2",.F.)
		// periodo de producao
		If dDataOpera >= MV_PAR13 .and. dDataOpera <= MV_PAR14
			If ASCAN(aEnvG1,{ |x| x[1] == PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+SB1->B1_GRUPO }) == 0 .And.;
				PA2->PA2_QUANT > 0
				TRB2->TRB_QENV	+= 1
			EndIf
			TRB2->TRB_QUANT  	+= PA2->PA2_QUANT
			TRB2->TRB_VRTOT	+= _nPreco * PA2->PA2_QUANT
		Endif
		
		// 2o. periodo
		If dDataOpera >= MV_PAR17 .and. dDataOpera <= MV_PAR18
			If ASCAN(aEnvG2,{ |x| x[1] == PA2->PA2_FILIAL+PA2->PA2_CLIENT+PA2->PA2_LOJA+PA2->PA2_ENVELO+SB1->B1_GRUPO }) == 0 .And.;
				PA2->PA2_QUANT > 0
				TRB2->TRB_QENV2P	+= 1
			EndIf
			TRB2->TRB_QTD2P  	+= PA2->PA2_QUANT
			TRB2->TRB_VRT2P	+= _nPreco * PA2->PA2_QUANT
		Endif
	Endif
	
	MsUnlock()
Endif
RestArea(aArea)
Return


Static Function Imp_Vendas()
Local aArea   := GetArea()
Local Valores := {{0,0,0,0,0,0},{0,0,0,0,0,0}}
Local i       :=0

For i = 1 to 2
	DbSelectArea("TRB2")
	If DbSeek(cGrpAtu + Iif(i == 1,"V","C"))
		Valores[i,1] := TRB2->TRB_QENV
		Valores[i,2] := TRB2->TRB_QUANT
		Valores[i,3] := TRB2->TRB_VRTOT
		Valores[i,4] := TRB2->TRB_QENV2P
		Valores[i,5] := TRB2->TRB_QTD2P
		Valores[i,6] := TRB2->TRB_VRT2P
	Endif
Next

li++

For i = 1 to 2
	If MV_PAR21 == 2 .And. i == 1
		Loop
	Endif

	@ li,045	pSay	Iif(i == 1,OemToAnsi(STR0056),OemToAnsi(STR0057))	//  "Vendas / Cortesia"
	@ li,057	pSay	Transform(Valores[i,1],"@E 999,999.99")
	@ li,069	pSay	Transform(Valores[i,2],"@E 999,999.99")
	@ li,080	pSay	Transform(Valores[i,3],"@E 999,999,999.99")
	@ li,095	pSay	Transform(Valores[i,4],"@E 999,999.99")
	@ li,107	pSay	Transform(Valores[i,5],"@E 999,999.99")
	@ li,118	pSay	Transform(Valores[i,6],"@E 999,999,999.99")
	
	li++
	
	VendCort[i,1] += Valores[i,1]
	VendCort[i,2] += Valores[i,2]
	VendCort[i,3] += Valores[i,3]
	VendCort[i,4] += Valores[i,4]
	VendCort[i,5] += Valores[i,5]
	VendCort[i,6] += Valores[i,6]
Next

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXR660   ºAutor  ³ Fabio Fongaro      º Data ³  12/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Procura a tabela de preco correspondente                   º±±
±±º          ³                                                            º±±             ³                         
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ TabPreco(cExp1,cExp2)									  º±±
±±º          ³ cExp1 - Codigo do Cliente						      	  º±±
±±º          ³ cExp2 - Loja do Cliente                                    º±±                         
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TabPreco(_cCodCli,_cLoja)
Local _cAux 	:= ""
Local _cTabela	:= ""

// Verifica qual a tabela de preço correta
IF GetMv("MV_CONFCLI") == "S"
	_cAux := Posicione("SA1",1,xFilial("SA1")+_cCodCli+_cLoja,"A1_TABELA")
	If !Empty(_cAux) // Campo de Tabela de Preco Preenchida
		_cTabela := _cAux
	Else
	 	_cTabela := SuperGetMv("MV_TABPAD")
	EndIF
Else
	_cTabela := SuperGetMv("MV_TABPAD")
EndIF                          
	    
// Verifica se tudo vazio, estabelece como tabela padrao a 1a
_cTabela := IIF(EMPTY(_cTabela),"1",_cTabela)

Return _cTabela