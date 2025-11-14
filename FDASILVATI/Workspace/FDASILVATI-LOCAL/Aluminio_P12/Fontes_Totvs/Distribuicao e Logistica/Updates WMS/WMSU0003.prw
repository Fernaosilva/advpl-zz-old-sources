#INCLUDE "Protheus.ch" 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0003()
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
AAdd( aRet, 'WMSU0003')
AAdd( aRet, 'Criação do campo Tipo Execução (DC5)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo DC5_TPEXEC"};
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
If SX3->(MsSeek("DC5_TIPO")) //Este campo e obrigatorio e permite alterar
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
SX3->(MsSeek("DC5ZZ"),.T.)
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DC5"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	AAdd(aSX3,{ "DC5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"DC5_TPEXEC",;             //Campo
					"C",;                      //Tipo
					1,;                        //Tamanho
					0,;                        //Decimal
					"Tipo Exec.",;             //Titulo
					"",;                       //Titulo SPA
					"",;                       //Titulo ENG
					"Tipo Execucao",;          //Descricao
					"",;                       //Descricao SPA
					"",;                       //Descricao ENG
					"@!",;                     //Picture
					"Pertence('12')",;         //VALID
					cUsado,;                   //USADO
					"",;                       //RELACAO
					"",;                       //F3
					1,;                        //NIVEL
					cReserv,;                  //RESERV
					"",;                       //CHECK
					"",;                       //TRIGGER
					"",;                       //PROPRI
					"S",;                      //BROWSE
					"A",;                      //VISUAL
					"R",;                      //CONTEXT
					"",;                       //OBRIGAT
					"",;                       //VLDUSER
					"1=Manual;2=Automatica",;  //CBOX
					"",;                       //CBOX SPA
					"",;                       //CBOX ENG
					"",;                       //PICTVAR
					"",;                       //WHEN
					"'1'",;                    //INIBRW
					"",;                       //SXG
					"",;                       //FOLDER
					"N"})                      //PYME
EndIf

Return (aSX3)
