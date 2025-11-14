#INCLUDE "MNTR975.ch"
#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTR975  ³ Autor ³ Rafael Diogo Richter  ³ Data ³23/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Despesas com Fornecedor                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TS8 - Honorarios de Despachante                             ³±±
±±³          ³SA2 - Fornecedores                                          ³±±
±±³          ³ST4 - Servicos                                              ³±±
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
Function MNTR975()
Local WNREL      := "MNTR975"
Local LIMITE     := 132
Local cDESC1     :=	STR0001 //"O relatório apresentará os valores das despesas tabulando por serviço, mês e ano"
Local cDESC2     := ""
Local cDESC3     := ""
Local cSTRING    := "TS8"
Private cCadastro := OemtoAnsi(STR0005) //"Relatório de Despesas com Fornecedor"
Private cPerg     := "MNR975"
Private aPerg     := {}
Private NOMEPROG := "MNTR975"
Private TAMANHO  := "G"
Private aRETURN  := {STR0003,1,STR0004,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := STR0005 //"Relatório de Despesas com Fornecedor"
Private nTIPO    := 0
Private nLASTKEY := 0
Private CABEC1,CABEC2
Private aVETINR := {}
Private lFilial
Private lGera := .t.

SETKEY(VK_F9, {|| NGVersao("MNTR975",2)})

DbSelectarea("SX1")
DbSetorder(01)
If !Dbseek(cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01")
   AAdd(aPerg, {"De Data            ?","D",08,0,"NaoVazio()","","G","","","","","","","¿De Fecha            ?","From Date          ?"}) //"De Data            ?"
   AAdd(aPerg, {"Ate Data           ?","D",08,0,"(mv_par02 >= mv_par01) .And. NaoVazio()","","G","","","","","","","¿A Fecha           ?","To Date            ?"}) //"Ate Data           ?"
 	AAdd(aPerg, {"De Filial          ?","C",02,0,"MNT975FL(1)","DLB","G","","","","","","","¿De Sucursal          ?","From Branch        ?"}) //"De Filial          ?"
	AAdd(aPerg, {"Ate Filial         ?","C",02,0,"MNT975FL(2)","DLB","G","","","","","","","¿A Sucursal         ?","To Branch          ?"}) //"Ate Filial         ?"
 	AAdd(aPerg, {"De Modelo          ?","C",10,0,"If(Empty(Mv_Par05),.T., ExistCpo('TQR',Mv_Par05))","TQR","G","","","","","","","¿De Modelo          ?","From Model         ?"}) //"De Modelo          ?"
	AAdd(aPerg, {"Ate Modelo         ?","C",10,0,"If(atecodigo('TQR',Mv_Par05,Mv_Par06),.T.,.F.)","TQR","G","","","","","","","¿A Modelo         ?","To Model           ?"}) //"Ate Modelo         ?"
 	AAdd(aPerg, {"De Bem             ?","C",16,0,"If(Empty(Mv_Par07),.T., ExistCpo('ST9',Mv_Par07))","ST9","G","","","","","","","¿De Bien             ?","From Asset         ?"}) //"De Bem             ?"
	AAdd(aPerg, {"Ate Bem            ?","C",16,0,"If(atecodigo('ST9',Mv_Par07,Mv_Par08),.T.,.F.)","ST9","G","","","","","","","¿A Bien            ?","To Asset           ?"}) //"Ate Bem            ?"
 	AAdd(aPerg, {"De Fornecedor      ?","C",TAMSX3("A2_COD")[1],0,"If(Empty(Mv_Par09),.T., ExistCpo('SA2',Mv_Par09))","SA2","G","","","","","","","¿De Proveedor      ?","From Supplier      ?"}) //"De Fornecedor      ?"
	AAdd(aPerg, {"Ate Fornecedor     ?","C",TAMSX3("A2_COD")[1],0,"If(atecodigo('SA2',Mv_Par09,Mv_Par10),.T.,.F.)","SA2","G","","","","","","","¿A Proveedor     ?","To Supplier        ?"}) //"Ate Fornecedor     ?"
 	AAdd(aPerg, {"De Serviço         ?","C",06,0,"If(Empty(Mv_Par11),.T., ExistCpo('TS4',Mv_Par11))","TS4","G","","","","","","","¿De Servicio         ?","From Service       ?"}) //"De Serviço         ?"
	AAdd(aPerg, {"Ate Serviço        ?","C",06,0,"If(atecodigo('TS4',Mv_Par11,Mv_Par12),.T.,.F.)","TS4","G","","","","","","","¿A Servicio        ?","To Service         ?"}) //"Ate Serviço        ?"

   NGchksx1(cperg,aperg)
Endif

Pergunte(cPERG,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL:=SetPrint(cSTRING,WNREL,cPERG,TITULO,cDESC1,cDESC2,cDESC3,.F.,"")
If nLASTKEY = 27
   Set Filter To
   DbSelectArea("TS8")
   Return
EndIf
SetDefault(aReturn,cSTRING)
Processa({|lEND| MNTR975IMP(@lEND,WNREL,TITULO,TAMANHO)},STR0018) //"Processando Registros..."
Dbselectarea("TS8")

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MNTR975Imp| Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada do Relat¢rio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR975                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR975Imp(lEND,WNREL,TITULO,TAMANHO)
Local nAcu := 0
Private cFornecAnt := "", lFirst := .T., cFilAntiga := ""
Private li := 80 ,m_pag := 1
Private cRODATXT := ""
Private nCNTIMPR := 0
Private nQtd := 0, nAcuFor := 0, nAcuFil := 0

aDBF :=	{{"FILIAL"	, "C", 02,0},;
			 {"DTPGTO"	, "D", 08,0},;
			 {"MES"		, "C", 07,0},;
			 {"ANO"		, "C", 04,0},;
			 {"CODSER"	, "C", 06,0},;
			 {"NOMSER"	, "C", 30,0},;
        	 {"FORNEC"	, "C", TAMSX3("A2_COD")[1],0},;
        	 {"LOJA"		, "C", TAMSX3("A2_LOJA")[1],0},;
        	 {"NOMFOR"	, "C", 30,0},;
        	 {"CODBEM"	, "C", 16,0},;
        	 {"NOMBEM"	, "C", 30,0},;
        	 {"PLACA"	, "C", 08,0},;
        	 {"CCUSTO"	, "C", TAMSX3("CTT_CUSTO")[1],0},;
        	 {"PARCELA"	, "C", 01,0},;        	 
        	 {"VALOR"	, "N", 09,2}}

cARQ1 := CriaTrab(aDBF)
cIndR9751 := Left(cArq1,7)+"A"
dbUseArea(.T.,,cARQ1,"TRB",.f.)

IndRegua("TRB",cIndR9751,"FILIAL+FORNEC+DTOS(DTPGTO)+CODSER",,,STR0019) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndR9751 + OrdBagExt())

MsgRun(OemToAnsi(STR0020),OemToAnsi(STR0021),{|| MNTR975TMP()}) //"Processando Arquivo..."###"Aguarde"

If !lGera
	DbSelectArea("TRB")
	Use
	FErase(cARQ1 + GetDbExtension())
	FErase(cIndR9751 + OrdBagExt())
	Return
Endif

/* 
0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
***************************************************************************************************************************************************************************
Dt.Pgto.    Mês      Ano   Serviço  Nome                            Veículo           Placa     C.Custo               Parcela        Valor
***************************************************************************************************************************************************************************
99/99/9999  99/9999  9999  XXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXX        1   999.999,99
99/99/9999  99/9999  9999  XXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXX        1   999.999,99
99/99/9999  99/9999  9999  XXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXX        1   999.999,99
99/99/9999  99/9999  9999  XXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXX  XXXXXXXX  XXXXXXXXXXXXXXXXXXXX        1   999.999,99

                                                                                                                                            Total Geral:    9.999.999,99
/*/

Cabec1 := STR0022 //"Dt.Pgto.    Mês      Ano   Serviço  Nome                            Veículo           Placa     C.Custo               Parcela        Valor"
Cabec2 := ""

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()
ProcRegua(Reccount())
While !Eof()
	IncProc()

	NgSomaLi(58)

 	If	cFilAntiga <> TRB->FILIAL
      DbSelectArea("SM0")
		SM0->(DbSetOrder(1))	
		If MsSeek(SM0->M0_CODIGO+TRB->FILIAL)   
			NgSomaLi(58)
			@ Li,000   Psay STR0026 + TRB->FILIAL + " - " + SM0->M0_FILIAL //"Filial: "
			NgSomaLi(58)     
		Endif	
   EndIf               
   cFilAntiga := TRB->FILIAL
   If cFornecAnt <> TRB->NOMFOR
		NgSomaLi(58)
		@ Li,000   Psay STR0027 + AllTrim(TRB->FORNEC) + '/' + AllTrim(TRB->LOJA) + ' - ' + TRB->NOMFOR //"Fornecedor/Loja: "
		NgSomaLi(58)     
		NgSomaLi(58)
		NgSomaLi(58)
   Endif
   cFornecAnt := TRB->NOMFOR
	
	@ Li,000		Psay StrZero(DAY(TRB->DTPGTO),2)+'/'+StrZero(Month(TRB->DTPGTO),2)+'/'+Transf(Year(TRB->DTPGTO),'9999')
	@ Li,012		Psay TRB->MES
	@ Li,021		Psay TRB->ANO
	@ Li,027		Psay TRB->CODSER
	@ Li,036		Psay TRB->NOMSER
	@ Li,068		Psay TRB->CODBEM
	@ Li,086		Psay TRB->PLACA
	@ Li,096		Psay TRB->CCUSTO
	@ Li,124		Psay TRB->PARCELA
	@ Li,128		Psay TRB->VALOR Picture "@E 999,999.99"
	
	nAcu += TRB->VALOR
	nAcuFor += TRB->VALOR
	nAcuFil += TRB->VALOR
             
	DbSelectArea("TRB")
	DbSkip()
	MNTR975TOT()
End

NgSomaLi(58)
NgSomaLi(58)
@ Li,110		Psay STR0023 //"Total Geral"
@ Li,126		Psay nAcu Picture "@E 9,999,999.99"

DbSelectArea("TRB")
Use
FErase(cARQ1 + GetDbExtension())
FErase(cIndR9751 + OrdBagExt())

RODA(nCNTIMPR,cRODATXT,TAMANHO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("TS8")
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
±±³Fun‡…o    |MNTR975TMP| Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Geracao do arquivo temporario                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA975                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTR975TMP()
Local cAliasQry := ""

cAliasQry := "TETS8"

cQuery := "	SELECT TS8.TS8_FILIAL, TS8.TS8_DTPGTO, TS8.TS8_SERVIC, TS4.TS4_DESCRI, TS8.TS8_FORNEC, SA2.A2_NOME, "
cQuery += "	TS8.TS8_CODBEM, ST9.T9_NOME, TS8.TS8_PLACA, ST9.T9_CCUSTO, TS8.TS8_VALOR, TS8.TS8_PARCEL, TS8.TS8_LOJA "
cQuery += "	FROM " + RetSQLName("TS8") + " TS8 "
cQuery += "	JOIN " + RetSQLName("ST9") + " ST9 ON ST9.T9_FILIAL = '" + xFilial("ST9") + "'"
cQuery += "	AND ST9.T9_CODBEM = TS8.TS8_CODBEM "
cQuery += "	AND ST9.T9_TIPMOD BETWEEN '"+mv_par05+"' AND '"+mv_par06+"'"
cQuery += "	AND ST9.D_E_L_E_T_ <> '*' "
cQuery += "	JOIN " + RetSQLName("SA2") + " SA2 ON SA2.A2_FILIAL = '" + xFilial("SA2") + "'"
cQuery += "	AND SA2.A2_COD = TS8.TS8_FORNEC "
cQuery += "	AND SA2.A2_LOJA = TS8.TS8_LOJA "
cQuery += "	AND SA2.D_E_L_E_T_ <> '*' "
cQuery += "	JOIN " + RetSQLName("TS4") + " TS4 ON TS4.TS4_FILIAL = '" + xFilial("TS4") + "'"
cQuery += "	AND TS4.TS4_CODSDP = TS8.TS8_SERVIC "
cQuery += "	AND TS4.D_E_L_E_T_ <> '*' "
cQuery += "	WHERE TS8.TS8_DTPGTO BETWEEN '"+DTOS(mv_par01)+"' AND '"+DTOS(mv_par02)+"'"
cQuery += "	AND TS8.TS8_FILIAL BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
cQuery += "	AND TS8.TS8_CODBEM BETWEEN '"+mv_par07+"' AND '"+mv_par08+"'"
cQuery += "	AND TS8.TS8_FORNEC BETWEEN '"+mv_par09+"' AND '"+mv_par10+"'"
cQuery += "	AND TS8.TS8_SERVIC BETWEEN '"+mv_par11+"' AND '"+mv_par12+"'"
cQuery += "	AND TS8.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY TS8.TS8_FILIAL, TS8.TS8_DTPGTO, TS8.TS8_SERVIC, TS8.TS8_FORNEC "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

/*
cAliasQry := GetNextAlias()

MakeSqlExpr(cPerg)

BeginSql Alias cAliasQry
	SELECT TS8.TS8_FILIAL, TS8.TS8_DTPGTO, TS8.TS8_SERVIC, ST4.T4_NOME, TS8.TS8_FORNEC, SA2.A2_NOME,
			 TS8.TS8_CODBEM, ST9.T9_NOME, TS8.TS8_PLACA, ST9.T9_CCUSTO, TS8.TS8_VALOR
	FROM %Table:TS8% TS8
	JOIN %Table:ST9% ST9 ON ST9.T9_FILIAL = %xFilial:ST9%
		AND ST9.T9_CODBEM = TS8.TS8_CODBEM
		AND ST9.T9_TIPMOD BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
		AND ST9.%NotDel%
	JOIN %Table:SA2% SA2 ON SA2.A2_FILIAL = %xFilial:SA2%
		AND SA2.A2_COD = TS8.TS8_FORNEC
		AND SA2.A2_LOJA = TS8.TS8_LOJA
		AND SA2.%NotDel%
	JOIN %Table:ST4% ST4 ON ST4.T4_FILIAL = %xFilial:ST4%
		AND ST4.T4_SERVICO = TS8.TS8_SERVIC
		AND ST4.%NotDel%
	WHERE TS8.TS8_DTPGTO BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
		AND TS8.TS8_FILIAL BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
		AND TS8.TS8_CODBEM BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
		AND TS8.TS8_FORNEC BETWEEN %Exp:mv_par09% AND %Exp:mv_par10%
		AND TS8.TS8_SERVIC BETWEEN %Exp:mv_par11% AND %Exp:mv_par12%
		AND TS8.%NotDel%
  	ORDER BY TS8.TS8_FILIAL, TS8.TS8_DTPGTO, TS8.TS8_SERVIC, TS8.TS8_FORNEC
EndSql
*/

dbSelectArea(cAliasQry)
dbGoTop()

If Eof()
	MsgInfo(STR0024,STR0025) //"Não existem dados para montar o Relatório!"###"Atenção!"
   (cAliasQry)->(dbCloseArea())
   lGera := .f.
   Return
Endif

While (cAliasQry)->( !Eof() )

	dbSelectArea("TRB")
	dbSetOrder(1)
	RecLock("TRB", .T.)
	TRB->FILIAL 	:= (cAliasQry)->TS8_FILIAL
	TRB->DTPGTO		:= STOD((cAliasQry)->TS8_DTPGTO)
	TRB->MES			:= StrZero(Month(STOD((cAliasQry)->TS8_DTPGTO)),2)+'/'+Transf(Year(STOD((cAliasQry)->TS8_DTPGTO)),'9999')
	TRB->ANO			:= Transf(Year(STOD((cAliasQry)->TS8_DTPGTO)),'9999')
	TRB->CODSER		:= (cAliasQry)->TS8_SERVIC
	TRB->NOMSER		:= SubStr((cAliasQry)->TS4_DESCRI,1,30)
	TRB->FORNEC		:= (cAliasQry)->TS8_FORNEC
	TRB->LOJA		:= (cAliasQry)->TS8_LOJA
	TRB->NOMFOR		:= SubStr((cAliasQry)->A2_NOME,1,30)
	TRB->CODBEM		:= (cAliasQry)->TS8_CODBEM
	TRB->NOMBEM		:= SubStr((cAliasQry)->T9_NOME,1,30)
	TRB->PLACA		:= (cAliasQry)->TS8_PLACA
	TRB->CCUSTO		:= (cAliasQry)->T9_CCUSTO
	TRB->PARCELA	:= (cAliasQry)->TS8_PARCEL
	TRB->VALOR		:= (cAliasQry)->TS8_VALOR

	MsUnLock("TRB")
	(cAliasQry)->(dbSkip())
End

(cAliasQry)->(dbCloseArea())

dbSelectArea("TRB")
dbGoTop()
If Eof()
	MsgInfo(STR0024,STR0025) //"Não existem dados para montar o Relatório!"###"Atenção!"
   TRB->(dbGoTop())
   Return .F.
Endif

TRB->(dbGoTop())

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT975FL  ³ Autor ³ Rafael Diogo Richter  ³ Data ³22/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o parametro filial                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR975                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT975FL(nOpc)

If (Empty(mv_par03) .And. mv_par04 = 'ZZ')
	Return .t.
Else
	If nOpc == 1
		lRet := IIf(Empty(Mv_Par03),.t.,ExistCpo('SM0',SM0->M0_CODIGO+Mv_par03))
	   If !lRet
	      Return .f.
	   EndIf
	EndIf

	If nOpc == 2
		If mv_par04 = 'ZZ'
			Return .t.
		Endif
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
±±³Fun‡„o    ³MNTR975TOT³ Autor ³ Marcos Wagner Junior  ³ Data ³21/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Totalizador por Fornecedor do campo Valor                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTR975                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTR975TOT()

If Eof() .OR. cFornecAnt != TRB->NOMFOR .Or. cFilAntiga != TRB->FILIAL
	NgSomaLi(58)
	NgSomaLi(58)
	@ Li,103		Psay STR0028 //"Total do Fornecedor: "
	@ Li,126		Psay nAcuFor Picture "@E 9,999,999.99"
	nAcuFor := 0
	NgSomaLi(58)
	If Eof() .OR. cFilAntiga != TRB->FILIAL
		@ Li,103		Psay STR0029 //"Total da Filial: "
		@ Li,126		Psay nAcuFil Picture "@E 9,999,999.99"
		nAcuFil := 0
	Endif
Endif

Return .t.
