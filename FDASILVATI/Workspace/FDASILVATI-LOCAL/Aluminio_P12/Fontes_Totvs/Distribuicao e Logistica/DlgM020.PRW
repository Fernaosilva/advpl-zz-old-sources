/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DlgM020  ³ Autor ³ Edman / Alex Egydio   ³ Data ³23.04.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Dados para indicadores usado pela integracao com o SIGAEIS.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DlgM020()
Local nPos1	:= 0
Local cPath	:= ""
Local aCampo:= {}
Local aHora	:= {	{"00:00","02:59"},{"03:00","05:59"},{"06:00","08:59"},{"09:00","11:59"},;
						{"12:00","14:59"},{"15:00","17:59"},{"18:00","20:59"},{"21:00","23:59"}}

If SuperGetMv("MV_WMSNEW",.F.,.F.)
	Return WMSM020()
EndIf
				
SX2->(DbSetOrder(1))
cPath	:= SX2->(Iif(DbSeek("SDB"),AllTrim(SX2->X2_PATH),"C:\"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho. Utilizado pelo Crystal Reports.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPath := ""
If	File(cPath+"DLGM020.DBF")
	If	!Empty(Select("TRB"))
		TRB->(dbCloseArea())
	EndIf
	Ferase(cPath+"DLGM020.DBF")
EndIf                         

Aadd(aCampo,{"DB_HORA"		,"C",13,0})	// Intervalo de hora inicial
Aadd(aCampo,{"DB_RECHUM"	,"C",06,0})	// Recurso Humano
Aadd(aCampo,{"DB_DESRHU"	,"C",30,0})	// Recurso Humano
Aadd(aCampo,{"DB_RECFIS"	,"C",06,0})	// Recurso Fisico
Aadd(aCampo,{"DB_DESRFI"	,"C",30,0})	// Recurso Fisico
Aadd(aCampo,{"DB_PRODUTO"	,"C",15,0})	// Codigo do Produto
Aadd(aCampo,{"DB_DESPROD"	,"C",30,0})	// Codigo do Produto
Aadd(aCampo,{"DB_QUANT"		,"N",12,2})   // Quantidade
Aadd(aCampo,{"DB_DATA"		,"D",08,0})	// Data
Aadd(aCampo,{"DB_ANOMAL"	,"C",01,0})	// Anomalidade
Aadd(aCampo,{"DB_CARGA"		,"C",06,0})	// Carga
Aadd(aCampo,{"DB_SERVIC"	,"C",06,0})	// Servico
Aadd(aCampo,{"DB_DESSER"	,"C",30,0})	// Servico
Aadd(aCampo,{"DB_TAREFA"	,"C",06,0})	// Tarefa
Aadd(aCampo,{"DB_DESTAR"	,"C",30,0})	// Tarefa
Aadd(aCampo,{"DB_ATIVID"	,"C",06,0})	// Atividade
Aadd(aCampo,{"DB_DESATI"	,"C",30,0})	// Atividade
Aadd(aCampo,{"DB_TOTHOR"	,"N",07,2})	// Atividade
DbCreate(cPath+"DLGM020.DBF",aCampo)

DbUseArea(.T.,,cPath+"DLGM020","TRB",.F.,.F.)
If	Empty(Select("TRB"))
	conout("Problemas na criacao do arquivo temporario")
	Return .F.
EndIf


SB1->(DbSetOrder(1))
DCD->(DbSetOrder(1))

SDB->(DbSetOrder(1))
SDB->(DbGoTop())

While SDB->(!Eof())

	nPos1 := Ascan( aHora, {|x| SDB->DB_HRINI >= x[1] .And. SDB->DB_HRINI <= x[2] })
	RecLock("TRB",.T.)
	TRB->DB_HORA		:= Iif( Empty(nPos1),"Indefinido", aHora[nPos1,1]+" a "+aHora[nPos1,2] )
	TRB->DB_RECHUM		:= SDB->DB_RECHUM
	TRB->DB_DESRHU		:= Posicione("SRA",1,xFilial("SRA")+SDB->DB_RECHUM,"RA_NOME")
	TRB->DB_RECFIS		:= SDB->DB_RECFIS
	TRB->DB_DESRFI		:= SDB->DB_RECFIS
	TRB->DB_PRODUTO		:= SDB->DB_PRODUTO
	TRB->DB_DESPROD		:= Posicione("SB1",1,xFilial("SB1")+SDB->DB_PRODUTO,"B1_DESC")
	TRB->DB_QUANT		:= SDB->DB_QUANT
	TRB->DB_DATA		:= SDB->DB_DATA
	TRB->DB_ANOMAL		:= SDB->DB_ANOMAL
	TRB->DB_CARGA		:= SDB->DB_CARGA
	TRB->DB_SERVIC		:= SDB->DB_SERVIC
	TRB->DB_DESSER		:= Tabela("L4",SDB->DB_SERVIC,.F.)
	TRB->DB_TAREFA		:= SDB->DB_TAREFA
	TRB->DB_DESTAR		:= Tabela("L2",SDB->DB_TAREFA,.F.)
	TRB->DB_ATIVID		:= SDB->DB_ATIVID
	TRB->DB_DESATI		:= Tabela("L3",SDB->DB_ATIVID,.F.)
	MsUnLock()

	SDB->(DbSkip())
EndDo
TRB->(dbCloseArea())
Return .T.                   

