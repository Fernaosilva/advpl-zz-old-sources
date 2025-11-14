#INCLUDE "MNTR980.ch"
#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR980  ³ Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Documentos Pagos no Período		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TS0 - Documentos                                            ³±±
±±³          ³TS1 - Doctos Obrigatorios por Veiculo                       ³±±
±±³          ³TS2 - Documentos a Pagar                                    ³±±
±±³          ³TS8 - Honorarios de Despachante                             ³±±
±±³          ³SA2 - Fornecedores                                          ³±±
±±³          ³TS4 - Servicos Despachantes                                 ³±±
±±³          ³ST9 - Bens                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR980()
Local WNREL      := "MNTR980"
Local LIMITE     := 132
Local cDESC1     :=	STR0001+; //"O relatório permitirá filtrar por documento, filial, período e UF. Totalizará os valores "
							STR0002 //"pagos"
Local cDESC2     := ""
Local cDESC3     := ""
Local cSTRING    := "TS2"
Private cCadastro := OemtoAnsi(STR0003) //"Relatório de Documentos Pagos no Período"
Private cPerg     := "MNR980"
Private aPerg     := {}
Private NOMEPROG := "MNTR980"
Private TAMANHO  := "G"
Private aRETURN  := {STR0004,1,STR0005,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := STR0003 //"Relatório de Documentos Pagos no Período"
Private nTIPO    := 0
Private nLASTKEY := 0
Private CABEC1,CABEC2
Private aVETINR := {}
Private lFilial
Private lGera := .t.
          
SETKEY(VK_F9, {|| NGVersao("MNTR980",2)})

DbSelectarea("SX1")
DbSetorder(01)
If !Dbseek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
   AAdd(aPerg, {"De Data            ?","D",08,0,"NaoVazio()","","G","","","","","","","¿De Fecha            ?","From Date          ?"}) //"De Data            ?"
   AAdd(aPerg, {"Ate Data           ?","D",08,0,"(mv_par02 >= mv_par01) .And. NaoVazio()","","G","","","","","","","¿A Fecha           ?","To Date            ?"}) //"Ate Data           ?"
 	AAdd(aPerg, {"De Filial          ?","C",02,0,"MNT980FL(1)","DLB","G","","","","","","","¿De Sucursal          ?","From Branch        ?"}) //"De Filial          ?"
	AAdd(aPerg, {"Ate Filial         ?","C",02,0,"MNT980FL(2)","DLB","G","","","","","","","¿A Sucursal         ?","To Branch          ?"}) //"Ate Filial         ?"
	AAdd(aPerg, {"UF                 ?","C",02,0,"If(Empty(Mv_Par05),.T., ExistCpo('SX5','12'+Mv_Par05))","12","G","","","","","","","¿UF                 ?","State              ?"}) //"UF                 ?"
   AAdd(aPerg, {"De Documento       ?","C",06,0,"If(Empty(Mv_Par06),.T., ExistCpo('TS0',Mv_Par06))","TS0","G","","","","","","","¿De Documento       ?","From Document      ?"}) //"De Documento       ?"
   AAdd(aPerg, {"Até Documento      ?","C",06,0,"If(atecodigo('TS0',Mv_Par06,Mv_Par07),.T.,.F.)","TS0","G","","","","","","","¿A Documento      ?","To Document        ?"}) //"Até Documento      ?"

   NGchksx1(cperg,aperg)
Endif

Pergunte(cPERG,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL:=SetPrint(cSTRING,WNREL,cPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")
If nLASTKEY = 27
   Set Filter To
   DbSelectArea("TS2")
   Return
EndIf
SetDefault(aReturn,cSTRING)
Processa({|lEND| MNTR980IMP(@lEND,WNREL,TITULO,TAMANHO)},STR0014) //"Processando Registros..."
Dbselectarea("TS2")

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNTR980Imp| Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada do Relat¢rio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR980                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR980Imp(lEND,WNREL,TITULO,TAMANHO)
Local nAcu := 0
Private cFil := "", cFornec := "", cServic := "", lFirst := .T.
Private li := 80 ,m_pag := 1
Private cRODATXT := ""
Private nCNTIMPR := 0
Private nQtd := 0

aDBF :=	{{"FILIAL"	, "C", 02,0},;
			 {"DOCTO"	, "C", 06,0},;
			 {"DTEMIS"	, "D", 08,0},;
        	 {"PLACA"	, "C", 06,0},;
        	 {"CODBEM"	, "C", 16,0},;
        	 {"NOMBEM"	, "C", 30,0},;
        	 {"UF"		, "C", 02,0},;
        	 {"PARCEL"	, "C", 01,0},;
        	 {"DTPGTO"	, "D", 08,0},;
        	 {"DTVENC"	, "D", 08,0},;
        	 {"NOTFIS"	, "C", 06,0},;
        	 {"VALDOC"	, "N", 09,2},;
        	 {"DTPGFO"	, "D", 08,0},;
        	 {"DTEMFO"	, "D", 08,0},;
        	 {"FORNEC"	, "C", TAMSX3("A2_COD")[1],0},;
        	 {"NOMFOR"	, "C", 30,0},;
        	 {"LOJA"		, "C", TAMSX3("A2_LOJA")[1],0},;
        	 {"CODSER"	, "C", 06,0},;
        	 {"NOMSER"	, "C", 30,0},;
        	 {"VALFOR"	, "N", 09,2}}

cARQ1 := CriaTrab(aDBF)
cIndR9801 := Left(cArq1,7)+"A"
cIndR9802 := Left(cArq1,7)+"B"
dbUseArea(.T.,,cARQ1,"TRB",.f.)

IndRegua("TRB",cIndR9801,"FILIAL+FORNEC+CODSER+CODBEM+DOCTO+DTOS(DTVENC)",,,STR0015) //"Selecionando Registros..."
IndRegua("TRB",cIndR9802,"FILIAL",,,STR0015) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndR9801 + OrdBagExt())
dbSetIndex(cIndR9802 + OrdBagExt())

MsgRun(OemToAnsi(STR0016),OemToAnsi(STR0017),{|| MNTR980TMP()}) //"Processando Arquivo..."###"Aguarde"

If !lGera
	DbSelectArea("TRB")
	Use
	FErase(cARQ1 + GetDbExtension())
	FErase(cIndR9801 + OrdBagExt())
	FErase(cIndR9802 + OrdBagExt())
	Return .f.
Endif
/* 
0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
***************************************************************************************************************************************************************************
    Docto.  Dt.Emissão  Placa     Bem               Nome                            UF  Parc.  Dt.Pgto.    Dt.Venc.    NF           Valor
***************************************************************************************************************************************************************************
Filial: XX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

  Fornecedor: XXXXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  Loja: XX    Dt.Pgto: 99/99/9999

    Servico: XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXX

    XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
    XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
    XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
    XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
    XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99

                                                                                                             Total Geral:    9.999.999,99
/*/

Cabec1 := STR0018 //"    Docto.  Dt.Emissão  Placa     Bem               Nome                            UF  Parc.  Dt.Pgto.    Dt.Venc.    NF           Valor"
Cabec2 := ""

cFil := " "
cFornec := " "
cServic := " "
lFirst := .T.
dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()
ProcRegua(Reccount())
While !Eof()
	IncProc()

	Somalinha()
	
	@ Li,004		Psay TRB->DOCTO
	@ Li,012		Psay TRB->DTEMIS
	@ Li,024		Psay TRB->PLACA
	@ Li,034		Psay TRB->CODBEM
	@ Li,052		Psay TRB->NOMBEM
	@ Li,084		Psay TRB->UF
	@ Li,092		Psay TRB->PARCEL
	@ Li,095		Psay TRB->DTPGFO
	@ Li,107		Psay TRB->DTVENC
	@ Li,119		Psay TRB->NOTFIS
	@ Li,127		Psay TRB->VALDOC Picture "@E 999,999.99"
	
	nAcu += TRB->VALDOC
             
	DbSelectArea("TRB")
	DbSkip()
End

NgSomaLi(58)
NgSomaLi(58)
@ Li,109		Psay STR0019 //"Total Geral"
@ Li,125		Psay nAcu Picture "@E 9,999,999.99"

DbSelectArea("TRB")
Use
FErase(cARQ1 + GetDbExtension())
FErase(cIndR9801 + OrdBagExt())
FErase(cIndR9802 + OrdBagExt())

RODA(nCNTIMPR,cRODATXT,TAMANHO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("TS2")
Set Filter To
Set Device To Screen
If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(WNREL)
EndIf
MS_FLUSH()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNTR980TMP| Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Geracao do arquivo temporario                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA980                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR980TMP()
Local cAliasQry := ""

cAliasQry := "TETS2"

cQuery := "	SELECT TS2.TS2_FILIAL, TS2.TS2_DOCTO, TS2.TS2_PLACA, TS2.TS2_CODBEM, ST9.T9_NOME, "
cQuery += "	TS2.TS2_PARCEL, TS2.TS2_DTPGTO, TS2.TS2_DTVENC, TS2.TS2_NOTFIS, TS2.TS2_VALOR, "
cQuery += "	TS8.TS8_DTPGTO, TS8.TS8_DTEMIS, TS8.TS8_FORNEC, SA2.A2_NOME, TS8.TS8_LOJA, TS8.TS8_SERVIC, "
cQuery += "	TS4.TS4_DESCRI,TS8.TS8_VALOR, TS2.TS2_UFEMIS, TS2.TS2_DTEMIS "
cQuery += "	FROM " + RetSQLName("TS2") + " TS2 "
cQuery += "	JOIN " + RetSQLName("ST9") + " ST9 ON ST9.T9_CODBEM = TS2.TS2_CODBEM "
cQuery += "	AND ST9.D_E_L_E_T_ <> '*' "
cQuery += "	JOIN " + RetSQLName("TS8") + " TS8 ON TS8.TS8_CODBEM = TS2.TS2_CODBEM "
cQuery += "	AND TS8.TS8_DOCTO = TS2.TS2_DOCTO "
cQuery += "	AND TS8.TS8_DTEMIS = TS2.TS2_DTPGTO "
cQuery += " AND TS8.TS8_DTVENC = TS2.TS2_DTVENC "
cQuery += "	AND TS8.D_E_L_E_T_ <> '*' "
cQuery += "	JOIN " + RetSQLName("SA2") + " SA2 ON SA2.A2_COD = TS8.TS8_FORNEC "
cQuery += "	AND SA2.A2_LOJA = TS8.TS8_LOJA "
cQuery += "	AND SA2.D_E_L_E_T_ <> '*' "
cQuery += "	JOIN " + RetSQLName("TS4") + " TS4 ON TS4.TS4_CODSDP = TS8.TS8_SERVIC "
cQuery += "	AND TS4.D_E_L_E_T_ <> '*' "
cQuery += "	WHERE TS2.TS2_DTVENC BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"'"
cQuery += "	AND TS2.TS2_FILIAL BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery += "	AND TS2.TS2_DOCTO BETWEEN '"+mv_par06+"' AND '"+mv_par07+"'"
cQuery += "	AND TS2.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY TS2.TS2_FILIAL, TS2.TS2_DOCTO, TS2.TS2_DTVENC "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

dbSelectArea(cAliasQry)
dbGoTop()
While (cAliasQry)->( !Eof() )

	If !Empty(Mv_Par05) .And. Mv_Par05 <> (cAliasQry)->TS2_UFEMIS
		(cAliasQry)->(dbSkip())
		Loop
	EndIf

	dbSelectArea("TRB")
	dbSetOrder(1)
	RecLock("TRB", .T.)
	TRB->FILIAL 	:= (cAliasQry)->TS2_FILIAL
	TRB->DOCTO		:= (cAliasQry)->TS2_DOCTO
	TRB->DTEMIS		:= STOD((cAliasQry)->TS2_DTEMIS)
	TRB->PLACA		:= (cAliasQry)->TS2_PLACA
	TRB->CODBEM		:= (cAliasQry)->TS2_CODBEM
	TRB->NOMBEM		:= SubStr((cAliasQry)->T9_NOME,1,30)
	TRB->UF			:= (cAliasQry)->TS2_UFEMIS
	TRB->PARCEL		:= (cAliasQry)->TS2_PARCEL
	TRB->DTPGTO		:= STOD((cAliasQry)->TS2_DTPGTO)
	TRB->DTVENC		:= STOD((cAliasQry)->TS2_DTVENC)
	TRB->NOTFIS		:= (cAliasQry)->TS2_NOTFIS
	TRB->VALDOC		:= (cAliasQry)->TS2_VALOR
	TRB->DTPGFO		:= STOD((cAliasQry)->TS8_DTPGTO)
	TRB->DTEMFO		:= STOD((cAliasQry)->TS8_DTEMIS)
	TRB->FORNEC		:= (cAliasQry)->TS8_FORNEC
	TRB->NOMFOR		:= SubStr((cAliasQry)->A2_NOME,1,30)
	TRB->LOJA		:= (cAliasQry)->TS8_LOJA
	TRB->CODSER		:= (cAliasQry)->TS8_SERVIC
	TRB->NOMSER		:= SubStr((cAliasQry)->TS4_DESCRI,1,30)
	TRB->VALFOR		:= (cAliasQry)->TS8_VALOR

	MsUnLock("TRB")
	(cAliasQry)->(dbSkip())
End

(cAliasQry)->(dbCloseArea())
dbSelectArea("TRB")
dbGoTop()
If Eof()
	MsgInfo(STR0020,STR0021) //"Não existem dados para montar o Relatório!"###"Atenção!"
   TRB->(dbGoTop())
   lGera := .f.
   Return .F.
Endif

TRB->(dbGoTop())

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT980FL  ³ Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o parametro filial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR980                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT980FL(nOpc)

If Empty(mv_par03) .And. mv_par04 = 'ZZ'
	Return .t.
Else
	If nOpc == 1
		lRet := IIf(Empty(Mv_Par03),.t.,ExistCpo('SM0',SM0->M0_CODIGO+Mv_par03))
	   If !lRet
	      Return .f.
	   EndIf
	EndIf

	If nOpc == 2
	   lRet := IIF(ATECODIGO('SM0',SM0->M0_CODIGO+Mv_par03,SM0->M0_CODIGO+Mv_Par04,02),.T.,.F.)
	   If !lRet
	      Return .f.
	   EndIf
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SomaLinha ³ Autor ³ Rafael Diogo Richter  ³ Data ³23/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Controle de quebra de linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SomaLinha                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function SomaLinha()

If Li > 58
   Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
EndIf

If cFil <> TRB->FILIAL
	If lFirst
		Li++
		lFirst := .F.
	Else
		Li++
		Li++
	EndIf
	cFil := TRB->FILIAL
	
	@ Li,000		Psay STR0022 //"Filial:"
	@ Li,008		Psay TRB->FILIAL
	
	DbSelectArea("SM0")
	DbSetOrder(1)
	If MsSeek(SM0->M0_CODIGO+TRB->FILIAL)
		@ Li,011		Psay "- "+SM0->M0_FILIAL
	EndIf
EndIf

If cFornec <> TRB->FORNEC
	Li++
	Li++
	
	cFornec := TRB->FORNEC
	cServic := " "
	
	@ Li,002		Psay STR0023 //"Fornecedor:"
	@ Li,014		Psay TRB->FORNEC
	@ Li,023		Psay "- "+TRB->NOMFOR
	@ Li,057		Psay STR0024 //"Loja:"
	@ Li,063		Psay TRB->LOJA
EndIf

If cServic <> TRB->CODSER
	Li++
	Li++
	
	cServic := TRB->CODSER
	
	@ Li,004		Psay STR0025 //"Serviço:"
	@ Li,013		Psay TRB->CODSER
	@ Li,020		Psay "- "+TRB->NOMSER
	
	Li++
EndIf
          
Li++
Return .t.
