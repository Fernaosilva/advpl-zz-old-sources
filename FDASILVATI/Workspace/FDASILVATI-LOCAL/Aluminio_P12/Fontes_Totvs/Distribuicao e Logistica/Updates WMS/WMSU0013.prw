#INCLUDE "Protheus.ch" 
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdWMS13 ³ Autor ³ Microsiga S/A         ³ Data ³21.06.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do WMS                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAWMS - Criacao do campo SD1_NORMA / DCF_NORMA           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Criado do campo Codigo da Norma variavel para ser informado na entrada.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0013()
Local aRet := { {}, {}, {}, {}, {}, {}, {}, {}, {}, {} }

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - Array com os dados SX2
//-- aRet[02] - Array com os dados SIX
//-- aRet[03] - Array com os dados SX3
//-- aRet[04] - Array com os dados SX5
//-- aRet[05] - Array com os dados SX7
//-- aRet[06] - Array com os dados SX9
//-- aRet[07] - Array com os dados SXA
//-- aRet[08] - Array com os dados SXB
//-- aRet[09] - Array com os dados SX6
//-- aRet[10] - Array com as rotina pós Update

//aRet[1] := UpdAtuSX2()
//aRet[2] := UpdAtuSIX()
aRet[3] := UpdAtuSX3()
//aRet[4] := UpdAtuSX5()
//aRet[5] := UpdAtuSX7()
//aRet[7] := UpdAtuSXA()
//aRet[8] := UpdAtuSXB()
//aRet[9] := UpdAtuSX6()
//aRet[10] := UpdAtuRot()

Return( aRet )

//--------------------------------------------------------------------
// Função de validação do update de dicionários para compatibilização
//--------------------------------------------------------------------
Static Function UpdGetInfo()
Local aRet := {}

//-- ESTRUTURA DO ARRAY aRET:
//-- aRet[01] - (C) Nome da Function
//-- aRet[02] - (C) Descritivo do Update
//-- aRet[03] - (C) Numero do Chamado
//-- aRet[04] - (C) Update pré-requisito
//-- aRet[05] - (A) Array contendo o Help 
AAdd( aRet, 'WMSU0013')
AAdd( aRet, 'Criação do campo Norma Entrada (SD1,DCF)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo D1_CODNOR",;
				  "Criação do campo DCF_CODNOR"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3    := {}
Local n1Cnt   := 0
Local nRecSX3 := 0
Local lRet    := .F.
Local cReserv := ""
Local cUsado  := ""
Local cOrdem  := ""

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("DC3_DESNOR")) //Este campo NAO eh obrigatorio e permite alterar
	For n1Cnt := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(n1Cnt))
			cReserv := SX3->(FieldGet(n1Cnt))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(n1Cnt))
			cUsado  := SX3->(FieldGet(n1Cnt))
		EndIf
	Next
EndIf

If SX3->(MsSeek("DC3_CODNOR")) //Este campo NAO eh obrigatorio e permite alterar
	nRecSX3 := SX3->(Recno())
EndIf

//-- Criacao de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("SD1ZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=="SD1"
	cOrdem := Soma1(SX3->X3_ORDEM)
	lRet   := .T.
EndIf
If lRet
	SX3->(dbGoto(nRecSX3))
	aAdd(aSX3,{"SD1",;            //Arquivo
		cOrdem,;                   //Ordem
		"D1_CODNOR",;              //Campo
		SX3->X3_TIPO,;             //Tipo
		SX3->X3_TAMANHO,;          //Tamanho
		SX3->X3_DECIMAL,;          //Decimal
		SX3->X3_TITULO,;           //Titulo
		SX3->X3_TITSPA,;           //Titulo SPA
		SX3->X3_TITENG,;           //Titulo ENG
		SX3->X3_DESCRIC,;          //Descricao
		SX3->X3_DESCSPA,;          //Descricao SPA
		SX3->X3_DESCENG,;          //Descricao ENG
		SX3->X3_PICTURE,;          //Picture
		SX3->X3_VALID,;            //VALID
		cUsado,;                   //USADO
		"",;                       //RELACAO
		SX3->X3_F3,;               //F3
		1,;                        //NIVEL
		cReserv,;                  //RESERV
		"",;                       //CHECK
		"",;                       //TRIGGER
		"",;                       //PROPRI
		"N",;                      //BROWSE
		"A",;                      //VISUAL
		"R",;                      //CONTEXT
		"",;                       //OBRIGAT
		"",;                       //VLDUSER
		"",;                       //CBOX
		"",;                       //CBOX SPA
		"",;                       //CBOX ENG
		"",;                       //PICTVAR
		"",;                       //WHEN
		"",;                       //INIBRW
		"",;                       //SXG
		"",;                       //FOLDER
		"N"})                      //PYME
EndIf

//-- Criacao de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("DCFZZ",.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=="DCF"
	cOrdem := Soma1(SX3->X3_ORDEM)
	lRet   := .T.
EndIf
If lRet
	SX3->(dbGoto(nRecSX3))
	aAdd(aSX3,{"DCF",;            //Arquivo
		cOrdem,;                   //Ordem
		"DCF_CODNOR",;             //Campo
		SX3->X3_TIPO,;             //Tipo
		SX3->X3_TAMANHO,;          //Tamanho
		SX3->X3_DECIMAL,;          //Decimal
		SX3->X3_TITULO,;           //Titulo
		SX3->X3_TITSPA,;           //Titulo SPA
		SX3->X3_TITENG,;           //Titulo ENG
		SX3->X3_DESCRIC,;          //Descricao
		SX3->X3_DESCSPA,;          //Descricao SPA
		SX3->X3_DESCENG,;          //Descricao ENG
		SX3->X3_PICTURE,;          //Picture
		SX3->X3_VALID,;            //VALID
		cUsado,;                   //USADO
		"",;                       //RELACAO
		SX3->X3_F3,;               //F3
		1,;                        //NIVEL
		cReserv,;                  //RESERV
		"",;                       //CHECK
		"",;                       //TRIGGER
		"",;                       //PROPRI
		"N",;                      //BROWSE
		"A",;                      //VISUAL
		"R",;                      //CONTEXT
		"",;                       //OBRIGAT
		"",;                       //VLDUSER
		"",;                       //CBOX
		"",;                       //CBOX SPA
		"",;                       //CBOX ENG
		"",;                       //PICTVAR
		"",;                       //WHEN
		"",;                       //INIBRW
		"",;                       //SXG
		"",;                       //FOLDER
		"N"})                      //PYME
EndIf

Return (aSX3)
