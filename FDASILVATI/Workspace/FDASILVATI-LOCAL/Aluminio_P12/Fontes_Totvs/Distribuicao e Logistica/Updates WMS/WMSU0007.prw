#Include 'Protheus.ch' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0007()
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
AAdd( aRet, 'WMSU0007')
AAdd( aRet, 'Criação do campo Formula (AAO)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo AAO_FORMUL"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3     := {}
Local n1Cnt    := 0
Local lRet     := .F.
Local cReserv  := ''
Local cUsado   := ''
Local cOrdem   := ''

DbSelectArea('SX3')
SX3->(DbSetOrder(2))

//-- Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek('A1_FORMVIS'))
	For n1Cnt := 1 To SX3->(FCount())
		If 'X3_RESERV' $ SX3->(FieldName(n1Cnt))
			cReserv := SX3->(FieldGet(n1Cnt))
		EndIf
		If 'X3_USADO'  $ SX3->(FieldName(n1Cnt))
			cUsado  := SX3->(FieldGet(n1Cnt))
		EndIf
	Next
EndIf
//-- Obtem a ordem do novo campo do arquivo
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek('AAOZZ',.T.))
SX3->(DbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='AAO'
	cOrdem := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	AAdd(aSX3,{ 'AAO',;                 //Arquivo
					cOrdem,;                //Ordem
					'AAO_FORMUL',;          //Campo
					'C',;                   //Tipo
					3,;                     //Tamanho
					0,;                     //Decimal
					'Formula',;             //Titulo
					'Formula',;             //Titulo SPA
					'Formula',;             //Titulo ENG
					'Formula',;             //Descricao
					'Formula',;             //Descricao SPA
					'Formula',;             //Descricao ENG
					'',;                    //Picture
					'ExistCpo("SM4").Or.Vazio()',; //VALID
					cUsado,;                //USADO
					'',;                    //RELACAO
					'SM4',;                 //F3
					1,;                     //NIVEL
					cReserv,;               //RESERV
					'',;                    //CHECK
					'',;                    //TRIGGER
					'',;                    //PROPRI
					'N',;                   //BROWSE
					'',;                    //VISUAL
					'',;                    //CONTEXT
					'',;                    //OBRIGAT
					'',;                    //VLDUSER
					'',;                    //CBOX
					'',;                    //CBOX SPA
					'',;                    //CBOX ENG
					'',;                    //PICTVAR
					'',;                    //WHEN
					'',;                    //INIBRW
					'',;                    //SXG
					'',;                    //FOLDER
					'N'})                   //PYME
EndIf

Return (aSX3)
