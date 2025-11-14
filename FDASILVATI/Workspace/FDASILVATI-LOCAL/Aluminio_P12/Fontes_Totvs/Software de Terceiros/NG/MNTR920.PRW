#INCLUDE "MNTR920.ch"
#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR920  ³ Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Documentos por UF de licenciamento             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TS0 - Documentos                                            ³±±
±±³          ³TS2 - Documentos a Pagar                                    ³±±
±±³          ³TS8 - Honorarios de Despachante                             ³±±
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
Function MNTR920()
Local WNREL      := "MNTR920"
Local LIMITE     := 132                                
Local aSVArea
Local cDESC1     :=	STR0001+; //"O relatório permitirá filtrar por documento, filial, período e UF. Totalizará os valores "
							STR0002 //"pagos e a pagar."
Local cDESC2     := ""
Local cDESC3     := ""
Local cSTRING    := "TS2"
Private cCadastro := OemtoAnsi(STR0003) //"Documentos por UF de Licenciamento"
Private cPerg     := "MNR920"
Private aPerg     := {}
Private NOMEPROG := "MNTR920"
Private TAMANHO  := "G"
Private aRETURN  := {STR0004,1,STR0005,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := STR0003 //"Documentos por UF de Licenciamento"
Private nTIPO    := 0
Private nLASTKEY := 0
Private CABEC1,CABEC2
Private aVETINR := {}
Private lFilial
Private lGera := .t.
Private nSizeFil := If(FindFunction("FWSizeFilial"),FwSizeFilial(),Len(TS2->TS2_FILIAL))

SETKEY(VK_F9, {|| NGVersao("MNTR920",4)})

DbSelectarea("SX1")
DbSetorder(01)
If !Dbseek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
   AAdd(aPerg, {"De Data            ?","D",08,0,"NaoVazio()","","G","","","","","","","¿De Fecha            ?","From Date          ?"}) //"De Data            ?"
   AAdd(aPerg, {"Ate Data           ?","D",08,0,"(mv_par02 >= mv_par01) .And. NaoVazio()","","G","","","","","","","¿A Fecha           ?","To Date            ?"}) //"Ate Data           ?"
 	AAdd(aPerg, {"De Filial          ?","C",nSizeFil,0,"MNT920FL(1)","DLB","G","","","","","","","¿De Sucursal          ?","From Branch        ?"}) //"De Filial          ?"
	AAdd(aPerg, {"Ate Filial         ?","C",nSizeFil,0,"MNT920FL(2)","DLB","G","","","","","","","¿A Sucursal         ?","To Branch          ?"}) //"Ate Filial         ?"
	AAdd(aPerg, {"UF                 ?","C",02,0,"If(Empty(Mv_Par05),.T., ExistCpo('SX5','12'+Mv_Par05))","12","G","","","","","","","¿UF                 ?","St                 ?"})//"UF                 ?"
   AAdd(aPerg, {"De Documento       ?","C",06,0,"If(Empty(Mv_Par06),.T., ExistCpo('TS0',Mv_Par06))","TS0","G","","","","","","","De Documento       ?","From Document      ?"}) //"De Documento       ?"
   AAdd(aPerg, {"Até Documento      ?","C",06,0,"If(atecodigo('TS0',Mv_Par06,Mv_Par07),.T.,.F.)","TS0","G","","","","","","","¿A Documento      ?","To Document        ?"}) //"Até Documento      ?"
   AAdd(aPerg, {"A Vencer           ?","N",01,0,"NaoVazio()","","C","Ambos","Vencidos","A Vencer","","","","¿Por Vencer           ?","To Fall Due        ?",; //"A Vencer           ?"###"Ambos"###"Vencidos"###"A Vencer"
														"Ambos","Vencidos","Por Vencer","","","Both","Overdue","To Fall Due","",""})
	
	AAdd(aPerg, {"A Pagar            ?","N",01,0,"NaoVazio()","","C","Ambos","Pagos","A Pagar","","","","¿Por Pagar            ?","Payable            ?",; //"A Pagar            ?"###"Ambos"###"Pagos"###"A Pagar"
 														"Ambos","Pagados","Por Pagar","","","Both","Paid","Payable","",""})

   NGchksx1(cperg,aperg)
Endif 

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03")
	If SX1->X1_TAMANHO <> nSizeFil
		RecLock("SX1",.F.)
		SX1->X1_TAMANHO := nSizeFil
		MsUnLock("SX1")
	EndIf
EndIf

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"4")
	If SX1->X1_TAMANHO <> nSizeFil
		RecLock("SX1",.F.)
		SX1->X1_TAMANHO := nSizeFil
		MsUnLock("SX1")
	EndIf
EndIf

aSVArea := SM0->(GetArea())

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

RestArea(aSVArea)

Processa({|lEND| MNTR920IMP(@lEND,WNREL,TITULO,TAMANHO)},STR0019) //"Processando Registros..."
Dbselectarea("TS2")

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNTR920Imp| Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada do Relat¢rio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR920                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR920Imp(lEND,WNREL,TITULO,TAMANHO)
Local nAcu := 0
Private li := 80 ,m_pag := 1
Private cRODATXT := ""
Private nCNTIMPR := 0
Private nQtd := 0

aDBF :=	{{"FILIAL"	, "C", nSizeFil,0},;
			 {"DOCTO"	, "C", 06,0},;
			 {"DTEMIS"	, "D", 08,0},;
        	 {"PLACA"	, "C", 08,0},;
        	 {"CODBEM"	, "C", 16,0},;
        	 {"NOMBEM"	, "C", 30,0},;
        	 {"UF"		, "C", 02,0},;
        	 {"PARCEL"	, TAMSX3("TS2_PARCEL")[3], TAMSX3("TS2_PARCEL")[1],0},;
        	 {"DTPGTO"	, "D", 08,0},;
        	 {"DTVENC"	, "D", 08,0},;
        	 {"NOTFIS"	, "C", 06,0},;
        	 {"VALDOC"	, "N", 09,2}}

cARQ1 := CriaTrab(aDBF)
cIndR9201 := Left(cArq1,7)+"A"
cIndR9202 := Left(cArq1,7)+"B"
dbUseArea(.T.,,cARQ1,"TRB",.f.)  
            
IndRegua("TRB",cIndR9201,"FILIAL+CODBEM+DOCTO+DTOS(DTVENC)",,,STR0020) //"Selecionando Registros..."
IndRegua("TRB",cIndR9202,"FILIAL",,,STR0020) //"Selecionando Registros..."
            
dbClearIndex()
dbSetIndex(cIndR9201 + OrdBagExt())
dbSetIndex(cIndR9202 + OrdBagExt())

MsgRun(OemToAnsi(STR0021),OemToAnsi(STR0022),{|| MNTR920TMP()}) //"Processando Arquivo..."###"Aguarde"

If !lGera
	DbSelectArea("TRB")
	Use
	FErase(cARQ1 + GetDbExtension())
	FErase(cIndR9201 + OrdBagExt())
	FErase(cIndR9202 + OrdBagExt())
	Return .f.
Endif

/* 
0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
***************************************************************************************************************************************************************************
Filial            Docto.  Dt.Emissão  Placa     Bem               Nome                            UF  Parc.  Dt.Pgto.    Dt.Venc.    NF           Valor
***************************************************************************************************************************************************************************

XXXXXXXXXXXX      XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
XXXXXXXXXXXX      XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
XXXXXXXXXXXX      XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
XXXXXXXXXXXX      XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99
XXXXXXXXXXXX      XXXXXX  99/99/9999  XXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XX      9  99/99/9999  99/99/9999  XXXXXX  999.999,99

                                                                                                                       Total Geral:        9.999.999,99
/*/

Cabec1 := STR0023 //"Filial            Docto.  Dt.Emissão  Placa     Bem               Nome                            UF  Parc.  Dt.Pgto.    Dt.Venc.    NF           Valor"
Cabec2 := ""

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()
ProcRegua(Reccount())
While !Eof()
	IncProc()

	NgSomaLi(58)

	@ Li,000		Psay TRB->FILIAL
	@ Li,018		Psay TRB->DOCTO
	@ Li,026		Psay TRB->DTEMIS
	@ Li,038		Psay TRB->PLACA
	@ Li,048		Psay TRB->CODBEM
	@ Li,066		Psay TRB->NOMBEM
	@ Li,098		Psay TRB->UF
	@ Li,106		Psay TRB->PARCEL
	@ Li,109		Psay TRB->DTPGTO
	@ Li,121		Psay TRB->DTVENC
	@ Li,133		Psay TRB->NOTFIS
	@ Li,141		Psay TRB->VALDOC Picture "@E 999,999.99"

	nAcu += TRB->VALDOC

	TRB->(DbSkip())
End
NgSomaLi(58)
NgSomaLi(58)
@ Li,119		Psay STR0027 //"Total Geral"
@ Li,139		Psay nAcu Picture "@E 9,999,999.99"

DbSelectArea("TRB")
Use
FErase(cARQ1 + GetDbExtension())
FErase(cIndR9201 + OrdBagExt())
FErase(cIndR9202 + OrdBagExt())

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
±±³Fun‡…o    |MNTR920TMP| Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Geracao do arquivo temporario                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA920                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR920TMP()
Local cAliasQry := ""

cAliasQry := "TETS2"

cQuery := "	SELECT TS2.TS2_FILIAL, TS2.TS2_DOCTO, TS2.TS2_DTEMIS, TS2.TS2_PLACA, TS2.TS2_CODBEM, ST9.T9_NOME, "
cQuery += "	TS2.TS2_UFEMIS, TS2.TS2_PARCEL, TS2.TS2_DTPGTO, TS2.TS2_DTVENC, TS2.TS2_NOTFIS, TS2.TS2_VALOR "
cQuery += "	FROM " + RetSQLName("TS2") + " TS2 "
cQuery += "	JOIN " + RetSQLName("ST9") + " ST9 ON ST9.T9_CODBEM = TS2.TS2_CODBEM "
cQuery += "	AND ST9.D_E_L_E_T_ <> '*' "
cQuery += "	WHERE TS2.TS2_DTVENC BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"'"

//Inclusão de variável nTamFilial para que seja encontrado o registro com compartilhamento nas tabelas TS2 e TS1.
nTamFilial := Len(Alltrim(xFilial("TS2")))

cQuery += "	AND TS2.TS2_FILIAL BETWEEN '"+SubStr(mv_par03,1,nTamFilial)+"' AND '"+SubStr(mv_par04,1,nTamFilial)+"'"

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

	If Mv_par08 == 2
		If STOD((cAliasQry)->TS2_DTVENC) > dDataBase
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	ElseIf Mv_par08 == 3
		If STOD((cAliasQry)->TS2_DTVENC) <= dDataBase
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	EndIf
	
	If Mv_Par09 == 2
		If Empty((cAliasQry)->TS2_DTPGTO)
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	ElseIf Mv_Par09 == 3
		If !Empty((cAliasQry)->TS2_DTPGTO)
			(cAliasQry)->(dbSkip())
			Loop
		EndIf
	EndIf

	dbSelectArea("TRB")
	dbSetOrder(1)
	If !dbSeek((cAliasQry)->TS2_FILIAL+(cAliasQry)->TS2_CODBEM+(cAliasQry)->TS2_DOCTO+(cAliasQry)->TS2_DTVENC)
		RecLock("TRB", .T.)
	Else
		RecLock("TRB", .F.)
	EndIf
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
	MsUnLock("TRB")
	(cAliasQry)->(dbSkip())
End

(cAliasQry)->(dbCloseArea())

dbSelectArea("TRB")
dbGoTop()
If Eof()
	MsgInfo(STR0024,STR0025) //"Não existem dados para montar o Relatório!"###"Atenção!"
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
±±³Fun‡„o    ³MNT920FL  ³ Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o parametro filial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR920                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT920FL(nOpc)
      
If Empty(mv_par03) .And. mv_par04 = Replicate('Z', nSizeFil)
	Return .t.
Else
	If nOpc == 1
		lRet := IIf(Empty(Mv_Par03),.t.,ExistCpo('SM0',SM0->M0_CODIGO+Mv_par03))
	   If !lRet
	      Return .f.
	   EndIf
	EndIf

	If nOpc == 2
		If MV_PAR04 = Replicate('Z', nSizeFil)
			Return .t.		
		Endif
	   lRet := IIF(ATECODIGO('SM0',SM0->M0_CODIGO+Mv_par03,SM0->M0_CODIGO+Mv_Par04,02),.T.,.F.)
	   If !lRet
	      Return .f.
	   EndIf
	EndIf
EndIf

Return .T.