#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R168º Autor ³ TOTVS Protheus     º Data ³  31/10/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Programaca de Carregamento (Tela nova)                     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R168											      ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R168()
Local aRet      := { {}, {}, {}, {}, {}, {}, {}, {}, {} }

//Atualiza helps
TMS168SX1()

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

TMS11R168DES()
aRet[1] := TM168SX22()
aRet[2] := TMS168SIX()
aRet[3] := TMS168SX3()
aRet[5] := TMS168SX7()

TMSAtuHlp()
Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS168SX3º Autor ³ TOTVS Protheus     º Data ³  31/10/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS168SX3                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS168SX3()
Local aSX3      := {}
Local cOrdem	:= ""
Local cOrdemOld	:= ""
Local cReserv   := ""
Local cUsado    := ""

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->( MsSeek( "DD9_QTDVOL" ) ) .And. !Empty(SX3->X3_RELACAO)
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= ""
	MsUnlock()		
EndIf                    
If SX3->( MsSeek( "DD9_PESO" ) ) .And. !Empty(SX3->X3_RELACAO)
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= ""
	MsUnlock()		
EndIf                    
If SX3->( MsSeek( "DD9_PESOM3" ) ) .And. !Empty(SX3->X3_RELACAO)
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= ""
	MsUnlock()		
EndIf                    
If SX3->( MsSeek( "DD9_VALOR" ) ) .And. !Empty(SX3->X3_RELACAO)
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= ""
	MsUnlock()		
EndIf                    
If SX3->( MsSeek( "DD9_METRO3" ) ) .And. !Empty(SX3->X3_RELACAO)
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= ""
	MsUnlock()		
EndIf                        
If SX3->( MsSeek( "DD9_SITCTE" ) )
	RecLock('SX3',.F.)
	SX3->X3_RELACAO:= "Posicione( 'DT6', 1, xFilial('DT6')+DT6->DT6_FILDOC+DT6->DT6_DOC+DT6->DT6_SERIE, 'DT6_SITCTE' )"
	MsUnlock()		
EndIf                  
//-----

If SX3->( MsSeek( "DF8_QTDVOL" ) )
	cReserv:= SX3->X3_RESERV
	cUsado := SX3->X3_USADO
EndIf	
If SX3->( MsSeek( "DD9_FILDOC" ) )  
	RecLock('SX3',.F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'V'
	X3_CONTEXT:= 'R'
	MsUnlock()		
EndIf                  
If SX3->( MsSeek( "DD9_DOC" ) )  
	RecLock('SX3',.F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'V'
	X3_CONTEXT:= 'R'
	MsUnlock()		
EndIf                  
If SX3->( MsSeek( "DD9_SERIE" ) )  
	RecLock('SX3',.F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'V'
	X3_CONTEXT:= 'R'
	MsUnlock()		
EndIf                  


//---
If	SX3->( MsSeek("DF8_NUMPRG") ) 
	cReserv:= SX3->X3_RESERV
	cUsado := SX3->X3_USADO
EndIf
If	SX3->( MsSeek("DF8_STATUS") ) 
	RecLock('SX3', .F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	MsUnlock()
EndIf
If	SX3->( MsSeek("DF8_SERTMS") ) 
	RecLock('SX3', .F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'V'
	MsUnlock()
EndIf
If	SX3->( MsSeek("DF8_DATGER") ) 
	RecLock('SX3', .F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'A'
	MsUnlock()
EndIf
If	SX3->( MsSeek("DF8_HORGER") ) 
	RecLock('SX3', .F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'A'
	MsUnlock()
EndIf
If	SX3->( MsSeek("DF8_ROTA") ) 
	RecLock('SX3', .F.)
	X3_RESERV := cReserv
	X3_USADO  := cUsado
	X3_VISUAL := 'A'
	X3_TRIGGER:= 'S'
	X3_GRPSXG := '041'
	X3_TAMANHO:= TamSX3("DA8_COD")[1] 
	MsUnlock()
EndIf
               
If	SX3->( MsSeek("DF8_CODVEI") ) 
	RecLock('SX3', .F.)
	X3_VALID := ""
	X3_BROWSE:= 'N'
	MsUnlock()
EndIf
If	SX3->( MsSeek("DF8_MODVEI") ) 
	RecLock('SX3', .F.)
	X3_BROWSE:= 'N'
	MsUnlock()
EndIf

If	SX3->( MsSeek("DF8_CODCAV") ) 
	RecLock('SX3', .F.)
	X3_BROWSE:= 'N'
	MsUnlock()
EndIf

If	SX3->( MsSeek("DF8_MODCAV") ) 
	RecLock('SX3', .F.)
	X3_BROWSE:= 'N'
	MsUnlock()
EndIf

//------------- DF8 --------------
SX3->(DbSetOrder(1))
SX3->(MsSeek("DF8"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DF8"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

If SX3->(!MsSeek("DF8_SEQPRG"))
	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_SEQPRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq.Prg.'																, ; //X3_TITULO
	'Sec.Prg.'																, ; //X3_TITSPA
	'Prog.Sequnc'															, ; //X3_TITENG
	'Sequencia da Programacao'												, ; //X3_DESCRIC
	'Secuencia de Programacion'												, ; //X3_DESCSPA
	'Programming Sequence'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
		
aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	'Cod.Vehiculo'															, ; //X3_TITSPA
	'Vehicle Code'															, ; //X3_TITENG
	'Codigo do Veiculo'														, ; //X3_DESCRIC
	'Codigo del Vehiculo'													, ; //X3_DESCSPA
	'Code of Vehicle'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_MODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_DESC")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Modelo'																, ; //X3_TITULO
	'Modelo'																, ; //X3_TITSPA
	'Model'																, ; //X3_TITENG
	'Modelo do Veiculo'													, ; //X3_DESCRIC
	'Modelo del Vehiculo'												, ; //X3_DESCSPA
	'Vehicle Model'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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
	''			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_CODCAV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Cavalo'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Codigo Cavalo'															, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or.  Tmsa146Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DTU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA146Whe()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_MODCAV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_DESC")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mod.Cavalo'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Modelo do Cavalo'														, ; //X3_DESCRIC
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
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_FILVGE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Vge.Orig'														, ; //X3_TITULO
	'Suc.Vje.Orig'														, ; //X3_TITSPA
	'Src.Trip Brc'														, ; //X3_TITENG
	'Filial da Viagem Original'											, ; //X3_DESCRIC
	'Sucursal Viaje Original'											, ; //X3_DESCSPA
	'Source Trip Branch'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSA146Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DL5'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA146Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_NUMVGE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_VIAGEM")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Vge.Orig'															, ; //X3_TITULO
	'No.Vje.Orig'															, ; //X3_TITSPA
	'Src.Trp.Nbr.'														, ; //X3_TITENG
	'Numero da Viagem Original'											, ; //X3_DESCRIC
	'Numero del Viaje Original'											, ; //X3_DESCSPA
	'Source Trip Number'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSA146Vld()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'TMSA146Whe()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
	
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_QTDDOC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Doctos'															, ; //X3_TITULO
	'Ctd.Doctos'															, ; //X3_TITSPA
	'Qty.Docs'																, ; //X3_TITENG
	'Qtde de Documentos'													, ; //X3_DESCRIC
	'Ctd de Documentos'													, ; //X3_DESCSPA
	'Qty Docs'																, ; //X3_DESCENG
	'9999999999'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_QTDCOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Doc.Col.'														, ; //X3_TITULO
	'Ctd.Doc.Rec.'														, ; //X3_TITSPA
	'Qty.Doc.Col.'														, ; //X3_TITENG
	'Qtde Doctos Coleta'													, ; //X3_DESCRIC
	'Ctde Doctos Recoleccion'											, ; //X3_DESCSPA
	'Qty Docs Collect'													, ; //X3_DESCENG
	'99999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VOLCOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Vol.Col.'														, ; //X3_TITULO
	'Cant.Vol.Rec'														, ; //X3_TITSPA
	'Col Vol Qty'															, ; //X3_TITENG
	'Qtd.Volumes Coleta'													, ; //X3_DESCRIC
	'Cant.Volumen recoleccion'											, ; //X3_DESCSPA
	'Collection Volumens Qty'											, ; //X3_DESCENG
	'99999999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)													, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_PESCOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Doc.Col'														, ; //X3_TITULO
	'Peso Doc.Rec'														, ; //X3_TITSPA
	'Wei.Col.Doc'															, ; //X3_TITENG
	'Peso Doctos Coleta'													, ; //X3_DESCRIC
	'Peso Doctos Recoleccion'											, ; //X3_DESCSPA
	'Weight Collection Docs'												, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_PM3COL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Cub.Col'															, ; //X3_TITULO
	'Peso Cub.Col'															, ; //X3_TITSPA
	'Wei.Cub.Col'															, ; //X3_TITENG
	'Peso Cubado Coleta'													, ; //X3_DESCRIC
	'Peso Cubicado Recoleccion'												, ; //X3_DESCSPA
	'Weight Cubbed Collection'												, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VLMCOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Merc.Col'															, ; //X3_TITULO
	'Vlr.Merc.Rec'															, ; //X3_TITSPA
	'Col.Good.Vl'															, ; //X3_TITENG
	'Vlr Mercadoria Coleta'													, ; //X3_DESCRIC
	'Vl Mercaderia Recoleccion'												, ; //X3_DESCSPA
	'Collection Goods Value'												, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VLFCOL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Fret.Col'															, ; //X3_TITULO
	'Vlr.Flet.Rec'															, ; //X3_TITSPA
	'Col.Freig.Vl'															, ; //X3_TITENG
	'Vlr.Frete Coleta'														, ; //X3_DESCRIC
	'Vlr.Flete Recoleccion'													, ; //X3_DESCSPA
	'Collection Freight Value'												, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(132) + Chr(128) + Chr(32) + Chr(32) + Chr(32) + ;
	Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32) + ;
	Chr(32) + Chr(32) + Chr(32) + Chr(32) + Chr(32)							, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_QTDENT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Doc.Ent'															, ; //X3_TITULO
	'Ctd.Doc.Ent'															, ; //X3_TITSPA
	'Qty.Docs.Ent'															, ; //X3_TITENG
	'Qtde Doctos Entrega'													, ; //X3_DESCRIC
	'Ctd Doctos Entrega'													, ; //X3_DESCSPA
	'Qty Docs Delivery'														, ; //X3_DESCENG
	'99999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VOLENT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Vol.Ent.'															, ; //X3_TITULO
	'Cant.Vol.Ent'															, ; //X3_TITSPA
	'Infl Vol Qty'															, ; //X3_TITENG
	'Qtd.Volumes Ent.'														, ; //X3_DESCRIC
	'Cant.Volumenes Ent.'													, ; //X3_DESCSPA
	'Infl Volumes Qty'														, ; //X3_DESCENG
	'99999999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_PESENT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Doc.Ent'															, ; //X3_TITULO
	'Peso Doc.Ent'															, ; //X3_TITSPA
	'Wei.Del.Doc'															, ; //X3_TITENG
	'Peso Doctos Entrega'													, ; //X3_DESCRIC
	'Peso Doctos Entrega'													, ; //X3_DESCSPA
	'Weight Delivery Docs'													, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_PM3ENT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Cub.Ent'															, ; //X3_TITULO
	'Peso Cub.Ent'															, ; //X3_TITSPA
	'Wei.Cub.Del'															, ; //X3_TITENG
	'Peso Cubado Entrega'													, ; //X3_DESCRIC
	'Peso Cubicado Entrega'													, ; //X3_DESCSPA
	'Weight Cubbed Delivery'												, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VLMENT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Merc.Ent'															, ; //X3_TITULO
	'Vlr.Merc.Ent'															, ; //X3_TITSPA
	'Del.Good.Vl'															, ; //X3_TITENG
	'Vlr.Mercadoria Entrega'												, ; //X3_DESCRIC
	'Vlr.Mercaderia Entrega'												, ; //X3_DESCSPA
	'Delivery Goods Value'													, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VLFENT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Fret.Ent'															, ; //X3_TITULO
	'Vlr.Flet.Ent'															, ; //X3_TITSPA
	'Del.Freig.Vl'															, ; //X3_TITENG
	'Vlr.Frete Entrega'														, ; //X3_DESCRIC
	'Vlr.Flete Entrega'														, ; //X3_DESCSPA
	'Delivery Freight Value'												, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_QTDTRA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Doc.Tran'															, ; //X3_TITULO
	'Ctd.Doc.Tran'															, ; //X3_TITSPA
	'Qty.Doc.Tran'															, ; //X3_TITENG
	'Qtde Doctos Transf.'													, ; //X3_DESCRIC
	'Ctd Doctos Transf.'													, ; //X3_DESCSPA
	'Qty Docs Transf.'														, ; //X3_DESCENG
	'99999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VOLTRA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Qtd.Vol.Tra.'															, ; //X3_TITULO
	'Cant.Vol.Tra'															, ; //X3_TITSPA
	'Trf Vol Qty'															, ; //X3_TITENG
	'Qtd.Volumes Transf.'													, ; //X3_DESCRIC
	'Cant.Volumenes Transf.'												, ; //X3_DESCSPA
	'Transf Volumes Qty'													, ; //X3_DESCENG
	'99999999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_PESTRA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Doc.Tra'															, ; //X3_TITULO
	'Peso Doc.Tra'															, ; //X3_TITSPA
	'Wei.Tra.Doc'															, ; //X3_TITENG
	'Peso Doctos Trans.'													, ; //X3_DESCRIC
	'Peso Doctos Trans.'													, ; //X3_DESCSPA
	'Weight Transfer Docs'													, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_PM3TRA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Cub.Tra'															, ; //X3_TITULO
	'Peso Cub.Tra'															, ; //X3_TITSPA
	'Wei.Cub.Tra'															, ; //X3_TITENG
	'Peso Cubado Trans.'													, ; //X3_DESCRIC
	'Peso Cubicado Trans.'													, ; //X3_DESCSPA
	'Weight Cubbed Transfer'												, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VLMTRA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Merc.Tra'															, ; //X3_TITULO
	'Vlr.Merc.Tra'															, ; //X3_TITSPA
	'Tra.Good.Vl'															, ; //X3_TITENG
	'Vlr.Mercadoria Tran.'													, ; //X3_DESCRIC
	'Vlr.Mercaderia Tran.'													, ; //X3_DESCSPA
	'Transport Goods Value'													, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

	aAdd( aSX3, { ;
	'DF8'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DF8_VLFTRA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Fret.Tra'															, ; //X3_TITULO
	'Vlr.Flet.Tra'															, ; //X3_TITSPA
	'Tra.Freig.Vl'															, ; //X3_TITENG
	'Vlr.Frete Transporte'													, ; //X3_DESCRIC
	'Vlr.Flete Transporte'													, ; //X3_DESCSPA
	'Transport Freight Value'												, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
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

EndIf  

//------------- DD9 --------------
SX3->(DbSetOrder(1))
SX3->(MsSeek("DD9"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DD9"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem
                               
If SX3->(!MsSeek("DD9_SEQPRG"))
	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_SEQPRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq.Prog.'																, ; //X3_TITULO
	'Sec.Prog.'																, ; //X3_TITSPA
	'Prog. Sequnc'															, ; //X3_TITENG
	'Sequencia da Programacao'												, ; //X3_DESCRIC
	'Secuencia de Programacion'												, ; //X3_DESCSPA
	'Programming Sequence'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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


	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_CLIDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTC_CLIDES')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Destinatario'															, ; //X3_TITULO
	'Destinatario'															, ; //X3_TITSPA
	'Addressee'																, ; //X3_TITENG
	'Cliente Destinatario'													, ; //X3_DESCRIC
	'Cliente Destinatario'													, ; //X3_DESCSPA
	'Addressee Customer'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME
          
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_LOJDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTC_LOJDES')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja Cli.Des'															, ; //X3_TITULO
	'Tien Cli.Des'															, ; //X3_TITSPA
	'Addr. Store'															, ; //X3_TITENG
	'Loja Destinatario'														, ; //X3_DESCRIC
	'Tienda Destinatario'													, ; //X3_DESCSPA
	'Addressee Store'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DD9_NOMDES'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3('DTC_NOMDES')[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Dest.'															, ; //X3_TITULO
	'Nombre Dest.'															, ; //X3_TITSPA
	'Address.Name'															, ; //X3_TITENG
	'Nome Destinatario'														, ; //X3_DESCRIC
	'Nombre Destinatario'													, ; //X3_DESCSPA
	'Addressee Name'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!Inclui,Posicione("SA1",1,xFilial("SA1")+DD9->DD9_CLIRDES+DD9->DD9_LOJDES,"A1_NOME"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_SERTMS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DT2_SERTMS")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serv.Transp.'															, ; //X3_TITULO
	'Serv.Transp.'															, ; //X3_TITSPA
	'TransprtServ'															, ; //X3_TITENG
	'Serviço de Transporte'													, ; //X3_DESCRIC
	'Servicio de Transporte'												, ; //X3_DESCSPA
	'Transport Service'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_FILCFS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTC_FILCFS")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Coleta'															, ; //X3_TITULO
	'Suc.Recolecc'															, ; //X3_TITSPA
	'Pickup Brnch'															, ; //X3_TITENG
	'Filial Origem Coleta'													, ; //X3_DESCRIC
	'Sucursal Origen Recolecci'												, ; //X3_DESCSPA
	'Source Pickup Branch'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem

	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_NUMSOL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTC_NUMSOL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No.Sl.Coleta'															, ; //X3_TITULO
	'No.Sl.Recole'															, ; //X3_TITSPA
	'PickupRqu.No'															, ; //X3_TITENG
	'No.Sol.Coleta'															, ; //X3_DESCRIC
	'No.Sol.Recoleccion'													, ; //X3_DESCSPA
	'Pickup Request Number'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem     := cOrdemOld		//Guarda a Ultima ordem
	
	aAdd( aSX3, { ;
	'DD9'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DD9_SEQUEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq.Entrega'															, ; //X3_TITULO
	'Sec.Entrega'															, ; //X3_TITSPA
	'DeliverySequ'															, ; //X3_TITENG
	'Sequencia de Entrega'													, ; //X3_DESCRIC
	'Secuencia de Entrega'													, ; //X3_DESCSPA
	'Delivery Sequence'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

//------------- DA3 --------------
SX3->(DbSetOrder(1))
SX3->(MsSeek("DA3"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DA3"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem
                   
If SX3->(!MsSeek("DA3_SERTMS"))
	aAdd( aSX3, { ;
	'DA3'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA3_SERTMS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DT2_SERTMS")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serv.Transp.'														, ; //X3_TITULO
	'Serv.Transp.'														, ; //X3_TITSPA
	'TransprtServ'														, ; //X3_TITENG
	'Serviço de Transporte'												, ; //X3_DESCRIC
	'Servicio de Transporte'												, ; //X3_DESCSPA
	'Transport Service'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. TMSValField("M->DA3_SERTMS",.T.,"DA3_DESSVT")'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DLC'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

	aAdd( aSX3, { ;
	'DA3'																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	'DA3_DESSVT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DT2_DESCRI")[1]												, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Sv.Tran'														, ; //X3_TITULO
	'Desc.Sv.Tran'														, ; //X3_TITSPA
	'TrnsSrvcDscr'														, ; //X3_TITENG
	'Desc.Servico Transporte'											, ; //X3_DESCRIC
	'Desc.Servicio Transporte'											, ; //X3_DESCSPA
	'Transport Service Descrip'											, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!Inclui,TMSValField("DA3->DA3_SERTMS",.F.,"DA3_DESSVT"),"")'	, ; //X3_RELACAO
	''	  																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
EndIf

//-- DDZ

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DDZ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILIAL")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DDZ_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_FILORI")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Origem'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Filial de Origem'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DDZ_NUMPRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prg Carregto'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Programacao Carregamento'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DDZ_SEQPRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq.Prg.'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Sequencia da Programacao'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DDZ_VIAGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DTQ_VIAGEM")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Viagem'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Numero da Viagem'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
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
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DDZ_CODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Veiculo'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Codigo do Veiculo'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. (ExistCpo('DA3') )"										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DDZ_MODVEI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Modelo'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Modelo do Veiculo'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,"",Posicione("DA3",1,xFilial("DA3")+DDZ->DDZ_CODVEI,"DA3_DESC"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DDZ_PLACA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_PLACA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Placa'																	, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Placa do Veiculo'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DDZ_DESTIP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc.Tipo'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Descrição Tipo'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DDZ_CAPACM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Capac. Max.'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Capacidade Maxima'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@E 999,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DDZ_CODRB1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.1o.Reboq'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Codigo do 1o.Reboque'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. (ExistCpo('DA3') )"										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DTU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DDZ_MODRB1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mod.1o.Reboq'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Modelo do 1o.Reboque'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,"",Posicione("DA3",1,xFilial("DA3")+DDZ->DDZ_CODRB1,"DA3_DESC"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DDZ_CAPRB1'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Cap.Max.1o R'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Capacidade Maxima 1o Reb.'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@E 999,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DDZ_CODRB2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.2o.Reboq'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Codigo do 2o.Reboque'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. (ExistCpo('DA3') )"										, ; //X3_VALID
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
	'S'																		, ; //X3_BROWSE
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

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DDZ_MODRB2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mod.2o.Reboq'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Modelo do 2o.Reboque'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,"",Posicione("DA3",1,xFilial("DA3")+DDZ->DDZ_CODRB2,"DA3_DESC"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DDZ_CAPRB2'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Cap.Max.2o R'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Capacidade Maxima 2o Reb.'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@E 999,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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

/*
aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DDZ_CODRB3'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.3o.Reboq'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Codigo do 3o.Reboque'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. (ExistCpo('DA3') )"										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DTU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DDZ_MODRB3'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Mod.3o.Reboq'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Modelo do 3o.Reboque'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'If(Inclui,"",Posicione("DA3",1,xFilial("DA3")+DDZ->DDZ_CODRB3,"DA3_DESC"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DDZ_CAPRB3'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Cap.Max.3o R'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Capacidade Maxima 3o Reb'												, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@E 999,999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

*/
aAdd( aSX3, { ;
	'DDZ'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DDZ_CODCAV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("DA3_COD")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Cavalo'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Cod.Cavalo'															, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(192) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME
	
Return aClone( aSX3 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS168SX7º Autor ³ TOTVS Protheus     º Data ³  31/10/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS137SX7                                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS168SX7()
Local aSX7      := {}

SX7->(DbSetOrder(1))
If SX7->(!dbSeek("DF8_CODCAV"))
	aAdd( aSX7, { ;
	'DF8_CODCAV'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DA3->DA3_DESC'														, ; //X7_REGRA
	'DF8_MODCAV'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'DA3'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('DA3')+M->DF8_CODCAV"										, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
EndIF
                               
	aAdd( aSX7, { ;
	'DF8_ROTA'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("DA8",1,xFilial("DA8")+M->DF8_ROTA,"DA8_DESC")'		, ; //X7_REGRA
	'DF8_DESROT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

	aAdd( aSX7, { ;
	'DF8_ROTA'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'Posicione("DA8",1,xFilial("DA8")+M->DF8_ROTA,"DA8_SERTMS")'	, ; //X7_REGRA
	'DF8_SERTMS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

If SX7->(!dbSeek("DF8_FILVGE"))
	aAdd( aSX7, { ;
	'DF8_FILVGE'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Space(Len(DF8->DF8_NUMVGE))'										, ; //X7_REGRA
	'DF8_NUMVGE'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'Empty(M->DF8_NUMVGE)'												} ) //X7_CONDIC
EndIf

Return aClone( aSX7 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS168SIX ³ Autor ³Katia                  ³ Data ³ 31.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do  SIX                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS168SIX()
Local aSIX      := {}

dbSelectArea("SIX")
dbSetOrder(1)

//Apaga índices 4 e 5 da Tabela DF8, pois o indice 4 foi excluido devido inclusao da tabela DDZ.
If SIX->(dbSeek("DF84")) .And. Alltrim(SIX->CHAVE) == "DF8_FILIAL+DF8_CODVEI+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG"
	RecLock("SIX", .F. )
	DbDelete()
	MsUnlock() 
EndIf

If SIX->(dbSeek("DF85")) .And. Alltrim(SIX->CHAVE) == "DF8_FILIAL+DTOS(DF8_DATGER)+DF8_HORGER"
	RecLock("SIX", .F. )
	DbDelete()
	MsUnlock() 
EndIf
//-----

// Tabela DT6

aAdd( aSIX, { ;
	'DT6'																	, ; //INDICE
	'E'																		, ; //ORDEM
	'DT6_FILIAL+DTOS(DT6_PRZENT)'										, ; //CHAVE
	'Prz.Entrega'															, ; //DESCRICAO
	'Plz.Entrega'															, ; //DESCSPA
	'Deliv. term'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

// Tabela DD9
aAdd( aSIX, { ;
	'DD9'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DD9_FILIAL+DD9_FILORI+DD9_NUMPRG+DD9_SEQPRG+DD9_ITEM', 				; //CHAVE
	'Fil.Origem + N. Carregto + Seq.Prg + Item'								, ; //DESCRICAO
	'Suc.Origen + N. Cargam + Sec.Prg + Item'  								, ; //DESCSPA
	'Src Branch + Shipment No + Prog.Sequnc + Item' 						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


// Tabela DF8
aAdd( aSIX, { ;
	'DF8'																		, ; //INDICE
	'1'																			, ; //ORDEM
	'DF8_FILIAL+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG'								, ; //CHAVE
	'Fil. Origem + Prg Carregto + Seq.Prg'										, ; //DESCRICAO
	'Suc Origen + Prg Cargam + Sec.Prg'											, ; //DESCSPA
	'Src Branch + Shipm. Sch.+ Prog.Sequnc'										, ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DF8'																			, ; //INDICE
	'3'																				, ; //ORDEM
	'DF8_FILIAL+DF8_SERTMS+DF8_TIPTRA+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG'	, ; //CHAVE
	'Serv.Transp. + Tipo Transp. + Fil. Origem + Prg Carregto + Seq.Prg'	, ; //DESCRICAO
	'Serv.Transp. + Tipo Transp. + Suc Origen + Prg Cargam + Sec.Prg'		, ; //DESCSPA
	'Transp.Serv. + Transp. Type + Src Branch + Shipm. Sch. + Prg.Seq'		, ; //DESCENG
	'S'																				, ; //PROPRI
	''																				, ; //F3
	''																				, ; //NICKNAME
	'S'																				} ) //SHOWPESQ

	
aAdd( aSIX, { ;
	'DF8'																		, ; //INDICE
	'4'																			, ; //ORDEM
	'DF8_FILIAL+DTOS(DF8_DATGER)+DF8_HORGER+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG'	, ; //CHAVE
	'Data Geracao + Data Geracao + Fil. Origem + Prg Carregto + Seq.Prg'	   , ; //DESCRICAO
	'Fecha Gener. + Gener. Date + Suc Origen + Prg Cargam + Sec.Prg'	       , ; //DESCSPA
	'Hora Gener.  + Gener. Time + Src Branch + Shipm. Sch. + Prg.Seq '	       , ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DDZ'																		, ; //INDICE
	'1'																			, ; //ORDEM
	'DDZ_FILIAL+DDZ_FILORI+DDZ_NUMPRG+DDZ_SEQPRG+DDZ_CODVEI'			, ; //CHAVE
	'Fil. Origem + Prg Carregto + Seq.Prg + Cod.Veiculo'					, ; //DESCRICAO
	'Suc Origen + Prg Cargam + Sec.Prg + Cod.Vehiculo'					, ; //DESCSPA
	'Src Branch + Shipm. Sch.+ Prog.Sequnc + Vehic.Code'					, ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

aAdd( aSIX, { ;
	'DDZ'																		, ; //INDICE
	'2'																			, ; //ORDEM
	'DDZ_FILIAL+DDZ_CODVEI+DDZ_FILORI+DDZ_NUMPRG+DDZ_SEQPRG'					, ; //CHAVE
	'Cod.Veiculo + Fil. Origem + Prg Carregto + Seq.Prg '						, ; //DESCRICAO
	'Cod.Vehiculo + Suc Origen + Prg Cargam + Sec.Prg '							, ; //DESCSPA
	'Vehic.Code + Src Branch + Shipm. Sch.+ Prog.Sequnc '						, ; //DESCENG
	'S'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ

Return ( aSIX )	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS168SX2 ³ Autor ³Katia                  ³ Data ³ 31.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executado a partir do TMSP11R1
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS168SX2()                   
Local lDF8Seq:= .F.

//-- Executado a partir do TMSP11R1, apos a criacao do novo campo DF8_SEQPRG e DD9_SEQPRG

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->( MsSeek( "DF8_SEQPRG" ) ) 
	lDF8Seq:= .T.
EndIf

If lDF8Seq           
	SX2->(dbSetOrder(1))
	If SX2->(dbSeek("DF8"))
		If !(AllTrim(SX2->X2_UNICO) == 'DF8_FILIAL+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG')
			RecLock("SX2",.F.)
			SX2->X2_UNICO := 'DF8_FILIAL+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG'	
			MsUnLock()
		EndIf
	EndIf
	
	If SX2->(dbSeek("DD9"))
		If !(AllTrim(SX2->X2_UNICO) == 'DD9_FILIAL+DD9_FILORI+DD9_NUMPRG+DD9_SEQPRG+DD9_ITEM')
			RecLock("SX2",.F.)
			SX2->X2_UNICO := 'DD9_FILIAL+DD9_FILORI+DD9_NUMPRG+DD9_SEQPRG+DD9_ITEM'	
			MsUnLock()
		EndIf
	EndIf
Else     
	//--- Corrige SX2 caso tenha atualizado indevidamente sem a criação do campo DF8_SEQPRG
	SX2->(dbSetOrder(1))
	If SX2->(dbSeek("DF8"))
		If AllTrim(SX2->X2_UNICO) == 'DF8_FILIAL+DF8_FILORI+DF8_NUMPRG+DF8_SEQPRG'
			RecLock("SX2",.F.)
			SX2->X2_UNICO := 'DF8_FILIAL+DF8_FILORI+DF8_NUMPRG'	
			MsUnLock()
		EndIf
	EndIf
	
	If SX2->(dbSeek("DD9"))
		If AllTrim(SX2->X2_UNICO) == 'DD9_FILIAL+DD9_FILORI+DD9_NUMPRG+DD9_SEQPRG+DD9_ITEM'
			RecLock("SX2",.F.)
			SX2->X2_UNICO := 'DD9_FILIAL+DD9_FILORI+DD9_NUMPRG+DD9_ITEM'	
			MsUnLock()
		EndIf
	EndIf
EndIf 
           
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TM168SX22 ³ Autor ³Katia                  ³ Data ³ 31.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do  SX2                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TM168SX22()                   

Local aSX2 := {}
Local cEmpr     := ""
Local cPath     := ""

DbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

// Tabela DDZ
aAdd( aSX2, { ;
	'DDZ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'DDZ'+cEmpr															, ; //X2_ARQUIVO
	'Complemento da Prog.Carreg.'										, ; //X2_NOME
	''																		, ; //X2_NOMESPA
	''																		, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'DDZ_FILIAL+DDZ_FILORI+DDZ_NUMPRG+DDZ_SEQPRG+DDZ_CODVEI'		, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	43																		} ) //X2_MODULO

Return aSX2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Katia                  ³ Data ³ 31.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
Local aHlpPor := {}
Local aHlpIng := {}
Local aHlpEsp := {}

aHlpPor := { "Programação já Efetivada! "                       , ""                                            , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡Programacion ya efectuada!"                      , ""                                            , ""                           }
PutHelp("PTMSA14601"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)                                         

aHlpPor := { "Não foram encontrados Documentos para o"          , "critério de seleção"                         , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "No se encontraron documentos para el criterio"    , "de seleccion"                                , ""                           }
PutHelp("PTMSA14602"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Não foram encontradas rotas que atendam aos"      , "documentos selecionados!"                    , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡No se encontraron rutas que respondan a los"     , "documentos seleccionados!"                   , ""                           }
PutHelp("PTMSA14603"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Já existem 2 carretas selecionadas!"              , ""                                            , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡Ya existen dos acoplados seleccionados!"         , ""                                            , ""                           }
PutHelp("PTMSA14604"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)                                                  

aHlpPor := { "Veículo com capacidade insuficiente para"         , "transportar os Documentos selecionados!"     , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡Vehículo con capacidad insuficiente para"        , "transportar los documentos seleccionados!"   , ""                           }
PutHelp("PTMSA14605"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Conjunto com capacidade insuficiente para"        , "transportar os Documentos selecionados!"     , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡Conjunto con capacidad insuficiente para"        , "transportar los documentos seleccionados!"   , ""                           }
PutHelp("PTMSA1406"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "O veículo selecionado para efetuar a"     , "viagem não está na filial!"                         , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡El vehiculo seleccionado para efectuar el viaje,", "no esta en la sucursal!"                     , ""                           }
PutHelp("PTMSA14607"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Não é possivel efetivar uma programação de"       , "carregamento, com veículo genérico!"         , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡No es posible efectuar una programacion de"      , "carga, con vehiculo generico!"               , ""                           }
PutHelp("PTMSA14608"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Não é possivel efetivar uma programação de"       , "carregamento, com motorista genérico!"       , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "¡No es posible efectuar una programacion de"      , "carga, con conductor generico!"              , ""                           }
PutHelp("PTMSA14609"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "A Data e Hora para programação, deve ser"         , "superior a Data e Hora prevista para chegada", "do veículo na filial."      }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { ""                                                 , ""                                            , ""                           }
PutHelp("PTMSA14610"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Não foram encontradas Programações de"            , "Carregamento para o critério de seleção"     , ""                           }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { "No se encontraron programación de carga"          , "para el criterio de seleccion"               , ""                           }
PutHelp("PTMSA14611"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Não é possivel efetivar uma Programação de"       , "Carregamento, sem informar o Veículo"        , "para execução da viagem!"   }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { ""                                                 , ""                                            , ""                           }
PutHelp("PTMSA14612"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Não é possivel efetivar uma Programação de"       , "Carregamento, sem informar o Motorista"      , "para execução da viagem!"   }
aHlpIng := { ""                                                 , ""                                            , ""                           }
aHlpEsp := { ""                                                 , ""                                            , ""                           }
PutHelp("PTMSA14613"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

aHlpPor := { "Não há documentos selecionados para","efetuar o carregamento."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14614"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)     

aHlpPor := { "Documento já consta em uma programação!"}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14615"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)     

aHlpPor := { "O Descarregamento somente poderá ser efetuado ","no Veiculo/e ou Programação do Documento."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14616"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)     

aHlpPor := { "Rotas somente é habilitada quando o", "parametro 'Selecao por:' estiver ","configurado para 'Rotas'."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14617"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)     

aHlpPor := { "Servico Adicional não está habilitado.","Não é permitido selecionar Serviços de "}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14618"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Verifique o parametro do Servico","Adicional na Viagem."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA14618"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Não é permitido selecionar documentos", "com Servicos de Transporte diferentes."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14619"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Não é permitido carregar documentos", "com Servicos de Transporte diferentes."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14620"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Veiculo inválido!"}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14621"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Somente é permitido informar Veiculo","da categoria 'Cavalo'"}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA14621"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Nro de Programação Temporaria Invalido!"}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14622"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Informe um Nro de Programacao","Temporario existente na Programação."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA14622"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Na Alteração, não é permitido efetuar","o Carregamento/Descarregamento do"," Veiculo."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14623"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
aHlpPor := { "Selecione a opcao Carregar ou","Descarregar da Programação."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("STMSA14623"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)
 
aHlpPor := { "Rota não pertence ao Serviço de","Transporte e ou Tipo de Transporte","da Programação."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14624"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Nao é permitido carregar em ","veiculo da categoria 'Cavalo'. ","Selecione outro veiculo."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14625"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)     

aHlpPor := { "O veiculo da viagem não é o ","mesmo que o veiculo da ","programação."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14626"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

aHlpPor := { "Manutenções permitidas apenas para","programação com status - Em aberto."}
aHlpIng := { ""  , ""  , "" }
aHlpEsp := { ""  , ""  , "" }
PutHelp("PTMSA14627"  ,aHlpPor ,aHlpIng ,aHlpEsp ,.T.)

PutSx1Help("P.TMSA14601.",{'Informe a data inicial para previsão de','entrega.'},{},{})
PutSx1Help("P.TMSA14602.",{'Informe a data final para previsão de','entrega.'},{},{})
PutSx1Help("P.TMSA14603.",{'Informe a data inicial da emissão da', 'Nota Fiscal. '},{},{})
PutSx1Help("P.TMSA14604.",{'Informe a data final da emissão da', 'Nota Fiscal. '},{},{})
PutSx1Help("P.TMSA14605.",{'Informe a prioriadade inicial.'},{},{})
PutSx1Help("P.TMSA14606.",{'Informe a prioriadade final.'},{},{})
PutSx1Help("P.TMSA14607.",{'Informe o cliente inicial.'},{},{})
PutSx1Help("P.TMSA14608.",{'Informe a loja inicial.'},{},{})
PutSx1Help("P.TMSA14609.",{'Informe o cliente final.'},{},{})
PutSx1Help("P.TMSA14610.",{'Informe a loja final.'},{},{})
PutSx1Help("P.TMSA14611.",{'Informe o tipo de cliente.'},{},{})
PutSx1Help("P.TMSA14612.",{'Informe a região de origem inicial.'},{},{})
PutSx1Help("P.TMSA14613.",{'Informe a região de origem final.'},{},{})
PutSx1Help("P.TMSA14614.",{'Informe a região de destino inicial.'},{},{})
PutSx1Help("P.TMSA14615.",{'Informe a região de destino final.'},{},{})
PutSx1Help("P.TMSA14616.",{'Informe o status dos veiculos para seleção.'},{},{})
PutSx1Help("P.TMSA14617.",{'Informe a Rota inicial para programação','de carregamento.'},{},{})
PutSx1Help("P.TMSA14618.",{'Informe a Rota final para programação', 'de carregamento.'},{},{})
PutSx1Help("P.TMSA14619.",{'Informar se serão visualizados os','Documentos Bloqueados.'},{},{})
PutSx1Help("P.TMSA14620.",{'Selecione as Filiais de Destino.'},{},{})
PutSx1Help("P.TMSA14621.",{'Informar se serão visualizados os','Documentos de Cliente ou Documentos de','Transporte.'},{},{})
PutSx1Help("P.TMSA14622.",{'Informe os tipos de agendamento','inicial.','0=Prioridade Cliente','1=Prioridade Transportador','2=Cliente','3=Transportador','4=Aguardando Agendamento'},{},{})
PutSx1Help("P.TMSA14623.",{'Informe os tipos de agendamento final.','0=Prioridade Cliente','1=Prioridade Transportador','2=Cliente','3=Transportador','4=Aguardando Agendamento'},{},{})
PutSx1Help("P.TMSA14624.",{'Informe a prioridade de Agendamento de','Entrega Inicial.  '},{},{})
PutSx1Help("P.TMSA14625.",{'Informe a prioridade de Agendamento de','Entrega Final.  '},{},{})
PutSx1Help("P.TMSA14626.",{'Informe o Serviço de Transporte Inicial.'},{},{})
PutSx1Help("P.TMSA14627.",{'Informe o Serviço de Transporte Final.'},{},{})
PutSx1Help("P.TMSA14628.",{'Informe o Tipo de Transporte.'},{},{})

//--- Help de Campos
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpPor, 'Nro Sequencial da Programação.' )
PutHelp( "PDF8_SEQPRG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Veiculo.' )
PutHelp( "PDF8_CODVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Modelo do Veiculo.' )
PutHelp( "PDF8_MODVEI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := { 'Informe o Codigo do Veiculo da',' Categoria Cavalo.' }   
PutHelp( "PDF8_CODCAV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Modelo do Veiculo da Categoria','Cavalo.' }
PutHelp( "PDF8_MODCAV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Informe Filial da Viagem','Original para interligar a viagem.' }   
PutHelp( "PDF8_FILVGE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Informe o Nro da Viagem Original','para interligar a viagem.'}
PutHelp( "PDF8_NUMVGE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}   
aAdd( aHlpPor, 'Qtde de Doctos de Transporte.'  )
PutHelp( "PDF8_QTDDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Qtde de Doctos de Coleta.'  )
PutHelp( "PDF8_QTDCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}   
aAdd( aHlpPor, 'Volumes dos Doctos de Coleta.'  )
PutHelp( "PDF8_VOLCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Peso dos Doctos de Coleta.' )
PutHelp( "PDF8_PESCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}   
aAdd( aHlpPor, 'Peso Cubado dos Doctos de Coleta.'  )
PutHelp( "PDF8_PM3COL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Valor da Mercadoria dos Doctos','de Coleta.' }   
PutHelp( "PDF8_VLMCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Valor do Frete dos Doctos','de Coleta.'}   
PutHelp( "PDF8_VLFCOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Qtde de Doctos de Entrega.'  )
PutHelp( "PDF8_QTDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}   
aAdd( aHlpPor, 'Volumes dos Doctos de Entrega.'  )
PutHelp( "PDF8_VOLENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Peso dos Doctos de Entrega.' )
PutHelp( "PDF8_PESENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Peso Cubado dos Doctos de','Entrega.'}   
PutHelp( "PDF8_PM3ENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Valor da Mercadoria dos Doctos','de Entrega.'}   
PutHelp( "PDF8_VLMENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Valor do Frete dos Doctos','de Entrega.'}   
PutHelp( "PDF8_VLFENT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Qtde de Doctos de Transferencia.'  )
PutHelp( "PDF8_QTDTRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Volumes dos Doctos de','Transferencia.' }   
PutHelp( "PDF8_VOLTRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Peso dos Doctos de ','Transferencia.'}
PutHelp( "PDF8_PESTRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Peso Cubado dos Doctos de','Transferencia.'}   
PutHelp( "PDF8_PM3TRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Valor da Mercadoria dos Doctos','de Transferencia.'}   
PutHelp( "PDF8_VLMTRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := { 'Valor do Frete dos Doctos','de Transferencia.' }   
PutHelp( "PDF8_VLFTRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := { 'Rota que determina a trajetória','da viagem.'}
PutHelp( "PDF8_ROTA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Data de Início previsto para viagem.' )
PutHelp( "PDF8_DATGER", aHlpPor, aHlpEng, aHlpSpa, .T. )
          
aHlpPor := {}
aAdd( aHlpPor, 'Horário de Início previsto para viagem.' )
PutHelp( "PDF8_HORGER", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nro Sequencial da Programação.' )
PutHelp( "PDD9_SEQPRG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Cliente Destinatario.' )
PutHelp( "PDD9_CLIDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Loja do Cliente Destinatario.' )
PutHelp( "PDD9_LOJDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Cliente Destinatario.' )
PutHelp( "PDD9_NOMDES", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Servico de Transporte.' )
PutHelp( "PDD9_SERTMS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Filial da Solicitação de Coleta.' )
PutHelp( "PDD9_FILCFS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Numero da Solicitação de Coleta.' )
PutHelp( "PDD9_NUMSOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia de Entrega dos Doctos.' )
PutHelp( "PDD9_SEQUEN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := { 'Informe o Codigo do Servico de','Transporte.'}
PutHelp( "PDA3_SERTMS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {'Informe a Descrição do Servico','de Transporte.'}
PutHelp( "PDA3_DESSVT", aHlpPor, aHlpEng, aHlpSpa, .T. )

                                                           
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS168SX1 ³ Autor ³Katia                  ³ Data ³ 31.10.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do sx1                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS168SX1()
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aSX1     := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )
Local aPerg    := {}
Local nX       := 0


aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//--- Exclui os perguntes antigos
Aadd(aPerg,"TMSA146")             
Aadd(aPerg,"TMSA146A")
Aadd(aPerg,"TMSA146B")

SX1->(dbSetOrder(1))
For nX := 1 To Len(aPerg)
	If SX1->(dbSeek(Padr(aPerg[nX],Len(SX1->X1_GRUPO))+"01"))
		While SX1->(!Eof()) .And. SX1->X1_GRUPO == Padr(aPerg[nX],Len(SX1->X1_GRUPO)) 
			RecLock("SX1",.F.)
			SX1->(dbDelete())
			SX1->(dbCommit())
			MsUnLock()
			SX1->(dbSkip())
		EndDo
	EndIf			
Next nX      

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Data Previsão Entrega De ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Data Previsão Entrega Ate ?'											, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Data Emissão De ?'														, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH3'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Data Emissão Ate ?'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Prioridade De ?'														, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Prioridade Ate ?'														, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'mv_par06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Cliente De ?'															, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSX3("A1_COD")[1]														, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA1'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'001'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Loja De ?'																, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSX3("A1_LOJA")[1]													, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA1'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'002'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Cliente Até ?'															, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CH9'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSX3("A1_COD")[1]														, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA1'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'001'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Loja Até ?'															, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHA'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSX3("A1_LOJA")[1]													, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA1'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'002'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Tipo de Cliente ?'														, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHB'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	'Remetente'																, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Destinatário'															, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Devedor'																, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'Cálculo'																, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Região Origem De ?'													, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHC'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR12'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DUY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Região Origem Ate ?'													, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHD'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DUY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Região Destino De ?'													, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHE'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR14'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DUY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Região Destino Até ?'													, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHF'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR15'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DUY'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Exibir Veiculos ?'														, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHG'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	3																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR16'																, ; //X1_VAR01
	'Em Filial'																, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Da Filial Base'														, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Todos'																	, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Rota De ?'																, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHH'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSX3("DA8_COD")[1]													, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR17'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DU5'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'041'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'18'																	, ; //X1_ORDEM
	'Rota Ate ?'															, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHI'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	TamSX3("DA8_COD")[1]													, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR18'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DU5'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'041'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'19'																	, ; //X1_ORDEM
	'Listar Doctos Bloqueados ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHJ'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	3																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR19'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Ambos'																	, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'20'																	, ; //X1_ORDEM
	'Filiais de Destino ?'													, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHK'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	99																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'R'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR20'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'DTC_FILIAL'															, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'XM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'21'																	, ; //X1_ORDEM
	'Selecionar Documentos Por: ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHL'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	3																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR21'																, ; //X1_VAR01
	'NF Cliente'															, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Doc.Transporte'														, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Todos'																	, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'22'																	, ; //X1_ORDEM
	'Tipo de Agendamento De ?'												, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHM'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR22'																, ; //X1_VAR01
	'Priori. Cliente'														, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Priori. Transp.'														, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Cliente'																, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'Transportador'															, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	'Aguardando Agd.'														, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'23'																	, ; //X1_ORDEM
	'Tipo de Agendamento Até ?'												, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHN'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	4																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR23'																, ; //X1_VAR01
	'Priori. Cliente'														, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Priori. Transp.'														, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	'Cliente'																, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	'Transportador'															, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	'Aguardando Agd.'														, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'24'																	, ; //X1_ORDEM
	'Prioridade Ag. Entrega De ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHO'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR24'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DYK'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'25'																	, ; //X1_ORDEM
	'Prioridade Ag. Entrega Até ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHP'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR25'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DYK'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'26'																	, ; //X1_ORDEM
	'Serviço de Transporte De ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHQ'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR26'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DLH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'27'																	, ; //X1_ORDEM
	'Serviço de Transporte Até ?'											, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHR'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR27'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DLH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146'																, ; //X1_GRUPO
	'28'																	, ; //X1_ORDEM
	'Tipo de Transporte ?'													, ; //X1_PERGUNT
	'¿ ?'																	, ; //X1_PERSPA
	'?'																		, ; //X1_PERENG
	'MV_CHS'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR28'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'DLG'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
		

//
// Perguntas TMSA146C
//
aAdd( aSX1, { ;
	'TMSA146C'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Selecao por:'															, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	'Documentos'															, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Rota'																	, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'TMSA146C'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Validar na selecao dos Doctos?'										, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


// Atualizando dicionário
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )
	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aSX1[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI




RestArea( aAreaDic )
RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ TMS11R168DES  º Autor ³ TOTVS Protheusº Data ³  31/10/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Retorna a Descricao do Update                              ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ TMS11R168DES                                               ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R168DES()
Local aRet := {}

DbSelectArea("SX3")
DbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Projeto Lógico                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRet, "TMS11R168")
aAdd( aRet, "Programacao de Carregamento")
aAdd( aRet, SX3->(MsSeek('DF8_SEQPRG')) )  
AAdd( aRet, 'Projeto: M_DL_TMS001 IRM: PCREQ-130')
AAdd( aRet, '')        

Return( aRet )

