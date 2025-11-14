#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE "DBTREE.CH"
#INCLUDE "MSGRAPHI.CH"
#INCLUDE "TBICONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT91 ³ Autor ³ Luis Alberto          ³ Data ³ 17/12/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Ordem de embarque          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A031/13 - SLIIC - Chamado 287585						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³08/04/14³287585 ³ Adiicona botao para informar a data e hora  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³28/09/15³329727 ³ Permite alterar a placa do cavalo na ordem  ³±±
±±³          ³        ³       ³ de embarque                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre  MRC³26/08/16³351781 ³Refatorado codigo p/ Manut. OE               ³±±
±±³          ³        ³       ³possibilitando que as OE iniciem pelo depto. ³±±
±±³          ³        ³       ³de logistica ficando somente pela expedicao  ³±±
±±³          ³        ³       ³amarrar a(s) NF(s) que estao faturadas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre  MRC³26/08/16³353923 ³Ajuste de query permitindo retornar NF       ³±±
±±³          ³        ³       ³fora database do sistema                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Andre (MRC)   ³ 17/01/17 ³ CH: 359552 Tratado exclusao tabela ZZJ       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³21/02/17³CH:360684 altera no pedido quando e alterado o     ³±±
±±³            ³        ³ codigo da transportadora na ordem de embarque     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³26/07/17³CH:362811 Protheus 12. Alteração de layout.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ALUFAT91()

LOCAL aCores  := {}

PRIVATE dDataOe	:= dDatabase
PRIVATE cHoraOe	:= Time()

PRIVATE aRotina := { { OemToAnsi("Pesquisar")	,"AxPesqui"							, 0, 1}, ;	//"Pesquisar"
					 { OemToAnsi("Visualizar")	,"U_fManut('V', ZZC->(Recno()))"	, 0, 2}, ;	//"Visualizar"
					 { OemToAnsi("Incluir")		,"U_fInclui"						, 0, 3}, ;	//"Incluir"
					 { OemToAnsi("Alterar")		,"U_fAltera"						, 0, 4}, ;	//"Alterar"
					 { OemToAnsi("Excluir")		,"U_fManut('E', ZZC->(Recno()))"	, 0, 5}, ;	//"Excluir"
					 { OemToAnsi("Pesq. NF")	,"U_fPesNF"							, 0, 6}, ;	//"Pesquisa Nota Fiscal já incluida dentro de uma OE"
					 { OemToAnsi("Manut. NF")   ,"U_fIncNF"							, 0, 6} }	//"Manutenção de Documento Fiscal Saida - Inclusão de Documentos"	//André (MRC) - 01/09/2016 - Chamado: 353923 - Alterado chamada de função

//cCadastro := OemToAnsi("Planjemaneot de Ordem de Embarque") 
cCadastro := OemToAnsi("Planejamento de Ordem de Embarque")

AAdd(aCores, {"!EMPTY( DTOS( ZZC_A_DTEX ) )", "DISABLE"} )		//Ordem de embarque cancelada
AAdd(aCores, {"EMPTY( DTOS( ZZC_A_DTEX ) )",  "ENABLE"} )		//Ordem de embarque ativa

dbSelectArea("ZZC")
dbSetOrder( 1 )
MBrowse( 06, 01, 22, 75, "ZZC", , , , , , aCores )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fInclui ³ Autor ³ Andre (MRC)           ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por incluir uma ordem de embarque              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fInclui()

Private aCBOXStatu := {"0=Programacao", "1=Carregando", "2=Faturado"}
Private nCBOXStatu
Private dGETDtCarr := dDatabase
Private dGETDtEntr := dDatabase
Private nGETOrdEmb := 0
Private cGETCodCli := Space(06)
Private cGETLojaCl := Space(02)
Private cGETCodTra := Space(06)
Private cGETLojaTr := Space(02)
Private cGETTpVeic := Space(03)
Private cGETPlacaC := Space(07)
Private cGETPedido := Space(06)
Private cGETItPedi := Space(02)
Private cGETProdut := Space(15)
Private nGETQtdPal := 0
Private nGETQtd    := 0

SetPrvt("oWindow", "oSay1", "oSay2", "oSay3", "oSay4", "oSay5", "oSay6", "oSAYDescCl", "oSay8", "oSAYDescTr")
SetPrvt("oSAY11", "oSAYDescTp", "oSay13", "oSay14", "oSay15", "oSay16", "oSAYDescPr", "oSay18", "oSay19", "oSayQtd")
SetPrvt("oCBOXStat", "oGETDtCarr", "oGETDtEntr", "oGETOrdEmb", "oGETCodCli", "oGETLojaCl")
SetPrvt("oGETCodTr", "oGETLojaTr")
SetPrvt("oGETTpVeic", "oGETPlacaC", "oGETPedido", "oGETItPedi", "oGETProdut")
SetPrvt("oGETQtdPal", "oGETQtd", "oBTNConfirma", "oBTNCancela")

nGETOrdEmb := U_fProximoOE()

oWindow    := MSDialog():New( 188, 1622, 464, 2317, "oWindow", , , .F., , , , , , .T., , , .T. )
oSay1      := TSay():New( 008, 008, {||"Status Carregamento"},	oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 052, 008 )
oSay2      := TSay():New( 008, 148, {||"Dt. Carregamento"},		oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 044, 008 )
oSay3      := TSay():New( 008, 248, {||"Dt. Engrega"},			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
oSay4      := TSay():New( 024, 016, {||"Ordem Embarque"},		oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 044, 008 )
oSay5      := TSay():New( 024, 104, {||"Cliente"},				oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
oSay6      := TSay():New( 024, 168, {||"Loja"},					oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 016, 008 )
oSAYDescCl := TSay():New( 024, 212, {||""},						oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 120, 008 )
oSay8      := TSay():New( 040, 021, {||"Transportadora"},		oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 008 )
oSAYDescTr := TSay():New( 041, 109, {||""},						oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 179, 008 )
oSay11     := TSay():New( 056, 030, {||"Tp. Veiculo"},			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 028, 008 )
oSAYDescTp := TSay():New( 056, 102, {||""},						oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 082, 008 )
oSay13     := TSay():New( 056, 192, {||"Placa Cavalo"},			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
//oSay14     := TSay():New( 072, 040, {||"Pedido"},				oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 016, 008 )
//oSay15     := TSay():New( 072, 108, {||"Item"},					oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 012, 008 )
//oSay16     := TSay():New( 072, 152, {||"Produto"},				oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
//oSAYDescPr := TSay():New( 072, 234, {||""},						oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 102, 008 )
//oSay18     := TSay():New( 088, 029, {||"Qtd. Palete"},			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 028, 008 )
//oSay19     := TSay():New( 088, 108, {||"Quantidade"},			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
//oSayQtd    := TSay():New( 088, 140, {||""},						oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

oCBOXStatu := TComboBox():New( 008, 064, {|u| If(PCount()>0,nCBOXStatu	:=u, nCBOXStatu ) }	, aCBOXStatu , 072, 010, oWindow, , , , CLR_BLACK, CLR_WHITE, .T., , "", , , , , , , nCBOXStatu )
oGETDtCarr := TGet():New( 008, 196, {|u| If(PCount()>0, dGETDtCarr		:=u, dGETDtCarr ) }	, oWindow, 044, 008, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "dGETDtCarr", , )
oGETDtEntr := TGet():New( 008, 284, {|u| If(PCount()>0, dGETDtEntr		:=u, dGETDtEntr ) }	, oWindow, 048, 008, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "dGETDtEntr", , )
oGETOrdEmb := TGet():New( 024, 064, {|u| If(PCount()>0, nGETOrdEmb		:=u, nGETOrdEmb ) }	, oWindow, 032, 008, "9999999999", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "nGETOrdEmb", , )
oGETCodCli := TGet():New( 024, 128, {|u| If(PCount()>0, cGETCodCli		:=u, cGETCodCli ) }	, oWindow, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "SA1", "cGETCodCli", , )
oGETCodCli:bValid := {|| fVldCad( cGETCodCli, , "C" ) }

oGETLojaCl := TGet():New( 024, 184, {|u| If(PCount()>0, cGETLojaCl		:=u, cGETLojaCl )}	, oWindow, 016, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "cGETLojaCliente", , )
oGETLojaCl:bValid := {|| fVldCad( cGETCodCli, cGETLojaCl, "C" ) }

oGETCodTra := TGet():New( 040, 064, {|u| If(PCount()>0, cGETCodTra		:=u, cGETCodTra ) }	, oWindow, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "SA4", "cGETCodTra", , )
oGETCodTra:bValid := {|| fVldCad( cGETCodTra, , "T" ) }

oGETTpVeic := TGet():New( 056, 064, {|u| If(PCount()>0, cGETTpVeic		:=u, cGETTpVeic ) }	, oWindow, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "ZZF", "cGETTpVeic", , )
oGETTpVeic:bValid := {|| fVldCad( cGETTpVeic, , "V" ) }

oGETPlacaC := TGet():New( 056, 228, {|u| If(PCount()>0, cGETPlacaC		:=u, cGETPlacaC ) }	, oWindow, 040, 008, "@!!!9999", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "cGETPlacaC", , )
//oGETPedido := TGet():New( 072, 064, {|u| If(PCount()>0, cGETPedido		:=u, cGETPedido ) }	, oWindow, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "SC6", "cGETPedido", , )
//oGETPedido:bValid := {|| fVldCad( cGETPedido, , "PV" ) }

//oGETItPedi := TGet():New( 072, 128, {|u| If(PCount()>0, cGETItPedi		:=u, cGETItPedi ) }	, oWindow, 016, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETItPedi", , )
//oGETProdut := TGet():New( 072, 176, {|u| If(PCount()>0, cGETProdut		:=u, cGETProdut ) }	, oWindow, 052, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETProdut", , )
//oGETQtdPal := TGet():New( 088, 064, {|u| If(PCount()>0, nGETQtdPal		:=u, nGETQtdPal ) }	, oWindow, 032, 008, "999", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "nGETQtdPal", , )
//oGETQtdPal:bValid := {|| ( oSayQtd:SetText( Transform( ( nGETQtdPal * GetAdvFVal("SB5", "B5_QPA", xFilial("SB5") + AllTrim( cGETProdut ), 1, "" ) ), "999,999.999" ) ) ) }

//oBTNConfirma := TButton():New( 109, 236, "Confirma", oWindow, {|| fConfirma( nCBOXStatu, dGETDtCarr, dGETDtEntr, nGETOrdEmb, cGETCodCli, cGETLojaCl, cGETCodTra, cGETTpVeic, cGETPlacaC, cGETPedido, cGETItPedi, cGETProdut, nGETQtdPal ), oWindow:End() } , 044, 012, , , , .T., , "", , , , .F. )
oBTNConfirma := TButton():New( 109, 236, "Confirma", oWindow, {|| fConfirma( nCBOXStatu, dGETDtCarr, dGETDtEntr, nGETOrdEmb, cGETCodCli, cGETLojaCl, cGETCodTra, cGETTpVeic, cGETPlacaC ), oWindow:End() } , 044, 012, , , , .T., , "", , , , .F. )
oBTNCancela  := TButton():New( 109, 285, "Cancela", oWindow, {|| .F., oWindow:End() }, 044, 012, , , , .T., , "", , , , .F. )

oWindow:Activate(, , , .T.)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT91FIL ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona na Ordem de Embarque da Nota Fiscal informada		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fAltera

Local nRet		:= 0
Local nOrdEmb
Local nTranspOE := ""

nRet := AxAltera("ZZC", ZZC->(RecNo()), 4, /*aAcho*/, /*aAlter*/, , , /*cTudOk*/, , ,  , , , .T.)

nOrdEmb	:= ZZC->ZZC_A_OE
nTranspOE := ZZC->ZZC_A_TRAN

If nRet == 1
	dbSelectArea("ZZC")
	If Reclock("ZZC", .F.)
		ZZC->ZZC_A_DTAL	:= dDatabase
		ZZC->ZZC_A_HRAL	:= Time()
		MsUnlock()
	EndIf
	
	// Ricardo Lima - 21/02/17
	DbSelectArea("ZZJ")
	DbSetOrder(1)
	if DbSeek( xFilial("ZZJ") + Alltrim( Str( nOrdEmb ) ) )
	
	 While ZZJ->(!EOF()) .AND. ZZJ->ZZJ_A_OE == nOrdEmb .AND. ZZJ_FILIAL == xFilial("ZZJ")
	  DbSelectArea("SC5")
	  DbSetOrder(1)
	  IF DbSeek( xFilial("SC5") + ZZJ->ZZJ_A_PED )
	   If Reclock("SC5", .F.)
		 SC5->C5_TRANSP := nTranspOE
		MsUnlock()
	   EndIf
	  ENDIF
	 
	  ZZJ->(DbSkip())
	 END	
	endif

	U_fGravaZZE( nOrdEmb, "A" )
Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT91FIL ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Posiciona na Ordem de Embarque da Nota Fiscal informada		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fManut( pOpcao, pRecnoZZC )

Private cGETCodCli := Space(06)
Private cGETCodTra := Space(06)
Private dGETDtCarr := dDatabase
Private dGETDtEntr := dDatabase
Private cGETLojaCl := Space(02)
Private cGETLojaTr := Space(02)
Private nGETOrdEmb := 0
Private cGETTpVeic := Space(03)
Private cGETPlacaC := Space(08)
Private cGETStatu  := Space(20)
Private aCpoBro    := {}
Private cMark		:= GetMark()
Private oMark
Private lInverte	:= .F.
//Private cGETPedido := Space(06)
//Private cGETItPedi := Space(02)
//Private cGETProdut := Space(15)
//Private nGETQtdPal := 0

aCpoBro		:= { {"MARCA",		, " ",				"  "}, ;
				 {"ZZD_FILIAL",	, "Filial",			"@!"}, ;
				 {"ZZD_A_ITEM",	, "Item",			"@!"}, ;
				 {"ZZD_A_OE",	, "Ord. Embarque",	"@!"}, ;
				 {"ZZD_A_DOC",	, "Documento", 		"@!"}, ;
				 {"ZZD_A_SER",	, "Serie", 			"@!"}, ;
				 {"ZZD_A_PLCR",	, "Placa Carreta",	"@!"} }

cGETStatu	:= NGRetSX3Box("ZZC_A_STCA", ZZC->ZZC_A_STCA )
dGETDtCarr	:= ZZC->ZZC_A_DTCA
dGETDtEntr	:= ZZC->ZZC_A_DTEN
nGETOrdEmb	:= ZZC->ZZC_A_OE
cGETCodCli	:= ZZC->ZZC_A_CLI
cGETLojaCl	:= ZZC->ZZC_A_LJCL
cGETCodTra	:= ZZC->ZZC_A_TRAN
cGETTpVeic	:= ZZC->ZZC_A_TPVE
cGETPlacaC	:= ZZC->ZZC_A_PLCV
//cGETPedido	:= ZZC->ZZC_A_PED
//cGETItPedi	:= ZZC->ZZC_A_ITPE
//cGETProdut	:= ZZC->ZZC_A_PRPE
//nGETQtdPal	:= ZZC->ZZC_A_QTPA

SetPrvt("oDLGVisExc", "oSay1", "oSay2", "oSay3", "oSay4", "oSay5", "oSay6", "oSay8", "oSay9", "oSay11", "oSay13", "oSay14", "oSay15", "oSay16", "oSay18", "oSay19")
SetPrvt("oSAYDescCl", "oSAYDescTr", "oSAYDescTp", "oSAYDescPr")

SetPrvt("oGETStatu", "oGETDtCarr", "oGETDtEntr", "oGETOrdEmb", "oGETCodCli", "oGETLojaCl", "oGETCodTra", "oGETTpVeic", "oGETPlacaC", "oGETPedido")
SetPrvt("oGETItPedi", "oGETProdut", "oGETQtdPal")
SetPrvt("oBTNConfir", "oBTNCancel", "oBROWSER")

oDLGVisExc := MSDialog():New( 100, 1608, 599, 2303, "Planejamento Ordem de Embarque", , , .F., , , , , , .T., , , .T. )

oSay1      := TSay():New( 008, 008, {||"Status Carregamento"},	oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 052, 008 )
oSay2      := TSay():New( 008, 148, {||"Dt. Carregamento"},		oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 044, 008 )
oSay3      := TSay():New( 008, 248, {||"Dt. Engrega"},			oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
oSay4      := TSay():New( 024, 016, {||"Ordem Embarque"},		oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 044, 008 )
oSay5      := TSay():New( 024, 104, {||"Cliente"},				oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
oSay6      := TSay():New( 024, 168, {||"Loja"},					oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 016, 008 )
oSAYDescCl := TSay():New( 024, 212, {||""},						oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 120, 008 )
oSay8      := TSay():New( 040, 021, {||"Transportadora"},		oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 008 )
oSAYDescTr := TSay():New( 041, 109, {||""},						oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 179, 008 )
oSay11     := TSay():New( 056, 030, {||"Tp. Veiculo"},			oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 028, 008 )
oSAYDescTp := TSay():New( 056, 102, {||""},						oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 082, 008 )
oSay13     := TSay():New( 056, 192, {||"Placa Cavalo"},			oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
//oSay14     := TSay():New( 072, 040, {||"Pedido"},				oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 016, 008 )
//oSay15     := TSay():New( 072, 108, {||"Item"},					oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 012, 008 )
//oSay16     := TSay():New( 072, 152, {||"Produto"},				oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
//oSAYDescPr := TSay():New( 072, 234, {||""},						oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 102, 008 )
//oSay18     := TSay():New( 088, 029, {||"Qtd. Palete"},			oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 028, 008 )
//oSay19     := TSay():New( 088, 108, {||"Quantidade"},			oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
//oSayQtd    := TSay():New( 088, 140, {||""},						oDLGVisExc, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

oSAYDescCl:SetText( GetAdvFVal("SA1", "A1_NOME", xFilial("SA1") + AllTrim( cGETCodCli ), 1, "" ) )
oSAYDescTr:SetText( GetAdvFVal("SA4", "A4_NOME", xFilial("SA4") + AllTrim( cGETCodTra ), 1, "" ) )
oSAYDescTp:SetText( GetAdvFVal("ZZF", "ZZF_A_DESC", xFilial("ZZF") + AllTrim( cGETTpVeic ), 1, "" ) )
//oSAYDescPr:SetText( GetAdvFVal("SB1", "B1_DESC", xFilial("SB1") + AllTrim( cGETProdut ), 1, "" ) )

oGETStatu  := TGet():New( 008, 064, {|u| If(PCount()>0, cGETStatu		:=u, cGETStatu ) }	, oDLGVisExc, 044, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETStatu", , )
oGETDtCarr := TGet():New( 008, 196, {|u| If(PCount()>0, dGETDtCarr		:=u, dGETDtCarr ) }	, oDLGVisExc, 044, 008, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "dGETDtCarr", , )
oGETDtEntr := TGet():New( 008, 284, {|u| If(PCount()>0, dGETDtEntr		:=u, dGETDtEntr ) }	, oDLGVisExc, 048, 008, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "dGETDtEntr", , )
oGETOrdEmb := TGet():New( 024, 064, {|u| If(PCount()>0, nGETOrdEmb		:=u, nGETOrdEmb ) }	, oDLGVisExc, 032, 008, "9999999999", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "nGETOrdEmb", , )
oGETCodCli := TGet():New( 024, 128, {|u| If(PCount()>0, cGETCodCli		:=u, cGETCodCli ) }	, oDLGVisExc, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "SA1", "cGETCodCli", , )
oGETLojaCl := TGet():New( 024, 184, {|u| If(PCount()>0, cGETLojaCl		:=u, cGETLojaCl ) }	, oDLGVisExc, 016, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETLojaCliente", , )
oGETCodTra := TGet():New( 040, 064, {|u| If(PCount()>0, cGETCodTra		:=u, cGETCodTra ) }	, oDLGVisExc, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "SA4", "cGETCodTra", , )
oGETTpVeic := TGet():New( 056, 064, {|u| If(PCount()>0, cGETTpVeic		:=u, cGETTpVeic ) }	, oDLGVisExc, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "ZZF", "cGETTpVeic", , )
oGETPlacaC := TGet():New( 056, 228, {|u| If(PCount()>0, cGETPlacaC		:=u, cGETPlacaC ) }	, oDLGVisExc, 040, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETPlacaC", , )
//oGETPedido := TGet():New( 072, 064, {|u| If(PCount()>0, cGETPedido		:=u, cGETPedido ) }	, oDLGVisExc, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "SC6", "cGETPedido", , )
//oGETItPedi := TGet():New( 072, 128, {|u| If(PCount()>0, cGETItPedi		:=u, cGETItPedi ) }	, oDLGVisExc, 016, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETItPedi", , )
//oGETProdut := TGet():New( 072, 176, {|u| If(PCount()>0, cGETProdut		:=u, cGETProdut ) }	, oDLGVisExc, 052, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETProdut", , )
//oGETQtdPal := TGet():New( 088, 064, {|u| If(PCount()>0, nGETQtdPal		:=u, nGETQtdPal ) }	, oDLGVisExc, 032, 008, "999", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .T., .F., "", "nGETQtdPal", , )

oBTNConfir := TButton():New( 217, 232, "Confirma", oDLGVisExc, {|| fConfirmaExc( pOpcao ), oDLGVisExc:End() }, 044, 012, , , , .T., , "", , , , .F. )
oBTNCancel := TButton():New( 217, 285, "Cancela", oDLGVisExc, {|| .F., oDLGVisExc:End() }, 044, 012, , , , .T., , "", , , , .F. )

fMontaDetail( ZZC->ZZC_A_OE )

oBROWSER   := MsSelect():New( "TMPZZD", "MARCA", "", aCpoBro, .F., .F., {108, 012, 208, 328}, , , oDLGVisExc )

oDLGVisExc:Activate(, , , .T.)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fConfirma  ³ Andre (MRC)                ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por confirmar inclusao da ordem de embarque    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fConfirma( pCBOXStatu, pGETDtCarr, pGETDtEntr, pGETOrdEmb, pGETCodCli, pGETLojaCl, pGETCodTra, pGETTpVeic, pGETPlacaC )		//STATIC Function fConfirma( pCBOXStatu, pGETDtCarr, pGETDtEntr, pGETOrdEmb, pGETCodCli, pGETLojaCl, pGETCodTra, pGETTpVeic, pGETPlacaC, pGETPedido, pGETItPedi, pGETProdut, pGETQtdPal )

dbSelectArea("ZZC")
If Reclock("ZZC", .T.)
	ZZC->ZZC_FILIAL := xFilial("ZZC")
	ZZC->ZZC_A_STCA	:= pCBOXStatu
	ZZC->ZZC_A_DTCA	:= pGETDtCarr
	ZZC->ZZC_A_DTEN	:= pGETDtEntr
	ZZC->ZZC_A_OE	:= pGETOrdEmb
	ZZC->ZZC_A_CLI	:= pGETCodCli
	ZZC->ZZC_A_LJCL	:= pGETLojaCl
	ZZC->ZZC_A_TRAN := pGETCodTra
	ZZC->ZZC_A_PLCV := pGETPlacaC
	ZZC->ZZC_A_TPVE	:= pGETTpVeic
	ZZC->ZZC_A_DTIN	:= dDatabase
	ZZC->ZZC_A_HRIN	:= Time()
	ZZC->ZZC_EMPORI	:= SM0->M0_CODIGO
	ZZC->ZZC_FILORI	:= SM0->M0_CODFIL
	ZZC->ZZC_NOMORI	:= Alltrim(SM0->M0_FILIAL)
	//ZZC->ZZC_A_PED	:= pGETPedido
	//ZZC->ZZC_A_ITPE	:= pGETItPedi
	//ZZC->ZZC_A_PRPE	:= pGETProdut
	//ZZC->ZZC_A_QTPA	:= pGETQtdPal
	//ZZC->ZZC_A_QTD	:= VAL( Transform( ( pGETQtdPal * GetAdvFVal("SB5", "B5_QPA", xFilial("SB5") + AllTrim( pGETProdut ), 1, "" ) ), "999,999.999" ) )
	MsUnlock()
EndIf

U_fGravaZZE( pGETOrdEmb, "I" )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fConfirmaExc ³ Andre (MRC)              ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por excluir ordem de embarque                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fConfirmaExc( pOpcao )

If pOpcao == "E"
	dbSelectArea("ZZD")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZZD") + Alltrim( Str( ZZC->ZZC_A_OE ) ) )
		While !EOF() .AND. xFilial("ZZD") == ZZD->ZZD_FILIAL .AND. ZZD->ZZD_A_OE == ZZC->ZZC_A_OE
			dbSelectArea("SF2")
		    dbSetOrder(1)
			If dbSeek( xFilial("SF2") + ZZD->ZZD_A_DOC + ZZD->ZZD_A_SER )
				RecLock("SF2", .F.)
				SF2->F2_A_OE := SPACE(01)
				MsUnLock()
			Endif
			dbSelectArea("ZZD")
			dbSkip()
		Enddo
	Endif

	//CHAMADO:359552
	//AJUSTE DE CONDIÇÃO WHERE
	dbSelectArea("ZZJ")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZZJ") + Alltrim( Str( ZZC->ZZC_A_OE ) ) )
		While !EOF() .AND. ZZJ->ZZJ_A_OE == ZZC->ZZC_A_OE
			If Empty( ZZJ->ZZJ_A_NF )
				If RecLock("ZZJ", .F.)
					dbDelete()
					MsUnLock()
				Endif
			Endif
			dbSelectArea("ZZJ")
			dbSkip()
		Enddo
	Endif

	dbSelectArea("ZZC")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZZC") + Alltrim( Str( ZZC->ZZC_A_OE ) ) )
		RecLock("ZZC", .F.)
		ZZC->ZZC_A_DTEX := dDatabase
		ZZC->ZZC_A_HREX := Time()
		MsUnLock()
	Endif

	U_fGravaZZE( ZZC->ZZC_A_OE, "E" )
Endif

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fVldCad  ³ Andre (MRC)                  ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por validar os dados digitados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fVldCad( pCod, pLoja, pTipo )

If pTipo == "C"
	SA1->( dbSetOrder( 1 ) )
	If !SA1->( dbSeek( xFilial("SA1") + If( !Empty( pLoja ), pCod + pLoja, pCod ) ) )
		Alert("Cliente não encontrado !!!")
		oGETCodCli:Setfocus()
		Return .F.
	Else
		cGETLojaCl := SA1->A1_LOJA
		oSAYDescCl:SetText( SA1->A1_NOME )
	EndIf
ElseIf pTipo == "T"
	SA4->( dbSetOrder( 1 ) )
	If !SA4->( dbSeek( xFilial("SA4") + pCod ) )
		Alert("Transportadora não encontrado !!!")
		oGETCodTra:Setfocus()
		Return .F.
	Else
		oSAYDescTr:SetText( SA4->A4_NOME )
	EndIf
ElseIf pTipo == "V"
	ZZF->( dbSetOrder( 1 ) )
	If !ZZF->( dbSeek( xFilial("ZZF") + pCod ) )
		Alert("Tipo de Veículo não encontrado !!!")
		oGETTpVeic:Setfocus()
		Return .F.
	Else
		oSAYDescTp:SetText( ZZF->ZZF_A_DESC )
	EndIf
Endif
//ElseIf pTipo == "PV"
//	SC6->( dbSetOrder( 1 ) )
//	If !SC6->( dbSeek( xFilial("SC6") + SC6->C6_NUM + SC6->C6_ITEM + SC6->C6_PRODUTO ) )
//		Alert("Pedido + Item + Produto não encontrado !!!")
//		oGETPedido:Setfocus()
//		Return .F.
//	Else
//		cGETItPedi := SC6->C6_ITEM
//		cGETProdut := SC6->C6_PRODUTO
//		oSAYDescPr:SetText( GetAdvFVal("SB1", "B1_DESC", xFilial("SB1") + AllTrim( SC6->C6_PRODUTO ), 1, "" ) )
//	EndIf
//Endif

Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fProximoOE ³ Andre (MRC)                ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por retornar o proximo numero de ord embarqu   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fProximoOE

Local nRetOE	:= 0
Local nRecnoZZC	:= 0				//Local nRecnoZZC	:= ZZC->( Recno() )

dbSelectArea("ZZC")
//dbGoBottom()
//nRetOE := ZZC->ZZC_A_OE + 1
nRetOE := VAL( GetSXENum("ZZC", "ZZC_A_OE") )
ConfirmSX8() 	//RollBAckSx8()

dbSelectArea("ZZC")
//dbGoTo( nRecnoZZC )

Return( nRetOE )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fNSliic    ³ Andre (MRC)                ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por retornar o prox. nr na tabela de sincro-   ³±±
±±³          ³ nismo entre Protheus X Sliic                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fNSliic()

Local nRetID	:= 0
Local nRecnoZZE:= ZZE->( Recno() )

dbSelectArea("ZZE")
dbGoBottom()
nRetID := ZZE->ZZE_A_ID + 1

dbSelectArea("ZZE")
dbGoTo( nRecnoZZE )

Return(nRetID)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fGravaZZE  ³ Andre (MRC)                ³ Data ³ 03/11/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Responsavel por gravar o sincronismo entre Protheus x Slic ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fGravaZZE( nNroOE, cIncExc)

Local aAreaAtu := GetArea()
Local nIdSliic := U_fNSliic()

dbSelectArea("ZZE")
If Reclock("ZZE", .T.)
	ZZE->ZZE_FILIAL := xFilial("ZZE")
	ZZE->ZZE_A_ID   := nIdSliic
	ZZE->ZZE_A_OE   := nNroOE
	ZZE->ZZE_A_TIPO := cIncExc
	ZZE->(MsUnlock())
EndIf

RestArea( aAreaAtu )

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT91NF  ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava Ordem de Embarque e Nota fiscal (amarração entre eles  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fGravaZZD()

Local cItem := "0000"

dbSelectArea("TORDEM")
dbGoTop()
While !EOF()
	If !Empty( TORDEM->F2_OK )
		If Reclock("ZZD", .T.)
			cItem			:= Soma1( cItem, Len( cItem ) )
			ZZD->ZZD_FILIAL	:= xFilial("ZZD")
			ZZD->ZZD_A_ITEM	:= cItem
			ZZD->ZZD_A_OE	:= ZZC->ZZC_A_OE
			ZZD->ZZD_A_DOC	:= TORDEM->F2_DOC
			ZZD->ZZD_A_SER	:= TORDEM->F2_SERIE
			ZZD->ZZD_A_PLCR	:= TORDEM->F2_A_PLACA
			MsUnlock()
		Endif

		dbSelectArea("SF2")
		dbSetOrder( 1 )
		If dbSeek( xFilial("SF2") + TORDEM->F2_DOC + TORDEM->F2_SERIE )
			If Reclock("SF2", .F.)
				SF2->F2_A_OE  := Alltrim(Str( ZZC->ZZC_A_OE ) )
				MSUnlock()
			Endif
		Endif
	EndIf

	dbSelectArea("ZZC")
	dbSetOrder( 1 )
	If dbSeek( xFilial("ZZC") + Alltrim( Str( ZZC->ZZC_A_OE ) ) )
		RecLock("ZZC", .F.)
		ZZC->ZZC_A_STCA := "2"
		MsUnLock()
	Endif

	dbSelectArea("TORDEM")
	dbSkip()
EndDo

U_fGravaZZE( ZZC->ZZC_A_OE, "A" )

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT91NF  ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para digitaçao de parametros para pesquisar ord. emba ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fPesNF()

Local cNroNF := SPACE(09)
Local cSerNF := SPACE(03)

@ 150, 010 TO 250, 335 DIALOG WndNF TITLE "Número da NF"
@ 005, 010 SAY "Número da NF:"
@ 020, 010 SAY "Série da NF:"
@ 005, 075 GET cNroNF Valid !Empty( cNroNF )
@ 020, 075 GET cSerNF Valid !Empty( cSerNF )
@ 032, 100 BMPBUTTON TYPE 1 ACTION fPesNFFiltro( cNroNF, cSerNF)
@ 032, 130 BMPBUTTON TYPE 2 ACTION Close(WndNF)
ACTIVATE DIALOG WndNF CENTERED

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fPesNFFiltro ³ Autor ³ Felipe Geraldo    ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para retornar ord. embarque com base na nt fiscal     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fPesNFFiltro( cNroNF, cSerNF)

Local cQuery := ""
Local cNroOE := ""

If Select("TRBFIL") > 0
	TRBFIL->(dbCloseArea())
EndIf

cQuery := " SELECT * FROM "
cQuery += RetSqlName("ZZC")+ " ZZC "
cQuery += " INNER JOIN "
cQuery += RetSqlName("ZZD")+ " ZZD "
cQuery += " ON  ZZD_FILIAL = ZZC_FILIAL "
cQuery += " AND ZZD_A_OE   = ZZC_A_OE "
cQuery += " AND ZZD_A_DOC = '" + cNroNF + "' "
cQuery += " AND ZZD_A_SER = '" + cSerNF + "' "
cQuery += " AND ZZD.D_E_L_E_T_ = ' ' "
cQuery += " WHERE "
cQuery += " ZZC_FILIAL = '" + xFilial("ZZC") + "' AND "
cQuery += " ZZC_EMPORI = '" + SM0->M0_CODIGO + "' AND "
cQuery += " ZZC_FILORI = '" + SM0->M0_CODFIL + "' AND "
cQuery += " ZZC_A_DTEX = ' ' AND "
cQuery += " ZZC.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TOPCONN", TcGenQry(, , cQuery ), "TRBFIL", .T., .T.)

dbSelectArea("TRBFIL")
TRBFIL->(dbGoTop())
If TRBFIL->(!Eof())
	MsgInfo( "O Número da Ordem de Embarque da NF informada é: " + Alltrim( STR( TRBFIL->ZZD_A_OE ) ), "Ord. Embarque" )
Else
	MsgInfo( "NF não encontrada, ou não está vinculada a uma Ordem de Embarque ou não pertence a filial corrente!!!", "Ord. Embarque" )
EndIf

If Select("TRBFIL") > 0
	TRBFIL->(dbCloseArea())
EndIf

Close(WndNF)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT91FIL ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Janela para digitação de parametro de pesquisa de nota fiscal³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fIncNF()

PRIVATE dGETDTI  := dDatabase
PRIVATE dGETDTF  := dDatabase

SetPrvt("oDlg", "oSAYDTI", "oSAYDTF", "oGETDTI", "oGETDTF", "oBTNOK")

oDlg     := MSDialog():New( 091, 232, 273, 567, "Parâmetro", , , .F., , , , , , .T., , , .T. )

oSAYDTI  := TSay():New( 016, 028, { || "DATA DE ?"}, oDlg, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
oSAYDTF  := TSay():New( 037, 028, { || "DATA ATE ?"}, oDlg, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

oGETDTI  := TGet():New( 016, 068, { |u| If( PCount() >0, dGETDTI := u, dGETDTI ) }, oDlg, 060, 012, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "dGETDTINI", , )
oGETDTF  := TGet():New( 037, 068, { |u| If( PCount() >0, dGETDTF := u, dGETDTF ) }, oDlg, 060, 013, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "dGETDTFIM", , )

oBTNOK   := TButton():New( 060, 068, "Confirma", oDlg, {|| U_fAddNFS( dGETDTI, dGETDTF ), oDlg:End() }, 061, 012, , , , .T., , "", , , , .F. )

oDlg:Activate( , , , .T.)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAddNFS ³ Autor ³ Felipe Geraldo         ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta janela para selecção de nota fiscal                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fAddNFS( PAR01, PAR02 )

Local aButton		:= { { "Data/Hora", {|| fValidDTHR() }, OemtoAnsi( "Informar Data/Hora" ), OemtoAnsi( "Data/Hora" ) } }
Local cQuery		:= ""
Local lQuery		:= .T.
Local oWinNF

PRIVATE aArea		:= GetArea()
PRIVATE nOpcao	  	:= 0
PRIVATE lMarca		:= .F.
PRIVATE lInverte	:= .F.
PRIVATE nItens		:= 0
PRIVATE cMarca		:= Getmark()
PRIVATE aRotina		:= { {"", "", 0, 1}, {"", "", 0, 2 }, {"", "", 0, 3 }, {"", "", 0, 4 }, {"", "", 0, 5}, {"", "", 0, 6 }, {"", "", 0, 7 } }
PRIVATE aSize		:= MsAdvSize( , .F., 400 )
PRIVATE aObjects	:= { { 50, 25, .T., .F. } , { 250, 900, .T., .T. } }
PRIVATE aInfo		:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
PRIVATE aPosObj		:= MsObjSize( aInfo, aObjects, .T. )

PRIVATE cCliente	:= ZZC->ZZC_A_CLI
PRIVATE cLoja		:= ZZC->ZZC_A_LJCL
PRIVATE cTransp		:= ZZC->ZZC_A_TRAN
PRIVATE cPlacaCav	:= CriaVar("F2_A_PLACA", .F.)
PRIVATE dDatade		:= PAR01					//dDatabase		//André (MRC) - 01/09/2016 - Chamado: 353923 - Adicionado passagem de parametro
PRIVATE dDataate	:= PAR02					//dDatabase		//André (MRC) - 01/09/2016 - Chamado: 353923 - Adicionado passagem de parametro
PRIVATE cTpVeic		:= CriaVar("ZZC_A_TPVE",.F.)
PRIVATE cArqTrb3	:= CriaTrab(NIL, .F.)

PRIVATE aCampos		:= { { "F2_OK"		,"C", 02, 0 },;
				    	 { "F2_DOC"      ,"C", 09, 0 },;
				    	 { "F2_SERIE"    ,"C", 03, 0 },;
				    	 { "F2_EMISSAO"  ,"D", 08, 0 },;
				    	 { "F2_CLIENTE"  ,"C", 06, 0 },;
				    	 { "F2_LOJA"     ,"C", 02, 0 },;
				    	 { "F2_TRANSP"   ,"C", 06, 0 },;
				    	 { "F2_A_PLACA"  ,"C", 07, 0 },;
				    	 { "F2_A_OE"     ,"C", 10, 0 },;
				    	 { "F2_VOLUME1"  ,"N", 06, 0 } }

PRIVATE aCabec		:= { { "F2_OK"		, , "Ok"			, "  " },;
                    	 { "F2_DOC"		, , "Numero da NF"	, "@X" },;
                    	 { "F2_SERIE"	, , "Serie da NF"	, "@X" },;
                    	 { "F2_EMISSAO"	, , "DT Emissao"	, "@X" },;
                    	 { "F2_CLIENTE"	, , "Cliente"		, "@X" },;
                    	 { "F2_LOJA"	, , "Loja"			, "@X" },;
                    	 { "F2_TRANSP"	, , "Transp."		, "@X" },;
                    	 { "F2_A_PLACA"	, , "Placa"			, "@X" },;
                    	 { "F2_VOLUME1"	, , "Volume"		, "@R999999"} }

oWinNF := MSDialog():New( 000, 000, 480, 980, "Geração Ordem de Embarque", , , .F., , , , , , .T., , , .T. )

cQuery := "SELECT "
cQuery += "    F2_DOC, F2_SERIE, F2_EMISSAO, F2_CLIENTE, F2_LOJA, F2_TRANSP, F2_A_PLACA, F2_A_OE, F2_VOLUME1 "
cQuery += "FROM " + RETSQLNAME('SF2') + " "
cQuery += "WHERE "
cQuery += "    F2_FILIAL  = '" + xFilial("SF2") + "' "
cQuery += "AND F2_CLIENTE = '" + cCliente + "' "
cQuery += "AND F2_LOJA    = '" + cLoja + "' "
cQuery += "AND F2_TRANSP  = '" + cTransp + "' "
cQuery += "AND F2_A_OE    = ' ' "
cQuery += "AND F2_EMISSAO BETWEEN '"+DTOS( dDatade ) +"' AND '" + DTOS( dDataAte ) + "' "
cQuery += "AND D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY "
cQuery += "    F2_SERIE, F2_DOC "
cQuery := ChangeQuery( cQuery )

MEMOWrite("\SYSTEM\QUERY\ALUFATA1TRB.SQL", cQuery )
dbUseArea(.T., "TOPCONN", TCGENQRY(, , cQuery ), "TRBSF2", .F., .T.)

cChave  := "F2_DOC+F2_SERIE"
dbCreate( cArqTrb3, aCampos )
dbUseArea(.T., , cArqTrb3, "TORDEM", .F., .F.)
IndRegua("TORDEM", CriaTrab(NIL, .F.), cChave, , , "Indexando Registros" )

dbSelectArea("TRBSF2")
dbGoTop()
While !EOF()
	Reclock("TORDEM", .T.)
	TORDEM->F2_DOC     := TRBSF2->F2_DOC
	TORDEM->F2_SERIE   := TRBSF2->F2_SERIE
	TORDEM->F2_EMISSAO := STOD(TRBSF2->F2_EMISSAO)
	TORDEM->F2_CLIENTE := TRBSF2->F2_CLIENTE
	TORDEM->F2_LOJA    := TRBSF2->F2_LOJA
	TORDEM->F2_TRANSP  := TRBSF2->F2_TRANSP
	TORDEM->F2_A_PLACA := TRBSF2->F2_A_PLACA
	TORDEM->F2_A_OE    := TRBSF2->F2_A_OE
	TORDEM->F2_VOLUME1 := TRBSF2->F2_VOLUME1
	TORDEM->(MSUnlock())

	dbSelectArea("TRBSF2")
	dbSkip()
EndDo

dbSelectArea("TRBSF2")
dbCloseArea()

dbSelectArea("TORDEM")
dbGoTop()
// Alex Borges - 26/07/17
oMark 						:= MSSelect():New("TORDEM", "F2_OK", "", aCabec, lInverte, @cMarca, {040, 005, 240, 490} )
oMark:bMark					:= {|| FECHMark(cMarca, lInverte) }
oMark:oBrowse:bAllMark		:= {|| RdMarkAll("TORDEM", oMark, cMarca, "F2_OK") }
oMark:oBrowse:lhasMark		:= .T.
oMark:oBrowse:lCanAllmark	:= .F.

ACTIVATE MSDIALOG oWinNF ON INIT EnchoiceBar( oWinNF, {|| IIf( fVldPlaca( ZZC->ZZC_A_PLCV ), ( nOpcao := 1, oWinNF:End( ) ), oWinNF:Refresh( ) ) }, { || ( nOpcao := 2, oWinNF:End( ) ) }, , aButton, /*nRecno*/, /*cAlias*/, /*lMashups*/, /*lImpCad*/, /*lPadrao*/, /*lHasOk*/, /*lWalkThru*/, /*cProfileID*/ )

If nOpcao == 1	//---Se confirmado o processamento
	If MsgYesNo("Confirma Dados para Ordem de Embarque ?", "AVISO")
		Processa({|| fGravaZZD( ) }, "Aguarde, Gerando dados .....")
	Endif
Endif

dbSelectArea("TORDEM")
dbCloseArea()

RestArea( aArea )

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fVldPlaca ³ Autor ³ Felipe Geraldo       ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se placa da carreta é igual a placa do cavalo       	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fVldPlaca( PAR01 )

Local aArea		:= GetArea()
Local lRet		:= .T.
Local lTemMark	:= .F.
Local lVldCav	:= GetNewPar("CE_SLCVLD1", .T.)
Local cPlacaCav := PAR01

If lRet
	dbSelectArea("TORDEM")
	dbGoTop()
	While !EOF()
		If !Empty( TORDEM->F2_OK )
			lTemMark := .T.
			If lVldCav
				If Alltrim( cPlacaCav ) == Alltrim( TORDEM->F2_A_PLACA )
					MsgStop("Placa do Cavalo não pode ser a mesma da carreta de uma das notas!!", "ATENÇÃO")
					lRet := .F.
					Exit
				EndIf
			EndIf
		EndIf
		dbSkip()
	EndDo
EndIf

If lRet
	If !lTemMark
		MsgStop("Não há itens marcados!!", "ATENÇÃO")
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fValidDTHR ³ Autor ³ Felipe Geraldo      ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida data/hora digitada                              		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fValidDTHR()

@ 150, 010 to 250,335 DIALOG WndDT TITLE "Data/Hora"
@ 005, 010 SAY "Data:"
@ 020, 010 SAY "Hora:"
@ 005, 075 GET dDataOE Valid !Empty( dDataOE ) SIZE 40,15
@ 020, 075 GET cHoraOE Picture "99:99:99" Valid !Empty( cHoraOE ) .AND. cHoraOE <= "23:59:59"
@ 032, 130 BMPBUTTON TYPE 1 ACTION Close(WndDT)
ACTIVATE DIALOG WndDT CENTERED

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fValidDTHR ³ Autor ³ Felipe Geraldo      ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para marcar/desmarcar nota fiscal                  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function RDMarkAll( cAlias, oMark, cMarca, cCp_oMark )

Local nRecno := TORDEM->( Recno( ) )

TORDEM->( dbGoTop( ) )
While !TORDEM->( EOF( ) )
	TORDEM->(RecLock("TORDEM", .F.) )
	If Empty(TORDEM->F2_OK)
		TORDEM->F2_OK := cMarca
	Else
		TORDEM->F2_OK := " "
	EndIf
	TORDEM->(MsUnlock())
	TORDEM->(DbSkip())
EndDo
TORDEM->(DbGoTo(nRecno))

oMark:oBrowse:Refresh()

Return( .T. )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fValidDTHR ³ Autor ³ Felipe Geraldo      ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para marcar/desmarcar nota fiscal                  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function FECHMark(cMarca, lInverte)

If !Empty(TORDEM->F2_OK)
	If nItens = 0
		nItens++
		IsMark("F2_OK", cMarca, lInverte)
	Endif
Else
   nItens--
Endif

Return( .F. )




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMontaDetail ³ Autor ³ Felipe Geraldo    ³ Data ³ 19/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra nota fiscal relacionada a ordem de embarque     		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fMontaDetail( pOrdEmbarque )

Local cArq		:= CriaTrab( NIL, .F.)
Private aCampos := {}

aCampos := { {"MARCA",		"C", 02, 0}, ;
			 {"ZZD_FILIAL",	"C", 02, 0}, ;
			 {"ZZD_A_ITEM",	"C", 04, 0}, ;
			 {"ZZD_A_OE",	"N", 10, 0}, ;
			 {"ZZD_A_DOC",	"C", 09, 0}, ;
			 {"ZZD_A_SER",	"C", 03, 0}, ;
			 {"ZZD_A_PLCR",	"C", 08, 0} }

If (Select("TMPZZD" ) !=  0 )
	dbSelectArea("TMPZZD")
	dbCloseArea()
Endif

dbCreate( cArq, aCampos )
dbUseArea( .T., , cArq, "TMPZZD", .F., .F.)

dbSelectArea("ZZD")
dbSetOrder( 1 )
If dbSeek( xFilial("ZZD") + Alltrim( Str( pOrdEmbarque ) ) )
	While !EOF() .AND. xFilial("ZZD") == ZZD->ZZD_FILIAL .AND. ZZD->ZZD_A_OE == pOrdEmbarque
		dbSelectArea("TMPZZD")
		RecLock("TMPZZD", .T.)
		TMPZZD->MARCA		:= ""
		TMPZZD->ZZD_FILIAL	:= ZZD->ZZD_FILIAL
		TMPZZD->ZZD_A_ITEM	:= ZZD->ZZD_A_ITEM
		TMPZZD->ZZD_A_OE	:= ZZD->ZZD_A_OE
		TMPZZD->ZZD_A_DOC	:= ZZD->ZZD_A_DOC
		TMPZZD->ZZD_A_SER	:= ZZD->ZZD_A_SER
		TMPZZD->ZZD_A_PLCR	:= ZZD->ZZD_A_PLCR
		MSUnLock()
		dbSelectArea("ZZD")
		dbSkip()
	Enddo
Endif
dbSelectArea("TMPZZD")

Return
