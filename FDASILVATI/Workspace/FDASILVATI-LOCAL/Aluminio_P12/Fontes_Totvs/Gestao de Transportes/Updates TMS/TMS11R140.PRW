#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R140 ³Autor  ³ Vicco                 ³Data  ³ 28.10.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ campo Descricao (DTL_DESCRI) - Config Tabela de Frete      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R140()

Local aRet := {{},{},{},{},{},{},{}}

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

TMS11R140Des()

aRet[3] := TMS140SX3()
aRet[7] := TMS140SXB()

TMSAtuHlp()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS140SX3 ³ Autor ³ Vicco                 ³Data  ³ 28.10.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS140SX3()

Local aSX3      := {}
Local aPropCpos := {}
Local cOrdem    := ""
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
If SX3->( MsSeek( "DT3_DESCRI" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

If	SX3->(!DbSeek("DTL_DESCRI"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DTL"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTL"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	Aadd(aSX3,{	"DTL",;							//Arquivo
				cOrdem,;						//Ordem
				"DTL_DESCRI",;					//Campo
				"C",;							//Tipo
				50,;							//Tamanho
				0,;					   	 		//Decimal
				"Descricao",;			 		//Titulo
				"Descripcion",;			 		//Titulo SPA
				"Description",;					//Titulo ENG
				"Descricao Tabela de Frete",;	//Descricao
				"Descripcion Tabla Flete",;		//Descricao SPA
				"Freight Table Description",;	//Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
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

If	SX3->(!DbSeek("DT0_DESTAB"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DT0"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT0"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	Aadd(aSX3,{	"DT0",;							//Arquivo
				cOrdem,;						//Ordem
				"DT0_DESTAB",;					//Campo
				"C",;							//Tipo
				50,;							//Tamanho
				0,;					   	 		//Decimal
				"Descricao",;			 		//Titulo
				"",;					 		//Titulo SPA
				"",;					 		//Titulo ENG
				"Descricao Tabela de Frete",;  //Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"IIF(Inclui,'',Posicione('DTL',1,xFilial('DTL')+DT0->DT0_TABFRE+DT0->DT0_TIPTAB,'DTL_DESCRI'))",;	//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"V",;							//VISUAL
				"V",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"Posicione('DTL',1,xFilial('DTL')+DT0->DT0_TABFRE+DT0->DT0_TIPTAB,'DTL_DESCRI')",;	//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"S"})							//PYME
EndIf

If	SX3->(!DbSeek("DTF_DESTAB"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DTF"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTF"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	Aadd(aSX3,{	"DTF",;							//Arquivo
				cOrdem,;						//Ordem
				"DTF_DESTAB",;					//Campo
				"C",;							//Tipo
				50,;							//Tamanho
				0,;					   	 		//Decimal
				"Descricao",;			 		//Titulo
				"",;					 		//Titulo SPA
				"",;					 		//Titulo ENG
				"Descricao Tabela de Frete",;  //Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"IIF(Inclui,'',Posicione('DTL',1,xFilial('DTL')+DTF->DTF_TABFRE+DTF->DTF_TIPTAB,'DTL_DESCRI'))",;	//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"V",;							//VISUAL
				"V",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"Posicione('DTL',1,xFilial('DTL')+DTF->DTF_TABFRE+DTF->DTF_TIPTAB,'DTL_DESCRI')",;	//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"S"})							//PYME
EndIf

If	SX3->(!DbSeek("DVC_DESTAB"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DVC"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVC"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	Aadd(aSX3,{	"DVC",;							//Arquivo
				cOrdem,;						//Ordem
				"DVC_DESTAB",;					//Campo
				"C",;							//Tipo
				50,;							//Tamanho
				0,;					   	 		//Decimal
				"Descricao",;			 		//Titulo
				"",;					 		//Titulo SPA
				"",;					 		//Titulo ENG
				"Descricao Tabela de Frete",;  //Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"IIF(Inclui,'',Posicione('DTL',1,xFilial('DTL')+DVC->DVC_TABFRE+DVC->DVC_TIPTAB,'DTL_DESCRI'))",;	//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"V",;							//VISUAL
				"V",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"Posicione('DTL',1,xFilial('DTL')+DVC->DVC_TABFRE+DVC->DVC_TIPTAB,'DTL_DESCRI')",;	//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"S"})							//PYME
EndIf

If	SX3->(!DbSeek("DY9_DESTAB"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DY9"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DY9"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	Aadd(aSX3,{	"DY9",;							//Arquivo
				cOrdem,;						//Ordem
				"DY9_DESTAB",;					//Campo
				"C",;							//Tipo
				50,;							//Tamanho
				0,;					   	 		//Decimal
				"Descricao",;			 		//Titulo
				"",;					 		//Titulo SPA
				"",;					 		//Titulo ENG
				"Descricao Tabela de Frete",;  //Descricao
				"",;	   						//Descricao SPA
				"",;	   						//Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;			//USADO
				"IIF(Inclui,'',Posicione('DTL',1,xFilial('DTL')+DY9->DY9_TABFRE+DY9->DY9_TIPTAB,'DTL_DESCRI'))",;	//RELACAO
				"",;   							//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"V",;							//VISUAL
				"V",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;				 		  	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"Posicione('DTL',1,xFilial('DTL')+DY9->DY9_TABFRE+DY9->DY9_TIPTAB,'DTL_DESCRI')",;	//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"S"})							//PYME
EndIf

Return(aSX3)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS140SXB ³ Autor ³ Vicco                 ³Data  ³ 28.10.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS140SXB()
Local aSXB := {}

SXB->(dbSetOrder(1))
If !SXB->(MsSeek('DTL40106'))
	aAdd( aSXB, { ;
	'DTL'       , ; //XB_ALIAS
	'4'         , ; //XB_TIPO
	'01'        , ; //XB_SEQ
	'06'        , ; //XB_COLUNA
	'Descricao' , ; //XB_DESCRI
	'Descricao' , ; //XB_DESCSPA
	'Descricao' , ; //XB_DESCENG
	'DTL_DESCRI'} ) //XB_CONTEM
EndIf

Return(aSXB)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSAtuHlp ³ Autor ³ Vicco                 ³Data  ³ 28.10.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PutHelp('PDTL_DESCRI',{'Descricao da tabela de frete.'},{'Description of freight table.'},{'Descripcion de la tabla de flete.'},.F.) 

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R140Des³Autor  ³ Vicco                ³Data  ³ 28.10.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R140Des()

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
AAdd( aRet, 'TMS11R140' )
AAdd( aRet, 'Inclusão do campo DTL_DESCRI' )
AAdd( aRet, AliasIndic("DTL") .And. DTL->(FieldPos('DTL_DESCRI')) > 0 ) 
AAdd( aRet, 'THWRCH / 00000026337/2013' )
AAdd( aRet, '' )
Return( aRet )
