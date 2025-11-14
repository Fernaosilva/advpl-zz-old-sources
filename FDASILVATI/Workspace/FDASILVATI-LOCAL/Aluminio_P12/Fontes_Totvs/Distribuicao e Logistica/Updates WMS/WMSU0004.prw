#INCLUDE "Protheus.ch" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0004()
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

//aRet[01] := UpdAtuSX2()
//aRet[02] := UpdAtuSIX()
aRet[03] := UpdAtuSX3()
//aRet[04] := UpdAtuSX5()
//aRet[05] := UpdAtuSX7()
//aRet[06] := UpdAtuSX9()
//aRet[07] := UpdAtuSXA()
//aRet[08] := UpdAtuSXB()
//aRet[09] := UpdAtuSX6()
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
AAdd( aRet, 'WMSU0004')
AAdd( aRet, 'Criação dos campos Quantidade EAN14 (SB5)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo B5_EAN141",;
				  "Criação do campo B5_EAN142",;
				  "Criação do campo B5_EAN143",;
				  "Criação do campo B5_EAN144",;
				  "Criação do campo B5_EAN145",;
				  "Criação do campo B5_EAN146",;
				  "Criação do campo B5_EAN147",;
				  "Criação do campo B5_EAN148"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3    := {}
Local n1Cnt   := 0
Local lRet    := .F.
Local cReserv := ''
Local cUsado  := ''
Local cOrdem  := 'ZZ'

DbSelectArea('SX3')
SX3->(DbSetOrder(2))

//-- Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("B5_COMPR")) //Este campo e somente visualizacao
	For n1Cnt := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(n1Cnt))
			cReserv := SX3->(FieldGet(n1Cnt))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(n1Cnt))
			cUsado  := SX3->(FieldGet(n1Cnt))
		EndIf
	Next
EndIf

//-- Criacao de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("SB5ZZ"),.T.)
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SB5"
	cOrdem  := SX3->X3_ORDEM
	lRet := .T.
EndIf
If lRet
	cOrdem := Soma1(cOrdem)
	AAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN141",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 1 EAN14",;            //Titulo
					"Ctd 1 EAN14",;            //Titulo SPA
					"Qtty 1 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN142",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 2 EAN14",;            //Titulo
					"Ctd 2 EAN14",;            //Titulo SPA
					"Qtty 2 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	AAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN143",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 3 EAN14",;            //Titulo
					"Ctd 3 EAN14",;            //Titulo SPA
					"Qtty 3 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN144",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 4 EAN14",;            //Titulo
					"Ctd 4 EAN14",;            //Titulo SPA
					"Qtty 4 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN145",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 5 EAN14",;            //Titulo
					"Ctd 5 EAN14",;            //Titulo SPA
					"Qtty 5 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN146",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 6 EAN14",;            //Titulo
					"Ctd 6 EAN14",;            //Titulo SPA
					"Qtty 6 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN147",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 7 EAN14",;            //Titulo
					"Ctd 7 EAN14",;            //Titulo SPA
					"Qtty 7 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME

	cOrdem := Soma1(cOrdem)
	aAdd(aSX3,{ "SB5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"B5_EAN148",;              //Campo
					"N",;                      //Tipo
					6,;                        //Tamanho
					0,;                        //Decimal
					"Qtd 8 EAN14",;            //Titulo
					"Ctd 8 EAN14",;            //Titulo SPA
					"Qtty 8 EAN14",;           //Titulo ENG
					"Indicador da qtd EAN14",; //Descricao
					"Indicador de ctd EAN14",; //Descricao SPA
					"EAN14 Qtty Indicator",;   //Descricao ENG
					"999999",;                 //Picture
					"POSITIVO()",;             //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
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
					"4",;                      //FOLDER
					"N"})                      //PYME
EndIf

Return (aSX3)