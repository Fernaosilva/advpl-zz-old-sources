#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R165 ³Autor  ³          A.S.M         ³ Data  ³ 16.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descriâ€¡â€žo ³ Processo de Calculo de Rateio							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R165()
	Local aRet		:= {{},{},{},{},{},{},{}}
	Local cAbaDTC	:= ""
	Local cAbaDT6	:= ""

	// Definir o Folder RATEIO na tabela DTC//
	// Através do Numero do ultimo Folder	//
	DbSelectArea("SXA")
	SXA->( DbSetOrder(1) )
	SXA->( DbSeek("DTC") )	

	While ( !Eof() .And. (SXA->XA_ALIAS == "DTC") )
		cAbaDTC := SXA->XA_ORDEM

		SXA->(DbSkip())
	EndDo

	// Definir o Folder RATEIO na tabela DT6//
	// Através do Numero do ultimo Folder	//
	SXA->( DbSeek("DT6") )	

	While ( !Eof() .And. (SXA->XA_ALIAS == "DT6") )
		cAbaDT6 := SXA->XA_ORDEM

		SXA->(DbSkip())
	EndDo
	
	cAbaDTC := AllTrim(Str(Val(cAbaDTC) + 2))
	cAbaDT6 := AllTrim(Str(Val(cAbaDT6) + 2))

	//getFolder(@cAbaDTC, @cAbaDT6)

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
	//³ aRet[08] - Array com os dados SX6                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	TMS11R165Des(cAbaDTC, cAbaDT6)
	
	aRet[3] := TMS165SX3(cAbaDTC, cAbaDT6)
	aRet[5] := TMS165SX7()
	aRet[6] := TMS165SXA(cAbaDTC, cAbaDT6)

	TMS165SX1()
	AjustaHlp()
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R165Des³ ³Autor  ³          A.S.M      ³ Data  ³ 16.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a Descricao do Update                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R165Des(cAbaDTC, cAbaDT6)
	Local aRet 	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ESTRUTURA DO ARRAY aRET:                                             ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ aRet[01] - (C) Nome da Function                                      ³
	//³ aRet[02] - (C) Descritivo do Update                                  ³
	//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
	//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
	//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aRet, 'TMS11R165' )
	AAdd( aRet, 'Rateio de Calculo de Frete a Receber' )
	AAdd( aRet, !getPendent(cAbaDTC, cAbaDT6) )
	AAdd( aRet, 'TPRNKZ' ) 
	AAdd( aRet, '' )	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³getPendent³ Autor ³         A.S.M         ³ Data ³16/10/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna se o Update encontra-se ou nao pendente			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function getPendent(cAbaDTC, cAbaDT6)
	Local _lRet   := .F. 

	dbSelectArea("SX3")
	dbSelectArea("SX1")

	//dbSelectArea("SXA")
	
	SX3->( DbSetOrder(2) )
	SX1->(DbSetOrder(1))

	//SXA->( DbSetOrder(1) )
	/*
	If !_lRet
		If SXA->( !DbSeek("DTC" + cAbaDTC) )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SXA->( !DbSeek("DT6" + cAbaDT6) )
			_lRet := .T.
		EndIf
	EndIf
    */

	If !_lRet
		If !SX1->(MsSeek( Padr("TMA200A",Len(SX1->X1_GRUPO)) + StrZero(7, Len(SX1->X1_ORDEM)) ))
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT3_TXADIC"))
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DVE_RATEIO"))
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DUX_ADIDOC"))
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DUX_PRORAT"))
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DUX_CRIRAT"))
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DUX_BACRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_BACRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_CRIRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_PRORAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_ORIRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_CALRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_TABRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_TIPRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_TBARAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTP_TPARAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTC_ORIRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTC_RORRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTC_UORRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTC_CALRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTC_RCARAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DTC_UCARAT") )
			_lRet := .T.
		EndIf
	EndIf

	/*
	If !_lRet
		If SX3->( !MsSeek("DT6_CRIRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_BACRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_RATEIO") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_PRORAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_ORIRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_RORRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_UORRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_CALRAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_RCARAT") )
			_lRet := .T.
		EndIf
	EndIf

	If !_lRet
		If SX3->( !MsSeek("DT6_UCARAT") )
			_lRet := .T.
		EndIf
	EndIf
    */
	If !_lRet
		If SX3->( !MsSeek("DT8_PERRAT") )
			_lRet := .T.
		EndIf
	EndIf
Return( _lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS165SX3 ³ Autor  ³          A.S.M       ³ Data  ³ 16.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS165SX3(cAbaDTC, cAbaDT6)
	Local aSX3      := {}
	Local cOrdem    := ""
	Local cOrdemOld := "" 
	Local cX3Campo	:= ""

	//////////////////////////////////////////////////
	// Campo: "DT3_TXADIC"							//
	//////////////////////////////////////////////////
	cOrdem	  := ""
	cOrdemOld := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT3_TXADIC") )
		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DT3"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT3"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DT3_TAXA"))
			Aadd(aSX3,{	"DT3",;						//Arquivo
						cOrdem,;					//Ordem
						"DT3_TXADIC",;				//Campo
						"C",;						//Tipo
						1,;							//Tamanho
						0,;							//Decimal
						"Taxa Adic.",;				//Titulo
						"Taxa Adic.",;				//Titulo SPA
						"Taxa Adic.",;				//Titulo ENG
						"Taxa Adic.Docto",;			//Descricao
						"Taxa Adic.Docto",;			//Descricao SPA
						"Taxa Adic.Docto",;			//Descricao ENG
						"@!",;						//Picture
						'Pertence("12")',;			//Valid
						SX3->X3_USADO,;				//Usado
						"'2'",;						//Relacao
						"",;						//F3
						0,;							//Nivel
						SX3->X3_RESERV,;			//Reserv
						"",;   						//Check
						"",;	 					//Trigger
						"",;	 					//Propri
						"N",;	  					//Browse
						"A",;						//Visual
						"R",;						//Context
						"S",;		  				//Obrigat
						"",;						//VldUser
						"1=Sim;2=Nao",;			 	//Cbox
						"1=Sim;2=Nao",;			 	//CboxSpa
						"1=Sim;2=Nao",;			 	//CBoxEng
						"",;						//PictVar
						"",;						//When
						"",;						//IniBrw
						"",;						//GrpSxg
						"",;						//Folder
						"S"})						//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DVE_RATEIO"							//
	//////////////////////////////////////////////////
	cOrdem	  := ""
	cOrdemOld := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DVE_RATEIO") )
		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DVE"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVE"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DVE_COMOBR"))
			Aadd(aSX3,{	"DVE",;						//Arquivo
						cOrdem,;					//Ordem
						"DVE_RATEIO",;				//Campo
						"C",;						//Tipo
						1,;							//Tamanho
						0,;							//Decimal
						"Comp.Rateio?",;			//Titulo
						"Comp.Rateio?",;			//Titulo SPA
						"Comp.Rateio?",;			//Titulo ENG
						"Comp.de Rateio?",;			//Descricao
						"Comp.de Rateio?",;			//Descricao SPA
						"Comp.de Rateio?",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						"'2'",;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						'S',;						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSERT,;			//VldUser
						"1=Sim;2=Nao",;			 	//Cbox
						"1=Sim;2=Nao",;			 	//CboxSpa
						"1=Sim;2=Nao",;			 	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"TMSA130Whn()",;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf
	
	If SX3->( !MsSeek("DVE_DIZIMA") )
		// ULTIMO CAMPO DA TABELA DVE
		If Empty(cOrdemOld)
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DVE"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVE"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DVE_COMOBR"))
			Aadd(aSX3,{	"DVE",;					//Arquivo
						cOrdem,;						//Ordem
						"DVE_DIZIMA",;				//Campo
						"C",;							//Tipo
						1,;								//Tamanho
						0,;								//Decimal
						"Calc.Dizima?",;				//Titulo
						"Calc.Dizima?",;				//Titulo SPA
						"Calc.Dizima",;				//Titulo ENG
						"Calcula Dizima?",;			//Descricao
						"Calcula Dizima?",;			//Descricao SPA
						"Calcula Dizima?",;			//Descricao ENG
						SX3->X3_PICTURE,;				//Picture
						"Pertence('12')",;			//Valid
						SX3->X3_USADO,;				//Usado
						"'2'",;						//Relacao
						SX3->X3_F3,;					//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;				//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;				//Trigger
						SX3->X3_PROPRI,;				//Propri
						SX3->X3_BROWSE,;				//Browse
						"A",;							//Visual
						"R",;							//Context
						SX3->X3_OBRIGAT,;		  		//Obrigat
						SX3->X3_VLDUSERT,;			//VldUser
						"1=Sim;2=Nao",;			 	//Cbox
						"1=Sim;2=Nao",;			 	//CboxSpa
						"1=Sim;2=Nao",;			 	//CBoxEng
						SX3->X3_PICTVAR,;				//PictVar
						""				,;				//When
						SX3->X3_INIBRW,;		  		//IniBrw
						SX3->X3_GRPSXG,;				//GrpSxg
						SX3->X3_FOLDER,;				//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf
	


	//////////////////////////////////////////////////
	// Campo: "DUX_BACRAT"							//
	//////////////////////////////////////////////////
	cOrdem	  := ""
	cOrdemOld := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DUX_BACRAT") )
		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DUX"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUX"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_PORTMS"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DUX_BACRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Base Calc.Rat.",;			//Titulo
						"Base Calc.Rat.",;			//Titulo SPA
						"Base Calc.Rat.",;			//Titulo ENG
						"Base Calc.Rat.",;			//Descricao
						"Base Calc.Rat.",;			//Descricao SPA
						"Base Calc.Rat.",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("123") .And. AT250Val()',; //Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//Cbox
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//CboxSpa
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DUX_CRIRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DUX_CRIRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DUX"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUX"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_PORTMS"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DUX_CRIRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Crit.Calc.Rat.",;			//Titulo
						"Crit.Calc.Rat.",;			//Titulo SPA
						"Crit.Calc.Rat.",;			//Titulo ENG
						"Criterio Calc.Rat.",;		//Descricao
						"Criterio Calc.Rat.",;		//Descricao SPA
						"Criterio Calc.Rat.",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("123456789") .And. AT250Val()',;	//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3",;	//Cbox
						"1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3",;	//CboxSpa
						"1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"AT250When()",;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DUX_PRORAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DUX_PRORAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DUX"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUX"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_PORTMS"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DUX_PRORAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Criterio Rat.",;			//Titulo
						"Criterio Rat.",;			//Titulo SPA
						"Criterio Rat.",;			//Titulo ENG
						"Criterio Rateio",;			//Descricao
						"Criterio Rateio",;			//Descricao SPA
						"Criterio Rateio",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("123456789")',;	//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//Cbox
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//CboxSpa
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"AT250When()",;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DUX_ADIDOC"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DUX_ADIDOC") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DUX"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUX"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_VALFIX"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DUX_ADIDOC",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						3,;							//Tamanho
						0,;							//Decimal
						"Taxa Adi.Doc",;			//Titulo
						"Taxa Adi.Doc",;			//Titulo SPA
						"Taxa Adi.Doc",;			//Titulo ENG
						"Taxa Adic.Por Docto",;		//Descricao
						"Taxa Adic.Por Docto",;		//Descricao SPA
						"Taxa Adic.Por Docto",;		//Descricao ENG
						"@E 999",;					//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						SX3->X3_RELACAO,;			//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						SX3->X3_CBOX,;				//Cbox
						SX3->X3_CBOXSPA,;			//CboxSpa
						SX3->X3_CBOXENG,;			//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf


	//////////////////////////////////////////////////
	// Campo: "DTP_RATEIO"							//
	//////////////////////////////////////////////////
	cOrdem	  := ""
	cOrdemOld := ""
	cX3Campo  := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_RATEIO") )
		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTP"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DVE_COMOBR"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_RATEIO",;				//Campo
						"C",;			  			//Tipo
						1,;		 					//Tamanho
						0,;							//Decimal
						"Rateio?",;					//Titulo
						"Rateio?",;					//Titulo SPA
						"Rateio?",;					//Titulo ENG
						"Rateio?",;					//Descricao
						"Rateio?",;					//Descricao SPA
						"Rateio?",;					//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("12")',;			//Valid
						SX3->X3_USADO,;				//Usado
						'"2"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						"",;		   				//Trigger
						"S",;		   				//Propri
						"S",;						//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						"",;						//VldUser
						SX3->X3_CBOX,;			 	//Cbox
						SX3->X3_CBOXSPA,;			//CboxSpa
						SX3->X3_CBOXENG,;			//CBoxEng
						"",;						//PictVar
						'TMSA170Whe("M->DTP_RATEIO")',;	//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",;						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_BACRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_BACRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_PORTMS"))
			Aadd(aSX3,{	"DTP",;					//Arquivo
						cOrdem,;						//Ordem
						"DTP_BACRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;				//Tamanho
						SX3->X3_DECIMAL,;				//Decimal
						"Base Calc.Rat.",;			//Titulo
						"Base Calc.Rat.",;			//Titulo SPA
						"Base Calc.Rat.",;			//Titulo ENG
						"Base Calc.Rat.",;			//Descricao
						"Base Calc.Rat.",;			//Descricao SPA
						"Base Calc.Rat.",;			//Descricao ENG
						SX3->X3_PICTURE,;				//Picture
						"Pertence('123')",; 			//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;					//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;				//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//Cbox
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//CboxSpa
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_CRIRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_CRIRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_PORTMS"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_CRIRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Crit.Calc.Rat.",;			//Titulo
						"Crit.Calc.Rat.",;			//Titulo SPA
						"Crit.Calc.Rat.",;			//Titulo ENG
						"Criterio Calc.Rat.",;		//Descricao
						"Criterio Calc.Rat.",;		//Descricao SPA
						"Criterio Calc.Rat.",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"Pertence('123456789')",; 						//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3",;	//Cbox
						"1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3",;	//CboxSpa
						"1=Nao Utiliza;2=Orig/Dest;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso M3;6=Maior Vlr.Merc;7=Maior Vol;8=Maior KM;9=Maior M3",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_PRORAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_PRORAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_PORTMS"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_PRORAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Criterio Rat.",;			//Titulo
						"Criterio Rat.",;			//Titulo SPA
						"Criterio Rat.",;			//Titulo ENG
						"Criterio Rateio",;			//Descricao
						"Criterio Rateio",;			//Descricao SPA
						"Criterio Rateio",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"Pertence('123456789')",; 						//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//Cbox
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//CboxSpa
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_ORIRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_ORIRAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_CDRORI"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_ORIRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Cod.Origem Rat.",;			//Titulo
						"Cod.Origem Rat.",;			//Titulo SPA
						"Cod.Origem Rat.",;			//Titulo ENG
						"Cod.Origem Rateio",;		//Descricao
						"Cod.Origem Rateio",;		//Descricao SPA
						"Cod.Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",; 						//Valid
						SX3->X3_USADO,;				//Usado
						"",;						//Relacao
						"DUY",;						//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"",; 						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",;						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_CALRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_CALRAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_CDRCAL"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_CALRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Cod.Calc. Rat.",;			//Titulo
						"Cod.Calc. Rat.",;			//Titulo SPA
						"Cod.Calc. Rat.",;			//Titulo ENG
						"Cod.Calc. Rateio",;		//Descricao
						"Cod.Calc. Rateio",;		//Descricao SPA
						"Cod.Calc. Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",; 						//Valid
						SX3->X3_USADO,;				//Usado
						SX3->X3_RELACAO,;			//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"",; 						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",;						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_TABRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_TABRAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_TABFRE"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_TABRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Tab.Frete Rat.",;			//Titulo
						"Tab.Frete Rat.",;			//Titulo SPA
						"Tab.Frete Rat.",;			//Titulo ENG
						"Tabela de Frete Rat.",;	//Descricao
						"Tabela de Frete Rat.",;	//Descricao SPA
						"Tabela de Frete Rat.",;	//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",; 						//Valid
						SX3->X3_USADO,;				//Usado
						"",; 						//Relacao
						"",; 						//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"",; 						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",; 						//Cbox
						"",; 						//CboxSpa
						"",; 						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",; 						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf


	//////////////////////////////////////////////////
	// Campo: "DTP_TIPRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_TIPRAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_TIPTAB"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_TIPRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Tp.Tab.Fre.Rat.",;			//Titulo
						"Tp.Tab.Fre.Rat.",;			//Titulo SPA
						"Tp.Tab.Fre.Rat.",;			//Titulo ENG
						"Tp.Tab.Fre.Rat.",;			//Descricao
						"Tp.Tab.Fre.Rat.",;			//Descricao SPA
						"Tp.Tab.Fre.Rat.",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",; 						//Valid
						SX3->X3_USADO,;				//Usado
						"",; 						//Relacao
						"",; 						//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"",; 						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",; 						//Cbox
						"",; 						//CboxSpa
						"",; 						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",; 						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_TBARAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_TBARAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_TABALT"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_TBARAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Tab.Alter.Rat.",;			//Titulo
						"Tab.Alter.Rat.",;			//Titulo SPA
						"Tab.Alter.Rat.",;			//Titulo ENG
						"Tabela Alternativa de Rat.",;	//Descricao
						"Tabela Alternativa de Rat.",;	//Descricao SPA
						"Tabela Alternativa de Rat.",;	//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",; 						//Valid
						SX3->X3_USADO,;				//Usado
						"",; 						//Relacao
						"",; 						//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"",; 						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",; 						//Cbox
						"",; 						//CboxSpa
						"",; 						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",; 						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTP_TPARAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTP_TPARAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTP"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTP"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUX_TIPALT"))
			Aadd(aSX3,{	"DTP",;						//Arquivo
						cOrdem,;					//Ordem
						"DTP_TPARAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Tp.Tab.Alt.Rat.",;			//Titulo
						"Tp.Tab.Alt.Rat.",;			//Titulo SPA
						"Tp.Tab.Alt.Rat.",;			//Titulo ENG
						"Tp.Tab.Alt.Rat.",;			//Descricao
						"Tp.Tab.Alt.Rat.",;			//Descricao SPA
						"Tp.Tab.Alt.Rat.",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",; 						//Valid
						SX3->X3_USADO,;				//Usado
						"",; 						//Relacao
						"",; 						//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"",; 						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",; 						//Cbox
						"",; 						//CboxSpa
						"",; 						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",; 						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						"",; 						//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf


	//////////////////////////////////////////////////
	// Campo: "DTC_ORIRAT"							//
	//////////////////////////////////////////////////
	cOrdem	  := ""
	cOrdemOld := ""
	cX3Campo  := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTC_ORIRAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTC"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_CDRORI"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DTC_ORIRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Cod.Origem Rat.",;			//Titulo
						"Cod.Origem Rat.",;			//Titulo SPA
						"Cod.Origem Rat.",;			//Titulo ENG
						"Cod.Origem Rateio",;		//Descricao
						"Cod.Origem Rateio",;		//Descricao SPA
						"Cod.Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"TMSA050Vld()",;			//Valid
						SX3->X3_USADO,;				//Usado
						"",;						//Relacao
						"DUY",;						//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"S",;						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"TMSA050WHE()",;			//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDTC,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTC_RORRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTC_RORRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTC"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_REGORI"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DTC_RORRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Desc.Origem Rat.",;		//Titulo
						"Desc.Origem Rat.",;		//Titulo SPA
						"Desc.Origem Rat.",;		//Titulo ENG
						"Desc.Origem Rateio",;		//Descricao
						"Desc.Origem Rateio",;		//Descricao SPA
						"Desc.Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_DESCRI"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						SX3->X3_CONTEXT,;			//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_DESCRI")',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDTC,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTC_UORRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTC_UORRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTC"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUY_EST"))
			Aadd(aSX3,{	"DTC",;						//Arquivo
						cOrdem,;					//Ordem
						"DTC_UORRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"UF Origem Rat.",;			//Titulo
						"UF Origem Rat.",;			//Titulo SPA
						"UF Origem Rat.",;			//Titulo ENG
						"UF Origem Rateio",;		//Descricao
						"UF Origem Rateio",;		//Descricao SPA
						"UF Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_EST"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"V",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_ORIRAT,"DUY_EST")',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDTC,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTC_CALRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTC_CALRAT") )
		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_NUMSOL"))
			cX3Campo := SX3->X3_RESERV
		EndIf

		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTC"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_CDRCAL"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DTC_CALRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Cod.Calc. Rat.",;			//Titulo
						"Cod.Calc. Rat.",;			//Titulo SPA
						"Cod.Calc. Rat.",;			//Titulo ENG
						"Cod.Calc. Rateio",;		//Descricao
						"Cod.Calc. Rateio",;		//Descricao SPA
						"Cod.Calc. Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"TMSA050Vld()",;			//Valid
						SX3->X3_USADO,;				//Usado
						SX3->X3_RELACAO,;			//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						cX3Campo,;					//Reserv
						SX3->X3_CHECK,;				//Check
						"S",;						//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"A",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"TMSA050WHE()",;			//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDTC,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTC_RCARAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTC_RCARAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTC"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_REGCAL"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DTC_RCARAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Desc.Calc. Rat.",;	  		//Titulo
						"Desc.Calc. Rat.",;	  		//Titulo SPA
						"Desc.Calc. Rat.",;	  		//Titulo ENG
						"Desc.Calc. Rateio",;		//Descricao
						"Desc.Calc. Rateio",;		//Descricao SPA
						"Desc.Calc. Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'TmsPesqRegiao("DTC_CALRAT","DTC_RCARAT")',;	//Valid
						SX3->X3_USADO,;				//Usado
						"Iif(Inclui,'',Posicione('DUY',1,xFilial('DUY')+DTC->DTC_CALRAT,'DUY_DESCRI'))",;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						SX3->X3_CONTEXT,;			//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						"Posicione('DUY',1,xFilial('DUY')+DTC->DTC_CALRAT,'DUY_DESCRI')",;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDTC,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DTC_UCARAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DTC_UCARAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DTC"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUY_EST"))
			Aadd(aSX3,{	"DTC",;						//Arquivo
						cOrdem,;					//Ordem
						"DTC_UCARAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"UF Calc. Rat.",;			//Titulo
						"UF Calc. Rat.",;			//Titulo SPA
						"UF Calc. Rat.",;			//Titulo ENG
						"UF Calc. Rateio",;			//Descricao
						"UF Calc. Rateio",;			//Descricao SPA
						"UF Calc. Rateio",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CALRAT,"DUY_EST"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"V",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						'Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CALRAT,"DUY_EST")',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDTC,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	/*
	//////////////////////////////////////////////////
	// Campo: "DT6_RATEIO"							//
	//////////////////////////////////////////////////
	cOrdem	  := ""
	cOrdemOld := ""

	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_RATEIO") )
		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DT6"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DT6_PRIPER"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DT6_RATEIO",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Rateio?",;					//Titulo
						"Rateio?",;					//Titulo SPA
						"Rateio?",;					//Titulo ENG
						"Documento Rateado?",;		//Descricao
						"Documento Rateado?",;		//Descricao SPA
						"Documento Rateado?",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						SX3->X3_RELACAO,;			//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						SX3->X3_CBOX,;				//Cbox
						SX3->X3_CBOXSPA,;			//CboxSpa
						SX3->X3_CBOXENG,;			//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_BACRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_BACRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DT6_BLQDOC"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DT6_BACRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Base Calc.Rat.",;			//Titulo
						"Base Calc.Rat.",;			//Titulo SPA
						"Base Calc.Rat.",;			//Titulo ENG
						"Base Calc.Rat.",;			//Descricao
						"Base Calc.Rat.",;			//Descricao SPA
						"Base Calc.Rat.",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("123")',;			//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//Cbox
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//CboxSpa
						"1=Nao Utiliza;2=Ponto a Ponto;3=Consolidado",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_CRIRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_CRIRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DT6_BLQDOC"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DT6_CRIRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Crit.Calc.Rat.",;			//Titulo
						"Crit.Calc.Rat.",;			//Titulo SPA
						"Crit.Calc.Rat.",;			//Titulo ENG
						"Criterio Calc.Rat.",;		//Descricao
						"Criterio Calc.Rat.",;		//Descricao SPA
						"Criterio Calc.Rat.",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("123456789")',;	//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Reg.Orig/Dest.;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso Cubado;6=Maior Vlr.Merc;7=Maior Qtd.Vol;8=Maior KM;9=Maior M3",;	//Cbox
						"1=Nao Utiliza;2=Reg.Orig/Dest.;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso Cubado;6=Maior Vlr.Merc;7=Maior Qtd.Vol;8=Maior KM;9=Maior M3",;	//CboxSpa
						"1=Nao Utiliza;2=Reg.Orig/Dest.;3=Maior Vlr.Comp;4=Maior Peso Real;5=Maior Peso Cubado;6=Maior Vlr.Merc;7=Maior Qtd.Vol;8=Maior KM;9=Maior M3",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_PRORAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_PRORAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DT6_BLQDOC"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DT6_PRORAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Criterio Rat.",;			//Titulo
						"Criterio Rat.",;			//Titulo SPA
						"Criterio Rat.",;			//Titulo ENG
						"Criterio Rateio",;			//Descricao
						"Criterio Rateio",;			//Descricao SPA
						"Criterio Rateio",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'Pertence("123456789")',;	//Valid
						SX3->X3_USADO,;				//Usado
						'"1"',;						//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//Cbox
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//CboxSpa
						"1=Nao Utiliza;2=Peso Real;3=Peso Cubado;4=M3;5=Volumes;6=Vlr.Merc;7=KM;8=Qtd.Doc.Cliente;9=Qtd.Doc.Transp",;	//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_ORIRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_ORIRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_CDRORI"))
			Aadd(aSX3,{	"DT6",;						//Arquivo
						cOrdem,;					//Ordem
						"DT6_ORIRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Cod.Origem Rat.",;			//Titulo
						"Cod.Origem Rat.",;			//Titulo SPA
						"Cod.Origem Rat.",;			//Titulo ENG
						"Cod.Origem Rateio",;		//Descricao
						"Cod.Origem Rateio",;		//Descricao SPA
						"Cod.Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",;						//Valid
						SX3->X3_USADO,;				//Usado
						"",;						//Relacao
						"",;						//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_RORRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_RORRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_REGORI"))
			Aadd(aSX3,{	"DT6",;						//Arquivo
						cOrdem,;					//Ordem
						"DT6_RORRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Desc.Origem Rat.",;		//Titulo
						"Desc.Origem Rat.",;		//Titulo SPA
						"Desc.Origem Rat.",;		//Titulo ENG
						"Desc.Origem Rateio",;		//Descricao
						"Desc.Origem Rateio",;		//Descricao SPA
						"Desc.Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",;						//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_ORIRAT,"DUY_DESCRI"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						SX3->X3_CONTEXT,;			//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_ORIRAT,"DUY_DESCRI"))',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_UORRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_UORRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUY_EST"))
			Aadd(aSX3,{	"DT6",;						//Arquivo
						cOrdem,;					//Ordem
						"DT6_UORRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"UF Origem Rat.",;			//Titulo
						"UF Origem Rat.",;			//Titulo SPA
						"UF Origem Rat.",;			//Titulo ENG
						"UF Origem Rateio",;		//Descricao
						"UF Origem Rateio",;		//Descricao SPA
						"UF Origem Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_ORIRAT,"DUY_EST"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"V",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_ORIRAT,"DUY_EST"))',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_CALRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_CALRAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_CDRCAL"))
			Aadd(aSX3,{	"DT6",;						//Arquivo
						cOrdem,;					//Ordem
						"DT6_CALRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Cod.Calc. Rat.",;			//Titulo
						"Cod.Calc. Rat.",;			//Titulo SPA
						"Cod.Calc. Rat.",;			//Titulo ENG
						"Cod.Calc. Rateio",;		//Descricao
						"Cod.Calc. Rateio",;		//Descricao SPA
						"Cod.Calc. Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						'ExistCpo("DUY",,1)',;		//Valid
						SX3->X3_USADO,;				//Usado
						SX3->X3_RELACAO,;			//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_RCARAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_RCARAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DTC_REGCAL"))
			Aadd(aSX3,{	"DT6",;						//Arquivo
						cOrdem,;					//Ordem
						"DT6_RCARAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"Desc.Calc. Rat.",;	  		//Titulo
						"Desc.Calc. Rat.",;	  		//Titulo SPA
						"Desc.Calc. Rat.",;	  		//Titulo ENG
						"Desc.Calc. Rateio",;		//Descricao
						"Desc.Calc. Rateio",;		//Descricao SPA
						"Desc.Calc. Rateio",;		//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						"",;						//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_CALRAT,"DUY_DESCRI"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						SX3->X3_CONTEXT,;			//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_CALRAT,"DUY_DESCRI"))',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf

	//////////////////////////////////////////////////
	// Campo: "DT6_UCARAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT6_UCARAT") )
		If Empty(cOrdemOld)
			// ULTIMO CAMPO DA TABELA DT3
			SX3->(DbSetOrder(1))
			SX3->(MsSeek("DT6"+"Z",.T.))
			SX3->(dbSkip(-1))
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
				cOrdemOld  := SX3->X3_ORDEM
			EndIf
		EndIf	

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DUY_EST"))
			Aadd(aSX3,{	"DT6",;						//Arquivo
						cOrdem,;					//Ordem
						"DT6_UCARAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						SX3->X3_TAMANHO,;			//Tamanho
						SX3->X3_DECIMAL,;			//Decimal
						"UF Calc. Rat.",;			//Titulo
						"UF Calc. Rat.",;			//Titulo SPA
						"UF Calc. Rat.",;			//Titulo ENG
						"UF Calc. Rateio",;			//Descricao
						"UF Calc. Rateio",;			//Descricao SPA
						"UF Calc. Rateio",;			//Descricao ENG
						SX3->X3_PICTURE,;			//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_CALRAT,"DUY_EST"))',;	//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						"V",;						//Visual
						"V",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSER,;			//VldUser
						"",;						//Cbox
						"",;						//CboxSpa
						"",;						//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						"",;						//When
						'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DT6->DT6_CALRAT,"DUY_EST"))',;	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						cAbaDT6,;					//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf
    */
    
	//////////////////////////////////////////////////
	// Campo: "DT8_PERRAT"							//
	//////////////////////////////////////////////////
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If SX3->( !MsSeek("DT8_PERRAT") )
		// ULTIMO CAMPO DA TABELA DT3
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DT8"+"Z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT8"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda o Ultima ordem

		SX3->(DbSetOrder(2))
		If SX3->( MsSeek("DT8_VALPAS"))
			Aadd(aSX3,{	SX3->X3_ARQUIVO,;			//Arquivo
						cOrdem,;					//Ordem
						"DT8_PERRAT",;				//Campo
						SX3->X3_TIPO,;				//Tipo
						6,;							//Tamanho
						2,;							//Decimal
						"% Rateio",;				//Titulo
						"% Rateio",;				//Titulo SPA
						"% Rateio",;				//Titulo ENG
						"% Rateio",;				//Descricao
						"% Rateio",;				//Descricao SPA
						"% Rateio",;				//Descricao ENG
						"@E 999.99",;				//Picture
						SX3->X3_VALID,;				//Valid
						SX3->X3_USADO,;				//Usado
						SX3->X3_RELACAO,;			//Relacao
						SX3->X3_F3,;				//F3
						SX3->X3_NIVEL,;				//Nivel
						SX3->X3_RESERV,;			//Reserv
						SX3->X3_CHECK,;				//Check
						SX3->X3_TRIGGER,;			//Trigger
						SX3->X3_PROPRI,;			//Propri
						SX3->X3_BROWSE,;			//Browse
						SX3->X3_VISUAL,;			//Visual
						"R",;						//Context
						SX3->X3_OBRIGAT,;		  	//Obrigat
						SX3->X3_VLDUSERT,;			//VldUser
						SX3->X3_CBOX,;			 	//Cbox
						SX3->X3_CBOXSPA,;			//CboxSpa
						SX3->X3_CBOXENG,;			//CBoxEng
						SX3->X3_PICTVAR,;			//PictVar
						SX3->X3_WHEN,;				//When
						SX3->X3_INIBRW,;		  	//IniBrw
						SX3->X3_GRPSXG,;			//GrpSxg
						SX3->X3_FOLDER,;			//Folder
						SX3->X3_PYME})				//Pyme
		EndIf
	EndIf
Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS165SXA ³ Autor  ³          A.S.M       ³ Data  ³ 17.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SXA                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS165SXA(cAbaDTC, cAbaDT6)
	Local aSXA := {}
	
	SXA->( DbSetOrder(1) )
	If SXA->( !DbSeek("DTC" + cAbaDTC) )
	
		aAdd( aSXA, { ;
			'DTC'			, ; //XA_ALIAS
			cAbaDTC			, ; //XA_ORDEM
			'Rateio'		, ; //XA_DESCRIC
			'Rateio'		, ; //XA_DESCSPA
			'Rateio'		, ; //XA_DESCENG
			'S'				} ) //XA_PROPRI
	EndIf
	
	SXA->( DbSetOrder(1) )
	If SXA->( !DbSeek("DT6" + cAbaDT6) )
	
		aAdd( aSXA, { ;
			'DT6'			, ; //XA_ALIAS
			cAbaDT6			, ; //XA_ORDEM
			'Rateio'		, ; //XA_DESCRIC
			'Rateio'		, ; //XA_DESCSPA
			'Rateio'		, ; //XA_DESCENG
			'S'				} ) //XA_PROPRI
	EndIf		
Return( aSXA )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS165SX7 ³ Autor  ³          A.S.M       ³ Data  ³ 21.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX7                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS165SX7()
	Local aSX7 := {}

	// Campo DTC_ORIRAT //
	aAdd( aSX7, { ;
		'DTC_ORIRAT'	  					, ; //X7_CAMPO
		'002'			  					, ; //X7_SEQUENC
		'DUY->DUY_DESCRI'	 				, ; //X7_REGRA
		'DTC_RORRAT'						, ; //X7_CDOMIN
		'P'									, ; //X7_TIPO
		'S'									, ; //X7_SEEK
		'DUY'			 					, ; //X7_ALIAS
		1				 					, ; //X7_ORDEM
		'xFilial("DUY")+M->DTC_ORIRAT'		, ; //X7_CHAVE
		'S'									, ; //X7_PROPRI
		'!Empty(M->DTC_ORIRAT)'				} ) //X7_CONDIC

	// Campo DTC_ORIRAT //
	aAdd( aSX7, { ;
		'DTC_ORIRAT'	  					, ; //X7_CAMPO
		'001'			  					, ; //X7_SEQUENC
		'DUY->DUY_EST'	 					, ; //X7_REGRA
		'DTC_UORRAT'						, ; //X7_CDOMIN
		'P'									, ; //X7_TIPO
		'S'									, ; //X7_SEEK
		'DUY'			 					, ; //X7_ALIAS
		1				 					, ; //X7_ORDEM
		'xFilial("DUY")+M->DTC_ORIRAT'		, ; //X7_CHAVE
		'S'									, ; //X7_PROPRI
		'!Empty(M->DTC_ORIRAT)'				} ) //X7_CONDIC

	// Campo DTC_CALRAT //
	aAdd( aSX7, { ;
		'DTC_CALRAT'	  					, ; //X7_CAMPO
		'002'			  					, ; //X7_SEQUENC
		'DUY->DUY_DESCRI'	 				, ; //X7_REGRA
		'DTC_RCARAT'						, ; //X7_CDOMIN
		'P'									, ; //X7_TIPO
		'S'									, ; //X7_SEEK
		'DUY'			 					, ; //X7_ALIAS
		1				 					, ; //X7_ORDEM
		'xFilial("DUY")+M->DTC_CALRAT'		, ; //X7_CHAVE
		'S'									, ; //X7_PROPRI
		'!Empty(M->DTC_CALRAT)'				} ) //X7_CONDIC

	// Campo DTC_CALRAT //
	aAdd( aSX7, { ;
		'DTC_CALRAT'	  					, ; //X7_CAMPO
		'001'			  					, ; //X7_SEQUENC
		'DUY->DUY_EST'	 					, ; //X7_REGRA
		'DTC_UCARAT'						, ; //X7_CDOMIN
		'P'									, ; //X7_TIPO
		'S'									, ; //X7_SEEK
		'DUY'			 					, ; //X7_ALIAS
		1				 					, ; //X7_ORDEM
		'xFilial("DUY")+M->DTC_CALRAT'		, ; //X7_CHAVE
		'S'									, ; //X7_PROPRI
		'!Empty(M->DTC_CALRAT)'				} ) //X7_CONDIC
		
		
	// Campo DVE_RATEIO //
	aAdd( aSX7, { ;
		'DVE_RATEIO'	  					, ; //X7_CAMPO
		'001'			  					, ; //X7_SEQUENC
		'Tmsa130Gat()'	 				, ; //X7_REGRA
		'DVE_DIZIMA'						, ; //X7_CDOMIN
		'P'									, ; //X7_TIPO
		'N'									, ; //X7_SEEK
		''				 					, ; //X7_ALIAS
		0				 					, ; //X7_ORDEM
		''									, ; //X7_CHAVE
		'S'									, ; //X7_PROPRI
		''									} ) //X7_CONDIC
		
Return aClone( aSX7 )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS165SX1 ³ Autor  ³          A.S.M       ³ Data  ³ 30.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX1                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS165SX1()
	Local aArea 	:= GetArea()
	Local cPerg		:= Padr("TMA200A",Len(SX1->X1_GRUPO))
	Local aAreaDic := SX1->( GetArea() )
	Local aEstrut  := {}
	Local aStruDic := SX1->( dbStruct() )
	Local aDados   := {}
	Local nI       := 0
	Local nJ       := 0	

	aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
	             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
	             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
	             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
	             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
	             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
	             "X1_IDFIL"   }
	
	SX1->(DbSetOrder(1))

	If !SX1->(MsSeek( cPerg + StrZero(7, Len(SX1->X1_ORDEM)) ))
		aAdd( aDados, {	cPerg,				StrZero(7, Len(SX1->X1_ORDEM)),	'Lote de Rateio?',	'Lote de Rateio?',;
						'Lote de Rateio?',	"mv_ch7",						'C',				1,;
						0,					0,								'C',				'',;
						"mv_par07",			'Sim',							'',					'',;
						'',					'',								'Não',				'',;
						'',					'',								'',					'',;
						'',					'',								'',					'',;
						'',					'',								'',					'',;
						'',					'',								'',					'',;
						'',					'',								'N',				'',;
						'',					'',								''} )

		//
		// Atualizando dicionário
		//
		dbSelectArea( "SX1" )
		SX1->( dbSetOrder( 1 ) )
		
		For nI := 1 To Len( aDados )
			If !SX1->( dbSeek( cPerg + StrZero(7, Len(SX1->X1_ORDEM)) ) )
				RecLock( "SX1", .T. )
				For nJ := 1 To Len( aDados[nI] )
					If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
						SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
					EndIf
				Next nJ
				MsUnLock()
			EndIf
		Next nI

	EndIf
		
	RestArea( aAreaDic )
	RestArea( aArea )
Return Nil



Static Function AjustaHlp()
	//-- Estrutura para aHelp e aSolucao:
	//-- Elemento 1 = Portugues
	//-- Elemento 2 = Ingles
	//-- Elemento 3 = Espanhol
	Local aHelp    := {}
	Local aHlpPor := {}
	Local aHlpEng := {}
	Local aHlpSpa := {}
	
	//-- Help's:
	aHelp := {}
	AAdd( aHelp,{"Obrigatorio o informe da Origem e ", "Destino de Rateio !", ""})
	AAdd( aHelp,{"Obrigatorio o informe da Origem e ", "Destino de Rateio !", ""})
	AAdd( aHelp,{"Obrigatorio o informe da Origem e ", "Destino de Rateio !", ""})
	PutHelp( "PTMSA05095", aHelp[1], aHelp[2], aHelp[3], .F. )
	
	
	aHelp := {}
	AAdd( aHelp,{"Informe Permido Apenas para ", "Rateios Consolidados !", ""})
	AAdd( aHelp,{"Informe Permido Apenas para ", "Rateios Consolidados !", ""})
	AAdd( aHelp,{"Informe Permido Apenas para ", "Rateios Consolidados !", ""})
	PutHelp( "PTMSA05096", aHelp[1], aHelp[2], aHelp[3], .F. )
	
	aHelp := {}
	AAdd( aHelp,{"Nao é Possivel Pre-Visualizacao de ", "Calculos com base em Rateio !", ""})
	AAdd( aHelp,{"Nao é Possivel Pre-Visualizacao de ", "Calculos com base em Rateio !", ""})
	AAdd( aHelp,{"Nao é Possivel Pre-Visualizacao de ", "Calculos com base em Rateio !", ""})
	PutHelp( "PTMSA05097", aHelp[1], aHelp[2], aHelp[3], .F. )
	
	aHelp := {}
	AAdd( aHelp,{"Item não pertence ao Conjunto de ", "Agrupamento já Selecionado !", ""})
	AAdd( aHelp,{"Item não pertence ao Conjunto de ", "Agrupamento já Selecionado !", ""})
	AAdd( aHelp,{"Item não pertence ao Conjunto de ", "Agrupamento já Selecionado !", ""})
	PutHelp( "PTMSA200A01", aHelp[1], aHelp[2], aHelp[3], .F. )
	
	aHelp := {}
	AAdd( aHelp,{"Componentes 'Obrigatorio' que","utilizam Rateio, devem ser configurados","como 'Calcula Dizima' igual a SIM.'"} )
	AAdd( aHelp,{"Componentes 'Obrigatorio' que","utilizam Rateio, devem ser configurados","como 'Calcula Dizima' igual a SIM.'"} )
	AAdd( aHelp,{"Componentes 'Obrigatorio' que","utilizam Rateio, devem ser configurados","como 'Calcula Dizima' igual a SIM.'"} )
	PutHelp( "PTMSA13010", aHelp[1], aHelp[2], aHelp[3], .T. )
	  
	aHelp := {}
	AAdd( aHelp,{"O campo 'Calcula Dizima' deve ser","configurado como 'SIM' somente para","componentes que utilizam Rateio." } )
	AAdd( aHelp,{"O campo 'Calcula Dizima' deve ser","configurado como 'SIM' somente para","componentes que utilizam Rateio." } )
	AAdd( aHelp,{"O campo 'Calcula Dizima' deve ser","configurado como 'SIM' somente para","componentes que utilizam Rateio." } )
	PutHelp( "PTMSA13011", aHelp[1], aHelp[2], aHelp[3], .T. )
		
	//--- Help de Campos
	aHlpPor := {}
    aAdd( aHlpPor, 'Entende-se como sendo “Base Calc.Rat.”') 
    aAdd( aHlpPor, 'a configuração que indicará ao SIGATMS') 
    aAdd( aHlpPor, 'como deverá ser obtida a Base de')
    aAdd( aHlpPor, 'Cálculo para Rateio, onde:')
    aAdd( aHlpPor, '* Não Utiliza: Indica ao sistema que ')
    aAdd( aHlpPor, 'para o Serviço em questão não há ')
    aAdd( aHlpPor, 'utilização de Rateio no Cálculo de ')
    aAdd( aHlpPor, 'Frete a Receber.') 
    aAdd( aHlpPor, 'Quando informar essa opção, todas as')
    aAdd( aHlpPor, 'outras posteriores, Criterio Calc.Rat')
    aAdd( aHlpPor, 'e Criterio Rateio serão configuradas')
    aAdd( aHlpPor, 'automaticamente como “Não Utiliza”.')

    aAdd( aHlpPor, '* Ponto a Ponto: Indica ao sistema que')
    aAdd( aHlpPor, 'para o Serviço em questão a Base de ')
    aAdd( aHlpPor, 'Cálculo de Rateio deverá ser obtida')
    aAdd( aHlpPor, 'respeitando o Ponto a Ponto (Origem ')
    aAdd( aHlpPor, 'e Destino) de cada um dos documentos')
    aAdd( aHlpPor, 'de cliente digitados.')

    aAdd( aHlpPor, '* Consolidado: Indica ao sistema que')
    aAdd( aHlpPor, 'para o Serviço em questão a Base de')
    aAdd( aHlpPor, 'Cálculo de Rateio deverá ser obtida')
    aAdd( aHlpPor, 'respeitando um único Ponto a Ponto')
    aAdd( aHlpPor, '(Origem e Destino) indiferente dos')
    aAdd( aHlpPor, 'trechos informados em cada um dos')
    aAdd( aHlpPor, 'documentos de cliente digitados.')
    PutHelp( "PDUX_BACRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )

	aHlpPor := {}
    aAdd( aHlpPor, 'Entende-se como sendo')
    aAdd( aHlpPor, '“Criterio Calc.Rat” a')
    aAdd( aHlpPor, 'configuração que indicará ao SIGATMS')
    aAdd( aHlpPor, 'como será definido o Criterio de')
    aAdd( aHlpPor, 'Cálculo para Base do Rateio, onde:')
    aAdd( aHlpPor, '* Não Utiliza: Indica ao sistema que')
    aAdd( aHlpPor, 'para o Serviço em questão não há')
    aAdd( aHlpPor, 'utilização de Rateio no Cálculo de')
    aAdd( aHlpPor, 'Frete a Receber.')
    aAdd( aHlpPor, '* Orig/Dest: Indica ao sistema que')
    aAdd( aHlpPor, 'para o Serviço em questão o Criterio')
    aAdd( aHlpPor, 'de Cálculo para Base de Rateio deverá')
    aAdd( aHlpPor, 'ser obtido respeitando o Ponto a Ponto')
    aAdd( aHlpPor, 'informado onde:')
    aAdd( aHlpPor, '* Sendo “Base Calc.Rat.” igual a')
    aAdd( aHlpPor, '“Ponto a Ponto”, o sistema efetuará o') 
    aAdd( aHlpPor, 'cálculo de cada um dos Documentos')
    aAdd( aHlpPor, 'digitados considerando o Ponto a Ponto')
    aAdd( aHlpPor, 'informado no ato da digitação do')
    aAdd( aHlpPor, 'Primeiro documento do Cliente do Lote')
    aAdd( aHlpPor, 'de Recebimento em questão, porém')
    aAdd( aHlpPor, 'utilizando a base de cálculo (peso,')
    aAdd( aHlpPor, 'volume, pesoM3,  valor de mercadoria,')
    aAdd( aHlpPor, 'M3, KM) de cada um dos documentos')
    aAdd( aHlpPor, 'do Cliente.')
    aAdd( aHlpPor, '* Sendo “Base Calc.Rat.” igual a') 
    aAdd( aHlpPor, '“Consolidado”, o sistema efetuará o')
    aAdd( aHlpPor, 'cálculo considerando o Ponto a Ponto')
    aAdd( aHlpPor, 'informado no ato da digitação do')
    aAdd( aHlpPor, 'Primeiro documento do Cliente do')
    aAdd( aHlpPor, 'Lote de Recebimento em questão')
    aAdd( aHlpPor, 'utilizando a soma da base de cálculo')
    aAdd( aHlpPor, '(peso, volume, pesoM3,  valor de')
    aAdd( aHlpPor, 'mercadoria, M3, KM) de todos os')
    aAdd( aHlpPor, 'documentos do Cliente do') 
    aAdd( aHlpPor, 'Lote de Recebimento em questão.')
    aAdd( aHlpPor, '* Maior Vlr.Comp: Indica ao sistema')
    aAdd( aHlpPor, 'que para o Serviço em questão o')
    aAdd( aHlpPor, 'Criterio de Cálculo para Base de')
    aAdd( aHlpPor, 'Rateio deverá ser obtido do Componente')
    aAdd( aHlpPor, 'de Frete de Maior valor (R$);')
    aAdd( aHlpPor, '* O sistema estará analisando todos os')
    aAdd( aHlpPor, 'componentes que encontram-se')
    aAdd( aHlpPor, 'configurados como sendo de Rateio e')
    aAdd( aHlpPor, 'estará obtendo cada Componente de')
    aAdd( aHlpPor, 'maior Valor de Frete (R$) dentre')
    aAdd( aHlpPor, 'todos dos Documentos de Transportes')
    aAdd( aHlpPor, 'a serem gerados')
    aAdd( aHlpPor, '* Maior Peso Real / Maior Peso M3 /')
    aAdd( aHlpPor, 'Maior, Vlr.Merc/ Maior Vol /Maior KM /')
    aAdd( aHlpPor, 'Maior M3: Todas as configurações')
    aAdd( aHlpPor, 'baseadas no “Maior”, indica ao sistema')
    aAdd( aHlpPor, 'que para o Serviço em questão o Criterio')
    aAdd( aHlpPor, 'de Cálculo para Base de Rateio deverá')
    aAdd( aHlpPor, 'ser obtido do Documento de Transporte')
    aAdd( aHlpPor, 'a ser gerado com a Maior Base,') 
    aAdd( aHlpPor, 'de acordo com a configuração')
    aAdd( aHlpPor, '* Sendo “Base Calc.Rat.” igual a') 
    aAdd( aHlpPor, '“Consolidado” e selecionada a')
    aAdd( aHlpPor, 'configuração baseada no “Maior”, o')
    aAdd( aHlpPor, 'sistema calculará os Documentos do')
    aAdd( aHlpPor, 'Cliente considerando seu respectivo')
    aAdd( aHlpPor, 'trecho (origem / destino), porém')
    aAdd( aHlpPor, 'utilizando a base de cálculo (peso,') 
    aAdd( aHlpPor, 'volume, pesoM3,  valor de mercadoria,') 
    aAdd( aHlpPor, 'M3, KM) será a soma total de todos os')
    aAdd( aHlpPor, 'documentos do Cliente do Lote de')
    aAdd( aHlpPor, 'Recebimento em questão.')
    aAdd( aHlpPor, 'Exemplo: Existindo 4 NFS de 10 KGs,')
    aAdd( aHlpPor, 'cada NF será calculada pela ORIGEM e')
    aAdd( aHlpPor, 'DESTINO individualmente mas com')
    aAdd( aHlpPor, '40 KG.')
    aAdd( aHlpPor, '* Nesse exemplo, sendo o')
    aAdd( aHlpPor, '“Base Calc.Rat.” igual a')
    aAdd( aHlpPor, '“Ponto a Ponto”, as Notas Fiscais') 
    aAdd( aHlpPor, 'seriam calculadas considerando') 
    aAdd( aHlpPor, '10 KG.')

    PutHelp( "PDUX_CRIRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
    
	aHlpPor := {}
	aAdd( aHlpPor, 'Entende-se como sendo “Criterio Rateio”') 
	aAdd( aHlpPor, 'a configuração que indicará ao SIGATMS') 
	aAdd( aHlpPor, 'como será calculado o proporcionamento') 
	aAdd( aHlpPor, '(rateio) do valor base para cada um dos') 
	aAdd( aHlpPor, 'Componentes de Frete configurados como') 
	aAdd( aHlpPor, 'sendo de Rateio onde:')

    aAdd( aHlpPor, '* Não Utiliza: Indica ao sistema que')
    aAdd( aHlpPor, 'para o Serviço em questão não há')
    aAdd( aHlpPor, 'utilização de Rateio no Cálculo de')
    aAdd( aHlpPor, 'Frete a Receber.')

    aAdd( aHlpPor, '* Qtd.Doc.Cliente: Será proporcionado')
    aAdd( aHlpPor, 'pela quantidade de Documentos do Cliente')
    aAdd( aHlpPor, '(NF) contidas em cada um dos Documentos')
    aAdd( aHlpPor, 'de Transporte.')

   	aAdd( aHlpPor, '* Qtd.Doc.Transp: O valor base será')
   	aAdd( aHlpPor, 'dividido pela quantidade de Documentos')
   	aAdd( aHlpPor, 'de Transporte a serem gerados. ')
   	aAdd( aHlpPor, 'Exemplo: Valor Base para')
   	aAdd( aHlpPor, 'Rateio: R$ 300,00 / Quantidade de')
   	aAdd( aHlpPor, 'Documentos de Transportes: 3 / ')
   	aAdd( aHlpPor, 'Valor do Componente Rateado: R$ 100,00')

   	aAdd( aHlpPor, '* Peso Real /Peso Cubado /M3 /Volumes /') 
   	aAdd( aHlpPor, 'Vlr.Merc /KM. Será proporcionado pelo')
   	aAdd( aHlpPor, 'total da referida configuração de cada')
   	aAdd( aHlpPor, 'um dos Documentos de Transporte.')
  	PutHelp( "PDUX_PRORAT", aHlpPor, aHlpEng, aHlpSpa, .T. )     
  	
  	aHlpPor := {}   
  	aAdd( aHlpPor, 'Indica que o SIGATMS devera efetuar a') 
  	aAdd( aHlpPor, 'cobrança da Taxa Adicional por') 
  	aAdd( aHlpPor, 'Documento de Transporte, onde o campo')
  	aAdd( aHlpPor, '“Taxa Adi.Doc” contendo um valor:')

    aAdd( aHlpPor, '* Igual a Zero: Não será cobrada a')
    aAdd( aHlpPor, 'Taxa Adicional por Documento de') 
    aAdd( aHlpPor, 'Transporte mesmo estando o') 
    aAdd( aHlpPor, 'componente configurado com TAXA')
    aAdd( aHlpPor, 'ADICIONAL igual a SIM;')

	aAdd( aHlpPor, '* Maior que Zero: Cobrará a Taxa')
	aAdd( aHlpPor, 'Adicional por Docto de Transporte.')
	aAdd( aHlpPor, 'O valor informado no campo')
	aAdd( aHlpPor, '“Taxa Adi.Doc” do Serviço do Contrato')
	aAdd( aHlpPor, 'Comercial indicará a partir de qual')
	aAdd( aHlpPor, 'Documento de Transporte gerado')
	aAdd( aHlpPor, 'será aplicada a cobrança,') 
	aAdd( aHlpPor, 'considerando a quantidade informada,') 
	aAdd( aHlpPor, 'Exemplo: Estando seu valor igual a 2') 
	aAdd( aHlpPor, 'e sendo executado um cálculo de Frete')
	aAdd( aHlpPor, 'que resultará em 3 Documentos de') 
	aAdd( aHlpPor, 'Transportes, a cobrança será aplicada') 
	aAdd( aHlpPor, 'no Segundo e Terceiro Documento de') 
	aAdd( aHlpPor, 'Transporte gerado. ')                                      
  	PutHelp( "PDUX_ADIDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )   
  	
	aHlpPor := {}   
  	aAdd( aHlpPor, 'Componente de Frete deve ou nao ser')
  	aAdd( aHlpPor, 'utilizado em processo de Rateio?')     
  	PutHelp( "PDVE_RATEIO", aHlpPor, aHlpEng, aHlpSpa, .T. )   
  	
  	aHlpPor := {}
  	aAdd( aHlpPor, 'Lote refere-se a processo de Rateio?') 
  	aAdd( aHlpPor, 'Sendo, serão aplicadas as regras de')
  	aAdd( aHlpPor, 'Rateio a todos os documentos vinculados')
  	aAdd( aHlpPor, 'ao referido Lote.')        
	PutHelp( "PDTP_RATEIO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}        
	aAdd( aHlpPor, 'Base de Calculo para Rateio, definido') 
	aAdd( aHlpPor, 'pelo Serviço da Primeira Nota Fiscal')
	aAdd( aHlpPor, 'lançada para o referido Lote.')    
	PutHelp( "PDTP_BACRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )  
	
	aHlpPor := {} 
	aAdd( aHlpPor, 'Criterio para Calculo para Rateio,') 
	aAdd( aHlpPor, 'definido pelo Serviço da Primeira')
	aAdd( aHlpPor, 'Nota Fiscal lançada para o referido') 
	aAdd( aHlpPor, 'Lote.')    
	PutHelp( "PDTP_CRIRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )    
	
	aHlpPor := {} 
	aAdd( aHlpPor, 'Criterio para Calculo para Rateio,') 
	aAdd( aHlpPor, 'definido pelo Serviço da Primeira')
	aAdd( aHlpPor, 'Nota Fiscal lançada para o referido') 
	aAdd( aHlpPor, 'Lote.')    
	PutHelp( "PDTP_PRORAT", aHlpPor, aHlpEng, aHlpSpa, .T. )   
	
	aHlpPor := {} 
	aAdd( aHlpPor, 'Codigo da Região de Origem para') 
	aAdd( aHlpPor, 'Rateio, definido pelo Serviço da') 
	aAdd( aHlpPor, 'Primeira Nota Fiscal lançada para o ') 
	aAdd( aHlpPor, 'referido Lote.')  
	PutHelp( "PDTP_ORIRAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {} 
	aAdd( aHlpPor, 'Codigo da Região de Calculo/Destino ')
	aAdd( aHlpPor, 'para Rateio, definido pelo Serviço da ') 
	aAdd( aHlpPor, 'Primeira Nota Fiscal lançada para o  ')
	aAdd( aHlpPor, 'referido Lote. ')    
	PutHelp( "PDTP_CALRAT", aHlpPor, aHlpEng, aHlpSpa, .T. ) 
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Tabela de Frete utilizado no Rateio,') 
	aAdd( aHlpPor, 'definido pelo Serviço da Primeira ') 
	aAdd( aHlpPor, 'Nota Fiscal lançada para o referido') 
	aAdd( aHlpPor, 'Lote. ')  
	PutHelp( "PDTP_TABRAT", aHlpPor, aHlpEng, aHlpSpa, .T. ) 
	                  
	aHlpPor := {} 
	aAdd( aHlpPor, 'Tipo da Tabela de Frete utilizado no')
	aAdd( aHlpPor, 'Rateio, definido pelo Serviço da') 
	aAdd( aHlpPor, 'Primeira Nota Fiscal lançada para o')
	aAdd( aHlpPor, 'referido Lote. ')  
	PutHelp( "PDTP_TIPRAT", aHlpPor, aHlpEng, aHlpSpa, .T. ) 
	                     
	aHlpPor := {}  
	aAdd( aHlpPor, 'Tabela de Frete Alternativa utilizada')
	aAdd( aHlpPor, 'no Rateio, definido pelo Serviço da') 
	aAdd( aHlpPor, 'Primeira Nota Fiscal lançada para o ')
	aAdd( aHlpPor, 'referido Lote. ') 
	PutHelp( "PDTP_TBARAT", aHlpPor, aHlpEng, aHlpSpa, .T. ) 
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Tipo de Tabela de Frete Alternativa')
	aAdd( aHlpPor, 'utilizada no Rateio, definido pelo') 
	aAdd( aHlpPor, 'Serviço da Primeira Nota Fiscal ')
	aAdd( aHlpPor, 'lançada para o referido Lote. ') 
	PutHelp( "PDTP_TPARAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Taxa de Cobrança Adicional por')
	aAdd( aHlpPor, 'Documento de Transporte gerado.') 
	PutHelp( "PDT3_TXADIC", aHlpPor, aHlpEng, aHlpSpa, .T. ) 
	 
	
	aHlpPor := {}
	aAdd( aHlpPor, 'Indica se para o componente de frete')
	aAdd( aHlpPor, 'deve ou não arredondar centavos do')
	aAdd( aHlpPor, 'Frete originados de cálculos de')
	aAdd( aHlpPor, 'Rateio resultante em dizima.')
	aAdd( aHlpPor, 'Exemplo: Valor do componente')
	aAdd( aHlpPor, 'rateado: R$ 0,0029')
	aAdd( aHlpPor, 'SIM: O valor do componente ficará')
	aAdd( aHlpPor, 'R$ 0,01 e o Percentual de Rateio')
	aAdd( aHlpPor, '0%.') 
	aAdd( aHlpPor, 'Neste caso a diferença deste valor')
	aAdd( aHlpPor, 'será subtraído do documento')
	aAdd( aHlpPor, '(anterior ou posterior) rateado.')
   	aAdd( aHlpPor, 'NAO: O valor do componente ficará')
   	aAdd( aHlpPor, 'zerado.')
	PutHelp( "PDVE_DIZIMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
Return


