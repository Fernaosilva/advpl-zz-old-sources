#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFATB5 ³ Autor ³ Andre (MRC)           ³ Data ³ 20/09/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina Manutenção Justificativa                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A003/16 - Carteira de Pedidos Firme - Chamado 354665 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

USER Function ALUFATB5()

PUBLIC cItPedido			:= CriaVar("C6_ITEM")
PUBLIC cProduto				:= CriaVar("C6_PRODUTO")

PRIVATE cGETPedido			:= SPACE(06)
PRIVATE cGETData			:= SPACE(08)
PRIVATE cGETClient			:= SPACE(06)
PRIVATE cGETNome			:= SPACE(50)
PRIVATE cGETJustificativa	:= SPACE(06)

SetPrvt("oWindow", "oSayPEDIDO", "oSayDATA", "oSayCLIENTE", "oSayNOME", "oSayJUSTIFICATIVA", "oSayDESCJUST")
SetPrvt("oGETPedido", "oGETData", "oGETCliente", "oGETNome", "oGETJustificativa")
SetPrvt("oBtnOK", "oBtnCANCELA")

oWindow				:= MSDialog():New( 091, 232, 280, 748, "Manutenção de Justificativa (Pedido de Venda)", , , .F., , , , , , .T., , , .T. )

oSayPEDIDO			:= TSay():New( 012, 020, { || "It. Pedido :" },		oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
oSayDATA			:= TSay():New( 012, 096, { || "Data :" },			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
oSayCLIENTE			:= TSay():New( 032, 020, { || "Cliente :" },		oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
oSayNOME			:= TSay():New( 032, 096, { || "Nome :" },			oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 020, 008 )
oSayJUSTIFICATIVA	:= TSay():New( 052, 012, { || "Justificativa" },	oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 028, 008 )
oSayDESCJUST		:= TSay():New( 052, 096, { || "" },					oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 120, 008 )

oGETPedido			:= TGet():New( 012, 044,{ |u| If( PCount()>0, cGETPedido	:= u, cGETPedido ) },	oWindow, 032, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "SC6", "cGETPedido", , )
oGETPedido:bValid	:= {|| fVldPedido( cGETPedido ) }

oGETData			:= TGet():New( 012, 121,{ |u| If( PCount()>0, cGETData			:= u, cGETData ) },				oWindow, 039, 008, "99/99/9999", , CLR_BLACK, CLR_GRAY, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETData", , )
oGETCliente			:= TGet():New( 032, 044,{ |u| If( PCount()>0, cGETCliente		:= u, cGETCliente ) },			oWindow, 032, 008, "999999", , CLR_BLACK, CLR_GRAY, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETCliente", , )
oGETNome			:= TGet():New( 032, 121,{ |u| If( PCount()>0, cGETNome			:= u, cGETNome ) },				oWindow, 123, 008, "@!", , CLR_BLACK, CLR_GRAY, , , , .T., "", , , .F., .F., , .T., .F., "", "cGETNome", , )
oGETJustificativa	:= TGet():New( 052, 044,{ |u| If( PCount()>0, cGETJustificativa	:= u, cGETJustificativa ) },	oWindow, 039, 008, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "ZZK", "cGETJustificativa", , )
oGETJustificativa:bValid := {|| fVldJustificativa( cGETJustificativa ) }

oBtnOK				:= TButton():New( 072, 168, "Confirma",	oWindow, {|| fConfirma( cGETPedido, cItPedido, cProduto, cGETJustificativa ), oWindow:End() }, 037, 012, , , , .T., , "", , , , .F. )
oBtnCANCELA			:= TButton():New( 072, 208, "Cancela",	oWindow, {|| .F., oWindow:End() }, 037, 012, , , , .T., , "", , , , .F. )

oGETPedido:Setfocus()

oWindow:Activate(, , , .T.)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fConfirma ³ Autor ³ Andre (MRC)          ³ Data ³ 20/09/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para ajustar Justificativa no Pedido de Venda         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A003/16 - Carteira de Pedidos Firme - Chamado 354665 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fConfirma( cPar01, cPar02, cPar03, cPar04 )

dbSelectArea("SC6")
dbSetOrder( 1 )
If dbSeek( xFilial("SC6") + cPar01 + cPar02 + cPar03 )
	If RecLock("SC6", .F. )
		SC6->C6_A_JUST := cPar04
		SC6->C6_A_DTJU := dDatabase
		MsUnLock()
		MsgInfo("Justificativa cadastrada !!!!", "ATENÇÃO - ALUFATB5")
	Endif
Endif

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fVldPedido ³ Autor ³ André MRC              ³ Data ³ 20/0916 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para verificar se pedido de venda existe              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A003/16 - Carteira de Pedidos Firme - Chamado 354665 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fVldPedido( cPar01 )

cItPedido	:= SC6->C6_ITEM
cProduto	:= SC6->C6_PRODUTO

dbSelectArea("SC5")
dbSetOrder( 1 )
If !dbSeek( xFilial("SC5") + AllTrim( cPar01 ) )
	MsgInfo("Pedido de Venda não encontrado", "ATENÇÃO - ALUFATB5")
	cGETPedido := SPACE(06)
	oGETPedido:Setfocus()
Else
	If !Empty( cPar01 )
		cGETData	:= SC5->C5_EMISSAO
		cGETCliente	:= SC5->C5_CLIENTE
		cGETNome	:= SC5->C5_CRNOME
		oGETJustificativa:SetFocus()
	Endif
Endif



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fVldJustificativa ³ Autor ³ André MRC       ³ Data ³ 20/0916 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para verificar se justificativa existe                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A003/16 - Carteira de Pedidos Firme - Chamado 354665 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function fVldJustificativa( cPar01 )

dbSelectArea("ZZK")
dbSetOrder( 1 )
If !dbSeek( xFilial("ZZK") + AllTrim( cPar01 ) )
	MsgInfo("Justificativa não encontrado", "ATENÇÃO - ALUFATB5")
	cGETJustificativa := SPACE(06)
	oGETJustificativa:Setfocus()
Else
	If !Empty( cPar01 )
		cGETJustificativa	:= ZZK->ZZK_A_COD
		oSayDESCJUST:SetText( ZZK->ZZK_A_DESC )
		oBTNOk:SetFocus()
	Endif
Endif

Return