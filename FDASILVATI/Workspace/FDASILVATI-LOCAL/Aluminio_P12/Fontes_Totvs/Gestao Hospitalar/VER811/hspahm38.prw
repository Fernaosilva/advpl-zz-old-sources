#Include "HSPAHM38.ch"
#Include "protheus.ch"
#include "TopConn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HSPAHM38 บ Autor ณ Cibele Peria       บ Data ณ  12/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ EXTRATO DO CONVENIO                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHM38()
 Local bKeyF12 := SetKey(VK_F12, {|| HS_M38Fil() })
 Local aCores  := {	{"GE0->GE0_STATUS == '1'", 'BR_VERDE'   }, ;
                    {"GE0->GE0_STATUS == '2'", 'BR_AMARELO' }, ;
                    {"GE0->GE0_STATUS == '3'", 'BR_VERMELHO'} }
 Private cCadastro := OemtoAnsi(STR0101) //"Extrato Convenio"
 Private aRotina   := {{OemtoAnsi(STR0001), "axPesqui"  , 0, 1}, ; //"Pesquisar"
                       {OemtoAnsi(STR0002), "axVisual"  , 0, 2}, ; //"Visualizar"
                       {OemtoAnsi(STR0003), "axInclui"  , 0, 3}, ; //"Incluir"
                       {OemtoAnsi(STR0004), "HS_M38Alt" , 0, 4}, ; //"Alterar"
                       {OemtoAnsi(STR0005), "HS_M38Exc" , 0, 5}, ; //"Excluir"
                       {OemtoAnsi(STR0006), "HS_M38Ass" , 0, 4}, ; //"Associar"
                       {OemtoAnsi(STR0007), "HS_M38Des" , 0, 4}, ; //"Desassociar"
                       {OemtoAnsi(STR0008), "HS_M38Det" , 0, 4}, ; //"Detalhar"
                       {OemtoAnsi(STR0009), "HS_M38Con" , 0, 4}, ; //"Conciliar"
                       {OemtoAnsi(STR0010), "HS_M38ConF", 0, 4}, ; //"Conc.Financ"
                       {OemtoAnsi(STR0011), "HS_M38Abr" , 0, 4}, ; //"Reabrir"
                       {OemtoAnsi(STR0012), "HS_M38Leg" , 0, 3}} //"Legenda"
 Private cGCZNrFatu := ""
 Private cGCZStatus := ""
 Private cGDMTipo   := ""
 Private cE1Prefixo := ""   // campos utilizados nas rotinas de filtro das consultas padroes.
 
 Private cCposDet   := "/_SEQDES/_CODDES/_DDESPE/_VALAPR/_VALPAG/_VALGLO/_NRRECO/_VALREC/_VALPER/_CDMGLO/_DSMGLO/_STATUS/_NREXTM"
 
 HS_DtvFilt("GE0")
 mBrowse(06, 01, 22, 75, "GE0",,,,,, aCores)
 HS_DtvFilt("GE0")
 SetKey(VK_F12, bKeyF12)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_M38Alt บ Autor ณ Cibele Peria       บ Data ณ 15/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao da alteracao de um lancamento do ex-   บฑฑ
ฑฑบ          ณ trato.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Alt(cAlias, nReg, nOpc)

 If GE0->GE0_STATUS == "3"
	 HS_MsgInf(STR0013,STR0065,STR0014) //"Extrato Liquidado. Alteracao nao permitida!","Atencao","Extrato"
 Else
	 axAltera(cAlias, nReg, nOpc)
 Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_M38Exc บ Autor ณ Cibele Peria       บ Data ณ 15/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao da exclusao  de um lancamento do ex-   บฑฑ
ฑฑบ          ณ trato.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Exc(cAlias, nReg, nOpc)

 If GE0->GE0_STATUS # "1"
 	HS_MsgInf(STR0014 + IIF(GE0->GE0_STATUS == "2", STR0015, STR0016) + STR0017,STR0065,STR0014) //"Extrato "###"Conciliado"###"Liquidado"###". Exclusao nao permitida!","Atencao","Extrato"
 ElseIf FS_ExtAss()
	 HS_MsgInf(STR0014 + STR0018 + STR0017,STR0065,STR0014) //"Extrato "###"Associado"###". Exclusao nao permitida!","Atencao","Extrato"
 Else
	 axDeleta(cAlias, nReg, nOpc)
 Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_ExtAss บ Autor ณ Cibele Peria       บ Data ณ 15/07/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se o extrato ja foi associado a alguma conta ou   บฑฑ
ฑฑบ          ณ recurso.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_ExtAss()
 Local cAliasOld := Alias()
 Local lRet := .T.
 
 DbSelectArea("GCZ")
 DbSetOrder(5)
 DbSeek(xFilial("GCZ") + GE0->GE0_NUMEXT)
 If Eof()
  DbSelectArea("GF0")
  DbSetOrder(3)
  DbSeek(xFilial("GF0") + GE0->GE0_NUMEXT)
  If Eof()
   lRet := .F.
  Endif
 Endif
 
 DbSelectArea(cAliasOld)  

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_M38Ass บ Autor ณ Cibele Peria       บ Data ณ 15/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Associacao de faturas/contas                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Ass(cAlias, nReg, nOpc)

 Local cAliasOld := Alias()
 Local nGDOpc := GD_UPDATE, nOpcA
 Local cTitulo := ""
 Local cPrefix := ""
 Local cNrFatu := ""
 Local cNrLote := ""
 Local cRegGer	:= ""
 Local nGera   := 0
 Local cChave  := ""
 Local cCond   := ""
 Local nIndice := 0

 Local aSize    := {}
 Local aObjects := {}
 Local aInfo    := {}
 Local aPFol    := {}
 
 Local aButtons := {}
 Local bFS_Pesq:= "", bKeyF11 

 Private nLenGCZA := 0
 Private nLenGF0T := 0

 Private aCGCZA := {}
 Private aHGCZA := {}
 Private nUGCZA := 0

 Private aCGF0T := {}
 Private aHGF0T := {}
 Private nUGF0T := 0

 Private nA_NrFatu := 0
 Private nA_MarGCZ := 0
 Private nA_NumRec := 0
 Private nA_MarGF0 := 0
 Private nA_NrSeqG := 0
 Private lCBoxA    := .T.

 Private oDlgA, oGCZA, oGF0A, oCBoxA, oNumExtA, oFolderA, oFolderB, oBtnPesq

 Private aDetRec  := {} 

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Inclusao do botao de pesquisa                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 bFS_Pesq   := {||IIF(oFolderA:nOption==1, FS_M38Pesq("A", 1, aHGCZA, aCGCZA, oGCZA), FS_M38Pesq("A", 2, aHGF0T, aCGF0T, oGF0A))}
 Aadd(aButtons	, {'S4WB011N',{||Eval(bFS_Pesq)},STR0001}) //"Pesquisar"
 bKeyF11 :=  SetKey( VK_F11, { || Eval(bFS_Pesq)} )

 IF GE0->GE0_STATUS <> "1"
	 HS_MsgInf(STR0019 + IIF(GE0->GE0_STATUS == "2", STR0015, STR0020) + STR0021,STR0065,STR0014) //"Este extrato encontra-se "###"conciliado"###"fechado"###". Associacao nao permitida","Atencao","Extrato"
	 Return()
 Endif

 cGCZStatus := "4"
 cE1Prefixo := ALLTRIM(GetMV("MV_HSPSERI")) + "/" + ALLTRIM(GetMV("MV_PREFCRH"))
 cSE1Prefix := ALLTRIM(GetMV("MV_HSPSERI")) + "/" + ALLTRIM(GetMV("MV_PREFCRH"))
 
 If !Pergunte("HSM38A",.T.)
 	Return()
 EndIf

 cPrefix := mv_par01
 cNrFatu := mv_par02
 cNrLote := mv_par03
 cRegGer := mv_par04
 nGera   := mv_par05

 If (Empty(cPrefix) .and. !Empty(cNrFatu)) .or. (!Empty(cPrefix) .and. Empty(cNrFatu))
	 HS_MsgInf(STR0114,STR0014,STR0065) //###"Informe o prefixo e o tํtulo para sele็ใo"###"Atencao",###"Extrato"
	 Return()
 Endif

 If Empty(cNrFatu) .and. Empty(cNrLote) .and. Empty(cRegGer) .and. Empty(cPrefix)
	 HS_MsgInf(STR0022,STR0014,STR0065) //###"Informe o numero da guia, do lote ou o codigo do paciente para selecao"###"Atencao"###"Extrato"
	 Return()
 Endif

 If (!Empty(cNrFatu) .and. (!Empty(cNrLote) .or. !Empty(cRegGer))) .or. ;
	   (!Empty(cNrLote) .and. (!Empty(cNrFatu) .or. !Empty(cRegGer))) .or. ;
	   (!Empty(cRegGer) .and. (!Empty(cNrLote) .or. !Empty(cNrFatu)))
	   HS_MsgInf(STR0023,STR0065,STR0014) //"###Informe um dos tres parametros: Titulo, Lote ou Codigo do paciente"###"Atencao"###"Extrato"
	 Return()
 Endif
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montagem dos dados das faturas das despesas - GCZ ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cChave 	:= "4" + GE0->GE0_CODCON
 cCond		:= "GCZ->GCZ_STATUS == '4' .and. GCZ->GCZ_CODCON == '" + GE0->GE0_CODCON + "'"
 If !Empty(cNrFatu)
	 cCond		+= " .and. GCZ->GCZ_NRFATU == '" + cNrFatu + "'"
 ElseIf !Empty(cNrLote)
 	cCond  += " .and. GCZ->GCZ_NRLOTE == '" + cNrLote + "'"
 ElseIf !Empty(cRegGer)
 	cCond  += " .and. GCZ->GCZ_REGGER == '" + cRegGer + "'"
 Endif
 
 // Somente monta as faturas se foi selecionado
 If nGera == 1 .or. nGera == 3
 	nLenGCZA  := HS_BDados("GCZ", @aHGCZA, @aCGCZA, @nUGCZA, 10, cChave, cCond, , , "GCZ_NRSEQG/GCZ_NRFATU/GCZ_DATFAT/GCZ_HORFAT/GCZ_NRLOTE/GCZ_NRSEQG/GCZ_REGGER/GCZ_NOME/", , , .F., "GCZ_IDMARC", "'LBTIK'", .T.)
 	nA_NrFatu := aScan(aHGCZA, {| aVet | aVet[2] == "GCZ_NRFATU"})
 	nA_NrSeqG := aScan(aHGCZA, {| aVet | aVet[2] == "GCZ_NRSEQG"})
 	nA_MarGCZ := aScan(aHGCZA, {| aVet | aVet[2] == "GCZ_IDMARC"})
 EndIf
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montagem dos dados dos recursos - GF0             ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 
 // Somente monta os recursos se foi selecionado
 If nGera == 2 .or. nGera == 3
 	cChave := "1" + GE0->GE0_CODCON
 	cCond  := "GF0->GF0_STATUS  == '1' .and. GF0->GF0_CODCON == '" + GE0->GE0_CODCON + "'"
 	nLenGF0T  := HS_BDados("GF0", @aHGF0T, @aCGF0T, @nUGF0T, 2, cChave, cCond, , , /*"GF0_NRSEQG/GF0_NUMREC/GF0_QTDDES/GF0_DATREC"*/, , , .F., "GF0_IDMARC", "'LBTIK'", .T.)
 	nA_MarGF0 := aScan(aHGF0T, {| aVet | aVet[2] == "GF0_IDMARC"})
 	nA_NumRec := aScan(aHGF0T, {| aVet | aVet[2] == "GF0_NUMREC"})
 	// nA_NrSeqG := aScan(aHGF0T, {| aVet | aVet[2] == "GF0_NRSEQG"})
 EndIf
 
 If nLenGCZA == 0 .and. nGera == 1
 	HS_MsgInf(STR0024,STR0065,STR0014) //###"Nใo hแ faturas selecionadas para os parโmetros (Lote/Paciente) informados."###"Atencao"###"Extrato"
 	Return()
 Endif
 
 If nLenGF0T == 0 .and. nGera == 2
 	HS_MsgInf(STR0025,STR0065,STR0014) //###"Nao hแ recursos selecionados para os parโmetros (Lote/Paciente) informados."###"Atencao"###"Extrato"
 	Return()
 Endif
 
 If nlenGCZA == 0 .and. nLenGF0T == 0
 	HS_MsgInf(STR0026,STR0065,STR0014) //###"Nenhuma fatura ou recurso foi selecionado para os parโmetros (Lote/Paciente) informados."###"Atencao"###"Extrato"
 	Return()
 Endif
 
 aSize    := MsAdvSize(.T.) // pega o tamanho total da tela
 aObjects := {}   
 AAdd( aObjects, { 100, 100, .T., .T., .T. } ) // quantos objetos terao na tela 100% horizontal e 100% vertical
 aInfo    := { aSize[1], aSize[2], aSize[3], aSize[4]-10, 0, 0 } // tamanho do objeto dentro da tela
 aPFol    := MsObjSize(aInfo, aObjects) // retorna o tamanho que cada objeto ocupara na tela
 
 aObjects := {}
 AAdd( aObjects, { 100, 50, .T., .T., .T. } ) // posicao da getdados de recursos
 AAdd( aObjects, { 100, 50, .T., .T., .T. } ) // posicao do folder secundario de recursos
 aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPFol2 := MsObjSize(aInfo, aObjects)
 
 cTitulo  := STR0014 + GE0->GE0_NUMEXT + " " + AllTrim(Posicione("GA9",1,xFilial("GA9")+GE0->GE0_CODCON, "GA9_NOME" )) //"Extrato "
 nOpcA    := 0
 
 DEFINE MSDIALOG oDlgA TITLE OemToAnsi(cTitulo) From aSize[7], 000 to aSize[6], aSize[5] Of oMainWnd Pixel
 
 @ 018,010 CheckBox oCBoxA Var lCBoxA Prompt STR0027 SIZE 50, 10 OF oDlgA PIXEL ; //"Marca todos"
                       On Click (FS_MARCALL(IIF(oFolderA:nOption==1, "oGCZA", "oGF0A"), ;
                                            IIF(oFolderA:nOption==1, nA_MarGCZ, nA_MarGF0),lCBoxA))
                  
 @ aPFol[1, 1]+20, aPFol[1, 2] FOLDER oFolderA SIZE aPFol[1, 3], aPFol[1, 4] OF oDlgA PIXEL PROMPTS STR0028, STR0029 //"Faturas"###"Recursos"
                                         oFolderA:bChange := {|| FS_AltFold("CBoxA", .F.)}

 If nLenGCZA == 0
	 oFolderA:aDialogs[1]:lActive := .F.
	 oFolderA:nOption := 2 
 Else
	 oGCZA := MsNewGetDados():New(000, 000, 216, 335, nGDOpc, , , ,"GCZ_IDMARC", , Len(aCGCZA), , , , oFolderA:aDialogs[1], aHGCZA, aCGCZA)
	 oGCZA:oBrowse:BlDblClick := {|| FS_MARCA("oGCZA", oGCZA:oBrowse:nAt, nA_MarGCZ) }
	 oGCZA:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 Endif

 If nLenGF0T == 0
	 oFolderA:aDialogs[2]:lActive := .F.
	 oFolderA:nOption := 1
 Else

  // carrega aheder e acols do GF5, 6 e 7
  aDetRec := FS_GETREC( aHGF0T, aCGF0T, Space(Len(GE0->GE0_NUMEXT)) )
  
  aHGF5   := aDetRec[1,1]
  aCGF5   := aDetRec[1,2]
  
  aHGF6   := aDetRec[1,4]
  aCGF6   := aDetRec[1,5]
  
  aHGF7   := aDetRec[1,7]
  aCGF7   := aDetRec[1,8]
  
 	oGF0A := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[1,4]-20, aPfol2[1,3]-5, nGDOpc, , , ,"GF0_IDMARC", , Len(aCGF0T), , , , oFolderA:aDialogs[2], aHGF0T, aCGF0T)
 	oGF0A:oBrowse:BlDblClick := {|| FS_MARCA("oGF0A", oGF0A:oBrowse:nAt, nA_MarGF0) }
 // oGF0A:oBrowse:Align := CONTROL_ALIGN_TOP
 	oGF0A:bChange := {|| FS_ChgRec( oGF0A:oBrowse:nAt, @oGF5, @oGF6, @oGF7, @oFolderB, aDetRec ) }
  	
 	@ aPFol2[2, 1]-30, aPFol2[2, 2] FOLDER oFolderB SIZE aPFol2[2, 3], aPFol2[2, 4] OF oFolderA:aDialogs[2] PIXEL PROMPTS STR0030, STR0031, STR0032 //"Mat/Med"###"Taxas"###"Procedimentos"
 //	oFolderB:Align := CONTROL_ALIGN_ALLCLIENT
 	
 	oGF5 := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[2,4]-20, aPfol2[2,3]-5, 0,,,,,,len(aCGF5),,,,oFolderB:aDialogs[1],aHGF5,aCGF5)	
 //	oGF5:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 	
 	oGF6 := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[2,4]-20, aPfol2[2,3]-5, 0,,,,,,len(aCGF6),,,,oFolderB:aDialogs[2],aHGF6,aCGF6)	
 //	oGF6:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 	
	 oGF7 := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[2,4]-20, aPfol2[2,3]-5, 0,,,,,,len(aCGF6),,,,oFolderB:aDialogs[3],aHGF7,aCGF7)	
 // oGF7:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 Endif

 ACTIVATE MSDIALOG oDlgA ON INIT EnchoiceBar(oDlgA, {|| nOpcA := 1, oDlgA:End()}, {|| nOpcA := 0, oDlgA:End()},,aButtons)
                  
 SetKey(VK_F11, bKeyF11)
 If nOpcA == 1
 	FS_Associar()
 Endif
 
Return()
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_Marca บ Autor ณ Cibele Peria       บ Data ณ  17/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca fatura/recurso do browse                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ                               ,
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Marca(cNomObj, nLin, nCol, lMark)
 &(cNomObj):aCols[nLin, nCol] := IIF( &(cNomObj):aCols[nLin, nCol] == "LBNO","LBTIK","LBNO")
 &(cNomObj):Refresh()
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_MARCALLบ Autor ณ Cibele Peria       บ Data ณ  17/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca todos as faturas do browse                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_MarcAll(cNomObj, nPos, lMark)
 Local cVal := IIF(lMark, "LBTIK", "LBNO"), nForAC := 0

 For nForAC := 1 to len( &(cNomObj):aCols)
 	&(cNomObj):aCols[nForAC,nPos] := cVal
 Next
 &(cNomObj):oBrowse:Refresh()
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AltFoldบ Autor ณ Cibele Peria       บ Data ณ 21/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Desmarca o CBox de Marca Todos                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AltFold(cCBox, lVal)
 &("l" + cCBox) := lVal
 &("o" + cCBox):Refresh()
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_M38Pesqบ Autor ณ Cibele Peria       บ Data ณ  24/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Pesquisa na MsGetDados                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_M38Pesq(cFuncao, nFolder, aHPesq, aCPesq, oPesq)
 Local nPos := oPesq:oBrowse:nAt
 
 HS_GDPesqu( , , oPesq)
 
 If cFuncao == "A"  //Associar
  If nFolder == 2 .and. oPesq:oBrowse:nAt <> nPos
   oGF0A:oBrowse:nAt := oPesq:oBrowse:nAt
  	FS_ChgRec( oGF0A:oBrowse:nAt, @oGF5, @oGF6, @oGF7, @oFolderB, aDetRec )
  Endif
  
 ElseIf cFuncao == "T" //Detalhar
  oGCZ:oBrowse:nAt := oPesq:oBrowse:nAt
  FS_MntDesp(oGCZ:oBrowse:nAt)
 Endif 
Return()
           
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Associaบ Autor ณ Cibele Peria       บ Data ณ  21/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Associa a(s) fatura(s) ao extrato do convenio              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Associar()
 Local nForAC := 0, cAliasOld := Alias()

 Begin Transaction
 
 If nLenGCZA > 0
 	ProcRegua(len(oGCZA:aCols))
 	For nForAC := 1 to len(oGCZA:aCols)
 		If oGCZA:aCols[nForAC,nA_MarGCZ] == "LBTIK"
 			IncProc(STR0033 + oGCZA:aCols[nForAC, nA_NrFatu] + STR0034) //"Associando fatura "###". Aguarde..."
 			
 			FS_AssDesp("GE5", oGCZA:aCols[nForAC,nA_NrSeqG]) //, 2)
 			FS_AssDesp("GE6", oGCZA:aCols[nForAC,nA_NrSeqG]) //, 2)
 			FS_AssDesp("GE7", oGCZA:aCols[nForAC,nA_NrSeqG]) //, 2)
 			DbSelectArea("GCZ")
 			DbSetOrder(1)
 			If DbSeek(xFilial("GCZ") + oGCZA:aCols[nForAC,nA_NrSeqG])
 				RecLock("GCZ", .F.)
 				GCZ->GCZ_STATUS := "5"  //Associado
 				GCZ->GCZ_DATSTA := dDataBase
 				GCZ->GCZ_NREXTC := GE0->GE0_NUMEXT
 				GCZ->GCZ_LOGARQ := HS_LogArq()
 				MsUnlock()
 			EndIf
 		Endif
 	Next
 Endif
 
 If nLenGF0T > 0
 	ProcRegua(len(oGF0A:aCols))
 	For nForAC := 1 to len(oGF0A:aCols)
 		If oGF0A:aCols[nForAC,nA_MarGF0] == "LBTIK"
 			IncProc(STR0035 + oGF0A:aCols[nForAC, nA_NumRec] + STR0034) //"Associando recurso "###". Aguarde..."
 			
 			FS_AssRec("GF5", oGF0A:aCols[nForAC,nA_NumRec], 4)
 			FS_AssRec("GF6", oGF0A:aCols[nForAC,nA_NumRec], 4)
 			FS_AssRec("GF7", oGF0A:aCols[nForAC,nA_NumRec], 4)
 			
 			DbSelectArea("GF0")
 			DbSetOrder(2)
 			If DbSeek(xFilial("GF0") + "1" + GE0->GE0_CODCON + oGF0A:aCols[nForAC,nA_NumRec])
 				RecLock("GF0", .F.)
 				GF0->GF0_STATUS := "2"  //Associado
 				GF0->GF0_NREXTC := GE0->GE0_NUMEXT
 				GF0->GF0_LOGARQ := HS_LogArq()
 				MsUnlock()
 			EndIf
 		Endif
 	Next
 Endif

 End Transaction

 DbSelectArea(cAliasOld)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AssDespบ Autor ณ Cibele Peria       บ Data ณ  21/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Associa despesas                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AssDesp(cAlias, cNrSeqG)
 Local cAliasOld := Alias()
 Local cPref     := cAlias + "->" + PrefixoCpo(cAlias)
 Local cAliasGrv := STRTRAN(cAlias, "GE", "GF"), cPrefGrv := cAliasGrv + "->" + PrefixoCpo(cAliasGrv)
 
 DbSelectArea(cAlias)
 DbSetOrder(2)
 DbSeek(xFilial(cAlias) + cNrSeqG)
 While !Eof() .and. &(cPref + "_FILIAL") == xFilial(cAlias) .and. &(cPref + "_NRSEQG") == cNrSeqG
 	RecLock(cAlias, .F.)
 	&(cPref + "_STATUS") := "1"  //Associado
  &(cPref + "_DATSTA") := dDataBase
  &(cPref + "_HORSTA") := Time()
 	&(cPref + "_NREXTC") := GE0->GE0_NUMEXT
 	&(cPref + "_LOGARQ") := HS_LogArq()
 	MsUnlock()
 	
 	If cAlias == "GE7" //Grava o Numero do Extrato nos Itens do Pacote(GG7)
  	DbSelectArea("GA7")
   DbSetOrder(1)
   DbSeek(xFilial("GA7") + GE7->GE7_CODDES)
	  If GA7->GA7_TIPPRO == "9" //Pacote
   	FS_AtuGG7("Assoc", GE7->GE7_SEQDES, GE0->GE0_NUMEXT)
   EndIf	
	 EndIf	
 	
 	DbSelectArea(cAliasGrv)
 	RecLock(cAliasGrv, .T.)
 	&(cPrefGrv + "_FILIAL") := xFilial(cAliasGrv)
 	&(cPrefGrv + "_NREXTC") := GE0->GE0_NUMEXT
 	&(cPrefGrv + "_NRSEQG") := &(cPref + "_NRSEQG")
 	&(cPrefGrv + "_SEQDES") := &(cPref + "_SEQDES")
 	&(cPrefGrv + "_CODDES") := &(cPref + "_CODDES")
	&(cPrefGrv + "_VALAPR") := HS_CValDes(cAlias, &(cPref + "_SEQDES"))
		If cAlias == "GE7" .and. GE7->GE7_PGTMED == "0"
   GF7->GF7_VALAPR := GF7->GF7_VALAPR - GE7->GE7_VALREP
  Endif 
 	&(cPrefGrv + "_STATUS") := "1"   //Associado ao extrato
  &(cPrefGrv + "_DATSTA") := dDataBase
  &(cPrefGrv + "_HORSTA") := Time()
  &(cPrefGrv + "_SEQMOV") := "000001"
  &(cPrefGrv + "_ULTREG") := "2" //1=Nao 2=Sim (ultimo registro)
 	&(cPrefGrv + "_CODCON") := GE0->GE0_CODCON
 	&(cPrefGrv + "_LOGARQ") := HS_LogArq()
 	MsUnlock()
 	DbSelectArea(cAlias)
 	DbSkip()
 EndDo

 DbSelectArea(cAliasOld)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AssRec บ Autor ณ Cibele Peria       บ Data ณ  23/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Associa recursos ao extrato                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AssRec(cAlias, cNumRec, nIndice)
 Local cAliasOld := Alias()
 Local cPref     := cAlias + "->" + PrefixoCpo(cAlias)
 Local aDespRec  := {}
 Local nForRec   := 0, nRec := 0, nCampo := 0
 Local aRecNo    := {}
 
 DbSelectArea(cAlias)
 DbSetOrder(nIndice)
 DbSeek(xFilial(cAlias) + cNumRec) // + "5")
 While !Eof() .and. &(cPref + "_FILIAL") == xFilial(cAlias) .and. &(cPref + "_NUMREC") == cNumRec
 	nRec += 1
 	aAdd(aRecNo, RecNo())
 	aAdd(aDespRec, Array(FCount()))
 	For nCampo := 1 To FCount()
 		aDespRec[nRec, nCampo] := FieldGet(nCampo)
 	Next nCampo
 	DbSkip()
 End
 
 For nRec := 1 to len(aDespRec)
 	RecLock(cAlias, .T.)
 	For nCampo := 1 to len(aDespRec[nRec])
 		FieldPut(nCampo, aDespRec[nRec, nCampo])
 	Next nCampo
 	 &(cPref + "_VALPAG") := &(cPref + "_VALPAG") + &(cPref + "_VALREC")
 	 &(cPref + "_VALGLO") := &(cPref + "_VALGLO") - &(cPref + "_VALREC")
 	 &(cPref + "_VALREC") := 0
 	 &(cPref + "_VALPER") := 0
 	 If cAlias == "GF7"
  	 &(cPref + "_VLRREC") := 0		
  	Endif 
 	 &(cPref + "_NREXTC") := GE0->GE0_NUMEXT
 	 &(cPref + "_NRRECO") := &(cPref + "_NUMREC")
 	 &(cPref + "_NUMREC") := ""
 	 &(cPref + "_CDMGLO") := ""
 	 &(cPref + "_STATUS") := "1"
   &(cPref + "_DATSTA") := dDataBase
   &(cPref + "_HORSTA") := Time()
   &(cPref + "_ULTREG") := "2" //Sim   
   &(cPref + "_SEQMOV") := FS_SeqMov(&(cPref + "_SEQMOV"), +1)
 	 &(cPref + "_LOGARQ") := HS_LogArq()
 	MsUnlock()
 Next nRec
              
 For nRec := 1 to len(aRecNo)
  DbGoto(aRecNo[nRec])
  RecLock(cAlias, .F.)
  	&(cPref + "_STATUS") := "7"
   &(cPref + "_DATSTA") := dDataBase
   &(cPref + "_HORSTA") := Time()
   &(cPref + "_ULTREG") := "1" //Nao
  	&(cPref + "_LOGARQ") := HS_LogArq()
  MsUnlock()
 Next nRec
 
 DbSelectArea(cAliasOld)
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_M38Des บ Autor ณ Cibele Peria       บ Data ณ 15/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Desassociacao de faturas e recursos                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Des(cAlias, nReg, nOpc)
 Local cAliasOld := Alias(), nOpcA
 Local cChave := "", cCond := "", nIndice := 0, nTitulo := "", cElimina := ""
 Local aSize := {}, aObjects := {}, aInfo := {}, aPFol := {}
 Private nLenGCZD := 0, nLenGF0D := 0
 Private aCGCZD := {}, aHGCZD := {}, nUGCZD := 0
 Private aCGF0D := {}, aHGF0D := {}, nUGF0D := 0
 Private nD_NrFatu := 0, nD_MarGCZ := 0, nD_NrSeqG := 0
 Private nD_NumRec := 0, nD_NrRecO := 0, nD_MarGF0 := 0
 Private oDlgD, oGCZD, oGF0D, oCBoxD, lCBoxD := .T., oNumExtD, oFolderD
 
 IF GE0->GE0_STATUS <> "1"
 	HS_MsgInf(STR0019 + IIF(GE0->GE0_STATUS == "2", STR0015, STR0020) + STR0036,STR0065,STR0038) //"Este extrato encontra-se "###"conciliado"###"fechado"###". Desassociacao nao permitida","Atencao","Desassociacao de FaTURA"
 	Return()
 Endif
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montagem dos dados das faturas das despesas - GCZ ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cChave 	 := "5" + GE0->GE0_NUMEXT
 cCond	 := "GCZ->GCZ_STATUS == '5' .and. GCZ->GCZ_NREXTC == '" + GE0->GE0_NUMEXT + "'"
 cElimina := "GCZ->GCZ_VALPAG <> 0 .or. GCZ->GCZ_VALGLO <> 0"
 
 nLenGCZD  := HS_BDados("GCZ", @aHGCZD, @aCGCZD, @nUGCZD, 12, cChave, cCond, , , "GCZ_NRSEQG/GCZ_NREXTC/GCZ_NRFATU/GCZ_DATFAT/GCZ_HORFAT/GCZ_NRLOTE/GCZ_REGGER/GCZ_NOME", cElimina, , .F., "GCZ_IDMARC", "'LBTIK'", .T.)
 nD_NrSeqG := aScan(aHGCZD, {| aVet | aVet[2] == "GCZ_NRSEQG"})
 nD_NrFatu := aScan(aHGCZD, {| aVet | aVet[2] == "GCZ_NRFATU"})
 nD_NrExtC := aScan(aHGCZD, {| aVet | aVet[2] == "GCZ_NREXTC"})
 nD_MarGCZ := aScan(aHGCZD, {| aVet | aVet[2] == "GCZ_IDMARC"})
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montagem dos dados dos recursos - GF0             ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cChave := "2" + GE0->GE0_NUMEXT
 cCond  := "GF0->GF0_STATUS  == '2' .and. GF0->GF0_NREXTC == '" + GE0->GE0_NUMEXT + "'"
 nLenGF0D  := HS_BDados("GF0", @aHGF0D, @aCGF0D, @nUGF0D, 3, cChave, cCond, , , "GF0_NRSEQG/GCZ_NREXTC/GF0_NUMREC/GF0_QTDDES/GF0_DATREC", , , .F., "GF0_IDMARC", "'LBTIK'", .T.)
 nD_MarGF0 := aScan(aHGF0D, {| aVet | aVet[2] == "GF0_IDMARC"})
 nD_NumRec := aScan(aHGF0D, {| aVet | aVet[2] == "GF0_NUMREC"})
 // nD_NrSeqG := aScan(aHGF0D, {| aVet | aVet[2] == "GF0_NRSEQG"})
 
 If nlenGCZD == 0 .and. nLenGF0D == 0
 	HS_MsgInf(STR0037,STR0065,STR0038) //"Nenhuma fatura ou recurso foi associada ao extrato ou as mesmas ja foram detalhadas","Atencao","Desassociacao de FaTURA"
 	Return()
 Endif
 
 aSize := MsAdvSize(.T.)
 
 // Posicao do folder principal
 aObjects := {}
 AAdd( aObjects, { 100, 100, .T., .T., .T. } )
 aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPFol := MsObjSize(aInfo, aObjects)
 
 aObjects := {}
 AAdd( aObjects, { 100, 50, .T., .T., .T. } ) // posicao da getdados de recursos
 AAdd( aObjects, { 100, 50, .T., .T., .T. } ) // posicao do folder secundario de recursos
 aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPFol2 := MsObjSize(aInfo, aObjects)
 
 cTitulo := STR0014 + GE0->GE0_NUMEXT + " " + AllTrim(Posicione("GA9",1,xFilial("GA9")+GE0->GE0_CODCON, "GA9_NOME" )) //"Extrato "
 nOpcA := 0
 DEFINE MSDIALOG oDlgD TITLE OemToAnsi(cTitulo) From aSize[7], 000 to aSize[6], aSize[5] Of oMainWnd Pixel
 
 @ 018,010 CheckBox oCBoxD Var lCBoxD Prompt STR0027 SIZE 50, 10 OF oDlgD PIXEL ; //"Marca todos"
 On Click (FS_MARCALL(IIF(oFolderD:nOption==1, "oGCZD", "oGF0D"), ;
 IIF(oFolderD:nOption==1, nD_MarGCZ, nD_MarGF0), ;
 lCBoxD))
 
 @ aPFol[1, 1]+20, aPFol[1, 2] FOLDER oFolderD SIZE aPFol[1, 3], aPFol[1, 4] OF oDlgD PIXEL PROMPTS STR0028, STR0029 //"Faturas"###"Recursos"
 oFolderD:bChange := {|| FS_AltFold("CBoxD", .T.)}
 If nLenGCZD == 0
 	oFolderD:aDialogs[1]:lActive := .F.
 	oFolderD:nOption := 2
 Else
 	oGCZD := MsNewGetDados():New(000, 000, 216, 335, nOpc, , , ,"GCZ_IDMARC", , Len(aCGCZD), , , , oFolderD:aDialogs[1], aHGCZD, aCGCZD)
 	oGCZD:oBrowse:BlDblClick := {|| FS_MARCA("oGCZD", oGCZD:oBrowse:nAt, nD_MarGCZ) }
 	oGCZD:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 Endif
 
 If nLenGF0D == 0
 	oFolderD:aDialogs[2]:lActive := .F.
 	oFolderD:nOption := 1
 Else
  // carrega aheder e acols do GF5, 6 e 7
  aDetRec := FS_GETREC( aHGF0D, aCGF0D, Space(Len(GE0->GE0_NUMEXT)) )
  
  aHGF5   := aDetRec[1,1]
  aCGF5   := aDetRec[1,2]
  
  aHGF6   := aDetRec[1,4]
  aCGF6   := aDetRec[1,5]
  
  aHGF7   := aDetRec[1,7]
  aCGF7   := aDetRec[1,8]
  
 	oGF0D := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[1,4]-20, aPfol2[1,3]-5, nOpc, , , ,"GF0_IDMARC", , Len(aCGF0D), , , , oFolderD:aDialogs[2], aHGF0D, aCGF0D)
 	oGF0D:oBrowse:BlDblClick := {|| FS_MARCA("oGF0D", oGF0D:oBrowse:nAt, nD_MarGF0) }
 //	oGF0D:oBrowse:Align := CONTROL_ALIGN_TOP
 	oGF0D:bChange := {|| FS_ChgRec( oGF0D:oBrowse:nAt, @oGF5, @oGF6, @oGF7, @oFolderB, aDetRec ) }
  	
 	@ aPFol2[2, 1]-30, aPFol2[2, 2] FOLDER oFolderB SIZE aPFol2[2, 3], aPFol2[2, 4] OF oFolderD:aDialogs[2] PIXEL PROMPTS STR0030, STR0031, STR0032 //"Mat/Med"###"Taxas"###"Procedimentos"
 //	oFolderB:Align := CONTROL_ALIGN_ALLCLIENT
 	
 	oGF5 := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[2,4]-20, aPfol2[2,3]-5, 0,,,,,,len(aCGF5),,,,oFolderB:aDialogs[1],aHGF5,aCGF5)	
 //	oGF5:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 	
 	oGF6 := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[2,4]-20, aPfol2[2,3]-5, 0,,,,,,len(aCGF6),,,,oFolderB:aDialogs[2],aHGF6,aCGF6)	
 //	oGF6:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 	
 	oGF7 := MsNewGetDados():New(aPfol2[1,1]-10, aPfol2[1,2], aPfol2[2,4]-20, aPfol2[2,3]-5, 0,,,,,,len(aCGF6),,,,oFolderB:aDialogs[3],aHGF7,aCGF7)	
 // oGF7:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
 	
 Endif
 
 
 ACTIVATE MSDIALOG oDlgD CENTERED ON INIT EnchoiceBar(oDlgD, {|| nOpcA := 1, oDlgD:End()}, {|| nOpcA := 0, oDlgD:End()})
 
 If nOpcA == 1
 	FS_DesAssr()
 Endif
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DesAssrบ Autor ณ Cibele Peria       บ Data ณ  21/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Associa a(s) fatura(s) ao extrato do convenio              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DesAssr()
 Local nForAC := 0, cAliasOld := Alias()

 Begin Transaction

 If nLenGCZD > 0
 	ProcRegua(len(oGCZD:aCols))
 	For nForAC := 1 to len(oGCZD:aCols)
 		If oGCZD:aCols[nForAC,nD_MarGCZ] == "LBTIK"
 			IncProc(STR0038 + oGCZD:aCols[nForAC, nD_NrFatu] + STR0034) //"Desassociando fatura "###". Aguarde..."
 			
 			FS_DssDesp("GE5", oGCZD:aCols[nForAC,nD_NrSeqG])
 			FS_DssDesp("GE6", oGCZD:aCols[nForAC,nD_NrSeqG])
 			FS_DssDesp("GE7", oGCZD:aCols[nForAC,nD_NrSeqG])
 			
    DbSelectArea("GCZ")
    DbSetOrder(5)
    If DbSeek(xFilial("GCZ") + oGCZD:aCols[nForAC,nD_NrExtC] + oGCZD:aCols[nForAC,nD_NrSeqG])
    	RecLock("GCZ", .F.)
    	GCZ->GCZ_STATUS := "4"  //Aberto
     GCZ->GCZ_DATSTA := dDataBase
 				GCZ->GCZ_NREXTC := Space(Len(GCZ->GCZ_NREXTC))
 				GCZ->GCZ_LOGARQ := HS_LogArq()
 				MsUnlock()
    EndIf
   Endif 		
 	Next
 Endif

 If nLenGF0D > 0
 	ProcRegua(len(oGF0D:aCols))
 	For nForAC := 1 to len(oGF0D:aCols)
 		If oGF0D:aCols[nForAC,nD_MarGF0] == "LBTIK"
 			IncProc(STR0035 + oGF0D:aCols[nForAC, nD_NumRec] + STR0034) //"Associando recurso "###". Aguarde..."
 			
 			FS_DssRec("GF5", oGF0D:aCols[nForAC, nD_NumRec]) //, 6)
 			FS_DssRec("GF6", oGF0D:aCols[nForAC, nD_NumRec]) //, 6)
 			FS_DssRec("GF7", oGF0D:aCols[nForAC, nD_NumRec]) //, 6)
 			
 			DbSelectArea("GF0")
 			DbSetOrder(2)
 			If DbSeek(xFilial("GF0") + "2" + GE0->GE0_CODCON + oGF0D:aCols[nForAC, nD_NumRec])
 				RecLock("GF0", .F.)
 				GF0->GF0_STATUS := "1"  //Em Recurso
 				GF0->GF0_NREXTC := Space(Len(GF0->GF0_NREXTC))
 				GF0->GF0_LOGARQ := HS_LogArq()
 				MsUnlock()
 			EndIF
 		Endif
 	Next
 Endif

 End Transaction

 DbSelectArea(cAliasOld)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DssDespบ Autor ณ Cibele Peria       บ Data ณ  21/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Associa despesas                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DssDesp(cAlias, cNrSeqG)
 Local cAliasOld := Alias()
 Local cPref     := cAlias + "->" + PrefixoCpo(cAlias)
 Local cAliasDel := STRTRAN(cAlias, "GE", "GF"), cPrefDel := cAliasDel + "->" + PrefixoCpo(cAliasDel) 
 Local aDesp     := {}, nForDesp := 0

 DbSelectArea(cAlias)
 DbSetOrder(4)
 DbSeek(xFilial(cAlias) + GE0->GE0_NUMEXT + cNrSeqG + "1")
 While !Eof() .and. &(cPref + "_FILIAL") == xFilial(cAlias) .and. &(cPref + "_NREXTC") == GE0->GE0_NUMEXT ;
 	.and. &(cPref + "_NRSEQG") == cNrSeqG .and.  &(cPref + "_STATUS") == "1"
 	aAdd(aDesp, &(cPref + "_SEQDES"))
 	DbSkip()
 End

 For nForDesp := 1 to len(aDesp)
 	DbSelectArea(cAlias)
 	DbSetOrder(1)
 	If DbSeek(xFilial(cAlias) + aDesp[nForDesp])
	 	RecLock(cAlias, .F.)
	 	&(cPref + "_STATUS") := ""
   &(cPref + "_DATSTA") := dDataBase
   &(cPref + "_HORSTA") := Time()
	 	&(cPref + "_NREXTC") := SPACE(LEN(cPref + "_NREXTC"))
	 	&(cPref + "_LOGARQ") := HS_LogArq()
	 	MsUnlock()
	 	
	 	If cAlias == "GE7" //Zera o Numero do Extrato nos Itens do Pacote(GG7)
	  	DbSelectArea("GA7")
    DbSetOrder(1)
    DbSeek(xFilial("GA7") + GE7->GE7_CODDES)
 	  If GA7->GA7_TIPPRO == "9" //Pacote
    	FS_AtuGG7("Desas", GE7->GE7_SEQDES, GE0->GE0_NUMEXT)
    EndIf	
   EndIf 
	 EndIf	
 Next

 For nForDesp := 1 to len(aDesp)
 	DbSelectArea(cAliasDel)
 	DbSetOrder(1)
 	If DbSeek(xFilial(cAliasDel) + GE0->GE0_NUMEXT + aDesp[nForDesp] + "1")
 		RecLock(cAliasDel, .F., .T.)
 		DBDelete()
 		MsUnlock()
 	EndIf
 Next

 DbSelectArea(cAliasOld)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DssRec บ Autor ณ Cibele Peria       บ Data ณ  23/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Desassocia recursos do extrato                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DssRec(cAlias, cNumRec) //, nIndice)
 Local cAliasOld := Alias()
 Local cPref     := cAlias + "->" + PrefixoCpo(cAlias)
 Local aDespRec := {}, nForRec := 0

 DbSelectArea(cAlias)
 DbSetOrder(6)       //FILIAL+NREXTM+NRRECO
 DbSeek(xFilial(cAlias) + GE0->GE0_NUMEXT + cNumRec)
 While !Eof() .and. &(cPref + "_FILIAL") == xFilial(cAlias) .and. &(cPref + "_NREXTC") == GE0->GE0_NUMEXT .and. &(cPref + "_NRRECO") == cNumRec
 	aAdd(aDespRec, {&(cPref + "_SEQDES"), RecNo()} )
 	DbSkip()
 End
 If len(aDespRec) == 0
  DbSelectArea(cAliasOld)
  Return()
 Endif 

 DbSelectArea(cAlias)
 DbSetOrder(1)
 For nForRec := 1 to len(aDespRec)
 	If DbSeek(xFilial(cAlias) + GE0->GE0_NUMEXT + aDespRec[nForRec, 1] + "1")
 		RecLock(cAlias, .F., .T.)
 		DBDelete()
 		MsUnlock()
 	EndIf
 Next
                                     
 DbSelectArea(cAlias)
 DbSetOrder(4) //FILIAL+NUMREC+STATUS
 DbSeek(xFilial(cAlias) + cNumRec + "7")
 While !Eof() .and. &(cPref + "_FILIAL") == xFilial(cAlias) .and. &(cPref + "_NUMREC") == cNumRec .and. &(cPref + "_STATUS") == "7"
  RecLock(cAlias, .F.)
  	&(cPref + "_STATUS") := "3"
   &(cPref + "_DATSTA") := dDataBase
   &(cPref + "_HORSTA") := Time()
   &(cPref + "_ULTREG") := "2" //Sim
  	&(cPref + "_LOGARQ") := HS_LogArq()
  MsUnLock()
  
  DbSelectArea(cAlias)
  DbSkip()
 End
  
 DbSelectArea(cAliasOld)
Return(.T.)

/* ======================================================================================================= */
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_M38Det บ Autor ณ Cibele Peria       บ Data ณ 15/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑ	ฑบDescricao ณ Detalhamento das despesas                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Det(cAlias, nReg, nOpc)
 Local nOpcA := 0, nGDOpc := GD_UPDATE
 Local aButtons   := {}
 Local bFS_Pagar  := "", bKeyF4
 Local bFS_PagarT := "", bKeyF5
 Local bFS_Glosar := "", bKeyF6
 Local bFS_Pesq   := "", bKeyF11
 Local lRet       := .T.
 
 Local aSize      := {}, aObjects := {}, aInfo := {}, aPFol := {}
 Local cSQL       := ""
 Local nForT      := 0
 Local aLegGCZ    := {{"TMPGCZ->GCZ_NREXTC == '" + GE0->GE0_NUMEXT + "'", "BR_AZUL"}, ; //Guias
                      {"TMPGCZ->GCZ_NREXTC <> '" + GE0->GE0_NUMEXT + "'", "BR_AMARELO" }} //Recurso
 Local cCposGCZ   := "GCZ_NRSEQG/GCZ_NREXTC/GCZ_REGATE/GCZ_NOME  /GCZ_NRSEQG/GCZ_NRGUIA/GCZ_NRFATU/GCZ_DATFAT/GCZ_REGGER/GCZ_STATUS/GCZ_MATRIC/GCZ_VLGUIA/" + ;
                     "GCZ_VALPAG/GCZ_VALGLO/GCZ_VLPAGM/GCZ_VLGLOM/GCZ_VLPAGT/GCZ_VLGLOT/GCZ_VLPAGP/GCZ_VLGLOP/" + ;
                     "GCZ_VALREC/GCZ_VALPER/GCZ_VLRECM/GCZ_VLPERM/GCZ_VLRECT/GCZ_VLPERT/GCZ_VLRECP/GCZ_VLPERP/"

 Private aArqDesp := {"GF5", "GF6", "GF7"}
 Private oGCZ, aCGCZ := {}, aHGCZ := {}, nUGCZ := 0, nLenGCZ := 0
 Private oGF5, aCGF5 := {}, aHGF5 := {}, nUGF5 := 0, nLenGF5 := 0
 Private oGF6, aCGF6 := {}, aHGF6 := {}, nUGF6 := 0, nLenGF6 := 0
 Private oGF7, aCGF7 := {}, aHGF7 := {}, nUGF7 := 0, nLenGF7 := 0

 Private oDlg, oCBox, lCBoxA := .F., oNumExt, oFolder
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ As Variaveix nG_, lG, cG... sao variaveis da guia posicionada ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Private aG_Guias  := {}   //Contem as guias associadas ao extrato. 
 Private cG_NrSeqG := ""   //Vai conter o codigo da guia posicionada
 Private lG_Guia   := .F.  //Indica se a guia eh de conta normal (.T.) ou de recurso (.F.)
 Private lG_Tmp    := .F.  //Indica se as despesas da guia ja foram atualizadas nos arquivos temporarios
 
 Private nD_SeqDes := 0 //Variaveis genericas de posicionamento das DESPESAS
 Private nD_CodDes := 0
 Private nD_DDespe := 0 
 Private nD_ValApr := 0
 Private nD_ValPag := 0
 Private nD_ValGlo := 0
 Private nD_ValRec := 0
 Private nD_ValPer := 0
 Private nD_CdMGlo := 0
 Private nD_DsMGlo := 0
 Private nD_Status := 0
 Private nD_NrExtM := 0 
 Private nD_NrReco := 0
 Private nD_QtDDet := 0
 Private nD_VlTDes := 0
  
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Variaveis de posicionamento da Getdados da GCZ     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Private nCZ_NrSeqG := 0
 Private nCZ_ValPag := 0
 Private nCZ_ValGlo := 0
 Private nCZ_VlPagM := 0
 Private nCZ_VlGloM := 0
 Private nCZ_VlPagT := 0
 Private nCZ_VlGloT := 0
 Private nCZ_VlPagP := 0
 Private nCZ_VlGloP := 0
 Private nCZ_ValRec := 0
 Private nCZ_ValPer := 0
 Private nCZ_VlRecM := 0
 Private nCZ_VlPerM := 0
 Private nCZ_VlRecT := 0
 Private nCZ_VlPerT := 0
 Private nCZ_VlRecP := 0
 Private nCZ_VlPerP := 0
 Private nCZ_Status := 0
 Private nCZ_NrExtC := 0
 Private nCZ_VlGuia := 0
  
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Variaveis de posicionamento das despesas           ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Private nF5_SeqDes := 0, nF6_SeqDes := 0, nF7_SeqDes := 0
 Private nF5_CodDes := 0, nF6_CodDes := 0, nF7_CodDes := 0
 Private nF5_DDespe := 0, nF6_DDespe := 0, nF7_DDespe := 0
 Private nF5_ValApr := 0, nF6_ValApr := 0, nF7_ValApr := 0
 Private nF5_ValPag := 0, nF6_ValPag := 0, nF7_ValPag := 0
 Private nF5_ValGlo := 0, nF6_ValGlo := 0, nF7_ValGlo := 0
 Private nF5_ValRec := 0, nF6_ValRec := 0, nF7_ValRec := 0
 Private nF5_ValPer := 0, nF6_ValPer := 0, nF7_ValPer := 0
 Private nF5_CdMGlo := 0, nF6_CdMGlo := 0, nF7_CdMGlo := 0
 Private nF5_DsMGlo := 0, nF6_DsMGlo := 0, nF7_DsMGLo := 0
 Private nF5_NrReco := 0, nF6_NrReco := 0, nF7_NrReco := 0
 Private nF5_Status := 0, nF6_Status := 0, nF7_Status := 0   
 Private nF5_NrExtM := 0, nF6_NrExtM := 0, nF7_NrExtM := 0
 Private nF5_QtDDet := 0, nF5_VlTDes := 0
 Private nF6_QtDDet := 0, nF6_VlTDes := 0
 Private nF7_QtDDet := 0, nF7_VlTDes := 0

 Private aHDes := {}
 Private nPosFol_Ant := 0

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Selecao das guias relacionadas ao extrato         ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If Empty(cCond := FS_InicGui()) //Seleciona guias das despesas do extrato (guias e recursos) e atualiza aGuiasRet
  DbSelectArea("GF0REC")
  DbCloseArea()
 	HS_MsgInf(STR0043,STR0065,STR0038) //"Nenhuma guia de despesa ou recurso foi associado ao extrato"
 	Return()
 Endif
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montagem dos dados das guias do extrato - GCZ     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cChave := GE0->GE0_NUMEXT
 
 DbSelectArea("GCZ")
 nLenGCZ := HS_BDados("GCZ", @aHGCZ, @aCGCZ, @nUGCZ, 5, cChave, cCond,, ;
                      "GCZ_IDMARC", ;
                      cCposGCZ,,,,,,.T., aLegGCZ)
 nCZ_NrSeqG := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_NRSEQG"})
 nCZ_ValPag := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VALPAG"})
 nCZ_ValGlo := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VALGLO"})
 nCZ_VlPagM := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLPAGM"})
 nCZ_VlGloM := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLGLOM"})
 nCZ_VlPagT := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLPAGT"})
 nCZ_VlGloT := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLGLOT"})
 nCZ_VlPagP := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLPAGP"})
 nCZ_VlGloP := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLGLOP"})
 nCZ_ValRec := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VALREC"})
 nCZ_ValPer := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VALPER"})
 nCZ_VlRecM := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLRECM"})
 nCZ_VlPerM := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLPERM"})
 nCZ_VlRecT := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLRECT"})
 nCZ_VlPerT := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLPERT"})
 nCZ_VlRecP := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLRECP"})
 nCZ_VlPerP := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLPERP"})
 nCZ_Status := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_STATUS"})
 nCZ_NrExtC := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_NREXTC"})
 nCZ_VlGuia := aScan(aHGCZ, {| aVet | aVet[2] == "GCZ_VLGUIA"})

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Geracao dos dados das despesass                   ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 FS_MntDesp(1, .T.)
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Inclusao do botao para detalhar despesa como paga ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 bFS_Pagar  := {||FS_PagGlo(oGCZ:nAt, "P")}
 bFS_PagarT := {||FS_PagarT(aArqDesp)}
	bFS_Glosar := {||FS_PagGlo(oGCZ:nAt, "G")}
 bFS_Pesq   := {||,FS_M38Pesq("T", 1, aHGCZ, aCGCZ, oGCZ) }
 
 Aadd(aButtons	, {'EDIT',{||Eval(bFS_Pagar)},STR0041}) //"Pagar Conta"
 Aadd(aButtons	, {'AUTOM',{||Eval(bFS_PagarT)},STR0042}) //"Pagar Todos"
 Aadd(aButtons	, {'PARAMETROS',{||Eval(bFS_Glosar)},STR0097	}) //"Glosar Conta"
 Aadd(aButtons	, {'S4WB011N',{||Eval(bFS_Pesq)},STR0001}) //"Pesquisar"
 
 bKeyF4  :=  SetKey( VK_F4, { || Eval(bFS_Pagar)} )
 bKeyF5  :=  SetKey( VK_F5, { || Eval(bFS_PagarT)} )
 bKeyF6  :=  SetKey( VK_F6, { || Eval(bFS_Glosar)} )
 bKeyF11 :=  SetKey( VK_F11, { || Eval(bFS_Pesq)} )

 aSize := MsAdvSize(.T.)
 aObjects := {}
 AAdd( aObjects, { 100, 050, .T., .T., .T. } )
 AAdd( aObjects, { 100, 050, .T., .T., .T. } )
 
 aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPFol := MsObjSize(aInfo, aObjects)
 cTitulo := STR0014 + GE0->GE0_NUMEXT + " " + AllTrim(Posicione("GA9",1,xFilial("GA9")+GE0->GE0_CODCON, "GA9_NOME" )) //"Extrato "

 nOpcA     := 0
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(cTitulo) From aSize[7], 000 to aSize[6], aSize[5]	Of oMainWnd Pixel
 	oGCZ := MsNewGetDados():New(000, 000, 105, 335, nGDOpc, , , ,{"GCZ_VALPAG", "GCZ_VALGLO", "GCZ_VLPAGM", "GCZ_VLGLOM", "GCZ_VLPAGT", "GCZ_VLGLOT"}, , Len(aCGCZ), , , , oDlg, aHGCZ, aCGCZ)
 	oGCZ:oBrowse:Align := CONTROL_ALIGN_TOP
 	oGCZ:bLinhaOK      := {|| HS_TOKDes()}
 	oGCZ:bChange       := {|| FS_MntDesp(oGCZ:nAt)}

  @ aPFol[2, 1], aPFol[2, 2] FOLDER oFolder SIZE aPFol[2, 3], aPFol[2, 4]  OF oDlg PIXEL PROMPTS STR0044, STR0045, STR0032 //"Materiais/Medicamentos"###"Taxas/Diarias"###"Procedimentos"
  oFolder:Align      := CONTROL_ALIGN_ALLCLIENT

  oGF5 := MsNewGetDados():New(000, 000, 119, 335, nGDOpc,,,,{"GF5_VALPAG", "GF5_VALGLO", "GF5_VALREC", "GF5_VALPER", "GF5_CDMGLO"}, , len(aCGF5), , , , oFolder:aDialogs[1], aHGF5, aCGF5)
  oGF5:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT  
  oGF5:bLinhaOK := {|| HS_LOKDes(1) }

  oGF6 := MsNewGetDados():New(000, 000, 119, 335, nGDOpc,,,,{"GF6_VALPAG", "GF6_VALGLO", "GF6_VALREC", "GF6_VALPER", "GF6_CDMGLO"}, , len(aCGF6), , , , oFolder:aDialogs[2], aHGF6, aCGF6)
  oGF6:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT  
  oGF6:bLinhaOK      := {|| HS_LOKDes(2) }
 
  oGF7 := MsNewGetDados():New(000, 000, 119, 335, nGDOpc,,,,{"GF7_VALPAG", "GF7_VALGLO", "GF7_VALREC", "GF7_VALPER", "GF7_CDMGLO"}, , len(aCGF7), , , , oFolder:aDialogs[3], aHGF7, aCGF7)
  oGF7:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT  
  oGF7:bLinhaOK      := {|| HS_LOKDes(3) }
  
  FS_CarVarG(1)
  oFolder:nOption := IIf(nLenGF5==0, IIf(nLenGF6==0, 3, 2), 1)
  oFolder:Refresh()
  FS_CarVarD(aArqDesp[oFolder:nOption])  
                                       
  nPosGui_Ant := oGCZ:nAt
  nPosFol_Ant := oFolder:nOption

// ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIF(HS_LOKDes(1) .and. HS_LOKDes(2) .and. HS_LOKDes(3), oDlg:End(), nOpcA == 0)}, ;
//                                                  {|| nOpcA := 0, oDlg:End()},,aButtons)
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIF(HS_TOKDes(), oDlg:End(), nOpcA == 0)}, ;
                                                  {|| nOpcA := 0, oDlg:End()},,aButtons)

 HS_DtvFilt("GCZ")
 SetKey(VK_F4, bKeyF4)
 SetKey(VK_F5, bKeyF5)
 SetKey(VK_F6, bKeyF6)
 SetKey(VK_F11, bKeyF11)

 If nOpcA == 1
 	FS_Dtalhar()
 Endif

 DbSelectArea("GF5TMP")
 DbCloseArea()
 fErase("GF5TMP")
 DbSelectArea("GF6TMP")
 DbCloseArea()
 fErase("GF6TMP")
 DbSelectArea("GF7TMP")
 DbCloseArea()
 fErase("GF7TMP")
 DbSelectArea("GF0REC")
 DbCloseArea()
 fErase("GF0REC")

Return()
                           
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_InicGuiบ Autor ณ Cibele Peria       บ Data ณ 21/07/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Seleciona todas os codigos das guias (de fatura e de recur-บฑฑ
ฑฑบ          ณ so), relacionados ao extrato.                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_InicGui()
 Local cAlias    := ""
 Local cSQL      := ""
 Local nForArq   := 0
 Local cCond     := ""
 Local aCampos   := {}
 Local cTabRec   := ""
 Local cAliasRec := ""
 Local cInd1     := ""
 Local cPref     := ""
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Cria arquivo temporario dos recursos do extrato ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 aAdd(aCampos, {"NUMREC", "C", LEN(GF0->GF0_NUMREC), 0} )
 aAdd(aCampos, {"VLRECU", "N", 10, 4} )
 aAdd(aCampos, {"VALREC", "N", 10, 4} )
 aAdd(aCampos, {"VALPER", "N", 10, 4} )
 aAdd(aCampos, {"VLRECM", "N", 10, 4} )
 aAdd(aCampos, {"VLPERM", "N", 10, 4} )
 aAdd(aCampos, {"VLRECT", "N", 10, 4} )
 aAdd(aCampos, {"VLPERT", "N", 10, 4} )
 aAdd(aCampos, {"VLRECP", "N", 10, 4} )
 aAdd(aCampos, {"VLPERP", "N", 10, 4} )
 aAdd(aCampos, {"STATUS", "C", 10, 0} )
 aAdd(aCampos, {"RECNO", "N", 9, 0} )
 cTabRec   := CriaTrab(aCampos, .T.)
 cAliasRec := "GF0REC"
 
 cInd1   := CriaTrab(Nil , .F.)
 DbUseArea(.T., "DBFCDX", cTabRec, cAliasRec, .F., .F.)
 DbCreateIndex(cInd1, "NUMREC", {|| NUMREC})
 DbSelectArea(cAliasRec)
 DbCloseArea()
 
 DbUseArea(.T., "DBFCDX", cTabRec, cAliasRec, .T., .F.)
 DbSetIndex(cInd1)
 DbSetOrder(1)
 
 cSQL := "SELECT GF0_NUMREC, GF0_VLRECU, GF0_VALREC, GF0_VALPER, GF0_VLRECM, GF0_VLPERM, "
 cSQL += "GF0_VLRECT, GF0_VLPERT, GF0_VLRECP, GF0_VLPERP, GF0_STATUS, R_E_C_N_O_ AS GF0_RECNO "
 cSQL += "FROM " + RetSQLName("GF0") + " "
 cSQL += "WHERE GF0_FILIAL = '" + xFilial(cAlias) + "' AND D_E_L_E_T_ <> '*' "
 cSQL += "AND GF0_NREXTC = '" + GE0->GE0_NUMEXT + "'"
 TCQUERY cSQL NEW ALIAS "REC"
 DbSelectArea("REC")
 DbGoTop() 
 While !Eof()
  DbSelectArea("GF0REC")
  DbGoto(REC->GF0_RECNO)
  RecLock("GF0REC", .T.)
   GF0REC->NUMREC := REC->GF0_NUMREC
   GF0REC->VLRECU := REC->GF0_VLRECU
   GF0REC->VALREC := REC->GF0_VALREC
   GF0REC->VALPER := REC->GF0_VALPER
   GF0REC->VLRECM := REC->GF0_VLRECM
   GF0REC->VLPERM := REC->GF0_VLPERM
   GF0REC->VLRECT := REC->GF0_VLRECT
   GF0REC->VLPERT := REC->GF0_VLPERT
   GF0REC->VLRECP := REC->GF0_VLRECP
   GF0REC->VLPERP := REC->GF0_VLPERP
   GF0REC->STATUS := REC->GF0_STATUS
   GF0REC->RECNO  := REC->GF0_RECNO
  MsUnlock()
  
  DbSelectArea("REC")
  DbSkip()
 End
 DbSelectArea("REC")
 DbCloseArea()
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Carrega as guias envolvidas (de guias normais e de recurso), envolvidas no extrato ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cSQL  := "SELECT DISTINCT GCZ_NRSEQG NRSEQG, GCZ_NREXTC NREXTC "
 cSQL  += "FROM " + RetSQLName("GCZ") + " "
 cSQL  += "WHERE GCZ_FILIAL = '" + xFilial("GCZ") + "' AND D_E_L_E_T_ <> '*' AND "
 
 cCond := "GCZ_NRSEQG IN ("
 For nForArq := 1 to Len(aArqDesp)
  cAlias := aArqDesp[nForArq]
  cPref  := PrefixoCpo(cAlias)
  cCond  += "SELECT DISTINCT " + cPref + "_NRSEQG "
  cCond  += "FROM " + RetSQLName(cAlias) + " "
  cCond  += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND D_E_L_E_T_ <> '*' "  
  cCond  += "AND " + cPref + "_NREXTC = '" + GE0->GE0_NUMEXT + "'"
  cCond  += IIF(nForArq < Len(aArqDesp), " UNION ", ")")
 Next nForArq
 cSQL += cCond
 TCQUERY cSQL NEW ALIAS "GUI"
 DbSelectArea("GUI")
 DbGoTop()
 If Eof()
  cCond := ""
 Endif

 While !Eof()
  If aScan(aG_Guias, {| aVet | aVet[1] == GUI->NRSEQG}) == 0
   aAdd(aG_Guias, {GUI->NRSEQG, ;                                  //1-Numero da guia
                   IIF(GUI->NREXTC==GE0->GE0_NUMEXT, .T., .F.), ; //2-Indica se trata-se de uma guia ou de um recurso
                   .F., ;                                         //3-Indice se ja gravou despesas da guia nos arquivos temporarios 
                   {0, 0, 0}, ;                                    //4-Vai conter os valores das despesas dos grupos, respctivamente GF5/6/7
                   {0, 0, 0} })                                    //5-Vai conter a quantidade de despesas detalhadas por grupo
                   
  Endif
   
  DbSkip()
 End

 DbCloseArea()
Return(cCond)
              
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_CriaTmpบ Autor ณ Cibele Peria       บ Data ณ 21/07/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processa as inicializacoes necessarias das despesas        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_CriaTmp(cAlias)
 Local aHDes     := {}
 Local aCampos   := {}
 Local nForAH    := 0
 Local cAliasTmp := ""
 Local cTabela   := ""
 Local cInd1     := ""
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Cria arquivo temporario da despesa              ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 //aHeader[nForAH, 2]  -> X3_CAMPO
 //aHeader[nForAH, 8]  -> X3_TIPO
 //aHeader[nForAH, 4]  -> X3_TAMANHO
 //aHeader[nForAH, 5]  -> X3_DECIMAL
 //aHeader[nForAH, 10] -> X3_CONTEXTO
                     
 aHDes := aClone(&("aH"+cAlias))
 aCampos   := {}
 aAdd(aCampos, {"NRSEQG", "C", LEN(GCZ->GCZ_NRSEQG), 0} )
  For nForAH := 1 to len(aHDes)
 	aAdd(aCampos, {StrTran(aHDes[nForAH, 2], PrefixoCpo(cAlias) + "_", ""), ;
 	               aHDes[nForAH, 8], ; 
 	               aHDes[nForAH, 4], ;
 	               aHDes[nForAH, 5]})
 Next nForAH

 cTabela   := CriaTrab(aCampos, .T.)
 cAliasTmp := cAlias + "TMP"

 cInd1   := CriaTrab(Nil , .F.)
 DbUseArea(.T., "DBFCDX", cTabela, cAliasTmp, .F., .F.)
 DbCreateIndex(cInd1, "NRSEQG+SEQDES", {|| NRSEQG+SEQDES})
 DbSelectArea(cAliasTmp)
 DbCloseArea()

 DbUseArea(.T., "DBFCDX", cTabela, cAliasTmp, .T., .F.)
 DbSetIndex(cInd1)
 DbSetOrder(1)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_CarVarGบ Autor ณ Cibele Peria       บ Data ณ 22/07/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega variaveis genericas da guia                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_CarVarG(nGuia)
 Local nPosGui := 0
 
//==> Ocorrencias do array aG_Guias:
//    1-Numero da guia
//    2-Indica se trata-se de uma guia ou de um recurso
//    3-Indice se ja gravou despesas da guia nos arquivos temporarios 
//    4-Vai conter os valores das despesas dos grupos, respctivamente GF5/6/7 {0, 0, 0}
//    5-Vai conter a quantidade de despesas detalhadas por grupo {0, 0, 0}
   
 cG_NrSeqG := IIF(Empty(nGuia), cG_NrSeqG, aCGCZ[nGuia, nCZ_NRSEQG])
 nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == cG_NrSeqG})
 
 lG_Guia   := aG_Guias[nPosGui, 2]
 
 lG_Tmp    := aG_Guias[nPosGui, 3]
 
 nF5_VlTDes := aG_Guias[nPosGui, 4, 1]
 nF6_VlTDes := aG_Guias[nPosGui, 4, 2]
 nF7_VlTDes := aG_Guias[nPosGui, 4, 3]

 nF5_QtDDet := aG_Guias[nPosGui, 5, 1]
 nF6_QtDDet := aG_Guias[nPosGui, 5, 2]
 nF7_QtDDet := aG_Guias[nPosGui, 5, 3]  
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_CarVarDบ Autor ณ Cibele Peria       บ Data ณ 09/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega variaveis genericas da despesa selecionada         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_CarVarD(cAlias)
 Local cPrefVar := "n"+Substr(cAlias, 2)

 If &(cPrefVar+"_SeqDes") == 0
  &(cPrefVar+"_SeqDes") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_SEQDES" })
  &(cPrefVar+"_CodDes") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_CODDES" })
  &(cPrefVar+"_DDespe") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_DDESPE" })
  &(cPrefVar+"_ValApr") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_VALAPR" })
  &(cPrefVar+"_ValPag") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_VALPAG" })
  &(cPrefVar+"_ValGlo") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_VALGLO" })
  &(cPrefVar+"_ValRec") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_VALREC" })
  &(cPrefVar+"_ValPer") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_VALPER" })
  &(cPrefVar+"_CdMGlo") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_CDMGLO" })
  &(cPrefVar+"_DsMGlo") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_DSMGLO" })
  &(cPrefVar+"_Status") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_STATUS" })  
  &(cPrefVar+"_NrExtM") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_NREXTM" })
  &(cPrefVar+"_NrReco") := aScan(&("aH"+cAlias), {| aVet | aVet[2] == cAlias+"_NRRECO" })  
 Endif
                          
 nD_SeqDes := &(cPrefVar+"_SeqDes")
 nD_CodDes := &(cPrefVar+"_CodDes") 
 nD_DDespe := &(cPrefVar+"_DDespe")
 nD_ValApr := &(cPrefVar+"_ValApr")
 nD_ValPag := &(cPrefVar+"_ValPag")
 nD_ValGlo := &(cPrefVar+"_ValGlo")
 nD_ValRec := &(cPrefVar+"_ValRec")
 nD_ValPer := &(cPrefVar+"_ValPer")
 nD_CdMGlo := &(cPrefVar+"_CdMGlo")
 nD_DsMGlo := &(cPrefVar+"_DsMGlo")
 nD_Status := &(cPrefVar+"_Status")
 nD_NrExtM := &(cPrefVar+"_NrExtM")
 nD_NrReco := &(cPrefVar+"_NrReco")
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_MntDespบ Autor ณ Cibele Peria       บ Data ณ 27/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta as Despesas da conta informada posicionada           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_MntDesp(nGuia, lCriaTmp, lFac)
 Local cAliasOld := Alias()
 Local cAlias    := ""
 Local nForArq   := 0
 Local nPosGui   := 0
 Local aHTmp     := {}
 Local aCTmp     := {}
 Local nUTmp     := 0
                                           
 Default lCriaTmp := .F.
 Default lFac     := .F. //Botao de facilitadores
                         
 If lG_Tmp .and. !lFac
  FS_AtuTemp()
 Endif 
 
 FS_CarVarG(nGuia)
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Atualiza no arquivo temporario os valores VALPAG e VALGLO do browse ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nForArq := 1 to len(aArqDesp)
  
  cAlias  := aArqDesp[nForArq]
  nLen := FS_CarrDes(nGuia, cAlias, @aHTmp, @aCTmp, @nUTmp, lCriaTmp)

  nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == cG_NrSeqG})

	 If oGF5 # Nil
  	&("o"+cAlias):SetArray(aCTmp)
  	&("o"+cAlias):oBrowse:Refresh()
  	oFolder:aDialogs[nForArq]:lActive := IIf(nLen == 0, .F., .T.)
	 Endif	

 Next nForArq		

 If !aG_Guias[nPosGui, 3]
  aG_Guias[nPosGui, 3] := .T.
  aG_Guias[nPosGui, 4, 1] := nF5_VlTDes
  aG_Guias[nPosGui, 4, 2] := nF6_VlTDes
  aG_Guias[nPosGui, 4, 3] := nF7_VlTDes
  aG_Guias[nPosGui, 5, 1] := nF5_QtDDet
  aG_Guias[nPosGui, 5, 2] := nF6_QtDDet
  aG_Guias[nPosGui, 5, 3] := nF7_QtDDet
  lG_Tmp                   := .T.
 Endif 

 If oGF5 # Nil
  oFolder:nOption := IIf(nLenGF5==0, IIf(nLenGF6==0, 3, 2), 1)
  oFolder:Refresh()
  FS_CarVarD(aArqDesp[oFolder:nOption])  
 Endif
 
 DbSelectArea(cAliasOld)
Return()
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_AtuTempบ Autor ณ Cibele Peria       บ Data ณ 27/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza os dados digitados nos browses nos arquivos tmp   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AtuTemp()
 Local cAlias
 Local cAliasTmp
 Local aCDes := {}
 Local nForArq, nForDes, nPosGui 
 
 For nForArq := 1 to len(aArqDesp)
                                          
  cAlias    := aArqDesp[nForArq]
  If &("nLen"+cAlias) == 0
   Loop
  Endif

  cAliasTmp := cAlias + "TMP"
  aCDes    := aClone(&("o"+cAlias):aCols)
  FS_CarVarD(cAlias)
  DbSelectArea(cAliasTmp)
  DbSetOrder(1)
  
  For nForDes := 1 to len(aCDes)
   DbSeek(cG_NrSeqG + aCDes[nForDes, nD_SEQDES])
   
  	If (cAliasTmp)->VALPAG # aCDes[nForDes, nD_ValPag] .or. (cAliasTmp)->VALGLO # aCDes[nForDes, nD_ValGlo] .or. ;
   			(cAliasTmp)->VALREC # aCDes[nForDes, nD_ValRec] .or. (cAliasTmp)->VALPER # aCDes[nForDes, nD_ValPer] .or. ;
  				(cAliasTmp)->CDMGLO # aCDes[nForDes, nD_CdMGlo] .or. (cAliasTmp)->STATUS # acDes[nForDes, nD_Status]
  				Reclock(cAliasTmp, .F.)
   			(cAliasTmp)->VALPAG := aCDes[nForDes, nD_ValPag]
    		(cAliasTmp)->VALGLO := aCDes[nForDes, nD_ValGlo] 
   			(cAliasTmp)->VALREC := aCDes[nForDes, nD_ValRec] 
   			(cAliasTmp)->VALPER := aCDes[nForDes, nD_ValPer]
   			(cAliasTmp)->CDMGLO := aCDes[nForDes, nD_CdMGlo]
   			(cAliasTmp)->STATUS := aCDes[nForDes, nD_Status]
  				MsUnlock()
  	Endif
   
  Next nForDes
 Next nForArq
                
 nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == cG_NrSeqG})
 If !aG_Guias[nPosGui, 3]
  aG_Guias[nPosGui, 3] := .T. //Indica que a guia ja foi carregada uma vez e as despesas gravadas nos temporarios
 Endif 
 aG_Guias[nPosGui, 4, 1] := nF5_VlTDes
 aG_Guias[nPosGui, 4, 2] := nF6_VlTDes
 aG_Guias[nPosGui, 4, 3] := nF7_VlTDes

 aG_Guias[nPosGui, 5, 1] := nF5_QtDDet
 aG_Guias[nPosGui, 5, 2] := nF6_QtDDet
 aG_Guias[nPosGui, 5, 3] := nF7_QtDDet

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_CarrDesบ Autor ณ Cibele Peria       บ Data ณ 07/07/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega as despesas da conta, ainda nao carregada no ar -  บฑฑ
ฑฑบ          ณ quivo temporario                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_CarrDes(nGuia, cAlias, aHTmp, aCTmp, nUTmp, lCriaTmp)
 Local cChave   := ""
 Local cCond    := ""
 Local nInd     := 0
 Local cPref    := ""
 Local nForAH   := 0
 Local nForAC   := 0 
 Local nLen     := 0
 Local cPrefVar := "n"+Substr(cAlias, 2) 
 Local nPosGui  := aScan(aG_Guias, {| aVet | aVet[1] == cG_NrSeqG}) 
 
 Default lCriaTmp := .F.

 cPref   := cAlias + "->" + PrefixoCpo(cAlias)
 aHTmp   := {}
 aCTmp   := {} 
 nUTmp   := 0  
      
 nD_QtDDet := 0
 nD_VlTDes := 0

	If lG_Tmp //Se a guia ja foi carregada nos arquivos temporarios 
  aHTmp  := aClone(&("aH"+cAlias))
  nUTmp  := &("nU"+cAlias)

		cChave := cG_NrSeqG
		cCond  := cAlias + "TMP->NRSEQG == '" + cG_NrSeqG + "'"
		
		FS_CarVarD(cAlias)
	
	 DbSelectArea(cAlias + "TMP")
	 DbSetOrder(1)
	 DbSeek(cChave)
	 While !Eof() .and. &(cCond)
		                        
		 nLen += 1
		 
		 aAdd(aCTmp, Array(len(aHTmp)+1))
		
		 For nForAH := 1 to len(aHTmp)
	  	cCampo := PrefixoCpo(cAlias) + "TMP->" + StrTran(aHTmp[nForAH, 2], PrefixoCpo(cAlias) + "_", "")
		 	aCTmp[len(aCTmp), nForAH] := &(cCampo)
		 Next nForAH
		 aCTmp[len(aCTmp), len(aHTmp)+1] := .F.
		 
  If cAlias == "GF5"
   nD_VlTDes := aG_Guias[nPosGui, 4, 1]
   nD_QtDDet := aG_Guias[nPosGui, 5, 1]
  ElseIf cAlias == "GF6" 
   nD_VlTDes := aG_Guias[nPosGui, 4, 2]
   nD_QtDDet := aG_Guias[nPosGui, 5, 2]  
  Else 
   nD_VlTDes := aG_Guias[nPosGui, 4, 3]
   nD_QtDDet := aG_Guias[nPosGui, 5, 3]
  Endif 

	 DbSkip()
	 End
	 
 	&("aC"   + cAlias) := aClone(aCTmp)
		&("aH"   + cAlias) := aClone(aHTmp)
		&("nU"   + cAlias) := nUTmp
		&("nLen" + cAlias) := nLen
		
 Else                      
  aHTmp     := {}
  nUTmp     := 0

 	cChave   := GE0->GE0_NUMEXT + cG_NrSeqG
  cCond    := cPref + "_NREXTC == '" + GE0->GE0_NUMEXT + "' .and. " + cPref + "_NRSEQG == '" + cG_NrSeqG + "'"
 	
  nLen := HS_BDados(cAlias, @aHTmp, @aCTmp, @nUTmp, 3, cChave, cCond, , ,STRTRAN(cCposDet, "/_", "/" + PrefixoCpo(cAlias) + "_"), /*cElimina*/, , .F., , , .T.)
 	&("aC"   + cAlias) := aClone(aCTmp)
		&("aH"   + cAlias) := aClone(aHTmp)
		&("nU"   + cAlias) := nUTmp
		&("nLen" + cAlias) := nLen
		
  If lCriaTmp
   FS_CriaTmp(cAlias)
  Endif
   
  FS_CarVarD(cAlias)
		
	 For nForAC := 1 to len(aCTmp)
	  If lG_Guia
 	 	nD_QtDDet += IIf(aCTmp[nForAC, nD_ValPag] # 0 .Or. aCTmp[nForAC, nD_ValGlo] # 0, 1, 0)
 	 	nD_VlTDes += aCTmp[nForAC, nD_ValApr]
 	 Else	
		 	nD_QtDDet += IIf(aCTmp[nForAC, nD_ValRec] # 0 .Or. aCTmp[nForAC, nD_ValPer] # 0, 1, 0)
		 	nD_VlTDes += aCTmp[nForAC, nD_ValGlo]
	 	Endif
	 	
	 	DbSelectArea(cAlias+"TMP")
	 	RecLock(cAlias+"TMP", .T.)
	 		&(cAlias+"TMP->NRSEQG") := cG_NrSeqG
	 		For nForAH := 1 to len(aHTmp)
	 			cCampo := SUBSTR(aHTmp[nForAH, 2], len(PrefixoCpo(cAlias))+2)
	 			&(cAlias+"TMP->" + cCampo) := aCTmp[nForAC, nForAH]
	 		Next nForAH
		 MsUnlock()
	 	
	 Next nForAC 	
	Endif

 &("n"+SUBSTR(cAlias, 2)+"_QtDDet") := nD_QtDDet
 &("n"+SUBSTR(cAlias, 2)+"_VlTDes") := nD_VlTDes

Return(nLen) 		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_VldM38 บ Autor ณ Cibele Peria       บ Data ณ 25/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao dos campos dos itens das despesas      บฑฑ
ฑฑบ          ณ (GF5/ GF6/ GF7)                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_VldM38()
 Local cAliasOld := Alias()
 Local nGuia     := oGCZ:nAt
 Local cAlias    := SUBSTR(ReadVar(), 4, 3)
 Local cReadVar  := SUBSTR(ReadVar(), 8)
 Local oObjDes   := "o" +cAlias
 Local aHDes     := aClone(&("aH"+cAlias))
	Local nDes      := &(oObjDes):oBrowse:nAt
	Local nValor    := 0
	Local lDet_Ant  := .F., lDet_Atu := .F.
	Local nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == cG_NrSeqG})

	nD_QtDDet := &("n"+SUBSTR(cAlias, 2)+"_QtDDet")
 
 If GE0->GE0_STATUS == "2"
  HS_MsgInf(STR0100,STR0065,STR0102) //"Este extrato encontra-se conciliado. Detalhamento nao permitido!",Atencao" //"Validacao dos campos dos itens das despesas"
  Return(.F.)
 Endif

 FS_CarVarD(cAlias)

	If &(oObjDes):aCols[nDes, nD_Status] $ "3"
		HS_MsgInf(STR0050,STR0065,STR0102) //"Esta despesa nao pode ser alterada pois ja se encontra em recurso","Atencao" //"Validacao dos campos dos itens das despesas"
		Return(.F.)
	Endif
	                                     
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Consistencia do Codigo do Motivo de Glosa ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If cReadVar == "CDMGLO"
 	If lG_Guia
 	 nValor := &(oObjDes):aCols[nDes, nD_ValGlo]
 	Else 
   nValor := 	&(oObjDes):aCols[nDes, nD_ValPer]
  Endif 
 	If nValor == 0
 		HS_MsgInf(IIF(lG_Guia, STR0048, STR0055),STR0065,STR0102) //"Nao houve glosa neste item de despesa. Motivo de glosa nao permitido"###//"Nao houve perda neste item de despesa. Motivo de glosa nao permitido","Atencao" //"Validacao dos campos dos itens das despesas"
 		Return(.F.)
 	Endif
 	DbSelectArea("GDM")
 	DbSetOrder(1)
 	If !DbSeek(xFilial("GDM") + &(ReadVar()) )
 		HS_MsgInf(STR0049,STR0065,STR0102) //"Codigo informado invalido ou nao cadastrado","Atencao" //"Validacao dos campos dos itens das despesas"
 		Return(.F.)
 	Endif
 	&(oObjDes):aCols[nDes, nD_DsMGlo] := GDM->GDM_DESC
 	If GDM->GDM_TIPO == "1"
 		&(oObjDes):aCols[nDes, nD_Status] := "2"  //Disponivel para recurso
 	Else
 		&(oObjDes):aCols[nDes, nD_Status] := "4"  //Liquidado
 	Endif
 	
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Consistencia do digitacao das guias - VALPAG e VALGLO ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 ElseIf cReadVar $ "VALPAG/VALGLO"
 	If &(ReadVar()) < 0 .or. &(ReadVar()) > &(oObjDes):aCols[nDes, nD_ValApr]
	 		HS_MsgInf(STR0051,STR0065,STR0102) //"Valor invalido","Atencao" //"Validacao dos campos dos itens das despesas"
	 		Return(.F.)
	 	Endif
	 	
 	If FS_VldTGru(nGuia, cAlias)  //Verifica se ja houve totalizacao por total da conta ou por total do grupo de despesa
 		HS_MsgInf(STR0052,STR0065,STR0102) //"Os valores recebimento/glosa para esta conta ja foram informados por totalizacao. Detalhamento nao permitido.","Atencao" //"Validacao dos campos dos itens das despesas"
 		Return(.F.)
 	Endif
	 	
	 lDet_Ant := IIF(&(oObjDes):aCols[nDes, nD_ValPag] == 0 .and. &(oObjDes):aCols[nDes, nD_ValGlo] == 0, .F., .T.)
	 &(oObjDes):aCols[nDes, nD_CdMGlo] := Space(aHDes[nD_CdMGlo, 4])
	 &(oObjDes):aCols[nDes, nD_DsMGlo] := Space(aHDes[nD_DsMGlo, 4])
	 
 	If &(ReadVar()) == 0
	 	nDifPag := &(oObjDes):aCols[nDes, nD_ValPag] * -1
	 	nDifGlo := &(oObjDes):aCols[nDes, nD_ValGlo] * -1
	 
	 ElseIf cReadVar == "VALPAG"
	 	If &(ReadVar()) == &(oObjDes):aCols[nDes, nD_ValPag] //Se nao houve alteracao
	 		Return(.T.)
	 	Endif
 		nDifPag := &(ReadVar()) - &(oObjDes):aCols[nDes, nD_ValPag]
 		nDifGlo := &(oObjDes):aCols[nDes, nD_ValApr] - &(ReadVar()) -  &(oObjDes):aCols[nDes, nD_ValGlo]
	 		
	 ElseIf cReadVar == "VALGLO"
	 	If &(ReadVar()) == &(oObjDes):aCols[nDes, nD_ValGlo]
	 		Return(.T.)
	 	Endif
 		nDifGlo := &(ReadVar()) - &(oObjDes):aCols[nDes, nD_ValGlo]
			nDifPag := &(oObjDes):aCols[nDes, nD_ValApr] - &(ReadVar()) -  &(oObjDes):aCols[nDes, nD_ValPag]
		Endif
	 	
 	&(oObjDes):aCols[nDes, nD_ValPag] := &(oObjDes):aCols[nDes, nD_ValPag] + nDifPag
 	&(oObjDes):aCols[nDes, nD_ValGlo] := &(oObjDes):aCols[nDes, nD_ValGlo] + nDifGlo

	 	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	 	//ณ Tratamento do status do item da despesa ณ
	 	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If &(oObjDes):aCols[nDes, nD_ValPag] == 0 .and. &(oObjDes):aCols[nDes, nD_ValGlo] == 0
			&(oObjDes):aCols[nDes, nD_Status] := "1"  //Associado
		ElseIf &(oObjDes):aCols[nDes, nD_ValGlo] == 0
			&(oObjDes):aCols[nDes, nD_Status] := "5"  //Quitado
		Endif
		FS_AcumDes(nGuia, cAlias, nDifPag, nDifGlo)
	 
	 lDet_Atu := IIF(&(oObjDes):aCols[nDes, nD_ValPag] == 0 .and. &(oObjDes):aCols[nDes, nD_ValGlo] == 0, .F., .T.)

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Consistencia do digitacao dos recursos - VALREC e VALPER ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 ElseIf cReadVar $ "VALREC/VALPER"
 	If &(ReadVar()) < 0 .or. &(ReadVar()) > &(oObjDes):aCols[nDes, nD_ValGlo]
 		HS_MsgInf(STR0051,STR0065,STR0102) //"Valor invalido","Atencao" //"Validacao dos campos dos itens das despesas"
 		Return(.F.)
 	Endif
 		
 	lDet_Ant := IIF(&(oObjDes):aCols[nDes, nD_ValRec] == 0 .and. &(oObjDes):aCols[nDes, nD_ValPer] == 0, .F., .T.)
 	&(oObjDes):aCols[nDes, nD_CdMGlo] := Space(aHDes[nD_CdMGlo, 4])
 	&(oObjDes):aCols[nDes, nD_DsMGlo] := Space(aHDes[nD_DsMGlo, 4])

		If &(ReadVar()) == 0
			nDifPag := &(oObjDes):aCols[nDes, nD_ValRec] * -1
			nDifGlo := &(oObjDes):aCols[nDes, nD_ValPer] * -1

	 ElseIf cReadVar == "VALREC"
			If &(ReadVar()) == &(oObjDes):aCols[nDes, nD_ValRec]
				Return(.T.)
			Endif
			nDifPag := &(ReadVar()) - &(oObjDes):aCols[nDes, nD_ValRec]
			nDifGlo := &(oObjDes):aCols[nDes, nD_ValGlo] - &(ReadVar()) - &(oObjDes):aCols[nDes, nD_ValPer]
	 		
  ElseIf cReadVar == "VALPER"
			If &(ReadVar()) == &(oObjDes):aCols[nDes, nD_ValPer]
				Return(.T.)
 		Endif
			nDifGlo := &(ReadVar()) - &(oObjDes):aCols[nDes, nD_ValPer]
			nDifPag := &(oObjDes):aCols[nDes, nD_ValGlo] - &(ReadVar()) - &(oObjDes):aCols[nDes, nD_ValRec]
		
		Endif
	 	
	 &(oObjDes):aCols[nDes, nD_ValRec] := &(oObjDes):aCols[nDes, nD_ValRec] + nDifPag
	 &(oObjDes):aCols[nDes, nD_ValPer] := &(oObjDes):aCols[nDes, nD_ValPer] + nDifGlo

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Tratamento do status do item do recurso ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 	If &(oObjDes):aCols[nDes, nD_ValRec] == 0 .and. &(oObjDes):aCols[nDes, nD_ValPer] == 0
 		&(oObjDes):aCols[nDes, nD_Status] := "1"  //Associado
 	ElseIf &(oObjDes):aCols[nDes, nD_ValPer] == 0
 		&(oObjDes):aCols[nDes, nD_Status] := "5"  //Quitado
 	Endif
 	FS_AcumDes(nGuia, cAlias, nDifPag, nDifGlo, &(oObjDes):aCols[nDes, nD_NrReco])
 		
		lDet_Atu := IIF(&(oObjDes):aCols[nDes, nD_ValRec] == 0 .and. &(oObjDes):aCols[nDes, nD_ValPer] == 0, .F., .T.)

 Endif

 If !lDet_Ant .and. lDet_Atu
 	nD_QtDDet += 1
 ElseIf lDet_Ant .and. !lDet_Atu
 	nD_QtDDet += -1
 Endif
 
 aG_Guias[nPosGui, 5, IIF(cAlias=="GF5", 1, IIF(cAlias=="GF6", 2, 3))] := nD_QtDDet
 &("n"+SUBSTR(cAlias, 2)+"_QtDDet") := nD_QtdDet     
 
 &(oObjDes):oBrowse:Refresh()
 oGCZ:oBrowse:Refresh()

	DbSelectArea(cAliasOld)
	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_LOKDes บ Autor ณ Cibele Peria       บ Data ณ 25/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao das linhas das despesas                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_TOKDes()
 Local lRet    := .T.
 Local cAlias  := ""
 Local aCDes   := {}
 Local nForArq := 0
 Local nForDes := 0

 For nForArq := 1 to len(aArqDesp)
  cAlias := aArqDesp[nForArq]
  aCDes  := aClone(&("o"+cAlias):aCols)
  
  For nForDes := 1 to len(aCDes)
   If !(lRet := HS_LOKDes(nForArq, nForDes, .F.))
    Exit
   Endif 
  Next nForDes

  If !lRet
   If lG_Guia
    cMGlo := STR0056           //"Por favor, informe o motivo da glosa"
   Else
    cMGlo := STR0057           //"Por favor, informe o motivo da perda
   Endif
   cMGlo += " - Aba: "
   If nForArq == 1
    cMGlo += STR0044           //"Materiais/Medicamentos"
   ElseIf nForArq == 2
    cMGlo += STR0045           //"Taxas/Diarias"
   Else
    cMGlo += STR0032           //"Procedimentos"
   Endif
   cMGlo += " - Seq.: " + aCDes[nForDes, &("n"+SUBSTR(cAlias,2)+"_SEQDES")] 
   HS_MsgInf(cMGlo,STR0065,STR0103) //"Atencao" //"Validacao das linhas das despesas"
   Exit
  Endif 
 Next nForArq
 
Return(lRet) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_LOKDes บ Autor ณ Cibele Peria       บ Data ณ 25/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao da linha de despesa                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_LOKDes(nFolder, nPos, lMGlo)
 Local lRet   := .T.
 Local cAlias := aArqDesp[nFolder]
 Local oObj   := "o"+cAlias

 Default nPos   := &("o"+cAlias):oBrowse:nAt
 Default lMGlo  := .T.
 
 If len(&(oObj):aCols) == 0
 	Return(.T.)
 Endif

 If Empty(&(oObj):aCols[nPos, nD_CdMGlo])
  If lG_Guia .and. &(oObj):aCols[nPos, nD_ValGlo] > 0
   If lMGlo
 			HS_MsgInf(STR0056,STR0065) //"Por favor, informe o motivo da glosa","Atencao"
 		Endif	
 		lRet := .F.
  ElseIf !lG_Guia .and. &(oObj):aCols[nPos, nD_ValPer] > 0
   If lMGlo
  		HS_MsgInf(STR0057,STR0065,STR0104) //"Por favor, informe o motivo da perda","Atencao" //"Linha de despesa"
  	Endif	
 		lRet := .F.
  Endif
 Endif	

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_VlM381 บ Autor ณ Cibele Peria       บ Data ณ 25/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos campos da tabela GCZ                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_VlM381()
 Local cAliasOld := Alias()
 Local nGuia     := oGCZ:nAt 
 Local lRet      := .T.
 Local nFor      := 0
 Local cAlias    := ""
 Local cLetra    := ""
 Local nDifPag   := 0, nDifGlo  := 0
 Local nD_Pag    := 0, nD_Glo   := 0

 IF GE0->GE0_STATUS == "2"
  HS_MsgInf(STR0100,STR0065,STR0105) //"Este extrato encontra-se conciliado. Detalhamento nao permitido!","Atencao" //"Validacao dos campos da tabela"
  Return(.F.)
 Endif

 nGuia      := oGCZ:nAt
 If &(ReadVar()) < 0
 	HS_MsgInf(STR0051,STR0065,STR0105) //"Valor invalido","Atencao" //"Validacao dos campos da tabela"
 	Return(.F.)
 Endif
 
 If ReadVar() $ "M->GCZ_VALPAG/M->GCZ_VALGLO"
 	
 	If oGCZ:aCols[nGuia, nCZ_VlPagM] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlPagT] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlPagP] # 0 .or. ;
   		oGCZ:aCols[nGuia, nCZ_VlGloM] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlGloT] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlGloP] # 0
 		HS_MsgInf(STR0058,STR0065,STR0105) //"Esta conta ja foi detalhada ou os valores foram informados por totalizacao do grupo de despesa","Atencao" //"Validacao dos campos da tabela"
 		Return(.F.)
 	Endif
 	
 	If (ReadVar() == "M->GCZ_VALPAG" .and. 	(&(ReadVar()) == oGCZ:aCols[nGuia, nCZ_VlGuia] .or. (ReadVar() == "M->GCZ_VALGLO" .and. &(ReadVar()) == 0)))
 		If !MsgYesNo(STR0059) //"O valor informado encerra a conta por quitacao. Confirma a atualizacao dos itens de despesa como quitados?"
 			Return(.F.)
 		Endif
 	Endif
 	
 	If &(ReadVar()) == 0
 		oGCZ:aCols[nGuia, nCZ_ValPag] := 0
 		oGCZ:aCols[nGuia, nCZ_ValGlo] := 0
 	ElseIf ReadVar() == "M->GCZ_VALPAG"
 		oGCZ:aCols[nGuia, nCZ_ValPag] := M->GCZ_VALPAG
 		oGCZ:aCols[nGuia, nCZ_ValGlo] := oGCZ:aCols[nGuia, nCZ_VlGuia] - M->GCZ_VALPAG
 	Else
 		oGCZ:aCols[nGuia, nCZ_ValGlo] := M->GCZ_VALGLO
 		oGCZ:aCols[nGuia, nCZ_ValPag] := oGCZ:aCols[nGuia, nCZ_VlGuia] - M->GCZ_VALGLO
 	Endif
 	
 	If oGCZ:aCols[nGuia, nCZ_ValPag] == oGCZ:aCols[nGuia, nCZ_VlGuia]
   MsgRun(STR0039,, {|| FS_PgGuia(nGuia) })   //"Atualizando conta(s) como paga(s). Aguarde..."
   If cAlias == "GF5"
  		oGCZ:aCols[nGuia, nCZ_VlPagM] := nF5_VlTDes
  		oGCZ:aCols[nGuia, nCZ_VlGloM] := 0
 		ElseIf cAlias == "GF6"
  		oGCZ:aCols[nGuia, nCZ_VlPagT] := nF6_VlTDes
  		oGCZ:aCols[nGuia, nCZ_VlGloT] := 0
 		ElseIf cAlias == "GF5"
  		oGCZ:aCols[nGuia, nCZ_VlPagP] := nF7_VlTDes
  		oGCZ:aCols[nGuia, nCZ_VlGloP] := 0
 		Endif
 		oGCZ:aCols[nGuia, nCZ_Status] := "7"  //Conta encerrada
 	Else
 	 FS_CarVarD("GF5")
 	 FS_StaDes("GF5", IIF(oGCZ:aCols[nGuia, nCZ_ValPag] == 0 .and. oGCZ:aCols[nGuia, nCZ_ValGlo] == 0, "1", "6"))
 		FS_CarVarD("GF6")
 		FS_StaDes("GF6", IIF(oGCZ:aCols[nGuia, nCZ_ValPag] == 0 .and. oGCZ:aCols[nGuia, nCZ_ValGlo] == 0, "1", "6"))
 		FS_CarVarD("GF7")
 		FS_StaDes("GF7", IIF(oGCZ:aCols[nGuia, nCZ_ValPag] == 0 .and. oGCZ:aCols[nGuia, nCZ_ValGlo] == 0, "1", "6"))
 	Endif
 	
 Else
 	
 	If oGCZ:aCols[nGuia, nCZ_VlPagM] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlPagT] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlPagP] == 0 .and. ;
   		oGCZ:aCols[nGuia, nCZ_VlGloM] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlGloT] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlGloP] == 0 .and. ;
  		(oGCZ:aCols[nGuia, nCZ_ValPag] # 0 .or. oGCZ:aCols[nGuia, nCZ_ValGlo] # 0)
 		HS_MsgInf(STR0060,STR0065,STR0105) //"Os valores desta conta ja foram informados por totalizacao geral.","Atencao" //"Validacao dos campos da tabela"
 		Return(.F.)
 	Endif
 	
 	cLetra := SUBSTR(ReadVar(), len(ReadVar()))
 	If cLetra == "M"      //Materiais e Medicamentos
 		cAlias    := "GF5"
 	ElseIf cLetra == "T"  //Taxas e Diarias
 		cAlias    := "GF6"
 	ElseIf cLetra == "P"  //Procedimentos e Honorarios
 		cAlias    := "GF7"
 	Endif
		nD_QtDDet := &("n"+SUBSTR(cAlias, 2)+"_QtDDet")
		nD_VlTDes := &("n"+SUBSTR(cAlias, 2)+"_VlTDes") 
 	
 	If nD_QtDDet > 0
 		HS_MsgInf(STR0061,STR0065,STR0105) //"Esta despesa ja foi detalhada!","Atencao" //"Validacao dos campos da tabela"
 		Return(.F.)
 	Endif
 	
 	If &(ReadVar()) > nD_VlTDes
 		HS_MsgInf(STR0062,STR0065,STR0105) //"Valor informado maior que total das despesas","Atencao" //"Validacao dos campos da tabela"
 		Return(.F.)
 	Endif
 	
 	nD_Pag    := &("nCZ_VlPag"+cLetra)
 	nD_Glo    := &("nCZ_VlGlo"+cLetra)
 	If SUBSTR(ReadVar(), 8, 5) == "VLPAG"               //M->GCZ_VLPAGM
 		nDifPag := &(ReadVar()) - oGCZ:aCols[nGuia, nD_Pag]
 		If &(ReadVar()) == 0
 			nDifGlo := oGCZ:aCols[nGuia, nD_Glo] * -1
 			oGCZ:aCols[nGuia, nD_Glo] := 0
 		Else
 			nDifGlo := nD_VlTDes - &(ReadVar()) - oGCZ:aCols[nGuia, nD_Glo]
 			oGCZ:aCols[nGuia, nD_Glo] := nD_VlTDes - &(ReadVar())
 		Endif
 		oGCZ:aCols[nGuia, nD_Pag] := &(ReadVar())
 	Else
 		nDifGlo := &(ReadVar()) - oGCZ:aCols[nGuia, nD_Glo]
 		If &(ReadVar()) == 0
 			nDifPag := oGCZ:aCols[nGuia, nD_Pag] * -1
 			oGCZ:aCols[nGuia, nD_Pag] := 0
 		Else
 			nDifPag := nD_VlTDes - &(ReadVar()) - oGCZ:aCols[nGuia, nD_Pag]
 			oGCZ:aCols[nGuia, nD_Pag] := nD_VlTDes - &(ReadVar())
 		Endif
 		oGCZ:aCols[nGuia, nD_Glo] := &(ReadVar())
 	Endif
 	
 	oGCZ:aCols[nGuia, nCZ_ValPag] := oGCZ:aCols[nGuia, nCZ_VAlPag] + nDifPag
 	oGCZ:aCols[nGuia, nCZ_ValGlo] := oGCZ:aCols[nGuia, nCZ_VAlGlo] + nDifGlo
 	
 	If oGCZ:aCols[nGuia, nD_Pag] == nD_VlTDes
 		HS_MsgInf(STR0063,STR0065,STR0105) //"Este grupo de despesa foi totalmente pago. As despesas deste grupo serao quitadas.","Atencao" //"Validacao dos campos da tabela"
 		FS_PgGuia(nGuia, {cAlias})
 	Else
 		FS_StaDes(cAlias, IIF(oGCZ:aCols[nGuia, nD_Pag] == 0 .and. oGCZ:aCols[nGuia, nD_Glo] == 0, "1", "6"))
 	Endif
 	
 Endif

 oGCZ:oBrowse:Refresh()
 DbSelectArea(cAliasOld)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_PgGuia บ Autor ณ Cibele Peria       บ Data ณ  09/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza valor pago das despesas da conta, todas as ainda  บฑฑ
ฑฑบ          ณ nao detalhadas, para totalmente pagas (Glosa = 0)          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
 /*/
Static Function FS_PgGuia(nGuia, aArquivos, lFac, cPagGlo, cCdMGlo)
 Local cAlias    := ""
 Local nValPag   := 0
 Local nValGlo   := 0
 Local nForArq   := 0
 Local nForPagar := 0
 Local aCPag     := {}

 Default aArquivos := aClone(aArqDesp)
 Default cPagGlo  := "P"
 Default lFac   := .F.

 If GE0->GE0_STATUS == "2"
  HS_MsgInf(STR0100,STR0065,STR0105) //"Este extrato encontra-se conciliado. Detalhamento nao permitido!","Atencao" //"Validacao dos campos da tabela"
  Return()
 Endif

 If !HS_LOKDes(oFolder:nOption)
 	Return()
 Endif
	
	For nForArq := 1 to len(aArquivos)
	
 	cAlias := aArquivos[nForArq]
 	If Empty(cAlias)
 	 Loop
 	Endif
 	 
 	aCPag := aClone(&("o"+cAlias):aCols)
 
 	FS_CarVarD(cAlias)
 	nValPag := 0
 	nValGlo := 0
 
 	If lG_Guia	
 	
 		For nForPagar := 1 to len(aCPag) 			
 			If aCPag[nForPagar, nD_ValPag] == 0 .and. aCPag[nForPagar, nD_ValGlo] == 0
 			 If cPagGlo == "P"
  				aCPag[nForPagar, nD_ValPag] := aCPag[nForPagar, nD_ValApr]
  				aCPag[nForPagar, nD_Status] := "5"
  				nValPag += aCPag[nForPagar, nD_ValApr] 
     Else
  				aCPag[nForPagar, nD_ValGlo] := aCPag[nForPagar, nD_ValApr]
  				aCPag[nForPagar, nD_Status] := "4"
  				nValGlo += aCPag[nForPagar, nD_ValApr]   				
  				aCPag[nForPagar, nD_CdMGlo] := cCdMGlo
  			Endif	
 				&("n"+SUBSTR(cAlias, 2)+"_QtDDet") += 1
     &("o"+cAlias):aCols := aClone(aCPag) 				
 			Endif
 	 Next nForPagar
			If lFac
				FS_AcumDes(nGuia, cAlias, nValPag, nValGlo)
 		Endif
	
  Else
 	
		 For nForPagar := 1 to len(aCPag)
			 If aCPag[nForPagar, nD_ValRec] == 0 .and. aCPag[nForPagar, nD_ValPer] == 0
			  If cPagGlo == "P"
 		 		aCPag[nForPagar, nD_ValRec] := aCPag[nForPagar, nD_ValGlo]
 		 		aCPag[nForPagar, nD_Status] := "5"
   			If lFac
   				FS_AcumDes(nGuia, cAlias, aCPag[nForPagar, nD_ValGlo], 0, aCPag[nForPagar, nD_NrReco])
    		Endif

 		 	Else
 		 		aCPag[nForPagar, nD_ValPer] := aCPag[nForPagar, nD_ValGlo]
 		 		aCPag[nForPagar, nD_Status] := "4"
 		 		aCPag[nForPagar, nD_CdMGlo] := cCdMGlo
 		 		nValGlo += aCPag[nForPagar, nD_ValGlo]
   			If lFac
   				FS_AcumDes(nGuia, cAlias, 0, aCPag[nForPagar, nD_ValGlo], aCPag[nForPagar, nD_NrReco])
    		Endif
 		 		
 		 	Endif
 				&("n"+SUBSTR(cAlias, 2)+"_QtDDet") += 1
     &("o"+cAlias):aCols := aClone(aCPag)
 		 Endif
	  Next nForPagar
	  
	 Endif
	Next nForArq
	 
 oGCZ:oBrowse:Refresh()
 oGF5:oBrowse:Refresh()
 oGF6:oBrowse:Refresh()
 oGF7:oBrowse:Refresh()
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_PAGART บ Autor ณ Cibele Peria       บ Data ณ  26/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza valor pago das despesas de todas as contas ainda  บฑฑ
ฑฑบ          ณ nao detalhadas, para totalmente pagas (Glosa = 0)          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
 /*/
Static Function FS_PAGART(aArquivos)
 Local nForGui   := 0
 Local nForArq   := 0
 Local cGuia     := 0
 Local nPosGui   := 0
 Local lG_Guia   := .F.
 
 IF GE0->GE0_STATUS == "2"
  HS_MsgInf(STR0100,STR0065,STR0106) //"Este extrato encontra-se conciliado. Detalhamento nao permitido!"."Atencao" //"Atualiza valor pago das despesas"
  Return()
 Endif

 If !MsgYesNo(STR0068, STR0065) //"Confirma a atualizacao das despesas de todas as guias/recursos nao detalhadas como pagas?"###"Atencao"
 	Return()
 Endif
 
 // Verifica se todas as GUIAS podem se pagas
 For nForGui := 1 to len(oGCZ:aCols)
 	cGuia   := oGCZ:aCols[nForGui, nCZ_NrSeqG]
  nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == cGuia})
  
  If !aG_Guias[nPosGui, 2]
   Loop
  Endif
	
 	If FS_VldTGru(nForGui)
 		HS_MsgInf(STR0069 + cGuia + STR0070,STR0065,STR0106) //"Os valores recebimento/glosa da guia ("###") ja foram informados por totalizacao. Detalhamento nao permitido.","Atencao" //"Atualiza valor pago das despesas"
 		Return()
 	Endif
 Next nForGui
 
 //Pagamento de todas as contas.
 MsgRun(STR0039,, {|| FS_PgTudo() }) //"Atualizando guia(s). Aguarde..."] 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_PgTudo บ Autor ณ Cibele Peria       บ Data ณ  07/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualizacao do pagamento de todas as despesas de todas as  บฑฑ
ฑฑบ          ณ contas/recursos, ainda nao detalhados.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
 /*/
Static Function FS_PgTudo()
 Local nGuia_Ant := oGCZ:nAt
 Local nGuia     := 0
 Local nForArq   := 0
 Local aHTmp     := {}
 Local aCTmp     := {}
 Local nUTmp     := 0
 Local cAlias    := ""
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Atualiza os temporarios, referente as despesas posicionadas ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 FS_AtuTemp()
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Carrega todas as despesas da guia, ainda nao carregadas     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nGuia := 1 to len(oGCZ:aCols)
  FS_CarVarG(nGuia)
  nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == oGCZ:aCols[nGuia, nCZ_NRSEQG]})  
 
  If lG_Tmp
   Loop
  Endif 
  
	 For nForArq := 1 to len(aArqDesp)
	  cAlias := aArqDesp[nForArq]
 	 FS_CarrDes(nGuia, cAlias, aHTmp, aCTmp, nUTmp, .F.)
	 Next nForArq
	 
  aG_Guias[nPosGui, 3]    := .T.
  aG_Guias[nPosGui, 4, 1] := nF5_VlTDes
  aG_Guias[nPosGui, 4, 2] := nF6_VlTDes
  aG_Guias[nPosGui, 4, 3] := nF7_VlTDes
  aG_Guias[nPosGui, 5, 1] := nF5_QtDDet
  aG_Guias[nPosGui, 5, 2] := nF6_QtDDet
  aG_Guias[nPosGui, 5, 3] := nF7_QtDDet
	 
 Next nGuia

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Atualiza todas as despesas ainda nao detalhadas como pagas  ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nGuia := 1 to len(oGCZ:aCols)
  FS_CarVarG(nGuia)
  nPosGui   := aScan(aG_Guias, {| aVet | aVet[1] == oGCZ:aCols[nGuia, nCZ_NRSEQG]})

  For nForArq := 1 to len(aArqDesp)
   cAlias := aArqDesp[nForArq] + "TMP"
   DbSelectArea(cAlias)
   DbSetOrder(1)
   DbSeek(cG_NrSeqG)
   While !Eof() .and. &(cAlias+"->NRSEQG") == cG_NrSeqG

    If lG_Guia .and. &(cAlias+"->VALPAG") == 0 .and. &(cAlias+"->VALGLO") == 0
     Reclock(cAlias, .F.)
      &(cAlias+"->VALPAG") := &(cAlias+"->VALAPR")
      &(cAlias+"->STATUS") := "5" //Quitado
     MsUnlock() 
     &("n"+SUBSTR(cAlias, 2, 2)+"_QtDDet") += 1      
     FS_AcumDes(nGuia, aArqDesp[nForArq], &(cAlias+"->VALAPR"), 0,, .T.) 

    ElseIf !lG_Guia .and. &(cAlias+"->VALREC") == 0 .and. &(cAlias+"->VALPER") == 0
     Reclock(cAlias, .F.)    
      &(cAlias+"->VALREC") := &(cAlias+"->VALGLO")
      &(cAlias+"->STATUS") := "5" //Quitado      
     MsUnlock() 
     &("n"+SUBSTR(cAlias, 2, 2)+"_QtDDet") += 1
     FS_AcumDes(nGuia, aArqDesp[nForArq], &(cAlias+"->VALGLO"), 0, &(cAlias+"->NRRECO"), .T.)

    Endif

    DbSelectArea(cAlias)
    DbSkip() 
   End
  Next nForArq
  
  aG_Guias[nPosGui, 5, 1] += nF5_QtDDet
  aG_Guias[nPosGui, 5, 2] += nF6_QtDDet
  aG_Guias[nPosGui, 5, 3] += nF7_QtDDet
  
 Next nGuia

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Remonta a despesa original posicionada                      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 FS_MntDesp(nGuia_Ant,, .T.)
Return()
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_PagGlo บ Autor ณ Cibele Peria       บ Data ณ  22/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza valor glosado das despesas da guia, todas aquelas บฑฑ
ฑฑบ          ณ ainda nao detalhadas.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_PagGlo(nGuia, cTipo)
 Local nIdGF5     := 0
 Local nIdGF6     := 0
 Local nIdGF7     := 0  
 Local cCdMGlo    := ""
 Local cPerg      := "HSM38"+cTipo
 Local lCancelPer := .T.
 Local lValidaPer := .F.
 Local aArquivos  := Array(3)
 Local nForArq    := 0
                                       
 If !HS_LOKDes(oFolder:nOption)
 	Return()
 Endif

 IF GE0->GE0_STATUS == "2"
  HS_MsgInf(STR0100,STR0065,STR0107) //"Este extrato encontra-se conciliado. Detalhamento nao permitido!","Atencao" //"Atualiza valor glosado das despesas da guia"
  Return()
 Endif
                      
 While !lValidaPer
  If (lCancelPer := !(Pergunte(cPerg,.T.)))
   Exit
  Endif
  lValidaPer := HS_VlPFac()   
 End
 If lCancelPer
  Return()
 Endif  

 nIdGF5  := mv_par01
 nIdGF6  := mv_par02
 nIdGF7  := mv_par03
 If cTipo == "G"
  cCdMGlo := mv_par04
  cGDMTipo := "2"                         
 Endif 

 If nIdGF5 == 1
  aArquivos[1] := "GF5"
 Endif
 If nIdGF6 == 1
  aArquivos[2] := "GF6"
 Endif
 If nIdGF7 == 1
  aArquivos[3] := "GF7"
 Endif
          
 For nForArq := 1 to len(aArquivos)

  cAlias := aArquivos[nForArq]   
  If Empty(cAlias)
   Loop
  Endif 
 
		If (lRet := FS_VldTGru(nGuia, cAlias))
 		HS_MsgInf(IIf(lG_Guia, STR0052, STR0066),STR0065,STR0107) //"Os valores recebimento/glosa para esta conta ja foram informados por totalizacao. Detalhamento nao permitido."###Os valores recuperado/perdido para este recurso ja foram informados por totalizacao. Detalhamento nao permitido.","Atencao" //"Atualiza valor glosado das despesas da guia"
 		Return(.F.)
 	Endif
	
 Next nForArq
 
 If !MsgYesNo(STR0095) //"Confirma a atualizacao das despesas nao detalhadas?"
 	Return()
 Endif
 		
 MsgRun(STR0039,, {|| FS_PGGuia(nGuia, aArquivos, .T., cTipo, cCdMGlo) }) //"Atualizando guia(s).Aguarde..."

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VlPFac บ Autor ณ Cibele Peria       บ Data ณ  23/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao das perguntas dos facilitadores de pagto e glosa บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_VlPFac(cTipo) //cTipo == "P", consiste Pagamento   cTipo == "G", consiste Glosa
 Local lRet := .T., cAliasOld := Alias()
                   
 If mv_par01 == 2 .and. mv_par02 == 2 .and. mv_par03 == 2
  HS_MsgInf(STR0098,STR0065,STR0108) //"Informe pelo menos um grupo de despesas para se efetuar o processamento!","Atencao" //"Validacao das Perguntas dos facilitadores de pagto/glosa"
  lRet := .F.
 
 ElseIf cTipo == "G"
  If Empty(mv_par04)
   HS_MsgInf(STR0056,STR0065,STR0108) //"Por favor, informe o motivo da glosa","Atencao" //"Validacao das Perguntas dos facilitadores de pagto/glosa"
   lRet := .F.
 
  Else
	  DbSelectArea("GDM")
	  DbSetOrder(1)
	  If !DbSeek(xFilial("GDM") + mv_par04)
	  	HS_MsgInf(STR0049,STR0065,STR0108) //"Codigo informado invalido ou nao cadastrado","Atencao" //"Validacao das Perguntas dos facilitadores de pagto/glosa"
	  	lRet := .F.
	  
	  ElseIf GDM->GDM_TIPO <> "2"
	   HS_MsgInf(STR0099,STR0065,STR0108) //"Codigo Invalido. Utilize um codigo de motivo fechado.","Atencao" //"Validacao das Perguntas dos facilitadores de pagto/glosa"
	   lRet := .F.
	  Endif
	 Endif	
	Endif 
      
 DbSelectArea(cAliasOld)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AcumDesบ Autor ณ Cibele Peria       บ Data ณ  09/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Acumular despesa detalhada nos totais por grupo e geral    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AcumDes(nGuia, cAlias, nDifPag, nDifGlo, cNrReco, lFac)
                                                                           
 Default lFac := .F.
 
 If lG_Guia
	
 	oGCZ:aCols[nGuia, nCZ_ValPag] := oGCZ:aCols[nGuia, nCZ_VAlPag] + nDifPag
 	oGCZ:aCols[nGuia, nCZ_ValGlo] := oGCZ:aCols[nGuia, nCZ_VAlGlo] + nDifGlo
 	If cAlias == "GF5"
 		oGCZ:aCols[nGuia, nCZ_VlPagM] := oGCZ:aCols[nGuia, nCZ_VlPagM] + nDifPag
 		oGCZ:aCols[nGuia, nCZ_VlGloM] := oGCZ:aCols[nGuia, nCZ_VlGloM] + nDifGlo
 	ElseIf cAlias == "GF6"
 		oGCZ:aCols[nGuia, nCZ_VlPagT] := oGCZ:aCols[nGuia, nCZ_VlPagT] + nDifPag
 		oGCZ:aCols[nGuia, nCZ_VlGloT] := oGCZ:aCols[nGuia, nCZ_VlGloT] + nDifGlo
 	ElseIf cAlias == "GF7"
 		oGCZ:aCols[nGuia, nCZ_VlPagP] := oGCZ:aCols[nGuia, nCZ_VlPagP] + nDifPag
 		oGCZ:aCols[nGuia, nCZ_VlGloP] := oGCZ:aCols[nGuia, nCZ_VlGloP] + nDifGlo
 	Endif
 	
 Else
 
	 DbSelectArea("GF0REC")
	 DbSetOrder(1)
	 DbSeek(cNrReco)
  Reclock("GF0REC", .F.)
 	GF0REC->VALREC += nDifPag
 	GF0REC->VALPER += nDifGlo
 	If cAlias == "GF5"
   GF0REC->VLRECM += nDifPag
   GF0REC->VLPERM += nDifGlo
 	ElseIf cAlias == "GF6"
   GF0REC->VLRECT += nDifPag
   GF0REC->VLPERT += nDifGlo
 	ElseIf cAlias == "GF7"
   GF0REC->VLRECP += nDifPag
   GF0REC->VLPERP += nDifGlo
 	Endif
	
 	If GF0REC->VALREC + GF0REC->VALPER == GF0REC->VLRECU
 		If GF0REC->STATUS <> "3"
  		GF0REC->STATUS := "3"
  	Endif	
 	ElseIf GF0REC->STATUS == "3"
			GF0REC->VALREC := "2"
 	Endif
  MsUnlock()
  
  oGCZ:aCols[nGuia, nCZ_ValRec] := oGCZ:aCols[nGuia, nCZ_ValRec] + nDifPag
  oGCZ:aCols[nGuia, nCZ_ValPer] := oGCZ:aCols[nGuia, nCZ_ValPer] + nDifGlo
  If cAlias == "GF5"
  	oGCZ:aCols[nGuia, nCZ_VlRecM] := oGCZ:aCols[nGuia, nCZ_VlRecM] + nDifPag
  	oGCZ:aCols[nGuia, nCZ_VlPerM] := oGCZ:aCols[nGuia, nCZ_VlPerM] + nDifGlo
 	ElseIf cAlias == "GF6"
 		oGCZ:aCols[nGuia, nCZ_VlRecT] := oGCZ:aCols[nGuia, nCZ_VlRecT] + nDifPag
 		oGCZ:aCols[nGuia, nCZ_VlPerT] := oGCZ:aCols[nGuia, nCZ_VlPerT] + nDifGlo
 	ElseIf cAlias == "GF7"
 		oGCZ:aCols[nGuia, nCZ_VlRecP] := oGCZ:aCols[nGuia, nCZ_VlRecP] + nDifPag
 		oGCZ:aCols[nGuia, nCZ_VlPerP] := oGCZ:aCols[nGuia, nCZ_VlPerP] + nDifGlo
 	Endif
  	
 Endif
 
 If lG_Guia 
  If oGCZ:aCols[nGuia, nCZ_ValPag] + oGCZ:aCols[nGuia, nCZ_ValGlo] == oGCZ:aCols[nGuia, nCZ_VlGuia]
   If !lFac .and. !oGCZ:aCols[nGuia, nCZ_Status] $ "6/7"
 			HS_MsgInf(STR0072,STR0065,STR0109) //"Esta guia sera encerrada devido ao detalhamento de todos os itens de despesa.","Atencao" //"Acumular despesa detalhada nos totais"
   Endif			
 		If oGCZ:aCols[nGuia, nCZ_ValPag] == oGCZ:aCols[nGuia, nCZ_VlGuia]
 			oGCZ:aCols[nGuia, nCZ_Status] := "7"	
   ElseIf FS_QtGDis(nGuia) == 0 //Se todas as glosas foram motivo fechado, liquida o extrato
   	oGCZ:aCols[nGuia, nCZ_Status] := "6"	  
   EndIf	
		Else
			oGCZ:aCols[nGuia, nCZ_Status] := "5"	
		Endif
		
	ElseIf !lG_Guia 
  If oGCZ:aCols[nGuia, nCZ_ValRec] + oGCZ:aCols[nGuia, nCZ_ValPer] == oGCZ:aCols[nGuia, nCZ_ValGlo]
   If !lFac .and. !oGCZ:aCols[nGuia, nCZ_Status] $ "6/7"
		 	HS_MsgInf(STR0072,STR0065,STR0109) //"Esta guia sera encerrada devido ao detalhamento de todos os itens de despesa.","Atencao" //"Acumular despesa detalhada nos totais"
   Endif			                                                          
		 If oGCZ:aCols[nGuia, nCZ_ValRec] == oGCZ:aCols[nGuia, nCZ_ValGlo]
		 	oGCZ:aCols[nGuia, nCZ_Status] := "7"	
		 ElseIf FS_QtGDis(nGuia) == 0 //Se todas as glosas foram motivo fechado, liquida o extrato
		 	oGCZ:aCols[nGuia, nCZ_Status] := "6"	  
		 EndIf
		Else
			oGCZ:aCols[nGuia, nCZ_Status] := "5"	
		Endif
 Endif
 
Return()
                     
Static Function FS_QtGDis(nGuia)
 Local nQtDisc := 0
 Local nForArq := 0
 Local nForCol := 0
 Local cAlias  := ""
 Local aColsA  := {}
 
 For nForArq := 1 to len(aArqDesp)
  cAlias := aArqDesp[nForArq]
  aColsA := aClone(&("o"+cAlias):aCols)
  FS_CarVarD(cAlias)

  For nForCol := 1 to len(aColsA)
   If !Empty(aColsA[nForCol, nD_CdMGlo])
    If Posicione("GDM", 1, xFilial("GDM")+aColsA[nForCol, nD_CdMGlo], "GDM_TIPO" ) == "1"
     nQtDisc += 1
    Endif
   Endif
  Next nForCol

 Next nForArq    

Return(nQtDisc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldTGruบ Autor ณ Cibele Peria       บ Data ณ  09/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se houve totalizacao geral ou por grupo           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldTGru(nGuia, cAlias)
 Local lRet := .F.

 If lG_Guia
 
 	If nF5_QtDDet == 0 .and. nF6_QtDDet == 0 .and. nF7_QtDDet == 0 .and. ;
 		oGCZ:aCols[nGuia, nCZ_VlPagM] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlGloM] == 0 .and. ;
 		oGCZ:aCols[nGuia, nCZ_VlPagT] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlGloT] == 0 .and. ;
 		oGCZ:aCols[nGuia, nCZ_VlPagP] == 0 .and. oGCZ:aCols[nGuia, nCZ_VlGloP] == 0 .and. ;
 		(oGCZ:aCols[nGuia, nCZ_ValPag] # 0 .or. oGCZ:aCols[nGuia, nCZ_ValGlo] # 0)
 		lRet := .T.

 	ElseIf (cAlias == "GF5" .and. nF5_QtDDet == 0 .and. (oGCZ:aCols[nGuia, nCZ_VlPagM] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlGloM] # 0)) .or. ;
       		(cAlias == "GF6" .and. nF6_QtDDet == 0 .and. (oGCZ:aCols[nGuia, nCZ_VlPagT] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlGloT] # 0)) .or. ;
       		(cAlias == "GF7" .and. nF7_QtDDet == 0 .and. (oGCZ:aCols[nGuia, nCZ_VlPagP] # 0 .or. oGCZ:aCols[nGuia, nCZ_VlGloP] # 0))
  		lRet := .T.

 	Endif

 Endif
 
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_StaDes บ Autor ณ Cibele Peria       บ Data ณ 14/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza todos os status de um grupo de despesa            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_StaDes(cAlias, cStatus)
 Local nForAC := 0
 Local cObj   := "o"+cAlias
 
 For nForAC := 1 to len(&(cObj):aCols)
 	&("o"+cAlias):aCols[nForAC, nD_Status] := cStatus
 Next nForAC
 
 &("o"+cAlias):oBrowse:Refresh()
 
Return()
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_Dtalharบ Autor ณ Cibele Peria       บ Data ณ 09/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualizar os aquivos GF5/6/7 a partir do detalhamento      บฑฑ
ฑฑบ          ณ efetuado nos arquivos temporarios                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Dtalhar()
 Local cAliasOld := Alias()
 Local nForArq   := 0
 Local nForAC    := 0
 Local nVlRGlo   := 0
 Local nVlRRec   := 0
 Local cNrSeqG   := ""

 Private cAlias    := "", cPref    := "", cAliasTmp := ""
 Private cAliasOri := "", cPrefOri := ""
                      
 FS_AtuTemp()
 
 Begin Transaction
	DbSelectArea("GCZ")
	DbSetOrder(1)
	For nForAC := 1 to nLenGCZ
  If DbSeek(xFilial("GCZ") + aCGCZ[nForAC, nCZ_NrSeqG])
 		RecLock("GCZ", .F.)  
 		If	GCZ->GCZ_VALPAG <> oGCZ:aCols[nForAC, nCZ_ValPag] .or. GCZ->GCZ_VALGLO <> oGCZ:aCols[nForAC, nCZ_ValGlo] .or. ;
   		 GCZ->GCZ_VLPAGM <> oGCZ:aCols[nForAC, nCZ_VlPagM] .or. GCZ->GCZ_VLGLOM <> oGCZ:aCols[nForAC, nCZ_VlGloM] .or. ;
   		 GCZ->GCZ_VLPAGT <> oGCZ:aCols[nForAC, nCZ_VlPagT] .or.	GCZ->GCZ_VLGLOT <> oGCZ:aCols[nForAC, nCZ_VlGloT] .or. ;
   		 GCZ->GCZ_VLPAGP <> oGCZ:aCols[nForAC, nCZ_VlPagP] .or.	GCZ->GCZ_VLGLOP <> oGCZ:aCols[nForAC, nCZ_VlGloP] .or. ;
   	 	GCZ->GCZ_VALREC <> oGCZ:aCols[nForAC, nCZ_ValRec] .or.	GCZ->GCZ_VALPER <> oGCZ:aCols[nForAC, nCZ_ValPer] .or. ;
   	 	GCZ->GCZ_VLRECM <> oGCZ:aCols[nForAC, nCZ_VlRecM] .or.	GCZ->GCZ_VLPERM <> oGCZ:aCols[nForAC, nCZ_VlPerM] .or. ;
   	 	GCZ->GCZ_VLRECT <> oGCZ:aCols[nForAC, nCZ_VlRecT] .or.	GCZ->GCZ_VLPERT <> oGCZ:aCols[nForAC, nCZ_VlPerT] .or. ;
   		 GCZ->GCZ_VLRECP <> oGCZ:aCols[nForAC, nCZ_VlRecP] .or.	GCZ->GCZ_VLPERP <> oGCZ:aCols[nForAC, nCZ_VlPerP]
 			 GCZ->GCZ_VALPAG := oGCZ:aCols[nForAC, nCZ_ValPag]
 			 GCZ->GCZ_VALGLO := oGCZ:aCols[nForAC, nCZ_ValGlo]
 			 GCZ->GCZ_VLPAGM := oGCZ:aCols[nForAC, nCZ_VlPagM]
 			 GCZ->GCZ_VLGLOM := oGCZ:aCols[nForAC, nCZ_VlGloM]
 			 GCZ->GCZ_VLPAGT := oGCZ:aCols[nForAC, nCZ_VlPagT]
 			 GCZ->GCZ_VLGLOT := oGCZ:aCols[nForAC, nCZ_VlGloT]
 			 GCZ->GCZ_VLPAGP := oGCZ:aCols[nForAC, nCZ_VlPagP]
 			 GCZ->GCZ_VLGLOP := oGCZ:aCols[nForAC, nCZ_VlGloP]
 			 GCZ->GCZ_VALREC := oGCZ:aCols[nForAC, nCZ_ValRec]
 			 GCZ->GCZ_VALPER := oGCZ:aCols[nForAC, nCZ_ValPer]
 			 GCZ->GCZ_VLRECM := oGCZ:aCols[nForAC, nCZ_VlRecM]
 			 GCZ->GCZ_VLPERM := oGCZ:aCols[nForAC, nCZ_VlPerM]
 			 GCZ->GCZ_VLRECT := oGCZ:aCols[nForAC, nCZ_VlRecT]
 			 GCZ->GCZ_VLPERT := oGCZ:aCols[nForAC, nCZ_VlPerT]
 			 GCZ->GCZ_VLRECP := oGCZ:aCols[nForAC, nCZ_VlRecP]
 			 GCZ->GCZ_VLPERP := oGCZ:aCols[nForAC, nCZ_VlPerP]
 			 GCZ->GCZ_LOGARQ := HS_LogArq()
  			GCZ->GCZ_DATSTA := dDataBase 			  			 
 			Endif 
 			If GCZ->GCZ_STATUS <> oGCZ:aCols[nForAC, nCZ_Status]
  			GCZ->GCZ_STATUS := oGCZ:aCols[nForAC, nCZ_Status]
 			 GCZ->GCZ_LOGARQ := HS_LogArq()  			
  			GCZ->GCZ_DATSTA := dDataBase
  		Endif	
 		MsUnlock()
 	EndIf
 Next nForAC
 
 DbSelectArea("GF0REC")
 DbSetOrder(1)
 DbGoTop()
 While !Eof()
  DbSelectArea("GF0")
  DbGoTo(GF0REC->RECNO)
  If GF0->GF0_VALREC <> 	GF0REC->VALREC .or. GF0->GF0_VALPER <>GF0REC->VALPER .or. ;
   GF0->GF0_VLRECM <> GF0REC->VLRECM .or. GF0->GF0_VLPERM <> GF0REC->VLPERM .or. ;
   GF0->GF0_VLRECT <> GF0REC->VLRECT .or. GF0->GF0_VLPERT <> GF0REC->VLPERT .or. ;
   GF0->GF0_VLRECP <> GF0REC->VLRECP .or. GF0->GF0_VLPERP <> GF0REC->VLPERP
   RecLock("GF0", .F.)
    GF0->GF0_VALREC := 	GF0REC->VALREC
    GF0->GF0_VALPER := GF0REC->VALPER
    GF0->GF0_VLRECM := GF0REC->VLRECM
    GF0->GF0_VLPERM := GF0REC->VLPERM
    GF0->GF0_VLRECT := GF0REC->VLRECT
    GF0->GF0_VLPERT := GF0REC->VLPERT
    GF0->GF0_VLRECP := GF0REC->VLRECP
    GF0->GF0_VLPERP := GF0REC->VLPERP
   MsUnlock()
  Endif  
  DbSelectArea("GF0REC")
  DbSkip()
 End
  
 For nForArq := 1 to len(aArqDesp)
 	cAlias    := aArqDesp[nForArq]
 	cPref     := cAlias + "->" + PrefixoCpo(cAlias)
 	cAliasOri := STRTRAN(cAlias, "F", "E")
 	cPrefOri  := cAliasOri + "->" + PrefixoCpo(cAliasOri)
 	cAliasTmp := cAlias + "TMP"
  	                   
  If &(cAliasTmp + "->NRSEQG") <> cNrSeqG
   cNrSeqG := &(cAliasTmp + "->NRSEQG")
   lG_Guia := aG_Guias[aScan(aG_Guias, {| aVet | aVet[1] == cG_NrSeqG}), 2]	
  Endif 
  	
 	DbSelectArea(cAliasTmp)
 	DbSetOrder(1)
 	DbGoTop()
 	While !Eof()
   If &(cAliasTmp + "->NRSEQG") <> cNrSeqG
    cNrSeqG := &(cAliasTmp + "->NRSEQG")
    lG_Guia := aG_Guias[aScan(aG_Guias, {| aVet | aVet[1] == cNrSeqG}), 2]	
  Endif 
  	 	
 		DbSelectArea(cAlias)
 		DbSetOrder(1)
 		If DbSeek(xFilial(cAlias) + GE0->GE0_NUMEXT + &(cAliasTmp + "->SEQDES") ) //Goto(&(cAliasTmp + "->RECNO"))
 			RecLock(cAlias, .F.)
    If lG_Guia
  			&(cPref + "_VALPAG") := &(cAliasTmp + "->VALPAG")
  			&(cPref + "_VALGLO") := &(cAliasTmp + "->VALGLO")
  			If cAlias == "GF7"
 			  nVlRGlo := IIf(&(cAliasTmp + "->VALGLO") > 0, FS_CalRepM(&(cAliasTmp + "->VALGLO"), &(cAliasTmp + "->SEQDES")), 0)
      &(cPref + "_VLRGLO") := nVlRGlo
  			Endif
 			Else
  			&(cPref + "_VALREC") := &(cAliasTmp + "->VALREC")
  			&(cPref + "_VALPER") := &(cAliasTmp + "->VALPER")
  			If cAlias == "GF7"
  			 nVlRRec := IIf(&(cAliasTmp + "->VALREC") > 0, FS_CalRepM(&(cAliasTmp + "->VALREC"), &(cAliasTmp + "->SEQDES")), 0)
      &(cPref + "_VLRREC") := nVlRRec
  			Endif
 			Endif
 			&(cPref + "_CDMGLO") := &(cAliasTmp + "->CDMGLO")
 			&(cPref + "_STATUS") := &(cAliasTmp + "->STATUS")
 			&(cPref + "_DATSTA") := dDataBase
 			&(cPref + "_HORSTA") := Time()
 			MsUnlock()
 		EndIf
 		
 		DbSelectArea(cAliasOri)
 		DbSetOrder(1)
 		If DbSeek(xFilial(cAliasOri) + &(cAliasTmp + "->SEQDES"))
 			RecLock(cAliasOri, .F.)
 			If &("Empty("+cAliasTmp + "->NRRECO)")
 				&(cPrefOri + "_VALPAG") := &(cAliasTmp + "->VALPAG")
 				&(cPrefOri + "_VALGLO") := &(cAliasTmp + "->VALGLO")
 				If cPrefOri == "GE7"
  				&(cPrefOri + "_VLRGLO") := nVlRGlo
  			Endif	
 			Else
 				&(cPrefOri + "_VALREC") := &(cPrefOri + "_VALGLO") - &(cAliasTmp + "->VALPER")
 				&(cPrefOri + "_VALPER") := &(cAliasTmp + "->VALPER")
 				If cPrefOri == "GE7" 				
  				&(cPrefOri + "_VLRREC") := nVlRRec 
  			Endif	
 			Endif
 			If &(cAliasTmp + "->STATUS") == "4"       //Liquidado
 				&(cPrefOri + "_STATUS") := "2"
 			ElseIf &(cAliasTmp + "->STATUS") == "5"   //Quitado
 				&(cPrefOri + "_STATUS") := "3"
 			Else
 				&(cPrefOri + "_STATUS") := "1"
 			Endif
				&(cPrefOri + "_DATSTA") := dDataBase
				&(cPrefOri + "_HORSTA") := Time()
 			MsUnlock()
 		EndIf
 		
 		DbSelectArea(cAliasTmp)
 		DbSkip()
 	End
 	
 Next nForArq
 End Transaction

DbSelectArea(cAliasOld)
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_CalRepMบ Autor ณ Cibele Peria       บ Data ณ 05/05/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Calcula o valor do repasse do medico, para o caso de pro-  บฑฑ
ฑฑบ          ณ cedimentos                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_CalRepM(nVlrCon, nSeqDes)
 Local nVlrMed := 0, cAliasOld := Alias()
 
 DbSelectArea("GE7")
 DbSetOrder(1)
 DbSeek(xFilial("GE7") + nSeqDes)
 
 If GE7->GE7_PGTMED <> "0"
  If !Empty(GE7->GE7_COECHM)
   nVlrMed := (nVlrCon / GE7->GE7_COECHP) * GE7->GE7_COECHM
  Else
   nVlrMed := (nVlrCon * GE7->GE7_REPAMB) / 100 
  Endif
 Endif
 
 DbSelectArea(cAliasOld) 
Return(nVlrMed)

/////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HS_M38Conบ Autor ณ Cibele Peria       บ Data ณ 17/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Conciliar                                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Con(cAlias, nReg, nOpc)
 Local Alias   := Alias()
 Local nTtConA := 0, nVlConA := 0, nVlGloA := 0
 Local nOpcA   := 0, oDlgC
 
 If GE0->GE0_STATUS == "2"
 	HS_MsgInf(STR0074,STR0065,STR0110) //"Este extrato ja esta conciliado","Atencao" //"Funcao Conciliar"
 	Return()
 ElseIf GE0->GE0_STATUS == "3"
 	HS_MsgInf(STR0075,STR0065,STR0110) //"Este extrato esta encerrado","Atencao" //"Funcao Conciliar"
 	Return()
 Endif

 DbSelectArea("GCZ")
 DbSetOrder(5)
 DbSeek(xFilial("GCZ") + GE0->GE0_NUMEXT)
 While !Eof() .and. GCZ->GCZ_NREXTC == GE0->GE0_NUMEXT
 	nTtConA += 1
 	nVlConA += GCZ->GCZ_VLGUIA
 	nVlGloA += GCZ->GCZ_VALGLO
 	DbSkip()
 End

 DbSelectArea("GF0")
  DbSetOrder(3)
 DbSeek(xFilial("GF0") + GE0->GE0_NUMEXT)
 While !Eof() .and. GF0->GF0_NREXTC == GE0->GE0_NUMEXT
 	nTtConA += 1
 	nVlConA += GF0->GF0_VALREC
 	nVlGloA += GF0->GF0_VALPER
 	DbSkip()
 End
 
 DbSelectArea("GE0")
 RecLock("GE0", .F.)
 GE0->GE0_TTCONA := nTtConA
 GE0->GE0_VLCONA := nVlConA
 GE0->GE0_VLGLOA := nVlGloA
 MsUnlock()
 
 nOpcA := 0
 DEFINE MSDIALOG oDlgC TITLE OemToAnsi(STR0009) From 07,0 to 17, 85 of oMainWnd //"Conciliar"
 
 Enchoice(cAlias, nReg, 2,,,,, {15, 01, 77, 336},,,,,)

 ACTIVATE MSDIALOG oDlgC CENTERED ON INIT EnchoiceBar(oDlgC, {|| nOpcA := 1, IIF(HS_VldConc(), oDlgC:End(), nOpcA == 0)}, ;
                                                             {|| nOpcA := 0, oDlgC:End()})

 If nOpcA == 1
 	DbSelectArea("GE0")
 	RecLock("GE0", .F.)
 	GE0->GE0_STATUS := "2"   //Conciliado
 	MsUnlock()
 	HS_MsgInf(STR0076,STR0065,STR0110) //"Extrato conciliado com sucesso!","Atencao" //"Funcao Conciliar"
 Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldConcบ Autor ณ Cibele Peria       บ Data ณ 17/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao da rotina de conciliacao                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_VldConc()
 Local lRet := .F.

 If GE0->GE0_TTCONI > 0 .and. GE0->GE0_TTCONI <> GE0->GE0_TTCONA
 	HS_MsgInf(STR0077 + STR0078 + TRANSFORM(GE0->GE0_TTCONA, "@E 999,999") + ")",STR0065,STR0111) //"Extrato nao conciliado."###" Totais de contas divergentes (","Atencao" //"Validacao da rotina de conciliacao"
 ElseIf GE0->GE0_VLCONI <> GE0->GE0_VLCONA
 	HS_MsgInf(STR0077 + STR0079 + TRANSFORM(GE0->GE0_VLCONA, "@E 9999,999.99") + ")",STR0065,STR0111) //"Extrato nao conciliado."###" Valores das contas divergentes (","Atencao" //"Validacao da rotina de conciliacao"
 ElseIf GE0->GE0_VLGLOI <> GE0->GE0_VLGLOA
 	HS_MsgInf(STR0077 + STR0080 + TRANSFORM(GE0->GE0_VLGLOA, "@E 9999,999.99") + ")",STR0065,STR0111) //"Extrato nao conciliado."###" Valores de glosa divergentes (","Atencao" //"Validacao da rotina de conciliacao"
 Else
 	lRet := .T.
 Endif
 
Return(lRet)

/////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HS_M38Reaบ Autor ณ Cibele Peria       บ Data ณ 17/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Reabrir um extrato conciliado                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Abr(cAlias, nReg, nOpc)
 Local Alias := Alias()
 Local nOpcA := 0, oDlgR

 If GE0->GE0_STATUS == "1"
 	HS_MsgInf(STR0081,STR0065,STR0112) //"Este extrato nao foi conciliado","Atencao" //"Reabrir um extrato conciliado"
 	Return()
 ElseIf GE0->GE0_STATUS == "3"
 	HS_MsgInf(STR0075,STR0065,STR0112) //"Este extrato esta encerrado","Atencao" //"Reabrir um extrato conciliado"
 	Return()
 Endif
 
 nOpcA := 0
 DEFINE MSDIALOG oDlgR TITLE OemToAnsi(STR0009) From 07,0 to 17, 85 of oMainWnd //"Conciliar"
 
 Enchoice(cAlias, nReg, 2,,,,, {15, 01, 77, 336},,,,,)
 
 ACTIVATE MSDIALOG oDlgR CENTERED ON INIT EnchoiceBar(oDlgR, {|| nOpcA := 1, oDlgR:End()}, ;
                                                              {|| nOpcA := 0, oDlgR:End()})
 
 If nOpcA == 1
 	DbSelectArea("GE0")
 	RecLock("GE0", .F.)
 	GE0->GE0_STATUS := "1"   //Nao conciliado
 	MsUnlock()
 	HS_MsgInf(STR0082,STR0065,STR0112) //"Extrato reaberto com sucesso!","Atencao" //"Reabrir um extrato conciliado"
 Endif
 
Return()

/////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HS_M38Filบ Autor ณ Cibele Peria       บ Data ณ 07/04/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Filtro dos extratos                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38Fil()
 Local oBrwObj := GetObjBrow(), cStatus := ""

 HS_DtvFilt("GE0")
 DbSelectArea("GE0")
 DbSetOrder(1)

 If !Pergunte("HSM38B",.T.)
 	Return()
 EndIf
 cStatus := TRANSFORM(mv_par01, "9")

 If cStatus $ "1/2/3"
 	HS_AtvFilt("GE0", "GE0->GE0_STATUS == '" + cStatus + "'")
 Endif
 DbSeek(xfilial("GE0"))
 
 If oBrwObj # Nil
 	oBrwObj:ResetLen()
 	oBrwObj:Default()
 	oBrwObj:Refresh()
 EndIf
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38ConFบ Autor ณ Alessandro Freire  บ Data ณ 17/03/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Conciliacao Financeira                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38ConF(cAlias, nReg, nOpc)
Local Alias      := Alias()
Local nOpcA      := 0
Local oDlgC      := nil
Local nSaldoCR			:= 0
Local nSaldoRa   := 0
Local aLog					  := {}
Local cPrfTit    := ""
Local cNumTit    := ""
Local cParcTit   := ""
Local cTipoTit   := ""
Local cNatTit    := ""
Local cCliTit    := ""
Local cLojaTit   := ""
Local nValTit    := ""
Local dVencTit   := ""
Local nRecCR     := 0
Local nRecRA     := 0
Local aTitulo				:= {}
Local aCompensar := {}
Local nVlRec     := 0 // Valor recuperado do recurso
Local cParc      := SPACE(TAMSX3("E1_PARCELA")[1])

If GE0->GE0_STATUS == "1"
	HS_MsgInf(STR0083,STR0065,STR0113) //"Este extrato nใo foi conciliado" //"Conciliacao Financeira"
	Return(nil)
ElseIf GE0->GE0_STATUS == "3"
	HS_MsgInf(STR0084,STR0065,STR0113) //"Este extrato estแ encerrado" //"Conciliacao Financeira"
	Return(nil)
Endif

// Se os valores informados e associados nao estiverem iguais, nao pode executar a conciliacao financeira
If ! HS_VldConc()
	Return(.f.)
EndIf

// Verifica se hแ saldo em RA's suficiente para conciliar.
cQry := " SELECT  SUM(E1_SALDO) SALDO " + Chr(13)+Chr(10)
cQry += "   FROM "+RetSqlName("SE1")+" SE1, "+RetSqlName("GA9")+" GA9, "+RetSqlName("GE0")+" GE0 " + Chr(13)+Chr(10)
cQry += "  WHERE SE1.D_E_L_E_T_ <> '*' AND " + Chr(13)+Chr(10)
cQry += "        GA9.D_E_L_E_T_ <> '*' AND " + Chr(13)+Chr(10)
cQry += "        GE0.D_E_L_E_T_ <> '*' AND " + Chr(13)+Chr(10)

cQry += "        E1_FILIAL  = '"+xFilial("SE1")+"'  AND " + Chr(13)+Chr(10)
cQry += "        GA9_FILIAL = '"+xFilial("GA9")+"'  AND " + Chr(13)+Chr(10)
cQry += "        GE0_FILIAL = '"+xFilial("GE0")+"'  AND " + Chr(13)+Chr(10)

cQry += "        GA9_CODCON = '"+GE0->GE0_CODCON+"' AND " + Chr(13)+Chr(10)
cQry += "        GE0_NUMEXT = '"+GE0->GE0_NUMEXT+"' AND " + Chr(13)+Chr(10)
cQry += "        E1_CLIENTE = GA9_CODCLI            AND " + Chr(13)+Chr(10)
cQry += "        E1_LOJA    = GA9_LOJA              AND " + Chr(13)+Chr(10)
cQry += "        E1_TIPO    = 'RA' "

cQry := ChangeQuery(cQry)

dbUseArea(.t.,"TOPCONN",TcGenQry(,,cQry),"TRB",.f.,.f. )

nSaldoRA := TRB->SALDO

dbCloseArea()

If nSaldoRa < ( GE0->GE0_VLCONI - GE0->GE0_VLGLOI )
	HS_MsgInf(STR0085 + " " + ; //"O saldo dos Recebimentos Antecipados (Titulos tipo RA) ้ menor que o valor informado no extrato."
	STR0086,STR0065,STR0113) //"Extrato nใo conciliado","Atencao" //"Conciliacao Financeira"
	Return(.f.)
EndIf

// Cria Tabela com o recno de todos os RAs com Saldo
cQry := " SELECT  SE1.R_E_C_N_O_ TRB_RECNO " + Chr(13)+Chr(10)
cQry += "   FROM "+RetSqlName("SE1")+" SE1, "+RetSqlName("GA9")+" GA9, "+RetSqlName("GE0")+" GE0 " + Chr(13)+Chr(10)
cQry += "  WHERE SE1.D_E_L_E_T_ <> '*' AND " + Chr(13)+Chr(10)
cQry += "        GA9.D_E_L_E_T_ <> '*' AND " + Chr(13)+Chr(10)
cQry += "        GE0.D_E_L_E_T_ <> '*' AND " + Chr(13)+Chr(10)

cQry += "        E1_FILIAL  = '"+xFilial("SE1")+"'  AND " + Chr(13)+Chr(10)
cQry += "        GA9_FILIAL = '"+xFilial("GA9")+"'  AND " + Chr(13)+Chr(10)
cQry += "        GE0_FILIAL = '"+xFilial("GE0")+"'  AND " + Chr(13)+Chr(10)

cQry += "        GA9_CODCON = '"+GE0->GE0_CODCON+"' AND " + Chr(13)+Chr(10)
cQry += "        GE0_NUMEXT = '"+GE0->GE0_NUMEXT+"' AND " + Chr(13)+Chr(10)
cQry += "        E1_CLIENTE = GA9_CODCLI            AND " + Chr(13)+Chr(10)
cQry += "        E1_LOJA    = GA9_LOJA              AND " + Chr(13)+Chr(10)
cQry += "        E1_TIPO    = 'RA' "

cQry := ChangeQuery(cQry)
IF SELECT("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
EndIf
dbUseArea(.t.,"TOPCONN",TcGenQry(,,cQry),"TRB",.f.,.f. )
dbGoTop()

nOpcA := 0
DEFINE MSDIALOG oDlgC TITLE OemToAnsi(STR0087) From 07,0 to 17, 85 of oMainWnd //"Concilia็ใo Financeira"
Enchoice(cAlias, nReg, 2,,,,, {15, 01, 77, 336},,,,,)
ACTIVATE MSDIALOG oDlgC CENTERED ON INIT EnchoiceBar(oDlgC, {|| nOpcA := 1, oDlgC:End()}, ;
{|| nOpcA := 0, oDlgC:End()}  )

If nOpcA == 0
	Return(nil)
EndIf

// Faz a compensacao dos RA's
DbSelectArea("GCZ")
DbSetOrder(5)
DbSeek(xFilial("GCZ") + GE0->GE0_NUMEXT)

cParc := FS_Ret1Tit(GCZ->GCZ_SERIE, GCZ->GCZ_NRFATU, GCZ->GCZ_TPNOTA)

// Analisa todas as guias que estao associadas a este extrato
While !Eof() .and. GCZ->GCZ_NREXTC == GE0->GE0_NUMEXT
	
	// Nao tem titulo gerado ainda
	If Empty(GCZ->GCZ_NRFATU)
		dbSkip()
		Loop
	Endif
	
	// Posiciona no Titulo principal
	dbSelectArea("SE1")
	dbSetOrder(1)
	
	// Se nao encontrou o titulo, vai gravar no log para posterior impressao
	If ! dbSeek(xFilial("SE1") + GCZ->GCZ_SERIE + GCZ->GCZ_NRFATU + cParc + GCZ->GCZ_TPNOTA)
		dbSelectArea("GCZ")
		dbSkip()
		cParc := FS_Ret1Tit(GCZ->GCZ_SERIE, GCZ->GCZ_NRFATU, GCZ->GCZ_TPNOTA)
		Loop
	EndIf
	
	// Titulo com saldo zero nao faz nada
	// Vai procurar a proxima parcela do titulo informado no GCZ - VER IF DBSEEK() ACIMA
	If SE1->E1_SALDO == 0
		cParc := Soma1(cParc, TAMSX3("E1_PARCELA")[1])
		Loop
	EndIf
	
	// Recno e Saldo do Titulo Principal
	nRecCR   := SE1->(Recno())
	nSaldoCR := SE1->E1_SALDO - GCZ->GCZ_VALGLO
	
	// Somente faz a compensacao do titulo se o saldo a compensar for maior do que zero
	If nSaldoCR > 0
		
		// Posiciona na proxima RA com Saldo
		dbSelectArea("TRB")
		dbgotop()
		While ! Eof()
			SE1->( dbGoTo( TRB->TRB_RECNO )	)
			If SE1->E1_SALDO == 0
				dbSkip()
				loop
			EndIf
			Exit
		Enddo
		
		// Nao hแ mais nenhuma RA com saldo. Deve sair da rotina
		dbSelectArea("SE1")
		If SE1->E1_SALDO == 0
			Exit
		EndIf
		
		// Recno e Saldo da RA
		nRecRA   := SE1->(Recno())
		nSaldoRA := SE1->E1_SALDO
		
		// Se o saldo da RA for menor que o saldo do titulo principal
		// o valor a compensar deve ser o saldo da RA, caso contrario deve ser
		// o saldo do titulo principal
		If nSaldoRA < nSaldoCR
			nSaldoCR := nSaldoRA
		EndIf
		
		// Vai para o tํtulo principal
		dbGoTo(nRecCR)
		
		// Faz a compensacao do titulo
		aTitulo    := { 0, 0, 0 }
		aCompensar := { { nRecRA, nSaldoCR, 0, nil, nil, nil, nil, nil } }
		FaCmpCR(aTitulo,aCompensar,.F.,.F.)
		
		// Vai para o tํtulo principal
		dbGoTo(nRecCR)
		
	EndIf
	
	// Se o saldo do titulo for maior do que zero, significa que a RA foi compensada integralmente, mas o
	// titulo principal ainda nao. Por isso, nao vai para o proximo titulo no GCZ.
	nSaldoCR := SE1->E1_SALDO - GCZ->GCZ_VALGLO
	
	If nSaldoCR > 0
		Loop
	EndIf
	
	// Se houver glosa, gera o titulo de abatimento do saldo restante do titulo e faz a baixa
	If GCZ->GCZ_VALGLO > 0 .and. SE1->E1_SALDO > 0
		cPrfTit  := SE1->E1_PREFIXO
		cNumTit  := SE1->E1_NUM
		cParcTit := SE1->E1_PARCELA
		cTipoTit := "AB-"
		cNatTit  := SE1->E1_NATUREZ
		cCliTit  := SE1->E1_CLIENTE
		cLojaTit := SE1->E1_LOJA
		nValTit  := SE1->E1_SALDO
		dVencTit := SE1->E1_VENCTO
		cHisTit  := STR0088 + GCZ->GCZ_NREXTC //"Glosa Extrato "
		
		HS_MkTitCr( cPrfTit, cNumTit, cParcTit, cTipoTit, cNatTit, cCliTit, cLojaTit, nValTit, dVencTit, cHisTit, "HSPAHM38" )
		
		// Faz a baixa da glosa do titulo (AB-)
		dbGoTo(nRecCR)
		
		aTitBx := { SE1->E1_SALDO, 0, 0 }
		aDadBx := { iif(SE1->E1_PORTADO # "0", "NOR", "DAC"),;
		SE1->E1_PORTADO, SE1->E1_AGEDEP, SE1->E1_CONTA, dDataBase, dDataBase, STR0089,; //"Glosa-Conc.Extrato"
		0, 0, 0, 0, nValTit }
		FaBaixaCR(aTitBx,aDadBx,.f.,.f.,.f.)
	EndIf
	
	cParc := Soma1(cParc, TAMSX3("E1_PARCELA")[1])
	
End

// FAZ A COMPENSACAO DOS TITULOS PROVISORIOS
DbSelectArea("GF0")
DbSetOrder(3)
DbSeek(xFilial("GF0") + GE0->GE0_NUMEXT)

cParc := FS_Ret1Tit(GF0->GF0_SERIE, GF0->GF0_NRFATU, "PR ")

// Analisa todas as guias que estao associadas a este extrato
While !Eof() .and. GF0->GF0_NREXTC == GE0->GE0_NUMEXT
	
	// Nao tem titulo gerado ainda
	If Empty(GF0->GF0_NRFATU)
		dbSkip()
		Loop
	Endif
	
	// Posiciona no Titulo principal
	dbSelectArea("SE1")
	dbSetOrder(1)
	
	// Se nao encontrou o titulo, vai gravar no log para posterior impressao
	If ! dbSeek(xFilial("SE1")+GF0->GF0_SERIE + GF0->GF0_NRFATU + cParc + "PR ")
 	dbSelectArea("GF0")
		dbSkip()
		cParc := FS_Ret1Tit(GF0->GF0_SERIE, GF0->GF0_NRFATU, "PR ")
		Loop
	EndIf
	
	// Titulo com saldo zero nao faz nada
	If SE1->E1_SALDO == 0
		cParc := Soma1(cParc, TAMSX3("E1_PARCELA")[1])
		Loop
	EndIf
	
	// Recno e Saldo do Titulo Provisorio
	nRecCR   := SE1->(Recno())
	nSaldoCR := SE1->E1_SALDO - GF0->GF0_VALPER
	
	// Somente faz a compensacao do titulo se o saldo a compensar for maior do que zero
	If nSaldoCR > 0
		
		// Posiciona na proxima RA com Saldo
		dbSelectArea("TRB")
		dbgotop()
		While ! Eof()
			SE1->( dbGoTo( TRB->TRB_RECNO )	)
			If SE1->E1_SALDO == 0
				dbSkip()
				loop
			EndIf
			Exit
		Enddo
		
		// Nao hแ mais nenhuma RA com saldo. Deve sair da rotina
		dbSelectArea("SE1")
		If SE1->E1_SALDO == 0
			Exit
		EndIf
		
		// Recno e Saldo da RA
		nRecRA   := SE1->(Recno())
		nSaldoRA := SE1->E1_SALDO
		
		// Se o saldo da RA for menor que o saldo do titulo principal
		// o valor a compensar deve ser o saldo da RA, caso contrario deve ser
		// o saldo do titulo principal
		If nSaldoRA < nSaldoCR
			nSaldoCR := nSaldoRA
		EndIf
		
		// Vai para o tํtulo principal
		dbGoTo(nRecCR)
		
		// Verifica se ja existe titulo igual
		cPrefDP := SE1->E1_PREFIXO
		cNumDP  := SE1->E1_NUM
		cParcDP := SE1->E1_PARCELA
		
		// Passa o titulo de provisorio para duplicata
		RecLock("SE1",.F.)
		SE1->E1_TIPO := "DP "
		MsUnlock()
		// Faz a compensacao do titulo
		aTitulo    := { 0, 0, 0 }
		aCompensar := {{ nRecRA, nSaldoCR, 0, nil, nil, nil, nil, nil }}
		faCmpCR(aTitulo,aCompensar,.F.,.F.)
		
		// Vai para o tํtulo principal
		dbSelectArea("SE1")
		dbGoTo(nRecCR)
		
		// Se o saldo do titulo for maior do que zero, significa que a RA foi compensada integralmente, mas o
		// titulo principal ainda nao. Por isso, nao vai para o proximo titulo no GF0.
		nSaldoCR := SE1->E1_SALDO - GF0->GF0_VALPER
		
		If nSaldoCR > 0
			Loop
		EndIf
		
		// Se hover glosa, gera o titulo de abatimento do saldo restante do titulo e faz a baixa
		If GF0->GF0_VALPER > 0 .and. SE1->E1_SALDO > 0
			cPrfTit  := SE1->E1_PREFIXO
			cNumTit  := SE1->E1_NUM
			cParcTit := SE1->E1_PARCELA
			cTipoTit := "AB-"
			cNatTit  := SE1->E1_NATUREZ
			cCliTit  := SE1->E1_CLIENTE
			cLojaTit := SE1->E1_LOJA
			nValTit  := SE1->E1_SALDO
			dVencTit := SE1->E1_VENCTO
			cHisTit  := STR0090+GF0->GF0_NUMREC //"Glosa Rec. "
			
			
			HS_MkTitCr( cPrfTit, cNumTit, cParcTit, cTipoTit, cNatTit, cCliTit, cLojaTit, nValTit, dVencTit, cHisTit, "HSPAHM38" )
			
			// Faz a baixa da glosa do titulo (AB-)
			dbGoTo(nRecCR)
			
			aTitBx := { 0, 0, 0 }
			aDadBx := { iif(SE1->E1_PORTADO # "0", "NOR", "DAC"),;
			SE1->E1_PORTADO, SE1->E1_AGEDEP, SE1->E1_CONTA, dDataBase, dDataBase, STR0091+GF0->GF0_NUMREC,; //"Glosa-Rec:"
			0, 0, 0, 0, nValTit }
			FaBaixaCR(aTitBx,aDadBx,.f.,.f.,.f.)
		EndIf
	EndIf
	
	cParc := Soma1(cParc, TAMSX3("E1_PARCELA")[1])
Enddo

dbSelectArea("TRB")
dbCloseArea()

dbSelectArea("GE0")
RecLock("GE0", .F.)
GE0->GE0_STATUS := "3"   //Encerrado
MsUnlock()

HS_MsgInf(STR0092,STR0065,STR0113) //"Extrato encerrado com sucesso!","ATENCAO" //"Conciliacao Financeira"

Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38CVirบ Autor ณ Cibele Peria       บ Data ณ 15/04/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Faz a inicializacao padrao do campo virtual GF7_NRFATU     บฑฑ
ฑฑบ          ณ com o conteudo da GCZ ou da GF0.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38CVir()
Local cNrFatu := ""
If Empty(GF7->GF7_NRRECO)
	cNrFatu := Posicione("GCZ", 1, xFilial("GCZ")+GF7->GF7_NRSEQG, "GCZ_NRFATU")
Else
	cNrFatu := Posicione("GF0", 1, xFilial("GF0")+GF7->GF7_NRRECO, "GF0_NRFATU")
Endif
Return(cNrFatu)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38VlFrบ Autor ณ Cibele Peria       บ Data ณ 15/04/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacoes das perguntas                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M38VlF()
 If !Empty(mv_par01)
 	cGCZNrFatu := mv_par01
 Endif
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_m38leg บAutor  ณ Alessandro Freire  บ Data ณ  27/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda                                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_m38Leg()
BrwLegenda(cCadastro, STR0012, {{'BR_VERDE'   , STR0086}, ; //"Legenda"###"Extrato nใo conciliado"
{'BR_AMARELO' , STR0093    }, ; //"Extrato conciliado"
{'BR_VERMELHO', STR0094}}) //"Extrato com concilia็ใo financeira"
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GETREC บAutor  ณAlessandro Freire   บ Data ณ  29/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRecupera os detalhes de cada recurso da getdados e os grava บฑฑ
ฑฑบ          ณno array de retorno.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GETREC( aHeadRec, aColsRec, cNumExt )

Local nGF0_NUMREC := aScan( aHeadRec, {|x| x[2] == "GF0_NUMREC" } )
Local cNumRec     := ""
Local cChave      := ""
Local cCond       := ""

Local aHeadGF5 := {} 
Local aColsGF5 := {}
Local nUGF5    := 0

Local aHeadGF6 := {} 
Local aColsGF6 := {}
Local nUGF6    := 0

Local aHeadGF7 := {} 
Local aColsGF7 := {}
Local nUGF7    := 0

Local nGf5     := 0
Local nGf6     := 0
Local nGf7     := 0

Local aDetalhe := {}
Local nLoop 


For nLoop := 1 to Len( aColsRec )

	aHeadGF5 := {} 
 aColsGF5 := {}
 nUGF5    := 0

 aHeadGF6 := {} 
 aColsGF6 := {}
 nUGF6    := 0

 aHeadGF7 := {} 
 aColsGF7 := {}
 nUGF7    := 0
 
 cNumRec  := aColsRec[nLoop, nGF0_NUMREC]
 cChave   := cNumRec

// cCond    := "GF5_NREXTC = '" + cNumExt + "' AND "
 cCond    := "GF5_NUMREC = '" + cNumRec + "' "
	nGF5     := HS_BDados("GF5", @aHeadGF5, @aColsGF5, @nUGF5, 2, cChave, cCond, , , , , , .F., , , .T.)

// cCond    := "GF6_NREXTC = '" + cNumExt + "' AND "
 cCond    := "GF6_NUMREC = '" + cNumRec + "' "
	nGF6     := HS_BDados("GF6", @aHeadGF6, @aColsGF6, @nUGF6, 2, cChave, cCond, , , , , , .F., , , .T.)
	
// cCond    := "GF7_NREXTC = '" + cNumExt + "' AND "
 cCond    := "GF7_NUMREC = '" + cNumRec + "' "
	nGF7     := HS_BDados("GF7", @aHeadGF7, @aColsGF7, @nUGF7, 2, cChave, cCond, , , , , , .F., , , .T.)
	
	AAdd(aDetalhe, { aHeadGF5, aColsGF5, nUGF5, ;
	                 aHeadGF6, aColsGF6, nUGF6, ;
	                 aHeadGF7, aColsGF7, nUGF7  } )
	                 
Next nLoop

Return( aDetalhe )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfs_chgrec บAutor  ณ Alessandro Freire  บ Data ณ  29/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza as getdados de detalhe dos recursos                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Associacao de recursos                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_ChgRec( nPos, oGF5, oGF6, oGF7, oFolder, aDetRec )

oGF5:SetArray(aDetRec[nPos,2])
oGF5:oBrowse:Refresh()
oFolder:aDialogs[1]:lActive := (aDetRec[nPos,3] > 0)
	
oGF6:SetArray(aDetRec[nPos,5])
oGF6:oBrowse:Refresh()
oFolder:aDialogs[2]:lActive := (aDetRec[nPos,6] > 0)
	
oGF7:SetArray(aDetRec[nPos,8])
oGF7:oBrowse:Refresh()
oFolder:aDialogs[3]:lActive := (aDetRec[nPos,9] > 0)
	
oFolder:Refresh()
SYSREFRESH()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38ATE บAutor  ณAlessandro Freire   บ Data ณ  04/30/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o NUMERO DE ATENDIMENTO DA GUIA                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ INICIALIZADOR PADRAO DAS TABELAS GF5,6 E 7                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_M38ATE( cNrSeqG )
Local cAte := Posicione( "GCZ",1,xFilial("GCZ")+cNrSeqG, "GCZ_REGATE" )
Return( cAte )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38GUIAบAutor  ณAlessandro Freire   บ Data ณ  04/30/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o NUMERO DA GUIA DE ATENDIMENTO                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ INICIALIZADOR PADRAO DAS TABELAS GF5,6 E 7                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_M38GUIA( cNrSeqG )
Local cGuia := Posicione( "GCZ",1,xFilial("GCZ")+cNrSeqG, "GCZ_NRGUIA" )
Return( cGuia )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38PAC บAutor  ณAlessandro Freire   บ Data ณ  04/30/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o nome do paciente da GUIA                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ INICIALIZADOR PADRAO DAS TABELAS GF5,6 E 7                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_M38PAC( cNrSeqG )

Local cAte := Posicione( "GCZ",1,xFilial("GCZ")+cNrSeqG, "GCZ_REGATE" )
Local cPac := Posicione( "GCY",1,xFilial("GCY")+cAte   , "GCY_NOME"   )

Return( cPac )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38DATEบAutor  ณAlessandro Freire   บ Data ณ  04/30/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a DATA DE ATENDIMENTO DA GUIA                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ INICIALIZADOR PADRAO DAS TABELAS GF5,6 E 7                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_M38DATE( cNrSeqG )

Local cAte  := Posicione( "GCZ",1,xFilial("GCZ")+cNrSeqG, "GCZ_REGATE" )
Local cDAte := Posicione( "GCY",1,xFilial("GCY")+cAte   , "GCY_DATATE" )

Return( cDAte )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M38HATEบAutor  ณAlessandro Freire   บ Data ณ  04/30/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a HORA DE ATENDIMENTO DA GUIA                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ INICIALIZADOR PADRAO DAS TABELAS GF5,6 E 7                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_M38HATE( cNrSeqG )

Local cAte  := Posicione( "GCZ",1,xFilial("GCZ")+cNrSeqG, "GCZ_REGATE" )
Local cHAte := Posicione( "GCY",1,xFilial("GCY")+cAte   , "GCY_HORATE" )

Return( cHAte )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_SeqMov บ Autor ณ Cibele Peria       บ Data ณ 10/09/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta codigo sequencial da movimentacao                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_SeqMov(cCodOld, nOper)
Return(STRZERO(VAL(cCodOld)+nOper, len(cCodOld)))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AtuGG7 บAutor  ณDaniel peixoto      บ Data ณ  11/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava/Limpa campo GG7_NUMEXT para itens do procedimento     บฑฑ
ฑฑบ          ณdo tipo pacote                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_AtuGG7(cTipo, cSeqGE7, cNumExt)
Local aAreaOld := GetArea()
 
 DbSelectArea("GG7")
 DbSetOrder(4)//SEQGE7
 If DbSeek(xFilial("GG7") + cSeqGE7)
  While !Eof() .and. GG7->GG7_FILIAL == xFilial("GG7") .and. GG7->GG7_SEQGE7 == cSeqGE7
  	RecLock("GG7", .F.)
    GG7->GG7_STATUS := IIF(cTipo == "Assoc", "1", " ")  //Associado ou Aberto
    GG7->GG7_DATSTA := dDataBase
    GG7->GG7_HORSTA := Time()
    GG7->GG7_NREXTC := IIF(cTipo == "Assoc", cNumExt, SPACE(LEN(GG7_NREXTC)) )
   	GG7->GG7_LOGARQ := HS_LogArq()
  	MsUnlock()
  	DbSkip()
  EndDo	
 EndIf  	
	
 RestArea(aAreaOld)

Return(Nil)  

Static Function FS_Ret1Tit(cPrefixo, cNum, cTipo)
 Local aAreaOld := getArea()
 Local c1Parc   := "", cSql := ""

 cSql := "SELECT MIN(E1_PARCELA) PARCELA " 
 cSql += " FROM " + RetSqlName("SE1") + " SE1 " 
 cSql += " WHERE SE1.D_E_L_E_T_ <> '*' AND SE1.E1_FILIAL = '" + xFilial("SE1") + "'"
 cSql += " AND SE1.E1_PREFIXO = '" + cPrefixo + "' "
 cSql += " AND SE1.E1_NUM     = '" + cNum     + "' "
 cSql += " AND SE1.E1_TIPO    = '" + cTipo    + "' "

 cSql := ChangeQuery(cSql)

 TCQuery cSql New Alias "QRY"
 DbSelectArea("QRY")

 c1Parc := PADR(QRY->PARCELA, TAMSX3("E1_PARCELA")[1])
  
 DbCloseArea()

 RestArea(aAreaOld)

Return(c1Parc)