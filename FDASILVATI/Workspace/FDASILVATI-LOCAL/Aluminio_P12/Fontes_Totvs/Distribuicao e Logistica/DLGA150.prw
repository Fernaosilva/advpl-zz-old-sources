#Include "Protheus.ch" 
#Include "DlgA150.ch"
#INCLUDE "FWMVCDEF.CH"
Static lMarkAll := .F. //Indicador de marca/desmarca todos
Static nContDCF := 0   //Contador de Registros Marcados (ProcRegua)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DLGA150  ³ Autor ³ Alex Egydio           ³ Data ³ 26.12.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Execucao de Servicos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Neste arq. se encontram todas as ordens de servico,        ³±±
±±³          ³ dividas em 4 categorias:                                   ³±± 
±±³          ³                                                            ³±±
±±³          ³ 1 = Entradas, gerado atraves dos arquivos:                 ³±±
±±³          ³     SD1 - Itens das NF's de Entrada                        ³±±
±±³          ³     SD2 - Itens de venda da NF                             ³±±
±±³          ³     SD3 - Movimentacoes Internas                           ³±±
±±³          ³     SDA - Saldos a Distribuir                              ³±±
±±³          ³     SCM - Remitos de Entrada                               ³±±
±±³          ³                                                            ³±±
±±³          ³ 2 = Saidas, gerado atraves do arquivo:                     ³±±
±±³          ³     SC9 - Pedidos Liberados                                ³±±
±±³          ³     SCN - Remitos de Saida                                 ³±±
±±³          ³                                                            ³±±
±±³          ³ 3 = Cargas, gerado atraves do arquivo:                     ³±±
±±³          ³     DBN - Quebra de Pallets                                ³±±
±±³          ³                                                            ³±±
±±³          ³ 4 = Ordem de Servico, gerado atraves do arquivo:           ³±±
±±³          ³     DCF - Ordens de servico manual                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function DLGA150()

Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local bKeyF5     := SetKey(VK_F5)
Local nRefreTela := SuperGetMV('MV_WMSREFS', .F., 10) //-- Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)

Private oBrowse   := Nil
Private cCadastro := OemToAnsi(STR0001) //'Execucao de Servicos'
Private cCusMed   := SuperGetMv('MV_CUSMED')
Private lEnd      := .T.

If SuperGetMv("MV_WMSNEW",.F.,.F.)
	Return WMSA150()
EndIf

DbSelectArea("SDB")
If SDB->(FieldPos('DB_QTDLID'))<=0
	MsgInfo(STR0024,"INFO") //"Campo DB_QTDLID não encontrado. Consulte chamado TPTSOT."
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o custo medio e' calculado On-Line               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCusMed == 'O'
	Private nHdlPrv     := 0      //-- Endereco do arquivo de contra prova dos lanctos cont.
	Private lCriaHeader := .T. //-- Para criar o header do arquivo Contra Prova
	Private cLoteEst    := ''  //-- Numero do lote para lancamentos do estoque
	Private nTotal     := 0  // Total dos lancamentos contabeis
	Private cArquivo   := '' // Nome do arquivo contra prova
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona numero do Lote para Lancamentos do Faturamento     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX5->(dbSetorder(1))
	cLoteEst := If(SX5->(DbSeek(xFilial('SX5')+'09EST',.F.)),Trim(X5Descri()),'EST ')
EndIf

If AMiIn(39,42) //-- Somente autorizado para OMS e WMS

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas como parametros p/filtrar as ordens de servico                 ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ mv_par01   // Servico       De  ?                                                   ³
	//³ mv_par02   //               Ate ?                                                   ³
	//³ mv_par03   // Status do Servico ?1-Nao Executados                                   ³
	//³                                  2-Interrompidos                                    ³
	//³                                  3-Ja Executados                                    ³
	//³                                  4-Aptos a Execucao (Nao Executados e Iterrompidos) ³
	//³                                  5-Aptos ao Estorno (Ja Executados e Interrompidos) ³
	//³                                  6-Todos                                            ³
	//³ mv_par04   // Documento     De  ?                                                   ³
	//³ mv_par05   //               Ate ?                                                   ³
	//³ mv_par06   // Data          De  ?                                                   ³
	//³ mv_par07   //               Ate ?                                                   ³
	//³ mv_par08   // Produto       De  ?                                                   ³
	//³ mv_par09   //               Ate ?                                                   ³
	//³ mv_par10   // Cliente/Forn  De  ?                                                   ³
	//³ mv_par11   //               Ate ?                                                   ³
	//³ mv_par12   // Loja          De  ?                                                   ³
	//³ mv_par13   //               Ate ?                                                   ³
	//³ mv_par14   // Tipo de Servico   ?1-Entradas                                         ³
	//³                                   2-Saidas                                          ³
	//³                                   3-Cargas                                          ³
	//³                                   4-Ordem de Servico                                ³
	//³                                   5-Todos                                           ³
	//³ mv_par15   //  Carga         De  ?                                                  ³
	//³ mv_par16   //                Ate ?                                                  ³
	//³ mv_par17   // Refresh Autom.Tela? Refresh 1o Reg                                    ³
	//³                                   Refresh Ult.Reg                                   ³
	//³                                   Sem Refresh                                       ³
	//³ mv_par18   // Habilita Estorno  ? Sim/Nao                                           ³
	//³ mv_par19   // Estorna Serv.Autom.?Sim/Nao                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !AjustaSX1() //-- Ajuste das perguntas 03 e 14
		Return Nil
	EndIf
	If !Pergunte('DLA150', .T.)
		Return Nil
	EndIf

	oBrowse:= FWMarkBrowse():New()
	oBrowse:SetDescription(cCadastro)
	oBrowse:SetMenuDef("DLGA150")
	oBrowse:SetAlias("DCF")
	oBrowse:SetFieldMark("DCF_OK")
	oBrowse:SetValid({||ValidMark()})
	oBrowse:SetAfterMark({||AfterMark(.F.,.F.)})
	oBrowse:SetAllMark({||AllMark()})
	oBrowse:SetFilterDefault("@"+DLA150Qry())
	oBrowse:SetWalkThru(.F.)
	oBrowse:SetAmbiente(.F.)
	oBrowse:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='1'","GREEN" ,"O.S. Nao Executada")
	oBrowse:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='2'","YELLOW","O.S. Interrompida")
	oBrowse:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='3'","RED"   ,"O.S. Executada")
	oBrowse:AddLegend("Empty(DCF_SERVIC)"                     ,"BLACK" ,"O.S. Sem Servico")
	oBrowse:SetTimer({|| Iif(mv_par17==2, DCF->(DbGoBottom()), Iif(mv_par17==1, DCF->(DbGoTop()), DCF->(DbGoTo(Recno())))), oBrowse:Refresh() }, Iif(nRefreTela<=0, 3600, nRefreTela) * 1000)
	oBrowse:SetIniWindow({||oBrowse:oBrowse:oTimer:lActive := (mv_par17 < 3)})
	oBrowse:SetParam({|| DLA150Sele()})

	SetKey (VK_F5 , {|| Processa({|lEnd| oBrowse:Refresh()},cCadastro,OemToAnsi(STR0005),.T.)}) //'Selecionando Servicos...'

	oBrowse:Activate()

	SetKey (VK_F5 , bKeyF5)

	RestArea(aAreaDCF)
	RestArea(aAreaAnt)
EndIf

Return NIL

/*/-----------------------------------------------------------------------------
 Monta o menu da rotina
-----------------------------------------------------------------------------/*/
Static Function MenuDef()
Local aRotina := {}

Add OPTION aRotina TITLE STR0002 ACTION "DLA150Manut(,,1)" OPERATION 4 ACCESS 0 //'Executar'
Add OPTION aRotina TITLE STR0009 ACTION "DLA150Manut(,,2)" OPERATION 4 ACCESS 0 //'Estornar'
Add OPTION aRotina TITLE STR0008 ACTION "DLA150Sele()"  OPERATION 3 ACCESS 0 //'Selecionar'
Add OPTION aRotina TITLE STR0027 ACTION "DLGA150Alt()"  OPERATION 3 ACCESS 0 //'Alterar Serviço'

Return aRotina

/*/-----------------------------------------------------------------------------
 Valida a marcação do registro
-----------------------------------------------------------------------------/*/
Static Function ValidMark()

Local lRet := .F.

If mv_par03 == 1 .Or. mv_par03 == 2 .Or. mv_par03 == 4 //-- Verde - Apto a Executar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Status do Servico                                                     ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ 1 = Nao Executado  // Verde                                           ³
	//³ 2 = Interrompido   // Verde                                           ³
	//³ 3 = Executado      // Vermelho                                        ³
	//³ 4 = Em Conferencia // Azul                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(DCF->DCF_STSERV=='3').And.!(DCF->DCF_STSERV=='4')  //-- Se for Interrompido ou Nao Executado
		lRet := .T.
	EndIf
ElseIf mv_par03 == 2 .Or. mv_par03 == 3 .Or. mv_par03 == 5 //-- Verde - Apto a Estornar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Status do Servico                                                     ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ 1 = Nao Executado  // Vermelho                                        ³
	//³ 2 = Interrompido   // Verde                                           ³
	//³ 3 = Executado      // Verde                                           ³
	//³ 4 = Em Conferencia // Azul                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (DCF->DCF_STSERV == '2' .Or. DCF->DCF_STSERV == '3') //-- Se for Interrompido ou Executado
		lRet := .T.
	EndIf
EndIf

Return lRet

/*/-----------------------------------------------------------------------------
 Rotina após a marcação do registro
-----------------------------------------------------------------------------/*/
Static Function AfterMark(lMarkAll,lMarkRec)
Static lDLA150Pe  := ExistBlock('DLGA150M')
Static lDla150Mk  := ExistBlock('DLA150MK')
Local aAreaAnt    := GetArea()
Local lRet        := .T.

If lDla150Mk
	lRet := ExecBlock('DLA150MK',.F.,.F.,oBrowse:cMark)
EndIf
If lRet
	If lMarkAll
		Reclock('DCF',.F.)
		DCF->DCF_OK := Iif(lMarkRec,oBrowse:cMark,Space(TamSx3("DCF_OK")[1]))
		MsUnlock()
		Iif(!Empty(DCF->DCF_OK), nContDCF++, nContDCF--)
	Else
		Iif(oBrowse:IsMark(), nContDCF++, nContDCF--)
		MarcaSimil(oBrowse:IsMark(),oBrowse:cMark,Space(TamSx3("DCF_OK")[1])) //-- Marca ou Desmarca todos os servicos de uma mesma Carga/Documento
	EndIf
	conout("DCF - "+AllTrim(Str(Recno()))+" Marcado: "+Iif(Empty(DCF->DCF_OK),"N","S"))
EndIf
If lDLA150Pe
	ExecBlock("DLGA150M",.F.,.F.,oBrowse:cMark)
EndIf
RestArea(aAreaAnt)
Return lRet

/*/-----------------------------------------------------------------------------
 Marca ou desmarca todos os servicos da mesma Carga/Documento
 Impede que estes servicos sejam executados separadamente
-----------------------------------------------------------------------------/*/
Static Function MarcaSimil(cMarca)
Local aAreaDCF  := DCF->(GetArea())
Local cAliasDCF := ""
Local cChave    := ""
Local cCompar   := ""
Local nRecnoDCF := 0

	// Define a chave de pesquisa para encontrar as ordens de serviço similares
	If WmsCarga(DCF->DCF_CARGA)
		cChave := "xFilial('DCF')+DCF->DCF_SERVIC+DCF->DCF_CARGA"
	Else
		cChave := "xFilial('DCF')+DCF->DCF_SERVIC+DCF->DCF_DOCTO+DCF->DCF_CLIFOR+DCF->DCF_LOJA"
	EndIf

	// Define a string de comparação com base na DCF posicionada
	cCompar := &cChave

	// Busca alias do próprio browse, que neste caso é a DCF
	cAliasDCF := oBrowse:Alias()
	nRecnoDCF := (cAliasDCF)->(Recno())
	
	// Ao executar o comando DbGoTop(), o sistema re-executa todos os filtros e, desta forma,
	// a regra de marcação será executada apenas para os registros que o usuário vê em tela
	(cAliasDCF)->(DbGoTop())
	
	While (cAliasDCF)->(!Eof())
		// Marca apenas se for um registro similar
		If &cChave == cCompar .And. nRecnoDCF != (cAliasDCF)->(Recno())
			AfterMark(.T.,!Empty(cMarca))
		EndIf
		(cAliasDCF)->(DbSkip())
	EndDo

RestArea(aAreaDCF)
oBrowse:Refresh()
Return Nil

/*/-----------------------------------------------------------------------------
 Marca todos os registros da seleção
-----------------------------------------------------------------------------/*/
Static Function AllMark()
Local aAreaDCF  := DCF->(GetArea())
Local cAliasDCF := ""

	lMarkAll := !lMarkAll
	If lMarkAll
		nContDCF := 0
	EndIf
	// Busca alias do próprio browse, que neste caso é a DCF
	cAliasDCF := oBrowse:Alias()
	// Ao executar o comando DbGoTop(), o sistema re-executa todos os filtros e, desta forma,
	// a regra de marcação será executada apenas para os registros que o usuário vê em tela
	(cAliasDCF)->(DbGoTop())
	While (cAliasDCF)->(!Eof())
		AfterMark(.T.,lMarkAll)
		(cAliasDCF)->(DbSkip())
	EndDo
	If !lMarkAll
		nContDCF := 0
	EndIf

RestArea(aAreaDCF)
oBrowse:Refresh()
Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150Qry ³ Autor ³Alex Egydio              ³Data³13.06.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna expressao do filtro                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function DLA150Qry()
Local cQuery := ''
Local nStServ:= mv_par03

	cQuery  := "DCF_FILIAL = '"+xFilial('DCF')+"' And "
	cQuery  += "DCF_SERVIC >= '"+mv_par01+"' And "
	cQuery  += "DCF_SERVIC <= '"+mv_par02+"' And "
	cQuery  += "DCF_DOCTO  >= '"+mv_par04+"' And "
	cQuery  += "DCF_DOCTO  <= '"+mv_par05+"' And "
	cQuery  += "DCF_DATA   >='"+DtoS(mv_par06)+"' And "
	cQuery  += "DCF_DATA   <='"+DtoS(mv_par07)+"' And "
	cQuery  += "DCF_CODPRO >= '"+mv_par08+"' And "
	cQuery  += "DCF_CODPRO <= '"+mv_par09+"' And "
	cQuery  += "DCF_CLIFOR >= '"+mv_par10+"' And "
	cQuery  += "DCF_LOJA   >= '"+mv_par12+"' And "
	cQuery  += "DCF_LOJA   <= '"+mv_par13+"' And "
	cQuery  += "DCF_CLIFOR <= '"+mv_par11+"' And "
	cQuery  += "DCF_CARGA  >= '"+mv_par15+"' And "
	cQuery  += "DCF_CARGA  <= '"+mv_par16+"' And "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tipo de Servico   ? 1-Entradas                                        ³
//³                     2-Saidas                                          ³
//³                     3-Cargas Unitizadas                               ³
//³                     4-Internos                                        ³
//³                     5-Todos                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par14 == 1    //-- Entradas
	cQuery  += "DCF_ORIGEM IN ('SD1','SD2','SDA','SCM') And "
ElseIf mv_par14 == 2 //-- Saidas
	cQuery  += "DCF_ORIGEM IN ('SC9','SCN','SD4') And "
ElseIf mv_par14 == 3 //-- Cargas Unitizadas
	cQuery  += "DCF_ORIGEM = 'DBN' And "
ElseIf mv_par14 == 4 //-- Internos
	cQuery  += "DCF_ORIGEM IN ('DCF','SD3') And "
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Status do Servico ? 1-Nao Executados                                  ³
//³                     2-Interrompidos                                   ³
//³                     3-Ja Executados                                   ³
//³                     4-Aptos a Execucao (Nao Executados e Iterrompidos)³
//³                     5-Aptos ao Estorno (Ja Executados e Interrompidos)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nStServ == 1      //-- Mostra Somente Servicos ainda Nao Executados
	cQuery += "DCF_STSERV IN ('1','4')"
ElseIf  nStServ == 2 //-- Mostra Somente Servicos Interrompidos
	cQuery += "DCF_STSERV = '2'"
ElseIf  nStServ == 3 //-- Mostra somente Servicos Ja Executados
	cQuery += "DCF_STSERV = '3'"
ElseIf  nStServ == 4 //-- Mostra somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
	cQuery += "DCF_STSERV IN ('1','2')"
Else //-- Mostra somente Servicos Aptos ao Estorno (Ja Executados e Interrompidos)
	cQuery += "DCF_STSERV IN ('3','2')"
	cQuery += "AND NOT EXISTS (SELECT 1" 
	cQuery +=                  " FROM "+RetSqlName('SC9')+" SC9" 
	cQuery +=                 " WHERE SC9.C9_FILIAL     = '"+xFilial('SC9')+"'"
	cQuery +=                     " AND SC9.C9_IDDCF    = DCF_ID"
	cQuery +=                     " AND SC9.C9_NFISCAL <> ' ' "
	cQuery +=                     " AND SC9.D_E_L_E_T_  = ' ')"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada DL150FIL para a alteracao do Filtro executado pelo programa            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock('DL150FIL')
	If ValType(cQueryPE:=ExecBlock('DL150FIL',.F.,.F.,{cQuery,.T.})) == 'C'
		cQuery := cQueryPE
	EndIf
EndIf
Return(cQuery)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150Sele ³ Autor ³ Fernando Joly Siquini³ Data ³24.04.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite Selecionar Novamente o Intervalo                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DLA150Sele()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ DLGA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function DLA150Sele()

//Local lEnd       := .F.
Local lRet       := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas como parametros p/filtrar as ordens de servico                 ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01   // Servico       De  ?                                                  ³
//³ mv_par02   //               Ate ?                                                  ³
//³ mv_par03   // Status do Servico?1-Nao Executados                                   ³
//³                                  2-Interrompidos                                    ³
//³                                  3-Ja Executados                                    ³
//³                                  4-Aptos a Execucao (Nao Executados e Iterrompidos) ³
//³                                  5-Aptos ao Estorno (Ja Executados e Interrompidos) ³
//³                                  6-Todos                                            ³
//³ mv_par04   // Documento     De  ?                                                  ³
//³ mv_par05   //               Ate ?                                                  ³
//³ mv_par06   // Data          De  ?                                                  ³
//³ mv_par07   //               Ate ?                                                  ³
//³ mv_par08   // Produto       De  ?                                                  ³
//³ mv_par09   //               Ate ?                                                  ³
//³ mv_par10   // Cliente/Forn  De  ?                                                  ³
//³ mv_par11   //               Ate ?                                                  ³
//³ mv_par12   // Loja          De  ?                                                  ³
//³ mv_par13   //               Ate ?                                                  ³
//³ mv_par14   // Tipo de Servico   ?1-Entradas                                        ³
//³                                   2-Saidas                                          ³
//³                                   3-Cargas                                          ³
//³                                   4-Ordem de Servico                                ³
//³                                   5-Todos                                           ³
//³ mv_par15   // Carga         De  ?                                                  ³
//³ mv_par16   //               Ate ?                                                  ³
//³ mv_par17   // Refresh Autom.Tela? Refresh 1o Reg                                    ³
//³                                   Refresh Ult.Reg                                   ³
//³                                   Sem Refresh                                       ³
//³ mv_par18   // Habilita Estorno  ? Sim/Nao                                           ³
//³ mv_par19   // Estorna Serv.Autom.?Sim/Nao                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := Pergunte('DLA150', .T.)
If lRet
	//-- Antes de selecionar novos registros, eh obrigatoria a chamada da funcao AllMark para desmarcar todos os
	//-- registros selecionados anteriormente. Isto evita que fiquem marcas repetidas gravadas no campo DCF_OK
	If nContDCF > 0
		lMarkAll := .T. //Para forçar desmarcar
		AllMark()
	EndIf
	oBrowse:oBrowse:oTimer:lActive := (mv_par17 < 3)
	//-- Selecionar servicos conforme a parametrizacao do usuario.
	oBrowse:SetFilterDefault("@"+DLA150Qry())
	oBrowse:Refresh()
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150Manut³ Autor ³ Alex Egydio          ³ Data ³ 26.12.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Execucao de Servicos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DLA150Manut(ExpC1,ExpN1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ DLGA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function DLA150Manut( cAlias, nReg, nOpcx )
Local lRetPE := .T.

//-- Ponto de Entrada DL150AEX - Antes Execucao/Estorno O.S.WMS.
If ExistBlock( "DL150BEX" )
	lRetPE := ExecBlock( "DL150BEX", .F., .F., {nOpcx} )
	If ValType(lRetPE) == 'L' .And. !lRetPE
		Return Nil
	EndIf 
EndIf

If nOpcx == 1 //-- Executa
	//-- Selecionou o.s.wms aptas a estornar e tentou executar
	If mv_par03 == 5 .OR. mv_par03 == 3
		Aviso('DLGA15001',STR0018, {STR0020}) //'Para executar o servico voce deve habilitar esta opcao atraves das Perguntas desta rotina'##'Ok'
	Else
		Processa({|lEnd| DLA150Serv(@lEnd)},cCadastro,OemToAnsi(STR0004),.T.)   //'Executando Servicos...'
	EndIf
Else //-- Estorna
	If mv_par18 == 2 .OR. mv_par03 == 1 .OR. mv_par03 == 4
		Aviso('DLGA15002',STR0019, {STR0020}) //'Para executar o Estorno voce deve habilitar esta opcao atraves das Perguntas desta rotina'##'Ok'
	Else
		Processa({|lEnd| DLA150Esto(@lEnd)},cCadastro,OemToAnsi(STR0021),.T.) //'Estornando Servicos...'
	EndIf
EndIf

//-- Ponto de Entrada DL150AEX - Apos Execucao/Estorno O.S.WMS.
If ExistBlock( "DL150AEX" )
	ExecBlock( "DL150AEX", .F., .F., {nOpcx} )
EndIf

oBrowse:Refresh()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150Serv³ Autor ³ Alex Egydio           ³ Data ³17.01.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa os Servicos Selecionados                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DLA150Serv(ExpL1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Cancelar o processamento                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 = Se .T. a rotina foi Cancelada, .F. caso contrario  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ DLGA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function DLA150Serv(lEnd)
Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local nStServ    := mv_par03
Local cQuery     := ''
Local cAliasNew  := 'DCF'
Local cSrvVazio  := Space(Len(DCF->DCF_SERVIC))
Local aDocsDesfr := {}
Local cDocto     := ''
Local cMensagem  := ''
Local lRadioF    := (SuperGetMV('MV_RADIOF', .F., 'N')=='S') //-- Como Default o parametro MV_RADIOF e verificado

//-- Variaveis utilizadas pela funcao wmsexedcf
Private aLibSDB  := {}
Private aWmsAviso:= {}
Private aWmsDCF  := {}
Private aWmsReab := {}
Private aLogSld  := {}
Private aLogEnd  := {}

WmsLogEnd(.F.)
WmsLogSld(.F.)

dbSelectArea('SD1')
dbSetOrder(1)

dbSelectArea('SD2')
dbSetOrder(3)

dbSelectArea('SD3')
dbSetOrder(2)

dbSelectArea('SC9')
dbSetOrder(1)

dbSelectArea('DBN')
dbSetOrder(1)

dbSelectArea('DC5')
dbSetOrder(1)

dbSelectArea('DC6')
dbSetOrder(1)

If cPaisLoc <> "BRA"
	dbSelectArea('SCM')
	dbSetOrder(9)

	dbSelectArea('SCN')
	dbSetOrder(6)
EndIf
dbSelectArea('DCF')
//-- Verificar data do ultimo fechamento em SX6.
If MVUlmes() >= dDataBase
	Help (' ', 1, 'FECHTO')
	Return Nil
EndIf
//-- Status do Servico ? 1-Nao Executados
//--                     2-Interrompidos
//--                     3-Ja Executados
//--                     4-Aptos a Execucao (Nao Executados e Iterrompidos)
//--                     5-Aptos ao Estorno (Ja Executados e Interrompidos)

cAliasNew := GetNextAlias()
cQuery := "SELECT R_E_C_N_O_ RECNODCF,"+SqlOrder(DCF->(IndexKey(IndexOrd())))
cQuery += "  FROM "+RetSqlName('DCF')
cQuery += " WHERE DCF_FILIAL = '"+xFilial("DCF")+"'"
If mv_par01 == mv_par02
	cQuery += " AND DCF_SERVIC = '"+mv_par01+"'"
Else
	cQuery += " AND DCF_SERVIC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
EndIf
If Empty(mv_par01) .Or. Empty(mv_par02)
	cQuery += " AND DCF_SERVIC <> '"+cSrvVazio+"'"
EndIf
If nStServ == 1         //-- Executa Somente Servicos ainda Nao Executados
	cQuery += " AND DCF_STSERV IN (' ','1')"
ElseIf nStServ == 2     //-- Executa Somente Servicos Interrompidos
	cQuery += " AND DCF_STSERV = '2'"
ElseIf nStServ == 4     //-- Executa Somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
	cQuery += " AND DCF_STSERV IN ('1','2')"
EndIf
cQuery += " AND DCF_OK = '"+oBrowse:cMark+"'"
cQuery += " AND D_E_L_E_T_ = ' '"
cQuery += " ORDER BY "
If ExistBlock('DL150OEX')
	cQuery += ExecBlock('DL150OEX', .F., .F.)
Else
	cQuery += SqlOrder(DCF->(IndexKey(IndexOrd())))
EndIf
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.F.,.T.)

ProcRegua(nContDCF)
If (cAliasNew)->(!Eof()) .And. ChkWmsPrio()
	While (cAliasNew)->(!Eof()) .And. !lEnd

		DCF->(DbGoTo((cAliasNew)->RECNODCF))

		If DCF->(SimpleLock()) .And. (DCF->DCF_STSERV $ '12') .And. !(Empty(DCF->DCF_OK))
			IncProc(DCF->(DCF_SERVIC+" - "+If(Empty(DCF_CARGA),Trim(DCF_DOCTO)+"/"+Trim(DCF_SERIE),Trim(DCF_CARGA))+"/"+Trim(DCF_CODPRO)))
			ProcessMessage() // Minimiza o efeito de 'congelamento' da aplicação

			WmsExeDCF('1',.F.)

			If GetVersao(.F.) >= '12' .And. DCF->DCF_STSERV != "2" .And. !lRadioF .And. a150Desfrg(DCF->DCF_SERVIC,DCF->DCF_ID)
				If DCF->DCF_DOCTO != cDocto
					AAdd( aDocsDesfr, {DCF->DCF_DOCTO,DCF->DCF_SERVIC} )
					cDocto := DCF->DCF_DOCTO
				EndIf
			EndIf

			//-- Usado na regra de sequencia para verificar itens processados anteriormente.
			If aScan(aWmsDCF,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]==DCF->DCF_LOCAL+DCF->DCF_SERVIC+DCF->DCF_CARGA+DCF->DCF_DOCTO+DCF->DCF_CLIFOR+DCF->DCF_LOJA}) == 0
				aAdd(aWmsDCF,{DCF->DCF_LOCAL,DCF->DCF_SERVIC,DCF->DCF_CARGA,DCF->DCF_DOCTO,DCF->DCF_CLIFOR,DCF->DCF_LOJA})
			EndIf

			(cAliasNew)->(DbSkip())
		Else
			(cAliasNew)->(DbSkip())
		EndIf
		DCF->(MsUnLock())
	EndDo
	(cAliasNew)->(DbCloseArea())

	//-- O wms devera avaliar as regras para convocacao do servico e disponibilizar os
	//-- registros do SDB para convocacao
	WmsExeDCF('2')

	//-- Exibe as mensagens de reabastecimento
	If SuperGetMV('MV_WMSEMRE',.F.,.T.) .And. !Empty(aWmsReab)
		TmsMsgErr(aWmsReab, STR0035) //Reabastecimentos pendentes:
	EndIf

	//Impressao do relatorio de movimentacao quando servico igual a desfragmentacao e MV_RADIOF = "N"
	If GetVersao(.F.) >= '12' .And. !lRadioF .And. !Empty(aDocsDesfr)
		ImpriMovim(aDocsDesfr)
	EndIf

	If Len(aLogEnd) > 0 .And. FindFunction("WmsLogEnd") .And. (WmsLogEnd() .Or. SuperGetMV('MV_WMSRLEN',.F.,.F.))
		//-- Se a impressão é forçada, não mostra a mensagem de OS não atendida
		If !SuperGetMV('MV_WMSRLEN',.F.,.F.)
			cMensagem := STR0006+CHR(13)+CHR(10) //"Existem ordens de serviço de endereçamento que não foram totalmente atendidas."
		EndIf
		cMensagem += STR0007 //"Deseja imprimir o relatório de busca de endereços para a armazenagem?"
		If WmsQuestion(cMensagem)
			WMSR120()
		EndIf
	EndIf
	If Len(aLogSld) > 0 .And. FindFunction("WmsLogSld") .And. (WmsLogSld() .Or. SuperGetMV('MV_WMSRLSA',.F.,.F.))
		//-- Se a impressão é forçada, não mostra a mensagem de OS não atendida
		If !SuperGetMV('MV_WMSRLSA',.F.,.F.)
			cMensagem := STR0010+CHR(13)+CHR(10) //"Existem ordens de serviço de apanhe que não foram totalmente atendidas."
		EndIf
		cMensagem += STR0011 //"Deseja imprimir o relatório de busca de saldo para o apanhe?"
		If WmsQuestion(cMensagem)
			WMSR110()
		EndIf
	EndIf

EndIf
WmsLogEnd(.F.)
WmsLogSld(.F.)

RestArea(aAreaDCF)
RestArea(aAreaAnt)
Return lEnd

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DLA150Esto ³ Autor ³Alex Egydio/Fernando Joly³Data³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Estorna os servicos selecionados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - .F. Interrompe o processamento                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 = Se .T. a rotina foi Cancelada, .F. caso contrario    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function DLA150Esto(lEnd)
Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local lRet       := .T.
Local aDocOri    := {}
Local aVisErr    := {}
Local cAliasNew  := GetNextAlias()
Local cQuery     := ""
Local nStServ    := mv_par03
Local cSrvVazio  := Space(Len(DCF->DCF_SERVIC))
Local cMsg       := ""

	//-- Verificar data do ultimo fechamento em SX6
	If MVUlmes() >= dDataBase
		Help (' ', 1, 'FECHTO')
		Return NIL
	EndIf

	cQuery := "SELECT R_E_C_N_O_ RECNODCF,"+SqlOrder(DCF->(IndexKey(IndexOrd())))
	cQuery +=  " FROM "+RetSqlName('DCF')
	cQuery += " WHERE DCF_FILIAL = '"+xFilial("DCF")+"'"
	If mv_par01 == mv_par02
		cQuery += " AND DCF_SERVIC = '"+mv_par01+"'"
	Else
		cQuery += " AND DCF_SERVIC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	EndIf
	If Empty(mv_par01) .Or. Empty(mv_par02)
		cQuery += " AND DCF_SERVIC <> '"+cSrvVazio+"'"
	EndIf
	If nStServ == 2         //-- Estorna Somente Servicos Executados
		cQuery += " AND DCF_STSERV = '2'"
	ElseIf nStServ == 3     //-- Estorna Somente Servicos Interrompidos
		cQuery += " AND DCF_STSERV = '3'"
	ElseIf nStServ == 5     //-- Estorna Somente Servicos Aptos ao Estorno (Executados e Iterrompidos)
		cQuery += " AND DCF_STSERV IN ('2','3')"
	EndIf
	cQuery += " AND DCF_OK = '"+oBrowse:cMark+"'"
	cQuery += " AND D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY "+SqlOrder(DCF->(IndexKey(IndexOrd())))
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
	ProcRegua(nContDCF)
	While (cAliasNew)->(!Eof()) .And. !lEnd

		DCF->(DbGoTo((cAliasNew)->RECNODCF))

		If DCF->(SimpleLock()) .AND. (DCF->DCF_STSERV $ '23')

			IncProc(DCF->(DCF_SERVIC+" - "+If(Empty(DCF_CARGA),DCF_DOCTO+"/"+DCF_SERIE,DCF_CARGA)+"/"+DCF_CODPRO))
			ProcessMessage() // Minimiza o efeito de 'congelamento' da aplicação

			If (lRet := VldEstDCF(@cMsg))
				//-- Estorno da execucao de servicos
				WmsEstAll('1',(mv_par19 == 1),aDocOri,.T.)
			Else
				AAdd(aVisErr,{cMsg})
			EndIf

			(cAliasNew)->(DbSkip())
		Else
			(cAliasNew)->(DbSkip())
		EndIf

		DCF->(MsUnLock())

	EndDo
	(cAliasNew)->(DbCloseArea())

	//-- Estorna todos os documentos com referencia a carga ou documento original
	If !Empty(aDocOri)
		WmsEstAll('2',.F.,aDocOri,.T.)
	EndIf

	If !Empty(aVisErr)
		TmsMsgErr (aVisErr, STR0014 ) //Os Serviços abaixo não foram estornados!
	EndIf

RestArea(aAreaDCF)
RestArea(aAreaAnt)
Return lEnd

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150Stat³ Autor ³ Alex Egydio           ³ Data ³17.01.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Status do Servico                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DLA150Stat(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Status do Servico                                  ³±±
±±³          ³         3 = Executado                                      ³±±
±±³          ³         2 = Interrompido                                   ³±±
±±³          ³         1 = Nao Executado                                  ³±±
±±³          ³ Obs.: Deve estar posicionado no Registro do DCF a atualizar³±±
±±³          ³ ExpC2 = Codigo do servico a ser alterado                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ DLGA150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function DLA150Stat(cStatus, cServico)

Static lDL150STA := ExistBlock( "DL150STA" )

Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local aAreaAntA  := {}
Local lRadioF    := (SuperGetMV('MV_RADIOF', .F., 'N')=='S')
Local cSeek      := ''
Local cPedido    := ''
Local cItem      := ''
Local cSequencia := ''
Local cCarga     := ''
Local cUnitiza   := ''
Local cDoc       := ''
Local cSerie     := ''
Local cCliFor    := ''
Local cLoja      := ''
Local cLocal     := ''
Local cProduto   := ''
Local dData      := CtoD('  /  /  ')
Local nRegSD1    := 0
Local cAliasNew  := ""
Local cQuery     := ""

Private cCompara := ''

Default cStatus    := '3'
Default cServico   := Nil

RecLock('DCF',.F.)
DCF->DCF_STSERV := cStatus
DCF->DCF_OK     := '  '
MsUnLock()

If DCF->DCF_ORIGEM == 'SD1'
	cDoc       := PadR(DCF->DCF_DOCTO,  Len(SD1->D1_DOC    ))
	cSerie     := PadR(DCF->DCF_SERIE,  Len(SD1->D1_SERIE  ))
	cCliFor    := PadR(DCF->DCF_CLIFOR, Len(SD1->D1_FORNECE))
	cLoja      := PadR(DCF->DCF_LOJA,   Len(SD1->D1_LOJA   ))
	cProduto   := PadR(DCF->DCF_CODPRO, Len(SD1->D1_COD    ))
	cSequencia := PadR(DCF->DCF_NUMSEQ, Len(SD1->D1_NUMSEQ ))
	cSeek      := xFilial('SD1')+cDoc+cSerie+cCliFor+cLoja+cProduto
	dbSelectArea('SD1')
	aAreaAntA := GetArea()
	SD1->(DbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
	If SD1->(MsSeek(cSeek))
		Do While SD1->(!Eof() .And. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD==cSeek)
			If Iif(Empty(SD1->D1_NUMSEQ), .T., SD1->D1_NUMSEQ==cSequencia) //-- Soh preenche o D1_NUMSEQ na classificacao da NF
				nRegSD1 := SD1->(Recno()) //-- Guarda registro do SD1
				RecLock('SD1', .F.)
				SD1->D1_STSERV := cStatus
				If !(cServico==Nil)
					SD1->D1_SERVIC := cServico
				EndIf
				MsUnLock()
			EndIf
			SD1->(DbSkip())
		EndDo
	EndIf
	RestArea(aAreaAntA)
	If nRegSD1 > 0
		SD1->(dbGoto(nRegSD1)) //-- Posiciona registro do SD1
	EndIf
ElseIf DCF->DCF_ORIGEM == 'SD2'
	cDoc       := PadR(DCF->DCF_DOCTO,  Len(SD2->D2_DOC    ))
	cSerie     := PadR(DCF->DCF_SERIE,  Len(SD2->D2_SERIE  ))
	cCliFor    := PadR(DCF->DCF_CLIFOR, Len(SD2->D2_CLIENTE))
	cLoja      := PadR(DCF->DCF_LOJA,   Len(SD2->D2_LOJA   ))
	cProduto   := PadR(DCF->DCF_CODPRO, Len(SD2->D2_COD    ))
	cSequencia := PadR(DCF->DCF_NUMSEQ, Len(SD2->D2_NUMSEQ ))
	cSeek      := xFilial('SD2')+cDoc+cSerie+cCliFor+cLoja+cProduto
	dbSelectArea('SD2')
	aAreaAntA := GetArea()
	SD2->(DbSetOrder(3))
	If SD2->(MsSeek(cSeek))
		While SD2->(!Eof() .And. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_COD==cSeek)
			If SD2->D2_NUMSEQ == cSequencia
				RecLock('SD2', .F.)
				SD2->D2_STSERV := cStatus
				If !(cServico==Nil)
					SD2->D2_SERVIC := cServico
				EndIf
				MsUnLock()
			EndIf
			SD2->(DbSkip())
		EndDo
	EndIf
	RestArea(aAreaAntA)
ElseIf DCF->DCF_ORIGEM == 'SD3'
	cDoc       := PadR(DCF->DCF_DOCTO, Len(SD3->D3_DOC   ))
	cLocal     := PadR(DCF->DCF_LOCAL, Len(SD3->D3_LOCAL ))
	cProduto   := PadR(DCF->DCF_CODPRO,Len(SD3->D3_COD   ))
	cSequencia := PadR(DCF->DCF_NUMSEQ,Len(SD3->D3_NUMSEQ))
	cSeek      := xFilial('SD3')+cProduto+cLocal+cSequencia
	dbSelectArea('SD3')
	aAreaAntA := GetArea()
	SD3->(DbSetOrder(3)) //-- D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ
	If SD3->(MsSeek(cSeek))
		RecLock('SD3', .F.)
		SD3->D3_STSERV := cStatus
		If !(cServico==Nil)
			SD3->D3_SERVIC := cServico
		EndIf
		MsUnLock()
	EndIf
	RestArea(aAreaAntA)
ElseIf DCF->DCF_ORIGEM == 'SC9'
	cPedido    := PadR(DCF->DCF_DOCTO,  Len(SC9->C9_PEDIDO ))
	cItem      := PadR(DCF->DCF_SERIE,  Len(SC9->C9_ITEM   ))
	cSequencia := PadR(DCF->DCF_NUMSEQ, Len(SC9->C9_SEQUEN ))
	cProduto   := PadR(DCF->DCF_CODPRO, Len(SC9->C9_PRODUTO))
	cCarga     := PadR(DCF->DCF_CARGA,  Len(SC9->C9_CARGA  ))
	dbSelectArea('SC9')
	aAreaAntA := GetArea()
	//--
	cAliasNew := GetNextAlias()
	cQuery := "SELECT C9_PRODUTO, C9_SERVIC, SC9.R_E_C_N_O_ SC9RECNO "
	cQuery += " FROM "
	cQuery += RetSqlName('SC9')+" SC9 "
	cQuery += " WHERE "
	cQuery += " C9_FILIAL     = '"+xFilial("SC9")+"'"
	If WmsCarga(cCarga)
		cQuery += " AND C9_CARGA  = '"+cCarga+"'"
	Else
		cQuery += " AND C9_PEDIDO  = '"+cPedido+"'"
		cQuery += " AND C9_ITEM    = '"+cItem+"'"
	EndIf
	cQuery += " AND SC9.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
	Do While (cAliasNew)->(!Eof())
		If cProduto == (cAliasNew)->C9_PRODUTO .And. !Empty((cAliasNew)->C9_SERVIC)
			SC9->(dbGoto((cAliasNew)->SC9RECNO))
			RecLock('SC9', .F.)
			SC9->C9_STSERV := cStatus
			If !(cServico==Nil)
				SC9->C9_SERVIC := cServico
			EndIf
			MsUnLock()
		EndIf
		(cAliasNew)->(dbSkip())
	EndDo
	(cAliasNew)->(DbCloseArea())
	RestArea(aAreaAntA)
ElseIf DCF->DCF_ORIGEM == 'DBN'
	cPedido    := PadR(DCF->DCF_DOCTO,  Len(DBN->DBN_PEDIDO))
	cItem      := PadR(DCF->DCF_SERIE,  Len(DBN->DBN_ITEM  ))
	cSequencia := PadR(DCF->DCF_NUMSEQ, Len(DBN->DBN_SEQUEN))
	cCarga     := PadR(DCF->DCF_CARGA,  Len(DBN->DBN_CARGA ))
	cUnitiza   := PadR(DCF->DCF_UNITIZ, Len(DBN->DBN_UNITIZ))
	cProduto   := PadR(DCF->DCF_CODPRO, Len(DBN->DBN_CODPRO))
	cSeek      := xFilial('DBN')+cPedido+cItem+cSequencia+cCarga+cUnitiza+cProduto
	dbSelectArea('DBN')
	aAreaAntA := GetArea()
	dbSetOrder(3)
	If dbSeek(cSeek, .F.)
		Do While !Eof() .And. cSeek==DBN_FILIAL+DBN_PEDIDO+DBN_ITEM+DBN_SEQUEN+DBN_CARGA+DBN_UNITIZ+DBN_CODPRO
			RecLock('DBN', .F.)
			DBN->DBN_STSERV := cStatus
			If !(cServico==Nil)
				DBN->DBN_SERVIC := cServico
			EndIf
			MsUnlock()
			dbSkip()
		EndDo
	EndIf
	RestArea(aAreaAntA)
	If !(cServico==Nil)
		cPedido    := PadR(DCF->DCF_DOCTO,  Len(SC9->C9_PEDIDO ))
		cItem      := PadR(DCF->DCF_SERIE,  Len(SC9->C9_ITEM   ))
		cSequencia := PadR(DCF->DCF_NUMSEQ, Len(SC9->C9_SEQUEN ))
		cProduto   := PadR(DCF->DCF_CODPRO, Len(SC9->C9_PRODUTO))
		cCarga     := PadR(DCF->DCF_CARGA,  Len(SC9->C9_CARGA  ))
		dbSelectArea('SC9')
		aAreaAntA := GetArea()
		If WmsCarga(cCarga)
			dbSetOrder(5) //-- C9_FILIAL+C9_CARGA+C9_SEQCAR+C9_SEQENT
			cSeek    := xFilial('SC9')+cCarga
			cCompara := 'C9_FILIAL+C9_CARGA'
		Else
			dbSetOrder(1) //-- C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
			cSeek    := xFilial('SC9')+cPedido+cItem
			cCompara := 'C9_FILIAL+C9_PEDIDO+C9_ITEM'
		EndIf
		If dbSeek(cSeek, .F.)
			Do While !Eof() .And. cSeek == &cCompara
				If cProduto == C9_PRODUTO .And. !Empty(C9_SERVIC)
					RecLock('SC9', .F.)
					SC9->C9_STSERV := cStatus
					If !(cServico==Nil)
						SC9->C9_SERVIC := cServico
					EndIf
					MsUnLock()
				EndIf
				dbSkip()
			EndDo
		EndIf
		RestArea(aAreaAntA)
	EndIf
ElseIf DCF_ORIGEM == 'SCM'
	cDoc       := PadR(DCF_DOCTO,  Len(SD2->D2_DOC   ))
	cSequencia := PadR(DCF_NUMSEQ, Len(SC9->C9_SEQUEN))
	cSeek      := xFilial('SCM')+cDoc+cSequencia
	dbSelectArea('SCM')
	aAreaAntA := GetArea()
	dbSetOrder(9)
	If dbSeek(cSeek, .F.)
		RecLock('SCM', .F.)
		Replace CM_STSERV With cStatus
		If !(cServico==Nil)
			If FieldPos('CM_SERVIC') > 0
				Replace CM_SERVIC With cServico
			EndIf
		EndIf
		MsUnLock()
	EndIf
	RestArea(aAreaAntA)
ElseIf DCF_ORIGEM == 'SCN'
	cSequencia := PadR(DCF_NUMSEQ, Len(SC9->C9_SEQUEN))
	dData      := DCF_DATA
	cSeek      := xFilial('SCN')+DtoS(dData)+cSequencia
	dbSelectArea('SCN')
	aAreaAntA := GetArea()
	dbSetOrder(6)
	If dbSeek(cSeek, .F.)
		RecLock('SCN', .F.)
		Replace CN_STSERV With cStatus
		If !(cServico==Nil)
			If FieldPos('CN_SERVIC') > 0
				Replace CN_SERVIC With cServico
			EndIf
		EndIf
		MsUnLock()
	EndIf
	RestArea(aAreaAntA)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada DL150STA - Apos gravacao do status do Servico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDL150STA
	ExecBlock( "DL150STA", .F., .F. )
EndIf

RestArea(aAreaDCF)
RestArea(aAreaAnt)

Return NIL

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150ChkSt ³ Autor ³Alex Egydio/Fernando Joly³Data³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica status do servico para estorno                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Status do servico                                    ³±±
±±³          ³ ExpN1 - Status desejado                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 = .T. indica que esta apto para o estorno              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function DlA150ChkSt(cStatus,nStServ)
Local lRet := .T.
//-- Status do Servico
//-- 1-Nao Executados
//-- 2-Interrompidos
//-- 3-Ja Executados
//-- 4-Aptos a Execucao (Nao Executados e Iterrompidos)
//-- 5-Aptos ao Estorno (Ja Executados e Interrompidos)
cStatus := If(Empty(cStatus),'1',cStatus)
If nStServ == 2          //-- Estorna Somente Servicos Interrompidos
	If ! cStatus == '2'
		lRet := .F.
	EndIf
ElseIf nStServ == 3     //-- Estorna Somente Servicos Ja Executados
	If ! cStatus == '3'
		lRet := .F.
	EndIf
Elseif nStServ == 5     //-- Estorna Somente Servicos Aptos ao Estorno (Ja Executados e Interrompidos)
	If !(cStatus$'3ú2')
		lRet := .F.
	EndIf
Else
	lRet := .F.
EndIf
Return(lRet)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DLA150Carga | Autor ³ Alex Egydio             ³Data³27.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Se nao houver pedidos com bloqueio de wms na carga, liberar  ³±±
±±³          ³ o DAK.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo da carga                                      ³±±
±±³          ³ ExpA1 - Vetor com os codigos das cargas ja analisadas.       ³±±
±±³          ³         Este vetor foi definido na funcao dla150serv e       ³±±
±±³          ³         eh passado como referencia                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function DLA150Carga(cCarga,aCarga)
DEFAULT aCarga := {}
//-- Se houver carga
If !Empty(cCarga)
	//-- Se a carga ainda nao foi analisada
	If aScan(aCarga,cCarga) == 0
		aAdd(aCarga,cCarga)
		//-- Analisa todos os pedidos da carga verificando se ha bloqueio de wms
		WmsCarga(cCarga,.F.,{{'BLWMS',{'01'},4}})
	EndIf
EndIf
Return NIL
//-----------------------------------
/*{Protheus.doc}
Chama relatorio das movimentacoes quando nao utiliza RF MV_RADIOF = 'N'

@author Felipe Machado de Oliveira
@version P12
@Since   05/08/13
@obs Chama relatorio das movimentacoes quando nao utiliza RF MV_RADIOF = 'N'
*/
//-----------------------------------
Static Function ImpriMovim(aDocsDesfr)
Local cServico := ""
Local cTarefa := ""
//Salva as variaveis de parametro do programa
Local cMvAnt01 := MV_PAR01
Local cMvAnt02 := MV_PAR02
Local cMvAnt03 := MV_PAR03
Local cMvAnt04 := MV_PAR04
Local cMvAnt05 := MV_PAR05
Local cMvAnt06 := MV_PAR06
Local cMvAnt07 := MV_PAR07
Local cMvAnt08 := MV_PAR08
Local cMvAnt09 := MV_PAR09
Local cMvAnt10 := MV_PAR10

DC5->( dbSeek(xFilial('DC5')+aDocsDesfr[1][2]) )
cServico := DC5->DC5_SERVIC
cTarefa := DC5->DC5_TAREFA

If MsgYesNo(STR0016,STR0017) //"Deseja imprimir o relatório de movimentações?"##"Atenção"
	WmsR310(.F.,{cServico,cServico,cTarefa,cTarefa,aDocsDesfr[1][1],aDocsDesfr[Len(aDocsDesfr)][1],' ','ZZZZZZ',5,1})
EndIf

MV_PAR01 := cMvAnt01
MV_PAR02 := cMvAnt02
MV_PAR03 := cMvAnt03
MV_PAR04 := cMvAnt04
MV_PAR05 := cMvAnt05
MV_PAR06 := cMvAnt06
MV_PAR07 := cMvAnt07
MV_PAR08 := cMvAnt08
MV_PAR09 := cMvAnt09
MV_PAR10 := cMvAnt10

Return Nil
//-----------------------------------
/*{Protheus.doc}
Valida se serviço é Desfragmentar Estoque

@author Felipe Machado de Oliveira
@version P12
@Since   25/10/13
@obs Valida se serviço é Desfragmentar Estoque
*/
//-----------------------------------
Static Function a150Desfrg(cServico,cIdDCF)
Local lRet := .F.
Local cAliasDC5 := GetNextAlias()

cQuery := "SELECT 1 FROM "+RetSqlName("SX5")
cQuery += " WHERE X5_FILIAL = '"+xFilial("SX5")+"' "
cQuery += "    AND X5_CHAVE IN (SELECT DC5_FUNEXE FROM "+RetSqlName("DC5")
cQuery += "                     WHERE DC5_FILIAL='"+xFilial("DC5")+"'"
cQuery += "                      AND DC5_SERVIC='"+cServico+"'"
cQuery += "                         AND DC5_ORDEM IN (SELECT DISTINCT(DB_ORDTARE) FROM "+RetSqlName("SDB")
cQuery += "                                          WHERE DB_FILIAL = '"+xFilial("SDB")+"' AND DB_IDDCF='"+cIdDCF+"'))"
cQuery += "   AND X5_TABELA = 'L6' AND X5_DESCRI='DLDesfrag()'"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDC5,.T.,.T.)

(cAliasDC5)->(dbGoTop())
If (cAliasDC5)->(!Eof())
	lRet := .T.
EndIf

(cAliasDC5)->(dbCloseArea())

Return lRet
//-----------------------------------
/*{Protheus.doc}
Verifica o tamanho das informações contidas no parametro MV_WMSPRIO

@author Felipe Machado de Oliveira
@version P11
@Since   16/12/13
@obs Verifica o tamanho das informações contidas no parametro MV_WMSPRIO
*/
//-----------------------------------
Static Function ChkWmsPrio()
Local lRet := .T.
Local cParam  := SuperGetMv("MV_WMSPRIO",.F.,"")
Local aTamSx3 := TamSx3("DB_PRIORI")
Local cCont   := ""
Local cError  := ""
Local oLastError := ErrorBlock({|e| cError := e:Description + e:ErrorStack})

dbSelectArea("SDB")
SDB->(dbGoTop())
cCont := &cParam

If !Empty(cError)
	lRet := .F.
	MsgInfo(STR0025,"Info") //"Valor inválido rever parâmetro MV_WMSPRIO (Sequência de Prioridade)."
EndIf

If lRet .And. Len(cCont) > aTamSx3[1]-4
	lRet := .F.
	MsgInfo(WmsFmtMsg(STR0026,{{"[VAR01]",LTrim(Str(aTamSx3[1]-4))}}),"Info") //"Quantidade de caracteres da expressão configurada no parâmetro MV_WMSPRIO (Sequência de Prioridade) é maior que [VAR01]."
EndIf

ErrorBlock(oLastError)
Return lRet

//-----------------------------------
/*{Protheus.doc}
Altera o Serviço das Ordens de Serviço selecionadas

@author Tiago Filipe da Silva
@version P11
@Since   05/02/14
@obs
*/
//-----------------------------------
Function DLGA150Alt()
Local lRet       := .T.
Local nStServ    := mv_par03
Local cSrvVazio  := Space(Len(DCF->DCF_SERVIC))
Local cTipoServ  := ""
Local cCodServ   := ""
Local cServico   := Space(Len(DCF->DCF_SERVIC))
Local cDoc       := ""
Local cOrigem    := ""
Local lOk        := .T.
Local oDlg, oDlg2, oPanel1, oGet, cAliasDCF

If nStServ == 1 .OR. nStServ == 4
	cAliasDCF := GetNextAlias()
	cQuery := " SELECT DCF.DCF_SERVIC, DCF.R_E_C_N_O_ RECNODCF FROM "+RetSqlName('DCF')+" DCF"
	cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"

	If mv_par01 == mv_par02
		cQuery += " AND DCF.DCF_SERVIC = '"+mv_par01+"'"
	Else
		cQuery += " AND DCF.DCF_SERVIC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	EndIf

	If Empty(mv_par01) .Or. Empty(mv_par02)
		cQuery += " AND DCF.DCF_SERVIC <> '"+cSrvVazio+"'"
	EndIf

	If nStServ == 1         //-- Executa Somente Servicos ainda Nao Executados
		cQuery += " AND DCF.DCF_STSERV IN (' ','1')"
	ElseIf nStServ == 2     //-- Executa Somente Servicos Interrompidos
		cQuery += " AND DCF.DCF_STSERV = '2'"
	ElseIf nStServ == 4     //-- Executa Somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
		cQuery += " AND DCF.DCF_STSERV IN ('1','2')"
	EndIf

	cQuery += " AND DCF.DCF_OK = '"+oBrowse:cMark+"'"
	cQuery += " AND DCF.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)
	//Obtem o primeiro servico para comparacao
	cCodServ   := (cAliasDCF)->DCF_SERVIC
	//Busca o tipo de servico
	dbSelectArea("DC5")
	DC5->(dbSetOrder(1))
	DC5->(dbSeek(xFilial('DC5')+cCodServ))
	cTipoServ := DC5->DC5_TIPO

	If (cAliasDCF)->(!Eof())
		While (cAliasDCF)->(!Eof())
			//Verifica se o tipo de servico das ordens de servico selecionadas são
			DC5->(dbGoTop())
			DC5->(dbSeek(xFilial('DC5')+(cAliasDCF)->DCF_SERVIC))
			
			If cTipoServ <> DC5->DC5_TIPO
				lOk := .F.
				Exit
			EndIf
			(cAliasDCF)->(DbSkip())
		EndDo

		If lOk
			lAchou := .F.
			While !lAchou
				If ConPad1(,,, 'DC5',,, .F.)
					cServico := DC5->DC5_SERVIC					
					If !Empty(cServico) .AND. ChkTipServ(cServico, cTipoServ)
						lAchou := .T.
					EndIf
				Else
					lAchou := .T.
					lOk    := .F.
				EndIf
			EndDo 

			If lOk .And. !Empty(cServico)
				If MsgYesNo(STR0032) //"Todos os itens marcados serao alterados, deseja confimar?"
					(cAliasDCF)->(dbGoTop())
					dbSelectArea('DCF')
					While (cAliasDCF)->(!Eof())
						DCF->( dbGoto((cAliasDCF)->RECNODCF) )
						If DCF->DCF_STSERV == '1' .OR. DCF->DCF_STSERV == '2'
							//Atualiza dados da DCF
							RecLock('DCF',.F.)
							DCF->DCF_SERVIC := cServico
							DCF->(MsUnLock())
							//Atualiza dados das tabelas de Origem do documento
							If DCF->DCF_ORIGEM == 'SD1' //Documentos de Entrada
								dbSelectArea('SD1')
								SD1->(dbSetOrder(4)) //D1_FILIAL+D1_NUMSEQ
								If SD1->(dbSeek(xFilial('SD1')+DCF->DCF_NUMSEQ))
									RecLock('SD1')
									SD1->D1_SERVIC := cServico
									SD1->(MsUnlock())
								EndIf
							ElseIf DCF->DCF_ORIGEM == 'SD3' //Movimentos Internos
								dbSelectArea('SD3')
								SD3->(dbSetOrder(8)) //D3_FILIAL+D3_DOC+D3_NUMSEQ
								If SD3->(dbSeek(xFilial('SD3')+DCF->DCF_DOCTO+DCF->DCF_NUMSEQ))
									RecLock('SD3')
									SD3->D3_SERVIC := cServico
									SD3->(MsUnlock())
								EndIf
							ElseIf DCF->DCF_ORIGEM == 'SC9' //Pedidos de Venda
								//Atualiza dados do documento de saida
								dbSelectArea("SC9")
								SC9-> (dbSetOrder(9)) //C9_FILIAL+C9_IDDCF
								If SC9->(dbSeek(xFilial("SC9")+DCF->DCF_ID))
									RecLock("SC9",.F.)
									SC9->C9_SERVIC := cServico
									SC9->(MsUnlock())
									dbSelectArea("SC6")
									SC6->(dbSetOrder(1)) //C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
									If DBSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO) .AND. SC9->C9_SERVIC <> SC6->C6_SERVIC
										RecLock("SC6",.F.)
										SC6->C6_SERVIC := SC9->C9_SERVIC
										SC6->(MsUnlock())
									EndIf
								EndIf
							EndIf
						EndIf
						(cAliasDCF)->( dbSkip())
					EndDo
				EndIf
			EndIf
		Else
			Help(,,'HELP',,STR0030,1,0,) //"Ha Ordens de Servico marcadas com Tipo de Servico diferente."
			lRet := .F.
		EndIf
	Else
		Help(,,'HELP',,STR0029,1,0,) //"Nenhuma Ordem de Servico foi selecionada."
	EndIf
Else
	Help(,,'HELP',,STR0028,1,0,) //"Parametro 'Status do Servico' nao permite alteracao."
	lRet := .F.
EndIf

Return lRet

//-----------------------------------
/*{Protheus.doc}
Altera o Servico das Ordens de Servico selecionadas

@author Tiago Filipe da Silva
@version P11
@Since   05/02/14
@obs
*/
//-----------------------------------
Static Function DLGA150Ser(cServico)
Local lRet := .T.

Default cServico := ""
If Empty(cServico)
	Help(,,'HELP',,STR0033,1,0,) //"Campo Servico deve ser diferente de branco."
	lRet := .F.
EndIf

Return lRet

//-----------------------------------
/*{Protheus.doc}
Verifica se existe alguma atividade da ordem de serviço com status "Em Execução"

@author Guilherme Alexandre Metzger
@version P11
@Since   12/02/14
@obs Verifica se existe alguma atividade da ordem de serviço com status "Em Execução", se existir retorna falso
*/
//-----------------------------------
Function DLA150ChDb(cDocumento,cSerie,cCliFor,cLoja,cServico,cDcfId)
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local cAliasNew := ''
Local cQuery    := ''

Default cDcfId := ""

	cAliasNew := GetNextAlias()
	cQuery := "SELECT DB_STATUS"
	cQuery +=  " FROM "+RetSqlName('SDB')
	cQuery += " WHERE DB_FILIAL  = '"+xFilial('SDB')+"'"
	cQuery +=   " AND DB_DOC     = '"+cDocumento+"'"
	cQuery +=   " AND DB_SERIE   = '"+cSerie+"'"
	cQuery +=   " AND DB_CLIFOR  = '"+cCliFor+"'"
	cQuery +=   " AND DB_LOJA    = '"+cLoja+"'"
	cQuery +=   " AND DB_SERVIC  = '"+cServico+"'"
	cQuery +=   " AND DB_ATUEST  = 'N'"
	cQuery +=   " AND DB_ESTORNO = ' '"
	cQuery +=   " AND DB_STATUS  = '3'"
	cQuery +=   " AND DB_IDDCF   = '"+cDcfId+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasNew,.F.,.T.)

	If (cAliasNew)->(!Eof())
		lRet := .F.
	EndIf
	(cAliasNew)->(DbCloseArea())

RestArea(aAreaAnt)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DLGA150   ºAutor  ³Microsiga           º Data ³  12/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste das perguntas 03 e 14                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()
Local cPerg      := PADR("DLA150",Len(SX1->X1_GRUPO))
Local nTamCod    := TamSX3('DCF_CODPRO')[1]
Local lRet       := .T.
Local aOpcoes03  := {{'Nao Executados ', 'No Ejecutado   ', 'Not Executed   '}, {'Interrompidos  ', 'Interrumpido   ', 'Interrupted    '}, {'Ja Executados  ', 'Ejecutados  ',    'Executeds  '}, {'Apto a Executar', 'Apto Ejecutar', 'Ready Execute'}, {'Apto a Estornar', 'Apto Estornar', 'Ready Rev.'}}
Local aOpcoes14  := {{'Entradas       ', 'Entradas       ', 'Inflow         '}, {'Saidas         ', 'Salidas        ', 'Outflows       '}, {'Cargas Unitiz. ', 'Cargas Unitiz. ', 'Loads '     }, {'Internos       ', 'Internos     ', 'Internals    '}, {'Todos          ', 'Todos        ', 'All       '}}
Local aHelpPor01 := {'Serviço Inicial a ser exibido. ',            '', ''}
Local aHelpEsp01 := {'Servicio inicial que se debe exhibir.',      '', ''}
Local aHelpEng01 := {'Initial service to be displayed.',           '', ''}
Local aHelpPor02 := {'Serviço Final a ser exibido.',               '', ''}
Local aHelpEsp02 := {'Servicio final que se debe exhibir.',        '', ''}
Local aHelpEng02 := {'Final service to be displayed.',             '', ''}
Local aHelpPor03 := {'Seleciona o Status dos Servicos. Observe',   'que somente Servicos Interrompidos ou   ', 'Executados poderao ser Estornados'}
Local aHelpEsp03 := {'Estatus de servicios que se deben ',         'exhibir.', ''}
Local aHelpEng03 := {'Service status to be displayed.',            '', ''}
Local aHelpPor04 := {'Documento Inicial a ser exibido.',           '', ''}
Local aHelpEsp04 := {'Documento inicial que se debe exhibir.',     '', ''}
Local aHelpEng04 := {'Initial document to be displayed.',          '', ''}
Local aHelpPor05 := {'Documento Final a ser exibido. ',            '', ''}
Local aHelpEsp05 := {'Documento final que se debe exhibir.',       '', ''}
Local aHelpEng05 := {'Final document to be displayed. ',           '', ''}
Local aHelpPor06 := {'Data Inicial: Somente servicos gerados ',    'em data igual ou posterior a esta ',      'serao mostrados.'}
Local aHelpEsp06 := {'Fecha Inicial: Solamente seran mostrados ',  'servicios generados en fecha igual o ',   'posterior a esta'}
Local aHelpEng06 := {'Initial date: only services generated in ',  'a date equal or posterior to the ',       'present one will be displayed.'}
Local aHelpPor07 := {'Data Final: Somente servicos gerados ',      'em data igual ou anterior a esta ',       'serao mostrados.'}
Local aHelpEsp07 := {'Fecha Final: Solamente seran mostrados ',    'servicios generados en fecha igual ',     'o anterior a esta.'}
Local aHelpEng07 := {'Final date: only services generated in ',    'a date equal or previous to the ',        'present one will be displayed. '}
Local aHelpPor08 := {'Produto Inicial: Somente servicos com ',     'código igual ou posterior a este ',       'serao exibidos.'}
Local aHelpEsp08 := {'Producto Inicial: Solamente seran ',         'mostrados servicios con codigo igual ',   'o posterior a este.'}
Local aHelpEng08 := {'Initial product: only services generated ',  'with a code equal or posterior ',         'to this one will be displayed.'}
Local aHelpPor09 := {'Produto Final: Somente servicos com ',       'código igual ou inferior a este ',        'serao exibidos.'}
Local aHelpEsp09 := {'Producto Final: Solamente seran mostrados ', 'servicios con codigo igual o ',           'inferior a este.'}
Local aHelpEng09 := {'Final product: only services generated ',    'with a code equal or prvious ',           'to this one will be displayed.'}
Local aHelpPor10 := {'Cliente/Fornecedor De: Somente Servicos ',   'com Cliente ou Fornecedor igual ',        'ou posterior a este serao exibidos.'}
Local aHelpEsp10 := {'De Cliente / Proveedor: Solamente seran ',   'exhibidos Servicios con Cliente o ',      'Proveedor igual o posterior a este.'}
Local aHelpEng10 := {'From Customer/Supplier: Only services with ','customer or supplier equal or ',          'posterior to this one will be displayed. '}
Local aHelpPor11 := {'Cliente/Fornecedor Até: Somente Servicos ',  'com Cliente ou Fornecedor igual ou ',     'inferior a este serao exibidos.'}
Local aHelpEsp11 := {'A Cliente / Proveedor: Solamente seran ',    'mostrados Servicios con Cliente o ',      'Proveedor igual o inferior a este.'}
Local aHelpEng11 := {'To Customer/Supplier: Only services with ',  'customer or supplier equal or ',          'previous to this one will be displayed.'}
Local aHelpPor12 := {'Loja De: Somente Servicos com Loja igual ',  'ou posterior a este serao exibidos',      ''}
Local aHelpEsp12 := {'De Tienda: Solamente seran mostrados ',      'Servicios con Tienda igual o ',           'posterior a este.'}
Local aHelpEng12 := {'From Shop: Only services with shop equal ',  'or posterior to this one ',               'will be displayed.'}
Local aHelpPor13 := {'Loja Até: Somente Servicos com Loja igual ', 'ou inferior a este serao exibidos.',      ''}
Local aHelpEsp13 := {'A Tienda: Solamente seran mostrados ',       'Servicios con Tienda igual o ',           'inferior a este.'}
Local aHelpEng13 := {'To Shop: Only services with shop equal ',    'or previous to this one ',                'will be displayed.'}
Local aHelpPor14 := {'Escolha o Tipo de Servico. Entradas(NFs)',   'Saidas(PVs), Cargas Unitizadas, Internos','(OSs Manuais, Mov.Internos) ou Todos'}
Local aHelpEsp14 := {'Tipo de Servicio que se debe exhibir. ',     'Entradas, Salidas, Cargas , ' ,           'Orden de Servicios ou Todos'}
Local aHelpEng14 := {'Service types to be displayed. ',            'INFLOWS, OUTFLOWS, LOADS, ',              'SERVICES ORDER'}
Local aHelpPor15 := {'Numero de Carga inicial a ser considerada, ','na Selecao de Servicos ',                 'a serem Executados.'}
Local aHelpEsp15 := {'Numero inicial de la Carga considerado ',    'en la Seleccion de los Servicios ',       'que seran ejecutados.'}
Local aHelpEng15 := {'Initial Load number considered at the ',     'Selection of Services ',                  'that will be Executed.'}
Local aHelpPor16 := {'Numero de Carga final a ser considerada ',   'na Selecao de Servicos ',                 'a serem Executados.'}
Local aHelpEsp16 := {'Numero final de la Carga considerado ',      'en la Seleccion de los Servicios ',       'que seran ejecutados.'}
Local aHelpEng16 := {'Final Load number considered at the ',       'Selection of Services ',                  'that will be Executed'}
Local aHelpPor17 := {'Configura o Refresh de tela, que permite ',  'ver novos servicos sem sair da Rotina. ', 'O tempo pode ser alterado pelo MV_WMSREFS.'}
Local aHelpEsp17 := {'Permite Habilitar ou Desabilitar ',          'Refresh Pantalla',                        ''}
Local aHelpEng17 := {'Allows to enable or disable ',               'Screen Refresh ',                         ''}
Local aHelpPor18 := {'Permite Habilitar ou Desabilitar ',          'a opcao de Estorno de Servicos. ',        'Isto e util para evitar enganos.'}
Local aHelpEsp18 := {'Permite habilitar o deshabilitar ',          'la opcion de estorno de servicios. ',     'Esto es util para evitar errores.'}
Local aHelpEng18 := {'Allows to enable or disable ',               'the option "Reversal of Services". ',     'This is useful to avoid mistakes.'}
Local aHelpPor19 := {'Estorna servicos gerados ',                  'automaticamente ',                        'a partir do documento original.'}
Local aHelpEsp19 := {'Estorna servicios generados',                'automaticamente ',                        'a partir del documento original.'}
Local aHelpEng19 := {'Reverses services ',                         'automatically generated ',                'from the original document.'}
Local nPresel    := 0
dbSelectArea('SX1')
dbSetOrder(1)
//-- Verifica se a pergunta 08 esta atualizada
If SX1->(MsSeek(cPerg+'08', .F.) .And. X1_TAMANHO <> nTamCod)
	Reclock('SX1', .F.)
	SX1->X1_TAMANHO := nTamCod
	MsUnlock()
EndIf
//-- Verifica se a pergunta 09 esta atualizada
If SX1->(MsSeek(cPerg+'09', .F.) .And. X1_TAMANHO <> nTamCod)
	Reclock('SX1', .F.)
	SX1->X1_TAMANHO := nTamCod
	MsUnlock()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Status do Servico ? 1-Nao Executados                                  ³
//³                     2-Interrompidos                                   ³
//³                     3-Ja Executados                                   ³
//³                     4-Aptos a Execucao (Nao Executados e Iterrompidos)³
//³                     5-Aptos ao Estorno (Ja Executados e Interrompidos)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX1->(dbSeek(cPerg+'03', .F.) .And. ("INTERROMPIDO" $ Upper(X1_DEF01) .Or. "JA EXECUTADOS" $ Upper(X1_DEFSPA3)))
	If (lRet:=RecLock('SX1', .F.))
		If SX1->X1_PRESEL == 1 //-- Se estava setado para "1-Interrompido" altera para "2-Interrompido"
			nPresel := 2
		Elseif SX1->X1_PRESEL == 2 //-- Se estava setado para "2-Nao Executado" altera para "1-Nao Executado"
			nPresel := 1
		Else //-- Se estava setado para "3-Ambos" altera para "4-Aptos a Execucao"
			nPresel := 4
		EndIf
		dbDelete()
		MsUnLock()
		PutSx1(cPerg, '03', 'Status do Servico  ?', '¿Estat. de Servicio?', 'Service Status     ?', 'mv_ch3', 'N', 1, 0, nPresel, 'C','','','','N', 'mv_par03', aOpcoes03[1, 1], aOpcoes03[1, 2], aOpcoes03[1, 3],'', aOpcoes03[2, 1], aOpcoes03[2, 2], aOpcoes03[2, 3],aOpcoes03[3, 1],aOpcoes03[3, 2],aOpcoes03[3, 3],aOpcoes03[4, 1],aOpcoes03[4, 2],aOpcoes03[4, 3],aOpcoes03[5, 1],aOpcoes03[5, 2],aOpcoes03[5, 3], aHelpPor03, aHelpEsp03, aHelpEng03)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tipo de Servico   ? 1-Entradas                                        ³
//³                     2-Saidas                                          ³
//³                     3-Cargas Unitizadas                               ³
//³                     4-Internos                                        ³
//³                     5-Todos                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If SX1->(dbSeek(cPerg+'14', .F.) .And. ("ORDEM SERVICO" $ Upper(X1_DEF04)) .Or. AllTrim(X1_DEF05)=="")
		If (lRet:=RecLock('SX1', .F.))
			nPresel := SX1->X1_PRESEL
			dbDelete()
			MsUnLock()
		EndIf
	EndIf
	PutSx1(cPerg, '14', 'Tipo de Servico    ?', '¿Tipo de Servicio  ?', 'Service Type       ?', 'mv_che', 'N', 1, 0, nPresel, 'C','','','','N', 'mv_par14', aopcoes14[1, 1], aOpcoes14[1, 2], aOpcoes14[1, 3],'', aOpcoes14[2, 1], aOpcoes14[2, 2], aOpcoes14[2, 3],aOpcoes14[3, 1],aOpcoes14[3, 2],aOpcoes14[3, 3],aOpcoes14[4, 1],aOpcoes14[4, 2],aOpcoes14[4, 3],aOpcoes14[5, 1],aOpcoes14[5, 2],aOpcoes14[5, 3], aHelpPor14, aHelpEsp14, aHelpEng14)
EndIf
If !lRet
	If Aviso('Ajustando SX1...', 'As perguntas 03 e 14 pertencentes ao grupo DLA150 nao puderam ser alteradas. Verifique se o arquivo de perguntas (SX1) esta em uso exclusivo.', {'Tenta Novamente', 'Abandona'}) == 1
		lRet := AjustaSX1()
	EndIf
Else
	PutSx1('DLA150', '15', 'Carga De           ?', '¿De Carga          ?', 'From Load          ?', 'mv_chf', 'C', 6, 0, 0, 'G','','','','N', 'mv_par15',''               ,''               ,''               ,''       ,''               ,''               ,''               ,''               ,''               ,''               ,''           ,''            ,''            ,'','','', aHelpPor15, aHelpEsp15, aHelpEng15)
	PutSx1('DLA150', '16', 'Carga Ate          ?', '¿A  Carga          ?', 'To Load            ?', 'mv_chg', 'C', 6, 0, 0, 'G','','','','N', 'mv_par16',''               ,''               ,''               , 'zzzzzz',''               ,''               ,''               ,''               ,''               ,''               ,''           ,''            ,''            ,'','','', aHelpPor16, aHelpEsp16, aHelpEng16)
	PutSx1('DLA150', '17', 'Refresh Autom. Tela?', 'Refresh Autom. Tela?', 'Refresh Autom. Tela?', 'mv_chh', 'N', 1, 0, 1, 'C','','','','N', 'mv_par17','Refresh 1o Reg.','Refresh 1o Reg.','Refresh 1o Reg.',''       ,'Refresh Ult.Reg','Refresh Ult.Reg','Refresh Ult.Reg','Sem Refresh    ','Sem Refresh    ','Sem Refresh    ',''           ,''            ,''            ,'','','', aHelpPor17, aHelpEsp17, aHelpEng17)
	PutSx1('DLA150', '18', 'Habilita Estorno   ?', 'Habilita Estorno   ?', 'Habilita Estorno   ?', 'mv_chi', 'N', 1, 0, 2, 'C','','','','N', 'mv_par18','Sim            ','Si             ','Yes            ',''       ,'Nao            ','No             ','No             ',''               ,''               ,''               ,''           ,''            ,''            ,'','','', aHelpPor18, aHelpEsp18, aHelpEng18)
	PutSx1('DLA150', '19', 'Estorna Serv.Autom.?', 'Estorna Serv.Autom.?', 'Estorna Serv.Autom.?', 'mv_chj', 'N', 1, 0, 2, 'C','','','','N', 'mv_par19','Sim            ','Si             ','Yes            ',''       ,'Nao            ','No             ','No             ',''               ,''               ,''               ,''           ,''            ,''            ,'','','', aHelpPor19, aHelpEsp19, aHelpEng19)
	//-- Incluir Help
	PutSX1Help("P."+cPerg+"01.",aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSX1Help("P."+cPerg+"02.",aHelpPor02,aHelpEng02,aHelpEsp02)
	PutSX1Help("P."+cPerg+"03.",aHelpPor03,aHelpEng03,aHelpEsp03)
	PutSX1Help("P."+cPerg+"04.",aHelpPor04,aHelpEng04,aHelpEsp04)
	PutSX1Help("P."+cPerg+"05.",aHelpPor05,aHelpEng05,aHelpEsp05)
	PutSX1Help("P."+cPerg+"06.",aHelpPor06,aHelpEng06,aHelpEsp06)
	PutSX1Help("P."+cPerg+"07.",aHelpPor07,aHelpEng07,aHelpEsp07)
	PutSX1Help("P."+cPerg+"08.",aHelpPor08,aHelpEng08,aHelpEsp08)
	PutSX1Help("P."+cPerg+"09.",aHelpPor09,aHelpEng09,aHelpEsp09)
	PutSX1Help("P."+cPerg+"10.",aHelpPor10,aHelpEng10,aHelpEsp10)
	PutSX1Help("P."+cPerg+"11.",aHelpPor11,aHelpEng11,aHelpEsp11)
	PutSX1Help("P."+cPerg+"12.",aHelpPor12,aHelpEng12,aHelpEsp12)
	PutSX1Help("P."+cPerg+"13.",aHelpPor13,aHelpEng13,aHelpEsp13)
	PutSX1Help("P."+cPerg+"14.",aHelpPor14,aHelpEng14,aHelpEsp14)
	PutSX1Help("P."+cPerg+"15.",aHelpPor15,aHelpEng15,aHelpEsp15)
	PutSX1Help("P."+cPerg+"16.",aHelpPor16,aHelpEng16,aHelpEsp16)
	PutSX1Help("P."+cPerg+"17.",aHelpPor17,aHelpEng17,aHelpEsp17)
	PutSX1Help("P."+cPerg+"18.",aHelpPor18,aHelpEng18,aHelpEsp18)
	PutSX1Help("P."+cPerg+"19.",aHelpPor19,aHelpEng19,aHelpEsp19)
EndIf
Return lRet

//-------------------------------------------------------------------------------------------
/*/{Protheus.doc} ChkTipServ
Verifica se o tipo de serviço do servico informado é igual ao tipo de serviço das ordens de servico selecionadas
@author felipe.m
@since 23/10/2014
@version 1.0
@param cServico, character, Código do serviço selecionado
@param cTipoServ, character, Tipo de serviço atual
/*/
//-------------------------------------------------------------------------------------------
Static Function ChkTipServ(cServico, cTipoServ)
Local lRet := .T.

	dbSelectArea("DC5")
	DC5->(dbSetOrder(1))
	If DC5->(dbSeek(xFilial('DC5')+cServico))
		If DC5->DC5_TIPO <> cTipoServ
			Help(,,'HELP',,STR0034,1,0,) //"O Tipo do Servico informado difere do tipo de Servico dos itens marcados."
			lRet := .F.
		EndIf
	EndIf
Return lRet