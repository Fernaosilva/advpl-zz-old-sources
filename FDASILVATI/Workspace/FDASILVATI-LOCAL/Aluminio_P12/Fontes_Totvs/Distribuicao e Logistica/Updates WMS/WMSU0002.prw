#Include 'Protheus.ch' 

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0002()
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
aRet[09] := UpdAtuSX6()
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
AAdd( aRet, 'WMSU0002')
AAdd( aRet, 'Criação de campos para rotina Mapa de Separação')
AAdd( aRet, 'Sem Chamado')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo B5_SERVEMB",;
				  "Criação do campo DB_MAPSEP",;
				  "Criação do campo DB_MAPCON",;
				  "Criação do campo DB_ENDSERV",;
				  "Criação do campo DB_QTDERRO",;
				  "Criação do campo DB_RECCON",;
				  "Criação do campo DB_RECEMB"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3     := {}
Local lRet     := .F.
Local n1Cnt    := 0
Local cReserv  := ''
Local cUsado   := ''
Local cOrdem   := ''
Local lWmsNew  := SuperGetMv("MV_WMSNEW",.F.,.F.)
	DbSelectArea('SX3')
	SX3->(DbSetOrder(2))
	//--Pesquisa um campo existente para gravar o Reserv e o Usado
	If SX3->(MsSeek('B5_SERVSAI'))
		For n1Cnt := 1 To SX3->(FCount())
			If 'X3_RESERV' $ SX3->(FieldName(n1Cnt))
				cReserv := SX3->(FieldGet(n1Cnt))
			EndIf
			If 'X3_USADO'  $ SX3->(FieldName(n1Cnt))
				cUsado  := SX3->(FieldGet(n1Cnt))
			EndIf
		Next
	EndIf
	
	SX3->(DbSetOrder(1))
	SX3->(MsSeek('SB5ZZ',.T.))
	SX3->(DbSkip(-1))
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='SB5'
		cOrdem := Soma1(SX3->X3_ORDEM)
		lRet := .T.
	EndIf
	
	If lRet
		//-- Criacao de novos campos na tabela SB5
		AAdd(aSX3,{ 'SB5',;                 //Arquivo
						cOrdem,;                //Ordem
						'B5_SERVEMB',;          //Campo
						'C',;                   //Tipo
						3,;                     //Tamanho
						0,;                     //Decimal
						'Servico/Emb.',;        //Titulo
						'Servico/Emb.',;        //Titulo SPA
						'Servico/Emb.',;        //Titulo ENG
						'Servico p/Saida e Embalag',; //Descricao
						'Servico p/Saida e Embalag',; //Descricao SPA
						'Servico p/Saida e Embalag',; //Descricao ENG
						'999',;                 //Picture
						'WmsVldSrv("1",M->B5_SERVEMB)',; //VALID
						cUsado,;                //USADO
						'',;                    //RELACAO
						'DC5',;                 //F3
						1,;                     //NIVEL
						cReserv,;               //RESERV
						'',;                    //CHECK
						'',;                    //TRIGGER
						'S',;                   //PROPRI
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
						'012',;                 //SXG
						'4',;                   //FOLDER
						'N'})                   //PYME
	EndIf
	// SDB somente será atualizada se não for o novo WMS.
	If !lWmsNew
		lRet := .F.
		SX3->(DbSetOrder(1))
		SX3->(MsSeek('SDBZZ',.T.))
		SX3->(DbSkip(-1))
		If SX3->(!Eof()) .And. SX3->X3_ARQUIVO=='SDB'
			cOrdem := SX3->X3_ORDEM
			lRet := .T.
		EndIf
		
		
		If lRet
			cOrdem := Soma1(cOrdem)
			AAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_MAPSEP',;           //Campo
							'C',;                   //Tipo
							6,;                     //Tamanho
							0,;                     //Decimal
							'Mapa Sep.',;           //Titulo
							'Mapa Sep.',;           //Titulo SPA
							'Mapa Sep.',;           //Titulo ENG
							'Nr.Mapa Separacao',;   //Descricao
							'Nr.Mapa Separacao',;   //Descricao SPA
							'Nr.Mapa Separacao',;   //Descricao ENG
							'@!',;                  //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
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
		
		If lRet
			cOrdem := Soma1(cOrdem)
			AAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_MAPCON',;           //Campo
							'C',;                   //Tipo
							6,;                     //Tamanho
							0,;                     //Decimal
							'Mapa Con.',;           //Titulo
							'Mapa Con.',;           //Titulo SPA
							'Mapa Con.',;           //Titulo ENG
							'Nr.Mapa Consolidado',; //Descricao
							'Nr.Mapa Consolidado',; //Descricao SPA
							'Nr.Mapa Consolidado',; //Descricao ENG
							'@!',;                  //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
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
		
		If lRet
			cOrdem := Soma1(cOrdem)
			AAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_ENDSERV',;          //Campo
							'C',;                   //Tipo
							15,;                    //Tamanho
							0,;                     //Decimal
							'End. Servico',;        //Titulo
							'End. Servico',;        //Titulo SPA
							'End. Servico',;        //Titulo ENG
							'Endereco de servico',; //Descricao
							'Endereco de servico',; //Descricao SPA
							'Endereco de servico',; //Descricao ENG
							'@!',;                  //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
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
		
		If lRet
			cOrdem := Soma1(cOrdem)
			AAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_QTDERRO',;          //Campo
							'C',;                   //Tipo
							2,;                     //Tamanho
							0,;                     //Decimal
							'Qtde.Erros',;          //Titulo
							'Qtde.Erros',;          //Titulo SPA
							'Qtde.Erros',;          //Titulo ENG
							'Qtde de Erros',;       //Descricao
							'Qtde de Erros',;       //Descricao SPA
							'Qtde de Erros',;       //Descricao ENG
							'@!',;                  //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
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
		
		If lRet
			cOrdem := Soma1(cOrdem)
			AAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_RECCON',;           //Campo
							'C',;                   //Tipo
							6,;                     //Tamanho
							0,;                     //Decimal
							'Conferente',;          //Titulo
							'Conferente',;          //Titulo SPA
							'Conferente',;          //Titulo ENG
							'Conferente End.Servico',; //Descricao
							'Conferente End.Servico',; //Descricao SPA
							'Conferente End.Servico',; //Descricao ENG
							'@!',;                  //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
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
		
		If lRet
			cOrdem := Soma1(cOrdem)
			AAdd(aSX3,{ 'SDB',;                 //Arquivo
							cOrdem,;                //Ordem
							'DB_RECEMB',;           //Campo
							'C',;                   //Tipo
							6,;                     //Tamanho
							0,;                     //Decimal
							'Embalador',;           //Titulo
							'Embalador',;           //Titulo SPA
							'Embalador',;           //Titulo ENG
							'Embalador',;           //Descricao
							'Embalador',;           //Descricao SPA
							'Embalador',;           //Descricao ENG
							'@!',;                  //Picture
							'',;                    //VALID
							cUsado,;                //USADO
							'',;                    //RELACAO
							'',;                    //F3
							1,;                     //NIVEL
							cReserv,;               //RESERV
							'',;                    //CHECK
							'',;                    //TRIGGER
							'S',;                   //PROPRI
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
	EndIf
Return (aSX3)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX6 - Parâmetros
//--------------------------------------------------------------------
Static Function UpdAtuSX6()
Local aSX6 := {}

AAdd(aSX6,{"  ",'MV_WMSMPSP','C','Numero do Mapa de Separacao WMS','','','','','','','','','000000','','','S','N'})
AAdd(aSX6,{"  ",'MV_WMSACES','C','Recursos Humanos com livre acesso ao programa ','','','WMSA370 - Atribui operador ao mapa consolidado','','','','','','','','','S','N'})

Return (aSX6)
