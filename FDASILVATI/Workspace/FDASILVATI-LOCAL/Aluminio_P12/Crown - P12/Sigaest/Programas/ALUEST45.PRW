#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOTVS.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUEST45 ³ Autor ³ André MRC             ³ Data ³ 08/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Utilizado para liberar ordem de produção. Chamado:353522   ³±±
±±³          ³ Projeto A020/15 - Otimizacao e Melhoria Cad. de Produto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ /SigaEST/SigaPCP                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³           ³        ³                                       ³±±
±±³          ³           ³        ³                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


USER Function ALUEST45()

PUBLIC cPerfil	:= LEFT( FunDesc(), 01 )		//S - Supervisor ; P - Fabrica
PRIVATE cGETOP	:= Space(15)

SetPrvt("oFont",	"oFontRED",	"oWindow",	"oGETOP",	"oBTNConfirma",	"oBTNCancela",	"oGrp1", "oGrp2")

SetPrvt("oSay1",	"oSay2",	"oSay3",	"oSay4",	"oSay5",	"oSay6",	"oSay7",	"oSay8",	"oSay9",	"oSay10")
SetPrvt("oSay11",	"oSay12",	"oSay13",	"oSay14",	"oSay15",	"oSay16",	"oSay17")

SetPrvt("oSay1R",	"oSay2R",	"oSay3R",	"oSay4R",	"oSay5R",	"oSay6R",	"oSay7R",	"oSay8R",	"oSay9R",	"oSay10R")
SetPrvt("oSay11R",	"oSay12R",	"oSay13R",	"oSay14R",	"oSay15R",	"oSay16R",	"oSay17R")


oFont      := TFont():New( "MS Sans Serif", 0, -13, , .T., 0, , 700, .F., .F., , , , , )
oFontRED   := TFont():New( "MS Sans Serif", 0, -19, , .T., 0, , 700, .F., .F., , , , , )

oWindow    := MSDialog():New( 025, 266, 558, 1343, "Desbloqueio - Ordem de Produção", , , .F., , , , , , .T., , oFont, .T. )

oSay1      := TSay():New( 016, 024, { | | IIF( cPerfil = "S", "Ordem de Produção", "Produto" ) }, oWindow, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 072, 008 )

oGETOP     := TGet():New( 016, 100, { |u| If( PCount() > 0, cGETOP := u, cGETOP ) }, oWindow, 060, 010, "@!", , CLR_BLACK, CLR_WHITE, oFont, , , .T., "", , , .F., .F., , .F., .F., IIF( cPerfil = "S", "SC2", "SB1" ), "cGETOP", , )
oGETOP:bValid := {|| fCarregaDados( cGETOP ) }

//---Libera botão de Confirmação somente nos menus do Supervisor. Essa mesma janela sera utilizada pela Fabrica para consultas
IIf( cPerfil = "S", oBTNConfirma := TButton():New( 016, 360, "Confirma", oWindow, { | | fConfirma( cGETOP ), oWindow:End() }, 076, 016, , , , .T., , "", , , , .F. ), )
oBTNCancela  := TButton():New( 016, 440, "Cancela", oWindow, { | | .F., oWindow:End() }, 076, 016, , , , .T., , "", , , , .F. )

oGrp1      := TGroup():New( 040, 016, 140, 520, " Q U A L I D A D E ", oWindow, CLR_BLACK, CLR_WHITE, .T., .F., oFont )
oSay2      := TSay():New( 060,029,{ | | "Metal Exposto Máx. (mA)"},			oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 088, 016 )
oSay2R     := TSay():New( 059,122,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay3      := TSay():New( 081,061,{ | | "Verniz Externo"},					oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 055, 016 )
oSay3R     := TSay():New( 080,122,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay4      := TSay():New( 102,050,{ | | "Tintas Especiais ? "},				oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 066, 016 )
oSay4R     := TSay():New( 101,122,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay5      := TSay():New( 060,251,{ | | "Lavador 4 - Estágio Ligado ?"},	oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 101, 016 )
oSay5R     := TSay():New( 059,359,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay6      := TSay():New( 081,280,{ | | "Placa de Impressão"},				oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 072, 016 )
oSay6R     := TSay():New( 080,359,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay7      := TSay():New( 102,313,{ | | "Blanqueta"},						oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 039, 016 )
oSay7R     := TSay():New( 101,359,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay8      := TSay():New( 121,069,{ | | "Tipo de Arte"},					oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 043, 016 )
oSay8R     := TSay():New( 120,122,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay9      := TSay():New( 121,300,{ | | "Verniz Interno"},					oGrp1, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 068, 016 )
oSay9R     := TSay():New( 120,359,{ | | ""},								oGrp1, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )

oGrp2      := TGroup():New( 143, 016, 228, 520, " M A T E R I A L   D E   E M B A L A G E M ", oWindow, CLR_BLACK, CLR_WHITE, .T., .F., oFont )
oSay10     := TSay():New( 155,054,{ | | "Quadro de Topo"},					oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 016 )
oSay10R    := TSay():New( 154,122,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay11     := TSay():New( 155,321,{ | | "Palete"},							oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 027, 016 )
oSay11R    := TSay():New( 154,354,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay12     := TSay():New( 173,048,{ | | "Folha Separadora"},				oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 066, 016 )
oSay12R    := TSay():New( 172,122,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 150, 016 )
oSay13     := TSay():New( 173,247,{ | | "Ângulo da Folha Separadora"},		oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 101, 016 )
oSay13R    := TSay():New( 172,354,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay14     := TSay():New( 194,055,{ | | "Pallets Filmados"},				oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 059, 016 )
oSay14R    := TSay():New( 193,122,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay15     := TSay():New( 194,272,{ | | "Qtd. Latas por Palete"},			oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 076, 016 )
oSay15R    := TSay():New( 193,354,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay16     := TSay():New( 215,080,{ | | "Qtd. Fitas"},						oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 034, 016 )
oSay16R    := TSay():New( 214,122,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )
oSay17     := TSay():New( 215,260,{ | | "Qtd. Camada por Palete"},			oGrp2, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 090, 016 )
oSay17R    := TSay():New( 214,354,{ | | ""},								oGrp2, , oFontRED, .F., .F., .F., .T., CLR_RED, CLR_WHITE, 088, 016 )

oWindow:Activate(, , , .T.)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUEST45 ³ Autor ³ André MRC             ³ Data ³ 08/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função p/ retornar dados tecnicos produto. Chamado:353522  ³±±
±±³          ³ Projeto A020/15 - Otimizacao e Melhoria Cad. de Produto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ /SigaEST/SigaPCP                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³           ³        ³                                       ³±±
±±³          ³           ³        ³                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fCarregaDados( cPar01 )

dbSelectArea("SB1")
dbSetOrder( 1 )
If dbSeek( xFilial("SB1") + IIF( cPerfil = "S", GetAdvFVal("SC2", "C2_PRODUTO", xFilial("SC2") + AllTrim( cPar01 ), 1, "Erro" ), Alltrim( cPar01 ) ) )
	//---dados Qualidade
	oSAY2R:SetText( SB1->B1_A_MEMAX )												//--Metal Exposto Máx. (mA)
	oSAY3R:SetText( NGRetSX3Box("B1_A_VEXTE"	, SB1->B1_A_VEXTE ) )				//--Verniz Externo
	oSAY4R:SetText( NGRetSX3Box("B1_A_LTSP"		, SB1->B1_A_LTSP ) )				//--Tintas Especiais ?
	oSAY5R:SetText( NGRetSX3Box("B1_A_L4EST"	, SB1->B1_A_L4EST ) )				//--Lavador 4 - Estágio Ligado ?
	oSAY6R:SetText( NGRetSX3Box("B1_A_PLIMP"	, SB1->B1_A_PLIMP ) )				//--Placa de Impressão
	oSAY7R:SetText( NGRetSX3Box("B1_A_BLANQ"	, SB1->B1_A_BLANQ ) )				//--Blanqueta
	oSAY8R:SetText( NGRetSX3Box("B1_A_TPART"	, SB1->B1_A_TPART ) )				//--Tipo de Arte
	oSAY9R:SetText( NGRetSX3Box("B1_A_PVINT"	, Alltrim(SB1->B1_A_PVINT) ) )		//--Verniz Interno
	//--dados Material Embalagem
	oSAY10R:SetText( NGRetSX3Box("B1_A_QTOPO"	, SB1->B1_A_QTOPO ) )				//--Quadro de Topo
	oSAY11R:SetText( NGRetSX3Box("B1_A_PALET"	, SB1->B1_A_PALET ) )				//--Pallete
	oSAY12R:SetText( NGRetSX3Box("B1_A_FSEPA"	, Alltrim(SB1->B1_A_FSEPA) ) )		//--Folha Separadora
	oSAY13R:SetText( SB1->B1_A_AFSEP )												//--Ângulo da Folha Separadora

	oSAY14R:SetText( NGRetSX3Box("B1_A_PAFIL"	, SB1->B1_A_PAFIL ) )				//--Pallets Filmados
	oSAY15R:SetText( NGRetSX3Box("B1_A_QLPAL", SB1->B1_A_QLPAL ) )					//--Qtd. Latas por Pallete
	oSAY16R:SetText( SB1->B1_A_QTFIT )												//--Qtd. Fitas
	oSAY17R:SetText( SB1->B1_A_QCPAL )												//--Qtd. Camada por Palete
Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUEST45 ³ Autor ³ André MRC             ³ Data ³ 08/08/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função para atualizar campo C2_A_MSBLQ. Chamado:353522     ³±±
±±³          ³ Projeto A020/15 - Otimizacao e Melhoria Cad. de Produto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ /SigaEST/SigaPCP                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC) ³21/03/17   ³ Chamado 361896 - Retirado atualização do     ³±±
±±³            ³           ³ campo C2_A_MSBLQ por não existir mais        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fConfirma( cPar01 )

//---André (MRC) - 21/03/2016
//Chamado: 361896 - Retirado atualização do campo C2_A_MSBLQ por não existir mais
/*
dbSelectArea("SC2")
dbSetOrder( 1 )
If dbSeek( xFilial("SC2") + AllTrim( cPar01 ) )
	If Reclock("SC2", .F. )
		SC2->C2_A_MSBLQ := "2"
		MSUnLock()
	Endif

	MsgInfo("Ordem de Produção liberada !!!!", "ATENÇÃO - ALUEST45")

Endif
*/

Return
