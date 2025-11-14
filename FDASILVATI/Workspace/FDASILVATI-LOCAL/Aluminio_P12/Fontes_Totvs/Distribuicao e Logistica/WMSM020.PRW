/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WMSM020  ³ Autor ³ Edman / Alex Egydio   ³ Data ³23.04.2001³±±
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
User Function WMSM020()
Local nPos1	:= 0
Local cPath	:= ""
Local aCampo:= {}
Local aHora	:= {	{"00:00","02:59"},{"03:00","05:59"},{"06:00","08:59"},{"09:00","11:59"},;
						{"12:00","14:59"},{"15:00","17:59"},{"18:00","20:59"},{"21:00","23:59"}}

	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return U_DlgM020()
	EndIf
	
	SX2->(DbSetOrder(1))
	cPath	:= SX2->(Iif(DbSeek("D12"),AllTrim(SX2->X2_PATH),"C:\"))
	// Cria Arquivo de Trabalho. Utilizado pelo Crystal Reports.
	cPath := ""
	If	File(cPath+"WMSM020.DBF")
		If	!Empty(Select("TRB"))
			TRB->(dbCloseArea())
		EndIf
		Ferase(cPath+"WMSM020.DBF")
	EndIf
	
	Aadd(aCampo,{"D12_HORA"		,"C",13,0})	// Intervalo de hora inicial
	Aadd(aCampo,{"D12_RECHUM"	,"C",06,0})	// Recurso Humano
	Aadd(aCampo,{"D12_DESRHU"	,"C",30,0})	// Recurso Humano
	Aadd(aCampo,{"D12_RECFIS"	,"C",06,0})	// Recurso Fisico
	Aadd(aCampo,{"D12_DESRFI"	,"C",30,0})	// Recurso Fisico
	Aadd(aCampo,{"D12_PRODUT"	,"C",15,0})	// Codigo do Produto
	Aadd(aCampo,{"D12_DESPRO"	,"C",30,0})	// Codigo do Produto
	Aadd(aCampo,{"D12_QTDMOV"	,"N",12,2})   // Quantidade
	Aadd(aCampo,{"D12_DTGERA"	,"D",08,0})	// Data
	Aadd(aCampo,{"D12_ANOMAL"	,"C",01,0})	// Anomalidade
	Aadd(aCampo,{"D12_CARGA"		,"C",06,0})	// Carga
	Aadd(aCampo,{"D12_SERVIC"	,"C",06,0})	// Servico
	Aadd(aCampo,{"D12_DESSER"	,"C",30,0})	// Servico
	Aadd(aCampo,{"D12_TAREFA"	,"C",06,0})	// Tarefa
	Aadd(aCampo,{"D12_DESTAR"	,"C",30,0})	// Tarefa
	Aadd(aCampo,{"D12_ATIVID"	,"C",06,0})	// Atividade
	Aadd(aCampo,{"D12_DESATI"	,"C",30,0})	// Atividade
	Aadd(aCampo,{"D12_TOTHOR"	,"N",07,2})	// Atividade
	DbCreate(cPath+"WMSM020.DBF",aCampo)
	
	DbUseArea(.T.,,cPath+"WMSM020","TRB",.F.,.F.)
	If	Empty(Select("TRB"))
		Conout("Problemas na criação do arquivo temporário!")
		Return .F.
	EndIf
	
	SB1->(DbSetOrder(1))
	DCD->(DbSetOrder(1))
	
	D12->(DbSetOrder(1))
	D12->(DbGoTop())
	
	While D12->(!Eof())
	
		nPos1 := Ascan( aHora, {|x| D12->D12_HRGERA >= x[1] .And. D12->D12_HRGERA <= x[2] })
		RecLock("TRB",.T.)
		TRB->D12_HORA	  := Iif( Empty(nPos1),"Indefinido", aHora[nPos1,1]+" a "+aHora[nPos1,2] )
		TRB->D12_RECHUM := D12->D12_RECHUM
		TRB->D12_DESRHU := Posicione("SRA",1,xFilial("SRA")+D12->D12_RECHUM,"RA_NOME")
		TRB->D12_RECFIS := D12->D12_RECFIS
		TRB->D12_DESRFI := D12->D12_RECFIS
		TRB->D12_PRODUT := D12->D12_PRODUT
		TRB->D12_DESPRO := Posicione("SB1",1,xFilial("SB1")+D12->D12_PRODUT,"B1_DESC")
		TRB->D12_QTDMOV := D12->D12_QTDMOV
		TRB->D12_DTGERA := D12->D12_DTGERA
		TRB->D12_ANOMAL := D12->D12_ANOMAL
		TRB->D12_CARGA  := D12->D12_CARGA
		TRB->D12_SERVIC := D12->D12_SERVIC
		TRB->D12_DESSER := Tabela("L4",D12->D12_SERVIC,.F.)
		TRB->D12_TAREFA := D12->D12_TAREFA
		TRB->D12_DESTAR := Tabela("L2",D12->D12_TAREFA,.F.)
		TRB->D12_ATIVID := D12->D12_ATIVID
		TRB->D12_DESATI := Tabela("L3",D12->D12_ATIVID,.F.)
		MsUnLock()
	
		D12->(DbSkip())
	EndDo
	TRB->(dbCloseArea())
Return .T.