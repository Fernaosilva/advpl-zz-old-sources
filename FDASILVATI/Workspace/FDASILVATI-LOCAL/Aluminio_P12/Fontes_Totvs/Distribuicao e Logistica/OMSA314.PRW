#INCLUDE "OMSA314.ch"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFata33  Ё Autor Ё Marcos Cesar          Ё Data Ё 08/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Processamento do Acerto de Cargas.                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFata33()                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё Motivo da Alteracao                      Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Marcos Cesar Ё20/08/99Ё      Ё Gerar Nota de Devolucao por Carga        Ё╠╠
╠╠Ё Marcos Cesar Ё05/01/00Ё      Ё Gerar Nota de Devolucao por Carga + SerieЁ╠╠
╠╠Ё Marcos Cesar Ё31/01/00Ё      Ё Verificar se a Nota gera Duplicata na    Ё╠╠
╠╠Ё              Ё        Ё      Ё atualizacao da variavel nAbateSE1        Ё╠╠
╠╠Ё Alex Egydio  Ё03/05/00Ё      Ё Verifica se existe campos de valor de    Ё╠╠
╠╠Ё              Ё        Ё      Ё acrescimo do item                        Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function OMSA314()

Local dDataFec  := If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES"))
Local lProcessa := .T.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a Area de Trabalho.                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cAliasOld := Alias()
Local nOrderOld := IndexOrd()
Local nRecnoOld := Recno()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Codigo da Distribuidora p/ a qual serao geradas as Notas Fis-Ё
//Ё cais de Devolucao de Saida.                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private cCodDist   := GetMv("MV_DISTCLI")
Private cAgluNFDEV := "S"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica e Cria Parametro de Aglutinacao de NF caso nao exista. Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX6")
dbSetOrder(1)
If !dbSeek(FWGETCODFILIAL+"MV_AGLNFDV") .And. !dbSeek("  MV_AGLNFDV")
	RecLock("SX6",.T.)
	SX6->X6_VAR     := "MV_AGLNFDV"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := STR0001 //"Aglutina Nota Fiscal de Devolucao no Cod. Cliente"
	SX6->X6_DESC1   := STR0002 //"Referente a Distribuidora"
	SX6->X6_CONTEUD := "S"
	MsUnLock()
EndIf

cAgluNFDEV := GetMv("MV_AGLNFDV")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Nao e permitido utilizar Lancamento On-Line com TTS ativado. Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If __TTSInUse .And. mv_par01 == 1
	Help(" ",1,"DS314TTSL")
	lProcessa := .F.
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verificar Data do ultimo fechamento em SX6.                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If DtoS(dDataFec) >= DtoS(dDataBase)
	Help(" ",1,"DS314FECH")
	lProcessa := .F.
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica Parametro MV_DATAFIS pela Data de digitacao. Esse   Ё
//Ё Parametro indica a Data Limite p/ realizacao de Operacoes    Ё
//Ё Fiscais.                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !FisChkDt(dDataBase)
	Help(" ",1,"DS314VERT") // "Ultrapassada a Data Limite p/ Realizacao de Operacoes Fiscais."
	lProcessa := .F.
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe campos de frete para tratamento desse val.Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lD2Frete := .F.
lD1Frete := .F.

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("D2_FRETE")

If !Eof()
	lD2Frete := .T.
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("D1_FRETE")

If !Eof()
	lD1Frete := .T.
EndIf

If lD1Frete .And. lD2Frete
	lFrete := .t.
Else
	lFrete := .f.
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe campos de valor de acrescimo do item      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддд Alex Egydio ы
If	SD1->(FieldPos("D1_VALACRS"))>0 .And. SD2->(FieldPos("D2_VALACRS"))>0
	lValAcrs:=.T.
Else
	lValAcrs:=.F.
EndIf

dbSelectArea("SX3")
dbSetOrder(1)
dbGotop()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chama o Processamento.                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lProcessa
	A33Proc()
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna a Area de Trabalho.                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea(cAliasOld)
dbSetOrder(nOrderOld)
dbGoto(nRecnoOld)

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A33Proc    Ё Autor Ё Marcos Cesar        Ё Data Ё 08/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Processamento.                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A33Proc()                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё A33Proc                                                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A33Proc()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array utilizado na Geracao da Nota Fiscal de Entrada (Devolu-Ё
//Ё cao) e Ajuste do Titulo a Receber do Cliente (Devolucao e    Ё
//Ё Quebra). Estrutura :                                         Ё
//Ё                                                              Ё
//Ё aArray[n][1] : Numero da Nota Fiscal                         Ё
//Ё aArray[n][2] : Serie da Nota Fiscal                          Ё
//Ё aArray[n][3] : Item da Nota Fiscal                           Ё
//Ё aArray[n][4] : Codigo do Cliente                             Ё
//Ё aArray[n][5] : Loja do Cliente                               Ё
//Ё aArray[n][6] : Codigo do Produto                             Ё
//Ё aArray[n][7] : Quantidade em Devolucao (Unitaria)            Ё
//Ё aArray[n][8] : Quantidade em Quebras                         Ё
//Ё aArray[n][9] : Quantidade Outros                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aNFSaida := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo DAN (Acerto de Cargas).                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAN")
dbSetOrder(2)
dbSeek(xFilial() + DAK->DAK_COD)

While !Eof() .And. DAN->DAN_FILIAL == xFilial() .And. DAN->DAN_CARGA == DAK->DAK_COD
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se houve Devolucao ou Quebra de Mercadorias.        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(DAN->DAN_QTDEV) .Or. !Empty(DAN->DAN_QTQUE)
		Aadd(aNFSaida, { DAN->DAN_DOC,;     // Numero da Nota Fiscal
		DAN->DAN_SERIE,;   // Serie da Nota Fiscal
		DAN->DAN_ITEM,;    // Item da Nota Fiscal
		DAN->DAN_CLIENT,;  // Codigo do Cliente
		DAN->DAN_LOJA,;    // Loja do Cliente
		DAN->DAN_COD,;     // Codigo do Produto
		DAN->DAN_QTDEV,;   // Quantidade em Devolucao
		DAN->DAN_QTQUE,;   // Quantidade em Quebras
		DAN->DAN_QTOUT })  // Quantidade Outros
	EndIf

	dbSelectArea("DAN")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera Nota Fiscal de Entrada (Devolucao) e Ajusta o Titulo a  Ё
//Ё Receber do Cliente (Devolucao e Quebra).                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(aNFSaida)
	DFata331()
EndIf

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFata331 Ё Autor Ё Marcos Cesar          Ё Data Ё 09/06/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Rdmake p/ Geracao Automatica da Nota Fiscal de Entrada (Devo-Ё╠╠
╠╠Ё          Ё lucao), Ajuste do Titulo a Receber do Cliente (Devolucao e   Ё╠╠
╠╠Ё          Ё Quebra) e Geracao do Titulo NDF (Nota de Debito) contra o Mo-Ё╠╠
╠╠Ё          Ё torista.                                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFata331(ExpA1)                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpA1 : Array contendo os Itens e a Quantidade das Notas Fis-Ё╠╠
╠╠Ё          Ё         cais de Saida que devem ser devolvidas.              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function DFata331()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena as Notas Fiscais de Saida. Ordem : Serie + Numero +   Ё
//Ё Cliente + Loja + Item                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//Asort(aNFSaida,,, { |x,y| x[1]+x[2]+x[4]+x[5]+x[3] < y[1]+y[2]+y[4]+y[5]+y[3] })
Asort(aNFSaida,,, { |x,y| x[2]+x[1]+x[4]+x[5]+x[3] < y[2]+y[1]+y[4]+y[5]+y[3] })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis alimentadas pelas Perguntas.                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lGeraLanc := Iif(mv_par01 == 1, .T., .F.)
lAjustCom := Iif(mv_par02 == 1, .T., .F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera Array com Estrutura do SF3.                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aFixos := MatxAfixos()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis usadas na Rotina Padrao do Siga.                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cArquivo  := ""
cLoteCom  := ""
lLanctOk  :=.F.
nHdlPrv   := 1
nTotal    := 0
nLinha    := 2
nBaseItem := 0.00

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processamento do Acerto de Cargas.                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Processa( { || A331ProcAc() }, STR0003 ) //"Processando Acerto de Cargas"

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A331ProcAc Ё Autor Ё Marcos Cesar        Ё Data Ё 09/06/1999 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Geracao da Nota Fiscal de Entrada (Devolucao).               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A331ProcAc()                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё DFata331                                                     Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё Motivo da Alteracao                      Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Almir BandinaЁ27/11/99Ё      Ё Rateia Frete nos valores                 Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A331ProcAc()

Local cGeraDuplic
Local nCount

aSalvaBase := {}
aSalvaIPI  := {}
nVlrUnit   := 0
nTotQuebra := 0

Private cTipoNota

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com os Itens da Nota Fiscal de Entrada (Devolucao).    Ё
//Ё Estrutura :                                                  Ё
//Ё                                                              Ё
//Ё aArray[n][ 1] : Codigo do Produto                            Ё
//Ё aArray[n][ 2] : Unidade de Medida                            Ё
//Ё aArray[n][ 3] : Quantidade                                   Ё
//Ё aArray[n][ 4] : Valor Unitario                               Ё
//Ё aArray[n][ 5] : Valor Total do Item                          Ё
//Ё aArray[n][ 6] : Valor do I.P.I.                              Ё
//Ё aArray[n][ 7] : Valor do I.C.M.S.                            Ё
//Ё aArray[n][ 8] : Codigo do TES (Tipo de Saida da Nota)        Ё
//Ё aArray[n][ 9] : Codigo Fiscal da Operacao                    Ё
//Ё aArray[n][10] : Percentual de Desconto                       Ё
//Ё aArray[n][11] : Percentual de I.P.I.                         Ё
//Ё aArray[n][12] : Percentual de I.C.M.S.                       Ё
//Ё aArray[n][13] : Peso do Produto                              Ё
//Ё aArray[n][14] : Codigo da Conta Contabil                     Ё
//Ё aArray[n][15] : Codigo do Almoxarifado                       Ё
//Ё aArray[n][16] : Nota Fiscal de Origem                        Ё
//Ё aArray[n][17] : Serie da Nota Fiscal de Origem               Ё
//Ё aArray[n][18] : Item da Nota Fiscal de Origem                Ё
//Ё aArray[n][19] : Valor do I.C.M.S. Solidario                  Ё
//Ё aArray[n][20] : Base de Retencao I.C.M.S.                    Ё
//Ё aArray[n][21] : Valor Base de Calculo do I.C.M.S.            Ё
//Ё aArray[n][22] : Valor do Desconto                            Ё
//Ё aArray[n][23] : Valor Base de Calculo do I.P.I.              Ё
//Ё aArray[n][24] : Numero do Lote                               Ё
//Ё aArray[n][25] : Numero do Sub-Lote                           Ё
//Ё aArray[n][26] : Data de Validade do Lote Informado           Ё
//Ё aArray[n][27] : Segunda Unidade de Medida                    Ё
//Ё aArray[n][28] : Terceira Unidade de Medida                   Ё
//Ё aArray[n][29] : Quantidade da Embalagem (Caixa, Duzia, etc.) Ё
//Ё aArray[n][30] : Quantidade Unitaria (Garrafas, Latas, etc.)  Ё
//Ё aArray[n][31] : IPI de Pauta                                 Ё
//Ё aArray[n][32] : Valor Unitario da Embalagem                  Ё
//Ё aArray[n][33] : Quantidade na Segunda Unidade de Medida      Ё
//Ё aArray[n][34] : Classificacao Fiscal do Produto              Ё
//Ё aArray[n][35] : Cliente                                      Ё
//Ё aArray[n][36] : Loja                                         Ё
//Ё aArray[n][37] : Valor do item com frete                      Ё
//Ё aArray[n][38] : Valor de acrescimo do item                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aItensDev := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa Array p/ Tratamento do Custo de Entrada. Estrutu- Ё
//Ё ra :                                                         Ё
//Ё                                                              Ё
//Ё aArray[n][ 1] : Valor Total do Item, ja com Rateio do Frete  Ё
//Ё aArray[n][ 2] : Valor IPI do Item                            Ё
//Ё aArray[n][ 3] : Valor ICMS do Item                           Ё
//Ё aArray[n][ 4] : Informacao do TES de Credita ou Nao do IPI   Ё
//Ё aArray[n][ 5] : Informacao do TES de Credita ou Nao do ICMS  Ё
//Ё aArray[n][ 6] : Informacao da Nota Fiscal Origem             Ё
//Ё aArray[n][ 7] : Informacao da Serie da Nota Fiscal Origem    Ё
//Ё aArray[n][ 8] : Codigo do Produto                            Ё
//Ё aArray[n][ 9] : Local                                        Ё
//Ё aArray[n][10] : Quantidade                                   Ё
//Ё aArray[n][11] : Valor IPI Atacadista                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCusto := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa Array utilizado p/ Gerar os Livros Fiscais. Estru-Ё
//Ё tura :                                                       Ё
//Ё                                                              Ё
//Ё aArray[n][ 1] : Codigo Fiscal de Operacao (F3_CFO).          Ё
//Ё aArray[n][ 2] : Aliquota de ICMS (F3_ALIQICM).               Ё
//Ё aArray[n][ 3] : Valor Contabil (F3_VALCONT).                 Ё
//Ё aArray[n][ 4] : Base de ICMS (F3_BASEICM).                   Ё
//Ё aArray[n][ 5] : ICMS Tributado (F3_VALICM).                  Ё
//Ё aArray[n][ 6] : ICMS Isento (F3_ISENICM).                    Ё
//Ё aArray[n][ 7] : ICMS Outros (F3_OUTRICM).                    Ё
//Ё aArray[n][ 8] : Base de IPI (F3_BASEIPI).                    Ё
//Ё aArray[n][ 9] : IPI Tributado (F3_VALIPI).                   Ё
//Ё aArray[n][10] : IPI Isento (F3_ISENIPI).                     Ё
//Ё aArray[n][11] : IPI Outros (F3_OUTRIPI).                     Ё
//Ё aArray[n][12] : Observacoes (F3_OBSERV).                     Ё
//Ё aArray[n][13] : Obs. Valor  (F3_VALOBSE).                    Ё
//Ё aArray[n][14] : ICMS Retido (F3_ICMSRET).                    Ё
//Ё aArray[n][15] : Numero do Lancamento (F3_LANCAM).            Ё
//Ё aArray[n][16] : Tipo de Lancamento (F3_TIPO).                Ё
//Ё aArray[n][17] : ICMS Complementar (F3_ICMSCOMP).             Ё
//Ё aArray[n][18] : Codigo Servico ISS (F3_CODISS).              Ё
//Ё aArray[n][19] : Valor IPI Observacao (F3_IPIOBS).            Ё
//Ё aArray[n][20] : Numero do Livro (F3_NFLIVRO).                Ё
//Ё aArray[n][21] : ICMS Frete Autonomo (F3_ICMAUTO).            Ё
//Ё aArray[n][22] : Base do ICMS Retido (F3_BASERET).            Ё
//Ё aArray[n][23] : Flag de Formulario Proprio (F3_FORMUL).      Ё
//Ё aArray[n][24] : Formula (F3_FORMULA).                        Ё
//Ё aArray[n][25] : Despesas Acessorias (F3_DESPESA).            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aLivro := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa Array com Total dos Impostos da Nota. Estrutura : Ё
//Ё                                                              Ё
//Ё aArray[1] : Total da Base de ICMS                            Ё
//Ё aArray[2] : Total da Base de IPI                             Ё
//Ё aArray[3] : Total da Base de ICMS Solidario                  Ё
//Ё aArray[4] : Total do Valor de ICMS                           Ё
//Ё aArray[5] : Total do Valor de IPI                            Ё
//Ё aArray[6] : Total do Valor de ICMS Solidario                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aTotImpostos := { 0, 0, 0, 0, 0, 0 }

If lGeraLanc
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica a existencia de Lancamentos Padronizados p/ Devolu- Ё
	//Ё cao de Vendas.                                               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lLancPad40 := VerPadrao("640")  // Devolucao de Vendas
Else
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Nao Gerar os Lancamentos Contabeis On-Line.         Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lLancPad40 := .F.
EndIf

If lLancPad40 .And. !__TTSInUse
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Numero do Lote p/ Lancamentos do Compras.          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SX5")
	dbSeek(xFilial() + "09" + "COM")

	cLoteCom := Iif(Found(), AllTrim(X5_DESCRI), "COM ")
	nHdlPrv  := HeadProva(cLoteCom,"OMSA314",cUserName,@cArquivo)

	If nHdlPrv <= 0
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Nao foi possivel criar o Arquivo contra-prova p/ esta nota,  Ё
		//Ё p/ tal devera ser utilizada a rotina de Lancamento Off-Line. Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Help(" ",1,"DS314A100")
	EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Le o Array com as Notas que devem ser devolvidas.            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ProcRegua(Len(aNFSaida))

For nCount := 1 To Len(aNFSaida)
	IncProc()

	cSerieSF2 := aNFSaida[nCount][2]

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Obtem a Serie da Nota de Devolucao. Essa serie pode ser obti-Ё
	//Ё da atraves da Tabela de Series de Nota Originais x Series de Ё
	//Ё Nota Devolucao ou, caso nao exista a Tabela, atraves da Per- Ё
	//Ё gunta no Acerto de Carga.                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SX5")
	dbSeek(xFilial() + "DP" + cSerieSF2)

	If Found()
		cSerieDev := Right(AllTrim(SX5->X5_DESCRI), 3)
	Else
		cSerieDev := mv_par03
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Quebra por Serie.                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While cSerieSF2 == aNFSaida[nCount][2]
		cNotaSF2  := aNFSaida[nCount][1]
		cItemSD2  := aNFSaida[nCount][3]
		cCodCli    := aNFSaida[nCount][4]
		cLoja      := aNFSaida[nCount][5]
		nAbateSE1  := 0
		nTotFrete  := 0

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Le o Arquivo SF2 (Header da Nota Fiscal de Saida).           Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SF2")
		dbSetOrder(1)
		dbSeek(xFilial() + cNotaSF2 + cSerieSF2 + cCodCli + cLoja)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pesquisa o Arquivo SA1 (Cadastro de Clientes).               Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial() + cCodCli + cLoja)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Quebra por Serie + Nota Fiscal + Cliente + Loja.             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While cSerieSF2 == aNFSaida[nCount][2] .And.;
				cNotaSF2 == aNFSaida[nCount][1] .And.;
				cCodCli   == aNFSaida[nCount][4] .And.;
				cLoja     == aNFSaida[nCount][5]

			nPercDesc := 0
			nVlrDesc  := 0

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Item da Nota Fiscal de Saida, Quantidade Devolvida, Quantida-Ё
			//Ё de Quebrada e Quantidade Outros.                             Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cItemSD2   := aNfSaida[nCount][6] + aNFSaida[nCount][3]
			nQtdDevDAN := aNFSaida[nCount][7]
			nQtdQueDAN := aNFSaida[nCount][8]
			nQtdOutDAN := aNFSaida[nCount][9]

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SD2 (Itens da Nota Fiscal de Saida).      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SD2")
			DbSetOrder(3)						//D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA + D2_ITEM
			dbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA + cItemSD2)

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SF4 (Cadastro de TES).                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SF4")
			dbSetOrder(1)
			dbSeek(xFilial() + SD2->D2_TES)

			cGeraDuplic := Iif(SF4->(Found()) .And. SF4->F4_DUPLIC == "S", "S", "N")

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo DAL (TES Venda x TES Devolucao) p/ obter oЁ
			//Ё TES de Devolucao que corresponde ao TES de Venda.            Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			//dbSelectArea("DAL")
			//dbSetOrder(1)
			//dbSeek(xFilial() + SD2->D2_TES)

			cTesDev := SF4->F4_TESDV
			//Iif(Found(), DAL->DAL_TESDEV, "011")

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SB1 (Cadastro de Produtos).               Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial() + SD2->D2_COD + SD2->D2_LOCAL)

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quantidade em Devolucao.                                     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty(nQtdDevDAN)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula as Quantidades da Embalagem e Unitaria.              Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nQtdDevDAN >= SB1->B1_QTDUPAD
					nQtdEmbalagem := Int(nQtdDevDAN / SB1->B1_QTDUPAD)
					nQtdUnitaria  := nQtdDevDAN % SB1->B1_QTDUPAD
				Else
					nQtdEmbalagem := 0
					nQtdUnitaria  := nQtdDevDAN
				EndIf

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Alteracao p/ Adaptacao de novo formato de Qtd. Embalagem.    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cQtdEmb := FUniToEmb(nQtdDevDAN)

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula a Quantidade na Segunda Unidade de Medida.           Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If SB1->B1_TIPCONV == "M"
					nQtdSegUM := nQtdDevDAN * SB1->B1_CONV
				Else
					nQtdSegUM := nQtdDevDAN / SB1->B1_CONV
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula o Valor Unitario da Embalagem.                       Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nQtdDevDAN >= SB1->B1_QTDUPAD
					nVlrUnitEmb := (nQtdEmbalagem * SB1->B1_QTDUPAD) * SD2->D2_PRCVEN
					nVlrUnitEmb := nVlrUnitEmb / nQtdEmbalagem
				Else
					nVlrUnitEmb := nQtdDevDAN * SD2->D2_PRCVEN
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se a Nota e de Devolucao de Venda p/ a Zona Franca  Ё
				//Ё e Atribui o Valor Unitario da Devolucao.                     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !Empty(SA1->A1_SUFRAMA) .And. SA1->A1_CALCSUF <> "N" .And. SB1->B1_IMPZFRC <> "S"
					nVlrUnit := (SD2->D2_TOTAL + SD2->D2_DESCZFR) / SD2->D2_QUANT
				Else
					nVlrUnit := SD2->D2_PRCVEN
				EndIf

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula o Valor Total do Item Devolvido.                     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				//         nVlrTotal := nQtdDevDAN * SD2->D2_PRCVEN
				nVlrTotal := If(nQtdDevDAN <> SD2->D2_QUANT,nQtdDevDAN / SD2->D2_QUANT,1) * SD2->D2_TOTAL

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Recalcula os Impostos (ICMS e IPI).                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aImpostos := DFata332(nQtdDevDAN, nVlrTotal)

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Atualiza o Array contendo os Itens de Devolucao.             Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				Aadd(aItensDev, Array(38))

				nElem := Len(aItensDev)

				aItensDev[nElem][ 1] := SD2->D2_COD
				aItensDev[nElem][ 2] := SD2->D2_UM
				aItensDev[nElem][ 3] := nQtdDevDAN
				aItensDev[nElem][ 4] := nVlrUnit
				aItensDev[nElem][ 5] := nVlrTotal
				aItensDev[nElem][ 6] := aImpostos[1]  // Valor do IPI
				aItensDev[nElem][ 7] := aImpostos[2]  // Valor do ICMS
				aItensDev[nElem][ 8] := cTesDev
				aItensDev[nElem][ 9] := SF4->F4_CF
				aItensDev[nElem][10] := nPercDesc
				aItensDev[nElem][11] := SD2->D2_IPI
				aItensDev[nElem][12] := SD2->D2_PICM
				aItensDev[nElem][13] := SD2->D2_PESO
				aItensDev[nElem][14] := SD2->D2_CONTA
				aItensDev[nElem][15] := SD2->D2_LOCAL
				aItensDev[nElem][16] := SD2->D2_DOC
				aItensDev[nElem][17] := SD2->D2_SERIE
				aItensDev[nElem][18] := SD2->D2_ITEM
				aItensDev[nElem][19] := aImpostos[3]  // Valor do ICMS Retido
				aItensDev[nElem][20] := aImpostos[4]  // Base de Calculo do ICMS Retido
				aItensDev[nElem][21] := aImpostos[5]  // Base de Calculo do ICMS
				aItensDev[nElem][22] := nVlrDesc
				aItensDev[nElem][23] := aImpostos[6]  // Base de Calculo do IPI
				aItensDev[nElem][24] := SD2->D2_LOTECTL
				aItensDev[nElem][25] := SD2->D2_NUMLOTE
				aItensDev[nElem][26] := SD2->D2_DTVALID
				aItensDev[nElem][27] := SD2->D2_SEGUM
				aItensDev[nElem][28] := SD2->D2_TERUM
				aItensDev[nElem][29] := cQtdEmb
				aItensDev[nElem][30] := nQtdUnitaria
				aItensDev[nElem][31] := SD2->D2_PAUTA
				aItensDev[nElem][32] := nVlrUnitEmb
				aItensDev[nElem][33] := nQtdSegUM
				aItensDev[nElem][34] := SB1->B1_CLASFIS
				aItensDev[nElem][35] := SD2->D2_CLIENTE
				aItensDev[nElem][36] := SD2->D2_LOJA

				If lFrete
					aItensDev[nElem][37] := Round((nVlrTotal * SD2->D2_FRETE) / SD2->D2_TOTAL,2)
					nTotFrete := nTotFrete + aItensDev[nElem][37]
				Else
					aItensDev[nElem][37] := 0
					nTotFrete := 0					
				EndIf

				If	lValAcrs
					aItensDev[nElem][38] := SD2->D2_VALACRS
				Else
					aItensDev[nElem][38] := 0
				EndIf
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Atualiza a Variavel com o Valor do Abatimento do Titulo a Re-Ё
				//Ё ceber do Cliente e Total do frete a abater na duplicata.     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If SF4->(Found()) .And. cGeraDuplic == "S"
					nAbateSE1 := nAbateSE1 + Round(aItensDev[nElem][5] + aItensDev[nElem][6] + aItensDev[nElem][19], 2)
				EndIf
			EndIf

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quantidade em Quebra.                                        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty(nQtdQueDAN)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula o Valor Total da Quebra.                             Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				//         nVlrQuebra := nQtdQueDAN * SD2->D2_PRCVEN
				nVlrQuebra := If(nQtdQueDAN <> SD2->D2_QUANT,nQtdQueDAN / SD2->D2_QUANT,1) * SD2->D2_TOTAL

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Recalcula os Impostos (ICMS e IPI).                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aImpostos := DFata332(nQtdQueDAN, nVlrQuebra)

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Atualiza a Variavel com o Valor do Abatimento do Titulo a Re-Ё
				//Ё ceber do Cliente.                                            Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If SF4->(Found()) .And. cGeraDuplic == "S"
					nAbateSE1 := nAbateSE1 + nVlrQuebra + aImpostos[1] + aImpostos[3]
				EndIf

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Acumula o Valor Total da Quebra. Essa informacao sera usada  Ё
				//Ё p/ gerar um Titulo NDF (Nota de Debito contra o Fornecedor). Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nTotQuebra := nTotQuebra + nVlrQuebra + aImpostos[1] + aImpostos[3]
			EndIf

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Quantidade Outros.                                           Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty(nQtdOutDAN)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula o Valor Total.                                       Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				//         nVlrQuebra := nQtdOutDAN * SD2->D2_PRCVEN
				nVlrQuebra := If(nQtdOutDAN <> SD2->D2_QUANT,nQtdOutDAN / SD2->D2_QUANT,1) * SD2->D2_TOTAL

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Recalcula os Impostos (ICMS e IPI).                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aImpostos := DFata332(nQtdOutDAN, nVlrQuebra)

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Atualiza a Variavel com o Valor do Abatimento do Titulo a Re-Ё
				//Ё ceber do Cliente.                                            Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If SF4->(Found()) .And. cGeraDuplic == "S"
					nAbateSE1 := nAbateSE1 + nVlrQuebra + aImpostos[1] + aImpostos[3]
				EndIf
			EndIf

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Avanca 1 Elemento no Array.                                         Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nCount := nCount + 1

			If nCount > Len(aNFSaida)
				Exit
			EndIf
		EndDo  // Quebra por Serie + Nota Fiscal + Cliente + Loja

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se existe Abatimento no Saldo a Receber do Cli- Ё
		//Ё ente.                                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nAbateSE1 + nTotFrete > 0.00
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Monta o Array a ser passado como Parametro p/ a Funcao   Ё
			//Ё DFata333.                                                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aDadosNF := { SF2->F2_CLIENTE,;  // Codigo do Cliente
								SF2->F2_LOJA,;     // Loja do Cliente
								SF2->F2_PREFIXO,;    // Serie da Nota Fiscal
								SF2->F2_DOC,;      // Nota Fiscal
								nAbateSE1,;        // Valor do Abatimento
								cSerieDev,;       // Serie da Nota Fiscal de Devolucao
								nTotFrete }        // Valor do Frete a ser rateado

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Efetua o Abatimento no Saldo a Receber do Cliente.       Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			DFata333(aDadosNF)
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Nao Agrupa em uma mesma Nota Fiscal as Devolucao de Venda. Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cAgluNFDEV == "N"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Geracao da Nota Fiscal de Devolucao de Venda.                        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cCliente := SF2->F2_CLIENTE
			cLoja    := SF2->F2_LOJA
			A331GeraNFD()
		EndIf

		If nCount > Len(aNFSaida)
			Exit
		EndIf
	EndDo  // Quebra por Serie

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Retrocede 1 Elemento no Array p/ nao interferir no For Next.        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nCount := nCount - 1

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Geracao da Nota Fiscal de Devolucao de Venda - Agrupando na mesma NF. Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cAgluNFDEV == "S"
		cCliente := Right(cCodDist,6)
		cLoja    := "01"

		A331GeraNFD()
	EndIf
Next nCount

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A331Grava    Ё Autor Ё Marcos Cesar      Ё Data Ё 11/06/1999 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Grava a Nota Fiscal de Entrada (Devolucao).                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A331Grava()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё DFata331                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A331Grava()

Local aGeraSE3  := {}
Local nValMerc  := 0
Local nValBrut  := 0
Local nX        := 0
Local nA		:= 0
Local nB		:= 0
Local nC        := 0
Local nD        := 0
Local nElem     := 0
Local nPercDev  := 0
Local nBaseDev  := 0
Local nValorDev := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com os valores, por Nota Fiscal de origem, que devem   Ё
//Ё ser estornados da comissao. Estrutura :                      Ё
//Ё                                                              Ё
//Ё aArray[n][1] : Numero da Nota Fiscal de Origem               Ё
//Ё aArray[n][2] : Prefixo da Nota Fiscal de Origem              Ё
//Ё aArray[n][3] : Codigo do Cliente                             Ё
//Ё aArray[n][4] : Loja do Cliente                               Ё
//Ё aArray[n][5] : Total Faturado                                Ё
//Ё aArray[n][6] : Total da Devolucao                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aVlrComissao := {}

aRecsDev     := {}
cArq         := ""
cItemNF      := "00"
cLocOrig     := ""
cLoteOrig    := ""
cSubLoteOrig := ""
cNumSeqOrig  := ""
nB          := 0
nQtJEC7      := 0
nOrdSB8      := 0
nRecSB8      := 0
nOrdSD5      := 0
nRecSD5      := 0
nVlrLivro    := 0
nInicio      := 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo SA1 (Cadastro de Clientes).              Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA1")
dbSetOrder(1)
//dbSeek(xFilial() + Right(cCodDist,6) + "01")
dbSeek(xFilial() + cCliente + cLoja)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza dados padroes da cabeca da Nota Fiscal de Entrada.  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SF1")
dbSetOrder(1)
RecLock("SF1", .T.)

SF1->F1_FILIAL  := xFilial()
SF1->F1_TIPO    := cTipoNota
SF1->F1_DOC     := cNFiscal
SF1->F1_SERIE   := cSerieDev
SF1->F1_EMISSAO := dDataBase
SF1->F1_FORNECE := cCliente //Right(cCodDist,6)
SF1->F1_LOJA    := cLoja    //"01"
SF1->F1_DTDIGIT := dDataBase
SF1->F1_BASEICM := aTotImpostos[1]
SF1->F1_BASEIPI := aTotImpostos[2]
SF1->F1_BRICMS  := aTotImpostos[3]
SF1->F1_VALICM  := aTotImpostos[4]
SF1->F1_VALIPI  := aTotImpostos[5]
SF1->F1_ICMSRET := aTotImpostos[6]
SF1->F1_ESPECIE := cEspecie
SF1->F1_EST     := SA1->A1_EST
SF1->F1_FORMUL  := "S"
aTotImpostos    := { 0, 0, 0, 0, 0, 0 }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava a Carga geradora do Titulo.                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SF1->F1_CARGAGE := DAK->DAK_COD
MsUnLock()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Calcula o Custo de Entrada p/ as Moedas 1,2,3,4 e 5.         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCustoEnt := RetCusEnt("",aCusto,cTipoNota)

For nB := 1 To Len(aItensDev)
	cProduto := aItensDev[nB][ 1]
	cItemOri := aItensDev[nB][18]
	nQtJeC7   := 0
	nLinha    := 0

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo SF2 (Header da Nota Fiscal de Saida).     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SF2")
	dbSetOrder(1)
	dbSeek(xFilial() + aItensDev[nB][16] + aItensDev[nB][17] + aItensDev[nB][35] + aItensDev[nB][36])

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo SB1 (Cadastro de Produtos).            Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial() + aItensDev[nB][1])

	cLocal := aItensDev[nB][15]  // SB1->B1_LOCDEV

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Soma 1 no Item.                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cItemNF := SomaIt(cItemNF)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava o Arquivo SD1 (Itens da Nota Fiscal de Entrada).       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SD1")
	RecLock("SD1", .T.)

	SD1->D1_FILIAL  := xFilial()
	SD1->D1_TIPO    := cTipoNota
	SD1->D1_DOC     := cNFiscal
	SD1->D1_SERIE   := cSerieDev
	SD1->D1_ITEM    := cItemNF
	SD1->D1_FORNECE := cCliente //Right(cCodDist,6)
	SD1->D1_LOJA    := cLoja    //"01"
	SD1->D1_COD     := cProduto
	SD1->D1_LOCAL   := cLocal
	SD1->D1_UM      := aItensDev[nB][ 2]
	SD1->D1_SEGUM   := aItensDev[nB][27]
	SD1->D1_EMISSAO := dDataBase
	SD1->D1_DTDIGIT := dDataBase
	SD1->D1_TES     := aItensDev[nB][ 8]
	SD1->D1_CF      := aItensDev[nB][ 9]
	SD1->D1_GRUPO   := SB1->B1_GRUPO
	SD1->D1_TP      := SB1->B1_TIPO
	SD1->D1_NUMSEQ  := ProxNum()
	SD1->D1_QUANT   := aItensDev[nB][ 3]
	SD1->D1_QTSEGUM := aItensDev[nB][33]
	SD1->D1_VUNIT   := aItensDev[nB][ 4]
	SD1->D1_TOTAL   := aItensDev[nB][ 5]
	SD1->D1_PICM    := aItensDev[nB][12]
	SD1->D1_IPI     := aItensDev[nB][11]
	SD1->D1_BASEICM := aItensDev[nB][21]
	SD1->D1_BASEIPI := aItensDev[nB][23]
	SD1->D1_BRICMS  := aItensDev[nB][20]
	SD1->D1_VALICM  := aItensDev[nB][ 7]
	SD1->D1_VALIPI  := aItensDev[nB][ 6]
	SD1->D1_ICMSRET := aItensDev[nB][19]
	SD1->D1_PESO    := aItensDev[nB][13]
	SD1->D1_CONTA   := aItensDev[nB][14]
	SD1->D1_NFORI   := aItensDev[nB][16]
	SD1->D1_SERIORI := aItensDev[nB][17]
	SD1->D1_ITEMORI := aItensDev[nB][18]
	SD1->D1_CLASFIS := aItensDev[nB][34]
	SD1->D1_CUSTO   := aCustoEnt[nB][ 1]
	SD1->D1_CUSTO2  := aCustoEnt[nB][ 2]
	SD1->D1_CUSTO3  := aCustoEnt[nB][ 3]
	SD1->D1_CUSTO4  := aCustoEnt[nB][ 4]
	SD1->D1_CUSTO5  := aCustoEnt[nB][ 5]

	If lFrete
		SD1->D1_FRETE   := aItensDev[nB][37]  // este valor nao faz parte dos calculos
		// apenas informativo (Distribuidores Terceiros)
	EndIf

	If	lValAcrs
		SD1->D1_VALACRS := aItensDev[_nB][38]
	EndIf

	nValMerc := nValMerc + SD1->D1_TOTAL
	nValBrut := nValBrut + SD1->D1_TOTAL + SD1->D1_VALIPI + SD1->D1_ICMSRET

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gera Lancamentos Contabeis dos Itens.                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lLancPad40
		nTotal  := nTotal + DetProva(nHdlPrv,"640","OMSA314",cLoteCom,@nLinha)
		nInicio := nLinha
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo SF4 (Tipos de Entrada e Saida).           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial() + aItensDev[nB][8])

	If F4_ESTOQUE <> "N"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se o Produto usa Rastreabilidade e Atualiza Lotes.  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Rastro(cProduto)
			dbSelectArea("SD2")
			dbSetOrder(3)
			dbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE + cCodCli + cLoja + cProduto)

			While SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_COD ==;
				xFilial() + SF2->F2_DOC + SF2->F2_SERIE + cCodCli + cLoja + cProduto .And. !Eof()
				If SD2->D2_ITEM <> cItemOri
					dbSkip()
					Loop
				EndIf

				cLocOrig     := SD2->D2_LOCAL
				cLoteOrig    := SD2->D2_LOTECTL
				cSubLoteOrig := SD2->D2_NUMLOTE
				cNumSeqOrig  := SD2->D2_NUMSEQ

				Exit
			End

			dbSelectArea("SD1")

			If (cTipoNota == "D" .And. !Empty(cLocOrig)  .And. SD1->D1_LOCAL <> cLocOrig) .Or.;
				(cTipoNota == "D" .And. !Empty(cLoteOrig) .And. SD1->D1_LOTECTL + SD1->D1_NUMLOTE <> cLoteOrig + cSubLoteOrig)

				CriaLote("SD1",SD1->D1_COD,SD1->D1_LOCAL,SD1->D1_LOTECTL,SD1->D1_NUMLOTE,SD1->D1_LOTEFOR,SD1->D1_FORNECE,;
				         SD1->D1_LOJA ,Nil,SD1->D1_ORIGLAN,Nil,SD1->D1_NUMSEQ,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_OP,;
				         SD1->D1_QUANT,SD1->D1_QTSEGUM,Nil,)

			ElseIf cTipoNota == "D" .And. Empty(cLocOrig)  .And. !Empty(D1_LOCAL) .And.;
				!Empty(SF2->F2_DOC) .And. Empty(cItemOri)
	
				B2AtuComD1()      

			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Salva Area de Trabalho Atual.                                Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				xAlias    := Alias()
				nOldOrder := IndexOrd()
				nOldRecno := Recno()

				If Rastro(SD1->D1_COD, "S")
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pesquisa o Arquivo SB8 (Saldos por Lote).                    Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("SB8")
					dbSetOrder(2)

					nOrdSB8 := IndexOrd()
					nRecSB8 := Recno()

					If dbSeek(xFilial() + SD1->D1_NUMLOTE + SD1->D1_LOTECTL + SD1->D1_COD + SD1->D1_LOCAL)
						RecLock("SB8", .F.)
						SB8->B8_SALDO := SB8->B8_SALDO + SD1->D1_QUANT
						MsUnlock()

						GravaSD5("SD1",SD1->D1_NUMLOTE,SD1->D1_QUANT,.T.,,SD1->D1_LOTECTL,SD1->D1_DTVALID)
					EndIf
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Posiciona o Arquivo SB8 (Saldos por Lote).                   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("SB8")
					dbSetOrder(2)

					nOrdSB8 := IndexOrd()
					nRecSB8 := Recno()

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pesquisa o Arquivo SD5 (Requisicoes por Lote).               Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("SD5")
					dbSetOrder(3)

					nOrdSD5:=IndexOrd()
					nRecSD5:=Recno()

					dbSeek(xFilial() + cNumSeqOrig + SD1->D1_COD + SD1->D1_LOCAL + SD1->D1_LOTECTL)

					While SD5->D5_FILIAL + SD5->D5_NUMSEQ + SD5->D5_PRODUTO + SD5->D5_LOCAL + SD5->D5_LOTECTL ==;
						xFilial() + cNumSeqOrig + SD1->D1_COD + SD1->D1_LOCAL + SD1->D1_LOTECTL .And. !Eof()
						If SD5->D5_ORIGLAN > "500"
							Aadd(aRecsDev, { SD5->D5_NUMLOTE, SD5->D5_QUANT })
						EndIf

						dbSkip()
					End

					For nB := 1 To Len(aRecsDev)
						dbSelectArea("SB8")

						If dbSeek(xFilial() + aRecsDev[nB][1] + SD1->D1_LOTECTL + SD1->D1_COD + SD1->D1_LOCAL)
							RecLock("SB8",.F.)
							SB8->B8_SALDO := SB8->B8_SALDO + aRecsDEV[nB][2]
							MsUnlock()

							GravaSD5("SD1",aRecsDev[nB][1],aRecsDev[nB][2],.T.,,SD1->D1_LOTECTL,SD1->D1_DTVALID)
						EndIf
					Next nB

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Restaura o Ambiente do Arquivo SD5 (Requisicoes por Lote).   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("SD5")
					dbSetOrder(nOrdSD5)
					dbGoTo(nRecSD5)
				EndIf

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Restaura o Ambiente do Arquivo SH8 (Saldos por Lote).        Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea("SB8")
				dbSetOrder(nOrdSB8)
				dbGoTo(nRecSB8)

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Restaura o Ambiente da Area de Trabalho Anterior.            Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea(xAlias)
				dbSetOrder(nOldOrder)
				dbGoTo(nOldRecno)
			EndIf
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Gera Requisicao RE5 Vinculada a Nota Entrada (Apr. Op). Caso Ё
		//Ё a Nota Fiscal va p/ CQ, nao Gera este Movimento.             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If !Empty(SD1->D1_OP) .And. SF4->F4_ESTOQUE == "S"
			A100GerRE5()
		EndIf

		dbSelectArea("SB2")
		dbSetOrder(1)

		If !Empty(SD1->D1_PEDIDO)
			dbSelectArea("SC7")
			dbSetOrder(1)

			If dbSeek(xFilial() + SD1->D1_PEDIDO + SD1->D1_ITEMPC)
				dbSelectArea("SB2")

				If dbSeek(xFilial() + cProduto + SC7->C7_LOCAL)
					RecLock("SB2", .F.)
					nQtJeC7 := SC7->C7_QUANT - nQtJeC7
					SB2->B2_SALPEDI := SB2->B2_SALPEDI - Iif(SD1->D1_QUANT > nQtJeC7, nQtJEC7, SD1->D1_QUANT)
					MsUnLock()
				EndIf
			EndIf
		EndIf

		If dbSeek(xFilial() + cProduto + cLocal)
			RecLock("SB2", .F.)

			SB2->B2_NAOCLAS := SB2->B2_NAOCLAS - SD1->D1_QUANT

			MsUnlock()
		EndIf

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza o Saldo Atual em Estoque (B2_QATU).          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza o Saldo Controle de Poder Em/De Terceiros.   Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SB2")
	dbSeek(xFilial() + cProduto + cLocal)

	If SF4->F4_ESTOQUE <> "S"
		If SF4->F4_PODER3 $ 'DR'
			dbSelectArea("SB2")

			If dbSeek(xFilial() + SD1->D1_COD + SD1->D1_LOCAL)
				RecLock("SB2", .F.)
			Else
				CriaSB2(SD1->D1_COD, SD1->D1_LOCAL)
			EndIf

			If SF4->F4_PODER3 == "D"
				SB2->B2_QTER := SB2->B2_QTER - SD1->D1_QUANT
			Else
				SB2->B2_QTER := SB2->B2_QTER + SD1->D1_QUANT
			EndIf
		EndIf
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava Manutencao no Arquivo de Comissoes.                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	/*/
	If lAjustCom
		If !Empty(SD1->D1_NFORI)
			A100Comis(SD1->D1_NFORI, SD1->D1_SERIORI, "I")
		EndIf
	EndIf
	/*/

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava Informacoes sobre a Devolucao de Vendas no Arquivo SD2.Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !Empty(SD1->D1_NFORI)
		dbSelectArea("SD2")
		dbSetOrder(3)
		dbSeek(xFilial() + SD1->D1_NFORI + SD1->D1_SERIORI + aItensDev[nB][35] + aItensDev[nB][36] + cProduto)

		While xFilial() + SD1->D1_NFORI + SD1->D1_SERIORI + aItensDev[nB][35] + aItensDev[nB][36] + cProduto ==;
			SD2->D2_FILIAL + SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA + SD2->D2_COD .And. !Eof()

			If SD1->D1_ITEMORI != SD2->D2_ITEM
				dbSkip()
				Loop
			EndIf

			RecLock("SD2", .F.)

			SD2->D2_QTDEDEV := SD2->D2_QTDEDEV + SD1->D1_QUANT
			SD2->D2_VALDEV  := SD2->D2_VALDEV  + SD1->D1_TOTAL
			MsUnLock()

			Exit
		End
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza o array com os valores, por Nota Fiscal de Origem,  Ё
	//Ё que serao usados no estorno da comissao.                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lAjustCom
		nElem := Ascan(aVlrComissao, { |x| x[1] + x[2] + x[3] + x[4] == aItensDev[nB][16] + aItensDev[nB][17] + cCliente + cLoja })

		If Empty(nElem)
			Aadd(aVlrComissao, { aItensDev[nB][16], aItensDev[nB][17], cCliente, cLoja, SF2->F2_VALBRUT, SD1->D1_TOTAL })
		Else
			aVlrComissao[nElem][6] := aVlrComissao[nElem][6] + SD1->D1_TOTAL
		EndIf
	EndIf
	
	If (ExistBlock("D314SD1I"))
		ExecBlock("D314SD1I",.F.,.F.)
	Endif

	
Next nB

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava Manutencao no Arquivo de Comissoes.                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lAjustCom
	For nX := 1 To Len(aVlrComissao)
		aGeraSE3 := {}

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pesquisa o Cadastro de Comissoes (SE3).                      Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SE3")
		dbSetOrder(1)
		dbSeek(xFilial() + aVlrComissao[nX][2] + aVlrComissao[nX][1])

		While SE3->E3_FILIAL == xFilial()           .And.;
				SE3->E3_SERIE  == aVlrComissao[nX][2] .And.;
				SE3->E3_NUM    == aVlrComissao[nX][1]
			
			If SE3->E3_CODCLI <> aVlrComissao[nX][3] .Or. SE3->E3_LOJA  <> aVlrComissao[nX][4]
				dbSelectArea("SE3")
				dbSkip()
				Loop
			EndIf
				
			If !Empty(SE3->E3_DATA)
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Gera Array com os dados da Comissao.                         Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				Aadd(aGeraSE3, Array(FCount()))

				For nC := 1 To FCount()
					aGeraSE3[Len(aGeraSE3)][nC] := FieldGet(nC)
				Next nC
			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Calcula os valores da comissao, de acordo com a proporcao en-Ё
				//Ё tre o valor devolvido e o valor faturado.                    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nPercDev  := aVlrComissao[nX][6] / aVlrComissao[nX][5]
				nBaseDev  := SE3->E3_BASE * nPercDev
				nValorDev := SE3->E3_COMIS * nPercDev

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Atualiza os valores da comissao.                             Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				RecLock("SE3",.F.)

				SE3->E3_BASE  := SE3->E3_BASE - nBaseDev                       // Valor Base da Comissao
				SE3->E3_COMIS := SE3->E3_COMIS - nValorDev                     // Valor a Pagar (na Emissao)
				SE3->E3_PORC  := Round(SE3->E3_COMIS / SE3->E3_BASE, 4) * 100  // % da Comissao (na Emissao)

				MsUnLock()
			EndIf

			dbSelectArea("SE3")
			dbSkip()
		EndDo

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Cria novos registros de comissao.                            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nC := 1 To Len(aGeraSE3)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o Arquivo de Comissoes (SE3).                          Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SE3")
			RecLock("SE3", .T.)
			
			For nD := 1 To FCount()
				FieldPut(nD, aGeraSE3[nC][nD])
			Next nD

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Calcula os valores da comissao, de acordo com a proporcao en-Ё
			//Ё tre o valor devolvido e o valor faturado.                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPercDev  := aVlrComissao[nX][6] / aVlrComissao[nX][5]
			nBaseDev  := (SE3->E3_BASE * nPercDev) * -1
			nValorDev := (SE3->E3_COMIS * nPercDev) * -1

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza os valores da comissao.                             Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			SE3->E3_BASE  := nBaseDev                                      // Valor Base da Comissao
			SE3->E3_COMIS := nValorDev                                     // Valor a Pagar (na Emissao)
			SE3->E3_PORC  := Round(SE3->E3_COMIS / SE3->E3_BASE, 4) * 100  // % da Comissao (na Emissao)

			MsUnLock()
		Next nC
	Next nX
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza campos do Header da Nota Fiscal de Devolucao (SF1). Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SF1")
RecLock("SF1", .F.)

cArq            := Subs(cArquivo, At("SP" + cEmpAnt, cArquivo), 8)
SF1->F1_CPROVA  := cArq + StrZero(nInicio,3) + StrZero(nLinha,3)
SF1->F1_VALMERC := nValMerc
//SF1->F1_VALBRUT := nValBrut

// Alteracao para somar o valor do frete no valor total da nota conforme
// nota fiscal de saida (utilizado nos distribuidores do tipo terceiros).
// Este frete n~ao faz parte dos calculos de impostos da nota fiscal (Carreto).

//SF1->F1_FRETE   := (SF1->F1_VALMERC * SF2->F2_FRETE ) / SF2->F2_VALMERC
SF1->F1_FRETE   := nTotFrete
SF1->F1_VALBRUT := nValBrut + nTotFrete

MsUnLock()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava Arquivo SF3 (Livros Fiscais).                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SF3")

Aeval(aLivro, { |x| nVlrLivro := nVlrLivro + Iif(x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11] > 0, x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11], 0) })

If nVlrLivro > 0.00
	For nA := 1 To Len(aLivro)
		RecLock("SF3", .T.)

		For nB := 1 To Len(aFixos)
			cVar := Trim(aFixos[nB][1])

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava Observacoes no Livro Fiscal (Complem/Devol.)   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If cVar == "F3_OBSERV"
				aLivro[nA][12] := XF3_Observ(aLivro[nA][12],cTipoNota,,,,SD1->D1_NFORI,SD1->D1_SERIORI,aLivro[nA][1])
			EndIf

			dbSelectArea("SF3")

			FieldPut(FieldPos(cVar), aLivro[nA][nB])
		Next nB

		SF3->F3_FILIAL  := xFilial()
		SF3->F3_ENTRADA := dDatabase
		SF3->F3_NFISCAL := cNFiscal
		SF3->F3_SERIE   := cSerieDev
		SF3->F3_CLIEFOR := cCliente //Right(cCodDist,6)
		SF3->F3_LOJA    := cLoja    //"01"
		SF3->F3_EMISSAO := dDataBase
		SF3->F3_FORMUL  := SF1->F1_FORMUL
		SF3->F3_ESPECIE := cEspecie
		SF3->F3_ESTADO  := SA1->A1_EST
		SF3->F3_TIPO    := "D"
		MsUnLock()
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁPonto de Entrada p/tratamento de cada registro gravado no Ё
		//ЁArquivo SF3 (Livros Fiscais).                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If	ExistBlock("A314LF")
			ExecBlock("A314LF",.F.,.F.)
		EndIf
	Next nA
EndIf

aLivro := {}

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A331Calc     Ё Autor Ё Marcos Cesar      Ё Data Ё 14/06/1999 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Calculo de Impostos, Custos e Livro Fiscal.                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A331Calc()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё DFata331                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A331Calc()

Local nA
Local nB

For nA := 1 To Len(aItensDev)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo SF2 (Header da Nota Fiscal de Saida).     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SF2")
	dbSetOrder(1)
	dbSeek(xFilial() + aItensDev[nA][16] + aItensDev[nA][17] + aItensDev[nA][35] + aItensDev[nA][36])

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Pesquisa o Arquivo SF4 (Tipo de Entrada e Saida).            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial() + aItensDev[nA][8])

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava Array p/ Tratamento do Custo de Entrada. Estrutura :   Ё
	//Ё                                                              Ё
	//Ё aArray[n][ 1] : Valor Total do Item, ja com Rateio do Frete  Ё
	//Ё aArray[n][ 2] : Valor IPI do Item                            Ё
	//Ё aArray[n][ 3] : Valor ICMS do Item                           Ё
	//Ё aArray[n][ 4] : Informacao do TES de Credita ou Nao do IPI   Ё
	//Ё aArray[n][ 5] : Informacao do TES de Credita ou Nao do ICMS  Ё
	//Ё aArray[n][ 6] : Informacao da Nota Fiscal Origem             Ё
	//Ё aArray[n][ 7] : Informacao da Serie da Nota Fiscal Origem    Ё
	//Ё aArray[n][ 8] : Codigo do Produto                            Ё
	//Ё aArray[n][ 9] : Local                                        Ё
	//Ё aArray[n][10] : Quantidade                                   Ё
	//Ё aArray[n][11] : Valor IPI Atacadista                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Aadd(aCusto, { aItensDev[nA][ 5],;
	aItensDev[nA][ 6],;
	aItensDev[nA][ 7],;
	SF4->F4_CREDIPI,;
	SF4->F4_CREDICM,;
	SF2->F2_DOC,;
	SF2->F2_SERIE,;
	aItensDev[nA][ 1],;
	aItensDev[nA][15],;
	aItensDev[nA][ 3],;
	0 })

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o TES Grava Livros Fiscais.                      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If SF4->F4_LFICM == "N" .And. SF4->F4_LFIPI == "N" .And. !SF4->F4_LFISS $ "TIO"
		Loop
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Notas Fiscais de Servico de Entrada nao sao Escrituradas.    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If SF4->F4_ISS == "S"
		Loop
	EndIf

	cNrLivro  := SF4->F4_NRLIVRO
	cFormula  := SF4->F4_FORMULA
	cCFO      := aItensDev[nA][ 9]
	nPercICMS := aItensDev[nA][12]

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se ja existe o Elemento no Array.                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//	nElem := Ascan(aLivro, { |x| x[1] == cCFO .And. x[2] == nPercICMS .And. x[20] == cNrLivro .And. x[24] == cFormula })
	nElem := Ascan(aLivro, { |x| x[1] == cCFO .And. x[2] == Iif(SF4->F4_LFICM == "T", nPercICMS, 0) .And. x[20] == cNrLivro .And. x[24] == cFormula })

	If Empty(nElem)
		Aadd(aLivro, Array(Len(aFixos)))

		nElem := Len(aLivro)

		For nB := 1 To Len(aFixos)
			aLivro[nElem][nB] := aFixos[nB][2]
		Next nB
	EndIf
	aLivro[nElem][ 1] := cCFO
	aLivro[nElem][ 2] := Iif(SF4->F4_LFICM == "T", nPercICMS, 0)
	aLivro[nElem][ 3] := aLivro[nElem][ 3] + aItensDev[nA][ 5] + aItensDev[nA][ 6] + aItensDev[nA][19] + aItensDev[nA][37]
	aLivro[nElem][ 4] := aLivro[nElem][ 4] + Iif(SF4->F4_LFICM == "T", aItensDev[nA][21]                  , 0)
	aLivro[nElem][ 5] := aLivro[nElem][ 5] + Iif(SF4->F4_LFICM == "T", aItensDev[nA][ 7]                  , 0)
//	aLivro[nElem][ 6] := aLivro[nElem][ 6] + Iif(SF4->F4_LFICM == "I", aItensDev[nA][ 7]                  , 0)
	aLivro[nElem][ 6] := aLivro[nElem][ 6] + Iif(SF4->F4_LFICM == "I", aItensDev[nA][ 5]+aItensDev[nA][37], 0)
//	aLivro[nElem][ 7] := aLivro[nElem][ 7] + Iif(SF4->F4_LFICM == "O", aItensDev[nA][ 5]                  , 0)
	aLivro[nElem][ 7] := aLivro[nElem][ 7] + Iif(SF4->F4_LFICM == "O", aItensDev[nA][ 5]+aItensDev[nA][37], 0)
	aLivro[nElem][ 8] := aLivro[nElem][ 8] + Iif(SF4->F4_LFIPI == "T", aItensDev[nA][23]                  , 0)
	aLivro[nElem][ 9] := aLivro[nElem][ 9] + Iif(SF4->F4_LFIPI == "T", aItensDev[nA][ 6]                  , 0)
//	aLivro[nElem][10] := aLivro[nElem][10] + Iif(SF4->F4_LFIPI == "I", aItensDev[nA][ 6]                  , 0)
	aLivro[nElem][10] := aLivro[nElem][10] + Iif(SF4->F4_LFIPI == "I", aItensDev[nA][ 5]+aItensDev[nA][37], 0)
//	aLivro[nElem][11] := aLivro[nElem][11] + Iif(SF4->F4_LFIPI == "O", aItensDev[nA][ 6]                  , 0)
	aLivro[nElem][11] := aLivro[nElem][11] + Iif(SF4->F4_LFIPI == "O", aItensDev[nA][ 5]+aItensDev[nA][37], 0)
	aLivro[nElem][12] := Iif(SF4->F4_IPI == "R", "Aquis.Comerc.Nao-Contrib.IPI", Space(1))
	aLivro[nElem][13] := 0
	aLivro[nElem][14] := aLivro[nElem][14] + aItensDev[nA][19]
	aLivro[nElem][15] := Space(6)
	aLivro[nElem][16] := cTipoNota
	aLivro[nElem][17] := 0
	aLivro[nElem][18] := Space(6)
	aLivro[nElem][19] := 0
	aLivro[nElem][20] := cNrLivro
	aLivro[nElem][21] := 0
	aLivro[nElem][22] := aLivro[nElem][22] + aItensDev[nA][20]
//	aLivro[nElem][23] := "N"
	aLivro[nElem][23] := "S"
	aLivro[nElem][24] := cFormula
	aLivro[nElem][25] := aItensDev[nA][37]
Next nA

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Coloca os Lancamentos Fiscais em Ordem de CFO (Codigo    Ё
//Ё Fiscal de Operacao).                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Asort(aLivro,,, { |x,y| x[1] < y[1] })

Return Nil

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A331GeraNFD Ё Autor Ё                    Ё Data Ё 08/07/1999 Ё╠╠
╠╠цддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Geracao da Nota Fiscal de Devolucao.                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A331GeraNFD()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Siga Distribution                                            Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A331GeraNFD

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Geracao da Nota Fiscal de Devolucao de Venda.                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(aItensDev)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza o Array contendo o Total dos Impostos da Nota.      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Aeval(aItensDev, { |x| aTotImpostos[1] := aTotImpostos[1] + x[21] })  // Base de Calculo do ICMS
	Aeval(aItensDev, { |x| aTotImpostos[2] := aTotImpostos[2] + x[23] })  // Base de Calculo do IPI
	Aeval(aItensDev, { |x| aTotImpostos[3] := aTotImpostos[3] + x[20] })  // Base de Calculo do ICMS Solidario
	Aeval(aItensDev, { |x| aTotImpostos[4] := aTotImpostos[4] + x[ 7] })  // Valor do ICMS
	Aeval(aItensDev, { |x| aTotImpostos[5] := aTotImpostos[5] + x[ 6] })  // Valor do IPI
	Aeval(aItensDev, { |x| aTotImpostos[6] := aTotImpostos[6] + x[19] })  // Valor do ICMS Solidario

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Calculo de Impostos, Custos e Livro Fiscal.                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	A331Calc()

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Dados do Cabecalho da Nota Fiscal de Entrada (Devolucao).    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cTipoNota := "D"
	cNFiscal := NxtSX5Nota(cSerieDev)
	cEspecie  := "NFE"

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se a Nota Fiscal / Serie ja existe no Arquivo.      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While .T.
		dbSelectArea("SF1")
		dbSetOrder(1)
		If !dbSeek(xFilial() + cNFiscal + cSerieDev)
			Exit
		EndIf

		cNFiscal := Soma1(cNFiscal, TAMSX3("F2_DOC")[1])
	EndDo

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Grava a Nota Fiscal de Entrada (Devolucao).                  Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	// AQUI - MARCOS - J═ estava com Begin no DFATA20
	//   Begin Transaction
	A331Grava()
	aItensDev := {}
	// End Transaction

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Confirma o Numero da Nota capturado no Sistema.              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If __lSX8
		ConfirmSX8()
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se envia p/ Lancamento Contabil.                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nHdlPrv > 0 .And. lLancPad40 .And. !__TTSInUse
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o Rodape do Arquivo de Contra-Prova.          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
		RodaProva(nHdlPrv,nTotal)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Esse Array foi criado porque a Funcao CA100INCL, no programa Ё
		//Ё Cona100, utiliza-o. Caso o Array nao estivesse definido,     Ё
		//Ё ocorreria erro.                                              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aRotina := {}

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё O Arquivo SX3 esta desposicionado dentro da Funcao  Ё
		//Ё cA100Incl.                                          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SX3")
		dbSetOrder(1)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Inclusao de Lancamentos Contabeis.                  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,.F.,.F.)

		If lLanctOk
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava a Data do Lancamento Contabil.                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SF1")
			RecLock("SF1", .F.)

			SF1->F1_DTLANC := dDataBase

			MsUnLock()
		EndIf
	EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera um Titulo NDF (Nota Debito Fornecedor) contra o Mo- Ё
//Ё rista, caso exista Quebra.                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !Empty(nTotQuebra)
	DISA315(nTotQuebra,,,"OMSA314",,STR0004,"QPRO",lGeraLanc) //"Quebra de Produtos - Acerto de Carga"

	nTotQuebra := 0
EndIf

Return
