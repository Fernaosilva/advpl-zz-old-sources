#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R217
Atualizações referente a criação de indices na DD9 

@author Felipe Barbieri
@since  23/03/2017
@obs    Ct-e 3.0
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R217()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {} }

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - Array com os dados SX2
// aRet[02] - Array com os dados SIX
// aRet[03] - Array com os dados SX3
// aRet[04] - Array com os dados SX5
// aRet[05] - Array com os dados SX7
// aRet[06] - Array com os dados SXA
// aRet[07] - Array com os dados SXB
// aRet[08] - Array com os dados SX6
//------------------------------------------------------------------------
	aRet[3] := TMS217SX3()
		
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³TMS11R217Des ³  Autor ³ Felipe Barbieri    ³Data  ³ 08.03.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R217Des()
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
	SX3->(dbSeek("DT6"))

	AAdd( aRet, 'TMS11R217' )
	AAdd( aRet, 'CT-e versão 3.0' )
	AAdd( aRet, DT6->(FieldPos('DT6_IDDES')) > 0 )
	AAdd( aRet, 'MLOG-86' )
	AAdd( aRet, '' )
	
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao   ³TMS11R217Des ³  Autor ³ Felipe Barbieri    ³Data  ³ 08.03.17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS217SX3()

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
	If SX3->( MsSeek( "DT3_SERMAN" ) )
		AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	
	If	SX3->(!DbSeek("DT6_IDDES"))      
	
		SX3->(DbSetOrder(1))
		SX3->(MsSeek("DT6"+"z",.T.))
		SX3->(dbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
			cOrdemOld  := SX3->X3_ORDEM
		EndIf                 
	
		cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem    := cOrdemOld	//Guarda o Ultima ordem

		Aadd(aSX3,{	"DT6",;		//Arquivo
		cOrdem,;						//Ordem
		"DT6_IDDES",;				//Campo
		"C",;							//Tipo
		1,;						   //Tamanho
		0,;					   	 	   //Decimal
		"Ev. Desacordo",;	    	//Titulo
		"",;	    	           	//Titulo SPA
		"",;          				//Titulo ENG
		"Evento Desacordo",;	    //Descricao
		"",;		                  //Descricao SPA
		"",;	                     //Descricao ENG
		"@!",;							//Picture
		'Pertence("0123456")',;	//VALID
		aPropCpos[4][2][1],;			//USADO
		"'0'",;							//RELACAO
		"",;   						//F3
		1,;		   						//NIVEL
		aPropCpos[4][2][2],;			//RESERV
		"",;							//CHECK
		"N",;							//TRIGGER
		"S",;							//PROPRI
		"N",;							//BROWSE
		"A",;							//VISUAL
		"R",;							//CONTEXT
		"",;							//OBRIGAT
		"",;							//VLDUSER
		"0=Nao transmitido;1=Aguardando retorno SEFAZ;2=Evento vinculado com sucesso;3=Erro na transmissao",;	//CBOX
		"",;							//CBOX SPA
		"",;				 		  	//CBOX ENG
		"",;							//PICTVAR
		"",;							//WHEN
		"",;							//INIBRW
		"",;							//SXG
		"1",;							//FOLDER
		"S"})							//PYME
	EndIf
	
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1 
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem

	aAdd( aSX3, { ;
		'DT6'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DT6_OBSDES'																, ; //X3_CAMPO
		'M'																		, ; //X3_TIPO
		80																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Obs.Desacordo'															, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Observacao Ev. Desacordo'															, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME


Return(aSX3)