#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R218 ³Autor  ³Aluizio F. Habizenreuter³Data  ³ 03.07.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao de 2 novos campo para armazenamento do Primeiro     ³±±
±±³Uso       ³ Manifesto do Comboio                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R218()

	Local aRet := {{},{},{},{},{},{},{},{},{}}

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
	TMS11R218Des()	
	aRet[3] := TMS218SX3()
	
	TMSAtuHlp()
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R218Des ³Autor  ³Aluizio F. Habizenreuter³Data  ³ 03.07.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R218Des()
	Local aRet    := {}
	Local lExitCpo := .F.
//-----------------------------------------------------------------------------------------------	
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
	SX3->(DbSetOrder(2)) //X3_CAMPO
	lExitCpo := SX3->(MsSeek("DTX_PRMACO"))

	AAdd( aRet, 'TMS11R218' )
	AAdd( aRet, 'Criacao de 2 novos campo para armazenamento do Primeiro Manifesto do Comboio')
	aAdd( aRet, lExitCpo) 	
	AAdd( aRet, 'MLOG-2579' )
	AAdd( aRet, '' )
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS218SX3    ³Autor  ³Aluizio F. Habizenreuter³Data  ³ 03.07.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS218SX3()
Local aSX3     := {}
Local cOrdem   := ''
Local nTamanho := 0
Local cReserv  := ''
Local cUsado   := ''

DbSelectArea("SX3")

SX3->(DbSetOrder(2))
If SX3->( !MsSeek( "DTX_PRMACO" ) )	
	SX3->(DbSetOrder(1))
	SX3->(MsSeek('DTX'+'Z',.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTX"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
		
	DbSetOrder(2)
	If SX3->( MsSeek( "DTX_MANIFE" ) )
		nTamanho := SX3->X3_TAMANHO
	EndIf
	
	If SX3->( MsSeek( "DTX_CODEVE" ) )
		cReserv  := SX3->X3_RESERV
		cUsado   := SX3->X3_USADO
	EndIf

   Aadd(aSX3,{"DTX",;                       //Arquivo
              cOrdem,;                      //Ordem
				"DTX_PRMACO",;				  //Campo
				"C",;							  //Tipo
              nTamanho,;                    //Tamanho
              0,;                           //Decimal
              "Pri MDF Comb",;              //Titulo
				"Pri MDF Comb",;				  //Titulo SPA
				"Pri MDF Comb",;			     //Titulo ENG
				"Primeiro MDFe de Comboio ",; //Descricao
				"Primeiro MDFe de Comboio ",; //Descricao SPA
				"Primeiro MDFe de Comboio ",; //Descricao ENG
              "@!",;                        //Picture
				"",;							  //VALID
              cUsado,;                      //USADO
              "",;                          //RELACAO
				"",;							  //F3
              1,;                           //NIVEL
              cReserv,;                     //RESERV
				"",;							  //CHECK
				"",;							  //TRIGGER
				"S",;							  //PROPRI
				"N",;							  //BROWSE
				"V",;							  //VISUAL
				"R",;							  //CONTEXT
				"",;							  //OBRIGAT
				"",;							  //VLDUSER
				"",;							  //CBOX
				"",;							  //CBOX SPA
				"",;							  //CBOX ENG
				"",;							  //PICTVAR
				"",;							  //WHEN
				"",;							  //INIBRW
				"",;							  //SXG
				"",;							  //FOLDER
				"S"})							  //PYME
EndIf

SX3->(DbSetOrder(2))
If SX3->( !MsSeek( "DYN_PRMACO" ) )		
	SX3->(DbSetOrder(1))
	SX3->(MsSeek('DYN'+'Z',.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYN"
		cOrdem := Soma1(SX3->X3_ORDEM)
	EndIf
		
	DbSetOrder(2)
	If SX3->( MsSeek( "DTX_MANIFE" ) )
		nTamanho := SX3->X3_TAMANHO
	EndIf
	
	If SX3->( MsSeek( "DTX_CODEVE" ) )
		cReserv  := SX3->X3_RESERV
		cUsado   := SX3->X3_USADO
	EndIf

   Aadd(aSX3,{"DYN",;                       //Arquivo
              cOrdem,;                      //Ordem
				"DYN_PRMACO",;				  //Campo
				"C",;							  //Tipo
              nTamanho,;                    //Tamanho
              0,;                           //Decimal
              "Pri MDF Comb",;              //Titulo
				"Pri MDF Comb",;				  //Titulo SPA
				"Pri MDF Comb",;				  //Titulo ENG
				"Primeiro MDFe de Comboio ",; //Descricao
				"Primeiro MDFe de Comboio ",; //Descricao SPA
				"Primeiro MDFe de Comboio ",; //Descricao ENG
              "@!",;                        //Picture
				"",;							  //VALID
              cUsado,;                      //USADO
              "",;                          //RELACAO
				"",;							  //F3
              1,;                           //NIVEL
              cReserv,;                     //RESERV
				"",;							  //CHECK
				"",;							  //TRIGGER
				"S",;							  //PROPRI
				"N",;							  //BROWSE
				"V",;							  //VISUAL
				"R",;							  //CONTEXT
				"",;							  //OBRIGAT
				"",;							  //VLDUSER
				"",;							  //CBOX
				"",;							  //CBOX SPA
				"",;							  //CBOX ENG
				"",;							  //PICTVAR
				"",;							  //WHEN
				"",;							  //INIBRW
				"",;							  //SXG
				"",;							  //FOLDER
				"S"})							  //PYME
EndIf

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Marcelo Nunes          ³ Data ³ 21.11.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()

//-- DTX
PutHelp('PDTX_PRMACO',{'Número do primeiro Manifesto Eletrônico','gerado em operação de Comboio. Este','número serve de vínculo entre todos os','Manifestos gerados em operação de','comboio, e os documentos que estes','manifestos estão transportando.'},;
					  	 {'Número do primeiro Manifesto Eletrônico','gerado em operação de Comboio. Este','número serve de vínculo entre todos os','Manifestos gerados em operação de','comboio, e os documentos que estes','manifestos estão transportando.'},;
	  					 {'Número do primeiro Manifesto Eletrônico','gerado em operação de Comboio. Este','número serve de vínculo entre todos os','Manifestos gerados em operação de','comboio, e os documentos que estes','manifestos estão transportando.'},.T.)

//-- DYN	  					 	 
PutHelp('PDYN_PRMACO',{'Número do primeiro Manifesto Eletrônico','gerado em operação de Comboio. Este','número serve de vínculo entre todos os','Manifestos gerados em operação de','comboio, e os documentos que estes','manifestos estão transportando.'},;
					  	 {'Número do primeiro Manifesto Eletrônico','gerado em operação de Comboio. Este','número serve de vínculo entre todos os','Manifestos gerados em operação de','comboio, e os documentos que estes','manifestos estão transportando.'},;
	  					 {'Número do primeiro Manifesto Eletrônico','gerado em operação de Comboio. Este','número serve de vínculo entre todos os','Manifestos gerados em operação de','comboio, e os documentos que estes','manifestos estão transportando.'},.T.)	  					 	 
  					 	 
Return NIL
