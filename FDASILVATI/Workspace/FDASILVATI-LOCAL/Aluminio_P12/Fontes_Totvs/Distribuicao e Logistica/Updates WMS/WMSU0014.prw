#INCLUDE "PROTHEUS.CH" 

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_RESERV_USADO "þÀ"

//--------------------------------------------------------------------
// Função de update de dicionários para compatibilização
//--------------------------------------------------------------------
Function WMSU0014()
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

aRet[01] := UpdAtuSX2()
aRet[02] := UpdAtuSIX()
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
AAdd( aRet, 'WMSU0014')
AAdd( aRet, 'Criação dos campos Lote na montagem de volumes (DCT,DCV)')
AAdd( aRet, 'IRM1193')
AAdd( aRet, '')
AAdd( aRet, {;
				 {"Criação do campo DCT_LOTE",;
				  "Criação do campo DCT_SUBLOT",;
				  "Criação do campo DCV_LOTE",;
				  "Criação do campo DCV_SUBLOT",;
				  "Alterado indices DCT e DCV",;
				  "contendo campo Lote"};
				})
Return (aRet)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX2 - Arquivos
//--------------------------------------------------------------------
Static Function UpdAtuSX2()
Local aSX2  := {}
Local cEmpr := ""
Local cPath := ""

DbSelectArea( "SX2" )
SX2->(DbSetOrder(1))
SX2->(DbGoTop())
cPath := SX2->X2_PATH
cPath := Iif( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

// Tabela DCT e DCV
If SX2->(MsSeek("DCV",.F.))
   AAdd(aSX2, {'DCV',;        //Chave
            SX2->X2_PATH,;    //Path
            SX2->X2_ARQUIVO,; //Nome do Arquivo
            SX2->X2_NOME,;    //Nome Português
            SX2->X2_NOMESPA,; //Nome Espanhol
            SX2->X2_NOMEENG,; //Nome Inglês
            SX2->X2_DELET,;   //Delete
            SX2->X2_MODO,;    //Modo - (C)Compartilhado ou (E)Exclusivo
            SX2->X2_TTS,;     //TTS
            SX2->X2_ROTINA,;  //Rotina
            'N',;             //Pyme
            'DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN',;//Unico
            SX2->X2_MODOEMP,; //Modo Empresa
            SX2->X2_MODOUN,;  //Modo Unidade
            42})              //Módulo
Else 
   AAdd(aSX2, {'DCV',cPath,'DCV'+cEmpr,'Itens do Volume','Items del Volumen','Volume Items',0,'E','','','N','DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN','E','E',42})
EndIf 

If SX2->(MsSeek("DCT",.F.))
   AAdd(aSX2, {'DCT',;        //Chave
            SX2->X2_PATH,;    //Path
            SX2->X2_ARQUIVO,; //Nome do Arquivo
            SX2->X2_NOME,;    //Nome Português
            SX2->X2_NOMESPA,; //Nome Espanhol
            SX2->X2_NOMEENG,; //Nome Inglês
            SX2->X2_DELET,;   //Delete
            SX2->X2_MODO,;    //Modo - (C)Compartilhado ou (E)Exclusivo
            SX2->X2_TTS,;     //TTS
            SX2->X2_ROTINA,;  //Rotina
            'N',;             //Pyme
            'DCT_FILIAL+DCT_DOCTO+DCT_ORIGEM+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT',;//Unico
            SX2->X2_MODOEMP,; //Modo Empresa
            SX2->X2_MODOUN,;  //Modo Unidade
            42})              //Módulo
Else 
   AAdd(aSX2, {'DCT',cPath,'DCT'+cEmpr,'Itens dos docs. na Mont.Volume','Itens dos docs. na Mont.Volume','Itens dos docs. na Mont.Volume',0,'E','','','S','DCT_FILIAL+DCT_DOCTO+DCT_ORIGEM+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT','E','E',42})
EndIf 

Return (aSX2)

//--------------------------------------------------------------------
// Função de processamento da gravação do SIX - Indices
//--------------------------------------------------------------------
Static Function UpdAtuSIX()
Local aSIX      := {}

AAdd(aSIX,{'DCT',;																									//Indice
				'1',;																										//Ordem
				'DCT_FILIAL+DCT_DOCTO+DCT_ORIGEM+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT',;					//Chave
				'No.Documento + Origem + Cod.Produto + Lote + SubLote',;									//Descicao Port.
				'No.Documento + Origem + Cod.Produto + Lote + SubLote',;									//Descicao Spa.
				'No.Documento + Origem + Cod.Produto + Lote + SubLote',;									//Descicao Eng.
				'S',; 																									//Proprietario
				'',;  																									//F3
				'',;  																									//NickName
				'S'}) 																									//ShowPesq

AAdd(aSIX,{'DCV',;																									//Indice
				'1',;																										//Ordem
				'DCV_FILIAL+DCV_CODVOL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN',;		//Chave
				'Volume + Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto',;					//Descicao Port.
				'Volume + Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto',;					//Descicao Spa.
				'Volume + Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto',;					//Descicao Eng.
				'S',; 																									//Proprietario
				'',;  																									//F3
				'',;  																									//NickName
				'S'}) 																									//ShowPesq

AAdd(aSIX,{'DCV',;																									//Indice
				'2',;																										//Ordem
				'DCV_FILIAL+DCV_CODPRO+DCV_LOTE+DCV_SUBLOT+DCV_IDDCF+DCV_SEQUEN',;					//Chave
				'Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto',;								//Descicao Port.
				'Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto',;								//Descicao Spa.
				'Cod.Produto + Lote + SubLote + Seq.Servico + Seq.Docto',;								//Descicao Eng.
				'S',; 																									//Proprietario
				'',;  																									//F3
				'',;  																									//NickName
				'S'}) 																									//ShowPesq

Return (aSIX)

//--------------------------------------------------------------------
// Função de processamento da gravação do SX3 - Campos
//--------------------------------------------------------------------
Static Function UpdAtuSX3()
Local aSX3   := {}
Local nI     := 0
Local lRet   := .F.
Local cOrdem := ''
Local aReOrd := {}

//Re-Ordena campos da tabela DCT
lRet   := .F.
cOrdem := ''
aReOrd := {}
SX3->(DbSetOrder(2))
If !SX3->(MsSeek("DCT_LOTE"))
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DCT"))
	Do While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DCT"
		If !Empty(cOrdem)
			aAdd(aReOrd,SX3->X3_CAMPO)
		EndIf
		If SX3->X3_CAMPO == "DCT_CODPRO"
			cOrdem  := Soma1(SX3->X3_ORDEM)
			lRet := .T.
		EndIf
		SX3->(dbSkip())
	EndDo
	For nI:= 1 To Len(aReOrd)
		SX3->(DbSetOrder(2))
		SX3->(MsSeek(aReOrd[nI]))
		RecLock('SX3',.F.)
		SX3->X3_ORDEM := Soma1(Soma1(SX3->X3_ORDEM))
		SX3->(MsUnLock())
	Next nI
EndIf
//novos campos DCT
If lRet
	aAdd(aSX3,{'DCT',;					//Arquivo
			cOrdem,;							//Ordem
			'DCT_LOTE',;					//Campo
			'C',;								//Tipo
			10,;								//Tamanho
			0,;								//Decimal
			'Lote',;							//Titulo
			'Lote',;							//Titulo SPA
			'Lote',;							//Titulo ENG
			'Numero do Lote',;			//Descricao
			'Numero do Lote',;			//Descricao SPA
			'Numero do Lote',;			//Descricao ENG
			'@!',;							//Picture
			'',;								//VALID
			X3_USADO_EMUSO,;				//USADO
			'',;								//RELACAO
			'',;								//F3
			0,;								//NIVEL
			X3_RESERV_USADO,;				//RESERV
			'',;								//CHECK
			'',;								//TRIGGER
			'',;								//PROPRI
			'S',;								//BROWSE
			'A',;								//VISUAL
			'R',;								//CONTEXT
			'',;								//OBRIGAT
			'',;								//VLDUSER
			'',;								//CBOX
			'',;								//CBOX SPA
			'',;								//CBOX ENG
			'',;								//PICTVAR
			'',;								//WHEN
			'',;								//INIBRW
			'068',;							//SXG
			'',;								//FOLDER
			'S'})								//PYME

	aAdd(aSX3,{'DCT',;					//Arquivo
			Soma1(cOrdem),;				//Ordem
			'DCT_SUBLOT',;					//Campo
			'C',;								//Tipo
			6,;								//Tamanho
			0,;								//Decimal
			'Sub-Lote',;					//Titulo
			'Sub-Lote',;					//Titulo SPA
			'Sub-Lote',;					//Titulo ENG
			'Sub-Lote',;					//Descricao
			'Sub-Lote',;					//Descricao SPA
			'Sub-Lote',;					//Descricao ENG
			'@!',;							//Picture
			'',;								//VALID
			X3_USADO_EMUSO,;				//USADO
			'',;								//RELACAO
			'',;								//F3
			0,;								//NIVEL
			X3_RESERV_USADO,;				//RESERV
			'',;								//CHECK
			'',;								//TRIGGER
			'',;								//PROPRI
			'S',;								//BROWSE
			'A',;								//VISUAL
			'R',;								//CONTEXT
			'',;								//OBRIGAT
			'',;								//VLDUSER
			'',;								//CBOX
			'',;								//CBOX SPA
			'',;								//CBOX ENG
			'',;								//PICTVAR
			'',;								//WHEN
			'',;								//INIBRW
			'',;								//SXG
			'',;								//FOLDER
			'S'})								//PYME
EndIf

//Re-Ordena campos da tabela DCV
lRet   := .F.
cOrdem := ''
aReOrd := {}
SX3->(DbSetOrder(2))
If !SX3->(MsSeek("DCV_LOTE"))

	SX3->(DbSetOrder(1))
	SX3->(MsSeek("DCV"))
	Do While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DCV"
		If !Empty(cOrdem)
			aAdd(aReOrd,SX3->X3_CAMPO)
		EndIf
		If SX3->X3_CAMPO == "DCV_CODPRO"
			cOrdem  := Soma1(SX3->X3_ORDEM)
			lRet := .T.
		EndIf
		SX3->(dbSkip())
	EndDo
	For nI:= 1 to Len(aReOrd)
		SX3->(DbSetOrder(2))
		SX3->(MsSeek(aReOrd[nI]))
		RecLock('SX3',.F.)
		SX3->X3_ORDEM := Soma1(Soma1(SX3->X3_ORDEM))
		SX3->(MsUnLock())
	Next nI
EndIf
//novos campos DCV
If lRet
	aAdd(aSX3,{ 'DCV',;					//Arquivo
			cOrdem,;							//Ordem
			'DCV_LOTE',;					//Campo
			'C',;								//Tipo
			10,;								//Tamanho
			0,;								//Decimal
			'Lote',;							//Titulo
			'Lote',;							//Titulo SPA
			'Lote',;							//Titulo ENG
			'Numero do Lote',;			//Descricao
			'Numero do Lote',;			//Descricao SPA
			'Numero do Lote',;			//Descricao ENG
			'@!',;							//Picture
			'',;								//VALID
			X3_USADO_EMUSO,;				//USADO
			'',;								//RELACAO
			'',;								//F3
			0,;								//NIVEL
			X3_RESERV_USADO,;				//RESERV
			'',;								//CHECK
			'',;								//TRIGGER
			'',;								//PROPRI
			'S',;								//BROWSE
			'A',;								//VISUAL
			'R',;								//CONTEXT
			'',;								//OBRIGAT
			'',;								//VLDUSER
			'',;								//CBOX
			'',;								//CBOX SPA
			'',;								//CBOX ENG
			'',;								//PICTVAR
			'',;								//WHEN
			'',;								//INIBRW
			'068',;								//SXG
			'',;								//FOLDER
			'S'})								//PYME

	aAdd(	aSX3,{'DCV',;					//Arquivo
			Soma1(cOrdem),;				//Ordem
			'DCV_SUBLOT',;					//Campo
			'C',;								//Tipo
			6,;								//Tamanho
			0,;								//Decimal
			'Sub-Lote',;					//Titulo
			'Sub-Lote',;					//Titulo SPA
			'Sub-Lote',;					//Titulo ENG
			'Sub-Lote',;					//Descricao
			'Sub-Lote',;					//Descricao SPA
			'Sub-Lote',;					//Descricao ENG
			'@!',;							//Picture
			'',;								//VALID
			X3_USADO_EMUSO,;				//USADO
			'',;								//RELACAO
			'',;								//F3
			0,;								//NIVEL
			X3_RESERV_USADO,;				//RESERV
			'',;								//CHECK
			'',;								//TRIGGER
			'',;								//PROPRI
			'S',;								//BROWSE
			'A',;								//VISUAL
			'R',;								//CONTEXT
			'',;								//OBRIGAT
			'',;								//VLDUSER
			'',;								//CBOX
			'',;								//CBOX SPA
			'',;								//CBOX ENG
			'',;								//PICTVAR
			'',;								//WHEN
			'',;								//INIBRW
			'',;								//SXG
			'',;								//FOLDER
			'S'})								//PYME
EndIf

Return (aSX3)
