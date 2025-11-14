#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R137º Autor ³ TOTVS Protheus     º Data ³  29/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Integracao TMS x GFE                                       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R137  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R137()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//Atualiza helps
TMSAtuHlp()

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

TMS11R137DES()

aRet[3] := TMS137SX3()
aRet[5] := TMS137SX7()
aRet[9] := TMS137SX6()

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS137SX3º Autor ³ TOTVS Protheus     º Data ³  29/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS137SX3  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS137SX3()
Local aSX3      := {}
Local cOrdem	:= ""
Local cOrdemOld	:= ""

DbSelectArea("SX3")
//---- Ajuste do SX3, devido conversao do fonte TMSAR05 para MVC
dbSetOrder(2)
If SX3->( MsSeek( "DFT_NOMFOR" ) ) .And. !("V"$Upper(SX3->X3_VISUAL))
	RecLock('SX3',.F.)
	SX3->X3_WHEN 	:= ""
	SX3->X3_VISUAL  := "V"
	MsUnlock()		
EndIf                    

If SX3->( MsSeek( "DFT_NMREDU" ) ) .And. !("V"$Upper(SX3->X3_VISUAL))
	RecLock('SX3',.F.)
	SX3->X3_WHEN 	:= ""
	SX3->X3_VISUAL  := "V"
	MsUnlock()		
EndIf                    
	                         
If SX3->( MsSeek( "DFT_QTDDOC" ) ) .And. !("V"$Upper(SX3->X3_VISUAL))
	RecLock('SX3',.F.)
	SX3->X3_WHEN 	:= ""
	SX3->X3_VISUAL  := "V"
	MsUnlock()		
EndIf                    

//-- DFV
If MsSeek("DFV_NOMREM") .And. (!Empty(SX3->X3_RELACAO) .Or. !Empty(SX3->X3_INIBRW))
	RecLock('SX3', .F.)
	SX3->X3_RELACAO := 'Iif(Inclui,"",TMSAR05GAT("DFV_NOMREM",DFV->DFV_FILDOC,DFV->DFV_DOC,DFV->DFV_SERIE))'
	SX3->X3_INIBRW  := ''
	MsUnlock()
EndIf

If MsSeek("DFV_NOMDES") .And. (!Empty(SX3->X3_RELACAO) .Or. !Empty(SX3->X3_INIBRW))
	RecLock('SX3', .F.)
	SX3->X3_RELACAO := 'Iif(Inclui,"",TMSAR05GAT("DFV_NOMDES",DFV->DFV_FILDOC,DFV->DFV_DOC,DFV->DFV_SERIE))'
	SX3->X3_INIBRW  := ''
	MsUnlock()
EndIf

If MsSeek("DFV_FILDOC") .And. !(AllTrim(SX3->X3_VALID) $ "Tmsar05Vld()")
	RecLock('SX3', .F.)
	SX3->X3_VALID  := "Tmsar05Vld()"
	MsUnlock()
EndIf

If MsSeek("DFV_DOC") .And. !(AllTrim(SX3->X3_VALID) $ "Tmsar05Vld()")
	RecLock('SX3', .F.)
	SX3->X3_VALID  := "Tmsar05Vld()"
	SX3->X3_TRIGGER:= "S"
	MsUnlock()
EndIf

If MsSeek("DFV_SERIE") .And. !(AllTrim(SX3->X3_VALID) $ "Tmsar05Vld()")
	RecLock('SX3', .F.)
	SX3->X3_VALID  := "Tmsar05Vld()"
	SX3->X3_TRIGGER:= "S"
	MsUnlock()
EndIf
                                                                        
If MsSeek("DFT_DESTPT") .And. Empty(SX3->X3_RELACAO) .And. !Empty(SX3->X3_VALID)
	RecLock('SX3', .F.)
	SX3->X3_RELACAO:= "If(!Inclui,TMSValField('DFT->DFT_TIPTRA',.F.,'DC5_DESTPT'),'')"    
	SX3->X3_VALID  := ""
	MsUnlock()
EndIf
//----

SX3->(DbSetOrder(1))
SX3->(MsSeek("DFV"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DFV"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

// Tabela DFV
If SX3->(!MsSeek("DFV_CDTPOP"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_CDTPOP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Oper'																, ; //X3_TITULO
		'Tp.Operacion'															, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Tipo de Operacao'														, ; //X3_DESCRIC
		'Tipo de Operacion'														, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'TMSAR05VLD()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		"SUPERGETMV('MV_CDTPOP',,'')"											, ; //X3_RELACAO
		'GV4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		'N'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf
                               
If SX3->(!MsSeek("DFV_CDCLFR"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_CDCLFR'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		4																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Class.Frete'															, ; //X3_TITULO
		'Clas.Flete'															, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Classificacao de Frete'												, ; //X3_DESCRIC
		'Clasificacion de flete'												, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'TMSAR05VLD()'															, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		"SUPERGETMV('MV_CDCLFR',,'')"											, ; //X3_RELACAO
		'GUB'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		'N'																		} ) //X3_PYME
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf
	
If SX3->(!MsSeek("DFV_UFORI"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_UFORI'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UF Origem'																, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Estado de Origem'														, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SX5","12"+FwFldGet("DFV_UFORI"))'				, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		'010'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DFV_CDMUNO"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_CDMUNO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Mun.Ori'															, ; //X3_TITULO
		'Cod.Mun.Or.'															, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Codigo Municipio Origem'												, ; //X3_DESCRIC
		'Codigo Municipio Origen'												, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@99999'																, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("CC2",FwFldGet("DFV_UFORI")+FwFldGet("DFV_CDMUNO"))'	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'CC2'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		'N'																		} ) //X3_PYME
		
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DFV_MUNORI"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_MUNORI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mun.Origem'															, ; //X3_TITULO
		'Mun.Origen'															, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Municipio de Origem'													, ; //X3_DESCRIC
		'Municipio de Origen'													, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'Iif(Inclui,"",Posicione("CC2",1,xFilial("CC2")+DFV->DFV_UFORI+DFV->DFV_CDMUNO,"CC2_MUN"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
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
		'N'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DFV_UFDES"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_UFDES'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UF Destino'															, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Estado de Destino'														, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("SX5","12"+FwFldGet("DFV_UFDES"))'				, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'12'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		'010'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DFV_CDMUND"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_CDMUND'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		5																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cod.Mun.Des'															, ; //X3_TITULO
		'Cod.Mun.Des'															, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Codigo Municipio Destino'												, ; //X3_DESCRIC
		'Codigo Municipio Destino'												, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@99999'																, ; //X3_PICTURE
		'Vazio() .Or. ExistCpo("CC2",FwFldGet("DFV_UFDES")+FwFldGet("DFV_CDMUND"))'	, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'CC2'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		'S'																		, ; //X3_TRIGGER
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
		'N'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DFV_MUNDES"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_MUNDES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Mun.Destino'															, ; //X3_TITULO
		'Mun.Destino'															, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Municipio de Destino'													, ; //X3_DESCRIC
		'Municipio de Destino'													, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'Iif(Inclui,"",Posicione("CC2",1,xFilial("CC2")+DFV->DFV_UFDES+DFV->DFV_CDMUND,"CC2_MUN"))', ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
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
		'N'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DFV_CHVEXT"))
	aAdd( aSX3, { ;
		'DFV'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DFV_CHVEXT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Chv.Ext.'																, ; //X3_TITULO
		'Clv.Ext.'																, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Chave Externo'															, ; //X3_DESCRIC
		'Clave Externo'															, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(150) + Chr(128)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		'N'																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		'N'																		} ) //X3_PYME
	
		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

// Tabela SA2
SX3->(DbSetOrder(1))
SX3->(MsSeek("SA2"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2" .And. Empty(cOrdem)
	cOrdem  := SX3->X3_ORDEM
EndIf    

If SX3->(!MsSeek("A2_PAGGFE"))
	aAdd( aSX3, { ;
		'SA2'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'A2_PAGGFE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Pagto GFE'																, ; //X3_TITULO
		''																		, ; //X3_TITSPA
		''																		, ; //X3_TITENG
		'Pagamento pelo GFE'													, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(136) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
		'"2"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(134) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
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
		'6'																		, ; //X3_FOLDER
		'N'																		} ) //X3_PYME
EndIf

// Tabela DUA
SX3->(DbSetOrder(1))
SX3->(MsSeek("DUA"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2" .And. Empty(cOrdem)
	cOrdem  := SX3->X3_ORDEM
EndIf    

If SX3->(!MsSeek("DUA_ORIGEM"))
	aAdd( aSX3, { ;
		'DUA'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DUA_ORIGEM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Origem'																, ; //X3_TITULO
		'Origem'																, ; //X3_TITSPA
		'Origem'																, ; //X3_TITENG
		''																		, ; //X3_DESCRIC
		''																		, ; //X3_DESCSPA
		''																		, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		'N'																		} ) //X3_PYME

		cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
		cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
		cOrdem     := cOrdemOld		//Guarda a Ultima ordem
EndIf

If SX3->(!MsSeek("DUA_CHVEXT"))	
	aAdd( aSX3, { ;
		'DUA'																	, ; //X3_ARQUIVO
		'42'																	, ; //X3_ORDEM
		'DUA_CHVEXT'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Chv.Externo'															, ; //X3_TITULO
		'Chv.Externo'															, ; //X3_TITSPA
		'Chv.Externo'															, ; //X3_TITENG
		'Chave Externo'															, ; //X3_DESCRIC
		'Chave Externo'															, ; //X3_DESCSPA
		'Chave Externo'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'S'																		, ; //X3_PROPRI
		'N'																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		'N'																		} ) //X3_PYME
EndIf
	
Return aClone( aSX3 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS137SX6º Autor ³ TOTVS Protheus     º Data ³  29/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS137SX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS137SX6()
Local aSX6      := {}

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TMSGFE", Len( SX6->X6_VAR ) ) ) )
	aAdd( aSX6, { ;
		'  '																	, ; //X6_FIL
		'MV_TMSGFE'																, ; //X6_VAR
		'L'																		, ; //X6_TIPO
		'Ativa integracao SIGATMS x SIGAGFE'									, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		''																		, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		'.F.'																	, ; //X6_CONTEUD
		'.F.'																	, ; //X6_CONTSPA
		'.F.'																	, ; //X6_CONTENG
		'S'																		, ; //X6_PROPRI
		'N'																		} ) //X6_PYME
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TPDCTMS", Len( SX6->X6_VAR ) ) ) )	
	aAdd( aSX6, { ;
		'  '																	, ; //X6_FIL
		'MV_TPDCTMS'															, ; //X6_VAR
		'C'																		, ; //X6_TIPO
		'Informe o tipo de documento que sera utilizado no '					, ; //X6_DESCRIC
		''																		, ; //X6_DSCSPA
		''																		, ; //X6_DSCENG
		'documento de carga do SIGAGFE'											, ; //X6_DESC1
		''																		, ; //X6_DSCSPA1
		''																		, ; //X6_DSCENG1
		''																		, ; //X6_DESC2
		''																		, ; //X6_DSCSPA2
		''																		, ; //X6_DSCENG2
		''																		, ; //X6_CONTEUD
		''																		, ; //X6_CONTSPA
		''																		, ; //X6_CONTENG
		''																		, ; //X6_PROPRI
		''																		} ) //X6_PYME
EndIf
Return aClone( aSX6 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS137SX7º Autor ³ TOTVS Protheus     º Data ³  29/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS137SX7  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS137SX7()
Local aSX7      := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("DFV_CDMUNO"))
	Aadd(aSX7,{	;
		'DFV_CDMUNO'													, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'CC2->CC2_MUN'													, ; //X7_REGRA
		'DFV_MUNORI'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'S'																, ; //X7_SEEK
		'CC2'															, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		'xFilial("CC2")+FwFldGet("DFV_UFORI")+FwFldGet("DFV_CDMUNO")'	, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		'!Empty(FwFldGet("DFV_CDMUNO"))'								} ) //X7_CONDIC
EndIf

If SX7->(!dbSeek("DFV_CDMUND"))
	Aadd(aSX7,{	; 		
		'DFV_CDMUND'													, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'CC2->CC2_MUN'													, ; //X7_REGRA
		'DFV_MUNDES'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'S'																, ; //X7_SEEK
		'CC2'															, ; //X7_ALIAS
		1																, ; //X7_ORDEM
		'xFilial("CC2")+FwFldGet("DFV_UFDES")+FwFldGet("DFV_CDMUND")'	, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		'!Empty(FwFldGet("DFV_CDMUND"))'								} ) //X7_CONDIC
EndIf		

If SX7->(!dbSeek("DFV_UFORI"))
	Aadd(aSX7,{	; 		
		'DFV_UFORI'														, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'CriaVar("DFV_CDMUNO",.F.)'										, ; //X7_REGRA
		'DFV_CDMUNO'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'N'																, ; //X7_SEEK
		''																, ; //X7_ALIAS
		0																, ; //X7_ORDEM
		''																, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		''                                      						} ) //X7_CONDIC

	Aadd(aSX7,{	; 		
		'DFV_UFORI'														, ; //X7_CAMPO
		'002'															, ; //X7_SEQUENC
		'CriaVar("DFV_MUNORI",.F.)'										, ; //X7_REGRA
		'DFV_MUNORI'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'N'																, ; //X7_SEEK
		''																, ; //X7_ALIAS
		0																, ; //X7_ORDEM
		''																, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		''                                      						} ) //X7_CONDIC
EndIf		

If SX7->(!dbSeek("DFV_UFDES"))
	Aadd(aSX7,{	; 		
		'DFV_UFDES'														, ; //X7_CAMPO
		'001'															, ; //X7_SEQUENC
		'CriaVar("DFV_CDMUND",.F.)'										, ; //X7_REGRA
		'DFV_CDMUND'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'N'																, ; //X7_SEEK
		''																, ; //X7_ALIAS
		0																, ; //X7_ORDEM
		''																, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		''                                      						} ) //X7_CONDIC

	Aadd(aSX7,{	; 		
		'DFV_UFDES'														, ; //X7_CAMPO
		'002'															, ; //X7_SEQUENC
		'CriaVar("DFV_MUNDES",.F.)'										, ; //X7_REGRA
		'DFV_MUNDES'													, ; //X7_CDOMIN
		'P'																, ; //X7_TIPO
		'N'																, ; //X7_SEEK
		''																, ; //X7_ALIAS
		0																, ; //X7_ORDEM
		''																, ; //X7_CHAVE
		'S'																, ; //X7_PROPRI
		''                                      						} ) //X7_CONDIC
EndIf		

If SX7->(!dbSeek("DFV_DOC"))
	aAdd( aSX7, { ;
		'DFV_DOC'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TMSAR05GAT("DFV_NOMREM")'												, ; //X7_REGRA
		'DFV_NOMREM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_DOC'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'TMSAR05GAT("DFV_NOMDES")'												, ; //X7_REGRA
		'DFV_NOMDES'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_DOC'																, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'DT6->DT6_QTDVOL'														, ; //X7_REGRA
		'DFV_QTDVOL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DT6'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("DT6") + FwFldGet("DFV_FILDOC") + FwFldGet("DFV_DOC") + FwFldGet("DFV_SERIE")', ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_DOC'																, ; //X7_CAMPO
		'004'																	, ; //X7_SEQUENC
		'DT6->DT6_PESO'															, ; //X7_REGRA
		'DFV_PESO'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_DOC'																, ; //X7_CAMPO
		'005'																	, ; //X7_SEQUENC
		'DT6->DT6_PESOM3'														, ; //X7_REGRA
		'DFV_PESOM3'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_DOC'																, ; //X7_CAMPO
		'006'																	, ; //X7_SEQUENC
		'DT6->DT6_VALMER'														, ; //X7_REGRA
		'DFV_VALMER'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf
	
If SX7->(!dbSeek("DFV_SERIE"))
	aAdd( aSX7, { ;
		'DFV_SERIE'																, ; //X7_CAMPO
		'001'																	, ; //X7_SEQUENC
		'TMSAR05GAT("DFV_NOMREM")'												, ; //X7_REGRA
		'DFV_NOMREM'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_SERIE'																, ; //X7_CAMPO
		'002'																	, ; //X7_SEQUENC
		'TMSAR05GAT("DFV_NOMDES")'												, ; //X7_REGRA
		'DFV_NOMDES'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_SERIE'																, ; //X7_CAMPO
		'003'																	, ; //X7_SEQUENC
		'DT6->DT6_QTDVOL'														, ; //X7_REGRA
		'DFV_QTDVOL'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		'S'																		, ; //X7_SEEK
		'DT6'																	, ; //X7_ALIAS
		1																		, ; //X7_ORDEM
		'xFilial("DT6") + FwFldGet("DFV_FILDOC") + FwFldGet("DFV_DOC") + FwFldGet("DFV_SERIE")', ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_SERIE'																, ; //X7_CAMPO
		'004'																	, ; //X7_SEQUENC
		'DT6->DT6_PESO'															, ; //X7_REGRA
		'DFV_PESO'																, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_SERIE'																, ; //X7_CAMPO
		'005'																	, ; //X7_SEQUENC
		'DT6->DT6_PESOM3'														, ; //X7_REGRA
		'DFV_PESOM3'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
	
	aAdd( aSX7, { ;
		'DFV_SERIE'																, ; //X7_CAMPO
		'006'																	, ; //X7_SEQUENC
		'DT6->DT6_VALMER'														, ; //X7_REGRA
		'DFV_VALMER'															, ; //X7_CDOMIN
		'P'																		, ; //X7_TIPO
		''																		, ; //X7_SEEK
		''																		, ; //X7_ALIAS
		0																		, ; //X7_ORDEM
		''																		, ; //X7_CHAVE
		'S'																		, ; //X7_PROPRI
		''																		} ) //X7_CONDIC
EndIf	
Return aClone( aSX7 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Katia                  ³ Data ³ 20.09.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
Local aPHelpPor:= {}
Local aPHelpEng:= {}
Local aPHelpSpa:= {}

aPHelpPor := {"Identifica a origem do Registro de Ocorrencia."}
PutHelp("PDUA_ORIGEM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor:= {"Identifica o número do registro externo,"," ou seja, identificador do registro","utilizado em integrações com outros","módulos. Os campos devem ser separados","por ';'","",;
"Exemplo:  M SP 01;000001;UNI","Onde: M SP 01-> Filial do Documento","          000001  -> Numero do Documento","  UNI -> Serie do Documento"}
PutHelp("PDUA_CHVEXT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Indica se os Redespachos serão","controlados pelo SIGAGFE quando há a","integração do SIGATMS x SIGAGFE.","Se 1=SIM, não será possível gerar o seu","pagamentro através da rotina Contrato","de Redespachante."}
PutHelp("PA2_PAGGFE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Informar o tipo de operação a ser utilizado no","romaneio de cargas do SIGAGFE."}
PutHelp("PDFV_CDTPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Informar a classificação de frete, a ser utilizado","no romaneio de cargas do SIGAGFE."}
PutHelp("PDFV_CDCLFR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Unidade de Federação de Origem"}
PutHelp("PDFV_UFORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Unidade de Federação de Destino"}
PutHelp("PDFV_UFDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Informe o Codigo do Municipio de Origem"}
PutHelp("PDFV_CDMUNO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Informe o Codigo do Municipio de Destino"}
PutHelp("PDFV_CDMUND",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Municipio de Origem"}
PutHelp("PDFV_MUNORI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

aPHelpPor := {"Municipio de Destino"}
PutHelp("PDFV_MUNDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)     

aPHelpPor := {"Numero externo gerado por rotina de integração","para identificação.","Os campos são separados por 'ponto e vírgula'."}
PutHelp("PDFV_CHVEXT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)     

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R137DES  º Autor ³ TOTVS Protheusº Data ³  29/10/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R137DES - Gerado por EXPORDIC / Upd. V.4.10.4 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R137DES()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R137")
aAdd( aRet, "Integracao SIGATMS x SIGAGFE")
aAdd( aRet, AliasIndic("DFV") .And. DFV->(FieldPos('DFV_UFORI')) > 0)
AAdd( aRet, '')
AAdd( aRet, '')                             

Return( aRet )

