
#Include 'Protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R191 ³Autor  ³ Felipe Barbieri       ³Data  ³ 30.04.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  -  CT-e - Inclusão de Redespacho IntermediárioÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R191()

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
	
	aRet[3] := TMS191SX3()	
	aRet[5] := TMS191SX7()
    
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³TMS11R190Des ³  Autor ³ Felipe Barbieri    ³Data  ³ 10.04.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R191Des()
	Local aRet    := {}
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
	SX3->(DbSetOrder(1)) //X3_CAMPO
	SX3->(dbSeek("DTC"))

	AAdd( aRet, 'TMS11R191' )
	AAdd( aRet, 'CT-e - Inclusão de Redespacho Intermediário')
	AAdd( aRet, Empty(Posicione('SX3', 2, 'DTC_TIPNFC', 'X3_CBOX'))) 	
	AAdd( aRet, 'TRNUNT' )
	AAdd( aRet, '' )
	
Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS191SX3 ³ Autor ³ Felipe Barbieri       ³Data  ³ 30.04.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS191SX3()

	Local aSX3      := {}
	Local aPropCpos := {}
	Local cOrdem    := ""
	Local cOrdemDT  := ""
	Local cCampoAlt := ""
	Local cOrdemOld := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	SX3->(DbSetOrder(2))

	AAdd( aPropCpos, {'FILIAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
	AAdd( aPropCpos, {'VIRTUAL'} )
	AAdd( aPropCpos, {'NORMAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
	If SX3->( MsSeek( "DT6_FILIAL" ) )
		AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
	If SX3->( MsSeek( "DTC_LOTNFC" ) )
		AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
	If SX3->( MsSeek( "DTY_NOMFOR" ) )
		AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
	If SX3->( MsSeek( "DT3_ATALHO" ) )
		AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
	If SX3->( MsSeek( "DT3_SERMAN" ) )
		AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	
	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DTC_DESTIP")) .And. SX3->(DbSeek("DTC_TIPNFC"))
		cOrdemDT  := SX3->X3_ORDEM
		cOrdemDT := Val(RetAsc(cOrdemDT,2,.F.)) + 1
		cOrdemDT := RetAsc(Str(cOrdemDT),2,.T.) //Guardar a ordem do DESTIP
		
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTC"+cOrdemDT,.T.))
		cCampoAlt := SX3->X3_CAMPO
	EndIf 
	
	If !Empty(cCampoAlt)
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DTC"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		
		SX3->(DbSetOrder(2))
		SX3->(MsSeek(cCampoAlt)) 
		RecLock("SX3",.F.)
		SX3->X3_ORDEM 	:= cOrdemOld
		MsUnLock()	 
	EndIf	
	
If	SX3->(!DbSeek("DTC_DESTIP"))
	Aadd(aSX3,{	"DTC",;		//Arquivo
		cOrdemDT,;						//Ordem
		"DTC_DESTIP",;				//Campo
		"C",;							//Tipo
		60,;						   //Tamanho
		0,;					   	 	   //Decimal
		"Desc.Tipo NF",;	    	//Titulo
		"",;	    	           	//Titulo SPA
		"",;          				//Titulo ENG
		"Descr. Tipo NF Cliente",;	    //Descricao
		"",;		                  //Descricao SPA
		"",;	                     //Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		'TmsValField("M->DTC_TIPNFC",.F.,"DTC_DESTIP")',; //RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"S",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"V",;							//VISUAL
		"V",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
EndIf
		
DbSelectArea("SX3")
dbSetOrder(2)

If SX3->(MsSeek("DTC_TIPNFC")) 
	RecLock("SX3",.F.)
	SX3->X3_VALID  	:= "PERTENCE('0123456789')"                                                                                                           
	SX3->X3_F3 	 	:= "DLC"
	SX3->X3_CBOXSPA	:= ''
	SX3->X3_CBOXENG	:= ''
	SX3->X3_CBOX 		:= ''
	SX3->X3_TRIGGER 	:= 'S'
	MsUnLock()	 
EndIf	


	//Tabela DV1
	cCampoAlt := ""
	cOrdemDT  := ""
	cOrdemOld := ""
	 
	SX3->(DbSetOrder(2))
	If	SX3->(!DbSeek("DV1_DESTIP")) .And.  SX3->(DbSeek("DV1_TIPNFC"))  
		cOrdemDT  := SX3->X3_ORDEM
		cOrdemDT := Val(RetAsc(cOrdemDT,2,.F.)) + 1
		cOrdemDT := RetAsc(Str(cOrdemDT),2,.T.) //Guardar a ordem do DESTIP
		
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DV1"+cOrdemDT,.T.))
		cCampoAlt := SX3->X3_CAMPO
	EndIf 
	
	If !Empty(cCampoAlt)
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DV1"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DV1"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		
		SX3->(DbSetOrder(2))
		SX3->(MsSeek(cCampoAlt)) 
		RecLock("SX3",.F.)
		SX3->X3_ORDEM 	:= cOrdemOld
		MsUnLock()	 
	EndIf	
	
If	SX3->(!DbSeek("DV1_DESTIP"))
	Aadd(aSX3,{	"DV1",;		//Arquivo
		cOrdemDT,;						//Ordem
		"DV1_DESTIP",;				//Campo
		"C",;							//Tipo
		60,;						   //Tamanho
		0,;					   	 	   //Decimal
		"Desc.Tipo NF",;	    	//Titulo
		"",;	    	           	//Titulo SPA
		"",;          				//Titulo ENG
		"Descr. Tipo NF Cliente",;	    //Descricao
		"",;		                  //Descricao SPA
		"",;	                     //Descricao ENG
		"@!",;							//Picture
		"",;							//VALID
		aPropCpos[4][2][1],;			//USADO
		'If(!Inclui, TmsValField("M->DV1_TIPNFC",.F.,"DV1_DESTIP"),"")',; 							//RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"S",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"V",;							//VISUAL
		"V",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"",;							//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
EndIf
		
DbSelectArea("SX3")
dbSetOrder(2)

If SX3->(MsSeek("DV1_TIPNFC")) 
	RecLock("SX3",.F.)
	SX3->X3_VALID  	:= "PERTENCE('0123456789')"                                                                                                           
	SX3->X3_F3 	 	:= "DLC"
	SX3->X3_CBOXSPA	:= ''
	SX3->X3_CBOXENG	:= ''
	SX3->X3_CBOX 		:= ''
	SX3->X3_TRIGGER 	:= 'S'
	MsUnLock()	 
EndIf	

Return(aSX3)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS191SX7 Autor ³ Felipe Barbieri     º Data ³  30.04.2015 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS191SX7()
Local aSX7      := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("DV1_TIPNFC"))
	Aadd(aSX7,{	;
		'DV1_TIPNFC'													, ; //X7_CAMPO
		'002'															, ; //X7_SEQUENC
		'TmsValField("M->DV1_TIPNFC",.F.,"DV1_DESTIP")'			, ; //X7_REGRA
		'DV1_DESTIP'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'N'																, ; //X7_SEEK
		''																, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		''																, ; //X7_CHAVE
		''																, ; //X7_PROPRI
		''								} ) //X7_CONDIC
EndIf

If SX7->(!dbSeek("DTC_TIPNFC"))
	Aadd(aSX7,{	;
		'DTC_TIPNFC'													, ; //X7_CAMPO
		'002'															, ; //X7_SEQUENC
		'TmsValField("M->DTC_TIPNFC",.F.,"DTC_DESTIP")'			, ; //X7_REGRA
		'DTC_DESTIP'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'N'																, ; //X7_SEEK
		''																, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		''																, ; //X7_CHAVE
		''																, ; //X7_PROPRI
		''								} ) //X7_CONDIC
EndIf


Return aClone( aSX7 )