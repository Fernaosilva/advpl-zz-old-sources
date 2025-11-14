#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDSGACH.CH"

#DEFINE _Versao 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA10
Update para criacao do campo TAF_SITNIV, definindo uma situacao para o nivel da estrutura.
Situacoes: Ativo, Inativo.

@author Hugo R. Pereira
@since 09/10/2012
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA10()

	Local cModulo := "SGA"
	Local nVersao := _Versao
	Local bPrepar := {|| UPD10INI() }
	Local bFinish := {|| UPD10FIM() }

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPD10INI
Funcao que carrega variaveis para alteracao do dicionario.

@author Hugo R. Pereira
@since 09/10/2012
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPD10INI()

	aSX2 := {}
	aSx3 := {}

	// Preparando SX2

	aAdd( aSX2, { "TAF", Nil , Nil , Nil, Nil, Nil, Nil } ) // TAF - Nivel Organizacional

	// Preparando SX3

	// TAF - Nivel Organizacional

	aAdd( aSX3, {	"TAF", Nil, "TAF_SITNIV", "C", 1, 0, 			;	// Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0429, STR0429, STR0429, 						; 	// Tit. Port.,Tit.Esp.,Tit.Ing. | ## "Situação"
						STR0430, STR0430, STR0430,							;	// Desc. Port.,Desc.Esp.,Desc.Ing. | ## "Situação do Nível"
						"9", 														;	// Picture
						"Pertence('12')", 									;	// Valid
						X3_NAOUSADO_USADO, 									;	// Usado
						"'1'",	 												;	// Relacao
						"", 1, X3_NAOUSADO_RESERV, "", "", 				;	// F3,Nivel,Reserv,Check,Trigger
						"S", "N", "A", "R", "", 							;	// Propri,Browse,Visual,Context,Obrigat
						"", 														;	// VldUser
						STR0431, STR0431, STR0431,							;	// Box Port.,Box Esp.,Box Ing. ## "1=Ativo;2=Inativo"
						"", "", "", "", "", 									; 	// PictVar,When,Ini BRW,GRP SXG,Folder
						"N", "", "", "", "", "" 							;	// Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	} )

	aAdd(aHelp,{"TAF_SITNIV",STR0432,,," "}) // "Situação do nível."

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} UPD10FIM
Funcao para atualizacoes necessarias pos-update.
Atualizacao de base.

@author Hugo R. Pereira
@since 09/10/2012
@version MP10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function UPD10FIM()

	Local cQuery := ""

	// TAF - Nivel Organizacional
	dbSelectArea("TAF")

	#IFDEF TOP

		cQuery := " UPDATE " + RetSqlName("TAF")
		cQuery += " SET   TAF_SITNIV = '1' "
		cQuery += " WHERE TAF_SITNIV = ' ' AND D_E_L_E_T_ <> '*' "

		// Executa query de atualizacao
		If TcSqlExec(cQuery) <> 0
			NGUpdObserv(TCSQLError())
		EndIf

	#ELSE

		dbSelectArea("TAF")
		dbSetOrder(1)
		dbGoTop()
		While !Eof()

			If Empty(TAF->TAF_SITNIV)
				RecLock("TAF", .F.)
				TAF->TAF_SITNIV := "1"
				TAF->(MsUnLock())
			Endif

			dbSelectArea("TAF")
			TAF->(dbSkip())

		End

	#ENDIF

Return