#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R151 ³Autor  ³ Vicco                 ³Data  ³ 04.04.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajuste do grupo dos campos DUL_CODRED e DUL_LOJRED         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R151()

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
//³ aRet[08] - Funcao especifica para ser executada durante o Update     ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMS11R151Des()

aRet[3] := TMS151SX3()

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS145SX3 ³ Autor ³ Vicco                 ³Data  ³ 04.04.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS151SX3()
Local aSX3    := {}
Local nTamCod := 0
Local nTamLoj := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->(DbSetOrder(2)) //X3_CAMPO
SX3->(dbSeek("A1_COD"))
nTamCod := SX3->X3_TAMANHO
SX3->(dbSeek("A1_LOJA"))
nTamLoj := SX3->X3_TAMANHO

If SX3->(MsSeek("DUL_CODRED"))
	AAdd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
				SX3->X3_ORDEM,;								//Ordem
				SX3->X3_CAMPO,;								//Campo
				SX3->X3_TIPO,;								//Tipo
				nTamCod,;									//Tamanho
				0,;			 								//Decimal
				SX3->X3_TITULO,;							//Titulo
				SX3->X3_TITSPA,; 							//Titulo SPA
				SX3->X3_TITENG,;	    					//Titulo ENG
				SX3->X3_DESCRIC,;							//Descricao
				SX3->X3_DESCSPA,;							//Descricao SPA
				SX3->X3_DESCENG,; 	  						//Descricao ENG
				SX3->X3_PICTURE,;							//Picture
				SX3->X3_VALID,;								//VALID
				SX3->X3_USADO,;								//USADO
				SX3->X3_RELACAO,;    						//RELACAO
				SX3->X3_F3,;  								//F3
				SX3->X3_NIVEL,;		    					//NIVEL
				SX3->X3_RESERV,;							//RESERV
				SX3->X3_CHECK,;								//CHECK
				SX3->X3_TRIGGER,;							//TRIGGER
				SX3->X3_PROPRI,;							//PROPRI
				SX3->X3_BROWSE,;							//BROWSE
				SX3->X3_VISUAL,;							//VISUAL
				SX3->X3_CONTEXT,;							//CONTEXT
				SX3->X3_OBRIGAT,;							//OBRIGAT
				SX3->X3_VLDUSER,;							//VLDUSER
				SX3->X3_CBOX,;    					    	//CBOX
				SX3->X3_CBOXSPA,;  						    //CBOX SPA
				SX3->X3_CBOXENG,;  						    //CBOX ENG
				SX3->X3_PICTVAR,;							//PICTVAR
				SX3->X3_WHEN,;								//WHEN
				SX3->X3_INIBRW,;							//INIBRW
				"001",;										//SXG
				SX3->X3_FOLDER,;							//FOLDER
				SX3->X3_PYME})		   						//PYME
EndIf
If SX3->(MsSeek("DUL_LOJRED"))
	AAdd(aSX3,{	SX3->X3_ARQUIVO,;							//Arquivo
				SX3->X3_ORDEM,;								//Ordem
				SX3->X3_CAMPO,;								//Campo
				SX3->X3_TIPO,;								//Tipo
				nTamLoj,;									//Tamanho
				0,;			 								//Decimal
				SX3->X3_TITULO,;							//Titulo
				SX3->X3_TITSPA,; 							//Titulo SPA
				SX3->X3_TITENG,;	    					//Titulo ENG
				SX3->X3_DESCRIC,;							//Descricao
				SX3->X3_DESCSPA,;							//Descricao SPA
				SX3->X3_DESCENG,; 	  						//Descricao ENG
				SX3->X3_PICTURE,;							//Picture
				SX3->X3_VALID,;								//VALID
				SX3->X3_USADO,;								//USADO
				SX3->X3_RELACAO,;    						//RELACAO
				SX3->X3_F3,;  								//F3
				SX3->X3_NIVEL,;		    					//NIVEL
				SX3->X3_RESERV,;							//RESERV
				SX3->X3_CHECK,;								//CHECK
				SX3->X3_TRIGGER,;							//TRIGGER
				SX3->X3_PROPRI,;							//PROPRI
				SX3->X3_BROWSE,;							//BROWSE
				SX3->X3_VISUAL,;							//VISUAL
				SX3->X3_CONTEXT,;							//CONTEXT
				SX3->X3_OBRIGAT,;							//OBRIGAT
				SX3->X3_VLDUSER,;							//VLDUSER
				SX3->X3_CBOX,;    					    	//CBOX
				SX3->X3_CBOXSPA,;  						    //CBOX SPA
				SX3->X3_CBOXENG,;  						    //CBOX ENG
				SX3->X3_PICTVAR,;							//PICTVAR
				SX3->X3_WHEN,;								//WHEN
				SX3->X3_INIBRW,;							//INIBRW
				"002",;										//SXG
				SX3->X3_FOLDER,;							//FOLDER
				SX3->X3_PYME})		   						//PYME
EndIf

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMS11R151Des³Autor  ³ Vicco               ³Data  ³ 04.04.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R151Des()
Local aRet    := {}
Local nTamCod := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2)) //X3_CAMPO
SX3->(dbSeek("A1_COD"))
nTamCod := SX3->X3_TAMANHO

AAdd( aRet, 'TMS11R151' )
AAdd( aRet, 'Grupo dos campos DUL_CODRED e DUL_LOJRED' )
AAdd( aRet, SX3->(MsSeek('DUL_CODRED')) .And. (SX3->X3_TAMANHO == nTamCod) )
AAdd( aRet, 'TPAUZW' )
AAdd( aRet, '' )
Return( aRet )
