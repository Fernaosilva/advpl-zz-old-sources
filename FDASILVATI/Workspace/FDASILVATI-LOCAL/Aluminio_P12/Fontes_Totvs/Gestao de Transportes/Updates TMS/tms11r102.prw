
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R102 ³Autor  ³ Jefferson Tomaz       ³Data  ³ 02.Ago.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das Tabelas / Campos para utilizacao do serie 3³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R102()

Local aRet       := {{},{},{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TMS11R102Des()

TMS102SX1()

aRet[1] := TMS102SX2()
aRet[3] := TMS102SX3()
aRet[9] := TMS102SX6()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS102SX1 ³ Autor ³Jefferson Tomaz        ³ Data ³ 02.Ago.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza campo Pyme para utilizacao do serie 3             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS102SX1()
Local aPerguntas := {}
Local nCount     := 0

aAdd(aPerguntas,"AFI280")
aAdd(aPerguntas,"AFI281")
aAdd(aPerguntas,"TMB200")
aAdd(aPerguntas,"TMB200A")
aAdd(aPerguntas,"TMB200B")
aAdd(aPerguntas,"TMA360")
aAdd(aPerguntas,"TMA490")
aAdd(aPerguntas,"TMA500")
aAdd(aPerguntas,"TMC050")
aAdd(aPerguntas,"TMME01")
aAdd(aPerguntas,"TMME02")
aAdd(aPerguntas,"TMME03")
aAdd(aPerguntas,"TMME04")
aAdd(aPerguntas,"TMME05")
aAdd(aPerguntas,"TMME10")
aAdd(aPerguntas,"TMR020")
aAdd(aPerguntas,"TMR170")
aAdd(aPerguntas,"TMR180")
aAdd(aPerguntas,"TMR470")
aAdd(aPerguntas,"RTMR01")
aAdd(aPerguntas,"RTMR02")
aAdd(aPerguntas,"RTMR03")
aAdd(aPerguntas,"RTMR04")
aAdd(aPerguntas,"RTMR05")
aAdd(aPerguntas,"RTMR06")
aAdd(aPerguntas,"RTMR07")
aAdd(aPerguntas,"RTMR08")
aAdd(aPerguntas,"RTMR09")
aAdd(aPerguntas,"RTMR10")
aAdd(aPerguntas,"RTMR11")
aAdd(aPerguntas,"RTMR12")
aAdd(aPerguntas,"RTMR13")
aAdd(aPerguntas,"RTMR14")
aAdd(aPerguntas,"RTMR15")
aAdd(aPerguntas,"RTMR16")
aAdd(aPerguntas,"RTMR17")
aAdd(aPerguntas,"RTMR18")
aAdd(aPerguntas,"RTMR19")
aAdd(aPerguntas,"RTMR20")
aAdd(aPerguntas,"RTMR21")
aAdd(aPerguntas,"RTMR22")
aAdd(aPerguntas,"RTMR23")
aAdd(aPerguntas,"RTMR24")
aAdd(aPerguntas,"RTMR25")

SX1->(DbSetOrder(1))

For nCount := 1 To Len(aPerguntas)

	If SX1->(MsSeek( Padr(aPerguntas[nCount], Len(SX1->X1_GRUPO)) ))

		While SX1->(!Eof()) .and. SX1->X1_GRUPO == Padr(aPerguntas[nCount], Len(SX1->X1_GRUPO))
			RecLock("SX1", .F.)
			SX1->X1_PYME := "S"
			SX1->(MsUnlock())
			SX1->(DbSkip())
		EndDo

	EndIf
Next nCount

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS102SX2 ³ Autor ³Jefferson Tomaz        ³ Data ³ 02.Ago.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS102SX2()

Local aSX2     := {}
Local aTabelas := {}
Local nCount   := 0

TMS102Tab(@aTabelas)

SX2->(DbSetOrder(1))

For nCount := 1 To Len(aTabelas)

	If SX2->(MsSeek( Padr(aTabelas[nCount][1], Len(SX2->X2_CHAVE)) ))

		While SX2->(!Eof()) .and. SX2->X2_CHAVE == Padr(aTabelas[nCount][1], Len(SX2->X2_CHAVE))

			AAdd(aSX2,{	SX2->X2_CHAVE,;			//Chave
						SX2->X2_PATH,;			//Path
						SX2->X2_ARQUIVO,;		//Nome do Arquivo
						SX2->X2_NOME,;			//Nome Port
						SX2->X2_NOMESPA,;		//Nome Esp
						SX2->X2_NOMEENG,;		//Nome Ing
						SX2->X2_DELET,;			//Delete
						SX2->X2_MODO,;			//Modo - (C)Compartilhado ou (E)Exclusivo
						SX2->X2_TTS,;			//TTS
						SX2->X2_ROTINA,;		//Rotina
						"S",; 					//Pyme
						Iif(Empty(SX2->X2_UNICO) .And. !Empty(aTabelas[nCount][2]),aTabelas[nCount][2],) })	//Unico
			SX2->(DbSkip())
		EndDo
	EndIf
Next nCount

Return(aSX2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS102SX3 ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS102SX3()

Local aSX3      := {}
Local aTabelas  := {}
Local nCount    := 0

TMS102Tab(@aTabelas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))

For nCount := 1 To Len(aTabelas)

	If SX3->(MsSeek( Padr(aTabelas[nCount][1], Len(SX3->X3_ARQUIVO)) )) 

		While SX3->(!Eof()) .and. SX3->X3_ARQUIVO == Padr(aTabelas[nCount][1], Len(SX3->X3_ARQUIVO))

			Aadd(aSx3,{	SX3->X3_ARQUIVO,;   //Arquivo
					SX3->X3_ORDEM,;         //Ordem
					SX3->X3_CAMPO,;         //Campo
					SX3->X3_TIPO,;          //Tipo
					SX3->X3_TAMANHO,;       //Tamanho
					SX3->X3_DECIMAL,;       //Decimal
					SX3->X3_TITULO,;        //Titulo
					SX3->X3_TITSPA,;        //Titulo SPA
					SX3->X3_TITENG,;        //Titulo ENG
					SX3->X3_DESCRIC,;       //Descricao
					SX3->X3_DESCSPA,;       //Descricao SPA
					SX3->X3_DESCENG,;       //Descricao ENG
					SX3->X3_PICTURE,;       //Picture
					SX3->X3_VALID,;         //VALID
					SX3->X3_USADO,;         //USADO
					SX3->X3_RELACAO,;       //RELACAO
					SX3->X3_F3,;            //F3
					SX3->X3_NIVEL,;         //NIVEL
					SX3->X3_RESERV,;        //RESERV
					SX3->X3_CHECK,;         //CHECK
					SX3->X3_TRIGGER,;       //TRIGGER
					SX3->X3_PROPRI,;        //PROPRI
					SX3->X3_BROWSE,;        //BROWSE
					SX3->X3_VISUAL,;        //VISUAL
					SX3->X3_CONTEXT,;       //CONTEXT
					SX3->X3_OBRIGAT,;       //OBRIGAT
					SX3->X3_VLDUSER,;       //VLDUSER
					SX3->X3_CBOX,;          //CBOX
					SX3->X3_CBOXSPA,;       //CBOX SPA
					SX3->X3_CBOXENG,;       //CBOX ENG
					SX3->X3_PICTVAR,;       //PICTVAR
					SX3->X3_WHEN,;          //WHEN
					SX3->X3_INIBRW,;        //INIBRW
					SX3->X3_GRPSXG,;        //SXG
					SX3->X3_FOLDER,;        //FOLDER
					"S"})                   //PYME
			SX3->(DbSkip())
		EndDo
	EndIf

Next nCount

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS102SX6 ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX6                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS102SX6()
Local aSx6   := {}
Local aParam := {}
Local nCount := 0

TMS102Par(@aParam)

SX6->(DbSetOrder(1))

For nCount := 1 To Len(aParam)

	If SX6->(MsSeek(Space(Len(SX6->X6_FIL)) + Padr(aParam[nCount], Len(SX6->X6_VAR)) ))
		
		While SX6->(!Eof()) .and. SX6->X6_FIL + SX6->X6_VAR == Space(Len(SX6->X6_FIL)) + Padr(aParam[nCount], Len(SX6->X6_VAR))
			AAdd( aSX6,	{ 	SX6->X6_FIL,;  								//--X6_FIL
					SX6->X6_VAR,;										//--X6_VAR
					SX6->X6_TIPO,;										//--X6_TIPO
					SX6->X6_DESCRIC,;									//--X6_DESCRIC
					SX6->X6_DSCSPA,;									//--X6_DSCSPA
					SX6->X6_DSCENG,;									//--X6_DSCENG
					SX6->X6_DESC1,;										//--X6_DESC1
					SX6->X6_DSCSPA1,;									//--X6_DSCSPA1
					SX6->X6_DSCENG1,;									//--X6_DSCENG1
					SX6->X6_DESC2,;										//--X6_DESC2
					SX6->X6_DSCSPA2,;									//--X6_DSCSPA2
					SX6->X6_DSCENG2,;									//--X6_DSCENG2
					SX6->X6_CONTEUD,;									//--X6_CONTEUD
					SX6->X6_CONTSPA,;									//--X6_CONTSPA
					SX6->X6_CONTENG,;									//--X6_CONTENG
					SX6->X6_PROPRI,;									//--X6_PROPRI
					"S",;												//--X6_PYME
					SX6->X6_VALID,;										//--X6_VALID
					SX6->X6_INIT,;										//--X6_INIT
					SX6->X6_DEFPOR,;									//--X6_DEFPOR
					SX6->X6_DEFSPA,;									//--X6_DEFSPA
					SX6->X6_DEFENG } )									//--X6_DEFENG

				SX6->(DbSkip())
			EndDo
	EndIf
Next nCount

Return(aSx6)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R102Des³Autor  ³Jefferson Tomaz       ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R102Des()

Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, 'TMS11R102')
AAdd( aRet, 'Serie 3 - Gestão de Transporte')
AAdd( aRet, Posicione( 'SX2',1,'DET','X2_PYME') == "S" )
AAdd( aRet, ' SCTBY0 / 00000017471/2010' )
AAdd( aRet, '' )

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS102Tab ³ Autor ³Jefferson Tomaz        ³ Data ³ 08.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna as tabelas a serem alteradas                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TMS102Tab(aTabelas)

aAdd(aTabelas,{"AAE","AAE_FILIAL+AAE_CODIND+AAE_DATA"})
aAdd(aTabelas,{"AAM","AAM_FILIAL+AAM_CONTRT"})
aAdd(aTabelas,{"AAN","AAN_FILIAL+AAN_CONTRT+AAN_ITEM"})
aAdd(aTabelas,{"AAO","AAO_FILIAL+AAO_CONTRT+AAO_ITEM"})
aAdd(aTabelas,{"AB6","AB6_FILIAL+AB6_NUMOS"})
aAdd(aTabelas,{"AB8","AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_SUBITE"})
aAdd(aTabelas,{"AC8","AC8_FILIAL+AC8_CODCON+AC8_ENTIDA+AC8_FILENT+AC8_CODENT"})
aAdd(aTabelas,{"AC9","AC9_FILIAL+AC9_CODOBJ+AC9_ENTIDA+AC9_FILENT+AC9_CODENT"})
aAdd(aTabelas,{"AF8","AF8_FILIAL+AF8_PROJET"})
aAdd(aTabelas,{"DA3","DA3_FILIAL+DA3_COD"}) //-- Veiculos
aAdd(aTabelas,{"DA4","DA4_FILIAL+DA4_COD"}) //-- Motoristas
aAdd(aTabelas,{"DAC","DAC_FILIAL+DAC_CODGRU"})
aAdd(aTabelas,{"DAF","DAF_FILIAL+DAF_CODIGO"})
aAdd(aTabelas,{"DAI","DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO+DAI_CLIENT+DAI_LOJA"})
aAdd(aTabelas,{"DAK","DAK_FILIAL+DAK_COD+DAK_SEQCAR"})
aAdd(aTabelas,{"DC5","DC5_FILIAL+DC5_SERVIC+DC5_ORDEM"})
aAdd(aTabelas,{"DC6","DC6_FILIAL+DC6_TAREFA+DC6_ORDEM"})
aAdd(aTabelas,{"DC8","DC8_FILIAL+DC8_CODEST"})
aAdd(aTabelas,{"DC9","DC9_FILIAL+DC9_LOCAL"})
aAdd(aTabelas,{"DE5","DE5_FILIAL+DE5_CGCREM+DE5_DOC+DE5_SERIE+DE5_CODPRO"})
aAdd(aTabelas,{"DET",}) //-- EDI - Composicao de Frete
aAdd(aTabelas,{"DEU",}) //-- EDI - Tipo de Veiculo Docto
aAdd(aTabelas,{"DF7",})
aAdd(aTabelas,{"DT0","DT0_FILIAL+DT0_TABFRE+DT0_TIPTAB+DT0_CDRORI+DT0_CDRDES+DT0_CODPRO"})
aAdd(aTabelas,{"DT1","DT1_FILIAL+DT1_TABFRE+DT1_TIPTAB+DT1_CDRORI+DT1_CDRDES+DT1_CODPRO+DT1_CODPAS+DT1_ITEM"})
aAdd(aTabelas,{"DT2",})
aAdd(aTabelas,{"DT3",})
aAdd(aTabelas,{"DT4",})
aAdd(aTabelas,{"DT5",})
aAdd(aTabelas,{"DT6",})
aAdd(aTabelas,{"DT7",})
aAdd(aTabelas,{"DT8",})
aAdd(aTabelas,{"DT9",})
aAdd(aTabelas,{"DTC",})
aAdd(aTabelas,{"DTD",})
aAdd(aTabelas,{"DTE",})
aAdd(aTabelas,{"DTF","DTF_FILIAL+DTF_TABFRE+DTF_TIPTAB+DTF_TABTAR"})
aAdd(aTabelas,{"DTG","DTG_FILIAL+DTG_TABFRE+DTG_TIPTAB+DTG_TABTAR+DTG_CODPAS+DTG_ITEM"})
aAdd(aTabelas,{"DTI",})
aAdd(aTabelas,{"DTJ",})
aAdd(aTabelas,{"DTK","DTK_FILIAL+DTK_TABFRE+DTK_TIPTAB+DTK_CDRORI+DTK_CDRDES+DTK_CODPRO+DTK_CODPAS"})
aAdd(aTabelas,{"DTL","DTL_FILIAL+DTL_TABFRE+DTL_TIPTAB"})
aAdd(aTabelas,{"DTN",})
aAdd(aTabelas,{"DTO",})
aAdd(aTabelas,{"DTP",})
aAdd(aTabelas,{"DTQ",})
aAdd(aTabelas,{"DTV","DTV_FILIAL+DTV_NUMAWB+DTV_CODCIA+DTV_LOJCIA"})
aAdd(aTabelas,{"DTW",})
aAdd(aTabelas,{"DTX",})
aAdd(aTabelas,{"DU6",})
aAdd(aTabelas,{"DU7",})
aAdd(aTabelas,{"DUA",})
aAdd(aTabelas,{"DUD",})
aAdd(aTabelas,{"DUE",}) //-- Solicitantes
aAdd(aTabelas,{"DUF",})
aAdd(aTabelas,{"DUG",})
aAdd(aTabelas,{"DUH","DUH_FILIAL+DUH_FILORI+DUH_NUMNFC+DUH_SERNFC+DUH_CLIREM+DUH_LOJREM+DUH_CODPRO+DUH_LOCAL+DUH_LOCALI"})
aAdd(aTabelas,{"DUI",})
aAdd(aTabelas,{"DUK",})
aAdd(aTabelas,{"DUL",}) //-- Enderecos Solicitantes / Clientes
aAdd(aTabelas,{"DUN",})
aAdd(aTabelas,{"DUO",})
aAdd(aTabelas,{"DUT",})
aAdd(aTabelas,{"DUU",})
aAdd(aTabelas,{"DUX",})
aAdd(aTabelas,{"DUY",})
aAdd(aTabelas,{"DUZ",})
aAdd(aTabelas,{"DV0",})
aAdd(aTabelas,{"DV1",})
aAdd(aTabelas,{"DV3",})
aAdd(aTabelas,{"DV4",})
aAdd(aTabelas,{"DV8","DV8_FILIAL+DV8_DIAMES+DV8_ANO+DV8_CDRDES"})
aAdd(aTabelas,{"DV9","DV9_FILIAL+DV9_TARIFA"})
aAdd(aTabelas,{"DVA","DVA_FILIAL+DVA_CDRORI+DVA_CDRDES+DVA_TIPTRA"})
aAdd(aTabelas,{"DVC",})
aAdd(aTabelas,{"DVD",})
aAdd(aTabelas,{"DVE","DVE_FILIAL+DVE_TABFRE+DVE_TIPTAB+DVE_ITEM"})
aAdd(aTabelas,{"DVH",})
aAdd(aTabelas,{"DVJ",}) //-- Itens Solicitantes
aAdd(aTabelas,{"DVK",})
aAdd(aTabelas,{"DVR",})
aAdd(aTabelas,{"DVS",})
aAdd(aTabelas,{"DVT",})
aAdd(aTabelas,{"DVU",})
aAdd(aTabelas,{"DVV",})
aAdd(aTabelas,{"DW0","DW0_FILIAL+DW0_TABFRE+DW0_TIPTAB+DW0_TABTAR+DW0_CODPAS+DW0_ITEDTG+DW0_ITEM"})
aAdd(aTabelas,{"DW1","DW1_FILIAL+DW1_TABFRE+DW1_TIPTAB+DW1_CDRORI+DW1_CDRDES+DW1_CODPRO+DW1_CODPAS+DW1_ITEDT1+DW1_ITEM"})
aAdd(aTabelas,{"DW2",})
aAdd(aTabelas,{"DW4",})
aAdd(aTabelas,{"DWT",})
aAdd(aTabelas,{"DY0",})// complemento subfaixa Tarifa 
aAdd(aTabelas,{"DY1",})// complemento subfaixa Tab Frete
aAdd(aTabelas,{"DY2",})// complemento subfaixa Ajuste
aAdd(aTabelas,{"DY3",})
aAdd(aTabelas,{"SA1","A1_FILIAL+A1_COD+A1_LOJA"})
aAdd(aTabelas,{"SA7","A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO"})
aAdd(aTabelas,{"SAI","AI_FILIAL+AI_GRUSER+AI_USER+AI_ITEM"})
aAdd(aTabelas,{"SAO","AO_FILIAL+AO_CLIENTE+AO_LOJA+AO_TIPO+AO_ITEM"})
aAdd(aTabelas,{"SB1","B1_FILIAL+B1_COD"})
aAdd(aTabelas,{"SB2","B2_FILIAL+B2_LOCAL+B2_COD"})
aAdd(aTabelas,{"SB3","B3_FILIAL+B3_COD"})
aAdd(aTabelas,{"SB4","B4_FILIAL+B4_COD"})
aAdd(aTabelas,{"SB5","B5_FILIAL+B5_COD"})
aAdd(aTabelas,{"SB6",})
aAdd(aTabelas,{"SB8","B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE"})
aAdd(aTabelas,{"SBE","BE_FILIAL+BE_LOCAL+BE_LOCALIZ+BE_ESTFIS"})
aAdd(aTabelas,{"SBJ","BJ_FILIAL+BJ_COD+BJ_LOCAL+BJ_LOTECTL+BJ_NUMLOTE+DTOS(BJ_DATA)"})
aAdd(aTabelas,{"SC1","C1_FILIAL+C1_NUM+C1_ITEM+C1_ITEMGRD"})
aAdd(aTabelas,{"SC2","C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD"})
aAdd(aTabelas,{"SC4",})
aAdd(aTabelas,{"SC5","C5_FILIAL+C5_NUM"})
aAdd(aTabelas,{"SC6","C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO"})
aAdd(aTabelas,{"SC7","C7_FILIAL+C7_NUM+C7_ITEM+C7_SEQUEN+C7_ITEMGRD"})
aAdd(aTabelas,{"SC8","C8_FILIAL+C8_NUM+C8_ITEM+C8_FORNECE+C8_LOJA+C8_NUMPRO"})
aAdd(aTabelas,{"SCJ","CJ_FILIAL+CJ_NUM"})
aAdd(aTabelas,{"SD1","D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_ITEM+D1_FORMUL+D1_ITEMGRD"})
aAdd(aTabelas,{"SD2","D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_ITEM"})
aAdd(aTabelas,{"SD3",})
aAdd(aTabelas,{"SD4","D4_FILIAL+D4_COD+D4_OP+D4_TRT+D4_LOTECTL+D4_NUMLOTE+D4_LOCAL+D4_ORDEM+D4_OPORIG+D4_SEQ"})
aAdd(aTabelas,{"SD7","D7_FILIAL+D7_SEQ+D7_NUMERO"})
aAdd(aTabelas,{"SDA",})
aAdd(aTabelas,{"SDB",})
aAdd(aTabelas,{"SDC",})
aAdd(aTabelas,{"SDD","DD_FILIAL+DD_PRODUTO+DD_LOCAL+DD_DOC+DD_LOTECTL+DD_NUMLOTE+DD_LOCALIZ+DD_NUMSERI"})
aAdd(aTabelas,{"SDE","DE_FILIAL+DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA+DE_ITEMNF+DE_ITEM"})
aAdd(aTabelas,{"SE1","E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"})
aAdd(aTabelas,{"SE4","E4_FILIAL+E4_CODIGO"})
aAdd(aTabelas,{"SE5",})
aAdd(aTabelas,{"SED","ED_FILIAL+ED_CODIGO"})
aAdd(aTabelas,{"SES","ES_FILIAL+ES_TIPO+ES_CARTEIR"})
aAdd(aTabelas,{"SF2","F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA"})
aAdd(aTabelas,{"SF3",})
aAdd(aTabelas,{"SF4","F4_FILIAL+F4_CODIGO"})
aAdd(aTabelas,{"SF7","F7_FILIAL+F7_GRTRIB+F7_SEQUEN"})
aAdd(aTabelas,{"SF8","F8_FILIAL+F8_NFDIFRE+F8_SEDIFRE+F8_TRANSP+F8_LOJTRAN+F8_NFORIG+F8_SERORIG+F8_FORNECE+F8_LOJA"})
aAdd(aTabelas,{"SG1","G1_FILIAL+G1_COD+G1_COMP+G1_TRT+DTOS(G1_INI)+DTOS(G1_FIM)"})
aAdd(aTabelas,{"SG2","G2_FILIAL+G2_CODIGO+G2_PRODUTO+G2_OPERAC"})
aAdd(aTabelas,{"SJ1","J1_FILIAL+J1_CODIGO"})
aAdd(aTabelas,{"SJ2","J2_FILIAL+J2_CODIGO"})
aAdd(aTabelas,{"SJC","JC_FILIAL+JC_CODIGO"})
aAdd(aTabelas,{"SYA","YA_FILIAL+YA_CODGI"})
aAdd(aTabelas,{"SYD","YD_FILIAL+YD_TEC+YD_EX_NCM+YD_EX_NBM"})
aAdd(aTabelas,{"SYP","YP_FILIAL+YP_CHAVE+YP_SEQ"})

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS102PAR ³ Autor ³Jefferson Tomaz        ³ Data ³ 08.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os parametros a serem alterados                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS102Par(aParam)

aAdd(aParam,"MV_1DUPREF")
aAdd(aParam,"MV_ALIQISS")
aAdd(aParam,"MV_ATIVCHG")
aAdd(aParam,"MV_ATIVDCA")
aAdd(aParam,"MV_ATIVSAI")
aAdd(aParam,"MV_CANCFT")
aAdd(aParam,"MV_CANCHST")
aAdd(aParam,"MV_CDRORI")
aAdd(aParam,"MV_CLICOT")
aAdd(aParam,"MV_CLIGEN")
aAdd(aParam,"MV_CODCOMP")
aAdd(aParam,"MV_COLSOCO")
aAdd(aParam,"MV_COMPENT")
aAdd(aParam,"MV_COMPIMP")
aAdd(aParam,"MV_COMPREF")
aAdd(aParam,"MV_CONTHIS")
aAdd(aParam,"MV_CONTVEI")
aAdd(aParam,"MV_DATAFAT")
aAdd(aParam,"MV_DATAFIN")
aAdd(aParam,"MV_DATAFIS")
aAdd(aParam,"MV_DATATMS")
aAdd(aParam,"MV_ENCVIAG")
aAdd(aParam,"MV_ENREPOM")
aAdd(aParam,"MV_ENTAER")
aAdd(aParam,"MV_ENTSOCO")
aAdd(aParam,"MV_ESTADO")
aAdd(aParam,"MV_FATFIL")
aAdd(aParam,"MV_FATPREF")
aAdd(aParam,"MV_INCISS")
aAdd(aParam,"MV_INTTMS")
aAdd(aParam,"MV_KMOBRIG")
aAdd(aParam,"MV_LIBVGBL")
aAdd(aParam,"MV_LOCALIZ")
aAdd(aParam,"MV_MULTEND")
aAdd(aParam,"MV_NATFAT")
aAdd(aParam,"MV_NATFTRA")
aAdd(aParam,"MV_NUMFAT")
aAdd(aParam,"MV_OBSARMA")
aAdd(aParam,"MV_OBSREEN")
aAdd(aParam,"MV_OBSREFA")
aAdd(aParam,"MV_OCOBREF")
aAdd(aParam,"MV_OCODOC")
aAdd(aParam,"MV_OCORARM")
aAdd(aParam,"MV_OCORCAN")
aAdd(aParam,"MV_OCORCFE")
aAdd(aParam,"MV_OCORCOL")
aAdd(aParam,"MV_OCORENT")
aAdd(aParam,"MV_OCORRDP")
aAdd(aParam,"MV_OCORREE")
aAdd(aParam,"MV_PCANOP")
aAdd(aParam,"MV_PRCPROD")
aAdd(aParam,"MV_PRDDIV")
aAdd(aParam,"MV_PROGEN")
aAdd(aParam,"MV_ROTGENT")
aAdd(aParam,"MV_SERARM")
aAdd(aParam,"MV_SRVALI")
aAdd(aParam,"MV_SRVFAT")
aAdd(aParam,"MV_SVCLOT")
aAdd(aParam,"MV_TESANUL")
aAdd(aParam,"MV_TESDR")
aAdd(aParam,"MV_TIPFAT")
aAdd(aParam,"MV_TMSAGD2")
aAdd(aParam,"MV_TMSANTT")
aAdd(aParam,"MV_TMSCTE")
aAdd(aParam,"MV_TMSCVIA")
aAdd(aParam,"MV_TMSDOC")
aAdd(aParam,"MV_TMSFMSG")
aAdd(aParam,"MV_TMSFOB")
aAdd(aParam,"MV_TMSGREM")
aAdd(aParam,"MV_TMSMFAT")
aAdd(aParam,"MV_TMSNFAT")
aAdd(aParam,"MV_TMSOCOL")
aAdd(aParam,"MV_TMSOPDG")
aAdd(aParam,"MV_TMSUNFS")
aAdd(aParam,"MV_TMSVGCE")
aAdd(aParam,"MV_TMSVINF")
aAdd(aParam,"MV_TPDCARM")
aAdd(aParam,"MV_TPDCREE")
aAdd(aParam,"MV_TPNRNFS")
aAdd(aParam,"MV_TXPER")
aAdd(aParam,"MV_ULMES")
aAdd(aParam,"MV_EDIDIRR")
aAdd(aParam,"MV_EDILOG" )
aAdd(aParam,"MV_EDIRMOV")
aAdd(aParam,"MV_EDIDIRE")
Return
