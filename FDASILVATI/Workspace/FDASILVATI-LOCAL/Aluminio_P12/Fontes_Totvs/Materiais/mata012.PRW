#include "mata012.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATA012  ³ Autor ³Rodrigo de A Sartorio  ³ Data ³03/02/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de documentos                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void MATA012(void)                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA012()
Local cTipoNf  := SuperGetMV("MV_TPNRNFS")
Local lGrpCNPJ := If(FindFunction("MaIsNumCgc"),MaIsNumCgc(),.F.)
Local nFor     := 0
Local aPesqIdx := {}
Local aPesqOrd := {}
Local nI

If cTipoNf == "3"
	PRIVATE aRotina := MenuDef()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE cCadastro := STR0006	//"Controle de Geracao de Documentos"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o browse de manutencao                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGrpCNPJ //Se utiliza o agrupamento por CNPJ, utiliza o mBrowse padrao
		//Monta as opcoes de pesquisa
		Private aSeek := {}
		
		AxPesqOrd("SD9", @aPesqIdx, , .T., @aPesqOrd )
		For nI := 1 to Len(aPesqIdx)
			aAdd( aSeek, { aPesqOrd[nI], {},aPesqIdx[nI][1],.T.})
		Next
	
		//Monta a janela principal
		aCoors := FWGetDialogSize( oMainWnd )
		
		Define MsDialog oDlg Title STR0006 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel //"Controle de Geracao de Documentos"
		
		oFormBrowse := FWFormBrowse():New()
		
		oFormBrowse:SetDescription( STR0006 ) //"Controle de Geracao de Documentos"
		oFormBrowse:SetMenuDef("MATA012")
		oFormBrowse:SetDataTable()
		oFormBrowse:SetAlias("SD9")
		oFormBrowse:SetFilterDefault("D9_CNPJ == '" + SM0->M0_CGC + "'")
		oFormBrowse:SetSeek( Nil, aSeek )
		oFormBrowse:SetLocate()
		oFormBrowse:SetUseFilter(.T., {|| FiltCpoName(oFormBrowse) } )
		
		//Avalia as colunas a serem apresentadas no browse
		SX3->( DbSetOrder(1) )
		If SX3->( DbSeek("SD9") )
			
			//Adiciona a coluna de Filial
			ADD COLUMN oColumn DATA &( ' { || D9_FILIAL  } ' ) TITLE RetTitle("D9_FILIAL ") TYPE "C" SIZE TamSx3("D9_FILIAL ")[1] DECIMAL TamSx3("D9_FILIAL ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_FILIAL ') OF oFormBrowse

			While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == "SD9"
				If X3Usado(SX3->X3_CAMPO) .And. ( SX3->X3_BROWSE == "S" ) .And. SX3->X3_CAMPO <> "D9_FILIAL "
					ADD COLUMN oColumn DATA &( ' { || ' + SX3->X3_CAMPO + '  } ' ) TITLE RetTitle(SX3->X3_CAMPO) TYPE SX3->X3_TIPO SIZE SX3->X3_TAMANHO DECIMAL SX3->X3_DECIMAL ALIGN IIf( SX3->X3_TIPO == "N", 3, 1 ) PICTURE PesqPict('SD9',SX3->X3_CAMPO) OF oFormBrowse
				EndIf
				
				SX3->( DbSkip() )
			EndDo
		Else

			ADD COLUMN oColumn DATA &( ' { || D9_FILIAL  } ' ) TITLE RetTitle("D9_FILIAL ") TYPE "C" SIZE TamSx3("D9_FILIAL ")[1] DECIMAL TamSx3("D9_FILIAL ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_FILIAL ') OF oFormBrowse
			ADD COLUMN oColumn DATA &( ' { || D9_DOC     } ' ) TITLE RetTitle("D9_DOC    ") TYPE "C" SIZE TamSx3("D9_DOC    ")[1] DECIMAL TamSx3("D9_DOC    ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_DOC    ') OF oFormBrowse
			ADD COLUMN oColumn DATA &( ' { || D9_SERIE   } ' ) TITLE RetTitle("D9_SERIE  ") TYPE "C" SIZE TamSx3("D9_SERIE  ")[1] DECIMAL TamSx3("D9_SERIE  ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_SERIE  ') OF oFormBrowse
			ADD COLUMN oColumn DATA &( ' { || D9_DTUSO   } ' ) TITLE RetTitle("D9_DTUSO  ") TYPE "D" SIZE TamSx3("D9_DTUSO  ")[1] DECIMAL TamSx3("D9_DTUSO  ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_DTUSO  ') OF oFormBrowse
			ADD COLUMN oColumn DATA &( ' { || D9_HORA    } ' ) TITLE RetTitle("D9_HORA   ") TYPE "C" SIZE TamSx3("D9_HORA   ")[1] DECIMAL TamSx3("D9_HORA   ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_HORA   ') OF oFormBrowse
			ADD COLUMN oColumn DATA &( ' { || D9_USUARIO } ' ) TITLE RetTitle("D9_USUARIO") TYPE "C" SIZE TamSx3("D9_USUARIO")[1] DECIMAL TamSx3("D9_USUARIO")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_USUARIO') OF oFormBrowse
			ADD COLUMN oColumn DATA &( ' { || D9_CNPJ    } ' ) TITLE RetTitle("D9_CNPJ   ") TYPE "C" SIZE TamSx3("D9_CNPJ   ")[1] DECIMAL TamSx3("D9_CNPJ   ")[2] ALIGN 1 PICTURE PesqPict('SD9','D9_CNPJ   ') OF oFormBrowse
		
		EndIf
		
		//Gera as opcoes do menu funcional no browse
		aMenu := MenuDef()
		
		For nFor := 1 To Len( aMenu )
			oFormBrowse:AddButton( aMenu[nFor][1], aMenu[nFor][2], Nil, aMenu[nFor][4], aMenu[nFor][5], (aMenu[nFor][4] > 1) )
		Next nFor
		
		//Ativa o browse e o dialogo
		oFormBrowse:Activate( oDlg )
		
		Activate MsDialog oDlg Centered

	Else
	
		dbSelectArea("SD9")
		mBrowse( 6, 1,22,75,"SD9")
	
	EndIf	

Else
	MsgAlert(STR0007,STR0008) //"Parametro MV_TPNRNFS nao configurado para esta opcao !!"###"ATENCAO"			
EndIf	
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTA012Inc ³ Autor ³Rodrigo de A Sartorio  ³ Data ³ 03/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de documentos para uma serie determinada          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void MTA012Inc(ExpC1,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA012()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA012Inc(cAlias,nReg,nOpc)
Local nTentativas := 0
Local aCpos       := {"D9_DOC","D9_SERIE"}
Local lGrpCNPJ    := If(FindFunction("MaIsNumCgc"),MaIsNumCgc(),.F.)
Local nOpca       := 0

If SD9->(FieldPos("D9_NSU")) > 0
	AADD(aCpos,"D9_NSU")
	AADD(aCpos,"D9_MOTIVO")
EndIf

If lGrpCNPJ
	AADD(aCpos,"D9_CNPJ")
EndIf

// Trava arquivo para somente este usuario utilizar rotina
While !LockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.) .And. nTentativas <= 50
	nTentativas++
	Sleep(5000)
End
// Se apos 50 tentativas nao conseguir travar chave aborta sistema
If nTentativas >= 50
	MsgAlert(STR0009,STR0008) //"NAO CONSEGUI LOCKBYNAME A461NUMNF !!"###"ATENCAO"
Else
	Begin Transaction
	nOpca := AxInclui(cAlias,nReg,nOpc,aCpos,,,"A012TudoOk(nOpc)")	 		
	
	If lGrpCNPJ .And. nOpca == 1 //Confirmou a inclusao
		Reclock("SD9", .F.)
		SD9->D9_FILIAL := Space( FWSizeFilial() )
		SD9->( MsUnlock() )
	EndIf
	
	End Transaction
	
	UnLockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.)
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTA012Alt ³ Autor ³Rodrigo de A Sartorio  ³ Data ³ 03/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de documentos para uma serie determinada         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void MTA012Alt(ExpC1,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA012()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA012Alt(cAlias,nReg,nOpc)
Local nOpca       := 0
Local nTentativas := 0
Local aCpos       := {"D9_DOC","D9_DTUSO","D9_HORA"}
Local lNSU        := SD9->(FieldPos("D9_NSU")) > 0
Local lGrpCNPJ    := If(FindFunction("MaIsNumCgc"),MaIsNumCgc(),.F.)
Local cD9FilAnt   := ""
Local nD9Recno    := 0
Local lD9FilEmpty := .F.

If Empty(D9_DTUSO)
	If lNSU
		AADD(aCpos,"D9_NSU")
		AADD(aCpos,"D9_MOTIVO")
	EndIf	
Else
	If lNSU
		aCpos := {"D9_MOTIVO"}
	Else
		aCpos := {}
		MsgAlert(STR0010,STR0008) //"Somente documentos nao utilizados podem ser alterados !!"###"ATENCAO"
	EndIf	
EndIf

If Len(aCpos) > 0
	// Trava arquivo para somente este usuario utilizar rotina
	While !LockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.) .And. nTentativas <= 50
		nTentativas++
		Sleep(5000)
	End
	// Se apos 50 tentativas nao conseguir travar chave aborta sistema
	If nTentativas >= 50
		MsgAlert(STR0009,STR0008) //"NAO CONSEGUI LOCKBYNAME A461NUMNF !!"###"ATENCAO"
	Else
		Begin Transaction
		
		lD9FilEmpty := Empty(SD9->D9_FILIAL)
		
		If lGrpCNPJ .And. lD9FilEmpty
			cD9FilAnt := SD9->D9_FILIAL
			nD9Recno  := SD9->( Recno() )

			Reclock("SD9", .F.)
			SD9->D9_FILIAL := FWxFilial()
			SD9->( MsUnlock() )
		EndIf
		
		nOpcA := AxAltera(cAlias,nReg,nOpc,,aCpos,,,"A012TudoOk(nOpc)")

		If lGrpCNPJ .And. lD9FilEmpty
		
			// Caso a data de uso esteja em branco retornar a Filial anteior 
			If Empty(SD9->D9_DTUSO)  
		
	
				SD9->( DbGoTo( nD9Recno ) )
		
				Reclock("SD9", .F.)
				SD9->D9_FILIAL := cD9FilAnt
				SD9->( MsUnlock() )
			
			Endif
			 				
		EndIf
		
		 			
	
		End Transaction
		UnLockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.)
	EndIf
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTA012Exc ³ Autor ³Rodrigo de A Sartorio  ³ Data ³ 03/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao de documentos para uma serie determinada          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void MTA012Exc(ExpC1,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA012()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA012Exc(cAlias,nReg,nOpc)
Local nOpca       := 0
Local nTentativas := 0

If Empty(D9_DTUSO)
	// Trava arquivo para somente este usuario utilizar rotina
	While !LockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.) .And. nTentativas <= 50
		nTentativas++
		Sleep(5000)
	End
	// Se apos 50 tentativas nao conseguir travar chave aborta sistema
	If nTentativas >= 50
		MsgAlert(STR0009,STR0008) //"NAO CONSEGUI LOCKBYNAME A461NUMNF !!"###"ATENCAO"
	Else
		Begin Transaction
		
		nOpcA := AxDeleta(cAlias,nReg,nOpc)
		
		End Transaction
		
		UnLockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.)
	EndIf
Else
	MsgAlert(STR0011,STR0008) //"Somente documentos nao utilizados podem ser excluidos !!"###"ATENCAO"
EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MTA012Viz ³ Autor ³By Wise Consulting     ³ Data ³13/09/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizacao de documentos para uma serie determinada      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void MTA012Viz(ExpC1,ExpN1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA012()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MTA012Viz(cAlias,nReg,nOpc)
Local nOpca       := 0
Local nTentativas := 0
Local lGrpCNPJ    := If(FindFunction("MaIsNumCgc"),MaIsNumCgc(),.F.)
Local cD9FilAnt   := ""
Local nD9Recno    := 0
Local lD9FilEmpty := .F.

// Trava arquivo para somente este usuario utilizar rotina
While !LockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.) .And. nTentativas <= 50
	nTentativas++
	Sleep(5000)
End
// Se apos 50 tentativas nao conseguir travar chave aborta sistema
If nTentativas >= 50
	MsgAlert(STR0009,STR0008) //"NAO CONSEGUI LOCKBYNAME A461NUMNF !!"###"ATENCAO"
Else
	Begin Transaction

	lD9FilEmpty := Empty(SD9->D9_FILIAL)

	If lGrpCNPJ .And. lD9FilEmpty
		cD9FilAnt := SD9->D9_FILIAL
		nD9Recno  := SD9->( Recno() )

		Reclock("SD9", .F.)
		SD9->D9_FILIAL := FWxFilial()
		SD9->( MsUnlock() )
	EndIf

	nOpcA := AxVisual(cAlias,nReg,nOpc)

	If lGrpCNPJ .And. lD9FilEmpty

		SD9->( DbGoTo( nD9Recno ) )

		Reclock("SD9", .F.)
		SD9->D9_FILIAL := cD9FilAnt
		SD9->( MsUnlock() )
	EndIf

	End Transaction
	UnLockByName("A461NUMNF",.T.,!Empty(xFilial("SD9")),.T.)
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A012TudoOk³ Autor ³Rodrigo de A Sartorio  ³ Data ³ 03/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao do documento incluido / alterado        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void A012TudoOk(ExpN1)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao escolhida                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA012()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A012TudoOk(nOpc)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaSD9  := SD9->(GetArea())
Local cLastDoc  := Criavar("D9_DOC",.F.)
Local lNSU      := SD9->(FieldPos("D9_NSU")) > 0
Local cLastNSU  := Iif(lNSU,Criavar("D9_NSU",.F.),"")
Local cQuery    := ""
Local cAliasNew := ""
Local lGrpCNPJ  := GetMv("MV_FATGCGC",,.F.) .And. FindFunction("MatFilCGC")
Local aFilCGC   := {"",""}

If nOpc == 4 //Altera

	If SD9->D9_SERIE+SD9->D9_DOC <> M->D9_SERIE+M->D9_DOC
	
		If lGrpCNPJ
		
			SD9->( DbOrderNickname("D9CNPJ2") ) //D9_CNPJ+D9_SERIE+D9_DOC+DTOS(D9_DTUSO)
			If SD9->( DbSeek( PadR(SM0->M0_CGC, TamSX3("D9_CNPJ")[1] ) + M->D9_SERIE + M->D9_DOC ) )
				MsgAlert(STR0012,STR0008)			//"Documento ja existe !!"###"ATENCAO"
				lRet := .F.
			EndIf
			
		Else

			SD9->(dbSetOrder(2)) // D9_FILIAL+D9_SERIE+D9_DOC+DTOS(D9_DTUSO)
			If SD9->(dbSeek(xFilial("SD9")+M->D9_SERIE+M->D9_DOC)) .Or. !VldSX5Num(M->D9_DOC,M->D9_SERIE,.F.)
				MsgAlert(STR0012,STR0008)			//"Documento ja existe !!"###"ATENCAO"
				lRet := .F.
			EndIf
		
		EndIf
	EndIf

ElseIf nOpc == 3 //Inclui

	If lGrpCNPJ

		SD9->( DbOrderNickname("D9CNPJ2") ) //D9_CNPJ+D9_SERIE+D9_DOC+DTOS(D9_DTUSO)
		If SD9->( dbSeek( PadR(SM0->M0_CGC, TamSX3("D9_CNPJ")[1] ) + M->D9_SERIE + M->D9_DOC ) ) .Or. !VldSX5Num(M->D9_DOC,M->D9_SERIE,.F.)
			MsgAlert(STR0012,STR0008)			//"Documento ja existe !!"###"ATENCAO"
			lRet:=.F.
		EndIf
	
	Else

		SD9->(dbSetOrder(2)) // D9_FILIAL+D9_SERIE+D9_DOC+DTOS(D9_DTUSO)
		If SD9->(dbSeek(xFilial("SD9")+M->D9_SERIE+M->D9_DOC)) .Or. !VldSX5Num(M->D9_DOC,M->D9_SERIE,.F.)
			MsgAlert(STR0012,STR0008)			//"Documento ja existe !!"###"ATENCAO"
			lRet:=.F.
		EndIf
	
	EndIf

EndIf

If lNSU

	// ORDEM 3 - D9_FILIAL+D9_NSU+D9_SERIE+D9_DOC         
	If SD9->D9_NSU <> M->D9_NSU
		SD9->(dbSetOrder(3))
		If SD9->(dbSeek(xFilial("SD9")+M->D9_NSU))
			MsgAlert(STR0016,STR0008)			//"NSU ja existe!"###"ATENCAO"
			lRet := .F.
		EndIf	
	EndIf	


	If lRet
		// Obtem ultimo numero
		// Obtem o ultimo numero da filial
		#IFDEF TOP
			cAliasNew := GetNextAlias()
			cQuery := "SELECT MAX(D9_NSU) D9_NSU FROM " + RetSqlName( "SD9" )
			cQuery += " WHERE D9_FILIAL = '" + xFilial( "SD9" ) + "' AND D9_SERIE = '"+M->D9_SERIE+"' AND D9_NSU <> '"+cLastNSU+"'"
			cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.F.,.T.)
			dbSelectArea(cAliasNew)
			If !(Eof()) .And. !Empty((cAliasNew)->D9_NSU)
				cLastNSU:=(cAliasNew)->D9_NSU
			EndIf
			DbCloseArea();cQuery:=""
		#ELSE
			dbSelectArea("SD9")
			dbSetOrder(3)
			dbGoBottom()
			cLastNSU := SD9->D9_NSU
		#ENDIF
		
		If M->D9_NSU > Soma1(cLastNSU)
			lRet := Aviso(STR0008,STR0017+cLastNSU,{STR0014,STR0015}) == 1 //"ATENCAO"###"NSU informada nao esta na sequencia. Ultima NSU gravada foi No. "###"Confirma"###"Abandona"
		EndIf
		
	EndIf
EndIf

If lRet .And. nOpc == 4
	// Obtem ultimo numero
	// Obtem o ultimo numero da filial
	#IFDEF TOP
		cAliasNew := GetNextAlias()
		cQuery := " SELECT MAX(D9_DOC) D9_DOC"
		cQuery += " FROM " + RetSqlName( "SD9" )
		
		If lGrpCNPJ // Utilizando o conceito de Agrupamento por CNPJ
			aFilCGC := MatFilCgc(SM0->M0_CGC,"SD9") // Retorna o Compartilhamento conforme CNPJ

			cQuery += " WHERE D9_FILIAL IN " + FormatIN(aFilCGC[1],aFilCGC[2])

		Else
			cQuery += " WHERE D9_FILIAL = '" + xFilial( "SD9" ) + "'"
		Endif
		
		cQuery += "    AND D9_SERIE = '"+M->D9_SERIE+"'"
		cQuery += "    AND D9_DOC <> '"+cLastDoc+"'"
		cQuery += "    AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.F.,.T.)
		dbSelectArea(cAliasNew)
		If !(Eof()) .And. !Empty((cAliasNew)->D9_DOC)
			cLastDoc := (cAliasNew)->D9_DOC
		EndIf
		
		DbCloseArea()
		cQuery := ""
	#ELSE
		dbSelectArea("SD9")
		dbSetOrder(2) // D9_FILIAL+D9_SERIE+D9_DOC+DTOS(D9_DTUSO)
		dbSeek(xFilial("SD9")+M->D9_SERIE+Replicate("z",Len(cLastDoc)),.T.)
		dbSkip(-1)
		If D9_FILIAL+D9_SERIE == xFilial("SD9")+M->D9_SERIE
			cLastDoc:=SD9->D9_DOC
		EndIf
	#ENDIF

	If M->D9_DOC < cLastDoc
		lRet := Aviso(STR0008,STR0013,{STR0014,STR0015}) == 1 //"ATENCAO"###"Foi sugerido um documento menor que o ultimo documento desta serie. Quanto a esta alteracao ?"###"Confirma"###"Abandona"
	EndIf

EndIf

SD9->(RestArea(aAreaSD9))
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
     
Private aRotina := {	{STR0001,"AxPesqui"	, 0 , 1,0,.F.},;		// "Pesquisar"
							{STR0002,"MTA012Viz"	, 0 , 2,0,NIL},;    // "Visualizar"
							{STR0003,"MTA012Inc"	, 0 , 3,0,NIL},;    // "Incluir"
							{STR0004,"MTA012Alt"	, 0 , 4,82,NIL},;		// "Alterar"
							{STR0005,"MTA012Exc"	, 0 , 5,0,NIL}}     // "Excluir"

If ExistBlock("MT012MNU")
	ExecBlock("MT012MNU",.F.,.F.)
EndIf

Return(aRotina)

//---------------------------------------------------------------
/*/{Protheus.doc} FiltCpoName
Define a descricao dos campos na tela de definicao de filtros

@author Daniel Magalhaes
@since 31/07/2013
@version MP11.5
@param oBrw, Objeto, FWBrowse que contem os dados da consulta
@return Nil
/*/
//---------------------------------------------------------------
Static Function FiltCpoName(oBrw)
Local aArea   := GetArea()
Local aAreaX3 := SX3->( GetArea() )
Local aAux    := {}
Local nX      := 0

//Verifica se o objeto de filtro possui campos para montagem da expressao
If Len(oBrw:FWFilter():aFields) > 0

	For nX := 1 to Len(oBrw:FWFilter():aFields)
		If !Empty( RetTitle(oBrw:FWFilter():aFields[nX][1]) )
			oBrw:FWFilter():aFields[nX][2] := AllTrim(RetTitle(oBrw:FWFilter():aFields[nX][1]))// + " (" + oBrw:FWFilter():aFields[nX][1] + ")"
			AAdd(aAux, oBrw:FWFilter():aFields[nX])
		EndIf
	Next nX

Else
	//Avalia os campos a serem apresentados no construtor de filtro
	SX3->( DbSetOrder(1) )
	If SX3->( DbSeek("SD9") )

		While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == "SD9"
			If ( X3Usado(SX3->X3_CAMPO) .And. ( SX3->X3_BROWSE == "S" ) ) .Or. SX3->X3_CAMPO == "D9_FILIAL "
				AAdd( aAux, { SX3->X3_CAMPO, RetTitle(SX3->X3_CAMPO), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, Nil } )
			EndIf

			SX3->( DbSkip() )
		EndDo

	EndIf
EndIf

oBrw:FWFilter():aFields := aAux

SX3->( RestArea(aAreaX3) )
RestArea(aArea)
Return