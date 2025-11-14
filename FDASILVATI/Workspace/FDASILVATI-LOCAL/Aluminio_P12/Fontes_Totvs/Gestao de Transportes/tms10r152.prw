#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³TMS10R149 ³Autor  ³ Raphael               ³Data  ³13/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajuste dos campo de posicionamento de ordem (EDI)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS10R152()
Local aRet      := {{},{},{},{},{},{},{}}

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

TMS10R152Des()        

aRet[3] := TMSAtuSX3()

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX3 ³ Autor ³Raphael                ³ Data ³13/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX3()
Local aSX3      := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->(DbSetOrder(2))                                

If MsSeek("DEO_POSORD")
	Aadd(aSX3,{	X3_ARQUIVO,;				//Arquivo
				X3_ORDEM,;					//Ordem
				X3_CAMPO,;					//Campo
				X3_TIPO,;					//Tipo
				2,;							//Tamanho
				X3_DECIMAL,;		   		//Decimal
				X3_TITULO,;					//Titulo
				X3_TITSPA,;					//Titulo SPA
				X3_TITENG,;					//Titulo ENG
				X3_DESCRIC,;				//Descricao
				X3_DESCSPA,;				//Descricao SPA
				X3_DESCENG,;				//Descricao ENG
				X3_PICTURE,;				//Picture
				X3_VALID,;					//VALID
				X3_USADO,;					//USADO
				X3_RELACAO,;				//RELACAO
				X3_F3,;	   					//F3
				X3_NIVEL,;					//NIVEL
				X3_RESERV,;					//RESERV
				X3_CHECK,;					//CHECK
				X3_TRIGGER,;				//TRIGGER
				X3_PROPRI,;					//PROPRI
				X3_BROWSE,;					//BROWSE
				X3_VISUAL,;					//VISUAL
				X3_CONTEXT,;				//CONTEXT
				X3_OBRIGAT,;				//OBRIGAT
				X3_VLDUSER,;				//VLDUSER
				X3_CBOX,;					//CBOX
				X3_CBOXSPA,;				//CBOX SPA
				X3_CBOXENG0,;				//CBOX ENG
				X3_PICTVAR,;				//PICTVAR
				X3_WHEN,;					//WHEN
				X3_INIBRW,;					//INIBRW
				X3_GRPSXG,;					//SXG
				X3_FOLDER,;					//FOLDER
				X3_PYME})					//PYME
EndIf

If MsSeek("DE1_POSORD")
	Aadd(aSX3,{	X3_ARQUIVO,;				//Arquivo
				X3_ORDEM,;					//Ordem
				X3_CAMPO,;					//Campo
				X3_TIPO,;					//Tipo
				2,;							//Tamanho
				X3_DECIMAL,;		   		//Decimal
				X3_TITULO,;					//Titulo
				X3_TITSPA,;					//Titulo SPA
				X3_TITENG,;					//Titulo ENG
				X3_DESCRIC,;				//Descricao
				X3_DESCSPA,;				//Descricao SPA
				X3_DESCENG,;				//Descricao ENG
				X3_PICTURE,;				//Picture
				X3_VALID,;					//VALID
				X3_USADO,;					//USADO
				X3_RELACAO,;				//RELACAO
				X3_F3,;	   					//F3
				X3_NIVEL,;					//NIVEL
				X3_RESERV,;					//RESERV
				X3_CHECK,;					//CHECK
				X3_TRIGGER,;				//TRIGGER
				X3_PROPRI,;					//PROPRI
				X3_BROWSE,;					//BROWSE
				X3_VISUAL,;					//VISUAL
				X3_CONTEXT,;				//CONTEXT
				X3_OBRIGAT,;				//OBRIGAT
				X3_VLDUSER,;				//VLDUSER
				X3_CBOX,;					//CBOX
				X3_CBOXSPA,;				//CBOX SPA
				X3_CBOXENG0,;				//CBOX ENG
				X3_PICTVAR,;				//PICTVAR
				X3_WHEN,;					//WHEN
				X3_INIBRW,;					//INIBRW
				X3_GRPSXG,;					//SXG
				X3_FOLDER,;					//FOLDER
				X3_PYME})					//PYME
EndIf

If MsSeek("DED_POSORD")
	Aadd(aSX3,{	X3_ARQUIVO,;				//Arquivo
				X3_ORDEM,;					//Ordem
				X3_CAMPO,;					//Campo
				X3_TIPO,;					//Tipo
				2,;							//Tamanho
				X3_DECIMAL,;		   		//Decimal
				X3_TITULO,;					//Titulo
				X3_TITSPA,;					//Titulo SPA
				X3_TITENG,;					//Titulo ENG
				X3_DESCRIC,;				//Descricao
				X3_DESCSPA,;				//Descricao SPA
				X3_DESCENG,;				//Descricao ENG
				X3_PICTURE,;				//Picture
				X3_VALID,;					//VALID
				X3_USADO,;					//USADO
				X3_RELACAO,;				//RELACAO
				X3_F3,;	   					//F3
				X3_NIVEL,;					//NIVEL
				X3_RESERV,;					//RESERV
				X3_CHECK,;					//CHECK
				X3_TRIGGER,;				//TRIGGER
				X3_PROPRI,;					//PROPRI
				X3_BROWSE,;					//BROWSE
				X3_VISUAL,;					//VISUAL
				X3_CONTEXT,;				//CONTEXT
				X3_OBRIGAT,;				//OBRIGAT
				X3_VLDUSER,;				//VLDUSER
				X3_CBOX,;					//CBOX
				X3_CBOXSPA,;				//CBOX SPA
				X3_CBOXENG0,;				//CBOX ENG
				X3_PICTVAR,;				//PICTVAR
				X3_WHEN,;					//WHEN
				X3_INIBRW,;					//INIBRW
				X3_GRPSXG,;					//SXG
				X3_FOLDER,;					//FOLDER
				X3_PYME})					//PYME
EndIf

If MsSeek("DEE_POSORD")
	Aadd(aSX3,{	X3_ARQUIVO,;				//Arquivo
				X3_ORDEM,;					//Ordem
				X3_CAMPO,;					//Campo
				X3_TIPO,;					//Tipo
				2,;							//Tamanho
				X3_DECIMAL,;		   		//Decimal
				X3_TITULO,;					//Titulo
				X3_TITSPA,;					//Titulo SPA
				X3_TITENG,;					//Titulo ENG
				X3_DESCRIC,;				//Descricao
				X3_DESCSPA,;				//Descricao SPA
				X3_DESCENG,;				//Descricao ENG
				X3_PICTURE,;				//Picture
				X3_VALID,;					//VALID
				X3_USADO,;					//USADO
				X3_RELACAO,;				//RELACAO
				X3_F3,;	   					//F3
				X3_NIVEL,;					//NIVEL
				X3_RESERV,;					//RESERV
				X3_CHECK,;					//CHECK
				X3_TRIGGER,;				//TRIGGER
				X3_PROPRI,;					//PROPRI
				X3_BROWSE,;					//BROWSE
				X3_VISUAL,;					//VISUAL
				X3_CONTEXT,;				//CONTEXT
				X3_OBRIGAT,;				//OBRIGAT
				X3_VLDUSER,;				//VLDUSER
				X3_CBOX,;					//CBOX
				X3_CBOXSPA,;				//CBOX SPA
				X3_CBOXENG0,;				//CBOX ENG
				X3_PICTVAR,;				//PICTVAR
				X3_WHEN,;					//WHEN
				X3_INIBRW,;					//INIBRW
				X3_GRPSXG,;					//SXG
				X3_FOLDER,;					//FOLDER
				X3_PYME})					//PYME
EndIf





Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS10R1Des ³ Autor ³Raphael               ³ Data ³13/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS10R152Des()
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
AAdd( aRet, 'TMS10R152')
AAdd( aRet, 'Ajusta campos de posicionamento de ordem (EDI)')
AAdd( aRet, Len(DE0->DE0_POSORD) <> 2 )
AAdd( aRet, 'SAU230 /000000003582009' )
AAdd( aRet, '' )

Return( aRet )


