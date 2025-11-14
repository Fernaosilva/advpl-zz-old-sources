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
±±³Fun‡…o    ³ ALUFATB4 ³ Autor ³ Andre (MRC)           ³ Data ³ 19/09/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para apresentar as Ordens de Embarque do Dia          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A003/16 - Carteira de Pedidos Firme - Chamado 354665 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre     ³18/01/17³359552 ³Ajuste de Filtro                             ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±³Andre     ³15/02/17³360563 ³Trocado order inicial da tabela              ³±±
±±³          ³        ³       ³                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Edson 	 |13/04/18|377878|A025/17 Implementação PIA Carteira de         ³±±
±±³Novae	 |		  |		 |Pedidos								        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
USER Function ALUFATB4()

//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão de legenda para identificação do armazem de embarque
//             e variável para controle de timer de atualização do Browse
LOCAL aColors		:=	{;
	{'ZZC_TPOE=="I"'	,'BR_VERDE'		},;	// interno
	{'ZZC_TPOE=="E"'	,'BR_VERMELHO'	},;	// externo
	{'ZZC_TPOE=="M"'	,'BR_AZUL'		}}	// misto
LOCAL nInterval		:= 60000
PRIVATE cFiltro		:= ""

PRIVATE aRotina		:= { { OemToAnsi("Pesquisar")	, "AxPesqui"						, 0, 1 }, ;
					 	 { OemToAnsi("Visualizar")	, "AxVisual"						, 0, 2 }, ;
					 	 { OemToAnsi("Legenda")		, "StaticCall(ALUFATB4,fShowLeg,'CAB')"	, 0, 2 }, ;
					 	 { OemToAnsi("Ver Detalhe")	, "U_fVerDetalhe( ZZC->ZZC_A_OE )"	, 0, 2 } }

//Andre (MRC) 18/01/17
//	Chamado..: 359552
//	Descric..: Filtro de data por periodo
U_fParData()

cCadastro			:= OemToAnsi("Monitor - Ordem de Embarque apto a carregar")

dbSelectArea("ZZC")

//Andre (MRC) 15/02/17
//	Chamado..: 360563
//	Descric..: Filtro de data por periodo. Trocado DE: dbSetOrder( 1 ) PARA: dbSetOrder( 3 )
//Edson Novaes (MRC) 02/03/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão de legenda para identificação do armazem de embarque
//             e funções para controle de timer de atualização do Browse
dbSetOrder( 3 )


//mBrowse( 06, 01, 22, 75, "ZZC", /*aFixe*/, /*cCpo*/, /*nPar*/, /*cCorFun*/, /*nClickDef*/, /*aColors*/, /*cTopFun*/, /*cBotFun*/, /*nPar14*/, /*bInitBloc*/, /*lNoMnuFilter*/, /*lSeeAll*/, /*lChgAll*/, cFiltro, /*nInterval*/, /*uPar22*/, /*uPar23*/ )
mBrowse( 06, 01, 22, 75, "ZZC", /*aFixe*/, /*cCpo*/, /*nPar*/, /*cCorFun*/, /*nClickDef*/, aColors, /*cTopFun*/, /*cBotFun*/, /*nPar14*/, /*bInitBloc*/, /*lNoMnuFilter*/, /*lSeeAll*/, /*lChgAll*/, cFiltro, nInterval, {|| oBrw:=GetMBrowse(),oBrw:GoTop(),oBrw:Refresh() }) 

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fVerDetalhe ³ Autor ³ Andre (MRC)        ³ Data ³ 19/09/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para visualizar detalhes do carregamento. Ira         ³±±
±±³          ³ apresentar os produtos relacionados a ordem de embarque      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A003/16 - Carteira de Pedidos Firme - Chamado 354665 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre     ³17/01/17³359506 ³ Adicação da chamada de funcao para parametro³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±³          ³        ³       ³                                             ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fVerDetalhes( pOrdEmb )

LOCAL aArea		:= GetArea()
LOCAL cFiltro	:= "ZZJ_A_OE = '" + AllTrim( STR( pOrdEmb ) ) + "'"
//Edson Novaes (MRC) 02/03/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão de legenda para identificar armazéns de embarque
LOCAL aColors	:=	{;
	{'ZZJ_TPOE=="I"'	,'BR_VERDE'		},;	// interno
	{'ZZJ_TPOE=="E"'	,'BR_VERMELHO'	}}	// externo

PRIVATE aRotina	:= {;
	{ OemToAnsi("Visualizar")	, "AxVisual", 0, 2 },;
	{ OemToAnsi("Legenda")		, "StaticCall(ALUFATB4,fShowLeg,'DET')"	, 0, 2 }}

cCadastro		:= OemToAnsi("Detalhes do Carregamento")

dbSelectArea("ZZJ")
dbSetOrder( 3 )
mBrowse( 056, 012, 208, 280, "ZZJ", /*aFixe*/, /*cCpo*/, /*nPar*/, /*cCorFun*/, /*nClickDef*/, aColors, /*cTopFun*/, /*cBotFun*/, /*nPar14*/, /*bInitBloc*/, /*lNoMnuFilter*/, /*lSeeAll*/, /*lChgAll*/, cFiltro, /*nInterval*/, /*uPar22*/, /*uPar23*/ )

RestArea( aArea )

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fParData ³ Autor ³ Andre (MRC)           ³ Data ³ 17/01/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Janela para digitação de parametro de pesquisa de OE         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre     ³17/01/17³359506 ³ Criação da tela de parametro de filtro      ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fParData()

PRIVATE dGETDTI  := dDatabase
PRIVATE dGETDTF  := dDatabase

SetPrvt("oDlg", "oSAYDTI", "oSAYDTF", "oGETDTI", "oGETDTF", "oBTNOK")

oDlg     := MSDialog():New( 091, 232, 273, 567, "Parâmetro", , , .F., , , , , , .T., , , .T. )

oSAYDTI  := TSay():New( 016, 028, { || "DATA DE ?"}, oDlg, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
oSAYDTF  := TSay():New( 037, 028, { || "DATA ATE ?"}, oDlg, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

oGETDTI  := TGet():New( 016, 068, { |u| If( PCount() >0, dGETDTI := u, dGETDTI ) }, oDlg, 060, 012, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "dGETDTINI", , )
oGETDTF  := TGet():New( 037, 068, { |u| If( PCount() >0, dGETDTF := u, dGETDTF ) }, oDlg, 060, 013, "99/99/99", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "", "dGETDTFIM", , )

oBTNOK   := TButton():New( 060, 068, "Confirma", oDlg, {|| U_OKFiltro( dGETDTI, dGETDTF ), oDlg:End() }, 061, 012, , , , .T., , "", , , , .F. )

oDlg:Activate( , , , .T.)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ U_OKFiltroS ³ Autor ³ Andre (MRC)        ³ Data ³ 17/01/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta janela para filtro de ordem de embarque                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre     ³17/01/17³359506 ³ Retorno do filtro                           ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function OKFiltro( PAR01, PAR02 )

	LOCAL PAR03 := CTOD('  /  /  ')

	//Andre (MRC) 18/01/17
	//	Chamado..: 359552
	//	Projeto..: A003/15 Carteira de Pedido
	//	Descric..: Filtro de data por periodo
	cFiltro := "ZZC_A_DTCA >= '" + DTOS( PAR01 ) +"' AND ZZC_A_DTCA <= '" + DTOS( PAR02 ) + "' AND ZZC_EMPORI = '" + AllTrim( SM0->M0_CODIGO ) + "' AND ZZC_FILORI = '" + AllTrim( SM0->M0_CODFIL ) + "' AND ZZC_A_STCA = '0' AND ZZC_A_DTEX = '" + DTOS( PAR03 ) +"'"

Return


/*/{Protheus.doc} fShowLeg
apresenta legende Armazéns internos e/ou externos na tela de planejamento/unitizar
@author Edson Novaes
@since 02/03/2018
@version P12.1.017
/*/
Static Function fShowLeg(cOrigem)

	Local aLegenda	:= {}
	Local cLegenda	:= "Local de Armazenagem"

	DEFAULT cOrigem := "CAB"
	
	If cOrigem == "CAB"
		AADD(aLegenda,{"BR_VERDE" 	,"Armazém Interno" 	})
		AADD(aLegenda,{"BR_VERMELHO","Armazém Externo" 	})
		AADD(aLegenda,{"BR_AZUL"	,"Armazém Misto" 	})
	Else
		AADD(aLegenda,{"BR_VERDE" 	,"Armazém Interno" 	})
		AADD(aLegenda,{"BR_VERMELHO","Armazém Externo" 	})
	EndIf

	BrwLegenda(cLegenda, "Legenda", aLegenda)
Return
