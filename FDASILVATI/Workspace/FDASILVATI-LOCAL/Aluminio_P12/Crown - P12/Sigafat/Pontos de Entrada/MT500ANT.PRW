#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT500ANT    ³ Autor ³ Andre (MRC)        ³ Data ³ 31/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada para excluir Ordem de Embarque            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT - R4                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre  MRC³16/12/16³354665 ³ Utilizado para cancelar ordem de embarque ³±±
±±³          ³        ³       ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Andre (MRC)   ³ 17/01/17 ³ CH: 359552 Ajustado condigção Where        ³±±
±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
USER Function MT500ANT()

LOCAL aArea			:= GetArea()

PRIVATE lRet		:= .F.
PRIVATE cPedido		:= SC6->C6_NUM
PRIVATE cItem		:= SC6->C6_ITEM
PRIVATE cProduto	:= SC6->C6_PRODUTO
PRIVATE cMOTIVO		:= SPACE(06)

SetPrvt("oWindow", "oSAY", "oGET", "oBTNConfirma", "oBTNCancela")

//Andre (MRC) 16/12/16
//	Chamado..: 354665
//	Projeto..: A003/15 Carteira de Pedido
//	Descric..: Processa somente se tiver quantidade de palete informado no pedido
//             Dessa forma não interfere em outros pedidos de venda
If SC6->C6_A_QTDPA > 0 .AND. GetAdvFVal("SB1", "B1_TIPO", xFilial("SB1") + SC6->C6_PRODUTO, 1, "" ) == "PA"

	oWindow			:= MSDialog():New( 091, 232, 273, 569, "Eliminar Residuo", , , .F., , , , , , .T., , , .T. )

	oSAY			:= TSay():New( 024, 024, { || "Motivo :"}, oWindow, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 012 )

	oGET			:= TGet():New( 024, 060, { |u| If( PCount()>0, cMOTIVO := u, cMOTIVO ) }, oWindow, 080, 012, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , ,.F., .F., , .F., .F., "ZZK", "cMOTIVO", , )

	oBTNConfirma	:= TButton():New( 056, 036, "Confirma", oWindow, {|| fConfirma( cMOTIVO ), oWindow:End() }, 037, 012, , , , .T., , "", , , , .F. )
	oBTNCancela		:= TButton():New( 056, 088, "Cancela", oWindow, {|| lRet, oWindow:End() }, 037, 012, , , , .T., , "", , , , .F. )

	oWindow:Activate(,,,.T.)
Else
	lRet := .T.
Endif

Return( lRet )



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fConfirma   ³ Autor ³ Andre (MRC)        ³ Data ³ 16/1216 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para confirmar eliminação de residuo                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFAT - R4                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function fConfirma( pMotivo )

dbSelectArea("ZZJ")
dbSetOrder( 3 )
If dbSeek( xFilial("ZZJ") + cPedido + cItem + cProduto )
	While !EOF() .AND. ZZJ->ZZJ_A_PED == cPedido .AND. ZZJ->ZZJ_A_ITPE == cItem .AND. ZZJ->ZZJ_A_PRPE == cProduto

		//Andre (MRC) 16/12/16
		//	Chamado..: 354665
		//	Projeto..: A003/15 Carteira de Pedido
		//	Descric..: Processa somente se Não EXISTE NOTA FISCAL RELACIONADA
		If Empty( ZZJ->ZZJ_A_NF )
			dbSelectArea("ZZC")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZZC") + AllTrim( STR( ZZJ->ZZJ_A_OE ) ) )

				//Andre (MRC) 16/12/16
				//	Chamado..: 354665
				//	Projeto..: A003/15 Carteira de Pedido
				//	Descric..: Processa somente se Ordem de Embarque esta como "Planejada"
				If ZZC->ZZC_A_STCA == "0"
					If RecLock("ZZC", .F.)
						ZZC->ZZC_A_DTEX := dDatabase
						ZZC->ZZC_A_HREX := Time()
						MsUnLock()
						lRet := .T.

						//ATUALIZANDO TABELA DE SINCRONISMO COM SLIIC
						U_fGravaZZE( ZZC->ZZC_A_OE, "E" )

						//Andre (MRC) 18/01/17
						//	Chamado..: 359552
						//	Projeto..: A003/15 Carteira de Pedido
						//	Descric..: Ajustado condição RecLock
						dbSelectArea("ZZJ")
						If RecLock("ZZJ", .F.)
							dbDelete()
							MsUnLock()
						Endif

						dbSelectArea("SC6")
						RecLock("SC6", .F.)
						SC6->C6_A_JUST := pMOTIVO
						SC6->C6_A_DTJU := dDatabase
						MsUnLock()

					Endif
				Else
					lRet := .F.
				Endif

			Endif
		Else
			Alert("Ordem de Embarque " + AllTrim( STR( ZZJ->ZZJ_A_OE ) ) + " já faturada" + CRLF+CRLF + " Providenciar a exclusão da Ordem de Embarque " + CRLF+CRLF + " antes de iniciar o processo ")
		Endif

		dbSelectArea("ZZJ")
		dbSkip()
	Enddo
Else
	lRet := .T.
Endif

Return( lRet )