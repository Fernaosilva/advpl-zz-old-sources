#Include 'Protheus.ch'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R183
Atualizações referentes à melhoria da rotina manutenção de documentos
que possibilitarão ao usuário escolher quais notas fiscais gerarão doc
de reentrega e/ou devolução.

@author TOTVS Protheus
@since  01/12/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R183()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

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
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[2] := TMS183SIX()
aRet[3] := TMS183SX3()

TMS183SX1()

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS11R183Des
Retorna a Descrição do Update

@author TOTVS Protheus
@since  01/12/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Function TMS11R183Des()
Local aRet := {}

//------------------------------------------------------------------------
//  ESTRUTURA DO ARRAY aRET
//------------------------------------------------------------------------
// aRet[01] - (C) Nome da Function
// aRet[02] - (C) Descritivo do Update
// aRet[03] - (L) Situação para determinar se o Update ja foi executado
// aRet[04] - (C) Projeto Lógico
//------------------------------------------------------------------------
aAdd( aRet, "TMS11R183")
aAdd( aRet, "Seleção de Notas Fiscais de Reentrega ou Devolução")
aAdd( aRet, TMSR183Ver())
aAdd( aRet, "Projeto: M_DEL005 - Requisito: VAR377" )
aAdd( aRet, '' )

Return( aRet )

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS183SX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  01/12/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS183SX1()

Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aHelpPor	 := {}
Local aHelpEng := {}
Local aHelpSpa := {}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TMA500        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aHelpPor, "Usuario podera definir qual tipo")
Aadd( aHelpPor, "de reentrega e ou devolucao")
Aadd( aHelpSpa, "")
Aadd( aHelpEng, "")
PutSx1( "TMA500", "03", "Tp. de Reent/Dev?","","",;
"mv_ch3","N" ,1,0,2,"C","","","","","mv_par03","Geracao por NF","","","","Geracao por Doc","","",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

RestArea( aAreaDic )
RestArea( aArea )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} TMSR183Ver
Função para verificar se update foi executado

@since  06/11/2014
@author TOTVS Protheus
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMSR183Ver()
Local aArea := getArea()
Local cGrupo := "TMA500    "
Local cOrdem := "03"
Local lRet := .F.

DbSelectArea("SX1")
SX1->(DbSetOrder(1))

If(DbSeek(cGrupo+cOrdem))
	lRet := .T.
Endif

RestArea(aArea)
Return(lRet)

//--------------------------------------------------------------------
/*/{Protheus.doc} TMS183SIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  18/03/2015
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS183SIX()
Local aSIX := {}
	
	aAdd( aSIX, { ;
		"DY4"																						,;//"INDICE"
		"2"																 							,;//"ORDEM"
		"DY4_FILIAL+DY4_LOTNFC+DY4_NUMNFC+DY4_SERNFC+DY4_CODPRO+DY4_CLIREM+DY4_LOJREM"	,;//"CHAVE"			
		"Filial+Lote Dc.Cli+Doc.Cli+Serie Dc.Cli+ Produto + Cli Remet+Loj Remet"			,;//"DESCRICAO"
		""																							,;//"DESCSPA"
		""																							,;//"DESCENG"
		"S"																							,;//"PROPRI"
		""																							,;//"F3"
		""																							,;//"NICKNAME"
		"S"																							} )//"SHOWPESQ"}

Return(aSIX)


//--------------------------------------------------------------------
/*/{Protheus.doc} TMS183SX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  06/11/2014
@obs    Gerado por EXPORDIC - V.4.22.9.6 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TMS183SX3()
Local aSX3			:= {} 
Local cOrdem	  := ""
Local cOrdemOld := ""

SX3->(DbSetOrder(1))
SX3->(MsSeek("DUO"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUO"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem                                            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")       

DbSetOrder(1) //CHAVE

If SX2->(DbSeek("DUO"))
	
	//
	// Inclusão do campo DUO_TPCALC 
	//
	aAdd( aSX3, { ;
		'DUO'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DUO_TPCALC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tp.Calc.Ree'															, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Tipo Calculo Reentrega'												, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		"Pertence('12')"														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		'1'																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'U'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Por Percentual;2=Por Trecho'										, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG	
		'3'																		, ; //X3_FOLDER
		''																		, ; //X3_PYME	
		'N'																		, ; //X3_ORTOGRA		
		'N'																		} ) //X3_IDXFLD
Endif			

If SX2->(DbSeek("DTC"))	

	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DTC"+"z",.T.))
	SX3->(dbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
		cOrdemOld  := SX3->X3_ORDEM
	EndIf
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem
	
	//
	// Campos Tabela DTC
	//
	aAdd( aSX3, { ;
		'DTC'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DTC_OK'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ok'																	, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Ok para Selecao'														, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'E'																		, ; //X3_PROPRI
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
		'3'																		, ; //X3_FOLDER
		''																		, ; //X3_PYME
		'N'																		, ; //X3_ORTOGRA	
		'N'																		} ) //X3_IDXFLD
		
	cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem
		
	//
	aAdd( aSX3, { ;
		'DTC'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DTC_DOCREE'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Existe Reent'														, ; //X3_TITULO
		'Existe Reent'														, ; //X3_TITSPA
		'Existe Reent'														, ; //X3_TITENG
		'Existe Doc Reentrega/Dev'											, ; //X3_DESCRIC
		'Existe Doc Reentrega/Dev'											, ; //X3_DESCSPA
		'Existe Doc Reentrega/Dev'											, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"'2'"																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		0																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'E'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Nao'															, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_PYME
		'N'																		, ; //X3_ORTOGRA
		'N'																		} ) //X3_IDXFLD
Endif
	
Return(aSX3)