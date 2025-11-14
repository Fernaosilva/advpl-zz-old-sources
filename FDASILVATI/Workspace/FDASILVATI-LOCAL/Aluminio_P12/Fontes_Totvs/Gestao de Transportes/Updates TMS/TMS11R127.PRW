#Include "Protheus.ch"
   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o:   ³TMS11R127 ³Autor: ³ Allan Nogueira        ³Data: ³31/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o:³ Ajuste nos campos DT4_ACRESC e DT4_DESC.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMS11R127()
Local aRet := { {}, {}, {}, {}, {}, {}, {} }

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
//Verifica se existe a tabela no SX3
SX3->(DbSetOrder(1))	
If SX3->(DBSeek("DT4"))
	aRet[3] := TMSAtuSX3()
EndIf

Return(aRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o:   ³TMSAtuSX3 ³Autor: ³ Allan Nogueira        ³Data: ³31/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o:³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSAtuSX3()
Local aSX3  := {}
                     
dbSelectArea("SX3") 
dbSetOrder(2)
If SX3->(DbSeek("DT4_ACRESC"))
	If SX3->X3_TAMANHO <> 15
		AAdd(aSX3,{	SX3->X3_ARQUIVO	,;		//Arquivo
			SX3->X3_ORDEM	,;		//Ordem
			SX3->X3_CAMPO	,;		//Campo
			SX3->X3_TIPO	,;		//Tipo
			15,;		//Tamanho
			SX3->X3_DECIMAL	,;		//Decimal
			SX3->X3_TITULO	,;		//Titulo
			SX3->X3_TITSPA	,; 		//Titulo SPA
			SX3->X3_TITENG	,;	    //Titulo ENG
			SX3->X3_DESCRIC	,;		//Descricao
			SX3->X3_DESCSPA	,;		//Descricao SPA
			SX3->X3_DESCENG	,; 	    //Descricao ENG           
			'@E 999,999,999.99999',;		//Picture
			SX3->X3_VALID	,;		//VALID
			SX3->X3_USADO	,;		//USADO
			SX3->X3_RELACAO	,;    	//RELACAO
			SX3->X3_F3		,;  	//F3
			SX3->X3_NIVEL	,;		//NIVEL
			SX3->X3_RESERV	,;		//RESERV
			SX3->X3_CHECK	,;		//CHECK
			SX3->X3_TRIGGER	,;		//TRIGGER
			SX3->X3_PROPRI	,;		//PROPRI
			SX3->X3_BROWSE	,;		//BROWSE
			SX3->X3_VISUAL	,;		//VISUAL
			SX3->X3_CONTEXT	,;		//CONTEXT
			SX3->X3_OBRIGAT	,;		//OBRIGAT
			SX3->X3_VLDUSER	,;		//VLDUSER
			SX3->X3_CBOX	,;		//CBOX
			SX3->X3_CBOXSPA	,;		//CBOX SPA
			SX3->X3_CBOXENG	,;		//CBOX ENG
			SX3->X3_PICTVAR	,;		//PICTVAR
			SX3->X3_WHEN	,;		//WHEN
			SX3->X3_INIBRW	,;		//INIBRW
			SX3->X3_GRPSXG	,;		//SXG
			SX3->X3_FOLDER	,;		//FOLDER
			SX3->X3_PYME})			//PYME
	EndIf
EndIf

If SX3->(DbSeek("DT4_DESC"))
	If SX3->X3_TAMANHO <> 15
		AAdd(aSX3,{	SX3->X3_ARQUIVO	,;		//Arquivo
			SX3->X3_ORDEM	,;		//Ordem
			SX3->X3_CAMPO	,;		//Campo
			SX3->X3_TIPO	,;		//Tipo
			15,;   //Tamanho
			SX3->X3_DECIMAL	,;		//Decimal
			SX3->X3_TITULO	,;		//Titulo
			SX3->X3_TITSPA	,; 		//Titulo SPA
			SX3->X3_TITENG	,;	    //Titulo ENG
			SX3->X3_DESCRIC	,;		//Descricao
			SX3->X3_DESCSPA	,;		//Descricao SPA
			SX3->X3_DESCENG	,; 	    //Descricao ENG           
			'@E 999,999,999.99999',;		//Picture
			SX3->X3_VALID	,;		//VALID
			SX3->X3_USADO	,;		//USADO
			SX3->X3_RELACAO	,;    	//RELACAO
			SX3->X3_F3		,;  	//F3
			SX3->X3_NIVEL	,;		//NIVEL
			SX3->X3_RESERV	,;		//RESERV
			SX3->X3_CHECK	,;		//CHECK
			SX3->X3_TRIGGER	,;		//TRIGGER
			SX3->X3_PROPRI	,;		//PROPRI
			SX3->X3_BROWSE	,;		//BROWSE
			SX3->X3_VISUAL	,;		//VISUAL
			SX3->X3_CONTEXT	,;		//CONTEXT
			SX3->X3_OBRIGAT	,;		//OBRIGAT
			SX3->X3_VLDUSER	,;		//VLDUSER
			SX3->X3_CBOX	,;		//CBOX
			SX3->X3_CBOXSPA	,;		//CBOX SPA
			SX3->X3_CBOXENG	,;		//CBOX ENG
			SX3->X3_PICTVAR	,;		//PICTVAR
			SX3->X3_WHEN	,;		//WHEN
			SX3->X3_INIBRW	,;		//INIBRW
			SX3->X3_GRPSXG	,;		//SXG
			SX3->X3_FOLDER	,;		//FOLDER
			SX3->X3_PYME})			//PYME
	EndIf
EndIf

                                       
Return( aSX3 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o   ³TMSR127Aut  ³Autor  ³ Allan Nogueira       ³Data: ³31/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o³ Mostra o update no TMSP11R1 Pendente/Executado              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
User Function TMSR127Aut()
Local lRet     := .F. 
Local aArea    := GetArea() 
Local aAreaSX3 := SX3->(GetArea())
If Select("SX3") >0
	dbSelectArea(aAreaSX3)
	SX3->(DbSetOrder(2))
	If 	TamSX3("DT4_ACRESC")[1] == 15 
		lRet := .T.
	EndIf
	RestArea(aAreaSX3)
	RestArea(aArea)
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o:   ³TMS11R127Des³Autor: ³ Allan Nogueira       ³Data: ³31/01/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o:³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMS11R127Des()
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
AAdd( aRet, 'TMS11R127' )
AAdd( aRet, 'Ajuste do campo DT4_ACRESC' )
AAdd( aRet, u_TMSR127Aut() )
AAdd( aRet, 'TGOVFO / 00000002527/2013' )
AAdd( aRet, 'AJUSTE DE CAMPO ACRESCIMO' )

Return( aRet )