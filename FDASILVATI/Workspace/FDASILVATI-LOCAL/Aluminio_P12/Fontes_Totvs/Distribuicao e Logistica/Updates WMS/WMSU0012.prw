#INCLUDE "Protheus.ch" 
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdWMS12 ³ Autor ³ Microsiga S/A         ³ Data ³21.06.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do WMS                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAWMS - Criacao do campo DC3_TIPREP - Tipo de Reposicao  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Criado novo campo Tipo Reposicao da Seq. de Abastecimento, permitindo  ³±±
±±³definir que na geracao de reabastecimento de enderecos do tipo Picking:³±±
±±³1. quantidade total do endereco de pulmao, ou seja,                    ³±±
±±³   baixar o palete completo.                                           ³±±
±±³2. quantidade suficiente (fracionado) para completar endereco          ³±±
±±³   de picking.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0012()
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
AAdd( aRet, 'WMSU0012')
AAdd( aRet, 'Criação do campo Tipo Reposição (DC3)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo DC3_TIPREP"};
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
Local cOrdem  := ''

DbSelectArea('SX3')
SX3->(DbSetOrder(2))

//-- Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("DC3_PERREP")) //Este campo e obrigatorio e permite alterar
	For n1Cnt := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(n1Cnt))
			cReserv := SX3->(FieldGet(n1Cnt))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(n1Cnt))
			cUsado  := SX3->(FieldGet(n1Cnt))
		EndIf
	Next
EndIf

//-- Criação de novos campos em uma tabela nova, verificando ordem
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("DC3"))
Do While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DC3"
	SX3->(dbSkip())
EndDo
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DC3"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	aAdd(aSX3,{ "DC3",;                    //Arquivo
					cOrdem,;                   //Ordem
					"DC3_TIPREP",;             //Campo
					"C",;                      //Tipo
					1,;                        //Tamanho
					0,;                        //Decimal
					"Tp. Repos.",;             //Titulo
					"Tp. Repos.",;             //Titulo SPA
					"Repl. Type",;             //Titulo ENG
					"Tipo Reposicao",;         //Descricao
					"Tipo Reposición",;        //Descricao SPA
					"Replacement Type",;       //Descricao ENG
					"9",;                      //Picture
					"Pertence('12')",;         //VALID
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
					"1=Norma;2=Completar",;    //CBOX
					"1=Norma;2=Completar",;    //CBOX SPA
					"1=Standard;2=Complete",;  //CBOX ENG
					"DLA30When()",;            //PICTVAR
					"",;                       //WHEN
					"",;                       //INIBRW
					"",;                       //SXG
					"",;                       //FOLDER
					"N"})                      //PYME
EndIf

Return (aSX3)
