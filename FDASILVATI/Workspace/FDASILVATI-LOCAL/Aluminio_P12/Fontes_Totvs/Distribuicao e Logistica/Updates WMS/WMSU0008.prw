#INCLUDE "Protheus.ch" 
/*
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Criado novo campo Tipo da Geracao da Ordem de Servico WMS, permitindo  ³±±
±±³que na digitacao do pedido de venda seja definido quando devera ser    ³±±
±±³gerada a Ordem de servico WMS:                                         ³±±
±±³1. Na liberacao do pedido de venda.                                    ³±±
±±³2. Na Montagem da carga.                                               ³±±
±±³3. Na Unitizacao da carga.                                             ³±±
±±³Permitindo que a Ordem de Serviço do WMS de Separação seja gerada antes³±±
±±³ de iniciar o processo de montagem e/ou unitizacao da carga            ³±±
±±³Observacao:                                                            ³±±
±±³uso depende de algumas características do pedido de venda:             ³±±
±±³1. Se utilizado com montagem e/ou unitização de cargas (SIGAOMS).      ³±±
±±³2. Se informado codigo serviço WMS de Separacao nos itens pedido venda.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0008()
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
aRet[10] := UpdAtuRot()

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
AAdd( aRet, 'WMSU0008')
AAdd( aRet, 'Criação do campo Gera OS.WMS (SC5)')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo C5_GERAWMS",;
				  "Atualização do campo C5_TPCARGA"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3    := {}
Local n1Cnt   := 0
Local lRet    := .F.
Local cOrdem  := ''
Local cReserv := ''
Local cUsado  := ''

DbSelectArea('SX3')
SX3->(DbSetOrder(2))

//-- Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("C5_TPCARGA")) //Este campo e obrigatorio e permite alterar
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
SX3->(MsSeek("SC5ZZ"),.T.)
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SC5"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
EndIf
If lRet
	aAdd(aSX3,{ "SC5",;                    //Arquivo
					cOrdem,;                   //Ordem
					"C5_GERAWMS",;             //Campo
					"C",;                      //Tipo
					1,;                        //Tamanho
					0,;                        //Decimal
					"Gera OS.WMS",;            //Titulo
					"Genera OS.WMS",;          //Titulo SPA
					"Generates WMS S.O.",;     //Titulo ENG
					"Gera OS.WMS",;            //Descricao
					"Gera OS.WMS",;            //Descricao SPA
					"Generates WMS S.O.",;     //Descricao ENG
					"@!",;                     //Picture
					"Pertence('123')",;        //VALID
					cUsado,;                   //USADO
					"'1'",;                    //RELACAO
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
					"1=No Pedido;2=Na Montagem da Carga;3=Na Unitizacao da Carga",; //CBOX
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

//--------------------------------------------------------------------
// Função de processamento de rotinas customizadas de atualização
//--------------------------------------------------------------------
Static Function UpdAtuRot()
Local aRot := {}

aAdd( aRot, {|| AjustaSX3()})

Return (aRot)

//--------------------------------------------------------------------
// Função para atualização do VALID do campo DC8_TPESTR
//--------------------------------------------------------------------
Static Function AjustaSX3()
Local cTexto   := ''

DbSelectArea('SX3')
SX3->(DbSetOrder(2))
//-- Altera ComboBox: Remove opcao 3=Utiliza sem unitizacao
If SX3->(MsSeek('C5_TPCARGA', .F.))
	RecLock('SX3',.F.)
	SX3->X3_VALID   := "Pertence('12')"
	SX3->X3_CBOX    := "1=Utiliza;2=Não utiliza"
	SX3->X3_CBOXSPA := "1=Utiliza;2=No utiliza"
	SX3->X3_CBOXENG := "1=Use;2=Does not use"
	MsUnlock()
	cTexto := 'Alterado a validação do campo C5_TPCARGA'
EndIf

Return cTexto
